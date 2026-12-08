data modify storage stateful:inspect ally set value {effects:[]}
data modify storage stateful:inspect ally.health set from entity S2_Ally Health
data modify storage stateful:inspect ally.effects set from entity S2_Ally active_effects
data modify storage stateful:inspect ally.pos set from entity S2_Ally Pos
tellraw @s [{"text": "S2_Ally "}, {"nbt": "ally", "storage": "stateful:inspect"}]
data modify storage stateful:inspect enemy set value {effects:[]}
data modify storage stateful:inspect enemy.health set from entity S2_Enemy Health
data modify storage stateful:inspect enemy.effects set from entity S2_Enemy active_effects
data modify storage stateful:inspect enemy.pos set from entity S2_Enemy Pos
tellraw @s [{"text": "S2_Enemy "}, {"nbt": "enemy", "storage": "stateful:inspect"}]
