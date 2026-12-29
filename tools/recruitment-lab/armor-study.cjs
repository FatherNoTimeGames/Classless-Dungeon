'use strict'
// Sensitivity study, not a live combat simulation. Run with node armor-study.cjs.
const assert = require('node:assert/strict')
const {templates, growth} = require('./dist/math.js')
const splits = {
  Sword:[.7,.3,0,0,0,0,0], Shield:[.3,0,.7,0,0,0,0],
  TwoHanded:[.7,0,.3,0,0,0,0], Heavy:[.7,0,.3,0,0,0,0],
  Medium:[0,0,.7,.3,0,0,0], Light:[0,0,0,.7,0,.3,0],
  ReversedHeavy:[.3,0,.7,0,0,0,0]
}
// One completed level per trained skill immediately before each character gain.
// Slope sets the incremental increase in cost in units of level 1 -> 2.
function career({base=templates.Reference, level=20, support='TwoHanded', armor='Heavy',
                 weight=1, k=.1, slope=.1, weaponOnly=false}) {
  const current=base.slice(), bonus=base.map(()=>0)
  for(let i=0;i<level-1;i++) {
    const credit=k*(1+i*slope)
    for(let j=0;j<base.length;j++) {
      const extra=weaponOnly?0:splits[support][j]+weight*splits[armor][j]
      bonus[j]+=credit*(splits.Sword[j]+extra)
      current[j]+=(base[j]+bonus[j])/(current[j]+5)
    }
  }
  return current
}
function damage([str,dex],base=22,strSlope=1) {
  return base*(.7*(10+strSlope*(str-10))+.3*dex)/10
}
const percent=x=>(100*x).toFixed(2)+'%'
function compare(opts, strSlope=1) {
  const h=career(opts), l=career({...opts,armor:'Light'})
  const base=opts.support==='Shield'?12.5:22
  const a=damage(h,base,strSlope), b=damage(l,base,strSlope)
  return [h[0],l[0],a,b].map(x=>x.toFixed(2)).concat(percent(a/b-1))
}
for(const base of Object.values(templates)){
  for(const level of [1,5,10,20]){
    const ref=growth({base,skill:'Sword',plan:'Single',rate:1},level,.1).at(-1)
    assert.deepEqual(career({base,level,slope:0,weaponOnly:true}),ref)
    assert.deepEqual(career({base,level,weight:0}),career({base,level,weight:0,armor:'Light'}))
  }
}
assert.equal(damage([20,10],20),34)
assert.equal(damage([25,10],20),41)
console.log('Heavy / Light STR, raw hit and premium')
for(const support of ['TwoHanded','Shield']){
  for(const options of [{level:5},{level:10},{level:20},{weight:.5},{weight:.25},
       {armor:'ReversedHeavy'},{slope:0},{slope:.2},{k:.05},{k:.2}]){
    console.log(support,options,...compare({support,...options}))
  }
  console.log(support,'half STR slope around pivot 10',...compare({support},.5))
}
for(const weight of [1,.5,.25]){
  const premiums=[]
  for(let str=3;str<=10;str++) for(let dex=3;dex<=10;dex++){
    const base=[str,dex,7,9,3,4,5]
    const hit=armor=>damage(career({base,weight,armor}))
    premiums.push(hit('Heavy')/hit('Light')-1)
  }
  console.log('64 starting STR/DEX combinations, armor weight',weight,
              percent(Math.min(...premiums)),percent(Math.max(...premiums)))
}
// Conditional on reaching the Block roll. All proposed values exploratory.
for(const str of [10,20,30]){
  for(const shield of [false,true]){
    const chance=shield ? .25 : .10
    const mitigation=.30+.005*str+(shield ? .05 : 0)
    console.log({str,shield},'blocked fraction',percent(mitigation),
                'mean reduction',percent(chance*mitigation))
  }
}
for(const armor of ['Heavy','Medium','Light']){
  for(const weight of [1,.5,.25]){
    const [str,dex,vit,agi,,wis]=career({armor,weight})
    console.log(armor,weight,'STR HP dodge from AGI WIS',
      str.toFixed(2),(150+10*vit).toFixed(2),percent(.015*agi),wis.toFixed(2))
  }
}
// For 1000 eligible incoming attacks, how many successes generate practice?
// Illustrative independent rolls, no guaranteed hits, bypasses or status effects.
for(const dodge of [.10,.40]){
  const parry=.10
  for(const block of [.10,.25]){
    const reach=(1-dodge)*(1-parry)
    const successes=[dodge,(1-dodge)*parry,reach*block]
    console.log('Expected Dodge, Parry, Block successes per 1000',successes.map(x=>Number((1000*x).toFixed(2))))
    assert(Math.abs(successes.reduce((a,b)=>a+b,0)+reach*(1-block)-1)<1e-10)
  }
}

// Expected damage before armor. A successful roll ends the sequence.
function meanHit(block, sorted) {
  const rolls = [[.20,0],[.10,0],[block,50]]
  if (sorted) rolls.sort((a,b)=>b[0]-a[0])
  let remaining=1, damage=0
  for(const [chance,onSuccess] of rolls) {
    damage+=remaining*chance*onSuccess
    remaining*=1-chance
  }
  return damage+100*remaining
}
for(const b of [.19,.21,.30]){
  console.log('Block, fixed order, highest first',b,meanHit(b,false).toFixed(2),meanHit(b,true).toFixed(2))
}
assert(meanHit(.21,true)>meanHit(.19,true))
assert(meanHit(.21,false)<meanHit(.19,false))
// Fixtures have unique highest final chances. Ties remain open.
function practice(event) {
  if (!event.qualifies) return []
  return [event.target, ...event.observers].map(person => {
    const best = Object.entries(person.defenses).reduce((a,b)=>a[1]>b[1]?a:b)
    return [person.name,best[0]]
  })
}
const attack = {
  qualifies:true,
  target:{name:'Tank',defenses:{Dodge:10,Parry:15,Block:25}},
  observers:[{name:'Rogue',defenses:{Dodge:35,Parry:15,Block:5}}]
}
for(const outcome of ['failed block','partial block','full avoidance']){
  const earned=practice({...attack,outcome})
  assert.deepEqual(earned,[['Tank','Block'],['Rogue','Dodge']])
  console.log(outcome,earned)
}
assert.deepEqual(practice({...attack,qualifies:false}),[])

// Proposed alternative. One award per character per qualifying enemy action.
// All three skills are eligible in this fixture. Ties and bypasses remain open.
function splitPractice(person, targets, observerRate=.5){
  const direct=targets.has(person.name)
  const best=Object.entries(person.defenses).reduce((a,b)=>a[1]>b[1]?a:b)[0]
  const primary=targets.get(person.name) || best
  const budget=direct?100:100*observerRate
  return Object.keys(person.defenses).map(skill=>budget*(skill === primary ? .6 : .2))
}
const tank=attack.target, rogue=attack.observers[0]
const single=new Map([['Tank',null]])
const area=new Map([['Tank','Parry'],['Rogue','Block'],['A',null],['B',null],['C',null]])
assert.deepEqual(splitPractice(tank,single),[20,20,60])
assert.deepEqual(splitPractice(rogue,single),[30,10,10])
assert.deepEqual(splitPractice(tank,area),[20,60,20])
assert.deepEqual(splitPractice(rogue,area),[20,20,60])
for(const rate of [.25,.5]){
  const totals=[tank,rogue].map(person=>9*sumXP(person,single,rate)+sumXP(person,area,rate))
  console.log('Observer rate, tank and rogue XP',rate,totals)
}
function sumXP(person,targets,rate){
  return splitPractice(person,targets,rate).reduce((a,b)=>a+b,0)
}
// Starting roll chances stay fixed. Expected shares with first-success resolution.
const chances=[.10,.15,.25]
const outcomes=['Dodge','Parry','Block',null]
let remaining=1
const expected=[0,0,0]
outcomes.forEach((skill,i)=>{
  const probability=remaining*(chances[i]??1)
  remaining-=probability
  splitPractice(tank,new Map([['Tank',skill]])).forEach((v,j)=>expected[j]+=v*probability)
})
assert(Math.abs(expected.reduce((a,b)=>a+b,0)-100)<1e-8)
console.log('Expected tank Dodge, Parry, Block XP',expected)

// Hypothetical post-Accuracy chances above current caps, for stress testing only.
const veteran={name:'Veteran',defenses:{Dodge:30,Parry:40,Block:60}}
const shares=[0,0,0]
let pending=1
outcomes.forEach(skill=>{
  const probability=pending*(skill?veteran.defenses[skill]/100:1)
  pending-=probability
  splitPractice(veteran,new Map([[veteran.name,skill]])).forEach((xp,j)=>shares[j]+=probability*xp)
  console.log(skill||'Full hit',percent(probability))
})
assert.deepEqual(shares.map(x=>Number(x.toFixed(1))),[32,31.2,36.8])
console.log('Veteran XP',shares)

// Defense source audit. Percentage points throughout. No assumed drop rates.
function defenseSources(level,base=templates.Reference) {
  const light=career({base,level,armor:'Light',support:'Shield'})
  const heavy=career({base,level,armor:'Heavy',support:'Shield'})
  return {
    Dodge:1.5*light[3]+.5*level,
    Parry:level*(.25+.0125*heavy[1]), // experimental DEX scaling
    Block:5+.5*level,
    Shielded:5+.5*level+15 // illustrative shield and shield training together
  }
}
function effectiveDefense(type,raw,cap,accuracy,rate=.5) {
  const capped=Math.min(raw,cap)
  if(type==='Block') return capped
  const chance=capped-rate*accuracy
  return type==='Dodge'?Math.max(5,Math.min(95,chance)):Math.max(0,chance)
}
for(const level of [1,10,20]) console.log('Before caps and Accuracy',level,defenseSources(level))
for(const [type,raw] of Object.entries(defenseSources(20))) {
  const sweep=Array.from({length:8},(_,i)=>defenseSources(20,[8,i+3,7,i+3,3,4,5])[type])
  console.log(type,'range',Math.min(...sweep),Math.max(...sweep),'gap to 40/55/70',
    [40,55,70].map(cap=>Math.max(0,cap-raw)))
}
for(const type of ['Dodge','Parry','Block']) {
  for(const raw of [15,40,55,65,70]) {
    const roll=(cap,rate)=>effectiveDefense(type,raw,cap,20,rate)
    console.log(type,raw,'old rate at 70',roll(70,1),'half rate at 40/55/70',
      [40,55,70].map(cap=>roll(cap,.5)))
    if(raw<=40) assert.equal(roll(40),roll(70))
    assert.ok(roll(70)>=roll(55) && roll(55)>=roll(40))
  }
}
assert.equal(effectiveDefense('Dodge',70,70,20),60)
assert.equal(effectiveDefense('Parry',15,70,20),5)
assert.equal(effectiveDefense('Block',70,70,20),70)
// Isolate the contribution of defensive practice while preserving attribute growth.
for(const level of [1,10,20]) {
  const agi=career({level,support:"Shield",armor:"Light"})[3]
  const dex=career({level,support:"Shield",armor:"Heavy"})[1]
  const trained={
    Dodge:agi+.5*level+.5*level, // Light Armor and Dodge practice
    Parry:level*(1+.05*dex),
    Shielded:5+level+15
  }
  console.log('Trial at',level,trained)
  for(const [type,raw] of Object.entries(trained)) {
    assert.ok(raw>0 && raw<100)
    if(level===20) console.log(type,'effective against 20 Accuracy',
      effectiveDefense(type==='Shielded'?'Block':type,raw,40,20),'extra to 70',70-raw)
  }
}

// Candidate: base is the level-one intercept, independent of training and gear.
function baseChances(agi,dex) {
  return {Dodge:agi,Parry:dex,Block:5}
}
for(const stat of [3,6,9,10,20]) {
  console.log('Attribute only',stat,baseChances(stat,stat))
  assert.equal(baseChances(stat+1,stat).Parry,stat)
  assert.equal(baseChances(stat,stat+1).Dodge,stat)
}
assert.deepEqual(baseChances(9,6),{Dodge:9,Parry:6,Block:5})
// Isolate one defense per run. Gear is a net bonus in points, not a drop schedule.
for(const type of ['Dodge','Parry','Block']) {
  const first=[null,null,null]
  for(let level=1;level<=20;level++) {
    const stats=career({level,support:'Shield',armor:type==='Dodge'?'Light':'Heavy'})
    const base=baseChances(stats[3],stats[1])[type]
    const steps=level-1
    const trained=base+steps+(type==='Dodge' ? 0.5*steps : 0)
    const equipped=trained+(type==='Block'?15:0)
    const cap=40+15*steps/19
    const totals=[0,1,2].map((rate,i)=>{
      const raw=equipped+rate*steps
      if(raw>=cap && first[i]===null) first[i]=level
      return +raw.toFixed(2)
    })
    if([1,10,15,20].includes(level)) console.log(type,level,base.toFixed(2),trained.toFixed(2),totals,cap.toFixed(2))
    if(level===1) assert.equal(base,trained)
    if(level===20) assert.equal(cap,55)
  }
  console.log('First cap',type,first)
}
