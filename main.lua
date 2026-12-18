Neonmod = Neonmod or {}
Neonmod.mod = SMODS.current_mod

--#region Atlases

SMODS.Atlas { -- Jokers
    key = 'jonklers',
    path = 'jonklers.png',
    px = 71,
    py = 95
}

SMODS.Atlas { -- Jokers 2
    key = 'jonklers2',
    path = 'piss.png',
    px = 71,
    py = 95
}

SMODS.Atlas { -- Blinds
    key = 'bossbattle',
    path = 'blinding.png',
    px = 34,
    py = 34
}

SMODS.Atlas { -- Deck
    key = 'deck',
    path = 'Deck.png',
    px = 71,
    py = 95
}

SMODS.Atlas { -- Speck
    key = 'spectral',
    path = 'Spectral.png',
    px = 71,
    py = 95
}

SMODS.Atlas { -- Sleeve
    key = "sleeveatlas",
    path = "Sleeve.png",
    px = 73,
    py = 95
}

SMODS.Atlas { -- Personalized Blinds
    key = 'personalized',
    path = 'personalized.png',
    atlas_table = 'ANIMATION_ATLAS',
    frames = 21,
    px = 34,
    py = 34
}

SMODS.Atlas { -- Animated Blinds
    key = 'animblinds',
    path = 'blinds.png',
    atlas_table = 'ANIMATION_ATLAS',
    frames = 21,
    px = 34,
    py = 34
}

SMODS.Atlas { -- Still Alive
    key = 'stillalive',
    path = 'Still Alive.png',
    px = 302,
    py = 302
}

SMODS.Atlas { -- Characters
    key = 'synth',
    path = 'synth.png',
    px = 71,
    py = 71
}
SMODS.Atlas { -- Characters (2)
    key = 'morshu',
    path = 'Sorry, Link.png',
    px = 71,
    py = 71
}

SMODS.Atlas { -- shh
    key = "secret",
    path = "boring_stuff.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "banners",
    path = "banners.png",
    px = 252,
    py = 402
}

SMODS.Atlas { -- LEND ME YOUR POWER!
    key = 'omega',
    path = 'OMEGA FLOWERY.png',
    atlas_table = 'ANIMATION_ATLAS',
    frames = 14,
    px = 71,
    py = 95
}

SMODS.Atlas { -- Stake
    key = 'stakery',
    path = 'OMEGA BLINDERY.png',
    atlas_table = 'ANIMATION_ATLAS',
    frames = 14,
    px = 29,
    py = 29
}

SMODS.Atlas { -- Stake
    key = 'stakerystatic',
    path = 'OMEGA BLINDERY.png',
    px = 29,
    py = 29
}

SMODS.Atlas { -- LEND ME YOUR POWER!
    key = 'stickerpot',
    path = 'Stickery.png',
    atlas_table = 'ANIMATION_ATLAS',
    frames = 14,
    px = 71,
    py = 95
}

SMODS.Atlas { -- Ogerpon
    key = "tealmask",
    path = "Ogerpon.png",
    px = 71,
    py = 95
}

Neonmod.custom_colors = {
    FLOWERMAN = HEX("fee601"),
    banners = {
        neon = {
            BACKGROUND = HEX("ee5d7d"),
            BACKGROUND2 = HEX("a34775"),
            UI = HEX("ff454c"),
            PARTICLES_1 = HEX("c94f79"),
            PARTICLES_2 = HEX("ab5ba9")
        },
    },
    TRANSPARENT = HEX("00000000")
}
G.ARGS.LOC_COLOURS.neonmod_clear = Neonmod.custom_colors.TRANSPARENT
--G.ARGS.LOC_COLOURS.key = Neonmod.custom_colors.key
--#endregion

--#region File Loading

local jokers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/jokers")
for _, file in ipairs(jokers_src) do
    assert(SMODS.load_file("src/jokers/" .. file))()
end

local blind_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/blinds")
for _, file in ipairs(blind_src) do
    assert(SMODS.load_file("src/blinds/" .. file))()
end

if JokerDisplay then
    SMODS.load_file("joker_display_definitions.lua")()
end

--local random_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/random")
--for _, file in ipairs(random_src) do
--    assert(SMODS.load_file("src/random/" .. file))()
--end

SMODS.current_mod.optional_features = function()
    return {
        post_trigger = true,
        retrigger_joker = true,
        cardareas = {
            discard = true,
            deck = true
        },
    }
end
--#endregion

--[[
Neonmod.joker_value_exclusions = {
    x_mult = 1,
    x_chips = 1,
    xmult = 1,
    xchips = 1,
    h_size = 0,
    d_size = 0,
    mult = 0,
    chips = 0,
    e_mult = 1,
    e_chips = 1,
    emult = 1,
    echips = 1,
}

-- Thanks to [Name here once I check Discord] for pointing me towards this.
function Neonmod.perform_operations(val1, op, val2)
    if type(val2) == 'number' then
        if op == '=' then return val2 end
        if op == '+' then return val1 + val2 end
        if op == '-' then return val1 - val2 end
        if op == '*' then return val1 * val2 end
        if op == '/' then return val1 / val2 end
        if op == '%' then return val1 % val2 end
        --        if op == '^' then return val1 ^ val2 end
    elseif type(val1) == 'number' and type(val2) == 'table' then
        local final = val1
        for _, v in ipairs(val2) do
            final = Neonmod.perform_operations(final, op, v)
        end
        return final
    end
end]]

--[[
function Neonmod.modify_joker_values(card, modifytbl, exclusions, ignoreimmutable, nodeckeffects)
    if not card or not modifytbl or (card.config.center.immutable and not ignoreimmutable) then return end
    -- local cardwasindeck = card.added_to_deck
    -- if not nodeckeffects and cardwasindeck then card:remove_from_deck(true) end
    exclusions = exclusions or Neonmod.joker_value_exclusions
    local ops = { '=', '+', '-', '*', '/', '%' } --, '^'}
    local function modify_value(ref_table, ref_value, isdirectlyinability)
        local value = ref_table[ref_value]
        if type(value) == 'table' and (ignoreimmutable or ref_value ~= 'immutable') and (not isdirectlyinability or exclusions[ref_value] ~= true) then
            for k in pairs(value) do
                modify_value(value, k)
            end
        elseif type(value) == 'number' and (not isdirectlyinability or (not (exclusions[ref_value] == true or exclusions[ref_value] == value))) then
            for _, v in ipairs(ops) do
                if modifytbl[v] then
                    ref_table[ref_value] = Neonmod.perform_operations(value, v, modifytbl[v])
                end
            end
        end
    end
    card:generate_UIBox_ability_table(true)
    for k in pairs(card.ability) do
        modify_value(card.ability, k, true)
    end
    --[[    local probmod = card.ability.soe_probability_modifier or {}
    for _, v in ipairs(ops) do
        if modifytbl[v] then
            probmod[v] = probmod[v] or {}
            probmod[v][#probmod[v]+1] = {value = modifytbl[v], denominator = true, numerator = true}
        end
    end
    card.ability.soe_probability_modifier = probmod--]] -- no clue what this does
-- if not nodeckeffects and cardwasindeck then card:add_to_deck(true) end
--end
if Finity and Finity.register_rarity then
    --Finity.register_rarity("mymod_shiny", "Rare")              --treated as Rare, never created by the effects of the Jokers above
    Finity.register_rarity("neonmod_unbound", "Legendary", true) --same tier as Exotic and can be created
end
