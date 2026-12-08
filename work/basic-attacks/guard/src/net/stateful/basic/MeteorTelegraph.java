package net.stateful.basic;

import java.util.ArrayList;
import java.util.List;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.spell_engine.api.spell.event.SpellEvents;
import net.spell_engine.api.spell.fx.ParticleGroup;
import net.spell_engine.api.spell.fx.Easing;
import net.spell_engine.fx.ParticleHelper;
import net.spell_engine.utils.TargetHelper;

/** Pure server-side telegraph; uses Spell Engine particles already installed by clients. */
public final class MeteorTelegraph {
    private static final List<SpellEvents.ProjectileLaunchEvent> fresh=new ArrayList<>();
    public static void init(){
        SpellEvents.PROJECTILE_FALL.register(e->{
            if(e.spellEntry().unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/mage/ultimate"))fresh.add(e);
        });
        // PROJECTILE_FALL runs before launch offsets are applied. Read final positions after spawning.
        ServerTickEvents.END_SERVER_TICK.register(server->{
            var work=new ArrayList<>(fresh);fresh.clear();
            for(var e:work){
                var p=e.projectile();var caster=e.caster();
                if(p.isRemoved() || !caster.isAlive() || p.level().getServer()!=server)continue;
                var ground=TargetHelper.findSolidBlockBelow(p,p.position(),p.level(),-96);
                var spell=e.spellEntry().value();float radius=spell.area_impact==null?4.5F:spell.area_impact.radius;
                if(ground==null || p.getY()-ground.y>p.range+radius)continue;
                var speed=Math.max(0.1F,e.mutableLaunchProperties().velocity);
                float ticks=Math.max(4F,(float)Math.ceil(Math.min(p.range,p.getY()-ground.y)/speed));
                var outer=circle(radius*16F/15F,ticks+2,0xFF3030FFL,0.9F);
                var clock=circle(0.2F,ticks,0xFFA020FFL,0.8F);
                clock.appearance.scale_multiplier=(radius*16F/15F)/0.2F;
                clock.appearance.scale_easing=Easing.LINEAR;
                ParticleHelper.sendBatches(ground.add(0,0.045,0),caster,List.of(outer,clock));
                if(caster instanceof net.minecraft.world.entity.player.Player player && BasicGuard.score(player,"sfba_rt","#test")==1)
                    System.out.println("[METEOR_WARNING] x="+ground.x+" y="+ground.y+" z="+ground.z+" radius="+radius+" lifetime="+ticks);
            }
        });
        ServerLifecycleEvents.SERVER_STOPPED.register(server->fresh.clear());
    }
    private static ParticleGroup circle(float radius,float ticks,long color,float opacity){
        var p=new ParticleGroup();p.id="spell_engine:area_circle_1";
        p.appearance.color=color;p.appearance.scale=radius;p.appearance.opacity=opacity;
        p.appearance.facing=ParticleGroup.Facing.GROUND;p.appearance.glow=true;
        p.appearance.playback_speed=16F/ticks;p.appearance.lifetime_variance=0;
        p.appearance.motion=ParticleGroup.Motion.STATIC;
        p.appearance.opacity_curve=Easing.Curve.fadeOut(Easing.LINEAR,0.95F);
        p.batch.count=1;p.batch.shape=ParticleGroup.Shape.NONE;p.batch.anchor=ParticleGroup.Anchor.ENTITY;
        return p;
    }
}
