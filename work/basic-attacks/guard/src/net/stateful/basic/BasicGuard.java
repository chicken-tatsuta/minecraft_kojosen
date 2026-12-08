package net.stateful.basic;

import java.util.*;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import com.mojang.brigadier.arguments.StringArgumentType;
import net.minecraft.core.component.DataComponents;
import net.minecraft.resources.Identifier;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.scores.ScoreHolder;
import net.spell_engine.Platform;
import net.spell_engine.api.spell.event.SpellEvents;
import net.spell_engine.api.spell.registry.SpellRegistry;
import net.spell_engine.internals.casting.SpellCast;
import net.spell_engine.internals.casting.SpellCaster;
import net.spell_engine.internals.container.SpellContainerSource;
import net.spell_engine.internals.SpellExecution;
import net.spell_engine.internals.impact.SpellImpacts;
import net.spell_engine.fx.ReleaseFx;
import net.spell_engine.utils.AnimationHelper;

/** Server authority only. All attack statistics, models and FX remain in the datapack. */
public final class BasicGuard implements ModInitializer {
    private record Pending(UUID caster, UUID target, Identifier dim, long due, int generation) {}
    private static final List<Pending> pending = new ArrayList<>();
    private static final Map<UUID,Long> next = new HashMap<>();
    private static final Map<UUID,Integer> casts = new HashMap<>();
    public static int score(Player p, String objective, String holder) {
        var board=p.level().getScoreboard(); var obj=board.getObjective(objective);
        if (obj==null) return -999;
        var s=board.getPlayerScoreInfo(holder==null?p:ScoreHolder.forNameOnly(holder),obj);
        return s==null?-999:s.value();
    }
    public static boolean enabled(Player p) { return score(p,"sfba_rt","#enabled")==1; }
    public static boolean controlled(Player p) {
        return enabled(p) && (p.entityTags().contains("sf1_enrolled") || p.entityTags().contains("sf2_test"));
    }
    public static boolean canFight(Player p) {
        if (!(p instanceof ServerPlayer sp) || !enabled(p) || !p.isAlive() || p.isSpectator()) return false;
        if (p.entityTags().contains("sf2_test")) return score(p,"sf1_rt","#state")==0;
        if (sp.isCreative()) return false;
        return p.entityTags().contains("sf1_active") && p.entityTags().contains("sf1_enrolled")
            && score(p,"sf1_rt","#state")==3 && score(p,"sf1_wait",null)==0
            && score(p,"sf1_epoch",null)==score(p,"sf1_rt","#epoch");
    }
    public static boolean vanillaAttackAllowed(Player p) {
        if (!controlled(p)) return true;
        var skill=((SpellCaster.Player)p).getActiveMeleeSkill();
        return canFight(p) && skill!=null
            && SpellContainerSource.getFirstSourceOfSpell(skill.unwrapKey().orElseThrow().identifier(),p)!=null;
    }
    private static int role(Identifier id) {
        if (!id.getNamespace().equals("stateful")) return 0;
        return switch(id.getPath()) {
            case "assassin/basic_attack" -> 1; case "mage/basic_attack" -> 2;
            case "tank/basic_attack" -> 3; case "support/basic_attack" -> 4; default -> 0;
        };
    }
    private static boolean held(Player p, int r) {
        var c=p.getMainHandItem().get(DataComponents.CUSTOM_DATA);
        if (c==null) return false; var n=c.copyTag();
        return n.getIntOr("stateful_champion",0)==1 && n.getIntOr("slot",-1)==0
            && n.getIntOr("owner",-1)==score(p,"sf2_pid",null)
            && n.getIntOr("role",-1)==r && score(p,"sf2_role",null)==r
            && n.getIntOr("generation",-1)==score(p,"sf2_gen",null);
    }
    @Override public void onInitialize() {
        MeteorTelegraph.init();
        TankQuake.init();
        CombatPolish.init();
        DecayingWard.init();
        UltimateBuff.init();
        AttributedDots.init();
        ReturningBlade.init();
        LightningDash.init();
        SpellEvents.CASTING_ATTEMPT.PRE.register(args -> {
            var p=args.caster(); var id=args.spell().unwrapKey().orElseThrow().identifier(); int r=role(id);
            if (!(p instanceof ServerPlayer) || r==0) return null;
            if (!canFight(p) || !held(p,r)) return SpellCast.Attempt.none();
            if (p.level().getGameTime()<next.getOrDefault(p.getUUID(),Long.MIN_VALUE))
                return SpellCast.Attempt.failOnCooldown(new SpellCast.Attempt.OnCooldownInfo());
            return null;
        });
        SpellEvents.SPELL_CAST.register(args -> {
            var p=args.caster(); var id=args.spell().unwrapKey().orElseThrow().identifier(); int r=role(id);
            if (r==0 || !(p instanceof ServerPlayer) || !enabled(p)) return;
            long now=p.level().getGameTime();
            int ticks=Math.max(1,Math.round(args.spell().value().cost.cooldown.duration*20));
            int reduced=UltimateBuff.basicTicks(p,ticks);
            if(reduced!=ticks)((SpellCaster.Player)p).getCooldownManager().set(args.spell(),reduced);
            ticks=reduced;
            next.put(p.getUUID(),now+ticks);casts.merge(p.getUUID(),1,Integer::sum);
            if(r==1) {
                // Always complete the visual combo; only the original target may receive damage.
                pending.add(new Pending(p.getUUID(),(args.targets().isEmpty()?null:args.targets().getFirst().getUUID()),p.level().dimension().identifier(),now+2,score(p,"sf2_gen",null)));
            }
        });
        ServerTickEvents.END_SERVER_TICK.register(server -> {
            var board=server.getScoreboard(); var mark=board.getObjective("sfba_rt");
            if(mark!=null) board.getOrCreatePlayerScore(ScoreHolder.forNameOnly("#guard_loaded"),mark).set(1);
            var copy=new ArrayList<Pending>();
            var it=pending.iterator();
            while(it.hasNext()) {
                var x=it.next(); var p=server.getPlayerList().getPlayer(x.caster());
                if(p==null || !canFight(p) || !held(p,1) || score(p,"sf2_gen",null)!=x.generation()
                    || !p.level().dimension().identifier().equals(x.dim())) {it.remove();continue;}
                if(p.level().getGameTime()>=x.due()){copy.add(x);it.remove();}
            }
            for(var x:copy) {
                var p=server.getPlayerList().getPlayer(x.caster());
                var t=x.target()==null?null:p.level().getEntity(x.target());
                var spell=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:assassin/basic_followup")).orElse(null);
                if(spell==null)continue;
                if(t instanceof LivingEntity living && living.isAlive() && p.distanceTo(t)<=3.5 && p.hasLineOfSight(t))
                    SpellImpacts.performImpacts(p.level(),p,t,p,spell,spell.value().impacts,new SpellExecution.ImpactContext());
                ReleaseFx.send(p.level(),p,spell,1);
                AnimationHelper.sendAnimation(p,Platform.tracking(p),SpellCast.Animation.RELEASE,spell.value().release.animation,1);
            }
            // Epoch-qualified next times are naturally monotonic within a level; release disconnected records.
            next.keySet().removeIf(uuid -> server.getPlayerList().getPlayer(uuid)==null);
        });
        // Console-only, additionally opt-in via lab scoreboard; exercises the real server request path.
        CommandRegistrationCallback.EVENT.register((dispatcher,access,environment) -> {
            dispatcher.register(Commands.literal("sf_basic_test").requires(s->s.getEntity()==null)
                .then(Commands.argument("caster",EntityArgument.player())
                .then(Commands.argument("role",StringArgumentType.word())
                .then(Commands.argument("target",EntityArgument.entity()).executes(ctx->{
                    var p=EntityArgument.getPlayer(ctx,"caster");if(score(p,"sfba_rt","#test")!=1)return 0;
                    var target=EntityArgument.getEntity(ctx,"target");
                    var request=StringArgumentType.getString(ctx,"role");
                    if(request.equals("heal") && target instanceof LivingEntity l){l.removeAllEffects();l.setHealth(l.getMaxHealth());l.invulnerableTime=0;return 1;}
                    if(request.equals("left")){p.attack(target);return 1;}
                    if(request.equals("casts"))return casts.getOrDefault(p.getUUID(),0);
                    if(request.equals("clear")){next.remove(p.getUUID());casts.remove(p.getUUID());return 1;}
                    if(request.equals("oldset") || request.equals("oldcd")){
                        var entry=SpellRegistry.from(p.level()).get(Identifier.parse("stateful:champion/assassin/strike")).orElseThrow();
                        var cd=((SpellCaster.Player)p).getCooldownManager();
                        if(request.equals("oldset")){cd.set(entry,200);return 1;}
                        return (int)Math.ceil(cd.getCooldownProgress(entry,0)*200);
                    }
                    if(request.equals("oldmelee")){
                        var id=Identifier.parse("stateful:champion/assassin/strike");
                        var entry=SpellRegistry.from(p.level()).get(id).orElseThrow();
                        var attack=entry.value().deliver.melee.attacks.getFirst();
                        net.spell_engine.internals.delivery.melee.Melee.performAttackAgainstTargets(p,new net.spell_engine.internals.delivery.melee.Melee.AttackContext(id,attack.id,1),new int[]{target.getId()});return 1;
                    }
                    var id=Identifier.parse("stateful:"+request+"/basic_attack");
                    ((SpellCaster.Player)p).getInteractor().requestCast(id,new SpellCast.TargetSnapshot(List.of(target.getId()),target.position()));
                    return 1;
                })))));
        });
    }
}
