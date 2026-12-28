const assert=require('node:assert/strict')
const {growth,group,batch,templates,traits,diversify}=require('./dist/math.js')
function run(base,rate,k=.1,opts={}){return growth({base,skill:'Sword',rate,plan:'Single',...opts},100,k)}
let ref=run(templates.Reference,0)
const checks={1:templates.Reference,10:[12.76,10.20,11.50,13.99,5.91,7.42,8.84],20:[16.85,13.77,15.34,18.29,8.40,10.34,12.11],30:[20.27,16.75,18.55,21.91,10.49,12.77,14.84],40:[23.27,19.37,21.37,25.08,12.33,14.91,17.23],50:[25.98,21.73,23.92,27.95,13.99,16.83,19.38]}
for(let l in checks)assert.deepEqual(ref[l-1].map(v=>+v.toFixed(2)),checks[l])
let x=run(templates.Average,1,.1,{plan:'Switch',switchAt:3,next:'Light'})
assert.equal(x[1][0],6+6.07/11)
assert.equal(x[2][0],x[1][0]+6.07/(x[1][0]+5))
assert.equal(x[2][5],x[1][5]+6.07/(x[1][5]+5))
let p={policy:'tiered',chance:1,tolerance:6,trait:traits[0],seed:16}
assert.deepEqual(group(p),group(p))
for(let i=0;i<2000;i++){
 let list=group(p,i),base=group({...p,tolerance:0},i)
 assert.equal(list.length,5)
 list.forEach((c,j)=>{assert(c.attr.every(v=>v>=3&&v<=10));assert.deepEqual(c.attr,base[j].attr);assert(c.total>=28&&c.total<=52);assert.equal(c.trait,base[j].trait);assert(c.scores[c.best]-c.scores[c.role]<=6)})
}
let s=batch(p)
assert.equal(s.hist.reduce((a,b)=>a+b),10000)
assert(s.after>=s.before)
assert.equal(batch({...p,chance:0}).prodigy,0)
assert.equal(batch({...p,chance:100}).prodigy,10000)
assert.equal(batch({...p,policy:'fixed',center:42}).hist[42],10000)
console.log('Reference and population checks passed',s)
for(let rate of [1,3]){let a=run(templates.Average,rate),b=run(templates.Prodigy,1);console.log(rate,a[49][0],b[49][0],a[99][0],b[99][0],a.findIndex((r,i)=>r[0]>b[i][0])+1)}
