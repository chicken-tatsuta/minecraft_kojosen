package net.stateful.hud.core;
import java.util.*;
import carpet.patches.EntityPlayerMPFake;
import carpet.fakes.ServerPlayerInterface;
import carpet.helpers.EntityPlayerActionPack;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.minecraft.commands.Commands;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import net.minecraft.core.BlockPos;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.GameType;
import net.minecraft.world.phys.*;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.Identifier;
import net.stateful.basic.BasicGuard;
import net.spell_engine.internals.casting.*;
/** Real Carpet ServerPlayers; pathfinding never creates mobs, changes terrain or teleports locomotion. */
public final class PlayerBots {
 static final String PREFIX="SFBot_";static final Map<String,Brain> bots=new LinkedHashMap<>();
 static final Map<String,Integer> skillCasts=new TreeMap<>();
 static int pendingFill;static long fillDeadline;static boolean autoStart,autoTest;
 static class Brain {String name;boolean spawning;long retry;List<BlockPos> path=List.of();int index;int plannedRole;boolean initialized;long nextPath,nextDecision;UUID castTarget;Vec3 last=Vec3.ZERO;long sample;int stuck;}
 static boolean ours(ServerPlayer p){return p instanceof EntityPlayerMPFake&&bots.containsKey(p.getScoreboardName());}
 public static boolean aiBot(ServerPlayer p){return p instanceof EntityPlayerMPFake&&p.entityTags().contains("sf_ai_bot");}
 static int state(MinecraftServer s){return FlowServer.score(s,"#state","sf1_rt");}
 public static void init(){
  CommandRegistrationCallback.EVENT.register((d,a,e)->d.register(Commands.literal("sfbot").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS))
   .then(Commands.literal("fill").executes(c->fill(c.getSource().getServer(),6)).then(Commands.argument("total",IntegerArgumentType.integer(1,6)).executes(c->fill(c.getSource().getServer(),IntegerArgumentType.getInteger(c,"total")))))
   .then(Commands.literal("clear").executes(c->{clear(c.getSource().getServer());return 1;}))
   .then(Commands.literal("path").then(Commands.argument("from",net.minecraft.commands.arguments.coordinates.BlockPosArgument.blockPos()).then(Commands.argument("to",net.minecraft.commands.arguments.coordinates.BlockPosArgument.blockPos()).executes(c->{var path=route(c.getSource().getLevel(),net.minecraft.commands.arguments.coordinates.BlockPosArgument.getBlockPos(c,"from"),net.minecraft.commands.arguments.coordinates.BlockPosArgument.getBlockPos(c,"to"));c.getSource().sendSuccess(()->Component.literal("AI_PATH "+path),false);return path.size();}))))
   .then(Commands.literal("status").executes(c->{c.getSource().sendSuccess(()->Component.literal("STATEFUL AI BOT: "+bots.keySet()+" casts="+skillCasts+" quake="+net.stateful.basic.TankQuake.casts+"/"+net.stateful.basic.TankQuake.pulses+"/"+net.stateful.basic.TankQuake.hits),false);return bots.size();}))));
  net.spell_engine.api.spell.event.SpellEvents.SPELL_CAST.register(e->{if(e.caster() instanceof ServerPlayer p&&ours(p))skillCasts.merge(e.spell().unwrapKey().orElseThrow().identifier().toString(),1,Integer::sum);});
  ServerTickEvents.START_SERVER_TICK.register(PlayerBots::tick);
  ServerLifecycleEvents.SERVER_STOPPING.register(s->{pendingFill=0;for(var p:s.getPlayerList()==null?List.<ServerPlayer>of():List.copyOf(s.getPlayerList().getPlayers()))if(aiBot(p))pack(p).stopAll();bots.clear();});
 }
 static EntityPlayerActionPack pack(ServerPlayer p){return ((ServerPlayerInterface)p).getActionPack();}
 static Vec3 lobby(MinecraftServer s){var f=s.getCommandStorage().get(Identifier.parse("stateful:field")).getCompoundOrEmpty("lobby");return new Vec3(f.getDoubleOr("x",0),f.getDoubleOr("y",-60),f.getDoubleOr("z",0));}
 static ServerLevel lobbyWorld(MinecraftServer s){var f=s.getCommandStorage().get(Identifier.parse("stateful:field")).getCompoundOrEmpty("lobby");for(var w:s.getAllLevels())if(w.dimension().identifier().toString().equals(f.getStringOr("dim","minecraft:overworld")))return w;return s.overworld();}
 public static int startWithAI(net.minecraft.commands.CommandSourceStack source,boolean test){var s=source.getServer();int st=state(s),phase=FlowServer.score(s,"#phase","sfui_rt");
  if(st!=0&&st!=4||phase==1||phase==2){source.sendFailure(Component.literal("試合/選択中です。先に /sf reset を実行してください。"));return 0;}
  if(test&&!s.getCommandStorage().get(Identifier.parse("stateful:lab")).getBooleanOr("allowed",false))return 0;
  for(var p:s.getPlayerList().getPlayers())if(!aiBot(p)&&!p.entityTags().contains("sfui_exclude")&&!net.fabricmc.fabric.api.networking.v1.ServerPlayNetworking.canSend(p,FlowPayload.TYPE)&&!(test&&p instanceof EntityPlayerMPFake)){source.sendFailure(Component.literal(p.getScoreboardName()+" に同じSTATEFUL MODが必要です。"));return 0;}
  boolean human=s.getPlayerList().getPlayers().stream().anyMatch(p->!aiBot(p)&&!p.entityTags().contains("sfui_exclude"));if(!human){source.sendFailure(Component.literal("参加する人間が必要です。"));return 0;}
  if(st==4)FlowServer.run(s,"function stateful:game/reset");autoStart=true;autoTest=test;pendingFill=6;fillDeadline=s.getTickCount()+600;
  source.sendSuccess(()->Component.literal("AIの空き枠補充後、キャラ選択を開きます。"),false);return 1;
 }
 static int fill(MinecraftServer s,int total){if(state(s)!=0||FlowServer.score(s,"#phase","sfui_rt")!=0)return 0;
  autoStart=false;pendingFill=total;fillDeadline=s.getTickCount()+600;FlowServer.run(s,"say [STATEFUL] 空き枠へプレイヤーBOTを追加します。完了後に /start。");return 1;}
 static void spawn(MinecraftServer s,Brain b){if(b.spawning||s.getTickCount()<b.retry)return;b.spawning=true;b.retry=s.getTickCount()+100;EntityPlayerMPFake.createFake(b.name,s,lobby(s),0,0,lobbyWorld(s).dimension(),GameType.SURVIVAL,false);}
 static void clear(MinecraftServer s){if(state(s)!=0||FlowServer.score(s,"#phase","sfui_rt")!=0)return;pendingFill=0;autoStart=false;for(var b:List.copyOf(bots.values())){var p=s.getPlayerList().getPlayerByName(b.name);if(p instanceof EntityPlayerMPFake f&&p.entityTags().contains("sf_ai_bot")){pack(p).stopAll();FlowServer.as(p,"function stateful:team/leave");f.kill(Component.literal("AI BOT removed"));}}bots.clear();}
 static void tick(MinecraftServer s){
  if(pendingFill>0){int count=(int)s.getPlayerList().getPlayers().stream().filter(p->!p.entityTags().contains("sfui_exclude")).count();
   if(count>=pendingFill&&bots.values().stream().allMatch(b->{var p=s.getPlayerList().getPlayerByName(b.name);return b.initialized&&p!=null&&p.entityTags().contains("sf_ai_bot");})){pendingFill=0;if(autoStart){autoStart=false;FlowServer.start(s.createCommandSourceStack(),autoTest);}else FlowServer.run(s,"say [STATEFUL] BOT補充完了。/start でキャラ選択。");}
   else if(s.getTickCount()>fillDeadline){pendingFill=0;autoStart=false;FlowServer.run(s,"say [STATEFUL] BOT補充がタイムアウトしました。/sfbot status を確認。");}
   else if(s.getTickCount()%20==0){long spawning=bots.values().stream().filter(b->s.getPlayerList().getPlayerByName(b.name)==null).count();if(count+spawning<pendingFill){for(int i=1;i<=6;i++){String name=PREFIX+i;if(s.getPlayerList().getPlayerByName(name)==null&&!bots.containsKey(name)){var b=new Brain();b.name=name;bots.put(name,b);spawn(s,b);break;}}}}
  }
  for(var b:List.copyOf(bots.values())){var p=s.getPlayerList().getPlayerByName(b.name);
   if(p==null){if(s.getTickCount()>=b.retry){b.spawning=false;if(state(s)==0||state(s)==3||state(s)==4||pendingFill>0)spawn(s,b);}continue;}
   if(!(p instanceof EntityPlayerMPFake)){bots.remove(b.name);continue;}b.spawning=false;p.addTag("sf_ai_bot");
   if(!b.initialized){b.initialized=true;if(state(s)==0&&FlowServer.score(s,"#phase","sfui_rt")==0){FlowServer.as(p,"function stateful:team/leave");FlowServer.as(p,"function stateful:champion/clear");}}
   var ap=pack(p);int phase=FlowServer.score(s,"#phase","sfui_rt");
   if(phase==1&&p.entityTags().contains("sfui_play")){ap.stopAll();if(HudServer.score(p,"sf2_role",0)==0){int role=b.plannedRole==0?choose(s,p):b.plannedRole;b.plannedRole=role;FlowServer.as(p,"sf pick "+role);}else if(HudServer.score(p,"sfui_ready",0)==0)FlowServer.as(p,"sf ready");continue;}
   b.plannedRole=0;
   if(!BasicGuard.canFight(p)||state(s)!=3){ap.stopAll();b.path=List.of();continue;}
   var interactor=((SpellCaster.Player)p).getInteractor();var process=interactor.process();
   if(process!=null){
    ap.stopMovement();var target=b.castTarget==null?null:p.level().getEntity(b.castTarget);
    if(target!=null&&target.isAlive())ap.lookAt(target.getEyePosition());
    var snap=snapshot(p,process.spell().value(),target);
    interactor.submitTargets(process.id(),snap);
    if(process.spell().value().active.cast.type==net.spell_engine.api.spell.Spell.Active.Cast.Type.CHARGE&&process.progress(p.level().getGameTime()).ratio()>=0.95F)interactor.requestEnd(process.id(),snap);
    continue;
   }
   int role=HudServer.score(p,"sf2_role",1);
   var enemies=p.level().getPlayers(t->t!=p&&BasicGuard.canFight(t)&&HudServer.side(t)!=HudServer.side(p)&&HudServer.side(t)>0&&!t.isInvisible()&&p.distanceToSqr(t)<32*32);
   var enemy=enemies.stream().filter(p::hasLineOfSight).min(Comparator.comparingDouble(t->p.distanceToSqr(t)*(0.6+0.4*t.getHealth()/t.getMaxHealth()))).orElse(null);
   double distance=enemy==null?Double.MAX_VALUE:p.distanceTo(enemy);
   if(s.getTickCount()>=b.nextDecision){b.nextDecision=s.getTickCount()+8;
    var hurt=p.level().getPlayers(t->BasicGuard.canFight(t)&&HudServer.side(t)==HudServer.side(p)&&p.distanceToSqr(t)<15*15&&p.hasLineOfSight(t)&&t.getHealth()<t.getMaxHealth()*0.85).stream().min(Comparator.comparingDouble(t->t.getHealth()/t.getMaxHealth())).orElse(null);
    boolean used=false;int nearby=(int)enemies.stream().filter(t->p.distanceToSqr(t)<8*8&&p.hasLineOfSight(t)).count();
    if(role==4){
     if(hurt!=null&&hurt.getHealth()/hurt.getMaxHealth()<0.5&&p.distanceTo(hurt)<8)used=cast(p,b,5,"support/ultimate",hurt);
     if(!used&&hurt!=null)used=cast(p,b,3,"support/heal",hurt);
     if(!used&&hurt!=null)used=cast(p,b,4,"support/protect",hurt);
     if(!used&&distance<22)used=cast(p,b,2,"support/bolt",enemy);
    }else if(role==3){
     if(nearby>=2||distance<7&&p.getHealth()<p.getMaxHealth()*0.6)used=cast(p,b,5,"tank/ultimate",enemy);
     if(!used&&distance<5&&p.getHealth()<p.getMaxHealth()*0.8)used=cast(p,b,4,"tank/guard",p);
     if(!used&&distance<10&&distance>3)used=cast(p,b,3,"tank/net",enemy);
     if(!used&&distance<4)used=cast(p,b,2,"tank/sweep",enemy);
    }else if(role==2){
     if(distance<35&&nearby>=2)used=cast(p,b,5,"mage/ultimate",enemy);
     if(!used&&distance<5)used=cast(p,b,4,"mage/root",enemy);
     if(!used&&distance<5)used=cast(p,b,3,"mage/explosion",enemy);
     if(!used&&distance<24)used=cast(p,b,2,"mage/bolt",enemy);
    }else{
     if(distance<9&&(nearby>=2||enemy.getHealth()<enemy.getMaxHealth()*0.5))used=cast(p,b,5,"assassin/ultimate",enemy);
     if(!used&&distance<12)used=cast(p,b,2,"assassin/strike",enemy);
    }
    if(used)continue;
   }
   Vec3 objective=objective(s,p);Vec3 goal=objective;
   double range=role==1?3:role==3?3.5:role==2?16:12;
   if(enemy!=null&&(distance<14||objective==null)){
    if((role==2||role==4)&&distance<5){
     ap.lookAt(enemy.getEyePosition());var away=p.position().subtract(enemy.position()).normalize().scale(0.8);var candidate=BlockPos.containing(p.position().add(away));
     if(walkable(p.level(),candidate)){ap.setForward(-0.75F);ap.setStrafing(0);continue;}
    }
    if(distance<=range){ap.stopMovement();ap.lookAt(enemy.getEyePosition());ap.setSlot(1);
     var id=Identifier.parse("stateful:"+switch(role){case 2->"mage";case 3->"tank";case 4->"support";default->"assassin";}+"/basic_attack");
     interactor.requestCast(id,new SpellCast.TargetSnapshot(List.of(enemy.getId()),null));continue;
    }
    goal=enemy.position();
   }
   if(goal==null){ap.stopMovement();continue;}
   if(s.getTickCount()>=b.nextPath||b.index>=b.path.size()){
    b.path=route(p.level(),p.blockPosition(),BlockPos.containing(goal));b.index=0;b.nextPath=s.getTickCount()+20;
   }
   if(b.index>=b.path.size()){ap.stopMovement();continue;}
   var point=b.path.get(b.index);var v=new Vec3(point.getX()+0.5,point.getY(),point.getZ()+0.5);
   if(p.position().subtract(v).horizontalDistance()<0.4&&Math.abs(p.getY()-v.y)<1.1){b.index++;ap.stopMovement();continue;}
   ap.lookAt(v.add(0,p.getEyeHeight(),0));ap.setForward(1);ap.setStrafing(0);
   if(p.onGround()&&point.getY()>p.getY()+0.35)ap.start(EntityPlayerActionPack.ActionType.JUMP,EntityPlayerActionPack.Action.once());
   if(s.getTickCount()>=b.sample){if(p.position().distanceToSqr(b.last)<0.1){b.stuck++;b.nextPath=0;}else b.stuck=0;b.last=p.position();b.sample=s.getTickCount()+20;if(b.stuck>=3){ap.stopMovement();b.nextPath=s.getTickCount()+40;b.stuck=0;}}
  }
 }
 static SpellCast.TargetSnapshot snapshot(ServerPlayer p,net.spell_engine.api.spell.Spell spell,net.minecraft.world.entity.Entity target){
  if(spell.target!=null&&spell.target.type==net.spell_engine.api.spell.Spell.Target.Type.AREA){
   var ids=p.level().getPlayers(t->BasicGuard.canFight(t)&&p.distanceToSqr(t)<=spell.range*spell.range&&Math.abs(p.getY()-t.getY())<=spell.range*0.5&&p.hasLineOfSight(t)).stream().map(ServerPlayer::getId).toList();
   return new SpellCast.TargetSnapshot(ids,null);
  }
  return new SpellCast.TargetSnapshot(target==null?List.of():List.of(target.getId()),null);
 }
 static boolean cast(ServerPlayer p,Brain b,int slot,String key,net.minecraft.world.entity.Entity target){
  var id=Identifier.parse("stateful:champion/"+key);var spell=net.spell_engine.api.spell.registry.SpellRegistry.from(p.level()).get(id).orElse(null);
  var caster=(SpellCaster.Player)p;if(spell==null||caster.getCooldownManager().getCooldownDuration(spell)>0)return false;
  pack(p).stopMovement();pack(p).setSlot(slot);if(target!=null)pack(p).lookAt(target.getEyePosition());b.castTarget=target==null?null:target.getUUID();
  caster.getInteractor().requestCast(id,snapshot(p,spell.value(),target));return caster.getInteractor().process()!=null||caster.getCooldownManager().getCooldownDuration(spell)>0;
 }
 static Vec3 objective(MinecraftServer s,ServerPlayer p){var points=s.getCommandStorage().get(Identifier.parse("stateful:points")).getCompoundOrEmpty("points");Vec3 best=null;double distance=Double.MAX_VALUE;
  for(String id:List.of("a","b")){var data=points.getCompoundOrEmpty(id);if(data.getIntOr("registered",0)!=1||data.getIntOr("enabled",0)!=1||!data.getStringOr("dim","").equals(p.level().dimension().identifier().toString())||FlowServer.score(s,"point."+id,"sf3_owner")==HudServer.side(p))continue;var v=new Vec3(data.getDoubleOr("x",0),data.getDoubleOr("y",0),data.getDoubleOr("z",0));double d=p.position().distanceToSqr(v);long allies=p.level().getPlayers(t->t!=p&&BasicGuard.canFight(t)&&HudServer.side(t)==HudServer.side(p)&&t.position().distanceToSqr(v)<14*14).size();d+=allies*180;if(d<distance){distance=d;best=v;}}
  return best;
 }
 static int choose(MinecraftServer s,ServerPlayer p){int[] counts=new int[5];for(var t:s.getPlayerList().getPlayers())if(t!=p&&HudServer.side(t)==HudServer.side(p)){int r=HudServer.score(t,"sf2_role",0);if(r==0&&bots.containsKey(t.getScoreboardName()))r=bots.get(t.getScoreboardName()).plannedRole;if(r>0&&r<5)counts[r]++;}if(counts[3]==0)return 3;if(counts[4]==0)return 4;return 2;}
 record Node(BlockPos pos,double cost,double priority){}
 static boolean walkable(ServerLevel w,BlockPos p){if(!w.hasChunkAt(p)||p.getY()<w.getMinY()+1||p.getY()>w.getMaxY()-3)return false;
  if(!w.getFluidState(p).isEmpty()||!w.getFluidState(p.below()).isEmpty())return false;
  var box=new AABB(p.getX()+0.2,p.getY()+0.01,p.getZ()+0.2,p.getX()+0.8,p.getY()+1.8,p.getZ()+0.8);
  if(w.getBlockCollisions(null,box).iterator().hasNext())return false;
  var below=w.getBlockState(p.below());var id=net.minecraft.core.registries.BuiltInRegistries.BLOCK.getKey(below.getBlock()).getPath();
  return !below.getCollisionShape(w,p.below()).isEmpty()&&!Set.of("magma_block","campfire","soul_campfire","cactus","fire").contains(id);
 }
 static double heuristic(BlockPos a,BlockPos b){return Math.abs(a.getX()-b.getX())+Math.abs(a.getZ()-b.getZ())+Math.abs(a.getY()-b.getY());}
 public static List<BlockPos> route(ServerLevel w,BlockPos start,BlockPos goal){
  var open=new PriorityQueue<Node>(Comparator.comparingDouble(Node::priority));var costs=new HashMap<BlockPos,Double>();var prev=new HashMap<BlockPos,BlockPos>();open.add(new Node(start,0,heuristic(start,goal)));costs.put(start,0.0);BlockPos best=start;double bestH=heuristic(start,goal);int visited=0;
  while(!open.isEmpty()&&visited++<1500){var n=open.poll();if(n.cost()>costs.getOrDefault(n.pos(),Double.MAX_VALUE))continue;double h=heuristic(n.pos(),goal);if(h<bestH){best=n.pos();bestH=h;}if(h<=1)break;
   for(int[] delta:new int[][]{{1,0},{-1,0},{0,1},{0,-1}})for(int dy:new int[]{0,1,-1}){
    var next=n.pos().offset(delta[0],dy,delta[1]);if(start.distSqr(next)>48*48||!walkable(w,next))continue;
    if(dy>0&&w.getBlockCollisions(null,new AABB(n.pos().getX()+0.2,n.pos().getY()+1.01,n.pos().getZ()+0.2,n.pos().getX()+0.8,n.pos().getY()+2.8,n.pos().getZ()+0.8)).iterator().hasNext())continue;
    double g=n.cost()+1+Math.abs(dy)*0.3;if(g>=costs.getOrDefault(next,Double.MAX_VALUE))continue;costs.put(next,g);prev.put(next,n.pos());open.add(new Node(next,g,g+heuristic(next,goal)));break;
   }
  }
  if(best.equals(start))return List.of();var path=new ArrayList<BlockPos>();for(BlockPos at=best;at!=null&&!at.equals(start);at=prev.get(at))path.add(at);Collections.reverse(path);return path;
 }
}
