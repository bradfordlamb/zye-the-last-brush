import {readFileSync} from 'node:fs';
import assert from 'node:assert/strict';
const source=readFileSync(new URL('../index.html',import.meta.url),'utf8');
const start=source.indexOf('const nav={'), end=source.indexOf('function removeEnemy',start);
assert.ok(start>=0&&end>start,'Navigation code found');
class Vector3 { constructor(x=0,y=0,z=0){Object.assign(this,{x,y,z})} }
const T={Vector3,MathUtils:{clamp:(n,a,b)=>Math.min(b,Math.max(a,n))}};
const box=(x1,z1,x2,z2)=>({min:{x:x1,z:z1,y:0},max:{x:x2,z:z2,y:1.22}});
const cover=[box(6.225,13.975,8.275,18.025),box(-8.225,26.975,-6.175,31.025)];
const moveGround=(p,delta,radius)=>{for(const axis of ['x','z']){const prev=p[axis];p[axis]+=delta[axis];if(cover.some(b=>p.x>b.min.x-radius&&p.x<b.max.x+radius&&p.z>b.min.z-radius&&p.z<b.max.z+radius))p[axis]=prev}};
const {walkEnemy,groundLine}=new Function('T','cover','moveGround',source.slice(start,end)+'\nreturn {walkEnemy,groundLine}')(T,cover,moveGround);
for(const [x,from,to] of [[6.86,20.2,6.1],[-6.86,23.6,32.4]]){
 const en={g:{position:new Vector3(x,0,from),rotation:{y:0}},speed:1.6};
 assert.equal(groundLine(x,from,x,to,.28),false,'fixture is obstructed');
 const d0=Math.abs(to-from);let steps=0;
 while(Math.hypot(x-en.g.position.x,to-en.g.position.z)>1.65&&steps++<450){
   const {x:px,z:pz}=en.g.position;
   walkEnemy(en,new Vector3(x-px,0,to-pz),.045,.28);
   assert.ok(Math.hypot(en.g.position.x-px,en.g.position.z-pz)<=.073,'no teleport');
 }
 assert.ok(steps>0&&steps<450,'blocked route was recovered; initial distance '+d0);
 console.log('PASS vehicle detour',x,from,to,'steps',steps);
}
