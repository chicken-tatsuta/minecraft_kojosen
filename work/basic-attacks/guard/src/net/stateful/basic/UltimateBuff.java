package net.stateful.basic;
import java.util.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayConnectionEvents;
import net.minecraft.core.Holder;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.resources.Identifier;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.entity.ai.attributes.Attribute;
import net.minecraft.world.entity.ai.attributes.Attributes;
import net.minecraft.world.entity.ai.attributes.AttributeModifier;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.spell_engine.api.spell.event.SpellEvents;
import net.spell_engine.api.spell.fx.ParticleGroup;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.fx.ParticleHelper;
import net.spell_engine.internals.casting.SpellCaster;
import net.spell_engine.internals.casting.SpellCast;

/** Six seconds of role-specific self empowerment after a completed ultimate release. */
public final class UltimateBuff {
 private static final Identifier SPEED=Identifier.parse("stateful:ultimate_speed"),ARMOR=Identifier.parse("stateful:ultimate_armor"),KB=Identifier.parse("stateful:ultimate_knockback"),HEAL=Identifier.parse("stateful:ultimate_healing");
 private static final Map<UUID,Buff> active=new HashMap<>();
 private static final String TAG="sf_ult_buff:";
 private record Buff(ServerPlayer player,int role,int generation,int epoch,int state,long until){}
 private static Holder<Attribute> healing(){return BuiltInRegistries.ATTRIBUTE.get(Identifier.parse("spell_power:healing")).orElseThrow();}
 public static void init(){
  SpellEvents.SPELL_CAST.register(e->{
   if(!(e.caster() instanceof ServerPlayer p)||!BasicGuard.canFight(p)||e.action()!=SpellCast.Action.RELEASE)return;
   var id=e.spell().unwrapKey().orElseThrow().identifier();int role=BasicGuard.score(p,"sf2_role",null);
   String r=switch(role){case 1->"assassin";case 2->"mage";case 3->"tank";case 4->"support";default->"";};
   if(!id.toString().equals("stateful:champion/"+r+"/ultimate"))return;
   grant(p,role);
  });
  ServerTickEvents.END_SERVER_TICK.register(server->{
   for(var b:new ArrayList<>(active.values())){
    var p=b.player();if(server.getPlayerList().getPlayer(p.getUUID())!=p||!BasicGuard.canFight(p)||p.level().getGameTime()>=b.until()
      ||BasicGuard.score(p,"sf2_gen",null)!=b.generation()||BasicGuard.score(p,"sf1_rt","#epoch")!=b.epoch()
      ||BasicGuard.score(p,"sf1_rt","#state")!=b.state()){clear(p);continue;}
    if(p.level().getGameTime()%4==0)visual(p,b.role());
   }
  });
  ServerLivingEntityEvents.AFTER_DEATH.register((e,s)->{if(e instanceof ServerPlayer p)clear(p);});
  ServerPlayConnectionEvents.DISCONNECT.register((h,s)->clear(h.player));
  ServerPlayConnectionEvents.JOIN.register((h,n,s)->clear(h.player));
  ServerLifecycleEvents.SERVER_STOPPING.register(s->{for(var b:new ArrayList<>(active.values()))clear(b.player());});
  ServerLifecycleEvents.SERVER_STOPPED.register(s->active.clear());
 }
 private static void modify(ServerPlayer p,Holder<Attribute> type,Identifier id,double value,AttributeModifier.Operation op){var a=p.getAttribute(type);if(a!=null){a.removeModifier(id);a.addTransientModifier(new AttributeModifier(id,value,op));}}
 private static void grant(ServerPlayer p,int role){
  clear(p);double speed=switch(role){case 1->0.4;case 2,3->0.3;default->0.35;};
  modify(p,Attributes.MOVEMENT_SPEED,SPEED,speed,AttributeModifier.Operation.ADD_MULTIPLIED_TOTAL);
  if(role==3){modify(p,Attributes.ARMOR,ARMOR,6,AttributeModifier.Operation.ADD_VALUE);modify(p,Attributes.KNOCKBACK_RESISTANCE,KB,0.4,AttributeModifier.Operation.ADD_VALUE);}
  if(role==4)modify(p,healing(),HEAL,0.5,AttributeModifier.Operation.ADD_MULTIPLIED_TOTAL);
  active.put(p.getUUID(),new Buff(p,role,BasicGuard.score(p,"sf2_gen",null),BasicGuard.score(p,"sf1_rt","#epoch"),BasicGuard.score(p,"sf1_rt","#state"),p.level().getGameTime()+120));
  p.addTag(TAG+role);
  // Only the three ordinary champion skills, never the basic attack or ultimate.
  if(role==2||role==4){String r=role==2?"mage":"support";double factor=role==2?0.6:0.7;
   var cd=((SpellCaster.Player)p).getCooldownManager();
   for(String key:(role==2?List.of("bolt","explosion","root"):List.of("bolt","heal","protect"))){
    var spell=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:champion/"+r+"/"+key)).orElse(null);
    if(spell!=null){int left=cd.getCooldownDuration(spell);if(left>0)cd.set(spell,(int)Math.ceil(left*factor));}
   }
  }
  p.level().playSound(null,p.getX(),p.getY(),p.getZ(),SoundEvents.BEACON_POWER_SELECT,SoundSource.PLAYERS,0.7F,role==3?0.75F:1.3F);
  visual(p,role);
 }
 public static int basicTicks(Player p,int original){var b=active.get(p.getUUID());return b!=null&&b.role()==1&&p.level().getGameTime()<b.until()&&BasicGuard.canFight(p)&&BasicGuard.score(p,"sf2_gen",null)==b.generation()?(int)Math.ceil(original*0.75):original;}
 public static void clear(ServerPlayer p){
  active.remove(p.getUUID());
  for(var pair:List.of(Map.entry(Attributes.MOVEMENT_SPEED,SPEED),Map.entry(Attributes.ARMOR,ARMOR),Map.entry(Attributes.KNOCKBACK_RESISTANCE,KB),Map.entry(healing(),HEAL))){var a=p.getAttribute(pair.getKey());if(a!=null)a.removeModifier(pair.getValue());}
  for(var t:new HashSet<>(p.entityTags()))if(t.startsWith(TAG))p.removeTag(t);
 }
 private static void visual(ServerPlayer p,int role){
  long color=switch(role){case 1->0x40E8FFFFL;case 2->0xFF4030FFL;case 3->0x40FF70FFL;default->0xFFE040FFL;};
  var fx=new ParticleGroup();fx.id="spell_engine:magic_spark";fx.appearance.color=color;fx.appearance.scale=0.19F;fx.appearance.glow=true;
  fx.appearance.motion=ParticleGroup.Motion.STATIC;fx.appearance.playback_speed=4;fx.batch.count=1;fx.batch.shape=ParticleGroup.Shape.NONE;
  for(int i=0;i<8;i++){double a=p.level().getGameTime()*0.16+i*Math.PI/4;ParticleHelper.sendBatches(p.position().add(Math.cos(a)*0.85,0.2+i*0.2,Math.sin(a)*0.85),p,List.of(fx));}
 }
}
