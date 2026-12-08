package net.stateful.hud.pick;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.network.chat.Component;
import net.stateful.hud.core.*;
import static net.stateful.hud.theme.Theme.*;
public final class PickScreen extends Screen {
 public static FlowServer.View view;private static int previous=-1;private static long resultAt;private static boolean resultOpened;
 static final String[] NAMES={"","アサシン","メイジ","タンク","サポート"};
 static final String[] DESC={"","高速移動・投刃・閃光六連","遠距離・範囲魔法・メテオ","拘束・結界・前線防衛","回復・防護・追加HP"};
 public static void clear(){view=null;previous=-1;resultAt=0;resultOpened=false;}
 public static String suggestion(FlowServer.View v,String self){
  boolean tank=false,support=false,damage=false;int peers=0;
  for(var m:v.members()){if(m.side()!=v.side()||m.name().equals(self)||m.role()==0)continue;peers++;tank|=m.role()==3;support|=m.role()==4;damage|=m.role()==1||m.role()==2;}
  if(peers==0)return "好きなロールでOK。同じロールも選べます";
  if(!tank&&!support)return "おすすめ：タンクかサポートで味方を支える";
  if(!tank)return "おすすめ：タンクで前線を支える";
  if(!support)return "おすすめ：サポートで回復・防護を追加";
  if(!damage)return "おすすめ：アサシンかメイジで火力を追加";
  return "構成はバランス良好。好きなロールでOK";
 }
 public PickScreen(){super(Component.literal("STATEFUL"));}
 public static void receive(String json){var next=HudServer.GSON.fromJson(json,FlowServer.View.class);if(next==null)return;var mc=Minecraft.getInstance();view=next;
  if(next.phase()!=3){resultAt=0;resultOpened=false;}
  else if(previous!=3){resultAt=System.currentTimeMillis();resultOpened=false;}
  boolean shouldOpen=next.participant()&&next.phase()==1&&(previous!=next.phase()||next.force());
  if(shouldOpen)mc.gui.setScreen(new PickScreen());
  else if(mc.gui.screen() instanceof PickScreen s){if(next.phase()!=1&&next.phase()!=3)mc.gui.setScreen(null);else s.rebuildWidgets();}
  previous=next.phase();
 }
 public static void tickResults(){
  var mc=Minecraft.getInstance();
  if(view!=null&&view.participant()&&view.phase()==3&&!resultOpened&&resultAt>0&&System.currentTimeMillis()-resultAt>=5500&&mc.gui.screen()==null){resultOpened=true;mc.gui.setScreen(new PickScreen());}
 }
 static void command(String s){var mc=Minecraft.getInstance();if(mc.player!=null)mc.player.connection.sendCommand(s);}
 @Override protected void init(){if(view==null)return;int cx=width/2;int top=Math.max(78,height/2-45);
  if(view.phase()==1){for(int i=1;i<=4;i++){final int role=i;var b=Button.builder(Component.literal((view.role()==i?"✓ ":"")+NAMES[i]),x->command("sf pick "+role)).bounds(cx-155+(i-1)%2*160,top+(i-1)/2*40,150,24).build();b.active=!view.ready();addRenderableWidget(b);}
   var ready=Button.builder(Component.literal(view.ready()?"準備解除":"準備完了"),b->command(view.ready()?"sf unready":"sf ready")).bounds(cx-75,top+86,150,22).build();ready.active=view.role()>0;addRenderableWidget(ready);
  }
  addRenderableWidget(Button.builder(Component.literal("閉じる"),b->onClose()).bounds(width-72,8,64,18).build());
 }
 @Override public boolean isPauseScreen(){return false;}
 @Override public void extractRenderState(GuiGraphicsExtractor g,int mx,int my,float delta){
  g.fill(0,0,width,height,0xD00A0E17);int cx=width/2;centered(g,"STATEFUL",cx,14,GOLD);if(view==null)return;
  if(view.phase()==1){centered(g,"キャラクター選択  /  "+(view.side()==1?"RED":"BLUE"),cx,30,team(view.side()));int top=Math.max(78,height/2-45);
   for(int i=1;i<=4;i++)centered(g,DESC[i],cx-80+(i-1)%2*160,top+27+(i-1)/2*40,MUTED);
   long ready=view.members().stream().filter(FlowServer.Member::ready).count();centered(g,"準備 "+ready+" / "+view.expected()+"   残り "+view.seconds()+"秒",cx,top+112,TEXT);
   centered(g,suggestion(view,Minecraft.getInstance().player.getScoreboardName()),cx,top+126,GOLD);
   int redY=46,blueY=46;for(var m:view.members()){String label=cut(m.name(),70)+" / "+(m.role()>0?NAMES[m.role()]:"未選択")+(m.ready()?" ✓":"");if(m.side()==1){text(g,label,8,redY,team(1));redY+=10;}else{int tw=Minecraft.getInstance().font.width(label);text(g,label,width-8-tw,blueY,team(2));blueY+=10;}}
  }else{String winner=view.winner()<0?"MATCH STOPPED":view.winner()==0?"DRAW":view.winner()==view.side()?"VICTORY":"DEFEAT";net.stateful.hud.announce.AnnouncementTitles.draw(g,winner,cx,height/2-48,Math.min(280,width-40),32,GOLD,255);centered(g,"RED "+view.red()+"   —   "+view.blue()+" BLUE",cx,height/2,TEXT);centered(g,"次の試合は管理者が /start",cx,height/2+22,MUTED);}
  super.extractRenderState(g,mx,my,delta);
 }
}
