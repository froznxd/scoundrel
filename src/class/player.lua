require("src.types")
local constants = require("src.constants")
local utils = require("src.utils")

local Player = {}
Player.__index = Player

---Creates a new instance of Player
---@param hp number
---@param weapon Card|nil
---@return Player
function Player.new(hp, weapon)
    local self = setmetatable({}, Player)

    self.hp = hp
    self.weapon = weapon
    self.weaponDamage = 0
    self.isWeaponEquipped = false

    return self
end

---player takes weapon damage
---@param card Card damage amount: 2 - 14
function Player:takeDamage(card)
    if (card.class ~= constants.CLASSES.MONSTER) then return end

    local monsterDamage = card.value
    local currentHP = self.hp
    local weaponDamage = self.weaponDamage

    -- tracks the durability damage of the weapon
    local durabilityDamage = 0

    -- tracks the total damage taken by the player
    local totalDamage = 0

    -- if the monster damage is less than the weapon damage = monster is killed
    if (monsterDamage <= weaponDamage) then
        totalDamage = 0

        -- deduct the durability damage from the weapon damage as monster is killed
        durabilityDamage = monsterDamage

        -- if the monster damage is greater than the weapon damage = player blocks some damage
    else
        totalDamage = monsterDamage - weaponDamage

        -- deduct 1 durability damage as player blocks some damage with the weapon
        durabilityDamage = 1
    end

    -- deduct durability damage from weapon damage
    self.weaponDamage = weaponDamage - durabilityDamage

    -- deduct total damage from player's hp
    self.hp = currentHP - totalDamage

    if (self.hp < 0) then self.hp = 0 end
end

---player heals hp
---@param card Card heal amount: 2 - 14
function Player:heal(card)
    if (card.class ~= constants.CLASSES.HEALTH) then return end

    local healAmount = card.value
    local currentHP = self.hp

    self.hp = currentHP + healAmount
    if (self.hp > constants.PLAYER_MAX_HP) then
        self.hp = constants.PLAYER_MAX_HP
    end
end

---player equips a weapon
---@param card Card
function Player:equipWeapon(card)
    if (card.class ~= constants.CLASSES.WEAPON) then return end

    self.weapon = card
    self.weaponDamage = card.value
    self.isWeaponEquipped = true
end

return Player
