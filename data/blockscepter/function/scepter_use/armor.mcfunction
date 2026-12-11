scoreboard players set @s bs.armor_tick 9600
attribute @s minecraft:generic.armor modifier add blockscepter:armor_scepter 20 add_value
attribute @s minecraft:generic.armor_toughness modifier add blockscepter:armor_scepter 12 add_value
playsound minecraft:item.armor.equip_netherite

$function blockscepter:util/effect_bossbar_add {effect:"armor",name:"护甲",ticks:9600,user_id:$(user_id)}