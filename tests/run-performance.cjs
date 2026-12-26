const fs = require('node:fs');
const path = require('node:path'); const s = fs.readFileSync(path.join(__dirname, '..', 'MochiUI.lua'), 'utf8');
function slice(a,b) {const i=s.indexOf(a),j=s.indexOf(b,i+a.length); if(i<0||j<0)throw Error(a);return s.slice(i,j);}
const signal = `
local function Signal()
 local self = {Connections = {}}
 function self:Connect(fn)
  local c = {Connected = true, Fn = fn}
  function c:Disconnect() self.Connected = false end
  table.insert(self.Connections,c)
  return c
 end
 function self:Fire(...)
  for _,c in ipairs(self.Connections) do if c.Connected then c.Fn(...) end end
 end
 function self:Count() local n=0;for _,c in ipairs(self.Connections)do if c.Connected then n+=1 end end;return n end
 return self
end
`;
let out = signal + `
do
 local state = {Destroyed=false,MotionReduced=true}
 local delegated = 0
 local function Tween(...) delegated+=1;return 'animated' end
` + slice('\tlocal BaseTween = Tween','\n\tlocal function OnTheme') + `
 local obj={Parent=true,Value=0}
 assert(Tween(obj,.2,{Value=3})==nil and obj.Value==3 and delegated==0)
 state.MotionReduced=false
 assert(Tween(obj,.2,{Value=4})=='animated' and delegated==1)
 Tween(obj,0,{Value=5});assert(obj.Value==5 and delegated==1)
 state.Destroyed=true;Tween(obj,.2,{Value=9});assert(obj.Value==5)
 print('PASS reduced motion applies final values without creating tweens')
end
do
 local Enum={UserInputType={MouseButton1='mouse',MouseMovement='move',Touch='touch'}}
 local state={Destroyed=false,Open=true,Connections={}}
 local UserInputService={InputChanged=Signal(),InputEnded=Signal()}
 local function Track(c) table.insert(state.Connections,c);return c end
` + slice('\t-- One pair of service listeners','\n\tlocal function Stroke') + `
 local total=0
 local touchA={UserInputType='touch',Position={X=4}}
 local touchB={UserInputType='touch',Position={X=100}}
 activeSlider={Input=touchA,Slide=function(x) total+=x end}
 UserInputService.InputChanged:Fire(touchB);assert(total==0)
 UserInputService.InputChanged:Fire(touchA);assert(total==4)
 UserInputService.InputEnded:Fire(touchB);assert(activeSlider~=nil)
 UserInputService.InputEnded:Fire(touchA);assert(activeSlider==nil)
 local mouse={UserInputType='mouse'}
 activeSlider={Input=mouse,Slide=function(x) total+=x end}
 UserInputService.InputChanged:Fire({UserInputType='move',Position={X=6}});assert(total==10)
 state.Open=false;UserInputService.InputChanged:Fire({UserInputType='move',Position={X=50}});assert(total==10 and activeSlider==nil)
 assert(#state.Connections==2)
 print('PASS shared slider dispatcher owns the active touch and stops when hidden')
end
do
` + slice('local function RoundToStep','local function FormatStepValue') + `
 local val,minV,maxV,stepV=5,0,10,1
 local trackBg={AbsolutePosition={X=0},AbsoluteSize={X=100}}
 local calls=0
 local function SetValue(v) val=v;calls+=1 end
` + slice('\t\t\t\tlocal function SlideAt(screenX)','\n\n\t\t\t\ttrackHit.InputBegan') + `
 SlideAt(50);SlideAt(51);assert(calls==0)
 SlideAt(60);SlideAt(61);assert(calls==1 and val==6)
 SlideAt(1000);assert(calls==2 and val==10)
 SlideAt(-1000);assert(calls==3 and val==0)
 print('PASS slider dragging skips equal snapped values and clamps endpoints')
end
do
 local options={}
 local pending,flushes={},0
 local state={Destroyed=false,Lightweight=true,AutoSave={Enabled=true,Flush=function() flushes+=1 end}}
 local task={delay=function(seconds,fn)table.insert(pending,{Seconds=seconds,Fn=fn})end}
` + slice('\t-- Timed saves need no per-frame','\n\n\treturn WindowAPI') + `
 assert(#pending==1 and pending[1].Seconds==3)
 table.remove(pending,1).Fn();assert(flushes==1 and #pending==1)
 state.Destroyed=true;table.remove(pending,1).Fn();assert(flushes==1 and #pending==0)
 state.Destroyed=false;state.AutoSave.Enabled=false;scheduleAutoSave();assert(#pending==0)
 print('PASS autosave schedules every three seconds and stops after destruction')
end
`;
out += `
do
 local function MakeWindow()
  local flushes=0
  local activeSlider={}
  local state={Destroyed=false,Connections={},AutoSave={Flush=function()flushes+=1;return true end}}
  local Screen={Parent=true,Destroying=Signal()}
  function Screen:Destroy()self.Destroying:Fire();self.Parent=nil end
  local function Track(c)table.insert(state.Connections,c);return c end
  local function CloseDropdown()end
  local WindowAPI={}
` + slice('\t-- Keep destruction cleanup','\n\t-- Timed saves need no per-frame') + `
  return WindowAPI,Screen,state,function()return flushes end
 end
 local api,screen,state,flushes=MakeWindow()
 api:Unload();api:Unload()
 assert(state.Destroyed and screen.Parent==nil and flushes()==1)
 local api2,screen2,state2,flushes2=MakeWindow()
 screen2:Destroy();assert(state2.Destroyed and flushes2()==1)
 api2:Unload();assert(flushes2()==1)
 print('PASS seasonal-free lifecycle saves and cleans up for unload and external destruction')
end
do
 local Color3={fromRGB=function(r,g,b)return {R=r,G=g,B=b}end}
` + slice('local Themes = {','local function New(') + `
 local count=0
 for name in pairs(Themes)do count+=1;assert(name=='Graphite' or name=='Moonlit Mochi' or name=='Soft Kitty')end
 assert(count==3)
 local function AvatarDefault(options)
` + slice('\t\tlocal avatarEnabled =','\n\t\tlocal viewport =') + `
  return avatarEnabled
 end
 assert(AvatarDefault({})==true and AvatarDefault({Lightweight=true})==true and AvatarDefault({AvatarPreview=false})==false)
 assert(ThemeOrder[1]=='Moonlit Mochi')
 local schema=Themes['Moonlit Mochi']
 for name,palette in pairs(Themes)do
  for key in pairs(schema)do assert(palette[key]~=nil,name..' is missing '..key)end
 end
 assert(Themes.Graphite.TextMain.R>230 and Themes.Graphite.WindowBG.R<30)
 local state={ThemeName='Graphite'}
 local function Cycle()
` + slice('\t\tlocal current = table.find(ThemeOrder, state.ThemeName)', '\n\t\tLoadPalette(nextT)') + `
  state.ThemeName=nextT
 end
 Cycle();assert(state.ThemeName=='Moonlit Mochi');Cycle();assert(state.ThemeName=='Soft Kitty');Cycle();assert(state.ThemeName=='Graphite')
 print('PASS Graphite palette fields, three-theme cycling, and interactive avatar defaults')
end
`;

const os = require('node:os');
const cp = require('node:child_process');
const temp = fs.mkdtempSync(path.join(os.tmpdir(), 'mochi-preview-'));
try {
 const file = path.join(temp, 'checks.luau');
 fs.writeFileSync(file, out);
 const run = cp.spawnSync(process.env.LUAU_BIN || 'luau', [file], {encoding:'utf8'});
 process.stdout.write(run.stdout || '');
 process.stderr.write(run.stderr || '');
 if (run.error) throw run.error;
 if (run.status !== 0) process.exitCode = run.status || 1;
} finally { fs.rmSync(temp, {recursive:true, force:true}); }

console.log('Built focused checks from the actual optimized source.');
