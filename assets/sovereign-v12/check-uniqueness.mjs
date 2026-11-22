import sharp from 'sharp';import{createHash}from'node:crypto';
for(const [id,rows]of[['base-travel',8],['air-travel-opened',6],['base-sword-combos',6],['base-commands',6],['air-sword-combos',6],['air-commands',6],['base-preparations',6],['air-preparations',6],['weary-throne',2],['metamorphosis',2],['coronation',2]]){
 const hashes=[];for(let i=0;i<rows*6;i++){const b=await sharp('godot/art/'+id+'-v12.png').extract({left:i%6*320,top:Math.floor(i/6)*320,width:320,height:320}).raw().toBuffer();hashes.push(createHash('sha256').update(b).digest('hex'));}
 const unique=[];for(let i=0;i<hashes.length;i+=id.includes('preparations')||id==='weary-throne'?6:12)unique.push(new Set(hashes.slice(i,i+(id.includes('preparations')||id==='weary-throne'?6:12))).size);
 console.log(id,unique);
}
