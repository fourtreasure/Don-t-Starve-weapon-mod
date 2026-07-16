GLOBAL.setmetatable(env, {__index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end})


PrefabFiles =
{
"xyz_y"
}

STRINGS.NAMES.XYZ_Y = "妖刀夜之色"
STRINGS.RECIPE_DESC.XYZ_Y = "释放夜之狂气"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.XYZ_Y = "小夜子的冰山一角"



AddRecipe2(
    "xyz_y",       --活木                     --紫宝石                   --噩梦燃料
    {Ingredient("livinglog", 1), Ingredient("purplegem", 1),Ingredient("nightmarefuel", 5)},
    TECH.NONE,
    {
        atlas="images/xyz_y.xml",
        image="xyz_y.tex",
    },
    {"WEAPONS"}--武器栏
)




























