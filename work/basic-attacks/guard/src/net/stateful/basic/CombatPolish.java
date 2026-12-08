package net.stateful.basic;

import java.util.*;
import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerEntityEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.minecraft.core.Holder;
import net.minecraft.network.protocol.game.ClientboundSoundPacket;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.scores.ScoreHolder;
import net.paladins.entity.BarrierEntity;
import net.spell_engine.api.spell.event.SpellEvents;
import net.spell_engine.api.spell.fx.ParticleGroup;
import net.spell_engine.api.spell.fx.Easing;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.entity.SpellProjectile;
import net.spell_engine.fx.ParticleHelper;
import net.spell_engine.internals.SpellExecution;
import net.spell_engine.internals.casting.SpellCaster;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.internals.target.SpellTarget;
import net.spell_engine.utils.TargetHelper;
import net.spell_power.api.SpellPower;

public final class CombatPolish {
    private static final Map<String,Integer> sixHits=new HashMap<>();
    public static int hits,bigHits,blocks,heals,guards,windups,bursts;
    private static final Map<UUID,Long> hitSound=new HashMap<>(),blockSound=new HashMap<>();
    private static final Map<UUID,String> casting=new HashMap<>();
    private record Owned(BarrierEntity entity,UUID owner,int generation,int epoch){}
    private static final Map<UUID,Owned> barriers=new HashMap<>();
    public static void init(){
        ServerLivingEntityEvents.AFTER_DAMAGE.register((target,source,base,amount,blocked)->{
            if(!(source.getEntity() instanceof ServerPlayer p)||!BasicGuard.controlled(p))return;
            if(blocked){blocked(target,source);return;}
            if(amount<=0)return;
            var active=((SpellCaster.Player)p).getActiveMeleeSkill();
            if(active!=null&&active.unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/assassin/ultimate")){
                String key=p.getUUID()+":"+target.getUUID();int n=sixHits.merge(key,1,Integer::sum);
                p.sendSystemMessage(net.minecraft.network.chat.Component.literal("六連閃  "+n+" HIT"),true);
                privateSound(p,"minecraft:entity.arrow.hit_player",0.65F,0.8F+Math.min(n,6)*0.15F);
                target.level();
            }
            hits++;boolean big=amount>=6;if(big)bigHits++;
            long now=p.level().getGameTime();if(now-hitSound.getOrDefault(p.getUUID(),-100L)>=2){
                privateSound(p,big?"minecraft:block.amethyst_block.chime":"minecraft:entity.experience_orb.pickup",big?0.6F:0.25F,big?0.7F:1.8F);hitSound.put(p.getUUID(),now);
            }
            var fx=particle(big?"minecraft:enchanted_hit":"minecraft:crit",0xFFFFFFFFL,1,big?8:2);
            fx.batch.shape=ParticleGroup.Shape.SPHERE;fx.batch.vertical_origin=0.5F;fx.batch.max_speed=0.15F;
            ParticleHelper.sendBatches(target,List.of(fx));
        });
        SpellEvents.HEAL.register(e->{
            if(!(e.caster() instanceof ServerPlayer p)||!BasicGuard.controlled(p)||e.amount()<=0)return;
            heals++;link(p,e.target(),0x50FF90FFL);privateSound(p,"minecraft:block.note_block.chime",0.4F,1.6F);
            ParticleHelper.sendBatches(e.target(),List.of(ring(0.7F,0x50FF90FFL,14)));
        });
        SpellEvents.SPELL_CAST.register(e->{
            if(!(e.caster() instanceof ServerPlayer p)||!BasicGuard.controlled(p))return;
            if(e.spell().unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/assassin/ultimate"))sixHits.keySet().removeIf(k->k.startsWith(p.getUUID()+":"));
            if(e.spell().unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/support/protect")){
                for(var t:e.targets())if(t instanceof LivingEntity l){guards++;link(p,l,0xFFD060FFL);ParticleHelper.sendBatches(l,List.of(ring(0.8F,0xFFD060FFL,18)));}
                privateSound(p,"minecraft:item.shield.block",0.45F,1.5F);
            }
        });
        // Register native spawned barriers once; never scan every loaded entity each tick.
        ServerEntityEvents.ENTITY_LOAD.register((entity,level)->{
            if(!(entity instanceof BarrierEntity b))return;
            var entry=b.getSpellEntry();if(entry==null||!entry.unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/tank/guard"))return;
            if(b.getOwner() instanceof ServerPlayer p&&BasicGuard.controlled(p)){
                barriers.put(b.getUUID(),new Owned(b,p.getUUID(),BasicGuard.score(p,"sf2_gen",null),BasicGuard.score(p,"sf1_rt","#epoch")));
                b.addTag("sf_polish_owned");
                if(BasicGuard.score(p,"sf1_rt","#state")==3){b.addTag("sf1_entity");var obj=level.getScoreboard().getObjective("sf1_epoch");if(obj!=null)level.getScoreboard().getOrCreatePlayerScore(b,obj).set(BasicGuard.score(p,"sf1_rt","#epoch"));}
            }
        });
        ServerTickEvents.END_SERVER_TICK.register(server->{
            for(var p:server.getPlayerList().getPlayers()){
                if(!BasicGuard.canFight(p)){casting.remove(p.getUUID());continue;}
                var process=((SpellCaster.Player)p).getSpellCastProcess();
                if(process==null){casting.remove(p.getUUID());continue;}
                var id=process.id().toString();String key=id+":"+process.startedAt();
                if(key.equals(casting.put(p.getUUID(),key)))continue;
                float radius=0;long color=0xB060FFFFL;
                switch(id){
                    case "stateful:champion/assassin/ultimate" -> radius=3;
                    case "stateful:champion/tank/ultimate" -> {radius=7;color=0x50C8FFFFL;}
                    case "stateful:champion/support/ultimate" -> {radius=8;color=0x50FF90FFL;}
                    case "stateful:champion/tank/guard" -> {radius=4;color=0xFFD060FFL;}
                    case "stateful:champion/mage/bolt" -> radius=0.8F;
                }
                if(radius>0){windups++;var fx=ring(radius,color,Math.max(4,process.length()));fx.appearance.attachment=ParticleGroup.Attachment.POSITION_HORIZONTAL;fx.batch.anchor=ParticleGroup.Anchor.GROUND;ParticleHelper.sendBatches(p,List.of(fx));}
            }
            var it=barriers.values().iterator();while(it.hasNext()){
                var o=it.next();var p=server.getPlayerList().getPlayer(o.owner());
                if(o.entity().isRemoved()){it.remove();continue;}
                if(p==null||!BasicGuard.canFight(p)||BasicGuard.score(p,"sf2_gen",null)!=o.generation()||BasicGuard.score(p,"sf1_rt","#epoch")!=o.epoch()){o.entity().discard();it.remove();}
            }
        });
        ServerLifecycleEvents.SERVER_STOPPED.register(s->{barriers.clear();casting.clear();hitSound.clear();blockSound.clear();});
    }
    public static void blocked(LivingEntity target,DamageSource source){
        boolean active=target instanceof Player p&&BasicGuard.controlled(p)||source.getEntity() instanceof Player other&&BasicGuard.controlled(other);
        if(!active)return;long now=target.level().getGameTime();if(now-blockSound.getOrDefault(target.getUUID(),-100L)<3)return;blockSound.put(target.getUUID(),now);blocks++;
        ParticleHelper.sendBatches(target,List.of(ring(0.9F,0xFFD060FFL,10)));
        if(target instanceof ServerPlayer p)privateSound(p,"minecraft:item.shield.block",0.65F,0.8F);
        if(source.getEntity() instanceof ServerPlayer p)privateSound(p,"minecraft:block.anvil.hit",0.25F,1.7F);
    }
    public static void wallBurst(SpellProjectile projectile,Vec3 pos){
        if(projectile.level().isClientSide()||!(projectile.getOwner() instanceof ServerPlayer p)||!BasicGuard.canFight(p))return;
        var original=projectile.getSpellEntry();if(original==null||!original.unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/mage/bolt"))return;
        var entry=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:combat/arcane_burst")).orElse(null);if(entry==null)return;
        bursts++;float charge=projectile.getImpactContext().total(original);
        var context=new SpellExecution.ImpactContext(charge,1,pos,SpellPower.getSpellPower(entry.value().school,p),SpellTarget.FocusMode.AREA,0);
        SpellImpacts.lookupAndPerformAreaImpact(entry.value().area_impact,entry,p,null,projectile,entry.value().impacts,context,false);
    }
    private static void link(ServerPlayer caster,LivingEntity target,long color){
        var a=caster.getEyePosition();var b=target.position().add(0,target.getBbHeight()*0.55,0);
        var fx=particle("spell_engine:magic_spark",color,0.15F,1);fx.appearance.motion=ParticleGroup.Motion.STATIC;fx.appearance.playback_speed=2;
        for(int i=1;i<=8;i++)ParticleHelper.sendBatches(a.lerp(b,i/8.0),caster,List.of(fx));
    }
    private static ParticleGroup particle(String id,long color,float scale,int count){
        var p=new ParticleGroup();p.id=id;p.appearance.color=color;p.appearance.scale=scale;p.appearance.glow=true;p.batch.count=count;p.batch.shape=ParticleGroup.Shape.NONE;p.batch.anchor=ParticleGroup.Anchor.ENTITY;return p;
    }
    static ParticleGroup ring(float radius,long color,int ticks){
        var p=particle("spell_engine:area_circle_1",color,radius*16F/15F,1);p.appearance.facing=ParticleGroup.Facing.GROUND;p.appearance.opacity=0.75F;p.appearance.playback_speed=16F/ticks;p.batch.anchor=ParticleGroup.Anchor.GROUND;return p;
    }
    static void privateSound(ServerPlayer p,String id,float volume,float pitch){
        p.connection.send(new ClientboundSoundPacket(Holder.direct(SoundEvent.createVariableRangeEvent(Identifier.parse(id))),SoundSource.PLAYERS,p.getX(),p.getY(),p.getZ(),volume,pitch,p.getRandom().nextLong()));
    }
}
