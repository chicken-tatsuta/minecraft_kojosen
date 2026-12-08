package net.stateful.hud.core;
import java.util.List;
public final class Model {
 public record PlayerView(String uuid,String name,int side,int role,float hp,float max,float absorption,boolean alive,boolean online,int respawn){}
 public record Point(String id,String name,int owner,int state,int percent,boolean registered,double x,double y,double z,double radius,double height,String dimension,int capturing,boolean inside){
 public Point(String id,String name,int owner,int state,int percent,boolean registered){this(id,name,owner,state,percent,registered,0,0,0,6,3,"",0,false);}
 public Point forViewer(boolean in){return new Point(id,name,owner,state,percent,registered,x,y,z,radius,height,dimension,capturing,in);}
 }
 public record Snapshot(int protocol,boolean enabled,int epoch,int state,int red,int blue,int remaining,int countdown,int winner,int side,int role,List<PlayerView> allies,List<Point> points,List<String> legacyBosses){}
 public record Event(long id,String type,int priority,int side,String actor,String victim,int actorSide,int victimSide,String skill,String detail,String onlyPlayer){}
 public record Envelope(String kind,Snapshot snapshot,Event event){}
 public static String role(int n){return switch(n){case 1->"ASSASSIN";case 2->"MAGE";case 3->"TANK";case 4->"SUPPORT";default->"SPECTATOR";};}
}
