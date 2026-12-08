package net.stateful.basic;
import java.util.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.phys.*;
import net.spell_engine.api.spell.event.SpellEvents;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.fx.ParticleHelper;
import net.spell_engine.internals.SpellExecution;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.internals.target.EntityRelations;
import net.spell_engine.internals.target.EntityRelation;
/** Bounded visual pulses and attributed native impacts; no block changes or explosions. */
public final class TankQuake {
 private record Quake(ServerPlayer caster,ServerLevel world,Vec3 center,int generation,int epoch,long start){}
 private static final List<Quake> active=new ArrayList<>();
 public static int casts,pulses,hits;
 public static void init(){
  SpellEvents.SPELL_CAST.register(e->{
   if(!(e.caster() instanceof ServerPlayer p)||!BasicGuard.canFight(p)||!e.spell().unwrapKey().orElseThrow().identifier().toString().equals("stateful:champion/tank/ultimate"))return;
   active.add(new Quake(p,p.level(),p.position(),BasicGuard.score(p,"sf2_gen",null),BasicGuard.score(p,"sf1_rt","#epoch"),p.level().getGameTime()));casts++;
   CombatPolish.privateSound(p,"minecraft:entity.warden.sonic_boom",0.8F,0.65F);
  });
  ServerTickEvents.END_SERVER_TICK.register(s->{var it=active.iterator();while(it.hasNext()){
   var q=it.next();var p=q.caster();long age=q.world().getGameTime()-q.start();
   if(age>32||p.hasDisconnected()||p.level()!=q.world()||!BasicGuard.canFight(p)||BasicGuard.score(p,"sf2_gen",null)!=q.generation()||BasicGuard.score(p,"sf1_rt","#epoch")!=q.epoch()){it.remove();continue;}
   if(age%2==0){float radius=1+(age%12)*0.75F;ParticleHelper.sendBatches(q.center(),p,List.of(CombatPolish.ring(radius,0x50FF90FFL,6)));}
   if(age==12||age==24){pulses++;var spell=SpellRegistry.from(q.world()).get(Identifier.parse("stateful:combat/tank_quake")).orElse(null);if(spell==null)continue;
    ParticleHelper.sendBatches(q.center(),p,List.of(CombatPolish.ring(9,0x70FFAAFFL,12)));
    CombatPolish.privateSound(p,"minecraft:entity.generic.explode",0.6F,0.65F);
    for(var t:q.world().getEntitiesOfClass(LivingEntity.class,new AABB(q.center(),q.center()).inflate(9,3,9))){
     if(t==p||!t.isAlive()||t.isSpectator()||t.position().subtract(q.center()).horizontalDistance()>9||EntityRelations.getRelation(p,t)!=EntityRelation.HOSTILE||!p.hasLineOfSight(t))continue;
     if(t instanceof ServerPlayer other&&!BasicGuard.canFight(other)&&!other.entityTags().contains("sf2_target"))continue;
     if(SpellImpacts.performImpacts(q.world(),p,t,p,spell,spell.value().impacts,new SpellExecution.ImpactContext()))hits++;
    }
   }
  }});
  ServerLifecycleEvents.SERVER_STOPPED.register(s->active.clear());
 }
}
