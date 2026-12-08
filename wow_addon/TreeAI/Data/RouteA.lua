-- Adapté de RestedXP Guides (RestedXP) — CC BY-NC-SA 4.0 — https://creativecommons.org/licenses/by-nc-sa/4.0/ — modifié : converti en données, étapes réécrites
-- (licence : Data/RXP_LICENCE.txt) GÉNÉRÉ par tools/rxp_import.py depuis le paquet gratuit de RestedXP Guides v4.11.33 ;
-- ne pas éditer à la main. Données seulement (aucun texte des guides) : sections, étapes, quêtes, PNJ, cartes,
-- conditions de classe / race / niveau. Lu à la demande par Modules/Steps.lua, une section à la fois.
local T = _G.TreeAI
if type(T) ~= "table" then return end
local uf = _G.UnitFactionGroup
local f = type(uf) == "function" and uf("player") or nil
if f ~= nil and f ~= "Alliance" then return end   -- (l'autre faction : rien gardé en mémoire)
T.RouteData = T.RouteData or {}
T.RouteData["A"] = {
  faction = "Alliance",
  names = [[
Ailee Farheart#251362
Rorian the Dayseeker#251361
Elatrell Featherlight#251368
Juvenile Vuldren#250873
Pesky Cirrusfly#251169
Blademaster Ren#251964
Halaan Hawk-Eye#257554
Myriaal Mistwake#263113
Xyton Silverwind#251373
Dorii Brightwhisper#251379
Tai'ree Farsight#251376
Destin Thriceforged#251364
Uualia Suncrest#251537
Dalia the Collector#251363
Falorne Fallwind#251371
Cirrusfly Queen#251404
Yala Windwatcher#249363
Al'Aketh Convert#251160
Roiling Winds#251143
Akeri Duskblade#251389
Windshaper Boro#251374
Aetheen of the Gales#251366
Valreaa Valewind#257551
Scrawny Ursera#250926
Ursera Scavenger#250937
Urs'anah#251115
#6491
Hanaa Nightwind#252095
Al'Aketh Brute#251145
Al'Aketh Neophyte#251448
Malduko Cloudcrush#256935
Constable Aonda#251523
Galestrider#251661
Belandiel Farflight#254360
Rathiril Sunlance#251903
Miriaan Mistblade#254087
Coriella Calmbreeze#254089
Shen'dar Village
Corsan Earthrazer#254088
Naeluna Swiftmend#254081
Elayaa Easewind#254084
Teeri Wellwind#251906
Indari Sunseam#251993
Taleen Shimmerthread#251991
Tephri Thriceforged#257421
Zerril Softbreeze#251905
Prideclaw#251245
Highlands Bandit#251918
"Badwind" Bennic#255534
Aedi Thriceforged#251913
Veena Vericloud#254358
Bounty Available: Vulgara the Insatiable!
Naleeia Tattermend#257018
Raan Wildwind#263664
Windshaper Novice Seer#257532
Hippogryph Youth#251291
Hippogryph Protector#251284
Hippogryph Matriarch#251261
Vulgara#254589
Nasalanna Windsinger#257020
Mendalass Tattermend#257024
Nyassa Swiftdraught#257019
Messana Crestwind#257022
Danarii Bellowveil#252172
Sania Silverstream#251904
Shenaan Spellwind#254086
Fenn Fairweather#251992
Missionary Jasaan#257065
Peacekeeper Vaaniel#252155
Skypriest Aanders#256966
Al'Aketh Stormcaller#252068
Living Lightning#251662
Commander Cyclas#251966
Falfaan Halfwind#271465
Nyalah Brightfire#257006
Donaal Downbreeze#255940
Valanaar
Alvarion Windfield#252448
Lotheluum Starbreeze#252359
Talaanis Shadowsong#252476
Valennia Stormfist#252383
Skyhopper#251314
Elaadrin Evengale#252475
Dondallion Whisperwind#253204
Iaadaria Bitterwind#253004
Bloodstained Satchel#581822
Ornery Galestrider#251707
Fillion Flamebreeze#253002
Shriekling Fledgling#253282
Fillion Flamebreeze#253281
Fillion Flamebreeze#253284
Shriekling Matriarch#253283
Windsong Crawler#254588
Aamelia Windfield#252800
Hungry Bandit#252802
Flutterfly#251622
Malfunctioning Cyclone Construct#250929
Bandit Highwaymen#252820
Belann Windwood#256507
Seena Skybreaker#252377
Eltheen Nightbreeze#252379
Quel'ana Quickgale#252389
Anathamaas Aetherwind#252373
Windshaper Elementalist
Windshaper Guardian
Syriel Nightrain#254345
Vuldren#250874
Vuldren Alpha#250874
Quel'dora Quickgale#254411
Daeann Steelwind#252479
Ealaane Nimbuswalker#259012
Al'Aketh Healer#254596
Al'Aketh Brawler#270201
Al'Aketh Preacher#253195
Al'Aketh Pillager#253511
Yorana Windyreed#252378
Commander Belguilos#252666
Urs'endris#255853
Talaanis#252476
Fendaal Windstone#273017
Al'Aketh Assassin#254626
Dead Cultist#253372
Ur'endra#258443
Zaal Stormshield#257196
Shadowgale Shriekling#256092
Strange Hermit#251684
Wind Hollow#251676
Resaan Nimbuswalker#259013
Elegael Thornpaw#257944
Al'Aketh Footsoldier#252665
Al'Aketh Stormchaser#252664
Vayn Moongaze#254151
Commander Haalien#253622
Neyasteel Mossmender#258275
Bryaes Galechaser#258277
Mithraless Sterngale#258288
Baeo Sharpstrike#258289
Nayeela Snarlfang#258138
Telenos Leafwhisper#258137
Naaleos Leafwhisper#258134
Jorel Windsinger#258130
Ayessa Dawnsinger#251968
Valennia Stormfist#253844
Denaaris Stargale#259084
#2543
#5504
Catherine Leland#5494
#1285
#15659
#1748
Gilbert Gray#267118
#3230
#10540
Earthseer Farsen
Dark Iron Spy
Afadra Dunwall
Thom Filch
Enraged Apparition slain (15)
Tormented Soul slain (10)
Ghostly Attendant
Faldrim Anvilmar
Durgen Dirgehammer
King Magni Bronzebeard
Wetlands
Gryth Thurden
Spirit Healer
Shellei Brondir
Darla Harris
Captain Truman
The Baron
General Marcus Jonathan
Lady Dena Kennedy
Orphan Matron Nightingale
Avette Fellwood
Gryan Stoutmantle
Redridge
Thor
Wiley the Black
Westfall
Ariena Stormfeather
Master Mathias Shaw
Shoni the Shilent
Wilder Thistlenettle
Dungar Longdrink
Defias Messenger
The Defias Traitor
Scout Riell
Skeletal Miner
Undead Dynamiter
Undead Excavator
Foreman Thistlenettle
Baros Alexston
Warden Thelwater
Forsaken Courier
Argos Nightwhisper
Argent Guard Manados
Dawnwatcher Shaedlass
Vesprystus
Gershala Nightwhisper
Ashenvale
Caylais Moonfeather
Blackfathom Tide Priestess
Blackfathom Oracle
Fallenroot Rogue
Fallenroot Satyr
Morridune
Teldrassil
Daelyshia
Dawnwatcher Selgorm
Darkshore
Gerrig Bonegrip
Guard Berton
Duskwood
Councilman Millstipe
Felicia Maline
Nikova Raskol
Targorr the Dread
Dextren Ward
Bazil Thredd
Elling Trias
Tyrion
Lord Gregor Lescovar
Marzon the Silent Blade
Lady Katrana Prestor
Dorin Songblade#956
Caitlin Grassman#1480
James Halloran
Young Wetlands Crocolisk
Rethiel the Greenwarden
Mosshide Gnoll
Mosshide Mongrel
Mosshide Brute
Mosshide Trapper
Mosshide Fenrunner
Mosshide Mistweaver
Mosshide Mystic
Mosshide Alpha
Fen Creeper
Dawwyn Songblade
Ardin Grassman
Prospector Whelgar
High Explorer Magellas
#1573
Brother Sarno
Gnoarn
Tinkmaster Overspark
High Tinker Mekkatorque
Master Mechanic Castpipe
Klockmort Spannerspan
Ozzie Togglevolt
Innkeeper Belm
Kharanos
Irradiated Invader
Irradiated Pillager
Techbot
Kernobee
Irradiated Slime
Irradiated Horror
Electrocutioner 6000
Talvash del Kissel
Scooty
#5694
Shylamiir#5502
Emissary Jacques#247264
#269127
Arcanic Enigma
Mebok Mizzyrix
Falfindel Waywarder
Highperch Patriarch
Highperch Wyvern
Highperch Consort
Heralath Fallowbrook
Willix the Importer
Treshala Fallowbrook
Brother Anton
Undead Ravager
Librarian Mae Paledust
Raleigh the Devout
Syndicate Footpad
Syndicate Thief
Archbishop Benedictus
Myriam Moonsinger
Razorfen Battleguard
Razorfen Thornweaver
Death's Head Cultist
Belnistrasz
Krom Stoutarm
Prospector Stormpike
Loch Modan
Ghak Healtouch
Prospector Ironband
Prospector Ryedol
Stonevault Bonesnapper
Murdaloc
Theldurin the Lost
Rigglefuzz
Starving Buzzard
Buzzard
Giant Buzzard
Crag Coyote
Feral Crag Coyote
Rabid Crag Coyote
Elder Crag Coyote
Lesser Rock Elemental
Hammertoe Grez
Magregan Deepshadow
Baelog
Revelosh
Lore Keeper of Norgannon
Thorgrum Borrelson
Historian Karnik
Advisor Belgrum
Dinita Stonemantle
Gryphon Master Talonaxe
Thadius Grimshade
Yeh'kinya
Rogue Vale Screecher
Vale Screecher
Screecher Spirit
Tabetha
Trenton Lighthammer
Chief Engineer Bilgewhizzle
Tran'rek
Wizzle Brassbolts
Theka the Martyr
Sandfury Executioner
Hydromancer Velratha
Gahz'rilla
Archmage Tervosh
Keeper Marandis
Desolace
Innkeeper Lyshaerya
Willow
Centaur Pariah
The Nameless Prophet
Shadowshard Smasher
Shadowshard Rumbler
Spirit of Gelk
Gelk
Spirit of Kolk
Kolk
Cavindra
Spirit of Magra
Magra
Spirit of Veng
Veng
Spirit of Maraudos
Maraudos
Celebras the Cursed
Celebras the Redeemed
Princess Theradras
Zaetar's Spirit
Talendria
Baritanas Skyriver
Keeper Remulos
Commander Ashlam Valorfist
Slavering Ghoul
Skeletal Flayer
High Priest Thel'danis
Ogtinc
Mosshoof Courser
Wavethrasher
Young Wavethrasher
Great Wavethrasher
Highborne Apparition
Highborne Lichling
Lord Jorach Ravenholdt
Sanath Lim-yo
Archmage Xylem
Nyrill
Timbermaw Shaman
Blood Elf Reclaimer
Blood Elf Surveyor
Spitelash Siren
Forest Ooze
Torwa Pathfinder
Gorishi Wasp
Gorishi Stinger
Devilsaur
Ironhide Devilsaur
Impsy
Jadefire Satyr
Jadefire Felsworn
Tainted Ooze
Irontree Stomper
Irontree Wanderer
Withered Protector
Fallen Hero of the Horde
Helboar
Shadowsworn Adept
Shadowsworn Cultist
Shadowsworn Thug
Farseer Javad
Arathi
Cresting Exile
Thundering Exile
Rumbling Exile
Burning Exile
Bath'rah the Windwatcher
Carrion Vulture
Venom Mist Lurker
Diseased Black Bear
Atal'ai Exile
Angelas Moonbreeze
Marvon Rivetseeker
Brohann Caskbelly
Alexandra Constantine
Greta Mosshoof
Ironforge
Innkeeper Firebrew
Laris Geardawdle
Ragnar Thunderbrew
Lakeshire
Burning Steppes
Oralius
Marshal Maxwell
Jalinda Sprig
Cyrus Therepentous
Maxwort Uberglint
Yuka Screwspigot
Franclorn Forgewright
Lothos Riftwaker
Overmaster Pyron
Princess Moira Bronzebeard
Borgus Stoutarm
Squire Rowe
Reginald Windsor
Highlord Bolvar Fordragon
Prospector Ironboot
Helendis Riverhorn
Kibler
Warosh
Bijou
Duke Hydraxis
Desert Rumbler
Dust Stormer
Blighted Horror
Plague Monstrosity
Blighted Surge
Plague Ravager
Mayara Brightwing
Tinkee Steamboil
Scarshield Quartermaster
Pyroguard Emberseer
Count Remington Ridgewell
Betina Bigglezink
Light's Hope Chapel
Jessica Chambers
Weldon Barov
Eva Sarkhoff
Doctor Theolen Krastinov
Jandice Barov
Kirtonos the Herald
Magistrate Marduke
Ras Frostwhisper
Artist Renfray
Caretaker Alen
Duke Nicholas Zverenhoff
Leonid Barthalomew the Revered
Smokey LaRue
Egan
Spectral Citizen
Ghostly Citizen
Restless Soul
Ezra Grimm
Archivist Galford
Grand Crusader Dathrohan
Balnazzar
Baron Rivendare
Lord Maxwell Tyrosus
The Argent Hold
Tirion Fordring
Scholar Runethorn
Latronicus Moonspear
Azj'Tordin
Pusillin
Lethtendris
Rabine Saturna
Shen'dralar Ancient
Immol'thar
Prince Tortheldrin
Shindrell Swiftfire
Maluressian
Haljan Oakheart
Ashenvale Bear
Ghostpaw Runner
Raene Wolfrunner
Astranaar
Innkeeper Kimlya
Pelturas Whitemoon
Saltspittle Warrior
Saltspittle Muckdweller
Saltspittle Oracle
Saltspittle Puddlejumper
Bragok
Crane Operator Bigglefuzz
Nalpak
Ebru
Mad Magglish
Disciple of Naralex
Mutanus the Devourer
Sputtervalve
Falla Sagewind
Young Pridewing
Ziz Fizziks
Kaela Shadowspear
Gaxim Rustfizzle
Venture Co. Operator
Venture Co. Logger
Venture Co. Deforester
Night Elf Courier#268925
Pridewing Wyvern
Pridewing Consort
Keeper Albagorm
Innkeeper Faralia#16458
Teloren
Stonetalon
Sentinel Velene Starstrike
Danlaar Nightstride
Befouled Water Elemental
Foulweald Warrior
Foulweald Totemic
Foulweald Ursa
Foulweald Den Watcher
Splintertree Guard
Shadethicket Oracle
Azshara
Jarrodenus
Maliynn#3961
Dal Bloodclaw
Ilkrud Magthrull
Delgren the Purifier
Llana
#3649
Dewin Shimmerdawn
Karl Boran
First Mate Fitzsimmons
Innkeeper Helbrek
Menethil Harbor
Archaeologist Flagongut
Samor Festivus
Edwina Monzor
Sida
Neal Allen
Tarrel Rockweaver
Bluegill Murloc
Gobbler
Fradd Swiftgear
Mottled Raptor
Mottled Screecher
Mottled Scytheclaw
Mottled Razormaw
Ormer Ironbraid
Merrin Rockweaver
Sarltooth
Einar Stonegrip
Howin Kindfeather#270637
Kixxle
Leech Stalker
Cave Stalker
Buliwyf Stonehand
Gearcutter Cogspinner
Lomac Gearstrip
Therysil
Talen
Wrathtail Wave Rider
Wrathtail Sorceress
Lady Vespia
Ruuzel
Wrathtail Myrmidon
Wrathtail Priestess
Wrathtail Razortail
Wrathtail Sea Witch
Teronis' Corpse
Gwennyth Bly'Leggonde
Gubber Blump
Sentinel Glynda Nal'Shea
Terenthis
Archaeologist Hollee
Ilyenia Moonfire
Mathrengyl Bearwalker
Arias'ta Bladesinger
Syurna
Jocaste
Chief Archaeologist Greywhisker
Jandria
Takar the Seer
Illyanie
Ursula Deline
Spackle Thornberry
Gakin the Darkbinder
Summoned Succubus
Summoned Incubus
Dink
Brandur Ironhammer
Eldrun Stormbreaker#258098
Milstaff Stormeye
Norric Lochthane#258043
Hervdana Saegrund#258203
Regnus Thundergranite
Bilban Tosslespanner
Fenthwick
Toldren Deepiron
Billibub Cogspinner
Collin Mauren
Frederick Stover
Newton Burnside
Stormwind City
Innkeeper Allison
Woo Ping
Kyra Boucher
Auctioneer Jaxon
Lars
Lost Stalker
Starving Dire Wolf
Rabid Dire Wolf
Madame Eva
Innkeeper Trelayne
Chef Grual
Commander Althea Ebonlocke
Clerk Daltry
#268
Elaine Carevin
Herble Baubbletump
Viktori Prism'Antras
Blind Mary
Skeletal Warrior
Skeletal Mage
Insane Ghoul
Stitches
Young Black Ravager
Black Ravager
Watcher Dodds
Lost Watcher
Jitters
Bliztik
Pygmy Venom Web Spider
Abercrombie
Black Ravager Mastiff
Sven Yorgen
Venom Web Spider
Green Recluse
Black Widow Hatchling
Dust Devil
Agent Kearnen
Malformed Defias Drone
Defias Tower Patroller
Defias Tower Sentry
Defias Profiteer
Old Murk-Eye
Captain Grayson
Dendrite Starblaze
Loganaar
Silva Fil'naveth
Doc Mixilpixil
Daphne Stilwell
Redridge Mountains
Guard Howe
Marshal Marris
Foreman Oslow
Martie Jainrose
Bellygrub
Innkeeper Brianna
Bailiff Conacher
Dockmaster Baren
Greater Tarantula
Murloc Scout
Murloc Tidecaller
Blackrock Grunt
Blackrock Outrunner
Incinerator Gar'im
Murloc Nightcrawler
Lieutenant Fangore
Rabid Shadowhide Gnoll
Shadowhide Gnoll
Shadowhide Assassin
Shadowhide Warrior
Shadowhide Darkweaver
Shadowhide Slayer
Corporal Keeshan
Magistrate Solomon
Lost Defender
Defias Night Blade
Defias Enchanter
Innkeeper Farley
Elsharin
Jennea Cannon
Zardeth of the Black Claw
Caretaker Folsom
Sheldras Moontree
Duthorian Rall
Arthur the Faithful
Brother Joshua
Einris Brightspear
Wu Shen
Ilsa Corbin
Osborne the Night Man
Calor
Tavernkeep Smitts
Lost Knight
Skeletal Fiend
Skeletal Horror
Skeletal Raider
Skeletal Healer
keletal Warder
Mor'Ladim
Skeletal Horrord
Redridge if you haven't found a Bronze Tube
Verner Osgood
Yowler
Blackrock Shadowcaster
Tharil'zun
Gath'Ilzogg
Blackrock Champion
Bishop Farthing
Milton Sheaf
Glorin Steelbrow
Sylessa Duskwhisper#270844
Captain Stoutfist
Harlo Barnaby
Giant Wetlands Crocolisk
Cursed Sailor
Cursed Marine
First Mate Snellig
Crimson Ooze
Monstrous Ooze
Black Ooze
Dragonmaw Raider
Dragonmaw Swamprunner
Dragonmaw Battlemaster
Dragonmaw Shadowwarder
Dragonmaw Centurion
Dragonmaw Bonewarder
Goaz Warder
Captain Halyndor
Chieftain Nek'rosh
Flamesnorting Whelp
Lost Whelp
Crimson Whelp
Red Whelp
Maddened Rotclaw
Highland Razormaw
Elder Razormaw
Carnage
Dragonmaw Reclaimer#271351
Dragonmaw Soulbinder#271348
Dragonmaw Infiltrator#271346
Longbraid the Grim
Rhag Garmason
Motley Garmason
Ashlan Stonesmirk#1073
Dark Iron Dwarf
Dark Iron Tunneler
Dark Iron Saboteur
Dark Iron Demolitionist
Balgaras the Foul
Corma Villard#5683
Essene Villard#271322
Foggy MacKreel
Captain Nials
Cedrik Prose
Forsaken Bodyguard
Shadowy Assassin
Brewmeister Bilger
Wesley
Elder Moss Creeper
Snapjaw
Bluegill Raider
Blackened Basilisk
Scorched Basilisk
Singed Basilisk
Bloodfury Harpy
Bloodfury Ambusher
Bloodfury Slayer
Bloodfury Roguefeather
Sentinel Melyria Frostshadow
Illiyana
Shael'dryn
Withered Ancient
Crazed Ancient
Anilia
Geltharis
Kayneth Stillwind
Rotting Slime
Felmusk Felsworn
Felmusk Rogue
Felmusk Satyr
Felmusk Shadowstalker
Krolg
Bloodtooth Guard
Ran Bloodtooth
Elissa Dumas
Tyrande Whisperwind
Thyn'tel Bladeweaver
Garryeth
Lairn
Idriana
Denatharion
Ginny Longberry
Briarthorn
Jubahl Corpseseeker
Harick Boulderdrum
Sara Balloo
Grand Mason Marblesten
Thalgus Thunderfist
Pilot Longbeard
Veyric Thunderhame#259023
Grimand Elmore
Thomas
Karrina Mekenda
Bishop DeLavey
Jorgen
#5895
Darkshire
Watcher Backus
Nightbane Shadow Weaver
Nightbane Dark Runner
Marshal Haggard
Henze Faulk
Defias Rogue Wizard
Plague Spreader
Flesh Eater
Rotted One
Bone Chewer
Splinter Fist Warrior
Splinter Fist Taskmaster
Zzarc' Vul
Private Thorsen
Kurzen's Agent
Barnil Stonepot
Hemet Nesingwary
Ajeck Rouack
Sir S. J. Erlgadin
Young Panther
Young Stranglethorn Tiger
Lieutenant Doren
Carrion Recluse
Sirra Von'Indi
Lord Ello Ebonlocke
Stalvan Mistmantle
Nightbane Tainted One
Nightbane Worgen
Nightbane Vile Fang
Eliza
Morbent Fel
Watcher Ladimore
Jonathan Carevin
Archmage Malin
Connor Rivers
Dashel Stonefist
Demisette Cloyce
Gazin Tenorm
Lord Baurles K. Wishock
Zggi
Roetten Stonehammer
Auctioneer Lympkin
Auctioneer Redmuse
Auctioneer Buckler
Vincent Hyal
Mikhail
Tapoke "Slim" Jahn
Darren Malvew
Loremaster Dibbs
Phin Odelic
Lieutenant Farren Orinelle
Southshore
Innkeeper Anderson
Torn Fin Tidehunter
Torn Fin Oracle
Torn Fin Muckdweller
Torn Fin Coastrunner
Marshal Redpath
Magistrate Henry Maleb
Daggerspine Shorehunter
Daggerspine Siren
Micha Yance
Sarah Raycroft
Bartolo Ginsetti
Cave Yeti
Ferocious Yeti
Mountain Yeti
Giant Yeti
Mountain Lion
Hulking Mountain Lion
Narillasanz
Chillwind
Bibilfaz Featherwhistle
Chef Jessen
Skuerto
Quae
Deneb Walker
Syndicate Highwayman
Syndicate Mercenary
Targot Jinglepocket
Plains Creeper
Baldruc
Jensen Farran
Clerk Lendry
Commander Samaul
Guard Byron
Michael
Theramore
Innkeeper Janene
Fiora Longears
Helenia Olden
"Swamp Eye" Jarl
Private Hendel
Lady Jaina Proudmoore
Mudcrush Durtfeet
Thyssiana
Kravel Koalbeard
Fizzle Brassbolts
Pozzik
Trackmaster Zherin
Salt Flats Scavenger
Salt Flats Vulture
Sparkleshell Snapper
Sparkleshell Borer
Sparkleshell Tortoise
Scorpid Reaver
Scorpid Terror
Saltstone Basilisk
Saltstone Crystalhide
Saltstone Gazer
Tanaris
Bera Stonehammer
Theramore Lieutenant
Captain Garran Vimes
Adjutant Tesoran
Caz Twosprocket
Mirefin Puddlejumper
Mirefin Murloc
Mirefin Oracle
Mirefin Coastrunner
Mirefin Muckdweller
Mirefin Warrior
Burgle Eye
Klannoc Macleod
Affray Challenger
Big Will
Fuzruckle
Zikkel
Gazlowe
Menara Voidrender
Strahad Farsan
Wharfmaster Dizzywig
Wharfmaster Lozgil
Caravaneer Ruzzgot
Dudd Fizzlescroll
Crank Fizzlebub
Booty Bay
Innkeeper Skindle
#2832
Kebok
Krazek
Baron Revilgaz
Drizzlik
Glyx Brewright
Gyll
Sergeant Yohwa
Corporal Bluth
Stone Maw Basilisk
Crystal Spine Basilisk
River Crocolisk
Kurzen Jungle Fighter
Kurzen Medicine Man
Stranglethorn Tiger
Venture Co. Geologist
Foreman Cozzle
Corporal Kaleb
Panther
Elder Stranglethorn Tiger
Stranglethorn Raptor
Major Samuelson
Vahlarriel Demonslayer
Nijel's Point
Christi Galvanis
Kreldig Ungor
Corporal Melkins
Captain Pentigast
Hatefury Trickster
Hatefury Shadowstalker
Hatefury Hellcaller
Hatefury Betrayer
Scorpashi Snapper
Scorpashi Lasher
Aged Kodo
Azore Aldamort
Drysnap Pincer
Drysnap Crawler
Burning Blade Augur
Burning Blade Reaver
Burning Blade Adept
Burning Blade Felsworn
Burning Blade Seer
Dalinda Malem
Tyranis Malem
Bibbly F'utzbuckle
Smeed Scrabblescrew
Magram Marauder
Magram Mauler
Magram Outrunner
Magram Pack Runner
Magram Scout
Magram Stormer
Magram Windchaser
Magram Wrangler
Tamed Kodo
Ancient Kodo
Dying Kodo
Uthek the Wise
Scorpashi Venomlash
Slitherblade Sea Witch
Slitherblade Tidehunter
Slitherblade Naga
Slitherblade Sorceress
Slitherblade Myrmidon
Slitherblade Oracle
Slitherblade Razortail
Lord Kragaru
Shelgrayn
Ley Hunter
Mana Eater
Mage Hunter
Nether Sister
Nether Maiden
Nether Sorceress
Doomwarder Captain
Fyldren Moonfeather
Razzeric
Kolkar Centaur
Kolkar Scout
Kolkar Windchaser
Kolkar Mauler
Kolkar Destroyer
Kolkar Battle Lord
Kolkar Waylayer
Kolkar Ambusher
Viznik Goldgrubber
Rickle Goldgrubber
Brother Nimetz
Wendel Mathers#218230
Kurzen Commando
Kurzen Headshrinker
Kurzen Elite
Kurzen Subchief
Shadowmaw Panther
Lashtail Raptor
Snapjaw Crocolisk
Sin'Dall
Bloodscalp Beastmaster
Bloodscalp Berserker
Bloodscalp Headhunter
Bloodscalp Hunter
Bloodscalp Mystic
Bloodscalp Scout
Bloodscalp Witch Doctor
Zimmix Sputterspark
Lesser Water Elemental
Saltscale Forager
Saltscale Warrior
Saltscale Hunter
Saltscale Oracle
Corporal Sethman
Captain Aransas
Thurman Mullby
Angus Stern
Mazen Mac'Nadir
Acolyte Dellis
Stonard Explorer
Adolescent Whelp
Dreaming Whelp
Watcher Biggs
Swampwalker
Swampwalker Elder
Tangled Horror
Mire Lord
Young Sawtooth Crocolisk
Sorrow Spinner
Swamp Jaguar
Noboru the Cudgel
Magtoor
Green Wyrmkin
Green Scalebane
Scalebane Captain
Ongeku
Galen Goodward
Watcher Mahar Ba
Blasted Lands
Ian Strom
Ardwyn Cailen
Thelsamar
Innkeeper Hearthstove
Apprentice Kryten
Drywhisker Kobold
Drywhisker Digger
Drywhisker Surveyor
Witherbark Troll
Witherbark Witch Doctor
Witherbark Shadowcaster
Witherbark Shadow Hunter
Kinelory
Kor'gresh Coldrage
Archmage Ansirem Runeweaver
Crushridge Warmonger
Grel'borg the Miser
Syndicate Assassin
Syndicate Enforcer
Syndicate Saboteur
Syndicate Sentry
Syndicate Spy
Syndicate Wizard
Nagaz
Argus Shadow Mage
Baron Vardus
Crushridge Ogre
Crushridge Brute
Tarren Mill Deathguard
Falstad Wildhammer
Hinterlands
Guthrum Thunderfist
Rhapsody Shindigger
Fozruk
Sleeby
Znort
Feeboz
Marez Cowl
Otto
Lord Falconcrest
Boulderfist Shaman
Lolo the Lookout
Shakes O'Breen
First Mate Nilzlix
Captain Steelgut
Professor Phizzlethorpe
Vengeful Surge
Doctor Draxlegauge
Prince Nazjak
Daggerspine Raider
Daggerspine Sorceress
Acolyte Wytula
Doctor Gustaf VanHowzen
Critically Injured Alliance Soldier
Badly Injured Alliance Soldier
Injured Alliance Soldier
Morgan Stern
Mudrock Spikeshell
Mudrock Tortoise
Darkmist Recluse
Darkmist Spider
Darkmist Silkspinner
Darkmist Lurker
"Stinky" Ignatz
Balos Jacken
Hornizz Brimbuzzle
Burning Blade Summoner
Magrami Spectre
Khan Jehn
Coral Shark
Scorpid Hunter
Laziphus
Skolmin Goldfury
Belia Thundergranite
Bailey Stonemantle
Sigrun Ironhew
Shadowforge Tunneler
Shadowforge Darkweaver
Shadowforge Chanter
Shadowforge Warrior
Martek the Exiled
Garek
Scalding Whelp
Boss Tho'grun
Stonevault Shaman
Enraged Rock Elemental
Lotwil Veriatus
Rock Elemental
Dustbelcher Wyrmhunter
Dustbelcher Mauler
Dustbelcher Shaman
Greater Rock Elemental
Lucien Tosselwrench
Fam'retor Guardian
Lanie Reed
High Sorcerer Andromath
Fleet Master Seahorn
Catelyn the Blade
Privateer Bloads
"Sea Wolf" MacKinley
First Mate Crazz
"Pretty Boy" Duncan
Deeg
Dizzy One-Eye
Elder Mistvale Gorilla
Jungle Stalker
Tethis
Venture Co. Foreman
Venture Co. Surveyor
Venture Co. Strip Miner
Venture Co. Tinkerer
Skullsplitter Mystic
Skullsplitter Witch Doctor
Bhag'thera
Colonel Kurzen
Elder Saltwater Crocolisk
Gazban
Auctioneer O'reely
"Shaky" Phillipe
Naga Explorer
Bloodsail Swashbuckler
Bloodsail Mage
Bloodsail Raider
Bloodsail Warlock
Zanzil Witch Doctor
Zanzil Zombie
Zanzil Hunter
Zanzil Naga
Chucky "Ten Thumbs"
Jon-Jon the Crow
Maury "Club Foot" Wilkins
King Bangalash
Watchmaster Sorigal
Silt Crawler
Monstrous Crawler
Quartermaster Lungertz
Whiskey Slim
Privateer Groy
Captain Evencane
Brother Karman
Spigot Operator Luglunket
Curgle Cranklehop
Shreev
Starving Blisterpaw
Zamek
Gnome Pit Boss
Roc
Wastewander Bandit
Wastewander Thief
Haughty Modiste
Security Chief Bilgewhizzle
Stoley
Gimblethorn
Demon of the Orb
Pratt McGrubben
Antarius
Longtooth Runner
Mardrack Greenwell
Faralorn
Feralas
Innkeeper Shyria
Shandris Feathermoon
Troyas Moonbreeze
Ginro Hearthkindle
Hatecrest Screamer
Hatecrest Wave Rider
Hatecrest Warrior
Hatecrest Siren
Lord Shalzaru
Hatecrest Sorceress
Hatecrest Serpent Guard
Hatecrest Myrmidon
Quintis Jonespyre
Vestia Moonspear
Ironfur Bear
Grizzled Ironfur Bear
Groddoc Ape
Feral Scar Yeti
Enraged Feral Scar
Hulking Feral Scar
Homing Robot OOX-22/FE
Gordunni Shaman
Gordunni Warlock
Gordunni Brute
Kindal Moonweaver
Grimtotem Naturalist
Grimtotem Raider
Grimtotem Shaman
Captured Sprite Darter
Jer'kai Moonweaver
Gracina Spiritmight
Erelas Ambersky
Daryn Lightwind
Auctioneer Tolon
Auctioneer Golothas
Jartsam
Lelanai
Marin Noggenfogger
Gadgetzan
Innkeeper Fizzgrimble
Senior Surveyor Fizzledowser
Fire Roc
Centipaar Tunneler
Centipaar Sandreaver
Centipaar Swarmer
Centipaar Stinger
Centipaar Wasp
Silithid Swarm
Sprinkle
Alchemist Pestlezugg
Fraggar Thundermantle
Witherbark Venomblood
Witherbark Hideskinner
Witherbark Zealot
Witherbark Scalper
Green Sludge
Jade Ooze
Homing Robot OOX-09/HL
Gammerita
Andi Lynn
Wastewander Rogue
Wastewander Assassin
Wastewander Shadow Mage
Caliph Scorpidsting
Southsea Pirate
Southsea Freebooter
Southsea Dock Worker
Southsea Swashbuckler
Andre Firebeard
Dunemaul Brute
Dunemaul Enforcer
Homing Robot OOX-17/TN
Jabbey
Gor'marok the Ravager
Gnarled Thistleshrub
Thistleshrub Rootshaper
Thistleshrub Dew Collector
Muigin
Linken
Williden Marshal
J.D. Collie
Un'Goro
Gryfe
Bloodpetal Lasher
Bloodpetal Thresher
Bloodpetal Flayer
Lar'korwi Mate
Shizzle
Spark Nilminer
Un'Goro Crater
Captain Hecklebury Smotts
Fin Fizracket
Oglethorpe Obnoticus
Mok'rash
Captain Keelhaul
Fleet Master Firallon
Captain Stillwater
Princess Poobah
King Mukla
Gorlash
Witch Doctor Unbagwa
Mokk the Savage
Sprogger
Searing Gorge
Master Smith Burninate
Hansel Heavyhands
Velarok Windblade
Heavy War Golem
Greater Lava Spider
Dark Iron Steamsmith
Dark Iron Lookout
Inferno Elemental
Blazing Elemental
Magma Elemental
Incendosaur
Overseer Maltorius
Dark Iron Taskmaster
Dark Iron Slaver
Twilight Dark Shaman
Twilight Fire Guard
Twilight Geomancer
Twilight Idolater
Squire Maltrake
Dark Iron Geologist
Margol the Rager
Dorius Stonetender
Mountaineer Pebblebitty
Lookout Captain Lolo Longstriker
Taskmaster Scrange
Clavicus Knavingham
Ambassador Ardalan
Redstone Basilisk
Redstone Crystalhide
Black Slayer
Bone Picker
Starving Snickerfang
Snickerfang Hyena
Scorpok Stinger
Ashmane Boar
Bloodmage Drazial
Bloodmage Lynnore
Kum'isha the Collector
Firegut Ogre Mage
Firegut Ogre
Firegut Brute
Courier Hammerfall
Curator Thorius
Hulfdan Blackbeard
Tymor
High Priest Rohan
Bubulo Acerbus
Mistina Steelshield
Olmin Burningbeard
Xiggs Fuselighter
Western Plaguelands
Argent Officer Pureheart
High Priestess MacDonnell
Cauldron Lord Bilemaw
Janice Felstone
Auberdine
Innkeeper Shaussiy
Dorion
Darnassus
Innkeeper Saelienne
Arch Druid Fandral Staghelm
Jenal
Loh'atu
Haldarr Satyr
Haldarr Trickster
Haldarr Felsworn
Arathandris Silversky
Grazle
Deadwood Warrior
Deadwood Pathfinder
Deadwood Gardener
Taronn Redfeather
Eridan Bluewind
Jadefire Shadowstalker
Jadefire Rogue
Xavathras
Cursed Ooze
Jaedenar Hound
Jaedenar Guardian
Jaedenar Adept
Jaedenar Cultist
Entropic Beast
Entropic Horror
Xavaric
Jadefire Hellcaller
Jadefire Betrayer
Jadefire Trickster
Warpwood Moss Flayer
Warpwood Shredder
Felwood
Mishellena
Nafien
Donova Snowden
Azzleby
Winterspring
Maethrya
Felpaw Ravager
Ironbeak Hunter
Angerclaw Mauler
Zorbin Fandazzle
Sea Elemental
Sea Spray
Wave Strider
Deep Strider
Shore Strider
Rage Scar Yeti
Elder Rage Scar
Ferocious Rage Scar
Gregan Brewspewer
Rockbiter
Miblon Snarltooth
Shay Leafrunner
Northspring Harpy
Northspring Roguefeather
Northspring Slayer
Northspring Windcaller
Ratchet
Innkeeper Wiley
Kim'jael
Spitelash Myrmidon
Pilot Xiggs Fuselighter
Islen Waterseer
Liv Rizzlefix
Hol'anyee Marshal
Spraggle Frock
Young Diemetradon
Diemetradon
Fledgling Pterrordax
Pterrordax
Un'Goro Gorilla
Un'Goro Stomper
Un'Goro Thunderer
Muculent Ooze
Glutinous Ooze
Lar'korwi
Gorishi Worker
Gorishi Reaver
Gorishi Tunneler
Elder Diemetradon
Frenzied Pterrordax
Krakle
Scorching Elemental
Living Blaze
Ringo
Karna Remtravel
Tar Beast
Tar Creeper
Tar Lurker
Tar Lord
A-Me 01
U'cha
Herald Moonstalker
Raedon Duskstriker
Salfa
Jaedenar Enforcer
Jaedenar Darkweaver
Jaedenar Warlock
Jaedenar Legionnaire
Captured Arko'narin
Arko'narin
Spirit of Trey Lightforge
Jessir Moonbow
Remains of Trey Lightforge
Arei
Deadwood Den Watcher
Deadwood Avenger
Deadwood Shaman
Kernda
Meilosh
Winterfall Pathfinder
Winterfall Den Watcher
Winterfall Totemic
Gaeriyan
Angerclaw Bear
Felpaw Wolf
Felpaw Scavenger
Rakaiah
Moora
Salia
Shadow Lord Fel'dan
Toxic Horror
Winterfall Runner
Wynd Nightchaser
Jaron Stoneshaper
Everlook
Innkeeper Vizzie
Gregor Greystone
Witch Doctor Mau'ari
Izzy Coppergrab
Crazed Owlbeast
Moontouched Owlbeast
Berserk Owlbeast
Ranshalla
Royal Historian Archesonus
Dying Archaeologist
Zamael Lunthistle
Lathoric the Black
Obsidion
Black Broodling
Black Dragonspawn
Black Wyrmkin
Black Drake
Blackrock Slayer
Blackrock Warlock
Blackrock Sorcerer
Blackrock Soldier
Blackrock Worg
Slavering Ember Worg
Giant Ember Worg
Gor'tesh
Royal Factor Bathrilor
Ol' Emma
Ragged John
Lieutenant Rotimer
Lieutenant Haggerdin
Nathaniel Dumah
Flint Shadowmore
Marlene Redpath
Mulgris Deepriver
Diseased Wolf
Wandering Skeleton
Farmer Dalson
Cauldron Lord Malvinious
Jabbering Ghoul
Alchemist Arbington
Cauldron Lord Razarch
Diseased Grizzly
Plaguebat
Plaguehound Runt
Carrion Grub
Pamela Redpath
Carrion Devourer
Plaguehound
Rotting Sludge
Living Decay
Carlin Redpath
Chapel
Khaelyn Steelwing
Diseased Flayer
Gibbering Ghoul
Cannibal Ghoul
Darrowshire Spirit
Frenzied Plaguehound
Aurora Skycaller
Zaeldarr the Outcast
Mercutio Filthgorger
Skeletal Executioner
Skeletal Acolyte
Chromie
Temporal Parasite
Eastern Plaguelands
Infiltrator Hameya
Cauldron Lord Soulwrath
Kirsta Deepshadow
Scarlet Medic
Scarlet Hunter
Scarlet Mage
Scarlet Knight
Huntsman Radley
Cavalier Durgen
High Protector Lorik
Rayne
Huntsman Leopold
Rohan the Assassin
Archmage Angela Dosantos
Korfax
Astarii Starseeker
Sindrayl
Winterspring Screecher
Felnok Steelspring
Umi Rumplesnicker
Chillwind Chimaera
Rogue Ice Thistle
Ice Thistle Yeti
Winterfall Shaman
Winterfall Ursa
High Chief Winterfall
Ice Thistle Matriarch
Ice Thistle Patriarch
Fledgling Chillwind
Chillwind Ravager
Legacki
Moonglade
Talonbranch
Kelek Skykeeper
Aquementas
Quixxil
Blazerunner
Layo Starstrike
Calandrath
Beetix Ficklespragg
Windcaller Proudhorn
Geologist Larksbane
Bor Wildmane
Dredge Striker
Sand Skitterer
Stonelash Scorpid
Tortured Druid
Tortured Sentinel
Hive'Ashi Ambusher
Commander Mar'alith
Stonelash Flayer
Stonelash Pincer
Rock Stalker
Dredge Crusher
Rutgar Glyphshaper
Frankal Stonebridge
Deathclasp
Hermit Ortell
Mishta
Noggle Ficklespragg
Vish Kozus
Twilight Avenger
Twilight Stonecaller
Twilight Geolord
Twilight Master
Twilight Keeper Havunth
Twilight Keeper Mayna
Twilight Keeper Exeter
Cloud Skydancer
Umber
Brother Kristoff
Furen Longbeard
Brother Paxton
Menethil
Bink
Wynne Larson
Zzarc'Vul
Nimar the Slayer
Lyria Du Lac
Brother Wilhelm
Josephine Carson
Maximillian Crowe
Priestess Josetta
Keryn Sylvius
Magus Olvek
Conservator Ilthalaine
Young Nightsaber
Young Thistle Boar
Dirania Silvershine
Melithar Staghelm
Dellylah
Keina
Alyissia
Iverron
Tarindrella
Khardan Proudblade
Thistle Boar
Grell
Grellkin
Gilshalan Windwalker
Mardant Strongoak
Ayanna Everstride
Webwood Spider
Githyiss the Vile
Tenaron Stormgrip
Mangy Nightsaber
Janna Brightmoon
Shanda
#3595
Porthannius
Zenn Foulhoof
Nightsaber
Strigid Owl
Webwood Lurker
Webwood Venomfang
Lyreena Duskblade
Syral Bladeleaf
Athridas Bearmantle
Laurna Morninglight
Aldia
Tallonkai Swiftroot
Jeena Featherbow
#2081
Shalomon
Kyra Windblade
Jannok Breezesong
Innkeeper Keldamyr
Dolanaar
Dazalar
Kal
Corithras Moonrage
Zarrin
Nyoma
Sentinel Shaya
Denalan
Timberling
Webwood Lurkerr
Gaerolas Talvethren
Lord Melenas
Gnarlpine Mystic
Ferocitas the Dream Eater
Brannol Eaglemoon
Byancie
Moon Priestess Amara
Gnarlpine Ambusher
Sentinel Eralya Leafshadow#275683
Sentinel Arynia Cloudsbreak
Bloodfeather Harpy
Bloodfeather Rogue
Bloodfeather Sorceress
Bloodfeather Fury
Bloodfeather Wind Witch
Bloodfeather Matriarch
Mist
Hatescreech
Windmistress Gaedress
Witchmother Arysa
Ariyell Skyshadow
Vaean
Lalina Summermoon
Rellian Greenspyre
#4218
Sentinel Dalia Sunblade
Priestess A'moora
Priestess Alathea
Great Bear Spirit
#6094
Narret Shadowgrove
Lasher Sproutling
Nightsaber Stalker
Strigid Screecher
Strigid Hunter
Elder Timberling
Timberling Trampler
Timberling Mire Beast
Lady Sathrah
Sethir the Ancient
Mydrannul
Elanaria
Vorlus Vilehoof
Silvaria
Jaeana
Turian
Nessa Shadowsong
Deputy Willem
Brother Danil
Llane Beshere
Young Wolf
Marshal McBride
Eagan Peltskinner
Timber Wolf
Kobold Vermin
Daniel
Godric Rothgar
Janos Hammerknuckle
Drusilla La Salle
Kobold Worker
Khelden Bremen
Priestess Anetta
Brother Sammuel
Tordrin Sternblade#248415
Defias Thug
Kelsey Fargo#247226
Shinyfinder Narf
Kobold Laborer
Milly Osworth
Jorik Kerridan
Garrick Padfoot
Brother Neals
Falkhaan Isenstrider
Sam Sarsaparilla
Smith Argus
Corina Steele
Andrew Krighton
Marshal Dughan
William Pestle
Goldshire
Tomas
Brog Hamfist
Cylina Darkheart
Zaldimar Wefhellt
Remy "Two Times"
Nordun Steadysight
Guard Roberts
Stonetusk Boar
"Auntie" Bernice Stonefield
Ma Stonefield
Kobold Tunneler
Kobold Miner
Billy Maclure
Maybell Maclure
Joshua Maclure
Tommy Joe Stonefield
Gramma Stonefield
Goldtooth
Nimsy
Michelle Belle
Mangy Wolf
Jason Mathers
Lee Brown
Murloc
Murloc Streamrunner
Geosculptor Yip
Mother Fang
#951
Gray Forest Wolf
Young Forest Bear
Guard Thomas
Prowler
Supervisor Raelen
Rallic Finn
Sara Timberlain
Ormin Pelford
Croaky
Defias Bandit
Princess
Merell Ross#248277
Guard Parker
Deputy Feldon
Helene Peltskinner
Josephine Carson#251507
Rockhide Boar
Isaac Chan#258930
Remen Marcot
Deputy Rainer
Gruff Swiftbite
Riverpaw Runt
Riverpaw Outrunner
Hogger
Farmer Furlbrow
Verna Furlbrow
Farmer Saldean
Salma Saldean
Captain Danuvin
Quartermaster Lewis
Morgan Pestle
Gunther Weller
Lina Stover
Surena Caledon
Summoned Voidwalker
Osric Strang
Harry Burlguard
Bartleby
High Priestess Laurena
Kaita Deepforge
Monty
Deeprun Rat
Bixi Wobblebonk
Brenwyn Wintersteel
#1376
Elder Crag Boar
Vagash
Rudra Amberstill
Large Crag Boar
Cook Ghilm
Kazan Mogosh
Senator Mehr Stonehallow
Foreman Stonebrow
Dank Drizzlecut
Rockjaw Skullthumper
Rockjaw Bonesnapper
Quarrymaster Thesten
Rockjaw Ambusher
Pilot Hammerfoot
Mangeclaw
Gothor Brumn
Mountaineer Stormpike
Mountain Boar
Elder Black Bear
Forest Lurker
Mountaineer Kadrell
Grenhild Darktalon
Vidra Hearthstove
Yanni Stoutheart
Captain Rugelfuss
Mountaineer Cobbleflint
Tunnel Rat Scout
Tunnel Rat Vermin
Tunnel Rat Forager
Tunnel Rat Geomancer
Tunnel Rat Digger
Tunnel Rat Surveyor
Norric Lochthane
Nillen Andemar
Stonesplinter Trogg
Stonesplinter Scout
Stephanie Turner
Marda Weller
Catherine Leland
Sten Stoutarm
Ragged Young Wolf
Grundel Harkin
Thran Khorman
Alamar Grimm
Teo Hammerstorm
Adlin Pridedrift
Grelin Whitebeard
Frostmane Novice
Talin Keeneye
Small Crag Boar
Frostmane Troll Whelp
Nori Pridedrift
Durnan Furcutter
Thorgas Grimson
Teo Hammerstorm#257446
Grund Drokda#2756
Bromos Grummner
Snow Leopard Prowler#269075
Grik'nir the Cold
Marryk Nurribit
Solm Hargrin
Branstock Khalder
#5891
#1965
#6782
Crag Boar
Eric Brighthammer#265813
#1252
Gimrizz Shadowcog
Dannie Fizzwizzle
Tannok Frosthammer
#1226
Mountaineer Dolf
Maxan Anvol
Magis Sparkmantle
Azar Stronghammer
Ingrid Dunwald
Grif Wildheart
Gremlock Pilsnor#1699
Hogral Bakkan
Kreg Bilmn
Granis Swiftaxe
Thunderbrew Distillery
Tharek Blackstone
Grawn Thromwyn
Tognus Flintfire
#1241
Pilot Bellowfiz
Pilot Stonegear
Beldin Steelgrill
Loslor Rudge
Yarr Hammerstone
Young Black Bear
Mountaineer Gretchen#271546
Wendigo
Young Wendigo
Ice Claw Bears
#1377
#1378
Hegnar Rumbleshot
Tundra MacGrann
Keeg Gibn
Rejold Barleybrew
Marleth Barleybrew
Ice Claw Bear
Snow Leopard
Frostmane Headhunter
Jarven Thunderbrew
Father Gavin#1253
Razzle Sprysprocket
Frostmane Seer
Leper Gnome
Scarred Crag Boar
Mountaineer Barleybrew
Brock Stoneseeker
Golnir Bouldertoe
Senator Barin Redstone
Kelomir Ironhand
Nipsy
Morgan the Collector
Scout Galiaan
Tiza Battleforge
John Turner
Muiredon Battleforge
Bruegs Kindleborn#257597
Braldir Ashmantle#257808
Stonesplinter Seer
Khara Deepwater#1684
Narm Faulk
Beldruk Doombrow
Vrok Blunderblast
Daryl the Youngling
Mountain Buzzard
Xandar Goodbeard
Jern Hornhelm
Daryl Riknussun
Innkeeper Heather
Alba Fairmoon#253092
Young Fleshripper
Fleshripper
Young Goretusk
Goretusk
Defias Trapper
Defias Smuggler
Ozwin Ironsprocket#253395
Harvest Watcher
Riverpaw Gnoll
Riverpaw Scout
Murloc Raider
Murloc Coastrunner
Theridran
Manifest Clerk Philmor#268511
Laird
Cerellean Whiteclaw
Wizbang Cranktoggle
Barithras Moonshade
Tharnariun Treetender
Thistle Bear
Foreststrider Fledgling
Pygmy Tide Crawler
Young Reef Crawler
Rabid Thistle Bear
Darkshore Thresher
Lunaclaw
Gorbold Steelhand
Kurdram Stonehammer
Delfrum Flintbeard
Elisa Steelhand
Alanndarian Nightsong
Naram Longclaw
Dalmond
Thundris Windweaver
Moonstalker Runt
Asterion
Wild Grell
Vile Sprite
Deth'ryll Satyr
Young Moonkin
Raging Moonkin
Moonkin Oracle
Moonkin
Blackwood Pathfinder
Blackwood Windtalker
Sentinel Tysha Moonblade
Moonstalker
Anaya Dawnrunner
Cursed Highborne
Writhing Highborne
Wailing Highborne
Jai'vhanel
#2930
Sentinel Elissa Starbreeze
Foreststrider
Reef Crawler
Balthule Shadowstrike
Dark Strand Fanatic
Tajarri
Gilbert Gray
Elaine Trias#483
Dun Morogh Mountaineer
Mountaineer Kadrel
Magmar Fellhew
Kat Sampson
Marek Ironheart
Loch Crocolisk
Daggerfang
Bingles Blastenheimer
Elder Mountain Boar
Onu
Moonstalker Sire
Grizzled Thistle Bear
Twilight Disciple
Twilight Thug
Therylune
Prospector Remtravel
Encrusted Tide Crawler
Murkdeep
Greymist Warrior
Greymist Hunter
Greymist Coastrunner
Allyndia
Den Mother
Xabraxxis
Gelkak Gyromast
Raging Reef Crawler
Greymist Tidehunter
Greymist Oracle
Giant Foreststrider
Moonstalker Matriarch
The Threshwackonator 4100
Landria
Renzik "The Shiv"
Darcy
Chef Breanna
Lucius
Shawn
Hilary
Great Goretusk
Tarantula
Dire Condor
Redridge Mongrel
Redridge Poacher
Redridge Thrasher
Murloc Shorestriker
Murloc Minor Tidecaller
#4217
#11802
Great Cat Spirit
Avatar of Saeyleenan#272054
Larimaine Purdue
Theocritus
Black Dragon Whelp
Redridge Brute
Redridge Mystic
Kerlonian Evershade
Volcor
Liladris Moonriver
Orendil Broadleaf
Dark Strand Cultist
Dark Strand Adept
Dark Strand Enforcer
Dark Strand Excavator
Bolyun
Alenndaar Lapidaar
Sentinel Thenysil
Faldreas Goeth'Shael
Maliynn
Balir Frosthammer
Mountaineer Thalos
Hands Springsprocket
Senir Whitebeard
ANAYA DAWNRUNNER
Moonstalker;Moonstalker Runt
Moonstalker Sire;Moonstalker Matriarch
Keldric Boucher
Frast Dokner
Ironforge Mountaineer
Rockjaw Trogg
Burly Rockjaw Trogg
Rybrad Coldbank
Juvenile Snow Leopard
Golorn Frostbeard
Snow Tracker Wolf
Winter Wolf
Old Icebeard
Sludginn
Lady Moongazer
Licillin
Greymist Raider
Tunnel Rat Kobold
Mangy Mountain Boar
Grizzled Black Bear
Cliff Lurker
Daryl The Youngling
Charys Yserian
Adair Gilroy
Roberto Pupellyverbos
Foreststrider Fledgeling
Barkeep Dobbins
Harvest Golem
Defias Looter
Defias Pillager
Riverpaw Herbalist
Riverpaw Mongrel
Riverpaw Brute
Defias Knuckleduster
Defias Highwaymen
Grimbooze Thunderbrew
Defias Footpad
Taldan
Gravelflint Geomancer
Gravelflint Bonesnapper
Strider Clutchmother
Rut'theran
Felicia Gump
Dawn Brightstar
Barkeep Hann
Felicia Mane
Kzixx
Karen Taylor
Barkeep Daniels
Murloc Flesheater
Dorin Songblade
Blackrock Renegade
Lamar Veisilli
Redridge Drudger
Redridge Basher
Kimberly Hiett
Maginor Dumas]],
  titles = [[
6=La prime pour Garrick Padfoot
7=Nettoyer le camp des kobolds
9=Les champs de mort
11=Une prime pour les Gnolls rivepatte
12=La milice du peuple
15=Enquête sur la crête aux échos
18=La confrérie des voleurs
19=Tharil'zun
20=La menace des Rochenoires
21=La bataille de la Crête aux échos
22=La tourte au foie de broche-tripes
26=Une leçon à apprendre
29=L'épreuve du lac
33=Les loups derrière la frontière
34=Un invité indésirable
35=Inquiétudes supplémentaires
36=Le ragoût de la marche de l'Ouest
37=Trouver les gardes disparus
38=Le ragoût de la marche de l'Ouest
39=Remettre le rapport de Thomas
40=Péril en la rivière
45=La destinée de Rolf
47=L'échange de poussière d'or
52=Protéger la frontière
54=Rapport pour Goldshire
59=Les armures de cuir et d'étoffe
60=Les bougies de Kobolds
61=Une cargaison pour Hurlevent
62=La mine de Fondugouffre
64=Le cadeau oublié
65=La Confrérie défias
71=Faire son rapport au garde Thomas
76=La mine Veine-de-jaspe
83=Articles rouges en lin
84=Revenir voir Billy
85=Le collier perdu
86=Une tourte pour Billy
87=Dent-d'or
88=Princesse doit mourir !
89=Le pont sur le lac
91=La loi de Salomon
92=Goulash des Carmines
94=L'œil attentif
102=Patrouilles dans la marche de l'Ouest
103=Le gardien de la flamme
104=Menace sur la côte
106=Jeunes amoureux
107=Note pour William
109=Aller voir Gryan Roidemantel
111=Discuter avec Mamie
112=À la recherche du varech
114=La fuite
118=Le prix des fers
119=Le retour chez Verner
120=Un message pour Hurlevent
121=Un message pour Hurlevent
122=Les écailles de dragonnet
123=Le collecteur
124=Le hurlement des gnolls
125=Les outils perdus
126=Les collines aux hurlements
127=Criée aux poissons
129=Un repas gratuit
130=Une visite chez l'herboriste
131=Bouquet de jonquilles
132=La Confrérie défias
135=La Confrérie défias
141=La Confrérie défias
142=La Confrérie défias
147=Chasse à l'homme
150=Les braconniers murlocs
151=Pauvre Vieille Blanchette !
153=Les masques en cuir rouge
155=La Confrérie défias
163=Colline-aux-Corbeaux
164=Livraison à Sven
165=L'ermite
166=La Confrérie défias
167=Adieu mon frère…
168=À la recherche de cartes du syndicat des mineurs
174=Un œil dans les étoiles
175=Un œil dans les étoiles
176=On recherche : "Lardeur"
177=Un œil dans les étoiles
179=Tailleur chez les nains
180=On recherche : lieutenant Tripecroc
182=La caverne des trolls
183=Chasseur de sangliers
184=Titre de propriété de Froncebouille
214=Les masques rouges en soie
218=Le journal volé
224=À la défense des terres du roi
233=La distribution du courrier de la Vallée des Frigères
234=La distribution du courrier de la Vallée des Frigères
239=Au secours de la garnison du ruisseau de l'ouest !
244=Des gnolls encombrants
246=L'appréciation du danger
257=La fanfaronnade d'un chasseur
258=Le défi d'un chasseur
267=La menace trogg
272=L'épreuve du lion de mer
282=Les observations de Senir
287=Le repaire des Crins-de-givre
291=Les rapports
298=Compte rendu d'avancement des fouilles
301=Rapport à Forgefer
307=Bas les pattes !
308=Distraire Jarven
310=Bières rivales
311=Retour chez Marleth
312=La réserve volée de Tundra MacGrann
313=L'antre Gris
314=Protection du troupeau
315=La bière brune parfaite
317=Ravitailler le Crache-vapeur
318=L'éternol
319=Une faveur pour un tonneau d'éternol
320=Retour vers Claquesoufflet
353=Livraison pour Foudrepique
373=La lettre non envoyée
384=Côtes de sanglier à la bière
385=Chasse aux crocilisques
389=Bazil Thredd
399=Débuts modestes
400=Des outils pour Grillacier
413=La Brune scintillante
414=Une bière brune pour Kadrell
416=Chasse au rat
417=La revanche du pilote
418=Les boudins de Thelsamar
419=Le pilote perdu
420=Les observations de Senir
432=Ces satanés Troggs !
433=Le serviteur public
436=Les fouilles de Baguefer
456=L'Equilibre de la nature
457=L'Equilibre de la nature
458=La protectrice sylvestre
459=La protectrice sylvestre
475=Une brise étrange
476=La corruption des Pins-tordus
487=La route de Darnassus
488=Les commandements de Zenn
489=En quête de rédemption !
729=Les absences du Prospecteur
730=Des problèmes à Sombrivage ?
731=Les absences du Prospecteur
741=Les absences du Prospecteur
783=Menace intérieure
916=Le venin des Tissebois
917=L'œuf d'araignée Tissebois
918=Les graines de sylvain
919=Les pousses de sylvain
920=Les appels de Tenaron
921=La couronne de la Terre
922=Rellian Vertecime
923=Tumeurs
927=Le cœur moussu
928=La couronne de la Terre
929=La couronne de la Terre
930=Le fruit luminescent
931=Les racines flamboyantes
932=Haine folle
933=La couronne de la Terre
935=La couronne de la Terre
937=La clairière enchantée
938=Brume
940=Teldrassil
941=Une belle plante
942=Les absences du Prospecteur
944=Le Glaive du Maître
945=L'évasion de Therylune
947=La caverne aux champignons
948=Onu
949=Le camp du Marteau du crépuscule
950=La page qui rend fou
951=Les Reliques de Mathystra
952=Bosquet des Anciens
953=La Chute d'Ameth'Aran
954=Bashal'Aran
955=Bashal'Aran
956=Bashal'Aran
957=Bashal'Aran
958=Les outils des Bien-nés
959=Fuite de porto aux docks
963=Un amour éternel
965=La Tour d'Althalaxx
966=La Tour d'Althalaxx
967=La Tour d'Althalaxx
968=Les puissances d'en-bas
970=La Tour d'Althalaxx
973=La Tour d'Althalaxx
982=Océan profond, mer immense
984=Quelle est l’ampleur de la menace ?
985=Quelle est l’ampleur de la menace ?
986=Un maître perdu
991=Le nettoyage selon Raene
993=Un maître perdu
994=Évasion par la force
995=Évasion par la ruse
997=La terre de Denalan
1001=Bigobox 411
1002=Bigobox 323
1003=Bigobox 525
1007=L'ancienne statuette
1008=La grève de Zoram
1009=Ruuzel
1010=Les Cheveux de Bathran
1020=Jouvence d'Orendil
1023=Le nettoyage selon Raene
1033=Larme d'Elune
1034=Les ruines de Chimétoile
1054=Diminution de la menace
1056=Voyage au pic des Serres-Rocheuses
1070=De garde dans les Serres-Rocheuses
1093=Super-Découpeur 6000
1094=D'autres instructions
1097=La quête d'Elmore
1134=Les Ailes-fières des Serres-Rocheuses
1138=Fruit de la mer
1275=Recherches sur la corruption
1338=La mission de Foudrepique
1339=La mission du Montagnard Foudrepique
1486=Les peaux de déviants
1487=L'éradication des déviants
1598=Le Tome dérobé
1599=Les débuts
1638=L'entraînement du guerrier
1639=Bartleby le poivrot
1640=Battre Bartleby
1641=Le Tome de divinité
1642=Le Tome de divinité
1643=Le Tome de divinité
1644=Le Tome de divinité
1645=Le Tome de divinité
1646=Le Tome de divinité
1647=Le Tome de divinité
1648=Le Tome de divinité
1649=Le Tome de la bravoure
1650=Le Tome de la bravoure
1665=Tasse de Bartleby
1683=Vorlus Vilsabot
1684=Elanaria
1685=Convocation de Gakin
1688=Surena Caledon
1689=Le lien
1716=La dévoreuse d'âmes
1778=Le Tome de divinité
1779=Le Tome de divinité
1780=Le Tome de divinité
1781=Le Tome de divinité
1783=Le Tome de divinité
1784=Le Tome de divinité
1785=Le Tome de divinité
1786=Le Tome de divinité
2039=Trouvez Bingles
2040=Assaut souterrain
2078=La vengeance de Gyromast
2098=La recherche de Gyromast
2118=Terres malades
2138=Nettoyage de l'infection
2139=Espoir de Tharnariun
2158=Repos et détente
2159=Livraison pour Dolanaar
2160=Des provisions pour Tannok
2218=La voie du salut
2241=Pomme d'amour
2242=L'appel du destin
2281=Le Rendez-vous des Carmines
2282=La scierie d'Alther
2359=La Tour de Klaven
2360=Mathias et les Défias
2399=Les racines ont poussé
2438=Le Capturêve d'émeraude
2459=Ferocitas le Mangeur de rêves
2518=Les larmes de la Lune
2520=Sacrifice de Sathrah
2998=Le Tome de divinité
2999=Le Tome de divinité
3100=Lettre simple
3101=Lettre consacrée
3103=Lettre bénie
3104=Lettre glyphée
3105=Lettre contaminée
3106=Rune simple
3107=Rune consacrée
3108=Rune gravée
3109=Rune codée
3110=Rune bénie
3112=Note de service simple
3113=Note de service codée
3114=Note de service glyphée
3115=Note de service contaminée
3116=Sceau simple
3117=Sceau gravé
3119=Sceau béni
3120=Sceau verdoyant
3364=Une livraison de thé brûlant
3365=Rapporter la Tasse
3519=Un ami dans le besoin
3521=Antidote d'Iverron
3522=Antidote d'Iverron
3741=Le collier d'Hilary
3765=La dépravation au loin
3903=Milly Osworth
3904=La récolte de Milly
3905=Manifeste des vendanges
4161=Une recette kaldorei
4495=Un bon ami
4722=La tortue de mer échouée
4723=La créature marine échouée
4725=La tortue de mer échouée
4727=La tortue de mer échouée
4728=La créature marine échouée
4730=La créature marine échouée
4731=La tortue de mer échouée
4732=La tortue de mer échouée
4733=La créature marine échouée
4740=On recherche : Fondeboue !
4761=Thundris Tissevent
4762=La Bondissante
4763=La corruption des Noirbois
4811=Le cristal rouge
4812=Comme l'eau tombe en cascade
4813=Les fragments à l'intérieur
5061=Forme aquatique
5261=Eagan Tannepeau
5321=Le dormeur s'est éveillé
5541=Munitions pour Grondetrait
5545=Un sac d'embrouilles
5621=Vêtements de la lune
5622=Au service d'Elune
5623=Au service de la Lumière
5624=Vêtements de la Lumière
5625=Vêtements de la Lumière
5626=Au service de la Lumière
5627=Etoiles d'Elune
5639=Prière du désespoir
5921=Reflet-de-Lune
5923=Écouter l'appel
5925=Écouter l’appel
5929=L'esprit du Grand ours
5931=Retour à Darnassus
6001=Corps et cœur
6063=Dompter la bête
6064=Dompter la bête
6084=Dompter la bête
6085=Dompter la bête
6086=Entraîner la bête
6101=Dompter la bête
6102=Dompter la bête
6103=Entraîner la bête
6122=Le principe originel
6123=Rassembler les ingrédients du remède
6181=Un message rapide
6261=Dungar Grangodet
6281=Continuer vers Hurlevent
6285=Aller voir Lewis
6341=Le don de Teldrassil
6342=Vol vers Auberdine
6343=Retourner à Nessa
6344=Nessa Chantelombre
6387=L'honneur des étudiants
6388=Gryth Thurden
6391=Voyage vers Forgefer
6392=Retourner vers Brock
6661=Chasse au rat dans les profondeurs
6662=Mon frère, Nipsy
6981=L'Éclat luminescent
7383=La couronne de la Terre
79008=… et cette note que vous avez trouvée
86614=L’argent des vagues
86667=Enneigement
86758=Remuer le couteau dans la plaie
87288=Fourrures soyeuses de sabre-de-nuit
91733=En aval
91740=La tête de Coassie
91741=Un livre grignoté
91743=Rongeurs retors
91745=Consultant en minage
91746=La tête d’Ormepatte
91751=Des peaux de loups rugueuses
91752=Un peu de recul
91758=Suivez ce Kobold !
91772=Chut, on chasse le Kobold
91775=Restitution de livres
91777=Des livres rares
92124=Inventaire des livres
92415=N’oublie pas que je t’aime
92460=Il est temps de grandir
92461=Équilibre et harmonie
92462=Enquête sur l’infestation
92463=La reine mouche-cirrus
92464=Agitation élémentaire
92465=Des agitateurs, des provocateurs, des animaux
92466=L'appel de la terre
92468=L'appel de la terre
92469=Retour auprès de Rorian
92470=Matriarche ignoble
92471=Aetheen des Trombes -- Unlocks at 4
92472=La prochaine étape
92473=Intrusion agressive
92474=Tomber avec panache
92479=Une lettre écrite à la hâte
92481=Élève des arcanes
92482=La voie de la chasse
92483=Un foyer dans les ombres
92484=S’ouvrir aux éléments
92485=Élève de la nature
92515=Le problème avec les fièregriffes
92516=Harceleurs hippogriffes
92517=L’élément du crime
92528=Parmi les fidèles
92529=Falaath
92532=La voie du guerrier
92544=Voyous al’aketh
92550=Malheur dans les hautes-terres
92551=Fournitures volées
92553=Remplir les garde-manger
92596=L’Ordre suprême
92597=Lecture des lignes telluriques
92640=Une situation désespérée
92642=Perturbation logistique
92643=Le transfuge
92644=Des nouvelles regrettables
92645=Briser la Briseuse
92679=La dîme du sang
92682=Rendez-vous utile
92683=Poussière de voltemouche
92684=Trotteurs gloutons
92685=Les collines ont des yeux
92693=Tenir bon sans mollir
92698=Quelle est ma tâche ?
92699=Le magistère suprême
92701=Vers Valanaar
92703=Apporter la nouvelle
92709=A Grand Adventure
92727=L’érudit disparu
92741=Visiteuses indésirables
92742=Tester les puits
92744=Des branchies de Murloc
92834=Rendre au centuple
92840=Danger imminent
92849=L’érudit disparu
92850=The Manquant Scholar 2
92860=Au service de Zéphras
92880=Retour à Valanaar
92881=La requête du grand ancien
92909=La moisson des moissonneurs
93036=L’infiltration de la secte
93065=Une bataille à préparer
93159=L’étrange ermite
93160=Les richesses de la forêt
93165=La miséricorde tombe dans l’oreille d’un sourd
93172=Libérez les creux
93317=La saison des crabes
93318=AVIS DE RECHERCHE : Vulgara l’Insatiable
93319=Les pierres de vent chapardées
93320=Défense des tours
93461=Bienvenue à Shen’dar !
93552=Collecte de pierres de vent
93791=Parler à Belann
93797=La brise dans les branches
93926=Le guet occidental
93927=Une dernière demande
93948=Livraison de chevalière
93949=Les insectes ont des oreilles
93951=Sa plus belle plume
93963=À la découverte de l’Alliance
94003=Le Rempart de Briseciel
94006=The Great Ursera Esprit
94013=Dompter la bête
94050=Entraîner la bête
94373=L'appel de la terre
94374=L'appel de la terre
94375=L'appel de la terre
94413=Un affront magique
94414=Les ancres de Zéphras
94449=L'appel du feu
94465=L'appel du feu
94466=L'appel du feu
94467=L'appel du feu
94468=L'appel du feu
94484=Un silence angoissant
94485=Les larmes de la Dame
94486=Des plumes pour le bandage
94487=Indignes même dans la mort
94488=Ces liens qui nous entravent
94489=La douleur de la trahison
94490=Ripped Missive
94491=Le sort des druides
94494=L'appel de l'eau
94568=Le véritable objectif de la secte
94638=Force et clémence
94774=Divin Grâce
94792=Dompter la bête
94793=Entraîner la bête
94863=Dompter la bête
94864=Dompter la bête
94896=Un coup de main pour les réfugiés
94897=Le sort de l’être aimé
94912=Enfant de la nature
94914=Reflet-de-Lune
94947=Bienvenue sur Azeroth
94978=Dompter la bête
94979=Dompter la bête
95065=L'heure de la pêche
95161=N’oublie pas que je t’aime
95189=Écu de Lordaeron
95195=Insigne ensanglanté
95213=Poudre explosive volée
95214=Poudre explosive volée
95250=Abominables créatures
95998=Les grands espaces sauvages
95999=AVIS DE RECHERCHE : incinérateur Gar’im
96101=Les grands espaces sauvages
96390=Étouffer le mal dans l’œuf
96391=La carte souterraine
96392=Le guet de Farsen
96393=Incursion dans le Vieux Forgefer
96394=Les morts sans repos
96395=Une rancune ancestrale
96403=Précieux héritages
96408=Une visite à Dun Morogh
96606=Les grands espaces sauvages
96608=Les grands espaces sauvages
96626=Introduction au camping : la cuisine
96627=L'aventurier
96628=L'aventurier
96629=Introduction au camping : la cuisine
96630=L'aventurier
96634=Introduction au camping : la cuisine
96638=L'aventurier
96646=Introduction au camping : la cuisine
97220=La faveur de Philmor
97222=Livraison au corps de garde
97236=Crochet de Githyiss
97277=Grund et Gozwin
97914=Vers de nouveaux horizons
97921=Introduction au camping : l'herboristerie
97923=Introduction au camping : le minage
97924=Introduction au camping : le dépeçage
97926=Faire avec les moyens du bord
97963=Introduction au camping : l’alchimie
97964=Introduction au camping : la forge
97965=Introduction au camping : les premiers soins
97967=Introduction au camping : la pêche
97968=Introduction au camping : l'herboristerie
97969=Introduction au camping : le travail du cuir
97970=Introduction au camping : le minage
97971=Introduction au camping : le dépeçage
97973=Introduction au camping : la couture
97977=L’appel de la nature
97979=La déesse pourvoyeuse
98021=En route pour la colline des Sentinelles
98025=ON RECHERCHE : Jai'vhanel
98042=Rira bien qui rira le dernier
98067=Regard des Sentinelles
98285=Introduction au camping : l’ingénierie
98286=Introduction au camping : l’enchantement
98319=Sécuriser la montagne
98321=Cargaison de Flammesilex
98322=Sécuriser la montagne
98323=Sécuriser la montagne
98341=L’esprit du Grand félin du vent
98387=Barricade rochenoire
98392=Les ténèbres dans la clairière
98393=L’esprit du Grand félin
98394=L’esprit du Grand félin
98396=L’esprit du Grand félin
98397=En route vers Darnassus --
98398=L’arbre de l’Oracle
98404=L’esprit du Grand félin du vent
98407=Démonstration de force
98423=Le traité d’entente
98512=Les assassins al’aketh
98574=Note sanctifiée
98581=La rune archaïque
98731=Bénédiction de l’esprit du Grand félin
98738=Bénédiction de l’esprit du Grand félin du vent
99046=La messagère égarée
99047=Toujours en vie
99050=La bonté du Grand arbre
99073=Soulager le mal
99127=Filet sans arêtes
99128=Menace visqueuse
99129=Solution anti-Murloc
99130=Une proposition alléchante
99131=Appâter pour mieux tuer
99143=Appâts de pacotille
99158=Aube sur les montagnes
99260=L’érudit disparu]],
  sections = {
    { "F", "01-09 Zephras Isle", 1, 9, "09-13 Zephras Isle", "", [[
g2521,42.8,23.4,;a92460;n1
g2521,42.1,23.5,;t92460;n2;a92461
g2521,43.4,24.8,;a92462;n3
#l;#h;#WL1;g2521,44.2,26,40;g2521,45.2,25.9,40;g2521,46.1,25.3,40;g2521,46.8,27.8,40;g2521,45.3,28.4,40;g2521,43.8,28.4,40;g2521,42.9,27.5,40
#o;#W+;c92461,1;m4
c92462,1;m5
#LL1;c92461,1;m4
g2521,43.4,24.8,;t92462;a92463;n3
?WARRIOR;M{0.0010;x{1,0,1;r5242;g2521,43.7,24.1,;r6673;n6
g2521,43.5,24.3,20;g2521,43.8,24.1,10;g2521,43.8,24.4,5;g2521,43.7,24.2,5;g2521,43.8,24.1,5;g2521,43.8,24.3,5;g2521,43.7,24.2,5;g2521,43.8,24.2,5;g2521,43.8,24.3,8;g2521,43.8,24.1,;a94414;n7
g2521,43.8,24.1,;c94414,1;n7
g2521,43.8,24.1,;t94414;n7
?Skyborne;g2521,43.6,24.1,;a92474;n8
?Skyborne;#o;#LL2;#W+;t92461;t1;n2
?Skyborne;#WL2;g2521,42.1,23.5,;c92474,1
?Skyborne;#QL2;g2521,42.1,23.5,;t92461;t1;n2;a92464;a92481<MAGE;a92483<ROGUE;a92482<HUNTER;a92484<SHAMAN;a92532<WARRIOR;a92485<DRUID
?Skyborne;qc92474;g2521,42.1,23.5,;n2;t92474
?!Skyborne;g2521,42.1,23.5,;t92461;t1;n2;a92464;a92481<MAGE;a92483<ROGUE;a92482<HUNTER;a92532<WARRIOR;a92485<DRUID
?DRUID;g2521,41.7,23.3,;t92485;n9
?DRUID;M{0.0010;x{1,0,1;g2521,41.7,23.3,;r1126;n9
?MAGE;g2521,41.5,23.7,;t92481;n10
?MAGE;M{0.0010;x{1,0,1;g2521,41.5,23.7,;r1459;n10
?HUNTER;g2521,42.5,23.7,;t92482;n11
?ROGUE/WARRIOR;#o;e<ROGUE;e<WARRIOR;qn93552;S16635,1;qo92464;g2521,43.4,23.5,;o2131,1,<ROGUE;o1194,1,<WARRIOR;V;n12
?!WARRIOR !ROGUE !HUNTER;i159,{20<MAGE/SHAMAN/PRIEST/WARLOCK/PALADIN;S16635,1;qn93552;qa93552;g2521,42.7,24.5,;V;o159,20,<!HUNTER !SHAMAN;n13
g2521,43.4,24,;a93552;n14
#W+;g2521,43.5,23.8,7;c93552,1
?HUNTER;#o;e<HUNTER/WARRIOR;e<ROGUE;S16635,1;qo92464;g2521,43.4,23.5,;o1194,1,<HUNTER;V;n12
g2521,43.3,24.9,;a92597;n15
#W+;g2521,43.8,25.4,20;g2521,44.2,25,20;g2521,44.3,27.3,25;g2521,45.3,29.1,30;g2521,46.8,28,30;g2521,48.1,29.3,30;c93552,1
g2521,48.4,28.4,;c92463,1;m16
#o;#W+;g2521,47.4,26.4,30;g2521,46.6,24.6,30;g2521,48.3,25.7,30;g2521,47.2,23.6,30;c93552,1
g2521,47.3,21.9,;t92464;a92465;n17
#o;#WL3;c93552,1
#o;#WL3;c92465,1;m18;c92465,2;m19
#LL3;g2521,47.8,21,30;g2521,46.9,20.8,30;g2521,46.4,18.2,;c92597,1
#l;#h;#WL4;g2521,46.9,17.7,30;g2521,47.2,19,30;g2521,48.3,19.1,50;g2521,47.5,21.1,35;g2521,46.7,20.5,35;g2521,49,20.9,40;g2521,47.4,21.1,30;g2521,45.8,19.1,40;g2521,47.2,23.6,30;g2521,46.6,24.6,30
#o;#W+;c93552,1
c92465,1;m18;c92465,2;m19;c92466,1<SHAMAN
c93552,1
#LL4;x3,300,
g2521,47.3,21.9,;t92465;a92469;n17
#W+;h;H}0
?!SHAMAN;#o;#LL5;#W+;g2521,43.9,22.3,40;t93552;n14
?!SHAMAN;#h;#WL5;g2521,43.4,24,60
#QL5;g2521,43.4,24,;t93552;n14
?ROGUE;g2521,43.7,24.3,;t92483;n20
?WARRIOR;M{0.02;r6546;r6178;x{4,0,1;qo92469;g2521,43.7,24.1,;r100;r772;n6
?WARRIOR;x{4,0,1;g2521,43.7,24.1,;t92532;n6
g2521,43.4,24.8,;t92463;t3;n3
g2521,43.3,24.9,;t92597;n15
#WL6;i247840,1;r2575;U247840
#WL6;i247841,1;r2366;U247841
#WL6;i247846,1;r8613;U247846
?WARRIOR;M{0.02;r6546;r6178;x{4,0,1;qo92469;g2521,43.7,24.1,;r100;r772;n6
?WARRIOR;g2521,43.7,24.1,;t92532;n6
?SHAMAN;g2521,42.8,23.6,;t92468;n21
?HUNTER;M{0.02;x{4,0,1;g2521,42.5,23.7,;r13163;r1978;n11
#LL6;g2521,42.1,23.5,;t92469;t1;a92471;n2
?Skyborne;qc92474;g2521,42.1,23.5,;n2;t92474
?DRUID;M{0.02;x{4,0,1;g2521,41.7,23.3,;r8921;r774;n9
?MAGE;M{0.01;x{4,0,1;g2521,41.5,23.7,;r116;n10
g2521,42.8,23.6,;t92471;a92470;n22
#o;#LL7;#WL8;a92473;n23
#WL7;r2366;g2521,42.8,24.5,;o277113,1,;n13
#WL7;r2575;g2521,42.8,24.5,;o2901,1,;o277115,1,;n13
#WL7;r8613;g2521,42.8,24.5,;o7005,1,;o277114,1,;n13
#LL8;#WL7;g2521,42.8,24.5,;V;o2512,1200,<HUNTER;o159,20,<DRUID/MAGE/PRIEST/WARLOCK/PALADIN
#QL7;g2521,42.4,25.1,;a92473;n23
#o;#WL9;r2366
#o;#WL9;r2656
#o;#WL9;r8613
#l;#LL9;g2521,41,25.7,30;g2521,40.4,26.9,30;g2521,39.7,27,30;g2521,37.2,29.7,40;g2521,38.2,27.8,30;g2521,37.7,26.3,30;g2521,38.4,27.4,30;c92473,1;m24
#o;#W+;c92470,1;m25
g2521,37.5,25.6,30;g2521,37.4,24.6,30;g2521,35.9,23.3,10;g2521,35.6,26.1,;c92470,2;m26
#l;g2521,36.2,25,30;g2521,36.4,23.8,30;g2521,37.3,24.3,30;g2521,36.9,24.5,30;g2521,37.3,25.1,30;g2521,38.1,27.7,30;g2521,37.7,29.5,30;g2521,40.8,26.6,30;c92470,1;m25
#l;qc92470;S16673,1;g2521,36.5,23.7,30;g2521,35.9,23.8,30;g2521,35.7,25.7,30;s16635;n27
#o;#LL10;#W+;S16635,1;qc92470;t92470<WARRIOR/PALADIN;t1<WARRIOR/PALADIN;t92470<DRUID/SHAMAN/PRIEST/WARLOCK;t2<DRUID/SHAMAN/PRIEST/WARLOCK;t92470<MAGE;t3<MAGE;t92470<ROGUE;t4<ROGUE;t92470<HUNTER;t1<HUNTER
#WL10;S16635,1;qc92470;g2521,41.1,22.3,;k;n27
#QL10;g2521,42.8,23.6,;t92470<WARRIOR/PALADIN;t1<WARRIOR/PALADIN;t92470<DRUID/SHAMAN/PRIEST/WARLOCK;t2<DRUID/SHAMAN/PRIEST/WARLOCK;t92470<MAGE;t3<MAGE;t92470<ROGUE;t4<ROGUE;t92470<HUNTER;t1<HUNTER;a92472;a96638;n22
#o;#LL11;#W+;t92473;t1;n23
#WL11;g2521,42.8,24.5,;V
#QL11;g2521,42.4,25.1,;t92473;t1;n23
#o;#LL12;#W+;a92544;n28;U258882<WARRIOR/PALADIN;U257282<DRUID/SHAMAN/PRIEST/WARLOCK;U257283<MAGE;U257276<ROGUE;U258882<HUNTER
#WL12;g2521,38.3,30.2,100
#QL12;g2521,38.3,30.2,;a92544;n28
#o;#W+;c92544,1;m29;c92544,2;m30
#o;#LL13;#W+;g2521,37,32.9,20;c92544,3;m31
#WL13;g2521,36,33.5,50
#QL13;g2521,36,33.5,;c92544,3;m31
qo92544;g2521,35.6,33.8,
#l;#h;#WL14;g2521,35.3,34.2,30;g2521,36.3,31.6,40;g2521,37.3,32.9,40;g2521,37.2,34.7,40;g2521,38.1,35,40
#l;g2521,35.3,34.2,30;g2521,36.3,31.6,40;g2521,37.3,32.9,40;g2521,37.2,34.7,40;g2521,38.1,35,40;c92544,1;m29;c92544,2;m30
#LL14;x5,1740,
g2521,38.3,30.2,;t92544;n28
#h;#WL15;U255663
#h;#LL16;#WL17;qo92472;t92472;n32
#WL16;o5469,8,;o6889,3,;m33
?!ROGUE !WARRIOR;#LL17;#WL16;g2521,44.7,45.5,;V
?ROGUE/WARRIOR;#LL17;#WL16;g2521,44.7,45.2,10;g2521,44.8,45,;V;n34
#QL16;qo92472;g2521,45.7,45.5,;t92472;n32
g2521,45.7,45.5,;a93461;n32
?MAGE;M{0.02;x{6,0,1;g2521,45.1,45.9,;r143;r2136;n10
g2521,45,46.5,;c93461,1;a92596;n35
g2521,45,46.5,;c92596,1
g2521,45,46.4,;t92596;a94413;n35
?ROGUE;M{0.02;r1777;x{6,0,1;g2521,43.2,43.3,;r1757;r1776;n36
?ROGUE;M{0.01;x{6,0,1;g2521,43.2,43.3,;r1757;n36
g2521,43,43.2,;c93461,2;n37
S16624,1;g2521,43,43.2,;B38;b16624;n37
?WARRIOR;M{0.01;x{6,0,1;g2521,45,45.1,;r3127;n39
?DRUID;M{0.02;x{6,0,1;g2521,45.1,45.3,25;g2521,45.2,44.2,;r467;r5177;n40
?HUNTER;M{0.02;x{6,0,1;g2521,45.1,45.3,25;g2521,45.3,44.2,;r3044;r1130;n41
g2521,45.7,45.5,;t93461;a92517;n32
?WARRIOR;M{0.01;x{6,0,1;g2521,45,45.1,;r3127;n39
?HUNTER;M{0.02;x{6,0,1;g2521,45.3,44.2,;r3044;r1130;n41
?DRUID;M{0.02;x{6,0,1;g2521,45.2,44.2,;r467;r5177;n40
?MAGE;M{0.02;x{6,0,1;g2521,45.1,45.9,;r143;r2136;n10
?DRUID/PRIEST/WARLOCK/MAGE;M{0.0125;qn93319,92516;qa93319;qa92516;S16624,1;g2521,44.7,45.5,;o1179,5,
g2521,44.5,45,;a93319;a92516;n42
g2521,44.7,44.5,;a92515;n43
g2521,44.9,44.2,;a93951;n44
?SHAMAN;#o;M{0.0504;qo92517;qC92517;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n45
?HUNTER;#o;M{0.0285;e;qo92517;qC92517;S16624,1;g2521,44.8,44.2,;o2506,1,;n45
?WARRIOR/PALADIN;#o;M{0.0701;e;qo92517;qC92517;S16624,1;g2521,44.8,44.2,;o2493,1,;n45
?ROGUE;#o;M{0.0536;e;qo92517;qC92517;S16624,1;g2521,44.8,44.2,;o2488,1,;n45
g2521,43.9,43.8,;a92553;n46
qc92553;qo92517;qC92517;S16624,1;g2521,43.9,43.8,;t92553;n46
M{0.01;qd92553;qo92517;qC92517;i6889,1;S16624,1;g2521,43.9,43.8,;r2550;n46
qd92553;qo92517;qC92517;r2550;i6889,1;S16624,1;g2521,43.9,43.9,
qo92553;qC92553;qo92517;qC92517;r2550;i6888,{1;i6889,1;S16624,1;g2521,43.9,43.9,
qo92553;qC92553;qo92517;qC92517;i6889,}3;r2550;S16624,1;g2521,43.9,43.9,
?ROGUE;M{0.02;r1777;x{6,0,1;g2521,43.2,43.3,;r1757;r1776;n36
?ROGUE;M{0.01;x{6,0,1;g2521,43.2,43.3,;r1757;n36
#o;#WL18;c92515,1;m47
#o;#WL18;c92553,2;c92553,1;m33
#o;#WL19;c92517,1;c93319,1;m48
#o;#LL18;#W+;c92517,2;m49
#WL18;g2521,48.8,36.4,10;g2521,49.4,35.8,15;g2521,49.5,34.3,70
#W+;#QL18;qo92517;S16674,1;g2521,50.6,33.5,20
#LL19;#QL18;g2521,49.8,36,20;g2521,50,35.2,20;g2521,49.6,34.3,20;g2521,50.4,33.5,30;g2521,50.7,34.2,;c92517,2;m49
#o;#WL20;c92553,2;c92553,1;m33
#o;#WL20;c92515,1;m47
#l;#LL20;g2521,50.3,33.4,25;g2521,49.7,34,25;g2521,49.6,34.7,25;g2521,49.9,35.2,25;g2521,49.8,36,25;g2521,49.3,35.9,25;g2521,48.8,36.5,25;g2521,49.4,38.7,40;g2521,48,38.4,40;g2521,47.8,36.2,40;g2521,48.9,36.4,40;c92517,1;c93319,1;m48
#o;#WL21;c92553,2;c92553,1;m33
#o;#WL21;c92515,1;m47
#LL21;qo94413;qC94413;g2521,43.9,43.9,;V;o2678,5,;n46
g2521,43.9,43.8,;r2550;n46
qc92553;qo94413;qC94413;S16624,1;g2521,43.9,43.8,;t92553;n46
qd92553;qo94413;qC94413;r2550;i6889,1;g2521,43.9,43.9,
qo92553;qC92553;qo94413;qC94413;r2550;i6888,{1;i6889,1;S16624,1;g2521,43.9,43.9,
qo92553;qC92553;qo94413;qC94413;i6889,}3;r2550;S16624,1;g2521,43.9,43.9,
?ROGUE;M{0.02;r1777;x{6,0,1;g2521,43.2,43.3,;r1757;r1776;n36
?HUNTER;#o;M{0.0285;qo96638;e;S16624,1;g2521,44.8,44.2,;o2506,1,;n45
?WARRIOR/PALADIN;#o;M{0.0701;e;qo96638;S16624,1;g2521,44.8,44.2,;o2493,1,;n45
?ROGUE;#o;M{0.0536;e;qo96638;S16624,1;g2521,44.8,44.2,;o2488,1,;n45
?SHAMAN;#o;M{0.0504;qo96638;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n45
?ROGUE/WARRIOR/PALADIN/SHAMAN;#o;i2835,1;g2521,44.9,44.4,;r2018;n50
?ROGUE/WARRIOR/PALADIN/SHAMAN;#o;#W+;i2835,1;r2018
?ROGUE/WARRIOR/PALADIN/SHAMAN;#o;#WL22;r2018
g2521,44.5,45,;n42;t93319
?SHAMAN;#o;M{0.0504;qo96638;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n45
S16624,1;qo96638;g2521,44.7,45.5,;V;o2946,1,<ROGUE/WARRIOR;n51
?WARRIOR;M{0.01;x{6,0,1;g2521,45,45.1,;r3127;n39
?HUNTER;M{0.02;x{6,0,1;g2521,45.3,44.2,;r3044;r1130;n41
?DRUID;M{0.02;x{6,0,1;g2521,45.2,44.2,;r467;r5177;n40
?MAGE;M{0.03;x{6,0,1;g2521,45.1,45.9,;r143;r2136;r1296017;n10
g2521,43.4,45.9,;a93318;n52
g2521,43.1,46.3,;i2589,5;M{0.01;r3273;n53
?ROGUE/WARRIOR;g2521,43.1,46.3,;M{0.01;r3273;n53
#LL22;g2521,41.7,44.8,;t96638;n54;a96101
g2521,41.7,44.8,;c96101,1
r3273;i2589,1;r2550;i2672,1;c96101,2
r3273;i2589,1;c96101,2
r2550;i2672,1;c96101,2
c96101,2
c96101,2
r3273;i2589,1;r2550;i2672,1;c96101,2
r3273;i2589,1;c96101,2
r2550;i2672,1;c96101,2
c96101,2
g2521,41.7,44.8,;t96101;n54
S16624,1;r2575;g2521,41.7,44.8,;a97970;n54
S16624,1;r8613;g2521,41.7,44.8,;a97971;n54
S16624,1;g2521,41.7,44.8,;a96646;n54
S16624,1;r2366;g2521,41.7,44.8,;a97968;n54
S16624,1;r3273;g2521,41.7,44.8,;a97965;n54
S16624,1;r7620;g2521,41.7,44.8,;a97967;n54
S16624,1;r2259;g2521,41.7,44.8,;a97963;n54
S16624,1;r2018;g2521,41.7,44.8,;a97964;n54
S16624,1;r3908;g2521,41.7,44.8,;a97973;n54
S16624,1;r7411;g2521,41.7,44.8,;a98286;n54
r2108;S16624,1;g2521,41.7,44.8,;a97969;n54
#o;#WL23;c92515,1;m47
#o;#WL23;c92553,2;c92553,1;m33
#o;#W+;c94413,1;m55
qo94413;qC94413;g2521,39,47.4,
#l;g2521,38,46.9,40;g2521,38.8,48.7,40;g2521,39,47.2,40;c94413,1;m55
qo92516;qC92516;S16623,1;g2521,36.4,50.9,
#l;#h;#WL23;g2521,36.4,50.9,40;g2521,35.2,51.1,35;g2521,34.1,51.6,45;g2521,34.5,52.8,45;g2521,35.1,54.1,38;g2521,35.9,53,40;g2521,36,54.3,40;g2521,35.7,55.6,40;g2521,35.6,57.3,30;g2521,34.6,57.1,35;g2521,35.5,58.1,40;g2521,36.6,58.6,40;g2521,37.1,56.6,40;g2521,38.6,56.9,40;g2521,39.9,57.6,40;g2521,39.1,55.9,40;g2521,33.1,54.7,40;g2521,34.7,52.7,40;g2521,34.2,51.2,40
#o;#W+;c92516,1;m56;c92516,2;m57;c92516,3;m58
c93951,1
#LL23;c92516,1;m56;c92516,2;m57;c92516,3;m58
#o;#WL24;c92553,2;c92553,1;m33
#o;#WL24;c92515,1;m47
#LL24;g2521,43.1,51,15;g2521,43,51.8,15;g2521,42.8,52.7,;c93318,1;m59
#o;#WL25;c92553,2;c92553,1;m33
#o;#WL25;c92515,1;m47
qc92516;r3273;i2589,1;g2521,43.1,46.3,;c97965,1
r3273;qc97965;qc92516;g2521,43.1,46.3,;t97965;n53
r7411;qc98286;qc92516;g2521,43.2,43.2,;t98286;n60
r8613;qc97971;qc92516;g2521,43.3,43.4,;t97971;n61
qc92516;qc92553;g2521,43.9,43.8,;V;o2678,5,;n46
qc92516;qc92553;g2521,43.9,43.8,;t92553;n46
r2550;qc96646;qc92516;g2521,43.9,43.8,;t96646;n46
qd92553;qc92516;r2550;i6889,1;g2521,43.9,43.9,
qo92553;qC92553;qc92516;r2550;i6888,{1;i6889,1;g2521,43.9,43.9,
qo92553;qc92516;r2550;i6889,}3;g2521,43.9,43.9,
r2259;qc97963;qc92516;g2521,43.7,43.4,;t97963;n62
#LL25;g2521,44.9,44.2,;n44;t93951
r3908;qc97973;qc92516;g2521,44.9,44.2,;t97973;n44
r2018;qc97964;qc92516;g2521,44.9,44.4,;t97964;n50
r2575;qc97970;qc92516;g2521,44.8,44.6,;t97970;n63
qc92515;qa92516;g2521,44.7,44.5,;n43;t92515
r2108;qc97969;qc92516;g2521,44.7,44.5,;t97969;n43
g2521,44.5,45,;n42;t92516;t93319
?SHAMAN/DRUID;#o;M{0.0504;qd92516;qd93319;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n45
?WARRIOR;M{0.05;S16624,1;r7372;r8198;x{8,0,1;g2521,45,45.1,;r284;r1715;r6343;n39
qc93318;g2521,45.2,45.2,;n64;t93318;t1
?DRUID;M{0.04;S16624,1;x{8,0,1;g2521,45.2,44.2,;r339;r5186;n40
?HUNTER;M{0.04;x{8,0,1;g2521,45.3,44.2,;r5116;r3127;r14260;n41
g2521,45.7,45.5,;n32;t92517;t3;a93036
g2521,44.8,45.5,;n65;t93036;a92529
S16624,1;qo94413;g2521,44.7,45.5,;V;n51
qo92529;S16624,1;g2521,44.8,45.5,;n65
?SHAMAN/DRUID;#o;M{0.0504;e;e;g2521,44.8,44.2,;o2495,1,;n45
?MAGE;M{0.06;x{8,0,1;g2521,45.1,45.9,;r5143;r205;r118;n66
?MAGE;M{0.02;x{8,0,1;g2521,45.1,45.9,;r5143;n66
g2521,45,46.4,;t94413;n35
r7620;qc97967;S16624,1;g2521,45,48.5,;t97967;n67
#o;#WL26;c92553,2;c92553,1;m33
#o;#WL27;c92515,1;m47
qo92529;S16624,1;g2521,45.4,53.5,25;g2521,46.9,56.2,
g2521,45.4,53.5,20;g2521,46.9,56.2,;n68;t92529;a92528;U2454<WARRIOR/ROGUE
qo92528;S16636,1;g2521,46.9,56.2,;n65
#o;#LL28;#W+;g2521,48.7,53.9,10;g2521,49.1,53.5,10;g2521,48.8,53.7,10;c92528,1
#WL28;g2521,48.9,53.9,
#QL28;g2521,48.6,54.7,30;g2521,46.4,51.3,30;c92528,1
?ROGUE;M{0.04;qa92528;x{8,0,1;g2521,44.4,46.7,30;g2521,43.1,43.3,;r5277;r6760;n36
g2521,44.4,46.7,30<!ROGUE;g2521,44.5,46,30<!ROGUE;g2521,44.9,46.9,30<!ROGUE;g2521,45.2,46.6,30<!ROGUE;g2521,45,46.2,15<!ROGUE;g2521,45.7,45.5,;t92528<MAGE/DRUID/SHAMAN/PRIEST/WARLOCK;t1<MAGE/DRUID/SHAMAN/PRIEST/WARLOCK;t92528<WARRIOR/ROGUE/PALADIN;t2<WARRIOR/ROGUE/PALADIN;t92528<HUNTER;t3<HUNTER;a92550;a93926;n32
g2521,45.2,45.2,;a92551;n64;U257332<MAGE/PRIEST/WARLOCK;U257333<WARRIOR/ROGUE/PALADIN;U273877<HUNTER
r7620;qo93926;qc97967;g2521,45,48.5,;t97967;n67
qo93926;S16624,1;g2521,45.4,46.8,20;g2521,44,50,
qo93926;S16624,1;g2521,45.4,46.8,20;g2521,44,50,30;g2521,43,49.9,;s17674
#o;#LL29;#W+;qo93926;qC93926;S17674,1;c93926,1
#WL29;qo93926;qC93926;S17674,1;g2521,40.2,63.8,;k;n27
#QL29;g2521,42.3,62,;c93926,1;n69
g2521,42.3,62,;t93926;a93927;n69
g2521,42.4,62.1,;c93927,1
g2521,41,64.1,;c93927,4
g2521,41.1,64.1,;c93927,3
#LL27;g2521,40.9,64.2,4;g2521,41.1,64,4;g2521,41.1,64.3,4;g2521,41,64.2,4;g2521,41,64,4;g2521,41.1,64.3,4;g2521,40.9,64.2,4;g2521,41.1,64.4,;c93927,2;m70
S17674,1;qo92551;qC92551;g2521,50.3,57,
#o;#WL30;c92550,1;c92551,1;m71
#o;#WL30;c92553,2;c92553,1;m33
#o;#WL30;c92515,1;m47
#LL30;qC92550;qo92550;g2521,45.5,58.7,30;g2521,48.4,58.5,
#o;#WL31;c92515,1;m47
#o;#WL31;c92550,2;m72
#o;#WL31;c92550,1;c92551,1;m71
#LL31;g2521,49.8,57.3,15;g2521,49.9,56.5,20;g2521,50.4,56.9,;c92550,3;m73
#l;#h;#WL26;g2521,49.9,56.5,25;g2521,49.6,54.7,25;g2521,49.1,53.5,15;g2521,47.6,54.1,30;g2521,49.8,57.2,25;g2521,49.5,56.2,35;g2521,49.9,57,35;g2521,50.4,56.9,25
#o;#W+;c92550,2;m72
c92550,1;c92551,1;m71
#LL26;c92550,2;m72
#l;g2521,49.9,56.5,25;g2521,49.6,54.7,25;g2521,49.1,53.5,15;g2521,47.6,54.1,30;g2521,49.8,57.2,25;g2521,49.5,56.2,35;g2521,49.9,57,35;g2521,50.4,56.9,25;x8,4400,
#l;#h;#WL32;g2521,47.3,51.7,35;g2521,45.9,53.9,35;g2521,42.6,49.1,35;g2521,41.4,53.1,35;g2521,39.8,56.4,35;g2521,40.9,50.6,35;g2521,37.6,43.2,40;g2521,40,41.4,40
#o;#W+;c92553,2;c92553,1;m33
c92515,1;m47
#LL32;c92553,2;c92553,1;m33
qc92553;g2521,43.9,43.8,;t92553;n46
qc92550;g2521,43.9,43.9,;V;n46
r2550;qc96646;qc92550;g2521,43.9,43.8,;t96646;n46
qd92553;qc92550;i6889,1;r2550;g2521,43.9,43.9,
r8613;qc97971;qc92550;g2521,43.3,43.4,;t97971;n61
r7411;qc98286;qc92550;g2521,43.2,43.2,;t98286;n60
r3273;i2589,1;g2521,43.1,46.3,;c97965,1
r3273;qc97965;qc92550;g2521,43.1,46.3,;t97965;n53
r2259;qc97963;qc92550;g2521,43.7,43.4,;t97963;n62
r3908;qc97973;qc92550;g2521,44.9,44.2,;t97973;n44
r2018;qc97964;qc92550;g2521,44.9,44.4,;t97964;n50
r2575;qc97970;qc92550;g2521,44.8,44.6,;t97970;n63
qc92515;g2521,44.7,44.5,;n43;t92515
r2108;qc97969;qc92550;g2521,44.7,44.5,;t97969;n43
S16624,1;qc92550;g2521,44.7,45.5,;V;o2515,1000,<HUNTER;n51
#LL15;g2521,45.2,45.2,;t92551;n64
g2521,45.7,45.5,;t92550;t3;t93927;a92701;a93948;n32]] },
    { "F", "09-13 Zephras Isle", 9, 13, "13-15 Westfall<!HUNTER;14-16 Darkshore<HUNTER", "", [[
#o;qa92550,93927
#h;#WL1;U255663
g2521,45.7,45.5,;a92701;a93948;n32
#h;#WL1;U255663
qa93948;qn93317;S16624,1;g2521,49.4,58.8,
r7620;qc97967;qc92550;g2521,45,48.5,;t97967;n67
qo93948;qn93317;S16638,0;g2521,49.4,58.8,;s16626
S16626,1;qo93948;qn93317;g2521,55,68.1,;k;n27
?HUNTER;#o;x{9,0,1;M{0.1345;qn92679;qa92679;e;g2521,59.4,75.7,;o277110,1,;V;n74
?HUNTER;#o;#WL2;x{9,0,1;i277110,1;U277110
?WARRIOR/PALADIN;#o;x{9,0,1;M{0.2151;qn92679;qa92679;e;g2521,59.4,75.7,;o277106,1,;V;n74
?WARRIOR/PALADIN;#o;#WL2;x{9,0,1;i277106,1;U277106
?SHAMAN/DRUID;#o;x{9,0,1;M{0.2176;qn92679;qa92679;e;g2521,59.4,75.7,;o277109,1,;n74
?SHAMAN/DRUID;#o;#WL2;x{9,0,1;i277109,1;U277109
?ROGUE;#o;x{9,0,1;M{0.1727;qn92679;qa92679;e;g2521,59.4,75.7,;o277107,1,;V;n74
?ROGUE;#o;#WL2;x{9,0,1;i277107,1;U277107
g2521,60.6,73.2,10;g2521,60.6,72.7,;n75;a93317
qo93948;n76;b16638;B77;g2521,62.2,72.6,
#o;#LL3;#W+;g2521,62,72.8,10;n78;a92679
#WL3;g2521,62.1,73.3,20
#QL3;g2521,62.1,73.3,;n78;a92679
#o;#WL4;qn93949
qn94484;S16638,1;qa93948;g2521,63.3,73.7,15;g2521,64,75.1,25
g2521,64,75.1,;a94484;n79
#o;#LL5;#W+;t93948;n80
#WL5;g2521,65.9,76.4,5;g2521,66.5,76.8,5;g2521,66.4,76.6,5;g2521,66.4,76.8,5;g2521,66.3,77.1,5;g2521,66,76.6,8;g2521,66.2,76.2,8;g2521,66.4,76.4,5
#LL2;#QL5;g2521,66.2,76.5,;t93948;n80
#LL4;g2521,66.2,76.7,;t92701;a92699;a93949;n81
qo92699;g2521,66.5,76.7,10;g2521,66.6,79.9,
#WL6;c93949,1;m82
g2521,66.6,79.9,;t92699;n83
g2521,66.3,79.9,;a92727;n84
#LL6;g2521,66.3,79.5,;a92741;n85
qo92727;S16638,1;g2521,67.4,80.5,;s16626
S16626,1;qo92727;g2521,55,68.1,;k;n27
g2521,53.3,72.2,;t92727;a92849;n86;m87
#LL7;g2521,51.1,67.1,30;g2521,51.2,66.6,30;g2521,49.9,66.4,30;g2521,49.8,65.9,30;g2521,50.7,65.4,;c92849,1
S16672,1;qo92849;qC92849;g2521,50.7,65.4,;n88
g2521,50.7,66.4,20;g2521,52,66.7,15;g2521,51.4,66.2,15;g2521,51,67.2,15;g2521,51.5,69.2,35;g2521,52.1,69.4,;c92849,2;m89;n90
g2521,52.1,69.4,;n91;t92849;a92850
qo92850;qC92850;g2521,51.4,68.9,15;g2521,52,65.5,130
qo92850;qC92850;S16672,1;g2521,52.5,66,30;g2521,52.5,66,
g2521,52,65.5,;c92850,1;m92
qc92850;S16672,1;g2521,51.8,66.3,30;g2521,51,66.7,20;g2521,51.2,67.5,20;g2521,51.3,69,25
#WL8;c93317,1;m93
#LL8;g2521,46.7,81.9,;c92679,1;n94
g2521,46.7,81.9,;t92679;a92682;a92684;a92683;n94
g2521,46.3,78,;c92682,1;c92682,2;m95
#o;#WL9;c92684,1;m87
#o;#WL9;c92683,1;m96;U253666
#l;#LL9;g2521,49.1,78.4,12;g2521,48.6,78.4,12;a92698;n97
#l;#h;#WL10;g2521,50,77.7,40;g2521,51.3,80.6,40;g2521,50.9,83.3,40;g2521,50.4,83.7,40;g2521,49.2,81.8,40
#o;#W+;c92684,1;m87
c92683,1;m96;U253666
#LL10;c92684,1;m87
#l;g2521,46.7,81.9,40;g2521,47.5,78.5,40;t92682;t92684;t3;t92698;t92683;a92685;n94
qo92685;qC92685;S16663,1;g2521,45.7,80.9,
#LL11;#W+;c92685,1;m98;U263329<ROGUE
#WL11;g2521,44.8,74.4,30
#l;#QL11;g2521,45.6,72.4,35;g2521,43.6,75,35;c92685,1;m98
#l;g2521,45.6,72.4,35;g2521,43.6,75,35;x10,0,
#W+;t92685;a92693;n94
qo92685;g2521,43.8,75.5,30;g2521,44.1,76.2,15;g2521,47.5,78.5,
#l;g2521,46.7,81.9,30;g2521,47.5,78.5,30;t92685;a92693;n94
g2521,46.7,81.9,;c92693,1;n94
g2521,47.5,78.4,;c92693,2;U279981
g2521,47.5,78.4,;t92693;a92703;n94
qa92703;S16638,0;h;H}0
qa92703;V;o1179,20,<MAGE/DRUID/PRIEST/WARLOCK/PALADIN/HUNTER;o4604,5,<HUNTER;n76;g2521,62.2,72.6,
qc92703;g2521,61.9,72.8,10;g2521,62,73.1,8;g2521,62.1,73.3,;t92703<WARRIOR/SHAMAN/PALADIN;t1<WARRIOR/SHAMAN/PALADIN;t92703<DRUID/PRIEST;t2<DRUID/PRIEST;t92703<ROGUE;t3<ROGUE;t92703<HUNTER/MAGE/WARLOCK;n78
#WL12;U263312<WARRIOR/SHAMAN/PALADIN;U263314<DRUID/PRIEST;U263313<ROGUE
#WL13;c93949,1;m82
?MAGE;g2521,62.9,77.3,;n99;a93791;t93791;a93797
?WARRIOR;g2521,59.9,72.9,;n100;a94003
?WARRIOR;M{0.12;x{10,0,1;g2521,59.5,73.3,25;g2521,59.9,72.9,;r6546;r2687;n100
?WARRIOR/PALADIN;#o;x{9,0,1;M{0.2151;qa98512;e;g2521,59.4,75.7,;o277106,1,;V;n74
?WARRIOR/PALADIN;#o;#WL12;x{9,0,1;i277106,1;U277106
?SHAMAN/DRUID;#o;x{9,0,1;M{0.2176;qa98512;e;g2521,59.4,75.7,;o277109,1,;V<DRUID;n74
?SHAMAN/DRUID;#o;#WL12;x{9,0,1;i277109,1;U277109
?ROGUE;M{0.09;r6774;r8696;x{10,0,1;g2521,59.5,73.3,30;g2521,59.9,72.5,;r674;r5171;r2983;n101
?ROGUE;#o;x{9,0,1;M{0.1727;qa98512;e;g2521,59.4,75.7,;o277107,1,;V;n74
?ROGUE;#o;#WL12;x{9,0,1;i277107,1;U277107
?HUNTER;g2521,59.5,73.3,25;g2521,59.6,72.6,;a94978;n102
?HUNTER;M{0.08;x{10,0,1;g2521,59.6,72.6,;r13165;r13549;n102
?HUNTER;#o;x{9,0,1;M{0.1345;qa98512;e;g2521,59.4,75.7,;o277110,1,;V;n74
?HUNTER;#o;#WL12;x{9,0,1;i277110,1;U277110
?DRUID;#W+;x{10,0,1;S16638,1;qn94006;qa94006;g2521,63.3,73.7,15;g2521,64,75.1,25
?DRUID;x{10,0,1;g2521,64,75.1,;a94006;n79
?DRUID;M{0.12;x{10,0,1;g2521,64,75.1,;r16689;r1058;r5232;r8924;n79
?MAGE;M{0.08;x{10,0,1;g2521,65.9,80.6,;r168;r122;r5504;r5505;n103
#LL13;g2521,66.2,79.9,;t92850;a99260;n91;U263313<ROGUE;U263329<ROGUE
#WL12;S16638,1;c93949,1;m82
#LL12;g2521,66.6,79.9,;n83;t99260;a92840
?!HUNTER;#WL14;c93317,1;m93
?HUNTER;#WL14;g2521,51.6,71.3,40;g2521,50.9,69.5,40;U267272;c94978,1;m93
#o;#LL14;#W+;g2521,50.1,73,30;g2521,48.8,73.5,30;g2521,47.2,72.3,30;g2521,46.5,71.7,30;c92840,1;U254584;m104;m105
#WL14;g2521,46.5,70.3,30
#l;#QL14;g2521,47.8,70,20;g2521,47.3,68.7,30;g2521,48.2,69,20;g2521,48.7,69.1,20;g2521,48.1,70.2,20;c92840,1;U254584;m104;m105
?MAGE;g2521,48.6,67.8,;c93797,1
qc92840;qc94978<HUNTER;S16638,0;S16626,0;g2521,49.5,70.1,30;g2521,52.4,70.2,
?HUNTER;qo94978;qC94978;g2521,49.5,65.1,40;g2521,50.1,67.4,40;g2521,51,69.5,40;g2521,52,71.7,40;g2521,51.8,73,40;g2521,52.8,75.8,40;U267272;c94978,1;m93
?HUNTER;qc94978;qc92840;S16638,0;S16626,0;g2521,50.6,68.2,30;g2521,52.7,71.1,
?HUNTER/MAGE;#WL15;c93949,1;m82
?HUNTER;g2521,59.6,72.6,;t94978;a94979;n102
?HUNTER;#l;g2521,60.9,69.4,35;g2521,58.3,68.5,35;g2521,53.8,72.2,35;U267298;c94979,1;m87
?HUNTER;g2521,59.6,72.6,;t94979;a94013;n102
?HUNTER;r2366;qc97968;g2521,57.9,75.5,;t97968;n106
?HUNTER;#LL15;qo94013;qC94013;S16638,1;g2521,57.1,74.5,;s16626
?HUNTER;#l;g2521,54.2,75,40;g2521,53.5,80.9,40;g2521,52.6,77.8,40;g2521,61.9,68.8,35;g2521,59.5,64.8,35;g2521,57,67.7,35;g2521,54.3,75.1,35;g2521,51.9,80.5,35;g2521,52.9,81.5,35;U264163;c94013,1;m107;m108
?HUNTER;#W+;c93949,1;m82
?HUNTER;g2521,59.6,72.6,;t94013;a94050;n102
?HUNTER;g2521,59.6,72.5,;t94050;n109
?HUNTER;x{10,0,1;g2521,59.6,72.5,;r4195;r24547;n109
?HUNTER;#s;g2521,60.9,69.4,35;g2521,58.3,68.5,35;g2521,53.8,72.2,35;r2981;m93
?MAGE;#LL15;g2521,62.9,77.4,;t93797;n99
?MAGE;#l;g2521,62.7,77.8,15;g2521,63.1,77.3,20;g2521,62.7,76.6,25;g2521,62.2,75.1,30;g2521,63,74.5,30;g2521,63.7,76.1,30;g2521,64.2,78.2,30;g2521,63.2,79.2,30;g2521,64.4,80.7,30;c93949,1;m82
?!HUNTER;r2366;qc97968;g2521,57.9,75.5,;t97968;n106
?!MAGE/!HUNTER;#l;g2521,58.9,75.5,30;g2521,59,76.3,30;g2521,59.8,75.7,30;g2521,61.4,74.8,40;g2521,62.6,76.1,40;g2521,63.1,77.6,20;g2521,62.7,77.8,15;g2521,63.1,77.3,15;g2521,63,76.9,15;g2521,63.8,78,30;g2521,63.2,79,30;g2521,65.4,78.5,40;c93949,1;m82
qo92840;g2521,65.5,80.3,;V;n110
g2521,66.6,79.9,;t92840;a92834;a92860;n83
qa93320;g2521,66.6,79.9,;a92709;n83
#o;#LL16;#W+;t92860;t93949;a93320;n81;U263404<HUNTER
#WL16;g2521,65.7,79.3,30;g2521,65,77.1,30;g2521,65.9,76.4,8;g2521,66.5,76.8,5;g2521,66.4,76.6,5;g2521,66.4,76.8,5;g2521,66.3,77.1,5;g2521,66,76.6,8;g2521,66.2,76.2,8;g2521,66.4,76.4,5
#QL16;g2521,66.2,76.7,;t92860;t93949;a93320;n81
?!DRUID;qn94896;qo93320;S16638,1;g2521,66.5,76.6,10;g2521,65.4,71.8,
g2521,66,74.3,;a94896;a94897;n111
?!DRUID;qo94897;qo93320;g2521,64,74.1,
#W+;c92834,1;m112;m113;m114;m115
g2521,63.6,73.6,25;g2521,64.4,73.2,30;g2521,65.4,71.8,30;g2521,65.8,68.4,30;g2521,69.6,67.1,;t93320<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t93320<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t93320<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;a92642;a92645;n116
?!DRUID;#WL17;c92834,1;m113;m114;m115
?!DRUID;#o;#WL17;c92642,1;m112;c92642,2;m113
?!DRUID;#LL17;g2521,65.7,65.6,30;g2521,65.8,65,15;g2521,65.6,65.6,;c92645,1;m117
?!DRUID;#W+;c92834,1;m113;m114;m115
?!DRUID;#l;g2521,65.3,65.8,40;g2521,65.4,64.5,40;g2521,64.5,66.1,40;g2521,64.7,67.7,40;g2521,66.6,67.5,40;c92642,1;m112;c92642,2;m113;m114;m115
?DRUID;qo92834;S17675,1;g2521,69,65.9,20;g2521,69.8,61.7,
?DRUID;g2521,69.8,61.6,;n118;t94006;a94638
?DRUID;S16593,1;qo92645;g2521,69.1,62,
?DRUID;#WL18;c92834,1;m113;m114;m115
?DRUID;#o;#WL18;c92642,1;m112;c92642,2;m113;m114;m115
?DRUID;#o;#LL19;#W+;c92645,1;m117
?DRUID;#WL19;g2521,67.4,63.3,15
?DRUID;#LL18;#QL19;g2521,65.3,65.3,20;g2521,65.6,65.6,;c92645,1;m117
?DRUID;#W+;c92834,1;m113;m114;m115
?DRUID;#l;g2521,65.3,65.8,40;g2521,65.4,64.5,40;g2521,64.5,66.1,40;g2521,64.7,67.7,40;g2521,66.6,67.5,40;c92642,1;m112;c92642,2;m113;m114;m115
g2521,69.6,67.1,;t92645<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t92645<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t92645<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;t92642;a92880;n116
#o;#LL20;#W+;t92880<WARRIOR/PALADIN;t1<WARRIOR/PALADIN;t92880<ROGUE;t2<ROGUE;t92880<HUNTER/MAGE/DRUID/PRIEST/WARLOCK;t3<HUNTER/MAGE/DRUID/PRIEST/WARLOCK;a92881;n81
#WL20;g2521,65.6,68.6,30;g2521,65.9,76.4,5;g2521,66.5,76.8,5;g2521,66.4,76.6,5;g2521,66.4,76.8,5;g2521,66.3,77.1,5;g2521,66,76.6,8;g2521,66.2,76.2,8;g2521,66.4,76.4,5
#QL20;g2521,66.2,76.7,;t92880<WARRIOR/PALADIN;t1<WARRIOR/PALADIN;t92880<ROGUE;t2<ROGUE;t92880<HUNTER/MAGE/DRUID/PRIEST/WARLOCK;t3<HUNTER/MAGE/DRUID/PRIEST/WARLOCK;a92881;n81
g2521,66.2,76.5,;t92881;a92643;n119
S16638,1;qa98512;qn98512;g2521,66.5,76.6,8;g2521,66.3,76.2,15;g2521,63.1,76.9,
S16638,1;qa98512;qn98512;g2521,63.1,76.9,20;g2521,62.9,77.4,10;g2521,64,74.2,;V;n99
?HUNTER;#o;x{9,0,1;M{0.1345;qn92679;qa92679;e;g2521,59.4,75.7,;o277110,1,;V;n74
?HUNTER;#o;#WL21;x{9,0,1;i277110,1;U277110
?WARRIOR/PALADIN;#o;x{9,0,1;M{0.2151;qn92679;qa92679;e;g2521,59.4,75.7,;o277106,1,;V;n74
?WARRIOR/PALADIN;#o;#WL21;x{9,0,1;i277106,1;U277106
?ROGUE;#o;x{9,0,1;M{0.1727;qn92679;qa92679;e;g2521,59.4,75.7,;o277107,1,;V;n74
?ROGUE;#o;#WL21;x{9,0,1;i277107,1;U277107
#LL22;g2521,56.8,61.1,;a98512;n120
#o;#WL23;c98512,1;m121
#LL21;g2521,56.1,60.3,;c92643,1
g2521,56,58.8,;c92643,2;n122
#LL23;g2521,56,58.8,;n122;t92643;a92644
#l;g2521,55.3,59.6,35;g2521,54.6,60.5,35;g2521,55.9,60.3,35;g2521,56,59.1,35;c98512,1;m121
g2521,56.8,61.1,;t98512;n120
?DRUID;g2521,54.3,65.8,;c94638,1;m123
?DRUID;qo94638;g2521,56,64.1,20;g2521,69.8,61.7,
?DRUID;g2521,69.8,61.7,;n118;t94638
?DRUID;#WL24;c92834,1;m113;m114;m115
?DRUID;#o;#LL25;#W+;g2521,59.6,66.7,30;c93317,1;m93
?DRUID;#LL24;#WL25;g2521,57.2,60.9,50
?DRUID;#l;#QL25;g2521,53.6,59.2,35;g2521,52.9,58.6,35;g2521,52.1,59.2,35;g2521,52.5,57.3,35;g2521,53.5,55.5,35;g2521,54.3,57.9,35;c93317,1;m93
#l;g2521,54.4,57.9,35;g2521,53.6,59.2,35;g2521,52.9,58.6,35;g2521,52.1,59.2,35;g2521,52.5,57.3,35;g2521,53.5,55.5,35;g2521,54.3,57.9,35;c93317,1;m93
qa93159;S16631,0;g2521,55.9,56.1,40;g2521,57.2,55.3,40;g2521,57.9,54.7,40;g2521,58.6,52.8,30
?WARRIOR;g2521,56.6,50.4,;c94003,1;m124
#WL26;c92741,1;m125
#W+;g2521,58.8,46.7,30;g2521,58.8,43.6,40
#LL26;g2521,54,38.9,;a93159;c93159,1;t93159;a93160;a93172;n126
r4036;g2521,54,38.9,;a98285;n126
#WL27;c93160,1
#WL27;c92741,1;m125
#h;#LL27;#W+;c94896,1
#o;#WL28;c93172,1;m127
#o;#WL28;c94896,1
#LL28;g2521,56.8,34,30;g2521,56.8,33.3,25;g2521,57.2,33.4,25;g2521,57.2,33.4,25;g2521,57,29.4,;c94897,1;n128
#o;#WL29;c93172,1;m127
#o;#WL29;c94896,1
#LL29;S16833,1;g2521,56.6,29.3,20;g2521,58.1,30.5,10;g2521,57.8,31.1,20;g2521,57.5,31,20;g2521,57.5,32.1,30;g2521,58.5,32.6,30;g2521,58.3,31.6,30;g2521,58.8,31.1,20;g2521,59.1,31.7,30;g2521,59.1,32.2,30;g2521,59.1,33.4,
#l;#h;#WL30;g2521,59.1,34.8,30;g2521,57.3,33.5,30;g2521,59.1,32.2,30;g2521,59.1,31.7,30;g2521,58.8,31.1,20;g2521,58.3,31.6,30;g2521,58.5,32.6,30;g2521,57.5,32.1,30;g2521,57.5,31,20;g2521,57.8,31.1,20;g2521,58.1,30.5,20;g2521,57.9,26.8,30;g2521,58.1,28.2,30;g2521,56.6,29.3,20
#o;#W+;c93172,1;m127
c94896,1
#LL30;c93172,1;m127
#WL31;c92741,1;m125
#WL31;c93160,1
g2521,61.8,39.1,;n129;t94484;a94485;a94486;a94487
#o;#WL31;c94485,1
#o;#WL31;c94486,1;m125
#W+;c94487,1;c92834,1;m130;m131
g2521,63.8,36,;a93165;n132
#l;#LL31;g2521,63,37.1,40;g2521,62,35.6,30;g2521,62,36.7,30;g2521,62.5,37.3,40;g2521,63,39.3,40;g2521,63.3,38,35;g2521,64.1,39.2,40;g2521,65.7,36.8,40;g2521,65.6,35.6,40;c94487,1;c92834,1;c93165,1;m130;m131
#l;#h;#WL32;g2521,62.8,38.2,35;g2521,62.1,36.7,35;g2521,61.2,35.4,35;g2521,60.8,37.2,35;g2521,60.3,37.5,35;g2521,60.9,38.9,35;g2521,59.8,39,35;g2521,59.9,40.4,35;g2521,58.5,39.9,35;g2521,57.9,40,35;g2521,57.4,40.9,35;g2521,57.2,42.8,35;g2521,55.4,42.2,35;g2521,54.5,42.2,35;g2521,55.6,39.2,35;c92741,1;c93160,1;c94485,1;c94486,1
#o;#WL32;c92741,1;c94486,1;m125
#WL32;c93160,1
#o;#WL32;c94485,1
#LL32;g2521,54,38.9,;t93160;t93172<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t93172<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t93172<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;n126
r4036;qc98285;g2521,54,38.9,;t98285;n126
#l;#h;#WL33;g2521,54.9,38.1,40;g2521,55.9,36.8,40;g2521,57.5,37.8,40;g2521,58.9,37.9,40;g2521,60.3,38.1,40;g2521,61.6,36.4,40;g2521,61.4,39.1,40;g2521,59.7,40.3,40
#o;#W+;c92741,1;c94486,1;m125
c94485,1
#LL33;c92741,1;c94486,1;m125
g2521,61.8,39.1,;t94485;t94487;t94486;a94488;a94489;n129
qa94490;g2521,65.5,36.3,;c94488,1;m133;o265476,1,
#W+;i265476,1;a94490;U265476
#o;g2521,63.8,36.4,30;g2521,63.8,36,;t93165<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t93165<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t93165<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;n132
g2521,63.9,33.8,20;g2521,63.7,32.5,20;g2521,64,32,15;g2521,64.5,31.9,15;g2521,64,32,15;g2521,64.5,31.9,15;g2521,64.2,31.9,;c94489,1;n134;n135
#h;#W+;g2521,64.7,30.1,20
g2521,65.5,31.9,15;g2521,66.1,32.2,15;g2521,65.8,33,15;g2521,65.9,33.5,;c94489,1;n136;n137
#l;g2521,65,35,10;g2521,64.5,34.9,10;c94489,1;n138;n139;n140
g2521,64.5,34.7,;c94489,2;n141
#o;#LL34;#W+;g2521,63.9,34.5,15;t94489;n129
#WL34;g2521,61.8,39.1,150
#QL34;g2521,61.8,39.1,;t94489;t94490;t94488;a94491;n129
qo94491;h;H}0;U6948
qo94896;g2521,62.2,72.6,;V;o1179,20,<MAGE/DRUID/SHAMAN/PRIEST/WARLOCK/PALADIN;n76
?WARRIOR;g2521,59.9,72.9,;n100;t94003
?ROGUE;M{0.16;x{12,0,1;g2521,59.5,73.3,30;g2521,59.9,72.5,;r1766;r3127;n101
?HUNTER;M{0.08;x{12,0,1;g2521,59.6,72.6,;r14281;n102
?WARRIOR;M{0.3;r7887;r1671;x{12,0,1;g2521,59.9,72.9,;r5242;r7384;r72;n100
?HUNTER/ROGUE/WARRIOR;g2521,60.6,72.9,8;g2521,60.6,72.7,;t93317;n75
g2521,63.5,73.5,25;g2521,64,75.1,;t94491;n79
?DRUID;M{0.16;S16638,1;x{12,0,1;g2521,45.2,44.2,;r5229;r8936;n40
g2521,66,74.3,;t94896;t94897;n111
#o;#LL35;#W+;t92644<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t92644<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t92644<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;a94568;n80
#WL35;g2521,65.9,76.4,5;g2521,66.5,76.8,5;g2521,66.4,76.6,5;g2521,66.4,76.8,5;g2521,66.3,77.1,5;g2521,66,76.6,8;g2521,66.2,76.2,8;g2521,66.4,76.4,5
#QL35;g2521,66.2,76.5,;t92644<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t92644<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t92644<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;a94568;n80
#o;#LL36;#W+;c94568,1;n80
#WL36;g2521,66.2,76.5,
#QL36;g2521,66.2,76.5,;c94568,1;n80
g2521,66.2,76.5,;t94568;a92640;n80
g2521,66.2,76.7,;c92640,1;n81
qo92640;qC92640;g2521,66.5,76.6,8;g2521,63.3,78.2,
g2521,63.3,78.2,30;g2521,63,77.5,30;g2521,62.3,78.3,30;g2521,62.1,79,30;g2521,60.7,80.1,30;g2521,59.1,79.8,;c92640,2;m142
g2521,59.9,77.9,30;g2521,61.5,77.2,30;g2521,62.1,76.8,30;g2521,63.4,78.6,30;g2521,66.3,79.5,;t92741;n85
g2521,66.5,79.9,;c92640,3;n83
g2521,66.6,79.9,;t92834<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t92834<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t92834<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;t92709;n83
?MAGE;M{0.24;x{12,0,1;g2521,65.9,80.6,;r145;r604;r130;n103
#o;#LL37;#W+;t92640<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t92640<WARRIOR/PALADIN;t2<WARRIOR/PALADIN;t92640<MAGE/PRIEST/WARLOCK;t3<MAGE/PRIEST/WARLOCK;a93065;n81
#WL37;g2521,65.7,79.3,30;g2521,65,77.1,30;g2521,65.9,76.4,5;g2521,66.5,76.8,5;g2521,66.4,76.6,5;g2521,66.4,76.8,5;g2521,66.3,77.1,5;g2521,66,76.6,8;g2521,66.2,76.2,8;g2521,66.4,76.4,5
#QL37;g2521,66.2,76.7,;t92640<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t92640<WARRIOR/PALADIN;t2<WARRIOR/PALADIN;t92640<MAGE/PRIEST/WARLOCK;t3<MAGE/PRIEST/WARLOCK;a93065;n81
qC93065;qo93065;S16638,1;g2521,66.5,76.6,8;g2521,66.4,76.3,10;g2521,63.9,74.2,
S16638,1;qo93065;g2521,63.9,74.2,
g2521,64,74.1,40;g2521,61.1,70.9,;c93065,1;t93065;n143
?!HUNTER !ROGUE !WARRIOR;g2521,61,73.2,15;g2521,60.6,72.9,8;g2521,60.6,72.7,;t93317;n75
#WL38;X97970;X97971;X96646;X97968;X97965;X97967;X97963;X97964;X97973;X98286;X97969;X98285;X93318;X92709
#o;#LL38;#W+;a94947;n144
#LL1;#WL38;Z1416,;g2521,65.8,83.4,;z1424
#QL38;w1416,439,449,;n144;a94947
?DRUID;w1416,386,385,;a94912;n145
w1416,446,450,;c94947,1
?DRUID;w1453,1100,-8776,;n146;t94912;a94914
?HUNTER;w1453,766,-8804,;o6529,1,95065;o6530,3,95065;n147
?HUNTER;w1453,596,-8832,;o4470,1,;o4471,1,;n148
?HUNTER;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;o769,50,2178;o2672,50,2178;n149
?HUNTER;#o;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;n149
w1453,888,-9027,9;w1453,867,-9006,8;w1453,877,-9009,8;w1453,864,-9001,8;w1453,812,-8993,20;w1453,780,-8976,20;w1453,770,-8947,20;w1453,790,-8907,20;w1453,756,-8878,20;w1453,716,-8843,20;w1453,676,-8783,20;w1453,630,-8760,20;w1453,603,-8766,20;w1453,574,-8738,20;w1453,552,-8742,20;w1453,528,-8704,20;w1453,553,-8657,20;w1453,332,-8443,;n150;t94947;a93963;a98021<!HUNTER
?HUNTER;w1453,1269,-8541,;n151;a95065;t95065
?HUNTER;#o;#LL39;#WL40;Z1439,;i769,1;i2672,1;i4470,1;i4471,1
?HUNTER;#o;#LL41;#WL40;#QL39;Z1439,;i769,{1;i2672,1;i4470,1;i4471,1
?HUNTER;#o;#LL42;#WL40;#QL41;Z1439,;i769,1;i2672,{1;i4470,1;i4471,1
?HUNTER;#o;#LL43;#WL40;#QL42;Z1439,;i769,1;i2672,1;i4471,1
?HUNTER;#o;#LL44;#WL40;#QL43;Z1439,;i769,{1;i2672,1;i4471,1
?HUNTER;#o;#LL45;#WL40;#QL44;Z1439,;i769,1;i2672,{1;i4471,1
?HUNTER;#o;w1453,1330,-8645,;z1439
?HUNTER;#LL40;w1453,1330,-8645,;z1439
?skip;w1454,-4133,1939,;c93739,1;n152
?skip;w1454,-4162,1934,;c93739,2;n153]] },
    { "F", "21-23 Ashenvale/Stonetalon", 21, 23, "23-24 Wetlands Hunter", "HUNTER", [[
#o;n482;w1440,-299,2796,;t1008;a1134
?HUNTER;w1440,-405,2737,;n483
?HUNTER;w1440,-307,2720,;V;n484
#WL1;o2251,6,93
?HUNTER;#LL1;w1440,-592,2007,;w1440,-265,2559,0;w1440,-391,2385,0;w1440,-464,2206,0;w1440,-721,2083,0;w1440,-146,2586,0;w1440,-39,2677,0;r2982;r17263;m485;m486
?HUNTER;w1440,-405,2737,;n483
n487;w1440,-411,2767,;t1023
?Dwarf HUNTER;w1440,-433,2781,;B488;n489;DWC
n490;w1440,-454,2682,;t1034
?HUNTER;#WL2;DWC
#WL2;DWC;w1440,529,3046,0;z1413;m491;m492;m493;m494
#LL2;DWC;w1440,-2320,1334,50;w1413,-2340,1246,35;w1413,-2350,748,50;w1413,-2836,159,120;w1413,-3371,-109,120;w1413,-3770,-928,;s392
DWC;w1413,-3770,-898,;p80;n495
DWC;w1413,-3770,-928,;a959;n496
#W+;DWC;w1413,-2135,-782,0;w1413,-2135,-782,20;w1413,-2141,-730,15;w1414,-2040,-760,45;w1414,-2003,-831,20
DWC;a1486;w1414,-2037,-797,;a1487;w1414,-2039,-802,;n497;n498
#WL3;DWC;c1486,1;qo1486
DWC;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,20;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,20;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,;c959,1;qo959;m499
#LL3;DWC;w1414,-2205,-742,;Z1414,1
DWC;c1487,1;c1487,2;c1487,3;c1487,4;c1486,1;qo1487;qo1486
DWC;c1487,1;c1487,2;c1487,3;c1487,4;qo1487
#W+;DWC;c1486,1;qo1486
DWC;o10441,1,6981;a6981;U10441;n500;m501
DWC;c1486,1;qo1486
#WL4;DWC;w1413,-3759,-902,;s392;qo6981,959
DWC;w1413,-3759,-902,;c6981,1;n502;qo6981
#LL4;DWC;w1413,-3770,-928,;t959;n496;qc959
#W+;DWC;w1413,-2455,-766,35;w1413,-2302,-640,35;w1413,-2260,-602,15;qc6981
DWC;w1413,-2260,-602,;t6981;n503;qc6981
#WL5;DWC;w1414,-2040,-760,45;w1414,-2003,-831,20
DWC;t1486;w1414,-2037,-797,;n497;t1487;w1414,-2039,-802,;n498;qc1486;qc1487
DWC;t1487;w1414,-2039,-802,;n498;qc1487
#LL5;DWC;t1486;w1414,-2037,-797,;n497;qc1486
DWC;h
?HUNTER;DWC;w1440,-307,2720,;V;n484
?HUNTER;#WL6;D!WC
#WL6;o2251,6,93
#LL6;w1440,-751,1917,;z1442
#s;#WL7;c1134,1;m504
n505;w1442,365,878,;a1093;l22
n506;w1442,321,740,;t1070;a1085
n507;w1442,339,730,;t1085
n507;w1442,339,730,;a1071;l22
#s;#LL8;w1442,201,1191,60;w1442,-13,1226,60;w1442,-14,1438,60;w1442,-13,1226,60;w1442,201,1191,;w1442,-13,1226,0;c1093,1;m508;qo1093
w1442,201,1191,60;w1442,-13,1226,60;w1442,-14,1438,60;w1442,-13,1226,60;w1442,201,1191,;w1442,-13,1226,0;c1071,1;m509;c1071,2;m510;qo1071
#LL9;#QL8;w1442,365,878,;n505;t1093;qc1093
w1442,339,730,;t1071;n507;qc1071
n507;a1072;a1075;qd1071
w1442,754,1370,100
?HUNTER;#WL10;o5751,1,
w1442,868,1618,;n511;a86574
#LL10;w1442,607,1611,60;w1442,645,1717,40;w1442,581,1675,;m512;m513;c1134,1;c86574,1
#W+;w1442,1434,2653,100
w1442,1434,2653,;n514;t1056
w1442,1498,2730,;n515;t86574
n516;w1442,1466,2683,;P517;F200
w1440,-299,2796,;n482;t1134
w1440,-411,2767,;n487;a1025
#o;#LL11
w1440,-454,2682,;n490;t1034;a1035;qo1034
#o;qd1034;w1440,-454,2682,;n490;a1035
w1440,-1171,2090,;a1016;n518
?HUNTER;w1440,-1191,2061,;R;n519
#LL12
#o;#W+;i5996,1;U5996
w1440,-882,1980,60;w1440,-1120,1980,60;w1440,-1257,1963,60;w1440,-1120,1980,;o12220,5,1016;m520
U5456;c1016,1
w1440,-1171,2090,;t1016;n518
w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1555,2228,70;w1440,-1188,2369,;c1025,4;m521;c1025,3;m522;c1025,2;m523;c1025,1;m524
#o;w1440,-1932,1922,;a98027;x{22,0,1
#W+;w1440,-2332,1927,0;w1440,-2396,2033,0;m525
w1440,-2143,1514,;c1035,1;m526
#LL13;w1447,-3881,2719,;w1440,-2332,1927,0;w1440,-2396,2033,0;m525;P527;n528
h;H}0
w1447,-3881,2719,;F200;n528;Z1447,1
#LL14
w1440,-411,2767,;t1025;n487
#o;qo98027;w1440,-412,2752,;n529;t98027
#s;#WL15;o2251,6,93
#W+;w1440,-300,2970,30;w1440,-343,3079,30;w1440,-392,3194,30;w1440,-424,3229,30
w1440,-379,3266,0;w1440,-434,3375,0;w1440,-369,3447,0;w1440,-533,3277,0;w1440,-379,3266,60;w1440,-434,3375,60;w1440,-369,3447,60;w1440,-533,3277,60;w1440,-583,3277,;c1054,1;m530
#s;#WL15;o1015,10,;m486
#LL15;#W+;w1440,114,2337,8
w1440,120,2250,70;w1440,243,2341,;c973,1;m531
#s;#WL16;o2251,6,93
#s;#WL16;o1015,10,;m486
#LL16;w1440,190,3186,;n532;t973;qc973
#W+;k;n166
w1440,-454,2682,;n490;t1035;qc1035
w1440,-411,2767,;n487;t1054
w1440,-310,2718,;o4471,1,;o4470,1,;n484
#o;w1440,-317,2810,;a95737;n533;x{24,0,1;Z1440,1
w1440,-284,2829,;F210;n208
#o;qc98042;w1439,492,6581,;n534;t98042
#LL17;w1439,817,6425,;z1437]] },
    { "F", "23-24 Wetlands Hunter", 23, 24, "24-27 Duskwood/Redridge", "HUNTER", [[
#LL1
#o;#W+;w1437,-741,-3683,70
w1437,-741,-3683,;a484;n227
w1437,-718,-3702,;V;n535
w1437,-735,-3761,;n536;a279
?NightElf;w1437,-782,-3793,;P164;n167
w1437,-840,-3792,;n537;a288;a463
#s;#LL2;w1437,-832,-3828,;n538;B539
w1437,-832,-3828,;c288,1
w1437,-838,-3814,;n540;t942;a943;qo942
#o;w1437,-838,-3814,;n540;a943
w1437,-824,-3807,;V;n541
#QL2;w1437,-840,-3792,;n537;t288
?HUNTER;w1437,-844,-3763,;o3030,2000,;x{25,0,1;n542
?HUNTER;w1437,-844,-3763,;V;n542
?skip;w1437,-880,-3768,;n226;a95647;x{24,0,1
#o;qo95737;w1437,-880,-3768,;n226;t95737
w1437,-880,-3768,;n226;a98282
w1437,-877,-3746,;n543;a470
#LL3;w1437,-820,-3691,25;w1437,-807,-3716,25;w1437,-828,-3724,25;w1437,-835,-3712,;V;n544
?HUNTER;w1437,-863,-3586,;n545;a305
?HUNTER !HUNTER;#WL4;c484,1;m228
w1437,-1136,-3246,50;w1437,-957,-3233,50;w1437,-1136,-3246,50;w1437,-1062,-3234,;c279,1;m546;c279,2;m547;o1468,8,<NightElf
#LL4
?HUNTER;#WL5;qd942;c943,1;m549;m550;m551;m552
?HUNTER;#LL4;w1437,-1968,-3550,;n553;a294
?HUNTER;t305;w1437,-1999,-3590,;n554;a299;n241;w1437,-1994,-3592,
qd942;w1437,-1997,-3587,;c943,2
?HUNTER;w1437,-1895,-3298,100
?HUNTER;#WL6;c470,1;qo470
?HUNTER;#LL7;w1437,-1316,-3526,70;w1437,-1341,-3669,70;w1437,-1399,-3587,70;w1437,-1473,-3463,70;w1437,-1539,-3377,70;w1437,-1688,-3306,70;w1437,-1332,-3543,;c294,1;m549;c294,2;m550
#LL6;w1437,-1929,-3358,45;w1437,-1968,-3550,;t294;a295;n553
?HUNTER;#WL8;c299,1;c299,2;c299,3;c299,4
w1437,-1839,-3362,60;w1437,-1831,-3508,60;w1437,-1661,-3485,60;w1437,-1809,-3466,;c295,1;m551;c295,2;m552
w1437,-1968,-3550,;t295;a296;n553
#LL8;w1437,-1689,-3513,30;w1437,-1765,-3567,;c296,1;m555
?HUNTER;w1437,-1809,-3575,40;w1437,-1867,-3500,40;w1437,-1790,-3439,40;w1437,-1833,-3367,40;w1437,-1904,-3310,;c299,1;c299,2;c299,3;c299,4
#LL5;t296<!HUNTER;t296<HUNTER;t1<HUNTER;w1437,-1968,-3550,;n553
?HUNTER;t299;w1437,-1994,-3592,;n241
#WL9;c484,1;m228
?HUNTER;#W+;#o;U3493;i3493,1;e
?PRIEST/MAGE/WARLOCK;#o;U5246;i5246,1;e
?skip;w1437,-2454,-3233,;n556;a469
w1437,-2431,-3309,;n557;a98245;a98246;x{21,0,1
#LL10
#W+;w1437,-2466,-3188,;V;n558
w1437,-2721,-3261,;n229;t463;x{25,0,1
w1437,-2721,-3261,;n229;t463;a276
#WL11;c470,1;qo470
#o;#LL12;#WL13;w1437,-2914,-3663,120;w1437,-2563,-3879,25;i3397,{6;qo484
#WL13;#QL12;w1437,-2645,-3918,100;w1437,-2563,-3879,25
#l;#LL13;w1437,-2403,-3866,40;w1437,-2404,-3867,40;w1437,-2285,-3836,40;c98282,1;m559;m560
w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-2968,-4059,;c276,1;m230;c276,2;m231;qo276
#LL9;x24,0,
#LL11;w1437,-2721,-3261,;t276;a277;qc276;n229
w1437,-2590,-3286,55;w1437,-2809,-3548,55;w1437,-2958,-3840,55;w1437,-3036,-4138,;c484,1;m228
h
w1437,-881,-3769,;n226;t98282
#o;w1437,-877,-3746,;n543;t470;qc470
qc484;w1437,-741,-3683,;t484;a471;n227
#o;qd484;w1437,-741,-3683,;a471;n227
w1437,-735,-3761,;t279;a281;n536
w1437,-782,-3793,;f6;n167
#o;#s;#LL14;a968;U5352;i5352,1
?!Dwarf;w1455,-1197,-5041,;r266;n561;i5352,1
w1455,-911,-4958,;o2455,4,1073;o2458,2,1073;qo1072
#QL14;w1455,-1115,-4599,;t968;n211;qo968
?!Dwarf;w1455,-1197,-5041,;r266;n561;i5352,{1
w1455,-1250,-4793,;V;n562
w1455,-1283,-4843,;n563;t1072;qo1072
qd1072;w1455,-1283,-4843,;a1073;t1073;i2455,4;i2458,2;n563
#LL15;w1455,-1319,-4840,10;z1453]] },
    { "F", "21-23 Stonetalon/Ashenvale", 21, 23, "23-24 Wetlands", "!HUNTER", [[
n490;w1440,-454,2682,;a1033
w1440,-974,2890,;c1033,1
w1440,-454,2682,;n490;t1033;a1034
w1440,-220,2067,;c1034,1
#WL1;w1440,-126,2204,15;w1440,-100,2305,15;S418,1
#W+;w1440,114,2337,8
qo973;w1440,243,2341,;c973,1;m531
n564;w1440,394,2678,;t945;qc945
w1440,190,3186,;n532;t973;qc973
#LL1;n565;w1440,847,3470,;a1007
#WL2;m566;m567;c1008,1
w1440,881,3880,;c1007,1
n565;w1440,847,3470,;t1007;a1009
#o;w1440,1324,4159,;m568;m569;c1009,1
#LL2;w1440,1324,4159,;m568;m569;c1009,1
w1440,1296,4089,0;w1440,866,4014,0;w1440,843,3863,0;w1440,943,3711,0;w1440,1072,3519,0;w1440,1296,4089,70;w1440,866,4014,70;w1440,843,3863,70;w1440,943,3711,70;w1440,1072,3519,70;w1440,943,3711,70;w1440,843,3863,70;w1440,866,4014,70;m566;m567;m570;m571;m572;m573;c1008,1
n565;w1440,847,3470,;t1009
n574;w1440,529,3046,;t991;a1023
w1440,523,2989,50;w1440,580,3055,50;w1440,488,3074,50;w1440,529,3046,;m491;m492;m493;m494;c1023,1
?!WARLOCK;#W+;k;n166
?!WARLOCK;n490;w1440,-454,2682,;t1034
?!WARLOCK;w1440,-433,2781,;B488;n489
?!WARLOCK;n487;w1440,-411,2767,;t1023;a1025
?!WARLOCK;#LL3;#W+
?!WARLOCK;n482;w1440,-299,2796,;t1008
?!WARLOCK;n482;w1440,-299,2796,;a1134
?!WARLOCK;w1440,-284,2828,;f26;n208;Z1440,1
?!WARLOCK;#QL3;w1439,543,6343,;n575;t4730;t4731;t4732;t4733
?!WARLOCK;w1448,578,6372,;t1138;qc1138;n576
?!WARLOCK;w1439,472,6439,;n577;t4740;qc4740
?!WARLOCK;w1439,363,6435,;t995;n578;qc995
?!WARLOCK;w1439,431,6454,;t3765;n199;qo3765
?!WARLOCK;w1439,489,6507,;t731;n579;a741;qc731
?!WARLOCK;#o;qc98042;w1439,492,6581,;n534;t98042
?!WARLOCK;#o;qd731;w1439,489,6507,;n579;a741
?NightElf;#W+;w1439,562,6343,;F207;n201
?!WARLOCK !NightElf;#W+;w1439,797,6490,60
?!WARLOCK !NightElf;w1439,769,6578,;z1438;Z1457,
?!WARLOCK !NightElf;w1438,842,8641,;P207;n198
?!WARLOCK;#WL4;w1438,969,8795,;z1457
?NightElf WARRIOR;w1457,2329,9909,;r2567;n580
?DRUID;w1457,2564,10179,;t6125;R;n581;qo6125
?DRUID;#o;w1457,2564,10179,;R;n581
?WARRIOR;w1457,2317,9992,;R;n582
?ROGUE;w1457,2601,10121,30;w1457,2547,10084,;R;n583
?HUNTER;w1457,2511,10178,;R;n584
?!WARLOCK;n585;w1438,2608,9642,;t741;a942;qo741
?!WARLOCK;#o;qd942;n585;w1438,2608,9642,;a942
?PRIEST;w1457,2537,9654,;R;n586
?!WARLOCK;#LL4
?!WARLOCK;h;H}0
?WARLOCK;#W+;w1440,-299,2796,;s415
?WARLOCK;n482;w1440,-299,2796,;t1008;a1134
?WARLOCK;w1440,-310,2718,;o4471,1,;o4470,2,;n484
?WARLOCK;n487;w1440,-411,2767,;t1023;a1025
?WARLOCK;n490;w1440,-454,2682,;t1034
#WL5;DWC;w1440,529,3046,0;z1413;m491;m492;m493;m494
#LL5;DWC;w1440,-2320,1334,50;w1413,-2340,1246,35;w1413,-2350,748,50;w1413,-2836,159,120;w1413,-3371,-109,120;w1413,-3770,-928,;s392
DWC;w1413,-3770,-898,;p80;n495
DWC;w1413,-3770,-928,;a959;n496
?WARLOCK;w1413,-2374,-2245,;t1716;n587;a1738;a65602;DWC
#W+;DWC;w1413,-2135,-782,0;w1413,-2135,-782,20;w1413,-2141,-730,15;w1414,-2040,-760,45;w1414,-2003,-831,20
DWC;a1486;w1414,-2037,-797,;n497;a1487;w1414,-2039,-802,;n498
#WL6;DWC;c1486,1;qo1486
DWC;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,20;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,20;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,;c959,1;qo959;m499
#LL6;DWC;w1414,-2205,-742,;Z1414,1
DWC;c1487,1;c1487,2;c1487,3;c1487,4;c1486,1;qo1487;qo1486
DWC;c1487,1;c1487,2;c1487,3;c1487,4;qo1487
#W+;DWC;c1486,1;qo1486
DWC;o10441,1,6981;a6981;U10441;n500;m501
DWC;c1486,1;qo1486
#WL7;DWC;w1413,-3759,-902,;s392;qo6981,959
DWC;w1413,-3759,-902,;c6981,1;n502;qo6981
#LL7;DWC;w1413,-3770,-928,;t959;n496;qc959
#W+;DWC;w1413,-2455,-766,35;w1413,-2302,-640,35;w1413,-2260,-602,15;qc6981
DWC;w1413,-2260,-602,;t6981;n503;qc6981
#WL8;DWC;w1414,-2040,-760,45;w1414,-2003,-831,20
DWC;t1486;w1414,-2037,-797,;n497;t1487;w1414,-2039,-802,;n498;qc1486;qc1487
DWC;t1487;w1414,-2039,-802,;n498;qc1487
#LL8;DWC;t1486;w1414,-2037,-797,;n497;qc1486
DWC;h<!WARLOCK;h<WARLOCK
?WARLOCK;w1448,578,6372,;t1138;qc1138;n576;DWC
?WARLOCK;w1439,543,6343,;n575;t4730;t4731;t4732;t4733;DWC
?WARLOCK;w1439,472,6439,;n577;t4740;DWC
?WARLOCK;w1439,363,6435,;t995;n578;qc995;DWC
?WARLOCK;w1439,431,6454,;t3765;n199;qo3765;DWC
?WARLOCK;w1439,489,6507,;t731;n579;a741;DWC;qc731
?WARLOCK;#o;w1439,489,6507,;n579;a741;DWC
?WARLOCK;#W+;w1439,797,6490,60;DWC
?WARLOCK;w1439,769,6578,;z1438;Z1457,;DWC
?WARLOCK;n585;w1438,2608,9642,;t741;a942;qo741;DWC
?WARLOCK;#o;n585;w1438,2608,9642,;a942;qo741;DWC
?WARLOCK;#W+;w1457,2627,9946,;z1438;Z1440,;Z1439,;DWC
?WARLOCK;w1438,842,8641,;P207;F200;n198;Z1440,;DWC
?WARLOCK;w1440,-751,1917,;z1442
?!WARLOCK;w1440,-751,1917,;z1442
#s;#WL9;c1134,1;m504
?WARLOCK/DRUID;n506;w1442,321,740,;t1070;a1085
?!WARLOCK;n506;w1442,321,740,;t1070;a1085
?WARLOCK;n507;w1442,339,730,;t1085;a1071
?!WARLOCK;n507;w1442,339,730,;t1085;a1071
?WARLOCK;n505;w1442,365,878,;a1093
?!WARLOCK;n505;w1442,365,878,;a1093
?WARLOCK;#s;#LL10;w1442,201,1191,60;w1442,-13,1226,60;w1442,-14,1438,60;w1442,-13,1226,60;w1442,201,1191,;w1442,-13,1226,0;c1093,1;m508
?!WARLOCK;#s;#LL10;w1442,201,1191,60;w1442,-13,1226,60;w1442,-14,1438,60;w1442,-13,1226,60;w1442,201,1191,;w1442,-13,1226,0;c1093,1;m508
?WARLOCK;w1442,201,1191,60;w1442,-13,1226,60;w1442,-14,1438,60;w1442,-13,1226,60;w1442,201,1191,;w1442,-13,1226,0;c1071,1;m509;c1071,2;m510
?!WARLOCK;w1442,201,1191,60;w1442,-13,1226,60;w1442,-14,1438,60;w1442,-13,1226,60;w1442,201,1191,;w1442,-13,1226,0;c1071,1;m509;c1071,2;m510
?WARLOCK;#QL10;w1442,365,878,;n505;t1093;a1094<WARLOCK;D!WC<WARLOCK
#QL10;w1442,365,878,;n505;t1093;DWC<WARLOCK
?WARLOCK;#LL9;w1442,339,730,;t1071;a1072;a1075;n507
?!WARLOCK;#LL9;w1442,339,730,;t1071;a1072;a1075;n507
w1442,868,1618,;n511;a86574
w1442,607,1611,60;w1442,645,1717,40;w1442,581,1675,;m512;m513;c1134,1;c86574,1
#W+;w1442,1434,2653,100;Z1442,1
w1442,1434,2653,;n514;t1056
w1442,1498,2730,;n515;t86574
?!WARLOCK;n516;w1442,1466,2683,;P517;F200
?WARLOCK;n516;w1442,1466,2683,;P517
?WARLOCK;w1442,1508,2677,;V;n588;D!WC
?WARLOCK;#W+;k;n166;D!WC
?WARLOCK;w1413,-934,-266,;z1413;D!WC
?WARLOCK;#W+;w1413,-2494,-583,0;k;n166;D!WC
?WARLOCK;w1413,-2374,-2245,;t1716;n587;a1738;a65602;D!WC
?WARLOCK;#W+;w1413,-3113,-1874,;k;D!WC
?WARLOCK;#W+;w1413,-3759,-902,100;D!WC
?WARLOCK;w1413,-3759,-902,;n502;t1094;qo1094;D!WC
?WARLOCK;w1413,-3770,-898,;p80;n495;D!WC
?WARLOCK;h;D!WC
?WARLOCK;w1448,578,6372,;t1138;qc1138;n576;D!WC
?WARLOCK;w1439,543,6343,;n575;t4730;t4731;t4732;t4733;D!WC
?WARLOCK;w1439,472,6439,;n577;t4740;D!WC
?WARLOCK;w1439,363,6435,;t995;n578;qc995;D!WC
?WARLOCK;w1439,431,6454,;t3765;n199;qo3765;D!WC
?WARLOCK;w1439,489,6507,;t731;n579;a741;D!WC;qc731
?WARLOCK;#o;w1439,489,6507,;n579;a741;D!WC
?WARLOCK;#o;qc98042;w1439,492,6581,;n534;t98042;D!WC
?WARLOCK;#W+;w1439,797,6490,60;D!WC
?WARLOCK;w1439,769,6578,;z1438;Z1457,;D!WC
?WARLOCK;n585;w1438,2608,9642,;t741;a942;D!WC;qo741
?WARLOCK;#o;n585;w1438,2608,9642,;a942;D!WC
?WARLOCK;#W+;w1457,2627,9946,;z1438;Z1440,;Z1439,;D!WC
?WARLOCK;w1438,842,8641,;P207;F200;n198;Z1440,;D!WC
w1440,-299,2796,;n482;t1134
w1440,-411,2767,;n487;a1054
#W+;c1025,4;m521;w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1188,2369,;c1025,3;m522;w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1188,2369,;c1025,2;c1025,1;m523;m524
w1440,-1171,2090,;a1016;n518
#o;#W+;i5996,1;U5996
w1440,-882,1980,60;w1440,-1120,1980,60;w1440,-1257,1963,60;w1440,-1120,1980,;o12220,5,1016;m520
U5456;c1016,1
w1440,-1171,2090,;t1016;n518
w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1555,2228,70;w1440,-1188,2369,;c1025,4;m521;c1025,3;m522;c1025,2;m523;c1025,1;m524
#o;w1440,-1932,1922,;a98027;x{22,0,1
#W+;z1447
#LL11;w1447,-3881,2719,;w1440,-2332,1927,0;w1440,-2396,2033,0;m525;P527;F200;n528
#W+;w1440,-300,2970,30;w1440,-343,3079,30;w1440,-392,3194,30;w1440,-424,3229,30
w1440,-379,3266,0;w1440,-434,3375,0;w1440,-369,3447,0;w1440,-533,3277,0;w1440,-379,3266,60;w1440,-434,3375,60;w1440,-369,3447,60;w1440,-533,3277,60;w1440,-583,3277,;c1054,1;m530
?!WARLOCK;k;n166
?WARLOCK;#W+;w1440,159,2945,100;w1440,-116,3462,40
?WARLOCK;w1440,-116,3462,;c1738,1
?WARLOCK;w1440,156,3811,;o190307,1,65602
?WARLOCK;w1440,156,3811,;o190308,1,65602;U190307
?WARLOCK;w1440,165,3827,;c65602,1
?WARLOCK;#WL12;w1440,287,3170,;k;n166
w1440,-411,2767,;t1025;t1054;n487
qo98027;w1440,-412,2752,;n529;t98027
#o;w1440,-317,2810,;a95737;n533;x{24,0,1;Z1440,1
#LL12;w1440,-284,2829,;F210;n208
?!WARLOCK;w1439,817,6425,;z1437
?WARLOCK;w1439,929,6544,;z1453;Z1455,;Z1437,
?WARLOCK;#s;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1036,-8975,;V;n590
?WARLOCK;w1453,1042,-8983,;t1738;t65602;a1739;a65603;n591;qo65602
?WARLOCK;#o;w1453,1042,-8983,;t1738;a1739;a65603;n591;qd65602
?WARLOCK;#o;w1453,1042,-8983,;t1738;a1739;n591
?WARLOCK;#W+;w1453,1042,-9002,18;w1453,1069,-8991,18;w1453,1027,-8991,18;w1453,1043,-8973,;U6913
?WARLOCK;w1453,1043,-8973,;U6913;c1739,1;m592
?WARLOCK;w1453,1043,-8973,;U190186;c1739,1;m593;qd65602
?WARLOCK;w1453,1042,-8983,;n591;t1739;t65603
?WARLOCK;#W+;w1453,559,-8383,25;w1453,521,-8351,;z1455;Z1437,
?WARLOCK;w1455,-1152,-4821,;F164;n165]] },
    { "F", "23-24 Wetlands", 23, 24, "24-27 Duskwood/Redridge", "!HUNTER", [[
?MAGE/PALADIN/SHAMAN;#W+;w1437,-782,-3793,;f6;n167
?MAGE/PALADIN/SHAMAN;R;w1455,-1086,-4642,<SHAMAN;w1455,-928,-4615,<MAGE;w1455,-897,-4602,<PALADIN;R;n594<MAGE;n595<PALADIN;n596<SHAMAN
?MAGE;w1455,-915,-4607,;R;n597
?MAGE/PALADIN/SHAMAN;w1455,-1152,-4821,;F164;n165;Z1437,
w1437,-741,-3683,;n227;a484
#o;w1437,-741,-3683,;t484;qc484
w1437,-718,-3702,;V;n535
w1437,-735,-3761,;n536;a279
w1437,-840,-3792,;n537;a288;a463
#WL1;w1437,-832,-3828,;n538;B539
w1437,-832,-3828,;n538;c288,1
#W+;w1437,-818,-3830,8
w1437,-838,-3814,;n540;t942;qo942
w1437,-824,-3807,;V;n541
w1437,-840,-3792,;n537;t288
?skip;w1437,-880,-3768,;n226;a95647;x{24,0,1
#o;qo95737;w1437,-880,-3768,;n226;t95737
w1437,-880,-3768,;n226;a98282
w1437,-878,-3746,;n543;a470
#LL1;w1437,-820,-3691,25;w1437,-807,-3716,25;w1437,-828,-3724,25;w1437,-835,-3712,;V;n544
#WL2;c484,1;m228
w1437,-1136,-3246,50;w1437,-957,-3233,50;w1437,-1136,-3246,50;w1437,-1062,-3234,;c279,1;m546;c279,2;m547
w1437,-1481,-2858,;V;n548
?skip;w1437,-2454,-3233,;n556;a469
w1437,-2431,-3309,;n557;a98245;a98246;x{21,0,1
#W+;w1437,-2466,-3188,;V;n558
w1437,-2721,-3261,;n229;t463
w1437,-2721,-3261,;n229;a276;l24
#o;#LL3;#WL4;w1437,-2914,-3663,120;w1437,-2563,-3879,25;i3397,{6;qo484
#WL4;#QL3;w1437,-2645,-3918,100;w1437,-2563,-3879,25
#l;#LL4;w1437,-2403,-3866,40;w1437,-2404,-3867,40;w1437,-2285,-3836,40;c98282,1;m559;m560
w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-2968,-4059,;c276,1;m230;c276,2;m231;qo276
#W+;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-2968,-4059,;H{120;m230;m231
#LL2;w1437,-2721,-3261,;n229;t276;qc276
w1437,-2721,-3261,;n229;a277;qd276
w1437,-2590,-3286,55;w1437,-2809,-3548,55;w1437,-2958,-3840,55;w1437,-3036,-4138,;c484,1;m228
?SHAMAN;#WL5;w1437,-2601,-4087,15;w1437,-2414,-4089,20;w1437,-2386,-4008,20;w1437,-2474,-4091,20;w1437,-2464,-4319,20;w1437,-2489,-4425,20;w1437,-2678,-4452,20;w1432,-2691,-4511,20;w1432,-2700,-4687,30;w1432,-3146,-4838,40
?SHAMAN;qo94494;w1432,-3146,-4838,;n598;t94494;a94495
?SHAMAN;#LL5;w1432,-3146,-4838,;n598;a94495
?SHAMAN;#LL6;#WL7;w1432,-2698,-4646,15;w1437,-2654,-4448,15;w1437,-2480,-4422,15;w1437,-2464,-4281,15;w1437,-2420,-4092,15;w1437,-2630,-4086,15
?SHAMAN;#WL7;#QL6;w1437,-3086,-4196,10;w1437,-3103,-4213,12;w1437,-3098,-4243,7
?SHAMAN;#LL7;w1437,-3109,-4258,;n599;t94495;a94497
?SHAMAN;w1437,-3069,-4210,;U265732;c94497,1
?SHAMAN;#W+;w1437,-3086,-4196,10;w1437,-3103,-4213,12;w1437,-3098,-4243,7
?SHAMAN;w1437,-3109,-4258,;n599;t94497;a94499
w1437,-2950,-4114,-1;w1437,-1162,-3242,-1;x24,0,
#WL8;h;H}0
w1437,-881,-3769,;n226;t98282
#o;w1437,-877,-3746,;n543;t470;qc470
w1437,-735,-3761,;t279;n536;Z1432,
#o;qo469;w1437,-741,-3683,;t469;a484;n227;Z1432,
#o;qd469;w1437,-741,-3683,;a484;n227;Z1432,
qc484;w1437,-741,-3683,;t484;n227;Z1432,
?MAGE;z1455;i17031,1
#LL8;w1437,-782,-3793,-1;w1432,-2930,-5425,-1;f6;n167;n310;Z1455,
#o;#s;#LL9;a968;U5352;i5352,1
w1455,-911,-4958,;o2455,4,1073;o2458,2,1073;qo1072
?WARRIOR;w1455,-1197,-5041,;r197;r199<NightElf;n561
?SHAMAN;w1455,-1086,-4642,;n596;R
?!DRUID !SHAMAN;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;w1455,-1121,-4650,<ROGUE;w1455,-913,-4626,<PRIEST;w1455,-928,-4615,<MAGE;w1455,-897,-4602,<PALADIN;R;n600<HUNTER;n601<WARRIOR;n602<ROGUE;n603<PRIEST;n594<MAGE;n595<PALADIN
#QL9;w1455,-1115,-4599,;t968;n211;qo968
w1455,-1250,-4793,;V;n562
w1455,-1283,-4843,;n563;t1072;qo1072
qd1072;w1455,-1283,-4843,;a1073;t1073;i2455,4;i2458,2;n563
w1455,-1319,-4840,10;z1453]] },
    { "F", "24-27 Duskwood/Redridge", 24, 27, "27-29 Wetlands/Hillsbrad;29-32 Duskwood", "", [[
#LL1
?HUNTER;#QL2;w1453,639,-8342,;V;n604
?WARLOCK;#s;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1036,-8975,;V;n590
?WARLOCK;w1453,1042,-8983,;t1738;t65602;a1739;a65603;n591;qo65602
?WARLOCK;#o;w1453,1042,-8983,;t1738;a1739;a65603;n591;qd65602
?WARLOCK;#o;w1453,1042,-8983,;t1738;a1739;n591
?WARLOCK;#W+;w1453,1042,-9002,18;w1453,1069,-8991,18;w1453,1027,-8991,18;w1453,1043,-8973,;U6913
?WARLOCK;w1453,1043,-8973,;U6913;c1739,1;m592
?WARLOCK;w1453,1043,-8973,;U190186;c1739,1;m593;qd65602
?WARLOCK;w1453,1042,-8983,;n591;t1739;t65603
w1453,802,-8999,;t1075;n605;qo1075
#o;w1453,802,-8999,;a1076;n605;qd1075
?HUNTER;#o;qo389;w1453,811,-8810,10;w1453,828,-8800,;t389;n193
?HUNTER;w1453,706,-8795,;V;n606
?HUNTER;w1453,614,-8934,;n607
?HUNTER;w1453,614,-8934,;n607
#LL3
?ROGUE;qa2359;w1453,674,-8868,;B608;n609
?MAGE/ROGUE/WARLOCK/DRUID/PRIEST/WARRIOR/PALADIN/HUNTER;w1453,613,-8796,;r201<MAGE/ROGUE/WARLOCK;r1180<MAGE/DRUID/PRIEST;r202<WARRIOR/PALADIN/HUNTER;n610
?MAGE;#W+;w1453,626,-8863,;V;o17031,1,;n611
w1453,660,-8815,;o4371,1,174;o1015,10,90;o2251,6,93;o814,5,103;n612
w1453,660,-8815,;o4371,1,174;o1015,10,90;o2251,6,93;o814,5,103;n612
w1453,660,-8815,;o1015,10,90;o2251,6,93;o814,5,103;n612
w1453,660,-8815,;o1015,10,90;o2251,6,93;o814,5,103;n612
#LL4
?!NightElf;#W+;w1453,484,-8832,;F176;n184;Z1453,1;x{25,0,1
#W+;s42;x{25,0,1
?!Human;#W+;l24;w1453,424,-9078,;z1429
?Human;#W+;l24;w1453,484,-8832,;F179;n184
l24;w1431,625,-10316,;a226;n613
#WL5;w1431,-463,-10026,0;w1431,75,-10233,0;w1431,-463,-10026,85;w1431,-1214,-10532,50;qo226
#WL5;w1431,-1000,-10276,0;m614;U281143;a96137
#LL6;#WL5;c226,1;m615;c226,2;m616;o1015,10,90;m615;m616;qo226;S42,0
#LL6;#WL5;c226,1;m615;c226,2;m616;qo226;S42,0
#LL7
X148
#LL5;w1431,-1214,-10532,;n617;a66;a101
qd2359<ROGUE;w1431,-1161,-10516,;B213;n618
w1431,-1160,-10510,;a90;t90;i1015,10;n619
w1431,-1154,-10561,;n620;a56
w1431,-1125,-10560,;t66;n621;a67
w1431,-1128,-10574,;n622;a96139
qo95161;w1431,-1145,-10522,;t95161;n174
w1431,-1201,-10593,;n623;a163;a165
X95
w1431,-1201,-10593,;n623;a164
w1431,-1259,-10514,;P213;n215
w1431,-1272,-10587,;V;n624
#LL8
w1431,-1321,-10581,;a174;t174;i4371,1;n625
w1431,-1321,-10581,;n625;a175;qd174
w1431,-1380,-10780,;t175;a177;n626;qd174
#WL9;o2794,1,337
#W+;c56,1;m627;c56,2;m628
w1431,-1319,-10988,30;w1431,-1353,-11006,;c177,1;m629;qd174
#LL9;w1431,-1336,-10964,50;w1431,-1259,-11000,50;w1431,-1310,-11043,50;w1431,-1310,-10982,;c56,1;m627;c56,2;m628
#LL10
#WL11;m630
#LL12;#WL11;w1431,-781,-10789,0;m614;U281143;a96137
#WL11;#QL12;qo96137;c96137,1;m631;c96137,2;m632
w1431,-385,-10923,;a245;n633;l23
#WL11;w1431,-263,-10899,0;w1431,7,-10807,0;w1431,391,-10811,0;m634;U281142;a96138
#WL11;s94
#W+;w1431,268,-10719,15
w1431,261,-10719,;c96139,1
#LL11;w1431,342,-10729,;t163;a5;n635
#LL6;#WL13;w1431,346,-10695,;V;n636
#s;#WL14;c245,1;m637;qo245
#LL15;w1431,74,-10283,;t165;n638;a148
w1431,564,-10789,80;w1431,538,-10564,70;w1431,585,-10419,70;w1431,473,-10240,70;w1431,218,-10224,70;w1431,-144,-10161,;c226,1;m615;c226,2;m616;o1015,10,90;m615;m616;qo226
w1431,564,-10789,80;w1431,538,-10564,70;w1431,585,-10419,70;w1431,473,-10240,70;w1431,218,-10224,70;w1431,-144,-10161,;c226,1;m615;c226,2;m616;m615;m616;qo226
#WL16;qa90;o1015,10,90;m615;m616;m631;m632;m639
#o;qd93;w1431,74,-10283,;t165;n638;a148
#LL13;w1431,623,-10330,;t164;n640;a95
w1431,625,-10316,;n613;t226
#LL16;w1431,-74,-10804,100;w1431,504,-10973,100;w1431,547,-10383,100;w1431,488,-10717,;o2251,6,93;o1475,1,2359<ROGUE !Dwarf;m637;m641;m642;m643
#LL17
#WL18;w1431,-74,-10804,100;w1431,504,-10973,100;w1431,547,-10383,100;w1431,488,-10717,;H{300
#LL14;#WL18;z1436
?ROGUE !ROGUE;#WL19;w1436,791,-10599,60;w1436,896,-10193,60;w1436,1428,-10557,;w1436,784,-10613,0;w1436,854,-10203,0;w1436,1106,-10357,0;w1436,1379,-10534,0;w1436,1491,-10380,0;w1436,1582,-9890,0;w1436,1764,-10203,0;w1436,1834,-10581,0;w1436,1526,-10805,0;w1436,1659,-10833,0;w1436,1799,-10973,0;c1076,1;m644;qo1076
w1436,1037,-10628,;P179;n177
?ROGUE;#LL19;w1436,619,-11033,;t2360;a2359;n645
?ROGUE;#l;#LL20;w1436,515,-11115,0;w1436,531,-11167,0;w1436,581,-11105,0;w1436,515,-11115,30;w1436,531,-11167,30;w1436,581,-11105,30;c2359,2;m646
?ROGUE;#o;#WL21;U15396;i15396,1
?ROGUE;#LL21;w1436,552,-11127,;c2359,1;m647;m648
?!Dwarf ROGUE;#s;#LL22;o6452,1,;i6452,{1;r7934
?!Dwarf ROGUE;#o;#LL23;#QL22;U6452;i6452,1
?Dwarf ROGUE;#o;#s;#LL24
w1436,791,-10599,60;w1436,896,-10193,60;w1436,1428,-10557,;w1436,784,-10613,0;w1436,854,-10203,0;w1436,1106,-10357,0;w1436,1379,-10534,0;w1436,1491,-10380,0;w1436,1582,-9890,0;w1436,1764,-10203,0;w1436,1834,-10581,0;w1436,1526,-10805,0;w1436,1659,-10833,0;w1436,1799,-10973,0;c1076,1;qo1076;m644
w1436,1707,-10583,;a79008
?ROGUE/HUNTER/WARRIOR/DRUID;w1436,1495,-10958,;V;n649
#LL18;w1436,1564,-10957,;t67;a68
#W+;i814,5;m650
w1436,1966,-11407,;a104;a103;n651;i814,5
w1436,1812,-11358,55;w1436,1982,-11264,60;w1436,2027,-11058,60;w1436,2092,-10937,60;w1436,1812,-11358,;c104,1;m650;qo104
w1436,1966,-11407,;t104;t103;n651;qc104;i814,5
w1436,1966,-11407,;t103;i814,5;n651
w1436,1966,-11407,;t104;n651;qc104
?DRUID;#W+;w1436,2389,-10172,50
?DRUID;w1436,2389,-10172,;o15882,1,272
?DRUID;#W+;Z1450,
?DRUID;w1450,-2212,7854,;U15883;c272,1
?DRUID;w1450,-2679,8020,;t272;a5061;n652
?DRUID;w1450,-2594,7867,;R;n653
?DRUID;#W+;w1450,-2400,7795,;F207;n654
?DRUID;w1457,2564,10179,;n581;t5061
?ROGUE;qd2359;h;H}0
?ROGUE;qd2359;w1436,1037,-10628,;F213;n177;Z1431,
?ROGUE;#o;#WL25;w1436,1037,-10628,;f2;n177;Z1453,;H{0;qo2359
?ROGUE;#o;#WL25;h;H}0;qo2359
?!Dwarf ROGUE;#o;#WL26;#QL23;w1453,804,-8583,20;w1453,823,-8560,20;w1453,821,-8530,20;w1453,802,-8513,15
?!Dwarf ROGUE;#QL23;w1453,802,-8513,;i6452,{1
?!Dwarf ROGUE;#LL26;w1453,802,-8513,;r7934;i6452,{1
?!Dwarf ROGUE;#s;#LL27;o6452,1,;i6452,{1;r7934
?!Dwarf ROGUE;#s;#LL24;#QL27;U6452;i6452,1
?ROGUE;#o;#W+;#QL24;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,10
?ROGUE;#LL25;#QL24;w1453,362,-8815,;t2359;n181
?fRogue;w1453,331,-8808,;c2608,1
?fRogue;w1453,332,-8806,;t2608;n655;a2609
?fRogue;w1453,330,-8808,;c2609,2
?fRogue;c2609,1;w1453,517,-8824,
?fRogue;c2609,3;w1453,660,-8810,;c2609,4;w1453,846,-8696,
?fRogue;w1453,332,-8807,;n655;t2609
?ROGUE !Dwarf;#LL28;Z1453,1;w1453,806,-8517,;r7934
?ROGUE Dwarf;#LL28;Z1453,1;w1453,484,-8832,;F213;n184
?PALADIN;w1436,1529,-11467,;t1650;n656;a1651
?PALADIN;w1436,1529,-11467,;c1651,1;t1651;n656;a1652
?!ROGUE;h;H}0
?!ROGUE;#W+;w1436,1037,-10628,;f12;n177;Z1431,
?ROGUE;w1431,-1161,-10516,;B0;n618
w1431,-1160,-10510,;a90;t90;i1015,10;n619
w1431,-1161,-10499,;t5;n619;a93
w1431,-1161,-10499,;n619;t93;qc93
#LL29
w1431,-1154,-10561,;t56;n620;a57
w1431,-1125,-10560,;t68;n621;a69
w1431,-1127,-10574,;n622;t96139
w1431,-1214,-10532,;t148;n617;a149
qc177;w1431,-1321,-10581,;t177;n625
?!Human HUNTER;#WL30;w1431,-1376,-10073,60;w1431,-1703,-9909,60;w1431,-1703,-9909,0;z1433
?!Human HUNTER;w1433,-2235,-9435,;P657;n180
?!Human HUNTER;#o;#WL30;w1431,-1259,-10514,;F176;n215;Z1433,
?HUNTER;w1433,-2255,-9413,;n658;a128
w1433,-2298,-9284,;n659;a20;a98387<HUNTER;l25<!HUNTER;l26<HUNTER
qd89;n660;w1433,-2268,-9280,;a98386;l25
w1433,-2045,-9246,;n661;a34;l25<!HUNTER;l26<HUNTER
w1433,-1911,-9289,;c34,1;m662;qo34
w1433,-2045,-9246,;n661;t34;qc34
?MAGE/WARLOCK/PRIEST;#o;w1433,-2153,-9224,;o1708,20,;n663;Z1433,1;x{25,0,1
?HUNTER;w1433,-2152,-9247,;a180;l27
?HUNTER;w1433,-2141,-9249,;a386;n212;Z1433,1
?HUNTER;w1433,-2209,-9244,;a95999;l26
?HUNTER;w1433,-2216,-9216,;n664;a91;l26
w1433,-2173,-9261,;n665;a127<!HUNTER;a150;l25<!HUNTER;l26<HUNTER
?!HUNTER;#WL31;qo98386;c98386,1;m666;c98386,2
?!HUNTER;#W+;w1433,-2795,-9325,0;o1468,8,150;c127,1;m667;m668;qo150;qo127
?!HUNTER;#LL32;w1433,-2912,-9205,;c20,1;qo20;m669;m670
?!HUNTER;#LL31;w1433,-2795,-9325,;o1468,8,150;c127,1;m667;m668;qo150;qo127
#l;qo98386;w1433,-2690,-9117,45;w1433,-2801,-9167,45;w1433,-2786,-9251,45;w1433,-2688,-9200,45;c98386,1;m666;c98386,2
?HUNTER;#s;#LL33;qo95999;Ww1433,-3261,-9825,;c95999,1;m671
?HUNTER;#W+;qo98387;c98387,1;c98387,2
?HUNTER;#l;#LL32;qo20;w1433,-3177,-9719,60;w1433,-3225,-9782,60;w1433,-3260,-9567,60;w1433,-3093,-9695,60;w1433,-3177,-9719,60;c20,1;m669;m670
?HUNTER;#l;qo98387;w1433,-3177,-9719,60;w1433,-3225,-9782,60;w1433,-3260,-9567,60;w1433,-3093,-9695,60;w1433,-3177,-9719,60;c98387,1;c98387,2
?HUNTER;qo150;w1433,-3327,-9490,;m668;m672;o1468,8,
?HUNTER;#WL34;w1433,-3311,-9111,;c180,1;qo180;m673
?HUNTER;#LL34;w1433,-3210,-9177,60;w1433,-3309,-9106,60;w1433,-3322,-9245,60;w1433,-3256,-9187,60;w1433,-3254,-9101,;c91,1;m674;m675;m676;m677;m678;m679;qo91
?HUNTER;#LL35;w1433,-3311,-9111,;c180,1;qo180;m673
?HUNTER;#WL36;O
?HUNTER;#W+;G;w1433,-2446,-8787,40;w1433,-2306,-8679,20
?HUNTER;G2;w1433,-2198,-8766,;c128,1;qo128
?HUNTER;G2;w1433,-2187,-8757,;a219;n680;Z1433,1
?HUNTER;G2;w1433,-2296,-9277,;c219,1;qo219;n680
?HUNTER;G;w1433,-2298,-9284,;n659;t219;qc219
?HUNTER;w1433,-2298,-9284,;n659;t20;t98387;qc20;qc98387
?HUNTER;w1433,-2298,-9284,;n659;t20;qc20
?HUNTER;#LL36;w1433,-2298,-9284,;n659;t98387;qc98387
n660;w1433,-2268,-9280,;t98386;qc98386
#o;w1433,-2240,-9247,;n225;a95772;Z1433,1
w1433,-2173,-9261,;n665;t127;qc127
w1433,-2173,-9261,;n665;t150;qc150
w1433,-2141,-9249,;a386;n212;Z1433,1
?HUNTER;n681;w1433,-2207,-9231,15;w1433,-2222,-9219,;t95999;t180;qc95999;qc180
?HUNTER;n681;w1433,-2207,-9231,15;w1433,-2222,-9219,;t95999;qc95999
?HUNTER;n681;w1433,-2207,-9231,15;w1433,-2222,-9219,;t180;qc180
?HUNTER;w1433,-2216,-9216,;t91;qc91;n664
?!HUNTER;w1433,-2216,-9216,;n664;a91;l27
?HUNTER;w1433,-2255,-9413,;n658;t128;qc128
#LL30;w1433,-2235,-9435,;F213;n180;Z1433,1
#WL37;qa90;o1015,10,90;m615;m616;m631;m632;m639
w1431,-1380,-10780,;t149;n626;a154
w1431,-1214,-10532,;t154;n617;a157
#WL38;m630
#LL39;#WL40;w1431,-781,-10789,0;m614;U281143;a96137
#WL40;#QL39;qo96137;c96137,1;m631;c96137,2;m632
#LL41;#WL42;U281145;a79363;m682
#WL42;#QL41;qo79363;c79363,1;m683;c79363,2;m684
#LL42;w1431,-513,-11115,;t95;a230
w1431,-385,-10923,;t245;qc245;n633
#WL38;w1431,-263,-10899,0;w1431,7,-10807,0;w1431,391,-10811,0;m634;U281142;a96138
X245
#LL40
#W+;c101,2;m643
#LL38;w1431,74,-10283,;t157;n638;a158
w1431,623,-10330,;t230;n640;a262
#LL37;w1431,257,-10559,;x25,29845,
#W+;s87;qo69
w1429,16,-9463,;t69;a70;n685
#W+;w1429,13,-9480,9
w1429,-2,-9463,;c70,1
?!MAGE;#LL43;#WL44;z1453
?MAGE;#LL43;#W+;w1453,802,-8999,;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
?!HUNTER;w1453,802,-8999,;a1078;n605
w1453,802,-8999,;t1076;qc1076;n605
#o;#WL45;X1076
#LL45;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
w1453,1026,-8984,;n688;a335;x{25,0,1
?WARLOCK;w1453,1030,-8971,;R;n589
#W+;w1453,1015,-8979,15
w1453,984,-8834,;t70;n689;a72
#LL44;w1453,985,-8830,;t72;a74
?DRUID;w1453,1100,-8776,;R;n690
?PRIEST/PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,846,-8546,;n691;t1652
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
?HUNTER;w1453,553,-8416,;R;n694
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?ROGUE;w1453,377,-8752,;R;n697
?MAGE;#W+;w1453,626,-8863,;V;o17031,2,;n611
#WL46;w1453,484,-8832,;f12;n184
w1431,-1272,-10587,;V;n624
w1431,-1321,-10581,;a174;t174;i4371,1;n625
w1431,-1321,-10581,;n625;a175;qd174
w1431,-1380,-10780,;t175;a177;n626;qd174
#W+;o2794,1,337
w1431,-1319,-10988,30;w1431,-1353,-11006,;c177,1;m629;qd174
qc177;w1431,-1321,-10581,;t177;n625
w1431,-1200,-10581,;a173;n698
w1431,-1214,-10532,;t262;n617;a265
w1431,-1125,-10560,;t265;n621;a266
#LL47
#o;qc377;w1431,-1109,-10577,;t377;n214
#LL46;w1431,-1158,-10517,;t158;n699;a156;t266;a453
w1431,-1160,-10510,;a90;t90;i1015,10;n619
w1431,-1161,-10499,;n619;t93;a240
#WL48;qa90;o1015,10,90;m615;m616;m631;m632;m639
#W+;m630
w1431,-781,-10789,;m614;U281143;a96137
qo96137;w1431,-646,-10858,;c96137,1;m631;c96137,2;m632
#W+;w1431,-263,-10899,0;w1431,7,-10807,0;w1431,391,-10811,0;m634;U281142;a96138
#W+;w1431,214,-10522,150;S492,0
w1431,337,-10731,;t453;n635;a268;t240
#WL49;o2794,1,337
#LL50;#WL51;m700;U281147;a79362
#o;#W+;#QL50;qo79362;c79362,1
w1431,214,-10522,80;w1431,283,-10563,70;w1431,426,-10561,70;w1431,411,-10487,70;w1431,339,-10576,70;w1431,236,-10561,70;w1431,194,-10475,70;w1431,261,-10564,;c57,1;m701;c57,2;m702;c156,1;m701;m702
#o;qo79362;w1431,214,-10522,80;w1431,283,-10563,70;w1431,426,-10561,70;w1431,411,-10487,70;w1431,339,-10576,70;w1431,236,-10561,70;w1431,194,-10475,70;w1431,261,-10564,;c79362,1;m701;m702
#LL48;w1431,623,-10330,;t268;a323;n640
w1431,401,-10415,;c323,1;m703;c323,2;m704;c323,3;m705;m706
#W+;H{0
#LL51;w1431,623,-10330,;t323;n640;a269
#o;qo79362;w1431,214,-10522,80;w1431,283,-10563,70;w1431,426,-10561,70;w1431,411,-10487,70;w1431,339,-10576,70;w1431,236,-10561,70;w1431,194,-10475,70;w1431,261,-10564,;c79362,1;m701;m707
#WL52;h
#W+;F213
#LL52;w1431,-1158,-10517,;t156;a159;n699
w1431,-1160,-10510,;a90;t90;i1015,10;n619
w1431,-1154,-10561,;t57;a58;n620
#o;qc96137;w1431,-1128,-10574,;n622;t96137
#o;qc79362;w1431,-1128,-10574,;n622;t79362
?!HUNTER !SHAMAN SHAMAN;#LL49;#WL35;w1431,-1259,-10514,;F176;n215;Z1433,;l27<!SHAMAN
?!HUNTER;#s;B708;l27
?!HUNTER;w1433,-2255,-9413,;n658;a128;l27
?WARLOCK;O;w1433,-2298,-9284,;n659;a19;qd20;l27
?!HUNTER;G;w1433,-2298,-9284,;n659;a19;a115;qd20;l27
?!HUNTER;w1433,-2244,-9260,;n709;a126;qd124;l27
?!HUNTER;G;w1433,-2214,-9244,;a169;l27
?!HUNTER;w1433,-2216,-9216,;n664;a91;l27
?!HUNTER;w1433,-2152,-9247,;a180;l27
?!HUNTER;#o;qc386;w1433,-2141,-9249,;t386;n212;l27
?!HUNTER;w1433,-2045,-9246,;n661;a34;l27
?!HUNTER;w1433,-1911,-9289,;c34,1;m662;qo34
?!HUNTER;w1433,-2045,-9246,;n661;t34;qc34
?!HUNTER;w1433,-2087,-9016,80;w1433,-2170,-8890,;c126,1;m710;qo126
?!HUNTER;#WL34;w1433,-3311,-9111,;c180,1;qo180;m673
?!HUNTER;#s;#LL53;w1433,-3405,-9253,;t94;qo94;Z1433,1
?!HUNTER;G;w1433,-3405,-9253,;a248;qd94
?!HUNTER;#LL34;w1433,-3210,-9177,60;w1433,-3309,-9106,60;w1433,-3322,-9245,60;w1433,-3256,-9187,60;w1433,-3254,-9101,;c91,1;m674;m675;m676;m677;m678;m679;qo91
?!HUNTER;#LL35;w1433,-3311,-9111,;c180,1;qo180;m673
?SHAMAN;#LL54;qo94499;w1433,-3121,-9485,;U265747;c94499,1
?!HUNTER;#WL55;G3;c115,1;m711;qo115
?!HUNTER;#W+;G3;w1433,-3121,-9372,;c19,1;m712;qo19
?!HUNTER;#LL55;G5;w1433,-3082,-9383,;c169,1;m713;qo169
?!HUNTER;#W+;c115,1;m711;qo115
?!HUNTER;G3;w1433,-3121,-9372,;c19,1;m712;qo19
?!HUNTER;G3;w1433,-3018,-9390,;c115,1;m711;qo115
?WARLOCK;#QL53;O;w1433,-3121,-9372,;c19,1;m712;qo19
?!HUNTER;G3;w1433,-2944,-9297,;t248;qo248
?!HUNTER;#W+;w1433,-2446,-8787,40;w1433,-2306,-8679,20
?!HUNTER;#QL53;w1433,-2198,-8766,;c128,1;qo128;m714
?!HUNTER;#s;w1428,-2555,-8505,90;w1428,-2202,-7460,;l27;V;n420
?!HUNTER;w1433,-2187,-8757,;a219;n680;l27
?!HUNTER;w1433,-2296,-9277,;c219,1;qo219;n680
?!HUNTER;w1433,-2298,-9284,;n659;t19;qc19
?!HUNTER;w1433,-2298,-9284,;n659;t115;qc115
?!HUNTER;w1433,-2298,-9284,;n659;t219;qc219
?!HUNTER;w1433,-2243,-9259,;n709;t126;qc126
?!HUNTER;w1433,-2216,-9216,;t91;qc91;n664
?!HUNTER;w1433,-2222,-9219,;t169;n681;qc169
?!HUNTER;w1433,-2222,-9219,;t180;qc180;n681
?!HUNTER;#LL56;w1433,-2255,-9413,;n658;t128;qc128
#o;X19
?MAGE;z1453;i17031,1
?!HUNTER;#LL57;w1433,-2235,-9435,;f2;n180;Z1453,
?HUNTER;#LL57;w1431,-1259,-10514,;f2;n215;Z1453,]] },
    { "F", "27-29 Wetlands/Hillsbrad", 27, 29, "29-32 Duskwood<HUNTER;29-30 Ashenvale<!HUNTER;29-32 Duskwood<!HUNTER", "", [[
#LL1
#s;X94
?MAGE;x{28,0,1;w1453,885,-9006,;R;n686;Z1455,
?MAGE;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?MAGE;#o;w1453,1026,-8984,;n688;a335
w1453,614,-8934,;n607;Z1455,
?HUNTER;w1453,614,-8934,;n607;Z1455,
#LL2
?!MAGE;#W+;w1453,988,-8942,20;w1453,1015,-8979,15;Z1455,
?WARLOCK;x{28,0,1;w1453,1030,-8971,;R;n589;Z1455,
?!MAGE;#o;w1453,1026,-8984,;n688;a335
?PRIEST/PALADIN;#W+;w1453,810,-8579,20;Z1455,
?PALADIN;x{28,0,1;w1453,859,-8559,10;w1453,861,-8573,;R;n692;Z1455,
?PRIEST;x{28,0,1;w1453,863,-8520,;R;n693;Z1455,
?WARRIOR;x{28,0,1;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696;Z1455,
?ROGUE;x{28,0,1;w1453,377,-8752,;R;n697;Z1455,
?DRUID;x{28,0,1;w1453,1100,-8776,;R;n690;Z1455,
?!PRIEST !PALADIN;#W+;w1453,810,-8579,20
qd323;w1453,855,-8529,;t269;a270;n715;Z1455,
w1453,836,-8556,;n244;a2923;Z1455,
#LL3
#W+;w1453,435,-8523,15;w1453,413,-8472,20;Z1455,
w1453,384,-8346,;t337;a538;U2794;i2794,1;n716;Z1455,
?HUNTER;x{28,0,1;w1453,553,-8416,;R;n694;Z1455,
?MAGE;#W+;z1455;i17031,1
#W+;w1453,559,-8383,25;w1453,521,-8351,;z1455
w1455,-1263,-4835,;n246;t2923
#LL4
w1455,-1152,-4821,;F164;n165
w1437,-827,-3818,;n717;t270;qo270
w1437,-832,-3828,;B164;n538
#W+;w1437,-818,-3830,8;qd942
qd942;w1437,-838,-3814,;n540;a943
w1437,-840,-3792,;n537;a289
qc98282;w1437,-881,-3769,;n226;t98282
w1437,-877,-3746,;n543;a470
#o;w1437,-877,-3746,;n543;t470;qc470
w1437,-735,-3761,;t279<HUNTER;a281;n536
w1437,-741,-3683,;t469;t484;a471;n227
#o;w1437,-743,-3684,;a98815;qd484;n227
w1437,-717,-3686,;n718;a98208
#W+;w1437,-815,-3701,20;w1437,-792,-3743,15
w1437,-797,-3732,;n719;a98221;a464
w1437,-838,-3688,;n720;a472
w1437,-863,-3586,;n545;a305
qd279;w1437,-948,-3289,;t281;a284
qd281;w1437,-952,-3201,;t284;a285
qd284;w1437,-966,-3107,;t285;a286
#W+;qo471;w1437,-1310,-2709,0;c471,1;m721
w1437,-969,-2969,;w1437,-1010,-2809,;c289,1;m722;c289,2;m723;c289,3;m724
#l;qo471;w1437,-1117,-2947,70;w1437,-1258,-2831,70;w1437,-1332,-2749,70;w1437,-1589,-2694,70;c471,1;m721
#WL5;w1437,-1663,-3002,0;w1437,-1953,-2964,0;w1437,-2168,-3063,0;c277,1;qo277;m232;m233;m234;m235;m236;m237
#LL5;w1437,-2220,-2854,;c470,1;qo470;m725;m726;m727
#W+;w1437,-1663,-3002,0;w1437,-1953,-2964,0;w1437,-2168,-3063,0;c277,1;qo277;m232;m233;m234;m235;m236;m237
#WL6;w1437,-2169,-3295,80
#W+;c464,1;m728;m729;m730;m731;m732;m733
c98221,1;w1437,-2275,-3322,-1;c98221,3;w1437,-2268,-3408,-1;c98221,2;w1437,-2435,-3438,-1;c98221,4;w1437,-1980,-3416,-1
#LL6;w1437,-2168,-3297,50;w1437,-2078,-3415,50;w1437,-2260,-3368,;c464,1;m728;m729;m730;m731;m732;m733
#W+;w1437,-1994,-3498,20
?!HUNTER;w1437,-1968,-3550,;n553;a294
t305;a306;w1437,-1999,-3590,;n554;a299;n241;w1437,-1994,-3592,
qd942;w1437,-1997,-3587,;c943,2
?HUNTER;#s;#LL7;qd942;c943,1;m549;m550
w1437,-1663,-3002,80;w1437,-1953,-2964,80;w1437,-2168,-3063,;c277,1;qo277;m232;m233;m234;m235;m236;m237
#QL5;qc277;w1437,-2721,-3261,;t277;n229;a275
qd277;w1437,-2721,-3261,;t277;n229;a275
qo335;w1437,-3069,-4224,;c335,2
?SHAMAN;#W+;w1437,-3086,-4196,10;w1437,-3103,-4213,12;w1437,-3098,-4243,7
?SHAMAN;qo94499;w1437,-3109,-4258,;n599;t94499;a94500
?SHAMAN;qd94499;w1437,-3109,-4258,;n599;a94500
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
h
#W+;w1437,-818,-3830,8
w1437,-838,-3814,;t943;n540;qc943
w1437,-840,-3792,;t289;a290;n537
#o;w1437,-880,-3770,;n226;a95647
w1437,-877,-3746,;n543;t470
?HUNTER;w1437,-844,-3763,;V;n542
qo286;w1437,-735,-3761,;n536;t286;a98189
qc471;w1437,-741,-3683,;t471;a98072;n227
qd471;w1437,-741,-3683,;a98072;n227
#W+;w1437,-815,-3701,20;w1437,-792,-3743,15
w1437,-797,-3732,;t464;t98221;t98189;a465;n719
w1437,-863,-3586,;n545;t306
?!HUNTER;#s;#l;#LL8;Ww1437,-1839,-3362,60;Ww1437,-1831,-3508,60;Ww1437,-1661,-3485,60;Ww1437,-1809,-3466,60;qd942;c943,1;m549;m550;m551;m552
?!HUNTER;#o;w1437,-1968,-3550,;n553;a294
?!HUNTER;#l;w1437,-1316,-3526,70;w1437,-1341,-3669,70;w1437,-1399,-3587,70;w1437,-1473,-3463,70;w1437,-1539,-3377,70;w1437,-1688,-3306,70;w1437,-1332,-3543,70;c294,1;m549;c294,2;m550
?!HUNTER;w1437,-1929,-3358,45;w1437,-1968,-3550,;t294;a295;n553
?!HUNTER;#WL9;c299,1;c299,2;c299,3;c299,4
?!HUNTER;#l;w1437,-1839,-3362,60;w1437,-1831,-3508,60;w1437,-1661,-3485,60;w1437,-1809,-3466,60;c295,1;m551;c295,2;m552
?!HUNTER;w1437,-1968,-3550,;t295;a296;n553
?!HUNTER;qc299;t299;w1437,-1994,-3592,;n241
?!HUNTER;G;qd299;a98216;w1437,-1994,-3592,;n241
?!HUNTER;#LL9;w1437,-1689,-3513,30;w1437,-1765,-3567,;c296,1;m555
?!HUNTER;#l;w1437,-1809,-3575,40;w1437,-1867,-3500,40;w1437,-1790,-3439,40;w1437,-1833,-3367,40;w1437,-1904,-3310,40;c299,1;c299,2;c299,3;c299,4
?!HUNTER;#o;G4;qo98216;w1437,-1839,-3596,;U279996;c98216,1;m734
?!HUNTER;#QL8;t296;n553;w1437,-1968,-3550,;t299;n241;w1437,-1994,-3592,
?!HUNTER;G;qd299;a98216;w1437,-1994,-3592,;n241
?!HUNTER;G4;qo98216;w1437,-1839,-3596,;U279996;c98216,1;m734
?!HUNTER;#o;qc98216;w1437,-1994,-3592,;t98216;n241
#W+;c275,1;m238;qo275
#LL10;w1437,-1051,-2785,25;w1437,-1028,-2798,;c290,1;m735
w1437,-981,-2799,15;w1437,-984,-2811,;t290;a292
#W+;c275,1;m238;qo275
#WL11;w1437,-1531,-3173,80;w1437,-2077,-3052,80;w1437,-2317,-2964,80;w1437,-2408,-3173,80;w1437,-2656,-3190,80;w1437,-1531,-3173,0;w1437,-2077,-3052,0;w1437,-2317,-2964,0;w1437,-2408,-3173,0;w1437,-2656,-3190,0;w1437,-1246,-2940,0;c275,1;m238;qo275;S118,0
?HUNTER;#s;#l;#LL12;Ww1437,-1839,-3362,60;Ww1437,-1831,-3508,60;Ww1437,-1661,-3485,60;Ww1437,-1809,-3466,60;qd942;c943,1;m549;m550;m551;m552
?HUNTER;G;qd299;a98216;w1437,-1994,-3592,;n241;S118,1<HUNTER
?HUNTER;G4;qo98216;w1437,-1839,-3596,;U279996;c98216,1;m734;S118,1<HUNTER
?HUNTER;#o;qc98216;w1437,-1994,-3592,;t98216;n241
w1437,-2431,-3309,;n557;a98245;a98246
?HUNTER;#LL11;#QL12;O;w1437,-2352,-3444,;t465;a474<HUNTER/WARLOCK/MAGE
?HUNTER;#LL11;#QL12;G;w1437,-2352,-3444,;t465;a474
?HUNTER/WARLOCK/MAGE;w1437,-2590,-3691,40;w1437,-2590,-3691,0;c474,1;m736
G3;w1437,-2590,-3691,40;w1437,-2590,-3691,0;c474,1;m736
w1437,-2602,-3653,;a98223
#l;w1437,-2656,-3190,0;w1437,-2709,-3442,0;w1437,-2649,-3368,0;w1437,-2575,-3130,0;w1437,-2600,-3024,0;w1437,-2501,-3050,0;c275,1;m238;qo275
w1437,-2721,-3261,;t275;n229;qc275
#o;qd275;w1437,-2721,-3261,;a95646;n229
G;w1437,-2721,-3261,;a98283;n229;qd275
#l;#LL13;#WL14;qo98072;c98072,1;m737;m738;m739;m740
#l;qo98283;G;w1437,-2950,-3179,70;w1437,-2891,-3058,70;w1437,-2777,-2940,70;c98283,1;m741
#LL14;#WL15;w1437,-3261,-3103,20
#s;#l;#LL16;Ww1437,-3276,-2945,60;Ww1437,-3179,-2996,60;Ww1437,-3137,-3190,60;Ww1437,-3261,-3103,60;c98245,1;m742;m743;c98246,1
#W+;G2;qo98283;w1437,-3276,-2945,;U280331
G2;qo98283;w1437,-3276,-2945,;c98283,2;m744
#l;qo98072;w1437,-2950,-3179,70;w1437,-2891,-3058,70;w1437,-2777,-2940,70;c98072,1;m737;m738;m739;m740
#LL15;#QL16;G;qc98283;w1437,-2721,-3261,;t98283;n229
#LL15;#QL16;w1437,-2431,-3309,;n557;t98246
w1437,-2431,-3309,;n557;t98245
G;qd98245;qd98246;w1437,-2431,-3309,;n557;a98291
G3;w1437,-2826,-3392,;a98293
#l;G3;w1437,-2897,-3382,70;w1437,-3006,-3390,70;w1437,-3141,-3443,70;w1437,-3243,-3454,70;c98291,1;m745;c98291,2;m746;c98291,3;m747;c98293,1
G;qc98291;w1437,-2430,-3309,;n557;t98291
w1437,-2555,-3973,0
#o;qc95646;w1437,-2721,-3261,;t95646;n229
#o;qo95810;U270865;a95810;t95810;a98824;w1437,-1994,-3592,;n241;i270865,1
#o;qd95810;a98824;w1437,-1994,-3592,;n241
#LL17
t472;n748;w1437,-2449,-2651,;a631;n749;w1437,-2453,-2650,
G3;a303;n750;w1437,-2443,-2650,;a304;n748;w1437,-2449,-2651,;a88756;n751;w1437,-2459,-2649,
#W+;G3;w1437,-2973,-2931,40;w1437,-2947,-2872,40;w1437,-2871,-2819,40;w1437,-2973,-2931,40;c303,1;m752;c303,2;m753;c303,3;m754;c303,4;m755;c88756,1
#l;G3;w1437,-2973,-2931,60;w1437,-2324,-2605,40;w1437,-2973,-2931,0;w1437,-2324,-2605,0;c304,1;m756
#l;G3;w1437,-2973,-2931,0;w1437,-2324,-2605,0;w1437,-2973,-2931,40;w1437,-2947,-2872,40;w1437,-2871,-2819,40;c303,1;m752;c303,2;m753;c303,3;m754;c303,4;m755;c88756,1
G;t88756;n751;w1437,-2459,-2649,;qc88756
G;w1437,-2443,-2650,;t303;n750;qc303
G;w1437,-2449,-2651,;t304;n748;qc304
w1437,-2452,-2496,;n757;a87318
#W+;qo87318
w1437,-2519,-2371,15;w1437,-2503,-2373,15;w1437,-2511,-2367,;t631;a632
#W+;w1437,-2523,-2380,5
qo87318;w1437,-2521,-2399,;n758;t87318;a88757
qd87318;w1437,-2521,-2399,;n758;a88757
qo88757;c88757,3;w1437,-2505,-2372,-1;c88757,1;w1437,-2518,-2374,-1;c88757,2;w1437,-2489,-2372,-1
qc88757;n758;t88757;w1437,-2521,-2399,;a88758
#o;qd88757;n758;w1437,-2521,-2399,;a88758
qo88758;w1437,-2454,-2495,;n757;t88758
w1437,-2453,-2650,;t632;a633;n749
#LL18
w1417,-2423,-2357,;a647;n759
w1417,-2461,-2362,;o4433,1,637;U4433;a637
#WL19;w1417,-2757,-2303,30
w1417,-2623,-2247,;c633,1
#LL19;w1437,-2453,-2650,;t633;a634;n749
#W+;w1417,-2517,-1275,150
w1417,-2517,-1275,;t634;n760
w1417,-2513,-1239,;P394;f14;n761;Z1417,1
#WL20;m194;m762;Z1417,1
?HUNTER !HUNTER;#WL21;m763;o3668,1,
w1417,-1577,-830,150;w1424,-556,-854,15;w1424,-600,-852,;t647;n764;Z1417,1
#o;#LL20;w1424,-556,-854,15;w1424,-600,-852,;t647;n764
#LL22
?HUNTER;w1424,-547,-854,;n765
?!HUNTER;#LL23;w1424,-512,-715,;p14;n168
?HUNTER;w1424,-745,-748,;r17264;m766
?HUNTER;#LL21;w1424,-547,-854,;n765
?HUNTER;w1424,-716,-817,60;w1424,-848,-565,60;w1424,-1027,-439,;m767;h;o3712,10,
?SHAMAN;#WL24;qo94500;w1424,-552,-1087,;z1439;x{29,.8,1
?SHAMAN;#WL24;qo94500;w1442,1466,2683,;F200;n516;x{29,.8,1
?SHAMAN;#LL24;qo94500;w1440,-270,2836,;c94500,1;U265772;x{29,.8,1
?!HUNTER;#LL25;h
#LL26
w1437,-827,-3818,;a321;n717;qd270
w1437,-827,-3818,;t292;a293;n717
#W+;w1437,-818,-3830,8
qd942;w1437,-838,-3814,;t943;n540
?HUNTER;w1437,-844,-3763,;V;n542
w1437,-890,-3917,;t321;a324;qd270
#o;qo95809;w1437,-880,-3770,;n226;t95809
w1437,-890,-3913,;c98208,1
w1437,-911,-3945,60;w1437,-811,-4105,60;w1437,-687,-4149,60;w1437,-911,-3945,;c324,1;m768;qd270
?HUNTER;w1437,-784,-4069,;x29,29000,;qc474;qc471;m768
?HUNTER;w1437,-784,-4069,;x29,31100,;i3348,{6;qc474;m768
?HUNTER;w1437,-784,-4069,;x29,31550,;i3625,{1;qc471;m768
?HUNTER;w1437,-784,-4069,;x29,33650,;i3625,{1;i3348,{6;m768
#LL27
w1437,-827,-3818,;t324;a322;n717;qd270
w1437,-718,-3687,;n718;t98208;a98209<!HUNTER
#o;w1437,-743,-3684,;t98815;qc98815;n227
w1437,-743,-3684,;t98072;qc98072;n227
w1437,-743,-3684,;t471;qc471;n227
?HUNTER/WARLOCK/MAGE;O;qc474;w1437,-797,-3732,;t474;t98223;n719
G;qc474;w1437,-797,-3732,;t474;t98223;n719
#o;qo98223;w1437,-797,-3732,;t98223;n719
#o;qc98293;w1437,-797,-3732,;t98293;n719
?SHAMAN;#o;qc94500;w1437,-784,-4069,;x30,0,;m768
#o;X474;X88756;X303;X304;X98293;X98291;X98297;X98216;X277
?HUNTER;#LL25;w1437,-782,-3793,;f6;n167;Z1455,
?HUNTER;X98815;X95646;X95647;X95772]] },
    { "F", "29-30 Ashenvale", 29, 30, "29-32 Duskwood", "!HUNTER", [[
#o;l29
#o;#s;X98815;X95646;X95647;X95772
#W+;w1437,-614,-3732,25
w1437,-578,-3723,;z1439
qo98209;w1439,492,6581,;n534;t98209
w1439,562,6343,;F517;n201
w1442,1434,2653,;n514;a1057
#W+;c1078,1;m769;m770;m771
#l;w1442,1487,552,70;w1442,1844,700,70;w1442,1559,940,70;w1442,1487,552,70;w1442,1844,700,70;w1442,1559,940,70;w1442,1559,940,0;c1057,1;m772;c1057,2;m773;c1057,3;m774;c1057,4;m775
#W+;w1443,1807,349,;z1443
w1443,1204,-14,40;w1443,1326,136,;P331;F517;n354
w1442,1434,2653,;t1057;n514;a1059
w1442,1466,2683,;F200;n516
?SHAMAN;qo94500;w1440,-270,2836,;c94500,1;U265772
w1440,-299,2796,;n482;a4581
w1440,-411,2767,;n487;a1054
#W+;w1440,-300,2970,30;w1440,-343,3079,30;w1440,-392,3194,30;w1440,-424,3229,30
w1440,-379,3266,0;w1440,-434,3375,0;w1440,-369,3447,0;w1440,-533,3277,0;w1440,-379,3266,60;w1440,-434,3375,60;w1440,-369,3447,60;w1440,-533,3277,60;w1440,-583,3277,;c1054,1;m530
qd970;w1440,190,3186,;n532;a973
qo973;w1440,243,2341,;c973,1;m531
w1440,418,2636,;n776;a1022
w1440,447,2623,;n777;a1021
qc973;w1440,190,3186,;n532;t973;a1140
qd973;w1440,190,3186,;n532;a1140
w1440,-411,2767,;n487;t1054;a1024;a1025
qd1034;w1440,-454,2682,;n490;a1035
w1440,-1387,2897,;t1024;n778;a1026
#W+;w1440,-1933,2989,60;w1440,-1748,3035,60;w1440,-1622,3166,60;w1440,-1633,3381,60;w1440,-1472,3412,60;w1440,-1933,2897,60;w1440,-1472,3412,;o5475,1,1026;qo1026;m779;m780
w1440,-1438,3312,;c1026,1
#W+;w1440,-1382,3284,15;w1440,-1339,3222,20
w1440,-1212,3169,;c1022,1
w1440,-2816,2950,;t1021;n781;a1031
w1440,-2797,3043,;c1031,1;m782
w1440,-3215,2954,;t4581;n783;a1011
w1447,-3881,2719,;P527;F200;n528
w1440,418,2636,;t1022;n776;a1037
w1440,447,2623,;t1031;n777;a1032
w1440,-1387,2897,;t1026;n778;a1027
#W+;c1025,4;m521;w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1188,2369,;c1025,3;m522;w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1188,2369,;c1025,2;c1025,1;m523;m524
w1440,-1171,2090,;a1016;n518
w1440,-882,1980,60;w1440,-1120,1980,60;w1440,-1257,1963,60;w1440,-1120,1980,;o12220,5,1016;m520
U5456;c1016,1
w1440,-1171,2090,;t1016;n518
w1440,-1188,2369,70;w1440,-1400,2233,70;w1440,-1424,2302,70;w1440,-1555,2228,70;w1440,-1188,2369,;c1025,4;m521;c1025,3;m522;c1025,2;m523;c1025,1;m524
qd1034;w1440,-2143,1514,;c1035,1;m526
w1440,-1932,1922,;a98027
#W+;c1027,1;m784;qo1027
w1440,-2642,1905,;c1011,1
#LL1;w1440,-2487,1921,60;w1440,-2325,1744,60;w1440,-2648,1867,60;w1440,-2544,1729,;c1027,1;m784
w1440,-3215,2954,;n783;t1011
#WL2;c1032,1
qo1140;w1440,-3005,2806,;c1140,2
#LL2;qo1140;w1440,-2843,2875,110;w1440,-2558,2862,100;w1440,-2142,2482,;c1140,1
w1440,-2995,2756,;c1032,1;m785;m786;m787;m788
w1440,-1387,2897,;t1027;n778;a1028
#W+;w1440,-1587,2675,20;w1440,-1608,2714,20
w1440,-1548,2782,;t1028;a1055
w1440,-1387,2897,;t1055;n778;a1029
qd1034;w1440,-454,2682,;n490;t1035
w1440,-411,2767,;t1025;t1029;n487;a1030
qo98027;w1440,-412,2752,;n529;t98027
w1440,-1372,1818,35;w1440,-1267,1790,45;qo1030
#W+;U5462;qo1030
w1440,-1232,1787,;U5462;t1030;a1045;n789
w1440,-1426,1825,50;w1440,-1457,1613,;c1045,2;m790;c1045,1;m791;o5388,1,1045;m791
#LL3;#WL4;w1440,-1372,1818,35;w1440,-1267,1790,45;qo1045
#W+;#QL3;U5462;qo1045
#LL4;w1440,-1232,1787,;U5462;t1045;a1046;n789
#W+;w1440,-411,2767,30;qo1046
w1440,-411,2767,;t1046;n487;qo1046
w1440,447,2623,;n777;t1032
qc1140;w1440,190,3186,;n532;t1140
#LL5;w1440,-284,2829,;F207;n208
#WL6;w1438,969,8795,;z1457
?MAGE;w1457,2509,9659,;R;n792;x{30,0,1
?PRIEST;w1457,2537,9654,;R;n586;x{30,0,1
?skip;w1457,2518,9584,10;w1457,2484,9646,15;w1457,2525,9663,;t1081;n793;qd1073
?WARRIOR;w1457,2317,9992,;R;n582;x{30,0,1
#LL6;w1457,2285,9962,;t1037;n794;a1038
w1457,2345,9679,10;w1457,2279,9651,;c1038,1
w1457,2285,9962,;t1038;n794;a1039
w1457,2518,9941,;n795;n796;n797
?DRUID;w1457,2570,10186,;R;n798;x{30,0,1
?ROGUE;w1457,2608,10113,8;w1457,2547,10084,;R;x{30,0,1;n583
?!MAGE;h
#LL7
?SHAMAN;#W+;w1437,-3086,-4196,10;w1437,-3103,-4213,12;w1437,-3098,-4243,7
?SHAMAN;qd94499;w1437,-3109,-4258,;n599;t94500;a94501
?SHAMAN;#W+;w1437,-2601,-4087,15;w1437,-2414,-4089,20;w1437,-2386,-4008,20;w1437,-2474,-4091,20;w1437,-2464,-4319,20;w1437,-2489,-4425,20;w1437,-2678,-4452,20;w1432,-2691,-4511,20;w1432,-2700,-4687,30;w1432,-3146,-4838,40
?SHAMAN;qd94499;w1432,-3146,-4838,;n598;t94501;a94502
?SHAMAN;w1432,-2930,-5425,;f6;n310;Z1432,1]] },
    { "F", "29-32 Duskwood", 29, 32, "32-33 Hillsbrad/Arathi", "", [[
?!MAGE !HUNTER;w1437,-782,-3793,;f6;n167;Z1455,
#o;#s;X98815;X95646;X95647;X95772
?SHAMAN;w1455,-1086,-4642,;n596;a94789;R
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4615,;R;n594
?MAGE;w1455,-961,-4716,;V;o17031,3,;n799
#o;qo98824;w1455,-1266,-4667,;t98824;n242
?WARLOCK/PALADIN;w1455,-1118,-4615,15<WARLOCK;w1455,-1112,-4599,<WARLOCK;w1455,-897,-4602,<PALADIN;R;n800<WARLOCK;n595<PALADIN
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?PRIEST;#W+;w1455,-894,-4659,8;w1455,-881,-4660,5;w1455,-896,-4653,;o5347,1,;n802
w1455,-1216,-4924,;t637;a683;n803
w1455,-1023,-4866,;t683;a686;n163
w1455,-1022,-5034,;t686;a689;n804
?HUNTER;w1455,-1199,-5035,15;w1455,-1200,-5041,;o7371,1,;n805
w1455,-1289,-5065,;a1179;n806
?SHAMAN;#WL2;n243;w1455,-1152,-4821,;f16;x{30,0,1
?SHAMAN;#WL2;w1417,-3037,-840,20;w1417,-3041,-782,20
?SHAMAN;#LL2;w1417,-3020,-795,;n807;t94789;x{30,0,1
?SHAMAN;w1417,-2513,-1239,;F608;n761;Z1417,1;x{30,0,1
?!MAGE;#WL3;w1455,-1330,-4844,5;s2257;Z1417,<SHAMAN
?MAGE;#WL3;w1455,-1330,-4844,5;z1453
#LL4;w1453,685,-8387,;t322;a325;n808;qd324
#s;#LL3;w1453,849,-8523,;t293;n281;qo293
w1453,860,-8511,;a1274;n809
?DRUID;w1453,1100,-8776,;R;r783;n690
?HUNTER;w1453,553,-8416,;R;n694;x{30,0,1
?HUNTER;w1453,553,-8422,;R;n810;x{30,0,1
#QL3;w1453,328,-8507,;t1274;a1241;n811
w1453,384,-8346,;t337;a538;U2794;i2794,1;n716
?HUNTER;#WL1;w1453,553,-8416,0;R;n694
w1453,397,-8982,;t1241;a1242;n812
w1453,576,-8854,;t1242;a1243;n220
w1453,615,-8932,;n607
w1453,615,-8932,;n607
w1453,660,-8815,;o4371,1,174;n612
w1453,660,-8815,;o2633,7,204;n612
?SHAMAN;qo94502;w1453,484,-8832,;F179;n184
?SHAMAN;#o;#WL5;#QL6;s919
?SHAMAN;#WL5;U6637
?SHAMAN;w1436,1423,-10798,;c94502,1
?SHAMAN;qd94499;w1436,1423,-10798,;t94502;a94503
?SHAMAN;#LL5;qd94499;w1436,1392,-10780,;n813;t94503;a94505
#LL1;w1453,484,-8832,-1;w1436,1037,-10628,-1<SHAMAN;F213;n184;n177<SHAMAN;Z1431,
w1431,-1272,-10587,;V;n624;qa174
w1431,-1321,-10581,;a174;t174;n625;i4371,1
w1431,-1321,-10581,;a175;qd174;n625
w1431,-1380,-10780,;t175;a177;qd174;n626
w1431,-1319,-10988,30;w1431,-1353,-11006,;c177,1;m629;qd174
w1431,-1321,-10581,;t177;qd174;n625
w1431,-1321,-10581,;a181;qd174;n625
w1431,-1212,-10573,;a173;n698
w1431,-1154,-10561,;a58;n620
#o;w1431,-1109,-10577,;t377;n214;qc377
w1431,-1161,-10516,;B814;n618
w1431,-1126,-10320,;t1243;a1244;n815
w1431,-949,-10519,60;w1431,-900,-10415,60;w1431,-808,-10390,60;w1431,-819,-10545,60;w1431,-992,-10555,60;w1431,-884,-10458,;c173,1;m816
w1431,-1200,-10581,;t173;a221;n698
w1431,-889,-10649,60;w1431,-819,-10440,60;w1431,-927,-10645,60;w1431,-824,-10458,;c221,1;m817
#W+;w1429,-1401,-9545,100
w1429,-1401,-9545,;t74;a75;n818
w1429,-1439,-9549,;c75,1
w1429,-1401,-9545,;t75;a78;n818
?Human PALADIN;qo1786;w1429,-984,-9130,;U6866;c1786,1;n819
?Human PALADIN;qc1786;w1429,-984,-9130,;t1786;a1787;n819
?Human PALADIN;qd1786;w1429,-984,-9130,;a1787;n819
?Human PALADIN;#l;qo1787;w1429,-1040,-9023,60;w1429,-1123,-9180,60;w1429,-998,-9194,60;c1787,1;m820
#W+;w1431,75,-10282,100
#W+;c101,2;m643
w1431,74,-10283,;t159;a133;n638
w1431,178,-10309,;c58,1;m821;c133,1;m822;m823;m824;c101,1;m822;m823;m824
w1431,74,-10283,;t133;a134;n638
#W+;c101,2;m643
#LL7;#WL8;U281145;a79363;m682
#WL8;#QL7;qo79363;c79363,1;m683;c79363,2;m684
#LL8;w1431,187,-11014,;c1244,1
#o;qo79363;w1431,245,-10975,;c79363,1;m683;c79363,2;m684
#LL9;#WL10;w1431,-263,-10899,0;w1431,7,-10807,0;w1431,391,-10811,0;w1431,-63,-10986,0;m634;U281142;a96138
#o;#WL11;#QL9;U281142;a96138;i281142,1
#o;#WL11;qo96138;c96138,1;m825;c96138,2;m826
#LL10;w1431,-69,-11091,;c134,1
#W+;w1431,-102,-11118,20;qo181
#LL11;w1431,-192,-11155,30;w1431,-161,-11225,;c181,1;m827;qo181
#o;#l;qo96138;w1431,-75,-11019,55;w1431,-86,-11082,55;w1431,-161,-11225,55;c96138,1;m825;c96138,2;m826
#LL12
#W+;w1431,-20,-10786,0;w1431,-95,-10699,0;w1431,61,-10606,0;w1431,-52,-10350,0;w1431,196,-10375,0;c101,2;m643;m837
#o;#W+;qo79362;c79362,1
w1431,214,-10522,80;w1431,283,-10563,70;w1431,426,-10561,70;w1431,411,-10487,70;w1431,339,-10576,70;w1431,236,-10561,70;w1431,194,-10475,70;w1431,261,-10564,;c101,3;m701;m702
w1431,-20,-10786,0;w1431,-95,-10699,0;w1431,61,-10606,0;w1431,-52,-10350,0;w1431,-20,-10786,50;w1431,-95,-10699,50;w1431,61,-10606,50;w1431,-52,-10350,50;w1431,196,-10375,;c101,2;m643;m837
#LL13;w1431,74,-10283,;t134;a160;n638
w1431,355,-10240,;a225
w1431,623,-10330,;t325;a55;n640;qd322
?DRUID;#W+;Z1450,;x{30,0,1
?DRUID;w1450,-2594,7867,;R;n653;x{30,0,1
h
#W+;w1431,-1161,-10516,;V;n618
w1431,-1158,-10517,;t78;a79;n699
?HUNTER;w1431,-1145,-10522,;V;n174
w1431,-1154,-10561,;t58;t79;a80;n620
w1431,-1125,-10560,;t80;a97;n621
w1431,-1128,-10574,;t225;a227;n838
#o;qc79362;w1431,-1128,-10574,;n622;t79362
#o;qc96138;w1431,-1128,-10574,;t96138;n838
#o;qc79363;w1431,-1128,-10574,;t79363;n838
w1431,-1109,-10552,;t160;a251;n839
w1431,-1128,-10574,;t251;n838;a401;t401;a252
w1431,-1109,-10552,;t252;n839
w1431,-1109,-10552,;a253;n839
w1431,-1154,-10561,;t97;a98;t227;a228;n620
w1431,-1200,-10581,;t221;a222;n698
#LL14;w1431,-1126,-10320,;t1244;a1245;n815
#s;#LL15;w1431,-1282,-10364,;c335,1;qo335
w1431,-1254,-10368,;c98,1;m840
#QL15;w1431,-1214,-10532,;t98;t101;n617
w1431,-1321,-10581,;t181;qd174;n625
w1431,-750,-11157,50
#WL16;w1431,-850,-11189,0;w1431,-822,-11055,0;w1431,-924,-11047,0;w1431,-898,-10949,0;o2794,1,337;m816;m817;m841;m842
w1431,-850,-11189,;w1431,-1108,-11014,0;c222,1;m843;c222,2;m841
#LL16;w1431,-850,-11189,0;w1431,-822,-11055,0;w1431,-924,-11047,0;w1431,-898,-10949,0;x31,38100,<!DRUID;x31,43180,<DRUID;m816;m817;m841;m842
w1431,-850,-11189,0;w1431,-822,-11055,0;w1431,-924,-11047,0;w1431,-898,-10949,0;o2794,1,337;m816;m817;m841;m842
w1431,-850,-11189,0;w1431,-822,-11055,0;w1431,-924,-11047,0;w1431,-898,-10949,0;H{1500;m816;m817;m841;m842
w1431,54,-10270,;c253,1;m844
#W+;U7297
w1431,377,-10318,;c55,1;U7297;m845;qo55
w1431,304,-10388,;c228,1;m706
w1431,623,-10330,;t55;qc55;n640
w1431,304,-10388,;c228,1;m706
#LL17
#W+;w1431,-371,-11293,0;w1434,-372,-11318,;z1434
#WL18;w1434,-353,-11528,0;a215;m828;m829
a583;n830;w1434,-55,-11617,;t583;n831;w1434,-55,-11629,
a185;n832;w1434,-52,-11620,;a190;n833;w1434,-48,-11617,
#W+;c190,1;m834
w1434,-38,-11701,50;w1434,96,-11675,50;w1434,194,-11552,50;w1434,-38,-11701,;c185,1;m835
w1434,-427,-11679,50;w1434,-507,-11696,50;w1434,-423,-11584,50;w1434,-374,-11664,50;w1434,-427,-11679,;c190,1;m834
#LL18;t185;n832;w1434,-52,-11620,;t190;n833;w1434,-48,-11617,
w1434,-207,-11297,;t215;qo215;n836
?DRUID;w1434,88,-11673,;x32,0,
?DRUID;#W+;Z1450,;x{32,0,1
?DRUID;w1450,-2594,7867,;R;n653;x{32,0,1
#LL19
#W+;h;H}0
w1431,-1154,-10561,;t228;qc228;n620
w1431,-1154,-10561,;qd228;a229;n620
w1431,-1109,-10552,;t253;qc253;n839
w1431,-1179,-10546,;t229;a231;qd228;n846
w1431,-1200,-10581,;t222;a223;n698
w1431,-1200,-10599,;t223;n847
#o;#W+;w1431,-1259,-10514,;F176;n215
#o;qo95795;w1433,-2240,-9247,;n225;t95795
#o;w1433,-2235,-9435,;f2;n180;Z1433,1
?!MAGE;w1431,-1259,-10514,;f2;n215;Z1431,1
?MAGE;#W+;w1453,802,-8999,;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
?MAGE;w1453,845,-9009,;a690;n848
?MAGE;w1453,835,-9102,;a1301;n849
?MAGE;qc1078;w1453,802,-8999,;t1078;n605
?MAGE;w1453,615,-8932,;n607
w1453,576,-8854,;t1245;a1246;n220
#LL20
?!MAGE;w1453,615,-8932,;n607
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?WARRIOR;w1453,323,-8689,;a1718;n695
?ROGUE;w1453,377,-8752,;R;n697
#W+;w1453,433,-8681,;t1246;a1447;a1;n850
w1453,433,-8681,;c1447,1;m850
w1453,433,-8681,;t1447;a1247;n850
w1453,576,-8854,;t1247;a1248;n220
?!MAGE;w1453,802,-8999,;t1078;qc1078;n605
?!MAGE;w1453,845,-9009,;a690;n848
?!MAGE;w1453,835,-9102,;a1301;n849
#W+;w1453,988,-8942,20;w1453,1015,-8979,15
qc335;w1453,1026,-8984,;t335;a336;n688
#o;qd335;w1453,1026,-8984,;a336;n688
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1041,-8983,;a1798;n591
?WARLOCK;w1453,1041,-8980,;a4738;n851
?PRIEST/PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?Human PALADIN;qo1787;w1453,862,-8517,;t1787;a1788;n852
?Human PALADIN;qd1787;w1453,862,-8517,;a1788;n852
?Human PALADIN;qo1788;w1453,846,-8546,;t1788;n691
?PRIEST;w1453,863,-8520,;R;n693
#o;#s;X1078;X98209
qo336;w1453,370,-8563,;t336;n853
w1453,457,-8540,20;i2794,1
w1453,437,-8383,20;i2794,1
w1453,384,-8346,;a337;t337;a538;U2794;i2794,1;n716
qd337;w1453,384,-8346,;a538;n716
?WARLOCK;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;a397;w1453,1026,-8984,;t397;w1453,1024,-8984,;n688;n854
?HUNTER;w1453,553,-8416,;R;n694
?!MAGE;w1453,559,-8383,25;w1453,521,-8351,;z1455
?MAGE;#W+;w1453,524,-8354,30;z1455
w1455,-1250,-4662,25;w1455,-1266,-4681,;a1453;n855
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3719,1,565;o2997,1,565;o4278,4,627;n856;n857;n858
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3719,1,565;o2997,1,565;o4278,4,627;n856;n857;n858
?SHAMAN;#W+;w1455,-1152,-4821,;F289;n165
?SHAMAN;qo94505;w1432,-3146,-4838,;n598;t94505
#LL21;w1455,-1152,-4821,-1;w1432,-2930,-5425,-1<SHAMAN;F164;n165;n310<SHAMAN;Z1437,
#o;X391;X388;X387;X377;X386;X378]] },
    { "F", "32-33 Hillsbrad/Arathi", 32, 33, "33-34 Thousand Needles", "", [[
#LL1
w1437,-837,-3813,;t1301;a1302;n859;Z1424,
#W+;w1437,-828,-3823,;t1248;a1249;a1;n860;m861;Z1424,
w1437,-836,-3791,;c1249,1;m861;Z1424,
#s;#LL2;w1437,-832,-3828,0;o2594,1,288;qa288;Z1424,
w1437,-828,-3823,;t1249;n860;Z1424,
w1437,-826,-3809,;a1250;n861;Z1424,
w1437,-828,-3823,;t1250;a1264;n860;Z1424,
#o;w1437,-840,-3792,;a288;t288;n537
w1437,-782,-3793,;f14;n167;Z1424,
#WL3;o3668,1,522;U3668;a522;m763
w1424,-611,-794,;a564;n862
qo538;w1424,-552,-818,;t538;n863
w1424,-544,-860,;a659;n864
w1424,-580,-846,;a536;n865
#LL4
w1424,-571,-857,;B866;n867
#LL5
w1424,-495,-974,50;w1424,-399,-957,50;w1424,-346,-1039,50;w1424,-230,-1078,50;w1424,-88,-1083,50;w1424,-363,-1034,;c536,1;m868;c536,2;m869
w1424,-580,-846,;t536;a559;n865
w1424,-495,-974,50;w1424,-399,-957,50;w1424,-346,-1039,50;w1424,-230,-1078,50;w1424,-88,-1083,50;w1424,-363,-1034,50;w1424,5,-1074,50;w1424,60,-1147,50;w1424,145,-1161,50;w1424,272,-1098,50;w1424,5,-1074,;c559,1;m870;m871;m868;m869
w1424,-580,-846,;t559;a560;n865
w1424,-516,-853,;t560;a561;n872
w1424,-474,-861,;a505;n873
w1424,-474,-861,;t522;qo522;n873
#LL3;w1424,-580,-846,;t561;a562;n865
w1424,-628,-980,60;w1424,-704,-951,60;w1424,-801,-1016,60;w1424,-839,-1167,60;w1424,-756,-1030,;c562,1;m874;c562,2;m875
w1424,-580,-846,;t562;a563;n865
#LL6;w1424,-499,-774,;o3713,4,1218;o2321,1,;n876;i3719,1;i2997,1
#LL6;w1424,-499,-774,;o3713,4,1218;n876;i3719,{1;i2997,{1
?HUNTER;w1424,-501,-778,;V;n877
w1424,-515,-785,;a565;i3719,1;i2997,1;n878
#W+;qo689;w1424,-388,-267,40
#W+;qo565;c565,4;m879;m880;m881;m882;i3719,1;i2997,1
qo689;w1424,-353,-165,50;w1424,-281,-300,50;w1424,-357,-234,;c689,1
qo565;w1424,-353,-165,50;w1424,-281,-300,50;w1424,-357,-234,;w1416,-381,287,0;w1416,-241,182,0;w1416,-90,514,0;c565,4;m879;m880;m881;m882;i3719,1;i2997,1
w1416,-177,-59,50
#WL7;w1416,-82,-79,0;c564,1;m883;c564,2;m884
#W+;c505,1;m279;c505,2;m280
w1416,-850,232,;a510;a511
#LL7;w1416,-849,232,90;w1416,-561,-31,90;w1416,-849,232,;w1416,-561,-31,0;c505,1;m279;c505,2;m280
w1416,-561,62,65;w1416,-450,37,65;w1416,-296,-133,65;w1416,-303,-200,65;w1416,-159,-56,65;w1416,-76,-88,65;w1416,-303,-200,;c564,1;m883;c564,2;m884
#LL8
w1416,-1216,219,;w1416,-1319,298,0;w1416,-1420,358,0;w1416,-1479,460,0;w1416,-1543,526,0;w1416,-1171,124,0;w1416,-1126,61,0;w1416,-1168,143,0;m885;o3712,10,555;m767
w1416,-1412,602,;w1416,-1403,526,0;w1416,-1451,563,0;w1416,-1025,785,0;w1416,-947,834,0;c564,2;m884
w1422,-1429,928,;P886;n887
#WL9;w1422,-1429,928,;f14;n887
w1424,-499,-774,;o2321,1,565;i2997,1;i3719,1;i3720,10;n876
w1424,-499,-774,;o3713,1,555;n876
qc565;w1424,-515,-785,;t565;n878
#LL9;w1424,-552,-818,;t511;a514;n863
w1424,-594,-852,;a555;t555;n888;i3712,10
w1424,-474,-861,;t505;t510;n873
w1424,-611,-794,;t564;n862
#LL10;w1424,-512,-715,;F394;n168;Z1417,
w1417,-2517,-1274,;a681;n760;m194
w1417,-2546,-1262,;t690;qo690;n889
w1417,-3033,-1426,;t659;a658;n890
#WL11;w1417,-1791,-1560,15;w1417,-1722,-1580,15;w1417,-1722,-1535,35;w1417,-1837,-1545,;o16084,1,;o16112,1,;o16113,1,;n891
?!HUNTER HUNTER;#WL12;w1417,-3051,-1597,;w1424,-844,-31,0;c658,1;m194
#LL11;w1417,-2064,-916,50;w1417,-1960,-870,50;w1417,-1999,-742,50;w1417,-2086,-832,50;w1417,-1987,-841,;c681,1;m892;c681,2;m893
?HUNTER;#W+;h
?HUNTER;#W+;w1424,-547,-854,;n765
?HUNTER;w1424,-512,-715,;F394;n168
?HUNTER;w1417,-2537,-1228,;V;n894
#LL12;w1417,-2517,-1274,;t681;n760
?HUNTER;#LL13;w1417,-2364,-1281,0;w1417,-2371,-1540,0;w1417,-2631,-1338,0;w1417,-2364,-1281,40;w1417,-2371,-1540,40;w1417,-2631,-1338,40;w1417,-2595,-1540,;r17265;m895
qc658;w1417,-3033,-1426,;t658;n890
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?!HUNTER;#W+;h
w1424,-512,-715,-1;w1417,-2513,-1239,-1;F164;n168<!HUNTER;n761]] },
    { "F", "33-34 Thousand Needles", 33, 34, "34-35 Stranglethorn Vale I", "", [[
#LL1
#W+;w1437,-690,-3871,25
w1437,-599,-3896,;z1445;Z1446,;Z1441,;Z1413,
#LL2
w1445,-4517,-3829,;p32;n896
?HUNTER;w1445,-4534,-3776,;V;n897
#LL3;w1445,-4539,-3722,;t1302;n898;qo1302
#LL4;t1264;a1265;w1445,-4541,-3732,;n899
w1445,-4448,-3646,;a1282;n900;qa1302
?HUNTER;w1445,-4440,-3626,;n901
w1445,-4471,-3616,;B902;n903
w1445,-4464,-3613,;a1135;l33<!HUNTER !ROGUE;n904
w1445,-4463,-3835,;o3713,3,1218;n905
w1445,-4110,-3474,;c1265,1;w1445,-4107,-3477,;t1265;a1266;w1445,-4107,-3477,;n329
w1445,-3885,-2953,;a1218;t1218;n906
#LL5;w1445,-3886,-2940,;a1219
w1445,-3350,-2896,;t1266;a1324;a1;n907;qd1264
w1445,-3350,-2896,;c1324,1;qo1324;m907
qc1324;w1445,-3348,-2884,;t1324;n329;t1267;n908
#s;X1324
#LL6
w1445,-2821,-3372,;a1177;n909
#LL7
a1284;w1445,-2535,-3701,;a1252;w1445,-2541,-3722,;a1253;w1445,-2531,-3735,
qo79008;w1413,-2075,-3381,;t79008
qd79008;w1413,-2077,-3374,;a79192
#W+;w1413,-1857,-4550,0;w1441,-1845,-4622,;z1441
w1441,-1785,-4681,;o5791,1,
#s;#LL8;U5791;a1100
#W+;w1441,-805,-4493,0;w1444,-779,-4491,50
w1444,-778,-4491,;p31;n910
#QL8;w1444,-788,-4524,;t1100;n268
w1444,-788,-4524,;t1059;n268;qo1059
#LL9;qo1135;w1441,-1011,-4970,40;w1441,-912,-4942,50;w1441,-918,-5090,50;w1441,-1017,-5095,50;w1441,-1202,-5188,50;w1441,-920,-5011,;c1135,1;m269;m270;m271
#LL10
#W+;w1441,-3856,-6233,100
w1441,-3856,-6233,;a1110;n911
a1104;n912;w1441,-3868,-6229,;t1179;a1105;w1441,-3872,-6229,;n324;qo1179
#o;a1104;n912;w1441,-3868,-6229,;a1105;w1441,-3872,-6229,;n324
w1441,-3961,-6193,;a1176;n913
#LL11;w1441,-4025,-6253,;a1175;n914
#o;c1176,1;m915;m916;w1441,-4283,-5891,0;c1105,1;m917;m918;m919;w1441,-4068,-5574,0;c1104,1;m920;m921;w1441,-3593,-6120,0;c1175,1;m922;w1441,-3667,-5724,0;c1078,1;w1441,-3667,-5724,0;c1175,2;m923;w1441,-3850,-6529,0;c1175,3;m924;w1441,-3850,-6529,0;c1110,1;qo1078
#l;w1441,-4283,-5891,0;w1441,-4068,-5574,0;w1441,-3667,-5724,0;w1441,-3593,-6120,0;w1441,-3850,-6529,0;c1176,1;m915;m916;c1105,1;m917;m918;m919;c1104,1;m920;m921;c1175,1;m922;c1175,2;m923;c1175,3;m924;c1110,1
w1441,-4025,-6253,;t1175;n914
w1441,-3961,-6193,;t1176;a1178;n913
t1104;n912;w1441,-3868,-6229,;t1105;n324;w1441,-3872,-6229,
#LL12
#LL13;w1441,-3856,-6233,;t1110;a1111;a5762;n911
#LL14
#W+;w1446,-3738,-7225,150
w1446,-3738,-7225,;P925;n926
#WL15;h
#LL16
qo1135;w1445,-4464,-3613,;t1135;n904
#W+;w1445,-4557,-3742,25
w1445,-4552,-3720,;t1219;a1220;n927
#LL15;w1445,-4556,-3735,;t1252;a1259;t1253;a1319;t1284;t1220;n928
t1282;w1445,-4556,-3735,;n928;qo1282
w1445,-4547,-3717,;t1259;a1285;n929
w1445,-4556,-3735,;t1285;n928
w1445,-4375,-3798,;t1319;a1320;n930
w1445,-4556,-3735,;t1320;n928
#LL17
?WARLOCK;w1445,-4517,-3829,;f80;n896
?!WARLOCK;#s;#WL18;c1177,1;m931;m932;m933;m934;m935;m936;m937
?!WARLOCK;#LL18;w1445,-3823,-2355,80;w1413,-3729,-835,;z1413
?WARRIOR;#W+;w1413,-3747,-1951,80;w1413,-4302,-1687,50
?WARRIOR;w1413,-4330,-1709,;t1718;a1719;n938
?WARRIOR;w1413,-4329,-1679,;c1719,2;c1719,1;m939;m940
?WARRIOR;w1413,-4330,-1709,;t1719;a1791;n938
w1413,-3724,-916,-1;w1413,-3729,-914,-1;n941;n942
?!WARLOCK;w1413,-3770,-898,;p80;n495
#LL19;w1413,-3729,-836,;t1178;a1180;n943
?WARLOCK;qo4736;w1413,-3711,-783,;t4736;n944
?WARLOCK;qo4738;w1413,-3711,-783,;t4738;n944
?WARLOCK;w1413,-3723,-786,;t1798;a1758;n945
w1413,-3797,-986,;t1111;a1112;t1039;a1040;n946;qd1038
#LL20;w1413,-3797,-986,;t1111;a1112;n946
#LL21;w1413,-3830,-997,;z1434]] },
    { "F", "34-35 Stranglethorn Vale I", 34, 35, "35-36 Desolace<HUNTER;36-38 Stranglethorn Vale II<HUNTER;35-37 Desolace<!HUNTER;36-38 Stranglethorn Vale II<!HUNTER", "", [[
w1434,540,-14298,;t1180;a1181;n947
#o;w1434,460,-14465,;t2904;qc2904;n261
qd1038;w1434,474,-14320,;t1040;a1041;n948
#o;w1434,417,-14417,;U213127;a95384;t95384;n949;i213127,1
w1434,490,-14453,;a605;n950
#LL1
w1434,495,-14458,;B951;n952
#o;qo98463;w1434,495,-14452,;t98463;n953
a213;n954;w1434,498,-14450,;a198;a201;a616;w1434,502,-14453,;n955
w1434,484,-14439,;t616;a578;t1181;a1182;n956
w1434,415,-14470,;a575;n957
w1434,425,-14492,;V;n958
w1434,464,-14478,;F179;n959
#WL2;w1431,355,-10240,;z1431
qo231;w1431,355,-10240,;t231
#WL2;w1431,-371,-11293,50
#WL3;w1434,-353,-11528,0;a215;m828;m829
#LL2;w1434,-203,-11314,;t198;n828
w1434,-205,-11310,;a203;a204;n960
w1434,-204,-11296,;a200;qd215;n836
?HUNTER;w1434,-204,-11296,;V;n961
#WL3;w1434,664,-11900,0;w1434,-873,-11545,0;c605,1;m962;m963;qo605
#WL3;w1434,141,-11543,0;w1434,-127,-11620,0;w1434,-383,-11756,0;c575,1;m964
a583;n830;w1434,-55,-11617,;t583;n831;w1434,-55,-11629,
w1434,-55,-11629,;n831;t5762
a185;n832;w1434,-52,-11620,;a190;n833;w1434,-48,-11617,
w1434,-38,-11701,50;w1434,96,-11675,50;w1434,194,-11552,50;w1434,-38,-11701,;c185,1;m835
w1434,-52,-11620,;t185;a186;n832
#W+;w1434,-646,-11605,0;c203,1;m965;c204,1;m966
#LL3;w1434,-592,-11575,;c204,2
#W+;qo200;qd215;w1434,-646,-11605,0;c203,1;m965;c204,1;m966
qo200;qd215;w1434,-566,-11567,;t200;a328
w1434,-646,-11605,;c203,1;m965;c204,1;m966
w1434,-762,-11841,;c186,1;m967
#WL4;c213,1;m968
w1434,-501,-11950,;o5851,1,1182;m969
#LL4;w1434,-544,-12034,;c1182,1
w1434,-662,-12132,75;w1434,-686,-11968,75;w1434,-550,-11892,75;w1434,-662,-12132,75;w1434,-686,-11968,;c213,1;m968
w1434,-427,-11679,50;w1434,-507,-11696,50;w1434,-423,-11584,50;w1434,-374,-11664,50;w1434,-427,-11679,;c190,1;m834
w1434,-205,-11310,;t203;t204;n960
w1434,-187,-11309,;a210;n970
w1434,-207,-11297,;t215;qo215;n836
w1434,-205,-11314,;t198;n828
#W+;w1434,141,-11543,0;w1434,-127,-11620,0;w1434,-383,-11756,0;c575,1;m964
a194;n831;w1434,-55,-11629,;t186;a187;n832;w1434,-52,-11620,;t190;a191;n833;w1434,-48,-11617,
w1434,141,-11543,60;w1434,-127,-11620,60;w1434,-383,-11756,60;w1434,141,-11543,60;w1434,-127,-11620,60;w1434,-383,-11756,60;w1434,-127,-11620,;c575,1;m964
w1434,212,-11717,;a97328
#W+;c191,1;m971
w1434,209,-11875,60;w1434,185,-12017,60;w1434,28,-11959,60;w1434,209,-11875,60;w1434,185,-12017,;c187,1;m972
#W+;c191,1;m971
w1434,281,-11696,60;w1434,345,-11543,60;w1434,421,-11679,60;w1434,421,-11866,60;w1434,319,-11645,;c191,1;m971
#W+;w1434,476,-11957,0;w1434,592,-11923,0;w1434,737,-11901,0;c605,1;m963;qo605
w1434,459,-11823,60;w1434,567,-11863,60;w1434,674,-11843,60;w1434,488,-11852,;c194,1;m973
w1434,476,-11957,50;w1434,592,-11923,50;w1434,737,-11901,50;w1434,592,-11923,;c605,1;m963;qo605
w1434,844,-12098,;c578,1
#LL5
#W+;k;n166
#W+;w1434,-55,-11629,80
t194;a195;n831;w1434,-55,-11629,;t187;a188;n832;w1434,-52,-11620,;t191;a192;n833;w1434,-48,-11617,
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
#W+;h
w1434,490,-14453,;t605;n950
t213;n954;w1434,498,-14450,;t201;t210;n955;w1434,502,-14453,
#o;w1434,502,-14453,;a627;t627;a622;i4278,4;n955
#o;qd627;w1434,502,-14453,;a622;n955
#LL6
w1434,483,-14439,;t1182;a1183;t578;a601;n956
#LL7
#o;w1434,417,-14417,;U213127;a95384;t95384;n949;i213127,1
w1434,415,-14470,;t575;a577;n957
w1434,425,-14492,;V;n958
#WL8;w1434,464,-14478,;F213;n959
qd1040;w1431,-1127,-10559,;t1041;a1042;n621
qd1040;w1431,-1197,-10595,;t1042;a1043;n847
#W+;w1431,-1143,-11088,30;qd1040
qd1040;w1431,-1152,-11141,;c1043,1
?!HUNTER;#W+;k;n166
#W+;w1431,-1197,-10595,150;qd1040
#LL8;qd1040;w1431,-1197,-10595,;t1043;n847
?MAGE;#W+;w1453,802,-8999,;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
?!MAGE;w1434,464,-14478,;f2;n959;Z1434,1
?!MAGE;w1431,-1259,-10514,;f2;n215;Z1431,1
#LL9
w1453,614,-8934,;n607
w1453,614,-8934,;n607
?!WARLOCK !SHAMAN;w1453,614,-8934,;o5996,1,;n607
?SHAMAN;w1453,614,-8934,;o17057,10,;n607
?PRIEST/PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?ROGUE;w1453,377,-8752,;R;n697
#W+;w1453,417,-8508,40
w1453,342,-8433,25;w1453,405,-8421,;t563;n974;qo563
w1453,384,-8346,;a337;t337;a538;U2794;i2794,1;n716
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
#o;w1453,635,-8391,;t2928;n182;qc2928
?!MAGE;#WL10;w1453,559,-8383,25;w1453,521,-8351,;z1455
?MAGE;#WL10;w1453,524,-8354,30;z1455
#o;w1455,-1250,-4662,25;w1455,-1266,-4681,;a1453;n855
w1455,-1304,-4631,;t514;n288
?WARLOCK;w1455,-1300,-4619,;t1758;n287
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?WARLOCK;w1455,-1118,-4615,15;w1455,-1112,-4599,;R;n800
?SHAMAN;w1455,-1086,-4642,;n596;R
qc689;w1455,-1022,-5034,;t689;a700;n804
X689
qd689;w1455,-1022,-5034,;a700;n804
#LL10;qd689;w1455,-1023,-4866,;t700;n163
#LL11]] },
    { "F", "35-36 Desolace", 35, 36, "36-38 Stranglethorn Vale II", "HUNTER", [[
#WL1;w1455,-1319,-4840,10;z1453;Z1443,;Z1442,
w1453,1330,-8645,;z1439;Z1443,;Z1442,
w1439,537,6369,10;w1439,562,6343,;F517;n201;Z1443,;Z1442,
#WL1;z1442
#W+;w1442,790,1193,25
qd79008;w1442,1256,1205,;t79192;a79980
#W+;w1442,1283,1262,15
qd79008;w1442,1311,1296,;t79980;a79974
#WL1;w1443,1807,349,;z1443
w1443,1209,2,40
w1443,1246,98,;a1437;n975
w1443,1326,136,;P331;n354
#LL1;w1443,1254,256,;B976;n332
?HUNTER;w1443,1239,248,;V;n977
w1443,1243,215,;a261;n275
w1443,1257,164,;t1453;a1458;a1454;n978
w1443,1233,126,;a1387;n979;w1443,1233,126,;a1382;n980;w1443,1236,124,
#LL2
w1443,953,-102,70;w1443,661,-77,70;w1443,723,-222,70;w1443,802,-300,70;w1443,908,-209,70;w1443,973,-85,;c1458,1;c1458,2;m981;m982;m983;m984
w1443,1257,164,;t1458;a1459;n978
#WL3;c1459,1;m985;m986;c1459,2;m987
w1443,1692,-83,;t1437;a1465
w1443,2467,-412,50;w1443,2485,-362,;a5741;n988
w1443,2610,-461,;t1454;a1455
#LL3;w1443,2612,-459,;a6161
#LL4
?!WARLOCK !SHAMAN;#o;#W+;i5996,1;U5996
w1443,2822,-393,70;w1443,2696,-525,70;w1443,2858,-585,70;w1443,2741,-495,;c6161,1;m989;m990
#W+;h;H}0
#LL5
#W+;s608
w1443,1257,164,;t1455;a1456;n978
w1443,1246,98,;t1465;a1438;a97284;n975
#WL6;c1459,1;m985;m986;c1459,2;m987
#WL7;w1443,1727,-414,110
#WL8;c97284,1;m991;c97284,2;m992;c97284,3;m993;c97284,4;m994
qo5741;w1443,1753,-452,;c5741,1;m995
#LL6;#W+;w1443,1747,-371,25
w1443,1767,-331,;t1438;a1439;n996
#W+;w1443,1836,-423,25
#LL7;w1443,1850,-420,;c1439,1;m997
#W+;w1443,1747,-371,25
#W+;w1443,1767,-331,;t1439;n996
w1443,1767,-331,;a1440;a1;n996
#LL8;w1443,1614,-475,;c1440,1;n996
#l;w1443,1797,-459,50;w1443,1734,-351,50;c97284,1;m991;c97284,2;m992;c97284,3;m993;c97284,4;m994
#LL9
#WL10;c1459,1;m985;m986;c1459,2;m987
w1443,1432,-716,;a5501;n998
#o;w1443,1497,-1402,;a5561;n999;l36
#LL11
w1443,1140,-1682,75;w1443,1302,-1814,75;w1443,1086,-1976,75;w1443,1086,-1784,75;w1443,915,-1521,75;w1443,1113,-1748,;c1387,1;c1382,1;m1000;m1001;m1002;m1003;m1004;m1005;m1006;m1007
w1443,1343,-2005,70;w1443,1356,-2297,70;w1443,1540,-2229,70;w1443,1356,-2297,;c261,1;m276
#LL12
#s;#LL13;#WL14;qo5561;w1443,1910,-1294,;w1443,1497,-1402,0;U13892;c5561,1;n1008;m1009;m1010;l36
#s;#WL14;#QL13;qc5561;w1443,1497,-1402,;t5561;n999
#LL14;w1443,1873,-1304,;c5501,1
qo5561;w1443,1910,-1294,;w1443,1497,-1402,0;U13892;c5561,1;n1008;m1009;m1010;l36
#s;#QL14;qc5561;w1443,1497,-1402,;t5561;n999
#LL10;w1443,1432,-716,;t5501;n998
#LL15
c1459,1;m985;m986;m1012;w1443,1068,-1437,80;w1443,1599,-1047,80;w1443,2372,-993,80;w1443,2273,-1802,;c1459,2;w1443,1887,-1272,70;w1443,1440,-1366,70;w1443,1362,-1611,70;w1443,1887,-1272,;m987
#LL16;qc5741;w1443,2485,-362,;t5741;n988
w1443,2485,-362,;a6027;n988;l37
#WL17;qo6161;c6161,2;m1013;m1014;m1015;m1016;m1017;m1018;m1019;l38<HUNTER
#WL17;qo1456;c1456,1;m1014;m1013;l38<HUNTER
#LL17;qo6027;w1443,2963,252,;c6027,1;m1020;l38<HUNTER
#W+;qo6161;c6161,2;m1013;m1014;m1015;m1016;m1017;m1018;m1019;l38<HUNTER
qo1456;w1443,2972,127,70;w1443,2845,200,70;w1443,2858,-22,70;w1443,2741,134,70;w1443,2849,212,;c1456,1;m1014;m1013;l38<HUNTER
qo6161;w1443,2972,127,70;w1443,2845,200,70;w1443,2858,-22,70;w1443,2741,134,70;w1443,2849,212,;c6161,2;m1013;m1014;m1015;m1016;m1017;m1018;m1019;l38<HUNTER
qc6161;w1443,2884,191,;t6161;l38<HUNTER
qc6027;w1443,2485,-362,;t6027;n988
#W+;h;H}0
s608
?HUNTER;#WL18;w1443,1283,217,;n1021
qd1455;w1443,1257,164,;t1456;a1457;n978
w1443,1243,215,;t261;a1052;n275
#LL19;w1443,1257,164,;t1459;n978
w1443,1233,126,;t1387;n979
w1443,1246,98,;t1440;t97284;n975
?HUNTER;#WL20;X6161
?HUNTER;#W+;X1456
?HUNTER;#LL20;w1443,2273,-1419,0;w1443,691,-22,0;r2975;m986
#W+;k;n166
w1443,2604,-1924,;t1382;n1011
w1443,2384,-2298,0;w1444,2284,-2509,;z1444
#WL21;w1444,2620,-2765,;k;n166
#LL21;w1444,3340,-4370,;p41;F925;n1029
#W+;w1441,-3856,-6233,100
w1441,-3856,-6233,;t1112;n911
w1441,-3872,-6229,;a1107;n324
w1441,-3961,-6193,;t1183;a1186;n913
w1441,-3968,-6199,;t1186;a1187;n1030
w1441,-3856,-6233,;a1114;n911
w1441,-3868,-6229,;t1114;n912
w1441,-3856,-6233,;a1115;n911
w1446,-3738,-7225,;f80;n926
w1413,-3836,-999,;z1434]] },
    { "F", "35-37 Desolace", 35, 37, "36-38 Stranglethorn Vale II", "!HUNTER", [[
#LL1;w1455,-1250,-4662,25;w1455,-1266,-4681,;a1453;n855
?WARRIOR;qo1791;w1455,-1152,-4821,;f14;n165
?WARRIOR;qo1791;w1416,-1471,251,;t1791;a1712;n399
?WARRIOR;qd1791;w1416,-1471,251,;a1712;n399
?WARRIOR;#W+;qd1791;k;n166;Z1437,;Z1455,
?WARRIOR;qd1791;w1424,-552,-1087,;z1439;Z1455,;Z1443,;Z1442,
?MAGE;r3565;Z1443,;Z1442,
?MAGE;#W+;r3565;w1457,2627,9946,;z1438;Z1443,;Z1442,
?MAGE;r3565;qn79192;w1438,842,8641,;F331;n198;Z1443,;Z1442,
?MAGE;#o;r3565;qo79192;w1438,842,8641,;F517;n198;Z1443,;Z1442,
?MAGE;z1453;Z1455,1
?!MAGE;#WL2;w1455,-1319,-4840,10;z1453;Z1439,;Z1443,;Z1442,
w1453,1330,-8645,;z1439;Z1443,;Z1442,;Z1453,1<MAGE
qo79192;w1439,537,6369,10;w1439,562,6343,;F517;n201;Z1443,;Z1442,
qn79192;w1439,537,6369,10;w1439,562,6343,;F331;n201;Z1443,;Z1442,
#W+;w1442,790,1193,25
qd79008;w1442,1256,1205,;t79192;a79980
#W+;w1442,1283,1262,15
qd79008;w1442,1311,1296,;t79980;a79974
#WL2;w1443,1807,349,;z1443
w1443,1209,2,40;S608,0
w1443,1254,256,;B976;n332
w1443,1243,215,;a261;n275
w1443,1257,164,;a1454;n978
#LL2;w1443,1257,164,;t1453;a1458;n978
w1443,1233,126,;a1387;n979;w1443,1233,126,;a1382;n980;w1443,1236,124,
w1443,1246,98,;a1437;n975
w1443,953,-102,70;w1443,661,-77,70;w1443,723,-222,70;w1443,802,-300,70;w1443,908,-209,70;w1443,973,-85,;c1458,1;c1458,2;m981;m982;m983;m984
w1443,1257,164,;t1458;a1459;n978
#WL3;c1459,1;m985;m986;c1459,2;m987
w1443,1692,-83,;t1437;a1465
w1443,2485,-362,;a5741;n988
w1443,2610,-461,;t1454;a1455
#LL3;w1443,2612,-459,;a6161
?!WARLOCK !SHAMAN;#o;#W+;i5996,1;U5996
?SHAMAN;#o;#W+;i17057,1
w1443,2822,-393,70;w1443,2696,-525,70;w1443,2858,-585,70;w1443,2741,-495,;c6161,1;m989;m990
#WL4;c1459,1;m985;m986;c1459,2;m987
w1443,1497,-1402,;a5561;n999
w1443,1140,-1682,75;w1443,1302,-1814,75;w1443,1086,-1976,75;w1443,1086,-1784,75;w1443,915,-1521,75;w1443,1113,-1748,;c1387,1;c1382,1;m1000;m1001;m1002;m1003;m1004;m1005;m1006;m1007
w1443,1343,-2005,70;w1443,1356,-2297,70;w1443,1540,-2229,70;w1443,1356,-2297,;c261,1;m276
w1443,2604,-1924,;t1382;a1384;n1011
w1443,1140,-1682,75;w1443,1302,-1814,75;w1443,1086,-1976,75;w1443,1086,-1784,75;w1443,915,-1521,75;w1443,1113,-1748,;m1000;m1001;m1002;m1003;m1004;m1005;m1006;m1007;H{0
#LL4;#W+;h
w1443,1243,215,;t261;a1052;n275
w1443,1257,164,;t1455;a1456;n978
w1443,1246,98,;t1465;a1438;a97284;n975
#WL5;c1459,1;m985;m986;c1459,2;m987
w1443,1086,-795,70;w1443,924,-885,70;w1443,1077,-963,70;w1443,933,-1092,70;w1443,1014,-915,;c1384,1;m1031;m1032;m1033;m1034;m1035;m1036;m1037;m1038
w1443,1432,-716,;a5501;n998
#LL5;#WL6;w1443,1727,-414,110
#WL7;c97284,1;m991;c97284,2;m992;c97284,3;m993;c97284,4;m994
w1443,1753,-452,;c5741,1;m995
#W+;w1443,1747,-371,25
w1443,1767,-331,;t1438;a1439;n996
#W+;w1443,1836,-423,25
#LL6;w1443,1850,-420,;c1439,1;m997
#W+;w1443,1747,-371,25
#W+;w1443,1767,-331,;t1439;n996
w1443,1767,-331,;a1440;a1;n996
#LL7;w1443,1614,-475,;c1440,1;n996
#l;w1443,1797,-459,50;w1443,1734,-351,50;c97284,1;m991;c97284,2;m992;c97284,3;m993;c97284,4;m994
#W+;c1459,1;m985;m986;c1459,2;m987
w1443,2485,-362,;t5741;a6027;n988
#WL8;w1443,2879,140,225
#WL8;c6161,2;m1013;m1014;m1015;m1016;m1017;m1018;m1019
#WL8;c1456,1;m1014;m1013
#LL8;qo6027;w1443,2963,252,;c6027,1;m1020
#W+;c6161,2;m1013;m1014;m1015;m1016;m1017;m1018;m1019
w1443,2972,127,70;w1443,2845,200,70;w1443,2858,-22,70;w1443,2741,134,70;w1443,2849,212,;c1456,1;m1014;m1013
w1443,2972,127,70;w1443,2845,200,70;w1443,2858,-22,70;w1443,2741,134,70;w1443,2849,212,;c6161,2;m1013;m1014;m1015;m1016;m1017;m1018;m1019
w1443,2884,191,;t6161
#WL9;c1459,1;m985;m986;c1459,2;m987
qc6027;w1443,2485,-362,;t6027;n988
w1443,2604,-1924,;t1384;a1370;n1011
#LL9;#W+;c5501,1
w1443,1910,-1294,;w1443,1497,-1402,0;U13892;c5561,1;n1008;m1009;m1010;l36
w1443,1873,-1304,;c5501,1
qc5561;w1443,1497,-1402,;t5561;n999
X5561;x{36,0,1
#W+;c1459,1;m985;m986;c1459,2;m987
w1443,1244,-1961,50;w1443,1046,-1811,50;w1443,974,-1904,50;w1443,902,-1727,50;w1443,1244,-1961,50;w1443,1046,-1811,50;w1443,974,-1904,50;w1443,902,-1727,50;w1443,1046,-1811,;c1370,1
w1443,1887,-1272,70;w1443,1440,-1366,70;w1443,1362,-1611,70;w1443,1887,-1272,;c1459,2;m987
#W+;c1459,1;m985;m986;m1012
w1443,1432,-716,;t5501;n998
w1443,1068,-1437,80;w1443,1599,-1047,80;w1443,2372,-993,80;w1443,2273,-1802,;c1459,1;m985;m986;m1012
#W+;k;n166
#W+;w1443,2604,-1924,80
w1443,2604,-1924,;t1370;a1373;n1011
?!WARLOCK;h
w1443,1257,164,;t1456;a1457;n978
w1443,1257,164,;t1459;n978
w1443,1233,126,;t1387;n979
w1443,1246,98,;t1440;t97284;n975
w1443,1326,136,;F925;n354
#W+;w1441,-3856,-6233,100
w1441,-3856,-6233,;t1112;n911
w1441,-3961,-6193,;t1183;a1186;n913
w1441,-3968,-6199,;t1186;a1187;n1030
w1441,-3856,-6233,;a1114;n911
w1441,-3868,-6229,;t1114;n912
w1441,-3856,-6233,;a1115;n911
#W+;w1446,-3738,-7225,;f80;n926
w1413,-3836,-999,;z1434]] },
    { "F", "36-38 Stranglethorn Vale II", 36, 38, "38-39 Swamp of Sorrows", "", [[
#LL1
#s;#LL2;w1434,527,-14426,-1;w1434,529,-14422,-1;n1039;n1040
#s;#LL3;w1434,527,-14426,-1;w1434,529,-14422,-1;n1039;n1040
#o;w1434,417,-14417,;U213127;a95384;t95384;n949;i213127,1
?!WARLOCK !SHAMAN;#QL3;w1434,524,-14418,;o5996,1,
#QL3;w1434,495,-14458,;B951;n952
#LL4
#QL3;t1115;w1434,502,-14453,;n955;qo1115
#QL3;a189;w1434,498,-14450,;n954
w1434,483,-14439,;a601;n956
w1434,415,-14470,;a577;n957;qd575
w1434,425,-14492,;V;n958
w1434,464,-14478,;F179;n959
w1431,623,-10330,;t325;a55;n640;qo325
#o;w1431,623,-10330,;a55;n640;qd325;qa55
w1431,304,-10388,;c228,1;m706;qo228
#W+;U7297
w1431,377,-10318,;c55,1;U7297;m845;qo55
w1431,623,-10330,;t55;qc55;n640
X55
#W+;w1431,-371,-11293,0;w1434,-372,-11318,40;w1434,-244,-11384,;s99
a574;n960;w1434,-205,-11310,;a207;n1041;w1434,-193,-11320,
qd215;w1434,-207,-11297,;a200;n836
?HUNTER;w1434,-204,-11296,;V;n961
#o;qo622;w1434,-187,-11309,;t622;n970
a195;n831;w1434,-55,-11629,;a188;n832;w1434,-52,-11620,;a192;n833;w1434,-48,-11617,;qd194;qd187;qd191
#o;a195;n831;w1434,-55,-11629,;qd194
#o;a188;n832;w1434,-52,-11620,;qd187
#o;a192;n833;w1434,-48,-11617,;qd191
qd215;w1434,-566,-11567,;t200;a328
w1434,-604,-11505,;n1042;a97047
#WL5;w1434,-734,-11492,30
#WL6;qo574;o4306,15,4449;c574,1;m1043;c574,2;m1044
#W+;qo97047;c97047,1;m1045;m1046
qo97047;w1434,-945,-11498,;c97047,2
qd215;w1434,-945,-11490,;t328;a329
#LL6;qo97047;w1434,-891,-11399,;c97047,1;m1045;m1046
#l;#LL5;qo574;w1434,-743,-11462,40;w1434,-835,-11499,40;o4306,15,4449;c574,1;m1043;c574,2;m1044
qc97047;w1434,-604,-11505,;n1042;t97047;a97048
#o;qd97047;w1434,-604,-11505,;n1042;a97048
?WARRIOR;w1434,-619,-11577,;c1712,1;qo1712;m966
?WARRIOR;w1434,-619,-11577,;c1712,1;qo1712;m966
#l;w1434,-883,-12145,0;w1434,-893,-12018,0;w1434,-897,-12168,0;w1434,-817,-12190,0;w1434,-842,-12343,0;w1434,-683,-12458,0;w1434,-651,-12283,0;w1434,-82,-12755,0;c192,1;m1047;qo192
#W+;c195,1;m1048;qo195
w1434,-375,-12098,70;w1434,-313,-12437,70;w1434,-146,-12556,70;w1434,-274,-12326,70;w1434,-307,-12100,70;w1434,-334,-11835,75;w1434,-274,-12326,;c577,1;m1049;qo577
w1434,-210,-12041,70;w1434,-139,-12228,70;w1434,36,-12282,70;w1434,219,-12117,;c195,1;m1048;qo195
w1434,164,-11902,;c188,1;m1050;qo188
#WL7;qo1712<WARRIOR;c189,1;c1712,2;o4306,15,4449;m1051;m1052;m1053;m1054;m1055;m1056;m1057
#WL7;qn1712<WARRIOR;c189,1;o4306,15,4449;m1051;m1052;m1053;m1054;m1055;m1056;m1057
#o;#W+;w1434,340,-11982,70
w1434,340,-11982,;c207,1
#o;#WL8;s102
#s;#l;#LL9;qo97328;Ww1434,647,-11549,70;Ww1434,657,-11705,70;Ww1434,565,-11689,70;Ww1434,586,-11561,70;c97328,1
w1434,724,-11713,;a97329;n1058
#WL8;c97329,1;m1051;m1052;m1053;m1054;m1055;m1056;m1057
w1434,757,-11680,;c207,3
#LL7;w1434,643,-11548,;c207,4
qo1712<WARRIOR;w1434,601,-11703,75;w1434,589,-11595,75;w1434,689,-11694,;w1434,592,-11567,0;c189,1;c1712,2;o4306,15,4449;m1056;m1054;m1051;m1055
#LL8;qn1712<WARRIOR;w1434,601,-11703,75;w1434,589,-11595,75;w1434,689,-11694,;w1434,592,-11567,0;c189,1;c1712,2;o4306,15,4449;m1056;m1054;m1051;m1055
#l;Ww1434,647,-11549,70;Ww1434,657,-11705,70;Ww1434,565,-11689,70;Ww1434,586,-11561,70;c97329,1;m1051;m1052;m1053;m1054;m1055;m1056;m1057
#QL9;w1434,724,-11713,;t97329;a97331;n1058
c97331,1;n1058
#o;#W+;w1434,874,-12140,125
w1434,874,-12140,;c601,1;m1059
?!WARLOCK !SHAMAN;#o;#WL10;i5996,1;U5996
?SHAMAN;#o;#WL10;i17057,1
#LL11
#WL10;w1434,632,-12407,0;w1434,460,-12411,0;w1434,600,-12194,0;w1434,466,-12198,0;w1434,483,-12253,0;w1434,536,-12324,0;w1434,529,-12422,0;w1434,564,-12421,0;w1434,583,-12436,0;w1434,654,-12447,0;w1434,686,-12388,0;w1434,605,-12339,0;U5996;o4611,9,705
?HUNTER;#WL10;w1434,663,-12209,0;U5996;c1107,1;m1060;m1061;m1062;m1063;qo1107
#LL10;w1434,641,-12142,;c207,2
?HUNTER;#W+;w1434,663,-12209,0;U5996;c1107,1;m1060;m1061;m1062;m1063;qo1107
w1434,632,-12407,90;w1434,460,-12411,90;w1434,600,-12194,90;w1434,466,-12198,;U5996;o4611,9,705
?HUNTER;w1434,663,-12209,80;w1434,523,-12300,80;w1434,651,-12326,80;w1434,663,-12209,;U5996;c1107,1;m1060;m1061;m1062;m1063;qo1107
#o;w1434,592,-11567,;x37,53000,;qc329
#o;w1434,592,-11567,;x37,57500,;qa215
#LL12
#W+;k;n166
#W+;w1434,-242,-11356,50
w1434,-193,-11320,;t207;a205;n1041
qd215;w1434,-207,-11297,;t574;a202;t329;a330;n836
w1434,-207,-11297,;t574;a202;n836
?HUNTER;w1434,-204,-11296,;V;n961
qd215;w1434,-182,-11313,;t330;a331;n1064
qd215;w1434,-207,-11297,;t331;n836
#W+;w1434,-55,-11629,80
t195;a196;n831;w1434,-55,-11629,;t188;n832;w1434,-52,-11620,;t192;a193;n833;w1434,-48,-11617,;qd194;qd187;qd191
#o;t195;n831;w1434,-55,-11629,;qo195
#o;a196;n831;w1434,-55,-11629,;qa196;qd195
#o;t188;n832;w1434,-52,-11620,;qo188
#o;t192;n833;w1434,-48,-11617,;qo192
#o;a193;n833;w1434,-48,-11617,;qa193;qd192
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
#WL13;h
#LL14
qd1114;t189;n954;w1434,498,-14450,;a1116;n955;w1434,502,-14453,
w1434,498,-14450,;t189;n954
#LL13;w1434,483,-14439,;t601;a602;n956
w1434,415,-14470,;t577;n957;qo577
qo97048;w1434,454,-14430,;n1065;t97048
#o;w1434,417,-14417,;U213127;a95384;t95384;n949;i213127,1
qc97328;w1434,540,-14298,;t97328;n947
qo97331;w1434,724,-11713,;t97331;n947
w1434,425,-14492,;V;n958
x38,0,
?!MAGE;#LL15;w1434,464,-14478,;f2;n959
?WARRIOR;w1453,596,-8832,;o15327,1,;n1066
?MAGE;#W+;z1453
?MAGE;w1453,885,-9006,;R;n686;n687]] },
    { "F", "38-39 Swamp of Sorrows", 38, 39, "39-40 Alterac/Arathi", "", [[
#LL1
?!MAGE;#WL2;w1453,614,-8934,;n607
?!MAGE;#o;w1453,674,-8868,;B608;n609;qn1116
?WARLOCK;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1036,-8975,;V;n590
w1453,823,-9080,;a1260;n1067
w1453,834,-8842,25;w1453,823,-8856,;a1363;n1068
w1453,830,-8851,;t1363;a1364;n1069;l40
?PRIEST/PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
w1453,516,-8464,;a1448;n406
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?ROGUE;w1453,377,-8752,;R;n697
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
?MAGE;#WL2;w1453,614,-8934,;n607
#LL2;w1453,484,-8832,;F213;n184
w1431,-1154,-10561,;t228;a229;n620;qo228
#o;w1431,-1154,-10561,;a229;n620;qd228;qa229
w1431,-1179,-10546,;t229;n846;qo229
#LL3;#WL4;w1431,-1590,-10460,0;w1435,-2374,-10541,;z1435
#WL5;#QL3;m1070
#W+;qd1115;w1435,-2543,-10564,100;w1435,-2543,-10564,0;c1116,1;m1071;m1072
#LL4;w1435,-2836,-10536,;a1396;n1073
#WL6;qo1364;c1364,1;m1074;m1075;m1076;m1077;l40
#WL7;w1435,-2870,-10291,0;c1396,1;m1078;c1396,2;m1079;c1396,3;m1080
#l;w1435,-2976,-10212,70;w1435,-3023,-10322,70;w1435,-3102,-10213,70;w1435,-3153,-10123,70;w1435,-3259,-10182,70;w1435,-3383,-10218,70;w1435,-3496,-10183,70;U6196;o6196,1,1392;a1392;m1081
#LL6;w1435,-2819,-10101,;t1392;a1389;n1082
#WL7;qo1364;w1435,-2585,-10210,0;w1435,-2507,-10179,0;w1435,-2519,-10109,0;w1435,-2422,-10116,0;c1364,1;m1074;m1075;m1076;m1077;l40
#LL7;w1435,-2604,-10474,70;w1435,-2507,-10609,70;w1435,-2604,-10596,70;w1435,-2549,-10520,;w1435,-3640,-10456,0;c1116,1;qd1115;m1071;m1072;m1083;m1084;m1085
c1396,1;m1078;w1435,-2750,-10318,70;w1435,-2833,-10174,70;w1435,-3117,-10153,70;w1435,-3007,-10382,70;w1435,-2833,-10422,70;w1435,-2833,-10174,70;w1435,-3117,-10153,70;w1435,-3007,-10382,70;w1435,-2833,-10422,;c1396,2;m1079;w1435,-2663,-10456,70;w1435,-2796,-10563,70;w1435,-2984,-10413,70;w1435,-2833,-10340,70;w1435,-3085,-10080,70;w1435,-3232,-10269,70;w1435,-2833,-10340,;c1396,3;m1080;w1435,-2746,-10269,70;w1435,-2994,-10447,70;w1435,-3319,-10229,70;w1435,-2824,-10159,70;w1435,-2755,-10535,70;w1435,-3232,-10257,
#LL8;w1435,-2836,-10536,;t1396;a1421;n1073
#WL5;qo1364;c1364,1;m1074;m1075;m1076;m1077;l40
#W+;w1435,-3537,-10091,200
#WL9;qo1373;w1435,-3715,-9957,0;w1435,-3611,-9975,0;c1373,1;m1086
#WL10;qo1389;w1435,-3674,-9963,0;c1389,1
qo1421;w1435,-3702,-9901,;c1421,1
w1435,-3725,-9898,;a1393;n1087
#LL9;qo1393;w1435,-3440,-10074,;c1393,1;n1087
#LL10;qo1373;w1435,-3715,-9957,0;w1435,-3715,-9957,55;w1435,-3611,-9975,;c1373,1;m1086
qc1393;w1435,-3319,-10229,;t1393
qc1389;w1435,-2819,-10101,;t1389;n1082
#o;x{39,0,1;X1389
#o;qo1389;w1435,-3717,-9956,70;w1435,-3627,-9972,70;w1435,-3540,-10020,70;w1435,-3489,-10053,70;w1435,-3540,-10020,;c1389,1
#o;qc1389;w1435,-2819,-10101,;t1389;n1082
qc1421;w1435,-2836,-10536,;t1421;n1073
#LL5;w1435,-3760,-10340,;c1448,1
qn79974<!SHAMAN !MAGE;w1435,-2870,-10291,;H{0;Z1435,1
?!SHAMAN !MAGE;qo79974;w1435,-2870,-10291,;Z1435,1;H{600
#WL11;qn79974<!SHAMAN !MAGE;h;Z1435,1;b35
#o;#WL11;qn79974<!SHAMAN !MAGE;h;b16509
?!SHAMAN !MAGE;#WL12;qo79974;w1435,-2985,-10650,0;w1419,-2983,-10733,;z1419
?!SHAMAN !MAGE;#o;qo79974;qc1364;w1419,-3508,-10995,;t1364;n1088
?!SHAMAN !MAGE;qo79974;qc1116;w1419,-3437,-11110,;P1089;f19;n407
?!SHAMAN !MAGE;#LL12;qo79974;w1419,-3437,-11110,;P1089;f2;n407
?ROGUE;w1434,510,-14451,;R;n1090;Z1453,
#LL13;qc1116;w1434,502,-14453,;t1116;n955;Z1453,
qd1115;w1434,502,-14453,;a1117;n955;Z1453,
?!MAGE;#LL11;Z1453,;w1434,464,-14478,;f2;n959;Z1453,
?MAGE;#W+;w1434,464,-14478,;z1453;Z1453,
?MAGE MAGE;#LL14;w1453,885,-9006,;R;n686;n687
#LL15
#s;#LL11;w1453,614,-8934,;n607
w1453,614,-8934,;n607
?HUNTER;#o;w1453,706,-8795,;V;o11307,1,;n606;e;i11307,{1
?PRIEST;#W+;#QL11;w1453,787,-8907,40;w1453,805,-8863,;o5238,1,;n1091
?PRIEST/PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
w1453,437,-8346,;a543;n445
w1453,516,-8464,;t1448;a1449;n406
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
?!MAGE;#WL16;w1453,559,-8383,25;w1453,521,-8351,;z1455
?MAGE;#W+;w1453,524,-8354,30;z1455
w1455,-1250,-4662,25;w1455,-1266,-4681,;t1457;n855;qo1457
w1455,-1304,-4631,;a525;n288;qd514
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?SHAMAN;#o;w1455,-1086,-4642,;n596;R
#WL16;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3853,1,1203;n856;n857;n858;Z1455,1
?!WARLOCK !SHAMAN;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o5996,1,664;n856;n857;n858
?SHAMAN;w1453,614,-8934,;o17057,10,;n607
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;n856;n857;n858
?WARRIOR;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o4479,8,1714;o4480,8,1714;o4481,8,1714;n856;n857;n858
qo79974;w1455,-1152,-4821,;F289;n165;Z1455,1
?!MAGE;qo79974;w1432,-2974,-5378,;B1092;n1093
#W+;qo79974;w1432,-3125,-4719,50;w1432,-3176,-4678,60;w1432,-3356,-4725,8
qo79974;w1432,-3357,-4725,;t79974;a79975
#o;qd79974;w1432,-3357,-4725,;a79975
?MAGE;qo79975;z1455;Z1432,1
?!MAGE;qo79975;h;Z1432,1
#LL16;w1432,-2930,-5425,-1;w1455,-1152,-4821,-1;F394;n310;n165]] },
    { "F", "39-40 Alterac/Arathi", 39, 40, "40-40 Dustwallow Marsh;40-40 Dustwallow Marsh2", "", [[
#LL1
#o;w1417,-2546,-1262,;t690;qo690;n889
w1417,-2530,-1279,;a691;n1094;l40
#o;w1417,-3117,-943,;U4614;a635;i4614,1
#o;w1417,-3117,-943,;t635;qo635
w1417,-3117,-943,;a642
#o;#W+;o4278,4,627
w1417,-3696,-1093,50;w1417,-3819,-1083,40;w1417,-3859,-986,40;w1417,-4003,-887,25;w1417,-3901,-876,;c642,1;m1095;m1096;m1097
#o;w1417,-4003,-887,25;w1417,-3901,-876,;o4278,4,627
w1417,-3901,-876,;t642;a651
#WL2;w1417,-3399,-1082,140
?WARRIOR;#W+;o4481,8,1712;m395;qo1712
#LL2;w1417,-3268,-847,;c651,2
?WARRIOR;w1417,-3295,-824,40;w1417,-3224,-824,40;w1417,-3238,-883,40;w1417,-3296,-869,40;w1417,-3272,-848,;o4481,8,1712;m395;qo1712
c691,1;m1098;m1099;m1100;m1101;w1417,-3477,-1709,70;w1417,-3399,-1812,70;w1417,-3173,-1874,70;w1417,-3075,-1855,70;w1417,-3179,-1759,70;w1417,-3263,-1669,;c691,2;m1099;w1417,-3477,-1709,70;w1417,-3399,-1812,70;w1417,-3173,-1874,70;w1417,-3075,-1855,70;w1417,-3179,-1759,70;w1417,-3263,-1669,;c691,3;m1100;w1417,-3328,-1955,30;w1417,-3322,-2041,;m1101;qo691
qc658;w1417,-3033,-1426,;t658;n890
qd658;a657;n890;w1417,-3033,-1426,;t657;a660;a1;n1102;w1417,-3035,-1427,
qd658;c660,1;n1102
#LL3;qd658;w1417,-3033,-1426,;t660;a661;n890
#WL4;qo658;c658,1;m194
?WARRIOR;#W+;o4480,8,1712;m396;qo1712
w1417,-2740,-1351,;c651,3
?WARRIOR;w1417,-2765,-1348,40;w1417,-2702,-1385,40;w1417,-2721,-1308,40;w1417,-2743,-1360,;o4480,8,1712;m396;qo1712
w1417,-2530,-1279,;t691;n1094;qc691
G;w1417,-2546,-1262,;a693;n889;qd691
#W+;G;w1417,-2818,-2001,30
G;w1417,-2838,-2098,;c693,1;m1103;qd691
?skip;#W+;G;w1417,-2826,-2073,;S316,1
G;w1417,-2546,-1262,;t693
#LL4;w1417,-2513,-1239,;f14;n761;Z1424,
#WL5;o3668,1,522;U3668;a522;m763
w1424,-552,-818,;t538;n863;qo538
qo661;w1424,-544,-860,;n864;t661
w1424,-571,-857,;B866;n867
w1424,-580,-845,;n278;t1052;qo1052
#LL5;w1424,-516,-853,;a500;n872
?skip;w1424,-516,-853,;a504;n872;qd500
w1424,-474,-861,;t522;qo522;n873
D!SM;w1424,-474,-861,;a523;qd522;n873
w1424,-474,-861,;t525;a537;a512;n873;qo525;qd510
#o;w1424,-474,-861,;t525;a537;n873;qo525
#o;w1424,-474,-861,;a537;n873;qd525
#o;w1424,-474,-861,;a512;n873;qd510
w1424,-552,-818,;a540;n863;qd538
#W+;w1416,190,-28,20;w1416,239,140,25
w1416,369,346,30;w1416,387,385,;t602;a603;n1104
#o;#WL6;w1416,-332,339,80;w1416,-268,353,35
?skip;#WL6;c504,1;m1105;qo504
#LL7;w1416,-347,622,50;w1416,-273,517,50;w1416,-347,622,;c543,1;qo543;m1106
#LL6;w1416,-292,634,;c540,2;qo540
?skip;w1416,-292,421,60;w1416,-260,559,60;w1416,-292,421,60;w1416,-249,506,;c504,1;m1105;qo504
#W+;w1416,-327,1160,100;qo504,543,540
#WL8;w1416,-964,685,0;c512,1;m1107;m1108;m1109;m1110;m1111;m1112;qo512
#W+;w1416,-314,1226,;o3706,1,551;U3706;a551
w1416,-315,1233,;c537,2;m1113;qo537
w1416,-314,1226,;o3706,1,551;U3706;a551
#W+;c537,1;m1114;qo537
w1416,-555,1181,70;w1416,-717,1115,70;w1416,-790,1000,70;w1416,-843,942,70;w1416,-888,681,;c523,1;qo523;m1115
#LL8;w1416,-961,742,50;w1416,-997,684,50;w1416,-824,638,50;w1416,-961,742,;w1416,-555,1175,0;w1416,-709,1114,0;w1416,-787,990,0;w1416,-860,931,0;c537,1;m1114;qo537
w1416,-961,742,50;w1416,-997,684,50;w1416,-824,638,50;w1416,-961,742,;w1416,-555,1175,0;w1416,-709,1114,0;w1416,-787,990,0;w1416,-860,931,0;c512,1;m1107;m1108;m1109;m1110;m1111;m1112;qo512
w1416,-546,400,0;w1416,-665,749,70;w1416,-482,867,70;w1416,-658,495,70;w1416,-576,740,;c540,1;c500,1;qo540;qo500;m1116;m1117
w1416,-546,400,0;w1416,-665,749,70;w1416,-482,867,70;w1416,-658,495,70;w1416,-576,740,;c500,1;qo500;m1116;m1117
#LL9
H{360
w1416,-883,330,65;w1424,-1219,-49,35;w1424,-1629,-282,45;w1425,-1815,-121,;z1425;m1118
w1425,-2030,267,;t1449;a1450;n1119;qo1449
w1425,-2001,282,;P1120;n1121
w1425,-1950,325,;t1450;a1451;n314;qo1450
#W+;w1425,-2612,220,;t1451;n1122;qo1451
w1425,-2612,220,;a1452;n1122;qo1451
#LL10
h
w1424,-516,-853,;t500;n872;qc500
?skip;w1424,-516,-853,;t504;n872;qc504
w1424,-474,-861,;n873;t512;t537;qo512;qo537
#o;w1424,-474,-861,;n873;t512;qo512
#o;w1424,-474,-861,;n873;t537;qo537
X504
w1424,-474,-861,;n873;t523;qo523
#LL11;qo551;w1424,-552,-818,;t551;a554;n863
qd551;w1424,-552,-818,;a554;n863
qc540;w1424,-552,-818,;t540;n863
#QL11;w1424,-544,-860,;a659;n864
#W+;qo658;c658,1;m194
?!WARRIOR;w1417,-1784,-856,;c651,1;qo658
#W+;qd79008;qo658;w1424,-1739,-628,10
#W+;qd79008;qo658;w1417,-1735,-649,7
qd79008;qo658;w1417,-1675,-712,;t79975;a79976
qd79008;qo658;w1417,-1675,-712,;t79976
qo658;c658,1;m194
#o;#WL3;w1424,-512,-715,;F394;n168;Z1424,1
#o;w1417,-3033,-1426,;t659;a658;n890
qo658;c658,1;m194
qc658;w1417,-3033,-1426,;t658;n890
qd658;a657;n890;w1417,-3033,-1426,;t657;a660;a1;n1102;w1417,-3035,-1427,
qd658;c660,1;n1102
#LL3;qd658;w1417,-3033,-1426,;t660;a661;n890
w1417,-2546,-1262,;a693;n889;qd691
#W+;w1417,-2818,-2001,30
w1417,-2838,-2098,;c693,1;m1103;qd691
?skip;#W+;w1417,-2826,-2073,;S316,1
w1417,-2546,-1262,;t693;a694;n889;qd691
?HUNTER/DRUID/ROGUE;O;w1417,-2524,-1280,;a684
G;w1417,-2524,-1280,;a684;a685
#W+;qd79008;w1424,-1739,-628,10
#W+;qd79008;w1417,-1735,-649,7
qd79008;w1417,-1675,-712,;t79975;a79976
qd79008;w1417,-1675,-712,;t79976
?WARRIOR;#W+;o4479,8,1712;m398;qo1712
#LL12;w1417,-1784,-856,;c651,1
?WARRIOR;w1417,-3295,-824,40;w1417,-3224,-824,40;w1417,-3238,-883,40;w1417,-3296,-869,40;w1417,-3272,-848,;o4479,8,1712;m398;qo1712
?WARRIOR;#o;#W+;w1416,-1438,253,
?WARRIOR;w1416,-1438,253,;c1712,3;qo1712
?WARRIOR;#WL13;qo1712
?WARRIOR;w1416,-1471,251,;t1712;n399;qc1712
?WARRIOR;#LL13;w1416,-1471,251,;a1713;n399;qd1712
?WARRIOR;w1416,-1475,341,;c1713,1;qo1713
?WARRIOR;w1416,-1471,251,;t1713;n399;qc1713
?WARRIOR;w1416,-1471,251,;t1792;n399;qd1713
?WARRIOR;w1422,-1429,928,;F394;n887;Z1417,;qd1713
w1417,-2171,-1510,;t651;a652
c652,1;m1123;m1124;m1125;m1126
w1417,-2165,-1527,;t652;qc652
D!SM;w1417,-2165,-1527,;a653;qd652
#W+;G2;w1417,-1932,-1662,0;c684,1;m1127;qo684
G4;w1417,-1804,-1709,;c685,1;m1128;c685,2;m1129;qo685
?HUNTER/DRUID/ROGUE;O;w1417,-1932,-1662,0;w1417,-1928,-1673,20;w1417,-1933,-1645,;c684,1;m1127;qo684
#LL14;G2;w1417,-1932,-1662,0;w1417,-1928,-1673,20;w1417,-1933,-1645,;c684,1;m1127;qo684
w1417,-1736,-1618,30;w1417,-1740,-1693,30;w1417,-1631,-1730,40;w1417,-1594,-1745,;c694,1;m1130;qo694
#W+;w1417,-1751,-1684,10;w1417,-1632,-1821,30;w1417,-1658,-2047,40
w1417,-2011,-2118,;n1131;a663
w1417,-2029,-2086,;n1132;t663
w1417,-2047,-2089,;n1133;a662
w1417,-2091,-2072,;a664;n1134
w1417,-2086,-2067,;a665;n1135
w1417,-2153,-2043,30;w1417,-2085,-2064,;c665,1;n1135;m1136
w1417,-2085,-2064,;t665;a666;n1137
?!WARLOCK !DRUID !SHAMAN;#WL15;U5996
?SHAMAN;#o;#WL15;i17057,1
#WL15;i1404,{1;m1138
#WL15;U4491;c666,1;U5996
#WL15;c664,1;m1139;c664,2;m1140;U5996
w1417,-1709,-2175,;c662,2;U5996
w1417,-1696,-2162,;c662,1;U5996
#W+;w1417,-1605,-2188,50
w1417,-1603,-2188,;c662,3;U5996
#LL15;w1417,-1610,-2176,;c662,4;U5996
#W+;U4491;c666,1;U5996
w1417,-1561,-2152,90;w1417,-1504,-2281,90;w1417,-1785,-2313,90;w1417,-1734,-2190,90;w1417,-1702,-2286,90;w1417,-1561,-2152,;c664,1;m1139;c664,2;m1140;U5996
w1417,-1504,-2265,80;w1417,-1695,-2346,80;w1417,-1741,-2169,80;w1417,-1774,-2308,80;w1417,-1572,-2166,80;w1417,-1684,-2260,;U4491;c666,1;U5996
#WL16;#o;e
w1417,-2047,-2089,;n1133;t662
t664;n1134;w1417,-2091,-2072,;t666;a668;n1137;w1417,-2085,-2064,
#LL16;w1417,-2029,-2086,;t668;a669;n1132
?skip;#W+;w1417,-2155,-2042,10
k;n166;x{40,0,1<WARLOCK/PALADIN
?HUNTER/DRUID/ROGUE;w1417,-2517,-1274,;t684;n760;qc684
w1417,-2517,-1274,;t684;t685;n760;qc684;qc685
w1417,-2517,-1274,;t684;n760;qc684
w1417,-2517,-1274,;t685;n760;qc685
w1417,-2530,-1279,;t694;n1094;qc694
w1417,-2530,-1279,;a695;n1094;qd694
w1417,-2546,-1262,;t695;n889;qd694
?WARLOCK/PALADIN;x40,0,
?DRUID;#W+;Z1450,;x{40,0,1
?DRUID;w1450,-2594,7867,;R;n653;x{40,0,1
#o;h;H}0
#o;#WL18;w1417,-2513,-1239,;f14;n761;Z1424,;H{0
X684
X694
qo661;w1424,-544,-860,;n864;t661
qd551;w1424,-552,-818,;a554;n863
#LL18;qd540;w1424,-552,-818,;a542;n863
DRFD;w1424,-512,-715,;F164;n168
?!WARLOCK !PALADIN;DSM;D!RFD;w1424,-512,-715,;f6;n168;qc1050
?!WARLOCK !PALADIN;DSM;D!RFD;w1424,-512,-715,;F164;n168;i5536,0
?WARLOCK/PALADIN;D!RFD;w1424,-512,-715,;f6;n168
#LL19
DRFD;w1437,-832,-3828,;B539;n538
DRFD;w1437,-782,-3793,;f6;n167
DSM;w1455,-1306,-4635,;t1050;n277;qc1050
#o;qo554;DSM<!PALADIN !WARLOCK;qc1050<!PALADIN !WARLOCK;w1455,-1304,-4631,;n288;Z1455,;t554
?!WARLOCK !PALADIN;#o;qo554;DRFD;w1455,-1304,-4631,;n288;Z1455,;t554
?WARLOCK;qo653;w1455,-1115,-4599,;t653;n211
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?WARLOCK;w1455,-1118,-4615,15;w1455,-1112,-4599,;a4487;a4965;R;n800
?!PALADIN;DRFD;w1455,-1319,-4840,10;z1453
?PALADIN;w1455,-1319,-4840,10;z1453
?PALADIN;w1453,846,-8546,;a1661;t1661;n691
?PALADIN;w1453,861,-8573,;R;n692
DRFD;w1453,849,-8523,;a3636;n281
?skip;DRFD;w1453,845,-8766,;z1437
DRFD;w1453,484,-8832,;F164;n184;Z1437,
D!SM;D!RFD;w1424,-512,-715,<!WARLOCK !PALADIN;w1455,-1152,-4821,<WARLOCK;w1453,484,-8832,<PALADIN;F164;n168<!WARLOCK !PALADIN;n165<WARLOCK;n184<PALADIN;Z1437,
?!WARLOCK !PALADIN;#o;DSM;D!RFD;qd1050;w1455,-1152,-4821,;F164;n165
#LL20]] },
    { "F", "40-40 Dustwallow Marsh2", 40, 40, "40-41 Desolace", "!HUNTER", [[
#WL1;DRFD;s722
#W+;w1437,-690,-3871,25;Z1445,
w1437,-599,-3896,;z1445
?WARLOCK;#WL2;w1445,-4517,-3829,;f80;n896
?WARLOCK;#o;qo4965;w1413,-3711,-783,;t4965;n944
?WARLOCK;#o;qo4968;w1413,-3711,-783,;t4968;n944
?WARLOCK;#o;qd4965;w1413,-3711,-783,;a1799;n944
?WARLOCK;qd4968;w1413,-3711,-783,;a1799;n944
?WARLOCK;qo4488;w1413,-3723,-786,;t4488;n945
?WARLOCK;qo4487;w1413,-3723,-786,;t4487;n945
?WARLOCK;qd4487,4488;w1413,-3723,-786,;a4490;t4490;n945
?WARLOCK;#o;qd4965;w1413,-3725,-773,;a4962;n1141
?WARLOCK;#LL2;qd4968;w1413,-3725,-773,;a4962;n1141
?WARLOCK;D!RFD;w1413,-3770,-898,;f32;n495;Z1413,1
?WARLOCK;DRFD;w1413,-3770,-898,-1;w1445,-4517,-3829,-1;f31;n495;n896
?!WARLOCK;DRFD;w1445,-4517,-3829,;f31;n896
#LL1;DRFD;w1413,-2344,-4802,;a6626;n282
DRFD;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;w1413,-2264,-4624,;c6626,1;m283;c6626,2;m284;c6626,3;m285;qo6626
DRFD;w1413,-2344,-4802,;t6626;n282;qc6626
DRFD;w1413,-2368,-4676,0;w1413,-2368,-4676,30;w1414,-2533,-4663,;s722
DRFD;a3523;t3523;a3525;a1;n286
DRFD;c3525,1;n286;qo3525
DRFD;t3525;qc3525
DRFD;c3636,1;qo3636
?skip;#W+;DRFD;z1437
DRFD;h;H}2;Z1413,;Z1437,;Z1445,
#o;DRFD;z1413;Z1437,;Z1445,
#W+;DRFD;w1441,-805,-4493,0;w1441,-1845,-4622,80;w1444,-779,-4491,50;Z1437,;Z1445,
DRFD;w1444,-778,-4491,;f32;n910;Z1437,;Z1445,
#W+;DRFD;w1437,-690,-3871,25;Z1413,;Z1441,;Z1444,
DRFD;w1437,-599,-3896,;z1445;Z1413,;Z1441,;Z1444,
w1445,-4463,-3835,;o3713,3,;n905;qa1218
w1445,-4532,-3747,;a6624;n1142
qo6624;w1445,-4532,-3747,;U16991;c6624,1;n1143;n1144;n1145
qc6624;w1445,-4532,-3747,;t6624;n1142
qd6624
w1445,-4556,-3735,;a1286;n928;qd1285
w1445,-4458,-3625,;t1260;n1146;qo1260
#LL3;l41;w1445,-4458,-3625,;a1204;n1146
#W+;qo1204;w1445,-4382,-3512,0;w1445,-4290,-3328,0;w1445,-4179,-2713,0;w1445,-4108,-2652,0;c1204,1;m1147;m1148
qo1177;l41;w1445,-4346,-3013,0;w1445,-4272,-2691,0;w1445,-3999,-2607,0;w1445,-3842,-2600,0;w1445,-4346,-3013,75;w1445,-4272,-2691,75;w1445,-3999,-2607,75;w1445,-3842,-2600,75;w1445,-3999,-2789,75;w1445,-4272,-2691,75;w1445,-3999,-2607,75;w1445,-3842,-2600,75;w1445,-3999,-2789,;c1177,1;m934;m935;m932;m931;m932;m936;m933
qo1204;w1445,-4366,-3433,70;w1445,-4262,-3209,70;w1445,-4220,-2957,70;w1445,-4136,-2628,70;w1445,-3873,-2614,70;w1445,-4136,-2628,70;w1445,-4220,-2957,70;w1445,-4262,-3209,70;w1445,-4366,-3433,70;w1445,-4136,-2628,70;c1204,1;m1147;m1148
w1445,-3885,-2953,;a1218;t1218;n906;qa1218
l41;w1445,-3885,-2953,;a1206;n906
qo1206;w1445,-2835,-2803,70;w1445,-2738,-2780,70;w1445,-2815,-2898,70;w1445,-2786,-2805,;c1206,1;m1149;m1150;m1151;m1152
l41;w1445,-3436,-2646,;a1222;n1153
qo1222;w1445,-3535,-2890,0;c1222,1;n1153
qc1206;w1445,-3885,-2953,;t1206;n906
#o;qd1206;w1445,-3885,-2953,;a1203;t1203;n906;i3853,1
qd1264;w1445,-3350,-2896,;t1266;a1324;a1;n907
qo1324;w1445,-3350,-2896,;c1324,1;m907
qc1324;w1445,-3348,-2884,;t1324;n329
qd1324;w1445,-3349,-2881,;t1267;n908
qc1177;w1445,-2821,-3372,;t1177;n909
#o;#s;X1177
#WL5;w1445,-2851,-3923,45
#W+;w1445,-2870,-3934,
w1445,-2870,-3934,;t1286;a1287;n1154;qo1286
#o;#LL5;w1445,-2870,-3934,;a1287;n1154;qd1286
qo1187;w1445,-3814,-4010,;c1187,1
#WL4;w1445,-4458,-3625,;s513
qc1222;w1445,-4458,-3625,;t1222;n1146
qc1204;w1445,-4458,-3625,;t1204;n1146
qd1204;w1445,-4458,-3625,;a1258;n1146
#LL4;w1445,-4556,-3735,;t1287;n928;qo1287]] },
    { "F", "40-41 Desolace", 40, 41, "41-41 Badlands", "!HUNTER", [[
w1445,-4517,-3829,;F331;n896
w1443,1254,256,;B331;n332
w1443,1243,215,;a261;n275
#o;w1443,1257,164,;t1453;n978;qo1453
#o;w1443,1257,164,;a1458;n978;qa1458;l40
#o;w1443,953,-102,70;w1443,661,-77,70;w1443,723,-222,70;w1443,802,-300,70;w1443,908,-209,70;w1443,973,-85,;c1458,1;c1458,2;m981;m982;m983;m984;qo1458
#o;w1443,1257,164,;t1458;n978;qc1458
w1443,1257,164,;a1459;n978;qa1459;l40
c1459,1;m985;m986;m1012;w1443,1068,-1437,80;w1443,1599,-1047,80;w1443,2372,-993,80;w1443,2273,-1802,;c1459,2;w1443,1887,-1272,70;w1443,1440,-1366,70;w1443,1362,-1611,70;w1443,1887,-1272,;m987;qo1459
#o;w1443,1257,164,;t1459;n978;qc1459
w1443,1257,164,;a1466;n978
#W+;w1443,2083,-1401,90
w1443,2083,-1401,;a6134;n1155
qd1370;w1443,2604,-1924,;t1373;a1374;n1011
?WARLOCK;#WL1;qo1799;c1799,1;m1156
?WARLOCK;#WL1;qo4962;U12647;c4962,1;m1022;m1023;m1024
#LL1;w1443,1908,-2064,0;c1466,1;m1022;m1023;m1024;w1443,1958,-1994,70;w1443,1913,-2120,70;w1443,1824,-2084,70;w1443,1824,-1874,70;w1443,1689,-1814,70;w1443,1851,-1604,70;w1443,1824,-1874,;c1466,2;m1025;m1026;m1027;w1443,1779,-1892,70;w1443,1958,-1694,70;w1443,2039,-1874,70;w1443,1779,-1892,70;w1443,1958,-1694,70;w1443,2039,-1874,;c1466,3;w1443,1908,-2064,;m1028
?WARLOCK;#W+;qo1799;c1799,1;m1156
?WARLOCK;qo4962;w1443,1958,-1994,70;w1443,1913,-2120,70;w1443,1824,-2084,70;w1443,1824,-1874,70;w1443,1689,-1814,70;w1443,1851,-1604,70;w1443,1824,-1874,;U12647;c4962,1;m1022;m1023;m1024
?WARLOCK;qo1799;w1443,1967,-1694,70;w1443,1994,-1880,70;w1443,1878,-2054,70;w1443,1761,-1880,;c1799,1;m1156
#W+;c261,1;m276
w1443,1356,-2297,;c6134,1;m1157
w1443,1343,-2005,70;w1443,1356,-2297,70;w1443,1540,-2229,70;w1443,1356,-2297,;c261,1;m276
qd1370;w1443,1269,-1958,;c1374,1;m1158
qc6134;w1443,2083,-1401,;t6134;n1155
qd1370;w1443,2604,-1924,;t1374;n1011
#o;X6134
w1443,2384,-2298,;z1444
#WL2;w1444,2620,-2765,;k;n166
#LL2;w1444,3340,-4370,;p41;n1029
#WL3;w1444,3340,-4370,;F925;n1029
#W+;w1441,-3856,-6233,100
#LL4;w1441,-3868,-6229,;a1106;n912
qo1117;w1441,-3856,-6233,;t1117;a1118;n911
qd1117;w1441,-3856,-6233,;a1118;n911
w1441,-3968,-6199,;t1187;a1188;n1030;qo1187
#o;w1441,-3968,-6199,;a1188;n1030;qd1187;qa1188
#LL3
?DRUID;#W+;Z1450,;x{40,0,1
?DRUID;#LL5;w1450,-2594,7867,;R;n653;x{40,0,1
#WL6;h
w1443,1243,215,;t261;n275
#LL6;w1443,1257,164,;t1466;a1467;n978
?!MAGE;w1443,1326,136,;f32;n354
?!MAGE;w1445,-4727,-4004,;z1437
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
?MAGE;w1455,-961,-4716,;V;o17031,10,;n799
?!MAGE;#LL2;w1437,-782,-3793,;f6;n167
DSM;w1455,-1306,-4635,;t1050;n277]] },
    { "F", "40-40 Dustwallow Marsh", 40, 40, "41-41 Badlands", "", [[
#LL1
#WL2;DRFD;s722
D!RFD;w1437,-832,-3828,;B164;n538
#W+;w1437,-690,-3871,25
w1437,-599,-3896,;z1445
?WARLOCK;#o;qo4965;w1413,-3711,-783,;t4965;n944
?WARLOCK;#o;qo4968;w1413,-3711,-783,;t4968;n944
?WARLOCK;#o;qd4965;w1413,-3711,-783,;a1799;n944
?WARLOCK;qd4968;w1413,-3711,-783,;a1799;n944
?WARLOCK;qo4488;w1413,-3723,-786,;t4488;n945
?WARLOCK;qo4487;w1413,-3723,-786,;t4487;n945
?WARLOCK;qd4487,4488;w1413,-3723,-786,;a4490;t4490;n945
?WARLOCK;#o;qd4965;w1413,-3725,-773,;a4962;n1141
?WARLOCK;qd4968;w1413,-3725,-773,;a4962;n1141
?WARLOCK;D!RFD;w1413,-3770,-898,;f32;n495
?WARLOCK;DRFD;w1413,-3770,-898,;f31;n495
?!WARLOCK;DRFD;w1445,-4517,-3829,;f31;n896
#LL2;DRFD;w1413,-2344,-4802,;a6626;n282
DRFD;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;w1413,-2264,-4624,;c6626,1;m283;c6626,2;m284;c6626,3;m285;qo6626
DRFD;w1413,-2344,-4802,;t6626;n282;qc6626
DRFD;w1413,-2368,-4676,0;w1413,-2368,-4676,30;w1414,-2533,-4663,;s722
DRFD;a3523;t3523;a3525;a1;n286
DRFD;c3525,1;n286;qo3525
DRFD;t3525;qc3525
DRFD;c3636,1;qo3636
?skip;#W+;DRFD;z1437
DRFD;h;H}2;Z1413,;Z1437,;Z1445,
#o;DRFD;z1413;Z1437,;Z1445,
#W+;DRFD;w1441,-805,-4493,0;w1441,-1845,-4622,80;w1444,-779,-4491,50;Z1437,;Z1445,
DRFD;w1444,-778,-4491,;f32;n910;Z1437,;Z1445,
#W+;DRFD;w1437,-690,-3871,25;Z1413,;Z1441,;Z1444,
DRFD;w1437,-599,-3896,;z1445;Z1413,;Z1441,;Z1444,
?HUNTER;#o;w1445,-4534,-3776,;V;n897;x{40,0,1
?HUNTER;#o;w1445,-4534,-3776,;V;n897
w1445,-4532,-3747,;a6624;n1142
qo6624;w1445,-4532,-3747,;U16991;c6624,1;n1143;n1144;n1145
qc6624;w1445,-4532,-3747,;t6624;n1142
qd6624
w1445,-4556,-3735,;a1286;n928
#LL3;qo1260;w1445,-4458,-3625,;t1260;n1146
w1445,-4458,-3625,;a1204;n1146
#W+;qo1204;w1445,-4382,-3512,0;w1445,-4290,-3328,0;w1445,-4179,-2713,0;w1445,-4108,-2652,0;c1204,1;m1147;m1148
qo1177;l41;w1445,-4346,-3013,0;w1445,-4272,-2691,0;w1445,-3999,-2607,0;w1445,-3842,-2600,0;w1445,-4346,-3013,75;w1445,-4272,-2691,75;w1445,-3999,-2607,75;w1445,-3842,-2600,75;w1445,-3999,-2789,75;w1445,-4272,-2691,75;w1445,-3999,-2607,75;w1445,-3842,-2600,75;w1445,-3999,-2789,;c1177,1;m934;m935;m932;m931;m932;m936;m933;m1159
qo1204;w1445,-4366,-3433,70;w1445,-4262,-3209,70;w1445,-4220,-2957,70;w1445,-4136,-2628,70;w1445,-3873,-2614,70;w1445,-4136,-2628,70;w1445,-4220,-2957,70;w1445,-4262,-3209,70;w1445,-4366,-3433,70;w1445,-4136,-2628,70;c1204,1;m1147;m1148
l41;w1445,-3885,-2953,;a1206;n906
qo1206;w1445,-2835,-2803,70;w1445,-2738,-2780,70;w1445,-2815,-2898,70;w1445,-2786,-2805,;c1206,1;m1149;m1150;m1151;m1152
l41;w1445,-3436,-2646,;a1222;n1153
qo1222;w1445,-3535,-2890,0;c1222,1;n1153
qc1206;w1445,-3885,-2953,;t1206;n906
#o;qd1206;w1445,-3885,-2953,;a1203;t1203;n906;i3853,1
qd1264;w1445,-3350,-2896,;t1266;a1324;a1;n907
qo1324;w1445,-3350,-2896,;c1324,1;m907
qc1324;w1445,-3348,-2884,;t1324;n329
qd1324;w1445,-3349,-2881,;t1267;n908
qc1177;w1445,-2821,-3372,;t1177;n909
#o;#s;X1177
#WL5;w1445,-2851,-3923,45
#W+;w1445,-2870,-3934,
#LL5;w1445,-2870,-3934,;t1286;a1287;n1154
qo1187;w1445,-3814,-4010,;c1187,1
H{600
#WL6;w1445,-4458,-3625,;k;n166
qc1222;w1445,-4458,-3625,;t1222;n1146
qc1204;w1445,-4458,-3625,;t1204;a1258;n1146
qd1204;w1445,-4458,-3625,;a1258;n1146
?HUNTER;w1445,-4440,-3626,;n901
w1445,-4556,-3735,;n928;t1287
#LL7
w1445,-4517,-3829,;f39;n896
?HUNTER;w1446,-3950,-7357,;r2976;m1160
?HUNTER;w1446,-3824,-7163,;n1161
#W+;w1441,-3856,-6233,100
w1441,-3868,-6229,;a1106;n912
?HUNTER;qc1107;w1441,-3872,-6229,;t1107;n324
qo1117;w1441,-3856,-6233,;t1117;a1118;n911
qd1117;w1441,-3856,-6233,;a1118;n911
w1441,-3968,-6199,;n1030;t1187;qc1187
w1441,-3968,-6199,;n1030;a1188;qd1187
#W+;h
#LL4;w1437,-782,-3793,;f6;n167]] },
    { "F", "41-41 Badlands", 41, 41, "41-43 STV/Swamp of Sorrows", "", [[
qo1467;w1455,-1250,-4662,25;w1455,-1266,-4681,;t1467;n855
w1455,-1304,-4631,;n288;a707;t554;qo554
#o;w1455,-1304,-4631,;n288;a707
DSM;w1455,-1306,-4635,;t1050;n277
w1455,-1115,-4599,;t653;a687;n211;qd652
?SHAMAN;w1455,-1086,-4642,;n596;R
?!DRUID !HUNTER !WARRIOR;w1455,-1118,-4615,15<WARLOCK;w1455,-1112,-4599,<WARLOCK;w1455,-1121,-4650,<ROGUE;w1455,-913,-4626,<PRIEST;w1455,-928,-4615,<MAGE;w1455,-897,-4602,<PALADIN;R;n800<WARLOCK;n602<ROGUE;n603<PRIEST;n594<MAGE;n595<PALADIN
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?HUNTER;#o;w1455,-1280,-4921,;V;o11307,1,;n1162;e;i11307,{1
?WARRIOR/HUNTER;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;R;n600<HUNTER;n601<WARRIOR
?HUNTER;w1455,-1274,-5022,;r14925;n1163
w1455,-997,-4887,;n1164
w1455,-997,-4887,;n1164
#WL1;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o4611,9,705;o3829,1,713;o4389,1,714;o2868,1,716;o929,1,715;o3823,1,715;n856;n857;n858
?!Skyborne;#LL1;w1455,-1152,-4821,;F289;n165;Z1432,;Z1418,
?Skyborne;#W+;w1426,-833,-5023,;z1426;Z1432,;Z1418,
?Skyborne;w1432,-2449,-5562,20;w1432,-2534,-5642,20;w1432,-2566,-5671,20;w1432,-2576,-5683,20;w1432,-2584,-5708,20;w1432,-2587,-5735,;s924;Z1432,;Z1418,
?Skyborne;w1432,-2930,-5425,;p8;n310;Z1432,;Z1418,
#LL2
w1432,-2974,-5378,;B1092;n1093
w1432,-3001,-5377,15;w1432,-3016,-5396,;a2500;n290
#W+;w1432,-3812,-5695,80
w1432,-3812,-5695,;t707;n291;a738
#WL3;w1432,-3291,-5946,0;w1432,-3282,-5902,65;w1418,-3304,-6019,;z1418
#WL4;c2500,1;m297;m298;o3404,4,703;m297;m298;c2500,2;m300;m301;m302
#LL3;a719;n292;w1418,-3408,-6609,;a718;n1165;w1418,-3417,-6608,
#W+;w1418,-3403,-6397,0;w1418,-3160,-6396,0;c719,1;m1166;m1167;m1168;m1169
w1418,-3398,-6452,;a720
w1418,-3403,-6397,40;w1418,-3160,-6396,40;w1418,-3403,-6397,40;w1418,-3160,-6396,;c719,1;m1166;m1167;m1168;m1169
#W+;w1418,-3744,-6278,50
w1418,-3736,-6246,10;w1418,-3736,-6255,10;w1418,-3725,-6253,10;w1418,-3744,-6278,;c718,1
t718;a733;n1165;w1418,-3417,-6608,;t719;n292;t720;w1418,-3408,-6609,
w1418,-3398,-6452,;a720
#LL5
t720;w1418,-3408,-6609,;n292
w1418,-3129,-6763,;t1106;a1108;n1170;qo1106
#o;w1418,-3129,-6763,;a1108;n1170;qd1106
#o;w1418,-3134,-6767,;a705;t705;i4611,9;n296
X705
#WL6;i4852,1
w1418,-3134,-6767,;n296;a703
#o;qc703;w1418,-3134,-6767,;n296;t703
w1418,-3620,-6789,;a732;n1171;x{40,0,1
#WL7;c732,1;m1173;qo732
#LL6;w1418,-3345,-6924,;t738;a739
#LL8
#W+;c1108,1;qo1108;m293;m1174
w1418,-3312,-6995,;c739,1;m294;c739,2;m293
qd653;w1418,-3357,-7164,;t687;a692;a709;n295
#l;qo692;qo1108;w1418,-3439,-7281,0;w1418,-3312,-6995,0;w1418,-3439,-7281,70;w1418,-3312,-6995,70;c692,1;m1175;c692,2;m1175;c692,3;m1175;c1108,1;m293;m1174
#o;#l;qo692;w1418,-3439,-7281,0;w1418,-3312,-6995,0;w1418,-3439,-7281,70;w1418,-3312,-6995,70;c692,1;m1175;c692,2;m1175;c692,3;m1175;m293;m1174
qc692;w1418,-3357,-7164,;t692;n295
#l;w1418,-3398,-7087,0;w1418,-3253,-7060,0;w1418,-3383,-6987,0;w1418,-3330,-7035,0;w1418,-3398,-7087,50;w1418,-3253,-7060,50;w1418,-3383,-6987,50;w1418,-3330,-7035,50;c1108,1;m293;m1174;qo1108
w1418,-3129,-6763,;t1108;a1137;n1170;qo1108
w1418,-3129,-6763,;a1137;n1170;qd1108
#o;w1418,-2725,-6634,;n1176;a713;t713;i3829,1
#o;w1418,-2725,-6634,;n1176;a714;t714;i4389,1;qd713
w1418,-2725,-6634,;n1176;a710
w1418,-2607,-6649,60;w1418,-2527,-6599,60;w1418,-2422,-6530,60;w1418,-2607,-6649,60;w1418,-2527,-6599,;c710,1;c2500,3;m304
w1418,-2725,-6634,;t710;a711;n1176
w1418,-2445,-6475,;c711,1;c2500,3;m1177
w1418,-2725,-6634,;t711;a712;n1176
#LL9;#W+;c733,1;m1178;m1179;m1180
w1418,-2187,-7179,70;w1418,-2146,-7237,50;w1418,-2444,-7374,70;w1418,-2146,-7237,;c712,1;c2500,3;m1181
#LL4;w1418,-2417,-7130,;w1418,-2293,-7147,55;w1418,-2353,-7216,55;w1418,-2278,-7276,55;w1418,-2293,-7147,55;w1418,-2353,-7216,55;w1418,-2278,-7276,55;w1418,-2353,-7216,;c733,1;m1178;m1179;m1180
c2500,1;m297;m298;m299;w1418,-3318,-6768,80;w1418,-3477,-7004,80;w1418,-3338,-7130,80;w1418,-3572,-7060,80;w1418,-3592,-6775,80;w1418,-3467,-6888,;c703,1;m297;m298;m299;w1418,-3318,-6768,80;w1418,-3477,-7004,80;w1418,-3338,-7130,80;w1418,-3572,-7060,80;w1418,-3592,-6775,80;w1418,-3467,-6888,;c2500,2;m300;m301;m302;m303;w1418,-3298,-6427,80;w1418,-3303,-6699,80;w1418,-3517,-6681,80;w1418,-3487,-7113,80;w1418,-3542,-6785,
w1418,-2725,-6634,;n1176;t712
#o;qd714;w1418,-2725,-6634,;n1176;a734
#o;qd714;w1418,-2721,-6623,;t734;n1182;a777
#o;qd714;n1182;a716;t716;i2868,1
#o;qd714;n1182;a715;t715;i3823,1;i929,1
#o;qd714;w1418,-2725,-6634,;t777;n1176;a778
#o;qd714;w1418,-2728,-6664,;c778,1;m1183
#o;#LL10;qd714;w1418,-2725,-6634,;n1176;t778
w1418,-3134,-6767,;t703;n296
#LL7;w1418,-3417,-6608,;t733;n1165
#l;w1418,-2984,-7077,60;w1418,-3068,-7090,60;w1418,-3164,-7094,60;w1418,-3365,-7109,60;w1418,-3619,-7012,60;w1418,-3441,-6860,60;w1418,-3286,-6769,60;w1418,-3209,-6747,60;w1418,-3099,-6801,60;w1418,-2958,-6835,60;w1418,-2780,-6826,60;w1418,-2564,-6848,60;w1418,-2478,-6957,60;w1418,-2390,-7096,60;w1418,-2399,-7173,60;w1418,-2440,-7202,60;w1418,-2622,-7185,60;w1418,-2711,-7100,60;w1418,-2878,-7117,60;w1418,-2984,-7077,60;c732,1;m1173;qo732
w1418,-3620,-6789,;t732;n1171;qo732
#o;#WL11;X706
#W+;w1418,-2169,-6916,50;w1427,-1937,-6925,;z1427
#W+;w1427,-1738,-7005,;k;n166
w1427,-1169,-6559,;p74;n1184
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
h
w1432,-3001,-5377,15;w1432,-3016,-5396,;t2500;n290
#LL11;w1432,-3812,-5695,;t739;n291
?!MAGE;#W+;w1432,-3882,-5643,;k;n166
?!MAGE;#LL12;w1432,-2930,-5425,;f6;n310
?MAGE;#W+;z1455
?MAGE;#LL12;w1455,-928,-4614,;R;n594]] },
    { "F", "41-43 STV/Swamp of Sorrows", 41, 43, "43-44 Tanaris<!WARLOCK;43-44 Tanaris/Dustwallow<WARLOCK", "", [[
w1455,-997,-4887,;n1164
?SHAMAN;w1455,-1086,-4642,;n596;R
?!DRUID !HUNTER !WARRIOR;w1455,-1118,-4615,15<WARLOCK;w1455,-1112,-4599,<WARLOCK;w1455,-1121,-4650,<ROGUE;w1455,-913,-4626,<PRIEST;w1455,-897,-4602,<PALADIN;R;n800<WARLOCK;n602<ROGUE;n603<PRIEST;n595<PALADIN
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?WARRIOR/HUNTER;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;R;n600<HUNTER;n601<WARRIOR
?HUNTER;w1455,-1274,-5022,;R;n1163
?HUNTER;#o;w1455,-1280,-4921,;V;o11307,1,;n1162;e;i11307,{1
?MAGE;#WL1;z1453
?MAGE;w1453,877,-9011,;n1185;a1477
?MAGE;DRFD;w1453,849,-8523,;t3636;n281;qc3636
?!MAGE;#WL1;w1455,-1330,-4844,5;z1453
w1453,437,-8346,;n445;t543;qc543
w1453,384,-8346,;n716;t542;qo542
?HUNTER;#s;#LL2;w1453,553,-8422,;r4198;n810;x{42,0,1
?HUNTER;w1453,553,-8416,;R;n694;x{42,0,1
?!MAGE;DRFD;w1453,849,-8523,;t3636;n281;qc3636
?skip;w1453,823,-8856,;n1068;a1363;t1363;n1069;a1364
#LL3
?!MAGE;#W+;w1453,871,-9019,15
?!MAGE;w1453,877,-9011,;n1185;a1477
?HUNTER;#o;w1453,706,-8795,;V;o11307,1,;n606;e;i11307,{1
w1453,614,-8934,;w1453,660,-8815,;n607;n612
#LL1;w1453,484,-8832,;f19;n184
qc1116;w1434,502,-14453,;t1116;n955
#o;w1434,502,-14453,;a627;t627;a622;i4278,4;n955
#o;qd627;w1434,502,-14453,;a622;n955
w1434,498,-14450,;a209;n954
w1434,487,-14445,;t669;n1186;qo669
w1434,480,-14467,;t603;a610;n1187;qo603
#o;w1434,480,-14467,;a610;n1187;qd603
w1434,490,-14453,;n950;a600;a621;qd605
#o;w1434,490,-14453,;n950;a621
w1434,490,-14453,;n950;t1118;qo1118
w1434,495,-14458,;B951;n952
w1434,513,-14418,;n1188;a617
w1434,448,-14447,;n1189;a606
w1434,415,-14470,;n957;a628;qd577
w1434,425,-14492,;V;n958
w1434,428,-14411,;n1190;a595
#W+;c610,1;m1191;qo610
w1434,480,-14126,;t595;a597
w1434,472,-14121,;c610,1;m1191;qo610
w1434,428,-14411,;t597;a599;n1190
w1434,480,-14467,;t610;a611;n1187;qo610
#o;w1434,480,-14467,;a611;n1187;qd611
?!WARLOCK;w1434,503,-14459,;n1192;a587
w1434,487,-14445,;t599;n1186
w1434,396,-14398,;a576;n1193
?HUNTER;#WL4;#o;i11307,1;e
#W+;o2799,10,
w1434,186,-14031,70;w1434,86,-13941,70;w1434,88,-13846,70;w1434,34,-13923,70;w1434,186,-14031,70;w1434,86,-13941,;c606,1;m1194
w1434,481,-13274,70;w1434,426,-13180,70;w1434,392,-13029,70;w1434,229,-13015,70;w1434,188,-12908,;c196,1;m1195;qo196
#o;w1434,408,-13163,0;w1434,235,-13005,0;w1434,408,-13163,55;w1434,389,-13032,55;w1434,235,-13005,55;w1434,194,-12927,55;w1434,235,-13005,55;w1434,389,-13032,55;w1434,408,-13163,55;w1434,460,-12845,0;w1434,396,-12973,0;w1434,90,-12845,0;w1434,204,-12887,0;w1434,235,-13005,;qo197;c197,1;m1196
w1434,-437,-13027,40;w1434,-446,-12920,40;w1434,-437,-13027,;c600,1;m1197;m1198;m1199;m1200;qo600
w1434,-464,-12701,50;w1434,-728,-12539,50;w1434,-464,-12701,50;w1434,-728,-12539,;w1434,-464,-12701,0;w1434,-806,-12879,0;w1434,-700,-12967,0;U213127;c209,1;c205,1;o213127,1,95384;a95384;m1201;m1202
w1434,-791,-12360,35;w1434,-957,-12215,35;w1434,-868,-11986,35;w1434,-940,-12197,;w1434,-791,-12360,0;w1434,-957,-12215,0;w1434,-868,-11986,0;c193,1;m1203;qo193
#W+;w1434,-734,-11492,30
qo202;c202,1;m1045;c202,2;m1046;c202,3;m1204
w1434,-193,-11320,;n1041;t205
w1434,-207,-11297,;n836;t202;qc202
#o;qo622;w1434,-187,-11309,;t622;n970
t193;n833;w1434,-48,-11617,;qo193
t196;n831;w1434,-55,-11629,;qo196
a197;n831;w1434,-55,-11629,;qa197;qd196
w1434,846,-11874,70;w1434,776,-11947,70;w1434,592,-11986,70;w1434,370,-12081,70;w1434,305,-12314,70;w1434,370,-12081,70;w1434,592,-11986,70;w1434,776,-11947,70;w1434,846,-11874,;c628,1;m1205;qo628
?SHAMAN;#o;#WL5;i17057,1
?!WARLOCK !SHAMAN !DRUID;#o;#WL5;i5996,1;U5996
#o;#WL5;w1434,628,-12172,;U4027;qo611
#LL5;w1434,628,-12172,;c611,1;qo611;m1206
#WL4;h
w1434,490,-14453,;t600;n950;qo600
?WARLOCK;a587;n955;w1434,503,-14459,;t209;n954;w1434,498,-14450,
?!WARLOCK;t209;w1434,498,-14450,;n954
a604;n1186;w1434,487,-14445,;t611;n956;w1434,483,-14439,;qo611
#o;#LL4;a604;n1186;w1434,487,-14445,
w1434,527,-14426,-1;w1434,529,-14422,-1;n1039;n1040
w1434,524,-14417,;n1207
w1434,505,-14299,;t606;n1208;a607
w1434,448,-14447,;t607;a609;n1189
#LL6;w1434,415,-14470,;n957;t628;qo628
w1434,425,-14492,;V;n958
#o;w1434,417,-14417,;U213127;a95384;t95384;n949;i213127,1
#o;#LL7;#WL8;w1434,460,-14147,50
#WL8;#QL7;w1434,555,-14019,50
#LL8;w1434,495,-13849,60;w1434,541,-13730,60;w1434,618,-13724,60;w1434,645,-13904,60;w1434,562,-13825,;c617,1;m1209
w1434,121,-14321,100
#WL9;o4098,1,594
#W+;c587,1;c576,1;m1210;m1211;m1212;m1213
#LL9;w1434,194,-14549,100;w1434,335,-14636,75;w1434,499,-14708,70;w1434,335,-14636,75;w1434,499,-14708,;c604,1;c604,2;c604,3;m1210
#WL10;o4098,1,594
#WL10;c587,1;c576,1;m1210;m1211;m1212;m1213
w1434,194,-14549,100;w1434,335,-14636,75;w1434,499,-14708,70;w1434,335,-14636,75;w1434,499,-14708,;c604,1;c604,2;c604,3;m1210
#LL10;w1434,353,-14926,0;w1434,269,-15024,0;w1434,122,-14922,0;w1434,262,-14938,;o4056,1,624;a624;U4056
#W+;o4098,1,594
w1434,194,-14549,100;w1434,335,-14636,75;w1434,499,-14708,70;w1434,335,-14636,75;w1434,499,-14708,;c587,1;c576,1;m1210;m1211;m1212;m1213
#WL11;w1434,-331,-13646,;s311
#W+;w1434,-331,-13646,0;w1434,-8,-13374,0;c621,1;m1214;m1215;m1216;m1217
#LL11;w1434,-331,-13646,;c609,3;m1218
#WL12;w1434,-8,-13374,;s477
#WL12;w1434,-331,-13646,0;w1434,-8,-13374,0;c621,1;m1214;m1215;m1216;m1217
#W+;w1434,-8,-13374,;c609,2;m1219
w1434,-29,-13350,;c609,1;m1220
#LL12;w1434,-8,-13374,;c609,2;m1219
w1434,-8,-13374,70;w1434,-331,-13646,70;w1434,-8,-13374,70;w1434,-331,-13646,70;w1434,-8,-13374,;w1434,-331,-13646,0;c621,1;m1214;m1215;m1216;m1217
w1434,408,-13163,0;w1434,235,-13005,0;w1434,408,-13163,55;w1434,389,-13032,55;w1434,235,-13005,55;w1434,194,-12927,55;w1434,235,-13005,55;w1434,389,-13032,55;w1434,408,-13163,55;w1434,460,-12845,0;w1434,396,-12973,0;w1434,90,-12845,0;w1434,204,-12887,0;w1434,235,-13005,;c197,1;m1196;qo197
#WL13;w1434,-55,-11629,80
t197;a208;w1434,-55,-11629,;n831;qo197
#o;a208;w1434,-55,-11629,;n831;qd197;qd193;qd188
#LL13;w1434,-55,-11617,;a338;a339;a340;a341;a342;t339;t340;t341;t342;t338;n830
#o;#W+;i4852,1;U4852
w1434,-217,-12682,;c208,1;m1221;U4852;qo208
w1434,-55,-11629,;t208;n831;qc208
#W+;w1431,-371,-11272,;z1431
w1431,-1213,-10548,;t1477;a1395;n1222
w1431,-1555,-10455,50;w1430,-2034,-10443,60;w1430,-2294,-10558,50;Z1435,
w1435,-2748,-10358,;t624;a625;qo624
w1435,-2748,-10358,;a625;qd624
#WL14;qo1364;c1364,1;m1074;m1075;m1076;m1077
w1435,-2836,-10536,;n1073;a1398;qd1421
#W+;w1435,-4054,-9726,0;w1435,-4297,-9986,0;w1435,-4398,-10365,0;w1435,-4108,-11024,0;c1398,1;qo1398
w1435,-4054,-9726,70;w1435,-4297,-9986,70;w1435,-4398,-10365,70;w1435,-4323,-10692,70;w1435,-4108,-11024,70;w1435,-4323,-10692,70;w1435,-4398,-10365,70;w1435,-4297,-9986,70;w1435,-4054,-9726,70;w1435,-4297,-9986,70;w1435,-4398,-10365,70;w1435,-4323,-10692,;c1258,1;m1223;m1224;qo1258
#LL14;w1435,-4054,-9726,0;w1435,-4297,-9986,0;w1435,-4398,-10365,0;w1435,-4108,-11024,0;w1435,-4054,-9726,70;w1435,-4297,-9986,70;w1435,-4398,-10365,70;w1435,-4323,-10692,70;w1435,-4108,-11024,70;w1435,-4323,-10692,70;w1435,-4398,-10365,70;w1435,-4297,-9986,70;w1435,-4054,-9726,70;w1435,-4297,-9986,70;w1435,-4398,-10365,70;w1435,-4323,-10692,;c1398,1;qo1398
qo1364;w1435,-2383,-10104,70;w1435,-2566,-10191,;c1364,1;m1074;m1075;m1076;m1077
w1435,-2836,-10536,;t1398;n1073;qo1398
#o;w1435,-2836,-10536,;a1425;n1073;qa1425;qd1398
#WL15;w1435,-2985,-10650,0;w1419,-2983,-10733,;z1419
qc1364;w1419,-3508,-10995,;t1364;n1088
qo1425,1395;w1419,-3470,-11044,;t1425;t1395;n1225
#o;w1419,-3437,-11110,;X1364
#LL15;w1419,-3437,-11110,;P1089;f19;n407
t587;n1192;w1434,503,-14459,;a2864;n955;w1434,502,-14453,
w1434,487,-14445,;t604;n1186
qd1118;a580;n1226;w1434,489,-14464,;t621;a1119;n950;w1434,490,-14453,
#WL16;qo1119
a580;n1226;w1434,489,-14464,;t621;n950;w1434,490,-14453,
w1434,513,-14418,;t617;a623;n1188
w1434,527,-14426,-1;w1434,529,-14422,-1;n1039;n1040
w1434,527,-14426,-1;w1434,529,-14422,-1;n1039;n1040
w1434,448,-14447,;t609;a2872;n1189
#LL16;w1434,396,-14398,;t576;n1193
w1434,574,-14279,;z1413
#LL17]] },
    { "F", "43-44 Tanaris", 43, 44, "44-48 Feralas", "!WARLOCK", [[
#LL1;w1413,-3770,-898,;f32;n495;Z1445,
w1445,-4589,-3896,40;w1445,-4530,-3843,;t623;n1227;qo623
?WARRIOR;w1445,-4538,-3728,;R;n1228
?PALADIN;w1445,-4513,-3693,;R;n1229
w1445,-4532,-3747,;a6624;n1142
qo6624;w1445,-4532,-3747,;U16991;c6624,1;n1143;n1144;n1145
qc6624;w1445,-4532,-3747,;t6624;n1142
qd6624
qc1258;w1445,-4458,-3625,;t1258;n1146
w1445,-4471,-3616,;B902;n903
#W+;w1445,-3860,-3808,25
qo1187;w1445,-3814,-4010,;c1187,1
w1445,-2608,-4348,;t625;a626;qd624
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
?MAGE;w1455,-961,-4716,;V;o17031,10,;n799
#W+;h;qo626
w1445,-4517,-3829,;F925;n896
a1690;n322;w1446,-3839,-7187,;a1707;n1230;w1446,-3840,-7183,
?HUNTER;w1446,-3824,-7163,;n1161
w1446,-3831,-7113,;a3022;n1231;D!ZF
w1446,-3777,-7106,;t2864;n323;qo2864
w1446,-3735,-7128,;t1188;a1189;n1232;qo1188
?HUNTER;#WL2;w1446,-3510,-7119,0;w1446,-3510,-7119,50;w1446,-3907,-6992,;r23111;m1233
#WL3;w1441,-3868,-6229,;z1441
w1441,-3868,-6229,;t1137;n912;qo1137
w1441,-3872,-6229,;a2770;n324;DZF
w1441,-3856,-6233,;t1119;qd1118;n911
w1441,-3968,-6199,;t1189;qo1189;n1030
#LL3;w1441,-3961,-6193,;a1190;n913;qd1137
#W+;w1441,-3945,-6226,;n1234;t1191;qd1137
w1441,-3830,-6237,;t1190;a1194;qd1137
w1441,-3856,-6233,;a1120;qd1118;n911
w1441,-3846,-6224,;t1120;qd1118;n1235
w1441,-3856,-6233,;a1122;qd1118;n911
w1441,-3961,-6193,;t1194;n913;qd1137
#WL4;w1446,-3703,-6727,;z1446
?HUNTER;#LL2;w1446,-3824,-7163,;n1161
#WL5;c1452,1;qo1452;m1236
#LL6
#WL4;w1446,-4386,-7007,0;w1446,-4607,-7301,0;c1690,1;m1237;c1690,2;m1238;c1707,1;m1237;m1238
w1446,-4811,-6899,;a8365;n1239
w1446,-4841,-6903,;a3520;n316
#LL4;a8366;n1240;w1446,-4846,-6974,;t2872;a2873;n1241;w1446,-4849,-6978,
#LL7;w1446,-4368,-6952,0;w1446,-4624,-7221,50;w1446,-4609,-7331,50;w1446,-4584,-7419,50;w1446,-4550,-7264,50;w1446,-4630,-7329,;c1690,1;m1237;c1690,2;m1238;c1707,1;m1237;m1238
?HUNTER;w1446,-3856,-7987,;a3161;n405
?HUNTER;#W+;#o;e;U9978;qo3161
?HUNTER;w1446,-3051,-9173,50;w1446,-2955,-9256,70;w1446,-3393,-8871,70;w1446,-3518,-8857,70;w1446,-3051,-9173,50;w1446,-2955,-9256,70;w1446,-3393,-8871,70;w1446,-3518,-8857,;c3161,1;U9978
?HUNTER;#W+;#o;e;qo3161
?HUNTER;w1446,-3856,-7987,;t3161;n405
#LL5;w1446,-3827,-7205,;n1242
#LL8;t1690;n322;w1446,-3839,-7187,;t1707;n1230;w1446,-3840,-7183,
DZF;w1446,-3766,-7198,;a3042;n321
DZF;w1446,-3839,-7187,;a2768;n322
DZF;w1446,-3777,-7106,;a2865;n323
DZF;w1446,-5281,-8043,;w1446,-2891,-6788,;s978
DZF;w1446,-2904,-6831,40;w1446,-2891,-6788,;s978
#WL9;DZF;c3042,1;qo3042
#W+;DZF;c2865,1;qo2865
#o;DZF;c3527,1;m325;qo3527
DZF;c2865,1;qo2865
#WL10;DZF;o8444,1,;qo2991,2768;m326
DZF;c2991,1;c2768,1;qo2991;qo2768
DZF;c2991,1;qo2991
#LL10;DZF;c2768,1;qo2768
#o;DZF;c2846,1;c3527,2;m327;qo2846;qo3527
#o;DZF;c2846,1;m327;qo2846
#o;DZF;c3527,2;m327;qo3527
#LL9;DZF;c2770,1;m328;qo2770
DZF;c3042,1;qo3042
#WL11;DZF;s976
DZF;qc3042;w1446,-3766,-7198,;t3042;n321
DZF;qc2768;w1446,-3839,-7187,;t2768;n322
DZF;qc2865;w1446,-3777,-7106,;t2865;n323
w1446,-3831,-7113,;a3022;n1231;DZF
#o;DZF;qc3527;w1446,-4841,-6903,;t3527;n316
#WL11;DZF;w1441,-3856,-6233,;s2240
DZF;qc2770;w1441,-3872,-6229,;t2770;n324
#o;DZF;X2770
#LL12]] },
    { "F", "43-44 Tanaris/Dustwallow", 43, 44, "44-48 Feralas", "WARLOCK", [[
w1413,-3770,-898,;f32;n495
w1445,-4589,-3896,40;w1445,-4530,-3843,;t623;n1227
?WARRIOR;w1445,-4538,-3728,;R;n1228
?PALADIN;w1445,-4513,-3693,;R;n1229
w1445,-4532,-3747,;a6624;n1142
qo6624;w1445,-4532,-3747,;U16991;c6624,1;n1143;n1144;n1145
qc6624;w1445,-4532,-3747,;t6624;n1142
qc1258;w1445,-4458,-3625,;t1258;n1146
w1445,-4471,-3616,;B902;n903
w1445,-4517,-3829,;F925;n896
a1690;n322;w1446,-3839,-7187,;a1707;n1230;w1446,-3840,-7183,
w1446,-3831,-7113,;a3022;n1231
w1446,-3777,-7106,;t2864;n323
w1446,-3735,-7128,;t1188;a1189;n1232
#WL1;c1452,1;qo1452;m1236
#WL2;w1446,-4386,-7007,0;w1446,-4607,-7301,0;c1690,1;m1237;c1690,2;m1238;c1707,1;m1237;m1238
w1446,-4811,-6899,;a8365;n1239
w1446,-4841,-6903,;a3520;n316
#LL2;a8366;n1240;w1446,-4846,-6974,;t2872;a2873;n1241;w1446,-4849,-6978,
w1446,-4368,-6952,0;w1446,-4624,-7221,50;w1446,-4609,-7331,50;w1446,-4584,-7419,50;w1446,-4550,-7264,50;w1446,-4630,-7329,;c1690,1;m1237;c1690,2;m1238;c1707,1;m1237;m1238
#LL1;t1690;n322;w1446,-3839,-7187,;t1707;n1230;w1446,-3840,-7183,
#WL3;w1441,-3868,-6229,;z1441
w1441,-3868,-6229,;t1137;n912
w1441,-3856,-6233,;t1119;a1120;qd1118;n911
w1441,-3846,-6224,;t1120;qd1118;n1235
w1441,-3856,-6233,;a1122;qd1118;n911
w1441,-3968,-6199,;t1189;n1030
#LL3;w1441,-3961,-6193,;a1190;n913
#W+;w1441,-3945,-6226,;n1234;t1191
w1441,-3830,-6237,;t1190;a1194
w1441,-3961,-6193,;t1194;n913
DZF;w1441,-3872,-6229,;a2770;n324
DZF;w1446,-3766,-7198,;a3042;n321
DZF;w1446,-3839,-7187,;a2768;n322
DZF;w1446,-3777,-7106,;a2865;n323
DZF;w1446,-5281,-8043,;w1446,-2891,-6788,;s978
DZF;w1446,-2904,-6831,40;w1446,-2891,-6788,;s978
#WL4;DZF;c3042,1;qo3042
#W+;DZF;c2865,1;qo2865
#o;DZF;c3527,1;m325;qo3527
DZF;c2865,1;qo2865
#WL5;DZF;o8444,1,;qo2991,2768;m326
DZF;c2991,1;c2768,1;qo2991;qo2768
DZF;c2991,1;qo2991
#LL5;DZF;c2768,1;qo2768
#o;DZF;c2846,1;c3527,2;m327;qo2846;qo3527
DZF;c2846,1;m327;qo2846
#o;DZF;c3527,2;m327;qo3527
#LL4;DZF;c2770,1;m328;qo2770
DZF;c3042,1;qo3042
#WL6;DZF;s976
DZF;qc3042;w1446,-3766,-7198,;t3042;n321
DZF;qc2768;w1446,-3839,-7187,;t2768;n322
DZF;qc2865;w1446,-3777,-7106,;t2865;n323
#o;DZF;qc3527;w1446,-4841,-6903,;t3527;n316
#WL6;DZF;w1441,-3856,-6233,;s2240
DZF;qc2770;w1441,-3872,-6229,;t2770;n324
#o;DZF;X2770
h
?WARLOCK;#W+;w1445,-3876,-3802,45
?WARLOCK;qo1799;w1445,-3391,-4032,;t1799;a4961;n320
?WARLOCK;#o;qd1799;w1445,-3391,-4032,;a4961;n320
?WARLOCK;qo4961;w1445,-3383,-4019,;c4961,1;m1243
?WARLOCK;qo4961;w1445,-3391,-4032,;t4961;a4976;n320
?WARLOCK;#o;qd4961;w1445,-3391,-4032,;a4976;n320
w1445,-2608,-4348,;t625;a626;qd624
#W+;k;n166
w1445,-4517,-3829,;f80;n896
?WARLOCK;w1413,-3711,-783,;n944;t4962;t4976
?WARLOCK;w1413,-3711,-783,;n944;a4964;t4964;qd4962;qd4976
w1413,-3724,-916,-1;w1413,-3729,-914,-1;n941;n942]] },
    { "F", "44-48 Feralas", 44, 48, "48-49 Tanaris/Hinterlands", "", [[
w1413,-3770,-898,<WARLOCK;w1446,-3738,-7225,<!WARLOCK;f41;n495<WARLOCK;n926<!WARLOCK
w1444,3313,-4345,;a2821;n1244
?HUNTER;#W+;w1444,3255,-4366,;n1245
?HUNTER;w1444,3371,-4646,;r17266;m1246
#WL1;w1444,3284,-4364,;V;n1247
?HUNTER;#WL1;w1444,3312,-4379,;V;n1248
w1444,3290,-4382,;B1249;n1250
?HUNTER;w1444,3255,-4366,;n1245;Z1444,1
#LL2
n474;w1444,3330,-4506,;a2866;w1444,3337,-4506,;n1251
a2939;n1252;w1444,3233,-4475,;a2982;w1444,3230,-4480,;n404
#LL1;w1444,3208,-4473,10;w1444,3227,-4458,;t4124;a4125;n1253
w1444,3613,-4792,;t2866;a2867
t2867;a3130;n474;w1444,3337,-4506,;t3130;a2869;w1444,3330,-4506,;n1251
w1444,3593,-4776,70;w1444,3621,-4924,70;w1444,3384,-4850,70;w1444,3426,-4702,70;w1444,3593,-4841,;c2869,1;m1254;m1255;m1256;m1257
w1444,3330,-4506,;t2869;a2870;n474
#W+;w1444,3670,-5375,40;w1444,3626,-5490,30
w1444,3460,-5637,;c2870,1;m1258
o8705,1,2766;m1259;m1260;m1261
w1444,3525,-5565,;x45,87500,;m1259;m1260;m1261
#W+;w1444,2751,-5845,40;w1444,2575,-5820,40
w1444,2284,-5376,;t4125;a4127
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?MAGE;#W+;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
#W+;h
w1444,3208,-4473,10;w1444,3227,-4458,;t4127;a4129;n1253
w1444,3187,-4396,;t4129;a4130;n1262
w1444,3208,-4473,10;w1444,3227,-4458,;t4130;a4131;n1253
w1444,3330,-4506,;t2870;a2871;n474
w1444,3351,-4454,;t2871;n1263
#W+;w1444,2309,-4447,150
#WL3;w1444,1824,-4631,0;w1444,2203,-4192,0;w1444,1425,-4720,0;U10699;c3520,1;m318;m317;n319
#WL3;w1444,1355,-5100,0;c1452,2;m1264;m1265;c1452,3;m1266;qo1452
w1444,1591,-4477,;z1414
w1444,1575,-4982,50;w1444,1723,-4937,;c2821,1;m1267;m1268;m1269
U8705;o8705,1,2766;a2766;i8705,1
qo2766;w1444,1734,-4947,;t2766;n1270
qd2766;w1444,1734,-4947,;a2767;a1;n1270
qo2767;w1444,2268,-4377,;c2767,1;n1270
#l;#LL4;w1444,1713,-5812,0;w1444,1504,-5883,0;w1444,1500,-5922,0;w1444,1556,-5890,0;w1444,1713,-5812,10;w1444,1504,-5883,10;w1444,1500,-5922,10;w1444,1556,-5890,0;o8564,1,2741
#LL3;c2982,2;m1271;w1444,1304,-5292,60;w1444,1381,-5475,60;w1444,1274,-5431,60;w1444,1208,-5543,60;w1444,1308,-5460,;w1444,1154,-5753,0;w1444,1334,-5607,0;c2982,1;m1272;w1444,1304,-5292,60;w1444,1381,-5475,60;w1444,1274,-5431,60;w1444,1208,-5543,60;w1444,1335,-5353,60;w1444,1201,-4966,60;w1444,1172,-4883,60;w1444,1304,-5292,;w1444,1154,-5753,0;w1444,1334,-5607,0;c2982,3;m1273;w1444,1335,-5353,60;w1444,1201,-4966,60;w1444,1172,-4883,60;w1444,1201,-4966,
#W+;w1444,1383,-4941,0;w1444,1460,-4873,0;w1444,1591,-4845,0;w1444,1484,-5176,0;w1444,1322,-5172,0;c1452,2;m1264;m1265;c1452,3;m1266;qo1452
w1444,1744,-4554,60;w1444,1411,-4581,60;w1444,1216,-4720,60;w1444,1564,-4869,60;w1444,1369,-5091,60;w1444,1230,-5249,;w1444,1744,-4554,0;w1444,1411,-4581,0;w1444,1216,-4720,0;w1444,1564,-4869,0;w1444,1369,-5091,0;U10699;c3520,1;m318;m317;n319
w1444,1383,-4941,55;w1444,1460,-4873,55;w1444,1591,-4845,55;w1444,1484,-5176,55;w1444,1322,-5172,;c1452,2;m1264;m1265;c1452,3;m1266;qo1452
w1444,816,-4538,0;w1444,816,-4538,30;w1444,858,-4482,;a2969;n1274;m1275;m1276;m1277
w1444,808,-4533,;c2969,1;m1275;m1276;m1277;n1278
t2969;n1274;w1444,858,-4482,;a2970;w1444,858,-4480,;n1279
#LL5;w1444,809,-4525,60;w1444,667,-4540,60;w1444,636,-4178,60;w1444,796,-4164,60;w1444,636,-4178,;w1444,796,-4164,0;c2970,1;m1275;c2970,2;m1276;c2970,3;m1277
#LL6;w1444,858,-4480,;t2970;a2972;n1279
w1444,346,-4976,;t4131;a4135
w1444,347,-4975,;U11463;o11463,1,4281;a4281
#W+;w1444,329,-5292,100;w1444,383,-5354,15
w1444,432,-5319,;t4135;a4265
#LL7;w1444,432,-5319,;c4265,1
#LL8
H{0
w1444,809,-4525,;h
w1444,3313,-4345,;t2821;n1244
w1444,3208,-4473,10;w1444,3227,-4458,;t4265;a4266;n1253
w1444,3337,-4506,;t4266;a4267;n1251
?HUNTER;w1444,3312,-4379,;V;n1248
?!MAGE !DRUID DRUID MAGE;#W+;w1444,3621,-5495,
?!MAGE !DRUID;w1444,3340,-4371,;F207;n1029
?DRUID;#LL9;Z1444,1
?DRUID;w1450,-2594,7867,;R;n653;Z1450,1
?DRUID;w1450,-2400,7795,;F207;n654;Z1450,1
?MAGE;#LL10;w1444,3340,-4371,;z1457;Z1444,1
?MAGE;w1457,2523,9583,10;w1457,2496,9634,;t4267;n1280;Z1457,1
?MAGE;w1457,2525,9663,;t2972;n793;Z1457,1
?MAGE;#W+;w1457,2627,9946,;z1438;Z1457,1
w1438,989,8707,;t3022;a3661;n1281
w1438,1010,8720,10;w1438,993,8701,;t2939;n1282
w1438,1003,8728,;a2940
w1438,993,8701,;t2940;a2941;n1282
w1438,969,8795,;z1457
?MAGE;w1457,2509,9659,;r3565;n792
?PRIEST;w1457,2537,9654,;R;n586;Z1457,1
w1457,2523,9583,10;w1457,2496,9634,;t4267;n1280
w1457,2525,9663,;t2972;n793
w1457,2343,9857,-1;w1457,2342,9873,-1;o9259,5,2880;o2799,10,348;o11186,7,4284;o11185,7,4284;o11184,7,4284;o11188,7,4284;n1283;n1284
?WARRIOR;w1457,2317,9992,;R;n582;Z1457,1
?ROGUE;w1457,2601,10121,30;w1457,2547,10084,;R;n583;Z1457,1
?HUNTER;w1457,2511,10178,;R;n584;Z1457,1
?NightElf;r828;w1457,2529,10126,;V;w1457,2533,10130,;x{40,0,1;Z1457,1;n1285;n1286
?Human !WARLOCK !PALADIN;#W+;w1429,-1380,-9453,
?Dwarf !PALADIN;#W+;w1426,-1320,-5538,
?Gnome !WARLOCK;#W+;w1426,-621,-5453,
#WL11;DUlda;z1455
DUlda;w1455,-1304,-4631,;a2398;n288
#LL11;DUlda;w1455,-1300,-4619,;a1360;n287
DUlda;w1455,-1152,-4821,;F289;n165
DUlda;qd2500;w1432,-3001,-5377,15;w1432,-3016,-5396,;a17;n290
DUlda;qd739;w1432,-3812,-5695,;a704;n291
#WL12;DUlda;w1432,-3291,-5946,0;w1432,-3282,-5902,65;w1418,-3304,-6019,;z1418
DUlda;w1418,-3398,-6452,;a720
DUlda;t720;a721;w1418,-3408,-6609,;n292
DUlda;w1418,-3357,-7164,;a709;n295
DUlda;w1418,-2179,-7226,;w1418,-2462,-7359,;w1418,-2353,-7349,;w1418,-3191,-6090,;z1415
#WL13;DUlda;w1415,-3170,-6092,;z1415
#WL13;DUlda;c704,1;qo704
#WL13;DUlda;c17,1;qo17
DUlda;w1415,-3022,-6065,;t721;a722;n305
DUlda;w1415,-3050,-6156,30;w1415,-3040,-6193,;c722,1;m306;qo722
DUlda;w1415,-3057,-6202,;c709,1;qo709
DUlda;w1415,-2964,-6279,;c1360,1;qo1360
#LL13;DUlda;w1415,-3022,-6065,;t722;a723;n305;qd721
DUlda;w1415,-2955,-6099,55;w1415,-2878,-6146,55;w1415,-3040,-6151,55;w1415,-2955,-6099,;c704,1;c17,1;qo704;qo17
DUlda;w1415,-2955,-6099,55;w1415,-2878,-6146,55;w1415,-3040,-6151,55;w1415,-2955,-6099,;c704,1;qo704
DUlda;w1415,-2955,-6060,;s1337
#WL14;DUlda;c17,1;qo17
DUlda;t2398;a2240;n307;qo2398
DUlda;a2240;n307
#W+;DUlda;o7740,1,2240;o7741,1,2240;U7740;U7741;m308;qo2240
#LL14;DUlda;U7740;U7741;U7733;c2240,1;qo2240
DUlda;c17,1;qo17
DUlda;a2278
DUlda;c2278,1;n309
DUlda;t2278;a2279
DUlda;Z1418,
DUlda;w1418,-3357,-7164,;t709;n295;qc709
#LL13;DUlda;w1418,-3408,-6609,;t723;a724;n292;qd721
#WL15;DUlda;w1418,-3311,-6053,0;w1432,-3284,-5924,;z1432
DUlda;w1432,-3812,-5695,;t704;n291;qc704
DUlda;w1432,-3001,-5377,15;w1432,-3016,-5396,;t17;n290;qc17
#LL15;DUlda;w1432,-2930,-5425,;f6;n310
DUlda;w1455,-1266,-4667,;t2279;a2439;n242;qd2278
DUlda;w1455,-1304,-4631,;t2240;n288;qc2240
DUlda;w1455,-1300,-4619,;t1360;n287;qc1360
DUlda;t724;a725;n311;w1455,-1327,-4632,;t725;a726;n312;w1455,-1325,-4620,;t726;n311;w1455,-1327,-4632,;qd721
DUlda;w1455,-981,-4881,;t2439;n313;qd2278
DUlda;a2198;U7666;i7666,1
DUlda;w1455,-1001,-4588,;t2198;n260;qo2198
DUlda;w1455,-1001,-4588,;a2199;n260;qd2198
DUlda;w1455,-1001,-4588,;c2199,1;t2199;n260;qo2199
h
w1444,3621,-5495,;x47,0,
w1444,3621,-5495,;x48,0,
#WL16;h;H}0
w1444,3230,-4480,;t2982;a3445;n404
?HUNTER;w1444,3312,-4379,;V;n1248
#W+;w1444,3340,-4371,;f31;n1029
w1444,-788,-4524,;t4281;U11463;n268
#LL16;w1444,-778,-4491,;F925;n910]] },
    { "F", "48-49 Tanaris/Hinterlands", 48, 49, "49-50 Tanaris/Un'Goro", "", [[
w1446,-3827,-7205,;n1242
?skip;w1446,-3793,-7193,;n1287;a2605
w1446,-3842,-7159,;B1288;b976;n1289
w1446,-3833,-7116,;t2741;i8564,1
#o;i8647,1;U8647
w1446,-3831,-7113,;t2941;a2944;n1231
#o;w1446,-3831,-7113,;a2750;t2750;n1231;i8646,1
#o;w1446,-3831,-7113,;a2749;t2749;n1231;i8645,1
#o;w1446,-3831,-7113,;a2748;t2748;n1231;i8644,1
#o;w1446,-3831,-7113,;a2747;t2747;n1231;i8643,1
#o;i9539,1;U9539
#o;i9540,1;U9540
#o;i9541,1;U9541
?skip;w1446,-3776,-7106,;n323;a3362
#LL1;w1446,-3683,-7139,;a992;n1290
#WL2;c1452,1;qo1452;m1236;m1291
w1446,-2911,-7220,;U8584;c992,1;m1292
w1446,-3683,-7139,;t992;a82;n1290
#LL2;w1446,-2681,-7705,70;w1446,-2741,-7806,70;w1446,-2674,-7903,70;w1446,-2675,-8119,70;w1446,-2406,-8135,70;w1446,-2346,-7996,70;w1446,-2681,-7705,;c82,1;m1293;m1294;m1295;m1292;m1296;m1297
w1446,-4057,-7046,50;w1446,-3889,-7333,50;w1446,-3633,-7524,;w1446,-3296,-7697,0;c1452,1;qo1452;m1236;m1291
?skip;#W+;c3362,1;c3362,2
?skip;w1446,-2199,-8822,;c2605,1
#W+;k;n166
?skip;w1446,-3793,-7193,;t2605;n1287;a2606
?skip;w1446,-3741,-7111,;t2606;n1298;a2641
w1446,-3730,-7115,;n1299;t82
?skip;w1446,-3683,-7139,;a10;n1290
w1446,-3738,-7225,;f32;n926
w1445,-4724,-3997,;z1437;Z1425,
#W+;w1437,-782,-3793,;F1120;n167
w1425,-1950,325,;a2988;n314
?skip;w1425,-2146,323,;n1300;a2880
#s;#WL3;c3661,1
w1425,-2612,220,;t1452;a1469;n1122;qo1452
#o;w1425,-2612,220,;a1469;n1122;qd1452;qa1452
#WL4;o9259,5,2880;m1301;m1302;m1303;m1304
w1425,-2806,-4,;c2988,3
#LL4;c2988,1;w1425,-2471,-43,;c2988,2;w1425,-2465,-43,
#LL5;w1425,-2419,28,70;w1425,-2541,-53,70;w1425,-2816,-27,;o9259,5,2880;m1301;m1302;m1303;m1304
w1425,-2121,303,25;w1425,-2146,323,;a2880;t2880;a2877;n1300
w1425,-1950,325,;t2988;a2989;n314
?skip;w1425,-3139,-64,;c2641,1
w1425,-3454,-289,;c2989,1
#LL3;w1425,-3368,425,60;w1425,-3355,444,60;w1425,-3795,367,;c2877,1;m1305;c2877,2;m1306
w1425,-3211,68,70;w1425,-2865,-25,70;w1425,-2715,-125,70;w1425,-2641,68,70;w1425,-2384,27,70;w1425,-2345,230,70;w1425,-2179,119,70;w1425,-2657,-25,;c3661,1
U8704;o8704,1,485;a485;i8704,1
qo485;w1425,-3475,500,;t485;n1307
qd485;w1425,-3475,500,;a836;a1;n1307
qo836;w1425,-4365,-231,40;w1425,-4509,-120,45;w1425,-4629,-106,;c836,1;n1270
#WL6;H{360
#W+;c580,1
#LL6;w1425,-4730,198,70;w1425,-4702,109,70;w1425,-4731,73,70;w1425,-4731,19,70;w1425,-4685,-32,70;w1425,-4668,-58,70;w1425,-4634,-93,70;w1425,-4605,-109,70;w1425,-4534,-143,70;w1425,-4498,-171,70;w1425,-4474,-217,70;w1425,-4529,-249,70;w1425,-4598,-266,70;w1425,-4601,-304,70;w1425,-4574,-355,70;w1425,-4528,-362,70;w1425,-4521,-406,70;w1425,-4542,-449,70;w1425,-4702,109,70;w1425,-4498,-171,;U9328;c2944,1;m1308
w1425,-4720,201,70;w1425,-4628,-86,70;w1425,-4559,-338,70;w1425,-4489,-189,70;w1425,-4728,109,70;w1425,-4574,-214,;c580,1
w1425,-4685,265,;t626;qo626
w1425,-3392,-226,;H{0
#LL7;h;H}0]] },
    { "F", "49-50 Tanaris/Un'Goro", 49, 50, "50-50 Stranglethorn Vale", "", [[
w1446,-3827,-7205,;n1242
w1446,-3839,-7187,;n322;a1691
w1446,-3863,-7135,;a5863;n1309
w1446,-3795,-7119,;a2781;a2875
?skip;w1446,-3776,-7106,;n323;a3362
w1446,-3683,-7139,;n1290;a10
?skip;w1446,-3793,-7193,;n1287;a2605
?skip;w1446,-3741,-7111,;t2641;n1298;a2661
?skip;w1446,-3793,-7193,;t2661;n1287;a2662;t2662
?skip;w1446,-3776,-7106,;n323;t3362;qc3362
#LL1;w1446,-3856,-7987,;t3445;a3444<HUNTER;a3161<!HUNTER;n405;qo3445
#o;w1446,-3856,-7987,;a3444<HUNTER;a3161<!HUNTER;n405;qd3445
#o;w1446,-3856,-7987,;a3161;n405;qa3161
#W+;w1446,-4272,-7685,0;w1446,-4270,-7556,0;w1446,-4364,-7591,0;w1446,-4411,-7378,0;w1446,-4605,-7614,0;w1446,-4627,-7709,0;w1446,-4706,-7692,0;w1446,-4732,-7560,0;c1691,1;m1310;c1691,2;m1311;c1691,3;m1312
w1446,-4317,-7766,60;w1446,-4483,-7632,60;w1446,-4607,-7347,60;w1446,-4428,-7526,60;w1446,-4283,-7669,60;w1446,-4607,-7347,60;w1446,-4283,-7669,60;w1446,-4417,-7615,;c2781,1;m1313
#LL2;w1446,-4272,-7685,60;w1446,-4270,-7556,60;w1446,-4364,-7591,60;w1446,-4411,-7378,60;w1446,-4605,-7614,60;w1446,-4627,-7709,60;w1446,-4706,-7692,60;w1446,-4732,-7560,;c1691,1;m1310;c1691,2;m1311;c1691,3;m1312
#W+;w1446,-4978,-7790,;s1336
#WL3;c8366,1;m1314;c8366,2;m1315;c8366,3;m1316;c8366,4;m1317;c8365,1;m1314;m1315;m1316;m1317;o9250,1,2876;m1314;m1315;m1316;m1317;U9276
#WL3;w1446,-5281,-8043,0;c2875,1;m1318
#LL3;w1446,-5197,-8026,;c2873,1;qo2873
#W+;c8366,1;m1314;c8366,2;m1315;c8366,3;m1316;c8366,4;m1317;c8365,1;m1314;m1315;m1316;m1317;o9250,1,2876;m1314;m1315;m1316;m1317;U9276
w1446,-5281,-8043,;c2875,1;m1318
#LL4;c8366,1;m1314;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,;c8366,2;m1315;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,;c8366,3;m1316;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,;c8366,4;m1317;w1446,-5405,-7984,;c8365,1;m1314;m1315;m1316;m1317;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,70;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,50;w1446,-5405,-7984,60;w1446,-5197,-8026,;o9250,1,2876;m1314;m1315;m1316;m1317;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,70;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,50;w1446,-5405,-7984,60;w1446,-5197,-8026,;U9276;m1314;m1315;m1316;m1317
w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,70;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,50;w1446,-5405,-7984,60;w1446,-5197,-8026,;x48,0,;o8623,1,351;m1314;m1315;m1316;m1317
x49,0,;m1314;m1315;m1316;m1317
#WL5;#o;e;U9978;qo3161
#W+;c5863,1;m1319;c5863,2;m1320
#LL5;w1446,-3393,-8871,70;w1446,-3518,-8857,70;w1446,-3051,-9173,50;w1446,-2955,-9256,70;w1446,-3393,-8871,70;w1446,-3518,-8857,;c3161,1;U9978;qo3161
#W+;#o;e;qo3161
#W+;w1446,-3988,-9130,20
#LL6;w1446,-4080,-9149,;c10,1
w1446,-4375,-8852,;U8623;o8623,1,351;a351;i8623,1
w1446,-4375,-8852,;t351;qo351;n1321
qd351;w1446,-4375,-8852,;a648;a1;n1321
qo648;w1446,-4841,-6939,;c648,1;n1321
#s;#LL7;a2876;i9250,1;U9250
t8366;t2875;t2876;n1240;w1446,-4846,-6974,;t2873;a2874;n1241;w1446,-4849,-6978,;i9250,1;U9250;qo2873
#o;#LL8;#QL7;t8366;t2875;n1240;w1446,-4846,-6974,;t2873;a2874;n1241;w1446,-4849,-6978,;qo2873
#o;t8366;t2875;t2876;n1240;w1446,-4846,-6974,;i9250,1;U9250
#o;#QL7;t8366;t2875;n1240;w1446,-4846,-6974,
#o;a2874;n1241;w1446,-4849,-6978,;qd2873
w1446,-4811,-6899,;t8365;n1239
w1446,-4841,-6903,;t3520;n316;qo3520
?HUNTER;w1446,-4842,-6886,;V;n1322
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
h
w1446,-3839,-7187,;n322;t1691;t2781
#o;w1446,-3863,-7135,;a5863;n1309
w1446,-3794,-7193,;a2605;n1287
w1446,-3683,-7139,;t10;a110;n1290
w1446,-3730,-7115,;t110;a113;n1299
w1446,-3777,-7106,;a3362;n323
w1446,-3683,-7139,;n1290;t113
?!HUNTER;w1446,-3856,-7987,;t3161;a3444;n405;qd3445
#o;w1446,-3856,-7987,;t3161;n405;qc3445
#WL9;w1446,-3082,-8534,;s983
#W+;c5863,1;m1319;c5863,2;m1320
#LL9;w1446,-3082,-8534,;c5863,3;m1323
w1446,-2829,-8494,70;w1446,-2885,-8259,70;w1446,-3051,-8229,70;w1446,-3160,-8410,70;w1446,-2829,-8494,70;w1446,-2885,-8259,70;w1446,-3051,-8229,70;w1446,-3160,-8410,;c5863,1;m1319;c5863,2;m1320
qo2605;qo3362;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,70;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,70;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,;c3362,1;m1324;c3362,2;m1325;c2605,1;m1326
qo2605;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,70;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,70;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,;c2605,1;m1326
#LL10;qo3362;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,70;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,70;w1446,-2190,-8930,70;w1446,-2186,-8783,70;w1446,-2303,-8812,70;w1446,-2320,-8918,;c3362,1;m1324;c3362,2;m1325
#W+;w1446,-2080,-8455,0;w1446,-2080,-8455,125;w1449,-2117,-7840,;z1449
D!ST;w1449,-2117,-7840,;a4289;a4290;n376
DST;w1449,-2117,-7840,;a4289;a4290;a9052<DRUID;n376
?DRUID;#WL11;DST;qo9052;c9052,2
#WL12;o11186,7,4284;o11185,7,4284;o11184,7,4284;o11188,7,4284
#WL12;o11018,25,
w1449,-1798,-7659,;a3844
w1449,-1802,-7670,;t3844;a3845
w1449,-2010,-7365,;c4290,1
?!WARRIOR !ROGUE !PALADIN !DRUID;#WL13;s541
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-1056,-6204,;a4141;n1327
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-1119,-6166,;U11107;c3845,1;c3845,2;c3845,3;qo3845
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-1119,-6166,;t3845;a3908;n1328
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-1093,-6143,;o11116,1,3884;a3884;t3884;U11116;i11116,1;n1329
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-1018,-6033,;a4284;t4284;i11186,7;i11185,7;i11184,7;i11188,7;n1330
?!WARRIOR !ROGUE !PALADIN !DRUID;#LL13;w1449,-1140,-6110,;P1331;n1332
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-2264,-7062,80;w1449,-2042,-6524,80;w1449,-1598,-6894,80;w1449,-2227,-6948,80;w1449,-1968,-6771,80;w1449,-2264,-7062,80;w1449,-2042,-6524,80;w1449,-1598,-6894,80;w1449,-2227,-6948,80;w1449,-1968,-6771,;c4141,1;m1333;m1334;m1335
w1449,-2117,-7840,;t4290;a4291;n376
w1449,-1958,-7768,8;w1449,-1931,-7613,8;w1449,-1721,-7748,8;w1449,-1771,-7594,8;w1449,-1807,-7875,8;w1449,-1958,-7768,8;w1449,-1931,-7613,;w1449,-1958,-7768,0;w1449,-1721,-7748,0;w1449,-1771,-7594,0;w1449,-1807,-7875,0;c4291,1;m1336
w1449,-2117,-7840,;t4291;a4292;n376
#LL11;w1449,-1958,-7768,70;w1449,-1931,-7613,70;w1449,-1721,-7748,70;w1449,-1771,-7594,70;w1449,-1807,-7875,70;w1449,-1958,-7768,70;w1449,-1931,-7613,;o11116,1,3884;a3884;U11116
?DRUID;#W+;DST;qo9052;c9052,2
?skip;w1449,-1103,-6252,;n1337;a4503
?skip;w1449,-1076,-6150,;n1338;a3882
?WARRIOR/ROGUE/PALADIN/DRUID;#WL12;s541
?WARRIOR/ROGUE/PALADIN/DRUID;w1449,-1119,-6166,;U11107;c3845,1;c3845,2;c3845,3;qo3845
?WARRIOR/ROGUE/PALADIN/DRUID;w1449,-1119,-6166,;t3845;a3908;n1328
?WARRIOR/ROGUE/PALADIN/DRUID;w1449,-1093,-6143,;o11116,1,3884;a3884;t3884;U11116;i11116,1;n1329
?WARRIOR/ROGUE/PALADIN/DRUID;w1449,-1018,-6033,;a4284;t4284;i11186,7;i11185,7;i11184,7;i11188,7;n1330
?skip;#WL14;c4503,1;c4503,2;c3882,1;qo4503;qo3882
?skip;#s;#WL15;w1449,-1946,-6657,0;c4141,1
?skip;w1449,-2039,-6732,;c4141,1
?WARRIOR/ROGUE/PALADIN/DRUID;#LL12;w1449,-1140,-6110,;P1331;Z1446,;n1332
?!WARRIOR !ROGUE !PALADIN !DRUID;#LL12;h;Z1446,
w1446,-3827,-7205,;n1242
w1446,-3827,-7205,;n1242
w1446,-3794,-7193,;t2605;a2606;n1287
w1446,-3863,-7135,;t5863;n1309
w1446,-3777,-7106,;t3362;n323
w1446,-3742,-7111,;t2606;a2641;n1298
w1446,-3683,-7139,;n1290;a162
?!WARRIOR !ROGUE !PALADIN !DRUID;#W+;qc4141;w1446,-3738,-7225,;F1339;n926;Z1446,1
?!WARRIOR !ROGUE !PALADIN !DRUID;qc4141;w1449,-1056,-6204,;t4141;a4142;n1327
?!WARRIOR !ROGUE !PALADIN !DRUID;qd4141;w1449,-1056,-6204,;a4142;n1327
?!WARRIOR !ROGUE !PALADIN !DRUID;#o;w1449,-1093,-6143,;o11116,1,3884;a3884;t3884;U11116;i11116,1;n1329;Z1449,1
?!WARRIOR !ROGUE !PALADIN !DRUID;#o;w1449,-1018,-6033,;a4284;t4284;i11186,7;i11185,7;i11184,7;i11188,7;n1330;Z1449,1
?!WARRIOR !ROGUE !PALADIN !DRUID;w1449,-1140,-6110,;f80;n1332;Z1449,1
w1446,-3738,-7225,;f80;n926;Z1446,1
w1413,-3836,-999,;z1434]] },
    { "F", "50-50 Stranglethorn Vale", 50, 50, "50-51 Searing Gorge", "", [[
w1434,517,-14300,;n1340;a8551
w1434,458,-14433,;a348;n1341
w1434,448,-14447,;t2874;n1189;qo2874
w1434,489,-14464,;n1226;t580;qo580
w1434,490,-14453,;n950;t1122;qo1122
w1434,487,-14445,;n1186;a608;qd604
w1434,411,-14417,;n1342;t2767;qc2767
w1434,411,-14417,;n1342;t648;qc648
w1434,411,-14417,;n1342;t836;qc836
w1434,411,-14417,;n1342;a3721;t3721;qd836;qd648;qd2767
G2<WARRIOR/ROGUE/PALADIN/MAGE;w1434,738,-14228,;o3985,1,8552;U3985;a8552;m1343
#W+;w1434,37,-14285,60;w1434,51,-14453,60;w1434,157,-14548,60;w1434,155,-14667,60;U4098;o4098,1,594;a594
c608,2;m1344;w1434,353,-14926,;c608,3;m1345;w1434,269,-15024,;c608,1;m1346;w1434,122,-14922,;qo608
w1434,-95,-14709,60;w1434,-120,-14466,60;w1434,-433,-14439,60;w1434,-30,-14260,60;w1434,-145,-14085,60;w1434,-155,-13936,60;w1434,-246,-13797,60;U4098;o4098,1,594;a594
w1434,-238,-14597,;t594;n1347
G<!HUNTER;w1434,-238,-14597,;n1347;a630
?HUNTER;w1434,-392,-14738,;c630,1;m1348
?!HUNTER;G3;w1434,-392,-14738,;c630,1;m1348
w1434,-238,-14597,;n1347;t630;qc630
w1434,-137,-14135,;c8551,1;m1349
w1434,-30,-13738,;c348,1;o2799,10,;n1350;m1351
#WL1;w1434,372,-14276,100
w1434,517,-14300,;t8551;t8552;a8553;qc8551;qc8552;n1340
w1434,517,-14300,;t8551;qc8551;n1340
w1434,517,-14300,;n1340;t8552;a8553;qc8552
qd8552;a8553;n1340;w1434,517,-14300,;t8553;n1352;w1434,520,-14302,
w1434,458,-14433,;t348;qc348;n1341
X8551
X348
X630
#LL1;qc608;w1434,487,-14445,;t608;n1186
?!MAGE;w1434,464,-14478,;f2;n959;Z1453,
?MAGE;#W+;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
w1453,614,-8934,;n607
w1453,660,-8815,;o4306,15,4449;n612
w1453,674,-8868,;B608;n609
?DRUID;w1453,1100,-8776,;R;n690
?PRIEST/PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?ROGUE;w1453,377,-8752,;R;n697
w1453,516,-8464,;n406;t1469;qo1469
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
?!MAGE;#W+;w1453,524,-8354,30;z1455;z1455
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?WARLOCK;w1455,-1118,-4615,15;w1455,-1112,-4599,;R;n800
w1455,-1152,-4821,;f74;n165]] },
    { "F", "50-51 Searing Gorge", 50, 51, "51-51 Blasted Lands", "", [[
#W+;o4306,15,4449
G<ROGUE/PALADIN/DRUID;w1427,-1189,-6524,;a7722;n1354
w1427,-1184,-6514,;a7723;a7724;a7727;n1355
O;w1427,-1163,-6494,;a7728;a7729;a7701<WARLOCK
G<!WARLOCK;w1427,-1163,-6494,;a7728;a7729;a7701
w1427,-1194,-6680,;a3441;n1356
w1427,-1194,-6680,;c3441,1;n1356
w1427,-1194,-6680,;t3441;a3442;n1356
#WL1;c7723,1;m1357;w1427,-1064,-6748,0;c7724,1;m1358;w1427,-938,-6776,0
#WL1;c7728,1;m1359;w1427,-1196,-6846,0;w1427,-1290,-6860,0;c7728,2;m1360;w1427,-1120,-6998,0;w1427,-1075,-6900,0
#LL1;w1427,-1301,-6622,0;w1427,-862,-6911,0;w1427,-960,-7060,0;w1427,-1301,-6622,70;w1427,-862,-6911,70;w1427,-960,-7060,70;w1427,-995,-7233,70;w1427,-960,-7060,70;w1427,-862,-6911,70;w1427,-1301,-6622,70;w1427,-1301,-6622,70;w1427,-862,-6911,70;w1427,-960,-7060,70;w1427,-995,-7233,;c3442,1;m1361;m1362;m1363;c3442,2;m1363;m1357
w1427,-1194,-6680,;t3442;a3443;n1356
#W+;w1427,-1384,-6797,;s1443
w1427,-1364,-6732,40;w1427,-1476,-6651,40;w1427,-1336,-6422,;c7727,1;m1364
w1427,-1403,-6711,40;w1427,-1393,-6808,40;w1427,-1435,-6784,40;w1427,-1433,-6782,35;qo7729,3443,7722,7701
#WL2;qo7701;c7701,1;w1427,-1233,-6632,;m1365
#WL2;qo7722;c7722,1;w1427,-1225,-6632,
#LL2;w1427,-1286,-6622,60;w1427,-1294,-6569,60;w1427,-1345,-6482,60;w1427,-1286,-6622,;c7729,1;m1366;c7729,2;m1367;c3443,1;m1366;m1367;o11818,1,4451;a4451;U11818
qo7701;c7701,1;w1427,-1233,-6632,;m1365
qo7722;c7722,1;w1427,-1225,-6632,
w1427,-1194,-6680,;t3443;a3452;n1356
w1427,-836,-6663,70;w1427,-928,-6463,60;w1427,-836,-6663,;c3452,1;m1368;m1369;m1370;m1371
qc3452;w1427,-1194,-6680,;t3452;a3453;t3453;a3454;n1356
qd3452;w1427,-1194,-6680,;a3453;t3453;a3454;n1356
qd3452;w1427,-1194,-6681,;t3454
qd3452;a3462;n1356;w1427,-1194,-6680,;t3462;a3463;n1372;w1427,-1197,-6680,
#WL3;c7728,1;m1359;w1427,-1196,-6846,0;w1427,-1290,-6860,0;c7728,2;m1360;w1427,-1120,-6998,0;w1427,-1075,-6900,0
#W+;c7723,1;w1427,-1064,-6748,0;m1357
c7724,1;w1427,-1038,-6725,70;w1427,-934,-6778,70;w1427,-957,-6942,70;w1427,-1012,-7092,70;w1427,-833,-7237,70;w1427,-938,-6776,;m1358
#LL3;c7723,1;w1427,-1452,-6689,70;w1427,-1251,-6719,70;w1427,-1055,-6781,70;w1427,-1046,-6897,70;w1427,-1117,-6701,70;w1427,-1251,-6719,70;w1427,-1064,-6748,;m1357
#W+;c7728,1;m1359;w1427,-1196,-6846,0;w1427,-1290,-6860,0;c7728,2;m1360;w1427,-1120,-6998,0;w1427,-1075,-6900,0;w1427,-1305,-7006,0;w1427,-1440,-6914,0
qd3452;U10515;c3463,4;w1427,-1066,-6910,;c3463,1;w1427,-1119,-7003,;c3463,2;w1427,-1305,-7006,;c3463,3;w1427,-1440,-6914,
#o;w1427,-1786,-7025,;a4451;t4451;U11818;i11818,1
w1427,-1786,-7025,;a4449
#s;#LL4;w1427,-1731,-7006,;c4449,1;o4306,15,;m1373
w1427,-1928,-7198,50;w1427,-1944,-7286,;o10000,1,3181;m1374
#QL4;w1427,-1786,-7025,;t4449
w1427,-1748,-7007,;a3367;n1375
#s;#LL5;#WL6;a3181;i10000,1;U10000
w1427,-1984,-6387,;c3367,1;n1375
w1427,-1984,-6387,;t3367;a3368
#LL6;#QL5;qo3181;w1432,-2496,-6029,;z1432
qo3181;w1432,-2495,-6033,;t3181;n1376
qd3181;w1432,-2495,-6033,;a3182;n1376
qo3182;w1432,-2926,-5422,;F1353
qc7701;w1427,-1165,-6495,;t7701;n1377
w1427,-1184,-6514,;t7723;t7724;t7727;n1355
qc7722;w1427,-1189,-6524,;t7722;n1354
#LL7;w1427,-1192,-6509,;t7729;t7728;n1378;qc7728
w1427,-1192,-6509,;t7729;n1378;qc7729
qd3452;w1427,-1197,-6680,;t3463;n1372
qd3452;w1427,-1190,-6680,;a3481;t3481
#WL7;qd3452;U10569
c7728,1;m1359;w1427,-1196,-6846,0;w1427,-1290,-6860,0;c7728,2;m1360;w1427,-1120,-6998,0;w1427,-1075,-6900,0;w1427,-1305,-7006,0;w1427,-1440,-6914,0
w1427,-1192,-6509,;t7728;n1378;qc7728
#W+;U10000;o10000,1,3181;a3181;m1374
qo3181;w1427,-1169,-6559,;F289;n1184
X7701;X7722;X3452
qo3181;w1432,-2495,-6033,;t3181;n1376
qd3181;w1432,-2495,-6033,;a3182;n1376
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
?MAGE;w1455,-961,-4716,;V;o17031,10,;n799
?DRUID;#W+;Z1450,;x{52,0,1
?DRUID;w1450,-2594,7867,;R;n653;x{52,0,1
h
w1453,786,-8942,;t7791;t7793;t7794;t7795;n1379]] },
    { "F", "51-51 Blasted Lands", 51, 51, "51-52 WPL", "", [[
w1453,660,-8815,;o10593,1,3501;o8244,1,2521;n612
?HUNTER;w1453,706,-8795,;V;n606
w1453,484,-8832,;F1089;n184
w1419,-3505,-10997,;a2783;n1380
w1435,-3009,-10632,;t2783;a2801;n388
w1435,-3009,-10632,;c2801,1;n388
w1435,-3009,-10632,;t2801;n388
?HUNTER/ROGUE;#l;#W+;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;w1419,-3335,-11192,0;m1381;m1382;m1383;m1384;m1385;m1386;m1387;m1388
?HUNTER/ROGUE;w1419,-2935,-10884,;o8393,3,2585;o8396,2,2585;o8392,1,2585;a2585;t2585;n1389
?HUNTER/ROGUE;w1419,-2935,-10884,;a2585;t2585;n1389
?DRUID/PALADIN/WARRIOR;#l;#W+;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;w1419,-3335,-11192,0;m1381;m1382;m1383;m1384;m1385;m1386;m1387;m1388
?DRUID/PALADIN/WARRIOR;w1419,-2935,-10884,;o8391,3,2581;o8392,2,2581;o8393,1,2581;a2581;t2581;n1389
?DRUID/PALADIN/WARRIOR;w1419,-2935,-10884,;a2581;t2581;n1389
#l;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;w1419,-3335,-11192,0;m1381;m1382;m1383;m1384;m1385;m1386;m1387;m1388
a2601;t2601;n1390;a2603;t2603;n1390;w1419,-2938,-10886,;a2585;t2585;n1389;a2583;t2583;n1389;a2581;t2581;n1389;w1419,-2935,-10884,
#o;#WL1;w1419,-2977,-11363,;a3501;t3501;o10593,1,3501;i10593,1;n1391
#o;#WL1;w1419,-2977,-11363,;a2521;t2521;o8244,1,2521;i8244,1;n1391
#LL1;w1419,-3437,-11110,;F176;n407;Z1428,
#W+;w1428,-2572,-8614,60;w1428,-2537,-8359,;z1428
w1428,-2680,-8273,60;w1428,-2743,-8372,;a3823;n415
w1428,-2474,-7980,70;w1428,-2695,-7765,70;w1428,-2632,-7898,;c3823,1;m1392;c3823,2;m1393;c3823,3;m1394
w1428,-2743,-8372,;t3823;n415
w1428,-2737,-8365,;P414;f6<!MAGE;n425
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594]] },
    { "F", "51-52 WPL", 51, 52, "52-52 Felwood", "", [[
#s;#W+;z1455
#WL1;a5090;m1395
w1455,-1313,-4693,;a4512;n411
qd3181;w1455,-1282,-4654,30;w1455,-1323,-4708,30;w1455,-1220,-4591,30;w1455,-1282,-4654,;t3182;a3201;n1396
w1455,-1282,-4654,30;w1455,-1323,-4708,30;w1455,-1220,-4591,30;w1455,-1282,-4654,;t3368;n1396;qo3368
w1455,-1327,-4632,;a3448;n311
?ROGUE;w1455,-1125,-4648,;R;n1397
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?WARLOCK;w1455,-1112,-4599,;R;a8419;n800
?SHAMAN;w1455,-1086,-4642,;n596;R
w1455,-958,-4595,;t3448;a3449;a3450;n1398
?PALADIN;w1455,-896,-4602,;R;n595;a8415
?PRIEST;w1455,-909,-4612,;R;a8254;n1399
w1455,-857,-4841,;B409;n410
w1455,-997,-4887,;n1164
#s;w1455,-1299,-4824,;t7807;t7808;t7809;t7811;Z1455,1;n1400
#s;w1455,-1055,-4736,;t7802;t7803;t7804;t7805;Z1455,1;n1401
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o10561,1,4244;n856;n857;n858
?WARRIOR;w1455,-1235,-5036,;R;n601
?HUNTER;w1455,-1274,-5010,;R;n1402
?HUNTER;w1455,-1274,-5010,;a8151;n1402
#LL1;w1455,-1274,-5068,;t3450;a3451;t3451;n1403
w1455,-978,-4675,70;w1455,-916,-4894,70;w1455,-1226,-4980,70;w1455,-1272,-4822,70;w1455,-1228,-4688,70;w1455,-1112,-4624,70;w1455,-971,-4680,70;w1455,-1036,-4777,70;w1455,-1118,-4868,70;w1455,-1155,-4755,70;w1455,-974,-4687,;a5090;m1395
#W+;qo3201;w1455,-1152,-4821,;F289;n165
qo3201;w1432,-2495,-6033,;t3201;n1376
?ROGUE;#WL2;DST;w1432,-2930,-5425,;f14;Z1432,1;n310
?ROGUE;#WL2;DST;w1455,-1152,-4821,;f14;Z1455,1;n165
?ROGUE;DST;w1424,-1352,-71,20;w1416,-1625,28,;s3486
?ROGUE;DST;w1416,-1625,28,;a8234;n367
?ROGUE;#LL2;#WL3;DST;qo8234;w1424,-1602,-289,90;w1425,-1864,-44,;z1425
w1432,-2930,-5425,;F1120;Z1432,1;n310
w1455,-1152,-4821,;F1120;Z1455,1;n165
w1425,-1950,325,;t2989;n314;qo2989
w1425,-2146,323,;n1300;t2877;qo2877
#LL3;w1425,-3139,-64,;c2641,1
#WL4;w1425,-2001,282,;F1404;n1121
#o;qo5066;w1422,-1420,958,;t5066;a5092;n356
#o;qd5066;w1422,-1420,958,;a5092;n356
#o;qo5091;w1422,-1420,958,;t5091;a5092;n356
#o;qd5091;w1422,-1420,958,;a5092;n356
qo5090;w1422,-1420,958,;t5090;a5092;n356
qd5090;w1422,-1420,958,;a5092;n356
?PALADIN;w1422,-1420,958,;t8415;a8414;n356
w1422,-1431,972,;a5401;t5401;n1405
#W+;U12846
?PALADIN;#WL5;c8414,1
#LL4;w1422,-1686,1049,70;w1422,-1734,1162,;c5092,1;m358;c5092,2;m357
?PALADIN;#o;qc8414;w1422,-1819,992,;t8414;a8416;n359
?PALADIN;#o;qd8414;w1422,-1819,992,;a8416;n359
w1422,-1420,958,;t5092;a5215;n356
?PALADIN;#o;qo8416;w1422,-1420,958,;t8416;n356
?PALADIN;DST;qd8416;w1422,-1420,958,;a8418;n356
w1422,-1431,944,;t5215;a5216;n1406
w1422,-1175,1729,;c5216,1;m1407
w1422,-1183,1737,;t5216;a5217
#W+;w1422,-1219,1802,12
w1422,-1235,1817,;a5021;n1408
#W+;w1422,-1219,1803,8;w1422,-1242,1781,6
#LL5;w1422,-1248,1783,;t5021;a5022
?HUNTER;x52,-16950,
?PALADIN;qo8414;w1422,-1183,1737,;c8414,1
#W+;k;n166
#W+;s3197
w1422,-1431,944,;t5217;n1406
?PALADIN;w1422,-1819,992,;t8414;a8416;n359
?PALADIN;w1422,-1420,958,;t8416;n356
?PALADIN;DST;qd8416;w1422,-1420,958,;a8418;n356
?!MAGE !DRUID;w1422,-1429,928,;F164;Z1422,1;n887]] },
    { "F", "52-52 Felwood", 52, 52, "52-53 Feralas", "", [[
?DRUID;#W+;Z1450,;Z1457,;Z1438,;Z1439,
?DRUID;w1450,-2594,7867,;R;n653;Z1457,;Z1438,;Z1439,
?DRUID;#W+;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,;Z1439,
?MAGE;#W+;z1455;Z1457,;Z1438,;Z1439,
?MAGE;w1455,-928,-4614,;R;n594;Z1457,;Z1438,;Z1439,
?!MAGE !DRUID;w1437,-580,-3726,;z1439;Z1457,;Z1438,;Z1439,
?!MAGE !DRUID;w1439,516,6406,;B1409;n1410;b442
?!MAGE !DRUID;w1439,562,6343,;F207;n201;Z1457,;Z1438,
?!MAGE;w1438,989,8707,;t3661;n1281;qo3661
?!MAGE;w1438,989,8707,;a978;n1281;x{52,0,1;qd3661
?!MAGE;w1438,1010,8720,10;w1438,993,8701,;t2944;n1282;qo2944
?!MAGE;w1438,1010,8720,10;w1438,993,8701,;a2943;n1282;qd2944
?!MAGE;#W+;w1438,969,8795,;z1457
?MAGE;#WL1;z1457
w1457,2518,9941,;n797;n795;n796
w1457,2518,9941,;n797;n795;n796
?HUNTER;w1457,2511,10178,;R;n584
?HUNTER;w1457,2492,10187,;a8151;n1411
?WARRIOR;w1457,2317,9992,;R;n582
?PRIEST;w1457,2537,9654,;R;n586
?ROGUE;w1457,2608,10113,8;w1457,2547,10084,;R;n583
w1457,2523,9583,10;w1457,2496,9634,;t162;t4267;a4493;n1280;qo4267
#o;w1457,2523,9583,10;w1457,2496,9634,;t162;a4493;n1280
w1457,2525,9663,;t2972;n793;qo2972
#o;w1457,2225,10128,;a3763;i11018,20;n1413
#o;w1457,2570,10173,;t3763;i11018,20;n1414
#o;w1457,2570,10173,;a3764;i11018,20;n1414
#o;w1457,2605,10180,;t3764;i11018,20;n1415
?PRIEST;w1457,2343,9857,-1;w1457,2342,9873,-1;o7972,1,8256;n1283;n1284
?WARLOCK;w1457,2343,9857,-1;w1457,2342,9873,-1;o14256,1,8419;n1283;n1284
#LL1;w1457,2627,9946,;z1438
?MAGE;w1438,989,8707,;t3661;n1281;qo3661
?MAGE;w1438,989,8707,;a978;n1281;x{52,0,1;qo978
?MAGE;w1438,1010,8720,10;w1438,993,8701,;t2944;a2943;n1282;qo2944
?MAGE;#o;w1438,1010,8720,10;w1438,993,8701,;a2943;n1282;qd2944
?MAGE/DRUID;w1438,842,8641,;F210;n198
?MAGE/DRUID;w1439,516,6406,;B1409;n1410;b442
w1438,842,8641,;F527;n198;Z1438,1
w1447,-3854,2699,;a5535;a5536;n1416
#W+;w1447,-4145,3009,0;w1447,-3998,2882,0;c5535,1;m365;c5535,2;m366
w1447,-4258,3211,60;w1447,-4324,3283,;c5536,1;m1417;c5536,2;m1418;c5536,3;m1419
w1447,-4145,3009,60;w1447,-3998,2882,60;w1447,-4145,3009,;c5535,1;m365;c5535,2;m366;o7972,1,8256<PRIEST;m365;m366
w1447,-4145,3009,60;w1447,-3998,2882,60;w1447,-4145,3009,;c5535,1;m365;c5535,2;m366
w1447,-3854,2699,;t5535;t5536;n1416
#W+;w1440,-1528,3444,0;w1448,-1471,3805,;z1448
w1448,-1471,3805,;a4101;n1420
w1448,-1287,3875,;a8460;n1421
w1448,-1146,3699,70;w1448,-1131,3537,70;w1448,-1042,3759,70;w1448,-1146,3699,70;w1448,-1131,3537,70;w1448,-1042,3759,70;w1448,-1146,3699,70;w1448,-1131,3537,70;w1448,-1042,3759,70;w1448,-1146,3699,70;w1448,-1131,3537,70;w1448,-1042,3759,70;w1448,-1146,3699,70;w1448,-1131,3537,;c8460,1;m1422;c8460,2;m1423;c8460,3;m1424
w1448,-1287,3875,;t8460;a8462;n1421
#WL2;w1448,-1042,3759,0;w1448,-1131,3537,0;m1422;m1423;m1424
a5155;w1448,-1303,3986,;n408
w1448,-1284,4005,;a5156;n1425
#LL2;a4421;w1448,-1311,4009,;n1426
c4421,1;m383;w1448,-497,4491,60;w1448,-505,4568,60;w1448,-212,4561,60;w1448,-497,4491,60;w1448,-505,4568,;c4421,2;m1427;w1448,-497,4491,60;w1448,-505,4568,60;w1448,-212,4561,60;w1448,-497,4491,60;w1448,-505,4568,;c4421,3;m1428;w1448,-497,4491,60;w1448,-505,4568,60;w1448,-212,4561,60;w1448,-497,4491,60;w1448,-505,4568,;c4421,4;m1429;w1448,-212,4561,
?WARLOCK;qo8419;w1448,-846,3876,45;w1448,-854,3755,70;w1448,-627,3892,;o14256,1,8419;m382;m383
#W+;U11912;o11914,6,;o11948,6,
w1448,-703,4570,;c4512,1;U11912;U11914;m1430
?WARLOCK;qc8419;w1448,-746,5409,;t8419;a8421;n381
?WARLOCK;qd8419;w1448,-746,5409,;a8421;n381
?WARLOCK;#WL3;qo8421;w1448,-686,4869,0;w1448,-657,5034,0;c8421,2;m384
#W+;w1448,-686,4869,0;w1448,-657,5034,0;U11948;c4512,2;m384
w1448,-575,4866,50;w1448,-457,4780,60;w1448,-371,4840,60;w1448,-457,4780,60;w1448,-575,4866,60;w1448,-457,4780,;c5155,1;m1431;c5155,2;m1432;c5155,3;m1433;c5155,4;m1434
#LL3;w1448,-686,4869,70;w1448,-657,5034,0;U11948;c4512,2;m384
?WARLOCK;qo8421;w1448,-686,4869,70;w1448,-657,5034,0;c8421,2;m384
w1448,-1303,3986,;t5155;a5157;n408
w1448,-1311,4009,;t4421;a4906;n1426
w1448,-1284,4005,;a5156;n1425
w1448,-575,4866,50;w1448,-381,4842,;U12922;c5157,1
c5156,1;m1435;w1448,-747,5485,50;w1448,-711,5586,50;w1448,-822,5691,60;w1448,-971,5599,60;w1448,-722,5559,;c5156,2;m1436;w1448,-747,5485,50;w1448,-711,5586,50;w1448,-822,5691,60;w1448,-971,5599,60;w1448,-722,5559,;c5156,3;w1448,-747,5485,
qd4421;w1448,-749,6398,90;w1448,-600,6278,;c4906,4;o11668,1,939;a939;U11668;m1437
qd4421;w1448,-600,6278,70;w1448,-856,6579,70;w1448,-600,6278,70;w1448,-600,6278,;c4906,1;m1438;c4906,2;m1439;c4906,3;m1440;c939,1;m1438;m1439;m1440
?WARLOCK;qo8421;w1448,-1176,5999,70;w1448,-1406,6259,70;w1448,-1199,6443,70;w1448,-1026,6190,70;w1448,-1176,5999,70;w1448,-1406,6259,70;w1448,-1199,6443,70;w1448,-1026,6190,;c8421,1;m385;m386;m387
w1448,-1653,6451,;c4101,1;m1441;m1442
w1448,-1951,6204,;P1443;n1444
w1448,-2082,6822,;t8462;n1445
#W+;w1448,-2112,6845,20;w1448,-2112,6845,0;w1452,-2288,6896,;z1452
qo3908;w1452,-2537,6396,;t3908;n1446
w1452,-2537,6396,;a3909;n1446
qo978;w1452,-2645,6436,70;w1452,-2972,6441,70;w1452,-3192,6758,70;w1452,-3412,6517,70;w1452,-3576,6564,70;w1452,-3718,6399,70;w1452,-3902,6735,70;w1452,-4619,6938,;c978,1
k;n166
?HUNTER;#W+;w1452,-4604,6739,;n1447
w1452,-4742,6801,;P1448;F1443;n1449
?HUNTER;w1448,-1934,6477,;r17267;m1450
#W+;k;n166
?HUNTER;w1448,-1303,5998,70;w1448,-1214,5805,70;w1448,-614,5721,70;w1448,-565,5534,70;w1448,-576,5210,;r2977;m1451;m1452
?WARLOCK;qc8421;w1448,-746,5409,;t8421;n381
?WARLOCK;DST;w1448,-746,5409,;a8422;n381
#W+;w1448,-707,4573,;k;n166
w1448,-1471,3805,;t4101;n1420
qd4101;w1448,-1471,3805,;o11511,1,;n1420
w1448,-1303,3986,;t5157;a5158;n408
w1448,-1311,4009,;t4906;t939;a4441;n1426
w1448,-1284,4005,;t5156;n1425
h
D!Mara;w1439,562,6343,;f41;n201
#WL4;DMara;qc978
DMara;qc978;w1439,562,6343,;F207;n201
#LL4;DMara;qc978;w1438,989,8707,;t978;n1281
DMara;qd978;w1438,842,8641,;F331;n198;Z1438,1
DMara;w1439,562,6343,;F331;n201
#o;DMara;X978
DMara;w1443,1327,175,15;w1443,1364,132,;a7065;n330
DMara;w1443,1254,256,;B331;n332
DMara;w1443,1154,186,;a7041;n330
DMara;w1443,1437,-736,;a7028;n333
DMara;w1443,1326,136,;f41;n354]] },
    { "F", "52-53 Feralas", 52, 53, "53-53 Azshara", "", [[
?HUNTER;#WL1;w1444,3255,-4366,;n1245
w1444,3313,-4345,;n1244;a7733;l53;qd2821
#LL1;w1444,3233,-4475,;t2943;a2879;n1252;qo2943
#o;w1444,3233,-4475,;a2879;n1252;qd2943
#W+;w1444,2327,-4379,60
w1444,2327,-4379,;a7003;a7721;n1453
#o;#W+;c7721,1;m1454;m1455
#l;w1444,2342,-4720,70;w1444,2245,-4822,70;w1444,2245,-5286,70;w1444,2245,-4822,70;w1444,2342,-4720,70;w1444,2342,-4526,70;w1444,2731,-4025,70;w1444,3009,-3970,70;w1444,2620,-4127,70;w1444,2245,-4822,70;w1444,2245,-4822,0;U18904;c7003,1;m1456;m1457;m1458
#l;w1444,2342,-4720,70;w1444,2245,-4822,70;w1444,2245,-5286,70;w1444,2245,-4822,70;w1444,2342,-4720,70;w1444,2342,-4526,70;w1444,2731,-4025,70;w1444,3009,-3970,70;w1444,2620,-4127,70;w1444,2245,-4822,70;w1444,2245,-4822,0;c7721,1;m1454;m1455
w1444,2327,-4379,;n1453;t7003;t7721
qo7733;l53;w1444,1630,-3888,;c7733,1;o18969,1,7735;a7735;U18969;m1459;m1460;m1461
?!WARRIOR !ROGUE !PALADIN !DRUID;qo4142;w1444,2306,-3551,;t4142;n1462
qo3909;w1444,2306,-3551,;o11141,1,3909;n1462
w1444,2496,-3386,;a2844;n1463
#W+;qo3909;w1444,2340,-2856,;U11141;n1464
qo3909;w1444,2342,-2839,-1;w1444,2348,-2840,-1;o11242,1,3909;U11141
qo2879;o9257,1,2879;w1444,2624,-2953,;o9258,1,2879;w1444,2765,-3098,;o9255,1,2879;w1444,2818,-2931,;o9256,1,2879;w1444,2667,-2804,
w1444,2785,-2844,;t2844;a2845;a1;n1465
w1444,2783,-2844,;c2845,1;n1465
#WL2;U9189;c2845,2;n1465
qo2879;o9257,1,2879;w1444,2624,-2953,;o9258,1,2879;w1444,2765,-3098,;o9255,1,2879;w1444,2818,-2931,;o9256,1,2879;w1444,2667,-2804,
qo2879;w1444,2740,-2975,;U9263;c2879,1
#LL2;w1444,2744,-2977,;t2879;a2942;qo2879
#o;w1444,2744,-2977,;a2942;qd2879
w1444,2496,-3386,;U9189;c2845,2;n1465
w1444,2496,-3386,;t2845;n1463
qo3909;w1444,2306,-3551,;a4041;t4041;c3909,1;n1462
#WL3;DMara;w1444,2744,-2977,0;m1466;m1467;m1468;m1469
DMara;w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,2120,-2155,70;w1443,2274,-2094,50;w1443,1964,-2146,;a7067;n334
#LL3;DMara;w1443,2890,-1420,0;w1414,2924,-1422,;z1414
#WL4;DMara;c7028,1;qo7028
DMara;o17757,1,7067;m335;qo7067
?skip;#W+;DMara;c7070,1;m336;m337;qo7070
DMara;w1414,2910,-1254,20;w1414,2943,-1276,30;w1414,2910,-1254,;o17762,1,7067;U17757;m338;m339;qo7067
?skip;DMara;w1414,3035,-1159,60;w1414,6483,-1174,60;w1414,3035,-1159,;c7070,1;m336;m337;qo7070
DMara;w1414,2900,-1361,;o17761,1,7067;U17757;m340;m341;qo7067
DMara;w1414,2799,-1459,;a7044;n342
DMara;w1414,2741,-1516,;c7041,2;U17693;qo7041
DMara;w1414,2715,-1508,70;w1414,2667,-1351,60;w1414,2623,-1358,20;w1414,2667,-1351,;o17763,1,7067;U17757;m343;m344;qo7067
#LL4;DMara;w1414,2617,-1480,;s2100
#WL5;DMara;c7028,1;qo7028
#W+;DMara;c7041,1;U17696;qo7041
DMara;o17765,1,7067;U17757;m345;m346;qo7067
DMara;c7041,1;U17696;qo7041
DMara;c7044,2;c7044,1;qo7044
DMara;o17764,1,7067;U17757;m347;m348;qo7067
DMara;c7067,1;U17761;U17762;U17763;U17764;U17765;i17761,1;i17762,1;i17763,1;i17764,1;i17765,1;qo7067
DMara;t7044;qc7044;m349;n350
DMara;a7046;qd7044;n350
DMara;qd7044
DMara;c7046,1;qd7044
DMara;t7046;qd7044;n350
DMara;c7065,1;m351;qo7065
#LL5;DMara;a7066;n352
DMara;c7028,1;qo7028
?DRUID;#W+;DMara;Z1450,
?DRUID;DMara;w1450,-2594,7867,;R;n653
?DRUID;DMara;qo7066;w1450,-2216,7848,;t7066;n355
DMara;k
DMara;w1443,1437,-736,;t7028;n333;qc7028
DMara;w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,2120,-2155,70;w1443,2274,-2094,50;w1443,1964,-2146,;t7067;n334;qc7067
DMara;h
DMara;w1443,1327,178,0;w1443,1364,132,;t7065;n330;qc7065
DMara;w1443,1154,186,;t7041;n353;qc7041
DMara;w1443,1326,136,;f41;n354
#W+;D!Mara;w1444,2787,-3488,;k;n166
?!MAGE;#WL6;V<!WARRIOR !ROGUE;n1247;V<WARRIOR/ROGUE;n1247;w1444,3284,-4364,-1;V<HUNTER;n1248<HUNTER;w1444,3312,-4379,-1<HUNTER
w1444,3233,-4475,;n1252;t2942;qo2942
qo7733;w1444,3313,-4345,;t7733;t7735;i18969,1;U18969;n1244
qc7733;w1444,3313,-4345,;t7733;n1244
#o;w1444,3313,-4345,;t7735;i18969,1;U18969;n1244
#LL6;w1444,3340,-4371,;f80;n1029]] },
    { "F", "53-53 Azshara", 53, 53, "53-54 UnGoro Crater", "", [[
w1413,-3724,-916,-1;w1413,-3729,-914,-1;n941;n942
w1413,-3724,-916,-1;w1413,-3729,-914,-1;n941;n942
?!Skyborne;#o;qd2662;w1413,-3724,-916,-1;w1413,-3729,-914,-1;o8529,20,;n941;n942
w1413,-3665,-1050,;B1470;n1471
w1413,-3770,-898,;F527;n495
?MAGE;#W+;DST;w1447,-4703,3648,;t3503;n368
?MAGE;DST;w1447,-4760,3982,;a8251;n369
?MAGE;#WL1;DST;w1447,-4619,3777,;t3421;n370
?HUNTER;qo8151;w1447,-5427,3901,;t8151;n360
?HUNTER/PRIEST;w1447,-5427,3901,;a8153<HUNTER;a8255<PRIEST;n360
?HUNTER/PRIEST;#WL2;c8153,1<HUNTER;c8255,1<PRIEST;m361
?ROGUE;DST;w1447,-5732,4317,70;w1447,-5525,4460,70;w1447,-5572,4611,;c8234,1;m371
#LL1;w1447,-5988,4604,;a3601;n1472
?MAGE;#W+;DST;c8251,1;m372;m373
w1447,-6115,4328,30;w1447,-6145,4383,30;w1447,-6203,4289,50;w1447,-6277,4262,40;w1447,-6267,4387,30;w1447,-6145,4383,;c3601,1;c3601,2;c3601,3;c3601,4
?MAGE;DST;w1447,-6115,4328,30;w1447,-6145,4383,30;w1447,-6203,4289,50;w1447,-6277,4262,40;w1447,-6267,4387,30;w1447,-6145,4383,;c8251,1;m372;m373
w1447,-5988,4604,;t3601;a5534;n1472
?MAGE/ROGUE;#W+;DST;w1447,-4703,3648,;t3503;n368
?MAGE/ROGUE;DST;w1447,-4760,3982,;t8251<MAGE;a8252<MAGE;t8234<ROGUE;a8235<ROGUE;n369
?ROGUE;#W+;DST;qd8234
?MAGE/ROGUE;#WL3;DST;w1447,-4619,3777,;t3421;n370
?MAGE;#WL3;DST;c8252,1;m374
#WL3;c5534,1;m1473;m374
#LL3;c3449,2;w1447,-5284,3640,;c3449,1;w1447,-5151,3544,;c3449,3;w1447,-5271,3468,;c3449,4;w1447,-5424,3173,
?MAGE;#W+;DST;c8252,1;m374
w1447,-5458,3800,70;w1447,-5660,3935,70;w1447,-5681,3144,70;w1447,-5610,3556,;c5534,1;m1473;m374
?MAGE;DST;w1447,-5458,3800,70;w1447,-5660,3935,70;w1447,-5681,3144,70;w1447,-5610,3556,;c8252,1;m374
#LL2;w1447,-5988,4604,;t5534;n1472
?ROGUE;DST;w1447,-6654,4476,70;w1447,-6766,4348,70;w1447,-7040,4341,70;w1447,-7161,4496,70;w1447,-7374,4510,70;w1447,-7668,4679,70;w1447,-7060,4916,70;w1447,-6776,4408,;c8235,1;m375
?MAGE/ROGUE;#W+;DST;w1447,-4703,3648,;t3503;n368
?MAGE/ROGUE;DST;w1447,-4760,3982,;t8252<MAGE;t8235<ROGUE;n369
?MAGE/ROGUE;DST;w1447,-4760,3982,;a8253<MAGE;a8236<ROGUE;n369
?MAGE/ROGUE;#WL4;DST;w1447,-4619,3777,;t3421;n370
?HUNTER/PRIEST;w1447,-5863,4300,80;w1447,-5660,4699,80;w1447,-6178,4625,80;w1447,-6877,4341,80;w1447,-7121,4605,80;w1447,-6178,4625,;c8153,1<HUNTER;c8255,1<PRIEST;m361
w1447,-6145,4383,;x53,.5,;m372;m373
?HUNTER/PRIEST;DST;w1447,-5427,3901,;t8153<HUNTER;a8231<HUNTER;t8255<PRIEST;a8256<PRIEST;n360
?HUNTER/PRIEST;w1447,-5427,3901,;t8153<HUNTER;t8255<PRIEST;a8256<PRIEST;n360
?HUNTER;DST;w1447,-7774,4467,70;w1447,-7689,5037,;w1447,-6025,3915,0;w1447,-6279,4138,0;w1447,-6908,4097,0;w1447,-7861,4206,0;w1447,-7774,4467,0;c8231,1;m362;m363;m364
?PRIEST;w1447,-4145,3009,60;w1447,-3998,2882,60;w1447,-4145,3009,;c8256,1;m365;m366
?PRIEST;w1447,-5427,3901,;t8256;n360
?HUNTER/PRIEST;DST;w1447,-5427,3901,;t8231<HUNTER;a8232<HUNTER;a8257<PRIEST;n360
#WL4;w1447,-6462,2574,0;w1447,-6746,2520,0;w1447,-7031,2384,0;w1447,-6462,2574,60;w1447,-6746,2520,60;w1447,-7031,2384,40;w1447,-7222,2254,60
?!Skyborne;#o;#WL4;U8529;i8529,1
#W+;U10444
#LL4;w1447,-7222,2254,;t3449;a3461;n1474
?MAGE;#W+;z1455;x{54,0,1
?MAGE;w1455,-928,-4614,;R;n594;x{54,0,1
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
h
O;w1413,-4048,-1345,;t5158;a5159;n1475
?PALADIN/ROGUE/MAGE/PRIEST/HUNTER;DST;w1413,-4048,-1345,;t5158;n1475
G;w1413,-4048,-1345,;t5158;n1475
D!ST;w1413,-4048,-1345,;a5159;n1475
w1413,-3705,-1004,;a4502;n1476
w1413,-3710,-992,;c3444,1;qo3444
w1413,-3724,-916,-1;w1413,-3729,-914,-1;n941;n942
w1413,-3724,-916,-1;w1413,-3729,-914,-1;n941;n942
w1413,-3770,-898,;F925;n495]] },
    { "F", "53-54 UnGoro Crater", 53, 54, "54-55 Felwood/Winterspring", "", [[
w1446,-3742,-7111,;t2641;a2661;n1298;qo2641
#o;w1446,-3742,-7111,;a2661;n1298;qd2641
w1446,-3730,-7115,;t4493;a4496;n1299
w1446,-3794,-7193,;t2661;a2662;t2662;n1287;qo2661
#o;w1446,-3794,-7193,;a2662;t2662;n1287;qd2661
w1446,-3856,-7987,;t3444;n405;qo3444
w1446,-3738,-7225,;F1331;n926
a3881;n1329;w1449,-1093,-6143,;a3883;w1449,-1091,-6145,;n1477
w1449,-1018,-6033,;a4284;t4284;i11186,7;i11185,7;i11184,7;i11188,7;n1330
qd4284;w1449,-1018,-6033,;a4285;a4287;a4288;n1330
w1449,-1076,-6152,;n1338;a3882
w1449,-1077,-6175,;a4501
w1449,-1080,-6176,;a4492;n1478
w1449,-1103,-6252,;a4503;n1337
#LL1
w1449,-1779,-7548,90;w1449,-884,-7289,90;w1449,-1150,-6571,;o11186,7,4284;o11185,7,4284;o11184,7,4284;o11188,7,4284
w1449,-1018,-6033,;a4284;t4284;i11186,7;i11185,7;i11184,7;i11188,7;n1330
qd4284;w1449,-1018,-6033,;a4285;a4287;a4288;n1330
#WL2;c3882,1;c4503,1;m1479;m1480
#WL2;c4503,2;m1481;m1482
#LL2;w1449,-1557,-6275,;c4285,1
w1449,-1822,-6375,70;w1449,-1889,-6373,;c4289,1;m1483;c4289,2;m1484;c4289,3;m1485
?skip;#QL3;w1449,-1975,-6615,;c4141,1
#WL4;c4503,2;m1481;m1482
#WL4;c3882,1;c4503,1;m1479;m1480
#o;#WL4;qo4513;U11953;U11955;c4513,1;m1486;m1487
w1449,-2003,-6868,;c3881,1
w1449,-2324,-7200,;c4287,1
U11568;o11569,1,4292;o11570,1,4292
w1449,-2424,-7197,;U11568;U11569;U11570;c4292,1;m1488
#LL4;w1449,-2117,-7840,;t4289;a4301;t4292;n376
#WL5;c3882,1;c4503,1;m1479;m1480
w1449,-1550,-8201,40;w1449,-1106,-8197,40;w1449,-1550,-8201,40;w1449,-1098,-7600,70;w1449,-1446,-7518,70;w1449,-1402,-7688,70;w1449,-1106,-8197,;c4501,1;c4503,2;m1482
#LL5;w1449,-1314,-7982,70;qo4496,3883
?DRUID;#WL6;DST;qo9052;c9052,1;m377;m378
#W+;c4496,1;m1489;m377;m1490;m1491;m378
w1449,-1267,-8071,;c3883,1
#LL6;w1449,-1124,-7831,70;w1449,-1132,-8029,70;w1449,-1502,-8029,70;w1449,-1479,-7851,70;w1449,-1272,-8071,;c4496,1;m1489;m377;m1490;m1491;m378
?DRUID;DST;qo9052;w1449,-1124,-7831,70;w1449,-1132,-8029,70;w1449,-1502,-8029,70;w1449,-1479,-7851,70;w1449,-1272,-8071,;c9052,1;m377;m378
#WL7;c3882,1;c4503,1;m1492;m1480
#WL7;c4501,2;c4503,2;m1493
#o;#WL7;qo4513;U11953;U11955;c4513,1;m1486;m1487
w1449,-890,-7596,;c3881,2
w1449,-611,-7211,;n1494;a974
#LL7;w1449,-348,-7427,;c4288,1
#WL8;c3882,1;c4503,1;m1492;m1480
#o;#WL8;qo4513;U11953;U11955;c4513,1;m1486;m1487
#LL8;w1449,-229,-7447,40;w1449,-295,-7200,70;w1449,-288,-6978,0;w1449,-754,-6692,70;w1449,-932,-7008,70;w1449,-828,-7856,70;w1449,-377,-7486,;c4501,2;c4503,2;m1493
#W+;c3882,1;c4503,1;m1492;m1480
#o;qo4513;w1449,-466,-7072,70;w1449,-747,-6672,70;w1449,-1050,-7313,70;w1449,-836,-7777,70;w1449,-517,-7466,;U11953;U11955;c4513,1;m1486;m1487
w1449,-466,-7072,70;w1449,-747,-6672,70;w1449,-1050,-7313,70;w1449,-836,-7777,70;w1449,-517,-7466,;c3882,1;w1449,-615,-7883,0;c4503,1;m1492;m1480
#W+;w1449,-1209,-7128,10;w1449,-1232,-7158,10;w1449,-1250,-7202,10;w1449,-1267,-7183,15;w1449,-1243,-7127,10;w1449,-1273,-7100,10
w1449,-1303,-7094,;U12472;c974,1
w1449,-611,-7211,;t974;a980;n1494
#LL9;w1449,-1146,-7082,70;w1449,-1169,-5967,57;w1449,-1561,-7338,70;w1449,-1457,-6993,70;w1449,-1309,-7284,;c4502,1;m1495;m1496;qo4502
w1449,-1387,-7197,;t4492;a4491;a1;n1497
w1449,-1080,-6176,;U11804;c4491,1;n1497
w1449,-1080,-6176,;t4491;t4501;n1478
w1449,-1076,-6150,;t3882;n1338
t3883;n1477;w1449,-1091,-6145,;t3881;w1449,-1093,-6143,;n1329
w1449,-1093,-6143,;o11116,1,3884;a3884;t3884;U11116;i11116,1;n1329
w1449,-1018,-6033,;t4285;t4287;t4288;a4321;t4321;n1330
w1449,-1103,-6252,;t4503;n1337
w1449,-1183,-6298,;a4243;n1498
#WL11;w1449,-1822,-6375,;s542
w1449,-1970,-6380,;t4243;i10561,{1;n1503
#LL11;w1449,-1970,-6380,;t4243;i10561,1;n1503
w1449,-2001,-6267,;c4301,1;m1504
w1449,-1970,-6380,;a4244;t4244;a4245;i10561,1;n1503
qd4244;w1449,-1970,-6380,;a4245;n1503
qo4245;w1449,-1183,-6298,;c4245,1;n1503
qc4245;t4245;n1498
?DRUID;#WL12;DST;qo9052;c9052,2
qd3764;w1449,-1779,-7548,90;w1449,-884,-7289,90;w1449,-1150,-6571,;o11018,5,4496
#LL12;qa3764;w1449,-1779,-7548,90;w1449,-884,-7289,90;w1449,-1150,-6571,;o11018,25,4496
?DRUID;DST;qo9052;w1449,-1779,-7548,90;w1449,-884,-7289,90;w1449,-1150,-6571,;c9052,2
w1449,-2117,-7840,;t4301;n376
#LL13
?DRUID;DST;w1449,-2117,-7840,;t9052;a9051;n376
?DRUID;DST;c9051,1;U22432;m379;m380
?DRUID;DST;w1449,-2117,-7840,;t9051;a9053;n376
#WL10;s976
#W+;k;n166
#LL10;w1446,-3730,-7115,;t4496;n1299
w1446,-3827,-7205,;n1242
h
w1413,-3705,-1004,;t4502;n1476
qd5158;w1413,-4048,-1345,;a5159;n1475
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?DRUID;#W+;w1450,-2400,7795,;F207;n654
?MAGE;#WL14;z1457
?!MAGE !DRUID;w1413,-3770,-898,;F207;n495
w1438,969,8795,;z1457
#WL15;a1047;m1505
#WL16;w1457,2261,10076,;t7792;t7798;t7799;t7800;n1506
w1457,2522,9641,;U11682;c4441,1
?PRIEST;w1457,2537,9654,;R;n586
?WARRIOR;w1457,2317,9992,;R;n582
#LL15;w1457,2225,10128,;a3763;n1413
w1457,2551,9939,60;w1457,2540,10124,60;w1457,2382,10103,60;w1457,2339,10176,50;w1457,2246,10127,50;w1457,2295,10073,50;w1457,2278,9846,50;w1457,2219,9821,50;w1457,2263,9729,50;w1457,2301,9760,50;w1457,2418,9668,50;w1457,2519,9712,50;w1457,2530,9907,50;w1457,2286,9952,;a1047;m1505
w1457,2570,10173,;t3763;a3764;t1047;a6761;n1414
w1457,2605,10180,;t3764;n1415
w1457,2570,10173,;a3781;n1414
#LL14;w1457,2564,10179,;t3781;t6761;a6762;n581
?DRUID;w1457,2564,10179,;R;n581
?ROGUE;w1457,2608,10113,8;w1457,2547,10084,;R;n583
?HUNTER;w1457,2511,10178,;R;n584
#LL16;w1457,2627,9946,;z1438;Z1457,1
qc978;w1438,989,8707,;t978;n1281
w1438,989,8707,;a978;n1281;qd3661
qd978;w1438,989,8707,;a979;n1281
w1438,1010,8720,10;w1438,993,8701,;a5250;n1282
w1438,841,8641,;F1443;n198]] },
    { "F", "54-55 Felwood/Winterspring", 54, 55, "55-56 Winterspring", "", [[
#WL1;o11515,6,5882;i11511,1
w1448,-1311,4009,;t4441;n1426
w1448,-1303,3986,;t5159;a5165;n408
#LL1;w1448,-1311,4009,;a4442;t4442;n1426
w1448,-1131,3537,0;w1448,-1471,3805,;o11515,6,5882;a5882;t5882;n1420;Z1448,1;m1422;m1423;m1424
#W+;w1448,-1567,6733,0;w1448,-1266,6600,0;w1448,-2000,6267,0;w1448,-666,5433,0;w1448,-666,4967,0;w1448,-1133,4233,0;w1448,-1000,3867,0;w1448,-1400,3767,0;w1448,-1400,3767,25;w1448,-1000,3867,25;w1448,-1133,4233,25;w1448,-666,4967,25;w1448,-666,5433,25;w1448,-1266,6600,25;w1448,-1567,6733,25;w1448,-2000,6267,25;i11516,2
#WL2;w1448,-392,4896,;s1770
#W+;c5165,1;w1448,-444,4975,;c5165,4;w1448,-456,5018,;c5165,3;w1448,-470,5092,;c5165,2;w1448,-525,5114,
o13140,1,5202;a5202;U13140;m1508;m1509;m1510;m1511
#LL2;w1448,-440,5007,;t5202;a5203;a1;n1512
#W+;c5165,1;w1448,-444,4975,;c5165,4;w1448,-456,5018,;c5165,3;w1448,-470,5092,;c5165,2;w1448,-525,5114,
w1448,-396,4871,;c5203,1;n1513;m1514
c5165,1;w1448,-444,4975,;c5165,4;w1448,-456,5018,;c5165,3;w1448,-470,5092,;c5165,2;w1448,-525,5114,
#W+;w1448,-1207,5994,150
w1448,-1213,5967,;a4261;n1517;U11445;i11445,1
qo4261;c4261,1;n1517
w1448,-2083,6822,;a8461;n1445
w1448,-1958,6745,70;w1448,-1965,6853,70;w1448,-1885,6847,70;w1448,-1796,6906,70;w1448,-1958,6745,;c8461,1;m1518;c8461,2;m1519;c8461,3;m1520
w1448,-2083,6822,;t8461;a8465;n1445
#o;t8467;i21377,}5;n1445
#W+;w1448,-2123,7000,20
w1448,-2123,7000,20;w1448,-2116,7081,;U20741;a8470;t8470;i20741,1;n1521
w1448,-2136,7026,;a6031;t6031;i14047,30;n1522
#W+;w1452,-2286,6900,20
w1452,-2286,6900,;t8465;n1507
qc3909;w1452,-2537,6396,;t3909;n1446
qd3909;w1452,-2537,6396,;a3912;n1446
w1452,-2537,6396,;t980;t3908;a5082;n1446;qo980;qo3908
#o;w1452,-2537,6396,;t980;n1446;qo980
#o;w1452,-2537,6396,;t3908;n1446;qo3908
#o;w1452,-2537,6396,;a5082;n1446
#s;#LL3;w1452,-2617,6754,0;w1452,-2489,6839,70;w1452,-2702,6791,70;w1452,-3114,6460,70;w1452,-3270,6507,;c5082,1;m1523;c5082,2;m1524;c5082,3;m1525
U12771;o12771,1,5083;a5083
#QL3;w1452,-2537,6396,;t5082;t5083;a5084;n1446
#W+;z1448
w1448,-1820,6909,;t5084;a5085
#W+;z1448
w1452,-2537,6396,;t5085;a5086;n1446
w1452,-2645,6436,70;w1452,-2972,6441,70;w1452,-3192,6758,70;w1452,-3412,6517,70;w1452,-3576,6564,70;w1452,-3718,6399,70;w1452,-3902,6735,70;w1452,-4619,6938,;c978,1;qo978
?HUNTER;#W+;k;n166
?HUNTER;#W+;w1452,-4742,6801,;F207;n1449
?HUNTER;qd3661;w1438,989,8707,;t978;a979;n1281
h
w1413,-3770,-898,;F925;n495
#W+;w1446,-3944,-7192,
w1446,-3940,-6948,;t3912;a3913;n1526
qd3912;w1446,-3932,-7212,;t3913;a3914
w1446,-3738,-7225,;F1331;n926;Z1446,1
w1449,-1119,-6166,;t3914;a3941;n1328
w1449,-1018,-6033,;t3941;a3942;n1330
w1449,-1140,-6110,;F527;n1332;Z1449,1
w1413,-3770,-898,;F925;n495;Z1413,1
qc4261;w1440,-3218,2954,;n783;t4261
#W+;w1440,-1528,3444,0;w1448,-1471,3805,;z1448
w1448,-1303,3986,;t5165;a5242;n408
w1448,-1311,3990,;t5203;a5204;n1515
qd3941;w1448,-1311,4009,;t3942;a4084;n1426
#W+;qo4084;c4084,1;m1527;m1452;m1528;m1529
#WL4;w1448,-392,4896,;s1770
qd5203;w1448,-572,5201,;c5204,1;m1530
qd5203;w1448,-572,5201,;t5204;a5385;n1516
#LL4;qd5165;w1448,-590,5340,;c5242,1;m1531;c5242,2;m1532;c5242,3;m1533
?skip;#W+;w1448,-586,5331,;S1770,1
#W+;DST;qo4084;c4084,1;m1527;m1452;m1528;m1529
DST;w1448,-1141,6014,70;w1448,-1049,6217,70;w1448,-1251,6420,70;w1448,-1337,6156,;c4084,2;m385;m386
DST;qo4084;c4084,1;w1448,-1555,6236,70;w1448,-1596,6344,70;w1448,-1262,6650,70;w1448,-1946,6516,70;w1448,-1435,6056,70;w1448,-1049,6382,70;w1448,-647,5953,70;w1448,-1555,6236,
DST;qc5242;w1448,-1303,3986,;t5242;n408
DST;qo5385;w1448,-1311,3990,;t5385;n1515
DST;qd3912;w1448,-1311,4009,;t4084;n1426
#s;#WL5;D!ST;qo4084;c4084,1;m1527;m1452;m1528;m1529
?ROGUE/WARRIOR;qc5242;w1448,-1303,3986,;t5242;n408
?ROGUE/WARRIOR;qo5385;w1448,-1311,3990,;t5385;n1515
w1448,-1268,6275,70;w1448,-1210,6114,70;w1448,-1118,6213,70;w1448,-1210,6114,;c5086,1;m1534
#LL5;w1448,-1141,6014,70;w1448,-1049,6217,70;w1448,-1251,6420,70;w1448,-1337,6156,;c4084,2;m385;m386
qo4084;c4084,1;w1448,-1555,6236,70;w1448,-1596,6344,70;w1448,-1262,6650,70;w1448,-1946,6516,70;w1448,-1435,6056,70;w1448,-1049,6382,70;w1448,-647,5953,70;w1448,-1555,6236,
#W+;w1448,-2112,6845,20;w1448,-2112,6845,0;w1452,-2288,6896,;z1452
w1452,-2537,6396,;t5086;a5087;n1446
#s;#WL6;c5087,1;m1535
t5250;a5244;n1536;w1452,-4007,7095,;t5244;a5245;a4861;n1537;w1452,-4019,7093,;qo5250
#o;a5244;n1536;w1452,-4007,7095,;t5244;a5245;a4861;n1537;w1452,-4019,7093,
#LL6;c5245,2;w1452,-3929,6559,;c5245,4;w1452,-4038,6569,;c5245,3;w1452,-4101,6478,;c5245,1;w1452,-4231,6499,]] },
    { "F", "55-56 Winterspring", 55, 56, "56-57 Burning Steppes", "", [[
w1452,-4673,6695,;B1538;n1539;b2255
w1452,-4672,6689,;a6028;a6030;n1540
?HUNTER;O;w1452,-4713,6721,;a969;n1541
G;w1452,-4713,6721,;a969;n1541
w1452,-4680,6783,;n1542
#W+;c5087,1;m1535
#W+;s2248
w1452,-4505,5704,;t4861;a4863
w1452,-4679,5661,;t4863;a4864
w1452,-4676,5659,;c4864,1
?!HUNTER HUNTER;#W+;c4864,2;m1543;m1544;m1545
?!HUNTER;qo979;w1452,-4795,5718,;t979;n1546
?HUNTER;w1452,-4795,5718,;t979;a4901;a1;n1546
?HUNTER;#LL1;w1452,-4903,5643,20;w1452,-4990,5752,20;w1452,-5037,5692,20;w1452,-5020,5622,20;w1452,-4971,5477,20;w1452,-4917,5514,;c4901,1;n1546
w1452,-4851,5722,70;w1452,-4969,5680,70;w1452,-4935,5550,70;w1452,-4969,5680,;c4864,2;m1543;m1544;m1545
qo969;w1452,-4510,5299,;c969,1
w1452,-4568,5033,;c4842,1;qo4842
h;Z1452,1
qc969;w1452,-4713,6721,;t969;n1541
#W+;w1452,-4019,7093,;s2253
w1452,-4019,7093,;t4864;n1537
c5087,1;m1535
w1452,-2537,6396,;t4842;t5087;a5121;n1446;qo4842
#o;w1452,-2537,6396,;t5087;a5121;n1446;qo4842
#o;qc8464;w1452,-2286,6900,;t8464;n1507
w1452,-2286,6900,;a8464;n1507
#o;X969
?MAGE;#W+;z1457
?!MAGE;#W+;w1452,-4742,6801,-1;F207;n1449;Z1452,1
?!HUNTER !MAGE;qc978;w1438,989,8707,;t978;n1281
?!HUNTER !MAGE;qd978;w1438,989,8707,;a979;n1281
?HUNTER;qc4901;w1438,989,8707,;t4901;n1281
?HUNTER;qd4901;w1438,989,8707,;a4902;n1281
?DRUID/HUNTER;w1438,969,8795,;z1457
?DRUID/HUNTER/MAGE;w1457,2518,9941,;n797;n795;n796
?DRUID;w1457,2564,10179,;R;n581
?HUNTER;w1457,2511,10178,;R;n584
?HUNTER;qo4902;w1457,2570,10173,;t4902;n1414
?DRUID/HUNTER/MAGE;w1457,2627,9946,;z1438;Z1457,1
?MAGE;qc978;w1438,989,8707,;t978;n1281
?MAGE;qd978;w1438,989,8707,;a979;n1281
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
?!MAGE;w1438,841,8641,;F210;n198;Z1439,
?!MAGE;w1439,819,6421,;z1437
?!MAGE;w1437,-782,-3793,;f6;n167]] },
    { "F", "56-57 Burning Steppes", 56, 57, "57-59 Western/Eastern Plaguelands", "", [[
w1455,-1017,-4861,;a3702;n1547
w1455,-1017,-4861,;c3702,1;n1547
w1455,-1017,-4861,;t3702;a3701;n1547
?!DRUID !HUNTER !MAGE;w1455,-997,-4887,;n1164
?!MAGE;w1455,-857,-4841,;B409;n410
?PRIEST/PALADIN;w1455,-913,-4626,<PRIEST;w1455,-897,-4602,<PALADIN;R;n603<PRIEST;n595<PALADIN
w1455,-958,-4595,;t3461;qo3461;n1398
?SHAMAN;w1455,-1086,-4642,;n596;R
?WARLOCK/ROGUE;w1455,-1118,-4615,15<WARLOCK;w1455,-1112,-4599,<WARLOCK;w1455,-1121,-4650,<ROGUE;R;n800<WARLOCK;n602<ROGUE
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
w1455,-1313,-4693,;t4512;a4513<MAGE;n411;qo4512
?MAGE;#o;w1455,-1313,-4693,;a4513;n411;qd4512
DBRD<!MAGE;qd4512;w1455,-1313,-4693,;a4513;n411
#o;qc4513;w1455,-1313,-4693,;t4513;n411
G;qd3368;w1455,-1282,-4654,30;w1455,-1323,-4708,30;w1455,-1220,-4591,30;w1455,-1282,-4654,;a3371;n1396
?WARRIOR/HUNTER;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;R;n600<HUNTER;n601<WARRIOR
G;qo3371;w1455,-1152,-4821,;F1353;n165
G;qo3371;w1427,-1109,-6733,;s1443
G;qo3371;w1427,-1241,-6480,;t3371;a3372;n1548
G;qd3371;w1427,-1241,-6480,;a3372;n1548
?skip;#W+;G;Z1427,1
G4;qo3372;w1427,-872,-6561,25;w1427,-973,-6484,;c3372,1;Z1427,1
G4;w1427,-981,-6492,;a3377;t3377;a3378;n1549;Z1427,1
G4;qo3378;w1427,-836,-6663,70;w1427,-928,-6463,60;w1427,-836,-6663,;c3378,1;m1368;m1369;m1370;m1371;Z1427,1
G;qc3372;w1427,-1109,-6733,;s1443
G4;qc3372;w1427,-1243,-6478,;t3372
G4;qd3372;w1427,-1241,-6480,;n1548;a3566
G4;qd3372;c3566,1;m1550;c3566,2;m1551
?skip;#W+;G;Z1427,1
G;w1427,-1169,-6559,;F414;n1184;qd3823
w1455,-1152,-4821,;F414;n165;qd3823
w1455,-1152,-4821,;F176;n165
#W+;w1428,-2572,-8614,60;w1428,-2537,-8359,;z1428
w1428,-2680,-8273,60;w1428,-2743,-8372,;a3823;n415
w1428,-2474,-7980,70;w1428,-2695,-7765,70;w1428,-2632,-7898,;c3823,1;m1392;c3823,2;m1393;c3823,3;m1394
w1428,-2743,-8372,;t3823;a3824;a4283;n415
w1428,-2780,-8377,;a4182;n430
#W+;w1428,-2178,-7500,;s251
a4726;n442;w1428,-2178,-7500,;a4296;w1428,-2175,-7498,;n419
#WL1;w1428,-2663,-7574,0;w1428,-2944,-7668,0;w1428,-2897,-8097,0;w1428,-2663,-8202,0;c4182,1;m1552;c4182,2;m1553;c4182,4;m1554;c4182,3;m1555;qo4182
#W+;w1428,-2663,-7574,0;w1428,-2944,-7668,0;w1428,-2897,-8097,0;w1428,-2663,-8202,0;U12284;c4726,1;m1552
w1428,-3052,-7647,;a4022;i10575,1;n418
w1428,-3052,-7647,;c4022,1;t4022;i10575,1;n418
#LL1;w1428,-2951,-7685,70;w1428,-2897,-8097,70;w1428,-2663,-8202,70;w1428,-2897,-8097,70;w1428,-2944,-7668,70;w1428,-2663,-7574,70;w1428,-2920,-7882,;U12284;c4726,1;m1552
w1428,-2663,-7574,70;w1428,-2944,-7668,70;w1428,-2897,-8097,70;w1428,-2663,-8202,70;w1428,-2897,-8097,70;w1428,-2944,-7668,70;w1428,-2663,-7574,70;w1428,-2920,-7882,;c4182,1;m1552;c4182,2;m1553;c4182,4;m1554;c4182,3;m1555;qo4182
#W+;c3701,1
w1428,-1852,-7827,;c4296,1
w1428,-1854,-7779,60;w1428,-2188,-7888,60;w1428,-2127,-7691,60;w1428,-1948,-7742,;c3701,1
#W+;c4283,1;m1556;m1557;m1558;m1559;m1560;m1561;m1562
w1428,-1415,-8110,;c3824,1;m1563
w1428,-1415,-8110,0;w1428,-1491,-7722,0;w1428,-1720,-8113,0;w1428,-1749,-8238,0;w1428,-1889,-8097,0;w1428,-1415,-8110,60;w1428,-1720,-8113,0;w1428,-1749,-8238,0;w1428,-1889,-8097,0;w1428,-1696,-8195,;c4283,1;m1556;m1557;m1558;m1559;m1560;m1561;m1562
w1428,-2743,-8372,;t4283;t3824;a3825;n415
qc4182;w1428,-2780,-8377,;t4182;a4183;n430
qd4182;w1428,-2780,-8377,;a4183;n430
?skip;#o;X4182
#W+;qd4182;w1428,-2737,-8365,;F176;n425
qd4182;w1433,-2222,-9219,;t4183;a4184;n681
?!MAGE;qd4182;w1433,-2235,-9435,;f2;n180;Z1433,1
?MAGE;qd4182;z1453
w1453,786,-8942,;t7791;t7793;t7794;t7795;n1379;Z1453,1
#W+;qd4182;w1453,737,-8560,8;w1453,737,-8560,6
qd4182;qo5022;w1453,729,-8553,;t5022;a5048;n1564
qd4182;qd5022;w1453,674,-8654,;t5048;a5050;n1565
#LL2;DST;qd1469;w1453,516,-8464,;a1475;n406;Z1453,1
qd4182;w1453,330,-8440,;t4184;a4185;n428
qd4182;w1453,330,-8440,;a6182;n428;x{56,0,1
qd4182;w1453,331,-8438,;c4185,1;n224
qd4182;w1453,330,-8440,;t4185;a4186;n428
#W+;qd4182;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
qd4182;w1453,362,-8815,;t6182;a6183;t6183;a6184;n181;x{56,0,1
#W+;qd4182;w1453,484,-8832,;F176;n184
qd4182;w1433,-2222,-9219,;t4186;a4223;n681
#W+;qd4182;w1433,-2235,-9435,;F414;n180
qd4182;w1428,-2749,-8378,;t4223;a4224;n416
#W+;w1428,-2178,-7500,;s251
t4726;a4808;n442;w1428,-2178,-7500,;t4296;n419;w1428,-2175,-7498,
qd4182;w1428,-2171,-7495,;c4224,1;n1566
w1428,-2639,-7945,;c3825,1
w1428,-2743,-8372,;t3825;n415
qd4182;w1428,-2749,-8378,;t4224;n416
?MAGE;#o;qa4182;z1453
?!MAGE;qa4182;w1428,-2737,-8365,;f2;n425;Z1428,1
#W+;qa4182;w1453,737,-8560,8;w1453,737,-8560,6
qo5022;w1453,729,-8553,;t5022;a5048;n1564
qd5022;w1453,674,-8654,;t5048;a5050;n1565
#LL2;DST;qd1469;w1453,516,-8464,;a1475;n406;Z1453,1
w1453,330,-8440,;a6182;n428;x{56,0,1
#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
w1453,362,-8815,;t6182;a6183;t6183;a6184;n181;x{56,0,1
w1453,786,-8942,;t7791;t7793;t7794;t7795;n1379;Z1453,1
#WL3;DST;z1419<!WARRIOR;z1419<WARRIOR;Z1435,;Z1415,
DST;w1428,-2737,-8365,;F1089;n425;Z1428,1
DST;w1453,484,-8832,;F1089;n184;Z1453,1
?WARRIOR;DST;w1435,-3009,-10632,;a8423;n388
?WARRIOR;DST;w1419,-2722,-11344,70;w1419,-2840,-11429,70;w1419,-2990,-11402,70;w1419,-3077,-11567,70;w1419,-2957,-11808,70;w1419,-2776,-11643,70;w1419,-2883,-11384,;c8423,1;m389
?WARRIOR;DST;w1435,-3009,-10632,;t8423;a8424;n388
?WARRIOR;DST;w1419,-3379,-11239,60;w1419,-3356,-11590,60;w1419,-3449,-11310,60;w1419,-3372,-11442,;c8424,1;m390;c8424,2;m391;c8424,3;m392
?WARRIOR;DST;w1435,-3009,-10632,;t8424;n388
?WARRIOR;DST;w1435,-3009,-10632,;a8425;n388
#LL3;DST;w1415,-3828,-10434,;s1477
#W+;DST;qo1475;c1475,1
DST;w1415,-3828,-10434,40;w1415,-3874,-10260,20;w1415,-4004,-10335,20;w1415,-4043,-10375,15;w1415,-4085,-10269,20;w1415,-3979,-10215,15;w1415,-3997,-10169,;s1477
#s;DST;qo1475;c1475,1
?DRUID;#WL4;DST;qo9053;c9053,1
#W+;DST;qo3446;t3446
DST;qo3447;t3447
#LL4;DST;qo3446;t3446
?DRUID;DST;qo9053;c9053,1
?PALADIN/WARRIOR/WARLOCK;DST;qo8418,8425,8422;c8418,1<PALADIN;c8418,2<PALADIN;c8418,3<PALADIN;c8425,1<WARRIOR;c8425,2<WARRIOR;c8425,3<WARRIOR;c8422,1<WARLOCK;c8422,2<WARLOCK;c8422,3<WARLOCK
DST;qo3528;o10663,1,3528;c3528,1;U10465;U10663
DST;qo1446;c1446,1
?HUNTER/MAGE/PRIEST/ROGUE;DST;qo8232,8253,8257,8236;c8232,1<HUNTER;c8253,1<MAGE;c8257,1<PRIEST;c8236,1<ROGUE
DST;o10454,1,3373;a3373
DST;qo3373;t3373
?WARRIOR;DST;qc8425;w1435,-3009,-10632,;t8425;n388
#WL5;DST;z1453
DST;w1419,-3437,-11110,;f2;n407;Z1453,
#LL5;DST;qc1475;w1453,516,-8464,;t1475;n406
?DRUID;#W+;Z1450,;x{56,0,1
?DRUID;w1450,-2594,7867,;R;n653;x{56,0,1
?MAGE;#W+;z1455
?MAGE;w1455,-928,-4614,;R;n594
?!MAGE;h
w1455,-968,-4903,;a7261;n1567
w1455,-997,-4887,;n1164
w1455,-997,-4887,;n1164
?!PRIEST !MAGE skip;o8529,40,
?PRIEST/MAGE skip;o8529,40,;o17056,5,<PRIEST/MAGE
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o22529,30,9136;o22526,30,9126;o22525,30,9124;o22527,30,9128;o22528,30,9131;o12359,2,6026;o11128,1,6026;o10562,8,6026;o10560,8,6026;n856;n857;n858
#WL6;w1455,-1299,-4824,;t7807;t7808;t7809;t7811;Z1455,1;n1400
#WL6;w1455,-1055,-4736,;t7802;t7803;t7804;t7805;Z1455,1;n1401
?PRIEST/PALADIN;w1455,-913,-4626,<PRIEST;w1455,-897,-4602,<PALADIN;R;n603<PRIEST;n595<PALADIN
?SHAMAN;w1455,-1086,-4642,;n596;R
?WARLOCK/ROGUE;w1455,-1118,-4615,15<WARLOCK;w1455,-1112,-4599,<WARLOCK;w1455,-1121,-4650,<ROGUE;R;n800<WARLOCK;n602<ROGUE
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801
?WARRIOR/HUNTER;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;R;n600<HUNTER;n601<WARRIOR
G;qc3566;w1455,-1282,-4654,30;w1455,-1323,-4708,30;w1455,-1220,-4591,30;w1455,-1282,-4654,;t3566;n1396
#LL6;w1455,-1017,-4861,;n1547;t3701]] },
    { "F", "57-59 Western/Eastern Plaguelands", 57, 59, "59-59 Winterspring/Silithus part 1", "", [[
w1455,-1152,-4821,;f14;n165
w1424,-571,-857,;B866;n867
?ROGUE;DST;qc8236;w1424,-1352,-71,20;w1416,-1625,28,;s3486
?ROGUE;DST;qc8236;w1416,-1625,28,;t8236;n367
#W+;w1416,-322,-16,100
qo7261;w1416,-322,-16,;t7261;n1568
#WL1;w1422,-1420,958,;z1422
#o;qo5066;w1422,-1420,958,;t5066;a5092;n356
w1422,-1420,958,;a5092;n356
w1422,-1431,972,;t6028;n1405;qo6028
?PALADIN;DST;qc8418;w1422,-1420,958,;t8418;n356
w1422,-1431,972,;a5401;t5401;n1405
#WL2;U12846
w1422,-1686,1049,70;w1422,-1734,1162,;c5092,1;m358;c5092,2;m357
w1422,-1420,958,;t5092;n356
w1422,-1420,958,;a5215;a5097;n356
w1422,-1431,944,;t5215;a5216;n1406
w1422,-1175,1729,;c5216,1;m1407
w1422,-1183,1737,;t5216;a5217
w1422,-1431,944,;t5217;a5219;n1406
#LL1;w1422,-1450,935,;a5903;n1569
qd6183;w1422,-1458,944,;t6184;a6185;n1570
#W+;X5601
w1422,-1699,1113,;a5142;n1571
#LL2;w1422,-1591,1327,-1;w1422,-1585,1327,-1;U12815;c5097,4
w1422,-1894,1513,;a4984;n1572
#WL3;w1422,-1699,1693,0;w1422,-1802,2002,0;w1422,-1432,1985,0;w1422,-1450,1710,0;w1422,-1587,2209,0;c4984,1;m1573
w1422,-1485,1552,-1;w1422,-1486,1557,-1;U12815;c5097,3
w1422,-1639,1914,;a5058;t5058
w1422,-1641,1937,25;w1422,-1668,1889,25;w1422,-1621,1883,25;w1422,-1589,1956,25;w1422,-1641,1937,;o12738,1,5060;m1574
#W+;w1422,-1652,1943,;t5059
w1422,-1652,1939,;o12739,1,5060;m1575
w1422,-1620,1944,;t5060
w1422,-1568,1864,;c5219,1;m1576
#LL3;w1422,-1569,1876,;t5219;a5220
#W+;w1422,-1219,1802,12
#LL4;qd5022;w1422,-1235,1817,;t5050;a5051;n1408
w1422,-1224,1730,60;w1422,-1146,1697,60;w1422,-1150,1751,60;w1422,-1224,1730,;o12722,1,5051;m1577;qo5051
#WL5;o12723,1,5051;U12722;qo5051
#W+;w1422,-1219,1802,12
#LL5;w1422,-1235,1817,;t5051;n1408;qo5051
w1422,-1699,1693,0;w1422,-1802,2002,0;w1422,-1432,1985,0;w1422,-1450,1710,0;w1422,-1699,1693,70;w1422,-1802,2002,70;w1422,-1432,1985,70;w1422,-1450,1710,70;w1422,-1587,2209,70;w1422,-1699,1693,70;w1422,-1802,2002,70;w1422,-1432,1985,70;w1422,-1450,1710,70;w1422,-1587,2209,;c4984,1;m1573
w1422,-1403,1472,-1;w1422,-1407,1468,-1;U12815;c5097,2
w1422,-1308,1315,-1;w1422,-1305,1311,-1;U12815;c5097,1
#W+;s3197
w1422,-1420,958,;t5097;n356;a5533
w1422,-1418,965,;t5533;n1578
w1422,-1431,944,;n1406;t5220;a5222
qd5097
w1422,-1863,1473,;c5222,1;m1579
w1422,-1863,1483,;t5222;a5223
w1422,-1894,1513,;t4984;a4985;n1572
#WL6;qo4985;c4985,1;m1580
#W+;w1423,-2556,2091,;z1423
#LL6;w1423,-2580,2441,;a5542;a5543;a5544;n472
#WL7;c5543,1;m1581;c5542,1;m1582;c5544,1;m1583
qd6183;w1423,-3241,1865,;c6185,2
qd6183;w1423,-3300,1867,;c6185,3
qd6183;w1423,-3300,1739,;c6185,1
qo5601;w1423,-3598,1458,;t5601;a5149;n1584
qo5142;w1423,-3598,1458,;t5142;a5149;n1584
#LL7;w1423,-3598,1458,;a5149;n1584
w1423,-3658,1411,15;w1423,-3720,1412,15;w1423,-3719,1475,;o12886,1,5149;o12887,1,5149;o12888,1,5149
c5149,1;U12886;U12887;U12888
w1423,-3598,1458,;t5149;a5152;a5241;n1584
#s;#LL8;#WL9;c5544,1;m1583;m1585
c5543,1;m1581;w1423,-3494,1678,70;w1423,-2851,1781,70;w1423,-2828,2102,70;w1423,-3765,1947,70;w1423,-4074,1797,70;w1423,-3432,1647,70;w1423,-3409,1952,;c5542,1;m1582;w1423,-3494,1678,70;w1423,-2851,1781,70;w1423,-2828,2102,70;w1423,-3765,1947,70;w1423,-4074,1797,70;w1423,-3432,1647,70;w1423,-3409,1952,;c5542,2;m1586;w1423,-3989,2133,70;w1423,-4183,2225,70;w1423,-4121,2391,70;w1423,-4268,2468,70;w1423,-4570,2220,70;w1423,-5089,1911,70;w1423,-4841,2293,70;w1423,-4299,2277,
?skip;w1423,-5065,2182,;w1423,-4992,2086,0;w1423,-4996,2156,0;w1423,-5154,2184,0;w1423,-5081,2280,0;w1423,-5154,2285,0;w1423,-4338,2071,0;w1423,-4287,1991,0;w1423,-4194,1993,0;c4513,1;m1587;m1588;qo4513
w1423,-5338,2256,;t6030;n458;qo6030
w1423,-5341,2257,;t5241;a5211;n1589
w1423,-5306,2303,;a6026;t6026;i12359,2;i11128,1;i10562,8;i10560,8;n460
w1423,-5345,2270,;P1590;n1591
w1423,-5259,2148,;a5281;a6021;V<HUNTER;n457
#WL10;w1423,-4531,2034,0;w1423,-4806,2729,0;w1423,-5108,2478,0;w1423,-3803,3015,0;w1423,-3283,3065,0;c5211,1;m1592;m1593;m1594;n1595
#WL10;w1423,-4864,2494,70;w1423,-4686,2974,70;w1423,-4183,3010,70;w1423,-4376,2768,70;w1423,-3904,2860,70;w1423,-4043,3165,70;w1423,-4156,2811,;c5542,3;m1596
qo5245;w1423,-4257,3232,;t5245;n1597
w1423,-3780,3150,70;w1423,-3815,2814,70;w1423,-3424,2876,70;w1423,-3494,3134,70;w1423,-3343,3204,70;w1423,-3211,2832,70;w1423,-2975,3263,70;w1423,-3401,3036,;c5903,1
#LL10;w1423,-2745,2929,;t5281;n461
#W+;w1423,-4531,2034,0;w1423,-4806,2729,0;w1423,-5108,2478,0;w1423,-3803,3015,0;w1423,-3283,3065,0;w1423,-4740,2788,0;c5211,1;m1592;m1593;m1594;n1595
w1423,-4864,2494,70;w1423,-4686,2974,70;w1423,-4183,3010,70;w1423,-4376,2768,70;w1423,-3904,2860,70;w1423,-4043,3165,70;w1423,-4156,2811,;c5542,3;m1596
?skip;#W+;#QL8;w1423,-3282,2475,10;w1423,-3086,2726,5<!PRIEST !MAGE;w1423,-3086,2726,5<PRIEST/MAGE
#QL8;w1423,-2580,2441,;t5542;t5543;t5544;a5742;n472
w1423,-2580,2441,;c5742,1;n472
w1423,-2580,2441,;t5742;a5781;n472
#W+;w1423,-3454,1219,15
w1423,-3249,1610,;c6021,1;m1598
w1423,-3241,1600,;a6024
#W+;w1423,-3281,1557,
w1423,-3281,1557,;c5781,1;m1599
qc5781;w1423,-2580,2441,;t5781;a5845;n472
qd5781;w1423,-2580,2441,;a5845;n472
X5781
h
#W+;w1424,-512,-715,;F1404;n168
w1422,-1431,944,;t5223;a5225;n1406
w1422,-1418,965,;a5537;n1578
w1422,-1450,935,;t5903;a5904;n1569
qd6183;w1422,-1458,944,;t6185;a6186;n1570
qd5903
w1422,-1699,1113,;t5152;a5153;n1571
w1422,-1720,1166,;c5153,1
#WL11;c5537,1;m1600;m1601
w1422,-1280,1453,;t5153;a5154;a4971;n1602
#W+;w1422,-1468,1382,10
w1422,-1454,1375,;c5154,1
w1422,-1526,1573,25;w1422,-1598,1588,25;w1422,-1661,1572,25;w1422,-1652,1534,20;w1422,-1650,1470,;U12627;c4971,1;m1603
qc4971;w1422,-1280,1453,;t4971;a4972;t5154;a5210;n1602
qd4971;w1422,-1280,1453,;a4972;t5154;a5210;n1602
w1422,-1280,1453,;t5154;a5210;n1602
#o;X4971
qd4971;w1422,-1248,1410,20;w1422,-1239,1367,20;w1422,-1330,1406,20;w1422,-1350,1433,20;w1422,-1333,1470,20;w1422,-1366,1364,15;w1422,-1397,1392,20;w1422,-1418,1351,;c4972,1
#LL11;qd4971;w1422,-1280,1453,;t4972;n1602
w1422,-1209,1343,70;w1422,-1415,1251,70;w1422,-1716,1377,70;w1422,-1716,1543,70;w1422,-1432,1549,70;w1422,-1295,1435,;c5537,1;m1600;m1601
w1422,-1418,965,;t5537;n1578
w1422,-1429,928,;F1604;n887
w1423,-5345,2301,;B447;n448
w1423,-5341,2257,;t5210;a5181;a5168;n1589
w1423,-5259,2148,;t6021;n457
qd5781;w1423,-5324,2718,;c5845,1
w1423,-4694,3246,35;w1423,-4926,3382,;c6024,1;m1605
w1423,-4164,2511,;c5181,1
w1423,-4531,2034,0;w1423,-4806,2729,0;w1423,-5108,2478,0;w1423,-3803,3015,0;w1423,-3283,3065,0;w1423,-3283,3065,70;w1423,-3651,2997,70;w1423,-4740,2788,80;w1423,-4485,2019,100;w1423,-5181,2406,70;w1423,-5305,2675,80;w1423,-4740,2788,;c5211,1;m1592;m1593;m1594;n1595
w1423,-4272,2103,;c5181,2
qc6024;w1423,-3271,1576,;t6024
X6024
qd5781;w1423,-2580,2441,;t5845;a5846;n472
#W+;c4985,1;m1580
qo5168;w1422,-2326,1727,;c5168,2
w1422,-2277,1677,;c5225,1;m1606
w1422,-2274,1688,;t5225;a5226
w1422,-2112,1687,70;w1422,-1888,1991,70;w1422,-2112,1859,70;w1422,-2473,2031,70;w1422,-2421,1773,70;w1422,-2198,1910,;c4985,1;m1580
w1422,-1894,1513,;t4985;a4986;n1572
w1422,-1662,2449,;t5904;a6389
w1422,-1816,2562,;a6004;n1607
w1422,-1770,2201,60;w1422,-1818,2092,60;w1422,-1356,1889,60;w1422,-1770,2201,;c6004,1;m1608;c6004,2;m1609;c6004,3;m1610;c6004,4;m1611
w1422,-1816,2562,;t6004;a6023;n1607
w1422,-1734,2495,40;w1422,-1751,2279,40;w1422,-1807,2233,40;w1422,-2008,2389,50;w1422,-2070,2332,;c6023,1;m1612
w1422,-1928,2684,;c6023,2;m1613
w1422,-1816,2562,;t6023;a6025;n1607
#WL12;w1422,-1548,2828,;s190
w1422,-1734,2495,40;w1422,-1751,2279,40;w1422,-1807,2233,40;w1422,-1935,2399,40;w1422,-1918,2644,40;w1422,-1841,2704,40;w1422,-1734,2692,40;w1422,-1607,2778,40;w1422,-1560,2766,40;w1422,-1548,2828,;c6025,1;m1614
#LL12;qo5168;w1422,-1412,2822,;c5168,1
w1422,-1816,2562,;t6025;qc6025;n1607
#o;X6025
h
qc5211;w1423,-5341,2257,;t5211;n1589
qc5168;w1423,-5341,2257,;t5181;t5168;n1589
w1423,-5341,2257,;t5181;n1589
X5168
w1423,-5318,2290,;i22529,{30;i22526,{30;i22525,{30;i22527,{30;i22528,{30
#WL13;w1422,-1734,1162,0
#o;w1423,-5750,2000,;a9136;t9136;i22529,30;n1615
#o;w1423,-5340,2289,;a9124;t9124;i22525,30;n1616
#o;w1423,-5337,2290,;a9126;t9126;i22526,30;n1617
#o;w1423,-5341,2296,;a9128;t9128;i22527,30;n1618
#o;#LL13;w1423,-5352,2301,;a9131;t9131;i22528,30;n1619
#W+;w1423,-5345,2270,;F1404;n1591
w1422,-1431,944,;t5226;n1406
w1422,-1420,958,;n356;a5237;t5237
w1422,-1450,935,;t6389;n1569
qd5781;w1422,-2408,1205,;t5846;n456
?MAGE;#W+;z1455
?MAGE;#o;qc4513;w1455,-1313,-4693,;t4513;n411
?MAGE;#W+;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
?!MAGE;w1423,-5345,2270,;f6;n1591;Z1423,1
?!MAGE;#o;w1422,-1429,928,;f6;n887;Z1422,1
?SHAMAN;w1455,-1086,-4642,;n596;R
?!MAGE;qc4513;w1455,-1313,-4693,;t4513;n411
?!MAGE;w1455,-1330,-4844,5;z1453]] },
    { "F", "59-59 Winterspring/Silithus part 1", 59, 59, "59-60 Winterspring/Silithus part 2", "", [[
qd6183;w1453,330,-8440,;t6186;n428;Z1452,
w1453,786,-8942,;t7791;t7793;t7794;t7795;n1379;Z1452,
?MAGE;#WL1;z1457;Z1452,
?MAGE;qc3378;w1457,2533,9667,;t3378;n1620;Z1452,
?MAGE;#LL1;#W+;w1457,2627,9946,;z1438;Z1452,
?MAGE;w1438,841,8641,;F1448;n198;Z1452,
?DRUID;#W+;Z1450,;Z1452,
?DRUID;w1450,-2594,7867,;R;n653;Z1452,
?DRUID;w1450,-2489,7457,;n1621;F1448;Z1452,
?!MAGE !DRUID;w1453,484,-8832,;f19;n184;Z1452,
?!MAGE !DRUID;w1434,574,-14279,;z1413;Z1452,
?!MAGE !DRUID;w1413,-3770,-898,;F1448;n495;Z1452,
?HUNTER;w1452,-4604,6739,;n1447;Z1452,1
?HUNTER;w1452,-4420,7284,70;w1452,-4548,7681,;r3666;m1622;Z1452,1
?HUNTER;#W+;s2255
?HUNTER;w1452,-4604,6739,;n1447;Z1452,1
qo4808;w1452,-4680,6783,;n1542
w1452,-4673,6695,;B1538;n1539
w1452,-4692,6706,;t4808;a4809;n1623;qo4808
#o;w1452,-4692,6706,;a4809;n1623;qd4808
?HUNTER;O;w1452,-4713,6721,;a969;n1541
G;w1452,-4713,6721,;a969;n1541
w1452,-4639,6753,;a3783;n1624
#WL2;c4809,1;m1625;qo4809
w1452,-5024,6517,;c3783,1;m1626;m1627
w1452,-4639,6753,;t3783;a977;n1624
#W+;w1452,-5062,6883,70;w1452,-5145,6748,;c8464,1;m1628;c8464,2;m1524;c8464,3;m1629
w1452,-5269,6723,;c5121,1;o12842,1,5123;a5123;U12842;m1630
w1452,-5062,6883,70;w1452,-5145,6748,;c8464,1;m1628;c8464,2;m1524;c8464,3;m1629
#LL2;#W+;w1452,-5116,6500,35;w1452,-5143,6572,30
w1452,-5280,6561,;c977,1;m1631;m1632
#W+;c4809,1;m1633;m1625;m1634;qo4809
qo979;w1452,-4795,5718,;t979;a4901;a1;n1546
qd979;w1452,-4795,5718,;a4901;a1;n1546
qo4901;w1452,-4903,5643,20;w1452,-4990,5752,20;w1452,-5037,5692,20;w1452,-5020,5622,20;w1452,-4971,5477,20;w1452,-4917,5514,;c4901,1;n1546
qo969;w1452,-4510,5299,;c969,1
h
qc977;w1452,-4639,6753,;t977;a5163;n1624
qd977;w1452,-4639,6753,;a5163;n1624
qd977;w1452,-4686,6706,;U12928;c5163,1;n1635
qc4809;w1452,-4692,6706,;t4809;n1623;qo4809
qc969;w1452,-4713,6721,;t969;n1541
X969
w1452,-4680,6783,;n1542
w1452,-2537,6396,;t5121;t5123;a5128;n1446
qc8464;w1452,-2286,6900,;t8464;n1507
?!DRUID;#WL3;w1450,-2207,7384,;z1450
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?!DRUID;DMara;qo7066;w1450,-2216,7848,;t7066;n355
#LL3;w1450,-2574,7797,;t6762;a1124;n478
w1450,-2574,7797,;a5527;n478
?!DRUID;#W+;w1450,-2492,7455,;P1636;n1621
w1448,-1199,5945,;k;n166
?WARLOCK;DST;qc8422;w1448,-746,5409,;t8422;n381
w1448,-707,4573,;k;n166
?PRIEST;DST;qc8257;w1448,-1303,3986,;t8257;n408
qc5242;w1448,-1303,3986,;t5242;n408
qo5385;w1448,-1311,3990,;t5385;n1515
qo5128;w1448,-1299,3999,;t5128;n1638
qd3912;w1448,-1311,4009,;t4084;a4005;n1426
#W+;w1448,-1567,6733,0;w1448,-1266,6600,0;w1448,-2000,6267,0;w1448,-666,5433,0;w1448,-666,4967,0;w1448,-1133,4233,0;w1448,-1000,3867,0;w1448,-1400,3767,0;w1448,-1400,3767,25;w1448,-1000,3867,25;w1448,-1133,4233,25;w1448,-666,4967,25;w1448,-666,5433,25;w1448,-1266,6600,25;w1448,-1567,6733,25;w1448,-2000,6267,25;i11516,2
#W+;k;n166
?HUNTER/PRIEST/MAGE;#W+;DST;w1440,-284,2828,;F527;n208
?HUNTER;DST;qc8232;w1447,-5427,3901,;t8232;n360
?MAGE;#W+;DST;qc8253;w1447,-4703,3648,;t3503;n368
?MAGE;DST;qc8253;w1447,-4760,3982,;t8253;n369
?MAGE;#WL4;DST;qd8253;w1447,-4619,3777,;t3421;n370
?HUNTER/PRIEST/MAGE;DST;w1447,-3881,2719,;F925;n528;Z1447,1
?!MAGE !HUNTER !PRIEST;DST;w1440,-284,2828,;F925;n208
D!ST;w1440,-284,2828,;F925;n208
w1446,-3730,-7115,;a4507;n1299;qd4496
qd977;w1446,-3742,-7111,;U12928;c5163,2;n1298
w1446,-3777,-7106,;a4504;n323
#WL5;qd4084;U11617;o11169,1,4005;o11172,11,4005;o11173,1,4005
#W+;qd4084;w1446,-4978,-7790,;s1336
#LL5;#W+;qd4084;w1446,-5078,-8170,;U11617;U11169
qd4084;w1446,-5078,-8170,;c4005,1;U11617;U11169;m1639
#o;DST;qc3528;w1446,-4841,-6903,;t3528;n316
#W+;s976
w1446,-3738,-7225,;F1331;n926
qd4084;w1449,-1018,-6033,;t4005;a3961;n1330
qd4084;w1449,-1119,-6166,;t3961;a3962;n1328
qd977;w1449,-1082,-6198,;U12928;c5163,3;n1640
#o;qd4005
w1449,-1176,-6450,70;w1449,-1339,-6623,70;w1449,-1257,-6776,70;w1449,-1672,-6766,70;w1449,-1812,-6549,70;w1449,-1664,-6573,70;w1449,-1376,-6578,;c4504,1;m1499;m1500;m1501;m1502
#W+;qo3962;U11522
qo3962;w1449,-1294,-7183,;c3962,1;U11522;m1641
qo3962;w1449,-1327,-7199,;c3962,2
?DRUID;DST;qc9053;w1449,-2117,-7840,;t9053;n376
#W+;w1449,-1314,-7982,70;qo4507
#W+;U11833;qo4507
w1449,-1077,-7967,;U11833;c4507,1;qo4507
DBRD<!MAGE;qo4513;w1449,-466,-7072,70;w1449,-747,-6672,70;w1449,-1050,-7313,70;w1449,-836,-7777,70;w1449,-517,-7466,;U11953;U11955;c4513,1;m1486;m1487
#WL6;w1449,-529,-6495,40;w1449,-569,-6220,40;w1451,-542,-6511,60;w1449,-529,-6495,0;z1451
qd6762;w1451,-314,-6398,;t1124;a1125;n1642
#WL7;x60,0,
#WL6;s3425
w1451,730,-6868,;a8307;n1643
w1451,733,-6855,;a8277;n1644
w1451,749,-6847,;a8283
qo8275;w1451,756,-6848,;t8275;a8280;n1645
w1451,756,-6848,;a8280;n1645
w1451,807,-6829,;a8284;n1646
#LL6;w1451,846,-6836,;a8318;n1647
w1451,1216,-7011,;t8307;a8313
w1451,730,-6868,;t8313;a8317;n1643
#WL8;qo8317;o20424,10,8317;m1648
#WL8;c8280,1;m1648;c8277,2;m1649;c8277,1;m1650
#W+;w1451,318,-7096,50;U20461;c1125,1;m1651;c1125,2;m1652;o20461,1,8308;m1651;m1652;a8308
qo5527;w1451,335,-7244,;c5527,1
w1451,318,-7096,;U20461;c1125,1;m1651;c1125,2;m1652;o20461,1,8308;m1651;m1652;a8308
w1451,-314,-6398,;t1125;a1126;n1642
w1451,435,-7179,;c1126,1;m1653
w1451,-314,-6398,;t1126;a6844;n1642
#o;qd1126
#W+;s2740
#LL8;w1451,1611,-6267,70;w1451,1778,-6200,70;w1451,1851,-6469,70;w1451,1778,-6200,70;w1451,1611,-6267,70;w1451,1778,-6200,;c8284,1
qo8317;w1451,636,-6739,70;w1451,677,-6390,70;w1451,496,-6302,70;w1451,364,-6423,70;w1451,496,-6576,70;w1451,204,-6706,70;w1451,99,-6860,70;w1451,413,-6953,70;w1451,510,-6511,;w1451,1256,-6725,0;c8280,1;m1648;o20424,10,8317;m1648;c8277,2;m1649;c8277,1;m1650
w1451,636,-6739,70;w1451,677,-6390,70;w1451,496,-6302,70;w1451,364,-6423,70;w1451,496,-6576,70;w1451,204,-6706,70;w1451,99,-6860,70;w1451,413,-6953,70;w1451,510,-6511,;w1451,1256,-6725,0;c8280,1;m1648;c8277,2;m1649;c8277,1;m1650
#W+;s3425
w1451,807,-6829,;n1646;t8284;a8285
w1451,824,-6752,;a8304;n1654;x{58,0,1
w1451,756,-6848,;t8280;a8281;n1645
w1451,737,-6853,;t8277;a8278;n1644
#WL9;c8278,1;m1655;c8278,2;m1656;c8278,3;m1657
#WL9;qo8317;c8281,1;o20424,10,8317;m1658
#WL9;c8281,1;m1658
w1451,1100,-8013,;a8308;t8308;U20461;i20461,1;n1659
qo8304;w1451,1100,-8013,;c8304,2;n1659
#LL10;qo8304;w1451,1116,-8022,;c8304,1;n1660
qo8283;w1451,1003,-8060,25;w1451,971,-8107,;c8283,1;m1661
#LL9;w1451,197,-7579,;t8285;a8279;n1662
c8278,1;m1655;w1451,1708,-7854,70;w1451,1430,-7770,70;w1451,1054,-7905,70;w1451,852,-7566,70;w1451,1353,-7659,70;w1451,1095,-7835,;c8278,2;m1656;w1451,1270,-7361,75;w1451,1179,-7180,75;w1451,1520,-6925,75;w1451,956,-7273,75;w1451,496,-7334,75;w1451,1179,-7264,;c8278,3;m1657;w1451,1708,-7854,70;w1451,1430,-7770,70;w1451,1054,-7905,70;w1451,852,-7566,70;w1451,1353,-7659,70;w1451,1095,-7835,
#WL11;s3425
w1451,756,-6848,;t8281;n1645
#o;qd8313;w1451,800,-6802,;o3713,10,8317;n1663
#o;qd8313;w1451,766,-6851,;o20452,10,8317
#o;w1451,730,-6868,;t8317;i20452,10;n1643
t8278;n1644;w1451,737,-6853,;a8282;w1451,740,-6853,;n1664
#LL11;qo8304;w1451,824,-6752,;t8304;n1654
qc8283;w1451,770,-6740,;t8283;n1665
#WL12;o20404,20,8323;m1666;m1667;m1668;m1669
w1451,1114,-6939,;c8279,3;m1670
w1451,1609,-6796,;c8279,1;m1671
#LL12;w1451,1976,-7968,;c8279,2;m1672
w1451,1890,-7868,70;w1451,1848,-7979,;o20404,20,8323;m1666;m1667;m1668;m1669
w1451,985,-8081,;c8282,1
w1451,197,-7579,;t8279;a8287;a8323;a1;t8323;n1662
?skip;#WL13;w1451,197,-7567,-1;w1451,208,-7572,-1;S3447,1
w1451,846,-6836,;t8318;n1647
#LL7;w1451,824,-6752,;t8287;n1654
w1451,740,-6853,;t8282;n1664
#W+;w1451,776,-6759,;F1331;n1673
qc3962;w1449,-1119,-6166,;t3962;n1328
#o;X3962
#WL13;w1451,776,-6759,-1;w1449,-1140,-6111,-1;F925;n1673;n1332
qc4507;w1446,-3730,-7115,;t4507;a4508;n1299
X4507
#LL13;w1446,-3777,-7106,;t4504;n323]] },
    { "F", "59-60 Winterspring/Silithus part 2", 59, 60, "", "", [[
#W+;w1451,776,-6759,;F1331;n1673
qc3962;w1449,-1119,-6166,;t3962;n1328
#o;X3962
#WL1;w1451,776,-6759,-1;w1449,-1140,-6111,-1;F925;n1673;n1332
qc4507;w1446,-3730,-7115,;t4507;a4508;n1299
X4507
#LL1;w1446,-3777,-7106,;t4504;n323
h
qc4809;w1452,-4692,6706,;t4809;n1623
qd977;w1452,-4639,6753,;t5163;n1624
#W+;c4809,1;m1633;m1625;m1634;qo4809
w1452,-4795,5718,;t979;a4901;a1;n1546;qo979
#o;w1452,-4795,5718,;a4901;a1;n1546;qd979
w1452,-4903,5643,20;w1452,-4990,5752,20;w1452,-5037,5692,20;w1452,-5020,5622,20;w1452,-4971,5477,20;w1452,-4917,5514,;c4901,1;n1546;qo4901
qc4809;w1452,-4692,6706,;t4809;n1623
#LL2;#W+;c4809,1;w1452,-5031,6299,75;w1452,-4364,6631,75;w1452,-4094,6763,75;w1452,-3668,6470,75;w1452,-3483,6583,75;w1452,-3100,6810,75;w1452,-4321,7331,75;w1452,-4364,7568,75;w1452,-4960,7227,75;w1452,-4591,7369,;t4809;w1452,-4692,6706,;n1623;m1633;m1625;m1634;qo4809
#WL2;x60,0,
?DRUID;qo6844,5527;Z1450,
?!DRUID;qo6844,5527;w1452,-4742,6801,;F1636;n1449
qd1126;w1450,-2483,7881,30;w1450,-2417,7944,;t6844;a6845;n1674
qd1126;w1450,-2574,7797,;t6845;n478
qc5527;w1450,-2574,7797,;t5527;n478
qd1126;w1450,-2483,7881,30;w1450,-2417,7944,;a1185;t1185;n1674
?!MAGE;DBRD;w1450,-2489,7457,;F207;n1621
?MAGE;DBRD;z1457
?!MAGE;DBRD;w1438,989,8707,;t4901;n1281;qo4901
?!MAGE;DBRD;qd4901;w1438,989,8707,;a4902;n1281
?!MAGE;DBRD;w1438,969,8795,;z1457
DBRD;qd4507;w1457,2523,9583,10;w1457,2496,9634,;t4508;a4510;n1280
DBRD;w1457,2522,9939,;t4510;n797
?!MAGE;DBRD;qc3378;w1457,2533,9667,;t3378;n1620
?MAGE;#W+;DBRD;w1457,2627,9946,;z1438
?MAGE;DBRD;w1438,989,8707,;t4901;n1281;qo4901
?MAGE;DBRD;qd4901;w1438,989,8707,;a4902;n1281
?MAGE;DBRD;w1438,969,8795,;z1457
DBRD;w1457,2570,10173,;t4902;n1414
#WL3;DBRD
DBRD;qd3481;o10575,1,4022
#WL4;DBRD;z1455
DBRD;w1455,-857,-4841,;B409;n410
DBRD;qd3701;w1455,-1023,-4866,;a4341;n163
DBRD<!MAGE;qc4513;w1455,-1313,-4693,;t4513;n411
#W+;DBRD;s131
#LL4;DBRD;w1426,-504,-5596,;a4126;n412
DBRD;B413
#WL5;DBRD;F414
DBRD;w1428,-2743,-8372,;a4286;n415
DBRD;w1428,-2749,-8378,;a4241;n416
DBRD;w1428,-2769,-8399,;a4262;n417
DBRD;qd3481;w1428,-3051,-7647,;a4022;t4022;i10575,1;n418
DBRD;qa4022;w1428,-3051,-7647,;o10575,1,4022;a4022;t4022;n418
DBRD;qd4022;w1428,-3051,-7647,;a4024;n418
DBRD;w1428,-2175,-7498,;a4123;n419
#LL5;DBRD;w1428,-2202,-7460,;a4136;n420
DBRD;w1415,-1116,-7596,;a3801;t3801;a3802;n421
#LL3;DBRD;w1415,-1040,-7509,;a7848;n422
DBRD;qo4262;c4262,1;m423
DBRD;s1584
#WL6;DBRD;qo4286;c4286,1
DBRD;qo4341;t4341;a4342
DBRD;qd4341;a4342
DBRD;qd4341;c4342,1
DBRD;qd4341;t4342;a4361
DBRD;qo4241;t4241;a4242
DBRD;qd4241;a4242
#W+;DBRD
DBRD;qd4341;w1455,-1023,-4866,;t4361;a4362;n163
#WL7;DBRD;F414
DBRD;qc4286;w1428,-2743,-8372,;t4286;n415
DBRD;qo4242;w1428,-2749,-8378,;t4242;n416
DBRD;qc4262;w1428,-2769,-8399,;t4262;a4263;n417
#LL7;DBRD;qd4262;w1428,-2769,-8399,;a4263;n417
DBRD;s1584
#W+;DBRD
DBRD;qo4123;c4123,1
DBRD;qo3802;c3802,1
DBRD;qo4263;c4263,1
DBRD;qc3802;t3802
DBRD;qo4024;U11231;c4024,1
DBRD;qd4242;U11446;o11446,1,4264;a4264
DBRD;qo4264;t4264;a4282
DBRD;qd4264;a4282
DBRD;qo4282;c4282,1;c4282,2
DBRD;qd4264;t4282;a4322;a1
DBRD;qo4322;c4322,1
#W+;DBRD;qo4126;c4126,1
DBRD;qo4136;c4136,1
DBRD;qo4126;c4126,1
DBRD;qo7848;c7848,1
DBRD;qo4362;c4362,1
DBRD;qc4362;t4362;a4363;n424
DBRD;qd4362;a4363;n424
#LL6;#WL8;DBRD
DBRD;qo4363;w1455,-1023,-4866,;t4363;n163
#W+;DBRD
#LL8;DBRD;qc4126;w1426,-504,-5596,;t4126;n412
#WL9;DBRD;F414
DBRD;qc4286;w1428,-2743,-8372,;t4286;n415
DBRD;qc4322;w1428,-2749,-8378,;t4322;a6402;n416
DBRD;qd4322;w1428,-2749,-8378,;a6402;n416
DBRD;qc4263;w1428,-2769,-8399,;t4263;n417
DBRD;qc4024;w1428,-3051,-7647,;t4024;n418
DBRD;qc4123;w1428,-2175,-7498,;t4123;n419
#LL9;DBRD;qc4136;w1428,-2202,-7460,;t4136;n420
DBRD;qd4322;w1428,-2737,-8365,;f2;n425;Z1453,
#W+;DBRD;qd4322;w1453,434,-9042,5;w1453,444,-9050,;t6402;a6403;a1;n426;n427
DBRD;qd4322;w1453,360,-8450,-1;w1453,348,-8466,-1;c6403,1;n427
DBRD;qc6403;w1453,338,-8448,;t6403;a6501;n428
DBRD;qc7848;w1415,-1040,-7509,;t7848;n422
#WL10;z1448
w1450,-2492,7455,;F1443;n1621;Z1450,1
w1452,-4742,6801,;F1443;n1449;Z1452,1
?!MAGE;#s;#LL10;w1448,-1968,6728,70;w1448,-1968,6728,0;x60,0,;m1520;m1518;m1519
?!MAGE;w1450,-2492,7455,;F207;n1621;Z1450,1
?!MAGE;w1448,-1951,6204,;F207;n1444
?MAGE;#s;w1448,-1968,6728,;x60,0,;m1520;m1518;m1519
?MAGE;z1457
?!MAGE;w1438,989,8707,;t4901;n1281;qo4901
?!MAGE;qd4901;w1438,989,8707,;a4902;n1281
?!MAGE;w1438,969,8795,;z1457
?!MAGE;qc3378;w1457,2533,9667,;t3378;n1620
qd4507;w1457,2523,9583,10;w1457,2496,9634,;t4508;a4510;n1280
w1457,2522,9939,;t4510;n797;qo4510
?MAGE;w1457,2564,10179,;t4986;n581;qo4986
?MAGE;#W+;w1457,2627,9946,;z1438
?MAGE;w1438,989,8707,;t4901;n1281
?MAGE;qd4901;w1438,989,8707,;a4902;n1281
?MAGE;w1438,969,8795,;z1457
?!MAGE;w1457,2564,10179,;t4986;n581;qo4986
w1457,2570,10173,;t4902;n1414;qo4902]] },
    { "D", "21-23 Ashenvale/Stonetalon", 21, 23, "23-24 Wetlands", "", [[
=5,1,13
=5,15,5
D!WC;h;H}2
#o;#WL3;w1440,-299,2796,;s415
#o;n487;w1440,-411,2767,;t1023;a1025;S415,1
n482;w1440,-299,2796,;t1008;a1134
n487;w1440,-411,2767,;t1023;a1025
n490;w1440,-454,2682,;t1034
#s;#LL3
DWC;w1440,-2320,1334,50;w1413,-2340,1246,35;w1413,-2350,748,50;w1413,-2836,159,120;w1413,-3371,-109,120;w1413,-3770,-928,;s392
=5,59,2
?WARLOCK;DWC;w1413,-2374,-2245,;t1716;n587;a1738;a65602
=5,62,2
#WL4;DWC;c1486,1;qo1486
DWC;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,20;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,20;w1414,-2084,-784,20;w1414,-2121,-728,20;w1414,-2003,-657,;c959,1;qo959;m499
#LL4;DWC;w1414,-2205,-742,;Z1414,1
=5,67,5
#WL5;DWC;w1413,-3759,-902,;s392;qo6981,959
DWC;w1413,-3759,-902,;c6981,1;n502;qo6981
#LL5;DWC;w1413,-3770,-928,;t959;n496;qc959
=5,75,2
#WL6;DWC;w1414,-2040,-760,45;w1414,-2003,-831,20
=5,78,2
#LL6;DWC;t1486;w1414,-2037,-797,;n497;qc1486
DWC;h;Z1440,
w1440,-751,1917,;z1442
#WL7;qo1134;c1134,1;m504
n506;w1442,321,740,;t1070
#LL7;w1442,868,1618,;n511;a86574
=5,113,4
DWC<WARLOCK;n516;w1442,1466,2683,;P517;F200
?WARLOCK;D!WC;n516;w1442,1466,2683,;P517
=5,120,6
=5,127,2
=5,143,9
w1440,-1932,1922,;a98027;x{22,0,1
#W+;z1447
w1447,-3881,2719,;w1440,-2332,1927,0;w1440,-2396,2033,0;m525;P527;F200;n528
=5,155,8
?WARLOCK;#WL8;w1440,287,3170,;k;n166
=5,164,3
#LL8;w1440,-284,2829,;F210;n208
#QL3;w1439,543,6343,;n575;t4730;t4731;t4732;t4733;t4728
#o;w1448,578,6372,;t1138;qc1138;n576
w1439,472,6439,;n577;t4740;qc4740
#o;w1439,363,6435,;t995;n578;qc995
w1439,489,6507,;t731;n579;a741;qc731
#o;qd731;w1439,489,6507,;n579;a741
#o;qc98042;w1439,492,6581,;n534;t98042
?NightElf;#WL9;w1439,562,6343,;F207;n201
?!NightElf;#W+;w1439,797,6490,60
?!NightElf;w1439,769,6578,;z1438;Z1457,
#WL9;w1438,969,8795,;z1457
n585;w1438,2608,9642,;t741;a942;qo741
#o;qd741;n585;w1438,2608,9642,;a942
?PRIEST;w1457,2537,9654,;R;n586
?NightElf WARRIOR;w1457,2329,9909,;r2567;n580
?WARRIOR;w1457,2317,9992,;R;n582
DBFD;a1199;n196;w1457,2354,10069,;a1198;w1457,2352,10062,;n197
?DRUID;w1457,2564,10179,;t6125;R;n581;qo6125
?DRUID;w1457,2564,10179,;t5061;R;n581;qo5061
?DRUID;#o;w1457,2564,10179,;R;n581
?ROGUE;w1457,2601,10121,30;w1457,2547,10084,;R;n583
?HUNTER;w1457,2511,10178,;R;n584
#LL9;w1457,2627,9946,;z1438;Z1440,;Z1439,
#LL8;w1438,842,8641,;F210;n198;Z1437,
=5,168,14]] },
    { "D", "23-24 Wetlands", 23, 24, "24-27 Duskwood/Redridge/Stockades", "", [[
#o;#s;X166;X214;X2040;X167;X168
w1437,-741,-3683,;n227;a484
=6,7,2
?MAGE/PALADIN/SHAMAN;#WL1;w1437,-782,-3793,;f6;n167
?MAGE/PALADIN/SHAMAN;#o;w1455,-1115,-4599,;a968;t968;U5352;i5352,1;n211;Z1455,1
?MAGE/PALADIN/SHAMAN;DBFD;w1455,-1115,-4599,;U5352;a971;n211;Z1455,1
?MAGE/PALADIN/SHAMAN;#LL1;R;w1455,-1086,-4642,<SHAMAN;w1455,-928,-4615,<MAGE;w1455,-897,-4602,<PALADIN;n594<MAGE;n595<PALADIN;n596<SHAMAN
?MAGE;w1455,-915,-4607,;R;n597
?MAGE;w1455,-961,-4716,;V;o17031,3,;n799
?MAGE/PALADIN/SHAMAN;w1455,-1152,-4821,;F164;n165;Z1437,
#WL2;DSFK;z1421
w1437,-840,-3792,;n537;a288;a463
#WL3;w1437,-832,-3828,;n538;B539
=6,11,2
qo942;w1437,-838,-3814,;n540;t942;a943
#o;qd942;w1437,-838,-3814,;n540;a943
=6,14,2
=6,17,2
?skip;w1437,-880,-3768,;n226;a95647;x{24,0,1
w1437,-878,-3746,;n543;a470
?HUNTER;w1437,-844,-3763,;o3030,2000,;x{25,0,1;n542
?HUNTER;w1437,-844,-3763,;V;n542
#LL3;w1437,-820,-3691,25;w1437,-807,-3716,25;w1437,-828,-3724,25;w1437,-835,-3712,;V;n544
#W+;DSFK;w1437,-782,-3793,;f14;n167
#LL2;DSFK;w1424,594,-597,0;w1421,1562,-235,0;w1424,594,-597,100;w1421,1468,-287,100;w1421,1572,-231,;s209
DSFK;Z209,1
DSFK;w1437,-3032,-4314,;h;S150,0;S2103,0;S2104,0;Z1437,
?HUNTER;w1437,-863,-3586,;n545;a305
?!HUNTER HUNTER;#WL4;c484,1;m228
=6,22,2
?HUNTER;#WL5;qd942;c943,1;m549;m550;m551;m552
?HUNTER;#LL6;w1437,-1968,-3550,;n553;a294
?HUNTER;t305;w1437,-1999,-3590,;n554;a299;n241;w1437,-1994,-3592,
?HUNTER;qd942;w1437,-1997,-3587,;c943,2
?HUNTER;w1437,-1895,-3298,100
?HUNTER;#WL7;c470,1;qo470
?HUNTER;#LL8;w1437,-1316,-3526,70;w1437,-1341,-3669,70;w1437,-1399,-3587,70;w1437,-1473,-3463,70;w1437,-1539,-3377,70;w1437,-1688,-3306,70;w1437,-1332,-3543,;c294,1;m549;c294,2;m550
?HUNTER;#LL7;w1437,-1929,-3358,45;w1437,-1968,-3550,;t294;a295;n553
?HUNTER;#WL9;c299,1;c299,2;c299,3;c299,4
?HUNTER;w1437,-1839,-3362,60;w1437,-1831,-3508,60;w1437,-1661,-3485,60;w1437,-1809,-3466,;c295,1;m551;c295,2;m552
?HUNTER;w1437,-1968,-3550,;t295;a296;n553
?HUNTER;#LL9;w1437,-1689,-3513,30;w1437,-1765,-3567,;c296,1;m555
?HUNTER;w1437,-1809,-3575,40;w1437,-1867,-3500,40;w1437,-1790,-3439,40;w1437,-1833,-3367,40;w1437,-1904,-3310,;c299,1;c299,2;c299,3;c299,4
?HUNTER;#LL5;t296;t1;w1437,-1968,-3550,;n553
?HUNTER;t299;w1437,-1994,-3592,;n241
?HUNTER;#W+;#o;U3493;i3493,1;e
=6,25,2
w1437,-2721,-3261,;n229;t463;a276
#o;#LL10;#WL11;w1437,-2914,-3663,120;w1437,-2563,-3879,25;i3397,{6;qo484
#WL11;#QL10;w1437,-2645,-3918,100;w1437,-2563,-3879,25
#l;#LL11;w1437,-2403,-3866,40;w1437,-2404,-3867,40;w1437,-2285,-3836,40;c98282,1;m559;m560
w1437,-3033,-3899,60;w1437,-2968,-4059,60;w1437,-2936,-4162,60;w1437,-2968,-4059,;c276,1;m230;c276,2;m231;qo276
#LL4;w1437,-2721,-3261,;n229;t276;a277
w1437,-2590,-3286,55;w1437,-2809,-3548,55;w1437,-2958,-3840,55;w1437,-3036,-4138,;c484,1;m228
?SHAMAN;#WL12;w1437,-2601,-4087,15;w1437,-2414,-4089,20;w1437,-2386,-4008,20;w1437,-2474,-4091,20;w1437,-2464,-4319,20;w1437,-2489,-4425,20;w1437,-2678,-4452,20;w1432,-2691,-4511,20;w1432,-2700,-4687,30;w1432,-3146,-4838,40
?SHAMAN;qo94494;w1432,-3146,-4838,;n598;t94494;a94495
?SHAMAN;#LL12;w1432,-3146,-4838,;n598;a94495
?SHAMAN;#LL13;#WL14;w1432,-2698,-4646,15;w1437,-2654,-4448,15;w1437,-2480,-4422,15;w1437,-2464,-4281,15;w1437,-2420,-4092,15;w1437,-2630,-4086,15
?SHAMAN;#WL14;#QL13;w1437,-3086,-4196,10;w1437,-3103,-4213,12;w1437,-3098,-4243,7
?SHAMAN;#LL14;w1437,-3109,-4258,;n599;t94495;a94497
=6,43,3
#LL15;#WL16;h;H}2
?HUNTER;#o;qc942;w1437,-838,-3814,;n540;t943;S2104,1
#o;#WL16;#QL15;s2104;S150,0
=6,48,2
?HUNTER;#o;qc942;w1437,-838,-3814,;n540;t943
w1437,-735,-3761,;t279;n536
qc484;w1437,-741,-3683,;t484;n227
?!MAGE;#LL16;w1437,-782,-3793,-1;w1432,-2930,-5425,-1;f6;n167;n310
#o;#s;#LL17;a968;U5352;i5352,1
?MAGE;z1455
?PALADIN/PRIEST/MAGE;w1455,-913,-4626,<PRIEST;w1455,-928,-4615,<MAGE;w1455,-897,-4602,<PALADIN;R;n603<PRIEST;n594<MAGE;n595<PALADIN
?SHAMAN;w1455,-1086,-4642,;n596;R
?WARLOCK;w1455,-1118,-4615,15;w1455,-1112,-4599,;R;n800
#o;w1455,-1115,-4599,;U5352;a968;t968;n211;i5352,1
DBFD;w1455,-1115,-4599,;U5352;a971;n211
w1455,-1250,-4793,;V;n562
?HUNTER/WARRIOR;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;R;n600<HUNTER;n601<WARRIOR
?WARRIOR/HUNTER;w1455,-1197,-5041,;r197;r199<NightElf WARRIOR;r266<HUNTER;n561
?!MAGE;w1455,-1319,-4840,10;z1453
?MAGE;z1453]] },
    { "D", "24-27 Duskwood/Redridge/Stockades", 24, 27, "27-29 Wetlands/Excavation Site", "", [[
?!MAGE HUNTER;#QL1;w1453,639,-8342,;V;n604
?PALADIN;#W+;w1453,810,-8579,20
?PALADIN;w1453,846,-8546,;U6776;o6776,1,1649;a1649;n691
?PALADIN;w1453,846,-8546,;t1649;a1650;n691
=7,16,2
#LL2
=7,20,2
?MAGE;#W+;w1453,626,-8863,;V;o17031,3,;n611
w1453,660,-8815,;o4371,1,174;o1015,10,90;o2251,6,93;n612
w1453,660,-8815,;o4371,1,174;o1015,10,90;o2251,6,93;n612
w1453,660,-8815,;o1015,10,90;o2251,6,93;n612
w1453,660,-8815,;o1015,10,90;o2251,6,93;n612
#LL3
#LL4;#WL5;w1453,484,-8832,;F176;n184;x{25,0,1
#WL5;#QL4;s42;x{25,0,1
#W+;l24;w1453,484,-8832,;F179;n184
=7,32,13
w1431,-1109,-10577,;a377;n214
=7,45,37
?ROGUE;#LL20;w1436,619,-11033,;t2360;a2359;n645
?ROGUE;#l;#LL19;w1436,515,-11115,0;w1436,531,-11167,0;w1436,581,-11105,0;w1436,515,-11115,30;w1436,531,-11167,30;w1436,581,-11105,30;c2359,2;m646
=7,86,5
w1436,1707,-10583,;a79008
#LL18;w1436,1564,-10957,;t67;a68
?ROGUE/HUNTER/WARRIOR/DRUID;w1436,1495,-10958,;V;n649
=7,109,33
#WL30;w1431,-1259,-10514,;F176;n215;l25
w1433,-2298,-9284,;n659;a20;l25
qd89;n660;w1433,-2268,-9280,;a98386;l25
w1433,-2045,-9246,;n661;a34;l25
=7,149,4
w1433,-2173,-9261,;n665;a127;a150;l25
#WL31;qo98386;c98386,1;m666;c98386,2
#W+;w1433,-2795,-9325,0;o1468,8,150;c127,1;m667;m668;qo150;qo127
#LL32;w1433,-2912,-9205,;c20,1;qo20;m669;m670
#LL31;w1433,-2795,-9325,;o1468,8,150;c127,1;m667;m668;qo150;qo127
#l;qo98386;w1433,-2690,-9117,45;w1433,-2801,-9167,45;w1433,-2786,-9251,45;w1433,-2688,-9200,45;c98386,1;m666;c98386,2
w1433,-2298,-9284,;n659;t20;qc20
n660;w1433,-2268,-9280,;t98386;qc98386
#o;w1433,-2240,-9247,;n225;a95772
=7,181,2
w1433,-2141,-9249,;a386;n212
?HUNTER;w1433,-2216,-9216,;n664;a91;l25
#LL30;w1433,-2235,-9435,;F213;n180;Z1433,1
#WL33;qa90;o1015,10,90;m615;m616;m631;m632;m639
=7,192,2
#WL34;m630
#LL35;#WL36;w1431,-781,-10789,0;m614;U281143;a96137
#WL36;#QL35;qo96137;c96137,1;m631;c96137,2;m632
#LL37;#WL38;U281145;a79363;m682
#WL38;#QL37;qo79363;c79363,1;m683;c79363,2;m684
#LL38;w1431,-513,-11115,;t95;a230
w1431,-385,-10923,;t245;qc245;n633
#WL34;w1431,-263,-10899,0;w1431,7,-10807,0;w1431,391,-10811,0;m634;U281142;a96138
X245
#LL36
#W+;c101,2;m643
#LL34;w1431,74,-10283,;t157;n638;a158
w1431,623,-10330,;t230;n640;a262
#W+;s87;qo69
?WARRIOR;w1429,109,-9462,;R;n1683
?PALADIN;w1429,109,-9468,;R;n1684
?HUNTER;w1429,107,-9472,;R;n1685
w1429,16,-9463,;t69;a70;n685
?WARLOCK;w1429,-5,-9473,;R;n1686
#W+;w1429,13,-9480,9
?PRIEST;w1429,33,-9461,;R;n1687
?ROGUE;w1429,13,-9466,;R;n1688
w1429,-2,-9463,;c70,1
?!MAGE;#LL39;#WL40;z1453
?MAGE;#LL39;#W+;w1453,802,-8999,;z1453
?MAGE;w1453,885,-9006,;R;n686;n687
w1453,450,-8634,40;w1453,423,-8650,40;w1453,395,-8688,40;w1453,407,-8706,40;w1453,450,-8634,40;w1453,423,-8650,40;w1453,395,-8688,40;w1453,407,-8706,;a388;m216
w1453,811,-8810,10;w1453,828,-8800,;a387;t389;a391;n193
w1453,811,-8810,10;w1453,828,-8800,;a387;n193
w1453,845,-8766,;Z1453,1
#s;#LL41;c387,1;c387,2;c387,3;c388,1
#s;#LL42;c386,1;m217;c377,1;m218
#LL43;c391,1;o4306,3,2746;qo391;m219
#QL42;w1453,828,-8800,;t387;t391;a392;n193;qd389
w1453,828,-8800,;t387;n193
w1453,984,-8834,;t70;n689;a72
#LL40;w1453,985,-8830,;t72;a74
=7,224,5
w1453,720,-8550,;t392;a393;n192;qd389
?HUNTER;w1453,553,-8416,;R;n694
qc388;w1453,450,-8634,40;w1453,423,-8650,40;w1453,395,-8688,40;w1453,407,-8706,40;w1453,450,-8634,40;w1453,423,-8650,40;w1453,395,-8688,40;w1453,407,-8706,;t388;m216
=7,230,2
#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5;qd389
w1453,362,-8815,;t393;a350;n181;qd389
w1453,559,-8853,8;w1453,576,-8854,;t350;a2745;n220;qd389
#W+;w1453,435,-8523,15;w1453,413,-8472,20;qd391
w1453,451,-8408,;t2745;a2746;n221;qd391
#W+;w1429,411,-9094,50;qd391
c2746,2;w1429,357,-9263,;c2746,1;qd391
#W+;w1453,435,-8523,15;w1453,413,-8472,20;qd391
w1453,451,-8408,;t2746;a434;a1;n221;qd391
w1453,467,-8405,;c434,1;m222;c434,2;m223;c434,3;qd391
w1453,559,-8853,8;w1453,576,-8854,;t434;a394;n220;qd391
#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5;qd391
w1453,362,-8815,;t394;a395;n181;qd391
w1453,720,-8550,;t395;a396;n192;qd391
?SHAMAN;#WL44;w1453,559,-8383,25;w1453,521,-8351,;z1455
?SHAMAN;w1455,-1086,-4642,;n596;R;r8046
?SHAMAN;#LL44;w1455,-1086,-4642,;n596;R;r8190;x{26,0,1
?SHAMAN;w1455,-1330,-4844,5;z1453;Z1439,;Z1440,
#W+;w1453,435,-8523,20;qd391
w1453,331,-8438,;t396;n224;qd391
?MAGE;#W+;w1453,626,-8863,;V;o17031,2,;n611
#WL45;w1453,484,-8832,;f12;n184
=7,234,10
#LL46
qc377;w1431,-1109,-10577,;t377;n214
#LL45;w1431,-1158,-10517,;t158;n699;a156;t266;a453
=7,247,2
#WL47;qa90;o1015,10,90;m615;m616;m631;m632;m639
=7,250,6
#WL48;o2794,1,337
#LL49;#WL50;m700;U281147;a79362
#o;#W+;#QL49;qo79362;c79362,1
=7,259,2
#LL47;w1431,623,-10330,;t268;a323;n640
=7,262,2
#LL50;w1431,623,-10330,;t323;n640;a269
#o;qo79362;w1431,214,-10522,80;w1431,283,-10563,70;w1431,426,-10561,70;w1431,411,-10487,70;w1431,339,-10576,70;w1431,236,-10561,70;w1431,194,-10475,70;w1431,261,-10564,;c79362,1;m701;m707
#WL51;h
#W+;F213
#LL51;w1431,-1158,-10517,;t156;a159;n699
=7,269,4
#WL52;w1431,-1259,-10514,;F176;n215;Z1433,
#s;B708;l27
w1433,-2255,-9413,;n658;a128;l27
?HUNTER/WARLOCK;O;w1433,-2298,-9284,;n659;a19;qd20;l27
G;w1433,-2298,-9284,;n659;a19;a115;qd20;l27
?!HUNTER;w1433,-2244,-9260,;n709;a126;qd124;l27
G;w1433,-2214,-9244,;a169;l27
w1433,-2216,-9216,;n664;a91;l27
w1433,-2152,-9247,;a180;l27
#o;qc386;w1433,-2141,-9249,;t386;n212
w1433,-2045,-9246,;n661;a34;l27
w1433,-1911,-9289,;c34,1;m662;qo34
w1433,-2045,-9246,;n661;t34;qc34
w1433,-2087,-9016,80;w1433,-2170,-8890,;c126,1;m710;qo126
#WL53;w1433,-3311,-9111,;c180,1;qo180;m673
#s;#LL54;w1433,-3405,-9253,;t94;qo94;Z1433,1
G;w1433,-3405,-9253,;a248;qd94
#LL53;w1433,-3210,-9177,60;w1433,-3309,-9106,60;w1433,-3322,-9245,60;w1433,-3256,-9187,60;w1433,-3254,-9101,;c91,1;m674;m675;m676;m677;m678;m679;qo91
#LL55;w1433,-3311,-9111,;c180,1;qo180;m673
?SHAMAN;#LL56;qo94499;w1433,-3121,-9485,;U265747;c94499,1
#WL57;G3;c115,1;m711;qo115
#W+;G3;w1433,-3121,-9372,;c19,1;m712;qo19
#LL57;G5;w1433,-3082,-9383,;c169,1;m713;qo169
#W+;c115,1;m711;qo115
G3;w1433,-3121,-9372,;c19,1;m712;qo19
G3;w1433,-3018,-9390,;c115,1;m711;qo115
?HUNTER/WARLOCK;#QL54;O;w1433,-3121,-9372,;c19,1;m712;qo19
G3;w1433,-2944,-9297,;t248;qo248
#W+;w1433,-2446,-8787,40;w1433,-2306,-8679,20
#QL54;w1433,-2198,-8766,;c128,1;qo128;m714
#s;w1428,-2555,-8505,90;w1428,-2202,-7460,;l27;V;n420
w1433,-2187,-8757,;a219;n680;l27
w1433,-2296,-9277,;c219,1;qo219;n680
w1433,-2298,-9284,;n659;t19;qc19
w1433,-2298,-9284,;n659;t115;qc115
w1433,-2298,-9284,;n659;t219;qc219
w1433,-2243,-9259,;n709;t126;qc126
w1433,-2216,-9216,;t91;qc91;n664
w1433,-2222,-9219,;t169;n681;qc169
w1433,-2222,-9219,;t180;qc180;n681
#LL58;w1433,-2255,-9413,;n658;t128;qc128
=7,314,2
#LL52;w1433,-2235,-9435,;f2;n180;Z1453,]] },
    { "D", "27-29 Wetlands/Excavation Site", 27, 29, "29-30 Ashenvale", "", [[
=8,2,6
=8,9,12
=8,22,3
#WL1;DBFD;s2797
DBFD;w1437,-578,-3723,;z1439;Z1440,
#o;DBFD;qo3765;w1439,431,6454,;t3765;n199
DBFD;w1439,431,6454,;a1275;n199
DBFD;w1439,562,6343,;F200;n201;Z1440,
DBFD;w1414,915,4157,100
#W+;DBFD;c1275,1;m202;m203;m204;m205;qo1275
#LL1;DBFD;w1414,742,4248,;s2797
#WL2;DBFD;c1275,1;qo1275
#s;#LL3;DBFD;c971,1;qo971
#LL4;DBFD;t1198;a1200
#WL2;#QL3;DBFD;c1199,1;qo1199
#LL2;#QL3;DBFD;c1200,1;qo1200
DBFD;c1199,1;qo1199
#LL5;DBFD;c1275,1;qo1275
#o;DBFD;n206;Z1440,;Z1438,;Z1457,
#WL6;DBFD;w1440,-284,2829,;F207;n208;Z1438,;Z1457,
#s;#LL7;DBFD;t1199;w1457,2354,10069,;n196;qc1199
DBFD;t1200;w1457,2344,10066,;n209;qc1200
#LL6;#QL7;DBFD;w1457,2627,9946,;z1438;Z1439,;Z1440,;S2797,0
#W+;DBFD;w1440,-284,2829,-1;w1438,842,8641,-1;F210;Z1439,;n208;n198
DBFD;w1439,431,6454,;t1275;n199;qc1275
?!MAGE;DBFD;w1439,817,6425,;z1437
?!MAGE;#W+;w1453,559,-8383,25;w1453,521,-8351,;z1455
?MAGE;#W+;z1455;i17031,1
w1455,-1263,-4835,;n246;t2923
=8,29,6
w1437,-881,-3769,;n226;a95647
=8,36,2
qd279;w1437,-735,-3761,;a281;n536
qd484;w1437,-741,-3683,;a471;n227
=8,40,12
#WL8;w1437,-1663,-3002,0;w1437,-1953,-2964,0;w1437,-2168,-3063,0;c277,1;qo277;m232;m233;m234;m235;m236;m237
#LL8;w1437,-2220,-2854,;c470,1;qo470;m725;m726;m727
#W+;w1437,-1663,-3002,0;w1437,-1953,-2964,0;w1437,-2168,-3063,0;c277,1;qo277;m232;m233;m234;m235;m236;m237
#WL9;w1437,-2169,-3295,80
=8,56,2
#LL9;w1437,-2168,-3297,50;w1437,-2078,-3415,50;w1437,-2260,-3368,;c464,1;m728;m729;m730;m731;m732;m733
=8,59,4
?HUNTER;#s;#LL10;qd942;c943,1;m549;m550
w1437,-1663,-3002,80;w1437,-1953,-2964,80;w1437,-2168,-3063,;c277,1;qo277;m232;m233;m234;m235;m236;m237
#QL8;qc277;w1437,-2721,-3261,;t277;n229;a275
=8,66,11
=8,78,5
#o;w1437,-743,-3684,;a98815;qd484;n227
=8,83,3
?!HUNTER;#s;#l;#LL11;Ww1437,-1839,-3362,60;Ww1437,-1831,-3508,60;Ww1437,-1661,-3485,60;Ww1437,-1809,-3466,60;qd942;c943,1;m549;m550;m551;m552
=8,87,3
?!HUNTER;#WL12;c299,1;c299,2;c299,3;c299,4
=8,91,4
?!HUNTER;#LL12;w1437,-1689,-3513,30;w1437,-1765,-3567,;c296,1;m555
=8,96,2
?!HUNTER;#QL11;t296;n553;w1437,-1968,-3550,;t299;n241;w1437,-1994,-3592,
=8,99,4
#LL13;w1437,-1051,-2785,25;w1437,-1028,-2798,;c290,1;m735
=8,104,2
#WL14;w1437,-1531,-3173,80;w1437,-2077,-3052,80;w1437,-2317,-2964,80;w1437,-2408,-3173,80;w1437,-2656,-3190,80;w1437,-1531,-3173,0;w1437,-2077,-3052,0;w1437,-2317,-2964,0;w1437,-2408,-3173,0;w1437,-2656,-3190,0;w1437,-1246,-2940,0;c275,1;m238;qo275;S118,0
?HUNTER;#s;#l;#LL15;Ww1437,-1839,-3362,60;Ww1437,-1831,-3508,60;Ww1437,-1661,-3485,60;Ww1437,-1809,-3466,60;qd942;c943,1;m549;m550;m551;m552
=8,108,4
?HUNTER;#LL14;#QL15;O;w1437,-2352,-3444,;t465;a474<HUNTER/WARLOCK/MAGE
?HUNTER;#LL14;#QL15;G;w1437,-2352,-3444,;t465;a474
=8,114,4
w1437,-2721,-3261,;t275;a95646;a98283;n229;qc275
qd275;w1437,-2721,-3261,;a95646;n229
G;w1437,-2721,-3261,;a98283;n229;qd275
#l;#LL16;#WL17;qo98072;c98072,1;m737;m738;m739;m740
#l;qo98283;G;w1437,-2950,-3179,70;w1437,-2891,-3058,70;w1437,-2777,-2940,70;c98283,1;m741
#LL17;#WL18;w1437,-3261,-3103,20
#s;#l;#LL19;Ww1437,-3276,-2945,60;Ww1437,-3179,-2996,60;Ww1437,-3137,-3190,60;Ww1437,-3261,-3103,60;c98245,1;m742;m743;c98246,1
=8,125,3
#LL18;#QL19;G;qc98283;w1437,-2721,-3261,;t98283;n229
#LL18;#QL19;w1437,-2431,-3309,;n557;t98246
=8,130,5
w1437,-2545,-3948,0;w1437,-2373,-3704,20;w1437,-2545,-3948,30
qo98815;c98815,1
qo95646;c95646,1
t95772;a95795;n239
t95647;a95809;n240
U270865;o270865,1,;a95810
#WL20;z1437;Z1417,
qc95646;w1437,-2721,-3261,;t95646;n229
#WL21;s118
#o;qo95810;t95810;a98824;w1437,-1994,-3592,;n241;i270865,1
#o;#LL21;qd95810;a98824;w1437,-1994,-3592,;n241
=8,140,19
=8,160,2
#WL20;w1417,-2757,-2303,30
w1417,-2623,-2247,;c633,1
#LL20;w1437,-2453,-2650,;t633;a634;n749
=8,165,3
#WL22;m194;m762;Z1417,1
#WL23;m763;o3668,1,
w1417,-1577,-830,150;w1424,-556,-854,15;w1424,-600,-852,;t647;n764;Z1417,1
#o;#LL22;w1424,-556,-854,15;w1424,-600,-852,;t647;n764
?HUNTER;w1424,-547,-854,;n765
#LL23;w1424,-512,-715,;p14;n168
?HUNTER;w1424,-745,-748,;r17264;m766
?HUNTER;#LL24;w1424,-547,-854,;n765
?SHAMAN;#WL25;qo94500;w1424,-552,-1087,;z1439;x{29,.8,1
?SHAMAN;#WL25;qo94500;w1442,1466,2683,;F200;n516;x{29,.8,1
?SHAMAN;#LL25;qo94500;w1440,-270,2836,;c94500,1;U265772;x{29,.8,1
#LL26;h
#o;w1424,-512,-715,;F164;n168;Z1424,1
=8,183,6
qo95809;w1437,-880,-3770,;n226;t95809
=8,190,2
w1437,-827,-3818,;t324;a322;n717;qd270
w1437,-718,-3687,;n718;t98208;a98209
w1437,-743,-3684,;t98815;qc98815;n227
=8,200,7]] },
    { "D", "29-30 Ashenvale", 29, 30, "30-32 Duskwood/Gnomeregan", "", [[
#o;l29
=9,3,5
=9,9,83]] },
    { "D", "30-32 Duskwood/Gnomeregan", 30, 32, "32-33 Hillsbrad/Arathi/Dalaran", "", [[
?!MAGE;w1437,-782,-3793,;f6;n167;Z1455,
#o;X474;X88756;X303;X304;X98293;X98291;X98297;X98216;X277
#o;X98815;X95646;X95647;X95772
=10,3,4
?MAGE/SHAMAN;DBFD;w1455,-1115,-4599,;t971;n211;qc971
#o;qo98824;w1455,-1266,-4667,;t98824;n242
?!MAGE !SHAMAN;DBFD;w1455,-1115,-4599,;t971;n211;qc971
=10,8,8
?SHAMAN;#WL1;n243;w1455,-1152,-4821,;f16;x{30,0,1
?SHAMAN;#WL1;w1417,-3037,-840,20;w1417,-3041,-782,20
?SHAMAN;#LL1;w1417,-3020,-795,;n807;t94789;x{30,0,1
?SHAMAN;w1417,-2513,-1239,;F608;n761;Z1417,1;x{30,0,1
?!MAGE;#WL2;w1455,-1330,-4844,5;s2257;Z1417,<SHAMAN
?MAGE;#WL2;w1455,-1330,-4844,5;z1453
#LL3;w1453,685,-8387,;t322;a325;n808;qd324
#s;#LL2;w1453,849,-8523,;t293;n281;qo293
=10,24,4
#QL2;w1453,328,-8507,;t1274;a1241;n811
w1453,384,-8346,;t337;a538;U2794;i2794,1;n716
?HUNTER;#WL4;w1453,553,-8416,0;R;n694
=10,31,12
#LL4;w1453,484,-8832,-1;w1436,1037,-10628,-1<SHAMAN;F213;n184;n177<SHAMAN;Z1431,
#o;DBFD;X1275;X1199;X1198;X971
=10,44,104
#W+;w1431,-1259,-10514,;F176;n215
qo95795;w1433,-2240,-9247,;n225;t95795
w1433,-2235,-9435,;f2;n180;Z1433,1
=10,151,3
?MAGE;w1453,877,-9011,;n262;a92489
=10,154,17
?!MAGE;w1453,877,-9011,;n262;a92489
=10,171,6
w1453,1180,-8724,;n263;a92456
=10,177,15
w1453,635,-8391,;a2928;n182
=10,192,2
#W+;w1426,610,-5161,0
#WL21;w1426,610,-5161,0;S133,0;S721,2
a2927;n245;w1455,-1261,-4836,;t2923;a2922;n246;w1455,-1263,-4835,;a2929;n247;w1455,-1257,-4828,;a2930;n248;w1455,-1266,-4823,;a2924;n249;w1455,-1251,-4812,
#W+;w1426,-833,-5023,;z1426
w1426,-464,-5474,10;w1426,-458,-5498,;t2927;a2926;n250
n251;w1426,-531,-5602,;B252
#LL21;#W+;w1426,603,-5183,0;w1426,603,-5183,30;w1415,716,-5161,45
w1415,723,-5067,50;w1415,818,-5055,50;w1415,730,-4957,50;w1415,723,-5067,;U9283;c2926,1;m253;m254;qo2926
#W+;w1426,-464,-5474,40;qo2926
w1426,-464,-5474,10;w1426,-458,-5498,;t2926;n250;qc2926
w1426,-458,-5498,;a2962;n250;qd2926
#W+;w1426,603,-5183,0;w1426,603,-5183,30;w1415,716,-5161,45;qo2962
w1415,734,-4997,70;w1415,829,-4926,;o9279,1,2930;c2922,1;m255;qo2922
w1415,723,-5067,50;w1415,818,-5055,50;w1415,730,-4957,50;w1415,723,-5067,;o9279,1,;qo2930
w1415,736,-4945,-1;w1415,719,-4947,-1;w1415,723,-4894,-1;w1415,713,-4894,-1;o9280,1,2930;qo2930
w1415,804,-5055,40;w1415,941,-5161,;s721
#WL22;c2928,1;qo2928
o9282,1,2930;qo2930
a2904;m256
c2904,1;qo2904
U9364;c2962,1;m257;m258;qo2962
#WL22;c2924,1;qo2924
o9281,1,2930;qo2930;m259
c2930,1;qo2930
#LL22;c2929,1;qo2929
#WL23;c2924,1;qo2924
#WL23;c2928,1;qo2928
a2945;o9326,1,2945;i9326,1;U9326
t2945;i9326,1
a2947;qd2945
h;Z1426,;Z1455,
w1426,-464,-5474,10;w1426,-458,-5498,;t2962;n250;qc2962
#WL24;w1426,-541,-5242,40;w1426,-670,-5216,20;w1455,-831,-5029,40;z1455
qo2947;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o2842,1,2948;o1206,1,2948;o3719,1,565;o2997,1,565;o4278,4,627;n856;n857;n858
qn2947;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3719,1,565;o2997,1,565;o4278,4,627;n856;n857;n858
qo2947;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o2842,1,2948;o1206,1,2948;o3719,1,565;o2997,1,565;o4278,4,627;n856;n857;n858
qn2947;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3719,1,565;o2997,1,565;o4278,4,627;n856;n857;n858
w1455,-998,-4590,;t2947;a2948;n260;qo2947
w1455,-998,-4590,;o2842,1,2948;o1206,1,2948;t2948;n260;qo2948
#o;qd2948;w1455,-1250,-4662,25;w1455,-1266,-4681,;a1453;n855
#LL24;t2922;t1;n246;w1455,-1263,-4835,;t2929;t1;n247;w1455,-1257,-4828,;t2930;t1;n248;w1455,-1266,-4823,;t2924;t1;n249;w1455,-1251,-4812,
w1455,-1250,-4662,25;w1455,-1266,-4681,;a1453;n855
=10,197,2
#LL25;w1455,-1152,-4821,-1;w1432,-2930,-5425,-1<SHAMAN;F164;n165;n310<SHAMAN;Z1437,
#o;X391;X388;X387;X377;X386;X378;X2948;X2922;X2929;X2930;X2924]] },
    { "D", "32-33 Hillsbrad/Arathi/Dalaran", 32, 33, "33-34 Thousand Needles", "", [[
=11,1,15
w1424,-571,-857,;B866;n867
w1424,-480,-883,;n264;a92432
=11,19,10
#LL4;w1424,-499,-774,;o3713,4,1218;o2321,1,;n876;i3719,1;i2997,1
#LL4;w1424,-499,-774,;o3713,4,1218;n876;i3719,{1;i2997,{1
=11,31,2
#LL5;#WL6;qo689;w1424,-388,-267,40
=11,34,2
#LL6;qo565;w1424,-353,-165,50;w1424,-281,-300,50;w1424,-357,-234,;w1416,-381,287,0;w1416,-241,182,0;w1416,-90,514,0;c565,4;m879;m880;m881;m882;i3719,1;i2997,1
#WL7;w1416,283,-88,70;w1416,467,-44,70;w1421,594,341,50
w1421,568,403,;n265;t92432;a92458;a92457
#LL7;w1416,526,378,5
#WL8;qo92457;c92457,1;c92457,2;c92457,3
#WL9;qo92456;c92456,1
#WL9;qo92489;c92489,1;m266
#LL9;qo92458;c92458,1
#o;#W+;qo92456;c92456,1
#o;qo92489;c92489,1;m266
#o;qo92456;c92456,1
#WL8;z1421
qc92458;w1421,568,403,;n265;t92458
#LL8;qc92457;w1421,568,403,;n265;t92457
w1416,40,-17,20;w1416,-36,12,50;S1677,0
#WL10;w1416,-82,-79,0;c564,1;m883;c564,2;m884
=11,39,2
#LL10;w1416,-849,232,90;w1416,-561,-31,90;w1416,-849,232,;w1416,-561,-31,0;c505,1;m279;c505,2;m280
w1416,-561,62,65;w1416,-450,37,65;w1416,-296,-133,65;w1416,-303,-200,65;w1416,-159,-56,65;w1416,-76,-88,65;w1416,-303,-200,;c564,1;m883;c564,2;m884
=11,44,3
#WL11;w1422,-1429,928,;f14;n887
=11,48,3
#LL11;w1424,-552,-818,;t511;a514;n863
=11,52,3
#LL12;w1424,-512,-715,;F394;n168;Z1417,
=11,56,3
#WL13;w1417,-1791,-1560,15;w1417,-1722,-1580,15;w1417,-1722,-1535,35;w1417,-1837,-1545,;o16084,1,;o16112,1,;o16113,1,;n891
?!HUNTER HUNTER;#WL14;w1417,-3051,-1597,;w1424,-844,-31,0;c658,1;m194
#LL13;w1417,-2064,-916,50;w1417,-1960,-870,50;w1417,-1999,-742,50;w1417,-2086,-832,50;w1417,-1987,-841,;c681,1;m892;c681,2;m893
=11,62,4
#LL14;w1417,-2517,-1274,;t681;n760
?HUNTER;#LL15;w1417,-2364,-1281,0;w1417,-2371,-1540,0;w1417,-2631,-1338,0;w1417,-2364,-1281,40;w1417,-2371,-1540,40;w1417,-2631,-1338,40;w1417,-2595,-1540,;r17265;m895
=11,68,5]] },
    { "D", "33-34 Thousand Needles", 33, 34, "34-35 Stranglethorn Vale I", "", [[
=12,1,32
DRFK;w1444,-788,-4524,;t1100;a1101;n268
w1444,-788,-4524,;t1059;n268;qo1059
#W+;DRFK;w1441,-912,-4942,0;w1441,-918,-5090,0;w1441,-1017,-5095,0;w1441,-1202,-5188,0;z1413;m269;m270;m271
DRFK;w1413,-1781,-4480,0;w1413,-1781,-4480,40;w1414,-1656,-4457,;s491
DRFK;c1101,1;qo1101
DRFK;a1142;n272;a1144;n273
#W+;DRFK;c1142,1;qo1142
DRFK;c1144,1;qo1144
#W+;DRFK;c1142,1;qo1142
DRFK;t1144;n273;qc1144
DRFK;c1142,1;qo1142
DRFK;z1441;Z1413,;Z1446,
DRFK;w1444,-788,-4524,;t1101;n268;qc1101
#WL9;DRFK;qc1142
#LL10;qo1135;w1441,-1011,-4970,40;w1441,-912,-4942,50;w1441,-918,-5090,50;w1441,-1017,-5095,50;w1441,-1202,-5188,50;w1441,-920,-5011,;c1135,1;m269;m270;m271
#LL11
=12,36,5
#LL9;w1441,-4025,-6253,;a1175;n914
=12,42,23
?!WARLOCK;w1445,-4517,-3829,;f80;n896;DWC
?!WARLOCK;#s;#WL18;D!WC;c1177,1;m931;m932;m933;m934;m935;m936;m937
?!WARLOCK;#LL18;w1445,-3823,-2355,80;w1413,-3729,-835,;z1413;D!WC
=12,67,13]] },
    { "D", "34-35 Stranglethorn Vale I", 34, 35, "35-36 Desolace", "", [[
=13,1,82
?MAGE;qc92489;w1453,877,-9011,;n262;t92489
?MAGE;qc92456;w1453,1180,-8724,;n263;t92456
=13,83,7
?!MAGE;qc92489;w1453,877,-9011,;n262;t92489
?!MAGE;qc92456;w1453,1180,-8724,;n263;t92456
=13,90,10
w1453,635,-8391,;t2928;n182;qc2928
=13,101,2
w1455,-1250,-4662,25;w1455,-1266,-4681,;a1453;n855
=13,104,10]] },
    { "D", "35-36 Desolace", 35, 36, "36-38 Stranglethorn Vale II", "", [[
=15,1,15
#o;X92457;X92456;X92458;X92489
=15,16,6
w1443,1246,98,;a1437;n975
w1443,1326,136,;P331;n354
w1443,1254,256,;B976;n332
?HUNTER;w1443,1239,248,;V;n977
DSM;w1443,1243,215,;a261;n275
#LL2;w1443,1257,164,;t1453;a1458;a1454;n978
w1443,1233,126,;a1387;n979;w1443,1233,126,;a1382;n980;w1443,1236,124,
=15,28,13
DSM;w1443,1343,-2005,70;w1443,1356,-2297,70;w1443,1540,-2229,70;w1443,1356,-2297,;c261,1;m276
=15,42,3
DSM;w1443,1243,215,;t261;a1052;n275
w1443,1257,164,;t1455;a1456;n978
#o;qc1459;w1443,1257,164,;t1459;n978
qc1387;w1443,1233,126,;t1387;n979
=15,47,43
h;H}2
#o;k;n166;S608,0
#o;#WL10;s608
?HUNTER;w1443,1283,217,;n1021;r2975
?HUNTER;w1443,2273,-1419,0;w1443,691,-22,0;r2975;m986
?HUNTER;w1443,1283,217,;n1021
=15,91,2
#LL10;w1443,1246,98,;t1440;t97284;n975
w1443,1326,136,;F925;n354;Z1446,;Z1441,
=15,96,7
#W+;w1446,-3738,-7225,;f80;n926;Z1413,;Z1434,
w1413,-3836,-999,;z1434]] },
    { "D", "36-38 Stranglethorn Vale II", 36, 38, "38-39 Swamp of Sorrows", "", [[
=16,1,109]] },
    { "D", "38-39 Swamp of Sorrows", 38, 39, "39-40 Alterac/Arathi", "", [[
=17,1,8
w1453,830,-8851,;t1363;n1069
w1453,830,-8851,;a1364;n1069;l40
=17,10,78
DSM;w1455,-1306,-4635,;a1050;n277
=17,88,8]] },
    { "D", "39-40 Alterac/Arathi", 39, 40, "40-40 Dustwallow Marsh/RFD", "", [[
=18,1,35
w1424,-580,-845,;n278;a1053;qd1052;DSM
=18,36,8
#W+;DSM
#W+;DSM;w1416,190,-28,20;w1416,239,140,25
DSM;g1416,9.6,62.6,;a96800;n1689
#W+;DSM;w1416,-849,232,0;w1416,-561,-31,0;z1421;Z1420,;m279;m280
DSM;w1421,512,1469,150;w1420,496,1891,100;w1415,-720,2855,25;w1415,-823,2865,;s796
#WL6;DSM;c1050,1;c96800,1
#WL7;DSM;o7146,1,
#LL6;c1053,4;c1053,3;c1053,1;c1053,2;qo1053;DSM
#LL7;DSM;c1050,1;c96800,1
#W+;DSM;h
D!SM;w1424,-552,-818,;a540;n863;qd538
#W+;D!SM;w1416,190,-28,20;w1416,239,140,25
D!SM;w1416,369,346,30;w1416,387,385,;t602;a603;n1104
w1424,-580,-845,;n278;t1053;qd1052;DSM
DSM;w1424,-474,-861,;a523;qd522;n873
DSM;w1424,-552,-818,;a540;n863;qd538
#W+;DSM;w1416,190,-28,20;w1416,239,140,25
DSM;w1416,369,346,30;w1416,387,385,;t602;a603;n1104
DSM;g1416,9.6,62.6,;t96800;n1689
#o;#WL8;w1416,-332,339,80;w1416,-268,353,35
?skip;#WL8;c504,1;m1105;qo504
#LL9;w1416,-347,622,50;w1416,-273,517,50;w1416,-347,622,;c543,1;qo543;m1106
#LL8;w1416,-292,634,;c540,2;qo540
=18,51,2
#WL10;w1416,-964,685,0;c512,1;m1107;m1108;m1109;m1110;m1111;m1112;qo512
=18,54,5
#LL10;w1416,-961,742,50;w1416,-997,684,50;w1416,-824,638,50;w1416,-961,742,;w1416,-555,1175,0;w1416,-709,1114,0;w1416,-787,990,0;w1416,-860,931,0;c537,1;m1114;qo537
=18,60,3
#LL11
=18,64,7
#LL12
=18,72,8
#LL13;qo551;w1424,-552,-818,;t551;a554;n863
=18,81,2
#QL13;w1424,-544,-860,;a659;n864
=18,84,26
#LL14;w1417,-1784,-856,;c651,1
=18,111,3
?WARRIOR;#WL15;qo1712
?WARRIOR;w1416,-1471,251,;t1712;n399;qc1712
?WARRIOR;#LL15;w1416,-1471,251,;a1713;n399;qd1712
=18,117,7
w1417,-2165,-1527,;a653;qd652
=18,125,3
#LL16;G2;w1417,-1932,-1662,0;w1417,-1928,-1673,20;w1417,-1933,-1645,;c684,1;m1127;qo684
=18,129,9
?!WARLOCK !DRUID !SHAMAN;#WL17;U5996
?SHAMAN;#o;#WL17;i17057,1
#WL17;i1404,{1;m1138
#WL17;U4491;c666,1;U5996
#WL17;c664,1;m1139;c664,2;m1140;U5996
=18,143,4
#LL17;w1417,-1610,-2176,;c662,4;U5996
=18,148,3
#WL18;#o;e
=18,152,2
#LL18;w1417,-2029,-2086,;t668;a669;n1132
=18,155,13
#o;#WL20;w1417,-2513,-1239,;f14;n761;Z1424,;H{0
=18,169,3
#LL20;qd540;w1424,-552,-818,;a542;n863
?!MAGE;w1424,-512,-715,;f6;n168;Z1455,
#LL21
?MAGE;#WL22;z1455
DSM;w1455,-1306,-4635,;t1050;n277;qc1050
#LL22;qo554;w1455,-1304,-4631,;n288;t554
=18,184,3
?MAGE;#WL23;z1453
?!PALADIN !MAGE;w1455,-1319,-4840,10;z1453
=18,188,3
w1453,849,-8523,;a3636;n281
?MAGE;#LL23
?skip;w1453,845,-8766,;z1437
?!MAGE;w1453,484,-8832,;F164;n184;Z1437,
?MAGE;#W+;z1455
?MAGE;w1455,-1152,-4821,;F164;n165;Z1437,;Z1445,
#LL24]] },
    { "D", "40-40 Dustwallow Marsh/RFD", 40, 40, "40-41 Desolace", "", [[
#WL1;s722
=19,2,2
w1445,-4471,-3616,;B902;n903
=19,4,10
?WARLOCK;w1413,-3770,-898,-1;w1445,-4517,-3829,-1;f31;n495;n896
?!WARLOCK;w1445,-4517,-3829,;f31;n896
#LL1;w1413,-2344,-4802,;a6626;n282
w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;w1413,-2264,-4624,;c6626,1;m283;c6626,2;m284;c6626,3;m285;qo6626
w1413,-2344,-4802,;t6626;n282;qc6626
w1413,-2368,-4676,0;w1413,-2368,-4676,30;w1414,-2533,-4663,;s722
a3523;t3523;a3525;a1;n286
c3525,1;n286;qo3525
t3525;qc3525
c3636,1;qo3636
?skip;#W+;z1437
h;H}2;Z1413,;Z1437,;Z1445,
#o;z1441;Z1413,;Z1437,;Z1445,
#W+;w1441,-805,-4493,0;w1441,-1845,-4622,80;w1444,-779,-4491,50;Z1437,;Z1445,
w1444,-778,-4491,;f32;n910;Z1437,;Z1445,
#W+;w1437,-690,-3871,25;Z1413,;Z1441,;Z1444,
w1437,-599,-3896,;z1445;Z1413,;Z1441,;Z1444,
w1445,-4463,-3835,;o3713,3,;n905;qa1218
?HUNTER;#o;w1445,-4534,-3776,;V;n897;x{40,0,1
?HUNTER;#o;w1445,-4534,-3776,;V;n897
=19,33,33]] },
    { "D", "40-41 Desolace", 40, 41, "41-41 Badlands", "", [[
w1445,-4517,-3829,;F331;n896;Z1443,
=20,2,26
w1443,2384,-2298,50;w1444,2259,-2547,;z1444
=20,29,2
#WL3;w1444,3340,-4370,;F925;n1029;Z1446,;Z1441,
?HUNTER;w1446,-3824,-7163,;n1161;r2976
?HUNTER;w1446,-3950,-7357,;r2976;m1160
?HUNTER;w1446,-3824,-7163,;n1161;Z1446,1
=20,32,2
#o;qc1107;w1441,-3872,-6229,;t1107;n324
=20,34,10
?!MAGE;w1443,1326,136,;f32;n354;Z1445,;Z1455,;Z1418,
?!MAGE;w1445,-4727,-4004,;z1437;Z1445,;Z1455,;Z1418,
=20,46,3
?!MAGE;#LL2;w1437,-782,-3793,;f6;n167;Z1455,
DSM;w1455,-1306,-4635,;t1050;n277]] },
    { "D", "41-41 Badlands", 41, 41, "41-43 STV/Swamp of Sorrows", "", [[
=22,1,18
=22,20,4
#WL2;w1432,-3291,-5946,0;w1432,-3282,-5902,65;w1418,-3304,-6019,;z1418
#WL3;c2500,1;m297;m298;o3404,4,703;m297;m298;c2500,2;m300;m301;m302
#LL2;a719;n292;w1418,-3408,-6609,;a718;n1165;w1418,-3417,-6608,
=22,27,7
#LL4
=22,35,5
#WL5;i4852,1
=22,41,3
#WL6;c732,1;m1173;qo732
#LL5;w1418,-3345,-6924,;t738;a739
#LL7
=22,47,16
#LL8;#W+;c733,1;m1178;m1179;m1180
w1418,-2187,-7179,70;w1418,-2146,-7237,50;w1418,-2444,-7374,70;w1418,-2146,-7237,;c712,1;c2500,3;m1181
#LL3;w1418,-2417,-7130,;w1418,-2293,-7147,55;w1418,-2353,-7216,55;w1418,-2278,-7276,55;w1418,-2293,-7147,55;w1418,-2353,-7216,55;w1418,-2278,-7276,55;w1418,-2353,-7216,;c733,1;m1178;m1179;m1180
=22,66,8
#o;#LL9;qd714;w1418,-2725,-6634,;n1176;t778
w1418,-3134,-6767,;t703;n296
#LL6;w1418,-3417,-6608,;t733;n1165
=22,77,2
#o;#WL10;X706
=22,80,5
=22,87,2
#LL10;w1432,-3812,-5695,;t739;n291
?!MAGE;#W+;w1432,-3882,-5643,;k;n166
?!MAGE;#LL11;w1432,-2930,-5425,;f6;n310
?MAGE;#W+;z1455
?MAGE;#LL11;w1455,-928,-4614,;R;n594]] },
    { "D", "41-43 STV/Swamp of Sorrows", 41, 43, "43-44 Tanaris/Zul'Farrak", "", [[
=23,1,9
?MAGE;w1453,849,-8523,;t3636;n281;qc3636
=23,11,5
?!MAGE;w1453,849,-8523,;t3636;n281;qc3636
=23,17,126]] },
    { "D", "43-44 Tanaris/Zul'Farrak", 43, 44, "44-48 Feralas/Uldaman", "", [[
#LL1;w1413,-3770,-898,;f32;n495;Z1445,;Z1446,
=24,2,8
qo625,1799;w1445,-4471,-3616,;B902;n903
#WL2;w1445,-3860,-3808,25
?WARLOCK;qo1799;w1445,-3391,-4032,;t1799;a4961;n320
?WARLOCK;#o;qd1799;w1445,-3391,-4032,;a4961;n320
?WARLOCK;qo4961;w1445,-3383,-4019,;c4961,1;m1243
?WARLOCK;qo4961;w1445,-3391,-4032,;t4961;a4976;n320
?WARLOCK;#o;qd4961;w1445,-3391,-4032,;a4976;n320
#LL2;w1445,-2608,-4348,;t625;a626;qd624
=24,14,5
h;S513,0
#o;#WL3;s513
?WARLOCK;#WL4;w1445,-4517,-3829,;f80;n896
?WARLOCK;w1413,-3711,-783,;n944;t4962;t4976
?WARLOCK;#LL4;w1413,-3711,-783,;n944;a4964;t4964;qd4962;qd4976
#LL3;w1445,-4517,-3829,-1;w1413,-3770,-898,-1<WARLOCK;F925;n896;n495<WARLOCK;Z1446,
a1690;n322;w1446,-3839,-7187,;a1707;n1230;w1446,-3840,-7183,
?HUNTER;w1446,-3824,-7163,;n1161;r23111
w1446,-3831,-7113,;a3022;n1231
=24,24,2
?HUNTER;#WL5;w1446,-3510,-7119,0;w1446,-3510,-7119,50;w1446,-3907,-6992,;r23111;m1233
#WL6;w1441,-3868,-6229,;z1441
w1441,-3868,-6229,;t1137;n912;qo1137
w1441,-3872,-6229,;a2770;n324
=24,30,2
#LL6;w1441,-3961,-6193,;a1190;n913;qd1137
=24,33,6
#WL7;w1446,-3703,-6727,;z1446
?HUNTER;#LL5;w1446,-3824,-7163,;n1161
#WL8;c1452,1;qo1452;m1236
#LL9
#WL7;w1446,-4386,-7007,0;w1446,-4607,-7301,0;c1690,1;m1237;c1690,2;m1238;c1707,1;m1237;m1238
=24,44,2
#LL7;a8366;n1240;w1446,-4846,-6974,;t2872;a2873;n1241;w1446,-4849,-6978,
#LL10;w1446,-4368,-6952,0;w1446,-4624,-7221,50;w1446,-4609,-7331,50;w1446,-4584,-7419,50;w1446,-4550,-7264,50;w1446,-4630,-7329,;c1690,1;m1237;c1690,2;m1238;c1707,1;m1237;m1238
#LL8;w1446,-3827,-7205,;n1242
#LL11;t1690;n322;w1446,-3839,-7187,;t1707;n1230;w1446,-3840,-7183,
w1446,-3766,-7198,;a3042;n321
w1446,-3839,-7187,;a2768;n322
w1446,-3777,-7106,;a2865;n323
w1446,-5281,-8043,;w1446,-2891,-6788,;s978
w1446,-2904,-6831,40;w1446,-2891,-6788,;s978
#WL12;c3042,1;qo3042
#W+;c2865,1;qo2865
#o;c3527,1;m325;qo3527
c2865,1;qo2865
#WL13;o8444,1,;qo2991,2768;m326
c2991,1;c2768,1;qo2991;qo2768
c2991,1;qo2991
#LL13;c2768,1;qo2768
#o;c2846,1;c3527,2;m327;qo2846;qo3527
#o;c2846,1;m327;qo2846
#o;c3527,2;m327;qo3527
#LL12;c2770,1;m328;qo2770
c3042,1;qo3042
#o;z1446;Z1444,;Z1418,
#WL14;s976
qc3042;w1446,-3766,-7198,;t3042;n321
qc2768;w1446,-3839,-7187,;t2768;n322
qc2865;w1446,-3777,-7106,;t2865;n323
#o;qc3527;w1446,-4841,-6903,;t3527;n316
#WL14;w1441,-3856,-6233,;s2240
qc2770;w1441,-3872,-6229,;t2770;n324
#o;X2770
#LL15]] },
    { "D", "44-48 Feralas/Uldaman", 44, 48, "48-49 Tanaris/Hinterlands", "", [[
w1446,-3738,-7225,;f41;n926
#o;X2770;X3042;X2768;X2865;X3527
=26,2,88
#WL11;z1455
w1455,-1304,-4631,;a2398;n288
#LL11;w1455,-1300,-4619,;a1360;n287
w1455,-1152,-4821,;F289;n165
qd2500;w1432,-3001,-5377,15;w1432,-3016,-5396,;a17;n290
qd739;w1432,-3812,-5695,;a704;n291
#WL12;w1432,-3291,-5946,0;w1432,-3282,-5902,65;w1418,-3304,-6019,;z1418
w1418,-3398,-6452,;a720
t720;a721;w1418,-3408,-6609,;n292
w1418,-3357,-7164,;a709;n295
w1418,-2179,-7226,;w1418,-2462,-7359,;w1418,-2353,-7349,;w1418,-3191,-6090,;z1415
#WL13;w1415,-3170,-6092,;z1415
#WL13;c704,1;qo704
#WL13;c17,1;qo17
w1415,-3022,-6065,;t721;a722;n305
w1415,-3050,-6156,30;w1415,-3040,-6193,;c722,1;m306;qo722
w1415,-3057,-6202,;c709,1;qo709
w1415,-2964,-6279,;c1360,1;qo1360
#LL13;w1415,-3022,-6065,;t722;a723;n305;qd721
w1415,-2955,-6099,55;w1415,-2878,-6146,55;w1415,-3040,-6151,55;w1415,-2955,-6099,;c704,1;c17,1;qo704;qo17
w1415,-2955,-6099,55;w1415,-2878,-6146,55;w1415,-3040,-6151,55;w1415,-2955,-6099,;c704,1;qo704
w1415,-2955,-6060,;s1337
#WL14;c17,1;qo17
t2398;a2240;n307;qo2398
a2240;n307
#W+;o7740,1,2240;o7741,1,2240;U7740;U7741;m308;qo2240
#LL14;U7740;U7741;U7733;c2240,1;qo2240
c17,1;qo17
a2278
c2278,1;n309
t2278;a2279
?skip;Z1418,
#o;z1418;Z1455,;Z1432,;Z1444,
w1418,-3357,-7164,;t709;n295;qc709
#LL13;w1418,-3408,-6609,;t723;a724;n292;qd721
#WL15;w1418,-3311,-6053,0;w1432,-3284,-5924,;z1432
w1432,-3812,-5695,;t704;n291;qc704
w1432,-3001,-5377,15;w1432,-3016,-5396,;t17;n290;qc17
?MAGE;z1455;i17031,1
#LL15;w1432,-2930,-5425,;f6;n310;Z1455,
w1455,-1266,-4667,;t2279;a2439;n242;qd2278
w1455,-1304,-4631,;t2240;n288;qc2240
w1455,-1300,-4619,;t1360;n287;qc1360
t724;a725;n311;w1455,-1327,-4632,;t725;a726;n312;w1455,-1325,-4620,;t726;n311;w1455,-1327,-4632,;qd721
w1455,-981,-4881,;t2439;n313;qd2278
a2198;U7666;i7666,1
w1455,-1001,-4588,;t2198;n260;qo2198
w1455,-1001,-4588,;a2199;n260;qd2198
w1455,-1001,-4588,;c2199,1;t2199;n260;qo2199
=26,137,9
#o;X709;X704;X17;X1360]] },
    { "D", "48-49 Tanaris/Hinterlands", 48, 49, "49-50 Tanaris/Un'Goro", "", [[
=27,1,56]] },
    { "D", "49-50 Tanaris/Un'Goro", 49, 50, "50-50 Stranglethorn Vale", "", [[
=28,1,10
#LL1;w1446,-3856,-7987,;t3445;a3444;a3161;n405;qo3445
#o;w1446,-3856,-7987,;a3444;a3161;n405;qd3445
=28,13,44
w1446,-3856,-7987,;t3161;a3444;n405;qd3445
=28,58,57]] },
    { "D", "50-50 Stranglethorn Vale", 50, 50, "50-51 Searing Gorge", "", [[
=29,1,50]] },
    { "D", "50-51 Searing Gorge", 50, 51, "51-51 Blasted Lands", "", [[
=30,1,67]] },
    { "D", "51-51 Blasted Lands", 51, 51, "51-52 WPL", "", [[
=31,1,25]] },
    { "D", "51-52 WPL", 51, 52, "52-52 Felwood", "", [[
=32,1,68]] },
    { "D", "52-52 Felwood", 52, 52, "52-53 Feralas/Maraudon", "", [[
=33,1,94
w1439,562,6343,;F331;n201
w1443,1327,175,15;w1443,1364,132,;a7065;n330
w1443,1254,256,;B331;n332
w1443,1154,186,;a7041;n330
w1443,1437,-736,;a7028;n333
w1443,1326,136,;f41;n354]] },
    { "D", "52-53 Feralas/Maraudon", 52, 53, "53-53 Azshara", "", [[
=34,1,27
#WL3;w1444,2744,-2977,0;m1466;m1467;m1468;m1469
w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,2120,-2155,70;w1443,2274,-2094,50;w1443,1964,-2146,;a7067;n334
#LL3;w1443,2890,-1420,0;w1414,2924,-1422,;z1414
#WL4;c7028,1;qo7028
o17757,1,7067;m335;qo7067
?skip;#W+;c7070,1;m336;m337;qo7070
w1414,2910,-1254,20;w1414,2943,-1276,30;w1414,2910,-1254,;o17762,1,7067;U17757;m338;m339;qo7067
?skip;w1414,3035,-1159,60;w1414,6483,-1174,60;w1414,3035,-1159,;c7070,1;m336;m337;qo7070
w1414,2900,-1361,;o17761,1,7067;U17757;m340;m341;qo7067
w1414,2799,-1459,;a7044;n342
w1414,2741,-1516,;c7041,2;U17693;qo7041
w1414,2715,-1508,70;w1414,2667,-1351,60;w1414,2623,-1358,20;w1414,2667,-1351,;o17763,1,7067;U17757;m343;m344;qo7067
#LL4;w1414,2617,-1480,;s2100
#WL5;c7028,1;qo7028
#W+;c7041,1;U17696;qo7041
o17765,1,7067;U17757;m345;m346;qo7067
c7041,1;U17696;qo7041
c7044,2;c7044,1;qo7044
o17764,1,7067;U17757;m347;m348;qo7067
c7067,1;U17761;U17762;U17763;U17764;U17765;i17761,1;i17762,1;i17763,1;i17764,1;i17765,1;qo7067
t7044;qc7044;m349;n350
a7046;qd7044;n350
qd7044
c7046,1;qd7044
t7046;qd7044;n350
c7065,1;m351;qo7065
#LL5;a7066;n352
c7028,1;qo7028
k
w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,2120,-2155,70;w1443,2274,-2094,50;w1443,1964,-2146,;t7067;n334;qc7067
w1443,1437,-736,;t7028;n333;qc7028
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
?DRUID;qo7066;w1450,-2216,7848,;t7066;n355
h
w1443,1154,186,;t7041;n353;qc7041
w1443,1327,178,0;w1443,1364,132,;t7065;n330;qc7065
w1443,1326,136,;f41;n354
=34,67,6
#o;X7070;X7065;X7041;X7028;X7067;X7044]] },
    { "D", "53-53 Azshara", 53, 53, "53-54 UnGoro Crater", "", [[
=35,1,43
=35,45,15]] },
    { "D", "53-54 UnGoro Crater", 53, 54, "54-55 Felwood/Winterspring", "", [[
=36,1,114]] },
    { "D", "54-55 Felwood/Winterspring", 54, 55, "55-56 Winterspring", "", [[
=37,1,81]] },
    { "D", "55-56 Winterspring", 55, 56, "56-57 Burning Steppes/Blackrock Depths", "", [[
=38,1,46]] },
    { "D", "56-57 Burning Steppes/Blackrock Depths", 56, 57, "57-59 Western/Eastern Plaguelands", "", [[
=39,1,10
w1455,-1313,-4693,;t4512;a4513;n411;qc4512
w1455,-1313,-4693,;a4513;n411;qd4512
=39,14,41
=39,56,4
qd3481;o10575,1,4022;Z1433,1
=39,60,11
=39,91,25
?MAGE;DST;z1453
?!MAGE;#o;DST;z1435;Z1453,;Z1419,
?!MAGE;#WL5;DST;z1453
?!MAGE;#WL5;DST;w1419,-3437,-11110,;f2;n407;Z1453,
#LL5;DST;qc1475;w1453,516,-8464,;t1475;n406
#W+;qd4182;w1453,484,-8832,-1;w1419,-3437,-11110,-1;F176;n184;n407
qd4182;w1433,-2222,-9219,;t4186;a4223;n681
#W+;qd4182;w1433,-2235,-9435,;F414;n180
qd4182;w1428,-2749,-8378,;t4223;a4224;n416
#W+;w1428,-2178,-7500,;s251
t4726;a4808;n442;w1428,-2178,-7500,;t4296;n419;w1428,-2175,-7498,
qd4182;w1428,-2171,-7495,;c4224,1;n1566
w1428,-2639,-7945,;c3825,1
w1428,-2743,-8372,;t3825;n415
qd4182;w1428,-2749,-8378,;t4224;a4241;n416
#WL7;z1455
w1455,-857,-4841,;B409;n410
qd3701;w1455,-1023,-4866,;a4341;n163
#o;qc4513;w1455,-1313,-4693,;t4513;n411
#W+;s131
#LL7;w1426,-504,-5596,;a4126;n412
B413
#WL8;F414
w1428,-2743,-8372,;a4286;n415
w1428,-2749,-8378,;a4241;n416
w1428,-2769,-8399,;a4262;n417
qd3481;w1428,-3051,-7647,;a4022;t4022;i10575,1;n418
qa4022;w1428,-3051,-7647,;o10575,1,4022;a4022;t4022;n418
qd4022;w1428,-3051,-7647,;a4024;n418
w1428,-2175,-7498,;a4123;n419
#LL8;w1428,-2202,-7460,;a4136;n420
w1415,-1116,-7596,;a3801;t3801;a3802;n421
#LL6;w1415,-1040,-7509,;a7848;n422
qo4262;c4262,1;m423
s1584
#WL9;qo4286;c4286,1
qo4341;t4341;a4342
qd4341;a4342
qd4341;c4342,1
qd4341;t4342;a4361
qo4241;t4241;a4242
qd4241;a4242
#W+;h
qd4341;w1455,-1023,-4866,;t4361;a4362;n163
#WL10;F414
qc4286;w1428,-2743,-8372,;t4286;n415
qo4242;w1428,-2749,-8378,;t4242;n416
qc4262;w1428,-2769,-8399,;t4262;a4263;n417
#LL10;qd4262;w1428,-2769,-8399,;a4263;n417
s1584
qo4123;c4123,1
qo3802;c3802,1
qo4263;c4263,1
qc3802;t3802
qo4024;U11231;c4024,1
qd4242;U11446;o11446,1,4264;a4264
qo4264;t4264;a4282
qd4264;a4282
qo4282;c4282,1;c4282,2
qd4264;t4282;a4322;a1
qo4322;c4322,1
#W+;qo4126;c4126,1
qo4136;c4136,1
qo4126;c4126,1
qo7848;c7848,1
qo4362;c4362,1
qc4362;t4362;a4363;n424
qd4362;a4363;n424
#LL9;#WL11;h
qo4363;w1455,-1023,-4866,;t4363;n163
#LL11;qc4126;w1426,-504,-5596,;t4126;n412
#WL12;F414
qc4286;w1428,-2743,-8372,;t4286;n415
qc4322;w1428,-2749,-8378,;t4322;a6402;n416
qd4322;w1428,-2749,-8378,;a6402;n416
qc4263;w1428,-2769,-8399,;t4263;n417
qc4024;w1428,-3051,-7647,;t4024;n418
qc4123;w1428,-2175,-7498,;t4123;n419
#LL12;qc4136;w1428,-2202,-7460,;t4136;n420
?!MAGE;qd4322;w1428,-2737,-8365,;f2;n425;Z1453,
?MAGE;qd4322;z1453
#W+;qd4322;w1453,434,-9042,5;w1453,444,-9050,;t6402;a6403;a1;n426;n427
qd4322;w1453,360,-8450,-1;w1453,348,-8466,-1;c6403,1;n427
qc6403;w1453,338,-8448,;t6403;a6501;n428
qc7848;w1415,-1040,-7509,;t7848;n422
?MAGE;#o;qa4182;z1453
?!MAGE;qa4182;w1428,-2737,-8365,;f2;n425;Z1428,1
#W+;qa4182;w1453,737,-8560,8;w1453,737,-8560,6
qo5022;w1453,729,-8553,;t5022;a5048;n1564
qd5022;w1453,674,-8654,;t5048;a5050;n1565
#LL2;DST;qd1469;w1453,516,-8464,;a1475;n406;Z1453,1
w1453,330,-8440,;a6182;n428;x{56,0,1
#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
w1453,362,-8815,;t6182;a6183;t6183;a6184;n181;x{56,0,1
w1453,786,-8942,;t7791;t7793;t7794;t7795;n1379;Z1453,1
=39,119,11
#WL13;w1455,-1299,-4824,;t7807;t7808;t7809;t7811;Z1455,1;n1400
#WL13;w1455,-1055,-4736,;t7802;t7803;t7804;t7805;Z1455,1;n1401
=39,132,6
#LL13;w1455,-1017,-4861,;n1547;t3701]] },
    { "D", "57-59 Western/Eastern Plaguelands", 57, 59, "59-59 Winterspring/Silithus part 1", "", [[
=40,1,170]] },
    { "D", "59-59 Winterspring/Silithus part 1", 59, 59, "59-60 Winterspring/Silithus part 2", "", [[
=41,1,49
?!DRUID;qo7066;w1450,-2216,7848,;t7066;n355
=41,51,43
?MAGE;qo4513;w1449,-466,-7072,70;w1449,-747,-6672,70;w1449,-1050,-7313,70;w1449,-836,-7777,70;w1449,-517,-7466,;U11953;U11955;c4513,1;m1486;m1487
=41,95,66]] },
    { "D", "59-60 Winterspring/Silithus part 2", 59, 60, "", "", [[
=42,1,7
?MAGE;#o;#W+;z1455
#o;qc4513;w1455,-1313,-4693,;t4513;n411
=42,8,16
#WL3;z1448
=42,111,2
?!MAGE;#s;#LL3;w1448,-1968,6728,70;w1448,-1968,6728,0;x60,0,;m1520;m1518;m1519
=42,114,17]] },
    { "F", "01-06 Shadowglen", 1, 6, "06-11 Teldrassil", "", [[
w1438,826,10329,;n1690;a456
?!DRUID;#s;#LL1;#WL2;w1438,658,10386,0;c456,1;m1691;c456,2;m1692
?!DRUID;x2,0,
?DRUID;w1438,670,10387,;c456,1;m1691;c456,2;m1692
#LL2;a4495;n1693;w1438,714,10407,;a458;w1438,763,10390,;n1694
?PRIEST;w1438,780,10450,;V;o159,15,;n1695
?!DRUID;w1438,658,10386,0;c456,1;m1691;c456,2;m1692
?WARRIOR;w1438,795,10437,;V;n1696
?WARRIOR;w1438,778,10527,;n1697;R
?HUNTER/WARRIOR;w1438,770,10674,;x4,-610,
?HUNTER/WARRIOR;w1438,1035,10712,;t4495;n1698;a3519
?HUNTER/WARRIOR;#W+;h
?HUNTER/WARRIOR;w1438,867,10301,;t458;n1699;a459;a97977
?DRUID;w1438,821,10487,;o2132,1,;U2132;n1700
?!PRIEST !ROGUE;#QL1;w1438,826,10329,;t456<HUNTER;t1<HUNTER;t456<!HUNTER;n1690;a457;a3116<WARRIOR;a3117<HUNTER;a3119<PRIEST;a3120<DRUID
?!HUNTER !DRUID !WARRIOR;#W+;c457,2;m1701
?!HUNTER !DRUID !WARRIOR;w1438,1035,10712,;t4495;n1698;a3519
?!HUNTER !DRUID !WARRIOR;#W+;h
?!HUNTER !WARRIOR;w1438,867,10301,;t458;n1699;a459;a97977
?PRIEST/ROGUE;#QL1;w1438,826,10329,;t456;a457;n1690;a3119<PRIEST
?DRUID;w1438,964,10273,10;w1438,1030,10340,;c459,1;c97977,1;m1702;m1703
?DRUID;#W+;c457,2;m1701
?DRUID;w1438,1035,10712,;t4495;n1698;a3519
?DRUID;#W+;h
?DRUID;w1438,872,10301,;n1699;t459;t1;t97977
w1438,714,10407,;t3519;n1693;a3521
?WARRIOR;x4,-40,
?HUNTER/DRUID/WARRIOR;#WL3;w1438,795,10437,;V<HUNTER;V;n1696
?WARRIOR;w1438,778,10527,;n1697;t3116;R
?PRIEST;w1438,780,10450,;V;o159,25,;n1695
#o;x3,0,
w1438,871,10418,;n1704;a916
?HUNTER/DRUID;x4,-40,
?DRUID;w1438,872,10441,25;w1438,830,10464,;n1705;t3120;r8921
?HUNTER;w1438,872,10441,25;w1438,828,10459,;t3117;r1978;n1706
w1438,864,10535,10;w1438,874,10566,10;w1438,851,10596,10;w1438,820,10547,10;w1438,864,10535,;c3521,2
#LL4;w1438,923,10755,;c3521,3;c916,1;m1707
#W+;c457,2;m1701
?!DRUID;w1438,1014,10348,;c3521,1;c459,1;c97977,1;m1702;m1703
?DRUID;w1438,1014,10348,;c3521,1;m1702;m1703
w1438,872,10301,;n1699;t459;t97977
#W+;c457,2;m1701
w1438,714,10407,;t3521;n1693;a3522
?PRIEST;w1438,780,10450,;V;o159,25,;n1695
?!PRIEST;w1438,795,10437,;V<!HUNTER;V<HUNTER;n1696
w1438,871,10418,;t916;n1704;a917
?HUNTER/ROGUE;#W+;#o;U5392;i5392,1;e
#W+;c457,2;m1701
w1438,1035,10712,;n1698;t3522
#W+;w1438,926,10773,25
w1438,912,10935,;o277190,1,;c917,1;m1708
#W+;k;n166
w1438,871,10418,;a97236;t97236;t917;n1704;a920;U277190
w1438,872,10441,25;w1438,807,10492,;t920;n1709;a921
#s;#LL5;w1438,765,10711,;U5185;c921,1
?HUNTER/DRUID/WARRIOR/PRIEST;w1438,770,10674,;c457,1;m1710;c457,2;m1701
#W+;#QL5;k;n166
?HUNTER/DRUID;#QL5;w1438,826,10329,;n1690;t457;t2
#QL5;w1438,872,10441,25;w1438,807,10492,;t921;n1709;a928
w1438,806,10492,;a96630
?PRIEST;#W+;w1438,787,10438,;V;n1711
?PRIEST;w1438,802,10459,;n1712;t3119;a97979;a5622;R
?PRIEST;c97979,1;c97979,2
?PRIEST;w1438,800,10455,;n1713;t97979
#QL5;w1438,826,10329,;n1690;t457;t2;qc457
w1438,701,10214,;n1714;a2159]] },
    { "F", "06-11 Teldrassil", 6, 11, "14-16 Darkshore", "", [[
w1438,734,9921,;n1715;a488
#s;#WL1;c488,1;m1716;c488,2;m1717;c488,3;m1718
#s;#WL1;o5465,7,4161;m1718;m1719
w1438,880,9908,;t96630;a96606;n1720
w1438,882,9909,;c96606,1;c96606,2
w1438,880,9908,;t96606;a96634;n1720
#LL1;w1438,959,9872,;n1721;a997
w1438,966,9888,;n1722;a475
?PRIEST;w1438,985,9905,;t5622;n1723;a5621;R
?ROGUE;w1438,988,9892,;a87288;V;n1724
?!ROGUE;w1438,988,9892,;a87288;n1724
w1438,985,9899,;n1725;a932;a2438
?HUNTER;#o;w1438,969,9822,;o2506,1,;n1726;M{0.0285;e
?HUNTER;w1438,969,9822,;V;n1726
?HUNTER;#W+;#o;U2506;i2506,1;e
w1438,963,9812,;n1727;a99046
?WARRIOR;#o;w1438,948,9812,;o2488,1,;n1728;e
?WARRIOR;#W+;#o;U2488;i2488,1;e
?WARRIOR;w1438,952,9822,;R;n1729
?ROGUE;w1438,944,9790,;R;n1730
?ROGUE;#o;w1438,948,9812,;o2494,1,;n1728;M{0.0401;e
?ROGUE;#W+;#o;U2494;i2494,1;e
?DRUID;#o;w1438,948,9812,;o2495,1,;n1728;e
?DRUID;#W+;#o;U2495;i2495,1;e
w1438,983,9802,;n1731;t2159<HUNTER;t2<HUNTER;t2159<!HUNTER;V<PRIEST;B1732
?HUNTER;w1438,929,9812,;n1733
?DRUID;w1438,966,9742,;R;n1734
w1438,956,9737,;t928;n1735;a929
w1438,906,9751,;r2550;a4161;t96634;n1736;M{0.0094
w1438,902,9754,;o2678,5,;i6889,1;n1737
#WL2;i6888,1
#s;#WL2;c488,1;c87288,1;m1716;c488,2;m1717;c488,3;m1718
#s;#WL2;o5465,7,4161;m1718;m1719
?DRUID;#o;#WL3;#QL4;o2449,5,6123
?PRIEST;w1438,900,9676,;c5621,1;n1738
#LL2;w1438,714,9507,;t997;n1739;a918;a919
w1438,677,9493,55;w1438,733,9440,55;w1438,808,9370,55;w1438,877,9458,55;w1438,997,9550,55;w1438,867,9631,55;w1438,698,9582,;c918,1;c919,1;m1740
w1438,714,9507,;t918;n1739;a922;t919
#s;#WL5;c488,1;c87288,1;m1716;c488,2;m1717;c488,3;m1741
#s;#WL5;o5465,7,4161;m1718;m1719
#LL5;#W+;w1438,351,9807,120
w1438,351,9807,;c488,2;c2438,1
#LL6;w1438,441,9845,;t475;n1742;a476
w1438,587,9859,;c929,1
#s;#WL7;o5465,7,4161;m1718;m1719
c87288,1;c488,1;m1716;w1438,449,10052,60;w1438,660,9759,50;w1438,803,9764,;c488,2;m1717;w1438,449,10052,60;w1438,587,9652,50;w1438,803,9764,;c488,3;m1718;w1438,706,9976,50;w1438,751,9808,50;w1438,850,9920,
w1438,734,9921,;n1715;t488;qc488
#WL7;c87288,1;m1716
w1438,959,9872,;a489;n1721;qd488
#LL8
#LL7;w1438,966,9888,;n1722;t476
?PRIEST;w1438,985,9905,;n1723;t5621;R
#o;w1438,988,9892,;t87288;n1724;qc87288
w1438,985,9899,;t2438;n1725;a2459
?HUNTER;#o;w1438,969,9822,;o2506,1,;n1726;M{0.0285;e
?HUNTER;w1438,969,9822,;V;n1726
?HUNTER;#W+;#o;U2506;i2506,1;e
?HUNTER;w1438,929,9812,;R;n1733;x{8,0,1
?ROGUE;w1438,944,9790,;R;n1730;x{8,0,1
?WARRIOR;#o;w1438,948,9812,;o2488,1,;n1728;M{0.0536;e
?WARRIOR;#W+;#o;U2488;i2488,1;e
?WARRIOR;w1438,952,9822,;R;n1729;x{8,0,1
?ROGUE;#o;w1438,948,9812,;o2494,1,;n1728;M{0.0401;e
?ROGUE;#W+;#o;U2494;i2494,1;e
?DRUID;#o;w1438,948,9812,;o2495,1,;n1728;M{0.0504;e
?DRUID;#W+;#o;U2495;i2495,1;e
?DRUID;w1438,956,9737,;t929;n1735;a933;x{8,0,1
?DRUID;w1438,966,9742,;R;n1734;x{8,0,1
?DRUID;#W+;c87288,1;m1716;qo87288
?DRUID;#W+;w1438,1030,10038,20;w1438,1044,10094,15
?DRUID;#LL9;w1438,1208,10114,;c932,1;m1743
#WL10;i6888,1
#s;#WL10;c488,1;c87288,1;m1716;c488,2;m1717;c488,3;o5465,7,4161;m1718;qo488
#WL10;c87288,1;m1716;qn488
#s;#WL10;o5465,7,4161;m1718;m1719;qn488
#l;w1438,854,9952,6;w1438,822,9948,6;w1438,810,9926,6;c489,1;qo489;qC489
#LL11;w1438,739,9917,;n1715;t489;i3418,3;qo489
#WL10;c489,1;qo489
#W+;c2459,1;m1744
w1438,282,10019,;U8049;c2459,2;m1745
#LL10;w1438,333,10064,30;w1438,282,10019,;c2459,1;m1744
k;n166
w1438,953,9788,;V;n1746
#WL12;c87288,1;m1716
w1438,956,9737,;n1735;t929
w1438,956,9737,;n1735;a933
#s;#WL12;c488,1;m1716;c488,2;m1717;c488,3;m1718;qo488
#s;#WL12;o5465,7,4161;m1718;m1719
#W+;w1438,1655,9555,50
w1438,1655,9555,;U5621;c933,1
w1438,1539,9438,40;w1438,1529,9326,;o5465,7,4161;m1718;m1719
#W+;w1438,1645,9246,50
#LL12;w1438,1645,9246,;a930
#W+;w1438,1600,9509,;k
w1438,956,9737,;t933;n1735;a7383
?DRUID;w1438,966,9742,;R;n1734;x{8,0,1
#LL13;w1438,906,9751,;r2550;t96634;a4161;t4161;n1736
w1438,902,9754,;o2678,5,;i6889,1;n1737
#WL9;i6888,1
?HUNTER;w1438,929,9812,;R;n1733;x{8,0,1
?ROGUE;w1438,944,9790,;R;n1730;x{8,0,1
?WARRIOR;w1438,952,9822,;R;n1729;x{8,0,1
c87288,1;m1716<DRUID;c488,1;m1716;w1438,449,10052,60;w1438,660,9759,50;w1438,803,9764,;c488,2;m1717;w1438,449,10052,60;w1438,587,9652,50;w1438,803,9764,;c488,3;m1718;w1438,706,9976,50;w1438,751,9808,50;w1438,850,9920,
w1438,734,9921,;n1715;t488;qc488
#LL8;w1438,959,9872,;a489;n1721;qd488
?WARRIOR/ROGUE;w1438,999,9903,;r3273;n1747
?PRIEST;w1438,985,9905,;n1723;R
#o;#W+;c87288,1;m1716;qo87288
#W+;w1438,1030,10038,20;w1438,1044,10094,15
#o;#LL9;w1438,1208,10114,;c932,1;m1743;i5457,1
#LL9;w1438,1208,10114,;c932,1;m1743;i5457,{1
#l;w1438,854,9952,6;w1438,822,9948,6;w1438,810,9926,6;c489,1;qo489;qC489
#LL11;w1438,739,9917,;n1715;t489;i3418,3;qo489
?PRIEST/DRUID;#o;w1438,988,9892,;t87288;n1724;qc87288
?PRIEST/DRUID;w1438,985,9899,;n1725;t932;t2459
#o;#WL14;c87288,1;m1716;qo87288
w1438,972,9852,40;w1438,1258,10004,;w1438,972,9852,0;a487;n1748
#LL14;w1438,1442,10033,;c487,1;m1749
?DRUID/PRIEST;w1438,1172,9917,;n1748;t487
#W+;w1438,1900,10583,50
w1438,1900,10583,;n1750;t99046;a99047
w1438,1863,10665,;n1751;a937
w1438,1858,10676,;U18152;c7383,1
?DRUID/PRIEST;#W+;c937,1;m1752;m1753;m1754;m1755;m1756;m1757
?DRUID/PRIEST;w1438,2209,10758,;a938;n1758
?DRUID/PRIEST;w1438,1863,10665,;n1751;t938
?!DRUID !PRIEST;#LL15;#WL16;w1438,2103,10819,0;c937,1;m1752;m1753;m1754;m1755;m1756;m1757
?DRUID/PRIEST;w1438,1864,10664,;t937;a98392;n1751
?DRUID/PRIEST;w1438,2032,10501,;c98392,1;m1759
?DRUID/PRIEST;w1438,2104,10623,;c98392,2;m1760
?DRUID/PRIEST;w1438,2043,10861,;c98392,3;m1761
w1438,2052,10854,;a931
?DRUID/PRIEST;w1438,1864,10664,;t98392;a98398;n1751
?DRUID/PRIEST;w1438,1932,10674,;t98398;a940
?DRUID/PRIEST;#LL16;x10,-870,
?HUNTER;#LL17;#WL16;w1438,2209,10758,;a938;n1758
?HUNTER;#s;#LL16;x9,800,
?HUNTER;#WL16;#QL17;w1438,1863,10665,;n1751;t938
?HUNTER;#WL16;#QL15;w1438,1863,10665,;t937;n1751
?!ROGUE;#QL16;k;n166
?HUNTER;#QL16;w1457,2316,9924,;V;n1762
?HUNTER;w1457,2329,9909,;r227;n580
?PRIEST;#o;w1457,2318,10134,;o10938,1,;e;i11287,{1;n1763
?PRIEST;w1457,2316,10148,;i10938,1;r7411;n1764
?PRIEST;#o;i10938,1;w1457,2318,10134,;o6217,1,;o247786,9,;o4470,9,;n1763
?PRIEST;#o;i10938,1;o6218,1,
?PRIEST;#o;i10938,1
?PRIEST;#o;w1457,2316,10148,;i10938,1;r14293;n1764
?PRIEST;#o;i10938,1;o11287,1,
?PRIEST;#o;#W+;U11287;i11287,1;e
?PRIEST;#o;w1457,2343,9857,-1;w1457,2342,9873,-1;o20744,1,;o21072,20,;n1283;n1284;e;i11287,{1
?!ROGUE;#QL16;w1457,2534,10086,;t922;n1765;a923
?DRUID NightElf/PRIEST NightElf;#o;w1457,2570,10173,;t940;n1414;a952;x10,0,1
?DRUID NightElf;w1457,2572,10186,;n1766;a5923;qn5925
?DRUID NightElf;qo5923;w1457,2564,10179,;t5923;a5921;R;n581
?DRUID NightElf;qo5925;w1457,2564,10179,;t5925;a5921;R;n581
?DRUID NightElf;w1457,2564,10179,;a5921;n581
?!ROGUE;w1457,2509,9606,;a98067;n1767
?!ROGUE;w1457,2518,9584,10;w1457,2550,9632,;n1768;a2518
?PRIEST;w1457,2515,9674,;a5627;t5627;n1769
?DRUID NightElf;#W+;Z1450,
?DRUID NightElf;w1450,-2679,8020,;t5921;n652;a5929
?DRUID NightElf;w1450,-2423,8079,15;w1450,-2285,8070,;c5929,1;n1770
?DRUID NightElf;w1450,-2679,8020,;t5929;n652;a5931
?ROGUE;#QL16;h;S186,0
w1438,997,9904,;n1771;t99047;a99050<!DRUID
?!DRUID;w1438,1000,9892,;o3371,1,;n1772
#o;w1438,988,9892,;t87288;n1724;qc87288
w1438,985,9899,;n1725;t932;t2459
c87288,1;c488,1;m1716;w1438,449,10052,60;w1438,660,9759,50;w1438,803,9764,;c488,2;m1717;w1438,449,10052,60;w1438,587,9652,50;w1438,803,9764,;c488,3;m1718;w1438,706,9976,50;w1438,751,9808,50;w1438,850,9920,
w1438,734,9921,;n1715;t488;qc488
X488
#LL8;w1438,959,9872,;a489;n1721;qd488
#l;w1438,854,9952,6;w1438,822,9948,6;w1438,810,9926,6;c489,1;qo489;qC489
#LL11;w1438,739,9917,;n1715;t489;i3418,3;qo489
?HUNTER;#o;w1438,948,9812,;o2495,1,;n1728;M{0.0504;e
?HUNTER;w1438,969,9822,;V;n1726
?HUNTER/WARRIOR/ROGUE;w1438,1172,9917,;n1748;t487;x9,.56,1
?HUNTER;#o;#LL18;#WL19;#v10;w1438,929,9812,;n1733;a6063;r13165
?HUNTER;#o;#LL20;#WL19;#QL18;#v10;w1438,765,9836,;U15921;c6063,1;m1718
?HUNTER;#o;#WL19;#QL20;#v10;w1438,929,9812,;t6063;n1733;a6101
w1438,956,9737,;t7383;n1735;a935
?!DRUID;#WL21;c99050,1;m1773
w1438,714,9507,;n1739;t931;t930
w1438,714,9507,;n1739;t927;qo927
w1438,720,9503,;t941;qd927
w1438,719,9504,;a2399;t2399
#LL21
?HUNTER;w1438,627,9381,;U15922;c6101,1;qo6101;m1774
?!DRUID;w1438,677,9493,55;w1438,733,9440,55;w1438,808,9370,55;w1438,877,9458,55;w1438,997,9550,55;w1438,867,9631,55;w1438,698,9582,;c99050,1;qo6101<HUNTER;m1773
#LL19;x10,-850,<!HUNTER !DRUID;x10,0,<HUNTER;i280087,{6
#o;#LL19;x10,-1475,<!HUNTER;x10,-625,<HUNTER;qc87288
?!DRUID;w1438,983,9802,;n1731;o159,1,;qo99050
w1438,997,9904,;n1771;t99050;a99073
#o;w1438,988,9892,;t87288;n1724;qc87288
?WARRIOR;w1438,952,9822,;a1684;R;n1729
?ROGUE;w1438,944,9790,;R;r5171;r921;n1730
?HUNTER;w1438,929,9812,;n1733;a6063;R
?HUNTER;w1438,765,9836,;U15921;c6063,1;m1718
?HUNTER;w1438,929,9812,;t6063;n1733;a6101
?HUNTER;#W+;c99050,1;m1773
?HUNTER;w1438,627,9381,;U15922;c6101,1;m1774
?!DRUID;w1438,677,9493,55;w1438,733,9440,55;w1438,808,9370,55;w1438,877,9458,55;w1438,997,9550,55;w1438,867,9631,55;w1438,698,9582,;c99050,1;m1773
?HUNTER;w1438,929,9812,;t6101;n1733;a6102
?HUNTER;w1438,520,9568,;U15923;c6102,1;m1775
?HUNTER;w1438,929,9812,;t6102;n1733;a6103
?WARRIOR;w1438,972,9852,40;w1438,1258,10004,;w1438,972,9852,0;a1684;n1748
?ROGUE;w1438,944,9790,;n1730;a2241
?!DRUID;w1438,983,9802,;n1731;o159,1,;qo99050
?PRIEST;w1438,985,9905,;R;n1723
?HUNTER;w1438,997,9904,;n1771;t99050;a99073
w1438,972,9852,40;w1438,1258,10004,;w1438,972,9852,0;t487;n1748
#o;X87288
?ROGUE;#W+;w1438,1574,9978,;k;n166
?ROGUE;w1457,2534,10086,;t922;n1765;a923
?ROGUE;w1457,2608,10113,8;w1457,2547,10084,;t2241;n583;a2242
?ROGUE;w1457,2509,9606,;a98067;n1767
?ROGUE;w1457,2518,9584,10;w1457,2550,9632,;n1768;a2518
?ROGUE;w1457,2009,9987,;c98067,4;U279378
?HUNTER;#s;w1438,1717,10324,0;w1438,1564,10481,0;w1438,1493,10766,0;w1438,1900,10854,0;r2981;m1776
w1438,1691,10413,;c923,1;m1777;m1778;m1779
#l;#LL22;w1438,1829,10965,;c2518,1;m1780
w1438,1864,10667,;n1751;a937
?ROGUE;w1438,1880,10976,;c2242,1;m1781
#s;#LL23;w1438,2103,10819,0;c937,1;m1752;m1753;m1754;m1755;m1756;m1757
#LL24;w1438,2209,10758,;n1758;a938
w1438,1864,10664,;n1751;t938;qo938
#LL25;#QL23;w1438,1864,10664,;t937;a98392;n1751
qo99073;w1438,1900,10583,;n1750;t99073
w1438,2032,10501,;c98392,1;m1759
w1438,2104,10623,;c98392,2;m1760
w1438,2043,10861,;c98392,3;m1761
w1438,1864,10664,;t98392;a98398;n1751
w1438,1932,10674,;t98398;a940
?!WARRIOR;k;n166
?WARRIOR;#W+;w1457,2070,9979,;z1457
?!WARRIOR;w1457,2009,9987,;c98067,4;U279378
?!WARRIOR;w1457,2190,9918,;n1782;a6344
#o;#LL26;w1457,2070,9979,;z1457
X927
?WARRIOR;w1457,2332,9994,;t1684;n1783;a1683
?WARRIOR;w1457,2190,9918,;n1782;a6344
?WARRIOR;w1457,2009,9987,;c98067,4;U279378
?WARRIOR;#s;#W+;w1438,1335,9720,18
?WARRIOR;w1438,1411,9669,;c1683,1;m1784
?WARRIOR;#s;#W+;w1438,1595,9988,;k
?WARRIOR;w1457,2332,9994,;n1783;t1683
w1457,2240,10121,;c98067,3;U279378
?DRUID NightElf;w1457,2564,10179,;t5931;n581;a6001
w1457,2570,10173,;t940;n1414;a952
w1457,2570,10173,;n1414;t935
?HUNTER;w1457,2511,10178,;n584;t6103
?HUNTER;w1457,2492,10176,;R;n1785
w1457,2579,10129,;c98067,1;U279378
?ROGUE;w1457,2608,10113,8;w1457,2547,10084,;n583;t2242
w1457,2534,10086,;n1765;t923
w1457,2500,9933,;c98067,2;U279378
w1457,2509,9606,;t98067;n1767
w1457,2518,9584,10;w1457,2550,9632,;t2518;n1768;a2520
w1457,2518,9633,;U8155;c2520,1
#LL3;w1457,2518,9584,10;w1457,2550,9632,;n1768;t2520
w1457,2343,9857,-1;w1457,2342,9873,-1;o5469,5,2178;o12238,6,1141;o20744,1,<PRIEST/DRUID;o21072,20,<PRIEST/DRUID;n1283;n1284
?HUNTER;w1457,2259,9794,;o117,15,;n1786
?HUNTER/WARRIOR/PRIEST;w1457,2329,9909,;r227<HUNTER/WARRIOR/PRIEST;n580
?HUNTER;#o;#WL3;U2495;i2495,1;e
?HUNTER;#o;w1457,2316,9924,;o2507,1,;n1762;M{0.1751;e
?HUNTER;w1457,2316,9924,;V;n1762
?HUNTER;#W+;#o;U2507;i2507,1;e
?WARRIOR;#o;w1457,2316,9924,;o2030,1,;n1762;M{0.5022;e
?WARRIOR;#o;w1457,2316,9924,;o854,1,;n1762;M{0.3022;e
?WARRIOR;#o;w1457,2316,9924,;o851,1,;n1762;M{0.2023;e
?WARRIOR;#W+;#o;U851;i851,1;e
?WARRIOR;#W+;#o;U854;i854,1;e
?ROGUE;w1457,2275,9776,;o2946,1,;n1787
?HUNTER;#o;w1457,2511,10178,;n584;r2974;x{12,0,1;M{0.0600
#WL27;w1457,2637,9957,;z1438;Z1439,;S702,0
w1438,951,8694,;t6344;n1788;a6341
#o;#LL27;w1438,951,8694,;t6343;qo6343;n1788
w1438,841,8641,;t6341;n198;a6342
w1438,841,8641,;F210;n198]] },
    { "F", "01-06 Northshire", 1, 6, "06-11 Elwynn Forest", "", [[
w1429,-136,-8933,;a783;n1789
?WARRIOR;w1429,-75,-8872,35;V;n1790;w1429,-113,-8902,;r6673;n1791;w1429,-208,-8918,;m1792
#LL1;w1429,-163,-8903,;t783;a7;n1793
w1429,-137,-8934,;a5261;n1789
#LL2;w1429,-163,-8869,;t5261;a33;n1794
?PRIEST/MAGE/WARLOCK;#W+;w1429,-68,-8875,40;w1429,-113,-8902,;o159,10,;n1790
#s;#LL3;w1429,-167,-8825,0;w1429,-51,-8836,0;w1429,-130,-8852,0;Ww1429,-167,-8825,45;Ww1429,-143,-8809,45;Ww1429,-101,-8811,45;Ww1429,-91,-8794,45;Ww1429,-78,-8797,45;Ww1429,-77,-8825,45;Ww1429,-58,-8819,45;Ww1429,-51,-8836,45;Ww1429,-72,-8865,45;Ww1429,-51,-8882,45;Ww1429,-75,-8908,45;Ww1429,-87,-8888,45;Ww1429,-120,-8872,45;Ww1429,-130,-8852,45;c33,1;m1792;m1795
#l;w1429,-117,-8790,0;w1429,-173,-8796,0;w1429,-116,-8749,0;w1429,-117,-8790,45;w1429,-109,-8780,45;w1429,-117,-8770,45;w1429,-141,-8784,45;w1429,-168,-8783,45;w1429,-173,-8796,45;w1429,-194,-8782,45;w1429,-204,-8765,45;w1429,-194,-8753,45;w1429,-160,-8751,45;w1429,-116,-8749,45;U247834;o247834,1,91741;a91741;c7,1;m1796
#o;qc33;w1429,-163,-8869,;t33<WARRIOR/PALADIN/ROGUE/HUNTER;t2<WARRIOR/PALADIN/ROGUE/HUNTER;t33<!WARRIOR !PALADIN !ROGUE !HUNTER;t1<!WARRIOR !PALADIN !ROGUE !HUNTER;n1794
#W+;w1429,-137,-8914,10;w1429,-176,-8881,10
w1429,-186,-8875,;t91741;a92124;n1677
w1429,-183,-8882,;t92124;n1797
w1429,-186,-8875,;a91743;n1677
#l;w1429,-117,-8790,0;w1429,-173,-8796,0;w1429,-116,-8749,0;w1429,-117,-8790,45;w1429,-109,-8780,45;w1429,-117,-8770,45;w1429,-141,-8784,45;w1429,-168,-8783,45;w1429,-173,-8796,45;w1429,-194,-8782,45;w1429,-204,-8765,45;w1429,-194,-8753,45;w1429,-160,-8751,45;w1429,-116,-8749,45;c7,1;c91743,1;m1796
#QL3;w1429,-163,-8869,;t33<WARRIOR/PALADIN/ROGUE/HUNTER;t2<WARRIOR/PALADIN/ROGUE/HUNTER;t33<!WARRIOR !PALADIN !ROGUE !HUNTER;t1<!WARRIOR !PALADIN !ROGUE !HUNTER;n1794
?PRIEST/MAGE/WARLOCK;w1429,-113,-8902,;o159,10,;n1790
?!PRIEST !MAGE !WARLOCK !ROGUE;w1429,-120,-8898,;V;n1798
?ROGUE;#o;w1429,-104,-8909,;V;n1799;e
?ROGUE;#WL4;#o;U2139;i2139,1;e
?ROGUE;#WL4;#o;U2134;i2134,1;e
#LL4;w1429,-163,-8903,;t7;a15;a3100<Human WARRIOR;a3101<Human PALADIN;a3102<Human ROGUE;a3103<Human PRIEST;a3104<Human MAGE;a3105<Human WARLOCK;a92479<Human HUNTER;n1793
?WARLOCK;w1429,-137,-8934,;a18;n1789
?WARLOCK;w1429,-196,-8927,;t3105;a1598;r348;n1800
?WARLOCK;w1429,-433,-8958,;c1598,1
?WARLOCK;#W+;w1429,-184,-8946,0;k;n166
?WARLOCK;w1429,-196,-8927,;t1598;n1800
#W+;c91743,1
?PRIEST/WARRIOR;#l;w1429,-112,-8780,0;w1429,-208,-8729,0;w1429,-229,-8820,0;w1429,-112,-8780,45;w1429,-104,-8753,45;w1429,-96,-8723,45;w1429,-88,-8710,45;w1429,-71,-8692,45;w1429,-119,-8682,45;w1429,-132,-8705,45;w1429,-158,-8722,45;w1429,-175,-8741,45;w1429,-208,-8729,45;w1429,-208,-8747,45;w1429,-237,-8763,45;w1429,-272,-8768,45;w1429,-252,-8821,45;w1429,-229,-8820,45;c15,1;m1801
#l;#LL5;w1429,-112,-8780,0;w1429,-208,-8729,0;w1429,-229,-8820,0;w1429,-112,-8780,45;w1429,-104,-8753,45;w1429,-96,-8723,45;w1429,-88,-8710,45;w1429,-71,-8692,45;w1429,-119,-8682,45;w1429,-132,-8705,45;w1429,-158,-8722,45;w1429,-175,-8741,45;w1429,-208,-8729,45;w1429,-208,-8747,45;w1429,-237,-8763,45;w1429,-272,-8768,45;w1429,-252,-8821,45;w1429,-229,-8820,45;x3,1110,;c91743,1;m1801
?!HUNTER WARRIOR;#W+;w1429,-120,-8898,;V;n1798
?HUNTER;w1429,-113,-8902,;V;n1790
#LL6;#QL5;w1429,-163,-8903,;t15;a21;n1793
qc91743;w1429,-186,-8875,;t91743;a91745;n1677
qd91743;w1429,-186,-8875,;a91745;n1677
?MAGE;#o;#W+;w1429,-158,-8902,12;w1429,-164,-8892,12;w1429,-174,-8880,12;w1429,-183,-8868,6;w1429,-189,-8871,6;w1429,-186,-8881,6;w1429,-177,-8877,6;w1429,-180,-8863,10;w1429,-188,-8852,12
?MAGE;w1429,-188,-8852,;t3104;R;n1802
?PRIEST;#o;#W+;w1429,-176,-8882,15;w1429,-193,-8870,10
?PRIEST;w1429,-193,-8854,;t3103;R;n1803
?WARRIOR/PALADIN;#o;#W+;w1429,-186,-8907,15<WARRIOR;w1429,-186,-8907,15<PALADIN
?WARRIOR;w1429,-208,-8918,;t3100;R;n1791
?PALADIN;w1429,-215,-8915,;t3101;R;n1804
?WARRIOR;w1429,-137,-8934,;a18;n1789
?HUNTER;w1429,-242,-8884,;n1805;t92479;R
?WARLOCK;w1429,-196,-8927,;r172;n1800
#l;w1429,-289,-9069,0;w1429,-388,-9001,0;w1429,-289,-9069,30;w1429,-335,-9109,30;w1429,-377,-9074,30;w1429,-388,-9001,30;w1429,-334,-9029,30;c18,1;m1806
?ROGUE;#o;#l;w1429,-289,-9069,0;w1429,-388,-9001,0;w1429,-289,-9069,30;w1429,-335,-9109,30;w1429,-377,-9074,30;w1429,-388,-9001,30;w1429,-334,-9029,30;x4,0,
w1429,-136,-8933,;t18<ROGUE/WARLOCK;t1<ROGUE/WARLOCK;t18<PRIEST;t2<PRIEST;t18<WARRIOR;t3<WARRIOR;t18<PALADIN;t4<PALADIN;t18<MAGE;t5<MAGE;t18<!WARRIOR !PRIEST !MAGE !ROGUE !WARLOCK !PALADIN;a3903;a6;n1789
?PALADIN;#WL7;#o;U5579;i5579,1;e
?ROGUE;#WL7;#o;U2224;i2224,1;e
?WARRIOR;#WL7;#o;U1161;i1161,1;e
#o;qo91745;w1429,-102,-8684,;n1807;t91745;a91752
#o;qd91745;w1429,-102,-8684,;n1807;a91752
#o;#WL8;w1429,-118,-8682,20
#WL8;qo91752;w1429,-173,-8588,;c91752,1;n1808
#WL8;qo91743;c91743,1
#l;#LL8;w1429,-123,-8670,0;w1429,-153,-8615,0;w1429,-217,-8561,0;w1429,-123,-8670,30;w1429,-127,-8654,30;w1429,-134,-8640,30;w1429,-145,-8640,30;w1429,-144,-8630,30;w1429,-153,-8615,30;w1429,-139,-8602,30;w1429,-153,-8573,30;w1429,-148,-8558,30;w1429,-199,-8533,30;w1429,-217,-8561,30;c21,1;m1809
#l;qo91743;w1429,-123,-8670,0;w1429,-153,-8615,0;w1429,-217,-8561,0;w1429,-123,-8670,30;w1429,-127,-8654,30;w1429,-134,-8640,30;w1429,-145,-8640,30;w1429,-144,-8630,30;w1429,-153,-8615,30;w1429,-139,-8602,30;w1429,-153,-8573,30;w1429,-148,-8558,30;w1429,-199,-8533,30;w1429,-217,-8561,30;c91743,1;m1809;m1801
qo91752;w1429,-173,-8588,;c91752,1;n1808
w1429,-224,-8850,;t3903;a3904<PRIEST/MAGE;n1810
?ROGUE;w1429,-211,-8863,;t3102;r1784;r921;n1811
?PRIEST/MAGE;#l;w1429,-289,-9069,0;w1429,-388,-9001,0;w1429,-289,-9069,30;w1429,-335,-9109,30;w1429,-377,-9074,30;w1429,-388,-9001,30;w1429,-334,-9029,30;c3904,1
w1429,-461,-9056,;c6,1;m1812
?ROGUE;#o;#l;#QL9;w1429,-289,-9069,0;w1429,-388,-9001,0;w1429,-289,-9069,30;w1429,-335,-9109,30;w1429,-377,-9074,30;w1429,-388,-9001,30;w1429,-334,-9029,30;x5,0,;m1806
#o;#W+;k;n166
?PRIEST/MAGE;w1429,-224,-8850,;t3904;a3905;n1810
w1429,-136,-8933,;t6<WARRIOR/ROGUE/PALADIN/HUNTER;t2<WARRIOR/ROGUE/PALADIN/HUNTER;t6<!WARRIOR !ROGUE !PALADIN !HUNTER;t1<!WARRIOR !ROGUE !PALADIN !HUNTER;n1789
#o;w1429,-163,-8903,;t91752;a91758;n1793;qo91752
#o;w1429,-163,-8903,;a91758;n1793;qd91752
#LL7;w1429,-163,-8903,;t21<ROGUE/HUNTER;t1<ROGUE/HUNTER;t21<WARRIOR/PALADIN;t2<WARRIOR/PALADIN;t21<!WARRIOR !PALADIN !ROGUE !HUNTER;t3<!WARRIOR !PALADIN !ROGUE !HUNTER;a54;a96627;n1793
#o;qc91743;w1429,-186,-8875,;t91743;a91745;n1677
#o;qd91743;w1429,-186,-8875,;a91745;n1677
?PRIEST/MAGE;#o;#W+;w1429,-186,-8902,15;w1429,-162,-8896,10
?PRIEST/MAGE;w1429,-182,-8902,;t3905;t1;n1813
?PRIEST;w1429,-193,-8854,;a5623;n1803
#o;qo91745;w1429,-102,-8684,;n1807;t91745;a91752
#o;qd91745;w1429,-102,-8684,;n1807;a91752
#o;#WL8;w1429,-118,-8682,20
qo91752;w1429,-173,-8588,;c91752,1;n1808
#W+;k;n166
#o;w1429,-163,-8903,;t91752;a91758;n1793;qo91752
#o;w1429,-163,-8903,;a91758;n1793;qd91752
qo91758;w1429,-242,-8884,;n1805;t91758;a91772
qd91758;w1429,-242,-8884,;n1805;a91772
#WL10;U247970
#WL10;qo91772;w1429,-46,-9045,5;U247970;c91772,1
#LL10;w1429,-46,-9045,;a2158;n1814]] },
    { "F", "06-11 Elwynn Forest", 6, 11, "11-13 Loch Modan", "", [[
?skip ROGUE;#WL1;k;n166;S87,0
#WL2;qo91772;U247970;c91772,1
#WL2;i247841,1;U247841
#WL2;i247846,1;U247846
#WL2;i247840,1;U247840
#LL2;w1429,-23,-9405,;t96627;a95998;n1815
w1429,-23,-9402,;c95998,1;c95998,2
w1429,-23,-9405,;t95998;a96626;a97924;n1815
w1429,-23,-9405,;t95998;a96626;a97921;n1815
w1429,-23,-9405,;t95998;a96626;a97923;n1815
w1429,-23,-9405,;t95998;a96626;n1815
#l;qo91772;w1429,-78,-9141,55;w1429,-44,-9246,55;w1429,9,-9328,55;w1429,66,-9374,55;U247970;c91772,1
?WARRIOR/ROGUE/PALADIN;w1429,88,-9457,;r2018;n1816
?WARRIOR;#o;w1429,94,-9465,;V;o2488,1,;n1817;M{0.0536;e
?WARRIOR;#W+;#o;U2488;i2488,1;e
?ROGUE;#o;w1429,94,-9465,;V;n1817;e
?ROGUE;#LL3;#WL4;#o;U2490;i2490,1;e
?ROGUE;#WL4;#o;U2494;i2494,1;e
?PALADIN;#o;w1429,94,-9465,;V;o2493,1,;n1817;e
?PALADIN;#W+;#o;U2493;i2493,1;e
?MAGE/PRIEST/WARLOCK;#o;#W+;w1429,88,-9462,;V;n1818
qo91772;w1429,74,-9466,;t54;t91772;a62;a91775;n1819
qd91772;w1429,74,-9466,;t54;a62;a91775;n1819
#LL1;w1429,74,-9466,;t54;a62;n1819
w1429,32,-9460,;a60;n1820
#LL4;w1429,16,-9463,;t2158<ROGUE/WARRIOR;t1<ROGUE/WARRIOR;t2158<!ROGUE !WARRIOR;t2<!ROGUE !WARRIOR;B1821;n685
w1429,-6,-9467,;r2550;t96626;n1822;M{0.0100
#o;qc96626;w1429,-6,-9467,;t96626;n1822
#o;x6,0,
?ROGUE;#o;w1429,10,-9465,;V;o2946,1,;n1823;e
?ROGUE;#o;#s;#LL5;U2946;i2946,1;e
?ROGUE;#o;#s;#LL6;#QL5;i2946,1
?WARLOCK;#o;#W+;w1429,-6,-9460,5
?WARLOCK;w1429,-5,-9473,;R;n1686
?WARLOCK;w1429,-6,-9467,;V;n1824;M{0.0100;i16321,{1;r20397
?MAGE/ROGUE/PRIEST;#o;#W+;w1429,13,-9480,9
?MAGE;n1825;w1429,34,-9472,;R
?PRIEST;n1687;w1429,33,-9461,;t5623;a5624;R
?ROGUE;M{0.01;n1688;w1429,13,-9466,;R
?WARRIOR/ROGUE;w1429,16,-9463,;V<WARRIOR;V<ROGUE;o414,20,;n685;i414,{7
?WARRIOR;w1429,109,-9462,;R;n1683
?PALADIN;w1429,109,-9468,;R;n1684
?ROGUE;#QL6;w1429,73,-9496,;a47;n1826
?HUNTER;#o;w1429,75,-9480,;o2506,1,;n1827;M{0.0281;e
?HUNTER;w1438,969,9822,;V;n1726
?HUNTER;#W+;U2506;i2506,1
?HUNTER;w1429,107,-9472,;R;n1685
?PRIEST;w1429,-136,-9515,;c5624,1;n1828
#s;#l;#LL7;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;Ww1429,454,-9915,40;Ww1429,387,-9945,40;Ww1429,372,-9912,40;Ww1429,419,-9881,40;o769,4,86;m1829
#o;#LL8;#WL9;#QL7;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;o769,10,86;m1829
#o;#WL9;#QL8;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;o769,50,86;m1829
a85;w1429,338,-9890,;n1830;a88;w1429,332,-9895,;n1831
?WARRIOR/PALADIN/ROGUE;#o;#LL10;#WL11;o2835,1,;i2862,{1<ROGUE/WARRIOR;i3239,{1<PALADIN;r2018
?WARRIOR/PALADIN/ROGUE;#o;#LL12;#WL11;#QL10;o2862,5,<ROGUE/WARRIOR;o3239,5,<PALADIN;o2835,5,;i2835,1;r2018
?WARRIOR/PALADIN/ROGUE;#o;#WL11;#QL12;U2862<ROGUE/WARRIOR;U3239<PALADIN;i2862,1<ROGUE/WARRIOR;i3239,1<PALADIN;r2018
#o;#WL11;qn91775;w1429,223,-9916,0;c60,1;c47,1;m1832;m1833
#o;#WL11;qo91775;w1429,223,-9916,0;c60,1;c47,1;c91775,2;m1832;m1833
#LL11;w1429,38,-9924,;t85;a86;n1834
w1429,38,-10014,;a106;n1835
#o;#WL13;w1429,65,-10008,;V<PRIEST/WARLOCK/MAGE;V<!PRIEST !WARLOCK !MAGE;n1836;S64,1
?WARRIOR/PALADIN/ROGUE;#o;#LL14;#WL13;o2835,1,;i2862,{1<ROGUE/WARRIOR;i3239,{1<PALADIN;r2018
?WARRIOR/PALADIN/ROGUE;#o;#LL15;#WL13;#QL14;o2862,5,<ROGUE/WARRIOR;o3239,5,<PALADIN;o2835,5,;i2835,1;r2018
?WARRIOR/PALADIN/ROGUE;#o;#WL13;#QL15;U2862<ROGUE/WARRIOR;U3239<PALADIN;i2862,1<ROGUE/WARRIOR;i3239,1<PALADIN;r2018
#o;#WL13;qn91775;w1429,223,-9916,0;c60,1;c47,1;m1832;m1833
#o;#WL13;qo91775;w1429,223,-9916,0;c60,1;c47,1;c91775,2;m1832;m1833
#LL13;w1429,500,-9930,;t106;a111;n1837
#LL9;#QL7;w1429,338,-9890,;t86;a84;n1830
w1429,323,-9880,;t111;a107;n1838
?WARRIOR/PALADIN/ROGUE;#o;#LL16;#WL17;o2835,1,;i2862,{1<ROGUE/WARRIOR;i3239,{1<PALADIN;r2018;S87,0
?WARRIOR/PALADIN/ROGUE;#o;#LL18;#WL17;#QL16;o2862,5,<ROGUE/WARRIOR;o3239,5,<PALADIN;o2835,5,;i2835,1;r2018;S87,0
?WARRIOR/PALADIN/ROGUE;#o;#WL17;#QL18;U2862<ROGUE/WARRIOR;U3239<PALADIN;i2862,1<ROGUE/WARRIOR;i3239,1<PALADIN;r2018;S87,0
#s;#l;#LL19;qn91775;w1429,223,-9916,0;Ww1429,177,-9858,35;Ww1429,176,-9902,35;Ww1429,223,-9916,35;Ww1429,260,-9865,35;Ww1429,216,-9831,35;c60,1;c47,1;m1832;m1833
#s;#l;#LL20;qo91775;w1429,223,-9916,0;Ww1429,177,-9858,35;Ww1429,176,-9902,35;Ww1429,223,-9916,35;Ww1429,260,-9865,35;Ww1429,216,-9831,35;c60,1;c47,1;c91775,2;m1832;m1833
w1429,38,-9924,;t84;a87;n1834
w1429,181,-9842,15;w1429,150,-9794,;c62,1
w1429,87,-9746,;c87,1;m1839
qo91775;w1429,91,-9788,;c91775,1;m1840
?WARRIOR;#o;#WL17;S87,0
#l;w1429,223,-9916,0;w1429,177,-9858,35;w1429,176,-9902,35;w1429,223,-9916,35;w1429,260,-9865,35;w1429,216,-9831,35;x7,1140,;m1832;m1833;qc91775
#l;w1429,223,-9916,0;w1429,177,-9858,35;w1429,176,-9902,35;w1429,223,-9916,35;w1429,260,-9865,35;w1429,216,-9831,35;x7,1815,;m1832;m1833;qC91775
#LL21;w1429,338,-9890,;t87;n1830
#o;#LL22;#WL17;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;o769,10,2178;m1829;S57,0
#o;#WL17;#QL22;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;o769,50,2178;m1829;S57,0
#WL17;k;n166
#LL17;w1429,73,-9496,;t47;a40;n1826
qc91775;w1429,74,-9466,;t62;a76;t40;a35;t91775;a91777;n1819
qd91775;w1429,74,-9466,;a91777;n1819
w1429,74,-9466,;t62;a76;t40;a35;n1819
?WARRIOR/ROGUE/PALADIN;#o;#WL23;w1429,94,-9465,;V;n1817;e<ROGUE;e<WARRIOR;e<PALADIN
?WARRIOR;#o;w1429,94,-9465,;V;o2488,1,;n1817;e
?WARRIOR;#WL23;#o;U2488;i2488,1;e
?ROGUE;#o;w1429,94,-9465,;V;o2490,1,;n1817;e
?ROGUE;#LL24;#o;U2490;i2490,1;e
?ROGUE;#QL24;#o;w1429,94,-9465,;V;o2494,1,;n1817;e
?ROGUE;#WL23;#o;U2494;i2494,1;e
?PALADIN;#o;w1429,94,-9465,;V;o2493,1,;n1817;e
?PALADIN;#WL23;#o;U2493;i2493,1;e
?WARRIOR/PRIEST;#LL23;#QL25;w1429,32,-9460,;t60;a61;t107;a112;n1820
#o;x8,0,
?HUNTER;w1429,107,-9472,;R;n1685
?WARRIOR;w1429,109,-9462,;R;n1683
?PALADIN;w1429,109,-9468,;R;n1684
?WARLOCK;#o;#W+;w1429,5,-9467,10
?WARLOCK;w1429,-5,-9473,;n1686;R
?WARLOCK;w1429,-6,-9467,;V;n1824;M{0.100;i16302,{1;r20270
?MAGE/PRIEST/ROGUE/WARRIOR/PALADIN;#o;#W+;w1429,13,-9480,9
?MAGE;n1825;w1429,34,-9472,;R
?PRIEST;w1429,33,-9461,;n1687;t5624;R
?ROGUE;n1688;w1429,13,-9466,;R
?ROGUE/WARRIOR/PALADIN;M{0.01;n1841;w1429,29,-9457,;r3273
?PRIEST;#LL26;w1429,10,-9465,;V;n1823;M{0.1250
#W+;w1429,16,-9463,;V<!WARRIOR !ROGUE !PALADIN !HUNTER;V<WARRIOR/ROGUE;V<PALADIN/HUNTER;n685
#o;#LL27;#WL28;w1429,-278,-9396,0;w1429,-333,-9350,0;w1429,-436,-9336,0;w1429,-514,-9344,0;o2672,10,2178;m1842;S54,0
#o;#WL28;#QL27;w1429,-278,-9396,0;w1429,-333,-9350,0;w1429,-436,-9336,0;w1429,-514,-9344,0;o2672,50,2178;m1842;S54,0
w1429,-113,-9379,;a99127;n1843
w1429,-117,-9382,;a99143;n1844
#l;w1429,-148,-9289,40;w1429,-120,-9465,40;w1429,-197,-9479,40;c99127,1
w1429,-113,-9379,;t99127;a99128;n1843
#l;w1429,-229,-9455,0;w1429,-458,-9413,0;w1429,-347,-9488,0;w1429,-229,-9455,50;w1429,-270,-9448,50;w1429,-344,-9385,50;w1429,-420,-9410,50;w1429,-449,-9378,50;w1429,-458,-9413,50;w1429,-486,-9441,50;w1429,-439,-9491,50;w1429,-392,-9484,50;w1429,-381,-9471,50;w1429,-347,-9488,50;c99128,2;m1845;c99128,1;m1846;c112,1;m1845;m1846;c99143,1
#l;w1429,-229,-9455,0;w1429,-458,-9413,0;w1429,-347,-9488,0;w1429,-229,-9455,50;w1429,-270,-9448,50;w1429,-344,-9385,50;w1429,-420,-9410,50;w1429,-449,-9378,50;w1429,-458,-9413,50;w1429,-486,-9441,50;w1429,-439,-9491,50;w1429,-392,-9484,50;w1429,-381,-9471,50;w1429,-347,-9488,50;c99143,1
qc99143;w1429,-117,-9382,;t99143;n1844
w1429,-113,-9379,;t99128;a99129;n1843
?WARRIOR/PALADIN/ROGUE;#o;#LL29;#WL30;o2835,1,;i2862,{1<ROGUE/WARRIOR;i3239,{1<PALADIN;r2018;m1833
?WARRIOR/PALADIN/ROGUE;#o;#LL31;#WL30;#QL29;o2862,5,<ROGUE/WARRIOR;o3239,5,<PALADIN;o2835,5,;i2835,1;r2018
?WARRIOR/PALADIN/ROGUE;#o;#WL30;#QL31;U2862<ROGUE/WARRIOR;U3239<PALADIN;i2862,1<ROGUE/WARRIOR;i3239,1<PALADIN;r2018
?WARRIOR/ROGUE;#o;#LL28;#WL30;#QL32;w1429,-604,-9180,15
#LL30;w1429,-589,-9131,15;w1429,-572,-9117,15;w1429,-561,-9101,;c76,1
qo91777;w1429,-595,-9072,;c91777,1;m1847
qo91777;w1429,-620,-9051,;c91777,2;m1848
#W+;qc91777;w1429,-590,-9208,10;w1429,-508,-9249,10;w1429,-494,-9208,10;w1429,-493,-9157,18
qc91777;w1429,-136,-8914,10;w1429,-186,-8875,;n1849;t91777
#WL33;qd91777;w1429,-440,-9118,25;w1429,-468,-9147,10;w1429,-497,-9173,20
?WARRIOR/PALADIN/ROGUE;#o;#LL34;#WL33;o2835,1,;i2862,{1<ROGUE/WARRIOR;i3239,{1<PALADIN;r2018;m1833;S54,1
?WARRIOR/PALADIN/ROGUE;#o;#LL35;#WL33;#QL34;o2862,5,<ROGUE/WARRIOR;o3239,5,<PALADIN;o2835,5,;i2835,1;r2018;S54,1
?WARRIOR/PALADIN/ROGUE;#o;#WL33;#QL35;U2862<ROGUE/WARRIOR;U3239<PALADIN;i2862,1<ROGUE/WARRIOR;i3239,1<PALADIN;r2018;S54,1
#o;#LL36;#WL33;w1429,-610,-9186,15;S54,1
#o;#LL37;#WL33;#QL36;w1429,-872,-9501,0;w1429,-799,-9418,0;w1429,-677,-9437,0;o2672,10,2178;m1850
#o;#WL33;#QL37;w1429,-872,-9501,0;w1429,-799,-9418,0;w1429,-677,-9437,0;o2672,50,2178;m1850
#o;#WL33;m1851
?MAGE;#LL33;#QL38;w1429,-1032,-9610,;t35;a37;a52;n1852
?ROGUE/PRIEST;#WL39;c52,1;m1853;c52,2;m1851
#o;#LL40;#WL41;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,10,2178;m1850;m1853
#o;#WL41;#QL40;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,50,2178;m1850;m1853
#LL41;w1429,-986,-9336,;t37;a45
#o;#LL42;#WL39;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,10,2178;m1853;S88,0
#o;#WL39;#QL42;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,50,2178;m1853;S88,0
#LL39;w1429,-1289,-9470,;a5545;n1854
?ROGUE;#o;w1429,-1355,-9469,;V;n1855;S88,1
#o;#LL43;#WL44;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,10,2178;m1853;S86,0
#o;#WL44;#QL43;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,50,2178;m1853;S86,0
#WL44;c52,1;m1853;c52,2;m1851;S86,0
#W+;w1429,-1258,-9217,0;w1429,-1246,-9329,0;w1429,-1362,-9310,0;c5545,1
?PALADIN;#LL44;w1429,-1234,-9224,;t45;a71
?!PALADIN;#LL44;w1429,-1234,-9224,;t45;a71
#o;#LL45;#WL46;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,10,2178;m1853
#o;#WL46;#QL45;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,50,2178;m1853
#WL46;c52,1;m1853;c52,2;m1851
#l;w1429,-1258,-9217,0;w1429,-1246,-9329,0;w1429,-1362,-9310,0;w1429,-1258,-9217,40;w1429,-1272,-9187,40;w1429,-1230,-9150,40;w1429,-1271,-9147,40;w1429,-1272,-9187,40;w1429,-1258,-9217,40;w1429,-1233,-9252,40;w1429,-1246,-9329,40;w1429,-1250,-9362,40;w1429,-1285,-9365,40;w1429,-1296,-9389,40;w1429,-1338,-9331,40;w1429,-1354,-9354,40;w1429,-1362,-9310,40;w1429,-1303,-9309,40;w1429,-1258,-9217,40;w1429,-1354,-9354,40;w1429,-1362,-9310,40;c5545,1
#LL46;w1429,-1289,-9470,;t5545;n1854
?!WARLOCK;w1429,-1222,-9532,;a83;n1856
#o;#LL47;#WL48;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,10,2178;m1853
#o;#WL48;#QL47;w1429,-1022,-9513,0;w1429,-973,-9450,0;w1429,-950,-9358,0;o2672,50,2178;m1853
#WL49;c52,1;m1853;c52,2;m1851
w1429,-1120,-9604,;a91733;n1857
c91733,2;w1429,-1043,-9708,
c91733,1;w1429,-1127,-9849,
#LL49;c91733,3;w1429,-1148,-9949,
G3;w1429,-1120,-9931,;U247826;o247826,1,91740;a91740;m1858
#l;w1429,-1154,-9664,0;w1429,-1258,-9750,0;w1429,-1496,-9415,0;w1429,-1154,-9664,55;w1429,-1145,-9733,55;w1429,-1189,-9776,55;w1429,-1258,-9750,55;w1429,-1291,-9715,55;w1429,-1489,-9558,55;w1429,-1496,-9415,55;c52,1;m1853;c52,2;m1851
?WARLOCK/WARRIOR/ROGUE;#WL50;U1972;o1972,1,184;a184
?!WARLOCK;#W+;c83,1;m1859;qo83
#LL51;w1429,-870,-9768,;c88,1;m1860
#LL52;w1429,-912,-9736,60;w1429,-828,-9733,60;w1429,-832,-9824,60;w1429,-922,-9812,60;w1429,-912,-9736,60;w1429,-828,-9733,60;w1429,-832,-9824,60;w1429,-922,-9812,60;w1429,-912,-9736,60;w1429,-828,-9733,60;w1429,-832,-9824,60;w1429,-922,-9812,60;w1429,-870,-9768,;c83,1;m1859;qo83
n1852;w1429,-1032,-9610,;t52;t71;a39;a109;x{9,0,1
#LL48;w1429,-1032,-9610,;t52;t71;a39;n1852
w1429,-1120,-9604,;t91733;n1857
?WARLOCK/WARRIOR/ROGUE/HUNTER;qC91740;w1429,-878,-9779,;x9,3510,<WARLOCK/HUNTER;x9,3420,<WARRIOR/ROGUE
?WARLOCK/WARRIOR/ROGUE/HUNTER;#LL50;qc91740;w1429,-878,-9779,;x9,2670,<WARLOCK/HUNTER;x9,2580,<WARRIOR/ROGUE
?!WARLOCK ROGUE;#LL53;#WL54;k;n166;Z1433,
?!WARLOCK WARLOCK;#o;w1429,-1222,-9532,;t83;n1856;qc83
#o;#W+;s798
#o;qc91740;w1429,-1406,-9776,;n1861;t91740
?!WARLOCK;#o;#LL55;#WL54;#QL53;w1429,-1396,-9617,0;w1429,-1540,-9592,0;w1429,-1576,-9684,0;w1429,-1493,-9695,0;o2672,10,2178;m1853
?!WARLOCK;#o;#WL54;#QL55;w1429,-1396,-9617,0;w1429,-1540,-9592,0;w1429,-1576,-9684,0;w1429,-1493,-9695,0;o2672,50,2178;m1853
?!WARLOCK;#LL54;w1433,-1949,-9583,;z1433
?!WARLOCK;#o;w1433,-1906,-9607,;a244;n1862;x{11,0,1
?!WARLOCK;#WL56;k;n166
?!WARLOCK;#o;w1433,-2238,-9444,;t244;n1863;qo244;x{11,0,1
?!WARLOCK PALADIN;#LL56;w1433,-2235,-9435,;P657;n180
#o;#WL57;h
?WARRIOR/ROGUE;#o;#WL58;M}0.50
#LL57;w1429,32,-9460,;t112;a114;n1820
?WARRIOR/ROGUE;#o;#W+;w1429,13,-9480,9
?WARRIOR/ROGUE;w1429,29,-9457,;r3273;n1841
?ROGUE;#o;#LL59;w1429,13,-9466,;r674;r2983;n1688;x{10,0,1
w1429,74,-9466,;t39;t76;a239;a59<WARLOCK;a109;n1819
#s;#LL60;w1429,94,-9465,;V;n1817;M}0.75
w1429,88,-9457,;a1097;n1816
#o;#WL61;w1429,-82,-9382,5
#o;w1429,-70,-9380,;qc91746;t91746;n1864
#o;w1429,-70,-9380,;qc97924;t97924;n1864
#o;#LL61;w1429,-70,-9380,;qc91751;t91751;n1864
?WARLOCK/WARRIOR/HUNTER;#o;#QL60;x10,0,
?HUNTER;w1429,107,-9472,;n1865;a94792;R
?HUNTER;#l;w1429,28,-9768,40;w1429,-36,-9814,40;U266158;c94792,1;m1866
?HUNTER;w1429,107,-9472,;n1865;t94792;a94863
?HUNTER;#l;w1429,-557,-9524,40;w1429,-626,-9431,40;U266253;c94863,1;m1850
?HUNTER;w1429,107,-9472,;n1865;t94863;a94864
?HUNTER;#l;w1429,-15,-9798,40;w1429,-147,-9784,40;w1429,-325,-9844,40;U266254;c94864,1;m1851
?HUNTER;w1429,107,-9472,;n1865;t94864;a94793
?HUNTER;w1429,85,-9476,;n1867;t94793;R
?WARRIOR;w1429,109,-9462,;a1638;R;n1683;M{0.5
?WARRIOR;#o;w1429,109,-9462,;a1638;n1683
?PALADIN;#o;#QL60;w1429,109,-9468,;R;n1684;x{10,0,1
?PALADIN;#o;#QL60;w1429,109,-9468,;a2998;R;n1684;x{12,0,1
?WARLOCK;#o;#W+;w1429,5,-9467,10
?WARLOCK;R;w1429,-5,-9473,;n1686;a1685;w1429,-9,-9473,;n1868
?MAGE/PRIEST;#o;#W+;#QL60;w1429,19,-9476,10;x{10,0,1
?PRIEST;#o;#QL60;w1429,33,-9461,;a94774;R;n1687;x{10,0,1
?MAGE;#o;#QL60;w1429,34,-9472,;R;n1825;x{10,0,1
?skip;#o;#QL60;w1429,13,-9466,;r674;r2983;n1688
?!WARLOCK;#o;#WL62;X59
w1429,73,-9496,;t99129;n1826
?skip;c99130,1;c99130,2;m1829
?skip;w1429,73,-9496,;t99130;a99131;n1826;w1429,-113,-9379,;t99131;n1843
#o;#LL63;#WL64;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;o769,10,2178;m1829
#o;#WL64;#QL63;w1429,407,-9917,0;w1429,457,-9826,0;w1429,280,-9972,0;w1429,87,-9953,0;w1429,225,-9751,0;w1429,92,-9548,0;o769,50,2178;m1829
#o;#W+;#QL60;w1429,38,-10014,50
#LL58;#QL60;w1429,38,-10014,;t114;n1835
#LL62;w1429,332,-9895,;t88<ROGUE/HUNTER;t1<ROGUE/HUNTER;t88<WARRIOR/PALADIN;t2<WARRIOR/PALADIN;t88<!ROGUE !HUNTER !WARRIOR !PALADIN;t3<!ROGUE !HUNTER !WARRIOR !PALADIN;n1831
?!WARRIOR !WARLOCK;#o;#WL64;x9,4510,;i1971,1
?!WARRIOR !WARLOCK;#o;#WL64;x9,5110,;i1971,{1
#o;#WL64;w1429,674,-9704,80
?WARRIOR/PALADIN;#LL64;t239;a11<WARLOCK;w1429,694,-9663,;n1869;a176<WARLOCK;w1429,683,-9668,<WARLOCK
?WARLOCK;#WL65;U1307;o1307,1,123;a123;m1870
?WARLOCK;#W+;c11,1;m1871;m1872
?WARLOCK;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,636,-10113,;c176,1;m1873
?WARLOCK;#LL65;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,636,-10113,;c11,1;m1871;m1872;qo11
?WARLOCK;w1429,694,-9663,;t11;n1869
?!WARRIOR !WARLOCK !HUNTER;#o;#WL66;x9,4575,;i1971,1
?!WARRIOR !WARLOCK !HUNTER;#o;#WL66;x9,5175,;i1971,{1
?!WARLOCK;#o;#WL66;X123
?!HUNTER;#WL66;w1436,918,-9852,;z1436
?!HUNTER;#o;a64;t184;w1436,918,-9852,;n1874;a151;a36;w1436,919,-9853,;n1875;qo184
?!HUNTER;#LL66;a64;w1436,918,-9852,;n1874;a151;a36;w1436,919,-9853,;n1875
?!HUNTER;#o;#W+;qo151
?!HUNTER;#s;#LL67;w1436,1055,-10129,;a9;n1876
?!HUNTER;w1436,1042,-10112,;t36;a38;a22;n1877
?!HUNTER;#QL67;w1436,1045,-10509,;x9,5775,;S108,0
?skip;#W+;k;n166
t109;a12<!HUNTER;w1436,1045,-10509,;n175;a102<!HUNTER;w1436,1042,-10511,<!HUNTER;n1878<!HUNTER
?Human;#o;w1436,1055,-10129,;x10,0,
w1436,1022,-10501,;a6181<Human;n1879;qa6181<Human
?Human;w1436,1037,-10628,;t6181;a6281;n177
#LL68;w1436,1037,-10628,;f2;n177
?PALADIN;w1453,625,-8858,;t61;n1880
?ROGUE;#o;w1453,596,-8832,;o3107,1,;n1066;x{10,5890,1;e
?ROGUE;#o;w1453,596,-8832,;o2946,1,;n1066;e
?ROGUE;#o;#WL69;U3107;i3107,1;e;x{11,0,1
?ROGUE;#o;#WL69;U2946;i2946,1;e
?WARLOCK/MAGE/WARRIOR/ROGUE;#o;w1453,613,-8796,;R<WARLOCK/MAGE;R<ROGUE;R<PRIEST;R<WARRIOR/PALADIN;n610;M{0.2<WARLOCK/MAGE;M{0.3<WARRIOR;M{0.55<ROGUE
?WARLOCK/MAGE;w1453,613,-8796,;R;n610
?PRIEST/MAGE/WARLOCK;w1453,660,-8815,;o20744,1,;o21072,20,;n612
?ROGUE;#o;w1453,607,-8790,;o853,1,;n1881;e
?ROGUE;#o;w1453,607,-8790,;o853,1,;n1881;e;x{11,0,1
?ROGUE;#o;#WL69;U853;i853,1;e;x{11,0,1
w1453,674,-8868,;B608;n609;b16509
?HUNTER;#o;w1453,703,-8792,;o2507,1,;n1882;M{0.1664;e
?HUNTER;w1453,703,-8792,;V;n1882
?HUNTER;#W+;U2507;i2507,1
?WARLOCK;#o;#WL70;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;#LL70;w1453,1042,-8983,;t1685;a1688;n591
?WARLOCK skip;k;n166
?WARLOCK;#WL71;w1429,74,-9466,;s87
?WARLOCK;w1429,74,-9466,;t176;t123;n1819;qo123
?WARLOCK;#LL71;w1429,74,-9466,;t176;n1819
?WARLOCK;#o;#WL72;U6215;i6215,1;e
?WARLOCK;#o;#LL73;#WL74;w1429,-197,-9628,0;w1429,-354,-9696,0;w1429,-464,-9704,0;w1429,-613,-9751,0;w1429,-742,-9754,0;o769,10,2178;m1866;S62,0
?WARLOCK;#o;#WL74;#QL73;w1429,-197,-9628,0;w1429,-354,-9696,0;w1429,-464,-9704,0;w1429,-613,-9751,0;w1429,-742,-9754,0;o769,50,2178;m1866;S62,0
?WARLOCK;#o;#WL74;s62;qo1688
?WARLOCK;#o;#WL74;U1972;o1972,1,184;a184
?WARLOCK;#s;#l;#LL72;w1429,-912,-9736,0;w1429,-922,-9812,0;Ww1429,-912,-9736,60;Ww1429,-828,-9733,60;Ww1429,-832,-9824,60;Ww1429,-922,-9812,60;c83,1;m1859;qo83
?WARLOCK;#LL74;w1429,-932,-9807,;c1688,1;m1883
?WARLOCK;#o;#LL75;#WL76;w1429,-1396,-9617,0;w1429,-1540,-9592,0;w1429,-1576,-9684,0;w1429,-1493,-9695,0;o2672,10,2178;m1853
?WARLOCK;#o;#WL76;#QL55;w1429,-1396,-9617,0;w1429,-1540,-9592,0;w1429,-1576,-9684,0;w1429,-1493,-9695,0;o2672,50,2178;m1853
?WARLOCK;#QL72;w1429,-1222,-9532,;t59;t83;n1856;qo83
?WARLOCK;#o;#QL72;w1429,-1222,-9532,;t59;n1856
?WARLOCK;#o;#LL77;#WL78;o6265,2,
?WARLOCK;#o;#LL76;#W+;w1433,-1949,-9583,;z1433
?WARLOCK;#LL78;#QL77;w1433,-1906,-9607,;a244;n1862
?WARLOCK;w1433,-1974,-9577,15;w1433,-2077,-9608,25;w1433,-2213,-9559,25;w1433,-2238,-9444,25;n1863
?WARLOCK;w1433,-2238,-9444,;t244
?WARLOCK;w1433,-2235,-9435,;P657;f2;n180
?WARLOCK;#WL79;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;#o;w1453,1030,-8971,;R;n589;x{12,0,1
?WARLOCK;#LL79;w1453,1042,-8983,;t1688;a1689;n591
?WARLOCK;#W+;w1453,1042,-9002,18;w1453,1069,-8991,18;w1453,1027,-8991,18;w1453,1043,-8973,;U6928
?WARLOCK;w1453,1043,-8973,;U6928;c1689,1;m1884
?WARLOCK;n591;w1453,1042,-8983,;t1689
?ROGUE;w1453,377,-8752,;r674;r2983;n697
?ROGUE;#o;#LL80;#WL69;U2494;i2494,1;e;e
?ROGUE;#o;#WL69;#QL80;e
?Human;#LL69;w1453,382,-8702,;t6281;a6261<!HUNTER;n1885
?WARRIOR;w1453,383,-8613,;t1638;a1639;n1886
?WARRIOR;w1453,389,-8604,;t1639;a1640;n1887
?WARRIOR;w1453,389,-8604,;c1640,1;m1887
?WARRIOR;n1887;w1453,389,-8604,;t1640;a1665
?WARRIOR;w1453,383,-8613,;t1665;n1886
?PRIEST;#o;#WL81;w1453,810,-8579,20
?PRIEST;w1453,863,-8520,;t94774;R;n1888
?PRIEST;#o;#LL81;w1453,863,-8520,;R;n1888;r13908
w1453,685,-8387,;t1097;a353;n808
?WARRIOR/PALADIN/ROGUE;#o;w1453,624,-8431,;o2901,1,432;n1889;r2018
#LL82;w1453,562,-8385,20;w1453,522,-8352,;s2257;Z1455,
?skip;#o;#LL83;#WL84;Z1455,;i769,1;i2672,1;i4470,1;i4471,1
?skip;#o;#LL85;#WL84;#QL83;Z1455,;i769,{1;i2672,1;i4470,1;i4471,1
?skip;#o;#LL86;#WL84;#QL85;Z1455,;i769,1;i2672,{1;i4470,1;i4471,1
?skip;#o;#LL87;#WL84;#QL86;Z1455,;i769,1;i2672,1;i4471,1
?skip;#o;#LL88;#WL84;#QL87;Z1455,;i769,{1;i2672,1;i4471,1
?skip;#o;#LL89;#WL84;#QL88;Z1455,;i769,1;i2672,{1;i4471,1
#o;#LL84;a6661;n1890
c6661,1;U17117;m1891
t6661;n1890
z1455;qa314
?WARRIOR;#o;#W+;w1455,-1246,-5017,15;w1455,-1235,-5036,12
?WARRIOR;w1455,-1235,-5036,;r2687;n601;x{10,0,1
?WARRIOR;#o;#W+;w1455,-1200,-5021,10;w1455,-1199,-5036,6
?WARRIOR;r2567;w1455,-1206,-5042,;n1892;r199;w1455,-1197,-5041,;n561
?WARRIOR;#o;w1455,-1207,-5037,;o3107,1,;n1893;x{10,7405,1;e
?WARRIOR;#o;w1455,-1207,-5037,;o2946,1,;n1893;e
?WARRIOR;#o;#WL90;U3107;i3107,1;e;x{11,0,1
?WARRIOR;#o;#WL90;U2946;i2946,1;e
?WARRIOR;#o;#W+;w1455,-1199,-5036,6
w1455,-1152,-4821,;p6;n165
?MAGE/PALADIN;#o;#W+;w1455,-1102,-4865,30;w1455,-1062,-4815,20;w1455,-1036,-4804,20;w1455,-993,-4742,20;w1455,-928,-4636,20<PALADIN;w1455,-932,-4628,20<MAGE;w1455,-928,-4615,12<MAGE;w1455,-896,-4602,12<PALADIN
?MAGE;w1455,-928,-4615,;r122;n594
?PALADIN;w1455,-896,-4602,;r633;n595
?skip;w1455,-857,-4841,;B409;n410;b1537
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3172,3,418;o3173,3,418;o3174,3,418;o769,50,2178;o2672,50,2178;n856;n857;n858;Z1426,;qa418
#o;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3172,3,418;o3173,3,418;o3174,3,418;n856;n857;n858;Z1426,;qa418
w1426,-831,-5027,;z1426
w1426,-682,-5489,;n1894;a96408
#o;#LL91;#WL92;w1426,-1051,-5545,0;o769,10,2178;m1895
#o;#WL92;#QL91;w1426,-1051,-5545,0;o769,50,2178;m1895
#o;#LL92;#WL90;w1426,-1145,-5504,40;w1426,-1220,-5423,40;qa314
#WL93;#QL92;w1426,-1290,-5669,0;w1426,-1278,-5394,0;m1896
?WARRIOR/ROGUE;#o;#WL93;#QL92;U3107;i3107,1;e;x{11,0,1
#LL90;w1426,-1305,-5514,;a314;n1897
#LL93;w1426,-1290,-5669,0;w1426,-1256,-5425,40;w1426,-1273,-5486,40;w1426,-1278,-5394,;c314,1;m1896
w1426,-1305,-5514,;t314;n1897
#o;#LL94;#WL95;w1426,-1466,-5552,0;o769,10,2178;m1898;S134,0
#o;#WL95;#QL94;w1426,-1466,-5552,0;o769,50,2178;m1898;S134,0
#LL95;w1426,-1394,-5798,;t96408;a96392;n154
qo96392;w1426,-1394,-5798,;n154
qo96392
?skip;w1426,-1394,-5798,;c96392,1;n154
w1426,-1394,-5798,;t96392;a96390;n154
#o;w1426,-1566,-5666,;r2550;n1899
?!Human;w1426,-1577,-5671,;V<WARRIOR/ROGUE;V<!WARRIOR !ROGUE;n1900
a433;w1426,-1580,-5715,;n1901;a432;w1426,-1600,-5727,;n1902
?WARRIOR/PALADIN/ROGUE;#QL96;w1426,-1612,-5698,;r2575;n1903;r2018
?WARRIOR/PALADIN/ROGUE;#o;#WL97;r2575
w1426,-1680,-5729,40;w1426,-1676,-5597,25;w1426,-1680,-5729,;U268548;c432,1;m1904;c433,1;m1905;o268548,1,95213;a95213
#LL97;t432;w1426,-1600,-5727,;n1902;t433;w1426,-1580,-5715,;n1901
qo95213;w1426,-1606,-5676,;t95213;a95214;n1906
#o;qd95213;w1426,-1606,-5676,;a95214;n1906
?!WARRIOR !ROGUE !PALADIN !HUNTER;w1426,-1577,-5671,;V;n1900
#WL98;qo95214;c95214,1;m1907
#WL99;U268548;o268548,1,95213;a95213;m1907
#LL98;w1426,-2010,-5860,40;w1426,-2034,-5923,;U274268;c96390,1;o274268,1,96391;a96391;m155
#l;qo95214;w1426,-1882,-5735,50;w1426,-1833,-5571,50;w1426,-1724,-5637,50;w1426,-1882,-5735,0;w1426,-1833,-5571,0;w1426,-1724,-5637,0;c95214,1;m1907
qc95214;w1426,-1606,-5676,;t95214;n1906
#LL99;w1426,-1394,-5798,;t96390;t96391;a96393;n154
qo95213;w1426,-1606,-5676,;t95213;a95214;n1906
qd95213;w1426,-1606,-5676,;a95214;n1906
#l;qo95214;w1426,-1882,-5735,50;w1426,-1833,-5571,50;w1426,-1724,-5637,50;w1426,-1882,-5735,0;w1426,-1833,-5571,0;w1426,-1724,-5637,0;c95214,1;m1907
qc95214;w1426,-1606,-5676,;t95214;n1906
w1426,-2197,-5279,45;w1426,-2330,-5164,;a419;n1908
w1426,-2122,-5065,;t419;a417
w1426,-2087,-5097,;c417,1;m1909
#LL100;w1426,-2330,-5164,;t417<ROGUE;t1<ROGUE;t417<!ROGUE;n1908
?ROGUE;#o;#W+;U2218;i2218,1;e
#LL101;w1426,-2355,-4898,25;Z1432,]] },
    { "F", "11-13 Loch Modan", 11, 13, "13-15 Westfall<!HUNTER;14-16 Darkshore<HUNTER", "", [[
#LL1
#o;#W+;w1432,-2659,-4822,;V;n1910
w1432,-2677,-4826,;t353;a307;n1911
#o;#LL2;#WL3;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S144,0
#o;#WL3;#QL2;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S144,0
#o;#WL3;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S144,0
#o;#LL4;#W+;s144;qa1339
#o;#W+;#QL4;a416;a1339;n1915
w1432,-3003,-5376,;a86667;n1916
#LL3;w1432,-2954,-5394,;a418;n1917
#o;w1432,-2954,-5394,;t418;n1917;qc418
#o;#WL5;X1338
#W+;w1432,-2952,-5382,;V;n1918
?!WARRIOR !ROGUE !HUNTER;w1432,-2974,-5378,;V;n1093
#LL5;w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;a416;a1339;n1915
w1432,-2930,-5425,;p8;n310
#o;#W+;w1432,-2677,-5778,10;w1432,-2648,-5877,15
w1432,-2635,-5843,;a267;n1919
#LL6;w1432,-2603,-5833,;a224;n1920
#W+;w1432,-2534,-5648,5
w1432,-2534,-5648,;U279380;c86667,1
#o;#LL7;#WL8;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S146,0;S149,0
#o;#WL8;#QL7;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S146,0;S149,0
#o;#s;#LL9;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S146,0;S149,0
#WL10;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
w1432,-3147,-4837,;t86667;n1927
#LL8;#WL10;#QL9;w1432,-2973,-4835,20
#LL10;w1432,-2985,-4902,;c307,1
?PALADIN/WARRIOR;#LL11;#o;w1432,-3176,-4669,;o4778,1,307;o4777,1,307;n1928;i4778,{1;i4777,{1;e
?PALADIN/WARRIOR;#o;#WL12;U4778;i4778,1;e;x{14,0,1
?PALADIN/WARRIOR;#o;#WL12;U4777;i4777,1;e;x{13,0,1
w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;w1432,-3034,-4797,50;w1432,-2972,-4797,50;w1432,-2685,-5043,50;w1432,-2713,-5287,50;w1432,-3034,-4797,50;w1432,-2972,-4797,;c416,1;o2589,10,1644<Human PALADIN;m1921;m1922;m1923;m1924;m1925;m1926
#o;#WL12;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914
#LL13;#WL12;w1432,-2659,-4822,;V;n1910
?Human;#LL12;w1432,-2677,-4826,;t307;t1339;a1338;n1911
#o;#LL14;#WL15;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S144,0;S925,0
#o;#WL15;#QL14;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S144,0;S925,0
#l;o3173,3,418;w1432,-2736,-4684,0;w1432,-2783,-4771,0;w1432,-3081,-5100,0;Ww1432,-2736,-4684,90;Ww1432,-2846,-4682,90;Ww1432,-2783,-4771,90;Ww1432,-2835,-4977,90;Ww1432,-2915,-5045,90;Ww1432,-3081,-5100,90;m1913;o3172,3,418;w1432,-3042,-5130,0;w1432,-2816,-5148,0;w1432,-2783,-4903,0;Ww1432,-3042,-5130,90;Ww1432,-3017,-5220,90;Ww1432,-2816,-5148,90;Ww1432,-2758,-4953,90;Ww1432,-2783,-4903,90;m1912;o3174,3,418;w1432,-2874,-4789,0;w1432,-2926,-5233,0;w1432,-3070,-5078,0;Ww1432,-2874,-4789,90;Ww1432,-2766,-4866,90;Ww1432,-2926,-5233,90;Ww1432,-2992,-5056,90;Ww1432,-3070,-5078,90;m1914
#WL15;s144
#WL15;n1915;t416;qc416
#o;#WL15;w1432,-2967,-5366,10;w1432,-2971,-5375,12
#LL15;qc418;w1432,-2954,-5394,;t418;n1917
w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;n1915;t416;qc416
w1432,-2748,-5531,;c224,1;m1929;c224,2;m1930;c267,1;m1929;m1930;o2589,10,1644<Human PALADIN;m1929;m1930
#o;#W+;w1432,-2677,-5778,10;w1432,-2648,-5877,15
w1432,-2635,-5843,;t267;n1919;qc267
w1432,-2603,-5833,;t224;n1920;qc224
?WARLOCK;#o;#W+;w1432,-2748,-5531,0;M}0.7579
?WARLOCK;#o;w1432,-2748,-5531,;x14,0,
?!WARRIOR;#o;w1432,-2748,-5531,;H{1;m1929;m1930
?Human WARRIOR;#o;#W+;w1432,-2930,-5425,;f6;n310;Z1455,
?Human WARRIOR;#o;w1455,-1204,-5042,;r2567;n1892
?Human WARRIOR;#o;w1455,-1235,-5036,;R;n601;Z1455,1
h;Z1453,;Z1439,;Z1436,
?HUNTER;w1453,596,-8832,;o4470,1,;o4471,1,;n1066
?HUNTER;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;o769,50,2178;o2672,50,2178;n612
?HUNTER;#o;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;n612
?WARLOCK/MAGE/ROGUE/PRIEST/WARRIOR/PALADIN;#o;w1453,613,-8796,;r201<WARLOCK/MAGE/ROGUE;r227<WARLOCK/MAGE/PRIEST;r202<WARRIOR/PALADIN;n610
qo6261;w1453,484,-8832,;t6261;n184;x{15,0,1
?WARLOCK/PRIEST;#o;w1453,808,-8881,14;w1453,805,-8862,;o5208,1,;n1091;e
?WARLOCK/PRIEST;#o;#W+;U5208;i5208,1;e;x{15,0,1
?WARLOCK/PRIEST;#o;#W+;U5208;i5208,1;e
?WARLOCK;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1036,-8975,;V;n590
?MAGE;#o;#W+;w1453,874,-9015,10
?MAGE;w1453,885,-9006,;R;n686
?PRIEST/PALADIN;#o;#W+;w1453,810,-8579,20
?Human PALADIN;w1453,846,-8546,;a1641;t1641;n691
?Human PALADIN;w1453,846,-8546,;a1642;U6775
?Human PALADIN;w1453,846,-8546,;t1642;a1643;n691
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
?!HUNTER;#LL16;w1453,720,-8550,;a399;n192
w1453,600,-8427,;n1676;t1338
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
?ROGUE;w1453,377,-8752,;R;n697
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?Human PALADIN;w1453,614,-8832,;t1643;n1931;a1644;t1644;a1780
?ROGUE;#o;w1453,610,-8788,;o2027,2,;n1932;M{0.3815;e
?ROGUE;#o;#W+;U2027;i2027,1;e;x{14,0,1
#LL17
?HUNTER;w1453,766,-8804,;o6529,1,95065;o6530,3,95065;n1933
?HUNTER;w1453,1269,-8541,;n151;a95065;t95065
?HUNTER skip;#o;#LL18;#WL19;#QL20;Z1439,;i769,1;i2672,1;i4470,1;i4471,1
?HUNTER skip;#o;#LL21;#WL19;#QL18;Z1439,;i769,{1;i2672,1;i4470,1;i4471,1
?HUNTER skip;#o;#LL22;#WL19;#QL21;Z1439,;i769,1;i2672,{1;i4470,1;i4471,1
?HUNTER skip;#o;#LL23;#WL19;#QL22;Z1439,;i769,1;i2672,1;i4471,1
?HUNTER skip;#o;#LL24;#WL19;#QL23;Z1439,;i769,{1;i2672,1;i4471,1
?HUNTER skip;#o;#LL25;#WL19;#QL24;Z1439,;i769,1;i2672,{1;i4471,1
?HUNTER;#o;w1453,1330,-8645,;z1439
?HUNTER;#LL19;w1453,1330,-8645,;z1439]] },
    { "F", "01-05 Coldridge Valley", 1, 5, "05-11 Dun Morogh", "", [[
w1426,328,-6215,;a179;n1934
?WARRIOR/WARLOCK/SHAMAN;#W+;w1426,397,-6260,50;w1426,411,-6231,50;c179,1;m1935;M}0.001
?WARRIOR/WARLOCK/SHAMAN;#o;#W+;w1426,384,-6136,12;w1426,377,-6122,12
?WARRIOR/WARLOCK/SHAMAN;w1426,384,-6104,;V;n1936;r6673<WARRIOR;r348<WARLOCK;r8017<SHAMAN
?WARRIOR;w1426,382,-6085,;r6673;n1937
?WARLOCK;w1426,391,-6049,;r348;a1599;n1938
?SHAMAN;w1426,384,-6050,;r8017;n1939
?WARRIOR/WARLOCK;#LL2;#WL1;h;S77,1
#LL1;w1426,348,-6283,0;w1426,417,-6342,0;w1426,396,-6257,0;w1426,348,-6283,60;w1426,371,-6327,60;w1426,396,-6365,60;w1426,417,-6342,60;w1426,445,-6318,60;w1426,433,-6278,60;w1426,396,-6257,60;c179,1;m1935
#o;w1426,348,-6283,0;w1426,417,-6342,0;w1426,396,-6257,0;w1426,348,-6283,60;w1426,371,-6327,60;w1426,396,-6365,60;w1426,417,-6342,60;w1426,445,-6318,60;w1426,433,-6278,60;w1426,396,-6257,60;x2,0,;m1935
?PRIEST/MAGE/WARLOCK/SHAMAN;w1426,320,-6227,;o159,15,<!SHAMAN;o159,10,<SHAMAN;n1940
?!PRIEST !MAGE !WARLOCK !SHAMAN !HUNTER;#W+;w1426,320,-6227,;V<!HUNTER;o2516,600,<HUNTER;n1940
w1426,328,-6215,;t179;a233;a3106<Dwarf WARRIOR;a3107<Dwarf PALADIN;a3108<Dwarf HUNTER;a3109<Dwarf ROGUE;a3110<Dwarf PRIEST;a3112<Gnome WARRIOR;a3113<Gnome ROGUE;a3114<Gnome MAGE;a3115<Gnome WARLOCK;a98574<Gnome PRIEST;a98581<Dwarf SHAMAN;n1934
?WARLOCK;w1426,567,-6363,;a182;n1941
?WARLOCK;#o;#LL3;#WL4;#QL5;w1426,480,-6498,20
?WARLOCK;#o;#WL4;#QL3;w1426,468,-6527,20;w1426,459,-6532,20;w1426,430,-6539,20;w1426,389,-6607,50
?WARLOCK;#LL4;w1426,389,-6607,0;w1426,314,-6512,0;w1426,389,-6607,40;w1426,374,-6586,40;w1426,359,-6556,15;w1426,372,-6542,40;w1426,322,-6582,40;w1426,306,-6529,40;w1426,314,-6512,40;c1599,1;m1942
?WARLOCK;#LL6;#WL7;k;n166
?WARLOCK;#o;#W+;#QL6;w1426,384,-6136,12;w1426,377,-6122,12<WARLOCK
?WARLOCK;#LL7;w1426,391,-6049,;t1599;t3115;n1938
#LL8;w1426,689,-6222,;t233;a183;a234;n1943
#l;w1426,705,-6259,0;w1426,772,-6188,0;w1426,686,-6153,0;w1426,602,-6260,0;w1426,705,-6259,45;w1426,758,-6250,45;w1426,774,-6224,45;w1426,772,-6188,45;w1426,752,-6151,45;w1426,717,-6150,45;w1426,686,-6153,45;w1426,604,-6111,45;w1426,583,-6151,45;w1426,577,-6215,45;w1426,602,-6260,45;c183,1;m1944
w1426,689,-6222,;t183;n1943
?PALADIN/WARLOCK/SHAMAN;#l;w1426,640,-6256,0;w1426,516,-6322,0;w1426,481,-6328,0;w1426,478,-6265,0;w1426,640,-6256,50;w1426,606,-6287,50;w1426,588,-6311,50;w1426,516,-6322,50;w1426,481,-6328,50;w1426,478,-6265,50;x3,1130,
w1426,567,-6363,;t234;a182<!WARLOCK;n1941
?HUNTER;#W+;w1426,528,-6445,0;w1426,634,-6512,0;w1426,784,-6367,0;w1426,528,-6445,45;w1426,503,-6452,45;w1426,520,-6499,45;w1426,634,-6512,45;w1426,677,-6502,45;w1426,685,-6467,45;w1426,766,-6387,45;w1426,784,-6367,45;c182,1;m1945
?HUNTER;w1426,528,-6445,0;w1426,634,-6512,0;w1426,784,-6367,0;x4,0,
?PALADIN/WARLOCK/HUNTER/SHAMAN;w1426,572,-6371,;a3364;n1946
?PALADIN/WARLOCK/HUNTER/SHAMAN;#o;#W+;w1426,384,-6136,12;w1426,377,-6122,12
?PALADIN/WARLOCK/HUNTER/SHAMAN;w1426,385,-6056,;t3364;a3365;n1947;qa317
?HUNTER;w1426,365,-6092,;n1948;t3108<Dwarf;r1978
?WARLOCK;w1426,391,-6049,;t3115;r172;n1938
?SHAMAN;w1426,384,-6050,;n1949;t98581;a94373;r8042
?PALADIN/WARLOCK/HUNTER/SHAMAN;w1426,390,-6094,;n1950;a97277
?PALADIN;w1426,382,-6121,;t3107<Dwarf;r19740;r20271;n1951
?WARLOCK;w1426,320,-6227,;o159,15,;n1940
?PALADIN/WARLOCK/HUNTER;#W+;w1426,497,-6118,20;w1426,468,-6013,20
?PALADIN/WARLOCK/HUNTER;c97277,2;m1952;w1426,448,-5942,;c97277,1;w1426,459,-5941,
?PALADIN/WARLOCK/HUNTER/SHAMAN;w1426,572,-6371,;t3365;n1946
#l;w1426,528,-6445,0;w1426,634,-6512,0;w1426,784,-6367,0;w1426,528,-6445,45;w1426,503,-6452,45;w1426,520,-6499,45;w1426,634,-6512,45;w1426,677,-6502,45;w1426,685,-6467,45;w1426,766,-6387,45;w1426,784,-6367,45;c182,1;c94373,1<SHAMAN;m1945
w1426,567,-6363,;t182;a218;n1941
?!PALADIN !WARLOCK !HUNTER !SHAMAN;w1426,572,-6371,;a3364;n1946
#o;#LL9;#WL10;w1426,468,-6527,20
#o;#WL10;#QL9;w1426,408,-6498,15;w1426,361,-6472,15;w1426,300,-6509,50
#LL10;w1426,300,-6509,0;c218,1;m1953
?!PALADIN !WARLOCK !HUNTER !SHAMAN;#W+;k;n166
?!PALADIN !WARLOCK !HUNTER !SHAMAN;w1426,385,-6056,;t3364;a3365;n1947;qo3364
?!PALADIN !WARLOCK !HUNTER !SHAMAN;#o;w1426,385,-6056,;a3365;n1947;qd3364;qa317
?!PALADIN !WARLOCK !HUNTER !SHAMAN ROGUE;#QL10;X3364
?!PALADIN !WARLOCK !HUNTER !SHAMAN;#o;a3364;w1426,572,-6371,;n1946;t218;a282;w1426,567,-6363,;n1941;qa3364
?!PALADIN !WARLOCK !HUNTER !SHAMAN;#o;w1426,385,-6056,;t3364;a3365;n1947
?MAGE;w1426,388,-6056,;t3114<Gnome;r1459;r116;n1954
?ROGUE;w1426,405,-6094,;t3113<Gnome;t3109<Dwarf;r1784;n1955
?PRIEST;w1426,394,-6057,;t3110<Dwarf;t98574<Gnome;R;n1956
?WARRIOR;w1426,382,-6085,;t3106<Dwarf;t3112<Gnome;r100;r772;n1937
?SHAMAN;#o;#W+;w1426,384,-6134,10;S77,1
?SHAMAN;w1426,384,-6050,;n1949;t94373;a94374
?!PALADIN !WARLOCK !HUNTER !SHAMAN;w1426,390,-6094,;n1950;a97277
?!PALADIN !WARLOCK !HUNTER;#o;#WL11;w1426,382,-6133,12;S77,1
?!PALADIN !WARLOCK !HUNTER;#W+;w1426,497,-6118,20;w1426,468,-6013,20
?!PALADIN !WARLOCK !HUNTER;c97277,2;m1952;w1426,448,-5942,;c97277,1;w1426,459,-5941,
?SHAMAN;qo94374;w1426,582,-5908,;U6635
?SHAMAN;w1426,576,-5908,;n1957;t94374;a94375
?SHAMAN;#o;#W+;w1426,384,-6134,10;S77,1
?SHAMAN;w1426,384,-6050,;n1949;t94375
?!PALADIN !WARLOCK !HUNTER !SHAMAN;#LL11;w1426,567,-6363,;t218;a282;n1941
?!PALADIN !WARLOCK !HUNTER !SHAMAN;w1426,572,-6371,;t3365;n1946
?Dwarf PRIEST/Gnome PRIEST;#o;x4,1690,
w1426,390,-6094,;n1950;t97277
?Dwarf PRIEST/Gnome PRIEST;w1426,394,-6057,;a5626;n1956
w1426,153,-6236,;n1958;t282;a420;a96628
w1426,135,-6249,;n1959;a2160
w1426,112,-6207,15;w1426,46,-6037,15;S800,1;qo2160]] },
    { "F", "05-11 Dun Morogh", 5, 11, "11-12 Elwynn (Dwarf/Gnome);11-12 Voidwalker Quest;12-14 Loch Modan (Dwarf/Gnome);11-13 Loch Modan (Hunter)", "", [[
#o;#LL1;#WL2;o769,4,317;o2886,6,384;m1960;S131,0
#o;w1426,-331,-5725,60;w1426,-362,-5602,60;w1426,-103,-5866,60;w1426,-499,-5644,;x5,1325,<PRIEST;x5,1595,<!PRIEST;S131,0
#W+;k;n166
w1426,-498,-5648,;n1961;t96628;a96608
w1426,-498,-5648,;c96608,1;c96608,2
w1426,-498,-5648,;n1961;t96608;a96629
#LL2;w1426,-501,-5644,;n1962;t420;a98322
?WARLOCK;w1426,-529,-5640,;R;n1963
?WARLOCK;w1426,-526,-5640,;V;n1964;M{0.0100
w1426,-504,-5596,;a384;n412
#o;#W+;w1426,-510,-5586,8;w1426,-520,-5582,8
w1426,-523,-5591,;t2160<WARRIOR/ROGUE;t1<WARRIOR/ROGUE;t2160<!WARRIOR !ROGUE;t2<!WARRIOR !ROGUE;n1965
w1426,-530,-5591,;n1966;a5625<PRIEST;a99158
?PRIEST;w1426,-454,-5669,;c5625,1;n1967
?PRIEST;w1426,-530,-5591,;t5625;R;n1968
?MAGE;w1426,-537,-5587,;R;n1969
?PALADIN;w1426,-542,-5587,;R;n1970
?SHAMAN;w1426,-542,-5583,;R;n1971
?HUNTER;w1426,-454,-5619,;n1972;R
w1426,-546,-5594,;n1973;r2550;t96629;M{0.0100
#o;qc96629;w1426,-546,-5594,;n1973;t96629
?ROGUE;w1426,-540,-5604,;R;n1974
?ROGUE;#o;w1426,-522,-5598,;o2946,1,;n1975;e
?ROGUE;#o;#s;#LL3;U2946;i2946,1;e
?ROGUE;#o;#s;#LL4;#QL3
?WARRIOR;w1426,-530,-5606,;R;n1976
w1426,-531,-5602,;B1977;V<PRIEST/MAGE/WARLOCK;n251;b2102
w1426,-464,-5574,;a400;n1978
?PALADIN/WARRIOR/ROGUE;#o;#WL5;w1426,-448,-5581,20
?Gnome WARRIOR;#o;w1426,-428,-5591,;n1979;M{0.0536;o2488,1,;e
?Gnome WARRIOR;#W+;#o;U2488;i2488,1;e
?Dwarf WARRIOR;#o;w1426,-428,-5591,;n1979;M{0.0460;o2491,1,;e
?Dwarf WARRIOR;#W+;#o;U2491;i2491,1;e
?ROGUE;#o;w1426,-428,-5591,;n1979;M{0.0400;o2494,1,;e
?ROGUE;#W+;#o;U2494;i2494,1;e
?PALADIN;#o;w1426,-428,-5591,;n1979;M{0.0631;w1426,-428,-5591,;o2493,1,;e
?PALADIN;#W+;#o;U2493;i2493,1;e
?WARRIOR/ROGUE/PALADIN;#LL5;#QL4;w1426,-431,-5582,;r2018;n1980
?SHAMAN;#o;w1426,-428,-5591,;n1979;M{0.0479;o2495,1,;e
?SHAMAN;#W+;#o;U2495;i2495,1;e
w1426,-431,-5582,;n1981;a98321
#o;#W+;o769,4,317;o2886,6,384;m1960
a317;w1426,-632,-5467,;n1982;a313;w1426,-642,-5473,;n1983
t400;w1426,-682,-5489,;n1984;a5541;w1426,-665,-5500,;n1985
?WARRIOR/PALADIN/ROGUE;#o;o2901,1,;w1426,-665,-5500,;n1985;r2018
?WARRIOR/PALADIN/ROGUE;#o;w1426,-661,-5529,;r2575;n1986;r2018
?WARRIOR/PALADIN/ROGUE;#o;#WL6;r2575
#WL6;c317,2;m1987;c317,1;m1898;m1960;o2886,6,384;m1898;m1960
#W+;n1988;t98322;a98319
#LL6;w1426,-371,-5747,;c5541,1
w1426,-371,-5747,;n1988;t98322;a98319
#WL7;c313,1;m1989;m1990;c98321,1
#WL7;w1426,-275,-5623,20
#LL7;w1426,-222,-5516,20;w1426,-312,-5506,;c98319,1
#l;w1426,-315,-5675,0;w1426,-262,-5652,0;w1426,-222,-5484,0;w1426,-315,-5675,40;w1426,-262,-5690,40;w1426,-262,-5652,40;w1426,-275,-5626,40;w1426,-222,-5484,40;w1426,-275,-5424,40;w1426,-312,-5506,40;w1426,-275,-5623,40;w1426,-275,-5424,40;w1426,-312,-5506,40;w1426,-275,-5623,40;c313,1;m1989;m1990;c98321,1
k;n166;S136,1
c317,2;w1426,-350,-6021,0;w1426,-545,-5980,0;w1426,-477,-5840,0;w1426,-350,-6021,60;w1426,-401,-6034,60;w1426,-420,-6001,60;w1426,-469,-5990,60;w1426,-545,-5980,60;w1426,-635,-5925,60;w1426,-619,-5842,60;w1426,-631,-5809,60;w1426,-588,-5751,60;w1426,-477,-5840,60;m1987;m1991;c317,1;w1426,-338,-5806,0;w1426,-409,-5523,0;w1426,-688,-5577,0;w1426,-338,-5806,60;w1426,-413,-5685,60;w1426,-353,-5581,60;w1426,-377,-5549,60;w1426,-409,-5523,60;w1426,-434,-5497,60;w1426,-566,-5516,60;w1426,-620,-5552,60;w1426,-688,-5577,60;m1898;m1960;o2886,6,384;m1898;m1960
#W+;o2886,6,384;m1898;m1960
w1426,-642,-5472,;n1992;t313
w1426,-632,-5466,;n1993;t317;a318
w1426,-430,-5582,;n1981;t98321
#o;x7,0,
w1426,-502,-5644,;n1962;a287
#WL8;o2886,6,384;m1898;m1960
w1426,-370,-5751,;n1988;t98319;a98323
#o;#WL9;w1426,-199,-5939,40;w1426,-202,-6016,15
?HUNTER;#o;w1426,-202,-6016,;t5541;o2509,1,;n1994;e
#LL9;w1426,-202,-6016,;t5541;n1994
#o;#W+;w1426,11,-5596,20;w1426,32,-5585,15;w1426,99,-5573,20
w1426,99,-5573,;a312;n1995
#W+;w1426,302,-5388,;s137
?!MAGE !PRIEST !WARLOCK;#W+;w1426,302,-5388,;V;n1996
?PRIEST/MAGE/WARLOCK;#W+;w1426,302,-5388,;o1179,20,;n1996;qo318
#LL8;t318;a319;a315;w1426,315,-5378,;n1997;a310;w1426,315,-5372,;n1998
#s;#l;#LL10;w1426,265,-5164,0;w1426,429,-5373,0;w1426,352,-5522,0;w1426,241,-5415,0;Ww1426,265,-5164,60;Ww1426,322,-5143,60;Ww1426,364,-5205,60;Ww1426,356,-5288,60;Ww1426,408,-5336,60;Ww1426,429,-5373,60;Ww1426,507,-5403,60;Ww1426,445,-5442,60;Ww1426,422,-5462,60;Ww1426,429,-5499,60;Ww1426,352,-5522,60;Ww1426,403,-5599,60;Ww1426,440,-5641,60;Ww1426,484,-5708,60;Ww1426,359,-5658,60;Ww1426,238,-5512,60;Ww1426,136,-5458,60;Ww1426,241,-5415,60;c319,2;m1895;o2886,6,384;m1895;c319,1;m1999;c319,3;m2000;qa384
#s;#l;#LL11;w1426,265,-5164,0;w1426,429,-5373,0;w1426,352,-5522,0;w1426,241,-5415,0;Ww1426,265,-5164,60;Ww1426,322,-5143,60;Ww1426,364,-5205,60;Ww1426,356,-5288,60;Ww1426,408,-5336,60;Ww1426,429,-5373,60;Ww1426,507,-5403,60;Ww1426,445,-5442,60;Ww1426,422,-5462,60;Ww1426,429,-5499,60;Ww1426,352,-5522,60;Ww1426,403,-5599,60;Ww1426,440,-5641,60;Ww1426,484,-5708,60;Ww1426,359,-5658,60;Ww1426,238,-5512,60;Ww1426,136,-5458,60;Ww1426,241,-5415,60;c319,1;m1999;c319,2;m1895;c319,3;m2000;qd384
w1426,315,-5378,;t319;a320;n1997
#WL12;c287,1;m2001
#o;w1426,572,-5534,20;w1426,586,-5546,20;qo287
#LL12;w1426,628,-5580,20;w1426,697,-5675,20;w1426,747,-5615,20;w1426,695,-5528,20;w1426,658,-5545,;c287,2
#l;w1426,699,-5575,0;w1426,663,-5548,0;w1426,605,-5548,0;Ww1426,699,-5575,30;Ww1426,762,-5575,30;Ww1426,761,-5552,30;Ww1426,715,-5526,30;Ww1426,663,-5548,30;Ww1426,651,-5564,30;Ww1426,641,-5549,30;Ww1426,605,-5548,30;c287,1;m2001
#W+;k;n166
w1426,-501,-5644,;n1962;t98323;t287
#o;w1426,-531,-5602,;c384,2;o2686,1,311;n251;qa384
w1426,-531,-5602,;o2686,1,311;n251;qd384
#LL13;#W+;w1426,-551,-5598,6;w1426,-544,-5606,3;t308;n2002
w1426,-548,-5607,;t310;a311
?PRIEST;w1426,-530,-5591,;t5625;R;n1968
?MAGE;w1426,-537,-5587,;R;n1969
?PALADIN;w1426,-542,-5587,;R;n1970
?SHAMAN;w1426,-542,-5583,;R;n1971
?ROGUE;w1426,-540,-5604,;R;n1974
?WARRIOR;w1426,-530,-5606,;R;n1976
?WARLOCK;w1426,-529,-5640,;R;n1963
?HUNTER;w1426,-454,-5619,;n1972;R
w1426,-504,-5596,;t384;n412
?HUNTER;w1426,-1041,-5351,;n2003;t99158
?HUNTER;#LL14;#WL15;w1426,-1145,-5504,40;w1426,-1220,-5423,40;qa314
?HUNTER;#W+;#QL14;m1896
?HUNTER;#LL15;w1426,-1305,-5514,;a314;n1897
?HUNTER;w1426,-1256,-5425,40;w1426,-1273,-5486,40;w1426,-1278,-5394,;c314,1;m1896
?HUNTER;w1426,-1305,-5514,;t314;n1897
?HUNTER;a432;w1426,-1600,-5727,;n1902
?HUNTER;#l;w1426,-1649,-5750,0;w1426,-1573,-5794,0;w1426,-1594,-5826,0;Ww1426,-1649,-5750,45;Ww1426,-1607,-5789,45;Ww1426,-1573,-5794,45;Ww1426,-1532,-5849,45;Ww1426,-1594,-5826,45;Ww1426,-1669,-5828,45;U268548;c432,1;o268548,1,95213;a95213;m1904
?HUNTER;qo95213;w1426,-1606,-5676,;t95213;a95214;n1906
?HUNTER;#o;qd95213;w1426,-1606,-5676,;a95214;n1906
?HUNTER;t432;n1902;w1426,-1600,-5727,
?HUNTER;w1426,-2197,-5279,45;w1426,-2330,-5164,;a419;n1908
?HUNTER;w1426,-2122,-5065,;t419;a417
?HUNTER;w1426,-2087,-5097,;c417,1;m1909
?HUNTER;w1426,-2330,-5164,;t417;n1908
?HUNTER;#WL16;k;n166
?HUNTER;n2004;w1426,-464,-5474,10;w1426,-456,-5498,;a412
#o;#WL16;qo315;w1426,-312,-5362,20;w1426,-279,-5364,15
#LL16;w1426,-212,-5364,60;w1426,-242,-5309,55;w1426,-153,-5190,50;w1426,-271,-5003,50;w1426,-153,-5190,50;w1426,-242,-5309,50;w1426,-212,-5364,;w1426,-143,-5289,0;w1426,-242,-5059,0;c315,1;m2005
?!MAGE !WARLOCK;w1426,-95,-5648,;c312,1
?MAGE/WARLOCK;w1426,-95,-5648,;c312,1
w1426,99,-5573,;t312;n1995
t315;a413;w1426,315,-5378,;n1997;t311;w1426,315,-5372,;n1998
?HUNTER;#l;w1426,462,-5289,60;w1426,581,-5167,60;w1426,541,-5302,60;w1426,605,-5322,60;w1426,551,-5368,60;w1426,571,-5305,60;c412,2;c412,1;m2006
?HUNTER;x10,-1720,;qa320
?HUNTER;#o;x10,-2040,;qd320
?!HUNTER;#l;w1426,265,-5164,0;w1426,429,-5373,0;w1426,352,-5522,0;w1426,241,-5415,0;Ww1426,265,-5164,60;Ww1426,322,-5143,60;Ww1426,364,-5205,60;Ww1426,356,-5288,60;Ww1426,408,-5336,60;Ww1426,429,-5373,60;Ww1426,507,-5403,60;Ww1426,445,-5442,60;Ww1426,422,-5462,60;Ww1426,429,-5499,60;Ww1426,352,-5522,60;Ww1426,403,-5599,60;Ww1426,440,-5641,60;Ww1426,484,-5708,60;Ww1426,359,-5658,60;Ww1426,238,-5512,60;Ww1426,136,-5458,60;Ww1426,241,-5415,60;x8,4525,;qa320
?!HUNTER;#o;#l;w1426,265,-5164,0;w1426,429,-5373,0;w1426,352,-5522,0;w1426,241,-5415,0;Ww1426,265,-5164,60;Ww1426,322,-5143,60;Ww1426,364,-5205,60;Ww1426,356,-5288,60;Ww1426,408,-5336,60;Ww1426,429,-5373,60;Ww1426,507,-5403,60;Ww1426,445,-5442,60;Ww1426,422,-5462,60;Ww1426,429,-5499,60;Ww1426,352,-5522,60;Ww1426,403,-5599,60;Ww1426,440,-5641,60;Ww1426,484,-5708,60;Ww1426,359,-5658,60;Ww1426,238,-5512,60;Ww1426,136,-5458,60;Ww1426,241,-5415,60;x9,0,
#W+;k;n166;S2102,0
w1426,-501,-5644,;n1962;a291
w1426,-632,-5467,;t320;n1982
?HUNTER;w1426,-464,-5474,8;w1426,-456,-5498,;n2004;t412
?HUNTER;#o;x10,0,
?HUNTER;w1426,-454,-5619,;n1972;a6064;R
?HUNTER;w1426,-577,-5745,;U15911;c6064,1;m1898
?HUNTER;w1426,-454,-5619,;t6064;n1972;a6084
?HUNTER;w1426,-631,-5827,;U15913;c6084,1;m2000
?HUNTER;w1426,-454,-5619,;t6084;n1972;a6085
?HUNTER;w1426,-680,-5837,;U15908;c6085,1;m1999
?HUNTER;w1426,-454,-5619,;t6085;n1972;a6086
w1426,-682,-5489,;n1894;a96408
?WARRIOR;#o;#WL17;M}0.1030
?WARRIOR;#WL17;w1426,-541,-5242,40;w1426,-670,-5216,20;w1455,-831,-5029,40
?WARRIOR;#LL17;w1455,-1206,-5042,;R;n1892;n561
?WARRIOR;#o;w1455,-1207,-5037,;o3107,1,;n1893;e;x{11,0,1
?WARRIOR;#o;w1455,-1207,-5037,;o2946,1,;n1893;e
?WARRIOR;#o;#WL14;U3107;i3107,1;e;x{11,0,1
?WARRIOR;#o;#WL14;U2946;i2946,1;e
?WARRIOR;w1426,-831,-5027,;z1426;Z1455,1
#o;#LL18;#WL14;w1426,-1051,-5545,0;o769,10,2178;m1895
#o;#WL14;#QL18;w1426,-1051,-5545,0;o769,50,2178;m1895
?!HUNTER;w1426,-1041,-5351,;n2003;t99158
?!HUNTER;#LL14;#WL15;w1426,-1145,-5504,40;w1426,-1220,-5423,40;qa314
?!HUNTER;#W+;#QL14;m1896
?!HUNTER;#LL15;w1426,-1305,-5514,;a314;n1897
?!HUNTER;w1426,-1256,-5425,40;w1426,-1273,-5486,40;w1426,-1278,-5394,;c314,1;m1896
?!HUNTER;w1426,-1305,-5514,;t314;n1897
#o;#LL19;#WL20;w1426,-1466,-5552,0;o769,10,2178;m1898;S134,0
#o;#WL20;#QL19;w1426,-1466,-5552,0;o769,50,2178;m1898;S134,0
w1426,-1394,-5798,;t96408;a96392;n154
qo96392;w1426,-1394,-5798,;n154
qo96392
?skip;w1426,-1394,-5798,;c96392,1;n154
w1426,-1394,-5798,;t96392;a96390;n154
#o;w1426,-1566,-5666,;r2550;n1899
#o;#W+;w1426,-1566,-5666,60;S134,0
w1426,-1566,-5666,;r2550;n1899
?!HUNTER;#o;#W+;w1426,-1576,-5673,;V<WARRIOR/ROGUE;V<!WARRIOR !ROGUE !SHAMAN;V<SHAMAN;n1900
#LL20;a433;n1901;w1426,-1580,-5715,;a432<!HUNTER;w1426,-1600,-5727,<!HUNTER;n1902<!HUNTER
#WL21;U268548;o268548,1,95213;a95213
#s;#l;#LL22;w1426,-1649,-5750,0;w1426,-1573,-5794,0;w1426,-1594,-5826,0;Ww1426,-1649,-5750,45;Ww1426,-1607,-5789,45;Ww1426,-1573,-5794,45;Ww1426,-1532,-5849,45;Ww1426,-1594,-5826,45;Ww1426,-1669,-5828,45;c432,1;m1904
#o;#W+;w1426,-1682,-5723,20;qo433
#l;#LL21;w1426,-1682,-5723,0;w1426,-1712,-5580,0;w1426,-1772,-5633,0;w1426,-1682,-5723,30;w1426,-1693,-5668,30;w1426,-1679,-5627,30;w1426,-1668,-5594,30;w1426,-1712,-5580,30;w1426,-1744,-5525,30;w1426,-1766,-5561,30;w1426,-1774,-5601,30;w1426,-1772,-5633,30;w1426,-1734,-5594,30;w1426,-1724,-5579,30;c433,1;m1905
#o;#LL23;#QL22
t433;w1426,-1580,-5715,;n1901;t432<!HUNTER;w1426,-1600,-5727,<!HUNTER;n1902<!HUNTER
qo95213;w1426,-1606,-5676,;t95213;a95214;n1906
#o;qd95213;w1426,-1606,-5676,;a95214;n1906
#o;#LL24;#WL25;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m2007;m1895
#o;#WL25;#QL24;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m2007;m1895
#WL26;qo95214;c95214,1;m1907
#WL27;U268548;o268548,1,95213;a95213;m1907
#LL26;w1426,-2010,-5860,40;w1426,-2034,-5923,;U274268;c96390,1;o274268,1,96391;a96391;m155
#l;qo95214;w1426,-1882,-5735,50;w1426,-1833,-5571,50;w1426,-1724,-5637,50;w1426,-1882,-5735,0;w1426,-1833,-5571,0;w1426,-1724,-5637,0;c95214,1;m1907
qc95214;w1426,-1606,-5676,;t95214;n1906
#LL27;w1426,-1394,-5798,;t96390;t96391;a96393;n154
qo95213;w1426,-1606,-5676,;t95213;a95214;n1906
qd95213;w1426,-1606,-5676,;a95214;n1906
#l;qo95214;w1426,-1882,-5735,50;w1426,-1833,-5571,50;w1426,-1724,-5637,50;w1426,-1882,-5735,0;w1426,-1833,-5571,0;w1426,-1724,-5637,0;c95214,1;m1907
qc95214;w1426,-1606,-5676,;t95214;n1906
#W+;w1426,-2166,-5609,70;w1426,-2262,-5623,20;w1426,-2351,-5559,20
w1426,-2447,-5480,;t413;a414;n2008
#o;#LL25;#W+;w1432,-2449,-5562,20;w1432,-2534,-5642,20;w1432,-2566,-5671,20;w1432,-2576,-5683,20;w1432,-2584,-5708,20;w1432,-2587,-5735,;s924
w1432,-2603,-5833,;a224;n1920
#o;#W+;w1432,-2636,-5879,12;w1432,-2645,-5875,12;w1432,-2631,-5848,12
w1432,-2635,-5843,;a267;n1919
#o;w1432,-2643,-5777,40;w1432,-2752,-5690,30;w1432,-2943,-5376,;s144;qo414
?Dwarf/Gnome;#WL28;t414;a416;a1339;n1915
#o;#WL29;w1432,-2967,-5366,10;w1432,-2971,-5375,12
w1432,-2954,-5394,;a418;n1917
?!HUNTER;w1432,-2952,-5382,;o4470,1,;o4471,1,;n1918
#LL29;w1432,-2974,-5378,;B1092;n1093
#o;#W+;w1432,-2967,-5366,10
?HUNTER;w1432,-3003,-5376,;a86667;n1916
?Dwarf/Gnome;#LL28;w1432,-3019,-5369,8;w1432,-3015,-5367,;a6387;n2009
w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;t414;a416;a1339;n1915
#o;#LL30;#WL31;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S925,0
#o;#WL31;#QL30;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S925,0
#o;#WL31;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;qo418;S925,0
#o;#LL31;#WL32;w1432,-2642,-4819,;s925
#o;#WL32;#QL31;w1432,-2642,-4819,15;w1432,-2663,-4818,12
#LL32;w1432,-2677,-4826,;t1339;a1338;a307;n1911
?!HUNTER;#W+;w1432,-2504,-4815,15;w1426,-2353,-4897,15
?!HUNTER;w1426,-2330,-5164,;a419;n1908
?!HUNTER;w1426,-2122,-5065,;t419;a417
?!HUNTER;w1426,-2087,-5097,;c417,1;m1909
?!HUNTER ROGUE;w1426,-2330,-5164,;t417<!ROGUE;t417<ROGUE;t1<ROGUE;n1908
?!HUNTER;#WL33;h;H}2
?HUNTER;#WL33;k;S2101,0;S144,0;n166
#o;w1432,-2954,-5394,;t418;n1917;qc418
?Dwarf/Gnome;w1432,-2930,-5425,;t6387;a6391;n310
#LL33;w1432,-2930,-5425,;f6;n310;Z1455,
?Dwarf/Gnome;#o;#W+;w1455,-1162,-4791,20;w1455,-1154,-4770,20;w1455,-1121,-4727,15;w1455,-1106,-4718,12;w1455,-1121,-4708,10
?Dwarf/Gnome;w1455,-1121,-4708,;t6391;a6388;n2010
?SHAMAN;w1455,-1086,-4642,;n596;a94449;R
#o;#W+;w1455,-1062,-4833,20;w1455,-1026,-4873,12
w1455,-1026,-4873,;t291;n2011
w1455,-1152,-4821,;t6388;a6392;n165
?SHAMAN;#o;w1455,-1208,-5037,;o854,1,;M{0.2871;n2012;e
?SHAMAN;#o;#WL34;U854;i854,1;e
?SHAMAN;w1455,-1197,-5042,;R;n561
?WARRIOR;r2567;n1892;w1455,-1206,-5042,;r199;w1455,-1197,-5041,;n561
?WARRIOR;#o;w1455,-1207,-5037,;o3107,1,;n1893;e;x{11,0,1
?WARRIOR;#o;w1455,-1207,-5037,;o2946,1,;n1893;e
?WARRIOR;#o;#WL34;U3107;i3107,1;e;x{11,0,1
?WARRIOR;#o;#WL34;U2946;i2946,1;e
?HUNTER;#o;#W+;w1455,-1242,-5009,15;w1455,-1274,-5022,15
?HUNTER;w1455,-1274,-5022,;t6086;R;n1163
?HUNTER;w1455,-1266,-5007,;R;n600
?Dawrf PRIEST;w1455,-897,-4607,;t5639;R;n1399
?PRIEST/MAGE/WARLOCK;#LL35;#WL36;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o20744,1,;o21072,20,;n856;n857;n858
w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3172,3,418;o3173,3,418;o3174,3,418;o769,50,2178;o2672,50,2178;n856;n857;n858;Z1426,;qa418
#o;#LL36;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o3172,3,418;o3173,3,418;o3174,3,418;n856;n857;n858;Z1426,;qa418
?Dwarf PALADIN;w1455,-857,-4841,;B409;n410;b1537
?HUNTER;h;H}2;Z1432,
?HUNTER;#o;w1455,-1152,-4821,;F289;n165;Z1432,
?!HUNTER;#LL34;#WL37;w1455,-1330,-4840,;s2257
?!HUNTER;a6661;n1890
?!HUNTER;c6661,1;U17117;m1891
?!HUNTER;t6661;a6662;n1890
?!HUNTER skip;#o;#LL38;#WL37;Z1453,;i769,1;i2672,1;i4470,1;i4471,1
?!HUNTER skip;#o;#LL39;#WL37;#QL38;Z1453,;i769,{1;i2672,1;i4470,1;i4471,1
?!HUNTER skip;#o;#LL40;#WL37;#QL39;Z1453,;i769,1;i2672,{1;i4470,1;i4471,1
?!HUNTER skip;#o;#LL41;#WL37;#QL40;Z1453,;i769,1;i2672,1;i4471,1
?!HUNTER skip;#o;#LL42;#WL37;#QL41;Z1453,;i769,{1;i2672,1;i4471,1
?!HUNTER skip;#o;#LL43;#WL37;#QL42;Z1453,;i769,1;i2672,{1;i4471,1
?!HUNTER;#LL37;t6662;n2013;S2257,1
?!HUNTER;#o;#WL44;X6662
?!HUNTER;#o;#WL44;z1453;qo1338
?!HUNTER;w1453,685,-8387,;a353;n808
?!HUNTER;#LL44;w1453,600,-8427,;t1338;n1676
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,326,-8689,;R;a1638;n696
?WARRIOR;#o;#W+;w1453,401,-8741,17;w1453,417,-8636,12
?WARRIOR;w1453,383,-8613,;t1638;a1639;n1886
?WARRIOR;w1453,389,-8604,;t1639;a1640;n1887
?WARRIOR;w1453,389,-8604,;c1640,1;m1887
?WARRIOR;w1453,389,-8604,;t1640;a1665;n1887
?WARRIOR;w1453,383,-8613,;t1665;n1886
?WARLOCK;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1042,-8983,;a1688;n591
?!HUNTER;w1453,613,-8796,;R<ROGUE/MAGE;R<PRIEST/HUNTER;R<WARLOCK;R<WARRIOR/PALADIN;n610
?ROGUE;#o;w1453,607,-8790,;o851,1,;n1881;e;M{0.1922
?ROGUE;#o;U851;i851,1;e]] },
    { "F", "11-12 Elwynn (Dwarf/Gnome)", 11, 12, "12-14 Loch Modan (Dwarf/Gnome)", "!HUNTER", [[
w1453,484,-8832,;p2;n184
?WARLOCK;#o;#W+;k;n166
#o;#W+;s87
?skip;w1429,74,-9466,;n1819;a62
?skip;n1820;w1429,32,-9460,;a60
?MAGE/ROGUE;#W+;w1429,13,-9480,9
?MAGE;n1825;w1429,34,-9472,;R
?ROGUE;n1688;w1429,13,-9466,;R
n1826;w1429,73,-9496,;a40
n1819;w1429,74,-9466,;t40;a35
?PALADIN;w1429,109,-9468,;R;n1684
?WARLOCK;a176;w1429,683,-9668,;n1869
?WARLOCK;#W+;U1307;o1307,1,123;a123;m1870
?WARLOCK;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;w1429,636,-10113,;c176,1;m1873
a88;n1831;w1429,332,-9895,
?skip;a85;n1830;w1429,338,-9890,;a88;n1831;w1429,332,-9895,
?skip;n1834;w1429,38,-9924,;t85;a86
?skip;#W+;c60,1;c47,1;m1832;m1833
?skip;w1429,193,-9832,50;w1429,130,-9844,;c62,1
?skip;w1429,130,-9844,25;w1429,227,-9878,25;w1429,130,-9844,25;w1429,227,-9878,25;w1429,130,-9844,;c60,1;c47,1;m1832;m1833
?skip;#WL1;k;n166
?skip;n1819;w1429,74,-9466,;t62;t40;a35;t176;t3;qc176
?skip;n1819;w1429,74,-9466,;t62;t40;a35
?skip;#LL1;n1819;w1429,74,-9466,;t123;qo123
?skip;qd123;w1429,74,-9466,;n1819;a147
?skip;n1820;w1429,32,-9460,;t60;a61
?skip;n1826;w1429,73,-9496,;t47
#W+;w1429,-1032,-9610,30
n1852;w1429,-1032,-9610,;t35;a37;a52
#WL2;c52,1;m1853;c52,2;m1851
w1429,-986,-9336,;t37;a45
n1854;w1429,-1289,-9470,;a5545
#W+;c5545,1
#LL3;w1429,-1234,-9224,;t45;a71
#l;w1429,-1258,-9217,0;w1429,-1246,-9329,0;w1429,-1362,-9310,0;w1429,-1258,-9217,40;w1429,-1272,-9187,40;w1429,-1230,-9150,40;w1429,-1271,-9147,40;w1429,-1272,-9187,40;w1429,-1258,-9217,40;w1429,-1233,-9252,40;w1429,-1246,-9329,40;w1429,-1250,-9362,40;w1429,-1285,-9365,40;w1429,-1296,-9389,40;w1429,-1338,-9331,40;w1429,-1354,-9354,40;w1429,-1362,-9310,40;w1429,-1303,-9309,40;w1429,-1258,-9217,40;w1429,-1354,-9354,40;w1429,-1362,-9310,40;c5545,1
#LL2;n1854;w1429,-1289,-9470,;t5545
#WL4;c52,1;m1853;c52,2;m1851
w1429,-1120,-9604,;a91733;n1857
c91733,2;w1429,-1043,-9708,
c91733,1;w1429,-1127,-9849,
#LL4;c91733,3;w1429,-1148,-9949,
w1429,-1120,-9931,;U247826;o247826,1,91740;a91740;m1858
#l;w1429,-1154,-9664,0;w1429,-1258,-9750,0;w1429,-1496,-9415,0;w1429,-1154,-9664,55;w1429,-1145,-9733,55;w1429,-1189,-9776,55;w1429,-1258,-9750,55;w1429,-1291,-9715,55;w1429,-1489,-9558,55;w1429,-1496,-9415,55;c52,1;m1853;c52,2;m1851
?WARLOCK;qo147;w1429,-932,-9807,;c1688,1;m1883;c147,1;m2014
?WARLOCK;w1429,-932,-9807,;c1688,1;m1883
w1429,-870,-9768,;c88,1;m1860
n1852;w1429,-1032,-9610,;t52;t71;a39;a109;x{9,0,1
w1429,-1120,-9604,;t91733;n1857
#W+;s798
qo91740;w1429,-1406,-9776,;n1861;t91740
#W+;w1433,-1949,-9583,;z1433
n1862;w1433,-1906,-9607,;a244
w1433,-2238,-9444,;t244;n1863
w1433,-2235,-9435,;P657;f2;n180
qo61;w1453,625,-8858,;t61;t1;n1880
w1453,660,-8815,;o729,3,38;o730,3,38;o731,3,38;o732,3,38;o723,8,22;n612
?WARLOCK;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1042,-8983,;t1688;a1689;n591
?WARLOCK;#W+;w1453,1042,-9002,18;w1453,1069,-8991,18;w1453,1027,-8991,18;w1453,1043,-8973,;U6928
?WARLOCK;w1453,1043,-8973,;U6928;c1689,1;m1884
?WARLOCK;n591;w1453,1042,-8983,;t1689
?WARLOCK;k;n166
w1429,74,-9466,;z1429
?WARLOCK;qo147;w1429,74,-9466,;n1819;t147;t39
w1429,74,-9466,;t39;n1819
?HUNTER;w1429,107,-9472,;R;n1685;x{12,0,1
?WARRIOR;w1429,109,-9462,;R;n1683;x{12,0,1
?PALADIN;w1429,109,-9468,;R;n1684;x{12,0,1
?MAGE/PRIEST/ROGUE;#o;#W+;w1429,13,-9480,9
?MAGE;n1825;w1429,34,-9472,;R;x{12,0,1
?PRIEST;w1429,33,-9461,;n1687;R;x{12,0,1
?ROGUE;n1688;w1429,13,-9466,;R;x{12,0,1
n1831;t88;w1429,332,-9895,
?Dwarf PALADIN;#l;w1429,598,-9946,70;w1429,630,-10020,70;w1429,661,-10085,70;w1429,598,-10113,70;o2589,10,1648;m1871;m1872
#WL5;w1436,918,-9852,;z1436
n1874;w1436,918,-9852,;t184;qo184
#LL5;a64;n1874;w1436,918,-9852,;a151;a36;w1436,919,-9853,;n1875
n1876;w1436,1055,-10129,;a9
n1877;w1436,1043,-10112,;t36;a38;a22
#o;qc38;n1877;w1436,1043,-10112,;t38
#o;qc22;n1877;w1436,1043,-10112,;t22
#s;#W+;k;n166
n175;w1436,1045,-10509,;t109;a12
n175;w1436,1045,-10509,;a12
n1878;w1436,1042,-10511,;a102
n2015;w1436,1127,-10637,;a153
w1436,1037,-10628,;p4;n177
?Dwarf PALADIN;h;H}2;b1537
?Dwarf PALADIN;#o;w1436,1037,-10628,;f6;n177;Z1455,;Z1432,
?!PALADIN;h;H}2;Z1432,
?!PALADIN;#o;w1436,1037,-10628,;F289;n177;Z1455,;Z1432,]] },
    { "F", "12-14 Loch Modan (Dwarf/Gnome)", 12, 14, "13-15 Westfall;14-16 Darkshore", "!HUNTER", [[
?Dwarf PALADIN;#o;#W+;w1455,-992,-4742,20;w1455,-929,-4635,20;w1455,-896,-4602,12
?Dwarf PALADIN;w1455,-896,-4602,;a2999;n595
?Dwarf PALADIN;#o;#W+;w1455,-914,-4583,10;w1455,-900,-4583,10;w1455,-888,-4593,10;w1455,-886,-4610,10;w1455,-901,-4631,10;w1455,-932,-4633,12
?Dwarf PALADIN;w1455,-932,-4633,;t2999;a1645;t1645;n2016
?Dwarf PALADIN;w1455,-932,-4633,;a1646;U6916
?Dwarf PALADIN;w1455,-932,-4633,;t1646;a1647;n2016
?Dwarf PALADIN;#l;w1455,-886,-4842,0;w1455,-919,-4930,0;w1455,-1053,-5013,0;w1455,-886,-4842,20;w1455,-888,-4859,20;w1455,-898,-4896,20;w1455,-901,-4906,20;w1455,-919,-4930,20;w1455,-931,-4946,20;w1455,-961,-4980,20;w1455,-970,-4984,20;w1455,-1008,-5003,20;w1455,-1024,-5008,20;w1455,-1053,-5013,20;t1647;a1648;t1648;a1778;m2017
?Dwarf PALADIN;#o;#LL1;#WL2;w1455,-929,-4636,15;w1455,-914,-4583,12
?Dwarf PALADIN;#o;#WL2;#QL1;w1455,-914,-4583,10;w1455,-900,-4583,10;w1455,-888,-4593,10;w1455,-886,-4610,10;w1455,-901,-4631,10;w1455,-932,-4633,12
?Dwarf PALADIN;#LL2;w1455,-932,-4633,;t1778;a1779;n2016
?Dwarf PALADIN;w1455,-900,-4613,;t1779;a1783;n2018
?PALADIN;w1455,-1152,-4821,;F289;n165;Z1455,1
#o;w1432,-2954,-5394,;t418;n1917;qc418
w1432,-2952,-5382,;V;n1918
?!HUNTER;w1432,-2974,-5378,;V<WARRIOR/ROGUE;V<!WARRIOR !ROGUE;n1093
?Dwarf/Gnome;w1432,-3019,-5369,8;w1432,-3015,-5367,;t6392;n2009
w1432,-3003,-5376,;a86667;n1916
#W+;w1432,-2619,-5783,20;w1432,-2534,-5648,5
w1432,-2534,-5648,;U279380;c86667,1
?SHAMAN;#LL3;#WL4;w1432,-2522,-5631,20;w1426,-2438,-5550,20
?SHAMAN;#WL4;#QL3;w1426,-2473,-5419,25;w1426,-2542,-5401,25
?SHAMAN;#LL4;w1426,-2510,-5310,;n2019;t94449;a94465
?SHAMAN;qo94465;w1426,-2594,-5336,20;w1432,-2641,-5376,20
?SHAMAN;#W+;w1432,-2916,-5576,20;w1432,-2874,-5609,20;w1432,-2846,-5658,15
?SHAMAN;w1432,-2881,-5702,;n2020;t94465;a94466
#o;#LL5;#WL6;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S146,0;S149,0
#o;#WL6;#QL5;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S146,0;S149,0
#o;#WL6;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S146,0;S149,0
w1432,-3147,-4837,;t86667;n1927
?SHAMAN;#l;w1432,-3287,-4868,45;w1432,-3398,-4871,45;w1432,-3337,-4998,45;c94466,2;m2021
#o;#l;#WL7;w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;Ww1432,-3034,-4797,50;Ww1432,-2972,-4797,50;Ww1432,-2685,-5043,50;Ww1432,-2713,-5287,50;c416,1;m1921;m1922;m1923;m1924;m1925;m1926;c94466,1;m1924
#o;#LL6;#W+;w1432,-2973,-4835,20
?!PALADIN !WARRIOR;#LL7;w1432,-2985,-4902,;c307,1
?PALADIN/WARRIOR;#LL7;#o;w1432,-3176,-4669,;o4778,1,307;o4777,1,307;n1928;i4778,{1;i4777,{1;e
?PALADIN/WARRIOR;#o;#WL8;U4778;i4778,1;e;x{14,0,1
?PALADIN/WARRIOR;#o;#WL8;U4777;i4777,1;e;x{13,0,1
w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;w1432,-3034,-4797,50;w1432,-2972,-4797,50;w1432,-2685,-5043,50;w1432,-2713,-5287,50;w1432,-3034,-4797,50;w1432,-2972,-4797,;c416,1;m1921;m1922;m1923;m1924;m1925;m1926;c94466,1<SHAMAN;m1924<SHAMAN
#o;#LL9;#WL8;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S925,0
#o;#WL8;#QL9;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S925,0
#o;#WL8;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
#o;#W+;w1432,-2642,-4819,15;w1432,-2663,-4818,15
#o;#W+;w1432,-2659,-4822,;V;n1910
#LL8;w1432,-2677,-4826,;t307;t353;n1911
#o;#LL10;#WL11;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,10,2178;m1912;S144,0;S925,0
#o;#WL11;#QL10;w1426,-1687,-5577,0;w1426,-1819,-5547,0;w1426,-1909,-5471,0;w1426,-2132,-5414,0;w1426,-2189,-5304,0;w1426,-2167,-5060,0;o769,50,2178;m1912;S144,0;S925,0
o3173,3,418;m1913;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,;o3172,3,418;m1912;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,;o3174,3,418;m1914;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,
#WL12;n1915;t416
#o;#WL12;w1432,-2967,-5366,10;w1432,-2971,-5375,12
w1432,-2954,-5394,;t418;n1917
#LL12;w1432,-2952,-5382,;o4470,1,;o4471,1,;n1918
w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;n1915;t416
w1432,-2729,-5535,;c224,1;m1929;c224,2;m1930;c267,1;m1929;m1930;qo224;qo267
#o;#LL11;w1432,-2729,-5535,;x13,9600,
?SHAMAN;#W+;w1432,-2916,-5576,20;w1432,-2874,-5609,20;w1432,-2846,-5658,15
?SHAMAN;w1432,-2881,-5702,;n2020;t94466;a94467
?SHAMAN;#W+;w1432,-2874,-5672,;U6636
?SHAMAN;w1432,-2874,-5672,;c94467,1
?SHAMAN;w1432,-2871,-5675,;t94467;a94468
#o;#W+;w1432,-2677,-5778,10;w1432,-2648,-5877,15
w1432,-2635,-5843,;t267;n1919;qc267
w1432,-2603,-5833,;t224;n1920;qc224
?SHAMAN;#LL3;#WL13;w1432,-2522,-5631,20;w1426,-2438,-5550,20
?SHAMAN;#WL13;#QL3;w1426,-2473,-5419,25;w1426,-2542,-5401,25
?SHAMAN;#LL13;w1426,-2510,-5310,;n2019;t94468
?SHAMAN;qd94468;w1426,-2594,-5336,20;w1432,-2641,-5376,20
#l;w1432,-3320,-5218,20;w1432,-3252,-5286,20;w1432,-3343,-5485,20;w1432,-3387,-5462,20;w1432,-3320,-5218,0;w1432,-3252,-5286,0;w1432,-3343,-5485,0;w1432,-3387,-5462,0;a86614;x{13,0,1
w1432,-3105,-5210,5;w1432,-3087,-5217,;n2022;t86614;x{13,0,1
?!Dwarf/!PALADIN;w1432,-2930,-5425,;f6;n310;Z1455,
?Dwarf PALADIN;#o;#W+;w1432,-2587,-5735,20;w1432,-2584,-5708,20;w1432,-2576,-5683,20;w1432,-2566,-5671,20;w1432,-2534,-5642,20;w1432,-2445,-5564,20;w1426,-2348,-5564,;z1426
?Dwarf PALADIN;#W+;w1426,-2055,-5784,;U6866;n2023
?Dwarf PALADIN;w1426,-2055,-5784,;t1783;a1784;U6866;n2023
?Dwarf PALADIN;w1426,-2005,-5864,20;w1426,-2031,-5906,;c1784,1;m155
?Dwarf PALADIN;qc1784;h;b1537;H}2;Z1455,
?Dwarf PALADIN;#o;qc1784;w1426,-541,-5242,40;w1426,-670,-5216,20;w1455,-831,-5029,40;z1455
?ROGUE;w1455,-1197,-5041,;r196;n561
?PALADIN;w1455,-908,-4593,;R;n2024
?Dwarf PALADIN;#W+;w1455,-913,-4577,6;w1455,-906,-4632,10
?Dwarf PALADIN;w1455,-900,-4613,;t1784;a1785;n2018
?Dwarf PALADIN;w1455,-932,-4634,;t1785;n2016
?SHAMAN;w1455,-1086,-4642,;n596;R
?MAGE;w1455,-928,-4615,;R;n594
?PRIEST;w1455,-913,-4626,;R;n603
?skip;#o;#WL14;w1455,-932,-4612,;w1455,-1318,-4840,20
?Dwarf ROGUE/Gnome ROGUE;#o;#s;#LL15;w1455,-1124,-4648,;t2218;n1397;qo2218
?ROGUE;w1455,-1121,-4650,;R;n602
?WARLOCK;w1455,-1118,-4615,15;w1455,-1112,-4599,;R;n800
?WARLOCK;#o;#LL16;#WL14;w1455,-1134,-4606,10
?WARLOCK;w1455,-1130,-4601,;V;n801
?skip;#o;#WL14;#QL16;w1455,-1131,-4596,;w1455,-1318,-4840,20
?WARRIOR;#o;#WL14;w1455,-1246,-5017,15;w1455,-1235,-5036,12
?WARRIOR;w1455,-1235,-5036,;R;n601
?skip;#o;#WL14;w1455,-1253,-5043,;w1455,-1318,-4840,20
?Dwarf ROGUE/Gnome ROGUE;#WL17;#QL15;w1455,-1250,-4793,;V;n562;S2257,0
?Dwarf ROGUE/Gnome ROGUE;#o;#LL14;#WL18;#QL15;w1455,-1330,-4840,;s2257;Z1453,
?skip;#o;#LL19;#WL18;Z1453,;i769,1;i2672,1;i4470,1;i4471,1
?skip;#o;#LL20;#WL18;#QL19;Z1453,;i769,{1;i2672,1;i4470,1;i4471,1
?skip;#o;#LL21;#WL18;#QL20;Z1453,;i769,1;i2672,{1;i4470,1;i4471,1
?skip;#o;#LL22;#WL18;#QL21;Z1453,;i769,1;i2672,1;i4471,1
?skip;#o;#LL23;#WL18;#QL22;Z1453,;i769,{1;i2672,1;i4471,1
?skip;#o;#LL24;#WL18;#QL23;Z1453,;i769,1;i2672,{1;i4471,1
#o;#LL18;z1453
#WL17;w1453,639,-8342,;V;n604
w1453,720,-8550,;a399;n192;x{15,0,1
?ROGUE;#o;w1453,610,-8788,;o2027,1,;n1932;M{0.3815;e
?ROGUE;#o;#W+;U2027;i2027,1;e;x{14,0,1
?MAGE/PRIEST/WARLOCK;#s;#LL25;#o;w1453,660,-8815,;o11288,1,;n612;e
?MAGE/PRIEST/WARLOCK;#o;#QL25;U11288;i11288,1;e
?MAGE/PRIEST/WARLOCK;#o;U11288;i11288,1;e
?MAGE/PRIEST/WARLOCK;#o;w1453,808,-8881,14;w1453,805,-8862,;o5208,1,;n1091;M{0.3340;i11288,{1;e
?MAGE/PRIEST/WARLOCK;#o;U5208;i5208,1;e
#LL17]] },
    { "F", "11-13 Loch Modan (Hunter)", 11, 13, "14-16 Darkshore", "HUNTER", [[
#LL1
#W+;w1426,-2443,-5560,15;w1432,-2603,-5833,20;Z1432,
n1920;w1432,-2603,-5833,;a224
w1432,-2635,-5843,;n1919;a267
#s;w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;t414;a416;a1339;n1915
n1917;w1432,-2954,-5394,;a418
w1432,-2974,-5378,;B1092;n1093
w1432,-3019,-5369,8;w1432,-3015,-5367,;a6387;n2009
n310;w1432,-2930,-5425,;t6387;a6391
#WL2;w1432,-2930,-5425,;f6;n310
n2010;w1455,-1121,-4708,;t6391;a6388
n2011;w1455,-1059,-4836,20;w1455,-1026,-4873,;t291;qo291
?HUNTER;w1455,-1274,-5022,;n1163;t6086
?HUNTER;#LL2;n165;w1455,-1152,-4821,;t6388;a6392
w1455,-1152,-4821,;F289;n165;Z1432,
w1432,-3019,-5369,8;w1432,-3015,-5367,;t6392;n2009
?HUNTER;#o;w1432,-2982,-5287,;o2511,1,;M{0.1300;n2025;e
?HUNTER;#W+;#o;U2511;i2511,1;e
#WL3;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914
#W+;w1432,-2652,-4817,100
w1432,-2677,-4826,;t1339;a1338;a307;n1911
?Human;w1432,-2677,-4826,;t1339;a1338;a307;n1911
#LL3;#W+;w1432,-2973,-4835,20
w1432,-2985,-4902,;c307,1
#WL4;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914
w1432,-2677,-4826,;t307;n1911
#LL4;w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;w1432,-3034,-4797,50;w1432,-2972,-4797,50;w1432,-2685,-5043,50;w1432,-2713,-5287,50;w1432,-3034,-4797,50;w1432,-2972,-4797,;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
o3173,3,418;m1913;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,;o3172,3,418;m1912;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,;o3174,3,418;m1914;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,
#s;w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;n1915;t416
n1917;w1432,-2954,-5394,;t418
w1432,-2739,-5384,0;w1432,-2757,-5533,0;w1432,-2914,-5804,0;w1432,-2864,-5866,0;w1432,-2739,-5384,40;w1432,-2757,-5533,40;w1432,-2914,-5804,40;w1432,-2864,-5866,40;w1432,-2928,-5896,;c224,1;m1929;c224,2;m1930;c267,1;m1929;m1930
n1920;w1432,-2603,-5833,;t224
n1919;w1432,-2635,-5843,;t267
#W+;w1432,-2534,-5648,5
w1432,-2534,-5648,;U279380;c86667,1
w1432,-3147,-4837,;t86667;n1927
#o;w1432,-3320,-5218,20;w1432,-3252,-5286,20;w1432,-3343,-5485,20;w1432,-3387,-5462,20;w1432,-3320,-5218,0;w1432,-3252,-5286,0;w1432,-3343,-5485,0;w1432,-3387,-5462,0;a86614;x{13,0,1
#o;w1432,-3105,-5210,5;w1432,-3087,-5217,;n2022;t86614;x{13,0,1
#W+;w1432,-3784,-5714,80
w1432,-3812,-5695,;a298;n291
#W+;w1432,-4281,-5580,80;w1432,-4291,-5646,25
a257;w1432,-4297,-5691,;n2026
w1432,-4203,-5668,60;w1432,-4122,-5878,60;w1432,-3946,-5829,60;w1432,-4108,-5633,60;w1432,-4100,-5519,60;w1432,-4203,-5668,60;w1432,-4122,-5878,60;w1432,-3946,-5829,60;w1432,-4108,-5633,60;w1432,-4100,-5519,60;w1432,-4203,-5668,;c257,1;m2027
w1432,-4297,-5691,;t257;n2026
w1432,-4269,-5653,;o4470,1,;o4471,1,;n2028
#W+;k;n166
w1432,-3019,-5369,8;w1432,-3021,-5359,;t298;a301;n2029
w1432,-2930,-5425,;f6;n310
#o;w1455,-1189,-4761,;n2030;r2550
w1455,-1304,-4631,;t301;n288
#WL5;w1455,-1330,-4840,;s2257;Z1453,
n1890;a6661
U17117;c6661,1;m1891
n1890;t6661;a6662
t6662;n2013
#LL5;z1453
n808;w1453,685,-8387,;a353
n1676;w1453,600,-8427,;t1338
?HUNTER;w1453,553,-8416,;R;n694
n610;w1453,613,-8796,;R
#LL6
w1453,660,-8815,;o5469,5,2178;o12238,6,1141;n612
#o;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;n612
w1453,766,-8804,;o6529,1,95065;o6530,3,95065;n1933
w1453,1269,-8541,;n151;a95065;t95065
?HUNTER skip;#o;#LL7;#WL8;#QL9;Z1439,;i769,1;i2672,1;i4470,1;i4471,1
?HUNTER skip;#o;#LL10;#WL8;#QL7;Z1439,;i769,{1;i2672,1;i4470,1;i4471,1
?HUNTER skip;#o;#LL11;#WL8;#QL10;Z1439,;i769,1;i2672,{1;i4470,1;i4471,1
?HUNTER skip;#o;#LL12;#WL8;#QL11;Z1439,;i769,1;i2672,1;i4471,1
?HUNTER skip;#o;#LL13;#WL8;#QL12;Z1439,;i769,{1;i2672,1;i4471,1
?HUNTER skip;#o;#LL14;#WL8;#QL13;Z1439,;i769,1;i2672,{1;i4471,1
?HUNTER;#o;w1453,1330,-8645,;z1439
?HUNTER;#LL8;w1453,1330,-8645,;z1439]] },
    { "F", "13-15 Westfall", 13, 15, "14-16 Darkshore", "!NightElf", [[
#o;l14
w1453,674,-8868,;B608;n609;b16509
#LL1
w1453,660,-8815,;o729,3,38;o730,3,38;o731,3,38;o732,3,38;o723,8,22
?Human;w1453,484,-8832,;t6261;a6285;n184
?!Skyborne;w1453,484,-8832,;F179<!NightElf;p2<NightElf;n184
#o;#WL2;w1429,876,-9814,;z1436
w1436,918,-9852,;a64;n1874
w1436,919,-9853,;a36;a151;n1875
#WL3;w1436,1055,-10129,65
w1436,1055,-10129,;n1876;a9;a109<!Human
#LL3;w1436,1043,-10112,;t36;n1877;a38;a22
?Human;#LL4;n1879;w1436,1022,-10501,;t6285
?!Human;#W+;w1436,1045,-10509,;n175;t109;qo109
w1436,1045,-10509,;n175;a12;t98021<Skyborne
?skip;w1436,1042,-10511,;n1878;a102
?Human;#QL4;w1436,1127,-10637,;n2015;a153
?!Human;n2015;w1436,1127,-10637,;a153
w1436,1167,-10653,;V;n2031
w1436,1180,-10636,;n2032;a92742;a92744
#WL5;c151,1
#WL6;o729,3,38;m2033;m2034;o731,3,38;m2035;m2036;o723,8,22;m2035;m2036
#WL6;c12,1;m2037;c12,2;m2038;c153,1;m2037;m2038
#LL6;qo399;w1436,1603,-10630,75
?skip;w1436,1213,-10154,;n2039;a92909
#s;#WL5;m2040;c9,1;o732,3,38;o814,5,103
w1436,1748,-10672,;c399,1;qo399
w1436,1404,-10291,;U254545;c92742,2
#WL5;o729,3,38;m2033;m2034;o731,3,38;m2035;m2036;o723,8,22;m2035;m2036
#WL5;c12,1;m2037;c12,2;m2038;c153,1;m2037;m2038
w1436,1267,-9927,75
#LL5;w1436,1290,-9850,;c64,1
?skip;#LL7;w1436,1043,-9715,60;w1436,1518,-9743,60;w1436,1413,-9721,60;w1436,1184,-9746,60;w1436,1027,-9716,60;w1436,1027,-9716,60;w1436,1518,-9743,60;w1436,1184,-9746,60;w1436,1413,-9721,;w1436,1518,-9743,0;w1436,1184,-9746,0;w1436,1028,-9710,0;c102,1;m2041;m2042
w1436,1192,-9642,60;w1436,1043,-9619,60;w1436,1192,-9642,60;w1436,1043,-9619,60;w1436,1192,-9642,;w1436,1043,-9619,0;o730,3,38;c92744,1;m2043;m2044
w1436,1005,-9717,60;w1436,1014,-9862,60;w1436,1192,-10175,60;w1436,1020,-10204,60;w1436,1014,-9862,;c151,1
w1436,1035,-9835,;U254545;c92742,1
?Human WARLOCK;#LL8;t64;t184;n1874;w1436,918,-9852,;t151;w1436,919,-9853,;n1875;qo184
?Human WARLOCK;#o;#LL8;t64;n1874;w1436,918,-9852,;t151;n1875;w1436,919,-9853,
#WL2;w1436,1055,-10129,;V;n1876
#o;qc9;n1876;w1436,1055,-10129,;t9
#o;w1436,1043,-10112,;t22;t38;qc22;qc38;n1877
#o;w1436,1043,-10112,;t22;qc22;n1877
#o;w1436,1043,-10112,;t38;qc38;n1877
#o;w1436,1213,-10154,;n2039;a92909;t92909;i255007,14;i255010,5
qa38;w1436,1132,-10147,60;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,80;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,60;w1436,1460,-10225,60;w1436,1239,-9908,;c9,1;m2040;o732,3,38;o814,5,103
#LL9;qd38;w1436,1132,-10147,60;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,80;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,60;w1436,1460,-10225,60;w1436,1239,-9908,;m2040;c9,1;o814,5,103
#o;qc9;S107,1;n1876;w1436,1055,-10129,;t9
#o;w1436,1213,-10154,;n2039;a92909;t92909;i255007,14;i255010,5
w1436,1180,-10383,75;w1436,1138,-10475,75;w1436,861,-10463,75;w1436,904,-10039,75;w1436,1105,-9848,75;w1436,1299,-10028,75;w1436,1341,-10402,75;w1436,1112,-10342,;o729,3,38;m2033;m2034;o731,3,38;m2035;m2036;o723,8,22;m2035;m2036
n1876;w1436,1055,-10129,;t9
#LL2;n1877;w1436,1043,-10112,;t38;t22
#o;w1436,1213,-10154,;n2039;a92909;t92909;i255007,14;i255010,5
w1436,1324,-10490,;c12,1;m2037;c12,2;m2038;c153,1;m2037;m2038
n175;w1436,1045,-10509,;t12
x{14,0,1;n175;w1436,1045,-10509,;a65
?skip;n1878;w1436,1042,-10511,;t102
n2015;w1436,1127,-10637,;t153
w1436,1180,-10636,;n2032;t92742;t92744
?!Skyborne;h;b16509;H}2;Z1453,;Z1439,
#WL10;w1436,1037,-10628,;f2;n177;Z1453,;Z1439,
#o;#LL11
?Human ROGUE;#o;w1453,610,-8788,;V;M{0.3815;e;n1932
?Skyborne;#o;w1453,674,-8868,;B608;n609;b16509
?Skyborne;#W+;w1453,562,-8385,20;w1453,522,-8352,;s2257;Z1455,
?Skyborne;#o;#LL12;a6661;n1890
?Skyborne;c6661,1;m1891
?Skyborne;t6661;n1890
?Skyborne;w1455,-1152,-4821,;p6;n165
?Skyborne WARRIOR;r2567;n1892;w1455,-1206,-5042,;r199;w1455,-1197,-5041,;n561
?Skyborne WARRIOR;#o;w1455,-1207,-5037,;o3107,1,;n1893;e
?Skyborne WARRIOR;#o;U3107;i3107,1;e
?Skyborne;h;b16509;H}2;Z1453,;Z1439,
?!NightElf;w1453,596,-8832,;o4470,1,;o4471,1,;n1066
?!NightElf;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;o769,50,2178;o2672,50,2178;n612
?!NightElf;#o;w1453,660,-8815,;o5469,5,2178;o12238,6,1141;n612
?NightElf HUNTER;#o;w1453,706,-8795,;o3027,1,;o11362,1,;o3026,1,;n606;M{0.7349;e
?ROGUE;w1453,377,-8752,;r1758;R;n697
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;r1160;R;n695;n696
?HUNTER;w1453,553,-8416,;R;n694
w1453,720,-8550,;t399;n192;qc399
?NightElf DRUID;w1453,1096,-8742,;R;n2045
?WARLOCK;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;r6222;n589
?MAGE;#o;#W+;w1453,874,-9015,10
?MAGE;w1453,885,-9006,;r2137;R;n686
?PRIEST/PALADIN;#o;#WL13;w1453,810,-8579,20
?Human PALADIN;qo1780;w1453,846,-8546,;t1780;n691
?PALADIN;#LL13;w1453,859,-8559,10;w1453,861,-8573,;R;r19742;n692
?PRIEST;w1453,863,-8520,;R;r8122;n693
#LL14
w1453,766,-8804,;o6529,1,95065;o6530,3,95065;n1933
?SHAMAN;w1453,1193,-8329,;n2046;a97220
w1453,1269,-8541,;n151;a95065;t95065
#o;#LL15;#WL10;#QL16;Z1439,;i769,1;i2672,1;i4470,1;i4471,1
#o;#LL17;#WL10;#QL15;Z1439,;i769,{1;i2672,1;i4470,1;i4471,1
#o;#LL18;#WL10;#QL17;Z1439,;i769,1;i2672,{1;i4470,1;i4471,1
#o;#LL19;#WL10;#QL18;Z1439,;i769,1;i2672,1;i4471,1
#o;#LL20;#WL10;#QL19;Z1439,;i769,{1;i2672,1;i4471,1
#o;#LL21;#WL10;#QL20;Z1439,;i769,1;i2672,{1;i4471,1
#o;w1453,1330,-8645,;z1439
#LL10;w1453,1330,-8645,;z1439]] },
    { "F", "14-16 Darkshore", 14, 16, "16-19 Darkshore", "", [[
?NightElf;#LL1;w1439,543,6342,;a3524;n575
?NightElf !DRUID;w1439,533,6400,;t6342;n2047
?DRUID NightElf;w1439,533,6400,;t6342;a6343;n2047
?NightElf;#o;#W+;w1439,530,6405,5;w1439,539,6414,8
?!NightElf;w1439,600,6425,;a963;n2048;x{11,0,1
?!NightElf;#o;#W+;w1439,526,6415,8
w1439,520,6406,;a983;n2049
w1439,516,6406,;B1409;n1410;b442
?NightElf;#o;w1439,497,6428,;a947;n2050;x{12,0,1
?NightElf;#o;w1439,472,6439,;a4811;n577;x{12,0,1
w1439,397,6438,;a2118;n2051
w1439,363,6435,;a984;n578
w1439,503,6402,;a98025
#o;w1439,577,6371,;a1138;a1141;t1141;i12238,6;n576;x{15,0,1
w1439,577,6371,;a1141;t1141;i12238,6;n576
#o;w1439,577,6371,;a1138;n576;x{15,0,1
?!NightElf;#LL1;w1439,538,6363,8;w1439,543,6342,;a3524;n575
?!NightElf;w1439,562,6343,;p26;n201
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#l;#WL2;w1439,273,5255,0;w1439,271,4903,0;w1439,439,5132,0;w1439,273,5255,40;w1439,271,4903,40;w1439,439,5132,40;r16828;n2052;r17255
#o;#WL3;w1439,92,6883,0;o5469,5,2178;m2053;S442,0
#s;#l;#LL4;w1439,580,6379,0;w1439,565,6147,0;w1439,631,5999,0;Ww1439,578,6084,60;Ww1439,511,6047,60;Ww1439,510,5990,60;Ww1439,535,5922,60;Ww1439,606,5894,60;Ww1439,643,5928,60;Ww1439,631,5999,60;Ww1439,578,6084,60;Ww1439,565,6147,60;Ww1439,549,6213,60;Ww1439,585,6220,60;Ww1439,590,6275,60;Ww1439,599,6348,60;Ww1439,580,6379,60;c983,1;m2054;m2055;qo983
w1439,559,6110,;c3524,1
?DRUID;#o;#LL5;#WL6;o2449,5,6123
?DRUID;#o;#WL6;#QL5;o2449,5,6123
#W+;c2118,1;m2056;U7586
#LL7;w1439,394,5993,;c984,1
#s;#l;#LL2;w1439,438,6029,0;w1439,379,5749,0;w1439,438,6029,50;w1439,418,5946,50;w1439,450,5852,50;w1439,446,5783,50;w1439,407,5806,50;w1439,379,5749,50;c2118,1;m2056;U7586
?NightElf;#l;w1439,580,6379,0;w1439,565,6147,0;w1439,631,5999,0;w1439,580,6379,60;w1439,599,6348,60;w1439,590,6275,60;w1439,585,6220,60;w1439,549,6213,60;w1439,565,6147,60;w1439,578,6084,60;w1439,511,6047,60;w1439,510,5990,60;w1439,535,5922,60;w1439,606,5894,60;w1439,643,5928,60;w1439,631,5999,60;w1439,578,6084,60;x12,-2500,
#o;#LL8;#QL2
#QL4;w1439,542,6314,;t983;a1001
#LL3;w1439,538,6363,8;w1439,543,6342,;t3524;a4681;n575
#o;#W+;w1439,531,6406,8;w1439,600,6425,12
w1439,600,6425,;a963;n2048
#o;#WL9;w1439,817,6423,15
#o;#WL10;w1439,742,6571,0;w1439,915,6334,0;w1439,778,6232,0;c1001,1;m2057;qo1001
#LL9;w1439,856,6311,;c4681,1
#o;w1439,577,6371,;a1138;n576;x{15,0,1
#LL10;w1439,538,6363,8;w1439,543,6342,;t4681;n575
?DRUID NightElf;#o;x12,0,
?DRUID NightElf;w1439,472,6439,;a4811;n577
?DRUID NightElf;#o;#WL11;w1439,117,6342,15
?DRUID NightElf;#o;#WL11;w1439,92,6326,;U15208;qo6001
?DRUID NightElf;#LL11;w1439,119,6344,;c6001,1;U15208;m2058
?DRUID NightElf;#LL12;qo4811;w1439,-157,6208,;c4811,1
?DRUID NightElf;#o;#W+;Z1450,
?DRUID NightElf;#W+;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?NightElf DRUID;w1438,951,8694,;t6343;n1788
?NightElf DRUID;#o;#W+;w1438,966,8781,;z1457
?DRUID NightElf;w1457,2564,10179,;t6001<NightElf;R;n581;qo6001
?DRUID NightElf;#W+;w1457,2637,9957,;z1438;Z1439,;S702,0
?DRUID NightElf;w1438,841,8641,;F210;n198;Z1439,
?DRUID NightElf;w1439,472,6439,;t4811;a4812;n577;qo4811
?DRUID NightElf;w1439,472,6439,;a4812;n577;qd4811
?DRUID NightElf;qo4812;w1439,468,6412,;c4812,1;U14338
w1439,497,6428,;a947;n2050
w1439,472,6439,;a4811;n577
w1439,397,6438,;t2118;a2138;n2051
w1439,363,6435,;t984;a985;a4761;n578
?NightElf WARRIOR/NightElf ROGUE;#s;#LL13;w1439,446,6536,0;a982;n2059;x{13,0,1
?NightElf WARRIOR/NightElf ROGUE;r2575;n2060;w1439,436,6543,;r2018;n2061;w1439,440,6546,
?NightElf WARRIOR/NightElf ROGUE;#o;w1439,443,6538,;n2062;o2901,1,;r2575
?NightElf WARRIOR/NightElf ROGUE;#o;#WL14;r2575
?!NightElf/!WARRIOR !ROGUE;w1439,446,6536,;a982;n2059;x{13,0,1
?NightElf WARRIOR/NightElf ROGUE;#o;#QL13;w1439,472,6556,;a2178;t2178;n2063;i5469,5
?NightElf ROGUE;#o;w1439,480,6571,;V;o2207,1,;e;n2064
#o;#W+;w1439,489,6565,;V;n2065
w1439,492,6581,;t4761;a4762;a954;a958;n2066
#o;w1439,492,6581,;t4761;a4762;a954;n2066
#o;w1439,492,6581,;t4761;a4762
#WL15;w1439,620,6769,0;w1439,603,6924,0;w1439,538,7023,0;w1439,405,7100,0;w1439,311,7077,0;w1439,620,6769,55;w1439,603,6924,55;c1001,1;m2057;qo1001;qo982
w1439,439,7078,;c982,1;qo982
#LL15;w1439,349,7133,;c982,2;qo982
#l;w1439,311,7077,0;w1439,405,7100,0;w1439,538,7023,0;w1439,311,7077,55;w1439,405,7100,55;w1439,538,7023,55;w1439,603,6924,55;w1439,620,6769,55;w1439,603,6924,55;w1439,620,6769,55;c1001,1;m2057;qo1001
#o;w1439,197,6965,;a4723;qo1001
#o;w1439,197,6965,;a4723;qo982
w1439,193,7084,;t1001;a1002;qc1001
#o;w1439,193,7084,;a1002;qd1001
#o;#WL16;w1439,47,6862,0;c1002,1;m2067;qd1001
#o;#WL16;w1439,92,6883,0;o5469,5,2178;m2053
#o;#LL16;#WL14;w1439,18,6748,20;w1439,49,6749,15
w1439,49,6749,;t954;a955;n2068;qo954
#o;#LL14;w1439,49,6749,;t954;n2068;qo954
#l;w1439,25,6736,0;w1439,-28,6613,0;w1439,-78,6738,0;w1439,25,6736,50;w1439,31,6700,50;w1439,31,6665,50;w1439,27,6630,50;w1439,6,6599,50;w1439,-28,6613,50;w1439,-17,6646,50;w1439,-12,6680,50;w1439,-38,6717,50;w1439,-60,6727,50;w1439,-78,6738,50;w1439,-131,6754,50;w1439,-165,6755,50;w1439,-138,6714,50;w1439,-148,6692,50;w1439,-60,6726,50;c955,1;m2069;m2070;qo955
w1439,49,6749,;t955;a956;n2068;qc955
#o;w1439,49,6749,;a956;n2068;qd955
#o;#WL17;X955;qa955
#l;w1439,-32,6741,0;w1439,-34,6597,0;w1439,-161,6728,0;w1439,-32,6741,45;w1439,-67,6683,45;w1439,-67,6672,45;w1439,-106,6624,45;w1439,-34,6597,45;w1439,-154,6688,45;w1439,-197,6708,45;w1439,-161,6728,45;c956,1;m2071;qd955
w1439,49,6749,;t956;a957;n2068;qc956
w1439,49,6749,;a957;n2068;qd956
?NightElf/Dwarf/Human HUNTER;#o;w1439,25,6736,0;w1439,-28,6613,0;w1439,-78,6738,0;w1439,25,6736,50;w1439,31,6700,50;w1439,31,6665,50;w1439,27,6630,50;w1439,6,6599,50;w1439,-28,6613,50;w1439,-17,6646,50;w1439,-12,6680,50;w1439,-38,6717,50;w1439,-60,6727,50;w1439,-78,6738,50;w1439,-131,6754,50;w1439,-165,6755,50;w1439,-138,6714,50;w1439,-148,6692,50;w1439,-60,6726,50;x13,0,
?NightElf/HUNTER/DRUID/WARRIOR;#o;#WL18;w1439,92,6883,0;o5469,5,2178;m2053;S442,0
?NightElf/HUNTER/DRUID/WARRIOR;#o;#WL18;c1002,1;m2067;qd1001
#WL12;o6889,10,2178;m2072;m2073;m2074;m2075
?!NightElf !HUNTER !DRUID !WARRIOR;#WL12;o6889,50,90;m2072;m2073;m2074;m2075
#LL12;w1439,-157,6208,;c4811,1
?NightElf/HUNTER/WARRIOR/DRUID;#o;#WL19;h;H}0;S442,0;qd6001<DRUID
?NightElf/HUNTER/DRUID/WARRIOR;#o;#LL18;#WL19;w1439,472,6439,;s442;H{0<!DRUID
?NightElf/HUNTER/DRUID/WARRIOR;#o;w1439,472,6439,;t4811;a4812;n577
?HUNTER/DRUID/WARRIOR;#o;w1439,472,6439,;t4811;a4812;n577;e<HUNTER/DRUID
?NightElf/HUNTER/DRUID/WARRIOR !HUNTER;#o;#LL19;w1439,472,6439,;a4812;n577;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#o;w1439,468,6412,;c4812,1;U14338;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#o;#WL20;o5469,5,2178;m2053;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#o;#WL21;o6889,10,2178;m2072;m2073;m2074;m2075;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#o;#WL21;o6889,50,90;m2072;m2073;m2074;m2075;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#o;#WL20;c1002,1;m2067;qo1002;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#LL21;w1439,-157,6208,;t4812;a4813;qd4811
?NightElf/HUNTER/DRUID/WARRIOR;#o;#l;w1439,-131,6210,0;w1439,-28,5961,0;w1439,-13,6186,0;w1439,-27,6379,0;w1439,-131,6210,60;w1439,-87,6168,60;w1439,-79,6114,60;w1439,-56,6082,60;w1439,-49,6031,60;w1439,-28,5961,60;w1439,6,5993,60;w1439,34,6057,60;w1439,32,6117,60;w1439,-12,6132,60;w1439,-13,6186,60;w1439,22,6213,60;w1439,39,6242,60;w1439,87,6291,60;w1439,175,6320,60;w1439,144,6352,60;w1439,119,6395,60;w1439,-27,6379,60;o6889,10,2178;m2072;m2073;m2074;m2075;qd4811
?NightElf !HUNTER/WARRIOR/DRUID;#o;#WL20;h;H}0;S442,0;qd6001<DRUID;qd4811
?NightElf !HUNTER/DRUID/WARRIOR;#o;#W+;w1439,472,6439,;s442;H{0<!DRUID;qd4811
?NightElf !HUNTER/DRUID/WARRIOR;w1439,472,6439,;t4813;t3;n577;qd4811
?NightElf !HUNTER/DRUID/WARRIOR;w1439,472,6439,;t4813;t3;n577;qd4811
?DRUID/WARRIOR;#o;#WL22;U15397;i15397,1;e;qd4811
?NightElf !HUNTER/DRUID/WARRIOR;#o;w1439,446,6536,;t982;n2059;qc982
?DRUID;#o;#WL22;o5469,5,2178;m2053;S447,0
?NightElf !HUNTER/DRUID/WARRIOR;#o;#l;#LL23;w1439,328,5943,0;w1439,310,5878,0;w1439,370,6015,50;w1439,338,6000,50;w1439,306,5961,50;w1439,328,5943,50;w1439,310,5878,50;w1439,362,5859,50;w1439,375,5871,50;w1439,324,5919,50;w1439,365,5972,50;c985,1;m2076;c985,2;m2077;qd4811
?NightElf !HUNTER/DRUID/WARRIOR;#o;#WL24;c2138,1;m2056;qd4811;S447,0
?NightElf !HUNTER/DRUID/WARRIOR;#o;#LL25;w1439,511,5619,;a4722;qd4811
#o;#LL26;w1439,302,5725,;a953;n2078;qd4811
#LL20
#o;#WL22;c1002,1;m2067;m2079;qd1001;qa4811
?!NightElf !DRUID !WARRIOR;#l;w1439,-131,6210,0;w1439,-28,5961,0;w1439,-13,6186,0;w1439,-27,6379,0;w1439,-131,6210,60;w1439,-87,6168,60;w1439,-79,6114,60;w1439,-56,6082,60;w1439,-49,6031,60;w1439,-28,5961,60;w1439,6,5993,60;w1439,34,6057,60;w1439,32,6117,60;w1439,-12,6132,60;w1439,-13,6186,60;w1439,22,6213,60;w1439,39,6242,60;w1439,87,6291,60;w1439,175,6320,60;w1439,144,6352,60;w1439,119,6395,60;w1439,-27,6379,60;o6889,10,2178;m2072;m2073;m2074;m2075
#s;#LL24;w1439,190,5763,0;w1439,111,5727,0;w1439,121,5606,0;w1439,159,5684,0;Ww1439,190,5763,50;Ww1439,170,5772,50;Ww1439,161,5790,50;Ww1439,111,5727,50;Ww1439,96,5708,50;Ww1439,74,5701,50;Ww1439,121,5606,50;Ww1439,118,5601,50;Ww1439,139,5619,50;Ww1439,159,5684,50;c963,1;m2080
#s;#LL27;w1439,147,5827,0;w1439,192,5606,0;w1439,55,5691,0;Ww1439,147,5827,55;Ww1439,210,5806,55;Ww1439,217,5724,55;Ww1439,187,5661,55;Ww1439,192,5606,55;Ww1439,140,5564,55;Ww1439,109,5570,55;Ww1439,63,5618,55;Ww1439,55,5691,55;Ww1439,98,5723,55;Ww1439,74,5759,55;c958,1;m2081;m2082;m2083;qo958
#LL22;w1439,302,5725,;a953;n2078;qa4811
w1439,148,5576,;c953,2;qo953
w1439,166,5634,;c957,1;qo957
#LL28;w1439,106,5770,;c953,1;qo953
qo98025;Ww1439,-18,5780,;c98025,1;m2084
qc953;w1439,302,5725,;t953;n2078
#o;#WL29;o5469,5,2178;m2053
#o;#WL29;c1002,1;m2067;m2079;qo1002
#o;#WL29;c2138,1;m2056
#LL30;w1439,511,5619,;a4722
#l;#LL29;w1439,328,5943,0;w1439,310,5878,0;w1439,370,6015,50;w1439,338,6000,50;w1439,306,5961,50;w1439,328,5943,50;w1439,310,5878,50;w1439,362,5859,50;w1439,375,5871,50;w1439,324,5919,50;w1439,365,5972,50;c985,1;m2076;c985,2;m2077
#o;#WL31;o5469,5,2178;m2053;qa2178
#o;#WL31;c1002,1;m2067;qo1002
#o;#LL31;#WL32;w1439,538,6363,;s442;qo4722
w1439,538,6363,8;w1439,543,6342,;t4722;t4723;n575;qo4723
#o;w1439,538,6363,8;w1439,543,6342,;t4722;n575
w1439,577,6371,;a1138;n576;x{15,0,1
?!NightElf;#o;#W+;w1439,531,6406,8;w1439,600,6425,12
?!NightElf;#o;w1439,600,6425,;t963;n2048;qc963
qo98025;w1439,473,6440,;n2085;t98025;t4813<NightElf HUNTER;t3<NightElf HUNTER
?NightElf HUNTER;#o;w1439,473,6440,;n2085;t4813;t3
?NightElf HUNTER;#o;#WL22;U15397;i15397,1;e;qd4811
w1439,472,6439,;t4811;a4812;n577;qo4811
w1439,472,6439,;t4812;n577;qc4812
w1439,468,6412,;c4812,1;U14338
#o;w1439,397,6438,;t2138;a2139;n2051;qc2138
#o;w1439,397,6438,;a2139;n2051;qd2138
w1439,363,6435,;t985;a986;n578
#o;#W+;w1439,369,6450,6;w1439,377,6447,6
w1439,384,6431,;a965;n2086
#o;#WL33;w1439,446,6536,;V;o2678,50,90;o6889,50,90;n2059;i6889,1
?NightElf;w1439,446,6536,;V;o6529,1,;o6530,3,;n2059
w1439,446,6536,;a982;n2059
#o;w1439,446,6536,;t982;n2059;qc982
#LL33;w1439,485,6514,;i6889,1
#o;w1439,472,6556,;a2178;t2178;n2063;i5469,5
#LL32;w1439,492,6581,;t958;a97914<NightElf;n2066;qc958
?NightElf;#o;#W+;w1439,531,6406,8;w1439,600,6425,12
?NightElf;#o;w1439,600,6425,;t963;n2048;qc963
#LL34
#LL35;w1439,929,6544,;z1453;Z1432,;Z1426,;Z1455,;Z1437,;Z1453,;Z1433,
w1453,1269,-8541,;a95065;t95065;n2092
?ROGUE/WARRIOR/HUNTER;w1453,1194,-8332,;n2046;a97220
?ROGUE/WARRIOR/HUNTER;#W+;w1453,1194,-8361,10;w1453,1076,-8408,15;w1453,1001,-8500,10;w1453,986,-8471,15;w1453,960,-8502,15;w1453,981,-8582,15;w1453,876,-8681,10
?DRUID;w1453,1096,-8742,;R;n2045
?PRIEST;w1453,863,-8520,;R;n693
w1453,720,-8550,;t97914;a97926;n192
?ROGUE/WARRIOR/HUNTER;w1453,613,-8796,;r201<ROGUE;r202<WARRIOR/HUNTER;n610
?ROGUE/WARRIOR/HUNTER;w1453,569,-8849,;n2093;t97220;a97222
?ROGUE/WARRIOR/HUNTER;w1453,569,-8860,;U277198;c97222,1
?ROGUE/WARRIOR/HUNTER;#LL36;w1453,567,-8848,;n2093;t97222
?ROGUE;w1453,377,-8752,;R;n697
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
#LL37;#W+;w1453,562,-8385,20;w1453,522,-8352,;s2257;Z1455,;Z1432,;Z1426,
#W+;z1455;Z1432,;Z1426,
a6661;n1890
c6661,1;m1891
t6661;n1890
#W+;z1455;Z1432,;Z1426,
a2039;n245;w1455,-1261,-4836,
w1455,-1152,-4821,;p6;n165
w1455,-1235,-5036,;R;n601
?WARRIOR;r2567;n1892;w1455,-1206,-5042,;r199;w1455,-1197,-5041,;n561
?WARRIOR;#o;w1455,-1207,-5037,;o3107,1,;n1893;e
?WARRIOR;#o;#WL38;U3107;i3107,1;e
#LL39
#W+;z1426
w1426,-1148,-5502,30;w1426,-1212,-5427,15;w1426,-1256,-5430,20
#W+;m1896
w1426,-1305,-5514,;n1897;a314
w1426,-1291,-5670,10;m1896;n2094;c314,1
w1426,-1305,-5514,;n1897;t314
#LL40;w1432,-2449,-5562,20;w1432,-2534,-5642,20;w1432,-2566,-5671,20;w1432,-2576,-5683,20;w1432,-2584,-5708,20;w1432,-2587,-5735,;s924;Z1432,
w1432,-2603,-5833,;a224;n1920
#o;#W+;w1432,-2636,-5879,12;w1432,-2645,-5875,12;w1432,-2631,-5848,12
w1432,-2635,-5843,;a267;n1919
w1432,-2729,-5535,;c224,1;m1929;c224,2;m1930;c267,1;m1929;m1930;qo224;qo267
#o;#LL41;#W+;s144
#o;#W+;a416;a1339;n2095
#LL42
#o;#WL43;X1338
#LL43;w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;a416;a1339;n1915
w1432,-2930,-5425,;p8;n310
#o;#WL44;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914
#o;#W+;w1432,-2677,-5778,10;w1432,-2648,-5877,15
w1432,-2635,-5843,;t267;n1919;qc267
#LL44;w1432,-2603,-5833,;t224;n1920;qc224
#o;#WL45;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
#o;#LL45;#WL46;w1432,-2642,-4819,;s925
#o;#WL46;#QL45;w1432,-2642,-4819,15;w1432,-2663,-4818,12
#LL46;w1432,-2677,-4826,;t1339;a307;n1911
#o;#l;#WL47;w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;Ww1432,-3034,-4797,50;Ww1432,-2972,-4797,50;Ww1432,-2685,-5043,50;Ww1432,-2713,-5287,50;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
#o;#LL48;#W+;w1432,-2973,-4835,20
w1432,-2985,-4902,;c307,1
?WARRIOR;#LL47;#o;w1432,-3176,-4669,;o4778,1,307;o4777,1,307;n1928;i4778,{1;i4777,{1;e
?WARRIOR;#o;#WL49;U4778;i4778,1;e;x{14,0,1
?WARRIOR;#o;#WL49;U4777;i4777,1;e;x{13,0,1
#LL47
w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;w1432,-3034,-4797,50;w1432,-2972,-4797,50;w1432,-2685,-5043,50;w1432,-2713,-5287,50;w1432,-3034,-4797,50;w1432,-2972,-4797,;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
#o;#WL49;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
#o;#W+;w1432,-2642,-4819,15;w1432,-2663,-4818,15
#o;#W+;w1432,-2659,-4822,;V;n1910
#LL49;w1432,-2677,-4826,;t307;a1338;n1911
o3173,3,418;m1913;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,;o3172,3,418;m1912;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,;o3174,3,418;m1914;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,
#WL50;n1915;t416
#o;#WL50;w1432,-2967,-5366,10;w1432,-2971,-5375,12
w1432,-2954,-5394,;a418;t418;n1917
#LL50;w1432,-3019,-5369,8;w1432,-3021,-5359,;a436;n2029
w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;n1915;t416
#l;w1432,-3320,-5218,20;w1432,-3252,-5286,20;w1432,-3343,-5485,20;w1432,-3387,-5462,20;w1432,-3320,-5218,0;w1432,-3252,-5286,0;w1432,-3343,-5485,0;w1432,-3387,-5462,0;a86614
w1432,-3784,-5714,;t436;n2096
w1432,-3812,-5695,;a298;n291
a257;w1432,-4297,-5691,;n2026
?ROGUE/HUNTER/WARRIOR/DRUID;w1432,-4272,-5665,;V;n2097
#l;w1432,-4203,-5668,60;w1432,-4122,-5878,60;w1432,-3946,-5829,60;w1432,-4108,-5633,60;w1432,-4100,-5519,60;c257,1;m2027
#W+;w1432,-4281,-5580,80;w1432,-4291,-5646,25
w1432,-4297,-5691,;t257;n2026
a385;a86758;w1432,-4249,-5622,;n2098
#W+;c385,1;c385,2;m2099
w1432,-3704,-5297,;c86758,1;m2100
w1432,-3747,-5369,;n2101;t2039
#W+;w1432,-3503,-5192,200
w1432,-3617,-5192,80;w1432,-3505,-5224,60;w1432,-3488,-5146,60;w1432,-3503,-5189,;c385,1;c385,2;m2099
t385;t86758;w1432,-4249,-5622,;n2098
#o;w1432,-4297,-5691,;a258;n2026
#o;w1432,-4053,-5400,70;w1432,-4085,-5286,70;w1432,-3955,-5205,70;w1432,-3803,-5258,70;w1432,-3695,-5077,70;w1432,-4002,-5221,70;w1432,-4031,-5441,70;w1432,-3909,-5208,;c258,1;m2102;qo258
#o;#W+;w1432,-4281,-5580,80;w1432,-4291,-5646,25
#o;w1432,-4297,-5691,;t258;n2026;qo258
#o;x16,-2360,
k
w1432,-3019,-5369,8;w1432,-3021,-5359,;t298;a301;n2029
w1432,-3105,-5210,5;w1432,-3087,-5217,;n2022;t86614
#LL51
#LL52;w1432,-2930,-5425,;f6;n310;Z1455,
w1455,-1304,-4631,;t301;n288
?HUNTER;w1455,-1266,-5007,;R;n600
?PRIEST;w1455,-897,-4607,;R;n1399
?PRIEST/DRUID;#LL53;#WL54;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o20744,1,;o21072,20,;n856;n857;n858
?ROGUE;w1455,-1121,-4650,;R;n602
?WARRIOR;w1455,-1235,-5036,;R;n601
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
h;Z1439,
?NightElf;w1439,577,6371,;a1138;n576
w1439,439,7078,;c982,1;qo982
#LL15;w1439,349,7133,;c982,2;qo982
#o;w1439,197,6965,;a4723;qo982
#o;#WL55;w1439,47,6862,0;c1002,1;m2067;m2079;qo1002
#o;#WL55;w1439,92,6883,0;o5469,5,2178;m2053
#o;#WL55;o6889,50,90;m2072;m2073;m2074;m2075;S446,0;S452,0
w1439,-157,6208,;t4812;a4813
#LL56;w1439,49,6749,;t957;qo957;n2068
#o;#WL57;c2138,1;m2056
#LL55;w1439,197,6965,;a4723
#o;#WL57;o5469,5,2178;m2053;m2087
#o;#WL57;c1002,1;m2067;m2079;qo1002
#LL57;w1439,48,7434,;a4725
#o;#W+;w1439,-6,7401,0;w1439,-203,7398,0;w1439,-312,7352,0;w1439,-6,7401,70;w1439,-36,7445,70;w1439,-160,7436,70;w1439,-203,7398,70;w1439,-242,7427,70;w1439,-312,7352,70;w1439,-288,7274,70;c1138,1;m2088
w1439,-386,7220,;c4762,1;U12350
#o;#W+;w1439,-407,7300,20;w1439,-418,7261,12;qc1002
#o;w1439,-418,7261,;t1002;a1003;qc1002
w1439,-418,7261,;a1003;qd1002
?HUNTER/DRUID;#o;#WL58;c2138,1;m2056
?HUNTER/DRUID;#o;#WL58;o5469,5,2178;m2087
?HUNTER/DRUID;#o;#WL58;c1002,1;m2079;qo1002
?HUNTER/DRUID;#o;#WL58;w1439,-407,7300,20;w1439,-431,7269,30;w1439,-659,7247,15;qa1002<!NightElf/HUNTER
?HUNTER/DRUID;#LL58;w1439,-659,7247,;t965;a966;n2089
?HUNTER/DRUID;#l;w1439,-676,7176,0;w1439,-739,7151,0;w1439,-729,7172,0;w1439,-676,7176,50;w1439,-685,7153,50;w1439,-711,7168,50;w1439,-714,7156,50;w1439,-739,7151,50;w1439,-778,7127,50;w1439,-810,7184,50;w1439,-795,7188,50;w1439,-762,7172,50;w1439,-729,7172,50;w1439,-710,7202,50;c966,1;m2090
?HUNTER/DRUID;w1439,-659,7247,;t966;a967;n2089
?HUNTER/DRUID;#l;w1439,-571,7196,0;w1439,-609,7003,0;w1439,-319,7008,0;w1439,-261,7176,0;w1439,-571,7196,60;w1439,-514,7184,60;w1439,-533,7111,60;w1439,-589,7083,60;w1439,-609,7003,60;w1439,-416,6922,60;w1439,-378,6936,60;w1439,-387,7002,60;w1439,-319,7008,60;w1439,-319,7094,60;w1439,-327,7132,60;w1439,-304,7194,60;w1439,-261,7176,60;w1439,-204,7146,60;o5469,5,2178;m2087
#o;#WL59;c2138,1;m2056
#o;#WL59;c1002,1;m2079;qo1002
#o;#l;w1439,-571,7196,0;w1439,-609,7003,0;w1439,-319,7008,0;w1439,-261,7176,0;w1439,-571,7196,60;w1439,-514,7184,60;w1439,-533,7111,60;w1439,-589,7083,60;w1439,-609,7003,60;w1439,-416,6922,60;w1439,-378,6936,60;w1439,-387,7002,60;w1439,-319,7008,60;w1439,-319,7094,60;w1439,-327,7132,60;w1439,-304,7194,60;w1439,-261,7176,60;w1439,-204,7146,60;o5469,5,2178;m2087;i5469,3
#l;w1439,-571,7196,0;w1439,-609,7003,0;w1439,-319,7008,0;w1439,-261,7176,0;w1439,-204,7146,60;w1439,-261,7176,60;w1439,-304,7194,60;w1439,-327,7132,60;w1439,-319,7094,60;w1439,-319,7008,60;w1439,-387,7002,60;w1439,-378,6936,60;w1439,-416,6922,60;w1439,-609,7003,60;w1439,-589,7083,60;w1439,-533,7111,60;w1439,-514,7184,60;w1439,-571,7196,60;o5469,5,2178;m2087
#o;w1439,-418,7261,;t1002;a1003;qc1002;S456,1
#o;#LL59;#W+;w1439,-657,6905,20;w1439,-668,6866,40
?DRUID;w1439,-660,6874,;c6122,1;qo6122
#LL60;w1439,-690,6751,12;w1439,-707,6748,12;w1439,-719,6788,12;c947,1;w1439,-663,6877,8;w1439,-679,6849,8;w1439,-667,6819,8;w1439,-680,6780,8;w1439,-663,6877,8;w1439,-679,6849,8;w1439,-667,6819,8;w1439,-680,6780,8;w1439,-663,6877,;c947,2;w1439,-686,6746,
?skip;#o;#LL61;#WL62;w1439,-658,6825,;w1439,210,6739,20
#WL62;o5469,5,2178;m2053;qa2178
#WL62;#QL61;c1002,1;m2067;m2079;qo1002
#o;#LL62;#WL6;s442
#LL6;w1439,492,6581,;t4762;a4763;n2066
w1439,472,6556,;a2178;t2178;n2063;i5469,5
?DRUID;#o;qo6122;w1439,472,6556,;t6122;a6123;n2063
?DRUID;#o;qd6123;w1439,472,6556,;a6123;n2063
?!NightElf;#o;w1439,489,6506,;a729;n579;qc2138
w1439,446,6536,;t982;n2059
?!NightElf;w1439,489,6506,;a729;n579
w1439,397,6438,;t2138;a2139;n2051;qc2138
w1439,397,6438,;a2139;n2051;qd2138
w1439,472,6439,;t4813;n577
w1439,467,6409,;o12347,1,4763;U12346;qo4763
w1439,497,6428,;t947;a948;n2050
w1439,504,6402,;a4740
#o;w1439,577,6371,;t1138;n576;qc1138
#o;w1439,538,6363,8;w1439,543,6342,;t4723;t4725;n575;qo4723
#o;#LL63;w1439,538,6363,8;w1439,543,6342,;t4725;n575
?DRUID;#o;w1439,328,5943,0;w1439,310,5878,0;w1439,370,6015,50;w1439,338,6000,50;w1439,306,5961,50;w1439,328,5943,50;w1439,310,5878,50;w1439,362,5859,50;w1439,375,5871,50;w1439,324,5919,50;w1439,365,5972,50;x16,0,;m2076;m2077
?DRUID;#o;#WL64;w1439,562,6343,;F207;n201
?NightElf DRUID;#o;w1438,951,8694,;t6343;n1788
?DRUID;#o;#LL64;#W+;w1438,966,8781,;z1457
?DRUID;w1457,2564,10179,;a26;R;n581
?DRUID;#o;#W+;X729
?NightElf DRUID;w1438,2608,9642,;a730;n585
?DRUID;#o;#WL65;Z1450,
?DRUID;w1450,-2676,8019,;t26;a29;n652
?DRUID;w1450,-2595,7697,;o15877,1,29
?DRUID;#o;#W+;i15877,1
?DRUID;w1450,-2213,7855,;c29,1;U15877
?DRUID;#LL65;w1450,-2224,7874,;t29;a272;n2091
?DRUID;#o;h;Z1439,]] },
    { "F", "15-16 Loch Modan", 15, 16, "", "", [[
#LL1;w1439,929,6544,;z1453;Z1432,;Z1426,;Z1455,;Z1437,;Z1453,;Z1433,
w1453,1269,-8541,;a95065;t95065;n2092
?ROGUE/WARRIOR/HUNTER;w1453,1194,-8332,;n2046;a97220
?ROGUE/WARRIOR/HUNTER;#W+;w1453,1194,-8361,10;w1453,1076,-8408,15;w1453,1001,-8500,10;w1453,986,-8471,15;w1453,960,-8502,15;w1453,981,-8582,15;w1453,876,-8681,10
?DRUID;w1453,1096,-8742,;R;n2045
?PRIEST;w1453,863,-8520,;R;n693
w1453,720,-8550,;t97914;a97926;n192
?ROGUE/WARRIOR/HUNTER;w1453,613,-8796,;r201<ROGUE;r202<WARRIOR/HUNTER;n610
?ROGUE/WARRIOR/HUNTER;w1453,569,-8849,;n2093;t97220;a97222
?ROGUE/WARRIOR/HUNTER;w1453,569,-8860,;U277198;c97222,1
?ROGUE/WARRIOR/HUNTER;#LL2;w1453,567,-8848,;n2093;t97222
?ROGUE;w1453,377,-8752,;R;n697
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
#LL3;#W+;w1453,562,-8385,20;w1453,522,-8352,;s2257;Z1455,;Z1432,;Z1426,
#W+;z1455;Z1432,;Z1426,
a6661;n1890
c6661,1;m1891
t6661;n1890
#W+;z1455;Z1432,;Z1426,
a2039;n245;w1455,-1261,-4836,
w1455,-1152,-4821,;p6;n165
w1455,-1235,-5036,;R;n601
?WARRIOR;r2567;n1892;w1455,-1206,-5042,;r199;w1455,-1197,-5041,;n561
?WARRIOR;#o;w1455,-1207,-5037,;o3107,1,;n1893;e
?WARRIOR;#o;#WL4;U3107;i3107,1;e
#LL5
#W+;z1426
w1426,-1148,-5502,30;w1426,-1212,-5427,15;w1426,-1256,-5430,20
#W+;m1896
w1426,-1305,-5514,;n1897;a314
w1426,-1291,-5670,10;m1896;n2094;c314,1
w1426,-1305,-5514,;n1897;t314
#LL6;w1432,-2449,-5562,20;w1432,-2534,-5642,20;w1432,-2566,-5671,20;w1432,-2576,-5683,20;w1432,-2584,-5708,20;w1432,-2587,-5735,;s924;Z1432,
w1432,-2603,-5833,;a224;n1920
#o;#W+;w1432,-2636,-5879,12;w1432,-2645,-5875,12;w1432,-2631,-5848,12
w1432,-2635,-5843,;a267;n1919
w1432,-2729,-5535,;c224,1;m1929;c224,2;m1930;c267,1;m1929;m1930;qo224;qo267
#o;#LL7;#W+;s144
#o;#W+;a416;a1339;n2095
#LL8
#o;#WL9;X1338
#LL9;w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;a416;a1339;n1915
w1432,-2930,-5425,;p8;n310
#o;#WL10;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914
#o;#W+;w1432,-2677,-5778,10;w1432,-2648,-5877,15
w1432,-2635,-5843,;t267;n1919;qc267
#LL10;w1432,-2603,-5833,;t224;n1920;qc224
#o;#WL11;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
#o;#LL11;#WL12;w1432,-2642,-4819,;s925
#o;#WL12;#QL11;w1432,-2642,-4819,15;w1432,-2663,-4818,12
#LL12;w1432,-2677,-4826,;t1339;a307;n1911
#o;#l;#WL13;w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;Ww1432,-3034,-4797,50;Ww1432,-2972,-4797,50;Ww1432,-2685,-5043,50;Ww1432,-2713,-5287,50;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
#o;#LL14;#W+;w1432,-2973,-4835,20
w1432,-2985,-4902,;c307,1
?WARRIOR;#LL13;#o;w1432,-3176,-4669,;o4778,1,307;o4777,1,307;n1928;i4778,{1;i4777,{1;e
?WARRIOR;#o;#WL15;U4778;i4778,1;e;x{14,0,1
?WARRIOR;#o;#WL15;U4777;i4777,1;e;x{13,0,1
#LL13
w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;w1432,-3034,-4797,50;w1432,-2972,-4797,50;w1432,-2685,-5043,50;w1432,-2713,-5287,50;w1432,-3034,-4797,50;w1432,-2972,-4797,;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
#o;#WL15;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
#o;#W+;w1432,-2642,-4819,15;w1432,-2663,-4818,15
#o;#W+;w1432,-2659,-4822,;V;n1910
#LL15;w1432,-2677,-4826,;t307;a1338;n1911
o3173,3,418;m1913;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,;o3172,3,418;m1912;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,;o3174,3,418;m1914;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,
#WL16;n1915;t416
#o;#WL16;w1432,-2967,-5366,10;w1432,-2971,-5375,12
w1432,-2954,-5394,;a418;t418;n1917
#LL16;w1432,-3019,-5369,8;w1432,-3021,-5359,;a436;n2029
w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;n1915;t416
#l;w1432,-3320,-5218,20;w1432,-3252,-5286,20;w1432,-3343,-5485,20;w1432,-3387,-5462,20;w1432,-3320,-5218,0;w1432,-3252,-5286,0;w1432,-3343,-5485,0;w1432,-3387,-5462,0;a86614
w1432,-3784,-5714,;t436;n2096
w1432,-3812,-5695,;a298;n291
a257;w1432,-4297,-5691,;n2026
?ROGUE/HUNTER/WARRIOR/DRUID;w1432,-4272,-5665,;V;n2097
#l;w1432,-4203,-5668,60;w1432,-4122,-5878,60;w1432,-3946,-5829,60;w1432,-4108,-5633,60;w1432,-4100,-5519,60;c257,1;m2027
#W+;w1432,-4281,-5580,80;w1432,-4291,-5646,25
w1432,-4297,-5691,;t257;n2026
a385;a86758;w1432,-4249,-5622,;n2098
#W+;c385,1;c385,2;m2099
w1432,-3704,-5297,;c86758,1;m2100
w1432,-3747,-5369,;n2101;t2039
#W+;w1432,-3503,-5192,200
w1432,-3617,-5192,80;w1432,-3505,-5224,60;w1432,-3488,-5146,60;w1432,-3503,-5189,;c385,1;c385,2;m2099
t385;t86758;w1432,-4249,-5622,;n2098
#o;w1432,-4297,-5691,;a258;n2026
#o;w1432,-4053,-5400,70;w1432,-4085,-5286,70;w1432,-3955,-5205,70;w1432,-3803,-5258,70;w1432,-3695,-5077,70;w1432,-4002,-5221,70;w1432,-4031,-5441,70;w1432,-3909,-5208,;c258,1;m2102;qo258
#o;#W+;w1432,-4281,-5580,80;w1432,-4291,-5646,25
#o;w1432,-4297,-5691,;t258;n2026;qo258
#o;x16,-2360,
k
w1432,-3019,-5369,8;w1432,-3021,-5359,;t298;a301;n2029
w1432,-3105,-5210,5;w1432,-3087,-5217,;n2022;t86614
#LL17
#LL18;w1432,-2930,-5425,;f6;n310;Z1455,
w1455,-1304,-4631,;t301;n288
?HUNTER;w1455,-1266,-5007,;R;n600
?PRIEST;w1455,-897,-4607,;R;n1399
?PRIEST/DRUID;#LL19;#WL20;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o20744,1,;o21072,20,;n856;n857;n858
?ROGUE;w1455,-1121,-4650,;R;n602
?WARRIOR;w1455,-1235,-5036,;R;n601
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
h;Z1439,]] },
    { "F", "16-19 Darkshore", 16, 19, "19-20 Redridge<!HUNTER;20-21 Darkshore/Ashenvale<!HUNTER;19-21 Darkshore/Ashenvale<HUNTER", "", [[
w1439,504,6402,;a4740
?NightElf;w1439,489,6506,;t730;a729;n579;qo730
?NightElf;#o;w1439,489,6506,;a729;n579
w1439,492,6581,;t4762;a4763;n2066
w1439,467,6409,;U12346;o12347,1,4763;qo4763
w1439,190,5763,0;w1439,111,5727,0;w1439,121,5606,0;w1439,159,5684,0;Ww1439,190,5763,50;Ww1439,170,5772,50;Ww1439,161,5790,50;Ww1439,111,5727,50;Ww1439,96,5708,50;Ww1439,74,5701,50;Ww1439,121,5606,50;Ww1439,118,5601,50;Ww1439,139,5619,50;Ww1439,159,5684,50;c963,1;m2080;O
w1439,190,5763,0;w1439,111,5727,0;w1439,121,5606,0;w1439,159,5684,0;Ww1439,190,5763,50;Ww1439,170,5772,50;Ww1439,161,5790,50;Ww1439,111,5727,50;Ww1439,96,5708,50;Ww1439,74,5701,50;Ww1439,121,5606,50;Ww1439,118,5601,50;Ww1439,139,5619,50;Ww1439,159,5684,50;c963,1;m2080;G
#o;#WL1;c1002,1;m2067;m2079;qo1002
#l;Ww1439,385,5394,0;Ww1439,155,5374,0;Ww1439,322,4907,0;Ww1439,385,5394,70;Ww1439,155,5374,70;Ww1439,322,4907,70;c2138,1;m2056
?DRUID;#s;#LL2;c6123,1;qo6123
?DRUID;w1439,99,6329,90;w1439,106,6189,90;w1439,164,6036,90;w1439,-52,6137,90;w1439,-25,6006,;w1439,99,6329,0;w1439,106,6189,0;w1439,164,6036,0;w1439,-52,6137,0;c6123,2;qo6123
#WL3;w1439,89,5002,80
#LL3;w1439,89,5002,;t952<NightElf;t948;a944;n2103
#WL4;c986,1;m2104;qo986
#o;#WL4;w1439,413,4818,0;c1003,1;qo1003;m2105
#o;w1439,231,4815,;t1003;qc1003
#LL4;w1439,417,4576,100;S449,0;qo944
#o;#WL5;o5352,1,968;m2106;m2107
#o;w1439,391,4543,;c944,1
w1439,417,4576,;t944;a949
#LL5;w1439,417,4576,;t949;a950;a98042
#WL6;c98042,1;m2106;m2107;o5352,1,968
w1439,409,4521,;a945;n2108
#LL6;w1439,288,4530,;c945,1;qo945
#l;w1439,377,4609,40;w1439,453,4580,40;w1439,409,4521,40;c98042,1;m2106;m2107;o5352,1,968
#o;#s;qd949
?HUNTER;#o;#WL7;c986,1;qo986;m2104
#o;w1439,227,4575,50;w1439,206,4639,50;w1439,129,4742,50;w1439,87,4839,50;w1439,339,4821,50;w1439,453,4685,;c1003,1;qo1003;m2105
#LL8;w1439,231,4815,;t1003;qc1003
w1439,89,5002,;t950;a951;n2103
#o;a968;U5352;i5352,1
?HUNTER;#o;w1439,417,4576,;x17,0,
?HUNTER;#s;#LL9;w1439,602,4679,;t729;n2109
?HUNTER;w1439,602,4679,;a731;a1;n2109
?HUNTER;#QL9;c731,1;qo731
?HUNTER;w1439,895,4516,;a4733
#WL10;c1138,1;m2088;m2110
?HUNTER;w1439,896,4597,;a4732
#LL7;w1439,866,4678,;a4731
?!HUNTER;w1439,803,4809,;a4730
?HUNTER;w1439,803,4809,;a4730
?DRUID;#o;c6123,1;qo6123
#LL11;w1439,621,4990,0;w1439,621,4990,60;w1439,542,4992,;c4740,1;m2111;m2112;m2113;m2114
#LL10;w1439,586,5241,;a4728
?DRUID;#LL12;#WL13;#QL2;Z1450,
?DRUID;#QL2;w1450,-2594,7867,;R;n653;x{18,0,1
?DRUID;#LL13;w1450,-2492,7455,;f26;n1621;Z1439,
?NightElf !DRUID/Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#LL12;#WL14;s442
#o;#W+;w1439,531,6406,8;w1439,600,6425,12
#o;w1439,600,6425,;t963;n2048;qc963
#o;#WL14;X963
#LL15;w1439,538,6363,8;w1439,543,6342,;t4728;t4730;t4731;t4732<HUNTER;t4733<HUNTER;n575
#o;w1439,577,6371,;t1138;qc1138;n576
w1439,531,6403,;V;n2047;n2115
w1439,472,6439,;t4740;n577
w1439,492,6581,;n534;t98042
#LL14;w1439,397,6438,;t2138;a2139;n2051
?HUNTER;w1439,489,6506,;t731;a741;n579;qc731
?HUNTER;#o;w1439,489,6506,;a741;n579;qd731
?HUNTER;#o;w1439,492,6560,;V;n2065
?DRUID;w1439,472,6556,;t6123;qc6123
?DRUID;#o;#WL16;X6123
#s;#LL17;#WL18;w1439,-489,6875,0;w1439,-377,6808,;o12342,1,4763;c4763,1;i12355,{1
w1439,-504,6733,45;w1439,-430,6663,;c2139,1;m2116
#s;#LL19;#WL18;#QL17;w1439,-489,6875,0;w1439,-453,6870,;o12343,1,4763;c4763,1;i12355,{1
#s;#LL20;#WL18;#QL19;w1439,-489,6875,0;w1439,-521,6874,;o12341,1,4763;c4763,1;i12355,{1
#o;#WL18;#QL20;w1439,-489,6875,;U12347
#LL18;#QL20;w1439,-489,6875,;U12347;c4763,1;m2117
?!HUNTER;#LL1;w1439,-504,6866,;x18,0,
?HUNTER;#LL1;w1439,-504,6866,;x18,.75,
#o;#l;#LL21;w1439,-571,7196,0;w1439,-609,7003,0;w1439,-319,7008,0;w1439,-261,7176,0;w1439,-204,7146,60;w1439,-261,7176,60;w1439,-304,7194,60;w1439,-327,7132,60;w1439,-319,7094,60;w1439,-319,7008,60;w1439,-387,7002,60;w1439,-378,6936,60;w1439,-416,6922,60;w1439,-609,7003,60;w1439,-589,7083,60;w1439,-533,7111,60;w1439,-514,7184,60;w1439,-571,7196,60;c1002,1;m2067;m2079;qo1002
?DRUID;#LL16;#QL22;qc1002;w1439,-418,7261,;t1002;a1003
#o;qd1002;w1439,-418,7261,;a1003
?!HUNTER !DRUID;w1439,-659,7247,;t965;a966;n2089
?!HUNTER !DRUID;#l;w1439,-676,7176,0;w1439,-739,7151,0;w1439,-729,7172,0;w1439,-676,7176,50;w1439,-685,7153,50;w1439,-711,7168,50;w1439,-714,7156,50;w1439,-739,7151,50;w1439,-778,7127,50;w1439,-810,7184,50;w1439,-795,7188,50;w1439,-762,7172,50;w1439,-729,7172,50;w1439,-710,7202,50;c966,1;m2090
?!HUNTER !DRUID;w1439,-659,7247,;t966;a967;n2089
w1439,-800,7371,55;w1439,-855,7450,55;w1439,-881,7302,55;w1439,-950,7258,55;w1439,-1005,7384,;c951,1
w1439,-769,7745,;a2098;n2118
#o;#W+;w1439,-733,7596,0;c2098,3;m2119;m2110
w1439,-656,7801,;c2098,2;m2120;m2121
w1439,-699,7592,45;w1439,-580,7505,45;w1439,-421,7373,45;w1439,-768,7806,;c2098,3;m2119;m2110
#s;#LL23;w1439,-942,7756,55;w1439,-1080,7923,50;w1439,-1087,7781,50;w1439,-1070,7662,50;w1439,-1080,7923,;c2098,1;m2122
#LL24;w1439,-1080,7923,45;w1439,-1147,7998,;c986,1;m2104;m2123;m2067;qo986
?WARRIOR/PALADIN/ROGUE/SHAMAN;#QL23;w1439,-769,7745,;t2098;a2078;n2118;O
#QL23;G2<WARRIOR/PALADIN/ROGUE/SHAMAN;w1439,-769,7745,;t2098;a2078;n2118
#o;#W+;w1439,-713,7535,;n2124;qo2078<WARRIOR/PALADIN/ROGUE/SHAMAN
#LL25;w1439,-537,7543,;a4727
#o;w1439,-769,7745,;c2078,1;m2124;qo2078<WARRIOR/PALADIN/ROGUE/SHAMAN
?WARRIOR/PALADIN/ROGUE/SHAMAN;#o;w1439,-769,7745,;t2078;n2118;qc2078
#o;#WL26;X2078
?DRUID;#o;#WL27;c1138,1;m2110
#o;#s;#LL28
?!NightElf/!Dwarf HUNTER/!Human HUNTER/!DRUID;#WL26;w1448,578,6372,100;H{0
?!NightElf/!Dwarf HUNTER/!Human HUNTER/!DRUID;h;H}2;S442,0;b442
?DRUID;#LL25;w1439,-537,7543,;a4727
?DRUID;w1439,-259,7839,;o15883,1,272
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#W+;k
?!NightElf !HUNTER;#o;#W+;k;n166
?!NightElf;w1439,492,6581,;t4763;n2066
?!NightElf;w1439,397,6438,;t2139;n2051
?!NightElf;qc986;w1439,363,6435,;t986;a993;n578
?!NightElf;#o;qd986;w1439,363,6435,;a993;n578
?!NightElf;#o;#WL26;i5387,1;e
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#LL29;#WL30;w1439,769,6579,15;Z1438,;Z1457,
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#LL31;#WL30;#QL29;Z1438,;Z1457,;i6889,1;i4470,1;i4471,1
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#WL30;#QL31;Z1438,;Z1457,;i6889,1;i4471,1
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#LL30;w1439,766,6592,;z1438;Z1457,
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;w1438,842,8641,;P207;n198
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#W+;w1438,966,8781,;z1457
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;w1457,2511,10178,;R;n584
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;w1457,2329,9909,;r264;r227;n580
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;w1457,2269,9771,;o3027,1,;o11362,1,;n2125;M{0.7349;e
?HUNTER;#W+;#o;U3027;i3027,1;e;x{20,0,1
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;w1438,2608,9642,;t741;a942;n585;qo741
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;w1438,2608,9642,;a942;n585;qd741
?DRUID;#o;#WL32;Z1450,
?DRUID;#LL32;w1450,-2594,7867,;R;n653
?NightElf/Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#WL26;w1448,578,6372,100;H{0
?NightElf/Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#W+;h;H}0
#LL26;w1439,538,6363,8;w1439,543,6342,;t4727;n575
#QL28;w1439,577,6371,;t1138;n576;qc1138
?NightElf;w1439,492,6581,;t4763;n2066
?NightElf HUNTER;w1439,489,6565,;V;n2065
?NightElf;w1439,397,6438,;t2139;n2051
?NightElf;qc986;w1439,363,6435,;t986;a993;n578
?NightElf;#LL33;qd986;w1439,363,6435,;a993;n578
?NightElf;#o;i5387,1;e
?!HUNTER;w1439,489,6565,;o4470,1,;o4471,1,;i6889,1;n2065
?!HUNTER;#W+;w1439,446,6536,;V;o2678,50,90;o6889,50,90;n2059;i6889,1
?!HUNTER;#LL34;#WL35;w1439,926,6543,15<!SHAMAN;w1439,817,6423,15<SHAMAN;Z1432,;Z1426,;Z1455,;Z1437,;Z1453,;Z1433,
?!HUNTER;#o;#LL36;#WL35;#QL34;Z1432,;Z1426,;Z1455,;Z1437,;Z1453,;Z1433,;i6889,1;i4470,1;i4471,1
?!HUNTER;#o;#WL35;#QL36;Z1432,;Z1426,;Z1455,;Z1437,;Z1453,;Z1433,;i6889,1;i4471,1
?!HUNTER;#LL35;w1439,827,6410,<SHAMAN;w1439,929,6544,<!HUNTER !SHAMAN;z1453<!SHAMAN;z1437<SHAMAN;Z1432,;Z1426,;Z1455,;Z1437,;Z1453,;Z1433,
?SHAMAN;M{0.08;w1437,-820,-3691,25;w1437,-807,-3716,25;w1437,-828,-3724,25;w1437,-835,-3711,;V;n544
?SHAMAN;w1437,-782,-3793,;f6;n167
?SHAMAN;w1455,-1086,-4642,;n596;R
?SHAMAN;#o;w1455,-1115,-4599,;t968;n211;qo968
?SHAMAN;#W+;w1455,-1250,-4793,;V;n562
?SHAMAN;w1455,-1330,-4844,5;z1453]] },
    { "F", "19-20 Redridge", 19, 20, "20-21 Darkshore/Ashenvale", "!HUNTER", [[
?SHAMAN;w1453,639,-8342,;V;n604;Z1453,1
?SHAMAN;w1453,635,-8391,;a2040;n182
?SHAMAN;w1453,600,-8427,;t1338;n1676;qo1338
?SHAMAN;a167;a168;w1453,501,-8469,;n183
?!SHAMAN;w1453,1193,-8329,;n2046;a97220
?MAGE;#W+;w1453,874,-9015,10
?MAGE;w1453,885,-9006,;R;n686
?WARLOCK;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK/PRIEST;w1453,808,-8881,14;w1453,805,-8862,;o5210,1,;n1091
?PALADIN/PRIEST;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?Human PALADIN;w1453,846,-8546,;t1780;a1781;n691
?Human PALADIN;w1453,862,-8517,;t1781;a1786;n852
?PRIEST;w1453,863,-8520,;R;n693
#o;w1453,720,-8550,;t399;n192;qc399
?!SHAMAN;w1453,600,-8427,;t1338;n1676;qo1338
?!SHAMAN;w1453,635,-8391,;a2040;n182
?!SHAMAN;w1453,639,-8342,;V;n604;Z1453,1
?!SHAMAN;a167;a168;w1453,501,-8469,;n183
?ROGUE;w1453,378,-8752,;R;r1804;n697
?ROGUE;#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
?ROGUE;a2281;w1453,363,-8820,;n2126
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?MAGE/ROGUE/WARLOCK/DRUID/WARRIOR/PALADIN;w1453,613,-8796,;r201<MAGE/ROGUE/WARLOCK;r1180<MAGE/DRUID;r202<WARRIOR/PALADIN;n610
?ROGUE;#o;w1453,610,-8788,;o2209,1,;n1932;M{0.7115;e
?ROGUE;#o;#W+;U2209;i2209,1;e;x{19,0,1
w1453,660,-8815,;o6452,1,2359<!Dwarf ROGUE;o1080,5,92;o1081,5,92;n612
w1453,567,-8846,;n2093;t97220;a97222
w1453,568,-8862,;U277198;c97222,1
w1453,567,-8846,;n2093;t97222
?!Skyborne;#WL1;w1453,484,-8832,;F176<!NightElf !Dwarf/!HUNTER;p2<NightElf/Dwarf HUNTER;n184;Z1433,
?NightElf/Skyborne/Dwarf HUNTER;#WL2;w1429,390,-9120,;z1429;Z1433,
?NightElf/Skyborne/Dwarf HUNTER;#WL2;w1433,-1949,-9583,;z1433
w1433,-1906,-9607,;a244;n1862
w1433,-2238,-9444,;t244;a246;a98407;n1863
?NightElf/Skyborne/Dwarf HUNTER;#LL2;w1433,-2235,-9435,;P657;n180
#LL3;w1433,-2298,-9284,;a20;a98387;n659
w1433,-2268,-9279,;a125;n660
n709;w1433,-2243,-9259,;a118
G;w1433,-2209,-9244,;a95999
n681;w1433,-2222,-9219,;a120
n665;w1433,-2172,-9261,;a127
w1433,-2153,-9218,;n2127;a129
w1433,-2165,-9213,8;w1433,-2146,-9231,;n178;t65;qo65
?skip;#o;w1433,-2063,-9210,;a92;t92;i2296,5;i1080,5;i1081,5;n2128
w1433,-2063,-9210,;a92;n2128
?WARLOCK;n661;w1433,-2045,-9246,;a34
?WARLOCK;w1433,-1911,-9289,;c34,1;m662
?WARLOCK;w1433,-2045,-9246,;n661;t34
?ROGUE;w1433,-2180,-9328,;t2281;a2282;n2129
n2130;w1433,-2207,-9352,;a3741
w1433,-2174,-9387,0;w1433,-2147,-9308,0;w1433,-2091,-9374,0;w1433,-1987,-9324,0;w1433,-2246,-9360,0;w1433,-2310,-9376,0;w1433,-2398,-9364,0;w1433,-1987,-9324,70;w1433,-2398,-9364,70;c3741,1
?DRUID;n2131;w1433,-2206,-9352,;t3741
w1433,-2472,-9367,;c125,1
#s;#WL1;o2296,5,92;o1080,5,92;o1081,5,92;m2132;m2133;m2134
n1862;w1433,-1906,-9607,;a244
n1862;w1433,-1906,-9607,;t129;a130
n1863;w1433,-2237,-9444,;t244;a246
#W+;c246,1;m2135;c246,2;m2136;c98407,1;m2137
w1433,-2031,-9556,45;w1433,-1955,-9638,45;w1433,-1814,-9680,45;w1433,-1861,-9755,45;w1433,-1980,-9641,;o1081,5,92;m2133
#l;w1433,-1914,-9491,50;w1433,-2211,-9774,45;w1433,-2277,-9759,45;w1433,-2508,-9621,45;w1433,-2247,-9765,45;c246,1;m2135;c246,2;m2136;c98407,1;m2137
w1433,-2635,-9589,;c127,1;o1468,8,150;m2138;m2139
w1433,-2903,-9691,;o1080,5,92;m2134
#s;#LL4;G4;qo95999;Ww1433,-3261,-9825,;c95999,1;m671
#W+;c98387,1;c98387,2
#l;#LL1;w1433,-3177,-9719,60;w1433,-3225,-9782,60;w1433,-3260,-9567,60;w1433,-3093,-9695,60;w1433,-3177,-9719,60;c20,1;m669;m670
#l;w1433,-3177,-9719,60;w1433,-3225,-9782,60;w1433,-3260,-9567,60;w1433,-3093,-9695,60;w1433,-3177,-9719,60;c98387,1;c98387,2
w1433,-2903,-9691,;o1080,5,92;m2134
w1433,-2635,-9589,;x20,-7687,<!ROGUE;x20,-10012,<ROGUE
?ROGUE;#W+;s97
?ROGUE;w1433,-2696,-9228,
?ROGUE;w1433,-2701,-9222,;c2282,1
#W+;w1433,-2298,-9284,150
n659;w1433,-2298,-9284,;t20;t98387
n660;w1433,-2268,-9279,;t125;a89
#o;qc95999;n681;w1433,-2207,-9231,15;w1433,-2222,-9219,;t95999
n665;w1433,-2173,-9261,;t127;a150;t150;x{20,0,1
n665;w1433,-2173,-9261,;t127
?DRUID;w1433,-2153,-9224,;B0;n663
#o;n2128;w1433,-2063,-9210,;t92;i2296,5;i1080,5;i1081,5
n661;w1433,-2045,-9246,;t130;a131
n2127;w1433,-2153,-9216,;t131
?ROGUE;n2129;w1433,-2180,-9328,;t2282
n2131;w1433,-2206,-9352,;t3741
n1863;w1433,-2238,-9444,;t246;t98407
w1433,-2635,-9589,;x20,0,
?DRUID;#W+;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?NightElf !DRUID;#o;#h;#W+;w1438,966,8781,;z1457
?DRUID;#LL6;w1457,2565,10180,;n2140;a98393
?DRUID;#W+;Z1450,
?DRUID;w1450,-2679,8020,;n2141;t98393;a98341<Skyborne;a98394<!Skyborne
?DRUID !Skyborne;w1450,-2640,7339,;t98394;a98396;n2142
?DRUID Skyborne;w1450,-2353,7376,10;w1450,-2394,7361,;n2143;t98341;a98404
?DRUID;#W+;w1450,-3047,7534,;s2363
?DRUID;w1450,-3117,7455,;c98404,2<Skyborne;c98396,2<!Skyborne
?DRUID;w1450,-3099,7486,;c98404,3<Skyborne;c98396,3<!Skyborne
?DRUID;w1450,-3054,7477,;c98404,1<Skyborne;c98396,1<!Skyborne
?DRUID !Skyborne;w1450,-2640,7339,;t98396;a98731;n2142
?DRUID Skyborne;w1450,-2395,7361,;n2143;t98404;a98738
?DRUID;w1450,-2678,8022,;n2141;t98738<Skyborne;a98397
?DRUID;#WL7;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?DRUID;#W+;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?DRUID;#LL7;w1457,2564,10180,;n2140;t98397
?DRUID;#W+;h
#WL5;w1433,-2235,-9435,;n180;f2
?ROGUE;#o;w1453,610,-8788,;o923,1,;n1932;M{0.8743;e
?ROGUE;#o;#W+;U923;i923,1;e;x{21,0,1
#o;qc2040;w1453,635,-8391,;t2040;n182
#o;qc168;t168;w1453,501,-8469,;n183
#o;qc167;t167;w1453,501,-8469,;n183
?WARRIOR/PALADIN;#o;w1453,607,-8790,;o922,1,;n1881;M{1.2038;e
?WARRIOR/PALADIN;#o;#W+;U922;i922,1;e;x{21,0,1
?WARLOCK;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589
?WARLOCK;w1453,1042,-8983,;a1716;n591
?MAGE;#W+;w1453,874,-9015,10
?MAGE;w1453,885,-9006,;R;n686
?MAGE;w1453,848,-8992,;r3561;x{20,0,1;n2144
w1453,1093,-8779,;a3765;n195
?PALADIN/PRIEST;#W+;w1453,810,-8579,20
?PALADIN;w1453,846,-8546,;U6776;o6776,1,1649;a1649;n691
?PALADIN;w1453,846,-8546,;t1649;a1650;n691
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692
?PRIEST;w1453,863,-8520,;R;n693
?ROGUE;w1453,378,-8752,;R;n697
?ROGUE;#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
?ROGUE;a2360;w1453,362,-8815,;n181
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
?NightElf ROGUE/Skyborne ROGUE;w1436,1037,-10628,5;z1436;qo2360
?NightElf ROGUE/Skyborne ROGUE;w1436,1037,-10628,;P179;n177;qo2360
?Human ROGUE/Dwarf ROGUE;w1453,484,-8832,;F179;n184
?!Dwarf ROGUE;w1431,404,-11014,60;w1431,432,-10879,50;w1431,552,-10688,;o1475,1,2359;o2251,6,93;m637;m641;i6452,{1
?ROGUE;w1436,619,-11035,;t2360;a2359;n645
?ROGUE;#l;#LL8;w1436,515,-11115,0;w1436,531,-11167,0;w1436,581,-11105,0;w1436,515,-11115,30;w1436,531,-11167,30;w1436,581,-11105,30;c2359,2;m646
?ROGUE;#o;#WL9;U15396;i15396,1
?ROGUE;#LL9;w1436,552,-11127,;c2359,1;m647;m648
?!Dwarf ROGUE;#s;#LL10;o6452,1,;i6452,{1;r7934
?!Dwarf ROGUE;#o;#LL11;#QL10;U6452;i6452,1
?Dwarf ROGUE;#o;#s;#LL12
?ROGUE;#o;#WL13;w1436,1037,-10628,;f2;n177
?!Dwarf ROGUE;#o;#WL14;#QL11;w1453,804,-8583,20;w1453,823,-8560,20;w1453,821,-8530,20;w1453,802,-8513,15
?!Dwarf ROGUE;#QL11;w1453,802,-8513,;i6452,{1
?!Dwarf ROGUE;#LL14;w1453,802,-8513,;r7934;i6452,{1
?!Dwarf ROGUE;#s;#LL15;o6452,1,;i6452,{1;r7934
?!Dwarf ROGUE;#s;#LL12;#QL15;U6452;i6452,1
?ROGUE ROGUE;#o;#W+;#QL12;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,10
?ROGUE ROGUE;#LL13;#QL12;w1453,362,-8815,;t2359;n181
n171;w1453,521,-8954,;t120;a121
#W+;w1429,85,-9458,60
w1429,88,-9457,;n1816;t118;a119
#W+;w1429,-728,-9555,50
w1429,-728,-9553,;n2145;a94;x{20,0,1
#LL5;#WL16;w1453,490,-8837,-1;w1433,-1757,-9609,-1;z1433;F176
n709;w1433,-2243,-9259,;t119;a124
n709;w1433,-2243,-9259,;a122
#LL16;n681;w1433,-2207,-9231,15;w1433,-2222,-9219,;t121
n2131;w1433,-2206,-9352,;t3741
n665;w1433,-2173,-9261,;t127;a150;t150
#o;n2128;w1433,-2063,-9210,;t92;i2296,5;i1080,5;i1081,5
n661;w1433,-2045,-9246,;t130;a131
#W+;c122,1;m2146
qo92;w1433,-1912,-9340,60;w1433,-2271,-9591,60;w1433,-2244,-9620,60;w1433,-1912,-9340,;o2296,5,92;m2132
#W+;c122,1;m2146
w1433,-2032,-9099,60;w1433,-2313,-9150,60;w1433,-2431,-9031,60;w1433,-2313,-9150,60;w1433,-2032,-9099,60;w1433,-2313,-9150,60;w1433,-2431,-9031,60;w1433,-2059,-9092,0;c124,1;m2147;c124,2;m2148;c89,1;m2148;m2147;c89,2;m2148;m2147
w1433,-2514,-9034,50;w1433,-2581,-9091,50;w1433,-2321,-9528,50;w1433,-2365,-9645,;m2146;c122,1
n2127;w1433,-2153,-9216,;t131
#W+;w1433,-1908,-9300,0;w1433,-1988,-9176,0;w1433,-1938,-9372,0;w1433,-2147,-9226,;m2132
n709;w1433,-2244,-9260,;t124;t122
n660;w1433,-2268,-9280,;t89]] },
    { "F", "19-21 Darkshore/Ashenvale", 19, 21, "21-23 Ashenvale/Stonetalon", "HUNTER", [[
#o;w1439,89,5002,;t951;n2103;qd731
#o;w1439,33,4996,;a5321;n2149;qd731
#o;qo5321;w1439,35,5002,;c5321,1;qd731
#s;#LL1;w1439,602,4679,;t729;qo729;n2109
w1439,602,4679,;a731;a1;n2109;qa731
#QL1;c731,1;qo731
#o;#WL2;o5352,1,968;m2106;m2107
w1439,409,4521,;a945;n2108
#LL2;w1439,288,4530,;c945,1;qo945
#o;w1439,895,4516,;a4733
#o;w1439,896,4597,;a4732
#o;w1439,866,4678,;a4731
#o;w1439,803,4809,;a4730
#o;w1439,227,4575,50;w1439,206,4639,50;w1439,129,4742,50;w1439,87,4839,50;w1439,339,4821,50;w1439,453,4685,;c1003,1;qo1003;m2105
w1439,231,4815,;t1003;qo1003
w1439,-6,4609,;t993;a994;n2150;qo993
#o;w1439,-6,4609,;a994;n2150;qd993
w1439,86,4644,0;w1439,153,4714,0;w1439,86,4644,15;w1439,153,4714,15;w1439,190,4766,;c994,1;qd993
w1439,89,5002,;t951;n2103;qo951
w1439,33,4996,;a5321;n2149;i13536,{1
qo5321;w1439,35,5002,;c5321,1;i13536,{1
#LL3;w1439,206,4402,;U13536;c5321,2;qo5321
#LL4;#WL5;z1440;w1440,-13,4150,
#s;#W+;o1015,10,;m486
n2151;w1440,128,3305,;t5321;qc5321
#LL5;n532;w1440,190,3186,;t967;a970
n2152;w1440,176,3190,;a1010;x{20,0,1
w1440,-102,3493,;c970,1;m2153;m2154;m2155;m2156
w1440,-204,3850,50;w1440,-3,3738,40;w1440,-139,3807,;c1010,1;qo1010
w1440,-102,3493,;x20,-1650,;m2153;m2154;m2155;m2156
n532;w1440,190,3186,;t970
w1440,-139,3807,;x20,0,
n2152;w1440,176,3190,;a1010
w1440,-204,3850,50;w1440,-3,3738,40;w1440,-139,3807,;c1010,1;qo1010
n2152;w1440,176,3190,;t1010;a1020
w1440,190,3186,;t970;a973;n532
#s;#WL6;o1015,10,;m486
n564;w1440,394,2678,;t945;qc945
?HUNTER;w1440,523,2716,30
#WL6;o2251,6,93
?HUNTER;#s;w1440,663,2365,;R;n2157
?HUNTER;w1440,661,2373,;R;r5118;n2158
#LL6;w1440,-284,2828,;p28;n208
n482;w1440,-299,2796,;a1008
n2159;w1440,-312,2759,;a1070
n2160;w1440,-362,2786,;a1056
n487;w1440,-411,2767,;a991;a1054
#LL7
?NightElf HUNTER;w1440,-433,2781,;B488;n489
#LL8
w1440,-411,2759,;V;n2161
w1440,-454,2682,;n490;t1020;a1033
?HUNTER;w1440,-307,2720,;V;n484
#WL9;o2251,6,93
w1440,-974,2890,;c1033,1
#LL9;w1440,-454,2682,;n490;t1033;a1034
w1440,-220,2067,;c1034,1
#W+;w1440,-126,2204,15;w1440,-100,2305,15
#W+;w1440,114,2337,8
w1440,243,2341,;c973,1;qo973;m531
qc973;w1440,190,3186,;n532;t973
#LL10
#s;#WL11;o2251,6,93
#s;#WL11;o1015,10,;m486
#LL11;n565;w1440,847,3470,;a1007
#WL12;m566;m567;c1008,1
w1440,881,3880,;c1007,1
n565;w1440,847,3470,;t1007;a1009
w1440,1324,4159,;m568;m569;c1009,1
#LL12;w1440,1324,4159,;m568;m569;c1009,1
w1440,1296,4089,0;w1440,866,4014,0;w1440,843,3863,0;w1440,943,3711,0;w1440,1072,3519,0;w1440,1296,4089,70;w1440,866,4014,70;w1440,843,3863,70;w1440,943,3711,70;w1440,1072,3519,70;w1440,943,3711,70;w1440,843,3863,70;w1440,866,4014,70;m566;m567;m570;m571;m572;m573;c1008,1
n565;w1440,847,3470,;t1009
#s;#WL13;o2251,6,93
#s;#WL13;o1015,10,;m486
#LL13;n574;w1440,529,3046,;t991;a1023
#s;#WL14;o1468,8,
#LL14;w1440,523,2989,50;w1440,580,3055,50;w1440,488,3074,50;w1440,529,3046,;m491;m492;m493;m494;c1023,1
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;h
?NightElf HUNTER;#W+;k
?NightElf HUNTER;n482;w1440,-299,2796,;t1008;a1134
?NightElf HUNTER;w1440,-284,2829,;F210;n208
#o;w1439,489,6507,;t731;a741;n579
#WL15;V
w1439,363,6435,;t995;n578;qo995
w1439,363,6435,;t994;n578;qo994
w1439,543,6342,;t4730;t4731;t4732;t4733;n575
w1439,562,6343,;F207;n201
#o;#W+;w1438,969,8795,;z1457
?HUNTER;w1457,2511,10178,;n584;R;x{22,0,1
w1457,2515,9940,;n795
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;w1457,2329,9909,;r264;r227;n580;Z1457,1
n585;w1438,2608,9642,;t741;a942;qo741
#o;n585;w1438,2608,9642,;a942;qd741
?NightElf HUNTER;#LL15;h
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;w1457,2627,9946,;z1438;Z1440,;Z1439,
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#LL15;w1438,842,8641,;F200;n198;Z1440,]] },
    { "F", "20-21 Darkshore/Ashenvale", 20, 21, "21-23 Stonetalon/Ashenvale", "!HUNTER", [[
?DRUID;#W+;Z1450,
?DRUID;w1450,-2594,7867,;R;n653
#o;#WL1;h;H}2
?DRUID;w1450,-2492,7455,;f26;n1621;Z1439,
#o;#s;X2040;X167;X168
w1439,504,6402,;a4740
w1439,497,6428,;a948;n2050
w1439,489,6507,;a729;n579
w1439,431,6454,;t3765;n199;qo3765
w1439,363,6435,;a993;n578;qd986
#o;#WL2;i5387,1;e
#o;#WL3;w1439,307,4784,0;c1003,1;qo1003;m2105;S449,0
#o;#WL2;w1439,89,5002,80
#LL2;w1439,89,5002,;t952<NightElf;t948;a944;n2103
#LL4;w1439,417,4576,100;S449,0;qo944
#o;#WL5;o5352,1,968;m2106;m2107
#o;w1439,391,4543,;c944,1
w1439,417,4576,;t944;a949
#LL5;w1439,417,4576,;t949;a950;a98042
#WL3;c98042,1;m2106;m2107;o5352,1,968
w1439,409,4521,;a945;n2108
#LL3;w1439,288,4530,;c945,1;qo945
#l;w1439,377,4609,40;w1439,453,4580,40;w1439,409,4521,40;c98042,1;m2106;m2107;o5352,1,968
#o;a968;U5352;i5352,1
#o;#WL6;w1439,307,4784,0;c1003,1;qo1003;m2105
#s;#LL7;w1439,602,4679,;t729;n2109;qo729
#LL6;w1439,602,4679,;a731;a1;n2109;qa731
#QL7;c731,1;qo731
#o;#WL8;c1138,1;m2110;m2088
w1439,895,4516,;a4733
w1439,896,4597,;a4732
#o;w1439,866,4678,;a4731
#o;w1439,803,4809,;a4730
#o;#LL8;w1439,621,4990,0;w1439,621,4990,60;w1439,542,4992,;c4740,1;m2111;m2112;m2113;m2114
#l;w1439,802,4764,0;w1439,562,5128,0;w1439,636,5195,0;w1439,802,4764,60;w1439,762,4826,60;w1439,703,4819,60;w1439,621,4881,60;w1439,562,5128,60;w1439,622,5138,60;w1439,647,5170,60;w1439,636,5195,60;c1138,1;m2110;m2088
#o;w1439,227,4575,50;w1439,206,4639,50;w1439,129,4742,50;w1439,87,4839,50;w1439,339,4821,50;w1439,453,4685,;c1003,1;qo1003;m2105
w1439,231,4815,;t1003;qo1003
w1439,89,5002,;t951;n2103;qc951
w1439,89,5002,;t950;n2103
w1439,33,4996,;a5321;n2149
w1439,35,5002,;c5321,1;qo5321
#WL9;w1440,128,3305,;U13536;qo5321
#W+;w1439,-6,4609,30;qo993
qo993;w1439,-6,4609,;t993;a995;n2150
qd993;w1439,-6,4609,;a995;n2150
#LL9;w1439,31,4635,;c995,1;qo995
#LL10;w1439,206,4402,;U13536;c5321,2;qo5321
#WL11;z1440;w1440,-13,4150,
n2151;w1440,128,3305,;t5321;qc5321
#LL11;w1440,190,3186,;t967;a970;n532
#o;n2152;w1440,176,3190,;a1010;x{20,0,1
w1440,-102,3493,;c970,1;m2153;m2154
w1440,-102,3493,;x20,-1650,;m2153;m2154;m2155;m2156
#o;w1440,-204,3850,50;w1440,-3,3738,40;w1440,-139,3807,;c1010,1;qo1010
#o;w1440,-204,3850,50;w1440,-3,3738,40;w1440,-139,3807,;c1010,1;qo1010
#o;w1440,176,3190,;t1010;a1020;n2152;qc1010
#o;w1440,176,3190,;a1020;n2152;qd1010
n532;w1440,190,3186,;t970;a973
w1440,-139,3807,;x20,0,
w1440,176,3190,;a1010;n2152
#o;w1440,-204,3850,50;w1440,-3,3738,40;w1440,-139,3807,;c1010,1
w1440,-204,3850,50;w1440,-3,3738,40;w1440,-139,3807,;c1010,1
w1440,176,3190,;t1010;a1020;n2152
#o;#WL12;s415
#LL1;w1440,-284,2828,;p28;n208
#LL12;w1440,-299,2796,;a1008;n482
w1440,-312,2759,;a1070;n2159
w1440,-362,2786,;a1056;n2160
w1440,-411,2767,;a991;a1054;n487
?!WARLOCK;w1440,-433,2781,;B488;n489
w1440,-454,2682,;n490;t1020;a1033]] },
    { "D", "01-09 Zephras Isle", 1, 9, "09-13 Zephras Isle", "", [[
=1,1,297]] },
    { "D", "09-13 Zephras Isle", 9, 13, "13-15 Westfall", "", [[
=2,1,275]] },
    { "D", "01-06 Shadowglen", 1, 6, "06-11 Teldrassil", "", [[
=78,1,66]] },
    { "D", "06-11 Teldrassil", 6, 11, "11-16 Darkshore/Loch Modan", "", [[
=79,1,280]] },
    { "D", "01-06 Northshire", 1, 6, "06-11 Elwynn Forest", "", [[
=80,1,86]] },
    { "D", "06-11 Elwynn Forest", 6, 11, "11-13 Loch Modan", "", [[
=81,1,383]] },
    { "D", "11-13 Loch Modan", 11, 13, "13-15 Westfall", "", [[
=82,1,83]] },
    { "D", "01-05 Coldridge Valley", 1, 5, "05-11 Dun Morogh", "", [[
=83,1,73]] },
    { "D", "05-11 Dun Morogh", 5, 11, "11-12 Elwynn (Dwarf/Gnome);11-12 Voidwalker Quest;12-14 Loch Modan (Dwarf/Gnome);11-13 Loch Modan (Hunter)", "", [[
=84,1,269]] },
    { "D", "11-12 Elwynn (Dwarf/Gnome)", 11, 12, "12-14 Loch Modan (Dwarf/Gnome)", "!HUNTER", [[
=85,1,92]] },
    { "D", "12-14 Loch Modan (Dwarf/Gnome)", 12, 14, "13-15 Westfall", "!HUNTER", [[
=86,1,111]] },
    { "D", "11-13 Loch Modan (Hunter)", 11, 13, "13-15 Westfall", "HUNTER", [[
=87,1,61]] },
    { "D", "11-16 Darkshore/Loch Modan", 11, 16, "17-18 Hall of Thanes", "NightElf", [[
=89,1,190
w1455,-857,-4841,;B409;n410
=89,191,6
#LL40;w1426,-1394,-5798,;a96392;n154
qo96392;w1426,-1394,-5798,;n154
qo96392
?skip;w1426,-1394,-5798,;c96392,1;n154
w1426,-1394,-5798,;t96392;n154
w1426,-2010,-5860,40;w1426,-2034,-5923,;U274268;o274268,1,96391;a96391;m155
w1426,-1394,-5798,;t96391;a96393;n154
#o;qc96390;w1426,-1394,-5798,;t96390;n154
#LL41;w1432,-2449,-5562,20;w1432,-2534,-5642,20;w1432,-2566,-5671,20;w1432,-2576,-5683,20;w1432,-2584,-5708,20;w1432,-2587,-5735,;s924;Z1432,
=89,198,4
#o;#LL42;#W+;s144
#o;#W+;a416;a1339;n2095
#LL43
#o;#WL44;X1338
#LL44;w1432,-3007,-5260,15;w1432,-3021,-5282,15;w1432,-3023,-5327,15;w1432,-3008,-5337,15;w1432,-2964,-5350,15;w1432,-2895,-5402,20;w1432,-3008,-5337,;a416;a1339;n1915
w1432,-2930,-5425,;p8;n310
#o;#WL45;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914
=89,209,2
#LL45;w1432,-2603,-5833,;t224;n1920;qc224
#o;#WL46;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
#o;#LL46;#WL47;w1432,-2642,-4819,;s925
#o;#WL47;#QL46;w1432,-2642,-4819,15;w1432,-2663,-4818,12
#LL47;w1432,-2677,-4826,;t1339;a307;n1911
#o;#l;#WL48;w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;Ww1432,-3034,-4797,50;Ww1432,-2972,-4797,50;Ww1432,-2685,-5043,50;Ww1432,-2713,-5287,50;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
#o;#LL49;#W+;w1432,-2973,-4835,20
w1432,-2985,-4902,;c307,1
?WARRIOR;#LL48;#o;w1432,-3176,-4669,;o4778,1,307;o4777,1,307;n1928;i4778,{1;i4777,{1;e
?WARRIOR;#o;#WL50;U4778;i4778,1;e;x{14,0,1
?WARRIOR;#o;#WL50;U4777;i4777,1;e;x{13,0,1
#LL48
w1432,-2685,-5043,0;w1432,-2713,-5287,0;w1432,-3034,-4797,0;w1432,-3034,-4797,50;w1432,-2972,-4797,50;w1432,-2685,-5043,50;w1432,-2713,-5287,50;w1432,-3034,-4797,50;w1432,-2972,-4797,;c416,1;m1921;m1922;m1923;m1924;m1925;m1926
#o;#WL50;o3172,3,418;m1912;o3173,3,418;m1913;o3174,3,418;m1914;S925,0
=89,225,2
#LL50;w1432,-2677,-4826,;t307;a1338;n1911
o3173,3,418;m1913;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,90;w1432,-2846,-4682,90;w1432,-2783,-4771,90;w1432,-2835,-4977,90;w1432,-2915,-5045,90;w1432,-3081,-5100,90;w1432,-2736,-4684,;o3172,3,418;m1912;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,90;w1432,-3017,-5220,90;w1432,-2816,-5148,90;w1432,-2758,-4953,90;w1432,-2783,-4903,90;w1432,-3042,-5130,;o3174,3,418;m1914;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,90;w1432,-2766,-4866,90;w1432,-2926,-5233,90;w1432,-2992,-5056,90;w1432,-3070,-5078,90;w1432,-2874,-4789,
#WL51;n1915;t416
#o;#WL51;w1432,-2967,-5366,10;w1432,-2971,-5375,12
w1432,-2954,-5394,;a418;t418;n1917
#LL51;w1432,-3019,-5369,8;w1432,-3021,-5359,;a436;n2029
=89,233,24
#LL52
?NightElf DRUID;#W+;Z1450,
?DRUID;w1450,-2400,7795,;F207;n654
?DRUID;#W+;w1438,966,8781,;z1457
?DRUID;w1457,2564,10179,;a26;R;n581
?DRUID;#W+;Z1450,
=89,331,4
?DRUID;#LL53;w1450,-2224,7874,;t29;a272;n2091
?NightElf;h;Z1455,
?NightElf PRIEST/NightElf DRUID;#LL54;#WL55;w1455,-918,-4968,-1;w1455,-905,-4963,-1;w1455,-902,-4948,-1;o20744,1,;o21072,20,;n856;n857;n858
?NightElf HUNTER;w1455,-1266,-5007,;R;n600
?NightElf PRIEST;w1455,-897,-4607,;R;n1399
?NightElf ROGUE;w1455,-1121,-4650,;R;n602
?NightElf WARRIOR;w1455,-1235,-5036,;R;n601
?NightElf;w1455,-1304,-4631,;t301;n288]] },
    { "D", "13-15 Westfall", 13, 15, "15-17 Darkshore", "!NightElf", [[
=88,1,2
w1453,660,-8815,;o729,3,38;o730,3,38;o731,3,38;o732,3,38;o723,8,22;n612
?Human;w1453,484,-8832,;t6261;a6285;n184
?!Skyborne;w1453,484,-8832,;F179<!NightElf !Dwarf/!HUNTER;p2<NightElf/Dwarf HUNTER;n184
#o;#WL1;w1429,876,-9814,;z1436
=88,8,2
#WL2;w1436,1055,-10129,65
w1436,1055,-10129,;n1876;a9;a109<!Human
#LL2;w1436,1043,-10112,;t36;n1877;a38;a22
?Human;#LL3;n1879;w1436,1022,-10501,;t6285
?!Human;#W+;w1436,1045,-10509,;n175;t109;qo109
w1436,1045,-10509,;n175;a12
?skip;w1436,1042,-10511,;n1878;a102
?Human;#QL3;w1436,1127,-10637,;n2015;a153
=88,18,3
#o;X102
#WL4;c151,1
#WL5;o729,3,38;m2033;m2034;o731,3,38;m2035;m2036;o723,8,22;m2035;m2036
#WL5;c12,1;m2037;c12,2;m2038;c153,1;m2037;m2038
#LL5;qo399;w1436,1603,-10630,75
?skip;w1436,1213,-10154,;n2039;a92909
#s;#WL6;m2040;c9,1;o732,3,38;o814,5,103
w1436,1748,-10672,;c399,1;qo399
=88,22,2
w1436,1267,-9927,75
#LL6;w1436,1290,-9850,;c64,1
?skip;#W+;c102,1;m2041;m2042
w1436,1035,-9835,;U254545;c92742,1
#LL4;w1436,1192,-9642,60;w1436,1043,-9619,60;w1436,1192,-9642,60;w1436,1043,-9619,60;w1436,1192,-9642,;w1436,1043,-9619,0;o730,3,38;c92744,1;m2043;m2044
?skip;#LL7;w1436,1043,-9715,60;w1436,1518,-9743,60;w1436,1413,-9721,60;w1436,1184,-9746,60;w1436,1027,-9716,60;w1436,1027,-9716,60;w1436,1518,-9743,60;w1436,1184,-9746,60;w1436,1413,-9721,;w1436,1518,-9743,0;w1436,1184,-9746,0;w1436,1028,-9710,0;c102,1;m2041;m2042
w1436,1005,-9717,60;w1436,1014,-9862,60;w1436,1192,-10175,60;w1436,1020,-10204,60;w1436,1014,-9862,;c151,1
=88,37,2
#WL1;w1436,1055,-10129,;V;n1876
=88,40,2
#o;w1436,1213,-10154,;n2039;a92909;t92909;i255007,14;i255010,5
=88,42,2
qa38;w1436,1132,-10147,60;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,80;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,60;w1436,1460,-10225,60;w1436,1239,-9908,;c9,1;m2040;o732,3,38;o814,5,103
#LL9;qd38;w1436,1132,-10147,60;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,80;w1436,1239,-9908,80;w1436,1460,-10225,80;w1436,1132,-10147,60;w1436,1460,-10225,60;w1436,1239,-9908,;c9,1;m2040;o814,5,103
=88,47,4
#LL1;n1877;w1436,1043,-10112,;t38;t22
#o;w1436,1213,-10154,;n2039;a92909;t92909;i255007,14;i255010,5
#W+;c12,1;m2037;c12,2;m2038;c153,1;m2037;m2038
w1436,1404,-10291,;U254545;c92742,2
qo153;w1436,1324,-10490,;c12,1;m2037;c12,2;m2038;c153,1;m2037;m2038
#o;w1436,1324,-10490,;c12,1;m2037;c12,2;m2038
=88,54,2
#o;qc102;n1878;w1436,1042,-10511,;t102
qc153;n2015;w1436,1127,-10637,;t153
w1436,1180,-10636,;n2032;t92742;t92744;qc92744
w1436,1180,-10636,;n2032;t92742
h;b16509;H}2;Z1453,;Z1439,
#WL10;w1436,1037,-10628,;f2;n177;Z1453,;Z1439,
?Human ROGUE;#o;w1453,610,-8788,;V;M{0.3815;e;n1932
=88,77,2
w1453,766,-8804,;o6529,1,95065;o6530,3,95065;n1933
=88,79,2
?NightElf DRUID;w1453,1348,-8591,;R;n2045
=88,82,4
?PRIEST/PALADIN;#o;#WL11;w1453,810,-8579,20
?Human PALADIN;qo1780;w1453,846,-8546,;t1780;n691
?PALADIN;#LL11;w1453,859,-8559,10;w1453,861,-8573,;R;r19742;n692
#o;#s;X153
#o;#s;X92744
#o;#LL12
w1453,674,-8868,;B608;n609;b16509
w1453,660,-8815,;o5469,5,2178;o12238,6,1141;o769,50,2178;o2672,50,2178;n612
#o;w1453,660,-8815,;o12238,6,1141;n612
w1453,1193,-8329,;n2046;a97220
w1453,1269,-8541,;n151;a95065;t95065
#o;#LL13;#WL14;#QL15;Z1439,;i769,1;i2672,1;i4470,1;i4471,1
#o;#LL16;#WL14;#QL13;Z1439,;i769,{1;i2672,1;i4470,1;i4471,1
#o;#LL17;#WL14;#QL16;Z1439,;i769,1;i2672,{1;i4470,1;i4471,1
#o;#LL18;#WL14;#QL17;Z1439,;i769,1;i2672,1;i4471,1
#o;#LL19;#WL14;#QL18;Z1439,;i769,{1;i2672,1;i4471,1
#o;#LL20;#WL14;#QL19;Z1439,;i769,1;i2672,{1;i4471,1
#o;w1453,1330,-8645,;z1439
#LL14;w1453,1330,-8645,;z1439]] },
    { "D", "15-17 Darkshore", 15, 17, "17-18 Hall of Thanes", "!NightElf", [[
w1439,600,6425,;a963;n2048
#o;#W+;w1439,526,6415,8
w1439,520,6406,;a983;n2049
w1439,497,6428,;a947;n2050
w1439,472,6439,;a4811;n577
=89,11,3
#o;w1439,577,6371,;a1141;t1141;i12238,6;n576
#LL1;w1439,538,6363,8;w1439,543,6342,;a3524;n575
w1439,562,6343,;p26;n201
?Dwarf HUNTER/Human HUNTER/Skyborne HUNTER;#o;#l;#WL2;w1439,273,5255,0;w1439,271,4903,0;w1439,439,5132,0;w1439,273,5255,40;w1439,271,4903,40;w1439,439,5132,40;r16828;n2052;r17255
#s;#l;#LL3;w1439,580,6379,0;w1439,565,6147,0;w1439,631,5999,0;Ww1439,578,6084,60;Ww1439,511,6047,60;Ww1439,510,5990,60;Ww1439,535,5922,60;Ww1439,606,5894,60;Ww1439,643,5928,60;Ww1439,631,5999,60;Ww1439,578,6084,60;Ww1439,565,6147,60;Ww1439,549,6213,60;Ww1439,585,6220,60;Ww1439,590,6275,60;Ww1439,599,6348,60;Ww1439,580,6379,60;c983,1;m2054;m2055;qo983
w1439,559,6110,;c3524,1
?DRUID;#o;#LL4;#WL5;o2449,5,6123
?DRUID;#o;#WL5;#QL4;o2449,5,6123
#W+;c2118,1;m2056;U7586
w1439,394,5993,;c984,1
#s;#l;#LL2;w1439,438,6029,0;w1439,379,5749,0;w1439,438,6029,50;w1439,418,5946,50;w1439,450,5852,50;w1439,446,5783,50;w1439,407,5806,50;w1439,379,5749,50;c2118,1;m2056;U7586
#o;#LL6;#QL2
#QL3;w1439,542,6314,;t983;a1001
w1439,538,6363,8;w1439,543,6342,;t3524;a4681;n575
=89,32,2
#o;#WL7;w1439,817,6423,15
#o;#WL8;w1439,742,6571,0;w1439,915,6334,0;w1439,778,6232,0;c1001,1;m2057;qo1001
#LL7;w1439,856,6311,;c4681,1
#LL8;w1439,538,6363,8;w1439,543,6342,;t4681;n575
=89,55,4
w1439,446,6536,;a982;n2059
#o;w1439,472,6556,;a2178;t2178;n2063;i5469,5
=89,66,4
#WL9;w1439,620,6769,0;w1439,603,6924,0;w1439,538,7023,0;w1439,405,7100,0;w1439,311,7077,0;w1439,620,6769,55;w1439,603,6924,55;c1001,1;m2057;qo1001;qo982
w1439,439,7078,;c982,1;qo982
#LL9;w1439,349,7133,;c982,2;qo982
#l;w1439,311,7077,0;w1439,405,7100,0;w1439,538,7023,0;w1439,311,7077,55;w1439,405,7100,55;w1439,538,7023,55;w1439,603,6924,55;w1439,620,6769,55;w1439,603,6924,55;w1439,620,6769,55;c1001,1;m2057;qo1001
w1439,197,6965,;a4723
w1439,193,7084,;t1001;qc1001
#o;#WL10;w1439,18,6748,20;w1439,49,6749,15
w1439,49,6749,;t954;a955;n2068;qo954
#o;#LL10;w1439,49,6749,;t954;n2068;qo954
=89,83,3
#o;X955
=89,87,3
w1439,-157,6208,;c4811,1
#s;#LL11;w1439,190,5763,0;w1439,111,5727,0;w1439,121,5606,0;w1439,159,5684,0;Ww1439,190,5763,50;Ww1439,170,5772,50;Ww1439,161,5790,50;Ww1439,111,5727,50;Ww1439,96,5708,50;Ww1439,74,5701,50;Ww1439,121,5606,50;Ww1439,118,5601,50;Ww1439,139,5619,50;Ww1439,159,5684,50;c963,1;m2080
#s;#LL12;w1439,147,5827,0;w1439,192,5606,0;w1439,55,5691,0;Ww1439,147,5827,55;Ww1439,210,5806,55;Ww1439,217,5724,55;Ww1439,187,5661,55;Ww1439,192,5606,55;Ww1439,140,5564,55;Ww1439,109,5570,55;Ww1439,63,5618,55;Ww1439,55,5691,55;Ww1439,98,5723,55;Ww1439,74,5759,55;c958,1;m2081;m2082;m2083;qo958
w1439,302,5725,;a953;n2078
=89,125,2
#LL13;w1439,106,5770,;c953,1;qo953
=89,128,2
#o;#WL14;c2138,1;m2056
w1439,511,5619,;a4722
#l;#LL14;w1439,328,5943,0;w1439,310,5878,0;w1439,370,6015,50;w1439,338,6000,50;w1439,306,5961,50;w1439,328,5943,50;w1439,310,5878,50;w1439,362,5859,50;w1439,375,5871,50;w1439,324,5919,50;w1439,365,5972,50;c985,1;m2076;c985,2;m2077
#WL15;w1439,538,6363,;s442
w1439,538,6363,8;w1439,543,6342,;t4722;t4723;n575
#o;#W+;w1439,531,6406,8;w1439,600,6425,12
#o;w1439,600,6425,;t963;n2048;qc963
qo98025;w1439,473,6440,;n2085;t98025
w1439,472,6439,;t4811;a4812;n577
=89,148,3
w1439,363,6435,;t985;n578
=89,152,2
#o;w1439,446,6536,;t982;n2059;qc982
#o;w1439,472,6556,;a2178;t2178;n2063;i5469,5
#LL15;w1439,492,6581,;t958;n2066;qc958
w1439,-157,6208,;t4812;a4813
w1439,49,6749,;t957;qo957;n2068
#o;#WL16;c2138,1;m2056
#LL16;w1439,48,7434,;a4725
w1439,-386,7220,;c4762,1;U12350
#l;w1439,-571,7196,0;w1439,-609,7003,0;w1439,-319,7008,0;w1439,-261,7176,0;w1439,-204,7146,60;w1439,-261,7176,60;w1439,-304,7194,60;w1439,-327,7132,60;w1439,-319,7094,60;w1439,-319,7008,60;w1439,-387,7002,60;w1439,-378,6936,60;w1439,-416,6922,60;w1439,-609,7003,60;w1439,-589,7083,60;w1439,-533,7111,60;w1439,-514,7184,60;w1439,-571,7196,60;c2138,1;m2056
#o;#W+;w1439,-657,6905,20;w1439,-668,6866,40
?DRUID;w1439,-660,6874,;c6122,1;qo6122
w1439,-690,6751,12;w1439,-707,6748,12;w1439,-719,6788,12;c947,1;w1439,-663,6877,8;w1439,-679,6849,8;w1439,-667,6819,8;w1439,-680,6780,8;w1439,-663,6877,8;w1439,-679,6849,8;w1439,-667,6819,8;w1439,-680,6780,8;w1439,-663,6877,;c947,2;w1439,-686,6746,
k;n166
#o;#LL17;#WL5;s442
#LL5;w1439,492,6581,;t4762;n2066
=89,308,3
?!DRUID;w1439,489,6506,;a729;n579
w1439,397,6438,;t2138;a2139;n2051
w1439,472,6439,;t4813;n577
=89,318,2
w1439,538,6363,8;w1439,543,6342,;t4723;t4725;n575;qo4723
?DRUID;#WL18;w1439,766,6592,;z1438;Z1457,
?DRUID;#o;#LL19;#WL18;w1438,966,8781,;z1457
=89,327,2
?DRUID;#o;#WL18;Z1450,
=89,331,4
?DRUID;#LL18;w1450,-2224,7874,;t29;a272;n2091
h;Z1453,;Z1439,;Z1455,
w1453,567,-8846,;n2093;t97220;a97222
w1453,568,-8862,;U277198;c97222,1
#LL20;w1453,567,-8846,;n2093;t97222
?DRUID;w1453,1096,-8742,;R;n2045;Z1426,;Z1455,
?WARLOCK;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15;Z1426,;Z1455,
?WARLOCK;w1453,1030,-8971,;R;n589;Z1426,;Z1455,
?MAGE;#o;#W+;w1453,874,-9015,10;Z1426,;Z1455,
?MAGE;w1453,885,-9006,;R;n686;Z1426,;Z1455,
?PRIEST/PALADIN;#o;#W+;w1453,810,-8579,20;Z1426,;Z1455,
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692;Z1426,;Z1455,
?PRIEST;w1453,863,-8520,;R;n693;Z1426,;Z1455,
?HUNTER;w1453,553,-8416,;R;n694;Z1426,;Z1455,
?HUNTER;w1453,553,-8422,;R;n810;Z1426,;Z1455,
?ROGUE;w1453,377,-8752,;R;n697;Z1426,;Z1455,
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696;Z1426,;Z1455,
#W+;w1453,562,-8385,20;w1453,522,-8352,;s2257;Z1455,;Z1426,
z1455;Z1426,]] },
    { "D", "17-18 Hall of Thanes", 17, 18, "18-19 Ruins of Lordaeron", "", [[
?Skyborne;w1455,-1152,-4821,;p6;n165
?!NightElf;#WL1;z1426
?!NightElf;#LL2;w1426,-1394,-5798,;a96392;n154
?!NightElf;qo96392;w1426,-1394,-5798,;n154
?!NightElf;qo96392
?skip;w1426,-1394,-5798,;c96392,1;n154
?!NightElf;w1426,-1394,-5798,;t96392;n154
?!NightElf;w1426,-2010,-5860,40;w1426,-2034,-5923,;U274268;o274268,1,96391;a96391;m155
?!NightElf;#LL1;w1426,-1394,-5798,;t96391;a96393;n154
?!NightElf;#o;qc96390;w1426,-1394,-5798,;t96390;n154
#o;#LL4;#WL3;z1455
#WL3;#QL4;w1455,-1054,-4843,10;w1455,-1082,-4850,10;w1455,-1083,-4886,10;w1455,-1088,-4822,10;w1455,-1010,-4851,10
w1455,-972,-4821,;a96394;n156
#WL3;w1455,-996,-4821,10;w1455,-972,-4803,10;w1455,-989,-4854,10
w1455,-968,-4804,;a96403;n157
#LL3;w1455,-933,-4822,;s16919
#WL5;c96403,1
#WL5;c96394,1;m158;c96394,2;m159
a96395;n160
#LL5;c96395,1;m161
t96395;n160
c96394,1;m158;c96394,2;m159
#WL6;c96403,1
c96393,1;m162
#LL6;a98423
c96403,1
z1455;S16919,1
w1455,-968,-4804,;t96403;n157
#W+;w1455,-1007,-4842,10;w1455,-970,-4842,10;w1455,-964,-4808,10;w1455,-994,-4818,10;w1455,-984,-4848,10;w1455,-1022,-4842,10;w1455,-994,-4843,10
w1455,-972,-4821,;t96394;n156
#W+;w1455,-1030,-4831,10;w1455,-1091,-4830,10;w1455,-1080,-4884,10;w1455,-1058,-4842,10
w1455,-1023,-4866,;t96393;t98423;n163
?SHAMAN;w1455,-1086,-4642,;n596;R
?PRIEST/PALADIN/MAGE;w1455,-928,-4615,<MAGE;w1455,-913,-4626,<PRIEST;w1455,-897,-4602,<PALADIN;R;n603<PRIEST;n595<PALADIN;n594<MAGE
?WARLOCK/ROGUE;w1455,-1118,-4615,15<WARLOCK;w1455,-1112,-4599,<WARLOCK;w1455,-1121,-4650,<ROGUE;R;n800<WARLOCK;n602<ROGUE
?WARLOCK;w1455,-1134,-4610,15;w1455,-1130,-4601,;V;n801;r20381
?WARRIOR/HUNTER;w1455,-1266,-5007,<HUNTER;w1455,-1235,-5036,<WARRIOR;R;n600<HUNTER;n601<WARRIOR
?HUNTER/DRUID;r266<HUNTER;r199<DRUID;w1455,-1197,-5041,;n561]] },
    { "D", "18-19 Ruins of Lordaeron", 18, 19, "19-20 Deadmines", "", [[
w1455,-1152,-4821,;F164;n165;Z1455,1
w1426,-826,-5027,30;w1426,-722,-5079,30;w1426,-426,-5181,70;w1426,-230,-5155,80;w1426,-65,-5115,100;Z1437,;Z1424,;S150,0;S16611,0
w1426,288,-5002,15;w1426,285,-4979,15;w1426,272,-4946,15;w1426,254,-4939,15;w1426,242,-4850,15;w1426,216,-4822,15;w1426,194,-4788,15;w1415,192,-4741,15;w1415,192,-4743,;s207;Z1424,;S150,0;S16611,0
w1415,254,-4708,-1;w1437,-875,-3341,-1;k;n166;Z1424,;S150,0;S16611,0
#W+;w1437,-840,-3658,;s150;Z1424,;S16611,0
w1437,-782,-3793,;p7;n167;Z1424,;S16611,0
w1437,-582,-3722,;z1424;S16611,0
w1424,-512,-715,;p14;n168;S16611,0
#W+;w1424,-137,-536,125;Z1424,1
#LL1;w1424,-47,-249,100;w1416,68,-46,130;w1416,45,257,150;w1416,-55,813,100;w1420,8,1530,70;w1420,-22,1669,20;w1420,-57,1692,10;w1420,-55,1780,15;w1420,6,1792,25;w1420,4,1848,10;w1458,238,1872,20;w1458,171,1805,20
a95250;n169
#s;#LL2;c95250,1;m170
U268535;o268535,1,95195;a95195
#s;#LL3;c95195,1
#s;#LL4;U268579;o268579,1,95189;a95189
#s;#LL5;a92415
#W+;w1458,171,1805,15
t95250;n169
h<!NightElf;h<NightElf;Z1455,;Z1453,
#o;w1455,-1319,-4840,10;z1453
?NightElf;w1453,635,-8391,;a2040;n182
?NightElf;#o;w1453,600,-8427,;t1338;n1676;qo1338
?NightElf;w1453,501,-8469,;a167;a168;n183
?NightElf;#W+;w1453,438,-8524,20;w1453,408,-8478,15;w1453,503,-8359,15
?NightElf;qo95189;w1453,531,-8322,;t95189;n172
?NightElf;qo92415;w1453,744,-8621,;t92415;a95161;n173
?NightElf;#o;qd92415;w1453,744,-8621,;a95161;n173
?NightElf ROGUE;w1453,378,-8752,;r1804;n697;x{18,0,1
?NightElf ROGUE;w1453,378,-8752,;r1804;R;n697;x{20,0,1
?NightElf ROGUE;#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
?NightElf ROGUE;a2281;w1453,363,-8820,;n2126
?NightElf;w1453,674,-8868,;B608;n609;b16509
?NightElf;w1453,484,-8832,;p2;n184
?NightElf;qo95195;w1453,521,-8954,;t95195;n171
?!NightElf;qo92415;w1453,744,-8621,;t92415;a95161;n173
?!NightElf;#o;qd92415;w1453,744,-8621,;a95161;n173
?!NightElf;w1453,635,-8391,;a2040;n182
?!NightElf;w1453,501,-8469,;a167;a168;n183
?!NightElf;#W+;w1453,438,-8524,20;w1453,408,-8478,15;w1453,503,-8359,15
?!NightElf;qo95189;w1453,531,-8322,;t95189;n172
?!NightElf;qo95195;w1453,521,-8954,;t95195;n171
?!NightElf ROGUE;w1453,378,-8752,;r1804;n697;x{18,0,1
?!NightElf ROGUE;w1453,378,-8752,;r1804;R;n697;x{20,0,1
?!NightElf ROGUE;#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,5
?!NightElf ROGUE;a2281;w1453,363,-8820,;n2126
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696;x{20,0,1
?HUNTER;w1453,553,-8416,;R;n694;x{20,0,1
?DRUID;w1453,1348,-8591,;R;n2045;x{20,0,1
?WARLOCK;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
?WARLOCK;w1453,1030,-8971,;R;n589;x{20,0,1
?MAGE;#o;#W+;w1453,874,-9015,10
?MAGE;w1453,885,-9006,;R;n686;x{20,0,1
?PRIEST/PALADIN;#o;#W+;w1453,810,-8579,20
?PALADIN;w1453,859,-8559,10;w1453,861,-8573,;R;n692;x{20,0,1
?PRIEST;w1453,863,-8520,;R;n693;x{20,0,1]] },
    { "D", "19-20 Deadmines", 19, 20, "20-21 Darkshore/Ashenvale", "", [[
#o;w1453,674,-8868,;B608;n609;b16509
?!NightElf !Dwarf/!HUNTER;#WL1;w1453,484,-8832,;F179;n184
?Dwarf HUNTER/NightElf;#o;#WL1;z1436
#LL1;n175;w1436,1045,-10509,;a65
?!Skyborne;#WL2;w1453,484,-8832,-1;w1436,1037,-10628,-1;F176<!NightElf !Dwarf/!HUNTER;P179<NightElf/Dwarf HUNTER;n184;n177;Z1433,;Z1429,
qa132;w1433,-1906,-9607,;z1433
?NightElf/Skyborne/Dwarf HUNTER;w1433,-1906,-9607,;a244;n1862
?NightElf/Skyborne/Dwarf HUNTER;w1433,-2238,-9444,;t244;n1863
w1433,-2268,-9279,;a125;n660
#LL2;w1433,-2165,-9213,8;w1433,-2146,-9231,;t65;a132;n178
=92,51,3
w1433,-2472,-9367,;c125,1
=92,71,3
w1433,-2268,-9279,;t125;n660
=92,84,2
#W+;w1433,-2235,-9435,;F179;n180
n175;w1436,1045,-10509,;t132;a135
#WL3;w1436,1037,-10628,;f2;n177
#o;#W+;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,10
#LL3;w1453,362,-8815,;t135;a141;n181
?ROGUE;a2360;w1453,362,-8815,;n181;x{20,0,1
w1453,660,-8815,;o814,5,103;n612
#WL4;w1453,484,-8832,;F179;n184
w1436,1045,-10509,;t141;a142;n175
?DRUID;w1436,1166,-10653,;n2031;B179
#o;#W+;w1436,1459,-11024,55
w1436,1459,-11024,;c142,1;m185
w1436,1045,-10509,;t142;n175
w1436,1068,-10508,;a155;n186
w1436,1527,-11073,;c155,1;n186
w1436,1045,-10509,;t155;a166;n175
w1436,1033,-10505,;a214;n187
w1436,1041,-11033,0;w1436,1041,-11135,0;w1436,938,-11131,0;w1436,886,-11135,0;w1436,885,-11212,0;w1436,796,-11205,0;w1436,735,-11157,0;w1436,791,-11100,0;w1436,783,-11036,0;w1436,1524,-11065,;s20
w1436,1527,-11073,;s1581
#WL4;c214,1;qo214
#W+;c168,1;m188;m189;m190
w1415,1505,-11260,25;w1415,1557,-11297,25;w1415,1596,-11318,25;w1415,1540,-11332,;c167,1;m191
w1415,1505,-11260,25;w1415,1557,-11297,25;w1415,1596,-11318,25;w1415,1540,-11332,;c168,1;m188;m189;m190
#LL4;w1415,1589,-11250,25;w1415,1617,-11218,20;w1415,1681,-11208,;s1581
#WL5;c214,1
c2040,1
#LL5;o2874,1,373;c166,1;a373;U2874
#W+;w1436,1966,-11407,40
w1436,1966,-11407,;a104;a103;t103;n651;i814,5
w1436,1966,-11407,;a104;n651
w1436,1812,-11358,;c104,1;m650
w1436,1966,-11407,;t104;n651;qc104
?DRUID;w1436,1707,-10583,;a79008
?DRUID;#W+;w1436,2389,-10172,50
?DRUID;w1436,2389,-10172,;o15882,1,272
?DRUID;w1450,-2594,7867,;R;n653
?DRUID;h
?!DRUID;w1436,1707,-10583,;a79008
#WL6;w1436,1045,-10509,100
qc166;t166;n175;w1436,1045,-10509,
#LL6;qc214;t214;w1436,1033,-10505,;n187
l19
w1436,1037,-10628,;F176;n177
w1433,-1906,-9607,;a244;n1862
w1433,-2238,-9444,;t244;a246;a98407;n1863
w1433,-2298,-9284,;a20;a98387;n659
G;w1433,-2209,-9244,;a95999
#l;w1433,-1914,-9491,50;w1433,-2211,-9774,45;w1433,-2277,-9759,45;w1433,-2508,-9621,45;w1433,-2247,-9765,45;c246,1;m2135;c246,2;m2136;c98407,1;m2137
#s;#LL7;G4;qo95999;Ww1433,-3261,-9825,;c95999,1;m671
#W+;c98387,1;c98387,2
#l;#LL8;w1433,-3177,-9719,60;w1433,-3225,-9782,60;w1433,-3260,-9567,60;w1433,-3093,-9695,60;w1433,-3177,-9719,60;c20,1;m669;m670
#l;w1433,-3177,-9719,60;w1433,-3225,-9782,60;w1433,-3260,-9567,60;w1433,-3093,-9695,60;w1433,-3177,-9719,60;c98387,1;c98387,2
?SHAMAN;#o;qo94499;w1433,-3121,-9485,;U265747;c94499,1
n1863;w1433,-2238,-9444,;t246;t98407
n659;w1433,-2298,-9284,;t20;t98387
qc95999;n681;w1433,-2207,-9231,15;w1433,-2222,-9219,;t95999
#o;x20,0,
#LL9
?!DRUID !ROGUE;h;H}2;Z1453,;Z1439,
#o;#WL10;w1433,-2235,-9435,-1;w1436,1037,-10628,-1;f2;n180;n177;Z1453,;Z1439,
?ROGUE;qn2360;w1453,377,-8752,;R;n697;r1785;x{20,0,1
?ROGUE;a2360;w1453,362,-8815,;n181
?ROGUE;#WL11;w1453,484,-8832,;F179;n184
?!Dwarf ROGUE;w1431,404,-11014,60;w1431,432,-10879,50;w1431,552,-10688,;o1475,1,2359;o2251,6,93;m637;m641;i6452,{1
?ROGUE;w1436,619,-11035,;t2360;a2359;n645
?ROGUE;#l;#LL12;w1436,515,-11115,0;w1436,531,-11167,0;w1436,581,-11105,0;w1436,515,-11115,30;w1436,531,-11167,30;w1436,581,-11105,30;c2359,2;m646
?ROGUE;#o;#WL13;U15396;i15396,1
?ROGUE;#LL13;w1436,552,-11127,;c2359,1;m647;m648
?!Dwarf ROGUE;#s;#LL14;o6452,1,;i6452,{1;r7934
?!Dwarf ROGUE;#o;#LL15;#QL14;U6452;i6452,1
?Dwarf ROGUE;#o;#s;#LL16
?ROGUE;h;H}2;Z1453,;Z1439,
?ROGUE;#o;#WL17;w1436,1037,-10628,;f2;n177;Z1453,
?!Dwarf ROGUE;#o;#WL18;#QL15;w1453,804,-8583,20;w1453,823,-8560,20;w1453,821,-8530,20;w1453,802,-8513,15
?!Dwarf ROGUE;#QL15;w1453,802,-8513,;i6452,{1
?!Dwarf ROGUE;#LL18;w1453,802,-8513,;r7934;i6452,{1
?!Dwarf ROGUE;#s;#LL19;o6452,1,;i6452,{1;r7934
?!Dwarf ROGUE;#s;#LL16;#QL19;U6452;i6452,1
?ROGUE;w1453,377,-8752,;R;n697;r1785;x{20,0,1
?ROGUE;w1453,377,-8752,;R;n697;r1759;x{22,0,1
?ROGUE ROGUE;#o;#W+;#QL16;w1453,374,-8763,20;w1453,327,-8818,20;w1453,323,-8818,10
?ROGUE ROGUE;#LL17;#QL16;w1453,362,-8815,;t2359;n181
?WARRIOR;w1453,358,-8728,15;w1453,303,-8686,15;w1453,323,-8689,;R;n695;n696
qc167;t167;w1453,501,-8469,;n183
qc168;t168;w1453,501,-8469,;n183
?HUNTER;w1453,553,-8416,;R;n694
?HUNTER;w1453,553,-8422,;R;n810
qc2040;w1453,635,-8391,;t2040;n182
?SHAMAN;#WL20;w1453,559,-8383,25;w1453,521,-8351,;z1455
?SHAMAN;w1455,-1086,-4642,;n596;a94494;R;r2645
?SHAMAN;#LL20;w1455,-1086,-4642,;n596;R;r408342;x{22,0,1
?SHAMAN;w1455,-1330,-4844,5;z1453;Z1439,;Z1440,
w1453,720,-8550,;t373;a389;n192
?WARLOCK;#o;#W+;w1453,988,-8942,20;w1453,1015,-8979,15
=92,115,2
?MAGE;#o;#W+;w1453,874,-9015,10
?MAGE;w1453,885,-9006,;R;n686
?PRIEST/PALADIN;#o;#W+;w1453,810,-8579,20
=92,124,2
w1453,1093,-8779,;a3765;n195
?!DRUID;#o;w1453,1330,-8645,;z1439
?!DRUID;#LL10;w1453,1330,-8645,;z1439
#o;X95999]] },
    { "D", "20-21 Darkshore/Ashenvale", 20, 21, "21-23 Ashenvale/Stonetalon", "", [[
?DRUID;#W+;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?NightElf !DRUID;#o;#h;#W+;w1438,966,8781,;z1457
?DRUID;#LL1;w1457,2565,10180,;n2140;a98393
?DRUID;#W+;Z1450,
?DRUID;w1450,-2679,8020,;n2141;t98393;a98341<Skyborne;a98394<!Skyborne
?DRUID !Skyborne;w1450,-2640,7339,;t98394;a98396;n2142
?DRUID Skyborne;w1450,-2353,7376,10;w1450,-2394,7361,;n2143;t98341;a98404
?DRUID;#W+;w1450,-3047,7534,;s2363
?DRUID;w1450,-3117,7455,;c98404,2<Skyborne;c98396,2<!Skyborne
?DRUID;w1450,-3099,7486,;c98404,3<Skyborne;c98396,3<!Skyborne
?DRUID;w1450,-3054,7477,;c98404,1<Skyborne;c98396,1<!Skyborne
?DRUID !Skyborne;w1450,-2640,7339,;t98396;a98731;n2142
?DRUID Skyborne;w1450,-2395,7361,;n2143;t98404;a98738
?DRUID;w1450,-2678,8022,;n2141;t98738<Skyborne;a98397
?DRUID;#WL2;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?DRUID;#W+;w1450,-2400,7795,;F207;n654;Z1457,;Z1438,
?DRUID;#LL2;w1457,2564,10180,;n2140;t98397
?DRUID;w1457,2627,9946,;z1438;Z1439,
?DRUID;w1438,842,8641,;F210;n198;Z1439,
w1439,497,6428,;a947;n2050
#o;qo4763;w1439,467,6409,;o12347,1,4763;U12346
w1439,489,6506,;a729;n579
qd4762;w1439,492,6581,;a4763;n2066
qo3765;w1439,431,6454,;t3765;n199
DBFD;w1439,431,6454,;a1275;n199
qd2138;w1439,397,6438,;a2139;n2051
w1439,384,6431,;a965;n2086
qo4763;w1439,467,6409,;o12347,1,4763;U12346
#o;w1439,49,6749,;t957;qo957;n2068
#s;#LL3;#WL4;qo4763;w1439,-489,6875,0;w1439,-377,6808,;o12342,1,4763;c4763,1;i12355,{1
qo2139;w1439,-504,6733,45;w1439,-430,6663,;c2139,1;m2116
#s;#LL5;#WL4;#QL3;qo4763;w1439,-489,6875,0;w1439,-453,6870,;o12343,1,4763;c4763,1;i12355,{1
#s;#LL6;#WL4;#QL5;qo4763;w1439,-489,6875,0;w1439,-521,6874,;o12341,1,4763;c4763,1;i12355,{1
#o;#WL4;#QL6;qo4763;w1439,-489,6875,;U12347
#LL4;#QL6;qo4763;w1439,-489,6875,;U12347;c4763,1;m2117
w1439,-690,6751,12;w1439,-707,6748,12;w1439,-719,6788,12;c947,1;w1439,-663,6877,8;w1439,-679,6849,8;w1439,-667,6819,8;w1439,-680,6780,8;w1439,-663,6877,8;w1439,-679,6849,8;w1439,-667,6819,8;w1439,-680,6780,8;w1439,-663,6877,;c947,2;w1439,-686,6746,
w1439,-659,7247,;t965;a966;n2089
#l;w1439,-676,7176,0;w1439,-739,7151,0;w1439,-729,7172,0;w1439,-676,7176,50;w1439,-685,7153,50;w1439,-711,7168,50;w1439,-714,7156,50;w1439,-739,7151,50;w1439,-778,7127,50;w1439,-810,7184,50;w1439,-795,7188,50;w1439,-762,7172,50;w1439,-729,7172,50;w1439,-710,7202,50;c966,1;m2090
w1439,-659,7247,;t966;a967;n2089
w1439,-769,7745,;a2098;n2118
#o;#W+;w1439,-733,7596,0;c2098,3;m2119;m2110
w1439,-656,7801,;c2098,2;m2120;m2121
w1439,-699,7592,45;w1439,-580,7505,45;w1439,-421,7373,45;w1439,-768,7806,;c2098,3;m2119;m2110
#s;#LL7;w1439,-942,7756,55;w1439,-1080,7923,50;w1439,-1087,7781,50;w1439,-1070,7662,50;w1439,-1080,7923,;c2098,1;m2122
?WARRIOR/PALADIN/ROGUE/SHAMAN;#QL7;w1439,-769,7745,;t2098;a2078;n2118;O
#QL7;G2<WARRIOR/PALADIN/ROGUE/SHAMAN;w1439,-769,7745,;t2098;a2078;n2118
#o;#W+;w1439,-713,7535,;n2124;qo2078<WARRIOR/PALADIN/ROGUE/SHAMAN
#o;w1439,-769,7745,;c2078,1;m2124;qo2078<WARRIOR/PALADIN/ROGUE/SHAMAN
?WARRIOR/PALADIN/ROGUE/SHAMAN;#o;w1439,-769,7745,;t2078;n2118;qc2078
qd4681;w1439,-537,7543,;a4727
?DRUID;w1439,-259,7839,;o15883,1,272
?DRUID;w1450,-2594,7867,;R;n653
?DRUID;w1450,-2212,7854,;U15883;c272,1
?DRUID;w1450,-2679,8020,;t272;a5061;n652
?DRUID;qo5061;w1450,-2489,7457,;n1621;F210;Z1439,
#WL8;s442
qc2139;w1439,397,6438,;t2139;n2051
qc4763;w1439,492,6581,;t4763;n2066
w1439,497,6428,;t947;a948;n2050
w1439,504,6402,;a4740
#LL8;qo4727;w1439,538,6363,8;w1439,543,6342,;t4727;n575
w1439,586,5241,;a4728;qd4681
w1439,621,4990,0;w1439,621,4990,60;w1439,542,4992,;c4740,1;m2111;m2112;m2113;m2114
#LL9;w1439,89,5002,;t948;a944;n2103
#LL10;w1439,417,4576,100;S449,0;qo944
#o;#WL11;o5352,1,968;m2106;m2107
#o;w1439,391,4543,;c944,1
#o;#W+;U5251
w1439,417,4576,;t944;a949;U5251
#LL11;w1439,417,4576,;t949;a950;a98042
#WL12;c98042,1;m2106;m2107;o5352,1,968
w1439,409,4521,;a945;n2108
#LL12;w1439,288,4530,;c945,1;qo945
#l;w1439,377,4609,40;w1439,453,4580,40;w1439,409,4521,40;c98042,1;m2106;m2107;o5352,1,968
#o;#s;qd949
#s;#LL13;w1439,602,4679,;t729;n2109
w1439,602,4679,;a731;a1;n2109
#QL13;c731,1;qo731
qd4681;w1439,803,4809,;a4730
qd4681;w1439,866,4678,;a4731
qd4681;w1439,896,4597,;a4732
qd4681;w1439,895,4516,;a4733
w1439,89,5002,;t950;n2103
#o;a968;U5352;i5352,1
#o;w1439,33,4996,;a5321;n2149;qd731
#o;qo5321;w1439,35,5002,;c5321,1;qd731
w1439,33,4996,;a5321;n2149;i13536,{1
qo5321;w1439,35,5002,;c5321,1;i13536,{1
#LL14;w1439,206,4402,;U13536;c5321,2;qo5321
#o;X2138;X1002
#WL15;z1440;w1440,-13,4150,
n2151;w1440,128,3305,;t5321;qc5321
#LL15;w1440,190,3186,;t967;a970;n532
=94,51,8
#o;w1440,-139,3807,;x20,0,
=94,60,4
#o;#WL16;s415
#LL17;w1440,-284,2828,;p28;n208
#LL16;w1440,-299,2796,;a1008;n482
=94,67,3
w1440,-433,2781,;B488;n489
w1440,-454,2682,;n490;t1020;a1033]] },
  },
}
