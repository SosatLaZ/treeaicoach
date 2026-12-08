-- SYNTHETIC fixture for tests/wow/test_route7.py (invented zone, quests 9101-9199, invented names): never an excerpt
-- of a real guide; same syntax as the format the converter reads.
RXPGuides.RegisterGuide([[
#forever
#version 1
<< Horde
#group RestedXP Forever Guide (H)
#name 40-41 Invented Vale
#next 41-42 Invented Peak << !Hunter
#next 41-42 Invented Hunt << Hunter
step
    .goto Invented Vale,52.0,48.0
    .accept 9101 >>Take the invented quest
    .target Invented Person
step << Hunter
    #completewith next
    .goto 1440/1,-4000.5,1500.25
    .fly Invented Post >>Fly there
step << Mage
    .train 9999 >>Mage only
step
    #som
    .accept 9198 >>Never on Forever
step
    #hardcore
    .accept 9197 >>Never softcore
step
    .goto Invented Vale,60.0,40.0,30
    .complete 9101,1 --Invented beast
    .mob Invented Beast
step
    .xp <41,1
    .goto Invented Vale,30.0,70.0
    .turnin 9101
    .accept 9102 << Troll
    .isQuestComplete 9101
step
    >>A step with only text
step
    #label EndLabel
    .zone Invented Vale >>Go
]])
RXPGuides.RegisterGuide([[
#forever
<< Alliance
#group RestedXP Forever Guide (A)
#name 40-41 Invented Hill
step
    .goto Invented Vale,10,10
    .accept 9150
]])
RXPGuides.RegisterGuide([[
#forever
<< Horde
#group RestedXP Forever Dungeon Guide (H)
#name 40-41 Invented Vale
step
    #include RestedXP Forever Guide (H)\40-41 Invented Vale
step
    .dungeon IV
    .accept 9160
]])
