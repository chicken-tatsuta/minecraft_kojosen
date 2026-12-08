package net.stateful.hud.theme;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.FontDescription;
import net.minecraft.resources.Identifier;
public final class Theme {
 public static final int RED=0xFFFF6574,BLUE=0xFF65BBFF,GOLD=0xFFE4C98C,INK=0xE5101420,TEXT=0xFFF1F0ED,MUTED=0xFF929DAC,PURPLE=0xFFE0B6FF;
 public static int team(int n){return n==1?RED:n==2?BLUE:GOLD;}
 public static void panel(GuiGraphicsExtractor g,int x,int y,int w,int h,int accent){g.fillGradient(x,y,x+w,y+h,0x70191E2B,0x550C111B);g.fill(x,y,x+w,y+1,(accent&0xFFFFFF)|0x60000000);g.fill(x,y+h-1,x+w,y+h,0x254F5868);g.fill(x,y+1,x+1,y+h-1,0x305E6778);g.fill(x+w-1,y+1,x+w,y+h-1,0x305E6778);}
 public static void diamond(GuiGraphicsExtractor g,int cx,int cy,int radius,int color){for(int j=-radius;j<=radius;j++){int half=radius-Math.abs(j);g.fill(cx-half,cy+j,cx+half+1,cy+j+1,color);}}
 public static void text(GuiGraphicsExtractor g,String s,int x,int y,int color){g.text(Minecraft.getInstance().font,s,x,y,color,false);}
 public static void centered(GuiGraphicsExtractor g,String s,int x,int y,int color){var f=Minecraft.getInstance().font;text(g,s,x-f.width(s)/2,y,color);}
 public static String cut(String s,int width){return Minecraft.getInstance().font.plainSubstrByWidth(s,width);}
 public static Component heading(String s){return Component.literal(s).withStyle(st->st.withFont(new FontDescription.Resource(Identifier.parse("stateful_hud:display"))));}
 public static void health(GuiGraphicsExtractor g,int x,int y,int w,int h,float hp,float max,float shield,int color){g.fill(x,y,x+w,y+h,0xFF303746);int n=max>0?Math.round(w*Math.max(0,Math.min(1,hp/max))):0;g.fill(x,y,x+n,y+h,color);int ticks=Math.min(10,Math.max(1,(int)(max/5)));for(int i=1;i<ticks;i++){int xx=x+w*i/ticks;g.fill(xx,y,xx+1,y+h,0x55303945);}if(shield>0){g.fill(x,y-2,x+Math.max(1,Math.round(w*Math.min(1,shield/Math.max(1,max)))),y-1,0xFFFFDA56);}}
}
