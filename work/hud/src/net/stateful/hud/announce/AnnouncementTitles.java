package net.stateful.hud.announce;
import java.util.*;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.renderer.RenderPipelines;
import net.minecraft.resources.Identifier;
import static net.stateful.hud.theme.Theme.*;
public final class AnnouncementTitles {
 record Asset(String path,int w,int h){}
 static final Map<String,Asset> ASSETS=Map.ofEntries(
 Map.entry("TEAM WIPE",new Asset("team_wipe",1044,187)),
 Map.entry("TEAM WIPED",new Asset("team_wiped",1175,187)),
 Map.entry("DRAW",new Asset("draw",611,187)),
 Map.entry("MATCH STOPPED",new Asset("match_stopped",1544,187)),
 Map.entry("RED WINS",new Asset("red_wins",897,187)),
 Map.entry("BLUE WINS",new Asset("blue_wins",976,187)),
 Map.entry("VICTORY",new Asset("victory",837,186)),
 Map.entry("DEFEAT",new Asset("defeat",689,186)),
 Map.entry("BATTLE BEGINS",new Asset("battle_begins",1333,187)),
 Map.entry("FALLEN",new Asset("fallen",663,186)),
 Map.entry("ALLY RETURNED",new Asset("ally_returned",1428,187)),
 Map.entry("POINT NEUTRAL",new Asset("point_neutral",1434,187)),
 Map.entry("POINT CAPTURED",new Asset("point_captured",1563,187)),
 Map.entry("OBJECTIVE SECURED",new Asset("objective_secured",1753,225)),
 Map.entry("OBJECTIVE LOST",new Asset("objective_lost",1420,225)),
 Map.entry("ENEMY CAPTURED",new Asset("enemy_captured",1644,187)),
 Map.entry("DOUBLE KILL",new Asset("double_kill",1137,186)),
 Map.entry("TRIPLE KILL",new Asset("triple_kill",985,184)),
 Map.entry("SHUT DOWN",new Asset("shut_down",1172,187)),
 Map.entry("BOSS SLAIN",new Asset("boss_slain",1009,187)),
 Map.entry("MATCH POINT",new Asset("match_point",1329,187)));
 public static void draw(GuiGraphicsExtractor g,String text,int cx,int y,int maxWidth,int height,int color,int alpha){
  var a=ASSETS.get(text);if(a==null){centered(g,text,cx,y,color);return;}
  float scale=Math.min((float)height/a.h(),(float)maxWidth/a.w());int w=Math.round(a.w()*scale),h=Math.round(a.h()*scale);
  g.blit(RenderPipelines.GUI_TEXTURED,Identifier.parse("stateful_hud:textures/gui/titles/"+a.path()+".png"),cx-w/2,y,0,0,w,h,a.w(),a.h(),a.w(),a.h(),(alpha<<24)|(color&0xFFFFFF));
 }
}
