# Pokémon - IVs & Leveling Update 🐉

## Overview
A classic turn-based RPG combat system built in Lua and LÖVE2D, replicating the battle mechanics of Pokémon. 

## Custom Features
* **Individual Values (IVs):** Replicated the underlying stat genetics of the original games. Pokémon now generate with hidden IVs for HP, Attack, Defense, and Speed. 
* **Dynamic Stat Growth:** Leveling up isn't static. For each stat, the game rolls 3 dice against the Pokémon's IV. Higher IVs significantly increase the chance of better stat gains on level-up.
* **Custom EXP Formula:** Implemented a medium-fast experience curve (`level² × 5 × 0.75`), with EXP yields based on the defeated opponent's IVs and level.
* **Visual Polish:** Added a smoothly animated EXP bar (via `Timer.tween`) and a dedicated `LevelupMenuState` that displays exactly which stats increased after a battle.
