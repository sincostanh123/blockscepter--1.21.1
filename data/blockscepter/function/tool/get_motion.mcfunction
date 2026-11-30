summon marker ^ ^ ^ {Tags:["__p1"]}
summon marker ^ ^ ^1 {Tags:["__p2"]}
execute store result score #X1 _val run data get entity @e[type=marker,tag=__p1,limit=1] Pos[0] 100
execute store result score #Y1 _val run data get entity @e[type=marker,tag=__p1,limit=1] Pos[1] 100
execute store result score #Z1 _val run data get entity @e[type=marker,tag=__p1,limit=1] Pos[2] 100
execute store result score #X2 _val run data get entity @e[type=marker,tag=__p2,limit=1] Pos[0] 100
execute store result score #Y2 _val run data get entity @e[type=marker,tag=__p2,limit=1] Pos[1] 100
execute store result score #Z2 _val run data get entity @e[type=marker,tag=__p2,limit=1] Pos[2] 100
scoreboard players operation #X2 _val -= #X1 _val
scoreboard players operation #Y2 _val -= #Y1 _val
scoreboard players operation #Z2 _val -= #Z1 _val
data modify entity @e[tag=__p1,type=marker,limit=1] data set value {Motion:[0d,0d,0d]}
$execute store result entity @n[type=marker,tag=__p1,limit=1] data.Motion[0] double $(v) run scoreboard players get #X2 _val
$execute store result entity @n[type=marker,tag=__p1,limit=1] data.Motion[1] double $(v) run scoreboard players get #Y2 _val
$execute store result entity @n[type=marker,tag=__p1,limit=1] data.Motion[2] double $(v) run scoreboard players get #Z2 _val
data modify entity @n[tag=motion_marker,type=marker] Motion set from entity @e[type=marker,tag=__p1,limit=1] data.Motion

kill @n[tag=__p1,type=marker]
kill @n[tag=__p2,type=marker]