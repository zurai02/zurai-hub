-- Rayfield Gen2 v1.3.2 (9cfdd0aa)
-- loadstring(game:HttpGet("https://sirius.menu/gen2"))()
--
-- Copyright (c) 2026 Corridon Capital
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.
--
--
local a local aa,ab,ac,ad,ae,af,ag,ah,ai,aj,ak,al,b,c,d,e,f,g,h,i,j={function()local b,c,d=a(1)local e return(function(
...)local f,g,h,i,j,k,l=d(c.utility.variables),d(c.utility.image),d(c.utility.locale),d(c.utility.constants),d(c.utility
.heartbeat),d(c.utility.liveWindows),d(c.types)export type Theme=l.Theme export type Custom=l.Custom export type
CustomProps=l.CustomProps export type ChangeConnection=l.ChangeConnection export type Condition=l.Condition export type
Translator=l.Translator export type Translations=l.Translations export type WindowConfiguration=l.WindowConfiguration
export type WindowProps=l.WindowProps export type TabProps=l.TabProps export type TagProps=l.TagProps export type
SectionProps=l.SectionProps export type GroupProps=l.GroupProps export type ButtonProps=l.ButtonProps export type
ToggleProps=l.ToggleProps export type SliderProps=l.SliderProps export type DropdownProps=l.DropdownProps export type
InputProps=l.InputProps export type KeybindProps=l.KeybindProps export type ColorPickerProps=l.ColorPickerProps export
type StatProps=l.StatProps export type ProgressProps=l.ProgressProps export type ConsoleProps=l.ConsoleProps export type
TextProps=l.TextProps export type DividerProps=l.DividerProps export type NotifyProps=l.NotifyProps export type
ToastProps=l.ToastProps export type PopupBox=l.PopupBox export type PopupOption=l.PopupOption export type PopupProps=l.
PopupProps export type Moveable=l.Moveable export type Lockable=l.Lockable export type Window=l.Window export type Tab=l
.Tab export type Group=l.Group export type Button=l.Button export type Toggle=l.Toggle export type Slider=l.Slider
export type Dropdown=l.Dropdown export type Input=l.Input export type Keybind=l.Keybind export type ColorPicker=l.
ColorPicker export type Stat=l.Stat export type Progress=l.Progress export type Console=l.Console export type Section=l.
Section export type TabSection=l.TabSection export type Text=l.Text export type Divider=l.Divider export type Tag=l.Tag
export type Popup=l.Popup export type Rayfield=l.Rayfield type WindowModule={new:(l.WindowProps)->l.Window}local m={}::
Rayfield function m.RegisterIcons(n,o,p)g.registerIcons(o,p)end local function n()local o=Instance.new'ScreenGui'o.Name=
f.httpService:GenerateGUID(false)o.ClipToDeviceSafeArea=false o.DisplayOrder=i.displayOrder.banner o.IgnoreGuiInset=true
o.ResetOnSpawn=false o.Enabled=true o.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None o.ScreenInsets=Enum.
ScreenInsets.DeviceSafeInsets o.ZIndexBehavior=Enum.ZIndexBehavior.Sibling o.Parent=f.guiContainer local p=Instance.new
'ImageLabel'p.Name='Banner'p.AnchorPoint=Vector2.new(0.5,0.5)p.BackgroundColor3=Color3.fromRGB(255,255,255)p.
BackgroundTransparency=1 p.BorderColor3=Color3.fromRGB(0,0,0)p.BorderSizePixel=0 g.assign(p,'Image',i.icons.banner)p.
Position=UDim2.fromScale(0.5,0.5)p.Size=UDim2.fromOffset(262,60)p.Parent=o return o end function m.CreateWindow(o,p:l.
WindowProps):l.Window local q:l.Window?,r:(()->())?if f.secureMode then g.preload(function(s)if s<=0 then return end
local function t()if not q or q.unloaded then return end q:Notify{title=h.resolve'Secure mode',content=if s==1 then h.
resolve"An asset couldn't be cached and won't appear."else h.resolve"Some assets couldn't be cached and won't appear."}
end if q then t()else r=t end end)end local s,t,u=n(),pcall(function()return(d(c.components.window)::WindowModule).new(p
)end)if not t then s:Destroy()error(u,0)end local v=u::l.Window q=v local w,x=if typeof(p)=='table'then p.name or(p::any
).Name else nil,(v::any).configuration if typeof(w)=='string'and(x.autoSave or x.autoLoad)then local y,z=v:GetPath()if z
then k.claim(m,w,z,v)end end local y=if typeof(p)=='table'then p.heartbeat or(p::any).Heartbeat else nil if y~=nil then
j.start(y,function()local z=(v::any).screenGui return not v.unloaded and(z==nil or z.Parent~=nil)end)end if r then task.
spawn(r)r=nil end if f.secureMode then task.spawn(function()local z,A=f.fontManager:loadFont(i.fontAsset,Enum.FontWeight
.Medium),f.fontManager:loadFont(i.fontAsset,Enum.FontWeight.SemiBold)if not v.unloaded and z and A and z~=f.fallbackFont
and A~=f.fallbackFont then v:ChangeTheme{Font=z,TitleFont=A}end end)end task.spawn(function()task.wait(0.5)s:Destroy()
task.wait(0.5)if not v.unloaded then v:Show()end end)return v end return m end)()end,[3]=function()local b,c,d=a(3)local
e return(function(...)local f={}f.__index=f f.__type='Action'local g=c.Parent.Parent.utility local h,i,j=d(g.variables),
d(g.log),d(g.HapticEngine)function f.new(k,l)l=if typeof(l)=='table'then l else{}local m=setmetatable({window=assert(k,
'Missing argument #1 (Window expected)'),name=l.name or l.Name or'Action',icon=assert(l.icon or l.Icon,
'Missing argument (Icon expected)'),callback=assert(l.callback or l.Callback,'Missing argument (Function expected)'),
linkedTab=l.linkedTab or l.LinkedTab},f)m.action=m.window:Create('Frame',{Name=m.name,BorderSizePixel=0,LayoutOrder=-(l.
order or 0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Parent=m.window.actionContainer})m.iconLabel=m.window:
Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(20,20),BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,ImageTransparency=1,Parent=m.action},{ImageColor3=
'ActionColor'})m.interact=m.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),TextTransparency=1,Parent=m.action}
)local function n()if not m.window:_settled()then return end if m.linkedTab and m.window.selectedTab==m.linkedTab then
return end if m.isLit and m:isLit()then return end h.tweenService:Create(m.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle
.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.6}):Play()end m.window:Connect(m.interact.MouseButton1Click,
function()j.click()task.spawn(function()local o,p=pcall(m.callback)if not o then i.warn(`Rayfield encountered an error, with the callback for a {
m.__type} component named '{m.name}':`)i.print(p)end n()end)end)m.window:Connect(m.interact.MouseEnter,function()if not
m.window:_interactive()then return end h.tweenService:Create(m.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{ImageTransparency=0.2}):Play()end)m.window:Connect(m.interact.MouseLeave,n)return m end return f
end)()end,[4]=function()local b,c,d=a(4)local e return(function(...)local f={}f.__index=f f.__type='Button'local g=c.
Parent.Parent.utility local h,i,j,k,l,m=d(g.variables),d(g.functions),d(g.moveable),d(g.lockable),d(g.locale),d(g.
HapticEngine)function f.new(n,o)o=if typeof(o)=='table'then o else{}local p=setmetatable({tab=assert(n,
'Missing argument #1 (Tab expected)'),window=n.window,name=o.name or o.Name or'Button',icon=o.icon or o.Icon,description
=o.description or o.Description,compact=n.compact or false,callback=o.callback or o.Callback or function()end},f)if p.
compact then p:_buildCompact()else p:_buildFull()end if p.description and not p.compact then p.descriptor=d(c.Parent.
descriptor).new(p.tab,{description=p.description})end return p end function f._runCallback(n)n.window:_siaUsed(n,'press'
)n.window:_runGuarded(n,n.callback)end function f._buildFull(n)n.main=n.window:Create('Frame',{Size=UDim2.new(1,-20,0,43
),BorderSizePixel=0,Name=n.name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=n.tab.
tabPage},{BackgroundTransparency='ElementTransparency'})n.stroke=n.window:StyleElementBody(n.main)n.hoverOverlay=n.
window:CreateHoverOverlay(n.main)n.container=n.window:Create('Frame',{BorderSizePixel=0,Parent=n.main,Size=UDim2.new(0,
170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1})n.containerLayout=n.
window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,Parent=n.container})if n.icon then n.
iconLabel=n.window:Create('ImageLabel',{Image=n.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=n.container},{ImageColor3='ContentColor'})end n.title=n.window:
Create('TextLabel',{Text=l.t(n.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=
16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=n.container},{TextColor3='ContentColor',FontFace='Font'})n.interact=n.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),TextTransparency=1,Parent=n.main})n.window:_wireElementHover(n)n.window:ConnectFor(n,n.
interact.MouseButton1Click,function()m.click()h.tweenService:Create(n.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,
Enum.EasingDirection.Out),{Transparency=1}):Play()h.tweenService:Create(n.main,TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,43)}):Play()n:_runCallback()task.wait(0.11)h.tweenService:
Create(n.main,TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-20,0,43)}):
Play()h.tweenService:Create(n.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=n
.window.theme.ElementStrokeTransparency}):Play()end)end function f._buildCompact(n)local o=n.window n.main,n.stroke,n.
interact=o:_buildCompactRow(n.tab,n.name)n.hoverOverlay=n.interact o:Create('UIPadding',{PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),Parent=n.interact})o:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6
),Parent=n.interact})if n.icon then n.iconLabel=o:Create('ImageLabel',{Image=n.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,Parent=n.interact},{ImageColor3=
'ContentColor'})end n.title=o:Create('TextLabel',{Text=l.t(n.name),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,TextTransparency=1,Parent=n.interact},{TextColor3='ContentColor',
FontFace='Font'})o:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=n.title})n.window:_wireElementHover(n)n.
window:ConnectFor(n,n.interact.MouseButton1Click,function()m.click()h.tweenService:Create(n.stroke,TweenInfo.new(0.25,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()n:_runCallback()task.wait(0.11)h.tweenService:
Create(n.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=n.window.theme.
ElementStrokeTransparency}):Play()end)end function f._setShown(n,o,p)if o then n.window:_revealCommon(n,p)else n.window:
_hideCommon(n,p)end end function f._minWidth(n)local o=32 if n.icon then o+=22 end o+=i.textWidth(n.window.theme.Font,16
,l.resolve(n.name))return o end j(f)k(f)return f end)()end,[5]=function()local b,c,d=a(5)local e return(function(...)
local f=c.Parent.Parent.utility local g,h,i,j,k,l,m,n=d(f.variables),d(f.filesystem),d(f.constants),d(f.locale),d(f.
pointer),d(f.HapticEngine),{},5 function m.buildCollapsedFace(o)local p=o.showIconOnly o.collapsedIcon=o:Create(
'ImageLabel',{Name='CollapsedIcon',AnchorPoint=if p then Vector2.new(0.5,0.5)else Vector2.new(0,0.5),Position=if p then
UDim2.fromScale(0.5,0.5)else UDim2.new(0,16,0.5,0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Image=o.
showIcon,ZIndex=i.zIndex.restoreContent,ImageTransparency=1,Parent=o.main},{ImageColor3='TitlingColor'})o:Create(
'UICorner',{Parent=o.collapsedIcon},{CornerRadius='PillCornerRadius'})local q=o:Create('Frame',{Name='CollapsedText',
Visible=not p,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,50,0.5,0),Size=UDim2.new(1,-60,0,32),
BackgroundTransparency=1,ZIndex=i.zIndex.restoreContent,Parent=o.main})o:Create('UIListLayout',{Padding=UDim.new(0,1),
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=q})o.collapsedTitle=o:
Create('TextLabel',{Name='Title',Text=o.showName,Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,FontFace=g.brandFont(
Enum.FontWeight.Medium),RichText=true,TextSize=16,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1
,ZIndex=i.zIndex.restoreContent,TextTransparency=1,Parent=q},{TextColor3='TitlingColor'})o.collapsedSubtitle=o:Create(
'TextLabel',{Name='Subtitle',Text=j.t'Tap to show',Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,FontFace=g.
brandFont(Enum.FontWeight.Medium),TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,ZIndex=i.zIndex.
restoreContent,TextTransparency=1,Parent=q},{TextColor3='TitlingColor'})o.collapsedInteract=o:Create('TextButton',{Name=
'CollapsedInteract',BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,Visible=false,ZIndex=i
.zIndex.restoreInteract,Parent=o.main})m.bindCollapsedDrag(o)end function m.bindCollapsedDrag(o)local p,q,r,s,t=g.
userInputService,false,Vector2.zero,(Vector2.zero)local function u()if o.screenGui and o.screenGui.IgnoreGuiInset then
return g.guiService:GetGuiInset()end return Vector2.zero end o:Connect(o.collapsedInteract.InputBegan,function(v,w)if w
or not o.hidden or o.animating or k.held(t)then return end local x=v.UserInputType.Name if x~='MouseButton1'and x~=
'Touch'then return end t,q=v,false s=k.position(v)r=o.main.AbsolutePosition+o.main.AbsoluteSize*o.main.AnchorPoint-s end
)o:Connect(p.InputEnded,function(v)if not t or not k.releases(t,v)then return end t=nil if q then o._collapsedPosition=o
.main.Position return end l.click()o:ToggleHide()end)o:Connect(p.WindowFocusReleased,function()t=nil end)o:Connect(g.
runService.RenderStepped,function()if not t then return end if not o.hidden or o.animating then t=nil return end local v
=k.position(t)if not q and(v-s).Magnitude<n then return end q=true local w=v+r+u()o.main.Position=UDim2.fromOffset(w.X,w
.Y)end)end function m.isNewUser()local o=g.localPlayer if not o then return false end if typeof(h.isfile)~='function'or
typeof(h.writefile)~='function'then return true end local p,q,r=g.fileSystemManager:getPath'lastuser.txt',tostring(o.
UserId),true pcall(function()if h.isfile(p)then r=h.readfile(p)~=q end end)pcall(function()h.writefile(p,q)end)return r
end function m.setCollapsedShown(o,p,q)local r={[o.collapsedIcon]={ImageTransparency=if p then 0 else 1}}if not o.
showIconOnly then r[o.collapsedTitle]={TextTransparency=if p then 0 else 1}r[o.collapsedSubtitle]={TextTransparency=if p
then 0.5 else 1}end for s,t in r do if q then g.tweenService:Create(s,q,t):Play()else for u,v in t do s[u]=v end end end
end return m end)()end,[6]=function()local b,c,d=a(6)local e return(function(...)local f={}f.__index=f f.__type=
'ColorPicker'local g=c.Parent.Parent.utility local h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z,A,B=d(g.valueEvents),d(g.
variables),d(g.pointerDrag),d(g.functions),d(g.moveable),d(g.lockable),d(g.constants),d(g.locale),d(g.HapticEngine),
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.new(0.17,Color3.fromRGB(255
,255,0)),ColorSequenceKeypoint.new(0.33,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0,255,255)
),ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),ColorSequenceKeypoint.new(0.83,Color3.fromRGB(255,0,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(255,0,0))},41,52,Vector2.new(150,120),184,10,214,10,240,62,8,400 local C,D,E,
F,G,H,I,J={wide={height=190,previewPos=UDim2.new(1,-20,0,s+39),previewSize=UDim2.new(1,-(y+20),0,78),hexPos=UDim2.new(0,
y,0,s+90),hexSize=UDim2.new(1,-(y+20+z+A),0,30),alphaFieldPos=UDim2.new(1,-(20+z),0,s+90),alphaFieldSize=UDim2.new(0,z,0
,30)},narrow={height=296,previewPos=UDim2.new(1,-20,0,s+t.Y+40),previewSize=UDim2.new(1,-40,0,56),hexPos=UDim2.new(0,20,
0,s+t.Y+78),hexSize=UDim2.new(1,-(40+z+A),0,30),alphaFieldPos=UDim2.new(1,-(20+z),0,s+t.Y+78),alphaFieldSize=UDim2.new(0
,z,0,30)}},UDim2.new(1,-16,0,r/2),UDim2.fromOffset(40,22),TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.12,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)local function K(L)return math.clamp(L,0,1)end
local function L(M)return math.clamp(math.round(M),0,255)end local M={black=Color3.fromRGB(0,0,0),white=Color3.fromRGB(
255,255,255),red=Color3.fromRGB(255,0,0),green=Color3.fromRGB(0,255,0),blue=Color3.fromRGB(0,0,255),yellow=Color3.
fromRGB(255,255,0),cyan=Color3.fromRGB(0,255,255),magenta=Color3.fromRGB(255,0,255),orange=Color3.fromRGB(255,165,0),
purple=Color3.fromRGB(128,0,128),pink=Color3.fromRGB(255,105,180),brown=Color3.fromRGB(139,69,19),gray=Color3.fromRGB(
128,128,128),grey=Color3.fromRGB(128,128,128)}local function N(O,P,Q)if P<=0 then return Color3.new(Q,Q,Q)end
local function R(S,T,U)U=U%1 if U<0.16666666666666666 then return S+(T-S)*6*U elseif U<0.5 then return T elseif U<
0.6666666666666666 then return S+(T-S)*(0.6666666666666666-U)*6 end return S end local S=if Q<0.5 then Q*(1+P)else Q+P-Q
*P local T=2*Q-S return Color3.new(R(T,S,O+0.3333333333333333),R(T,S,O),R(T,S,O-0.3333333333333333))end local function O
(P)local Q={}for R in P:gmatch'[%d%.]+'do table.insert(Q,tonumber(R))end return Q end local function P(Q)if typeof(Q)~=
'string'then return nil end local R=(Q:lower():match'^%s*(.-)%s*$')or''if R==''then return nil end if M[R]then return M[
R]end local S,T=R:match'^(%a+)',O(R)if(S=='hsv'or S=='hsb')and#T>=3 then local U,V,W=(T[1]%360)/360,if T[2]>1 then T[2]/
100 else T[2],if T[3]>1 then T[3]/100 else T[3]return Color3.fromHSV(U,K(V),K(W))end if S=='hsl'and#T>=3 then local U,V,
W=(T[1]%360)/360,if T[2]>1 then T[2]/100 else T[2],if T[3]>1 then T[3]/100 else T[3]return N(U,K(V),K(W))end if(S=='rgb'
or S=='rgba')and#T>=3 then return Color3.fromRGB(L(T[1]),L(T[2]),L(T[3]))end local U=R:match'^#?(%x%x%x%x%x%x)$'or R:
match'^#?(%x%x%x)$'or R:match'^0x(%x%x%x%x%x%x)$'if U then local V,W=pcall(Color3.fromHex,U)if V then return W end end
if#T>=3 and not S then if T[1]<=1 and T[2]<=1 and T[3]<=1 then return Color3.new(K(T[1]),K(T[2]),K(T[3]))end return
Color3.fromRGB(L(T[1]),L(T[2]),L(T[3]))end return nil end local function Q(R,S)if typeof(R)=='Color3'then return R end
if typeof(R)=='string'then return P(R)or S end return S end function f.new(R,S)S=if typeof(S)=='table'then S else{}local
T=setmetatable({tab=assert(R,'Missing argument #1 (Tab expected)'),window=R.window,name=S.name or S.Name or
'Color Picker',icon=S.icon or S.Icon,description=S.description or S.Description,forgetState=S.forgetState or S.
ForgetState or R.forgetState,callback=S.callback or S.Callback or function()end,_isOpen=false},f)T.value=Q(S.color or S.
Color or S.value or S.Value or S.default,Color3.fromRGB(255,255,255))T.hue,T.sat,T.val=T.value:ToHSV()local U=S.alpha or
S.Alpha T.alpha=if type(U)=='number'then K(U)else 1 T.flag=S.flag or S.Flag or(not T.forgetState and k.
deriveFlagFromName(T.name)or nil)T.window:_registerControl(T)T.main=T.window:Create('Frame',{Size=UDim2.new(1,-20,0,r),
BorderSizePixel=0,Name=T.name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=T.tab.tabPage
},{BackgroundTransparency='ElementTransparency'})T.stroke=T.window:StyleElementBody(T.main)T.hoverOverlay=T.window:
CreateHoverOverlay(T.main)T:_buildHeader()T:_buildPicker()T.window:ConnectFor(T,T.interact.MouseButton1Click,function()p
.click()if T._isOpen then T:_close()else T:_open()end end)T.window:ConnectFor(T,T.main.MouseEnter,function()if T._isOpen
or not T.window:_interactive()then return end local V=T.window.theme i.tweenService:Create(T.stroke,G,{Transparency=V.
ElementStrokeHoverTransparency,Color=V.ElementStrokeHover}):Play()i.tweenService:Create(T.title,G,{TextColor3=V.
ElementTextHoverColor}):Play()i.tweenService:Create(T.hoverOverlay,G,{BackgroundTransparency=0.97}):Play()end)T.window:
ConnectFor(T,T.main.MouseLeave,function()local V=T.window.theme i.tweenService:Create(T.stroke,G,{Transparency=V.
ElementStrokeTransparency,Color=V.ElementStroke}):Play()i.tweenService:Create(T.title,G,{TextColor3=V.ContentColor}):
Play()i.tweenService:Create(T.hoverOverlay,G,{BackgroundTransparency=1}):Play()end)if T.description then T.descriptor=d(
c.Parent.descriptor).new(T.tab,{description=T.description})end T:_applyPickerVisibility(false,false)T:
_setControlsVisible(false)T.window:ConnectFor(T,T.main:GetPropertyChangedSignal'AbsoluteSize',function()if T.window.
animating or(T.window.hidden and T.window.hasShownOnce)then return end T:_applyLayout()end)T:_applyLayout()T:_render
'instant'return T end function f._buildHeader(R)R.container=R.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position
=UDim2.new(0,20,0,r/2),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=R.main}
)R.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=
Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=R.container})if R.icon then R.iconLabel=R.
window:Create('ImageLabel',{Image=R.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=
5,ImageTransparency=1,Parent=R.container},{ImageColor3='ContentColor'})end R.title=R.window:Create('TextLabel',{Text=o.
t(R.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=R.container},{
TextColor3='ContentColor',FontFace='Font'})R.preview=R.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=D,
Size=E,BackgroundColor3=R.value,BorderSizePixel=0,ZIndex=3,BackgroundTransparency=1,Parent=R.main})R.window:Create(
'UICorner',{CornerRadius=UDim.new(0,8),Parent=R.preview})R.previewShadow=R.window:CreateGlow(R.preview,R.value,20,1)R.
invisibleGroup=R.window:Create('Frame',{Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=R.preview})R.window:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=R.invisibleGroup})R.
invisibleIcon=R.window:Create('ImageLabel',{Image=n.icons.colorpicker,Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,ImageTransparency=1,Parent=R.invisibleGroup},{ImageColor3=
'ContentColor'})R.invisibleText=R.window:Create('TextLabel',{Text=o.t'Invisible',Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=R.invisibleGroup},{TextColor3='ContentColor',FontFace='Font'})R.interact=R.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,r),Position=UDim2.fromScale(0,0),BorderSizePixel=0,Text='',
TextTransparency=1,AutoButtonColor=false,ZIndex=10,Parent=R.main})end function f._buildMap(R)R.map=R.window:Create(
'Frame',{Position=UDim2.fromOffset(20,s),Size=UDim2.fromOffset(t.X,t.Y),BackgroundColor3=Color3.fromHSV(R.hue,1,1),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=R.main})R.window:Create('UICorner',{CornerRadius=UDim.new(0,8
),Parent=R.map})R.mapStroke=R.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=R.map})R
.satOverlay=R.window:Create('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=3,BackgroundTransparency=1,Parent=R.map})R.window:Create('UICorner',{CornerRadius=UDim.new(0,8)
,Parent=R.satOverlay})R.window:Create('UIGradient',{Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)},Parent=R.satOverlay})R.valOverlay=R.window:Create('Frame',{Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=R.map})R.window:
Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=R.valOverlay})R.window:Create('UIGradient',{Rotation=90,
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)},Parent=R.valOverlay})
end function f._buildPicker(R)R:_buildMap()R.satCursor=R.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=
UDim2.fromOffset(12,12),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=6,BackgroundTransparency=1
,Parent=R.map})R.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=R.satCursor})R.satCursorStroke=R.window:
Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=R.satCursor})R.mapInteract=R.
window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,
AutoButtonColor=false,ZIndex=7,Parent=R.map})R.hueBar=R.window:Create('Frame',{Position=UDim2.fromOffset(u,s),Size=UDim2
.fromOffset(v,t.Y),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,
Parent=R.main})R.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=R.hueBar})R.window:Create('UIGradient',{
Color=q,Rotation=90,Parent=R.hueBar})R.hueHandle=R.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=
UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(v+8,8),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=
4,BackgroundTransparency=1,Parent=R.hueBar})R.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=R.hueHandle})R
.hueHandleStroke=R.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=R.
hueHandle})R.hueInteract=R.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=6,Parent=R.
hueBar})R.alphaBar=R.window:Create('Frame',{Position=UDim2.fromOffset(w,s),Size=UDim2.fromOffset(x,t.Y),BackgroundColor3
=R.value,BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=R.main})R.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=R.alphaBar})R.alphaGradient=R.window:Create('UIGradient',{Rotation=90,Transparency=NumberSequence.
new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)},Parent=R.alphaBar})R.alphaHandle=R.window:Create(
'Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(x+8,8),BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=R.alphaBar})R.window:Create(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=R.alphaHandle})R.alphaHandleStroke=R.window:Create('UIStroke',{Color=
Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=R.alphaHandle})R.alphaInteract=R.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=6,Parent=R.alphaBar})R.hexBox=R.window:Create(
'Frame',{Position=UDim2.new(0,y,0,s+90),Size=UDim2.new(1,-(y+20),0,30),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=R.main})R.window:Create('UICorner',{CornerRadius=UDim.new(0,8
),Parent=R.hexBox})R.hexBoxStroke=R.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=R.
hexBox})R.hexInput=R.window:Create('TextBox',{Text='#'..R.value:ToHex():upper(),PlaceholderText=o.t'Smart Input',Size=
UDim2.new(1,-14,1,0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,
BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3,TextTransparency
=1,Parent=R.hexBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})R.alphaBox=R.window
:Create('Frame',{Position=UDim2.new(0,y,0,s+90),Size=UDim2.fromOffset(z,30),BackgroundColor3=Color3.fromRGB(255,255,255)
,BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=R.main})R.window:Create('UICorner',{CornerRadius=UDim.new(0,
8),Parent=R.alphaBox})R.alphaBoxStroke=R.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,
Parent=R.alphaBox})R.alphaInput=R.window:Create('TextBox',{Text=tostring(math.round(R.alpha*100))..'%',PlaceholderText=
'100%',Size=UDim2.new(1,-10,1,0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,
ZIndex=3,TextTransparency=1,Parent=R.alphaBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3=
'PlaceholderColor'})for S,T in{sat=R.mapInteract,hue=R.hueInteract,alpha=R.alphaInteract}do R.window:ConnectFor(R,T.
InputBegan,function(U)if not R._isOpen or R._drag then return end if U.UserInputType==Enum.UserInputType.MouseButton1 or
U.UserInputType==Enum.UserInputType.Touch then R._drag=S R:_setHeld(S)j(R,U,f._pump,true)end end)end R.window:
ConnectFor(R,R.hexInput.FocusLost,function()local S=P(R.hexInput.Text)if S then R:Set(S)else R.hexInput.Text='#'..R.
value:ToHex():upper()end end)R.window:ConnectFor(R,R.alphaInput.FocusLost,function()local S=tonumber((R.alphaInput.Text:
gsub('[^%d%.]','')))if S then R:SetAlpha(K(S/100))else R.alphaInput.Text=tostring(math.round(R.alpha*100))..'%'end end)
end function f._endDrag(R)R._drag=nil R:_setHeld(nil)if R._dragConnection then R._dragConnection:Disconnect()R.
_dragConnection=nil end R.window:_siaUsed(R,'set')R.window:_persist(R)end function f._setHeld(R,S)local T,U,V=if S==
'sat'then UDim2.fromOffset(16,16)else UDim2.fromOffset(12,12),if S=='hue'then UDim2.fromOffset(v+12,10)else UDim2.
fromOffset(v+8,8),if S=='alpha'then UDim2.fromOffset(x+12,10)else UDim2.fromOffset(x+8,8)i.tweenService:Create(R.
satCursor,J,{Size=T}):Play()i.tweenService:Create(R.hueHandle,J,{Size=U}):Play()i.tweenService:Create(R.alphaHandle,J,{
Size=V}):Play()end function f._mouseLocation(R)local S,T=i.userInputService:GetMouseLocation(),R.window.screenGui if T
and T.IgnoreGuiInset then return S-i.guiService:GetGuiInset()end return S end function f._pump(R,S)local T,U,V,W=R.hue,R
.sat,R.val,R.alpha if R._drag=='sat'then local X=R.map.AbsoluteSize if X.X<=0 or X.Y<=0 then return end local Y=S or R:
_mouseLocation()R.sat=K((Y.X-R.map.AbsolutePosition.X)/X.X)R.val=1-K((Y.Y-R.map.AbsolutePosition.Y)/X.Y)elseif R._drag==
'hue'then local X=R.hueBar.AbsoluteSize.Y if X<=0 then return end local Y=S or R:_mouseLocation()R.hue=K((Y.Y-R.hueBar.
AbsolutePosition.Y)/X)elseif R._drag=='alpha'then local X=R.alphaBar.AbsoluteSize.Y if X<=0 then return end local Y=S or
R:_mouseLocation()R.alpha=1-K((Y.Y-R.alphaBar.AbsolutePosition.Y)/X)else return end if R.hue==T and R.sat==U and R.val==
V and R.alpha==W then return end R.value=Color3.fromHSV(R.hue,R.sat,R.val)R:_render'drag'h.changed(R)R:_fireCallback()
end function f._render(R,S)local T,U,V,W,X,Y=Color3.fromHSV(R.hue,1,1),UDim2.new(R.sat,0,1-R.val,0),UDim2.new(0.5,0,R.
hue,0),UDim2.new(0.5,0,1-R.alpha,0),1-R.alpha,1-0.4*R.alpha if S=='instant'then R.map.BackgroundColor3=T R.satCursor.
Position,R.satCursor.BackgroundColor3=U,R.value R.hueHandle.Position,R.hueHandle.BackgroundColor3=V,T R.alphaBar.
BackgroundColor3=R.value R.alphaHandle.Position,R.alphaHandle.BackgroundColor3=W,R.value R.preview.BackgroundColor3=R.
value R.previewShadow.Color=R.value if not R.window.hidden then R.preview.BackgroundTransparency=X R.previewShadow.
Transparency=Y end else local Z=if S=='drag'then I else H i.tweenService:Create(R.map,Z,{BackgroundColor3=T}):Play()i.
tweenService:Create(R.satCursor,Z,{Position=U,BackgroundColor3=R.value}):Play()i.tweenService:Create(R.hueHandle,Z,{
Position=V,BackgroundColor3=T}):Play()i.tweenService:Create(R.alphaHandle,Z,{Position=W,BackgroundColor3=R.value}):Play(
)i.tweenService:Create(R.alphaBar,H,{BackgroundColor3=R.value}):Play()local _,aa={BackgroundColor3=R.value},{Color=R.
value}if not R.window.hidden then _.BackgroundTransparency=X aa.Transparency=Y end i.tweenService:Create(R.preview,H,_):
Play()i.tweenService:Create(R.previewShadow,H,aa):Play()end if not R.hexInput:IsFocused()then R.hexInput.Text='#'..R.
value:ToHex():upper()end if not R.alphaInput:IsFocused()then R.alphaInput.Text=tostring(math.round(R.alpha*100))..'%'end
R:_renderInvisible(S~='instant')end function f._renderInvisible(aa,R)local S=0 if aa._isOpen and not aa.window.hidden
then S=K((0.12-aa.alpha)/0.12)end local T=1-S if R then i.tweenService:Create(aa.invisibleIcon,G,{ImageTransparency=T}):
Play()i.tweenService:Create(aa.invisibleText,G,{TextTransparency=T}):Play()else aa.invisibleIcon.ImageTransparency=T aa.
invisibleText.TextTransparency=T end end function f._fireCallback(aa)aa.window:_runGuarded(aa,aa.callback,aa.value,aa.
alpha)end function f._open(aa)if aa._isOpen then return end aa._isOpen=true aa:_setControlsVisible(true)if aa.
_outsideClickConn then aa.window:Disconnect(aa._outsideClickConn)end aa._outsideClickConn=aa.window:Connect(i.
userInputService.InputBegan,function(R)if R.UserInputType~=Enum.UserInputType.MouseButton1 and R.UserInputType~=Enum.
UserInputType.Touch then return end local S,T,U=R.Position,aa.main.AbsolutePosition,aa.main.AbsoluteSize if S.X<T.X or S
.X>T.X+U.X or S.Y<T.Y or S.Y>T.Y+U.Y then aa:_close()end end)i.tweenService:Create(aa.main,F,{Size=UDim2.new(1,-20,0,aa.
_openHeight)}):Play()i.tweenService:Create(aa.preview,F,{Position=aa._previewOpenPos,Size=aa._previewOpenSize}):Play()aa
:_applyPickerVisibility(true,true)aa:_renderInvisible(true)end function f._close(aa)if not aa._isOpen then return end aa
._isOpen=false if aa._outsideClickConn then aa.window:Disconnect(aa._outsideClickConn)aa._outsideClickConn=nil end if aa
._drag then aa:_endDrag()end if aa.hexInput:IsFocused()then aa.hexInput:ReleaseFocus()end if aa.alphaInput:IsFocused()
then aa.alphaInput:ReleaseFocus()end aa:_applyPickerVisibility(false,true)aa:_renderInvisible(true)i.tweenService:
Create(aa.preview,F,{Position=D,Size=E}):Play()i.tweenService:Create(aa.main,F,{Size=UDim2.new(1,-20,0,r)}):Play()task.
delay(G.Time,function()if not aa._isOpen then aa:_setControlsVisible(false)end end)end function f._applyPickerVisibility
(aa,R,S)local T={[aa.map]={BackgroundTransparency=if R then 0 else 1},[aa.satOverlay]={BackgroundTransparency=if R then
0 else 1},[aa.valOverlay]={BackgroundTransparency=if R then 0 else 1},[aa.mapStroke]={Transparency=if R then 0.9 else 1}
,[aa.satCursor]={BackgroundTransparency=if R then 0 else 1},[aa.satCursorStroke]={Transparency=if R then 0 else 1},[aa.
hueBar]={BackgroundTransparency=if R then 0 else 1},[aa.hueHandle]={BackgroundTransparency=if R then 0 else 1},[aa.
hueHandleStroke]={Transparency=if R then 0 else 1},[aa.alphaBar]={BackgroundTransparency=if R then 0 else 1},[aa.
alphaHandle]={BackgroundTransparency=if R then 0 else 1},[aa.alphaHandleStroke]={Transparency=if R then 0 else 1},[aa.
hexBox]={BackgroundTransparency=if R then 0.9 else 1},[aa.hexBoxStroke]={Transparency=if R then 0.85 else 1},[aa.
hexInput]={TextTransparency=if R then 0.4 else 1},[aa.alphaBox]={BackgroundTransparency=if R then 0.9 else 1},[aa.
alphaBoxStroke]={Transparency=if R then 0.85 else 1},[aa.alphaInput]={TextTransparency=if R then 0.4 else 1}}for U,V in
T do if S then i.tweenService:Create(U,G,V):Play()else for W,X in V do U[W]=X end end end end function f.
_setControlsVisible(aa,R)for S,T in{aa.map,aa.hueBar,aa.alphaBar,aa.hexBox,aa.alphaBox}do T.Visible=R end end function f
._applyLayout(aa)local R=aa.main.AbsoluteSize.X local S=if R>0 and R<B then'narrow'else'wide'if S==aa._layoutMode then
return end aa._layoutMode=S local T=C[S]aa._openHeight=T.height aa._previewOpenPos=T.previewPos aa._previewOpenSize=T.
previewSize aa.hexBox.Position=T.hexPos aa.hexBox.Size=T.hexSize aa.alphaBox.Position=T.alphaFieldPos aa.alphaBox.Size=T
.alphaFieldSize if aa._isOpen then i.tweenService:Create(aa.main,F,{Size=UDim2.new(1,-20,0,aa._openHeight)}):Play()i.
tweenService:Create(aa.preview,F,{Position=aa._previewOpenPos,Size=aa._previewOpenSize}):Play()end end function f.Set(aa
,R,S)aa.value=Q(R,aa.value)aa.hue,aa.sat,aa.val=aa.value:ToHSV()aa:_render(if aa._isOpen then'animate'else'instant')h.
changed(aa,S)if not S then aa:_fireCallback()aa.window:_persist(aa)end end function f.SetAlpha(aa,R,S)aa.alpha=K(if
type(R)=='number'then R else aa.alpha)aa:_render(if aa._isOpen then'animate'else'instant')h.changed(aa,S)if not S then
aa:_fireCallback()aa.window:_persist(aa)end end function f._serialize(aa)return aa.value:ToHex()..string.format('%02x',
math.clamp(math.round((aa.alpha or 1)*255),0,255))end function f._deserialize(aa,R)local S,T=(tostring(R))if#S>=8 then T
=(tonumber(S:sub(7,8),16)or 255)/255 S=S:sub(1,6)end local U,V=pcall(Color3.fromHex,S)if not U then return end if T then
aa:SetAlpha(T,true)end aa:Set(V)end function f._setShown(aa,R,S)local T=aa.window if R then T:_revealCommon(aa,S)T:
_reveal(aa.preview,{BackgroundTransparency=1-aa.alpha},S)T:_reveal(aa.previewShadow,{Transparency=1-0.4*aa.alpha},S)else
T:_hideCommon(aa,S)T:_reveal(aa.preview,{BackgroundTransparency=1},S)T:_reveal(aa.previewShadow,{Transparency=1},S)if aa
._isOpen then aa:_close()end end end l(f)m(f)return f end)()end,[7]=function()local aa,b,c=a(7)local d return(function(
...)local e={}e.__index=e e.__type='Console'local f=b.Parent.Parent.utility local g,h,i,j,k,l,m,n,o,p,q=c(f.moveable),c(
f.locale),120,48,24,17,12,12,1.25,200,Font.fromEnum(Enum.Font.Code)function e.new(r,s)s=if typeof(s)=='table'then s else
{}local t=setmetatable({tab=assert(r,'Missing argument #1 (Tab expected)'),window=r.window,name=s.name or s.Name,
description=s.description or s.Description,height=math.max(tonumber(s.height or s.Height)or i,j),follow=s.follow or s.
Follow or false,maxLines=math.max(tonumber(s.maxLines or s.MaxLines)or p,1),lines={},lineLabels={},head=1,nextOrder=1,
textDirty=true},e)t:_build()t:_setLines(s.text or s.Text or'')if t.description then t.descriptor=c(b.Parent.descriptor).
new(t.tab,{description=t.description})end return t end function e.Get(r):string if r.textDirty then r.text=table.concat(
r.lines,'\n')r.textDirty=false end return r.text end function e._setLines(r,s)s=if type(s)=='string'then s else
tostring(s)table.clear(r.lines)if s~=''then for t in string.gmatch(s..'\n','([^\n]*)\n')do table.insert(r.lines,t)end
end r:_trim()r:_flush()end function e._trim(r)local s=#r.lines-r.maxLines if s<=0 then return end table.move(r.lines,s+1
,#r.lines,1)for t=#r.lines,#r.lines-s+1,-1 do r.lines[t]=nil end end function e._makeLabel(r)return r.window:Create(
'TextLabel',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
FontFace=q,TextSize=n,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,
LineHeight=o,RichText=false,TextTransparency=r._textTransparency or 1,Parent=r.scroll},{TextColor3='ContentColor'})end
local function r(s:string):string return if s==''then' 'else s end function e._flush(s)s.textDirty=true for t,u in s.
lines do local v=s.lineLabels[t]if not v then v=s:_makeLabel()s.lineLabels[t]=v end v.LayoutOrder=t v.Text=r(u)v.Visible
=true end for t=#s.lines+1,#s.lineLabels do s.lineLabels[t].Visible=false end s.head=1 s.nextOrder=#s.lines+1 s:_follow(
)end function e._pushLine(s,t:string)s.textDirty=true if#s.lines<s.maxLines then table.insert(s.lines,t)local u=#s.lines
local v=s.lineLabels[u]if not v then v=s:_makeLabel()s.lineLabels[u]=v end v.LayoutOrder=s.nextOrder v.Text=r(t)v.
Visible=true s.nextOrder+=1 return end table.move(s.lines,2,#s.lines,1)s.lines[#s.lines]=t local u=s.lineLabels[s.head]u
.LayoutOrder=s.nextOrder u.Text=r(t)u.Visible=true s.nextOrder+=1 s.head=(s.head%#s.lineLabels)+1 end function e._build(
s)local t=if s.name then k else 0 s.main=s.window:Create('Frame',{Size=UDim2.new(1,-20,0,s.height+t+l*2),BorderSizePixel
=0,Name=s.name or'Console',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=s.tab.tabPage},{
BackgroundTransparency='ElementTransparency'})s.stroke=s.window:StyleElementBody(s.main)if s.name then s.container=s.
window:Create('Frame',{Size=UDim2.new(1,-l*2,0,16),Position=UDim2.new(0,l,0,l),BackgroundTransparency=1,BorderSizePixel=
0,Parent=s.main})s.title=s.window:Create('TextLabel',{Text=h.t(s.name),Size=UDim2.fromScale(1,1),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=s.container},{
TextColor3='ContentColor',FontFace='Font'})end s.panel=s.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=
UDim2.new(0.5,0,1,-l),Size=UDim2.new(1,-l*2,0,s.height),BorderSizePixel=0,ClipsDescendants=true,BackgroundTransparency=1
,Parent=s.main},{BackgroundColor3='StatBackground'})s.window:Create('UICorner',{Parent=s.panel},{CornerRadius=
'ElementCornerRadius'})s.panelStroke=s.window:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Transparency=1,Parent=s.panel},{Color='SurfaceStroke'})s.scroll=s.window:Create('ScrollingFrame',{Size=UDim2.new(1,-m*2,
1,-m*2),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,
AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.
ScrollingDirection.Y,Parent=s.panel})s.scrollLayout=s.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Left,VerticalAlignment=Enum.VerticalAlignment.Top,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=s.scroll})s:_watchCanvas()end function e._pin(s)local t=s.scroll if not t or not t.Parent
then return end t.CanvasPosition=Vector2.new(0,t.AbsoluteCanvasSize.Y)end function e._follow(s)if not s.follow then
return end s:_pin()task.defer(function()s:_pin()end)end function e._watchCanvas(s)s.window:ConnectFor(s,s.scrollLayout:
GetPropertyChangedSignal'AbsoluteContentSize',function()if s.follow then s:_pin()end end)end function e.Set(s,t)s:
_setLines(t)end function e.Append(s,t)t=if type(t)=='string'then t else tostring(t)for u in string.gmatch(t..'\n',
'([^\n]*)\n')do s:_pushLine(u)end s:_follow()end function e.Clear(s)table.clear(s.lines)s:_flush()end function e.Copy(s)
:boolean local t=(getgenv and getgenv().setclipboard)or setclipboard if typeof(t)~='function'then return false end
return(pcall(t,s:Get()))end function e.SetHeight(s,t)s.height=math.max(tonumber(t)or i,j)local u=if s.name then k else 0
s.panel.Size=UDim2.new(1,-l*2,0,s.height)s.main.Size=UDim2.new(1,-20,0,s.height+u+l*2)end function e._setShown(s,t,u)
local v=s.window v:_reveal(s.main,{BackgroundTransparency=if t then v.theme.ElementTransparency or 0 else 1},u)v:
_reveal(s.stroke,{Transparency=if t then v.theme.ElementStrokeTransparency else 1},u)v:_reveal(s.panel,{
BackgroundTransparency=if t then 0 else 1},u)v:_reveal(s.panelStroke,{Transparency=if t then 0.9 else 1},u)s.
_textTransparency=if t then 0.15 else 1 for w,x in s.lineLabels do v:_reveal(x,{TextTransparency=s._textTransparency},u)
end if s.title then v:_reveal(s.title,{TextTransparency=if t then 0 else 1},u)end if s.descriptor then v:_reveal(s.
descriptor.titleLabel,{TextTransparency=if t then 0.7 else 1},u)end end function e.Remove(s)if s.Destroy then s:Destroy(
)return end if s.descriptor then s.descriptor:Remove()end s.main:Destroy()end g(e)return e end)()end,[8]=function()local
aa,b,c=a(8)local d return(function(...)local e=b.Parent.Parent.utility local f,g,h=c(e.valueEvents),c(b.Parent.element),
{}h.__index=h h.__type='Custom'function h.new(i,j)assert(type(j.render)=='function','Custom.render is required')local k=
type(j.value)assert(k=='boolean'or k=='number'or k=='string','Expected a boolean, number or string')local l=
setmetatable({tab=i,window=i.window,name=j.name or'Custom',flag=j.flag,forgetState=j.forgetState or i.forgetState,value=
j.value,callback=j.callback,update=j.update,_customShown=not i.window.hidden},h)l.main=l.window:Create('Frame',{Name=l.
name,BackgroundTransparency=1,Size=UDim2.new(1,-20,0,j.height or 40),Visible=not l.window.hidden,Parent=i.tabPage})local
m,n=pcall(function()local m=j.render(l.main,l,l.window.theme)assert(m==nil or type(m)=='function',
'Expected a cleanup function or nil')l._cleanup=m l:_refreshTheme()end)if not m then g.teardown(l.window,{l})l.window:
DestroySubtree(l.main)error(n,2)end l.window:_registerControl(l)return l end function h.Connect(i,j,k)return i.window:
ConnectFor(i,j,function(...)if not i.locked and not i.tab.locked and not i._destroyed then k(...)end end)end function h.
_refreshTheme(i)if i.update then i.update(i.main,i.value,i.window.theme)end end function h.Set(i,j,k)if i._destroyed or
type(j)~=type(i.value)or j==i.value then return end i.value=j i:_refreshTheme()f.changed(i,k)if not k and i.callback
then i.window:_runGuarded(i,i.callback,j)end if not k then i.window:_persist(i)end end function h._setShown(i,j)i.
_customShown=j i.main.Visible=j and i._effectiveVisible~=false end c(e.lockable)(h)c(e.moveable)(h)return h end)()end,[9
]=function()local aa,b,c=a(9)local d return(function(...)local e={}e.__index=e e.__type='Descriptor'local f=c(b.Parent.
Parent.utility.locale)function e.new(g,h)h=if typeof(h)=='table'then h else{}local i=setmetatable({tab=assert(g,
'Missing argument #1 (Tab expected)'),window=g.window,description=h.description or h.Description or''},e)i.main=i.window
:Create('Frame',{AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Size=UDim2.new(1,-30,0,0),Parent=i.tab.
tabPage})i.window:Create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Parent=i.main})i.titleLabel=i.window:
Create('TextLabel',{AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,RichText=true,Size=UDim2.new(1,-90,0,0),
Text=f.t(i.description),TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=i
.main},{TextColor3='ContentColor',FontFace='Font'})i.window:Create('Frame',{BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=1,Size=UDim2.fromOffset(0,15),Parent=i.main})return i end return e end)()end,[10]=function()local aa,b,c=a(
10)local d return(function(...)local e={}e.__index=e e.__type='Divider'local f,g,h,i,j,k,l,m,n=c(b.Parent.Parent.utility
.moveable),c(b.Parent.Parent.utility.locale),1,12,10,14,12,0.88,0.55 function e.new(o,p)p=if typeof(p)=='table'then p
else{}local q,r=p.spacing or p.Spacing,p.text or p.Text local s=setmetatable({tab=assert(o,
'Missing argument #1 (Tab expected)'),window=o.window,text=if r~=nil then tostring(r)else'',spacing=if type(q)=='number'
then math.max(q,0)else i,line=p.line~=false and p.Line~=false},e)s.main=s.window:Create('Frame',{Size=UDim2.new(1,-40,0,
0),BorderSizePixel=0,Name='Divider',BackgroundTransparency=1,Parent=s.tab.tabPage})s.window:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,j),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment
=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,Parent=s.main})if s.line then s.left=
s:_buildHalf(1)end if s.text~=''then s:_buildLabel()end s:_applyHeight()return s end function e._buildHalf(o,p)local q=o
.window:Create('Frame',{Size=UDim2.new(0,0,0,h),BorderSizePixel=0,LayoutOrder=p,BackgroundTransparency=1,Parent=o.main},
{BackgroundColor3='ContentColor'})o.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=q})return q end
function e._buildLabel(o)o.title=o.window:Create('TextLabel',{Text=g.t(o.text),Size=UDim2.fromOffset(0,k),AutomaticSize=
Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=l,TextXAlignment=Enum.TextXAlignment.Center,
LayoutOrder=2,TextTransparency=1,Parent=o.main},{TextColor3='ContentColor',FontFace='Font'})if o.line then o.right=o:
_buildHalf(3)end end function e._applyHeight(o)local p=if o.text~=''then k elseif o.line then h else 0 o.main.Size=UDim2
.new(1,-40,0,o.spacing*2+p)end function e.Set(o,p)o.text=if p~=nil then tostring(p)else''if o.text~=''and not o.title
then o:_buildLabel()if not o.window.hidden then o:_setShown(true,true)end end if o.title then o.window:_bindLocale(o.
title,'Text',o.text)local q=o.text~=''o.title.Visible=q if o.right then o.right.Visible=q end end o:_applyHeight()end
function e._setShown(o,p,q)local r,s=o.window,if p then m else 1 r:_reveal(o.left,{BackgroundTransparency=s},q)r:
_reveal(o.right,{BackgroundTransparency=s},q)r:_reveal(o.title,{TextTransparency=if p then n else 1},q)end f(e)return e
end)()end,[11]=function()local aa,b,c=a(11)local d return(function(...)local e={}e.__index=e e.__type='Drag'local f=b.
Parent.Parent.utility local g,h=c(f.variables),c(f.constants)function e.new(i,j)j=if typeof(j)=='table'then j else{}
local k=setmetatable({window=assert(i,'Missing argument #1 (Window expected)')},e)k.drag=k.window:Create('Frame',{
BackgroundTransparency=1,Size=UDim2.fromOffset(150,20),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,k.
window.size.Y.Offset/2+15),ZIndex=h.zIndex.drag,Visible=false,Parent=k.window.screenGui})k.dragCosmetic=k.window:Create(
'Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.3)
,ZIndex=h.zIndex.drag,BackgroundTransparency=1,Size=UDim2.fromOffset(0,4),Parent=k.drag})k.window:Create('UICorner',{
CornerRadius=UDim.new(0,20),Parent=k.dragCosmetic})k.window:CreateGlow(k.dragCosmetic,Color3.fromRGB(255,255,255),10,0.5
)k.dragInteract=k.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),TextTransparency=1,
ZIndex=h.zIndex.drag,Parent=k.drag})local l,m,n,o=Vector2.zero,(k.window.screenGui)if m and m.IgnoreGuiInset then l=g.
guiService:GetGuiInset()end local function p()if n.UserInputType==Enum.UserInputType.Touch then local q=n.Position
return Vector2.new(q.X,q.Y)end return g.userInputService:GetMouseLocation()end local function q()local r=p()+o+l local s
,t=r.X,r.Y if k.window.settings and k.window.settings.keepOnScreen then local u,v,w=k.window.main.AbsoluteSize,k.window.
screenGui.AbsoluteSize,8 local x,y=u.X/2,u.Y/2 s=math.clamp(s,x+w,math.max(x+w,v.X-x-w))t=math.clamp(t,y+w,math.max(y+w,
v.Y-y-w))end local u,v=UDim2.fromOffset(s,t),UDim2.fromOffset(s,t+(k.window.main.Size.Y.Offset/2+15))return u,v end k.
window:Connect(k.drag.MouseEnter,function()if not n and not k.window.hidden then k.window:_transition(k.dragCosmetic,
TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency=0.5,Size=UDim2.new(0,120,0,4)
})end end)k.window:Connect(k.drag.MouseLeave,function()if not n and not k.window.hidden then k.window:_transition(k.
dragCosmetic,TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency=0.7,Size=UDim2.
new(0,100,0,4)})end end)local function r()if not n then return end if not k.window:_interactive()then n=nil return end k
.window:_transition(k.dragCosmetic,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,
100,0,4),BackgroundTransparency=0.7})local s,t,u=TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),q()n
=nil k.window:_transition(k.window.main,s,{Position=t})k.window:_transition(k.drag,s,{Position=u})end k.window:Connect(k
.dragInteract.InputBegan,function(s,t)if t or n then return end local u=s.UserInputType.Name if u=='MouseButton1'or u==
'Touch'then if not k.window:_interactive()then return end n=s if m and m.IgnoreGuiInset then l=g.guiService:GetGuiInset(
)end o=k.window.main.AbsolutePosition+k.window.main.AbsoluteSize*k.window.main.AnchorPoint-p()if not k.window.hidden
then k.window:_transition(k.dragCosmetic,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.
new(0,110,0,4),BackgroundTransparency=0})end end end)k.window:Connect(g.userInputService.InputEnded,function(s)if n and(
s==n or(n.UserInputType==Enum.UserInputType.MouseButton1 and s.UserInputType==Enum.UserInputType.MouseButton1))then r()
end end)k.window:Connect(g.userInputService.WindowFocusReleased,r)local s,t=1e-7,1e-60 k.window:Connect(g.runService.
RenderStepped,function(u)if not n then return end if n.UserInputState==Enum.UserInputState.Cancel or n.UserInputState==
Enum.UserInputState.End then r()return end if not k.window:_interactive()then r()return end local v,w=q()if k.window.
settings.reducedMotion then k.window.main.Position=v k.drag.Position=w return end k.window.main.Position=k.window.main.
Position:Lerp(v,1-s^u)k.drag.Position=k.drag.Position:Lerp(w,1-t^u)end)return k end return e end)()end,[12]=function()
local aa,b,c=a(12)local d return(function(...)local e={}e.__index=e e.__type='Dropdown'local f=b.Parent.Parent.utility
local g,h,i,j,k,l,m,n,o=c(f.valueEvents),c(f.variables),c(f.functions),c(f.image),c(f.constants),c(f.locale),c(f.
HapticEngine),c(f.windowSizing),c(f.lockable)local p,q,r,s,t,u,v,w,x,y,z,A,B,C,D=k.icons.chevron,k.icons.check,k.icons.
dot,k.icons.search,UDim.new(0,12),UDim.new(0,7),30,38,38,5,2,41,6,7,6 local E,F,G,H,I,J,K,L=C+D,4,32,22,TweenInfo.new(
0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
,0.4,TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)local function M(N)local O,P={},{}for Q,R
in N do if typeof(R)=='string'and not O[R]then O[R]=true table.insert(P,R)end end return P end local function N(O,P)if O
==nil then return{}end if typeof(O)=='string'then return{O}end if typeof(O)=='table'then local Q=M(O)if not P and#Q>1
then return{Q[1]}end return Q end return{}end local function O(P,Q)local R={}for S,T in P do if table.find(Q,T)then
table.insert(R,T)end end return R end local function P(Q,R)if#Q~=#R then return false end for S,T in Q do if not table.
find(R,T)then return false end end return true end function e.new(Q,R)R=if typeof(R)=='table'then R else{}local S,T=R.
options or R.Options or{},R.multiSelect or R.MultiSelect or R.MultipleOptions or false local U=setmetatable({tab=assert(
Q,'Missing argument #1 (Tab expected)'),window=Q.window,name=R.name or R.Name or'Dropdown',icon=R.icon or R.Icon,
description=R.description or R.Description,forgetState=R.forgetState or R.ForgetState or Q.forgetState,flag=R.flag or R.
Flag or(not(R.forgetState or R.ForgetState or Q.forgetState)and i.deriveFlagFromName(R.name or R.Name or'Dropdown')or
nil),callback=R.callback or R.Callback or function()end,options=M(S),multiSelect=T,placeholderText=l.resolve(R.
placeholder or R.Placeholder or'None'),value=N(R.value or R.Value or R.currentOption or R.CurrentOption,T),_isOpen=false
,_optionFrames={}},e)U._desiredValue=U.value U.value=O(U.value,U.options)U.window:_registerControl(U)U.main=U.window:
Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=U.name,BackgroundTransparency=1,Parent=U.tab.tabPage})
U.top=U.window:Create('Frame',{Size=UDim2.new(1,0,0,41),Position=UDim2.fromScale(0,0),BorderSizePixel=0,BackgroundColor3
=Color3.fromRGB(255,255,255),BackgroundTransparency=1,ZIndex=1,Parent=U.main},{BackgroundTransparency=
'ElementTransparency'})U.stroke=U.window:StyleElementBody(U.top)U.hoverOverlay=U.window:CreateHoverOverlay(U.top)U.
flashTarget=U.top U.container=U.window:Create('Frame',{BorderSizePixel=0,Parent=U.top,Size=UDim2.new(0,170,0,16),
Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,ZIndex=5})U.containerLayout=U.
window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,Parent=U.container})if U.icon then U.
iconLabel=U.window:Create('ImageLabel',{Image=U.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=U.container},{ImageColor3='ContentColor'})end U.title=U.
window:Create('TextLabel',{Text=l.t(U.name),Size=UDim2.fromOffset(150,16),BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,ZIndex=5,Parent=U.container},{TextColor3='ContentColor',FontFace='Font'})U.selectedLabel=U.window:
Create('TextLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-41,0.5,0),Size=UDim2.fromOffset(168,15),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=15,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true,
TextTransparency=1,ZIndex=5,Parent=U.top},{TextColor3='ContentColor',FontFace='Font'})U.chevron=U.window:Create(
'ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-18,0.5,0),Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,Image='rbxassetid://'..tostring(p),Rotation=180,ImageTransparency=1,ZIndex=5,
Parent=U.top},{ImageColor3='ContentColor'})U.interact=U.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.
new(1,0,0,41),Position=UDim2.fromScale(0,0),BorderSizePixel=0,Text='',TextTransparency=1,ZIndex=10,AutoButtonColor=false
,Parent=U.main})U.panel=U.window:Create('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,0,1,0),Size=UDim2.
new(1,0,1,-(A+B)),BorderSizePixel=0,ClipsDescendants=true,BackgroundColor3=Color3.fromRGB(255,255,255),ZIndex=1,
BackgroundTransparency=1,Parent=U.main})U.panelStroke=U.window:StyleElementPanel(U.panel)U.window:Create('UIListLayout',
{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=U.panel})U.window:
Create('UIPadding',{PaddingTop=UDim.new(0,C),PaddingBottom=UDim.new(0,D),Parent=U.panel})U:_buildSearch()U:
_buildActions()U.list=U.window:Create('ScrollingFrame',{Active=true,Size=UDim2.new(1,0,0,0),BorderSizePixel=0,
BackgroundTransparency=1,ClipsDescendants=true,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),
ScrollBarImageColor3=Color3.fromRGB(240,240,240),ScrollBarThickness=3,ScrollBarImageTransparency=1,ScrollingDirection=
Enum.ScrollingDirection.Y,LayoutOrder=3,ZIndex=1,Parent=U.panel})U.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.
Fill,Parent=U.list})U.window:ConnectFor(U,U.list:GetPropertyChangedSignal'CanvasPosition',function()U:_syncScrollHint()
end)U.window:ConnectFor(U,U.list:GetPropertyChangedSignal'AbsoluteCanvasSize',function()U:_syncScrollHint()end)U.window:
ConnectFor(U,U.list:GetPropertyChangedSignal'AbsoluteWindowSize',function()U:_syncScrollHint()end)U.listLayout=U.window:
Create('UIListLayout',{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.
HorizontalAlignment.Center,Parent=U.list})U.window:Create('UIPadding',{PaddingTop=UDim.new(0,z),PaddingBottom=UDim.new(0
,z),Parent=U.list})U.emptyLabel=U.window:Create('TextLabel',{Name='Empty',Size=UDim2.new(1,-12,0,x),
BackgroundTransparency=1,Text=l.t'No matches',TextSize=14,TextTransparency=0.55,Visible=false,LayoutOrder=1,Parent=U.
list},{TextColor3='ContentColor',FontFace='Font'})local function V(W)return table.find(U.value,W)~=nil end
local function W(X,Y)local Z=V(X.name)local _,ab,ac,ad=if U._isOpen then(Z and 0.9 or 0.95)else 1,if U._isOpen then(Z
and 0 or 0.3)else 1,if U._isOpen then(Z and 0 or 0.7)else 1,if U._isOpen then(Z and 0.85 or 0.93)else 1 j.assign(X.
checkIcon,'Image',if Z then q else r)if Y then local ae=TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)h.tweenService:Create(X.frame,ae,{BackgroundTransparency=_}):Play()h.tweenService:Create(X.title,ae,
{TextTransparency=ab}):Play()h.tweenService:Create(X.checkIcon,ae,{ImageTransparency=ac}):Play()h.tweenService:Create(X.
stroke,ae,{Transparency=ad}):Play()else X.frame.BackgroundTransparency=_ X.title.TextTransparency=ab X.checkIcon.
ImageTransparency=ac X.stroke.Transparency=ad end end local function ab()if U.multiSelect then local ac=#U.value if ac==
0 then U.selectedLabel.Text=U.placeholderText elseif ac==1 then U.selectedLabel.Text=U.value[1]else U.selectedLabel.Text
=l.resolve'Various'end else U.selectedLabel.Text=U.value[1]or U.placeholderText end end U._renderOptionState=W U.
_updateSelectedLabel=ab local function ac(ad)local ae=U.window:Create('Frame',{Size=UDim2.new(1,-12,0,x),BorderSizePixel
=0,LayoutOrder=#U._optionFrames+1,BackgroundTransparency=1,Parent=U.list},{BackgroundColor3='DropdownHighlight'})local X
,Y,Z,_=U.window:Create('UICorner',{CornerRadius=u,Parent=ae}),U.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,
255),Transparency=1,Parent=ae}),U.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text=''
,TextTransparency=1,ZIndex=50,Parent=ae}),U.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,
14,0.5,0),Size=UDim2.fromOffset(170,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,Parent=ae})U.window:Create(
'UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=_})local af,ag=U.window:Create('ImageLabel',{Image=
'rbxassetid://'..tostring(q),Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1
,ZIndex=5,Parent=_},{ImageColor3='ContentColor'}),U.window:Create('TextLabel',{Text=ad,Size=UDim2.fromOffset(170,16),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=1,TextTransparency=1,ZIndex=5,Parent=_},{TextColor3='ContentColor',FontFace='Font'})local ah={name=ad,frame=
ae,interact=Z,title=ag,checkIcon=af,container=_,stroke=Y,corner=X,connections={}}table.insert(ah.connections,U.window:
ConnectFor(U,ae.MouseEnter,function()if not U._isOpen or not U.window:_interactive()then return end if V(ah.name)then
return end h.tweenService:Create(ae,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
BackgroundTransparency=0.9}):Play()h.tweenService:Create(ag,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{TextTransparency=0.15}):Play()end))table.insert(ah.connections,U.window:ConnectFor(U,ae.MouseLeave
,function()if not U._isOpen then return end if V(ah.name)then return end h.tweenService:Create(ae,TweenInfo.new(0.2,Enum
.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=0.95}):Play()h.tweenService:Create(ag,TweenInfo.
new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{TextTransparency=0.3}):Play()end))table.insert(ah.connections,
U.window:ConnectFor(U,Z.MouseButton1Click,function()if not U._isOpen then return end m.click()local ai=V(ah.name)if not
U.multiSelect then if ai then U:_close()return end table.clear(U.value)table.insert(U.value,ah.name)else if ai then
local aj=table.find(U.value,ah.name)if aj then table.remove(U.value,aj)end else table.insert(U.value,ah.name)end end U.
_desiredValue=table.clone(U.value)for aj,ak in U._optionFrames do W(ak,true)end ab()local aj=table.find(U.options,ad)U.
window:_siaUsed(U,'pick',if aj and#U.options>1 then(aj-1)/(#U.options-1)else 0)g.changed(U)U.window:_runGuarded(U,U.
callback,U:_callbackValue())U.window:_persist(U)if not U.multiSelect then task.wait(0.1)U:_close()end end))return ah end
U._buildOption=ac U:_ensureRows()ab()U:_updateCorners()U.window:ConnectFor(U,U.interact.MouseButton1Click,function()m.
click()if U._isOpen then U:_close()else U:_open()end end)U.window:ConnectFor(U,U.main.MouseEnter,function()if U._isOpen
or not U.window:_interactive()then return end h.tweenService:Create(U.title,J,{TextColor3=U.window.theme.
ElementTextHoverColor}):Play()h.tweenService:Create(U.hoverOverlay,J,{BackgroundTransparency=0.97}):Play()h.tweenService
:Create(U.stroke,J,{Transparency=U.window.theme.ElementStrokeHoverTransparency,Color=U.window.theme.ElementStrokeHover})
:Play()end)U.window:ConnectFor(U,U.main.MouseLeave,function()h.tweenService:Create(U.title,J,{TextColor3=U.window.theme.
ContentColor}):Play()h.tweenService:Create(U.hoverOverlay,J,{BackgroundTransparency=1}):Play()h.tweenService:Create(U.
stroke,J,{Transparency=U.window.theme.ElementStrokeTransparency,Color=U.window.theme.ElementStroke}):Play()end)if U.
description then U.descriptor=c(b.Parent.descriptor).new(U.tab,{description=U.description})end return U end function e.
_callbackValue(ab)if ab.multiSelect then return table.clone(ab.value)end return ab.value[1]end function e._buildSearch(
ab)ab._searchOpen=false ab.searchbar=ab.window:Create('Frame',{Name='Search',Size=UDim2.new(1,-12,0,v),BorderSizePixel=0
,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,LayoutOrder=1,ClipsDescendants=false,ZIndex=1,
Parent=ab.panel})ab.window:Create('UICorner',{CornerRadius=UDim.new(0,12),Parent=ab.searchbar})ab.searchStroke=ab.window
:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=ab.searchbar})ab.searchShadow=ab.window:
CreateGlow(ab.searchbar,Color3.fromRGB(255,255,255),20,1)ab.searchToggle=ab.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,ZIndex=51,Parent=ab.searchbar})ab.
searchInput=ab.window:Create('TextBox',{Text='',PlaceholderText=l.t'Search...',Size=UDim2.new(1,-58,0,16),Position=UDim2
.new(0,44,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.
Left,ClearTextOnFocus=false,TextEditable=false,Interactable=false,ZIndex=52,TextTransparency=1,Parent=ab.searchbar},{
TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})ab.searchIcon=ab.window:Create(
'ImageButton',{Image='rbxassetid://'..tostring(s),Size=UDim2.fromOffset(20,20),Position=UDim2.new(0,24,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,AutoButtonColor=false,ZIndex=53,
ImageTransparency=1,Parent=ab.searchbar},{ImageColor3='ContentColor'})ab.window:ConnectFor(ab,ab.searchToggle.
MouseButton1Click,function()if not ab._searchOpen then ab:_expandSearch()end end)ab.window:ConnectFor(ab,ab.searchIcon.
MouseButton1Click,function()if ab._searchOpen then ab:_collapseSearch()else ab:_expandSearch()end end)ab.window:
ConnectFor(ab,ab.searchInput:GetPropertyChangedSignal'Text',function()ab:_applyFilter(ab.searchInput.Text)end)ab.window:
ConnectFor(ab,ab.searchInput.FocusLost,function()if ab.searchInput.Text==''then ab:_collapseSearch()end end)end function
e._expandSearch(ab)if ab._searchOpen then return end ab._searchOpen=true ab.searchInput.TextEditable=true ab.searchInput
.Interactable=true h.tweenService:Create(ab.searchbar,L,{Size=UDim2.new(1,-12,0,w),BackgroundTransparency=0.92}):Play()h
.tweenService:Create(ab.searchStroke,L,{Transparency=0.86}):Play()h.tweenService:Create(ab.searchShadow,L,{Transparency=
0.92}):Play()h.tweenService:Create(ab.searchInput,L,{TextTransparency=0.3}):Play()ab:_resizeToOptions()ab.searchInput:
CaptureFocus()end function e._collapseSearch(ab)if not ab._searchOpen then return end ab._searchOpen=false ab.
searchInput.TextEditable=false ab.searchInput.Interactable=false ab.searchInput:ReleaseFocus()ab.searchInput.Text=''h.
tweenService:Create(ab.searchbar,L,{Size=UDim2.new(1,-12,0,v),BackgroundTransparency=1}):Play()h.tweenService:Create(ab.
searchStroke,L,{Transparency=1}):Play()h.tweenService:Create(ab.searchShadow,L,{Transparency=1}):Play()h.tweenService:
Create(ab.searchInput,L,{TextTransparency=1}):Play()ab:_resizeToOptions()end local function ab(ac,ad)return ad==''or
string.find(string.lower(ac),ad,1,true)~=nil end function e._applyFilter(ac,ad)ad=string.lower(ad or'')ac._filter=ad if#
ac._optionFrames==0 and not ac._isOpen then ac.emptyLabel.Visible=ad~=''and#ac:_visibleOptions()==0 return end local ae=
0 for af,ag in ac._optionFrames do local ah=ab(ag.name,ad)ag.frame.Visible=ah if ah then ae+=1 end end ac.emptyLabel.
Visible=ae==0 and ad~=''ac:_updateCorners()ac:_resizeToOptions()ac:_syncScrollHint()end function e._syncScrollHint(ac)
local ad,ae,af=ac.list.AbsoluteCanvasSize,ac.list.AbsoluteWindowSize,ac.list.CanvasPosition if not ad or not ae or not
af then return end local ag=ac._isOpen and ae.Y>0 and ad.Y-(af.Y+ae.Y)>1 h.tweenService:Create(ac.list,I,{
ScrollBarImageTransparency=if ag then K else 1}):Play()end function e._visibleOptions(ac):{string}local ad={}for ae,af
in ac.options do if ab(af,ac._filter or'')then table.insert(ad,af)end end return ad end function e._buildActions(ac)if
not ac.multiSelect then return end ac.actions=ac.window:Create('Frame',{Name='Actions',Size=UDim2.new(1,-12,0,H),
BackgroundTransparency=1,LayoutOrder=2,Parent=ac.panel})ac.window:Create('UIListLayout',{Padding=UDim.new(0,12),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=ac.actions})local function ad(ae:string,af:number,ag:()->())local ah=ac.window:Create('TextButton',{
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,H),BackgroundTransparency=1,Text=l.t(ae),TextSize=13,
TextTransparency=0.45,LayoutOrder=af,Parent=ac.actions},{TextColor3='ContentColor',FontFace='Font'})ac.window:
ConnectFor(ac,ah.MouseEnter,function()h.tweenService:Create(ah,I,{TextTransparency=0.15}):Play()end)ac.window:
ConnectFor(ac,ah.MouseLeave,function()h.tweenService:Create(ah,I,{TextTransparency=0.45}):Play()end)ac.window:
ConnectFor(ac,ah.MouseButton1Click,function()ag()ac:_afterBulkChange()end)return ah end ad('Select all',1,function()
local ae=ac:_visibleOptions()for af,ag in ae do if not table.find(ac.value,ag)then table.insert(ac.value,ag)end end end)
ad('Clear',2,function()local ae=ac:_visibleOptions()for af=#ac.value,1,-1 do if table.find(ae,ac.value[af])then table.
remove(ac.value,af)end end end)end function e._afterBulkChange(ac)ac._desiredValue=table.clone(ac.value)for ad,ae in ac.
_optionFrames do ac._renderOptionState(ae,true)end ac:_updateSelectedLabel()ac:_updateCorners()g.changed(ac)ac.window:
_runGuarded(ac,ac.callback,ac:_callbackValue())ac.window:_persist(ac)m.click()end function e._resizeToOptions(ac)if not
ac._isOpen then return end h.tweenService:Create(ac.main,L,{Size=UDim2.new(1,-20,0,ac:_openHeight())}):Play()end
function e._updateCorners(ac)local ad={}for ae,af in ac._optionFrames do if af.frame.Visible then table.insert(ad,af)end
end for ae,af in ad do local ag,ah=if ae==1 then t else u,if ae==#ad then t else u af.corner.TopLeftRadius=ag af.corner.
TopRightRadius=ag af.corner.BottomLeftRadius=ah af.corner.BottomRightRadius=ah end end local function ac(ad:number):
number return ad*x+math.max(0,ad-1)*y+z*2 end local function ad(ae:number):number return math.max(math.floor((ae-z*2+y)/
(x+y)),1)end function e._pageHeight(ae):number local af=ae.window.size return n.pageHeight(af and af.Y.Offset,ae.window.
layout.mode)end function e._openHeight(ae)local af=0 for ag,ah in ae._optionFrames do if ah.frame.Visible then af+=1 end
end local ag=if ae._searchOpen then w else v local ah,ai=A+B+E+ag+y+(if ae.actions then H+y else 0),ae:_pageHeight()
local aj=math.min(math.max(af,1),F,ad(ai-ah))return math.min(ah+ac(aj),ai)end function e._ensureRows(ae)if not ae.
_hasOpened and#ae.options>G then if#ae._optionFrames>0 then ae:_destroyOptionsFrom(1)end return end for af=#ae.
_optionFrames+1,#ae.options do table.insert(ae._optionFrames,ae._buildOption(ae.options[af]))end end function e._open(ae
)if ae._isOpen then return end ae._hasOpened=true if#ae._optionFrames<#ae.options then ae:_ensureRows()ae:_applyFilter(
ae._filter)end ae._isOpen=true if ae._outsideClickConn then ae.window:Disconnect(ae._outsideClickConn)end ae.
_outsideClickConn=ae.window:Connect(h.userInputService.InputBegan,function(af)if af.UserInputType~=Enum.UserInputType.
MouseButton1 and af.UserInputType~=Enum.UserInputType.Touch then return end local ag,ah,ai=af.Position,ae.main.
AbsolutePosition,ae.main.AbsoluteSize if ag.X<ah.X or ag.X>ah.X+ai.X or ag.Y<ah.Y or ag.Y>ah.Y+ai.Y then ae:_close()end
end)h.tweenService:Create(ae.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.
new(1,-20,0,ae:_openHeight())}):Play()h.tweenService:Create(ae.chevron,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),{Rotation=0}):Play()h.tweenService:Create(ae.panel,TweenInfo.new(0.4,Enum.EasingStyle.Quint,
Enum.EasingDirection.Out),{BackgroundTransparency=ae.window.theme.ElementTransparency or 0}):Play()h.tweenService:
Create(ae.panelStroke,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=ae.window.theme.
ElementStrokeTransparency}):Play()h.tweenService:Create(ae.searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{ImageTransparency=0.5}):Play()for af,ag in ae._optionFrames do ae._renderOptionState(ag,true)end
ae:_syncScrollHint()ae:_bringIntoView()end function e._bringIntoView(ae)local af=ae.tab and ae.tab.tabPage if not af
then return end local ag,ah,ai,aj=af.AbsoluteWindowSize,af.CanvasPosition,af.AbsolutePosition,ae.main.AbsolutePosition
if not ag or not ah or not ai or not aj or ag.Y<=0 then return end local ak=aj.Y-ai.Y+ah.Y local Q=ak+ae:_openHeight()
local R=Q-(ah.Y+ag.Y)if R<=0 then return end local S=math.min(ah.Y+R+8,ak)h.tweenService:Create(af,TweenInfo.new(0.4,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{CanvasPosition=Vector2.new(ah.X,S)}):Play()end function e._close(ae)if
not ae._isOpen then return end ae._isOpen=false if ae._outsideClickConn then ae.window:Disconnect(ae._outsideClickConn)
ae._outsideClickConn=nil end ae:_collapseSearch()ae:_syncScrollHint()h.tweenService:Create(ae.chevron,TweenInfo.new(0.7,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Rotation=180}):Play()h.tweenService:Create(ae.panel,TweenInfo.
new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()h.tweenService:Create(ae.
panelStroke,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()h.tweenService:
Create(ae.searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=1}):Play()for
af,ag in ae._optionFrames do ae._renderOptionState(ag,true)end h.tweenService:Create(ae.main,TweenInfo.new(0.5,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-20,0,41)}):Play()end function e._destroyOption(ae,
af)if af.connections then for ag,ah in af.connections do local ai=table.find(ae.connections,ah)if ai then table.remove(
ae.connections,ai)end ae.window:Disconnect(ah)end af.connections=nil end ae.window:DestroySubtree(af.frame)end function
e._deriveSelection(ae)local af=ae.value ae.value=O(ae._desiredValue or ae.value,ae.options)return not P(ae.value,af)end
function e._reindexOptions(ae)for af,ag in ae._optionFrames do ag.frame.LayoutOrder=af end end function e._rebindOption(
ae,af,ag,ah)af.name=ag af.title.Text=ag af.frame.LayoutOrder=ah end function e._destroyOptionsFrom(ae,af)local ag,ah={},
{}for ai=#ae._optionFrames,af,-1 do local aj=ae._optionFrames[ai]table.insert(ag,aj.frame)if aj.connections then table.
move(aj.connections,1,#aj.connections,#ah+1,ah)aj.connections=nil end ae._optionFrames[ai]=nil end ae.window:
DisconnectMany(ae,ah)ae.window:DestroySubtrees(ag)end function e.Refresh(ae,af)ae.options=M(af or{})local ag,ah,ai=ae:
_deriveSelection(),#ae._optionFrames,#ae.options for aj=1,math.min(ah,ai)do ae:_rebindOption(ae._optionFrames[aj],ae.
options[aj],aj)end if ai<ah then ae:_destroyOptionsFrom(ai+1)else ae:_ensureRows()end for aj,ak in ae._optionFrames do
ae._renderOptionState(ak,false)end ae._updateSelectedLabel()ae:_applyFilter(if ae._searchOpen then ae.searchInput.Text
else ae._filter)if ag then g.changed(ae)ae.window:_runGuarded(ae,ae.callback,ae:_callbackValue())ae.window:_persist(ae)
end end function e.Add(ae,af)if typeof(af)~='string'or af==''then return end if table.find(ae.options,af)then return end
table.insert(ae.options,af)ae:_ensureRows()local ag=ae:_deriveSelection()if ae._isOpen then ae._renderOptionState(ae.
_optionFrames[#ae.options],true)end ae:_applyFilter(if ae._searchOpen then ae.searchInput.Text else ae._filter)if ag
then ae._updateSelectedLabel()g.changed(ae)ae.window:_runGuarded(ae,ae.callback,ae:_callbackValue())ae.window:_persist(
ae)end end function e.Remove(ae,af)local ag=table.find(ae.options,af)if not ag then return end table.remove(ae.options,
ag)for ah,ai in ae._optionFrames do if ai.name==af then ae:_destroyOption(ai)table.remove(ae._optionFrames,ah)ae:
_reindexOptions()break end end if ae._desiredValue then local ah=table.find(ae._desiredValue,af)if ah then table.remove(
ae._desiredValue,ah)end end local ah=table.find(ae.value,af)if ah then table.remove(ae.value,ah)ae._updateSelectedLabel(
)g.changed(ae)ae.window:_runGuarded(ae,ae.callback,ae:_callbackValue())ae.window:_persist(ae)end ae:_applyFilter(if ae.
_searchOpen then ae.searchInput.Text else ae._filter)end function e.Set(ae,af,ag)local ah=N(af,ae.multiSelect)ae.
_desiredValue=ah ae.value=O(ah,ae.options)for ai,aj in ae._optionFrames do ae._renderOptionState(aj,true)end ae.
_updateSelectedLabel()g.changed(ae,ag)if not ag then ae.window:_runGuarded(ae,ae.callback,ae:_callbackValue())ae.window:
_persist(ae)end end function e._serialize(ae)return table.clone(ae._desiredValue)end function e._setShown(ae,af,ag)local
ah=ae.window ah:_reveal(ae.stroke,{Transparency=if af then ah.theme.ElementStrokeTransparency else 1},ag)ah:_reveal(ae.
title,{TextTransparency=if af then 0 else 1},ag)ah:_reveal(ae.top,{BackgroundTransparency=if af then(ah.theme.
ElementTransparency or 0)else 1},ag)if ae.iconLabel then ah:_reveal(ae.iconLabel,{ImageTransparency=if af then 0 else 1}
,ag)end if ae.descriptor then ah:_reveal(ae.descriptor.titleLabel,{TextTransparency=if af then 0.7 else 1},ag)end ah:
_reveal(ae.selectedLabel,{TextTransparency=if af then 0.5 else 1},ag)ah:_reveal(ae.chevron,{ImageTransparency=if af then
0.5 else 1},ag)if not af and ae._isOpen then ae:_close()end end function e.MoveTo(ae,af)ae.tab:_moveElement(ae,af)end
function e.MoveToTop(ae)ae.tab:_moveElement(ae,1)end function e.MoveToBottom(ae)ae.tab:_moveElement(ae,#ae.tab.elements)
end function e.MoveUp(ae)local af=table.find(ae.tab.elements,ae)if af then ae.tab:_moveElement(ae,af-1)end end function
e.MoveDown(ae)local af=table.find(ae.tab.elements,ae)if af then ae.tab:_moveElement(ae,af+1)end end o(e)return e end)()
end,[13]=function()local aa,ab,ac=a(13)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,
aj,ak=ac(ae.valueEvents),ac(ae.image),ac(ae.ordering),ac(ab.Parent.search),ac(ab.Parent.descriptor),{}local function b(c
)if c._folding then c._folding:_finishFold()end end local function c(d,e)d._folded=e local f=not e and d._visible~=false
and d._conditionVisible~=false d._effectiveVisible=f d.main.Visible=f and d._customShown~=false if d.descriptor then d.
descriptor.main.Visible=f end end function ak.refreshVisibility(d)b(d)local e=false for f,g in d.elements do if g.__type
=='Section'then c(g,false)e=g.collapsed==true else c(g,e)end end d._foldedTail=e ai.refresh(d.window)end local function
d(e,f)b(e.tab)e._visible=f c(e,e._folded)ai.refresh(e.window)end local function e(f,g)f._enabled=g f.window:
_setElementLocked(f,f._manualLock or g==false or f._conditionEnabled==false,f._lockReason)end local function f(g,h,i)if
h==nil then return end local j=h.source or h local function k()local l=j.value if j.__type=='Dropdown'then l=if j.
multiSelect then table.clone(l)else l[1]end if h.test then local m,n=pcall(h.test,l)l=m and n end g[i]=not not l if i==
'_conditionEnabled'then e(g,g._enabled)else d(g,g._visible)end end g._dependencies=g._dependencies or{}table.insert(g.
_dependencies,af.observe(j,k))k()end local function g(h)if h.tab.compact and h._minWidth then h.tab:_wrapChild(h)end end
local function h(i,j)if i.SetTitle then i:SetTitle(j)else i.name=j if i.title then i.window:_bindLocale(i.title,'Text',j
)end end g(i)ai.refresh(i.window)end local function i(j,k)j.icon=k if not j.title then return end if not j.iconLabel and
k then j.iconLabel=j.window:Create('ImageLabel',{BackgroundTransparency=1,Size=UDim2.fromOffset(16,16),LayoutOrder=j.
title.LayoutOrder-1,ImageTransparency=if j.window.hidden then 1 elseif j.__type=='Section'then 0.65 else 0,Parent=j.
title.Parent},{ImageColor3='ContentColor'})end if j.iconLabel then j.iconLabel.Visible=k~=nil ag.assign(j.iconLabel,
'Image',k or'')end if j.__type=='Text'then j.title.Size=UDim2.new(1,if k then-22 else 0,0,0)j:_applyPresence()end g(j)
end local function j(k,l)b(k.tab)k.description=l local m=k.window ai.refresh(m)if k.tab.compact or k.minimal then return
end if not l or l==''then if k.descriptor then m:DestroySubtree(k.descriptor.main)k.descriptor=nil end return end if not
k.descriptor then k.descriptor=aj.new(k.tab,{description=l})k.descriptor.main.Parent=k.main.Parent k.descriptor.main.
LayoutOrder=k.main.LayoutOrder+1 k.descriptor.main.Visible=k.main.Visible k.descriptor.titleLabel.TextTransparency=if m.
hidden then 1 else 0.7 end k.descriptor.description=l if k.locked then m:_setElementLocked(k,true,k._lockReason or
'This element is locked.')else m:_bindLocale(k.descriptor.titleLabel,'Text',l)end end function ak.teardown(k,l)for m,n
in l do if n._destroyed then continue end if n._fold then n:_finishFold()end n._destroyed=true if n.__type=='Group'then
ak.teardown(k,n.elements)table.clear(n.elements)else k:_unregisterControl(n)end if n._stopSweep then n:_stopSweep()end
if n._cleanup then local o,p=pcall(n._cleanup)if not o then warn(p)end n._cleanup=nil end for o,p in n._dependencies or{
}do p:Disconnect()end af.detach(n)n._holdPress=nil if n.connections then for o,p in n.connections do k:Disconnect(p)end
n.connections=nil end if n._dragConnection then n._dragConnection:Disconnect()n._dragConnection=nil end if k.
_recordingKeybind==n then k._recordingKeybind=nil end if n._outsideClickConn then k:Disconnect(n._outsideClickConn)n.
_outsideClickConn=nil end end end local function k(l)if l._destroyed then return end local m,n=l.tab,l.window local o=
table.find(m.elements,l)if not o then return end if n._searching then ai.close(n)end b(m)table.remove(m.elements,o)ak.
teardown(n,{l})if l.descriptor then n:DestroySubtree(l.descriptor.main)end n:DestroySubtree(l.main)for p=o,#m.elements
do ah(m.elements[p],p*10)end if m._reflowRow then m:_reflowRow()end m:_refreshVisibility()end function ak.attach(l,m)b(l
.tab)m=if type(m)=='table'then m else{}l.aliases=m.aliases or m.Aliases l.Destroy=k l.SetVisible=d if l.title or l.
__type=='Slider'then l.SetName=h l.SetIcon=i end if l.Lock or l.__type=='Statistic'or l.__type=='Progress'or l.__type==
'Console'then l.SetDescription=j end af.attach(l)local n=l.tab if l.__type=='Section'then n._foldedTail=l.collapsed==
true end if n._foldedTail and l.__type~='Section'then c(l,true)end f(l,m.visibleWhen,'_conditionVisible')if l.Lock then
l.SetEnabled=e local o=m.locked or m.Locked if o then l:Lock(if type(o)=='string'then o else nil)end f(l,m.enabledWhen,
'_conditionEnabled')end end return ak end)()end,[14]=function()local aa,ab,ac=a(14)local ad return(function(...)local ae
={}ae.__index=ae ae.__type='Group'local af,ag,ah,ai=ac(ab.Parent.Parent.utility.moveable),ac(ab.Parent.Parent.utility.
log),ac(ab.Parent.Parent.utility.ordering),ac(ab.Parent.element)ae._refreshVisibility=ai.refreshVisibility local aj,ak=8
,{button=true,toggle=true,stat=true,slider=true}function ae.new(b,c)c=if typeof(c)=='table'then c else{}local d=string.
lower(c.direction or c.Direction or'row')local e=d=='column'or d=='vertical'local f=not e local g=if f then Enum.
FillDirection.Horizontal else Enum.FillDirection.Vertical local h,i=setmetatable({tab=assert(b,
'Missing argument #1 (Tab expected)'),window=b.window,direction=g,compact=f,forgetState=b.forgetState,elements={}},ae),b
.direction==Enum.FillDirection.Horizontal h.main=h.window:Create('Frame',{Name='Group',BackgroundTransparency=1,
BorderSizePixel=0,AutomaticSize=Enum.AutomaticSize.Y,Size=if f then UDim2.new(1,-20,0,0)else UDim2.new(1,0,0,0),Parent=h
.tab.tabPage})if i then h.main.Size=UDim2.new(0,0,0,0)h.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent
=h.main})end h.tabPage=h.main h.layout=h.window:Create('UIListLayout',{FillDirection=g,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,aj),VerticalAlignment=if f then Enum.VerticalAlignment.Center else Enum.VerticalAlignment
.Top,HorizontalAlignment=if f then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Center,Parent=h.main})
return h end function ae._add(b,c,d)if b.compact and not ak[c]then ag.warn(`Rayfield: a row only holds compact elements (button/toggle/stat/slider), ignoring '{
c}'. Use a column for it.`)return nil end local e=ac(ab.Parent[c]).new(b,d)table.insert(b.elements,e)ah(e,#b.elements*10
)ai.attach(e,d)b.window:_restoreLate(e)if b.compact then b:_wrapChild(e)end b:_reflowRow()if not b.window.hidden then e:
_setShown(true,true)end return e end function ae._reflowRow(b)if b.direction~=Enum.FillDirection.Horizontal then return
end local c=#b.elements>0 for d,e in b.elements do if e.__type~='Group'then c=false break end end b.layout.Padding=if c
then UDim.new(0,-10)else UDim.new(0,aj)end function ae._wrapChild(b,c)b.layout.Wraps=true b.layout.HorizontalFlex=Enum.
UIFlexAlignment.Fill c._widthManaged=true local d=if c._minWidth then c:_minWidth()else 0 if d>0 then c.main.
AutomaticSize=Enum.AutomaticSize.None c.main.Size=UDim2.new(0,d,c.main.Size.Y.Scale,c.main.Size.Y.Offset)end end
function ae.CreateButton(b,c)return b:_add('button',c)end function ae.CreateToggle(b,c)return b:_add('toggle',c)end
function ae.CreateSwitch(b,c)return b:_add('toggle',c)end function ae.CreateStat(b,c)return b:_add('stat',c)end function
ae.CreateSlider(b,c)return b:_add('slider',c)end function ae.CreateDropdown(b,c)return b:_add('dropdown',c)end function
ae.CreateSection(b,c)return b:_add('section',c)end function ae.CreateText(b,c)return b:_add('text',c)end function ae.
CreateDivider(b,c)return b:_add('divider',c)end function ae._addGroup(b,c)c=if typeof(c)=='table'then table.clone(c)else
{}if b.direction==Enum.FillDirection.Horizontal then b.layout.VerticalAlignment=Enum.VerticalAlignment.Top if b.tab.
direction~=Enum.FillDirection.Horizontal then b.main.Size=UDim2.new(1,0,0,0)end end local d=ae.new(b,c)table.insert(b.
elements,d)ai.attach(d,c)d.main.LayoutOrder=#b.elements*10 b:_reflowRow()return d end function ae.CreateGroup(b,c)return
b:_addGroup(c)end function ae._moveElement(b,c,d)local e=table.find(b.elements,c)if not e then return end table.remove(b
.elements,e)d=math.clamp(d,1,#b.elements+1)table.insert(b.elements,d,c)for f,g in b.elements do ah(g,f*10)end b:
_refreshVisibility()end function ae._setShown(b,c,d)for e,f in b.elements do f:_setShown(c,d)end end function ae.
_refreshTheme(b)for c,d in b.elements do if d._refreshTheme then d:_refreshTheme()end end end af(ae)return ae end)()end,
[15]=function()local aa,ab,ac=a(15)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Input'local af=ab.
Parent.Parent.utility local ag,ah,ai,aj,ak,b,c,d=ac(af.variables),ac(af.valueEvents),ac(af.functions),ac(af.moveable),
ac(af.lockable),ac(af.locale),ac(af.constants),ac(af.HapticEngine)local e,f=c.pillResizeInfo,TweenInfo.new(0.15,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out)local function g(h)local i,j=h:match'^([%d%.%-]+)%^([%d%.%-]+)$'if i and j
then local k,l=tonumber(i),tonumber(j)if k and l then return k^l end end return tonumber(h)end function ae.new(h,i)i=if
typeof(i)=='table'then i else{}local j=setmetatable({tab=assert(h,'Missing argument #1 (Tab expected)'),window=h.window,
name=i.name or i.Name or'Input',icon=i.icon or i.Icon,description=i.description or i.Description,forgetState=i.
forgetState or i.ForgetState or h.forgetState,placeholder=i.placeholder or i.Placeholder or'',numeric=i.numeric or i.
Numeric or false,min=i.min or i.Min,max=i.max or i.Max,maxLength=i.maxLength or i.MaxLength,pattern=i.pattern or i.
Pattern,validate=i.validate or i.Validate,clearOnFocus=i.clearOnFocus or i.ClearOnFocus or false,callback=i.callback or
i.Callback or function()end},ae)j.value=tostring(i.value or i.Value or i.currentValue or i.CurrentValue or'')if j.min or
j.max then j.numeric=true end j.flag=i.flag or i.Flag or(not j.forgetState and ai.deriveFlagFromName(j.name)or nil)j.
window:_registerControl(j)j.main=j.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=j.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=j.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})j.stroke=j.window:StyleElementBody(j.main)j.hoverOverlay=j.window:CreateHoverOverlay(j.main)j.
container=j.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=j.main})j.window:Create('UIListLayout',{Padding=UDim.
new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=j.container}
)if j.icon then j.iconLabel=j.window:Create('ImageLabel',{Image=j.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=j.container},{ImageColor3='ContentColor'})end j.title=j.
window:Create('TextLabel',{Text=b.t(j.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=j.container},{TextColor3='ContentColor',FontFace='Font'})j.box=j.window:Create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(85,30),BorderSizePixel=0,
BackgroundTransparency=1,Parent=j.main},{BackgroundColor3='FieldBackground'})j.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=j.box})j.boxStroke=j.window:Create('UIStroke',{Transparency=1,Parent=j.box},{Color='SurfaceStroke'}
)j.glow=j.window:CreateGlow(j.box,'FieldGlow',20,1)j._glowIdle=1 j.input=j.window:Create('TextBox',{Text=j.value,
PlaceholderText=b.t(j.placeholder),Size=UDim2.new(1,-15,0,15),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(
0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=
Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.clearOnFocus,TextTransparency=1,Parent=j.box},{TextColor3='ContentColor',
FontFace='Font',PlaceholderColor3='PlaceholderColor'})j.window:ConnectFor(j,j.input:GetPropertyChangedSignal'Text',
function()if j.numeric then local k=(j.input.Text:gsub('[^%d%.%-eE%^]',''))if k~=j.input.Text then j.input.Text=k return
end end j:_sizeBox(true)end)j.window:ConnectFor(j,j.input.Focused,function()j:_showError(nil)ag.tweenService:Create(j.
input,f,{TextTransparency=0}):Play()end)j.window:ConnectFor(j,j.input.FocusLost,function()ag.tweenService:Create(j.input
,f,{TextTransparency=0.6}):Play()if j.clearOnFocus and j.input.Text==''and j.value~=''then j.input.Text=j.value return
end if j.input.Text==j.value then return end j.window:_siaUsed(j,'submit')j:_commit(j.input.Text)end)j.window:
_wireElementHover(j)if j.description then j.descriptor=ac(ab.Parent.descriptor).new(j.tab,{description=j.description})
end j:_sizeBox(false)return j end function ae._sizeBox(h,i)local j=h.input.Text~=''and h.input.Text or h.placeholder
local k=math.clamp(ai.textWidth(h.window.theme.Font,15,j)+30,70,220)if i then ag.tweenService:Create(h.box,e,{Size=UDim2
.fromOffset(k,30)}):Play()else h.box.Size=UDim2.fromOffset(k,30)end end function ae._sizeError(h)local i=if h.errorLabel
.Visible then 48+math.max(14,h.errorLabel.AbsoluteSize.Y)else 41 h.main.Size=UDim2.new(1,-20,0,i)h.container.Position=
UDim2.fromOffset(20,20.5)end function ae._showError(h,i)if not i then if h.errorLabel then h.errorLabel.Visible=false h:
_sizeError()end return end if not h.errorLabel then h.errorLabel=h.window:Create('TextLabel',{AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,Position=UDim2.fromOffset(20,40),Size=UDim2.new(1,-40,0,0),Text='',TextSize=12,
TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=5,Parent=h.main},{TextColor3='ErrorColor',FontFace=
'Font'})h.window:ConnectFor(h,h.errorLabel:GetPropertyChangedSignal'AbsoluteSize',function()h:_sizeError()end)end h.
errorLabel.Text=i h.errorLabel.Visible=true h:_sizeError()end function ae._validate(h,i)if h.numeric then local j=g(i)if
not j or j~=j or math.abs(j)==math.huge then return nil,'Enter a number.'end if h.min and j<h.min then return nil,
'Minimum value is '..h.min..'.'end if h.max and j>h.max then return nil,'Maximum value is '..h.max..'.'end i=tostring(j)
end if h.maxLength then local j=utf8.len(i)if not j or j>h.maxLength then return nil,'Maximum length is '..h.maxLength..
(h.maxLength==1 and' character.'or' characters.')end end if h.pattern then local j,k=pcall(string.find,i,h.pattern)if
not j or not k then return nil,'Invalid format.'end end if h.validate then local j,k,l=pcall(h.validate,i)if not j or k
~=true then return nil,if type(l)=='string'and l~=''then l else'Invalid value.'end end return i end function ae._commit(
h,i,j)local k,l=h:_validate(tostring(i))if not k then if h.input.Text~=h.value then h.input.Text=h.value end if not j
and not h.window._loading and(h.min or h.max or h.validate or h.pattern or h.maxLength)then h:_showError(l)end return
false,l end return h:_resetValue(k,j)end function ae._resetValue(h,i,j)h:_showError(nil)local k=i~=h.value h.value=i if
h.input.Text~=i then h.input.Text=i end ah.changed(h,j)if not j then h.window:_runGuarded(h,h.callback,i)h.window:
_persist(h)if k and not h.window._loading then d.click()h.window:_flashResult(h,true)end end return true,nil end
function ae.Set(h,i,j)return h:_commit(i,j)end function ae._setShown(h,i,j)local k=h.window if h.errorLabel then k:
_reveal(h.errorLabel,{TextTransparency=if i then 0 else 1},j)end if i then k:_revealCommon(h,j)k:_reveal(h.box,{
BackgroundTransparency=k.theme.FieldTransparency},j)k:_reveal(h.boxStroke,{Transparency=0.85},j)k:_reveal(h.input,{
TextTransparency=0.6},j)else k:_hideCommon(h,j)k:_reveal(h.box,{BackgroundTransparency=1},j)k:_reveal(h.boxStroke,{
Transparency=1},j)k:_reveal(h.input,{TextTransparency=1},j)end end function ae._refreshTheme(h)ag.tweenService:Create(h.
box,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=h.window.theme.
FieldTransparency}):Play()end aj(ae)ak(ae)return ae end)()end,[16]=function()local aa,ab,ac=a(16)local ad return(
function(...)local ae={}ae.__index=ae ae.__type='Keybind'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,b,c,d,e,
f=ac(af.valueEvents),ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.lockable),ac(af.locale),ac(af.constants),
ac(af.HapticEngine),ac(af.enums),ac(af.log)local g,h,i=c.pillResizeInfo,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{[Enum.UserInputType.MouseButton1]='MB1',[Enum.UserInputType.MouseButton2]='MB2',[Enum.
UserInputType.MouseButton3]='MB3'}local function j(k)if typeof(k)~='EnumItem'or k==Enum.KeyCode.Unknown then return
'None'end return i[k]or k.Name end local function k(l)if typeof(l)=='EnumItem'then return l end if type(l)=='string'then
local m,n=pcall(function()return Enum.KeyCode[l]end)if m and n then return n end local o,p=pcall(function()return Enum.
UserInputType[l]end)if o and p and i[p]then return p end end return Enum.KeyCode.Unknown end function ae.new(l,m)m=if
typeof(m)=='table'then m else{}local n=setmetatable({tab=assert(l,'Missing argument #1 (Tab expected)'),window=l.window,
name=m.name or m.Name or'Keybind',icon=m.icon or m.Icon,description=m.description or m.Description,forgetState=m.
forgetState or m.ForgetState or l.forgetState,isMenuToggle=m.isMenuToggle or m.IsMenuToggle or false,callback=m.callback
or m.Callback or function()end,onChanged=m.onChanged or m.OnChanged or function()end,hold=m.hold or m.Hold or false,
holdThreshold=m.holdThreshold or m.HoldThreshold or 0.2,recording=false},ae)n.value=k(m.value or m.Value or m.default or
m.Default)if not n.isMenuToggle and n.value==n.window.settings.toggleKeybind then n.value=Enum.KeyCode.Unknown end n.
flag=m.flag or m.Flag or(not n.forgetState and ai.deriveFlagFromName(n.name)or nil)n.window:_registerControl(n)n.main=n.
window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=n.name,BackgroundColor3=Color3.fromRGB(255,255,
255),BackgroundTransparency=1,Parent=n.tab.tabPage},{BackgroundTransparency='ElementTransparency'})n.stroke=n.window:
StyleElementBody(n.main)n.hoverOverlay=n.window:CreateHoverOverlay(n.main)n.container=n.window:Create('Frame',{Size=
UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=5,Parent=n.main})n.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=n.container})if n.icon then n.iconLabel=
n.window:Create('ImageLabel',{Image=n.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,
ZIndex=5,ImageTransparency=1,Parent=n.container},{ImageColor3='ContentColor'})end n.title=n.window:Create('TextLabel',{
Text=b.t(n.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,TextTransparency=1,
Parent=n.container},{TextColor3='ContentColor',FontFace='Font'})n.box=n.window:Create('TextButton',{AnchorPoint=Vector2.
new(1,0.5),Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(40,30),AutoButtonColor=false,Text='',BorderSizePixel=0,
BackgroundTransparency=1,Parent=n.main},{BackgroundColor3='FieldBackground'})n.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=n.box})n.boxStroke=n.window:Create('UIStroke',{Transparency=1,Parent=n.box},{Color='SurfaceStroke'}
)n.glow=n.window:CreateGlow(n.box,'FieldGlow',20,1)n._glowIdle=0.9 n.keyLabel=n.window:Create('TextLabel',{Text=j(n.
value),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.
TextXAlignment.Center,ZIndex=2,TextTransparency=1,Parent=n.box},{TextColor3='ContentColor',FontFace='Font'})n.window:
ConnectFor(n,n.box.MouseButton1Click,function()d.click()if n.recording then n:_stopRecording()else n:_startRecording()
end end)n.window:ConnectFor(n,ah.userInputService.InputBegan,function(o,p)if p or n.locked or n.tab.locked then return
end if n.recording then n:_capture(o)return end if n.window._recordingKeybind then return end if n:_matches(o)then if n.
hold then n.window:_siaUsed(n,'press')n:_beginHold(o)else n.window:_runGuarded(n,n.callback,n.value)end end end)n.window
:_wireElementHover(n)if n.description then n.descriptor=ac(ab.Parent.descriptor).new(n.tab,{description=n.description})
end n:_sizeBox(false)return n end function ae._sizeBox(l,m)local n=math.clamp(ai.textWidth(l.window.theme.Font,15,l.
keyLabel.Text)+28,40,200)if m then ah.tweenService:Create(l.box,g,{Size=UDim2.fromOffset(n,30)}):Play()else l.box.Size=
UDim2.fromOffset(n,30)end end function ae._startRecording(l)local m=l.window._recordingKeybind if m and m~=l then m:
_stopRecording()end l.recording=true l.window._recordingKeybind=l l.keyLabel.Text=b.resolve'Recording'l:_sizeBox(true)ah
.tweenService:Create(l.glow,h,{Transparency=0.7}):Play()ah.tweenService:Create(l.keyLabel,h,{TextTransparency=0}):Play()
end function ae._stopRecording(l)l.recording=false if l.window._recordingKeybind==l then local m=l.window task.defer(
function()if m._recordingKeybind==l then m._recordingKeybind=nil end end)end l.keyLabel.Text=j(l.value)l:_sizeBox(true)
ah.tweenService:Create(l.glow,h,{Transparency=0.9}):Play()ah.tweenService:Create(l.keyLabel,h,{TextTransparency=0.6}):
Play()end function ae._capture(l,m)local n if m.UserInputType==Enum.UserInputType.Keyboard then if m.KeyCode==Enum.
KeyCode.Escape then l:_stopRecording()return end if m.KeyCode==Enum.KeyCode.Backspace then l:_bind(Enum.KeyCode.Unknown)
return end n=m.KeyCode elseif m.UserInputType==Enum.UserInputType.MouseButton2 or m.UserInputType==Enum.UserInputType.
MouseButton3 then n=m.UserInputType end if not n then return end local o if not l.isMenuToggle and n==l.window.settings.
toggleKeybind then o=string.format(b.resolve'%s is the menu toggle key. Kept %s.',j(n),j(l.value))else local p=l.window:
_keybindUsing(n,l)if p then o=string.format(b.resolve'%s is bound to %s. Kept %s.',j(n),b.resolve(p.name),j(l.value))end
end if o then l.window:Notify{title=b.resolve'Keybind unavailable',content=o}l:_stopRecording()l.window:_flashResult(l,
false)return end l:_bind(n)end function ae._bind(l,m)l.window:_siaUsed(l,'bind')l.value=m l:_stopRecording()ag.changed(l
)l.window:_runGuarded(l,l.onChanged,m)l.window:_persist(l)l.window:_flashResult(l,true)end function ae._matches(l,m)
local n=l.value if typeof(n)~='EnumItem'or n==Enum.KeyCode.Unknown then return false end if n.EnumType==Enum.KeyCode
then return m.KeyCode==n elseif n.EnumType==Enum.UserInputType then return m.UserInputType==n end return false end
function ae._beginHold(l,m)if l._holding or l._holdPress then return end local n={}l._holdPress=n local o,p=m.KeyCode,m.
UserInputType task.delay(l.holdThreshold,function()if l.window.unloaded or l._holdPress~=n then return end l._holding=
true l.window:_runGuarded(l,l.callback,true)end)local q q=l.window:ConnectFor(l,ah.userInputService.InputEnded,function(
r)local s=if o~=Enum.KeyCode.Unknown then r.KeyCode==o else r.UserInputType==p if not s then return end if l.connections
then local t=table.find(l.connections,q)if t then table.remove(l.connections,t)end end l.window:Disconnect(q)if l.
_holdPress==n then l._holdPress=nil end if l._holding then l._holding=false l.window:_runGuarded(l,l.callback,false)end
end)end function ae.Set(l,m,n)local o=k(m)if o~=Enum.KeyCode.Unknown then if l.isMenuToggle then local p=l.window:
_keybindUsing(o,l)if p then f.warn('Rayfield: '..j(o).." is bound to '"..tostring(p.name).."'; kept "..j(l.value))return
end elseif o==l.window.settings.toggleKeybind then f.warn('Rayfield: '..j(o)..' is the menu toggle key; kept '..j(l.
value))return end end l.value=o if l.recording then l:_stopRecording()else l.keyLabel.Text=j(l.value)l:_sizeBox(true)end
ag.changed(l,n)if not n then l.window:_runGuarded(l,l.onChanged,l.value)l.window:_persist(l)end end function ae.
_serialize(l)return{tostring(l.value.EnumType),l.value.Value}end function ae._deserialize(l,m)local n=tostring(m[1]):
gsub('^Enum%.','')local o,p=pcall(function()return Enum[n]end)if not o or not p then return end local q=e.itemFromValue(
p,m[2])if q then l:Set(q)end end function ae._setShown(l,m,n)local o=l.window if m then o:_revealCommon(l,n)o:_reveal(l.
box,{BackgroundTransparency=o.theme.FieldTransparency},n)o:_reveal(l.boxStroke,{Transparency=0.85},n)o:_reveal(l.
keyLabel,{TextTransparency=0.6},n)o:_reveal(l.glow,{Transparency=0.9},n)else o:_hideCommon(l,n)o:_reveal(l.box,{
BackgroundTransparency=1},n)o:_reveal(l.boxStroke,{Transparency=1},n)o:_reveal(l.keyLabel,{TextTransparency=1},n)o:
_reveal(l.glow,{Transparency=1},n)end end function ae._refreshTheme(l)ah.tweenService:Create(l.box,TweenInfo.new(0.5,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=l.window.theme.FieldTransparency}):Play()end
aj(ae)ak(ae)return ae end)()end,[17]=function()local aa,ab,ac=a(17)local ad return(function(...)local ae={}ae.__index=ae
ae.__type='Notification'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,b,c,d,e,f,g,h,i=ac(af.variables),ac(af.
functions),ac(af.constants),ac(af.HapticEngine),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)
,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential
,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.9,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),UDim2.new(0.5,360,0.5,0),UDim2.new(0.5,0,0.5,0),6,8
local function j(k)return math.clamp(#k*0.06+3,3,9)end function ae.new(k,l)l=if typeof(l)=='table'then l else{}local m=
setmetatable({window=assert(k,'Missing argument #1 (Window expected)'),title=l.title or l.Title or'Notification',content
=l.content or l.Content or'',icon=l.icon or l.Icon,_hovered=false,_dismissed=false},ae)m.duration=l.duration or l.
Duration or j(m.content)local n=m.icon~=nil and m.icon~=0 and m.icon~=''m.main=m.window:Create('Frame',{Name=
'Notification',BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),BorderSizePixel=0,ZIndex=ai.zIndex.notification,Parent=m
.window.notifications})m.window:Create('UIPadding',{PaddingTop=UDim.new(0,i),Parent=m.main})m.body=m.window:Create(
'Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.new(1,0,1,0),Position=f,AnchorPoint=Vector2.new(0.5,0.5
),Active=true,BorderSizePixel=0,ZIndex=ai.zIndex.notification,BackgroundTransparency=1,Parent=m.main})m.window:Create(
'UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=m.body},{Color={'WindowColor',ah.toColorSequence}})m.window
:Create('UICorner',{Parent=m.body},{CornerRadius='CornerRoundness'})m.stroke=m.window:Create('UIStroke',{Transparency=1,
Parent=m.body},{Color='SurfaceStroke'})m.shadow=m.window:CreateGlow(m.body,'ShadowColor',20,1)m.window:Create(
'UIPadding',{PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0,20),Parent=m.body})m.window:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,14),Parent=m.body})if n then m.
iconLabel=m.window:Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,
BorderSizePixel=0,LayoutOrder=1,ZIndex=ai.zIndex.notification,ImageTransparency=1,Parent=m.body},{ImageColor3=
'ContentColor'})end m.container=m.window:Create('Frame',{Size=UDim2.fromOffset(n and 222 or 260,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=2,ZIndex=ai.zIndex.notification,Parent=m.body})m.
window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,Padding=
UDim.new(0,4),Parent=m.container})m.titleLabel=m.window:Create('TextLabel',{Text=m.title,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,TextSize=16,TextWrapped=true,TextXAlignment=Enum.
TextXAlignment.Left,LayoutOrder=1,ZIndex=ai.zIndex.notification,TextTransparency=1,Parent=m.container},{TextColor3=
'ContentColor',FontFace='TitleFont'})if m.content~=''then m.descriptionLabel=m.window:Create('TextLabel',{Text=m.content
,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,TextSize=15,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,ZIndex=ai.zIndex.
notification,TextTransparency=1,Parent=m.container},{TextColor3='ContentColor',FontFace='Font'})end m.window.
_notificationCount=(m.window._notificationCount or 0)+1 m.main.LayoutOrder=m.window._notificationCount local o=m.window.
_liveNotifications if not o then o={}m.window._liveNotifications=o end table.insert(o,m)while#o>h do local p=table.
remove(o,1)if p and p~=m then task.spawn(p._dismiss,p)end end m._connections={m.window:Connect(m.body.MouseEnter,
function()m._hovered=true end),m.window:Connect(m.body.MouseLeave,function()m._hovered=false end),m.window:Connect(m.
body.InputBegan,function(p)if p.UserInputType==Enum.UserInputType.MouseButton1 or p.UserInputType==Enum.UserInputType.
Touch then m:_dismiss()end end)}task.spawn(function()m:_show()end)return m end function ae._measure(k)local l=k.
iconLabel and 222 or 260 local m=ah.textHeight(k.window.theme.TitleFont,16,k.title,l)if k.descriptionLabel then m=m+4+ah
.textHeight(k.window.theme.Font,15,k.content,l)end return math.max(m,k.iconLabel and 24 or 0)+28 end function ae._show(k
)local l=k:_measure()+i if k._dismissed or not k.main.Parent then return end aj.notify()ag.tweenService:Create(k.main,ak
,{Size=UDim2.new(1,0,0,l)}):Play()ag.tweenService:Create(k.body,d,{Position=g}):Play()ag.tweenService:Create(k.body,b,{
BackgroundTransparency=0}):Play()ag.tweenService:Create(k.titleLabel,c,{TextTransparency=0}):Play()ag.tweenService:
Create(k.stroke,b,{Transparency=0.95}):Play()ag.tweenService:Create(k.shadow,c,{Transparency=0.6}):Play()task.wait(0.05)
if k._dismissed or not k.main.Parent then return end if k.iconLabel then ag.tweenService:Create(k.iconLabel,c,{
ImageTransparency=0}):Play()end task.wait(0.05)if k._dismissed or not k.main.Parent then return end if k.
descriptionLabel then ag.tweenService:Create(k.descriptionLabel,c,{TextTransparency=0.35}):Play()end local m=0 while m<k
.duration and not k._dismissed and k.main.Parent do local n=task.wait()if not k._hovered then m+=n end end k:_dismiss()
end function ae._dismiss(k)if k._dismissed then return end k._dismissed=true local l=k.window._liveNotifications local m
=l and table.find(l,k)if l and m then table.remove(l,m)end if not k.main.Parent then return end ag.tweenService:Create(k
.body,b,{BackgroundTransparency=1}):Play()ag.tweenService:Create(k.stroke,b,{Transparency=1}):Play()ag.tweenService:
Create(k.shadow,c,{Transparency=1}):Play()ag.tweenService:Create(k.titleLabel,c,{TextTransparency=1}):Play()if k.
descriptionLabel then ag.tweenService:Create(k.descriptionLabel,c,{TextTransparency=1}):Play()end if k.iconLabel then ag
.tweenService:Create(k.iconLabel,c,{ImageTransparency=1}):Play()end ag.tweenService:Create(k.body,e,{Size=UDim2.new(1,-
90,1,0)}):Play()local n=ag.tweenService:Create(k.main,e,{Size=UDim2.new(1,0,0,0)})n:Play()n.Completed:Wait()if not k.
main.Parent then return end for o,p in k._connections do k.window:Disconnect(p)end k.window:DestroySubtree(k.main)end
return ae end)()end,[18]=function()local aa,ab,ac=a(18)local ad return(function(...)local ae={}ae.__index=ae ae.__type=
'Popup'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,b,c,d,e,f,g,h,i,j,k=ac(af.variables),ac(af.functions),ac(
af.constants),ac(af.locale),ac(af.log),ac(af.HapticEngine),TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),400,22,24,22,16 local l,m,n,o,p,q,r,s=g-h*2,18,14,15,16,12,300,4 local t,u,v,w,x,y,z,A,B,C,D,E,F,G,H,I=l,16,13,20,
10,15,14,8,10,40,8,UDim.new(1,0),16,0.5,{}local function J()for K=#H,1,-1 do local L=H[K]if L._closed or not L.screenGui
.Parent then table.remove(H,K)end end end local function K(L)J()return H[#H]==L end function ae.new(L,M)M=if typeof(M)==
'table'then M else{}local N=setmetatable({window=assert(L,'Missing argument #1 (Window expected)'),title=M.title or M.
Title or'Popup',subtitle=M.subtitle or M.Subtitle,content=M.content or M.Content,icon=M.icon or M.Icon,boxes=M.boxes or
M.Boxes,options=M.options or M.Options,dismissable=if M.dismissable~=nil then M.dismissable elseif M.Dismissable~=nil
then M.Dismissable else true,_reveal={},_connections={},_closed=false},ae)if not N.options or#N.options==0 then N.
options={{text='Okay'}}end N:_build()J()table.insert(H,N)task.spawn(function()N:_show()end)return N end function ae.
_fade(L,M,N,O)table.insert(L._reveal,{instance=M,prop=N,to=O})return M end function ae._build(L)local M,N=L.window,L.
icon~=nil and L.icon~=0 and L.icon~=''L.screenGui=M:Create('ScreenGui',{Name=ag.httpService:GenerateGUID(false),
IgnoreGuiInset=true,ResetOnSpawn=false,Enabled=true,DisplayOrder=ai.displayOrder.popup,ZIndexBehavior=Enum.
ZIndexBehavior.Global,Parent=ag.guiContainer})L.backdrop=M:Create('Frame',{Name='Backdrop',BackgroundColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1,1),Active=true,BackgroundTransparency=1,Parent=L.screenGui})L:
_fade(L.backdrop,'BackgroundTransparency',G)L.card=M:Create('Frame',{Name='Card',BackgroundColor3=Color3.fromRGB(255,255
,255),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,14),Size=UDim2.fromOffset(g,0),AutomaticSize=Enum.
AutomaticSize.Y,Active=true,BorderSizePixel=0,BackgroundTransparency=1,Parent=L.screenGui})L:_fade(L.card,
'BackgroundTransparency',0)M:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=L.card},{Color={
'WindowColor',ah.toColorSequence}})M:Create('UICorner',{Parent=L.card},{CornerRadius='CornerRoundness'})L.cardStroke=M:
Create('UIStroke',{Transparency=1,Parent=L.card},{Color='SurfaceStroke'})L:_fade(L.cardStroke,'Transparency',0.95)L.
cardShadow=M:CreateGlow(L.card,'ShadowColor',26,1)L:_fade(L.cardShadow,'Transparency',0.55)M:Create('UIPadding',{
PaddingLeft=UDim.new(0,h),PaddingRight=UDim.new(0,h),PaddingTop=UDim.new(0,i),PaddingBottom=UDim.new(0,j),Parent=L.card}
)M:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,k),Parent=L.card})local O=L:_measureHeader(N)L:_buildHeader(N,O)
local P=L:_buildContent()L:_buildFooter()local Q=2+(P>0 and 1 or 0)local R=i+O+P+C+j+k*(Q-1)L.card.Size=UDim2.
fromOffset(g,R)L.card.AutomaticSize=Enum.AutomaticSize.None if L.dismissable then table.insert(L._connections,M:Connect(
L.backdrop.InputBegan,function(S)if S.UserInputType==Enum.UserInputType.MouseButton1 or S.UserInputType==Enum.
UserInputType.Touch then L:Close()end end))table.insert(L._connections,M:Connect(ag.userInputService.InputBegan,function
(S,T)if not T and S.KeyCode==Enum.KeyCode.Escape and K(L)then if S==I then return end I=S L:Close()end end))end end
function ae._buildHeader(L,M,N)local O=L.window local P=O:Create('Frame',{Name='Header',BackgroundTransparency=1,Size=
UDim2.new(1,0,0,N),LayoutOrder=1,Parent=L.card})O:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,q),Parent=P})if M then L:_fade(O:Create('ImageLabel',{Image=L.icon,Size=UDim2.
fromOffset(p,p),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ImageTransparency=1,Parent=P},{ImageColor3=
'TitlingColor'}),'ImageTransparency',0)end local Q=O:Create('Frame',{Name='Text',BackgroundTransparency=1,Size=UDim2.
new(1,M and-(p+q)or 0,0,L._columnH),LayoutOrder=2,Parent=P})O:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Vertical,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=Q})L:_fade(O:Create('TextLabel',{Text=aj.t(L.
title),Size=UDim2.new(1,0,0,L._titleH),BackgroundTransparency=1,TextSize=m,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=Q},{TextColor3='TitlingColor',FontFace='Font'}),
'TextTransparency',0)if L.subtitle and L.subtitle~=''then L:_fade(O:Create('TextLabel',{Text=aj.t(L.subtitle),Size=UDim2
.new(1,0,0,L._subH),BackgroundTransparency=1,TextSize=n,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=2,TextTransparency=1,Parent=Q},{TextColor3='TitlingColor',FontFace='Font'}),'TextTransparency',0.55)end end
function ae._buildContent(L)if(not L.content or L.content=='')and(not L.boxes or#L.boxes==0)then return 0 end local M,N=
L.window,L.boxes and#L.boxes>0 local O=if N then L:_measureBoxes()else L:_measureText()if not N and O<=r then L:
_buildParagraph(L.card,UDim2.new(1,0,0,O)).LayoutOrder=2 return O end local P=math.min(O,r)+s*2 local Q=M:Create(
'ScrollingFrame',{Name='Content',BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,s*2,0,P),CanvasSize=UDim2.
new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,ScrollBarImageColor3=Color3.fromRGB(255,255,
255),ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=2,ScrollBarImageTransparency=1,Parent=L.card})L:_fade(Q,
'ScrollBarImageTransparency',0.8)M:Create('UIPadding',{PaddingLeft=UDim.new(0,s),PaddingRight=UDim.new(0,s),PaddingTop=
UDim.new(0,s),PaddingBottom=UDim.new(0,s),Parent=Q})if N then M:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,A),
Parent=Q})for R,S in L.boxes do L:_buildBox(Q,S,R)end else L:_buildParagraph(Q,UDim2.fromOffset(t,O))end return P end
function ae._buildParagraph(L,M,N)return L:_fade(L.window:Create('TextLabel',{Text=aj.t(L.content),Size=N,
BackgroundTransparency=1,TextSize=o,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,TextTransparency=1,Parent=M},{TextColor3='ContentColor',FontFace='Font'}),'TextTransparency',0.5)end
function ae._buildBox(L,M,N,O)local P=L.window N=if typeof(N)=='table'then N else{title=tostring(N)}local Q,R,S,T,U=N.
icon~=nil and N.icon~=0 and N.icon~='',L:_measureBox(N)local V=P:Create('Frame',{Name='Box',BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,Size=UDim2.new(1,-B,0,R),LayoutOrder=O,BackgroundTransparency=1,Parent=M})L:
_fade(V,'BackgroundTransparency',0)local W=P:StyleElementPanel(V)L:_fade(W,'Transparency',P.theme.
ElementStrokeTransparency)P:Create('UIPadding',{PaddingLeft=UDim.new(0,u),PaddingRight=UDim.new(0,u),PaddingTop=UDim.
new(0,v),PaddingBottom=UDim.new(0,v),Parent=V})P:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,x),Parent=V})if Q then L:_fade(P:Create('ImageLabel',{Image=N.icon,Size=UDim2.
fromOffset(w,w),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ImageTransparency=1,Parent=V},{ImageColor3=
'ContentColor'}),'ImageTransparency',0)end local X=P:Create('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,Q and-(w+
x)or 0,0,U),LayoutOrder=2,Parent=V})P:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=X})L:_fade(P:Create('TextLabel',{Text=aj.t(N.title or N.Title or''),
Size=UDim2.new(1,0,0,S),BackgroundTransparency=1,TextSize=y,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=1,TextTransparency=1,Parent=X},{TextColor3='ContentColor',FontFace='TitleFont'}),'TextTransparency',0)local
Y=N.description or N.Description if Y and Y~=''then L:_fade(P:Create('TextLabel',{Text=aj.t(Y),Size=UDim2.new(1,0,0,T),
BackgroundTransparency=1,TextSize=z,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,LayoutOrder=2,TextTransparency=1,Parent=X},{TextColor3='ContentColor',FontFace='Font'}),
'TextTransparency',0.65)end end function ae._buildFooter(L)local M=L.window local N=M:Create('Frame',{Name='Footer',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,C),LayoutOrder=3,Parent=L.card})M:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,D),Parent=N})for O,P in L.options do L:_buildButton(N,P,O)end end function ae._buildButton(L,M,N,O)local P=L.
window N=if typeof(N)=='table'then N else{text=tostring(N)}local Q,R,S,T,U,V,W=N.style or N.Style or'neutral',N.text or
N.Text or N.name or N.Name or'Okay',N.callback or N.Callback if Q=='primary'then T,U,V,W=P.theme.AccentColor,P.theme.
AccentStroke,P.theme.AccentStroke,0.1 elseif Q=='danger'then T,U,V,W=P.theme.ErrorColor,P.theme.ErrorStrokeColor,P.theme
.ErrorStrokeColor,0 else T,U,V,W=P.theme.NeutralButton,P.theme.NeutralButtonHover,P.theme.NeutralButtonStroke,0.85 end
local X=P:Create('Frame',{Name='Button',BackgroundColor3=T,BorderSizePixel=0,Size=UDim2.new(0,0,0,C),LayoutOrder=O,
BackgroundTransparency=1,Parent=M})L:_fade(X,'BackgroundTransparency',0)P:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.
Fill,Parent=X})P:Create('UICorner',{CornerRadius=E,Parent=X})local Y=P:Create('UIStroke',{Color=V,Transparency=1,Parent=
X})L:_fade(Y,'Transparency',W)L:_fade(P:Create('TextLabel',{Text=aj.t(R),Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,TextSize=F,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,
TextColor3=ah.contrastText(T),TextTransparency=1,Parent=X},{FontFace='Font'}),'TextTransparency',0)local Z,_=P:Create(
'TextButton',{Text='',BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=2,Parent=X}),TweenInfo
.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)table.insert(L._connections,P:Connect(Z.MouseEnter,function()
if L._closed then return end ag.tweenService:Create(X,_,{BackgroundColor3=U}):Play()end))table.insert(L._connections,P:
Connect(Z.MouseLeave,function()ag.tweenService:Create(X,_,{BackgroundColor3=T}):Play()end))table.insert(L._connections,P
:Connect(Z.MouseButton1Click,function()if L._closed then return end b.click()ag.tweenService:Create(Y,_,{Transparency=1}
):Play()if S then task.spawn(function()local al,am=pcall(S)if not al then ak.warn("Rayfield: popup button '"..R..
"' callback errored:")ak.print(am)end end)end L:Close()end))end function ae._measureHeader(al,am)local L=l-(if am then p
+q else 0)al._titleH=ah.textHeight(al.window.theme.Font,m,aj.resolve(al.title),L)al._subH=if al.subtitle and al.subtitle
~=''then ah.textHeight(al.window.theme.Font,n,aj.resolve(al.subtitle),L)else 0 al._columnH=al._titleH+(if al._subH>0
then 3+al._subH else 0)return math.max(al._columnH,if am then p else 0)end function ae._measureText(al)return ah.
textHeight(al.window.theme.Font,o,aj.resolve(al.content),t)end function ae._measureBox(al,am)am=if typeof(am)=='table'
then am else{title=tostring(am)}local L=am.icon~=nil and am.icon~=0 and am.icon~=''local M=t-B-u*2-(if L then w+x else 0
)local N,O,P=ah.textHeight(al.window.theme.TitleFont,y,aj.resolve(am.title or am.Title or''),M),0,am.description or am.
Description if P and P~=''then O=ah.textHeight(al.window.theme.Font,z,aj.resolve(P),M)end local Q=N+(if O>0 then 3+O
else 0)local R=math.max(Q,if L then w else 0)+v*2 return R,N,O,Q end function ae._measureBoxes(al)local am=0 for L,M in
al.boxes do am+=(al:_measureBox(M))if L<#al.boxes then am+=A end end return am end function ae._show(al)if not al.
screenGui.Parent then return end b.notify()ag.tweenService:Create(al.card,c,{Position=UDim2.new(0.5,0,0.5,0)}):Play()for
am,L in al._reveal do local M=if L.instance==al.backdrop then f else d ag.tweenService:Create(L.instance,M,{[L.prop]=L.
to}):Play()end end function ae.Close(al)if al._closed then return end al._closed=true local am=table.find(H,al)if am
then table.remove(H,am)end for L,M in al._connections do al.window:Disconnect(M)end al._connections={}if not al.
screenGui.Parent then return end ag.tweenService:Create(al.card,e,{Position=UDim2.new(0.5,0,0.5,10)}):Play()for L,M in
al._reveal do ag.tweenService:Create(M.instance,e,{[M.prop]=1}):Play()end task.delay(e.Time,function()al.window:
DestroySubtree(al.screenGui)end)end return ae end)()end,[19]=function()local aa,ab,ac=a(19)local ad return(function(...)
local ae={}ae.__index=ae ae.__type='Progress'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,
i=ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.locale),60,8,20,6,6,16,14,0.4,TweenInfo.new(0.45,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint
.new(1,0)},0.9 local j=TweenInfo.new(i,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,-1,true)local function k(l:
unknown):number?local m=tonumber(l)if m==nil or m~=m or math.abs(m)==math.huge then return nil end return m end function
ae.new(l,m)m=if typeof(m)=='table'then m else{}local n=k(m.steps or m.Steps)n=if n and n>=2 then math.floor(n)else nil
local o=m.range or m.Range local p,q=k(o and o[1])or 0,k(o and o[2])or n or 1 if p>q then p,q=q,p end local r=
setmetatable({tab=assert(l,'Missing argument #1 (Tab expected)'),window=l.window,name=m.name or m.Name or'Progress',icon
=m.icon or m.Icon,description=m.description or m.Description,min=p,max=q,steps=n,value=0,text=m.text or m.Text,format=m.
format or m.Format,showValue=if m.showValue==nil then true else m.showValue==true,indeterminate=m.indeterminate or m.
Indeterminate or false},ae)r.value=r:_clamp(k(m.value or m.Value)or p)r:_build()if r.description then r.descriptor=ac(ab
.Parent.descriptor).new(r.tab,{description=r.description})end return r end function ae._clamp(l,m:number):number return
math.clamp(k(m)or l.min,l.min,l.max)end function ae._ratio(l):number local m=l.max-l.min if m<=0 then return 1 end
return(l.value-l.min)/m end function ae._filledSteps(l):number local m=l.steps::number return math.clamp(math.round(l:
_ratio()*m),0,m)end function ae._readout(l):string if l.text then return aj.resolve(l.text)end if l.format then local m,
n=pcall(l.format,l.value,l.min,l.max)if m and type(n)=='string'then return n end end if l.steps then return string.
format('%d/%d',l:_filledSteps(),l.steps)end return string.format('%d%%',math.round(l:_ratio()*100))end function ae.
_build(l)l.main=l.window:Create('Frame',{Size=UDim2.new(1,-20,0,ak),BorderSizePixel=0,Name=l.name,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=l.tab.tabPage},{BackgroundTransparency='ElementTransparency'
})l.stroke=l.window:StyleElementBody(l.main)l.container=l.window:Create('Frame',{Size=UDim2.new(0,170,0,d),Position=
UDim2.new(0,am,0,20),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,Parent=l.main})l.window:
Create('UIListLayout',{Padding=UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=l
.container})if l.icon then l.iconLabel=l.window:Create('ImageLabel',{Image=l.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=l.container},{ImageColor3='ContentColor'})end l.
title=l.window:Create('TextLabel',{Text=aj.t(l.name),Size=UDim2.fromOffset(250,d),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=d,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=l.container},{TextColor3='ContentColor',FontFace='Font'})l.
readout=l.window:Create('TextLabel',{Text=l:_readout(),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-am,0,20),
Size=UDim2.fromOffset(50,e),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=e,
TextXAlignment=Enum.TextXAlignment.Right,Visible=l.showValue,TextTransparency=1,Parent=l.main},{TextColor3=
'ContentColor',FontFace='Font'})if l.steps then l:_buildSteps()return end l.track=l.window:Create('Frame',{AnchorPoint=
Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-16),Size=UDim2.new(1,-am*2,0,al),BorderSizePixel=0,BackgroundTransparency
=1,Parent=l.main},{BackgroundColor3='SliderBackground'})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=l.
track})l.fill=l.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.
fromScale(if l.indeterminate then 0 else l:_ratio(),1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
ZIndex=2,BackgroundTransparency=1,Parent=l.track})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=l.fill})
l.window:Create('UIGradient',{Offset=Vector2.new(0,0.5),Rotation=2,Transparency=h,Parent=l.fill},{Color={
'SliderProgress',ah.toColorSequence}})l.fillGlow=l.window:CreateGlow(l.fill,'AccentColor',20,1)if l.indeterminate then l
:_startSweep()end end function ae._buildSteps(l)local m=l.steps::number l.track=l.window:Create('Frame',{AnchorPoint=
Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-17),Size=UDim2.new(1,-am*2,0,b),BackgroundTransparency=1,BorderSizePixel=
0,Parent=l.main})l.window:Create('UIListLayout',{Padding=UDim.new(0,c),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=l.track})l.stepFrames={}for n=1,m do local o=l.window:Create('Frame',{Size=UDim2.new(1/m,-(
c*(m-1))/m,1,0),BorderSizePixel=0,LayoutOrder=n,BackgroundTransparency=1,Parent=l.track},{BackgroundColor3=
'SliderBackground'})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=o})local p=l.window:Create('Frame',{
Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency
=1,Parent=o})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=p})l.window:Create('UIGradient',{Rotation=90,
Parent=p},{Color={'SliderProgress',ah.toColorSequence}})table.insert(l.stepFrames,{segment=o,fill=p})end end function ae
._startSweep(l)if l._sweep or l.steps then return end l.fill.AnchorPoint=Vector2.new(0,0.5)l.fill.Position=UDim2.
fromScale(0,0.5)l.fill.Size=UDim2.fromScale(0,1)l._sweep=ag.tweenService:Create(l.fill,j,{Size=UDim2.fromScale(1,1)})l.
_sweep:Play()end function ae._stopSweep(l)if not l._sweep then return end l._sweep:Cancel()l._sweep=nil l.fill.
AnchorPoint=Vector2.new(0,0.5)l.fill.Position=UDim2.fromScale(0,0.5)end function ae._render(l,m:boolean?)l.readout.Text=
l:_readout()if l.steps then if not l._shown then return end local n=l:_filledSteps()for o,p in l.stepFrames do local q=
if o<=n then 0 else 1 if m==false then p.fill.BackgroundTransparency=q else ag.tweenService:Create(p.fill,g,{
BackgroundTransparency=q}):Play()end end return end local n=UDim2.fromScale(l:_ratio(),1)if m==false then l.fill.Size=n
else ag.tweenService:Create(l.fill,g,{Size=n}):Play()end end function ae.Set(l,m)l.value=l:_clamp(m)if l.indeterminate
then l.indeterminate=false l:_stopSweep()end l:_render()end function ae.Get(l):number return l.value end function ae.
GetPercentage(l):number return l:_ratio()end function ae.SetRange(l,m,n)m=k(m)or l.min n=k(n)or l.max if m>n then m,n=n,
m end l.min,l.max=m,n l.value=l:_clamp(l.value)l:_render()end function ae.SetText(l,m)l.text=m l.readout.Text=l:
_readout()end function ae.SetIndeterminate(l,m)m=m==true if m==l.indeterminate then return end l.indeterminate=m if m
then l:_startSweep()else l:_stopSweep()l:_render(false)end end function ae._setShown(l,m,n)local o=l.window l._shown=m o
:_reveal(l.readout,{TextTransparency=if m then f else 1},n)if m then o:_revealCommon(l,n)else o:_hideCommon(l,n)end if l
.steps then local p=l:_filledSteps()for q,r in l.stepFrames do o:_reveal(r.segment,{BackgroundTransparency=if m then 0
else 1},n)o:_reveal(r.fill,{BackgroundTransparency=if m and q<=p then 0 else 1},n)end return end o:_reveal(l.track,{
BackgroundTransparency=if m then 0 else 1},n)o:_reveal(l.fill,{BackgroundTransparency=if m then 0 else 1},n)o:_reveal(l.
fillGlow,{Transparency=if m then o.theme.AccentGlow else 1},n)end function ae.Remove(l)if l.Destroy then l:Destroy()
return end l:_stopSweep()if l.descriptor then l.descriptor:Remove()end l.main:Destroy()end ai(ae)return ae end)()end,[20
]=function()local aa,ab,ac=a(20)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,aj,ak,
al=ac(ae.variables),ac(ae.network),ac(ae.constants),ac(ab.Parent.action),ac(ae.imageCache),{},
'93a15484026fa46151d5ad9003c734fcff9303f3'ak.URL=[[https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/]]..al..
'/scriptsearch.lua'local am,b,c,d,e='rayfield-gen2','lucide:scroll-text','IconScript.png',
'da17436fe4cb121703d7be5f9624133d24fc02c8',0.6 function ak.bucket(f)local g,h=0,'rs-search:'..tostring(f)for i=1,#h do g
=(g*31+string.byte(h,i))%4294967296 end return(g%10000)/10000 end function ak.gate(f)if f.disabled or f.flag==false then
return'off'end if f.secure or f.studio or not f.hasRequest then return'off'end if f.flag==true then return'on'end return
'ab'end function ak.load(f)local g,h=pcall(f,{Url=ak.URL,Method='GET'})local i=g and type(h)=='table'and tonumber(h.
StatusCode)==200 and h.Body if type(i)~='string'or i==''then return nil end local j=getfenv().loadstring or loadstring
local k,l=pcall(function()return assert(j(i))()end)if k and type(l)=='table'and type(l.new)=='function'then return l end
return nil end local function f(g)if g._scriptsHandle then return g._scriptsHandle end local h=ak.load(g._scriptsRequest
)if not h or g.unloaded then return nil end local i,j=pcall(h.new,{client=am,parent=g.screenGui.Parent,displayOrder=ah.
displayOrder.window+1,notify=function(i,j)g:Notify{title=i,content=j}end,track=function(i)if g._sia then g._sia:track(i)
end end})if not i or type(j)~='table'then return nil end g._scriptsHandle=j return j end function ak.toggle(g)if g.
unloaded or g._scriptsLoading then return end if g._scriptsHandle then g._scriptsHandle:toggle()return end g.
_scriptsLoading=true task.spawn(function()local h=f(g)g._scriptsLoading=false if h then h:toggle()elseif not g.unloaded
then g:Notify{title='RoScripts',content='Unable to load script search'}end end)end function ak.close(g)local h=g.
_scriptsHandle if h and h:isOpen()then pcall(h.close,h)end end function ak.destroy(g)local h=g._scriptsHandle g.
_scriptsHandle=nil if h then pcall(h.destroy,h)end end function ak.attach(g,h)if g.scriptsAction or g.unloaded then
return end g._scriptSearch=ak g._scriptsRequest=h g.scriptsAction=ai.new(g,{name='Scripts',icon=b,order=5,callback=
function()ak.toggle(g)end})g.scriptsAction.isLit=function()local i=g._scriptsHandle return i~=nil and i:isOpen()end task
.spawn(function()local i,j=aj.pinned(c,d),g.scriptsAction if i and j and not g.unloaded and j.iconLabel.Parent then j.
iconLabel.Image=i end end)if g._sia then g._sia:track'roscripts_shown'end if g:_settled()then g.scriptsAction.iconLabel.
ImageTransparency=e end end function ak.start(g,h)h=h or{}local i pcall(function()i=getgenv().RAYFIELD_SCRIPT_SEARCH end
)local j=ag.getRequestFn(getfenv())local k=ak.gate{disabled=h.disableScriptSearch==true or h.DisableScriptSearch==true,
flag=i,secure=af.secureMode,studio=af.runService:IsStudio(),hasRequest=j~=nil}if k=='off'then return end if k=='on'then
ak.attach(g,j)return end local l=g._sia if not l then return end task.spawn(function()local m pcall(function()m=game:
GetService'Players'.LocalPlayer.UserId end)if not m then return end for n=1,60 do if g.unloaded then return end local o,
p=l:config()if o then if ak.bucket(m)<(tonumber(o.scripts)or 0)then ak.attach(g,j)end return elseif p then return end
task.wait(0.25)end end)end return ak end)()end,[21]=function()local aa,ab,ac=a(21)local ad return(function(...)local ae=
ab.Parent.Parent.utility local af,ag,ah,ai,aj,ak,al,am=ac(ae.variables),ac(ae.constants),ac(ae.locale),ac(ab.Parent.
action),{},TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),0.6,0.2 local function b(c)local d={}
local function e(f)if type(f)=='string'and f~=''then table.insert(d,string.lower(f))end end local function f(g)e(g)local
h=ah.resolve(g)if h~=g then e(h)end end local function g(h)if h._effectiveVisible==false then return end f(h.name)f(h.
description)if type(h.aliases)=='table'then for i,j in h.aliases do e(j)end end if h.__type=='Group'then for i,j in h.
elements do g(j)end end end f(c.tab.name)g(c)return d end local function c(d,e)local f=#d-#e if math.abs(f)>1 then
return false end for g=1,#e do if string.byte(d,g)~=string.byte(e,g)then if f==1 then return string.sub(d,g+1)==string.
sub(e,g)elseif f==-1 then return string.sub(d,g)==string.sub(e,g+1)end return string.sub(d,g+1)==string.sub(e,g+1)or(
string.byte(d,g)==string.byte(e,g+1)and string.byte(d,g+1)==string.byte(e,g)and string.sub(d,g+2)==string.sub(e,g+2))end
end return true end local function d(e,f,g,h)for i,j in e do if string.find(j,f,1,true)then return true end if h then
for k in string.gmatch(j,'%a+')do if c(k,f)then return true end end end local k=1 for l,m in g do local n,o=string.find(
j,m,k,true)if not o then break end if l==#g then return true end k=o+1 end end return false end local function e(f)local
g={}for h,i in f.tabs do if i.neglectSelector or i.locked then continue end for j,k in i.elements do if k.__type~=
'Section'then table.insert(g,k)end end end return g end local function f(g,h,i)af.tweenService:Create(g.searchPill,i,{
BackgroundTransparency=if h then 0.9 else 1}):Play()af.tweenService:Create(g.searchStroke,i,{Transparency=if h then 0.85
else 1}):Play()af.tweenService:Create(g.searchShadow,i,{Transparency=if h then 0.92 else 1}):Play()af.tweenService:
Create(g.searchIcon,i,{ImageTransparency=if h then 0.65 else 1}):Play()af.tweenService:Create(g.searchInput,i,{
TextTransparency=if h then 0.2 else 1}):Play()end local function g(h,i,j)if h.layout.mode=='sidebar'then return end for
k,l in h.tabs do if not l.neglectSelector and l.topbarItem then l:_applyVisual(if i then(if h.selectedTab==l then
'selected'else'unselected')else'hidden',j)end end end local function h(i,j)j=string.lower(j or'')local k={}for l in
string.gmatch(j,utf8.charpattern)do table.insert(k,l)end local l,m=#j>=5 and string.match(j,'^%a+$')~=nil,false for n,o
in i._searchUnits do local p=o.unit._effectiveVisible~=false and(j==''or d(o.fields,j,k,l))o.unit.main.Visible=p if o.
unit.descriptor then o.unit.descriptor.main.Visible=p end m=m or p end i.searchEmpty.Visible=not m and j~=''end
local function i(j)j._searchUnits={}local k=0 for l,m in e(j)do k+=1 local n=m.main table.insert(j._searchUnits,{unit=m,
fields=b(m),homeParent=n.Parent,homeOrder=n.LayoutOrder})n.LayoutOrder=k*10 n.Parent=j.searchPage n.Visible=true if m.
descriptor then m.descriptor.main.LayoutOrder=k*10+1 m.descriptor.main.Parent=j.searchPage m.descriptor.main.Visible=m.
_effectiveVisible~=false end end end local function j(k)for l,m in k._searchUnits do local n=m.unit if n.main and n.main
.Parent then n.main.LayoutOrder=m.homeOrder n.main.Parent=m.homeParent n.main.Visible=n._effectiveVisible~=false end if
n.descriptor and n.descriptor.main and n.descriptor.main.Parent then n.descriptor.main.LayoutOrder=m.homeOrder+1 n.
descriptor.main.Parent=m.homeParent n.descriptor.main.Visible=n._effectiveVisible~=false end end k._searchUnits={}end
function aj.regroup(k)if k._searching then j(k)i(k)h(k,k.searchInput.Text)end end function aj.refresh(k)if not k.
_searching then return end for l,m in k._searchUnits do m.fields=b(m.unit)end h(k,k.searchInput.Text)end function aj.
open(k)if k._searching or k.minimised or not k:_interactive()then return end for l,m in k.tabs do if m._folding then m.
_folding:_finishFold()end end k._searching=true i(k)h(k,'')k:_jumpTo(k.searchPage)g(k,false,ak)task.delay(ak.Time,
function()if k._searching and k.layout.mode~='sidebar'then k.tabList.Visible=false end end)k.searchPill.Visible=true f(k
,true,ak)k.searchInput:CaptureFocus()af.tweenService:Create(k.searchAction.iconLabel,ak,{ImageTransparency=am}):Play()
end function aj.close(k,l)if not k._searching then return end l=l or{}k._searching=false k.searchInput.Text=''k.
searchInput:ReleaseFocus()k.searchEmpty.Visible=false j(k)local m=if l.jumpTo==nil then k.selectedTab and k.selectedTab.
tabPage else l.jumpTo if m then k:_jumpTo(m)end f(k,false,ak)task.delay(ak.Time,function()if not k._searching then k.
searchPill.Visible=false end end)if l.showTabs then k.tabList.Visible=true g(k,true,ak)end af.tweenService:Create(k.
searchAction.iconLabel,ak,{ImageTransparency=al}):Play()end function aj.toggle(k)if k._searching then aj.close(k,{
showTabs=true})else aj.open(k)end end function aj.railWidth(k,l)if k.searchPill then k.searchPill.Size=UDim2.new(1,-(l+
30),0,35)end end function aj.build(k)k._searching=false k.searchPage=k:Create('ScrollingFrame',{Name='Search',Size=UDim2
.new(1,-20,1,0),Position=UDim2.new(0.5,0,0,68),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,BackgroundTransparency
=1,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.
ScrollingDirection.Y,LayoutOrder=2000,Parent=k.elements})k:Create('UIListLayout',{Padding=UDim.new(0,7),FillDirection=
Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.
Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=k.searchPage})k:Create('UIPadding',{PaddingTop=UDim.new(0,if k.layout
.mode=='sidebar'then 53 else 10),PaddingBottom=UDim.new(0,33),Parent=k.searchPage})k.searchEmpty=k:Create('TextLabel',{
Name='NoResults',Text=ah.t'No results',FontFace=af.brandFont(Enum.FontWeight.Medium),TextSize=15,TextTransparency=0.6,
BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.55,0),Size=UDim2.fromOffset(200,20)
,Visible=false,ZIndex=3,Parent=k.main},{TextColor3='ContentColor',FontFace='Font'})local l=k.layout.mode=='sidebar'local
m=if l then k.layout.chromeHeight+8 else k.layout.tabStripTop+1 k.searchPill=k:Create('Frame',{Name='SearchBar',
AnchorPoint=Vector2.new(if l then 1 else 0.5,0),Position=UDim2.new(if l then 1 else 0.5,if l then-15 else 0,0,m),Size=
UDim2.new(1,if l then-(k.layout.railWidth+30)else-35,0,35),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=
0,ZIndex=10,BackgroundTransparency=1,Visible=false,Parent=k.main})k:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent
=k.searchPill})k.searchStroke=k:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=1,Parent=k
.searchPill})k.searchShadow=k:Create('UIShadow',{BlurRadius=UDim.new(0,20),Color=Color3.fromRGB(255,255,255),ZIndex=-1,
Transparency=1,Parent=k.searchPill})k.searchIcon=k:Create('ImageLabel',{Image='rbxassetid://'..tostring(ag.icons.search)
,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,15,0.5,1),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,
ZIndex=10,ImageTransparency=1,Parent=k.searchPill},{ImageColor3='ContentColor'})k.searchInput=k:Create('TextBox',{Text=
'',PlaceholderText=ah.t'Search all pages',AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,40,0.5,0),Size=UDim2.new(1
,-110,0,18),BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,
ClipsDescendants=true,ZIndex=10,TextTransparency=1,Parent=k.searchPill},{TextColor3='ContentColor',FontFace='Font',
PlaceholderColor3='PlaceholderColor'})k:Connect(k.searchInput:GetPropertyChangedSignal'Text',function()if k._searching
then h(k,k.searchInput.Text)end end)k.searchAction=ai.new(k,{name='Search',icon=ag.icons.search,order=4,callback=
function()aj.toggle(k)end})k.searchAction.isLit=function()return k._searching end end return aj end)()end,[22]=function(
)local aa,ab,ac=a(22)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Section'local af,ag,ah,ai,aj,ak=
ac(ab.Parent.Parent.utility.variables),TweenInfo.new(0.32,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),ac(ab.Parent.
Parent.utility.constants),ac(ab.Parent.Parent.utility.flagNames),ac(ab.Parent.Parent.utility.moveable),ac(ab.Parent.
Parent.utility.locale)function ae.new(al,am)am=if typeof(am)=='table'then am else{}local b=(am.collapsed or am.Collapsed
)==true local c=setmetatable({tab=assert(al,'Missing argument #1 (Tab expected)'),window=al.window,collapsed=b,
collapsible=b or(am.collapsible or am.Collapsible)==true,name=am.name or am.Name or'Section',icon=am.icon or am.Icon},ae
)local d=if#c.tab.elements==0 then 0 else 13 c.main=c.window:Create(if c.collapsible then'TextButton'else'Frame',{Size=
UDim2.new(1,-40,0,20+d),BorderSizePixel=0,Name=c.name,BackgroundTransparency=1,Parent=c.tab.tabPage})if c.collapsible
then c.main.Text=''c.main.AutoButtonColor=false c._defaultCollapsed=c.collapsed c.value=c.collapsed c.forgetState=am.
forgetState or am.ForgetState or al.forgetState c.flag=am.flag or am.Flag or('section_'..ai.deriveFlagFromName(c.name))c
.window:_registerControl(c)local e=c.window:Create('Frame',{BackgroundTransparency=1,Size=UDim2.fromOffset(16,16),
LayoutOrder=2,Parent=c.main})c.chevron=c.window:Create('ImageLabel',{Size=UDim2.fromOffset(16,16),BackgroundTransparency
=1,Image='rbxassetid://'..tostring(ah.icons.chevron),ImageTransparency=1,Rotation=if c.collapsed then 0 else 180,Parent=
e},{ImageColor3='ContentColor'})c.window:ConnectFor(c,c.main.MouseButton1Click,function()c:Toggle()end)end if d>0 then c
.window:Create('UIPadding',{PaddingTop=UDim.new(0,d),Parent=c.main})end c.window:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.
VerticalAlignment.Top,Parent=c.main})if c.icon then c.iconLabel=c.window:Create('ImageLabel',{Image=c.icon,Size=UDim2.
fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=c.main},{ImageColor3=
'ContentColor'})end c.title=c.window:Create('TextLabel',{Text=ak.t(c.name),Size=UDim2.fromOffset(0,16),BorderSizePixel=0
,BackgroundTransparency=1,TextSize=15,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=c.main},{TextColor3='ContentColor',FontFace='Font'})return c
end function ae._beginFold(al)local am=al.tab local b,c,d=(am.tabPageLayout or am.layout).Padding,{al.main},al.main.Size
.Y.Offset local e=d local function f(g)if g.Visible then table.insert(c,g)e+=b.Offset+g.AbsoluteSize.Y end end local g=
assert(table.find(am.elements,al),'Section is no longer in its container')for h=g+1,#am.elements do local i=am.elements[
h]if i.__type=='Section'then break end f(i.main)if i.descriptor then f(i.descriptor.main)end end local h=Instance.new
'Frame'h.Name='SectionFold'h.BackgroundTransparency=1 h.ClipsDescendants=true h.LayoutOrder=al.main.LayoutOrder h.Size=
UDim2.new(1,0,0,if al.collapsed then e else d)local i=Instance.new'UIListLayout'i.SortOrder=Enum.SortOrder.LayoutOrder i
.HorizontalAlignment=Enum.HorizontalAlignment.Center i.Padding=b i.Parent=h h.Parent=am.tabPage for j,k in c do k.Parent
=h end al._fold={clip=h,rows=c,closed=d,height=e}am._folding=al end function ae._finishFold(al)local am=al._fold if not
am then return end al._fold=nil al.tab._folding=nil am.connection:Disconnect()am.tween:Cancel()am.arrow:Cancel()al.
chevron.Rotation=if al.collapsed then 0 else 180 for b,c in am.rows do if c.Parent==am.clip then c.Parent=al.tab.tabPage
end end am.clip:Destroy()al.tab:_refreshVisibility()end function ae._animateFold(al)local am=al.tab if not al._fold then
if not al.collapsed then am:_refreshVisibility()end al:_beginFold()else al._fold.connection:Disconnect()al._fold.tween:
Cancel()al._fold.arrow:Cancel()end local b=al._fold local c=if al.collapsed then b.closed else b.height local d=af.
tweenService:Create(b.clip,ag,{Size=UDim2.new(1,0,0,c)})b.tween=d b.arrow=af.tweenService:Create(al.chevron,ag,{Rotation
=if al.collapsed then 0 else 180})b.connection=d.Completed:Connect(function()if al._fold==b and b.tween==d then al:
_finishFold()end end)b.arrow:Play()d:Play()end function ae.SetCollapsed(al,am)if al._destroyed or not al.collapsible or
typeof(am)~='boolean'or al.collapsed==am then return end local b=al.tab._folding if b and b~=al then b:_finishFold()end
al.collapsed=am al.value=am if al.window.settings.reducedMotion or al.window.hidden or al.window._loading or al.window.
_searching or not al.main.Visible then al:_finishFold()al.chevron.Rotation=if am then 0 else 180 al.tab:
_refreshVisibility()else al:_animateFold()end al.window:_persist(al)end ae.Set=ae.SetCollapsed function ae.IsCollapsed(
al)return al.collapsed end function ae.Collapse(al)al:SetCollapsed(true)end function ae.Expand(al)al:SetCollapsed(false)
end function ae.Toggle(al)al:SetCollapsed(not al.collapsed)end function ae._setShown(al,am,b)local c=al.window c:
_reveal(al.title,{TextTransparency=if am then 0.6 else 1},b)if al.chevron then c:_reveal(al.chevron,{ImageTransparency=
if am then 0.6 else 1},b)end if al.iconLabel then c:_reveal(al.iconLabel,{ImageTransparency=if am then 0.65 else 1},b)
end end aj(ae)return ae end)()end,[23]=function()local aa,ab,ac=a(23)local ad return(function(...)local ae=ab.Parent.
Parent.utility local af,ag,ah,ai,aj,ak,al,am,b,c=ac(ae.variables),ac(ae.image),ac(ae.locale),ac(ab.Parent.tabSelector),
ac(ab.Parent.search),{},0,0.7,0.95,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)local function d(e
)return e.layout.mode=='sidebar'and e.profile~=nil and e.settings.showProfile and af.localPlayer~=nil end local function
e(f,g)local h=af.localPlayer if not h then return end f.profile=f:Create('Frame',{Name='Profile',AnchorPoint=Vector2.
new(0.5,1),Position=UDim2.fromScale(0.5,1),Size=UDim2.new(1,0,0,g.footerHeight),BackgroundTransparency=1,Parent=f.
sidebar})f.profileContainer=f:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,g.rowInset,0.5,0),Size
=UDim2.new(1,-g.rowInset,1,0),BackgroundTransparency=1,Parent=f.profile})f.profileLayout=f:Create('UIListLayout',{
Padding=UDim.new(0,10),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=f.profileContainer})f.
profileAvatar=f:Create('ImageLabel',{Name='Avatar',Image=ag.avatar(h.UserId,function(i)if f.profileAvatar and not f.
unloaded then ag.assign(f.profileAvatar,'Image',i)end end),Size=UDim2.fromOffset(g.avatarSize,g.avatarSize),
BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=f.
profileContainer})f:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=f.profileAvatar})f.profileLabels=f:Create(
'Frame',{Size=UDim2.fromOffset(50,g.avatarSize),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=
1,Parent=f.profileContainer})f:Create('UIListLayout',{Padding=UDim.new(0,2),FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=f.profileLabels})f.profileName=f:Create('TextLabel',{Text=h.DisplayName,Size=UDim2.
fromOffset(50,16),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextTransparency=1,Parent=f.profileLabels},{TextColor3='TitlingColor',FontFace='Font'})f.
profileSubtitle=f:Create('TextLabel',{Text='',Size=UDim2.fromOffset(50,14),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,Visible=false,
TextTransparency=1,Parent=f.profileLabels},{TextColor3='TitlingColor',FontFace='Font'})end function ak.build(f,g)f.
sidebar=f:Create('Frame',{Name='Sidebar',AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(0,g.
railWidth,1,-g.chromeHeight),BackgroundTransparency=1,Visible=false,Parent=f.main})f.tabList=f:Create('ScrollingFrame',{
Name='Tabs',Active=true,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,AutomaticCanvasSize=Enum.
AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollBarImageTransparency=1,ScrollingDirection=Enum.
ScrollingDirection.Y,ClipsDescendants=true,Parent=f.sidebar})f:Create('UIPadding',{PaddingTop=UDim.new(0,g.railPadding),
PaddingBottom=UDim.new(0,g.railPadding),Parent=f.tabList})f.tabListLayout=f:Create('UIListLayout',{Padding=UDim.new(0,g.
rowSpacing),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=
Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=f.tabList})e(f,g)ak.reflowProfile(f)end
function ak.reflowProfile(f)local g,h=f.layout,d(f)if f.profile then f.profile.Visible=h end f.tabList.Size=UDim2.new(1,
0,1,if h then-g.footerHeight else 0)end function ak.applyWidth(f,g)local h=f.layout f.sidebar.Size=UDim2.new(0,g,1,-h.
chromeHeight)f.elements.Size=UDim2.new(1,-g,1,-h.chromeHeight)f.bottomFade.Size=UDim2.new(1,-g,h.fadeSize.Y.Scale,h.
fadeSize.Y.Offset)aj.railWidth(f,g)local i=g<(h.railWidth::number)for j,k in f.tabs do if not k.neglectSelector then ai.
setRowCollapsed(k,i,h)end end if f.profileContainer then f.profileContainer.Position=UDim2.new(0,if i then 0 else h.
rowInset,0.5,0)f.profileContainer.Size=UDim2.new(1,if i then 0 else-h.rowInset,1,0)f.profileLayout.HorizontalAlignment=
if i then Enum.HorizontalAlignment.Center else Enum.HorizontalAlignment.Left f.profileLabels.Visible=not i end end
function ak.setProfileShown(f,g,h)if not f.profile or not f.profile.Visible then return end local i={[f.profileAvatar]={
ImageTransparency=if g then 0 else 1,BackgroundTransparency=if g then b else 1},[f.profileName]={TextTransparency=if g
then al else 1},[f.profileSubtitle]={TextTransparency=if g then am else 1}}for j,k in i do if h then af.tweenService:
Create(j,h,k):Play()else for l,m in k do j[l]=m end end end end function ak.setProfileEnabled(f,g)if not f.profile then
f.settings.showProfile=g return end if g then f.settings.showProfile=true ak.reflowProfile(f)ak.setProfileShown(f,true,c
)return end ak.setProfileShown(f,false,c)task.delay(c.Time,function()if f.unloaded or f.settings.showProfile then return
end ak.reflowProfile(f)end)f.settings.showProfile=false end function ak.setSubtitle(f,g)if not f.profileSubtitle then
return end local h=if type(g)=='string'and g~=''then ah.resolve(g)else nil f.profileSubtitle.Text=h or''f.
profileSubtitle.Visible=h~=nil end return ak end)()end,[24]=function()local aa,ab,ac=a(24)local ad return(function(...)
local ae={}ae.__index=ae ae.__type='Slider'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am,b,c=ac(af.
valueEvents),ac(af.variables),ac(af.pointerDrag),ac(af.functions),ac(af.odometer),ac(af.moveable),ac(af.lockable),ac(af.
locale),ac(af.HapticEngine)local function d(e)local f=0 while f<6 do local g=e*10^f if math.abs(g-math.round(g))<1e-9
then break end f+=1 end return f end local function e(f,g,h)local i=f[1]+math.round((h-f[1])/g)*g return math.clamp(i,f[
1],f[2])end local f,g,h,i,j,k=TweenInfo.new(0.45,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(
0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection
.Out),300,Vector2.new(35,20),Vector2.new(41,22)local function l(m:number):UDim2 return UDim2.new(m,0,1,0)end
local function m():UDim2 return UDim2.new(1,0,0.5,0)end local function n(o:number,p:number,q:number):number return math.
clamp((o-p)/q,0,1)end function ae.new(o,p)p=if typeof(p)=='table'then p else{}local q=setmetatable({tab=assert(o,
'Missing argument #1 (Tab expected)'),window=o.window,name=p.name or p.Name or'Slider',icon=p.icon or p.Icon,description
=p.description or p.Description,forgetState=p.forgetState or p.ForgetState or o.forgetState,range=p.range or p.Range or{
0,100},increment=p.increment or p.Increment or 1,suffix=p.suffix or p.Suffix or'',callback=p.callback or p.Callback or
function()end,dragging=false,minimal=p.minimal or p.Minimal or false,_handleWidth=j.X},ae)assert(typeof(q.range)==
'table'and typeof(q.range[1])=='number'and typeof(q.range[2])=='number',
'A slider range needs two numbers, like { 0, 100 }.')if q.range[1]>q.range[2]then q.range={q.range[2],q.range[1]}end if
q.increment<=0 then q.increment=1 end q.value=if(p.value or p.Value)~=nil then(p.value or p.Value)elseif(p.currentValue
or p.CurrentValue)~=nil then(p.currentValue or p.CurrentValue)else q.range[1]q.value=e(q.range,q.increment,q.value)q.
_decimals=d(q.increment)q.flag=p.flag or p.Flag or(not q.forgetState and aj.deriveFlagFromName(q.name)or nil)q.window:
_registerControl(q)q.main=q.window:Create('Frame',{Size=UDim2.new(1,-20,0,65),BorderSizePixel=0,Name=q.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=q.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})q.stroke=q.window:StyleElementBody(q.main)q._lastValue=q.value if not q.minimal then q:
_buildLabel()end q.track=q.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-15,0.5,0),Size=
UDim2.fromOffset(222,14),BorderSizePixel=0,BackgroundTransparency=1,Parent=q.main},{BackgroundColor3='SliderBackground'}
)q.window:Create('UICorner',{CornerRadius=UDim.new(0,13),Parent=q.track})q.progress=q.window:Create('Frame',{AnchorPoint
=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.fromScale(0,1),BackgroundColor3=Color3.fromRGB(255,255,
255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=q.track})q.window:Create('UICorner',{CornerRadius=UDim.
new(0,13),Parent=q.progress})q.window:Create('UIGradient',{Offset=Vector2.new(0,0.5),Rotation=2,Transparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint.new(1,0)},Parent=q.progress},{Color={
'SliderProgress',aj.toColorSequence}})q.progressGlow=q.window:CreateGlow(q.progress,'AccentColor',20,1)q.handle=q.window
:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=m(),Size=UDim2.fromOffset(j.X,j.Y),BorderSizePixel=0,ZIndex=
50,BackgroundTransparency=1,Parent=q.progress},{BackgroundColor3='SliderHandle'})q.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=q.handle})q.handleGlow=q.window:CreateGlow(q.handle,Color3.fromRGB(255,255,255),10,1)q
.handleStroke=q.window:Create('UIStroke',{Transparency=1,Parent=q.handle},{Color='SliderStroke'})q.interact=q.window:
Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,ZIndex=10,Parent=q.
track})q.window:ConnectFor(q,q.main.MouseEnter,function()if not q.window:_interactive()then return end ah.tweenService:
Create(q.track,f,{BackgroundColor3=q.window.theme.SliderBackgroundHover}):Play()end)q.window:ConnectFor(q,q.main.
MouseLeave,function()ah.tweenService:Create(q.track,f,{BackgroundColor3=q.window.theme.SliderBackground}):Play()end)q.
window:ConnectFor(q,q.interact.InputBegan,function(r)if q.dragging then return end if r.UserInputType==Enum.
UserInputType.MouseButton1 or r.UserInputType==Enum.UserInputType.Touch then c.click()q.dragging=true q:_setHeld(true)
ai(q,r,ae._updateFromPointer)end end)if q.description and not q.minimal then q.descriptor=ac(ab.Parent.descriptor).new(q
.tab,{description=q.description})end q.window:ConnectFor(q,q.main:GetPropertyChangedSignal'AbsoluteSize',function()if q.
window.animating or(q.window.hidden and q.window.hasShownOnce)then return end q:_applyLayout()end)q:_applyLayout()if q.
minimal then q.main.Size=UDim2.new(1,-20,0,41)q.track.AnchorPoint=Vector2.new(0.5,0.5)q.track.Position=UDim2.new(0.5,0,
0.5,0)q.track.Size=UDim2.new(1,-30,0,14)end q:_renderProgress()return q end function ae._buildLabel(o)o.container=o.
window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,20,0.5,0),Size=UDim2.fromOffset(170,33),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=o.main})o.containerLayout=o.window:Create('UIListLayout',{
Padding=UDim.new(0,2),VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=o.
container})o.titleContainer=o.window:Create('Frame',{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,BorderSizePixel=0
,ZIndex=5,Parent=o.container})o.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=o.titleContainer}
)o.titleFlex=o.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.None,Parent=o.titleContainer})if o.icon then o.
iconLabel=o.window:Create('ImageLabel',{Image=o.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=o.titleContainer},{ImageColor3='ContentColor'})end o.title=
o.window:Create('TextLabel',{Text=b.t(o.name),Size=UDim2.new(1,0,0,16),BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,RichText=true,LayoutOrder=1,
ZIndex=5,TextTransparency=1,Parent=o.titleContainer},{TextColor3='ContentColor',FontFace='Font'})o.window:Create(
'UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=o.title})o.valueHost=o.window:Create('Frame',{Size=UDim2.new(1,0,0,
16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=6,LayoutOrder=1,Parent=o.container})o.valueOdo=ak.new(o.window,o.
valueHost,{textSize=15,alignment=Enum.HorizontalAlignment.Left,transparency=1,duration=0.28})o.valueOdo:snap(o:_format(o
.value))end function ae._setMainHeight(o,p)if o._widthManaged then o.main.Size=UDim2.new(o.main.Size.X.Scale,o.main.Size
.X.Offset,0,p)else o.main.Size=UDim2.new(1,-20,0,p)end end function ae._applyLayout(o)if o.minimal then return end local
p=o.main.AbsoluteSize.X local q=if p>0 and p<i then'narrow'else'wide'if o._layoutMode==q then return end o._layoutMode=q
if q=='narrow'then o:_setMainHeight(70)o.container.AnchorPoint=Vector2.new(0,0)o.container.Position=UDim2.new(0,20,0,14)
o.container.Size=UDim2.new(1,-40,0,16)o.containerLayout.FillDirection=Enum.FillDirection.Horizontal o.titleFlex.FlexMode
=Enum.UIFlexMode.Fill o.valueHost.AutomaticSize=Enum.AutomaticSize.X o.valueHost.Size=UDim2.new(0,0,0,16)o.track.
AnchorPoint=Vector2.new(0.5,1)o.track.Position=UDim2.new(0.5,0,1,-14)o.track.Size=UDim2.new(1,-30,0,14)else o:
_setMainHeight(65)o.container.AnchorPoint=Vector2.new(0,0.5)o.container.Position=UDim2.new(0,20,0.5,0)o.container.Size=
UDim2.new(0,170,0,33)o.containerLayout.FillDirection=Enum.FillDirection.Vertical o.titleFlex.FlexMode=Enum.UIFlexMode.
None o.valueHost.AutomaticSize=Enum.AutomaticSize.None o.valueHost.Size=UDim2.new(1,0,0,16)o.track.AnchorPoint=Vector2.
new(1,0.5)o.track.Position=UDim2.new(1,-15,0.5,0)o.track.Size=UDim2.new(0,222,0,14)end end function ae._format(o,p)local
q=string.format('%.'..o._decimals..'f',p)if o.suffix~=''then return q..' '..o.suffix end return q end function ae.
_pillTravel(o)return math.max(o.track.AbsoluteSize.X,0)end function ae._renderProgress(o,p)local q=o.range[2]-o.range[1]
local r=if q~=0 then math.clamp((o.value-o.range[1])/q,0,1)else 0 local s=l(r)if p then ah.tweenService:Create(o.
progress,p,{Size=s}):Play()else o.progress.Size=s end end function ae._updateFromPointer(o,p)local q=o:_pillTravel()if q
<=0 then return end local r=p or ah.userInputService:GetMouseLocation()local s=n(r.X,o.track.AbsolutePosition.X,q)local
t=e(o.range,o.increment,o.range[1]+s*(o.range[2]-o.range[1]))if t~=o.value then o.value=t if o.valueOdo then o.valueOdo:
snap(o:_format(t))end o._lastValue=t o:_renderProgress(h)ag.changed(o)o:_fireCallback(t)end end function ae._endDrag(o)
if not o.dragging then return end o.dragging=false o:_setHeld(false)if o._dragConnection then o._dragConnection:
Disconnect()o._dragConnection=nil end local p=o.range[2]-o.range[1]o.window:_siaUsed(o,'set',if p>0 then(o.value-o.range
[1])/p else 0)o.window:_persist(o)end function ae._setHeld(o,p)if not p then o:_fireCallback(o.value)end local q=if p
then k else j o._handleWidth=q.X ah.tweenService:Create(o.handle,g,{Size=UDim2.fromOffset(q.X,q.Y),
BackgroundTransparency=if p then 0.7 else 0}):Play()ah.tweenService:Create(o.handleStroke,g,{Transparency=if p then 0.6
else 1}):Play()o:_renderProgress(g)end function ae._fireCallback(o,p)o.window:_runGuarded(o,o.callback,p,o.dragging==
true)end function ae.Set(o,p,q)p=e(o.range,o.increment,p)o.value=p if o.valueOdo then o.valueOdo:to(o:_format(p),p>=(o.
_lastValue or p))end o._lastValue=p o:_renderProgress(f)ag.changed(o,q)if not q then o:_fireCallback(p)o.window:
_persist(o)end end local o=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out,0,false,0.35)function
ae._setShown(p,q,r)local s=p.window if q then s:_revealCommon(p,r)s:_reveal(p.track,{BackgroundTransparency=0},r)s:
_reveal(p.progress,{BackgroundTransparency=0},r)s:_reveal(p.handle,{BackgroundTransparency=0},r)if p.valueOdo then p.
valueOdo:reveal(0.3,r)end s:_reveal(p.progressGlow,{Transparency=math.max(0.55,s.theme.AccentGlow)},r,o)s:_reveal(p.
handleGlow,{Transparency=0.8},r,o)else s:_hideCommon(p,r)s:_reveal(p.track,{BackgroundTransparency=1},r)s:_reveal(p.
progress,{BackgroundTransparency=1},r)s:_reveal(p.handle,{BackgroundTransparency=1},r)if p.valueOdo then p.valueOdo:
reveal(1,r)end s:_reveal(p.progressGlow,{Transparency=1},r,o)s:_reveal(p.handleGlow,{Transparency=1},r,o)end end
function ae._refreshTheme(p)ah.tweenService:Create(p.progressGlow,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=math.max(0.55,p.window.theme.AccentGlow)}):Play()end function ae._minWidth(p)if p.
minimal then return 100 end local q=40 if p.icon then q+=22 end q+=aj.textWidth(p.window.theme.Font,16,b.resolve(p.name)
)q+=12 q+=aj.textWidth(p.window.theme.Font,15,p:_format(p.value))return math.max(q,160)end al(ae)am(ae)return ae end)()
end,[25]=function()local aa,ab,ac=a(25)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Statistic'local
af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am=ac(af.variables),ac(af.functions),ac(af.odometer),ac(af.moveable)
,ac(af.constants),ac(af.locale),ac(af.log)local b,c,d,e=ak.statAccents,NumberSequence.new{NumberSequenceKeypoint.new(0,
0.85),NumberSequenceKeypoint.new(1,0)},41,TweenInfo.new(0.6,Enum.EasingStyle.Exponential)local function f(g)return g.
fill.Keypoints[1].Value end local function g(h)if h>0 then return string.format('+%.1f%%',h)elseif h<0 then return
string.format('%.1f%%',h)else return'0%'end end local function h(i)if typeof(i)~='number'then return tostring(i)end
local j=math.round(math.abs(i))local k=string.format('%.0f',j)local l=k:reverse():gsub('%d%d%d','%0,'):reverse()if l:
sub(1,1)==','then l=l:sub(2)end return if i<0 and j~=0 then'-'..l else l end local function i(j)local k=math.round(j)if
k>0 then return'+'..h(k)elseif k<0 then return h(k)else return'0'end end function ae.new(j,k)k=if typeof(k)=='table'then
k else{}local l=setmetatable({tab=assert(j,'Missing argument #1 (Tab expected)'),window=j.window,name=k.name or k.Name
or'Statistic',icon=k.icon or k.Icon,description=k.description or k.Description,value=if(k.value or k.Value)~=nil then(k.
value or k.Value)else 0,_hasValue=(k.value or k.Value)~=nil,numberEasing=if(k.numberEasing~=nil)then k.numberEasing
elseif k.NumberEasing~=nil then k.NumberEasing else true,changeMode=k.changeMode or k.ChangeMode or'percentage',
changeBaseline=k.changeBaseline or k.ChangeBaseline or'previous',prefix=k.prefix or k.Prefix or'',suffix=k.suffix or k.
Suffix or'',compact=k.compact or k.Compact or j.compact or false,display=(k.display or k.Display or'value'),
_initialValue=if(k.value or k.Value)~=nil then(k.value or k.Value)else nil,_lastChange=0},ae)if l.compact then l:
_buildCompact()else l:_buildFull()end if l.description then if l.compact then am.warn(`Rayfield: a compact stat has no room for a description, ignoring it on '{
l.name}'.`)else l.descriptor=ac(ab.Parent.descriptor).new(l.tab,{description=l.description})end end return l end
function ae._buildFull(j)local k=j.window j.main=k:Create('Frame',{Size=UDim2.new(1,-20,0,90),BorderSizePixel=0,Name=j.
name,ZIndex=5,BackgroundTransparency=1,Parent=j.tab.tabPage},{BackgroundColor3='StatBackground',BackgroundTransparency=
'ElementTransparency'})k:Create('UICorner',{Parent=j.main},{CornerRadius='ElementCornerRadius'})j.stroke=k:Create(
'UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=j.main},{Transparency='ElementStrokeTransparency'})j
.strokeGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b.neutral.stroke,Transparency=c,Parent
=j.stroke})j.titleContainer=k:Create('Frame',{Size=UDim2.new(1,-40,0,32),Position=UDim2.fromOffset(20,15),
BorderSizePixel=0,LayoutOrder=-1,BackgroundTransparency=1,ZIndex=5,Parent=j.main})j.gradientContainer=k:Create('Frame',{
Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),BorderSizePixel=0,BackgroundTransparency=1,BackgroundColor3=
Color3.fromRGB(255,255,255),ZIndex=5,Parent=j.main})j.glow=k:CreateGlow(j.main,f(b.neutral),13,1)j.title=k:Create(
'TextLabel',{Text=al.t(j.name),Size=UDim2.fromOffset(300,19),BorderSizePixel=0,BackgroundTransparency=1,TextSize=19,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,ZIndex=10,TextTransparency=1,Parent=j.
titleContainer},{TextColor3='ContentColor',FontFace='TitleFont'})j.mainGradient=k:Create('UIGradient',{Rotation=2,Offset
=Vector2.new(0,0.5),Color=b.neutral.fill,Transparency=c,Parent=j.gradientContainer})k:Create('UICorner',{Parent=j.
gradientContainer},{CornerRadius='ElementCornerRadius'})if j.icon then j.iconLabel=k:Create('ImageLabel',{Image=j.icon,
Size=UDim2.fromOffset(32,32),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=10,ImageTransparency=1,Parent=j.
titleContainer},{ImageColor3='ContentColor'})end j.containerLayout=k:Create('UIListLayout',{Padding=UDim.new(0,8),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=j.titleContainer})j.valueHost=k:Create('Frame',{
AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,20,1,-15),Size=UDim2.fromOffset(200,20),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=10,Parent=j.main})j.changeHost=k:Create('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.
new(1,-20,1,-15),Size=UDim2.fromOffset(200,15),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10,Parent=j.main})j.
valueOdo=ai.new(k,j.valueHost,{textSize=20,alignment=Enum.HorizontalAlignment.Left,transparency=1})j.valueOdo:snap(j:
_formatValue(j.value))j.changeOdo=ai.new(k,j.changeHost,{textSize=15,alignment=Enum.HorizontalAlignment.Right,
transparency=1})j.changeOdo:snap(j:_formatChange(0))j._accentGradients={j.strokeGradient,j.mainGradient}end function ae.
_buildCompact(j)local k,l=j.window,j.tab.compact or false j.main=k:Create('Frame',{Name=j.name,Size=if l then UDim2.
fromOffset(0,d)else UDim2.new(1,-20,0,d),AutomaticSize=if l then Enum.AutomaticSize.X else Enum.AutomaticSize.None,
ClipsDescendants=true,BorderSizePixel=0,ZIndex=5,BackgroundTransparency=1,Parent=j.tab.tabPage},{BackgroundColor3=
'StatBackground',BackgroundTransparency='ElementTransparency'})k:Create('UICorner',{Parent=j.main},{CornerRadius=
'ElementCornerRadius'})j.stroke=k:Create('UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=j.main},{
Transparency='ElementStrokeTransparency'})j.strokeGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),
Color=b.neutral.stroke,Transparency=c,Parent=j.stroke})if l then k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,
Parent=j.main})end k:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,Parent=j.main})j.card=k:Create('Frame',{AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,d),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=5,
BackgroundTransparency=1,Parent=j.main})k:Create('UICorner',{Parent=j.card},{CornerRadius='ElementCornerRadius'})j.
mainGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b.neutral.fill,Transparency=c,Parent=j.
card})k:Create('UIPadding',{PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=j.card})k:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,10),Parent=j.card})j.titleContainer=k:Create('Frame'
,{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=
0,ZIndex=6,Parent=j.card})k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=j.titleContainer})k:Create(
'UIListLayout',{Padding=UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=j
.titleContainer})if j.icon then j.iconLabel=k:Create('ImageLabel',{Image=j.icon,Size=UDim2.fromOffset(20,20),
BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ZIndex=6,ImageTransparency=1,Parent=j.titleContainer},{
ImageColor3='ContentColor'})end j.title=k:Create('TextLabel',{Text=al.t(j.name),Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,ZIndex=6,TextTransparency=1,Parent=j.
titleContainer},{TextColor3='ContentColor',FontFace='Font'})k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,
Parent=j.title})j.readoutHost=k:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,18),
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex=6,Parent=j.card})j.readoutOdo=ai.new(k,j.readoutHost,{
textSize=17,alignment=Enum.HorizontalAlignment.Right,transparency=1})j.readoutOdo:snap(j.display=='change'and j:
_formatChange(0)or j:_formatValue(j.value))j._accentGradients={j.strokeGradient,j.mainGradient}end function ae.
_setAccent(j,k,l)local m=b[k]j.strokeGradient.Color=m.stroke j.mainGradient.Color=m.fill if j.glow then j.glow.Color=f(m
)end local n,o=if l==1 then 14 elseif l==-1 then-10 else 2,if l==1 then Vector2.new(0.04,0.5)elseif l==-1 then Vector2.
new(-4E-2,0.5)else Vector2.new(0,0.5)for p,q in j._accentGradients do ag.tweenService:Create(q,e,{Rotation=n,Offset=o}):
Play()end end function ae._formatValue(j,k)return j.prefix..h(k)..j.suffix end function ae._formatChange(j,k)if j.
changeMode=='absolute'then return i(k)else return g(k)end end function ae._showValue(j,k,l,m,n)if j.numberEasing and not
n then k:to(j:_formatValue(l),l>=m)else k:snap(j:_formatValue(l))end end function ae._updateFullReadouts(j,k,l,m,n,o,p)j
:_showValue(j.valueOdo,k,l,p)if o then j.changeOdo:snap(o)j._lastChange=0 elseif j.numberEasing and not n then j.
changeOdo:to(j:_formatChange(m),m>=j._lastChange)j._lastChange=m else j.changeOdo:snap(j:_formatChange(m or 0))j.
_lastChange=m or 0 end end function ae._updateCompactReadout(j,k,l,m,n,o,p)if j.display=='change'then if o then j.
readoutOdo:snap(o)j._lastChange=0 elseif j.numberEasing and not n then j.readoutOdo:to(j:_formatChange(m),m>=j.
_lastChange)j._lastChange=m else j.readoutOdo:snap(j:_formatChange(m or 0))j._lastChange=m or 0 end else j:_showValue(j.
readoutOdo,k,l,p)end end function ae.Set(j,k)assert(typeof(k)=='number','Statistic:Set() - value must be a number, got '
..typeof(k))local l,m=j.value,not j._hasValue j.value=k j._hasValue=true if m then j._initialValue=k end local n=if j.
changeBaseline=='initial'then j._initialValue else l local o,p,q,r,s=m or n==k if o then p=0 r='neutral's=0 elseif n==0
then local t,u=if k>0 then'+'else'-',if j.changeMode=='percentage'then'\u{221e}%'else'\u{221e}'q=t..u r=if k>0 then
'positive'else'negative's=if k>0 then 1 else-1 elseif j.changeMode=='percentage'then p=((k-n)/math.abs(n))*100 s=if p>0
then 1 elseif p<0 then-1 else 0 r=if s==1 then'positive'elseif s==-1 then'negative'else'neutral'else p=k-n s=if p>0 then
1 elseif p<0 then-1 else 0 r=if s==1 then'positive'elseif s==-1 then'negative'else'neutral'end j:_setAccent(r,s)if j.
compact then j:_updateCompactReadout(k,l,p,o,q,m)else j:_updateFullReadouts(k,l,p,o,q,m)end end function ae.
ResetBaseline(j,k)local l,m,n=j.value,not j._hasValue,if typeof(k)=='number'then k else j.value j._initialValue=n j.
value=n j._hasValue=true j._lastChange=0 if j.compact then if j.display=='change'then j.readoutOdo:snap(j:_formatChange(
0))else j:_showValue(j.readoutOdo,n,l,m)end else j.changeOdo:snap(j:_formatChange(0))j:_showValue(j.valueOdo,n,l,m)end j
:_setAccent('neutral',0)end function ae._setShown(j,k,l)local m=j.window if j.compact then m:_reveal(j.main,{
BackgroundTransparency=if k then(j.window.theme.ElementTransparency or 0)else 1},l)m:_reveal(j.stroke,{Transparency=if k
then j.window.theme.ElementStrokeTransparency else 1},l)m:_reveal(j.card,{BackgroundTransparency=if k then 0 else 1},l)m
:_reveal(j.title,{TextTransparency=if k then 0 else 1},l)if j.iconLabel then m:_reveal(j.iconLabel,{ImageTransparency=if
k then 0 else 1},l)end j.readoutOdo:reveal(if k then 0 else 1,l)return end if k then m:_revealCommon(j,l)m:_reveal(j.
gradientContainer,{BackgroundTransparency=0},l)m:_reveal(j.glow,{Transparency=0.82},l)j.valueOdo:reveal(0,l)j.changeOdo:
reveal(0,l)else m:_hideCommon(j,l)m:_reveal(j.gradientContainer,{BackgroundTransparency=1},l)m:_reveal(j.glow,{
Transparency=1},l)j.valueOdo:reveal(1,l)j.changeOdo:reveal(1,l)end end function ae._minWidth(j)local k=40 if j.icon then
k+=26 end k+=ah.textWidth(j.window.theme.Font,16,al.resolve(j.name))local l=if j.display=='change'then j:_formatChange(0
)else j:_formatValue(j.value)k+=ah.textWidth(j.window.theme.Font,17,l)return k end aj(ae)return ae end)()end,[26]=
function()local aa,ab,ac=a(26)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Tab'local af=ab.Parent.
Parent.utility local ag,ah,ai,aj,ak,al=ac(af.variables),ac(af.ordering),ac(af.HapticEngine),ac(ab.Parent.search),ac(ab.
Parent.tabSelector),ac(ab.Parent.element)ae._refreshVisibility=al.refreshVisibility local am,b=TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)function
ae.new(c,d)d=if typeof(d)=='table'then d else{}local e=d.locked or d.Locked local f=setmetatable({locked=not not e,
_manualLock=not not e,_lockReason=if type(e)=='string'then e else nil,window=assert(c,
'Missing argument #1 (Window expected)'),name=d.name or d.Name,icon=d.icon or d.Icon,neglectSelector=d.neglectSelector
or d.NeglectSelector or false,customOrder=d.customOrder or d.CustomOrder or 0,forgetState=d.forgetState or d.ForgetState
or false,elements={},connections={}},ae)assert(f.name or f.icon,'A tab needs a name or an icon.')if not f.
neglectSelector then ak.build(f,f.window.layout)end f.tabPage=f.window:Create('ScrollingFrame',{Name=f.name,Size=UDim2.
new(1,-20,1,0),Position=UDim2.new(0.5,0,0,68),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,BackgroundTransparency=
1,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.
ScrollingDirection.Y,LayoutOrder=f.customOrder or 0,Visible=not f.locked and f.window.elementsLayout~=nil,Parent=f.
window.elements})f.tabPageLayout=f.window:Create('UIListLayout',{Padding=UDim.new(0,7),FillDirection=Enum.FillDirection.
Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum
.SortOrder.LayoutOrder,Parent=f.tabPage})f.window:Create('UIPadding',{PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0
,33),Parent=f.tabPage})if not f.neglectSelector then table.insert(f.connections,f.window:Connect(f.topbarItemInteract.
MouseButton1Click,function()if f.locked then if f._lockReason then f.window:Toast{title=f._lockReason}end return end ai.
click()f:Select()end))table.insert(f.connections,f.window:Connect(f.topbarItemInteract.MouseEnter,function()if not f.
window:_interactive()then return end if f.window.selectedTab~=f then f:_applyVisual('hover',b)f:_spinGradients()end end)
)table.insert(f.connections,f.window:Connect(f.topbarItemInteract.MouseLeave,function()if f.window.selectedTab~=f then f
:_applyVisual('unselected',b)end end))end return f end function ae._applyVisual(c,d,e)if c.neglectSelector or not c.
topbarItem then return end if c.locked and d~='hidden'then d='locked'end local f=ak.states[c.window.layout.mode][d]if
not f then return end ak.applyVisual(c,f,if c.window.settings.reducedMotion then nil else e)end function ae.
_spinGradients(c)if c.neglectSelector or c.locked or c.window.settings.reducedMotion then return end local d=TweenInfo.
new(0.7,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)for e,f in{c.topbarItemGradient,c.topbarItemStrokeGradient}do f.
Rotation=-270 ag.tweenService:Create(f,d,{Rotation=90}):Play()end end local function c(d)d.selectedTab=nil for e,f in d.
tabs do if not f.neglectSelector and not f.locked then f:Select()return end end d:_jumpTo(d.searchPage)end function ae.
_refreshLock(d)local e=d._manualLock or d._enabled==false if d.locked==e or not d.tabPage then return end d.locked=e
local f=d.window d.tabPage.Visible=not e and f.elementsLayout~=nil local g=f._recordingKeybind if e and g and g.tab==d
then g:_stopRecording()end if e and f.selectedTab==d then c(f)elseif not e and not f.selectedTab and not d.
neglectSelector then d:Select()end aj.regroup(f)if f:_interactive()and not(f._searching and f.layout.mode=='top')then d:
_applyVisual(if f.selectedTab==d then'selected'else'unselected',am)end end function ae.Lock(d,e)d._manualLock=true d.
_lockReason=e d:_refreshLock()end function ae.Unlock(d)d._manualLock=false d._lockReason=nil d:_refreshLock()end
function ae.SetEnabled(d,e)d._enabled=e d:_refreshLock()end function ae.IsLocked(d)return d.locked end function ae.
Select(d,e)if d.locked or not d.tabPage then return end if d.window._sia then d.window._sia:tab(table.find(d.window.tabs
,d)or 0)end if d.window._searching then aj.close(d.window,{showTabs=true,jumpTo=false})end d.window.selectedTab=d d.
window:_jumpTo(d.tabPage)local f=e or not d.window:_interactive()if not d.neglectSelector and not f then d:_applyVisual(
'selected',am)end for g,h in d.window.tabs do if h~=d.window.selectedTab then h:Deselect(f)end end if d~=d.window.
rfSettings and d.window.settingsAction and not f then ag.tweenService:Create(d.window.settingsAction.iconLabel,TweenInfo
.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.6}):Play()end end function ae.Deselect(d
,e)if not d.neglectSelector and not e then d:_applyVisual('unselected',am)end end function ae._register(d,e,f,g)table.
insert(d.elements,e)if g then d.window:_siaElement(e,g)end ah(e,#d.elements*10)al.attach(e,f)d.window:_restoreLate(e)if
not d.window.hidden then e:_setShown(true,not d.window.settings.reducedMotion)end return e end function ae.CreateButton(
d,e)return d:_register(ac(ab.Parent.button).new(d,e),e,'button')end function ae.CreateToggle(d,e)return d:_register(ac(
ab.Parent.toggle).new(d,e),e,'toggle')end function ae.CreateSwitch(d,e)return d:CreateToggle(e)end function ae.
CreateSection(d,e)local f=d:_register(ac(ab.Parent.section).new(d,e),e)if d.window._sia then d.window._sia:section(d.
window:_siaTab(d),e and(e.name or e.Name))end return f end function ae.CreateText(d,e)return d:_register(ac(ab.Parent.
text).new(d,e),e)end function ae.CreateDivider(d,e)return d:_register(ac(ab.Parent.divider).new(d,e),e)end function ae.
CreateProgress(d,e)return d:_register(ac(ab.Parent.progress).new(d,e),e)end function ae.CreateConsole(d,e)return d:
_register(ac(ab.Parent.console).new(d,e),e)end function ae.CreateStat(d,e)return d:_register(ac(ab.Parent.stat).new(d,e)
,e)end function ae.CreateSlider(d,e)return d:_register(ac(ab.Parent.slider).new(d,e),e,'slider')end function ae.
CreateDropdown(d,e)return d:_register(ac(ab.Parent.dropdown).new(d,e),e,'dropdown')end function ae.CreateInput(d,e)
return d:_register(ac(ab.Parent.input).new(d,e),e,'input')end function ae.CreateKeybind(d,e)return d:_register(ac(ab.
Parent.keybind).new(d,e),e,'keybind')end function ae.CreateColorPicker(d,e)return d:_register(ac(ab.Parent.colorpicker).
new(d,e),e,'colorpicker')end function ae.CreateGroup(d,e)return d:_register(ac(ab.Parent.group).new(d,e),e)end function
ae.CreateCustom(d,e)return d:_register(ac(ab.Parent.custom).new(d,e),e)end function ae._moveElement(d,e,f)if d.window.
_searching then aj.close(d.window)end local g=table.find(d.elements,e)if not g then return end table.remove(d.elements,g
)f=math.clamp(f,1,#d.elements+1)table.insert(d.elements,f,e)for h,i in d.elements do ah(i,h*10)end d:_refreshVisibility(
)end function ae.Remove(d)local e=d.window if e._searching then aj.close(e,{showTabs=true,jumpTo=e.selectedTab and e.
selectedTab.tabPage})end local f=table.find(e.tabs,d)if f then table.remove(e.tabs,f)end if e.selectedTab==d then c(e)
end al.teardown(e,d.elements)for g,h in d.connections do e:Disconnect(h)end d.connections={}if d.topbarItem then e:
DestroySubtree(d.topbarItem)end if d.tabPage then e:DestroySubtree(d.tabPage)end d.topbarItem=nil d.tabPage=nil d.
elements={}end return ae end)()end,[27]=function()local aa,ab,ac=a(27)local ad return(function(...)local ae={}ae.__index
=ae ae.__type='TabSection'local af,ag,ah,ai,aj=ac(ab.Parent.Parent.utility.locale),ac(ab.Parent.Parent.utility.log),20,6
,3 local function ak(al)for am,b in al.tabs do if not b.neglectSelector then return true end end return#al.tabSections>0
end function ae.new(al,am)am=if typeof(am)=='table'then am else{}local b=setmetatable({window=assert(al,
'Missing argument #1 (Window expected)'),name=am.name or am.Name or'Section',icon=am.icon or am.Icon},ae)if al.layout.
mode~='sidebar'then if not al._warnedTabSection then al._warnedTabSection=true ag.warn
[[Rayfield: Window:CreateSection needs the sidebar layout; it does nothing on the top strip.]]end b.inert=true return b
end b.main=al:Create('Frame',{Name=b.name,Size=UDim2.new(1,-ah*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,BorderSizePixel=0,Visible=false,Parent=al.tabList})b.padding=al:Create('UIPadding',{PaddingTop=
UDim.new(0,if ak(al)then ai else 0),PaddingBottom=UDim.new(0,aj),Parent=b.main})al:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.
HorizontalAlignment.Left,VerticalAlignment=Enum.VerticalAlignment.Top,Parent=b.main})if b.icon then b.iconLabel=al:
Create('ImageLabel',{Image=b.icon,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0,
ImageTransparency=1,Parent=b.main},{ImageColor3='ContentColor'})end b.title=al:Create('TextLabel',{Text=af.t(b.name),
Size=UDim2.fromOffset(0,15),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Bottom,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=b.main},{TextColor3='ContentColor',FontFace='Font'})return b end function ae._setShown(al,am,b
)if not al.main then return end local c=al.window c:_reveal(al.title,{TextTransparency=if am then 0.6 else 1},b)if al.
iconLabel then c:_reveal(al.iconLabel,{ImageTransparency=if am then 0.65 else 1},b)end end function ae._setVisible(al,am
)if al.main then al.main.Visible=am end end function ae.Remove(al)local am=table.find(al.window.tabSections,al)if am
then table.remove(al.window.tabSections,am)end al.window:DestroySubtree(al.main)al.main=nil end return ae end)()end,[28]
=function()local aa,ab,ac=a(28)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai=ac(ae.
variables),ac(ae.functions),ac(ae.locale),{}local function aj(ak:string?):string if type(ak)~='string'or ak==''then
return'?'end local al=utf8.offset(ak,2)local am=if al then string.sub(ak,1,al-1)else ak return string.upper(am)end ai.
states={top={selected={background=0,stroke=0,content=0},hover={background=0.4,stroke=0.3,content=0.3},unselected={
background=0.8,stroke=0.65,content=0.5},locked={background=0.92,stroke=0.85,content=0.75},hidden={background=1,stroke=1,
content=1}},sidebar={selected={background=0.4,stroke=0.5,content=0,shadow=0.8},hover={background=0.7,stroke=0.8,content=
0.3,shadow=1},unselected={background=1,stroke=1,content=0.5,shadow=1},locked={background=1,stroke=1,content=0.75,shadow=
1},hidden={background=1,stroke=1,content=1,shadow=1}}}local function ak(al,am,b)al.topbarItemGradient=al.window:Create(
'UIGradient',{Rotation=90,Parent=am},{Color={'TabBackground',ag.toColorSequence}})al.topbarItemStrokeGradient=al.window:
Create('UIGradient',{Rotation=90,Parent=b},{Color={'TabStroke',ag.toColorSequence}})end local function al(am,b,c)if c
and not am.icon then am.topbarItemInitial=am.window:Create('TextLabel',{Text=aj(am.name),Size=UDim2.fromOffset(b,b),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=b-4,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.
TextYAlignment.Center,Visible=false,TextTransparency=1,Parent=am.topbarItemContainer},{TextColor3='TabColor',FontFace=
'Font'})end if am.icon then am.topbarItemIcon=am.window:Create('ImageLabel',{Image=am.icon,Size=UDim2.fromOffset(b,b),
BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=am.topbarItemContainer},{ImageColor3='TabColor'})
end if am.name then am.topbarItemTitle=am.window:Create('TextLabel',{Text=ah.t(am.name),Size=UDim2.fromOffset(0,16),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.XY,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=am.topbarItemContainer},{TextColor3=
'TabColor',FontFace='Font'})end end local function am(b)b.topbarItem=b.window:Create('Frame',{Name=b.name,Size=UDim2.
fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
BackgroundTransparency=1,Visible=false,LayoutOrder=b.customOrder or 0,Parent=b.window.tabList})b.topbarItemInteract=b.
window:Create('TextButton',{Active=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',
TextTransparency=1,Parent=b.topbarItem})b.window:Create('UICorner',{Parent=b.topbarItem},{CornerRadius=
'PillCornerRadius'})b.topbarItemStroke=b.window:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=
Color3.fromRGB(255,255,255),Transparency=1,Parent=b.topbarItem})ak(b,b.topbarItem,b.topbarItemStroke)b.
topbarItemContainer=b.window:Create('Frame',{Size=UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,BorderSizePixel=0,Parent=b.topbarItem})b.window:Create('UIPadding',{PaddingLeft=UDim.new(0,13),
PaddingRight=UDim.new(0,14),Parent=b.topbarItemContainer})b.topbarItemLayout=b.window:Create('UIListLayout',{Padding=
UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=b.topbarItemContainer})
al(b,16,false)end local function b(c,d)c.topbarItem=c.window:Create('Frame',{Name=c.name,Size=UDim2.new(1,-d.rowInset*2,
0,d.rowHeight),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=1,Visible=false,
LayoutOrder=c.customOrder or 0,Parent=c.window.tabList})c.topbarItemInteract=c.window:Create('TextButton',{Active=false,
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',TextTransparency=1,Parent=c.topbarItem})c.
window:Create('UICorner',{CornerRadius=UDim.new(0,d.rowCornerRadius),Parent=c.topbarItem})c.topbarItemStroke=c.window:
Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=c
.topbarItem})ak(c,c.topbarItem,c.topbarItemStroke)c.topbarItemShadow=c.window:Create('UIShadow',{BlurRadius=UDim.new(0,
20),Color=Color3.fromRGB(255,255,255),Offset=UDim2.new(0,0,0,-15),Spread=UDim2.new(0,10,0,-30),ZIndex=-1,Transparency=1,
Parent=c.topbarItem})c.topbarItemContainer=c.window:Create('Frame',{Size=UDim2.new(1,-d.rowPadding,0,24),Position=UDim2.
new(0,d.rowPadding,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,Parent=c.topbarItem}
)c.topbarItemLayout=c.window:Create('UIListLayout',{Padding=UDim.new(0,d.rowContentSpacing),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.
Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=c.topbarItemContainer})al(c,d.rowIconSize,true)end function ai.build(c,
d)if d.mode=='sidebar'then b(c,d)else am(c)end end function ai.setRowCollapsed(c,d,e)if e.mode~='sidebar'or not c.
topbarItem then return end if c.topbarItemTitle then c.topbarItemTitle.Visible=not d end if c.topbarItemInitial then c.
topbarItemInitial.Visible=d end local f=if d then 0 else e.rowPadding c.topbarItemContainer.Size=UDim2.new(1,-f,0,24)c.
topbarItemContainer.Position=UDim2.new(0,f,0.5,0)c.topbarItemLayout.HorizontalAlignment=if d then Enum.
HorizontalAlignment.Center else Enum.HorizontalAlignment.Left end function ai.applyVisual(c,d,e)local f={[c.topbarItem]=
{BackgroundTransparency=d.background},[c.topbarItemStroke]={Transparency=d.stroke}}if c.topbarItemIcon then f[c.
topbarItemIcon]={ImageTransparency=d.content}end if c.topbarItemTitle then f[c.topbarItemTitle]={TextTransparency=d.
content}end if c.topbarItemInitial then f[c.topbarItemInitial]={TextTransparency=d.content}end if c.topbarItemShadow and
d.shadow then f[c.topbarItemShadow]={Transparency=d.shadow}end for g,h in f do if e then af.tweenService:Create(g,e,h):
Play()else for i,j in h do g[i]=j end end end end return ai end)()end,[29]=function()local aa,ab,ac=a(29)local ad return
(function(...)local ae={}ae.__index=ae ae.__type='Tag'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak=ac(af.
variables),ac(af.functions),ac(af.image),Color3.fromRGB(255,175,15),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)function ae.new(al,am)am=if typeof(am)=='table'then am else{}local b=setmetatable({window=assert(al,
'Missing argument #1 (Window expected)'),text=am.text or am.Text or am.title or am.Title,icon=am.icon or am.Icon,color=
am.color or am.Color or aj},ae)assert(b.icon or(b.text and b.text~=''),'A Tag requires an icon, text, or both.')b.main=b
.window:Create('Frame',{Name='Tag',Size=UDim2.fromOffset(10,24),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=b.
color,BorderSizePixel=0,LayoutOrder=am.order or am.Order or 0,BackgroundTransparency=1,Parent=b.window.tagContainer})b.
window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=b.main})b.window:Create('UIPadding',{PaddingLeft=UDim.new(0,
10),PaddingRight=UDim.new(0,10),Parent=b.main})b.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=b.
main})local c=ah.contrastColor(b.color)b.iconLabel=b.window:Create('ImageLabel',{Name='Icon',Image=b.icon or'',
ImageColor3=c,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Visible=b.icon~=nil,ZIndex=5,ImageTransparency=1,
Parent=b.main})b.title=b.window:Create('TextLabel',{Name='Title',AnchorPoint=Vector2.new(0,0.5),Size=UDim2.fromOffset(10
,15),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text=b.text or'',TextColor3=c,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,RichText=true,Visible=b.text~=nil and b.text~='',LayoutOrder=1,
ZIndex=5,TextTransparency=1,Parent=b.main},{FontFace='Font'})b.window.tagContainer.Visible=true if not b.window.hidden
then b:_setShown(true,ak)end return b end function ae._setShown(al,am,b)local c,d=if am then 0 else 1,if typeof(b)==
'TweenInfo'then b elseif b then ak else nil if d then ag.tweenService:Create(al.main,d,{BackgroundTransparency=c}):Play(
)ag.tweenService:Create(al.iconLabel,d,{ImageTransparency=c}):Play()ag.tweenService:Create(al.title,d,{TextTransparency=
c}):Play()else al.main.BackgroundTransparency=c al.iconLabel.ImageTransparency=c al.title.TextTransparency=c end end
function ae.SetColor(al,am)al.color=am local b=ah.contrastColor(am)ag.tweenService:Create(al.main,ak,{BackgroundColor3=
am}):Play()ag.tweenService:Create(al.iconLabel,ak,{ImageColor3=b}):Play()ag.tweenService:Create(al.title,ak,{TextColor3=
b}):Play()end function ae.SetText(al,am)al.text=am al.title.Text=am or''al.title.Visible=am~=nil and am~=''end function
ae.SetIcon(al,am)al.icon=am ai.assign(al.iconLabel,'Image',am)al.iconLabel.Visible=am~=nil end function ae.Set(al,am)if
am.color or am.Color then al:SetColor(am.color or am.Color)end if am.text or am.Text or am.title or am.Title then al:
SetText(am.text or am.Text or am.title or am.Title)end if am.icon~=nil or am.Icon~=nil then al:SetIcon(am.icon or am.
Icon)end end function ae.Remove(al)al.window:DestroySubtree(al.main)local am=table.find(al.window.tags,al)if am then
table.remove(al.window.tags,am)end if#al.window.tags==0 then al.window.tagContainer.Visible=false end end return ae end
)()end,[30]=function()local aa,ab,ac=a(30)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Text'local af
,ag,ah,ai,aj=ac(ab.Parent.Parent.utility.moveable),ac(ab.Parent.Parent.utility.locale),16,14,0.45 function ae.new(ak,al)
al=if typeof(al)=='table'then al else{}local am=setmetatable({tab=assert(ak,'Missing argument #1 (Tab expected)'),window
=ak.window,name=tostring(al.name or al.Name or''),text=tostring(al.text or al.Text or''),icon=al.icon or al.Icon},ae)am.
main=am.window:Create('Frame',{Size=UDim2.new(1,-20,0,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,Name=if am
.name~=''then am.name else'Text',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=am.tab.
tabPage},{BackgroundTransparency='ElementTransparency'})am.stroke=am.window:StyleElementBody(am.main)am.window:Create(
'UIPadding',{PaddingTop=UDim.new(0,14),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0,
20),Parent=am.main})am.window:Create('UIListLayout',{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=
am.main})am.titleRow=am.window:Create('Frame',{Name='Title',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=1,Parent=am.main})am.window:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.
VerticalAlignment.Top,Parent=am.titleRow})if am.icon then am.iconLabel=am.window:Create('ImageLabel',{Image=am.icon,Size
=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=am.titleRow},{ImageColor3
='ContentColor'})end am.title=am.window:Create('TextLabel',{Text=ag.t(am.name),Size=UDim2.new(1,if am.icon then-22 else
0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,BackgroundTransparency=1,RichText=true,TextSize=ah,
TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,TextTransparency=1,Parent=am.titleRow},{
TextColor3='TitlingColor',FontFace='Font'})am.body=am.window:Create('TextLabel',{Text=ag.t(am.text),Size=UDim2.new(1,0,0
,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,BackgroundTransparency=1,RichText=true,TextSize=ai,TextWrapped=
true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,TextTransparency=1,Parent=am.main},{TextColor3='ContentColor'
,FontFace='Font'})am:_applyPresence()return am end function ae._applyPresence(ak)ak.titleRow.Visible=ak.name~=''or ak.
icon~=nil ak.body.Visible=ak.text~=''end function ae.Set(ak,al)ak.text=tostring(al)ak.window:_bindLocale(ak.body,'Text',
ak.text)ak:_applyPresence()end function ae.SetTitle(ak,al)ak.name=tostring(al)ak.window:_bindLocale(ak.title,'Text',ak.
name)ak:_applyPresence()end function ae._setShown(ak,al,am)if al then ak.window:_revealCommon(ak,am)else ak.window:
_hideCommon(ak,am)end ak.window:_reveal(ak.body,{TextTransparency=if al then aj else 1},am)end af(ae)return ae end)()end
,[31]=function()local aa,ab,ac=a(31)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Toast'local af=ab.
Parent.Parent.utility local ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r=ac(af.variables),ac(af.functions),ac(
af.constants),ac(af.image),ac(af.HapticEngine),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),24,32,18,18,10,28,12,8,140,320,6,UDim2.new(0.5,0,0.5,-180),UDim2.
new(0.5,0,0.5,180),UDim2.new(0.5,0,0.5,0)local function s(t)return math.clamp(#t*0.06+3,3,9)end local function t(u)if
type(u)=='number'then return'rbxassetid://'..tostring(u)end return u end function ae.new(u,v,w)v=if typeof(v)=='table'
then v else{}local x=setmetatable({window=assert(u,'Missing argument #1 (Window expected)'),title=v.title or v.Title or
'',subtitle=v.subtitle or v.Subtitle,icon=v.icon or v.Icon,avatar=v.avatar or v.Avatar,minWidth=v.minWidth or v.MinWidth
,subtitleAbove=v.subtitleAbove or v.SubtitleAbove or false,position=v.position or'Top',_hovered=false,_dismissed=false},
ae)x.duration=v.duration or v.Duration or s(x.title..(x.subtitle or''))local y=x.avatar~=nil and x.avatar~=0 local z=y
or(x.icon~=nil and x.icon~=0 and x.icon~='')x._iconImage=if y then aj.avatar(x.avatar,function(A)if x.iconLabel and not
x._dismissed and x.main.Parent then aj.assign(x.iconLabel,'Image',A)end end)elseif z then t(x.icon)else nil x._iconSize=
if y then f else e x._leftPad=if y then i else g x._rightPad=if y then j else h x._minWidth=math.clamp(x.minWidth or 0,m
,n)local A=x.subtitle~=nil and x.subtitle~=''x.main=x.window:Create('Frame',{Name='Toast',BackgroundTransparency=1,Size=
UDim2.new(0,0,0,0),BorderSizePixel=0,ZIndex=ai.zIndex.toast,Parent=w or x.window.toasts})x.window:Create('UIPadding',{
PaddingTop=UDim.new(0,l),Parent=x.main})x.body=x.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),
Size=UDim2.new(1,0,1,0),Position=if x.position=='Bottom'then q else p,AnchorPoint=Vector2.new(0.5,0.5),Active=true,
BorderSizePixel=0,ZIndex=ai.zIndex.toast,BackgroundTransparency=1,Parent=x.main})x.window:Create('UIGradient',{Rotation=
270,Offset=Vector2.new(0,-0.1),Parent=x.body},{Color={'WindowColor',ah.toColorSequence}})x.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=x.body})x.stroke=x.window:Create('UIStroke',{Transparency=1,Parent=x.body},{Color=
'SurfaceStroke'})x.shadow=x.window:CreateGlow(x.body,'ShadowColor',20,1)x.window:Create('UIPadding',{PaddingLeft=UDim.
new(0,x._leftPad),PaddingRight=UDim.new(0,x._rightPad),Parent=x.body})x.window:Create('UIListLayout',{FillDirection=Enum
.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.
Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,k),Parent=x.body})if z then x.iconLabel=x.window:Create(
'ImageLabel',{Image=x._iconImage,Size=UDim2.fromOffset(x._iconSize,x._iconSize),BackgroundColor3=Color3.fromRGB(255,255,
255),BorderSizePixel=0,LayoutOrder=1,ZIndex=ai.zIndex.toastContent,BackgroundTransparency=1,ImageTransparency=1,Parent=x
.body},if y then nil else{ImageColor3='ContentColor'})x.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=x.
iconLabel})end x.container=x.window:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,A and 32
or 16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=2,ZIndex=ai.zIndex.toastContent,Parent=x.body})x.window:
Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1),Parent=x.container})x.titleLabel=x.window:Create('TextLabel',
{Text=x.title,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=if x.subtitleAbove then 2 else 1,ZIndex=ai.zIndex.toastContent,
TextTransparency=1,Parent=x.container},{TextColor3='ContentColor',FontFace='TitleFont'})if A then x.subtitleLabel=x.
window:Create('TextLabel',{Text=x.subtitle,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,14),
BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=if x.subtitleAbove then 1 else
2,ZIndex=ai.zIndex.toastContent,TextTransparency=1,Parent=x.container},{TextColor3='ContentColor',FontFace='Font'})end x
.window._toastCount=(x.window._toastCount or 0)+1 x.main.LayoutOrder=-x.window._toastCount local B=x.window._liveToasts
if not B then B={}x.window._liveToasts=B end local C=B[x.main.Parent]if not C then C={}B[x.main.Parent]=C end x._live=C
table.insert(C,x)while#C>o do local D=table.remove(C,1)if D and D~=x then task.spawn(D._dismiss,D)end end x._connections
={x.window:Connect(x.body.MouseEnter,function()x._hovered=true end),x.window:Connect(x.body.MouseLeave,function()x.
_hovered=false end),x.window:Connect(x.body.InputBegan,function(D)if D.UserInputType==Enum.UserInputType.MouseButton1 or
D.UserInputType==Enum.UserInputType.Touch then x:_dismiss()end end)}task.spawn(function()x:_show()end)return x end
function ae._measure(u)local v,w=ah.textWidth(u.window.theme.TitleFont,16,u.title),if u.subtitleLabel then ah.textWidth(
u.window.theme.Font,14,u.subtitle)else 0 local x,y=math.max(v,w),if u.iconLabel then u._leftPad+u._iconSize+k else u.
_leftPad local z=math.clamp(y+x+u._rightPad,u._minWidth,n)if y+x+u._rightPad>n then local A=n-y-u._rightPad for B,C in{u
.titleLabel,u.subtitleLabel}do if C then C.AutomaticSize=Enum.AutomaticSize.None C.TextTruncate=Enum.TextTruncate.AtEnd
C.Size=UDim2.fromOffset(A,C.Size.Y.Offset)end end end local A=if u.subtitleLabel then 31 else 16 local B=math.max(A,if u
.iconLabel then u._iconSize else 0)+18 return z,B end function ae._show(u)if not u.main.Parent then return end ak.
notify()local v,w=u:_measure()if u._dismissed or not u.main.Parent then return end u.main.Size=UDim2.new(0,v,0,0)ag.
tweenService:Create(u.main,am,{Size=UDim2.new(0,v,0,w+l)}):Play()ag.tweenService:Create(u.body,al,{Position=r}):Play()ag
.tweenService:Create(u.body,b,{BackgroundTransparency=0}):Play()ag.tweenService:Create(u.stroke,b,{Transparency=0.9}):
Play()ag.tweenService:Create(u.shadow,c,{Transparency=0.6}):Play()ag.tweenService:Create(u.titleLabel,c,{
TextTransparency=0}):Play()task.wait(0.05)if u._dismissed or not u.main.Parent then return end if u.iconLabel then ag.
tweenService:Create(u.iconLabel,c,{BackgroundTransparency=0.95}):Play()ag.tweenService:Create(u.iconLabel,c,{
ImageTransparency=0}):Play()end task.wait(0.05)if u._dismissed or not u.main.Parent then return end if u.subtitleLabel
then ag.tweenService:Create(u.subtitleLabel,c,{TextTransparency=0.5}):Play()end local x=0 while x<u.duration and not u.
_dismissed and u.main.Parent do local y=task.wait()if not u._hovered then x+=y end end u:_dismiss()end function ae.
_dismiss(u)if u._dismissed then return end u._dismissed=true local v=u._live local w=v and table.find(v,u)if v and w
then table.remove(v,w)end if not u.main.Parent then return end ag.tweenService:Create(u.body,b,{BackgroundTransparency=1
}):Play()ag.tweenService:Create(u.stroke,b,{Transparency=1}):Play()ag.tweenService:Create(u.shadow,c,{Transparency=1}):
Play()ag.tweenService:Create(u.titleLabel,c,{TextTransparency=1}):Play()if u.subtitleLabel then ag.tweenService:Create(u
.subtitleLabel,c,{TextTransparency=1}):Play()end if u.iconLabel then ag.tweenService:Create(u.iconLabel,c,{
ImageTransparency=1,BackgroundTransparency=1}):Play()end ag.tweenService:Create(u.body,d,{Size=UDim2.new(1,-60,1,0)}):
Play()local x=ag.tweenService:Create(u.main,d,{Size=UDim2.new(0,u.main.Size.X.Offset,0,0)})x:Play()x.Completed:Wait()if
not u.main.Parent then return end for y,z in u._connections do u.window:Disconnect(z)end u.window:DestroySubtree(u.main)
end return ae end)()end,[32]=function()local aa,ab,ac=a(32)local ad return(function(...)local ae={}ae.__index=ae ae.
__type='Toggle'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am=ac(af.valueEvents),ac(af.variables),ac(af.
functions),ac(af.moveable),ac(af.lockable),ac(af.locale),ac(af.HapticEngine)function ae.new(b,c)c=if typeof(c)=='table'
then c else{}local d=setmetatable({tab=assert(b,'Missing argument #1 (Tab expected)'),window=b.window,name=c.name or c.
Name or'Switch',icon=c.icon or c.Icon,description=c.description or c.Description,forgetState=c.forgetState or c.
ForgetState or b.forgetState,compact=b.compact or false,flag=c.flag or c.Flag or(not(c.forgetState or c.ForgetState or b
.forgetState)and ai.deriveFlagFromName(c.name or c.Name or'Switch')or nil),callback=c.callback or c.Callback or function
()end,value=if(c.value or c.Value)~=nil then(c.value or c.Value)else false},ae)d.window:_registerControl(d)if d.compact
then d:_buildCompact()else d:_buildFull()end if d.description and not d.compact then d.descriptor=ac(ab.Parent.
descriptor).new(d.tab,{description=d.description})end return d end function ae._buildSwitch(b,c)local d=b.window b.
functionContainer=d:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromOffset(50,21),BackgroundTransparency=1,Parent=c},{
BackgroundColor3='ToggleTrack'})d:Create('UICorner',{CornerRadius=UDim.new(0,15),Parent=b.functionContainer})b.
containerStroke=d:Create('UIStroke',{Transparency=1,Parent=b.functionContainer},{Color='SurfaceStroke'})b.indicator=d:
Create('Frame',{BorderSizePixel=0,Size=UDim2.fromOffset(25,17),Position=b.value and UDim2.new(1,-28,0.5,0)or UDim2.new(1
,-47,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=b.value and b.window.theme.AccentColor or b.window.theme.
ToggleKnobOff,BackgroundTransparency=1,Parent=b.functionContainer})d:Create('UICorner',{CornerRadius=UDim.new(1,0),
Parent=b.indicator})b.indicatorStroke=d:Create('UIStroke',{Color=b.value and b.window.theme.AccentStroke or Color3.
fromRGB(255,255,255),Transparency=1,Parent=b.indicator})b.indicatorGlow=d:CreateGlow(b.indicator,'AccentColor',20,1)b.
overlay=d:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),AnchorPoint=Vector2.
new(0,0),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=b.functionContainer},{Visible=
'DarkToggleOverlay'})d:Create('UICorner',{CornerRadius=UDim.new(0,15),Parent=b.overlay})b.overlayGradient=d:Create(
'UIGradient',{Rotation=90,Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(30,30,30)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(30,30,30))},Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(1,0.35)},Parent=b.overlay})return b.functionContainer end function ae._performToggle(b)am.
click()b.value=not b.value b:_animateIndicator()b.window:_siaUsed(b,if b.value then'on'else'off',b.value)ag.changed(b)b.
window:_runGuarded(b,b.callback,b.value)b.window:_persist(b)end function ae._buildFull(b)local c=b.window b.main=c:
Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=b.name,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,Parent=b.tab.tabPage},{BackgroundTransparency='ElementTransparency'})b.stroke=c:
StyleElementBody(b.main)b.hoverOverlay=c:CreateHoverOverlay(b.main)b.container=c:Create('Frame',{BorderSizePixel=0,
Parent=b.main,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1})b.containerLayout=c:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.
Left,Parent=b.container})if b.icon then b.iconLabel=c:Create('ImageLabel',{Image=b.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=b.container},{ImageColor3='ContentColor'})end b.
title=c:Create('TextLabel',{Text=al.t(b.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=b.container},{TextColor3='ContentColor',FontFace='Font'})b.interact=c:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),BorderSizePixel=0,Position=UDim2.fromScale(1,0.5),AnchorPoint=Vector2.
new(1,0.5),TextTransparency=1,ZIndex=10,Parent=b.main})b:_buildSwitch(b.main)b.functionContainer.Position=UDim2.new(1,-
15,0,20)b.functionContainer.AnchorPoint=Vector2.new(1,0.5)b.window:_wireElementHover(b)b.window:ConnectFor(b,b.interact.
MouseButton1Click,function()ah.tweenService:Create(b.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=1}):Play()ah.tweenService:Create(b.main,TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,41)}):Play()b:_performToggle()task.wait(0.11)ah.
tweenService:Create(b.main,TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-
20,0,41)}):Play()ah.tweenService:Create(b.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
Transparency=b.window.theme.ElementStrokeTransparency}):Play()end)end function ae._buildCompact(b)local c=b.window b.
main,b.stroke,b.interact=c:_buildCompactRow(b.tab,b.name,10)b.hoverOverlay=b.interact c:Create('UIPadding',{PaddingLeft=
UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=b.interact})c:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,Padding=UDim
.new(0,10),Parent=b.interact})b.container=c:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,
16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0,Parent=b.interact})c:Create('UIFlexItem',{FlexMode=Enum.
UIFlexMode.Shrink,Parent=b.container})c:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,Parent=b.
container})if b.icon then b.iconLabel=c:Create('ImageLabel',{Image=b.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0
,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,Parent=b.container},{ImageColor3='ContentColor'})end b.title
=c:Create('TextLabel',{Text=al.t(b.name),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=
0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=1,TextTransparency=1,Parent=b.container},{TextColor3='ContentColor',FontFace='Font'})c:Create('UIFlexItem',{
FlexMode=Enum.UIFlexMode.Shrink,Parent=b.title})b:_buildSwitch(b.interact)b.functionContainer.LayoutOrder=1 b.window:
_wireElementHover(b)b.window:ConnectFor(b,b.interact.MouseButton1Click,function()ah.tweenService:Create(b.stroke,
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()b:_performToggle()task.wait(
0.11)ah.tweenService:Create(b.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=b
.window.theme.ElementStrokeTransparency}):Play()end)end function ae._animateIndicator(b)local c=TweenInfo.new(0.6,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out)if b.indicatorGlow then ah.tweenService:Create(b.indicatorGlow,c,{
Transparency=b.value and b.window.theme.AccentGlow or 1}):Play()end if b.value then ah.tweenService:Create(b.indicator,c
,{Position=UDim2.new(1,-28,0.5,0),BackgroundColor3=b.window.theme.AccentColor,BackgroundTransparency=0}):Play()ah.
tweenService:Create(b.indicatorStroke,c,{Color=b.window.theme.AccentStroke,Transparency=0}):Play()else ah.tweenService:
Create(b.indicator,c,{Position=UDim2.new(1,-47,0.5,0),BackgroundColor3=b.window.theme.ToggleKnobOff,
BackgroundTransparency=b.window.theme.ToggleKnobOffTransparency}):Play()ah.tweenService:Create(b.indicatorStroke,c,{
Color=Color3.fromRGB(255,255,255),Transparency=0.7}):Play()end end local b,c=TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out,0,false,
0.35)function ae._setShown(d,e,f)local g=d.window if e then g:_revealCommon(d,f)g:_reveal(d.indicator,{BackgroundColor3=
d.value and g.theme.AccentColor or g.theme.ToggleKnobOff,BackgroundTransparency=d.value and 0 or g.theme.
ToggleKnobOffTransparency},f,b)g:_reveal(d.indicatorStroke,{Color=d.value and g.theme.AccentStroke or Color3.fromRGB(255
,255,255),Transparency=d.value and 0 or 0.7},f,b)g:_reveal(d.indicatorGlow,{Transparency=d.value and g.theme.AccentGlow
or 1},f,c)g:_reveal(d.overlay,{BackgroundTransparency=0},f,b)g:_reveal(d.containerStroke,{Transparency=0.85},f,b)g:
_reveal(d.functionContainer,{BackgroundTransparency=g.theme.ToggleTrackTransparency},f,b)else g:_hideCommon(d,f)g:
_reveal(d.indicator,{BackgroundTransparency=1},f,b)g:_reveal(d.indicatorStroke,{Transparency=1},f,b)g:_reveal(d.
indicatorGlow,{Transparency=1},f,c)g:_reveal(d.overlay,{BackgroundTransparency=1},f,b)g:_reveal(d.containerStroke,{
Transparency=1},f,b)g:_reveal(d.functionContainer,{BackgroundTransparency=1},f,b)end end function ae._refreshTheme(d)
local e,f,g=d.window.theme,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),ah.tweenService g:Create(d
.functionContainer,f,{BackgroundTransparency=e.ToggleTrackTransparency}):Play()g:Create(d.indicator,f,{BackgroundColor3=
d.value and e.AccentColor or e.ToggleKnobOff,BackgroundTransparency=d.value and 0 or e.ToggleKnobOffTransparency}):Play(
)g:Create(d.indicatorStroke,f,{Color=d.value and e.AccentStroke or Color3.fromRGB(255,255,255)}):Play()if d.
indicatorGlow then g:Create(d.indicatorGlow,f,{Transparency=d.value and e.AccentGlow or 1}):Play()end end function ae.
_minWidth(d)local e=90 if d.icon then e+=21 end e+=ai.textWidth(d.window.theme.Font,16,al.resolve(d.name))return e end
aj(ae)ak(ae)function ae.Set(d,e,f)local g=d.value~=e d.value=e if g then d:_animateIndicator()end ag.changed(d,f)if not
f then d.window:_runGuarded(d,d.callback,d.value)d.window:_persist(d)end end return ae end)()end,[33]=function()local aa
,ab,ac=a(33)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i
,j,k,l=ac(ae.image),ac(ae.functions),ac(ae.persistence),ac(ae.path),ac(ae.pointer),ac(ae.valueEvents),ac(ae.constants),
ac(ae.locale),ac(ae.log),ac(ae.HapticEngine),ac(ae.windowSizing),ac(ae.layouts),ac(ab.Parent.chrome),ac(ab.Parent.search
),ac(ab.Parent.scriptSearch),ac(ab.Parent.sidebar),ac(ae.variables),ab.Parent.Parent.themes,{}l.__index=l local m,n,o,p,
q=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),UDim2.fromOffset(185,50),UDim2.fromOffset(50,
50),UDim2.new(0.5,0,0,20),UDim2.new(0.5,0,0,12)local r,s,t,u,v,w,x,y,z=UDim2.new(0.5,0,0,p.Y.Offset+n.Y.Offset+12),
TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),320,41,0.55,0.55,0.04,8,2 local function A(B):UDim2
local C=j.workspace.CurrentCamera return d.fit(C and C.ViewportSize,B)end local B,C={'TopLeftRadius','TopRightRadius',
'BottomLeftRadius','BottomRightRadius'},(function()return(pcall(function()local B=Instance.new'UICorner'B.TopLeftRadius=
UDim.new(0,1)B:Destroy()end))end)()local function D(E)return if E then e.sidebar else e.top end local E={WindowColor=
true,ElementGradient=true,ElementStrokeGradient=true,TabBackground=true,TabStroke=true,SliderProgress=true}
local function F(G,H)if E[G]and typeof(H)=='Color3'then return ColorSequence.new(H)end return H end local function G(H)
return if typeof(H)=='ColorSequence'then H.Keypoints[1].Value else H end local function H(I,J)local K=I._toastsTop if
not K then return end local L=if I._collapsedShown then r else q if not J or I.settings.reducedMotion or K.Position==L
then K.Position=L return end j.tweenService:Create(K,s,{Position=L}):Play()end local function I(J,K)local L=0.299*J.R+
0.587*J.G+0.114*J.B local M=if L>0.5 then Color3.new(0,0,0)else Color3.new(1,1,1)return J:Lerp(M,K)end local function J(
K,L)if L.ElementGradient then local M=G(K.ElementGradient)if L.ElementStroke==nil then K.ElementStroke=I(M,0.28)end if L
.ElementStrokeGradient==nil then K.ElementStrokeGradient=ColorSequence.new(I(M,0.4))end if L.ElementStrokeHover==nil
then K.ElementStrokeHover=I(M,0.52)end end if L.TabBackground and L.TabStroke==nil then K.TabStroke=ColorSequence.new(I(
G(K.TabBackground),0.4))end end local function K(L)if typeof(L)=='table'then return L elseif typeof(L)=='string'then
local M=k:FindFirstChild(string.lower(L))if M then return ac(M)end b.warn("Rayfield: unknown theme '"..L..
"', using default")elseif L~=nil then b.warn
[[Rayfield: invalid theme (expected a built-in name or a theme table), using default]]end return ac(k.default)end
local function L(M)local N,O=table.clone(ac(k.default)),K(M)for P,Q in O do N[P]=F(P,Q)end if typeof(M)=='table'then J(N
,O)end local P=if typeof(M)=='table'then M else nil if not(P and(P.Font or P.font))then N.Font=j.brandFont(Enum.
FontWeight.Medium)end if not(P and(P.TitleFont or P.titleFont))then N.TitleFont=j.brandFont(Enum.FontWeight.SemiBold)end
return N end function l.new(M)M=if typeof(M)=='table'then M else{}if M.translations or M.Translations then am.register(M
.translations or M.Translations)end if M.translator or M.Translator then am.translator=M.translator or M.Translator end
am.setActive(M.locale or M.Locale or am.detect())local N=M.fallbackFont or M.FallbackFont if N then j.setFallbackFont(N)
end local O=D(M.sidebarLayout or M.SidebarLayout)local P=setmetatable({name=M.name or M.Name or'Rayfield Window',
subheading=M.subtitle or M.Subtitle,layout=O,size=A(O.mode),instances={},connections={},icon=M.icon or M.Icon,showName=M
.showName or M.ShowName or'Rayfield',showIcon=M.showIcon or M.ShowIcon or al.icons.rayfield,showIconOnly=M.showIconOnly
or M.ShowIconOnly or false,profileText=M.profile or M.Profile,themeProperties={},localeProperties={},tabs={},tabSections
={},tags={},selectedTab=nil,theme=L(M.theme or M.Theme),controls={},configuration=(function()local P=M.configuration or
M.Configuration if not P then return{}end return{autoSave=P.autoSave or P.AutoSave,autoLoad=P.autoLoad or P.AutoLoad,
fileName=P.fileName or P.FileName,customFolder=P.customFolder or P.CustomFolder}end)()},l)P.Flags=setmetatable({},{
__index=function(Q,R)local S=P.controls[R]return S and S.value end,__newindex=function(Q,R,S)local T=P.controls[R]if not
T then b.warn("Rayfield: no flag '"..tostring(R).."' to set")return end T:Set(S)end,__iter=function()local Q return
function()local R Q,R=next(P.controls,Q)if Q then return Q,R.value end return nil end end})P.settings={toggleKeybind=
Enum.KeyCode.K,mouseOverride=true,reducedMotion=false,keepOnScreen=true,welcomeToast=true,haptics=true,showProfile=true,
usageAnalytics=true}P.screenGui=P:Create('ScreenGui',{Name=j.httpService:GenerateGUID(false),IgnoreGuiInset=true,
ResetOnSpawn=false,Enabled=true,DisplayOrder=al.displayOrder.window,ZIndexBehavior=Enum.ZIndexBehavior.Global,Parent=j.
guiContainer})P.main=P:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Name=P.name,ZIndex=1,AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.fromOffset((P.size.X.Offset-50),0),
BackgroundTransparency=1,Visible=false,Parent=P.screenGui})P.drag=ac(ab.Parent.drag).new(P)P.windowCorner=P:Create(
'UICorner',{Parent=P.main},{CornerRadius='CornerRoundness'})P.windowStroke=P:Create('UIStroke',{Transparency=1,Parent=P.
main},{Color='SurfaceStroke'})P.windowGradient=P:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=P.
main},{Color={'WindowColor',ag.toColorSequence}})P.bottomFade=P:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,
255),BorderSizePixel=0,AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,1),Size=P.layout.fadeSize,ZIndex=al.
zIndex.bottomFade,BackgroundTransparency=1,Parent=P.main})P.bottomFadeCorner=P:_roundCorners(P.bottomFade,P.layout.
fadeCorners)P.bottomFadeGradient=P:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,0.2),Transparency=P.layout.
fadeTransparency,Parent=P.bottomFade},{Color={'WindowColor',function(Q)return ColorSequence.new(ag.toColorSequence(Q).
Keypoints[1].Value)end}})P.topbar=P:Create('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,P.layout.topbarHeight)
,Active=true,Parent=P.main})P.topContainer=P:Create('Frame',{Size=UDim2.new(0,300,0,24),Position=UDim2.new(0,25,0.5,0),
AutomaticSize=Enum.AutomaticSize.Y,AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,Parent=P.topbar})P.
topContainerLayout=P:Create('UIListLayout',{Padding=UDim.new(0,8),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=P.topContainer})P.titleContainer=P:Create('Frame',{Size=UDim2.fromOffset(50,24),Position=
UDim2.new(0,25,0.5,0),AutomaticSize=Enum.AutomaticSize.XY,AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
LayoutOrder=1,Parent=P.topContainer})P.titleContainerLayout=P:Create('UIListLayout',{Padding=UDim.new(0,3),FillDirection
=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent
=P.titleContainer})if P.name then P.title=P:Create('TextLabel',{Text=am.t(P.name),FontFace=j.brandFont(Enum.FontWeight.
Medium),Size=UDim2.fromOffset(50,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=20,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,TextTransparency=1,Parent=P.titleContainer},{FontFace='Font',
TextColor3='TitlingColor'})end if P.icon then P.topbarIcon=P:Create('ImageLabel',{Image=P.icon,BackgroundTransparency=1,
Size=UDim2.fromOffset(32,32),ImageTransparency=1,Parent=P.topContainer},{ImageColor3='TitlingColor'})end if P.subheading
then P.subtitle=P:Create('TextLabel',{Text=am.t(P.subheading),Size=UDim2.fromOffset(50,12),AutomaticSize=Enum.
AutomaticSize.X,BackgroundTransparency=1,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
TextTransparency=1,Parent=P.titleContainer},{TextColor3='TitlingColor',FontFace='Font'})end local Q=string.lower(M.
tagAlignment or M.TagAlignment or'right')=='left'P.tagContainer=P:Create('Frame',{AnchorPoint=Vector2.new(if Q then 0
else 1,0.5),Position=UDim2.new(0,25,0.5,0),Size=UDim2.fromOffset(0,24),AutomaticSize=Enum.AutomaticSize.XY,
BackgroundTransparency=1,LayoutOrder=2,Visible=false,Parent=if Q then P.topContainer else P.topbar})P.tagContainerLayout
=P:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=P.tagContainer})P.windowShadow=P:CreateGlow(P.main,
'ShadowColor',20,1)P.elements=P:Create('Frame',{Size=UDim2.new(1,0,1,-P.layout.chromeHeight),Position=UDim2.fromScale(1,
1),AnchorPoint=Vector2.new(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=1,
ClipsDescendants=true,Parent=P.main})if P.layout.mode=='sidebar'then P.elementsCorner=P:_roundCorners(P.elements,P.
layout.cardCorners)P.elementsStroke=P:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1,
Parent=P.elements},{Color='SurfaceStroke'})P:Create('UIGradient',{Rotation=P.layout.cardStrokeRotation,Transparency=P.
layout.cardStrokeTransparency,Parent=P.elementsStroke})end P.elementsLayout=P:Create('UIPageLayout',{Animated=true,
Padding=UDim.new(0,0),FillDirection=P.layout.pageDirection,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,ScrollWheelInputEnabled=false,
GamepadInputEnabled=false,TouchInputEnabled=false,EasingStyle=Enum.EasingStyle.Exponential,TweenTime=0.4,Parent=P.
elements})if P.layout.mode=='sidebar'then i.build(P,P.layout)i.applyWidth(P,e.railWidthFor(P.layout,P.size.X.Offset))
else P.tabList=P:Create('ScrollingFrame',{Name='Tabs',Active=true,Size=UDim2.new(1,0,0,P.layout.tabStripHeight),Position
=UDim2.new(0.5,0,0,P.layout.tabStripTop),AnchorPoint=Vector2.new(0.5,0),BackgroundTransparency=1,AutomaticCanvasSize=
Enum.AutomaticSize.X,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollBarImageTransparency=1,ScrollingDirection=
Enum.ScrollingDirection.X,Parent=P.main})P.tabListLayout=P:Create('UIListLayout',{Padding=UDim.new(0,7),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=P.tabList})P:Create('UIPadding',{PaddingLeft=UDim.
new(0,22),PaddingRight=UDim.new(0,10),Parent=P.tabList})end P.actionContainer=P:Create('Frame',{AnchorPoint=Vector2.new(
1,0.5),AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,24),Position=UDim2.new(1,-20,0.5,0),
BackgroundTransparency=1,Parent=P.topbar})P.actionsListLayout=P:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Parent=P.actionContainer})if not Q then local function R(
)P.tagContainer.Position=UDim2.new(1,-32-P.actionContainer.AbsoluteSize.X,0.5,0)end P:Connect(P.actionContainer:
GetPropertyChangedSignal'AbsoluteSize',R)R()end P.rfSettings=P:CreateTab{name='Rayfield Settings',customOrder=1000,
neglectSelector=true,forgetState=true}ac(ab.Parent.action).new(P,{name='Close',icon=al.icons.close,order=1,callback=
function()P:ToggleHide()end})P.minimiseAction=ac(ab.Parent.action).new(P,{name='Minimise',icon=al.icons.minimise,order=2
,callback=function()P:ToggleMinimise()end})P.settingsAction=ac(ab.Parent.action).new(P,{name='Settings',icon=al.icons.
settings,order=3,linkedTab=P.rfSettings,callback=function()P.rfSettings:Select()end})g.build(P)P:_applyRailWidth()P.
unloaded=false P.minimised=false P.hidden=true P.animating=false P._revealing=false P.hasShownOnce=false P.
_collapsedShown=false P:LoadSettings()if P.layout.mode=='sidebar'then i.reflowProfile(P)i.setSubtitle(P,P.profileText)
end c.setContainer(P.screenGui)c.setEnabled(P.settings.haptics)P:_siaStart(M)h.start(P,M)f.buildCollapsedFace(P)P:
_bindKeybind()P:_bindMouseOverride()P:_bindTopbarDrag()P:_watchViewport()P:_buildSettingsUI()return P end function l.
_syncLiveAnimation(M)if M.settings.reducedMotion or not M.theme.LiveAnimation then M._liveAnimating=false if M.
_liveTween then M._liveTween:Cancel()end return end if M._liveAnimating then return end M._liveAnimating=true M.
_liveGeneration=(M._liveGeneration or 0)+1 local N=M._liveGeneration task.spawn(function()local O,P=true,TweenInfo.new(
10,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)while M._liveGeneration==N and M._liveAnimating and not M.unloaded do
local Q=j.tweenService:Create(M.windowGradient,P,{Offset=Vector2.new(if O then 0.4 else-0.2,0),Rotation=(if O then 220
else 280)})M._liveTween=Q Q:Play()Q.Completed:Wait()O=not O end if M._liveGeneration==N then M._liveAnimating=false M.
_liveTween=nil end end)end function l.ChangeTheme(M,N)local O=if typeof(N)=='table'then N else L(N)for P,Q in O do M.
theme[P]=F(P,Q)end if typeof(N)=='table'then J(M.theme,O)end for P,Q in M.themeProperties do for R,S in Q do local T=if
typeof(S)=='table'then S[2](M.theme[S[1] ])else M.theme[S]if typeof(T)=='Color3'or typeof(T)=='number'then j.
tweenService:Create(P,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{[R]=T}):Play()else P[R]=T end
end end if M.hidden then M._themeRefreshPending=true else M:_refreshElementThemes()end M:_syncLiveAnimation()end
function l._refreshElementThemes(M)for N,O in M.tabs do for P,Q in O.elements do if Q._refreshTheme then Q:
_refreshTheme()end end end end function l.CreateTab(M,N)assert(not M.unloaded,
'Cannot create a tab on an unloaded window.')local O=ac(ab.Parent.tab).new(M,N)table.insert(M.tabs,O)if M._sia then M.
_sia:tabName(#M.tabs,O.name)end if not O.neglectSelector then local P=true for Q,R in M.tabs do if R~=O and not R.
neglectSelector and not R.locked then P=false break end end if P and not O.locked then O:Select(true)end if not M.hidden
and not M.minimised then O.topbarItem.Visible=true O:_applyVisual(if M.selectedTab==O then'selected'else'unselected',
TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))end end return O end function l.CreateSection(M,N)
assert(not M.unloaded,'Cannot create a section on an unloaded window.')local O=ac(ab.Parent.tabSection).new(M,N)table.
insert(M.tabSections,O)if not O.inert and not M.hidden and not M.minimised then O:_setVisible(true)O:_setShown(true,
TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))end return O end function l._setTabSectionsShown(M,N,
O)for P,Q in M.tabSections do Q:_setShown(N,O)end end function l._setTabSectionsVisible(M,N)for O,P in M.tabSections do
P:_setVisible(N)end end function l.CreateTag(M,N)assert(not M.unloaded,'Cannot create a tag on an unloaded window.')
local O=ac(ab.Parent.tag).new(M,N)table.insert(M.tags,O)return O end function l._siaStart(M,N)if not M.settings.
usageAnalytics or j.runService:IsStudio()then return end local O=false pcall(function()O=getgenv().RAYFIELD_ANALYTICS==
false end)if O then return end local P,Q=pcall(function()local P=N and(N.theme or N.Theme)return ac(ab.Parent.Parent.
utility.sia).new{token=al.siaToken,lib='gen2',libVersion=al.version,subtitle=N and(N.subtitle or N.Subtitle),theme=if
typeof(P)=='string'then P elseif P~=nil then'custom'else'default',script={name=N and(N.name or N.Name),id=N and N.
scriptId,token=N and N.scriptToken}}end)if P then M._sia=Q Q:window'open'end end local M={[true]=1,[false]=0}function l.
_siaTab(N,O)if O==N.rfSettings then return 0 end return table.find(N.tabs,O)or 0 end function l._siaElement(N,O,P)if not
N._sia then return end O._sia=N._sia:element(P,O.name,N:_siaTab(O.tab))O._siaKind=P if O.description then N._sia:
describe(O._sia,O.description)end N:_siaState(O)end function l._siaUsed(N,O,P,Q)if not N._sia or not O._sia then return
end if type(Q)=='boolean'then Q=M[Q]end N._sia:used(O._sia,P,Q)end function l._registerControl(N,O)if not O.flag or O.
flag==''or O.forgetState then return end local P=O.flag if N.controls[P]then local Q=2 while N.controls[P..Q]do Q+=1 end
P=P..Q b.warn("Rayfield: duplicate config flag '"..O.flag.."', saving this one as '"..P..
"'. Set a unique flag to keep it stable across sessions.")end O.flag=P N.controls[P]=O return P end function l.
_restoreLate(N,O)if not N._loadedConfig or not O.flag or O.forgetState then return end local P=N._loading N._loading=
true ah.applyTo(O,N._loadedConfig[O.flag])N._loading=P end function l._siaState(N,O)if not N._sia or not O._sia then
return end local P,Q=(O._siaKind)if P=='toggle'then Q=if O.value then 1 else 0 elseif P=='slider'and O.range then local
R=O.range[2]-O.range[1]Q=if R>0 then(O.value-O.range[1])/R else 0 end if Q then N._sia:state(O._sia,Q)end end function l
._persist(N,O)N:_siaState(O)if O.flag and not O.forgetState and N.configuration.autoSave and not N._loading then task.
spawn(N._autoSave,N)end end function l._autoSave(N)if ah.unread(N)then N._savePending=true return true end return N:
Save()end function l._unregisterControl(N,O)if O.flag and N.controls[O.flag]==O then N.controls[O.flag]=nil end end
function l._keybindUsing(N,O,P)if typeof(O)~='EnumItem'or O==Enum.KeyCode.Unknown then return nil end for Q,R in N.tabs
do for S,T in R.elements do if T~=P and T.__type=='Keybind'and T.value==O then return T end end end return nil end
function l.Notify(N,O)if N.unloaded then return end if not N.notifications then N.notifications=N:Create('Frame',{Name=
'Notifications',Size=UDim2.new(0,300,0,800),Position=UDim2.new(1,-20,1,-20),AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,Parent=N.screenGui})N:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=N.notifications})end return ac(ab.Parent.notification).new(N,O)end
function l.Toast(N,O)if N.unloaded then return end O=if typeof(O)=='table'then O else{}local P=O.position or O.Position
or'Top'local Q=typeof(P)~='string'or P:lower()~='bottom'O.position=if Q then'Top'else'Bottom'local R=if Q then
'_toastsTop'else'_toastsBottom'local S=N[R]if not S then S=N:Create('Frame',{Name='Toasts',Size=UDim2.new(0,t,1,-24),
Position=if Q then q else UDim2.new(0.5,0,1,-12),AnchorPoint=if Q then Vector2.new(0.5,0)else Vector2.new(0.5,1),
BackgroundTransparency=1,ZIndex=al.zIndex.toast,Parent=N.screenGui})N:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Vertical,VerticalAlignment=if Q then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Bottom,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=S}
)N[R]=S if Q then H(N,false)end end return ac(ab.Parent.toast).new(N,O,S)end function l.Popup(N,O)if N.unloaded then
return end return ac(ab.Parent.popup).new(N,O)end function l._transition(N,O,P,Q,R)if N.settings.reducedMotion then for
S,T in Q do O[S]=T end if R then R()end return end local S=j.tweenService:Create(O,P,Q)if R then S.Completed:Connect(R)
end S:Play()end function l._afterMotion(N,O,P)if N.settings.reducedMotion then P()else task.delay(O,P)end end function l
.Hide(N)if N.animating or N.hidden then return end if N._sia then N._sia:window'minimise'end if N._searching then g.
close(N,{showTabs=false,jumpTo=N.selectedTab and N.selectedTab.tabPage})end h.close(N)if N._recordingKeybind then N.
_recordingKeybind:_stopRecording()end N.animating=true N._revealing=true N.hidden=true N.collapsedInteract.Visible=false
if N.minimised then N.minimised=false af.assign(N.minimiseAction.iconLabel,'Image',al.icons.minimise)end N.
_restorePosition=N.main.Position local O,P=N:_collapsedRect()local Q,R,S,T=if N.settings.reducedMotion then nil else
TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum
.EasingDirection.InOut),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.2,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out)N:_transition(N.drag.dragCosmetic,Q,{Size=UDim2.fromOffset(0,4),
BackgroundTransparency=1})N:_afterMotion(0.18,function()if not N.hidden then return end N.drag.drag.Visible=false end)N:
_fadeSurfaces(false,Q)if N.title then N:_transition(N.title,Q,{TextTransparency=1})end if N.subtitle then N:_transition(
N.subtitle,Q,{TextTransparency=1})end if N.topbarIcon then N:_transition(N.topbarIcon,Q,{ImageTransparency=1})end for U,
V in ipairs(N.actionContainer:GetChildren())do if V:IsA'Frame'then N:_transition(V.ImageLabel,Q,{ImageTransparency=1})
end end for U,V in N.tags do V:_setShown(false,Q)end for U,V in pairs(N.tabs)do if not V.neglectSelector and V.
topbarItem then V:_applyVisual('hidden',Q)end end N:_setTabSectionsShown(false,Q)N:_fadeSelectedElementsOut()N:
_transition(N.main,R,{Size=P,Position=O},function()if N.unloaded or not N.hidden then return end N._collapsedShown=true
H(N,true)N.collapsedInteract.Visible=true N.animating=false N._revealing=false end)N:_transition(N.windowCorner,S,{
CornerRadius=UDim.new(1,0)})N:_afterMotion(0.18,function()if not N.hidden then return end N.topbar.Visible=false N:
_setContentVisible(false)f.setCollapsedShown(N,true,if N.settings.reducedMotion then nil else T)end)end function l.
ToggleHide(N)if N.animating then return end if N.hidden then N:Show()else N:Hide()end end function l.ToggleMinimise(N)if
N.animating or N.hidden then return end if N._sia then N._sia:window(if N.minimised then'restore'else'minimise')end if N
._searching then g.close(N,{showTabs=true})end h.close(N)N.animating=true local O,P=TweenInfo.new(0.5,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),if N.settings.reducedMotion then nil else TweenInfo.new(0.4,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out)if N.minimised then N.minimised=false af.assign(N.minimiseAction.iconLabel,'Image',
al.icons.minimise)N:_transition(N.main,O,{Size=N.size})N:_fadeSurfaces(true,P)N:_transition(N.drag.drag,O,{Position=
UDim2.new(N.main.Position.X.Scale,N.main.Position.X.Offset,N.main.Position.Y.Scale,N.main.Position.Y.Offset+N.size.Y.
Offset/2+15)})N:_afterMotion(0.2,function()if N.minimised or N.hidden then return end N:_setContentVisible(true)for Q,R
in pairs(N.tabs)do if not R.neglectSelector and R.topbarItem then R.topbarItem.Visible=true R:_applyVisual(if N.
selectedTab==R then'selected'else'unselected',P)end end N:_setTabSectionsVisible(true)N:_setTabSectionsShown(true,P)N:
_revealElements(0.035,0.4)end)N:_afterMotion(0.5,function()N.animating=false end)else N.minimised=true af.assign(N.
minimiseAction.iconLabel,'Image',al.icons.maximise)N:_fadeSelectedElementsOut()for Q,R in pairs(N.tabs)do if not R.
neglectSelector and R.topbarItem then R:_applyVisual('hidden',P)end end N:_setTabSectionsShown(false,P)N:_afterMotion(
0.3,function()if not N.minimised then return end N:_setContentVisible(false)for Q,R in pairs(N.tabs)do if not R.
neglectSelector and R.topbarItem then R.topbarItem.Visible=false end end N:_setTabSectionsVisible(false)end)N:
_fadeSurfaces(false,P)N:_transition(N.main,O,{Size=UDim2.fromOffset(N.size.X.Offset,N.layout.topbarHeight)})N:
_transition(N.drag.drag,O,{Position=UDim2.new(N.main.Position.X.Scale,N.main.Position.X.Offset,N.main.Position.Y.Scale,N
.main.Position.Y.Offset+N.layout.topbarHeight/2+15)})N:_afterMotion(0.5,function()N.animating=false end)end end function
l._syncDragBar(N)local O=N.drag and N.drag.drag if not O then return end local P,Q=N.main.Position,N.size.Y.Offset/2+15
O.Position=UDim2.new(P.X.Scale,P.X.Offset,P.Y.Scale,P.Y.Offset+Q)end function l._clampedPosition(N,O:UDim2):UDim2 if not
N.settings or not N.settings.keepOnScreen then return O end if O.X.Scale~=0 or O.Y.Scale~=0 then return O end local P,Q,
R,S=N.screenGui.AbsoluteSize,N.size.X.Offset/2,N.size.Y.Offset/2,8 local T,U=math.clamp(O.X.Offset,Q+S,math.max(Q+S,P.X-
Q-S)),math.clamp(O.Y.Offset,R+S,math.max(R+S,P.Y-R-S))if T==O.X.Offset and U==O.Y.Offset then return O end return UDim2.
fromOffset(T,U)end function l._clampToScreen(N)N.main.Position=N:_clampedPosition(N.main.Position)end function l.
_applyWindowSize(N)if N.unloaded then return end local O=A(N.layout.mode)local P=O~=N.size N.size=O N:_applyRailWidth()
if N.hidden or N.minimised or N.animating or N._revealing then N._pendingResize=N._pendingResize or P return end if not
P and not N._pendingResize then return end N._pendingResize=false N.main.Size=O N:_clampToScreen()N:_syncDragBar()end
function l._applyRailWidth(N)if N.layout.mode~='sidebar'then return end i.applyWidth(N,e.railWidthFor(N.layout,N.size.X.
Offset))end function l._watchViewport(N)local O,P:RBXScriptConnection?=false local function Q()if O then return end O=
true task.defer(function()O=false N:_applyWindowSize()end)end local function R()if P then N:Disconnect(P)P=nil end local
S=j.workspace.CurrentCamera if S then P=N:Connect(S:GetPropertyChangedSignal'ViewportSize',Q)end Q()end N:Connect(j.
workspace:GetPropertyChangedSignal'CurrentCamera',R)R()local S=0 N:Connect(j.runService.Heartbeat,function(T:number)S+=T
if S<z then return end S=0 N:_applyWindowSize()end)end function l._bindKeybind(N)N:Connect(j.userInputService.InputBegan
,function(O,P)if P or N._recordingKeybind then return end local Q=N.settings.toggleKeybind if Q~=Enum.KeyCode.Unknown
and(O.KeyCode==Q or O.UserInputType==Q)then N:ToggleHide()end end)end function l._bindMouseOverride(N)local O=j.
userInputService local function P()return N.settings.mouseOverride and not j.secureMode and not N.hidden and not N.
minimised end local function Q()if not P()then return end if O:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)then
return end if O.MouseBehavior~=Enum.MouseBehavior.Default then O.MouseBehavior=Enum.MouseBehavior.Default end if not O.
MouseIconEnabled then O.MouseIconEnabled=true end end N:Connect(O:GetPropertyChangedSignal'MouseBehavior',Q)N:Connect(O:
GetPropertyChangedSignal'MouseIconEnabled',Q)N:Connect(O.InputEnded,function(R)if R.UserInputType==Enum.UserInputType.
MouseButton2 then Q()end end)N._freeMouse=Q end function l._bindTopbarDrag(N)local O,P,Q,R=j.userInputService,Vector2.
zero,(Vector2.zero)if N.screenGui and N.screenGui.IgnoreGuiInset then Q=j.guiService:GetGuiInset()end local function S()
local T=aj.position(R)+P+Q local U,V=T.X,T.Y if N.settings and N.settings.keepOnScreen then local W,X,Y=N.main.
AbsoluteSize,N.screenGui.AbsoluteSize,8 local Z,_=W.X/2,W.Y/2 U=math.clamp(U,Z+Y,math.max(Z+Y,X.X-Z-Y))V=math.clamp(V,_+
Y,math.max(_+Y,X.Y-_-Y))end return UDim2.fromOffset(U,V)end local function T(U,V)for W,X in{N.tabList,N.actionContainer}
do local Y,Z=X.AbsolutePosition,X.AbsoluteSize if U>=Y.X and U<=Y.X+Z.X and V>=Y.Y and V<=Y.Y+Z.Y then return true end
end return false end N:Connect(N.topbar.InputBegan,function(U,V)if V or aj.held(R)then return end local W=U.
UserInputType.Name if W~='MouseButton1'and W~='Touch'then return end if T(U.Position.X,U.Position.Y)then return end if
not N:_interactive()then return end R=U if N.screenGui and N.screenGui.IgnoreGuiInset then Q=j.guiService:GetGuiInset()
end P=N.main.AbsolutePosition+N.main.AbsoluteSize*N.main.AnchorPoint-aj.position(U)end)N:Connect(O.InputEnded,function(U
)if R and aj.releases(R,U)then R=nil end end)N:Connect(O.WindowFocusReleased,function()R=nil end)N:Connect(j.runService.
RenderStepped,function()if not R then return end if not N:_interactive()or not aj.held(R)then R=nil return end N.main.
Position=S()if N.drag and N.drag.drag then local U=N.main.Position N.drag.drag.Position=UDim2.new(U.X.Scale,U.X.Offset,U
.Y.Scale,U.Y.Offset+(N.main.Size.Y.Offset/2+15))end end)end function l._buildSettingsUI(N)N.rfSettings:CreateSection{
name='General'}N.rfSettings:CreateKeybind{name='Toggle Keybind',icon=al.icons.search,value=N.settings.toggleKeybind,
isMenuToggle=true,onChanged=function(O)N.settings.toggleKeybind=O N:SaveSettings()end}local O=N.rfSettings:CreateToggle{
name='Unlock cursor while open',description=
[[Unlocks the cursor while the menu is open so you can configure in FPS games that lock it.]],value=N.settings.
mouseOverride and not j.secureMode,callback=function(O)N.settings.mouseOverride=O N:SaveSettings()end}if j.secureMode
then O:Lock[[Off in secure mode, since a game can see the cursor being unlocked.]]end N.rfSettings:CreateToggle{name=
'Welcome toast',description=[[Shows a 'Signed in as' toast the first time you open the menu on a new account.]],value=N.
settings.welcomeToast,callback=function(P)N.settings.welcomeToast=P N:SaveSettings()end}N.rfSettings:CreateToggle{name=
'Haptics',description=[[A subtle tap as you interact, on devices that support haptics.]],value=N.settings.haptics,
callback=function(P)N.settings.haptics=P c.setEnabled(P)N:SaveSettings()end}N.rfSettings:CreateToggle{name=
'Usage analytics',description=
[[Sends anonymous counts of which parts of this window are used, so it can be made better. Never your name, what you type or your messages. sirius.menu/privacy]]
,value=N.settings.usageAnalytics,callback=function(P)N.settings.usageAnalytics=P if not P and N._sia then N._sia:
disable()N._sia=nil end N:SaveSettings()end}N.rfSettings:CreateSection{name='Window'}N.rfSettings:CreateToggle{name=
'Reduced motion',description='Skips window, tab and section animations.',value=N.settings.reducedMotion,callback=
function(P)N.settings.reducedMotion=P N:_applyMotion()N:SaveSettings()end}if N.layout.mode=='sidebar'and N.profile then
N.rfSettings:CreateToggle{name='Show profile',description=
[[Shows your avatar and name at the base of the sidebar. Turn it off to keep them out of a stream or a screenshot.]],
value=N.settings.showProfile,callback=function(P)i.setProfileEnabled(N,P)N:SaveSettings()end}end N.rfSettings:
CreateToggle{name='Keep window on screen',description=
[[Stops the window being dragged off the edge of the screen and lost.]],value=N.settings.keepOnScreen,callback=function(
P)N.settings.keepOnScreen=P N:SaveSettings()end}N.rfSettings:CreateButton{name='Reset Window Position',callback=function
()N:_transition(N.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,
0,0.5,0)})N:_transition(N.drag.drag,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Position=
UDim2.new(0.5,0,0.5,N.size.Y.Offset/2+15)})end}if next(N.configuration)~=nil then N.rfSettings:CreateSection{name=
'Configurations'}local P,Q,R=(N:ListConfigs()[1])local function S()local T=N:ListConfigs()Q:Refresh(T)if P and not table
.find(T,P)then P=T[1]end if P then Q:Set(P,true)end end Q=N.rfSettings:CreateDropdown{name='Saved Configurations',icon=
al.icons.config,options=N:ListConfigs(),value=P,placeholder='No saved configurations',callback=function(T)P=T end}R=N.
rfSettings:CreateInput{name='Configuration Name',description=
[[Name a new configuration, or leave blank to overwrite the selected one.]],placeholder='e.g. PvP Loadout',clearOnFocus=
false}local T=N.rfSettings:CreateGroup()T:CreateButton{name='Save',icon=al.icons.config,callback=function()local U=R.
value if U==''then U=P end if not U or U==''then N:Toast{title=am.resolve'Name your configuration first'}return end U=ai
.sanitizeFile(U)if U==''then N:Toast{title=am.resolve'Invalid configuration name'}return end local function V()if N.
unloaded then return end if N:Save(U)then R:Set''P=U S()N:Toast{title=am.resolve'Saved configuration',subtitle=U,icon=al
.icons.config}else N:Toast{title=am.resolve"Couldn't save configuration",subtitle=U}end end if ah.exists(N,U)==false
then V()return end N:Popup{title='Overwrite configuration',subtitle=U,content=
'Saving replaces the values in this configuration.',options={{text='Cancel'},{text='Overwrite',style='danger',callback=V
}}}end}T:CreateButton{name='Load',callback=function()if not P or P==''then N:Toast{title=am.resolve
'Pick a configuration to load'}return end local U,V=N:_applyNamedConfig(P)if U then N:Toast{title=am.resolve
'Loaded configuration',subtitle=P}elseif V=='save'then N:Toast{title=am.resolve"Couldn't save the default configuration"
,subtitle=P}else N:Toast{title=am.resolve"Couldn't load configuration",subtitle=P}end end}T:CreateButton{name='Delete',
callback=function()local U=P if not U or U==''then N:Toast{title=am.resolve'Pick a configuration to delete'}return end
if N:DeleteConfig(U)then S()N:Toast{title=am.resolve'Deleted configuration',subtitle=U}else N:Toast{title=am.resolve
"Couldn't delete configuration",subtitle=U}end end}end N.rfSettings:CreateButton{name='Reset to defaults',callback=
function()N:Popup{title='Reset to defaults',content=if N.configuration.autoSave then
'This resets the script\u{2019}s controls and saves the new values in your default configuration.'else
'This resets the script\u{2019}s controls to their original values.',options={{text='Cancel'},{text='Reset controls',
style='danger',callback=function()local P,Q=N:ResetDefaults()if not P and not N.unloaded then N:Toast{title=am.resolve(
if Q=='save'then"Couldn't save the default configuration"else"Some controls couldn't be reset")}end end}}}end}end
function l.SetProfile(N,O)N.profileText=O i.setSubtitle(N,O)end function l.SaveSettings(N)return ah.saveSettings(N)end
function l._applyMotion(N)if N.elementsLayout then N.elementsLayout.Animated=not N.settings.reducedMotion end N:
_syncLiveAnimation()end function l.LoadSettings(N)local O=ah.loadSettings(N)N:_applyMotion()return O end function l.
_roundCorners(N,O,P)if not P or not C then return N:Create('UICorner',{Parent=O},{CornerRadius='CornerRoundness'})end
local Q,R={Parent=O},{}for S,T in B do Q[T]=UDim.new(0,0)end for S,T in P do Q[T]=nil R[T]='CornerRoundness'end return N
:Create('UICorner',Q,R)end function l._setElementLocked(N,O,P,Q)P=P==true local R=O.locked==true if R==P and not(P and Q
)then return end O.locked=P if P and O.recording then O:_stopRecording()end if not O.lockScrim then N:_buildLockScrim(O)
end local S=TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)if P then O.lockScrim.Visible=true end j.
tweenService:Create(O.lockScrim,S,{BackgroundTransparency=if P then v else 1}):Play()if not P then task.delay(S.Time,
function()if not O.locked and O.lockScrim then O.lockScrim.Visible=false end end)end local T=O.descriptor if not T then
return end local U=if P then Q or'This element is locked.'else T.description N:_bindLocale(T.titleLabel,'Text',U)j.
tweenService:Create(T.titleLabel,S,{TextTransparency=if P then w else 0.7}):Play()end function l._buildLockScrim(N,O)O.
lockScrim=N:Create('TextButton',{Name='ElementLock',Active=true,AutoButtonColor=false,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Text='',TextTransparency=1,ZIndex=al.zIndex.elementLock,Visible=false,BackgroundTransparency=1,Parent=
O.main},{BackgroundColor3={'WindowColor',G}})N:Create('UICorner',{Parent=O.lockScrim},{CornerRadius=
'ElementCornerRadius'})end function l._setContentVisible(N,O)N.elements.Visible=O N.tabList.Visible=O if O then N:
_jumpTo(if N.selectedTab then N.selectedTab.tabPage else N.searchPage)end if N.sidebar then N.sidebar.Visible=O end end
function l._fadeSurfaces(N,O,P)local Q={[N.windowShadow]={Transparency=if O then 0.6 else 1},[N.windowStroke]={
Transparency=if O then 0.95 else 1},[N.bottomFade]={BackgroundTransparency=if O then 0 else 1}}if N.elementsStroke then
Q[N.elements]={BackgroundTransparency=if O then N.layout.cardTransparency else 1}Q[N.elementsStroke]={Transparency=if O
then 0 else 1}end for R,S in Q do if P then j.tweenService:Create(R,P,S):Play()else for T,U in S do R[T]=U end end end i
.setProfileShown(N,O,P)end function l._fadeSelectedElementsOut(N)if N.selectedTab then local O=N.selectedTab.tabPage
local P=O.AbsolutePosition.Y local Q=P+O.AbsoluteWindowSize.Y for R,S in ipairs(N.selectedTab.elements)do local T=S.main
local U=not N.settings.reducedMotion and T.Visible and T.AbsolutePosition.Y<Q and T.AbsolutePosition.Y+T.AbsoluteSize.Y>
P S:_setShown(false,U)end end end function l._revealElements(N,O,P)for Q,R in pairs(N.tabs)do if R~=N.selectedTab then
for S,T in ipairs(R.elements)do T:_setShown(true,false)end end end local Q=N.selectedTab if not Q then return end if N.
settings.reducedMotion then for R,S in ipairs(Q.elements)do S:_setShown(true,false)end return end local R=Q.tabPage
local S=R.AbsolutePosition.Y local T,U,V=S+R.AbsoluteWindowSize.Y,math.floor(P/O),0 for W,X in ipairs(Q.elements)do
local Y=X.main.AbsolutePosition.Y local Z=X.main.Visible and(Y+X.main.AbsoluteSize.Y)>S and Y<T if Z then X:_setShown(
true,true)V+=1 if V<=U then task.wait(O)end else X:_setShown(true,false)end end end function l.Show(N)if N.animating or
not N.hidden then return end N.animating=true N._revealing=true if N._sia then N._sia:window(if N._siaShown then
'restore'else'open')end N._siaShown=true if N.configuration.autoLoad and not N._autoLoaded then N._autoLoaded=true local
O,P=pcall(N.Load,N)if not O then b.warn('Rayfield: Failed to load configuration - '..tostring(P))end end N.hidden=false
N.minimised=false if N._themeRefreshPending then N._themeRefreshPending=false N:_refreshElementThemes()end N.
collapsedInteract.Visible=false if N._freeMouse then N._freeMouse()end if N.hasShownOnce then N:_quickRestore()else N.
hasShownOnce=true N:_firstShow()end end function l._quickRestore(N)local O=N:_clampedPosition(N._restorePosition or
UDim2.new(0.5,0,0.5,0))N._restorePosition=O local P,Q,R=TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.
EasingDirection.InOut),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),if N.settings.
reducedMotion then nil else TweenInfo.new(0.28,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)f.
setCollapsedShown(N,false,if N.settings.reducedMotion then nil else TweenInfo.new(0.15,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out))N:_transition(N.main,P,{Size=N.size,Position=O},function()if N.hidden or N.unloaded then return end
N._collapsedShown=false H(N,true)end)N:_transition(N.windowCorner,Q,{CornerRadius=N.theme.CornerRoundness})N:
_afterMotion(0.22,function()N.topbar.Visible=true N:_setContentVisible(true)N:_fadeSurfaces(true,R)if N.topbarIcon then
N:_transition(N.topbarIcon,R,{ImageTransparency=0})end if N.title then N:_transition(N.title,R,{TextTransparency=0})end
if N.subtitle then N:_transition(N.subtitle,R,{TextTransparency=0.7})end for S,T in ipairs(N.actionContainer:
GetChildren())do if T:IsA'Frame'then N:_transition(T.ImageLabel,R,{ImageTransparency=0.6})end end if N.settingsAction
and N.selectedTab==N.rfSettings then N:_transition(N.settingsAction.iconLabel,R,{ImageTransparency=0.2})end for S,T in N
.tags do T:_setShown(true,R)end for S,T in pairs(N.tabs)do if not T.neglectSelector and T.topbarItem then T.topbarItem.
Visible=true T:_applyVisual(if N.selectedTab==T then'selected'else'unselected',R)end end N:_setTabSectionsVisible(true)N
:_setTabSectionsShown(true,R)N:_revealElements(0.035,0.4)end)N:_afterMotion(0.22,function()N.drag.drag.Position=UDim2.
new(O.X.Scale,O.X.Offset,O.Y.Scale,O.Y.Offset+N.size.Y.Offset/2+15)N.drag.dragCosmetic.Size=UDim2.fromOffset(0,4)N.drag.
dragCosmetic.BackgroundTransparency=1 N.drag.drag.Visible=true N:_transition(N.drag.dragCosmetic,P,{Size=UDim2.
fromOffset(100,4),BackgroundTransparency=0.7})end)N:_afterMotion(0.6,function()N.animating=false N._revealing=false end)
end function l._firstShow(N)if N.settings.reducedMotion then N.main.Visible=true N.main.BackgroundTransparency=0 N:
_quickRestore()else N:_introAnimation()end local O=j.localPlayer if O and N.settings.welcomeToast and f.isNewUser()then
N:Toast{title=O.DisplayName,subtitle=am.resolve'Signed in as',subtitleAbove=true,avatar=O.UserId,minWidth=220}end end
function l._introAnimation(N)N:_setContentVisible(true)N.drag.drag.Visible=false N.main.Visible=true j.tweenService:
Create(N.main,TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),{BackgroundTransparency=0,Size=N.
size}):Play()task.wait(0.85)N:_fadeSurfaces(true,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out
))task.wait(0.3)if N.icon then j.tweenService:Create(N.topbarIcon,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{ImageTransparency=0}):Play()end if N.title then j.tweenService:Create(N.title,TweenInfo.new(0.4,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{TextTransparency=0}):Play()end task.wait(0.1)if N.subtitle then
j.tweenService:Create(N.subtitle,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
TextTransparency=0.7}):Play()end for O,P in ipairs(N.actionContainer:GetChildren())do if P:IsA'Frame'then task.wait(0.02
)j.tweenService:Create(P.ImageLabel,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
ImageTransparency=0.6}):Play()end end for O,P in N.tags do P:_setShown(true,TweenInfo.new(0.4,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out))end task.wait(0.2)task.spawn(function()local O=TweenInfo.new(0.4,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out)N:_setTabSectionsVisible(true)N:_setTabSectionsShown(true,O)local P=0 for Q,R in pairs(N.
tabs)do if not R.neglectSelector then R.topbarItem.Visible=true R:_applyVisual(if N.selectedTab==R then'selected'else
'unselected',O)R:_spinGradients()P+=1 if P<=y then task.wait(x)end end end end)N:_revealElements(0.03,2)task.wait(1)N:
_syncDragBar()N.drag.drag.Visible=true j.tweenService:Create(N.drag.dragCosmetic,TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{BackgroundTransparency=0.7}):Play()j.tweenService:Create(N.drag.dragCosmetic,
TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(100,4)}):Play()N.animating
=false N._revealing=false end function l.GetPath(N)return ah.getPath(N)end function l.Save(N,O)if O~=nil and(type(O)~=
'string'or O=='')then return false end return ah.save(N,O)end function l.Load(N,O)if O~=nil and(type(O)~='string'or O==
'')then return false end local P=ah.load(N,O)if N._savePending and not ah.unread(N)then N._savePending=false N:Save()end
return P end function l._applyNamedConfig(N,O)if not N:Load(O)then return false end local P,Q=ah.getPath(N)local R=N.
_loadedConfigPath N._loadedConfigPath=Q if not N:Save()then N._loadedConfigPath=R return false,'save'end return true end
local function N(O,P)for Q,R in O.elements do if R.__type=='Group'then N(R,P)elseif R._valueEvents or R.collapsible then
table.insert(P,R)end end end local function O(P)if P.collapsible then P:SetCollapsed(P._defaultCollapsed)elseif not ak.
isDefault(P)then P:Reset()end end function l.ResetDefaults(P)if P.unloaded or P._loading then return false,'busy'end
local Q={}for R,S in P.tabs do if S~=P.rfSettings then N(S,Q)end end local R=true P._loading=true for S,T in Q do if not
T._destroyed then local U=pcall(O,T)if not U then R=false end end end P._loading=false for S,T in Q do if not T.
_destroyed then local U=if T.collapsible then T.collapsed==T._defaultCollapsed else ak.isDefault(T)if not U then R=false
break end end end if not R or P.unloaded then return false,'control'end if P.configuration.autoSave and not P:_autoSave(
)then return false,'save'end return true,nil end function l.ListConfigs(P)return ah.list(P)end function l.DeleteConfig(P
,Q)return ah.delete(P,Q)end function l.Get(P,Q)local R=P.controls[Q]return R and R.value end function l.Set(P,Q,R)local
S=P.controls[Q]if not S then return false end S:Set(R)return true end function l._jumpTo(P,Q)if not Q then return end
local function R()for S,T in P.elements:GetChildren()do if T:IsA'ScrollingFrame'then T.Position=UDim2.fromScale(0.5,0.5)
T.Visible=T==Q end end end local S=P.elementsLayout if not S then R()return end local T=(P._pageRequest or 0)+1 P.
_pageRequest=T local function U()return not P.unloaded and P._pageRequest==T and Q.Parent==P.elements and P.elements.
Visible and not P.hidden end local function V()if S.CurrentPage~=Q then return false end local W,X=P.elements.
AbsolutePosition+P.elements.AbsoluteSize/2,Q.AbsolutePosition+Q.AbsoluteSize/2 return(X-W).Magnitude<=2 end pcall(S.
JumpTo,S,Q)if not U()then return end task.delay(S.TweenTime+0.1,function()if not U()or V()then return end local W=S.
Animated S.Animated=false pcall(S.JumpTo,S,Q)S.Animated=W task.delay(0.1,function()if not U()or V()then return end P:
DestroySubtree(S)P.elementsLayout=nil R()end)end)end function l.Navigate(P,Q)if Q==nil then return end local R for S,T
in P.tabs do if T==Q or T.name==Q or T.tabPage==Q then R=T break end end if not R then return end R:Select()end function
l.Create(P,Q,R,S)assert(typeof(Q)=='string','Invalid argument #1 (string expected)')local T=Instance.new(Q)if S and P.
theme then for U,V in S do T[U]=(if typeof(V)=='table'then V[2](P.theme[V[1] ])else P.theme[V])end P.themeProperties[T]=
S end if R then for U,V in R do if am.isToken(V)then P:_bindLocale(T,U,am.sourceOf(V))else af.assign(T,U,V)end end end
table.insert(P.instances,T)return T end function l._bindLocale(P,Q,R,S)Q[R]=am.resolve(S)local T=P.localeProperties[Q]if
not T then T={}P.localeProperties[Q]=T end T[R]=S end function l.SetLocale(P,Q)am.setActive(Q)for R,S in P.
localeProperties do for T,U in S do R[T]=am.resolve(U)end end g.refresh(P)end function l.SetTranslator(P,Q)am.translator
=Q end function l.RegisterTranslations(P,Q)am.register(Q)P:SetLocale(am.current)end function l.CreateGlow(P,Q,R,S,T)
local U={BlurRadius=UDim.new(0,S),Transparency=T,ZIndex=-1,Parent=Q}if typeof(R)=='string'then return P:Create(
'UIShadow',U,{Color={R,function(V)return if typeof(V)=='ColorSequence'then V.Keypoints[1].Value else V end}})end U.Color
=R return P:Create('UIShadow',U)end function l._flashResult(P,Q,R)local S=Q.box if not S then return end local T,U,V,W,X
,Y=Q.glow,Q.boxStroke,R and al.accent.on or P.theme.ErrorColor,R and al.accent.onStroke or P.theme.ErrorStrokeColor,
TweenInfo.new(0.1,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.45,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)j.tweenService:Create(S,X,{BackgroundColor3=V}):Play()if U then j.tweenService:Create(U,X,{Color=W,
Transparency=0.4}):Play()end if T then j.tweenService:Create(T,X,{Color=W,Transparency=0.6}):Play()end Q._flashToken=(Q.
_flashToken or 0)+1 local Z=Q._flashToken task.delay(0.22,function()if Q._flashToken~=Z then return end j.tweenService:
Create(S,Y,{BackgroundColor3=P.theme.FieldBackground}):Play()if U then j.tweenService:Create(U,Y,{Color=P.theme.
SurfaceStroke,Transparency=0.85}):Play()end if T then j.tweenService:Create(T,Y,{Color=P.theme.FieldGlow,Transparency=Q.
_glowIdle or 1}):Play()end end)end function l.CreateHoverOverlay(P,Q)local R=P:Create('Frame',{BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=1,Parent=Q})P:Create(
'UICorner',{Parent=R},{CornerRadius='ElementCornerRadius'})return R end function l._wireElementHover(P,Q)local R,S=
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),P.theme P:ConnectFor(Q,Q.main.MouseEnter,function()
if not P:_interactive()then return end j.tweenService:Create(Q.stroke,R,{Transparency=S.ElementStrokeHoverTransparency,
Color=S.ElementStrokeHover}):Play()j.tweenService:Create(Q.title,R,{TextColor3=S.ElementTextHoverColor}):Play()if Q.
hoverOverlay then j.tweenService:Create(Q.hoverOverlay,R,{BackgroundTransparency=0.97}):Play()end end)P:ConnectFor(Q,Q.
main.MouseLeave,function()j.tweenService:Create(Q.stroke,R,{Transparency=S.ElementStrokeTransparency,Color=S.
ElementStroke}):Play()j.tweenService:Create(Q.title,R,{TextColor3=S.ContentColor}):Play()if Q.hoverOverlay then j.
tweenService:Create(Q.hoverOverlay,R,{BackgroundTransparency=1}):Play()end end)end function l._runGuarded(P,Q,R,...)
local S=Q.tab while S and S.tab do S=S.tab end if Q.locked or(S and S.locked)then P:_siaUsed(Q,'dead')return end local T
=table.pack(...)task.spawn(function()local U,V=pcall(function()return R(table.unpack(T,1,T.n))end)if not U and P._sia
then P._sia:error(Q._sia)end if U or Q._errored then return end Q._errored=true local W=Q.flashTarget or Q.main local X,
Y=W.BackgroundColor3,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)j.tweenService:Create(W,Y,{
BackgroundColor3=P.theme.ErrorColor}):Play()if Q.stroke then j.tweenService:Create(Q.stroke,Y,{Color=P.theme.
ErrorStrokeColor}):Play()end if Q.title then Q.title.Text=am.resolve'Error, log recorded in console.'end b.warn(`Rayfield encountered an error, with the callback for a {
Q.__type} component named '{Q.name}':`)b.print(V)task.wait(1)if Q.title then Q.title.Text=am.resolve(Q.name)end j.
tweenService:Create(W,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundColor3=if Q.__type==
'Custom'then X else Color3.fromRGB(255,255,255)}):Play()if Q.stroke then j.tweenService:Create(Q.stroke,TweenInfo.new(
0.6,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Color=P.theme.ElementStroke}):Play()end Q._errored=false end)end
function l.StyleElementBody(P,Q)P:Create('UIGradient',{Rotation=270,Parent=Q},{Color='ElementGradient'})P:Create(
'UICorner',{Parent=Q},{CornerRadius='ElementCornerRadius'})return P:Create('UIStroke',{Transparency=1,Parent=Q},{Color=
'ElementStroke',Transparency='ElementStrokeTransparency'})end function l._buildCompactRow(P,Q,R,S)local T=P:Create(
'Frame',{Name=R,Size=UDim2.fromOffset(0,u),AutomaticSize=Enum.AutomaticSize.X,ClipsDescendants=true,BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=1,Parent=Q.tabPage},{BackgroundTransparency=
'ElementTransparency'})local U=P:StyleElementBody(T)P:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=T})P:
Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.Fill,Parent=T})local V=P:Create('TextButton',{Text='',BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,u),
BorderSizePixel=0,TextTransparency=1,ZIndex=S or 1,Parent=T})P:Create('UICorner',{Parent=V},{CornerRadius=
'ElementCornerRadius'})return T,U,V end function l.StyleElementPanel(P,Q)P:Create('UIGradient',{Rotation=270,Parent=Q},{
Color='ElementGradient'})P:Create('UICorner',{Parent=Q},{CornerRadius='ElementCornerRadius'})local R=P:Create('UIStroke'
,{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=Q})P:Create('UIGradient',{Rotation=270,Parent=R},{Color=
'ElementStrokeGradient'})return R end function l._reveal(P,Q,R,S,T)if not Q then return end if S and not P.settings.
reducedMotion then j.tweenService:Create(Q,T or m,R):Play()else for U,V in R do Q[U]=V end end end function l.
_revealCommon(P,Q,R)P:_reveal(Q.stroke,{Transparency=P.theme.ElementStrokeTransparency},R)P:_reveal(Q.title,{
TextTransparency=0},R)P:_reveal(Q.main,{BackgroundTransparency=P.theme.ElementTransparency or 0},R)if Q.iconLabel then P
:_reveal(Q.iconLabel,{ImageTransparency=0},R)end if Q.descriptor then local S=if Q.locked then w else 0.7 P:_reveal(Q.
descriptor.titleLabel,{TextTransparency=S},R)end end function l._hideCommon(P,Q,R)P:_reveal(Q.stroke,{Transparency=1},R)
P:_reveal(Q.title,{TextTransparency=1},R)P:_reveal(Q.main,{BackgroundTransparency=1},R)if Q.iconLabel then P:_reveal(Q.
iconLabel,{ImageTransparency=1},R)end if Q.descriptor then P:_reveal(Q.descriptor.titleLabel,{TextTransparency=1},R)end
end function l._collapsedRect(P)local Q=if P.showIconOnly then o else n if P._collapsedPosition then return P.
_collapsedPosition,Q end local R=UDim2.new(p.X.Scale,p.X.Offset,p.Y.Scale,p.Y.Offset+Q.Y.Offset/2)return R,Q end
function l._interactive(P)return not P.animating and not P.hidden end function l._settled(P)return not P.hidden and not
P._revealing end function l.Connect(P,Q,R)local S=Q:Connect(R)table.insert(P.connections,S)return S end function l.
ConnectFor(P,Q,R,S)local T=P:Connect(R,S)Q.connections=Q.connections or{}table.insert(Q.connections,T)return T end
function l.Disconnect(P,Q)if not Q then return end local R=table.find(P.connections,Q)if R then table.remove(P.
connections,R)end Q:Disconnect()end function l.DestroySubtree(P,Q)if not Q then return end local R={[Q]=true}for S,T in
Q:GetDescendants()do R[T]=true end for S=#P.instances,1,-1 do local T=P.instances[S]if R[T]then table.remove(P.instances
,S)P.themeProperties[T]=nil P.localeProperties[T]=nil end end Q:Destroy()end function l.DisconnectMany(P,Q,R)if not R or
#R==0 then return end local S={}for T,U in R do S[U]=true U:Disconnect()end local function T(U)if not U then return end
local V=0 for W=1,#U do local X=U[W]if not S[X]then V+=1 U[V]=X end end for W=#U,V+1,-1 do U[W]=nil end end T(P.
connections)if Q and Q~=P then T(Q.connections)end end function l.DestroySubtrees(P,Q)if not Q or#Q==0 then return end
local R={}for S,T in Q do R[T]=true for U,V in T:GetDescendants()do R[V]=true end end local S=0 for T=1,#P.instances do
local U=P.instances[T]if R[U]then P.themeProperties[U]=nil P.localeProperties[U]=nil else S+=1 P.instances[S]=U end end
for T=#P.instances,S+1,-1 do P.instances[T]=nil end for T,U in Q do U:Destroy()end end function l.Unload(P)P.unloaded=
true local Q=ac(ab.Parent.element)for R,S in P.tabs do Q.teardown(P,S.elements)end if P._sia then P._sia:window'close'
end h.destroy(P)c.teardown()c.releaseContainer(P.screenGui)if P._liveTween then P._liveTween:Cancel()P._liveTween=nil
end for R=#P.connections,1,-1 do P.connections[R]:Disconnect()end for R=#P.instances,1,-1 do P.instances[R]:Destroy()end
table.clear(P.connections)table.clear(P.instances)table.clear(P.themeProperties)table.clear(P.localeProperties)table.
clear(P.controls)table.clear(P.tabs)end return l end)()end,[35]=function()local aa,ab,ac=a(35)local ad return(function(
...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(22,16,32)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(30,22,46))},ShadowColor=Color3.fromRGB(12,6,22),ElementStroke=Color3.fromRGB(54,42,74),
ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,24,48)),ColorSequenceKeypoint.new(1,
Color3.fromRGB(36,28,54))},ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(72,58,104)
),ColorSequenceKeypoint.new(1,Color3.fromRGB(88,72,124))},ElementStrokeHover=Color3.fromRGB(84,68,118),TabBackground=
ColorSequence.new(Color3.fromRGB(54,42,80),Color3.fromRGB(34,26,52)),TabStroke=ColorSequence.new(Color3.fromRGB(88,70,
128),Color3.fromRGB(54,42,80)),SliderBackground=Color3.fromRGB(46,36,68),SliderBackgroundHover=Color3.fromRGB(60,48,90),
SliderProgress=ColorSequence.new(Color3.fromRGB(170,112,248),Color3.fromRGB(138,80,224)),AccentColor=Color3.fromRGB(168,
110,246),AccentStroke=Color3.fromRGB(200,154,255),ToggleKnobOff=Color3.fromRGB(224,214,236),StatBackground=Color3.
fromRGB(24,18,38),DropdownHighlight=Color3.fromRGB(168,110,246),NeutralButton=Color3.fromRGB(46,36,68),
NeutralButtonHover=Color3.fromRGB(60,48,90),NeutralButtonStroke=Color3.fromRGB(140,116,190)}end)()end,[36]=function()
local aa,ab,ac=a(36)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3
.fromRGB(12,16,34)),ColorSequenceKeypoint.new(1,Color3.fromRGB(20,26,50))},ShadowColor=Color3.fromRGB(6,8,20),
ElementStroke=Color3.fromRGB(44,52,82),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(26,
32,58)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,38,66))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(56,66,104)),ColorSequenceKeypoint.new(1,Color3.fromRGB(70,82,124))},
ElementStrokeHover=Color3.fromRGB(64,76,116),TabBackground=ColorSequence.new(Color3.fromRGB(48,58,92),Color3.fromRGB(30,
38,64)),TabStroke=ColorSequence.new(Color3.fromRGB(78,92,140),Color3.fromRGB(48,58,92)),SliderBackground=Color3.fromRGB(
40,48,78),SliderBackgroundHover=Color3.fromRGB(54,64,100),SliderProgress=ColorSequence.new(Color3.fromRGB(64,132,248),
Color3.fromRGB(42,104,224)),AccentColor=Color3.fromRGB(48,120,240),AccentStroke=Color3.fromRGB(96,164,255),ToggleKnobOff
=Color3.fromRGB(196,206,232),StatBackground=Color3.fromRGB(20,26,48),DropdownHighlight=Color3.fromRGB(48,120,240),
NeutralButton=Color3.fromRGB(40,48,78),NeutralButtonHover=Color3.fromRGB(54,64,100),NeutralButtonStroke=Color3.fromRGB(
120,138,195)}end)()end,[37]=function()local aa,ab,ac=a(37)local ad return(function(...)local ae=ac(ab.Parent.Parent.
utility.variables)return{CornerRoundness=UDim.new(0,20),WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3
.fromRGB(10,10,10)),ColorSequenceKeypoint.new(1,Color3.fromRGB(25,25,25))},ShadowColor=Color3.fromRGB(20,20,20),
ElementStroke=Color3.fromRGB(35,35,35),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(30,
30,30)),ColorSequenceKeypoint.new(1,Color3.fromRGB(35,35,35))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(48,48,48)),ColorSequenceKeypoint.new(1,Color3.fromRGB(58,58,58))},TabColor=
Color3.fromRGB(255,255,255),TabBackground=ColorSequence.new(Color3.fromRGB(50,50,50),Color3.fromRGB(35,35,35)),TabStroke
=ColorSequence.new(Color3.fromRGB(95,95,95),Color3.fromRGB(50,50,50)),SliderBackground=Color3.fromRGB(47,47,47),
SliderBackgroundHover=Color3.fromRGB(60,60,60),SliderProgress=ColorSequence.new(Color3.fromRGB(0,170,127),Color3.
fromRGB(0,134,98)),SliderStroke=Color3.fromRGB(255,255,255),ActionColor=Color3.fromRGB(255,255,255),TitleFont=ae.
brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),ContentColor=Color3.fromRGB(255,255,255),
LiveAnimation=false,DarkToggleOverlay=true,ElementTransparency=0,ElementStrokeTransparency=0,
ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(50,50,50),ElementCornerRadius=UDim.new(0,12),
ElementTextHoverColor=Color3.fromRGB(255,255,255),TitlingColor=Color3.fromRGB(255,255,255),DropdownHighlight=Color3.
fromRGB(255,255,255),AccentColor=Color3.fromRGB(23,153,110),AccentStroke=Color3.fromRGB(32,201,144),AccentGlow=0.4,
StatBackground=Color3.fromRGB(25,25,25),SliderHandle=Color3.fromRGB(255,255,255),PillCornerRadius=UDim.new(1,0),
ToggleTrack=Color3.fromRGB(0,0,0),ToggleTrackTransparency=0.9,ToggleKnobOff=Color3.fromRGB(255,255,255),
ToggleKnobOffTransparency=0.8,FieldBackground=Color3.fromRGB(255,255,255),FieldTransparency=0.9,FieldGlow=Color3.
fromRGB(255,255,255),PlaceholderColor=Color3.fromRGB(178,178,178),SurfaceStroke=Color3.fromRGB(255,255,255),
NeutralButton=Color3.fromRGB(38,38,38),NeutralButtonHover=Color3.fromRGB(54,54,54),NeutralButtonStroke=Color3.fromRGB(
255,255,255),ErrorColor=Color3.fromRGB(185,50,50),ErrorStrokeColor=Color3.fromRGB(240,75,75)}end)()end,[38]=function()
local aa,ab,ac=a(38)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3
.fromRGB(22,18,16)),ColorSequenceKeypoint.new(1,Color3.fromRGB(32,27,23))},ShadowColor=Color3.fromRGB(16,12,8),
ElementStroke=Color3.fromRGB(54,46,40),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,
27,23)),ColorSequenceKeypoint.new(1,Color3.fromRGB(38,32,27))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(72,62,52)),ColorSequenceKeypoint.new(1,Color3.fromRGB(88,76,64))},
ElementStrokeHover=Color3.fromRGB(84,72,60),TabBackground=ColorSequence.new(Color3.fromRGB(56,47,40),Color3.fromRGB(36,
30,26)),TabStroke=ColorSequence.new(Color3.fromRGB(92,78,66),Color3.fromRGB(56,47,40)),SliderBackground=Color3.fromRGB(
48,40,34),SliderBackgroundHover=Color3.fromRGB(62,52,44),SliderProgress=ColorSequence.new(Color3.fromRGB(244,152,44),
Color3.fromRGB(220,110,24)),AccentColor=Color3.fromRGB(240,142,40),AccentStroke=Color3.fromRGB(255,182,92),ToggleKnobOff
=Color3.fromRGB(232,224,214),StatBackground=Color3.fromRGB(26,21,18),DropdownHighlight=Color3.fromRGB(240,142,40),
NeutralButton=Color3.fromRGB(48,40,34),NeutralButtonHover=Color3.fromRGB(64,54,46),NeutralButtonStroke=Color3.fromRGB(
150,128,104)}end)()end,[39]=function()local aa,ab,ac=a(39)local ad return(function(...)local ae=ac(ab.Parent.Parent.
utility.variables)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(246,249,251)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(236,241,245))},ShadowColor=Color3.fromRGB(116,124,132),LiveAnimation=false,
ElementTransparency=0,ElementStroke=Color3.fromRGB(218,224,228),ElementGradient=ColorSequence.new(Color3.fromRGB(255,255
,255)),ElementStrokeGradient=ColorSequence.new(Color3.fromRGB(224,230,234),Color3.fromRGB(232,238,242)),
ElementStrokeTransparency=0.1,ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(0,176,208),
DarkToggleOverlay=false,TabColor=Color3.fromRGB(38,42,46),TabBackground=ColorSequence.new(Color3.fromRGB(0,176,208),
Color3.fromRGB(0,150,184)),TabStroke=ColorSequence.new(Color3.fromRGB(80,206,230),Color3.fromRGB(0,160,196)),
SliderBackground=Color3.fromRGB(224,230,234),SliderBackgroundHover=Color3.fromRGB(212,220,224),SliderProgress=
ColorSequence.new(Color3.fromRGB(0,182,214),Color3.fromRGB(0,146,182)),SliderStroke=Color3.fromRGB(200,206,210),
AccentColor=Color3.fromRGB(0,176,208),AccentStroke=Color3.fromRGB(96,210,232),AccentGlow=0.85,StatBackground=Color3.
fromRGB(255,255,255),SliderHandle=Color3.fromRGB(60,66,72),ToggleTrack=Color3.fromRGB(198,204,210),
ToggleTrackTransparency=0,ToggleKnobOffTransparency=0.05,FieldBackground=Color3.fromRGB(224,230,234),FieldTransparency=0
,FieldGlow=Color3.fromRGB(148,154,160),PlaceholderColor=Color3.fromRGB(138,144,150),SurfaceStroke=Color3.fromRGB(204,210
,214),NeutralButton=Color3.fromRGB(224,230,234),NeutralButtonHover=Color3.fromRGB(212,220,224),NeutralButtonStroke=
Color3.fromRGB(242,246,248),ActionColor=Color3.fromRGB(68,74,80),TitlingColor=Color3.fromRGB(26,30,34),TitleFont=ae.
brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),ContentColor=Color3.fromRGB(42,46,52),
ElementTextHoverColor=Color3.fromRGB(18,22,26),DropdownHighlight=Color3.fromRGB(0,176,208),ErrorColor=Color3.fromRGB(200
,60,55),ErrorStrokeColor=Color3.fromRGB(240,80,70)}end)()end,[40]=function()local aa,ab,ac=a(40)local ad return(function
(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(26,18,22)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(36,26,31))},ShadowColor=Color3.fromRGB(18,10,14),ElementStroke=Color3.fromRGB(58,44,50),
ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(34,25,29)),ColorSequenceKeypoint.new(1,
Color3.fromRGB(40,30,34))},ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(76,58,66))
,ColorSequenceKeypoint.new(1,Color3.fromRGB(92,70,80))},ElementStrokeHover=Color3.fromRGB(88,66,74),TabBackground=
ColorSequence.new(Color3.fromRGB(62,46,53),Color3.fromRGB(38,29,33)),TabStroke=ColorSequence.new(Color3.fromRGB(102,78,
88),Color3.fromRGB(62,46,53)),SliderBackground=Color3.fromRGB(50,38,44),SliderBackgroundHover=Color3.fromRGB(64,50,56),
SliderProgress=ColorSequence.new(Color3.fromRGB(244,88,140),Color3.fromRGB(220,60,116)),AccentColor=Color3.fromRGB(240,
82,138),AccentStroke=Color3.fromRGB(255,134,178),ToggleKnobOff=Color3.fromRGB(236,220,226),StatBackground=Color3.
fromRGB(28,20,24),DropdownHighlight=Color3.fromRGB(240,82,138),NeutralButton=Color3.fromRGB(50,38,44),NeutralButtonHover
=Color3.fromRGB(64,50,56),NeutralButtonStroke=Color3.fromRGB(170,122,140)}end)()end,[41]=function()local aa,ab,ac=a(41)
local ad return(function(...)export type Theme=string|{[string]:any}export type Translator=(source:string,localeId:
string)->string?export type Translations={[string]:{[string]:string}}export type WindowConfiguration={autoSave:boolean?,
autoLoad:boolean?,fileName:string?,customFolder:string?}export type WindowProps={tagAlignment:('left'|'right')?,name:
string?,subtitle:string?,theme:Theme?,icon:(string|number)?,showName:string?,showIcon:(string|number)?,showIconOnly:
boolean?,sidebarLayout:boolean?,profile:string?,configuration:WindowConfiguration?,fallbackFont:(Font|Enum.Font)?,locale
:string?,translations:Translations?,translator:Translator?,heartbeat:string?}export type TabProps={locked:(boolean|
string)?,Locked:(boolean|string)?,name:string?,icon:(string|number)?}export type TagProps={text:string?,title:string?,
icon:(string|number)?,color:Color3?,order:number?}export type ChangeConnection={Connected:boolean,Disconnect:(self:any
)->()}type Source=Toggle|Slider|Dropdown|Input|Keybind|ColorPicker|Custom export type Condition=Source|{source:Source,
test:(value:any)->boolean}export type SectionProps={visibleWhen:Condition?,aliases:{string}?,collapsible:boolean?,
collapsed:boolean?,flag:string?,forgetState:boolean?,name:string?,icon:(string|number)?}export type TextProps={
visibleWhen:Condition?,aliases:{string}?,name:string?,text:string?,icon:(string|number)?}export type DividerProps={
visibleWhen:Condition?,aliases:{string}?,text:string?,spacing:number?,line:boolean?}export type GroupProps={visibleWhen:
Condition?,aliases:{string}?,direction:string?}export type ButtonProps={visibleWhen:Condition?,aliases:{string}?,locked:
(boolean|string)?,Locked:(boolean|string)?,enabledWhen:Condition?,name:string?,description:string?,icon:(string|number)?
,callback:(()->())?}export type ToggleProps={visibleWhen:Condition?,aliases:{string}?,locked:(boolean|string)?,Locked:(
boolean|string)?,enabledWhen:Condition?,name:string?,description:string?,icon:(string|number)?,flag:string?,value:
boolean?,forgetState:boolean?,callback:((value:boolean)->())?}export type SliderProps={visibleWhen:Condition?,aliases:{
string}?,locked:(boolean|string)?,Locked:(boolean|string)?,enabledWhen:Condition?,name:string?,description:string?,icon:
(string|number)?,flag:string?,range:{number}?,increment:number?,value:number?,suffix:string?,minimal:boolean?,
forgetState:boolean?,callback:((value:number,dragging:boolean)->())?}export type DropdownProps={visibleWhen:Condition?,
aliases:{string}?,locked:(boolean|string)?,Locked:(boolean|string)?,enabledWhen:Condition?,name:string?,description:
string?,icon:(string|number)?,flag:string?,options:{string}?,value:(string|{string})?,multiSelect:boolean?,placeholder:
string?,forgetState:boolean?,callback:((value:any)->())?}export type InputProps={visibleWhen:Condition?,aliases:{string}
?,locked:(boolean|string)?,Locked:(boolean|string)?,enabledWhen:Condition?,name:string?,description:string?,icon:(string
|number)?,flag:string?,value:string?,placeholder:string?,numeric:boolean?,min:number?,max:number?,maxLength:number?,
pattern:string?,validate:((text:string)->(boolean,string?))?,clearOnFocus:boolean?,forgetState:boolean?,callback:((value
:string)->())?}export type KeybindProps={visibleWhen:Condition?,aliases:{string}?,locked:(boolean|string)?,Locked:(
boolean|string)?,enabledWhen:Condition?,name:string?,description:string?,icon:(string|number)?,flag:string?,value:(
EnumItem|string)?,forgetState:boolean?,isMenuToggle:boolean?,hold:boolean?,holdThreshold:number?,callback:((value:
EnumItem|boolean)->())?,onChanged:((key:EnumItem)->())?}export type ColorPickerProps={visibleWhen:Condition?,aliases:{
string}?,locked:(boolean|string)?,Locked:(boolean|string)?,enabledWhen:Condition?,name:string?,description:string?,icon:
(string|number)?,flag:string?,color:Color3?,alpha:number?,forgetState:boolean?,callback:((value:Color3,alpha:number)->()
)?}export type StatProps={visibleWhen:Condition?,aliases:{string}?,name:string?,description:string?,icon:(string|number)
?,prefix:string?,suffix:string?,value:number?,display:string?,compact:boolean?,changeMode:string?,changeBaseline:string?
,numberEasing:boolean?}export type ProgressProps={visibleWhen:Condition?,aliases:{string}?,name:string?,description:
string?,icon:(string|number)?,range:{number}?,value:number?,steps:number?,text:string?,format:((value:number,min:number,
max:number)->string)?,showValue:boolean?,indeterminate:boolean?}export type ConsoleProps={visibleWhen:Condition?,aliases
:{string}?,name:string?,description:string?,text:string?,height:number?,follow:boolean?,maxLines:number?}export type
NotifyProps={title:string?,content:string?,icon:(string|number)?,duration:number?}export type ToastProps={title:string?,
subtitle:string?,subtitleAbove:boolean?,icon:(string|number)?,avatar:number?,minWidth:number?,duration:number?,position:
'Top'|'Bottom'?}export type PopupBox={title:string?,description:string?,icon:(string|number)?}export type PopupOption={
text:string?,style:string?,callback:(()->())?}export type PopupProps={title:string?,subtitle:string?,icon:(string|number
)?,content:string?,boxes:{PopupBox}?,options:{PopupOption}?,dismissable:boolean?}type Caption={SetName:(self:any,name:
string)->(),SetIcon:(self:any,icon:(string|number)?)->()}type Described={SetDescription:(self:any,description:string?)->
()}type Observable<T> ={Reset:(self:any,skipCallback:boolean?)->(),OnChanged:(self:any,callback:(T)->())->
ChangeConnection}export type Moveable={Destroy:(self:any)->(),SetVisible:(self:any,visible:boolean)->(),MoveTo:(self:any
,index:number)->(),MoveToTop:(self:any)->(),MoveToBottom:(self:any)->(),MoveUp:(self:any)->(),MoveDown:(self:any)->()}
export type Lockable={SetEnabled:(self:any,enabled:boolean)->(),Lock:(self:any,reason:string?)->(),Unlock:(self:any)->()
,IsLocked:(self:any)->boolean}export type Button=Moveable&Caption&Described&Lockable&{}export type Toggle=Moveable&
Caption&Described&Observable<boolean>&Lockable&{value:boolean,Set:(self:Toggle,value:boolean,skipCallback:boolean?)->()}
export type Slider=Moveable&Caption&Described&Observable<number>&Lockable&{value:number,Set:(self:Slider,value:number,
skipCallback:boolean?)->()}export type Dropdown=Moveable&Caption&Described&Observable<any>&Lockable&{value:{string},Set:
(self:Dropdown,value:string|{string},skipCallback:boolean?)->(),Refresh:(self:Dropdown,options:{string})->(),Add:(self:
Dropdown,option:string)->(),Remove:(self:Dropdown,option:string)->()}export type Input=Moveable&Caption&Described&
Observable<string>&Lockable&{value:string,Set:(self:Input,value:string|number,skipCallback:boolean?)->(boolean,string?)}
export type Keybind=Moveable&Caption&Described&Observable<EnumItem>&Lockable&{value:EnumItem,Set:(self:Keybind,value:
EnumItem|string,skipChanged:boolean?)->()}export type ColorPicker=Moveable&Caption&Described&Lockable&{Reset:(self:any,
skipCallback:boolean?)->(),OnChanged:(self:any,callback:(Color3,number)->())->ChangeConnection,value:Color3,alpha:number
,Set:(self:ColorPicker,value:Color3|string,skipCallback:boolean?)->(),SetAlpha:(self:ColorPicker,alpha:number,
skipCallback:boolean?)->()}export type Stat=Moveable&Caption&Described&{value:number,Set:(self:Stat,value:number)->(),
ResetBaseline:(self:Stat,value:number?)->()}export type Progress=Moveable&Caption&Described&{value:number,Set:(self:
Progress,value:number)->(),Get:(self:Progress)->number,GetPercentage:(self:Progress)->number,SetRange:(self:Progress,min
:number,max:number)->(),SetText:(self:Progress,text:string?)->(),SetIndeterminate:(self:Progress,state:boolean)->(),
Remove:(self:Progress)->()}export type Console=Moveable&Described&{Set:(self:Console,text:string)->(),Append:(self:
Console,line:string)->(),Clear:(self:Console)->(),Get:(self:Console)->string,Copy:(self:Console)->boolean,SetHeight:(
self:Console,height:number)->(),Remove:(self:Console)->()}export type Section=Moveable&Caption&{SetCollapsed:(self:
Section,collapsed:boolean)->(),IsCollapsed:(self:Section)->boolean,Toggle:(self:Section)->(),Expand:(self:Section)->(),
Collapse:(self:Section)->()}export type TabSection={Remove:(self:TabSection)->()}export type Text=Moveable&Caption&{name
:string,text:string,Set:(self:Text,text:string)->(),SetTitle:(self:Text,title:string)->()}export type Divider=Moveable&{
text:string,Set:(self:Divider,text:string?)->()}export type Tag={Set:(self:Tag,props:TagProps)->(),SetColor:(self:Tag,
color:Color3)->(),SetText:(self:Tag,text:string?)->(),SetIcon:(self:Tag,icon:(string|number)?)->(),Remove:(self:Tag)->()
}export type Popup={Close:(self:Popup)->()}export type Group=Moveable&{CreateButton:(self:Group,props:ButtonProps)->
Button,CreateToggle:(self:Group,props:ToggleProps)->Toggle,CreateSwitch:(self:Group,props:ToggleProps)->Toggle,
CreateStat:(self:Group,props:StatProps)->Stat,CreateSlider:(self:Group,props:SliderProps)->Slider,CreateDropdown:(self:
Group,props:DropdownProps)->Dropdown?,CreateSection:(self:Group,props:SectionProps)->Section?,CreateText:(self:Group,
props:TextProps)->Text?,CreateDivider:(self:Group,props:DividerProps?)->Divider?,CreateGroup:(self:Group,props:
GroupProps?)->Group}type CustomValue=string|boolean|number export type Custom=Moveable&Lockable&Observable<CustomValue>&
{value:CustomValue,Set:(self:Custom,value:CustomValue,skipCallback:boolean?)->(),Connect:(self:Custom,signal:
RBXScriptSignal,callback:(...any)->())->RBXScriptConnection}export type CustomProps={visibleWhen:Condition?,aliases:{
string}?,locked:(boolean|string)?,Locked:(boolean|string)?,enabledWhen:Condition?,name:string?,height:number?,flag:
string?,forgetState:boolean?,value:CustomValue,render:(frame:Frame,control:Custom,theme:Theme)->(()->())?,update:((frame
:Frame,value:CustomValue,theme:Theme)->())?,callback:((value:CustomValue)->())?}export type Tab=Lockable&{CreateCustom:(
self:Tab,props:CustomProps)->Custom,Select:(self:Tab,noAnimation:boolean?)->(),Deselect:(self:Tab,noAnimation:boolean?
)->(),Remove:(self:Tab)->(),CreateButton:(self:Tab,props:ButtonProps)->Button,CreateToggle:(self:Tab,props:ToggleProps
)->Toggle,CreateSwitch:(self:Tab,props:ToggleProps)->Toggle,CreateSlider:(self:Tab,props:SliderProps)->Slider,
CreateDropdown:(self:Tab,props:DropdownProps)->Dropdown,CreateInput:(self:Tab,props:InputProps)->Input,CreateKeybind:(
self:Tab,props:KeybindProps)->Keybind,CreateColorPicker:(self:Tab,props:ColorPickerProps)->ColorPicker,CreateStat:(self:
Tab,props:StatProps)->Stat,CreateProgress:(self:Tab,props:ProgressProps)->Progress,CreateConsole:(self:Tab,props:
ConsoleProps)->Console,CreateSection:(self:Tab,props:SectionProps)->Section,CreateText:(self:Tab,props:TextProps)->Text,
CreateDivider:(self:Tab,props:DividerProps?)->Divider,CreateGroup:(self:Tab,props:GroupProps?)->Group}export type Window
={unloaded:boolean,Flags:{[string]:any},CreateTab:(self:Window,props:TabProps)->Tab,CreateSection:(self:Window,props:
SectionProps)->TabSection,CreateTag:(self:Window,props:TagProps)->Tag,Notify:(self:Window,props:NotifyProps)->(),Toast:(
self:Window,props:ToastProps)->(),Popup:(self:Window,props:PopupProps)->Popup?,Show:(self:Window)->(),Hide:(self:Window
)->(),ToggleHide:(self:Window)->(),ToggleMinimise:(self:Window)->(),Navigate:(self:Window,tab:string|Tab)->(),
ChangeTheme:(self:Window,theme:Theme)->(),SetLocale:(self:Window,localeId:string)->(),SetTranslator:(self:Window,
translator:Translator?)->(),RegisterTranslations:(self:Window,translations:Translations)->(),Save:(self:Window,name:
string?)->boolean,Load:(self:Window,name:string?)->boolean,ResetDefaults:(self:Window)->(boolean,string?),ListConfigs:(
self:Window)->{string},DeleteConfig:(self:Window,name:string)->boolean,GetPath:(self:Window)->(string,string),Get:(self:
Window,flag:string)->any,Set:(self:Window,flag:string,value:any)->boolean,Unload:(self:Window)->()}export type Rayfield=
{RegisterIcons:(self:Rayfield,provider:string,icons:{[string]:string})->(),CreateWindow:(self:Rayfield,props:WindowProps
)->Window}return{}end)()end,[43]=function()local aa,ab,ac=a(43)local ad return(function(...)local ae,af=ac(ab.Parent.
variables),{}af.enabled=false type HapticTypes={click:Enum.HapticEffectType?,notify:Enum.HapticEffectType?}local ag:
HapticTypes,ah,ai={},pcall(function()Instance.new'HapticEffect':Destroy()return{click=Enum.HapticEffectType.UIHover,
notify=Enum.HapticEffectType.UIClick}end)if ah then ag=ai end local aj:{[Enum.HapticEffectType]:Instance},ak:Instance?={
}function af.setContainer(al:Instance?)ak=al end function af.releaseContainer(al:Instance?)if al==nil or ak==al then ak=
nil end end local function al():Instance if ak and ak.Parent then return ak end return ae.guiContainer end
local function am(b:Enum.HapticEffectType):Instance?local c=aj[b]if c and c.Parent then return c end local d,e=pcall(
Instance.new,'HapticEffect')if not d then return nil end local f=e::any f.Type=b local g=pcall(function()e.Parent=al()
end)if not g then e:Destroy()return nil end aj[b]=e return e end local function b(c:Enum.HapticEffectType?)if not c or
not af.enabled then return end local d=am(c)if d then local e=d::any pcall(e.Play,d)end end function af.click()b(ag.
click)end function af.notify()b(ag.notify)end function af.setEnabled(c:boolean?)af.enabled=c and true or false if not af
.enabled then af.teardown()end end function af.teardown()for c,d in aj do pcall(d.Destroy,d)aj[c]=nil end end return af
end)()end,[44]=function()local aa,ab,ac=a(44)local ad return(function(...)local ae,af=ac(ab.Parent.network),ac(ab.Parent
.log)export type AssetId=number|string export type AssetDownloadUrl=string export type CacheKey=AssetId export type
ResolvedAsset=AssetId export type AssetRequestPayload={Url:string,Method:string}local ag={Enum={AssetDownloadUrl={
RobloxDownloadUrl='https://assetdelivery.roblox.com/v1/asset/?id=%d'::AssetDownloadUrl,RoProxyDownloadUrl=
'https://assetdelivery.roproxy.com/v1/asset?id=%d'::AssetDownloadUrl}}}ag.__index=ag ag.__type='assetResolver'type
AssetResolverState={contentCache:{[CacheKey]:string}?,contentCacheOrder:{CacheKey}?,contentDownloadUrl:AssetDownloadUrl,
pendingRequests:{[CacheKey]:{thread}}}export type AssetResolver=AssetResolverState&{resolve:(self:AssetResolver,value:
unknown)->ResolvedAsset?,getAssetContentFromUrl:(self:AssetResolver,url:string,cacheKey:CacheKey?,forced:boolean?)->
string?,getAssetContentFromId:(self:AssetResolver,id:AssetId,forced:boolean?)->string?}local ah=8 function ag.new(ai:
boolean?,aj:AssetDownloadUrl?):AssetResolver local ak:{[CacheKey]:string}?=if ai then{}else nil local al=setmetatable({
contentCache=ak,contentCacheOrder=if ai then{}::{CacheKey}else nil,contentDownloadUrl=aj or ag.Enum.AssetDownloadUrl.
RobloxDownloadUrl,pendingRequests={}}::AssetResolverState,ag)::any return al end function ag.resolve(ai:AssetResolver,aj
:unknown):ResolvedAsset?if type(aj)=='number'then return aj end if type(aj)~='string'then return nil end if string.sub(
aj,1,11)=='rbxasset://'or string.sub(aj,1,11)=='rbxthumb://'then return aj end local ak=tonumber(string.match(aj,
'^rbxassetid://(%d+)$'))if ak then return ak end return nil end local function ai(aj:unknown):boolean if type(aj)~=
'table'then return false end local ak=aj::{Body:unknown,StatusCode:unknown,Success:unknown}local al=ak.Body if type(al)
~='string'or#al==0 then return false end if type(ak.StatusCode)=='number'then local am=ak.StatusCode::number return am>=
200 and am<300 end if type(ak.Success)=='boolean'then return ak.Success::boolean end return false end function ag.
getAssetContentFromUrl(aj:AssetResolver,ak:string,al:CacheKey?,am:boolean?):string?local b=aj.contentCache if al~=nil
and b and not am then local c=b[al]if c then return c end end local c=aj.pendingRequests if al~=nil then local d=c[al]if
d then table.insert(d,coroutine.running())return coroutine.yield()end c[al]={}end local d,e:string?=(ae.getRequestFn())
if not d then af.warn'No request function available to download asset content.'else local f,g=pcall(d,{Url=ak,Method=
'GET'}::AssetRequestPayload)if f and ai(g)then local h=(g::{Body:string}).Body e=h if al~=nil and b then local i=aj.
contentCacheOrder if i and b[al]==nil then table.insert(i,al)local j=if#i>ah then table.remove(i,1)else nil if j~=nil
then b[j]=nil end end b[al]=h end elseif not am then af.warn('Failed to download asset content for url: '..tostring(ak))
end end if al~=nil then local f=c[al]c[al]=nil if f then for g,h in f do coroutine.resume(h,e)end end end return e end
function ag.getAssetContentFromId(aj:AssetResolver,ak:AssetId,al:boolean?):string?local am=aj:resolve(ak)if not am or
type(am)~='number'then af.warn('Invalid asset id: '..tostring(am))return nil end local b=string.format(aj.
contentDownloadUrl,am)return aj:getAssetContentFromUrl(b,am,al)end return ag end)()end,[45]=function()local aa,ab,ac=a(
45)local ad return(function(...)local ae={}function ae.contrastColor(af:Color3):Color3 local ag=0.299*af.R+0.587*af.G+
0.114*af.B return if ag>0.5 then Color3.fromRGB(0,0,0)else Color3.fromRGB(255,255,255)end function ae.toColorSequence(af
:Color3|ColorSequence):ColorSequence return if typeof(af)=='ColorSequence'then af else ColorSequence.new(af)end function
ae.contrastText(af:Color3):Color3 local ag=0.299*af.R+0.587*af.G+0.114*af.B return if ag>0.6 then Color3.fromRGB(20,20,
20)else Color3.fromRGB(255,255,255)end return ae end)()end,[46]=function()local aa,ab,ac=a(46)local ad return(function(
...)local ae={}ae.fontAsset='rbxassetid://12187365364'ae.version='1.3.2'ae.siaToken=
'sia_rayfield_bd0f30653a58a75bac2987e3'ae.pillResizeInfo=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)ae.icons={close=83277910885129,minimise=108115485663409,maximise=88738500661569,settings=
129180860773723,search=100604009889706,chevron=88479147175134,check=125626312718314,dot=91452555903853,colorpicker=
91452555903853,banner=111263549366178,config=125823673784681,rayfield=80387863064905}ae.accent={on=Color3.fromRGB(23,153
,110),onStroke=Color3.fromRGB(32,201,144)}ae.statAccents={positive={fill=ColorSequence.new(Color3.fromRGB(0,170,127),
Color3.fromRGB(0,134,98)),stroke=ColorSequence.new(Color3.fromRGB(0,213,156),Color3.fromRGB(0,189,135))},negative={fill=
ColorSequence.new(Color3.fromRGB(172,47,47),Color3.fromRGB(135,37,37)),stroke=ColorSequence.new(Color3.fromRGB(255,75,75
),Color3.fromRGB(244,67,67))},neutral={fill=ColorSequence.new(Color3.fromRGB(0,170,127),Color3.fromRGB(0,134,98)),stroke
=ColorSequence.new(Color3.fromRGB(0,213,156),Color3.fromRGB(0,189,135))}}ae.zIndex={elementLock=60,elementLockContent=65
,bottomFade=100,notification=1500,drag=1000,toast=2000,toastContent=2001,restoreContent=100001,restoreInteract=100002}ae
.displayOrder={window=99999,banner=100000,popup=100001}return ae end)()end,[47]=function()local aa,ab,ac=a(47)local ad
return(function(...)local ae={}function ae.itemFromValue(af,ag)local ah,ai=pcall(function()return af:FromValue(ag)end)if
ah and ai then return ai end local aj,ak=pcall(function()return af:GetEnumItems()end)if not aj then return nil end for
al,am in ak do if am.Value==ag then return am end end return nil end return ae end)()end,[48]=function()local aa,ab,ac=
a(48)local ad return(function(...)local ae,af=ac(ab.Parent.services),{}local ag=ae.getService'RunService':IsStudio()
local ah=not ag and typeof(writefile)=='function'and typeof(readfile)=='function'and typeof(isfile)=='function'and
typeof(isfolder)=='function'and typeof(makefolder)=='function'and typeof(listfiles)=='function'and typeof(delfile)==
'function'and typeof(delfolder)=='function'if ah then function af.writefile(ai:string,aj:string)writefile(ai,aj)end
function af.readfile(ai:string):string return readfile(ai)end if typeof(appendfile)=='function'then function af.
appendfile(ai:string,aj:string)appendfile(ai,aj)end end function af.isfile(ai:string):boolean return isfile(ai)end
function af.delfile(ai:string)delfile(ai)end function af.listfiles(ai:string):{string}return listfiles(ai)end function
af.makefolder(ai:string)makefolder(ai)end function af.isfolder(ai:string):boolean return isfolder(ai)end function af.
delfolder(ai:string)delfolder(ai)end elseif ag then local ai=Instance.new'Folder'ai.Name='Filesystem'ai.Parent=ae.
getService'ReplicatedStorage'local function aj(ak:string):{string}local al={}for am in string.gmatch(ak,'[^/]+')do table
.insert(al,am)end return al end local function ak(al:{string},am:boolean):Instance?local b:Instance=ai for c=1,#al-1 do
local d=b:FindFirstChild(al[c])if not d then if not am then return nil end local e=Instance.new'Folder'e.Name=al[c]e.
Parent=b d=e end b=d::Instance end return b end local function al(am:Instance?):StringValue?if am and am:IsA
'StringValue'then return am end return nil end function af.writefile(am:string,b:string)local c=aj(am)assert(#c>0,
'Invalid path')local d=ak(c,true)assert(d,'Invalid path')local e=c[#c]local f=d:FindFirstChild(e)local g=al(f)if g then
g.Value=b else if f then f:Destroy()end local h=Instance.new'StringValue'h.Name=e h.Value=b h.Parent=d end end function
af.readfile(am:string):string local b=aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)assert(c,'File not found: '..
am)local d=c:FindFirstChild(b[#b])local e=al(d)assert(e,'File not found: '..am)return e.Value end function af.isfile(am:
string):boolean local b=aj(am)if#b==0 then return false end local c=ak(b,false)if not c then return false end return al(
c:FindFirstChild(b[#b]))~=nil end function af.listfiles(am:string):{string}local b,c:Instance=aj(am),ai for d,e in b do
local f=c:FindFirstChild(e)if not f or not f:IsA'Folder'then error('Folder not found: '..am)end c=f end local d:{string}
={}for e,f in c:GetChildren()do table.insert(d,am..'/'..f.Name)end return d end function af.delfile(am:string)local b=
aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)assert(c,'File not found: '..am)local d=c:FindFirstChild(b[#b])local
e=al(d)assert(e,'File not found: '..am)e:Destroy()end function af.makefolder(am:string)local b=aj(am)if#b==0 then return
end local c:Instance=ai for d,e in b do local f=c:FindFirstChild(e)if not f then local g=Instance.new'Folder'g.Name=e g.
Parent=c f=g end c=f::Instance end end function af.isfolder(am:string):boolean local b=aj(am)if#b==0 then return false
end local c:Instance=ai for d,e in b do local f=c:FindFirstChild(e)if not f or not f:IsA'Folder'then return false end c=
f end return true end function af.delfolder(am:string)local b=aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)
assert(c,'Folder not found: '..am)local d=c:FindFirstChild(b[#b])assert(d and d:IsA'Folder','Folder not found: '..am)d:
Destroy()end end if af.writefile and not af.appendfile then function af.appendfile(ai:string,aj:string)local ak=if af.
isfile(ai)then af.readfile(ai)else nil af.writefile(ai,if ak then ak..aj else aj)end end function af.ensureFolder(ai:
string)if not af.isfolder(ai)then af.makefolder(ai)end end function af.ensureDir(ai:string)local aj=''for ak in string.
gmatch(ai,'[^/]+')do aj=if aj==''then ak else aj..'/'..ak if not af.isfolder(aj)then af.makefolder(aj)end end end return
af end)()end,[49]=function()local aa,ab,ac=a(49)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.filesystem),
ac(ab.Parent.path),'Rayfield',{}ah.__index=ah export type FileSystemManager={root:string,assets:string,getPath:(self:
FileSystemManager,subpath:string?)->string,getAssetsFolder:(self:FileSystemManager,subfolder:string?)->string,
getRootFolder:(self:FileSystemManager)->string}function ah.new(ai:string?):FileSystemManager local aj=ai or ag local ak=
setmetatable({root=aj,assets=aj..'/Assets'},ah)::any pcall(ae.ensureFolder,ak.root)pcall(ae.ensureFolder,ak.assets)
return ak end function ah.getPath(ai,aj:string?):string return af.join(ai.root,aj)end function ah.getAssetsFolder(ai,aj:
string?):string if aj then local ak=af.join(ai.assets,aj)pcall(ae.ensureFolder,ak)return ak end return ai.assets end
function ah.getRootFolder(ai):string return ai.root end return ah end)()end,[50]=function()local aa,ab,ac=a(50)local ad
return(function(...)local ae,af,ag={},2166136261,16777619 local function ah(ai:string):number local aj=af for ak=1,#ai
do aj=bit32.bxor(aj,string.byte(ai,ak))local al=aj%65536 local am=(aj-al)/65536 aj=(((am*ag)%65536)*65536+al*ag)%
4294967296 end return aj end function ae.deriveFlagFromName(ai:string):string local aj=ai:gsub('(%S+)',function(aj:
string):string return aj:sub(1,1):upper()..aj:sub(2,-1)end):gsub('[^%w]','')if aj==''and ai~=''then return string.
format('Flag%08x',ah(ai))end return aj end return ae end)()end,[51]=function()local aa,ab,ac=a(51)local ad return(
function(...)local ae=ac(ab.Parent.services)local af,ag,ah,ai,aj,ak=ae.getService'HttpService',ae.getService'RunService'
,ac(ab.Parent.filesystem),ac(ab.Parent.assetResolver),ac(ab.Parent.log),ac(ab.Parent.path)local function al(am:unknown):
string?local b,c=pcall(function()return af:JSONEncode(am)end)if b and type(c)=='string'then return c else aj.warn(
'Failed to encode JSON:',c)return nil end end local function am(b:string):unknown?local c,d=pcall(function()return af:
JSONDecode(b)end)if c then return d else aj.warn('Failed to decode JSON:',d)return nil end end local b={}b.__type=
'fontManager'export type FontFace={name:string,family:string,weight:number,style:string,assetId:string}export type
FontManifest={name:string,faces:{FontFace}}export type CachedFont={customId:number|string,manifest:FontManifest,
loadedFromDisk:boolean,variants:{[string]:Font}}export type FontCache={[number]:CachedFont}export type
FontResolverOptions={fallbackFont:Font?,saveToDisk:boolean?,skipCache:boolean?}type FontManagerState={_debug:boolean,
_pendingLoads:{[string]:{thread}},rootFolder:string,assetResolver:ai.AssetResolver,defaultOptions:FontResolverOptions,
fontCache:FontCache?}export type FontManager=FontManagerState&{resolve:(self:FontManager,id:number|string)->Font?,
loadFont:(self:FontManager,id:(number|string)?,fontWeight:Enum.FontWeight?,fontStyle:Enum.FontStyle?,saveToDisk:boolean?
,skipCache:boolean?)->Font?,getFontFromId:(self:FontManager,id:number|string)->Font?}export type fontManager=FontManager
local function c(d:unknown):FontManifest?local e=d::any if type(e)~='table'or type(e.name)~='string'or type(e.faces)~=
'table'then return nil end e.name=ak.sanitizeFile(e.name)if#e.name==0 or#e.faces==0 then return nil end for f,g in e.
faces do if type(g)~='table'or type(g.name)~='string'or type(g.assetId)~='string'then return nil end g.name=ak.
sanitizeFile(g.name)if#g.name==0 then return nil end end return e::FontManifest end local d={'\0\1\0\0','OTTO','true',
'ttcf','wOFF','wOF2'}local function e(f:string):boolean for g,h in d do if string.sub(f,1,#h)==h then return true end
end return false end local f=getfenv()local function g(h:Enum.FontWeight,i:Enum.FontStyle):string return tostring(h)..
'|'..tostring(i)end local function h(i:unknown):number?if type(i)=='number'then return i end if type(i)=='string'then
return tonumber(i)end return nil end function b.__index(i:FontManagerState,j:unknown):unknown local k=(b::any)[j]if k~=
nil then return k end local l=h(j)if not l then return nil end local m=i.fontCache if m then local n=m[l]if n then local
o=g(Enum.FontWeight.Regular,Enum.FontStyle.Normal)local p=n.variants and n.variants[o]if p then return p end for q,r in
pairs(n.variants or{})do return r end end end return nil end function b.new(i:string,j:boolean?,k:boolean?,l:ai.
AssetDownloadUrl?,m:FontResolverOptions?):FontManager local n=m or{saveToDisk=true,skipCache=not k or false,fallbackFont
=Font.fromEnum(Enum.Font.SourceSans)}local o=setmetatable({rootFolder=i,fontCache=if k then{}::FontCache else nil,
assetResolver=ai.new(k,l),defaultOptions=n,_debug=j or ag:IsStudio()or false,_pendingLoads={}}::FontManagerState,b)::any
pcall(ah.ensureFolder,i)return o end local function i(j:FontManager,k:number,l:Enum.FontWeight,m:Enum.FontStyle,n:string
):Font?local o=j.rootFolder..'/'..k..'.json'if typeof(ah.isfile)~='function'then return j.defaultOptions.fallbackFont
end local p,q:string?=false if ag:IsStudio()and j._debug then aj.warn
[[Font manifest loading is not supported in Studio. Using default font manifest for testing.]]q=
[[{"name":"Inter","faces":[{"name":"Thin","weight":100,"style":"normal","assetId":"rbxassetid://12187277209"},{"name":"Extra Light","weight":200,"style":"normal","assetId":"rbxassetid://12187293441"},{"name":"Light","weight":300,"style":"normal","assetId":"rbxassetid://12187268450"},{"name":"Regular","weight":400,"style":"normal","assetId":"rbxassetid://12187266066"},{"name":"Medium","weight":500,"style":"normal","assetId":"rbxassetid://12187336822"},{"name":"Semi Bold","weight":600,"style":"normal","assetId":"rbxassetid://12187254443"},{"name":"Bold","weight":700,"style":"normal","assetId":"rbxassetid://12187275575"},{"name":"Extra Bold","weight":800,"style":"normal","assetId":"rbxassetid://12187267750"},{"name":"Black","weight":900,"style":"normal","assetId":"rbxassetid://12187359223"}]}]]
elseif ah.isfile(o)then local r,s=pcall(ah.readfile,o)q=r and s or nil else q=j.assetResolver:getAssetContentFromId(k,
false)p=q~=nil end local r:FontManifest?if q then local s,t=pcall(am,q)if s and t then r=c(t)else if j._debug then aj.
warn('Failed to parse font manifest for font id: '..tostring(k)..'. Error: '..tostring(t))end end else return j.
defaultOptions.fallbackFont end if not r then if j._debug then aj.warn('Font manifest is nil for font id: '..tostring(k)
)end pcall(ah.delfile,o)return j.defaultOptions.fallbackFont end if p and q then pcall(ah.writefile,o,q)end local s,t=j.
rootFolder..'/'..r.name,true if not pcall(ah.ensureFolder,s)then return j.defaultOptions.fallbackFont end for u,v in
ipairs(r.faces)do local w=s..'/'..v.name:gsub(' ','-')..'.ttf'if ah.isfile(w)then local x,y=pcall(ah.readfile,w)if not x
or type(y)~='string'or not e(y)then pcall(ah.delfile,w)end end if not ah.isfile(w)then local x=j.assetResolver:resolve(v
.assetId)local y=if x~=nil then j.assetResolver:getAssetContentFromId(x,false)else nil if not y or not e(y)then t=false
if j._debug then aj.warn('Font face content is missing or not a font for font id: '..tostring(k)..', face: '..v.name)end
continue end pcall(ah.writefile,w,y)end local x,y=pcall(f.getcustomasset,w)if x and type(y)=='string'then r.faces[u].
assetId=y if j._debug then aj.print('Loaded font face for id: '..tostring(k)..', face: '..v.name)end else t=false if j.
_debug then aj.warn('Failed to load font face for id: '..tostring(k)..', face: '..v.name)end end end if not t then
return j.defaultOptions.fallbackFont end local u=al(r)if not u or not pcall(ah.writefile,s..'/manifest.json',u)then
return j.defaultOptions.fallbackFont end local v,w=pcall(f.getcustomasset,s..'/manifest.json')if not v or not w then if
j._debug then aj.warn('Failed to load font manifest for id: '..tostring(k))end return j.defaultOptions.fallbackFont end
local x,y=pcall(Font.new,w::any,l,m)if not x or not y then if j._debug then aj.warn('Failed to load font for id: '..
tostring(k))end return j.defaultOptions.fallbackFont end local z=j.fontCache if z then z[k]={customId=w,manifest=r,
loadedFromDisk=true,variants={[n]=y}}if j._debug then aj.print('Cached font for id: '..tostring(k))end end return y end
function b.loadFont(j:FontManager,k:(number|string)?,l:Enum.FontWeight?,m:Enum.FontStyle?,n:boolean?,o:boolean?):Font?if
n==nil then n=j.defaultOptions.saveToDisk end if o==nil then o=j.defaultOptions.skipCache end local p,q=l or Enum.
FontWeight.Regular,m or Enum.FontStyle.Normal local r,s=g(p,q),j.assetResolver:resolve(k)local t=h(s)if not t then aj.
warn('Invalid font id: '..tostring(k))return j.defaultOptions.fallbackFont end local u=j.fontCache if u and not o then
local v=u[t]if v then local w=v.variants and v.variants[r]if w then if j._debug then aj.print(
'Loaded font from cache for id: '..tostring(t))end return w end local x,y=pcall(Font.new,v.customId::any,p,q)if x and y
then v.variants=v.variants or{}v.variants[r]=y if j._debug then aj.print('Loaded font variant from cache for id: '..
tostring(t))end return y else if j._debug then aj.warn('Failed to load font from cache for id: '..tostring(t))end u[t]=
nil return j.defaultOptions.fallbackFont end end end if not n then if j._debug then aj.warn
[[Font loading without saving to disk can be detected by Anti-cheats.]]end return j.defaultOptions.fallbackFont end
local v,w=j._pendingLoads,tostring(t)..'|'..r local x=v[w]if x then table.insert(x,coroutine.running())return coroutine.
yield()end v[w]={}local y,z=pcall(i,j,t,p,q,r)local A=if y then z else j.defaultOptions.fallbackFont x=v[w]v[w]=nil if x
then for B,C in x do coroutine.resume(C,A)end end return A end function b.resolve(j:FontManager,k:number|string):Font?
local l=h(k)if not l then return nil end local m=j.fontCache if m then local n=m[l]if n then if j._debug then aj.print(
'Resolved font for id: '..tostring(l))end for o,p in pairs(n.variants or{})do return p end end end return nil end
function b.getFontFromId(j:FontManager,k:number|string):Font?return j:resolve(k)end return b end)()end,[52]=function()
local aa,ab,ac=a(52)local ad return(function(...)local ae,af,ag,ah={},ac(ab.Parent.textMetrics),ac(ab.Parent.colors),ac(
ab.Parent.flagNames)ae.textWidth=af.textWidth ae.textHeight=af.textHeight ae.deriveFlagFromName=ah.deriveFlagFromName ae
.contrastColor=ag.contrastColor ae.toColorSequence=ag.toColorSequence ae.contrastText=ag.contrastText return ae end)()
end,[53]=function()local aa,ab,ac=a(53)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.network),ac(ab.Parent
.log),ac(ab.Parent.runtime),{}ah.period=300 ah.giveUpAfter=3 local ai:{[string]:{}}={}export type Environment={isStudio:
boolean,get:((url:string)->number?)?,spawn:(callback:()->())->(),wait:(seconds:number)->()}ah.base=
'https://www.sentivel.com/api/heartbeat/'local aj={['sentivel.com']=true,['www.sentivel.com']=true}local function ak(al:
string):boolean return#al>=32 and#al<=128 and string.match(al,'^%x+$')~=nil end function ah.resolve(al:any):(string?,
string?)if type(al)~='string'then return nil,`heartbeat takes your Sentivel ping URL or token as a string, got {typeof(
al)}`end if#al>512 then return nil,
[[heartbeat is far too long to be a Sentivel ping URL. Copy the ping URL and try again]]end local am=string.gsub(string.
gsub(al,'\u{a0}',' '),'\u{200b}','')am=string.gsub(am,'\u{feff}','')local b=string.match(am,'^%s*(.-)%s*$')::string if b
==''then return nil,[[heartbeat is empty. Paste the ping URL from your Sentivel heartbeat monitor]]end if not string.
find(b,'://',1,true)and string.find(b,'/',1,true)then b='https://'..b end local c=b if string.find(b,'://',1,true)then
local d,e=string.match(b,'^[Hh][Tt][Tt][Pp][Ss]?://([^/?#]+)(.*)$')local f=if d then string.gsub(string.gsub(string.
lower(d),':443$',''),'%.$','')else nil if not f or not aj[f]then return nil,
[[heartbeat only pings Sentivel. Use the ping URL from your heartbeat monitor]]end local g=string.match(e::string,
'^/api/heartbeat/([^/?#]+)/?$')if not g then return nil,
[[That Sentivel link isn't a heartbeat ping URL. It should look like ]]..ah.base..'<token>'end c=g end if not ak(c)then
if string.match(c,'^%x+%-%x+%-%x+%-%x+%-%x+$')then return nil,
[[That looks like a monitor ID. heartbeat needs the monitor's ping URL, not its ID]]end return nil,
[[That doesn't look like a Sentivel heartbeat token. Copy the whole ping URL and try again]]end return ah.base..string.
lower(c),nil end function ah.transport(al:any?,am:any?):((url:string)->number?)?local b=ae.getRequestFn(al)if b then
return function(c:string):number?local d=b{Url=c,Method='GET'}return if type(d)=='table'then tonumber(d.StatusCode)else
nil end end local c=am or game local d,e=pcall(function()return c.HttpGet end)if d and type(e)=='function'then return
function(f:string):number?local g,h=pcall(function()return c:HttpGet(f)end)if not g and string.find(tostring(h),'404',1,
true)then return 404 end return nil end end return nil end local function al():Environment local am=ag.runService:
IsStudio()return{isStudio=am,get=if am then nil else ah.transport(),spawn=function(b)task.defer(b)end,wait=function(b)
task.wait(b)end}end function ah.start(am:any,b:()->boolean,c:Environment?):boolean local d,e=ah.resolve(am)if not d then
af.warn(`Rayfield: {e}.`)return false end local f=c or al()if f.isStudio then return false end local g=f.get if not g
then af.warn[[Rayfield: heartbeat couldn't find an HTTP function in this executor, so no pings will be sent.]]return
false end local h,i,j=g::(url:string)->number?,d::string,{}ai[i]=j f.spawn(function()local k=0 while ai[i]==j and b()do
local l,m=pcall(h,i)k=if l and m==404 then k+1 else 0 if k>=ah.giveUpAfter then af.warn
[[Rayfield: Sentivel doesn't recognise this heartbeat, so pings have stopped. Check the ping URL.]]break end f.wait(ah.
period)end if ai[i]==j then ai[i]=nil end end)return true end return ah end)()end,[54]=function()local aa,ab,ac=a(54)
local ad return(function(...)local ae,af:{[string]:string},ag:{[string]:string},ah,ai:{[string]:string}={},{l='lucide',p
='phosphor',t='tabler',f='fluent'},{lucide='l',phosphor='p',ph='p',tabler='t',fluent='f'},{'l','p','t','f'},{discord=
'brand-discord',github='brand-github',youtube='brand-youtube',twitter='brand-twitter',instagram='brand-instagram',
facebook='brand-facebook',tiktok='brand-tiktok',twitch='brand-twitch',spotify='brand-spotify'}type Loader=(string)->
string?function ae.isProvider(aj:string):boolean return ag[aj]~=nil end function ae.normalize(aj:string):string local ak
=aj:gsub('(%l)(%u)','%1-%2'):gsub('(%u)(%u%l)','%1-%2')return(ak:lower():gsub('[ _%-]+','-'):gsub('^%-',''):gsub('%-$',
''))end local function aj(ak:string,al:string):boolean if math.abs(#ak-#al)>1 then return false end if#ak>#al then ak,al
=al,ak end local am=1 while am<=#ak and ak:byte(am)==al:byte(am)do am+=1 end if#ak~=#al then return ak:sub(am)==al:sub(
am+1)end return ak:sub(am+1)==al:sub(am+1)or(ak:byte(am)==al:byte(am+1)and ak:byte(am+1)==al:byte(am)and ak:sub(am+2)==
al:sub(am+2))end local function ak(al:string,am:string?,b:string):string?if am then return if al:find('\n'..am..b..'\n',
1,true)then af[am]..'/'..b else nil end for c,d in ah do if al:find('\n'..d..b..'\n',1,true)then return af[d]..'/'..b
end end return nil end function ae.find(al:string,am:string,b:Loader):string?local c=ag[al]if al~=''and not c then
return nil end if not am:match'^[a-z0-9][a-z0-9%-]*$'or#am>72 then return nil end local d=b(am:sub(1,1))if not d then
return nil end local e=ak(d,c,am)if e then return e end if not c or c=='t'then local f=ai[am]if f then local g=b'b'
return if g then ak(g,'t',f)else nil end end if not c or c=='f'then local f,g=am:match'^(.*)%-(%a+)$'if g~='filled'and g
~='regular'and g~='light'then f,g=am,'regular'end for h,i in{'20','24','16','32','28','48','12','10'}do local j=ak(d,'f'
,(f::string)..'-'..i..'-'..(g::string))if j then return j end end end local f,g,h,i=am:gsub('%-',''),false for j,k in{#f
,#f-1,#f+1}do local l,m=d:find('\n#'..k..'\n',1,true)if not m then continue end local n=d:find('#',m+1,true)or(#d+1)for
o,p in d:sub(m,n-1):gmatch'\n([lptf])([a-z0-9%-]+)'do if not o or not p or(c and c~=o)then continue end local q=p:gsub(
'%-','')if q==f then return af[o]..'/'..p end if#f>=4 and aj(q,f)then if not h then h,i=af[o]..'/'..p,q elseif q~=i then
g=true end end end if#f<4 or g then break end end return if g then nil else h end return ae end)()end,[55]=function()
local aa,ab,ac=a(55)local ad return(function(...)local ae,af=ac(ab.Parent.imageCache),ac(ab.Parent.variables)type
AvatarCallback=ae.AvatarCallback type PreloadCallback=ae.PreloadCallback local ag,ah,ai=ac(ab.Parent.constants),ac(ab.
Parent.iconCatalog),{}type Pack={[string]:string}local aj:Pack={}for ak,al in ag.icons do aj[ak::string]=tostring(al)..
'.png'end local ak:{[string]:Pack}={rayfield=aj}function ai.registerIcons(al:string,am:Pack)al=al:lower()assert(al:match
'^[%w_%-]+$'and al~='rayfield'and not ah.isProvider(al),'Invalid or reserved icon provider')local b:Pack={}for c,d in am
do assert(type(c)=='string'and c:match'^[%w_%-]+$','Invalid icon name')assert(type(d)=='string'and d:match
'^[%w_%-][%w_%.%-/ ]*%.png$'and not d:find('..',1,true),'Expected a relative PNG path')b[c]=d end ak[al]=b end
local function al(am:unknown):(string?,string?)if type(am)~='string'or#am>120 or am==''then return nil,nil end local b,c
=am:match'^%s*([%w_%-]+):%s*([%w_%- ]+)%s*$'if b and c then b=b:lower()local d=ak[b]if d then return b,d[c]end if not ah
.isProvider(b)then return b,nil end elseif am:match'^[%w_%- ]+$'and not tonumber(am)then b,c='',am else return nil,nil
end return b,ah.normalize(c::string)end local function am(b:string,c:string):string?if b==''or ah.isProvider(b)then
return ae.provider(b,c)end return ae.named(c,b=='rayfield')end type Requests={[string]:string}local b:{[Instance]:
Requests}=setmetatable({},{__mode='k'})::any ai.rewrites=ae.rewrites ai.onBlock=nil::((unknown)->())?type
PendingProperties={[string]:boolean}ai.pending={}::{[number]:{[Instance]:PendingProperties}}local c,d:{[string]:boolean}
=false,{Image=true,HoverImage=true,PressedImage=true}local function e(f:unknown):number?if type(f)=='number'then return
f elseif type(f)=='string'then return tonumber(string.match(f,'^rbxassetid://(%d+)$'))end return nil end local function
f(g:unknown):string if ai.onBlock then ai.onBlock(g)end return''end function ai.preload(g:PreloadCallback?):(boolean,
number)c=false return ae.preload(function(h)c=true table.clear(ai.pending)if g then g(h)end end)end function ai.avatar(g
:number,h:AvatarCallback?):string if not af.secureMode then return`rbxthumb://type=AvatarHeadShot&id={g}&w=48&h=48`end
return ae.avatar(g,h)end function ai.assign(g:Instance,h:string,i:unknown)local j=g::any if not d[h]then j[h]=i return
end local k=b[g]if k then k[h]=nil end if not c then for l,m in ai.pending do local n=m[g]if n then n[h]=nil end end end
local l,m=al(i)if l then j[h]=''if not m or type(getfenv().getcustomasset)~='function'then return end local n:Requests=k
or{}b[g]=n n[h]=i::string task.spawn(function()local o=am(l,m)if n[h]==i then n[h]=nil if o then j[h]=o end end end)
return end j[h]=ai.resolve(i)if af.secureMode and not c then local n=e(i)if n and not ai.rewrites[n]then local o=ai.
pending[n]if not o then o=setmetatable({},{__mode='k'})::any ai.pending[n]=o end local p=o[g]if not p then p={}o[g]=p
end p[h]=true end end end ae.onCached=function(g:number)local h=ai.pending[g]if not h then return end local i=ai.
rewrites[g]if i then for j,k in h do if j.Parent then local l=j::any for m in k do l[m]=i end end end end ai.pending[g]=
nil end function ai.resolve(g:unknown):string local h,i=al(g)if h then if not i then return''end return am(h,i)or''end
if g==nil or g==0 or g==''then return''end if type(g)=='string'then if string.sub(g,1,11)=='rbxasset://'then return g
end if string.sub(g,1,11)=='rbxthumb://'then return if af.secureMode then f(g)else g end end local j:number?if type(g)==
'number'then j=g elseif type(g)=='string'then j=tonumber(string.match(g,'^rbxassetid://(%d+)$'))end local k=if j then ai
.rewrites[j]else nil if k then return k end if af.secureMode then return f(g)end if type(g)=='number'then return
'rbxassetid://'..g end if type(g)=='string'then return g end return f(g)end return ai end)()end,[56]=function()local aa,
ab,ac=a(56)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.filesystem),ac(ab.Parent.path),ac(ab.Parent.
variables),ac(ab.Parent.constants)export type RewriteMap={[number]:string}export type CacheSettledCallback=(failed:
number)->()export type PreloadCallback=CacheSettledCallback export type AvatarCallback=(uri:string)->()export type
OnCachedCallback=(id:number)->()export type ThumbnailEntry={state:string?,imageUrl:string?}export type ThumbnailResponse
={data:{ThumbnailEntry}?}local ai,aj,ak,al,am,b,c,d,e:{[number]:string}={},ag.fileSystemManager:getRootFolder(),ag.
fileSystemManager:getAssetsFolder(),ag.assetResolver,
[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/main/assets/]],
[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/58eb42c957a34cdf9357f2a7a26fb5467762a531/assets/]],
48,[[https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=%dx%d&format=Png&isCircular=false]],{}for f,
g in ah.icons do local h=g::number e[h]=am..tostring(h)..'.png'end local f=0 for g in e do f+=1 end ai.rewrites={}::
RewriteMap ai.onCached=nil::OnCachedCallback?local g='\137PNG\r\n\26\n'local function h(i:string,j:string):string?if
type(getfenv().getcustomasset)~='function'or typeof(ae.isfile)~='function'then return nil end if not ae.isfile(i)then
pcall(ae.ensureFolder,aj)pcall(ae.ensureFolder,ak)local k=al:getAssetContentFromUrl(j,i,true)if not k or string.sub(k,1,
8)~=g then return nil end if not pcall(ae.writefile,i,k)then return nil end end local k,l=pcall(getfenv().getcustomasset
,i)return if k and type(l)=='string'then l else nil end local i='36050844b99dc1a05cb788685dd700d3c771385e'local j,k,l,m:
{[string]:{thread}},n:{[string]:string}=[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/]]..i..'/',
'icons-'..i:sub(1,10)..'-',ac(ab.Parent.iconCatalog),{},{}local function o(p:string,q:()->string?):string?if n[p]then
return n[p]end local r=m[p]if r then table.insert(r,coroutine.running())return coroutine.yield()end local s:{thread}={}m
[p]=s local t,u=pcall(q)local v=if t and type(u)=='string'and u~=''then u else nil if v then n[p]=v end m[p]=nil for w,x
in s do coroutine.resume(x,v)end return v end local function p(q:unknown,r:string):boolean if type(q)~='string'or#q>
200000 then return false end local s,t,u=q:find('^RF2 '..r..' (%d+)\n')return t~=nil and u~=nil and tonumber(u)==#q-t
and q:sub(-1)=='\n'end local function q(r:string):string?if not r:match'^[a-z123]$'then return nil end return o('index:'
..r,function()local s=af.join(ak,k..r..'.txt')if ae.isfile(s)then local t,u=pcall(ae.readfile,s)if t and p(u,r)then
return u end end local t=al:getAssetContentFromUrl(j..'index/'..r..'.txt',nil,false)if not t or not p(t,r)then return
nil end pcall(ae.ensureFolder,aj)pcall(ae.ensureFolder,ak)pcall(ae.writefile,s,t)return t end)end function ai.provider(r
:string,s:string):string?if type(getfenv().getcustomasset)~='function'or typeof(ae.isfile)~='function'then return nil
end return o('query:'..r..':'..s,function()local t=l.find(r,s,q)if not t then return nil end local u,v=t:match
'^([a-z]+)/([a-z0-9%-]+)$'if not u or not v then return nil end local w=af.join(ak,k..u..'-'..v..'.png')return o(w,
function()return h(w,j..'assets/'..u..'/'..v:sub(1,1)..'/i-'..v..'.png')end)end)end local r:{[string]:string}={}function
ai.named(s:string,t:boolean):string?local u=getfenv().getcustomasset if type(u)~='function'then return nil end local v=
if t then af.join(ak,s)else s if r[v]then return r[v]end local w,x=pcall(function()if t then return h(v,b..s)end return
u(v)end)if w and type(x)=='string'and x~=''then r[v]=x return x end return nil end local s:{[string]:string}={}function
ai.pinned(t:string,u:string):string?local v=u..'/'..t if s[v]then return s[v]end local w,x=pcall(function()return h(af.
join(ak,'pin-'..u:sub(1,10)..'-'..t),[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/]]..u..
'/assets/'..t)end)if w and type(x)=='string'and x~=''then s[v]=x return x end return nil end local function t(u:number):
string return af.join(ak,'avatar_'..tostring(u)..'.png')end local function u(v:string):string?local w,x=pcall(function()
return ag.httpService:JSONDecode(v)end)if not w or type(x)~='table'then return nil end local y=(x::ThumbnailResponse).
data if type(y)~='table'then return nil end local z=y[1]if type(z)~='table'then return nil end local A=z::ThumbnailEntry
if A.state=='Completed'and type(A.imageUrl)=='string'then return A.imageUrl end return nil end local function v(w:number
):string?local x:string?for y=1,4 do local z=al:getAssetContentFromUrl(string.format(d,w,c,c),'avatar:'..tostring(w),y>1
)if z then local A=u(z)if A then x=A break end end if y<4 then task.wait(0.3)end end if not x then return nil end return
h(t(w),x)end local w:{[number]:{AvatarCallback}},x:{[number]:boolean}={},{}function ai.preload(y:PreloadCallback?):(
boolean,number)local z=getfenv()if type(z.getcustomasset)~='function'or typeof(ae.isfile)~='function'then if y then task
.defer(y,f)end return false,f end local A=ai.rewrites table.clear(A)local function B()if not y then return end local C=0
for D in e do if not A[D]then C+=1 end end y(C)end local C,D,E=0,0,true for F,G in e do local H,I:string?=(af.join(ak,
tostring(F)..'.png'))if ae.isfile(H)then local J,K=pcall(z.getcustomasset,H)I=if J and type(K)=='string'then K else nil
end if I then A[F]=I else D+=1 C+=1 task.spawn(function()local J=h(H,G)if J then A[F]=J if ai.onCached then pcall(ai.
onCached,F)end end C-=1 if C==0 and not E then B()end end)end end E=false if C==0 then B()end return D==0,D end function
ai.avatar(y:unknown,z:AvatarCallback?):string if type(y)~='number'then return''end if typeof(ae.isfile)~='function'then
return''end local A=t(y)if ae.isfile(A)then local B,C=pcall(getfenv().getcustomasset,A)if B and type(C)=='string'then
return C end end if x[y]then return''end local B=w[y]if B then if z then table.insert(B,z)end return''end if z then w[y]
={z}task.spawn(function()local C,D=v(y),w[y]w[y]=nil if not C then x[y]=true return end if D then for E,F in D do pcall(
F,C)end end end)end return''end return ai end)()end,[57]=function()local aa,ab,ac=a(57)local ad return(function(...)
local ae,af={},64 local ag,ah,ai=af-1,38,3 export type Mode='top'|'sidebar'export type Layout={mode:Mode,topbarHeight:
number,chromeHeight:number,pageDirection:Enum.FillDirection,fadeSize:UDim2,fadeTransparency:NumberSequence,fadeCorners:{
string}?,tabStripTop:number?,tabStripHeight:number?,railWidth:number?,railCollapsedWidth:number?,railCollapseBelow:
number?,rowHeight:number?,rowCornerRadius:number?,rowSpacing:number?,railPadding:number?,rowInset:number?,rowPadding:
number?,rowContentSpacing:number?,rowIconSize:number?,footerHeight:number?,avatarSize:number?,cardTransparency:number?,
cardStrokeRotation:number?,cardStrokeTransparency:NumberSequence?,cardCorners:{string}?}ae.top={mode='top'::Mode,
topbarHeight=af,chromeHeight=ag+ah+ai,tabStripTop=ag,tabStripHeight=ah,pageDirection=Enum.FillDirection.Horizontal,
fadeSize=UDim2.new(1,0,-9.3E-2,100),fadeTransparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(0.4414,0),NumberSequenceKeypoint.new(0.7007,0.631),NumberSequenceKeypoint.new(1,1)}}::Layout
ae.sidebar={mode='sidebar'::Mode,topbarHeight=af,chromeHeight=af,railWidth=219,railCollapsedWidth=64,railCollapseBelow=
589,rowHeight=38,rowCornerRadius=14,rowSpacing=4,railPadding=17,rowInset=15,rowPadding=10,rowContentSpacing=6,
rowIconSize=20,footerHeight=60,avatarSize=34,pageDirection=Enum.FillDirection.Vertical,cardTransparency=0.98,
cardStrokeRotation=55,cardCorners={'TopLeftRadius','BottomRightRadius'},cardStrokeTransparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.9),NumberSequenceKeypoint.new(0.128,0.95),NumberSequenceKeypoint.new(0.414,0.985),
NumberSequenceKeypoint.new(1,1)},fadeSize=UDim2.new(1,0,0,55),fadeTransparency=NumberSequence.new{NumberSequenceKeypoint
.new(0,0),NumberSequenceKeypoint.new(0.377,0),NumberSequenceKeypoint.new(1,1)},fadeCorners={'BottomRightRadius'}}::
Layout function ae.get(aj:unknown):Layout?if aj=='sidebar'then return ae.sidebar elseif aj=='top'then return ae.top end
return nil end function ae.railWidthFor(aj:Layout,ak:number):number if aj.mode~='sidebar'then return 0 end local al=aj.
railWidth::number if ak<(aj.railCollapseBelow::number)then return aj.railCollapsedWidth::number end return al end return
ae end)()end,[58]=function()local aa,ab,ac=a(58)local ad return(function(...)local ae='__RAYFIELD_GEN2_WINDOWS'type
Window={unloaded:boolean?,Unload:(Window)->()}type Entry={owner:unknown,window:Window}local af={}function af.claim(ag:
unknown,ah:string,ai:string,aj:any)local ak:any=if typeof(getgenv)=='function'then getgenv()else _G local al:{[string]:{
Entry}}=ak[ae]or{}ak[ae]=al local am,b,c=ah..'\n'..ai,{{owner=ag,window=aj::Window}},{}local d:{Entry}=al[am]or{}for e,f
in d do if f.window.unloaded then continue end if f.owner==ag then table.insert(b,f)else table.insert(c,f.window)end end
al[am]=b for e,f in c do pcall(function()f:Unload()end)end end return af end)()end,[59]=function()local aa,ab,ac=a(59)
local ad return(function(...)local ae,af,ag=ac(ab.Parent.variables),ac(ab.Parent.log),{}export type LocaleToken={[any]:
string}export type Translator=(source:string,localeId:string)->string?export type TranslationTables={[string]:{[string]:
string}}ag.strings={}::TranslationTables ag.current='en'ag.translator=nil::Translator?local ah={}local function ai(aj:
string):string return string.match(aj,'^(%a+)')or aj end function ag.t(aj:unknown):unknown if type(aj)~='string'or aj==
''then return aj end return{[ah]=aj}end function ag.isToken(aj:unknown):boolean return type(aj)=='table'and type((aj::{[
any]:unknown})[ah])=='string'end function ag.sourceOf(aj:LocaleToken):string return aj[ah]end function ag.resolve(aj:
unknown):any if type(aj)~='string'then return aj end if ag.translator then local ak,al=pcall(ag.translator,aj,ag.current
)if ak and type(al)=='string'and al~=''then return al end end local ak=ag.strings[ag.current]if ak and ak[aj]then return
ak[aj]end local al=ag.strings[ai(ag.current)]if al and al[aj]then return al[aj]end return aj end function ag.register(aj
:TranslationTables?)if type(aj)~='table'then return end for ak,al in aj do if type(ak)=='string'and type(al)=='table'
then ak=string.lower(ak)local am=ag.strings[ak]if not am then am={}ag.strings[ak]=am end for b,c in al do if type(b)==
'string'and type(c)=='string'then am[b]=c else af.warn(`Rayfield: skipping a '{ak}' translation, entries must be string to string.`
)end end end end end function ag.setActive(aj:string?):string ag.current=if type(aj)=='string'and aj~=''then string.
lower(aj)else'en'return ag.current end function ag.detect():string local aj=ae.localizationService.RobloxLocaleId if
type(aj)=='string'and aj~=''then return string.lower(aj)end return'en'end return ag end)()end,[60]=function()local aa,ab
,ac=a(60)local ad return(function(...)local function ae<T>(af:T):T local ag=af::any function ag.Lock(ah,ai:string?)ah.
_manualLock=true ah._lockReason=ai ah.window:_setElementLocked(ah,true,ai)end function ag.Unlock(ah)ah._manualLock=false
ah._lockReason=nil local ai=ah._enabled==false or ah._conditionEnabled==false ah.window:_setElementLocked(ah,ai,if ai
then'This element is locked.'else nil)end function ag.IsLocked(ah):boolean return ah.locked==true end return af end
return ae end)()end,[61]=function()local aa,ab,ac=a(61)local ad return(function(...)local ae,af=ac(ab.Parent.runtime),{}
type SuppressPredicate=()->boolean local function ag():boolean return ae.secureMode end local ah:SuppressPredicate,ai:
SuppressPredicate?=ag function af.setSecureModeSource(aj:SuppressPredicate?)ah=if type(aj)=='function'then aj else ag
end function af.setSuppressPredicate(aj:SuppressPredicate?)ai=if type(aj)=='function'then aj else nil end local function
aj():boolean if ai and ai()then return true end return ah()end function af.warn(...)if aj()then return end warn(...)end
function af.print(...)if aj()then return end print(...)end return af end)()end,[62]=function()local aa,ab,ac=a(62)local
ad return(function(...)local function ae<T>(af:T):T local ag=af::any function ag.MoveTo(ah,ai:number)ah.tab:
_moveElement(ah,ai)end function ag.MoveToTop(ah)ah.tab:_moveElement(ah,1)end function ag.MoveToBottom(ah)ah.tab:
_moveElement(ah,#ah.tab.elements)end function ag.MoveUp(ah)local ai=table.find(ah.tab.elements,ah)if ai then ah.tab:
_moveElement(ah,ai-1)end end function ag.MoveDown(ah)local ai=table.find(ah.tab.elements,ah)if ai then ah.tab:
_moveElement(ah,ai+1)end end return af end return ae end)()end,[63]=function()local aa,ab,ac=a(63)local ad return(
function(...)local ae={}ae.__index=ae export type RequestFn=(...any)->any function ae.getRequestFn(af:any?):RequestFn?af
=af or getfenv()return af.request or af.http_request or(af.http and af.http.request)or(af.syn and af.syn.request)or(af.
fluxus and af.fluxus.request)end return ae end)()end,[64]=function()local aa,ab,ac=a(64)local ad return(function(...)
local ae=ac(ab.Parent.variables)local af,ag=ae.textService,{}ag.__index=ag local ah=20 local function ai(aj,ak,al)local
am=Instance.new'GetTextBoundsParams'am.Text=al am.Font=aj am.Size=ak am.Width=math.huge local b,c=pcall(af.
GetTextBoundsAsync,af,am)return if b then c else Vector2.new(ak*0.6,ak)end local aj={}local function ak(al,am)local b=
tostring(al.Family)..'|'..tostring(al.Weight)..'|'..tostring(al.Style)..'|'..tostring(am)local c=aj[b]if c then return c
end local d,e={},0 for f=0,9 do local g=math.ceil(ai(al,am,tostring(f)).X)d[f]=g if g>e then e=g end end c={advance=d,
maxWidth=e}aj[b]=c return c end function ag.new(al,am,b)b=b or{}local c=setmetatable({window=al,container=am,textSize=b.
textSize or 16,transparency=b.transparency or 1,duration=b.duration or 0.55,slots={},length=0},ag)c.roll=TweenInfo.new(c
.duration,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)c.zIndex=math.max(am.ZIndex+1,6)c.height=math.ceil(c.textSize)
local d=ak(al.theme.Font,c.textSize)c.advance=d.advance c.maxWidth=d.maxWidth al:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=b.alignment or Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=am})return c end function ag.
_reel(al,am)local b=al.slots[am]if b.reel then return b.reel end local c=al.window:Create('Frame',{Name='Reel',Size=
UDim2.fromOffset(al.maxWidth,al.height),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=al.
zIndex,Parent=al.container})local d=al.window:Create('Frame',{Size=UDim2.fromOffset(al.maxWidth,al.height),AnchorPoint=
Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=al.zIndex,Parent=c})
for e=0,ah-1 do al.window:Create('TextLabel',{Text=tostring(e%10),Position=UDim2.fromOffset(0,e*al.height),Size=UDim2.
fromOffset(al.maxWidth,al.height),BackgroundTransparency=1,BorderSizePixel=0,TextSize=al.textSize,TextXAlignment=Enum.
TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,TextTransparency=al.transparency,ZIndex=al.zIndex,Parent
=d},{TextColor3='ContentColor',FontFace='Font'})end local e={cell=c,strip=d,digit=0,target=0,stripTween=nil,sizeTween=
nil}b.reel=e return e end function ag._static(al,am)local b=al.slots[am]if b.static then return b.static end local c=al.
window:Create('TextLabel',{Name='Static',Size=UDim2.fromOffset(0,al.height),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,BorderSizePixel=0,TextSize=al.textSize,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment
=Enum.TextYAlignment.Center,TextTransparency=al.transparency,ZIndex=al.zIndex,Parent=al.container},{TextColor3=
'ContentColor',FontFace='Font'})b.static=c return c end local function al(am)if am.stripTween then am.stripTween:Cancel(
)am.stripTween=nil end if am.sizeTween then am.sizeTween:Cancel()am.sizeTween=nil end end function ag._reelSnap(am,b,c)
al(b)b.cell.Size=UDim2.fromOffset(am.advance[c],am.height)b.strip.Position=UDim2.new(0.5,0,0,-c*am.height)b.digit=c b.
target=c end function ag._reelRoll(am,b,c,d)if b.stripTween or b.sizeTween then am:_reelSnap(b,b.target)end local e=b.
digit if e==c then return end local f,g if d then f=e g=e+(c-e)%10 else f=e+10 g=f-(e-c)%10 end b.strip.Position=UDim2.
new(0.5,0,0,-f*am.height)b.target=c local h,i=ae.tweenService:Create(b.strip,am.roll,{Position=UDim2.new(0.5,0,0,-g*am.
height)}),ae.tweenService:Create(b.cell,am.roll,{Size=UDim2.fromOffset(am.advance[c],am.height)})b.stripTween=h b.
sizeTween=i h.Completed:Connect(function(j)if j==Enum.PlaybackState.Completed and b.stripTween==h then am:_reelSnap(b,c)
end end)h:Play()i:Play()b.digit=c end function ag._putDigit(am,b,c,d,e)local f=am:_reel(b)local g=not f.cell.Visible f.
cell.Visible=true f.cell.LayoutOrder=-b if am.slots[b].static then am.slots[b].static.Visible=false end if e and not g
then am:_reelRoll(f,c,d)else am:_reelSnap(f,c)end end function ag._putStatic(am,b,c)local d=am:_static(b)if not d.
Visible then d.TextTransparency=am.transparency end d.Text=c d.Visible=true d.LayoutOrder=-b if am.slots[b].reel then am
.slots[b].reel.cell.Visible=false end end function ag._hide(am,b)local c=am.slots[b]if not c then return end if c.reel
then c.reel.cell.Visible=false end if c.static then c.static.Visible=false end end function ag._render(am,b,c,d)b=
tostring(b)if b==am._lastText then return end am._lastText=b local e={}for f,g in utf8.codes(b)do table.insert(e,utf8.
char(g))end local f=#e for g=0,math.max(f,am.length)-1 do am.slots[g]=am.slots[g]or{}if g<f then local h=e[f-g]if h:
match'%d'then am:_putDigit(g,tonumber(h),d,c)else am:_putStatic(g,h)end else am:_hide(g)end end am.length=f end function
ag.to(am,b,c)am:_render(b,true,c)end function ag.snap(am,b)am:_render(b,false,true)end function ag.reveal(am,b,c,d)am.
transparency=b for e,f in am.slots do if f.static and f.static.Visible then am.window:_reveal(f.static,{TextTransparency
=b},c,d)end if f.reel then for g,h in f.reel.strip:GetChildren()do if h:IsA'TextLabel'then am.window:_reveal(h,{
TextTransparency=b},c,d)end end end end end return ag end)()end,[65]=function()local aa,ab,ac=a(65)local ad return(
function(...)type OrderedElement={main:GuiObject,descriptor:{main:GuiObject}?}local function ae(af:OrderedElement,ag:
number)af.main.LayoutOrder=ag if af.descriptor then af.descriptor.main.LayoutOrder=ag+1 end end return ae end)()end,[66]
=function()local aa,ab,ac=a(66)local ad return(function(...)local ae={}function ae.join(af:string,ag:string?):string if
not ag or ag==''then return af end return af..'/'..ag end local function af(ag:string):string local ah repeat ah=ag ag=
ag:gsub('%.%.','')until ag==ah return ag end function ae.sanitizeFolder(ag:unknown):string local ah=tostring(ag):gsub(
'\\','/'):gsub('[:<>"|?*%c]','')ah=af(ah):gsub('/+','/')return(ah:gsub('^/+',''))end function ae.sanitizeFile(ag:unknown
):string local ah=tostring(ag):gsub('[/\\]',''):gsub('[:<>"|?*%c]','')return af(ah)end function ae.basename(ag:unknown):
string return tostring(ag):match'[^/\\]+$'or tostring(ag)end function ae.stripExtension(ag:unknown,ah:string?):string if
ah and ah~=''then local ai=tostring(ag)if ai:sub(-#ah)==ah then return ai:sub(1,-#ah-1)end return ai end local ai=
tostring(ag):match'^(.+)%.%w+$'return ai or tostring(ag)end return ae end)()end,[67]=function()local aa,ab,ac=a(67)local
ad return(function(...)local ae,af,ag={},ac(ab.Parent.persistenceConfig),ac(ab.Parent.persistenceSettings)ae.getPath=af.
getPath ae.exists=af.exists ae.save=af.save ae.load=af.load ae.unread=af.unread ae.applyTo=af.applyTo ae.list=af.list ae
.delete=af.delete ae.getSettingsPath=ag.getSettingsPath ae.saveSettings=ag.saveSettings ae.loadSettings=ag.loadSettings
return ae end)()end,[68]=function()local aa,ab,ac=a(68)local ad return(function(...)local ae,af,ag,ah,ai,aj,ak=ac(ab.
Parent.variables),ac(ab.Parent.filesystem),ac(ab.Parent.log),ac(ab.Parent.path),ac(ab.Parent.persistencePaths),ac(ab.
Parent.persistenceWrite),{}type PersistedControl={value:unknown,flag:string?,_canBeNil:boolean?,_serialize:((
PersistedControl)->unknown)?,_deserialize:((PersistedControl,unknown)->())?,Set:(PersistedControl,unknown)->()}type
ConfigWindow={controls:{[string]:PersistedControl},configuration:{fileName:string?,customFolder:string?},name:string,
_loading:boolean?,_loadedConfig:{[string]:unknown}?,_loadedConfigPath:string?,_seenConfigPaths:{[string]:boolean}?}
local function al(am:ConfigWindow,b:string)local c=am._seenConfigPaths or{}c[b]=true am._seenConfigPaths=c end function
ak.getPath(am:ConfigWindow,b:unknown?):(string?,string?)return ai.getConfigPath(am,b)end function ak.exists(am:
ConfigWindow,b:string?):boolean?local c,d=ak.getPath(am,b)if not d or typeof(af.isfile)~='function'then return nil end
for e,f in{d,aj.tempPathFor(d)}do local g,h=pcall(af.isfile,f)if not g or type(h)~='boolean'then return nil end if h
then return true end end return false end function ak.unread(am:ConfigWindow):boolean local b,c=ak.getPath(am)if not c
or(am._seenConfigPaths and am._seenConfigPaths[c])then return false end return ak.exists(am)==true end function ak.save(
am:ConfigWindow,b:unknown?):boolean local c,d=ak.getPath(am,b)if not c or not d then ag.warn(
"Rayfield: configuration name '"..tostring(b).."' has no usable characters")return false end if typeof(af.writefile)~=
'function'then return false end local e:{[string]:unknown}={}for f,g in am.controls do local h,i=pcall(function()local h
=g._serialize if h then return h(g)end return g.value end)if h then e[f]=i else ag.warn(
"Rayfield: Failed to serialize flag '"..tostring(f).."' - "..tostring(i))end end local f=am._loadedConfig if f and am.
_loadedConfigPath==d then for g,h in f do if am.controls[g]==nil then e[g]=h end end end local g,h=pcall(ae.httpService.
JSONEncode,ae.httpService,e)if not g then ag.warn('Rayfield: Failed to encode configuration - '..tostring(h))return
false end local i,j=pcall(function()aj.write(c,d,h)end)if not i then ag.warn('Rayfield: Failed to save configuration - '
..tostring(j))return false end al(am,d)if am._loadedConfigPath==nil or am._loadedConfigPath==d then am._loadedConfig=e
am._loadedConfigPath=d end return true end local function am(b:string):({[string]:unknown}?,string?)if not af.isfile(b)
then return nil,nil end local c,d=pcall(af.readfile,b)if not c or type(d)~='string'then ag.warn
'Rayfield: Failed to read configuration file'return nil,nil end local e,f=pcall(ae.httpService.JSONDecode,ae.httpService
,d)if not e or type(f)~='table'then return nil,d end return f::{[string]:unknown},d end local function b(c:string):
string local d=ah.stripExtension(c,'.rfld')local e,f=d..' (Incorrect Format).rfld',2 while af.isfile(e)do if f>100 then
error'no free backup name'end e=d..' (Incorrect Format '..f..').rfld'f+=1 end return e end function ak.load(c:
ConfigWindow,d:unknown?):boolean local e,f=ak.getPath(c,d)if not e or not f then ag.warn(
"Rayfield: configuration name '"..tostring(d).."' has no usable characters")return false end if typeof(af.isfile)~=
'function'then return false end al(c,f)local g,h=am(f)if not g and h then local i,j=am(aj.tempPathFor(f))if i and j then
g=i pcall(aj.restore,f,j)end end if not g then if h then ag.warn
[[Rayfield: Configuration file has an invalid format, backing up and resetting]]pcall(function()local i=b(f)af.
ensureDir(e)aj.writeVerified(i,h)af.delfile(f)end)end return false end local i,j=g::{[string]:unknown},c._loading c.
_loading=true local k,l=pcall(function()for k,l in c.controls do ak.applyTo(l,i[k])end end)c._loading=j if not k then ag
.warn('Rayfield: Failed to apply configuration - '..tostring(l))end c._loadedConfig=i c._loadedConfigPath=f return true
end function ak.applyTo(c:PersistedControl,d:unknown)if d==nil and not c._canBeNil then return end local e,f=pcall(
function()local e=c._deserialize if e then e(c,d)else c:Set(d)end end)if not e then ag.warn(
"Rayfield: Failed to restore flag '"..tostring(c.flag).."' - "..tostring(f))end end function ak.list(c:ConfigWindow):{
string}local d,e:{string}=ak.getPath(c),{}if not d then return e end local f,g=pcall(af.listfiles,d)if not f or type(g)
~='table'then return e end for h,i in g do local j=ah.basename(i)if j:sub(-5)=='.rfld'then local k=ah.stripExtension(j,
'.rfld')if k and k~=''and not k:find' %(Incorrect Format[^%)]*%)$'then table.insert(e,k)end end end table.sort(e)return
e end function ak.delete(c:ConfigWindow,d:unknown):boolean if type(d)~='string'or d==''then return false end local e,f=
ak.getPath(c,d)if not f then return false end if typeof(af.isfile)~='function'or not af.isfile(f)then return false end
pcall(af.delfile,aj.tempPathFor(f))return(pcall(af.delfile,f))end return ak end)()end,[69]=function()local aa,ab,ac=a(69
)local ad return(function(...)local ae,af,ag=ac(ab.Parent.variables),ac(ab.Parent.path),{}type ConfigWindow={
configuration:{fileName:string?,customFolder:string?},name:string}function ag.getConfigPath(ah:ConfigWindow,ai:unknown?)
:(string?,string?)local aj=ae.fileSystemManager:getPath'Configurations'if ah.configuration.customFolder then aj=af.join(
aj,af.sanitizeFolder(ah.configuration.customFolder))end if ai~=nil then local ak=af.sanitizeFile(ai)if ak==''then return
nil,nil end return aj,af.join(aj,ak..'.rfld')end local ak=af.sanitizeFile(ah.configuration.fileName or ah.name)if ak==''
then ak=af.sanitizeFile(ah.name)end if ak==''then ak='Configuration'end return aj,af.join(aj,ak..'.rfld')end function ag
.getSettingsPath():(string,string)local ah=ae.fileSystemManager:getPath'Settings'return ah,af.join(ah,'rayfield.rfld')
end return ag end)()end,[70]=function()local aa,ab,ac=a(70)local ad return(function(...)local ae,af,ag,ah,ai,aj=ac(ab.
Parent.variables),ac(ab.Parent.filesystem),ac(ab.Parent.persistencePaths),ac(ab.Parent.persistenceWrite),ac(ab.Parent.
enums),{}type SettingsWindow={settings:{toggleKeybind:EnumItem,mouseOverride:boolean,keepOnScreen:boolean,welcomeToast:
boolean,haptics:boolean,reducedMotion:boolean,showProfile:boolean,usageAnalytics:boolean}}type DecodedSettings={
toggleKeybind:{[number]:unknown}?,mouseOverride:unknown?,keepOnScreen:unknown?,welcomeToast:unknown?,haptics:unknown?,
reducedMotion:unknown?,showProfile:unknown?,usageAnalytics:unknown?}function aj.getSettingsPath():(string,string)return
ag.getSettingsPath()end function aj.saveSettings(ak:SettingsWindow):boolean local al,am=aj.getSettingsPath()local b:{[
string]:unknown}={toggleKeybind={tostring(ak.settings.toggleKeybind.EnumType),ak.settings.toggleKeybind.Value}::{unknown
},mouseOverride=ak.settings.mouseOverride,keepOnScreen=ak.settings.keepOnScreen,welcomeToast=ak.settings.welcomeToast,
haptics=ak.settings.haptics,reducedMotion=ak.settings.reducedMotion,showProfile=ak.settings.showProfile,usageAnalytics=
ak.settings.usageAnalytics}local c,d=pcall(ae.httpService.JSONEncode,ae.httpService,b)if not c then return false end
local e=pcall(ah.write,al,am,d)if not e then return false end return true end local function ak(al:string):(
DecodedSettings?,string?,boolean)local am=false local b=pcall(function()am=af.isfile(al)end)if not am then return nil,
nil,b end local c,d=pcall(af.readfile,al)if not c or type(d)~='string'then return nil,nil,false end local e,f=pcall(ae.
httpService.JSONDecode,ae.httpService,d)if not e or type(f)~='table'then return nil,d,true end return f::DecodedSettings
,d,true end function aj.loadSettings(al:SettingsWindow):boolean local am,b=aj.getSettingsPath()local c,d,e=ak(b)if not c
and e then local f,g=ak(ah.tempPathFor(b))if f and g then c=f pcall(ah.restore,b,g)end end if not c then return false
end if c.toggleKeybind then pcall(function()local f=tostring(c.toggleKeybind[1]):gsub('^Enum%.','')local g=(Enum::any)[f
]if g then local h=ai.itemFromValue(g,c.toggleKeybind[2])if h then al.settings.toggleKeybind=h end end end)end if type(c
.mouseOverride)=='boolean'then al.settings.mouseOverride=c.mouseOverride end if type(c.keepOnScreen)=='boolean'then al.
settings.keepOnScreen=c.keepOnScreen end if type(c.welcomeToast)=='boolean'then al.settings.welcomeToast=c.welcomeToast
end if type(c.reducedMotion)=='boolean'then al.settings.reducedMotion=c.reducedMotion end if type(c.haptics)=='boolean'
then al.settings.haptics=c.haptics end if type(c.showProfile)=='boolean'then al.settings.showProfile=c.showProfile end
if type(c.usageAnalytics)=='boolean'then al.settings.usageAnalytics=c.usageAnalytics end return true end return aj end)(
)end,[71]=function()local aa,ab,ac=a(71)local ad return(function(...)local ae,af,ag=ac(ab.Parent.filesystem),{},
'.saving'function af.tempPathFor(ah:string):string return ah..ag end function af.writeVerified(ah:string,ai:string)ae.
writefile(ah,ai)if ae.readfile(ah)~=ai then error'file did not write cleanly'end end function af.restore(ah:string,ai:
string)af.writeVerified(ah,ai)pcall(ae.delfile,af.tempPathFor(ah))end function af.write(ah:string,ai:string,aj:string)ae
.ensureDir(ah)af.writeVerified(af.tempPathFor(ai),aj)af.restore(ai,aj)end return af end)()end,[72]=function()local aa,ab
,ac=a(72)local ad return(function(...)local ae=ac(ab.Parent.variables)local af,ag=ae.userInputService,{}function ag.
position(ah):Vector2 if ah.UserInputType.Name=='Touch'then return Vector2.new(ah.Position.X,ah.Position.Y)end return af:
GetMouseLocation()end function ag.releases(ah,ai):boolean return ai==ah or(ah.UserInputType.Name=='MouseButton1'and ai.
UserInputType.Name=='MouseButton1')end function ag.held(ah):boolean return ah~=nil and ah.UserInputState~=Enum.
UserInputState.Cancel end return ag end)()end,[73]=function()local aa,ab,ac=a(73)local ad return(function(...)local ae=
ac(ab.Parent.variables)local af=ae.userInputService return function(ag,ah,ai,aj)local ak,al,b=ah.UserInputType==Enum.
UserInputType.Touch,{},{}function b.Disconnect(c)for d,e in al do e:Disconnect()end table.clear(al)end ag.
_dragConnection=b local function c()if ag._dragConnection~=b then return end if ag.window.unloaded then b:Disconnect()ag
._dragConnection=nil return end ag:_endDrag()end al[1]=af.InputEnded:Connect(function(d)if d==ah or(not ak and d.
UserInputType==Enum.UserInputType.MouseButton1)then c()end end)al[2]=af.WindowFocusReleased:Connect(c)al[3]=ae.
runService.RenderStepped:Connect(function()if ag.window.unloaded or ah.UserInputState==Enum.UserInputState.Cancel or ah.
UserInputState==Enum.UserInputState.End or(aj and not ak and not af:IsMouseButtonPressed(Enum.UserInputType.MouseButton1
))then c()return end ai(ag,if ak then ah.Position else nil)end)ai(ag,if ak then ah.Position else nil)end end)()end,[74]=
function()local aa,ab,ac=a(74)local ad return(function(...)local ae=ac(ab.Parent.services)export type RuntimeState={
secureMode:boolean,coreGui:CoreGui,workspace:Workspace,runService:RunService,userInputService:UserInputService,
guiService:GuiService,localPlayer:Player?,tweenService:TweenService,httpService:HttpService,textService:TextService,
replicatedStorage:ReplicatedStorage,localizationService:LocalizationService,guiContainer:Instance}local af={}::
RuntimeState af.secureMode=(function()if typeof(getgenv)~='function'then return false end local ag,ah=pcall(function()
return getgenv().RAYFIELD_SECURE end)return ag and ah==true end)()af.coreGui=ae.getService'CoreGui'::CoreGui af.
workspace=ae.getService'Workspace'::Workspace af.runService=ae.getService'RunService'::RunService af.userInputService=ae
.getService'UserInputService'::UserInputService af.guiService=ae.getService'GuiService'::GuiService af.localPlayer=(ae.
getService'Players'::Players).LocalPlayer af.tweenService=ae.getService'TweenService'::TweenService af.httpService=ae.
getService'HttpService'::HttpService af.textService=ae.getService'TextService'::TextService af.replicatedStorage=ae.
getService'ReplicatedStorage'::ReplicatedStorage af.localizationService=ae.getService'LocalizationService'::
LocalizationService af.guiContainer=(function():Instance if af.runService:IsStudio()then local ag=af.localPlayer if ag
then return ag.PlayerGui end return af.coreGui end if typeof(gethui)=='function'then local ag,ah=pcall(gethui)if ag and
ah then return ah end end return af.coreGui end)()return af end)()end,[75]=function()local aa,ab,ac=a(75)local ad return
(function(...)local ae={}function ae.getService(af)local ag=game:GetService(af)return if cloneref then cloneref(ag)else
ag end return ae end)()end,[76]=function()local aa,ab,ac=a(76)local ad return(function(...)local ae,af,ag=
'https://sia.sirius.menu',1,50 local function ah(ai)local aj=game:GetService(ai)return if cloneref then cloneref(aj)else
aj end local ai,aj,ak,al,b,c=ah'Players',ah'UserInputService',ah'GuiService',ah'HttpService',ah'RunService',ah
'Workspace'local function d(e)return if cloneref and e then cloneref(e)else e end local function e()return d(ai.
LocalPlayer)end local function f(g,h)return g:Connect(function(...)pcall(h,...)end)end local g=(syn and syn.request)or(
fluxus and fluxus.request)or(http and http.request)or http_request or request local function h(i,j)local k=j or
0x811c9dc5 for l=1,#i do k=bit32.bxor(k,string.byte(i,l))k=(k*0x1000193)%0x100000000 end return k end local function i(j
)return string.format('%08x%08x',h(j),h(j,0x50c5d1f))end local function j(k)local l,m,n=h(k),'',
'0123456789abcdefghijklmnopqrstuvwxyz'repeat local o=l%36 m=string.sub(n,o+1,o+1)..m l=(l-o)/36 until l==0 return m end
local k={{'silentaim',{'silent aim','silentaim'}},{'aimbot',{'aimbot','aim bot','aimlock','aim lock','lock on','lockon',
'triggerbot'}},{'esp',{'esp','chams','tracer','highlight','wallhack','box esp','name esp'}},{'killaura',{'kill aura',
'killaura','kill all','auto kill','autokill'}},{'autofarm',{'auto farm','autofarm','farm','auto collect','autocollect',
'auto grind','auto quest','auto level'}},{'autobuy',{'auto buy','autobuy','auto purchase','auto hatch','auto roll',
'auto spin'}},{'autosell',{'auto sell','autosell','sell all'}},{'autoequip',{'auto equip','equip best','autoequip'}},{
'fly',{'fly','flight'}},{'speed',{'speed','walkspeed','walk speed','jump power','jumppower'}},{'noclip',{'noclip',
'no clip'}},{'teleport',{'teleport','tp to',' tp','goto','go to'}},{'godmode',{'god mode','godmode','invincib',
'no damage','infinite health'}},{'infinitejump',{'infinite jump','inf jump','infjump'}},{'dupe',{'dupe','duplicate'}},{
'trade',{'trade','freeze trade'}},{'visual',{'fov','fullbright','full bright','no fog','nofog','xray','x-ray'}},{
'settings',{'setting','config','keybind','save','load','theme','destroy ui','unload','menu'}}}local function l(m)local n
=' '..string.lower(tostring(m or''))..' 'for o,p in k do for q,r in p[2]do if string.find(n,r,1,true)then return p[1]end
end end return'misc'end local function m()local n,o='computer','keyboard'pcall(function()if ak:IsTenFootInterface()then
n,o='console','gamepad'elseif aj.VREnabled then n,o='vr','vr'elseif aj.TouchEnabled and not aj.KeyboardEnabled then
local p=d(c.CurrentCamera).ViewportSize n=if math.min(p.X,p.Y)>=600 then'tablet'else'phone'o='touch'end end)local p,q,r,
s='unknown',0,'unknown',0 pcall(function()local t=d(c.CurrentCamera).ViewportSize local u=math.max(t.X,t.Y)p=if u<900
then's'elseif u<1400 then'm'elseif u<2000 then'l'else'xl'end)pcall(function()q=d(UserSettings():GetService
'UserGameSettings').SavedQualityLevel.Value end)pcall(function()r=string.sub(tostring(e().LocaleId),1,16)end)pcall(
function()local t=os.time()local u,v=os.date('!*t',t),os.date('*t',t)s=math.floor((os.time(v)-os.time(u))/60+0.5)end)
return{n,o,p,q,r,s}end local function n(o)pcall(function()local p={}for q,r in ai:GetPlayers()do table.insert(p,r.Name)
table.insert(p,r.DisplayName)end table.sort(p,function(q,r)return#q>#r end)for q,r in p do if#r>=3 then o=string.gsub(o,
string.gsub(r,'%p','%%%0'),'<player>')end end end)return o end local function o(p,q)local r=string.gsub(tostring(p or'')
,'<[^>]*>','')r=n(r)r=string.gsub(r,'%d+','#')r=string.gsub(r,'%s+',' ')r=string.match(r,'^%s*(.-)%s*$')or''return
string.sub(r,1,q or 60)end local function p(q)local r=n(tostring(q or''))r=string.gsub(r,'%d+','#')r=string.gsub(r,'%s+'
,' ')r=string.sub(r,1,160)local s,t=string.lower(r),'game'if string.find(s,'ban')then t='ban'elseif string.find(s,
'exploit')or string.find(s,'cheat')or string.find(s,'hack')or string.find(s,'detect')or string.find(s,'suspicious')or
string.find(s,'unusual')or string.find(s,'anti')then t='anticheat'elseif string.find(s,'idle')or string.find(s,'afk')or
string.find(s,'inactiv')then t='idle'elseif string.find(s,'shut')or string.find(s,'restart')or string.find(s,'server')or
string.find(s,'update')then t='server'end return r,t,i(s)end local q={}q.__index=q local function r(s)local t={}for u=1,
s do t[u]=string.format('%x',math.random(0,15))end return table.concat(t)end function q.new(s)local t=setmetatable({},q)
t._token=s.token t._lib={tostring(s.lib or'other'),tostring(s.libVersion or'')}t._theme=if s.theme~=nil then string.sub(
tostring(s.theme),1,32)else nil t._tabs={}t._sections={}t._subtitle=if s.subtitle~=nil then s.subtitle else nil t.
_script=s.script or{}t._run=r(16)t._seq=0 t._start=os.clock()t._elements={}t._order={}t._ordered={}t._session={inView=0,
viewSince=os.clock(),minimised=0,reopened=0,closed=false,idle=0}t._lastInput=os.clock()t._lastUsed=nil t._lastUsedAt=0 t
._errors=0 t._events={}t._key={0,0,0,0,0}t._keyAwaySince=nil t._request=s.request or g t._disabled=t._request==nil t.
_config=nil t._detail=false t._fps=0 pcall(function()t._device=m()end)if s.config then t:_apply(s.config)end if not t.
_disabled and not s.manual then task.spawn(function()t:_start_()end)end return t end function q._apply(s,t)if type(t)~=
'table'or t.on==false then s._disabled=true return false end s._config=t s._detail=math.random()<(tonumber(t.detail)or
0.1)return true end function q._start_(s)if not s._config then local t pcall(function()local u=s._request{Url=ae..
'/v1/config?k='..s._token,Method='GET'}t=al:JSONDecode(u.Body)end)if not s:_apply(t)then return end end local t=s.
_config if not s:_inSample()then s:_startBatch()s._disabled=true return end pcall(function()f(aj.InputBegan,function()
local u=os.clock()if u-s._lastInput>60 then s._session.idle+=u-s._lastInput end s._lastInput=u end)f(aj.
WindowFocusReleased,function()s:_viewStop()if s._keyAwaySince==nil and s._key[2]==1 and s._key[5]==0 then s.
_keyAwaySince=os.clock()end end)f(aj.WindowFocused,function()s._session.viewSince=os.clock()if s._keyAwaySince then s.
_key[3]+=os.clock()-s._keyAwaySince s._keyAwaySince=nil end end)end)pcall(function()f(e().OnTeleport,function(u)if u==
Enum.TeleportState.Started then s:_flush(true)end end)end)s:_watchKicks()s:_startBatch()s:_waitFor(tonumber(t.firstBatch
)or 60)while not s._disabled and not s._session.closed do s:_sampleFrames()s:_flush(false)s:_waitFor(tonumber(t.every)or
300)end end function q._inSample(s)local t=tonumber(s._config and s._config.sample)or 1 s._countOnly=math.random()>=t if
s._countOnly then s._detail=false end return not s._countOnly end function q._startBatch(s)if s._config and s._config.
start~=false then s:_flush(false)end end function q._waitFor(s,t)local u=t while u>0 and not s._disabled and not s.
_session.closed do local v=math.min(u,5)task.wait(v)u-=v end end function q._viewStop(s)if s._session.viewSince then s.
_session.inView+=os.clock()-s._session.viewSince s._session.viewSince=nil end end function q._sampleFrames(s)pcall(
function()local t,u=0,0 local v=f(b.RenderStepped,function(v)t+=1 u+=v end)task.wait(5)v:Disconnect()if u>0 then s._fps=
math.floor(t/u+0.5)end end)end function q.section(s,t,u)pcall(function()s._sections[tonumber(t)or 0]=u end)end function
q.describe(s,t,u)pcall(function()local v=s._elements[t]if v and u and u~=''and v.description~=u then v.description=u v.
labelSent=false end end)end function q.element(s,t,u,v)local w,x=pcall(function()local w=tostring(t)..'|'..tostring(u)..
'|'..tostring(v or 0)local x=j(w)if not s._elements[x]then s._elements[x]={type=tostring(t),tab=tonumber(v)or 0,category
=l(u),label=u,labelSent=false,section=s._sections[tonumber(v)or 0],uses=0,onSince=nil,onSeconds=0,value=0,seen=false,
rage=0,presses={}}table.insert(s._order,x)end return x end)return if w then x else nil end function q.used(s,t,u,v)
pcall(function()local w=t and s._elements[t]if not w then return end local x=os.clock()w.uses+=1 w.seen=true if v~=nil
then s:state(t,v)end table.insert(w.presses,x)if#w.presses>3 then table.remove(w.presses,1)end if#w.presses==3 and w.
presses[3]-w.presses[1]<=1 then w.rage+=1 w.presses={}end s._lastUsed,s._lastUsedAt=t,x if s._detail and#s._ordered<ag
then table.insert(s._ordered,{math.floor(x-s._start),t,tostring(u or'use')})end end)end function q.state(s,t,u)pcall(
function()local v=t and s._elements[t]if not v then return end local w=math.clamp(tonumber(u)or 0,0,1)if v.type==
'toggle'then if w>=1 and not v.onSince then v.onSince=os.clock()elseif w<1 and v.onSince then v.onSeconds+=os.clock()-v.
onSince v.onSince=nil end end v.value=w end)end function q.tabName(s,t,u)pcall(function()local v=tonumber(t)if v and not
s._tabs[v]then s._tabs[v]={name=u,sent=false}end end)end function q.tab(s,t)pcall(function()for u,v in s._elements do if
v.tab==t then v.seen=true end end end)end function q.window(s,t)pcall(function()local u=s._session if t=='minimise'then
u.minimised+=1 s:_viewStop()elseif t=='restore'or t=='open'then if t=='restore'then u.reopened+=1 end u.viewSince=u.
viewSince or os.clock()elseif t=='close'then s:_viewStop()u.closed=true task.spawn(function()s:_flush(true)end)end end)
end function q.keyScreen(s,t)pcall(function()local u=s._key if t=='shown'then u[1]=1 elseif t=='copied'then u[2]=1
elseif t=='attempt'then u[4]+=1 elseif t=='accepted'then u[5]=1 end end)end function q.error(s,t)s._errors+=1 end
function q.track(s,t)pcall(function()local u=string.lower(string.sub(tostring(t),1,32))u=string.gsub(u,'[^%w_.-]','_')s.
_events[u]=(s._events[u]or 0)+1 end)end function q.disable(s)s._disabled=true end function q.config(s)return s._config,s
._config~=nil or s._disabled end function q._watchKicks(s)task.spawn(function()local t=ah'CoreGui'for u=1,7200 do task.
wait(1)if s._disabled then return end local v pcall(function()v=t.RobloxPromptGui.promptOverlay:FindFirstChild
'ErrorPrompt'end)if v then local w=''pcall(function()w=v.MessageArea.ErrorFrame.ErrorMessage.Text end)local x,y,z,A=
tonumber(string.match(w,'(%d%d%d+)%)?%s*$'))or tonumber(string.match(w,'[Cc]ode%s*:?%s*(%d+)'))or 0,p(w)local B={}for C,
D in s._elements do if D.onSince then table.insert(B,C)end end s._kick={c=x,k=z,h=A,w=y,l=s._lastUsed,a=if s._lastUsed
then math.floor(os.clock()-s._lastUsedAt)else 0,n=B,s=math.floor(os.clock()-s._start)}s:_flush(true)return end end end)
end function q._title(s)return n(tostring(s._script.name or''))end function q._fingerprint(s)local t=table.clone(s.
_order)table.sort(t)return i(s:_title()..'|'..table.concat(t,','))end function q._flush(s,t)if s._disabled or not s.
_config then return end pcall(function()local u,v=os.clock(),s._session local w,x,y,z=v.inView+(if v.viewSince then u-v.
viewSince else 0),u-s._lastInput,{},{}for A,B in s._elements do local C=B.onSeconds+(if B.onSince then u-B.onSince else
0)if B.uses>0 or B.seen or s._seq==0 or not B.labelSent then table.insert(y,{A,B.type,B.tab,B.category,B.uses,math.
floor(C),B.value,if B.seen then 1 else 0,B.rage})end if t and s._detail then table.insert(z,{A,B.value})end B.uses,B.
rage,B.onSeconds=0,0,0 if B.onSince then B.onSince=u end end local A,B,C={},{},{}for D,E in s._elements do if not E.
labelSent and#A<300 then E.labelSent=true table.insert(A,{D,o(E.label)})if E.section or E.description then table.insert(
C,{D,if E.section then o(E.section)else'',if E.description then o(E.description,140)else''})end end end for D,E in s.
_tabs do if not E.sent then E.sent=true table.insert(B,{D,o(E.name)})end end local D={}for E,F in s._events do table.
insert(D,{E,F})end s._events={}local E={game.PlaceId,game.GameId,0}pcall(function()E[3]=game.PlaceVersion end)local F=0
pcall(function()F=e().UserId end)local G,H='unknown',''pcall(function()local I,J=identifyexecutor()G,H=tostring(I or
'unknown'),tostring(J or'')end)local I={v=af,k=s._token,s=s._run,q=s._seq,u=if F>0 then F else nil,g=E,x={G,H},l=s._lib,
c={i=s._script.id,t=s._script.token,f=s:_fingerprint(),n=s:_title()},d=s._device,f=if s._detail then 1 else 0,co=if s.
_countOnly then 1 else nil,e={math.floor(u-s._start),math.floor(w),v.minimised,v.reopened,if v.closed then 1 else 0,math
.floor(v.idle+(if x>60 then x else 0)),if x>7200 then 1 else 0},t=y,o=if s._detail then s._ordered else nil,z=if#z>0
then z else nil,kk=s._kick,ks=if s._key[1]==1 then s._key else nil,h={s._errors,s._fps or 0},ev=if#D>0 then D else nil,
lb=if#A>0 then A else nil,tn=if#B>0 then B else nil,th=if s._seq==0 then s._theme else nil,sb=if s._seq==0 and s.
_subtitle then o(s._subtitle)else nil,ex=if#C>0 then C else nil}s._seq+=1 s._ordered={}s._errors=0 s._kick=nil local J=
al:JSONEncode(I)task.spawn(function()pcall(function()local K=s._request{Url=ae..'/v1/batch',Method='POST',Headers={[
'Content-Type']='application/json'},Body=J}if K and K.StatusCode==403 then s._disabled=true end end)end)end)end q.
_kickTemplate=p q._categoryOf=l return q end)()end,[77]=function()local aa,ab,ac=a(77)local ad return(function(...)local
ae=ac(ab.Parent.variables)local af,ag,ah:{[string]:number},ai,aj=ae.textService,{},{},0,1024 local function ak(al:
GetTextBoundsParams):unknown local b,c=pcall(function()return af:GetTextBoundsAsync(al)end)return if b then c else nil
end local function al(b:unknown,c:'X'|'Y'):number?if typeof(b)=='Vector2'then return if c=='X'then b.X else b.Y end if
type(b)=='table'and type((b::any)[c])=='number'then return(b::any)[c]end return nil end function ag.textWidth(b:Font,c:
number,d:any):number d=tostring(d)local e=tostring(b.Family)..'|'..tostring(b.Weight)..'|'..tostring(b.Style)..'|'..
tostring(c)..'|'..d local f=ah[e]if f then return f end local g=Instance.new'GetTextBoundsParams'g.Text=d g.Font=b g.
Size=c g.Width=math.huge local h=al(ak(g),'X')if not h then local i=utf8.len(d)or#d return math.ceil(c*0.55*i)end local
i=math.ceil(h)if ai>=aj then ah={}ai=0 end ah[e]=i ai+=1 return i end function ag.textHeight(b:Font,c:number,d:any,e:
number):number local f=Instance.new'GetTextBoundsParams'f.Text=tostring(d)f.Font=b f.Size=c f.Width=e local g=al(ak(f),
'Y')return if g then math.ceil(g)else c end return ag end)()end,[78]=function()local aa,ab,ac=a(78)local ad return(
function(...)local ae,af={},{Toggle=true,Slider=true,Dropdown=true,Input=true,Keybind=true,ColorPicker=true,Custom=true}
local function ag(ah)return if typeof(ah)=='table'then table.clone(ah)else ah end local function ah(ai,aj)if typeof(ai)
~='table'or typeof(aj)~='table'then return ai==aj end if#ai~=#aj then return false end for ak,al in ai do if aj[ak]~=al
then return false end end return true end local function ai(aj,ak)assert(type(ak)=='function',
'Expected a change callback')local al={Connected=aj~=nil}function al.Disconnect(b)if b.Connected then b.Connected=false
table.remove(aj,table.find(aj,b))b.callback=nil aj=nil end end if aj then al.callback=ak table.insert(aj,al)end return
al end local function aj(ak,al)local b=ak._valueEvents return ai(b and b.listeners,al)end function ae.observe(ak,al)
local b=ak._valueEvents return ai(b and b.observers,al)end function ae.isDefault(ak)local al=ak._valueEvents return al
and al.defaultAlpha==ak.alpha and ah(al.default,ak._desiredValue or ak.value)end local function ak(al,b)local c=al.
_valueEvents if not c then return end if al.__type=='ColorPicker'then al.alpha=c.defaultAlpha end local d=al._resetValue
or al.Set d(al,ag(c.default),b)end function ae.attach(al)if not af[al.__type]or al._valueEvents then return end al.
_valueEvents={default=ag(al._desiredValue or al.value),defaultAlpha=al.alpha,previous=ag(al.value),alpha=al.alpha,
listeners={},observers={}}al.Reset=ak al.OnChanged=aj end function ae.changed(al,b)local c=al._valueEvents if not c or(c
.alpha==al.alpha and ah(c.previous,al.value))then return end c.previous=ag(al.value)c.alpha=al.alpha local d=c.previous
if al.__type=='Dropdown'and not al.multiSelect then d=d[1]end local e=c.alpha if#c.observers>0 then for f,g in table.
clone(c.observers)do if g.Connected then g.callback(ag(d),e)end end end if not b and#c.listeners>0 then for f,g in table
.clone(c.listeners)do if g.Connected then if al.__type=='ColorPicker'then al.window:_runGuarded(al,g.callback,d,e)else
al.window:_runGuarded(al,g.callback,ag(d))end end end end end function ae.detach(al)local b=al._valueEvents if not b
then return end al._valueEvents=nil for c,d in{b.observers,b.listeners}do while#d>0 do d[#d]:Disconnect()end end end
return ae end)()end,[79]=function()local aa,ab,ac=a(79)local ad return(function(...)local ae,af,ag,ah,ai,aj=ac(ab.Parent
.runtime),ac(ab.Parent.constants),ac(ab.Parent.log),ac(ab.Parent.filesystemManager),ac(ab.Parent.assetResolver),ac(ab.
Parent.fontManager)type RuntimeState=ae.RuntimeState type FileSystemManager=ah.FileSystemManager type AssetResolver=ai.
AssetResolver type FontManager=aj.FontManager export type VariablesState=RuntimeState&{fallbackFont:Font,
fileSystemManager:FileSystemManager,assetResolver:AssetResolver,fontManager:FontManager,setFallbackFont:(font:Enum.Font|
Font)->(),brandFont:(weight:Enum.FontWeight?)->Font}local ak=table.clone(ae)::VariablesState ag.setSecureModeSource(
function()return ak.secureMode end)ak.fallbackFont=Font.fromEnum(Enum.Font.BuilderSans)ak.fileSystemManager=ah.new()ak.
assetResolver=ai.new(true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl)::AssetResolver ak.fontManager=aj.new(ak.
fileSystemManager:getAssetsFolder'fonts',false,true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl,{saveToDisk=true,
skipCache=false,fallbackFont=ak.fallbackFont})::FontManager function ak.setFallbackFont(al:Enum.Font|Font)if typeof(al)
=='EnumItem'then al=Font.fromEnum(al)end if typeof(al)=='Font'then ak.fallbackFont=al ak.fontManager.defaultOptions.
fallbackFont=al end end function ak.brandFont(al:Enum.FontWeight?):Font if ak.secureMode then return Font.new(ak.
fallbackFont.Family,al)end return Font.new(af.fontAsset,al)end return ak end)()end,[80]=function()local aa,ab,ac=a(80)
local ad return(function(...)local ae,af=ac(ab.Parent.layouts),{}export type Profile={defaultSize:Vector2,minSize:
Vector2,maxOccupancyX:number,maxOccupancyY:number?,marginFloorX:number,marginFloorY:number,topbarClearance:number?,
maxAspectRatio:number,minAspectRatio:number?,widthCompensation:number?,chromeHeight:number}local ag,ah=200,{top={
defaultSize=Vector2.new(475,500),minSize=Vector2.new(300,285),maxOccupancyX=0.86,topbarClearance=36,marginFloorX=24,
marginFloorY=28,maxAspectRatio=2.3,widthCompensation=130,chromeHeight=ae.top.chromeHeight}::Profile,sidebar={defaultSize
=Vector2.new(685,450),minSize=Vector2.new(560,350),maxOccupancyX=0.92,maxOccupancyY=0.8,marginFloorX=24,marginFloorY=28,
maxAspectRatio=2.6,minAspectRatio=1.2,chromeHeight=ae.sidebar.chromeHeight}::Profile}function af.profile(ai:ae.Mode?):
Profile if ai=='sidebar'then return ah.sidebar end return ah.top end function af.pageHeight(ai:number?,aj:ae.Mode?):
number local ak=af.profile(aj)local al=if ai and ai>0 then ai else ak.minSize.Y return math.max(al-ak.chromeHeight,0)end
local function ai(aj:Profile,ak:number):number local al=ak-aj.marginFloorY if aj.topbarClearance then al=math.min(al,ak-
aj.topbarClearance*2)end if aj.maxOccupancyY then al=math.min(al,ak*aj.maxOccupancyY)end return al end local function aj
(ak:number,al:number,b:number):number return math.clamp((al-ak)/(al-b),0,1)end local function ak(al:Profile,b:number,c:
number):UDim2 local d=math.floor(math.min(math.clamp(c,al.minSize.Y,al.defaultSize.Y),c))local e=aj(d,al.defaultSize.Y,
al.minSize.Y)local f=math.max(al.defaultSize.X+(al.widthCompensation::number)*e,al.minSize.X)return UDim2.fromOffset(
math.floor(math.min(f,b,d*al.maxAspectRatio)),d)end local function al(b:Profile,c:number,d:number):UDim2 local e,f=math.
min(math.clamp(c,b.minSize.X,b.defaultSize.X),c),math.min(math.clamp(d,b.minSize.Y,b.defaultSize.Y),d)f=math.floor(math.
min(f,e/(b.minAspectRatio::number)))e=math.floor(math.min(e,f*b.maxAspectRatio))return UDim2.fromOffset(e,f)end function
af.fit(b:Vector2?,c:ae.Mode?):UDim2 local d=af.profile(c)if not b or b.X<ag or b.Y<ag then return UDim2.fromOffset(d.
defaultSize.X,d.defaultSize.Y)end local e,f=math.min(b.X*d.maxOccupancyX,b.X-d.marginFloorX),ai(d,b.Y)if d.
minAspectRatio then return al(d,e,f)end return ak(d,e,f)end return af end)()end},{{1,2,{'Rayfield'},{{42,1,{'utility'},{
{44,2,{'assetResolver'}},{72,2,{'pointer'}},{60,2,{'lockable'}},{52,2,{'functions'}},{68,2,{'persistenceConfig'}},{76,2,
{'sia'}},{47,2,{'enums'}},{78,2,{'valueEvents'}},{77,2,{'textMetrics'}},{55,2,{'image'}},{61,2,{'log'}},{46,2,{
'constants'}},{45,2,{'colors'}},{43,2,{'HapticEngine'}},{73,2,{'pointerDrag'}},{51,2,{'fontManager'}},{70,2,{
'persistenceSettings'}},{63,2,{'network'}},{64,2,{'odometer'}},{80,2,{'windowSizing'}},{62,2,{'moveable'}},{79,2,{
'variables'}},{65,2,{'ordering'}},{75,2,{'services'}},{74,2,{'runtime'}},{71,2,{'persistenceWrite'}},{57,2,{'layouts'}},
{59,2,{'locale'}},{48,2,{'filesystem'}},{66,2,{'path'}},{54,2,{'iconCatalog'}},{69,2,{'persistencePaths'}},{67,2,{
'persistence'}},{58,2,{'liveWindows'}},{56,2,{'imageCache'}},{50,2,{'flagNames'}},{49,2,{'filesystemManager'}},{53,2,{
'heartbeat'}}}},{2,1,{'components'},{{7,2,{'console'}},{26,2,{'tab'}},{6,2,{'colorpicker'}},{18,2,{'popup'}},{31,2,{
'toast'}},{29,2,{'tag'}},{30,2,{'text'}},{17,2,{'notification'}},{25,2,{'stat'}},{21,2,{'search'}},{27,2,{'tabSection'}}
,{28,2,{'tabSelector'}},{22,2,{'section'}},{15,2,{'input'}},{33,2,{'window'}},{5,2,{'chrome'}},{11,2,{'drag'}},{24,2,{
'slider'}},{14,2,{'group'}},{8,2,{'custom'}},{32,2,{'toggle'}},{16,2,{'keybind'}},{19,2,{'progress'}},{20,2,{
'scriptSearch'}},{23,2,{'sidebar'}},{10,2,{'divider'}},{9,2,{'descriptor'}},{4,2,{'button'}},{12,2,{'dropdown'}},{13,2,{
'element'}},{3,2,{'action'}}}},{34,1,{'themes'},{{38,2,{'ember'}},{40,2,{'rose'}},{39,2,{'frost'}},{37,2,{'default'}},{
35,2,{'amethyst'}},{36,2,{'cobalt'}}}},{41,2,{'types'}}}}},'0.4.1','Rayfield',string,task,setmetatable,error,next,table,
unpack,coroutine,script,type,require,pcall,xpcall,tostring,tonumber,_VERSION local k,l,m,n,o,p,q=aj.insert,aj.remove,aj.
freeze or function(k)return k end,al.wrap,ae.sub,ae.match,ae.gmatch if i and o(i,1,4)=='Lune'then local r,s=e(d,
'@lune/task')if r and s then af=s end end local r=af and af.defer local s,t,u,v,w,x,y,z,A=r or function(s,...)n(s)(...)
end,{[1]='Folder',[2]='ModuleScript',[3]='Script',[4]='LocalScript',[5]='StringValue'},{},{},{},{},{},{},{}local B,C={
GetFullName={{},function(B)local C,D=B.Name,B.Parent while D do C=D.Name..'.'..C D=D.Parent end return C end},
GetChildren={{},function(B)local C={}for D in ai,A[B]do k(C,D)end return C end},GetDescendants={{},function(B)local C={}
for D in ai,A[B]do k(C,D)for E,F in ai,D:GetDescendants()do k(C,F)end end return C end},FindFirstChild={{'string',
'boolean?'},function(B,C,D)local E=A[B]for F in ai,E do if F.Name==C then return F end end if D then for F in ai,E do
return F:FindFirstChild(C,true)end end end},FindFirstAncestor={{'string'},function(B,C)local D=B.Parent while D do if D.
Name==C then return D end D=D.Parent end end},WaitForChild={{'string','number?'},function(B,C)return B:FindFirstChild(C)
end}},{}for D,E in ai,B do local F,G,H=E[1],E[2],{}for I,J in ai,F do local K,L=p(J,'^([^%?]+)(%??)')H[I]={K,L}end C[D]=
function(I,...)if not A[I]then ah("Expected ':' not '.' calling member function "..D,2)end local J={...}for K,L in ai,H
do local M=J[K]local N,O,P=c(M),L[1],L[2]if M==nil and not P then ah('Argument '..M..' missing or nil',3)end if O~='any'
and N~=O and not(N=='nil'and P)then ah('Argument '..K..' expects type "'..O..'", got "'..N..'"',2)end end return G(I,...
)end end local function D(E,F,G)local H,I=(ag({},{__mode='k'}))local function J(K)ah(K..
' is not a valid (virtual) member of '..E..' "'..F..'"',3)end local function K(L)ah(
'Unable to assign (virtual) property '..L..'. Property is read only',3)end local L,M={},{}M.__metatable=false M.__index=
function(N,O)if O=='ClassName'then return E elseif O=='Name'then return F elseif O=='Parent'then return G elseif E==
'StringValue'and O=='Value'then return I else local P=C[O]if P then return P end end for P in ai,H do if P.Name==O then
return P end end J(O)end M.__newindex=function(N,O,P)if O=='ClassName'then K(O)elseif O=='Name'then F=P elseif O==
'Parent'then if P==L then return end if G~=nil then A[G][L]=nil end G=P if P~=nil then A[P][L]=true end elseif E==
'StringValue'and O=='Value'then I=P else J(O)end end M.__tostring=function()return F end ag(L,M)A[L]=H if G~=nil then A[
G][L]=true end return L end local function E(F,G)local H,I,J,K=F[1],F[2],F[3],F[4]local L=t[I]local M=J and l(J,1)or L
local N=D(L,M,G)u[H]=N if J then for O,P in ai,J do N[O]=P end end if K then for O,P in ai,K do E(P,N)end end return N
end local F=D('Folder','['..ad..']')for G,H in ai,ab do E(H,F)end for G,H in ai,aa do local I=u[G]v[I]=H w[I]=G local J=
I.ClassName if J=='LocalScript'or J=='Script'then k(y,I)end end local function G(H)local I,J=H.ClassName,x[H]if J and I
=='ModuleScript'then return ak(J)end local K=v[H]local function L(M)local N,O,P=nil,e(function()return debug.traceback(
nil,2)end)if O then N=P end return{Message=M,Traceback=N}end local function M(N)local O,P=g(N.Message),H:GetFullName()
local Q,R=p(O,'[^:]+:(%d+): (.+)')local S if not Q or not j then S=P..':*: '..(R or O)else Q=h(Q)local T=w[H]local U=j[T
]local V=Q-U+1 if V<0 then V='?'end S=P..':'..V..': '..R end local T=N.Traceback if T and T~=''then S=S..'\n'..T end
return S end if I=='LocalScript'or I=='Script'then local N,O=f(K,L)if not N then ah(M(O),0)end else local N={f(K,L)}
local O=l(N,1)if not O then local P=l(N,1)ah(M(P),0)end x[H]=N return ak(N)end end function a(H)local I=u[H]
local function J(K,...)local L={e(K,...)}local M=l(L,1)if not M then ah(L[1],3)end return ak(L)end local K=m(ag({},{
__index=z,__newindex=function(K,L,M)z[L]=M end,__len=function()return#z end,__iter=function()return ai,z end}))local L,M
=m{version=ac,envname=ad,shared=K,script=b,require=d},I local function N(O,...)local P,Q,R=c(O),
'Attempted to call require with a non-ModuleScript','Attempted to call require with self'if P=='table'and A[O]then if O.
ClassName~='ModuleScript'then ah(Q,2)elseif O==I then ah(R,2)end return G(O)elseif P=='string'and o(O,1,1)~='@'then if#O
==0 then ah('Attempted to call require with empty string',2)end local S=I if o(O,1,1)=='/'then S=F elseif o(O,1,2)=='./'
then O=o(O,3)end local T for U in q(O,'([^/]*)/?')do local V=U if U=='..'then V='Parent'end if V~=''then local W=S:
FindFirstChild(V)if not W then local X=S.Parent if X then W=X:FindFirstChild(V)end end if W then S=W elseif U~=T and U~=
'init'and U~='init.server'and U~='init.client'then ah('Virtual script path "'..O..'" not found',2)end end T=U end if S.
ClassName~='ModuleScript'then ah(Q,2)elseif S==I then ah(R,2)end return G(S)end return J(d,O,...)end return L,M,N end
for H,I in ai,y do s(G,I)end return G(F:GetChildren()[1])
