package net.stateful.hud.hud;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.DeltaTracker;
import net.stateful.hud.core.*;
import net.stateful.hud.theme.Theme;
import net.stateful.hud.feed.KillFeed;
import net.stateful.hud.announce.Announcer;
import net.stateful.hud.overhead.Overhead;
import static net.stateful.hud.theme.Theme.*;
public final class MatchHud {
 public static void render(GuiGraphicsExtractor g,DeltaTracker delta){
  var mc=Minecraft.getInstance();if(!ClientState.active()||mc.gui.hud.isHidden()||mc.gui.screen()!=null)return;ClientState.update();
  // Overhead projection uses the unscaled viewport and is drawn behind fixed HUD panels.
  if(ClientState.config.overhead)Overhead.render(g,delta);
  float scale=Math.min(ClientState.config.scale,Math.max(0.65F,g.guiWidth()/470F));
  g.pose().pushMatrix();g.pose().scale(scale,scale);int w=(int)(g.guiWidth()/scale),h=(int)(g.guiHeight()/scale);var s=ClientState.snapshot;
  int cx=w/2,bw=232,x=cx-bw/2;panel(g,x,5,bw,22,GOLD);
  text(g,"RED "+s.red(),x+8,12,RED);text(g,"BLUE "+s.blue(),x+bw-55,12,BLUE);
  int seconds=(s.remaining()+19)/20;String time=String.format("%02d:%02d",seconds/60,seconds%60);
  centered(g,s.state()==2?"開始 "+s.countdown():s.state()==0?"TRAINING":time,cx,12,TEXT);
  int px=cx-(s.points().size()*59)/2;for(var point:s.points()){
   int color=point.state()==4?0xFFFFD75F:team(point.owner());String owner=point.owner()==0?"中立":point.owner()==s.side()?"味方":"敵";
   centered(g,point.id()+" "+(point.state()==4?"競合":owner),px+29,31,color);px+=59;
  }
  ZoneGuide.render(g,w,h,s);
  // Roster is ally-only data; no enemy health is sent by the server snapshot.
  int ry=52;
  for(var p:s.allies().stream().filter(p->!p.uuid().equals(mc.player.getUUID().toString())).limit(5).toList()){
   int color=p.alive()&&p.online()?team(p.side()):MUTED;
   text(g,cut(p.name(),58),8,ry,color);
   if(!p.online()||!p.alive())text(g,!p.online()?"離席":p.respawn()+"秒",69,ry,MUTED);
   else health(g,69,ry+2,36,3,p.hp(),p.max(),p.absorption(),color);
   ry+=15;
  }
  var me=s.allies().stream().filter(p->p.uuid().equals(mc.player.getUUID().toString())).findFirst().orElse(null);
  if(me!=null&&!me.alive()){panel(g,cx-62,h-104,124,26,RED);centered(g,"復活まで "+me.respawn()+"秒",cx,h-95,TEXT);}
  if(ClientState.previewUntil>System.currentTimeMillis())text(g,"HUD PREVIEW",w-80,h-12,GOLD);
  KillFeed.render(g,w);Announcer.render(g,w,h);g.pose().popMatrix();
  SkillCooldownHud.render(g,g.guiWidth(),g.guiHeight(),s.role());
 }
}
