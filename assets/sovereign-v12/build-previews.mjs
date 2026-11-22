import sharp from 'sharp';
const bg=await sharp('godot/art/arena-night.png').resize(960,540,{kernel:'nearest'}).png().toBuffer();
const base=await sharp('godot/art/base-travel-v12.png').extract({left:0,top:0,width:320,height:320}).png().toBuffer();
const air=await sharp('godot/art/air-travel-opened-v12.png').extract({left:0,top:0,width:320,height:320}).png().toBuffer();
const visitor=await sharp('godot/art/gait-patchwork-v11.png').extract({left:0,top:288,width:144,height:144}).png().toBuffer();
const seated=await sharp('godot/art/weary-throne-v12.png').extract({left:0,top:0,width:320,height:320}).png().toBuffer();
await sharp(bg).composite([{input:base,left:390,top:184},{input:air,left:570,top:128},{input:visitor,left:328,top:354}]).toFile('assets/sovereign-v12/arena-native-contrast-preview.png');
// Throne sits near right edge: clip transparent-padded actor canvas before composition, never runtime body.
const crop=await sharp(seated).extract({left:0,top:0,width:235,height:320}).png().toBuffer();
await sharp(bg).composite([{input:crop,left:725,top:108}]).toFile('assets/sovereign-v12/throne-contact-preview.png');
