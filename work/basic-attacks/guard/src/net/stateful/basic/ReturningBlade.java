package net.stateful.basic;
import java.util.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.phys.AABB;
import net.minecraft.world.level.ClipContext;
import net.minecraft.world.phys.HitResult;
import net.minecraft.world.entity.LivingEntity;
import net.spell_engine.api.spell.event.SpellHandlers;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.internals.SpellExecution;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.internals.target.EntityRelations;
import net.spell_engine.internals.target.EntityRelation;
public final class ReturningBlade {
 static class Blade {ServerPlayer owner;Vec3 pos,dir;int age,gen,epoch;String modelTag;net.minecraft.world.entity.Entity model;Identifier dim;boolean returning;Set<UUID> hits=new HashSet<>();}
 static final List<Blade> blades=new ArrayList<>();
 public static void init(){
  ServerLifecycleEvents.SERVER_STARTED.register(server->{for(var world:server.getAllLevels())server.getCommands().performPrefixedCommand(server.createCommandSourceStack().withLevel(world).withSuppressedOutput(),"kill @e[type=minecraft:item_display,tag=sf_blade_visual]");});

  net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback.EVENT.register((d,a,e)->d.register(net.minecraft.commands.Commands.literal("sf_blade_probe").requires(c->c.getEntity()==null).then(net.minecraft.commands.Commands.argument("caster",net.minecraft.commands.arguments.EntityArgument.player()).executes(c->{var p=net.minecraft.commands.arguments.EntityArgument.getPlayer(c,"caster");if(BasicGuard.score(p,"sfba_rt","#test")!=1)return 0;var spell=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:champion/assassin/escape")).orElseThrow();return SpellHandlers.customImpact.get("stateful:returning_blade").onSpellImpact(spell,null,p,p,new SpellExecution.ImpactContext()).success()?1:0;}))));

  SpellHandlers.registerCustomImpact(Identifier.parse("stateful:returning_blade"),(spell,power,caster,target,context)->{
   if(!(caster instanceof ServerPlayer p)||!BasicGuard.canFight(p))return new SpellHandlers.ImpactResult(false,false);
   for(int fan=-1;fan<=1;fan++){
   Blade b=new Blade();b.owner=p;b.dim=p.level().dimension().identifier();b.pos=p.getEyePosition().add(0,-0.2,0);b.dir=p.getLookAngle().normalize().yRot((float)Math.toRadians(fan*12));b.gen=BasicGuard.score(p,"sf2_gen",null);b.epoch=BasicGuard.score(p,"sf1_rt","#epoch");String tag="sf_blade_"+java.util.UUID.randomUUID().toString().replace("-","");
   b.modelTag=tag;
   p.level().getServer().getCommands().performPrefixedCommand(p.level().getServer().createCommandSourceStack().withLevel(p.level()).withPosition(p.position()).withSuppressedOutput(),"summon minecraft:item_display ~ ~1.4 ~ {Tags:[\"sf_blade_visual\",\""+tag+"\"],item:{id:\"rogues:iron_dagger\",count:1},item_display:\"fixed\"}");
   for(var entity:p.level().getAllEntities()){if(entity instanceof net.minecraft.world.entity.Display.ItemDisplay && entity.entityTags().contains(tag)){b.model=entity;break;}}
   blades.add(b);}
   return new SpellHandlers.ImpactResult(true,false);
  });
  ServerTickEvents.END_SERVER_TICK.register(server->{var it=blades.iterator();while(it.hasNext()){
   var b=it.next();var p=b.owner;
   if(b.model==null)for(var entity:p.level().getAllEntities()){if(entity instanceof net.minecraft.world.entity.Display.ItemDisplay&&entity.entityTags().contains(b.modelTag)){b.model=entity;break;}}
   if(!p.level().dimension().identifier().equals(b.dim)||!BasicGuard.canFight(p)||p.hasDisconnected()||b.gen!=BasicGuard.score(p,"sf2_gen",null)||b.epoch!=BasicGuard.score(p,"sf1_rt","#epoch")||++b.age>80){if(b.model!=null)b.model.discard();it.remove();continue;}
   var world=p.level();var destination=p.getEyePosition().add(0,-0.2,0);
   if(b.returning&&b.pos.distanceTo(destination)<0.9){if(b.model!=null)b.model.discard();it.remove();continue;}
   var direction=b.returning?destination.subtract(b.pos).normalize():b.dir;var next=b.pos.add(direction.scale(0.8));
   var wall=world.clip(new ClipContext(b.pos,next,ClipContext.Block.COLLIDER,ClipContext.Fluid.NONE,p));
   if(wall.getType()!=HitResult.Type.MISS){if(b.returning){if(b.model!=null)b.model.discard();it.remove();continue;}b.returning=true;b.hits.clear();continue;}
   for(var t:world.getEntitiesOfClass(LivingEntity.class,new AABB(b.pos,next).inflate(0.5))){
    if(t==p||!t.isAlive()||EntityRelations.getRelation(p,t)!=EntityRelation.HOSTILE||b.hits.contains(t.getUUID()))continue;
    if(t instanceof ServerPlayer other&&!BasicGuard.canFight(other)
      &&!(p.entityTags().contains("sf2_test")&&other.entityTags().contains("sf2_target")))continue;
    if(t.getBoundingBox().inflate(0.35).clip(b.pos,next).isEmpty()&&!t.getBoundingBox().inflate(0.35).contains(b.pos))continue;
    var hit=SpellRegistry.from(world).get(Identifier.parse("stateful:combat/returning_blade_hit")).orElse(null);
    if(hit!=null){boolean success=SpellImpacts.performImpacts(world,p,t,p,hit,hit.value().impacts,new SpellExecution.ImpactContext());if(success){b.hits.add(t.getUUID());p.sendSystemMessage(net.minecraft.network.chat.Component.literal((b.returning?"帰り":"行き")+"の刃 HIT"),true);CombatPolish.privateSound(p,"minecraft:entity.arrow.hit_player",0.5F,b.returning?1.6F:1.2F);}
     if(BasicGuard.score(p,"sfba_rt","#test")==1)System.out.println("[BLADE_HIT] target="+t.getScoreboardName()+" return="+b.returning+" success="+success+" hp="+t.getHealth());}
   }
   b.pos=next;if(b.model!=null){b.model.setPos(next.x,next.y,next.z);b.model.setYRot(b.age*36F);}
   if(!b.returning&&b.age>=15){b.returning=true;b.hits.clear();}
  }});
  ServerLifecycleEvents.SERVER_STOPPING.register(s->{for(var b:blades)if(b.model!=null)b.model.discard();blades.clear();});
 }
}
