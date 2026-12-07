summon marker ^ ^ ^ {Tags:["blockscepter_p1"]}
summon marker ^ ^ ^1 {Tags:["blockscepter_p2"]}
execute store result score #X1 bs._val run data get entity @e[type=marker,tag=blockscepter_p1,limit=1] Pos[0] 100
execute store result score #Y1 bs._val run data get entity @e[type=marker,tag=blockscepter_p1,limit=1] Pos[1] 100
execute store result score #Z1 bs._val run data get entity @e[type=marker,tag=blockscepter_p1,limit=1] Pos[2] 100
execute store result score #X2 bs._val run data get entity @e[type=marker,tag=blockscepter_p2,limit=1] Pos[0] 100
execute store result score #Y2 bs._val run data get entity @e[type=marker,tag=blockscepter_p2,limit=1] Pos[1] 100
execute store result score #Z2 bs._val run data get entity @e[type=marker,tag=blockscepter_p2,limit=1] Pos[2] 100
scoreboard players operation #X2 bs._val -= #X1 bs._val
scoreboard players operation #Y2 bs._val -= #Y1 bs._val
scoreboard players operation #Z2 bs._val -= #Z1 bs._val
data modify entity @e[tag=blockscepter_p1,type=marker,limit=1] data set value {Motion:[0d,0d,0d]}
$execute store result entity @n[type=marker,tag=blockscepter_p1,limit=1] data.Motion[0] double $(v) run scoreboard players get #X2 bs._val
$execute store result entity @n[type=marker,tag=blockscepter_p1,limit=1] data.Motion[1] double $(v) run scoreboard players get #Y2 bs._val
$execute store result entity @n[type=marker,tag=blockscepter_p1,limit=1] data.Motion[2] double $(v) run scoreboard players get #Z2 bs._val
data modify entity @n[tag=blockscepter_calc_motion_args,type=marker] Motion set from entity @e[type=marker,tag=blockscepter_p1,limit=1] data.Motion

kill @n[tag=blockscepter_p1,type=marker]
kill @n[tag=blockscepter_p2,type=marker]