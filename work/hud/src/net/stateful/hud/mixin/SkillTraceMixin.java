package net.stateful.hud.mixin;
import net.stateful.hud.core.SkillTrace;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.api.spell.Spell;
import net.spell_engine.internals.SpellExecution;
import net.minecraft.core.Holder;
import net.minecraft.world.level.Level;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.server.level.ServerPlayer;
import java.util.Collection;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
@Mixin(value=SpellImpacts.class,remap=false)
public abstract class SkillTraceMixin {
 @Inject(method="performImpact",at=@At("HEAD"))
 private static void stateful$push(Level world,LivingEntity caster,Entity target,Holder<Spell> spell,Spell.Impact impact,SpellExecution.ImpactContext context,Collection<ServerPlayer> trackers,CallbackInfoReturnable<Boolean> cir){var c=context.effectiveCaster(world);SkillTrace.push(c==null?caster:c,target,spell.unwrapKey().orElseThrow().identifier().toString());}
 @Inject(method="performImpact",at=@At("RETURN"))
 private static void stateful$pop(Level world,LivingEntity caster,Entity target,Holder<Spell> spell,Spell.Impact impact,SpellExecution.ImpactContext context,Collection<ServerPlayer> trackers,CallbackInfoReturnable<Boolean> cir){SkillTrace.pop();}
}
