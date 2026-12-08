package net.stateful.basic.mixin;
import net.stateful.basic.CombatPolish;
import net.spell_engine.api.effect.Protection;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.damagesource.DamageSource;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
@Mixin(value=Protection.class,remap=false)
public abstract class ProtectionFeedbackMixin {
 @Inject(method="tryProtect",at=@At("RETURN"))
 private static void stateful$blocked(LivingEntity target,ServerLevel level,DamageSource source,CallbackInfoReturnable<Boolean> cir){if(cir.getReturnValueZ())CombatPolish.blocked(target,source);}
}
