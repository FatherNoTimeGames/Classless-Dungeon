const fs=require('fs'),vm=require('vm'),assert=require('assert')
const els={}
function parse(html){
 for(let m of html.matchAll(/<(input|select|section|div|button|span|h3|output|p|article|b)\b[^>]*?\bid="?([\w-]+)"?[^>]*>/g)){
 let [tag,type,id]=m
 let v=(tag.match(/value="?([\w.]+)/)||[])[1]||''
 let obj=els[id]={id,parentElement:{},selectedIndex:0,textContent:'',set innerHTML(s){this.content=s;if(type==='select'){this.items=[...s.matchAll(/<option(?: value=([^>]*))?[^>]*>([^<]*)/g)].map(x=>x[1]||x[2]);this.selectedIndex=0}else parse(s)},get value(){return this.items?this.items[this.selectedIndex]:v},set value(s){if(this.items)this.selectedIndex=this.items.indexOf(s);else v=String(s)}}
 if(type==='select')obj.innerHTML=html.slice(m.index).split('</select>')[0]
 }
}
parse(fs.readFileSync('dist/index.html','utf8'))
const ctx={document:{getElementById:id=>els[id],querySelectorAll:()=>[],addEventListener(){}},window:{addEventListener(){},scrollTo(){}}}
vm.runInNewContext(fs.readFileSync('dist/math.js','utf8')+'\n'+fs.readFileSync('dist/ui.js','utf8')+`
for(let i=0;i<5;i++){scenario(i);for(let m=0;m<8;m++){$('stat').selectedIndex=m;render()}}
pools();$('reroll').onclick();$('same').onclick();$('pool').onclick({target:{dataset:{load:'b3'}}})
`,ctx)
for(let id of ['results','leadtable','chart','coverage','summary','pool','hist']){assert(els[id].content.length>50);assert(!/NaN|undefined/.test(els[id].content))}
console.log('Rendering functions passed with mock fields')
