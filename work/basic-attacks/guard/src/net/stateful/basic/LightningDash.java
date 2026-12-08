package net.stateful.basic;
import java.util.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.world.phys.*;
import net.minecraft.world.level.ClipContext;
import net.minecraft.world.entity.LivingEntity;
import net.spell_engine.api.spell.event.SpellHandlers;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.internals.SpellExecution;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.internals.target.EntityRelations;
import net.spell_engine.internals.target.EntityRelation;
public final class LightningDash {
 static class Cut {ServerPlayer p;ServerLevel world;UUID target;int gen,epoch,step;long due;}
 static final List<Cut> cuts=new ArrayList<>();
 static boolean validTarget(ServerPlayer p,LivingEntity t){return t!=p&&t.isAlive()&&!t.isSpectator()&&EntityRelations.getRelation(p,t)==EntityRelation.HOSTILE&&(!(t instanceof ServerPlayer other)||BasicGuard.canFight(other)||(p.entityTags().contains("sf2_test")&&other.entityTags().contains("sf2_target")));}
 public static boolean launch(ServerPlayer p){
  if(!BasicGuard.canFight(p))return false;var world=p.level();var start=p.position();var dir=new Vec3(p.getLookAngle().x,0,p.getLookAngle().z);if(dir.lengthSqr()<0.01)return false;dir=dir.normalize();
  Vec3 end=start; // Sweep the player's complete collision box, including headroom. Stop before walls.
  for(double d=0.25;d<=10;d+=0.25){var candidate=start.add(dir.scale(d));if(world.getBlockCollisions(p,p.getBoundingBox().move(candidate.subtract(start))).iterator().hasNext())break;end=candidate;}
  // Require support at landing; retreat from ledges instead of teleporting over the void.
  while(end.distanceToSqr(start)>0.1&&!world.getBlockCollisions(p,p.getBoundingBox().move(end.subtract(start)).move(0,-0.6,0)).iterator().hasNext())end=end.subtract(dir.scale(0.25));
  double length=end.distanceTo(start);if(length<0.5)return false;
  var from=start.add(0,0.9,0);var to=end.add(0,0.9,0);
  for(var t:world.getEntitiesOfClass(LivingEntity.class,new AABB(from,to).inflate(1.5))){
   if(!validTarget(p,t)||t.getBoundingBox().inflate(1.0,0.4,1.0).clip(from,to).isEmpty()&&!t.getBoundingBox().inflate(1).contains(from))continue;
   if(world.clip(new ClipContext(from,t.getBoundingBox().getCenter(),ClipContext.Block.COLLIDER,ClipContext.Fluid.NONE,p)).getType()!=HitResult.Type.MISS)continue;
   var c=new Cut();c.p=p;c.world=world;c.target=t.getUUID();c.gen=BasicGuard.score(p,"sf2_gen",null);c.epoch=BasicGuard.score(p,"sf1_rt","#epoch");c.due=world.getGameTime()+4;cuts.add(c);
  }
  p.teleportTo(end.x,end.y,end.z);
  net.spell_engine.fx.ParticleHelper.sendBatches(p,java.util.List.of(CombatPolish.ring(0.8F,0x60E0FFFFL,12)));
  for(double d=0;d<=length;d+=0.3){var v=from.add(dir.scale(d));world.sendParticles(ParticleTypes.ELECTRIC_SPARK,v.x,v.y,v.z,2,0.08,0.15,0.08,0.03);world.sendParticles(ParticleTypes.END_ROD,v.x,v.y,v.z,1,0.02,0.02,0.02,0);}
  CombatPolish.privateSound(p,"spell_engine:weapon_dagger_throw",0.8F,0.7F);return true;
 }
 public static void init(){
  new Cut(); // Resolve the delayed-hit class during startup, never for the first time mid-cast.
  net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback.EVENT.register((d,a,e)->d.register(net.minecraft.commands.Commands.literal("sf_dash_probe").requires(c->c.getEntity()==null).then(net.minecraft.commands.Commands.argument("caster",net.minecraft.commands.arguments.EntityArgument.player()).executes(c->{var p=net.minecraft.commands.arguments.EntityArgument.getPlayer(c,"caster");return BasicGuard.score(p,"sfba_rt","#test")==1&&launch(p)?1:0;}))));

  SpellHandlers.registerCustomImpact(Identifier.parse("stateful:lightning_dash"),(spell,power,caster,target,context)->new SpellHandlers.ImpactResult(caster instanceof ServerPlayer p&&launch(p),false));
  ServerTickEvents.END_SERVER_TICK.register(server->{var it=cuts.iterator();while(it.hasNext()){
   var c=it.next();var p=c.p;var t=c.world.getEntity(c.target);
   if(p.hasDisconnected()||p.level()!=c.world||!BasicGuard.canFight(p)||BasicGuard.score(p,"sf2_gen",null)!=c.gen||BasicGuard.score(p,"sf1_rt","#epoch")!=c.epoch||!(t instanceof LivingEntity l)||!validTarget(p,l)){it.remove();continue;}
   if(c.world.getGameTime()<c.due)continue;
   var hit=SpellRegistry.from(c.world).get(Identifier.parse(c.step==5?"stateful:combat/lightning_finish":"stateful:combat/lightning_cut")).orElse(null);
   if(hit!=null&&SpellImpacts.performImpacts(c.world,p,t,p,hit,hit.value().impacts,new SpellExecution.ImpactContext())){
    p.sendSystemMessage(net.minecraft.network.chat.Component.literal("閃光六連  "+(c.step+1)+" HIT"),true);
    CombatPolish.privateSound(p,"spell_engine:weapon_dagger_impact",0.7F,0.8F+c.step*0.14F);
    var v=t.getBoundingBox().getCenter();c.world.sendParticles(ParticleTypes.SWEEP_ATTACK,v.x,v.y,v.z,1,0.2,0.2,0.2,0);c.world.sendParticles(ParticleTypes.ELECTRIC_SPARK,v.x,v.y,v.z,8,0.3,0.4,0.3,0.05);
    if(BasicGuard.score(p,"sfba_rt","#test")==1)System.out.println("[LIGHTNING_CUT] step="+(c.step+1)+" target="+t.getScoreboardName()+" hp="+l.getHealth());
   }
   c.step++;c.due+=2;if(c.step>=6)it.remove();
  }});
  ServerLifecycleEvents.SERVER_STOPPED.register(s->cuts.clear());
 }
}
