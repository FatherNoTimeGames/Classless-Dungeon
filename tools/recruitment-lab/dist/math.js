'use strict'
const stats=['STR','DEX','VIT','AGI','INT','WIS','LCK']
const skills={Sword:[0,1],Shield:[2,0],Bow:[1,0],Crossbow:[1,3],Fire:[4,5],Light:[5,4],Staff:[5,4],Wand:[4,5],Focus:[5,4],Fencer:[3,1],Axe:[0,2],Nature:[5,2],Club:[0,5],Dagger:[1,3],Heavy:[0,2],LightArmor:[3,5]}
const traits=['Cornered','Opportunist','Second Wind','Composed','Retaliatory','Executioner','Protective','Adaptable','Resolute','Resourceful','Methodical']
const roles=['Tank','Melee DPS','Ranged DPS','Magic DPS','Healer']
const weights=[[3,0,5,2,0,0,0],[5,3,0,2,0,0,0],[0,5,0,3,0,0,2],[0,0,0,0,6,3,1],[0,0,1,0,3,6,0]]
const templates={Average:[6,6,6,6,6,6,6],Specialist:[9,6,9,6,3,4,5],Prodigy:[9,8,9,7,5,6,6],Poor:[5,4,5,4,4,5,5],Reference:[8,6,7,9,3,4,5]}
function sum(a){return a.reduce((s,x)=>s+x,0)}
function growth(c,n,k,mode='current'){
 let x=c.base.slice(),bonus=x.map(()=>0),history=[x]
 for(let lv=2;lv<=n;lv++){
  let skill=lv>=c.switchAt&&c.plan!=="Single"?c.next:c.skill
  let [p,q]=skills[skill],v=k*c.rate
  if(c.plan==="Mixed"){let [a,b]=skills[c.next];bonus[a]+=v*.35;bonus[b]+=v*.15;[p,q]=skills[c.skill];v*=.5}
  bonus[p]+=v*.7;bonus[q]+=v*.3
  x=x.map((y,i)=>{
   let b=c.base[i],t=bonus[i]
   if(mode==='old')return y+b/(y+5)+t
   if(mode==='blend')b=6+(b-6)*.5
   return y+(b+t)/(y+5)
  })
  history.push(x)
 }
 return history
}
function random(seed){let v=seed>>>0;return ()=>{v=(v+0x6D2B79F5)>>>0;let t=Math.imul(v^(v>>>15),1|v);t^=t+Math.imul(t^(t>>>7),61|t);return ((t^(t>>>14))>>>0)/4294967296}}
const bands=[[28,34],[35,38],[39,43],[44,46],[47,49],[50,52]]
function roll(r,p){
 let u=r()*100,quality=u<p.chance?5:[5,20,75,95,99].findIndex(x=>x>=(u-p.chance)*99/(100-p.chance))
 const [lo,hi]=bands[quality]
 let total=p.policy==='fixed'?p.center:p.policy==='narrow'?p.center+Math.floor(r()*(2*p.width+1))-p.width:lo+Math.floor(r()*(hi-lo+1))
 total=Math.min(70,Math.max(28,total))
 let attr=Array(7).fill(3)
 for(let j=21;j<total;j++){
  let i=Math.floor(r()*7)
  while(attr[i]===10)i=Math.floor(r()*7)
  attr[i]++
 }
 let scores=weights.map(w=>sum(w.map((v,i)=>v*attr[i])))
 let ties=scores.map((v,i)=>i).filter(i=>scores[i]===Math.max(...scores))
 let best=ties[Math.floor(r()*ties.length)]
 return {attr,total,scores,best,role:best,trait:traits[Math.floor(r()*traits.length)]}
}
function diversify(list,tolerance){
 let counts=roles.map((_,i)=>list.filter(c=>c.best===i).length)
 for(let c of list)c.role=c.best
 let done=new Set()
 while(true){
  let pick,loss=Infinity
  for(let c of list){
   if(done.has(c)||counts[c.role]<=2)continue
   for(let i=0;i<5;i++){
    let cost=c.scores[c.best]-c.scores[i]
    if(counts[i]===0&&cost<=tolerance&&cost<loss){pick=[c,i];loss=cost}
   }
  }
  if(!pick)break
  let [c,i]=pick;counts[c.role]--;counts[i]++;c.role=i;done.add(c)
 }
 return list
}
function group(p,offset=0){
 let r=random(p.seed+Math.imul(offset,2654435761))
 return diversify(Array.from({length:5},()=>roll(r,p)),p.tolerance)
}
function batch(p,count=2000){
 let hist=Array(71).fill(0),before=0,after=0,changes=0,cost=0,prodigy=0,rare=0,tot=0,coverage=roles.map(()=>[0,0])
 for(let i=0;i<count;i++){
  let pool=group(p,i),a=new Set(),b=new Set()
  for(let c of pool){
   hist[c.total]++;tot+=c.total
   a.add(c.best);b.add(c.role)
   if(c.best!==c.role){changes++;cost+=c.scores[c.best]-c.scores[c.role]}
   if(c.total>=50){prodigy++;if(c.trait===p.trait)rare++}
  }
  for(let j of a)coverage[j][0]++
  for(let j of b)coverage[j][1]++
  before+=a.size;after+=b.size
 }
 return {hist,before:before/count,after:after/count,changes,cost,prodigy,rare,mean:tot/(5*count),coverage,count}
}
if(typeof module!=='undefined')module.exports={stats,skills,roles,weights,traits,templates,growth,group,batch,diversify}
