package net.stateful.basic;

import java.util.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayConnectionEvents;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.ai.attributes.Attributes;
import net.minecraft.world.entity.ai.attributes.AttributeModifier;
import net.spell_engine.api.spell.event.SpellHandlers;
import net.spell_engine.api.spell.fx.ParticleGroup;
import net.spell_engine.fx.ParticleHelper;
import net.spell_engine.internals.target.EntityRelations;
import net.spell_engine.internals.target.EntityRelation;

/** Native absorption is consumed by Minecraft after armor, before health. Server-tick decay. */
public final class DecayingWard {
    private static final Identifier MODIFIER=Identifier.parse("stateful:decaying_ward");
    private static final String TAG="sf_ward:";
    private static final Map<UUID,Ward> active=new HashMap<>();
    private static final class Ward {
        ServerPlayer target; UUID caster; int generation,epoch,state; boolean lab; long granted,next; float remaining,last;
    }
    public static void init(){
        SpellHandlers.registerCustomImpact(MODIFIER,(spell,power,caster,target,context)->{
            if(!(caster instanceof ServerPlayer c)||!(target instanceof ServerPlayer p)||!BasicGuard.canFight(c)
                ||EntityRelations.getRelation(c,p)!=EntityRelation.ALLY||c.level()!=p.level()||c.distanceToSqr(p)>64
                ||!p.isAlive()||p.isSpectator())return new SpellHandlers.ImpactResult(false,false);
            boolean lab=c.entityTags().contains("sf2_test");
            if(!lab&&!BasicGuard.canFight(p))return new SpellHandlers.ImpactResult(false,false);
            grant(c,p);return new SpellHandlers.ImpactResult(true,false);
        });
        ServerTickEvents.END_SERVER_TICK.register(server->{
            for(var p:server.getPlayerList().getPlayers()){
                var w=active.get(p.getUUID());if(w==null)continue;
                var c=server.getPlayerList().getPlayer(w.caster);
                boolean invalid=!p.isAlive()||p.isSpectator()||w.generation!=BasicGuard.score(p,"sf2_gen",null)
                    ||w.epoch!=BasicGuard.score(p,"sf1_rt","#epoch")||w.state!=BasicGuard.score(p,"sf1_rt","#state");
                if(w.lab)invalid|=c==null||!c.entityTags().contains("sf2_test");
                else invalid|=!BasicGuard.canFight(p);
                if(c!=null)invalid|=EntityRelations.getRelation(c,p)!=EntityRelation.ALLY;
                if(invalid){clear(p);continue;}
                sync(w);long now=p.level().getGameTime();
                if(now>=w.next){long steps=(now-w.next)/2+1;float loss=Math.min(w.remaining,steps);
                    p.setAbsorptionAmount(Math.max(0,p.getAbsorptionAmount()-loss));w.remaining-=loss;w.last=p.getAbsorptionAmount();w.next+=steps*2;
                }
                if(w.remaining<=0.0001F)clear(p);else {persist(w);if(now%4==0)visual(p,now);}
            }
        });
        ServerLivingEntityEvents.AFTER_DEATH.register((entity,source)->{if(entity instanceof ServerPlayer p)clear(p);});
        ServerPlayConnectionEvents.DISCONNECT.register((handler,server)->clear(handler.player));
        ServerPlayConnectionEvents.JOIN.register((handler,sender,server)->recover(handler.player));
        ServerLifecycleEvents.SERVER_STOPPING.register(server->{for(var p:server.getPlayerList().getPlayers())clear(p);});
        ServerLifecycleEvents.SERVER_STOPPED.register(server->active.clear());
    }
    private static void grant(ServerPlayer c,ServerPlayer p){
        clear(p);var attr=p.getAttribute(Attributes.MAX_ABSORPTION);if(attr==null)return;
        attr.addTransientModifier(new AttributeModifier(MODIFIER,20,AttributeModifier.Operation.ADD_VALUE));
        p.setAbsorptionAmount(p.getAbsorptionAmount()+20);
        var w=new Ward();w.target=p;w.caster=c.getUUID();w.generation=BasicGuard.score(p,"sf2_gen",null);
        w.epoch=BasicGuard.score(p,"sf1_rt","#epoch");w.state=BasicGuard.score(p,"sf1_rt","#state");w.lab=c.entityTags().contains("sf2_test");
        w.granted=p.level().getGameTime();w.next=w.granted+62;w.remaining=20;w.last=p.getAbsorptionAmount();active.put(p.getUUID(),w);persist(w);
    }
    /** Short-lived gold spirals follow shield recipients; stop as soon as the ward is spent. */
    private static void visual(ServerPlayer p,long now){
        var spark=new ParticleGroup();spark.id="spell_engine:magic_spark";
        spark.appearance.color=0xFFD060FFL;spark.appearance.scale=0.12F;spark.appearance.opacity=0.85F;
        spark.appearance.glow=true;spark.appearance.motion=ParticleGroup.Motion.STATIC;spark.appearance.playback_speed=4;
        spark.batch.count=1;spark.batch.shape=ParticleGroup.Shape.NONE;spark.batch.anchor=ParticleGroup.Anchor.ENTITY;
        for(int i=0;i<6;i++){
            double angle=now*0.12+i*Math.PI/3;
            var pos=p.position().add(Math.cos(angle)*0.62,0.35+i*0.19,Math.sin(angle)*0.62);
            ParticleHelper.sendBatches(pos,p,List.of(spark));
        }
    }
    // Attribute each observed decrease to this ward first; never restore damage already consumed.
    private static void sync(Ward w){float amount=w.target.getAbsorptionAmount();w.remaining=Math.max(0,w.remaining-Math.max(0,w.last-amount));w.last=amount;}
    public static void clear(ServerPlayer p){
        var w=active.remove(p.getUUID());if(w!=null){sync(w);p.setAbsorptionAmount(Math.max(0,p.getAbsorptionAmount()-w.remaining));}
        var attr=p.getAttribute(Attributes.MAX_ABSORPTION);if(attr!=null)attr.removeModifier(MODIFIER);
        for(var tag:new HashSet<>(p.entityTags()))if(tag.startsWith(TAG))p.removeTag(tag);
    }
    private static void persist(Ward w){for(var t:new HashSet<>(w.target.entityTags()))if(t.startsWith(TAG))w.target.removeTag(t);w.target.addTag(TAG+w.remaining);}
    private static void recover(ServerPlayer p){
        if(active.containsKey(p.getUUID()))return;
        float remainder=0;for(var t:new HashSet<>(p.entityTags()))if(t.startsWith(TAG)){try{remainder=Float.parseFloat(t.substring(TAG.length()));}catch(NumberFormatException ignored){}p.removeTag(t);}
        if(remainder>0)p.setAbsorptionAmount(Math.max(0,p.getAbsorptionAmount()-remainder));
        var attr=p.getAttribute(Attributes.MAX_ABSORPTION);if(attr!=null)attr.removeModifier(MODIFIER);
    }
}
