package net.stateful.basic.mixin;
import net.stateful.basic.BasicGuard;
import net.minecraft.world.entity.player.Player;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.Entity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
@Mixin(Player.class)
public abstract class PlayerAttackMixin {
    @Inject(method="attack",at=@At("HEAD"),cancellable=true)
    private void stateful$guard(Entity target, CallbackInfo ci) {
        if ((Object)this instanceof ServerPlayer p && !BasicGuard.vanillaAttackAllowed(p)) ci.cancel();
    }
}
