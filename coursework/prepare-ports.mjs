import fs from 'node:fs';
const root = 'https://fireforce6.github.io/mission-control/';
const source = fs.readFileSync('src/model/oml/fireforce6.github.io/mission-control/system-analysis/connections.oml','utf8');
const rows = [['Port','Label','Type','Direct owner','Direction','Purpose']];
for(const m of source.matchAll(/(?:@dc:description "([^"]*)"\s*)?instance (\S+) : component:Port\s*\[([\s\S]*?)\]/g)) {
  rows.push([root+'system-analysis/connections#'+m[2],m[2],'https://www.modelware.io/sierra/component#Port','',m[3].match(/component:direction "([^"]+)"/)?.[1]||'',m[1]||'']);
}
for(const [name,owner,direction,purpose] of [
 ['DetectorArray.Image_Out','DetectorArray','Out','Analog detector image samples for readout.'],
 ['ReadoutElectronics.Image_In','ReadoutElectronics','In','Analog detector image input.'],
 ['ReadoutElectronics.Image_Out','ReadoutElectronics','Out','Digitized multispectral image output.']
]) rows.push([root+'system-analysis/connections#'+name,name,'https://www.modelware.io/sierra/component#Port',root+'system-analysis/components#'+owner,direction,purpose]);
fs.writeFileSync('coursework/interface-ports.csv',rows.map(r=>r.map(v=>'"'+v.replaceAll('"','""')+'"').join(',')).join('\n'));
console.log('CSV prepared with '+(rows.length-1)+' ports, including three new ports.');
