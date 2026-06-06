fx_version 'cerulean'
game 'gta5'

name 'pelao_core'
author 'Pelao RP'
description 'Recurso base de ejemplo para el servidor Pelao RP (Qbox)'
version '0.1.0'

-- Carga ox_lib en todos los recursos que dependan de este
shared_scripts {
    '@ox_lib/init.lua',
    'shared/config.lua',
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/main.lua',
}

dependencies {
    'ox_lib',
    'qbx_core',
}

lua54 'yes'
