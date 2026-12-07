usable_items=[
    ["红石","redstone_block"],
    ["篝火","campfire"],
    ["下界合金块","netherite_block"],
    ["凋零骷髅头颅","wither_skeleton_skull"],
    ["TNT","tnt"],
    ["避雷针","lightning_rod"],
    ["酿造台","brewing_stand"],
    ["不死图腾","totem_of_undying"],
    ["金胡萝卜","golden_carrot"],
    ["风弹","wind_charge"],
    ["末影珍珠","ender_pearl"],
    ["剑","netherite_sword","#minecraft:swords"],
    ["护甲","netherite_chestplate","#blockscepter:armor"],
    ["镐","netherite_pickaxe","#minecraft:pickaxes"],
    ["黑曜石","obsidian"],
    ["基岩","bedrock"],
    ["发射器","dispenser"],
    ["唱片机","jukebox"],
    ["音符盒","note_block"],
    ["冰","ice","#blockscepter:ice"],
    ["雪","snow","#blockscepter:snow"],
    ["下界岩","netherrack"],
    ["滴水石锥","pointed_dripstone"],
    ["铁砧","anvil"],
    ["活塞","piston"],
    ["蜘蛛网","cobweb"],
    ["附魔台","enchanting_table"],
    ["钻石块","diamond_block"],
    ["金块","gold_block"],
    ["绿宝石块","emerald_block"],
    ["青金石块","lapis_block"],
    ["信标","beacon"],
    ["附魔金苹果","enchanted_golden_apple"],
    ["钟","bell"],
    ["炼药锅","cauldron"],
    ["附魔之瓶","experience_bottle"],
    ["橡木原木","oak_log"],
    ["丛林木原木","jungle_log"]
]
items_name_cn = [item[0] for item in usable_items]

tag="""\
{{
    "values":[
{items}
    ]
}}
""".format(items=",\n".join([f"        \"{name[-1]}\"" for name in usable_items]))

function_1test_template="""\
setblock ~ ~ ~ chest
item replace block ~ ~ ~ container.0 with written_book[written_book_content={{pages:['{{"text":"权杖使用方法:\\\\n主手持权杖,副手持物品,右键或丢弃(默认Q)使用相关功能\\\\n副手持创造核心右键合成创世权杖\\\\n测试函数：/function blockscepter:1test"}}','{{"text":"权杖配方：\\\\n合金锭 下界之星 合金锭\\\\n钻石 烈焰棒 钻石\\\\n末影之眼 风之棒 末影之眼\\\\n\\\\n创造核心配方:\\\\n合金块 下界之星 黑曜石\\\\n钻石块 草方块 磁石\\\\n紫珀块 龙蛋 末影之眼"}}',{item_name_lines}],author:"wxxhhh",title:"使用方法"}}]
item replace block ~ ~ ~ container.1 with shulker_box[custom_name='"配方"']
item replace block ~ ~ ~ container.2 with shulker_box[custom_name='"可用物品"']
item replace block ~ ~ ~ container.3 with shulker_box[custom_name='"可用物品"']
{recipe_box}
{usable_item_boxes}
"""

recipe_box_str="""\
data modify block ~ ~ ~ Items[{Slot:1b}].components."minecraft:container" set value [{item:{id:"netherite_ingot"},slot:0},{item:{id:nether_star},slot:1},{item:{id:"netherite_ingot"},slot:2},{item:{id:diamond},slot:9},{item:{id:"blaze_rod"},slot:10},{item:{id:diamond},slot:11},{item:{id:ender_eye},slot:18},{item:{id:"breeze_rod"},slot:19},{item:{id:ender_eye},slot:20},{item:{id:"crossbow",components:{"minecraft:custom_data":{blockscepter:1b},"minecraft:custom_model_data":1,rarity:"rare","minecraft:item_name":"权杖",hide_additional_tooltip:{},"minecraft:enchantments":{levels:{"blockscepter:damage_immunity":1}}}},slot:12},{slot:5,item:{id:"netherite_block"}},{slot:6,item:{id:"nether_star"}},{slot:7,item:{id:"obsidian"}},{slot:14,item:{id:"diamond_block"}},{slot:15,item:{id:"grass_block"}},{slot:16,item:{id:"lodestone"}},{slot:23,item:{id:"purpur_block"}},{slot:24,item:{id:"dragon_egg"}},{slot:25,item:{id:"ender_eye"}},{slot:17,item:{id:"carrot_on_a_stick",components:{"minecraft:custom_data":{creation_core:1b},"minecraft:custom_model_data":2,"unbreakable":{},"minecraft:enchantments":{"infinity":1},"custom_name":"创造核心",rarity:"epic"}}},{slot:22,item:{id:"crossbow",components:{"custom_data":{blockscepter:1b,creation_scepter:1b},"custom_model_data":33550336,"custom_name":'"创世权杖"',rarity:"epic",hide_additional_tooltip:{},"minecraft:enchantments":{levels:{"blockscepter:damage_immunity":1}}}}}]
"""


item_name_lines = []
tutorial_items = items_name_cn.copy()
tutorial_items.insert(0, "可用物品：")
for page_index in range(len(items_name_cn)//14 + 1):
    page = "'{\"text\":\""
    page += "\\\\n".join(
        tutorial_items[page_index*14: min((page_index+1)*14,len(tutorial_items))]
    )
    page += "\"}'"
    item_name_lines.append(page)
item_name_lines = ",".join(item_name_lines)

usable_item_boxes = []
for i in range(len(usable_items)//27+1):
    box = "data modify block ~ ~ ~ Items[{{Slot:{i}b}}].components.\"minecraft:container\" set value [".format(i=i+2)
    box += ",".join(["{{item:{{id:{id}}},slot:{slot}}}".format(id=id[1],slot=slot) for slot,id in enumerate(usable_items[i*27:min((i+1)*27,len(usable_items))])])
    box += "]"
    usable_item_boxes.append(box)
usable_item_boxes = "\n".join(usable_item_boxes)

function_1test = function_1test_template.format(usable_item_boxes=usable_item_boxes,recipe_box=recipe_box_str,item_name_lines=item_name_lines)

give_book_command = """\
give @s written_book[written_book_content={{pages:['{{"text":"权杖使用方法:\\\\n主手持权杖,副手持物品,右键或丢弃(默认Q)使用相关功能\\\\n副手持创造核心右键合成创世权杖\\\\n测试函数：/function blockscepter:1test"}}','{{"text":"权杖配方：\\\\n合金锭 下界之星 合金锭\\\\n钻石 烈焰棒 钻石\\\\n末影之眼 风之棒 末影之眼\\\\n\\\\n创造核心配方:\\\\n合金块 下界之星 黑曜石\\\\n钻石块 草方块 磁石\\\\n紫珀块 龙蛋 末影之眼"}}',{item_name_lines}],author:"wxxhhh",title:"使用方法"}}]
""".format(item_name_lines=item_name_lines)


with open("data/blockscepter/function/1test.mcfunction", "w",encoding="utf-8") as f:
    f.write(function_1test)
with open("data/blockscepter/tags/item/usable.json", "w",encoding="utf-8") as f:
    f.write(tag)
with open("data/blockscepter/function/otherthings/give_tutorial_book.mcfunction", "w",encoding="utf-8") as f:
    f.write(give_book_command)