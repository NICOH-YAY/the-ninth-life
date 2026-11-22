// AI-use disclosure: original Higgsfield sprite poses registered to pale feline paws and a fixed native pixel lattice.
import sharp from 'sharp';import{readFile,writeFile}from'node:fs/promises';import{createHash}from'node:crypto';
const id=process.argv[2],rows=Number(process.argv[3]),target=Number(process.argv[4]||148),cell=320,cw=id==='held-heart'?384:320,ch=320,foot=id==='held-heart'?244:280,anchor=cw/2;
const bootAlpha=!["weary-throne","metamorphosis","coronation","held-heart"].includes(id);
const input='assets/sovereign-v12/'+id+'-original.png',m=await sharp(input).metadata(),{data:all}=await sharp(input).ensureAlpha().raw().toBuffer({resolveWithObject:true});
const counts=[];for(let y=0;y<m.height;y++){let n=0;for(let x=0;x<m.width;x++)if(all[(y*m.width+x)*4+3]>=160)n++;counts.push(n);}
const bounds=[0];for(let r=1;r<rows;r++){const ideal=r*m.height/rows,a=Math.floor(ideal-m.height/rows*.18),b=Math.ceil(ideal+m.height/rows*.18);let min=Infinity;for(let y=a;y<=b;y++)min=Math.min(min,counts[y]);let best=ideal,dist=Infinity;for(let y=a;y<=b;y++)if(counts[y]<=min+2&&Math.abs(y-ideal)<dist){best=y;dist=Math.abs(y-ideal);}bounds.push(Math.round(best));}bounds.push(m.height);
const refRow=Number(process.argv[5]||0),refCol=Number(process.argv[6]||0),refTop=bounds[refRow],refLeft=Math.round(refCol*m.width/6);
const sw=Math.round(m.width/6),rh=bounds[refRow+1]-refTop,pale=(r,g,b)=>Math.max(r,g,b)>125&&Math.max(r,g,b)-Math.min(r,g,b)<Math.max(r,g,b)*.40;
let top=rh,bottom=0,hx=0,hn=0;
for(let y=0;y<rh;y++)for(let x=Math.floor(sw*.38);x<sw*.80;x++){const i=((y+refTop)*m.width+x+refLeft)*4;if(all[i+3]<160||!pale(all[i],all[i+1],all[i+2]))continue;if(y<rh*.38){top=Math.min(top,y);hx+=x;hn++;}}
const faceMask=new Uint8Array(sw*rh),faceParts=[];
for(let y=0;y<rh*.4;y++)for(let x=Math.floor(sw*.35);x<sw*.8;x++){const i=((y+refTop)*m.width+x+refLeft)*4,mx=Math.max(all[i],all[i+1],all[i+2]),mn=Math.min(all[i],all[i+1],all[i+2]);if(all[i+3]>=160&&mn>140&&mx-mn<mx*.25)faceMask[y*sw+x]=1;}
for(let p=0;p<faceMask.length;p++){if(faceMask[p]!==1)continue;const queue=[p],points=[];faceMask[p]=2;while(queue.length){const q=queue.pop();points.push(q);const x=q%sw,y=Math.floor(q/sw);for(let yy=y-1;yy<=y+1;yy++)for(let xx=x-1;xx<=x+1;xx++){if(xx<0||xx>=sw||yy<0||yy>=rh)continue;const k=yy*sw+xx;if(faceMask[k]===1){faceMask[k]=2;queue.push(k);}}}if(points.length>10)faceParts.push(points);}
faceParts.sort((a,b)=>b.length-a.length);if(!faceParts.length)throw Error('No connected ivory feline face');top=Math.min(...faceParts[0].map(p=>Math.floor(p/sw)));
const head=hn?hx/hn:sw*.60;
for(let y=Math.floor(rh*.64);y<rh;y++)for(let x=Math.floor(head-sw*.13);x<head+sw*.13;x++){const i=((y+refTop)*m.width+x+refLeft)*4;if(all[i+3]>=160&&(bootAlpha||pale(all[i],all[i+1],all[i+2])))bottom=Math.max(bottom,y);}
if(bottom<=top)throw Error('Pale body reference absent');const scale=target/(bottom-top+1),lw=2*Math.round(sw*scale/4),ratio=lw*2/sw;
const pieces=[],frames=[];for(let r=0;r<rows;r++)for(let c=0;c<6;c++){const left=Math.round(c*m.width/6),right=Math.round((c+1)*m.width/6),sy=bounds[r],sh=bounds[r+1]-sy,w=lw,h=Math.round(sh/(right-left)*lw);
const{data}=await sharp(input).extract({left,top:sy,width:right-left,height:sh}).resize(w,h,{fit:'fill',kernel:'nearest'}).ensureAlpha().raw().toBuffer({resolveWithObject:true});
for(let i=0;i<data.length;i+=4){data[i+3]=data[i+3]>=160?255:0;if(!data[i+3])data.fill(0,i,i+4);}
const center=head/sw*w;let paw=-1;for(let y=Math.floor(h*.60);y<h;y++)for(let x=Math.max(0,Math.floor(center-w*.13));x<Math.min(w,center+w*.13);x++){const i=(y*w+x)*4;if(data[i+3]&&(bootAlpha||pale(data[i],data[i+1],data[i+2])))paw=Math.max(paw,y);}
if(paw<0)paw=Math.round(bottom/rh*h);const ox=Math.round((anchor-center*2)/2)*2,oy=foot-paw*2;
const out=Buffer.alloc(cw*ch*4);let clip=0,n=0,xmin=cw,xmax=-1,ymin=ch,ymax=-1;
for(let y=0;y<h;y++)for(let x=0;x<w;x++){const i=(y*w+x)*4;if(!data[i+3])continue;for(let yy=0;yy<2;yy++)for(let xx=0;xx<2;xx++){const dx=ox+x*2+xx,dy=oy+y*2+yy;if(dx<0||dx>=cw||dy<0||dy>=ch){clip++;continue;}data.copy(out,(dy*cw+dx)*4,i,i+4);n++;xmin=Math.min(xmin,dx);xmax=Math.max(xmax,dx);ymin=Math.min(ymin,dy);ymax=Math.max(ymax,dy);}}
const png=await sharp(out,{raw:{width:cw,height:ch,channels:4}}).png({palette:true,colours:32,dither:0}).toBuffer();pieces.push({input:png,left:c*cw,top:r*ch});frames.push({row:r,col:c,foot:[anchor,foot],palePawSource:[center,paw],fullArtBounds:[xmin-anchor,ymin-foot,xmax-xmin+1,ymax-ymin+1],opaque:n,clipped:clip});
}
const output='godot/art/'+id+'-v12.png';await sharp({create:{width:cw*6,height:ch*rows,channels:4,background:'#00000000'}}).composite(pieces).png().toFile(output);
await writeFile('assets/sovereign-v12/'+id+'-geometry.json',JSON.stringify({input,output,source:[m.width,m.height],grid:[6,rows],cell:[cw,ch],foot:[anchor,foot],bodyHeight:target,registration:{paleSourceHead:[head,top],paleSourceFoot:bottom,sourceBodyHeight:bottom-top+1,uniformScale:ratio,logicalWidth:lw,method:'Largest connected low-saturation WHITE FACE component measures ear/fur top (disconnected champagne crown highlights excluded); Boot corridor alpha includes dark toes/shadows for battle actors; accepted narrative composites retain their pale anatomical landmark registration. Low-left sword and outer-right tail excluded. One neutral reference scale per sheet; no per-pose fitting.'},rowBounds:bounds,sha256:createHash('sha256').update(await readFile(output)).digest('hex'),frames},null,2));console.log(JSON.stringify({id,target,scale:ratio,clipped:frames.reduce((n,f)=>n+f.clipped,0)}));
