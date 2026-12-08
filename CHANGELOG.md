# Journal des versions

Les versions les plus récentes en premier. Les chiffres de détection viennent du banc de test
(`tools/det_gym.py`), mesurés avec les mêmes bibliothèques que l'exe (numpy 1.26 / OpenCV 4.10).

## 5.5.0 · 8 décembre 2026

Nouveau moteur de trajet : le speed run Forever complet (Horde et Alliance, 1–60, variante donjons), amélioré.
À vérifier dans ton jeu (sondes ajoutées au rapport d'erreurs).

- **Le trajet est le suivi de quêtes** : « Trajet 40-41 Vallée de Strangleronce : étape 12/140 » dans Maintenant,
  la boussole et Prochaine étape. Reprise automatique depuis ton journal et tes quêtes rendues ; étapes faites sautées.
- **Mieux qu'un guide** : « Tout ce qu'il y a à faire ici » dans l'ordre le plus court (temps Shortest Path),
  « En chemin », « Ensuite », « Passer l'étape » ; danger (élite, groupe, +N niveaux) ; ce qu'il reste à tes amis et
  quêtes à partager ; « farme ici jusqu'à X % du niveau N (≈ k monstres) » si tu es en retard.
- **Avec chaque étape** : macro « TAI Cible étape », bouton de l'objet à utiliser, pierre de foyer prête ou non,
  prochain point de talent (jamais appris à ta place), rappels sur les cartes du marchand et du maître.
- Plus léger : consommation en baisse (843 contre 877) ; l'ancien planificateur dort pendant le trajet
  (il revient si tu coupes « Suivre le trajet »).
- Trajets adaptés de RestedXP Guides (CC BY-NC-SA 4.0), voir Réglages › À propos.

## 5.4.0 · 7 décembre 2026

Design revu, rien de perdu (inventaire : 729 fonctions, commandes, options et macros avant, 736 après).

- **Écran allégé** : au repos, environ deux fois moins d'éléments (−43 % en ville, −49 % en quête). La bande ne
  montre que les boutons qui ont un chiffre ou servent (icône + chiffre) ; les autres reviennent quand ils ont
  quelque chose. Option « Bande calme » (décochée = bande complète).
- **Bloc « Maintenant »** plus sobre : petit titre gris, plus de bandeau doré.
- **Un seul style** : deux tailles de texte, une couleur d'accent, titres blanc chaud.
- **Fenêtre rangée en 5 onglets** : Maintenant · Trajet (Quêtes, Étapes, Groupe, Donjons) · Perso (Équipement,
  Sacs, Métiers, Chasseur) · HV · Réglages (Écran, Autres addons, Touches et macros, Avancé), recherche en haut.
- Tes positions sont gardées ; ta dernière page suit le nouveau rangement.

## 5.3.0 · 6 décembre 2026

À vérifier dans ton jeu (sondes RestedXP et Shortest Path ajoutées au rapport d'erreurs).

- **RestedXP Guides branché** : quand un guide RestedXP est ouvert, « Maintenant » suit son étape (une seule
  réponse) ; TreeAI ajoute le trajet Shortest Path, le danger, le groupe, les sacs, l'équipement.
- **Le speed run Forever sans rien ouvrir** : TreeAI lit le « RestedXP Forever Guide (H) » fourni avec RestedXP
  (repli : guide « Survie »), prend la section de ton niveau et s'en sert comme trajet (« Trajet RestedXP (Forever)
  40-41 Stranglethorn Vale — étape 12/140 »). Étapes écrites en français depuis les noms de ton jeu.
- **Envoyé direct à Shortest Path** : chaque nouvelle étape part dans Suivi Forever, une fois par étape, jamais en
  combat ; si tu choisis toi-même une destination, TreeAI s'efface jusqu'à l'étape suivante.
- Quête attendue par RestedXP absente de ton journal : une ligne, et TreeAI reprend son trajet.
- Page « Autres addons » : « Suivre RestedXP » et « Envoyer les étapes à Shortest Path » (allumés).

## 5.2.0 · 14 novembre 2026

Mesures faites en simulation ; à vérifier dans ton jeu (sondes ajoutées au rapport d'erreurs).

- **Chasseur** : voyant de portée en combat (« À portée de tir », « ZONE MORTE : recule de 3 pas », « Au contact »),
  familier hors de portée de Guérison du familier. Bêtes à apprivoiser avec la technique qu'elles enseignent
  (« vérifié » après Connaissance des bêtes), plan d'écurie pas à pas, fuyards (« Trait de choc vers 25 % »),
  pistage conseillé, buff qui finit avant le pull.
- **Rares** : « Rare repéré : X (clic : y aller) », mémoire par zone (vivant / PV / tapé, délai de retour observé),
  partagée avec tes amis TreeAI du groupe, macro « TAI Rares Zone » (un essai par appui).
- **Monstres de quête déjà tapés** : icône assombrie. **Mort** : « Si tu meurs ici : cimetière à … » avant un élite,
  puis distance et temps de fantôme après la mort. Rayon d'aggro estimé (option, éteint par défaut).
- **HV et marchands à la demande dans le profil sûr** : bureau d'achat-revente, affaires marchand → HV (âge du prix
  dit au-delà de 12 h, compté seulement si l'objet se vend sur plusieurs jours), liste Auctionator, écart HV de
  faction / neutre. Réveillés à l'ouverture de l'HV, d'un marchand ou du courrier ; rien le reste du temps.
- **XP par monstre et taux de drop** dans l'infobulle, coins de farm. **Groupes cherchés** pour tes donjons prévus,
  **zones chaudes JcJ** quand tu es marqué JcJ.
- Corrigé : deux fonctions absentes de Forever (source du butin, infos d'objet) faisaient taire des stats.

## 5.1.0 · 13 novembre 2026

Mesures faites en simulation ; ton rapport d'erreurs donnera désormais les vrais temps mesurés chez toi.

- **Trajet qui dit vrai** : il repart d'où tu es (déplacement, changement de zone, mort, atterrissage), une zone
  choisie montre tout de suite ses quêtes à prendre, deux rendus au même PNJ = un seul arrêt. Une seule réponse
  partout (« Fais ça maintenant »). Plus de chiffres inventés : XP à la remise et distance, un rythme XP/min seulement
  s'il est mesuré. Coût des trajets : Shortest Path Forever, puis chemins appris, puis estimation ; une zone où tu es
  mort deux fois coûte plus cher. « Achète X chez Y » pour les quêtes d'achat.
- **Quêtes fantômes** : « Ce PNJ n'est pas là ? [Pas là] [Je reviens plus tard] », liste « Quêtes écartées » avec
  annulation ; passer devant un PNJ ne retire plus rien. « Mauvais conseil » (clic droit sur l'étape ou
  `/tai mauvais`) enregistre le contexte dans le rapport.
- **Sacs qui prédisent** : quêtes du journal et à venir (jusqu'à +8 niveaux), métiers et rangs suivants, munitions,
  nourriture du familier, consommables par palier, équipement, choix retenus (« toujours garder / vendre »,
  rachats). « Vends » seulement quand tout usage est écarté ; dans le doute, « à confirmer ». Montée 30→45 rejouée :
  aucun objet vendu qui manque ensuite.
- **Hôtel des ventes** : file « Annuler » (reposter quand c'est plus rentable qu'attendre), régulation des petits
  marchés peu chers (conditions strictes, risque affiché), artisanat rentable, page HV en un seul tableau de bord.
- **Graphisme plus calme** : rangée d'une ligne fine qui s'efface sous les fenêtres du jeu, style plat et
  translucide, page d'accueil « Maintenant », aucune fenêtre à la connexion. Avec Shortest Path Forever, TreeAI lui
  passe la destination et ne double plus son trajet ; il s'efface aussi devant Adventure Guide Forever, SkillUp
  Forever et Leatrix. Page « Autres addons ».
- **Macros et commandes** : plus de pierre de foyer dans « TAI Monture », plus rien dans le chat, tutoriel à un
  clic ; une commande seule montre l'état sans rien changer.
- **Profil par défaut** : aides chasseur (familier mort → « Ressuscite »), lecture des talents, chemins appris.
- **Ménage** : 7 modules morts supprimés (~8 000 lignes) ; plus aucun symbole que les polices du jeu n'affichent pas.
- **Rapport d'erreurs** : erreurs avalées sans message, temps réel par module, entrées « Mauvais conseil ».

## 5.0.1 · 13 novembre 2026

- **Achat-revente à l'hôtel des ventes** (première partie) : panneau « Achat-revente » collé à la fenêtre de l'HV
  avec trois boutons (Acheter · Poster · Action suivante) ; un clic ou une touche = une action, jamais rien
  d'automatique. Chaque affaire affiche le prix, la revente prévue, tous les frais (commission 5 %, dépôts perdus
  prévus), le gain net, l'or immobilisé et le délai de vente estimé.
- Deux niveaux seulement : « sûr » (revente au marchand plus chère que l'achat) et « probable » (au moins 3 jours de
  ventes constatées, plusieurs vendeurs, prix stables, données de moins de 12 h). Le reste n'est pas proposé.
- L'annonce est relue juste avant chaque achat : si elle a changé, l'affaire est retirée. Prix de mise en vente
  jamais sous ton coût + frais + marge. Réserve d'or gardée, 20 % au plus de ton or sur un même objet ; rien de ce
  que l'assistant d'inventaire dit de garder n'est proposé à la vente.
- Livre de comptes : gain réel du jour et sur 7 jours, or par heure passée à l'HV, objectif du jour (50 po,
  modifiable). Si le marché ne permet pas l'objectif, il le dit.
- Fin du gel de ~20 ms (mesuré en simulation) à la fin de chaque recherche à l'HV.

## 5.0.0 · 13 novembre 2026

Grosse reprise : stabilité d'abord, puis équipement, sacs, métiers et interface. Mesures faites en simulation.

- **Plus de saccades** en capitale (40 joueurs), au butin et quand les quêtes s'actualisent : pire image TreeAI
  2,8 ms mesuré en simulation (7,7 ms en 4.3.6, même simulation), aucune image au-dessus de 4 ms en simulation —
  le temps réel dans ton jeu est dans TreeAI-erreurs.txt (« Temps réel par module »). Les évènements du jeu sont regroupés et le bruit du
  journal de quêtes est ignoré. `/tai pics` liste ce qui a ralenti ; une fonction trop lente se met en pause seule.
- **Guidage des quêtes coupé d'un clic** : pastille de la bande, `/tai guide` ou `/tai quetes off`. Le suivi du jeu
  n'est jamais touché.
- **Équipement** : ta vraie spé (talents Forever lus, sinon déduite de tes sorts, sinon demandée une fois ;
  `/tai spe`), valeur de chaque objet pour ta spé (« ≈ +2,1 DPS »), « Stuff rentable » par emplacement
  (Équipe / Achète / Fais la quête / Attends le niveau N / Garde).
- **Sacs** : un seul verdict par objet (garder, vendre, HV, banque) avec la raison ; potions, composants de tes
  métiers, objets de quête et améliorations ne sont jamais proposés à la vente. Chez le marchand, une seule carte
  « Vendre N objets + réparer » ; à la banque « Ranger » ; « Il te manque : … ». `/tai sacs`, `/tai garde [objet]`.
- **Métiers** : le maître avant l'HV, vraies exigences lues chez lui, quantités réalistes, plan limité à ton or,
  recettes utiles en un clic chez le maître. Aucun plan incohérent sur tous les métiers et niveaux testés.
- **Interface** : bande d'actions lisible à place fixe (Quêtes · Sacs · Équipement · Métiers · Groupe), fenêtre
  refaite avec recherche, une alerte à la fois, `/tai interface reset`. TreeAI évite les cadres des autres addons
  (compteurs, Suivi Forever, cadres d'unité) et ne répète plus la liste de composants de Suivi Forever.
- Le rapport d'erreurs contient maintenant les pics de lenteur et ce que le jeu permet de lire (talents…).

## 4.3.6 · 9 novembre 2026

- **Moins de lags** : prendre une quête, la suivre, tuer un monstre de quête, remplir un objectif → un seul calcul
  regroupé (pire image 2-4 ms, mesuré en simulation) ; « reste à tuer » sur les monstres mis à jour à chaque kill.
- **Boutons rapides** toujours à l'écran (position hors écran oubliée, `/tai barre` pour les remettre).
- Macros chasseur renommées et plus claires (TAI Feindre, TAI Pièges, icônes) ; en combat, cible / munitions /
  familier continuent d'être suivis.

## 4.3.5 · 9 novembre 2026

- « Prendre » : validé seulement quand la quête est dans ton journal (« Prends la quête » tant qu'elle n'y est pas).
- Quêtes fantômes de Questie : apprises chez le PNJ et retirées (réessayées au niveau suivant).
- Nouveau mode « Monter vite » (`/tai vite`) : « Fais ça maintenant » + 3 étapes, XP et temps.
- Zone choisie gardée ; quêtes vertes peu rentables écartées ; XP et XP/min à côté de chaque quête.
- La vente rapide ne vend plus jamais de consommables (potions, nourriture, bandages).

## 4.3.4 · 9 novembre 2026

- **Plus de freeze à chaque monstre de quête tué** : un compteur qui avance (4/6 → 5/6) ne relance plus le gros
  calcul du trajet ; il ne se refait que quand un objectif est rempli, une quête prise, finie ou rendue.

## 4.3.3 · 9 novembre 2026

- Moins de freezes : la recherche « Chercher » ne refait plus son gros calcul toutes les 30 s (au plus toutes les
  2 min après un changement de zone, sinon toutes les 5 min).

## 4.3.2 · 9 novembre 2026

- Le fichier d'erreurs repart à zéro à chaque nouvelle version (les vieilles erreurs ne passent plus pour actuelles).

## 4.3.1 · 9 novembre 2026

- **Macros : vrai tuto** (« Comment ça marche » en 4 étapes), badge Auto / Fixe, « Sert à » et « Où la mettre »,
  clic = la macro dans ta main pour la poser sur ta barre, « Lier la touche », préréglage « Mes 5 macros
  essentielles » (chasseur). Toutes les macros vérifiées (syntaxe, sorts, rangs) : aucune fausse.

## 4.3.0 · 9 novembre 2026

- **Menu en 11 catégories** : Quêtes · Trajet · Groupe · Donjons · Équipement · Métiers · HV · Chasseur · Conseils ·
  Macros & touches · Réglages.
- **Équipement : « Le meilleur maintenant »** — un objet par emplacement, obtenable tout de suite (sacs, quête,
  donjon à 4, marchand / HV dans tes moyens, artisanat), gain réel, coût, temps ; clic = y aller. Infobulle « pour
  toi / pour ton groupe », réparations avec la boussole.
- Corrigés : `/tai profil`, `/tai raccourcis` (la barre de combat devient `/tai combat`), plus rien dans le chat.
- Stock de potions de soins (« 2 sur 5 », clic = HV).

## 4.2.0 · 9 novembre 2026

- **Trajet** : étapes chronométrées dont la somme fait l'en-tête ; quêtes prises en passant (« Prends ici : 3
  quêtes ») ; « Achète X » mène au marchand ; « part dans m:ss » pour les bateaux déjà vus ; une ville ou une zone
  vide choisie revient à ta zone (dit une fois) ; la cible de la boussole ne saute plus.
- **Carte** : points et chemin dans la vraie carte (zoom, glisser), chemin doré vers le PNJ à voir.
- **Suivi TreeAI** (si tu l'allumes) accroché sous le suivi du jeu, jamais caché.
- **Corrigés** : barre de tir auto juste en combat ; micro-lag réparti ; plus rien qui clignote ; « Composants de
  métier » seulement chez un PNJ ou en session.
- **Métiers / HV** : bouton « Métiers » dans la rangée ; jamais proposer de vendre ce dont tu as besoin ; « Vendre
  tes sacs » et « Acheter-revendre » séparés ; cartes chez le marchand, la banque (« Sortir à vendre ») et le
  courrier ; achats et fabrications en mode sûr (`/tai bloque achats`).
- Petits cadres plus transparents ; aides chasseur en plus (coupées d'office, page Conseils pro / Macros).

## 4.1.5 · 9 novembre 2026

- **Boussole plus propre** : plus d'encadré bleu lumineux (« Objectif proche » = une petite ligne discrète), fond plus
  transparent, un peu plus petite par défaut.

## 4.1.4 · 9 novembre 2026

- **« Rendre mes quêtes »** ne te fait plus partir quand une quête pas finie a son objectif juste là (≤ 250 m) :
  tu la finis d'abord, puis tu vas rendre.

## 4.1.3 · 8 novembre 2026

- **Le vrai plus court trajet** : ordre exact jusqu'à 10 arrêts (vérifié contre toutes les combinaisons), pierre de
  foyer une seule fois au meilleur moment, monture comptée, relief par zone ; l'ordre ne saute plus pour rien.
- **Chemins appris** : TreeAI retient les chemins que tu marches (rampes, virages) ; la boussole passe « par le
  chemin » et les temps suivent la réalité.
- **« Acheter X »** (épices…) : la boussole mène au marchand.
- **Suivi Forever** (si tu as choisi « lui donner l'ordre ») reçoit toujours l'ordre de TreeAI, même après /reload.
- **Carré des joueurs ennemis** : autour de la barre de vie seulement, trait fin (il prenait toute la plaque).

## 4.1.2 · 8 novembre 2026

- **Quêtes et récompenses automatiques coupées chez tout le monde**, et chacune a son interrupteur : Réglages →
  Confort, ou `/tai quetesauto on|off` et `/tai recompense on|off`. La barre de quête n'accepte plus rien seule.
- **Choisir ta zone** : bouton « Zone », « Changer » en haut de Quêtes ou `/tai zone` : chaque zone dit ses quêtes
  pour toi, le vrai trajet, l'XP/h, le groupe et pourquoi ; « Conseillé » en tête ; « Conseille-moi » (3 conseils,
  un clic chacun).
- **HV refaite** : rien dans le chat, achat-revente seulement si ≥ 1 pa et 15 % net et si l'objet se vend vraiment,
  panneau à côté de l'HV (Acheter / Poster / Annuler, un clic ou une touche = une action), page HV avec 3 chiffres et
  4 boutons, « Vendre mes sacs » honnête, profits de tes métiers.

## 4.1.1 · 8 novembre 2026

- **App : page « Parler à l'IA »** (menu World of Warcraft, Ctrl+8, et bouton « Demander à l'IA » sur la page WoW) :
  tu écris, le coach répond par écrit avec les données de ton perso (questions prêtes, suite de conversation,
  « données lues il y a N min : /reload pour les mettre à jour »). Sans clé IA : un bouton vers les réglages.

## 4.1.0 · 8 novembre 2026

**Les quêtes d'abord, un écran propre.**
- **Boutons en haut à gauche** (à la place de la carte) : Rendre (n) · À prendre (n) · Suivant · Zone · Groupe ·
  Journal · TreeAI, avec leur touche (« Touches » = Alt-1…Alt-8 en un clic, seulement sur des touches libres) ; ne
  passent jamais sur tes portraits, ta cible, ton familier, le suivi ou la minimap.
- **Cerveau des quêtes** : « Rendre mes quêtes » (ordre le plus rapide, vols / bateaux / foyer), « Quêtes à prendre »
  (classées par XP à la minute, avec la raison), « Tout faire ici », « Avec le groupe ». Une quête à un endroit = une
  étape ; jamais un donjon comme zone ; le même texte et la même distance partout ; marche sans Questie.
- **Fenêtre en 7 pages** : Quêtes (les 4 modes en gros boutons), Groupe, Donjons, Personnage, HV, Conseils pro,
  Réglages (raccourcis, ce qui s'affiche, fonctions). S'ouvre à droite, puis là où tu la laisses. Plus de pubs.
- **À l'écran par défaut** : les boutons, la boussole, le bouton de la minimap. Bande du haut, radar, 2e flèche,
  Suivi TreeAI, Dégâts : coupés (un clic pour les rallumer).
- **Accepter / rendre les quêtes tout seul** (option, Maj = pas cette fois) ; la meilleure récompense entourée, jamais
  choisie à ta place.
- **Groupe** : allumé d'office ; équipement de tes potes (TreeAI ou inspection), échanges conseillés (« ≈ +12 % pour
  … »), à qui sert un butin ; bouton « Partager ».
- **Métiers** : allumés d'office ; « Courses en ville » (tout ce qu'il faut en ville, dans l'ordre le plus court, la
  boussole d'arrêt en arrêt), « Me concentrer sur les métiers », étapes cliquables (clic = celle-ci, clic droit =
  passer), maître vs HV vs tes compos avec le coût par point ; « Besoin / en trop » sur chaque compo ; points métiers
  sur la carte.
- **Suivi Forever** : une ligne pour lui donner l'ordre de TreeAI ou le rendre silencieux (son trajet différait).
- **Corrigés** : erreur Pro.lua ×677 (et la même cause partout), les erreurs d'autres addons (Questie, OpenMap) ne
  sont plus prises pour celles de TreeAI ni écrites dans le chat, la boussole ne tourne plus à l'arrêt.

## 4.0.7 · 8 novembre 2026

- **Les sacs redeviennent cliquables** : quand tes sacs sont ouverts, aucun cadre TreeAI ne passe au-dessus (ils
  passent dessous, puis reviennent à la fermeture) ; plus de cadre invisible qui prend les clics après un fondu.
- Moins de dépendance à Questie : TreeAI retient les PNJ de quête quand tu leur parles, lit les quêtes à prendre que
  le jeu montre sur la carte, et marque les monstres qui ont vraiment lâché un objet de quête.
- Noms des vols en français (Les Pitons-du-Tonnerre, Sombre-Comté, Bastion de Pennelune, Cabestan) ; la 2e flèche
  près de la minimap est coupée (une seule flèche : la boussole) ; la fenêtre Dégâts n'est plus en bas à droite.

## 4.0.6 · 8 novembre 2026

- « Suivi TreeAI » coupé aussi chez chaque perso en profil perso (il pouvait rester par-dessus le suivi de Questie).

## 4.0.5 · 8 novembre 2026

- **Ton suivi de quêtes du jeu revient et reste cliquable** : « Suivi TreeAI » est coupé (une fois chez tout le
  monde) et ne cache plus jamais le suivi du jeu ; le pilote auto ne retire plus rien de ton suivi.

## 4.0.4 · 8 novembre 2026

- **Métiers** (nouvelle page après HV, « Allumer Métiers » en un clic) : quoi créer, combien de fois, à quelle
  compétence, avec la couleur, la durée et le coût.
  - Deux modes : « Complet » (atteindre la cible en achetant ce qui manque) et « Pile-poil » (vider tes sacs avec ce
    que tu as).
  - Tes compos comptées partout : sacs, banque (« banque vue il y a 2 h »), courrier ; ce qu'une quête demande est
    gardé de côté.
  - Achats exacts : fils et bobines au marchand (par lot), cuir à l'HV avec un prix plafond, sinon où dépecer ; rien
    n'est inventé (« à farmer » quand il n'y a pas de prix).
  - Session métier en un clic : quêtes et pilote auto en pause, la boussole mène au marchand, à la banque ou au maître,
    puis tout reprend à la sortie.
  - Sous les fenêtres du jeu : « Acheter tout (3) », « Retirer… », « Créer 7 » — un clic = une action, rien en combat.
  - En plus : compos inutiles à vendre, revente de ce que tu crées, meilleur bandage.

## 4.0.3 · 8 novembre 2026

- **Pilote auto** (allumé, coupable d'un clic, `/tai pilote on|off`) : TreeAI décide seul ce qui est sûr et
  réversible, et dit pourquoi.
  - Met en pause les quêtes qui ne servent à rien (grise, échouée, chaîne bloquée, doublon, donjon déjà fait, trop
    dure pour le groupe, presque rien pour le détour) et les reprend toutes seules dès qu'elles redeviennent utiles
    (le groupe grandit, un niveau, le trajet passe à côté). Jamais une quête finie, chronométrée ou suivie à la main ;
    rien n'est abandonné (l'abandon reste à la page Journal, 2 clics).
  - Choisit la zone seulement quand le trajet est vide et que tu n'as rien choisi ; passe le trajet en mode « Groupe »
    quand tu es en groupe ; ton choix gagne toujours.
  - Courses : réparer, vendre, munitions, maître de classe ajoutés au trajet chez le PNJ connu le plus proche ; en vol :
    « à l'arrivée, … ».
  - « Suivre le groupe » (coupé par défaut) : suit ce que veut faire le groupe (zone, donjon, rendez-vous).
  - Page « Pilote auto : pourquoi ? » : chaque décision, quand et pourquoi, avec Annuler / Reprendre ; couper le
    pilote remet tout comme avant.
- **Suivi TreeAI** : les quêtes en pause sont repliées dans une ligne « En pause (n) » (raisons au survol) ; leurs
  zones d'objectifs ne sont plus dessinées.

## 4.0.2 · 8 novembre 2026

- **Conseils pro** (nouvelle page, allumée en mode sûr) : 20 conseils d'expert déclenchés par ce que le jeu montre
  vraiment (repos, familier, munitions, XP, journal, combats mesurés) — une ligne au plus dans « Maintenant », le
  « pourquoi » chiffré au survol, rien en combat ; 42 techniques de pro expliquées pas à pas, chaque conseil ON / OFF.
- **Macros refaites** : page d'état avec une pastille par macro (active / à mettre à jour / modifiée par toi / figée),
  mise à jour en un clic, réglages par macro, préréglages Simple / Complet / Pro, macros Pro et « TAI Aspects »
  (une touche : Faucon en combat ou sur une cible hostile, sinon Guépard). Une macro modifiée à la main n'est jamais réécrite.
- **Plus besoin des autres addons** : icônes de quêtes TreeAI (« ! » à prendre, « ? » à rendre, zones d'objectifs,
  carte + minimap), « Suivi TreeAI » à la place du suivi du jeu (distance, direction, durée en direct,
  `/tai monsuivi`), Questie et Suivi Forever rendus silencieux en un clic (page « Mes addons »), Confort à la Leatrix
  (vendre les gris, réparer, butin rapide, recul de caméra), fenêtre des dégâts du groupe.
- **Infos sur les objets** : lignes vraies sous les infobulles (amélioration ou non pour toi, valeur, quête, métiers,
  familier, d'où ça tombe).
- **Groupe** : « Rejoindre » chaque ami au plus vite ou en « Rentable » (rendus sur le chemin, +20 % de temps max),
  « attends-le » s'il vient vers toi, point de rencontre proposé au groupe (« J'y vais » d'un clic chez les amis
  TreeAI), et ce que veut faire le groupe deviné à partir du chat de groupe (lu seulement, jamais écrit), des
  déplacements et des quêtes communes, avec « Suivre le groupe ».

## 4.0.1 · 8 novembre 2026

- **WoW : les fenêtres ne sautent plus dans un coin** une seconde après la connexion (une seule passe de placement,
  écran stable ; tout cadre que tu déplaces reste où tu l'as mis).
- **Trajet et boussole** : la zone choisie filtre vraiment (au plus proche, 1 h max, « Autres zones : … » à part,
  jamais de quête de donjon à 1-2) ; la boussole vise toujours l'étape 1, ne disparaît plus pour rien, se met à
  jour vite en marchant et ne fait rien à l'arrêt ; suivi auto des quêtes de ta zone ; modes de trajet ; zones à
  faire ; journal de la boussole dans le fichier d'erreurs.
- **Journal** : « Nettoyer mon journal » (raisons tirées du jeu, abandon en 2 clics) ; donjons déjà faits détectés.
- **Moins de calcul** (~30 %, moitié moins à l'arrêt), sons seulement pour un danger, astuces coupées.
- Chemin dessiné, trajet par zone et surbrillance des objets de quête allumés d'office.
- **Invitations** : TreeAI n'invite plus jamais personne ; il propose seulement (ami de ta liste, dans ta zone, avant
  une quête où il faut tuer) — clic pour inviter, clic droit pour refuser.

## 4.0.0 · 8 novembre 2026

**WoW Forever : la grande refonte.** Tout a été revu, assemblé, relu par 4 relecteurs et testé sur un WoW simulé
fidèle au vrai client Forever (fonctions absentes, valeurs secrètes en combat, cadres protégés).

- **Nouvelle interface** : une vraie fenêtre TreeAI (style Leatrix : pages à gauche, recherche, redimensionnable)
  et, à l'écran, une carte « Prochaine étape » (style Adventure Guide). Bouton de la minimap : clic = fenêtre,
  clic droit = menu rapide. Visite guidée au premier lancement.
- **Suivi de quêtes autonome** : tu choisis la zone, TreeAI prépare le trajet (vols, bateaux, pierre de foyer),
  seulement tes vraies quêtes, jamais de donjon/élite/JcJ en solo, 1 h 30 max, quêtes chronométrées d'abord, temps
  appris sur ta vraie vitesse, ordre stable. Suivi Forever n'est plus utilisé (au choix dans les options).
- **Groupe** : un seul onglet, une carte par ami (même sans TreeAI), quêtes à partager, buffs, « prêt ? » ;
  ~5× moins de calcul et ~10× moins de messages.
- **Chasseur** : onglet dédié (familier, munitions, aspects, pièges) ; plus de conseils faux.
- **Ménage** : retiré tout ce qui ne peut pas marcher dans le vrai jeu (chemin sûr, menace, chiffres inventés).
- **HV** : seulement les achats-reventes qui se vendent vraiment, conseils de prix corrigés, mode rafale.
- **Mode sûr** : seul le cœur est allumé ; le reste est « bêta », à activer en un clic.
- **App** : page WoW sans gel (carte « Maintenant », Trajet, Groupe, HV, Session, Donjon, Erreurs), âge des données
  partout ; « Hey coach » marche enfin en WoW et répond avec tes vraies données.
- **Correctif important** : depuis la 3.7, les mises à jour de l'app elle-même n'étaient pas livrées (seul
  l'addon l'était). Le nouvel outil de publication vérifie maintenant chaque fichier.
- Bugs du vrai client corrigés : erreurs « valeur secrète » en combat, macros introuvables, marquage en sanctuaire,
  textes coupés au milieu d'un accent, blocages.

## 3.9.9 · 8 novembre 2026

- **WoW : mode sûr** : seul le cœur reste allumé (quêtes, boussole, trajet, cadavre, erreurs, macros) ; le reste
  est « bêta », à activer en un clic depuis le bouton de la minimap (« Fonctions bêta »).
- **Bouton de la minimap** : un lanceur rangé (icône, titre, description) pour tout faire à la souris.
- **Trajet par zone** : tu choisis la zone (Auto, une zone, toute la région), jamais un autre continent sans ton
  accord ; ordre stable ; temps de trajet appris sur ta vraie vitesse.
- **Nouvelle boussole**, objets de quête en vraie surbrillance, chemin sur la carte, bande d'horizon.
- **Macros revues** (Feindre la mort → piège, familier, bandages, monture…), panneau rangé.
- **HV** : seulement les achats-reventes qui se vendent vraiment ; plus de conseils absurdes ; mode rafale
  (une touche = une action).
- Bêta : raccourcis, avantages, recherche + meilleur familier, joueurs ennemis attaquables, groupe prêt ?.

## 3.9.8 · 8 novembre 2026

- **WoW : fini l'à-coup chaque seconde** : les minuteries de l'addon tombaient toutes sur la même image ; elles
  sont maintenant étalées (au plus 3 par image).
- **Erreurs corrigées** : valeurs « secrètes » du jeu en combat (Hunter, Boussole, vitesse), conversion de
  nombres (Pro ×75).
- **TreeAI est ton seul guide** par défaut : plus rien n'est envoyé à Suivi Forever, et les ~50 trajets
  « TreeAI » qu'il avait empilés sont effacés au chargement. Suivi Forever reste au choix (Options › Démarrer).
- **Quêtes justes** : plus de « Rendre » ni de monstre à tuer pour une quête que tu n'as pas (tout par numéro de
  quête, objectifs finis cachés, quêtes des amis marquées « Pour <ami> ») ; quête rendue = ligne effacée.
- **Cadavre** : « Cadavre : 230 m au NE (≈ 40 s) », flèche vers le corps, gardien des esprits si plus rapide.
- **Erreurs dans un fichier** : `/tai erreurs` puis `/reload` → `%APPDATA%\TreeAICoach\TreeAI-erreurs.txt`
  (bouton « ouvrir » sur la page WoW).
- App : changer d'onglet sur la page WoW ne gèle plus la fenêtre.

## 3.9.7 · 8 novembre 2026

- **WoW : fini les « actions bloquées »** (159 en une session) : le badge de quête près du portrait de la cible
  était accroché à un cadre protégé du jeu ; il est maintenant posé à côté. Rien de TreeAI ne bouge les cadres
  du jeu en combat (barres de nom, sacs, butin : replacés après le combat).
- `/tai bloque` (et la ligne « Blocages » dans Infos) : ce qui a été bloqué, par quel module, combien de fois.

## 3.9.6 · 8 novembre 2026

- **WoW : interface rangée** : options en une seule entrée, catégories à gauche, page qui défile, plus aucun
  chevauchement ; « Maintenant » en 3 sections (Urgent → Quête en cours → Ensuite).
- **Trajet** façon Suivi Forever : vols, bateaux, zeppelins, pierre de foyer ; « Garde ces quêtes, laisse celles
  trop loin » ; un clic l'envoie à Shortest Path Forever.
- **Vitesse** : pierre de foyer au bon moment, point de vol en passant, gardien des esprits quand ça vaut le coup.
- **Stats et vrais taux de drop** : « encore ~11 loups, jusqu'à 22 si pas de chance ».
- **Équipe** : conseils même si tes amis n'ont pas TreeAI (quête à partager, buff, poison, arme grise…).
- **Moins de doublons**, onglet « Touches », boutons d'onglet ; encore moins de lag (~3× moins qu'en 3.9.4).

## 3.9.5 · 8 novembre 2026

- **WoW : beaucoup moins de lag** : l'addon fait ~2,4× moins de calculs avec tout allumé (≈ 5× en profil
  « essentiel », au choix dans Plus → Modules). Le panneau ne se redessine que si quelque chose change, les
  modules éteints ne tournent plus du tout, les modules de groupe / HV / donjon dorment quand ils ne servent pas.
- Tout reste allumé par défaut. `/tai perf` montre ce qui coûte le plus.

## 3.9.4 · 8 novembre 2026

- **WoW : macros réparées** : la création ne se croyait plus en échec (et ne fait plus de doublons) ; si le jeu
  bloque, une fenêtre donne le texte à copier-coller ; bouton « Diagnostic macros » (✓/✗ et pourquoi).
- **Quêtes en mots simples** : quoi faire, où, et pourquoi c'est la prochaine.
- **Clic droit = masquer** tient vraiment (2 h, même après /reload) ; l'assistant de départ attend un moment calme.
- Un rare repéré par le jeu fait bien son son.

## 3.9.3 · 8 novembre 2026

- **WoW : sons** distincts et discrets par type (danger, quête finie, rare, groupe, HV…), chacun activable.
- **Fenêtres plus propres** : placement automatique dans les zones libres, menu « Plus » au lieu des onglets serrés.
- **Points sur la vraie minimap** (plus de carte ronde à part) : seulement ce que Questie ne montre pas.
- **Meilleure détection** : rares/élites, dangers, objets de quête, état du joueur (mort, monture, vol).
- **Astuces avancées** (module Edge) : petits avantages légaux pour aller plus vite.

## 3.9.2 · 8 novembre 2026

- **WoW : on peut quitter le mode édition** (le bouton « Fini » était caché sous la boussole) : bouton toujours
  au-dessus, Échap pour sortir, sortie automatique si un combat commence.
- **Plus de carte ronde à part** (désactivée ; réactivable dans « Apparence »).
- **« Joindre compos »** n'apparaît plus tout seul en haut de l'écran (seulement si tu as choisi un destinataire,
  à côté de la boîte aux lettres).
- Nouveau : bilan de session, « pourquoi je meurs », courrier (lettres d'HV, contre-remboursement), vol ou pierre
  de foyer, coût exact chez le maître, ce qui manque à l'appel.

## 3.9.1 · 7 novembre 2026

- **WoW : interface remise au propre** (d'après ta capture) : 4 onglets lisibles (Maintenant, Quêtes, Groupe,
  Plus), lignes sur 2 lignes au lieu de « … », placement qui évite minimap, suivis de quêtes, cadres de groupe,
  Details et barres (radar à gauche de la minimap), une seule flèche (pas de doublon avec le jeu / SPF / TomTom),
  bouton « Réinitialiser l'interface », page « Apparence » (taille, opacité, texte… par fenêtre).
- **Conseils utiles seulement** : rien d'inutile quand tu es mort, fantôme, en vol, sur ta monture ou à l'auberge ;
  récap de mort « Tué par X » sans faux chiffres ; plus de doublons ni de textes bruts ; **mode simple** par défaut
  (3 lignes).
- Radar amélioré (zoom fluide, légende, distances), « Course auto : ² » affiché dans les indications.

## 3.9.0 · 7 novembre 2026

- **WoW : corrigé les « Action bloquée par le jeu »** : l'addon écoutait le journal de combat (interdit aux addons
  sur WoW Forever) et utilisait d'anciennes fonctions absentes de Forever ; tout est vérifié contre l'API réelle
  de Forever 1.60.1. Nouveau bouton **Autotest** (onglet Infos) : il dit ce qui marche dans ton jeu.
- **Tout à la souris** : bouton **Tout** (toutes les actions), **mode édition** (déplacer / agrandir chaque
  fenêtre), **placement automatique** dans l'espace libre, assistant au premier lancement, modes Calme / Normal /
  Tout, conseils en double fusionnés.
- **Nouvelle page de suivi** (fenêtre « À faire ») : action conseillée, étapes du trajet, quêtes par zone en cartes
  (barres, temps, distance, potes, récompense, verdict), courses, groupe, session ; filtres, épingles, ordre.
- **Radar rond** (zoom, objectifs, PNJ à rendre, potes, rares, maîtres de vol, cible de la boussole).
- **Trajets** : calcul des meilleurs trajets dans l'appli (XP/h, finir la zone, escouade, prudent) + suivi en jeu ;
  **chemin sûr** qui contourne les monstres dangereux ; **quêtes à retirer** expliquées ; **surbrillance** des
  objets de quête (sacs, butin, monstres).
- **Macros refaites** pour les 9 classes (vrais sorts de Forever, par spé, solo / groupe, « pourquoi »),
  **touches** (cases libres, conflits, placement en 1 clic), **talents**, **équipement**, **métiers**, **donjons**
  (tous ceux de Forever), **JcJ** (si activé), **missions de groupe** à 4, **HV** (C_AuctionHouse, scan rapide,
  bouton « Suivant »), thème unifié.
- **Appli** : nouvelle maison (cartes LoL / WoW), thème clair, page WoW en direct (Direct, Quêtes, Groupe, HV,
  Session).

## 3.8.3 · 7 novembre 2026

- **WoW : corrigé « Action bloquée par le jeu : UNKNOWN() »** : l'addon créait / mettait à jour ses macros tout
  seul (connexion, nouveau sort, sacs) ; WoW Forever ne le permet que sur un clic. Maintenant : « Macros à
  mettre à jour : clique ici ». Si un blocage revient, le message dit aussi quel module l'a causé.
- **Nouvelle interface en jeu** : panneau à onglets (Maintenant, Quêtes, Prévisions, Groupe, HV, Infos),
  mode mini, encadré d'alerte discret dans un coin, plus aucun conseil dans le chat, actualisation
  automatique, options rangées par module.
- **Boussole** (`/tai way x y`, `/tai cible`, `/tai aller`), **suivi des quêtes** trié par trajet, **prévisions**
  (munitions, sacs, monstres restants, formation, réparation).
- **Appli TreeAI rangée** : sidebar League of Legends / World of Warcraft / Configuration, page WoW claire
  (état, gros bouton addon, personnage, dernier combat).

## 3.8.2 · 7 novembre 2026

- **WoW : corrigé « TreeAI a été bloqué… »** : l'addon ne touche plus au journal de quêtes ni aux boutons de
  récompense de Blizzard (c'est ce qui faisait bloquer Abandonner / Partager / Rendre). Les boutons
  « ouvrir la quête » / « partager » disent maintenant quoi cliquer. Si un blocage revient, l'addon écrit dans
  le chat la fonction exacte bloquée (à m'envoyer).

## 3.8.1 · 7 novembre 2026

- **WoW : achat-revente à l'hôtel des ventes** (`/tai hv`) : historique des prix 14 jours, valeur du marché,
  commission et dépôt exacts, profit net / retour / prix d'équilibre, bonnes affaires (sous le marché, sous
  le prix marchand), prix de vente conseillé, enchères sous-cotées, budget et profit réalisé. Chaque achat
  = ton clic. « Hey coach, quoi revendre ? ».

## 3.8.0 · 7 novembre 2026

- **Nouveau : WoW Forever.** Page **WoW Forever** (Ctrl+7) : TreeAI trouve ton dossier WoW et installe /
  met à jour l'**addon TreeAI** tout seul au démarrage (relance WoW la première fois). Tuto :
  `wow_addon/TUTO_FR.md`.
- **Addon en jeu** (`/tai`) : macros intelligentes des 9 classes (installées hors combat, consommables mis à
  jour avec le meilleur objet des sacs), chasseur complet (familier, munitions, aspects, tir auto, pièges),
  **aide à la quête** (à rendre par zone, « finis ici », objet de quête, étape suivante, Questie lu sans le
  modifier), **synchro de groupe à 4** (quêtes communes, partage, pauses, butin, marchand, donjons),
  avantages (rares, meilleure récompense surlignée, « Amélioration +X % », menace, XP/h, apprivoisement).
- **« Hey coach » en WoW** : l'IA répond en experte WoW (classe, niveau, zone, sacs, quêtes, groupe, sorts
  des prochains niveaux). La voix ne parle jamais toute seule.
- **Aides PvP désactivées** par défaut (`/tai pvp` ou les options pour les activer).
- Données du jeu officielles WoW Forever 1.60.1 (objets, sorts, zones) via wago.tools.

## 3.7.2 · 31 octobre 2026

- **Ganks quasi instantanés :** dès que le jungler ennemi entre dans le rayon d'alerte en venant vers toi,
  le coach dit tout de suite « Lee Sin ! » (0,1 s après, contre 2,6 s en 3.7.0) ; la phrase complète « Lee Sin
  arrive par la rivière » suit dès qu'il continue (~1 s). Une seule fois par jungler toutes les 20 s.

## 3.7.1 · 30 octobre 2026

- **Ganks annoncés plus tôt :** « Lee Sin arrive par la rivière » est dit dès qu'il fonce clairement sur toi,
  ~1,3 s plus tôt (test du gank démo : 2,6 s → 1,3 s après son entrée dans le rayon d'alerte).
- **Bug corrigé :** l'alerte immédiate « Lee Sin ! » (jungler qui sort du brouillard près de toi) était retenue
  2,5 s comme les autres ; elle part maintenant tout de suite.

## 3.7.0 · 29 octobre 2026

- **« Hey coach » comme Siri :** un vrai détecteur de mot-clé (réseau neuronal local, 0 requête) remplace
  l'ancien. En test : 99,4 % des « hey coach » reconnus au micro (avant 94 %), 100 % sur Discord ; réaction en
  ~0,2 s au lieu de plusieurs secondes. « Eh cochon », « Écoute… », « On split push » ne le réveillent plus.
- **Tu vois ce qu'il entend :** « J'écoute… » puis « Tu as dit : … » s'affiche 4 s à l'écran (aussi pour
  Discord).
- **Détection minimap plus fiable :** suivi des icônes réglé sur le nouveau simulateur (cas difficiles 94,1 % →
  95,2 % de précision), et une fuite d'état entre parties corrigée.

## 3.6.0 · 29 octobre 2026

- **« Hey coach » au micro :** 94 % des « hey coach » reconnus et 0 faux réveil en ~1 h de discussion (test
  complet ; avant : 91 % et 3 faux réveils). « Quel coach tu utilises » ne réveille plus le bot.
- **Moins de charge PC en lane :** environ 15 % de calcul en moins par image, détection identique ;
  lanceur au repos 2× moins gourmand.

## 3.5.0 · 29 octobre 2026

- **L'IA ne refuse plus jamais ta question :** plus de « L'IA réfléchit déjà », ta question passe avant tout.
- **« Hey coach » beaucoup mieux reconnu :** le premier moteur entendait « écoute » au lieu de « hé coach » ;
  Whisper relit maintenant ces phrases (en test : 148/180 au lieu de 57/180 au micro, 154/180 au lieu de 54/180
  sur Discord, sans faux réveil sur ce test).
- **Whisper ne ralentit plus le jeu :** 2 cœurs max, en priorité basse.
- **Carte graphique pour la minimap** (option, Réglages → Avancé → Performance).
- **Ta position quand tu es collé à ton ADC** bien trouvée (Seraphine 91 % → 94 %, 0 fausse détection) ;
  plus de saut impossible de ta position.

## 3.4.1 · 29 octobre 2026

- **Le bot répond en quelques secondes au lieu de ~2 minutes :** les délais s'additionnaient (file Whisper,
  réponse IA retenue pendant les combats, file Discord). Ta question passe en premier, rien ne reste en file
  plus de 3 s, la réponse commence par la première phrase. Temps de chaque étape écrit dans le journal.
- **« Hé coque » compris comme « hé coach ».**
- **Écran de chargement :** un petit badge sur la carte de chaque joueur (rang, OTP / 1re partie / série /
  main banni, ton matchup) ; plus aucun panneau en partie.

## 3.4.0 · 28 octobre 2026

- **Le bot ne se réveille plus tout seul :** un « Hey coach » n'est accepté que s'il est confirmé (deuxième
  moteur ou Whisper) ; un réveil sans question est ignoré, sans bip.
- **Plus jamais la voix Windows :** la voix naturelle ou rien (le message reste à l'écran).
- **Écran de chargement :** rang, mains, « 1re partie / OTP », 5 dernières parties de chaque ennemi, « son main
  a été banni », les 5 matchups et le plan (avec « Rangs des joueurs »).
- **Lanceur plus simple et plus rapide :** 6 pages au lieu de 8, options rares repliées, fenêtre ~2× plus vite.
- **Ménage :** bouton « Faire le ménage » (Réglages → Avancé → Stockage), beaucoup moins de captures,
  zip d'envoi ~4 Mo au lieu de ~30 Mo.
- **Détection :** allié manquant retrouvé par élimination, icône au coin de la fontaine, clones (Shaco,
  LeBlanc, Wukong, Neeko), captures HDR délavées, identités qui ne s'échangent plus entre équipes.

## 3.3.0 · 28 octobre 2026

- **Beaucoup moins de bruit :** sur une vraie partie de 40 min, 127 messages au lieu de 228 et 42 bips au lieu
  de 67. Mort, en base, en boutique ou en combat : seuls les dangers passent. Félicitations max 1 / 5 min.
- **Bordure rouge discrète** (fine, une pulsation, jamais en boutique ni mort) ; l'ancienne reste au choix.
- **L'IA répond librement à tes questions en partie** (n'importe quel sujet), sans faire de bilan.
- **Rangs justes :** « Platine 2 · 54 % (37 parties) » sur la file de ta partie, « Non classé » sinon.
- **Rapport d'analyse :** Ctrl+F8 ou Avancé → Maintenance, un petit zip à m'envoyer pendant une partie.
- **Niveaux :** plus aucune affirmation basée sur un niveau ennemi périmé ; textes au bon genre (« elle »).
- **Voix d'homme naturelle (Rémy)** par défaut, voix plus douce hors danger.
- **Moins de charge PC** quand tu es mort, en base ou en chargement (environ moitié moins).
- **Détection :** icônes coupées par le coin de la carte à la fontaine ; carte graphique (DirectML) prête en option.

## 3.2.0 · 28 octobre 2026

- **Moins de fausses alertes de gank :** une seule alerte par menace (plus de doublons « arrive » + « recule »
  + « collapse »), « X vient vers toi » seulement s'il continue d'approcher. Environ 30 % d'alertes en moins,
  et les annonces sont justes 8 fois sur 10 (au lieu de 3 sur 4).
- **Noms LoL mieux compris à la voix :** Kai'Sa, Lame d'infini… corrigés (74 % → 84 % justes en test).
- **F12 :** l'enregistrement dure tant que tu tiens la touche, bip au début et à la fin.

## 3.1.1 · 28 octobre 2026

- **Whisper démarre enfin sur Windows :** il plantait à chaque lancement (module manquant), toute la voix
  passait par l'ancien moteur. La raison d'un échec est maintenant affichée dans « Écoute ».
- **Plus de « Patiente » :** tu peux reposer une question à l'IA tout de suite.
- **Détection :** 3 nouvelles parties réelles en test ; ta position sous ton ADC mieux trouvée.
- **Alerte « jungler disparu »** un peu plus tôt (35 morts prévenues au lieu de 32 sur 36 parties).

## 3.1.0 · 28 octobre 2026

- **Surbrillance dans la boutique :** un anneau vert autour du prochain objet à acheter quand la boutique
  est ouverte (à toute résolution). Le set TreeAI arrive en premier dans l'onglet « Sets d'objets ».
- **Détection des champions :** les icônes à moitié cachées sous une autre sont reconnues ; sur tes parties
  réelles, 0 fausse détection et 0 erreur de nom (bot lane : 89 % des icônes trouvées).
- **Ta position :** plus fiable après une coupure de capture (erreurs 10 → 4 sur 32 cas réels).
- **Minimap trouvée sur les écrans gris** (mort, HDR) : 14/30 → 30/30 ; moins de fausses balises.
- **Mort / vivant lu sur le portrait** sans se tromper avec le compteur de mort rouge.

## 3.0.0 · 27 octobre 2026

- **Plus de chiffres périmés :** le jeu donne le niveau d'un ennemi tel qu'il était quand on l'a vu pour
  la dernière fois ; le coach l'estime maintenant quand il est caché depuis 30 s. Chaque phrase est
  revérifiée juste avant d'être dite ou affichée, et jetée si un fait a changé (niveau, mort, timer).
- **Mode rapide (Swiftplay) corrigé :** plus de larves ni de Héraut, Baron à 12:00, Ancien à 15:00
  (avant : objectifs annoncés après qu'ils soient déjà pris, 9 fois sur 181 → 0).
- **Un seul conseil quand les moteurs se contredisent** (danger > combat > objectif > plaques > macro).
- **Primes :** « Vise Caitlyn en premier : grosse prime (série de 4) », « Rentre dépenser tes 1 400 PO :
  ta tête vaut une prime ».
- **Balise de contrôle avant Dragon / Baron**, pas de conseils macro en URF / Un pour tous / entraînement.

## 2.29.2 · 27 octobre 2026

- **Le bot Discord marche hors des parties :** il reste dans ton salon vocal et t'écoute tout le temps (il
  n'écoutait que pendant une partie et quittait le salon à la fin).
- **Phrases moins coupées :** une pause d'une seconde ne coupe plus ta phrase, les questions peuvent durer
  12 s (au lieu de 6 s).

## 2.29.1 · 24 octobre 2026

- **Plus de « l'IA a besoin d'une partie » :** hors partie, F12 / « Hey coach » répond comme une IA normale
  (toujours experte LoL), à voix haute sur ton PC.

## 2.29.0 · 24 octobre 2026

- **L'IA t'écoute, toi :** touche **F12** = parler (appuie, pose ta question, réponse aussitôt), micro du PC
  rallumé, sans attendre « Hey coach ». Sur Discord, le bot n'écoute plus que ta voix (« Seulement moi »).

## 2.28.0 · 24 octobre 2026

- **Ganks mieux annoncés :** nouvelle alerte « Recule vers ta tour : Lee Sin a disparu près de toi » quand
  le jungler sort de la carte tout près de toi. Sur 31 parties : 102 alertes justes au lieu de 25.
- **Moins de « Recule » pour rien :** « jungler invisible » seulement s'il peut vraiment arriver
  (46 → 13 conseils, faux 30 → 4) ; « Recule ! » en combat seulement avec au moins 2 ennemis visibles.
- **Même champion dans les deux équipes :** l'adversaire qui joue ton champion n'est plus pris pour toi,
  chaque copie a sa propre mort (détection 0,82 → 0,89 sur ces parties).
- **Conseils mieux ordonnés :** « Plaque la tour : Darius est mort » passe avant « rentre » ; deux rappels
  discrets ne se remplacent plus en quelques secondes.

## 2.27.0 · 24 octobre 2026

- **Discord, cerveau d'équipe :** annonces pour chaque pote, par son champion : « Ahri, ton adversaire est en
  base : plaque », « Jinx, jungler probablement chez toi », « Jinx et Thresh, rentrez ensemble », et une ligne
  d'équipe avant l'objectif (« Dragon dans 1:00 : bot et jungle, rentrez maintenant »). Au plus une phrase par
  pote toutes les 30 s, les ganks passent toujours en premier.
- **Les 3 moments décisifs** de la partie dans le rapport (et le récap Discord) : ce qui s'est passé et quoi
  faire à la place, avec la minute.

## 2.26.0 · 24 octobre 2026

- **Focus du soir :** d'après tes parties, la condition qui sépare le plus tes victoires de tes défaites
  (ex. présent à ≥ 40 % des objectifs : 9/13 gagnées contre 2/12). Une seule par partie, suivie en direct
  dans la barre du haut quand elle est en danger, bilan dans le rapport.
- **Bilan des conseils :** chaque conseil est vérifié après la partie (suivi ? et ensuite ?) ;
  « Conseils utiles : x/y » dans le rapport ; ceux que tu ignores toujours se font plus rares (jamais les
  alertes de danger). Remise à zéro dans Avancé → Analyse.

## 2.25.0 · 24 octobre 2026

- **Plus de limite de requêtes IA :** le nombre de requêtes du jour est seulement affiché (Réglages → Conseils IA).
- **Coach IA aussi assistant normal :** hors partie, « Hey coach » répond à toute question simple (toujours
  expert LoL : champions, objets, runes, matchups). En partie, il reste centré sur la décision du moment.

## 2.24.1 · 24 octobre 2026

- **Correctif urgent :** le bot Discord ne démarrait plus en 2.24.0 (erreur de chargement). Réparé, et chaque
  version vérifie maintenant que tous les modules se chargent avant d'être publiée.
- **Objectifs préparés :** « Rentre maintenant : Phage et retour pour le Dragon (1:30) », « Ne rentre pas :
  Dragon dans 0:35 », « Ne prends aucun risque : mourir = Dragon perdu » (sur tes parties : mort juste avant
  = objectif perdu 4 fois sur 6).

## 2.24.0 · 24 octobre 2026

- **Coach IA par Discord uniquement :** le micro du PC n'est plus jamais ouvert. « Hey coach » est écouté
  dans le salon vocal Discord (toi compris), transcrit par Whisper en local, réponse par l'IA (Groq).
- **Où est le jungler :** « JGL 70 % bas » dans la barre du haut et zones probables légèrement teintées sur
  ta minimap quand il est caché (vérifié sur 20 parties : bonne moitié de carte 81 % du temps, 77 % avant).
- **« Après Phage tu gagnes l'échange : back à 1 100 or »** quand ton prochain objet te fait passer devant.

## 2.23.0 · 24 octobre 2026

- **Builds corrigés :** on lisait les stats Master+ au lieu d'Émeraude+ (Garen recevait Youmuu au lieu de
  Danse fantôme, Swain Embrasement au lieu d'Épuisement, Seraphine montait W au lieu de A). Vérifié contre
  U.GG et OP.GG sur 6 champions. Objets situationnels dans l'ordre le plus joué ; pas de build Faille en ARAM.
- **Prochain objet façon OP.GG :** icône + barre d'or + « 450 PO » (ou « Achetable ») dans la barre du haut.
- **Brouillard décodé :** « Lee Sin est à la base, 25 s sans gank », « Darius est en base : pousse et plaque »,
  calcul du combat avant un objectif (« Force le dragon : 5v4, +3,2k or » / « Laisse le dragon »).
- **Victoire % plus juste** (niveaux d'équipe ajoutés), aperçu Overlay au nouveau design, tests stabilisés.

## 2.22.0 · 24 octobre 2026

- **Discord transcrit avec Whisper** (local, gratuit) pour toi et chaque pote, avec les champions de la partie
  en vocabulaire. Un seul moteur pour tout le monde : ~0,7 s par question, ~5 % d'erreurs de mots.
- **Micro muet en partie :** l'appli essaie les autres micros et prend celui qui t'entend.
- **Conseils croisés :** ton matchup (draft) et le rang de ton adversaire ajustent la fenêtre de kill ;
  « Farme sans risque » quand il gagne cette phase.
- **Le coach apprend :** chaque alerte de gank est vérifiée après la partie avec le vrai trajet du jungler ;
  le rapport donne le taux de réussite et le seuil s'ajuste tout seul, lentement.
- **Pages Alertes et Discord** au nouveau design ; code mort supprimé.

## 2.21.1 · 23 octobre 2026

- **Discord t'entend enfin :** le bot ignorait ta voix quand l'assistant du PC était activé (pour ne pas
  répondre deux fois). Maintenant il t'écoute toujours ; si le PC et Discord entendent le même « Hey coach »,
  une seule réponse.

## 2.21.0 · 23 octobre 2026

- **Reconnaissance vocale refaite :** Whisper en local (gratuit, aucune requête), téléchargé au 1er usage ;
  découpage des phrases par Silero VAD ; « Hey coach » plus tolérant.
- **Micro :** choix automatique du micro qui capte, alerte claire si Windows bloque le micro.
- **Nouveau design sobre** « graphite » : plus de dorures ni d'effets, une couleur d'accent, lancement < 0,8 s.
- **Options rangées :** une seule place par réglage, sous-options cachées si inutiles, libellés clairs.
- **Rangs sur Discord :** au début de la partie, message avec les rangs et séries + 3 annonces vocales.

## 2.20.0 · 23 octobre 2026

- **L'essentiel en haut de l'écran :** une petite barre (victoire %, or vs ton adversaire, CS/min, prochain
  objectif, dernier jungler vu), au seul endroit toujours vide du HUD. Redessinée seulement quand elle change.
- **« Hey coach » réparé sur Discord** (fins de phrase perdues quand quelqu'un se tait) et plus tolérant
  (« et coach », « coach »…). Micros faibles amplifiés, son plus propre.
- **Test micro 5 s :** montre ce que l'appli entend et le niveau du micro. Compteurs audio sur la page Discord.

## 2.19.0 · 23 octobre 2026

- **En partie (données du jeu) :** écart d'or exact sur ton adversaire, fenêtre de kill, back au bon moment
  (« Rentre acheter Phage : 1312 or »), défense adaptée (« 70 % AP : Mercure »), victoire % en direct avec la
  raison, Baron/Dragon quand ils sont morts, CS/min vs objectif de ton rang.
- **Sélection :** condition de victoire de la compo, qui gagne la lane et quand, 1er objet ajusté à la compo
  ennemie, verdict des 5 voies (aussi pour tes potes sur Discord), départ et 1er gank du jungler ennemi, anti-tilt.
- **Après-partie :** écarts à 10/15 min, timing d'objets vs méta et or qui dort, carte de toutes tes morts,
  profil 6 axes sur 10 parties, conseils de pool de champions, tournant de la partie, récap d'équipe Discord
  (désactivé par défaut).

## 2.18.0 · 23 octobre 2026

- **Séquence de lancement** courte (≈ 1 s, passable) avec les vraies vérifications : minimap, client LoL, voix, overlay.
- **Accueil façon LoL :** image du champion de ta partie (ou de la dernière), ligne « TOP · GAREN · EN PARTIE », fins
  coins dorés.
- **Proportions revues** (grille régulière, titres plus grands, chiffres en police à chasse fixe).

## 2.17.1 · 23 octobre 2026

- **Windows 10 : nos dessins sont retirés exactement de l'image analysée** quand Windows refuse de cacher l'overlay
  (sur ta partie Garen avec nos marques : détection 0,83 → 0,85, comme sans marques).
- **Option « Capture de la fenêtre du jeu (cadre jaune Windows 10) »** dans Avancé.
- Plus d'erreur répétée dans le journal.

## 2.17.0 · 23 octobre 2026

- **Nouvelle interface saphir :** arbre de vie discret en fond, bleus saphir, police Inter, style épuré ; 8 pages
  (nouvelle page Avancé) ; icône saphir.
- **« Hey coach » plus fiable :** 47 sur 48 détectés, 0 faux déclenchement ; « Coach, … » marche aussi. Ligne
  « Écoute » (niveau du micro, derniers mots entendus) et bouton de test hors partie ; même chose par membre sur la
  page Discord.
- **Vocal Discord :** chaque membre marqué « joue … », « joue en face … » ou « ne joue pas ».
- **Bandeau** réduit à une ligne ; ligne du jungler sur la carte.
- **Voix ElevenLabs** (accent africain possible, avec ta clé).
- **Captures** toutes les 30 s + une capture de toute la fenêtre toutes les 2 min environ.

## 2.16.0 · 23 octobre 2026

- **Jungler ennemi suivi :** sa dernière position + « JGL 35 s » restent sur la minimap 150 s ; ligne « Lee Sin · vu
  il y a 25 s, rivière du bas » sur la carte ; prévision du premier gank (fin de son premier tour de jungle).
- **IA :** plus de plans automatiques ; elle répond quand tu demandes, et d'elle-même seulement quand tu es mort ou
  juste après ton kill sans ennemi proche. Réponses en 1 phrase avec un fait exact.
- **Boutique :** le build de la méta est écrit dans l'onglet « Recommandés » du jeu ; boutons pour importer les runes
  et mettre les sorts ; méta adaptée à ton rang.
- **Conseils de balise plus courts**, le jungler nommé.

## 2.15.0 · 22 octobre 2026

- **« Hey coach »** remplace « Hey Tree AI » : reconnaissance bien plus fiable (23 sur 24, aucun faux déclenchement
  sur 80 phrases de test).
- **Voix québécoise** par défaut (Sylvie ; Antoine, Jean, Thierry au choix).
- **Analyse ARAM :** KDA, participation, morts trop tôt ou isolées, objets face à leur compo (anti-soin, résistances),
  3 conseils ; en jeu : achat à la mort, « rejoins ton équipe », « recule » quand deux alliés tombent.

## 2.14.0 · 21 octobre 2026

- **Lancement rapide :** TreeAICoach.exe devient un petit lanceur (7,5 Mo) qui installe l'appli une fois sur ton PC
  et la démarre directement ; mises à jour en un clic, seulement ce qui a changé ; plus de limite de taille.
- **« Hey Tree AI » dans le vocal Discord :** le bot entend n'importe quel membre, joue un petit son, puis répond dans
  le salon. Bouton pour faire passer tout le son par Discord, tout sur ton PC, ou les deux.
- **Matchup de chaque ami** du vocal au début de la partie ; bot plus stable en fin de partie.
- **Barre de build** : 6 icônes (achetés cochés, prochain entouré de vert avec l'or qui manque), à la base / mort /
  touche détails. Couleurs de l'overlay plus douces.
- **IA : 1000 requêtes par jour** (au lieu de 15 par partie).

## 2.13.0 · 21 octobre 2026

- **Plus de minimap en double :** le radar est supprimé ; les repères restent sur ta vraie minimap.
- **Capture de la fenêtre du jeu seule** (Windows 11) : rien de ce qui est affiché par-dessus n'est analysé.
- **Partie miroir** (toi Yone contre Yone) : l'équipe vient de la couleur du contour, le Yone d'en face ne peut plus
  être pris pour toi.
- **Conseils à la pièce d'or :** « Il te manque 137 PO pour Estropieur : 8 sbires (2 vagues) », course aux niveaux
  exacte (« niveau 6 contre 5 »).

## 2.12.0 · 21 octobre 2026

- **Détection : l'overlay ne se voit plus lui-même.** Sur tes captures, 59 % des images analysées contenaient nos propres
  anneaux et étiquettes « JGL » (faux ennemis, mauvais jungler). Toutes les fenêtres sont cachées des captures et
  vérifiées en continu ; si Windows ne le permet pas, rien n'est dessiné sur la minimap (repères à côté) et nos
  dessins sont effacés avant l'analyse.
- **Jungler ennemi = celui qui a Châtiment**, toujours ; personne en ARAM / Arène.
- **Assistant vocal « Hey Tree AI »** (désactivé par défaut, Alertes et voix) : pose ta question à voix haute, l'IA
  répond en 1-2 phrases. Reconnaissance sur ton PC ; modèle téléchargé une fois (42 Mo).
- **Calls d'équipe :** « Ils sont 4 bot : Baron maintenant », dragon libre avec sa fenêtre (« libre 22 s »),
  « 3 morts : Baron maintenant », « 5 morts : poussez mid ». Envoyables au vocal Discord (option « Calls d'équipe »).
- **Carte d'achat visible :** aussi en mode détaillé et après un achat vu dans ton inventaire, plus grande à la
  boutique avec un halo vert ; interrupteur « Achats ».
- **Infos des joueurs** (désactivé par défaut) : rang, LP, série, parties sur leur champion, par champion, une fois la
  partie lancée ; lu dans ton client LoL, gardé en mémoire pendant la partie seulement.

## 2.11.0 · 20 octobre 2026

- **Le bot Discord annonce aussi les ganks de tes amis :** il reconnaît qui, dans le vocal, joue quel champion de ton
  équipe (pseudo Discord comparé au Riot ID, corrigeable à la main sur la page Discord, section « Dans le vocal »),
  et dit « Bot gank » / « Top gank »… pour la voie de l'ami visé (un seul appel pour le duo bot). Option « Dire le
  pseudo » (« Paul, bot gank »). Ta voix sur le PC n'annonce que tes propres ganks.

## 2.10.1 · 20 octobre 2026

- **Captures de minimap activées par défaut** (une toutes les 10 s, 600 par session au plus, sur ton PC) : chaque partie
  devient un vrai cas de test, recalé sur les vraies positions du client LoL. Envoie-les avec Réglages → Maintenance et
  support → Créer le zip. Désactivable au même endroit.

## 2.10.0 · 20 octobre 2026

- **Voix naturelle réparée** (bot Discord ET voix du coach sur le PC) : Microsoft refusait l'ancienne version, tout
  retombait sur la voix Windows. Si elle retombe en panne : voix Windows, puis phrases enregistrées dans l'appli ;
  jamais le bip seul.
- **Bot Discord :** volume réglable (plus bas par défaut, bip sous la voix), et options désactivées par défaut :
  « Dragon / Baron / Larves dans 30 secondes », « Jungler ennemi vu … », résumé de fin, couper la voix du PC quand le
  bot parle, touche pour faire taire le bot.
- **Objet suivant mis en avant en jeu :** à la base (ou quand tu as l'or), la carte devient une carte d'objet avec son
  icône, « Achète … » ou le composant que ton or paie maintenant, le prix et le taux de victoire, bordure verte quand tu
  peux l'acheter. Icônes des objets, sorts et runes à la sélection des champions et dans le rapport.
- **Build de la méta d'abord :** les objets de contre ne passent plus avant ton build, sauf contre un ennemi très
  avancé ; données moins bruitées, patch 26.20.

## 2.9.0 · 20 octobre 2026

- **Page Discord dans le launcher :** l'état du bot en direct (avec la vraie raison d'une erreur), les étapes cochées
  (token, serveurs où le bot est invité, ton salon vocal, droits Se connecter / Parler, test de voix), les salons
  vocaux de chaque serveur avec qui est dedans, les boutons Rejoindre / Quitter, et le journal du bot.
- **Le bot te suit :** il rejoint ton salon vocal dès qu'il t'y voit et le quitte avec toi ; chaque échec de connexion
  au salon dit sa cause exacte.

## 2.8.1 · 20 octobre 2026

- **Bot Discord :** connexion plus robuste (autre magasin de certificats si celui de Windows refuse Discord,
  proxy de Windows utilisé), et le statut affiche maintenant la vraie raison quand la connexion échoue.

## 2.8.0 · 20 octobre 2026

- **Bot Discord** (désactivé par défaut, page Discord) : lancé par l'appli, il rejoint ton salon
  vocal et dit seulement « Top gank », « Mid gank » ou « Bot gank » après un bip, et le matchup au début de la
  partie en une phrase de l'IA (favorable ou pas). Chiffrement vocal Discord (DAVE) pris en charge.
- **Détection sur tes vraies captures botlane :** Kayn reconnu dans ses formes (aussi Méga Gnar, Valor de Quinn),
  plus de faux cercle sur le bouton rouge du coin de la minimap. Noms justes 89 → 98 %, cercles justes 88 → 96 %.
- **Nouveau logo** : l'arbre qui voit.
- **IA : 15 appels par partie** au lieu de 10.

## 2.7.0 · 20 octobre 2026

- **Builds de la méta :** à la sélection des champions, le build du moment pour ton champion et ton rôle (objets de
  départ, objets principaux dans l'ordre, sorts d'invocateur, runes, ordre des sorts), d'après les taux de victoire
  des parties classées (U.GG, rafraîchi une fois par jour et par patch ; runes et sorts officiels de Riot si U.GG ne
  répond pas). En jeu, l'objet suivant avec son taux de victoire, et « Rentre acheter … » quand tu as l'or. Nouvelle
  section du rapport : « Ton build face à la méta ».
- **Capture rapide réparée sur les portables à deux cartes graphiques :** l'appli essaie chaque carte et chaque
  écran, en commençant par celui qui affiche le jeu ; une image noire fait passer au suivant au lieu de revenir à la
  capture lente pour toute la partie. Nouvelle ligne « Capture d'écran » dans Accueil → Système.
- **Banc de test sur tes vraies parties :** 40 vraies captures de minimap de ta partie en Tahm Kench, recalées sur
  les vraies positions du client LoL. Chaque changement de détection est maintenant vérifié dessus.

## 2.6.2 · 9 octobre 2026

- **Tout envoyer en un seul fichier :** **Réglages → Maintenance et support → Créer le zip** rassemble tes
  captures de minimap, tes parties et leur vérité (fichiers `.truth.json`) et tes derniers diagnostics dans
  un seul `.zip`, puis ouvre le dossier. Plus besoin d'envoyer les fichiers un par un.

## 2.6.1 · 9 octobre 2026

- **Ta position ne saute plus à travers la carte.** Une position de toi que tu ne peux pas avoir atteinte
  à pied est refusée tant qu'elle n'est pas confirmée (au moins 3 reconnaissances sûres de ton champion sur
  1,5 s, par exemple à l'arrivée d'une Téléportation). Ta fontaine reste toujours possible (rappel,
  réapparition). Sur tes vraies parties en Swain, ta position sautait 77 fois en 15 minutes quand la caméra
  regardait ailleurs pendant que tu étais collé à ton ADC. Sur le banc de test qui reproduit ce cas, ta
  position est fausse dans 2 % des images au lieu de 51 %, et les mauvais noms passent de 194 à 23.
- **Rapport ARAM / Arène honnête :** l'appli n'analyse en direct que la Faille de l'invocateur. Dans les
  autres modes, le rapport le dit et se limite à tes statistiques, sans conseils de jungle, de ganks, de
  dragons ou de vision.
- **Plus de fuite entre deux parties :** le plan de jeu d'une partie n'est plus enregistré dans la partie
  suivante.

## 2.6.0 · 3 octobre 2026

- **Nouveau launcher, refait de zéro (Qt) :**
  - toutes les pages sont prêtes en environ 1 s au lieu de 4 à 6 s, et changer de page prend environ 25 ms ;
  - design épuré en clair et en sombre (suit Windows), barre latérale, listes groupées, vrais interrupteurs ;
  - pages : Accueil, Overlay, Alertes et voix, Analyse, Réglages, À propos (Ctrl+1 … 6).
- **Voix naturelle d'abord :**
  - si elle ne répond pas, la meilleure voix Windows prend le relais (OneCore, puis SAPI en dernier recours) ;
  - « Tester la voix » fait entendre la vraie voix choisie ;
  - prononciation française des champions et des mots du jeu (Kai'Sa, K'Santé, jungler, drake, 1v2…) ;
  - sons doux à la place des bips.
- **Overlay environ 25 % plus compact**, à la même échelle sur 15 formats d'écran (720p à 4K, ultra-large,
  16:10), et plus grand si tu agrandis l'interface du jeu.
- **Détection et capture :**
  - la capture rapide (DXGI) ne se coupe plus pour toute la partie après un écart passager ;
  - la minimap n'est plus recherchée en boucle quand elle est seulement cachée (22 → 6 recherches sur 90 s) ;
  - ta position n'est plus prise sur ton jungler quand la caméra le suit pendant que tu es collé à ton ADC.
- **Alertes :**
  - une même alerte n'est plus enregistrée ni affichée plusieurs fois de suite ;
  - le rapport compte le « Recule ! » dit avant une mort.

## 2.5.1 · 3 octobre 2026

- Deux fois moins de mauvais noms sur les champions empilés, beaucoup moins de faux cercles sans nom.
- Ta position ne reste plus figée quand tu débloques la caméra.
- Un champion mort, ou caché sous un autre, n'est plus dessiné au mauvais endroit.
- Détection environ 14 % plus rapide (30 → 26 ms par image).

## 2.5.0 · 2 octobre 2026

- Corrections tirées de tes vraies parties :
  - plus de « Swain vu à deux endroits » quand tu es mort ;
  - duo empilé suivi ;
  - bonne taille d'icônes dès le début ;
  - plus de « minimap introuvable » au chargement ;
  - skins chroma reconnus (Kindred n'était presque jamais identifié).
- Launcher sans bug de chargement ; moins d'impact sur les images par seconde du jeu.

## 2.4.0 et 2.4.1 · 2 octobre 2026

- **Compréhension de la partie :** compositions, qui est plus fort et jusqu'à quand, conditions de victoire
  et ton rôle.
- **Ce que tu oublies :** point de compétence, potion, balises, or non dépensé, sort prêt à ta mort.
- IA corrigée (22 bugs). Trajets logiques du jungler ennemi activés (2.4.1).

## 2.3.0 · 1er octobre 2026

- Conseils qui changent la partie, avec la voix ; conseils sur les achats ennemis.
- Placement propre, sans rien sur l'interface du jeu.
- Santé TreeAI : l'appli se surveille et se répare seule.
- Données du jeu revérifiées.

## 2.2.0 et 2.2.1 · 1er octobre 2026

- Timers sur la minimap, cercles fins sur les ennemis visibles, mode économie d'énergie de Windows
  désactivé (fini les saccades).
- Conseils corrigés : une seule consigne de balise, achats que tu peux payer.

## 2.1.0 · 1er octobre 2026

- Détection plus fiable, messages réécrits, combat d'équipe distinct d'un gank.

## 2.0.0 · 1er octobre 2026

- Panneau en jeu épuré (une seule consigne, rien quand il n'y a rien à dire), bip immédiat pour les
  dangers, alerte 2 contre 1 et peu de vie.
- Nouvelle interface, données 2026 (plus d'Atakhan, Baron à 20:00), carte de sélection des champions.
