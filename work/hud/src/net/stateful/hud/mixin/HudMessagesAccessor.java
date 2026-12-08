package net.stateful.hud.mixin;
import net.minecraft.client.gui.Hud;
import net.minecraft.network.chat.Component;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.gen.Accessor;
@Mixin(Hud.class)
public interface HudMessagesAccessor {
 @Accessor("overlayMessageString") Component stateful$overlay();
 @Accessor("title") Component stateful$title();
}
