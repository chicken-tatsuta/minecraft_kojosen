package net.stateful.hud.core;
import net.minecraft.resources.Identifier;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
public record HudPayload(String json) implements CustomPacketPayload {
 public static final Type<HudPayload> TYPE=new Type<>(Identifier.parse("stateful_hud:sync_v1"));
 public static final StreamCodec<RegistryFriendlyByteBuf,HudPayload> CODEC=StreamCodec.ofMember((p,b)->b.writeUtf(p.json(),24000),b->new HudPayload(b.readUtf(24000)));
 public Type<HudPayload> type(){return TYPE;}
}
