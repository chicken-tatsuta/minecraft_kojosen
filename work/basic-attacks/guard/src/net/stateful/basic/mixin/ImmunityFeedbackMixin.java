package net.stateful.basic.mixin;
import net.stateful.basic.CombatPolish;
import net.spell_engine.api.entity.LivingEntityImmunity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.damagesource.DamageSource;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
@Mixin(value=ServerPlayer.class,remap=false)
public abstract class ImmunityFeedbackMixin {
 @Inject(method="hurtServer",at=@At("HEAD"))
 private void stateful$immune(ServerLevel level,DamageSource source,float amount,CallbackInfoReturnable<Boolean> cir){
  var target=(LivingEntity)(Object)this;
  if(amount>0&&LivingEntityImmunity.isImmune(target,source))CombatPolish.blocked(target,source);
 }
}
