--if context.pseudorandom_result and not context.result
SMODS.Joker {
    key = "tomodachipaper",
    atlas = 'jonklers',
    rarity = 1,
    cost = 5,
    pos = { x = 4, y = 8 },
    pixel_size = { w = 52, h = 48 },
    blueprint_compat = true,
    demicoloncompat = true,
    config = { extra = { dollars = 1, } },
    attributes = { 'economy', 'chance', 'joker', 'videogame' },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,
    calculate = function(self, card, context)
        if (context.pseudorandom_result and not context.result) or context.forcetrigger then
            G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + card.ability.extra.dollars
            return {
                dollars = card.ability.extra.dollars,
                func = function() -- This is for timing purposes, this goes after the dollar modification
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.dollar_buffer = 0
                            return true
                        end
                    }))
                end
            }
        end
    end
}

SMODS.Joker { -- Hands start with 999 Chips and 99 Mult, unless current Chips/Mult is greater
    key = "emesis",
    rarity = 3,
    atlas = 'jonklers2',
    pos = { x = 2, y = 0 },
    pixel_size = { w = 51, h = 82 },
    cost = 9,
    --discovered = false,
    blueprint_compat = false,
    demicoloncompat = false,
    attributes = { 'prevents_death', 'score', 'reset' },
    config = {
        extra = {
            storedchips = 0,
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.storedchips } }
    end,
    calculate = function(self, card, context)
        if context.first_hand_drawn and not context.blueprint then
            local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
            juice_card_until(card, eval, true)
        end
        --if context.before and G.GAME.current_round.hands_played == 0 then
        if context.final_scoring_step and not context.blueprint and G.GAME.current_round.hands_played <= 0 then
            if SMODS.calculate_round_score() > G.GAME.blind.chips then
                card.ability.extra.storedchips = (card.ability.extra.storedchips or 0) +
                    (SMODS.calculate_round_score() / 2)
                return {
                    score = -(SMODS.calculate_round_score() / 2),
                    no_message = true
                }
            end
        end
        if context.end_of_round and context.game_over and context.main_eval then
            if (G.GAME.blind.chips - G.GAME.chips) <= card.ability.extra.storedchips then -- See note about Talisman compatibility on the wiki
                local list = { "ph_emesis_msg1", "ph_emesis_msg2", "ph_emesis_msg3", "ph_emesis_msg4", "ph_emesis_msg5",
                    "ph_emesis_msg6" }
                local random_element = pseudorandom_element(list, "emesis_blue" .. G.GAME.round_resets.ante)
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()
                        play_sound('tarot1')
                        card.ability.extra.storedchips = 0
                        return true
                    end
                }))
                return {
                    message = localize('k_reset'),
                    saved = random_element,
                    colour = G.C.RED
                }
            end
        end
    end,
}

SMODS.Joker { -- Hands start with 999 Chips and 99 Mult, unless current Chips/Mult is greater
    key = "photochad",
    rarity = 3,
    atlas = 'jonklers2',
    pos = { x = 4, y = 0 },
    cost = 9,
    --discovered = false,
    blueprint_compat = true,
    demicoloncompat = true,
    attributes = { 'xmult' },
    config = { extra = { xmult = 1.5, }, },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            -- add a triggered flag (unique to your mod)
            context.other_card.ability.neonmod_playingcard_triggered = (context.other_card.ability.neonmod_playingcard_triggered or false)
            if context.other_card.ability.neonmod_playingcard_triggered == true then
                return {
                    xmult = card.ability.extra.xmult
                }
            end
            context.other_card.ability.neonmod_playingcard_triggered = true
        end
        if context.joker_main and not context.blueprint then
            for i = 1, #G.play.cards do
                G.play.cards[i].ability.neonmod_playingcard_triggered = false
            end
        end
        if context.forcetrigger then
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end,
}

SMODS.Joker {
    key = "wishiwashi",
    atlas = 'jonklers',
    rarity = 2,
    cost = 8,
    pos = { x = 3, y = 9 },
    pixel_size = { w = 20, h = 26 },
    --display_size = { w = 14 * 1.5, h = 18 * 1.5 },
    blueprint_compat = true,
    demicoloncompat = true,
    config = { extra = { odds = 4, } },
    attributes = { 'tag', 'generation', 'chance', 'rank', 'ace' },
    loc_vars = function(self, info_queue, card)
        --info_queue[#info_queue + 1] = { key = 'tag_double', set = 'Tag' }
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'neonmod_wishiwashi')
        return { vars = { numerator, denominator, --[[localize { type = 'name_text', set = 'Tag', key = 'tag_double' }--]] } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play --[[and not context.blueprint--]] then
            if (context.other_card:get_id() == 14) and SMODS.pseudorandom_probability(card, 'neonmod_wishiwashi', 1, card.ability.extra.odds) then
                local tag_pool = get_current_pool('Tag')
                local selected_tag = pseudorandom_element(tag_pool, 'neonmod_tag_get')
                local it = 1
                while selected_tag == 'UNAVAILABLE' do
                    it = it + 1
                    selected_tag = pseudorandom_element(tag_pool, 'neonmod_tag_get2' .. it)
                end
                G.E_MANAGER:add_event(Event({
                    func = (function()
                        add_tag({ key = selected_tag })
                        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                        return true
                    end)
                }))
                return nil, true
            end
        end
        if context.after and not context.blueprint then
            if ((G.GAME.chips + SMODS.calculate_round_score()) / G.GAME.blind.chips >= 0.25) and not ((G.GAME.chips + SMODS.calculate_round_score()) > G.GAME.blind.chips) then
                G.E_MANAGER:add_event(Event({
                    func = (function()
                        card:set_ability("j_neonmod_schoolform")
                        return true
                    end)
                }))
            end
        end
    end
}

SMODS.Joker {
    key = "schoolform",
    atlas = 'jonklers',
    rarity = 3,
    cost = 8,
    pos = { x = 0, y = 9 },
    pixel_size = { w = 49, h = 70 },
    display_size = { w = 49 * 1.2, h = 70 * 1.2 },
    pronouns = "they_them",
    blueprint_compat = true,
    demicoloncompat = true,
    no_collection = true,
    config = { extra = { odds = 4, } },
    attributes = { 'joker', 'edition', 'generation', 'chance', 'rank', 'ace' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_joker
        if not self.edition or (self.edition and not self.edition.negative) then
            info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
        end
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'neonmod_schoolform')
        return { vars = { numerator, denominator } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then --[[and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then--]]
            if context.other_card:get_id() == 14 and SMODS.pseudorandom_probability(card, 'neonmod_wishiwashi', 1, card.ability.extra.odds) then
                G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                return {
                    extra = {
                        message = localize('k_plus_joker'),
                        colour = G.C.BLUE,
                        func = function()
                            G.E_MANAGER:add_event(Event({
                                func = (function()
                                    --local random_edition = SMODS.poll_edition { key = "jokijoshi", guaranteed = true, } --no_negative = true }
                                    SMODS.add_card { set = "Joker", key = 'j_joker', edition = "e_negative" --[[random_edition]] }
                                    G.GAME.joker_buffer = 0
                                    return true
                                end)
                            }))
                        end
                    },
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            card:set_ability("j_neonmod_wishiwashi")
        end
    end,
    in_pool = function(self, args) return false end
}

SMODS.Joker { -- Ogerpon (Teal Mask)
    key = "ogerpon",
    rarity = 3,
    atlas = 'tealmask',
    pos = { x = 0, y = 3 },
    soul_pos = { x = 0, y = 0 },
    cost = 9,
    --discovered = false,
    blueprint_compat = true,
    demicoloncompat = true,
    attributes = { 'scaling', 'mult', 'videogame', 'tarot', 'economy', 'xmult', 'enhancements' },
    config = { extra = { mult = 0, mult_gain = 1, xmult = 1, xmult_gain = 0.25, dollars = 1, mask = "Teal", brights = 'zero_Brights' } },
    loc_vars = function(self, info_queue, card)
        local key
        if card.ability.extra.mask == "Teal" then
            key = self.key -- .. "_teal"
            return { key = key, vars = { card.ability.extra.mult, card.ability.extra.mult_gain } }
        end
        if card.ability.extra.mask == "Wellspring" then
            key = self.key .. "_wellspring"
            return { key = key, vars = { card.ability.extra.dollars } }
        end
        if card.ability.extra.mask == "Hearthflame" then
            key = self.key .. "_hearthflame"
            return { key = key, vars = { card.ability.extra.xmult_gain, card.ability.extra.xmult } }
        end
        if card.ability.extra.mask == "Cornerstone" then
            key = self.key .. "_cornerstone"
            info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
            return { key = key, vars = {} }
        end
        if card.ability.extra.mask == "Angelchoir" then
            key = self.key .. "_gabriel"
            local thingy = card.ability.extra
            return {
                key = key,
                vars = { localize(thingy.brights, 'suits_singular'), thingy.dollars, thingy.xmult * 0.5, thingy.mult * 0.5, colours = { G.C.SUITS[thingy.brights] } }
            }
        end
        if card.ability.extra.mask == "Switchblade" then
            key = self.key .. "_france"
            return { key = key, vars = {} }
        end
        if card.ability.extra.mask == "Ashfury" then
            key = self.key .. "_ceroba"
            return { key = key, vars = {} }
        end
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_gain } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then -- add masks
            if card.ability.extra.mask == "Teal" then
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 1 })
            end
            if card.ability.extra.mask == "Wellspring" then
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 1 })
            end
            if card.ability.extra.mask == "Hearthflame" then
                card.children.floating_sprite:set_sprite_pos({ x = 2, y = 1 })
            end
            if card.ability.extra.mask == "Cornerstone" then
                card.children.floating_sprite:set_sprite_pos({ x = 3, y = 1 })
            end
            if card.ability.extra.mask == "Void Oni" then
                card.children.floating_sprite:set_sprite_pos({ x = 4, y = 1 })
            end
            if card.ability.extra.mask == "Ashfury" then
                card.children.floating_sprite:set_sprite_pos({ x = 5, y = 1 })
            end
            if card.ability.extra.mask == "Angelchoir" then
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
            end
            if card.ability.extra.mask == "Switchblade" then
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
            end
        end
        if context.end_of_round then -- put away mask
            card.children.floating_sprite:set_sprite_pos({ x = 0, y = 0 })
        end
        if context.money_altered and card.ability.extra.mask == "Teal" and not context.blueprint then
            if context.amount < 0 then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = 'mult',
                    scalar_value = 'mult_gain',
                    message_colour = G.C.ATTENTION
                })
            end
        end
        if (context.individual and context.cardarea == "unscored") or context.forcetrigger then
            if card.ability.extra.mask == "Wellspring" then
                return {
                    dollars = card.ability.extra.dollars
                }
            end
        end
        if context.individual and context.cardarea == G.play and context.other_card:is_suit(card.ability.extra.brights)
            and card.ability.extra.mask == "Angelchoir" then
            local types = { 'dollars', 'xmult', 'mult', 'tarot' }
            local randomtype = pseudorandom_element(types, "neonmod_ogerpon_gabriel" .. G.GAME.round_resets.ante)
            if randomtype ~= 'tarot' then
                if randomtype == 'dollars' then
                    return {
                        dollars = card.ability.extra.dollars
                    }
                end
                if randomtype ~= 'dollars' then
                    return {
                        [randomtype] = card.ability.extra[randomtype] * 0.5
                    }
                end
            end
            if randomtype == 'tarot' and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                return {
                    extra = {
                        message = localize('k_plus_tarot'),
                        message_card = card,
                        func = function() -- This is for timing purposes, everything here runs after the message
                            G.E_MANAGER:add_event(Event({
                                func = (function()
                                    SMODS.add_card {
                                        set = 'Tarot',
                                        key_append = 'neonmod_ogerpon_fortnitebattlepass'
                                    }
                                    G.GAME.consumeable_buffer = 0
                                    return true
                                end)
                            }))
                        end
                    },
                }
            end
        end
        if context.joker_main or context.forcetrigger then
            if card.ability.extra.mask == "Teal" then
                if card.ability.extra.mult > 0 then
                    return {
                        mult = card.ability.extra.mult
                    }
                end
            end
            if card.ability.extra.mask == "Hearthflame" then
                if G.GAME.blind.triggered and not context.blueprint then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = 'xmult',
                        scalar_value = 'xmult_gain',
                        message_colour = G.C.ATTENTION
                    })
                end
                if card.ability.extra.xmult > 1 then
                    return {
                        xmult = card.ability.extra.xmult
                    }
                end
            end
        end
        if (context.debuffed_hand) and card.ability.extra.mask == "Hearthflame" and not context.blueprint then
            if G.GAME.blind.triggered then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = 'xmult',
                    scalar_value = 'xmult_gain',
                    message_colour = G.C.ATTENTION
                })
            end
        end
        if context.individual and context.cardarea == G.play and card.ability.extra.mask == "Cornerstone" and
            #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            if SMODS.has_enhancement(context.other_card, "m_stone") then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                return {
                    extra = {
                        message = localize('k_plus_tarot'),
                        message_card = card,
                        func = function() -- This is for timing purposes, everything here runs after the message
                            G.E_MANAGER:add_event(Event({
                                func = (function()
                                    SMODS.add_card {
                                        set = 'Tarot',
                                        key_append = 'neonmod_ogerpon_cornerstone'
                                    }
                                    G.GAME.consumeable_buffer = 0
                                    return true
                                end)
                            }))
                        end
                    },
                }
            end
        end
        if context.forcetrigger and card.ability.extra.mask == "Cornerstone" and
            #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            return {
                extra = {
                    message = localize('k_plus_tarot'),
                    message_card = card,
                    func = function() -- This is for timing purposes, everything here runs after the message
                        G.E_MANAGER:add_event(Event({
                            func = (function()
                                SMODS.add_card {
                                    set = 'Tarot',
                                    key_append = 'neonmod_ogerpon_cornerstone'
                                }
                                G.GAME.consumeable_buffer = 0
                                return true
                            end)
                        }))
                    end
                },
            }
        end

        if context.using_consumeable and not context.blueprint then
            --print(context.consumeable.config) -- context.consumeable.ability.name
            if context.consumeable.config.center_key == "c_star" then -- Teal
                card.ability.extra.mask = "Teal"
                card.children.center:set_sprite_pos({ x = 0, y = 3 })
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 1 })
            end
            if context.consumeable.config.center_key == "c_moon" then -- Wellspring
                card.ability.extra.mask = "Wellspring"
                card.children.center:set_sprite_pos({ x = 1, y = 3 })
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 1 })
            end
            if context.consumeable.config.center_key == "c_sun" then -- Hearthflame
                card.ability.extra.mask = "Hearthflame"
                card.children.center:set_sprite_pos({ x = 2, y = 3 })
                card.children.floating_sprite:set_sprite_pos({ x = 2, y = 1 })
            end
            if context.consumeable.config.center_key == "c_world" then -- Cornerstone
                card.ability.extra.mask = "Cornerstone"
                card.children.center:set_sprite_pos({ x = 3, y = 3 })
                card.children.floating_sprite:set_sprite_pos({ x = 3, y = 1 })
            end
            --[[if context.consumeable.config.center_key == "c_akyrs_umbral_break_up" then -- Void Oni Mask
                card.ability.extra.mask = "Void Oni"
                card.children.center:set_sprite_pos({ x = 4, y = 3 })
                card.children.floating_sprite:set_sprite_pos({ x = 4, y = 1 })
            end--]]
            if context.consumeable.config.center_key == "c_eroba_ketsukane" then -- Ceroba
                card.ability.extra.mask = "Ashfury"
                card.children.center:set_sprite_pos({ x = 5, y = 3 })
                card.children.floating_sprite:set_sprite_pos({ x = 5, y = 1 })
            end
            if context.consumeable.config.center_key == "c_zero_light" then -- Gabriel
                card.ability.extra.mask = "Angelchoir"
                card.children.center:set_sprite_pos({ x = 0, y = 4 })
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
            end
            if context.consumeable.config.center_key == "c_france" then -- Spy
                card.ability.extra.mask = "Switchblade"
                card.children.center:set_sprite_pos({ x = 1, y = 4 })
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
            end --]]
        end
    end,
}
--[[
SMODS.Joker { -- Ogerpon (Teal Mask)
    key = "ogerpon_teal",
    rarity = 3,
    atlas = 'jonklers2',
    pos = { x = 0, y = 4 },
    soul_pos = { x = 2, y = 3 },
    cost = 9,
    --discovered = false,
    blueprint_compat = false,
    demicoloncompat = false,
    attributes = { 'scaling', 'mult', 'videogame', 'tarot' },
    config = { extra = { mult = 0, mult_gain = 1, xmult = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_gain } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
        end
        if context.end_of_round then
            card.children.floating_sprite:set_sprite_pos({ x = 2, y = 3 })
        end
        if context.money_altered and not context.blueprint then
            if context.amount < 0 then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = 'mult',
                    scalar_value = 'mult_gain',
                    message_colour = G.C.ATTENTION
                })
            end
        end
        if context.joker_main or context.forcetrigger then
            if card.ability.extra.mult > 0 then
                return {
                    mult = card.ability.extra.mult
                }
            end
        end
        if context.using_consumeable and not context.blueprint then
            --if context.consumeable.ability.name == "The Star" then -- You are here
            --card:set_ability("j_neonmod_ogerpon_teal")
            --card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
            --end
            if context.consumeable.ability.name == "The Moon" then -- Wellspring
                card:set_ability("j_neonmod_ogerpon_wellspring")
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
            end
            if context.consumeable.ability.name == "The Sun" then -- Hearthflame
                card:set_ability("j_neonmod_ogerpon_hearthflame")
                card.children.floating_sprite:set_sprite_pos({ x = 2, y = 2 })
            end
            if context.consumeable.ability.name == "The World" then -- Cornerstone
                card:set_ability("j_neonmod_ogerpon_cornerstone")
                card.children.floating_sprite:set_sprite_pos({ x = 3, y = 2 })
            end
        end
    end,
}

SMODS.Joker { -- Ogerpon (Wellspring Mask)
    key = "ogerpon_wellspring",
    rarity = 3,
    atlas = 'jonklers2',
    pos = { x = 1, y = 4 },
    soul_pos = { x = 2, y = 3 },
    cost = 9,
    --discovered = false,
    blueprint_compat = true,
    demicoloncompat = true,
    attributes = { 'videogame', 'economy', 'tarot' },
    config = {
        extra = {
            dollars = 1,
            mult = 0,
            mult_gain = 8,
            xmult = 1
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
        end
        if context.end_of_round then
            card.children.floating_sprite:set_sprite_pos({ x = 2, y = 3 })
        end
        if (context.individual and context.cardarea == "unscored") or context.forcetrigger then
            return {
                dollars = card.ability.extra.dollars
            }
        end
        if context.using_consumeable and not context.blueprint then
            if context.consumeable.ability.name == "The Star" then -- Teal
                card:set_ability("j_neonmod_ogerpon_teal")
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
            end
            --if context.consumeable.ability.name == "The Moon" then -- You are here
            --card:set_ability("j_neonmod_ogerpon_wellspring")
            --card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
            --end
            if context.consumeable.ability.name == "The Sun" then -- Hearthflame
                card:set_ability("j_neonmod_ogerpon_hearthflame")
                card.children.floating_sprite:set_sprite_pos({ x = 2, y = 2 })
            end
            if context.consumeable.ability.name == "The World" then -- Cornerstone
                card:set_ability("j_neonmod_ogerpon_cornerstone")
                card.children.floating_sprite:set_sprite_pos({ x = 3, y = 2 })
            end
        end
    end,
}

SMODS.Joker { -- Ogerpon (Hearthflame Mask)
    key = "ogerpon_hearthflame",
    rarity = 3,
    atlas = 'jonklers2',
    pos = { x = 2, y = 4 },
    soul_pos = { x = 2, y = 3 },
    cost = 9,
    --discovered = false,
    blueprint_compat = false,
    demicoloncompat = false,
    attributes = { 'xmult', 'videogame', 'tarot' },
    config = { extra = { mult = 0, xmult = 1, xmult_gain = 0.25 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult_gain, card.ability.extra.xmult } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            card.children.floating_sprite:set_sprite_pos({ x = 2, y = 2 })
        end
        if context.end_of_round then
            card.children.floating_sprite:set_sprite_pos({ x = 2, y = 3 })
        end
        if (context.debuffed_hand or context.joker_main) and not context.blueprint then
            if G.GAME.blind.triggered then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = 'xmult',
                    scalar_value = 'xmult_gain',
                    message_colour = G.C.ATTENTION
                })
            end
        end
        if context.joker_main or context.forcetrigger then
            if card.ability.extra.mult > 1 then
                return {
                    xmult = card.ability.extra.xmult
                }
            end
        end
        if context.using_consumeable and not context.blueprint then
            if context.consumeable.ability.name == "The Star" then -- Teal
                card:set_ability("j_neonmod_ogerpon_teal")
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
            end
            if context.consumeable.ability.name == "The Moon" then -- Wellspring
                card:set_ability("j_neonmod_ogerpon_wellspring")
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
            end
            --if context.consumeable.ability.name == "The Sun" then -- You are here
            --card:set_ability("j_neonmod_ogerpon_hearthflame")
            --card.children.floating_sprite:set_sprite_pos({ x = 2, y = 2 })
            --end
            if context.consumeable.ability.name == "The World" then -- Cornerstone
                card:set_ability("j_neonmod_ogerpon_cornerstone")
                card.children.floating_sprite:set_sprite_pos({ x = 3, y = 2 })
            end
        end
    end,
}

SMODS.Joker { -- Ogerpon (Cornerstone Mask)
    key = "ogerpon_cornerstone",
    rarity = 3,
    atlas = 'jonklers2',
    pos = { x = 3, y = 4 },
    soul_pos = { x = 2, y = 3 },
    cost = 9,
    --discovered = false,
    blueprint_compat = true,
    demicoloncompat = true,
    attributes = { 'xmult', 'videogame', 'tarot', 'generation' },
    config = { extra = { mult = 0, mult_gain = 2, xmult = 1, } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = { card.ability.extra.xmult, } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            card.children.floating_sprite:set_sprite_pos({ x = 3, y = 2 })
        end
        if context.end_of_round then
            card.children.floating_sprite:set_sprite_pos({ x = 2, y = 3 })
        end
        if context.individual and context.cardarea == G.play and
            #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            if SMODS.has_enhancement(context.other_card, "m_stone") then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                return {
                    extra = {
                        message = localize('k_plus_tarot'),
                        message_card = card,
                        func = function() -- This is for timing purposes, everything here runs after the message
                            G.E_MANAGER:add_event(Event({
                                func = (function()
                                    SMODS.add_card {
                                        set = 'Tarot',
                                        key_append = 'neonmod_ogerpon_cornerstone'
                                    }
                                    G.GAME.consumeable_buffer = 0
                                    return true
                                end)
                            }))
                        end
                    },
                }
            end
        end
        if context.forcetrigger and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            return {
                extra = {
                    message = localize('k_plus_tarot'),
                    message_card = card,
                    func = function() -- This is for timing purposes, everything here runs after the message
                        G.E_MANAGER:add_event(Event({
                            func = (function()
                                SMODS.add_card {
                                    set = 'Tarot',
                                    key_append = 'neonmod_ogerpon_cornerstone'
                                }
                                G.GAME.consumeable_buffer = 0
                                return true
                            end)
                        }))
                    end
                },
            }
        end
        if context.using_consumeable and not context.blueprint then
            --print(context.consumeable.ability)
            if context.consumeable.ability.name == "The Star" then -- Teal
                card:set_ability("j_neonmod_ogerpon_teal")
                card.children.floating_sprite:set_sprite_pos({ x = 0, y = 2 })
            end
            if context.consumeable.ability.name == "The Moon" then -- Wellspring
                card:set_ability("j_neonmod_ogerpon_wellspring")
                card.children.floating_sprite:set_sprite_pos({ x = 1, y = 2 })
            end
            if context.consumeable.ability.name == "The Sun" then -- Hearthflame
                card:set_ability("j_neonmod_ogerpon_hearthflame")
                card.children.floating_sprite:set_sprite_pos({ x = 2, y = 2 })
            end
            --if context.consumeable.ability.name == "The World" then -- You are here
            --card:set_ability("j_neonmod_ogerpon_cornerstone")
            --card.children.floating_sprite:set_sprite_pos({ x = 3, y = 2 })
            --end
        end
    end,
} --]]
