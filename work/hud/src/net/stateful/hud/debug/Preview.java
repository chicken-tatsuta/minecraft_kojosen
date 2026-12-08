package net.stateful.hud.debug;
import java.util.*;
import net.minecraft.client.Minecraft;
import net.stateful.hud.core.*;
import static net.stateful.hud.core.Model.*;
public final class Preview {
 public static void show(){var mc=Minecraft.getInstance();if(mc.player==null||!ClientState.config.enabled)return;String id=mc.player.getUUID().toString();long now=System.currentTimeMillis();ClientState.clear();ClientState.previewUntil=Long.MAX_VALUE;
  var dir=mc.player.getLookAngle();double ax=mc.player.getX()+dir.x*5,az=mc.player.getZ()+dir.z*5;
  ClientState.snapshot=new Snapshot(1,true,-777,3,84,72,2*60*20+32*20,0,0,1,4,List.of(new PlayerView(id,mc.player.getScoreboardName(),1,4,mc.player.getHealth(),mc.player.getMaxHealth(),mc.player.getAbsorptionAmount(),true,true,0),new PlayerView("a","Aster",1,3,31,40,20,true,true,0),new PlayerView("b","Lynx",1,1,0,16,0,false,true,6)),List.of(new Point("A","A",0,3,65,true,ax,mc.player.getY(),az,6,3,mc.level.dimension().identifier().toString(),1,true),new Point("B","B",2,2,100,true,ax+18,mc.player.getY(),az+6,6,3,mc.level.dimension().identifier().toString(),0,false)),List.of());ClientState.received=now;
  ClientState.feed.add(new ClientState.Timed(new Event(-1,"kill",0,0,"Aster","Vesper",1,2,"stateful:champion/mage/ultimate","",""),now));
  wipe();
 }
 public static void wipe(){if(!ClientState.active()){show();return;}var e=new Event(-2,"wipe",90,2,"","",0,0,"","PREVIEW","");ClientState.current=new ClientState.Timed(e,System.currentTimeMillis());net.stateful.hud.audio.Audio.play(e);}
}
