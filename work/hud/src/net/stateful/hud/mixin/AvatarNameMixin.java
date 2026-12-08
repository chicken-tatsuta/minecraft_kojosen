package net.stateful.hud.mixin;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.entity.player.AvatarRenderer;
import net.minecraft.client.renderer.entity.state.AvatarRenderState;
import net.minecraft.client.renderer.state.level.CameraRenderState;
import net.minecraft.client.renderer.SubmitNodeCollector;
import com.mojang.blaze3d.vertex.PoseStack;
import net.stateful.hud.core.ClientState;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
@Mixin(AvatarRenderer.class)
public abstract class AvatarNameMixin {
 @Inject(method="submitNameDisplay(Lnet/minecraft/client/renderer/entity/state/AvatarRenderState;Lcom/mojang/blaze3d/vertex/PoseStack;Lnet/minecraft/client/renderer/SubmitNodeCollector;Lnet/minecraft/client/renderer/state/level/CameraRenderState;)V",at=@At("HEAD"),cancellable=true)
 private void stateful$name(AvatarRenderState state,PoseStack pose,SubmitNodeCollector queue,CameraRenderState camera,CallbackInfo ci){if(!ClientState.active()||!ClientState.config.overhead)return;var mc=Minecraft.getInstance();if(mc.level==null)return;var p=mc.level.getEntity(state.id);if(p!=null&&p.getTeam()!=null&&(p.getTeam().getName().equals("stateful_red")||p.getTeam().getName().equals("stateful_blue")))ci.cancel();}
}
