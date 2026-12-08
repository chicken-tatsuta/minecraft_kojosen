package net.stateful.hud.core;
import java.util.*;
import net.minecraft.client.Minecraft;
import static net.stateful.hud.core.Model.*;
public final class ClientState {
 public static final ClientConfig config=ClientConfig.load();
 public static long previewUntil;
 public static Snapshot snapshot;public static long received;public static long lastId=-1;
 public record Timed(Event event,long at){}
 public static final ArrayDeque<Timed> feed=new ArrayDeque<>();public static final List<Timed> pending=new ArrayList<>();public static Timed current;
 public static void receive(Envelope e){
  if(e==null)return;long now=System.currentTimeMillis();
  if(e.snapshot()!=null){if(now<previewUntil)return;var n=e.snapshot();if(n.protocol()!=1)return;if(snapshot!=null&&snapshot.epoch()!=n.epoch()){feed.clear();pending.clear();current=null;}snapshot=n;received=now;}
  if(e.event()!=null){var ev=e.event();if(ev.id()<=lastId)return;lastId=ev.id();if(ev.type().equals("kill")){feed.addFirst(new Timed(ev,now));while(feed.size()>3)feed.removeLast();return;}
   if(ev.type().equals("respawn")||ev.type().equals("low"))if(snapshot==null||snapshot.side()!=ev.side())return;
   if(ev.type().equals("finish")){pending.clear();current=null;}
   if(!Set.of("start","finish","wipe").contains(ev.type()))return;
   var timed=new Timed(ev,now);if(current==null||ev.priority()>current.event().priority()){current=timed;net.stateful.hud.audio.Audio.play(ev);}else{pending.add(timed);pending.sort(Comparator.comparingInt((Timed t)->t.event().priority()).reversed());while(pending.size()>2)pending.removeLast();}
  }
 }
 public static boolean active(){var mc=Minecraft.getInstance();return config.enabled&&snapshot!=null&&snapshot.enabled()&&mc.player!=null&&mc.level!=null&&(System.currentTimeMillis()<previewUntil||mc.isPaused()||System.currentTimeMillis()-received<4000);}
 public static void update(){long now=System.currentTimeMillis();feed.removeIf(t->now-t.at()>4500);pending.removeIf(t->now-t.at()>2500);if(current!=null&&now-current.at()>duration(current.event()))current=null;if(current==null&&!pending.isEmpty()){var t=pending.removeFirst();current=new Timed(t.event(),now);net.stateful.hud.audio.Audio.play(t.event());}}
 public static int duration(Event e){return e.type().equals("finish")?4500:e.type().equals("wipe")?1800:1400;}
 public static Set<String> legacyBosses(){return active()&&config.replaceLegacy?new HashSet<>(snapshot.legacyBosses()):Set.of();}
 public static void clear(){previewUntil=0;snapshot=null;feed.clear();pending.clear();current=null;lastId=-1;}
}
