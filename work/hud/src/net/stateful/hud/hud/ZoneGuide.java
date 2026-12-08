package net.stateful.hud.hud;
import java.util.*;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.core.particles.DustParticleOptions;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.level.ClipContext;
import net.minecraft.world.phys.HitResult;
import net.spell_engine.api.spell.fx.ParticleGroup;
import net.spell_engine.api.spell.fx.Easing;
import net.spell_engine.fx.ParticleHelper;
import net.stateful.hud.core.*;
import static net.stateful.hud.theme.Theme.*;
public final class ZoneGuide {
 static long lastTick=Long.MIN_VALUE;static int lastEpoch=-1;
 static int color(Model.Point p){return p.state()==4?0xFFFFD75F:p.owner()==1?RED:p.owner()==2?BLUE:0xFFF2E5BE;}
 public static void tick(){var mc=Minecraft.getInstance();if(!ClientState.active()||mc.level==null||mc.player==null)return;var s=ClientState.snapshot;if(s.state()!=2&&s.state()!=3)return;long now=mc.level.getGameTime();if(s.epoch()!=lastEpoch){lastEpoch=s.epoch();lastTick=Long.MIN_VALUE;}if(now==lastTick||now%20!=0)return;lastTick=now;
  for(var p:s.points()){
   if(!p.registered()||!mc.level.dimension().identifier().toString().equals(p.dimension())||p.radius()<=0||p.radius()>32||mc.player.position().distanceToSqr(new Vec3(p.x(),p.y(),p.z()))>96*96)continue;
   int rgb=color(p)&0xFFFFFF;
   // Terrain-following boundary samples form a soft boundary without a solid ring.
   for(int i=0;i<72;i++){double a=i*Math.PI*2/72,x=p.x()+Math.cos(a)*p.radius(),z=p.z()+Math.sin(a)*p.radius();
    var top=new Vec3(x,p.y()+p.height()+0.2,z);var bottom=new Vec3(x,p.y()-p.height()-1,z);var hit=mc.level.clip(new ClipContext(top,bottom,ClipContext.Block.COLLIDER,ClipContext.Fluid.NONE,mc.player));
    double y=hit.getType()==HitResult.Type.MISS?p.y()+0.1:hit.getLocation().y+0.09;
    mc.level.addParticle(new DustParticleOptions(rgb,1.5F),x,y,z,0,0,0);
   }
  }
 }
 public static void render(GuiGraphicsExtractor g,int w,int h,Model.Snapshot s){if(s.state()!=3)return;var mc=Minecraft.getInstance();if(mc.player==null)return;var points=s.points().stream().filter(p->p.registered()&&mc.player.level().dimension().identifier().toString().equals(p.dimension())).toList();if(points.isEmpty())return;
  var inside=points.stream().filter(Model.Point::inside).findFirst().orElse(null);if(inside==null)return;int x=w/2-86,y=47;
  String status;int accent=color(inside);
  if(inside.state()==4)status="競合中";
  else if(inside.owner()==s.side()&&inside.state()!=3)status="確保済み";
  else status="占領中 "+inside.percent()+"%";
  centered(g,"拠点"+inside.id()+"："+status,w/2,y+5,accent);
  int progress=inside.owner()==s.side()&&inside.state()!=3?100:inside.percent();
  g.fill(x+10,y+18,x+162,y+20,0x70303746);
  g.fill(x+10,y+18,x+10+152*Math.max(0,Math.min(100,progress))/100,y+20,accent);
 }
}
