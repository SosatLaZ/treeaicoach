-- Adapté de RestedXP Guides (RestedXP) — CC BY-NC-SA 4.0 — https://creativecommons.org/licenses/by-nc-sa/4.0/ — modifié : converti en données, étapes réécrites
-- (licence : Data/RXP_LICENCE.txt) GÉNÉRÉ par tools/rxp_import.py depuis le paquet gratuit de RestedXP Guides v4.11.33 ;
-- ne pas éditer à la main. Données seulement (aucun texte des guides) : sections, étapes, quêtes, PNJ, cartes,
-- conditions de classe / race / niveau. Lu à la demande par Modules/Steps.lua, une section à la fois.
local T = _G.TreeAI
if type(T) ~= "table" then return end
local uf = _G.UnitFactionGroup
local f = type(uf) == "function" and uf("player") or nil
if f ~= nil and f ~= "Horde" then return end   -- (l'autre faction : rien gardé en mémoire)
T.RouteData = T.RouteData or {}
T.RouteData["H"] = {
  faction = "Horde",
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
Windshaper Boro#251374
Tai'ree Farsight#251376
Ventaari Brightwish#251487
Uualia Suncrest#251537
Dalia the Collector#251363
Destin Thriceforged#251364
Yala Windwatcher#249363
Al'Aketh Convert#251160
Roiling Winds#251143
Cirrusfly Queen#251404
#251166
#6491
Akeri Duskblade#251389
Aetheen of the Gales#251366
Valreaa Valewind#257551
Scrawny Ursera#250926
Ursera Scavenger#250937
Urs'anah#251115
Hanaa Nightwind#252095
Al'Aketh Brute#251145
Al'Aketh Neophyte#251448
Malduko Cloudcrush#256935
Constable Aonda#251523
Galestrider#251661
Belandiel Farflight#254360
Dorii Brightwhisper#251379
Illaya Amberwind#251902
Aarnor Galestrike#254082
Coriella Calmbreeze#254089
Shen'dar Village
Miriaan Mistblade#254087
Corsan Earthrazer#254088
Naeluna Swiftmend#254081
Elayaa Easewind#254084
Teeri Wellwind#251906
Indari Sunseam#251993
Taleen Shimmerthread#251991
Tephri Thriceforged#257421
Zerril Softbreeze#251905
Prideclaw#251245
High Order Apprentice#257521
Highlands Bandit#251918
"Badwind" Bennic#255534
Aedi Thriceforged#251913
Veena Vericloud#254358
Bounty Available: Vulgara the Insatiable!
Naleeia Tattermend#257018
Raan Wildwind#263664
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
Living Lightning#251662
Al'Aketh Stormcaller#252068
Commander Cyclas#251966
Nyalah Brightfire#257006
Donaal Downbreeze#255940
Valanaar
Alvarion Windfield#252448
Lotheluum Starbreeze#252359
Ealaane Nimbuswalker#259012
Talaanis Shadowsong#252476
Valennia Stormfist#252383
Ayessa Dawnsinger#251968
Falfaan Halfwind#271465
Syriel Nightrain#254345
Riaani Nightwind#256083
Aamelia Windfield#252800
Hungry Bandit#252802
Ornery Galestrider#251707
Flutterfly#251622
Malfunctioning Cyclone Construct#250929
Sessaria Skystride#252382
Olariaan Swiftburn#268592
Skypriest Faladiel#268602
Bandit Highwaymen#252820
Kuramaa#268605
Belann Windwood#256507
Seena Skybreaker#252377
Eltheen Nightbreeze#252379
Quel'ana Quickgale#252389
Anathamaas Aetherwind#252373
Windsong Crawler#254588
Vuldren#250874
Quel'dora Quickgale#254411
Skyhopper#251314
Urs'endris#255853
Fendaal Windstone#273017
Al'Aketh Assassin#254626
Ur'endra#258443
Zaal Stormshield#257196
Strange Hermit#251684
Wind Hollow#251676
Resaan Nimbuswalker#259013
Elegael Thornpaw#257944
Shadowgale Shriekling#256092
Vayn Moongaze#254151
Al'Aketh Footsoldier#252665
Al'Aketh Stormchaser#252664
Commander Haalien#253622
Neyasteel Mossmender#258275
Bryaes Galechaser#258277
Mithraless Sterngale#258288
Baeo Sharpstrike#258289
Nayeela Snarlfang#258138
Telenos Leafwhisper#258137
Naaleos Leafwhisper#258134
Jorel Windsinger#258130
Endaria Mistgaze#254344
Muln Earthfury#259118
Alaana Stormwalker#259119
#3033
#2995
Rahauro
Orgrimmar
#6929
Thatog#268701
Borstan#3368
Kor'geld#3348
#3352
#10088
#3353
Yelmak#3347
Whuut#11046
Migi#268682
Thra#268684
#4949
#3230
#10540
#4047
#3344
#3328
#5882
#3336
#3337
Deathguard Terrence#1738
#1518
Hadric Harlson#267009
Dark Enforcer#275437
Dark Neophyte
#4551
Auctioneer Cain#15682
Thrall
Innkeeper Gryshka
Varimathras
Neeru Fireblade
Ragefire Trogg
Ragefire Shaman
Maur Grimtotem
Searing Blade Cultist
Searing Blade Warlock
Taragaman the Hungerer
Bazzalan
Jergosh the Invoker
Deathguard Kristof#251001
Theodore Griffs#11835
Morbin Lightbane#266484
Tabitha Heartweaver#250686
#2226
Skeleton#250618
Fallen Berserker#250656
Flesh Golem#255109
Fallen Necromancer#255964
Witherfang#250483
The Baron#250660
Rath'mael#250657
Edward Heartweaver#250842
Tawny Grisette#4554
#7825
#4585
#2055
Unfinished Abomination#271613
Martha Alliestar
Sepulcher
Tonga Runetotem
Oasis Snapjaw
Mebok Mizzyrix
Crane Operator Bigglefuzz
Ratchet
Innkeeper Wiley
Apothecary Zamah
Arch Druid Hamuul Runetotem
Nara Wildmane
Nalpak
Ebru
Mad Magglish
Deviate Ravager
Deviate Viper
Deviate Shambler
Deviate Dreadfang
Lord Cobrahn
Lady Anacondra
Lord Pythas
Lord Serpentis
Disciple of Naralex
Mutanus the Devourer
Devouring Ectoplasm
Evolving Ectoplasm
Nightmare Ectoplasm
Sputtervalve
Falla Sagewind
Keeper Bel'dugur
High Executor Hadrec
Dalar Dawnweaver
Deathstalker Vincent
Archmage Arugal
Tsunaman
Je'neu Sancrea
Blackfathom Tide Priestess
Argent Guard Thaelrid
Lorgus Jett
Baron Aquanis
Twilight Lord Kelris
Bashana Runetotem
Master Apothecary Faranell
Auld Stonespire
Thunder Bluff
Innkeeper Pala
Kraul Bat
Greater Kraul Bat
Charlga Razorflank
Willix the Importer
Snufflenose Gopher
Nogg#3412
Sovik#3413
Valley of Strength
#7853
Kernobee
Dark Iron Agent
Mekgineer Thermaplugg
Auctioneer Thathung
#2787
Deathstalker Agent#13155
Dragonmaw Saboteur#275045
Dragonmaw Warder#275044
Dragonmaw Thaumaturgist#275046
Thicket Lurker#260800
Thicket Hunter#260801
Thicket Matriarch#260802
Relic Guardian#260326
#9087
Keeper Bel'varil
Magus Wordeen Voidglare
Ricter
Alina
Dermot
Kegan Darkmar
Warden Belamoore
Dalaran Shield Guard
Dalaran Theurgist
Dalaran Worker
Dalaran Summoner
Elemental Slave
#2410
#269127
Rexxie Copperclutch#268743
Fragmented Sentry#246664
Atrexis the Grave Knight#247126
Shade of the Archmage#246020
#2278
#252085
#2389
Doctor Martin Felben#11044
Andrew Brownell
Undercity
Innkeeper Norman
Ambassador Malcin
Myriam Moonsinger
Razorfen Battleguard
Razorfen Thornweaver
Death's Head Cultist
Belnistrasz
Amnennar the Coldbringer
Sage Truthseeker
Houndmaster Loksey
Herod
High Inquisitor Whitemane
Scarlet Commander Mograine
Sage
Patrick
Jarkal Mossmeld
Buzzard
Giant Buzzard
Starving Buzzard
Crag Coyote
Feral Crag Coyote
Rabid Crag Coyote
Elder Crag Coyote
Lesser Rock Elemental
Theldurin the Lost
Shadowforge Surveyor
Shadowforge Digger
Shadowforge Ruffian
Stonevault Cave Hunter
Dran Droffers
Remains of a Paladin
Olaf
Grimlok
Galgann Firehammer
Archaedas
Lore Keeper of Norgannon
Bena Winterhoof
Dune Smasher
Raging Dune Smasher
Stone Watcher of Norgannon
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
Uthel'nay
Vark Battlescar
Shadowprey Village
Innkeeper Sikewa
Selendra
Centaur Pariah
Willow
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
Keeper Remulos
Sagorne Creststrider
Sorek
Miles Dexter
Michael Garrett
Lord Jorach Ravenholdt
Timbermaw Shaman
Sanath Lim-yo
Archmage Xylem
Nyrill
Forest Ooze
Blood Elf Reclaimer
Blood Elf Surveyor
Spitelash Siren
Ur'kyo
Highborne Apparition
Highborne Lichling
Ogtinc
Mosshoof Courser
Ormak Grimshot
Wavethrasher
Young Wavethrasher
Great Wavethrasher
Mirket
Jadefire Rogue
Jadefire Felsworn
Jadefire Shadowstalker
Impsy
Cursed Ooze
Tainted Ooze
Withered Protectors
Irontree Stompers
Irontree Wanderers
Witch Doctor Uzer'i
Marvon Rivetseeker
Torwa Pathfinder
Gorishi Worker
Gorishi Wasp
Gorishi Reaver
Gorishi Tunneler
Gorishi Stinger
Gorishi Hive Guard
Devilsaur
Ironhide Devilsaur
Larion
Bloodpetal Thresher
Bloodpetal Lasher
Bloodpetal Flayer
Bloodpetal Trapper
Liv Rizzlefix
Fel'zerul
Bath'rah the Windwatcher
Carrion Vulture
Venom Mist Lurker
Diseased Black Bear
Atal'ai Exile
Fallen Hero of the Horde
Helboar
Shadowsworn Adept
Shadowsworn Cultist
Shadowsworn Thug
Greta Mosshoof
Thunderheart
Shadowmage Vivian Lagrave
Hierophant Theodora Mulvadania
Gorrik
Maxwort Uberglint
Yuka Screwspigot
War Reaver
Cyrus Therepentous
Franclorn Forgewright
Lothos Riftwaker
Overmaster Pyron
Anvilrage Guardsman
Anvilrage Warden
Anvilrage Footman
Warlord Goretooth
Galamav the Marksman
Lotwil Veriatus
Fineous Darkvire
Lord Incendius
Anvilrage Medic
Anvilrage Soldier
Anvilrage Officer
Bael'Gar
Commander Gor'shak
Kharan Mighthammer
Golem Lord Argelmach
Wrath Hammer Construct
Hurley Blackbreath
Ribbly Screwspigot
Princess Moira Bronzebeard
Lexlort
Kibler
Bijou
Bloodaxe Worg Pup
Halycon
Highlord Omokk
War Master Voone
Overlord Wyrmthalak
Eitrigg
Duke Hydraxis
Desert Rumbler
Dust Stormer
Blighted Horror
Plague Monstrosity
Blighted Surge
Plague Ravager
Tinkee Steamboil
Scarshield Quartermaster
Pyroguard Emberseer
Rend Blackhand
Awbee
Betina Bigglezink
Light's Hope Chapel
Jessica Chambers
Alexi Barov
Eva Sarkhoff
Death Knight Darkreaver
Doctor Theolen Krastinov
Jandice Barov
Kirtonos the Herald
Magistrate Marduke
Ras Frostwhisper
Artist Renfray
Nathanos Blightcaller
Hate Shrieker
Scourge Warder
Stitched Horror
Gibbering Ghoul
Unseen Servant
Dark Caster
Noxious Plaguebat
Monstrous Plaguebat
Pathstrider
Ranger
Woodsman
Duskwing
Borelgore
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
Ramstein the Gorger
Baron Rivendare
Lord Maxwell Tyrosus
The Argent Hold
Tirion Fordring
Talo Thornhoof
Azj'Tordin
Pusillin
Lethtendris
Alzzin the Wildshaper
Rabine Saturna
Sage Korolusk
Shen'dralar Ancient
Immol'thar
Prince Tortheldrin
Scholar Runethorn
Magistrate Sevren
Raleigh Andrean
Lexington Mortaim
Hannah Akeley
Aelthalyste
Karos Razok
Shadow Priest Allister
Apothecary Renferrel
Mura Runetotem
Deathguard Podrig
Valdred Moray
Dalaran Wizard
Dalaran Watcher
Ravenclaw Drudger
Ravenclaw Guardian
Tortured Soul
Deathstalker Lesh
Zarise
Serge Hinott
Apothecary Lydon
High Executor Darthalia
Krusk
Kayren Soothallow
Innkeeper Shay
Ott
Theodore Mont Claire
Gray Bear
Forest Moss Creeper
Vicious Gray Bear
Syndicate Rogue
Syndicate Watchman
Syndicate Shadow Mage
Jailor Eston
Jailor Marlgen
Kris Legace
Umpi
Starving Mountain Lion
Hillsbrad Farmer
Hillsbrad Farmhand
Farmer Getz
Farmer Ray
Deathguard Samsa
Stanley
Enraged Stanley
Citizen Wilkes
Hillsbrad Peasant
Farmer Kalaba
Giant Moss Creeper
Blacksmith Verringtan
Hillsbrad Apprentice Blacksmith
Deathstalker Adamant
Angela Curthas
Ezekiel Graves
Carolyn Ward
Richard Kerwin
Dendrite Starblaze
Doras
Chesmu
Boarton Shadetotem
Delgo Ragetotem
Urek Thunderhorn
Hesuwa Thunderhorn
Ker Ragetotem
Torm Ragetotem
Turak Runetotem
Kuna Thunderhorn
Miles Welsh
Archmage Shymm
Alodan the Hopeful
Tigor Skychaser
Pand Stonebinder
Zangen Stonehoof
Tah Winterhoof
Tal
Mangletooth
Grunt Logmar
Jorn Skyseer
Ruga Ragetotem
Camp Taurajo
Innkeeper Byula
Owatanka
Silithid Protector
Silithid Swarmer
Silithid Creeper
Silithid Grub
Silithid Harvester
Gann Stonespire
Sulhasa
Stormhide
Hecklefang Stalker
Washte Pawne
Brine
Razormane Stalker
Razormane Pathfinder
Razormane Seer
Razormane Warfrenzy
Kuz
Lok Orcbane
Nak
Bael'dun Excavator
Bael'dun Foreman
Prospector Khazgorm
Bael'dun Rifleman
Bael'dun Soldier
Bael'dun Officer
Feegly the Exiled
Outraged Pillager
Encroaching Soldier
Zulrg
Balai Lok'Wein
Brackenwall
Shardi
Tatternack Steelforge
Omusa Thunderhorn
Thork
Korran
Crossroads
Innkeeper Boorand Plainswind
Hula'mahi
Devrak
Mahren Skyseer
Isha Awak
Bragok
Braelyn Firehand
Maggran Earthbinder
Tammra Windfield
Innkeeper Jayka
Jeeda
Besseleth
Ziz Fizziks
XT9
XT4
Gerenzo Wrenchwhistle
Nizzik
Antlered Courser
Son of Cenarius
Daughter of Cenarius
Cenarion Botanist
Sap Beast
Fey Dragon
Wily Fey Dragon
Twilight Runner
Burning Ravager
Rogue Flame Spirit
Burning Destroyer
Bloodfury Harpy
Bloodfury Ambusher
Bloodfury Slayer
Bloodfury Roguefeather
Bloodfury Ripper
Mor'rogal
Witch Doctor Jin'Zil
Seereth Stonebreak
Loganaar
Karus
Jin'sora
Kadrak
Torek
Silverwing Warrior
Silverwing Sentinel
Duriel Moonfire
Kuray'bin
Ertog Ragetusk
Senani Thunderheart
Splintertree Post
Innkeeper Kaylisk
Mastok Wrilehiss
Pixel
Vhulgra
Qeeju
Elder Ashenvale Bear
Ghostpaw Alpha
Gurda Ragescar
Sharptalon
Ashenvale Outrunner
Befouled Water Elemental
Tideress
Ursangous
Astranaar Sentinel
Andruk
Karang Amakkar
Mitsuwa
Thistlefur Shaman
Thistlefur Avenger
Ruul Snowhoof
Shadumbra
Laughing Sister
Keeper Ordanus
Felmusk Shadowstalker
Felmusk Felsworn
Felmusk Satyr
Yama Snowhoof
Zoram'gar
Vhulgr
Ormok
Kurgul
Katis
Sun Rock
Tharm
Kard Ragetotem
Kym Wildmane
Melor Stonehoof
Birgitte Cranston
Pand Stonebinde
Grish Longrunner
Brave Moonhorn
Galak Messenger
Cliffwatcher Longhorn
Rau Cliffrunner
Jandia
Montarr
Starn
Hagar Lightninghoof
Elu
Nyse
Galak Scout
Galak Wrangler
Galak Windchaser
Galak Flame Guard
Dorn Plainstalker
Gravelsnout Digger;Gravelsnout Surveyor;Gibblesnik
Freewind Post
Innkeeper Abeqwa
Screeching Roguefeather
Screeching Harpy
Screeching Windcaller
Grenka Bloodscreech
Steelsnap
Pao'ka Swiftmountain
Heartrazor
Laer Stepperunner
Kanati Greycloud
Galak Assassin
Motega Firemane
Wizlo Bearingshiner
Enraged Panther
Magatha Grimtotem
Rok'Alim the Pounder
Arikara
Arnak Grimtotem
Lakota Windsong
Bronk
Shyn
Thalia Amberhide
Kravel Koalbeard
Fizzle Brassbolts
Pozzik
Trackmaster Zherin
Bulkrek Ragefist
Belgrom Rockmaul
Wharfmaster Dizzywig
Islen Waterseer
Klannoc Macleod
Big Will
Drizzlik
Zarena Cromwind
Crank Fizzlebub
Krazek
Kebok
Gringer
Glyx Brewright
Scooty
Pephredo
Horthus
Searn Firewarder
Kardris Dreamseeker
Craven Drok
Grezz Ragefist
Xao'tsu
Hanashi
Keldran
Nogg
Archibald
Benijah Fenner
Geoffrey Hartwell
Auctioneer Rhyker
Garen Largo
Genavie Callow
Eunice Burch
Ronald Burch
William Montague
Corrupt Minor Manifestation of Water
Minor Manifestation of Water
Novice Thaivand
Snapjaw
Christoph Jeffcoat
Cave Yeti
Ferocious Yeti
Hillsbrad Councilman
Magistrate Burnside
Miner Hackett
Foreman Bonds
Feral Mountain Lion
Mountain Lion
Hulking Mountain Lion
Frostmaw
Southshore Guard
Henchman Valik
Syndicate Footpad
Syndicate Thief
Deathguard Humbert
Tallow
Deathstalker Masoj
Dun Garok Mountaineer
Dun Garok Rifleman
Dun Garok Priest
Captain Ironhill
Refuge Point Defender
Boulderfist Ogre
Boulderfist Enforcer
Marcel Dabyrie
Kenata Dabyrie
Fardel Dabyrie
Urda
Drum Fel
Tharlidun
Innkeeper Adegwa
Gor'mul
Doctor Gregory Victor#12920
Tor'gan
Plains Creeper
Highland Strider
Highland Thrasher
Syndicate Pathstalker
Syndicate Mercenary
Syndicate Highwayman
Nimar the Slayer
Witherbark Goliath
Witherbark Witch Doctor
Witherbark Headhunter
Witherbark Axe Thrower
Doctor Gregory Victor
Anastasia Hartwell
Father Lazarus
Calder Gray
Stormheart
Prate Cloudseer
Moktar Krin
Salt Flats Scavenger
Salt Flats Vulture
Sparkleshell Snapper
Sparkleshell Borer
Sparkleshell Tortoise
Saltstone Basilisk
Saltstone Crystalhide
Scorpid Reaver
Scorpid Terror
Silithid Invader
Silithid Searcher
Silithid Hive Drone
Saltstone Gazer
Malakai Cross
Thurston Xane
Auctioneer Stampi
Muln Earthfury
Mazu'kon
Yorn Grimtotem
Gloomrise Hatchling#264079
Gloomrise Soldier#264083
Gnawed Corpse
Broodmother Valraxx
Burning Blade Augur
Burning Blade Adept
Burning Blade Reaver
Burning Blade Felsworn
Burning Blade Shadowmage
Azore Aldamort
Nataka Longhorn
Takata Steelblade
Maurin Bonesplitter
Felgur Twocuts
Gurda Wildmane
Khan Dez'hepah
Hatefury Shadowstalker
Hatefury Rogue
Hatefury Felsworn
Hatefury Betrayer
Hatefury Hellcaller
Bibbly F'utzbuckle
Harnor
Smeed Scrabblescrew
Magram Outrunner
Magram Scout
Magram Stormer
Magram Mauler
Magram Marauder
Magram Wrangler
Dying Kodo
Aged Kodo
Ancient Kodo
Uthek the Wise
Taiga Wisemane
Mai'Lahii
Drulzegar Skraghook
Thalon
Jinar'Zillen
Tukk
Burning Blade Seer
Demon Spirit
Slitherblade Oracle
Drysnap Pincer
Drysnap Crawler
Slitherblade Myrmidon
Slitherblade Naga
Slitherblade Sorceress
Enraged Reef Crawler
Lord Kragaru
Aboda
Scorpashi Lasher
Roon Wildmane
Gazlowe
Rekkul
Grom'Gol Base Camp
Innkeeper Thulbek
Far Seer Mok'thardin
Commander Aggro'gosh
Kin'weelay
Nimboya
Uthok
Barnil Stonepot
Hemet Nesingwary
Ajeck Rouack
Sir S. J. Erlgadin
River Crocolisk
Young Stranglethorn Tiger
Young Panther
Kurzen Jungle Fighter
Kurzen Medicine Man
Panther
Stranglethorn Tiger
Stranglethorn Raptor
Elder Stranglethorn Tiger
Bloodscalp Warrior
Bloodscalp Axe Thrower
Bloodscalp Shaman
Lashtail Raptor
Kragg
Crystal Spine Basilisk
Bloodscalp Witch Doctor
Bloodscalp Berserker
Bloodscalp Headhunter
Zimmix Sputterspark
Bloodscalp Beastmaster
Bloodscalp Hunter
Bloodscalp Mystic
Bloodscalp Scout
Thysta
Tokal
Nixxrax Fillamug
Wharfmaster Lozgil
Ian Strom
Baron Revilgaz
Shadowmaw Panther
Stranglethorn Tigress
Mosh'Ogg Brute
Mosh'Ogg Witch Doctor
Snapjaw Crocolisk
Venture Co. Geologist
Foreman Cozzle
Wendel Mathers
Kurzen Elite
Kurzen Subchief
Sin'Dall
Captain Aransas
Sly Garret
Barkeep Morag
Xen'to
Thuul
Mudcrush Durtfeet
Nazeer Bloodpike
Zanara
Krog
Do'gol
Darkfang Lurker
Darkfang Creeper
Darkfang Spider
Darkfang Venomspitter
Ogron
Theramore Infiltrator
"Stinky" Ignatz
Bloodfen Screecher
"Swamp Eye" Jarl
Mirefin Puddlejumper
Mirefin Murloc
Mirefin Coastrunner
Mirefin Muckdweller
Darkmist Recluse
Darkmist Spider
Darkmist Lurker
Darkmist Widow
Theramore Guard
Trak'gen
Kildar
Ogunaro Wolfrunner
Xar'Ti
Zjolnir
Strahad Farsan
Kar Stormsinger
Harb Clawhoof
Velma Warnam
Zachariah Post
Apothecary Zinge
Alessandro Luca
Abigail Sawyer
Zane Bradford
Nathaniel Steenwick
Auctioneer Stockton
Cresting Exile
Thundering Exile
Burning Exile
Melisara
Cyclonian
Baron Vardus
Jailor Borhuin
Gol'dir
Lord Aliden Perenolde
Syndicate Assassin
Elysa
Zengu
Drywhisker Kobold
Drywhisker Digger
Drywhisker Surveyor
Marez Cowl
Fozruk
Highland Fleshstalker
Boulderfist Brute
Boulderfist Magus
Molok the Crusher
Zaruk
Critically Injured Horde Soldier
Badly Injured Horde Soldier
Injured Horde Soldier
Korin Fel
Boulderfist Shaman
Boulderfist Lord
Or'Kalar
Syndicate Prowler
Syndicate Conjuror
Syndicate Magus
Lolo the Lookout
Shakes O'Breen
First Mate Nilzlix
Captain Steelgut
Professor Phizzlethorpe
Vengeful Surge
Doctor Draxlegauge
Daggerspine Raider
Daggerspine Sorceress
Illari Duskfeather
Mountaineer Stenn
Mountaineer Kamdar
Sranda
Gorn
Neeka Bloodscar
Lucien Tosselwrench
Jazzrik
Rigglefuzz
Martek the Exiled
Boss Tho'grun
Dustbelcher Mystic
Dustbelcher Wyrmhunter
Dustbelcher Shaman
Dustbelcher Mauler
Rock Elemental
Stonevault Bonesnapper
Stonevault Shaman
Greater Rock Elemental
Fam'retor Guardian
Elder Saltwater Crocolisk
Nezzliok the Dire
Gan'zulah
Jungle Stalker
Venture Co. Surveyor
Venture Co. Foreman
Venture Co. Strip Miner
Venture Co. Tinkerer
Skullsplitter Mystic
Skullsplitter Warrior
Skullsplitter Axe Thrower
Bhag'thera
Deathstalker Zraedus
Apothecary Faustin
Dreaming Whelp
Adolescent Whelp
Dar
Rartar
#5591
Thultazor
Breyk
Helgrum the Swift
Ogromm
Grokor
Kartosh
Greshka
Haromm
Malosh
Sawtooth Crocolisk
Sawtooth Snapper
Magtoor
Pelluk#254770
Noboru the Cudgel
Ongeku
Lost One Fisherman
Galen Goodward
Tok'Kar
Fleet Master Seahorn
"Sea Wolf" MacKinley
Dudd Fizzlescroll
Viznik Goldgrubber
Mosarn
Hornizz Brimbuzzle
Demon Portal Guardian
Jugkar Grim'rod
Lord Azrethoc
Khan Jehn
Magrami Spectre
Maraudine Khan Advisor
Maraudine Stormer
Maraudine Scout
Maraudine Windchaser
Maraudine Mauler
Maraudine Wrangler
Maraudine Marauder
Maraudine Khan Guard
Khan Hratha
Melizza Brimbuzzle
Tanaris
Gadgetzan
Innkeeper Fizzgrimble
Spigot Operator Luglunket
Senior Surveyor Fizzledowser
Laziphus
Scorpid Hunter
Wastewander Bandit
Wastewander Thief
Jabbey
Stoley
Dirge Quikcleave
Razzeric
Zamek
Overlord Mok'Morokk
Draz'Zilb
Tharg
Deadmire
Muckshell Razorclaw
Muckshell Clacker
Muckshell Scrabbler
Muckshell Pincer
Muckshell Snapclaw
Lord Angler
Firemane Scout
Firemane Ash Tail
Searing Whelp
Searing Hatchling
Firemane Scalebane
Glasshide Basilisk
Glasshide Gazer
Starving Blisterpaw
Blisterpaw Hyena
Murderous Blisterpaw
Scorpid Tail Lasher
Caliph Scorpidsting
Wastewander Rogue
Wastewander Assassin
Wastewander Shadow Mage
Patrick Garrett
Badlands
Feralas
Rok Orhan
Orwin Gizzmick
Krueg Skullsplitter
Hadoken Swiftstrider
Jangdor Swiftstrider
Camp Mojache
Innkeeper Greul
Shyrka Wolfrunner
Longtooth Runner
Woodpaw Mongrel
Woodpaw Trapper
Woodpaw Brute
Woodpaw Reaver
Woodpaw Mystic
Woodpaw Alpha
Gordunni Ogre
Gordunni Ogre Mage
Gordunni Brute
Sprite Darter
Grimtotem Shaman
Grimtotem Raider
Grimtotem Naturalist
Cawind Trueaim
Zukk'ash Worker
Zukk'ash Wasp
Zukk'ash Tunneler
Zukk'ash Stinger
Stinglasher
Gordunni Mage-Lord
Gordunni Shaman
Gordunni Warlock
Gordunni Mauler
Frayfeather Hippogryph
Frayfeather Patriarch
Frayfeather Stagwing
Frayfeather Skystormer
Feral Scar Yeti
Enraged Feral Scar
Hulking Feral Scar
Lurking Feral Scar
Bloodroar the Stalker
Homing Robot OOX-22/FE
Jannos Lighthoof
Zor Lonetree
Zilzibin Drumlore
Tethis
Skullsplitter Hunter
Skullsplitter Berserker
Skullsplitter Headhunter
Ana'thek the Cruel
Privateer Bloads
Oglethorpe Obnoticus
Fin Fizracket
First Mate Crazz
Captain Hecklebury Smotts
Deeg
Dizzy One-Eye
Bloodsail Swashbuckler
Elder Mistvale Gorilla
Witch Doctor Unbagwa
Mokk the Savage
"Shaky" Phillipe
King Bangalash
Ironjaw Basilisk
Maury "Club Foot" Wilkins
Jon-Jon the Crow
Chucky "Ten Thumbs"
Zanzil Zombie
Zanzil Hunter
Zanzil Witch Doctor
Zanzil Naga
Gorlash
Captain Stillwater
Fleet Master Firallon
Captain Keelhaul
Garr Salthoof
Naga Explorer
Whiskey Slim
Dispatch Commander Ruags
Bengor
Katar
Marsh Murloc
Marsh Inkspewer
Marsh Flesheater
Swamp Talker
Gnome Pit Boss
Shreev
Marin Noggenfogger
Andi Lynn
Curgle Cranklehop
Haughty Modiste
Security Chief Bilgewhizzle
Southsea Pirate
Southsea Freebooter
Southsea Dock Worker
Southsea Swashbuckler
Andre Firebeard
Centipaar Wasp
Centipaar Stinger
Centipaar Swarmer
Centipaar Worker
Centipaar Sandreaver
Centipaar Tunneler
Dunemaul Brute
Dunemaul Enforcer
Gor'marok the Ravager
Thistleshrub Dew Collector
Gnarled Thistleshrub
Thistleshrub Rootshaper
Tooga
Torta
Gimblethorn
Alchemist Pestlezugg
Sprinkle
Hazzali Swarmer
Homing Robot OOX-17/TN
Wastewander Scofflaw
Malton Droffers
Jes'rimon
Ogunaro
Oran Snakewrithe
Gilveradin Sunchaser
Smith Slagtree
Lard
Katoom the Angler
Huntsman Markhor
Saltwater Snapjaw
Gammerita
Vilebranch Kidnapper
Mystic Yayo'jin
Otho Moji'ko
Silvermane Stalker
Savage Owlbeast
Vilebranch Scalper
Vilebranch Soothsayer
Silvermane Howler
Highvale Scout
Highvale Outrunner
Highvale Ranger
Highvale Marksman
Rin'ji
Razorbeak Skylord
Primal Torntusk
Vilebranch Soul Eater
Vilebranch Berserker
Vilebranch Blood Drinker
Vilebranch Shadow Hunter
Elder Torntusk
Vilebranch Aman'zasi Guard
Vile Priestess Hexx
Hitah'ya the Keeper
Gorkas
Witherbark Broodguard
Homing Robot OOX-09/HL
Marauding Owlbeast
Vilebranch Ambusher
Chemist Cuely
Noxxion
Lord Vyletongue
Wandering Forest Walker
Zorbin Fandazzle
Ferocious Rage Scar
Rage Scar Yeti
Elder Rage Scar
Land Walker
Cliff Giant
Northspring Harpy
Northspring Roguefeather
Northspring Slayer
Northspring Windcaller
Edana of Hatetalon
Ravasaur
Ravasaur Hunter
Venomhide Ravasaur
Ravasaur Runner
Ravasaur Matriarch
Lar'Korwi Mate
Ravasaur Matriarchaw
Linken
Williden Marshal
J.D. Collie
Marshal
Gryfe
Sprogger
Negolash
Princess Poobah
King Mukla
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
Thal'trak Proudtusk
Dark Iron Geologist
Velarok Windblade
Hansel Heavyhands
Master Smith Burninate
Thorium
Grisha
Heavy War Golem
Tempered War Golem
Inferno Elemental
Blazing Elemental
Magma Elemental
Dark Iron Lookout
Dark Iron Steamsmith
Greater Lava Spider
Incendosaur
Dark Iron Taskmaster
Dark Iron Slaver
Overseer Maltorius
Dark Iron Watchman
Dark Iron Steelshifter
Dark Iron Kidnapper
Twilight Dark Shaman
Twilight Fire Guard
Twilight Geomancer
Twilight Idolater
Squire Maltrake
Dark Iron Sentry
Taskmaster Scrange
Lookout Captain Lolo Longstriker
Vahgruk
Black Broodling
Sha'ni Proudtusk
Krom'Grul
Innkeeper Shul'kar
Loh'atu
Haldarr Satyr
Haldarr Trickster
Haldarr Felsworn
Azshara
Kroum
Ag'tor Bloodfist
Jediga
Kim'jael
Blood Elf Defender
Magus Rimtori
Spitelash Myrmidon
Spitelash Enchantress
Spitelash Battlemaster
Grazle
Taronn Redfeather
Maybess Riverbreeze
Jaedenar Hound
Jaedenar Guardian
Jaedenar Adept
Jaedenar Cultist
Dreka'Sur
Winna Hazzard
Felwood
Brakkar
Deadwood Warrior
Deadwood Pathfinder
Deadwood Gardener
Overlord Ror
Jadefire Satyr
Entropic Beast
Entropic Horror
Angerclaw Grizzly
Felpaw Ravager
Warpwood Moss Flayer
Warpwood Shredder
Nafien
Donova Snowden
Winterfall Pathfinder
Winterfall Den Watcher
Winterfall Totemic
Felnok Steelspring
Izzy Coppergrab
Azzleby
Shardtooth Bear
Winterspring Owl
Yugrek
Un'Goro Crater
Hol'anyee Marshal
Spark Nilminer
Spraggle Frock
Shizzle
Un'Goro Stomper
Un'Goro Thunderer
Un'Goro Gorilla
Diemetradon
Young Diemetradon
Elder Diemetradon
Lar'korwi
Pterrordax
Frenzied Pterrordax
Krakle
Scorching Elemental
Living Blaze
Blazing Invader
Ringo
Karna Remtravel
A-Me 01
U'cha
Tyrant Devilsaur
Gregan Brewspewer
Miblon Snarltooth
Bluff Runner Windstrider
Tura
Ghede
Atal'alarion
Gasher
Hukku
Loro
Avatar of Hakkar
Jammal'an the Prophet
Morphaz
Shade of Eranikus
Trull Failbane
Jaedenar Enforcer
Jaedenar Darkweaver
Jaedenar Warlock
Jaedenar Legionnaire
Captured Arko'narin
Arko'narin
Corrupted Saber
Deadwood Den Watcher
Deadwood Avenger
Deadwood Shaman
Salfa
Ragged Owlbeast
Everlook
Innkeeper Vizzie
Umi Rumplesnicker
Storm Shadowhoof
Rogue Ice Thistle
Ice Thistle Yeti
Ice Thistle Patriarch
Ice Thistle Matriarch
Raging Owlbeast
Ursius
Witch Doctor Mau'ari
Gaeriyan
Brumeran
Moontouched Owlbeast
Gregor Greystone
Jessica Redpath
Jessir Moonbow
Eridan Bluewind
Angerclaw Bear
Angerclaw Mauler
Felpaw Wolf
Felpaw Scavenger
Rakaiah
Remains of Trey Lightforge
Moora
Salia
Shadow Lord Felidan
Toxic Horror
Irontree Stomper
Irontree Wanderer
Kernda
Meilosh
Winterfall Runner
Faustron
Splintertree
High Executor Derrington
Argent Officer Garush
Mickey Levine
Shadow Priestess Vandis
Cauldron Lord Bilemaw
Janice Felstone
Cauldron Lord Malvinious
Wandering Skeleton
Farmer Dalson
Chromie
Temporal Parasite
Apothecary Dithers
Skeletal Executioner
Skeletal Acolyte
Skeletal Warlord
Skeletal Sorcerer
Skeletal Flayer
Skeletal Terror
Cauldron Lord Razarch
Mulgris Deepriver
Diseased Wolf
Kirsta Deepshadow
Scarlet Mage
Scarlet Knight
Scarlet Medic
Scarlet Hunter
Huntsman Radley
Cavalier Durgen
Diseased Grizzly
Carrion Grub
Carrion Worm
Carrion Devourer
Plaguebat
Plaguehound Runt
Pamela Redpath
Ghost of the Past
Plaguehound
Carlin Redpath
Georgia
Diseased Flayer;Gibbering Ghoul;Cannibal Ghoul
Frenzied Plaguehound
Augustus the Touched
Crypt Robber
Mercutio Filthgorger
Zaeldarr the Outcast
Marlene Redpath
Martha Strain
Royal Overseer Bauhaus
Jeremiah Payson
Auctioneer Cain
Ralston Farnsley
Thersa Windsong
Andron Gant
Lady Sylvanas Windrunner
Infiltrator Hameya
Cauldron Lord Soulwrath
High Protector Lorik
Scarlet Executioner
Jabbering Ghoul
Rayne
Huntsman Leopold
Rohan the Assassin
Archmage Angela Dosantos
Korfax
Emperor Dagran Thaurissan
Winterspring Screecher
Frostsaber Pride Watcher
Frostsaber Huntress
Frostsaber Stalker
Frostsaber Cub
Frostsaber
Shy-Rotam
Berserk Owlbeast
Winterfall Shaman
Winterfall Ursa
High Chief Winterfall
Fledgling Chillwind
Chillwind Chimaera
Chillwind Ravager
Legacki
Moonglade
Kelek Skykeeper
Rumstag Proudstrider
Aquementas
Quixxil
Tar Beast
Tar Creeper
Tar Lord
Tar Lurker
Blazerunner
Layo Starstrike
Beetix Ficklespragg
Windcaller Proudhorn
Geologist Larksbane
Commander Mar'alith
Bor Wildmane
Dredge Stalker
Stonelash Scorpid
Sand Skitterer
Tortured Druid
Tortured Sentinel
Hive'Ashi Drone
Hive'Ashi Ambusher
Dredge Crusher
Stonelash Flayer
Stonelash Pincer
Rock Stalker
Rutgar Glyphshaper
Frankal Stonebridge
Hermit Ortell
Noggle Ficklespragg
Twilight Stonecaller
Twilight Avenger
Twilight Geolord
Twilight Flamereaver
Twilight Master
Twilight Overlord
Twilight Marauder
Twilight Keeper Havunth
Twilight Keeper Mayna
Twilight Keeper Exeter
Deathclasp
Vish Kozus
Un'Goro
Runk Windtamer
Umber
Rashona Straglash
Vehena
Silverpine
Hillsbrad
Camp T
Ol' Emma
Eastern Plaguelands
Sovik
Va'xug Firefure
Ashenvale Bear
Shadowhorn Stag
Eye of Kilrogg
Kaltunk
Mottled Boar
Ruzan
Duokna
Gornek
Frang
Shikrik
Hraug
Nartok
Vile Familiar
Hana'zua
Sarkoth
Zureetha Fargaze
Rwag
Kzan Thornslash
Norzsh
Galgar
Mai'ah
Jen'shan
Foreman Thazz'ril
Lazy Peon
Scorpid Worker
Canaga Earthcaller
Ken'jai
Felstalker
Yarrog Baneshadow
Spirit Healer
Gar'thok
Cook Torka
Furl Scornbrow
Krunn
Wuark
Dwukk
Turroc
Minor Manifestation of Earth
Ukor
Lar Prowltusk
Vel'rin Fang
Master Vornal
Master Gadrin
Pa'zula
K'waii
Trayexir
Un'Thuwa
Pygmy Surf Crawler
Surf Crawler
Makrura Shellhide
Makrura Clacker
Warlord Kolkanis
Pal'juh
Hai'zan
Ridgeshade Lurker
Ridgeshade Creeper
Ukorsbane
Brakk
Orgnil Soulscar
Gar'Thok
Kul Tiras Sailor
Kul Tiras Marine
Watch Commander Zalaphil
Lieutenant Benedict
Uhgar
Ghrawt
Razor Hill
Innkeeper Grosk
Tarshaw Jaggedscar
Swart
Dhugru Gorelust
Kitha
Thotar
Kaplak
Tai'jin
Grunt Kor'ja
Rawrk
Jark
Heglan Shadeeye
Bloodtalon Taillasher
Durotar Tiger
Bloodtalon Matriarch
Hexed Troll
Voodoo Troll
Zalazane
Razormane Quilboar
Razormane Scout
Razormane Dustrunner
Razormane Battleguard
Dire Mottled Boar
Armored Scorpid
Grimtak
Takrin Pathseeker
Misha Tor'kren
Rezlak
Fizzle Darkstorm
Imp Minion
Burning Blade Fanatic
Lightning Hide
Rhinag
Thatog
Borstan
Kamari
Kor'geld
Zendo'jian
Yelmak
Whuut
Migi
Thra
Nazgrel
Kor'ghan
Kargal Battlescar
Kranal Fiss
Dreadmaw Crocolisk
Telf Joolam
Venomtail Scorpid
Burning Blade Cultist
Margoz
Burning Blade Thug
Burning Blade Neophyte
Dustwind Savage
Dustwind Storm Witch
Charged Thunder Lizard Organ
Halikor
Burning Blade Apprentice
Gazz'uz
Kareth
Therzok
Ak'Zeloth
Deathguard Terrence
Austil de Mon
Ageron Kargal
Marion Call
Deathguard Dillinger
Ulag the Cleaver
Apothecary Johaan
Coleman Farthing
Dark Cleric Beryl
Cain Firesong
Rupert Boch
Innkeeper Renee
Deathguard Linnea
Hadric Harlson
Dark Enforcer
Bleeding Horror
Wandering Spirit
Louis Warren
Mennet Carkad
Carendin Halgar
Summoned Voidwalker
Lavinia Crowe
Josef Gregorian
Millie Gregorian
Thaddeus Webb
Malcomb Wynn
Baltus Fowler
Undertaker Mordo
Young Scavenger
Duskbat
Joshua Kien
Venya Marthand
Shadow Priest Sarvis
Novice Elreth
Isabella
Kayla Smithe
Maximillion
Archibald Kava
Dannal Stern
Rattlecage Skeleton
Mindless Zombie
Wretched Zombie
Dark Cleric Duesten
Aramis Hammerhand
Injured Deathguard
Ragged Scavenger
Mangy Duskbat
Deathguard Saltain
Executor Arren
David Trias
Walter Mason
Frightened Paladin
Young Night Web Spider
Webbed Forsaken
Night Web Spider
Scarlet Initiate
Scarlet Convert
Samuel Fipps
Meven Korgal
Calvin Montague
Deathguard Simmer
Gordo
Bowen Brisboise
Deathguard Bartholomew
Eleanor Shackleton
Executor Zygand
Mrs. Winters
Oliver Dwor
Shari Stilwell
Brill
William Pickman
Gretchen Dedmar
Gina Lang
Vance Undergloom
Deathguard Kristof
Shelene Rhobart
Deathguard Kel
Decrepit Darkhound
Rotting Dead
Ravaged Corpse
Scarlet Warrior
Bareth Dawnstone
Junior Apothecary Holland
Carolai Anise
Deathguard Burgess
Nurse Neela
Greater Duskbat
Vampiric Duskbat
Abigail Shiel
Rot Hide Graverobber
Rot Hide Mongrel
Maggot Eye
Rot Hide Gnoll
Vile Fin Puddlejumper
Vile Fin Minor Oracle
Vile Fin Muckdweller
Eliza Callen
Rattlecage Soldier
Cracked Skull Soldier
Darkeye Bonecaster
Devlin Agamand
Nissa Agamand
Thurman Agamand
Gregor Agamand
Yvette Farthing
Bethor Iceshard
Captain Perrine
Scarlet Zealot
Scarlet Missionary
Brom Killian
Sarah Killian
Basil Frye
Charles Seaton
Owen Thadd
Astor Hadren
Scarlet Friar
Captain Vachon
Vicious Night Web Spider
Captured Scarlet Zealot
Captured Mountaineer
Breton Samuels
Hilda the Breaker
Ephram Barbaro
Vile Fin Seer
Vile Fin Attacker
Ander Solliden
Jorin Croge
Danitha Morr
Tarnished Zealot
Tarnished Drudge
Rudolph Gelhardt
Shadowvale Lurcher
Shadowvale Mystic
Whispering Horror
Tanis Alderwood
Glix Xizzix
Father Lankester
Victor Ward
Deathguard Billmuth
Deathguard Falgan
Deathstalker Erland
Worg
Rane Yorick
Mottled Worg
Gorefang
Vile Vin Shredder
Vile Vin Tidehunter
Gwyn Farrow
Edwin Harly
Ferocious Grizzled Bear
Moonrage Whitescalp
Son of Arugal
Quinn Yorick
Giant Grizzled Bear
Old VIcejaw
Nightlash
Rot Hide Gladerunner
Rot Hide Mystic
Moss Stalker
Krethis Shadowspinner
Killian Sanatha
Krethis Shadowspi
Andrea Boynton
Alexandre Lefevre
Moonrage Glutton
Moonrage Darksoul
Ivar the Foul
Ravenclaw Slave
Grimson the Pale
Dalaran Apprentice
Gordon Wendham
Mary Edras
Doctor Martin Felben
Owen Thadd#211022
Grull Hawkwind
Chief Hawkwind
Plainstrider
Kawnie Softbreeze
Harutt Thunderhorn
Meela Dawnstrider
Greatmother Hawkwind
Marjak Keenblade
Mountain Cougar
Seer Graytongue
Brave Windfeather
Lanka Farshot
Gart Mistrunner
Seer Ravenfeather
Battleboar
Bristleback Quilboar
Bristleback Shaman
Chief Sharptusk Thornmantle
Antur Fallow
Kaga Wildhoof
Yaw Sharpmane
Ahab Wheathoof
Maur Raincaller
Ruul Eagletalon
Mahnott Roughwound
Kennah Hawkseye
Innkeeper Kauth
Bloodhoof Village
Baine Bloodhoof
Zarlman Two-Moons
Harken Windtotem
Krang Stonehoof
Novice Warrior
Mull Thunderhorn
Brave Wildrunner
Prairie Wolf
Adult Plainstrider
Wiry Swoop
Swoop
Kyle the Frenzied
Jhawna Oatwind
Vira Younghoof
Pyall Silentstride
Gennia Runetotem
Narm Skychaser
Morin Cloudstalker
Malah Longwind
Prairie Stalker
Flatland Cougar
Chakuyak
Palemane Tanner
Palemane Skinner
Palemane Poacher
Snagglespear
Perith Stormhoof
Moorat Longstride
Harant Ironbrace
Bael'dun Digger
Bael'dun Appraiser
Windfury Wind Witch
Windfury Harpy
Seer Wiserunner
Ghost Howl
Taloned Swoop
Lorekeeper Raintotem
Bristleback Interloper
Ancestral Spirit
Prairie Wolf Alpha
Elder Plainstrider
Skorn Whitecloud
Flatland Prowler
Galak Outrunner
Galak Centaur
Herak the Pillager
Venture Co. Worker
Venture Co. Supervisor
Supervisor Fizsprocket
Holt Thunderhorn
Ansekhwa
Eyahn Eagletalon
Cairne Bloodhoof
Great Bear Spirit
Bunthen Plainswind
Mooranta
Veren Tallstrider
Kaga Mistrunner
Windfury Sorceress
Windfury Matriarch
Arra'chea
Kah Mistrunner
Sewa Mistrunner
Lunaclaw
Lunaclaw Spirit
Kirge Sternhorn
Sergra Darkthorn
Darsok Swiftdagger
Apothecary Helbrim
Jahan Hawkwing
Gazrog
Uzzek
Thun'grim Firegaze
Zargh
Uthrok
Sunscale Lashtail
Sunscale Screecher
Greater Plainstrider
Fleeting Plainstrider
Razormane Water Seeker
Razormane Thornweaver
Razormane Hunter
Lizzarik
Razormane Geomancer
Razormane Defender
Kreenig Snarlsnout
Zhevra Runner
Minor Manifestation of Fire
Wrenix the Wretched
Ironzar
Brewmaster Drohn
Southsea Brigand
Southsea Cannoneer
Tazan
Baron Longshore
Ahanu
Barg
Regthar Deathgate
Kolkar Wrangler
Kolkar Stormer
Barak Kodobane
Savannah Prowler
Witchwing Harpy
Witchwing Roguefeather
Ornery Plainstrider
Vrang Wildgore
Savannah Patriarch
Walton
Corporal Adamore
Terry Longdrink
Tinkerer Sniggles
Ornery Plainstrideridneys
Sunscale Scytheclaw
Wizzlecrank's Shredder
Foreman Grills
Sludge Beast
Supervisor Lugwizzle
Venture Co. Mercenary
Venture Co. Drudger
Overseer Glibby
Venture Co. Enforcer
Venture Co. Overseer
Arnok
Shenthul
Zando'zan
Mankrik
Gur'ak
Echeyakee
Polly
Kolkar Bloodcharger
Kolkar Pack runner
Kolkar Marauder
Verog the Dervish
Beaten Corpse
Stormsnout
Lakota'mani
Hezrul Bloodmark
Warlord Krom'zar
Witchwing Slayer
Witchwing Ambusher
Makaba Flathoof
Grimtotem Ruffian
Grimtotem Mercenary
Grundig Darkcloud
Grimtotem Brute
Kaya Flathoof
Xen'Zilla
Deepmoss Creeper
Deepmoss Venomspitter
Veenix
Venture Co. Logger
Venture Co. Operator
Razormane Raider
Bristleback Water Seeker
Bristleback Thornweaver
Bristleback Geomancer
Zhevra Charger
Savannah Matriarch
Ishamuhale
Grazlix
Vexspindle
Bruuz
Gan'rul Bloodeye
Cazul
Zankaja
Thunderhead
Thunderhawk Hatchling
Thunderhawk Cloudscraper
Greater Thunderhawk
Kuruk
Clarice Foster
Tajarri
Great Cat Spirit
Avatar of Saeyleenan#272054
#11802
Etu Ragetotem
Serena Bloodfeather
Wenikee Boltbucket
Ken'zigla
Piznik
Windshear Vermin
Marukai
Muglash
Wrathtail Razortail
Wrathtail Wave Rider
Wrathtail Sorceress
Wrathtail Sea Witch
Wrathtail Priestess
Wrathtail Myrmidon
Lady Vespia
Vorsha the Lasher
Warsong Runner
Grunt Dogran
Summoned Succubus
Taskmaster Fizzule
Foreman Silixiz
Mutated Venture Co. Drone
Venture Co. Patroller
Venture Co. Lookout
Grand Foreman Puzik Gallywix
Deputy Willem
Marshal McBride
Eagan Peltskinner
Khelden Bremen
Milly Osworth
Brother Neals
Falkhaan Isenstrider
Marshal Dughan
William Pestle
Innkeeper Farley
Goldshire
Remy "Two Times"
"Auntie" Bernice Stonefield
Ma Stonefield
Billy Maclure
Maybell Maclure
Tommy Joe Stonefield
Gramma Stonefield
Guard Thomas
Supervisor Raelen
Sara Timberlain
Deputy Rainer
Marshal Haggard
Farmer Furlbrow
Farmer Saldean
Redridge Mountains
Smith Argus
Verner Osgood
Verna Furlbrow
Salma Saldean
Gryan Stoutmantle
Quartermaster Lewis
Sentinel Hill
Thor
Stormwind
Morgan Pestle
Osric Strang
Grimand Elmore
Monty
Ironforge
Rudra Amberstill
Senator Mehr Stonehallow
Foreman Stonebrow
Pilot Hammerfoot
Sten Stoutarm
Balir Frosthammer
Talin Keeneye
Grelin Whitebeard
Nori Pridedrift
Durnan Furcutter
Marryk Nurribit
Mountaineer Thalos
Hands Springsprocket
Senir Whitebeard
Ragnar Thunderbrew
Tannok Frosthammer
Thunderbrew Distillery
Tharek Blackstone
Pilot Bellowfiz
Pilot Stonegear
Beldin Steelgrill
Loslor Rudge
Hegnar Rumbleshot
Tundra MacGrann
Rejold Barleybrew
Marleth Barleybrew
Razzle Sprysprocket
Mountaineer Barleybrew
The Crossroads
Young Wolf
Brother Danil
Timber Wolf
Kobold Vermin
Kobold Worker
Defias Thug
Kobold Laborer
Garrick Padfoot
Zaldimar Wefhellt
Stonetusk Boar
Kobold Tunneler
Joshua Maclure
Kobold Miner
Goldtooth
Brog Hamfist
Murloc Streamrunner
Murloc
Young Forest Bear
Prowler
Defias Bandit
Princess
Black Dragon Whelp
Tarantula
Ariena Stormfeather
Captain Danuvin
Keldric Boucher
Jennea Cannon
Billibub Cogspinner
Deeprun Rat
Gearcutter Cogspinner
Gryth Thurden
Dink
Innkeeper Firebrew
Bailey Stonemantle
Vagash
Ice Claw Bear
Cook Ghilm
Kazan Mogosh
Rockjaw Skullthumper
Rockjaw Bonesnapper
Frast Dokner
Dank Drizzlecut
Rockjaw Ambusher
Ironforge Mountaineer
Scarred Crag Boar
Mangeclaw
Elder Black Bear
Forest Lurker
Mountaineer Cobbleflint
Captain Rugelfuss
Mountaineer Kadrell
Thelsamar
Thorgrum Borrelson
Ragged Young Wolf
Adlin Pridedrift
Rockjaw Trogg
Burly Rockjaw Trogg
Small Crag Boar
Frostmane Troll Whelp
Grik'nir the Cold
Rybrad Coldbank
Crag Boar
Juvenile Snow Leopard
Young Black Bear
Large Crag Boar
Magis Sparkmantle
Innkeeper Belm
Golorn Frostbeard
Young Wendigo
Wendigo
Keeg Gibn
Elder Crag Boar
Snow Leopard
Jarven Thunderbrew
Snow Tracker Wolf
Winter Wolf
Frostmane Headhunter
Frostmane Seer
Old Icebeard
Brock Stoneseeker
Golnir Bouldertoe
Senator Barin Redstone
#2425
Zevrost
Captain Grayson
Old Murk-Eye
Xanis Flameweaver
Chol'aruk the Ravener]],
  titles = [[
8=Un marché de voleur
27=Une leçon à apprendre
28=L'épreuve du lac
30=L'épreuve du lion de mer
103=Le gardien de la flamme
104=Menace sur la côte
216=Entre un roc et un Crin-de-Chardon
264=Jusqu'à ce que la mort nous sépare
354=Morts dans la famille
355=Parler à Sevren
356=Patrouille d'arrière-garde
358=Les Profanateurs
359=En mission pour les Réprouvés
360=Retourner voir le Magistrat
361=Une lettre perdue
362=Les moulins hantés
363=Réveil brutal
364=Les Déchus
365=Les champs du Chagrin
367=Une Peste nouvelle
368=Une Peste nouvelle
369=Une Peste nouvelle
370=En guerre avec la Croisade écarlate
371=En guerre avec la Croisade écarlate
374=Preuves de la mort
375=Le frisson de la mort
376=Les Maudits
380=Les grottes des Tisse-nuit
381=La Croisade écarlate
382=Le messager rouge
383=Informations décisives
398=On recherche: Œil-de-ver
404=Une tâche putride
405=La Liche prodigue
407=Les champs du Chagrin
421=Prouver votre valeur
422=La folie d'Arugal
423=La folie d'Arugal
424=La folie d'Arugal
425=Ivar l'Infect
426=La chute des moulins
427=En guerre avec la Croisade écarlate
429=Cœurs sauvages
430=Retour vers Quinn
435=Une escorte pour Erland
437=Le Champ des morts
438=Le bac délabré
439=Un indice vers les Poils-putrides
440=L'anneau ciselé
441=Raleigh et Undercity
445=Livraison dans la forêt des Pins argentés
447=Une recette mortelle
449=Le rapport des nécrotraqueurs
477=Frontières
478=Des cartes et des runes
481=L'analyse de Dalar
482=Les intentions de Dalaran
492=Une Peste nouvelle
530=La vengeance d'un mari
743=Le danger des Furies-des-vents
744=Préparation à la cérémonie
745=Partager la terre
746=Les fouilles des nains
747=La chasse commence
748=L'eau empoisonnée
749=La caravane ravagée
750=La chasse continue
751=La caravane ravagée
752=Une humble contribution
753=Une humble contribution
754=La purification de Sabot-d'hiver
755=Les rites de la Terre-Mère
756=Le totem de Corne-tonnerre
757=Le rite de force
758=Purification de Corne-tonnerre
759=Le Totem de Crin-sauvage
760=Purification de Crin-sauvage
761=Chasse aux rapaces
763=Les rites de la Terre-Mère
764=La KapitalRisk
765=Le superviseur Vibrouage
766=Mazzranache
767=Le Rite de vision
768=La chasse aux peaux
770=La cape griffée par les démons
771=Le Rite de vision
772=Le Rite de vision
773=Le Rite de sagesse
775=Voyage aux Pitons du Tonnerre
776=Les rites de la Terre-Mère
780=Les sangliers de guerre apprivoisés
781=L'attaque du camp Narache
784=Vaincre les traîtres
786=Déjouer l'agression des Kolkar
788=La dent tranchante
789=L'aiguillon du scorpide
790=Sarkoth
791=Assumer ses responsabilités
792=Les vils quasits
794=Le médaillon de la Lame-Ardente
804=Sarkoth
805=Faire un rapport au Village de Sen'jin
806=De sombres orages
808=Crâne de Minshina
809=Ak'Zeloth
812=Besoin d'un remède
813=La recherche de l'antidote
815=Des œufs pour l'omelette
816=L'égaré
817=Proie nécessaire
818=Un esprit parfaitement éduqué
819=Tonneau vide de Chen
821=Tonneau vide de Chen
823=Un rapport à Orgnil
825=Des épaves
826=Zalazane
827=Rocher du crâne
828=Margoz
829=Neeru Lamefeu
830=Les ordres de l'amiral
831=Les ordres de l'amiral
832=Ombres ardentes
833=Cimetière sacré
834=Des vents dans le désert
835=Des lignes sécurisées
837=Empiètement
840=Sous les drapeaux de la Horde
842=Conscription à la Croisée
844=La menace des trotteurs des plaines
845=Les zhévras
848=Spores fongiques
850=Les chefs des Kolkar
851=Verog le Derviche
852=Hezrul Marque-de-sang
853=L'apothicaire Zamah
854=Un voyage à la Croisée
855=Les bracelets de centaures
858=Contact
860=Sergra Sombreronce
861=Le chemin du chasseur
863=La fuite
865=Les cornes de raptors
867=Les harpies pillardes
868=La chasse aux œufs
869=Les raptors voleurs
870=Les Bassins oubliés
871=Stopper les attaques des hurans
872=La perturbation cesse
873=Isha Awak
874=Mahren Œil-des-cieux
875=Lieutenants harpies
876=Serena Plumesang
877=L'oasis stagnante
878=Tribus en guerre
880=Source de vie
881=Echeyakee
882=Ishamuhale
883=Lakota'mani
884=Owatanka
886=Les oasis des Tarides
887=Les flibustiers des Mers du sud
888=Course à la lentille
890=La livraison perdue
892=La livraison perdue
894=Samophlange
895=ON RECHERCHE : baron de Longrivage
896=La bonne fortune d'un mineur pauvre
899=Consumé par la haine
900=Samophlange
901=Samophlange
902=Samophlange
903=Les rôdeurs des Tarides
905=Les Faucheurs furieux
907=Les lézards-tonnerre enragés
913=Le cri du faucon-tonnerre
914=Les druides du Croc
924=La Graine démoniaque
926=Pierre de puissance imparfaite
959=Fuite de porto aux docks
962=Fleur de serpent
1013=Le Livre d'Ur
1058=Magie de la forêt de Jin'Zil
1060=Lettre à Jin'Zil
1061=Les esprits des Serres-Rocheuses
1062=Les invasions gobelines
1063=L'Ancienne
1064=L'aide des Réprouvés
1065=Un voyage vers Moulin-de-Tarren
1068=Les machines à déchiqueter
1069=Omelette à la mousse profonde
1090=Les ordres de Gerenzo
1092=Les ordres de Gerenzo
1093=Super-Découpeur 6000
1094=D'autres instructions
1095=D'autres instructions
1096=Gerenzo Wrenchwhistle
1131=Broie-l'acier
1221=Racines de Feuillebleue
1358=Un échantillon pour Helbrim
1359=Une livraison pour Zinge
1470=Lever le voile
1471=Le lien
1473=La créature du Vide
1478=Les invocations de Halgar
1483=Ziz Fizzik
1485=Les vils quasits
1486=Les peaux de déviants
1487=L'éradication des déviants
1489=Hamuul Totem-runique
1490=Nara Wildmane
1491=Les potions d'intelligence
1498=La voie de la défense
1499=Les vils quasits
1502=Thun'grim Mirefeu
1503=Acier forgé
1505=Le vétéran Uzzek
1507=La dévoreuse d'âmes
1508=Cazul l'aveugle
1509=Des nouvelles de Dogran
1510=Des nouvelles de Dogran
1511=Breuvage de Ken'zigla
1512=Le cadeau de l'amour
1513=Le lien
1515=La captivité de Dogran
1516=L'appel de la terre
1517=L'appel de la terre
1518=L'appel de la terre
1519=L'appel de la terre
1520=L'appel de la terre
1521=L'appel de la terre
1524=L'appel du feu
1525=L'appel du feu
1526=L'appel du feu
1527=L'appel du feu
1528=L'appel de l'eau
1529=L'appel de l'eau
1530=L'appel de l'eau
1535=L'appel de l'eau
1536=L'appel de l'eau
1656=Une tâche inachevée
1818=Parler à Dillinger
1819=Ulag le Fendeur
1820=Parler à Coleman
1823=Parler à Ruga
1858=La Main brisée
1881=Parler à Anastasia
1882=La ferme des Balnir
1885=Mennet Carkad
1886=Les nécrotraqueurs
1898=Les nécrotraqueurs
1899=Les nécrotraqueurs
1963=La Main brisée
1978=Les nécrotraqueurs
2161=Un Fardeau de Péon
2379=Zando'zan
2381=Piller les pilleurs
2382=Wrenix de Cabestan
2383=Parchemin simple
2458=Sous le couvert de la nuit
2460=Le Salut brisé
2478=Mission : Possible mais non probable
2479=L'aide d'Hinott
2841=Guerre des plates-formes
2842=L'ingénieur en chef Scooty
2983=L'appel du feu
2984=L'appel du feu
3065=Tablette simple
3082=Tablette gravée
3083=Tablette codée
3084=Tablette runique
3085=Tablette bénie
3086=Tablette glyphée
3087=Parchemin gravé
3088=Parchemin codé
3089=Parchemin runique
3090=Parchemin contaminé
3091=Note simple
3092=Note gravée
3093=Note runique
3094=Note verdoyante
3095=Parchemin simple
3096=Parchemin codé
3097=Parchemin béni
3098=Parchemin glyphé
3099=Rouleau contaminé
3221=Parler à Renferrel
3261=Jorn Œil-des-cieux
3281=Argent volé
3301=Mura Runetotem
3369=Au coeur des cauchemars
3376=La fin de Brochaigu !
3513=Le Parchemin runique
3901=Faites cliqueter les thorax !
3902=La chasse aux trésors
3921=Wenikee Bakaboulon
4021=La contre-attaque !
4402=Surprise aux pommes de cactus de Galgar
4641=Votre place en ce monde
4921=Disparition au combat
5041=Ravitaillement pour la Croisée
5052=Joyaux de sang d'Agamaggan
5441=Les péons paresseux
5481=La tâche de Gordo
5482=Herbe maléfique
5642=Garde de l'ombre
5644=Peste dévorante
5648=Vêtements de la spiritualité
5649=Au service de la spiritualité
5650=Vêtements des ténèbres
5651=Au service des ténèbres
5652=Le maléfice de faiblesse
5654=Le maléfice de faiblesse
5658=Toucher de faiblesse
5660=Toucher de faiblesse
5722=À la recherche de la sacoche perdue
5723=Tester la force de l'ennemi
5724=Rapporter la sacoche perdue
5725=Le pouvoir de détruire
5726=Ennemis cachés
5727=Ennemis cachés
5728=Ennemis cachés
5729=Ennemis cachés
5730=Ennemis cachés
5761=Tuer la bête
5922=Reflet-de-Lune
5928=Écouter l'appel
5930=L'esprit du Grand ours
5932=Retour vers les Pitons du Tonnerre
6002=Corps et cœur
6061=Dompter la bête
6062=Dompter la bête
6081=Entraîner la bête
6082=Dompter la bête
6083=Dompter la bête
6087=Dompter la bête
6088=Dompter la bête
6089=Entraîner la bête
6284=Arachnophobie
6301=Cycle de la renaissance
6321=Approvisionner le Sépulcre
6322=Michael Garrett
6323=Voyage vers Fossoyeuse
6361=Un tas de peaux
6362=Voyage vers les Pitons-du-Tonnerre
6363=Tal, le maître des coursiers du vent
6364=Retourner vers Jahan
6365=De la viande pour Orgrimmar
6382=La Chasse d'Orneval
6384=Trajet vers Orgrimmar
6385=Doras, le maître des coursiers du vent
6386=Retour à la Croisée
6393=Guerre élémentaire
6394=La pioche de Thazz'ril
6395=La dernière volonté de Marla
6401=Kaya est en vie
6442=Des nagas sur la grève de Zoram
6461=Suceurs de sang
6462=Charme troll
6523=Protéger Kaya
6541=Rapport à Kadrak
6544=L'assaut de Torek
6548=Vengez mon village !
6562=Problèmes dans les profondeurs
6629=Tuer Grundig Noir-nuage
6641=Vorsha la Flagellante
6981=L'Éclat luminescent
76156=La traque de la Terre-Mère
76160=La traque de la Terre-Mère
76240=La traque de la Terre-Mère
79007=… et cette note que vous avez trouvée
79095=L’Abécédaire métaphysique de l’apothicaire
86784=Bâtons et ossements
90902=Redécouverte de la Lumière
91208=L'acceptation
91209=Poursuivre votre entraînement
91282=Un second foyer
91285=Des Murlocs à nos portes
91294=En patrouille
91316=Procéder aux réparations
91317=Les ternis
91920=Yeux sauvages
91921=Retour vers Quinn (encore une fois)
92401=Une requête effrayée
92421=Justice de la Lumière
92422=Le Courroux de Rath'mael
92460=Il est temps de grandir
92461=Équilibre et harmonie
92462=Enquête sur l’infestation
92463=La reine mouche-cirrus
92464=Agitation élémentaire
92465=Des agitateurs, des provocateurs, des animaux
92466=L'appel de la terre
92467=L'appel de la terre
92468=L'appel de la terre
92469=Retour auprès de Rorian
92470=Matriarche ignoble
92471=Aetheen des Trombes -- Unlocks at 4
92472=La prochaine étape
92473=Intrusion agressive
92474=Tomber avec panache
92481=Élève des arcanes
92482=La voie de la chasse
92483=Un foyer dans les ombres
92484=S’ouvrir aux éléments
92485=Élève de la nature
92514=Bienvenue à Shen’dar !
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
92579=Vers Valanaar
92595=Les Sculpte-vents
92598=Le don de vue céleste
92679=La dîme du sang
92682=Rendez-vous utile
92683=Poussière de voltemouche
92684=Trotteurs gloutons
92685=Les collines ont des yeux
92698=Quelle est ma tâche ?
92700=La grande oracle des cieux
92703=Apporter la nouvelle
92706=ON RECHERCHE : Bruuz
92708=Une grande aventure
93036=L’infiltration de la secte
93159=L’étrange ermite
93160=Les richesses de la forêt
93165=La miséricorde tombe dans l’oreille d’un sourd
93172=Libérez les creux
93317=La saison des crabes
93318=AVIS DE RECHERCHE : Vulgara l’Insatiable
93319=Les pierres de vent chapardées
93552=Collecte de pierres de vent
93735=The Roué Assemblage 1
93736=Esprits indésirables
93737=The Roué Assemblage 2
93738=L’assemblage brisé
93791=Parler à Belann
93797=La brise dans les branches
93926=Le guet occidental
93927=Une dernière demande
93948=Livraison de chevalière
93949=Les insectes ont des oreilles
93951=Sa plus belle plume
94003=Le Rempart de Briseciel
94006=The Great Ursera Esprit
94013=Dompter la bête
94050=Entraîner la bête
94411=Des mages perturbateurs
94414=Les ancres de Zéphras
94427=Une leçon de divinité
94434=Une leçon de divinité
94435=Une leçon de divinité
94436=Une leçon de divinité
94438=Une leçon de divinité
94440=Une leçon de divinité
94441=Une leçon de divinité
94484=Un silence angoissant
94485=Les larmes de la Dame
94486=Des plumes pour le bandage
94487=Indignes même dans la mort
94488=Ces liens qui nous entravent
94489=La douleur de la trahison
94490=Ripped Missive
94491=Le sort des druides
94638=Force et clémence
94896=Un coup de main pour les réfugiés
94897=Le sort de l’être aimé
94911=Enfant de la nature
94913=Reflet-de-Lune
94978=Dompter la bête
94979=Dompter la bête
95204=Crest of Lordaeron
95216=La Peste nouvelle
95314=Cet élixir vert d’Ombreval
95328=Résidu d’horreur murmurante
95350=Bienvenue sur Azeroth
95494=Fierté meurtrie et peaux de lion
95495=L’ermite tanneur
95507=Le gibier de Vrang
95508=Des invités indésirables
95621=Des problèmes dans la vallée
95774=Son nom est Olgra
95803=Un gage de bonne volonté
95805=Grâce d’An’she et Mu’sha
96101=Les grands espaces sauvages
96130=Chakuyak
96604=Les grands espaces sauvages
96605=Les grands espaces sauvages
96607=Les grands espaces sauvages
96638=L'aventurier
96646=Introduction au camping : la cuisine
96652=L'aventurier
96655=Introduction au camping : la cuisine
96656=L'aventurier
96658=Introduction au camping : la cuisine
96659=L'aventurier
96661=Introduction au camping : la cuisine
96821=Toutes pattes dehors
96822=Pour l'honneur
96825=Ces fruits pourraient se défendre
96873=Une douleur dans la nuque
96876=Le sac perdu d’Ukor
96877=Le sabot d’Halikor
96895=L’émissaire de l’Aube d’argent
96896=Une juste cause
96897=Le Culte des damnés
96898=Les vestiges de la guerre
96899=La forteresse de Bandarion
97003=Chol’aruk le Vorace
97223=La matriarche griffesang
97225=Idoles de Loa oubliées
97242=Le mélange de Yelmak
97243=L'appel du feu
97244=L'appel du feu
97245=L'appel du feu
97246=En souffrance de pitance
97249=Son plat préféré
97253=Foire à la ferraille
97257=L'appel du feu
97275=Droit au Whuut
97279=Armes égarées
97281=Une tempête en approche
97282=Un potentiel houleux
97288=Tourment interminable
97289=Tourment interminable
97290=Tourment interminable
97291=Tourment interminable
97292=Tourment interminable
97326=Ameublement rocheux
97558=Des peaux pour les Réprouvés
97891=Livraison de potion express
97963=Introduction au camping : l’alchimie
97964=Introduction au camping : la forge
97965=Introduction au camping : les premiers soins
97967=Introduction au camping : la pêche
97968=Introduction au camping : l'herboristerie
97969=Introduction au camping : le travail du cuir
97970=Introduction au camping : le minage
97971=Introduction au camping : le dépeçage
97973=Introduction au camping : la couture
98024=Un voyage à la Croisée
98251=Jamais Coming Retour
98252=A Ediv Chemin
98285=Introduction au camping : l’ingénierie
98286=Introduction au camping : l’enchantement
98340=Esprit du Grand félin
98341=L’esprit du Grand félin du vent
98342=Esprit du Grand félin
98362=Les Pitons-du-Tonnerre
98389=Une lumière dans les ténèbres
98404=L’esprit du Grand félin du vent
98405=Esprit du Grand félin
98424=Les notes de Vibrouage
98430=Les longues-marches
98512=Les assassins al’aketh
98545=La lettre de Leonid
98575=Corrupted Tablette
98576=Parchemin glyphé
98601=Un chemin tortueux
98738=Bénédiction de l’esprit du Grand félin du vent
98739=Blessings of the Esprit du Grand f??lin
99048=Une main en moins
99049=Une menace venue d’en bas
99079=Longue-marche Malah
99080=Qu’ils disparaissent
99081=De sombres nouvelles
99082=Le grand chef
99101=Un adversaire ancien
99108=Combat d’entraînement
99123=Perdue dans les ombres
99134=Discipline
99141=Patience
99142=Herbes sépulcrales
99144=Demande d'asile
99152=L’ombre sous le val
99153=Celui qui s’échappa
99411=Kyle a disparu !]],
  sections = {
    { "F", "01-09 Zephras Isle", 1, 9, "09-13 Zephras Isle", "", [[
g2521,42.8,23.4,;a92460;n1
g2521,42.1,23.5,;t92460;n2;a92461
g2521,43.4,24.8,;a92462;n3
?!SHAMAN;#l;#h;#WL1;g2521,44.2,26,40;g2521,45.2,25.9,40;g2521,46.1,25.3,40;g2521,46.8,27.8,40;g2521,45.3,28.4,40;g2521,43.8,28.4,40;g2521,42.9,27.5,40
?SHAMAN;#l;#h;#WL2;g2521,44.2,26,40;g2521,45.2,25.9,40;g2521,46.1,25.3,40;g2521,46.8,27.8,40;g2521,45.3,28.4,40;g2521,43.8,28.4,40;g2521,42.9,27.5,40
#o;#W+;c92461,1;m4
c92462,1;m5
#LL1;c92461,1;m4
?SHAMAN;#LL2;x2,480,
g2521,43.4,24.8,;t92462;a92463;n3
?WARRIOR;M{0.0010;x{1,0,1;r5242;g2521,43.7,24.1,;r6673;n6
g2521,43.5,24.3,20;g2521,43.8,24.1,10;g2521,43.8,24.4,5;g2521,43.7,24.2,5;g2521,43.8,24.1,5;g2521,43.8,24.3,5;g2521,43.7,24.2,5;g2521,43.8,24.2,5;g2521,43.8,24.3,8;g2521,43.8,24.1,;a94414;n7
g2521,43.8,24.1,;c94414,1;n7
g2521,43.8,24.1,;t94414;n7
?Skyborne;g2521,43.6,24.1,;a92474;n8
?Skyborne;#o;#LL3;#W+;t92461;t1;n2
?Skyborne;#WL3;g2521,42.1,23.5,;c92474,1
?Skyborne;#QL3;g2521,42.1,23.5,;t92461;t1;n2;a92464;a92481<MAGE;a92483<ROGUE;a92482<HUNTER;a92484<SHAMAN;a92532<WARRIOR;a92485<DRUID
?Skyborne;qc92474;g2521,42.1,23.5,;n2;t92474
?!Skyborne;g2521,42.1,23.5,;t92461;t1;n2;a92464;a92483<ROGUE;a92482<HUNTER;a92484<SHAMAN;a92532<WARRIOR;a92485<DRUID
?DRUID;g2521,41.7,23.3,;t92485;n9
?DRUID;M{0.0010;x{1,0,1;g2521,41.7,23.3,;r1126;n9
?SHAMAN;g2521,42.8,23.6,;n10;t92484;a92466
?SHAMAN;M{0.0010;x{1,0,1;g2521,42.8,23.6,;r8017;n10
?HUNTER;g2521,42.5,23.7,;t92482;n11
g2521,42.6,24.4,;a92598;n12
?!WARRIOR !ROGUE;i159,{20<MAGE/SHAMAN/PRIEST/WARLOCK/PALADIN;S16635,1;qn93552;qa93552;g2521,42.7,24.5,;V;o159,20,<!HUNTER !SHAMAN;n13
g2521,43.4,24,;a93552;n14
#W+;g2521,43.5,23.8,7;c93552,1
?ROGUE/WARRIOR;#o;e<HUNTER/WARRIOR;e<ROGUE;S16635,1;qo92464;g2521,43.4,23.5,;o1194,1,<HUNTER/WARRIOR;o2131,1,<ROGUE;V;n15
?SHAMAN;#o;#W+;c93552,1
?SHAMAN;g2521,47.3,21.9,;t92464;a92465;n16
?SHAMAN;#o;#W+;c92465,1;m17;c92465,2;m18
?SHAMAN;g2521,48.4,20.4,;c92598,1
?SHAMAN;#o;#W+;c93552,1
?SHAMAN;#l;g2521,46.9,17.7,30;g2521,47.2,19,30;g2521,48.3,19.1,50;g2521,47.5,21.1,35;g2521,46.7,20.5,35;g2521,49,20.9,40;g2521,47.4,21.1,30;g2521,45.8,19.1,40;g2521,47.2,23.6,30;g2521,46.6,24.6,30;c92465,1;m17;c92465,2;m18;c92466,1
?SHAMAN;g2521,47.3,21.9,;t92465;a92469;n16
?SHAMAN;#W+;S16622,1;h;H}0
?SHAMAN;g2521,42.8,23.6,;t92466;a92467;n10
#W+;g2521,43.8,25.4,20;g2521,44.2,25,20;g2521,44.3,27.3,25;g2521,45.3,29.1,30;g2521,46.8,28,30;g2521,48.1,29.3,30;c93552,1
g2521,48.4,28.4,;c92463,1;m19
?SHAMAN;g2521,47.2,25.2,25;g2521,48.8,25.9,30;g2521,49.7,23.8,;t92467;a92468;n20;U6635
?SHAMAN;qc93552;g2521,49.3,23.2,15;g2521,48.9,21.5,;s16635
?SHAMAN;qc93552;S16635,1;g2521,41.1,22.3,;k;n21
?SHAMAN;#l;g2521,48.3,25.7,20;g2521,47.2,23.5,20;g2521,46.9,20.9,20;g2521,44.2,22.3,20;g2521,42.8,22.3,20;g2521,43.5,23.8,20;g2521,43.8,25.4,20;c93552,1
?!SHAMAN;#o;#W+;g2521,47.4,26.4,30;g2521,46.6,24.6,30;g2521,48.3,25.7,30;g2521,47.2,23.6,30;c93552,1
?!SHAMAN;g2521,47.3,21.9,;t92464;a92465;n16
?!SHAMAN;#o;#WL4;c93552,1
?!SHAMAN;#o;#WL4;c92465,1;m17;c92465,2;m18
?!SHAMAN;#LL4;g2521,48.4,20.4,;c92598,1
?!SHAMAN;#l;#h;#WL5;g2521,46.9,17.7,30;g2521,47.2,19,30;g2521,48.3,19.1,50;g2521,47.5,21.1,35;g2521,46.7,20.5,35;g2521,49,20.9,40;g2521,47.4,21.1,30;g2521,45.8,19.1,40;g2521,47.2,23.6,30;g2521,46.6,24.6,30
?!SHAMAN;#o;#W+;c93552,1
?!SHAMAN;c92465,1;m17;c92465,2;m18;c92466,1<SHAMAN
?!SHAMAN;c93552,1
?!SHAMAN;#LL5;x3,300,
?!SHAMAN;g2521,47.3,21.9,;t92465;a92469;n16
?!SHAMAN;#W+;h;H}0
?!SHAMAN;#o;#LL6;#W+;g2521,43.9,22.3,40;t93552;n14
?!SHAMAN;#h;#WL6;g2521,43.4,24,60
#QL6;g2521,43.4,24,;t93552;n14
?ROGUE;g2521,43.7,24.3,;t92483;n22
?WARRIOR;M{0.02;r6546;r6178;x{4,0,1;qo92469;g2521,43.7,24.1,;r100;r772;n6
?WARRIOR;x{4,0,1;g2521,43.7,24.1,;t92532;n6
g2521,43.4,24.8,;t92463;t3;n3
#WL7;i247840,1;r2575;U247840
#WL7;i247841,1;r2366;U247841
#WL7;i247846,1;r8613;U247846
?WARRIOR;M{0.02;r6546;r6178;x{4,0,1;qo92469;g2521,43.7,24.1,;r100;r772;n6
?WARRIOR;g2521,43.7,24.1,;t92532;n6
?HUNTER;M{0.02;x{4,0,1;g2521,42.5,23.7,;r13163;r1978;n11
#LL7;g2521,42.1,23.5,;t92469;t1;a92471;n2
?Skyborne;qc92474;g2521,42.1,23.5,;n2;t92474
?DRUID;M{0.02;x{4,0,1;g2521,41.7,23.3,;r8921;r774;n9
g2521,42.8,23.6,;t92471;a92470;n23
?SHAMAN;g2521,42.8,23.6,;t92468;n10
?SHAMAN;M{0.01;x{4,0,1;g2521,42.8,23.6,;r8042;n10
g2521,42.6,24.4,;t92598;n12
#o;#LL8;#WL9;a92473;n24
#WL8;r2366;g2521,42.8,24.5,;o277113,1,;n13
#WL8;r2575;g2521,42.8,24.5,;o2901,1,;o277115,1,;n13
#WL8;r8613;g2521,42.8,24.5,;o7005,1,;o277114,1,;n13
#LL9;#WL8;g2521,42.8,24.5,;V;o2512,1200,<HUNTER;o159,20,<DRUID/MAGE/PRIEST/WARLOCK/PALADIN
#QL8;g2521,42.4,25.1,;a92473;n24
#o;#WL10;r2366
#o;#WL10;r2656
#o;#WL10;r8613
#l;#LL10;g2521,41,25.7,30;g2521,40.4,26.9,30;g2521,39.7,27,30;g2521,37.2,29.7,40;g2521,38.2,27.8,30;g2521,37.7,26.3,30;g2521,38.4,27.4,30;c92473,1;m25
#o;#W+;c92470,1;m26
g2521,37.5,25.6,30;g2521,37.4,24.6,30;g2521,35.9,23.3,10;g2521,35.6,26.1,;c92470,2;m27
#l;g2521,36.2,25,30;g2521,36.4,23.8,30;g2521,37.3,24.3,30;g2521,36.9,24.5,30;g2521,37.3,25.1,30;g2521,38.1,27.7,30;g2521,37.7,29.5,30;g2521,40.8,26.6,30;c92470,1;m26
#l;qc92470;S16673,1;g2521,36.5,23.7,30;g2521,35.9,23.8,30;g2521,35.7,25.7,30;s16635;n21
#o;#LL11;#W+;S16635,1;qc92470;t92470<WARRIOR/PALADIN;t1<WARRIOR/PALADIN;t92470<DRUID/SHAMAN/PRIEST/WARLOCK;t2<DRUID/SHAMAN/PRIEST/WARLOCK;t92470<MAGE;t3<MAGE;t92470<ROGUE;t4<ROGUE;t92470<HUNTER;t1<HUNTER
#WL11;S16635,1;qc92470;g2521,41.1,22.3,;k;n21
#QL11;g2521,42.8,23.6,;t92470<WARRIOR/PALADIN;t1<WARRIOR/PALADIN;t92470<DRUID/SHAMAN/PRIEST/WARLOCK;t2<DRUID/SHAMAN/PRIEST/WARLOCK;t92470<MAGE;t3<MAGE;t92470<ROGUE;t4<ROGUE;t92470<HUNTER;t1<HUNTER;a92472;a96638;n23
#o;#LL12;#W+;t92473;t1;n24
#WL12;g2521,42.8,24.5,;V
#QL12;g2521,42.4,25.1,;t92473;t1;n24
#o;#LL13;#W+;a92544;n28;U258882<WARRIOR/PALADIN;U257282<DRUID/SHAMAN/PRIEST/WARLOCK;U257283<MAGE;U257276<ROGUE;U258882<HUNTER
#WL13;g2521,38.3,30.2,100
#QL13;g2521,38.3,30.2,;a92544;n28
#o;#W+;c92544,1;m29;c92544,2;m30
#o;#LL14;#W+;g2521,37,32.9,20;c92544,3;m31
#WL14;g2521,36,33.5,50
#QL14;g2521,36,33.5,;c92544,3;m31
qo92544;g2521,35.9,33.6,
#l;#h;#WL15;g2521,35.3,34.2,30;g2521,36.3,31.6,40;g2521,37.3,32.9,40;g2521,37.2,34.7,40;g2521,38.1,35,40
#l;g2521,35.3,34.2,30;g2521,36.3,31.6,40;g2521,37.3,32.9,40;g2521,37.2,34.7,40;g2521,38.1,35,40;c92544,1;m29;c92544,2;m30
#LL15;x5,1740,
g2521,38.3,30.2,;t92544;n28
#h;#WL16;U255663
#h;#LL17;#WL18;qo92472;t92472;n32
#WL17;o5469,8,;o6889,3,;m33
?!ROGUE !WARRIOR;#LL18;#WL17;g2521,44.7,45.5,;V
?ROGUE/WARRIOR;#LL18;#WL17;g2521,44.7,45.2,10;g2521,44.8,45,;V;n34
#QL17;qo92472;g2521,45.7,45.5,;t92472;n32
g2521,45.7,45.5,;a92514;n32
?MAGE;M{0.02;x{6,0,1;g2521,45.1,45.9,;r143;r2136;n35
g2521,43.5,44.8,;c92514,1;a92595;n36
g2521,43.5,44.8,;c92595,1;n36
g2521,43.5,44.8,;t92595;a94411;n36
?SHAMAN;M{0.01;x{6,0,1;g2521,43.5,44.9,;R;n37
g2521,43,43.2,;c92514,2;n38
S16624,1;g2521,43,43.2,;B39;b16624;n38
?ROGUE;M{0.02;r1777;x{6,0,1;g2521,43.2,43.3,;r1757;r1776;n40
?ROGUE;M{0.01;x{6,0,1;g2521,43.2,43.3,;r1757;n40
?WARRIOR;M{0.01;x{6,0,1;g2521,45,45.1,;r3127;n41
?DRUID;M{0.02;x{6,0,1;g2521,45.1,45.3,25;g2521,45.2,44.2,;r467;r5177;n42
?HUNTER;M{0.02;x{6,0,1;g2521,45.1,45.3,25;g2521,45.3,44.2,;r3044;r1130;n43
g2521,45.7,45.5,;t92514;a92517;n32
?WARRIOR;M{0.01;x{6,0,1;g2521,45,45.1,;r3127;n41
?HUNTER;M{0.02;x{6,0,1;g2521,45.3,44.2,;r3044;r1130;n43
?DRUID;M{0.02;x{6,0,1;g2521,45.2,44.2,;r467;r5177;n42
?MAGE;M{0.02;x{6,0,1;g2521,45.1,45.9,;r143;r2136;n35
?DRUID/PRIEST/WARLOCK/MAGE;M{0.0125;qn93319,92516;qa93319;qa92516;S16624,1;g2521,44.7,45.5,;o1179,5,
g2521,44.5,45,;a93319;a92516;n44
g2521,44.7,44.5,;a92515;n45
g2521,44.9,44.2,;a93951;n46
?SHAMAN;#o;M{0.0504;qo92517;qC92517;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n47
?HUNTER;#o;M{0.0285;e;qo92517;qC92517;S16624,1;g2521,44.8,44.2,;o2506,1,;n47
?WARRIOR/PALADIN;#o;M{0.0701;e;qo92517;qC92517;S16624,1;g2521,44.8,44.2,;o2493,1,;n47
?ROGUE;#o;M{0.0536;e;qo92517;qC92517;S16624,1;g2521,44.8,44.2,;o2488,1,;n47
g2521,43.9,43.8,;a92553;n48
qc92553;qo92517;qC92517;S16624,1;g2521,43.9,43.8,;t92553;n48
M{0.01;qd92553;qo92517;qC92517;i6889,1;S16624,1;g2521,43.9,43.8,;r2550;n48
qd92553;qo92517;qC92517;r2550;i6889,1;S16624,1;g2521,43.9,43.9,
qo92553;qC92553;qo92517;qC92517;r2550;i6888,{1;i6889,1;S16624,1;g2521,43.9,43.9,
qo92553;qC92553;qo92517;qC92517;i6889,}3;r2550;S16624,1;g2521,43.9,43.9,
?ROGUE;M{0.02;r1777;x{6,0,1;g2521,43.2,43.3,;r1757;r1776;n40
?ROGUE;M{0.01;x{6,0,1;g2521,43.2,43.3,;r1757;n40
#o;#WL19;c92515,1;m49
#o;#WL19;c92553,2;c92553,1;m33
#l;g2521,46.1,39.8,25;g2521,46.9,38.8,25;g2521,46.4,37.9,25;g2521,45.8,39.3,25;c94411,1;m50
qo92517;qC92517;g2521,46.6,38.1,
#o;#WL20;c92517,1;c93319,1;m51
#o;#LL19;#W+;c92517,2;m52
#WL19;g2521,48.8,36.4,10;g2521,49.4,35.8,15;g2521,49.5,34.3,70
#LL20;#QL19;g2521,49.8,36,20;g2521,50,35.2,20;g2521,49.6,34.3,20;g2521,50.4,33.5,30;g2521,50.7,34.2,;c92517,2;m52
#o;#WL21;c92553,2;c92553,1;m33
#o;#WL21;c92515,1;m49
#l;#LL21;g2521,50.3,33.4,25;g2521,49.7,34,25;g2521,49.6,34.7,25;g2521,49.9,35.2,25;g2521,49.8,36,25;g2521,49.3,35.9,25;g2521,48.8,36.5,25;g2521,49.4,38.7,40;g2521,48,38.4,40;g2521,47.8,36.2,40;g2521,48.9,36.4,40;c92517,1;c93319,1;m51
#o;#WL22;c92553,2;c92553,1;m33
#o;#WL22;c92515,1;m49
#LL22;qc94411;g2521,43.9,43.9,;V;o2678,5,;n48
g2521,43.9,43.8,;r2550;n48
qc92553;qc94411;S16624,1;g2521,43.9,43.8,;t92553;n48
qd92553;qc94411;r2550;i6889,1;g2521,43.9,43.9,
qo92553;qC92553;qc94411;r2550;i6888,{1;i6889,1;S16624,1;g2521,43.9,43.9,
qo92553;qC92553;qc94411;i6889,}3;r2550;S16624,1;g2521,43.9,43.9,
?ROGUE;M{0.02;r1777;x{6,0,1;g2521,43.2,43.3,;r1757;r1776;n40
?HUNTER;#o;M{0.0285;qo96638;e;S16624,1;g2521,44.8,44.2,;o2506,1,;n47
?WARRIOR/PALADIN;#o;M{0.0701;e;qo96638;S16624,1;g2521,44.8,44.2,;o2493,1,;n47
?ROGUE;#o;M{0.0536;e;qo96638;S16624,1;g2521,44.8,44.2,;o2488,1,;n47
?SHAMAN;#o;M{0.0504;qo96638;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n47
?ROGUE/WARRIOR/PALADIN/SHAMAN;#o;i2835,1;g2521,44.9,44.4,;r2018;n53
?ROGUE/WARRIOR/PALADIN/SHAMAN;#o;#W+;i2835,1;r2018
?ROGUE/WARRIOR/PALADIN/SHAMAN;#o;#WL23;r2018
g2521,44.5,45,;n44;t93319
?SHAMAN;#o;M{0.0504;qo96638;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n47
S16624,1;qo96638;g2521,44.7,45.5,;V;o2946,1,<ROGUE/WARRIOR;n54
?WARRIOR;M{0.01;x{6,0,1;g2521,45,45.1,;r3127;n41
?HUNTER;M{0.02;x{6,0,1;g2521,45.3,44.2,;r3044;r1130;n43
?DRUID;M{0.02;x{6,0,1;g2521,45.2,44.2,;r467;r5177;n42
?MAGE;M{0.03;x{6,0,1;g2521,45.1,45.9,;r143;r2136;r1296017;n35
g2521,43.5,44.8,;t94411;n36
?SHAMAN;M{0.01;x{6,0,1;g2521,43.5,44.9,;R;n37
g2521,43.4,45.9,;a93318;n55
g2521,43.1,46.3,;i2589,5;M{0.01;r3273;n56
?ROGUE/WARRIOR;g2521,43.1,46.3,;M{0.01;r3273;n56
#LL23;g2521,41.7,44.8,;t96638;n57;a96101
g2521,41.7,44.8,;c96101,1
r3273;i2589,1;c96101,2
c96101,2
c96101,2
r3273;i2589,1;c96101,2
c96101,2
g2521,41.7,44.8,;t96101;n57
S16624,1;r2575;g2521,41.7,44.8,;a97970;n57
S16624,1;r8613;g2521,41.7,44.8,;a97971;n57
S16624,1;g2521,41.7,44.8,;a96646;n57
S16624,1;r2366;g2521,41.7,44.8,;a97968;n57
S16624,1;r3273;g2521,41.7,44.8,;a97965;n57
S16624,1;r7620;g2521,41.7,44.8,;a97967;n57
S16624,1;r2259;g2521,41.7,44.8,;a97963;n57
S16624,1;r2018;g2521,41.7,44.8,;a97964;n57
S16624,1;r3908;g2521,41.7,44.8,;a97973;n57
S16624,1;r7411;g2521,41.7,44.8,;a98286;n57
r2108;S16624,1;g2521,41.7,44.8,;a97969;n57
#o;#WL24;c92515,1;m49
#o;#WL24;c92553,2;c92553,1;m33
qo92516;qC92516;S16623,1;g2521,36.4,50.9,
#l;#h;#WL24;g2521,36.4,50.9,40;g2521,35.2,51.1,35;g2521,34.1,51.6,45;g2521,34.5,52.8,45;g2521,35.1,54.1,38;g2521,35.9,53,40;g2521,36,54.3,40;g2521,35.7,55.6,40;g2521,35.6,57.3,30;g2521,34.6,57.1,35;g2521,35.5,58.1,40;g2521,36.6,58.6,40;g2521,37.1,56.6,40;g2521,38.6,56.9,40;g2521,39.9,57.6,40;g2521,39.1,55.9,40;g2521,33.1,54.7,40;g2521,34.7,52.7,40;g2521,34.2,51.2,40
#o;#W+;c92516,1;m58;c92516,2;m59;c92516,3;m60
c93951,1
#LL24;c92516,1;m58;c92516,2;m59;c92516,3;m60
#o;#WL25;c92553,2;c92553,1;m33
#o;#WL25;c92515,1;m49
#LL25;g2521,43.1,51,15;g2521,43,51.8,15;g2521,42.8,52.7,;c93318,1;m61
#o;#WL26;c92553,2;c92553,1;m33
#o;#WL26;c92515,1;m49
qc92516;r3273;i2589,1;g2521,43.1,46.3,;c97965,1
r3273;qc97965;qc92516;g2521,43.1,46.3,;t97965;n56
r7411;qc98286;qc92516;g2521,43.2,43.2,;t98286;n62
r8613;qc97971;qc92516;g2521,43.3,43.4,;t97971;n63
qc92516;qc92553;g2521,43.9,43.8,;V;o2678,5,;n48
qc92516;qc92553;g2521,43.9,43.8,;t92553;n48
r2550;qc96646;qc92516;g2521,43.9,43.8,;t96646;n48
qd92553;qc92516;r2550;i6889,1;g2521,43.9,43.9,
qo92553;qC92553;qc92516;r2550;i6888,{1;i6889,1;g2521,43.9,43.9,
qo92553;qc92516;r2550;i6889,}3;g2521,43.9,43.9,
r2259;qc97963;qc92516;g2521,43.7,43.4,;t97963;n64
#LL26;g2521,44.9,44.2,;n46;t93951
r3908;qc97973;qc92516;g2521,44.9,44.2,;t97973;n46
r2018;qc97964;qc92516;g2521,44.9,44.4,;t97964;n53
r2575;qc97970;qc92516;g2521,44.8,44.6,;t97970;n65
qc92515;qa92516;g2521,44.7,44.5,;n45;t92515
r2108;qc97969;qc92516;g2521,44.7,44.5,;t97969;n45
g2521,44.5,45,;n44;t92516;t93319
?SHAMAN/DRUID;#o;M{0.0504;qd92516;qd93319;S16624,1;e;e;g2521,44.8,44.2,;o2495,1,;n47
?WARRIOR;M{0.05;S16624,1;r7372;r8198;x{8,0,1;g2521,45,45.1,;r284;r1715;r6343;n41
qc93318;g2521,45.2,45.2,;n66;t93318;t1
?DRUID;M{0.04;S16624,1;x{8,0,1;g2521,45.2,44.2,;r339;r5186;n42
?HUNTER;M{0.04;x{8,0,1;g2521,45.3,44.2,;r5116;r3127;r14260;n43
g2521,45.7,45.5,;n32;t92517;t3;a93036
g2521,44.8,45.5,;n67;t93036;a92529
?!SHAMAN;S16624,1;qa92529;g2521,44.7,45.5,;V;n54
qo92529;S16624,1;g2521,44.8,45.5,;n67
?SHAMAN;M{0.10;x{8,0,1;g2521,43.5,44.9,;R;n37
?SHAMAN/DRUID;#o;M{0.0504;e;e;g2521,44.8,44.2,;o2495,1,;n47
?SHAMAN;S16624,1;qa92529;g2521,44.7,45.5,;V;n54
?MAGE;M{0.06;x{8,0,1;g2521,45.1,45.9,;r5143;r205;r118;n68
?MAGE;M{0.02;x{8,0,1;g2521,45.1,45.9,;r5143;n68
r7620;qc97967;S16624,1;g2521,45,48.5,;t97967;n69
#o;#WL27;c92553,2;c92553,1;m33
#o;#WL27;c92515,1;m49
qo92529;S16624,1;g2521,45.4,53.5,25;g2521,46.9,56.2,
g2521,45.4,53.5,20;g2521,46.9,56.2,;n70;t92529;a92528;U2454<WARRIOR/ROGUE
qo92528;S16636,1;g2521,46.9,56.2,;n67
qo92528;g2521,48.5,55.8,
#o;#LL28;#W+;g2521,48.7,53.9,10;g2521,49.1,53.5,10;g2521,48.8,53.7,10;c92528,1
#WL28;g2521,48.9,53.9,
#QL28;g2521,48.6,54.7,30;g2521,46.4,51.3,30;c92528,1
?ROGUE;M{0.04;qa92528;x{8,0,1;g2521,44.4,46.7,30;g2521,43.1,43.3,;r5277;r6760;n40
g2521,44.4,46.7,30<!ROGUE;g2521,44.5,46,30<!ROGUE;g2521,44.9,46.9,30<!ROGUE;g2521,45.2,46.6,30<!ROGUE;g2521,45,46.2,15<!ROGUE;g2521,45.7,45.5,;t92528<MAGE/DRUID/SHAMAN/PRIEST/WARLOCK;t1<MAGE/DRUID/SHAMAN/PRIEST/WARLOCK;t92528<WARRIOR/ROGUE/PALADIN;t2<WARRIOR/ROGUE/PALADIN;t92528<HUNTER;t3<HUNTER;a92550;a93926;n32
g2521,45.2,45.2,;a92551;n66;U257332<MAGE/PRIEST/WARLOCK;U257333<WARRIOR/ROGUE/PALADIN;U273877<HUNTER
r7620;qo93926;qc97967;g2521,45,48.5,;t97967;n69
qo93926;S16624,1;g2521,45.4,46.8,20;g2521,44,50,
qo93926;S16624,1;g2521,45.4,46.8,20;g2521,44,50,30;g2521,43,49.9,;s17674
#o;#LL29;#W+;qo93926;qC93926;S17674,1;c93926,1
#WL29;qo93926;qC93926;S17674,1;g2521,40.2,63.8,;k;n21
#QL29;g2521,42.3,62,;c93926,1;n71
g2521,42.3,62,;t93926;a93927;n71
g2521,42.4,62.1,;c93927,1
g2521,41,64.1,;c93927,4
g2521,41.1,64.1,;c93927,3
#LL30;g2521,40.9,64.2,4;g2521,41.1,64,4;g2521,41.1,64.3,4;g2521,41,64.2,4;g2521,41,64,4;g2521,41.1,64.3,4;g2521,40.9,64.2,4;g2521,41.1,64.4,;c93927,2;m72
S17674,1;qo92551;qC92551;g2521,50.3,57,
#o;#WL31;c92515,1;m49
#o;#WL31;c92550,2;m73
#o;#WL31;c92550,1;c92551,1;m74
#LL31;g2521,49.8,57.3,15;g2521,49.9,56.5,20;g2521,50.4,56.9,;c92550,3;m75
#l;#h;#WL27;g2521,49.9,56.5,25;g2521,49.6,54.7,25;g2521,49.1,53.5,15;g2521,47.6,54.1,30;g2521,49.8,57.2,25;g2521,49.5,56.2,35;g2521,49.9,57,35;g2521,50.4,56.9,25
#o;#W+;c92550,2;m73
c92550,1;c92551,1;m74
#LL27;c92550,2;m73
qo92550;g2521,48.5,55.8,
#l;g2521,49.9,56.5,25;g2521,49.6,54.7,25;g2521,49.1,53.5,15;g2521,47.6,54.1,30;g2521,49.8,57.2,25;g2521,49.5,56.2,35;g2521,49.9,57,35;g2521,50.4,56.9,25;x8,4400,
#l;#h;#WL32;g2521,47.3,51.7,35;g2521,45.9,53.9,35;g2521,42.6,49.1,35;g2521,41.4,53.1,35;g2521,39.8,56.4,35;g2521,40.9,50.6,35;g2521,37.6,43.2,40;g2521,40,41.4,40
#o;#W+;c92553,2;c92553,1;m33
c92515,1;m49
#LL32;c92553,2;c92553,1;m33
qc92553;g2521,43.9,43.8,;t92553;n48
qc92550;g2521,43.9,43.9,;V;n48
r2550;qc96646;qc92550;g2521,43.9,43.8,;t96646;n48
qd92553;qc92550;i6889,1;r2550;g2521,43.9,43.9,
r8613;qc97971;qc92550;g2521,43.3,43.4,;t97971;n63
r7411;qc98286;qc92550;g2521,43.2,43.2,;t98286;n62
r3273;i2589,1;g2521,43.1,46.3,;c97965,1
r3273;qc97965;qc92550;g2521,43.1,46.3,;t97965;n56
r2259;qc97963;qc92550;g2521,43.7,43.4,;t97963;n64
r3908;qc97973;qc92550;g2521,44.9,44.2,;t97973;n46
r2018;qc97964;qc92550;g2521,44.9,44.4,;t97964;n53
r2575;qc97970;qc92550;g2521,44.8,44.6,;t97970;n65
qc92515;g2521,44.7,44.5,;n45;t92515
r2108;qc97969;qc92550;g2521,44.7,44.5,;t97969;n45
S16624,1;qc92550;g2521,44.7,45.5,;V;o2515,1000,<HUNTER;n54
#LL16;g2521,45.2,45.2,;t92551;n66
g2521,45.7,45.5,;t92550;t3;t93927;a92579;a93948;n32]] },
    { "F", "09-13 Zephras Isle", 9, 13, "12-14 Silverpine Forest<!HUNTER;12-17 The Barrens<HUNTER", "", [[
#o;qa92550,93927
#h;#WL1;U255663
g2521,45.7,45.5,;a92579;a93948;n32
#h;#WL1;U255663
qa93948;qn93317;S16624,1;g2521,49.4,58.8,
r7620;qc97967;qc92550;g2521,45,48.5,;t97967;n69
qo93948;qn93317;S16638,0;g2521,49.4,58.8,;s16626
S16626,1;qo93948;qn93317;g2521,55,68.1,;k;n21
g2521,60.6,73.2,10;g2521,60.6,72.7,;n76;a93317
qo93948;n77;b16638;B78;g2521,62.2,72.6,
#o;#LL2;#W+;g2521,62,72.8,10;n79;a92679
#WL2;g2521,62.1,73.3,20
#QL2;g2521,62.1,73.3,;n79;a92679
qn94484;S16638,1;qa93948;g2521,63.3,73.7,15;g2521,64,75.1,25
g2521,64,75.1,;a94484;n80
g2521,66,74.3,;a94896;a94897;n81
#o;#LL3;#W+;t93948;n82
#WL3;g2521,65.9,76.4,5;g2521,66.5,76.8,5;g2521,66.4,76.6,5;g2521,66.4,76.8,5;g2521,66.3,77.1,5;g2521,66,76.6,8;g2521,66.2,76.2,8;g2521,66.4,76.4,5
#LL4;#QL3;g2521,66.2,76.5,;t93948;n82
#LL5;g2521,66.2,76.7,;t92579;t3;a92700;n83
qo92700;g2521,66.5,76.5,6;g2521,63,77.8,<HUNTER;g2521,61.5,76.9,<!HUNTER
g2521,61.5,76.9,15;g2521,59.3,77.9,45;g2521,59.2,79.8,;t92700;a92708;a93735;n84
qo93735;g2521,59.2,79.8,
?HUNTER;#o;x{9,0,1;M{0.1345;qn92679;qa92679;e;g2521,59.4,75.7,;o277110,1,;V;n85
?HUNTER;#o;#WL6;x{9,0,1;i277110,1;U277110
?WARRIOR;#o;x{9,0,1;M{0.2151;qn92679;qa92679;e;g2521,59.4,75.7,;o277106,1,;V;n85
?WARRIOR;#o;#WL6;x{9,0,1;i277106,1;U277106
?SHAMAN/DRUID;#o;x{9,0,1;M{0.2176;qn92679;qa92679;e;g2521,59.4,75.7,;o277109,1,;V;n85
?SHAMAN/DRUID;#o;#WL6;x{9,0,1;i277109,1;U277109
?ROGUE;#o;x{9,0,1;M{0.1727;qn92679;qa92679;e;g2521,59.4,75.7,;o277107,1,;V;n85
?ROGUE;#o;#WL6;x{9,0,1;i277107,1;U277107
r2366;qc97968;g2521,57.9,75.5,;n86;t97968
?HUNTER;#o;M{0.1345;qo93735;e;g2521,59.4,75.7,;o277110,1,;V;n85
#LL6;g2521,59.1,73,;n87;t93735;a93737;c93737,1
#h;#LL7;#W+;c93737,2
#WL7;g2521,51.4,68.6,15
#l;#QL7;g2521,51.4,67.6,15;g2521,51.9,67.2,15;g2521,52.9,66.1,15;g2521,53.2,65.4,15;g2521,52.8,64.7,15;c93737,2
#LL8;#W+;c92679,1;n88
#WL8;g2521,51.4,68.6,15
#LL9;#QL8;g2521,46.7,81.9,;c92679,1;n88
g2521,46.7,81.9,;t92679;a92682;a92684;a92683;n88
g2521,46.3,78,;c92682,1;c92682,2;m89
qo92684;g2521,48.4,80.5,
#o;#WL10;c92684,1;m90
#o;#WL10;c92683,1;m91;U253666
#l;#LL10;g2521,49.1,78.4,12;g2521,48.6,78.4,12;a92698;n92
#l;#h;#WL11;g2521,50,77.7,40;g2521,51.3,80.6,40;g2521,50.9,83.3,40;g2521,50.4,83.7,40;g2521,49.2,81.8,40
#o;#W+;c92684,1;m90
c92683,1;m91;U253666
#LL11;c92684,1;m90
#l;g2521,46.7,81.9,40;g2521,47.5,78.5,40;t92682;t92684;t3;t92698;t92683;a92685;n88
?SHAMAN;#l;g2521,50,77.7,40;g2521,51.3,80.6,40;g2521,50.9,83.3,40;g2521,50.4,83.7,40;g2521,49.2,81.8,40;x10,0,
?SHAMAN;#W+;h;H}0
?SHAMAN;qa97243;V;o1179,20,<MAGE/DRUID/PRIEST/WARLOCK/PALADIN/HUNTER/SHAMAN;n77;g2521,62.2,72.6,
?SHAMAN;g2521,58.3,78.5,;a97243;n93
?SHAMAN;M{0.12;qa97243;x{10,0,1;S16638,1;g2521,58.3,78.5,;R;n93
?SHAMAN;#LL12;g2521,54.4,77.3,30;g2521,51.2,86.2,;t97243;a97244;n94
?SHAMAN;g2521,64.4,63.6,;c97244,1;m95
?SHAMAN;#LL13;g2521,51.2,86.2,;n94;t97244;a97245
#LL14;#W+;c92685,1;m96;U263329<ROGUE
#WL14;g2521,44.8,74.4,30
#W+;c93737,4
#l;#QL14;g2521,45.6,72.4,35;g2521,43.6,75,35;c92685,1;m96
#l;g2521,45.6,72.4,35;g2521,43.6,75,35;c93737,4
?SHAMAN;g2521,42.4,68.9,;c97245,1;m97
#l;g2521,45.6,72.4,35;g2521,43.6,75,35;x10,0,
#W+;t92685;n88
qo92685;g2521,43.8,75.5,30;g2521,44.1,76.2,15;g2521,47.5,78.5,
#l;g2521,46.7,81.9,30;g2521,47.5,78.5,30;t92685;n88
qo92703;g2521,48.4,80.6,
?!SHAMAN;qa92703;S16638,0;h;H}0
?!SHAMAN;qa92703;V;o1179,20,<MAGE/DRUID/PRIEST/WARLOCK/PALADIN/HUNTER;o4604,5,<HUNTER;n77;g2521,62.2,72.6,
?SHAMAN;g2521,51.2,86.2,;n94;t97245;a97257
?SHAMAN;g2521,51.3,85.9,;c97257,1;U277329
?SHAMAN;g2521,52.4,81.3,25;g2521,54.9,76.6,15;g2521,58.3,78.8,;c97257,2
?SHAMAN;g2521,58.3,78.5,;n93;t97257
?SHAMAN;qa98512;g2521,59.4,75.7,;V;n85
qc92703;g2521,61.9,72.8,10;g2521,62,73.1,8;g2521,62.1,73.3,;t92703<WARRIOR/SHAMAN/PALADIN;t1<WARRIOR/SHAMAN/PALADIN;t92703<DRUID/PRIEST;t2<DRUID/PRIEST;t92703<ROGUE;t3<ROGUE;t92703<HUNTER/MAGE/WARLOCK;n79
#WL15;U263312<WARRIOR/SHAMAN/PALADIN;U263314<DRUID/PRIEST;U263313<ROGUE
?MAGE;g2521,62.9,77.3,;n98;a93791;t93791;a93797
?WARRIOR;g2521,59.9,72.9,;n99;a94003
?WARRIOR;M{0.12;x{10,0,1;g2521,59.5,73.3,25;g2521,59.9,72.9,;r6546;r2687;n99
?WARRIOR/PALADIN;#o;x{9,0,1;M{0.2151;qa98512;e;g2521,59.4,75.7,;o277106,1,;V;n85
?WARRIOR/PALADIN;#o;#WL16;x{9,0,1;i277106,1;U277106
?SHAMAN/DRUID;#o;x{9,0,1;M{0.2176;qa98512;e;g2521,59.4,75.7,;o277109,1,;V<DRUID;n85
?SHAMAN/DRUID;#o;#WL16;x{9,0,1;i277109,1;U277109
?ROGUE;M{0.09;r6774;r8696;x{10,0,1;g2521,59.5,73.3,30;g2521,59.9,72.5,;r674;r5171;r2983;n100
?ROGUE;#o;x{9,0,1;M{0.1727;qa98512;e;g2521,59.4,75.7,;o277107,1,;V;n85
?ROGUE;#o;#WL16;x{9,0,1;i277107,1;U277107
?HUNTER;g2521,59.5,73.3,25;g2521,59.6,72.6,;a94978;n101
?HUNTER;M{0.08;x{10,0,1;g2521,59.6,72.6,;r13165;r13549;n101
?HUNTER;#o;x{9,0,1;M{0.1345;qa98512;e;g2521,59.4,75.7,;o277110,1,;V;n85
?HUNTER;#o;#WL16;x{9,0,1;i277110,1;U277110
?DRUID;#W+;S16638,1;qn94006;qa94006;g2521,63.3,73.7,15;g2521,64,75.1,25
?DRUID;g2521,64,75.1,;a94006;n80
?DRUID;M{0.12;x{10,0,1;g2521,64,75.1,;r16689;r1058;r5232;r8924;n80
?MAGE;M{0.08;x{10,0,1;g2521,65.9,80.6,;r168;r122;r5504;r5505;n102
?HUNTER;#l;g2521,54.5,78.8,48;g2521,52,73.1,35;g2521,53.1,73.5,20;g2521,51.3,69.8,35;U267272;c94978,1;m103
?HUNTER;g2521,59.6,72.6,;t94978;a94979;n101
?HUNTER;#l;g2521,60.9,69.4,35;g2521,58.3,68.5,35;g2521,53.8,72.2,35;U267298;c94979,1;m90
?HUNTER;g2521,59.6,72.6,;t94979;a94013;n101
?HUNTER;#l;g2521,54.1,74.7,35;g2521,52.6,77.9,25;g2521,53,81.6,25;g2521,51.6,80.1,25;g2521,49,82.7,35;U264163;c94013,1;m104
?HUNTER;g2521,59.6,72.6,;t94013;a94050;n101
?HUNTER;g2521,59.6,72.5,;t94050;n105
?HUNTER;x{10,0,1;g2521,59.6,72.5,;r4195;r24547;n105
?HUNTER;#s;r2981;m103
?MAGE;g2521,48.6,67.8,;c93797,1
?MAGE;#LL17;g2521,62.9,77.4,;t93797;n98
?MAGE;#l;g2521,62.7,77.8,15;g2521,63.1,77.3,20;g2521,62.7,76.6,25;g2521,62.2,75.1,30;g2521,63,74.5,30;g2521,63.7,76.1,30;g2521,64.2,78.2,30;g2521,63.2,79.2,30;g2521,64.4,80.7,30;c93949,1;m106
?DRUID;qo94006;S16638,1;g2521,65.4,74.9,20;g2521,65.4,71.5,35;g2521,65.9,68,;s16626
?DRUID;qo94006;g2521,69,65.9,20;g2521,69.8,61.7,
?DRUID;g2521,69.8,61.6,;t94006;a94638;n107
?DRUID;qo94638;g2521,46.6,38.1,
?DRUID;#W+;g2521,59.6,66.7,30;c93317,1
g2521,59.5,66.9,30<DRUID;g2521,56.8,61.1,;a98512;n108
#l;g2521,55.3,59.6,35;g2521,54.6,60.5,35;g2521,55.9,60.3,35;g2521,56,59.1,35;c98512,1;m109
?!DRUID;g2521,56.8,61.1,;t98512;n108
?DRUID;g2521,56.8,61.1,25;g2521,54.3,65.8,;c94638,1;m110
#l;g2521,53.6,59.2,35;g2521,52.9,58.6,35;g2521,52.1,59.2,35;g2521,52.5,57.3,35;g2521,53.5,55.5,35;g2521,54.3,57.9,35;c93317,1
S16625,1;qa93159;g2521,52.8,57.6,
#l;g2521,53,51.4,35;g2521,53.6,50.5,35;g2521,52.9,49.6,35;g2521,53.1,47.7,35;g2521,52.5,45.9,35;g2521,51.6,46.6,35;g2521,49.5,45.9,35;g2521,49.9,44.8,35;g2521,50.6,44.3,35;c93737,3;m103
?DRUID;g2521,56.8,61.1,;t98512;n108
?DRUID;qo94638;g2521,56.8,63.1,15;g2521,57.3,63.5,15;g2521,60.2,62.7,20;g2521,69.8,61.7,
?DRUID;g2521,69.8,61.7,;n107;t94638
?WARRIOR;g2521,56.6,50.4,;c94003,1;m111
?DRUID;#W+;g2521,56.8,61.1,25
#LL16;g2521,54,38.9,;a93159;c93159,1;t93159;a93160;a93172;n112
r4036;g2521,54,38.9,;a98285;n112
#WL18;c93160,1
#h;#LL18;#W+;c94896,1
#o;#WL19;c93172,1;m113
#o;#WL19;c94896,1
#LL19;g2521,56.8,34,30;g2521,56.8,33.3,25;g2521,57.2,33.4,25;g2521,57.2,33.4,25;g2521,57,29.4,;c94897,1;n114
#l;#h;#WL20;g2521,59.1,34.8,30;g2521,57.3,33.5,30;g2521,59.1,32.2,30;g2521,59.1,31.7,30;g2521,58.8,31.1,20;g2521,58.3,31.6,30;g2521,58.5,32.6,30;g2521,57.5,32.1,30;g2521,57.5,31,20;g2521,57.8,31.1,20;g2521,58.1,30.5,20;g2521,57.9,26.8,30;g2521,58.1,28.2,30;g2521,56.6,29.3,20
#o;#W+;c93172,1;m113
c94896,1
#LL20;c93172,1;m113
#WL21;c93160,1
g2521,61.8,39.1,;n115;t94484;a94485;a94486;a94487
#o;#WL21;c94485,1
#o;#WL21;c94486,1;m116
g2521,63.8,36,;a93165;n117
#l;#LL21;g2521,63,37.1,40;g2521,62,35.6,30;g2521,62,36.7,30;g2521,62.5,37.3,40;g2521,63,39.3,40;g2521,63.3,38,35;g2521,64.1,39.2,40;g2521,65.7,36.8,40;g2521,65.6,35.6,40;c94487,1;m118;m119
#l;#h;#WL22;g2521,62.8,38.2,35;g2521,62.1,36.7,35;g2521,61.2,35.4,35;g2521,60.8,37.2,35;g2521,60.3,37.5,35;g2521,60.9,38.9,35;g2521,59.8,39,35;g2521,59.9,40.4,35;g2521,58.5,39.9,35;g2521,57.9,40,35;g2521,57.4,40.9,35;g2521,57.2,42.8,35;g2521,55.4,42.2,35;g2521,54.5,42.2,35;g2521,55.6,39.2,35;c93160,1;c94485,1;c94486,1
#o;#WL23;c94486,1;m116
#o;#WL23;c94485,1
#LL22;c93160,1
#LL23;g2521,54,38.9,;t93160;t93172<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t93172<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t93172<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;n112
r4036;qc98285;g2521,54,38.9,;t98285;n112
#l;#h;#WL24;g2521,54.9,38.1,40;g2521,55.9,36.8,40;g2521,57.5,37.8,40;g2521,58.9,37.9,40;g2521,60.3,38.1,40;g2521,61.6,36.4,40;g2521,61.4,39.1,40;g2521,59.7,40.3,40
#o;#W+;c94486,1;m116
c94485,1
#LL24;c94486,1;m116
g2521,61.8,39.1,;t94485;t94487;t94486;a94488;a94489;n115
qa94490;g2521,65.5,36.3,;c94488,1;m120;o265476,1,
#o;#l;qo93165;i258771,4;g2521,63,37.1,40;g2521,62,35.6,30;g2521,62,36.7,30;g2521,62.5,37.3,40;g2521,63,39.3,40;g2521,63.3,38,35;g2521,64.1,39.2,40;g2521,65.7,36.8,40;g2521,65.6,35.6,40;c93165,1;m118;m119
#o;qo93165;qc93165;g2521,63.8,36.4,30;g2521,63.8,36,;t93165<ROGUE/HUNTER/DRUID/SHAMAN;t1<ROGUE/HUNTER/DRUID/SHAMAN;t93165<MAGE/PRIEST/WARLOCK;t2<MAGE/PRIEST/WARLOCK;t93165<WARRIOR/PALADIN;t3<WARRIOR/PALADIN;n117
g2521,63.9,33.8,20;g2521,63.7,32.5,20;g2521,64,32,15;g2521,64.5,31.9,15;g2521,64,32,15;g2521,64.5,31.9,15;g2521,64.2,31.9,;c94489,1;n121;n122
#h;#W+;g2521,64.7,30.1,20
g2521,65.5,31.9,15;g2521,66.1,32.2,15;g2521,65.8,33,15;g2521,65.9,33.5,;c94489,1;n123;n124
#l;g2521,65,35,10;g2521,64.5,34.9,10;c94489,1;n125;n126;n127
g2521,64.5,34.7,;c94489,2;n128
i265476,1;a94490;U265476
#o;#LL25;#W+;g2521,63.9,34.5,15;t94489;n115
#WL25;g2521,61.8,39.1,150
#QL25;g2521,61.8,39.1,;t94489;t94490;t94488;a94491;n115
X93165
qo94896;h;H}0;U6948
qo94896;g2521,62.2,72.6,;V;o1179,20,<MAGE/DRUID/SHAMAN/PRIEST/WARLOCK/PALADIN;n77
g2521,64,75.1,;n80;t94491
#o;qc94896;g2521,66,74.3,;t94896;t94897;n81
g2521,66,74.3,;t94897;n81
#o;X94896
X97970;X97971;X96646;X97968;X97965;X97967;X97963;X97964;X97973;X98286;X97969;X98285;X93318
#o;qc93317;g2521,60.6,72.7,;t93317;n76
?WARRIOR;g2521,59.9,72.9,;t94003;n99
?WARRIOR;M{0.3;qa93736;S16638,1;r7887;r1671;x{12,0,1;g2521,59.9,72.9,;r5242;r7384;r72;n99
?WARRIOR;M{0.45;qa93736;S16638,1;r6190;r6574;x{14,0,1;g2521,59.9,72.9,;r1160;r6572;r1310185;n99
?ROGUE;M{0.16;x{12,0,1;g2521,59.9,72.5,;r1766;r3127;n100
#o;qc93737;g2521,59.1,73,;t93737;n87
#o;qd93737;g2521,59.1,73,;a93738;n87
#o;qc93736;g2521,58.1,78.3,;t93736;n129
#o;qo93738;g2521,59.1,79.8,;t93738;n84
#o;qc92708;g2521,59.2,79.8,;t92708;n84
X92708
#LL1;Z2521,1;qa95350;g2521,57.9,80.8,;z1412
?DRUID Skyborne;w1412,423,-659,;n130;a94911
w1412,426,-658,;a95350;n131
?DRUID Skyborne;#h;#LL26;#WL27;t94911;a94913;n132
?DRUID Skyborne;#LL28;#WL26;w1456,-110,-971,15;w1456,-77,-1026,15;w1456,-49,-1037,8;w1456,-7,-1090,25
?DRUID Skyborne;#LL27;#WL26;#QL28;w1456,-13,-1108,12;w1456,-47,-1093,12;w1456,-61,-1097,8;w1456,-198,-1046,12
?DRUID Skyborne;#QL27;w1456,-282,-1040,;t94911;a94913;n132
?DRUID Skyborne;#o;#QL26;x{12,0,1;w1456,-282,-1040,;r8936;n132
?DRUID Skyborne;#QL26;x{14,0,1;w1456,-282,-1040,;r5178;n132
?!DRUID;#h;#LL29;#W+;qo95350;Z1454,;f23;n133
w1456,-218,-1056,;a5722;a5723;n134;DRFC
?!DRUID;#WL29;w1456,-110,-971,15;w1456,-77,-1026,15;w1456,-49,-1037,8;w1456,-7,-1090,25
?!DRUID;#QL29;qo95350;Z1454,;w1456,26,-1197,;f23;n133
w1454,-4439,1634,;B135;n136;b1637
w1454,-4461,1584,10;w1454,-4460,1599,;a97246;n137
w1454,-4483,1775,;t97246;a97249;n138
w1454,-4467,1955,;a97242;n139
#W+;w1454,-4560,1908,15;w1454,-4587,1918,15;w1454,-4608,1897,15;w1454,-4632,1912,15
#l;w1454,-4654,1950,0;w1454,-4654,1950,20;w1454,-4678,1972,20;w1454,-4667,1997,20;w1454,-4610,2014,20;w1454,-4631,1968,20;c97242,1;c97242,2
?HUNTER;x{12,0,1;w1454,-4607,2101,;r13795;n140
?HUNTER;w1454,-4611,2135,;r24556;n141
?WARRIOR;x{12,0,1;w1454,-4801,1981,;r7384;n142
?WARRIOR;#o;x{14,0,1;w1454,-4801,1981,;r1160;n142
w1454,-4467,1954,;t97242;n139
w1454,-4478,1965,;a97275;n143
w1454,-4463,1966,;t97275;n144
w1454,-4193,2002,;t97249;n145
w1454,-4206,2008,;a97326;n146
qo97326;w1454,-4294,1950,;c97326,1
qc97326;w1454,-4206,2008,;t97326;n146
w1454,-4126,1920,;t95350;a98024;n147;D!RFC
w1454,-4126,1920,;t95350;a98024;a5726;n147;DRFC
?skip;w1454,-4133,1939,;c93739,1;n148
?skip;w1454,-4162,1934,;c93739,2;n149
x{13,0,1;w1454,-4227,1915,;a1061;n150
?SHAMAN;x{12,0,1;w1454,-4225,1933,;r408341;n151
?SHAMAN;#o;x{14,0,1;w1454,-4225,1933,;r8045;n151
?ROGUE;x{12,0,1;w1454,-4296,1763,;r1766;n152
?ROGUE;#o;x{14,0,1;w1454,-4296,1763,;r1758;n152
?MAGE;x{12,0,1;w1454,-4219,1474,;r145;n153
?MAGE;#o;x{14,0,1;w1454,-4219,1474,;r1449;n153
#W+;z1411;Z1420,;Z1458,;Z1421,
?HUNTER;#W+;s362
?HUNTER;#LL30;w1411,-4649,271,;a840;n154
?HUNTER;#W+;s379
?HUNTER;w1413,-3687,303,;t840;a842;n155
?!HUNTER;w1411,-4649,1322,40;z1420
?!HUNTER;#WL31;w1420,253,2235,80
?!HUNTER;w1420,255,2226,;a96895;n156
?!HUNTER;#LL31;w1420,347,2259,;a445;n157
?!HUNTER;w1420,55,1997,;t96895;a96897;a96898;n158
?!HUNTER;qo96897,96898;w1420,-130,1908,;c96897,2;m159;c96897,1;m160;c96898,1
?!HUNTER;qc96897;qc96898;w1420,54,1996,;t96897;t96898;n158
?!HUNTER;#WL32;w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15
?!HUNTER;#LL32;w1458,266,1567,;p11;n161
?!HUNTER;Z1458,1;w1458,224,1648,;o730,3,91920;n162
?!HUNTER;Z1421,;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420
?!HUNTER;#LL33;Z1421,;w1420,629,1553,;z1421]] },
    { "F", "22-24 Hillsbrad", 22, 24, "24-26 Southern Barrens/Stonetalon", "", [[
#W+;z1411;Z1411,
w1411,-4649,1322,40;z1420;Z1458,
z1420;Z1458,;Z1421,;Z1424,
#W+;s159
w1420,265,2306,;t440;a441;n531;qo440
#o;w1420,265,2306,;a441;n531;qd440
#WL1;w1420,241,1878,20;z1458
#WL1;w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15
#LL2;w1458,278,1604,;t441;a530;n532;qd440
?MAGE;w1458,66,1778,;r3563;n533
?MAGE;w1458,79,1777,;o17031,1,498;n534
w1458,358,1529,;a1013;n222;DSFK
?Scourge PRIEST;w1458,403,1761,;t5644;n535;qo5644
?Scourge PRIEST;w1458,403,1761,;t5679;n535
?Scourge;w1458,266,1567,;a6324;n368;Z1421,;qd6322
?!Tauren !HUNTER !SHAMAN;#WL1;w1458,266,1567,;f10;n368;Z1421,;Z1424,
?Tauren/Orc SHAMAN/Troll SHAMAN/HUNTER;w1458,266,1567,;p11;n368;Z1421,;Z1424,
?Tauren/Orc SHAMAN/Troll SHAMAN/HUNTER;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420;Z1420,
?Tauren/Orc SHAMAN/Troll SHAMAN/HUNTER;#W+;z1421;Z1421,
?Tauren/Orc SHAMAN/Troll SHAMAN/HUNTER;w1421,1534,474,;P194;n536;qa498
a516;a95981;n537;w1421,1603,521,;a493;n538;w1421,1648,524,;t3301;n539;w1421,1648,491,;qd477
#o;#LL1;a516;n537;w1421,1603,521,;a493;n538;w1421,1648,524,;t3301;n539;w1421,1648,491,
?ROGUE;#W+;w1421,1640,509,8;w1421,1654,510,8;w1421,1654,521,8;w1421,1626,522,2
?ROGUE;w1421,1626,523,;a1098;n223
w1421,1594,472,;t264;qo264
?Scourge;w1421,1626,500,;t6324;n540;qo6324
?DRUID;#W+;w1421,1933,874,120
?DRUID;w1421,2208,846,;o15882,1,30
#W+;w1421,1515,-734,100;S230,0
w1421,1515,-734,;c530,1;m541;qo530
#W+;c95981,2;m542;c95981,1;m543;qo95981
#W+;w1421,915,-420,40
#WL3;c516,1;m544;c516,2;m545
#l;w1421,941,-342,0;w1421,914,-361,20;w1421,941,-342,15;w1421,950,-312,15;w1421,984,-331,15;w1421,1003,-349,15;w1421,1029,-338,15;w1421,1043,-292,30;o271343,1,95884;a95884
#LL3;w1421,1008,-287,;t95884;a95883
#l;w1421,1050,-304,0;w1421,1050,-304,20;w1421,1023,-341,20;w1421,989,-346,20;w1421,949,-309,20;w1421,940,-348,20;c95883,1;c516,1;c516,2;m544;m545
w1421,1008,-288,;t95883;a95885
w1421,1006,-289,;U210713;c95885,1;c95885,2;m546
w1421,1008,-288,;t95885
#l;w1421,941,-342,0;w1421,914,-361,20;w1421,941,-342,15;w1421,950,-312,15;w1421,984,-331,15;w1421,1003,-349,15;w1421,1029,-338,15;w1421,1043,-292,30;c516,1;m544;c516,2;m545
w1421,758,38,50;w1421,695,255,50;w1421,758,38,;c95981,2;m542;c95981,1;m543;qo95981
#W+;z1424;Z1424,
#LL4;w1424,401,-611,;a494;n547
#W+;w1424,-919,-31,120;S272,0
w1424,-858,3,;p13;n548;qa549
?ROGUE;w1424,-903,-9,;t2479;a2480;n549
?ROGUE;#WL5;c2480,1
w1424,-899,-6,;t1065;a1066;t493;a496;a501;n550;l27
#o;w1424,-899,-6,;t1065;a1066;t493;n550
?SHAMAN;w1424,-923,-43,;U7768;c1536,1
w1424,-929,-33,;t494;a527;n551;l27
#o;w1424,-929,-33,;t494;n551
w1424,-938,-43,;a549
w1424,-957,-41,;a498;n552
?HUNTER;w1424,-935,-25,;o2515,1800,549<HUNTER;n553
?HUNTER;w1424,-935,-25,;o3030,1800,549<HUNTER;n553;x{25,0,1
w1424,-935,-19,;a567;l27
#LL5;w1424,-942,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;qa549;S272,1
?ROGUE;w1424,-906,-9,;t2480;n549
?ROGUE;#WL6;U8095
?ROGUE;#WL6;o6947,20,1067
?SHAMAN/WARRIOR/PALADIN;#o;w1424,-867,-159,;V;M{3.0195;e;e;n555;S272,1
?ROGUE;#o;w1424,-867,-159,;V;M{2.8372;e;e;n555;S272,1
?HUNTER;#W+;w1424,-927,-20,;n556
?HUNTER;#l;w1424,-787,-194,0;w1424,-787,-194,60;w1424,-817,-289,60;w1424,-910,-371,60;r16829;r17263;m557;m558
?HUNTER;w1424,-927,-20,;n556
#W+;c496,1;m557;m559;c496,2;m558;qo496
#LL6;w1424,-1384,-592,60;qo549,1066,498
#WL7;c549,1;m560;c549,2;m561;c1066,1;m562
#WL8;w1424,-1479,-493,15;o3467,1,498;m563
#l;w1424,-1476,-465,0;w1424,-1429,-457,0;w1424,-1476,-465,15;w1424,-1429,-457,15;o3499,1,498;m564
#LL8;w1424,-1487,-446,;c498,2
?ROGUE/HUNTER/SHAMAN;#o;w1424,-1498,-430,;V;n565;M{1.1374;i4831,{1;i4794,{1;e;e;qo498
?ROGUE/HUNTER/SHAMAN/DRUID;#o;#WL7;U4831;U4794;i4831,1;i4794,1;e;e;qo498
?ROGUE/HUNTER/SHAMAN/DRUID;#o;#WL7;U4831;i4831,1;e;qo498
?ROGUE/HUNTER/SHAMAN/DRUID;#o;#WL7;U4794;i4794,1;e;qo498
?!ROGUE !HUNTER !SHAMAN !DRUID;w1424,-1498,-430,;V;n565;qo498;S275,1
#l;w1424,-1479,-493,0;w1424,-1343,-488,0;w1424,-1479,-493,15;w1424,-1343,-488,15;o3467,1,498;m563
#LL7;w1424,-1344,-485,;c498,1
#W+;c549,1;m560;c549,2;m561
#l;w1424,-1084,-578,0;w1424,-1105,-623,40;w1424,-1079,-685,40;w1424,-1053,-641,40;w1424,-1025,-638,40;w1424,-1009,-604,40;w1424,-1025,-591,40;w1424,-1049,-573,40;w1424,-1084,-578,40;c1066,1;m562
#l;w1424,-1084,-578,0;w1424,-1105,-623,40;w1424,-1079,-685,40;w1424,-1053,-641,40;w1424,-1025,-638,40;w1424,-1009,-604,40;w1424,-1025,-591,40;w1424,-1049,-573,40;w1424,-1084,-578,40;c549,1;m560;c549,2;m561
#W+;c496,1;m557;m559;c496,2;m558;qo496
#W+;s272
t498;n552;w1424,-957,-41,;t549;n551;w1424,-929,-33,
?HUNTER;w1424,-935,-25,;o2515,1800,501<HUNTER;n553;i2515,{1000
?HUNTER;w1424,-935,-25,;o3030,1800,501<HUNTER;n553;x{25,0,1;i3030,{1000
w1424,-942,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;qo527;S272,1
#o;t1066;t496;a499;n550;w1424,-899,-6,;t499;n566;w1424,-902,-9,;qc496
t1066;a499;n550;w1424,-899,-6,;t499;n566;w1424,-902,-9,;qd496
t1066;w1424,-899,-6,;n550
#WL10;c496,1;m557;m559;c501,1;m567;qo496
#WL10;c501,1;m567;qd496
#LL10;w1424,-86,-436,;s286;qo527
#WL9;c527,1;m568;c527,2;m569;qo527
#l;w1424,-107,-441,0;w1424,-60,-469,0;w1424,-60,-401,0;w1424,-107,-441,30;w1424,-60,-469,30;w1424,-60,-401,30;c527,4;m570;qo527
#l;#LL9;w1424,-21,-383,0;w1424,-8,-366,0;w1424,-11,-356,0;w1424,-21,-383,20;w1424,-8,-366,10;w1424,-11,-356,10;c527,3;m571;qo527
#l;w1424,70,-400,0;w1424,-46,-470,0;w1424,70,-400,40;w1424,-46,-470,40;c527,1;m568;c527,2;m569;qo527
#o;#WL11;c496,1;m557;m559;c501,1;m567;qo496
#o;#WL11;c501,1;m567;qd496
#o;t496;a499;t501;a502;n550;w1424,-899,-6,;t527;a528;n551;w1424,-929,-33,;a546;n572;w1424,-921,-20,;qc496;qc501
#o;t496;a499;n550;w1424,-899,-6,;t527;a528;n551;w1424,-929,-33,;a546;n572;w1424,-921,-20,;qc496
t501;a502;n550;w1424,-899,-6,;t527;a528;n551;w1424,-929,-33,;a546;n572;w1424,-921,-20,;qc501
w1424,-899,-6,;a499;qd496;n550
w1424,-903,-9,;t499;n566;qd496
t527;a528;n551;w1424,-929,-33,;a546;n572;w1424,-921,-20,;qc527
#o;#LL11;a528;n551;w1424,-929,-33,;a546;n572;w1424,-921,-20,;qd527
w1424,-942,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;qo528;S272,1
#o;#WL12;c496,1;m557;m559;c501,1;m567;qo496;qo501
#o;#WL12;c496,1;m557;m559;qd501;qo496
#o;#WL12;c501,1;m567;qd496;qo501
#LL12;w1424,-86,-436,;s286;qo528
#WL13;c546,1;qo546
#W+;w1424,21,-354,;t502;m573;m574;qd501
#WL13;c567,2;m575;qo567
w1424,21,-354,;t502;m573;m574;qd501
#W+;c528,1;m576;qd527
#LL14;w1424,-85,-592,;c567,4;m577;qo567
#l;#LL13;w1424,-106,-564,0;w1424,-106,-564,25;w1424,-86,-547,25;w1424,-33,-552,25;w1424,-16,-576,25;w1424,3,-636,25;w1424,-40,-627,25;w1424,-63,-609,25;w1424,-101,-613,25;c528,1;m576;qd527
#o;#W+;c501,1;m567;qo501
#l;w1424,-1062,-336,0;w1424,-241,-323,60;w1424,-241,-398,60;w1424,-241,-441,60;w1424,-165,-412,60;w1424,-139,-480,60;w1424,-172,-510,60;w1424,-226,-553,60;w1424,-354,-482,60;w1424,-381,-445,60;w1424,-337,-390,60;w1424,-525,-332,60;w1424,-599,-386,60;w1424,-594,-303,60;w1424,-610,-224,60;w1424,-769,-87,60;w1424,-760,-148,60;w1424,-792,-199,60;w1424,-753,-215,60;w1424,-843,-259,60;w1424,-780,-327,60;w1424,-850,-384,60;w1424,-937,-403,60;w1424,-1005,-411,60;w1424,-1062,-336,60;c496,1;m557;m559;qo496
#l;w1424,-337,-390,0;w1424,-241,-323,60;w1424,-241,-398,60;w1424,-241,-441,60;w1424,-165,-412,60;w1424,-139,-480,60;w1424,-172,-510,60;w1424,-226,-553,60;w1424,-354,-482,60;w1424,-381,-445,60;w1424,-337,-390,60;w1424,-525,-332,60;w1424,-599,-386,60;w1424,-594,-303,60;w1424,-610,-224,60;w1424,-769,-87,60;w1424,-760,-148,60;w1424,-792,-199,60;w1424,-753,-215,60;w1424,-843,-259,60;w1424,-780,-327,60;w1424,-850,-384,60;w1424,-937,-403,60;w1424,-1005,-411,60;w1424,-1062,-336,60;c501,1;m567;qo501
#l;w1424,-945,-426,0;w1424,-945,-426,60;w1424,-925,-452,60;w1424,-883,-409,60;w1424,-841,-311,60;w1424,-753,-234,60;w1424,-847,-191,60;w1424,-777,-115,60;w1424,-740,50,60;w1424,-833,90,60;w1424,-871,108,60;w1424,-938,125,60;w1424,-995,182,60;w1424,-1019,252,60;w1424,-1023,277,60;w1424,-1074,208,60;w1424,-1186,210,60;w1424,-1137,183,60;w1424,-1089,124,60;w1424,-1217,-23,60;w1424,-1230,-67,60;w1424,-1009,-132,60;w1424,-1067,-201,60;w1424,-1166,-280,60;w1424,-1097,-403,60;c496,2;m558;m578;qo496
w1424,-899,-6,;t496;a499;t501;a502;qc496;qc501;n550
#o;w1424,-899,-6,;t496;a499;qc496;n550
#o;w1424,-899,-6,;t501;a502;qc501;n550
#o;w1424,-899,-6,;a499;n550;qd496
#o;w1424,-899,-6,;a502;n550;qd501
w1424,-899,-6,;a1067;n550;qd1066
w1424,-902,-9,;t499;qd496;n566
w1424,-929,-33,;t528;a529;qc528;n551
#o;w1424,-929,-33,;a529;qd528;n551
w1424,-942,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;qo529;S272,1
?HUNTER;w1424,-935,-25,;o2515,1800,516<HUNTER;n553;i2515,{1000
?HUNTER;w1424,-935,-25,;o3030,1800,516<HUNTER;n553;x{25,0,1;i3030,{1000
?SHAMAN/WARRIOR/PALADIN;#o;w1424,-867,-159,;V;M{3.0195;e;e;n555;S272,1
?ROGUE;#o;w1424,-867,-159,;V;M{2.8372;e;e;n555;S272,1
#LL15;w1424,-86,-436,;s286;qo529
#WL16;c567,2;m575;qo567
#LL17;w1424,21,-354,;t502;m573;m574;qd501
#W+;c529,1;m579;c529,2;m580;qd528
w1424,42,-570,;c529,3;qd528
#LL16;w1424,22,-570,20;w1424,47,-595,20;w1424,35,-567,;c529,1;m579;c529,2;m580;qd528
?ROGUE;#W+;z1421
?ROGUE;#WL18;w1421,1565,-233,;s209;D!SFK
?ROGUE;#W+;w1421,1565,-233,;s209;D!SFK
?ROGUE;n581;r1856;i5140,1;qo1098;D!SFK
?ROGUE;#LL18;t1098;t2;n225;r1856;i5140,1;qo1098;D!SFK
?ROGUE;#WL19;k;Z1424,
#s;#WL20;s209;DSFK
?ROGUE;#o;#W+;s272;Z1424,1<ROGUE
?ROGUE;#o;w1424,-929,-33,;t529;n551;Z1424,1<ROGUE
?ROGUE;#o;#WL19;w1424,-858,3,;f10;n548;Z1424,1
w1421,1603,521,;t516;t95981;n537;qc95981
#o;#LL19;w1421,1603,521,;t516;n537
?skip;#o;#l;w1424,-106,-564,60;w1424,-86,-547,60;w1424,-33,-552,60;w1424,-16,-576,60;w1424,3,-636,60;w1424,-40,-627,60;w1424,-63,-609,60;w1424,-101,-613,60;w1424,-106,-564,60;x24,0,
#W+;w1421,1640,509,8;w1421,1654,510,8;w1421,1654,521,8;w1421,1626,522,2;DSFK
w1421,1626,523,;a1098;n223;DSFK
w1421,1593,552,;a1014;n224;DSFK
#LL20;w1421,1565,-233,;s209;DSFK
t1098;n225;DSFK;qo1098
c1013,1;DSFK;qo1013
c1014,1;m226;DSFK;qo1014
#WL21;k;DSFK
w1421,1626,523,;t1098;n223;DSFK;qc1098
w1421,1593,552,;t1014;n224;DSFK;qc1014
?MAGE;#WL22;Z1458,
?!MAGE;#LL21;#WL22;w1421,1534,474,;f11;n536;Z1458,
#LL2;w1458,278,1604,;t530;n532;qc530
#LL23;w1458,358,1529,;t1013;n222;DSFK;qc1013
?WARRIOR;w1458,410,1776,;r5308;n582;x{24,0,1
?WARRIOR;#o;w1458,410,1776,;r6178;n582;x{26,0,1
?ROGUE;w1458,152,1550,;o2928,40,1067;o3371,40,1067;n583
?ROGUE;#WL24;o6947,40,1067
?ROGUE;w1458,69,1417,;r6762;n584;x{24,0,1
?ROGUE;#o;w1458,69,1417,;r1833;n584;x{26,0,1
?WARLOCK;w1458,20,1776,;r6223;n585;x{24,0,1
?WARLOCK;#o;w1458,20,1776,;r1456;n585;x{26,0,1
#LL25;#WL22;z1420
#LL22;w1420,279,2065,15;w1420,237,2057,;z1434;Z1436,;qo79007
#W+;w1434,1290,-12145,120;w1436,1710,-11482,80;z1436
w1436,1707,-10583,;t79007;a79192
?DRUID;#W+;Z1450,
?DRUID;w1450,-2213,7855,;o15882,1,30;o15883,1,30;c30,1;i15882,1
?DRUID;w1450,-2679,8020,;t30;a31;n586;i15885,1
?DRUID;#o;w1450,-2679,8020,;a31;n586;qd30
#LL24;h;U6948;Z1456,;b1638
?skip;#o;#LL26]] },
    { "F", "24-26 Southern Barrens/Stonetalon", 24, 26, "26-28 Ashenvale", "", [[
#o;X1013;DSFK
#o;X1014;DSFK
#o;X1098;DSFK
#o;w1454,-4313,1676,;f22;n587;Z1454,1
w1456,25,-1253,;qa868;n588
?ROGUE;#o;w1456,104,-1308,;r6762;n589;x{24,0,1
?ROGUE;w1456,104,-1308,;r1833;n589;x{26,0,1
?SHAMAN/WARRIOR/PALADIN;#o;w1456,-48,-1248,;V;M{3.0195;e;e;n590
?HUNTER/WARRIOR;#WL1;w1456,-123,-1394,80<HUNTER;w1456,-123,-1394,80<WARRIOR
?HUNTER;w1456,-100,-1455,;r14262;n591;x{24,0,1
?HUNTER;#o;w1456,-100,-1455,;r3045;n591;x{26,0,1
?HUNTER;#LL1;w1456,-48,-1435,;r24558;n592
?WARRIOR;w1456,-84,-1445,;r5308;n593;x{24,0,1
?WARRIOR;#o;#LL2;w1456,-81,-1458,;r6178;n594;x{26,0,1
?DRUID;#W+;w1456,-213,-1065,80
?DRUID;w1456,-282,-1040,;R;t31;n595;qo31
?HUNTER;#o;w1456,26,-1168,;V;e;e;n596;M{1.9467
?HUNTER;w1456,26,-1168,;o3030,1600,98093<HUNTER;n596
#W+;w1456,223,-1079,40;w1456,219,-1051,10
w1456,278,-996,;t1067;a1086;n201;qd1066
?PRIEST;w1456,252,-956,;r3747;n597;x{24,0,1
?PRIEST;#o;w1456,252,-956,;r992;n597;x{26,0,1
?MAGE;w1456,279,-951,;r8400;n598;x{24,0,1
?MAGE;#o;w1456,279,-951,;r120;n598;x{26,0,1
?PALADIN;w1456,254,-950,;r5588;n599;x{24,0,1
?PALADIN;#o;w1456,254,-950,;r10298;n599;x{26,0,1
?SHAMAN;w1456,270,-980,;r905;n600;x{24,0,1
?SHAMAN;#o;w1456,270,-980,;r8190;n600;x{26,0,1
w1456,207,-997,;r3278;n601
#o;#WL3;X264
#o;#WL3;X3301
w1456,-57,-1208,;a1195;n602
w1456,-48,-1178,;a97538;n603
#LL3;#WL4;w1456,26,-1197,;f77;n604;Z1413,
w1413,-1891,-2392,;a879;n605
w1413,-1899,-2392,;a97250;n606
w1413,-1922,-2383,;n607
?WARRIOR;w1413,-1904,-2402,;t1823;a1824;n608
#LL4;w1413,-1996,-2376,;B609;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n610;b378;qa879
#l;w1413,-1900,-2624,0;w1413,-2016,-2650,0;w1413,-2400,-2398,0;w1413,-2364,-2537,0;w1413,-1900,-2624,80;w1413,-2016,-2650,80;w1413,-2364,-2537,80;w1413,-2400,-2398,80;o5102,1,884;a884;U5102;m611
?WARRIOR;#l;w1413,-1954,-3055,0;w1413,-1954,-3055,50;w1413,-1823,-3038,50;w1413,-1650,-3093,50;w1413,-1669,-3242,50;w1413,-1711,-3271,50;w1413,-1822,-3256,50;w1413,-1976,-3269,50;c1824,1;m612;m613;m614;m615
?WARRIOR;w1413,-1904,-2402,;t1824;n608
#W+;o5138,1,897;a897;U5138;m616
#l;#LL5;w1413,-1725,-3107,0;w1413,-1941,-3107,60;w1413,-1725,-3107,60;w1413,-1731,-3192,60;w1413,-1974,-3276,60;w1413,-2180,-3124,60;w1413,-2282,-3122,60;w1413,-1725,-3107,60;c868,1;qo868;l27
#W+;a843;n617;l28
w1413,-2234,-3632,;a98093;n618
#WL6;c98093,2;m619;c98093,1;m620
#WL7;o5103,1,885;a885;U5103;m621
#l;#LL8;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;a843;n617;l28
?SHAMAN;#W+;w1413,-1777,-3618,15
?SHAMAN;w1413,-1777,-3618,;t1536;a1534;n622
#WL9;o5093,1,893;m623;m624;o5092,1,893;m625;o5094,1,893;m626
#l;#LL6;w1413,-1842,-3794,45;w1413,-1827,-3824,45;w1413,-1839,-3818,45;w1413,-1852,-3824,45;w1413,-1867,-3846,45;w1413,-1903,-3826,45;w1413,-1947,-3813,45;w1413,-1990,-3824,45;w1413,-1984,-3854,45;w1413,-1920,-3857,45;w1413,-1851,-3890,45;w1413,-1814,-3887,45;w1413,-1798,-3858,45;w1413,-1784,-3825,45;w1413,-1759,-3826,45;w1413,-1716,-3808,45;w1413,-1699,-3784,45;w1413,-1742,-3724,45;w1413,-1783,-3722,45;w1413,-1801,-3733,45;w1413,-1815,-3756,45;w1413,-1879,-3705,45;w1413,-1926,-3716,45;w1413,-1949,-3738,45;w1413,-1942,-3776,45;w1413,-1920,-3784,45;c879,1;m627
#LL9;w1413,-1462,-3840,20;w1413,-1445,-3830,;c879,3;m628
#WL10;o5093,1,893;m623;m624
#l;#LL11;w1413,-1691,-3712,0;w1413,-1691,-3712,50;w1413,-1645,-3690,50;w1413,-1581,-3704,50;w1413,-1554,-3774,50;w1413,-1523,-3833,50;w1413,-1486,-3849,50;w1413,-1595,-3855,50;w1413,-1586,-3947,50;w1413,-1682,-3947,50;o5092,1,893;m625;o5094,1,893;m626
#LL10;w1413,-1823,-4024,;c879,2;m629
#l;#LL7;w1413,-1986,-3785,0;w1413,-1845,-4042,15;w1413,-1851,-4018,15;w1413,-1874,-3999,15;w1413,-1858,-3973,15;w1413,-1846,-3953,15;w1413,-1821,-3945,15;w1413,-1811,-3849,40;w1413,-1850,-3795,40;w1413,-1853,-3861,40;w1413,-1903,-3872,40;w1413,-1945,-3815,40;w1413,-1986,-3785,40;w1413,-1845,-4042,15;w1413,-1851,-4018,15;w1413,-1874,-3999,15;w1413,-1858,-3973,15;w1413,-1846,-3953,15;w1413,-1821,-3945,15;w1413,-1811,-3849,40;w1413,-1850,-3795,40;w1413,-1853,-3861,40;w1413,-1903,-3872,40;w1413,-1945,-3815,40;w1413,-1986,-3785,40;o5093,1,893;m623;m624
#W+;c843,1;m630;c843,2;m631;qo843
#l;w1413,-2276,-4211,0;w1413,-2191,-4133,15;w1413,-2184,-4178,15;w1413,-2235,-4176,15;w1413,-2276,-4211,15;c843,3;m632;qo843
#l;w1413,-2162,-4129,0;w1413,-2162,-4129,40;w1413,-2168,-4180,40;w1413,-2201,-4175,40;w1413,-2285,-4221,40;w1413,-2244,-4161,40;w1413,-2235,-4121,40;w1413,-2177,-4063,40;w1413,-2132,-4078,40;w1413,-2139,-4186,40;c843,1;m630;c843,2;m631;qo843
#WL12;c98093,2;m619;c98093,1;m620
#WL12;w1413,-2161,-3749,45;w1413,-2162,-3774,45;o5103,1,885;a885;U5103;m621
#l;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;t843;a846;n617;qc843
#o;#l;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;a846;n617;qd843
#LL12;#WL13;w1413,-2305,-4096,110;qd843
#WL14;c846,1;c846,2;c846,3;m633;m634;m635;G0;qd843
w1413,-2336,-4219,;a857;n636;qd843;G3
#W+;w1413,-2343,-4095,8;w1413,-2348,-4103,8;w1413,-2381,-4095,8;w1413,-2396,-4091,8;w1413,-2386,-4082,6;qd843;G
w1413,-2356,-4080,;c857,1;qd843;G3
#W+;w1413,-2386,-4082,8;w1413,-2396,-4091,8;w1413,-2381,-4095,8;w1413,-2348,-4103,8;w1413,-2343,-4095,8;w1413,-2317,-4105,20;qd843;G
#LL14;w1413,-2336,-4219,;t857;n636;qc857;G
#l;#LL13;w1413,-2338,-4087,0;w1413,-2338,-4087,30;w1413,-2330,-4064,30;w1413,-2371,-4047,30;w1413,-2365,-4077,30;w1413,-2390,-4090,30;w1413,-2352,-4108,30;c846,1;c846,2;c846,3;m633;m634;m635;qd843
#WL15;o5103,1,885;a885;U5103;m621
#WL16;c98093,2;m619;c98093,1;m620
#l;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;t846;a849;n617;qd843
w1413,-2137,-4173,;c849,1;qd843
#l;#LL15;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;t849;n617;qd843
#l;#LL16;w1413,-1922,-3712,0;w1413,-1922,-3712,60;w1413,-1880,-3723,60;w1413,-1749,-3843,60;w1413,-1770,-3871,60;w1413,-2162,-3774,60;w1413,-2161,-3749,60;w1413,-1913,-3440,60;o5103,1,885;a885;U5103;m621
#l;w1413,-2189,-3829,0;w1413,-2189,-3829,70;w1413,-1936,-3638,70;w1413,-1921,-3434,70;w1413,-2187,-3371,70;c98093,2;m619;c98093,1;m620
w1413,-2234,-3631,;t98093;n618
w1413,-2350,-3588,;c97250,1;m637;c97250,2;m638
w1413,-2492,-3706,100;Z1445,;qa906
#WL17;w1445,-2584,-3620,40;w1445,-2670,-3531,40;w1445,-2714,-3463,40;w1445,-2736,-3388,40;w1445,-2798,-3351,40;w1445,-2776,-3237,40;w1445,-2723,-3126,40;w1445,-2899,-3144,120;s496
?WARRIOR/SHAMAN;#o;w1445,-2874,-3146,;V;M{4.3117;n639;e;e;qa906
w1445,-2891,-3096,;V;n640;qa906
w1445,-2891,-3096,;o16112,1,873;o16113,1,873;o16084,1,873;n640;qa906
#WL18;w1445,-2842,-3149,;P641;f77;n642;Z1413,;H{0
w1445,-2842,-3149,;P641;n642;Z1413,;H}0
#LL17;#WL18;h;U6948;H}0
w1413,-1947,-2284,;a893;t893;a1153;n643;x{25,0,1
#o;#LL18;w1413,-1947,-2284,;a893;t893;n643
w1413,-1923,-2382,;a884;t884;i5102,1;n607
w1413,-1923,-2382,;a885;t885;n607;i5103,1
w1413,-1923,-2382,;a897;t897;i5138,1;n607
w1413,-1899,-2392,;t97250;n606;qc97250
w1413,-1890,-2392,;t879;a906;n605
#W+;w1413,-1881,-2384,;f25;n644;S380,0
w1413,-2596,-473,;t906;n645
w1413,-2552,-389,;t868;n646;qc868
#o;X868;qo868
w1413,-2645,-407,;B647;n648;b380;qa1096
?ROGUE;w1413,-2585,-428,;V;n649;S380,1
?PRIEST/MAGE/WARLOCK;#WL20;w1413,-2596,-437,;f80;S392,0;n650
?PRIEST/MAGE/WARLOCK;#o;w1413,-4049,-1351,;t874;a873;n651;qo874;e;e
?PRIEST/MAGE/WARLOCK;#o;w1413,-4049,-1351,;a873;n651;qd874;e;e
?PRIEST/MAGE/WARLOCK;#l;#o;w1413,-4032,-1538,0;w1413,-3937,-1789,0;w1413,-3822,-2005,0;w1413,-4042,-1447,50;w1413,-4032,-1538,50;w1413,-3937,-1789,50;w1413,-3822,-2005,50;c873,1;m652;qd874;e;e
?PRIEST/MAGE/WARLOCK;#LL20;#o;w1413,-4049,-1351,;t873;n651;qc873;e;e
?PRIEST/MAGE/WARLOCK;#o;#WL21;w1413,-2596,-437,;f29;n650;Z1442,;S380,1<PRIEST/MAGE/WARLOCK
?PRIEST/MAGE/WARLOCK;w1413,-3770,-898,;f29;n653;S380,0;Z1442,
#o;l27
w1442,1004,950,;a1087;n654
w1442,936,927,;a6282;a86576;n655
w1442,928,1016,;t6401;a6301;n656;qo6401
w1442,931,1015,;a6301;n656
w1442,928,894,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n657;qa6301;S460,1
#LL19;w1442,921,911,;V;n658;qa6301;S460,1
#WL21;w1442,834,908,30;w1442,857,875,30;w1442,896,837,30;w1442,940,831,30
w1442,933,825,;a6393;a6562;n227;qa6562
#LL21;w1442,933,825,;a6393;n227
?!WARLOCK;w1442,361,452,;a6284
?!WARLOCK;#l;w1442,570,574,0;w1442,712,513,50;w1442,684,583,50;w1442,570,574,50;c6284,1;m659
#W+;w1442,365,878,100
w1442,365,878,;t1092;n660;qo1092;G
w1442,365,878,;t1095;a1096;n660;qo1095
#o;w1442,365,878,;a1096;n660;qd1094
w1442,266,1213,80;w1442,300,1234,80;w1442,332,1219,80;w1442,325,1174,80;w1442,268,1156,80;w1442,262,1136,80;w1442,239,1122,80;w1442,203,1090,80;w1442,170,1085,80;w1442,134,1067,80;w1442,102,1078,80;w1442,65,1060,80;w1442,36,1054,80;w1442,3,1083,80;w1442,-23,1085,80;w1442,-64,1094,80;w1442,-100,1092,80;w1442,-161,1070,80;w1442,-198,1086,80;w1442,-213,1118,80;w1442,332,1219,80;w1442,-203,1089,;c1068,2;m661;qd1062
#W+;c1068,1;m662;qd1062
w1442,0,1437,;U5638;c1086,1;qd1066
w1442,-35,1390,80;w1442,-3,1388,80;w1442,37,1448,80;w1442,134,1451,80;w1442,134,1421,80;w1442,148,1400,80;w1442,100,1415,80;w1442,85,1398,80;w1442,80,1363,80;w1442,66,1344,80;w1442,24,1332,80;w1442,11,1300,80;w1442,-9,1302,80;w1442,-20,1323,80;w1442,-95,1302,80;w1442,-146,1401,80;w1442,-183,1333,80;w1442,-219,1338,80;w1442,-241,1434,80;w1442,-234,1502,80;w1442,80,1379,80;w1442,-47,1398,;c1068,1;m662;qd1062
#W+;w1442,-114,1627,50;w1442,-67,1687,50;w1442,-5,1689,50;w1442,93,1678,50
w1442,97,1606,20;w1442,147,1621,20;w1442,182,1604,;c1096,1;m663;qd1094
w1442,184,1609,;V;n664;qo1096
w1442,365,878,;t1092;n660;qd1090;G
w1442,365,878,;t1096;n660;qc1096
w1442,941,925,;t6284;n655;qc6284
#WL22;c97538,1
#WL22;w1442,896,1482,50;w1442,817,1507,50;w1442,792,1629,50;w1442,812,1732,50;w1442,918,1745,50;c6301,1
#W+;w1442,968,2022,80;w1442,1020,2139,80;w1442,1107,2365,80;c1058,3;m665
#LL22;w1442,1214,2395,40;qo1087,1058
#WL23;c1087,1;m666;c1087,2;m667;c1087,3;m668
#WL24;c1058,1;m669
#WL25;c1058,4;m670;m671
#l;#LL23;w1442,1671,2566,0;w1442,1695,2507,50;w1442,1738,2608,50;w1442,1664,2592,50;w1442,1618,2651,50;w1442,1552,2660,50;w1442,1671,2566,50;c1058,2;m672
#l;#LL25;w1442,1564,2505,0;w1442,1564,2505,40;w1442,1513,2417,40;w1442,1439,2419,40;w1442,1404,2434,40;w1442,1382,2501,40;w1442,1393,2552,40;w1442,1476,2582,40;w1442,1517,2554,40;c1087,1;m666;c1087,2;m667;c1087,3;m668
#l;#LL24;w1442,1587,2532,0;w1442,1587,2532,60;w1442,1457,2306,60;c1058,4;m670;m671
#l;w1442,1605,2257,0;w1442,1634,2389,50;w1442,1605,2257,50;w1442,1499,2294,50;w1442,1411,2255,50;w1442,1360,2329,50;w1442,1302,2360,50;c1058,1;m669
#l;w1442,1072,2235,0;w1442,1072,2235,50;w1442,1075,2149,50;w1442,987,2047,50;c1058,3;m665
#o;#W+;c97538,1
#l;w1442,905,1739,0;w1442,817,1448,0;w1442,1002,1591,0;w1442,783,1703,40;w1442,777,1621,40;w1442,719,1529,40;w1442,818,1508,40;w1442,817,1448,40;w1442,857,1488,40;w1442,952,1522,40;w1442,1010,1512,40;w1442,1002,1591,40;w1442,949,1695,40;c6301,1
#l;w1442,937,1669,0;w1442,937,1669,40;w1442,886,1502,40;w1442,809,1550,40;w1442,801,1621,40;w1442,834,1695,40;c97538,1
#WL26;w1442,1164,1535,50;w1442,1381,1507,60;w1442,1544,1016,80
#W+;c6393,1;m673;m674;m675
#l;#LL26;w1442,1800,847,0;w1442,1582,915,60;w1442,1703,944,60;w1442,1786,881,60;w1442,1860,824,60;w1442,1896,706,60;w1442,1910,645,60;w1442,1782,588,60;w1442,1539,595,60;w1442,1460,696,60;w1442,1525,851,60;w1442,1588,925,60;w1442,1800,847,60;c6282,1;m676;c6282,2;m677;c6282,3;m678;c6282,4;m679;c86576,1;m679;m678;m677;m676
#WL27;w1442,1396,710,30;w1442,1313,642,30;w1442,1234,634,30;w1442,1191,754,30;w1442,1120,789,30;w1442,1064,849,30;S460,0
w1442,1004,950,;t1087;a1088;n654
#LL27;w1442,931,1015,;t6301;a6381;n656
w1442,941,925,;t6282;a6283;n655
w1442,928,894,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n657;qa6381;S460,1
w1442,921,911,;V;n658;qa6381;S460,1
#W+;w1442,764,965,50
#W+;w1442,754,1212,25;w1442,788,1195,25;w1442,795,1162,25;w1442,1034,1176,25;w1442,1132,1153,25
w1442,1257,1204,;t79192;a79980;qo79192
#o;w1442,1256,1205,;a79980;qd79192
#W+;w1442,1283,1262,15
w1442,1311,1296,;t79980;a79974;qo79980
#o;w1442,1311,1296,;a79974;qd79980
#WL28;w1442,1326,1310,25;w1442,1349,1301,30;S465,0;qd79980
#WL28;w1442,1082,844,30;w1442,1131,785,30;w1442,1191,751,30;w1442,1231,635,30;w1442,1400,713,80;S465,0;qa79980
#WL28;c6381,1
#W+;c6393,1;m673;m674;m675
w1442,1744,901,;c6283,1;m680;i216619,1
#o;#LL28;w1442,1744,901,;c6283,1;m680;i216619,{1
#W+;c6381,1
#l;w1442,1691,607,0;w1442,1691,607,60;w1442,1593,623,60;w1442,1500,539,60;w1442,1588,839,60;w1442,1563,957,60;w1442,1753,732,60;c6393,1;m673;m674;m675
#l;w1442,1688,825,0;w1442,1771,715,40;w1442,1827,674,40;w1442,1798,594,40;w1442,1756,611,40;w1442,1671,635,40;w1442,1600,542,40;w1442,1551,564,40;w1442,1562,667,40;w1442,1485,704,40;w1442,1487,792,40;w1442,1575,921,40;w1442,1688,825,40;c6381,1
#WL29;w1442,1396,710,30;w1442,1313,642,30;w1442,1234,634,30;w1442,1191,754,30;w1442,1120,789,30;w1442,1064,849,30
w1442,940,831,;t86576;n681
w1442,933,825,;t6393;n227;qc6393
w1442,941,925,;t6283;a5881;n655;qc6283
#o;w1442,941,925,;a5881;n655
#LL29;w1442,931,1015,;t6381;n656
#W+;s2539
w1442,-394,-272,;t1058;n682;qc1058
#o;w1442,-394,-272,;t1060;n682;qo1060
w1413,-950,-271,;t1068;n683;qc1068
?DRUID;#WL30;Z1450,;H}0
?DRUID;#o;w1450,-2594,7867,;r1850;n684;x{26,0,1;H}0
?DRUID;#LL30;w1450,-2594,7867,;r3029;n684;x{28,0,1;H}0
?!MAGE;w1413,-2645,-407,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648
#o;#LL31
w1413,-2596,-437,;f23;Z1413,1;n650;r3567<MAGE
?MAGE;Z1454,;r3567
w1454,-4376,1628,;n685;qa6504
w1454,-4460,1685,;n251;o16645,1,6504;o16646,1,6504;o16647,1,6504;o16648,1,6504;o16649,1,6504;o16650,1,6504;o16651,1,6504;o16652,1,6504;o16653,1,6504;o16654,1,6504;o16655,1,6504;o16656,1,6504
?HUNTER;#o;w1454,-4776,1914,;V;e;e;n686;M{1.9467
?HUNTER;w1454,-4776,1914,;o3030,1800,549<HUNTER;n686
#W+;w1454,-4048,1698,80;w1454,-3900,1681,30;z1413;Z1413,;Z1440,
#W+;w1414,-3836,1650,15;w1440,-3752,1746,40;w1440,-3691,1838,40;w1440,-3632,1937,40;w1440,-3597,2032,40;w1440,-3570,2141,25
w1440,-3482,2056,40;w1440,-3311,2034,40;w1440,-2907,2045,40;w1440,-2540,2232,30;S431,0]] },
    { "F", "26-28 Ashenvale", 26, 28, "28-30 Thousand Needles", "", [[
#o;X1058
#o;X1068
#o;X1095
?!HUNTER;w1440,-2555,2311,;t235;t742;t6382;t6383;n694
?skip;w1440,-2567,2342,;B695;n696;b431;D!BFD
w1440,-2567,2342,;B695;n696;b431;qa25;DBFD
w1440,-2548,2366,;a25;n697
w1440,-2513,2309,;a6441;n698;l28
?!HUNTER;w1440,-2520,2306,;p61;n699;qa25
?HUNTER;#WL1;w1440,-2532,2327,;n700
?HUNTER;#l;w1440,-2066,2188,0;w1440,-2286,2196,0;w1440,-2286,2196,50;w1440,-2255,2346,50;w1440,-2142,2259,50;w1440,-2066,2188,50;r16830;m701;r17264;m702;x{27,0,1
?HUNTER;#o;#l;#LL1;w1440,-2066,2188,0;w1440,-2255,2346,50;w1440,-2142,2259,50;w1440,-2066,2188,50;r16830;m701
?HUNTER;w1440,-2532,2327,;n700;Z1440,1
w1440,-2400,2055,;a6503;n692
#WL2;w1440,-2337,1938,;a6504;t6504;n703
#WL2;w1440,-2639,1911,0;o16305,1,2;a2;m704;U16305
?HUNTER;#W+;r19885
#l;#LL2;w1440,-2691,2075,0;w1440,-2691,2075,15;w1440,-2684,2020,15;w1440,-2697,1958,15;w1440,-2669,1920,15;w1440,-2658,1970,15;w1440,-2637,1958,15;w1440,-2589,2009,15;w1440,-2545,1947,15;w1440,-2507,1969,15;w1440,-2490,2003,15;w1440,-2457,1976,15;w1440,-2398,1882,15;w1440,-2447,1842,15;w1440,-2483,1883,15;w1440,-2470,1804,15;w1440,-2530,1812,15;w1440,-2559,1789,15;c6503,1;m705
#l;w1440,-2812,2147,0;w1440,-2812,2147,45;w1440,-2794,2139,45;w1440,-2775,2123,45;w1440,-2761,2099,45;w1440,-2736,2058,45;w1440,-2689,2023,45;w1440,-2679,1990,45;w1440,-2640,1984,45;w1440,-2617,1980,45;w1440,-2588,1978,45;w1440,-2529,1959,45;w1440,-2506,1957,45;w1440,-2481,1959,45;w1440,-2457,1964,45;w1440,-2421,1978,45;o16305,1,2;a2;m704;U16305
?!HUNTER;#o;w1413,-2253,1246,;a3513;t3513;n687;i10621,1
?!HUNTER;w1440,-2241,1779,;a6544;n688
?!HUNTER;w1440,-2111,1809,60;w1440,-2052,1776,20;w1440,-2007,1777,10;w1440,-2037,1777,;c6544,1;m689;m690;m691
#WL3;s421;qo25
#WL3;c25,1;m706
#W+;o16408,1,1918;a1918;U16408;m707
w1440,-1122,1999,;c25,2
#l;#LL3;w1440,-1109,2000,40;w1440,-1070,1995,40;w1440,-1056,1986,40;w1440,-1043,1966,40;w1440,-1023,1965,40;w1440,-994,1958,40;w1440,-983,1952,40;w1440,-957,1950,40;w1440,-943,1957,40;w1440,-943,1957,0;o16408,1,1918;a1918;U16408;m707
#l;w1440,-1089,1992,0;w1440,-1089,1992,50;w1440,-1093,1977,50;w1440,-1122,1951,50;w1440,-1154,1953,50;w1440,-1195,1968,50;w1440,-1210,1966,50;w1440,-1214,1941,50;w1440,-1226,1932,50;w1440,-1265,1949,50;w1440,-1306,1938,50;w1440,-1309,1921,50;w1440,-1303,1902,50;w1440,-943,1957,50;c25,1;m706
#l;w1440,-825,2026,0;w1440,-825,2026,40;w1440,-799,2056,40;w1440,-749,2044,40;w1440,-727,2032,40;w1440,-710,2048,40;w1440,-696,2070,40;w1440,-691,2081,40;w1440,-688,2115,40;w1440,-619,2127,40;w1440,-593,2159,40;w1440,-586,2223,40;w1440,-596,2254,40;o16303,1,23;a23;m708;U16303
?SHAMAN;w1440,-235,2080,;c1534,1;U7767
#WL4;w1440,-352,2508,70;w1440,-269,2616,40;w1440,-130,2686,100;S2301,0;m709
#WL5;w1440,994,3374,100
#W+;w1440,994,3374,;p58;n710
#LL5;t6562;n228;w1440,1033,3355,;a216;n711;w1440,1014,3346,;a6462;n712;w1440,1028,3333,
#WL6;c216,2;m713;c216,1;m714
#LL4;w1440,-423,3386,200;m709;S2301,0;qo216
#LL6;w1440,-530,3496,40;qo6462
#l;w1440,-629,3396,0;w1440,-629,3396,20;w1440,-651,3412,20;w1440,-685,3436,20;w1440,-708,3407,20;w1440,-709,3378,20;w1440,-743,3381,20;w1440,-769,3362,20;w1440,-706,3348,20;w1440,-702,3301,20;c6462,1
w1440,-693,3346,;a6482;a1;n715
w1440,-533,3256,0;w1440,-646,3396,20;w1440,-623,3433,20;w1440,-573,3481,20;w1440,-507,3494,20;w1440,-456,3414,30;w1440,-451,3347,30;w1440,-533,3256,;c6482,1;n715
#l;w1440,-362,3443,0;w1440,-486,3347,40;w1440,-370,3264,40;w1440,-362,3443,40;w1440,-266,3194,40;w1440,-137,3164,40;w1440,-178,3029,40;w1440,-87,2966,40;w1440,-362,3443,40;c216,2;m713;c216,1;m714
#W+;w1440,-1646,2525,100;qo1195
#W+;w1440,-1313,2583,40;w1440,-1338,2581,40;w1440,-1417,2562,40;w1440,-1357,2577,40;w1440,-1460,2555,40;w1440,-1507,2543,40;w1440,-1539,2541,40;w1440,-1551,2524,40;w1440,-1618,2519,40;w1440,-1583,2518,40;w1440,-1639,2524,40;w1440,-1654,2537,40;w1440,-1691,2550,40;w1440,-1708,2568,40;w1440,-1717,2588,40;w1440,-1734,2608,40;w1440,-1750,2620,40;w1440,-1788,2658,40;w1440,-1814,2692,40;o16304,1,24;a24;m716;U16304
#l;w1440,-1649,2518,0;w1440,-1649,2518,40;w1440,-1684,2552,40;w1440,-1718,2579,40;w1440,-1750,2626,40;w1440,-1783,2642,40;w1440,-1819,2676,40;w1440,-1817,2782,40;w1440,-1905,2745,40;o5867,1,1195;m717
#LL7;w1440,-1814,2692,40;w1440,-1788,2658,40;w1440,-1750,2620,40;w1440,-1734,2608,40;w1440,-1717,2588,40;w1440,-1708,2568,40;w1440,-1691,2550,40;w1440,-1654,2537,40;w1440,-1639,2524,40;w1440,-1618,2519,40;w1440,-1583,2518,40;w1440,-1551,2524,40;w1440,-1539,2541,40;w1440,-1507,2543,40;w1440,-1460,2555,40;w1440,-1417,2562,40;w1440,-1357,2577,40;w1440,-1338,2581,40;w1440,-1313,2583,40;w1440,-1898,2759,40;w1440,-1898,2759,0;o16304,1,24;a24;m716;U16304
w1440,-1879,2700,;c1088,1;n718;qo1088
w1440,-1932,2976,50;qo6441
#W+;w1440,-2041,2989,50;w1440,-2166,2723,80
#l;w1440,-2213,2700,0;w1440,-2151,2685,50;w1440,-2117,2619,50;w1440,-2116,2582,50;w1440,-2119,2548,50;w1440,-2118,2506,50;w1440,-2150,2477,50;w1440,-2170,2505,50;w1440,-2184,2538,50;w1440,-2217,2581,50;w1440,-2274,2619,50;w1440,-2258,2648,50;w1440,-2213,2700,50;c6441,1;m719;m720;m721;qo6441
w1440,-1772,1871,;c1195,1;U5867
w1440,-2400,2055,;t6503;n692
#s;#WL8;s2797;DBFD
#l;w1440,-2812,2147,0;w1440,-2812,2147,45;w1440,-2794,2139,45;w1440,-2775,2123,45;w1440,-2761,2099,45;w1440,-2736,2058,45;w1440,-2689,2023,45;w1440,-2679,1990,45;w1440,-2640,1984,45;w1440,-2617,1980,45;w1440,-2588,1978,45;w1440,-2529,1959,45;w1440,-2506,1957,45;w1440,-2481,1959,45;w1440,-2457,1964,45;w1440,-2421,1978,45;o16305,1,2;a2;m704;U16305
?!HUNTER;w1440,-2512,2272,;t6544;n693;qc6544
w1440,-2513,2309,;t6441;n698;qc6441
w1440,-2548,2366,;t25;t1918;a824;n697
w1440,-2574,2332,;t6482;n722
w1440,-2555,2311,;t2;t24;t23;t247;n694;qo2
#o;w1440,-2555,2311,;t24;t23;t247;n694;qd2
w1440,-2555,2311,;t24;t23;n694
?HUNTER;#o;#WL9;w1440,-2532,2327,;n700
?HUNTER;#o;#l;w1440,-2066,2188,0;w1440,-2286,2196,0;w1440,-2286,2196,50;w1440,-2255,2346,50;w1440,-2142,2259,50;w1440,-2066,2188,50;r16830;m701;r17264;m702;x{27,0,1
?HUNTER;#o;#l;#LL9;w1440,-2066,2188,0;w1440,-2255,2346,50;w1440,-2142,2259,50;w1440,-2066,2188,50;r16830;m701
#WL10;w1440,-2520,2306,;F723;n699;S2897,0
w1440,1014,3346,;t216;n711
w1440,1028,3333,;t6462;n712
w1440,1033,3355,;t824;a6563;a6921;a6565;n228;DBFD;qd6564
w1440,1033,3355,;t824;a6563;a6921;n228;DBFD
w1440,1033,3355,;t824;n228;D!BFD
?skip;w1440,1033,3355,;t824;a6563;a6921;n228;D!BFD
#o;#LL10
w1414,915,4157,100;DBFD
#W+;c6563,1;DBFD;qo6563
#l;w1414,897,4248,0;w1414,945,4174,20;w1414,897,4248,20;w1414,911,4314,20;w1414,875,4319,20;w1414,816,4250,20;w1414,746,4221,20;w1414,680,4248,20;o16790,1,6564;a6564;m229;U16790;DBFD
#l;w1414,750,4186,0;w1414,680,4248,20;w1414,746,4221,20;w1414,816,4250,20;w1414,875,4319,20;w1414,911,4314,20;w1414,897,4248,20;w1414,945,4174,20;w1414,750,4186,20;c6563,1;DBFD;qo6563
#LL8;w1414,742,4248,;s2797;DBFD
a6561;n230;DBFD
c6565,1;m231;qo6565;DBFD
#W+;c6921,1;qo6921;DBFD
o16782,1,6782;a6922;m232;U16782;DBFD
c6921,1;qo6921;DBFD
c6561,1;m233;qo6561;DBFD
#WL11;h;U6948;b431;S431,0;DBFD
#LL11;w1440,-2520,2306,;F723;n724;S2897,0;DBFD
w1440,1033,3355,;t6564;n228;DBFD;qo6564
w1440,1033,3355,;t6565;n228;DBFD;qc6565
w1440,1033,3355,;t6563;n228;DBFD;qc6563
w1440,1033,3355,;t6921;n228;DBFD;qc6521
w1440,1033,3355,;t6922;n228;DBFD;qc6922
?skip;w1414,915,4157,100;D!BFD
?skip;#W+;c6563,1;qo6563;D!BFD
?skip;#l;w1414,897,4248,0;w1414,945,4174,20;w1414,897,4248,20;w1414,911,4314,20;w1414,875,4319,20;w1414,816,4250,20;w1414,746,4221,20;w1414,680,4248,20;o16790,1,6564;a6564;m229;U16790;D!BFD
?skip;#l;w1414,750,4186,0;w1414,680,4248,20;w1414,746,4221,20;w1414,816,4250,20;w1414,875,4319,20;w1414,911,4314,20;w1414,897,4248,20;w1414,945,4174,20;w1414,750,4186,20;c6563,1;qo6563;D!BFD
?skip;w1414,742,4248,;s2797;D!BFD
?skip;#WL12;D!BFD
?skip;#W+;c6921,1;qo6921;D!BFD
?skip;#LL12;o16782,1,6782;a6922;m232;U16782;D!BFD
?skip;c6921,1;qo6921
?skip;#WL13;h;H}2;U6948;b431;S431,0;D!BFD
?skip;#o;#WL13;s431;H{0;b431;D!BFD
?skip;#LL13;w1440,-2520,2306,;F723;n699;S2897,0;D!BFD
?skip;w1440,1033,3355,;t6564;n228;qo6564;D!BFD
?skip;w1440,1033,3355,;t6563;n228;qc6563;D!BFD
?skip;w1440,1033,3355,;t6921;n228;qc6521;D!BFD
?skip;w1440,1033,3355,;t6922;n228;qc6922;D!BFD
?ROGUE/WARLOCK;#WL14;w1440,994,3374,;f23;n710;Z1454,
?ROGUE;w1454,-4296,1763,;r8687;n725;x{28,0,1
?WARLOCK;w1454,-4363,1835,;r1456;n387;x{26,0,1
?WARLOCK;#o;w1454,-4363,1835,;r6217;n387;x{28,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
?WARLOCK;#o;w1454,-4300,1821,;o5347,1,;M{1.5713;e;e;n727;Z1454,1
?skip;w1454,-4313,1676,;f22;n587;Z1454,1
?ROGUE/WARLOCK;#o;#LL14
?skip;#o;w1440,994,3374,;f22;n710;Z1440,1
?DRUID;#WL15;Z1450,
?DRUID;#o;w1450,-2594,7867,;r1850;n684;x{26,0,1
?DRUID;#LL15;w1450,-2594,7867,;r3029;n684;x{28,0,1
h;b380;S380,0;U6948;D!BFD
#WL16;w1413,-2596,-437,;F728;Z1442,;n650;D!BFD
#WL16;w1440,994,3374,;F728;n710;DBFD;Z1440,1
?skip;#WL16;w1454,-4313,1676,;F728;n587;Z1454,1
?skip;#o;#WL16;w1440,994,3374,;F728;n710;Z1440,1
#LL16;w1442,1000,947,;t1088;n654;qc1088
#o;X1088;qo1088]] },
    { "F", "28-30 Thousand Needles", 28, 30, "30-33 Hillsbrad/Arathi", "", [[
?ROGUE;#o;#WL1;w1454,-4313,1676,;f22;n587;Z1454,1
?ROGUE;#o;#WL1;w1440,994,3374,;f22;n710;Z1440,1
w1442,1042,968,;f22;Z1456,;n729;Z1442,1
?!ROGUE;w1413,-2596,-437,;f22;Z1456,;n650;Z1413,1;D!BFD
?!ROGUE;#o;w1440,994,3374,;f22;n710;DBFD;Z1440,1
w1456,-225,-1088,;t6561;n234;qc6561;DBFD
?SHAMAN/WARRIOR/PALADIN;#o;w1456,-48,-1248,;V;M{3.0195;e;e;i12249,{1;n590;qa4821,4841,1149
?ROGUE;#o;w1456,-37,-1244,;o2526,1,5881;M{2.0353;n730;e;e;e;qa4821,4841,1149
?ROGUE;#o;#WL2;U2526;i2526,1;e;e;e;x{29,0,1
w1456,-56,-1209,;t1195;a1196;n602
w1456,-48,-1178,;t97538;n603;qc97538
?DRUID;w1456,-285,-1071,;r1850;n731;x{26,0,1
?DRUID;#o;w1456,-285,-1071,;r3029;n731;x{28,0,1
?DRUID;#o;w1456,-285,-1071,;r783;n731;x{30,0,1
w1456,-126,-1413,;a1131;n732
?HUNTER;w1456,-100,-1455,;r3045;n591;x{26,0,1
?HUNTER;#o;w1456,-100,-1455,;r14319;n591;x{28,0,1
?HUNTER;#o;w1456,-100,-1455,;r5384;n591;x{30,0,1
?HUNTER;w1456,-48,-1435,;r24559;n592;x{30,0,1
?WARRIOR;w1456,-84,-1445,;r6178;n593;x{26,0,1
?WARRIOR;#o;w1456,-84,-1445,;r7887;n593;x{28,0,1
?WARRIOR;#o;w1456,-81,-1458,;r7369;a1718;n594;x{30,0,1
w1456,38,-1300,;B237;b1638;qa1131,4821,4841,1149;n238
#WL3;w1456,223,-1079,40;w1456,219,-1051,10
w1456,279,-995,;t1086;n201;qc1086
?PRIEST;#o;w1456,252,-956,;r992;n597;x{26,0,1
?PRIEST;#o;w1456,252,-956,;r8104;n597;x{28,0,1
?PRIEST;w1456,252,-956,;r602;n597;x{30,0,1
?PALADIN;w1456,254,-950,;r10298;n599;x{26,0,1
?PALADIN;#o;w1456,254,-950,;r5614;n599;x{28,0,1
?PALADIN;#o;w1456,254,-950,;r1042;n599;x{30,0,1
?MAGE;#o;w1456,279,-951,;r120;n598;x{26,0,1
?MAGE;#o;w1456,279,-951,;r759;n598;x{28,0,1
?MAGE;w1456,279,-951,;r8412;n598;x{30,0,1
?MAGE;w1456,282,-968,;r3566;n733;x{30,0,1
?PALADIN;w1456,254,-950,;r10298;n599;x{26,0,1
?PALADIN;#o;w1456,254,-950,;r5614;n599;x{28,0,1
?PALADIN;#o;w1456,254,-950,;r1042;n599;x{30,0,1
?SHAMAN;#o;w1456,270,-980,;r943;n600;x{26,0,1
?SHAMAN;#o;w1456,270,-980,;r8053;n600;x{28,0,1
?SHAMAN;w1456,270,-980,;r556;n600;x{30,0,1
#o;#LL3
w1456,207,-997,;r3278;n734
w1456,207,-997,;r7928;n601
?HUNTER;#o;w1456,26,-1168,;V;e;e;n596;M{1.9467
?HUNTER;w1456,26,-1168,;o3030,1800,5881<HUNTER;n596;i3030,{1400
#o;X6561;DBFD
#o;X6565;DBFD
#o;X6563;DBFD
#o;X6921;DBFD
w1456,26,-1197,;f77;n604;Z1413,;qa4542
w1413,-1947,-2286,;a1153;n643
w1413,-1891,-2392,;i5075,10;n605;r783<DRUID;r2645<SHAMAN;r5118<HUNTER
?DRUID/SHAMAN/HUNTER;#o;w1413,-1891,-2392,;i5075,4;n605;r783<DRUID;r2645<SHAMAN;r5118<HUNTER
?SHAMAN;#W+;w1413,-1820,-3609,25;w1413,-1797,-3609,25;w1413,-1777,-3618,15
?SHAMAN;w1413,-1777,-3618,;t1534;a220;n622
#W+;w1413,-2327,-4122,50
w1413,-2336,-4219,;a857;n636;x{28,0,1
#W+;w1413,-2343,-4095,8;w1413,-2348,-4103,8;w1413,-2381,-4095,8;w1413,-2396,-4091,8;w1413,-2386,-4082,6
w1413,-2356,-4080,;c857,1;qo857
#W+;w1413,-2386,-4082,8;w1413,-2396,-4091,8;w1413,-2381,-4095,8;w1413,-2348,-4103,8;w1413,-2343,-4095,8;w1413,-2317,-4105,20
#LL4;w1413,-2336,-4219,;t857;n636;qc857
#W+;w1413,-1849,-4565,80
w1441,-1836,-4602,;t5881;n735;qo5881
w1441,-1852,-4617,;a4542;n736
w1441,-1840,-4664,30;qo4542
#W+;w1441,-2126,-4923,0;w1441,-2132,-4890,50;o12564,1,4881;a4881;U12564;m737
#W+;w1441,-2489,-5383,30
w1441,-2453,-5431,25;qa4821,4841,1149
w1441,-2444,-5453,;t4542;a4841;n738
w1441,-2457,-5457,;a5147
w1441,-2462,-5480,;t1196;a1197;n739
w1441,-2466,-5478,;a98069;a98070;n740
w1441,-2420,-5456,;V<!WARRIOR;V<WARRIOR;n741;qa4821,4841,1149;S484,1
?HUNTER;#o;w1441,-2408,-5453,;V;n742;M{2.7172;e;e;qa4821,4841,1149;S484,1
w1441,-2400,-5442,;a4821;n743
w1441,-2409,-5401,;a4767;n744
w1441,-2419,-5407,;p30;n745;qa4821,4841,1149;S484,1
#WL5;c4841,1;m746;c4841,2;m747;c4841,3;m748
#LL6;#WL5;w1441,-2375,-5058,20;qo1197
#WL5;#QL6;w1441,-2389,-5032,12;w1441,-2331,-4999,12;w1441,-2286,-4980,12;w1441,-2282,-4890,20
#LL5;#QL6;w1441,-2282,-4890,;c1197,1;m749
#W+;w1441,-2126,-4923,0;w1441,-2126,-4923,50;o12564,1,4881;a4881;U12564;m737
#l;w1441,-2331,-5048,0;w1441,-2331,-5048,50;w1441,-2245,-4988,50;w1441,-2212,-4977,50;w1441,-2149,-4922,50;w1441,-2179,-4991,50;w1441,-2183,-5017,50;w1441,-2163,-5050,50;w1441,-2212,-5080,50;w1441,-2239,-5112,50;w1441,-2243,-5179,50;w1441,-2296,-5156,50;w1441,-2318,-5113,50;w1441,-2376,-5161,50;w1441,-2412,-5170,50;w1441,-2442,-5252,50;w1441,-2511,-5198,50;w1441,-2570,-5244,50;w1441,-2606,-5176,50;w1441,-2551,-5153,50;w1441,-2506,-5149,50;w1441,-2452,-5149,50;w1441,-2388,-5092,50;c4841,1;m746;c4841,2;m747;c4841,3;m748
#W+;w1441,-2834,-5268,12;w1441,-2797,-5216,10;w1441,-2807,-5184,10
w1441,-2807,-5184,;a1149;n750
w1441,-1605,-4971,;c1149,1
w1441,-2807,-5184,;t1149;a1150;n750
#W+;w1441,-2913,-5445,20;c4821,1
#l;w1441,-2716,-5229,40;w1441,-2783,-5322,40;w1441,-2812,-5285,40;w1441,-2786,-5335,40;w1441,-2748,-5383,40;w1441,-2793,-5389,40;w1441,-2698,-5376,40;w1441,-3060,-5368,40;w1441,-3171,-5368,40;w1441,-3189,-5386,40;w1441,-3250,-5361,40;w1441,-3246,-5334,40;w1441,-3210,-5302,40;w1441,-3330,-5476,40;w1441,-3313,-5437,40;w1441,-3289,-5442,40;w1441,-3342,-5431,40;w1441,-3351,-5408,40;w1441,-3064,-5673,40;w1441,-3024,-5688,40;w1441,-2970,-5659,40;w1441,-3026,-5659,40;w1441,-3027,-5625,40;w1441,-3028,-5579,40;w1441,-3043,-5542,40;w1441,-3064,-5673,40;w1441,-3064,-5673,0;c1153,1;m751
#l;w1441,-2736,-5587,0;w1441,-2089,-5613,0;w1441,-2913,-5445,0;w1441,-2736,-5587,20;w1441,-2089,-5613,20;w1441,-2913,-5445,20;c4821,1
#W+;w1441,-2489,-5383,30
w1441,-2444,-5453,;t4841;a5064;n738
w1441,-2462,-5480,;t1197;n739;qc1197
w1441,-2400,-5442,;t4821;a4865;n743
?HUNTER;#o;w1441,-2408,-5453,;V;n742;M{2.7172;e;e;qa4767;S484,1
?HUNTER;w1441,-2408,-5453,;o3030,1800,4767;n742;S484,1
w1441,-2420,-5456,;V<!WARRIOR;V<WARRIOR;n741;S484,1;qa4767
?MAGE;w1441,-2420,-5456,;o17031,1,4767;n741
?MAGE;#o;w1441,-2460,-5477,;B752;n753;b484;qa4767;r3566
#LL7;w1441,-1647,-5429,12;w1441,-1694,-5471,12;w1441,-1634,-5471,12
#WL8;c98070,2;m754;c98070,1;m755;c98070,3;m756
#WL9;c98069,1
#LL8;w1441,-1584,-5606,15;w1441,-1608,-5598,15;w1441,-1573,-5587,;c1150,1;m757
#LL9;w1441,-1579,-5604,;c98070,2;m754;c98070,1;m755;c98070,3;m756
w1441,-1618,-5500,;c98069,1
#W+;c1131,1;m758
#LL10;#WL11;w1441,-1067,-4918,20;w1441,-1051,-4916,12;w1441,-1051,-4916,20
#WL12;#QL10;c4767,1
#WL11;#QL10;w1441,-1013,-5127,15;w1441,-1028,-5148,15;w1441,-1050,-5148,15;w1441,-1090,-5129,15;w1441,-1158,-5172,25;w1441,-1220,-5157,20
#LL11;#QL10;w1441,-1220,-5157,;a4770;a1;n759;m760
#LL12;#QL10;w1441,-920,-4992,40;w1441,-1101,-4925,;c4770,1
#l;#QL10;w1441,-1045,-5114,0;w1441,-931,-4937,50;w1441,-854,-4990,50;w1441,-903,-5168,50;w1441,-960,-5044,50;w1441,-1045,-5114,50;c4767,1
#WL13;c1131,1;m758
w1441,-1360,-4902,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n761;qo1131
#o;w1441,-1368,-4907,;t4881;a4966;n762;qo4881
#o;w1441,-1368,-4907,;c4966,1;m763;qo4966
#o;w1441,-1368,-4907,;t4966;qc4966
w1441,-1381,-4916,;t4865;a5062;t4770;n764
w1441,-1376,-4921,;a5151;n765
#LL13;w1441,-1436,-4686,;c5151,1;m766
?skip;w1441,-1256,-4618,;x28,29000,
#WL14;o12564,1,4881;a4881;U12564;m737
#l;w1441,-1200,-4618,0;w1441,-1200,-4618,50;w1441,-1210,-4538,50;w1441,-1133,-4506,50;w1441,-1053,-4555,50;w1441,-977,-4563,50;w1441,-920,-4635,50;w1441,-980,-4720,50;w1441,-1088,-4871,50;w1441,-1196,-4826,50;w1441,-1256,-4693,50;c1131,1;m758
w1441,-1368,-4907,;t4881;a4966;n762;qo4881
w1441,-1368,-4907,;c4966,1;m763;qo4966
w1441,-1368,-4907,;t4966;qc4966
#LL14;w1441,-1376,-4921,;t5151;n765;qc5151
#LL15;w1441,-2126,-4923,0;w1441,-1239,-4615,0;w1441,-1239,-4615,40;w1441,-1257,-4628,40;w1441,-1246,-4643,40;w1441,-1256,-4683,40;w1441,-1253,-4735,40;w1441,-1268,-4750,40;w1441,-1290,-4760,40;w1441,-1312,-4778,40;w1441,-1333,-4784,40;w1441,-1350,-4796,40;w1441,-1404,-4865,40;w1441,-1514,-4928,40;w1441,-1546,-4971,40;w1441,-1636,-4965,40;w1441,-1676,-4946,40;w1441,-1693,-4947,40;w1441,-1720,-4963,40;w1441,-1732,-4961,40;w1441,-1784,-4918,40;w1441,-1822,-4865,40;w1441,-1854,-4862,40;w1441,-1897,-4872,40;w1441,-1921,-4850,40;w1441,-1940,-4832,40;w1441,-1982,-4791,40;w1441,-2010,-4805,40;w1441,-2042,-4831,40;w1441,-2076,-4826,40;w1441,-2141,-4897,40;w1441,-2172,-4947,40;w1441,-2152,-4931,;o12564,1,4881;a4881;U12564;m737;l32
#l;w1441,-2043,-5104,0;w1441,-2043,-5104,35;w1441,-2095,-5086,35;w1441,-2045,-5029,35;w1441,-1972,-4941,35;w1441,-1902,-4930,35;w1441,-1915,-4967,35;w1441,-1968,-4988,35;w1441,-2001,-5029,35;w1441,-2020,-5064,35;c5062,1;l33
#WL16;h;b1638;Z1456,;U6948;r3566<MAGE
?MAGE;#WL16;Z1456,;r3566
?MAGE;#o;w1456,279,-951,;r8412;n598;x{30,0,1;r3566
?MAGE;w1456,279,-951,;r8422;n598;x{32,0,1;r3566
#LL16;w1456,38,-1300,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n238;qa4904,1151,5088,5147
?ROGUE;#o;w1456,104,-1308,;r8639;n589;x{28,0,1
?ROGUE;w1456,104,-1308,;r1760;n589;x{30,0,1
w1456,-126,-1413,;t1131;a1136;n732
?HUNTER;w1456,-100,-1455,;r14319;n591;x{28,0,1
?HUNTER;#o;w1456,-100,-1455,;r5384;n591;x{30,0,1
?HUNTER;w1456,-48,-1435,;r24559;n592;x{30,0,1
?WARRIOR;w1456,-84,-1445,;r7887;n593;x{28,0,1
?WARRIOR;#o;w1456,-81,-1458,;r7369;a1718;n594;x{30,0,1
w1456,-213,-1065,;t5062;a5088;n767;qc5062
w1456,-213,-1065,;t5062;n767;qd5062
?DRUID;w1456,-285,-1071,;r3029;n731;x{28,0,1
?DRUID;#o;w1456,-285,-1071,;r783;n731;x{30,0,1
w1456,141,-1267,;a1102;n236;DRFK
?PRIEST;w1456,252,-956,;r8104;n597;x{28,0,1
?PRIEST;#o;w1456,252,-956,;r602;n597;x{30,0,1
?PALADIN;w1456,254,-950,;r5614;n599;x{28,0,1
?PALADIN;#o;w1456,254,-950,;r1042;n599;x{30,0,1
?MAGE;w1456,279,-951,;r759;n598;x{28,0,1
?MAGE;#o;w1456,279,-951,;r8412;n598;x{30,0,1
?MAGE;w1456,282,-968,;r3566;n733;x{30,0,1
?SHAMAN;w1456,270,-980,;r8053;n600;x{28,0,1
?SHAMAN;#o;w1456,270,-980,;r556;n600;x{30,0,1
w1456,207,-997,;r7928;n601
?HUNTER;#o;w1456,26,-1168,;V;e;e;n596;M{1.9467;qa4904,1151,5088,5147
?HUNTER;w1456,26,-1168,;o3030,1800,1153;n596
?SHAMAN/WARRIOR/PALADIN;#o;w1456,-48,-1248,;V;M{3.0195;e;e;n590;qa4904,1151,5088,5147
?ROGUE;#o;w1456,-37,-1244,;o2520,1,1153;M{2.5924;n730;e;e
?ROGUE;#o;#WL2;U2520;i2520,1;e;e
?ROGUE;#o;w1456,-37,-1244,;o2526,1,1153;M{2.0353;n730;e;e;e
?ROGUE;#o;#WL2;U2526;i2526,1;e;e;e
#W+;w1456,26,-1197,;f77;n604;Z1413,
w1413,-1947,-2286,;t1153;n643
?MAGE;h;b484;Z1441,;H}0;qa4904,1151,5088,5147
#WL2;w1413,-1881,-2384,;f30;n644;Z1441,
w1441,-2409,-5401,;t4767;n744
?HUNTER;#o;w1441,-2408,-5453,;V;n742;M{2.7172;e;e;qa4904,1151,5088,5147;S484,1
w1441,-2420,-5456,;V<!WARRIOR;V<WARRIOR;n741;qa4904,1151,5088,5147;S484,1
w1441,-2466,-5478,;t98069;t98070;n740
#LL2;w1441,-2460,-5477,;B752;n753;b484;qa4904,1151,5088,5147
w1441,-2807,-5184,;t1150;a1151;n750;qc1150
#o;w1441,-2807,-5184,;a1151;n750;qd1150
#WL17;w1441,-2022,-5581,0;w1441,-1769,-5480,0;w1441,-1504,-5278,0;w1441,-1352,-5135,0;w1441,-1196,-5044,0;w1441,-1017,-4751,0;w1441,-872,-4603,0;w1441,-2022,-5581,100;w1441,-1769,-5480,40;w1441,-1504,-5278,60;w1441,-1352,-5135,60;w1441,-1196,-5044,60;c1151,1;m768;qo1151;l33
#o;l33
#LL17;w1441,-1818,-5043,30;qo5064,5147,4904
#W+;w1441,-1889,-5003,20;w1441,-1876,-4912,20;w1441,-1843,-4887,20;w1441,-1858,-4807,20;w1441,-1868,-4774,20;w1441,-1968,-4898,20;w1441,-1936,-5016,20;w1441,-1899,-5030,20
w1441,-1832,-4922,;c5064,1
w1441,-1921,-5137,;c5064,2
w1441,-2158,-5187,;c5064,3
#W+;w1441,-2003,-5118,20;w1441,-1943,-5015,20;w1441,-1998,-4874,20;w1441,-2060,-4904,20
w1441,-2105,-5002,;c5088,2;c5088,1;m769;qo5088
w1441,-2105,-4753,;c5147,1;m770
w1441,-2105,-4747,;a4904;a1;n771
#LL18;w1441,-2148,-4831,20;w1441,-2086,-4889,20;w1441,-2056,-4897,20;w1441,-2001,-4876,20;w1441,-1953,-4870,20;w1441,-1894,-4804,20;w1441,-1865,-4772,20;w1441,-1854,-4808,20;w1441,-1843,-4887,20;w1441,-1879,-4924,20;w1441,-1888,-5006,20;w1441,-1800,-5049,;c4904,1;n771
w1441,-1381,-4916,;t5088;n764;qc5088
#o;#LL19
w1441,-1368,-4907,;t4881;a4966;n762;qo4881
w1441,-1368,-4907,;c4966,1;m763;qo4966
w1441,-1368,-4907,;t4966;qc4966
#l;w1441,-2022,-5581,0;w1441,-1769,-5480,0;w1441,-1504,-5278,0;w1441,-1352,-5135,0;w1441,-1196,-5044,0;w1441,-1017,-4751,0;w1441,-872,-4603,0;w1441,-1196,-5044,60;w1441,-1017,-4751,60;w1441,-872,-4603,60;w1441,-2022,-5581,100;w1441,-1769,-5480,40;w1441,-1504,-5278,60;w1441,-1352,-5135,60;c1151,1;m768;qo1151
#W+;w1444,-761,-4274,0;w1444,-761,-4274,60;z1444
#WL20;s1099
w1444,156,-4372,;V;n772;qa1151
#LL20;w1444,198,-4422,;p42;f30;n773;S484,0
w1441,-2444,-5453,;t5064;t5147;n738;qc5064;qc5147
#o;w1441,-2444,-5453,;t5064;n738;qc5064
#o;w1441,-2444,-5453,;t5147;n738;qc5147
w1441,-2457,-5477,;t4904;n774;qc4904
w1441,-2420,-5456,;V<!WARRIOR;V<WARRIOR;n741;S484,1
?HUNTER;#o;w1441,-2408,-5453,;V;o3030,1800,1151;n742;M{2.7172;e;e;S484,1
?HUNTER;w1441,-2408,-5453,;o3030,1800,1151;n742;S484,1
w1441,-2807,-5184,;t1151;n750;qc1151
#o;X1150
#o;X4904
#o;X5147
#o;X5064
#o;X5088
#o;X5062
#o;w1441,-2331,-5048,;x30,0,
#W+;w1441,-3539,-5806,200;S439,0
w1441,-3856,-6233,;a1110;a1111;n775
a1104;n776;w1441,-3868,-6229,;a1105;n334;w1441,-3871,-6229,
w1441,-3961,-6192,;a1176;n777
w1441,-4025,-6253,;a1175;n778
?skip;#LL21;h;U6948;H}0;Z1413,;b484;S484,0
?skip;w1441,-2420,-5407,;f25;n745;S484,1;Z1413,
#W+;w1441,-3753,-6823,40;w1446,-3779,-7045,100;Z1446,;Z1413,
#WL22;w1446,-3779,-7043,;f25;n779;Z1413,
#LL22;w1413,-2555,-387,;a1145;n646
?!WARRIOR;#WL23;w1413,-2596,-437,;f80;n650;S392,0
?WARRIOR;#WL23;w1413,-2596,-437,;f80;n650;S392,0;qo1718
?WARRIOR;#WL24;w1413,-2596,-437,;f23;n650;Z1454,
?WARRIOR;#W+;w1454,-4733,1955,;t1145;a1146;n780
?WARRIOR;#LL24;w1454,-4808,1971,;a1718;n366
?WARRIOR;#WL23;w1454,-4313,1676,;f80;n587;Z1454,1
#LL23;w1413,-3797,-985,;t1111;a1112;n781
?SHAMAN;w1413,-4048,-1345,;t220;a63;n782
?SHAMAN;w1413,-4048,-1345,;t972;o6637,1,;i6637,{1
w1413,-4049,-1351,;t874;a873;n651;qo874
#o;w1413,-4049,-1351,;a873;n651;qd874
#l;w1413,-4032,-1538,0;w1413,-3937,-1789,0;w1413,-3822,-2005,0;w1413,-4042,-1447,50;w1413,-4032,-1538,50;w1413,-3937,-1789,50;w1413,-3822,-2005,50;c873,1;m652;qd874
w1413,-4049,-1351,;t873;n651;qc873
?WARRIOR;#W+;w1413,-3973,-1618,90;w1413,-4330,-1709,100
?WARRIOR;w1413,-4331,-1709,;t1718;a1719;n783
?WARRIOR;w1413,-4328,-1682,;c1719,1;c1719,2;m784
?WARRIOR;w1413,-4331,-1709,;t1719;a1791;n783
?WARRIOR;#W+;w1413,-3742,-949,200;S392,0
#W+;w1413,-3836,-999,;z1434;Z1434,
w1434,415,-14470,;a575;n785
?WARRIOR/SHAMAN;#o;w1434,412,-14379,;V;M{5.3896;n786;e;e
w1434,492,-14457,;a605;n787
a201;n788;w1434,502,-14453,;a189;a213;n789;w1434,498,-14450,
w1434,504,-14449,;p18;n790;S35,1
w1434,425,-14492,;V;n791;S35,1
w1434,460,-14461,;t2842;a2843;n792;qo79974
w1434,460,-14461,;t2843;n792;qo79974
w1434,458,-14468,;w1415,952,-6597,30;qo79974
#W+;k
#LL25;w1426,-2084,-5447,80;w1426,-2202,-5275,30;w1426,-2288,-5198,30;w1432,-2357,-4895,30;w1432,-2538,-4798,;z1432;qo79974
w1432,-3113,-4734,50;w1432,-3182,-4687,40;w1432,-3360,-4734,40;w1432,-3356,-4722,;t79974;a79975;qo79974
#o;w1432,-3356,-4722,;a79975;qd79974
?MAGE;Z1454,;r3567<MAGE
#W+;h;U6948;b484;Z1441,;r3567<MAGE
w1413,-2596,-437,;f23;n650;Z1454,;r3567<MAGE
#s;#WL26;s491;DRFK
?MAGE;w1454,-4219,1474,;r8412;n793;x{30,0,1
?MAGE;#o;w1454,-4219,1474,;r8422;n793;x{32,0,1
?MAGE;w1454,-4318,1745,;o17031,2,;n794;Z1454,1
?ROGUE;w1454,-4296,1763,;r1760;n725;x{30,0,1
?ROGUE;#o;w1454,-4296,1763,;r8623;n725;x{32,0,1
?SHAMAN;w1454,-4213,1921,;a1531;n795
?SHAMAN;w1454,-4225,1933,;r8232;n796;x{30,0,1
?SHAMAN;#o;w1454,-4225,1933,;r945;n796;x{32,0,1
w1454,-4308,1787,;a1431;n797
?WARLOCK;w1454,-4363,1835,;r2941;n387;x{30,0,1
?WARLOCK;#o;w1454,-4363,1835,;r6213;n387;x{32,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
?PRIEST/WARLOCK;#o;w1454,-4300,1821,;o5347,1,;M{1.5713;e;e;n727;Z1454,1
w1454,-4733,1955,;t1145;a1146;n780
?WARRIOR;w1454,-4801,1981,;r7369;n798;x{30,0,1
?WARRIOR;#o;w1454,-4801,1981,;r20658;n798;x{32,0,1
?HUNTER;w1454,-4607,2101,;r5384;n383;x{30,0,1
?HUNTER;#o;w1454,-4607,2101,;r14263;n383;x{32,0,1
?HUNTER;w1454,-4611,2135,;r24559;n799;x{30,0,1
?HUNTER;w1454,-4776,1914,;o3030,1800,549<HUNTER;n686
?HUNTER;w1454,-4824,2091,;r197;n800
?PRIEST;w1454,-4180,1453,;r602;n378;x{30,0,1
?PRIEST;#o;w1454,-4180,1453,;r6077;n378;x{32,0,1
w1454,-3996,1782,;t1431;a1432;n801
w1454,-4313,1676,;f77;n587;Z1413,;DRFK
#W+;a1109;DRFK
#LL26;w1413,-1781,-4480,0;w1413,-1781,-4480,40;w1414,-1661,-4459,;s491;DRFK
c1109,1;m239;m240;DRFK;qo1109
c1102,1;o17008,1,6522;a6522;m241;U17008;DRFK
a1144;n242;DRFK
c1144,1;qo1144;n242;DRFK
t1144;n242;qc1144;DRFK
?!MAGE;h;U6948;DRFK;b484;S484,0
#s;#WL27;s721;DGNOMER
?!MAGE;w1441,-2419,-5407,;f80;n745;Z1441,1;DGNOMER
w1454,-4314,1676,;f80;n587;Z1454,1;DGNOMER
#W+;w1413,-3836,-999,;z1434;Z1434,;DGNOMER
w1434,460,-14461,;t2842;a2843;n792;DGNOMER
w1434,460,-14461,;t2843;n792;DGNOMER
w1434,458,-14468,;w1415,952,-6597,30;DGNOMER
#LL27;w1415,991,-6566,20;w1415,1012,-6571,20;w1415,1019,-6583,20;w1415,1037,-6649,20;w1415,1096,-6656,;s721;DGNOMER
c2841,2;c2841,1;m250;DGNOMER
?!MAGE;h;U6948;b484;S484,0;DGNOMER
?!MAGE;w1441,-2419,-5407,;f23;n745;Z1441,1;DGNOMER;D!RFK
?!MAGE;#o;w1441,-2419,-5407,;f23;n745;Z1441,1;DRFK;D!GNOMER
?!MAGE;#o;w1413,-3770,-898,;f23;n653;S392,1;DGNOMER
?MAGE;Z1454,;qc2841;DGNOMER
w1454,-4747,2036,;t2841;n802;DGNOMER;qc2841]] },
    { "F", "30-33 Hillsbrad/Arathi", 30, 33, "33-34 Shimmering Flats", "", [[
?MAGE;#W+;Z1458,
?MAGE;w1458,79,1777,;o17031,2,1164;n534
?!MAGE;#W+;z1411;Z1411,
?!MAGE;w1411,-4649,1322,40;z1420;Z1420,
#WL1;w1420,241,1878,20;z1458;Z1458,
#WL1;w1458,239,1750,20;w1458,256,1725,20;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15
?HUNTER;w1458,323,1668,;r5011;r202;n803
?HUNTER;#o;w1458,309,1668,;o15809,1,552;o7371,1,552;o3030,2600,552<HUNTER;M{1.6691;e;e;n804
?HUNTER;w1458,309,1668,;o7371,1,552;n804
?ROGUE;#o;w1458,311,1666,;o2520,1,552;M{2.2165;n805;e;e
?ROGUE;#o;#WL1;U2520;i2520,1;e;e
?ROGUE;#o;w1458,311,1666,;o2526,1,552;M{1.7402;n805;e;e;e
?ROGUE;#o;#WL1;U2526;i2526,1;e;e;e
w1458,257,1560,;o3712,10,7321;n806;qa7321
#W+;w1458,375,1464,15;qo6522;DRFK
w1458,334,1288,;t6522;n165;qo6522;DRFK
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12;qc1109;DRFK
w1458,405,1434,;t1109;n235;qc1109;DRFK
?PALADIN;w1458,418,1783,;r1042;n807;x{30,0,1
?PALADIN;#o;w1458,418,1783,;r19836;n807;x{32,0,1
#LL1;w1458,257,1560,;a1164;n808
w1458,277,1590,;r2550;n809
w1458,276,1602,;o3713,1,7321;n810
w1458,240,1590,;n811;qd527
?DRUID;#W+;w1458,266,1567,;f10;n368;Z1424,;Z1421,;qo30
?DRUID;#W+;w1421,1933,874,120;qo30
?DRUID;w1421,2208,846,;o15882,1,30;qo30
?DRUID;#W+;w1421,1534,474,;f13;n536;Z1421,1
?!SHAMAN;#WL2;w1458,266,1567,;f13;n368;Z1424,
?SHAMAN;#W+;w1458,266,1567,;f10;n368;Z1421,
?SHAMAN;#WL3;qo63
?SHAMAN;#LL4;#WL3;w1421,1684,529,10;w1421,1693,514,8;qo63
?SHAMAN;#LL5;#WL3;#QL4;w1421,1850,423,15;qo63
?SHAMAN;#W+;#QL5;w1421,1850,423,;U6637;qo63
?SHAMAN;w1421,1833,422,;c63,1;m812;qo63
?SHAMAN;#LL3;w1421,1843,419,;t63;a100
?SHAMAN;w1421,1822,417,;t100;a96;n813
?SHAMAN;#W+;w1421,1534,474,100;Z1421,1
?SHAMAN;#W+;w1421,1534,474,;f13;n536;Z1424,
#LL6;w1424,-899,-6,;a509;n550
w1424,-929,-33,;t529;a532;n551;qc529
#o;w1424,-929,-33,;a532;n551;qd529
w1424,-957,-41,;a533;n552;qd498
#LL2;w1424,-977,-19,;a552;n814
?!WARRIOR;#l;w1416,-1382,320,0;w1424,-1123,37,50;w1424,-1183,150,50;w1416,-1307,280,50;w1416,-1382,320,50;w1416,-1459,406,50;w1416,-1590,543,50;w1416,-1719,618,50;w1424,-1116,-7,50;w1424,-1120,-137,50;w1424,-1098,-280,50;w1424,-1089,-361,50;w1424,-974,-458,50;w1424,-916,-507,50;w1416,-1719,618,50;o3712,10,7321;m815;l30
?WARRIOR;#W+;o3712,10,7321;m815;l30
?WARRIOR;w1416,-1470,251,;t1791;a1712;n415
?WARRIOR;#l;w1416,-1382,320,0;w1416,-1382,320,50;w1416,-1459,406,50;w1416,-1590,543,50;w1416,-1719,618,50;w1424,-1116,-7,50;w1424,-1120,-137,50;w1424,-1098,-280,50;w1424,-1089,-361,50;w1424,-974,-458,50;w1424,-916,-507,50;w1416,-1719,618,50;o3712,10,7321;m815;l30
w1424,-926,-7,;a7321;t7321;n816;i3712,10
w1424,-942,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;qa529
a556;n262;w1424,-905,-45,;a544;a93680;n263;w1424,-901,-47,
#l;w1424,-466,-272,0;w1424,-466,-272,25;w1424,-409,-308,25;w1424,-325,-182,25;w1424,-338,-244,25;w1424,-271,-253,25;w1424,-329,-131,25;c552,1;m817;m818
#WL7;c567,2;m575;qo567
#LL8;#W+;w1424,119,-503,;c532,2;m819;qd529
c532,1;c567,1;w1424,117,-488,;c532,4;w1424,122,-486,;c532,3;w1424,115,-491,;qd529;m820
#LL7;w1424,119,-503,;c532,2;m819;qd529
#l;w1424,-103,-441,0;w1424,-103,-441,40;w1424,-65,-426,40;w1424,-21,-427,40;w1424,25,-454,40;w1424,24,-414,40;w1424,22,-370,40;w1424,13,-352,40;w1424,25,-454,40;w1424,22,-477,40;w1424,28,-508,40;w1424,66,-497,40;w1424,90,-465,40;w1424,66,-497,40;w1424,28,-508,40;w1424,30,-535,40;w1424,28,-551,40;w1424,33,-563,40;w1424,28,-508,40;w1424,25,-454,40;c567,2;m575;qo567
#W+;s272
#QL8;w1424,-929,-33,;t532;a539;n551;qd529
w1424,-977,-19,;t552;a553;n814
?HUNTER;w1424,-935,-25,;o3030,1800,539<HUNTER;n553;i3030,{1000
w1424,-942,-6,;o3703,1,533;n554;qd498
#W+;w1424,-548,-650,0
w1424,204,-870,100;qo546
#WL9;c546,1;qo546
#W+;w1424,49,-720,60;w1424,116,-788,60;w1424,71,-850,60;c567,3;m821;qd528
w1424,68,-795,;c539,1;m822;c539,2;qd528
#l;#LL9;w1424,49,-720,0;w1424,49,-720,60;w1424,116,-788,60;w1424,71,-850,60;c567,3;m821;qd528
#l;w1424,70,-768,0;w1424,117,-838,15;w1424,165,-822,15;w1424,219,-853,15;w1424,190,-867,15;w1424,187,-829,15;w1424,169,-776,15;w1424,160,-733,15;w1424,70,-768,15;c546,1;qd528
#l;w1424,70,-768,0;w1424,117,-838,15;w1424,165,-822,15;w1424,219,-853,15;w1424,190,-867,15;w1424,187,-829,15;w1424,169,-776,15;w1424,160,-733,15;w1424,70,-768,15;x31,0,
#WL10;c556,1
c544,2;w1416,241,-186,;m264;c544,3;w1416,246,-214,;m265;c544,1;w1416,263,-205,;m266
#WL10;w1416,296,-181,6;w1416,314,-155,6
w1416,326,-167,;c93680,1;qo93680
#LL10;w1416,327,-179,6;w1416,319,-162,;c544,4;m267;m268
#l;w1416,223,-172,0;w1416,223,-172,40;w1416,304,-166,40;w1424,189,-239,40;c556,1;m269;m270;m271;m272
#l;#WL11;w1416,-388,71,0;w1416,-32,44,30;w1416,-76,-36,30;w1416,-70,-125,30;w1416,-206,-43,30;w1416,-416,-49,30;w1416,-388,71,30;o5810,1,;m823;m824;m567;m825;qo1136
w1416,-268,264,;c553,3
w1416,-268,227,;U5810;c1136,1;m826;qo1136
w1416,-268,227,;U5810;c1136,1;m826;qo1136;x{35,0,1
#o;#LL11
#W+;w1416,-334,-11,0;m827
w1424,-412,-280,30;w1424,-338,-199,;c553,1
w1424,-364,-210,20;w1424,-348,-170,;c553,2
#W+;w1416,-817,202,;c533,1;n828;i3703,1;qd498
#l;w1416,-585,-47,0;w1416,-519,-26,50;w1416,-585,-47,50;w1416,-583,-11,50;w1416,-795,264,50;w1416,-836,198,50;w1416,-873,205,50;w1416,-884,259,50;w1416,-849,255,50;w1416,-585,-47,50;c533,1;m829;m830;qd498
#W+;s272
t556;n262;w1424,-905,-45,;t544;t93680;n263;w1424,-901,-47,
w1424,-921,-20,;t546;n572;qc546
w1424,-929,-33,;t567;n551;qc567
#o;X567
w1424,-929,-33,;t539;a98094;n551;qc539
w1424,-929,-33,;a541;n551;qd539;G
#o;w1424,-929,-33,;a98094;qd528;n551
w1424,-942,-31,;a547;n831;G
w1424,-957,-41,;t533;n552;qc533
?HUNTER;w1424,-935,-25,;o3030,1800,676<HUNTER;n553;i3030,{1200
w1424,-943,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;qa676
w1424,-913,-18,;a676;n832
w1424,-899,-6,;a509;n550
w1424,-621,-738,;t553;n814
w1424,-981,-748,;t98094;n833;qd528
#l;#LL12;w1424,-1003,-923,0;w1424,-1003,-880,20;w1424,-950,-905,20;w1424,-964,-933,20;w1424,-1003,-923,20;c509,1
#WL13;w1424,-1198,-1267,150;G
#l;#LL13;w1424,-1214,-1204,0;w1424,-1214,-1204,25;w1424,-1145,-1204,25;w1424,-1128,-1274,25;w1424,-1162,-1279,25;w1424,-1206,-1287,25;w1424,-1192,-1300,25;w1424,-1221,-1340,25;w1424,-1228,-1320,25;w1424,-1237,-1333,25;w1424,-1256,-1318,25;w1424,-1244,-1307,25;w1424,-1265,-1302,25;w1424,-1250,-1291,25;w1424,-1232,-1270,25;w1424,-1216,-1279,25;c541,1;m834;c541,2;m835;c541,3;m836;c541,4;m837;c547,1;m834;m835;m836;G4
#WL14;w1424,-1739,-628,10
#WL14;w1417,-1735,-649,7
w1417,-1675,-712,;t79975;a79976;qo79975
#o;w1417,-1675,-712,;a79976;qd79975
#LL14;w1417,-1675,-712,;t79976;qo79976
w1417,-1594,-842,;z1417;Z1417,
#l;w1417,-2145,-1196,0;w1417,-2015,-1121,50;w1417,-2146,-1116,50;w1417,-2145,-1196,50;w1417,-2105,-1195,12;w1417,-1986,-1182,12;w1417,-2105,-1195,12;c676,1;m839;c676,2;m840
w1417,-2818,-1050,;c1164,2;m841
w1417,-2897,-1000,;c1164,1;m842
w1417,-2901,-1062,;c1164,3;m843
w1417,-3117,-945,;a642
#W+;w1417,-3513,-930,150;S321,0
w1417,-3498,-918,;p17;n844;qa672,671
w1417,-3538,-947,;t676;a677;n845
?HUNTER;#WL15;w1417,-3528,-928,;n846;r17265
w1417,-3525,-912,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n847;qa672,671
w1417,-3482,-947,;a655;n848
w1417,-3509,-1019,;n849;a97539
w1417,-3552,-1005,;t655;a672;a671;n850
?HUNTER;#l;#LL15;w1417,-3361,-1034,0;w1417,-3102,-1068,0;w1417,-3334,-1373,0;w1417,-3361,-1034,40;w1417,-3102,-1068,40;w1417,-3334,-1373,40;r17265;m851;Z1417,1
?HUNTER;w1417,-3528,-928,;n846;r17265;Z1417,1
#WL16;c672,1;m852;m853;c97539,1;m851
?ROGUE;#o;#W+;c671,1;m854;m855;m856
?ROGUE;w1417,-2030,-771,;a96784;o133694,1,96784
#l;w1417,-2093,-814,0;w1417,-2093,-814,50;w1417,-2068,-767,50;w1417,-2011,-769,50;w1417,-1977,-793,50;w1417,-1983,-843,50;w1417,-2030,-874,50;w1417,-2068,-871,50;c671,1;m854;m855;m856
#l;#LL16;w1417,-2093,-814,50;w1417,-2068,-767,50;w1417,-2011,-769,50;w1417,-1977,-793,50;w1417,-1983,-843,50;w1417,-2030,-874,50;w1417,-2068,-871,50;x32,0,
w1417,-3005,-1156,;c672,1;m852;m853;c97539,1;m851
#W+;c97539,1;m851
#LL17;#WL18;w1417,-3267,-1644,150
#WL18;m857
#W+;U253711;o253711,1,92707;a92707;m858
#l;#LL18;w1417,-3448,-1581,0;w1417,-3448,-1581,50;w1417,-3509,-1698,50;w1417,-3408,-1797,50;w1417,-3325,-1921,50;w1417,-3250,-1794,50;w1417,-3199,-1888,50;w1417,-3073,-1871,50;w1417,-3145,-1758,50;w1417,-3261,-1662,50;c677,3;m859;c677,2;m860;c677,1;m861
#l;w1417,-3378,-1336,0;w1417,-3378,-1336,60;w1417,-3278,-1341,60;w1417,-3433,-1256,60;w1417,-3356,-995,60;w1417,-3099,-1140,60;w1417,-3032,-1355,60;c97539,1;m851
w1417,-3557,-1004,;t671;t672;a674;n850
w1417,-3509,-1019,;t97539;a92519;n862
#LL19;w1417,-3482,-947,;t674;a675;n848
w1417,-3557,-1004,;t675;n850
#o;w1417,-3539,-947,;t677;t92707;n845;qo92707
w1417,-3539,-947,;t677;n845
#W+;w1417,-3498,-918,;f13;n844;Z1424,
w1424,-899,-6,;t509;a513;n550
w1424,-942,-31,;t547;n831;qc547;G
#o;w1424,-929,-33,;t541;a550;n551;qc541;G
w1424,-929,-33,;a550;n551;qd541;G
#l;#WL20;w1416,-76,-36,0;w1416,-32,44,60;w1416,-76,-36,60;w1416,-70,-125,60;w1416,-206,-43,60;w1416,-416,-49,60;w1416,-388,71,60;o5810,1,;m823;m824;m567;m825;qo1136
w1416,-268,227,;U5810;c1136,1;m826;qo1136
w1416,-268,227,;U5810;c1136,1;m826;qo1136;x{35,0,1
#o;#LL20
?MAGE;#WL21;Z1458,;i17031,1
?!MAGE;#W+;w1424,-858,3,;f11;n548;Z1458,
#LL21;w1458,261,1561,;t1164;n808
?!DRUID !WARLOCK;w1458,257,1560,;o5996,3,<!SHAMAN;o17057,3,<SHAMAN;n806;r131<SHAMAN
?SHAMAN;#o;w1458,257,1560,;o5996,3,;n806;r131<SHAMAN
?WARRIOR;w1458,410,1776,;r11564;n582;x{32,0,1
?WARRIOR;#o;w1458,410,1776,;r8380;n582;x{34,0,1
?PALADIN;w1458,418,1783,;r19836;n807;x{32,0,1
?PALADIN;#o;w1458,418,1783,;r642;n807;x{34,0,1
?ROGUE;w1458,69,1417,;r8623;n584;x{32,0,1
?ROGUE;#o;w1458,69,1417,;r8696;n584;x{34,0,1
?WARLOCK;w1458,20,1776,;r6229;n585;x{32,0,1
?WARLOCK;#o;w1458,20,1776,;r7648;n585;x{34,0,1
?MAGE;w1458,56,1814,;r8407;n863;x{32,0,1
?MAGE;#o;w1458,56,1814,;r8492;n863;x{34,0,1
?MAGE;w1458,79,1777,;o17031,2,;n534;Z1458,1
?PRIEST;w1458,417,1757,;r9473;n864;x{32,0,1
?PRIEST;#o;w1458,417,1757,;r8105;n864;x{34,0,1
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12
w1458,405,1434,;t513;n235
w1458,402,1429,;a97985;n865
#W+;w1458,375,1464,15;qo550;G
w1458,334,1288,;t550;n165;qo550;G
?DRUID;#o;#W+;Z1450,
?DRUID;#o;w1450,-2213,7855,;o15882,1,30;o15883,1,30;c30,1;i15882,1
?DRUID;#o;w1450,-2679,8020,;t30;a31;n586;i15885,1
?DRUID;#o;w1450,-2679,8020,;a31;n586;qd30
?DRUID;#WL22;Z1450,
?DRUID;#o;w1450,-2594,7867,;r22568;n684;x{32,0,1
?DRUID;#LL22;w1450,-2594,7867,;r1823;n684;x{34,0,1
#W+;h;U6948;b484;S484,0
w1441,-2460,-5478,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n753
?DRUID;#o;#W+;w1441,-2419,-5407,;f22;n745;Z1456,
?DRUID;#o;#W+;w1456,-213,-1065,80
?DRUID;#o;w1456,-282,-1040,;R;t31;n595;qo31
?DRUID;#o;w1456,26,-1197,;f30;n604;Z1456,1]] },
    { "F", "33-34 Shimmering Flats", 33, 34, "34-35 Desolace", "", [[
w1441,-2444,-5454,;a5361;n738;x{32,0,1
?HUNTER;#o;w1441,-2408,-5453,;V;n742;M{2.7172;e;e;qa1146
?HUNTER;w1441,-2408,-5453,;o3030,2600,1146;n742;S484,1
w1441,-2420,-5456,;V<!WARRIOR;V<WARRIOR;n741;S484,1
#o;#WL1;w1441,-3095,-5677,0;c97985,1;m866;qo97985
?SHAMAN;#W+;w1441,-2840,-5269,30
?SHAMAN;w1441,-2787,-5219,;t1531;n867
#LL1;w1441,-2807,-5184,;t1151;n750;qc1151
#o;#W+;X1151
#l;w1441,-3095,-5677,0;w1441,-3095,-5677,70;w1441,-3040,-5332,70;w1441,-2813,-5304,70;w1441,-2681,-5243,70;w1441,-2647,-5338,70;w1441,-2669,-5510,70;w1441,-2851,-5564,70;w1441,-3265,-5538,70;w1441,-3279,-5404,70;c97985,1;m866;qo97985
w1441,-3407,-5843,;t1146;a1147;n868
#W+;w1441,-3856,-6233,80;c1176,1;c1105,1;c1104,1;c1175,1;c1175,2;c1110,1;m869;m870;m871;m872;m873;m874;m875;m876;m877
w1441,-3856,-6233,;t1112;a1114;n775
w1441,-3868,-6229,;t1114;n776
w1441,-3856,-6233,;a1115;n775
w1441,-3498,-6488,;s479;c1176,1;c1105,1;c1104,1;c1175,1;c1175,2;c1110,1;m869;m870;m871;m872;m873;m874;m875;m876;m877;qo1147
#W+;c1147,3;m878;c1147,1;m879;c1147,2;m880
#l;w1441,-3393,-6469,0;w1441,-3393,-6469,50;w1441,-3431,-6488,50;w1441,-3427,-6517,50;w1441,-3429,-6564,50;w1441,-3490,-6596,50;w1441,-3527,-6537,50;w1441,-3561,-6496,50;w1441,-3572,-6434,50;w1441,-3536,-6395,50;w1441,-3448,-6339,50;w1441,-3401,-6380,50;o5877,1,1148;a1148;U5877
#l;w1441,-3393,-6469,0;w1441,-3393,-6469,50;w1441,-3431,-6488,50;w1441,-3427,-6517,50;w1441,-3429,-6564,50;w1441,-3490,-6596,50;w1441,-3527,-6537,50;w1441,-3561,-6496,50;w1441,-3572,-6434,50;w1441,-3536,-6395,50;w1441,-3448,-6339,50;w1441,-3401,-6380,50;c1147,3;m878;c1147,1;m879;c1147,2;m880;c1148,1;m878;m879;m880;c1148,2;m878;m879;m880;c1148,3;m878;m879;m880
#W+;w1441,-3407,-5843,;t1147;n868
#LL2;c1176,1;m869;m870;w1441,-4283,-5891,0;c1105,1;m871;m872;m873;w1441,-4068,-5574,0;c1104,1;m876;m877;w1441,-3593,-6120,0;c1175,1;m874;w1441,-3667,-5724,0;c1175,2;m875;w1441,-3850,-6529,0;c1175,3;m881;w1441,-3850,-6529,0;c1110,1
#WL3;i3712,10;qa7321
w1441,-3407,-5843,;t1147;n868
w1441,-3856,-6233,;t1110;a5762;n775
t1104;w1441,-3868,-6229,;t1105;n334;w1441,-3871,-6229,;a1106;n776;w1441,-3868,-6229,
w1441,-3961,-6192,;t1176;a1178;n777
w1441,-4025,-6253,;t1175;n778
w1441,-3753,-6823,40;w1446,-3779,-7045,100;Z1446,;qn5361<MAGE
#W+;w1446,-3780,-7045,;f30;n779;Z1413,
#LL4;w1441,-2444,-5454,;a5361;n738
#WL3;w1441,-2419,-5407,;f77;n745;Z1441,1;r3566<MAGE
#WL3;w1446,-3780,-7045,;f77;n779;Z1446,1;r3566<MAGE
#LL3;w1413,-1998,-2374,;B609;n610;b378;r3566<MAGE
w1413,-1881,-2384,;f22;n644;Z1456,;r3566<MAGE
?MAGE;Z1456,;r3566
#LL5;w1456,141,-1267,;t1102;n236;qc1102;DRFK
?!Scourge;w1456,157,-1176,;a1049;n294;DSM]] },
    { "F", "34-35 Desolace", 34, 35, "35-37 Northern Stranglethorn", "", [[
?DRUID;w1456,-281,-1039,;r1823;n595;x{34,0,1
?DRUID;#o;w1456,-281,-1039,;r1823;n595;x{36,0,1
w1456,-126,-1413,;t1136;n732;qc1136
#o;#WL1;qd1136
?HUNTER;w1456,-100,-1454,;r13552;n591;x{34,0,1
?HUNTER;#o;w1456,-100,-1454,;r14284;n591;x{36,0,1
?HUNTER;w1456,-48,-1434,;r24560;n592;x{36,0,1
?WARRIOR;w1456,-84,-1445,;r11554;n593;x{34,0,1
?WARRIOR;#o;w1456,-84,-1445,;r1680;n593;x{36,0,1
?SHAMAN;w1456,278,-997,;r16314;n600;x{34,0,1
?SHAMAN;#o;w1456,278,-997,;r10412;n600;x{36,0,1
?PRIEST;w1456,260,-1007,;r2767;n882;x{34,0,1
?PRIEST;#o;w1456,260,-1007,;r15264;n882;x{36,0,1
?MAGE;w1456,254,-996,;r8492;n883;x{34,0,1
?MAGE;#o;w1456,254,-996,;r8495;n883;x{36,0,1
?MAGE;w1456,282,-968,;r3566;n733
?PALADIN;w1456,254,-950,;r642;n599;x{34,0,1
?PALADIN;#o;w1456,254,-950,;r2495;n599;x{36,0,1
w1456,95,-1211,;o13545,10,5386;n884
?HUNTER;w1456,26,-1168,;o3030,1800,1480;n596;Z1456,1
#W+;z1412
#WL2;w1412,8,-445,30;w1412,54,-418,20;w1412,27,-396,20;w1412,120,-367,20;w1412,378,-593,100
w1412,423,-660,;a96259;a96261;n885
w1412,479,-580,;a96241;n886
w1412,481,-554,;a96260;n887
#WL3;c96259,1;m888;c96259,2;m889;w1412,417,-31,;c96260,1
#WL4;U273015;c96241,1;m890
#LL3;w1412,427,-48,;c96261,1;o273658,1,96261;a96294;m891
#l;#LL4;w1412,441,-188,0;w1412,441,-188,40;w1412,340,-154,40;w1412,465,-93,40;w1412,410,-220,40;c96259,1;m888;c96259,2;m889;w1412,417,-31,;c96260,1
#l;w1412,340,-154,0;w1412,441,-188,40;w1412,340,-154,40;w1412,465,-93,40;w1412,410,-220,40;U273015;c96241,1;m890
w1412,481,-553,;t96260;n887
w1412,479,-581,;t96241;n886
w1412,423,-659,;t96259;t96261;t96294;n885
#LL2;#WL5;w1412,524,-658,30;w1443,594,-670,50;z1443
?skip;w1442,1066,912,60;w1442,1353,681,60;w1442,1770,455,60;w1442,1816,322,;z1443;S465,0<SHAMAN
?skip;w1442,1816,322,;z1443;S465,1<SHAMAN
#LL5;#W+;s599
w1443,1725,-450,;o20310,1,1480;a1480;m892;m893;m894;m895;m896
?WARRIOR/HUNTER/ROGUE/DRUID/SHAMAN;w1443,1718,-423,;x35,0,;m895;m892;m894;m893
w1443,2484,-363,;a5741;n897
#W+;w1443,1702,-1259,100
w1443,1743,-1218,;t5361;n898
w1443,1869,-1179,;t1432;a1433;a1434;n899
w1443,1887,-1152,;t1433;a1435;t1480;a1481;n900
a1365;n901;w1443,1707,-1333,;a1368;n902;w1443,1703,-1337,
#l;w1443,942,-801,0;w1443,951,-951,0;w1443,870,-1011,0;w1443,942,-801,60;w1443,951,-951,60;w1443,870,-1011,60;c1365,1;m903
#W+;c1481,1;m904
#l;w1443,850,-385,0;w1443,850,-385,60;w1443,782,-379,60;w1443,747,-348,60;w1443,718,-316,60;w1443,686,-285,60;w1443,693,-242,60;w1443,667,-176,60;w1443,651,-115,60;w1443,665,-33,60;w1443,752,-11,60;w1443,818,-24,60;w1443,883,-17,60;w1443,960,-52,60;w1443,1015,-86,60;w1443,1019,-154,60;w1443,980,-184,60;w1443,950,-220,60;w1443,947,-280,60;w1443,916,-319,60;c1434,1;m905;c1434,2;m906;c1434,3;m907;c1434,4;m908
#l;w1443,850,-385,0;w1443,850,-385,60;w1443,782,-379,60;w1443,747,-348,60;w1443,718,-316,60;w1443,686,-285,60;w1443,693,-242,60;w1443,667,-176,60;w1443,651,-115,60;w1443,665,-33,60;w1443,752,-11,60;w1443,818,-24,60;w1443,883,-17,60;w1443,960,-52,60;w1443,1015,-86,60;w1443,1019,-154,60;w1443,980,-184,60;w1443,950,-220,60;w1443,947,-280,60;w1443,916,-319,60;c1481,1;m904
w1443,1432,-717,;a5501;n909
w1443,2096,-1185,;a79229
#W+;w1443,1702,-1259,100
w1443,1869,-1179,;t1434;n899
w1443,1887,-1149,;t1481;a1482;n900
w1443,1931,-1145,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n910;qa1366;S597,1
w1443,1707,-1332,;t1365;a1366;n901
#o;w1443,1703,-1337,;a93225;t93225;n902;i254432,5
w1443,1500,-1404,;a5561;n911
#l;w1443,1104,-1882,0;w1443,1181,-1754,60;w1443,1182,-1820,60;w1443,1254,-1817,60;w1443,1280,-1912,60;w1443,1248,-1948,60;w1443,1151,-1977,60;w1443,987,-1897,60;w1443,1044,-1799,60;w1443,935,-1747,60;w1443,1104,-1882,60;c1366,1;m912;m913;m914;m915;m916;m917
#l;w1443,1104,-1882,0;w1443,1181,-1754,60;w1443,1182,-1820,60;w1443,1254,-1817,60;w1443,1280,-1912,60;w1443,1248,-1948,60;w1443,1151,-1977,60;w1443,987,-1897,60;w1443,1044,-1799,60;w1443,935,-1747,60;w1443,1104,-1882,60;m912;m913;m914;m915;m916;m917
?!WARRIOR !HUNTER !ROGUE !DRUID !SHAMAN;#l;w1443,1181,-1754,60;w1443,1182,-1820,60;w1443,1254,-1817,60;w1443,1280,-1912,60;w1443,1248,-1948,60;w1443,1151,-1977,60;w1443,987,-1897,60;w1443,1044,-1799,60;w1443,935,-1747,60;w1443,1104,-1882,60;x35,17000,;m912;m913;m914;m915;m916;m917
#W+;w1443,1497,-1402,0;c5561,1;U13892;n918;n919;n920;n911
#l;w1443,1837,-1384,0;w1443,1787,-1460,30;w1443,1788,-1433,30;w1443,1837,-1384,30;w1443,1788,-1358,30;w1443,1810,-1292,30;w1443,1856,-1261,30;w1443,1889,-1304,30;w1443,1935,-1346,30;w1443,1949,-1308,30;w1443,1999,-1261,30;w1443,2035,-1312,30;w1443,2031,-1348,30;c5501,1
#l;w1443,1807,-1380,0;w1443,1807,-1380,50;w1443,1497,-1402,20;c5561,1;U13892;n918;n919;n920;n911
w1443,1500,-1404,;t5561;n911
w1443,1707,-1335,;t1366;n901
w1443,2601,-1922,;t1368;a1370;n921
#o;w1443,1703,-1337,;a93225;t93225;n902;i254432,5
#WL6;w1443,3016,-1819,100;w1443,3060,-1781,60;s2408
w1443,3073,-1592,;a5381;n922
?MAGE;#o;w1443,3150,-1593,;B341;n342;b484;qa6027,5501,5741,6161,1482,6143;r3566;i17031,1
w1443,3213,-1709,;a6142;n923
#LL6;w1443,3186,-1733,;a6143;n924
w1443,3262,-1771,;p38;n925;S2408,1
w1443,3224,-1740,;t5421;o13546,2,5386;n926;i13545,10
?HUNTER;w1443,3113,-1702,;o3030,2600,5741;n927
#W+;w1443,1432,-717,150
w1443,1432,-717,;t5501;t79229;a79235;n909
#WL7;U6436;c1435,1
w1443,1752,-450,;c5741,1;m928
#W+;w1443,1747,-374,12
#LL7;w1443,1778,-374,10;w1443,1786,-364,10;w1443,1764,-347,;c5381,1;m929
#l;w1443,1679,-446,0;w1443,1735,-408,50;w1443,1679,-446,50;w1443,1661,-383,50;w1443,1643,-336,50;w1443,1659,-219,50;w1443,1697,-195,50;U6436;c1435,1;m892;m893;m894;m895;m896
w1443,2484,-360,;t5741;a6027;n897
w1443,2612,-459,;a6161
?!DRUID !WARLOCK !SHAMAN;#W+;U5996;i5996,1
#WL8;c1482,1;m930
#WL9;c6161,2
#WL10;c6161,1;m931;m932
#WL8;c6143,1;m933;c6143,2;m934;c6143,3;m935
#l;#LL10;w1443,2751,-405,0;w1443,2699,-469,40;w1443,2796,-465,40;w1443,2751,-404,40;w1443,2644,-298,40;w1443,2689,-241,40;w1443,2751,-405,40;U15874;c6142,1;m936
#l;#LL11;w1443,2796,-465,0;w1443,2699,-469,40;w1443,2796,-465,40;w1443,2751,-404,40;w1443,2644,-298,40;w1443,2689,-241,40;w1443,2751,-405,40;c6161,1;m931;m932
w1443,2885,188,;t6161;qc6161
#LL9;w1443,2966,254,;c6027,1;m937
#l;w1443,2953,118,0;w1443,2953,118,50;w1443,3009,144,50;w1443,2983,217,50;w1443,2980,281,50;w1443,2945,250,50;w1443,2881,246,50;w1443,2841,216,50;w1443,2870,183,50;w1443,2885,115,50;c6161,2
#LL8;w1443,2885,188,;t6161
#W+;c6143,1;m933;c6143,2;m934;c6143,3;m935
#l;w1443,2953,118,0;w1443,2953,118,50;w1443,3009,144,50;w1443,2983,217,50;w1443,2980,281,50;w1443,2945,250,50;w1443,2881,246,50;w1443,2841,216,50;w1443,2870,183,50;w1443,2885,115,50;c1482,1;m930
#l;w1443,2776,-237,0;w1443,2776,-237,60;w1443,2660,-199,60;w1443,2576,-152,60;w1443,2474,-110,60;w1443,2415,-159,60;w1443,2538,-173,60;w1443,2586,-249,60;w1443,2675,-271,60;c6143,1;m933;c6143,2;m934;c6143,3;m935
w1443,2485,-362,;t6027;n897
#W+;w1443,1702,-1259,100
w1443,1885,-1150,;t1435;t1482;n900
w1443,1885,-1150,;a1484;n900
w1443,1742,-1221,;a5386;t5386;n898;i13546,2
w1443,1870,-1178,;t1484;a1436;n899
w1443,1931,-1145,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n910;qa1370;S597,1
#l;w1443,921,-1733,0;w1443,1121,-1864,30;w1443,1086,-1904,30;w1443,1045,-1809,30;w1443,943,-1800,30;w1443,926,-1773,30;w1443,921,-1733,30;c1370,1
w1443,2605,-1923,;t1370;a1373;n921
?MAGE;h;b2408;S2408,0;H}0;i17031,1;qc5381
#WL12;w1443,3016,-1819,100;w1443,3060,-1781,60;s2408
?HUNTER;#W+;w1443,3114,-1607,;n938
?HUNTER;#l;w1443,2325,-1652,0;w1443,2514,-1775,50;w1443,2325,-1652,50;w1443,2285,-1360,50;r16831;m939
?HUNTER;w1443,3114,-1607,;n938
w1443,3105,-1712,;a5763;n940
w1443,3073,-1592,;t5381;n922
w1443,3181,-1730,;t6143;n924
#LL12;w1443,3213,-1709,;t6142;n923
?MAGE;#WL13;Z1456,;r3566;i17031,1
?MAGE;w1456,254,-996,;r8492;n883;x{34,0,1
?MAGE;#o;w1456,254,-996,;r8495;n883;x{36,0,1
?MAGE;#LL13;w1456,26,-1197,;f25;n604;Z1413,;r3566
#W+;h;U6948;b378;Z1413,;H}0;r3566<MAGE
w1413,-1881,-2384,;f25;n644;S380,0;r3566<MAGE
#o;w1443,3262,-1771,;f25;n925;Z1443,1
w1413,-2555,-387,;t1148;a1184;n646
#WL14;w1413,-2596,-437,;f80;n650;S392,0
w1413,-3729,-835,;t1178;a1180;n941
?SHAMAN;w1413,-4048,-1345,;t96;n782]] },
    { "F", "35-37 Northern Stranglethorn", 35, 37, "37-38 Dustwallow Marsh", "", [[
?!MAGE;#WL1;w1413,-3770,-898,;f23;n653;Z1454,
?MAGE;#WL1;Z1454,
?MAGE;w1454,-4219,1474,;r8492;n793;x{34,0,1
?MAGE;#o;w1454,-4219,1474,;r8427;n793;x{36,0,1
?MAGE;#o;w1454,-4219,1474,;r8413;n793;x{38,0,1
?MAGE;w1454,-4318,1745,;o17031,2,;n794;Z1454,1
?SHAMAN;w1454,-4225,1933,;r8058;n796;x{34,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10412;n796;x{36,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10391;n796;x{38,0,1
?ROGUE;w1454,-4296,1763,;r8696;n725;x{34,0,1
?ROGUE;#o;w1454,-4296,1763,;r8691;n725;x{36,0,1
?ROGUE;#o;w1454,-4296,1763,;r8621;n725;x{38,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
?WARLOCK;#o;w1454,-4363,1835,;r7648;n387;x{34,0,1
?WARLOCK;#o;w1454,-4363,1835,;r2362;n387;x{36,0,1
?WARLOCK;w1454,-4363,1835,;r11711;n387;x{38,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
?PRIEST;w1454,-4180,1453,;r2767;n378;x{34,0,1
?PRIEST;#o;w1454,-4180,1453,;r6066;n378;x{36,0,1
?PRIEST;#o;w1454,-4180,1453,;r6078;n378;x{38,0,1
w1454,-3995,1780,;t1436;n801
w1454,-4735,1953,;t1184;n780
?HUNTER;w1454,-4611,2135,;r24560;n799;x{36,0,1
?!HUNTER;w1454,-4460,1685,;o10592,3,;n251;Z1454,1
w1454,-4439,1634,;B135;n164;Z1454,1;b1637
#W+;z1411;Z1411,
#LL1;w1411,-4649,1322,40;z1434;Z1434,
?MAGE;w1434,211,-12434,;B943;n944;b117;r3567
w1434,171,-12413,;a570;n945
w1434,166,-12398,;a568;n946
w1434,166,-12351,;a629;a596;n947
w1434,166,-12351,;a581;n948
?HUNTER;w1434,208,-12358,;o3030,1800,190;n949
#W+;s100
a583;n950;w1434,-55,-11617,;t583;t5762;t5763;a194;n951;w1434,-55,-11629,;a185;n952;w1434,-52,-11621,;a190;n953;w1434,-48,-11618,
#WL2;c575,1;m954
#WL2;c185,1;m955
#l;#LL2;w1434,-426,-11729,0;w1434,-129,-11605,60;w1434,-119,-11674,60;w1434,-185,-11783,60;w1434,-284,-11787,60;w1434,-396,-11749,60;w1434,-426,-11729,60;w1434,-478,-11728,60;w1434,-527,-11690,60;w1434,-514,-11615,60;w1434,-459,-11603,60;w1434,-398,-11567,60;w1434,-348,-11596,60;w1434,-329,-11660,60;w1434,-358,-11694,60;w1434,-393,-11749,60;c190,1;m956
?WARRIOR;#W+;s101
?WARRIOR;#l;w1434,-586,-11677,0;w1434,-586,-11677,50;w1434,-634,-11656,50;w1434,-664,-11639,50;w1434,-663,-11574,50;w1434,-640,-11535,50;w1434,-581,-11541,50;w1434,-555,-11582,50;w1434,-584,-11615,50;o3357,8,1712;m957;m958
#W+;c575,1;m954
#l;w1434,47,-11651,0;w1434,-256,-11773,60;w1434,-143,-11762,60;w1434,-50,-11695,60;w1434,77,-11688,60;w1434,136,-11601,60;w1434,216,-11530,60;w1434,85,-11605,60;w1434,47,-11651,60;c185,1;m955
t185;a186;n952;w1434,-52,-11621,;t190;a191;n953;w1434,-48,-11618,
#WL3;c575,1;m954
w1434,212,-11717,;a97328
#l;w1434,243,-11645,0;w1434,243,-11645,60;w1434,326,-11547,60;w1434,409,-11692,60;w1434,383,-11747,60;w1434,402,-11888,60;w1434,268,-11760,60;c191,1;m959;c186,1;m960
#l;#LL3;w1434,429,-11824,0;w1434,429,-11824,60;w1434,446,-11864,60;w1434,486,-11884,60;w1434,544,-11879,60;w1434,601,-11863,60;w1434,708,-11826,60;w1434,581,-11837,60;w1434,523,-11843,60;w1434,483,-11813,60;w1434,447,-11778,60;c194,1;m961
#W+;s100
t191;a192;n953;w1434,-48,-11618,;t186;a187;n952;w1434,-52,-11621,;t194;a195;n951;w1434,-55,-11629,
#l;w1434,-319,-11781,0;w1434,153,-11543,90;w1434,26,-11518,90;w1434,-127,-11611,90;w1434,-319,-11654,90;w1434,-319,-11781,90;c575,1;m954
#W+;c187,1;m962
#l;w1434,58,-11832,0;w1434,102,-11752,50;w1434,383,-12003,50;w1434,319,-11994,50;w1434,268,-11973,50;w1434,58,-11832,50;c581,1;m963;m964;m965;c189,1;c596,1
#l;w1434,172,-11841,0;w1434,172,-11841,60;w1434,217,-11952,60;w1434,192,-12020,60;w1434,38,-11917,60;c187,1;m962
#l;w1434,185,-12058,0;w1434,281,-12220,50;w1434,147,-12164,50;w1434,45,-12254,50;w1434,-76,-12309,50;w1434,-261,-12237,50;w1434,-210,-12364,50;w1434,185,-12058,50;c568,1;c195,1;m966
#W+;s117
w1434,166,-12351,;t581;a582;n948
w1434,166,-12351,;a629;n947
w1434,168,-12396,;t568;a569;n946
?HUNTER;w1434,208,-12358,;o3030,2600,629;n949
?HUNTER;w1434,228,-12389,;r14303;n967;x{36,0,1
?HUNTER;#o;w1434,228,-12389,;r14320;n967;x{38,0,1
w1434,640,-12141,;c629,1
#l;w1434,474,-11961,0;w1434,474,-11961,60;w1434,566,-11943,60;w1434,636,-11903,60;w1434,739,-11887,60;w1434,740,-11949,60;w1434,638,-11976,60;w1434,500,-12010,60;c605,1;m968
?WARRIOR;#WL4;c189,1;m969;m970;m971;c582,1;m971;c596,1;m969;m970;m971;c1712,2;m969;m970;m971
?!WARRIOR;#WL4;c189,1;m969;m970;m971;c582,1;m971;c596,1;m969;m970;m971
#WL5;c97328,1;qo97328
w1434,724,-11713,;a97329;n972
#l;Ww1434,647,-11549,70;Ww1434,657,-11705,70;Ww1434,565,-11689,70;Ww1434,586,-11561,70;c97329,1;m973;m970;m971;m974;m975;m976;m969
w1434,724,-11713,;t97329;a97331;n972;qc97329
#o;w1434,724,-11713,;a97331;n972;qd97329
#LL4;c97331,1;n972;qo97331
?WARRIOR;#l;#LL5;w1434,920,-11762,0;w1434,920,-11762,50;w1434,893,-11711,50;w1434,881,-11629,50;w1434,941,-11674,50;w1434,985,-11671,50;w1434,966,-11735,50;c189,1;m969;m970;m971;c582,1;m971;c596,1;m969;m970;m971;c1712,2;m969;m970;m971
?!WARRIOR;#l;#LL5;w1434,920,-11762,0;w1434,920,-11762,50;w1434,893,-11711,50;w1434,881,-11629,50;w1434,941,-11674,50;w1434,985,-11671,50;w1434,966,-11735,50;c189,1;m969;m970;m971;c582,1;m971;c596,1;m969;m970;m971
Ww1434,647,-11549,70;Ww1434,657,-11705,70;Ww1434,565,-11689,70;Ww1434,586,-11561,70;c97328,1;qo97328
?MAGE;#o;#WL6;h;U6948;b117;S117,0;H}0
#WL6;s117;H{0<MAGE
#LL6;t582;n948;w1434,169,-12348,;t596;t629;a95748;n947;w1434,162,-12347,
?HUNTER;w1434,228,-12389,;r14303;n967;x{36,0,1
#WL7;w1434,147,-12415,;f18;n977;S35,0
w1434,499,-14457,;t79235;a79236;n978;qo79235
#o;w1434,499,-14457,;a79236;n978;qd79235
w1434,495,-14452,;o4600,1,79236;n979;qd79235
w1434,499,-14457,;t79236;a79242;n978;qd79235
w1434,540,-14298,;t97328;n980;qc97328
w1434,540,-14298,;t97331;n980;qo97331
w1434,543,-14296,;t1180;a1181;n980
w1434,416,-14470,;t575;a577;n785
#LL7;w1434,425,-14492,;V;n791;S35,1
?ROGUE;#o;w1434,509,-14451,;r8691;n981;x{36,0,1
?ROGUE;w1434,509,-14451,;r8621;n981
w1434,502,-14453,;t1115;n788
w1434,485,-14440,;t1181;a1182;n982
w1434,504,-14449,;f20;n790;S35,1;qo570,192,569,577,5851,213
#WL8;w1434,-132,-12654,0;c570,1;m983;c192,1;m983;c570,2;m984
#l;#LL8;w1434,-108,-12513,0;w1434,-158,-12486,50;w1434,-207,-12428,50;w1434,-133,-12432,50;w1434,-51,-12471,50;w1434,-108,-12513,50;c569,1;m985;c569,2;m986
#WL9;c577,1;m987
#WL10;c213,1;m988
w1434,-507,-11936,40;w1434,-466,-11949,12;w1434,-478,-11976,12;w1434,-492,-11969,12;w1434,-501,-11950,;o5851,1,;m989;qo1182
#W+;w1434,-553,-12034,6
#LL10;w1434,-544,-12034,;c1182,1
#l;w1434,-108,-12513,0;w1434,-108,-12513,50;w1434,-158,-12486,50;w1434,-207,-12428,50;w1434,-133,-12432,50;w1434,-51,-12471,50;c569,1;m985;c569,2;m986
#l;w1434,-540,-12064,0;w1434,-540,-12064,60;w1434,-496,-12105,60;w1434,-573,-12139,60;w1434,-614,-12171,60;w1434,-675,-12159,60;w1434,-733,-12166,60;w1434,-731,-12102,60;w1434,-780,-12020,60;w1434,-757,-11983,60;w1434,-736,-11934,60;w1434,-668,-11924,60;w1434,-644,-11883,60;w1434,-615,-11858,60;w1434,-561,-11841,60;w1434,-548,-11919,60;w1434,-565,-11991,60;c213,1;m988
#l;w1434,-540,-12064,60;w1434,-496,-12105,60;w1434,-573,-12139,60;w1434,-614,-12171,60;w1434,-675,-12159,60;w1434,-733,-12166,60;w1434,-731,-12102,60;w1434,-780,-12020,60;w1434,-757,-11983,60;w1434,-736,-11934,60;w1434,-668,-11924,60;w1434,-644,-11883,60;w1434,-615,-11858,60;w1434,-561,-11841,60;w1434,-548,-11919,60;w1434,-565,-11991,60;x36,50000,
#WL11;c570,2;m984
?!HUNTER;#W+;U10592;i10592,1
#l;#LL11;w1434,-894,-12186,0;w1434,-819,-12125,40;w1434,-847,-12170,40;w1434,-894,-12186,40;w1434,-943,-12250,40;w1434,-988,-12222,40;w1434,-986,-12163,40;w1434,-986,-12081,40;w1434,-924,-12013,40;w1434,-863,-12019,40;w1434,-826,-12071,40;c570,1;c192,1;m983
#l;#LL9;w1434,-894,-12186,0;w1434,-819,-12125,40;w1434,-847,-12170,40;w1434,-894,-12186,40;w1434,-943,-12250,40;w1434,-988,-12222,40;w1434,-986,-12163,40;w1434,-986,-12081,40;w1434,-924,-12013,40;w1434,-863,-12019,40;w1434,-826,-12071,40;c570,2;m984
#l;w1434,-480,-11889,0;w1434,-358,-11996,0;w1434,-248,-12454,0;w1434,-418,-12099,0;w1434,-480,-11889,50;w1434,-410,-11820,50;w1434,-313,-11892,50;w1434,-358,-11996,50;w1434,-311,-12088,50;w1434,-293,-12243,50;w1434,-248,-12454,50;w1434,-283,-12502,50;w1434,-331,-12366,50;w1434,-371,-12215,50;w1434,-418,-12099,50;c577,1;m987
w1434,-604,-11505,;a97047;n990
#W+;c97047,1;m991;m992;qo97047
w1434,-945,-11498,;c97047,2;qo97047
#LL12;w1434,-891,-11399,;c97047,1;m991;m992;qo97047
w1434,-604,-11505,;t97047;a97048;n990;qc97047
#o;w1434,-604,-11505,;a97048;n990;qd97047
#l;w1434,-319,-11781,0;w1434,-127,-11611,90;w1434,-319,-11654,90;w1434,-319,-11781,90;w1434,153,-11543,90;w1434,26,-11518,90;c575,1;m954
#W+;s100
t192;a193;n953;w1434,-48,-11618,;t187;a188;n952;w1434,-52,-11621,;t195;a196;n951;w1434,-55,-11629,
w1434,166,-11909,;c188,1;m993
w1434,-52,-11621,;t188;n952
?MAGE;#o;#WL13;h;U6948;b117;S117,0;H}0
#WL13;s117;H{0<MAGE
w1434,169,-12348,;a638;n948;qa639
w1434,168,-12396,;t569;n946
w1434,171,-12413,;t570;n945
#LL13;#WL14;w1434,147,-12415,;f18;n977;S35,0
w1434,483,-14439,;t1182;a1183;n982
t189;t213;a209;n789;w1434,498,-14450,;t201;a1116;n788;w1434,501,-14453,
w1434,490,-14453,;t605;a600;n787
w1434,454,-14430,;t97048;n994;qo97048
?ROGUE;w1434,509,-14451,;r8691;n981;x{36,0,1
?ROGUE;#o;w1434,509,-14451,;r8621;n981;x{38,0,1
#LL14;w1434,425,-14492,;V;n791;S35,1
?ROGUE;w1434,409,-14438,;V;n995;S35,1
w1434,416,-14470,;t577;a628;n785;qc577
#o;w1434,416,-14470,;a628;n785;qd628
?DRUID;#WL15;Z1450,
?DRUID;#o;w1450,-2594,7867,;r9493;n684;x{36,0,1
?DRUID;#LL15;w1450,-2594,7867,;r5201;n684;x{38,0,1
?MAGE;Z1454,;r3567
?MAGE !MAGE;#o;#W+;h;U6948;b1637;Z1454,;r3567<MAGE
?!MAGE;w1454,-4447,1641,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n996
w1454,-4376,1628,;n685
w1454,-4460,1685,;o3853,1,1203;n251
w1454,-4488,1779,;o3713,3,1218;n997
?MAGE;w1454,-4219,1474,;r8427;n793;x{36,0,1
?MAGE;#o;w1454,-4219,1474,;r8413;n793;x{38,0,1
?MAGE;w1454,-4223,1475,;r11417;n998;x{40,0,1
?MAGE;w1454,-4318,1745,;o17031,2,;o17032,1,;n794;x{40,0,1;Z1454,1
?MAGE;w1454,-4318,1745,;o17031,2,;n794;Z1454,1
?SHAMAN;w1454,-4225,1933,;r10412;n796;x{36,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10391;n796;x{38,0,1
?WARLOCK;w1454,-4363,1835,;r2362;n387;x{36,0,1
?WARLOCK;#o;w1454,-4363,1835,;r11711;n387;x{38,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
?WARRIOR;w1454,-4801,1981,;r1680;n798;x{36,0,1
?WARRIOR;#o;w1454,-4801,1981,;r8820;n798;x{38,0,1
?HUNTER;w1454,-4607,2101,;r14303;n383;x{36,0,1
?HUNTER;#o;w1454,-4607,2101,;r14320;n383;x{38,0,1
?HUNTER;w1454,-4611,2135,;r24560;n799;x{36,0,1
?PRIEST;w1454,-4180,1453,;r6066;n378;x{36,0,1
?PRIEST;#o;w1454,-4180,1453,;r6078;n378;x{38,0,1]] },
    { "F", "37-38 Dustwallow Marsh", 37, 38, "38-39 Alterac/Arathi", "", [[
#o;l40
#WL1;w1454,-4313,1676,;f55;n587;Z1445,
#LL2;w1445,-2535,-3701,;a1268
#LL3;w1445,-2541,-3722,;a1269
w1445,-2531,-3734,;a1251
#QL3;w1445,-2820,-3372,;a1177;n999
w1445,-2824,-3106,;a1201;n1000
?HUNTER;w1445,-2839,-3087,;o3030,2600,1322<HUNTER;n1001
w1445,-2887,-3149,;t1268;t1269;t1251;a1321;n1002
#LL1;w1445,-2891,-3111,;t1321;a1322;n1003
#WL4;c1322,1;m1004;m1005;m1006;m1007
w1445,-3125,-3317,;a1273;n1008
w1445,-3206,-3363,;c1273,1;n1008;qo1273
#W+;w1445,-3183,-2944,0;w1445,-3056,-2868,0;w1445,-3019,-2819,0;w1445,-2971,-2926,0;w1445,-2951,-2999,0;w1445,-2972,-3223,0;w1445,-2971,-3342,0;w1445,-3110,-3266,0;c1201,1;m1009
w1445,-3437,-2646,;a1270;a1;n1010
c1270,1;n1010;m1011
w1445,-3885,-2952,;a1218;t1218;a1206;n1012
w1445,-3886,-2941,;a1238
#l;w1445,-4010,-2779,0;w1445,-3958,-2818,50;w1445,-4010,-2779,50;w1445,-3993,-2621,50;w1445,-4035,-2575,50;c1177,1;m1013;m1014;m1015;m1016
#W+;c1201,1;m1009
#l;w1445,-2860,-2758,90;w1445,-2697,-2782,90;w1445,-2781,-2915,40;w1445,-2860,-2758,40;w1445,-2697,-2782,40;w1445,-2781,-2915,40;c1206,1;m1017;m1018;m1018;m1019;m1020
#l;#LL4;w1445,-3183,-2944,0;w1445,-3056,-2868,0;w1445,-3019,-2819,0;w1445,-2971,-2926,0;w1445,-2951,-2999,0;w1445,-2972,-3223,0;w1445,-2971,-3342,0;w1445,-3110,-3266,0;w1445,-3183,-2944,40;w1445,-3056,-2868,40;w1445,-3019,-2819,40;w1445,-2971,-2926,40;w1445,-2951,-2999,40;w1445,-2972,-3223,40;w1445,-2971,-3342,40;w1445,-3110,-3266,40;w1445,-3101,-3205,40;c1201,1;m1009
#l;w1445,-2959,-2981,0;w1445,-3127,-2925,0;w1445,-2836,-3464,0;w1445,-3086,-3693,0;w1445,-2997,-3829,0;w1445,-2959,-2981,50;w1445,-3009,-2943,50;w1445,-3127,-2925,50;w1445,-2984,-3325,50;w1445,-2836,-3464,50;w1445,-2976,-3541,50;w1445,-3086,-3693,50;w1445,-2997,-3829,50;w1445,-2917,-3857,50;c1322,1;m1004;m1005;m1006;m1007
#W+;s496
w1445,-2824,-3106,;t1201;t1238;a1202;n1000
w1445,-2891,-3111,;t1322;a1323;n1003
w1445,-2891,-3146,;t1323;t1273;a1276;n1002;qc1273
w1445,-2891,-3146,;t1323;a1276;n1002
w1445,-2823,-3374,;t1177;n999
w1445,-3886,-2941,;a1239
w1445,-3885,-2952,;t1206;n1012
#o;w1445,-3885,-2952,;a1203;t1203;n1012;i3853,1;qd1206
#s;#WL6;s722;DRFD
#l;w1445,-3977,-2768,0;w1445,-4008,-2600,0;w1445,-3819,-2562,0;w1445,-3977,-2768,60;w1445,-4008,-2600,60;w1445,-3819,-2562,60;x37,71300,
#l;w1445,-3977,-2768,0;w1445,-4008,-2600,0;w1445,-3819,-2562,0;w1445,-3977,-2768,60;w1445,-4008,-2600,60;w1445,-3819,-2562,60;x37,64130,
#l;w1445,-3977,-2768,0;w1445,-4008,-2600,0;w1445,-3819,-2562,0;w1445,-3977,-2768,60;w1445,-4008,-2600,60;w1445,-3819,-2562,60;H{0;D!RFD
w1445,-4729,-3829,;c1202,1;m1021
#W+;w1445,-4629,-3782,;k
w1445,-2828,-3108,;t1239;a1240;t1202;n1000;qd1238
w1445,-2828,-3108,;t1202;n1000
#o;#LL7
#o;#W+;w1454,-4313,1676,;f77;n587;Z1454,1;DRFD
#WL6;w1413,-2069,-4486,200;DRFD
#WL6;a3341;a6521;n284;n165;qd6522;DRFD
#o;#WL6;a3341;n284;qa6522;DRFD
#W+;w1413,-2069,-4486,50;w1413,-2132,-4592,50;w1413,-2261,-4648,50;c6521,1;m287;qo6521;DRFD
w1413,-2344,-4802,;a6626;n288;DRFD
#W+;c6626,1;m289;c6626,2;m290;c6626,3;m291;qo6626;DRFD
#l;w1413,-2299,-4853,0;w1413,-2261,-4648,0;w1413,-2132,-4592,0;w1413,-2069,-4486,0;w1413,-2299,-4853,50;w1413,-2261,-4648,50;w1413,-2132,-4592,50;w1413,-2069,-4486,50;c6521,1;m287;qo6521;DRFD
#l;w1413,-2264,-4624,0;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;c6626,1;m289;c6626,2;m290;c6626,3;m291;qo6626;DRFD
w1413,-2344,-4802,;t6626;n288;qc6626;DRFD
#LL6;w1413,-2368,-4676,0;w1413,-2368,-4676,30;w1414,-2533,-4663,;s722;DRFD
a3523;t3523;a3525;a1;n292;DRFD
c3525,1;n292;qo3525;DRFD
t3525;qc3525;DRFD
c3341,1;m293;qo3341;DRFD
?DRUID;#WL8;Z1450,
?DRUID;#o;w1450,-2594,7867,;r5201;n684;x{38,0,1
?DRUID;#LL8;w1450,-2594,7867,;r9634;n684;x{40,0,1
?DRUID;h;U6948;b1637;Z1454,
?!MAGE !DRUID;h;U6948;H}0;b1637;Z1454,
?!MAGE !DRUID;w1445,-2842,-3149,;f23;n642;Z1445,1;H{0
?SHAMAN;w1454,-4225,1933,;r10391;n796;x{38,0,1
?SHAMAN;#o;w1454,-4225,1933,;r8134;n796;x{40,0,1
?ROGUE;w1454,-4296,1763,;r8621;n725;x{38,0,1
?ROGUE;#o;w1454,-4296,1763,;r8624;n725;x{40,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1;DRFD
?WARRIOR;w1454,-4801,1981,;r8820;n798;x{38,0,1
?WARRIOR;#o;w1454,-4801,1981,;r20660;n798;x{40,0,1
?HUNTER;w1454,-4607,2101,;r14320;n383;x{38,0,1
?HUNTER;#o;w1454,-4607,2101,;r14324;n383;x{40,0,1
?HUNTER;w1454,-4611,2135,;r14925;n799;x{40,0,1
?PRIEST;w1454,-4180,1453,;r6078;n378;x{38,0,1
?PRIEST;#o;w1454,-4180,1453,;r8106;n378;x{40,0,1
?HUNTER;#o;w1454,-4776,1914,;V;n686;M{6.7952;e;e;i11307,{1;Z1454,1
?HUNTER;w1454,-4356,1521,;o3030,2600,232;n1022;Z1454,1
?HUNTER;w1454,-4356,1521,;o11285,2600,232;n1022;x{40,0,1;Z1454,1
?Orc !WARLOCK;#o;w1454,-4654,2151,;r825;V;x{40,0,1;M{90;n1023;n1024
?Troll MAGE;#o;#W+;Z1454,;x{40,0,1;M{90
?Troll;#o;#W+;s367;x{40,0,1;M{90
?Troll;#o;w1411,-4885,-853,;r10861;V;x{40,0,1;M{90;n1025;n1026
?WARLOCK;w1454,-4363,1835,;r11711;n387;x{38,0,1
?WARLOCK;w1454,-4363,1835,;R;a3631;n387;x{40,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
?WARLOCK;#W+;w1454,-4314,1676,;f80;Z1413,;n587;qo3631
?WARLOCK;w1413,-3724,-786,;t3631;n1027;qo3631
?WARLOCK;w1413,-3770,-898,;f23;n653;qd3631;Z1454,
?Tauren;#o;#WL9;w1454,-4314,1676,;f22;Z1456,;n587;x{40,0,1;M{90
?Tauren;#o;#W+;s222;x{40,0,1;M{90
?Tauren;#o;#LL9;w1412,-400,-2276,;r132245;V;x{40,0,1;M{90;n1028;n1029
?Tauren;#o;h;U6948;H}0;Z1454,;b1637
?Tauren;#o;w1456,26,-1197,;f23;n604;H{0;Z1454,
#s;#WL10;s796;DSM
?!MAGE;#W+;z1411;Z1454,1
?!MAGE;w1411,-4649,1322,40;z1420;Z1420,
?MAGE;Z1458,
?MAGE;w1458,56,1814,;r8413;n863;x{38,0,1
?MAGE;#o;w1458,56,1814,;r8423;n863;x{40,0,1
?MAGE;w1458,65,1778,;r11418;n533;x{40,0,1
?MAGE;w1458,163,1665,;t3341;n284;qc3341;DRFD
?MAGE;w1458,79,1777,;o17031,2,;n534;Z1458,1
#WL11;w1458,375,1464,15;DSM
#o;w1458,334,1288,;t6521;n165;qc6521;DSM
#LL11;w1458,334,1288,;a1048;n165;DSM
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12;qd1109;DSM
w1458,405,1434,;a1113;n235;qd1109;DSM
?Scourge !WARLOCK;#o;#W+;s159;x{40,0,1;M{90
?Scourge !WARLOCK;#o;w1420,318,2255,;r10906;V;x{40,0,1;M{90;n1030;n1031
#LL10;w1415,-695,2841,30;w1415,-811,2893,;s796;Z304,;Z305,;DSM
?!Scourge;#WL12;c1049,1;DSM
#WL13;c1113,1;qo1113;DSM
#LL12;c1048,4;c1048,3;c1048,1;c1048,2;qo1048;m295;m296;m297;m298;DSM
?!Scourge;#LL13;c1049,1;qo1049;DSM
?MAGE;#WL14;Z1458,;DSM
?!MAGE;#W+;w1458,239,1819,150;Z1458,;DSM
#W+;w1458,375,1464,15;qc1048;DSM
#LL14;w1458,334,1288,;t1048;qc1048;n165;DSM
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12;qc1113;DSM
w1458,405,1434,;t1113;n235;qc1113;DSM]] },
    { "F", "38-39 Alterac/Arathi", 38, 39, "39-40 Badlands", "", [[
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12
w1458,392,1443,;a232;n1032
w1458,402,1429,;t97985;n865;qc97985
w1458,311,1528,;t232;a238;n1033
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12
w1458,392,1443,;t238;a243;n1032
w1458,163,1665,;t3341;n284;qc3341;DRFD
?PALADIN;w1458,418,1783,;r3472;n807;x{38,0,1
?PALADIN;#o;w1458,418,1783,;r5589;n807;x{40,0,1
?HUNTER;#o;w1458,348,1630,;V;n1034;M{6.7952;e;e;Z1458,1
?HUNTER;#o;#WL1;U11307;i11307,1;e;e;x{42,0,1
?HUNTER;#o;#WL1;i11307,1;e;e
?HUNTER;#o;w1458,310,1666,;o2531,1,503;n805;M{5.0552;e;e;Z1458,1
?HUNTER;#o;#WL1;i2531,1;e;e
?HUNTER;#o;#WL1;U2531;i2531,1;e;e;x{39,0,1
?ROGUE;#o;w1458,310,1666,;o2528,1,503;M{4.6652;e;e;n805;Z1458,1
?ROGUE;#o;w1458,310,1666,;o2534,1,503;M{4.0888;e;e;n805;Z1458,1
?ROGUE;#o;#WL1;U2528;i2528,1;e;e
?ROGUE;#o;#WL1;i2534,1;e;e
?PRIEST;#o;w1458,206,1706,;o5239,1,503;M{4.0769;e;e;n1035;Z1458,1
?PRIEST;#o;#WL1;U5239;i5239,1;e;e
?PRIEST;#o;#WL1;U5239;i5239,1;e;e;x{41,0,1
?WARRIOR;w1458,130,1560,;o15326,400,1713;n1036;Z1458,1
?WARRIOR;#W+;o4480,8,1713;o4479,8,1713;o4481,8,1713;o3357,8,1713;n1037
?WARRIOR;w1458,188,1579,;o6052,2,1713;n1037;Z1458,1
w1458,188,1579,;o3829,1,713;o4389,1,714;o929,1,715;o3823,1,715;o2868,1,716;o4611,9,705;o3404,4,703;Z1458,1;n1037;G
w1458,188,1579,;o3829,1,713;o4389,1,714;o4611,9,705;o3404,4,703;Z1458,1;n1037;O
w1458,276,1602,;o3713,1,7321;n810;i3712,10;Z1458,1
?WARRIOR;#WL2;w1458,266,1567,;f17;n368;Z1417,
?WARRIOR;#LL3;w1417,-3269,-847,;o4481,8,1713;m1038
?WARRIOR;w1417,-2741,-1348,;o4480,8,1713;m1039
?WARRIOR;#LL2;w1417,-1784,-855,;o4479,8,1713;m1040
?WARRIOR;#WL1;s272;Z1417,1
#WL1;w1458,266,1567,;f13;n368;Z1424,;Z1458,1<WARRIOR
#o;X1048;DSM
#o;X1113;DSM
#o;X6521;DSM
#o;X6626;DSM
#o;X3341;DSM
?!Scourge;#o;X1049;DSM
?!WARRIOR;#LL1;a557;n262;w1424,-905,-45,;a545;n263;w1424,-901,-47,
w1424,-937,-42,;a566;n1041;qd549
w1424,-926,-7,;a7321;t7321;n816;i3712,10
w1424,-957,-41,;a503;n552;qd498
?WARRIOR;w1416,-1470,251,;U6052;t1714;n415;i6052,1
?WARRIOR;w1416,-1470,251,;t1714;n415
?WARRIOR;w1416,-1470,251,;t1712;a1713;n415
?WARRIOR;#LL4;w1416,-1473,339,;c1713,1;m1042
?WARRIOR;w1416,-1470,251,;t1713;t1792;n415
#WL5;c566,1;m1043;qd549
#l;w1416,-912,680,0;w1416,-983,689,0;w1416,-971,750,0;w1416,-946,681,8;w1416,-912,680,8;w1416,-983,689,8;w1416,-961,724,8;w1416,-971,750,12;c503,1;m1044;qd498
#LL5;w1416,-897,682,;t503;a506;n1045;qd498
#W+;s272
w1424,-957,-41,;t506;a507;n552;qd498
w1424,-929,-33,;t566;n551;qc566
w1424,-942,-6,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n554;S272,1
?WARRIOR;#LL1;a557;n262;w1424,-905,-45,;a545;n263;w1424,-901,-47,
?skip;#W+;w1416,-398,48,90;w1416,-510,40,90;o5810,1,;m823;m824;m567;m825
?skip;w1416,-268,227,;U5810;c1136,1;m826
#l;w1416,79,392,0;w1416,174,502,0;w1416,79,392,50;w1416,174,502,50;c545,1;m272;c545,2;m273;c557,1;m273
?!HUNTER;#W+;U10592;i10592,1
w1416,-317,1229,;c507,1;m1046;m1047;qd506
w1416,-317,1233,;t507;a508;n1048;qd506
#l;w1416,-555,1181,0;w1416,-717,1115,0;w1416,-790,1000,0;w1416,-843,942,0;w1416,-888,681,0;w1416,-555,1181,70;w1416,-717,1115,70;w1416,-790,1000,70;w1416,-843,942,70;w1416,-888,681,70;c566,1;m1043;qd549
#WL6;s272
w1424,-929,-33,;t566;n551;qc566
w1424,-957,-41,;t508;n552;qo508
#LL6;t545;n263;w1424,-903,-46,;t557;n262;w1424,-901,-47,
#WL7;w1424,-858,3,;f17;n548;Z1417,
#o;X566
#o;X518
#o;X519
#o;X520
#o;X507
w1417,-3523,-947,;t638;qo638;n1049
w1417,-3541,-945,;a678;n845
w1417,-3482,-947,;a675;n848
w1417,-3556,-1007,;t675;a701;a673<ROGUE;n850;O<ROGUE
?ROGUE;w1417,-3556,-1007,;t675;a701;n850;G
#LL7;w1417,-3117,-945,;a642
#l;w1417,-3902,-876,0;w1417,-3775,-1091,20;w1417,-3828,-1068,20;w1417,-3833,-1016,20;w1417,-3875,-974,20;w1417,-3922,-893,20;w1417,-4002,-885,20;w1417,-3917,-829,20;w1417,-3902,-876,20;c642,1;m1050;m1051;m1052
w1417,-3901,-876,;t642;a651
?skip;w1417,-3888,-817,;w1417,-3518,-832,30
w1417,-3268,-849,;c651,2;m1038
w1417,-2739,-1353,;c651,3;m1039
w1417,-1785,-856,;c651,1;m1040;i4481,1;U4481
w1417,-1785,-856,;c651,1;m1040;i4481,{1
?ROGUE;#W+;U133694
?ROGUE;w1417,-1832,-1680,;t96784;a96785;U133694;qo96784
?ROGUE;#o;w1417,-1832,-1680,;a96785;U133694;qd96784
?ROGUE;#o;#W+;c673,1;m1053;O
?ROGUE;w1417,-1928,-1695,;c96785,1;qo96785
?ROGUE;w1417,-1832,-1680,;t96785;U133694;qc96785
?ROGUE;#l;w1417,-1927,-1679,0;w1417,-1933,-1644,0;w1417,-1927,-1679,50;w1417,-1933,-1644,50;c673,1;m1053;O
w1417,-2170,-1509,;t651;a652
w1417,-2170,-1509,;t651;a652
?HUNTER;#l;w1417,-3289,-880,70;w1417,-3091,-1165,70;w1417,-2573,-1497,70;w1417,-1965,-1444,70;w1417,-1626,-1009,70;w1417,-1817,-861,70;w1417,-1803,-1223,70;w1417,-1965,-1444,70;w1417,-2573,-1497,70;w1417,-3091,-1165,70;w1417,-3289,-880,0;c652,1;m1054
?!HUNTER;#l;w1417,-3289,-880,70;w1417,-3091,-1165,70;w1417,-2573,-1497,70;w1417,-1965,-1444,70;w1417,-1626,-1009,70;w1417,-1817,-861,70;w1417,-1803,-1223,70;w1417,-1965,-1444,70;w1417,-2573,-1497,70;w1417,-3091,-1165,70;w1417,-3289,-880,0;c652,1;m1054
w1417,-2165,-1527,;t652;qc652
w1417,-2165,-1527,;a688;qd652
?skip;w1417,-2163,-2035,;w1417,-2618,-1472,30
#W+;c701,1;m1055
#l;w1417,-2804,-1923,0;w1417,-2741,-1918,50;w1417,-2804,-1923,50;w1417,-2796,-1962,50;w1417,-2829,-2005,15;w1417,-2799,-2052,20;c678,1;m1056;c678,2;m1057;m1058
#l;w1417,-2656,-1782,0;w1417,-2766,-1659,70;w1417,-2675,-1693,70;w1417,-2656,-1782,70;w1417,-2597,-1915,70;w1417,-2530,-1975,70;w1417,-2524,-2043,70;w1417,-2616,-2067,70;c701,1;m1055
w1417,-2165,-1527,;t652;qc652
w1417,-2165,-1527,;a688;qd652
w1417,-3029,-1554,;c92519,1;qo92519
#W+;w1417,-3513,-930,150;S321,0
w1417,-3556,-1007,;t701;a702;a673;n850;G
w1417,-3556,-1007,;t673<ROGUE;t701;a702;O<ROGUE
w1417,-3509,-1019,;t92519;n862;qc92519
w1417,-3545,-988,;t688;n1059;qd652
w1417,-3482,-947,;t702;n848
w1417,-3538,-947,;t678;a679;n845;G
w1417,-3538,-947,;t678;n845
w1417,-3525,-912,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n847;S321,1
w1417,-3482,-947,;a847;n848
w1417,-3556,-1007,;t847;n850
w1417,-3509,-1019,;a6622;n862
w1417,-3496,-1017,;U16991;c6622,1;n1060;n1061;n1062;qo6622
w1417,-3509,-1019,;t6622;n862;qc6622
#o;qd6622
w1417,-3531,-930,;a680;n1063;G
w1417,-3523,-947,;a639;n1049;G
#W+;s324;G
#W+;c679,1;m1064;c679,2;m1065;qo679;G3
w1417,-1541,-1725,30;w1417,-1572,-1739,;c680,1;m1066;qo680;G3
#l;w1417,-1547,-1713,0;w1417,-1547,-1713,50;w1417,-1588,-1704,50;w1417,-1605,-1735,50;w1417,-1640,-1742,50;w1417,-1653,-1703,50;w1417,-1718,-1710,50;w1417,-1668,-1759,50;w1417,-1619,-1794,50;w1417,-1569,-1793,50;w1417,-1524,-1751,50;c679,1;m1064;c679,2;m1065;qo679;G3
#W+;c639,1;m1067;m1068;m1069;m830;qo639;G3
#l;w1417,-1927,-1679,0;w1417,-1933,-1644,0;w1417,-1927,-1679,50;w1417,-1933,-1644,50;c673,1;m1053;qo673;G3
#l;w1417,-1793,-1636,0;w1417,-1793,-1636,40;w1417,-1867,-1709,40;w1417,-1834,-1582,40;w1417,-1930,-1613,40;c639,1;m1067;m1068;m1069;m830;qo639;G3
?skip;#W+;k;G
#WL8;w1417,-3513,-930,150;S321,0;G
w1417,-3556,-1007,;t673;n850;qc673;G
w1417,-3540,-947,;t679;qc679;n845;G
w1417,-3531,-930,;t680;n1063;qc680;G
w1417,-3523,-947,;t639;n1049;qc639;G
#o;#LL8;w1417,-3545,-988,;a687;n1059;qd688;G
#W+;w1417,-1644,-1948,30;w1417,-1662,-2051,25
w1417,-2013,-2117,;a663;n1070
w1417,-2029,-2086,;t663;n1071
w1417,-2047,-2090,;a662;n1072
a664;n1073;w1417,-2091,-2072,;a665;n1074;w1417,-2086,-2067,
w1417,-2152,-2046,;c665,1;m1075
w1417,-2083,-2065,;t665;a666;n1076
?!DRUID !WARLOCK !SHAMAN;#WL9;U5996;i5996,1
#WL11;c664,1;m1077;c664,2;m1078
#WL9;U4491;c666,1
w1417,-1709,-2175,;c662,2
w1417,-1696,-2162,;c662,1
w1417,-1603,-2188,;c662,3
#LL9;w1417,-1610,-2176,;c662,4
#l;#LL11;w1417,-1561,-2152,0;w1417,-1561,-2152,60;w1417,-1504,-2281,60;w1417,-1785,-2313,60;w1417,-1734,-2190,60;w1417,-1702,-2286,60;U4491;c666,1
#l;#LL10;w1417,-1624,-2164,0;w1417,-1624,-2164,60;w1417,-1711,-2168,60;w1417,-1780,-2198,60;w1417,-1700,-2290,60;w1417,-1642,-2213,60;w1417,-1542,-2181,60;w1417,-1578,-2149,60;c664,1;m1077;c664,2;m1078
w1417,-2046,-2089,;t662;n1072
w1417,-2086,-2064,;t666;a668;n1076
w1417,-2091,-2073,;t664;n1073
w1417,-2029,-2086,;t668;a669;n1071]] },
    { "F", "39-40 Badlands", 39, 40, "40-41 Stranglethorn Vale", "", [[
#W+;w1417,-2503,-2250,50
w1437,-2801,-2339,;S308,0;qo79242
#W+;w1417,-4247,-1849,;c79242,1;n1079
w1417,-4247,-1849,;o212347,1,79242;m1079;qo79242
w1417,-4256,-1796,;t79242;qo79242
w1417,-4090,-2009,;S308,1;qd79242
#WL1;z1437;qd79242
#o;#WL1;w1437,-1725,-2494,;z1437;qa79242
#o;X639
#o;X652
#o;X673
#o;X680
#o;X640
#o;X679
#o;X643
w1437,-2617,-4086,0;w1437,-2617,-4086,15;w1437,-2431,-4093,15;w1437,-2386,-4009,25;w1437,-2463,-4121,15;w1437,-2465,-4306,15;w1437,-2483,-4424,15;w1437,-2669,-4450,15;w1432,-2691,-4488,15;w1432,-2699,-4674,15;z1432;Z1418,
#o;#LL1
?skip;w1437,-2617,-3427,150;w1437,-3032,-4314,;z1432;m1080;m1081
#W+;w1432,-2693,-5725,0;w1432,-2677,-5786,30;w1432,-2686,-5830,30;w1432,-2714,-5875,30;w1432,-2636,-5983,30;w1432,-2623,-6048,30;w1432,-2534,-6092,30;w1432,-2556,-6163,30;w1432,-2610,-6172,30;w1432,-2625,-6234,30;w1418,-2222,-6383,0;z1418
w1418,-2178,-6632,;p21;n429;qa1419
w1418,-2151,-6673,;V;n1082;qa1419
#o;w1418,-2152,-6646,;a782;n1083;x{40,0,1
w1418,-2139,-6653,;a2258;n301
w1418,-2238,-6677,;a1419;n1084
w1418,-2725,-6634,;a713;t713;n442;i3829,1
w1418,-2725,-6634,;a714;t714;n442;i4389,1;qd713
w1418,-2725,-6634,;a710;n442
w1418,-2721,-6623,;a715;t715;n1085;i929,1;i3823,1;qd714
#WL2;o3404,4,703;m302;m303;m304;c2258,1;m302;m303;m304;c1419,1;m305;m306;m307;m308;c2258,2;m305;m306;m307;m308
#l;w1418,-2661,-6640,0;w1418,-2661,-6640,50;w1418,-2624,-6606,50;w1418,-2576,-6604,50;w1418,-2521,-6570,50;w1418,-2493,-6525,50;w1418,-2447,-6509,50;w1418,-2414,-6516,50;w1418,-2403,-6554,50;w1418,-2455,-6584,50;w1418,-2501,-6599,50;w1418,-2556,-6648,50;w1418,-2588,-6692,50;w1418,-2654,-6689,50;c710,1;c2258,3;m309
#LL2;w1418,-2725,-6634,;t710;a711;n442
#W+;c1419,1;c2258,2;m305;m306;m307;m308
#l;w1418,-2508,-6860,0;w1418,-2508,-6860,50;w1418,-2461,-6860,50;w1418,-2449,-6887,50;w1418,-2452,-6917,50;w1418,-2481,-6915,50;w1418,-2502,-6905,50;o3404,4,703;m302;m303;m304
#WL3;c1419,1;m305;m306;m307;m308;c2258,2;m305;m306;m307;m308;c2258,1;m302;m303;m304
#WL4;w1418,-3136,-6760,;V;n1086
w1418,-3134,-6767,;a705;t705;n1087;i4611,9
a703;t703;n1087;w1418,-3134,-6767,;t1106;a1108;n1088;w1418,-3129,-6764,;qo1106
#o;a703;t703;n1087;w1418,-3134,-6767,;a1108;n1088;w1418,-3129,-6764,;qd1106
#LL4;w1418,-3134,-6767,;a703;t703;n1087
#o;w1418,-2656,-6669,;x40,0,
w1418,-2152,-6646,;a782;n1083
#s;#LL5;c782,1;m1089;m1090;m1091;m1092;m1093;qo782
#l;w1418,-2980,-7135,0;w1418,-2980,-7135,50;w1418,-3223,-7190,50;w1418,-3144,-7336,50;c711,1;m1094
#W+;c1108,1;m1095;m1096;qd1106
w1418,-3357,-7165,;t687;n310;qd652
#l;w1418,-3252,-7047,0;w1418,-3252,-7047,50;w1418,-3283,-7085,50;w1418,-3319,-7086,50;w1418,-3353,-7082,50;w1418,-3383,-7050,50;w1418,-3386,-7014,50;w1418,-3384,-6982,50;w1418,-3348,-6949,50;w1418,-3314,-6950,50;w1418,-3315,-6991,50;w1418,-3317,-7022,50;w1418,-3277,-7022,50;c1108,1;m1095;m1096;qd1106
#LL3;w1418,-3129,-6764,;t1108;a1137;n1088;qd1106
#W+;c2258,1;m302;m303;m304
#l;w1418,-2703,-6803,0;w1418,-3176,-7081,90;w1418,-3002,-7038,90;w1418,-2832,-6929,90;w1418,-2703,-6803,90;c1419,1;c2258,2;m305;m306;m307;m308
#l;w1418,-2508,-6860,0;w1418,-2508,-6860,50;w1418,-2461,-6860,50;w1418,-2449,-6887,50;w1418,-2452,-6917,50;w1418,-2481,-6915,50;w1418,-2502,-6905,50;c2258,1;m302;m303;m304
w1418,-2725,-6634,;t711;a712;n442;G
w1418,-2725,-6634,;t711;n442;O
#l;w1418,-2243,-7142,0;w1418,-2243,-7142,50;w1418,-2110,-7204,50;w1418,-2130,-7256,50;w1418,-2245,-7244,50;c712,1;m1097;G2
w1418,-2725,-6634,;t712;n442;G
w1418,-2721,-6623,;a716;t716;n1085;i2868,1;qd714;qd712
w1418,-2725,-6634,;a734;n442;qd714;qd712
w1418,-2721,-6623,;t734;a777;n1085;qd714;qd712
w1418,-2725,-6634,;t777;a778;n442;qd714;qd712
w1418,-2728,-6666,;c778,1;m1098;qd714;qd712
w1418,-2725,-6634,;t778;n442;qc778
#W+;s340
w1418,-2241,-6672,;t1419;a1420;n1084
w1418,-2139,-6653,;t2258;n301
#o;#WL6;i7846,1
#QL5;w1418,-2152,-6646,;t782;n1083;qc782
?DRUID;#WL7;Z1450,
?DRUID;#o;w1450,-2594,7867,;r9634;n684;x{40,0,1
?DRUID;#LL7;w1450,-2594,7867,;r9750;n684;x{42,0,1
?MAGE;Z1454,;r3567
?MAGE !MAGE;#o;#W+;h;U6948;b1637;Z1454,;r3567<MAGE
?!MAGE;#LL6;w1454,-4447,1641,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n996]] },
    { "F", "40-41 Stranglethorn Vale", 40, 41, "41-400_41-41 Swamp of Sorrows", "", [[
?MAGE;w1454,-4219,1474,;r8423;n793;x{40,0,1
?MAGE;#o;w1454,-4219,1474,;r10159;n793;x{42,0,1
?MAGE;w1454,-4223,1475,;r11417;n998;x{40,0,1
?SHAMAN;w1454,-4225,1933,;r8134;n796;x{40,0,1
?SHAMAN;#o;w1454,-4225,1933,;r11314;n796;x{42,0,1
?ROGUE;w1454,-4296,1763,;r8624;n725;x{40,0,1
?ROGUE;#o;w1454,-4296,1763,;r6774;n725;x{42,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
?WARLOCK;w1454,-4363,1835,;r11665;n387;x{40,0,1
?WARLOCK;#o;w1454,-4363,1835,;r6789;n387;x{42,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
?HUNTER;w1454,-4607,2101,;r14324;n383;x{40,0,1
?HUNTER;#o;w1454,-4607,2101,;r14289;n383;x{42,0,1
?HUNTER;#o;w1454,-4611,2135,;r14925;n799;x{40,0,1
?HUNTER;w1454,-4611,2135,;r24561;n799;x{42,0,1
?HUNTER;#o;w1454,-4776,1914,;V;n686;M{6.7952;e;e;i11307,{1;Z1454,1
?PRIEST;w1454,-4180,1453,;r8106;n378;x{40,0,1
?PRIEST;#o;w1454,-4180,1453,;r10898;n378;x{42,0,1
?WARRIOR;w1454,-4801,1981,;r11608;n798;x{40,0,1
?WARRIOR;#o;w1454,-4801,1981,;r11550;n798;x{42,0,1
w1454,-4735,1954,;a2981;n780
?Orc !WARLOCK;#o;w1454,-4654,2151,;r825;V;x{40,0,1;M{90;n1023;n1024
?Troll;#o;#W+;s367;x{40,0,1;M{90
?Troll;#o;w1411,-4885,-853,;r10861;V;x{40,0,1;M{90;n1025;n1026
#o;X782
#o;X709
#o;X2202
#o;X2418
?MAGE;#o;h;U6948;b117;S117,0;H}0
#WL1;z1411;Z1454,1
#LL1;w1411,-4649,1322,40;z1434;Z1434,
w1434,211,-12434,;B943;n944;b117;qa572
w1434,171,-12413,;a572;n945
w1434,166,-12351,;t1240;n947;qd1238
w1434,172,-12351,;a584;n948
w1434,166,-12347,;a598;n947
#W+;c628,1;m1099;qo628
#WL2;w1434,701,-11627,200;S102,0
w1434,720,-11574,;c584,2;m1100
#LL2;w1434,725,-11515,;c584,1;m1101
w1434,758,-11679,;c95748,1;qo95748
#W+;c628,1;m1099;qo628
#W+;s117
w1434,165,-12343,;t584;a585
w1434,162,-12347,;t95748;n947
w1434,82,-12553,;c628,1;m1099;qo628
#l;w1434,116,-12788,0;w1434,243,-12977,60;w1434,116,-12788,50;w1434,216,-12878,50;w1434,298,-13001,50;w1434,411,-13018,50;w1434,400,-13124,50;w1434,268,-13064,50;w1434,192,-13001,50;w1434,100,-12887,50;w1434,61,-12804,50;c196,1;c572,1;m1102
#l;w1434,-355,-12953,0;w1434,-355,-12953,50;w1434,-570,-12933,50;w1434,-634,-12958,50;w1434,-540,-12968,50;w1434,-494,-12936,50;w1434,-426,-12921,50;w1434,-423,-12886,50;c600,1;m1103;m1104;m1105;m1106;m989
#WL3;c209,1;c598,1;m1107;m1108;m1109
w1434,-472,-12704,;c585,2
w1434,-817,-12853,;c585,3
#LL3;w1434,-721,-12543,;c585,1
#l;#LL4;w1434,-468,-12713,0;w1434,-468,-12713,50;w1434,-452,-12697,50;w1434,-488,-12659,50;w1434,-489,-12588,50;w1434,-553,-12583,50;w1434,-655,-12547,50;w1434,-683,-12516,50;w1434,-741,-12529,50;w1434,-790,-12481,50;w1434,-785,-12553,50;w1434,-787,-12628,50;w1434,-665,-12635,50;w1434,-587,-12680,50;w1434,-551,-12782,50;c209,1;c598,1;m1107;m1108;m1109
#l;w1434,-791,-12360,0;w1434,-957,-12215,0;w1434,-868,-11986,0;w1434,-795,-12385,50;w1434,-945,-12189,50;w1434,-903,-12014,50;w1434,-795,-12189,50;c193,1;m983;m1110
h;U6948;b117;S117,0;H}0;qc572
s117;H{0;qc572,598
w1434,212,-12434,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n944;S117,1
?HUNTER;w1434,208,-12358,;o3030,2600,669;n949;S117,1
?HUNTER;w1434,208,-12358,;o11285,2600,669;n949;x{40,0,1;S117,1
w1434,172,-12411,;t572;n945
w1434,166,-12351,;t598;n947;qc598
t585;a1261
t196;a197;n951;w1434,-55,-11629,;t193;n953;w1434,-48,-11618,]] },
    { "F", "41-400_41-41 Swamp of Sorrows", 41, 41, "41-41 Desolace II", "", [[
#o;l43
#WL1;w1434,-287,-11445,60;w1434,-372,-11301,50;Z1431,
#W+;w1431,-1166,-10733,70;w1431,-1339,-10697,70;w1431,-1384,-10556,70
#LL1;a1372;w1431,-1538,-10358,;t1372;w1431,-1528,-10351,;n1111;n1112
#W+;w1431,-1555,-10455,50;Z1430,
w1430,-2034,-10443,60;w1430,-2294,-10558,50;w1430,-2331,-10554,;z1435;Z1435,
#W+;w1435,-2570,-10622,0;w1435,-2570,-10622,80;c1116,1;m1113;m1114
#W+;s75
w1435,-3248,-10494,;a698;n1115
w1435,-3264,-10490,;V;n1116;S75,1
w1435,-3248,-10496,;n1117;a93663
w1435,-3273,-10429,;V;n1118;S75,1
w1435,-3280,-10457,;p56;n1119;qa1392
t1420;n1120;w1435,-3319,-10465,;a1424;n414;w1435,-3319,-10465,;qo1420
w1435,-3319,-10465,;a1424;n414
?HUNTER;w1435,-3307,-10438,;r13553;n1121;x{42,0,1
?HUNTER;#o;w1435,-3307,-10438,;r14285;n1121;x{44,0,1
?HUNTER;w1435,-3309,-10430,;r24561;n1122;x{42,0,1
?WARLOCK;w1435,-3339,-10472,;r6789;n1123;x{42,0,1
?WARLOCK;#o;w1435,-3339,-10472,;r11671;n1123;x{44,0,1
?WARLOCK;w1435,-3337,-10466,;V;n1124;S75,1
?SHAMAN;w1435,-3328,-10507,;r11314;n1125;x{42,0,1
?SHAMAN;#o;w1435,-3328,-10507,;r16315;n1125;x{44,0,1
?WARRIOR;w1435,-3253,-10502,;r11550;n1126;x{42,0,1
?WARRIOR;#o;w1435,-3253,-10502,;r11584;n1126;x{44,0,1
#WL2;c698,1;m1127;m1128
w1435,-2911,-10451,;c93663,1
w1435,-2819,-10101,;t1392;t93663;a1389;n1129;qc1392
#o;w1435,-2819,-10101,;t93663;a1389;n1129
w1435,-2831,-10085,;n1130;a93430
#l;w1435,-3509,-10172,40;w1435,-3495,-10193,40;w1435,-3448,-10217,40;w1435,-3346,-10213,40;w1435,-3294,-10210,40;w1435,-3273,-10183,40;w1435,-3196,-10112,40;w1435,-3160,-10115,40;w1435,-3148,-10147,40;w1435,-3114,-10165,40;w1435,-3101,-10219,40;w1435,-3093,-10281,40;w1435,-3065,-10330,40;w1435,-3001,-10297,40;w1435,-2985,-10232,40;w1435,-2962,-10182,40;w1435,-2962,-10182,0;o6196,1,1392;a1392;m1131
#WL3;c1373,1;m1132;qo1373
#WL4;c93430,1;m1133
#WL3;c1389,1;n1134
#LL5;w1435,-3724,-9899,;a1393;n1134
#LL3;w1435,-3439,-10074,;c1393,1;n1134
#W+;c1389,1;n1134
w1435,-3659,-9970,-1;w1435,-3708,-9964,-1;c1373,1;m1132;qo1373
#l;#LL4;w1435,-3560,-10010,0;w1435,-3560,-10010,50;w1435,-3638,-9963,50;w1435,-3703,-9922,50;w1435,-3688,-9994,50;c1389,1
#l;w1435,-3703,-9922,0;w1435,-3560,-10010,50;w1435,-3638,-9963,50;w1435,-3703,-9922,50;w1435,-3688,-9994,50;c93430,1;m1133
#LL2;w1435,-3319,-10229,;t1393
#l;#LL6;w1435,-3426,-10189,0;w1435,-3426,-10189,60;w1435,-3524,-10165,60;w1435,-3610,-10104,60;w1435,-3690,-10114,60;c698,1;m1127;m1128
#WL7;c1424,1;l42;qo1424
w1435,-4090,-10859,;t698;a699;n1135
#o;#LL7
#l;w1435,-3953,-10545,0;w1435,-3953,-10545,50;w1435,-3855,-10560,50;w1435,-3722,-10495,50;w1435,-3737,-10341,50;w1415,-2962,-11133,50;w1435,-3842,-10325,50;w1435,-3944,-10398,50;c1424,1;l42;qo1424
w1435,-3324,-10460,;t1424;n414;qc1424
w1435,-2817,-10103,;t1389;t1392;n1129
w1435,-2831,-10085,;n1130;t93430;qc93430
#l;w1435,-2499,-10542,0;w1435,-2499,-10542,50;w1435,-2498,-10650,50;w1435,-2570,-10622,50;w1435,-2602,-10555,50;w1435,-2575,-10469,50;w1435,-2503,-10494,50;c1116,1;m1113;m1114
h;U6948;b117;S117,0
#o;#LL8
#LL9;#WL10;w1434,147,-12415,;f18;n977;S35,0
w1434,492,-14444,;a1183;n982
w1434,492,-14444,;t669;n1136
w1434,501,-14453,;t209;n789
w1434,499,-14453,;t1116;a1117;a2864;n788;qc1116
#o;w1434,499,-14453,;a1117;a2864;n788;qd1116
#o;w1434,499,-14453,;a2864;n788;qd1116
w1434,492,-14457,;t600;n787
?ROGUE;w1434,509,-14451,;r6774;n981;x{42,0,1
?ROGUE;#o;w1434,509,-14451,;r11341;n981;x{44,0,1
w1434,453,-14449,;a2872;n1137
#o;w1434,417,-14417,;U213127;a95384;t95384;n1138;i213127,1
w1434,416,-14470,;t628;n785;qc628
w1434,425,-14492,;V;n791;S35,1
?ROGUE;w1434,409,-14438,;V;n995;S35,1
w1434,527,-14426,;n1139
#W+;w1434,568,-14280,40
#LL10;w1434,577,-14276,;z1413
#LL11;w1413,-3700,-928,;t1270;n197;qc1270
#WL12;w1413,-3770,-898,;f77;n653;S378,0
#LL12;w1413,-1996,-2376,;B609;n610;b378;qa5581
?!MAGE;w1413,-1881,-2384,;f22;n644;Z1456,
?MAGE;Z1456,
?PRIEST;w1456,260,-1007,;r10892;n882;x{42,0,1
?PRIEST;#o;w1456,260,-1007,;r10927;n882;x{44,0,1
?PALADIN;w1456,254,-950,;r4987;n599;x{42,0,1
?PALADIN;#o;w1456,254,-950,;r5569;n599;x{44,0,1
?MAGE;w1456,254,-996,;r10159;n883;x{42,0,1
?MAGE;#o;w1456,254,-996,;r10185;n883;x{44,0,1
w1456,-47,-1413,;t1276;n1140;qo1276
?skip;w1456,-124,-1412,;t1136;a1205;n732;qc1136
w1456,-124,-1412,;a1205;n732
?!Scourge;w1456,157,-1176,;t1049;n294;DSM;qc1049
?!Scourge;#o;X1049;qo1049;DSM
?DRUID;w1456,-281,-1039,;r9750;n595;x{42,0,1
?DRUID;#o;w1456,-281,-1039,;r9752;n595;x{44,0,1
?HUNTER;w1456,-100,-1454,;r13553;n591;x{42,0,1
?HUNTER;#o;w1456,-100,-1454,;r14285;n591;x{44,0,1
?HUNTER;w1456,-48,-1434,;r24561;n592;x{42,0,1
?WARRIOR;w1456,-84,-1445,;r11550;n593;x{42,0,1
?WARRIOR;#o;w1456,-84,-1445,;r11584;n593;x{44,0,1
?SHAMAN;w1456,278,-997,;r11314;n600;x{42,0,1
?SHAMAN;#o;w1456,278,-997,;r16315;n600;x{44,0,1
?ROGUE;#o;w1456,104,-1308,;r6774;n589;x{42,0,1
?ROGUE;w1456,104,-1308,;r11273;n589;x{44,0,1
?HUNTER;#o;w1456,26,-1168,;V;n596;M{6.7952;e;e;i11307,{1;Z1456,1
?Tauren;#o;#W+;s222;x{40,0,1;M{90
?Tauren;#o;w1412,-400,-2276,;r132245;V;x{40,0,1;M{90;n1028;n1029
#o;X1424]] },
    { "F", "41-41 Desolace II", 41, 41, "41-43 Tanaris/Dustwallow", "", [[
#W+;w1456,26,-1197,;f38;n604;Z1443,
w1443,3073,-1592,;a5581;n922
w1443,2601,-1922,;t1373;a1374;n921;qc1373
#o;w1443,2601,-1922,;a1374;n921;qd1373
w1443,2084,-1401,;a6134;n1141
w1443,1887,-1152,;a1484;n900
w1443,1869,-1176,;t1484;a1488;n899
#WL1;w1443,1834,-1930,0;c5581,1;m1142
#W+;c1488,2;m1143
w1443,1720,-1880,;c1488,1;m1144
#LL2;w1443,1720,-1880,;c1488,2;m1143
#LL1;w1443,1253,-1949,;c1374,1;m1145;qd1373
#W+;s2657
w1443,1356,-2297,;U15848;c6134,1;m1146
w1443,1834,-1930,;c5581,1;m1142
w1443,1869,-1179,;t1488;n899
w1443,2084,-1401,;t6134;n1141
w1443,2601,-1925,;t1374;a1380;n921;qd1373;G
w1443,2601,-1925,;t1374;n921;qd1373
#l;w1443,2874,-1281,0;w1443,2886,-1613,30;w1443,2885,-1536,30;w1443,2814,-1499,30;w1443,2751,-1524,30;w1443,2754,-1431,30;w1443,2794,-1372,50;w1443,2906,-1366,50;w1443,2887,-1294,50;w1443,2852,-1215,50;w1443,2769,-1195,50;w1443,2676,-1251,50;w1443,2647,-1386,50;w1443,2581,-1365,50;w1443,2656,-1284,50;w1443,2859,-1109,50;w1443,2885,-1187,50;w1443,2874,-1281,50;o6074,1,1380;m1147;m1148;m1149;m1150;m1151;m1152;m1153;qo1380;G2
w1443,2871,-1064,25;w1443,2913,-1075,25;w1443,2896,-1152,;c1380,1;m1154;m1148;m1147;m1155;qo1380;G2
w1443,2709,-1155,;a6132;n1156;G2
c6132,1;qo6132;G2
w1443,2084,-1401,;t6132;n1141;qc6132
w1443,2601,-1925,;t1380;n921;qc1380;G
#W+;w1443,3016,-1819,100;w1443,3060,-1781,60;s2408
w1443,3073,-1593,;t5581;n922
h;w1413,-1996,-2376,30;U6948;b378;S378,0;H}0
w1413,-1996,-2376,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n610;Z1413,1
w1413,-1881,-2384,;F1157;n644;Z1413,1
#o;w1443,3262,-1771,;F1157;n925;Z1443,1
#o;X1380
#o;X6132]] },
    { "F", "41-43 Tanaris/Dustwallow", 41, 43, "43-44 Feralas", "", [[
?Tauren;#o;#LL1;z1456;Z1412,1
?Tauren;#o;#QL1;w1456,26,-1197,;F1157;n604;Z1456,1
?!Tauren;#o;w1456,26,-1197,;F1157;n604;Z1456,1
w1446,-3779,-7108,;t2864;n333
w1446,-3796,-7118,;a2781
#LL2;w1446,-3841,-7158,;B1158;n1159;b976;qa1690
t243;a379;a1690;n332;w1446,-3838,-7187,;a1707;n1160;w1446,-3841,-7183,;qd238
#o;a1690;n332;w1446,-3838,-7187,;a1707;n1160;w1446,-3841,-7183,
w1446,-3683,-7140,;a992;n1161
?HUNTER;#W+;w1446,-3824,-7163,;x{40,0,1;n1162
?HUNTER;w1446,-3950,-7357,;r2976;x{40,0,1;m1163;Z1446,1
?HUNTER;w1446,-3824,-7163,;n1162;r2976;Z1446,1
#WL3;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,10,;m1164;m1165;qo379
#WL3;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,5,;m1164;m1165;qn379
#LL3;w1446,-4842,-6905,;a3520;n326
?HUNTER;w1446,-4842,-6886,;o11285,2600,1690;n1166
w1446,-4849,-6979,;t2872;n1167
#l;w1446,-4650,-7216,0;w1446,-4650,-7216,60;w1446,-4609,-7316,60;w1446,-4582,-7386,60;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,10,;m1164;m1165;qo379
#l;#LL4;w1446,-4650,-7216,0;w1446,-4650,-7216,60;w1446,-4609,-7316,60;w1446,-4582,-7386,60;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,5,;m1164;m1165;qn379
?SHAMAN;h;U6948;b976;qc1690
?SHAMAN;w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;S976,1
w1446,-3838,-7187,;t379;t1690;a1691;n332;qd238
#o;w1446,-3838,-7187,;t1690;a1691;n332
w1446,-3841,-7183,;t1707;n1160;i8483,5
?!SHAMAN;w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;S976,1
#W+;w1446,-3729,-6937,30;w1441,-3755,-6829,30;z1441
w1441,-3856,-6233,;t1117;n775
w1441,-3868,-6229,;t1137;n776;qd1108
w1441,-3961,-6192,;t1183;a1186;a1190;n777;qd1108
w1441,-3961,-6192,;t1183;a1186;n777
w1441,-3967,-6199,;t1186;a1187;n1169;l45
#o;w1441,-3967,-6199,;t1186;n1169
#W+;w1441,-3945,-6226,;t1191;n1170
w1441,-3831,-6237,;t1190;a1194;qd1108
w1441,-3856,-6233,;a1118;n775
w1441,-3961,-6192,;t1194;n777;qd1108
#o;l45
#o;#WL5;i5866,1
#WL5;h;U6948;H}0;b976
#W+;w1441,-3753,-6823,40;w1446,-3779,-7045,100;H{0
#LL5;#WL6;w1446,-3779,-7043,;F641;n779;Z1445,
w1445,-2881,-3132,;a1166;n1171
w1445,-2923,-3188,;n1172;a1169
#LL6;w1445,-2933,-3132,;a1168;n1173
#WL7;c1205,1;m1174
w1445,-3815,-4011,;c1187,1;qo1187
#l;w1445,-3942,-4174,0;w1445,-3942,-4174,50;w1445,-3887,-4189,50;w1445,-3852,-4218,50;w1445,-3826,-4247,50;w1445,-3846,-4288,50;w1445,-3920,-4313,50;w1445,-3942,-4260,50;w1445,-3958,-4223,50;w1445,-3983,-4140,50;c1261,1;m1175;m1176;m1177;m1178;m1179;m1180;qo1261
#WL8;c1168,1;m1181;c1168,2;m1182
#WL8;c1169,1;c1169,2;m1183;m1184
#LL7;w1445,-3311,-4343,;c1166,1
w1445,-3007,-4329,;c1166,2
#LL8;#WL9;w1445,-2986,-4351,12
#W+;c1168,3;m1185
w1445,-2896,-4466,;c1166,3
#l;#LL9;w1445,-2941,-4430,0;w1445,-2941,-4430,15;w1445,-3001,-4417,15;w1445,-2986,-4378,15;w1445,-2932,-4392,15;c1168,3;m1185
#W+;c1169,1;c1169,2;m1183;m1184
#l;#LL10;w1445,-3027,-4341,0;w1445,-3027,-4341,80;w1445,-3223,-4356,80;w1445,-3318,-4349,80;c1168,1;m1181;c1168,2;m1182
#l;w1445,-3369,-4913,0;w1445,-3500,-4863,60;w1445,-3447,-4917,60;w1445,-3369,-4913,60;w1445,-3284,-4881,60;w1445,-3196,-4859,60;w1445,-3184,-4777,60;w1445,-3204,-4689,60;w1445,-3369,-4913,60;c1169,1;c1169,2;m1183;m1184
#W+;c1205,1;m1174;DZF
w1445,-3391,-4032,;a2846;n330;DZF
#l;w1445,-3630,-3882,50;w1445,-3627,-3965,50;w1445,-3555,-4033,50;w1445,-3496,-3980,50;w1445,-3455,-4053,50;w1445,-3387,-4176,50;w1445,-3321,-4213,50;w1445,-3387,-4176,50;w1445,-3455,-4053,50;w1445,-3455,-3942,50;w1445,-3394,-3937,50;w1445,-3375,-3890,50;w1445,-3394,-3937,50;w1445,-3481,-3895,50;w1445,-3450,-3834,50;w1445,-3630,-3882,0;c1205,1;m1174
#W+;w1445,-2899,-3144,120;s496
w1445,-2923,-3188,;t1169;n1172
w1445,-2881,-3136,;t1166;n1171
w1445,-2933,-3132,;t1168;n1173
w1445,-2828,-3104,;t1261;a1262;n1000;qc1261
w1445,-2828,-3104,;a1262;n1000;qd1261
#o;#LL11
#WL12;h;U6948;H}0;Z1446,;b976
#WL12;w1445,-2842,-3149,;f40;n642;Z1445,1;H{0
w1446,-3796,-7118,;a2781
U8524;a654;qd238;i8524,1
#W+;c654,1;m1186;m1187;c654,2;m1188;m1189;m1190;c654,3;m1191;m1163;U9437;U9439;U9442;qd238
w1446,-2917,-7223,;U8584;c992,1
#l;w1446,-3530,-7402,0;w1446,-4079,-7380,90;w1446,-3928,-7502,90;w1446,-3747,-7504,90;w1446,-3681,-7383,90;w1446,-3530,-7402,90;w1446,-3356,-7380,90;w1446,-3153,-7388,90;w1446,-3064,-7401,90;w1446,-2861,-7372,90;w1446,-3530,-7402,90;c654,1;m1186;m1187;c654,2;m1188;m1189;m1190;c654,3;m1191;m1163;U9437;U9439;U9442;qd238
w1446,-3683,-7140,;t992;n1161;qc992
w1446,-3834,-7186,;t654;n332;qd238
#W+;c2781,1;m1192
#l;w1446,-4431,-7382,0;w1446,-4272,-7550,80;w1446,-4366,-7580,80;w1446,-4417,-7665,80;w1446,-4431,-7382,80;w1446,-4486,-7483,80;w1446,-4599,-7618,80;w1446,-4621,-7712,80;w1446,-4711,-7692,80;w1446,-4729,-7562,80;w1446,-4431,-7382,80;c1691,1;m1193;c1691,2;m1194;c1691,3;m1195
#l;#LL12;w1446,-4434,-7531,60;w1446,-4491,-7476,60;w1446,-4561,-7406,60;w1446,-4629,-7335,60;w1446,-4630,-7410,60;w1446,-4595,-7454,60;w1446,-4529,-7494,60;w1446,-4491,-7511,60;w1446,-4424,-7563,60;w1446,-4382,-7589,60;w1446,-4328,-7642,60;w1446,-4280,-7688,60;w1446,-4328,-7642,60;w1446,-4382,-7589,60;w1446,-4424,-7563,60;w1446,-4491,-7511,60;w1446,-4529,-7494,60;w1446,-4590,-7596,60;w1446,-4511,-7623,60;w1446,-4417,-7650,60;w1446,-4511,-7623,60;w1446,-4590,-7596,60;w1446,-4649,-7551,60;w1446,-4679,-7498,60;w1446,-4655,-7423,60;w1446,-4647,-7366,60;w1446,-4631,-7335,60;w1446,-4631,-7335,0;c2781,1;m1192
?HUNTER;#o;w1446,-3855,-7987,;a3161;n398;x{43,0,1;e
?HUNTER;#o;w1446,-2969,-9244,0;w1446,-3322,-8811,80;w1446,-3507,-8889,80;w1446,-3115,-9152,80;w1446,-2969,-9244,80;U9978;c3161,1;U9978;qo3161
?HUNTER;#o;w1446,-3855,-7986,;t3161;n398;qo3161
w1446,-3834,-7186,;t1691;t2781;n332
#s;#WL13;s1337;DULDA
?!MAGE;w1446,-3779,-7043,;f23;n779;Z1454,;DULDA
?PRIEST;w1454,-4180,1453,;r10927;n378;x{44,0,1;DULDA
?PRIEST;#o;w1454,-4180,1453,;r10945;n378;x{46,0,1;DULDA
?SHAMAN;w1454,-4225,1933,;r16315;n796;x{44,0,1;DULDA
?SHAMAN;#o;w1454,-4225,1933,;r10472;n796;x{46,0,1;DULDA
?HUNTER;#o;w1454,-4776,1914,;V;n686;M{6.7952;e;e;i11307,{1;Z1454,1;DULDA
?HUNTER;w1454,-4607,2101,;r14285;n383;x{44,0,1;DULDA
?HUNTER;#o;w1454,-4607,2101,;r14304;n383;x{46,0,1;DULDA
?WARRIOR;w1454,-4801,1981,;r11584;n798;x{44,0,1;DULDA
?WARRIOR;#o;w1454,-4801,1981,;r11578;n798;x{46,0,1;DULDA
?ROGUE;w1454,-4296,1763,;r11341;n725;x{44,0,1;DULDA
?ROGUE;#o;w1454,-4296,1763,;r11293;n725;x{46,0,1;DULDA
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1;DULDA
?WARLOCK;w1454,-4363,1835,;r11671;n387;x{44,0,1;DULDA
?WARLOCK;#o;w1454,-4363,1835,;r11699;n387;x{46,0,1;DULDA
?!MAGE;#W+;z1411;Z1454,1;DULDA
?!MAGE;w1411,-4649,1322,40;z1420;Z1420,;DULDA
?MAGE;Z1458,;DULDA
?MAGE;w1458,56,1814,;r10185;n863;x{44,0,1;DULDA
?MAGE;#o;w1458,56,1814,;r10197;n863;x{46,0,1;DULDA
w1458,275,1567,;a2342;n1196;DULDA
w1458,266,1567,;F1197;n368;Z1418,;DULDA
w1418,-2139,-6653,;a2202;n301;qd2258;DULDA
w1418,-3357,-7165,;a709;n310;DULDA
w1415,-3180,-6090,;z1415;DULDA
#WL13;o7666,1,2283;DULDA
#WL14;c2202,1;qo2202;DULDA
w1415,-3004,-6121,25;w1415,-3057,-6200,;c709,1;qo709;DULDA
#LL14;w1415,-2941,-6130,20;w1415,-2899,-6130,12;w1415,-2931,-6198,;c2342,1;qo2342;DULDA
#W+;c2202,1;qo2202;DULDA
#LL13;w1415,-2955,-6069,;s1337;DULDA
#W+;c2202,1;qo2202;DULDA
a2278;m320;DULDA
c2278,1;n321;DULDA
t2278;a2280;DULDA
z1418;DULDA
w1418,-3357,-7165,;t709;a728;n310;qc709;DULDA
w1418,-2139,-6653,;t2202;n301;qc2202;DULDA
h;U6948;H}0;b976;DULDA;Z1446,
#o;X2202;DULDA
#o;X709;DULDA]] },
    { "F", "43-44 Feralas", 43, 44, "44-45 Southern Stranglethorn", "", [[
#WL1;w1446,-3779,-7043,;F1198;n779;Z1444,
#WL1;t2981;a2975;m1199
w1444,181,-4419,;a2987;n1200
w1444,156,-4372,;V;n772;S1099,1
w1444,160,-4345,;a2973;n1201
w1444,236,-4336,;a2862;n1202
w1444,264,-4354,;a2822;n1203
w1444,242,-4460,;B1204;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1205;b1099;qa2863,2973
#o;#LL1
#l;w1444,329,-4523,20;w1444,319,-4499,20;w1444,160,-4352,20;w1444,126,-4369,20;w1444,192,-4391,20;t2981;a2975;m1199
?HUNTER;#W+;w1444,265,-4372,;n1206
?HUNTER;#l;w1444,425,-4397,0;w1444,534,-4290,0;w1444,425,-4397,60;w1444,534,-4290,60;r17266;m1207
?HUNTER;w1444,265,-4372,;n1206;r17266;Z1444,1
#s;#WL2;o8705,1,2766;a2766
#l;w1444,383,-4188,0;w1444,383,-4188,60;w1444,430,-4091,60;w1444,356,-4048,60;c2862,1;m1208;m1209;m1210;m1211;m1212;m1213
#WL3;w1444,208,-3676,0;U9466;c2987,1
#WL4;w1444,153,-3905,0;c2975,1;m1214;c2975,2;m1215;c2975,3;m1216
#l;#LL5;w1444,212,-3962,0;w1444,-77,-3979,25;w1444,-153,-3956,25;w1444,-174,-3988,25;w1444,222,-3747,25;w1444,215,-3696,25;w1444,257,-3659,25;o9370,1,2978;a2978;U9370
#o;#LL3
#l;#LL4;w1444,279,-3709,0;w1444,279,-3709,30;w1444,205,-3675,30;w1444,159,-3710,30;w1444,98,-3738,30;w1444,127,-3898,30;w1444,111,-3936,30;U9466;c2987,1
#l;w1444,242,-3642,0;w1444,242,-3642,50;w1444,212,-3736,50;w1444,124,-3779,50;w1444,198,-3969,50;c2975,1;m1214;c2975,2;m1215;c2975,3;m1216
?SHAMAN;#WL6;h;U6948;b1099;S1099,0
?!SHAMAN;#W+;s1099
#LL6;w1444,236,-4334,;t2862;a2863;n1202
w1444,181,-4419,;t2987;n1200
#l;w1444,329,-4523,20;w1444,319,-4499,20;w1444,160,-4352,20;w1444,126,-4369,20;w1444,192,-4391,20;t2975;a2980;t2978;a2979;n1199
w1444,660,-4591,;c2973,1;m1217
#l;w1444,643,-4951,0;w1444,674,-4880,0;w1444,472,-4960,0;w1444,408,-4991,0;w1444,354,-4973,0;w1444,643,-4951,50;w1444,674,-4880,50;w1444,472,-4960,50;w1444,408,-4991,50;w1444,354,-4973,50;w1444,408,-4991,50;w1444,472,-4960,50;w1444,674,-4880,50;c2863,1;m1213
#WL7;h;U6948;H}0;b1099;S1099,0
#WL7;s1099;H{0
w1444,160,-4350,;t2973;a2974;n1201
#LL7;w1444,236,-4336,;t2863;a2902;n1202
w1444,156,-4372,;V;n772;S1099,1
#l;#LL8;w1444,811,-4527,0;w1444,582,-4172,60;w1444,666,-4215,60;w1444,710,-4504,60;w1444,811,-4527,60;w1444,582,-4172,60;c2974,1;m1218;m1219;m1220
w1444,465,-4957,;t2902;a2903
w1444,160,-4350,;t2974;a2976;n1201
w1444,236,-4331,;t2903;a7730;a7731;n1202
?HUNTER;w1444,233,-4484,;o11285,2600,7731;n1221
?!MAGE;w1444,242,-4460,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1205;qa7730,7731,2980,2979,2822
#WL9;w1444,342,-5283,0;c7730,1;m1222;m1223;m1224;m1225
#l;w1444,342,-5297,0;w1444,135,-5202,0;w1444,342,-5297,50;w1444,135,-5202,50;c7731,1;m1226
#o;#LL9
#l;w1444,215,-5231,0;w1444,215,-5231,60;w1444,292,-5259,60;w1444,378,-5275,60;c7730,1;m1222;m1223;m1224;m1225
#WL10;s2522
#WL11;w1444,1539,-4539,0;U10699;c3520,1;m327;m328;n329
#WL10;w1444,1370,-5603,0;c2979,1;m1227
#l;#LL10;w1444,1291,-5275,0;w1444,1142,-4890,60;w1444,1200,-4987,60;w1444,1224,-5078,60;w1444,1291,-5275,60;w1444,1346,-5338,60;w1444,1389,-5388,60;w1444,1393,-5451,60;w1444,1372,-5506,60;w1444,1304,-5534,60;w1444,1213,-5595,60;w1444,1206,-5501,60;w1444,1247,-5454,60;w1444,1264,-5375,60;w1444,1301,-5356,60;c2980,1;m1228;c2980,2;m1229;c2980,3;m1230
#l;w1444,1206,-5501,0;w1444,1291,-5275,60;w1444,1346,-5338,60;w1444,1389,-5388,60;w1444,1393,-5451,60;w1444,1372,-5506,60;w1444,1304,-5534,60;w1444,1213,-5595,60;w1444,1206,-5501,60;w1444,1247,-5454,60;w1444,1264,-5375,60;w1444,1301,-5356,60;c2979,1;m1227
#W+;o4589,10,7842;m1231
#LL11;w1444,1504,-5883,;o8564,1,
#W+;U10699;c3520,1;m327;m328;n329
#l;w1444,1500,-5336,0;w1444,1500,-5336,60;w1444,1507,-5240,60;w1444,1559,-5162,60;w1444,1634,-5167,60;w1444,1598,-5247,60;w1444,1655,-5347,60;w1444,1603,-5434,60;w1444,1558,-5420,60;o4589,10,7842;m1231
#l;w1444,1500,-5336,60;w1444,1507,-5240,60;w1444,1559,-5162,60;w1444,1634,-5167,60;w1444,1598,-5247,60;w1444,1655,-5347,60;w1444,1603,-5434,60;w1444,1558,-5420,60;x44,40000,;m1231;m1232;m1233;m1234;x{44,0,1
#l;w1444,1384,-4770,0;w1444,1443,-4623,0;w1444,1568,-4531,0;w1444,1379,-4953,0;w1444,1384,-4770,80;w1444,1443,-4623,80;w1444,1568,-4531,80;w1444,1379,-4953,80;w1444,1501,-4967,80;U10699;c3520,1;m327;m328;n329
#l;#LL2;w1444,1824,-5073,0;w1444,1609,-4978,70;w1444,1750,-4974,70;w1444,1824,-5073,70;c2822,1;m1235;m1236;m1237;m1238;m1239
a2766;i8705,1;U8705
w1444,1734,-4947,;t2766;n1240;qo2766
w1444,1734,-4947,;a2767;a1;n1240;qd2766
w1444,1586,-4978,30;w1444,1662,-4744,60;w1444,1945,-4679,40;w1444,2079,-4444,40;w1444,2311,-4372,;c2767,1;qo2767;n1240
#o;#W+;w1444,3626,-5490,40;S3117,0
w1444,3621,-5495,;x44,40000,
#LL12;h;U6948;H}0;b1099;S1099,0;qc2980
s1099;H{0;qc2980
w1444,242,-4460,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1205;S1099,1
?HUNTER;w1444,233,-4484,;o11285,2600,3002;n1221;S1099,1
#WL13;t2980;t2979;a3002;n1199
w1444,236,-4336,;t7730;t7731;a7732;n1202
w1444,271,-4378,;a3121;n397
w1444,271,-4354,;t2822;n1203
#LL13;w1444,156,-4372,;V;n772;S1099,1
#l;w1444,329,-4523,20;w1444,319,-4499,20;w1444,160,-4352,20;w1444,126,-4369,20;w1444,192,-4391,20;t2980;t2979;a3002;n1199
?DRUID;w1444,160,-4327,;r1824;n1241;x{44,0,1
?DRUID;#o;w1444,160,-4327,;r9821;n1241;x{46,0,1
?!MAGE;#WL14;w1444,198,-4422,;f22;n773;Z1456,
?MAGE;#WL14;Z1456,
w1456,157,-1176,;t2280;a2440;n294;qd2278;DULDA
w1456,30,-1081,;t2440;n322;qd2278;DULDA
w1456,157,-1176,;a2965;n294;qd2440;DULDA;x{45,0,1
w1456,-273,-1070,;t2965;a2966;n203;qo2965;DULDA
#o;w1456,-273,-1070,;a2966;n203;qd2965;DULDA
w1456,-125,-1413,;t1205;n732;qc1205
?!MAGE;#WL15;w1456,26,-1197,;f23;n604;Z1456,1
#o;#LL14
?!MAGE;#o;#WL15;w1444,198,-4422,;f23;n773;Z1444,1
?MAGE;#WL15;Z1454,
w1454,-4230,1467,;t3002;n339
?MAGE;w1454,-4219,1474,;r10185;n793;x{44,0,1
?MAGE;#o;w1454,-4219,1474,;r10197;n793;x{46,0,1
?PRIEST;w1454,-4180,1453,;r10927;n378;x{44,0,1
?PRIEST;#o;w1454,-4180,1453,;r10945;n378;x{46,0,1
w1454,-4228,1917,;t1262;n1242;qo1262
w1454,-4228,1917,;a7541;t7541;n1242;qd1262
?SHAMAN;w1454,-4225,1933,;r16315;n796;x{44,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10472;n796;x{46,0,1
w1454,-4473,1838,;t7732;n1243
w1454,-4735,1954,;t2976;n780
?WARRIOR;w1454,-4801,1981,;r11584;n798;x{44,0,1
?WARRIOR;#o;w1454,-4801,1981,;r11578;n798;x{46,0,1
?HUNTER;w1454,-4607,2101,;r14285;n383;x{44,0,1
?HUNTER;#o;w1454,-4607,2101,;r14304;n383;x{46,0,1
?Orc !WARLOCK;#o;w1454,-4654,2151,;r825;V;x{40,0,1;M{90;n1023;n1024
?HUNTER;#o;w1454,-4776,1914,;V;n686;M{6.7952;e;e;i11307,{1
w1454,-4376,1802,;t3121;a3122;n166
?ROGUE;w1454,-4296,1763,;r11341;n725;x{44,0,1
?ROGUE;#o;w1454,-4296,1763,;r11293;n725;x{46,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
?WARLOCK;w1454,-4363,1835,;r11671;n387;x{44,0,1
?WARLOCK;#o;w1454,-4363,1835,;r11699;n387;x{46,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
w1454,-4376,1627,
w1454,-4460,1685,;o2799,10,349;n251;Z1454,1
?Troll;#o;#W+;s367;x{40,0,1;M{90
?Troll;#o;w1411,-4885,-853,;r10861;V;x{40,0,1;M{90;n1025;n1026
#W+;z1411;Z1454,1
#LL15;w1411,-4649,1322,40;z1434;Z1434,]] },
    { "F", "44-45 Southern Stranglethorn", 44, 45, "45-46 Swamp of Sorrows", "", [[
w1434,166,-12343,;a586
w1434,172,-12411,;a571;n945
w1434,383,-13075,;c197,1;m1244
#WL1;c586,1;m1245;c586,3;m1246;c586,2;m1247;c598,1;qo598
#WL1;c586,1;m1245;c586,3;m1246;c586,2;m1247;qd598
#WL1;w1434,-537,-12821,60;s103
#l;#LL1;w1434,-606,-13079,30;w1434,-785,-12900,50;w1434,-606,-13079,50;w1434,-702,-12921,50;w1434,-785,-12900,50;c586,4;m1248
#l;w1434,-836,-12994,0;w1434,-836,-12994,50;w1434,-817,-13045,50;w1434,-715,-12990,50;w1434,-612,-12951,50;w1434,-804,-12862,50;c586,1;m1245;c586,3;m1246;c586,2;m1247;c598,1;qo598
#l;w1434,-836,-12994,0;w1434,-836,-12994,50;w1434,-817,-13045,50;w1434,-715,-12990,50;w1434,-612,-12951,50;w1434,-804,-12862,50;c586,1;m1245;c586,3;m1246;c586,2;m1247;qd598
#W+;s100
w1434,-55,-11629,;t197;a208;n951
#W+;s117
w1434,166,-12347,;t586;a588
w1434,166,-12347,;t588;t598;a589;n947;qc598
w1434,166,-12347,;t588;a589;n947
#WL2;w1434,147,-12415,;f18;n977;S35,0
w1434,517,-14419,;a617;n1249
#o;w1434,417,-14417,;U213127;a95384;t95384;n1138;i213127,1
w1434,412,-14417,;t2767;n1250;qc2767
w1434,492,-14457,;t1118;a621;n787
w1434,453,-14449,;a606;n1137
w1434,453,-14436,;a348;n1251
w1434,428,-14410,;a595;n1252
w1434,517,-14300,;a8551;n1253
w1434,481,-14126,;t595;a597
#WL2;s35
w1434,428,-14411,;t597;a599;n1252
w1434,503,-14459,;a587;n1254
w1434,487,-14444,;t599;a604;n1136
#LL2;w1434,396,-14397,;a576;n1255
#WL3;c576,1
#W+;c604,1;m1256
#l;w1434,502,-14678,0;w1434,331,-14610,0;w1434,450,-14705,0;w1434,331,-14610,20;w1434,450,-14705,20;w1434,486,-14685,20;w1434,502,-14678,20;c604,2;c604,3
#l;#LL3;w1434,486,-14691,0;w1434,178,-14550,60;w1434,317,-14619,60;w1434,486,-14691,60;c604,1;m1256
#l;w1434,225,-13956,0;w1434,231,-14074,60;w1434,120,-13976,60;w1434,68,-13866,60;w1434,132,-13783,60;w1434,235,-13713,60;w1434,225,-13956,60;c606,1;c571,1;o2799,10,;m1257
w1434,-30,-13738,;t349;n1258;qo348;m1259
w1434,-30,-13738,;c348,1;m1259;qo348
#WL4;w1434,517,-14300,150;s35
w1434,504,-14304,;t606;a607;n1260
#o;w1434,396,-14393,;t576;n1255;qc576
w1434,460,-14432,;t348;n1251
w1434,453,-14449,;t607;a609;n1137
w1434,485,-14444,;t604;a608;n1136
#o;#LL5
w1434,506,-14449,;f20;n790;S35,1
w1434,172,-12411,;t571;a573;n945
w1434,-216,-12683,;c208,1;m1261
#W+;w1434,-298,-13186,60;w1434,-448,-13301,20;s310
#l;w1434,-577,-13201,0;w1434,-503,-13255,20;w1434,-577,-13201,20;c589,1;m1262
#WL6;c621,1
w1434,-29,-13349,;c609,1;m1263
w1434,-8,-13374,;c609,2;m1264
#LL6;w1434,-332,-13646,;c609,3;m1265
#l;w1434,-372,-13723,0;w1434,-372,-13723,50;w1434,-310,-13691,50;w1434,-249,-13709,50;w1434,-241,-13659,50;w1434,-261,-13619,50;w1434,-328,-13604,50;w1434,-413,-13600,50;w1434,-381,-13679,50;c621,1;m1266;m1267;m1268;m1269
w1434,-131,-14126,;c8551,1;qo8551;m1270
#WL7;a624;o4056,1,624;U4056
#WL7;c587,1;c576,1
w1434,121,-14921,;c608,1;m1271
w1434,268,-15023,;c608,3;m1272
w1434,351,-14925,;c608,2;m1273;m1274
#LL7;w1434,121,-14912,;w1434,268,-14998,;w1434,351,-14912,;w1434,121,-14921,0;w1434,268,-15023,0;w1434,351,-14925,0;a624;o4056,1,624;U4056
#W+;c587,1;qo587
#l;w1434,178,-14550,0;w1434,178,-14550,60;w1434,317,-14619,60;w1434,486,-14691,60;c576,1;qo576
w1434,178,-14550,0;w1434,178,-14550,60;w1434,317,-14619,60;w1434,486,-14691,60;c587,1;qo587
#W+;c573,1;c617,1;m1275
w1434,373,-13804,;o737,1,573
#l;w1434,434,-13854,0;w1434,434,-13854,50;w1434,425,-13909,50;w1434,590,-13854,50;w1434,621,-13880,50;w1434,650,-13917,50;w1434,688,-13880,50;w1434,680,-13812,50;w1434,658,-13778,50;w1434,643,-13716,50;w1434,612,-13680,50;w1434,567,-13701,50;w1434,501,-13685,50;w1434,498,-13780,50;c573,1;c617,1;m1275
#WL4;w1434,517,-14300,150;s35
w1434,517,-14300,;t8551;n1253;qc8551
#o;X8551
w1434,396,-14398,;t576;n1255;qc576
w1434,447,-14449,;t609;n1137
w1434,517,-14419,;t617;n1249
w1434,527,-14426,;n1139
#LL4;w1434,491,-14453,;t621;n787
w1434,490,-14463,;a580;n1276
w1434,491,-14453,;a1119;n787
w1434,498,-14457,;t587;n1254;qc587
w1434,492,-14444,;t608;n1136
#WL8;qo1119
w1434,425,-14492,;V;n791;S35,1
w1434,506,-14449,;f20;n790;S35,1
w1434,172,-12411,;t573;n945
#LL8;w1434,166,-12351,;t589;n947
#W+;w1434,-57,-11628,0;n950
w1434,-57,-11628,;t208;n951
w1434,147,-12415,;f56;n977;Z1435,]] },
    { "F", "45-46 Swamp of Sorrows", 45, 46, "46-48 Tanaris", "", [[
w1435,-3010,-10630,;a2784;n420
w1435,-3010,-10630,;c2784,1;n420
w1419,-3009,-10632,;t2784;a2621;n420
#W+;w1435,-3278,-10450,50;s75
a1429;n414;w1435,-3322,-10459,;t2621;a2622;n1277;w1435,-3319,-10461,;qd1424
#o;w1435,-3319,-10461,;t2621;a2622;n1277
w1435,-3254,-10499,;t2622;a2623;n1278
w1435,-4088,-10859,;a699;n1135
w1435,-3273,-10429,;V;n1118;S75,1
w1435,-3264,-10490,;V;n1116;S75,1
#l;w1435,-4104,-10670,40;w1435,-4209,-10517,40;w1435,-4232,-10226,60;w1435,-4214,-10168,60;w1435,-4131,-10104,60;w1435,-4122,-10021,60;w1435,-4072,-9939,60;w1435,-4026,-9829,60;w1435,-3920,-9859,60;w1435,-3962,-9936,60;w1435,-4026,-9973,60;w1435,-4049,-10067,60;w1435,-4095,-10125,60;w1435,-4168,-10174,60;w1435,-4232,-10226,60;c699,1;m1128
w1435,-4090,-10856,;t699;a1422;n1135
w1435,-4143,-10852,;t1422;a1426;n1279
#l;w1435,-4182,-10887,0;w1435,-4182,-10887,60;w1435,-4209,-10835,60;w1435,-4255,-10792,60;w1435,-4324,-10685,60;w1435,-4365,-10600,60;w1435,-4393,-10511,60;w1435,-4407,-10401,60;w1435,-4393,-10511,60;w1435,-4365,-10600,60;w1435,-4324,-10685,60;w1435,-4255,-10792,60;w1435,-4223,-10850,60;w1435,-4205,-10915,60;w1435,-4186,-10979,60;w1435,-4140,-11055,60;w1435,-4085,-11043,60;w1435,-4131,-10973,60;c1426,1;m1280;c1426,2;m1281;c1426,3;m1282
w1435,-4143,-10852,;t1426;a1427;n1279
w1435,-4090,-10856,;t1427;n1135
w1435,-4144,-10850,;a1428;n1279
#WL1;w1435,-3737,-10838,40;s1817
#W+;c1428,1;m1280;c1428,2;m1281;c1428,3;m1282
#LL1;w1435,-3739,-10809,60;w1435,-3666,-10957,;c2623,1;m1283
#l;w1435,-3656,-10963,0;w1435,-3656,-10963,25;w1435,-3621,-10908,25;w1435,-3650,-10892,25;w1435,-3705,-10863,25;w1435,-3746,-10914,25;w1435,-3676,-10943,25;w1435,-3687,-11022,25;c1428,1;m1280;c1428,2;m1281;c1428,3;m1282
w1435,-4143,-10850,;t1428;n1279
#W+;k
?HUNTER;w1435,-3307,-10438,;r14304;n1121;x{46,0,1
?HUNTER;#o;w1435,-3307,-10438,;r14321;n1121;x{48,0,1
?HUNTER;w1435,-3309,-10430,;r24562;n1122;x{48,0,1
?WARLOCK;w1435,-3339,-10472,;r11699;n1123;x{46,0,1
?WARLOCK;#o;w1435,-3339,-10472,;r11712;n1123;x{48,0,1
?WARLOCK;w1435,-3337,-10466,;V;n1124;S75,1
?SHAMAN;w1435,-3328,-10507,;r10586;n1125;x{46,0,1
?SHAMAN;#o;w1435,-3328,-10507,;r10431;n1125;x{48,0,1
?WARRIOR;w1435,-3253,-10502,;r11578;n1126;x{46,0,1
?WARRIOR;#o;w1435,-3253,-10502,;r20661;n1126;x{48,0,1
w1435,-3010,-10630,;t2623;a2801;n420
w1435,-3010,-10630,;c2801,1
w1419,-3009,-10632,;t2801;n420
w1435,-2748,-10359,;t624;a625;qo624
#LL2;#W+;h;U6948;b1099;Z1444,
w1444,242,-4460,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1205
?DRUID;w1444,160,-4327,;r9823;n1241;x{46,0,1
?DRUID;#o;w1444,160,-4327,;r22828;n1241;x{48,0,1
w1444,264,-4378,;t3122;a3123;a3380;n397;x{46,0,1
w1444,264,-4378,;t3122;a3123;n397
w1444,198,-4422,;F1157;n773;Z1446,]] },
    { "F", "46-48 Tanaris", 46, 48, "48-49 The Hinterlands", "", [[
#o;#WL1;X197
#o;#WL1;X598
#W+;w1441,-3539,-5806,200
w1441,-3856,-6233,;t1119;n775;qo1119
w1441,-3968,-6199,;t1187;n1169;qc1187
w1441,-3968,-6199,;a1188;n1169;qd1187
w1441,-3856,-6233,;a1120;n775;qd1119
w1441,-3846,-6224,;t1120;n1284;qd1119
w1441,-3856,-6233,;a1122;n775;qd1119
#o;#WL2;X1187
#o;#WL2;X1119
#W+;w1441,-3753,-6823,40;s976
w1446,-3776,-7106,;a3362;n333
w1446,-3738,-7131,;t1188;n1285;qo1188
w1446,-3683,-7140,;a992;n1161
w1446,-2917,-7223,;U8584;c992,1
w1446,-3683,-7140,;t992;n1161
w1446,-3683,-7140,;a82;n1161
w1446,-3800,-7117,;a2875
w1446,-3793,-7191,;a2605;n1286
w1446,-3841,-7158,;B1158;n1159;b976;qa3161,5863,3362,2606,82,2605
w1446,-3834,-7116,;a2741;t2741
#LL2;w1446,-3862,-7135,;a5863;n1287
#o;i8647,1;U8647
#o;w1446,-3831,-7113,;a2750;t2750;n1288;i8646,1
#o;w1446,-3831,-7113,;a2749;t2749;n1288;i8645,1
#o;w1446,-3831,-7113,;a2748;t2748;n1288;i8644,1
#o;w1446,-3831,-7113,;a2747;t2747;n1288;i8643,1
#o;i9539,1;U9539
#o;i9540,1;U9540
#o;i9541,1;U9541
#W+;s977
w1446,-4814,-6901,;a8365;n1289
w1446,-4842,-6905,;t3520;n326
a8366;n1290;w1446,-4846,-6974,;a2873;n1167;w1446,-4849,-6978,
#WL3;w1446,-4963,-7784,30;s1336
#WL4;c8366,1;m1291;c8366,2;m1292;c8366,3;m1293;c8366,4;m1294;c8365,1;m1291;m1292;m1293;m1294;o9250,1,2876;m1291;m1292;m1293;m1294;U9276
#W+;c2873,1
#LL3;w1446,-5281,-8043,;c2875,1;m1295
#LL4;w1446,-5203,-8028,;c2873,1
c8366,1;m1291;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,;c8366,2;m1292;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,;c8366,3;m1293;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,;c8366,4;m1294;w1446,-5405,-7984,;c8365,1;m1291;m1292;m1293;m1294;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,70;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,50;w1446,-5405,-7984,60;w1446,-5197,-8026,;o9250,1,2876;m1291;m1292;m1293;m1294;w1446,-5125,-7847,70;w1446,-5141,-7993,70;w1446,-5262,-7959,70;w1446,-5336,-8004,70;w1446,-5180,-7941,70;w1446,-5308,-8073,65;w1446,-5356,-8030,50;w1446,-5368,-8071,50;w1446,-5405,-7984,60;w1446,-5197,-8026,;U9276;m1291;m1292;m1293;m1294
#l;w1446,-5114,-7846,50;w1446,-5202,-7915,50;w1446,-5227,-7959,50;w1446,-5123,-7992,50;w1446,-5135,-8082,50;w1446,-5214,-8094,50;w1446,-5227,-8042,50;w1446,-5274,-8083,50;w1446,-5342,-8049,50;w1446,-5303,-7986,50;w1446,-5227,-7959,50;w1446,-5202,-7915,50;x47,0,;m1291;m1292;m1293;m1294
#o;#LL5
#o;w1446,-3855,-7987,;t3380;n398;qo3380
#WL6;w1446,-4929,-7771,30;w1446,-4753,-7785,30;w1446,-3856,-7987,50;s1938
#o;w1446,-3855,-7987,;t3380;a3161;n398;qo3380
#LL6;w1446,-3855,-7987,;a3161;n398
#W+;s982
#l;w1446,-2681,-7705,0;w1446,-2681,-7705,70;w1446,-2741,-7806,70;w1446,-2674,-7903,70;w1446,-2675,-8119,70;w1446,-2406,-8135,70;w1446,-2346,-7996,70;c82,1;m1296;m1297;m1298;m1299;m1300;m1301
#WL7;w1446,-3046,-8504,50;s983
#W+;c5863,1;m1302;c5863,2;m1303
#LL7;w1446,-3082,-8534,;c5863,3;m1304
#W+;U9978;c3161,1;U9978
#l;w1446,-2969,-9244,0;w1446,-3322,-8811,80;w1446,-3507,-8889,80;w1446,-3115,-9152,80;w1446,-2969,-9244,60;c5863,1;m1302;c5863,2;m1303
w1446,-2957,-9477,60;w1446,-2924,-9566,25;w1446,-2887,-9576,25;w1446,-2873,-9601,30;w1446,-2815,-9619,;t2966;a2954;m323;m324;qd2965;DULDA
w1446,-2815,-9619,;c2954,1;n325;qd2965;DULDA
w1446,-2815,-9619,;t2954;a2967;qd2965;DULDA
#WL8;w1446,-2362,-8861,20;s980
#W+;c2605,1;m1305
#l;#LL8;w1446,-2254,-8772,0;w1446,-2254,-8772,50;w1446,-2134,-8902,50;w1446,-2171,-9021,50;w1446,-2332,-8937,50;w1446,-2332,-8808,50;c3362,1;m1306;c3362,2;m1307
#l;#LL9;w1446,-2254,-8772,0;w1446,-2254,-8772,50;w1446,-2134,-8902,50;w1446,-2171,-9021,50;w1446,-2332,-8937,50;w1446,-2332,-8808,50;c2605,1;m1305
#l;w1446,-2245,-8634,0;w1446,-2199,-8972,0;w1446,-2403,-9311,0;w1446,-2245,-8634,25;w1446,-2199,-8972,25;w1446,-2403,-9311,25;a1560;a1;n1308
#W+;c1560,1;n1308;qo1560
#l;w1446,-2969,-9244,0;w1446,-3322,-8811,80;w1446,-3507,-8889,80;w1446,-3115,-9152,80;w1446,-2969,-9244,60;U9978;c3161,1;U9978
w1446,-4813,-7054,;c1560,1;n1308;qo1560
w1446,-4813,-7054,;t1560;n1309;qc1560
#WL10;w1446,-4849,-6905,50;s977
#s;#LL11;a2876;i9250,1;U9250
t2875;t8366;t2876;n1290;w1446,-4846,-6974,;t2873;a2874;n1167;w1446,-4849,-6978,;i9250,1;U9250
#o;#LL10;#QL11;t2875;t8366;n1290;w1446,-4846,-6974,;t2873;a2874;n1167;w1446,-4849,-6978,
w1446,-4814,-6901,;t8365;n1289
w1446,-4841,-6903,;a3527;n326;qd3520;DZF
?HUNTER;w1446,-4842,-6886,;o11285,2600,10;n1166
?skip;#WL12;h;U6948;H}0
?SHAMAN;h;b976;S976,0;qc2605
w1446,-3850,-7168,;s976;qc2605
#LL12;w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;S976,1
?skip;w1446,-3827,-7205,;n1310
w1446,-3793,-7191,;t2605;a2606;n1286
w1446,-3731,-7117,;t82;n1311
w1446,-3745,-7112,;t2606;a2641;n1312
w1446,-3683,-7140,;a10;n1161
w1446,-3772,-7108,;t3362;n333
w1446,-3862,-7135,;t5863;n1287
w1446,-3855,-7986,;t3161;n398;qc3161
#W+;w1446,-4096,-8940,30;s981
#LL13;w1446,-4061,-9069,50;w1446,-4108,-9023,30;w1446,-4183,-9116,30;w1446,-4080,-9148,;c10,1;m1313
U8623;a351;i8623,1;U8623
#o;w1446,-4373,-8851,;t351;n1314;qo351
#o;w1446,-4375,-8852,;a648;a1;n1314;qd351
#o;w1446,-4848,-6941,;c648,1;n1314;m1315;qd351
#s;#WL14;s978;DZF
#WL15;h;U6948;b976;S976,0;H}0
#WL15;s976;H{0
w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;qc10
w1446,-3683,-7139,;t10;a110;n1161
w1446,-3731,-7117,;t110;a113;n1311
w1446,-3683,-7140,;t113;a32;n1161
#o;#LL15
w1446,-3766,-7198,;a3042;n331;DZF
w1446,-3839,-7187,;a2768;n332;DZF
w1446,-3777,-7106,;a2865;n333;DZF
#WL14;a2770;DZF
#LL14;w1446,-2904,-6831,40;w1446,-2891,-6788,;s978;DZF
#WL16;c3042,1;qo3042;DZF
#W+;c2865,1;qo2865;DZF
c3527,1;m335;qo3527;DZF
c2865,1;qo2865;DZF
#W+;o8444,1,;qo2768;m336;DZF
c2768,1;qo2768;DZF
c2846,1;c3527,2;m337;qo2846;qo3527;DZF
#o;c2846,1;m337;qo2846;DZF
#o;c3527,2;m337;qo3527;DZF
#LL16;c2770,1;m338;qo2770;DZF
c3042,1;qo3042;DZF
#WL17;h;U6948;H}0;b976;S976,0;DZF
#o;#WL17;s976;H{0;b976;DZF
w1446,-3766,-7198,;t3042;n331;qc3042;DZF
w1446,-3839,-7187,;t2768;n332;qc2768;DZF
w1446,-3777,-7106,;t2865;n333;qc2865;DZF
w1446,-3834,-7186,;a864;n332;qd654
#W+;w1446,-4841,-6903,100;DZF
w1446,-4841,-6903,;t3527;n326;qc3527;DZF
w1446,-4841,-6903,;a4787;n326;qd3527;DZF
#W+;z1441;DZF
w1441,-3872,-6229,;t2770;n334;qc2770;DZF
#o;X2770;DZF
#o;#LL17
#WL18;w1446,-3779,-7043,;F641;n779;Z1445,;D!ZF
#WL18;w1446,-3779,-7043,;F641;n779;Z1445,;DZF
w1445,-2923,-3188,;a1170;n1172;qd1169
w1445,-2881,-3132,;t1170;a1171;n1171;qd1169
#LL18;w1445,-2923,-3188,;t1171;a1172;n1172;qd1169
#W+;w1445,-2670,-4327,30;s498
w1445,-2608,-4347,;t625;a626;qo625
#l;w1445,-3789,-4571,0;w1445,-3521,-4669,25;w1445,-3910,-4900,25;w1445,-3789,-4571,25;c1172,1;qd1169
w1445,-3391,-4032,;t2846;n330;qc2846;DZF
w1445,-3521,-4669,;x47,118800,
#WL19;k;O
#WL19;w1445,-2870,-3108,30;s496;G
#LL19;w1445,-2925,-3191,;t1172;n1172;qd1169
w1445,-2881,-3136,;a1173;a1;m1171;G3;qd1172
w1445,-2881,-3136,;c1173,1;m1171;G3;qo1173
w1445,-2923,-3188,;t1173;n1172;qc1173;G
?MAGE;#WL20;Z1456,;qo2967;DULDA
?!MAGE;#WL20;w1445,-2842,-3149,;f22;n642;Z1445,1;qo2967;DULDA
?!MAGE;#o;#WL20;w1446,-3779,-7043,;f22;n779;Z1446,1;qo2967;DULDA
?!MAGE;#o;#WL20;w1446,-3779,-7043,;f22;n779;Z1441,1;qo2967;DULDA
w1456,-273,-1070,;t2967;a2968;n203;qd2954;DULDA
w1456,157,-1176,;t2968;n294;qd2954;DULDA
?HUNTER;w1456,-100,-1454,;r14304;n591;x{46,0,1;Z1456,1;DULDA
?HUNTER;#o;w1456,-100,-1454,;r14321;n591;x{48,0,1;Z1456,1;DULDA
?HUNTER;#o;w1456,-100,-1454,;r13554;n591;x{50,0,1;Z1456,1;DULDA
?HUNTER;w1456,-48,-1434,;r24562;n592;x{48,0,1;Z1456,1;DULDA
?WARRIOR;w1456,-84,-1445,;r11578;n593;x{46,0,1;Z1456,1;DULDA
?WARRIOR;#o;w1456,-84,-1445,;r20661;n593;x{48,0,1;Z1456,1;DULDA
?WARRIOR;#o;w1456,-84,-1445,;r1719;n593;x{50,0,1;Z1456,1;DULDA
?DRUID;w1456,-281,-1039,;r9823;n595;x{46,0,1;Z1456,1;DULDA
?DRUID;#o;w1456,-281,-1039,;r22828;n595;x{48,0,1;Z1456,1;DULDA
?DRUID;#o;w1456,-281,-1039,;r9884;n595;x{50,0,1;Z1456,1;DULDA
?PALADIN;w1456,254,-950,;r20356;n599;x{48,0,1;Z1456,1;DULDA
?PALADIN;#o;w1456,254,-950,;r19942;n599;x{50,0,1;Z1456,1;DULDA
#o;#LL20
?!MAGE;w1456,26,-1197,;f23;n604;Z1456,1;DULDA
?!MAGE;w1445,-2842,-3149,;f23;n642;Z1445,1
?!MAGE;#o;#WL21;w1446,-3779,-7043,;f23;n779;Z1441,1
?!MAGE;#o;#WL21;w1446,-3779,-7043,;f23;n779;Z1446,1
?MAGE;Z1454,
?MAGE;w1454,-4219,1474,;r10197;n793;x{46,0,1
?MAGE;#o;w1454,-4219,1474,;r10215;n793;x{48,0,1
?MAGE;#o;w1454,-4219,1474,;r10160;n793;x{50,0,1
?PRIEST;w1454,-4180,1453,;r10945;n378;x{46,0,1
?PRIEST;#o;w1454,-4180,1453,;r10899;n378;x{48,0,1
?PRIEST;#o;w1454,-4180,1453,;r10951;n378;x{50,0,1
?SHAMAN;w1454,-4225,1933,;r10586;n796;x{46,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10431;n796;x{48,0,1
?SHAMAN;#o;w1454,-4225,1933,;r15207;n796;x{50,0,1
?ROGUE;w1454,-4296,1763,;r11293;n725;x{46,0,1
?ROGUE;#o;w1454,-4296,1763,;r11299;n725;x{48,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
?WARLOCK;w1454,-4363,1835,;r11699;n387;x{46,0,1
?WARLOCK;#o;w1454,-4363,1835,;r11712;n387;x{48,0,1
?WARLOCK;w1454,-4347,1837,;V;n726;Z1454,1
w1454,-4472,1839,;t32;n1243
w1454,-4514,1931,;a649;n315
w1454,-4515,1930,;t649;a650;n1316
w1454,-4459,1955,;a4300;n1317
?HUNTER;w1454,-4607,2101,;r14304;n383;x{46,0,1
?HUNTER;#o;w1454,-4607,2101,;r14321;n383;x{48,0,1
?HUNTER;#o;w1454,-4607,2101,;r13554;n383;x{50,0,1
?HUNTER;#o;w1454,-4611,2135,;r24562;n799;x{48,0,1
?WARRIOR;w1454,-4801,1981,;r11578;n798;x{46,0,1
?WARRIOR;#o;w1454,-4801,1981,;r20661;n798;x{48,0,1
?WARRIOR;#o;w1454,-4801,1981,;r1719;n798;x{50,0,1
?Orc !WARLOCK;#o;w1454,-4654,2151,;r825;V;x{40,0,1;M{90;n1023;n1318
?Troll;#o;#W+;s367;x{40,0,1;M{90
?Troll;#o;w1411,-4885,-853,;r10861;V;x{40,0,1;M{90;n1025;n1026
#o;X2846;qo2846;DZF
#o;X3527;qo3527;DZF
#o;X2768;qo2768;DZF
#o;X3042;qo3042;DZF
#o;#LL21]] },
    { "F", "48-49 The Hinterlands", 48, 49, "49-50 Feralas", "", [[
#W+;z1411;Z1411,;r3563<MAGE
w1411,-4649,1322,40;z1420;Z1420,;r3563<MAGE
?MAGE;Z1458,;r3563
?MAGE;w1458,66,1778,;r3563;n533
?MAGE;w1458,79,1777,;V;o17031,4,7840;n534
w1458,171,1668,;a2995;n1319
?PALADIN;w1458,418,1783,;r19942;n807;x{50,0,1
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12;qo864
w1458,394,1441,;t864;n1032;qo864
w1458,357,1529,;t728;n222;qo728;DULDA
w1458,275,1567,;t2342;n1196;DULDA;qc2342
w1458,240,1590,;n811;qa7842
w1458,257,1560,;o4589,10,7842;n806;Z1458,1
?Scourge !WARLOCK;#o;#W+;s159;x{40,0,1;M{90
?Scourge !WARLOCK;#o;w1420,318,2255,;r10906;V;x{40,0,1;M{90;n1030;n1031
#LL1;#WL2;w1458,266,1567,;f13;n368;Z1424,
w1424,-1705,-229,30;w1425,-1948,34,;z1425
#LL2;w1425,-2460,-15,;a2933
w1425,-2603,219,;t650;a77;n1320
#W+;s3317
#LL3;w1425,-4560,-596,;a7839;n1321
w1425,-4586,-620,;a7840;n1322
w1425,-4670,-625,;a7815;a7816;n1323
?HUNTER;#W+;w1425,-4620,-574,;n1324
?HUNTER;#l;w1425,-4655,-43,0;w1425,-4655,-43,50;w1425,-4547,-120,50;w1425,-4547,-181,50;w1425,-4455,-294,50;w1425,-4486,-381,50;w1425,-4586,-309,50;w1425,-4578,-181,50;r17267;m1325;x{49,0,1
?HUNTER;w1425,-4620,-574,;n1324;r17267;Z1425,1;x{49,0,1
#WL4;c580,1;qo580
#W+;c7815,1;m1325
#l;#LL4;w1425,-4610,-491,0;w1425,-4727,200,70;w1425,-4650,-82,70;w1425,-4599,-275,70;w1425,-4622,-367,70;w1425,-4558,-480,70;w1425,-4610,-491,70;c7816,1;m1326
w1425,-4686,265,;t626;qo626
w1425,-4824,407,;c7840,1;m1327
#W+;c580,1;qo580
#l;w1425,-4655,-43,0;w1425,-4655,-43,50;w1425,-4547,-120,50;w1425,-4547,-181,50;w1425,-4455,-294,50;w1425,-4486,-381,50;w1425,-4586,-309,50;w1425,-4578,-181,50;c7815,1;m1325
#l;w1425,-4610,-491,0;w1425,-4650,-82,80;w1425,-4599,-275,80;w1425,-4622,-367,80;w1425,-4558,-480,80;w1425,-4610,-491,80;c580,1;qo580
#W+;w1425,-4550,-552,100;s3317
#QL5;w1425,-4667,-623,;t7815;t7816;n1323
w1425,-4586,-620,;t7840;n1322
w1425,-4609,-546,;a7844;n1328
w1425,-4632,-564,;a7841;n1329
w1425,-4620,-574,;a7828;a7829;a7830;n1324
#WL6;c7828,1;m1330
#WL6;U9618;c7829,1;c3123,1;m1331
#WL6;c7844,1;m1332;c7844,2;m1333
#l;#LL6;w1425,-4367,108,0;w1425,-4314,218,0;w1425,-4119,319,0;w1425,-3791,376,0;w1425,-3622,461,0;w1425,-4367,108,25;w1425,-4314,218,25;w1425,-4119,319,25;w1425,-3791,376,25;w1425,-3622,461,25;c7839,1
#W+;w1425,-3835,391,50;s351
#l;w1425,-3751,339,0;w1425,-3780,341,30;w1425,-3876,378,30;w1425,-3751,339,30;w1425,-3822,372,30;w1425,-3791,444,30;c77,1
#o;#WL7;U9618;c7829,1;c3123,1;m1331
#W+;c7828,2;m1334
#LL7;w1425,-2771,239,50;s350;qo7841
#WL8;#QL7;c7841,1;m1335;c7841,2;m1336;c7841,3;m1337;c7841,4;m1338
w1425,-2715,217,;c2995,2
w1425,-2676,283,;c2995,3
w1425,-2807,263,;c2995,1
w1425,-2758,261,;a2742;a1;n1339
#LL8;w1425,-2922,6,;c2742,1
#l;w1425,-2846,142,0;w1425,-2846,142,50;w1425,-2745,158,50;w1425,-2715,219,50;w1425,-2676,271,50;w1425,-2715,219,50;w1425,-2815,245,50;w1425,-2830,348,50;w1425,-2876,317,50;w1425,-2876,219,50;c7841,1;m1335;c7841,2;m1336;c7841,3;m1337;c7841,4;m1338
#WL9;c7828,2;m1334
#WL10;G
#LL9;w1425,-3115,-71,;c2641,1
#l;w1425,-3069,163,0;w1425,-3538,399,60;w1425,-3554,240,60;w1425,-3546,-1,60;w1425,-3523,-166,60;w1425,-3485,-68,60;w1425,-3331,-43,60;w1425,-3238,-120,60;w1425,-3084,-155,60;w1425,-2992,-37,60;w1425,-3092,34,60;w1425,-3069,163,60;w1425,-3092,281,60;w1425,-3246,276,60;w1425,-3069,163,60;c7828,2;m1334
#l;#LL11;w1425,-3626,442,0;w1425,-4127,345,0;w1425,-4314,206,0;w1425,-3331,-161,0;w1425,-3331,-161,50;w1425,-3284,-253,50;w1425,-3361,-299,50;w1425,-3485,-207,50;w1425,-3523,-222,50;w1425,-3523,-135,50;c7844,1;m1332;c7844,2;m1333
#o;#WL12;c7828,1;m1330
#o;#WL13;U9618;c7829,1;c3123,1;m1331
#l;#LL12;w1425,-3523,106,0;w1425,-3616,14,60;w1425,-3654,76,60;w1425,-3731,142,60;w1425,-3831,106,60;w1425,-3924,60,60;w1425,-4047,14,60;w1425,-4031,91,60;w1425,-4062,219,60;w1425,-4139,373,60;w1425,-3939,378,60;w1425,-3908,230,60;w1425,-3877,127,60;w1425,-3770,178,60;w1425,-3677,260,60;w1425,-3538,337,60;w1425,-3523,106,60;c7830,1;m1340
#l;#LL13;w1425,-4293,-161,0;w1425,-4293,-161,60;w1425,-4293,-7,60;w1425,-4393,117,60;w1425,-4232,168,60;w1425,-4232,296,60;w1425,-4139,235,60;w1425,-4008,240,60;w1425,-3947,394,60;w1425,-3831,265,60;w1425,-3739,265,60;w1425,-3669,337,60;w1425,-3639,204,60;w1425,-3623,40,60;w1425,-3716,147,60;w1425,-3831,101,60;w1425,-3916,40,60;w1425,-4039,65,60;w1425,-4139,-1,60;w1425,-4208,-140,60;c7828,1;m1330
#l;w1425,-4105,-8,0;w1425,-4105,-8,60;w1425,-4006,221,60;w1425,-3930,391,60;w1425,-3675,144,60;w1425,-3572,289,60;w1425,-3706,345,60;w1425,-4049,237,60;w1425,-4208,-140,60;U9618;c7829,1;c3123,1;m1331
w1425,-4898,-48,;t2742;a2782
#W+;w1425,-4550,-552,30;s3317
w1425,-4547,-592,;t7839;n1321
w1425,-4609,-542,;t7844;n1328
#LL10;w1425,-4620,-561,;a7861;a7862;G
w1425,-4620,-574,;t7828;t7829;t7830;n1324
#LL14;w1425,-4628,-564,;t7841;n1329
w1425,-4628,-564,;a7842;t7842;n1329;i4589,10
w1425,-4628,-564,;a7843;n1329
w1425,-4586,-620,15;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1322;S3317,1;G
a7849;n1324;w1425,-4623,-575,;a7845;a7850;n1341;w1425,-4586,-617,;G
#WL15;c7850,1;qo7850;G5
#WL16;c7862,4;m1342;c7862,1;m1343;c7862,3;m1344;c7862,2;m1345;qo7862;G5
w1425,-3966,-466,;c7849,2;qo7849;G5
w1425,-3831,-199,;c7849,1;qo7849;G5
w1425,-3870,-530,;t7845;a7846;n1346;qo7845;G
w1425,-3870,-530,;a7846;n1346;qd7845;G
#WL17;w1425,-3780,-740,20;G
#WL17;c7861,2;m1347;qo7861;G
w1425,-3858,-540,;c7861,1;m1348;qo7861;G5
#W+;c4787,1;qd3527;G5
#LL17;w1425,-3800,-761,;c7846,1;m1349;qo7846;G5
w1425,-3793,-761,;c4787,1;qd3527;G5
w1425,-3870,-533,;c7861,2;m1347;qo7846;G5
w1425,-3870,-533,;t7846;a7847;n1346;qc7846;G
#LL16;w1425,-3870,-533,;a7847;n1346;qd7846;G
#LL15;w1425,-3908,-212,;c7862,4;m1342;c7862,1;m1343;c7862,3;m1344;c7862,2;m1345;qo7862;G5
w1425,-4189,-417,;c7850,1;qo7850;G5
#WL18;w1425,-4550,-552,30;s3317;G
#WL19;w1425,-4569,-625,6;w1425,-4564,-636,6;w1425,-4572,-642,6;w1425,-4581,-631,4;G
w1425,-4586,-617,;t7862;t7861;n1341;qc7862;qc7861;G
#o;w1425,-4586,-617,;t7861;n1341;qc7861;G
#o;#LL19;w1425,-4586,-617,;t7862;n1341;qc7862;G
w1425,-4623,-575,;t7849;n1324;qc7849;G
w1425,-4586,-620,15;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1322;S3317,1;G
w1425,-4586,-617,;t7845;t7850;t7847;n1341;qo7845;qc7850;qo7847;G
#o;w1425,-4586,-617,;t7845;n1341;qo7845;G
#o;w1425,-4586,-617,;t7850;n1341;qc7850;G
#o;w1425,-4586,-617,;t7847;n1341;qo7847;G
#LL18;#WL20;w1425,-4720,-632,;f17;n1350;Z1417,
#LL20;w1417,-3509,-1019,;r18629;n862
#o;#WL21;w1417,-3498,-918,;f13;n844;Z1417,1
#WL21;w1425,-4720,-632,;f13;n1350;Z1425,1
#LL21;w1424,-902,-9,;t2933;a2934;n550
#WL22;w1424,-1705,-229,30;w1425,-1948,34,;z1425
w1425,-2128,234,;U19036;c7843,1
w1425,-2599,220,;t77;a81;n1320
#WL22;w1425,-2957,-173,40;s353
#WL22;c2934,1;m1351
w1425,-2872,-461,;t1429;a1444;n419;qo1429
#o;#LL22;w1425,-2872,-461,;a1444;n419;qd1429
#l;w1425,-2853,-321,0;w1425,-2972,-290,60;w1425,-2890,-253,60;w1425,-2853,-321,60;w1425,-2755,-323,60;w1425,-2810,-416,60;w1425,-2941,-443,60;w1425,-2935,-353,60;w1425,-2953,-185,60;w1425,-2853,-321,60;c2934,1;m1351
w1425,-3473,499,;a485;t485;n1352;i8704,1;U8704
w1425,-3475,500,;a836;a1;n1352;qd485
w1425,-4635,-104,;c836,1;n1352;m1353;m1354;qd485
w1425,-4898,-48,;t2742;a2782
#W+;w1425,-4550,-552,30;s3317
w1425,-4628,-564,;t7843;n1329;qc7843
?HUNTER;#W+;w1425,-4620,-574,;n1324
?HUNTER;#l;w1425,-4655,-43,0;w1425,-4655,-43,50;w1425,-4547,-120,50;w1425,-4547,-181,50;w1425,-4455,-294,50;w1425,-4486,-381,50;w1425,-4586,-309,50;w1425,-4578,-181,50;r17267;m1325;x{49,0,1
#WL23;w1425,-4720,-632,;f13;n1350;Z1424,
w1424,-902,-9,;t2934;n550
?Troll;w1424,-902,-9,;a2935;n550;qd2934
#o;#LL23
#s;#WL24;s2100;DMARA
?!MAGE;#WL25;w1424,-858,3,;f11;n548;Z1458,
?MAGE;#W+;Z1458,
?MAGE;w1458,79,1777,;V;o17031,4,;n534
?Troll;#W+;X2935
w1458,257,1560,;o8391,5,2581;o8392,6,2581;o8393,6,2581;o8396,14,2581;o8394,11,2581;n806
w1458,168,1669,;t2995;t2782;a8273;t8273;n1319
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12
w1458,408,1418,;a3568;n1355
?PALADIN;w1458,418,1783,;r19942;n807;x{50,0,1
?PALADIN;#o;w1458,418,1783,;r19838;n807;x{52,0,1
#o;X7862;qo7862
#o;X7861;qo7861
#o;X7849;qo7849
#o;X7845;qo7845
#o;X7850;qo7850
#o;X7846;qo7846
#o;#LL25
h;U6948;H}0;b976;S976,0
#o;w1454,-4314,1676,;F1157;Z1454,1;n587;S976,0;H{0
w1446,-3745,-7112,;t2641;a2661;n1312;qc2641
#o;w1446,-3745,-7112,;a2661;n1312;qd2641
w1446,-3793,-7191,;t2661;a2662;t2662;n1286;qd2641;w1446,-3793,-7191,;o8529,60,;n1286;qd2662;S976,1
#o;X2641
w1446,-4841,-6903,;t4787;n326;qc4787;DZF
#WL26;w1446,-3779,-7043,;f38;n779;Z1444,;Z1443,;DMARA
w1443,3189,-1656,;a7029;n340;DMARA
w1443,3025,-1876,;a7064;n343;DMARA
#l;#LL26;w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,1964,-2146,0;a7067;n344;DMARA
w1443,1437,-736,;a7028;n345;DMARA
w1443,2890,-1420,0;w1414,2924,-1422,;z1414;DMARA
#WL24;c7028,1;qo7028;DMARA
o17757,1,7067;m346;qo7067;DMARA
#W+;c7068,1;m347;m348;qo7068;DMARA
#l;w1414,2910,-1254,20;w1414,2943,-1276,30;w1414,2910,-1254,0;o17762,1,7067;U17757;m349;m350;qo7067;DMARA
#l;w1414,3035,-1159,60;w1414,6483,-1174,60;w1414,3035,-1159,0;c7068,1;m347;m348;qo7068;DMARA
w1414,2900,-1361,;o17761,1,7067;U17757;m351;m352;qo7067;DMARA
w1414,2799,-1459,;a7044;n353;DMARA
w1414,2741,-1516,;c7029,2;U17693;qo7029;DMARA
#l;w1414,2715,-1508,70;w1414,2667,-1351,60;w1414,2623,-1358,20;w1414,2667,-1351,0;o17763,1,7067;U17757;m354;m355;qo7067;DMARA
#LL24;w1414,2617,-1480,;s2100;DMARA
#WL27;c7028,1;qo7028;DMARA
#W+;c7029,1;U17696;qo7029;DMARA
o17765,1,7067;U17757;m356;m357;qo7067;DMARA
c7029,1;U17696;qo7029;DMARA
c7044,2;m1356;c7044,1;m1357;qo7044;DMARA
o17764,1,7067;U17757;m358;m359;qo7067;DMARA
c7067,1;U17761;U17762;U17763;U17764;U17765;i17761,1;i17762,1;i17763,1;i17764,1;i17765,1;qo7067;DMARA
t7044;qc7044;m360;n361;DMARA
a7046;n361;qd7044;DMARA
qd7044;DMARA
c7046,1;qd7044;DMARA
t7046;qd7044;n361;DMARA
c7064,1;m362;qo7064;DMARA
#LL27;a7066;n363;DMARA
c7028,1;qo7028;DMARA
#WL28;z1443;DMARA
w1443,3025,-1876,;t7064;n343;qc7064;DMARA
w1443,3189,-1656,;t7029;n340;qc7029;DMARA
#l;w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,1964,-2146,0;t7067;n344;qc7067;DMARA
#LL28;w1443,1437,-736,;t7028;n345;qc7028;DMARA
h;U6948;b976;S976,0;DMARA
w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;S976,1;DMARA
w1446,-3827,-7205,;n1310;DMARA;qo3568
w1446,-3827,-7205,;n1310;D!MARA;qo3568
w1446,-3779,-7043,;F1198;n779;Z1444,
#o;X7029;qo7029;DMARA
#o;X7064;qo7064;DMARA
#o;X7067;qo7067;DMARA
#o;X7028;qo7028;DMARA
#o;X7068;qo7068;DMARA
#o;X7044;qo7044;DMARA]] },
    { "F", "49-50 Feralas", 49, 50, "50-51 Stranglethorn/Blasted Lands", "", [[
w1444,146,-4396,;a3063;a3062;n520
w1444,156,-4372,;V;n772;S1099,1
w1444,264,-4354,;a7734;n1203
w1444,264,-4378,;t3123;a3380;a3124;a3128;n397
w1444,264,-4378,;a3380;n397
#W+;w1444,1411,-4827,50;w1444,1675,-5545,0;s1106
#l;w1444,1577,-5174,0;w1444,1577,-5174,60;w1444,1591,-5341,60;w1444,1703,-5462,60;w1444,1647,-5545,60;w1444,1689,-5684,60;w1444,1675,-5730,60;w1444,1577,-5851,60;w1444,1480,-5832,60;w1444,1550,-5721,60;w1444,1619,-5638,60;w1444,1536,-5425,60;w1444,1494,-5406,60;w1444,1452,-5267,60;U9619;c3124,1;c3128,4;c3128,3;m1233;m1234;m1231;m1232
#W+;w1444,167,-4391,0;s1099
w1444,269,-4376,;t3124;a3125;n397
#l;w1444,815,-4579,0;w1444,608,-4542,50;w1444,659,-4616,50;w1444,737,-4588,50;w1444,815,-4579,50;U9620;c3125,1;c3128,2;m1217
w1444,269,-4376,;t3125;a3126;n397
#l;w1444,618,-4433,0;w1444,618,-4433,70;w1444,535,-4303,70;w1444,229,-4155,70;w1444,62,-4257,70;w1444,-21,-4331,70;w1444,-91,-4470,70;U9606;o9590,1,3128;o9593,1,3126;m1358
#l;w1444,382,-4724,0;w1444,718,-5146,70;w1444,647,-5155,70;w1444,607,-5118,70;w1444,547,-5043,70;w1444,474,-5054,70;w1444,419,-5118,70;w1444,388,-5079,70;w1444,282,-5062,70;w1444,249,-4977,70;w1444,282,-5062,70;w1444,376,-5038,70;w1444,391,-4962,70;w1444,338,-4909,70;w1444,326,-4859,70;w1444,301,-4838,70;w1444,281,-4828,70;w1444,303,-4760,70;w1444,382,-4724,70;U9606;o9590,2,3128;o9593,2,3126;m1358
#l;w1444,1369,-4776,0;w1444,1369,-4776,70;w1444,1272,-4628,70;w1444,1425,-4591,70;w1444,1577,-4544,70;w1444,1744,-4526,70;w1444,1855,-4637,70;U9606;o9593,3,3126;m1358
#W+;w1444,167,-4391,0;s1099
w1444,269,-4376,;t3126;a3127;n397
#W+;w1444,1835,-4675,30;w1444,2049,-4459,30;w1444,2268,-4542,30;s1108
w1444,2327,-4379,;a7003;n1359
#W+;o18972,1,
#l;w1444,1824,-3790,0;w1444,1824,-3841,40;w1444,1824,-3790,25;w1444,1793,-3745,25;w1444,1752,-3794,25;w1444,1824,-3841,25;w1444,1751,-3840,25;w1444,1666,-3874,25;w1444,1614,-3862,25;w1444,1589,-3920,25;w1444,1563,-3896,25;w1444,1665,-3905,25;w1444,1632,-3936,25;w1444,1665,-3905,25;w1444,1563,-3896,25;w1444,1589,-3920,25;w1444,1614,-3862,25;w1444,1666,-3874,25;w1444,1751,-3840,25;w1444,1824,-3841,25;c7734,1;m1360;m1361;m1362
#l;#LL1;w1444,2587,-3503,0;w1444,2587,-3503,60;w1444,2706,-3492,60;w1444,2774,-3396,60;w1444,2765,-3332,60;w1444,2698,-3388,60;U18904;U9621;c3127,1;c7003,1;m1363;m1364
#WL2;w1444,2599,-2923,0;s1114
#WL2;c3063,1;m1365;c3063,2;m1366;c3063,3;m1367;c3063,4;m1368
#l;#LL3;w1444,2758,-3045,0;w1444,2758,-2985,50;w1444,2758,-3045,50;w1444,2677,-3020,50;w1444,2665,-2942,50;w1444,2594,-2880,50;w1444,2683,-2880,50;w1444,2743,-2870,50;w1444,2796,-2925,50;o9530,1,13062
#LL2;#QL3;w1444,2623,-2764,;U9530;c3062,1;m1369
#l;w1444,2758,-2985,0;w1444,2758,-2985,50;w1444,2758,-3045,50;w1444,2677,-3020,50;w1444,2665,-2942,50;w1444,2594,-2880,50;w1444,2683,-2880,50;w1444,2743,-2870,50;w1444,2796,-2925,50;c3063,1;m1365;c3063,2;m1366;c3063,3;m1367;c3063,4;m1368
#l;w1444,2587,-3503,0;w1444,2587,-3503,60;w1444,2706,-3492,60;w1444,2774,-3396,60;w1444,2765,-3332,60;w1444,2698,-3388,60;U18904;U9621;c3127,1;c7003,1;m1363;m1364
#W+;w1444,2328,-4405,0;s1108
w1444,2327,-4379,;t7003;n1359;qc7003
?DRUID;#WL4;Z1450,
?DRUID;#o;w1450,-2594,7867,;r22828;n684;x{48,0,1
?DRUID;#LL4;w1450,-2594,7867,;r9884;n684;x{50,0,1
h;U6948;b976;S976,0;qa4290,3844,4284,3884
w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;S976,1
w1446,-3855,-7987,;t3380;a3444;n398
#W+;w1446,-2082,-8435,150;w1446,-2082,-8185,;z1449
w1449,-2117,-7840,;a4289;a4290;n399
#WL5;o11116,1,3884;U11116
#WL6;c4300,1;m1370;m1371;m1372;m1373;m1374;qo4300
#WL5;w1449,-2079,-7280,0;o11018,25,
#WL5;w1449,-2170,-7239,0;o11186,7,4284;o11188,7,4284;o11185,7,4284;o11184,7,4284
w1449,-1801,-7659,;a3844
w1449,-1801,-7669,;t3844;a3845
w1449,-2012,-7368,;c4290,1
w1449,-2117,-7840,;t4290;a4291;n399
#l;w1449,-1957,-7770,0;w1449,-1931,-7612,0;w1449,-1957,-7770,20;w1449,-1931,-7612,20;c4291,1;m1375
#LL6;w1449,-2117,-7840,;t4291;a4292;n399
#l;#LL5;w1449,-1990,-7817,0;w1449,-1990,-7817,60;w1449,-1946,-7723,60;w1449,-1975,-7619,60;w1449,-1983,-7486,60;w1449,-1864,-7511,60;w1449,-1798,-7605,60;w1449,-1746,-7713,60;w1449,-1679,-7822,60;w1449,-1664,-7915,60;w1449,-1761,-7999,60;w1449,-1753,-7841,60;w1449,-1820,-7871,60;w1449,-1916,-7886,60;c4300,1;m1370;m1371;m1372;m1373;m1376;qo4300
o11186,7,4284;o11188,7,4284;o11185,7,4284;o11184,7,4284
#W+;w1449,-1121,-6166,;U11107;c3845,1;c3845,2;c3845,3
#W+;w1449,-1117,-6169,;s541
w1449,-1121,-6166,;t3845;a3908;n1377
w1449,-1093,-6143,;U11116;o11116,1,3884;a3884;t3884;n1378;i11116,1
w1449,-1064,-6121,30;w1449,-1017,-6033,;a4284;t4284;n1379
#WL7;w1449,-1064,-6121,30;w1449,-1140,-6110,;P1380;f42;n1381;Z1444,
w1444,269,-4376,;t3128;t3127;a3129;n397
w1444,269,-4355,;t7734;n1203
w1444,269,-4355,;U18972;a7738;i18972,1
w1444,269,-4355,;t7738;n1203;qo7738
w1444,147,-4397,;t3063;t3062;a4120;n520;qc3062
#o;w1444,147,-4397,;t3063;a4120;n520
w1444,269,-4376,;t3129;n397
w1444,156,-4372,;V;n772;S1099,1
?DRUID;w1444,160,-4327,;r9884;n1241;x{50,0,1;S1099,1
?DRUID;#o;w1444,160,-4327,;r9894;n1241;x{52,0,1;S1099,1
#o;#LL7
#W+;w1444,198,-4422,;f25;n773;S380,0
w1413,-2645,-407,;B647;n648;b380;r3567<MAGE
#WL8;w1413,-2596,-437,;f80;n650;S392,0
w1413,-3710,-1002,;a4502;n413
w1413,-3710,-995,;c3444,1
#o;X3062;qo3062
#o;X3123
#LL8;w1413,-3836,-999,;z1434;Z1434,]] },
    { "F", "50-51 Stranglethorn/Blasted Lands", 50, 51, "51-52 Searing Gorge/Burning Steppes", "", [[
?!WARRIOR !ROGUE !SHAMAN;w1434,715,-14232,;o3985,1,8552;a8552;U3985
?!WARRIOR !ROGUE !SHAMAN;w1434,715,-14232,;o3985,1,8552;a8552;U3985;O
w1434,715,-14232,;o3985,1,8552;a8552;U3985;G3
w1434,409,-14415,;t648;n1250;qc648
w1434,409,-14415,;t836;n1250;qc836
w1434,409,-14415,;t2767;n1250;qc2767
w1434,409,-14415,;a3721;t3721;n1250;qd648;qd836;qd2767
?!WARRIOR !ROGUE !SHAMAN;w1434,517,-14300,;t8552;n1253;qo8552;O
w1434,517,-14300,;t8552;n1253;qo8552;G
?!WARRIOR !ROGUE !SHAMAN;a615;n1253;w1434,518,-14301,;t615;n1382;w1434,520,-14302,;qd8552;O
a615;n1253;w1434,518,-14301,;t615;n1382;w1434,520,-14302,;qd8552;G
w1434,517,-14300,;a8554;n1382;G
w1434,453,-14449,;t2874;n1137
w1434,492,-14466,;t580;n1276;qc580
w1434,492,-14457,;t1122;n787
w1434,495,-14452,0;V;o4457,10,;o4595,5,;n979;qo8554;G
#W+;w1434,317,-14242,50;w1434,73,-14362,50;s43;G
w1434,147,-14653,;t619;qo8554;G
w1434,147,-14653,;c8554,1;m1383;qo8554;G3
#l;w1434,155,-14667,0;w1434,37,-14285,60;w1434,51,-14453,60;w1434,157,-14548,60;w1434,155,-14667,60;o4098,1,594;a594;G
w1434,-238,-14596,;t594;a630;n1384;G
w1434,-392,-14738,;c630,1;m1385;G4
w1434,-238,-14596,;t630;n1384;G
w1434,517,-14300,;t8554;n1382;qc8554;G
?ROGUE;w1434,509,-14451,;r8643;n981;x{50,0,1
?ROGUE;#o;w1434,509,-14451,;r11342;n981;x{52,0,1
w1434,527,-14426,;n1139
#WL1;w1434,506,-14448,;f56;n790;Z1435,;Z1419,
w1435,-3322,-10462,;t1444;n414;qd1429
?HUNTER;w1435,-3307,-10438,;r13554;n1121;x{50,0,1
?HUNTER;#o;w1435,-3307,-10438,;r13543;n1121;x{52,0,1
?WARLOCK;w1435,-3339,-10472,;r17925;n1123;x{50,0,1
?WARLOCK;#o;w1435,-3339,-10472,;r11675;n1123;x{52,0,1
?WARLOCK;w1435,-3337,-10466,;V;n1124
?SHAMAN;w1435,-3328,-10507,;r10437;n1125;x{50,0,1
?SHAMAN;#o;w1435,-3328,-10507,;r10467;n1125;x{52,0,1
?WARRIOR;w1435,-3253,-10502,;r1719;n1126;x{50,0,1
?WARRIOR;#o;w1435,-3253,-10502,;r11551;n1126;x{52,0,1
#LL1;w1435,-3264,-10490,;V;n1116
?WARRIOR;w1435,-3007,-10630,;a8423;n420
#WL2;z1419
?WARRIOR;#l;w1419,-3037,-11397,0;w1419,-3037,-11397,60;w1419,-3071,-11491,60;w1419,-3104,-11531,60;w1419,-3010,-11500,60;w1419,-2923,-11429,60;w1419,-2850,-11406,60;w1419,-2803,-11464,60;w1419,-2736,-11393,60;w1419,-2736,-11322,60;w1419,-2850,-11335,60;w1419,-2943,-11371,60;c8423,1;m421
?WARRIOR;w1435,-3007,-10630,;t8423;a8424;n420
#WL2;o10593,1,3501;o8244,1,3501
?HUNTER/ROGUE;#l;#W+;w1419,-3335,-11192,0;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;m1386;m1387;m1388;m1389;m1390;m1391;m1392;m1393
?HUNTER/ROGUE;w1419,-2935,-10884,;o8393,3,2585;o8396,2,2585;o8392,1,2585;a2585;t2585;n1394
?HUNTER/ROGUE;w1419,-2935,-10884,;a2585;t2585;n1394
?DRUID/SHAMAN/WARRIOR;#l;#W+;w1419,-3335,-11192,0;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;m1386;m1387;m1388;m1389;m1390;m1391;m1392;m1393
?DRUID/SHAMAN/WARRIOR;w1419,-2935,-10884,;o8391,3,2581;o8392,2,2581;o8393,1,2581;a2581;t2581;n1394
?DRUID/SHAMAN/WARRIOR;w1419,-2935,-10884,;a2581;t2581;n1394
#l;w1419,-3335,-11192,0;w1419,-2883,-10973,70;w1419,-2894,-11087,70;w1419,-2758,-11072,70;w1419,-2768,-11342,70;w1419,-3016,-11414,70;w1419,-3183,-11355,70;w1419,-3141,-11218,70;w1419,-3335,-11192,70;m1386;m1387;m1388;m1389;m1390;m1391;m1392;m1393
a2601;t2601;a2603;t2603;n1395;w1419,-2938,-10886,;a2585;t2585;a2583;t2583;a2581;t2581;n1394;w1419,-2935,-10884,
#o;#WL2;w1419,-2977,-11363,;a3501;t3501;o10593,1,3501;i10593,1;n1396
#o;#WL2;w1419,-2977,-11363,;a2521;t2521;o8244,1,2521;i8244,1;n1396
?WARRIOR;#l;w1419,-3332,-11447,0;w1419,-3332,-11447,50;w1419,-3332,-11527,50;w1419,-3406,-11634,50;w1419,-3386,-11585,50;w1419,-3372,-11518,50;w1419,-3372,-11442,50;c8424,1;m422;c8424,2;m423;c8424,3;m424
?WARRIOR;w1435,-3007,-10630,;t8424;n420
#W+;s75
w1435,-3273,-10429,;V;n1118
#LL2;w1435,-3264,-10490,;V;n1116]] },
    { "F", "51-52 Searing Gorge/Burning Steppes", 51, 52, "52-53 Azshara", "", [[
#o;l53
w1435,-3280,-10457,;F1197;n1119;Z1435,1
#o;w1434,504,-14449,;F1197;n790;Z1434,1
#o;#LL1
w1418,-2164,-6687,;a3821;n1397
#W+;o4306,15,4449
w1418,-2169,-6916,50;w1427,-1937,-6925,;z1427
#LL2;w1427,-1786,-7024,;a4449;i4306,12
#l;w1427,-1738,-7006,0;w1427,-1869,-6597,0;w1427,-1738,-7006,40;w1427,-1869,-6597,40;c4449,1;c4449,2;m1398;qo4449
w1427,-1195,-6680,;a3441;c3441,1;n1399
w1427,-1194,-6680,;t3441;a3442;n1399
#W+;w1427,-1048,-6583,30;s1446
w1427,-1184,-6514,;a7723;a7724;a7727;n1400
w1427,-1163,-6494,;a7728;a7729;a7701;G
w1427,-1163,-6494,;a7728;a7729;O
?!SHAMAN !DRUID;w1427,-1184,-6514,;a7722;n1401;O
w1427,-1184,-6514,;a7722;n1401;G
w1427,-1100,-6559,;P1402;n1403;S1446,1
#WL3;c3442,1;c3442,2;m1404;m1405;m1406;m1407;m1408
#WL4;w1427,-1050,-6918,40;w1427,-1131,-7016,40;w1427,-1318,-7031,40;w1427,-1492,-6960,40;w1427,-1470,-6930,40;c7728,2;m1409
#WL4;w1427,-1171,-6841,40;w1427,-1233,-6841,40;w1427,-1278,-6868,40;c7728,1;m1410
#l;#LL3;w1427,-1059,-6689,0;w1427,-1059,-6689,60;w1427,-966,-6752,60;w1427,-939,-6874,60;w1427,-1010,-6990,60;w1427,-916,-7132,60;w1427,-827,-7201,60;w1427,-881,-7233,60;w1427,-983,-7228,60;w1427,-1006,-7168,60;w1427,-1032,-7088,60;w1427,-1010,-6990,60;w1427,-939,-6874,60;w1427,-966,-6752,60;c7724,1;m1411
#W+;w1427,-1296,-6707,0;w1427,-1049,-6802,0;c7723,1;m1404
#l;#LL4;w1427,-1305,-6668,0;w1427,-1305,-6668,60;w1427,-1363,-6662,60;w1427,-1372,-6716,60;w1427,-1296,-6763,60;w1427,-1229,-6766,60;w1427,-1144,-6808,60;w1427,-1064,-6876,60;w1427,-1082,-6987,60;w1427,-1140,-7034,60;w1427,-1050,-7150,60;w1427,-1006,-7061,60;w1427,-957,-7052,60;w1427,-894,-6897,60;w1427,-1046,-6897,60;w1427,-1077,-6805,60;w1427,-1117,-6713,60;w1427,-1162,-6763,60;w1427,-1229,-6737,60;c3442,1;c3442,2;m1404;m1405;m1406;m1407;m1408
w1427,-1194,-6680,;t3442;a3443;n1399
#W+;w1427,-1384,-6797,30
#l;w1427,-1472,-6644,40;w1427,-1469,-6580,0;w1427,-1469,-6580,50;w1427,-1446,-6461,50;w1427,-1366,-6411,50;w1427,-1306,-6478,50;w1427,-1408,-6508,50;w1427,-1431,-6570,50;c7727,1;m1412
#WL5;w1427,-1403,-6711,40;w1427,-1393,-6808,40;w1427,-1435,-6784,40;w1427,-1433,-6782,35
#WL5;c7729,1;m1413;c7729,2;m1414
w1427,-1225,-6632,;c7722,1;c7701,1;m1415;qo7701;G3
?!SHAMAN !DRUID;w1427,-1225,-6632,;c7722,1;m1415;O
#l;w1427,-1357,-6902,0;w1427,-1357,-6902,50;w1427,-1277,-6917,50;w1427,-1246,-6895,50;w1427,-1170,-6831,50;w1427,-1200,-6763,50;w1427,-1170,-6831,50;w1427,-1123,-6727,50;w1427,-1174,-6670,50;w1427,-1198,-6588,50;w1427,-1251,-6501,50;w1427,-1296,-6440,50;w1427,-1293,-6522,50;w1427,-1350,-6479,50;w1427,-1337,-6553,50;w1427,-1285,-6583,50;w1427,-1292,-6630,50;w1427,-1400,-6745,50;w1427,-1436,-6786,50;w1427,-1400,-6856,50;c3443,1;m1410;m1409;m1414;m1413;m1398;m1416;m1417;m1418
#l;#LL5;w1427,-1357,-6902,0;w1427,-1357,-6902,50;w1427,-1277,-6917,50;w1427,-1246,-6895,50;w1427,-1170,-6831,50;w1427,-1200,-6763,50;w1427,-1170,-6831,50;w1427,-1123,-6727,50;w1427,-1174,-6670,50;w1427,-1198,-6588,50;w1427,-1251,-6501,50;w1427,-1296,-6440,50;w1427,-1293,-6522,50;w1427,-1350,-6479,50;w1427,-1337,-6553,50;w1427,-1285,-6583,50;w1427,-1292,-6630,50;w1427,-1400,-6745,50;w1427,-1436,-6786,50;w1427,-1400,-6856,50;o11818,1,4451;m1410;m1409;m1414;m1413;m1398;m1416;m1417;m1418
?skip;#W+;w1427,-1114,-6450,50
w1427,-1194,-6680,;t3443;a3452;n1399
#l;w1427,-916,-6621,70;w1427,-871,-6684,0;w1427,-871,-6684,50;w1427,-825,-6692,50;w1427,-818,-6642,50;w1427,-870,-6615,50;w1427,-881,-6561,50;w1427,-897,-6537,50;w1427,-821,-6499,50;w1427,-897,-6478,50;w1427,-935,-6471,50;w1427,-897,-6537,50;w1427,-881,-6561,50;w1427,-870,-6615,50;c3452,1;m1419;m1420;m1421;m1422
qc3452;w1427,-1194,-6680,;t3452;a3453;t3453;a3454;n1399
#o;qd3452;w1427,-1194,-6680,;a3453;t3453;a3454;n1399
qd3452;w1427,-1194,-6681,;t3454
a3462;n1399;w1427,-1194,-6680,;t3462;a3463;n1423;w1427,-1197,-6680,;qd3452
#WL6;w1427,-1083,-6903,0;c7728,2;m1409
#WL7;w1427,-1236,-6848,0;c7728,1;m1410
#W+;w1427,-1296,-6707,0;w1427,-1049,-6802,0;c7723,1;m1404
w1427,-1066,-6910,;U10515;c3463,4;m1424;qd3452
#l;#LL7;w1427,-1107,-6781,0;w1427,-1107,-6781,70;w1427,-1224,-6761,70;w1427,-1343,-6724,70;w1427,-1453,-6684,70;c7723,1;m1404
#l;w1427,-1225,-6834,0;w1427,-1280,-6869,50;w1427,-1225,-6834,50;w1427,-1167,-6839,50;c7728,1;m1410
w1427,-1119,-7003,;U10515;c3463,1;m1424;qd3452
w1427,-1305,-7006,;U10515;c3463,2;m1424;qd3452
#l;w1427,-1738,-7006,0;w1427,-1869,-6597,0;w1427,-1738,-7006,40;w1427,-1869,-6597,40;c4449,1;c4449,2;m1398;qo4449
#LL6;w1427,-1786,-7025,;t4449;qc4449
w1427,-1786,-7025,;o11818,1,4451;a4451;U11818
w1427,-1786,-7025,;t4451
#LL6;w1427,-1441,-6914,;U10515;c3463,3;m1424;qd3452
w1427,-1083,-6903,;c7728,2;m1409
#l;w1427,-1357,-6902,0;w1427,-1357,-6902,50;w1427,-1277,-6917,50;w1427,-1246,-6895,50;w1427,-1170,-6831,50;w1427,-1200,-6763,50;w1427,-1170,-6831,50;w1427,-1123,-6727,50;w1427,-1174,-6670,50;w1427,-1198,-6588,50;w1427,-1251,-6501,50;w1427,-1296,-6440,50;w1427,-1293,-6522,50;w1427,-1350,-6479,50;w1427,-1337,-6553,50;w1427,-1285,-6583,50;w1427,-1292,-6630,50;w1427,-1400,-6745,50;w1427,-1436,-6786,50;w1427,-1400,-6856,50;c7729,1;m1413;c7729,2;m1414
#W+;w1427,-1194,-6680,;t3463;n1423;qd3452
w1427,-1190,-6680,;a3481;t3481;qd3452
#W+;w1427,-1048,-6583,30;s1446
t7723;t7724;t7727;n1400;w1427,-1184,-6514,;t7728;n1425;w1427,-1193,-6509,
w1427,-1162,-6496,;t7701;n1426;qc7701;G
?!SHAMAN !DRUID;w1427,-1189,-6524,;t7722;n1401;qc7722;O
w1427,-1189,-6524,;t7722;n1401;qc7722;G
#LL8;w1427,-1193,-6509,;t7729;n1425;qc7729
?skip;#W+;w1427,-1867,-7165,50;w1427,-1956,-7230,50;w1427,-1965,-7334,
#W+;w1427,-1657,-7255,0;w1427,-1657,-7255,50;w1427,-1652,-7365,20;w1428,-1631,-7450,;z1428
w1428,-2191,-7504,;p70;n1427;qa4726,4296,3821
a4726;n472;w1428,-2178,-7500,;a4296;n430;w1428,-2175,-7499,
#WL9;w1428,-2663,-7574,0;w1428,-2944,-7668,0;w1428,-2897,-8097,0;w1428,-2663,-8202,0;U12284;c4726,1;m1428
w1428,-1851,-7826,;c4296,1
w1428,-2542,-7778,60;w1428,-2604,-7921,;t3821;n1429
?skip;w1428,-2528,-7958,25;w1428,-2689,-7791,25;w1428,-2657,-7972,;c3822,1;n1430
#LL9;w1428,-3052,-7647,;U10569;a4022;t4022;n433;qd3452;x{52,0,1
#l;w1428,-2663,-7574,0;w1428,-2663,-7574,60;w1428,-2780,-7621,60;w1428,-2920,-7613,60;w1428,-2962,-7800,60;w1428,-2920,-7996,60;w1428,-2868,-8128,60;w1428,-2762,-8230,60;w1428,-2669,-8234,60;w1428,-2745,-8124,60;w1428,-2885,-8058,60;w1428,-2862,-7906,60;w1428,-2950,-7781,60;w1428,-2897,-7687,60;w1428,-2797,-7656,60;U12284;c4726,1;m1428
#LL10;t4726;a4808;n472;w1428,-2178,-7500,;t4296;n430;w1428,-2175,-7499,
?skip;w1428,-2191,-7504,;F1197;n1427;Z1418,
?skip;#W+;w1418,-2149,-6650,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1431
?skip;w1418,-2164,-6687,;t3822;n1397
#o;#LL11
?DRUID;#WL12;Z1450,
?DRUID;#o;w1450,-2594,7867,;r9894;n684;x{52,0,1
?DRUID;#LL12;w1450,-2594,7867,;r9904;n684;x{54,0,1
?!MAGE;#W+;h;U6948;b380;S380,0
?!MAGE;w1413,-2596,-437,;f23;n650;Z1454,
?MAGE;Z1454,
#o;X795;qo795
#o;X793;qo793
#o;X7701;qo7701
#o;X7722;qo7722
#o;X3452;qo3452]] },
    { "F", "52-53 Azshara", 52, 53, "53-54 Felwood", "", [[
#LL1;w1454,-4439,1634,;B135;n164;b1637;r3567<MAGE
w1454,-4376,1628,;n685;D!MARA;qo3568
w1454,-4376,1628,;n685;DMARA;qo3568
?SHAMAN;w1454,-4225,1933,;r10467;n796;x{52,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10408;n796;x{54,0,1
?ROGUE;w1454,-4296,1763,;r11342;n725;x{52,0,1
?ROGUE;#o;w1454,-4296,1763,;r11294;n725;x{54,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
?WARLOCK;w1454,-4363,1835,;R;a8419;n387
?WARLOCK;w1454,-4348,1836,;V;n726;Z1454,1
?MAGE;#o;w1454,-4219,1474,;r10180;n793;x{50,0,1
?MAGE;w1454,-4219,1474,;r10186;n793;x{52,0,1
?MAGE;#o;w1454,-4219,1474,;r10199;n793;x{54,0,1
?MAGE;w1454,-4230,1467,;a8250;n339
?PRIEST;w1454,-4180,1453,;r10946;a8254;n378
w1454,-4472,1839,;a4494;n1243
w1454,-4514,1929,;t81;n315;qo81
#o;X650
w1454,-4460,1954,;t4300;n1317
w1454,-4733,1953,;a3504;n780
?HUNTER;w1454,-4607,2101,;r13543;n383;x{52,0,1
?HUNTER;#o;w1454,-4607,2101,;r14290;n383;x{54,0,1
?HUNTER;w1454,-4607,2101,;a8151;n383
?HUNTER;w1454,-4611,2135,;r24631;n799;x{54,0,1
?WARRIOR;w1454,-4801,1981,;r11551;n798;x{52,0,1
?WARRIOR;#o;w1454,-4801,1981,;r11605;n798;x{54,0,1
?HUNTER;w1454,-4356,1521,;o11285,2600,3504;n1022;Z1454,1
?WARLOCK;w1454,-4460,1685,;o14256,1,8419;n251;Z1454,1
#W+;w1454,-4314,1676,;f61;n587;Z1440,
w1440,-2646,2185,20;w1440,-2860,2543,30;w1440,-3562,2887,30;w1440,-3797,2813,;z1447
#o;l53
w1447,-3804,2809,40;w1447,-3855,2701,;a5535;a5536;n1432
?PRIEST;#W+;c5535,1;m379;c5535,2;m380;o7972,1,<PRIEST;m379<PRIEST;m380<PRIEST
#l;w1447,-4261,3178,0;w1447,-4261,3178,50;w1447,-4271,3286,50;w1447,-4352,3286,50;w1447,-4322,3191,50;c5536,1;m1433;c5536,2;m1434;c5536,3;m1435
?PRIEST;#l;w1447,-4180,3049,0;w1447,-4180,3049,50;w1447,-4119,2914,50;w1447,-4017,2853,50;w1447,-3967,2887,50;w1447,-4119,3022,50;w1447,-4149,3110,50;c5535,1;m379;c5535,2;m380;o7972,1,<PRIEST;m379<PRIEST;m380<PRIEST
w1447,-3853,2699,;t5535;t5536;n1432
#o;#LL2
?PRIEST;#o;#l;w1447,-4180,3049,0;w1447,-4180,3049,50;w1447,-4119,2914,50;w1447,-4017,2853,50;w1447,-3967,2887,50;w1447,-4119,3022,50;w1447,-4149,3110,50;o7972,1,;m379;m380
#W+;w1447,-4393,3661,30;s1237
w1447,-4393,3661,;P1436;n1437;qa3505,3517,3601
w1447,-4403,3600,;t3504;a3505;n1438;qo3504
#o;w1447,-4403,3600,;a3505;n1438;qd3504
w1447,-4418,3604,;a3517;n1439
?MAGE;#W+;w1447,-4702,3648,;t3503;n371
?MAGE;w1447,-4758,3982,;t8250;a8251;n372
?MAGE;#WL3;w1447,-4619,3777,;t3421;n373
?HUNTER/PRIEST;#W+;w1447,-5387,3899,50
?HUNTER/PRIEST;w1447,-5427,3901,;t8151<HUNTER;a8153<HUNTER;t8254<PRIEST;a8255<PRIEST;n381
?HUNTER/PRIEST;#l;w1447,-5731,4219,0;w1447,-5731,4219,60;w1447,-5731,4787,60;w1447,-6076,4767,60;w1447,-6299,4567,60;w1447,-6857,4381,60;w1447,-7496,4496,60;w1447,-7161,4419,60;w1447,-6715,4415,60;w1447,-6391,4554,60;w1447,-6081,4486,60;w1447,-5823,4483,60;c8153,1<HUNTER;c8255,1<PRIEST;m382
?HUNTER;w1447,-5427,3901,;t8153;a8231;n381;DST;qc8153
?HUNTER;w1447,-5427,3901,;t8153;n381;qc8153
#LL3;w1447,-5987,4604,;a3601;n1440
#WL4;c3601,1;c3601,2;c3601,3;c3601,4
?MAGE;#l;w1447,-6107,4466,0;w1447,-6107,4466,50;w1447,-6208,4449,50;w1447,-6218,4388,50;w1447,-6279,4341,50;w1447,-6213,4280,50;w1447,-6167,4317,50;w1447,-6162,4412,50;w1447,-6117,4337,50;w1447,-6086,4337,50;c3505,1;m375;c3505,2;m376;c8251,1;m375;m376;qo3505
#l;w1447,-6107,4466,0;w1447,-6107,4466,50;w1447,-6208,4449,50;w1447,-6218,4388,50;w1447,-6279,4341,50;w1447,-6213,4280,50;w1447,-6167,4317,50;w1447,-6162,4412,50;w1447,-6117,4337,50;w1447,-6086,4337,50;c3505,1;m375;c3505,2;m376;qo3505
w1447,-6289,4287,;c3505,3;t3505;qo3505
w1447,-6294,4287,;a3506;qd3505
#LL4;w1447,-6294,4280,;c3506,1;qd3505;m1441;m1442
#l;w1447,-6244,4496,0;w1447,-6244,4496,25;w1447,-6264,4385,25;w1447,-6299,4297,25;w1447,-6167,4331,25;w1447,-6142,4381,25;c3601,1;c3601,2;c3601,3;c3601,4
#l;w1447,-6107,4466,50;w1447,-6208,4449,50;w1447,-6218,4388,50;w1447,-6279,4341,50;w1447,-6213,4280,50;w1447,-6167,4317,50;w1447,-6162,4412,50;w1447,-6117,4337,50;w1447,-6086,4337,50;x53,95000,;m375;m376
w1447,-5987,4604,;t3601;a5534;n1440
?HUNTER;#W+;w1447,-5701,3286,50
?HUNTER;#l;w1447,-7774,4467,70;w1447,-6025,3915,70;w1447,-6279,4138,70;w1447,-6908,4097,70;w1447,-7861,4206,70;w1447,-7689,5037,;w1447,-6025,3915,0;w1447,-6279,4138,0;w1447,-6908,4097,0;w1447,-7861,4206,0;w1447,-7774,4467,0;c8231,1;m384;m385;m386;DST
?MAGE;#W+;w1447,-4702,3648,;t3503;n371
?MAGE;w1447,-4758,3982,;t8251;a8252;n372
?MAGE;#WL5;w1447,-4702,3648,;t3503;n371
#WL6;c5534,1;m1443;m1444;m1445;m377
?MAGE;#WL5;c8252,1;m377
#W+;U10695;o10687,1,3568;o10688,1,3568;o10689,1,3568;o10690,1,3568
w1447,-5686,3780,;U10690;c3568,4;qo3568
w1447,-5747,3702,;U10689;c3568,3;qo3568
w1447,-5701,3607,;U10688;c3568,2;qo3568
w1447,-5701,3286,;U10687;c3568,1;qo3568
#l;#LL6;w1447,-5095,3533,0;w1447,-5295,3759,40;w1447,-5298,3694,40;w1447,-5168,3715,40;w1447,-5232,3496,40;w1447,-5355,3482,40;w1447,-5346,3222,40;w1447,-5455,3186,40;w1447,-5240,3201,40;w1447,-5120,3355,40;w1447,-5099,3396,40;w1447,-5046,3518,40;w1447,-5095,3533,40;c3517,1;c3517,2;c3517,3;c3517,4
#l;#LL5;w1447,-5508,3712,0;w1447,-5508,3712,50;w1447,-5589,3861,50;w1447,-5660,3935,50;w1447,-5752,3820,50;w1447,-5681,3685,50;w1447,-5721,3516,50;w1447,-5721,3320,50;w1447,-5742,3151,50;w1447,-5620,3279,50;w1447,-5589,3387,50;w1447,-5610,3556,50;c5534,1;m1443;m1444;m1445;m377
?MAGE;#l;w1447,-5508,3712,0;w1447,-5508,3712,50;w1447,-5589,3861,50;w1447,-5660,3935,50;w1447,-5752,3820,50;w1447,-5681,3685,50;w1447,-5721,3516,50;w1447,-5721,3320,50;w1447,-5742,3151,50;w1447,-5620,3279,50;w1447,-5589,3387,50;w1447,-5610,3556,50;c8252,1;m377
#WL7;w1447,-5587,4064,50
?HUNTER/PRIEST;w1447,-5427,3901,;t8231<HUNTER;t8255<PRIEST;a8256<PRIEST;t8256<PRIEST;n381;DST<HUNTER
?HUNTER/PRIEST;w1447,-5427,3901,;a8232<HUNTER;a8257<PRIEST;n381;qd8231<HUNTER;qd8256<PRIEST;DST
#LL7;w1447,-5987,4604,;t5534;n1440
w1447,-4423,3604,;t3517;a3561;a3518;a3541;n1439
w1447,-4406,3601,;t3506;a3507;n1438;qd3505
#W+;w1447,-4702,3648,;t3503;n371
w1447,-4783,3976,;t3561;a3565;n372
?MAGE;w1447,-4760,3982,;t8252;n372;qc8252
?MAGE;w1447,-4760,3982,;a8253;n372;qd8252;DST
#W+;w1447,-4619,3777,;t3421;n373
w1447,-4421,3603,;t3565;n1439
#LL8;w1447,-4391,3664,;f61;n1437;Z1440,
w1440,-1517,3592,;z1448]] },
    { "F", "53-54 Felwood", 53, 54, "54-55 Un'Goro Crater", "", [[
#o;#WL1;X3504
#WL1;z1448
w1448,-1291,3875,;a8460;n1446
w1448,-1302,3986,;a5155;n425
w1448,-1285,4002,;a5156;n1447
#LL1;w1448,-1044,3940,;a4102;n1448
#W+;s1763
#l;w1448,-457,4780,0;w1448,-575,4866,50;w1448,-457,4780,60;w1448,-371,4840,60;w1448,-457,4780,60;w1448,-575,4866,60;w1448,-457,4780,60;c5155,1;m1449;c5155,2;m1450;c5155,3;m1451;c5155,4;m1452
#W+;w1448,-507,5223,40;w1448,-397,5213,40;w1448,-346,5135,;s1997
w1448,-359,5113,;a6162;n1453
w1448,-325,5128,;a4505;n1454
w1448,-336,5067,;P1455;n1456;S1997,1
#W+;w1448,-429,4565,70;w1448,-216,4580,50
w1448,-216,4580,;U12566;c4505,1;m390<!WARLOCK
#W+;c8460,1;m1457;c8460,2;m1458;c8460,3;m1459
w1448,-1130,3518,;c6162,1;m1460
#l;w1448,-1130,3518,0;w1448,-1130,3518,50;w1448,-1049,3614,50;w1448,-1038,3668,50;w1448,-1038,3737,50;w1448,-1153,3706,50;w1448,-1187,3622,50;c8460,1;m1457;c8460,2;m1458;c8460,3;m1459
?!WARRIOR !HUNTER !ROGUE !DRUID !SHAMAN;#l;w1448,-1130,3518,50;w1448,-1049,3614,50;w1448,-1038,3668,50;w1448,-1038,3737,50;w1448,-1153,3706,50;w1448,-1187,3622,50;x53,95000,;m1457;m1458;m1459
w1448,-1291,3875,;t8460;a8462;n1446
#WL2;w1448,-1042,3759,0;w1448,-1131,3537,0;m1457;m1458;m1459
w1448,-1302,3982,;t5155;a5157;n425
#W+;s1763
#LL2;w1448,-382,4841,;U12922;c5157,1;m1451
?WARLOCK;#l;qo8419;w1448,-846,3876,45;w1448,-854,3755,0;w1448,-627,3892,0;w1448,-854,3755,70;w1448,-627,3892,70;o14256,1,8419;m1461;m389
?WARLOCK;qc8419;w1448,-746,5409,;t8419;a8421;n391
?WARLOCK;qd8419;w1448,-746,5409,;a8421;n391
?skip;#l;w1448,-727,5393,0;w1448,-727,5393,50;w1448,-854,5286,50;w1448,-808,5209,50;w1448,-635,5063,50;w1448,-704,4841,50;w1448,-704,4603,50;w1448,-670,4504,50;w1448,-589,4389,50;w1448,-750,4389,50;w1448,-773,4534,50;w1448,-704,4603,50;w1448,-704,4841,50;w1448,-635,5063,50;w1448,-727,5194,50;w1448,-578,5232,50;w1448,-854,5286,50;o12230,35,;m392;m393
?WARLOCK;#l;w1448,-727,5393,0;w1448,-727,5393,50;w1448,-854,5286,50;w1448,-808,5209,50;w1448,-635,5063,50;w1448,-704,4841,50;w1448,-704,4603,50;w1448,-670,4504,50;w1448,-589,4389,50;w1448,-750,4389,50;w1448,-773,4534,50;w1448,-704,4603,50;w1448,-704,4841,50;w1448,-635,5063,50;w1448,-727,5194,50;w1448,-578,5232,50;w1448,-854,5286,50;c8421,2;qo8421;m392;m393
#o;#W+;c5156,3
#l;w1448,-693,5508,0;w1448,-693,5508,50;w1448,-773,5692,50;w1448,-980,5654,50;w1448,-923,5500,50;c5156,1;m1462;c5156,2;m1463;c5156,3
w1448,-727,5492,;c5156,3
?WARLOCK;#l;w1448,-1210,5983,0;w1448,-1210,5983,60;w1448,-1026,6190,60;w1448,-1187,6374,60;w1448,-1406,6351,60;w1448,-1348,6183,60;c8421,1;qo8421;m394;m395;m396
?WARLOCK;w1448,-746,5409,;t8421;qc8421;n391
?WARLOCK;w1448,-746,5409,;a8422;n391;qd8421;DST
#W+;c4120,1;m1464;c4120,2;m1465
#l;#LL3;w1448,-1580,6475,0;w1448,-1643,6466,40;w1448,-1657,6372,30;w1448,-1716,6288,30;w1448,-1781,6377,30;c4102,1;m1466;m1467
#l;w1448,-1578,6282,0;w1448,-1578,6282,60;w1448,-1417,6060,60;w1448,-1624,6121,60;w1448,-1578,6282,60;w1448,-1728,6535,60;w1448,-2073,6367,60;w1448,-1728,6535,60;w1448,-1590,6804,60;w1448,-1279,6650,60;w1448,-1440,6535,60;c4120,1;m1464;c4120,2;m1465
#W+;w1448,-2079,6823,70
w1448,-2079,6819,;t8462;n1468
#W+;w1448,-2117,6868,20;w1448,-2090,6910,20;w1448,-2071,7001,20;w1448,-2119,7027,20;w1448,-2118,7092,20;w1448,-2152,7109,20;w1414,-2169,7170,20;w1414,-2191,7250,20;w1414,-2154,7282,20;w1414,-2169,7317,20;w1414,-2191,7319,20;w1450,-2206,7377,20;z1450;Z1450,;qo7066;DMARA
w1450,-2216,7848,;t7066;n364;qo7066;DMARA
#W+;w1448,-2121,7026,20;w1448,-2183,7019,20;w1448,-2258,6967,20;w1448,-2264,6937,20;z1452
w1452,-2537,6396,;a5082;t3908;n1469
#W+;o12771,1,5083;a5083;U12771;m1470;m1471;m1472
#l;w1452,-2518,6791,0;w1452,-2518,6791,50;w1452,-2447,6839,50;w1452,-2518,6886,50;w1452,-2702,6782,50;c5082,1;m1470;c5082,2;m1471;c5082,3;m1472
#l;w1452,-3086,6507,0;w1452,-3086,6507,50;w1452,-3284,6422,50;w1452,-3327,6526,50;o12771,1,5083;a5083;U12771;m1470;m1471;m1472
w1452,-2539,6394,;t5082;t5083;a5084;n1469
w1452,-2537,6396,;a3909;n1469
#WL4;k
w1452,-4690,6706,;t4808;n1473;qo4808
w1452,-4680,6783,;n1474;qo3568
?HUNTER;#W+;w1452,-4604,6739,;n1475
?HUNTER;#l;w1452,-4099,6768,0;w1452,-3983,6693,0;w1452,-3545,6763,0;w1452,-4099,6768,70;w1452,-3983,6693,70;w1452,-3545,6763,70;r2977;m1476;m1477;Z1452,1
?HUNTER;w1452,-4604,6739,;n1475;r2977;Z1452,1
#LL4;w1452,-4610,6815,;p53;F1455;n1478;Z1448,
w1448,-325,5128,;t4505;n1454
#LL5;w1448,-359,5113,;t6162;n1453
#W+;w1448,-733,4561,;k
w1448,-1302,3986,;t5157;a5158;n425
w1448,-1285,4002,;t5156;n1447
w1448,-1038,3952,;t4102;n1448
w1448,-1038,3952,;o11511,1,;n1448
h;U6948;Z1454,;b1637;r3567<MAGE
?MAGE;Z1454,;r3567
?!MAGE;w1454,-4447,1641,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n996;Z1454,1
w1454,-4460,1685,;n251;o10561,1,4244;Z1454,1
w1454,-4459,1955,;t3541;a3563;n1317;qo3541
w1454,-4459,1955,;a3563;n1317;qd3541
w1454,-4735,1956,;t3507;n780;qo3507
w1454,-4472,1839,;a4494;n1243
?MAGE;h;U6948;H}0;b976;S976,0
?MAGE;#o;#W+;w1454,-4313,1676,;f77;n587;Z1413,
?MAGE;#o;w1413,-1996,-2376,;B609;n610;b378;Z1446,<MAGE]] },
    { "F", "54-55 Un'Goro Crater", 54, 55, "55-56 Felwood/Winterspring", "", [[
?MAGE;#o;#WL1;w1413,-1881,-2384,;F1157;n644;Z1446,
w1446,-3731,-7117,;t4494;a4496;n1311
#LL1;w1446,-3855,-7987,;t3444;n398
#W+;w1446,-3779,-7048,;F1479;n779;Z1449,
a3883;n1480;w1449,-1091,-6145,;a3881;n1378;w1449,-1093,-6143,
w1449,-1076,-6150,;a3882;n1481
w1449,-1064,-6121,30;w1449,-1017,-6033,;a4288;a4287;a4285;n1379
w1449,-1080,-6176,;a4492;n1482
w1449,-1078,-6174,;a4501
w1449,-1151,-6182,;a4145;n408
w1446,-1102,-6248,;a4503;n1483
#WL2;o11018,25,
#WL3;c4501,1;c4503,2
#WL3;w1449,-1420,-6297,40;w1449,-1428,-6401,40;w1449,-1561,-6376,40;w1449,-1709,-6475,40;c4145,3;m411
w1449,-1557,-6274,;c4285,1;qo4285
#LL3;w1449,-1797,-6396,40;s542;qo4289
#l;#LL4;w1449,-1792,-6415,0;w1449,-1755,-6404,50;w1449,-1847,-6370,25;w1449,-1902,-6352,20;w1449,-2009,-6389,20;w1449,-2039,-6382,20;w1449,-2006,-6321,20;w1449,-2002,-6294,20;w1449,-1895,-6327,20;w1449,-1874,-6379,20;w1449,-1831,-6370,20;w1449,-1792,-6415,20;c4289,2;m1484;c4289,3;m1485;c4289,1;m1486
#WL5;c3882,1;c4503,1;m1487;m1488;m1489
#l;w1449,-1598,-6874,0;w1449,-1598,-6874,60;w1449,-1849,-6726,60;w1449,-1990,-6559,60;w1449,-2101,-6731,60;w1449,-2212,-6943,60;w1449,-2279,-7136,60;w1449,-2212,-6943,60;w1449,-2034,-6904,60;w1449,-1931,-6845,60;w1449,-1687,-6939,60;c4145,4;m409;c4145,1;m410;c4145,3;m411
w1449,-2003,-6868,;c3881,1
w1449,-2325,-7199,;c4287,1;qo4287
w1449,-2424,-7197,;U11568;U11569;U11570;c4292,1;m1490
?DRUID;w1449,-2117,-7840,;t4289;t4292;a4301;a9052<DRUID;n399;DST
#LL5;w1449,-2117,-7840,;t4289;t4292;a4301;n399
?DRUID;#WL6;c9052,2;DST
?DRUID;#WL7;w1449,-1338,-7867,0;c4496,1;c9052,1<DRUID;m400;m401;m402;m403;m404;m405;DST
#WL7;w1449,-1338,-7867,0;c4496,1;m400;m401;m402;m403;m404;m405
w1449,-1315,-7982,15;qo3883
#W+;w1449,-1296,-8012,15;w1449,-1286,-8051,12
#LL7;w1449,-1268,-8071,;U11132;c3883,1
?DRUID;#l;w1449,-1381,-7826,0;w1449,-1296,-8010,40;w1449,-1330,-7929,50;w1449,-1268,-7852,70;w1449,-1227,-7979,70;w1449,-1294,-7997,70;w1449,-1405,-8046,70;w1449,-1466,-7894,70;w1449,-1381,-7826,70;c4496,1;c9052,1<DRUID;m400;m401;m402;m403;m404;m405;DST
#l;w1449,-1381,-7826,0;w1449,-1296,-8010,40;w1449,-1330,-7929,50;w1449,-1268,-7852,70;w1449,-1227,-7979,70;w1449,-1294,-7997,70;w1449,-1405,-8046,70;w1449,-1466,-7894,70;w1449,-1381,-7826,70;c4496,1;m400;m401;m402;m403;m404;m405
#W+;w1449,-1099,-8227,0;c4503,2
#l;#LL6;w1449,-1080,-8246,0;w1449,-1546,-8142,40;w1449,-1576,-8251,40;w1449,-1331,-8132,40;w1449,-1339,-8182,40;w1449,-1058,-8068,40;w1449,-1080,-8246,40;c4501,1;m1491
?DRUID;#W+;c9052,2;DST
?DRUID;w1449,-2117,-7840,;t9052;n399;DST
#WL8;c4145,2;m412
#WL8;c3882,1;c4503,1;m1487;m1488;m1489
w1449,-890,-7596,;c3881,2
w1449,-350,-7427,;c4288,1
#WL8;w1449,-242,-7433,80;w1449,-827,-6842,0;c4501,2;c4503,2;m1492
w1449,-611,-7211,;a974;n1493
#LL8;w1449,-1209,-7128,;s537;qo974
#WL9;w1449,-1209,-7128,10;w1449,-1232,-7158,10;w1449,-1250,-7202,10;w1449,-1265,-7195,20
#W+;c4502,1;m1494;m1495;m1496
#LL9;w1449,-1302,-7094,;U12472;c974,1
#o;#WL10;c4145,2;m412
#o;#WL10;c3882,1;c4503,1;m1487;m1488;m1489
#o;#WL10;c4501,2;c4503,2;m1492
#LL10;w1449,-611,-7211,;t974;a980;n1493
#WL11;c3882,1;c4503,1;m1487;m1488;m1489
#W+;c4501,2;c4503,2;m1492
#l;w1449,-620,-6736,0;w1449,-620,-6736,60;w1449,-972,-6738,60;w1449,-1003,-6941,60;w1449,-986,-7039,60;w1449,-922,-7236,60;w1449,-553,-7031,60;c4145,2;m412
#l;#LL11;w1449,-606,-7437,0;w1449,-821,-7590,60;w1449,-976,-7516,60;w1449,-1013,-7368,60;w1449,-969,-7230,60;w1449,-932,-7037,60;w1449,-865,-6869,60;w1449,-673,-6815,60;w1449,-488,-6884,60;w1449,-429,-7087,60;w1449,-458,-7402,60;w1449,-606,-7644,60;w1449,-887,-7792,60;w1449,-976,-7624,60;w1449,-680,-7526,60;w1449,-606,-7437,60;c4501,2;c4503,2;m1492
#l;w1449,-976,-7516,0;w1449,-821,-7590,60;w1449,-976,-7516,60;w1449,-1013,-7368,60;w1449,-969,-7230,60;w1449,-932,-7037,60;w1449,-865,-6869,60;w1449,-673,-6815,60;w1449,-488,-6884,60;w1449,-429,-7087,60;w1449,-458,-7402,60;w1449,-606,-7644,60;w1449,-887,-7792,60;w1449,-976,-7624,60;w1449,-680,-7526,60;w1449,-606,-7437,60;c3882,1;c4503,1;m1487;m1488;m1489
#l;w1449,-1195,-7279,0;w1449,-1195,-7279,50;w1449,-1309,-7296,50;w1449,-1398,-7304,50;w1449,-1361,-7239,50;w1449,-1431,-7210,50;w1449,-1413,-7084,50;w1449,-1372,-7109,50;w1449,-1328,-7143,50;w1449,-1365,-7185,50;w1449,-1328,-7143,50;w1449,-1298,-7133,50;w1449,-1235,-7222,50;c4502,1;m1494;m1495;m1496
#W+;w1449,-1406,-7225,30
w1449,-1387,-7196,;t4492;a4491;a1;n1497
w1449,-1081,-6176,;U11804;c4491,1;n1497
w1449,-1080,-6176,;t4501;n1482
t3883;n1480;w1449,-1091,-6145,;t3881;n1378;w1449,-1093,-6143,
w1449,-1064,-6121,30;w1449,-1017,-6031,;t4288;t4287;t4285;a4321;t4321;n1379
w1449,-1076,-6150,;t3882;n1481
w1449,-1080,-6176,;t4491;n1482
w1449,-1103,-6252,;t4503;n1483
w1449,-1151,-6182,;t4145;a4147;n408
w1449,-1182,-6298,;a4243;n1498
w1449,-1983,-6292,;c4301,1;m1500
w1449,-1970,-6380,;t4243;n1499
w1449,-1970,-6380,;a4244;t4244;a4245;a1;n1499;i10561,1
#o;w1449,-1970,-6380,;a4245;a1;n1499;qd4244
w1449,-1182,-6298,;c4245,1;qo4245
w1449,-1182,-6298,;t4245;n1498;qc4245
#LL2;w1449,-2117,-7840,;t4301;n399
?DRUID;w1449,-2117,-7840,;a9051;n399;qd9052;DST
?DRUID;c9051,1;U22432;m406;m407;m1501;qd9052;DST
?DRUID;w1449,-2117,-7840,;t9051;n399;qc9051;DST
?DRUID;w1449,-2117,-7840,;a9053;n399;qd9051;DST
#l;w1449,-1351,-7643,0;w1449,-1191,-7505,70;w1449,-1289,-7556,70;w1449,-1351,-7643,70;w1449,-1538,-7681,70;w1449,-1607,-7534,70;w1449,-1642,-7393,70;w1449,-1629,-7266,70;w1449,-1610,-7072,70;o11018,25,
#W+;w1446,-2086,-8478,;z1446
w1446,-3856,-7987,;a3446;a3447;n398;qd3444;DST
w1446,-4841,-6903,;a3528;n326;qd4787;DST
#W+;w1446,-2143,-8590,;k
#LL12;w1446,-3731,-7117,;t4496;n1311
w1446,-3779,-7048,;F1198;n779;Z1444,
w1444,147,-4397,;t4120;n520
#W+;w1444,1557,-4509,20
w1444,1591,-4477,;z1414
w1444,1914,-4675,60;w1444,2306,-3551,;o11141,1,3909;n1502;qo3909
#W+;w1444,2340,-2856,;U11141;n1503;qo3909
w1444,2342,-2839,-1;w1444,2348,-2840,-1;o11242,1,3909;U11141;qo3909
w1444,2306,-3551,;a4041;t4041;c3909,1;n1502;qo3909
?!MAGE;#W+;h;U6948;b378;S378,0
?!MAGE;w1413,-1881,-2384,;f22;n644;Z1456,
?MAGE;Z1456,
?MAGE;w1456,254,-996,;r10199;n883;x{54,0,1
?MAGE;#o;w1456,254,-996,;r10157;n883;x{56,0,1
#LL13;#WL14;w1456,83,-1253,70;w1456,-34,-1282,30;w1456,-64,-1198,70;w1456,83,-1253,0;a1000;a5095;m1504
w1456,39,-1300,;a3762;n238
?HUNTER;w1456,-100,-1454,;r14290;n591;x{54,0,1
?HUNTER;#o;w1456,-100,-1454,;r14305;n591;x{56,0,1
?HUNTER;w1456,-48,-1434,;r24631;n592;x{54,0,1
?WARRIOR;w1456,-84,-1445,;r11605;n593;x{54,0,1
?WARRIOR;#o;w1456,-84,-1445,;r20662;n593;x{56,0,1
?SHAMAN;w1456,278,-997,;r10408;n600;x{54,0,1
?SHAMAN;#o;w1456,278,-997,;r10432;n600;x{56,0,1
?PRIEST;w1456,260,-1007,;r10900;n882;x{54,0,1
?PRIEST;#o;w1456,260,-1007,;r10929;n882;x{56,0,1
?PALADIN;w1456,254,-950,;r10329;n599;x{54,0,1
?PALADIN;#o;w1456,254,-950,;r10301;n599;x{56,0,1
?DRUID;w1456,-281,-1039,;r9857;n595;x{54,0,1
?DRUID;#o;w1456,-281,-1039,;r22829;n1505;x{56,0,1
#o;#LL14
#l;w1456,83,-1253,70;w1456,-34,-1282,30;w1456,-64,-1198,70;w1456,83,-1253,0;a1000;a5095;m1504
w1456,-303,-1049,;t1000;a1123;t3762;a3761;n202
w1456,-290,-1004,;t3761;n1506
w1456,-302,-1050,;a3782;n202
w1456,-216,-1064,;t3518;n767;qo3518
w1456,-216,-1064,;a3562;n767;qd3518
w1456,-224,-1085,;t3782;n234
?ROGUE;#o;w1456,104,-1308,;r11294;n589;x{54,0,1
?ROGUE;w1456,104,-1308,;r11300;n589;x{56,0,1
w1456,26,-1197,;f80;n604;Z1456,1]] },
    { "F", "55-56 Felwood/Winterspring", 55, 56, "56-58 Western PL/Eastern PL", "", [[
#s;#WL1;s1417;DST
w1413,-3710,-1002,;t4502;t4147;n413
w1413,-3710,-1002,;a4146;n413;qd4147;DST
w1413,-4045,-1347,;t5158;n782
w1413,-4045,-1347,;a5159;n782
#o;#WL1;a1446;DST
#W+;w1413,-3836,-999,;z1434;Z1434,;DST
w1434,504,-14449,;f56;n790;Z1435,;DST
w1435,-3322,-10459,;a1445;qd1444;DST
?WARRIOR;w1435,-3009,-10632,;a8425;n420;qd8424;DST
w1415,-3828,-10434,;s1477;DST
#W+;c1445,1;qo1445;DST
#LL1;w1415,-3828,-10434,40;w1415,-3874,-10260,20;w1415,-4004,-10335,20;w1415,-4043,-10375,15;w1415,-4085,-10269,20;w1415,-3979,-10215,15;w1415,-3997,-10169,;s1477;DST
#s;c1445,1;qo1445;DST
#s;c4146,1;qo4146;DST
?DRUID;#WL2;c9053,1;m1507;qo9053;DST
#W+;t3446;qo3446;DST
t3447;qo3447;DST
#LL2;t3446;qo3446;DST
?DRUID;c9053,1;m1507;qo9053;DST
?WARRIOR/WARLOCK;c8425,1<WARRIOR;m1508;c8425,2<WARRIOR;m1509;c8425,3<WARRIOR;m1510;c8422,1<WARLOCK;m1508;c8422,2<WARLOCK;m1509;c8422,3<WARLOCK;m1510;qo8425<WARRIOR;qo8422<WARLOCK;DST
o10663,1,3528;c3528,1;U10465;U10663;m1511;qo3528;DST
c1446,1;m1512;qo1446;DST
?HUNTER/MAGE/PRIEST;c8232,1<HUNTER;c8253,1<MAGE;c8257,1<PRIEST;m1513;qo8232<HUNTER;qo8253<MAGE;qo8257<PRIEST;DST
o10454,1,3373;a3373;m1514;DST
t3373;qo3373;DST
z1435;DST
w1435,-3322,-10459,;t1445;qc1445;DST
?WARRIOR;w1435,-3009,-10632,;t8425;n420;qc842;DST
?!MAGE;h;s378;U6948;b378;DST
?MAGE;Z1456,;DST
?MAGE;#WL3;w1456,26,-1197,;F1479;n604;Z1456,1;DST
?MAGE;#o;#WL3;w1413,-1881,-2384,;F1479;n644;S378,1;qc4146;DST
#LL3;w1449,-1151,-6182,;t4146;n408;qc4146;DST
?DRUID;#W+;w1413,-1881,-2384,;F1479;n644;S378,1;qc9053;DST
?DRUID;w1449,-2117,-7840,;t9053;n399;qc9053;DST
?MAGE;#o;w1456,26,-1197,;F1157;n604;Z1456,1;qc3528;DST
#o;w1413,-1881,-2384,;F1157;n644;S378,1;qc3528;DST
#W+;w1449,-1140,-6110,;F1157;n1381;S541,1;qc3528;DST
w1446,-4841,-6903,;t3528;n326;qc3528;DST
#o;X3447;DST
#o;X3528;DST
#o;X4146;DST
#o;X1445;DST
?MAGE;#o;#WL4;w1456,26,-1197,;F1436;n604;Z1456,1;DST
#o;#WL4;w1449,-1140,-6110,;F1436;n1381;S541,1;DST
#WL4;w1446,-3779,-7048,;F1436;n779;Z1446,1;DST
#o;#WL4;w1413,-1881,-2384,;F1436;n644;S378,1;DST
#WL4;w1413,-3769,-898,;F1436;n653;Z1447,;D!ST
w1447,-4418,3604,;t3562;n1439
w1447,-4418,3604,;t3563;n1439
#LL4;w1447,-4418,3604,;a3542;n1439
?HUNTER;w1447,-5427,3901,;t8232;n381;qc8232;DST
?MAGE;#W+;w1447,-4703,3648,;t3503;n371;qc8253<MAGE;DST
?MAGE;w1447,-4760,3982,;t8253<MAGE;n372;DST;qc8253<MAGE
?MAGE;#W+;w1447,-4619,3777,;t3421;n373;DST;qd8253
#WL5;w1447,-4393,3661,;F1455;n1437;Z1448,
w1448,-331,5128,;a4506;n1454
#LL5;w1448,-359,5109,;a4521;n1515
?WARLOCK;w1448,-746,5409,;t8422;n391;qc8422;DST
#W+;o11515,6,5882;i11511,1
#W+;s2479
w1448,-1302,3986,;t5159;a5165;n425
?PRIEST;w1448,-1303,3986,;t8257;n425;qc8257
w1448,-1038,3952,;o11515,6,5887;t5887;n1448;Z1448,1;m1457;m1458;m1459
#W+;w1448,-1567,6733,0;w1448,-1266,6600,0;w1448,-2000,6267,0;w1448,-666,5433,0;w1448,-666,4967,0;w1448,-1133,4233,0;w1448,-1000,3867,0;w1448,-1400,3767,0;i11516,2
w1448,-429,4565,70;w1448,-221,4580,;U12565;qo4506
#o;#W+;w1448,-1567,6733,0;w1448,-1266,6600,0;w1448,-2000,6267,0;w1448,-666,5433,0;w1448,-666,4967,0;w1448,-1133,4233,0;w1448,-1000,3867,0;w1448,-1400,3767,0;i11516,2
#LL6;w1448,-392,4896,;s1770
#W+;c5165,1;w1448,-444,4975,;c5165,4;w1448,-456,5018,;c5165,3;w1448,-470,5092,;c5165,2;w1448,-525,5114,
w1448,-444,4975,;o13140,1,5202;a5202;U13140;m1516;m1517;m1518;m1519
#LL7;w1448,-440,5007,;t5202;a5203;a1;n1520
#W+;c5165,1;w1448,-444,4975,;c5165,4;w1448,-456,5018,;c5165,3;w1448,-470,5092,;c5165,2;w1448,-525,5114,
w1448,-396,4871,;c5203,1;n1521
c5165,1;w1448,-444,4975,;c5165,4;w1448,-456,5018,;c5165,3;w1448,-470,5092,;c5165,2;w1448,-525,5114,
#W+;w1448,-507,5223,40;w1448,-397,5213,40;w1448,-346,5135,;s1997
#W+;c4506,1;n1522
w1448,-325,5128,;t4506;n1454
#W+;w1448,-2079,6823,70
w1448,-2079,6823,;a8461;n1468
#W+;w1448,-1962,6824,0;c8461,1;m1523;c8461,2;m1524;c8461,3;m1525
w1448,-1820,6907,;t5084;a5085
#LL8;w1448,-1992,6635,0;w1448,-1904,6856,50;w1448,-1962,6812,50;w1448,-1955,6731,50;w1448,-1992,6635,50;c8461,1;m1523;c8461,2;m1524;c8461,3;m1525
w1448,-2079,6819,;t8461;a8465;n1468
#W+;w1448,-2105,6831,40;w1448,-2077,7013,40;w1448,-2176,7020,40;w1448,-2282,6919,40;w1448,-2310,6889,;z1452
w1452,-2286,6900,;t8465;a8464;n1526
w1452,-2539,6399,;t980;a4842;t5085;a5086;n1469
qc3909;w1452,-2537,6396,;t3909;n1469
qd3909;w1452,-2537,6396,;a3912;n1469
#WL9;c4521,2;m1527
w1452,-4673,6695,;B1528;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;b2255;qa3783,5054,4521
#LL9;w1452,-4639,6753,;a3783;n1530
#LL10;w1452,-4714,6717,;a5054;n1531
#l;w1452,-4178,6767,0;w1452,-3686,6790,0;w1452,-3048,6726,0;w1452,-3522,6524,0;w1452,-4178,6767,80;w1452,-3734,6896,80;w1452,-3686,6790,80;w1452,-3468,6748,80;w1452,-3315,6757,80;w1452,-3048,6726,80;w1452,-2949,6586,80;w1452,-3522,6524,80;c4521,2;m1527
#WL11;c3783,1;m1532;m1533;m1534;m1535
#W+;w1452,-4624,7122,0;w1452,-4480,6900,0;c4521,1;m1536
#l;w1452,-4818,7253,0;w1452,-4337,7003,70;w1452,-4612,6970,70;w1452,-4758,7074,70;w1452,-4749,7204,70;w1452,-4818,7253,70;w1452,-4907,7398,70;c5054,1;m1537
#l;#LL11;w1452,-4618,7125,0;w1452,-4618,7125,50;w1452,-4493,7236,70;w1452,-4297,7216,70;w1452,-4291,7102,70;w1452,-4229,7011,70;c4521,1;m1536
#l;w1452,-5038,6560,0;w1452,-5038,6560,50;w1452,-4925,6631,50;w1452,-4996,6470,50;w1452,-5017,6365,50;w1452,-5116,6375,50;w1452,-5116,6460,50;w1452,-5088,6498,50;w1452,-5116,6550,50;w1452,-5173,6569,50;w1452,-5216,6578,50;w1452,-5251,6640,50;w1452,-5272,6555,50;w1452,-5294,6545,50;w1452,-5308,6602,50;w1452,-5379,6602,50;w1452,-5414,6649,50;w1452,-5322,6720,50;w1452,-5414,6649,50;w1452,-5379,6602,50;w1452,-5308,6602,50;w1452,-5251,6640,50;w1452,-5216,6578,50;w1452,-5173,6569,50;c3783,1;m1532;m1533;m1534
?SHAMAN;h;U6948;b2255;S2255,0
?SHAMAN;w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;S2255,1
w1452,-4714,6717,;t5054;a5055;n1531;qc5054
#o;w1452,-4714,6717,;a5055;n1531;qd5054
?HUNTER;w1452,-4712,6721,;a969;n1538
w1452,-4639,6753,;t3783;n1530
?!SHAMAN;w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;S2255,1
#W+;w1452,-4610,6815,;F1455;n1478;Z1448,
w1448,-354,5109,;t4521;a4741;n1515
#W+;w1448,-339,5064,;F1157;n1456;Z1446,;qo3912
#W+;qo3912;w1446,-3944,-7192,;U11243
qo3912;w1446,-3940,-6948,;t3912;a3913;n1539
qd3912;w1446,-3932,-7212,;t3913;a3914
#o;qd3913
qd3912;w1446,-3779,-7048,;F1479;n779;Z1446,1
qd3912;w1449,-1119,-6166,;t3914;a3941;n1377
qd3912;w1449,-1018,-6033,;t3941;a3942;n1379
?DRUID;#WL12;Z1450,
?DRUID;#o;w1450,-2594,7867,;r9857;n684;x{54,0,1
?DRUID;#LL12;w1450,-2594,7867,;r22829;n684;x{56,0,1
h;U6948;Z1452,;b2255
w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;S2255,1
#l;w1452,-4491,5528,0;w1452,-4200,6356,0;w1452,-4335,6053,0;w1452,-4612,5902,0;w1452,-4747,5745,0;w1452,-4200,6356,60;w1452,-4335,6053,60;w1452,-4612,5902,60;w1452,-4747,5745,60;w1452,-4491,5528,60;c5055,1;m1540;qo5055
#W+;w1452,-4932,5704,0;c4741,1;m1541
w1452,-4583,5062,;c4842,1
?HUNTER;w1452,-4607,5442,;c969,1
#l;w1452,-4929,5566,0;w1452,-4824,5729,70;w1452,-4932,5704,70;w1452,-4953,5643,70;w1452,-4929,5566,70;c4741,1;m1541
#WL13;k
?HUNTER;w1452,-4712,6721,;t969;n1538;qc969
w1452,-4714,6717,;t5055;n1531;qc5055
a6029;a6030;n1542;w1452,-4672,6689,;a5601;w1452,-4668,6688,;n1543
#LL13;w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;qc5055,4741,4842
#W+;w1452,-4610,6815,;F1455;n1478;Z1448,
w1448,-359,5109,;t4741;a4721;n1515
#W+;w1448,-1567,6733,0;w1448,-1266,6600,0;w1448,-2000,6267,0;w1448,-666,5433,0;w1448,-666,4967,0;w1448,-1133,4233,0;w1448,-1000,3867,0;w1448,-1400,3767,0;i11516,2
w1448,-1302,3986,;t5165;a5242;n425
w1448,-1308,3990,;t5203;a5204;n1544
qd3941;w1448,-1311,4009,;t3942;a4084;n1545
#W+;qo4084;c4084,1;m1546;m1547;m1548;m1549
#WL14;w1448,-392,4896,;s1770
w1448,-393,4882,30;w1448,-561,5198,;c5204,1;m1550
w1448,-572,5201,;t5204;a5385;n1551;qd5203
#LL14;w1448,-595,5339,;c5242,1;m1552;c5242,2;m1553;c5242,3;m1554
?skip;#W+;w1448,-585,5340,;w1448,-1209,5954,30
w1448,-395,4882,15;qc5242
#WL15;qo4084;c4084,1;m1546;m1547;m1548;m1549
#l;w1448,-1220,6087,0;w1448,-1283,6224,50;w1448,-1201,6237,50;w1448,-1168,6183,50;w1448,-1220,6087,50;c5086,1;m1555
#l;#LL15;w1448,-1210,5983,0;w1448,-1026,6190,60;w1448,-1187,6374,60;w1448,-1406,6351,60;w1448,-1348,6183,60;w1448,-1210,5983,60;c4084,2;m1556;m1557
#l;w1448,-1996,6399,0;w1448,-1449,6058,90;w1448,-1695,6450,90;w1448,-1996,6399,90;c4084,1;qo4084;m1546;m1547;m1548;m1549
#o;t8467;i21377,}5;n1468
#W+;w1448,-2121,7026,20;w1448,-2183,7019,20;w1448,-2258,6967,20;w1448,-2264,6937,20;z1452
w1448,-2123,7000,20;w1448,-2116,7081,;U20741;a8470;t8470;i20741,1;n1558
w1448,-2136,7026,;a6031;t6031;i14047,30;n1559
#W+;w1448,-2105,6831,40;w1448,-2077,7013,40;w1448,-2176,7020,40;w1448,-2282,6919,40;w1448,-2310,6889,;z1452
w1452,-2539,6394,;t4842;t5086;a5087;n1469
#l;w1452,-2305,6896,0;w1452,-2305,6896,40;w1452,-2455,6518,40;w1452,-3111,6579,40;w1452,-3711,6676,40;w1452,-4114,6918,40;w1452,-4156,7067,40;w1452,-4385,7206,40;w1452,-4717,7445,40;w1452,-4748,7325,40;w1452,-4887,7016,40;w1452,-5014,6940,40;w1452,-5142,6756,40;c5087,1;m1560;Z1448,
w1448,-1820,6907,;c5087,1;m1560
w1452,-2539,6394,;t5087;a5121;n1469
?!MAGE;#W+;k
?!MAGE;w1452,-4610,6815,;F1455;n1478;Z1448,
?MAGE;#W+;Z1454,
?MAGE;w1454,-4314,1676,;F1562;n587;Z1440,;Z1447,
?MAGE;#W+;w1440,-1517,3592,;z1448
w1448,-1304,3984,;t5242;n425;qc5242
w1448,-1311,3990,;t5385;n1544;qd5204
qd3912;w1448,-1311,4009,;t4084;a4005;n1545
?!MAGE;h;U6948;b2255;S255,0;H}0
?!MAGE;w1452,-4610,6815,;f23;n1478;Z1452,1
?!MAGE;#W+;s431;H{0;Z1452,
?!MAGE;w1440,-2520,2306,;f23;n699;H{0;Z1452,;Z1454,
?PRIEST;w1454,-4180,1453,;r10929;n378;x{56,0,1
?PRIEST;#o;w1454,-4180,1453,;r10947;n378;x{58,0,1
?SHAMAN;w1454,-4225,1933,;r10432;n796;x{56,0,1
?SHAMAN;#o;w1454,-4225,1933,;r10473;n796;x{58,0,1
?WARRIOR;w1454,-4801,1981,;r20662;n798;x{56,0,1
?WARRIOR;#o;w1454,-4801,1981,;r11597;n798;x{58,0,1
?WARLOCK;w1454,-4363,1835,;r11689;n387;x{56,0,1
?WARLOCK;#o;w1454,-4363,1835,;r11713;n387;x{58,0,1
?WARLOCK;w1454,-4348,1836,;V;n726;Z1454,1
?ROGUE;w1454,-4296,1763,;r11300;n725;x{56,0,1
?ROGUE;#o;w1454,-4296,1763,;r11305;n725;x{58,0,1
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
?HUNTER;w1454,-4607,2101,;r14305;n383;x{56,0,1
?HUNTER;#o;w1454,-4607,2101,;r14322;n383;x{58,0,1;w1454,-4376,1628,;n685;qd2641<!MAGE
?MAGE;Z1458,
?MAGE;w1458,56,1814,;r10157;n863;x{56,0,1
?MAGE;#o;w1458,56,1814,;r10054;n863;x{58,0,1
?MAGE;w1458,79,1777,;o17031,2,;n534
?!MAGE;#W+;z1411;Z1411,
?!MAGE;w1411,-4649,1322,40;z1420;Z1420,]] },
    { "F", "56-58 Western PL/Eastern PL", 56, 58, "58-59 Winterspring/Silithus I", "", [[
?MAGE;#WL1;w1420,235,1884,;z1420;Z1458,1
#W+;s152
w1420,-724,1761,;t5095;a5096;n1563
w1422,-725,1756,;o12814,1,5096
w1420,-726,1775,;t6029;t5405;n1564;i12846,{1
#o;w1420,-726,1775,;t5405;n1564
#LL1;w1420,-731,1658,;a5901;n1565
#W+;i12846,1;U12846
w1422,-1325,1882,;U12807;c5096,1
w1420,-724,1761,;t5096;a5098;a5228;n1563
w1420,-719,1671,;t5228;a5229;n1566
w1422,-1179,1728,;c5229,1;m1567
w1422,-1183,1738,;t5229;a5230
w1422,-1235,1817,;a5021;n1568
#LL2;w1422,-1252,1781,;t5021;a5023
#W+;s152
w1420,-719,1671,;t5230;a5231;n1566
w1422,-1401,1473,;U12815;c5098,2
w1422,-1563,1867,;c5231,1;m1569
w1422,-1570,1876,;t5231;a5232
w1422,-1639,1916,;t5058
w1422,-1625,1905,;o12738,1,;m1570
#W+;w1422,-1656,1942,;t5059
w1422,-1656,1942,;o12739,1,5060;m1571
w1422,-1622,1942,;t5060
#LL3;w1422,-1310,1317,;U12815;c5098,1
w1422,-1280,1453,;a4971;n1572
w1422,-1486,1559,;U12815;c5098,3
w1422,-1553,1552,;U12627;c4971,1;m1573
w1422,-1593,1327,;U12815;c5098,4
#W+;w1422,-2388,893,0;w1422,-2388,893,40;w1425,-2434,769,30;w1425,-2513,669,30;w1425,-2496,613,30;w1425,-2516,525,30;w1425,-2494,476,30;w1425,-2526,319,60;DST
w1425,-2874,-464,;t1446;n419;qc1446;DST
#o;X1446;DST
#W+;w1425,-2526,319,0;w1425,-2526,319,60;w1425,-2494,476,30;w1425,-2516,525,30;w1425,-2496,613,30;w1425,-2513,669,30;w1425,-2434,769,30;w1422,-2388,893,40;Z1422,;qd1446;DST
#W+;s152
w1420,-719,1671,;t5232;a5233;n1566
w1420,-724,1761,;t5098;a838;n1563
w1420,-730,1752,;t838;a964;n1574
w1422,-1280,1453,;t4971;a4972;n1572
#W+;c4972,1;qo4972
#l;#LL4;w1422,-1579,1360,0;w1422,-1579,1360,50;w1422,-1544,1297,50;w1422,-1415,1320,50;w1422,-1372,1268,50;w1422,-1252,1331,50;w1422,-1252,1412,50;w1422,-1321,1463,50;w1422,-1415,1360,50;w1422,-1450,1521,50;w1422,-1553,1480,50;c964,1;m1575;m1576;m1577;m1578;m1579;m1580
#l;w1422,-1321,1460,0;w1422,-1321,1460,30;w1422,-1256,1414,30;w1422,-1359,1366,30;w1422,-1424,1248,30;w1422,-1458,1263,30;w1422,-1523,1254,30;w1422,-1583,1274,30;w1422,-1510,1346,30;w1422,-1428,1403,30;w1422,-1342,1440,30;c4972,1;qo4972
w1422,-1280,1453,;t4972;n1572;qc4972
w1422,-1865,1476,;c5233,1;m1581
w1422,-1862,1483,;t5233;a5234
#LL5;w1422,-1894,1513,;a4984;n1582
#WL6;c4984,1;m1583
w1422,-1816,2562,;a6004;n1584
#W+;w1422,-1752,2188,70;w1422,-1884,2310,70;w1422,-1752,2188,70;c6004,3;m1585;c6004,4;m1586
w1422,-1809,2102,70;w1422,-1339,1867,70;w1422,-1619,1889,0;w1422,-1809,2102,;c6004,1;m1587;c6004,2;m1588
w1422,-1752,2188,70;w1422,-1884,2310,70;w1422,-1752,2188,;c6004,3;m1585;c6004,4;m1586
w1422,-1816,2562,;t6004;a6023;n1584
w1422,-2070,2332,;c6023,1;m1589
w1422,-1933,2687,;c6023,2;m1590
#LL6;w1422,-1816,2562,;t6023;n1584
#l;w1422,-1596,2231,0;w1422,-1596,2231,70;w1422,-1553,2037,70;w1422,-1450,1796,70;w1422,-1561,1670,70;w1422,-1802,1601,70;w1422,-1776,1842,70;w1422,-1733,2031,70;w1422,-1639,2123,70;c4984,1;m1583
w1422,-1894,1513,;t4984;a4985;n1582
#l;w1422,-1995,1553,0;w1422,-1995,1553,90;w1422,-2170,1649,90;w1422,-2139,1865,90;w1422,-2515,2041,90;c4985,1;m1591
#W+;w1423,-2479,2675,50
w1423,-2479,2675,;a5542;a5543;a5544;n519
#WL7;c5544,1;m1592;m1593;m1594
#WL8;c5543,1;m1595;c5542,1;m1596
w1423,-3213,1871,;a6022;a6042;n489
w1423,-3597,1456,;t5601;a5149;n1597
w1423,-3660,1419,;o12886,1,5149;m1598
w1423,-3720,1412,;o12887,1,5149;m1598
w1423,-3721,1471,;o12888,1,5149;m1598
w1423,-3597,1456,;U12886;c5149,1
#LL8;w1423,-3597,1456,;t5149;a5152;a5241;n1597
#l;w1423,-3508,1678,0;w1423,-3737,1662,70;w1423,-3852,1671,70;w1423,-3887,1865,70;w1423,-3592,2012,70;w1423,-3364,1989,70;w1423,-2948,2042,70;w1423,-2891,1812,70;w1423,-3151,1979,70;w1423,-3393,1939,70;w1423,-3508,1678,70;c5543,1;m1595;c5542,1;m1596
#W+;c5542,2;m1599;c6042,1;m496
#WL9;s2264
#W+;o15447,7,;m490;m491;m492;m493;m494;m495
#l;#LL9;w1423,-4438,1988,0;w1423,-4438,1988,25;w1423,-4523,1952,25;w1423,-4547,2009,25;w1423,-4562,2086,25;w1423,-4485,2086,25;w1423,-4430,2055,25;U15454;c6022,1
#l;w1423,-5202,2002,0;w1423,-3971,2114,70;w1423,-4091,2213,70;w1423,-4131,2389,70;w1423,-4324,2388,70;w1423,-4565,2202,70;w1423,-4708,1989,70;w1423,-4893,1916,70;w1423,-5011,1839,70;w1423,-5202,2002,70;c5542,2;m1599;c6042,1;m496
#WL10;s2268
t6030;n504;w1423,-5338,2256,;t5241;a5211;n1600;w1423,-5341,2257,
w1423,-5267,2151,;a6021;a5281;n503
#LL10;w1423,-5291,2328,;p68;n1601
#s;#WL11;w1423,-5170,2561,0;w1423,-4790,2750,0;w1423,-3210,2830,0;c5211,1;m1602
#l;#LL7;w1423,-4167,2770,0;w1423,-4885,2495,70;w1423,-4911,2677,70;w1423,-4908,2807,70;w1423,-4780,2912,70;w1423,-4612,2904,70;w1423,-4135,3065,70;w1423,-4167,2770,70;c6042,2;m497;c5542,3;m1603
#l;w1423,-4780,2912,0;w1423,-4885,2495,70;w1423,-4911,2677,70;w1423,-4908,2807,70;w1423,-4780,2912,70;w1423,-4612,2904,70;w1423,-4135,3065,70;w1423,-4167,2770,70;c5544,1;m1592;m1593;m1594
#W+;s2277
#l;w1423,-3842,2916,0;w1423,-3733,3255,50;w1423,-3536,3163,50;w1423,-3373,3155,50;w1423,-3215,3185,50;w1423,-3122,3190,50;w1423,-3004,3179,50;w1423,-2994,3028,50;w1423,-3105,2963,50;w1423,-3210,2830,50;w1423,-3329,2919,50;w1423,-3536,2889,50;w1423,-3842,2916,50;c5901,1
t5281;n507;w1423,-2745,2929,;a6164;n1604;w1423,-2744,2935,
w1423,-2860,2998,;c6164,1
w1423,-2744,2935,;t6164;n1604
#LL12;w1423,-2744,2935,;V
#W+;w1423,-2479,2675,80;w1423,-3253,2682,0;w1423,-2819,2716,0;w1423,-3253,2682,40;w1423,-3131,2742,40;w1423,-3088,2708,40;w1423,-3029,2758,40;w1423,-2943,2691,40;w1423,-2910,2747,40;w1423,-2819,2716,40;w1423,-2611,2567,40;U8529;qd2641
w1423,-2479,2675,;t5542;t5543;t5544;a5742;n519
w1423,-2479,2675,;c5742,1;t5742;a5781;n519
w1423,-3213,1871,;a6133;t6022;t6042;n489
w1423,-3282,1560,;c5781,1;m1605;m1606
w1423,-3246,1608,;c6021,1;m1607
w1423,-3241,1600,;a6024
w1423,-2479,2675,;t5781;a5845;n519;qc5781
#o;w1423,-2479,2675,;a5845;n519;qd5781
#WL13;z1422
w1422,-1894,1513,;t4985;a4987;n1582
#LL13;w1422,-1696,1115,;t5152;a5153;n1608
w1422,-1720,1166,;c5153,1
w1422,-1280,1453,;t5153;a5154;n1572
w1422,-1450,1371,;c5154,1
w1422,-1280,1453,;t5154;a5210;n1572
#WL14;s152
w1420,-730,1752,;t964;n1574
w1420,-719,1671,;t5234;a5235;n1566
#LL14;w1420,-730,1658,;t5901;a5902;n1565
#o;qd5901
?!MAGE;#WL15;w1420,241,1878,20;z1458;Z1458,
?MAGE;w1458,56,1814,;r10157;n863;x{56,0,1
?MAGE;#o;w1458,56,1814,;r10054;n863;x{58,0,1
?MAGE;w1458,79,1777,;o17031,2,;n534;Z1458,1
?WARLOCK;w1458,20,1776,;r11689;n585;x{56,0,1
?WARLOCK;#o;w1458,20,1776,;r11713;n585;x{58,0,1
?WARLOCK;w1458,51,1775,;R;n1609
?PRIEST;w1458,417,1757,;r10929;n864;x{56,0,1
?PRIEST;#o;w1458,417,1757,;r10947;n864;x{58,0,1
?WARRIOR;w1458,410,1776,;r20662;n582;x{56,0,1
?WARRIOR;#o;w1458,410,1776,;r11597;n582;x{58,0,1
?ROGUE;w1458,69,1417,;r11300;n584;x{56,0,1
?ROGUE;#o;w1458,69,1417,;r11305;n584;x{58,0,1
w1458,204,1602,;t5023;a5049;n1610
w1458,225,1595,;t5049;a5050;n1611
w1458,240,1590,;n811;qo3568
#WL16;w1458,224,1648,;o2592,240,;o4306,240,;o4338,240,;o14047,240,;n1612
#W+;w1458,219,1633,0;o2592,60,;o4306,60,;o4338,60,;o14047,60,
#LL16;w1458,186,1691,;t7813;t7814;t7817;t7818;n1613
#W+;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12
w1458,408,1418,;t3568;n1355;qc3568
a3569;n1355;w1458,406,1421,;t3569;t3570;n1614;w1458,403,1425,;qd3568
w1458,347,1389,;t3542;a3564;n1615;qo3542
#o;w1458,347,1389,;a3564;n1615;qd3542
w1458,188,1579,;o22529,30,9136;o22526,30,9126;o22525,30,9124;o22527,30,9128;o22528,30,9131;n1037
o10575,1,4022;qd3481;DBRD
#W+;w1458,374,1465,10;w1458,429,1409,10;w1458,438,1377,10;w1458,429,1341,10;w1458,403,1315,10;w1458,365,1304,10
#LL15;w1458,316,1290,;a5961;n1616
?PALADIN;w1458,418,1783,;r10301;n807;x{56,0,1
?PALADIN;#o;w1458,418,1783,;r19943;n807;x{58,0,1
?skip;w1458,343,1296,;w1458,222,1780,30
#WL11;w1458,266,1567,;f68;n368;Z1423,
w1423,-5267,2151,;t6021;n503
w1423,-5341,2257,;t5211;t5210;n1600;qc5211
w1423,-5341,2257,;t5210;n1600
#W+;s2273
w1423,-4672,3230,50;w1423,-4840,3259,50;w1423,-4865,3323,;c6024,1;m1617
#W+;w1423,-4204,3328,0;c6133,4
#l;w1423,-4232,3305,0;w1423,-4189,3241,40;w1423,-4149,3327,40;w1423,-4155,3374,40;w1423,-4236,3354,40;w1423,-4232,3305,40;c6133,1;m498;c6133,2;m499;c6133,3;m500
w1423,-4204,3328,;c6133,4
#LL11;w1423,-4945,2923,;c5845,1;qd5781
#l;w1423,-5170,2561,0;w1423,-4790,2750,0;w1423,-3210,2830,0;w1423,-4825,2747,60;w1423,-4841,2804,60;w1423,-4740,2871,60;w1423,-4686,2819,60;w1423,-4717,2737,60;w1423,-4763,2804,60;w1423,-4825,2747,60;c5211,1;m1602
w1423,-5341,2257,;t5211;n1600
w1423,-3213,1871,;t5961;t6133;n489
w1423,-3270,1576,;t6024;qc6024
#W+;w1423,-2479,2675,50
w1423,-2479,2675,;t5845;a5846;n519;qd5781
#W+;w1422,-2412,1205,100<!SHAMAN/PRIEST;w1422,-2412,1205,100<SHAMAN;w1422,-2412,1205,100<PRIEST
w1422,-2412,1205,;t5846;n488;qo5846
w1422,-2284,1682,;c5235,1;m1618
w1422,-2271,1687,;t5235;a5236
#LL17;#W+;s192
w1422,-1662,2449,;t5902;a6390
w1422,-1816,2562,;a6025;n1584
#WL18;w1422,-1548,2828,;s190
#WL18;s190
#LL18;w1422,-1645,2752,60;w1422,-1446,2870,50;w1422,-1544,2833,;c6025,1;m1619;m1620
#W+;s192
w1422,-1816,2562,;t6025;n1584
#W+;s199
w1422,-1235,1817,;t5050;a5051;n1568
#l;w1422,-1166,1687,0;w1422,-1166,1687,50;w1422,-1149,1750,50;w1422,-1192,1773,50;w1422,-1243,1756,50;w1422,-1209,1715,50;U12722;c5051,1;m1621
w1422,-1235,1817,;t5051;n1568
#W+;s152
w1420,-719,1671,;t5236;n1566
w1420,-731,1658,;t6390;n1565
w1420,-724,1761,;t5238;n1563
X4971;qo4971
X5781;qo5781
X6133;qo6133
X6024;qo6024
X5168;qo5168
X6025;qo6025
#WL19;s2268
w1423,-5318,2290,;i22529,{30;i22526,{30;i22525,{30;i22527,{30;i22528,{30
#o;w1423,-5329,2277,;a9136;t9136;i22529,30;n1622
#o;w1423,-5340,2289,;a9124;t9124;i22525,30;n1623
#o;w1423,-5337,2290,;a9126;t9126;i22526,30;n1624
#o;w1423,-5341,2296,;a9128;t9128;i22527,30;n1625
#o;#LL19;w1423,-5352,2301,;a9131;t9131;i22528,30;n1626
w1423,-5291,2328,;F1197;n1601;Z1418,;DBRD
#WL20;DBRD
w1418,-2173,-6677,;a4081;DBRD
w1418,-2162,-6690,;a3906;m426;DBRD
w1418,-2151,-6682,;a7201;a4134;n427;qd3906;DBRD
w1418,-2151,-6682,;a4134;n427;DBRD
#LL20;w1418,-2155,-6682,;a4061;n428;DBRD
#W+;DBRD
w1418,-2178,-6632,;f70;n429;Z1428,;DBRD
w1428,-2175,-7498,;a4123;n430;DBRD
w1428,-2202,-7460,;a4136;n431;DBRD
#l;w1428,-2104,-7713,60;w1428,-1949,-7741,60;w1428,-1820,-7797,60;w1428,-2000,-7815,60;w1428,-2122,-7874,60;w1428,-2240,-7898,60;c4061,1;m432;DBRD
w1428,-3051,-7647,;a4022;t4022;i10575,1;n433;qd3481;DBRD
w1428,-3051,-7647,;o10575,1,4022;a4022;t4022;n433;qa4022;DBRD
w1428,-3051,-7647,;a4024;n433;qd4022;DBRD
#WL21;s25;DBRD
w1415,-1116,-7596,;a3801;t3801;a3802;n434;DBRD
#LL21;w1415,-1040,-7509,;a7848;n435;DBRD
c3906,1;m436;qo3906;DBRD
#LL22;s1584;DBRD
c4081,1;m437;c4081,2;m438;c4081,3;m439;qo4081;DBRD
#W+;DBRD
w1418,-2162,-6690,;t3906;m426;qc3906;DBRD
w1418,-2162,-6690,;a3907;m426;qd3906;DBRD
w1418,-2155,-6682,;t4061;n428;qc4061;DBRD
w1418,-2155,-6682,;a4062;n428;qd4061;DBRD
w1418,-2224,-6678,;t4081;n440;qc4081;DBRD
w1418,-2227,-6681,;a3981;n441;qd3906;DBRD
w1418,-2178,-6665,;a4082;qd4081;DBRD
w1418,-2725,-6634,;t4062;a4063;n442;qd4061;DBRD
#LL23;s1584;DBRD
#WL24;c7201,1;qo7201;DBRD
#W+;DBRD
c4123,1;qo4123;DBRD
c3802,1;n443;qo3802;DBRD
c3907,1;n444;qo3907;DBRD
t3802;qc3802;DBRD
#W+;c4082,1;m445;c4082,2;m446;c4082,3;m447;qo4082;DBRD
U11231;c4024,1;m448;qo4024;DBRD
c4082,1;m445;c4082,2;m446;c4082,3;m447;qo4082;DBRD
t3981;a3982;a1;n449;DBRD
c3982,1;n449;qd3981;DBRD
t3982;a4001;n449;qd3981;DBRD
#LL24;c4001,1;n450;qd3981;DBRD
#W+;DBRD
w1454,-4126,1920,;t4001;a4002;n163;qd3982;DBRD
w1454,-4126,1920,;c4002,1;n163;qd3982;DBRD
w1454,-4126,1920,;t4002;a4003;n163;qd3982;DBRD
#WL25;DBRD
w1418,-2162,-6690,;t3907;m426;qc3907;DBRD
w1418,-2151,-6682,;t7201;n427;qc7201;DBRD
w1418,-2224,-6678,;t4082;n440;qc4082;DBRD
#LL25;s1584;DBRD
#WL26;c7201,1;qo7201;DBRD
c4063,1;m451;c4063,2;m452;DBRD
#W+;c4134,1;n453;qo4134;DBRD
c4136,1;n454;qo4136;DBRD
c4134,1;m453;qo4134;DBRD
c7848,1;qo7848;DBRD
c4003,1;m1627;qo4003;DBRD
t4003;a4004;n455;qc4003;DBRD
#LL26;a4004;n455;qd4003;DBRD
#WL27;DBRD
w1418,-2151,-6682,;t4134;n427;qc4134;DBRD
w1418,-2151,-6682,;t7201;n427;qc7201;DBRD
#LL27;w1418,-2725,-6634,;t4063;n442;qd4062;DBRD
w1418,-2178,-6632,;f70;n429;Z1428,;DBRD
w1428,-2175,-7498,;t4123;n430;qc4123;DBRD
w1428,-2202,-7460,;t4136;n431;qc4136;DBRD
w1428,-3051,-7647,;t4024;n433;DBRD;qc4024
w1415,-1040,-7509,;t7848;n435;qc7848;DBRD
#W+;DBRD
w1454,-4126,1920,;t4004;n163;qd4003;DBRD]] },
    { "F", "58-59 Winterspring/Silithus I", 58, 59, "59-60 Winterspring/Silithus II", "", [[
#WL1;Z1452,;DBRD
#WL1;h;U6948;b2255;S255,0;Z1452,;D!BRD
#LL1;w1452,-4690,6706,;a4809;n1473;qd4808
w1452,-4714,6717,;a5056;n1531;qd5055;G
w1452,-4641,6749,;a977;n1530
?HUNTER;#W+;w1452,-4604,6739,;n1475;Z1452,1
?HUNTER;w1452,-4420,7284,70;w1452,-4548,7681,;r3666;m1628;Z1452,1
?HUNTER;#W+;s2255
?HUNTER;w1452,-4604,6739,;n1475;Z1452,1
#W+;s2241;qd5055;G
#l;#W+;w1452,-3983,7997,0;w1452,-3905,7858,50;w1452,-3762,7958,50;w1452,-3847,8115,50;w1452,-3763,8160,50;w1452,-3843,8201,50;w1452,-4004,8093,50;w1452,-3983,7997,50;o12733,1,5056;m1629;m1630;m1631;m1632;m1633;qd5055;G0
w1452,-3844,8072,;U12733;c5056,1;m1634;qd5055;G3
#l;w1452,-4861,7464,0;w1452,-4861,7464,50;w1452,-4974,7435,50;w1452,-5116,7464,50;w1452,-4974,7606,50;w1452,-4832,7767,50;w1452,-4974,7606,50;w1452,-4861,7549,50;c4721,1;o12558,1,4721;a4882;U12558;m1635
#W+;c8464,1;m1636;c8464,2;m1471;c8464,3;m1637
w1452,-5260,6720,;c5121,1;o12842,1,5123;a5123;U12842;m1636;m1638
#l;w1452,-5116,6919,0;w1452,-5116,6919,50;w1452,-5031,6910,50;w1452,-4996,6862,50;w1452,-5045,6815,50;w1452,-5109,6853,50;w1452,-5173,6844,50;w1452,-5166,6768,50;w1452,-5109,6739,50;w1452,-5059,6768,50;w1452,-4974,6749,50;w1452,-5052,6683,50;w1452,-5145,6668,50;w1452,-5201,6749,50;w1452,-5173,6844,50;c8464,1;m1636;c8464,2;m1471;c8464,3;m1637
#l;#LL2;w1452,-5038,6560,0;w1452,-5038,6560,40;w1452,-4925,6631,40;w1452,-4996,6470,40;w1452,-5017,6365,40;w1452,-5116,6375,40;w1452,-5116,6460,40;w1452,-5088,6498,40;w1452,-5116,6550,40;w1452,-5173,6569,40;w1452,-5216,6578,40;w1452,-5251,6640,40;w1452,-5272,6555,40;w1452,-5294,6545,40;w1452,-5308,6602,40;w1452,-5379,6602,40;w1452,-5414,6649,40;w1452,-5322,6720,40;w1452,-5414,6649,40;w1452,-5379,6602,40;w1452,-5308,6602,40;w1452,-5251,6640,40;w1452,-5216,6578,40;w1452,-5173,6569,40;c977,1;m1534;m1535
#l;w1452,-5116,6252,0;w1452,-5116,6252,60;w1452,-5017,6053,60;w1452,-4832,6299,60;w1452,-4690,6403,60;w1452,-4449,6403,60;w1452,-4392,6328,60;w1452,-4250,6214,60;w1452,-4236,6337,60;w1452,-3767,6403,60;w1452,-3497,6536,60;w1452,-3441,6829,60;w1452,-3725,6801,60;w1452,-3824,6905,60;w1452,-4151,6791,60;w1452,-4335,7322,60;w1452,-4264,7473,60;w1452,-4435,7596,60;w1452,-4619,7416,60;w1452,-5031,7265,60;w1452,-4974,6990,60;w1452,-4747,6820,60;w1452,-4662,6564,60;c4809,1;m1639;m1640;m1641;qo4809
?!SHAMAN;#WL3;k
?SHAMAN;#WL3;h;U6948;b2255;S255,0
?SHAMAN;w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;qc4809
w1452,-4690,6706,;t4809;n1473;qc4809
w1452,-4714,6717,;t5056;n1531;qc5056;G
#o;w1452,-4714,6717,;t5057;n1531;qo5057;G
w1452,-4641,6749,;t977;a5163;n1530
w1452,-4683,6706,;U12928;c5163,1;n1642
?!SHAMAN;#LL3;w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529;S2255,1
#W+;w1452,-2539,6394,60
w1452,-2539,6394,;t5121;t5123;a5128;n1469
w1452,-2286,6900,;t8464;n1526;qc8464
?!DRUID;#WL4;w1452,-2262,6941,40;w1452,-2141,7022,40;w1452,-2117,7049,40;w1452,-2188,7206,40;w1452,-2206,7374,40;w1452,-2205,7389,;z1450
?DRUID;#WL4;Z1450,
?DRUID;#o;w1450,-2594,7867,;r22829;n684;x{56,0,1
?DRUID;#LL5;w1450,-2594,7867,;r9850;n684;x{58,0,1
#LL4;w1450,-2575,7799,;t1123;a1124;n525
w1450,-2574,7797,;a5527;n525
#WL6;w1450,-2122,7466,;P1643<!DRUID;F1455;n1561;Z1448,
w1448,-359,5109,;t4721;t4882;a4883;n1515;qc4721
#LL6;w1448,-359,5109,;t4882;a4883;n1515
w1448,-1299,3999,;t5128;n1644;qd5123
qd3912;w1448,-1311,4009,;t4084;a4005;n1545
?!MAGE;#W+;s431;H{0
?!MAGE;w1440,-2520,2306,;F1436;n699;H{0;Z1447,
?!MAGE;#W+;h;U6948;b2255;S255,0;H}0
?!MAGE;w1452,-4673,6695,30;Z1452,
?!MAGE;#WL7;w1452,-4610,6815,;F1436;n1478;Z1452,1
?MAGE;#WL7;Z1454,
?MAGE;#WL7;w1454,-4314,1676,;F1436;n587;Z1447,
#LL7;w1447,-4418,3604,;t3564;n1439;qo3564
?!MAGE;w1447,-4393,3661,;f22;n1437;Z1447,1
?!MAGE;#o;w1452,-4610,6815,;f22;n1478;Z1452,1
?!MAGE;#o;w1440,-2520,2306,;f22;n699;Z1448,1
?MAGE;Z1456,
?MAGE;w1456,254,-996,;r10157;n883;x{56,0,1
?MAGE;#o;w1456,254,-996,;r10054;n883;x{58,0,1
#W+;o2592,60,;o4306,60,;o4338,60,;o14047,60,
w1456,65,-1148,;t7820;t7821;t7822;t7823;n884;n1645
w1456,-274,-1067,;t4987;t4883;n203
?HUNTER;w1456,-100,-1454,;r14305;n591;x{56,0,1
?HUNTER;#o;w1456,-100,-1454,;r14322;n591;x{58,0,1
?WARRIOR;w1456,-84,-1445,;r20662;n593;x{56,0,1
?WARRIOR;#o;w1456,-84,-1445,;r11597;n593;x{58,0,1
?SHAMAN;w1456,278,-997,;r10432;n600;x{56,0,1
?SHAMAN;#o;w1456,278,-997,;r10473;n600;x{58,0,1
?PRIEST;w1456,260,-1007,;r10929;n882;x{56,0,1
?PRIEST;#o;w1456,260,-1007,;r10947;n882;x{58,0,1
?PALADIN;w1458,418,1783,;r10301;n807;x{56,0,1
?PALADIN;#o;w1458,418,1783,;r19943;n807;x{58,0,1
?DRUID;w1456,-281,-1039,;r22829;n595;x{56,0,1
?DRUID;#o;w1456,-281,-1039,;r9850;n1505;x{58,0,1
#WL8;w1456,26,-1197,;F1157;n604;Z1446,
w1446,-3776,-7106,;a4504;n333
w1446,-3745,-7112,;U12928;c5163,2;n1312
#LL8;w1446,-3731,-7117,;a4507;n1311
#WL9;qd4084;U11617;o11169,1,4005;o11172,11,4005;o11173,1,4005
#W+;qd4084;w1446,-4978,-7790,;s1336
#LL9;#W+;qd4084;w1446,-5078,-8170,;U11617;U11169
qd4084;w1446,-5078,-8170,;c4005,1;U11617;U11169;m1646
w1446,-3779,-7048,;F1479;n779;Z1449,
qc4005;w1449,-1018,-6033,;t4005;a3961;n1379
#o;qd4005;w1449,-1018,-6033,;a3961;n1379
qd4084;w1449,-1119,-6166,;t3961;a3962;n1377
w1449,-1084,-6199,;U12928;c5163,3;n1647
#l;w1449,-1213,-6329,0;w1449,-1213,-6329,60;w1449,-1246,-6403,60;w1449,-1309,-6475,60;w1449,-1365,-6556,60;w1449,-1450,-6527,60;w1449,-1483,-6633,60;w1449,-1398,-6647,60;w1449,-1287,-6736,60;w1449,-1243,-6862,60;w1449,-1191,-6719,60;w1449,-1250,-6576,60;w1449,-1235,-6472,60;w1449,-1084,-6487,60;w1449,-995,-6485,60;w1449,-1050,-6359,60;c4504,1;m1648;m1649;m1650;m1651
#W+;qo3962;U11522
qo3962;w1449,-1294,-7183,;c3962,1;U11522;m1652
qo3962;w1449,-1327,-7199,;c3962,2
w1449,-1322,-7940,40;w1449,-1307,-8002,30;w1449,-1139,-7994,30;w1449,-1073,-7964,;U11833;c4507,1
#W+;w1451,-531,-6503,70;w1449,-582,-6223,70;w1449,-397,-6280,70;w1451,-314,-6398,;z1451
w1451,-314,-6398,;t1124;a1125;n1653
#WL10;x60,0,
w1451,733,-6853,;a8277;n1654
?MAGE/HUNTER/WARLOCK;w1451,751,-6846,;a8283;O
w1451,751,-6846,;a8283;G
#W+;w1451,756,-6848,;a8280;n1655
w1451,810,-6825,;a8284;n1656
w1451,824,-6753,;a8304;n1657
w1451,846,-6836,;a8318;n1658
#WL11;c8280,1;m1659
#WL11;c8277,1;m1660;c8277,2;m1661
#WL12;U20461;o20461,1,8308;a8308
#W+;c1125,1;m1662;c1125,2;m1663
w1451,335,-7244,;c5527,1;qo5527
#l;#LL12;w1451,392,-7087,0;w1451,392,-7087,50;w1451,315,-7087,50;w1451,322,-7157,50;w1451,357,-7250,50;w1451,357,-7320,50;w1451,448,-7255,50;w1451,427,-7185,50;c1125,1;m1662;c1125,2;m1663
w1451,-314,-6398,;t1125;a1126;n1653
#WL13;U20461;o20461,1,8308;a8308
#LL13;w1451,440,-7179,;c1126,1;m1664;m1665
w1451,-314,-6398,;t1126;a6844;n1653
#l;#LL11;w1451,1858,-6448,0;w1451,1858,-6448,50;w1451,1837,-6318,50;w1451,1789,-6256,50;w1451,1782,-6177,50;w1451,1698,-6186,50;w1451,1611,-6267,50;w1451,1698,-6318,50;w1451,1789,-6469,50;c8284,1
#W+;c8280,1;m1659
#l;w1451,740,-6339,0;w1451,740,-6339,70;w1451,636,-6265,70;w1451,503,-6274,70;w1451,357,-6344,70;w1451,399,-6460,70;w1451,336,-6516,70;w1451,280,-6613,70;w1451,183,-6702,70;w1451,427,-6669,70;w1451,573,-6720,70;w1451,691,-6609,70;w1451,629,-6465,70;c8277,1;m1660;c8277,2;m1661
#l;w1451,336,-6516,0;w1451,740,-6339,70;w1451,636,-6265,70;w1451,503,-6274,70;w1451,357,-6344,70;w1451,399,-6460,70;w1451,336,-6516,70;w1451,280,-6613,70;w1451,183,-6702,70;w1451,427,-6669,70;w1451,573,-6720,70;w1451,691,-6609,70;w1451,629,-6465,70;c8280,1;m1659
w1451,806,-6825,;t8284;a8285;n1656
w1451,756,-6848,;t8280;a8281;n1655
w1451,733,-6853,;t8277;a8278;n1654
#WL14;w1451,1168,-7197,0;c8281,1;m1666
#WL14;w1451,360,-7445,0;w1451,770,-7259,0;c8278,1;m1667;c8278,2;m1668;c8278,3;m1669
c8304,2;n1670;w1451,1100,-8013,;c8304,1;n1671;w1451,1116,-8022,
w1451,1099,-8014,;t8308;n1670;qo8308
#LL14;w1451,197,-7579,;t8285;a8279;n1672
#W+;c8281,1;m1666
#l;w1451,371,-7426,0;w1451,371,-7426,70;w1451,552,-7334,70;w1451,768,-7306,70;w1451,872,-7227,70;w1451,1116,-7124,70;w1451,1332,-7106,70;w1451,1277,-6874,70;w1451,1367,-6762,70;w1451,1569,-6966,70;w1451,1388,-7097,70;w1451,1332,-7203,70;w1451,1332,-7361,70;w1451,1346,-7478,70;w1451,1165,-7459,70;w1451,1054,-7385,70;w1451,838,-7408,70;w1451,698,-7422,70;w1451,482,-7454,70;w1451,357,-7496,70;c8278,2;m1668
#l;w1451,371,-7426,0;w1451,371,-7426,70;w1451,552,-7334,70;w1451,768,-7306,70;w1451,872,-7227,70;w1451,1116,-7124,70;w1451,1332,-7106,70;w1451,1277,-6874,70;w1451,1367,-6762,70;w1451,1569,-6966,70;w1451,1388,-7097,70;w1451,1332,-7203,70;w1451,1332,-7361,70;w1451,1346,-7478,70;w1451,1165,-7459,70;w1451,1054,-7385,70;w1451,838,-7408,70;w1451,698,-7422,70;w1451,482,-7454,70;w1451,357,-7496,70;c8281,1;m1666
#l;w1451,1054,-7965,0;w1451,1054,-7965,70;w1451,1193,-7989,70;w1451,1207,-7891,70;w1451,1353,-7738,70;w1451,1423,-7840,70;w1451,1576,-7937,70;w1451,1681,-7863,70;w1451,1722,-7752,70;w1451,1576,-7733,70;w1451,1437,-7696,70;w1451,1332,-7617,70;w1451,1193,-7566,70;w1451,1040,-7547,70;w1451,907,-7575,70;w1451,998,-7714,70;w1451,956,-7821,70;w1451,956,-7947,70;c8278,1;m1667;c8278,3;m1669
w1451,756,-6848,;t8281;n1655
t8278;n1654;w1451,733,-6853,;a8282;n1673;w1451,739,-6853,
w1451,824,-6755,;t8304;n1657
#WL15;o20404,10,8323;m1674;m1675;m1676;m1677;m1678;m1679;m1680
w1451,1114,-6939,;c8279,3;m1681
w1451,1620,-6809,;c8279,1;m1682
#LL15;w1451,1977,-7965,;c8279,2;m1683
#l;w1451,1203,-7037,0;w1451,1565,-6671,0;w1451,1824,-7959,0;w1451,1203,-7037,80;w1451,1565,-6671,80;w1451,1824,-7959,80;o20404,10,8323;m1674;m1675;m1676;m1677;m1678;m1679;m1680
#W+;c8282,1;m1684;G
w1451,970,-8100,;c8283,1;m1667;m1684;G3
w1451,987,-8081,;c8282,1;m1684;G
?MAGE/HUNTER/WARLOCK;#W+;c8282,1;m1684;O
?MAGE/HUNTER/WARLOCK;w1451,970,-8100,;c8283,1;m1667;m1684;O
?MAGE/HUNTER/WARLOCK;w1451,987,-8081,;c8282,1;m1684;O
?!MAGE !HUNTER !WARLOCK;w1451,987,-8081,;c8282,1;m1684;O
w1451,197,-7580,;t8279;a8287;a8323;t8323;n1672
?skip;w1451,197,-7567,;w1451,893,-6839,30
w1451,739,-6853,;t8282;n1673
w1451,768,-6739,;t8283;n1685;qc8283;G
?MAGE/WARLOCK/HUNTER;w1451,768,-6739,;t8283;n1685;O
w1451,824,-6753,;t8287;n1657
#l;w1451,1186,-7013,0;w1451,1186,-7013,50;w1451,1207,-6976,50;w1451,1186,-6948,50;w1451,1130,-6943,50;w1451,1095,-7018,50;w1451,1144,-7032,50;c8318,1;m1674;m1675;m1676;m1677;m1678;m1679;m1680
w1451,846,-6836,;t8318;n1658
#W+;w1451,841,-6810,;F1686;n1687;Z1449,
qc3962;w1449,-1119,-6166,;t3962;n1377
#o;X3962
#WL10;w1451,841,-6810,;F1157;n1687;Z1451,1
#WL10;w1449,-1140,-6110,;F1157;n1381;Z1449,1
w1446,-3776,-7106,;t4504;n333
#LL10;w1446,-3729,-7115,;t4507;a4509;n1311]] },
    { "F", "59-60 Winterspring/Silithus II", 59, 60, "", "", [[
#W+;w1451,841,-6810,;F1686;n1687;Z1449,
w1449,-1119,-6166,;t3962;n1377
#WL1;w1451,841,-6810,;F1157;n1687;Z1451,1
#WL1;w1449,-1140,-6110,;F1157;n1381;Z1449,1
w1446,-3776,-7106,;t4504;n333
#LL1;w1446,-3729,-7115,;t4507;a4509;n1311
#W+;h;U6948;b2255;S255,0;Z1452,
w1452,-4673,6695,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1529
w1452,-4639,6753,;t5163;n1530
?DRUID;Z1450,
?!DRUID;#LL2;w1452,-4610,6815,;F1643;n1478;Z1450,
w1450,-2483,7881,30;w1450,-2417,7944,;t6844;a6845;n1688;qd1126
w1450,-2574,7797,;t6845;n525;qd1126
w1450,-2574,7797,;t5527;n525;qc5527
w1450,-2483,7881,30;w1450,-2417,7944,;a1185;t1185;n1688;qd1126
#W+;z1448;Z1448,
#l;w1448,-1992,6635,0;w1448,-1904,6856,50;w1448,-1962,6812,50;w1448,-1955,6731,50;w1448,-1992,6635,50;x60,0,
?!MAGE;w1450,-2122,7466,;f23;n1561;Z1454,
?MAGE;#W+;Z1454,
w1454,-4473,1840,;t4509;a4511;n1243
w1454,-4378,1626,;t4511;n685
#WL3;o2592,60,;o4306,60,;o4338,60,;o14047,60,
w1454,-4573,1795,;t7826;t7827;t7831;t7824;n1689
#LL3;w1454,-4209,1451,;t7833;t7834;t7835;t7836;n1690]] },
    { "D", "22-24 Hillsbrad", 22, 24, "24-25 Shadowfang Keep", "", [[
=3,1,11
w1458,358,1529,;a1013;n222
=3,13,13
qc92401;w1421,1580,462,;t92401;n178
?Scourge;w1421,1626,500,;t6324;n540;qo6324
#o;X92422
#o;X95216
#o;X97288
#o;X92421
#o;X92401
=3,27,21
w1424,-899,-6,;t493;a496;a501;n550;l27
#o;w1424,-899,-6,;t493;n550
=3,50,18
#LL6;w1424,-1384,-592,60;qo549,498
#WL7;c549,1;m560;c549,2;m561
=3,70,11
=3,82,7
t496;a499;n550;w1424,-899,-6,;t499;n566;w1424,-902,-9,;qc496
#o;a499;n550;w1424,-899,-6,;t499;n566;w1424,-902,-9,;qd496
=3,92,37
=3,130,14]] },
    { "D", "24-25 Shadowfang Keep", 24, 25, "25-26 Southern Barrens", "", [[
#s;#WL1;s209
#W+;s272
w1424,-929,-33,;t529;n551
#WL2;w1424,-858,3,;f10;n548
w1421,1603,521,;t516;t95981;n537;qc95981
#o;#LL2;w1421,1603,521,;t516;n537
?skip;#o;#l;w1424,-106,-564,60;w1424,-86,-547,60;w1424,-33,-552,60;w1424,-16,-576,60;w1424,3,-636,60;w1424,-40,-627,60;w1424,-63,-609,60;w1424,-101,-613,60;w1424,-106,-564,60;x24,0,
#W+;w1421,1640,509,8;w1421,1654,510,8;w1421,1654,521,8;w1421,1626,522,2
w1421,1626,523,;a1098;n223
w1421,1593,552,;a1014;n224
#LL1;w1421,1565,-233,;s209
t1098;n225;qo1098
c1013,1;qo1013
c1014,1;m226;qo1014
#WL3;k
w1421,1626,523,;t1098;n223;qc1098
w1421,1593,552,;t1014;n224;qc1014
?MAGE;#WL4;Z1458,
?!MAGE;#LL3;#WL4;w1421,1534,474,;f11;n536;Z1458,
#LL5;w1458,278,1604,;t530;n532;qc530
#LL6;w1458,358,1529,;t1013;n222;qc1013
=3,171,3
?ROGUE;#WL7;o6947,40,1067
=3,175,4
#LL8;#WL4;z1420
#LL4;w1420,279,2065,15;w1420,237,2057,;z1434;Z1436,;qo79007
=3,181,6
#LL7;h;U6948;Z1456,;b1638
?skip;#o;#LL9
#o;X1013
#o;X1014
#o;X1098]] },
    { "D", "25-26 Southern Barrens", 25, 26, "26-28 Ashenvale", "", [[
#o;X1013
#o;X1014
#o;X1098
=4,4,14
?PRIEST/MAGE/PALADIN;#WL3;w1456,223,-1079,40;w1456,219,-1051,10
=4,21,8
?PRIEST/MAGE/PALADIN;#o;#LL3
w1456,207,-997,;r3278;n601
#o;#WL4;X264
#o;#WL4;X3301
w1456,-57,-1208,;a1195;n602
#LL4;#WL5;w1456,26,-1197,;f77;n604;Z1413,
=4,35,4
#LL5;w1413,-1996,-2376,;B609;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n610;b378;qa879
=4,40,4
#l;#LL6;w1413,-1725,-3107,0;w1413,-1941,-3107,60;w1413,-1725,-3107,60;w1413,-1731,-3192,60;w1413,-1974,-3276,60;w1413,-2180,-3124,60;w1413,-2282,-3122,60;w1413,-1725,-3107,60;c868,1;qo868;l27
=4,45,2
#WL7;c98093,2;m619;c98093,1;m620
#WL8;o5103,1,885;a885;U5103;m621
#l;#LL9;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;a843;n617;l28
=4,50,2
#WL10;o5093,1,893;m623;m624;o5092,1,893;m625;o5094,1,893;m626
#l;#LL7;w1413,-1842,-3794,45;w1413,-1827,-3824,45;w1413,-1839,-3818,45;w1413,-1852,-3824,45;w1413,-1867,-3846,45;w1413,-1903,-3826,45;w1413,-1947,-3813,45;w1413,-1990,-3824,45;w1413,-1984,-3854,45;w1413,-1920,-3857,45;w1413,-1851,-3890,45;w1413,-1814,-3887,45;w1413,-1798,-3858,45;w1413,-1784,-3825,45;w1413,-1759,-3826,45;w1413,-1716,-3808,45;w1413,-1699,-3784,45;w1413,-1742,-3724,45;w1413,-1783,-3722,45;w1413,-1801,-3733,45;w1413,-1815,-3756,45;w1413,-1879,-3705,45;w1413,-1926,-3716,45;w1413,-1949,-3738,45;w1413,-1942,-3776,45;w1413,-1920,-3784,45;c879,1;m627
#LL10;w1413,-1462,-3840,20;w1413,-1445,-3830,;c879,3;m628
#WL11;o5093,1,893;m623;m624
#l;#LL12;w1413,-1691,-3712,0;w1413,-1691,-3712,50;w1413,-1645,-3690,50;w1413,-1581,-3704,50;w1413,-1554,-3774,50;w1413,-1523,-3833,50;w1413,-1486,-3849,50;w1413,-1595,-3855,50;w1413,-1586,-3947,50;w1413,-1682,-3947,50;o5092,1,893;m625;o5094,1,893;m626
#LL11;w1413,-1823,-4024,;c879,2;m629
#l;#LL8;w1413,-1986,-3785,0;w1413,-1845,-4042,15;w1413,-1851,-4018,15;w1413,-1874,-3999,15;w1413,-1858,-3973,15;w1413,-1846,-3953,15;w1413,-1821,-3945,15;w1413,-1811,-3849,40;w1413,-1850,-3795,40;w1413,-1853,-3861,40;w1413,-1903,-3872,40;w1413,-1945,-3815,40;w1413,-1986,-3785,40;w1413,-1845,-4042,15;w1413,-1851,-4018,15;w1413,-1874,-3999,15;w1413,-1858,-3973,15;w1413,-1846,-3953,15;w1413,-1821,-3945,15;w1413,-1811,-3849,40;w1413,-1850,-3795,40;w1413,-1853,-3861,40;w1413,-1903,-3872,40;w1413,-1945,-3815,40;w1413,-1986,-3785,40;o5093,1,893;m623;m624
=4,59,3
#WL13;c98093,2;m619;c98093,1;m620
#WL13;w1413,-2161,-3749,45;w1413,-2162,-3774,45;o5103,1,885;a885;U5103;m621
=4,64,2
#LL13;#WL14;w1413,-2305,-4096,110;qd843
#WL15;c846,1;c846,2;c846,3;m633;m634;m635;G0;qd843
=4,68,4
#LL15;w1413,-2336,-4219,;t857;n636;qc857;G
#l;#LL14;w1413,-2338,-4087,0;w1413,-2338,-4087,30;w1413,-2330,-4064,30;w1413,-2371,-4047,30;w1413,-2365,-4077,30;w1413,-2390,-4090,30;w1413,-2352,-4108,30;c846,1;c846,2;c846,3;m633;m634;m635;qd843
#WL16;o5103,1,885;a885;U5103;m621
#WL17;c98093,2;m619;c98093,1;m620
=4,76,2
#l;#LL16;w1413,-2053,-3482,40;w1413,-2047,-3545,40;w1413,-2040,-3570,40;w1413,-2029,-3588,40;w1413,-2021,-3604,40;w1413,-2017,-3689,40;w1413,-2024,-3709,40;w1413,-2046,-3725,19;w1413,-2053,-3750,40;w1413,-2055,-3770,40;w1413,-2048,-3829,40;w1413,-2051,-3877,40;w1413,-2053,-3482,0;t849;n617;qd843
#l;#LL17;w1413,-1922,-3712,0;w1413,-1922,-3712,60;w1413,-1880,-3723,60;w1413,-1749,-3843,60;w1413,-1770,-3871,60;w1413,-2162,-3774,60;w1413,-2161,-3749,60;w1413,-1913,-3440,60;o5103,1,885;a885;U5103;m621
=4,80,4
#WL18;w1445,-2584,-3620,40;w1445,-2670,-3531,40;w1445,-2714,-3463,40;w1445,-2736,-3388,40;w1445,-2798,-3351,40;w1445,-2776,-3237,40;w1445,-2723,-3126,40;w1445,-2899,-3144,120;s496
=4,85,3
?skip;#WL19;w1445,-2842,-3149,;P641;f77;n642;Z1413,;H{0
#LL18;#WL20;w1445,-2842,-3149,;f25;n642;Z1413,
w1413,-2552,-389,;t868;n646;qc868
#LL20;z1442;Z1442,;qo79192,79980
#W+;k
#WL21;s460
#W+;w1442,834,908,30;w1442,857,875,30;w1442,896,837,30;w1442,940,831,30
#LL21;w1442,933,825,;a6562;n227;qo79192,79980
#W+;w1442,754,1212,25;w1442,788,1195,25;w1442,795,1162,25;w1442,1034,1176,25;w1442,1132,1153,25
w1442,1257,1204,;t79192;a79980;qo79192
#o;w1442,1256,1205,;a79980;qd79192
#W+;w1442,1283,1262,15
w1442,1311,1296,;t79980;a79974;qo79980
#o;w1442,1311,1296,;a79974;qd79980
#WL19;h;U6948;H}0
w1413,-1947,-2284,;a893;t893;a1153;n643;x{25,0,1
#o;#LL19;w1413,-1947,-2284,;a893;t893;n643
=4,93,7
#o;w1413,-2552,-389,;t868;n646;qc868
#o;#WL22;X868;qo868
?ROGUE;w1413,-2585,-428,;V;n649;S380,1
?PRIEST/MAGE/WARLOCK;#WL23;w1413,-2596,-437,;f80;S392,0;n650
=4,105,3
?PRIEST/MAGE/WARLOCK;#LL23;#o;w1413,-4049,-1351,;t873;n651;qc873;e;e
?PRIEST/MAGE/WARLOCK;#o;w1413,-2596,-437,;f23;n650;Z1454,;S380,1<PRIEST/MAGE/WARLOCK;r3567<MAGE
?PRIEST/MAGE/WARLOCK;w1413,-3770,-898,;f23;n653;S380,0;Z1454,;r3567<MAGE
=4,193,4
w1454,-4747,2036,;a2841;n802
w1454,-4740,2037,;qn2842;n1696
w1454,-4740,2037,;a2842;n1696
=4,197,4]] },
    { "D", "26-28 Ashenvale", 26, 28, "28-29 Blackfathom Deeps", "", [[
=5,1,4
w1440,-2567,2342,;B695;n696;b431;qa25
=5,7,22
#WL4;o16303,1,23;a23;m708;U16303
w1440,-633,2312,;a98251;n1697
#l;#LL4;w1440,-610,2140,0;w1440,-610,2140,50;w1440,-800,2222,50;w1440,-878,2168,50;w1440,-712,2024,50;w1440,-534,2045,50;c98251,2;m1698;c98251,1;m1699
#l;w1440,-825,2026,0;w1440,-825,2026,40;w1440,-799,2056,40;w1440,-749,2044,40;w1440,-727,2032,40;w1440,-710,2048,40;w1440,-696,2070,40;w1440,-691,2081,40;w1440,-688,2115,40;w1440,-619,2127,40;w1440,-593,2159,40;w1440,-586,2223,40;w1440,-596,2254,40;o16303,1,23;a23;m708;U16303
w1440,-633,2312,;t98251;a98252;n1697
w1440,-545,2447,;c98252,1;n1700
w1440,-546,2445,;t98252;n1700;qc98252
?SHAMAN;w1440,-235,2080,;c1534,1;U7767
#WL5;w1440,-352,2508,70;w1440,-269,2616,40;w1440,-130,2686,100;S2301,0;m709
#WL6;w1440,994,3374,100
#W+;w1440,994,3374,;p58;n710
w1440,1033,3355,;t6562;a6563;n228
#LL6;a216;n711;w1440,1014,3346,;a6462;n712;w1440,1028,3333,
#WL7;c216,2;m713;c216,1;m714
#LL5;w1440,-423,3386,200;m709;S2301,0;qo216
#LL7;w1440,-530,3496,40;qo6462
=5,38,7
#LL8;w1440,-1814,2692,40;w1440,-1788,2658,40;w1440,-1750,2620,40;w1440,-1734,2608,40;w1440,-1717,2588,40;w1440,-1708,2568,40;w1440,-1691,2550,40;w1440,-1654,2537,40;w1440,-1639,2524,40;w1440,-1618,2519,40;w1440,-1583,2518,40;w1440,-1551,2524,40;w1440,-1539,2541,40;w1440,-1507,2543,40;w1440,-1460,2555,40;w1440,-1417,2562,40;w1440,-1357,2577,40;w1440,-1338,2581,40;w1440,-1313,2583,40;w1440,-1898,2759,40;w1440,-1898,2759,0;o16304,1,24;a24;m716;U16304
=5,47,3
#s;#WL9;s2797
=5,50,2
=5,53,8
?HUNTER;#o;#WL10;w1440,-2532,2327,;n700
?HUNTER;#o;#l;w1440,-2066,2188,0;w1440,-2286,2196,0;w1440,-2286,2196,50;w1440,-2255,2346,50;w1440,-2142,2259,50;w1440,-2066,2188,50;r16830;m701;r17264;m702;x{27,0,1
?HUNTER;#o;#l;#LL10;w1440,-2066,2188,0;w1440,-2255,2346,50;w1440,-2142,2259,50;w1440,-2066,2188,50;r16830;m701]] },
    { "D", "28-29 Blackfathom Deeps", 28, 29, "29-30 Thousand Needles", "", [[
#WL1;w1440,-2520,2306,;F723;n699;S2897,0
=5,65,2
w1440,1033,3355,;t824;a6921;a6565;n228;qd6564
#o;w1440,1033,3355,;t824;a6921;n228
#o;w1440,1033,3355,;a6563;n228;qd6562
#o;#LL1
w1414,915,4157,100
#o;#W+;c6563,1;qo6563
#l;w1414,897,4248,0;w1414,945,4174,20;w1414,897,4248,20;w1414,911,4314,20;w1414,875,4319,20;w1414,816,4250,20;w1414,746,4221,20;w1414,680,4248,20;o16790,1,6564;a6564;m229;U16790
#o;#l;w1414,750,4186,0;w1414,680,4248,20;w1414,746,4221,20;w1414,816,4250,20;w1414,875,4319,20;w1414,911,4314,20;w1414,897,4248,20;w1414,945,4174,20;w1414,750,4186,20;c6563,1;qo6563
#LL2;w1414,742,4248,;s2797
a6561;n230
c6565,1;m231;qo6565
#W+;c6921,1;qo6921
o16782,1,6782;a6922;m232;U16782
c6921,1;qo6921
c6561,1;m233;qo6561
#WL3;h;U6948;b431;S431,0
#LL3;w1440,-2520,2306,;F723;n724;S2897,0
w1440,1033,3355,;t6564;n228;qo6564
w1440,1033,3355,;t6565;n228;qc6565
#o;w1440,1033,3355,;t6563;n228;qc6563
w1440,1033,3355,;t6921;n228;qc6521
w1440,1033,3355,;t6922;n228;qc6922
?ROGUE/WARLOCK;#WL4;w1440,994,3374,;f23;n710;Z1454,
=5,107,5
?ROGUE;w1454,-4313,1676,;f22;n587;Z1454,1
?ROGUE/WARLOCK;#o;#LL4
?ROGUE;#o;w1440,994,3374,;f22;n710;Z1440,1
?DRUID;#WL5;Z1450,
?DRUID;#o;w1450,-2594,7867,;r1850;n684;x{26,0,1
?DRUID;#LL5;w1450,-2594,7867,;r3029;n684;x{28,0,1]] },
    { "D", "29-30 Thousand Needles", 29, 30, "30-31 Razorfen Kraul", "", [[
?ROGUE/WARLOCK;#WL1;w1454,-4313,1676,;f22;n587;Z1454,1
?ROGUE/WARLOCK;#o;#WL1;w1440,994,3374,;f22;n710;Z1440,1<ROGUE/WARLOCK
w1456,-225,-1088,;t6561;n234;qc6561
=6,7,4
=6,12,12
?PRIEST/PALADIN/MAGE;#WL3;w1456,223,-1079,40;w1456,219,-1051,10
=6,26,10
?PRIEST/MAGE/PALADIN;#o;#LL3
=6,39,3
#o;#LL4
=6,43,4
#o;X6561
#o;X6565
#o;X6563
#o;X6921
#LL1;w1456,26,-1197,;f77;n604;Z1413,;qa4542
=6,52,10
#LL5;w1413,-2336,-4219,;t857;n636;qc857
#WL6;w1413,-1849,-4565,80
#o;w1441,-1836,-4602,;t5881;n735;qo5881
w1441,-1852,-4617,;a4542;n736
#LL6;w1441,-1840,-4664,30;qo4542
=6,67,12
#WL7;c4841,1;m746;c4841,2;m747;c4841,3;m748
#LL8;#WL7;w1441,-2375,-5058,20;qo1197
#WL7;#QL8;w1441,-2389,-5032,12;w1441,-2331,-4999,12;w1441,-2286,-4980,12;w1441,-2282,-4890,20
#LL7;#QL8;w1441,-2282,-4890,;c1197,1;m749
=6,83,18
#LL9;w1441,-1647,-5429,12;w1441,-1694,-5471,12;w1441,-1634,-5471,12
#WL10;c98070,2;m754;c98070,1;m755;c98070,3;m756
#WL11;c98069,1
#LL10;w1441,-1584,-5606,15;w1441,-1608,-5598,15;w1441,-1573,-5587,;c1150,1;m757
#LL11;w1441,-1579,-5604,;c98070,2;m754;c98070,1;m755;c98070,3;m756
=6,106,2
#LL12;#WL13;w1441,-1067,-4918,20;w1441,-1051,-4916,12;w1441,-1051,-4916,20
#WL14;#QL12;c4767,1
#WL13;#QL12;w1441,-1013,-5127,15;w1441,-1028,-5148,15;w1441,-1050,-5148,15;w1441,-1090,-5129,15;w1441,-1158,-5172,25;w1441,-1220,-5157,20
#LL13;#QL12;w1441,-1220,-5157,;a4770;a1;n759;m760
#LL14;#QL12;w1441,-920,-4992,40;w1441,-1101,-4925,;c4770,1
#l;#QL12;w1441,-1045,-5114,0;w1441,-931,-4937,50;w1441,-854,-4990,50;w1441,-903,-5168,50;w1441,-960,-5044,50;w1441,-1045,-5114,50;c4767,1
#WL15;c1131,1;m758
=6,115,6
#LL15;w1441,-1436,-4686,;c5151,1;m766
?skip;w1441,-1256,-4618,;x28,29000,
#WL16;o12564,1,4881;a4881;U12564;m737
=6,124,4
#LL16;w1441,-1376,-4921,;t5151;n765;qc5151
#LL17;w1441,-2126,-4923,0;w1441,-1239,-4615,0;w1441,-1239,-4615,40;w1441,-1257,-4628,40;w1441,-1246,-4643,40;w1441,-1256,-4683,40;w1441,-1253,-4735,40;w1441,-1268,-4750,40;w1441,-1290,-4760,40;w1441,-1312,-4778,40;w1441,-1333,-4784,40;w1441,-1350,-4796,40;w1441,-1404,-4865,40;w1441,-1514,-4928,40;w1441,-1546,-4971,40;w1441,-1636,-4965,40;w1441,-1676,-4946,40;w1441,-1693,-4947,40;w1441,-1720,-4963,40;w1441,-1732,-4961,40;w1441,-1784,-4918,40;w1441,-1822,-4865,40;w1441,-1854,-4862,40;w1441,-1897,-4872,40;w1441,-1921,-4850,40;w1441,-1940,-4832,40;w1441,-1982,-4791,40;w1441,-2010,-4805,40;w1441,-2042,-4831,40;w1441,-2076,-4826,40;w1441,-2141,-4897,40;w1441,-2172,-4947,40;w1441,-2152,-4931,;o12564,1,4881;a4881;U12564;m737;l32
#l;w1441,-2043,-5104,0;w1441,-2043,-5104,35;w1441,-2095,-5086,35;w1441,-2045,-5029,35;w1441,-1972,-4941,35;w1441,-1902,-4930,35;w1441,-1915,-4967,35;w1441,-1968,-4988,35;w1441,-2001,-5029,35;w1441,-2020,-5064,35;c5062,1;l33
#WL18;h;b1638;Z1456,;U6948;r3566<MAGE
?MAGE;#WL18;Z1456,;r3566
=6,133,2
#LL18;w1456,38,-1300,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n238;qa4904,1151,5088,5147
=6,136,12
w1456,141,-1267,;a1102;n236
=6,149,28
#WL19;w1441,-2022,-5581,0;w1441,-1769,-5480,0;w1441,-1504,-5278,0;w1441,-1352,-5135,0;w1441,-1196,-5044,0;w1441,-1017,-4751,0;w1441,-872,-4603,0;w1441,-2022,-5581,100;w1441,-1769,-5480,40;w1441,-1504,-5278,60;w1441,-1352,-5135,60;w1441,-1196,-5044,60;c1151,1;m768;qo1151;l33
#o;l33
#LL19;w1441,-1818,-5043,30;qo5064,5147,4904
=6,180,8
#LL20;w1441,-2148,-4831,20;w1441,-2086,-4889,20;w1441,-2056,-4897,20;w1441,-2001,-4876,20;w1441,-1953,-4870,20;w1441,-1894,-4804,20;w1441,-1865,-4772,20;w1441,-1854,-4808,20;w1441,-1843,-4887,20;w1441,-1879,-4924,20;w1441,-1888,-5006,20;w1441,-1800,-5049,;c4904,1;n771
w1441,-1381,-4916,;t5088;n764;qc5088
#o;#LL21
=6,191,5
#WL22;s1099
w1444,156,-4372,;V;n772;qa1151
#LL22;w1444,198,-4422,;p42;f30;n773;S484,0
=6,199,20
?skip;#LL23;h;U6948;H}0;Z1413,;b484;S484,0
?skip;w1441,-2420,-5407,;f25;n745;S484,1;Z1413,]] },
    { "D", "30-31 Razorfen Kraul", 30, 31, "31-31 Gnomeregan", "", [[
#s;#WL1;s491
#W+;w1441,-3753,-6823,40;w1446,-3779,-7045,100;Z1446,;Z1413,
#WL2;w1446,-3779,-7043,;f30;n779;Z1413,
#W+;a1109
#LL1;w1413,-1781,-4480,0;w1413,-1781,-4480,40;w1414,-1661,-4459,;s491
c1109,1;m239;m240;qo1109
c1102,1;o17008,1,6522;a6522;m241;U17008
a1144;n242
c1144,1;qo1144;n242
t1144;n242;qc1144
c1221,1;U5880;U6684;n243;qo1221
#WL2;s378;Z1412,;Z1456,;Z1434,;r3566<MAGE
#WL2;w1413,-1881,-2384,;f25;n644;S380,0
#LL2;w1413,-2555,-387,;a1145;n646
?!WARRIOR;#WL3;w1413,-2596,-437,;f80;n650;S392,0
?WARRIOR;#WL3;w1413,-2596,-437,;f80;n650;S392,0;qo1718
?WARRIOR;#WL4;w1413,-2596,-437,;f23;n650;Z1454,
?WARRIOR;#W+;w1454,-4733,1955,;t1145;a1146;n780
?WARRIOR;#LL4;w1454,-4808,1971,;a1718;n366
?WARRIOR;#WL3;w1454,-4313,1676,;f80;n587;Z1454,1
#LL3;w1413,-3797,-985,;t1111;a1112;n781
w1413,-3697,-929,;t1221;n197;qc1221
=6,231,10]] },
    { "D", "31-31 Gnomeregan", 31, 31, "31-32 Hillsbrad/Arathi", "", [[
#WL1;s721
=6,241,8
w1434,460,-14461,;t2842;a2843;n792
w1434,460,-14461,;t2843;n792
w1434,458,-14468,;w1415,952,-6597,30
#LL1;w1415,991,-6566,20;w1415,1012,-6571,20;w1415,1019,-6583,20;w1415,1037,-6649,20;w1415,1096,-6656,;s721
#W+;o9308,1,2951
t2951
a2904;a1;n248
c2904,1;n248
#W+;o9326,1,2945;a2945;U9326;m249
c2841,2;c2841,1;m250;qo2841
o9326,1,2945;a2945;U9326;m249
t2945;a2949;i9326,1
#W+;s131
#LL2;w1426,-2084,-5447,80;w1426,-2202,-5275,30;w1426,-2288,-5198,30;w1432,-2357,-4895,30;w1432,-2538,-4798,;z1432;qo79974
=6,254,4
w1441,-2419,-5407,;f23;n745;Z1454,;r3567<MAGE
=6,260,3
w1454,-4460,1685,;o2842,1,;o1206,1,;n251;qd2945;qa2950
=6,263,5
=6,269,7
w1454,-4745,2038,;n244;t2949;qo2949
w1454,-4745,2038,;n244;a2950;t2950;qd2949;i2842,1;i1206,1
w1454,-4747,2036,;t2841;n802;qc2841
#o;X2841
=6,276,5
w1454,-4483,1775,;a95697;n138
=6,281,2]] },
    { "D", "31-32 Hillsbrad/Arathi", 31, 32, "32-33 Excavation Site: Wetlands", "", [[
=7,1,14
#W+;w1458,375,1464,15;qo6522
w1458,334,1288,;t6522;n165;qo6522
#WL2;w1458,420,1496,0;w1458,420,1496,12;w1458,455,1442,12;w1458,440,1419,12
w1458,405,1434,;t1109;n235;qc1109
#LL2;w1458,426,1404,;a96988;n283
=7,19,10
?!SHAMAN;#WL3;w1458,266,1567,;f13;n368;Z1424,
?SHAMAN;#W+;w1458,266,1567,;f10;n368;Z1421,
?SHAMAN;#WL4;qo63
?SHAMAN;#LL5;#WL4;w1421,1684,529,10;w1421,1693,514,8;qo63
?SHAMAN;#LL6;#WL4;#QL5;w1421,1850,423,15;qo63
?SHAMAN;#W+;#QL6;w1421,1850,423,;U6637;qo63
?SHAMAN;w1421,1833,422,;c63,1;m812;qo63
?SHAMAN;#LL4;w1421,1843,419,;t63;a100
=7,37,3
#LL7;w1424,-899,-6,;a509;n550
=7,41,3
w1424,-937,-39,;a96986;n280
#LL3;w1424,-977,-19,;a552;n814
=7,45,8
#WL8;c567,2;m575;qo567
#LL9;#W+;w1424,119,-503,;c532,2;m819;qd529
c532,1;c567,1;w1424,117,-488,;c532,4;w1424,122,-486,;c532,3;w1424,115,-491,;qd529;m820
#LL8;w1424,119,-503,;c532,2;m819;qd529
=7,57,2
#QL9;w1424,-929,-33,;t532;a539;n551;qd529
=7,60,5
#WL10;c546,1;qo546
=7,66,2
#l;#LL10;w1424,49,-720,0;w1424,49,-720,60;w1424,116,-788,60;w1424,71,-850,60;c567,3;m821;qd528
=7,69,2
#WL11;c556,1
c544,2;w1416,241,-186,;m264;c544,3;w1416,246,-214,;m265;c544,1;w1416,263,-205,;m266
#WL11;w1416,296,-181,6;w1416,314,-155,6
w1416,326,-167,;c93680,1;qo93680
#LL11;w1416,327,-179,6;w1416,319,-162,;c544,4;m267;m268
#l;w1416,223,-172,0;w1416,223,-172,40;w1416,304,-166,40;w1424,189,-239,40;c556,1;m269;m270;m271;m272
#l;#WL12;w1416,-388,71,0;w1416,-32,44,30;w1416,-76,-36,30;w1416,-70,-125,30;w1416,-206,-43,30;w1416,-416,-49,30;w1416,-388,71,30;o5810,1,;m823;m824;m567;m825;qo1136
=7,78,3
#o;#LL12
=7,82,6
t556;a557;n262;w1424,-905,-45,;t544;t93680;a545;n263;w1424,-901,-47,
=7,89,14
#l;#LL13;w1424,-1003,-923,0;w1424,-1003,-880,20;w1424,-950,-905,20;w1424,-964,-933,20;w1424,-1003,-923,20;c509,1
#WL14;w1424,-1198,-1267,150;G
#l;#LL14;w1424,-1214,-1204,0;w1424,-1214,-1204,25;w1424,-1145,-1204,25;w1424,-1128,-1274,25;w1424,-1162,-1279,25;w1424,-1206,-1287,25;w1424,-1192,-1300,25;w1424,-1221,-1340,25;w1424,-1228,-1320,25;w1424,-1237,-1333,25;w1424,-1256,-1318,25;w1424,-1244,-1307,25;w1424,-1265,-1302,25;w1424,-1250,-1291,25;w1424,-1232,-1270,25;w1424,-1216,-1279,25;c541,1;m834;c541,2;m835;c541,3;m836;c541,4;m837;c547,1;m834;m835;m836;G4
#WL15;w1424,-1739,-628,10
#WL15;w1417,-1735,-649,7
=7,108,2
#LL15;w1417,-1675,-712,;t79976;qo79976
=7,111,9
w1417,-3525,-912,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n847;qa672,671
?HUNTER;#WL16;w1417,-3528,-928,;n846;r17265
=7,122,2
qa95682;w1417,-3531,-997,;a95663;n252
w1417,-3552,-1005,;t655;a672;a671;n850
?HUNTER;#l;#LL16;w1417,-3361,-1034,0;w1417,-3102,-1068,0;w1417,-3334,-1373,0;w1417,-3361,-1034,40;w1417,-3102,-1068,40;w1417,-3334,-1373,40;r17265;m851;Z1417,1
?HUNTER;w1417,-3528,-928,;n846;r17265;Z1417,1
#WL17;c672,1;m852;m853;c97539,1;m851
=7,128,2
#l;#LL17;w1417,-2093,-814,0;w1417,-2093,-814,50;w1417,-2068,-767,50;w1417,-2011,-769,50;w1417,-1977,-793,50;w1417,-1983,-843,50;w1417,-2030,-874,50;w1417,-2068,-871,50;c671,1;m854;m855;m856
?skip;#l;w1417,-2093,-814,50;w1417,-2068,-767,50;w1417,-2011,-769,50;w1417,-1977,-793,50;w1417,-1983,-843,50;w1417,-2030,-874,50;w1417,-2068,-871,50;x32,0,]] },
    { "D", "32-33 Excavation Site: Wetlands", 32, 33, "33-34 City of Dalaran", "", [[
#WL1;c672,1;m852;m853;c97539,1;m851
#LL1;#W+;w1437,-2521,-2315,80;z1437
w1437,-2511,-2426,80;w1437,-2443,-2864,80;w1437,-2503,-3181,80;w1437,-2515,-3780,40;w1437,-2366,-3700,;t95663;a95682;n253
w1437,-2362,-3697,20;s16732;qo95682,95697
#WL2;qo95682;c95682,1;m254;c95682,2;m255;c95682,3;m256
#WL2;qo95697;c95697,1;m257;m258;m259
#LL2;qa95664;qn95664;o270866,1,95664;a95664;U270866;m260
qo95682;c95682,1;m254;c95682,2;m255;c95682,3;m256
qo95697;c95697,1;m257;m258;m259
z1437;Z1417,;Z1424,;Z1416,;Z1458,
qc95682;w1437,-2366,-3700,;t95682;n253
w1437,-2515,-3780,40;w1437,-2503,-3181,80;w1437,-2443,-2864,80;w1437,-2511,-2426,80;w1437,-2521,-2315,80;w1417,-2514,-2506,80;z1417;Z1424,;Z1416,;Z1458,
#LL3;#WL4;w1417,-3267,-1644,150
#WL4;m857
#W+;U253711;o253711,1,92707;a92707;m858
#l;#LL4;w1417,-3448,-1581,0;w1417,-3448,-1581,50;w1417,-3509,-1698,50;w1417,-3408,-1797,50;w1417,-3325,-1921,50;w1417,-3250,-1794,50;w1417,-3199,-1888,50;w1417,-3073,-1871,50;w1417,-3145,-1758,50;w1417,-3261,-1662,50;c677,3;m859;c677,2;m860;c677,1;m861
#l;w1417,-3378,-1336,0;w1417,-3378,-1336,60;w1417,-3278,-1341,60;w1417,-3433,-1256,60;w1417,-3356,-995,60;w1417,-3099,-1140,60;w1417,-3032,-1355,60;c672,1;m852;m853;c97539,1;m851
=7,139,2
#LL5;w1417,-3482,-947,;t674;a675;n848
=7,142,3]] },
    { "D", "33-34 City of Dalaran", 33, 34, "34-35 Shimmering Flats", "", [[
=7,145,3
w1424,-929,-33,;t541;a550;n551;qc541;G
#o;w1424,-929,-33,;a550;n551;qd541;G
a556;n262;w1424,-905,-45,;a544;a93680;n263;w1424,-901,-47,;qa556,544,93680
#o;qd544;a557;n262;w1424,-905,-45,;a545;n263;w1424,-901,-47,
#l;#WL1;w1416,-76,-36,0;w1416,-32,44,60;w1416,-76,-36,60;w1416,-70,-125,60;w1416,-206,-43,60;w1416,-416,-49,60;w1416,-388,71,60;o5810,1,;m823;m824;m567;m825;qo1136
w1416,-268,227,;U5810;c1136,1;m826;qo1136
#o;w1416,-268,227,;U5810;c1136,1;m826;qo1136;x{35,0,1
#o;#LL1
#WL2;c556,1
c544,2;w1416,241,-186,;m264;c544,3;w1416,246,-214,;m265;c544,1;w1416,263,-205,;m266
#WL2;w1416,296,-181,6;w1416,314,-155,6
w1416,326,-167,;c93680,1;qo93680
#LL2;w1416,327,-179,6;w1416,319,-162,;c544,4;m267;m268
#l;w1416,223,-172,0;w1416,223,-172,40;w1416,304,-166,40;w1424,189,-239,40;c556,1;m269;m270;m271;m272
#W+;s272
t556;a557;n262;w1424,-905,-45,;t544;t93680;a545;n263;w1424,-901,-47,
w1416,279,81,;c545,1;m272;c545,2;m273;c557,1;m273
#W+;s272
t545;n263;w1424,-903,-46,;t557;n262;w1424,-901,-47,
qd545;qd93680;w1424,-905,-46,;a92434;n274
qo92434;w1416,526,380,;t92434;a96984;n275
qd92434;w1416,526,380,;a96984;n275
w1416,545,393,20;s16560
a96987;n276
#WL3;qo96988;c96988,1;m277
qo96986;c96986,1;m278
qo96987;c96987,1
#LL3;qo96984;c96984,1;m279
qo96988;c96988,1;m277
qc96987;t96987;n276
#WL4;k
w1424,-937,-39,;t96986;n280;qc96986
qc96984;w1424,-905,-46,;t96984;a97287;n274
#o;#LL4;qo97287;w1416,386,380,;t97287;n281
?MAGE;#WL5;Z1458,;i17031,1
?!MAGE;#W+;w1424,-858,3,;f11;n548;Z1458,
#LL5;w1458,261,1561,;t1164;n808
=7,157,18
qc96988;w1458,426,1404,;t96988;n283
=7,175,6
?DRUID;#WL6;Z1450,
?DRUID;#o;w1450,-2594,7867,;r22568;n684;x{32,0,1
?DRUID;#LL6;w1450,-2594,7867,;r1823;n684;x{34,0,1
=7,184,6]] },
    { "D", "34-35 Shimmering Flats", 34, 35, "35-37 Northern Stranglethorn", "", [[
?skip;w1441,-2444,-5454,;a5361;n738;x{32,0,1
=8,2,26
w1441,-3753,-6823,40;w1446,-3779,-7045,100;Z1446,
#WL3;w1446,-3780,-7045,;f22;n779;Z1456,;r3566<MAGE
=8,34,2
?MAGE;w1456,254,-996,;r8492;n883;x{34,0,1
?MAGE;#o;w1456,254,-996,;r8495;n883;x{36,0,1
qo95664;w1456,-222,-1082,;t95664;a98823;n261
#o;qd95664;w1456,-222,-1082,;a98823;n261
?DRUID;w1456,-281,-1039,;r1823;n595;x{34,0,1
?DRUID;#o;w1456,-281,-1039,;r1823;n595;x{36,0,1
w1456,-126,-1413,;t1136;n732;qc1136
#o;#WL4;qd1136
?HUNTER;w1456,-100,-1454,;r13552;n591;x{34,0,1
?HUNTER;#o;w1456,-100,-1454,;r14284;n591;x{36,0,1
?HUNTER;w1456,-48,-1434,;r24560;n592;x{36,0,1
?WARRIOR;w1456,-84,-1445,;r11554;n593;x{34,0,1
?WARRIOR;#o;w1456,-84,-1445,;r1680;n593;x{36,0,1
?SHAMAN;w1456,278,-997,;r16314;n600;x{34,0,1
?SHAMAN;#o;w1456,278,-997,;r10412;n600;x{36,0,1
?PRIEST;w1456,260,-1007,;r2767;n882;x{34,0,1
?PRIEST;#o;w1456,260,-1007,;r15264;n882;x{36,0,1
?MAGE;w1456,282,-968,;r3566;n733
?PALADIN;w1456,254,-950,;r642;n599;x{34,0,1
?PALADIN;#o;w1456,254,-950,;r2495;n599;x{36,0,1
w1456,141,-1267,;t1102;n236;qc1102
?!Scourge;w1456,157,-1176,;a1049;n294;DSM
#W+;z1412
#W+;w1412,8,-445,30;w1412,54,-418,20;w1412,27,-396,20;w1412,120,-367,20;w1412,378,-593,100
qo98823;w1412,423,-659,;t98823;n130
#W+;z1456
#W+;w1456,26,-1197,;f25;n604;Z1413,
w1413,-2555,-387,;t1148;a1184;n646
#WL5;w1413,-2596,-437,;f80;n650;S392,0
w1413,-3729,-835,;t1178;a1180;n941
?SHAMAN;w1413,-4048,-1345,;t96;n782
#o;X1144
#o;X1221
#o;X1102
#o;X1109
#o;X95663
#o;X95682
#o;X95697
#o;X92434
#o;X96984
#o;X96987
#o;X96986
#o;X96988
#o;X97287]] },
    { "D", "35-37 Northern Stranglethorn", 35, 37, "37-38 Dustwallow Marsh", "", [[
=10,1,20
qc95697;w1454,-4483,1775,;t95697;n138
w1454,-4735,1953,;t1184;n780;qo1184
=10,23,12
a583;n950;w1434,-55,-11617,;t583;t5762;a194;n951;w1434,-55,-11629,;a185;n952;w1434,-52,-11621,;a190;n953;w1434,-48,-11618,
=10,36,44
#o;w1434,499,-14457,;t79235;a79236;n978;qo79235
#o;w1434,499,-14457,;a79236;n978;qd79235
#o;w1434,495,-14452,;o4600,1,79236;n979;qd79235
#o;w1434,499,-14457,;t79236;a79242;n978;qd79235
#o;w1434,460,-14465,;n247;t2904;qc2904
=10,84,78]] },
    { "D", "37-38 Dustwallow Marsh", 37, 38, "Razorfen Downs", "", [[
#o;l39
=11,2,31
#s;#WL6;s722
=11,34,8]] },
    { "D", "38-38 Razorfen Downs", 38, 38, "38-39 Alterac/Arathi", "", [[
#o;#W+;w1454,-4313,1676,;f77;n587;Z1454,1
#WL1;w1413,-2069,-4486,200
#WL1;a3341;a6521;n284;n165;qd6522
#o;#WL1;a3341;n284;qa6522
#W+;w1413,-2069,-4486,50;w1413,-2132,-4592,50;w1413,-2261,-4648,50;c6521,1;m287;qo6521
w1413,-2344,-4802,;a6626;n288
#W+;c6626,1;m289;c6626,2;m290;c6626,3;m291;qo6626
#l;w1413,-2299,-4853,0;w1413,-2261,-4648,0;w1413,-2132,-4592,0;w1413,-2069,-4486,0;w1413,-2299,-4853,50;w1413,-2261,-4648,50;w1413,-2132,-4592,50;w1413,-2069,-4486,50;c6521,1;m287;qo6521
#l;w1413,-2264,-4624,0;w1413,-2264,-4624,70;w1413,-2256,-4507,70;w1413,-2227,-4384,70;w1413,-2085,-4481,70;w1413,-2134,-4616,70;c6626,1;m289;c6626,2;m290;c6626,3;m291;qo6626
w1413,-2344,-4802,;t6626;n288;qc6626
#LL1;w1413,-2368,-4676,0;w1413,-2368,-4676,30;w1414,-2533,-4663,;s722
a3523;t3523;a3525;a1;n292
c3525,1;n292;qo3525
t3525;qc3525
c3341,1;m293;qo3341
?DRUID;#WL2;Z1450,
?DRUID;#o;w1450,-2594,7867,;r5201;n684;x{38,0,1
?DRUID;#LL2;w1450,-2594,7867,;r9634;n684;x{40,0,1
=11,60,7
?ROGUE;w1454,-4271,1811,;V;n942;Z1454,1
=11,68,20
?Tauren;#o;#WL3;w1454,-4314,1676,;f22;Z1456,;n587;x{40,0,1;M{90
?Tauren;#o;#W+;s222;x{40,0,1;M{90
?Tauren;#o;#LL3;w1412,-400,-2276,;r132245;V;x{40,0,1;M{90;n1028;n1029
=11,91,2
#s;#WL4;s796;DSM
=11,94,6
?MAGE;w1458,163,1665,;t3341;n284;qc3341
?MAGE;w1458,79,1777,;o17031,2,;n534;Z1458,1
#WL5;w1458,375,1464,15;DSM
#o;w1458,334,1288,;t6521;n165;qc6521;DSM
#LL5;w1458,334,1288,;a1048;n165;DSM
=11,105,4
#LL4;w1415,-695,2841,30;w1415,-811,2893,;s796;Z304,;Z305,;DSM
?!Scourge;#WL6;c1049,1;DSM
#WL7;c1113,1;qo1113;DSM
#LL6;c1048,4;c1048,3;c1048,1;c1048,2;qo1048;m295;m296;m297;m298;DSM
?!Scourge;#LL7;c1049,1;qo1049;DSM
?MAGE;#WL8;Z1458,;DSM
?!MAGE;#W+;z1420;DSM
=11,115,2
#LL8;w1458,334,1288,;t1048;qc1048;n165;DSM
=11,118,2]] },
    { "D", "38-39 Alterac/Arathi", 38, 39, "39-40 Badlands", "", [[
=12,1,6
w1458,163,1665,;t3341;n284;qc3341
=12,8,30
#o;X6626
#o;X3341
?!Scourge;#o;X1049;DSM
=12,42,8
#o;#LL1
=12,50,7
=12,61,7
#LL6;#WL7;w1424,-858,3,;f17;n548;Z1417,
=12,70,89]] },
    { "D", "39-40 Badlands", 39, 40, "40-41 Stranglethorn Vale", "", [[
#o;#W+;w1417,-2503,-2250,50
#o;w1437,-2801,-2339,;S308,0;qo79242
#o;#W+;w1417,-4247,-1849,;c79242,1;n1079
#o;w1417,-4247,-1849,;o212347,1,79242;m1079;qo79242
#o;w1417,-4256,-1796,;t79242;qo79242
#o;w1417,-4090,-2009,;S308,1;qd79242
#o;#WL1;z1437;qd79242
=13,8,64]] },
    { "D", "40-41 Stranglethorn Vale", 40, 41, "41-400_41-41 Swamp of Sorrows", "", [[
=14,1,25
?skip;#o;X709
?skip;#o;X2202
?skip;#o;X2418
=14,29,35]] },
    { "D", "41-400_41-41 Swamp of Sorrows", 41, 41, "41-43 Tanaris/Dustwallow", "", [[
=15,1,71
#WL12;w1413,-3770,-898,;f22;n653;Z1456,;r3566<MAGE
?MAGE;#WL12;Z1456,;r3566
=15,76,26
#o;#LL12]] },
    { "D", "41-43 Tanaris/Dustwallow", 41, 43, "43-44 Feralas", "", [[
?Tauren;#o;#W+;z1456;Z1412,1
#WL1;w1456,26,-1197,;F1157;n604;Z1446,
=17,4,2
#LL1;w1446,-3841,-7158,;B1158;n1159;b976;qa1690
=17,7,6
#WL2;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,10,;m1164;m1165;qo379
#WL2;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,5,;m1164;m1165;qn379
#LL2;w1446,-4842,-6905,;a3520;n326
=17,16,3
#l;#LL3;w1446,-4650,-7216,0;w1446,-4650,-7216,60;w1446,-4609,-7316,60;w1446,-4582,-7386,60;w1446,-4315,-7014,60;w1446,-4390,-6952,60;c1690,1;m1164;c1690,2;m1165;o8483,5,;m1164;m1165;qn379
=17,20,18
#o;#WL4;i5866,1
#WL4;h;U6948;H}0;b976
#W+;w1441,-3753,-6823,40;w1446,-3779,-7045,100;H{0
#LL4;#WL5;w1446,-3779,-7043,;F641;n779;Z1445,
=17,42,2
#LL5;w1445,-2933,-3132,;a1168;n1173
#WL6;c1205,1;m1174
=17,46,2
#WL7;c1168,1;m1181;c1168,2;m1182
#WL7;c1169,1;c1169,2;m1183;m1184
#LL6;w1445,-3311,-4343,;c1166,1
w1445,-3007,-4329,;c1166,2
#LL7;#WL8;w1445,-2986,-4351,12
=17,53,2
#l;#LL8;w1445,-2941,-4430,0;w1445,-2941,-4430,15;w1445,-3001,-4417,15;w1445,-2986,-4378,15;w1445,-2932,-4392,15;c1168,3;m1185
#W+;c1169,1;c1169,2;m1183;m1184
#l;#LL9;w1445,-3027,-4341,0;w1445,-3027,-4341,80;w1445,-3223,-4356,80;w1445,-3318,-4349,80;c1168,1;m1181;c1168,2;m1182
#l;w1445,-3369,-4913,0;w1445,-3500,-4863,60;w1445,-3447,-4917,60;w1445,-3369,-4913,60;w1445,-3284,-4881,60;w1445,-3196,-4859,60;w1445,-3184,-4777,60;w1445,-3204,-4689,60;w1445,-3369,-4913,60;c1169,1;c1169,2;m1183;m1184
#W+;c1205,1;m1174
w1445,-3391,-4032,;a2846;n330
=17,61,7
#o;#LL10
#WL11;h;U6948;H}0;Z1446,;b976
#WL11;w1445,-2842,-3149,;f40;n642;Z1445,1;H{0
=17,71,9
#l;#LL11;w1446,-4434,-7531,60;w1446,-4491,-7476,60;w1446,-4561,-7406,60;w1446,-4629,-7335,60;w1446,-4630,-7410,60;w1446,-4595,-7454,60;w1446,-4529,-7494,60;w1446,-4491,-7511,60;w1446,-4424,-7563,60;w1446,-4382,-7589,60;w1446,-4328,-7642,60;w1446,-4280,-7688,60;w1446,-4328,-7642,60;w1446,-4382,-7589,60;w1446,-4424,-7563,60;w1446,-4491,-7511,60;w1446,-4529,-7494,60;w1446,-4590,-7596,60;w1446,-4511,-7623,60;w1446,-4417,-7650,60;w1446,-4511,-7623,60;w1446,-4590,-7596,60;w1446,-4649,-7551,60;w1446,-4679,-7498,60;w1446,-4655,-7423,60;w1446,-4647,-7366,60;w1446,-4631,-7335,60;w1446,-4631,-7335,0;c2781,1;m1192
=17,81,4
#s;#WL12;s1337;DULDA
=17,86,25
#WL12;o7666,1,2283;DULDA
#WL13;c2202,1;qo2202;DULDA
w1415,-3004,-6121,25;w1415,-3057,-6200,;c709,1;qo709;DULDA
#LL13;w1415,-2941,-6130,20;w1415,-2899,-6130,12;w1415,-2931,-6198,;c2342,1;qo2342;DULDA
#W+;c2202,1;qo2202;DULDA
#LL12;w1415,-2955,-6069,;s1337;DULDA
=17,117,4
#W+;z1418;DULDA
=17,122,5]] },
    { "D", "43-44 Feralas", 43, 44, "44-45 Southern Stranglethorn", "", [[
=18,1,115]] },
    { "D", "44-45 Southern Stranglethorn", 44, 45, "45-46 Swamp of Sorrows", "", [[
=19,1,87]] },
    { "D", "45-46 Swamp of Sorrows", 45, 46, "46-48 Tanaris", "", [[
=20,1,44]] },
    { "D", "46-48 Tanaris", 46, 48, "48-48 Zul'Farrak", "", [[
=21,1,71
w1446,-4841,-6903,;a3527;n326;qd3520
=21,73,19]] },
    { "D", "48-48 Zul'Farrak", 48, 48, "48-49 The Hinterlands", "", [[
#s;#WL1;s978
#WL2;h;U6948;b976;S976,0;H}0
#WL2;s976;H{0
=21,95,4
#o;#LL2
w1446,-3766,-7198,;a3042;n331
w1446,-3839,-7187,;a2768;n332
w1446,-3777,-7106,;a2865;n333
#WL1;a2770
#LL1;w1446,-2904,-6831,40;w1446,-2891,-6788,;s978
#WL3;c3042,1;qo3042
#W+;c2865,1;qo2865
c3527,1;m335;qo3527
c2865,1;qo2865
#W+;o8444,1,;qo2768;m336
c2768,1;qo2768
c2846,1;c3527,2;m337;qo2846;qo3527
#o;c2846,1;m337;qo2846
#o;c3527,2;m337;qo3527
#LL3;c2770,1;m338;qo2770
c3042,1;qo3042
#WL4;h;U6948;H}0;b976;S976,0
#o;#WL4;s976;H{0;b976
w1446,-3766,-7198,;t3042;n331;qc3042
w1446,-3839,-7187,;t2768;n332;qc2768
w1446,-3777,-7106,;t2865;n333;qc2865
w1446,-3834,-7186,;a864;n332;qd654
#W+;w1446,-4841,-6903,100
w1446,-4841,-6903,;t3527;n326;qc3527
w1446,-4841,-6903,;a4787;n326;qd3527
#W+;z1441
w1441,-3872,-6229,;t2770;n334;qc2770
#o;X2770
#o;#LL4
#WL5;w1446,-3779,-7043,;F641;n779;Z1445,
=21,131,2
#LL5;w1445,-2923,-3188,;t1171;a1172;n1172;qd1169
=21,134,3
w1445,-3391,-4032,;t2846;n330;qc2846
w1445,-3521,-4669,;x47,118800,
#WL6;k;O
#WL6;w1445,-2870,-3108,30;s496;G
#LL6;w1445,-2925,-3191,;t1172;n1172;qd1169
=21,142,3
?MAGE;#WL7;Z1456,;qo2967;DULDA
?!MAGE;#WL7;w1445,-2842,-3149,;f22;n642;Z1445,1;qo2967;DULDA
?!MAGE;#o;#WL7;w1446,-3779,-7043,;f22;n779;Z1446,1;qo2967;DULDA
?!MAGE;#o;#WL7;w1446,-3779,-7043,;f22;n779;Z1441,1;qo2967;DULDA
=21,149,14
#o;#LL7
=21,164,2
?!MAGE;#o;#WL8;w1446,-3779,-7043,;f23;n779;Z1441,1
?!MAGE;#o;#WL8;w1446,-3779,-7043,;f23;n779;Z1446,1
=21,168,30
#o;X2846;qo2846
#o;X3527;qo3527
#o;X2768;qo2768
#o;X3042;qo3042
#o;#LL8]] },
    { "D", "48-49 The Hinterlands", 48, 49, "49-50 Maraudon", "", [[
=22,1,130
#s;#WL24;s2100
=22,132,21
w1446,-3793,-7191,;t2661;a2662;t2662;n1286;qd2641
?skip;w1446,-3793,-7191,;o8529,60,;n1286;qd2662;S976,1
#o;X2641
w1446,-4841,-6903,;t4787;n326;qc4787]] },
    { "D", "49-50 Maraudon", 49, 50, "50-50 Feralas", "", [[
#WL1;w1446,-3779,-7043,;f38;n779;Z1444,;Z1443,
w1443,3189,-1656,;a7029;n340
w1443,3025,-1876,;a7064;n343
#l;#LL1;w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,1964,-2146,0;a7067;n344
w1443,1437,-736,;a7028;n345
w1443,2890,-1420,0;w1414,2924,-1422,;z1414
#WL2;c7028,1;qo7028
o17757,1,7067;m346;qo7067
#W+;c7068,1;m347;m348;qo7068
#l;w1414,2910,-1254,20;w1414,2943,-1276,30;w1414,2910,-1254,0;o17762,1,7067;U17757;m349;m350;qo7067
#l;w1414,3035,-1159,60;w1414,6483,-1174,60;w1414,3035,-1159,0;c7068,1;m347;m348;qo7068
w1414,2900,-1361,;o17761,1,7067;U17757;m351;m352;qo7067
w1414,2799,-1459,;a7044;n353
w1414,2741,-1516,;c7029,2;U17693;qo7029
#l;w1414,2715,-1508,70;w1414,2667,-1351,60;w1414,2623,-1358,20;w1414,2667,-1351,0;o17763,1,7067;U17757;m354;m355;qo7067
#LL2;w1414,2617,-1480,;s2100
#WL3;c7028,1;qo7028
#W+;c7029,1;U17696;qo7029
o17765,1,7067;U17757;m356;m357;qo7067
c7029,1;U17696;qo7029
c7044,2;m1356;c7044,1;m1357;qo7044
o17764,1,7067;U17757;m358;m359;qo7067
c7067,1;U17761;U17762;U17763;U17764;U17765;i17761,1;i17762,1;i17763,1;i17764,1;i17765,1;qo7067
t7044;qc7044;m360;n361
a7046;n361;qd7044
qd7044
c7046,1;qd7044
t7046;qd7044;n361
c7064,1;m362;qo7064
#LL3;a7066;n363
c7028,1;qo7028
#WL4;z1443
w1443,1437,-736,;t7028;n345;qc7028
#l;w1443,2274,-2094,50;w1443,2120,-2155,70;w1443,1964,-2146,50;w1443,1964,-2146,0;t7067;n344;qc7067
w1443,3025,-1876,;t7064;n343;qc7064
#LL4;w1443,3189,-1656,;t7029;n340;qc7029
h;U6948;b976;S976,0
w1446,-3850,-7168,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1168;S976,1
w1446,-3827,-7205,;n1310;qo3568
?skip;w1446,-3827,-7205,;n1310;D!MARA;qo3568
w1446,-3779,-7043,;F1198;n779;Z1444,
#o;X7029;qo7029
#o;X7064;qo7064
#o;X7067;qo7067
#o;X7028;qo7028
#o;X7068;qo7068
#o;X7044;qo7044]] },
    { "D", "50-50 Feralas", 50, 50, "50-51 Stranglethorn/Blasted Lands", "", [[
=23,1,74]] },
    { "D", "50-51 Stranglethorn/Blasted Lands", 50, 51, "51-52 Searing Gorge/Burning Steppes", "", [[
=24,1,59]] },
    { "D", "51-52 Searing Gorge/Burning Steppes", 51, 52, "52-53 Azshara", "", [[
=25,1,89]] },
    { "D", "52-53 Azshara", 52, 53, "53-54 Felwood", "", [[
=26,1,90]] },
    { "D", "53-54 Felwood", 53, 54, "54-55 Un'Goro Crater", "", [[
=27,1,73]] },
    { "D", "54-55 Un'Goro Crater", 54, 55, "55-56 Felwood/Winterspring", "", [[
=28,1,13
w1449,-1557,-6274,;c4285,1;qo4285
#WL3;w1449,-1420,-6297,40;w1449,-1428,-6401,40;w1449,-1561,-6376,40;w1449,-1709,-6475,40;c4145,3;m411
=28,16,108]] },
    { "D", "55-56 Felwood/Winterspring", 55, 56, "56-57 Blackrock Depths", "", [[
=29,1,26
#W+;z1435;DST
=29,28,155
?HUNTER;#o;w1454,-4607,2101,;r14322;n383;x{58,0,1
?skip;w1454,-4376,1628,;n685;qd2641<!MAGE]] },
    { "D", "56-57 Blackrock Depths", 56, 57, "57-59 Western PL/Eastern PL", "", [[
w1454,-4376,1628,;o10575,1,4022;qd3481;n685
?!MAGE;w1454,-4439,1634,;B135;n164;Z1454,1;b1637
#W+;z1411
w1411,-4649,1322,40;z1434;Z1418,;Z1428,;Z1427,
#WL2;w1434,147,-12415,;F1197;n977;Z1418,;Z1427,;Z1428,
w1418,-2173,-6677,;a4081
w1418,-2162,-6690,;a3906;m426
w1418,-2151,-6682,;a7201;a4134;n427;qd3906
w1418,-2151,-6682,;a4134;n427
#LL1;w1418,-2155,-6682,;a4061;n428
w1418,-2178,-6632,;f70;n429;Z1428,
w1428,-2175,-7498,;a4123;n430
w1428,-2202,-7460,;a4136;n431
#l;w1428,-2240,-7898,0;w1428,-2104,-7713,60;w1428,-1949,-7741,60;w1428,-1820,-7797,60;w1428,-2000,-7815,60;w1428,-2122,-7874,60;w1428,-2240,-7898,60;c4061,1;m432
w1428,-3051,-7647,;a4022;t4022;i10575,1;n433;qd3481
w1428,-3051,-7647,;o10575,1,4022;a4022;t4022;n433;qa4022
w1428,-3051,-7647,;a4024;n433;qd4022
#WL2;s25
w1415,-1116,-7596,;a3801;t3801;a3802;n434
#LL2;w1415,-1040,-7509,;a7848;n435
c3906,1;m436;qo3906
#LL3;s1584
c4081,1;m437;c4081,2;m438;c4081,3;m439;qo4081
#WL4;h
w1418,-2162,-6690,;t3906;m426;qc3906
w1418,-2162,-6690,;a3907;m426;qd3906
w1418,-2155,-6682,;t4061;n428;qc4061
w1418,-2155,-6682,;a4062;n428;qd4061
w1418,-2224,-6678,;t4081;n440;qc4081
w1418,-2227,-6681,;a3981;n441;qd3906
w1418,-2178,-6665,;a4082;qd4081
#LL4;w1418,-2725,-6634,;t4062;a4063;n442;qd4061
#LL5;s1584
#WL6;c7201,1;qo7201
c4123,1;qo4123
c3802,1;n443;qo3802
c3907,1;n444;qo3907
t3802;qc3802
#W+;c4082,1;m445;c4082,2;m446;c4082,3;m447;qo4082
U11231;c4024,1;m448;qo4024
c4082,1;m445;c4082,2;m446;c4082,3;m447;qo4082
t3981;a3982;a1;n449
c3982,1;n449;qd3981
t3982;a4001;n449;qd3981
#LL6;c4001,1;n450;qd3981
#W+;h
w1454,-4126,1920,;t4001;a4002;n163;qd3982
w1454,-4126,1920,;c4002,1;n163;qd3982
w1454,-4126,1920,;t4002;a4003;n163;qd3982
#WL7;h
w1418,-2162,-6690,;t3907;m426;qc3907
w1418,-2151,-6682,;t7201;n427;qc7201
w1418,-2224,-6678,;t4082;n440;qc4082
#LL7;s1584
#WL8;c7201,1;qo7201
c4063,1;m451;c4063,2;m452
#W+;c4134,1;n453;qo4134
c4136,1;n454;qo4136
c4134,1;m453;qo4134
c7848,1;qo7848
c4003,1;m1627;qo4003
t4003;a4004;n455;qc4003
#LL8;a4004;n455;qd4003
#WL9;h
w1418,-2151,-6682,;t4134;n427;qc4134
w1418,-2151,-6682,;t7201;n427;qc7201
#LL9;w1418,-2725,-6634,;t4063;n442;qd4062
w1418,-2178,-6632,;f70;n429;Z1428,
w1428,-2175,-7498,;t4123;n430;qc4123
w1428,-2202,-7460,;t4136;n431;qc4136
w1428,-3051,-7647,;t4024;n433;qc4024
w1415,-1040,-7509,;t7848;n435;qc7848
#W+;h
w1454,-4126,1920,;t4004;n163;qd4003]] },
    { "D", "57-59 Western PL/Eastern PL", 57, 59, "59-59 Winterspring/Silithus I", "", [[
?MAGE;Z1458,
?MAGE;w1458,56,1814,;r10157;n863;x{56,0,1
?MAGE;#o;w1458,56,1814,;r10054;n863;x{58,0,1
?MAGE;w1458,79,1777,;o17031,2,;n534
?!MAGE;#W+;z1411;Z1411,
?!MAGE;w1411,-4649,1322,40;z1420;Z1422,;Z1423,;Z1458,
=30,1,88
#W+;w1423,-2479,2675,80
?skip;#W+;w1423,-3253,2682,0;w1423,-2819,2716,0;w1423,-3253,2682,40;w1423,-3131,2742,40;w1423,-3088,2708,40;w1423,-3029,2758,40;w1423,-2943,2691,40;w1423,-2910,2747,40;w1423,-2819,2716,40;w1423,-2611,2567,40;U8529;qd2641
=30,90,45
=30,136,54]] },
    { "D", "59-59 Winterspring/Silithus I", 59, 59, "59-60 Winterspring/Silithus II", "", [[
#W+;s2255
=31,3,152]] },
    { "D", "59-60 Winterspring/Silithus II", 59, 60, "", "", [[
=32,1,24]] },
    { "F", "01-06 Durotar", 1, 6, "06-10 Durotar", "", [[
w1411,-4251,-607,;a4641;n1701
?WARRIOR/SHAMAN/WARLOCK/MAGE/PRIEST;#W+;w1411,-4281,-720,30<WARLOCK/MAGE/PRIEST;w1411,-4299,-495,30<WARRIOR/SHAMAN;m1702;M}0.01
?WARLOCK;a1485;n1703
?WARRIOR/SHAMAN;w1411,-4214,-566,;V;n1704;M}0.01
w1411,-4198,-606,12<!WARRIOR !SHAMAN;w1411,-4199,-602,12<WARRIOR/SHAMAN;w1411,-4186,-600,;t4641;a788;n1705
?WARRIOR/SHAMAN;w1411,-4198,-606,10;w1411,-4230,-639,<WARRIOR;w1411,-4204,-624,<SHAMAN;r6673<WARRIOR;r8017<SHAMAN;n1706<WARRIOR;n1707<SHAMAN
?WARLOCK;#WL1;w1411,-4158,-601,12;w1411,-4143,-594,12;w1411,-4121,-590,12;w1411,-4112,-607,12;M{0.01
?WARLOCK;#W+;w1411,-4158,-601,12;w1411,-4143,-594,12;w1411,-4121,-590,12;w1411,-4107,-604,12;M}0.01
?WARLOCK;w1411,-4107,-604,;V;n1708;M}0.01
?WARLOCK;#LL1;w1411,-4112,-607,;r348;n1709
?HUNTER/MAGE/PRIEST;w1411,-4214,-565,;o159,10,6394<!HUNTER;o2512,1000,6394<HUNTER;n1704;M{0.005<!HUNTER;M{0.0040<HUNTER
?WARLOCK;w1411,-4214,-565,;o159,5,6394;n1704;M{0.0025
?skip;#WL2;c97279,1
?WARLOCK;#W+;w1411,-4266,-563,25;c788,1;m1702
?WARLOCK;w1411,-4358,-180,100;qo1485
?WARLOCK;#l;w1411,-4282,-251,0;w1411,-4282,-251,40;w1411,-4317,-258,40;w1411,-4351,-251,40;w1411,-4386,-257,40;w1411,-4384,-216,40;w1411,-4419,-221,40;w1411,-4458,-205,40;w1411,-4406,-190,40;w1411,-4410,-170,40;w1411,-4376,-197,40;w1411,-4360,-177,40;w1411,-4330,-196,40;w1411,-4320,-169,40;w1411,-4303,-186,40;w1411,-4281,-149,40;c1485,1;m1710
#WL3;w1411,-4266,-563,35<!WARLOCK;w1411,-4283,-513,45<!WARLOCK;c788,1;m1702
w1411,-4109,-398,;a790;n1711
#LL3;w1411,-4109,-546,;c790,1;m1712
w1411,-4109,-398,;t790;a804;n1711
#l;w1411,-4146,-484,0;w1411,-4146,-484,40;w1411,-4179,-474,40;w1411,-4218,-480,40;w1411,-4253,-484,40;w1411,-4284,-517,40;w1411,-4318,-517,40;w1411,-4350,-510,40;w1411,-4380,-516,40;w1411,-4380,-484,40;w1411,-4353,-446,40;w1411,-4386,-413,40;w1411,-4385,-383,40;w1411,-4383,-347,40;w1411,-4350,-314,40;w1411,-4315,-287,40;w1411,-4282,-322,40;w1411,-4240,-315,40;w1411,-4214,-310,40;w1411,-4184,-349,40;w1411,-4184,-382,40;w1411,-4183,-410,40;w1411,-4183,-449,40;c788,1;m1702
?WARLOCK;#l;w1411,-4146,-484,0;w1411,-4146,-484,40;w1411,-4179,-474,40;w1411,-4218,-480,40;w1411,-4253,-484,40;w1411,-4284,-517,40;w1411,-4318,-517,40;w1411,-4350,-510,40;w1411,-4380,-516,40;w1411,-4380,-484,40;w1411,-4353,-446,40;w1411,-4386,-413,40;w1411,-4385,-383,40;w1411,-4383,-347,40;w1411,-4350,-314,40;w1411,-4315,-287,40;w1411,-4282,-322,40;w1411,-4240,-315,40;w1411,-4214,-310,40;w1411,-4184,-349,40;w1411,-4184,-382,40;w1411,-4183,-410,40;w1411,-4183,-449,40;x3,685,;m1702
#o;#LL2
?skip;w1411,-4260,-404,;c97279,1
?WARLOCK;#WL4;m1702;M}0.01
?ROGUE;#LL5;w1411,-4214,-565,;V;n1704
?WARLOCK;#LL4;w1411,-4214,-624,;t1485;a1499;n1703
?WARLOCK;w1411,-4228,-629,;t1499;a794;n1713
#LL6;w1411,-4198,-606,12<WARLOCK;w1411,-4199,-602,12<!WARLOCK;w1411,-4186,-600,;t788<SHAMAN;t2<SHAMAN;t788<!SHAMAN;a789;a2383<Orc WARRIOR;a3065<Troll WARRIOR;a3082<Troll HUNTER;a3083<Troll ROGUE;a3084<Troll SHAMAN;a3085<Troll PRIEST;a3086<Troll MAGE;a98575<Troll WARLOCK;a3087<Orc HUNTER;a3088<Orc ROGUE;a3089<Orc SHAMAN;a3090<Orc WARLOCK;a98576<Orc MAGE;t804<SHAMAN;t1<SHAMAN;t804<!SHAMAN;n1705
?ROGUE;#WL7;w1411,-4158,-601,12;w1411,-4145,-589,12
?ROGUE;w1411,-4145,-589,;t3083<Troll ROGUE;t3088<Orc ROGUE;r53;n1714;M{0.04;x{4,0,1
?ROGUE;#LL7;w1411,-4145,-589,;t3083<Troll ROGUE;t3088<Orc ROGUE;n1714
#o;w1411,-4102,-589,;t97279;n1715;qc97279
#o;X97279
?SHAMAN;#o;w1411,-4103,-589,;V;n1715;e;e
?SHAMAN;#o;w1411,-4103,-589,;o2132,1,5441;M{0.0097;e;e;n1715
?ROGUE/WARRIOR;w1411,-4106,-593,;r2575;o2901,1,792;n1716
?WARLOCK;w1411,-4107,-604,;V;n1708;M}0.01
?WARLOCK;#LL8;w1411,-4112,-607,;t3090<Orc WARLOCK;t98575<Troll WARLOCK;r172;n1709
#LL9;w1411,-4222,-562,0;a4402;n1717
?!ROGUE !SHAMAN;w1411,-4214,-565,;o159,15,6394<!ROGUE !WARRIOR !HUNTER !SHAMAN;o2512,1000,6394<HUNTER;V;n1704;M}0.1<ROGUE/WARRIOR;i159,{15<!ROGUE !WARRIOR !HUNTER !SHAMAN
?SHAMAN;#QL9;w1411,-4204,-624,;t3084<Troll;t3089<Orc;n1707
?MAGE;#QL9;w1411,-4210,-625,;t3086<Troll MAGE;t98576<Orc MAGE;r1459;n1718
?!WARLOCK;#QL9;w1411,-4228,-629,;a792;n1713
?HUNTER;w1411,-4228,-635,;t3082<Troll;t3087<Orc;n1719
?WARRIOR;w1411,-4230,-639,;t2383<Orc;t3065<Troll;n1706
?WARLOCK;#QL9;w1411,-4322,-612,;a5441;n1720
#WL10;c4402,1
#WL11;w1411,-4341,-628,20;w1411,-4376,-508,45;w1411,-4467,-507,45;c5441,1;n1721;U16114
?!WARLOCK;#WL12;c789,1;m1722
?!WARLOCK;#l;#LL12;w1411,-4282,-251,0;w1411,-4282,-251,40;w1411,-4317,-258,40;w1411,-4351,-251,40;w1411,-4386,-257,40;w1411,-4384,-216,40;w1411,-4419,-221,40;w1411,-4458,-205,40;w1411,-4406,-190,40;w1411,-4410,-170,40;w1411,-4376,-197,40;w1411,-4360,-177,40;w1411,-4330,-196,40;w1411,-4320,-169,40;w1411,-4303,-186,40;w1411,-4281,-149,40;c792,1;m1710
#l;#LL11;w1411,-4250,-246,0;w1411,-4250,-246,40;w1411,-4226,-251,40;w1411,-4178,-248,40;w1411,-4182,-278,40;w1411,-4149,-319,40;w1411,-4112,-351,40;w1411,-4081,-354,40;w1411,-4047,-352,40;w1411,-4049,-383,40;w1411,-4054,-416,40;w1411,-4084,-449,40;w1411,-4122,-450,40;w1411,-4117,-513,40;w1411,-4074,-519,40;w1411,-4080,-553,40;w1411,-4082,-577,40;w1411,-4084,-606,40;w1411,-4116,-608,40;w1411,-4146,-583,40;w1411,-4150,-544,40;w1411,-4177,-520,40;w1411,-4145,-508,40;w1411,-4149,-450,40;w1411,-4148,-417,40;w1411,-4149,-376,40;w1411,-4156,-351,40;w1411,-4178,-315,40;w1411,-4210,-283,40;w1411,-4240,-293,40;w1411,-4284,-283,40;w1411,-4350,-288,40;w1411,-4385,-282,40;w1411,-4387,-319,40;w1411,-4419,-346,40;w1411,-4452,-386,40;w1411,-4452,-418,40;w1411,-4455,-450,40;w1411,-4478,-449,40;w1411,-4452,-418,40;w1411,-4452,-386,40;w1411,-4442,-347,40;w1411,-4447,-313,40;w1411,-4451,-283,40;w1411,-4420,-246,40;w1411,-4385,-282,40;w1411,-4350,-288,40;w1411,-4284,-283,40;c789,1;m1722
#l;w1411,-4341,-628,0;w1411,-4341,-628,25;w1411,-4376,-508,25;w1411,-4467,-507,25;w1411,-4434,-330,25;w1411,-4452,-233,25;w1411,-4284,-229,25;w1411,-4220,-210,25;w1411,-4145,-270,25;w1411,-4126,-321,25;w1411,-4016,-372,25;c5441,1;n1721;U16114
#l;w1411,-4146,-484,0;w1411,-4146,-484,40;w1411,-4179,-474,40;w1411,-4218,-480,40;w1411,-4253,-484,40;w1411,-4284,-517,40;w1411,-4318,-517,40;w1411,-4350,-510,40;w1411,-4380,-516,40;w1411,-4380,-484,40;w1411,-4353,-446,40;w1411,-4386,-413,40;w1411,-4385,-383,40;w1411,-4383,-347,40;w1411,-4350,-314,40;w1411,-4315,-287,40;w1411,-4282,-322,40;w1411,-4240,-315,40;w1411,-4214,-310,40;w1411,-4184,-349,40;w1411,-4184,-382,40;w1411,-4183,-410,40;w1411,-4183,-449,40;x4,0,;m1702;m1722;m1710
w1411,-4222,-562,;t4402;n1717;qc4402
w1411,-4214,-565,;o159,5,6394<!ROGUE !WARRIOR !HUNTER !SHAMAN;o2512,1000,6394<HUNTER;V;n1704;M}0.1<ROGUE/WARRIOR;i159,{5<!ROGUE !WARRIOR !HUNTER !SHAMAN;i2512,{600<HUNTER
#LL10;w1411,-4199,-602,12;w1411,-4186,-600,;t789<SHAMAN;t2<SHAMAN;t789<!SHAMAN;n1705
?SHAMAN;r8042;w1411,-4204,-624,;a1516;w1411,-4204,-630,;n1707;n1723
?MAGE;w1411,-4210,-625,;r116;n1718
?PRIEST;w1411,-4202,-617,;r1243;r589;M{0.011;n1724
?PRIEST;w1411,-4202,-617,;r589;M{0.01;n1724
?PRIEST;w1411,-4202,-617,;r589;t3085;M{0.021;n1724
?PRIEST;w1411,-4202,-617,;r1243;r589;t3085;M{0.011;n1724
?PRIEST;w1411,-4202,-617,;r589;t3085;M{0.01;n1724
?!WARLOCK;w1411,-4228,-629,;t792;a794;n1713
?HUNTER;w1411,-4228,-635,;r1978;n1719;x{4,0,1;M{0.01
?WARRIOR;w1411,-4230,-639,;r100;r772;n1706;M{0.02;r772
?WARRIOR;w1411,-4230,-639,;r772;n1706
?WARRIOR;w1411,-4230,-639,;r100;n1706;M{0.01
w1411,-4322,-612,;t5441;a6394;n1720
#W+;x4,1720,;m1702;m1722;m1710;qo4402
#l;w1411,-4324,-480,0;w1411,-4260,-411,25;w1411,-4279,-403,25;w1411,-4334,-361,25;w1411,-4336,-295,25;w1411,-4321,-243,25;w1411,-4366,-253,25;w1411,-4391,-329,25;w1411,-4441,-319,25;w1411,-4462,-405,25;w1411,-4399,-412,25;w1411,-4324,-480,25;c4402,1
?!WARRIOR !ROGUE !SHAMAN;#o;#l;w1411,-4282,-251,0;w1411,-4282,-251,40;w1411,-4317,-258,40;w1411,-4351,-251,40;w1411,-4386,-257,40;w1411,-4384,-216,40;w1411,-4419,-221,40;w1411,-4458,-205,40;w1411,-4406,-190,40;w1411,-4410,-170,40;w1411,-4376,-197,40;w1411,-4360,-177,40;w1411,-4330,-196,40;w1411,-4320,-169,40;w1411,-4303,-186,40;w1411,-4281,-149,40;x4,1720,;m1710;qo4402
?!WARRIOR !ROGUE !SHAMAN;#o;#l;w1411,-4282,-251,40;w1411,-4317,-258,40;w1411,-4351,-251,40;w1411,-4386,-257,40;w1411,-4384,-216,40;w1411,-4419,-221,40;w1411,-4458,-205,40;w1411,-4406,-190,40;w1411,-4410,-170,40;w1411,-4376,-197,40;w1411,-4360,-177,40;w1411,-4330,-196,40;w1411,-4320,-169,40;w1411,-4303,-186,40;w1411,-4281,-149,40;x5,0,;m1710;qd4402
#LL13;#WL14;w1411,-4360,-175,30;qo6394
#WL14;#QL13;w1411,-4361,-144,15;w1411,-4312,-113,15;w1411,-4274,-88,10;qo6394
?SHAMAN;#WL15;#QL13;c1516,1;m1725
#LL14;w1411,-4274,-88,;c6394,1
#LL15;w1411,-4220,-60,;c794,1;m1726
?SHAMAN;#l;w1411,-4220,-60,0;w1411,-4220,-60,25;w1411,-4235,6,25;w1411,-4266,-26,25;w1411,-4275,-48,25;w1411,-4296,-55,25;w1411,-4332,-43,25;w1411,-4333,-74,25;w1411,-4330,-115,25;w1411,-4349,-131,25;w1411,-4369,-139,25;w1411,-4349,-131,25;w1411,-4316,-131,25;w1411,-4300,-99,25;w1411,-4285,-106,25;w1411,-4282,-138,25;w1411,-4260,-150,25;w1411,-4239,-139,25;w1411,-4203,-103,25;w1411,-4211,-77,25;w1411,-4250,-89,25;c1516,1;m1725
#o;#l;w1411,-4220,-60,25;w1411,-4235,6,25;w1411,-4266,-26,25;w1411,-4275,-48,25;w1411,-4296,-55,25;w1411,-4332,-43,25;w1411,-4333,-74,25;w1411,-4330,-115,25;w1411,-4349,-131,25;w1411,-4369,-139,25;w1411,-4349,-131,25;w1411,-4316,-131,25;w1411,-4300,-99,25;w1411,-4285,-106,25;w1411,-4282,-138,25;w1411,-4260,-150,25;w1411,-4239,-139,25;w1411,-4203,-103,25;w1411,-4211,-77,25;w1411,-4250,-89,25;x5,1680,<!SHAMAN;x5,690,<SHAMAN;qd4402
#o;#l;w1411,-4220,-60,25;w1411,-4235,6,25;w1411,-4266,-26,25;w1411,-4275,-48,25;w1411,-4296,-55,25;w1411,-4332,-43,25;w1411,-4333,-74,25;w1411,-4330,-115,25;w1411,-4349,-131,25;w1411,-4369,-139,25;w1411,-4349,-131,25;w1411,-4316,-131,25;w1411,-4300,-99,25;w1411,-4285,-106,25;w1411,-4282,-138,25;w1411,-4260,-150,25;w1411,-4239,-139,25;w1411,-4203,-103,25;w1411,-4211,-77,25;w1411,-4250,-89,25;x5,1300,<!SHAMAN;x5,310,<SHAMAN;qo4402
?skip;#W+;w1411,-4326,-41,;w1411,-4794,233,30
#WL16;w1411,-4326,-41,;k;n1727
#LL17;w1411,-4709,275,;a784;n1728
w1411,-4665,312,;a96825;n1729
#W+;w1411,-4618,290,12;w1411,-4611,294,8;w1411,-4617,317,12;w1411,-4604,364,12;w1411,-4589,384,10
#W+;w1411,-4593,385,6;w1411,-4594,390,6;w1411,-4590,391,6;w1411,-4589,388,6;w1411,-4595,386,6;w1411,-4595,400,6;w1411,-4585,397,8
w1411,-4600,385,;a791;n1730
?WARRIOR/ROGUE;w1411,-4702,367,;r2575;n1731
?WARRIOR/ROGUE;w1411,-4707,358,;o2901,1,784;n1732
?WARRIOR/ROGUE;w1411,-4715,373,;r2018;n1733
#LL16;w1411,-4815,307,;a96822;n1734
#W+;h;U6948
w1411,-4322,-612,;t6394;n1720
w1411,-4222,-562,;t4402;n1717
w1411,-4214,-565,;V;n1704;qo794
?SHAMAN;r332;n1707;w1411,-4204,-624,;t1516;a1517;n1723;w1411,-4204,-630,;x{6,0,1
?SHAMAN;w1411,-4204,-630,;t1516;a1517;n1723
w1411,-4228,-629,;t794;a805;n1713
w1411,-4224,-631,;a96652;qd794
?PRIEST;w1411,-4202,-617,;a5649;r591;r17;n1724
?MAGE;w1411,-4210,-625,;r143;r2136;n1718
?HUNTER;w1411,-4228,-635,;r1130;r3044;n1719;M{0.02
?HUNTER;w1411,-4228,-635,;r3044;n1719
?WARRIOR;w1411,-4230,-639,;r3127;r6343;n1706;M{0.02
?WARRIOR;w1411,-4230,-639,;r3127;n1706
?ROGUE;#WL18;w1411,-4190,-603,15;w1411,-4158,-601,12;w1411,-4145,-589,12
?ROGUE;w1411,-4145,-589,;r1757;r1776;n1714;M{0.02;x{6,0,1
?ROGUE;#LL18;w1411,-4145,-589,;r1757;n1714;x{6,0,1
?WARLOCK;#WL19;w1411,-4190,-603,15;w1411,-4158,-601,12;w1411,-4143,-594,12;w1411,-4121,-590,12;w1411,-4107,-604,12
?WARLOCK;#LL19;w1411,-4107,-604,;o16321,1,817;V;n1708;M{0.03;r6307
?WARLOCK;w1411,-4112,-607,;r695;r1454;n1709;M{0.02
?WARLOCK;#o;w1411,-4112,-607,;r695;n1709
?SHAMAN;#LL20;#WL21;w1411,-4255,-645,25;w1411,-4246,-692,25;w1411,-4147,-787,12;w1411,-4121,-813,8;w1411,-4221,-842,10;w1411,-4266,-853,15;w1411,-4296,-883,25;qo1517
?SHAMAN;#W+;#QL20;U6635
?SHAMAN;#LL21;w1411,-4291,-878,;t1517;a1518;n1735
?SHAMAN;w1411,-4204,-630,;t1518;n1723
?SHAMAN;w1411,-4204,-624,;r332;n1707
#LL22;w1411,-4452,-631,25;w1411,-4554,-628,20;w1411,-4601,-604,25;qo805]] },
    { "F", "06-10 Durotar", 6, 10, "10-12 Durotar", "", [[
w1411,-4715,-599,;a2161;n1736
#W+;s367
#l;w1411,-4828,-778,0;w1411,-4823,-882,25;w1411,-4845,-829,25;w1411,-4828,-778,25;a786;n1737
w1411,-4885,-852,;a97223;n1025
#LL1;a817;a96821;n1738;w1411,-4921,-798,;a818;a97225;n1739;w1411,-4920,-814,;t805;a808;a826;a823;n1740;w1411,-4920,-826,
#W+;w1411,-4932,-815,8;w1411,-4940,-793,8
?!ROGUE !WARRIOR;w1411,-4960,-791,;r7411;n1741
?!ROGUE !WARRIOR;w1411,-4960,-791,;a96873;n1741
?ROGUE;#o;w1411,-4939,-779,;o3131,1,786;n1742;e;e;M{0.07
?WARLOCK/MAGE/PRIEST;w1411,-4939,-779,;o159,20,786;n1742;M{0.010
?WARLOCK/MAGE/PRIEST;w1411,-4939,-779,;o159,10,786;n1742;M{0.0050
?SHAMAN;#o;w1411,-4948,-769,;V;n1743;e;e
?SHAMAN;#o;w1411,-4948,-769,;o2495,1,786;M{0.0479;e;e
?ROGUE;#o;w1411,-4948,-769,;V;n1743;e;e
?ROGUE;#o;w1411,-4948,-769,;o2494,1,786;M{0.0381;e;e
?Orc WARRIOR;#o;w1411,-4948,-769,;V;n1743;e;e
?Orc WARRIOR;#o;w1411,-4948,-769,;o2491,1,786;M{0.0460;e;e
?Troll WARRIOR;#o;w1411,-4948,-769,;V;n1743;e;e
?Troll WARRIOR;#o;w1411,-4948,-769,;o2490,1,786;M{0.0513;e;e
?HUNTER;#o;w1411,-4948,-769,;V;n1743;e;e
?HUNTER;#o;w1411,-4948,-769,;o2506,1,786;M{0.0271;e;e
?ROGUE;#o;#WL2;U3131;i3131,1;e;e
?SHAMAN;#o;#WL2;U2495;i2495,1;e;e
?ROGUE;#o;#WL2;U2494;i2494,1;e;e
?Orc WARRIOR;#o;#WL2;U2491;i2491,1;e;e
?Troll WARRIOR;#o;#WL2;U2490;i2490,1;e;e
?HUNTER;#o;#WL2;U2506;i2506,1;e;e
?MAGE;w1411,-4939,-839,;r143;r2136;n1744
?WARRIOR/ROGUE;#WL3;o2862,1,786;r2575
#W+;w1411,-5058,-867,40;w1411,-5015,-938,40;w1411,-4909,-998,40;w1411,-4830,-1091,40;w1411,-4723,-1117,40;c818,2;m1745;m1746;c818,1;m1747;m1748
w1411,-4723,-1117,75;qo818
#WL2;c791,1;qo791
w1411,-4654,-983,30;qo786
?PRIEST;#s;#LL4;#WL5;o2589,60,
#s;#WL2;m1749
w1411,-4596,-1057,;c786,1
w1411,-4483,-918,;c786,2
#LL2;w1411,-4407,-974,;c786,3
w1411,-4410,-964,;a99123;a1;n1750
w1411,-4681,-987,;c99123,1;n1750;qo99123
?skip;w1411,-4417,-985,-1;w1411,-5003,-774,-1;k;qc786
#l;w1411,-4828,-778,0;w1411,-4823,-882,25;w1411,-4845,-829,25;w1411,-4828,-778,25;t786<SHAMAN;t1<SHAMAN;t786<!SHAMAN;n1737;qc786
w1411,-4921,-814,;t99123;n1739;qc99123
?SHAMAN;#o;w1411,-4948,-769,;V;n1743;e;e
?SHAMAN;#o;w1411,-4948,-769,;o2495,1,823;M{0.0479;e;e
?ROGUE;#o;w1411,-4948,-769,;V;n1743;e;e
?ROGUE;#o;w1411,-4948,-769,;o2494,1,823;M{0.0381;e;e
?Orc WARRIOR;#o;w1411,-4948,-769,;V;n1743;e;e
?Orc WARRIOR;#o;w1411,-4948,-769,;o2491,1,823;M{0.0460;e;e
?Troll WARRIOR;#o;w1411,-4948,-769,;V;n1743;e;e
?Troll WARRIOR;#o;w1411,-4948,-769,;o2490,1,823;M{0.0513;e;e
?HUNTER;#o;w1411,-4948,-769,;V;n1743;e;e
?HUNTER;#o;w1411,-4948,-769,;o2506,1,823;M{0.0271;e;e
?ROGUE;#o;#WL3;U3131;i3131,1;e;e
?SHAMAN;#o;#WL3;U2495;i2495,1;e;e
?ROGUE;#o;#WL3;U2494;i2494,1;e;e
?Orc WARRIOR;#o;#WL3;U2491;i2491,1;e;e
?Troll WARRIOR;#o;#WL3;U2490;i2490,1;e;e
?HUNTER;#o;#WL3;U2506;i2506,1;e;e
#o;w1411,-4921,-814,;t818;n1739;qc818
?WARLOCK/MAGE/PRIEST;w1411,-4939,-779,;V;o159,20,784;n1742
?!WARLOCK !MAGE !PRIEST;w1411,-4903,-786,;V;n1751
#l;w1411,-4828,-778,0;w1411,-4823,-882,25;w1411,-4845,-829,25;w1411,-4828,-778,25;t786<SHAMAN;t1<SHAMAN;t786<!SHAMAN;n1737
#W+;c96821,2;m1752;c96821,1;m1753
w1411,-4566,-192,;o275722,1,96876;a96876;m1754
w1411,-4710,-209,;c96821,2;m1752;c96821,1;m1753
#LL3;w1411,-4979,-233,;s372;qo784
#WL6;c784,1;m1758;c784,2;m1759;c791,1;m1759;m1758
#W+;w1411,-4993,-234,0;w1411,-5102,-178,0;w1411,-4993,-234,25;w1411,-5102,-178,25;c96822,1
w1411,-4995,-182,;c96822,2
#s;#WL6;m1760
#WL7;#QL3;w1411,-5125,-244,8;w1411,-5116,-252,8;w1411,-5111,-232,8;w1411,-5097,-232,8
#LL7;w1411,-5122,-246,;c784,3;o4882,1,830;m1761
w1411,-5128,-232,5;w1411,-5126,-221,5;w1411,-5124,-230,5;w1411,-5132,-230,5;w1411,-5132,-222,5;w1411,-5096,-224,;o4881,1,830;a830;U4881
#l;w1411,-4993,-234,0;w1411,-5102,-178,0;w1411,-5102,-178,25;w1411,-4993,-234,25;c96822,1
#LL6;w1411,-4952,-60,;c96822,3
#l;w1411,-5082,-247,0;w1411,-5011,-254,30;w1411,-4995,-186,30;w1411,-5035,-149,30;w1411,-5058,-84,30;w1411,-4952,-114,30;w1411,-4943,-248,30;w1411,-5082,-247,30;c784,1;m1758;c784,2;m1759;c791,1;m1759;m1758;i4870,{8
#o;#l;w1411,-5082,-247,0;w1411,-5011,-254,30;w1411,-4995,-186,30;w1411,-5035,-149,30;w1411,-5058,-84,30;w1411,-4952,-114,30;w1411,-4943,-248,30;w1411,-5082,-247,30;c784,1;m1758;c784,2;m1759
#o;#l;#LL8;w1411,-5082,-247,0;w1411,-5011,-254,30;w1411,-4995,-186,30;w1411,-5035,-149,30;w1411,-5058,-84,30;w1411,-4952,-114,30;w1411,-4943,-248,30;w1411,-5082,-247,30;c791,1;m1758;m1759
?!PRIEST !MAGE;#o;#l;w1411,-5083,37,50;w1411,-5026,127,50;w1411,-5093,247,50;w1411,-5027,312,50;w1411,-4948,277,50;w1411,-4897,82,50;x7,2520,;qn823
?!PRIEST !MAGE;#o;#l;w1411,-5083,37,50;w1411,-5026,127,50;w1411,-5093,247,50;w1411,-5027,312,50;w1411,-4948,277,50;w1411,-4897,82,50;x7,2200,;qo823
?PRIEST;#o;#l;w1411,-5083,37,50;w1411,-5026,127,50;w1411,-5093,247,50;w1411,-5027,312,50;w1411,-4948,277,50;w1411,-4897,82,50;x7,2070,;qn823
?PRIEST;#o;#l;w1411,-5083,37,50;w1411,-5026,127,50;w1411,-5093,247,50;w1411,-5027,312,50;w1411,-4948,277,50;w1411,-4897,82,50;x7,1750,;qo823
?skip;#WL9;w1411,-4992,-78,120;k
w1411,-4713,141,;t96652;a96604;n1755;qo96652
#o;w1411,-4713,141,;a96604;n1755
w1411,-4715,140,;c96604,1;c96604,2
w1411,-4713,141,;t96604;a96655;n1755
#W+;s362
#LL9;t823;a806;n1756;w1411,-4725,287,;t784;t830;t96821;a825;a831;a837;n1757;w1411,-4709,275,;a815;n1729;w1411,-4664,311,
#o;w1411,-4725,287,;a99048;n1756;x{8,0,1
w1411,-4664,311,;r2550;t96655;n1729
#W+;w1411,-4618,290,12;w1411,-4611,294,8;w1411,-4617,317,12;w1411,-4604,364,12;w1411,-4589,384,10
#W+;w1411,-4593,385,6;w1411,-4594,390,6;w1411,-4590,391,6;w1411,-4589,388,6;w1411,-4595,386,6;w1411,-4595,400,6;w1411,-4585,397,8
w1411,-4600,385,;t791;n1730
?WARRIOR/ROGUE;w1411,-4702,367,;r2575;n1731
?WARRIOR/ROGUE;w1411,-4707,358,;o2901,1,825;n1732
?WARRIOR/ROGUE;w1411,-4715,373,;r2018;n1733
?SHAMAN;#o;w1411,-4713,382,;V;n1762;e;e
?SHAMAN;#o;w1411,-4713,382,;o2495,1,825;M{0.0479;e;e
?ROGUE;#o;w1411,-4713,382,;V;n1762;e;e
?ROGUE;#o;w1411,-4713,382,;o2494,1,825;M{0.0381;e;e
?Orc WARRIOR;#o;w1411,-4713,382,;V;n1762;e;e
?Orc WARRIOR;#o;w1411,-4713,382,;o2491,1,825;M{0.0460;e;e
?Troll WARRIOR;#o;w1411,-4713,382,;V;n1762;e;e
?Troll WARRIOR;#o;w1411,-4713,382,;o2490,1,825;M{0.0513;e;e
?ROGUE;#o;#WL10;U3131;i3131,1;e;e
?SHAMAN;#o;#WL10;U2495;i2495,1;e;e
?ROGUE;#o;#WL10;U2494;i2494,1;e;e
?Orc WARRIOR;#o;#WL10;U2491;i2491,1;e;e
?Troll WARRIOR;#o;#WL10;U2490;i2490,1;e;e
?HUNTER;#o;w1411,-4763,362,;V;n1763;e;e
?HUNTER;#o;w1411,-4763,362,;o2506,1,818;M{0.0283;e;e
?HUNTER;#o;#WL10;U2506;i2506,1;e;e
?HUNTER;w1411,-4763,362,;o2512,1000,825<HUNTER;n1763;i2512,{800<HUNTER
w1411,-4686,341,;B1764;b362;n1765
w1411,-4686,341,;V;t2161;n1765;r6760<ROGUE;r139<PRIEST;r980<WARLOCK;r8044<SHAMAN;r284<WARRIOR
?!MAGE !HUNTER !DRUID;#o;w1411,-4686,341,;V;t2161;n1765;r6760<ROGUE;r139<PRIEST;r980<WARLOCK;r8044<SHAMAN;r284<WARRIOR
w1411,-4815,306,;t96822;n1734
?WARRIOR;w1411,-4827,312,;r284;n1766
?SHAMAN;w1411,-4840,307,;r8044;n1767
?WARLOCK;w1411,-4837,356,;r1120;n1768
?WARLOCK;w1411,-4855,346,;o16302,1,825;n1769;M{0.01;r7799
?HUNTER;w1411,-4704,275,;r5116;n1770
?ROGUE;w1411,-4711,268,;r6760;n1771
?PRIEST;w1411,-4832,295,;t5649;a5648;r2052;n1772
?PRIEST;w1411,-4770,171,;c5648,1;n1773
?PRIEST;w1411,-4832,295,;t5648;R;n1772
?ROGUE/WARRIOR;w1411,-4827,330,;r3273;M{0.01;n1774
w1411,-4838,321,;o4496,1,825;n1775;M{0.05
w1411,-4725,287,;a99048;n1756
w1411,-5062,202,;t99048;a99049;n1776
w1411,-5074,245,;c99049,1
w1411,-5141,229,;c99049,3
w1411,-5138,314,;c99049,2
#W+;c818,2;m1745;m1746;c818,1;m1747;m1748
#l;#LL11;w1411,-5239,-147,0;w1411,-5239,-147,20;w1411,-5254,-178,20;w1411,-5263,-301,20;w1411,-5246,-331,20;w1411,-5268,-326,20;w1411,-5306,-240,20;w1411,-5254,-178,20;c825,1
#WL12;w1411,-5510,-634,100
#WL13;c815,1;m1777
#WL14;c817,1;m1778
#o;#WL15;c818,2;m1745;m1746;c818,1;m1747;m1748
#LL12;w1411,-5600,-717,;c97223,1;m1779
#LL15;w1411,-5502,-1167,150;qo826
#WL16;c826,1;m1780;c826,2;m1781;c96873,1;o275724,3,96873;m1780;m1781;qo96873
#WL16;c826,1;m1780;c826,2;m1781;qn96873
#WL17;c97225,1
#o;#W+;c826,3;m1782
#LL14;w1411,-5526,-1287,;c808,1
#LL16;w1411,-5526,-1287,;c826,3;m1782
#WL17;c817,1;m1778
#l;w1411,-5517,-1320,0;w1411,-5517,-1320,40;w1411,-5480,-1284,40;w1411,-5449,-1249,40;w1411,-5447,-1154,40;w1411,-5446,-1112,40;w1411,-5525,-1104,40;w1411,-5580,-1097,40;w1411,-5584,-1164,40;w1411,-5583,-1250,40;w1411,-5517,-1294,40;c826,1;m1780;c826,2;m1781;c96873,1;o275724,3,96873;m1780;m1781;qo96873
#l;w1411,-5517,-1320,0;w1411,-5517,-1320,40;w1411,-5480,-1284,40;w1411,-5449,-1249,40;w1411,-5447,-1154,40;w1411,-5446,-1112,40;w1411,-5525,-1104,40;w1411,-5580,-1097,40;w1411,-5584,-1164,40;w1411,-5583,-1250,40;w1411,-5517,-1294,40;c826,1;m1780;c826,2;m1781;qn96873
#l;#LL17;w1411,-5394,-1215,0;w1411,-5394,-1215,30;w1411,-5373,-1153,30;w1411,-5427,-1115,30;w1411,-5502,-1124,30;w1411,-5588,-1212,30;w1411,-5479,-1212,30;c97225,1
#WL18;c818,2;m1745;m1746;c818,1;m1747;m1748
#l;#LL13;w1411,-5124,-1133,0;w1411,-5414,-1289,50;w1411,-5385,-1312,50;w1411,-5384,-1184,50;w1411,-5382,-1040,50;w1411,-5418,-1016,50;w1411,-5445,-1055,50;w1411,-5150,-1013,50;w1411,-5167,-1091,50;w1411,-5129,-1135,50;w1411,-5112,-1183,50;w1411,-5179,-1322,50;w1411,-5210,-1353,50;w1411,-5213,-1412,50;w1411,-5155,-1412,50;w1411,-5084,-1382,50;w1411,-5124,-1133,50;c817,1;m1778
#l;#LL18;w1411,-5414,-1289,50;w1411,-5385,-1312,50;w1411,-5384,-1184,50;w1411,-5382,-1040,50;w1411,-5418,-1016,50;w1411,-5445,-1055,50;w1411,-5150,-1013,50;w1411,-5167,-1091,50;w1411,-5129,-1135,50;w1411,-5112,-1183,50;w1411,-5179,-1322,50;w1411,-5210,-1353,50;w1411,-5213,-1412,50;w1411,-5155,-1412,50;w1411,-5084,-1382,50;w1411,-5124,-1133,50;c815,1;m1777
#l;w1411,-5116,-795,0;w1411,-5116,-795,60;w1411,-5035,-916,60;w1411,-4991,-990,60;w1411,-4906,-1028,60;w1411,-4807,-1122,60;c818,2;m1745;m1746;c818,1;m1747;m1748
#W+;w1411,-5003,-774,50;k
w1411,-4949,-769,;V;n1743;qo808
w1411,-4960,-791,;t96873;n1741;qc96873
?MAGE;w1411,-4939,-839,;r118;n1744
#LL19;t808;t826<SHAMAN;t2<SHAMAN;t826<!SHAMAN;t97225;n1740;w1411,-4921,-826,;t818;n1739;w1411,-4921,-814,;t817;n1738;w1411,-4921,-798,
w1411,-4885,-852,;t97223;n1025
w1411,-4715,-600,;t96876;n1736;qo96876
#WL20;c96825,1
#l;#LL20;w1411,-4565,82,0;w1411,-4617,18,30;w1411,-4616,73,30;w1411,-4579,76,30;w1411,-4570,110,30;w1411,-4543,81,30;w1411,-4526,71,30;w1411,-4478,59,30;w1411,-4451,62,30;w1411,-4442,112,30;w1411,-4565,82,30;c837,1;m1783;c837,2;m1784
#l;w1411,-4543,82,0;w1411,-4543,82,40;w1411,-4459,66,40;c96825,1
?HUNTER;#l;w1411,-4313,408,0;w1411,-4313,408,50;w1411,-4315,488,50;w1411,-4252,493,50;w1411,-4167,501,50;w1411,-4164,459,50;w1411,-4180,382,50;w1411,-4252,384,50;c837,3;m1785;c837,4;m1786
?HUNTER;#o;#l;w1411,-4475,93,0;w1411,-4475,93,50;w1411,-4401,206,50;w1411,-4270,261,50;w1411,-4166,233,50;w1411,-4130,182,50;w1411,-4208,99,50;w1411,-4300,57,50;w1411,-4457,66,50;x9,4960,
w1411,-4709,275,;t825;t837<HUNTER;n1757
w1411,-4725,287,;t99049;n1756
w1411,-4665,312,;t815;t96825;n1729
?HUNTER;w1411,-4704,275,;a6062;R;n1770
?HUNTER;w1411,-4763,362,;o2515,1200,6082;n1763
?HUNTER;w1411,-4763,362,;o2515,1200,6082;n1763;i2515,{600
?HUNTER;#l;w1411,-4693,-184,0;w1411,-4699,102,40;w1411,-4696,38,40;w1411,-4693,-1,40;w1411,-4701,-66,40;w1411,-4650,-83,40;U15917;c6062,1;m1787;qo6062
?HUNTER;w1411,-4704,275,;t6062;a6083;n1770;qc6062
?HUNTER;w1411,-4704,275,;a6083;n1770;qd6062
?HUNTER;#l;w1411,-5115,984,0;w1411,-5092,809,40;w1411,-5129,877,40;w1411,-5137,934,40;U15919;c6083,1;m1746;qd6062
?HUNTER;w1411,-4704,275,;t6083;a6082;n1770;qd6062
?HUNTER;#l;w1411,-4862,506,0;w1411,-4862,506,40;w1411,-4818,617,40;w1411,-4829,733,40;w1411,-4908,728,40;w1411,-4934,776,40;w1411,-4974,847,40;w1411,-4984,906,40;U15920;c6082,1;m1788;qd6062
?HUNTER;w1411,-4704,275,;t6082;a6081;n1770;qd6062
?HUNTER;w1411,-4666,306,;V;o117,5,828;n1789;qd6062;qa834
?HUNTER;#o;w1411,-4649,271,;a840;n1790;x{10,0,1
?HUNTER/SHAMAN;w1411,-4242,742,;a816;n1791
?WARRIOR;w1411,-4827,312,;r6546;n1766;x{10,0,1
?SHAMAN;w1411,-4840,307,;r8050;a2983;n1767;qn1522;x{10,0,1
?SHAMAN;w1411,-4840,307,;r8050;n1767;x{10,0,1
?WARLOCK;w1411,-4837,356,;r1120;n1768;x{10,0,1
?WARLOCK;w1411,-4855,346,;o16302,1,837;n1769;M{0.01;r7799;x{10,0,1
?PRIEST;w1411,-4832,295,;a5654<Troll;a5660<Scourge;R;n1772;x{10,0,1
?ROGUE;w1411,-4711,268,;r674;n1771;x{10,0,1
?!HUNTER;#l;w1411,-4313,408,0;w1411,-4313,408,50;w1411,-4315,488,50;w1411,-4252,493,50;w1411,-4167,501,50;w1411,-4164,459,50;w1411,-4180,382,50;w1411,-4252,384,50;c837,3;m1785;c837,4;m1786
#W+;w1411,-4414,1000,50
#LL21;w1411,-4414,1000,;a834;n1792
#l;w1411,-4590,1036,0;w1411,-4590,1036,40;w1411,-4590,951,40;w1411,-4613,902,40;w1411,-4651,893,40;w1411,-4693,833,40;w1411,-4598,854,40;w1411,-4642,696,40;w1411,-4506,597,40;w1411,-4466,631,40;w1411,-4526,680,40;w1411,-4458,720,40;c834,1
w1411,-4414,1000,;t834;a835;n1792
#W+;w1411,-4327,932,40;w1411,-4198,911,30;w1411,-4165,903,20<!HUNTER !WARLOCK;w1411,-4165,903,20<WARLOCK
w1411,-4190,868,;c806,1;m1793;m1794;m1795;m1796
?HUNTER/SHAMAN;w1411,-4450,1189,;k;qc806
?HUNTER/SHAMAN;w1411,-4035,680,60;qc806;x{10,0,1
?HUNTER/SHAMAN;w1411,-4159,1153,;a812;n1797
?SHAMAN;#o;#l;w1411,-4266,1277,0;w1411,-4297,1132,60;w1411,-4296,1208,60;w1411,-4266,1277,60;x9,2520,
?SHAMAN;#o;#l;w1411,-4266,1277,0;w1411,-4297,1132,60;w1411,-4296,1208,60;w1411,-4266,1277,60;H{0
?HUNTER/SHAMAN;#LL22;#W+;w1454,-4367,1405,50;z1454
?HUNTER/SHAMAN;w1454,-4461,1584,10;w1454,-4460,1599,;a97246;n1798
?HUNTER/SHAMAN;w1454,-4483,1775,;t97246;a97249;n1799
?HUNTER/SHAMAN;w1454,-4568,1855,;t96877;n1800;qo96877
?HUNTER/SHAMAN;w1454,-4467,1955,;a97242;n1801
?HUNTER/SHAMAN;#W+;w1454,-4560,1908,15;w1454,-4587,1918,15;w1454,-4608,1897,15;w1454,-4632,1912,15
?HUNTER/SHAMAN;#l;w1454,-4654,1950,0;w1454,-4654,1950,20;w1454,-4678,1972,20;w1454,-4667,1997,20;w1454,-4610,2014,20;w1454,-4631,1968,20;c97242,1;c97242,2
?HUNTER;w1454,-4607,2101,;t6081;n383
?HUNTER;w1454,-4611,2135,;r24547;n799
?HUNTER;#o;w1454,-4819,2099,;o2507,1,835;M{0.1751;e;e;n1802
?HUNTER;#o;#WL23;U2507;i2507,1;e;e;x{11,0,1
?HUNTER;#o;#WL23;U2507;i2507,1;e;e
?HUNTER/SHAMAN;w1454,-4467,1954,;t97242;n1801
?HUNTER/SHAMAN;w1454,-4478,1965,;a97275;n1803
?HUNTER/SHAMAN;w1454,-4463,1966,;t97275;n1804
?HUNTER/SHAMAN;w1454,-4193,2002,;t97249;n1805
?HUNTER/SHAMAN;w1454,-4206,2008,;a97326;n1806
?HUNTER/SHAMAN;w1454,-4294,1950,;c97326,1;qo97326
?HUNTER/SHAMAN;w1454,-4206,2008,;t97326;n1806;qc97326
?HUNTER/SHAMAN;w1454,-4133,1939,;t831;n1807
?HUNTER/SHAMAN;w1454,-4126,1920,;a5726;n163
?HUNTER/SHAMAN;#LL23;w1454,-4343,1773,;a813;n1808;qo812
?HUNTER/SHAMAN;#LL24;#WL25;X812;qo812
?PRIEST;#o;#l;w1411,-4163,943,40;w1411,-4074,954,40;w1411,-4026,866,40;w1411,-4035,687,;x9,3150,
#WL25;h;qc806;U6948;S362,0;b362;H}0
#WL25;s362;qc806;H{0
#QL24;w1411,-4686,341,;V;o1179,15,828<MAGE/WARLOCK/PRIEST/SHAMAN;o2287,15,828<ROGUE/WARRIOR;n1765;M{0.0375
t806;a828;n1756;w1411,-4725,287,;t837;n1757;w1411,-4709,275,
?WARRIOR;w1411,-4827,312,;r6546;n1766
?SHAMAN;w1411,-4840,307,;r8050;a2983;n1767;qn1522
?SHAMAN;w1411,-4840,307,;r8050;n1767
?WARLOCK;w1411,-4837,356,;r1120;n1768
?WARLOCK;w1411,-4855,346,;o16302,1,837;n1769;M{0.01;r7799
?PRIEST;w1411,-4832,295,;a5654<Troll;a5660<Scourge;R;n1772
?HUNTER;w1411,-4704,275,;r13549;n1770
?ROGUE;w1411,-4711,268,;r674;n1771]] },
    { "F", "10-12 Durotar", 10, 12, "10-12 Tirisfal (Orc/Troll)<!HUNTER !SHAMAN !Tauren !Skyborne;12-17 The Barrens<Orc HUNTER/Troll HUNTER/Orc SHAMAN/Troll SHAMAN", "", [[
?SHAMAN/HUNTER;w1411,-4649,271,;a840;n1790
?SHAMAN;#LL1;w1413,-3686,303,40;Z1413,;qo840,2983,1522,2984,1523
?SHAMAN;w1413,-3687,303,;t840;a842;n1809
?SHAMAN;w1413,-3038,265,;t2983;a1524;n1810
?SHAMAN;#W+;c816,1;m1811
?SHAMAN;#W+;w1411,-3905,-228,10;w1411,-3899,-241,8;w1411,-3899,-241,8;w1411,-3907,-271,8;w1411,-3911,-247,8;w1411,-3932,-241,8;w1411,-3964,-243,8;w1411,-3974,-229,8;w1411,-4021,-220,8;w1411,-4035,-233,8;w1411,-4033,-256,10
?SHAMAN;#LL2;w1411,-3999,-269,;t1524;a1525;n1812
?skip;#WL3;k
?HUNTER;#WL3;m1813;r16828
?SHAMAN;#W+;s371
?SHAMAN;#l;w1411,-4774,781,0;w1411,-4774,781,20;w1411,-4749,822,12;w1411,-4768,826,12;w1411,-4772,848,12;w1411,-4756,864,12;w1411,-4716,862,12;w1411,-4707,902,12;c1525,2;m1814
?!SHAMAN !HUNTER;#W+;w1411,-4939,825,80;w1411,-4945,1102,50;qd806
?!SHAMAN !HUNTER;#LL3;w1411,-4945,1102,;t828;a827;n1815;qd806
?!SHAMAN !HUNTER;#W+;w1411,-4949,926,50;w1411,-4929,823,50;w1411,-4774,781,50;qd828
?!SHAMAN !HUNTER;#l;w1411,-4774,781,0;w1411,-4774,781,20;w1411,-4749,822,12;w1411,-4768,826,12;w1411,-4772,848,12;w1411,-4756,864,12;w1411,-4716,862,12;w1411,-4749,822,12;c827,1;m1816;m1817;m1814;qd828
#LL4;#W+;s370
#l;w1411,-4817,973,0;w1411,-4819,848,40;w1411,-4755,953,40;w1411,-4704,964,40;w1411,-4818,975,40;w1411,-4719,1076,40;w1411,-4673,1132,40;w1411,-4817,973,40;U277661;c835,1;m1818;c835,2;m1819;o277661,1,97281;a97281
?skip;#WL5;k
#LL5;w1411,-4414,1000,;t835;t97281;a97282;n1792
?SHAMAN/HUNTER;#l;w1411,-4010,1031,0;w1411,-4217,1087,60;w1411,-4100,1113,60;w1411,-4109,1230,60;w1411,-4014,1209,60;w1411,-4010,1031,60;c813,1;m1813;i4904,{1
#W+;c97282,1;m1796;m1820
#l;w1411,-4248,972,0;w1411,-4118,747,0;w1411,-4248,972,40;w1411,-4118,747,40;o275723,1,96877;a96877;m1821
w1411,-4047,918,;c97282,1;m1796;m1820
?skip;#W+;k
w1411,-4414,1000,;t97282;n1792
?SHAMAN/HUNTER;#W+;w1411,-4945,1102,50;qd806
?SHAMAN/HUNTER;#LL3;w1411,-4945,1102,;t828;a827;n1815;qd806
?SHAMAN/HUNTER;#WL6;w1411,-4877,1452,60
?SHAMAN/HUNTER;#WL6;c813,1;m1813;i4904,{1
?SHAMAN/HUNTER;#WL6;w1411,-4856,1499,15;w1411,-4833,1495,15;w1411,-4806,1496,15;w1411,-4784,1536,15;w1411,-4751,1532,15;w1411,-4734,1506,15;w1411,-4693,1520,15;w1411,-4680,1501,15;w1411,-4684,1466,15;c827,1;c5726,1;m1795;m1822
?SHAMAN/HUNTER;#LL6;w1411,-4701,1456,;o4903,1,832;a832;U4903;m1823
?SHAMAN/HUNTER;#l;w1411,-4806,1496,0;w1411,-4856,1499,15;w1411,-4833,1495,15;w1411,-4806,1496,15;w1411,-4784,1536,15;w1411,-4751,1532,15;w1411,-4734,1506,15;w1411,-4693,1520,15;w1411,-4680,1501,15;w1411,-4684,1466,15;w1411,-4806,1496,15;c827,1;c5726,1;m1795;m1822
?SHAMAN/HUNTER;#WL4;c813,1;m1813;i4904,{1
w1411,-4945,1102,;t827;a829;n1815;qd806
?!WARRIOR !SHAMAN !HUNTER;#WL7;w1454,-4367,1405,50;z1454
?!ROGUE;w1454,-4356,1521,;V;n1022;qa97246
?ROGUE;#o;w1454,-4356,1521,;o3135,1,354;V;n1022;e;e;M{0.03
?ROGUE;#o;#WL8;U3135;i3135,1;e;e
?Troll PRIEST;w1454,-4180,1453,;t5654;R;n378;qo5654
?Troll PRIEST;w1454,-4180,1453,;t5652;R;n378
w1454,-4460,1599,;w1454,-4461,1584,10;a97246;n1798
?SHAMAN;#o;w1454,-4348,1634,;o854,1,924;M{0.2871;n804;e;e
?SHAMAN;#o;#WL9;U854;i854,1;e;e
w1454,-4483,1775,;t97246;a97249;n1799
w1454,-4568,1855,;t96877;n1800;qo96877
w1454,-4467,1955,;a97242;n1801
#W+;w1454,-4560,1908,15;w1454,-4587,1918,15;w1454,-4608,1897,15;w1454,-4632,1912,15
#l;w1454,-4654,1950,0;w1454,-4654,1950,20;w1454,-4678,1972,20;w1454,-4667,1997,20;w1454,-4610,2014,20;w1454,-4631,1968,20;c97242,1;c97242,2
?HUNTER;w1454,-4607,2101,;r14281;n383;x{12,0,1
?HUNTER;w1454,-4611,2135,;r24556;n799;x{12,0,1
w1454,-4467,1954,;t97242;n1801
w1454,-4478,1965,;a97275;n1803
w1454,-4463,1966,;t97275;n1804
w1454,-4193,2002,;t97249;n1805
w1454,-4206,2008,;a97326;n1806
w1454,-4294,1950,;c97326,1;qo97326
w1454,-4206,2008,;t97326;n1806;qc97326
?!SHAMAN !HUNTER;#LL7;w1454,-4133,1939,;t831;n1807
?!SHAMAN !HUNTER;w1454,-4126,1920,;a5726;n163;DRFC
?SHAMAN/HUNTER;w1454,-4126,1920,;t5726;a5727;n163;qc5726;DRFC
?SHAMAN/HUNTER;w1454,-4126,1920,;t5726;n163;qc5726;D!RFC
?SHAMAN;w1454,-4225,1933,;r8050;n796
w1454,-4321,1750,;V;n1824;qo829
?ROGUE;w1454,-4280,1773,;a1963<Orc ROGUE/Troll ROGUE;n1825
?SHAMAN/HUNTER;w1454,-4343,1773,;t813;n1808;i4904,{1
?WARLOCK;w1454,-4362,1835,;r1120;n387
?SHAMAN/HUNTER;w1454,-4375,1801,;t829;t832;a809;n166;qd827;qo832
#LL9;w1454,-4375,1801,;t829;a809;n166;qd827
?skip;#WL8;w1454,-4424,1818,;s2437
?skip;#WL8;w1411,-4450,1189,;k
?!SHAMAN !HUNTER;#WL8;z1411;Z1411,
?skip;#WL10;w1454,-4424,1818,;s2437
?skip;#WL10;w1411,-4450,1189,;k
?SHAMAN/HUNTER;#WL10;z1411;Z1411,
?SHAMAN/HUNTER;#LL10;w1411,-4159,1153,;a812;t812;n1797
?SHAMAN/HUNTER;w1411,-3803,651,50;w1411,-3803,503,50;w1411,-3784,239,50;w1411,-3775,151,50;w1411,-3798,317,;c816,1;m1811
?SHAMAN/HUNTER;w1411,-4242,742,;t816;n1791;qc816
?SHAMAN/HUNTER;#LL1;w1413,-3686,303,40;Z1413,
?HUNTER;w1413,-3687,303,;t840;a842;n1809
?SHAMAN/HUNTER;#LL11;w1413,-3694,257,;t809;a924;n1826;qd829
?SHAMAN/HUNTER;w1413,-3694,259,;t926;qo924
?!SHAMAN !HUNTER;#WL6;c5726,1;m1795;m1822;DRFC
?!SHAMAN !HUNTER;#LL6;w1411,-4701,1456,;o4903,1,832;a832;U4903;m1823;DRFC
?!SHAMAN !HUNTER;#l;w1411,-4806,1496,0;w1411,-4856,1499,15;w1411,-4833,1495,15;w1411,-4806,1496,15;w1411,-4784,1536,15;w1411,-4751,1532,15;w1411,-4734,1506,15;w1411,-4693,1520,15;w1411,-4680,1501,15;w1411,-4684,1466,15;w1411,-4806,1496,15;c5726,1;m1795;m1822;DRFC
?!SHAMAN !HUNTER;#LL8;w1411,-4649,1322,40;z1420;Z1420,
#o;X816]] },
    { "F", "10-12 Tirisfal (Orc/Troll)", 10, 12, "12-14 Silverpine Forest<!HUNTER !SHAMAN !Tauren !Skyborne !Scourge", "", [[
#WL1;w1420,253,2235,80
w1420,255,2226,;a96895;n1827
?WARRIOR;#o;X1505;qo1505
?WARRIOR;#o;X1498;qo1498
?WARRIOR;w1420,238,2254,;a1818;n1828;qa1498
?WARLOCK;w1420,249,2251,;a1478;n1829;qa1504
?Scourge ROGUE;w1420,243,2271,;a1885;n1830
?WARRIOR;w1420,404,2288,;t1818;a1819;n1831;qa1498
?WARRIOR;w1420,360,2376,;c1819,1;m1832;qa1498
?WARRIOR;w1420,404,2288,;t1819;a1820;n1831;qa1498
#LL1;w1420,347,2259,;a445;n1833
?WARRIOR;w1420,244,2262,;t1820;n1834
?PRIEST;w1420,251,2265,;r588;n1835;x{12,0,1
?MAGE;w1420,233,2257,;r145;n1836;x{12,0,1
?WARRIOR;w1420,238,2255,;r7384;n1828;x{12,0,1
?ROGUE;w1420,243,2271,;r1766;n1830;M{0.08;x{12,0,1
?WARLOCK;w1420,250,2259,;r755;n1837;x{12,0,1
?!MAGE;w1420,245,2269,;V;o1179,20,96897<MAGE/PRIEST/SHAMAN;o4605,20,96897<ROGUE/WARRIOR;o1179,15,96897<WARLOCK/HUNTER;o4605,15,96897<WARLOCK/HUNTER;M{0.050<!WARLOCK !HUNTER;M{0.075<WARLOCK/HUNTER;n1838
w1420,74,2022,;a356;n1839;l11
w1420,55,1997,;t96895;a96897;a96898;n1840;l11
w1420,-130,1908,;c96897,2;m1841;c96897,1;m160;c96898,1;qo96897,96898
#l;#LL2;w1420,-325,2000,0;w1420,-325,2000,50;w1420,-331,2041,50;w1420,-359,2073,50;w1420,-421,2070,50;w1420,-465,2070,50;w1420,-516,2017,50;w1420,-466,1986,50;w1420,-437,1952,50;w1420,-355,1970,50;c356,1;m1842;c356,2;m1843;qo356
w1420,54,1996,;t96897;t96898;n1840;qc96897;qc96898
#o;w1420,54,1996,;t96897;n1840;qc96897
#o;w1420,54,1996,;t96898;n1840;qc96898
#LL3;w1420,74,2022,;t356;n1839;qc356
#WL4;w1420,241,1878,20;z1458;Z1458,
#WL4;w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15
?!Scourge;#LL4;w1458,266,1567,;p11;n368
?Orc ROGUE/Troll ROGUE;#o;#LL5;w1458,287,1616,;o851,1,;M{0.2023;e;e;n1844;Z1458,1
?Scourge ROGUE;w1458,72,1436,;t1885;a1886;n1845;qo1885
?ROGUE;#LL6;w1458,324,1668,;r201;n803;M{0.1
?ROGUE;#o;#WL7;U851;i851,1;e;e;r201
?Troll WARRIOR/Scourge WARRIOR/Tauren SHAMAN/Troll SHAMAN/Orc SHAMAN;#o;w1458,309,1668,;o854,1,435;M{0.3022;n804;e;e
?Troll WARRIOR/Scourge WARRIOR/Tauren SHAMAN/Troll SHAMAN/Orc SHAMAN;#o;#WL7;U854;i854,1;e;e
w1458,224,1648,;o730,3,91920;n1612;Z1458,1
?WARLOCK;w1458,57,1712,;t1478;a1473;qa1504
?WARLOCK;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420;Z1420,
?WARLOCK;#o;#W+;w1420,726,1802,;c1473,1;qa1504
?WARLOCK;w1420,726,1802,;c1473,1;qa1504
?WARLOCK;#W+;w1458,715,1604,35;w1458,653,1623,35;w1458,634,1670,35;w1458,540,1665,10;w1458,481,1660,10;w1458,476,1632,10;w1458,439,1627,10;w1458,435,1599,10;z1458
?WARLOCK;w1458,57,1712,;t1473;a1471;n1846;qa1504
?WARLOCK;#W+;w1458,42,1704,;U6284
?WARLOCK;w1458,42,1704,;c1471,1;m1847;U6284;qa1504
?WARLOCK;w1458,57,1712,;t1471;n1846;qa1504
?PRIEST;#o;w1458,274,1482,;r7411;n1848;e;e
?PRIEST;#o;w1458,194,1682,;r3908;n1849;e;e
?PRIEST;#o;w1458,194,1682,;o2996,30,435;e;e
?PRIEST;#o;w1458,194,1682,;r7623;n1849;e;e
?PRIEST;#o;w1458,196,1685,;o2320,30,435;n1850;e;e
?PRIEST;#o;o6238,9,398;e;e
?PRIEST;#o;w1458,275,1488,;o6218,1,435;o4470,1,435;n1851;e;e
?PRIEST;#o;w1458,273,1492,;r14293;n1852;e;e
?PRIEST;#o;o11287,1,435;e;e
?PRIEST;#o;#WL7;U11287;i11287,1;e;e
?ROGUE;w1458,69,1417,;r1766;n584;x{12,0,1;M{0.08
?MAGE;w1458,56,1814,;r145;n863;x{12,0,1;M{0.08
?WARLOCK;w1458,20,1776,;r755;n585;x{12,0,1;M{0.08
?PRIEST;w1458,417,1757,;r588;n864;x{12,0,1;M{0.08
?WARRIOR;w1458,418,1767,;r7384;n1853;x{12,0,1;M{0.08
#o;X806
#o;X408
?WARRIOR;#o;X1821
#o;X375
#LL8;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420;Z1421,
#LL7;w1420,629,1553,;z1421;Z1421,]] },
    { "F", "01-06 Tirisfal Glades", 1, 6, "06-12 Tirisfal Glades", "", [[
#W+;w1420,1676,1645,8;w1420,1666,1645,8;w1420,1668,1679,10
w1420,1668,1679,;a363;n1854
?WARRIOR/WARLOCK/PRIEST/MAGE;#WL2;w1420,1646,1750,0<WARRIOR/WARLOCK;w1420,1681,1720,40;w1420,1646,1750,40;w1420,1715,1761,40<PRIEST/MAGE;w1420,1718,1799,40<PRIEST/MAGE;w1420,1669,1870,40<PRIEST/MAGE;m1855;m1856;M}0.01
?WARRIOR/PRIEST/MAGE;#WL3;w1420,1577,1860,8
?PRIEST/MAGE;#LL2;w1420,1574,1866,;V;o159,10,383;n1857
?WARLOCK/MAGE;#s;#LL4;a1470<WARLOCK;w1420,1633,1837,<WARLOCK;n1858<WARLOCK;t363;a364;n1859;w1420,1640,1843,
?WARLOCK/MAGE;w1420,1617,1843,10;a376;w1420,1639,1848,;n1860;x{2,0,1
?MAGE;#QL5;w1420,1635,1847,;r1459;n1861
?WARLOCK;#LL2;w1420,1641,1837,;V;n1862;M}0.1
?WARLOCK;w1420,1637,1839,;r348;n1863
?!WARLOCK !MAGE;w1420,1617,1843,10;w1420,1640,1843,;t363;a364;n1859
?!WARLOCK !MAGE;a376;w1420,1639,1848,;n1860;x{2,0,1
?WARRIOR;#LL2;#W+;w1420,1568,1859,;V;n1864;M}0.1
?WARRIOR;#LL3;w1420,1557,1862,;r6673;n1865
?WARLOCK;#l;#QL4;w1420,1595,1985,0;w1420,1595,1985,30;w1420,1628,2009,30;w1420,1584,2025,30;w1420,1576,2054,30;w1420,1529,2044,30;w1420,1512,2007,30;w1420,1500,1975,30;w1420,1487,1938,30;w1420,1542,1939,30;c1470,1;m1866
?WARLOCK;#W+;m1867;m1868;M}0.0025
?WARLOCK;w1420,1577,1862,8;w1420,1574,1866,;o159,5,383;n1857;qo1470
?WARLOCK;w1420,1617,1843,10;w1420,1633,1837,;t1470;n1858
?WARLOCK/MAGE;#l;#LL1;#QL4;w1420,1600,1910,0;w1420,1600,1910,40;w1420,1647,1913,40;w1420,1637,1964,40;w1420,1645,1980,40;w1420,1626,1988,40;w1420,1596,1975,40;w1420,1549,1939,40;w1420,1547,1923,40;w1420,1524,1938,40;w1420,1508,1944,40;w1420,1519,1915,40;w1420,1517,1892,40;w1420,1529,1881,40;c364,1;m1867;c364,2;m1868
?MAGE/WARLOCK/PRIEST;#WL6;m1867;m1868;M}0.0033
?MAGE/WARLOCK/PRIEST;w1420,1577,1862,8;w1420,1574,1866,;o159,10,383;V;n1857;M{0.0050;i159,{10
?MAGE/WARLOCK/PRIEST;#LL6;w1420,1577,1862,8;w1420,1574,1866,;o159,5,383;V;n1857
t364;a3095<WARRIOR;a3096<ROGUE;a3097<PRIEST;a3098<MAGE;a3099<WARLOCK;a98601<PALADIN;a3901;n1859;w1420,1617,1843,10;w1420,1640,1843,;a376;n1860;w1420,1639,1848,;t3099<WARLOCK;w1420,1637,1839,<WARLOCK;n1863<WARLOCK;t3098<MAGE;w1420,1635,1847,<MAGE;n1861<MAGE;t3097<PRIEST;n1869<PRIEST;w1420,1628,1849,<PRIEST
?PALADIN;w1420,1628,1837,;t98601;a90902;n1870
?PALADIN;#WL7;c90902,1;n1871
?MAGE/WARLOCK/PRIEST;w1420,1577,1862,8;w1420,1574,1866,;o159,10,383;n1857;qo364
#W+;c3901,1;m1866
#l;w1420,1482,2127,0;w1420,1713,1829,40;w1420,1701,1858,40;w1420,1696,1908,40;w1420,1693,1928,40;w1420,1674,1985,40;w1420,1634,2040,40;w1420,1605,2073,40;w1420,1584,2098,40;w1420,1549,2080,40;w1420,1482,2127,40;c376,1;m1855;m1872;c376,2;m1856;m1873
#l;w1420,1595,1985,0;w1420,1595,1985,30;w1420,1628,2009,30;w1420,1584,2025,30;w1420,1576,2054,30;w1420,1529,2044,30;w1420,1512,2007,30;w1420,1500,1975,30;w1420,1487,1938,30;w1420,1542,1939,30;c3901,1;m1866
#o;#l;#LL7;w1420,1595,1985,30;w1420,1628,2009,30;w1420,1584,2025,30;w1420,1576,2054,30;w1420,1529,2044,30;w1420,1512,2007,30;w1420,1500,1975,30;w1420,1487,1938,30;w1420,1542,1939,30;x3,895,<PALADIN;x3,940,<WARRIOR/ROGUE;x3,980,<!WARRIOR !ROGUE !PALADIN;m1867;m1868
?PALADIN;w1420,1594,1876,;c90902,1;n1871
?MAGE/WARLOCK/PRIEST/PALADIN;w1420,1576,1862,8;w1420,1574,1866,;V;n1857;M}0.1;qo3901;i159,{20
t3901;n1859;w1420,1617,1843,10;w1420,1640,1843,;t376;a6395;n1860;w1420,1639,1848,
?PALADIN;w1420,1568,1859,;V;n1864;M}0.1;qo90902
w1420,1628,1837,;t90902<PALADIN;a91208<PALADIN;a91209<PALADIN;a98389;n1870
?PALADIN;w1420,1628,1837,;r20271;r19740;n1870;M{0.02
?PALADIN;#o;w1420,1628,1837,;r20271;n1870;M{0.01
?PRIEST;w1420,1628,1849,;r589;n1869;M{0.021
?PRIEST;w1420,1628,1849,;r2052;r589;n1869;M{0.021
?PRIEST;w1420,1628,1849,;r1243;r589;n1869;M{0.011
?PRIEST;#o;w1420,1628,1849,;r589;n1869;M{0.01
?WARLOCK;w1420,1637,1839,;r172;n1863
?MAGE;w1420,1635,1847,;r116;n1861
w1420,1617,1843,10;a3902;w1420,1605,1861,;n1874;a380;w1420,1581,1849,;n1875
?ROGUE/WARRIOR/PALADIN;w1420,1568,1859,;V;n1864;M}0.1;qo3095<WARRIOR;qo3096<ROGUE
?WARRIOR;w1420,1557,1862,;t3095;r100;r772;n1865;M{0.02
?WARRIOR;#o;#LL8;w1420,1557,1862,;t3095;r772;n1865;M{0.01
?ROGUE;#o;#LL8;w1420,1563,1860,;t3096;n1876
?ROGUE/WARRIOR/PALADIN;w1420,1577,1855,;r2575;o2901,1,792;n1877
#l;w1420,1571,1898,0;w1420,1571,1898,12;w1420,1551,1898,12;w1420,1547,1891,12;w1420,1542,1868,12;w1420,1506,1892,12;w1420,1536,1937,12;w1420,1552,1936,12;w1420,1594,1985,12;w1420,1599,1971,12;w1420,1601,1954,12;w1420,1617,1956,12;c3902,1
?PALADIN;w1420,1782,1915,;c91208,1;m1878
#l;#LL9;w1420,1680,2110,0;w1420,1680,2110,40;w1420,1686,2150,40;w1420,1712,2157,40;w1420,1750,2135,40;w1420,1783,2117,40;w1420,1755,2081,40;w1420,1757,2048,40;w1420,1732,2044,40;w1420,1710,2048,40;w1420,1693,2074,40;c380,1;m1879
#l;w1420,1757,2082,0;w1420,1757,2082,25;w1420,1749,2058,25;w1420,1774,2013,25;w1420,1806,2055,25;w1420,1800,2091,25;w1420,1816,2138,25;w1420,1790,2150,25;c380,1;m1879
#W+;w1420,1822,2048,15;w1420,1844,2042,30
#W+;c98389,1;m1880
#l;w1420,1918,2044,0;w1420,1844,2042,30;w1420,1876,2044,20;w1420,1899,2020,20;w1420,1941,2007,20;w1420,1984,2033,20;w1420,1954,2079,20;w1420,1918,2044,20;c380,2;m1881
w1420,1922,2046,;c98389,1;m1880
#WL10;k;n1727
#LL10;w1420,1605,1861,;t3902;n1874
#LL12;w1420,1581,1849,0;t380;a381;n1875
w1420,1628,1837,;t91208<PALADIN;t98389;n1870
?ROGUE/WARRIOR/PALADIN;w1420,1568,1859,;V;n1864;qo6395
?WARLOCK/MAGE/PRIEST;w1420,1574,1866,;o159,15,383<WARLOCK/MAGE/PRIEST;V;n1857;qo6395;i159,{15
#l;#QL12;w1420,1401,1767,0;w1420,1401,1767,40;w1420,1386,1744,40;w1420,1368,1728,40;w1420,1342,1741,40;w1420,1314,1735,40;w1420,1320,1752,40;w1420,1315,1766,40;w1420,1294,1781,40;w1420,1284,1817,40;w1420,1290,1842,40;w1420,1287,1877,40;w1420,1333,1869,40;w1420,1365,1868,40;w1420,1384,1867,40;w1420,1368,1831,40;w1420,1341,1791,40;w1420,1365,1784,40;c381,1;m1882;m1883
w1420,1375,1980,;o16333,1,6395;m1884
#W+;k;n1727
w1420,1625,1877,;c6395,1
t6395;n1860;w1420,1617,1843,10;w1420,1639,1848,;a5651<PRIEST;n1869<PRIEST;w1420,1628,1849,<PRIEST
#s;#LL11;w1420,1581,1849,0;t381;a382;n1875
w1420,1568,1859,;V;n1864
#QL11;w1420,1384,1764,;c382,1;m1885
w1420,1581,1849,;t382;a383;a96656;n1875
#l;w1420,1493,2045,50;w1420,1436,2134,50;w1420,1369,2125,50;w1420,1327,2049,50;w1420,1338,1940,50;w1420,1401,1767,50;w1420,1386,1744,50;w1420,1368,1728,50;w1420,1342,1741,50;w1420,1314,1735,50;w1420,1320,1752,50;w1420,1315,1766,50;w1420,1294,1781,50;w1420,1284,1817,50;w1420,1290,1842,50;w1420,1287,1877,50;w1420,1333,1869,50;w1420,1365,1868,50;w1420,1384,1867,50;w1420,1368,1831,50;w1420,1341,1791,50;w1420,1365,1784,50;w1420,1401,1767,50;x5,1940,<!PALADIN;x5,1850,<PALADIN
w1420,1305,2127,;a8;n1886]] },
    { "F", "06-12 Tirisfal Glades", 6, 12, "12-14 Silverpine Forest;12-17 The Barrens", "", [[
w1420,1185,2206,;a365;n1887
#l;w1420,497,2257,0;w1420,1191,2198,0;w1420,1191,2198,40;w1420,1134,2177,40;w1420,1064,2202,40;w1420,945,2127,40;w1420,825,2092,40;w1420,741,2112,40;w1420,660,2196,40;w1420,571,2251,40;w1420,497,2257,40;a5481;m1888
?PRIEST;w1420,657,2165,;r3908;n1889
#W+;k;n1727
w1420,391,2289,;a86784;n1890
#W+;c86784,1
w1420,403,2288,;a404;n1831
#l;w1420,604,2268,40;w1420,540,2220,40;w1420,306,2180,40;w1420,376,2246,40;w1420,443,2259,40;c86784,1
w1420,446,2166,;t86784;t96656;a96607;n1891
w1411,-4715,140,;c96607,1;c96607,2
w1420,445,2166,;t96607;n1891;a96658
w1420,347,2259,;a367;n1833;x{6,0,1
w1420,297,2278,;t383;a427;a99141;a99134;n1892
#WL1;U286176;c99134,1
?ROGUE;#o;w1420,270,2253,;o3131,200,786;n1893;e;e;M{0.07
?ROGUE;#o;w1420,317,2227,;V;n1894;e;e
?ROGUE;#o;w1420,317,2227,;o2494,1,404;M{0.0381;e;e
?ROGUE;#o;#WL1;U3131;i3131,1;e;e
?ROGUE;#o;#WL1;U2494;i2494,1;e;e
?WARRIOR;#o;w1420,317,2227,;V;n1894;e;e
?WARRIOR;#o;w1420,317,2227,;o2488,1,404;M{0.0510;e;e
?WARRIOR;#o;#WL1;U2488;i2488,1;e;e
?PALADIN;w1420,312,2251,;c91209,1;t91209;n1895
?PALADIN;w1420,312,2251,;r679;n1895;x{6,0,1
?PALADIN;#o;w1420,317,2227,;V;n1894;e;e
?PALADIN;#o;w1420,317,2227,;o2493,1,404;M{0.0666;e;e
?PALADIN;#o;#WL1;U2493;i2493,1;e;e
w1420,245,2269,;t8;B1896;n1838;b2119
#o;w1420,245,2269,;t8;n1838;qo8
w1420,243,2288,;r2550;t96658;n1897;M{0.001
w1420,237,2249,;a375;n1898;x{7,0,1
?PRIEST;w1420,251,2265,;t5651;a5650;r591;r17;r2052;n1835
?MAGE;w1420,233,2257,;r143;r2136;n1836
?WARRIOR;w1420,238,2255,;r3127;n1828;M{0.01
?ROGUE;w1420,243,2271,;r1757;n1830;M{0.01
?WARLOCK;w1420,252,2253,;o16321,1,404;V;n1899;r6307
?WARLOCK;w1420,250,2259,;r695;r1454;n1837;M{0.02
?WARLOCK;w1420,250,2259,;r695;n1837
?PRIEST/WARLOCK;w1420,243,2284,;r7411;n1900
w1420,245,2269,;V<MAGE/PRIEST/PALADIN;V<WARRIOR/ROGUE;V<WARLOCK;M{0.0125;n1838
w1420,85,2024,;c99141,2;n1901
w1420,77,2027,;a97558;n1902
w1420,347,2259,;a367;n1833
?PRIEST;w1420,359,2437,;c5650,1;n1903
#WL2;c5481,1
#WL3;c367,1;c97558,2;m1904
#l;#LL1;w1420,655,2121,0;w1420,550,2315,50;w1420,623,2323,50;w1420,678,2320,50;w1420,716,2282,50;w1420,682,2219,50;w1420,670,2129,50;w1420,595,2135,50;w1420,614,2083,50;w1420,655,2121,50;c404,1;m1905;m1906
#l;#LL2;w1420,497,2257,40;w1420,571,2251,40;w1420,660,2196,40;w1420,741,2112,40;w1420,825,2092,40;w1420,945,2127,40;w1420,1064,2202,40;w1420,1134,2177,40;w1420,1191,2198,40;w1420,1191,2198,0;w1420,497,2257,0;c99141,3;n1888
#l;#LL4;w1420,1246,2312,0;w1420,1026,2110,0;w1420,1246,2312,50;w1420,1026,2110,50;c5481,1
?PRIEST;#WL5;#o;o2589,60,;e;e
#l;#LL3;w1420,1378,2329,0;w1420,1352,2266,50;w1420,1378,2329,50;w1420,1402,2359,50;w1420,1448,2337,50;w1420,1438,2304,50;w1420,1471,2284,50;w1420,1378,2329,50;c365,1
#WL6;c427,1;m1907
w1420,1588,2440,;a99144;a1;n1908
#LL6;w1420,1268,2368,;c99144,1;n1908
#l;w1420,1597,2290,0;w1420,1509,2351,50;w1420,1513,2299,50;w1420,1597,2290,50;w1420,1677,2317,50;w1420,1682,2354,50;w1420,1650,2406,50;w1420,1632,2437,50;w1420,1581,2487,50;w1420,1509,2473,50;w1420,1492,2395,50;w1420,1509,2351,50;c427,1;m1907
#l;w1420,1239,2425,0;w1420,1239,2425,60;w1420,1205,2543,60;w1420,1123,2397,60;c367,1;c97558,2;m1904
#WL7;k
#l;w1420,426,2363,0;w1420,399,2337,30;w1420,426,2363,30;w1420,356,2430,30;t5481;a5482;n1909
#o;#WL8;U286176;c99134,1
w1420,403,2288,;t404;a426;c99141,1;n1831
w1420,347,2259,;t367;t365;a368;a407;n1833
w1420,348,2265,;a95314;n1910;x{7,0,1
?MAGE;#LL8;o208185,1,
#o;#l;w1420,290,2273,30;w1420,257,2240,30;w1420,313,2259,30;U286176;c99134,1
#LL7;w1420,296,2278,;t427;a370;t99141;t99134;n1892
a374;n1911;w1420,280,2271,;a398;w1420,289,2285,;a358;n531;w1420,265,2306,
?PALADIN;w1420,312,2251,;t99144;r853;n1895;x{8,0,1
?PALADIN;#o;w1420,312,2251,;t99144;n1895
?PRIEST;w1420,251,2265,;t5650;r591;r17;n1835
w1420,237,2249,;a375;n1898
?PRIEST;w1420,251,2265,;r139;n1835;x{8,0,1
?MAGE;w1420,233,2257,;r205;n1836;x{8,0,1
?WARRIOR;w1420,238,2255,;r284;n1828;x{8,0,1
?ROGUE;w1420,243,2271,;r6760;n1830;x{8,0,1
?WARLOCK;w1420,250,2259,;r980;n1837;x{8,0,1
?MAGE/PRIEST/WARLOCK;w1420,245,2269,;V<MAGE/PRIEST;V<WARLOCK;M{0.0125;n1838
w1420,243,2288,;r2550;t96658;n1897
?ROGUE/WARRIOR;w1420,240,2246,;r3273;n1912
?ROGUE;#o;w1420,317,2227,;V;n1894;e;e
?ROGUE;#o;w1420,317,2227,;o2494,1,367;M{0.0381;e;e
?ROGUE;#o;#WL9;U2494;i2494,1;e;e
?WARRIOR;#o;w1420,317,2227,;V;n1894;e;e
?WARRIOR;#o;w1420,317,2227,;o2488,1,367;M{0.0510;e;e
?WARRIOR;#o;#WL9;U2488;i2488,1;e;e
?PALADIN;w1420,312,2251,;r679;n1895;x{6,0,1
?PALADIN;#o;w1420,317,2227,;V;n1894;e;e
?PALADIN;#o;w1420,317,2227,;o2493,1,367;M{0.0666;e;e
?PALADIN;#o;#WL9;U2493;i2493,1;e;e
w1420,270,2253,;o4496,1,5482;n1893;M{0.05
?ROGUE/WARRIOR;#o;#l;w1420,482,1951,0;w1420,403,2086,50;w1420,413,1980,50;w1420,482,1951,50;w1420,560,1901,50;w1420,646,1962,50;w1420,750,1994,50;w1420,870,2004,50;w1420,951,2039,50;w1420,1068,1975,50;c375,1;c97558,1;m1913;m1914
?ROGUE/WARRIOR;#o;#l;#LL10;w1420,482,1951,0;w1420,403,2086,50;w1420,413,1980,50;w1420,482,1951,50;w1420,560,1901,50;w1420,646,1962,50;w1420,750,1994,50;w1420,870,2004,50;w1420,951,2039,50;w1420,1068,1975,50;x7,3260,
?ROGUE/WARRIOR;#o;w1420,276,2260,;c375,2;n1915;i2876,5;qa375
?ROGUE/WARRIOR;#o;w1420,237,2249,;t375;n1898;qc375
?WARRIOR;w1420,238,2255,;r284;n1828;x{8,0,1
?ROGUE;w1420,243,2271,;r6760;n1830;x{8,0,1
?ROGUE;#o;w1420,317,2227,;V;n1894;e;e
?ROGUE;#o;w1420,317,2227,;o2494,1,398;M{0.0381;e;e
?ROGUE;#o;#WL9;U2494;i2494,1;e;e
?WARRIOR;#o;w1420,317,2227,;V;n1894;e;e
?WARRIOR;#o;w1420,317,2227,;o2488,1,398;M{0.0510;e;e
?WARRIOR;#o;#WL9;U2488;i2488,1;e;e
#W+;c5482,1;qo5482
#l;w1420,537,2556,0;w1420,489,2642,40;w1420,561,2597,40;w1420,598,2514,40;w1420,537,2556,40;w1420,483,2514,40;c358,1;c358,3;m1916
#W+;c358,2;c358,3;m1917
#l;#LL9;w1420,436,2755,0;w1420,427,2802,30;w1420,437,2754,30;w1420,467,2699,30;w1420,501,2670,30;w1420,544,2670,30;w1420,537,2628,30;w1420,562,2569,30;w1420,535,2587,30;w1420,477,2573,30;w1420,399,2544,30;w1420,375,2612,30;w1420,396,2676,30;w1420,436,2755,30;c5482,1;qo5482
#WL11;c358,2;c358,3;m1917
#LL11;w1420,383,2911,;c398,1;m1918
#l;w1420,332,2862,0;w1420,380,2769,50;w1420,332,2862,50;w1420,401,2895,50;w1420,318,2696,50;c358,2;c358,3;m1917
#l;w1420,332,2862,0;w1420,380,2769,50;w1420,332,2862,50;w1420,401,2895,50;w1420,318,2696,50;c358,3;m1917;m1919;m1916
#l;#LL12;w1420,343,2998,0;w1420,350,2962,50;w1420,343,2998,50;w1420,293,2974,50;w1420,255,2952,50;w1420,188,2950,50;w1420,65,2927,50;w1420,-16,2965,50;w1420,-49,3040,50;c368,1;c97558,3;m1920;m1921;m1922
#l;w1420,138,2830,0;w1420,138,2830,50;w1420,121,2727,50;w1420,128,2602,50;w1420,211,2546,50;w1420,146,2408,50;w1420,95,2312,50;w1420,40,2248,50;w1420,-137,2206,50;w1420,-191,2388,50;c375,1;c97558,1;m1913;m1914
#WL13;h;S159,0;b1497;H}0
#WL13;s159;S159,0;H{0
?skip;#WL13;k
w1420,244,2262,;a354;a362;n1834
w1420,276,2260,;c375,2;n1915;qa375
w1420,296,2278,;t398;n1892
w1420,265,2306,;t358;a405<MAGE/WARLOCK;a359;n531
w1420,237,2249,;t375;n1898;qc375
?PRIEST;w1420,251,2265,;r139;n1835;x{8,0,1
?MAGE;w1420,233,2257,;r205;n1836;x{8,0,1
?WARRIOR;w1420,238,2255,;r284;n1828;x{8,0,1
?ROGUE;w1420,243,2271,;r6760;n1830;x{8,0,1
?WARLOCK;w1420,250,2259,;r980;n1837;x{8,0,1
?ROGUE/WARRIOR;w1420,240,2246,;r3273;n1912
#LL13;w1420,245,2269,;o1179,20,426<MAGE/PRIEST/PALADIN;o4605,20,426<ROGUE/WARRIOR;o1179,10,426<WARLOCK;o4605,10,426<WARLOCK;M{0.025<WARRIOR/ROGUE;M{0.0375<MAGE/PRIEST/WARLOCK/PALADIN;n1838
?PALADIN;w1420,312,2251,;r853;n1895;x{8,0,1
?ROGUE;#o;w1420,317,2227,;V;n1894;e;e
?ROGUE;#o;w1420,317,2227,;o2494,1,354;M{0.0381;e;e
?ROGUE;#o;#WL14;U2494;i2494,1;e;e
?WARRIOR;#o;w1420,317,2227,;V;n1894;e;e
?WARRIOR;#o;w1420,317,2227,;o2488,1,354;M{0.0510;e;e
?WARRIOR;#o;#WL14;U2488;i2488,1;e;e
?PALADIN;w1420,312,2251,;r679;n1895;x{6,0,1
?PALADIN;#o;w1420,317,2227,;V;n1894;e;e
?PALADIN;#o;w1420,317,2227,;o2493,1,354;M{0.0666;e;e
?PALADIN;#o;#WL14;U2493;i2493,1;e;e
?skip;w1420,308,2246,;V;n1923
w1420,76,2027,;t97558;n1902
w1420,74,2022,;t359;a360;a356;n1839
w1420,347,2259,;t368;a369;n1833
#l;#LL15;w1420,426,2363,0;w1420,399,2337,30;w1420,426,2363,30;w1420,356,2430,30;t5482;a99142;n1909
#LL16;w1420,882,2511,100;w1420,893,2521,;s157;qo362
#WL17;o2839,1,361;a361;U2839
#WL17;c426,1;m1924;m1925;c426,2;m1926
#LL18;w1420,894,2609,;c362,1;m1927
w1420,804,2752,;c354,2;m1928
#l;#LL17;w1420,996,2899,0;w1420,1058,2776,60;w1420,999,2904,60;w1420,919,2940,60;w1420,1098,2876,60;w1420,1098,2876,60;w1420,996,2899,60;c354,3;m1929;c354,1;m1930
#l;#LL14;w1420,996,2899,0;w1420,1058,2776,60;w1420,999,2904,60;w1420,919,2940,60;w1420,1098,2876,60;w1420,1098,2876,60;w1420,996,2899,60;c426,1;m1924;m1925;c426,2;m1926
#o;#l;w1420,858,2794,60;w1420,880,2884,60;w1420,953,2926,60;w1420,1025,2908,60;w1420,1041,2793,60;w1420,919,2780,60;w1420,953,2926,60;x9,3840,;i2839,{1
#o;#l;w1420,858,2794,60;w1420,880,2884,60;w1420,953,2926,60;w1420,1025,2908,60;w1420,1041,2793,60;w1420,919,2780,60;w1420,953,2926,60;x9,3360,;i2839,1
#WL19;k;x{10,0,1
#WL19;s159
w1420,403,2288,;t426;n1831
t361;n1931;w1420,251,2253,;t354;t362;a355;n1834;w1420,244,2262,;qo361
w1420,244,2262,;t354;t362;a355;n1834
w1420,265,2306,;t360;t355;n531
?PRIEST;w1420,251,2265,;R;n1835
?WARRIOR;#o;X1505;qo1505
?WARRIOR;#o;X1498;qo1498
?WARRIOR;w1420,238,2254,;R;a1818;n1828<WARRIOR;qa1498
?WARLOCK;w1420,249,2251,;a1478;n1829
?WARLOCK;w1420,250,2259,;r707;n1837
?ROGUE;w1420,243,2271,;R;a1885;n1830
?MAGE;w1420,234,2257,;a1881;n1836
#LL19;w1420,245,2269,;o1179,20,370<MAGE/PRIEST/SHAMAN;o4605,20,370<ROGUE/WARRIOR;o1179,15,370<WARLOCK;o4605,15,370<WARLOCK;M{0.075<WARLOCK;M{0.05<!WARLOCK;n1838
?WARRIOR;w1420,404,2288,;t1818;a1819;n1831;qa1498
?WARRIOR;w1420,360,2376,;c1819,1;m1832
?WARRIOR;w1420,404,2288,;t1819;a1820;n1831
w1420,255,2226,;a96895;n1827
?PALADIN;w1420,312,2251,;a91282;R;n1895
?WARLOCK;#W+;w1420,241,1878,20;Z1458,
?WARLOCK;#W+;w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15
?WARLOCK;w1458,57,1712,;t1478;a1473
?WARLOCK;w1458,67,1766,;t405;n1932
?WARLOCK;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420;Z1420,
?WARLOCK;#W+;w1420,726,1802,;c1473,1
#l;#LL20;w1420,771,1763,40;w1420,764,1821,40;w1420,722,1857,40;w1420,695,1848,40;w1420,642,1800,40;w1420,651,1749,40;w1420,685,1742,40;w1420,727,1742,40;c370,1;m1933;c370,2;m1934;c370,3;m1935;c374,1
?WARLOCK;w1420,726,1802,;c1473,1
?!PRIEST;#WL21;w1458,715,1604,35;w1458,653,1623,35;w1458,634,1670,35;w1458,540,1665,10;w1458,481,1660,10;w1458,476,1632,10;w1458,439,1627,10;w1458,435,1599,10;z1458;Z1458,
?ROGUE;w1458,324,1668,;r201;n803
?WARRIOR/ROGUE;w1458,335,1638,;r2575;n1936
?WARRIOR/ROGUE;w1458,329,1642,;o2901,1,371;n1937;r2575
?WARRIOR/ROGUE;w1458,296,1692,;r2018;n1938;r2575
?WARLOCK;w1458,57,1712,;t1473;a1471;n1846
?WARLOCK;#W+;U6284
?WARLOCK;w1458,42,1704,;c1471,1;m1847;U6284
?WARLOCK;w1458,57,1712,;t1471;n1846
?WARRIOR;#o;w1458,134,1562,;o1198,1,371;M{0.2543;e;e;n1939
?WARRIOR;#o;#WL22;U1198;i1198,1;e;e
?ROGUE;#o;w1458,134,1562,;o851,1,371;M{0.1922;e;e;n1939
?ROGUE;#o;#WL22;U851;i851,1;e;e
?ROGUE;#o;w1458,130,1560,;o3107,200,371;n1036;e;e;M{0.03
?ROGUE;#o;#WL22;U3107;i3107,1;e;e
?ROGUE;#o;#WL22;U3107;i3107,1;e;x{11,0,1
?ROGUE;w1458,72,1436,;t1885;a1886;n1845
?MAGE;w1458,169,1663,;t79095;n1940;i208185,1
?MAGE;#o;X1883;qo1883
?MAGE;w1458,57,1813,;t1881;a1882;n863
?MAGE;w1458,67,1766,;t405;n1932
?PALADIN;#LL21;w1458,223,1635,;B285;n286;b1497
#o;#LL22
?skip;w1458,59,1748,;w1458,222,1780,30
?!PRIEST;#WL23;w1420,235,1884,;z1420;Z1420,
?Scourge ROGUE;#s;#WL24;c1886,1;m1941;qo1886
#o;w1420,280,2271,;t374;n1911;qc374
#LL23;w1420,296,2278,;t370;a371;n1892
w1420,270,2253,;o4496,1,356;n1893;M{0.05
?WARRIOR;w1420,244,2262,;t1820;n1834
#LL25;w1420,245,2269,;o1179,20,96898<MAGE/PRIEST/PALADIN;o4605,20,96898<ROGUE/WARRIOR;o1179,10,96898<WARLOCK;o4605,10,96898<WARLOCK;M{0.025<WARRIOR/ROGUE;M{0.0375<MAGE/PRIEST/WARLOCK/PALADIN;n1838
w1420,55,1997,;t96895;a96897;a96898;n1840
w1420,-130,1908,;c96897,2;m1841;c96897,1;m160;c96898,1
w1420,54,1996,;t96897;t96898;a96899;n1840
#LL24;w1420,-424,1977,;s165;qo356
#WL26;c99142,1
?MAGE;#W+;c356,1;m1842;c356,2;m1843
?MAGE;w1420,-468,1970,;c1882,1
#l;#LL26;w1420,-325,2000,0;w1420,-325,2000,50;w1420,-331,2041,50;w1420,-359,2073,50;w1420,-421,2070,50;w1420,-465,2070,50;w1420,-516,2017,50;w1420,-466,1986,50;w1420,-437,1952,50;w1420,-355,1970,50;c356,1;m1842;c356,2;m1843
w1420,-355,2049,;c99142,1
?PALADIN;#WL27;o2589,10,
#o;#s;#l;#LL28;w1420,-625,2114,0;w1420,-452,2183,0;w1420,-574,2138,0;w1420,-625,2114,40;w1420,-655,2185,40;w1420,-652,2239,40;w1420,-550,2173,40;w1420,-452,2183,40;w1420,-408,2172,40;w1420,-406,2114,40;w1420,-453,2128,40;w1420,-574,2138,40;c371,2;c374,1;m1942;m1934;qo374
#s;#l;#LL29;#QL28;w1420,-625,2114,0;w1420,-452,2183,0;w1420,-574,2138,0;w1420,-625,2114,40;w1420,-655,2185,40;w1420,-652,2239,40;w1420,-550,2173,40;w1420,-452,2183,40;w1420,-408,2172,40;w1420,-406,2114,40;w1420,-453,2128,40;w1420,-574,2138,40;c371,2;m1942;qd374
w1420,-528,2146,;c371,1;m1943
#l;#LL27;#QL29;w1420,-809,2189,0;w1420,-740,2164,30;w1420,-809,2189,30;w1420,-878,2195,30;w1420,-946,2181,30;w1420,-986,2224,30;w1420,-1020,2275,30;w1420,-1075,2314,30;w1420,-1073,2382,30;w1420,-1028,2432,30;w1420,-809,2431,30;w1420,-786,2353,30;w1420,-738,2268,30;c369,1;m1944
?skip;w1420,-38,2570,;c357,1
#WL30;s159;S159,0
?skip;#WL30;w1420,24,2483,;k
w1420,347,2259,;t369;a492;a445;n1833
w1420,296,2278,;t371;n1892
w1420,265,2306,;t360;t355;n531
w1420,280,2271,;t374;n1911
w1420,245,2269,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n1838
#LL30;t407;w1420,233,2292,;n1945;t492;w1420,234,2289,;n1946
?PRIEST;w1420,251,2265,;R;n1835;x{12,0,1
?WARRIOR;w1420,238,2255,;r7384;n1828;x{12,0,1
?WARLOCK;w1420,250,2259,;r755;n1837;x{12,0,1
?ROGUE;w1420,243,2271,;r1766;n1830;x{12,0,1
?MAGE;w1420,234,2257,;r145;n1836;x{12,0,1
?PALADIN;w1420,312,2251,;r678;n1895;x{12,0,1
#l;w1420,426,2363,0;w1420,399,2337,30;w1420,426,2363,30;w1420,356,2430,30;t99142;n1909
?!PALADIN;#o;l11
#W+;w1420,1732,2438,50;w1420,1834,2424,50;w1420,1963,2341,50;w1420,2041,2352,50;w1420,2050,2463,50
?PALADIN;w1420,2046,2475,;t91282;a91285;n1947
w1420,2038,2490,;t96899;a96896;n505
w1420,2038,2490,;t96896;a98545;n505
w1420,2041,2416,;a99152;n1948
w1420,2122,2437,;a99153;n1949
?PALADIN;#l;w1420,2424,2152,0;w1420,2212,2023,0;w1420,2424,2152,50;w1420,2212,2023,50;c91285,2;m1950;c91285,1;m1951
?PALADIN;w1420,2046,2476,;t91285;a91294;n1947
?PALADIN;w1420,2039,2416,;c91294,1;n1948
?PALADIN;w1420,1961,2335,;c91294,3;n1952
?PALADIN;w1420,2008,2491,;c91294,2;n1953
?PALADIN;w1420,2035,2492,;c91294,4;n1954
?PALADIN;w1420,2035,2492,;t91294;a91317;n1954
?PALADIN;w1420,2008,2491,;a91316;n1953
?PALADIN;#W+;c91317,3;m1955;c91317,2;m1956
?PALADIN;w1420,2515,1904,;c91317,1;m1957
?PALADIN;w1420,2488,1910,;c91317,3;m1955;c91317,2;m1956
#LL31;w1420,2450,1858,10;qo99152,95314,99153
#WL32;#QL31;c99152,1;m1958;m1959
#WL33;#QL31;c91316,1<PALADIN;c95314,1
w1420,2648,2027,;U268812;o268812,1,95328;a95328;m1960
#LL32;#QL31;w1420,2592,1748,;c99153,1
#LL33;#QL31;w1420,2556,1869,;c99152,1;m1958;m1959
#QL31;w1420,2648,1816,;c91316,1<PALADIN;c95314,1
?skip;#W+;k
w1420,2037,2417,;t99152;n1948
w1420,2122,2437,;t99153;n1949
?PALADIN;w1420,2008,2491,;t91316;n1953
?PALADIN;w1420,2035,2492,;t91317;a95803;a94427;n1954
?!PALADIN;#WL34;h;S159,0;b1497;H}0
?!PALADIN;#WL34;s159;S159,0;H{0
?PRIEST;w1420,251,2265,;R;n1835;x{12,0,1
?WARRIOR;w1420,238,2255,;r7384;n1828;x{12,0,1
?WARLOCK;w1420,250,2259,;r755;n1837;x{12,0,1
?ROGUE;w1420,243,2271,;r1766;n1830;x{12,0,1
?MAGE;w1420,234,2257,;r145;n1836;x{12,0,1
?!PALADIN;w1420,348,2265,;t95314;n1910
?PRIEST;#o;w1420,251,2265,;R;n1835;x{12,0,1
?WARRIOR;#o;w1420,238,2255,;r7384;n1828;x{12,0,1
?WARLOCK;#o;w1420,250,2259,;r755;n1837;x{12,0,1
?ROGUE;#o;w1420,243,2271,;r1766;n1830;x{12,0,1
?MAGE;#o;w1420,234,2257,;r145;n1836;x{12,0,1
#o;#LL35
?ROGUE;#WL36;c1886,1;m1941;qo1886
?!PALADIN;#LL34;w1420,74,2022,;t356;n1839
?!PALADIN;#LL36;#WL37;w1420,241,1878,20;Z1458,
?!PALADIN;#WL37;w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15
?!PALADIN;w1458,223,1635,;B285;n286;b1497
?PALADIN;#WL37;h;H}0;b1497;Z1458,
?PALADIN;w1458,245,1638,;t94427;a94434;t94434;a94435;n1961
#LL37;w1458,201,1575,;t98545;n1962
?ROGUE;#o;w1458,134,1562,;o851,1,372;M{0.1922;e;e;n1939
?ROGUE;#o;#WL38;U851;i851,1;e;e
?WARRIOR;#o;w1458,134,1562,;o1198,1,372;M{0.2543;e;e;n1939
?WARRIOR;#o;#WL38;U1198;i1198,1;e;e
w1458,224,1648,;o730,3,91920;n1612
?MAGE;w1458,57,1813,;t1882;n863
?ROGUE;w1458,72,1436,;t1886;n1845;qc1886
?ROGUE;w1458,72,1436,;a1898;n1845;qd1886
?ROGUE;w1458,347,1389,;t1898;a1899;n1615;qd1886
?ROGUE;w1458,341,1386,;c1899,1;qd1886
?ROGUE;w1458,72,1436,;t1899;a1978;n1845;qd1886
?ROGUE;w1420,374,1465,40;w1420,333,1288,;t1978;n165;qd1886
w1458,400,1777,;t95328;n1963;qo95328
?PRIEST;#o;w1458,257,1560,;o11287,1,435;n806;e<PRIEST/MAGE/WARLOCK;e<PRIEST/MAGE/WARLOCK
?PRIEST;#o;w1458,403,1761,;t5658;n535;e;e;r2652
?PRIEST;#o;w1458,201,1687,;r3908;n1964;e;e
?PRIEST;#o;w1458,194,1682,;o2996,30,435;e;e
?PRIEST;#o;w1458,201,1687,;r7623;n1964;e;e
?PRIEST;#o;w1458,196,1685,;o2320,30,435;n1850;e;e
?PRIEST;#o;o6238,9,398;e;e
?PRIEST;#o;w1458,274,1482,;r7411;n1848;e;e
?PRIEST;#o;w1458,275,1488,;o6218,1,435;o4470,1,435;n1851;e;e
?PRIEST;#o;w1458,273,1492,;r14293;n1852;e;e
?PRIEST;#o;#LL39;o11287,1,435;e;e
?PRIEST;#o;#WL40;U11287;i11287,1;e;e
?PALADIN;#W+;w1458,374,1465,10;w1458,429,1409,10;w1458,438,1377,10;w1458,429,1341,10;w1458,403,1315,10;w1458,365,1304,10
?PALADIN;w1458,316,1291,;t95803;n1616
?PALADIN;#WL41;w1420,235,1884,;z1420;Z1420,
?PALADIN;w1420,74,2022,;t356;n1839
?PALADIN;w1420,312,2251,;r678;n1895;x{12,0,1
?PALADIN;w1420,348,2265,;t95314;n1910
?PALADIN;#W+;w1420,1732,2438,50;w1420,1834,2424,50;w1420,1963,2341,50;w1420,2041,2352,50;w1420,2050,2463,50
?PALADIN;w1420,2035,2492,;t94435;a94436;n1954
?PALADIN;w1420,2043,2497,;t94436;a94438;n1965;qo94436
?PALADIN;#o;w1420,2043,2497,;a94438;n1965;qd94436
?PALADIN;#W+;w1420,-885,2400,50
?PALADIN;#W+;U6866;n1966
?PALADIN;w1420,-885,2400,;t94438;a94440;n1966;qd94436
?PALADIN;w1420,-890,2531,;c94440,1;m1942;m1934;qd94436
?PALADIN;#W+;w1420,1732,2438,50;w1420,1834,2424,50;w1420,1963,2341,50;w1420,2041,2352,50;w1420,2050,2463,50
?PALADIN;w1420,2044,2497,;t94440;a94441;n1965;qd94436
?PALADIN;#LL42;w1420,2035,2492,;t94441;n1954;qd94436
?!PALADIN;#o;#WL40;X96899
?!PALADIN;#o;#WL40;X95314
?!PALADIN;#W+;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420
#LL40;w1420,629,1553,;z1421]] },
    { "F", "12-14 Silverpine Forest", 12, 14, "12-17 The Barrens", "", [[
?Scourge ROGUE;#s;#WL1;c1886,1;m1941
w1421,1090,1410,;a435;a1;n1967
w1421,1088,1379,30;w1421,1088,1347,30;w1421,1091,1313,30;w1421,1205,1290,;c435,1;m1968;qo435
w1421,1205,1290,;t435;a429;a449;n1969;qc435
#o;w1421,1205,1290,;a429;n1969
#WL2;o3164,3,429;m1968;m1970;m1971
#l;w1421,941,1210,0;w1421,707,1317,0;w1421,941,1210,50;w1421,830,1309,50;w1421,707,1317,50;o730,3,91920;m1972;m1973
w1421,1090,1410,;a435;a1;n1967
#LL2;w1421,1088,1379,30;w1421,1088,1347,30;w1421,1091,1313,30;w1421,1205,1290,;c435,1;m1968;qo435
#l;w1421,1026,1385,0;w1421,1100,1214,50;w1421,998,1231,50;w1421,955,1286,50;w1421,925,1372,50;w1421,1026,1385,50;o3164,3,429;m1968;m1970;m1971
w1421,1205,1290,;t435;a449;n1969
?skip;#WL3;k
#W+;w1421,1360,864,50;w1421,1360,741,50;w1421,1365,607,100;w1421,1539,511,100;S228,0
#LL3;w1421,1594,554,;a421;n224
?!MAGE !PRIEST;w1421,1600,553,;V;o4605,20,421;n1974;M{0.05
w1421,1603,550,;V;o1179,20,421<MAGE/WARLOCK/PRIEST/SHAMAN/DRUID;n1975;M{0.05<MAGE/WARLOCK/PRIEST/SHAMAN/DRUID
?Scourge;a477;n537;w1421,1603,521,;a6321;n540;w1421,1626,500,
#LL4;w1421,1603,521,;a477;n537
#W+;w1421,1640,509,8;w1421,1654,510,8;w1421,1654,521,8;w1421,1626,522,2
w1421,1626,522,;t449;a3221;a437;n223
?MAGE/PRIEST/WARLOCK;w1421,1626,512,;o210177,1,79096
w1421,1653,522,;t429;t445;t3221;a1359;a447;a430;n538;qo445
#o;w1421,1653,522,;t429;t3221;a1359;a447;a430;n538
#W+;c447,1;m1976
#l;w1421,1387,639,0;w1421,1337,569,50;w1421,1272,503,50;w1421,1286,461,50;w1421,1282,411,50;w1421,1274,362,50;w1421,1315,330,50;w1421,1387,639,50;c421,1;m1977;m1978
w1421,1594,554,;n224;t421;a422
#WL5;w1421,1235,891,80
#LL5;w1421,1235,891,8;w1421,1219,885,8;w1421,1227,886,8;w1421,1231,867,;c422,1
#W+;c447,1;m1976
#W+;w1421,1208,1294,80;s239
#LL6;w1421,1208,1294,8;w1421,1221,1300,8;w1421,1213,1298,8;w1421,1206,1314,;t430;a91920;n1979
#l;w1421,941,1210,0;w1421,707,1317,0;w1421,941,1210,50;w1421,830,1309,50;w1421,707,1317,50;o730,3,91920;m1972;m1973
#WL7;m1978
#WL8;c447,1;m1976;m1980;m1981
#LL8;w1421,1542,1078,;c437,1;c437,2;m1982;m1983;m1984
#WL9;c447,1;m1976;m1980;m1981;m1978
#W+;c447,2;m1985;m1986;m1978
#LL9;w1421,2064,1167,;V;n1987;qo447
#l;w1421,1924,1269,0;w1421,1886,1219,50;w1421,1952,1218,50;w1421,1982,1209,50;w1421,2022,1184,50;w1421,2016,1239,50;w1421,1977,1261,50;w1421,1944,1279,50;w1421,1924,1269,50;c447,2;m1985;m1988
#l;w1421,1703,1060,0;w1421,1712,1117,50;w1421,1703,1060,50;w1421,1671,1001,50;w1421,1574,971,50;w1421,1515,921,50;c447,1;m1976;m1980;m1981;m1978
?skip;#WL7;k
#W+;w1421,1539,511,100;s228
w1421,1594,554,;t422;a423;n224
#o;#LL7
#W+;w1421,1640,509,8;w1421,1654,510,8;w1421,1654,521,8;w1421,1626,522,2
w1421,1626,522,;t437;a438;n223
w1421,1653,522,;t91920;a91921;n538
?!MAGE !PRIEST;w1421,1600,553,;V;o4605,20,423;n1974
w1421,1603,550,;V;o1179,20,423<WARLOCK/PRIEST/SHAMAN/DRUID;n1975
?WARLOCK/MAGE/PRIEST;w1421,1568,568,;V;n1989;M{0.1400
?ROGUE;w1421,1576,572,;V;n1990;M{0.2633
?WARLOCK/MAGE/PRIEST;#o;#WL10;U4786;i4786,1;x{15,0,1
?ROGUE;#o;#WL10;U4788;i4788,1;x{15,0,1
#WL10;w1421,1594,598,15;w1421,1583,640,15;w1421,1564,739,30
#WL11;m1978
#LL10;#WL11;w1421,1609,799,50;w1421,1609,799,50;w1421,1593,783,50;w1421,1623,760,50;w1421,1660,795,50;w1421,1716,820,50;w1421,1783,820,50;w1421,1814,850,50;w1421,1842,908,50;w1421,1871,990,50;w1421,1851,1019,50;w1421,1830,1053,50;w1421,1781,1015,50;w1421,1707,1008,50;w1421,1722,953,50;w1421,1721,875,50;w1421,1686,847,50;w1421,1609,799,50;c423,1;m1991;c423,2;m1992;m1978
#LL11;w1421,1208,1294,8;w1421,1221,1300,8;w1421,1213,1298,8;w1421,1206,1314,;t91921;n1979
w1421,1205,1290,;a425;n1969
w1421,1266,1274,6;w1421,1271,1280,6;w1421,1285,1277,;c425,1;n1993;m1994
w1421,1205,1290,;t425;n1969
#LL12;w1421,998,693,;t438;a439
#l;w1421,1079,375,0;w1421,1079,375,30;w1421,1016,417,20;w1421,1134,301,40;c423,1;m1991;c423,2;m1992;m1978
#W+;w1421,1539,511,100;S228,0
w1421,1594,554,;t423;a424;n224
#W+;w1421,1640,509,8;w1421,1654,510,8;w1421,1654,521,8;w1421,1626,522,2
w1421,1626,522,;t439;a440;n223
#W+;w1421,1078,380,10
#LL13;w1421,990,411,;c424,1;n1995
#LL4;w1421,1355,-23,;t477;a478;m1996
#W+;k
t478;a481;n537;w1421,1603,521,;t424;t481;a482;n224;w1421,1594,554,
w1421,1603,521,;t482;n537
w1421,1580,462,;a92401;n178;x{15,0,1;DROL
w1421,1534,474,;t6321<Scourge;a6323<Scourge;P194<!Scourge;f11<!Scourge;n536;Z1458,
?Scourge;h;U6948;Z1458,;b1497
?Scourge;w1458,283,1610,;t6323;a6322;n1997
?ROGUE;#o;w1458,287,1616,;o2027,1,;M{0.3815;e;e;n1844
?ROGUE;#o;#WL14;U2027;i2027,1;e;e
?Scourge;w1458,266,1567,;t6322;n368
?ROGUE/WARRIOR;w1458,171,1525,;r3273;n1998
?ROGUE/WARRIOR;#o;w1458,171,1525,;i2589,1
?ROGUE/WARRIOR;#o;w1458,171,1525,;r3276;n1998
?ROGUE/WARRIOR;#o;w1458,171,1525,;i2589,2
?ROGUE/WARRIOR;w1458,171,1525,;r3274;n1998
?Scourge ROGUE;w1458,72,1436,;t1886;a1898;n1845;qc1886
?Scourge ROGUE;w1458,72,1436,;a1898;n1845;qd1886
?Scourge ROGUE;#o;w1458,69,1417,;r1758;n584;x{14,0,1;qo1898<Scourge
?Scourge ROGUE;#o;w1458,69,1417,;r6761;n584;x{16,0,1;qo1898<Scourge
?Scourge ROGUE;w1458,347,1389,;t1898;a1899;n1615;qd1886
?Scourge ROGUE;w1458,341,1386,;c1899,1;qd1886
w1458,311,1528,;a97891;n1033
#o;#W+;w1458,351,1411,50<!Scourge/!ROGUE;w1458,366,1380,20;w1458,372,1371,15;w1458,381,1366,15;w1458,396,1373,15;w1458,413,1390,15
w1458,426,1404,;c97891,1;t97891;n1999
t447;n235;w1458,405,1435,;t1359;a1358;n1032;w1458,392,1443,
w1458,334,1262,;a5725;n165;DRFC
?Scourge ROGUE;w1458,72,1436,;t1899;a1978;n1845;qd1886
?Scourge ROGUE;w1420,374,1465,40;w1420,333,1288,;t1978;n165;qd1886
?!ROGUE !WARRIOR;#o;w1458,171,1525,;i2589,1
?!ROGUE !WARRIOR;#o;w1458,171,1525,;r3276;n1998
?!ROGUE !WARRIOR;#o;w1458,171,1525,;i2589,2
?!ROGUE !WARRIOR;#o;w1458,171,1525,;r3274;n1998
?MAGE;w1458,56,1814,;r2137;n863;x{14,0,1
?MAGE;#o;w1458,56,1814,;r2120;n863;x{16,0,1
?Scourge WARLOCK;w1458,20,1776,;r6222;n585;x{14,0,1
?Scourge WARLOCK;#o;w1458,20,1776,;r1455;n585;x{16,0,1
?PALADIN;w1458,418,1783,;r647;n807;x{14,0,1
?PALADIN;#o;w1458,418,1783,;r7294;n807;x{16,0,1
?PRIEST/MAGE/WARLOCK;w1458,168,1663,;n2000;t79096;i210177,1
?PRIEST/MAGE/WARLOCK;#o;w1458,206,1706,;o5208,1,;e;e;n1035
?PRIEST/MAGE/WARLOCK;#o;#WL14;U5208;i5208,1;e;e
?PRIEST/MAGE/WARLOCK;#o;#WL14;U5208;i5208,1;e;e;x{15,0,1
?Scourge ROGUE;#o;#WL14;X1886;qo1886
?Scourge;#W+;w1420,235,1884,50;z1420;Z1420,
?Scourge;#LL15;w1420,279,2071,12;w1420,254,2060,10;w1420,265,2054,8;w1420,271,2065,8;w1420,260,2069,8;w1420,262,2055,8;w1420,299,2069,-1;w1420,280,2441,-1;z1411;Z1411,
?DRUID;#WL16;Z1450,
?Skyborne DRUID;w1450,-2679,8020,;t94913;n586
?DRUID;w1450,-2594,7867,;r5178;n684;x{14,0,1
?DRUID;#LL16;w1450,-2594,7867,;r8925;n684;x{16,0,1
?Skyborne;h;U6948;Z1454,;b1637
?Scourge;#WL17;w1454,-4367,1405,50;z1454;DRFC
?Scourge;w1454,-4314,1676,;p23;n587;DRFC
?Scourge/Skyborne;w1454,-4126,1920,;a5726;n163;DRFC
?Scourge/Skyborne;#WL18;w1454,-4367,1405,50;z1411;DRFC
?Scourge/Skyborne;#WL18;c5726,1;m1795;m1822;DRFC
?Scourge/Skyborne;#LL18;w1411,-4701,1456,;o4903,1,832;a832;U4903;m1823;DRFC
?Scourge/Skyborne;#l;w1411,-4806,1496,0;w1411,-4856,1499,15;w1411,-4833,1495,15;w1411,-4806,1496,15;w1411,-4784,1536,15;w1411,-4751,1532,15;w1411,-4734,1506,15;w1411,-4693,1520,15;w1411,-4680,1501,15;w1411,-4684,1466,15;w1411,-4806,1496,15;c5726,1;m1795;m1822;DRFC
?Scourge/Skyborne;#WL14;s362
?!Scourge !Skyborne;h;U6948;S362,0;b362
?ROGUE Scourge;#o;w1411,-4711,268,;r1758;n1771;x{14,0,1
?ROGUE Scourge;#o;w1411,-4711,268,;r6761;n1771;x{16,0,1
?PRIEST Scourge;#o;w1411,-4832,295,;r8122;n1772;x{14,0,1
?PRIEST Scourge;#o;w1411,-4832,295,;r8102;n1772;x{16,0,1
?WARRIOR Scourge;#o;w1411,-4827,312,;r285;n1766;x{16,0,1
?WARLOCK Scourge;#o;w1411,-4837,356,;r6222;n1768;x{14,0,1
?WARLOCK Scourge;#o;w1411,-4837,356,;r1455;n1768;x{16,0,1
#LL14;w1411,-4649,271,;a840;n1790
#W+;s379
w1413,-3687,303,;t840;a842;n1809
?!Scourge !Skyborne;w1413,-3694,257,;t809;a924;n1826;qd829
?!Scourge !Skyborne;w1413,-3694,259,;t926;qo924]] },
    { "F", "01-06 Mulgore", 1, 6, "06-12 Mulgore;06-13 Mulgore", "", [[
?!Tauren;#W+;w1412,-260,-2914,
w1412,-260,-2914,;a747;n2001
w1412,-222,-2878,;a752;n2002
?WARRIOR/SHAMAN;#W+;w1412,-318,-2853,30;m2003;M}0.01
?WARRIOR/SHAMAN;w1412,-279,-2894,;V;n2004;M}0.01
?WARRIOR;w1412,-214,-2881,;r6673;n2005
?SHAMAN;w1412,-264,-2874,;r8017;n2006
#W+;c747,1;c747,2;m2003
w1412,-522,-3053,;t752;a753;n2007
w1412,-532,-3060,;c753,1
#l;w1412,-385,-3117,0;w1412,-533,-2992,50;w1412,-573,-2968,50;w1412,-564,-2865,50;w1412,-440,-2916,50;w1412,-372,-2894,50;w1412,-304,-3026,50;w1412,-293,-3095,50;w1412,-385,-3117,50;c747,1;c747,2;m2003
w1412,-260,-2914,;t747<DRUID;t1<DRUID;t747<!DRUID;a3091<WARRIOR;a3092<HUNTER;a3093<SHAMAN;a3094<DRUID;a750;n2001
w1412,-279,-2894,;o2516,1000,750<HUNTER;V;n2004
w1412,-222,-2878,;t753;a755;n2002
?SHAMAN;#o;w1412,-216,-2926,;V;e;e;n2008
?SHAMAN;#o;w1412,-216,-2926,;o2132,1,750;M{0.0102;e;e;n2008
?SHAMAN;#o;#WL1;U2132;i2132,1;e;e
#W+;c750,1;m2009
#LL1;w1412,-140,-3430,;t755;a757;a95805;n2010
#l;w1412,-243,-3385,0;w1412,-172,-3330,50;w1412,-245,-3410,50;w1412,-306,-3373,50;w1412,-333,-3405,50;w1412,-421,-3418,50;w1412,-482,-3379,50;w1412,-571,-3368,50;w1412,-475,-3338,50;w1412,-370,-3309,50;w1412,-267,-3352,50;w1412,-243,-3385,50;c750,1;m2009
#l;w1412,-293,-3285,40;w1412,-363,-3281,40;w1412,-452,-3247,40;w1412,-554,-3214,40;w1412,-573,-3140,40;w1412,-627,-3065,40;w1412,-617,-2999,40;w1412,-607,-2924,40;w1412,-621,-2847,40;w1412,-537,-2887,40;w1412,-462,-2870,40;w1412,-388,-2852,40;w1412,-356,-2952,40;w1412,-307,-3027,40;w1412,-266,-3087,40;w1412,-217,-3146,40;w1412,-207,-3221,40;x3,1150,;m2003
?WARRIOR/DRUID;#WL2;m2003;M}0.02
?!WARRIOR !DRUID;#W+;m2003;M}0.01
#LL2;w1412,-260,-2914,;t750;a780;n2001
w1412,-279,-2894,;V;n2004
w1412,-247,-2899,;a3376;n2011
?WARRIOR;w1412,-214,-2881,;t3091;r100;r772;n2005;M{0.02
?WARRIOR;w1412,-214,-2881,;t3091;r772;n2005
?HUNTER;w1412,-226,-2866,;t3092;r1978;n2012
?DRUID;w1412,-269,-2874,;t3094;r8921;n2013
?SHAMAN;w1412,-250,-2882,;a1519;n2014
?SHAMAN;w1412,-264,-2874,;t3093;r8042;n2006
?DRUID;w1412,-279,-2894,;o159,5,383;n2004;M{0.0025
#W+;c780,2;c780,1;m2015
w1412,-1006,-3373,;t95805
#l;w1412,-829,-3200,0;w1412,-660,-2990,50;w1412,-736,-3007,50;w1412,-815,-3023,50;w1412,-854,-3070,50;w1412,-810,-3145,50;w1412,-831,-3202,50;w1412,-819,-3277,50;w1412,-866,-3330,50;w1412,-928,-3330,50;w1412,-916,-3245,50;w1412,-896,-3198,50;w1412,-829,-3200,50;c780,2;c780,1;m2015
#WL3;w1412,-1018,-3127,30
#WL4;c757,1;m2016
?SHAMAN;#WL4;c1519,1;m2017
w1412,-1062,-3049,35;w1412,-1155,-3056,35;w1412,-1163,-2971,35;w1412,-1277,-2933,;c3376,1;m2018
#W+;w1412,-1201,-3105,40
#LL4;w1412,-1201,-3105,;o4851,1,781;a781;U4851
?SHAMAN;#W+;c1519,1;m2017
#l;#LL3;w1412,-1236,-2956,0;w1412,-1230,-2898,40;w1412,-1185,-2907,40;w1412,-1102,-2918,40;w1412,-1116,-2975,40;w1412,-1165,-2996,40;w1412,-1250,-2979,40;w1412,-1334,-2949,40;w1412,-1236,-2956,40;c757,1;m2016
?SHAMAN;#l;w1412,-1233,-3018,0;w1412,-1227,-3053,40;w1412,-1233,-3012,40;w1412,-1291,-2965,40;w1412,-1345,-2939,40;w1412,-1339,-2914,40;w1412,-1218,-2884,40;w1412,-1233,-3018,40;c1519,1;m2017
#l;w1412,-1239,-3016,40;w1412,-1256,-2954,40;w1412,-1223,-2882,40;w1412,-1172,-2879,40;w1412,-1103,-2915,40;w1412,-1123,-2978,40;w1412,-1152,-3065,40;w1412,-1077,-3041,40;w1412,-1039,-3079,40;w1412,-1088,-3092,40;w1412,-1151,-3082,40;x5,880,<!SHAMAN;x5,0,<SHAMAN
#W+;h;U6948
w1412,-260,-2914,;t780;n2001
#o;#W+;t3376;n2011
w1412,-279,-2894,;V;n2004
w1412,-247,-2899,;t3376;n2011
?SHAMAN;w1412,-250,-2882,;t1519;a1520;n2014
w1412,-222,-2878,;t781;t757;a763;a96659;n2002
?SHAMAN;#LL5;#WL6;w1412,-713,-3018,30
?SHAMAN;#W+;#QL5;U6635
?SHAMAN;w1412,-713,-3018,;t1520;a1521;n1735
?SHAMAN;w1412,-250,-2882,;t1521;n2014
?SHAMAN;w1412,-264,-2874,;r332;n2006
?HUNTER;w1412,-226,-2866,;r1130;r3044;n2012;M{0.02
?HUNTER;w1412,-226,-2866,;r3044;n2012
?DRUID;w1412,-269,-2874,;r467;r5177;n2013;M{0.02
?DRUID;w1412,-269,-2874,;r5177;n2013
?WARRIOR;w1412,-214,-2881,;r3127;r6343;n2005;M{0.02
?WARRIOR;w1412,-214,-2881,;r3127;n2005
w1412,69,-3066,;a1656;n2019]] },
    { "F", "06-12 Mulgore", 6, 12, "12-17 The Barrens", "", [[
#WL1;k
w1412,-409,-2180,;a96130;n2021
w1412,-431,-2098,;a99411;n2022
w1412,-365,-2228,;a766;n2023
?SHAMAN/DRUID;#o;w1412,-298,-2280,;V;n2025;e;e
?SHAMAN/DRUID;#o;w1412,-298,-2280,;o2495,1,761;M{0.0504;e;e
?WARRIOR;#o;w1412,-298,-2280,;V;n2025;e;e
?WARRIOR;#o;w1412,-298,-2280,;o2493,1,761;M{0.0701;e;e
?HUNTER;#o;w1412,-290,-2276,;V;n2026;e;e
?HUNTER;#o;w1412,-290,-2276,;o2509,1,761;M{0.0414;e;e
?HUNTER;w1412,-290,-2276,;o2516,1000,750<HUNTER;n2026
?SHAMAN/DRUID;#o;#WL2;U2495;i2495,1;e;e
?WARRIOR;#o;#WL2;U2493;i2493,1;e;e
?HUNTER;#o;#WL2;U2509;i2509,1;e;e
w1412,-348,-2365,;t1656;n2027
#LL1;w1412,-348,-2365,;t1656;B2028;n2027;b222
w1412,-393,-2333,;t763;a745;a767;a746;n2029
w1412,-406,-2243,;t767;a771;n2030
w1412,-455,-2305,;a761;n2031
w1412,-496,-2348,;a99108;n2032
w1412,-522,-2345,;c99108,1;n2033
w1412,-496,-2348,;t99108;n2032
?Tauren;w1412,-445,-2342,;a748;n2034
w1412,-427,-2373,;a99079;n2035
w1412,-385,-2397,;a743;n2024
w1412,-363,-2491,;t96659;a96605;n2020
w1412,-363,-2491,;c96605,1;c96605,2
w1412,-363,-2491,;t96605;a96661;n2020
#s;#WL2;c766,1;c766,2;c766,3;c766,4
?Tauren;#WL3;c748,1;m2036;c748,2;o287505,1,99411;m2037
?!Tauren;#WL3;o287505,1,99411;m2037
#l;#LL3;w1412,-539,-2550,0;w1412,-455,-2480,15;w1412,-539,-2550,15;w1412,-619,-2460,15;w1412,-579,-2707,15;w1412,-539,-2550,15;c771,2
#W+;c761,1;m2038;m2039
?Tauren;#l;w1412,-563,-2556,0;w1412,-563,-2556,50;w1412,-575,-2452,50;w1412,-664,-2398,50;w1412,-725,-2385,50;w1412,-812,-2423,50;w1412,-853,-2497,50;w1412,-830,-2594,50;w1412,-779,-2658,50;w1412,-641,-2673,50;w1412,-541,-2679,50;w1412,-449,-2651,50;w1412,-314,-2660,50;w1412,-448,-2580,50;c748,1;m2036;c748,2;o287505,1,99411;m2037
?!Tauren;#l;w1412,-563,-2556,0;w1412,-563,-2556,50;w1412,-575,-2452,50;w1412,-664,-2398,50;w1412,-725,-2385,50;w1412,-812,-2423,50;w1412,-853,-2497,50;w1412,-830,-2594,50;w1412,-779,-2658,50;w1412,-641,-2673,50;w1412,-541,-2679,50;w1412,-449,-2651,50;w1412,-314,-2660,50;w1412,-448,-2580,50;o287505,1,99411;m2037
?Tauren;#W+;U33009;c99411,1;m2040
?Tauren;w1412,-445,-2342,;t748;a754;n2034
?Tauren;#W+;c771,1
?Tauren;#LL2;w1412,-710,-2543,;c754,1
#l;#LL4;w1412,-729,-2547,0;w1412,-693,-2526,10;w1412,-711,-2519,10;w1412,-725,-2531,10;w1412,-729,-2547,10;c771,1
#WL5;U33009;c99411,1;m2040
w1412,-399,-2379,;V;o1179,10,746<SHAMAN/DRUID;o4541,10,746<WARRIOR;n2041;M{0.025
?Tauren;w1412,-445,-2342,;t754;a756;n2034
?WARRIOR;w1412,-356,-2357,;r3273;M{0.01;n2042
?SHAMAN/DRUID;#o;w1412,-298,-2280,;V;n2025;e;e
?SHAMAN/DRUID;#o;w1412,-298,-2280,;o2495,1,749;M{0.0504;e;e
?WARRIOR;#o;w1412,-298,-2280,;V;n2025;e;e
?WARRIOR;#o;w1412,-298,-2280,;o2493,1,749;M{0.0701;e;e
?HUNTER;#o;w1412,-290,-2276,;V;n2026;e;e
?HUNTER;#o;w1412,-290,-2276,;o2509,1,749;M{0.0414;e;e
?SHAMAN/DRUID;#o;#WL6;U2495;i2495,1;e;e
?WARRIOR;#o;#WL6;U2493;i2493,1;e;e
?HUNTER;#o;#WL6;U2509;i2509,1;e;e
w1412,-285,-2263,;r2550;t96661;n2043;M{0.01
#LL7;w1412,-406,-2243,;t771;a772;n2030
w1412,-431,-2098,;t99411;n2022;qc99411
?HUNTER;w1412,-408,-2180,;r5116;n2021;x{8,0,1
?DRUID;w1412,-443,-2316,;r5186;n2044;x{8,0,1
?WARRIOR;w1412,-496,-2348,;r284;n2032;x{8,0,1
?SHAMAN;w1412,-438,-2299,;r8044;n2045;x{8,0,1
#o;#LL5
#l;w1412,-785,-2350,0;w1412,-598,-2302,50;w1412,-675,-2336,50;w1412,-785,-2350,50;w1412,-905,-2371,50;w1412,-1017,-2410,50;w1412,-785,-2350,50;a749;m2046
w1412,-1066,-2325,;t99079;a99081;n2047
#WL6;c766,1;c766,2;c766,3;c766,4
?Tauren;#WL8;c756,1;m2048;c756,2;m2049
#WL6;c761,1;m2038;m2039
#LL8;w1412,-713,-1923,;t749;a751
?Tauren;#l;w1412,-937,-1937,0;w1412,-937,-1937,60;w1412,-752,-1646,60;w1412,-336,-2009,60;c756,1;m2048;c756,2;m2049
#WL9;k
?HUNTER;w1412,-408,-2180,;r5116;n2021;x{8,0,1
?DRUID;w1412,-443,-2316,;r5186;n2044;x{8,0,1
?WARRIOR;w1412,-496,-2348,;r284;n2032;x{8,0,1
?SHAMAN;w1412,-438,-2299,;r8044;n2045;x{8,0,1
w1412,55,-2442,;c96130,1;m2050
#LL6;#WL10;w1412,298,-2398,30
#WL9;c745,1;m2051;c745,2;m2052;c745,3;m2053;m2054
#LL10;w1412,298,-2398,20;w1412,396,-2339,20;w1412,442,-2439,;a98430;n2055
#LL9;w1412,192,-2394,;c98430,1;n2055
#l;#LL11;w1412,229,-2404,0;w1412,229,-2404,40;w1412,368,-2364,30;w1412,442,-2341,30;w1412,450,-2408,30;w1412,460,-2341,30;w1412,480,-2346,30;c745,1;m2051;c745,2;m2052;c745,3;m2053;m2054
#WL12;k
#WL13;U33009;c99411,1;m2040
w1412,-409,-2180,;t96130;n2021
?HUNTER;w1412,-408,-2180,;r5116;n2021;x{8,0,1
#LL14;w1412,-365,-2228,;t766;n2023;qc766
?SHAMAN/DRUID;#o;w1412,-298,-2280,;V;n2025;e;e
?SHAMAN/DRUID;#o;w1412,-298,-2280,;o2495,1,743;M{0.0504;e;e
?WARRIOR;#o;w1412,-298,-2280,;V;n2025;e;e
?WARRIOR;#o;w1412,-298,-2280,;o2493,1,743;M{0.0701;e;e
?HUNTER;#o;w1412,-290,-2276,;V;n2026;e;e
?HUNTER;#o;w1412,-290,-2276,;o2509,1,743;M{0.0414;e;e
?HUNTER;w1412,-308,-2248,;o2516,1000,743<HUNTER;n2056;i2512,{800<HUNTER
?SHAMAN/DRUID;#o;#WL15;U2495;i2495,1;e;e
?WARRIOR;#o;#WL15;U2493;i2493,1;e;e
?HUNTER;#o;#WL15;U2509;i2509,1;e;e
#WL12;w1412,-310,-2284,;V;n2057
w1412,-285,-2263,;r2550;t96661;n2043
w1412,-392,-2318,;t99081;a99101;n2035
w1412,-393,-2334,;t745;t99101;a99080;n2029
w1412,-455,-2305,;t761;n2031;qc761
?Tauren;w1412,-445,-2342,;t756;a758;n2034
#o;#LL12
?SHAMAN;w1412,-438,-2299,;r8044;n2045;x{8,0,1
?DRUID;w1412,-443,-2316,;r5186;n2044;x{8,0,1
?WARRIOR;w1412,-496,-2348,;r284;n2032;x{8,0,1
?HUNTER;w1412,-408,-2180,;r5116;n2021;x{8,0,1
#LL13;w1412,-348,-2365,;V<!HUNTER;o1179,10,746<SHAMAN/DRUID;o4541,10,746<WARRIOR;n2027;M{0.025
#l;w1412,-422,-2250,0;w1412,-422,-2250,30;w1412,-375,-2264,30;w1412,-362,-2328,30;w1412,-439,-2388,30;w1412,-491,-2327,30;w1412,-469,-2256,30;U33009;c99411,1;m2040
w1412,-431,-2098,;t99411;n2022
#WL16;c766,1;c766,2;c766,3;c766,4
#WL16;c761,1;m2038;m2039
?Tauren;#LL15;w1412,-238,-1826,;c758,1
w1412,441,-1981,;U4702;c746,1;m2058;m2059
#l;w1412,417,-1654,0;w1412,297,-1770,50;w1412,354,-1744,50;w1412,418,-1748,50;w1412,451,-1714,50;w1412,449,-1673,50;w1412,417,-1654,50;w1412,381,-1683,50;w1412,323,-1687,50;w1412,310,-1652,50;w1412,277,-1684,50;w1412,275,-1721,50;c743,1;m2060;m2061
#W+;w1412,334,-1524,50
#LL16;w1412,367,-1509,;t772;a773;n2062
#WL18;w1456,187,-1309,30;w1456,148,-1291,30
w1456,104,-1308,;a76156;n589
#LL18;w1456,38,-1300,;B237;n238;b1638
#WL17;w1456,187,-1309,30;w1456,148,-1291,30;z1412
#WL17;c766,1;c766,2;c766,3;c766,4
#WL17;o4854,1,770;a770;U4854;m2063
#W+;c761,1;m2038;m2039;m2064
#LL17;w1412,-1027,-1150,;a833;n2065
#W+;c833,1;m2066
#LL19;w1412,-1109,-993,;t773;a775;n2067
#l;w1412,-1027,-1150,0;w1412,-1027,-1150,25;w1412,-1093,-1058,25;w1412,-1126,-1043,25;w1412,-1147,-1028,25;w1412,-1154,-988,25;w1412,-1118,-941,25;w1412,-1057,-941,25;w1412,-1043,-994,25;w1412,-1056,-1025,25;w1412,-1092,-1057,25;c833,1;m2066
w1412,-1027,-1150,;t833;n2065
#W+;c766,1;c766,2;c766,3;c766,4
#l;w1412,-572,-903,0;w1412,-1010,-1073,60;w1412,-907,-926,60;w1412,-788,-912,60;w1412,-674,-867,60;w1412,-572,-903,60;w1412,-513,-983,60;w1412,-512,-1084,60;w1412,-496,-1167,60;w1412,-506,-1237,60;w1412,-561,-1279,60;w1412,-636,-1303,60;w1412,-737,-1315,60;w1412,-837,-1312,60;w1412,-920,-1317,60;w1412,-972,-1250,60;w1412,-1063,-1159,60;w1412,-1010,-1073,60;c761,1;m2038;m2039;m2064
#l;w1412,-781,-1385,0;w1412,-781,-1385,60;w1412,-718,-1670,60;w1412,-685,-1820,60;w1412,-904,-1946,60;w1412,-985,-2081,60;w1412,-989,-2262,60;w1412,-452,-1809,60;c766,1;m2068;m2048;m2068;c766,2;m2049;c766,3;m2069;m2037;c766,4;m2064;m2039;m2038
#o;#l;w1412,-1010,-1073,60;w1412,-907,-926,60;w1412,-788,-912,60;w1412,-674,-867,60;w1412,-572,-903,60;w1412,-513,-983,60;w1412,-512,-1084,60;w1412,-496,-1167,60;w1412,-506,-1237,60;w1412,-561,-1279,60;w1412,-636,-1303,60;w1412,-737,-1315,60;w1412,-837,-1312,60;w1412,-920,-1317,60;w1412,-972,-1250,60;w1412,-1063,-1159,60;w1412,-1010,-1073,60;x9,3020,;qc761;qc766
#o;#l;w1412,-1010,-1073,60;w1412,-907,-926,60;w1412,-788,-912,60;w1412,-674,-867,60;w1412,-572,-903,60;w1412,-513,-983,60;w1412,-512,-1084,60;w1412,-496,-1167,60;w1412,-506,-1237,60;w1412,-561,-1279,60;w1412,-636,-1303,60;w1412,-737,-1315,60;w1412,-837,-1312,60;w1412,-920,-1317,60;w1412,-972,-1250,60;w1412,-1063,-1159,60;w1412,-1010,-1073,60;x9,3720,;qc761
#o;#l;w1412,-1010,-1073,60;w1412,-907,-926,60;w1412,-788,-912,60;w1412,-674,-867,60;w1412,-572,-903,60;w1412,-513,-983,60;w1412,-512,-1084,60;w1412,-496,-1167,60;w1412,-506,-1237,60;w1412,-561,-1279,60;w1412,-636,-1303,60;w1412,-737,-1315,60;w1412,-837,-1312,60;w1412,-920,-1317,60;w1412,-972,-1250,60;w1412,-1063,-1159,60;w1412,-1010,-1073,60;x9,3700,;qc766
#o;#l;w1412,-1010,-1073,60;w1412,-907,-926,60;w1412,-788,-912,60;w1412,-674,-867,60;w1412,-572,-903,60;w1412,-513,-983,60;w1412,-512,-1084,60;w1412,-496,-1167,60;w1412,-506,-1237,60;w1412,-561,-1279,60;w1412,-636,-1303,60;w1412,-737,-1315,60;w1412,-837,-1312,60;w1412,-920,-1317,60;w1412,-972,-1250,60;w1412,-1063,-1159,60;w1412,-1010,-1073,60;x9,4400,
#WL20;w1412,-599,-1604,;k
w1412,-347,-2365,;V;n2027;qa870
w1412,-354,-2336,;t770;n2070;qo770
#o;w1412,-354,-2336,;a861;n2070;x{10,0,1
?Tauren;t746;n2029;w1412,-393,-2333,;t743;n2024;w1412,-385,-2397,;t758;a759;n2034;w1412,-446,-2341,;t761;n2031;w1412,-455,-2305,;qc761
?Tauren;#LL20;t746;n2029;w1412,-393,-2333,;t743;n2024;w1412,-385,-2397,;t758;a759;n2034;w1412,-446,-2341,
?!Tauren;t746;n2029;w1412,-393,-2333,;t743;n2024;w1412,-385,-2397,;t761;n2031;w1412,-455,-2305,;qc761
?!Tauren;t746;n2029;w1412,-393,-2333,;t743;n2024;w1412,-385,-2397,
#o;#LL20
?HUNTER;w1412,-290,-2276,;o2519,1000,6061<HUNTER;n2026
w1412,-365,-2228,;t766;n2023;qc766
?WARRIOR;w1412,-496,-2348,;R;a1505;n2032
?SHAMAN;w1412,-438,-2299,;a2984;R;n2045
?HUNTER;w1412,-408,-2180,;a6061;R;n2021
?DRUID;w1412,-443,-2316,;R;a5928<Tauren;n2044;qa5928
?DRUID;w1412,-443,-2316,;r8924;n2044
?HUNTER;#l;w1412,25,-2240,0;w1412,-155,-2153,50;w1412,-45,-2177,50;w1412,25,-2240,50;U15914;c6061,1;m2037
?HUNTER;w1412,-408,-2180,;t6061;a6087;n2021
?HUNTER;#l;w1412,-495,-1721,0;w1412,-376,-1991,50;w1412,-349,-1890,50;w1412,-427,-1823,50;w1412,-495,-1721,50;U15915;c6087,1;m2048
?HUNTER;w1412,-408,-2180,;t6087;a6088;n2021
?HUNTER;#l;w1412,-380,-1688,0;w1412,-380,-1688,80;w1412,-285,-1653,80;w1412,-601,-1794,80;U15916;c6088,1;m2039
?HUNTER;w1412,-408,-2180,;t6088;a6089;n2021
w1412,-399,-2379,;o1179,20,818<SHAMAN/DRUID;o4541,20,818<WARRIOR;n1765;M{0.05;n2041
w1412,-354,-2336,;a861;n2070
#l;w1412,-785,-2350,0;w1412,-598,-2302,50;w1412,-675,-2336,50;w1412,-785,-2350,50;w1412,-905,-2371,50;w1412,-1017,-2410,50;w1412,-785,-2350,50;t751;a764;a765;m2046
#WL21;c861,1;m2071
?HUNTER;#l;w1412,-1360,-2568,0;w1412,-1404,-2457,50;w1412,-1360,-2568,50;w1412,-1233,-2544,50;w1412,-1128,-2517,50;w1412,-1117,-2373,50;w1412,-1219,-2345,50;w1412,-1320,-2306,50;w1412,-1426,-2296,50;m2068
?Tauren;#WL22;c759,1;m2068
#W+;c99080,2;m2072;c99080,1;m2073
w1412,-1246,-2182,;c99080,3;m2074
#l;#LL22;w1412,-1249,-2265,0;w1412,-1249,-2265,50;w1412,-1394,-2316,50;w1412,-1188,-2216,50;c99080,2;m2072;c99080,1;m2073
?Tauren;#l;#LL21;w1412,-1360,-2568,0;w1412,-1404,-2457,50;w1412,-1360,-2568,50;w1412,-1233,-2544,50;w1412,-1128,-2517,50;w1412,-1117,-2373,50;w1412,-1219,-2345,50;w1412,-1320,-2306,50;w1412,-1426,-2296,50;c759,1;m2068
#WL23;w1412,-1112,-1893,20
#W+;c764,1;m2075;c764,2;m2076
#WL24;c76156,1
w1412,-1289,-1757,;c765,1;o281031,1,98424;a98424;m2077
w1412,-1129,-1675,;c98424,1
w1412,-1316,-1672,;c98424,2
#LL23;w1412,-1154,-1638,;c98424,3
#l;#LL24;w1412,-1104,-1902,0;w1412,-1104,-1902,25;w1412,-1040,-1911,25;w1412,-1009,-1924,25;w1412,-1018,-1946,25;w1412,-1042,-1956,25;w1412,-1138,-1942,25;w1412,-1132,-1911,25;c764,1;m2075;c764,2;m2076
#l;w1412,-1228,-1779,0;w1412,-1228,-1779,15;w1412,-1179,-1739,15;w1412,-1054,-1738,15;w1412,-1119,-1688,15;w1412,-1215,-1619,15;w1412,-1209,-1670,15;w1412,-1085,-1540,15;w1412,-1016,-1508,15;w1412,-1123,-1477,15;c76156,1
#l;w1412,-785,-2350,0;w1412,-598,-2302,50;w1412,-675,-2336,50;w1412,-785,-2350,50;w1412,-905,-2371,50;w1412,-1017,-2410,50;w1412,-785,-2350,50;t764;t765;t98424;m2046
?skip;#WL25;k
?Tauren;#WL25;s222
w1412,-393,-2333,;t99080;a99082;n2029
?Tauren;#LL25;w1412,-445,-2342,;t759;a760;n2034
?!DRUID;#WL26;h;b1638;Z1456,;H}0;U6948
?DRUID;#WL26;z1456
w1456,104,-1308,;t76156;a76160;n589
?HUNTER;w1456,-123,-1413,;t861;a860;n732;qc861
?HUNTER;w1456,-123,-1413,;a860;n732;qd861
?HUNTER;w1456,-82,-1472,;t6089;n2078
?HUNTER;w1456,-48,-1435,;r24547;n592
?SHAMAN/DRUID;w1456,89,-1286,;r199;n2079;M{0.100
?HUNTER;w1456,89,-1286,;r227;n2079;M{0.100
w1456,122,-1263,;a744;n2080
#o;w1456,-110,-1210,;t775;a776;t99082;t98430;n2081;qc99082
w1456,-110,-1210,;t775;a776;t98430;n2081
?Tauren DRUID;w1456,-298,-1049,;a886;n202
?Tauren DRUID;#W+;w1456,-231,-1060,80
?Tauren DRUID;w1456,-284,-1040,;t5928;a5922;n202;n595;qo5928
?Tauren DRUID;w1456,-284,-1040,;a5922;n202;n595
?Tauren DRUID;#W+;Z1450,
?Tauren DRUID;w1450,-2679,8020,;t5922;a5930;n586
?Tauren DRUID;w1450,-2286,8068,;c5930,1;n2082
?Tauren DRUID;w1450,-2679,8020,;t5930;a5932;n586
?Tauren DRUID;#WL28;h;b1638;Z1456,;H}0;U6948
?Tauren DRUID;#W+;w1450,-2404,7785,;f22;n2083;Z1456,;H{0
?Tauren DRUID;#LL28;w1456,-284,-1040,;t5932;a6002;n595
w1456,53,-1151,;r8613;n2084
w1456,53,-1161,;a768;n2085
w1456,95,-1210,;o2318,12,768;n884
w1456,53,-1161,;t768;n2085
?HUNTER;w1456,-29,-1183,;o117,5,744;n2086
#LL26;#WL29;w1456,187,-1309,30;w1456,148,-1291,30;z1412
#WL30;o4854,1,770;a770;U4854;m2063
#WL31;c861,1;m2071
#W+;o206170,8,76160
#l;w1412,419,-1239,0;w1412,496,-941,0;w1412,419,-1239,40;w1412,496,-941,40;c744,1;m2087;c744,2;m2088
#l;#LL29;w1412,460,-1056,0;w1412,518,-1164,40;w1412,530,-1074,40;w1412,593,-1003,40;w1412,460,-1056,40;o206170,8,76160
?Tauren;w1412,-136,-746,;U5416;c760,1
#l;#LL31;w1412,-654,-691,0;w1412,-654,-691,90;w1412,-449,-824,90;w1412,-613,-1431,90;w1412,-839,-1400,90;c776,1;m2089
#l;#LL32;w1412,-201,-648,0;w1412,-201,-648,90;w1412,12,-730,90;w1412,141,-850,90;w1412,-242,-869,90;w1412,-454,-987,90;c861,1;m2071
#LL30;#W+;z1456
#LL33;w1456,-218,-1056,;a5722;a5723;n134;DRFC
w1456,-110,-1210,;t776;n2081;qc776
w1456,122,-1263,;t744;n2080
w1456,105,-1308,;t76160;a76240;n589
w1456,45,-1263,0;w1456,95,-1210,;o6291,1,76240;n884
c76240,1;U206344
w1456,105,-1308,;t76240;n589
w1456,-123,-1413,;t861;a860;n732
#W+;w1456,-141,-1433,10;w1456,-161,-1454,10;z1412
#WL34;s222
w1412,-354,-2336,;t770;n2070;qo770
?Tauren;w1412,-445,-2342,;t760;n2034
?SHAMAN;w1412,-438,-2299,;r547;n2045;x{12,0,1
?DRUID;w1412,-443,-2316,;r8936;n2044;x{12,0,1
?WARRIOR;w1412,-496,-2348,;r7384;n2032;x{12,0,1
?HUNTER;w1412,-408,-2180,;r14281;n2021;x{12,0,1
#o;#LL34
#WL35;w1412,-1528,-2342,100;z1413
?Tauren DRUID;w1413,-1633,-2499,;U15710;c6002,1;m2092;n2093
?!DRUID;w1413,-1881,-2384,;p77;n644;qa848
?DRUID;w1413,-1881,-2384,;p77;f22<Tauren;n644;qa848
?Tauren DRUID;#W+;w1456,-231,-1060,80
?Tauren DRUID;w1456,-282,-1039,;t6002;n595
?Tauren DRUID;w1456,26,-1197,;f77;n604;Z1456,1
#o;#LL35
?Tauren;w1413,-1927,-2347,;a854;n2094
#W+;s380
w1413,-2673,-545,;t886<Tauren DRUID;a870;n195
w1413,-2670,-482,;t860;a844;n2095
w1413,-2596,-473,;t854<Tauren;a871;a5041;n645
w1413,-2608,-475,;a867;n2096
w1413,-2590,-425,;a848;a1492;n2097
w1413,-2566,-350,;a6361;n2098
w1413,-2596,-437,;t6361;a6362;n650
w1413,-2639,-436,;a869;n2099
?skip;w1413,-2645,-407,;B647;n648;b380
?SHAMAN;#W+;o4926,1,819;a819;U4926
?SHAMAN;w1413,-3038,265,;t2984;a1524;n1810
?SHAMAN;#W+;w1411,-3905,-228,10;w1411,-3899,-241,8;w1411,-3899,-241,8;w1411,-3907,-271,8;w1411,-3911,-247,8;w1411,-3932,-241,8;w1411,-3964,-243,8;w1411,-3974,-229,8;w1411,-4021,-220,8;w1411,-4035,-233,8;w1411,-4033,-256,10
?SHAMAN;#LL36;w1411,-3999,-269,;t1524;a1525;n1812
?WARRIOR;w1413,-3599,187,;t1505;a1498;n2100
?WARRIOR;#l;w1411,-4043,813,0;w1411,-4030,724,40;w1411,-4043,813,40;w1411,-4030,876,40;w1411,-4045,925,40;w1411,-4078,960,40;w1411,-4210,952,40;w1411,-4043,813,40;c1498,1;m1796
?WARRIOR;w1413,-3599,187,;t1498;a1502;n2100]] },
    { "F", "12-17 The Barrens", 12, 17, "17-22 Stonetalon/Barrens/Ashenvale", "", [[
?Tauren SHAMAN;w1411,-4649,271,;a840;n1790
?Tauren SHAMAN;#W+;w1411,-4834,418,30;w1411,-4754,797,20
?Tauren SHAMAN;#l;w1411,-4707,902,0;w1411,-4774,781,20;w1411,-4749,822,12;w1411,-4768,826,12;w1411,-4772,848,12;w1411,-4756,864,12;w1411,-4716,862,12;w1411,-4707,902,12;c1525,2;m1814
?Tauren SHAMAN;w1413,-3687,303,;t840;a842;n1809
?Tauren WARRIOR;#W+;w1413,-2903,-277,30;w1413,-3004,-298,30;w1413,-3111,-320,30
?Tauren WARRIOR;w1413,-3176,-437,;t1502;a1503;n2101
?Tauren WARRIOR;w1413,-2955,-188,;c1503,1
?Tauren WARRIOR;#W+;w1413,-2903,-277,30;w1413,-3004,-298,30;w1413,-3111,-320,30
?Tauren WARRIOR;w1413,-3176,-437,;t1503;n2101
?skip;#WL1;w1413,-2517,-591,;k
?skip;#WL1;s380;x{15,0,1
?!Tauren;#WL1;s380
?!Tauren;w1413,-2673,-545,;a870;n195
?!Tauren;w1413,-2671,-483,;t842<!DRUID;a844;n2095;qo842
?!Tauren;w1413,-2671,-483,;a844;n2095
?!Tauren;w1413,-2596,-473,;t98024<Skyborne;a871;a5041;n645;l15
?Skyborne;#o;w1413,-2596,-473,;t98024;n645;l15
?Scourge/Skyborne;w1413,-2596,-437,;n650;qa1492
?!Tauren;w1413,-2590,-425,;a1492;a848;t1358;n2097;qo1358
?!Tauren;w1413,-2590,-425,;a1492;a848;n2097
?Orc HUNTER/Troll HUNTER/Skyborne HUNTER;#o;w1413,-2556,-352,;o2507,1,871;M{0.1751;e;e;n2103
?Orc HUNTER/Troll HUNTER/Skyborne HUNTER;#o;#WL2;U2507;i2507,1;e;e
?Tauren HUNTER;#o;w1413,-2556,-352,;o2511,1,871;M{0.1324;e;e;n2103
?Tauren HUNTER;#o;#WL2;U2511;i2511,1;e;e
?!Tauren;#LL1;w1413,-2639,-436,;a869;n2099
?!Tauren;w1413,-2645,-407,;B647;n648;b380;qa1492
?Orc/Troll;w1413,-2709,-404,;a6365;n2102
#o;#WL2;c869,1;m2104;m2105
#o;#WL2;c844,1;m2106;m2107
?!Tauren !Scourge !Skyborne;#LL3;#WL4;w1413,-2554,80,40;w1413,-2477,136,40;w1413,-2364,233,40;w1413,-2206,315,100;qo924
?!Tauren !Scourge !Skyborne;#W+;#QL3;w1413,-2206,315,15;qo924
?!Tauren !Scourge !Skyborne;#LL4;w1413,-2238,324,;o4986,1,924;c924,1;qo924
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#s;#LL5;w1413,-2947,-92,50;w1413,-2869,-50,50;w1413,-2806,-111,;c1525,1;m2108;m2109
#o;#W+;c871,1;m2108;c871,2;m2109;c871,3;m2110;qo871
w1413,-3021,-232,;U4926;o4926,1,819;a819;qo871
?SHAMAN;#l;#LL2;#QL5;w1413,-2812,-43,0;w1413,-2812,-43,50;w1413,-2875,-52,50;w1413,-2931,-89,50;w1413,-3001,-118,50;w1413,-3038,-164,50;w1413,-3035,-222,50;w1413,-2992,-239,50;w1413,-2900,-210,50;w1413,-2854,-152,50;w1413,-2799,-93,50;c871,1;m2108;c871,2;m2109;c871,3;m2110;qo871
#W+;c869,1;m2104;m2105
#l;w1413,-2820,-360,0;w1413,-2784,-163,80;w1413,-2771,-307,80;w1413,-2806,-386,80;w1413,-2739,-610,80;w1413,-2576,-611,80;w1413,-2494,-485,80;w1413,-2449,-399,80;w1413,-2538,-260,80;w1413,-2731,-273,80;w1413,-2820,-360,80;c844,1;m2106;m2107
w1413,-2671,-483,;t842<Tauren SHAMAN;t844;a845;n2095;qo842<Tauren SHAMAN
?Tauren SHAMAN;#o;w1413,-2671,-483,;t844;a845;n2095
w1413,-2596,-473,;t871;a872;n645;qc871
#o;w1413,-2596,-473,;a872;n645;qd871
w1413,-2608,-475,;a867;n2096
?Orc/Troll;w1413,-2596,-437,;t6365;a6384;n650
?Orc HUNTER/Troll HUNTER/Skyborne HUNTER;#o;w1413,-2556,-352,;o2507,1,871;M{0.1751;e;e;n2103
?Tauren HUNTER;#o;w1413,-2556,-352,;o2511,1,871;M{0.1324;e;e;n2103
?Orc WARRIOR/Troll WARRIOR/Tauren WARRIOR/Skyborne WARRIOR;#s;#WL6;#o;w1413,-2697,-462,0;V;m2111;S380,1;e;e
w1413,-2645,-407,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648;qo872,5041,845
w1413,-3021,-232,20;w1413,-3029,261,;U4926;o4926,1,819;a819;qo872
#o;#WL6;w1413,-3128,-56,50;w1413,-3382,-54,50;c872,1;m2112;c872,2;m2113;qo872
#o;#W+;c5041,1;qo872
#LL6;w1413,-3324,-217,;c872,3;m2114;qo872
#o;#W+;w1413,-3128,-56,0;w1413,-3382,-54,0;c872,1;m2112;c872,2;m2113;qo872
#l;w1413,-3293,-212,30;w1413,-3402,-48,30;w1413,-3293,-212,0;w1413,-3402,-48,0;c5041,1;qo872
#l;w1413,-3346,-102,0;w1413,-3393,-102,50;w1413,-3420,-40,50;w1413,-3420,-1,50;w1413,-3362,-2,50;w1413,-3317,-8,50;w1413,-3237,-28,50;w1413,-3140,-46,50;w1413,-3127,-102,50;w1413,-3178,-108,50;w1413,-3206,-119,50;w1413,-3219,-82,50;w1413,-3279,-75,50;w1413,-3346,-102,50;c872,1;m2112;c872,2;m2113;qo872
?!Tauren !Scourge !Skyborne;#o;#W+;c845,1;m2115;qc924
?!Tauren !Scourge !Skyborne;w1413,-3694,257,;t924;n1826;qc924
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#o;#WL7;c869,1;m2104;m2105
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#o;#WL7;c845,1;m2115
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#LL7;#WL8;w1411,-3905,-228,;z1411;qo1525
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#W+;#QL7;w1411,-3905,-228,10;w1411,-3899,-241,8;w1411,-3899,-241,8;w1411,-3907,-271,8;w1411,-3911,-247,8;w1411,-3932,-241,8;w1411,-3964,-243,8;w1411,-3974,-229,8;w1411,-4021,-220,8;w1411,-4035,-233,8;w1411,-4033,-256,10
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#LL8;#QL7;w1411,-3999,-269,;t1525;a1526;n1812
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#W+;w1411,-3981,-257,;U6636
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;w1411,-4023,-244,;c1526,1;m2116
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;w1411,-4023,-244,;t1526;a1527
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#o;#WL9;c869,1;m2104;m2105
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#o;#W+;c845,1;m2115
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;#LL9;w1413,-3038,265,;t1527;n1810
?Orc SHAMAN/Troll SHAMAN/Tauren SHAMAN;w1413,-3029,261,;U4926;o4926,1,819;a819
#WL10;c869,1;m2105
#o;#W+;w1413,-3851,-527,100;c845,1;m2115;qo872
#o;#W+;c845,1;m2115;qn872
#LL10;w1413,-3729,-835,;s392;qo845
w1413,-3768,-843,;a97253;n2117
w1413,-3729,-835,;a887;n941
#W+;w1413,-3770,-898,;p80;n653
a894;w1413,-3759,-902,;a895;w1413,-3720,-919,;n220
?Scourge WARRIOR/Skyborne WARRIOR;#o;w1413,-3684,-920,;o2024,1,895;M{0.6397;n2118;e;e
?Scourge WARRIOR/Skyborne WARRIOR;#o;#WL11;U2024;i2024,1;e;e
?Scourge WARRIOR/Skyborne WARRIOR;#o;#WL11;U2024;i2024,1;e;e;x{16,0,1
?Troll WARRIOR;#o;w1413,-3684,-920,;o2030,1,850;M{0.5544;n2118;e;e
?Troll WARRIOR;#o;#WL11;U2030;i2030,1;e;e
?Orc WARRIOR;#o;w1413,-3684,-920,;o2025,1,850;M{0.5304;e;e
?Orc WARRIOR;#o;#WL11;U2025;i2025,1;e;e
?Tauren WARRIOR;#o;w1413,-3684,-920,;o2026,1,850;M{0.6286;n2118;e;e
?Tauren WARRIOR;#o;#WL11;U2026;i2026,1;e;e
?Tauren WARRIOR;#o;#WL11;U2026;i2026,1;e;e;x{16,0,1
?SHAMAN;#o;w1413,-3684,-920,;o2030,1,895;M{0.5544;n2118;e;e
?SHAMAN;#o;#WL11;U2030;i2030,1;e;e
?ROGUE;#o;w1413,-3684,-920,;o2027,1,895;M{0.3815;e;e;n2118
?ROGUE;#o;#WL11;U2027;i2027,1;e;e
?ROGUE;#o;w1413,-3684,-920,;o2027,2,895;M{0.3815;e;e;n2118
?skip;#o;#WL11;U2027;i2027,1;e;e
w1413,-3687,-981,;t819;a821;n2119;qo819
#o;w1413,-3687,-981,;a821;n2119;qd819
?MAGE/PRIEST/WARLOCK/SHAMAN/DRUID;w1413,-3665,-1050,;V;o1205,10,895<MAGE/WARLOCK/PRIEST/SHAMAN/DRUID;n200;qo887;x{15,0,1
#o;#WL11;c887,1;m2120;c887,2;m2121
?Orc ROGUE/Troll ROGUE;#o;#WL12;c1963,1;m2122
#l;#LL11;w1413,-3884,-1572,0;w1413,-3819,-1708,0;w1413,-3725,-1747,0;w1413,-3884,-1572,50;w1413,-3819,-1708,50;w1413,-3725,-1747,50;c895,1;m2123
#l;w1413,-3886,-1570,0;w1413,-3903,-1366,50;w1413,-3824,-1513,50;w1413,-3886,-1570,50;c887,1;m2120;c887,2;m2121
#l;#LL12;w1413,-3658,-1436,0;w1413,-3675,-1364,40;w1413,-3599,-1379,40;w1413,-3658,-1436,40;w1413,-3655,-1482,40;w1413,-3680,-1593,40;w1413,-3615,-1633,40;w1413,-3612,-1692,40;c97253,1;qo97253
?Orc ROGUE/Troll ROGUE;#l;w1413,-3896,-1365,0;w1413,-3678,-1392,50;w1413,-3896,-1365,50;w1413,-3826,-1487,50;c1963,1;m2122
w1413,-3729,-835,;t887;t895;a890;n941
w1413,-3768,-843,;t97253;n2117;qc97253
w1413,-3797,-985,;t1492;t890;a892;a896;n781
w1413,-3729,-835,;t892;a888;n941
?Scourge WARRIOR/Skyborne WARRIOR;#o;w1413,-3684,-920,;o2024,1,850;M{0.6397;n2118;e;e
?Scourge WARRIOR/Skyborne WARRIOR;#o;#WL13;U2024;i2024,1;e;e
?Scourge WARRIOR/Skyborne WARRIOR;#o;#WL13;U2024;i2024,1;e;e;x{16,0,1
?Troll WARRIOR;#o;w1413,-3684,-920,;o2030,1,850;M{0.5544;n2118;e;e
?Troll WARRIOR;#o;#WL13;U2030;i2030,1;e;e
?Orc WARRIOR;#o;w1413,-3684,-920,;o2025,1,850;M{0.5304;e;e
?Orc WARRIOR;#o;#WL13;U2025;i2025,1;e;e
?Tauren WARRIOR;#o;w1413,-3684,-920,;o2026,1,850;M{0.6286;n2118;e;e
?Tauren WARRIOR;#o;#WL13;U2026;i2026,1;e;e
?Tauren WARRIOR;#o;#WL13;U2026;i2026,1;e;e;x{16,0,1
?SHAMAN;#o;w1413,-3684,-920,;o2030,1,850;M{0.5544;n2118;e;e
?SHAMAN;#o;#WL11;U2030;i2030,1;e;e
?ROGUE;#o;w1413,-3684,-920,;o2027,1,850;M{0.3815;e;e;n2118
?ROGUE;#o;#WL13;U2027;i2027,1;e;e
?ROGUE;#o;w1413,-3684,-920,;o2027,2,850;M{0.3815;e;e;n2118
?skip;#o;#WL13;U2027;i2027,1;e;e
?!Tauren;#LL13;#WL14;w1413,-3770,-898,;f25;n653;S380,0;qc845
#o;#W+;c869,1;m2104;m2105
#l;w1413,-2978,-943,0;w1413,-2275,-870,0;w1413,-2978,-943,80;w1413,-2833,-990,80;w1413,-2710,-960,80;w1413,-2392,-901,80;w1413,-2275,-870,80;c845,1;m2115
?Tauren DRUID;#WL15;Z1450,
?Tauren DRUID;w1450,-2594,7867,;r782;n684;b1638;H}0;x{14,0,1
?Tauren DRUID;#LL15;w1450,-2594,7867,;r8925;n684;b1638;H}0;x{16,0,1
?Tauren;#WL16;h;b1638;Z1456,;H}0;U6948
?Tauren;w1456,41,-1239,;t6362;a6363;n2124
?Tauren SHAMAN;w1456,270,-980,;r2645;n600;x{14,0,1
?Tauren SHAMAN;#o;w1456,270,-980,;r8498;n600;x{16,0,1
?Tauren HUNTER/Tauren WARRIOR;#WL17;w1456,-123,-1394,60
?Tauren HUNTER;#LL17;w1456,-100,-1455,;r13795;n591;x{16,0,1
?Tauren HUNTER;w1456,-48,-1435,;r24556;n592
?Tauren WARRIOR;w1456,-81,-1458,;r1160;n594;x{14,0,1
?Tauren WARRIOR;#LL18;w1456,-81,-1458,;r285;n594;x{16,0,1
?Tauren;w1456,26,-1197,;t6363;a6364;n604
?Tauren;#LL16;#WL19;w1456,26,-1197,;f25;n604;Z1413,
?Tauren;w1413,-2645,-407,;B647;n648;b380;qa903,850,867,901
w1413,-2596,-473,;t5041;t872;n645;qd871
#LL14;w1413,-2670,-482,;t845;a903;n2095
?Tauren;#LL19;w1413,-2566,-350,;t6364;n2098;qo6364
?Troll HUNTER/Orc HUNTER;w1413,-2613,-411,;o2515,1200,850<HUNTER;n2125
?Tauren HUNTER;w1413,-2613,-411,;o2519,1000,850<HUNTER;n2125
?Troll HUNTER/Orc HUNTER/Skyborne HUNTER;w1413,-2556,-352,;V;o2515,1200,870<HUNTER;n2103;qo903
?Tauren HUNTER;#o;w1413,-2556,-352,;o2511,1,871;e;e;n2103
#o;#WL20;c821,2;m2106;m2107;qd819
#o;#W+;c869,1;m2104;m2105
w1413,-1973,-307,;a850;a855;n2126
#o;#LL20;w1413,-1973,-307,;a850;n2126
#o;#WL21;c855,1;m2127;m2128;qo855
#o;#WL22;c848,1
w1413,-1943,90,;c870,1
#LL22;w1413,-1716,23,;c850,1;m2129
w1413,-1973,-307,;t850;a851;t855;n2126;qc855
#LL21;w1413,-1973,-307,;t850;a851;n2126
#o;w1413,-1973,-307,;a851;n2126;qd850
#o;#WL23;c869,1;m2104;m2105
#WL23;w1413,-1595,30,0;w1413,-1595,30,50;w1413,-1562,-30,50;w1413,-1483,67,50;w1413,-1532,181,50;w1413,-1463,215,50;c903,1;c821,1;m2130;qd819
#o;#WL23;w1413,-1595,30,0;w1413,-1595,30,50;w1413,-1562,-30,50;w1413,-1483,67,50;w1413,-1532,181,50;w1413,-1463,215,50;c903,1;m2130;qa819
#l;#LL23;w1413,-1617,612,0;w1413,-1583,323,60;w1413,-1514,381,60;w1413,-1527,477,60;w1413,-1555,546,60;w1413,-1553,616,60;w1413,-1617,612,60;c867,1;m2131;m2132
#o;#WL24;c821,2;m2106;m2107;m2133;qd819
w1413,-1812,790,;a95494;a95507;n2134
w1413,-1815,787,;V;n2134;qa95494,95507
#W+;c95507,1
#l;w1413,-1848,487,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95494,1;c821,1;m2135;qd819
#o;#l;w1413,-1848,487,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95494,1;m2135;qa819
#l;w1413,-1961,654,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95507,1
w1413,-1813,790,;t95494;t95507;a95495;n2134;qc95494
#W+;w1413,-1778,684,25;w1413,-1742,721,25;w1413,-1644,786,25;w1413,-1605,818,20
w1413,-1635,839,;t95495;a95621;n2136;qd95494
w1413,-1612,549,;c95621,1;m2137;qd95494
#W+;w1413,-1737,650,25;w1413,-1742,721,25;w1413,-1644,786,25;w1413,-1605,818,20
w1413,-1636,839,;t95621;a95508;n2136;qd95494
w1413,-1629,836,;c95508,1;m2138;qd95494
w1413,-1635,839,;t95508;n2136;qd95494
#LL24;w1413,-2687,825,;t894;a900
w1413,-2687,842,;c900,1
w1413,-2676,842,;c900,3
w1413,-2680,831,;c900,2
w1413,-2687,825,;t900;a901
w1413,-2732,910,;c901,1;m2139
w1413,-2687,825,;t901;a902
#o;#WL25;c821,2;m2106;m2107;m2140;qd819
#WL26;c903,1;c821,1;m2130;qd819
#o;#WL26;c903,1;m2130;qa819
#l;#LL26;w1413,-2879,781,0;w1413,-2879,781,90;w1413,-2910,484,90;w1413,-2666,720,90;w1413,-2965,1009,90;c869,1;m2104;m2105;m2141
#l;w1413,-2784,569,0;w1413,-2784,569,50;w1413,-2860,566,50;w1413,-3023,531,50;w1413,-2898,642,50;c903,1;c821,1;m2130;qd819
#o;#l;w1413,-2784,569,0;w1413,-2784,569,50;w1413,-2860,566,50;w1413,-3023,531,50;w1413,-2898,642,50;c903,1;m2130;qa819
#o;w1413,-3102,1106,;x16,0,
#LL25;w1413,-3104,1109,;a858;n2142
#W+;m2143;m2144
w1413,-3104,1040,20;w1413,-3086,1056,12;w1413,-3064,1050,12;w1413,-3057,1039,12;w1413,-3065,1034,12;w1413,-3086,1056,;c858,1;m2145;qo858
w1413,-3104,1109,;t858;a863;a1;n2142;qc858
#o;w1413,-3104,1109,;a863;a1;n2142;qd858
#LL27;w1413,-3031,1088,30;w1413,-3002,1131,;c863,1;m2146;m2147;m2148;qo863
#o;#W+;c821,2;m2106;m2107;m2133;qd819
#l;#LL28;w1413,-3610,1313,0;w1413,-3605,1308,40;w1413,-3564,1367,40;w1413,-3622,1385,40;w1413,-3674,1375,40;w1413,-3654,1306,40;w1413,-3645,1250,40;w1413,-3603,1237,40;w1413,-3576,1271,40;w1413,-3610,1313,40;c896,1;m2149;m2150
?skip;w1413,-3506,1358,;w1454,-4242,1637,30;Z1454,
#WL29;w1414,-3839,1645,;z1454
w1454,-4160,1483,;r3276;n2151
w1454,-4160,1483,;r3274;n2151
?PRIEST;#o;w1454,-4180,1453,;r8102;n378;x{16,0,1
?PRIEST;#o;w1454,-4180,1453,;r970;n378;x{18,0,1
?MAGE;w1454,-4219,1474,;r2120;n793;x{16,0,1
?MAGE;#o;w1454,-4219,1474,;r3140;n793;x{18,0,1
?Orc/Troll;w1454,-4439,1634,;t6384;a6385;n164;qo6384
?Orc/Troll;w1454,-4313,1676,;t6385;a6386;n587;qo6385
?Orc/Troll;#o;w1454,-4313,1676,;a6386;n587;qd6385
?Tauren/Scourge;w1454,-4314,1676,;p23;n587;qa4921
?WARRIOR;w1454,-4801,1981,;r285;n798;x{16,0,1
?WARRIOR;#o;w1454,-4801,1981,;r8198;n798;x{18,0,1
?HUNTER;w1454,-4607,2101,;r13795;n383;x{16,0,1
?HUNTER;#o;w1454,-4607,2101,;r2643;n383;x{18,0,1
?HUNTER;w1454,-4611,2135,;r24557;n799;x{18,0,1
?Troll HUNTER/Orc HUNTER/PRIEST;w1454,-4824,2091,;r227;n800;M{0.100
?Tauren HUNTER;w1454,-4824,2091,;r264;n800
?WARRIOR !Skyborne;w1454,-4824,2091,;r197;r227;n800;M{0.020
?WARRIOR/PALADIN/SHAMAN !Skyborne;#o;w1454,-4824,2091,;r197;n800;M{0.010
?HUNTER;#o;w1454,-4819,2099,;o3026,1,3281;M{0.3588;e;e;n1802;r227
?HUNTER;#o;#WL30;U3026;i3026,1;e;e
?WARRIOR;#o;w1454,-4819,2099,;o926,1,3281;M{1.021;e;e;n1802;r227
?WARRIOR;#o;#WL30;U926;i926,1;e;e
?WARRIOR;#o;#WL30;U926;i926,1;e;e;x{20,0,1
?SHAMAN;w1454,-4225,1933,;r8019;n796;x{16,0,1
?SHAMAN;#o;w1454,-4225,1933,;r913;n796;x{18,0,1
w1454,-4227,1915,;a1061;n1242
?ROGUE;w1454,-4284,1771,;r1804;r921;a2379;n2152
?Orc ROGUE/Troll ROGUE;w1454,-4280,1773,;t1963;a1858;n1825
?ROGUE;w1454,-4280,1779,;t2379;a2382;n2153
?Orc ROGUE/Troll ROGUE;#o;#W+;w1454,-4271,1811,;o5060,1,1858;n942;M{0.15
?Orc ROGUE/Troll ROGUE;w1454,-4280,1773,;c1858,1;M{0.15
?Orc ROGUE/Troll ROGUE;w1454,-4280,1773,;t1858;n1825
?Orc ROGUE/Troll ROGUE;w1454,-4438,1637,;o7208,1,1858;c1858,1;qo1858
?Orc ROGUE/Troll ROGUE;w1454,-4280,1773,;t1858;n1825
?WARLOCK;w1454,-4363,1835,;r1455;n387;x{16,0,1
?WARLOCK;#o;w1454,-4363,1835,;r1014;n387;x{18,0,1
?WARLOCK;w1454,-4347,1837,;o16351,1,896;n726;x{16,0,1
?WARLOCK;w1454,-4347,1837,;o16316,1,896;n726;x{18,0,1
#o;#LL29
#WL30;h;H}0;U6948;b380;S380,0
#WL30;w1454,-4313,1676,;f25;n587;H{0;S380,0
#LL30;w1413,-2645,-407,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648;qa3281
w1413,-2639,-436,;t869;a3281;n2099
w1413,-2590,-425,;t848;n2097;qc848
w1413,-2608,-475,;t867;a875;n2096
w1413,-2641,-521,;a899;a4921;n2154
w1413,-2673,-545,;t870;a877;n195
#LL31;w1413,-2671,-483,;t903;a881;n2095
?Orc/Troll;w1413,-2709,-404,;t6386;n2102;qo6386
w1413,-2712,-350,;a97003;n2155
#WL32;w1413,-3263,-99,0;qo97003
w1413,-3031,462,;c881,1;m2156;U10327
#o;w1413,-2670,-482,;X881;i5100,{1
w1413,-2671,-483,;a881;n2095;i5100,{1
w1413,-3031,462,;c881,1;m2156;U10327
w1413,-2671,-483,;t881;a905;n2095
?HUNTER;w1413,-2613,-411,;o2515,1800,888<HUNTER;n2125
#WL32;w1413,-2596,-437,;f80;n650;S392,0
?ROGUE;w1413,-3768,-843,;t2382;a2381;n2117
?ROGUE;w1413,-3773,-841,;o7970,1,888;o5060,1,888
t902;t863;a3921<HUNTER;a1483;n220;w1413,-3759,-902,;t896;n781;w1413,-3797,-985,;qc896;qc863
#o;t902;a3921<HUNTER;a1483;n220;w1413,-3759,-902,;t896;n781;w1413,-3797,-985,;qc896
#o;w1413,-3759,-902,;t863;a1483;n220;qc863
#o;w1413,-3759,-902,;a1483;n220
#LL32;w1413,-3697,-929,;a865;a1069;n197
?skip;w1413,-3665,-1050,;V;o1205,10,888<MAGE/WARLOCK/PRIEST/SHAMAN/DRUID;n200
?ROGUE;#W+;w1413,-3968,-1458,
?ROGUE;w1413,-3959,-1458,;c2381,1;U7970;m2157
#LL33;w1413,-3820,-1715,;c888,2
w1413,-3724,-1741,;c888,1
#o;#WL34;c821,2;m2106;m2107;m2133;qd819
#o;#WL34;c865,1;o5165,3,905;m2141
w1413,-3193,-1920,60;w1413,-3258,-2027,;c3281,1
#o;#WL34;c855,1;m2158;m2159;m2160;qo851
#o;#WL35;c848,1
#LL34;w1413,-3012,-1276,;c877,1
#o;#l;#W+;w1413,-3031,-1481,50;w1413,-3128,-1320,50;w1413,-3154,-1172,50;w1413,-2996,-1183,50;w1413,-2949,-1147,50;w1413,-2789,-1108,50;w1413,-2747,-1410,50;w1413,-2880,-1550,50;c855,1;m2158;m2159;m2160;qo851
#LL35;w1413,-2743,-1208,;c851,1;m2161;qo851
#l;w1413,-3023,-1235,0;w1413,-3023,-1235,30;w1413,-3000,-1208,30;w1413,-2960,-1197,30;w1413,-2953,-1241,30;w1413,-2978,-1304,30;w1413,-3029,-1324,30;w1413,-3067,-1312,30;w1413,-3060,-1264,30;c848,1
#o;#WL36;c821,2;m2106;m2107;m2133;qd819
w1413,-2707,-1502,;c905,1;o5165,3,905;m2141
w1413,-2692,-1534,;c905,3;o5165,3,905;m2141
#LL37;w1413,-2648,-1527,;c905,2;o5165,3,905;m2141
#o;#W+;c865,1;m2141
#LL38;w1413,-2376,-1787,;c4921,1;n2162
#o;#WL39;c821,3;m2163;qd819
#LL36;#WL39;w1413,-1951,-1956,0;w1413,-2031,-1703,0;w1413,-2183,-1858,0;w1413,-2454,-1991,0;o5099,1,883;a883;U5099;m2164;x{18,0,1
#LL39;#W+;w1413,-1960,-2334,120;S378,0
#LL40;#QL39;w1413,-1996,-2376,;B609;n610;b378;qa1093
w1413,-1922,-2383,;t883;n607;qo883
w1413,-1891,-2392,;a878;n605
#WL41;w1413,-1881,-2384,;p77<!Tauren;f25;n644;Z1413,1;S380,0
w1413,-2590,-425,;t848;n2097;qc848
#LL41;t4921;a95774;n2154;w1413,-2641,-521,;t877;a880;n195;w1413,-2673,-545,;t905;a3261;n2095;w1413,-2671,-483,;t3281;n2099;w1413,-2639,-436,
#o;#WL42;i5165,1
?HUNTER;w1413,-2556,-352,;o11362,1,896;o2515,2200,896;n2103
w1413,-1973,-307,;t851;a852;t855;n2126;qc855
#LL43;w1413,-1973,-307,;t851;a852;n2126
#WL42;s387;qd851
#o;#WL42;c880,1;m196
#o;#W+;c855,1;m2158;m2159;m2160;qo855
#l;#LL42;w1413,-2002,-966,0;w1413,-2002,-966,50;w1413,-2022,-945,50;w1413,-2016,-915,50;w1413,-2033,-895,50;w1413,-2031,-881,50;w1413,-2053,-877,50;w1413,-2058,-879,50;w1413,-2067,-878,50;w1413,-2085,-899,50;w1413,-2097,-908,50;w1413,-2102,-950,50;w1413,-2114,-981,50;w1413,-2167,-1021,50;w1413,-2187,-1041,50;w1413,-2261,-1061,50;w1413,-2282,-1062,50;w1413,-2302,-1057,50;w1413,-2296,-1087,50;w1413,-2300,-1125,50;w1413,-2268,-1145,50;w1413,-2247,-1145,50;w1413,-2227,-1166,50;w1413,-2189,-1180,50;w1413,-2174,-1199,50;w1413,-2162,-1201,50;w1413,-2125,-1228,50;w1413,-2095,-1220,50;w1413,-2066,-1209,50;w1413,-2041,-1168,50;w1413,-2024,-1179,50;w1413,-2048,-1156,50;w1413,-2047,-1136,50;w1413,-2009,-1128,50;w1413,-2002,-966,50;c852,1;m2165;qd851
w1413,-2002,-966,0;w1413,-2002,-966,50;w1413,-2022,-945,50;w1413,-2016,-915,50;w1413,-2033,-895,50;w1413,-2031,-881,50;w1413,-2053,-877,50;w1413,-2058,-879,50;w1413,-2067,-878,50;w1413,-2085,-899,50;w1413,-2097,-908,50;w1413,-2102,-950,50;w1413,-2114,-981,50;w1413,-2167,-1021,50;w1413,-2187,-1041,50;w1413,-2261,-1061,50;w1413,-2282,-1062,50;w1413,-2302,-1057,50;w1413,-2296,-1087,50;w1413,-2300,-1125,50;w1413,-2268,-1145,50;w1413,-2247,-1145,50;w1413,-2227,-1166,50;w1413,-2189,-1180,50;w1413,-2174,-1199,50;w1413,-2162,-1201,50;w1413,-2125,-1228,50;w1413,-2095,-1220,50;w1413,-2066,-1209,50;w1413,-2041,-1168,50;w1413,-2024,-1179,50;w1413,-2048,-1156,50;w1413,-2047,-1136,50;w1413,-2009,-1128,50;w1413,-2002,-966,50;c855,1;m2158;m2159;m2160;i5030,5;qo855
#o;#WL44;X855;i5030,{5
w1413,-1973,-307,;t852;t855;n2126;qc852;qc855
w1413,-1973,-307,;t852;n2126;qc852
w1413,-1973,-307,;t855;n2126;qc855
#WL44;qd852
w1413,-1973,-307,;a4021;n2126;qd852
#LL44;w1413,-1884,-289,;c4021,1;m2166;qo4021
w1413,-1973,-307,;t4021;n2126;qc4021
w1413,-1973,-307,;t855;n2126;qc855
w1413,-1973,-307,;t4021;n2126;qc4021
w1413,-1973,-307,;t855;n2126;qc855
#o;#WL45;c821,2;m2106;m2107;m2133;qd819
#l;w1413,-1459,566,0;w1413,-1459,566,40;w1413,-1380,621,40;w1413,-1377,718,40;w1413,-1323,748,40;w1413,-1246,764,40;w1413,-1224,699,40;w1413,-1291,670,40;w1413,-1246,625,40;w1413,-1242,559,40;w1413,-1156,553,40;w1413,-1151,514,40;w1413,-1194,509,40;w1413,-1263,459,40;w1413,-1312,416,40;w1413,-1367,450,40;w1413,-1417,487,40;w1413,-1446,533,40;c875,1;m2167;m2168;qo875
#LL45;#W+;w1413,-950,-271,30;Z1442,
#LL45;t1061;a1062;n683;w1413,-950,-271,;a6548;n2169;w1413,-943,-265,;l20<!DRUID
#o;#LL45;w1413,-950,-271,;t1061;a1062;n683]] },
    { "F", "17-22 Stonetalon/Barrens/Ashenvale", 17, 22, "22-24 Hillsbrad", "", [[
#l;w1442,-691,-14,0;w1442,-691,-14,40;w1442,-651,27,40;w1442,-719,65,40;w1442,-744,102,40;w1442,-771,113,40;w1442,-785,142,40;w1442,-839,148,40;w1442,-866,142,40;w1442,-846,104,40;w1442,-820,76,40;w1442,-775,-5,40;w1442,-775,-28,40;w1442,-726,-39,40;c6548,1;m2170;c6548,2;m2171;qo6548
w1413,-943,-265,;t6548;a6629;n2169;qc6548
#o;#LL1;w1413,-943,-265,;a6629;n2169;qd6548
#W+;w1442,-460,68,30;qd6548
w1442,-351,112,;c6629,1;m2172;c6629,2;m2173;qd6548
w1442,-342,130,;a6523;a1;n2174;qd6548
w1442,-261,91,40;w1442,-262,-7,40;w1442,-501,-42,;c6523,1;n2174;qd6548
w1442,-234,-177,;a6461;n2175
?PRIEST/MAGE/WARLOCK;#W+;w1442,-104,40,100;w1442,74,185,100;w1442,244,262,100;c6461,1;m2176;G0<PRIEST/MAGE
?WARLOCK/PRIEST/MAGE;w1442,361,452,;a6284;G<PRIEST/MAGE
?WARLOCK/PRIEST/MAGE;#WL2;c6461,2;m2177;c6461,1;m2176;G0<PRIEST/MAGE
?WARLOCK/PRIEST/MAGE;#W+;c1069,1;G0<PRIEST/MAGE
?WARLOCK/PRIEST/MAGE;#l;#LL2;w1442,570,574,0;w1442,712,513,50;w1442,684,583,50;w1442,570,574,50;c6284,1;m659;G2<PRIEST/MAGE
?WARLOCK/PRIEST/MAGE;w1442,560,441,;c6461,1;m2176;G0<PRIEST/MAGE
?!WARLOCK;w1442,-45,84,80;w1442,246,255,80;w1442,392,445,40;w1442,560,441,;c6461,1;m2176
#W+;w1442,736,926,50;w1442,806,929,;s460
w1442,928,894,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n657;qa1093
w1442,921,911,;V<!WARRIOR;V<WARRIOR;n658;qa1093
w1442,941,925,;t6284;n655;qc6284
#LL3;w1442,1042,968,;p29;n729;S460,1
#W+;w1442,365,878,15
w1442,365,878,;t1483;a1093;n660
#WL4;c1069,1
#l;w1442,352,912,0;w1442,352,912,50;w1442,298,960,50;w1442,250,991,50;w1442,260,1033,50;w1442,247,1068,50;w1442,208,1010,50;w1442,163,962,50;w1442,87,962,50;w1442,181,908,50;w1442,194,868,50;w1442,195,828,50;w1442,225,765,50;w1442,281,764,50;w1442,269,833,50;w1442,304,858,50;c6461,2;m2177
?Troll WARRIOR/Orc WARRIOR/Tauren WARRIOR;#o;w1442,403,1232,;o928,1,899;M{0.9860;n2178;e;e
?Troll WARRIOR/Orc WARRIOR/Tauren WARRIOR;#o;#WL5;U928;i928,1;e;e;x{20,0,1
?Scourge WARRIOR/Skyborne WARRIOR;#o;w1442,403,1232,;V;M{1.5024;n2178;e;e
?Scourge WARRIOR/Skyborne WARRIOR;#o;#WL5;U4818;i4818,1;e;e;x{19,0,1
?Scourge WARRIOR/Skyborne WARRIOR;#o;#WL5;U922;i922,1;e;e;x{21,0,1
?SHAMAN;#o;w1442,403,1232,;o928,1,899;M{0.9860;n2178;e;e
?SHAMAN;#o;#WL5;U928;i928,1;e;e;x{20,0,1
?ROGUE;#o;w1442,403,1232,;o923,1,899;M{0.8743;n2178;e;e
?ROGUE;#o;#WL5;U923;i923,1;e;e;x{21,0,1
#LL4;s461;qo1093
#W+;c1062,1;m2179
#l;#LL5;w1442,179,1168,0;w1442,179,1168,100;w1442,233,1240,100;w1442,-16,1442,100;w1442,-256,1292,100;w1442,-382,1136,100;c1093,1;m2180
#l;w1442,243,1122,0;w1442,243,1122,50;w1442,292,1122,50;w1442,326,1168,50;w1442,339,1206,50;w1442,277,1248,50;w1442,215,1146,50;w1442,187,1114,50;w1442,139,1145,50;w1442,51,1153,50;w1442,-18,1128,50;w1442,-106,1157,50;w1442,-166,1174,50;w1442,-189,1080,50;w1442,-70,1062,50;w1442,11,1072,50;w1442,58,1056,50;w1442,107,1040,50;c1062,1;m2179
#l;w1442,247,1068,0;w1442,352,912,30;w1442,298,960,30;w1442,250,991,30;w1442,260,1033,30;w1442,247,1068,30;w1442,208,1010,30;w1442,163,962,30;w1442,87,962,30;w1442,181,908,30;w1442,194,868,30;w1442,195,828,30;w1442,225,765,30;w1442,281,764,30;w1442,269,833,30;w1442,304,858,30;c1069,1
w1442,365,878,;t1093;a1094;n660
#l;w1442,363,539,0;w1442,275,577,80;w1442,363,539,80;w1442,298,433,80;w1442,244,262,80;w1442,74,185,80;w1442,-104,40,80;w1442,363,539,80;c6461,1;m2176
?DRUID;#WL6;Z1450,
?DRUID;w1450,-2594,7867,;r1430;n684;x{18,0,1
?DRUID;#LL6;w1450,-2594,7867,;r768;n684;x{20,0,1
#WL7;h;U6948;b378;S378,0
w1413,-1996,-2376,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n610;qo3261
#LL7;w1413,-1922,-2383,;t3261;a882;n607
#WL8;c95774,1;m2181
#WL9;c821,3;m2163;qd819
#WL9;c878,1;m2182;c878,2;m2183;c878,3;m2184;c899,1;m2182;m2183;m2184
#l;#LL8;w1413,-1951,-1956,0;w1413,-2031,-1703,0;w1413,-2183,-1858,0;w1413,-2454,-1991,0;w1413,-1951,-1956,80;w1413,-2031,-1703,80;w1413,-2183,-1858,80;w1413,-2454,-1991,80;o5099,1,883;a883;U5099;m2164
#l;#LL9;w1413,-2241,-1988,0;w1413,-2241,-1988,50;w1413,-2346,-1789,50;w1413,-2458,-1824,50;w1413,-2381,-2061,50;c95774,1;m2181
#o;#W+;c821,3;m2163;qd819
#l;w1413,-2516,-2076,0;w1413,-2516,-2076,60;w1413,-2519,-2126,60;w1413,-2518,-2224,60;w1413,-2486,-2254,60;w1413,-2494,-2282,60;w1413,-2532,-2272,60;w1413,-2571,-2295,60;w1413,-2620,-2285,60;w1413,-2625,-2245,60;w1413,-2756,-2082,60;w1413,-2814,-2054,60;w1413,-2812,-2004,60;w1413,-2783,-1949,60;w1413,-2748,-1889,60;w1413,-2709,-1914,60;w1413,-2706,-1949,60;w1413,-2688,-1973,60;w1413,-2679,-2016,60;w1413,-2585,-2051,60;c878,1;m2182;c878,2;m2183;c878,3;m2184;c899,1;m2182;m2183;m2184
?WARLOCK/SHAMAN;#l;w1413,-2516,-2076,60;w1413,-2519,-2126,60;w1413,-2518,-2224,60;w1413,-2486,-2254,60;w1413,-2494,-2282,60;w1413,-2532,-2272,60;w1413,-2571,-2295,60;w1413,-2620,-2285,60;w1413,-2625,-2245,60;w1413,-2756,-2082,60;w1413,-2814,-2054,60;w1413,-2812,-2004,60;w1413,-2783,-1949,60;w1413,-2748,-1889,60;w1413,-2709,-1914,60;w1413,-2706,-1949,60;w1413,-2688,-1973,60;w1413,-2679,-2016,60;w1413,-2585,-2051,60;x19,9500,
#l;w1413,-2533,-1966,0;w1413,-2533,-1966,50;w1413,-2450,-1953,50;w1413,-2378,-2018,50;w1413,-2397,-2109,50;w1413,-2345,-2187,50;w1413,-2415,-2180,50;c821,3;m2163;qd819
#W+;c865,1;m2141
#l;w1413,-2847,-1879,0;w1413,-2847,-1879,50;w1413,-2859,-1805,50;w1413,-2834,-1749,50;w1413,-2882,-1724,50;w1413,-2932,-1698,50;w1413,-2974,-1628,50;c821,2;m2106;qd819
#l;w1413,-3183,-2016,0;w1413,-2646,-1529,0;w1413,-3183,-2016,90;w1413,-2646,-1529,90;c865,1;m2141
#W+;o10338,1,;m2185
#l;w1413,-3010,-1319,0;w1413,-3010,-1319,40;w1413,-2960,-1293,40;w1413,-2953,-1239,40;w1413,-2998,-1192,40;w1413,-3051,-1225,40;w1413,-3067,-1261,40;w1413,-3053,-1320,40;c880,1;m196
#WL10;c95494,1;m2186;m2135
#W+;o10338,1,;m2185
#LL10;w1413,-3428,-437,;U10338;c882,1;m2187
#l;w1413,-3633,-600,0;w1413,-3633,-600,50;w1413,-3469,-495,50;w1413,-3428,-584,50;c95494,1;m2186;m2135
#WL11;s392
w1413,-3768,-843,;t2381<ROGUE;n2117
?ROGUE;#o;w1413,-3768,-843,;t2381;n2117
#LL11;w1413,-3729,-835,;t888;n941
w1413,-3759,-902,;t1094;a1095;n220
w1413,-3720,-920,;a92706;G<ROGUE/WARRIOR
w1413,-3697,-929,;t865;t1069;n197
w1413,-3687,-981,;t821;n2119;qc821
?WARRIOR;#o;w1413,-3680,-983,;V;n2188;M{0.619;e;qd865
?ROGUE/HUNTER/WARRIOR/SHAMAN/DRUID;#o;w1413,-3676,-985,;V;n2189;M{0.3515;e;qd865
?WARRIOR;#o;#WL13;U4800;i4800,1;e;qd865
?ROGUE/HUNTER/WARRIOR/SHAMAN/DRUID;#o;#WL13;U4794;i4794,1;e;qd865;x{20,0,1
#l;w1413,-3912,-1049,;w1413,-3952,-1094,;w1413,-4013,-1082,;w1413,-3973,-1029,;c92706,1;m2190;qo92706;G<ROGUE/WARRIOR
w1413,-3729,-835,;t92706;n941;G<ROGUE/WARRIOR;qc92706
#LL13;#WL12;w1413,-3770,-898,;f25;n653;S380,0
?HUNTER;w1413,-2596,-473,;a6541;n645
w1413,-2608,-475,;t875;a876;n2096;qc875
#o;w1413,-2608,-475,;a876;n2096;qd875
#LL12;t899;t95774;n2154;w1413,-2641,-521,;t880;a1489;a3301;n195;w1413,-2673,-545,
#o;#WL14;i5085,1
w1413,-2555,-387,;a868;n646
?SHAMAN;#W+;w1413,-2596,-437,;f23;Z1454,;n650
?SHAMAN;w1454,-4213,1921,;a1528;n795
?SHAMAN;w1454,-4225,1933,;r2645;n796
?WARLOCK;#W+;w1413,-2596,-437,;f23;Z1454,;n650
?WARLOCK;w1454,-4357,1850,;R;a1507;n2191
?WARLOCK;w1454,-4347,1837,;o16346,1,1507;n726
?WARLOCK;w1454,-4341,1839,;t1507;a1508;n2192
?WARLOCK;#o;w1454,-4300,1821,;o5210,1,1507;M{0.5808;e;e;n727
?WARLOCK;w1454,-4200,1717,;t1508;a1509;n2193
?WARLOCK;#WL15;w1454,-4314,1676,;f25;Z1454,1;n587
?WARLOCK;#LL15;w1413,-2639,-436,;t1509;a1510;n2099
?SHAMAN;#WL16;w1454,-4314,1676,;f80;n587;Z1454,1
?SHAMAN;#LL16;w1413,-4048,-1345,;t1528;a1530;n782
?SHAMAN;#W+;w1413,-3770,-898,;f25;n653;S380,0
w1413,-2590,-425,;a853;n2097;qd848;qa853
#s;#WL17;qo853
?SHAMAN;#WL18;w1413,-3770,-898,;f77;n653;S380,0
#WL18;w1413,-2596,-437,;f77;n650;S380,1
w1413,-2516,-2076,;o5075,1,5052;m2182;m2183;m2184
#LL18;w1413,-1891,-2392,;t878;a5052;t5052;n605
#WL14;w1413,-1891,-2392,0;n605
w1413,-1922,-2383,;t882;a907;t883;n607;qo883
#LL14;w1413,-1922,-2383,;t882;a907;n607
#WL19;c907,1;m2194;m2163
#WL20;w1413,-1900,-2624,0;w1413,-2016,-2650,0;w1413,-2400,-2398,0;w1413,-2364,-2537,0;o5102,1,884;a884;U5102;m611
#LL19;w1413,-2075,-3381,;a79007
#l;#LL20;w1413,-1868,-2498,0;w1413,-1868,-2498,60;w1413,-1861,-2562,60;w1413,-1843,-2619,60;w1413,-1888,-2651,60;w1413,-2005,-2684,60;w1413,-2134,-2591,60;w1413,-2182,-2480,60;w1413,-2233,-2478,60;w1413,-2274,-2457,60;w1413,-2357,-2514,60;w1413,-2429,-2518,60;w1413,-2406,-2424,60;w1413,-2364,-2396,60;w1413,-2253,-2346,60;c907,1;m2194;m2163
w1413,-1922,-2383,;t884;t907;a913;n607;qo884
#LL21;w1413,-1922,-2383,;t907;a913;n607
?SHAMAN;#WL22;w1413,-1900,-2624,0;w1413,-2016,-2650,0;w1413,-2400,-2398,0;w1413,-2364,-2537,0;w1413,-1900,-2624,80;w1413,-2016,-2650,80;w1413,-2364,-2537,80;w1413,-2400,-2398,80;o5102,1,884;a884;U5102;m611
?SHAMAN;#WL22;w1413,-1777,-3618,60
?SHAMAN;#W+;c913,1;m2195;m2196;m2197
?SHAMAN;#LL22;w1413,-1777,-3618,;t1530;a1535;n622
?SHAMAN;w1413,-1858,-3573,;U7766;c1535,1
?SHAMAN;w1413,-1777,-3618,;t1535;a1536;n622
?SHAMAN;#WL23;s378
#W+;w1413,-1900,-2624,0;w1413,-2016,-2650,0;w1413,-2400,-2398,0;w1413,-2364,-2537,0;w1413,-1900,-2624,80;w1413,-2016,-2650,80;w1413,-2364,-2537,80;w1413,-2400,-2398,80;o5102,1,884;a884;U5102;m611
#l;w1413,-1920,-2652,0;w1413,-1920,-2652,60;w1413,-2096,-2531,60;w1413,-2341,-2353,60;w1413,-1983,-2218,60;w1413,-1776,-2236,60;c913,1;m2195;m2196
w1413,-1922,-2383,;t884;t913;a874;a6382<HUNTER;n607;qo884
#LL23;w1413,-1922,-2383,;t913;a874;a6382<HUNTER;n607
#o;x20,0,
?!Tauren !Skyborne;w1413,-1891,-2392,;i5075,10;n605;r2645<SHAMAN;r5118<HUNTER
?!Tauren !Skyborne;#W+;w1412,-1481,-2340,120;z1412
?!Tauren !Skyborne;#WL24;w1456,185,-1309,;z1456
?Tauren/Skyborne;#WL24;w1413,-1881,-2384,;f22;n644;Z1456,
?Scourge WARRIOR/Orc WARRIOR/Troll WARRIOR/Troll SHAMAN/Orc SHAMAN;w1456,89,-1286,;r199;r227;n2079
?Troll HUNTER/Orc HUNTER/Scourge WARRIOR/WARLOCK/PRIEST;w1456,89,-1286,;r227;n2079
?ROGUE !Skyborne;w1456,89,-1286,;r198;n2079
?ROGUE;w1456,110,-1300,;o3137,1,6562;n2198
?ROGUE;#o;w1456,104,-1308,;r6761;n589;x{16,0,1
?ROGUE;w1456,104,-1308,;r1943;n589;x{20,0,1
w1456,25,-1253,;n588;qo868
#o;w1456,25,-1253,;n588;qn868
w1456,38,-1300,;B237;n238;b1638;qa6442
?HUNTER;#WL25;w1456,-123,-1394,60
?HUNTER;w1456,-100,-1455,;r5118;n591;x{20,0,1
?HUNTER;#o;#LL25;w1456,-100,-1455,;r5118;n591;x{22,0,1
?HUNTER;w1456,-48,-1435,;r24494;n592
?WARRIOR;#W+;w1456,-123,-1394,60
?WARRIOR;w1456,-81,-1458,;r845;a1823;n594
#W+;w1456,223,-1079,40;w1456,219,-1051,10
#s;#WL24;w1456,219,-1028,;a264;n2199
#o;#LL17;w1456,278,-995,;t853;n201;qo853
?PRIEST;w1456,252,-956,;a5644<Scourge PRIEST;a5642<Troll PRIEST;R;n597
?MAGE;w1456,279,-951,;r12051;n598;x{20,0,1
?MAGE;#o;w1456,279,-951,;r2138;n598;x{22,0,1
?PALADIN;w1456,254,-950,;r1866;n599;x{20,0,1
?PALADIN;#o;w1456,254,-950,;r1026;n599;x{22,0,1
#o;#LL24
?SHAMAN;w1456,270,-980,;r2645;n600;x{20,0,1
?SHAMAN;#o;w1456,270,-980,;r8498;n600;x{22,0,1
w1456,207,-997,;r3277;r7934<ROGUE;n601
?ROGUE;o6452,1,;i1475,1
#W+;w1456,-213,-1065,80
w1456,-304,-1049,;t1489;a1490;n202
w1456,-273,-1070,;t1490;n203
?DRUID;w1456,-282,-1040,;R;a27;a98340;n595
?DRUID;#W+;Z1450,
?DRUID;w1450,-2679,8020,;t27;a28;t98340;a98341<Skyborne;a98405<!Skyborne;n586
?DRUID;#W+;w1450,-2635,7634,;o15877,1,28
?DRUID;w1450,-2221,7845,;c28,1;U15877
?DRUID;w1450,-2224,7874,;t28;a30;n2200
?DRUID !Skyborne;w1450,-2640,7339,;t98405;a98342;n2201
?DRUID Skyborne;w1450,-2353,7376,10;w1450,-2394,7361,;n2202;t98341;a98404
?DRUID;#W+;w1450,-3047,7534,;s2363
?DRUID;w1450,-3117,7455,;c98404,2<Skyborne;c98342,2<!Skyborne
?DRUID;w1450,-3099,7486,;c98404,3<Skyborne;c98342,3<!Skyborne
?DRUID;w1450,-3054,7477,;c98404,1<Skyborne;c98342,1<!Skyborne
?DRUID !Skyborne;w1450,-2640,7339,;t98342;a98739;n2201
?DRUID Skyborne;w1450,-2395,7361,;n2202;t98404;a98738
?DRUID;#W+;Z1450,
?DRUID;w1450,-2678,8022,;t98738<Skyborne;t98739<!Skyborne;a98362;n2203
?DRUID;h;U6948;H}0;b1638;Z1456,
?DRUID;#W+;w1450,-2404,7785,;f22;n2083;Z1456,;H{0
?DRUID;w1456,-282,-1040,;t98362;n595
?ROGUE;#o;w1456,-37,-1244,;o923,1,493;M{0.8743;n730;e;e
?ROGUE;#o;#WL26;U923;i923,1;e;e;x{21,0,1
?WARRIOR;#o;w1456,-39,-1255,;o928,1,493;M{0.9860;n2204;e;e
?WARRIOR;#o;#WL26;U928;i928,1;e;e;x{20,0,1
?SHAMAN;#o;w1456,-39,-1255,;o928,1,493;M{0.9860;n2204;e;e
?SHAMAN;#o;#WL26;U928;i928,1;e;e;x{21,0,1
?HUNTER;#o;w1456,26,-1168,;o3027,1,493;M{0.5643;e;e;n596
?HUNTER;#o;#WL26;U3027;i3027,1;e;e;x{20,0,1
?HUNTER;w1456,26,-1168,;o2515,1600,493<HUNTER;n596
#WL27;w1456,26,-1197,;f25;n604;Z1413,;Z1442,
w1413,-1973,-307,;t852;n2126;qc852
w1413,-1973,-307,;t855;n2126;qc855
#o;#WL28;X855
w1413,-1973,-307,;a4021;n2126;qd852
w1413,-1884,-289,;c4021,1;m2166;qd852
#LL29;w1413,-1973,-307,;t4021;n2126;qc4021
w1413,-1973,-307,;t855;n2126;qc855
#LL28;w1413,-1345,791,;c876,1;m2205;qd875
#W+;c95507,1
#l;w1413,-1848,487,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95494,1;m2135
#l;w1413,-1961,654,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95507,1
w1413,-1813,790,;t95494;t95507;a95495;n2134;qc95494
#W+;w1413,-1778,684,25;w1413,-1742,721,25;w1413,-1644,786,25;w1413,-1605,818,20
w1413,-1635,839,;t95495;a95621;n2136;qd95494
w1413,-1612,549,;c95621,1;m2137;qd95494
#W+;w1413,-1737,650,25;w1413,-1742,721,25;w1413,-1644,786,25;w1413,-1605,818,20
w1413,-1636,839,;t95621;a95508;n2136;qd95494
w1413,-1629,836,;c95508,1;m2138;qd95494
w1413,-1635,839,;t95508;n2136;qd95494
?HUNTER;w1413,-2347,858,;t3921;n2206;qo3921
?HUNTER;w1413,-2253,1246,;t6541;n687
?HUNTER;#o;w1413,-2253,1246,;a3513;t3513;n687;i10621,1
?HUNTER;w1440,-2241,1779,;a6544;n688
?HUNTER;w1440,-2111,1809,60;w1440,-2052,1776,20;w1440,-2007,1777,10;w1440,-2037,1777,;c6544,1;m689;m690;m691
?HUNTER;w1440,-2512,2272,;t6544;n693;qc6544
?HUNTER;w1440,-2555,2311,;t6382;t6383;n694
?HUNTER;w1440,-2520,2306,;p61;n699
?HUNTER;#WL27;w1440,-2520,2306,;f25;n699;Z1413,
?!HUNTER;#W+;k
w1413,-2608,-475,;t876;a1060;n2096;qc876
#o;w1413,-2608,-475,;a1060;n2096;qd876
w1413,-2555,-387,;a868;n646
#LL27;#WL30;z1442;Z1442,
t1062;a1063;a1068;n683;w1413,-950,-271,;t6629;t6523;a6401;n2169;w1413,-943,-265,;qc6629;qc6523
#o;t1062;a1063;a1068;n683;w1413,-950,-271,;t6629;n2169;w1413,-943,-265,;qc6629
#o;t1062;a1063;a1068;n683;w1413,-950,-271,;t6523;a6401;n2169;w1413,-943,-265,;qc6523
#o;#LL30;t1062;a1063;a1068;w1413,-950,-271,;n683
#WL31;w1442,-786,-295,60;w1442,-666,-281,40;w1442,-523,-294,40
w1442,-394,-272,;t1060;a1058;n682;qd876
w1442,-394,-272,;a1058;n682
?WARLOCK;w1442,-331,-181,;t1510;a1511;n2207
#LL31;w1442,-234,-177,;t6461;n2175
?skip;w1442,-402,-278,;w1456,-75,-982,30
?skip;#WL32;w1456,-49,-1038,20;w1456,-13,-1108,40
?HUNTER;w1442,361,452,;a6284
?HUNTER;#l;w1442,570,574,0;w1442,712,513,50;w1442,684,583,50;w1442,570,574,50;c6284,1;m659
#WL33;s460
#W+;w1442,834,908,30;w1442,857,875,30;w1442,896,837,30;w1442,940,831,30
#LL33;w1442,933,825,;a6562;a6393;n227
w1442,941,925,;t6284;n655;qc6284
w1442,928,894,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;V;n657;qo1095
w1442,925,885,5;w1442,921,911,;V<!WARRIOR;V<WARRIOR;n658;qo1095
#LL26;w1442,928,1016,;t6401;a6301;n656;qd6523
w1442,365,878,;t1095;a1096;n660
w1442,266,1213,80;w1442,300,1234,80;w1442,332,1219,80;w1442,325,1174,80;w1442,268,1156,80;w1442,262,1136,80;w1442,239,1122,80;w1442,203,1090,80;w1442,170,1085,80;w1442,134,1067,80;w1442,102,1078,80;w1442,65,1060,80;w1442,36,1054,80;w1442,3,1083,80;w1442,-23,1085,80;w1442,-64,1094,80;w1442,-100,1092,80;w1442,-161,1070,80;w1442,-198,1086,80;w1442,-213,1118,80;w1442,332,1219,80;w1442,-203,1089,;c1068,2;m661;qd1062
?skip;#l;w1442,-35,1390,80;w1442,-3,1388,80;w1442,37,1448,80;w1442,134,1451,80;w1442,134,1421,80;w1442,148,1400,80;w1442,100,1415,80;w1442,85,1398,80;w1442,80,1363,80;w1442,66,1344,80;w1442,24,1332,80;w1442,11,1300,80;w1442,-9,1302,80;w1442,-20,1323,80;w1442,-95,1302,80;w1442,-146,1401,80;w1442,-183,1333,80;w1442,-219,1338,80;w1442,-241,1434,80;w1442,-234,1502,80;w1442,80,1379,80;w1442,80,1379,0;c1068,1;m662;qd1062
#W+;w1442,-357,979,;s2160;G
w1442,-264,963,;a1090;n2208;G2
w1442,-259,957,;c1090,1;m2209;G2
w1442,-264,963,;t1090;a1092;n2208;G
?skip;w1442,-262,952,;w1442,434,898,30;G
#W+;w1442,-577,1532,30
?skip;w1442,-607,1574,;w1440,-630,2633,30;Z1440,
w1440,-633,2312,;a98251;n1697
#l;w1440,-610,2140,0;w1440,-610,2140,50;w1440,-800,2222,50;w1440,-878,2168,50;w1440,-712,2024,50;w1440,-534,2045,50;c98251,2;m1698;c98251,1;m1699
w1440,-633,2312,;t98251;a98252;n1697
w1440,-545,2447,;c98252,1;n1700
w1440,-546,2445,;t98252;n1700;qc98252
#WL34;w1440,-269,2612,50;w1440,637,3407,50;w1440,1010,3355,80;m709
#o;#l;w1440,1074,3635,50;w1440,1052,3684,50;w1440,1018,3683,50;w1440,979,3747,50;w1440,882,3749,50;w1440,844,3786,50;w1440,885,3875,50;w1440,851,3921,50;w1440,859,3985,50;w1440,928,4043,50;w1440,915,4116,50;w1440,884,4084,50;w1440,784,4080,50;w1440,812,4021,50;w1440,822,3950,50;w1440,816,3874,50;w1440,816,3808,50;w1440,817,3716,50;w1440,849,3692,50;w1440,857,3655,50;w1440,863,3587,50;w1440,919,3544,50;w1440,984,3552,50;w1440,1053,3480,50;w1440,1101,3535,50;w1440,1065,3575,50;x21,0,
#LL34;w1440,994,3374,;p58;n710;qa6442
t6562;n228;w1440,1033,3355,;a216;n711;w1440,1014,3346,;a6462;n712;w1440,1028,3333,;a6442;n2210;w1440,1026,3331,
w1440,1005,3342,;a6641;a1;n2211
#W+;c6442,1;m2212;m2213;m2214;m2215;m2216;m2217;m2218
w1440,1145,3611,;c6641,1;m2219
#l;#LL35;w1440,1065,3575,0;w1440,1074,3635,50;w1440,1052,3684,50;w1440,1018,3683,50;w1440,979,3747,50;w1440,882,3749,50;w1440,844,3786,50;w1440,885,3875,50;w1440,851,3921,50;w1440,859,3985,50;w1440,928,4043,50;w1440,915,4116,50;w1440,884,4084,50;w1440,784,4080,50;w1440,812,4021,50;w1440,822,3950,50;w1440,816,3874,50;w1440,816,3808,50;w1440,817,3716,50;w1440,849,3692,50;w1440,857,3655,50;w1440,863,3587,50;w1440,919,3544,50;w1440,984,3552,50;w1440,1053,3480,50;w1440,1101,3535,50;w1440,1065,3575,50;c6442,1;m2212;m2213;m2214;m2215;m2216;m2217;m2218
#l;w1440,1074,3635,50;w1440,1052,3684,50;w1440,1018,3683,50;w1440,979,3747,50;w1440,882,3749,50;w1440,844,3786,50;w1440,885,3875,50;w1440,851,3921,50;w1440,859,3985,50;w1440,928,4043,50;w1440,915,4116,50;w1440,884,4084,50;w1440,784,4080,50;w1440,812,4021,50;w1440,822,3950,50;w1440,816,3874,50;w1440,816,3808,50;w1440,817,3716,50;w1440,849,3692,50;w1440,857,3655,50;w1440,863,3587,50;w1440,919,3544,50;w1440,984,3552,50;w1440,1053,3480,50;w1440,1101,3535,50;w1440,1065,3575,50;x21,21450,
t6641;n2220;w1440,995,3358,;t6442;n2210;w1440,1026,3331,
w1440,1014,3346,;a216;n711
#WL36;w1440,994,3374,;f22;Z1456,;n710;H{0
#WL36;h;U6948;Z1456,;b1638;H}0
#W+;w1456,-213,-1065,80
w1456,-213,-1065,;t1063;a1064;n767
#W+;w1456,219,-1051,10
#LL36;w1456,278,-995,;t1064;a1065;n201
?PALADIN;w1456,254,-950,;r1866;n599;x{20,0,1
?PALADIN;#o;w1456,254,-950,;r1026;n599;x{22,0,1
w1456,25,-1253,;n588
?WARLOCK;w1456,26,-1197,;f77;n604;Z1456,1
?!WARLOCK;w1456,26,-1197,;f23;n604;Z1456,1
?WARLOCK;#o;w1440,994,3374,;f77;n710;Z1440,1
?!WARLOCK;#o;w1440,994,3374,;f23;n710;Z1440,1
?WARLOCK;w1413,-1899,-2392,;t1511;a1515;n606
?WARLOCK;w1413,-1766,-1622,;t1515;a1512;n2221
?WARLOCK;w1413,-1881,-2384,;f23;n644;Z1413,1
?WARLOCK;w1454,-4357,1850,;t1512;a1513;n2191
?WARLOCK;#W+;U6626
?WARLOCK;w1454,-4377,1805,;c1513,1;m2222;U6626
?WARLOCK;w1454,-4357,1850,;t1513;n2191
?WARLOCK;w1454,-4363,1835,;r6202;n387;x{22,0,1
?WARLOCK;#o;w1454,-4363,1835,;r6223;n387;x{24,0,1
?ROGUE;#W+;w1454,-4321,1751,;o2207,1,;n1824
?ROGUE;w1454,-4284,1771,;r921;r8676;r1943;r1856;r1725;r1785;a2460;n2152
?ROGUE;w1454,-4284,1771,;c2460,1;n2152
?ROGUE;w1454,-4284,1771,;t2460;a2458;n2152
?ROGUE;w1454,-4271,1811,;o2928,40,2479;o3371,40,2479;o5140,20,2479;n942
?PRIEST/WARLOCK;#o;w1454,-4300,1821,;o5210,1,1507;M{0.5808;e;e;n727
?MAGE;w1454,-4219,1474,;r2138;n793;x{22,0,1
?MAGE;#o;w1454,-4219,1474,;r2121;n793;x{24,0,1
?MAGE;w1454,-4223,1475,;r3567;n998
?Troll PRIEST;w1454,-4180,1453,;t5642;R;n378
?Scourge PRIEST;w1454,-4180,1453,;r8103;n378;x{22,0,1
?Scourge PRIEST;#o;w1454,-4180,1453,;r3747;n378;x{24,0,1
?ROGUE/DRUID;#WL37;w1454,-4048,1698,80;w1454,-3900,1681,30;w1454,-3933,1708,50;Z1413,
?ROGUE/DRUID;#WL37;w1413,-3217,1107,120
?DRUID;w1413,-3120,1050,;o15883,1,31
?ROGUE;#W+;w1413,-3021,1215,;U8051;n2223
?ROGUE;w1413,-2995,1237,;t2458;a2478;n2223
?ROGUE/DRUID;#o;#LL37
?ROGUE;w1413,-2930,1209,;c2478,5;m2224
?ROGUE;#LL38;w1413,-2922,1225,;c2478,1;m2225;c2478,3;m2226;c2478,2;m2227
?ROGUE;w1413,-2927,1236,;c2478,4;m2228
?ROGUE;w1413,-2927,1236,;c2478,6
?ROGUE/DRUID;#W+;k
?ROGUE/DRUID;w1413,-2596,-437,;f23;Z1454,;n650
?ROGUE;w1454,-4284,1771,;t2478;a2479;n2152
?ROGUE;w1454,-4271,1811,;o2928,20,2479;o3371,20,2479;n942
?SHAMAN;w1454,-4225,1933,;r8498;n796;x{22,0,1
?SHAMAN;#o;w1454,-4225,1933,;r905;n796;x{24,0,1
?Troll WARRIOR/Scourge WARRIOR/Tauren WARRIOR/Scourge PALADIN;w1454,-4824,2091,;r197;r2567<!PALADIN;n800
?Orc WARRIOR;w1454,-4824,2091,;r2567;n800
?WARRIOR;w1454,-4801,1981,;r6192;n798;x{22,0,1
?WARRIOR;#o;w1454,-4801,1981,;r5308;n798;x{24,0,1
?HUNTER;w1454,-4607,2101,;r14323;n383;x{22,0,1
?HUNTER;#o;w1454,-4607,2101,;r14262;n383;x{24,0,1
?HUNTER;w1454,-4611,2135,;r24558;n799;x{24,0,1
?skip;w1454,-4747,2036,;a2841;n802
w1454,-4740,2037,;qn2842;n1696
w1454,-4740,2037,;a2842;n1696
?ROGUE;w1454,-4356,1521,;o3137,1,6544;n1022
?ROGUE;i6452,1;U6452
#o;#LL39
#o;X6421
#o;X4021
#o;X6481
#o;X6284
#o;X6641
#o;X6563
#o;X97003
z1411;Z1420,;Z1458,;Z1421,;Z1424,]] },
    { "D", "01-09 Zephras Isle", 1, 9, "09-13 Zephras Isle", "", [[
=1,1,307]] },
    { "D", "09-13 Zephras Isle", 9, 13, "12-14 Silverpine Forest<!HUNTER;12-16 The Barrens<HUNTER", "", [[
=2,1,243]] },
    { "D", "01-06 Durotar", 1, 6, "06-10 Durotar", "", [[
=71,1,120]] },
    { "D", "06-10 Durotar", 6, 10, "10-12 Durotar", "", [[
=72,1,240]] },
    { "D", "10-12 Durotar", 10, 12, "10-12 Tirisfal (Orc/Troll)<!HUNTER !SHAMAN !Tauren !Skyborne;12-16 The Barrens<Orc HUNTER/Troll HUNTER/Orc SHAMAN/Troll SHAMAN", "", [[
=73,1,86]] },
    { "D", "10-12 Tirisfal (Orc/Troll)", 10, 12, "12-14 Silverpine Forest<!HUNTER !SHAMAN !Tauren !Skyborne !Scourge", "", [[
=74,1,66]] },
    { "D", "01-06 Tirisfal Glades", 1, 6, "06-12 Tirisfal Glades", "", [[
=75,1,74]] },
    { "D", "06-12 Tirisfal Glades", 6, 12, "12-14 Silverpine Forest;12-17 The Barrens", "", [[
=76,1,338]] },
    { "D", "12-14 Silverpine Forest", 12, 14, "12-16 The Barrens", "", [[
=77,1,140]] },
    { "D", "01-06 Mulgore", 1, 6, "06-12 Mulgore;06-13 Mulgore", "", [[
=78,1,65]] },
    { "D", "06-12 Mulgore", 6, 12, "12-16 The Barrens", "", [[
=79,1,261]] },
    { "D", "12-16 The Barrens", 12, 16, "16-17 Ragefire Chasm", "", [[
=80,1,9
?!Tauren;#WL1;w1413,-2517,-591,;k
?!Tauren;#WL1;s380;x{15,0,1
=80,13,30
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2608,-475,;a867;n2096
=80,44,116
#l;w1413,-1595,30,0;w1413,-1595,30,50;w1413,-1562,-30,50;w1413,-1483,67,50;w1413,-1532,181,50;w1413,-1463,215,50;c903,1;c821,1;m2130;qd819
#o;#l;w1413,-1595,30,0;w1413,-1595,30,50;w1413,-1562,-30,50;w1413,-1483,67,50;w1413,-1532,181,50;w1413,-1463,215,50;c903,1;m2130;qa819
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#l;w1413,-1617,612,0;w1413,-1583,323,60;w1413,-1514,381,60;w1413,-1527,477,60;w1413,-1555,546,60;w1413,-1553,616,60;w1413,-1617,612,60;c867,1;m2131;m2132
#o;#LL23
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#o;#WL24;c821,2;m2106;m2107;m2133;qd819
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1812,790,;a95494;a95507;n2134
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1815,787,;V;n2134;qa95494,95507
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#W+;c95507,1
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#l;w1413,-1848,487,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95494,1;c821,1;m2135;qd819
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#o;#l;w1413,-1848,487,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95494,1;m2135;qa819
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#l;w1413,-1961,654,0;w1413,-1848,487,50;w1413,-1938,480,50;w1413,-1983,580,50;w1413,-1961,654,50;w1413,-1872,654,50;w1413,-1730,592,50;c95507,1
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1813,790,;t95494;t95507;a95495;n2134;qc95494
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#W+;w1413,-1778,684,25;w1413,-1742,721,25;w1413,-1644,786,25;w1413,-1605,818,20
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1635,839,;t95495;a95621;n2136;qd95494
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1612,549,;c95621,1;m2137;qd95494
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#W+;w1413,-1737,650,25;w1413,-1742,721,25;w1413,-1644,786,25;w1413,-1605,818,20
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1636,839,;t95621;a95508;n2136;qd95494
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1629,836,;c95508,1;m2138;qd95494
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-1635,839,;t95508;n2136;qd95494
#WL25;h;H}0;U6948;b380;S380,0
#LL26;w1413,-2645,-407,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648;qa901,881
w1413,-2639,-436,;t869;a3281;n2099;qc869
#o;w1413,-2639,-436,;a3281;n2099;qd869
w1413,-2590,-425,;t848;n2097;qc848
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2608,-475,;t867;n2096
=80,248,2
#LL25;w1413,-2671,-483,;t903;a881;n2095
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#WL27;c869,1;m2104;m2105
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-3031,462,;c881,1;m2156;U10327
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#o;w1413,-2670,-482,;X881;i5100,{1
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2671,-483,;a881;n2095;i5100,{1
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-3031,462,;c881,1;m2156;U10327
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#LL24;w1413,-2687,825,;t894;a900
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2687,842,;c900,1
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2676,842,;c900,3
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2680,831,;c900,2
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2687,825,;t900;a901
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-2732,910,;c901,1;m2139
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#LL27;w1413,-2687,825,;t901;a902
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#l;w1413,-2879,781,0;w1413,-2879,781,90;w1413,-2910,484,90;w1413,-2666,720,90;w1413,-2965,1009,90;c869,1;m2104;m2105;m2141
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#o;w1413,-3102,1106,;x16,0,
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#LL28;w1413,-3104,1109,;a858;n2142
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#W+;m2143;m2144
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-3104,1040,20;w1413,-3086,1056,12;w1413,-3064,1050,12;w1413,-3057,1039,12;w1413,-3065,1034,12;w1413,-3086,1056,;c858,1;m2145;qo858
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-3104,1109,;t858;a863;a1;n2142;qc858
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#o;w1413,-3104,1109,;a863;a1;n2142;qd858
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#LL29;w1413,-3031,1088,30;w1413,-3002,1131,;c863,1;m2146;m2147;m2148;qo863
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#o;#W+;c821,2;m2106;m2107;m2133;qd819
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#l;#LL30;w1413,-3610,1313,0;w1413,-3605,1308,40;w1413,-3564,1367,40;w1413,-3622,1385,40;w1413,-3674,1375,40;w1413,-3654,1306,40;w1413,-3645,1250,40;w1413,-3603,1237,40;w1413,-3576,1271,40;w1413,-3610,1313,40;c896,1;m2149;m2150
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1413,-3610,1313,0;w1413,-3605,1308,40;w1413,-3564,1367,40;w1413,-3622,1385,40;w1413,-3674,1375,40;w1413,-3654,1306,40;w1413,-3645,1250,40;w1413,-3603,1237,40;w1413,-3576,1271,40;w1413,-3610,1313,40;o814,5,103;DDM
?skip;w1413,-3506,1358,;w1454,-4242,1637,30;Z1454,]] },
    { "D", "16-17 Ragefire Chasm", 16, 17, "17-18 Ruins of Lordaeron", "", [[
#s;#WL1;s2437
#o;#WL1;a5725
#o;#WL1;a5722;a5723
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#WL1;w1414,-3839,1645,;z1454
?!Tauren !HUNTER !SHAMAN/Skyborne;#WL1;w1413,-2596,-437,;f23;Z1454,;n650
=80,202,2
?!Tauren !HUNTER !SHAMAN/Skyborne;#WL1;i814,5;DDM
=80,204,6
?Orc/Troll;w1454,-4313,1676,;a6386;n587;qd6385
?Tauren;w1454,-4314,1676,;p23;n587;qa4921
=80,212,5
?Troll HUNTER/Orc HUNTER/PRIEST/WARLOCK;w1454,-4824,2091,;r227;n800;M{0.100
=80,218,4
?HUNTER;#o;#WL2;U3026;i3026,1;e;e
?WARRIOR;#o;w1454,-4819,2099,;o926,1,3281;M{1.021;e;e;n1802;r227
?WARRIOR;#o;#WL2;U926;i926,1;e;e
?WARRIOR;#o;#WL2;U926;i926,1;e;e;x{20,0,1
=80,226,2
w1454,-4126,1920,;a5726;n163
#W+;w1454,-4367,1405,50;z1411
#WL3;c5726,1;m1795;m1822
#LL3;w1411,-4701,1456,;o4903,1,832;a832;U4903;m1823;qo5726
#l;w1411,-4806,1496,0;w1411,-4856,1499,15;w1411,-4833,1495,15;w1411,-4806,1496,15;w1411,-4784,1536,15;w1411,-4751,1532,15;w1411,-4734,1506,15;w1411,-4693,1520,15;w1411,-4680,1501,15;w1411,-4684,1466,15;w1411,-4806,1496,15;c5726,1;m1795;m1822
#W+;w1454,-4367,1405,50;z1454
w1454,-4126,1920,;t5726;a5727;n163
=80,229,12
w1454,-4376,1802,;a5761;n166
w1454,-4375,1801,;t832;n166;qo832
w1454,-4376,1802,;c5727,1;n166
#LL4;w1454,-4126,1920,;t5727;a5728;n163
#LL1;w1454,-4421,1816,;s2437
#o;#W+;c5723,1;m167;c5723,2;m168;qo5723
t5722;a5724;n169;qo5722
#o;a5724;n169;qd5722
#LL5;c5723,1;m167;c5723,2;m168;qo5723
#o;#WL6;#QL5;c5725,1;c5725,2;m170;m171;qo5725
c5761,1;m172;qo5761
#LL6;c5728,1;m173;c5728,2;m174;qo5728
c5725,1;c5725,2;m170;m171;qo5725
w1454,-4376,1802,;t5761;n166;qc5761
w1454,-4126,1920,;t5728;a5729;n163;qc5728
w1454,-4126,1920,;a5729;n163;qd5728
w1454,-4376,1802,;t5729;a5730;n166;qd5728
w1454,-4126,1920,;t5730;n163;qd5728]] },
    { "D", "17-18 Ruins of Lordaeron", 17, 18, "18-21 The Barrens", "", [[
#s;#WL1;s16611
#W+;z1411;Z1420,;Z1458,;Z1421,
w1411,-4649,1322,40;z1420;Z1458,;Z1421,
=3,4,3
w1420,85,2024,;a92422;n175
#WL2;a92401
#WL2;w1420,241,1878,;z1458
#WL2;w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15;w1458,266,1567,20
w1458,278,1604,;t441;a530;n532;qd440
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;w1458,266,1567,;p11;n161
w1458,344,1424,50;w1458,373,1362,50;w1458,428,1418,;a95216;n176
w1458,415,1390,50;w1458,374,1362,50;w1458,341,1435,50;w1458,369,1468,50;w1458,428,1414,50;w1458,438,1353,50;w1458,396,1309,50;w1458,316,1305,;a92421;n177
#LL2;qc5725;w1458,334,1262,;t5725;n2380
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;qa92401;qn92401;Z1458,1;Z1421,;w1458,420,1628,50;w1458,429,1597,10;w1458,439,1626,10;w1458,477,1632,10;w1458,482,1661,10;w1458,539,1665,15;w1458,610,1684,35;w1458,663,1600,35;w1420,724,1683,50;z1420
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;qa92401;qn92401;Z1421,;w1420,629,1553,50;w1421,1205,1290,;z1421
?Tauren/HUNTER/Orc SHAMAN/Troll SHAMAN;#WL3;qa92401;qn92401;S228,0;w1421,1205,1290,50;w1421,1360,864,50;w1421,1360,741,50;w1421,1365,607,100;w1421,1539,511,;s228
?!Tauren !HUNTER !SHAMAN/Skyborne;#WL3;qa92401;qn92401;S228,0;w1458,266,1567,;F194;n161
#LL3;w1421,1580,462,;a92401;n178
#W+;Z1421,1;w1421,1534,474,;f11;n179;Z1458,
#LL1;w1458,188,1804,;s16611
#WL4;qo92421;c92421,1;m180;m181;m182;m183
#WL5;qa95204;qn95204;o275521,1,95204;a95204;U275521
qo95216;c95216,1;m184
qa97288;qn97288;o280438,1,97288;a97288;U280438;m185
#LL4;qo92422;c92422,1;m186;n187
qo92401;c92401,1;n187
#LL5;qo92421;c92421,1;m180;m181;m182;m183
qa95204;qn95204;o275521,1,95204;a95204;U275521
w1458,188,1804,;z1458
qc92422;w1420,85,2024,;t92422;n175
w1420,241,1878,;z1458
w1458,239,1750,35;w1458,256,1725,35;w1458,241,1707,10;w1458,241,1660,10;w1458,257,1623,10;w1458,245,1599,15;w1458,266,1567,20
w1458,242,1633,;o281246,1,97291;n188
qo95204;w1458,172,1668,;t95204;n189
w1458,152,1550,;o8923,1,97291;n190
qc95216;w1458,344,1424,15;w1458,373,1362,15;w1458,428,1418,;t95216;n176
qo97288;w1458,405,1434,;t97288;a97289;n191
#o;qd97288;w1458,405,1434,;a97289;n191
qo97289;w1458,433,1483,;t97289;a97290;n192
#o;qd97289;w1458,433,1483,;a97290;n192
qo97290;w1458,405,1434,;t97290;a97291;n191
#o;qd97290;w1458,405,1434,;a97291;n191
w1458,358,1529,;a1013;n222
w1458,357,1564,;o281300,1,97291;n193
qo97291;w1458,405,1434,;t97291;a97292;n191
#o;qd97291;w1458,405,1434,;a97292;n191
qo97292;w1458,444,1422,10;w1458,455,1442,10;w1458,439,1469,;U281327;c97292,1
qc97292;w1458,405,1434,;t97292;n191
qc92421;w1458,377,1462,15;w1458,432,1408,10;w1458,429,1340,10;w1458,369,1305,10;w1458,316,1305,;t92421;n177
?ROGUE;#o;#WL6;qc92401;Z1458,1;w1458,266,1567,;F194;n161
?ROGUE;#o;#LL6;qc92401;w1421,1580,462,;t92401;n178]] },
    { "D", "18-21 The Barrens", 18, 21, "21-22 Wailing Caverns", "", [[
#WL1;h;U6948;b380;Z1413,
#LL1;w1413,-2645,-407,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648;qa3281,865,905
?Orc/Troll;w1413,-2709,-404,;t6386;n2102;qo6386
?!Tauren !HUNTER !SHAMAN/Skyborne;#WL2;c869,1;m2104;m2105
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-3031,462,;c881,1;m2156;U10327
?!Tauren !HUNTER !SHAMAN/Skyborne;#o;w1413,-2670,-482,;X881;i5100,{1
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-2671,-483,;a881;n2095;i5100,{1
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-3031,462,;c881,1;m2156;U10327
?!Tauren !HUNTER !SHAMAN/Skyborne;#LL3;w1413,-2687,825,;t894;a900
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-2687,842,;c900,1
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-2676,842,;c900,3
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-2680,831,;c900,2
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-2687,825,;t900;a901
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-2732,910,;c901,1;m2139
?!Tauren !HUNTER !SHAMAN/Skyborne;#LL4;w1413,-2687,825,;t901;a902
?!Tauren !HUNTER !SHAMAN/Skyborne;#LL2;w1413,-3104,1109,;a858;n2142
?!Tauren !HUNTER !SHAMAN/Skyborne;#W+;m2143;m2144
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-3104,1040,20;w1413,-3086,1056,12;w1413,-3064,1050,12;w1413,-3057,1039,12;w1413,-3065,1034,12;w1413,-3086,1056,;c858,1;m2145;qo858
?!Tauren !HUNTER !SHAMAN/Skyborne;w1413,-3104,1109,;t858;a863;a1;n2142;qc858
?!Tauren !HUNTER !SHAMAN/Skyborne;#o;w1413,-3104,1109,;a863;a1;n2142;qd858
?!Tauren !HUNTER !SHAMAN/Skyborne;#LL5;w1413,-3031,1088,30;w1413,-3002,1131,;c863,1;m2146;m2147;m2148;qo863
?!Tauren !HUNTER !SHAMAN/Skyborne;#l;w1413,-2879,781,0;w1413,-2879,781,90;w1413,-2910,484,90;w1413,-2666,720,90;w1413,-2965,1009,90;c869,1;m2104;m2105;m2141
?!Tauren !HUNTER !SHAMAN/Skyborne;#o;#WL1;h;U6948;b380;Z1413,;H}0
?!Tauren !HUNTER !SHAMAN/Skyborne;#WL6;s380;H{0
w1413,-2639,-436,;t869;a3281;n2099
w1413,-2671,-483,;t881;a905;n2095
?HUNTER;w1413,-2613,-411,;o2515,1800,888<HUNTER;n2125
#WL7;w1413,-2596,-437,;f80;n650;S392,0
?ROGUE;w1413,-3768,-843,;t2382;a2381;n2117
?ROGUE;w1413,-3773,-841,;o7970,1,888;o5060,1,888
t902;t863;n220;w1413,-3759,-902,;t896;n781;w1413,-3797,-985,;qc896;qc863
#o;t902;n220;w1413,-3759,-902,;t896;n781;w1413,-3797,-985,;qc896
#o;w1413,-3759,-902,;t863;n220;qc863
#LL7;w1413,-3697,-929,;a865;n197
?skip;w1413,-3665,-1050,;V;o1205,10,888<MAGE/WARLOCK/PRIEST/SHAMAN/DRUID;n200
?ROGUE;#W+;w1413,-3968,-1458,
?ROGUE;w1413,-3959,-1458,;c2381,1;U7970;m2157
#LL8;w1413,-3820,-1715,;c888,2
w1413,-3724,-1741,;c888,1
#o;#WL9;c821,2;m2106;m2107;m2133;qd819
#o;#WL9;c865,1;o5165,3,905;m2141
w1413,-3193,-1920,60;w1413,-3258,-2027,;c3281,1
#o;#WL9;c855,1;m2158;m2159;m2160;qo851
#o;#WL10;c848,1
#LL9;w1413,-3012,-1276,;c877,1
#o;#l;#W+;w1413,-3031,-1481,50;w1413,-3128,-1320,50;w1413,-3154,-1172,50;w1413,-2996,-1183,50;w1413,-2949,-1147,50;w1413,-2789,-1108,50;w1413,-2747,-1410,50;w1413,-2880,-1550,50;c855,1;m2158;m2159;m2160;qo851
#LL10;w1413,-2743,-1208,;c851,1;m2161;qo851
#l;w1413,-3023,-1235,0;w1413,-3023,-1235,30;w1413,-3000,-1208,30;w1413,-2960,-1197,30;w1413,-2953,-1241,30;w1413,-2978,-1304,30;w1413,-3029,-1324,30;w1413,-3067,-1312,30;w1413,-3060,-1264,30;c848,1
#o;#WL11;c821,2;m2106;m2107;m2133;qd819
w1413,-2707,-1502,;c905,1;o5165,3,905;m2141
w1413,-2692,-1534,;c905,3;o5165,3,905;m2141
#LL12;w1413,-2648,-1527,;c905,2;o5165,3,905;m2141
#o;#W+;c865,1;m2141
#LL13;w1413,-2376,-1787,;c4921,1;n2162
#o;#WL14;c821,3;m2163;qd819
#LL11;#WL14;w1413,-1951,-1956,0;w1413,-2031,-1703,0;w1413,-2183,-1858,0;w1413,-2454,-1991,0;o5099,1,883;a883;U5099;m2164;x{18,0,1
#LL14;#W+;w1413,-1960,-2334,120;S378,0
#LL15;#QL14;w1413,-1996,-2376,;B609;n610;b378;qa1093
w1413,-1922,-2383,;t883;n607;qo883
w1413,-1891,-2392,;a878;n605
#WL16;w1413,-1881,-2384,;p77<!Tauren;f25;n644;Z1413,1;S380,0
w1413,-2590,-425,;t848;n2097;qc848
#LL16;t4921;a95774;n2154;w1413,-2641,-521,;t877;a880;n195;w1413,-2673,-545,;t905;a3261;n2095;w1413,-2671,-483,;t3281;n2099;w1413,-2639,-436,
#o;#WL17;i5165,1
?HUNTER;w1413,-2556,-352,;o11362,1,896;o2515,2200,896;n2103
?DRUID;#WL18;Z1450,
?DRUID;w1450,-2594,7867,;r1430;n684;x{18,0,1;H}0
?DRUID;#LL18;w1450,-2594,7867,;r768;n684;x{20,0,1;H}0
#WL19;h;U6948;b378;S378,0;H}0
#WL19;w1413,-2596,-437,;f77;S378,0;n650;H{0
w1413,-1996,-2376,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n610;qo3261
#LL19;w1413,-1922,-2383,;t3261;a882;n607
#WL20;c95774,1;m2181
#WL21;c821,3;m2163;qd819
#WL21;c878,1;m2182;c878,2;m2183;c878,3;m2184;c899,1;m2182;m2183;m2184
#l;#LL20;w1413,-1951,-1956,0;w1413,-2031,-1703,0;w1413,-2183,-1858,0;w1413,-2454,-1991,0;w1413,-1951,-1956,80;w1413,-2031,-1703,80;w1413,-2183,-1858,80;w1413,-2454,-1991,80;o5099,1,883;a883;U5099;m2164
#l;#LL21;w1413,-2241,-1988,0;w1413,-2241,-1988,50;w1413,-2346,-1789,50;w1413,-2458,-1824,50;w1413,-2381,-2061,50;c95774,1;m2181
=81,52,2
?WARLOCK;#l;w1413,-2516,-2076,60;w1413,-2519,-2126,60;w1413,-2518,-2224,60;w1413,-2486,-2254,60;w1413,-2494,-2282,60;w1413,-2532,-2272,60;w1413,-2571,-2295,60;w1413,-2620,-2285,60;w1413,-2625,-2245,60;w1413,-2756,-2082,60;w1413,-2814,-2054,60;w1413,-2812,-2004,60;w1413,-2783,-1949,60;w1413,-2748,-1889,60;w1413,-2709,-1914,60;w1413,-2706,-1949,60;w1413,-2688,-1973,60;w1413,-2679,-2016,60;w1413,-2585,-2051,60;x19,9500,
=81,55,6
#W+;o10338,1,;m2185
#LL22;w1413,-3428,-437,;U10338;c882,1;m2187
#WL23;s392
=81,66,2
#LL23;w1413,-3729,-835,;t888;n941
w1413,-3720,-920,;a92706;G<ROGUE/WARRIOR
w1413,-3697,-929,;t865;a1491;n197
=81,72,3
?WARRIOR;#o;#WL24;U4800;i4800,1;e;qd865
?ROGUE/HUNTER/WARRIOR/SHAMAN/DRUID;#o;#WL24;U4794;i4794,1;e;qd865;x{20,0,1
=81,77,2
w1413,-3770,-929,;a959;n198
#LL24;#WL25;w1413,-3770,-898,;f25;n653;S380,0
?HUNTER;w1413,-2596,-473,;a6541;n645
#LL25;t899;t95774;n2154;w1413,-2641,-521,;t880;a1489;a3301;n195;w1413,-2673,-545,
#o;#WL26;i5085,1
w1413,-2645,-407,;B647;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648;DDM
w1413,-2555,-387,;a868;n646
=81,89,6
#WL27;s1581;DDM
#WL28;f23;Z1454,;n650;DDM
?SHAMAN;w1454,-4225,1933,;r8052;n796;x{18,0,1;DDM
?SHAMAN;#o;w1454,-4225,1933,;r2645;n796;x{20,0,1;DDM
?HUNTER;w1454,-4607,2101,;r14318;n383;x{18,0,1;DDM
?HUNTER;#o;w1454,-4607,2101,;r14290;n383;x{20,0,1;DDM
?HUNTER;w1454,-4611,2135,;r5118;n799;x{20,0,1;DDM
?WARRIOR;w1454,-4801,1981,;r8198;n798;x{18,0,1;DDM
?WARRIOR;#o;w1454,-4801,1981,;r845;n798;x{20,0,1;DDM
?ROGUE;w1454,-4296,1763,;r1943;n725;x{20,0,1;DDM
?WARLOCK;w1454,-4354,1844,;r1014;n2381;x{18,0,1;DDM
?WARLOCK;#o;w1454,-4354,1844,;r706;n2381;x{20,0,1;DDM
?MAGE;w1454,-4219,1474,;r3140;n793;x{18,0,1;DDM
?MAGE;#o;w1454,-4219,1474,;r1953;n793;x{20,0,1;DDM
?PRIEST;w1454,-4180,1453,;r970;n378;x{18,0,1;DDM
?PRIEST;#o;w1454,-4180,1453,;r14914;n378;x{20,0,1;DDM
w1454,-4460,1685,;o814,5,103;n251;DDM
#W+;z1411;Z1411,;DDM
#LL28;w1411,-4649,1322,40;z1434;Z1434,;DDM
w1434,274,-12407,40;w1434,492,-12499,40;w1434,760,-12495,60;w1434,1005,-12317,60;w1434,1179,-12167,60;w1434,1360,-11979,60;w1436,1579,-11700,60;w1436,1718,-11480,40;w1436,1966,-11407,200;DDM
#W+;w1436,1966,-11407,40;DDM
w1436,1966,-11407,;a103;n2382;i814,5;DDM
w1436,1966,-11407,;t103;i814,5;n2382;DDM
w1436,1966,-11407,;a104;n2382;DDM
w1436,1812,-11358,;c104,1;m2383;DDM
w1436,1966,-11407,;t104;n2382;DDM
#o;X103;DDM
#LL27;w1415,1596,-11769,8;w1415,1596,-11781,8;w1415,1607,-11797,8;w1415,1582,-11799,8;w1415,1596,-11814,15;w1415,1631,-11846,15;w1415,1649,-11898,15;w1415,1660,-11919,15;w1415,1698,-11891,15;w1415,1744,-11882,;z291;DDM
h;z1413;U6948;DDM
#o;w1413,-2645,-407,;V<!ROGUE !WARRIOR;V<ROGUE/WARRIOR;n648;S380,1;DDM
?WARLOCK;#WL29;w1454,-4314,1676,;f25;Z1454,1;n587
?WARLOCK;#LL29;w1413,-2639,-436,;t1509;a1510;n2099
w1413,-2590,-425,;a853;n2097;qd848;qa853
#s;#WL30;qo853
#WL31;w1413,-2596,-437,;f77;n650
w1413,-2516,-2076,;o5075,1,5052;m2182;m2183;m2184
#LL31;w1413,-1891,-2392,;t878;a5052;t5052;n605
#WL26;w1413,-1891,-2392,0;n605
w1413,-1922,-2383,;t882;a907;t883;n607;qo883
#LL26;w1413,-1922,-2383,;t882;a907;n607
#WL32;c907,1;m2194;m2163
#WL33;w1413,-1900,-2624,0;w1413,-2016,-2650,0;w1413,-2400,-2398,0;w1413,-2364,-2537,0;o5102,1,884;a884;U5102;m611
#LL32;w1413,-2075,-3381,;a79007
#l;#LL33;w1413,-1868,-2498,0;w1413,-1868,-2498,60;w1413,-1861,-2562,60;w1413,-1843,-2619,60;w1413,-1888,-2651,60;w1413,-2005,-2684,60;w1413,-2134,-2591,60;w1413,-2182,-2480,60;w1413,-2233,-2478,60;w1413,-2274,-2457,60;w1413,-2357,-2514,60;w1413,-2429,-2518,60;w1413,-2406,-2424,60;w1413,-2364,-2396,60;w1413,-2253,-2346,60;c907,1;m2194;m2163
w1413,-1922,-2383,;t884;t907;a913;n607;qo884
#LL34;w1413,-1922,-2383,;t907;a913;n607
=81,122,3
#LL35;w1413,-1922,-2383,;t913;a874;a6382<HUNTER;n607
=81,126,3
?!Tauren !Skyborne;#WL36;w1456,185,-1309,;z1456
?Tauren/Skyborne;#WL36;w1413,-1881,-2384,;f22;n644;Z1456,
=81,131,8
w1456,38,-1300,;B237;n238;b1638;qa6442;D!WC
?HUNTER;#WL37;w1456,-123,-1394,60
?HUNTER;w1456,-100,-1455,;r5118;n591;x{20,0,1
?HUNTER;#o;#LL37;w1456,-100,-1455,;r5118;n591;x{22,0,1
=81,143,4
#s;#WL36;w1456,219,-1028,;a264;n2199
w1456,278,-995,;t853;a962;n201;qo853
#o;#LL30;w1456,278,-995,;a962;n201
=81,149,5
#o;#LL36
=81,155,2
?SHAMAN;w1456,254,-992,;a1529;n2384;qa1530;qn1528,2985,2986
=81,157,2
#WL38;w1456,-213,-1065,80
w1456,-218,-1056,;t5724;t5723;n134;qo5724;qc5723
#o;w1456,-218,-1056,;t5724;n134;qo5724
#o;#LL39;w1456,-218,-1056,;t5723;n134;qc5723
w1456,-304,-1049,;t1489;a1490;n202
w1456,-273,-1070,;t1490;a914;n203
#LL38;w1456,-273,-1070,;t1490;n203
=81,162,20
?ROGUE;#o;#WL40;U923;i923,1;e;e;x{21,0,1
?WARRIOR;#o;w1456,-39,-1255,;o928,1,493;M{0.9860;n2204;e;e
?WARRIOR;#o;#WL40;U928;i928,1;e;e;x{20,0,1
?SHAMAN;#o;w1456,-39,-1255,;o928,1,493;M{0.9860;n2204;e;e
?SHAMAN;#o;#WL40;U928;i928,1;e;e;x{21,0,1
?HUNTER;#o;w1456,26,-1168,;o3027,1,493;M{0.5643;e;e;n596
?HUNTER;#o;#WL40;U3027;i3027,1;e;e;x{20,0,1
?HUNTER;w1456,26,-1168,;o2515,1600,493<HUNTER;n596
#W+;w1456,26,-1197,;f25;n604;Z1413,
w1413,-1973,-307,;t851;a852;t855;n2126;qc855
#LL41;w1413,-1973,-307,;t851;a852;n2126
?WARLOCK;#LL42;#WL43;z1442;Z1442,
?WARLOCK;#WL43;w1442,-786,-295,60;w1442,-666,-281,40;w1442,-523,-294,40
?WARLOCK;#LL43;w1442,-331,-181,;t1510;a1511;n2207]] },
    { "D", "21-22 Wailing Caverns", 21, 22, "22-24 Hillsbrad", "", [[
#s;#WL1;w1414,-2216,-742,30
?WARLOCK;#WL1;z1413
#WL1;s387;qd851
#l;#LL2;w1413,-2002,-966,0;w1413,-2002,-966,50;w1413,-2022,-945,50;w1413,-2016,-915,50;w1413,-2033,-895,50;w1413,-2031,-881,50;w1413,-2053,-877,50;w1413,-2058,-879,50;w1413,-2067,-878,50;w1413,-2085,-899,50;w1413,-2097,-908,50;w1413,-2102,-950,50;w1413,-2114,-981,50;w1413,-2167,-1021,50;w1413,-2187,-1041,50;w1413,-2261,-1061,50;w1413,-2282,-1062,50;w1413,-2302,-1057,50;w1413,-2296,-1087,50;w1413,-2300,-1125,50;w1413,-2268,-1145,50;w1413,-2247,-1145,50;w1413,-2227,-1166,50;w1413,-2189,-1180,50;w1413,-2174,-1199,50;w1413,-2162,-1201,50;w1413,-2125,-1228,50;w1413,-2095,-1220,50;w1413,-2066,-1209,50;w1413,-2041,-1168,50;w1413,-2024,-1179,50;w1413,-2048,-1156,50;w1413,-2047,-1136,50;w1413,-2009,-1128,50;w1413,-2002,-966,50;c852,1;m2165;qd851
#W+;w1413,-2135,-764,0;w1413,-2135,-764,30;w1413,-2123,-735,20;w1414,-2062,-782,20;w1414,-2029,-828,10;w1414,-2021,-816,10
a1486;n204;w1414,-2036,-796,;a1487;n205;w1414,-2040,-801,
#WL1;qo962,1486
#o;#WL1;c962,1;qo962
#WL1;c962,1;qo962
#WL1;c1486,1;qo1486
#WL1;c1491,1;qo1491
#l;#LL3;w1414,-2058,-750,0;w1414,-2003,-659,0;w1414,-2073,-698,0;w1414,-2124,-730,0;w1414,-2058,-750,30;w1414,-2003,-659,30;w1414,-2073,-698,30;w1414,-2124,-730,30;c959,1;m206;qo959
#LL1;w1414,-2029,-637,20;w1414,-2051,-585,20;w1414,-2169,-607,30;w1414,-2216,-742,30
#o;#WL4;c962,1;qo962
#o;#WL4;c962,1;qo962
#o;#WL4;c1491,1;qo1491
#WL4;c1487,1;m207;c1487,2;m208;c1487,3;m209;c1487,4;m210;c1486,1;qo1487
#LL5;c914,1;m211;c914,2;m212;c914,3;m213;c914,4;m214;qo914
#W+;#QL5;n215
#LL4;o10441,1,;a6981;U10441;m216
#o;#WL6;c1491,1;qo1491
#o;#WL7;c962,1;qo962
#o;#WL7;c962,1;qo962
#o;c1487,1;m207;c1487,2;m208;c1487,3;m209;c1487,4;m210;c1486,1;qo1487;qo1486
c1487,1;m207;c1487,2;m208;c1487,3;m209;c1487,4;m210;qo1487
#LL6;c1486,1;m207;m208;m209;m210;qo1486
#LL7;c1491,1;m217;m218;m219;qo1491
#o;c962,1;qo962
c962,1;qo962
#WL8;s380;S392,0
#WL9;qa97003
w1413,-2712,-350,;a97003;n2155
#W+;w1413,-3257,-113,15;w1413,-3217,-148,10;w1413,-3236,-178,10;w1413,-3260,-205,10;w1413,-3227,-238,10
#LL9;w1413,-3207,-220,;c97003,1;m2385;qo97003
#WL8;s392;S1699,1
#WL8;w1413,-2596,-437,;f80;n650;S392,0;S1699,0
w1413,-3697,-929,;t1491;a1221;n197;qc1491
#o;w1413,-3697,-929,;a1221;n197
w1413,-3770,-929,;t959;n198;qc959
#LL8;w1413,-3760,-902,;c6981,1;n220;qo6981
?SHAMAN;t1529;a1530;n782;w1413,-4048,-1345,;t874;a873;n651;w1413,-4048,-1351,;qo1529
?SHAMAN;#o;t1528;a1530;n782;w1413,-4048,-1345,;t874;a873;n651;w1413,-4048,-1351,;qo1528
?SHAMAN;#o;a1530;n782;w1413,-4048,-1345,;t874;a873;n651;w1413,-4048,-1351,;qd1529
?SHAMAN;#o;a1530;n782;w1413,-4048,-1345,;t874;a873;n651;w1413,-4048,-1351,;qd1528
?SHAMAN;#o;w1413,-4049,-1351,;t874;a873;n651;qo874
#o;w1413,-4049,-1351,;a873;n651;qd874
#l;w1413,-4032,-1538,0;w1413,-3937,-1789,0;w1413,-3822,-2005,0;w1413,-4042,-1447,50;w1413,-4032,-1538,50;w1413,-3937,-1789,50;w1413,-3822,-2005,50;c873,1;m652;qd874
w1413,-4049,-1351,;t873;n651;qc873
#WL10;w1413,-3770,-898,;f25;n653;S380,0
w1413,-2712,-350,;t97003;n2155;qc97003
=81,191,2
=81,194,2
#LL11;w1413,-1973,-307,;t4021;n2126;qc4021
w1413,-1973,-307,;t855;n2126;qc855
#o;#WL10;X855
#o;#WL10;X97003
#o;#WL10;X4021
#W+;w1413,-2493,-709,20;w1413,-2404,-721,20;w1413,-2357,-686,20;w1413,-2259,-602,50
w1413,-2259,-602,;t6981;a3369;n221;qo6981
w1413,-2259,-602,;a3369;n221;qd6981
t1486;n204;w1414,-2036,-796,;t1487;n205;w1414,-2040,-801,;qc1487;qc1486
#o;w1414,-2040,-801,;t1487;n205;qc1487
#o;#LL10;w1414,-2036,-796,;t1486;n204;qc1486
#WL12;h;b1638;Z1456,;U6948
w1456,-273,-1070,;t914;n203;qc914
w1456,-304,-1049,;t3369;n202;qo3369
#W+;w1456,219,-1051,10;qc962
#LL12;w1456,277,-996,;t962;n201;qc962
?PALADIN;#o;w1456,254,-950,;r1866;n599;x{20,0,1
?PALADIN;w1456,254,-950,;r1026;n599;x{22,0,1
#o;X1486
#o;X1487
#o;X1491
#o;X959
#o;X914
#o;X962
?WARLOCK/SHAMAN;w1456,26,-1197,;f77;n604;Z1413,
=81,283,2
?SHAMAN;#WL13;w1413,-1777,-3618,60
?SHAMAN;#LL13;w1413,-1777,-3618,;t1530;a1535;n622
?WARLOCK/SHAMAN;#W+;s378
?WARLOCK/SHAMAN;w1413,-1881,-2384,;f23;n644;Z1454,
?!WARLOCK;w1456,26,-1197,;f23;n604;Z1454,
=81,286,18
?ROGUE/DRUID;#WL14;w1454,-4048,1698,80;w1454,-3900,1681,30;w1454,-3933,1708,50;Z1413,
?ROGUE/DRUID;#WL14;w1413,-3217,1107,120
=81,306,3
?ROGUE/DRUID;#o;#LL14
?ROGUE;w1413,-2930,1209,;c2478,5;m2224
?ROGUE;#LL15;w1413,-2922,1225,;c2478,1;m2225;c2478,3;m2226;c2478,2;m2227
=81,312,15
=81,330,2
#o;#LL16]] },
  },
}
