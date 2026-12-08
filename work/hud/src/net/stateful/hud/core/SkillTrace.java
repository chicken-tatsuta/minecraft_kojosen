package net.stateful.hud.core;
import java.util.*;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.damagesource.DamageSource;
public final class SkillTrace {
 public record Entry(UUID target,UUID caster,String spell){}
 private static final ThreadLocal<Deque<Entry>> entries=ThreadLocal.withInitial(ArrayDeque::new);
 public static void push(LivingEntity c,Entity t,String spell){entries.get().push(new Entry(t.getUUID(),c.getUUID(),spell));}
 public static void pop(){var q=entries.get();if(!q.isEmpty())q.pop();if(q.isEmpty())entries.remove();}
 public static String current(LivingEntity target,DamageSource source){if(source.getEntity()==null)return "";for(var e:entries.get())if(e.target().equals(target.getUUID())&&e.caster().equals(source.getEntity().getUUID()))return e.spell();return "";}
}
