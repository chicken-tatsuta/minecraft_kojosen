package net.stateful.hud.overhead;
import net.minecraft.client.Minecraft;
import net.minecraft.client.DeltaTracker;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.world.phys.*;
import net.minecraft.world.level.ClipContext;
import net.stateful.hud.core.ClientState;
import org.joml.Matrix4f;
import org.joml.Vector4f;
import static net.stateful.hud.theme.Theme.*;
public final class Overhead {
 public static void render(GuiGraphicsExtractor g,DeltaTracker delta){var mc=Minecraft.getInstance();if(mc.level==null||mc.player==null)return;
  var camera=mc.gameRenderer.mainCamera();if(!camera.isInitialized())return;var pos=camera.position();var matrix=camera.getViewRotationProjectionMatrix(new Matrix4f());int n=0;
  var occupied=new java.util.ArrayList<int[]>();var players=new java.util.ArrayList<>(mc.level.players());players.sort(java.util.Comparator.comparingDouble(p->p==mc.crosshairPickEntity?-1:p.distanceToSqr(mc.player)));
  for(var p:players){
   if(p==mc.player||!p.isAlive()||p.isSpectator()||p.isInvisible()||p.isInvisibleTo(mc.player)||p.distanceToSqr(mc.player)>ClientState.config.overheadRange*ClientState.config.overheadRange)continue;
   String name=p.getTeam()==null?"":p.getTeam().getName();int side=name.equals("stateful_red")?1:name.equals("stateful_blue")?2:0;if(side==0)continue;
   var head=p.getPosition(delta.getGameTimeDeltaPartialTick(false)).add(0,p.getBbHeight()+0.4,0);
   if(mc.level.clip(new ClipContext(pos,head,ClipContext.Block.COLLIDER,ClipContext.Fluid.NONE,mc.player)).getType()!=HitResult.Type.MISS)continue;
   var rel=head.subtract(pos);var clip=matrix.transform(new Vector4f((float)rel.x,(float)rel.y,(float)rel.z,1));if(clip.w<=0)continue;
   float nx=clip.x/clip.w,ny=clip.y/clip.w;if(Math.abs(nx)>1.1||Math.abs(ny)>1.1)continue;
   int x=Math.round((nx*.5F+.5F)*g.guiWidth()),y=Math.round((.5F-ny*.5F)*g.guiHeight());
   boolean overlaps=false;for(var r:occupied)if(x+38>r[0]&&x-38<r[2]&&y+13>r[1]&&y-11<r[3]){overlaps=true;break;}if(overlaps)continue;occupied.add(new int[]{x-38,y-11,x+38,y+13});
   int color=team(side);g.fill(x-38,y-11,x+38,y+12,0x700A111B);centered(g,cut(p.getScoreboardName(),70),x,y-9,color);
   health(g,x-34,y+2,68,8,p.getHealth(),p.getMaxHealth(),p.getAbsorptionAmount(),color);
   if(mc.player.distanceToSqr(p)<144){
    String hp=Math.round(p.getHealth())+"/"+Math.round(p.getMaxHealth());
    g.pose().pushMatrix();g.pose().translate(x,y+3);g.pose().scale(0.7F,0.7F);
    int tx=-mc.font.width(hp)/2;g.text(mc.font,hp,tx,0,TEXT,true);g.pose().popMatrix();
   }
   if(++n>=12)break;
  }
 }
}
