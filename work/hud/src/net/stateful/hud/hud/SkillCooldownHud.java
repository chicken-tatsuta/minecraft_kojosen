package net.stateful.hud.hud;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.resources.Identifier;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.internals.casting.SpellCaster;
import static net.stateful.hud.theme.Theme.*;
public final class SkillCooldownHud {
 private static final String[][] KEYS={{},{"strike","blink","escape","ultimate"},{"bolt","explosion","root","ultimate"},{"sweep","net","guard","ultimate"},{"bolt","heal","protect","ultimate"}};
 private static final String[][] NAMES={{},{"影襲","影渡り","帰還する投刃","六連閃"},{"魔力貫通砲","魔力爆発","氷縛","メテオ・レイン"},{"薙ぎ払い","捕縛網","護陣","氷結領域"},{"護身弾","応急治療","守護の祝福","救済の環"}};
 private static final String[] ROLES={"","assassin","mage","tank","support"};
 public static void render(GuiGraphicsExtractor g,int w,int h,int role){
  var mc=Minecraft.getInstance();if(role<1||role>4||mc.player==null||mc.level==null||mc.player.isSpectator())return;
  var manager=((SpellCaster.Player)mc.player).getCooldownManager();int y=h-19;
  for(int i=0;i<4;i++){
   var stack=mc.player.getInventory().getItem(i+1);
   var data=stack.get(net.minecraft.core.component.DataComponents.CUSTOM_DATA);
   if(data==null||!data.copyTag().getBooleanOr("stateful_champion",false))continue;
   int x=w/2-90+(i+1)*20;
   var id=Identifier.parse("stateful:champion/"+ROLES[role]+"/"+KEYS[role][i]);
   var entry=SpellRegistry.from(mc.level).get(id);if(entry.isEmpty())continue;
   int ticks=manager.getCooldownDuration(entry.get());boolean ready=ticks<=0;
   g.fill(x,y,x+16,y+16,0xFF10141D);
   g.blit(net.minecraft.client.renderer.RenderPipelines.GUI_TEXTURED,Identifier.parse("stateful:textures/spell/champion/"+ROLES[role]+"/"+KEYS[role][i]+".png"),x,y,0,0,16,16,16,16);
   if(!ready){
    g.fill(x,y,x+16,y+16,0xB5101420);
    float progress=manager.getCooldownProgress(entry.get(),0);g.fill(x,y+16-(int)Math.ceil(16*progress),x+16,y+16,0x66000000);
    String value=ticks>=200?""+(int)Math.ceil(ticks/20.0):String.format(java.util.Locale.ROOT,"%.1f",Math.ceil(ticks/2.0)/10.0);
    g.pose().pushMatrix();g.pose().translate(x+8F,y+5F);g.pose().scale(0.8F,0.8F);var font=mc.font;
    int tx=-font.width(value)/2;g.text(font,value,tx+1,1,0xFF000000,false);g.text(font,value,tx,0,0xFFFFFFFF,false);g.pose().popMatrix();
   }else{
    int color=i==3?GOLD:0xFF70E9C1;
    g.fill(x,y+15,x+16,y+16,color);
    if(i==3){g.fill(x-1,y-1,x+17,y,GOLD);g.fill(x-1,y+16,x+17,y+17,GOLD);g.fill(x-1,y,x,y+16,GOLD);g.fill(x+16,y,x+17,y+16,GOLD);}
   }
  }
 }
}
