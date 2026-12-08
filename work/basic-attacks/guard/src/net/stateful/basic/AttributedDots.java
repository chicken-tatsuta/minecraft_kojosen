package net.stateful.basic;
import java.util.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayConnectionEvents;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import com.mojang.brigadier.arguments.StringArgumentType;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.damagesource.DamageSource;
import net.spell_engine.api.spell.event.SpellHandlers;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.api.spell.fx.ParticleGroup;
import net.spell_engine.fx.ParticleHelper;
import net.spell_engine.internals.SpellExecution;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.internals.target.EntityRelations;
import net.spell_engine.internals.target.SpellTarget;
import net.spell_power.api.SpellPower;

/** Owned scheduled damage, never vanilla fire ticks/poison with their anonymous source. */
public final class AttributedDots {
 public record Attribution(UUID attacker,UUID target,String originalSkill,String kind,String team){}
 private record Key(UUID target,String kind){}
 private static final class Dot {
  LivingEntity victim; Attribution attribution; int ownerGeneration,victimGeneration,epoch,state,interval; long next,until; boolean lab;
 }
 private static final Map<Key,Dot> active=new LinkedHashMap<>();
 private static final ThreadLocal<Attribution> executing=new ThreadLocal<>();
 public static Optional<Attribution> resolveFatal(LivingEntity victim,DamageSource source){
  var a=executing.get();return a!=null&&a.target().equals(victim.getUUID())&&source.getEntity()!=null&&a.attacker().equals(source.getEntity().getUUID())?Optional.of(a):Optional.empty();
 }
 private static String team(ServerPlayer p){return p.getTeam()==null?"":p.getTeam().getName();}
 public static void init(){
  for(String kind:List.of("burn","poison"))SpellHandlers.registerCustomImpact(Identifier.parse("stateful:dot/"+kind),(spell,power,caster,target,context)->{
   if(!(caster instanceof ServerPlayer p)||!(target instanceof LivingEntity t)||!BasicGuard.canFight(p)||!t.isAlive()
     ||p.level()!=t.level()||!EntityRelations.actionAllowed(SpellTarget.FocusMode.DIRECT,SpellTarget.Intent.HARMFUL,p,t)
     ||kind.equals("burn")&&(t.fireImmune()||t.isInWater()))return new SpellHandlers.ImpactResult(false,false);
   float seconds=kind.equals("burn")?5:8;int interval=kind.equals("burn")?20:25;
   for(var impact:spell.value().impacts){var a=impact.action;
    if(a.custom==null||!a.custom.handler.equals("stateful:dot/"+kind))continue;
    if(kind.equals("burn")&&a.fire!=null)seconds=a.fire.duration;
    if(kind.equals("poison")&&a.status_effect!=null){seconds=a.status_effect.duration;interval=Math.max(1,25>>Math.min(4,Math.max(0,a.status_effect.amplifier)));}
    break;
   }
   if(!Float.isFinite(seconds)||seconds<=0)return new SpellHandlers.ImpactResult(false,false);
   long now=p.level().getGameTime();var key=new Key(t.getUUID(),kind);var old=active.get(key);var d=new Dot();
   d.victim=t;d.attribution=new Attribution(p.getUUID(),t.getUUID(),spell.unwrapKey().orElseThrow().identifier().toString(),kind,team(p));
   d.ownerGeneration=BasicGuard.score(p,"sf2_gen",null);d.victimGeneration=t instanceof ServerPlayer v?BasicGuard.score(v,"sf2_gen",null):-999;
   d.epoch=BasicGuard.score(p,"sf1_rt","#epoch");d.state=BasicGuard.score(p,"sf1_rt","#state");d.lab=p.entityTags().contains("sf2_test");
   d.interval=interval;d.until=now+Math.min(12000,Math.max(1,(int)Math.ceil(seconds*20)));
   // Reapplication changes owner/duration, but cannot indefinitely postpone the pending tick.
   d.next=old==null?now+interval:Math.min(old.next,now+interval);active.put(key,d);
   return new SpellHandlers.ImpactResult(true,false);
  });
  ServerTickEvents.END_SERVER_TICK.register(server->{
   for(var entry:new ArrayList<>(active.entrySet())){
    var d=entry.getValue();if(active.get(entry.getKey())!=d)continue;
    var p=server.getPlayerList().getPlayer(d.attribution.attacker());var t=d.victim;
    boolean invalid=p==null||!t.isAlive()||t.isRemoved();
    if(!invalid){invalid=p.level()!=t.level()||!team(p).equals(d.attribution.team())
     ||BasicGuard.score(p,"sf2_gen",null)!=d.ownerGeneration||BasicGuard.score(p,"sf1_rt","#epoch")!=d.epoch
     ||BasicGuard.score(p,"sf1_rt","#state")!=d.state||!(d.state==0||d.state==3)
     ||d.lab&&!p.entityTags().contains("sf2_test")||!d.lab&&!p.entityTags().contains("sf1_enrolled")
     ||t instanceof ServerPlayer v&&(v.isSpectator()||BasicGuard.score(v,"sf2_gen",null)!=d.victimGeneration)
     ||!EntityRelations.actionAllowed(SpellTarget.FocusMode.DIRECT,SpellTarget.Intent.HARMFUL,p,t)
     ||d.attribution.kind().equals("burn")&&t.isInWater();}
    if(invalid){active.remove(entry.getKey(),d);continue;}
    long now=p.level().getGameTime();if(now>d.until){active.remove(entry.getKey(),d);continue;}
    if(now>=d.next){
     var spell=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:dot/"+d.attribution.kind()+"_tick")).orElse(null);
     if(spell==null){active.remove(entry.getKey(),d);continue;}
     var previous=executing.get();executing.set(d.attribution);
     try{var power=new SpellPower.Result(spell.value().school,1,0,1);
      SpellImpacts.performImpacts(p.level(),p,t,p,spell,spell.value().impacts,new SpellExecution.ImpactContext().power(power));
     }finally{if(previous==null)executing.remove();else executing.set(previous);}
     d.next=now+d.interval;
    }
    if(active.get(entry.getKey())==d&&t.isAlive()&&now%10==0)visual(t,d.attribution.kind());
    if(now>=d.until)active.remove(entry.getKey(),d);
   }
  });
  ServerLivingEntityEvents.AFTER_DEATH.register((victim,source)->{
   resolveFatal(victim,source).ifPresent(a->System.out.println("[STATEFUL_DOT_KILL] attacker="+a.attacker()+" team="+a.team()+" skill="+a.originalSkill()+" kind="+a.kind()+" target="+a.target()));
   clearTarget(victim.getUUID());
  });
  ServerPlayConnectionEvents.DISCONNECT.register((h,s)->clearPlayer(h.player.getUUID()));
  ServerLifecycleEvents.SERVER_STOPPING.register(s->{active.clear();executing.remove();});
  CommandRegistrationCallback.EVENT.register((dispatcher,access,environment)->{
   var root=Commands.literal("stateful_dot").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS));
   root.then(Commands.literal("clear").then(Commands.argument("targets",EntityArgument.entities()).executes(c->{int n=0;for(var t:EntityArgument.getEntities(c,"targets"))n+=clearTarget(t.getUUID());return n;})));
   root.then(Commands.literal("status").executes(c->{c.getSource().sendSuccess(()->Component.literal("STATEFUL active DoTs: "+active.size()),false);return active.size();}));
   root.then(Commands.literal("apply").then(Commands.argument("caster",EntityArgument.player()).then(Commands.argument("target",EntityArgument.entity()).then(Commands.argument("kind",StringArgumentType.word()).executes(c->{
    var p=EntityArgument.getPlayer(c,"caster");if(!p.entityTags().contains("sf2_test")||BasicGuard.score(p,"sf1_rt","#state")!=0)return 0;
    var k=StringArgumentType.getString(c,"kind");if(!k.equals("burn")&&!k.equals("poison"))return 0;var t=EntityArgument.getEntity(c,"target");
    var spell=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:"+(k.equals("burn")?"fire":"poison"))).orElseThrow();
    return SpellImpacts.performImpacts(p.level(),p,t,p,spell,spell.value().impacts,new SpellExecution.ImpactContext())?1:0;
   })))));
   dispatcher.register(root);
  });
 }
 public static int clearTarget(UUID id){int before=active.size();active.keySet().removeIf(k->k.target().equals(id));return before-active.size();}
 private static void clearPlayer(UUID id){active.entrySet().removeIf(e->e.getKey().target().equals(id)||e.getValue().attribution.attacker().equals(id));}
 private static void visual(LivingEntity t,String kind){
  var fx=new ParticleGroup();fx.id=kind.equals("burn")?"minecraft:flame":"spell_engine:magic_spark";fx.appearance.color=kind.equals("burn")?0xFF8020FFL:0x80FF40FFL;
  fx.appearance.scale=0.2F;fx.batch.count=2;fx.batch.shape=ParticleGroup.Shape.SPHERE;fx.batch.vertical_origin=0.5F;ParticleHelper.sendBatches(t,List.of(fx));
 }
}
