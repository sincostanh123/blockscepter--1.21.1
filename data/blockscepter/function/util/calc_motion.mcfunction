summon marker ^ ^ ^ {Tags:["blockscepter_p1"]}
summon marker ^ ^ ^1 {Tags:["blockscepter_p2"]}
execute store result score #X1 bs.val run data get entity @e[type=marker,tag=blockscepter_p1,limit=1] Pos[0] 100
execute store result score #Y1 bs.val run data get entity @e[type=marker,tag=blockscepter_p1,limit=1] Pos[1] 100
execute store result score #Z1 bs.val run data get entity @e[type=marker,tag=blockscepter_p1,limit=1] Pos[2] 100
execute store result score #X2 bs.val run data get entity @e[type=marker,tag=blockscepter_p2,limit=1] Pos[0] 100
execute store result score #Y2 bs.val run data get entity @e[type=marker,tag=blockscepter_p2,limit=1] Pos[1] 100
execute store result score #Z2 bs.val run data get entity @e[type=marker,tag=blockscepter_p2,limit=1] Pos[2] 100
scoreboard players operation #X2 bs.val -= #X1 bs.val
scoreboard players operation #Y2 bs.val -= #Y1 bs.val
scoreboard players operation #Z2 bs.val -= #Z1 bs.val
data modify storage blockscepter:args motion.Motion set value [0d,0d,0d]
$execute store result storage blockscepter:args motion.Motion[0] double $(v) run scoreboard players get #X2 bs.val
$execute store result storage blockscepter:args motion.Motion[1] double $(v) run scoreboard players get #Y2 bs.val
$execute store result storage blockscepter:args motion.Motion[2] double $(v) run scoreboard players get #Z2 bs.val

kill @n[tag=blockscepter_p1,type=marker]
kill @n[tag=blockscepter_p2,type=marker]
