package net.stateful.hud;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.networking.v1.ClientPlayNetworking;
import net.fabricmc.fabric.api.client.networking.v1.ClientPlayConnectionEvents;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.rendering.v1.hud.HudElementRegistry;
import net.fabricmc.fabric.api.client.rendering.v1.hud.VanillaHudElements;
import net.fabricmc.fabric.api.client.command.v2.ClientCommandRegistrationCallback;
import net.fabricmc.fabric.api.client.command.v2.ClientCommands;
import net.minecraft.resources.Identifier;
import net.minecraft.network.chat.Component;
import net.stateful.hud.core.*;
import net.stateful.hud.hud.MatchHud;
import net.stateful.hud.debug.Preview;
public final class StatefulHudClient implements ClientModInitializer {
 private boolean pickQa;private long pickQaAt;private int pickShots;
 private boolean previewed; private long previewAt; private int captures;
 public void onInitializeClient(){
  net.fabricmc.fabric.api.client.message.v1.ClientReceiveMessageEvents.ALLOW_GAME.register((message,overlay)->{
   if(!ClientState.active())return true;
   return !quietMessage(message);
  });
  ClientPlayNetworking.registerGlobalReceiver(FlowPayload.TYPE,(payload,context)->context.client().execute(()->{if(!Boolean.getBoolean("stateful.pick.qa"))net.stateful.hud.pick.PickScreen.receive(payload.json());}));
  ClientPlayNetworking.registerGlobalReceiver(HudPayload.TYPE,(payload,context)->context.client().execute(()->{try{ClientState.receive(HudServer.GSON.fromJson(payload.json(),Model.Envelope.class));}catch(Exception e){System.err.println("[STATEFUL_HUD] rejected payload: "+e.getClass().getSimpleName());}}));
  ClientPlayConnectionEvents.DISCONNECT.register((handler,client)->{ClientState.clear();net.stateful.hud.pick.PickScreen.clear();});
  HudElementRegistry.addLast(Identifier.parse("stateful_hud:match"),MatchHud::render);
  for(var id:new Identifier[]{VanillaHudElements.SCOREBOARD,VanillaHudElements.TITLE_AND_SUBTITLE,VanillaHudElements.OVERLAY_MESSAGE})HudElementRegistry.replaceElement(id,original->(g,d)->{if(!net.stateful.hud.hud.LegacyBridge.hide(id))original.extractRenderState(g,d);});
  ClientTickEvents.END_CLIENT_TICK.register(mc->{net.stateful.hud.pick.PickScreen.tickResults();net.stateful.hud.hud.ZoneGuide.tick();if(Boolean.getBoolean("stateful.pick.qa")&&mc.player!=null){if(!pickQa&&mc.gui.screen()==null){pickQa=true;pickQaAt=System.currentTimeMillis();var v=new FlowServer.View(1,0,120,1,0,false,true,6,-1,0,0,100,true,java.util.List.of(new FlowServer.Member("HudQA",1,0,false),new FlowServer.Member("Aster",1,2,true),new FlowServer.Member("Lynx",1,3,true),new FlowServer.Member("Vesper",2,1,true),new FlowServer.Member("Nova",2,2,false),new FlowServer.Member("Sol",2,4,true)));net.stateful.hud.pick.PickScreen.receive(HudServer.GSON.toJson(v));}if(pickQa&&pickShots==0&&System.currentTimeMillis()-pickQaAt>3000){net.minecraft.client.Screenshot.grab(mc,false);pickShots++;}}if(ClientState.previewUntil>0&&System.currentTimeMillis()>ClientState.previewUntil){ClientState.previewUntil=0;ClientState.clear();}if(Boolean.getBoolean("stateful.hud.preview")&&!previewed&&mc.player!=null&&mc.gui.screen()==null){previewed=true;previewAt=System.currentTimeMillis();Preview.show();}if(Boolean.getBoolean("stateful.hud.capture")&&previewed&&mc.player!=null){long elapsed=System.currentTimeMillis()-previewAt;if(captures==0&&elapsed>1200){net.minecraft.client.Screenshot.grab(mc,false);captures=1;}else if(captures==1&&elapsed>6000){net.minecraft.client.Screenshot.grab(mc,false);captures=2;}}});
  ClientCommandRegistrationCallback.EVENT.register((d,a)->d.register(ClientCommands.literal("statefulhud")
   .then(ClientCommands.literal("preview").executes(c->{Preview.show();return 1;}))
   .then(ClientCommands.literal("wipe").executes(c->{Preview.wipe();return 1;}))
   .then(ClientCommands.literal("off").executes(c->{ClientState.previewUntil=0;ClientState.clear();return 1;}))));
 }
 private static boolean quietMessage(Component c){
  if(c.getString().contains("[STATEFUL_POINT]"))return true;
  if(c.getContents() instanceof net.minecraft.network.chat.contents.TranslatableContents t&&t.getKey().startsWith("death."))return true;
  for(var child:c.getSiblings())if(quietMessage(child))return true;
  return false;
 }

}
