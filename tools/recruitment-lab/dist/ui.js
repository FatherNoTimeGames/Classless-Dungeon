'use strict'
const $=id=>document.getElementById(id),html=(id,s)=>$(id).innerHTML=s,txt=(id,s)=>$(id).textContent=s,val=id=>$(id).value
const num=(id,lo,hi)=>Math.max(lo,Math.min(hi,+val(id)||0)),options=a=>a.map(x=>'<option>'+x+'</option>').join(''),label=(t,id,body)=>'<label>'+t+'<select id="'+id+'">'+options(body)+'</select></label>',number=(t,id,v,l,h,step=1)=>'<label>'+t+'<input type=number inputmode="'+(step<1?'decimal':'numeric')+'" min="'+l+'" max="'+h+'" step="'+step+'" value="'+v+'" id="'+id+'"></label>'
const table=(head,rows)=>'<div class=scroll><table><thead><tr>'+head.map(h=>'<th>'+h+'</th>').join('')+'</tr></thead><tbody>'+rows.map(r=>'<tr>'+r.map(v=>'<td>'+v+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>'
const fmt=x=>x.toFixed(2),pct=x=>(x*100).toFixed(2)+'%',ids=['a','b'],attrNames=['Strength','Dexterity','Vitality','Agility','Intellect','Wisdom','Luck','Total']
html('stat',options(attrNames))
html('weighttable',table(['Role',...stats],roles.map((r,i)=>[r,...weights[i]])))
html('editors',ids.map(id=>'<article><div class=bar><h3 class='+id+'>'+id.toUpperCase()+' · <span id="'+id+'sum"></span></h3><select aria-label="Base template '+id+'" id="'+id+'preset">'+options([...Object.keys(templates),'Custom'])+'</select></div><div class=nums>'+stats.map((x,i)=>number(x,id+i,6,3,10)).join('')+'</div><div class=fields>'+number('XP units / level',id+'rate',1,0,10,.1)+label('Training',id+'plan',['Single','Switch','Mixed'])+label('First skill',id+'skill',Object.keys(skills))+label('Other skill',id+'next',Object.keys(skills))+number('Switch at level',id+'switch',25,2,200)+'</div><p id="'+id+'note"></p></article>').join(''))
let histories,metric,level,params
function base(id,x){x.forEach((v,i)=>$(id+i).value=v)}
function career(id){
 let a=stats.map((x,i)=>Math.round(num(id+i,3,10))),plan=val(id+'plan'),skill=val(id+'skill'),next=val(id+'next'),switchAt=Math.round(num(id+'switch',2,200)),rate=num(id+'rate',0,10)
 $(id+'next').parentElement.hidden=plan==='Single';$(id+'switch').parentElement.hidden=plan!=='Switch'
 txt(id+'sum',sum(a)+' pts')
 const split=k=>k+' · '+skills[k].map((v,i)=>stats[v]+' '+(i?30:70)+'%').join(' / ')
 txt(id+'note',(sum(a)<28?'Below the provisional 28-point minimum. ':'')+split(skill)+(plan==='Single'?'':' · '+split(next)))
 return {base:a,plan,skill,next,switchAt,rate}
}
function veteran(){
 let lead=+val('lead'),n=+val('end'),last=n-lead
 let a=growth(career('a'),n+lead,+val('k'),val('formula')).map(row=>[...row,sum(row)][metric])
 let b=histories[1].map(row=>row[metric])
 let catchAt=b.findIndex((v,i)=>v>=a[i+lead])
 txt('ahead',lead)
 txt('leadresult','Both gain one level per step. '+(catchAt<0?'B stays behind through level '+n+'.':catchAt===0?'B starts at or above A.':'B first matches or passes A at level '+(catchAt+1)+', when A is level '+(catchAt+1+lead)+'.'))
 let points=[...new Set([1,10,25,level,50,n,catchAt+1])].filter(x=>x>0&&x<=n).sort((x,y)=>x-y)
 html('leadtable',table(['B level','A level','A · '+val('stat'),'B · '+val('stat'),'A − B'],points.map(i=>[i,i+lead,fmt(a[i-1+lead]),fmt(b[i-1]),fmt(a[i-1+lead]-b[i-1])])))
}
$('same').onclick=()=>{for(let key of ['rate','skill','next','switch','plan'])$('b'+key).value=val('a'+key);$('scenario').selectedIndex=5;render()}
function scenario(i){
 if(i===5)return
 let init=(id,p,r,plan='Single',at=25)=>{base(id,templates[p]);$(id+'preset').value=p;$(id+'rate').value=r;$(id+'plan').value=plan;$(id+'skill').value='Sword';$(id+'next').value='Light';$(id+'switch').value=at}
 $('formula').value='current';$('k').value=.1;$('end').value='100';$('level').max=100;$('level').value=50;$('stat').selectedIndex=0
 if(i===0){init('a','Average',3);init('b','Prodigy',1)}
 if(i===1){init('a','Average',1);init('b','Prodigy',1)}
 if(i===2){init('a','Reference',0);init('b','Average',0)}
 if(i===3){init('a','Average',2,'Switch',10);init('b','Average',2,'Switch',40);$('stat').selectedIndex=5}
 if(i===4){init('a','Average',2);init('b','Average',2,'Mixed')}
 render()
}
const colors=['#f2c87f','#74dbc2']
function chart(a,b,n,l){
 let w=Math.max(275,$('chart').clientWidth||600),h=w<450?212:235,top=14,left=40,bot=h-29
 let max=Math.max(a[n-1],b[n-1]),step=Math.max(1,Math.ceil(max/4)),X=i=>left+i*(w-left-15)/(n-1),Y=v=>bot-(bot-top)*v/(4*step)
 let svg='<svg role="img" aria-label="Growth by character level, A solid and B dashed" viewBox="0 0 '+w+' '+h+'">'
 for(let j=0;j<=4;j++){
 let y=Y(j*step),x=Math.round((n-1)*j/4)
 svg+='<path stroke="#354b47" d="M'+left+' '+y+'H'+(w-15)+'"/><text x="'+(left-8)+'" y="'+(y+5)+'" text-anchor="end">'+j*step+'</text><text x="'+X(x)+'" y="'+(h-5)+'" text-anchor="middle">'+(x+1)+'</text>'
 }
 svg+='<path stroke="#b1bfac" stroke-dasharray="3 4" d="M'+X(l-1)+' '+top+'V'+bot+'"/>'
 ;[a,b].forEach((line,i)=>{svg+='<polyline fill="none" stroke="'+colors[i]+'" stroke-width="3" stroke-dasharray="'+(i?'7 5':'none')+'" points="'+line.map((v,j)=>X(j)+','+Y(v)).join(' ')+'"/><circle cx="'+X(l-1)+'" cy="'+Y(line[l-1])+'" r="'+(i?4:6)+'" fill="'+colors[i]+'"/>'})
 html('chart',svg+'</svg>')
}
function render(){
 let n=+val('end'),k=+val('k'),mode=val('formula')
 $('level').max=n;level=+val('level');metric=$('stat').selectedIndex
 histories=ids.map(id=>growth(career(id),n,k,mode).map(r=>[...r,sum(r)]))
 txt('at',level);txt('target','Level '+level);txt('kout',k.toFixed(3))
 txt('warning',mode==='old'?'Historical scale is additive. Try 0.005 first.':mode==='blend'?'Experimental. Starting attributes keep half their normal influence on growth.':'Permanent potential per XP unit. One unit equals the XP cost of skill level 1 → 2.')
 let [a,b]=histories.map(h=>h.map(row=>row[metric]))
 txt('title',metric===7?'All attributes':'Inherent '+val('stat').toLowerCase())
 chart(a,b,n,level)
 veteran()
 html('legend',ids.map((id,i)=>'<b class='+id+'>'+(i?'B ┄ ':'A ━ ')+val(id+'preset')+' · '+fmt(histories[i][level-1][metric])+'</b>').join(''))
 let d=a[level-1]-b[level-1],lead=d>0?'A':'B',cross=0,prev=0
 for(let j=0;j<n;j++){let sign=Math.sign(a[j]-b[j]);if(sign&&prev&&sign!==prev){cross=j+1;break}if(sign)prev=sign}
 txt('readout',(Math.abs(d)<.005?'Even to two decimals.':lead+' leads by '+fmt(Math.abs(d))+' ('+pct(Math.abs(d)/Math.min(a[level-1],b[level-1]))+').')+' '+(cross?'First lead change at level '+cross+'.':'No lead change through level '+n+'.'))
 html('results',table(['Attribute','A base','B base','A now','B now','A − B'],[...stats,'Total'].map((s,i)=>{let x=histories[0][level-1][i],y=histories[1][level-1][i];return [s,...histories.map(h=>h[0][i]),'<b class=a>'+fmt(x)+'</b>','<b class=b>'+fmt(y)+'</b>',fmt(x-y)]})))
}
$('compare').oninput=e=>{
 let t=e.target,id=t.id
 if(id==='lead')return veteran()
 if(id==='scenario')return scenario(t.selectedIndex)
 if(id.endsWith('preset')&&templates[t.value])base(id[0],templates[t.value])
 if(/^[ab][0-6]$/.test(id))$(id[0]+'preset').value='Custom'
 if(!['level','stat','end'].includes(id))$('scenario').selectedIndex=5
 render()
}
$('chart').onclick=e=>{let box=$('chart').getBoundingClientRect();$('level').value=1+Math.round((e.clientX-box.left-40)/(box.width-55)*(+val('end')-1));render()}
function csv(name,rows){
 let u=URL.createObjectURL(new Blob([rows.map(r=>r.join(',')).join('\n')],{type:'text/csv'})),a=document.createElement('a');a.href=u;a.download=name+'.csv';document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(u),5000)
}
$('save').onclick=()=>csv('growth', [['Career','Level',...stats,'Total','Model','Strength','Units','Plan','Skill','Other','SwitchAt'],...histories.flatMap((h,i)=>{let c=career(ids[i]);return h.map((row,j)=>[ids[i],j+1,...row,val('formula'),val('k'),c.rate,c.plan,c.skill,c.next,c.switchAt])})])
html('poolcontrols',number('Seed','seed',16,0,999999)+label('Stat budget','policy',['Tiered','Narrow','Fixed'])+number('Prodigy chance (%)','chance',1,0,100,.1)+number('Center','center',42,28,70)+number('Range ±','width',3,0,20)+number('Max fit loss / 100','tolerance',6,0,100)+label('Trait to count','trait',traits))
function pools(){
 let p=params={policy:val('policy').toLowerCase(),seed:Math.round(num('seed',0,999999)),center:Math.round(num('center',28,70)),width:Math.round(num('width',0,20)),chance:num('chance',0,100),trait:val('trait'),tolerance:num('tolerance',0,100)}
 $('width').parentElement.hidden=p.policy!=='narrow';$('center').parentElement.hidden=p.policy==='tiered';$('chance').parentElement.hidden=p.policy!=='tiered'
 let list=group(p),s=batch(p)
 txt('policyNote','Stats range from 3 to 10. '+(p.policy==='tiered'?'Weighted totals from 28 to 52.':p.policy==='fixed'?'Every recruit starts with '+p.center+' points.':'Starting totals from '+Math.max(28,p.center-p.width)+' to '+Math.min(70,p.center+p.width)+'.')+' Raise the fit loss limit to allow more secondary assignments.')
 txt('pooltitle','Seed '+p.seed+' · '+new Set(list.map(c=>c.role)).size+' roles')
 html('pool',table(['Recruit','Compare','Starting role','Best fit','Loss','Trait','Total',...stats],list.map((c,i)=>['#'+(i+1),ids.map(id=>'<button class="tiny '+id+'" data-load="'+id+i+'" aria-label="Load recruit '+(i+1)+' into '+id+'">'+id.toUpperCase()+'</button>').join(''),'<b class="'+(c.best===c.role?'':'b')+'">'+roles[c.role]+'</b>',roles[c.best],c.scores[c.best]-c.scores[c.role],c.trait,c.total,...c.attr])))
 html('summary',[[fmt(s.mean),'Mean total'],[s.prodigy,'Prodigies (50+)'],[s.rare,'50+ with '+p.trait],[fmt(s.before)+' → '+fmt(s.after),'Roles per pool']].map(([x,y])=>'<div><b>'+x+'</b>'+y+'</div>').join(''))
 let lo=s.hist.findIndex(x=>x),hi=s.hist.reduce((m,x,i)=>x?i:m,0),top=Math.max(...s.hist),unit=360/(hi-lo+1),svg='<svg viewBox="0 0 400 175" role="img" aria-label="Distribution of total base stats">'
 for(let i=lo;i<=hi;i++){
  let height=120*s.hist[i]/top,x=20+(i-lo)*unit
  svg+='<rect x="'+(x+unit*.06)+'" y="'+(140-height)+'" height="'+height+'" width="'+unit*.88+'" fill="'+(i>=50?colors[0]:colors[1])+'"><title>'+i+' points · '+s.hist[i]+' recruits</title></rect>'
  if((i-lo)%Math.ceil((hi-lo+1)/10)===0)svg+='<text x="'+(x+unit/2)+'" y="163" text-anchor="middle">'+i+'</text>'
 }
 html('hist',svg+'</svg><p>Peak count '+top+' · Gold marks totals of 50 or more.</p>')
 html('coverage',table(['Role','Initial','Assigned'],s.coverage.map((c,i)=>[roles[i],...c.map(v=>pct(v/s.count))])))
 txt('sample',s.changes+' recruits reassigned. Mean fit lost per reassignment '+fmt(s.cost/(s.changes||1))+' / 100. Expected chance of 50+ with '+p.trait+' per hire '+pct((p.policy==='tiered'?p.chance/100:p.policy==='fixed'?Number(p.center>=50):Math.min(1,Math.max(0,(p.center+p.width-49)/(2*p.width+1))))/traits.length)+'. Trait effects are excluded from role scores.')
}
function tab(name){
 for(let el of document.querySelectorAll('section'))el.hidden=el.id!==name
 for(let b of document.querySelectorAll('[data-tab]')){b.classList.toggle('active',b.dataset.tab===name);b.setAttribute('aria-pressed',b.dataset.tab===name)}
 if(name==='compare')render();if(name==='hire')pools()
}
for(let b of document.querySelectorAll('[data-tab]'))b.onclick=()=>tab(b.dataset.tab)
$('pool').onclick=e=>{
 let v=e.target.dataset.load;if(!v)return
 base(v[0],group(params)[+v[1]].attr);$(v[0]+'preset').value='Custom';$('scenario').selectedIndex=5;tab('compare');window.scrollTo(0,0)
}
$('reroll').onclick=()=>{$('seed').value=(params.seed+1)%1000000;pools()}
$('hire').oninput=pools
document.addEventListener('change',e=>{
 let t=e.target;if(t.type!=='number')return
 let step=+t.step;t.value=+(Math.round(num(t.id,+t.min,+t.max)/step)*step).toFixed(3)
 if($('hire').hidden)render();else pools()
})
$('csv').onclick=()=>csv('recruits-'+params.seed,[['Seed','Pool','Candidate','Best','Assigned','BestFit','AssignedFit','Trait','Total',...stats],...Array.from({length:2000},(_,i)=>group(params,i).map((c,j)=>[params.seed,i+1,j+1,roles[c.best],roles[c.role],c.scores[c.best],c.scores[c.role],c.trait,c.total,...c.attr])).flat()])
$('reset').onclick=()=>{for(let el of document.querySelectorAll('input'))el.value=el.defaultValue;for(let el of document.querySelectorAll('select'))el.selectedIndex=0;scenario(0);tab('compare');window.scrollTo(0,0)}
window.addEventListener('resize',()=>{if(!$('compare').hidden)render()})
scenario(0)
