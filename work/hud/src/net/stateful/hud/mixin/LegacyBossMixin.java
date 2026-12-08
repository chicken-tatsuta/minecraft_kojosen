package net.stateful.hud.mixin;
import java.util.*;
import net.minecraft.client.gui.components.BossHealthOverlay;
import net.minecraft.client.gui.components.LerpingBossEvent;
import net.stateful.hud.core.ClientState;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;
@Mixin(BossHealthOverlay.class)
public abstract class LegacyBossMixin {
 @Redirect(method="extractRenderState",at=@At(value="INVOKE",target="Ljava/util/Map;values()Ljava/util/Collection;"))
 private Collection<LerpingBossEvent> stateful$filter(Map<UUID,LerpingBossEvent> map){var hidden=ClientState.legacyBosses();return hidden.isEmpty()?map.values():map.values().stream().filter(e->!hidden.contains(e.getId().toString())).toList();}
}
