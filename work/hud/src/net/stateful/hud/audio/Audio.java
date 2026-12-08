package net.stateful.hud.audio;
import net.minecraft.client.Minecraft;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
import net.minecraft.resources.Identifier;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.stateful.hud.core.ClientState;
import net.stateful.hud.core.Model.Event;
public final class Audio {
 private static long last;
 public static void play(Event e){if(!ClientState.config.sound||System.currentTimeMillis()-last<180)return;last=System.currentTimeMillis();var mc=Minecraft.getInstance();if(e.type().equals("wipe"))mc.getSoundManager().play(SimpleSoundInstance.forUI(SoundEvent.createVariableRangeEvent(Identifier.parse("stateful_hud:team_wipe")),ClientState.snapshot!=null&&ClientState.snapshot.side()==e.side()?0.8F:1F,0.65F));else mc.getSoundManager().play(SimpleSoundInstance.forUI(e.priority()>=90?SoundEvents.UI_TOAST_CHALLENGE_COMPLETE:SoundEvents.AMETHYST_BLOCK_CHIME,1,0.4F));}
}
