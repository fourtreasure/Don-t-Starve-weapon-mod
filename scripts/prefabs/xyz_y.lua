local assets =
{
    Asset("ANIM", "anim/xyz_y.zip"),
    Asset("ANIM", "anim/swap_xyz_y.zip"),
    Asset("ATLAS", "images/xyz_y.xml"), --加载物品栏贴图
    Asset("IMAGE", "images/xyz_y.tex"),
}

local function onequip(inst, owner)
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("equipskinneditem", inst:GetSkinName())
        owner.AnimState:OverrideItemSkinSymbol("swap_object", skin_build, "swap_xyz_y", inst.GUID, "swap_xyz_y")
    else
        owner.AnimState:OverrideSymbol("swap_object", "swap_xyz_y", "swap_xyz_y")
    end
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("unequipskinneditem", inst:GetSkinName())
    end
end

local function OnAttack(weapon, attacker, target)
    --带电
    if target ~= nil and target:IsValid() and attacker ~= nil and attacker:IsValid() then
        SpawnPrefab("electrichitsparks"):AlignToTarget(target, attacker, true)
    end

   if target and target.components.health and not target.components.health:IsDead() then
    local x,y,z = target:GetPosition():Get()
    SpawnPrefab("wanda_attack_shadowweapon_old_fx").Transform:SetPosition(x,y+1,z)--警钟攻击特效
end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("xyz_y")
    inst.AnimState:SetBuild("xyz_y")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("sharp")
    inst:AddTag("pointy")

    --weapon (from weapon component) added to pristine state for optimization
    inst:AddTag("weapon")

    MakeInventoryFloatable(inst, "med", 0.05, {1.1, 0.5, 1.1}, true, -9)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("weapon")
    -- 武器伤害
    inst.components.weapon:SetDamage(400)
    -- 攻击距离
    inst.components.weapon:SetRange(2)
    inst.components.weapon:SetOnAttack(OnAttack)
    inst.components.weapon:SetElectric()
    -------

    -- inst:AddComponent("tool")
    -- inst.components.tool:SetAction(ACTIONS.CHOP, 2)--斧头
    -- inst.components.tool:SetAction(ACTIONS.MINE, 2)
    -- inst.components.tool:SetAction(ACTIONS.NET, 2)--

    --inst:AddComponent("finiteuses")
    --inst.components.finiteuses:SetMaxUses(500)
    --inst.components.finiteuses:SetUses(500)
    --inst.components.finiteuses:SetConsumption(ACTIONS.MINE, 1)
    --inst.components.finiteuses:SetConsumption(ACTIONS.CHOP, 1)
    --inst.components.finiteuses:SetOnFinished(inst.Remove)

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/xyz_y.xml"


    local planardamage = inst:AddComponent("planardamage")--添加位面伤害组件
	planardamage:SetBaseDamage(30)--位面伤害 默认30

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("xyz_y", fn, assets)