SMODS.current_mod.calculate = function(self, context)
    G.GAME.neonmod_recentvolumes = G.GAME.neonmod_recentvolumes or {}
    G.GAME.neonmod_inputdevices = #love.audio.getRecordingDevices()
    G.GAME.neonmod_outputdevices = {} --love.audio.getPlaybackDevices()33
    G.GAME.neonmod_devicecount = G.GAME.neonmod_inputdevices
    -- G.GAME.neonmod_devicecount = (tonumber(#G.GAME.neonmod_inputdevices) or 0) + (tonumber(#G.GAME.neonmod_outputdevices) or 0)
    -- G.GAME.neonmod_maindevice = G.GAME.neonmod_maindevice or nil
    --[[if #G.GAME.neonmod_inputdevices > 0 then
        G.GAME.neonmod_maindevice = G.GAME.neonmod_inputdevices[1]
    end
    table.insert(G.GAME.neonmod_recentvolumes, "???")
    if #G.GAME.neonmod_recentvolumes >= 20 then
        table.remove(G.GAME.neonmod_recentvolumes, 1)
    end]]
    if context.setting_blind and context.blind.boss then
        --G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante or G.GAME.round_resets.ante
        if G.GAME.modifiers.neonmod_campaign_required and G.GAME.blind.config.blind.boss.showdown then
            local enhanced_count = 0
            local min_count = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if next(SMODS.get_enhancements(playing_card)) and playing_card:get_seal() and playing_card.edition then
                    enhanced_count = enhanced_count + 1
                end
                min_count = min_count + 0.5
            end
            if enhanced_count < min_count then
                G.STATE = G.STATES.GAME_OVER
                if not G.GAME.won and not G.GAME.seeded and not G.GAME.challenge then
                    G.PROFILES[G.SETTINGS.profile].high_scores.current_streak.amt = 0
                end
                G:save_settings()
                G.FILE_HANDLER.force = true
                G.STATE_COMPLETE = false
            end
        end
    end
    if context.ante_change and context.ante_end then
        if G.GAME.modifiers.neonmod_gain_booster_slots_each_ante then
            SMODS.change_booster_limit(G.GAME.modifiers.neonmod_gain_booster_slots_each_ante)
        end
    end
end -- doesn't do much rn because there's seemingly no way to get the actual volume





SMODS.Attribute {
    key = 'overrule_compat',
    keys = { 'j_jolly', 'j_joker' }
}
SMODS.Attribute { key = 'nintendo' }
SMODS.Attribute { key = 'videogame' }
SMODS.Attribute { key = 'unbound' }

Neonmod = Neonmod or {}
Neonmod.mod = SMODS.current_mod

function Neonmod.get_highlighted_cards(areas, ignore, min, max, blacklist, seed)
    ignore.checked = true
    blacklist = blacklist or function()
        return true
    end
    local cards = {}
    for i, area in pairs(areas) do
        if area.cards then
            for i2, card in pairs(area.cards) do
                if
                    card ~= ignore
                    and blacklist(card)
                    and (card.highlighted)
                    and not card.checked
                then
                    cards[#cards + 1] = card
                    card.checked = true
                end
            end
        end
    end
    for i, v in ipairs(cards) do
        v.checked = nil
    end
    if (#cards >= min and #cards <= max) then
        ignore.checked = nil
        return cards
    else
        for i, v in pairs(cards) do
            v.f_use_order = i
        end
        pseudoshuffle(cards, pseudoseed("forcehighlight" or seed))
        local actual = {}
        for i = 1, max do
            if cards[i] and not cards[i].checked and actual ~= ignore then
                actual[#actual + 1] = cards[i]
            end
        end
        table.sort(actual, function(a, b)
            return a.f_use_order < b.f_use_order
        end)
        for i, v in pairs(cards) do
            v.f_use_order = nil
        end
        ignore.checked = nil
        return actual
    end
    return {}
end

--[[SMODS.Language {
    key = "neonmod",
    label = "Jarona",
}--]]
