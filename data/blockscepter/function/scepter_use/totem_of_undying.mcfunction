effect give @s resistance 10 4
scoreboard players set @s bs.bless_tick 3600
playsound item.totem.use
particle totem_of_undying ~ ~1.6 ~ 0.3 0.3 0.3 0.01 20

$function blockscepter:util/effect_bossbar_add {effect:"blessed",name:"护佑",ticks:3600,user_id:$(user_id)}