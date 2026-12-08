package net.stateful.hud.announce;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.resources.Identifier;
import net.minecraft.client.renderer.RenderPipelines;
import net.stateful.hud.core.*;
import static net.stateful.hud.theme.Theme.*;
public final class Announcer {
 public static void render(GuiGraphicsExtractor g,int width,int height){var t=ClientState.current;if(t==null)return;var e=t.event();long age=System.currentTimeMillis()-t.at();int duration=ClientState.duration(e);
  float alpha=Math.min(1,Math.min(age/200F,(duration-age)/450F));if(alpha<=0)return;int side=ClientState.snapshot==null?0:ClientState.snapshot.side();
  String title="",sub="";int color=GOLD;
  switch(e.type()){
   case "wipe"->{title=side!=0&&side==e.side()?"TEAM WIPED":"TEAM WIPE";sub=side==0?(e.side()==1?"RED TEAM 全滅":"BLUE TEAM 全滅"):side==e.side()?"味方チーム全滅":"敵チーム全滅";color=PURPLE;}
   case "finish"->{title=e.side()==0?"DRAW":e.side()<0?"MATCH STOPPED":side==0?(e.side()==1?"RED WINS":"BLUE WINS"):side==e.side()?"VICTORY":"DEFEAT";sub="試合終了";if(e.side()>0&&side>0&&side!=e.side())color=RED;}
   case "start"->{title="BATTLE BEGINS";sub="拠点を制圧し、勝利をつかめ";}
   case "death"->{title="FALLEN";sub="復活を待っています";color=RED;}
   case "respawn"->{title="ALLY RETURNED";sub=e.actor()+" が復活";color=BLUE;}
   case "point"->{title=e.side()==0?"POINT NEUTRAL":side==0?"POINT CAPTURED":e.side()==side?"OBJECTIVE SECURED":e.detail().equals(Integer.toString(side))?"OBJECTIVE LOST":"ENEMY CAPTURED";sub="拠点 "+e.actor();color=team(e.side());}
   case "double"->{title="DOUBLE KILL";sub=e.actor();}
   case "triple"->{title="TRIPLE KILL";sub=e.actor();}
   case "shutdown"->{title="SHUT DOWN";sub=e.actor()+" > "+e.victim();}
   case "boss_slain"->{title="BOSS SLAIN";sub=e.detail();}
   case "objective_secured"->{title="OBJECTIVE SECURED";sub=e.detail();}
   case "low"->{title="MATCH POINT";sub="勝利まであと少し";color=RED;}
   default->{title=e.type().toUpperCase();sub=e.detail();}
  }
  int w=Math.min(260,width-30),h=e.type().equals("wipe")?80:58,x=(width-w)/2,y=Math.max(78,height/6);y+=Math.round(12*(float)Math.pow(1-Math.min(1,age/260F),3));int a=(int)(alpha*255);
  if(e.type().equals("wipe")){
   g.fill(0,0,width,height,((int)(alpha*16)<<24)|0x6C3892);
   g.blit(RenderPipelines.GUI_TEXTURED,Identifier.parse("stateful_hud:textures/gui/wipe.png"),x,y,0,0,w,h,2048,640,2048,640,(a<<24)|0xFFFFFF);
   AnnouncementTitles.draw(g,title,width/2,y+23,w-32,26,0xFFF8F0FF,a);
   var font=Minecraft.getInstance().font;g.text(font,sub,width/2-font.width(sub)/2,y+57,(a<<24)|0xFFFFFF,true);
  }else{panel(g,x,y,w,h,color);diamond(g,width/2,y+2,3,color);
   AnnouncementTitles.draw(g,title,width/2,y+15,w-28,24,color,a);
   centered(g,sub,width/2,y+39,TEXT);
  }
 }
}
