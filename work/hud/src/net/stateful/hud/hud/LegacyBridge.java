package net.stateful.hud.hud;
import net.minecraft.client.Minecraft;
import net.minecraft.resources.Identifier;
import net.minecraft.world.scores.DisplaySlot;
import net.fabricmc.fabric.api.client.rendering.v1.hud.VanillaHudElements;
import net.stateful.hud.core.ClientState;
import net.stateful.hud.mixin.HudMessagesAccessor;
public final class LegacyBridge {
 public static boolean hide(Identifier id){if(!ClientState.active()||!ClientState.config.replaceLegacy)return false;var mc=Minecraft.getInstance();
  if(id.equals(VanillaHudElements.SCOREBOARD)){var obj=mc.level.getScoreboard().getDisplayObjective(DisplaySlot.SIDEBAR);return obj!=null&&obj.getName().equals("sf1_tickets");}
  var fields=(HudMessagesAccessor)mc.gui.hud;
  if(id.equals(VanillaHudElements.OVERLAY_MESSAGE)){var msg=fields.stateful$overlay();return msg!=null&&msg.getString().startsWith("RESPAWN ");}
  if(id.equals(VanillaHudElements.TITLE_AND_SUBTITLE)){var title=fields.stateful$title();if(title==null)return false;String s=title.getString();return s.startsWith("START IN ")||s.equals("START")||s.equals("RED WINS")||s.equals("BLUE WINS")||s.equals("DRAW")||s.equals("MATCH STOPPED");}
  return false;
 }
}
