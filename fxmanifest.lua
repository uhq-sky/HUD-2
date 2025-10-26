fx_version 'cerulean'
lua54 'yes'
game 'gta5'

ui_page 'html/index.html'

files {
  'html/index.html',
  'html/hud.js',
  'html/style.css',
  'html/assets/images/image.png',
  'html/assets/images/mask.png',
  'html/assets/images/wallet.png',
  'html/assets/images/card.png',
  'html/assets/fonts/Gilroy-Bold.ttf',
  'html/assets/fonts/Gilroy-Medium.ttf',
  'html/assets/fonts/Gilroy-SemiBold.ttf',
  'html/assets/fonts/AGENCYB.TTF'
}

client_script 'client.lua' 
server_script 'server.lua'

dependency '/assetpacks'