return {
    descriptions = {
        Joker = {
            j_jolly = {
                name = "Jolly Joker",
                text = {
                    "Play my {C:attention}#2#s",
                },
            },
            j_flower_pot = {
                name = "Flower Man",
                text = {
                    "{X:mult,C:white} X#1# {} giving, the Flower Man",
                    -- [X3] giving, the Flower Pot
                    "Will trigger with {C:diamonds}al{C:clubs}l s{C:hearts}ui{C:spades}ts{} played in hand",
                    -- Will trigger with all suits played in hand
                    "Awaiting {C:tarot}Lovers{} now, without a plan",
                    "Like the every Ante",
                    "Decks unfixed for the Flower Man",
                    "Could I play something to make him land,",
                    "Despite my scaling needing lots of glass?",
                    --"Ain't it nice?",
                    --"{X:mult,C:white} X#1# {} Mult ever for",
                    --"flowers",
                    -- So he lived, the
                    -- Flower Man, Flower Man,
                    -- With a heart, in his hand.
                    -- So he stands,
                    -- To watch you use The World
                    -- From a can
                    -- Way up high, in the sky,
                    -- With The Sun, in his eyes
                },
                unlock = {
                    "My RECRUITs!",
                    "Lend me your {E:1,C:attention}power!{}",
                },
            },
            j_neonmod_testobjectpleaseignore = {
                name = 'Chair',
                text = {
                    '{C:chips}+#1#{} Chips, {C:mult}#2#{} Mult',
                    '{s=0.5}{C:inactive}A chair ({C:attention}/t͡ʃɛɚ/ 🔊 ⓘ{C:inactive}) is a type of {C:attention}seat{C:inactive}, typically designed for one person and consisting of one{}',
                    '{s=0.5}{C:inactive}or more legs, a flat or slightly angled seat and a back-rest. It may be made of {C:attention}wood{C:inactive}, {C:attention}metal{C:inactive}, or{}',
                    '{s=0.5}{C:inactive}synthetic materials, and may be padded or {C:attention}upholstered{C:inactive} in various colors and fabrics.{}'
                }
            },
            j_neonmod_portalradio = {
                name = 'Portal Radio',
                text = {
                    'Retriggers each played {C:attention}8{}, {C:attention}5{}, and {C:attention}2{} {C:attention}#1#{} additional time',
                    '{s=0.8}{C:inactive,E:1}You\'re listening to the missive of an adequate wordsmith.{}'
                }
            },
            j_neonmod_unboundradio = {
                name = '{C:neonmod_unbound}Unbound{} Portal Radio',
                text = {
                    'Retriggers each played {C:attention}8{}, {C:attention}5{}, and {C:attention}2{} {C:neonmod_unbound}#1#{} additional times',
                    '{s=0.8}{C:inactive,E:1}You\'re listening to the missive of an adequate wordsmith.{}'
                }
            },
            j_neonmod_unboundjolly = {
                name = '{C:neonmod_unbound}Unbound{} Jolly Joker',
                text = {
                    "{X:red,C:white}X#1#{} Mult if played",
                    "hand is a {C:attention}#2#",
                }
            },
            j_neonmod_Wiimote = {
                name = 'Wii Remote',
                text = {
                    'Gives {C:chips}Chips{} relative to the',
                    '{C:attention}highest speed{} of your mouse',
                    'over the last {C:attention}5 seconds{}',
                    '{C:inactive}Current Speed: {C:attention}#2#{C:inactive}',
                    '{C:inactive}({C:chips}+#1#{C:inactive} Chips)'
                }
            },
            j_neonmod_stupendium = {
                name = 'Stupendi-Joker',
                text = {
                    "Gains {C:chips}+#2#{} Chip when",
                    "a playing card is {C:attention}scored{}",
                    '{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)',
                    '{s=0.8}{C:inactive,E:1}You must be pretty dumb for thinking some is enough,{}',
                    '{s=0.8}{C:inactive,E:1}When you can add another one and make the number go up{}'
                }
            },
            j_neonmod_joyconl = {
                name = 'JoyCon (L)',
                text = {
                    'This Joker gains {C:chips}+#2#{} Chips when',
                    'the Joker to the {C:attention}right{} triggers',
                    '{C:inactive}(Currently{} {C:chips}+#1#{}{C:inactive} Chips){}'
                }
            },
            j_neonmod_joyconr = {
                name = 'JoyCon (R)',
                text = {
                    'This Joker gains {C:mult}+#2#{} Mult when',
                    'the Joker to the {C:attention}left{} triggers',
                    '{C:green}#3# in #4#{} chance to break',
                    'at end of round',
                    '{C:inactive}(Currently{} {C:mult}+#1#{}{C:inactive} Mult){}'
                }
            },
            j_neonmod_tcfna = {
                name = 'The Campaign for North Africa: The Desert War 1940-43',
                text = {
                    "Gains {X:dark_edition,C:white} ^#2# {} Mult per card with an {C:enhanced}Enhancement{}, {C:edition}Edition{},",
                    "and {C:spectral}Seal{} in your full deck if at least {C:attention}half{} of the cards in your",
                    "full deck have an {C:enhanced}Enhancement{}, {C:edition}Edition{}, and {C:spectral}Seal{}",
                    "{C:inactive}(Currently {C:attention}#3#{C:inactive} out of {C:attention}#4#{C:inactive})",
                    "{C:inactive}(Currently {X:dark_edition,C:white} ^#1# {}{C:inactive} Mult)",
                },
            },
            j_neonmod_marksman = {
                name = 'Marksman Revolver',
                text = {
                    'Retrigger the {C:attention}#5#{} scoring card',
                    '{C:attention}#1#{} time for each {C:money}$#2#{} you have,',
                    'Lose {C:money}$#4#{} per retrigger',
                    '{C:inactive}(Currently {C:attention}#3#{}{C:inactive} retriggers)'
                }
            },
            j_neonmod_marksmanunbound = {
                name = '{C:neonmod_unbound}Unbound{} Marksman Revolver',
                text = {
                    'Retrigger {C:neonmod_unbound}each{} scoring card',
                    '{C:attention}#1#{} time per {C:money}$#2#{} you have',
                    '{C:inactive}(Currently {C:attention}#3#{}{C:inactive} retriggers)'
                }
            },
            j_neonmod_marksmancoin = {
                name = 'Marksman Coin',
                text = {
                    'Retrigger the {C:attention}first{} scoring card',
                    '{C:attention}#1#{} time for every {C:money}$#2#{} you have',
                    '{C:green}#4# in #5#{} chance to break at end of round',
                    '{C:inactive}(Currently {C:attention}#3#{}{C:inactive} retriggers)'
                }
            },
            j_neonmod_hybrid = {
                name = '{C:attention}H{C:gold}Y{C:green}B{C:planet}R{C:common}I{C:spectral}D{}',
                text = {
                    "Gains {X:mult,C:white} X#1# {} Mult at end of Ante for each other Joker",
                    "that {C:attention}did not trigger{} during the Ante",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
                    "{s:0.7,C:inactive}{s:0.7,u:inactive,C:blue}DISCLAIMER{}{s:0.7,C:inactive}: {s:0.7,u:inactive,C:blue}WARNING{}{s:0.7,C:inactive}: RULE #3# 196 is{s:0.7,u:inactive,C:blue}X-rated{}{s:0.7,C:inactive} in that to",
                    "{s:0.7,C:inactive}calculate L, use X = {s:0.7,u:inactive,C:blue}[(C2/10)^2]{}{s:0.7,C:inactive}, which is for",
                    "{s:0.7,C:inactive}mature audience only @ or above age of 20, but most",
                    "{s:0.7,C:inactive}90% of this rpg is for all ages, though maybe NOT",
                    "{s:0.7,C:inactive,u:inactive}RULE #3# 193{}{s:0.7,C:inactive}which is {s:0.7,u:inactive,C:inactive}NOT{}{s:0.7,C:inactive} meant to be read by kids, and",
                    "{s:0.7,C:inactive,u:inactive}RULE #3# 187{}{s:0.7,C:inactive}EXPLAINS homosexuality mathematically,",
                    "{s:0.7,C:inactive}using modifier G @ 11.",
                },
            },
            j_neonmod_licensetomaim = {
                name = 'License to Maim',
                text = {
                    'When Boss Blind selected, has a',
                    '{C:green}#1# in #2#{} chance to {C:dark_edition}invert{} its effects'
                }
            },
            j_neonmod_dangeresque = {
                name = 'Dangeresque, Too?',
                text = {
                    'Sell this card during a {C:attention}Boss Blind{}',
                    'for a {C:green}#2# in #3#{} chance to earn {C:money}$#1#{}'
                }
            },
            j_neonmod_ironcurtain = {
                name = 'Iron Curtain',
                text = {
                    'Played {C:attention}face cards{} give {X:mult,C:white}X#1#{} Mult',
                    'at the cost of 1 {C:attention}ammo{}.',
                    'Sold Jokers give their',
                    '{C:attention}sell value{} as ammo',
                    '{C:inactive}(Ammo remaining: {C:attention}#2#{C:inactive}){}'
                }
            },
            j_neonmod_timepiece = {
                name = "Enthusiast's Timepiece",
                text = {
                    "{X:mult,C:white}X#1#{} Mult, loses",
                    "{X:mult,C:white} X#2# {} Mult per {C:attention}second{} spent",
                    "{C:attention}outside{} of a Blind, resets",
                    "when {C:attention}Boss Blind{} is defeated"
                }
            },
            j_neonmod_fraudfirst = {
                name = 'Hurtbreak Wonderland',
                text = {
                    'If played hand is a single,',
                    '{C:dark_edition}Editionless{} {C:attention}8{} or {C:attention}Ace{},',
                    'give it a random',
                    '{C:dark_edition}Edition{} before scoring'
                }
            },
            j_neonmod_fraudsecond = {
                name = 'Through the Mirror',
                text = {
                    'If {C:attention}first hand{} of round',
                    'is a single {C:attention}8{} or {C:attention}2{},',
                    'create a copy of it',
                    'when scored'
                }
            },
            j_neonmod_fraudsecondalt = {
                name = 'Through the Mirror',
                text = {
                    'If {C:attention}first hand{} of round',
                    'is a single {C:attention}8{} or {C:attention}2{},',
                    'create a copy of it',
                    'when scored'
                }
            },
            j_neonmod_fraudthird = {
                name = 'Disintegration Loop',
                text = {
                    'Played {C:attention}8{} and {C:attention}3{} cards',
                    'have a {C:green}#1# in #2#{} chance to lose',
                    'the {C:dark_edition}fucking{} {C:planet}plot{} when scored'
                }
            },
            j_neonmod_fraudclimax = {
                name = 'Final Flight',
                text = {
                    'Scored {C:attention}8{}s and {C:attention}4{}s give {X:mult,C:white}X#1#{} Mult',
                    'Gains {X:mult,C:white}X#2#{} when an {C:attention}8{} or {C:attention}4{} scores',
                    '{C:attention}8{}s and {C:attention}4{}s have a {C:green}#3# in #4#{}',
                    'chance to break after scoring',
                }
            },
            j_neonmod_fraudclimax_alt = {
                name = 'Final Flight',
                text = {
                    '{X:mult,C:white}X#1#{} Mult',
                    'Gains {X:mult,C:white}X#2#{} when an {C:attention}8{} or {C:attention}4{} scores',
                    '{C:attention}8{}s and {C:attention}4{}s have a {C:green}#3# in #4#{}',
                    'chance to break after scoring',
                }
            },
            j_neonmod_violencesecret = {
                name = 'Hell Bath No Fury',
                text = {
                    '{C:attention}Enhanced 7{}s lose their',
                    'Enhancements and create a',
                    'random {C:spectral}Spectral{} card',
                    'after scoring'
                }
            },
            j_neonmod_mike = {
                name = "'Fuck Radio in particular'",
                text = {
                    "{C:mult}+#1#{} Mult per connected",
                    "{C:attention}audio input device{}",
                    "{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
                    "{s:0.8,C:inactive}this goes against wolf agenda of 'fuck radio in particular'",
                },
            },
            j_neonmod_redbaron = {
                name = 'Red Baron Pizza',
                text = {
                    'After each Ante, {C:attention}eats{}',
                    '{C:attention}half{} of your money',
                    'in {C:money}$#1#{} increments',
                    'Gains {X:mult,C:white}X#2#{} Mult per {C:money}$#1#{}',
                    'spent in this way',
                    '{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)',
                    '{s:0.8,C:inactive}(Has eaten {{s:0.8,C:money}$#4#{{s:0.8,C:inactive})'
                }
            },
            j_neonmod_redtape = {
                name = 'Red-Tape Recorder',
                text = {
                    "{C:red}Decrease{} the level of the",
                    "{C:attention}first discarded{} poker hand",
                    "each round and add its",
                    "Chips and Mult to this Joker",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips, {C:mult}+#2#{C:inactive} Mult){}"
                }
            },
            j_neonmod_redtapeunbound = {
                name = '{C:neonmod_unbound}Unbound{} Red-Tape Recorder',
                text = {
                    "{C:red}Decrease{} the level of {C:neonmod_unbound}each{}",
                    "{C:attention}discarded{} poker hand and",
                    "add its Chips and Mult to",
                    "this Joker's Chips and Mult",
                    "{C:inactive}(Can reduce hand levels below 1){}",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips, {C:mult}+#2#{C:inactive} Mult){}"
                }
            },
            j_neonmod_passport = {
                name = 'BENRY BENRY BENRY BENRY BENRY',
                text = {
                    "Can I see your passport?",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)"
                },
            },
            j_neonmod_legendary_mii = {
                name = 'Neon',
                text = {
                    'Played cards of the most {C:attention}prevalent{} suit',
                    'in the {C:attention}full deck{} give {X:mult,C:white}X#1#{} Mult',
                    'when scored, plus {X:mult,C:white}X#3#{} Mult per card',
                    'of that suit in the full deck',
                    '{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult for {V:1}#4#{C:inactive})'
                }
            },
            j_neonmod_jester_mii = {
                name = 'Hugh Morris',
                text = {
                    'Held copies of {C:tarot}The Lovers{}',
                    'have a {C:green}#1# in #2#{} chance to',
                    'create a {C:dark_edition}Negative{} Joker',
                }
            },
            j_neonmod_dark_fountain = {
                name = 'Dark Fountain',
                text = {
                    "{X:blind,C:white}X#2#{} Boss Blind size",
                    "When Boss Blind is defeated,",
                    "creates a random {C:dark_edition}Negative{} Joker",
                    "from every {C:attention}mod{} containing unowned",
                    "Jokers and {C:red}self-destructs{}",
                    '{C:inactive}(Currently #1# valid mods){}'
                }
            },
            j_neonmod_kingambit = {
                name = "Leader's Crest",
                text = {
                    "This Joker gains {X:mult,C:white} X#1# {} Mult",
                    "when a playing card",
                    "or Joker is destroyed",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
                    "{C:inactive, s=0.6}A shard of what appears to be an old blade of some sort.",
                    "{C:inactive, s=0.6}It is held only by Bisharp that head up a group of Pawniard."
                },
                --[[                unlock = {
                    "{E:1,s:1.3}?????",
                }, --]]
            },

            j_neonmod_cheatcode = {
                name = 'Cheat Code',
                text = {
                    "This Joker gains {C:chips}+#1#{} Chips",
                    "if the first {C:attention}#3#{} cards held in hand",
                    "follow the pattern listed below",
                    "{C:inactive}(#4#){}",
                    "{C:inactive}(Pattern changes at end of round){}",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
                }
            },
            j_neonmod_secret = {
                name = 'Robbie Rotten',
                text = {
                    "Gains {C:attention}one-fiftieth{} of",
                    "the {C:attention}rank{} of every second",
                    "card held in hand as {X:dark_edition,C:white}^#3#{}",
                    "{C:inactive}(Currently {X:dark_edition,C:white}^#2#{C:inactive} #3#)",
                    "{s:0.8,C:inactive}May have different effects",
                    "{s:0.8,C:inactive}based on the lyrics.",
                    "{s:0.8,C:inactive}(Current position: {s:0.8,C:spades}#1#{s:0.8,C:inactive})"
                }
            },
            j_neonmod_loremipsum = {
                name = 'Lorem Ipsum',
                text = {
                    "{C:mult}+#1#{} Mult per character in the",
                    "Joker to the right's {C:attention}name{},",
                    "{C:chips}+#3#{} Chips per character in",
                    "that Joker's {C:attention}description{}",
                    "{C:inactive}(Currently {C:chips}+#4#{C:inactive} Chips and {C:mult}+#2#{C:inactive} Mult)"
                }
            },
            j_neonmod_scope = {
                name = 'Scope Lens',
                text = {
                    "{C:green}#2# in #3#{} chance",
                    "for {X:mult,C:white} X#1# {} Mult",
                    "{C:green}Odds{} based on",
                    "{C:attention}hands remaining{}",
                }
            },
            j_neonmod_akari = {
                name = 'Akari No. 457',
                text = {
                    "{C:chips}+#1#{} Chips if all",
                    "cards held in hand",
                    "are {C:hearts}Hearts{} or {C:diamonds}Diamonds{}",
                    --[["{C:chips}+#1#{} Chips",
                    "if the listed rules",
                    "are followed for all",
                    "cards {C:attention}held in hand{}",]]
                }
            },
            j_neonmod_still_alive = {
                name = "Still Alive",
                text = {
                    "This Joker gains {X:mult,C:white}X#1#{} Mult",
                    "per playing card {C:attention}destroyed{},",
                    "Resets when {C:attention}Boss Blind{} defeated",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
                    "{C:inactive,s:0.8}And believe me I am",
                    "{C:inactive,s:0.8}still alive.",
                }
            },
            j_neonmod_want_you_gone = {
                name = 'Want You Gone',
                text = {
                    "This Joker gains {X:mult,C:white} X#1# {} Mult",
                    "per {C:attention}Enhanced number card{} played,",
                    "{C:attention}destroys{} card after scoring",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
                    "{C:inactive,s:0.8}You're someone else's problem",
                    "{C:inactive,s:0.8}Now I only want you gone",
                }
            },
            j_neonmod_you_wouldnt_know = {
                name = "You Wouldn't Know",
                text = {
                    "Earn {C:gold}$#1#{} for each",
                    "{C:attention}debuffed{} card played",
                    "{C:inactive,s:0.8}I {C:inactive,s:0.7}DON'T MEAN FOR THIS TO STING",
                    "{C:inactive,s:0.8}I {C:inactive,s:0.7}FORGIVE YOU EVERYTHING",
                    "{C:inactive,s:0.8}(REDACTED)",
                }
            },
            j_neonmod_dont_say_goodbye = {
                name = { "GLaDOS' Song", "{s:0.7}Don't Say Goodbye" },
                text = {
                    "Adds a random playing card to deck",
                    "when a playing card is destroyed",
                    "{C:inactive,s:0.8}You won't say goodbye",
                    "{C:inactive,s:0.8}Never say goodbye",
                }
            },
            j_neonmod_cancerous = {
                name = 'Cancerous Rodent',
                text = {
                    "{C:blind}+#1#{} {C:attention}Boss Blind{} size",
                    "When {C:attention}Boss Blind{} is defeated,",
                    "creates a {C:dark_edition}Negative {C:planet}Pluto{} card",
                    "and {C:red}self-destructs?{}",
                }
            },
            j_neonmod_verycancerous = {
                name = 'Very Cancerous Rodent',
                text = {
                    "{X:blind,C:white}X#1#{} {C:attention}Boss Blind{} size",
                    "When {C:attention}Boss Blind{} is defeated,",
                    "creates a {C:dark_edition}Polychrome Tag{}",
                    "and {C:red}self-destructs{}",
                }
            },
            j_neonmod_lasguini = {
                name = 'Linguini & Lasagna',
                text = {
                    --'{X:blind,C:white}X#1#{} Blind size',
                    --[['Gains {X:mult,C:white} X#2# {} Mult per',
                    '{C:attention}consecutive{} Blind beaten in',
                    '{C:attention}1{} hand or less',
                    '{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult){}',]]
                    '{C:green}#2# in #3#{} chance for played cards',
                    'to be copied to hand when scored',
                    'during a {C:attention}Boss Blind{}',
                    "{s:0.8,C:inactive}\"Fraud has no bugs\""
                }
            },
            j_neonmod_lasguini2test = {
                name = 'idk what to name this',
                text = {
                    'Gains {X:mult,C:white} X#2# {} Mult per',
                    '{C:attention}consecutive{} Blind beaten in',
                    '{C:attention}1{} hand or less',
                    '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}',
                    "{s:0.8,C:inactive}\"Fraud has no bugs\""
                }
            },
            j_neonmod_flowery = {
                name = 'Flowery',
                text = {
                    'Base {C:chips}Chips{} and {C:mult}Mult{} are',
                    '{C:attention}increased{} to {C:chips}#1#{} and {C:mult}#2#{}'
                }
            },
            j_neonmod_omegaflowery = {
                name = 'Omega Flowery',
                text = {
                    'Hands below level {C:attention}#1#{}',
                    'become level {C:attention}#1#{},',
                    'All Poker Hands are considered',
                    'to contain {C:attention}all{} Poker Hands',
                }
            },
            j_neonmod_pkmnshowdown = {
                name = 'Pokemon Showdown News Tab',
                text = {
                    'Hands below level {C:attention}#1#{}',
                    'become level {C:attention}#1#{},',
                    'All Poker Hands are considered',
                    'to contain {C:attention}all{} Poker Hands',
                }
            },
            j_neonmod_grin = {
                name = 'Video Grin and Bear It!',
                text = {
                    'Face cards give {X:blind,C:white}=#1#{} Mult',
                    '{C:red}Lose{} after #2# face cards',
                    'have been played',
                    '{C:red}Self-destructs{} after playing #3# cards',
                }
            },
            j_neonmod_teambuilder = {
                name = 'Pokemon Showdown Teambuilder',
                text = {
                    'Gives {C:chips}Chips{} based on',
                    "{C:attention}ImaginaryNeon{}'s current",
                    'ELO in {C:attention}Gen 9 OU{}',
                    "Current ELO: {C:attention}#1#{}",
                    "{C:inactive}(Chips = ELO - 1000){}"
                }
            },
            j_neonmod_amiibo = {
                name = 'Steve Amiibo',
                text = {
                    'Played and scoring {C:attention}Stone{} cards',
                    "are {C:red}destroyed{} after scoring and",
                    "give this Joker {C:mult}+#2#{} Mult",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}"
                }
            },
            j_neonmod_sampletext = {
                name = 'Sample Text',
                text = {
                    'This Joker is for testing.',
                    "{X:attention,C:white}X#1#{} hand size,",
                    "{X:default,C:attention}=#2#{} discard select size",
                }
            },
            j_neonmod_randomjoker1 = {
                name = 'Chaotic Joker',
                text = {
                    "{C:mult}+#1#{} Mult if played",
                    "hand contains",
                    "a {C:attention}#2#{},",
                    "Poker hand changes",
                    "at end of round",
                }
            },
            j_neonmod_randomjoker2 = {
                name = 'Unrelated Joker', --Real-Tuned
                text = {
                    "{C:chips}+#1#{} Chips if played",
                    "hand contains",
                    "a {C:attention}#2#{},",
                    "Poker hand changes",
                    "at end of round",
                    --"{s:0.7,C:inactive}(Does not affect Jokers that give Mult after another Joker triggers){}"
                }
            },
            j_neonmod_tomodachipaper = {
                name = 'Toilet Paper',
                text = {
                    "Earn {C:gold}$#1#{} whenever",
                    "a {C:green}probability{} fails",
                    "{s:0.7,C:inactive}Hey, you can't win 'em all. But you{}",
                    "{s:0.7,C:inactive}can get THIS as a consolation prize!{}",
                }
            },
            j_neonmod_wishiwashi = {
                name = 'Joki-Joshi',
                text = {
                    "Played {C:attention}Aces{} have a",
                    "{C:green}#1# in #2#{} chance to",
                    "create a {C:attention}Tag{} when scored",
                    "{s:0.9,C:inactive}Enters Circus Form after scoring",
                    "{s:0.9,C:attention}25% {}{s:0.9,C:inactive}of Blind requirements",
                }
            },
            j_neonmod_schoolform = {
                name = 'Joki-Joshi (Circus Form)',
                text = {
                    "Played {C:attention}Aces{} have a",
                    "{C:green}#1# in #2#{} chance to",
                    "create a {C:dark_edition}Negative",
                    "{C:attention}Joker{} when scored",
                    "{C:inactive}(Must have room)",
                    "{s:0.9,C:inactive}Returns to Solo Form",
                    "{s:0.9,C:inactive}when Blind is defeated",
                }
            },
            j_neonmod_emesis = {
                name = 'Emesis Diazepam',
                text = {
                    {
                        "If {C:attention}first hand{} of round scores",
                        "{C:attention}more{} than blind requirements,",
                        "this Joker {C:red}siphons {C:attention}half{} of",
                        "the hand's {C:attention}scored chips{}",
                    },
                    {
                        "Prevents Death if chips scored",
                        "and this Joker's {C:attention}siphoned{} chips",
                        "meet blind requirements, then",
                        "{C:red}resets{} stored chips",
                        "{C:inactive}(Currently {C:attention}#1#{C:inactive} chips stored)",
                    }
                }
            },
            j_neonmod_photochad = {
                name = 'Hanging Graph',
                text = {
                    'Played cards give',
                    '{X:mult,C:white}X#1#{} Mult when',
                    '{C:attention}retriggered{}'
                }
            },
            j_neonmod_gene = {
                name = 'Gene',
                text = {
                    "This Joker gains {X:mult,C:white}X#1#{} Mult",
                    "when a hand is played with",
                    "at least {C:attention}#3#{} empty {C:attention}Joker{} slot",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                }
            },
            j_neonmod_jokerunbound = {
                name = '{C:neonmod_unbound}Unbound{} Joker',
                text = {
                    "{X:red,C:white}X#1#{} Mult",
                }
            },
            j_neonmod_ogerpon = {
                name = 'Ogerpon',
                text = {
                    {
                        "This Joker gains {C:mult}+#2#{} Mult",
                        "when {C:gold}money{} is lost",
                        "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}"
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_wellspring = {
                name = 'Ogerpon (Wellspring Mask)',
                text = {
                    {
                        "Earn {C:gold}$#1#{} for each",
                        "played and {C:attention}unscoring{} card"
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_hearthflame = {
                name = 'Ogerpon (Hearthflame Mask)',
                text = {
                    {
                        "This Joker gains {X:mult,C:white}X#1#{} Mult",
                        "if played hand triggers the",
                        "{C:attention}Boss Blind{} ability",
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult){}"
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_cornerstone = {
                name = 'Ogerpon (Cornerstone Mask)',
                text = {
                    {
                        "Creates a {C:tarot}Tarot{} card",
                        "when a {C:attention}Stone Card{} scores",
                        "{C:inactive}(Must have room){}"
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_voidoni = {
                name = 'Ogerpon (Void Oni Mask)',
                text = {
                    {
                        "Creates a {C:tarot}Tarot{} card",
                        "when a {C:attention}Stone Card{} scores",
                        "{C:inactive}(Must have room){}"
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_ceroba = {
                name = 'Ogerpon (Ashfury Mask)',
                text = {
                    {
                        "{C:green}#1# in #2#{} chance",
                        -- "1 in 2 chance for played",
                        "when a {C:attention}Stone Card{} scores",
                        -- "Suits to give X0.9 Blind size",
                        "{C:inactive}(Must have room){}"
                        -- "when scored",
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_gabriel = { -- 0 ERROR "Brights"
                name = 'Ogerpon (Angelchoir Mask)',
                text = {
                    {
                        "Played cards with {V:1}#1#{} suit",
                        -- "Played cards with Bright suit",
                        "randomly give {C:money}$#2#{}, {X:mult,C:white} X#3# {} Mult,",
                        -- "randomly give $1, {X1.25} Mult",
                        "{C:mult}+#4#{} Mult, or create a {C:tarot}Tarot{} card",
                        -- "+10 Mult, or create a Tarot card",
                        "when scored",
                        "{C:inactive}(Must have room){}",
                        "{C:inactive,s:0.8}(Scaling values are equal to {C:attention,s:0.8}half{C:inactive,s:0.8} of",
                        "{C:inactive,s:0.8}the values of their respective masks)",
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                    }
                },
            },
            j_neonmod_ogerpon_france = { -- Aiko Shen "Pure Ranks"
                name = 'Ogerpon (Switchblade Mask)',
                text = {
                    {
                        "If scoring hand has at least {C:attention}5{} cards,",
                        -- If scoring hand has at least 5 cards,
                        "The {C:attention}fifth{} played card gives {X:mult,C:white}X#1#{} Mult",
                        -- the last played card gives (X2) Mult
                        "when scored",
                        -- when scored
                    },
                    {
                        "This Joker changes forms",
                        "when a {C:attention}suit-changing{}",
                        "{C:tarot}Tarot{} card is used",
                        "{C:inactive,s=0.6}(I'm not changing the wording for this)",
                    }
                },
            },
            -- abandonia shit, don't mind it
            j_neonmod_spellcheck = {
                name = 'Spell Check',
                text = {
                    "This Joker gains {C:chips}+#3#{} Chips",
                    "when a Joker with '{C:attention}Joker{}'",
                    "in its name triggers, and gains",
                    "{C:mult}+#4#{} Mult when a Joker",
                    "with '{C:attention}Jester{}' in its name triggers",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips, {C:mult}+#2#{C:inactive} Mult){}"
                },
            },
            j_neonmod_blue_jewel = {
                name = 'Blue Jewel',
                text = {
                    "{C:attention}Vanilla{} poker hands",
                    "give {X:chips,C:white}#1#X{} the Chips",
                },
            },
            j_neonmod_chips_to_mult = {
                name = 'Mult Matthew',
                text = {
                    "Whenever another Joker gives {C:chips}Chips{},",
                    "this Joker gives those Chips as {C:mult}Mult{}",
                    --"{s:0.7,C:inactive}(Does not affect Jokers that give Chips after another Joker triggers){}"
                }
            },
            j_neonmod_mult_to_chips = {
                name = 'Bonus Bradly',
                text = {
                    "Whenever another Joker gives {C:mult}Mult{},",
                    "this Joker gives that Mult as {C:chips}Chips{}",
                    --"{s:0.7,C:inactive}(Does not affect Jokers that give Mult after another Joker triggers){}"
                }
            },
        },
        SongInfo = {
            still_alive = {
                name = "Song Info",
                text = {
                    "{C:attention}Title:",
                    "Still Alive",
                    "{C:attention}Producer:",
                    "Jonathan Coulton",
                    "{C:attention}Voice:",
                    "GLaDOS",
                    "{C:inactive,s:0.8}Ellen McLain"
                }
            },
            want_you_gone = {
                name = "Song Info",
                text = {
                    "{C:attention}Title:",
                    "Want You Gone",
                    "{C:attention}Producer:",
                    "Jonathan Coulton",
                    "{C:attention}Voice:",
                    "GLaDOS",
                    "{C:inactive,s:0.8}Ellen McLain"
                }
            },
            you_wouldnt_know = {
                name = "Song Info",
                text = {
                    "{C:attention}Title:",
                    "You Wouldn't Know",
                    "{C:attention}Producer:",
                    "Jonathan Coulton",
                    "{C:attention}Voice:",
                    "GLaDOS",
                    "{C:inactive,s:0.8}Ellen McLain"
                }
            },
            dont_say_goodbye = {
                name = "Song Info",
                text = {
                    "{C:attention}Title:",
                    "GLaDOS' Song",
                    "{C:attention}Producer:",
                    "Ellen McLain",
                    "{C:attention}Voice:",
                    "GLaDOS",
                    "{C:inactive,s:0.8}Ellen McLain"
                }
            },
            cara_mia_addio = {
                name = "Song Info",
                text = {
                    "{C:attention}Title:",
                    "Cara Mia Addio",
                    "{C:attention}Producer:",
                    "Mike Morasky",
                    "{C:attention}Voice:",
                    "Turret Opera",
                    "{C:inactive,s:0.8}Ellen McLain"
                }
            },
            potatos_lament = {
                name = "Song Info",
                text = {
                    "{C:attention}Title:",
                    "PotatOS Lament",
                    "{C:attention}Producer:",
                    "Mike Morasky",
                    "{C:attention}Voice:",
                    "Turret Opera",
                    "{C:inactive,s:0.8}Ellen McLain"
                }
            },
        },
        Blind = {
            bl_neonmod_fleshprison = {
                name = 'The Flesh',
                text = {
                    'Jokers each give',
                    'x0.9 Mult when triggered'
                }
            },
            bl_neonmod_personalizedblind = {
                name = 'The Personality',
                text = {
                    'Your most played hand',
                    'of all time is debuffed'
                }
            },
            bl_neonmod_metablind = {
                name = 'The Individual',
                text = {
                    'Your 15 most used Jokers',
                    'of all time are debuffed'
                }
            },
            bl_neonmod_earthmover = {
                name = 'The Earthmover',
                text = {
                    'Base Chips and Mult are',
                    'decreased by that of a Flush'
                }
            },
            bl_neonmod_rorynyte = {
                name = 'The Knight',
                text = {
                    'Destroys all held',
                    'cards when defeated'
                }
            },
            bl_neonmod_whenthe = {
                name = 'The Mouse',
                text = {
                    '#1# in #2# chance to lose',
                    '$1 when a Joker triggers'
                }
            },
            bl_neonmod_radio = {
                name = 'The Music',
                text = {
                    '8s, 5s, and 2s',
                    'are debuffed'
                }
            },
            bl_neonmod_ytp = {
                name = 'The Splice',
                text = {
                    'Copies a random Vanilla',
                    'Boss Blind each hand.',
                    'Current Blind: The #1#',
                }
            },
        },
        Back = {
            b_neonmod_moodydeck = {
                name = 'Moody Deck',
                text = {
                    "At the start of each Blind,",
                    "{C:attention}increase{} the level of a random hand by {C:attention}2{},",
                    "and {C:red}decrease{} the level of a random hand by {C:attention}1{}",
                    "{C:inactive}(Can decrease hand levels below 1){}"
                },
                unlock = {
                    "why are you even",
                    "{C:attention}spawning{} enemies here"
                }
            },
            b_neonmod_hoopadeck = {
                name = 'Unbound Deck',
                text = {
                    "{C:neonmod_unbound}Unbound{} Jokers can appear",
                    "in the {C:attention}shop{}"
                },
                unlock = {
                    "Turn a Joker into its",
                    "{C:neonmod_unbound}Unbound{} variant"
                }
            },
            b_neonmod_primesoul = {
                name = 'Prime Deck',
                text = {
                    "Start run with",
                    "an {C:neonmod_unbound}Unbound{} Joker",
                    "{C:red}X#1#{} base Blind size",
                },
                unlock = {
                    "Discover every",
                    "{C:neonmod_unbound}Unbound{} Joker",
                }
            },
        },
        Spectral = {
            c_neonmod_increment = {
                name = 'Influx',
                text = {
                    "Increase the weight of {C:spectral}Spectral{}",
                    "cards in the {C:attention}shop{} by {C:attention}#1#{}",
                    "{C:inactive}(Current Weight: {C:attention}#2#{C:inactive})"
                }
            },
            c_neonmod_vault = {
                name = 'Overrule',
                text = {
                    "Transform an eligible {C:attention}Joker{}",
                    "into its {C:neonmod_unbound}Unbound{} variant",
                    "{C:inactive}(Scaling resets)"
                }
            },
        },
        synthb_Character = {
            char_neonmod_portalradio1 = {
                name = "Portal Radio",
                text = {
                    "Played or held {C:attention}8{}s, {C:attention}5{}s, and {C:attention}2{}s",
                    "have a {C:green}#3# in {X:green,C:white}#1#{} chance",
                    "to retrigger {C:attention}#2#{} time(s)"
                }
            },
            char_neonmod_morshu1 = {
                name = "Morshu",
                text = {
                    "Played or held {C:attention}8{}s, {C:attention}5{}s, and {C:attention}2{}s",
                    "have a {C:green}#3# in {X:green,C:white}#1#{} chance",
                    "to retrigger {C:attention}#2#{} time(s)"
                }
            },
        },
        Sleeve = {
            sleeve_neonmod_moodysleve = {
                name = "Moody Sleeve",
                text = {
                    "At the start of each Blind,",
                    "{C:attention}increase{} the level of a random hand by {C:attention}2{},",
                    "and {C:red}decrease{} the level of a random hand by {C:attention}1{}",
                    "{C:inactive}(Can decrease hand levels below 1){}"
                },
            },
            sleeve_neonmod_moodysleve_alt = {
                name = "Moody Sleeve",
                text = {
                    "When discarding a hand,",
                    "{C:attention}increase{} the level of a random hand by {C:attention}2{},",
                    "and {C:red}decrease{} the level of a random hand by {C:attention}1{}",
                    "{C:inactive}(Can decrease hand levels below 1){}"
                },
            },
        },
        Stake = {
            stake_neonmod_omega = {
                name = "Omega Stakery",
                text = {
                    "Start the run with a Pinned, Eternal {C:attention}Flower Pot{}",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
        },
        Other = {
            neonmod_akarilore = {
                name = 'Effects',
                text = {
                    "{C:attention}Aces{} act as {C:diamonds}lights{}",
                    "Ranks {C:attention}10{} through {C:attention}King{}",
                    "act as {C:attention}blocks{}",
                    "All other cards act as",
                    "{C:attention}Blank cells{}",
                    "Lights shine on empty cells",
                    "Blocks block lights from shining further",
                    "Queens and Kings need 1 and 2 {C:attention}adjacent",
                    "lights to be satiated, respectively",
                    "Jacks may not have {C:attention}any{}",
                    "adjacent {C:diamonds}lights{}",
                    "All blank cells must be {C:diamonds}lit{}",
                    "No two {C:diamonds}lights{} may be in range",
                    "of each other",
                }
            },
            neonmod_omega_sticker = {
                name = "Omega Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Omega",
                    "{C:attention}Stakery{} difficulty",
                },
            },
        }
    },
    misc = {
        challenge_names = {
            c_neonmod_rewound = "Rewound",
            c_neonmod_partikeo = "Particle Accelerator",
            c_neonmod_tcfna = "The Campaign For North Africa",
        },
        v_text = {
            ch_c_neonmod_test = { "Testing, testing,", "one two three four.", },
            ch_c_neonmod_campaign_required = {
                "{C:red}Lose the game{} when entering a {C:attention}Showdown Blind{}, unless",
                -- Lose the game when entering a Showdown Blind, unless
                "{C:attention}The Campaign for North Africa: The Desert War 1940-43{}",
                -- The Campaign for North Africa: The Desert War 1940-43
                "has had its conditions met",
                -- has had its conditions met.
            },
            ch_c_neonmod_gain_booster_slots_each_ante = {
                "Earn {C:attention}+1{} Booster Pack slot in the shop",
                -- Earn +1 Booster Pack slot in the shop
                "after defeating a {C:attention}Boss Blind{}",
                -- after defeating a Boss Blind
            },
        },
        dictionary = {
            k_neonmod_unbound = "Unbound",
            ph_emesis_msg1 = "It's longer than you think.",
            ph_emesis_msg2 = "It's eternity in there.",
            ph_emesis_msg3 = "My eyes hurt.",
            ph_emesis_msg4 = "You look lost, stranger.",
            ph_emesis_msg5 = "You ever get the feeling like you're being watched?",
            ph_emesis_msg6 = "Longer than you think.",
        },
        labels = {
            k_neonmod_unbound = "Unbound",
        },
        quips = {
            neonmod_radio_1_win = { "Success predestined?", "We've yet to find." },                                                 -- Adequate Wordsmith
            neonmod_radio_1_loss = { "But those who wager", "aren't so clever." },                                                  -- The House Always Wins
            neonmod_radio_2_win = { "Negotious, verbosity velocious.", "In quality? Ambrosious.", "Thesaurus adiposis." },          -- Adequate Wordsmith
            neonmod_radio_2_loss = { "The best of the", "best still die", "like the rest.", },                                      -- I Expect You to Die
            neonmod_radio_3_win = { "And you'll be on", "the walls of the", "Hall of Fame.", },                                     -- Hall of Fame
            neonmod_radio_3_loss = { "I'm not even angry.", "I'm being so sincere", "right now...", },                              -- Still Alive
            neonmod_radio_4_win = { "Let's raise the", "bar, and our cups", "to the stars!", },                                     -- Get Lucky
            neonmod_radio_4_loss = { "We've come too", "far to give up", "who we are.", },                                          -- Get Lucky
            neonmod_radio_5_win = { "Instead of screams", "I swear, I can hear", "music in the air!" },                             -- What's This?
            neonmod_radio_5_loss = { "My coffin's all", "I see, lately.", },                                                        -- Robot Stop
            neonmod_radio_6_win = { "It's almost over,", "it's just begun.", },                                                     -- All Eyes On Me
            neonmod_radio_6_loss = { "The record shows,", "I took the blows,", "and did it my way!" },                              -- My Way
            neonmod_radio_7_win = { "This is going", "down in history.", },                                                         -- WANO
            neonmod_radio_7_loss = { "Maybe I should just", "shut the fuck up!", },                                                 -- Comedy
            neonmod_radio_8_win = { "Who needs a remote?", "Let's keep this", "going FOR DAYS!" },                                  -- Show's Never Over
            neonmod_radio_8_loss = { "You'll be back,", "soon, you'll see." },                                                      -- You'll Be Back
            neonmod_radio_9_win = { "Your fever dream,", "can't you see it", "gettin' closer?" },                                   -- The Greatest Show
            neonmod_radio_9_loss = { "Are my tastes just", "bad? Am I the one", "to blame?" },                                      -- Why Don't You Play Them?
            neonmod_radio_10_win = { "It's hard to say", "that I'd rather stay", "awake when I'm asleep." },                        -- Fireflies
            neonmod_radio_10_loss = { "Wishing you skipped", "the track?" },                                                        -- Ameteur Wordsmith
            neonmod_radio_11_win = { "Way up high, in the sky,", "With the sun in your eyes!", "Ain't it nice?" },                  -- Flower Man
            neonmod_radio_11_loss = { "Fallen to pieces,", "still without a plan." },                                               -- Flower Man
            neonmod_radio_12_win = { "Don't forget,", "I'm with you", "in the dark." },                                             -- Don't Forget
            neonmod_radio_12_loss = { "You shoulda read", "the fine print,", "my friend." },                                        -- The Fine Print

            neonmod_unbound_radio_1_win = { "Guys like me,", "it ain't easy", "to be played", "for fools." },                       -- Stronger than You (Sans)
            neonmod_unbound_radio_1_loss = { "No need to look", "for your god,", "Only one up", "there is ME!" },                   -- Bloodshed Sanctuary
            neonmod_unbound_radio_2_win = { "Aww yeah, I still", "fuckin' got it." },                                               -- Today is Payday, Too
            neonmod_unbound_radio_2_loss = { "It was over in a", "moment, and the folks", "had gathered 'round." },                 -- Big Iron
            neonmod_unbound_radio_3_win = { "Through the fire", "and the flames,", "we carry on!" },                                -- Through The Fire And Flames
            neonmod_unbound_radio_3_loss = { "And that was when", "I ruled the world." },                                           -- Viva la Vida
            neonmod_unbound_radio_4_win = { "The credits are more", "than just the end!", },                                        -- The Spy and the Liar
            neonmod_unbound_radio_4_loss = { "They all cried for", "my help, but I", "stood there numb." },                         -- Fallen Kingdom
            neonmod_unbound_radio_5_win = { "Stay braced for the pace,", "get a taste for the race.",
                "There's grace to embrace,", "when space is your playlist." },                                                      -- Impossible Geometry
            neonmod_unbound_radio_5_loss = { "Wanna take me?", "Haven't got", "the skill." },                                       -- Impossible Geometry
            neonmod_unbound_radio_6_win = { "Now I'm finally free,", "in divine melody." },                                         -- Impossible Geometry
            neonmod_unbound_radio_6_loss = { "Like a deer in headlights,", "I'm trapped here in the", "flare of the red lights." }, -- Impossible Geometry

            neonmod_stupendium_1_win = { "Are you feeling alive?", "With catharsis or pride?" },                                    -- Number Go Up
            neonmod_stupendium_1_loss = { "Here comes the", "next utter wreck,", "what the heck?" },                                -- Number Go Up
            neonmod_stupendium_2_win = { "My god, it's", "historic, meteoric!" },                                                   -- Number Go Up
            neonmod_stupendium_2_loss = { "Oh, it's a punch in",
                "the nuts, stuck in", "a puddle with the", "wrong kind of flush." },                                                -- Number Go Up
            neonmod_stupendium_3_win = { "You know, it's wonderful", "stuff, let the hundreds", "runneth over your cup." },         -- Number Go Up
            neonmod_stupendium_3_loss = { "Sweep your dreams into",
                "a dustpan and brush,", "another shmuck to make", "the numbers go up..." },                                         -- Number Go Up
            neonmod_stupendium_rodent_1_loss = { "What have you done?", "There must have been", "other solutions..." },             -- A Queso Peculiar
            neonmod_stupendium_rodent_2_loss = { "Got a tale full of holes?", "Is your alibi Swiss?" },                             -- A Queso Peculiar
            neonmod_stupendium_rodent_loss = { "Have you comté your senses?", "From your Grevé-ous offenses?" },                    -- A Queso Peculiar
            neonmod_stupendium_rodent_gun_loss = { "And if you give a",
                "mouse a gun, you", "better run before", "he figures how to", "shoot one..." },                                     -- A Queso Peculiar
            neonmod_stupendium_fraud_1_win = { "Between the seams", "of what you know", "and what it seems,", "find me." },         -- The Sky Below
            neonmod_stupendium_fraud_2_win = { "I feel the patterns", "collide, resonant." },                                       -- The Sky Below
            neonmod_stupendium_fraud_3_win = { "My cognition's", "watchin' the block", "as the plot thickens." },                   -- The Sky Below
            neonmod_stupendium_fraud_1_loss = { "Load another slide", "into the void..." },                                         -- Slide Into the Void
            neonmod_stupendium_fraud_2_loss = { "Check your logic at", "the desk, you won't", "need it to progress." },             -- Slide Into the Void
            neonmod_stupendium_fraud_3_loss = { "If you can't place the", "pin, where patterns end",
                "and you begin, follow the", "Director, else you're", "gonna slide into the void." },                               -- Slide Into the Void

            neonmod_hugh_morris_win = { "I feel a bit", "more like myself." },
            neonmod_hugh_morris_loss = {
                "You think that's impressive?",
                "Why won't you air the stories",
                "I've been submitting?!",
                "You cowards!", },
        },
        akyrs_misc = {
            mod_label = {
                { "Aikoyori's",                      "Shenanigoris" },
                { "Aikoyori (Shelgon) @ Normal Gem" },
                { "Aikoyori (Mudsdale) @ Figy Berry" },
            },
            flavour_text = {
                { "I can't think of a good flavor text" },
                { "I've come to make an announcement" },
                { "by the way, the stupendium joker",   "has a bunch of loss quotes",    "with specific Joker combos" },
                { "Hello, Gordon!" },
                { "goes against wolf agenda",           "of 'fuck radio in particular'" },
                { "*giggles and shits*" },
                { "gained strength from the fallen!" },
                { "also try Fortress of Lies" },
                { "often alludes to random forums" },
                { "wait, I'm in the wrong badge" },
                { "You can tell I'm bored as hell",     "'cause I'm adding flavor text", "to another mod's badge" },
                { "Ability: Stamina", "Tera Type: Fighting", "EVs: 248 HP / 8 Atk / 252 Def", "Impish Nature",
                    "- Body Press", "- Earthquake", "- Sleep Talk", "- Rest" },
            },
        },
    }

}
