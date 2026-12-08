package net.stateful.basic.mixin;
import net.stateful.basic.CombatPolish;
import net.spell_engine.entity.SpellProjectile;
import net.minecraft.world.phys.BlockHitResult;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
@Mixin(value=SpellProjectile.class,remap=false)
public abstract class ProjectileBlockMixin {
 @Inject(method="onHitBlock",at=@At("HEAD"))
 private void stateful$burst(BlockHitResult hit,CallbackInfo ci){CombatPolish.wallBurst((SpellProjectile)(Object)this,hit.getLocation());}
}
