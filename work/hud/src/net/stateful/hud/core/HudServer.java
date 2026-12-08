package net.stateful.hud.core;
import java.util.*;
import com.google.gson.Gson;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayNetworking;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.minecraft.commands.Commands;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.Identifier;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.scores.ScoreHolder;
import net.minecraft.nbt.CompoundTag;
import net.spell_engine.internals.casting.SpellCaster;
import net.stateful.basic.AttributedDots;
import static net.stateful.hud.core.Model.*;
public final class HudServer {
 public static final Gson GSON=new Gson();
 private static int previousState=-1,previousEpoch=-1,previousRed=-1,previousBlue=-1;private static long seq;
 private static final int[] owners={-1,-1,-1};private static final boolean[] wiped=new boolean[3];
 private static final Map<String,Boolean> previousWaiting=new HashMap<>();
 private static final Map<UUID,Integer> streak=new HashMap<>(),multi=new HashMap<>();private static final Map<UUID,Long> killAt=new HashMap<>();
 private static final ArrayDeque<Event> history=new ArrayDeque<>();
 public static int score(MinecraftServer s,String holder,String objective,int fallback){var b=s.getScoreboard();var o=b.getObjective(objective);if(o==null)return fallback;var n=b.getPlayerScoreInfo(ScoreHolder.forNameOnly(holder),o);return n==null?fallback:n.value();}
 public static int score(ServerPlayer p,String o,int f){return score(p.level().getServer(),p.getScoreboardName(),o,f);}
 public static int side(ServerPlayer p){return p.getTeam()==null?0:switch(p.getTeam().getName()){case "stateful_red"->1;case "stateful_blue"->2;default->0;};}
 public static boolean playing(MinecraftServer s,ServerPlayer p){return score(s,"#state","sf1_rt",0)==3&&p.entityTags().contains("sf1_enrolled")&&p.entityTags().contains("sf1_active")&&score(p,"sf1_epoch",-1)==score(s,"#epoch","sf1_rt",-2)&&score(p,"sf1_side",0)>0;}
 public static void init(){
  ServerTickEvents.END_SERVER_TICK.register(HudServer::tick);
  ServerLivingEntityEvents.AFTER_DEATH.register((victim,source)->{
   if(!(victim instanceof ServerPlayer v))return;var s=v.level().getServer();if(!playing(s,v)||score(v,"sf1_wait",0)>0)return;
   var k=source.getEntity() instanceof ServerPlayer p?p:null;
   if(k==v||k!=null&&(!playing(s,k)||side(k)==side(v)))k=null;
   String skill=AttributedDots.resolveFatal(v,source).map(x->x.originalSkill()).orElseGet(()->SkillTrace.current(v,source));
   if(skill.isEmpty()&&k!=null){var melee=((SpellCaster.Player)k).getActiveMeleeSkill();if(melee!=null)skill=melee.unwrapKey().orElseThrow().identifier().toString();}
   int victimStreak=streak.getOrDefault(v.getUUID(),0);streak.remove(v.getUUID());multi.remove(v.getUUID());killAt.remove(v.getUUID());
   publish(s,new Event(++seq,"kill",0,0,k==null?"環境":k.getScoreboardName(),v.getScoreboardName(),k==null?0:side(k),side(v),skill,"",""));
   publish(s,new Event(++seq,"death",80,side(v),"",v.getScoreboardName(),0,side(v),"","",v.getUUID().toString()));
   if(k!=null){long now=s.overworld().getGameTime();int n=now-killAt.getOrDefault(k.getUUID(),-1000L)<=200?multi.getOrDefault(k.getUUID(),0)+1:1;
    killAt.put(k.getUUID(),now);multi.put(k.getUUID(),n);streak.merge(k.getUUID(),1,Integer::sum);
    if(n==2||n==3)publish(s,new Event(++seq,n==2?"double":"triple",60,side(k),k.getScoreboardName(),v.getScoreboardName(),side(k),side(v),skill,"",""));
    if(victimStreak>=3)publish(s,new Event(++seq,"shutdown",65,side(k),k.getScoreboardName(),v.getScoreboardName(),side(k),side(v),skill,"",""));
   }
  });
  ServerLifecycleEvents.SERVER_STOPPED.register(s->{previousState=-1;previousEpoch=-1;previousWaiting.clear();streak.clear();multi.clear();killAt.clear();history.clear();Arrays.fill(owners,-1);Arrays.fill(wiped,false);seq=0;});
  CommandRegistrationCallback.EVENT.register((d,a,e)->d.register(Commands.literal("stateful_hud").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS))
   .then(Commands.literal("status").executes(c->{c.getSource().sendSuccess(()->Component.literal("STATEFUL HUD protocol1 | events="+history.size()+" seq="+seq+" state="+previousState),false);return history.size();}))
   .then(Commands.literal("demo").executes(c->{var p=c.getSource().getPlayerOrException();boolean allowed=p.level().getServer().getCommandStorage().get(Identifier.parse("stateful:lab")).getBooleanOr("allowed",false);if(!allowed||score(p.level().getServer(),"#state","sf1_rt",0)==3)return 0;
    send(p,new Envelope("event",null,new Event(++seq,"wipe",90,side(p)==2?1:2,"","",0,0,"","PREVIEW",p.getUUID().toString())));return 1;}))));
 }
 private static List<String> roster(MinecraftServer s){var result=new ArrayList<String>();for(var tag:s.getCommandStorage().get(Identifier.parse("stateful:game")).getListOrEmpty("roster"))if(tag instanceof CompoundTag c){String name=c.getStringOr("name","");if(!name.isBlank()&&!result.contains(name))result.add(name);}return result;}
 private static boolean isDead(MinecraftServer s,String name){var p=s.getPlayerList().getPlayerByName(name);return score(s,name,"sf1_wait",0)>0||p!=null&&!p.isAlive();}
 private static void tick(MinecraftServer s){
  if(s.getTickCount()%4!=0||s.getScoreboard().getObjective("sf1_rt")==null)return;int state=score(s,"#state","sf1_rt",0),epoch=score(s,"#epoch","sf1_rt",0);
  if(state==0&&previousState==0&&s.getTickCount()%20!=0&&s.getPlayerList().getPlayers().stream().noneMatch(p->p.entityTags().contains("sf2_test")))return;
  boolean fresh=previousState<0||epoch!=previousEpoch;
  if(fresh){Arrays.fill(wiped,false);Arrays.fill(owners,-1);previousWaiting.clear();streak.clear();multi.clear();killAt.clear();previousRed=previousBlue=-1;}
  if(!fresh&&state!=previousState){if(state==3)publish(s,event("start",75,0,"",""));if(state==4)publish(s,event("finish",100,score(s,"#winner","sf1_rt",0),"",""));}
  var names=roster(s);int red=score(s,"stateful:RED","sf1_tickets",0),blue=score(s,"stateful:BLUE","sf1_tickets",0);
  if(state==3){
   for(int team=1;team<=2;team++){
    int count=0,dead=0,alive=0;for(String n:names)if(score(s,n,"sf1_side",0)==team&&score(s,n,"sf1_epoch",-1)==epoch){count++;if(isDead(s,n))dead++;else {var online=s.getPlayerList().getPlayerByName(n);if(online!=null&&online.isAlive())alive++;}}
    boolean all=count>0&&dead==count;
    if(all&&!wiped[team]&&!fresh)publish(s,event("wipe",90,team,"",""));if(all)wiped[team]=true;else if(alive>0)wiped[team]=false;
   }
   for(String n:names){var p=s.getPlayerList().getPlayerByName(n);boolean alive=p!=null&&!isDead(s,n);var was=previousWaiting.put(n,isDead(s,n));
    if(was!=null&&was&&alive)publish(s,new Event(++seq,"respawn",80,score(s,n,"sf1_side",0),n,"",0,0,"","",""));}
   if(previousRed<80&&red>=80)publish(s,event("low",55,1,"",""));if(previousBlue<80&&blue>=80)publish(s,event("low",55,2,"",""));
  }else Arrays.fill(wiped,false);
  List<Point> points=new ArrayList<>();var pdata=s.getCommandStorage().get(Identifier.parse("stateful:points")).getCompoundOrEmpty("points");
  for(int i=0;i<2;i++){String id=""+(char)('a'+i);int owner=score(s,"point."+id,"sf3_owner",0);var c=pdata.getCompoundOrEmpty(id);points.add(new Point(id.toUpperCase(),c.getStringOr("name",id.toUpperCase()),owner,score(s,"point."+id,"sf3_state",0),score(s,"point."+id,"sf3_pct",0),c.getIntOr("registered",0)==1&&score(s,"#enabled","sf3_rt",0)==1,c.getDoubleOr("x",0),c.getDoubleOr("y",0),c.getDoubleOr("z",0),c.getDoubleOr("radius",6),c.getDoubleOr("height",3),c.getStringOr("dim",""),Integer.signum(score(s,"point."+id,"sf3_prog",0))>0?1:score(s,"point."+id,"sf3_prog",0)<0?2:0,false));
   if(state==3&&owners[i]>=0&&owner!=owners[i])publish(s,event("point",70,owner,id.toUpperCase(),Integer.toString(owners[i])));owners[i]=owner;}
  var legacy=new ArrayList<String>();for(var b:s.getCustomBossEvents().getEvents()){String id=b.customId().toString();if(id.equals("stateful:clock")||id.startsWith("stateful:point/"))legacy.add(b.getId().toString());}
  for(var p:s.getPlayerList().getPlayers()){
   int side=side(p),role=score(p,"sf2_role",0);boolean lab=p.entityTags().contains("sf2_test")&&s.getCommandStorage().get(Identifier.parse("stateful:lab")).getBooleanOr("allowed",false);
   boolean enabled=state>=1&&state<=4||lab;var allies=new ArrayList<PlayerView>();
   var list=lab?s.getPlayerList().getPlayers().stream().filter(t->side(t)==side).map(ServerPlayer::getScoreboardName).toList():names;
   for(String n:list){var t=s.getPlayerList().getPlayerByName(n);int ts=lab?(t==null?0:side(t)):score(s,n,"sf1_side",0);if(ts!=side||side==0)continue;
    boolean dead=lab?t==null||!t.isAlive():isDead(s,n);int due=score(s,n,"sf1_due",0)-score(s,"#clock","sf1_rt",0);
    allies.add(new PlayerView(t==null?"":t.getUUID().toString(),n,ts,score(s,n,"sf2_role",0),t==null?0:t.getHealth(),t==null?0:t.getMaxHealth(),t==null?0:t.getAbsorptionAmount(),!dead,t!=null,dead?Math.max(0,(due+19)/20):0));if(allies.size()>=10)break;
   }
   send(p,new Envelope("snapshot",new Snapshot(1,enabled,epoch,state,red,blue,Math.max(0,score(s,"#remaining","sf1_rt",0)),Math.max(0,(score(s,"#cd","sf1_rt",0)+19)/20),score(s,"#winner","sf1_rt",0),side,role,List.copyOf(allies),points.stream().map(pt->pt.forViewer(p.entityTags().contains("sf3_in_"+pt.id().toLowerCase(java.util.Locale.ROOT)))).toList(),legacy),null));
  }
  previousState=state;previousEpoch=epoch;previousRed=red;previousBlue=blue;
 }
 public static void announce(MinecraftServer s,String type,int priority,int side,String actor,String detail){publish(s,event(type,priority,side,actor,detail));}
 private static Event event(String type,int priority,int side,String actor,String detail){return new Event(++seq,type,priority,side,actor,"",0,0,"",detail,"");}
 public static void publish(MinecraftServer s,Event e){history.addLast(e);while(history.size()>64)history.removeFirst();System.out.println("[STATEFUL_HUD_EVENT] "+GSON.toJson(e));for(var p:s.getPlayerList().getPlayers())if(e.onlyPlayer().isEmpty()||e.onlyPlayer().equals(p.getUUID().toString()))send(p,new Envelope("event",null,e));}
 private static void send(ServerPlayer p,Envelope data){if(ServerPlayNetworking.canSend(p,HudPayload.TYPE))ServerPlayNetworking.send(p,new HudPayload(GSON.toJson(data)));}
 public static List<Event> events(){return List.copyOf(history);}
}
