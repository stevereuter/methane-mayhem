# functions
def fn @checkGameState(@state) = (@gameState and @state) = @state
def fn @addGameState(@state) = @gameState or @state
def fn @removeGameState(@state) = @gameState and (not @state)
def fn @getColumn(@index) = @index - int(@index / 8) * 8

# variables
# start with the most important ones in the main game loop
let x = .
let y = .
# game board types
let @empty = .
let @pipeUp = 1
let @pipeRight = 2
let @pipeDown = 4
let @pipeLeft = 8
let @growing = 16
let @tree = 32
let @rock = 64
# effects, 
let @burning = 128
let @cow = 256
let @invincible = 512
let @destroy = 1024
let @move = 2048
let @rotate = 4096
let @large = 8192
let @explosion = @destroy + @large
# not usable = 16384
# NOTE: there is no 16th bit as that is used for the sign in C64 BASIC
# NOTE: the idea here being that an item would contain the affected type and effect, so the giddy up would be 2048+16 (move cow), the axe would be 1024+32 (destroy tree), and the cone would be 4096+16+32 (blocked cow and tree)

let i = .
let r = .
let @pipeExit = .
let @nextIndex = .
let @checkTile = .
let @requiredConnection = .
let @column = .
let @connectionStartPosition = .
let @connectionEndPosition = .
let @selectedItemKey = .
let @selectedItem = .
let @previousItem = .
let @newItem = .
let @joystickInput = 31
let @port2Register = 56320
let @fireOn = .
let @directionUp = .
let @directionDown = .
let @directionLeft = .
let @directionRight = .
let @joystickIdle = -1
let @keyInput$ = ""
let @isSidebar = .

let @gameLoop = .
let @currentPlayerPosition = .
let @selectedSidebarIndex = .
let @direction = .
let @nextItemKey = .
let @nextValue = .
let @drawTo = .
let @clearTo = .
let @moved = .
let a = .
let b = .
let c = .
let @ufoTarget = -1
let @toolCount = .
let @borderColor = 53280
let @voice1 = 54272
let @voice2 = 54279
let @voice3 = 54286
let @soundOptions = 54293

# game states
let @level = 1
let @gameState = .
let @gameStateLeaking = 1
let @gameStatePanicking = 2
let @gameStateMeteor = 4
let @gameStateUfoAbduction = 8
let @gameStateAlienInvasion = 16
let @gameStateComplete = 32
let @gameStateOver = 64
let @gameStateChallengeMode = 128
let @gameStateLeakExplosion = 256

let @loopMax = 60000
let @feeder$ = ""
let @timer = 15
let @seed = .
let @animationColor = .
let @animationX = .
let @animationY = .
let @animateToX = .
let @animateToY = .
let @diffX = .
let @diffY = .
let @nextKey = .
let @fireIndex = -1
let @cowMovePercent = .7
let @treeGrowPercent = .5
let @catastrophePercent = .
# starting registers for sprite 0
let @spriteReg = 53240
let @spriteRegX = 53248
let @spriteRegY = 53249
let @spriteColor = 53287
let @currentSprite = .
let @selectorSpriteColor = @spriteColor + 1
let @isMeteor = .
# sprite flags, bit for each sprite
let @spritesEnabled = 53269
let @spriteDoubleX = 53277
let @spriteDoubleY = 53271
let @spriteScreenRight = 53264
# sprite date pointers starting at 57344 (x-49152)/64 = y
let @spriteSelector = 128
let @spriteMeteor = @spriteSelector + 1
# let @spriteMeteor2 = @spriteSelector + 2
let @spriteFire = @spriteSelector + 3
# let @spriteFire2 = @spriteSelector + 4
let @spriteTreeGrow = @spriteSelector + 5
# let @spriteTreeGrow2 = @spriteSelector + 6
let @spriteUFO = @spriteSelector + 7
let @spriteBeam = @spriteSelector + 8
# let @spriteBeam2 = @spriteSelector + 9
let @spritePoof = @spriteSelector + 10
# let @spritePoof2 = @spriteSelector + 11
# let @spritePoof3 = @spriteSelector + 12
let @spriteGas = @spriteSelector + 13
#let @spriteGas2 = @spriteSelector + 14
let @spriteCow = @spriteSelector + 15
# animation variables
let @twoFrameAnimation = .

# arrays
dim @colorPulse(6)
    @colorPulse(0) = 1
    @colorPulse(1) = 15
    @colorPulse(2) = 12
    @colorPulse(3) = 11
    @colorPulse(4) = 12
    @colorPulse(5) = 15

# game board, 8x7 grid for 56 total cells
dim @gameBoard(56)
dim @gameSidebar(4)
# items
dim @itemValues(21)
# board tiles
dim @itemTiles$(21)
# explotion positions
dim @explosionPositions(5)

dim @levelItems(4)
    # cow
    @levelItems(0) = 8
    # tree
    @levelItems(1) = 7
    # rock
    @levelItems(2) = 9
    # alien cow
    @levelItems(3) = 20

dim @levelTools(7)
    #rotate
    @levelTools(0) = 15
    @levelTools(1) = 16
    # giddy up
    @levelTools(2) = 10
    # axe
    @levelTools(3) = 12
    # match (level 1)
    @levelTools(4) = 18
    # pick axe (level 2)
    @levelTools(5) = 11
    # dynamite 
    @levelTools(6) = 19


dim @selectorSpritePointer(19)
    @selectorSpritePointer(0) = @spriteSelector
    @selectorSpritePointer(1) = @spriteSelector + 16
    @selectorSpritePointer(2) = @spriteSelector + 17
    @selectorSpritePointer(3) = @spriteSelector + 18
    @selectorSpritePointer(4) = @spriteSelector + 19
    @selectorSpritePointer(5) = @spriteSelector + 20
    @selectorSpritePointer(6) = @spriteSelector + 21
    @selectorSpritePointer(10) = @spriteSelector + 22
    @selectorSpritePointer(11) = @spriteSelector + 23
    @selectorSpritePointer(12) = @spriteSelector + 24
    @selectorSpritePointer(15) = @spriteSelector + 25
    @selectorSpritePointer(16) = @spriteSelector + 26
    @selectorSpritePointer(18) = @spriteSelector + 27
    @selectorSpritePointer(19) = @spriteSelector + 28

dim @gameStats%(6)
    # 0 score
    # 1 pipes placed
    # 2 starting cows
    # 3 starting trees
    # 4 starting rocks
    # 5 pipes connected

# all item images
# empty
    @itemTiles$(0) = "   {down}{3 left}   {down}{3 left}   "
    @itemValues(0) = @empty
# pipe vertical
    @itemTiles$(1) = "{brn} {36} {down}{3 left} {36} {down}{3 left} {36} "
    @itemValues(1) = @pipeUp + @pipeDown
# pipe horizontal
    @itemTiles$(2) = "{brn}   {down}{3 left}{35}{35}{35}{down}{3 left}   "
    @itemValues(2) = @pipeLeft + @pipeRight
# pipe corner down right
    @itemTiles$(3) = "{brn}   {down}{3 left} {221}{35}{down}{3 left} {36} "
    @itemValues(3) = @pipeDown + @pipeRight
# pipe corner down left
    @itemTiles$(4) = "{brn}   {down}{3 left}{35}{64} {down}{3 left} {36} "
    @itemValues(4) = @pipeDown + @pipeLeft
# pipe corner up right
    @itemTiles$(5) = "{brn} {36} {down}{3 left} {37}{35}{down}{3 left}   "
    @itemValues(5) = @pipeUp + @pipeRight
# pipe corner up left
    @itemTiles$(6) = "{brn} {36} {down}{3 left}{35}{38} {down}{3 left}   "
    @itemValues(6) = @pipeUp + @pipeLeft
# tree
    @itemTiles$(7) = "{green}{192}{193}{194}{down}{3 left}{208}{209}{210}{down}{3 left}{lightgreen}{160}{161}{162}"
    @itemValues(7) = @tree
# cow
    @itemTiles$(8) = "{brn}{195}{196}{32}{down}{3 left}{211}{212}{213}{down}{3 left}{blk}{163}{brn}{164}{165}"
    @itemValues(8) = @cow
# rock
    @itemTiles$(9) = "{brn}{198}{199}{200}{down}{3 left}{214}{215}{216}{down}{3 left}{166}{167}{168}"
    @itemValues(9) = @rock
# giddy up
    @itemTiles$(10) = "{grn}{201}{brn}{202}{grn}{203}{down}{3 left}{brn}{217}{218}{white}{219}{down}{3 left}{grn}{169}{brn}{170}{grn}{171}"
    @itemValues(10) = @move + @cow
# pick axe
    @itemTiles$(11) = "{white}{61}{62}{63}{down}{3 left}{blk}{43}{60}{white}{207}{down}{3 left}{blk}{175}{44}{white}{223}"
    @itemValues(11) = @destroy + @rock
# axe
    @itemTiles$(12) = "{white}{32}{58}{59}{down}{3 left}{blk}{43}{60}{white}{183}{down}{3 left}{blk}{175}{44}{32}"
    @itemValues(12) = @destroy + @tree
# start
    @itemTiles$(13) = "{brn}   {down}{4 left}{35}   {down}{3 left}   "
    @itemValues(13) = .
# end
    @itemTiles$(14) = "{brn}   {down}{3 left}   {35}{down}{4 left}   "
    @itemValues(14) = .
# rotate right
    @itemTiles$(15) = "{grn}{204}{173}{206}{down}{3 left}{222}{32}{220}{down}{3 left}{172}{205}{174}"
    @itemValues(15) = @rotate + @pipeRight
# rotate left
    @itemTiles$(16) = "{grn}{204}{205}{206}{down}{3 left}{220}{32}{222}{down}{3 left}{172}{173}{174}"
    @itemValues(16) = @rotate + @pipeLeft
# baby tree
    @itemTiles$(17) = "{3 32}{down}{3 left}{3 32}{down}{3 left}{32}{lightgreen}{176}{32}"
    @itemValues(17) = @tree + @growing
# match
    @itemTiles$(18) = "{32}{blk}{43}{red}{177}{down}{3 left}{blk}{43}{60}{44}{down}{3 left}{175}{44}{32}"
    @itemValues(18) = @tree + @burning
# dynamite
    @itemTiles$(19) = "{32}{red}{181}{lightgrey}{182}{down}{3 left}{red}{181}{179}{180}{down}{3 left}{178}{180}{32}"
    @itemValues(19) = @destroy + @large
# alien cow
    @itemTiles$(20) = "{grey}{195}{196}{32}{down}{3 left}{211}{212}{213}{down}{3 left}{blk}{163}{grey}{164}{165}"
    @itemValues(20) = @cow + @invincible
# burning tree
    @itemTiles$(21) = "{red}{192}{193}{194}{down}{3 left}{208}{209}{210}{down}{3 left}{pink}{160}{161}{162}"
    @itemValues(21) = @tree + @burning
