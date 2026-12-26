sendInfoMessage("Loading Deckskins...", "TOGADeckSkins")

SMODS.Atlas{key = "modicon", path = "togaicon.png", px = 32, py = 32}

-- Check for presence of mods...
local buncoload = next(SMODS.find_mod('Bunco'))
local aikoload = next(SMODS.find_mod('aikoyorisshenanigans'))

-- Vanilla suites, displayed ranks and ranks to replace.
local suits = {'Hearts', 'Clubs', 'Diamonds', 'Spades'}
local dranks = {'Jack', 'Queen', "King", "Ace"}
local ranks = {'2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', "King", "Ace"} 

-- Defining atlases for the original, low and high contrast of Old School atlases.
local rog = SMODS.Atlas{key = "TOGARetroSkinOG", path = "togaoldschoolcards_og.png", px = 71, py = 95}
local rlc = SMODS.Atlas{key = "TOGARetroSkinLC", path = "togaoldschoolcards_lc.png", px = 71, py = 95}
local rhc = SMODS.Atlas{key = "TOGARetroSkinHC", path = "togaoldschoolcards_hc.png", px = 71, py = 95}

-- Extracted .jpg sheet from Windows 7's Solitaire executable. No low/high contrast of these... for now.
local mclassic = SMODS.Atlas{key = "TOGAModernSkinClassic", path = "togamoderncards_classic.png", px = 71, py = 95}
local mhearts = SMODS.Atlas{key = "TOGAModernSkinHearts", path = "togamoderncards_hearts.png", px = 71, py = 95}
local mseason = SMODS.Atlas{key = "TOGAModernSkinSeasons", path = "togamoderncards_seasons.png", px = 71, py = 95}
local mlargep = SMODS.Atlas{key = "TOGAModernSkinLargePrint", path = "togamoderncards_largeprint.png", px = 71, py = 95}

-- A bit easier this way.
for i, suit in ipairs(suits) do
	-- Classic cards.
	SMODS.DeckSkin {
		key = "oldschool_"..suit,
		suit = suit,
		loc_txt = {
			['default'] = "Classic Windows Cards"
		},
		palettes = {},
	}

	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_oldschool_'..suit], {key = 'toga_oldschool_og', ranks = ranks, display_ranks = dranks, atlas = rog.key,})
	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_oldschool_'..suit], {key = 'toga_oldschool_lc', ranks = ranks, display_ranks = dranks, atlas = rlc.key,})
	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_oldschool_'..suit], {key = 'toga_oldschool_hc', ranks = ranks, display_ranks = dranks, atlas = rhc.key,})

	-- Modern cards.
	SMODS.DeckSkin {
		key = "modern_"..suit,
		suit = suit,
		loc_txt = {
			['default'] = "Modern Windows Cards"
		},
		palettes = {},
	}

	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_modern_'..suit], {key = 'toga_modern_default', ranks = ranks, display_ranks = dranks, atlas = mclassic.key,})
	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_modern_'..suit], {key = 'toga_modern_hearts', ranks = ranks, display_ranks = dranks, atlas = mhearts.key,})
	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_modern_'..suit], {key = 'toga_modern_seasons', ranks = ranks, display_ranks = dranks, atlas = mseason.key,})
	SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_modern_'..suit], {key = 'toga_modern_largeprint', ranks = ranks, display_ranks = dranks, atlas = mlargep.key,})
end

-- Initialize Bunco suits if present.
if buncoload then
	local buncosuits = {'bunc_Fleurons', 'bunc_Halberds'}
	local rbuncolc = SMODS.Atlas{key = 'TOGABuncoExoticLC', path = 'togaoldschoolcardsbunco_lc.png', px = 71, py = 95, disable_mipmap = true}
	local rbuncohc = SMODS.Atlas{key = 'TOGABuncoExoticHC', path = 'togaoldschoolcardsbunco_hc.png', px = 71, py = 95, disable_mipmap = true}
	for i, suit in ipairs(buncosuits) do
		-- Classic cards.
		SMODS.DeckSkin {
			key = "oldschool_"..suit,
			suit = suit,
			loc_txt = {
				['default'] = "Classic Windows Cards"
			},
			palettes = {},
		}
		SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_oldschool_'..suit], {key = 'toga_oldschool_lc', ranks = ranks, display_ranks = dranks, atlas = rbuncolc.key,})
		SMODS.DeckSkin.add_palette(SMODS.DeckSkins['togads_oldschool_'..suit], {key = 'toga_oldschool_hc', ranks = ranks, display_ranks = dranks, atlas = rbuncohc.key,})
	end
end

-- Initialize Aikoyori's Pure suit variables in palettes if present.
if aikoload then
	local raikopure = SMODS.Atlas{key = "TOGARetroSkinAkyrs", path = "togapuresuit.png", px = 71, py = 95, disable_mipmap = true}
	for _, suit in ipairs({'Hearts', 'Clubs', 'Diamonds', 'Spades'}) do
		local og, lc, hc = { atlas_key = raikopure.key, pos = { x = suit == 'Hearts' and 0 or suit == 'Clubs' and 1 or suit == 'Diamonds' and 2 or suit == 'Spades' and 3, y = 0 }},
						   { atlas_key = raikopure.key, pos = { x = suit == 'Hearts' and 0 or suit == 'Clubs' and 1 or suit == 'Diamonds' and 2 or suit == 'Spades' and 3, y = 1 }},
						   { atlas_key = raikopure.key, pos = { x = suit == 'Hearts' and 0 or suit == 'Clubs' and 1 or suit == 'Diamonds' and 2 or suit == 'Spades' and 3, y = 2 }}

		for i, v in pairs(SMODS.DeckSkins['togads_oldschool_'..suit].palettes) do
			if v.key == 'toga_oldschool_og' then v.akyrs_pure_suit = og
			elseif v.key == 'toga_oldschool_lc' then v.akyrs_pure_suit = lc
			elseif v.key == 'toga_oldschool_hc' then v.akyrs_pure_suit = hc
			end
		end
		for i, v in pairs(SMODS.DeckSkins['togads_oldschool_'..suit].palette_map) do
			if v == 'toga_oldschool_og' then v.akyrs_pure_suit = og
			elseif v == 'toga_oldschool_lc' then v.akyrs_pure_suit = lc
			elseif v == 'toga_oldschool_hc' then v.akyrs_pure_suit = hc
			end
		end
	end
end
