-- pelao_core | servidor
-- Ejemplo mínimo y moderno usando ox_lib + oxmysql + Qbox.

-- Acceso al objeto principal de Qbox
local QBX = exports.qbx_core

-- Log en consola al arrancar
AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    print('^2[pelao_core]^7 recurso iniciado correctamente.')
end)

-- Callback de ejemplo: devuelve la hora del servidor al cliente
lib.callback.register('pelao_core:getServerTime', function(source)
    return os.date('%H:%M:%S')
end)

-- Ejemplo de consulta a la base de datos (oxmysql).
-- Devuelve cuántos personajes hay registrados (tabla de Qbox: players).
lib.addCommand('jugadores', { help = 'Cuenta personajes registrados', restricted = 'group.admin' }, function(source)
    local count = MySQL.scalar.await('SELECT COUNT(*) FROM players')
    print(('^3[pelao_core]^7 Personajes en la BD: %s'):format(count or 0))
end)
