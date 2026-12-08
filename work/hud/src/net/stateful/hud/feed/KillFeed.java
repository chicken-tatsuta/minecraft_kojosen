package net.stateful.hud.feed;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.network.chat.Component;
import net.stateful.hud.core.*;
import static net.stateful.hud.theme.Theme.*;
public final class KillFeed {
 public static String skill(String id){if(id==null||id.isEmpty())return "";int split=id.indexOf(':');if(split<0)return id;String key="spell."+id.substring(0,split)+"."+id.substring(split+1)+".name";String value=Component.translatable(key).getString();if(!value.equals(key))return value;return switch(id){case "stateful:fire"->"炎上";case "stateful:poison"->"毒";default->id.substring(id.lastIndexOf('/')+1);};}
 public static void render(GuiGraphicsExtractor g,int width){int x=width-182,y=49;long now=System.currentTimeMillis();
  for(var t:ClientState.feed){var e=t.event();panel(g,x,y,174,13,team(e.actorSide()));text(g,cut(e.actor(),64),x+6,y+4,team(e.actorSide()));text(g,">",x+77,y+4,MUTED);text(g,cut(e.victim(),70),x+91,y+4,team(e.victimSide()));y+=16;}
 }
}
