# Prompt à recoller pour reprendre (après 5.4.0)

Reprends TreeAI Coach sur la branche `claude-team/brave-mendel-j8fqkf` (dernière version publiée : 5.4.0).
Joueur : chasseur Horde ~40, WoW: Forever 1.60.1 frFR, groupe de 2–4, addons Shortest Path Forever, Questie,
RestedXP Guides v4.11.33 (archive gratuite), Auctionator, Leatrix Plus, OpenMap.

Objectif 5.5 : le moteur de speed run de RestedXP devient celui de TreeAI, en mieux.
1. Reprendre leur recette entière : tout le cheminement du guide « RestedXP Forever Guide (H) »
   (Guides/forever/RestedXP-Skyborne.lua, ~lignes 85414–115900, enchaîné depuis les guides Forever Horde 1–22),
   la variante donjons, l'Alliance, leur moteur d'étapes (accept / turnin / complete / goto / fly / hs / train /
   vendor, conditions de classe / race / faction, #next), les talents par niveau (Guides/Talents/classic.xml),
   la macro de cible par étape, le bouton d'objet d'étape, les rappels marchand / maître / pierre / vols.
   Les convertir en données TreeAI (tools/rxp_import.py → wow_addon/TreeAI/Data/), chargées à la demande.
2. Trouver tout ce qui ne va pas dans RestedXP (coût par image, étapes fragiles, cas Forever, groupe, français) et
   l'améliorer : reprise automatique à la bonne étape, étapes déjà faites sautées, ordre par temps de trajet
   Shortest Path dans un même camp, mode groupe, farm conseillé si en retard de niveau (XP réelle par monstre),
   envoi direct à Shortest Path, tout en français.
3. Le suivi de quêtes de TreeAI = ce trajet. L'ancien planificateur TreeAI disparaît de l'affichage.
4. À l'écran, c'est TreeAI : aucun « RestedXP » dans Maintenant / Trajet / cartes / macros. On les cite seulement
   dans les en-têtes des données, Data/RXP_LICENCE.txt, Réglages › À propos et le README
   (licence CC BY-NC-SA 4.0 : citer, ne pas vendre TreeAI, mêmes conditions pour les données reprises,
   ne pas laisser croire à un partenariat).
5. Revoir tous les affichages dans le style de la 5.4 (calme, deux tailles, une couleur d'accent).

Règles : aucun plafond de perf relevé (« sur » 890, Core 370), coût nul au repos, garde des glyphes,
luacheck 0, toute la suite tests/wow verte (session_sim, crowd_sim, realui) + tests de packaging,
aucune action protégée sans clic, rien dans le chat. Publication : lien du .exe seulement, pas de zip.
L'archive RestedXP doit être renvoyée (le conteneur est effacé entre les sessions).
