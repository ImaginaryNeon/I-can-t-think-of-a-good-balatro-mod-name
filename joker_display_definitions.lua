local jd_def = JokerDisplay.Definitions -- You can assign it to a variable to use as shorthand

jd_def["j_neonmod_testobjectpleaseignore"] = {
    text = {
        { text = "+",                       colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS, },
    },
    reminder_text = {
        { text = "" },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT, scale = 0.4 }
    },
}
jd_def["j_neonmod_portalradio"] = {
    reminder_text = {
        { text = "(8,5,2)" },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        return JokerDisplay.in_scoring(playing_card, scoring_hand) and
            (playing_card:get_id() == 8 or playing_card:get_id() == 5 or
                playing_card:get_id() == 2) and
            joker_card.ability.extra.repetitions * JokerDisplay.calculate_joker_triggers(joker_card) or 0 -- this line?
    end
}
jd_def["j_neonmod_unboundradio"] = {
    reminder_text = {
        { text = "(8,5,2)" },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        return JokerDisplay.in_scoring(playing_card, scoring_hand) and
            (playing_card:get_id() == 8 or playing_card:get_id() == 5 or
                playing_card:get_id() == 2) and
            joker_card.ability.extra.repetitions * JokerDisplay.calculate_joker_triggers(joker_card) or 0 -- this line?
    end
}
jd_def["j_neonmod_loremipsum"] = { -- Lorem Ipsum
    text = {
        { text = "+",                       colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "+",                       colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT },
    },
}
jd_def["j_neonmod_stupendium"] = { -- Stupendi-Joker
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
}

jd_def["j_neonmod_kingambit"] = { -- Leader's Crest
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_redbaron"] = { -- Red Baron Pizza
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "-$",                             colour = G.C.GOLD },
        { ref_table = "card.joker_display_values", ref_value = "dollars", colour = G.C.GOLD },
        { text = " (Ante)", },
    },
    calc_function = function(card)
        card.joker_display_values.dollars = math.floor(math.min(G.GAME.dollars / (2 * card.ability.extra.fee), 50)) *
            card.ability.extra.fee
        card.joker_display_values.localized_text = "(" .. localize("k_round") .. ")"
    end
}

jd_def["j_neonmod_dark_fountain"] = { -- Dark Fountain
    text = {
        { ref_table = "card.ability.extra", ref_value = "total_mods", retrigger_type = "mult", colour = G.C.FILTER, scale = 0.4 },
        { text = "Jokers",                  scale = 0.4 },
    },
    extra = {
        {
            { text = "X",                       scale = 0.35,       colour = G.C.RED },
            { ref_table = "card.ability.extra", ref_value = "test", retrigger_type = "exp", colour = G.C.RED, scale = 0.35 },
            { text = " Boss Blind size",        scale = 0.35 },
        },
    },
}

jd_def["j_neonmod_hybrid"] = { -- H Y B R I D
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_tcfna"] = { -- The Campaign for North Africa: The Desert War, 1940-43
    text = {
        {
            border_nodes = {
                { text = "^" },
                { ref_table = "card.ability.extra", ref_value = "emult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "(",                              colour = G.C.UI.TEXT_INACTIVE },
        { ref_table = "card.joker_display_values", ref_value = "enhanced_count" },
        { text = "/", },
        { ref_table = "card.joker_display_values", ref_value = "min_count" },
        { text = ")",                              colour = G.C.UI.TEXT_INACTIVE },
    },
    calc_function = function(card)
        card.joker_display_values.enhanced_count = 0
        card.joker_display_values.min_count = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if next(SMODS.get_enhancements(playing_card)) and playing_card:get_seal() and playing_card.edition then
                    card.joker_display_values.enhanced_count = card.joker_display_values.enhanced_count + 1
                end
                card.joker_display_values.min_count = card.joker_display_values.min_count + 0.5
            end
        end
        card.joker_display_values.active = card.joker_display_values.enhanced_count and
            card.joker_display_values.enhanced_count >= card.joker_display_values.min_count
    end,
    style_function = function(card, text, reminder_text, extra)
        if reminder_text and reminder_text.children then
            local colour = card.joker_display_values.active and G.C.GREEN or G.C.UI.TEXT_INACTIVE
            if reminder_text.children[2] then
                reminder_text.children[2].config.colour = colour
            end
            if reminder_text.children[3] then
                reminder_text.children[3].config.colour = colour
            end
            if reminder_text.children[4] then
                reminder_text.children[4].config.colour = colour
            end
        end
    end
}

jd_def["j_neonmod_joyconl"] = { -- JoyCon (L)
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
}

jd_def["j_neonmod_joyconr"] = { -- JoyCon (R)
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'neonmod_joyconr') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

local to_number = to_number or function(x) return x end

jd_def["j_neonmod_marksmancoin"] = { -- Marksman Coin
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        local first_card = scoring_hand and JokerDisplay.calculate_leftmost_card(scoring_hand)
        return first_card and playing_card == first_card and
            ((joker_card.ability.extra.repetitions *
                    math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / joker_card.ability.extra.dollars)) *
                JokerDisplay.calculate_joker_triggers(joker_card)) or 0
    end,
    text = {
        { ref_table = "card.joker_display_values", ref_value = "retriggercount", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.FILTER },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    --[[reminder_text = {
        { text = "(First card)", },
    },--]]
    calc_function = function(card)
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'neonmod_marksmancoin') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
        card.joker_display_values.retriggercount = to_number(card.ability.extra.repetitions *
            math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars))
    end
}

jd_def["j_neonmod_marksman"] = { -- Marksman Gun
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        if Cryptid then
            local final_card = scoring_hand and JokerDisplay.calculate_rightmost_card(scoring_hand)
            return final_card and playing_card == final_card and
                ((joker_card.ability.extra.repetitions *
                        math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / joker_card.ability.extra.dollars)) *
                    JokerDisplay.calculate_joker_triggers(joker_card)) or 0
        else
            local first_card = scoring_hand and JokerDisplay.calculate_leftmost_card(scoring_hand)
            return first_card and playing_card == first_card and
                ((joker_card.ability.extra.repetitions *
                        math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / joker_card.ability.extra.dollars)) *
                    JokerDisplay.calculate_joker_triggers(joker_card)) or 0
        end
    end,
    text = {
        { ref_table = "card.joker_display_values", ref_value = "retriggercount", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.FILTER },
    reminder_text = {
        { text = "-$",                             colour = G.C.GOLD },
        { ref_table = "card.joker_display_values", ref_value = "cost", colour = G.C.GOLD, retrigger_type = "mult" },
    },
    calc_function = function(card)
        card.joker_display_values.retriggercount = to_number(card.ability.extra.repetitions *
            math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars))
        card.joker_display_values.cost = to_number(card.ability.extra.fee * (card.ability.extra.repetitions *
            math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars)))
    end
}

jd_def["j_neonmod_cheatcode"] = { -- Cheat Code
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "suits", scale = 0.25, colour = G.C.WHITE }
    },
    calc_function = function(card)
        card.joker_display_values.suits = G.GAME.current_round.neonmod_cheatcode_cards and
            table.concat(G.GAME.current_round.neonmod_cheatcode_cards, ', ', 1, 4) or
            "Lamp, Oil, Rope, Bombs"
    end
}

jd_def["j_neonmod_passport"] = { -- Passport
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
}

jd_def["j_neonmod_Wiimote"] = { -- Wiimote
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        card.joker_display_values.chips = card.ability.extra.mult * card.ability.extra.max_speed
        if not (card.joker_display_values.chips > 0) then
            card.joker_display_values.chips = 0
        end
    end
}

jd_def["j_neonmod_licensetomaim"] = { -- License to Maim
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN },
    calc_function = function(card)
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'neonmod_licensetomaim') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

jd_def["j_neonmod_mike"] = { -- why
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
    calc_function = function(card)
        card.joker_display_values.mult = card.ability.extra.mult * (G.GAME.neonmod_devicecount or 0)
    end
}

jd_def["j_neonmod_dangeresque"] = { -- Dangeresque, Too?
    text = {
        { text = "$" },
        { ref_table = "card.ability.extra", ref_value = "dollars", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MONEY },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN },
    calc_function = function(card)
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'neonmod_dangeresque') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

jd_def["j_neonmod_ironcurtain"] = { -- Iron Curtain
    text = {
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
        { text = "x",                              scale = 0.35 },
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult" }
            }
        }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { text = ")" },
    },
    extra = {
        {
            { text = "(Ammo: " },
            { ref_table = "card.ability.extra", ref_value = "ammo", colour = G.C.FILTER },
            { text = ")" },
        }
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local count = 0
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:is_face() then
                    count = count +
                        JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.count = math.min(card.ability.extra.ammo, count)
        card.joker_display_values.localized_text = localize("k_face_cards")
    end
}

jd_def["j_neonmod_timepiece"] = { -- Enthusiast's Timepiece
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_redtape"] = { -- Red-Tape
    text = {
        { text = "+",                       colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS, },
    },
    reminder_text = {
        { text = "+",                       colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT, scale = 0.4 }
    },
}

jd_def["j_neonmod_redtapeunbound"] = { -- Red-Tape (Unbound)
    text = {
        { text = "+",                       colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS, },
    },
    reminder_text = {
        { text = "+",                       colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT, scale = 0.4 }
    },
}

jd_def["j_neonmod_fraudsecond"] = { -- Through the Mirror
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "active_text" },
        { text = ")" },
    },
    calc_function = function(card)
        card.joker_display_values.is_active = G.GAME.current_round.hands_played == 0
        card.joker_display_values.active_text = localize("jdis_" ..
            (card.joker_display_values.is_active and "active" or "inactive"))
    end,
    style_function = function(card, text, reminder_text, extra)
        if reminder_text and reminder_text.children and reminder_text.children[2] then
            reminder_text.children[2].config.colour = card.joker_display_values.is_active and G.C.GREEN or
                G.C.UI.TEXT_INACTIVE
        end
    end
}

jd_def["j_neonmod_fraudthird"] = { -- Disintegration Loop
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
    },
    text_config = { colour = G.C.SECONDARY_SET.Planet },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() and (scoring_card:get_id() == 8 or scoring_card:get_id() == 3) then
                    count = count +
                        JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.count = count
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'fraudthird') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

jd_def["j_neonmod_fraudclimax"] = { -- Final Flight
    text = {
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
        { text = "x",                              scale = 0.35 },
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult" }
            }
        }
    },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "localized_text" },
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local count = 0
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() and scoring_card:get_id() == 8 or scoring_card:get_id() == 4 then
                    count = count +
                        JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.count = count
        card.joker_display_values.localized_text = "(8,4)"
    end
}
jd_def["j_neonmod_fraudclimax_alt"] = { -- Final Flight
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xmult" }
            }
        }
    },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "localized_text" },
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local count = 0
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() and scoring_card:get_id() == 8 or scoring_card:get_id() == 4 then
                    count = count +
                        JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.count = count
        card.joker_display_values.xmult = card.ability.extra.xmult
        card.joker_display_values.localized_text = "(8,4)"
    end
}

jd_def["j_neonmod_violencesecret"] = { -- Hell Bath No Fury
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
    },
    text_config = { colour = G.C.SECONDARY_SET.Spectral },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "localized_text" },
    },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() and (scoring_card:get_id() == 7) and next(SMODS.get_enhancements(scoring_card)) then
                    count = count + 1
                end
            end
        end
        card.joker_display_values.count = count
        card.joker_display_values.localized_text = "(Enhanced 7s)"
    end
}

jd_def["j_neonmod_legendary_mii"] = { -- Aw man
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "x_mult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "suit", colour = G.C.FILTER },
        { text = ")" },
    },
    calc_function = function(card)
        local countreal = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local suit, count = (card.ability.extra.suit or 'Spades'), 0
        if text ~= 'Unknown' then
            local suits = {}
            for k, v in pairs(G.playing_cards) do
                for kk, vv in pairs(SMODS.Suits) do
                    if v:is_suit(vv.key) then
                        suits[vv.key] = (suits[vv.key] or 0) + 1
                    end
                end
            end
            for k, v in pairs(suits) do
                if v >= count and not (v == 0) then
                    suit, count = k, v
                end
            end
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:is_suit(suit) then
                    countreal = countreal +
                        JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.x_mult = card.ability.extra.xmult ^ countreal
        card.joker_display_values.suit = suit
    end,
    style_function = function(card, text, reminder_text, extra)
        if reminder_text and reminder_text.children[2] then
            reminder_text.children[2].config.colour = lighten(
                (G.C.SUITS[card.joker_display_values.suit] or card.ability.extra.color), 0.35)
        end
    end
}

jd_def["j_neonmod_jester_mii"] = { -- Hugh Morris
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
    },
    text_config = { colour = G.C.FILTER },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local count = 0
        for _, lovers in ipairs(SMODS.find_card("c_lovers")) do
            count = count + 1
        end
        card.joker_display_values.count = count
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'neonmod_jester_mii') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

jd_def["j_neonmod_secret"] = { -- We Are Number One!
    text = {
        {
            border_nodes = {
                { text = "^" },
                { ref_table = "card.ability.extra", ref_value = "emult", retrigger_type = "exp" }
            }
        },
        border_colour = G.C.DARK_EDITION
    }
}

jd_def["j_neonmod_scope"] = { -- Scope Lens
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult" }
            }
        }
    },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local numerator, denominator = (G.GAME.probabilities.normal or 1), math.max(G.GAME.current_round.hands_left, 1)
        if SMODS then numerator, denominator = SMODS.get_probability_vars(card, 1, denominator, 'neonmod_scopelens') end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

jd_def["j_neonmod_akari"] = { -- Akari
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        local playing_hand = next(G.play.cards)
        local light_suits, all_cards = 0, 0
        local is_all_light_suits = false
        for _, playing_card in ipairs(G.hand.cards) do
            if playing_hand or not playing_card.highlighted then
                all_cards = all_cards + 1
                if playing_card.facing and not (playing_card.facing == 'back') and (playing_card:is_suit('Hearts', nil, true) or playing_card:is_suit('Diamonds', nil, true)) then
                    light_suits = light_suits + 1
                end
            end
        end
        is_all_light_suits = light_suits == all_cards
        card.joker_display_values.chips = is_all_light_suits and card.ability.extra.chips or 0
    end
}

jd_def["j_neonmod_cancerous"] = { -- Cancerous Rodent
    text = {
        { text = "+",                       scale = 0.35,            colour = G.C.RED },
        { ref_table = "card.ability.extra", ref_value = "blindmult", retrigger_type = "mult", colour = G.C.RED, scale = 0.35 },
        { text = " Boss Blind size",        scale = 0.35 },
    },
}

jd_def["j_neonmod_verycancerous"] = { -- Very Cancerous Rodent
    text = {
        { text = "X",                       scale = 0.35,            colour = G.C.RED },
        { ref_table = "card.ability.extra", ref_value = "blindmult", retrigger_type = "exp", colour = G.C.RED, scale = 0.35 },
        { text = " Boss Blind size",        scale = 0.35 },
    },
}

jd_def["j_neonmod_still_alive"] = { -- Still Alive
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_want_you_gone"] = { -- Want You Gone
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_you_wouldnt_know"] = { -- You Wouldn't Know
    text = {
        { text = "+$" },
        { ref_table = "card.joker_display_values", ref_value = "dollars", retrigger_type = "mult" },
    },
    text_config = { colour = G.C.GOLD },
    reminder_text = {
        { text = "(Debuffed)" }
    },
    calc_function = function(card)
        local dollars = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= 'Unknown' then
            for i = 1, #JokerDisplay.current_hand do
                if JokerDisplay.current_hand[i].debuff then
                    dollars = dollars +
                        card.ability.extra.dollars
                end
            end
        end
        card.joker_display_values.dollars = dollars
    end,
}

jd_def["j_neonmod_marksmanunbound"] = { -- Unbound Marksman
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        return JokerDisplay.in_scoring(playing_card, scoring_hand) and JokerDisplay.calculate_joker_triggers(joker_card)
    end,
    text = {
        { ref_table = "card.joker_display_values", ref_value = "retriggercount", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.FILTER },
    calc_function = function(card)
        card.joker_display_values.retriggercount = to_number(card.ability.extra.repetitions *
            math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars))
    end
}

jd_def["j_neonmod_teambuilder"] = { -- Teambuilder
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        card.joker_display_values.chips = (card.ability.immutable.elo - 1000) or
            card.ability.immutable.fallbackchipsm
    end
}

jd_def["j_neonmod_amiibo"] = { -- Steve Amiibo
    text = {
        { text = "+" },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
}

jd_def["j_neonmod_randomjoker1"] = { -- Chaotic Joker
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.MULT },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { text = ")" },
    },
    calc_function = function(card)
        local mult = 0
        local _, poker_hands, _ = JokerDisplay.evaluate_hand()
        if poker_hands[card.ability.extra.type] and next(poker_hands[card.ability.extra.type]) then
            mult = card.ability.extra.mult
        end
        card.joker_display_values.mult = mult
        card.joker_display_values.localized_text = localize(card.ability.extra.type, 'poker_hands')
    end
}

jd_def["j_neonmod_randomjoker2"] = { -- Unrelated Joker
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { text = ")" },
    },
    calc_function = function(card)
        local chips = 0
        local _, poker_hands, _ = JokerDisplay.evaluate_hand()
        if poker_hands[card.ability.extra.type] and next(poker_hands[card.ability.extra.type]) then
            chips = card.ability.extra.chips
        end
        card.joker_display_values.chips = chips
        card.joker_display_values.localized_text = localize(card.ability.extra.type, 'poker_hands')
    end
}

jd_def["j_neonmod_wishiwashi"] = { -- Joki-Joshi (Base Form)
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
    },
    text_config = { colour = G.C.FILTER },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() and scoring_card:get_id() == 14 then
                    count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.count = count
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then
            numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds,
                'neonmod_wishiwashi')
        end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}

jd_def["j_neonmod_schoolform"] = { -- Joki-Joshi (Circus Form)
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "count", retrigger_type = "mult" },
    },
    text_config = { colour = G.C.FILTER },
    extra = {
        {
            { text = "(" },
            { ref_table = "card.joker_display_values", ref_value = "odds" },
            { text = ")" },
        }
    },
    extra_config = { colour = G.C.GREEN, scale = 0.3 },
    calc_function = function(card)
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                if scoring_card:get_id() and scoring_card:get_id() == 14 then
                    count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
                end
            end
        end
        card.joker_display_values.count = count
        local numerator, denominator = (G.GAME.probabilities.normal or 1), card.ability.extra.odds
        if SMODS then
            numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds,
                'neonmod_wishiwashi')
        end
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { numerator, denominator } }
    end
}


jd_def["j_neonmod_emesis"] = { -- It's longer than you think.
    extra = {
        {
            --{ text = "(",                       colour = G.C.TEXT_INACTIVE },
            { ref_table = "card.ability.extra", ref_value = "storedchips", colour = G.C.CHIPS },
            --{ text = ")",                       colour = G.C.TEXT_INACTIVE },
        }
    },
    --extra_config = { colour = G.C.CHIPS, scale = 0.3 },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "active_text" },
        { text = ")" },
    },
    calc_function = function(card)
        -- Talisman compatibility
        local is_active = false
        local blind_gap = to_big(((G.GAME.blind or {}).chips - (G.GAME.chips or 0) or 0))
        is_active = blind_gap and blind_gap ~= to_big(0) and blind_gap <= to_big(card.ability.extra.storedchips) or false
        card.joker_display_values.is_active = is_active
        card.joker_display_values.active_text = is_active and localize("jdis_active") or localize("jdis_inactive")
    end,
    style_function = function(card, text, reminder_text, extra)
        if reminder_text and reminder_text.children and reminder_text.children[2] then
            reminder_text.children[2].config.colour = card.joker_display_values.is_active and G.C.GREEN or
                G.C.UI.TEXT_INACTIVE
        end
    end
}

jd_def["j_neonmod_unboundjolly"] = { -- M!
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "x_mult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { text = ")" },
    },
    calc_function = function(card)
        --local x_mult = 1
        local text, _, _ = JokerDisplay.evaluate_hand()
        local is_pair = text == card.ability.extra.type
        --[[local _, poker_hands, _ = JokerDisplay.evaluate_hand()
        if poker_hands[card.ability.type] and next(poker_hands[card.ability.extra.type]) then
            x_mult = card.ability.extra.xmult
        end--]]
        card.joker_display_values.x_mult = is_pair and card.ability.extra.xmult or 1
        card.joker_display_values.localized_text = localize(card.ability.extra.type, 'poker_hands')
    end
}

jd_def["j_neonmod_photochad"] = { -- Hanging Graph
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "x_mult", retrigger_type = "exp" }
            }
        }
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local count = 0
        if text ~= 'Unknown' then
            for _, scoring_card in pairs(scoring_hand) do
                count = count + JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand) - 1
            end
        end
        card.joker_display_values.x_mult = card.ability.extra.xmult ^ count
    end
}

jd_def["j_neonmod_gene"] = { -- Gene
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_jokerunbound"] = { -- Unbound Joker
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    }
}

jd_def["j_neonmod_ogerpon"] = { -- Ogerpon
    text = {
        {
            border_nodes = {
                { ref_table = "card.joker_display_values", ref_value = "sign", },
                { ref_table = "card.joker_display_values", ref_value = "number", }, -- retrigger_type = "mult" },
                --{ ref_table = "card.ability.joker_display_values", ref_value = "xmult",  retrigger_type = "exp" },
            },
            --border_colour = G.C.CHIPS
        }
    },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "leftparen" },
        { ref_table = "card.joker_display_values", ref_value = "localized_text", colour = G.C.ORANGE },
        { ref_table = "card.joker_display_values", ref_value = "rightparen" },
    },
    calc_function = function(card)
        card.joker_display_values.active = false
        card.joker_display_values.sign = "+"
        card.joker_display_values.number = 0
        card.joker_display_values.leftparen = ""
        card.joker_display_values.localized_text = ""
        card.joker_display_values.rightparen = ""
        local count = 0
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        if card.ability.extra.mask == "Hearthflame" then
            card.joker_display_values.sign = "X"
            --card.joker_display_values.xmult = ((card.ability.extra.xmult or 1) ^ JokerDisplay.calculate_joker_triggers(card)) or 1
            card.joker_display_values.number = ((card.ability.extra.xmult or 1) ^ JokerDisplay.calculate_joker_triggers(card))
                or 1
            card.joker_display_values.active = true
        end
        if card.ability.extra.mask == "Teal" then
            card.joker_display_values.number = ((card.ability.extra.mult or 0) * JokerDisplay.calculate_joker_triggers(card))
                or 0
            card.joker_display_values.xmult = card.ability.extra.xmult
        end
        if card.ability.extra.mask == "Wellspring" then
            card.joker_display_values.sign = "+$"
            if text ~= "Unknown" then
                for _, pcard in ipairs(JokerDisplay.current_hand) do
                    if not SMODS.in_scoring(pcard, scoring_hand) then
                        count = count +
                            (JokerDisplay.calculate_card_triggers(pcard, nil, true) * JokerDisplay.calculate_joker_triggers(card))
                    end
                end
            end
            card.joker_display_values.number = (card.ability.extra.dollars * count) or 0
        end
        if card.ability.extra.mask == "Cornerstone" then
            if text ~= 'Unknown' then
                for _, scoring_card in pairs(scoring_hand) do
                    if SMODS.has_enhancement(scoring_card, "m_stone") then
                        count = count +
                            (JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand) * JokerDisplay.calculate_joker_triggers(card))
                    end
                end
            end
            card.joker_display_values.number = count
            card.joker_display_values.leftparen = "("
            card.joker_display_values.localized_text = localize { type = 'name_text', set = "Enhanced", key = "m_stone" } --localize('', 'Enhanced')
            card.joker_display_values.rightparen = ")"
        end
        if card.ability.extra.mask == "Angelchoir" then
            if text ~= 'Unknown' then
                for _, scoring_card in pairs(scoring_hand) do
                    if scoring_card:is_suit(card.ability.extra.brights) then
                        count = count +
                            (JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand) * JokerDisplay.calculate_joker_triggers(card))
                    end
                end
            end
            card.joker_display_values.sign = ""
            card.joker_display_values.number = count
            card.joker_display_values.leftparen = "("
            card.joker_display_values.localized_text = localize(card.ability.extra.brights, 'suits_plural')
            card.joker_display_values.rightparen = ")"
        end
    end,
    style_function = function(card, text, reminder_text, extra)
        if text and text.children[1] then
            -- Make sure to check if the children exists or it will crash
            if card.ability.extra.mask == "Hearthflame" then
                text.children[1].config.colour = G.C.MULT
                if text.children[1].children[1] and text.children[1].children[2] then --and card.joker_display_values.active
                    text.children[1].children[1].config.colour = G.C.WHITE
                    text.children[1].children[2].config.colour = G.C.WHITE
                    --text.children[1].children[3].config.colour = G.C.WHITE
                end
            else
                text.children[1].config.colour = G.ARGS.LOC_COLOURS.neonmod_clear --G.C.CHIPS
                if text.children[1].children[1] and text.children[1].children[2] then
                    if card.ability.extra.mask == "Teal" then
                        text.children[1].children[1].config.colour = G.C.MULT
                        text.children[1].children[2].config.colour = G.C.MULT
                    end
                    if card.ability.extra.mask == "Wellspring" then
                        text.children[1].children[1].config.colour = G.C.MONEY
                        text.children[1].children[2].config.colour = G.C.MONEY
                    end
                    if card.ability.extra.mask == "Cornerstone" then
                        text.children[1].children[1].config.colour = G.C.SECONDARY_SET.Tarot
                        text.children[1].children[2].config.colour = G.C.SECONDARY_SET.Tarot
                    end
                    if card.ability.extra.mask == "Angelchoir" then
                        text.children[1].children[1].config.colour = G.C.FILTER
                        text.children[1].children[2].config.colour = G.C.FILTER
                    end
                end
            end
        end
        local suit_node = reminder_text and reminder_text.children and reminder_text.children[2]
        if suit_node then
            if card.ability.extra.mask == "Cornerstone" then
                suit_node.config.colour = G.C.SECONDARY_SET.Tarot
            end
            if card.ability.extra.mask == "Angelchoir" then
                suit_node.config.colour = lighten(G.C.SUITS[card.ability.extra.brights], 0.35)
            end
        end

        return false
    end,
}
--[[
jd_def["j_neonmod_ogerpon_hearthflame"] = { -- Ogerpon
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    style_function = function(card, text, reminder_text, extra)
        if text and text.children[1] then
            -- Make sure to check if the children exists or it will crash
            text.children[1].config.colour = card.joker_display_values.active and G.C.SECONDARY_SET.Spectral or
                G.C.UI.TEXT_INACTIVE
        end
        return false
    end
}--]]
