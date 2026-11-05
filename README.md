[20 Games Catalogue.](https://github.com/yasukawa426/20-games-challenge-catalog)


## Game 3 of 20 - Space Invaders

This one is a Space Invaders clone, but with one catch: I made all the art myself. I drew all the sprites using [LibreSprite](https://libresprite.github.io/#!/). I also changed the theme a bit. Instead of aliens, angels are invading Earth. 

Once again, I suffered a lot from scope creep. I planned tons of features: you couldn't let Earth get hit by lasers, there would be dialogs between waves, a boss fight, etc. After a while, tho, I started getting demotivated by the huge growing mountain of things to do. I decided to move on and start the next game. The game is mostly done, without all the extra stuff, with only a couple of sound and visual effects missing. 
<!-- The focus of this game is creating all the art (and maybe the OST) myself. I'll be creating the pixel art using [LibreSprite](https://libresprite.github.io/#!/). I also changed the theme a bit, instead of aliens, angels are invading Earth.  -->

### Gameplay Video
[![Game Screenshot](http://img.youtube.com/vi/up52H5MCpaY/0.jpg)](https://youtu.be/up52H5MCpaY)

### Mechanics
It plays exactly like Space Invaders. There is a wave of invaders coming towards you. They periodically shoot at you, and the formation gets faster as the enemies are killed. Enemies' halos light up when they're charging an attack.

The player can move left and right, and shoot. The player can only have one bullet on the screen at a time. The player has 4 HP, meaning they die on the 4th hit. 

Nothing happens when the aliens reach Earth lol.

### Controls
- AD - Move
- Space Bar, Left Mouse Button - Shoot
- R - Reset Alien Formation
- T - Heal Player
- Y - Damage Player

### Goals
- [X] Art
  - [X] Player ship
  - [X] Player missile
  - [X] 3 aliens (angel) types
  - [X] 1 alien laser
- [X] Create a player ship that moves side to side
- [X] Add the ability for the player ship to fire rockets that travel up the screen
- [X] Multiple types of alien invaders (around 3)
  - [X] Enemies will move together in a grid. They cross the screen horizontally before dropping vertically and reversing their direction
- [X] Add bombs/bullets that the enemies drop. The player’s rockets can destroy enemy bullets
- [X] Make sure that the player’s bullets will destroy invaders, and the invader bullets will destroy the player
- [X] Add a UI that tracks the player score and lives left. The player starts with three lives
- [X] Add sound effects (shooting, hit, music, game over, etc)
### Bonus
- [ ] Shield protecting Earth that can take  ~3 hits
  - [ ] Shield gets visually weaker the lower the health 
- [ ] Destroyed Earth art
- [X] Tons of effects?!?! (particles, screen shake, sounds, shaders, etc)
- [ ] Add scaling difficulty based on something (faster enemies, more bullets?)
- [ ] Biblical accurate angel boss fight with epic music????
- [ ] A portrait for the mc? (probably not tho. idk how to draw)

### Credits
RADIOACTIVE13 palette by Miguel Lucero -- https://lospec.com/palette-list/radioactive13 <br/>
#### Audio
200 Free SFX by Kronbits - https://kronbits.itch.io/freesfx <br/>
Game Sound Effects by Mavin Z - https://marvinz.itch.io/game-sound-fx
#### Shaders
VHS and CRT monitor effect by pend00 - godotshaders.com/shader/VHS-and-CRT-monitor-effect
Teleport effect by pend00 - https://godotshaders.com/shader/teleport-effect/
