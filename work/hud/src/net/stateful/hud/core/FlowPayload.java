package net.stateful.hud.core;
import net.minecraft.resources.Identifier;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
public record FlowPayload(String json) implements CustomPacketPayload {
 public static final Type<FlowPayload> TYPE=new Type<>(Identifier.parse("stateful:flow_v1"));
 public static final StreamCodec<RegistryFriendlyByteBuf,FlowPayload> CODEC=StreamCodec.ofMember((p,b)->b.writeUtf(p.json(),24000),b->new FlowPayload(b.readUtf(24000)));
 public Type<FlowPayload> type(){return TYPE;}
}
