package net.stateful.hud.core;
import java.util.*;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayNetworking;
import net.minecraft.commands.Commands;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import com.mojang.brigadier.arguments.IntegerArgumentType;
public final class FlowServer {
 public record Member(String name,int side,int role,boolean ready){}
 public record View(int phase,int state,int seconds,int side,int role,boolean ready,boolean participant,int expected,int winner,int red,int blue,int goal,boolean force,List<Member> members){}
 static void run(MinecraftServer s,String command){s.getCommands().performPrefixedCommand(s.createCommandSourceStack().withSuppressedOutput(),command);}
 static void as(ServerPlayer p,String command){p.level().getServer().getCommands().performPrefixedCommand(p.level().getServer().createCommandSourceStack().withSuppressedOutput().withEntity(p).withPosition(p.position()).withLevel(p.level()),command);}
 static int score(MinecraftServer s,String h,String o){return HudServer.score(s,h,o,0);}
 static boolean picking(ServerPlayer p){return score(p.level().getServer(),"#phase","sfui_rt")==1&&p.entityTags().contains("sfui_play");}
 static int start(net.minecraft.commands.CommandSourceStack source,boolean test){
  var s=source.getServer();int state=score(s,"#state","sf1_rt"),phase=score(s,"#phase","sfui_rt");
  if(s.getScoreboard().getObjective("sfui_rt")==null){source.sendFailure(Component.literal("STATEFULデータパックが必要です。"));return 0;}
  if(state!=0&&state!=4||phase==1||phase==2){source.sendFailure(Component.literal("既に選択中または試合中です。/sf cancel または /sf stop"));return 0;}
  if(test&&!s.getCommandStorage().get(net.minecraft.resources.Identifier.parse("stateful:lab")).getBooleanOr("allowed",false)){source.sendFailure(Component.literal("/start test は検証用ワールド専用です。"));return 0;}
  for(var p:s.getPlayerList().getPlayers())if(!p.entityTags().contains("sfui_exclude")&&!ServerPlayNetworking.canSend(p,FlowPayload.TYPE)&&!PlayerBots.aiBot(p)&&!(test&&p.getClass().getName().equals("carpet.patches.EntityPlayerMPFake"))){source.sendFailure(Component.literal(p.getScoreboardName()+" に同じSTATEFUL MODを導入してください。"));return 0;}
  run(s,"data modify storage stateful:config values.test_mode set value "+(test?1:0));run(s,"function stateful:flow/start");return 1;
 }
 public static void init(){
  CommandRegistrationCallback.EVENT.register((d,a,e)->{
   d.register(Commands.literal("start").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS)).executes(c->start(c.getSource(),false)).then(Commands.literal("ai").executes(c->PlayerBots.startWithAI(c.getSource(),false)).then(Commands.literal("test").executes(c->PlayerBots.startWithAI(c.getSource(),true)))).then(Commands.literal("test").executes(c->start(c.getSource(),true))));
   d.register(Commands.literal("sf").then(Commands.literal("status").executes(c->{var z=c.getSource().getServer();c.getSource().sendSuccess(()->Component.literal("STATEFUL phase="+score(z,"#phase","sfui_rt")+" state="+score(z,"#state","sf1_rt")+" ready="+score(z,"#ready","sfui_rt")+"/"+score(z,"#expected","sfui_rt")),false);return 1;}))
    .then(Commands.literal("set").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS)).then(Commands.literal("red").executes(c->{as(c.getSource().getPlayerOrException(),"function stateful:field/set_red_spawn");return 1;})).then(Commands.literal("blue").executes(c->{as(c.getSource().getPlayerOrException(),"function stateful:field/set_blue_spawn");return 1;})).then(Commands.literal("lobby").executes(c->{as(c.getSource().getPlayerOrException(),"function stateful:field/set_lobby");return 1;})).then(Commands.literal("spectator").executes(c->{as(c.getSource().getPlayerOrException(),"function stateful:field/set_spectator");return 1;})).then(Commands.literal("a").executes(c->{as(c.getSource().getPlayerOrException(),"function stateful:field/point/a/set");return 1;})).then(Commands.literal("b").executes(c->{as(c.getSource().getPlayerOrException(),"function stateful:field/point/b/set");return 1;})))
    .then(Commands.literal("spectate").executes(c->{var p=c.getSource().getPlayerOrException();if(score(p.level().getServer(),"#state","sf1_rt")!=0||score(p.level().getServer(),"#phase","sfui_rt")!=0)return 0;as(p,"function stateful:team/leave");p.addTag("sfui_exclude");return 1;}))
    .then(Commands.literal("participate").executes(c->{var p=c.getSource().getPlayerOrException();if(score(p.level().getServer(),"#phase","sfui_rt")!=0)return 0;p.removeTag("sfui_exclude");return 1;}))
    .then(Commands.literal("menu").executes(c->{send(c.getSource().getPlayerOrException(),true);return 1;}))
    .then(Commands.literal("pick").then(Commands.argument("role",IntegerArgumentType.integer(1,4)).executes(c->{var p=c.getSource().getPlayerOrException();if(!picking(p)||HudServer.score(p,"sfui_ready",0)==1)return 0;as(p,"scoreboard players set @s sf2_pick "+IntegerArgumentType.getInteger(c,"role"));return 1;})))
    .then(Commands.literal("ready").executes(c->{var p=c.getSource().getPlayerOrException();if(!picking(p)||HudServer.score(p,"sf2_role",0)<1)return 0;as(p,"scoreboard players set @s sfui_ready 1");return 1;}))
    .then(Commands.literal("unready").executes(c->{var p=c.getSource().getPlayerOrException();if(!picking(p))return 0;as(p,"scoreboard players set @s sfui_ready 0");return 1;}))
    .then(Commands.literal("cancel").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS)).executes(c->{run(c.getSource().getServer(),"function stateful:flow/cancel");return 1;}))
    .then(Commands.literal("stop").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS)).executes(c->{run(c.getSource().getServer(),"function stateful:game/stop");return 1;}))
    .then(Commands.literal("reset").requires(Commands.hasPermission(Commands.LEVEL_GAMEMASTERS)).executes(c->{run(c.getSource().getServer(),"function stateful:flow/cancel");run(c.getSource().getServer(),"function stateful:game/reset");return 1;})));
  });
  ServerTickEvents.END_SERVER_TICK.register(s->{if(s.getTickCount()%10==0)for(var p:s.getPlayerList().getPlayers())send(p,false);});
 }
 static void send(ServerPlayer p,boolean force){if(!ServerPlayNetworking.canSend(p,FlowPayload.TYPE))return;var s=p.level().getServer();var members=new ArrayList<Member>();
  for(var t:s.getPlayerList().getPlayers())if(t.entityTags().contains("sfui_play"))members.add(new Member(t.getScoreboardName(),HudServer.side(t),HudServer.score(t,"sf2_role",0),HudServer.score(t,"sfui_ready",0)==1));
  int phase=score(s,"#phase","sfui_rt");var v=new View(phase,score(s,"#state","sf1_rt"),(score(s,"#timer","sfui_rt")+19)/20,HudServer.side(p),HudServer.score(p,"sf2_role",0),HudServer.score(p,"sfui_ready",0)==1,p.entityTags().contains("sfui_play"),score(s,"#expected","sfui_rt"),score(s,"#winner","sf1_rt"),score(s,"stateful:RED","sf1_tickets"),score(s,"stateful:BLUE","sf1_tickets"),score(s,"#initial","sf1_cfg"),force,members);
  ServerPlayNetworking.send(p,new FlowPayload(HudServer.GSON.toJson(v)));
 }
}
