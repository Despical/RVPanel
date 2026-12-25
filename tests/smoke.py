import sys
from pathlib import Path
import os
from tempfile import TemporaryDirectory
from lupa.lua54 import LuaRuntime
base = Path(__file__).resolve().parents[1]
sandbox = TemporaryDirectory()
os.chdir(sandbox.name)
mods=["RVFullRepair","RVReal4x4","RVEngineControl","RVCamera","RVAutomatic","RVTurbo","RVPlayerGuard","RVTime"]
cfg=Path("RVPanel.ini")
cfg.unlink(missing_ok=True)
def run(chosen,fresh=False):
 if not fresh and not cfg.exists():cfg.write_text("Panel.version=7\n")
 l=LuaRuntime()
 def src(path):
  return (base/'RVPanel'/'Scripts'/(path+'.lua')).resolve().read_text(encoding='utf8')
 l.globals().source=src
 l.execute("""
os.getenv=function() return nil end
function valid() return true end
function noop() end
function id(a) return a end
FText=id; StaticFindObject=id
function FName(s) return {ToString=function() return s end} end
function obj(t)
 t=t or {}; t.IsValid=valid;t.GetAddress=id;t.GetWorld=function()return world end
 return t
end
world=obj(); clock=0; pressed={}; hooks={}; rows={}; nonce={}
local function cls(n) return function() return {GetFName=function() return FName(n) end} end end
actor=obj{GetClass=cls("BP_FirstPersonCharacter_C"),Invulnerable=false,bCanBeDamaged=true,HasAuthority=valid,GetDistanceTo=function()return 1500 end}
car=obj{DisableInput=function(a,p)assert(p==pc);a.muted=true end,EnableInput=function(a,p)assert(p==pc);a.muted=false end,K2_GetActorLocation=function()return {X=8,Y=6,Z=500} end,K2_GetActorRotation=function()return {Roll=94,Pitch=9,Yaw=37} end,
TeleportVehicle=function(self,l,r,k)assert(l.X==8 and l.Y==6 and l.Z>500 and r.Yaw==37 and r.Pitch==0 and r.Roll==0 and not k);self.upright=true end,GetClass=cls("BP_Vehicle_Winnebago_01_C"),EngineRunning=true,bCanBeDamaged=true,HasAuthority=valid,ActiveBoost=0,ThrottleInput=0,BrakeInput=0,
StartEngine=function(a) a.EngineRunning=true end,
SetHandbrakeInput=function(a,v)a.HandbrakeApplied=v end,SetClutchState=function(a,v)a.IsClutchDown=v end,
ChangeGear=function(a)a.CurrentGear=a.GearInput end,UpdateWheelLocks=function(a)a.wheelsReady=true end,WakePhysics=function(a)a.awake=true end,
ToggleEngine=function(a) a.EngineRunning=not a.EngineRunning end,
GetActorForwardVector=function() return {X=1,Y=0,Z=0} end,GetVelocity=function() return {X=speed/.036,Y=0,Z=0} end,
OnRep_ActiveBoost=noop,ResetFuelBoost=function(a)a.ActiveBoost=0 end,
CameraArm={TargetArmLength=5,RelativeLocation={X=4,Y=5,Z=6},bEnableCameraLag=false,K2_SetRelativeLocation=function(a,v)a.RelativeLocation=v end},
SetManualGear=function(a,n) a.CurrentGear=n end,SetShifterPosition=function(a,n)a.Shifter=n end,
SetThrottleInput=function(a,n)a.ThrottleInput=n end,SetBrakeInput=function(a,n)a.BrakeInput=n end,
NumDrivingWheels=2,Shifter=3,UseGearbox=true,AutomaticTransmission=false,AutomaticShifterPositon=true,CurrentGear=3,RPM=3000,
RepairableSocketNames={"a","b"},RepairableSocketTruckParts={obj(),{IsValid=function()return false end}},
CurrentDamage=setmetatable({{Tag={TagName=FName("DamageType.Engine")},Value=80}},{__index=function(t,i) assert(i==#t+1);rawset(t,i,{Tag={}});return t[i] end}),
CurrentShieldHealth=60,BaseShieldHealth=140,OnRep_CurrentDamage=noop,RecalculateShieldHealth=noop,UpdateShieldBarWidget=noop,
RepairShield=function(a,k)assert(k=="b");a.CurrentShieldHealth=140 end}
for i,k in ipairs({"Wheel_FL","Wheel_FR","Wheel_RL","Wheel_RR"}) do
 car[k]=obj{WheelConfig={IsDrivingWheel=i>2,InvertTorque=i==3},RotationSpeed=12,Skid=0,IsWheelInAir=false,
 SetIsDrivingWheel=function(a,v)a.WheelConfig.IsDrivingWheel=v end,UpdateRotationConstraint=noop,
 ScrewDamage={14,12},ScrewHoles={},OnRep_ScrewDamage=noop}
end
actor.EnableInput=car.EnableInput;actor.DisableInput=car.DisableInput;pc=obj{EnableInput=car.EnableInput,DisableInput=car.DisableInput,CachedDriver=actor,Pawn=car,IsLocalController=valid,IsInputKeyDown=function(a,k)return not not pressed[k.KeyName:ToString()]end,WasInputKeyJustPressed=function()return false end}
canvas=obj{GetFullName=function()return "CanvasPanel /Engine/Transient.GameEngine_0.GameInstance_0.WG_PlayerHUDShared_C_2147480220.WidgetTree.CanvasPanel_0" end,GetOwningPlayer=function() error("unsafe owner lookup") end,
GetOuter=id,AddChildToCanvas=function() return {SetSize=noop,SetAnchors=noop,SetAlignment=noop,SetAutoSize=noop,SetPosition=noop,SetZOrder=noop} end}
mx,my=0,0
dpi=1.5
function CreateInvalidObject()return nil end
local lib={GetMousePositionOnViewport=function() return {X=mx,Y=my} end,GetViewportSize=function()return {X=1920,Y=1080} end,GetViewportScale=function()return dpi end,
SetInputMode_GameAndUIEx=noop,SetInputMode_GameOnly=noop}
function StaticFindObject(n) if n:find("/Game/Ride/") then return obj() end if n:find("Default__") then return lib end return n end
pc.SetIgnoreLookInput=function(a,v)a.noLook=v end
pc.SetIgnoreMoveInput=function(a,v)a.noMove=v end
function mouse(x,y)
 local scale=math.min(1.23,(1920/dpi-36)/940,(1080/dpi-36)/612)
 mx=960/dpi+(x-470)*scale;my=540/dpi+(y-306)*scale
end
function click(x,y) mouse(x,y);hit("LeftMouseButton") end
function contains(s)
 for _,r in ipairs(rows) do if r.text and r.text:find(s,1,true) then return true end end
 return false
end
function StaticConstructObject(t,parent)
 local widget=obj{AddChildToCanvas=canvas.AddChildToCanvas,SetRenderScale=noop,SetVerticalAlignment=noop,SetHorizontalAlignment=noop,SetContentColorAndOpacity=noop,SetPadding=noop,SetBrushFromTexture=noop,SetBrushColor=noop,SetContent=noop,SetVisibility=noop,SetColorAndOpacity=noop,Font={},SetText=function(a,s)a.text=s end}
 if t=="/Script/UMG.TextBlock" then rows[#rows+1]=widget end
 return widget
end
function FindAllOf(c) if c=="CanvasPanel" then return {obj{GetFullName=function()return "CanvasPanel /Game/UI/Default__WG_PlayerHUDShared_C.WidgetTree.CanvasPanel" end},canvas} end return {c=="PlayerController" and pc or car} end
function RegisterHook(name,f) hooks[name]=f end
function LoopInGameThreadAfterFrames(n,f) step=f end
ModRef={GetSharedVariable=function(a,k)return nonce[k]end,SetSharedVariable=function(a,k,v)nonce[k]=v end}
package.loaded.UEHelpers={GetGameplayStatics=function()return {GetTimeSeconds=function()return clock end} end}
table.insert(package.searchers,1,function(n)return assert(load(source(n)))end)
speed=45
function go(n) for i=1,n or 1 do clock=clock+.05;step() end end
function hit(k) pressed[k]=true;go();pressed[k]=nil;go() end
logs={}
print=function(s)logs[#logs+1]=s end
""")

 l.execute(src('main').replace('widgets={}', 'widgets={};testWidgets=widgets')+'\npackage.loaded.layout=registry.layout; translate=tr;testmods=mods; ctx=x; view=state')
 l.execute("go(3)")
 return l
a=run(mods)
def check(l,code):
 try:l.execute(code)
 except:
  print(l.eval('table.concat(logs)'));raise
check(a,"""
assert(car.AutomaticTransmission and car.NumDrivingWheels==2)
hit("F10");assert(not pc.bShowMouseCursor)
hit("Insert");assert(contains("Tamir ve koruma") and pc.bShowMouseCursor and pc.noMove)
assert(car.muted)
click(265,254);assert(car.bCanBeDamaged)
click(911,254);assert(car.bCanBeDamaged)
click(860,254);assert(not car.bCanBeDamaged and car.muted);click(860,254);assert(car.bCanBeDamaged)
click(862,517);assert(contains("Aracı düzelt"));speed=1
click(80,201);assert(contains("Kayma eşiği"))
click(694,194);assert(car.NumDrivingWheels==4)
click(592,194);assert(car.NumDrivingWheels==2)
for _,d in ipairs({1,1.5,2.25}) do
 dpi=d;mouse(578,257);pressed.LeftMouseButton=true;go()
 mouse(760,250);go();pressed.LeftMouseButton=nil;go();assert(contains("100"))
 click(624,246);assert(contains("35"))
end
click(792,130);hit("B");assert(contains("kullanımda") and contains("[ B ]"));hit("K");assert(not contains("kullanımda") or not pc.noLook or pc.bShowMouseCursor)
mouse(890,45);pressed.LeftMouseButton=true;go(3);assert(car.muted)
pressed.LeftMouseButton=nil;go();assert(not car.muted)
assert(not pc.bShowMouseCursor and not pc.noLook and not pc.noMove)
hit("K");assert(car.NumDrivingWheels==4 and car.Wheel_FL.WheelConfig.InvertTorque and not car.Wheel_FR.WheelConfig.InvertTorque)
hit("K");assert(car.NumDrivingWheels==2)
assert(not car.Wheel_FL.WheelConfig.InvertTorque)
hit("K");car.Wheel_RR.IsWheelInAir=true;car.ThrottleInput=1;speed=50;go(25);assert(car.NumDrivingWheels==2)
speed=10;car.SteeringInput=0.8;go(16);assert(car.NumDrivingWheels==2)
car.SteeringInput=0;go(4);assert(car.NumDrivingWheels==4 and car.Wheel_FL.WheelConfig.IsDrivingWheel)
car.Wheel_RR.IsWheelInAir=false;car.ThrottleInput=0;go(45);assert(car.NumDrivingWheels==2)
car.Wheel_RL.RotationSpeed=22;car.ThrottleInput=1;go(2);assert(car.NumDrivingWheels==2);go(18);assert(car.NumDrivingWheels==4)
car.Wheel_RL.RotationSpeed=12;car.ThrottleInput=0
hit("F5");assert(not car.bCanBeDamaged)
car.bCanBeDamaged=true;go(7);assert(not car.bCanBeDamaged)
hit("F5");assert(car.bCanBeDamaged)
car.bCanBeDamaged=false;hit("F5");hit("F5");assert(not car.bCanBeDamaged)
car.bCanBeDamaged=true;hit("F5")
hit("F4");assert(actor.Invulnerable and not actor.bCanBeDamaged)
actor.Invulnerable=false;go(7);assert(actor.Invulnerable)
hit("F6");assert(car.upright);assert(#car.CurrentDamage==6 and car.CurrentDamage[1].Value==0 and car.CurrentShieldHealth==140 and car.Wheel_RR.ScrewDamage[1]==0)
hit("V");assert(car.CameraArm.TargetArmLength==5);hit("B");assert(car.CameraArm.TargetArmLength==1150);hit("B");assert(car.CameraArm.TargetArmLength==5)
hit("M");assert(car.ActiveBoost==2);hit("LeftShift");assert(car.ActiveBoost==2);hit("M");assert(car.ActiveBoost==0)
pressed.LeftShift=true;go();assert(car.ActiveBoost==2);pressed.LeftShift=nil;go();assert(car.ActiveBoost==0)
speed=45;go(30);car.CurrentGear=3;speed=29;car.RPM=1050;pressed.W=true;go(10);assert(car.CurrentGear==2);speed=7;go(27);assert(car.CurrentGear==1)
pressed.W=nil;speed=0;pressed.S=true;go(2);assert(car.Shifter==1 and car.ThrottleInput==1)
speed=-16;pressed.S=nil;pressed.W=true;go(2);assert(car.Shifter==3 and car.AutomaticTransmission and car.BrakeInput==1 and car.ThrottleInput==0)
speed=-1;go(2);assert(car.ThrottleInput==1 and car.BrakeInput==0 and car.GearInput==1)
car.BrakeInput=1;hooks["/VehicleSystemPlugin/AVS_Vehicle.AVS_Vehicle_C:SetBrakeInput"]({get=function()return car end});assert(car.BrakeInput==0)
pressed.W=nil;go();assert(car.ThrottleInput==0)
speed=0;pressed.S=true;go();pressed.S=nil;pressed.W=true;go()
assert(car.Shifter==3 and car.ThrottleInput==1 and car.BrakeInput==0)
hit("F8");go(20);assert(not car.EngineRunning);hit("F8");assert(car.EngineRunning);pressed.W=nil
pc.Pawn=actor;go(2);hit("F4");assert(not actor.Invulnerable and actor.bCanBeDamaged);assert(not car.bCanBeDamaged);hit("F5");assert(car.bCanBeDamaged);assert(car.NumDrivingWheels==2 and car.UseGearbox)
hit("F8");assert(not car.EngineRunning);hit("F8");assert(car.EngineRunning)
for _,s in ipairs(logs) do assert(not s:find("Panel render:") and not s:find("attempt to") and not s:find("stack traceback"),s) end
""")
check(a,'for i=1,100 do hit("Insert");hit("Insert") end;assert(not pc.bShowMouseCursor)')
print("100 open and close cycles passed")
cfg.unlink(missing_ok=True)
for chosen in [mods]:
 l=run(chosen)
 check(l,'''
 pc.Pawn=actor;go(3)
 speed=0;car.EngineRunning=false;car.Shifter=0;car.CurrentGear=0;car.GearInput=0;car.HandbrakeApplied=true;car.IsClutchDown=true
 local requests=0
 car.StartEngine=function(a)requests=requests+1 end
 pressed.W=true;go(4);assert(requests==0)
 pc.Pawn=car;go(38);assert(requests==1 and car.ThrottleInput==0 and car.BrakeInput==1)
 car.EngineRunning=true;go(2)
 assert(car.Shifter==3 and car.CurrentGear==1 and car.AutomaticTransmission)
 assert(car.awake and car.wheelsReady and not car.HandbrakeApplied and not car.IsClutchDown)
 assert(car.ThrottleInput==1 and car.BrakeInput==0)
 pressed.W=nil;go()
 ''')
 if len(chosen)>1:
  check(l,'''
  pc.Pawn=actor;go();hit("F8");assert(not car.EngineRunning)
  pc.Pawn=car;pressed.W=true;go(145);assert(not car.EngineRunning and car.BrakeInput==1)
  car.StartEngine=function(a) a.EngineRunning=true end
  hit("F8");go();assert(car.EngineRunning and car.ThrottleInput==1 and car.BrakeInput==0)
  car.EngineRunning=false;car.Shifter=3;car.CurrentGear=-2;go(2);assert(car.EngineRunning and car.CurrentGear==1)
  ''')
print("PASS cold spawn, delayed ignition, drive, independent automatic, F8 lock + re-entry")
cfg.write_text("RVCamera.key=B\nRVReal4x4.key=B\n")
z=run(mods)
check(z, """
hit("Insert")
click(80,201);assert(contains("[ B ]"))
local modlist={{id="Panel",cfg={open="Insert"},options={}},{id="RVCamera",cfg={key="B"},options={{"key","Kamera","B","key"}}}}
local s={mods=modlist,tab=2,row=1,mx=275,my=121,capture=false,note="",conflicts={[modlist[2].options[1]]=true}}
local warning,red=false,false
require("layout").paint(s,function(x,y,w,h,c,t,size,align,ink)
 if c=="warning" then warning=x==271 and w==637 end
 if t=="[ B ]" and ink=="red" then red=true end
end)
assert(warning and red)
""")
cfg.unlink(missing_ok=True)
print("PASS duplicate binding, red key and row bounds")

cfg.write_text("RVCamera.key=V\nRVReal4x4.icon=false\n")
l=run(mods)
check(l,'''
assert(#testmods==9 and testmods[5].cfg.key=="B" and not testmods[3].cfg.hud)
local pending
pc.WasInputKeyJustPressed=function(self,k) return k.KeyName:ToString()==pending end
function wheel(k) pending="MouseScroll"..k;go();pending=nil;go() end
wheel("Down");assert(car.CameraArm.TargetArmLength==375)
wheel("Up");assert(car.CameraArm.TargetArmLength==5)
hit("Insert")
for i=1,5 do wheel("Down") end
assert(view.offset==5 and car.CameraArm.TargetArmLength==5)
local c=testmods[2].cfg
click(820,430);assert(view.editbuf)
hit("A");hit("Enter");assert(c.label=="Araç korumalıa")
click(820,430);pressed.LeftControl=true;hit("A");pressed.LeftControl=nil;go()
hit("A");hit("Comma");hit("B");hit("BackSpace");hit("Enter")
assert(c.label=="aö")
click(820,430);pressed.A=true;go(20);pressed.A=nil;go();hit("Enter")
assert(utf8.len(c.label)>5)
click(870,430);assert(c.label=="Araç korumalı")
click(820,430);pressed.LeftControl=true;hit("A");pressed.LeftControl=nil;go()
hit("A");hit("Comma");hit("Enter")
click(870,375);assert(not c.hud)
click(753,490);assert(c.size==32)
click(750,545);assert(c.pos=="Sağ alt")
for _,d in ipairs({1,1.5,2.25}) do
 dpi=d;click(815,545);local p=view.place;assert(p and p.w and p.h)
 mx=p.x+p.w/2;my=p.y+p.h/2;pressed.LeftMouseButton=true;go()
 assert(p.dx)
 mx=-999;my=-999;go();assert(p.x>=8 and p.y>=8)
 mx=5000;my=5000;go();assert(p.x+p.w<=1920/dpi-7 and p.y+p.h<=1080/dpi-7)
 pressed.LeftMouseButton=nil;go();assert(not view.place and c.pos=="10000,10000")
 click(815,545);hit("RightMouseButton");assert(not view.place and c.pos=="10000,10000")
end
click(80,565);click(575,240);assert(testmods[1].cfg.opacity==20)
local url
require("UEHelpers").GetKismetSystemLibrary=function() return {LaunchURL=function(self,u)url=u end} end
click(820,570);assert(url=="https://despical.dev")
click(80,400);mouse(328,242);go();assert(contains("Sürekli tek basışla"))
click(80,300);click(850,466);assert(not testmods[5].cfg.scroll)
hit("Insert");wheel("Down");assert(car.CameraArm.TargetArmLength==5)
for i,m in ipairs(testmods) do
 for j,o in ipairs(m.options) do
  local hint=false
  local s={mods=testmods,tab=i,row=j,mx=310,my=0,offset=math.min(j-1,math.max(0,#m.options-6))}
  local function render(x,y,w,h,col,t)
   if t==o[2] then s.my=y+20 end
   if y==64 and t and t~="" then hint=t end
   assert(y>=0 and y+h<=612,t)
  end
  require("layout").paint(s,render);local desc=hint;require("layout").paint(s,render)
  assert(hint and hint~=desc,m.id..o[1])
 end
end
for _,s in ipairs(logs) do assert(not s:find("attempt to") and not s:find("Panel render:") and not s:find("frame "),s) end
''')
l=run(mods)
check(l,'''
local c=testmods[2].cfg
assert(c.label=="aö" and not c.hud and c.size==32 and c.pos=="10000,10000" and testmods[1].cfg.opacity==20 and not testmods[5].cfg.scroll)
hit("Insert");click(80,565);assert(contains("v1.0.0"))
click(410,490);assert(view.confirm);click(400,370);assert(not view.confirm and c.label=="aö")
click(410,490);click(570,370);assert(not view.confirm)
for _,m in ipairs(testmods) do for _,o in ipairs(m.options) do assert(m.cfg[o[1]]==o[3],o[1]) end end
''')
l=run(mods)
check(l,'assert(testmods[2].cfg.label=="Araç korumalı" and testmods[2].cfg.pos=="Sol alt")')
cfg.unlink()
print("PASS hints, typing/repeat, reset, layout, size, presets, drag bounds at 3 DPIs, cancel, persistence, credit URL")




l=run(mods)
check(l,'''
local t=testmods[6].cfg
speed=0;go(10);assert(not car.HandbrakeApplied)
go(7);assert(car.HandbrakeApplied and car.Shifter==0)
hit("W");assert(not car.HandbrakeApplied and car.Shifter==3)
go(20);assert(car.HandbrakeApplied)
pc.Pawn=actor;go(2);assert(car.HandbrakeApplied)
pc.Pawn=car;go(2);hit("S");assert(not car.HandbrakeApplied and car.Shifter==1)
speed=-3;go(25);assert(not car.HandbrakeApplied)
speed=0;local orig=car.GetVelocity;car.GetVelocity=function()return {X=0,Y=40,Z=0}end
go(25);assert(not car.HandbrakeApplied);car.GetVelocity=orig
pressed.W=true;go(25);assert(not car.HandbrakeApplied);pressed.W=nil
hit("Insert");assert(pc.muted and car.muted)
click(792,130);assert(view.capture);hit("Escape");assert(not view.capture and ctx.menu and pc.muted)
pressed.Escape=true;go(3);assert(not ctx.menu and pc.muted);pressed.Escape=nil;go(2);assert(not pc.muted and not car.muted)
hit("Insert");click(80,352);assert(view.tab==6)
click(870,240);assert(not t.park);go(25);assert(not car.HandbrakeApplied)
click(920,566);assert(view.offset==8)
click(706,424);assert(t.color=="Yeşil")
click(470,550);assert(view.confirm=="single");hit("Escape");assert(not view.confirm and ctx.menu and not t.park)
click(80,400);click(920,565);click(662,422);assert(testmods[7].cfg.color=="Sarı")
click(80,352);click(920,566);click(470,550);click(570,370)
assert(t.park and t.color=="Turuncu" and testmods[7].cfg.color=="Sarı")
hit("Escape");assert(not ctx.menu)
for _,s in ipairs(logs) do assert(not s:find("attempt to") and not s:find("Panel render:") and not s:find("frame "),s) end
''')
l=run(mods)
check(l,'assert(testmods[7].cfg.color=="Sarı" and testmods[6].cfg.park)')
cfg.unlink()
print("PASS auto park, hill/side motion, exit, W/S, ESC/bind cancel, colors, single reset, persistence")


l=run(mods,True)
check(l,'''
assert(testmods[1].cfg.language=="English")
hit("Insert");assert(contains("Repair & guard") and contains("Panel settings"))
local paint=require("layout").paint
for i,m in ipairs(testmods) do
 for j,o in ipairs(m.options) do
  local s={mods=testmods,tab=i,row=j,mx=310,my=0,offset=math.min(j-1,math.max(0,#m.options-6))}
  local found=false
  local function render(x,y,w,h,col,t)
   if not t then return end
   if t==translate(o[2]) then found=true;s.my=y+25 end
   assert(t=="Türkçe" or not t:find("[^ -~]"),t)
  end
  paint(s,render);paint(s,render);assert(found,o[2])
  s.confirm="single";paint(s,render)
 end
end
click(80,565);assert(contains("Language"))
click(625,296);assert(testmods[1].cfg.language=="Türkçe" and contains("Panel ayarları"))
assert(testmods[2].titleHUD=="Araç korumalı")
testmods[7].cfg.label="Motor"
click(820,296);assert(testmods[1].cfg.language=="English" and testmods[2].titleHUD=="RV protected" and testmods[7].titleHUD=="Motor")
click(80,145);click(790,125);hit("B");assert(contains("already used by"))
hit("Escape");hit("Escape");hit("F7");assert(ctx.notice=="Drive: 4x4")
hit("F5");assert(ctx.notice=="RV protection on")
''')
l=run(mods)
check(l,'assert(testmods[1].cfg.language=="English" and testmods[7].cfg.label=="Motor" and testmods[3].cfg.mode=="4x4")')
cfg.unlink()
print("PASS clean English install, live TR/EN switch, labels, notifications, persisted choices, every menu row")

l=run(mods)
check(l,'''
local lib=StaticFindObject("/Script/UMG.Default__WidgetBlueprintLibrary")
local modes,game,move,look=0,0,0,0
lib.SetInputMode_GameAndUIEx=function(_,p,_,lock,hide,flush)
 assert(p==pc and lock==0 and not hide and not flush);modes=modes+1
end
lib.SetInputMode_GameOnly=function() game=game+1 end
pc.SetIgnoreMoveInput=function(_,v)move=move+(v and 1 or -1) end
pc.SetIgnoreLookInput=function(_,v)look=look+(v and 1 or -1) end
pc.CurrentMouseCursor=0
mouse(380,110);hit("Insert");go(8)
assert(pc.bShowMouseCursor and pc.CurrentMouseCursor==1)
local n=modes
go(50);assert(modes==n and n>=1)
pc.bShowMouseCursor=false;pc.CurrentMouseCursor=0;go()
assert(pc.bShowMouseCursor and pc.CurrentMouseCursor==1 and modes==n+1)
click(920,566);click(720,250);assert(view.editbuf)
pc.bShowMouseCursor=false;go();assert(pc.bShowMouseCursor and view.editbuf)
hit("Enter");click(815,370);assert(view.place)
local p=view.place
mx=p.x+p.w/2;my=p.y+p.h/2;pressed.LeftMouseButton=true;go()
n=modes;pc.bShowMouseCursor=false;go(7);assert(pc.bShowMouseCursor and modes==n)
assert(testWidgets.dim.used and testWidgets.RVFullRepair.used and not testWidgets.guide.used)
for id,w in pairs(testWidgets) do if id~="dim" and id~="RVFullRepair" then assert(w.hidden,id) end end
pressed.LeftMouseButton=nil;go(4);assert(modes>n and not view.place and testWidgets.dim.hidden)
n=modes;mx=-10;go(4);mx=250;go(4);assert(modes>n)
assert(move==1 and look==1)
hit("Escape");assert(move==0 and look==0 and game==1 and not pc.bShowMouseCursor and pc.CurrentMouseCursor==0)
pc.bShowMouseCursor=true;pc.CurrentMouseCursor=2;hit("Insert");go(6)
pc.bShowMouseCursor=false;go(4);assert(pc.bShowMouseCursor)
hit("Insert");assert(game==1 and pc.bShowMouseCursor and pc.CurrentMouseCursor==2 and move==0 and look==0)
for _,s in ipairs(logs) do assert(not s:find("attempt to") and not s:find("Cursor ") and not s:find("frame "),s) end
''')
cfg.unlink(missing_ok=True)
print("PASS cursor recovery, typing, drag, re-entry, balanced input and prior cursor restoration")

l=run(mods)
check(l,'''
local sky=obj{["Time of Day"]=1630,["Animate Time of Day"]=true}
local calls=0
sky["Transition Time of Day"]=function(a,h,d,f,e,b)
 assert(a==sky and d==1.2 and f==0 and e==2 and b==true)
 calls=calls+1;a["Time of Day"]=h
end
local find=FindAllOf
function FindAllOf(c) if c=="Ultra_Dynamic_Sky_C" then return {sky} end return find(c) end
local t=testmods[9]
hit("Insert");click(80,486);assert(view.tab==9 and t.cfg.period=="Oyun" and calls==0)
click(600,130);assert(sky["Time of Day"]==900 and not sky["Animate Time of Day"])
click(685,130);assert(sky["Time of Day"]==1200)
click(770,130);assert(sky["Time of Day"]==2200 and t.timeLabel()==" 22:00")
click(575,240);assert(t.cfg.minutes==5)
click(865,183);assert(t.cfg.cycle)
go(600);assert(sky["Time of Day"]>0 and sky["Time of Day"]<50)
click(920,562);click(870,195);assert(t.visible and t.titleHUD:find("Saat"));click(920,104)
click(865,183);assert(not t.cfg.cycle and t.timeLabel()==" 22:00")
click(510,130);assert(sky["Time of Day"]==1630 and sky["Animate Time of Day"] and not t.visible)
click(865,183);assert(t.cfg.period=="Gündüz" and t.cfg.cycle)
click(510,130);assert(not t.cfg.cycle and sky["Time of Day"]==1630)
for _,s in ipairs(logs) do assert(not s:find("attempt to") and not s:find("RVTime tick") and not s:find("Panel render:"),s) end
''')
cfg.unlink(missing_ok=True)
print('PASS time presets, transition parameters, day cycle, midnight wrap, HUD and restore')



l=run(mods)
check(l,'''
local count=0
car.HandleParkInput=function(a)count=count+1;a.Shifter=0 end
pressed.SpaceBar=true;car.HandbrakeApplied=true;speed=5;go(25)
assert(count==0 and car.Shifter==3)
speed=0;go(6);assert(count==1 and car.Shifter==0 and car.HandbrakeApplied)
pressed.SpaceBar=nil;car.HandbrakeApplied=false;go(10)
assert(car.Shifter==0 and car.HandbrakeApplied and count==1)
hit("W");assert(car.Shifter==3 and not car.HandbrakeApplied)
pressed.SpaceBar=true;go(10);pressed.SpaceBar=nil;hit("S")
assert(count==2 and car.Shifter==1 and not car.HandbrakeApplied)
local sky=obj{["Time of Day"]=1630,["Animate Time of Day"]=true,["Night Brightness"]=2,
 ["Apply Exposure Settings"]=true,["Exposure Bias Night"]=-1,["Exposure Bias Day"]=0.5,["Exposure Bias Dawn/Dusk"]=1}
local find=FindAllOf
function FindAllOf(c) if c=="Ultra_Dynamic_Sky_C" then return {sky} end return find(c) end
local t=testmods[9]
go(45);assert(math.abs(sky["Night Brightness"]-1.1)<0.001)
hit("Insert");click(80,486)
click(711,295);go(6)
assert(t.cfg.period=="Özel" and t.cfg.custom==1110 and t.timeLabel()==" 18:30" and sky["Time of Day"]==1850)
click(883,295);go(6);assert(t.timeLabel()==" 18:31")
click(786,295);go(6);assert(t.timeLabel()==" 18:30")
click(920,198);assert(view.offset==2);click(752,350);go(8);assert(sky["Exposure Bias Day"]==1.5)
click(920,104);click(685,130);go(10);assert(sky["Exposure Bias Day"]==0.5)
click(920,198);click(752,405);go(10);assert(sky["Exposure Bias Day"]==1.5)
click(752,470);go(8);assert(sky["Exposure Bias Dawn/Dusk"]==2)
click(658,521);go(8);assert(t.cfg.nightLight==100 and sky["Night Brightness"]==2 and sky["Exposure Bias Night"]==-1)
click(920,104);click(752,295);go(6);assert(t.timeLabel()==" 23:59")
click(574,295);go(6);assert(t.timeLabel()==" 00:00")
click(711,295);go(6);assert(t.timeLabel()==" 18:30")
hit("Escape")
for _,s in ipairs(logs) do assert(not s:find("attempt to") and not s:find("RVTime tick") and not s:find("Panel render:"),s) end
''')
l=run(mods)
check(l,'''local t=testmods[9]
assert(t.cfg.custom==1110 and t.cfg.period=="Özel" and t.cfg.nightLight==100)
hit("Insert");click(80,486);click(920,563);click(420,550);click(570,370)
assert(t.cfg.period=="Oyun" and t.cfg.nightLight==55)''')
cfg.unlink(missing_ok=True)
print("PASS Space brake and park lock, forward/reverse restart, 18:30, minute steps, limits, lighting, reset and persistence")

l=run(mods)
check(l,'''
local fields={"Cloud Coverage","Rain","Fog","Wind Intensity","Snow","Dust","Thunder/Lightning"}
local function newWeather()
 local w=obj{}
 for i,k in ipairs(fields) do w[k]=i;w[k.." - Manual Override"]=k=="Fog" end
 return w
end
local w=newWeather()
local sky=obj{["Time of Day"]=1630,["Animate Time of Day"]=true}
local find=FindAllOf
local loaded=false
function FindAllOf(c)
 if c=="Ultra_Dynamic_Weather_C" then return loaded and {w} or nil end
 if c=="Ultra_Dynamic_Sky_C" then return {sky} end
 return find(c)
end
local t=testmods[9].cfg
hit("Insert");click(80,486);click(711,295);go(6)
assert(t.weather=="Oyun" and not w["Rain - Manual Override"])
click(575,352);assert(t.weather=="Güneşli")
loaded=true;go(45);assert(w.Rain==0 and w.Fog==0 and w["Cloud Coverage"]==0)
click(670,352);assert(t.weather=="Bulutlu" and w["Cloud Coverage"]==5)
click(760,352);assert(t.weather=="Yağmurlu" and w.Rain==7)
click(850,352);assert(t.weather=="Sisli" and w.Rain==0 and w.Fog==10)
click(663,410);assert(t.weather=="Yağmurlu" and w.Rain==5)
click(574,410);assert(t.rain==0 and w.Rain==0 and w["Cloud Coverage"]>0)
click(752,410);assert(t.rain==100 and w.Rain==10)
click(786,410);assert(t.rain==99 and w.Rain==9.9)
w.Rain=0;go(10);assert(w.Rain==9.9)
click(495,352);assert(t.weather=="Oyun" and t.custom==1110 and sky["Time of Day"]==1850)
for i,k in ipairs(fields) do assert(w[k]==i and w[k.." - Manual Override"]==(k=="Fog"),k) end
click(663,410);assert(w.Rain==5)
hit("Escape");assert(w.Rain==5)
for _,s in ipairs(logs) do assert(not s:find("attempt to") and not s:find("Weather:") and not s:find("RVTime tick") and not s:find("Panel render:"),s) end
''')
l=run(mods)
check(l,'''local t=testmods[9].cfg
assert(t.weather=="Yağmurlu" and t.rain==50)
hit("Insert");click(80,486);click(920,563);click(420,550);click(570,370)
assert(t.weather=="Oyun" and t.rain==70)''')
cfg.unlink(missing_ok=True)
print("PASS weather modes, late actor, 0/50/99/100%, restoration, independent clock, reload and reset")
os.chdir(base)
sandbox.cleanup()
