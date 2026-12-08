package net.stateful.hud;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.networking.v1.PayloadTypeRegistry;
import net.stateful.hud.core.*;
public final class StatefulHud implements ModInitializer {
 public void onInitialize(){PayloadTypeRegistry.clientboundPlay().register(HudPayload.TYPE,HudPayload.CODEC);HudServer.init();PayloadTypeRegistry.clientboundPlay().register(FlowPayload.TYPE,FlowPayload.CODEC);FlowServer.init();PlayerBots.init();}
}
