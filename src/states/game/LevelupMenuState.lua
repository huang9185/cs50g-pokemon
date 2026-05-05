LevelupMenuState = Class{__includes = BaseState}

function LevelupMenuState:init(pokemonHP, pokemonAttack, 
    pokemonDefense, pokemonSpeed,
    hp, attack, defense, speed,
    onClose)
    
    self.x = VIRTUAL_WIDTH/2-128
    self.y = VIRTUAL_HEIGHT/2 - 64
    self.width = 256
    self.height = 128

    -- Display a menu showing level up details before fading away
    self.panel = Panel(self.x, self.y, self.width, self.height)
    self.selection = Selection{
        items = {
            {text='HP: '..tostring(pokemonHP-hp)..' + '..tostring(hp)..' = '..tostring(pokemonHP)},
            {text='Attack: '..tostring(pokemonAttack-attack)..' + '..tostring(attack)..' = '..tostring(pokemonAttack)},
            {text='Defense: '..tostring(pokemonDefense-defense)..' + '..tostring(defense)..' = '..tostring(pokemonDefense)},
            {text='Speed: '..tostring(pokemonSpeed-speed)..' + '..tostring(speed)..' = '..tostring(pokemonSpeed)},
        },
        forLevelup = true,
        x = self.x,
        y = self.y,
        height = self.height,
        width = self.width
    }

    self.onClose = onClose
end

function LevelupMenuState:update(dt)
    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        gStateStack:pop()
        self.onClose()
    end
end

function LevelupMenuState:render()
    self.panel:render()
    self.selection:render()
end