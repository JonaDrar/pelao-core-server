-- pelao_core | cliente
-- Ejemplo mínimo y moderno usando ox_lib.

-- Cuando el jugador carga su personaje (evento estándar de Qbox)
RegisterNetEvent('QBX:Client:OnPlayerLoaded', function()
    -- Notificación bonita con ox_lib
    lib.notify({
        title = 'Pelao RP',
        description = Config.WelcomeMessage,
        type = 'success',
        position = 'top',
    })
end)

-- Comando de ejemplo: /coords -> muestra tu posición actual
RegisterCommand('coords', function()
    local coords = GetEntityCoords(cache.ped)
    lib.notify({
        title = 'Coordenadas',
        description = ('x: %.1f  y: %.1f  z: %.1f'):format(coords.x, coords.y, coords.z),
        type = 'inform',
    })
end, false)

-- Ejemplo de callback al servidor (ox_lib): pide la hora del server
RegisterCommand('hora', function()
    local hora = lib.callback.await('pelao_core:getServerTime', false)
    lib.notify({ description = ('Hora del servidor: %s'):format(hora), type = 'inform' })
end, false)
