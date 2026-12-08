package net.stateful.hud.mixin;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.entity.state.EntityRenderState;
import net.minecraft.client.renderer.entity.state.AvatarRenderState;
import net.minecraft.client.renderer.state.level.CameraRenderState;
import net.minecraft.client.renderer.SubmitNodeCollector;
import com.mojang.blaze3d.vertex.PoseStack;
import net.stateful.hud.core.ClientState;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Pseudo;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
@Pseudo @Mixin(targets="vazkii.neat.HealthBarRenderer",remap=false)
public abstract class NeatMixin {
 @Inject(method="hookRender",at=@At("HEAD"),cancellable=true)
 private static void stateful$neat(EntityRenderState state,PoseStack pose,SubmitNodeCollector queue,CameraRenderState camera,CallbackInfo ci){if(!ClientState.active()||!ClientState.config.overhead||!(state instanceof AvatarRenderState avatar))return;var mc=Minecraft.getInstance();if(mc.level==null)return;var p=mc.level.getEntity(avatar.id);if(p!=null&&p.getTeam()!=null&&(p.getTeam().getName().equals("stateful_red")||p.getTeam().getName().equals("stateful_blue")))ci.cancel();}
}
