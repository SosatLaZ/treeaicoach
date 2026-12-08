# ROUTE7 (5.5) — le trajet RestedXP devient le suivi de quêtes de TreeAI

Source étudiée : le paquet gratuit RestedXP Guides v4.11.33 (CC BY-NC-SA 4.0), lu seulement (jamais exécuté) :
`RXPGuides.lua`, `GuideLoader.lua`, `GuideWindow.lua`, `functions.lua`, `HSBatching.lua`, `LevelingTracker.lua`,
`Targeting.lua`, `ActiveItemFrame.lua`, `Talents.lua`, `Communications.lua`, `map.lua`, les guides `Guides/forever`.
Rien de leur code n'est repris : `tools/rxp_import.py` (convertisseur) et `Modules/Steps.lua` / `StepsView.lua`
(moteur, affichage) sont écrits pour TreeAI. Données : `wow_addon/TreeAI/Data/RouteH.lua`, `RouteA.lua`,
`RouteTalents.lua` (licence : `Data/RXP_LICENCE.txt`).

## Ce qui est repris (le comportement, réécrit)

| RestedXP | TreeAI |
|---|---|
| éléments `.accept .turnin .complete .goto .waypoint .fly .fp .hs .home .bindlocation .train .trainer .vendor .xp .collect .itemcount .zone .zoneskip .subzone .subzoneskip .isOnQuest/… .maxlevel .dungeon .deathskip .abandon .group .solo .money .cooldown(pierre) .use .target .mob .unitscan` | codes d'une lettre dans les données, mêmes règles de fin (`Steps.lua`, `R.element`, `R.shown`) |
| `#completewith next / étiquette`, `#sticky`, `#requires`, `#optional`, `#label`, `#loop`, `#level` | gardés (étapes « en chemin », requis, optionnelles) |
| `#next a;b << classe`, `#include groupe\nom@début-fin` | `#next` gardé avec ses conditions ; `#include` déplié à la conversion |
| filtres de jeu sur Forever (`#forever/#classic`, `#som`, `#hardcore`, `#hardcoreserver`, `#ssf`, `#season`, `#phase 6`, `#xprate 1`) | appliqués une fois à la conversion |
| conditions `<< Horde Hunter / !Troll / 30` | faction résolue à la conversion, classe / race / niveau / sexe gardés et relus en jeu (`S.Applies`) |
| talents par niveau (`Guides/Talents/classic-*.lua`) | `RouteTalents.lua`, « Prochain point : X » |
| macro de cible, bouton d'objet, rappels marchand / maître / aubergiste / vols | « TAI Cible étape », bouton d'objet du module Quêtes, lignes des cartes existantes |

## Ce qui ne va pas chez RestedXP, et ce que fait TreeAI (un test par ligne)

| # | Problème (où) | TreeAI | Test |
|---|---|---|---|
| 1 | **Coût par image** : boucle `LegacyUpdateLoop` toutes les 75 ms même au repos (`RXPGuides.lua`, `SetupTickerLoops`), flèche en `OnUpdate` (`map.lua`), sondage du ciblage toutes les 0,25 s (`Targeting.lua`) | rien par image : calcul sur événements regroupés (journal, niveau, zone, guichets), lecture et relecture en tranches (`T:Spread`), un seul regard toutes les 2 s en marchant vers une étape à rayon | `test_route7.py::test_engine_static_no_frame_cost_no_automation`, `test_session_sim.py` (« sur » 846 kinstr/min mesuré, plafond 890) |
| 2 | **Progression = un numéro d'étape enregistré** (`SaveGuideProgress`) : nouveau perso, autre guide, /reload d'un autre addon, quêtes faites ailleurs → mauvaise étape, à faire « Passer » à la main | l'étape se déduit du journal et des quêtes rendues, à tout niveau, sans rien d'enregistré ; une quête faite seule plus loin ne fait pas sauter le trajet | `route7_scenario.lua` partie `engine` (`test_engine_resume_skip_next_section`) |
| 3 | **Fins fragiles** : `.turnin` / `.complete` d'une quête absente du journal attendent | sautées, jamais bloquantes ; comptées dans la sonde | partie `rules` |
| 4 | **Cache des conditions sans le niveau** : `applies()` garde `<< 30` dans `aCache` pour toute la session (`GuideLoader.lua`) | cache vidé au passage de niveau | partie `rules` (« niveau 40 relu ») |
| 5 | **`#next` cassés sur Forever** : « 37-38 Dustwallow Marsh » → `#next Razorfen Downs` alors que la section s'appelle « 38-38 Razorfen Downs » ; nom « 41-400_41-41 Swamp of Sorrows » (tranche 41-400) | suite écrite d'abord, sinon la section de la même variante qui commence à ton niveau ; tranche lue sur le premier intervalle valide | partie `engine` (« section finie : la suivante ») |
| 6 | **Anglais seulement** : la partie 21-60 de Forever n'a pas de traduction (`lang/Guides-frFR/forever/RestedXP-Skyborne.lua` s'arrête à 13), PNJ en anglais, 289 étapes de texte libre (conseils) | phrases écrites par TreeAI à partir des données ; titres du journal / de Questie / des titres français des guides frFR ; PNJ par numéro (Questie traduit), sinon la table française de noms ; étapes de texte libre retirées (comptées par le convertisseur) | `test_data_files_licence_and_no_prose`, partie `see` |
| 7 | **Noms dans une autre écriture** dans le guide anglais (« 하급 대지의 현신 », « 영혼의 치유사 ») | remplacés par le nom du jeu (numéro du PNJ) | convertisseur (`Ctx.name`) |
| 8 | **Ordre figé** dans un camp : on suit l'ordre écrit même si l'étape 5 est à côté | « Tout ce qu'il y a à faire ici » : étapes du camp (≤ 350 m) dans l'ordre le plus court (Shortest Path pour la 1re jambe, à pied ensuite) sans casser prendre → finir → rendre | partie `hub` |
| 9 | **Groupe** : une case globale « quêtes de groupe » ; aucune idée de ce qui reste aux amis ; annonce de niveau dans le chat du groupe (`Communications.lua`) | étapes `.group` montrées en groupe seulement ; ce que tes amis ont encore à faire (synchro TreeAI), quêtes à partager ; rien dans le chat | partie `group` |
| 10 | **En retard de niveau** : « Grind until level N » sans dire où ni combien | « farme ici jusqu'à X % du niveau N (≈ k monstres) » avec l'XP mesurée par monstre (Stats) | partie `farm` |
| 11 | **Pierre de foyer « batching »** : `OnUpdate`, `SetCVar("maxfps", 300)` et `ConfirmBinder()` automatiques pendant l'incantation, crochets sur `UseAction` / `UseContainerItem` (`HSBatching.lua`) | jamais : conseil seulement (pierre prête / en recharge, temps de l'autre chemin) ; le bouton d'objet est un clic du joueur | `test_engine_static…` (aucun `ConfirmBinder` / `SetCVar`), partie `rules` |
| 12 | **Talents appris tout seuls** (`Talents.lua` appelle `LearnTalent`) | « Prochain point : X (rang r) », jamais appris | partie `rules`, `test_engine_static…` (aucun `LearnTalent`) |
| 13 | **Danger** : rien sur les quêtes élites / de groupe / trop hautes | élite, groupe, +N niveaux sur l'étape (Maintenant, page Trajet) | partie `rules` |
| 14 | **Pas de lien avec Shortest Path** | chaque nouvelle étape envoyée une fois (interrupteur), jamais par-dessus un choix du joueur | `test_rxp53.py` (même logique, partie `spf`) |
| 15 | **Mémoire** : tous les guides de toutes les factions chargés et analysés | données de ta faction seulement (l'autre fichier s'arrête au chargement), une section lue à la fois, noms et titres lus à la demande | `test_session_sim.py` (croissance mémoire ≤ 512 Ko) |

## Limites connues (non vérifiées en jeu)

* Conversion monde → carte faite en jeu par `C_Map.GetWorldPosFromMapPos` (comme les autres modules de TreeAI) : non
  vérifiée sur le vrai client pour l'île de Zéphras (carte 2521).
* `.cooldown item,6948,<0` (sens exact chez RestedXP incertain) : lu « pierre prête ».
* Les étapes « aller à » sans rayon se terminent quand la suite le prouve, par la marque d'un guichet, ou « Passer ».
