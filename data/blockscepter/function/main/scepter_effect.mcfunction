summon marker ~ ~ ~ {Tags:["blockscepter_scepter_effect_args"],data:{user:{},user_id:1}}
data modify entity @n[tag=blockscepter_scepter_effect_args,limit=1,type=marker] data.user set from entity @s UUID 
data modify entity @n[tag=blockscepter_scepter_effect_args,limit=1,type=marker] data.user_id set from entity @s UUID[0]

function blockscepter:scepter_effect/armor with entity @n[tag=blockscepter_scepter_effect_args,type=marker] data
function blockscepter:scepter_effect/blessed with entity @n[tag=blockscepter_scepter_effect_args,type=marker] data
# say 1

kill @n[tag=blockscepter_scepter_effect_args,type=marker]