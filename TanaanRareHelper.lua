-- TanaanRareHelper.lua
-- Adds TomTom waypoints for incomplete Tanaan Jungle rares (Achievement 10070)
-- Uses name matching instead of criteria index (Blizzard reorders criteria internally)

SLASH_TANAANRARES1 = "/stalk"

SlashCmdList["TANAANRARES"] = function()

    print("=== Tanaan Rare Helper ===")

    -- Ensure TomTom is loaded
    if not TomTom then
        print("ERROR: TomTom is not loaded.")
        return
    end

    -- Hardcoded Tanaan Jungle mapID to prevent zone resolution problems
    local mapID = 534

    -- Rare table keyed by exact achievement criteria name
    local rares = {
        ["Podlord Wakkawam"]={16.8,48.8},
        ["Bramblefell"]={40.7,69.8},
        ["Zeter'el"]={48.4,28.6},
        ["Felspark"]={52.0,26.4},
        ["Imp-Master Valessa"]={31.5,73.5},
        ["Lady Oran"]={32.5,74.0},
        ["Jax'zor"]={26.8,76.1},
        ["Ceraxas"]={30.9,68.3},
        ["Mistress Thavra"]={25.5,79.2},
        ["Cindral the Wildfire"]={44.4,37.3},
        ["Sergeant Mor'grak"]={43.0,36.9},
        ["Varyx the Damned"]={27.6,32.8},
        ["Rasthe"]={16.8,44.7},
        ["Painmistress Selora"]={53.6,21.6},
        ["Grand Warlock Nethekurse"]={47.5,42.3},
        ["Steelsnout"]={65.2,37.0},
        ["Magwia"]={52.4,62.5},
        ["Commander Krag'goth"]={15.2,54.5},
        ["Tho'gar Gorefist"]={13.4,58.6},
        ["Grannok"]={15.9,59.7},
        ["Szirek the Twisted"]={16.1,57.4},
        ["The Iron Houndmaster"]={13.0,57.0},
        ["Bilkor the Thrower"]={23.8,51.9},
        ["Rogond the Tracker"]={20.5,49.8},
        ["Dorg the Bloody"]={23.5,46.8},
        ["Drivnul"]={25.1,46.6},
        ["Bloodhunter Zulk"]={24.5,50.0},
        ["Relgor"]={26.3,54.9},
        ["Broodlord Ixkor"]={57.4,67.9},
        ["Soulslicer"]={62.2,73.0},
        ["Gloomtalon"]={63.2,80.0},
        ["Krell the Serene"]={52.0,83.8},
        ["The Blackfang"]={48.9,73.5},
        ["Thromma the Gutslicer"]={34.1,44.3},
        ["Belgork"]={34.9,47.1},
        ["Sylissa"]={40.5,79.2},
        ["Rendrak"]={43.0,73.9},
        ["The Night Haunter"]={37.0,72.0},
        ["The Goreclaw"]={34.9,72.5},
        ["Gorabosh"]={33.3,35.8},
        ["Driss Vile"]={19.8,53.6},
        ["Captain Ironbeard"]={35.6,79.9},
        ["Glub'glok"]={34.5,78.3},
        ["Felbore"]={28.7,51.0},
        ["Akrrilo"]={54.3,81.0},
        ["Rendarr"]={54.3,81.0},
        ["Eyepiercer"]={54.3,81.0},
        ["Bleeding Hollow Horror"]={50.0,74.0},
        ["Kris'kar the Unredeemed"]={39.6,68.4},
        ["Executor Riloth"]={49.5,36.5},
        ["Argosh the Destroyer"]={53.0,40.6},
        ["Zoug the Heavy"]={37.0,32.8},
        ["Harbormaster Korak"]={39.6,32.6},
        ["Shadowthrash"]={49.7,61.2},
        ["Felsmith Damorka"]={45.8,47.0},
        ["Putre'thar"]={56.7,24.7},
        ["Xanzith the Everlasting"]={60.0,21.2},
        ["Overlord Ma'gruth"]={53.0,20.0},
        ["Captain Grok'mar"]={48.0,57.2},
        ["Commander Org'mok"]={51.0,46.0},
    }

    local num = GetAchievementNumCriteria(10070)
    print("Achievement criteria found:", num)

    local added = 0

    for i = 1, num do
        local name, _, complete = GetAchievementCriteriaInfo(10070, i)

        if name and rares[name] then
            if not complete then
                TomTom:AddWaypoint(mapID, rares[name][1] / 100, rares[name][2] / 100, {
                    title = name
                })
                added = added + 1
                print("Added:", name)
            else
                print("Already completed:", name)
            end
        end
    end

    print("Total waypoints added:", added)
    print("=== Done ===")
end