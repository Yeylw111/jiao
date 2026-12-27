--[[ This file is protected by ylw ]]
local Vp={}
Vp[1],Vp[2],Vp[3]=string.byte,string.char,table.concat
Vp[4]=(function()
local ok,f=pcall(function() return bit32.bxor end)
if ok and type(f)=="function" then return f end
return function(a,b)
local r,q=0,1
for i=1,8 do
local x,y=a%2,b%2
if x~=y then r=r+q end
a,b,q=(a-x)//2,(b-y)//2,q*2
end
return r
end
end)()
Vp[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Vp[1](s,i))%0x100000000 end
return h%0x100000000
end
Vp[5]={}
do local t="qXzAbDeRGsYWVtfc" for i=1,#t do Vp[5][Vp[1](t,i)]=i-1 end end
Vp[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Vp[2](Vp[4](Vp[5][Vp[1](s,i*2-1)]*16+Vp[5][Vp[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Vp[2]((Vp[5][Vp[1](s,i*2-1)]*16+Vp[5][Vp[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Vp[4](Vp[5][Vp[1](s,i*2-1)]*16+Vp[5][Vp[1](s,i*2)],(k*j)%256) o[j]=Vp[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Vp[2]((Vp[5][Vp[1](s,i*2-1)]*16+Vp[5][Vp[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Vp[2](Vp[4](Vp[5][Vp[1](s,i*2-1)]*16+Vp[5][Vp[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Vp[5][Vp[1](s,i*2-1)]*16+Vp[5][Vp[1](s,i*2)] o[j]=Vp[2]((255-((e-(k+j*9)%256))%256)) end
end
return Vp[3](o)
end
Vp[9]=function(amB,_OJ,...)
local n33={}
local _LsG=0
local eIp={...}
local nL=1
while nL<=#amB do
local nx=amB[nL]
if nx==15 then nL=nL+1 _LsG=_LsG+1 n33[_LsG]=_OJ[amB[nL]]
elseif nx==10 then nL=nL+1 _LsG=_LsG+1 n33[_LsG]=eIp[amB[nL]]
elseif nx==17 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]+n33[_LsG+1]
elseif nx==13 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]-n33[_LsG+1]
elseif nx==16 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]*n33[_LsG+1]
elseif nx==12 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]/n33[_LsG+1]
elseif nx==6 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]%n33[_LsG+1]
elseif nx==2 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]//n33[_LsG+1]
elseif nx==5 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]^n33[_LsG+1]
elseif nx==4 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]..n33[_LsG+1]
elseif nx==14 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]==n33[_LsG+1]
elseif nx==3 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]~=n33[_LsG+1]
elseif nx==8 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]<n33[_LsG+1]
elseif nx==9 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]<=n33[_LsG+1]
elseif nx==1 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]>n33[_LsG+1]
elseif nx==18 then _LsG=_LsG-1 n33[_LsG]=n33[_LsG]>=n33[_LsG+1]
elseif nx==7 then n33[_LsG]=-n33[_LsG]
elseif nx==11 then n33[_LsG]=not n33[_LsG]
elseif nx==19 then n33[_LsG]=#n33[_LsG]
end
nL=nL+1
end
return n33[_LsG]
end
do
local ok3,b=pcall(function() return Vp[1]("A",1)==65 and Vp[2](66)=="B" and Vp[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x709a) end
end
Vp[10]={"b1b912452ff9e795e730ab6e","7e4546409b6e2319f","a9bc4b5f97388ef","21deaaabbb9487856538e","726039e8af883131f7961729025a","852597d76e715ebb"}
if Vp[6](Vp[10][1])~=4010087772 or Vp[6](Vp[10][2])~=4290792300 or Vp[6](Vp[10][3])~=2299549494 or Vp[6](Vp[10][4])~=3707019505 or Vp[6](Vp[10][5])~=1146672524 or Vp[6](Vp[10][6])~=315608022 then error(0x44e8) end;
if not game:IsLoaded()then game.Loaded:Wait()end
local XGi=game:GetService(((Vp[7]("ARAqzXqWqeqYXAftfqtRcY",(0x3a),6))))
local JeV=game:GetService(((Vp[7]("DDebeYRRRbeeeb",(0x81),5))))
local boH2H=game:GetService(((Vp[7]("cttsWsWY",(0xa2),1)) .. (Vp[7]("VetcYGYz",(0xa2),1)) .. (Vp[7]("VYtGsYYz",(0xa2),1)) .. (Vp[7]("VqVfYGWX",(0xa2),1)) .. (Vp[7]("VY",(0xa2),1))))
if Vp[6](Vp[10][1])~=4010087772 then error(0x63aa) end
local oN3g=game:GetService(((Vp[7]("RGseGsRqRtGDGbRzeReb",(0xcf),4))))
if Vp[6](Vp[10][2])~=4290792300 then error(0xf5be) end
local _oBvsN=game:GetService(((Vp[7]("XbAWAszRqbztXV",(0x2a),4))))
local _FQp=((Vp[7]("AGcsfVfAfe",(0x46),6)) .. (Vp[7]("AWARzczGXc",(0x46),6)) .. (Vp[7]("bbAsAzzRzq",(0x46),6)) .. (Vp[7]("AVAXzsXtXt",(0x46),6)) .. (Vp[7]("AGfYzGXW",(0x46),6)))
local _JsJ=(Vp[9])({10,1,15,1,4},{((Vp[7]("tbsteseD",(0x7c),5)) .. (Vp[7]("GctXezeW",(0x7c),5)) .. (Vp[7]("seGfeteX",(0x7c),5)) .. (Vp[7]("GcsRefeY",(0x7c),5)) .. (Vp[7]("GG",(0x7c),5)))},_FQp)
if Vp[6](Vp[10][3])~=2299549494 then error(0xfb4b) end
local VJ7=((Vp[7]("qVqzcDcDzGfetWtDVbWYWtWGWRWsYA",(0xf4),6)))
local _KaN5p=((Vp[7]("fbtYVGVXWsGGWDYA",(0x39),2)) .. (Vp[7]("YzsGsRtzGzWsYVYD",(0x39),2)) .. (Vp[7]("VWVcWeWYYtet",(0x39),2)))
if Vp[6](Vp[10][4])~=3707019505 then error(0xd229) end
local Uqyb=((Vp[7]("WtcRfXWYtsfsGAtecRsG",(0x29),5)) .. (Vp[7]("tWfcWftXcRqDXRqAbtXW",(0x29),5)) .. (Vp[7]("AqzXRWWeVftAGXfAtAqX",(0x29),5)) .. (Vp[7]("eeeXeVeRDqDDDRDADYbq",(0x29),5)))
if Vp[6](Vp[10][5])~=1146672524 then error(0xadae) end
local _pf2o=((Vp[7]("WRtXqARtRcbstWbDWRzX",(0x12),3)))
local wymf9=table.unpack or unpack
local zW2l={
apiKey="",
model=_KaN5p,
effort=((Vp[7]("AfAYAAzc",(0x25),4))),
maxTokens=(0x13*0x1af+0x3),
temperature=(0.3*1.0),
showThinking=(((1+1)==0x1)),
busy=(((1+1)==0x1)),
busyAt=(0x358-0x358),
history={},
convs={},
curConvId="",
snapshot="",
toolsOn=(((0x1+0x0)==0x1)),
bgImage="",
bgTransparency=(0.1+0x0),
uiW=(0xf78-0xce4),
uiH=(0x255-0x39),
panelTransparency=(0.1+0x0),
toolCalls=((0+0x25b)-0x25b),
}
if Vp[6](Vp[10][6])~=315608022 then error(0xcbad) end
local function xmly5(xQw)
if Vp[6](Vp[10][1])~=4010087772 then error(0x55a3) end
return{
id=tostring(os.time())..((Vp[7]("qq",(0x5a),4)))..tostring(math.random((0x7148-0x6d60),(0x2970-0x261))),
title=xQw or((Vp[7]("DAcfXAbAqGqtARcsfz",(0x8e),4))),
history={},
createdAt=os.time(),
}
end
local function jSJ(_bnBPH)
for _L6FXd,p6qZ in ipairs(zW2l.convs)do
if p6qZ.id==_bnBPH then
return p6qZ
end
end
if Vp[6](Vp[10][2])~=4290792300 then error(0xd5e7) end
return nil
end
local function w17I()
if(((1431*2804+6)%34)==0x18)then end
local wraZ=jSJ(zW2l.curConvId)
if Vp[6](Vp[10][3])~=2299549494 then error(0x4428) end
if not wraZ then
wraZ=zW2l.convs[((1+0x131)-0x131)]
if not wraZ then
wraZ=xmly5()
zW2l.convs[(0x18e-0x18d)]=wraZ
end
if Vp[6](Vp[10][4])~=3707019505 then error(0xff03) end
zW2l.curConvId=wraZ.id
end
if(((4055*953+1)%33)>=0x21)then end
return wraZ
end
if Vp[6](Vp[10][5])~=1146672524 then error(0xd23f) end
local function xQpyb(Oqz)
return(tostring(Oqz or""):gsub(((Vp[7]("ebXADGXe",(0x6c),6))),""):gsub(((Vp[7]("RbWtRqeb",(0xac),4))),""))
end
local function yc5(OSb)
local K2wN=tostring(OSb or"")
local MpRL=K2wN:gsub(((Vp[7]("tRssfzsb",(0x82),4)) .. (Vp[7]("tstbVcVD",(0x82),4)) .. (Vp[7]("sffWVfGc",(0x82),4)) .. (Vp[7]("YetXssRb",(0x82),4))),""):gsub(((Vp[7]("zDqtXqbWXXDfzXzbezAseRRb",(0x16),5))),"")
if Vp[6](Vp[10][6])~=315608022 then error(0x179d) end
local _Jsm={}
if Vp[6](Vp[10][1])~=4010087772 then error(0xa34a) end
for _QUrDZ in(MpRL..((Vp[7]("ft",(0xef),6)))):gmatch(((Vp[7]("XReVeGeXbX",(0x1e),5))))do
_Jsm[#_Jsm+(0xe8-0xe7)]=_QUrDZ
end
if Vp[6](Vp[10][2])~=4290792300 then error(0x9b0b) end
local R3Q,NAY0=(0x2b4-0x2b4),(0x231-0x231)
for vT0sS,GKTqT in ipairs(_Jsm)do
if#xQpyb(GKTqT)>(0xb5-0xb5)then
NAY0=(Vp[9])({10,1,15,1,17},{(0x1b0-0x1af)},NAY0)
if(((690*2527+3)%58)==0x24)then end
if GKTqT:match(((Vp[7]("YcDtYzeq",(0xb6),6)) .. (Vp[7]("RfYDeAss",(0xb6),6)) .. (Vp[7]("WbYRssss",(0xb6),6)) .. (Vp[7]("RVbcbRtW",(0xb6),6))))then
R3Q=(Vp[9])({10,1,15,1,17},{(0xb5-0xb4)},R3Q)
end
end
end
if Vp[6](Vp[10][3])~=2299549494 then error(0xfb81) end
if NAY0>(0x0-0x0)and R3Q==NAY0 then
for BUx6,SJJr in ipairs(_Jsm)do
local bwzrV=SJJr
bwzrV=bwzrV:gsub(((Vp[7]("tzWtcqDYfDYYXzGYReRYGzzcbzft",(0x8),3))),"")
bwzrV=bwzrV:gsub(((Vp[7]("VXGRteGzGfVYsYsXsffXstVssffV",(0x4e),5))),"")
bwzrV=bwzrV:gsub(((Vp[7]("szWfeARAYRVeWfXYDWGtbRbDGRAzeb",(0xff),2))),"")
_Jsm[BUx6]=bwzrV
end
end
if Vp[6](Vp[10][4])~=3707019505 then error(0xa6d5) end
return table.concat(_Jsm,((Vp[7]("AW",(0x97),5))))
end
local pkSl5=_G
do
local _CnQ,n4rmD=pcall(function()
if type(getgenv)==((Vp[7]("WAWtWXYXYtstsfsG",(0xae),4)))then
return getgenv()
end
return nil
end)
if _CnQ and type(n4rmD)==((Vp[7]("YAYAszGYse",(0x1b),2)))then
pkSl5=n4rmD
end
end
local function _UQMaI(_kwyx)
if Vp[6](Vp[10][5])~=1146672524 then error(0x3561) end
if type(pkSl5[_kwyx])==((Vp[7]("DbbYbRAAAWzRXRXt",(0x7b),6)))then
return pkSl5[_kwyx]
end
local F6k,OVPy=pcall(function()
return _G[_kwyx]
end)
if F6k and type(OVPy)==((Vp[7]("DzbVAcbAzWzczcXs",(0xac),2)))then
return OVPy
end
return nil
end
if(((2146*2514+1)%37)==0x7)then end
local function _Y6QoD(sRgJ)
local I3gAL=_UQMaI(((Vp[7]("cRfbfftGtVtbteVAVWWGVbWX",(0x77),4))))or _UQMaI(((Vp[7]("eXbtbVDqzqzeqXXcXVcGcA",(0x8),1))))or _UQMaI(((Vp[7]("DWztfXXzcRWsAtDfWAcDRseWRfRqzb",(0x13),3))))
if I3gAL then
local RE6M=pcall(I3gAL,sRgJ)
if RE6M then
return((not(0x1==0x0)))
end
end
if Vp[6](Vp[10][6])~=315608022 then error(0x8df8) end
return((not(0x0==0x0)))
end
local function m5c2U()
local PnElx=(getgenv and getgenv())or _G
PnElx.YLWStatus={
tools=tonumber(zW2l.toolCalls)or(0x70-0x70),
}
end
local function wAg()
if Vp[6](Vp[10][1])~=4010087772 then error(0xd6cb) end
local Qgjr,roA=pcall(readfile,VJ7)
if not Qgjr or type(roA)~=((Vp[7]("GfRfeDbtDcDs",(0xf0),1)))or#roA==(0x2b3-0x2b3)then
for DZ08w,_kdKXS in ipairs({((Vp[7]("GbGVsbYR",(0x6d),5)) .. (Vp[7]("sbWcGqGs",(0x6d),5)) .. (Vp[7]("WAGeGYGX",(0x6d),5)) .. (Vp[7]("cAGYsqGs",(0x6d),5)) .. (Vp[7]("WA",(0x6d),5))),((Vp[7]("GWGARssz",(0xd7),6)) .. (Vp[7]("sRszscsf",(0xd7),6)) .. (Vp[7]("sXGWRYRq",(0xd7),6)) .. (Vp[7]("GRGRWYRG",(0xd7),6)) .. (Vp[7]("RYRq",(0xd7),6)))})do
local nem,Stkiw=pcall(readfile,_kdKXS)
if Vp[6](Vp[10][2])~=4290792300 then error(0x6a39) end
if nem and type(Stkiw)==((Vp[7]("VqVqWbWeWXYs",(0x2f),2)))and#Stkiw>(0x1db-0x1db)then
roA=Stkiw
if(((1605*2581+1)%83)>=0x53)then end
pcall(writefile,VJ7,roA)
Qgjr=(((0x1+0x0)==0x1))
if Vp[6](Vp[10][3])~=2299549494 then error(0x7cc7) end
break
end
end
if not Qgjr or type(roA)~=((Vp[7]("cbcbfGfYfDtt",(0x63),2)))or#roA==((0+0x133)-0x133)then return end
end
local HHbE,_WLuv=pcall(function()return XGi:JSONDecode(roA)end)
if(((2559*1751+3)%85)>=0x55)then end
if not HHbE or type(_WLuv)~=((Vp[7]("XRqRqGqqfb",(0x50),6)))then return end
if Vp[6](Vp[10][4])~=3707019505 then error(0xffd2) end
if type(_WLuv.apiKey)==((Vp[7]("DYDYbfDqbWbA",(0xc9),2)))and _WLuv.apiKey~=""then
if not _WLuv.apiKey:match(((Vp[7]("eWAXzbRsbbXscXWDWq",(0x28),1))))then zW2l.apiKey=_WLuv.apiKey end
end
if(((1541*201+5)%23)>=0x17)then end
if type(_WLuv.model)==((Vp[7]("ftfsfztbtbVG",(0x81),4)))and _WLuv.model:match(((Vp[7]("tGcqVfsR",(0x79),1))))then
zW2l.model=_WLuv.model
end
if(((401*1773+1)%21)>=0x15)then end
if type(_WLuv.effort)==((Vp[7]("DDbRAzzbAbqq",(0x19),1)))then zW2l.effort=_WLuv.effort end
if type(_WLuv.maxTokens)==((Vp[7]("ssstsRGARzRq",(0xd6),6)))then zW2l.maxTokens=_WLuv.maxTokens end
if type(_WLuv.temperature)==((Vp[7]("DfeqDAbAbXbs",(0xb),4)))then zW2l.temperature=_WLuv.temperature end
if Vp[6](Vp[10][5])~=1146672524 then error(0x727b) end
if type(_WLuv.showThinking)==((Vp[7]("eqebDRbRAWAzAe",(0x90),6)))then zW2l.showThinking=_WLuv.showThinking end
if type(_WLuv.toolsOn)==((Vp[7]("qXtqcAbzsDWbqR",(0x21),3)))then zW2l.toolsOn=_WLuv.toolsOn end
if(((3891*3695+3)%58)==0x34)then end
if type(_WLuv.bgImage)==((Vp[7]("VVWeWRYXYDYs",(0xde),5)))then zW2l.bgImage=_WLuv.bgImage end
if Vp[6](Vp[10][6])~=315608022 then error(0x7f33) end
if type(_WLuv.bgTransparency)==((Vp[7]("XbXeqscscRcc",(0x55),4)))then zW2l.bgTransparency=_WLuv.bgTransparency end
if Vp[6](Vp[10][1])~=4010087772 then error(0xb2ee) end
if type(_WLuv.uiW)==((Vp[7]("GXGRsGsYsfGV",(0x76),5)))then zW2l.uiW=_WLuv.uiW end
if type(_WLuv.uiH)==((Vp[7]("tAWcWYGesbGV",(0xb0),1)))then zW2l.uiH=_WLuv.uiH end
if type(_WLuv.panelTransparency)==((Vp[7]("cWAbVfWGYAsV",(0x7a),3)))then zW2l.panelTransparency=_WLuv.panelTransparency end
if(((2152*3247+3)%87)==0x24)then end
if type(_WLuv.convs)==((Vp[7]("VGWqYVWXYD",(0xa7),4)))then
zW2l.convs={}
for mG5,_LOQjJ in ipairs(_WLuv.convs)do
if type(_LOQjJ)==((Vp[7]("XDqDqDqeqG",(0x2f),5)))and type(_LOQjJ.id)==((Vp[7]("YGDcqzbGqtXz",(0x25),3)))then
zW2l.convs[#zW2l.convs+(0xbc-0xbb)]={
id=_LOQjJ.id,
title=type(_LOQjJ.title)==((Vp[7]("btAtAszRXVXb",(0x7f),6)))and _LOQjJ.title or((Vp[7]("scGbbzeGeszYDeeRqf",(0xec),6))),
history=type(_LOQjJ.history)==((Vp[7]("ADzDzDzezG",(0x1f),5)))and _LOQjJ.history or{},
createdAt=tonumber(_LOQjJ.createdAt)or os.time(),
}
end
end
end
if type(_WLuv.curConvId)==((Vp[7]("VzVqVDtAtAYR",(0x57),5)))then zW2l.curConvId=_WLuv.curConvId end
if(((3657*3319+4)%55)==0x36)then end
if(#zW2l.convs==(0x281-0x281))then
zW2l.convs[(0xf0-0xef)]=xmly5()
zW2l.curConvId=zW2l.convs[(0x1f8-0x1f7)].id
end
if Vp[6](Vp[10][2])~=4290792300 then error(0xb7a6) end
if jSJ(zW2l.curConvId)==nil then zW2l.curConvId=zW2l.convs[(0x304-0x303)].id end
zW2l.history=w17I().history
m5c2U()
end
local function _NQ2()
if(((4058*3183+6)%13)>=0xd)then end
local PCcS,Iajf=pcall(function()
local sMhzf={}
for qtagk,_VOF in ipairs(zW2l.convs)do
sMhzf[#sMhzf+(0xe1-0xe0)]={
id=_VOF.id,
title=_VOF.title,
history=_VOF.history,
createdAt=_VOF.createdAt,
}
end
return XGi:JSONEncode({
apiKey=zW2l.apiKey,
model=zW2l.model,
effort=zW2l.effort,
maxTokens=zW2l.maxTokens,
temperature=zW2l.temperature,
showThinking=zW2l.showThinking,
toolsOn=zW2l.toolsOn,
bgImage=zW2l.bgImage,
bgTransparency=zW2l.bgTransparency,
uiW=zW2l.uiW,
uiH=zW2l.uiH,
panelTransparency=zW2l.panelTransparency,
convs=sMhzf,
curConvId=zW2l.curConvId,
})
end)
if(((1658*1171+6)%39)==0x23)then end
if PCcS then pcall(writefile,VJ7,Iajf)end
end
if Vp[6](Vp[10][3])~=2299549494 then error(0xf7f3) end
local Fyd={}
if(((2238*2219+3)%76)>=0x4c)then end
local function rCbhh(asw,X7es)
Fyd[#Fyd+(0x152-0x151)]=string.format(((Vp[7]("GbzczADseGXAbz",(0xe0),2))),tostring(asw),tostring(X7es))
if#Fyd>((400+0x26f)-0x26f)then table.remove(Fyd,((1+0x203)-0x203))end
end
if Vp[6](Vp[10][4])~=3707019505 then error(0x5576) end
local function oXp()
if(((2200*648+2)%53)==0x28)then end
pcall(function()
oN3g.MessageOut:Connect(function(_vGr,bxoTE)
local fOH=((Vp[7]("zVebqV",(0xc8),3)))
if bxoTE==Enum.MessageType.MessageError then fOH=((Vp[7]("VDtcVGfGfe",(0x73),1)))
elseif bxoTE==Enum.MessageType.MessageWarning then fOH=((Vp[7]("AzXRzAXY",(0x20),4)))end
rCbhh(fOH,_vGr)
end)
end)
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x9599) end
local z5F={}
local _sZ8={}
local xpYUE=((2<1))
if(((1271*3397+3)%45)==0x10)then end
local function _owt(RznD)
local sSuc=typeof(RznD)
if sSuc==((Vp[7]("DeDezeAeVRtRYeAb",(0xa0),3)))then
local zm0vV,fJYbM=pcall(function()return RznD:GetFullName()end)
if Vp[6](Vp[10][6])~=315608022 then error(0xcb4d) end
return tostring(RznD.ClassName)..((Vp[7]("st",(0xd2),5)))..(zm0vV and fJYbM or tostring(RznD.Name))
elseif sSuc==((Vp[7]("cffffYtGVtVD",(0x30),6)))then
local CvLfh=string.format(((Vp[7]("cRYf",(0xc5),1))),RznD)
if(((276*1290+2)%26)==0x10)then end
if#CvLfh>(0xa1e-0x9d8)then CvLfh=string.sub(CvLfh,(0x5-0x4),(0x2*0x23+0x0))..((Vp[7]("zWAVAX",(0xf8),1)))end
if Vp[6](Vp[10][1])~=4010087772 then error(0xaefd) end
return CvLfh
elseif sSuc==((Vp[7]("tXXWGzztqDbc",(0xa9),3)))or sSuc==((Vp[7]("VttXVbWbYGscYA",(0xfd),6)))or sSuc==((Vp[7]("GDRWRs",(0x4),2)))then
return tostring(RznD)
elseif sSuc==((Vp[7]("stGtGfGeeY",(0xd6),6)))then
local dDH=(0x305-0x305)
for gCppz in pairs(RznD)do
dDH=(Vp[9])({10,1,15,1,17},{((1+0x32f)-0x32f)},dDH)
if dDH>((20+0xb2)-0xb2)then return((Vp[7]("qtfccXfYsffttDtXteVYtt",(0x69),4)))end
end
local R2O2F,j6D=pcall(function()return XGi:JSONEncode(RznD)end)
if(((1905*1381+2)%50)>=0x32)then end
if R2O2F then
if#j6D>((120+0x7c)-0x7c)then j6D=string.sub(j6D,(0xf-0xe),(0xf1-0x79))..((Vp[7]("AVADzf",(0xf9),2)))end
return j6D
end
return((Vp[7]("VzWzWzGzGXscRY",(0xac),1)))
elseif sSuc==((Vp[7]("WWsDsqGzseGfVV",(0xf5),5)))then
return string.format(((Vp[7]("DAbWbcbt",(0xd0),4)) .. (Vp[7]("sXDzbebY",(0xd0),4)) .. (Vp[7]("DVGVbtbX",(0xd0),4)) .. (Vp[7]("DsDRGRbD",(0xd0),4))),RznD.X,RznD.Y,RznD.Z)
elseif sSuc==((Vp[7]("eYfbAfAsRqAf",(0xa),3)))then
local q2Tw,_PFl=pcall(function()return RznD.Position end)
if Vp[6](Vp[10][2])~=4290792300 then error(0xa3de) end
if q2Tw then return string.format(((Vp[7]("AzYGGfsDYGtz",(0xe6),3)) .. (Vp[7]("YeXGGWDqsfeb",(0xe6),3)) .. (Vp[7]("AeWVcfYXzfWb",(0xe6),3)) .. (Vp[7]("qYtbtcqb",(0xe6),3))),_PFl.X,_PFl.Y,_PFl.Z)end
return((Vp[7]("GcscsbszeteG",(0xbf),1)))
elseif sSuc==((Vp[7]("sstXVRWtWsGe",(0x3c),2)))then
return string.format(((Vp[7]("WVeARDbs",(0xf2),1)) .. (Vp[7]("GtAcAXqA",(0xf2),1)) .. (Vp[7]("sWzqAVbz",(0xf2),1)) .. (Vp[7]("tAzsRtqc",(0xf2),1))),math.floor(RznD.R*(0x42a-0x32b)),math.floor(RznD.G*(0x265-0x166)),math.floor(RznD.B*((255+0x23f)-0x23f)))
end
if(((2766*3936+3)%53)==0x33)then end
return tostring(RznD)
end
if(((2563*3230+4)%11)>=0xb)then end
local _gd1F=((0+0x2fe)-0x2fe)
if Vp[6](Vp[10][3])~=2299549494 then error(0x12b0) end
local A6jXT=(0x2cc-0x2cc)
local function hZbKH(_KG6B,izG,...)
local jgLC=(tick and tick())or os.time()
if jgLC-_gd1F>(0x6-0x5)then
_gd1F=jgLC
A6jXT=(0x321-0x321)
end
if(((1626*672+1)%21)==0x2)then end
A6jXT=(Vp[9])({10,1,15,1,17},{(0x110-0x10f)},A6jXT)
if(((203*3566+1)%24)>=0x18)then end
if A6jXT>(0x4d8-0x4b0)then return end
local rqQxe=select(((Vp[7]("bD",(0xd9),4))),...)
local GPrO8={}
if Vp[6](Vp[10][4])~=3707019505 then error(0x5e93) end
for _nQGCw=(0x1f-0x1e),math.min(rqQxe,(0x4*0x2+0x0))do GPrO8[_nQGCw]=_owt(select(_nQGCw,...))end
if Vp[6](Vp[10][5])~=1146672524 then error(0x2b91) end
local vtJw=((Vp[7]("sV",(0x9e),4)))
if(((1956*641+4)%11)==0x8)then end
if typeof(izG)==((Vp[7]("tbVtWsWtYXsssDWX",(0xf2),6)))then
local r3M,iFwmo=pcall(function()return izG:GetFullName()end)
if Vp[6](Vp[10][6])~=315608022 then error(0xb16a) end
vtJw=r3M and iFwmo or tostring(izG.Name)
end
z5F[#z5F+(0x285-0x284)]=string.format(((Vp[7]("sVtcGYGeRRVAefezYfDs",(0x2d),2))),_KG6B,vtJw,table.concat(GPrO8,((Vp[7]("cRfz",(0x6),6)))))
if#z5F>(0x5*0x2+0xbe)then table.remove(z5F,((1+0x1b0)-0x1b0))end
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x8c4e) end
local function liP()
local _Vacd=_UQMaI(((Vp[7]("qGqYqDcVcsfVcetffDtGfztXtAVA",(0x5b),4))))
local _ZndVD=_UQMaI(((Vp[7]("RVRDcYsztGAX",(0x47),3)) .. (Vp[7]("RVYDtYVAWGXX",(0x47),3)) .. (Vp[7]("zDfYDAVsXX",(0x47),3))))
if not _Vacd or not _ZndVD then
rCbhh(((Vp[7]("YWsqsVsA",(0xa7),4))),((Vp[7]("WzfbfXWWtXcDbRqzqzXcXGXWXVqGXf",(0xa9),5)) .. (Vp[7]("AGAtzcAeqfqqbRGVfDfeDAXXXVqGXX",(0xa9),5)) .. (Vp[7]("AbADAfAtqqqGqWqRqGqbXWXsXt",(0xa9),5))))
return(((1+1)==0x1))
end
local _BRT=pcall(function()
local _cMgG
_cMgG=_Vacd(game,((Vp[7]("seGcRtRGRARbeXeRDXbY",(0xe4),2))),function(self,...)
local Z1A=_ZndVD()
if not xpYUE and typeof(self)==((Vp[7]("ssWsWsWDstYDsDsz",(0xab),4)))then
if Z1A==((Vp[7]("AVzGAzzRXAcYqDqWcWtX",(0x84),2)))or Z1A==((Vp[7]("qtcsqAcGfbVWtetDtztzVAsR",(0x47),2)))then
local _NED5=_sZ8[self.Name]
if _NED5 then
if _NED5.mode==((Vp[7]("sYssGbRfRc",(0xd9),6)))then return end
if _NED5.mode==((Vp[7]("bDAAAsAqzqXtXY",(0x28),4)))then
xpYUE=((1<2))
pcall(hZbKH,((Vp[7]("ebeDDc",(0xe6),4))),self,...)
xpYUE=((0x0==0x1))
if _NED5.args then return _cMgG(self,wymf9(_NED5.args))end
return _cMgG(self,...)
end
end
xpYUE=((0x0==0x0))
pcall(hZbKH,((Vp[7]("bzbDbR",(0x85),5))),self,...)
xpYUE=(((0x1-0x1)==0x2))
elseif Z1A==((Vp[7]("RAzWAtAszGXYfctAcXVAtzYYYDYt",(0x28),1)))then
xpYUE=((not(0x1==0x0)))
pcall(hZbKH,((Vp[7]("GXGtXG",(0xec),3))),self,...)
xpYUE=(((0x1-0x1)==0x2))
end
end
return _cMgG(self,...)
end)
end)
return _BRT
end
local _Z4c=setmetatable({},{__mode=((Vp[7]("qX",(0x5d),1)))})
local function LNbN()
if Vp[6](Vp[10][2])~=4290792300 then error(0x7df4) end
local _zjR=JeV.LocalPlayer
if Vp[6](Vp[10][3])~=2299549494 then error(0xd891) end
local _jLP={boH2H}
if Vp[6](Vp[10][4])~=3707019505 then error(0xf344) end
if _zjR then
table.insert(_jLP,_zjR:FindFirstChild(((Vp[7]("AVXDfRfYVDtcctWzWt",(0x5f),1)))))
table.insert(_jLP,_zjR:FindFirstChild(((Vp[7]("cstYYzYsWGsGYbeReARRDWbVAe",(0x9c),1)))))
end
for gpLeP,_PXlon in ipairs(_jLP)do
if _PXlon then
local v2Tc,qPJSt=pcall(function()return _PXlon:GetDescendants()end)
if v2Tc and type(qPJSt)==((Vp[7]("tttRYXWVWG",(0x9c),1)))then
for KDr=(0xbd-0xbc),math.min(#qPJSt,(0x1a5e0-0x19640))do
local _CcMY=qPJSt[KDr]
local Ke4NK=_CcMY.ClassName
if(Ke4NK==((Vp[7]("sWzffzVRtGzfzAYefYRfAX",(0x14),3)))or Ke4NK==((Vp[7]("VRWWWsYAsfYf",(0xfb),6)) .. (Vp[7]("VWtDWsYsYYYz",(0xfb),6)) .. (Vp[7]("WYfzWsYXstse",(0xfb),6)) .. (Vp[7]("YXsfsf",(0xfb),6))))and not _Z4c[_CcMY]then
_Z4c[_CcMY]=((1<2))
pcall(function()
_CcMY.OnClientEvent:Connect(function(...)
if xpYUE then return end
xpYUE=(((0x1+0x0)==0x1))
pcall(hZbKH,((Vp[7]("tDtD",(0x6f),4))),_CcMY,...)
xpYUE=((0x0==0x1))
end)
end)
end
if KDr%(0x2328-0x21fc)==(0x0-0x0)then task.wait()end
end
end
end
end
end
if(((3527*431+5)%39)==0x26)then end
local wg46=setmetatable({},{__mode=((Vp[7]("YR",(0xbf),1)))})
if(((2379*2524+3)%34)>=0x22)then end
local function _OUml(bHM)
if wg46[bHM]~=nil then return wg46[bHM]end
if(((679*2538+4)%80)==0x3d)then end
local NrU=""
local YjYw=_UQMaI(((Vp[7]("eWDWDDbDAcAbARzVzb",(0x80),6))))
if YjYw then
local _twAQf,_X8D=pcall(YjYw,bHM)
if(((1133*3937+5)%27)==0x1a)then end
if _twAQf and type(_X8D)==((Vp[7]("VXWtWeYGYGsV",(0xad),4)))and#_X8D>(0xfd-0xfd)then NrU=_X8D end
end
if NrU==""then
local uH2,nt6=pcall(function()return bHM.Source end)
if(((2884*1574+6)%32)==0x19)then end
if uH2 and type(nt6)==((Vp[7]("DYsVDfAXzAGD",(0xb2),3)))and#nt6>((0+0x6)-0x6)then NrU=nt6 end
end
wg46[bHM]=NrU
return NrU
end
local _acw9f={
((Vp[7]("tGVXXWcAfVqbGf",(0xa9),3))),((Vp[7]("XWXAcfqRcVfsfctDtctVtDVz",(0x53),2))),((Vp[7]("sAsbsb",(0xd3),1))),((Vp[7]("ztzYzAXq",(0xa1),2))),((Vp[7]("qzqzcecGcAfWtDVWtzVG",(0x55),2))),((Vp[7]("sXGYsbGzRWRcGz",(0xd1),4))),((Vp[7]("RtefDfebDcbsbb",(0xd6),2))),
((Vp[7]("fAcRVYtstzYsYtGRsfeDRsRzbGDq",(0x7e),1))),((Vp[7]("RqRzetebeXDbDfbtbcAc",(0xf3),4))),((Vp[7]("tGtftYtXVeWVYVYDWzsssW",(0x26),2))),((Vp[7]("zGAsXtXG",(0x42),1)) .. (Vp[7]("zfAXqVXD",(0x42),1)) .. (Vp[7]("zfAqqDXW",(0x42),1)) .. (Vp[7]("zYzGqXXs",(0x42),1)) .. (Vp[7]("zW",(0x42),1))),((Vp[7]("YRstsYGeGfRYeYRqezDDbVbY",(0xaa),6))),
((Vp[7]("cscGcGfXtRtttz",(0x31),6))),((Vp[7]("zYXcXXXActqeqqfYfD",(0x77),2)) .. (Vp[7]("XbqVXqctcGqqcffq",(0x77),2))),((Vp[7]("GDGeRqeW",(0xfd),2)) .. (Vp[7]("RfReeVRA",(0xfd),2)) .. (Vp[7]("RtGXRGeG",(0xfd),2)) .. (Vp[7]("GVRRRRRs",(0xfd),2))),((Vp[7]("sVsWRDeReGebeARDRqezRqRARXDX",(0x7c),5))),((Vp[7]("ctcRtAVXtbVAVYtftztY",(0xcc),5))),
((Vp[7]("sRGRGzGGRGef",(0x1),2)) .. (Vp[7]("scGsGXGXRzRX",(0x1),2)) .. (Vp[7]("seGVGYRzet",(0x1),2))),((Vp[7]("GqeYeYeb",(0xc2),6)) .. (Vp[7]("GzeRebDe",(0xc2),6)) .. (Vp[7]("RXefeYez",(0xc2),6)) .. (Vp[7]("RzRReXeD",(0xc2),6)) .. (Vp[7]("De",(0xc2),6))),((Vp[7]("eeeeDVDVDzbtAYADzt",(0xc2),2))),((Vp[7]("WeYqYRYqGRGVGRGDRtRGDcesDAbf",(0xe0),2))),((Vp[7]("fWtGfzVVtqVGVYWRWcYVWGYD",(0x83),4))),
((Vp[7]("zcXGzqqsqtcecbfGfGtAVD",(0x31),6))),((Vp[7]("DcbRzWAWAsqcXcfccD",(0x1b),1))),((Vp[7]("tfRXRqRAqzeDcbce",(0xd1),3))),((Vp[7]("fbfsVXttYtYW",(0x80),1))),((Vp[7]("fRRfteAfseYfqRqf",(0x98),3))),((Vp[7]("zYXsXfXAqcXAqWcfcYqz",(0x3e),4))),((Vp[7]("ccXeRfYeVfeRYcGebf",(0x88),3))),
((Vp[7]("DtDtDDbR",(0xa8),6)) .. (Vp[7]("DzDVDqAV",(0xa8),6)) .. (Vp[7]("eGDtbXbW",(0xa8),6)) .. (Vp[7]("DsDAbDAW",(0xa8),6))),((Vp[7]("qGXRqXXtqAXWfzcXcAfDcccfczcWcV",(0x36),5))),((Vp[7]("tVtWWDYVWqYAYs",(0xdc),5))),((Vp[7]("eDbebbDWAYzbqRXqqf",(0x9),1))),((Vp[7]("tbVYqqcecVRRYGYceDAYWq",(0x66),3))),((Vp[7]("YfWcYGssszesRfeGbfbYzqAf",(0xb6),1))),
((Vp[7]("YGzAXVsRzqbYzDVfqsbAzV",(0xba),3))),((Vp[7]("GsYfcRYtcDXWqzRGeX",(0x17),3)) .. (Vp[7]("zcfeXVAbWYXAeGGX",(0x17),3))),((Vp[7]("GfeDRRRzeX",(0xfd),5)) .. (Vp[7]("GceDezezeq",(0xfd),5)) .. (Vp[7]("sseDetRzeq",(0xfd),5)) .. (Vp[7]("GsRs",(0xfd),5))),((Vp[7]("cGqcDbcWbX",(0x56),3)) .. (Vp[7]("fsYtfbDYYA",(0x56),3)) .. (Vp[7]("DGDcDbeYqq",(0x56),3)) .. (Vp[7]("fWRX",(0x56),3))),((Vp[7]("RXRAbADRzAzXqDqW",(0x5),1))),
((Vp[7]("XbXAqtXzXefffVfecGcYcqcYcbccff",(0xb8),5))),((Vp[7]("AbAAztADAXXXXXqsqDqtXbqR",(0x28),5))),((Vp[7]("ADzfAGzqzezXzbXAXGqectcWqD",(0x2d),4))),((Vp[7]("tfszDRGYYfGzGRbYVfVzVRbWscbz",(0xd4),3))),((Vp[7]("XsGYVfDqWb",(0x83),3)) .. (Vp[7]("GGfYtcbqVD",(0x83),3)) .. (Vp[7]("YGDYGfcqYb",(0x83),3)) .. (Vp[7]("sXVb",(0x83),3))),
((Vp[7]("cXcXfsfqtzVYWDWWWq",(0xf),6)) .. (Vp[7]("tttstzteVzWYYfYR",(0xf),6))),((Vp[7]("fbccfstzVeVRVtVAVXtfVV",(0x4a),5))),((Vp[7]("fWtRtstWVVVXVXWRWGYfsGsYsGGR",(0x17),2))),((Vp[7]("VWWGYcWXYeGVszGR",(0xe6),6)) .. (Vp[7]("VGYcYcWXsAsDsbGt",(0xe6),6))),((Vp[7]("cebRqeAeDezRbebeqeeRWeeRWRceeR",(0x50),3))),
}
local function _Zd2lM(NGoy,imx,oND)
local eCy={}
if(((2492*1500+1)%74)==0x1f)then end
local _Hvnj5=(0x1f4-0x1f4)
if(((917*394+4)%30)==0x18)then end
local function cK7H(_PQR,_pCu,_Awu)
if _Hvnj5>=oND then return end
if Vp[6](Vp[10][5])~=1146672524 then error(0x79d9) end
_Hvnj5=(Vp[9])({10,1,15,1,17},{(0x365-0x364)},_Hvnj5)
if Vp[6](Vp[10][6])~=315608022 then error(0x962a) end
local _BxP6w=""
if _PQR:IsA(((Vp[7]("YzzDtYtcGq",(0x44),3)) .. (Vp[7]("eqbecYYcXA",(0x44),3)) .. (Vp[7]("VzqeGWefWz",(0x44),3)) .. (Vp[7]("fWtfYz",(0x44),3))))then _BxP6w=((Vp[7]("zbAczfbVYVqYtYDtbt",(0x4f),3)))
elseif _PQR:IsA(((Vp[7]("DtDbAVzbAzAszqcY",(0xb1),2))))then _BxP6w=((Vp[7]("XqtXVYtzWYfDcG",(0x10),6)))
elseif _PQR:IsA(((Vp[7]("qXAAAbAAzWqRzqXfqfqqqD",(0x28),5))))or _PQR:IsA(((Vp[7]("RtDRDGDRbcDWqRAXzszsAsAsAVAG",(0x16),5))))then _BxP6w=((Vp[7]("qDXVbtAWAfAWAWzRcW",(0x16),4)))end
eCy[#eCy+(0x24-0x23)]=_Awu.._PQR.Name..((Vp[7]("XXeD",(0x24),1))).._PQR.ClassName..((Vp[7]("WA",(0xa5),4))).._BxP6w
if _pCu<imx then
local _wfU=_PQR:GetChildren()
for _CbwA=(0x36b-0x36a),math.min(#_wfU,((24+0x1df)-0x1df))do
cK7H(_wfU[_CbwA],_pCu+(0x1a-0x19),_Awu..((Vp[7]("VcVG",(0xa1),2))))
end
end
end
cK7H(NGoy,(0x18-0x17),"")
return table.concat(eCy,((Vp[7]("Vf",(0xd0),6))))
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x6933) end
local function wfXv8()
if Vp[6](Vp[10][2])~=4290792300 then error(0x7f28) end
local _w6A={}
if Vp[6](Vp[10][3])~=2299549494 then error(0xe899) end
local jWO={}
if Vp[6](Vp[10][4])~=3707019505 then error(0x45a0) end
local vDypy=JeV.LocalPlayer
local agU={boH2H,workspace}
if(((3475*142+1)%75)>=0x4b)then end
if vDypy then
table.insert(agU,vDypy:FindFirstChild(((Vp[7]("zcfRzczeXcceRtcRqfRRRfAeRt",(0x78),3)))))
table.insert(agU,vDypy:FindFirstChild(((Vp[7]("VeVWseWYYeWAsbsGRD",(0x1e),2)))))
end
if(((551*2484+3)%53)==0x4)then end
for aIdpo,_iiv in ipairs(agU)do
if _iiv then
local _jiD,_aL9ML=pcall(function()return _iiv:GetDescendants()end)
if Vp[6](Vp[10][5])~=1146672524 then error(0xb3bc) end
if _jiD then
for lBZN,_Sjr in ipairs(_aL9ML)do
if _Sjr:IsA(((Vp[7]("esDtbYRt",(0x11),5)) .. (Vp[7]("bYDtDsbt",(0x11),5)) .. (Vp[7]("bqeWbbbq",(0x11),5)) .. (Vp[7]("DXbsbzbq",(0x11),5)) .. (Vp[7]("bqDY",(0x11),5))))and not jWO[_Sjr]then
jWO[_Sjr]=(((0x1+0x0)==0x1))
if(((3331*1673+5)%54)==0x1d)then end
_w6A[#_w6A+(0x25a-0x259)]=_Sjr
end
end
end
end
end
return _w6A
end
local function _QqfM()
if Vp[6](Vp[10][6])~=315608022 then error(0x9a70) end
local _v06={}
if Vp[6](Vp[10][1])~=4010087772 then error(0x182f) end
local _fqk={}
local EuOh=JeV.LocalPlayer
if Vp[6](Vp[10][2])~=4290792300 then error(0x9ae6) end
local wnOkI={boH2H,workspace}
if Vp[6](Vp[10][3])~=2299549494 then error(0x8f80) end
if EuOh then
table.insert(wnOkI,EuOh:FindFirstChild(((Vp[7]("tscYVzVstGWGsqsXsG",(0x7c),1)))))
if Vp[6](Vp[10][4])~=3707019505 then error(0x5768) end
table.insert(wnOkI,EuOh:FindFirstChild(((Vp[7]("DXeGeeRAeGezbqRDeWRDecDeDe",(0x7f),5)))))
end
for Bnt,J0B in ipairs(wnOkI)do
if J0B then
local nSIS,_gdT0=pcall(function()return J0B:GetDescendants()end)
if nSIS then
for _PP5i,VNUeg in ipairs(_gdT0)do
local yOKbi=VNUeg.ClassName
if(yOKbi==((Vp[7]("beWGftRczXGbeGRYAcXqGe",(0xa3),3)))or yOKbi==((Vp[7]("AWAXzfXYzzqfcfzbcVfbfqtstGfz",(0x2c),6)))or yOKbi==((Vp[7]("XbzGzRXDXRqc",(0x3c),4)) .. (Vp[7]("zqXVzXXDctqW",(0x3c),4)) .. (Vp[7]("zVzszsXDcqXV",(0x3c),4)) .. (Vp[7]("zbzGzs",(0x3c),4)))or yOKbi==((Vp[7]("sXWAWAYbsVsGstsXeVsGGzGeGR",(0xac),4))))and not _fqk[VNUeg]then
_fqk[VNUeg]=(((2-1)==0x1))
_v06[#_v06+(0x2b4-0x2b3)]=VNUeg
end
end
end
end
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3536) end
return _v06
end
local function qYYk5()
if(((2105*594+5)%73)==0x9)then end
local _Blqe={}
local DdbXk=(0x329-0x329)
if(((3031*372+3)%69)==0x34)then end
local function LNhco(_YwLg)
if(((241*2828+6)%48)>=0x30)then end
_Blqe[#_Blqe+((1+0xf7)-0xf7)]=tostring(_YwLg)
DdbXk=(Vp[9])({10,1,15,1,17},{(0x9-0x8)},DdbXk)
if DdbXk%(0x2c1-0x285)==(0x2c-0x2c)then task.wait()end
end
LNhco(((Vp[7]("bsbXqXVDWq",(0xd5),4)) .. (Vp[7]("qVWGtzcWVY",(0xd5),4)) .. (Vp[7]("WqqDtbYzcG",(0xd5),4)) .. (Vp[7]("WVYGqXteWt",(0xd5),4)) .. (Vp[7]("qtYeVA",(0xd5),4))))
if(((4067*3033+4)%65)==0x1)then end
LNhco("")
LNhco(((Vp[7]("cDfRAfqsqzzsDVDGDX",(0x27),2))))
if Vp[6](Vp[10][6])~=315608022 then error(0x51ba) end
LNhco(((Vp[7]("zbXefscbYbGW",(0x5d),1)))..tostring(game.Name))
LNhco(((Vp[7]("AGbcAcAVAsXGzfccfq",(0x13),4)))..tostring(game.PlaceId))
LNhco(((Vp[7]("cXYRWRYWGWVezs",(0xae),1)))..tostring(game.JobId))
local _WqD=JeV.LocalPlayer
if Vp[6](Vp[10][1])~=4010087772 then error(0xf171) end
if _WqD then
LNhco(((Vp[7]("eDbAbVDADseGDRDcAGzXADRqet",(0x93),5))).._WqD.Name..((Vp[7]("GRteGtfDVqtAVWcDtWfz",(0xd2),5)))..tostring(_WqD.UserId)..((Vp[7]("bfYDbbeqRtRGRcGqRbRDAtDfDRqt",(0xcd),4)))..tostring(_WqD.AccountAge)..((Vp[7]("tzVeqq",(0x14),2))))
end
if(((2595*2750+6)%42)>=0x2a)then end
local _fmq=JeV:GetPlayers()
LNhco("")
LNhco(((Vp[7]("sYsDGtbfccfW",(0x84),4)) .. (Vp[7]("DVcVqfbtcVqe",(0x84),4)) .. (Vp[7]("DfqqXebtXXXb",(0x84),4)) .. (Vp[7]("eezfcDbtXXcV",(0x84),4)) .. (Vp[7]("DtqszAGG",(0x84),4)))..#_fmq..((Vp[7]("XtWsYXfRszeGXX",(0x13),3))))
for iAcf,FHb0U in ipairs(_fmq)do
local swX={FHb0U.Name,((Vp[7]("ADqDcRfz",(0x4f),6)))..tostring(FHb0U.UserId)}
if Vp[6](Vp[10][2])~=4290792300 then error(0x3c1a) end
if FHb0U.DisplayName and FHb0U.DisplayName~=FHb0U.Name then swX[#swX+((1+0x206)-0x206)]=((Vp[7]("GbAcbfAYztzXzzXf",(0x7a),6)))..FHb0U.DisplayName end
if(((3491*1272+6)%39)==0x1e)then end
if FHb0U.Team then swX[#swX+(0x2a6-0x2a5)]=((Vp[7]("eDRXReRRzq",(0x87),5)))..FHb0U.Team.Name end
if(((3405*848+3)%48)==0x6)then end
local _cwIo=FHb0U.Character
if _cwIo then
local _ae0Y=_cwIo:FindFirstChildOfClass(((Vp[7]("ResVXzDGGfYbXWYz",(0x26),3))))
if _ae0Y then swX[#swX+(0xc8-0xc7)]=string.format(((Vp[7]("YDYYtYtXzcAfRtqRXqeVRcAY",(0xc0),1))),_ae0Y.Health,_ae0Y.MaxHealth)end
local xfMy5=_cwIo:FindFirstChild(((Vp[7]("RbRsRYbe",(0xf7),2)) .. (Vp[7]("RRRDRbeV",(0xf7),2)) .. (Vp[7]("GRRWRbDq",(0xf7),2)) .. (Vp[7]("GRRfeebf",(0xf7),2))))
if Vp[6](Vp[10][3])~=2299549494 then error(0xccca) end
if xfMy5 then swX[#swX+((1+0x2c0)-0x2c0)]=string.format(((Vp[7]("WAYAWbfAtGtz",(0x5b),2)) .. (Vp[7]("WDYVsVsVVcsz",(0x5b),2)) .. (Vp[7]("fWYfYDsDsDVG",(0x5b),2))),xfMy5.Position.X,xfMy5.Position.Y,xfMy5.Position.Z)end
end
LNhco(string.format(((Vp[7]("tYeezWzGzfRt",(0x7e),5))),iAcf,table.concat(swX,((Vp[7]("YctsGt",(0x8f),3))))))
end
if Vp[6](Vp[10][4])~=3707019505 then error(0x42e4) end
if _WqD and _WqD.Character then
local _rXbj1=_WqD.Character:FindFirstChildOfClass(((Vp[7]("WeWbWAYWsRsVstes",(0x1a),2))))
if Vp[6](Vp[10][5])~=1146672524 then error(0x2489) end
if _rXbj1 then
LNhco(string.format(((Vp[7]("GVRGGVeWeXeAebszecffqfYecAtDGWWqVDRzYAYYDR",(0x35),6)) .. (Vp[7]("RVsfWceAYGGRbsbtAzAXbRXfXGqRzsbYffAAXzfztG",(0x35),6)) .. (Vp[7]("GzsGecesDGRYDeAcDbGqzbesbGqGqWqAcGcAqRtetq",(0x35),6)) .. (Vp[7]("RqsVseseRDbXzVzWztzqAbDAcRAVXWttfXVe",(0x35),6))),
tostring(_rXbj1.WalkSpeed),tostring(_rXbj1.JumpPower),tostring(_rXbj1.JumpHeight),tostring(_rXbj1.UseJumpPower),_rXbj1.Health))
end
end
if Vp[6](Vp[10][6])~=315608022 then error(0x9282) end
LNhco("")
if(((1254*1852+4)%18)>=0x12)then end
LNhco(((Vp[7]("cVseDAbRAf",(0x59),6)) .. (Vp[7]("YqcqtzGzWY",(0x59),6)) .. (Vp[7]("teftGfVzVG",(0x59),6)) .. (Vp[7]("cfsRVWteRY",(0x59),6)) .. (Vp[7]("VVtfGbYb",(0x59),6))))
local p786A={}
if Vp[6](Vp[10][1])~=4010087772 then error(0x1f9e) end
local iam4S={}
if(((2186*3337+5)%91)>=0x5b)then end
for _QTb5,nmZ in ipairs(_acw9f)do
if pkSl5[nmZ]~=nil then p786A[#p786A+((1+0x222)-0x222)]=nmZ else iam4S[#iam4S+(0x1c-0x1b)]=nmZ end
end
if(((2935*2550+4)%41)==0xb)then end
LNhco(((Vp[7]("YfVXzGqtDsXYcAbz",(0x56),2)))..table.concat(p786A,((Vp[7]("cXfq",(0x36),4)))))
LNhco(((Vp[7]("sXAczYRGqfqecfcX",(0x69),1)))..table.concat(iam4S,((Vp[7]("tstG",(0xf9),5)))))
if(((3498*897+6)%42)==0x11)then end
local _NpYe=wfXv8()
if(((2918*2073+2)%81)==0x24)then end
for _Mhp,vC4ar in ipairs(_NpYe)do _OUml(vC4ar)end
if Vp[6](Vp[10][2])~=4290792300 then error(0x7edd) end
local GiCzv=_QqfM()
LNhco("")
if Vp[6](Vp[10][3])~=2299549494 then error(0x8a30) end
LNhco(((Vp[7]("zVzRXcfzWbGVtz",(0xf2),4)) .. (Vp[7]("WXGcfbYsYftGsV",(0xf2),4)) .. (Vp[7]("YYcAWWGztYsfGt",(0xf2),4)) .. (Vp[7]("fcGVWefXYqsctq",(0xf2),4)) .. (Vp[7]("sGWAfRYXReXq",(0xf2),4)))..#GiCzv..((Vp[7]("RGAVqqAVzDcqYW",(0xc3),6))))
for Yu8j=((1+0x101)-0x101),math.min(#GiCzv,(0x109-0x91))do
local _RXJ=GiCzv[Yu8j]
if(((3782*611+3)%36)>=0x24)then end
local _zud1u={}
if Vp[6](Vp[10][4])~=3707019505 then error(0xb8cb) end
for tjIHW,z5OuN in ipairs(_NpYe)do
local OKq0c=wg46[z5OuN]or""
if Vp[6](Vp[10][5])~=1146672524 then error(0x699a) end
if#OKq0c>(0x12d-0x12d)and string.find(OKq0c,_RXJ.Name,((1+0x1d8)-0x1d8),((0x0==0x0)))then
_zud1u[#_zud1u+(0x2e2-0x2e1)]=z5OuN:GetFullName()
if#_zud1u>=(0x3*0x1+0x1)then break end
end
end
if(((3610*3296+1)%17)==0xf)then end
local xpK=(Vp[9])({10,1,19,15,1,1},{(0xe0-0xe0)},_zud1u)and(((Vp[7]("VbtWVRWD",(0x57),4)))..table.concat(_zud1u,((Vp[7]("GcRY",(0x9e),6)))))or""
if Vp[6](Vp[10][6])~=315608022 then error(0xb560) end
LNhco(string.format(((Vp[7]("XAeYRWAzReDtYWfzRXtYAf",(0xec),3))),_RXJ.ClassName,_RXJ:GetFullName(),xpK))
end
if(((3135*955+2)%65)==0x3e)then end
LNhco("")
LNhco(((Vp[7]("YYVWcccWcb",(0xca),2)) .. (Vp[7]("tDRAeGWteb",(0xca),2)) .. (Vp[7]("RGGfVeRbsq",(0xca),2)) .. (Vp[7]("sYVWGGeYWY",(0xca),2)) .. (Vp[7]("eX",(0xca),2))))
if(((434*1937+1)%95)==0x10)then end
local Dy8ME={}
if Vp[6](Vp[10][1])~=4010087772 then error(0x1d97) end
for _vF03,_FZAVG in pairs(_sZ8)do Dy8ME[#Dy8ME+((1+0x2f7)-0x2f7)]=_vF03..((Vp[7]("fs",(0x68),5)))..tostring(_FZAVG.mode)end
LNhco(#Dy8ME>((0+0xe0)-0xe0)and table.concat(Dy8ME,((Vp[7]("YYss",(0x7d),4))))or((Vp[7]("XWtbGqGbqG",(0x8),4))))
LNhco("")
if Vp[6](Vp[10][2])~=4290792300 then error(0x7f75) end
LNhco(((Vp[7]("ffcAcAAqbDDV",(0x65),5)) .. (Vp[7]("zDecbzAfeebq",(0x65),5)) .. (Vp[7]("zYRGDGAzeADR",(0x65),5)) .. (Vp[7]("zseWeDAqeVDt",(0x65),5)) .. (Vp[7]("zbDRDV",(0x65),5))))
if(((2703*3405+3)%24)==0x14)then end
if#z5F==(0x2ba-0x2ba)then
LNhco(((Vp[7]("YzRXAfAADGDVRGVV",(0x7d),1))))
else
if Vp[6](Vp[10][3])~=2299549494 then error(0x45dc) end
for _pqS=math.max(((1+0xed)-0xed),#z5F-(0x35c-0x321)),#z5F do LNhco(z5F[_pqS])end
end
LNhco("")
LNhco(((Vp[7]("XXAbDsXGqXbbcXtbAXezDfDR",(0x2d),2)) .. (Vp[7]("AGqzDsqfXAbAtcqVAGVAtWXW",(0x2d),2)) .. (Vp[7]("sAftqVbeqetczfcXfeXW",(0x2d),2)))..#_NpYe..((Vp[7]("eWWVtttGsqAqXq",(0x3e),1))))
local _KDL3P=((42000+0x140)-0x140)
if Vp[6](Vp[10][4])~=3707019505 then error(0xc406) end
for _H5wVO,_EauzE in ipairs(_NpYe)do
local mzw=wg46[_EauzE]or""
LNhco(string.format(((Vp[7]("DzDRDbDYzeYDcqtW",(0xb7),5)) .. (Vp[7]("DXDXqbDYDDYDfRYe",(0xb7),5)) .. (Vp[7]("sbtsfqsttXzeYY",(0xb7),5))),_EauzE.ClassName,_EauzE:GetFullName(),#mzw))
if#mzw>(0x1cb-0x1cb)and _KDL3P>(0x57-0x57)then
local SHT5=string.sub(mzw,(0x59-0x58),math.min(#mzw,(0x5a9*0x2+0x44e)))
if Vp[6](Vp[10][5])~=1146672524 then error(0x5d0e) end
LNhco(SHT5)
_KDL3P=(Vp[9])({10,1,10,2,19,13},{},_KDL3P,SHT5)
end
if _KDL3P<=(0x1ff-0x1ff)then
LNhco(((Vp[7]("YfRDXYAtDt",(0x79),1)) .. (Vp[7]("zeXzbsqcAf",(0x79),1)) .. (Vp[7]("eXAtARbGqt",(0x79),1)) .. (Vp[7]("AbRbAbqDDc",(0x79),1)) .. (Vp[7]("AezfGs",(0x79),1))))
if(((3121*2039+5)%30)>=0x1e)then end
break
end
end
LNhco("")
LNhco(((Vp[7]("eGetRXWVtttGWYfztYGqVsctbczqXq",(0xa4),5)) .. (Vp[7]("AWzzAGARAezfAGqbAqXzqeXfqfXDXq",(0xa4),5))))
if Vp[6](Vp[10][6])~=315608022 then error(0x411f) end
LNhco(_Zd2lM(boH2H,((2+0xad)-0xad),((400+0x317)-0x317)))
if Vp[6](Vp[10][1])~=4010087772 then error(0x2541) end
LNhco("")
if Vp[6](Vp[10][2])~=4290792300 then error(0x5bf0) end
LNhco(((Vp[7]("zVAcqstfVs",(0x2),1)) .. (Vp[7]("GtcWYWGcYD",(0x2),1)) .. (Vp[7]("YcGtqseXzV",(0x2),1)) .. (Vp[7]("RtRRDYbezz",(0x2),1)) .. (Vp[7]("eVRs",(0x2),1))))
if(((3964*1212+4)%51)==0x2b)then end
LNhco(_Zd2lM(workspace,(0x141-0x13f),(0x3520-0x3390)))
LNhco("")
LNhco(((Vp[7]("qsXfWGRDeseq",(0x7b),6)) .. (Vp[7]("qGqfWsqsfWsW",(0x7b),6)) .. (Vp[7]("XbfYWYcqtDsf",(0x7b),6)) .. (Vp[7]("zsXXWGtWqqsf",(0x7b),6)) .. (Vp[7]("tctXsc",(0x7b),6))))
if Vp[6](Vp[10][3])~=2299549494 then error(0xe2e0) end
local Z4W=_UQMaI(((Vp[7]("YAsWYqsVGsGRGDRsGz",(0xc4),4))))
if(((3192*2268+2)%73)==0x33)then end
if Z4W then
local _U1ai,zX9Lv=pcall(Z4W,((Vp[7]("Rc",(0xaa),4))))
if Vp[6](Vp[10][4])~=3707019505 then error(0x8dcd) end
if _U1ai and type(zX9Lv)==((Vp[7]("XAqAqbcVfq",(0x4c),6)))then
for _LvX=(0x23-0x22),math.min(#zX9Lv,((60+0x1f4)-0x1f4))do LNhco(tostring(zX9Lv[_LvX]))end
end
else
if(((436*2817+5)%33)==0x14)then end
LNhco(((Vp[7]("WAeDtDRzRARqqqbcAcXVqsAeXbcqbt",(0xcf),3))))
end
LNhco("")
LNhco(((Vp[7]("DADfYYRXAGAXDeRbbsqAeDDYfsYeWX",(0x63),1))))
if#Fyd==((0+0x1fb)-0x1fb)then
LNhco(((Vp[7]("fDDDbDGtzzAARGWA",(0x84),2))))
else
for PutN=math.max((0x2f9-0x2f8),#Fyd-(0x2f2-0x2d5)),#Fyd do LNhco(Fyd[PutN])end
end
local ya0q=table.concat(_Blqe,((Vp[7]("Wf",(0xc0),6))))
if Vp[6](Vp[10][5])~=1146672524 then error(0x1879) end
if#ya0q>((60000+0x31c)-0x31c)then
ya0q=string.sub(ya0q,(0x19-0x18),((60000+0xfa)-0xfa))..((Vp[7]("YXDfeWGYVeVDWfWRGV",(0x7b),2)) .. (Vp[7]("scRzbXGfzDDeRGAqqR",(0x7b),2)) .. (Vp[7]("fAeqbzGWbGXcReAWAs",(0x7b),2)))
end
return ya0q
end
local function _I0f4(e1wBb)
if Vp[6](Vp[10][6])~=315608022 then error(0x2b54) end
local _zWltR=_UQMaI(((Vp[7]("AbzzzszGXAXVXG",(0x39),4))))or _UQMaI(((Vp[7]("eRefeseqbYDGbebtbVARbqAV",(0xfc),4))))
if Vp[6](Vp[10][1])~=4010087772 then error(0xc7f1) end
if not _zWltR then
local _ZfS=pkSl5.syn
if type(_ZfS)==((Vp[7]("WqRfYVbYes",(0x2e),3)))and type(_ZfS.request)==((Vp[7]("AcbsAtztAszszYzb",(0x22),4)))then _zWltR=_ZfS.request end
end
if not _zWltR then return nil,((Vp[7]("sDcctfsbtfqfeqXXzAeGzAAD",(0x38),5)) .. (Vp[7]("sDfYcqDVqtfRcbctffctfDWW",(0x38),5)) .. (Vp[7]("XWqzqtqVzqcqfqcscffWfzfq",(0x38),5)))end
local _JUcZK,N2v5G=pcall(_zWltR,e1wBb)
if not _JUcZK then return nil,tostring(N2v5G)end
if(((421*1233+2)%78)==0x24)then end
if type(N2v5G)~=((Vp[7]("WtYtYtWfWq",(0xe3),5)))then return nil,((Vp[7]("fDtbYAReezzbRXGAzsGcGftYAWRWcc",(0xa1),3)))end
if(((1244*2006+4)%79)>=0x4f)then end
return N2v5G,nil
end
local function _CJYw6(_qp50)
local _PIxW={}
local _x4AVb=(0x233-0x232)
local UCZP=(Vp[9])({10,1,19},{},_qp50)
if(((2183*1161+2)%24)==0x8)then end
while _x4AVb<=UCZP do
local _BE1kW,yQT1=string.find(_qp50,((Vp[7]("XAqfqs",(0x48),4))),_x4AVb,(((0x1+0x0)==0x1)))
if not _BE1kW then
_PIxW[#_PIxW+((1+0xd1)-0xd1)]={kind=((Vp[7]("RceWeseq",(0x4),5))),value=string.sub(_qp50,_x4AVb)}
if Vp[6](Vp[10][2])~=4290792300 then error(0x544b) end
break
end
if _BE1kW>_x4AVb then
_PIxW[#_PIxW+(0xc3-0xc2)]={kind=((Vp[7]("eRDAeXDG",(0x8),4))),value=string.sub(_qp50,_x4AVb,_BE1kW-((1+0x216)-0x216))}
end
if Vp[6](Vp[10][3])~=2299549494 then error(0xbcca) end
local am8A=string.find(_qp50,((Vp[7]("eY",(0xca),3))),yQT1,((0x0==0x0)))
if Vp[6](Vp[10][4])~=3707019505 then error(0xef65) end
local kD0,_RUCn
if(((3062*2782+5)%52)==0x21)then end
if am8A then
kD0=string.sub(_qp50,yQT1+(0x2-0x1),am8A-(0x306-0x305))
if(((3403*1128+4)%33)==0x18)then end
_RUCn=(Vp[9])({10,1,15,1,17},{(0x2e6-0x2e5)},am8A)
else
if(((353*2988+1)%15)>=0xf)then end
kD0=string.sub(_qp50,yQT1+((1+0x2ac)-0x2ac))
_RUCn=(Vp[9])({10,1,15,1,17},{(0xbd-0xbc)},UCZP)
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3f53) end
local _c5g5,bVVx=string.find(_qp50,((Vp[7]("cAbGYX",(0xa7),3))),_RUCn,(((2-1)==0x1)))
if(((1867*3295+4)%92)==0x4f)then end
if not _c5g5 then
_PIxW[#_PIxW+(0x118-0x117)]={kind=((Vp[7]("qWXYfefY",(0x5b),1))),lang=xQpyb(kD0),value=string.sub(_qp50,_RUCn)}
break
end
if(((1606*3799+5)%20)==0x9)then end
_PIxW[#_PIxW+(0x42-0x41)]={kind=((Vp[7]("WfGcGRGA",(0xed),5))),lang=xQpyb(kD0),value=string.sub(_qp50,_RUCn,_c5g5-(0x2e7-0x2e6))}
if Vp[6](Vp[10][6])~=315608022 then error(0x8831) end
_x4AVb=(Vp[9])({10,1,15,1,17},{(0x1a2-0x1a1)},bVVx)
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x967e) end
return _PIxW
end
local _egyaC
if Vp[6](Vp[10][2])~=4290792300 then error(0xb37c) end
local OJd
local vKm={
bg=Color3.fromHex(((Vp[7]("WXYescsGYeGsRD",(0x4b),2)))),
panel=Color3.fromHex(((Vp[7]("GesXGXRcRzetRz",(0x8d),6)))),
panel2=Color3.fromHex(((Vp[7]("RcetezXReAqsAc",(0xd),3)))),
surface=Color3.fromHex(((Vp[7]("YAWVYfseGVcqGG",(0x73),1)))),
surface2=Color3.fromHex(((Vp[7]("zGAcDAzezRzGzb",(0x84),5)))),
border=Color3.fromHex(((Vp[7]("GzeczXtWWYDRqG",(0x3a),3)))),
borderSoft=Color3.fromHex(((Vp[7]("YqYYYAYqsfseYb",(0x7e),4)))),
accent=Color3.fromHex(((Vp[7]("VtVcbWzteeesRY",(0xe1),1)))),
accent2=Color3.fromHex(((Vp[7]("DfWeVeVRWXVYVs",(0xbd),5)))),
accent3=Color3.fromHex(((Vp[7]("bVAAbVAWbcAGVR",(0xb6),5)))),
text=Color3.fromHex(((Vp[7]("RAXWDWAXWqtRYR",(0x43),1)))),
muted=Color3.fromHex(((Vp[7]("VezebVDcGYfDGX",(0xb3),3)))),
dim=Color3.fromHex(((Vp[7]("YYWsVYYbYzYcYf",(0xc3),5)))),
success=Color3.fromHex(((Vp[7]("qWqVXzqYqqfVtb",(0xaa),2)))),
danger=Color3.fromHex(((Vp[7]("sAszGDGbRfGDDW",(0x31),2)))),
userBubble=Color3.fromHex(((Vp[7]("AGAXzezqqeqcXb",(0x2f),6)))),
aiBubble=Color3.fromHex(((Vp[7]("RsDebAWqVVYssY",(0x4d),1)))),
codeBg=Color3.fromHex(((Vp[7]("VXWYstYsGfsRsW",(0xb6),6)))),
white=Color3.fromHex(((Vp[7]("ffsesDsqscsYss",(0xe5),5)))),
}
wAg()
do
local _W1SF4=vKm
local Qbf8h=game:GetService(((Vp[7]("VcfGtDtt",(0x81),4)) .. (Vp[7]("VAfAfqfq",(0x81),4)) .. (Vp[7]("ffVGtDtt",(0x81),4)) .. (Vp[7]("cqtftAtq",(0x81),4))))
local function _SKL(htEr,_NDA)
if Vp[6](Vp[10][3])~=2299549494 then error(0x3dac) end
local _vZm=Instance.new(((Vp[7]("sRYVYzYszfXecGfA",(0xb6),3))))
_vZm.CornerRadius=UDim.new((0x15f-0x15f),_NDA or(0x8*0x1+0x0))
if(((529*64+5)%29)==0x2)then end
_vZm.Parent=htEr
return _vZm
end
local function TNM(anA6i,YeqZn,daQQE,pHclF)
local _hnp=Instance.new(((Vp[7]("YqsXGbRGetGDGeRX",(0xbe),6))))
_hnp.Color=YeqZn or _W1SF4.border
if Vp[6](Vp[10][4])~=3707019505 then error(0xda11) end
_hnp.Thickness=pHclF or(0xcf-0xce)
_hnp.Transparency=daQQE or(0x304-0x304)
_hnp.Parent=anA6i
if(((251*3631+3)%43)==0x7)then end
return _hnp
end
local function bDpv(_SIfN4,_uyHox,_ZguOs,_A3dl,SX3,_nknbL)
if(((3500*177+6)%70)>=0x46)then end
local U5vM=Instance.new(((Vp[7]("VbWfWVWDYcRDYqstGAeW",(0x10),2))))
if(((3394*2315+3)%71)>=0x47)then end
U5vM.AutoButtonColor=(((0x1-0x1)==0x2))
U5vM.BorderSizePixel=((0+0x1d9)-0x1d9)
if(((3095*3297+2)%82)==0x2f)then end
U5vM.BackgroundColor3=_A3dl or _W1SF4.panel2
if(((663*1787+3)%91)>=0x5b)then end
U5vM.Text=_uyHox
U5vM.TextColor3=SX3 or _W1SF4.text
U5vM.Font=Enum.Font.GothamBold
if(((2816*2251+1)%57)>=0x39)then end
U5vM.TextSize=(0x3*0x4+0x0)
U5vM.Size=_ZguOs
if Vp[6](Vp[10][5])~=1146672524 then error(0xdcb5) end
U5vM.Parent=_SIfN4
_SKL(U5vM,(0x2e5-0x2dd))
if _nknbL then
U5vM.MouseButton1Click:Connect(_nknbL)
end
return U5vM
end
if(((3429*1899+3)%94)>=0x5e)then end
local ejG,aBBLH=pcall(function()
local _wFzDb=Instance.new(((Vp[7]("ecRbAcDcbcbGbfAGzX",(0xc7),2))))
_wFzDb.Name=((Vp[7]("ccccsRszstWzWt",(0x99),1)))
_wFzDb.ResetOnSpawn=((not(0x0==0x0)))
_wFzDb.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_wFzDb.DisplayOrder=(0x6efa*0x2+0xa8ab)
_wFzDb.IgnoreGuiInset=(((2-1)==0x1))
local _Gmzz=pcall(function()_wFzDb.Parent=_oBvsN end)
if not _Gmzz or not _wFzDb.Parent then
local _QgXs=JeV.LocalPlayer
if _QgXs then
local RHxt=_QgXs:FindFirstChildOfClass(((Vp[7]("qDqfqfqDfVfbfbVDtb",(0x48),1))))
if not RHxt then
local tMY8y,_fZC7=pcall(function()return _QgXs:WaitForChild(((Vp[7]("zVfDcRtYtDVcGtYzGt",(0x6f),1))),(0x78-0x73))end)
if tMY8y then RHxt=_fZC7 end
end
if RHxt then pcall(function()_wFzDb.Parent=RHxt end)end
end
end
if not _wFzDb.Parent then error(((Vp[7]("cXWDczczsY",(0x78),6)) .. (Vp[7]("WVXsqeYAfW",(0x78),6)) .. (Vp[7]("bXbGRzVVVA",(0x78),6)) .. (Vp[7]("Dtztztzbqf",(0x78),6)) .. (Vp[7]("zqqW",(0x78),6))))end
return _wFzDb
end)
if not(ejG and aBBLH)then
warn(((Vp[7]("qYqAcXcRcGWeRsXAAXesAGXq",(0x4c),4)) .. (Vp[7]("VccXcYfsWWRWXszseVzsqGDt",(0x4c),4)) .. (Vp[7]("AWbqGYbbbVRfbDAXVXYz",(0x4c),4)))..tostring(aBBLH))
OJd={Tabs={}}
if(((2258*3916+6)%82)==0x3)then end
_egyaC={Notify=function()end}
if(((3722*436+5)%19)==0x9)then end
return
end
if(((2221*23+2)%75)>=0x4b)then end
OJd={Tabs={}}
local VbQ=Vector2.new((0x6*0x2+0x4f4),(0x39e-0xce))
if(((1179*1327+4)%86)>=0x56)then end
pcall(function()
local _KHbU0=workspace.CurrentCamera
if _KHbU0 and _KHbU0.ViewportSize and _KHbU0.ViewportSize.X>(0x28b-0x28b)and _KHbU0.ViewportSize.Y>(0x0-0x0)then
VbQ=_KHbU0.ViewportSize
end
end)
local Leu=math.min(math.max((0x2a8-0x154),tonumber(zW2l.uiW)or((660+0x72)-0x72)),math.max((0x51*0x2+0xb2),VbQ.X-(0x130-0x120)))
local oQKT=math.min(math.max(((320+0xc6)-0xc6),tonumber(zW2l.uiH)or(0x33a-0x11e)),math.max(((320+0x363)-0x363),VbQ.Y-(0x23b-0x22b)))
if Vp[6](Vp[10][6])~=315608022 then error(0x8eb0) end
local _ArtXV=Instance.new(((Vp[7]("sDGbGRetsq",(0xce),6))))
_ArtXV.Name=((Vp[7]("RXezDqDAbRzf",(0xd0),2)))
if Vp[6](Vp[10][1])~=4010087772 then error(0xb3d2) end
_ArtXV.Size=UDim2.fromOffset(Leu,oQKT)
_ArtXV.Position=UDim2.fromOffset(math.floor((VbQ.X-Leu)/(0x72-0x70)),math.floor((VbQ.Y-oQKT)/(0x1cf-0x1cd)))
_ArtXV.BackgroundColor3=_W1SF4.bg
_ArtXV.BackgroundTransparency=math.clamp(tonumber(zW2l.panelTransparency)or(0.1+0x0),(0x0-0x0),(0.9*1.0))
if(((3963*366+5)%97)==0x26)then end
_ArtXV.BorderSizePixel=(0x1c0-0x1c0)
_ArtXV.Active=((not(0x1==0x0)))
if Vp[6](Vp[10][2])~=4290792300 then error(0x910d) end
_ArtXV.ClipsDescendants=(((2-1)==0x1))
_ArtXV.Parent=aBBLH
_SKL(_ArtXV,(0x27d-0x273))
if Vp[6](Vp[10][3])~=2299549494 then error(0xd8a6) end
TNM(_ArtXV,_W1SF4.border,(0.15*1.0))
local _E9pg=Instance.new(((Vp[7]("scGfsXRRsY",(0xd8),6))))
_E9pg.Name=((Vp[7]("qDXDXWqfqztYcbqq",(0x4a),4)))
_E9pg.Size=UDim2.new((0xbb-0xba),(0x0-0x0),((0+0x1f1)-0x1f1),(0x1a8-0x17a))
_E9pg.BackgroundColor3=_W1SF4.panel
_E9pg.BackgroundTransparency=(0.05*1.0)
_E9pg.BorderSizePixel=(0x132-0x132)
_E9pg.Active=((1<2))
_E9pg.Parent=_ArtXV
local xSM=Instance.new(((Vp[7]("DcqzGsbtDX",(0x35),3))))
xSM.Position=UDim2.new((0x2b7-0x2b7),(0x35f-0x35f),((0+0x2b4)-0x2b4),(0x335-0x308))
xSM.Size=UDim2.new(((1+0x321)-0x321),(0xaf-0xaf),((0+0x187)-0x187),(0x301-0x300))
xSM.BackgroundColor3=_W1SF4.borderSoft
if(((1858*1671+6)%66)>=0x42)then end
xSM.BorderSizePixel=(0x1e1-0x1e1)
xSM.Parent=_ArtXV
if(((3604*1811+1)%75)==0x43)then end
local jgxtg=Instance.new(((Vp[7]("VWcztVfAte",(0x76),4))))
if(((1867*2960+5)%19)>=0x13)then end
jgxtg.Size=UDim2.fromOffset((0x2e9-0x2e6),(0x11*0x1+0x1))
if(((2271*2302+6)%82)==0x31)then end
jgxtg.Position=UDim2.fromOffset((0x5*0x2+0x4),(0xa8-0x9a))
jgxtg.BackgroundColor3=_W1SF4.accent
if Vp[6](Vp[10][4])~=3707019505 then error(0xbf1f) end
jgxtg.BorderSizePixel=(0x154-0x154)
if Vp[6](Vp[10][5])~=1146672524 then error(0xdcb8) end
jgxtg.Parent=_E9pg
if(((1172*1975+1)%49)==0x13)then end
_SKL(jgxtg,(0x28-0x26))
if(((2194*2488+2)%62)>=0x3e)then end
local tUWm=Instance.new(((Vp[7]("WDGfXWWbVAzWDeeqtf",(0x9b),3))))
if Vp[6](Vp[10][6])~=315608022 then error(0x53e4) end
tUWm.BackgroundTransparency=(0x1f8-0x1f7)
tUWm.Position=UDim2.fromOffset((0x4*0x2+0x10),(0x1d-0x1d))
if Vp[6](Vp[10][1])~=4010087772 then error(0x5818) end
tUWm.Size=UDim2.fromOffset((0xa*0x6+0x2),(0x21a-0x1ec))
tUWm.Text=((Vp[7]("XtXtqs",(0x37),1)))
if(((1247*801+5)%80)==0x46)then end
tUWm.Font=Enum.Font.GothamBold
tUWm.TextSize=(0x5*0x3+0x1)
if(((2468*897+5)%70)==0x34)then end
tUWm.TextColor3=_W1SF4.text
if Vp[6](Vp[10][2])~=4290792300 then error(0xc2fc) end
tUWm.TextXAlignment=Enum.TextXAlignment.Left
tUWm.Parent=_E9pg
if(((1150*3137+5)%58)==0x20)then end
local _HZyx=Instance.new(((Vp[7]("WfYtWqseWs",(0xf7),6))))
if(((2804*3226+4)%73)==0x3d)then end
_HZyx.Name=((Vp[7]("sYYzsfYY",(0xb5),4)))
_HZyx.Position=UDim2.fromOffset(((92+0x42)-0x42),(0x37-0x2e))
_HZyx.Size=UDim2.new((0x1e2-0x1e1),-(0x70a-0x6a0),(0x1c7-0x1c7),(0xb*0x2+0x6))
if Vp[6](Vp[10][3])~=2299549494 then error(0x86ed) end
_HZyx.BackgroundTransparency=(0x312-0x311)
if Vp[6](Vp[10][4])~=3707019505 then error(0xcfad) end
_HZyx.Parent=_E9pg
if Vp[6](Vp[10][5])~=1146672524 then error(0xd451) end
local z9z=Instance.new(((Vp[7]("cqfXfRVRVzVqcWtWVbYcWeWz",(0xd1),5))))
if(((1610*1608+1)%88)==0x21)then end
z9z.FillDirection=Enum.FillDirection.Horizontal
z9z.Padding=UDim.new((0x277-0x277),(0x26c-0x268))
z9z.VerticalAlignment=Enum.VerticalAlignment.Center
z9z.SortOrder=Enum.SortOrder.LayoutOrder
z9z.Parent=_HZyx
if Vp[6](Vp[10][6])~=315608022 then error(0x9a86) end
local WIS3=Instance.new(((Vp[7]("zYDXAWbzAD",(0x17),4))))
WIS3.Name=((Vp[7]("eWDfbfDebsbAXq",(0xc6),2)))
WIS3.Position=UDim2.new((0x0-0x0),(0x0-0x0),((0+0xaa)-0xaa),(0x398-0x36a))
WIS3.Size=UDim2.new((0x14-0x13),(0x110-0x110),((1+0x376)-0x376),-(0x312-0x2e4))
WIS3.BackgroundTransparency=(0x197-0x196)
WIS3.BorderSizePixel=(0x1b7-0x1b7)
if(((3585*3777+2)%66)==0xa)then end
WIS3.Parent=_ArtXV
if(((1369*3630+4)%50)==0x2)then end
local lB3=Instance.new(((Vp[7]("AVAeVqsYzbcfeWeqzc",(0x7a),3))))
lB3.PaddingTop=UDim.new((0x276-0x276),(0x17e-0x172))
lB3.PaddingBottom=UDim.new(((0+0x319)-0x319),(0x11e-0x112))
lB3.PaddingLeft=UDim.new((0x2ba-0x2ba),(0x4*0x3+0x0))
if Vp[6](Vp[10][1])~=4010087772 then error(0x1eba) end
lB3.PaddingRight=UDim.new((0x273-0x273),((12+0x201)-0x201))
lB3.Parent=WIS3
if(((83*36+4)%34)>=0x22)then end
local _Hkn={
{key=((Vp[7]("RsDcDcDA",(0xe9),2))),label=((Vp[7]("WtVYVWsRzAqb",(0x4b),1)))},
{key=((Vp[7]("bcbtbs",(0xf),4))),label=((Vp[7]("XzcczfYbcqbY",(0xd4),3)))},
{key=((Vp[7]("czfXcA",(0x3f),5))),label=((Vp[7]("bWXfqAzteYbY",(0x96),1)))},
{key=((Vp[7]("fqtbVVVf",(0x86),1))),label=((Vp[7]("VqYqsWteWAWR",(0x92),5)))},
{key=((Vp[7]("efeVDc",(0xf9),4))),label=((Vp[7]("cRVesRVftARW",(0x59),6)))},
}
local kU7={}
local gr0=nil
local function _oGbZy(ZBB1)
if gr0==ZBB1 or not OJd.Tabs[ZBB1]then return end
if Vp[6](Vp[10][2])~=4290792300 then error(0xef36) end
gr0=ZBB1
for SUcXh,oOK in pairs(OJd.Tabs)do
oOK.Visible=(Vp[9])({10,1,10,2,14},{},SUcXh,ZBB1)
end
if Vp[6](Vp[10][3])~=2299549494 then error(0x70ce) end
for yLs,_ZdAFC in pairs(kU7)do
local JAh=(Vp[9])({10,1,10,2,14},{},yLs,ZBB1)
_ZdAFC.BackgroundColor3=JAh and _W1SF4.panel2 or _W1SF4.panel
_ZdAFC.BackgroundTransparency=JAh and(0x0-0x0)or((1+0x1f8)-0x1f8)
if(((2231*591+1)%18)>=0x12)then end
_ZdAFC.TextColor3=JAh and _W1SF4.accent or _W1SF4.muted
end
end
OJd.SelectTab=_oGbZy
if(((2779*3240+2)%49)==0xe)then end
for Ctn2,_PybFq in ipairs(_Hkn)do
local _Ux2D
if _PybFq.key==((Vp[7]("XfqbqbcG",(0x8e),2)))then
_Ux2D=Instance.new(((Vp[7]("AADzWDfDGD",(0xe1),3))))
else
_Ux2D=Instance.new(((Vp[7]("RbeAeebVecbDADAXzDXVXqqbqYXX",(0x5c),6))))
if(((1024*3116+3)%82)==0xa)then end
_Ux2D.ScrollBarThickness=(0x221-0x21f)
if Vp[6](Vp[10][4])~=3707019505 then error(0x58b5) end
_Ux2D.ScrollBarImageColor3=_W1SF4.border
_Ux2D.CanvasSize=UDim2.new((0x13e-0x13e),(0x0-0x0),(0x10c-0x10c),(0x298-0x298))
_Ux2D.AutomaticCanvasSize=Enum.AutomaticSize.Y
_Ux2D.ScrollingDirection=Enum.ScrollingDirection.Y
if(((736*192+1)%58)==0x23)then end
_Ux2D.ElasticBehavior=Enum.ElasticBehavior.Never
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x2bc1) end
_Ux2D.Name=_PybFq.key
_Ux2D.Size=UDim2.new((0x3a-0x39),(0x0-0x0),(0x260-0x25f),(0x1ed-0x1ed))
if Vp[6](Vp[10][6])~=315608022 then error(0xd417) end
_Ux2D.BackgroundTransparency=((1+0x22f)-0x22f)
if Vp[6](Vp[10][1])~=4010087772 then error(0xdbb7) end
_Ux2D.BorderSizePixel=(0x1ac-0x1ac)
_Ux2D.Visible=(((0x1-0x1)==0x2))
_Ux2D.Parent=WIS3
OJd.Tabs[_PybFq.key]=_Ux2D
if(((536*2605+1)%38)>=0x26)then end
local rC0=bDpv(_HZyx,_PybFq.label,UDim2.fromOffset((0x1e*0x1+0xc),(0x8*0x3+0x4)),_W1SF4.panel,_W1SF4.muted,function()
_oGbZy(_PybFq.key)
end)
if(((2685*571+3)%80)>=0x50)then end
rC0.Name=((Vp[7]("RXbsbsRX",(0x91),5))).._PybFq.key
rC0.LayoutOrder=Ctn2
if Vp[6](Vp[10][2])~=4290792300 then error(0xa39e) end
rC0.TextSize=(0x2*0x2+0x7)
if Vp[6](Vp[10][3])~=2299549494 then error(0x5683) end
rC0.BackgroundTransparency=((1+0x264)-0x264)
if(((2466*2862+4)%38)==0x24)then end
kU7[_PybFq.key]=rC0
end
local kG26=((0x0==0x0))
if Vp[6](Vp[10][4])~=3707019505 then error(0xfc03) end
local _xAq6
if(((3364*3005+6)%69)==0x10)then end
local function tVCFT(_kT8xS)
kG26=_kT8xS
if(((1456*1236+5)%95)==0x4d)then end
_ArtXV.Visible=_kT8xS
if _xAq6 then
_xAq6.BackgroundTransparency=_kT8xS and(0.45*1.0)or(0.3+0x0)
end
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x88bd) end
local xpsw6=(0x4da-0x4ac)
if(((2610*661+5)%20)>=0x14)then end
_xAq6=Instance.new(((Vp[7]("zGAbbzAsqzAqzYzDXWXD",(0x27),4))))
_xAq6.Name=((Vp[7]("WeYbYYYtGcWqYfsWYs",(0x9e),4)))
_xAq6.Size=UDim2.fromOffset(xpsw6,xpsw6)
_xAq6.Position=UDim2.fromOffset(
math.clamp(VbQ.X-xpsw6-((16+0x91)-0x91),(0x8a-0x84),math.max((0x3*0x2+0x0),VbQ.X-xpsw6-(0x2*0x2+0x2))),
math.clamp((0x22*0x2+0x18),(0x6*0x1+0x0),math.max((0x3*0x2+0x0),VbQ.Y-xpsw6-(0x2*0x2+0x2)))
)
if Vp[6](Vp[10][6])~=315608022 then error(0x7004) end
_xAq6.BackgroundColor3=_W1SF4.panel2
if(((127*3378+5)%40)==0x1c)then end
_xAq6.BackgroundTransparency=(0.45*1.0)
if Vp[6](Vp[10][1])~=4010087772 then error(0x1b7f) end
_xAq6.Text=((Vp[7]("RReDeW",(0xdd),4)))
_xAq6.TextColor3=_W1SF4.text
if(((2645*1955+2)%50)==0x1a)then end
_xAq6.Font=Enum.Font.GothamBold
if Vp[6](Vp[10][2])~=4290792300 then error(0xdaba) end
_xAq6.TextSize=(0x8c-0x83)
_xAq6.AutoButtonColor=(((0x1-0x1)==0x2))
_xAq6.Active=(((2-1)==0x1))
_xAq6.Parent=aBBLH
if(((787*661+4)%54)==0x1a)then end
_SKL(_xAq6,(0x159-0x142))
if Vp[6](Vp[10][3])~=2299549494 then error(0xb172) end
TNM(_xAq6,_W1SF4.accent,(0.55*1.0))
local GuB=(((1+1)==0x1))
local _yWYM=((0x0==0x1))
local X0rC=nil
if Vp[6](Vp[10][4])~=3707019505 then error(0x58a6) end
local hHLOx=nil
_xAq6.InputBegan:Connect(function(_M4zDA)
if _M4zDA.UserInputType==Enum.UserInputType.MouseButton1 or _M4zDA.UserInputType==Enum.UserInputType.Touch then
GuB=((1<2))
_yWYM=((0x0==0x1))
X0rC=_M4zDA.Position
hHLOx=_xAq6.AbsolutePosition
end
end)
if Vp[6](Vp[10][5])~=1146672524 then error(0x28e5) end
Qbf8h.InputChanged:Connect(function(ZjX)
if not GuB then return end
if ZjX.UserInputType~=Enum.UserInputType.MouseMovement and ZjX.UserInputType~=Enum.UserInputType.Touch then
return
end
local YCbyp=ZjX.Position-X0rC
if math.abs(YCbyp.X)>(0x4*0x1+0x1)or math.abs(YCbyp.Y)>(0x5*0x1+0x0)then
_yWYM=(((2-1)==0x1))
end
local QLmn=math.clamp(hHLOx.X+YCbyp.X,(0x30-0x2a),math.max(((6+0x27)-0x27),VbQ.X-xpsw6-((6+0xa1)-0xa1)))
local hqTLS=math.clamp(hHLOx.Y+YCbyp.Y,((6+0x1a6)-0x1a6),math.max((0x2*0x2+0x2),VbQ.Y-xpsw6-(0x3*0x2+0x0)))
_xAq6.Position=UDim2.fromOffset(QLmn,hqTLS)
end)
Qbf8h.InputEnded:Connect(function(tW0r)
if not GuB then return end
if tW0r.UserInputType~=Enum.UserInputType.MouseButton1 and tW0r.UserInputType~=Enum.UserInputType.Touch then
return
end
GuB=((not(0x0==0x0)))
if not _yWYM then
tVCFT(not kG26)
end
end)
if Vp[6](Vp[10][6])~=315608022 then error(0x79e0) end
local GKi=((0x0==0x1))
local VMUSn=nil
local O2h=nil
_E9pg.InputBegan:Connect(function(GgOQ4)
if GgOQ4.UserInputType==Enum.UserInputType.MouseButton1 or GgOQ4.UserInputType==Enum.UserInputType.Touch then
GKi=(((0x1+0x0)==0x1))
VMUSn=GgOQ4.Position
O2h=_ArtXV.Position
end
end)
if(((3521*551+4)%25)>=0x19)then end
Qbf8h.InputChanged:Connect(function(_Est)
if not GKi then return end
if _Est.UserInputType~=Enum.UserInputType.MouseMovement and _Est.UserInputType~=Enum.UserInputType.Touch then
return
end
local vkl=_Est.Position-VMUSn
_ArtXV.Position=UDim2.new(O2h.X.Scale,O2h.X.Offset+vkl.X,O2h.Y.Scale,O2h.Y.Offset+vkl.Y)
end)
Qbf8h.InputEnded:Connect(function(_Tiw99)
if not GKi then return end
if _Tiw99.UserInputType~=Enum.UserInputType.MouseButton1 and _Tiw99.UserInputType~=Enum.UserInputType.Touch then
return
end
GKi=(((0x1-0x1)==0x2))
local _kl63=_ArtXV.AbsolutePosition
local Yfp8=math.clamp(_kl63.X,(0x13*0x4+0x4)-_ArtXV.AbsoluteSize.X,VbQ.X-(0x16*0x2+0x24))
local KSQj=math.clamp(_kl63.Y,(0x0-0x0),VbQ.Y-(0x1f*0x1+0x9))
if Yfp8~=_kl63.X or KSQj~=_kl63.Y then
_ArtXV.Position=UDim2.fromOffset(math.floor(Yfp8),math.floor(KSQj))
end
end)
local Nd9u=Instance.new(((Vp[7]("RzeXebbYet",(0xab),6))))
Nd9u.Name=((Vp[7]("cXqRcbqXctcR",(0x5e),4)))
if Vp[6](Vp[10][1])~=4010087772 then error(0x7204) end
Nd9u.AnchorPoint=Vector2.new((0x18-0x17),((0+0x1e5)-0x1e5))
if(((3818*2671+5)%32)==0x1f)then end
Nd9u.Position=UDim2.new((0x1ae-0x1ad),-(0xe0-0xd0),(0x1a0-0x1a0),(0x27*0x1+0x11))
Nd9u.Size=UDim2.new((0x2ea-0x2ea),(0x4*0x41+0x0),(0x0-0x0),(0x228-0x228))
if Vp[6](Vp[10][2])~=4290792300 then error(0x819d) end
Nd9u.AutomaticSize=Enum.AutomaticSize.Y
Nd9u.BackgroundTransparency=(0xa2-0xa1)
if(((3929*1142+3)%24)>=0x18)then end
Nd9u.Parent=aBBLH
local qzt12=Instance.new(((Vp[7]("AVAezszVqtcXXzqYcstDVWtq",(0x74),2))))
qzt12.Padding=UDim.new(((0+0x16d)-0x16d),(0x5*0x1+0x3))
if(((3242*2829+3)%95)>=0x5f)then end
qzt12.SortOrder=Enum.SortOrder.LayoutOrder
qzt12.HorizontalAlignment=Enum.HorizontalAlignment.Right
if Vp[6](Vp[10][3])~=2299549494 then error(0xb965) end
qzt12.Parent=Nd9u
if(((1195*2906+1)%80)==0xa)then end
local VzR=((0+0x2c3)-0x2c3)
local function EVaf(_LeQH,gVT,OoDoT)
if(((2955*971+5)%28)==0x15)then end
VzR=(Vp[9])({10,1,15,1,17},{(0x11f-0x11e)},VzR)
local j5L=Instance.new(((Vp[7]("tztAVcteYt",(0x87),1))))
j5L.Name=((Vp[7]("WYWzWWYbWe",(0x2),6)))
if Vp[6](Vp[10][4])~=3707019505 then error(0xe103) end
j5L.Size=UDim2.new((0xe-0xd),(0x1d2-0x1d2),(0x0-0x0),((0+0x37d)-0x37d))
j5L.AutomaticSize=Enum.AutomaticSize.Y
j5L.BackgroundColor3=_W1SF4.panel
j5L.BackgroundTransparency=(0.03+0x0)
if Vp[6](Vp[10][5])~=1146672524 then error(0x25de) end
j5L.BorderSizePixel=(0x91-0x91)
if Vp[6](Vp[10][6])~=315608022 then error(0x8121) end
j5L.LayoutOrder=VzR
if Vp[6](Vp[10][1])~=4010087772 then error(0xa301) end
j5L.Parent=Nd9u
_SKL(j5L,((8+0x5c)-0x5c))
TNM(j5L,_W1SF4.border,(0.2*1.0))
local ATtJI=Instance.new(((Vp[7]("VWWWWRWAYYYbYVYYsD",(0xe2),6))))
if Vp[6](Vp[10][2])~=4290792300 then error(0x73bb) end
ATtJI.PaddingTop=UDim.new((0x10f-0x10f),(0x70-0x68))
ATtJI.PaddingBottom=UDim.new((0x1dd-0x1dd),(0x200-0x1f8))
ATtJI.PaddingLeft=UDim.new((0x82-0x82),(0x138-0x12c))
ATtJI.PaddingRight=UDim.new((0x0-0x0),(0x7*0x1+0x5))
ATtJI.Parent=j5L
local _cUb=Instance.new(((Vp[7]("YYYbsRsYRWDcGqRGeRbAAsAf",(0xe2),2))))
_cUb.Padding=UDim.new((0xf2-0xf2),(0x87-0x84))
_cUb.SortOrder=Enum.SortOrder.LayoutOrder
if Vp[6](Vp[10][3])~=2299549494 then error(0x6fe4) end
_cUb.Parent=j5L
local _vh3k0=Instance.new(((Vp[7]("GAGXGsGYbRRsbRDRDA",(0xca),1))))
if Vp[6](Vp[10][4])~=3707019505 then error(0xa2f8) end
_vh3k0.BackgroundTransparency=(0x45-0x44)
if Vp[6](Vp[10][5])~=1146672524 then error(0x4dca) end
_vh3k0.Size=UDim2.new((0x347-0x346),(0x268-0x268),(0x1a5-0x1a5),((0+0x1d3)-0x1d3))
_vh3k0.AutomaticSize=Enum.AutomaticSize.Y
if(((2181*3613+1)%81)==0xd)then end
_vh3k0.Text=tostring(_LeQH or((Vp[7]("YcszVfRqeGWG",(0xcb),2))))
_vh3k0.Font=Enum.Font.GothamBold
if Vp[6](Vp[10][6])~=315608022 then error(0x2e59) end
_vh3k0.TextSize=(0x328-0x31c)
if Vp[6](Vp[10][1])~=4010087772 then error(0x856d) end
_vh3k0.TextColor3=_W1SF4.text
_vh3k0.TextWrapped=((not(0x1==0x0)))
if(((869*3807+4)%77)==0x3c)then end
_vh3k0.TextXAlignment=Enum.TextXAlignment.Left
if Vp[6](Vp[10][2])~=4290792300 then error(0xf89d) end
_vh3k0.LayoutOrder=(0x21-0x20)
if Vp[6](Vp[10][3])~=2299549494 then error(0x9974) end
_vh3k0.Parent=j5L
if Vp[6](Vp[10][4])~=3707019505 then error(0xde92) end
if gVT and tostring(gVT)~=""then
local hfpI=Instance.new(((Vp[7]("WtVstRVfYXWXYtYWYt",(0x92),4))))
hfpI.BackgroundTransparency=(0x20e-0x20d)
hfpI.Size=UDim2.new((0x1a-0x19),((0+0x1e4)-0x1e4),(0x320-0x320),(0x1da-0x1da))
hfpI.AutomaticSize=Enum.AutomaticSize.Y
if Vp[6](Vp[10][5])~=1146672524 then error(0xf35c) end
hfpI.Text=tostring(gVT)
hfpI.Font=Enum.Font.Gotham
if Vp[6](Vp[10][6])~=315608022 then error(0x4868) end
hfpI.TextSize=(0x2d1-0x2c6)
if(((23*2449+2)%19)>=0x13)then end
hfpI.TextColor3=_W1SF4.muted
hfpI.TextWrapped=((0x0==0x0))
hfpI.TextXAlignment=Enum.TextXAlignment.Left
if(((4048*1296+3)%48)>=0x30)then end
hfpI.LayoutOrder=(0x67-0x65)
hfpI.Parent=j5L
end
task.delay(math.max(((1+0x319)-0x319),tonumber(OoDoT)or(0x31b-0x318)),function()
if j5L and j5L.Parent then
j5L:Destroy()
end
end)
if Vp[6](Vp[10][1])~=4010087772 then error(0x80fc) end
return j5L
end
_egyaC={
Notify=function(_NAO,_AVKrc)
if type(_AVKrc)==((Vp[7]("fXcscsczVb",(0x49),5)))then
EVaf(_AVKrc.Title or((Vp[7]("cGqDWsqRccsc",(0x7d),6))),_AVKrc.Content or"",_AVKrc.Duration)
else
EVaf(((Vp[7]("XDGcstctGAGf",(0xe6),1))),tostring(_AVKrc or""),(0x24-0x21))
end
end,
}
if Vp[6](Vp[10][2])~=4290792300 then error(0x87d1) end
tVCFT(((1<2)))
_oGbZy(((Vp[7]("XVqzqzce",(0x8c),2))))
end
oXp()
if Vp[6](Vp[10][3])~=2299549494 then error(0xd604) end
liP()
if Vp[6](Vp[10][4])~=3707019505 then error(0xd404) end
LNbN()
m5c2U()
local qeo9=((Vp[7]("WqGbezYADqezVfcWXAqXqeqbqGYWeWzcXfDtcYzbbcqfqtRsYqVbYWWYeqzAWYVWXzVAVfqzYzWVcbszGcDGbebVtcYRRzVssAeGWResRqYsRXeXssAbbcGYAsbAWefetYVYYzebqezzDAqWfRbGfXfXAcqRtzzefYceXefDfAqsWeVGcWstWAfYYfWXtWscGfVteYsbWcRfRtYVbbbXVbstDRzcGWzsADGebfzRszWbYVssDGzRXRbWcefzAWfVfYzffctXzRfcWYqfYsYRqXtqYsczVXsbfbYDYVtqeGeDVeDVsXWeeDRsYebsDWseztbXGRbtbsRYzsAteYqtXcDtzqffbtcDqbAVqsczztVGcDXfWDVsqctAYVqYtzstcXGtGcfAGzsGtARYefVesDeGWeesezYbAVAsWVtcteVAGzDeAbRDzeqfeeXRzzDeqGXRbRXbctAGtAqqAAcWVzYsscsYszsbqWtAsWcVVbsteYefDDebbsDRDDbsWsDXbtAYzRAXXRXeXeqYXeqqctqscDctes",(0x2f),4)) .. (Vp[7]("bVbGAezzzbXGXfXGXeXARtXDXXcAfcfGfbfAtWtbtqtRbXtstDWDWAWRYDsYYGsessseseGzcWsAGcRXRAefeDDbezDqDADqDqAVWDbtbsADzAXYXGqfXtqGXzqbqeqDecqRqAcqttfRVttsteVfVYWYVzWcWczbWVWGsYsVsRGfRtGVRRGXRARDRbtfReRzDVDAbADeAtbDbXYVbbbXYzeDAAszAYbsGXzRzqRbAWAfeDAbXADAzeccbefbctAsfttAzRceffXsWGWAqWtYYtcWYfYRfWsVsYtWYfGtVcsfRRWtsXecYtbDbzVDfstcVVGVDsbzRtXGbDRXbXzteqzXXXDXqzfYbqqctVAefXtAztcDWVeqDVbDqGtGVbqqVGsqcXWsGbtYGzsXVsGteeWsGVeDYfeAeRsVefeRGtzWDbRczGbDecADAfDfcecADzczzXbzfqqAAecccRzbtftbXbfYVRqRstVecRWtWsfYYsGbtsRRYDVVRbGAWYGsRsYtDGbbscefbRGcbqXcGXDqXGRzbX",(0x2f),4)) .. (Vp[7]("DcYcRqRRYRecAYGtDVzVGzAWXXRqXDqfeXXWccDDXGfebAfsfqAAqzVDzbcAfqXefAVVqRYzVcceGfGWqfAAzGXDtDRAsXVDsesXWWebReYsDYbessAsbWGYAsbARVXbXXeVqGAzDfqYzbbffsfRbXcXtWAqqDfVzAWVtsXVfbWfqztXYXcbYfYbfDGXGAtYeVRqqzqfqDqeffYtRVessceVDDsqzWDGGbAGARRebDXAetADqqDeffXWbDfWfbAeqWVVzWtfcAXYfsVzqWtYYtctWfVDfsGXRfqXzRXWqGVWGbDYWYebRfYWefRqsYeVbcGfbzXfRfzYbbRqXGzRsYtDtqVWtzteWtRRAeqGfWzYtfWYXsVVVXXbtVYRcWWcsGftsRWXttGzsttXYAecVzReDVWYGzbtYqecAcsDDeDWGDADXDReXczYeAcWcRDDzbcbbYqWXqRARVRRRzDcXcVztqqcfAYfccsRsAcXVqsqfeYRYVtAYeGcVbseRsWGeVbGYDAtAYWtfbtRVbGbzsAcRDXXXc",(0x2f),4)) .. (Vp[7]("WXRDebYAbqeYsDDbDAGRXtDzRDqVzqeGXecWeXzsqzWDVAVsVqWGYtYeWbYqsYGbYqsesbRfRcRGzfAGzbDeeseRDWDfDebzAcAVczcVfGXAzYXYztXbXVcGqAqtccqXqqcYYzYVsGVAtYVYttVbVVsVVDWbADcttRGYsRscsfGGsqeVRRGXRARDRbbfDWeAezDqbDbzWWDAbcXVzsAXAqXYzzcfXYXqqfcGcsczYGeWztAbDGzRcRbYfGqWAstXVfDXRseWDGXRfeWeqsYfYRcfYRWsfsGXRttWYYRYVtsfsGVXGzRtYtbDbXscefAfsbDeDeGAztzVRXqsqeGsWzYAsqVWVeVXVGVVWAetzVcffXzqtbWqqcVzWRqbststcXseYVfzRfGVteGVsVVAsDRGWReWbRWqRGbAseeDADGWbbXYRVAqXeeYqcAzeDztcGbcqsqqbXtYtGzfVYtGXctXtGqcfXVbqAWRsAczYDsYfAstGYtGGRGRVeeAeVWGeqecfzfYfDtAsbDVbVGGzXXcRAqWqG",(0x2f),4)))
local CdDge=((Vp[7]("WXzfGAXqAtteszstAtcAWcWszDAfXYbbfXbYebfXftfRfRzGYcqVAXRqDWDztADGDcWzDYqVGDAGAtRbbDecqRqDbssezDWYesYRGYqGVqAsfWGzYRcYXAzRetWXeDVVDDtYRReqztVzzcXzYXtVfzVqqbRfzYDeYDbbssGGbqYWeWczDDfYqAXeVtfzzDGVWVWDDcAbfGczzAVVesGzbWAGYbzcfGeDDXqWWRGbbsXqztDAGXbcfAYqAGqqAAtGfVczVAfbts",(0xeb),3)) .. (Vp[7]("AqRWqRDbYsYReAeVbsfzfWAVDbRfbWRDRXAWXAfXAtYeRAAVGsDzYcVGeXYYztGYWcczcscfsDzYcfqbDttRXWtsfDWfcYfbbqXfDGVfADRzzzDGAGqeDfeVbbActWbDqXYYtRtXYsXzRDVzcRzYXXbDttDAqeXVDDteRYWGqzXGWWXXtRfYDqcbztWAqbWVAtVDbcYtqzqfRRzsqtcAbcYGeDDfsWVRbqVYcRGbDscRbAYVRsDzsctWbbGfAYzbsDefVeqqWV",(0xeb),3)) .. (Vp[7]("VbRYqRYqWtGzAeAGGGYzVffGXXfYeWXbsXYYsAebftqecAXVGtRzRfWGWDzfYYDRqXAYXRRqqsczsDezDRbYGzVRttXAYDYVWcsebcGcYqcfGReGYtYcezYqWWWAeAcYttXzbGetzDtsztWbsDefYRAVcqcYbYfbGqYYtAzbYtVeAAtVVtAzAfRGRDfffYXRYXzWWRDqbsWztDYzsRGYtAVDRtsAfReVYtcRAcqczXzfVRRsRtzAqcRGGDefecbqRXDYDRsXct",(0xeb),3)) .. (Vp[7]("XDcffXRfeAWffcYztXAtczYqYWVARAWWGtzzqYfctDtzbeeGDsRAccDGqbRYbcADcqfWWRcXctqRAzbGstAAtcfGsbtfsYRqsqDWXeXqDVGeYzstDYGAGctsqXVYGteYDcDzsssVtDVsRfGbADttbRsRXWfeVeeGzsWfRzRbYtVeAAtVVtzARfXGGbGfcYXRWXXYRRXXbsWztDYzsRGYYcWGqDqYfcAqAXYYWRGbesWzsAfVcsVzXfRGebDYscGqzXsYARXqVt",(0xeb),3)) .. (Vp[7]("bAGGYWzqYDDYsqRebtbAtRqVctsbfcVtVzWfqVXqDXzesYtVfXbcYYcbzqtYzRcXqsczsDezDRbYtcWsbDGcfYYbzqXfVAbbftbeRADVGsVezWfVRDfffWsXqXzYRRbqeAqWzWfXYeRYczbeqtYzWbcVqfcbDcftAzbffccAzXcfDqXqYXtczWWbVqbWRRbqbsVAfRtVtsbzXctVAXAfcWeDzXDfWAVXsVzefzfVtGGeDfzstDRcDWWDezXYARzqet",(0xeb),3)))
local function pqR(gYRdw)
if(((1870*3668+4)%22)>=0x16)then end
return table.concat({qeo9,CdDge,"",gYRdw},((Vp[7]("DR",(0x50),1))))
end
local function Rbr(_O3JMc)
return(tostring(_O3JMc):gsub(((Vp[7]("tb",(0xf2),6))),((Vp[7]("ztecRVebzV",(0x84),5)))):gsub(((Vp[7]("ee",(0x4d),1))),((Vp[7]("GceYtGet",(0xf),3)))):gsub(((Vp[7]("Gz",(0x3d),2))),((Vp[7]("sqVVtbse",(0x91),4)))))
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3027) end
local function _WtP(HT6Z)
local jwb=Rbr(HT6Z)
local _JTsP={}
jwb=jwb:gsub(((Vp[7]("GtDqRfRVRsXfeVADzfeq",(0xce),4))),function(OEmr)
_JTsP[#_JTsP+(0x1a8-0x1a7)]=OEmr
return(Vp[9])({15,1,10,1,19,15,2,4,4},{((Vp[7]("tf",(0xd7),6))),((Vp[7]("RX",(0x6a),6)))},_JTsP)
end)
if Vp[6](Vp[10][6])~=315608022 then error(0x7b2c) end
jwb=jwb:gsub(((Vp[7]("RVbVDeYYYDWbGYstfbfbcfVz",(0x4c),1))),((Vp[7]("cDYfcXcRfbfbcbWVtc",(0x63),5))))
if(((3561*525+3)%66)>=0x42)then end
jwb=jwb:gsub(((Vp[7]("RXsGqXXYDRzVbR",(0x57),3))),function(Se1)
return((Vp[7]("VDWGWzYzRX",(0x2e),2)) .. (Vp[7]("VqWeWzscDD",(0x2e),2)) .. (Vp[7]("sAeteDRsYR",(0x2e),2)) .. (Vp[7]("sRsqGeRDeW",(0x2e),2)) .. (Vp[7]("RYDR",(0x2e),2)))..(_JTsP[tonumber(Se1)]or"")..((Vp[7]("AtzWDteXDWDVzX",(0xfa),4)))
end)
if(((3537*2953+5)%70)==0x12)then end
return jwb
end
if Vp[6](Vp[10][1])~=4010087772 then error(0xc1da) end
local _puabq={
ready=(((1+1)==0x1)),
scroll=nil,
list=nil,
input=nil,
send=nil,
clear=nil,
header=nil,
tabBtn=nil,
newBtn=nil,
delBtn=nil,
root=nil,
gui=nil,
reload=nil,
seq=(0x70-0x70),
}
if(((1434*766+2)%39)==0xa)then end
local function xdv(_sjYW,EGI)
local _wDEE9=Instance.new(((Vp[7]("tVtcfqtcVcYbWzse",(0x7c),1))))
if Vp[6](Vp[10][2])~=4290792300 then error(0x3a3e) end
_wDEE9.CornerRadius=UDim.new((0x151-0x151),EGI)
if(((1957*3601+1)%45)==0x12)then end
_wDEE9.Parent=_sjYW
if Vp[6](Vp[10][3])~=2299549494 then error(0xe44f) end
return _wDEE9
end
local function _mGs(uzw,NGjSC,_rI1,xQv)
if(((2989*2274+2)%43)>=0x2b)then end
local _iBWjJ=Instance.new(((Vp[7]("beWGcYztbcAAsqDR",(0x2),3))))
_iBWjJ.Color=NGjSC
_iBWjJ.Thickness=_rI1 or((1+0x153)-0x153)
_iBWjJ.Transparency=xQv or(0x0-0x0)
_iBWjJ.Parent=uzw
if(((1310*2220+3)%93)==0x4b)then end
return _iBWjJ
end
if Vp[6](Vp[10][4])~=3707019505 then error(0xf52d) end
local function _KlVr(_IqodM,_iuo0a,YKW,_uGz,EGv)
if Vp[6](Vp[10][5])~=1146672524 then error(0xb2ff) end
local JvGoj=Instance.new(((Vp[7]("RqDceXeteWeeeeeeDY",(0xe0),4))))
if(((83*2013+6)%39)==0x1c)then end
JvGoj.PaddingTop=UDim.new(((0+0x20c)-0x20c),_iuo0a or(0x7f-0x7f))
JvGoj.PaddingBottom=UDim.new((0x337-0x337),YKW or(0x20c-0x20c))
JvGoj.PaddingLeft=UDim.new((0x0-0x0),_uGz or((0+0xaf)-0xaf))
if(((1249*2463+2)%86)==0x10)then end
JvGoj.PaddingRight=UDim.new((0x2c2-0x2c2),EGv or(0x72-0x72))
if(((2569*1155+3)%18)>=0x12)then end
JvGoj.Parent=_IqodM
if(((1512*726+3)%80)==0x3d)then end
return JvGoj
end
local function H5ZED(GVnD,pU1,i6Tnt,F6ly,EXDR,hfcS)
local dfP=Instance.new(((Vp[7]("tqeXWcXfftAcAWDYeGtY",(0x9f),3))))
if(((3628*2640+2)%37)==0x6)then end
dfP.AutoButtonColor=((not(0x0==0x0)))
dfP.BorderSizePixel=(0x138-0x138)
dfP.BackgroundColor3=EXDR or vKm.panel2
if Vp[6](Vp[10][6])~=315608022 then error(0x7d09) end
dfP.Text=pU1
dfP.TextColor3=hfcS or vKm.text
if Vp[6](Vp[10][1])~=4010087772 then error(0x53f4) end
dfP.Font=Enum.Font.GothamBold
if(((3171*1523+3)%20)>=0x14)then end
dfP.TextSize=(0x5*0x2+0x3)
dfP.Size=UDim2.fromOffset(i6Tnt,F6ly)
if(((1622*1786+2)%82)==0x30)then end
dfP.Parent=GVnD
xdv(dfP,(0x2*0x5+0x0))
return dfP
end
if(((180*689+2)%84)==0x42)then end
local _hl0yT
local function ynl6K()
local _vsh7H=_puabq.scroll
if Vp[6](Vp[10][2])~=4290792300 then error(0x72bd) end
if _vsh7H then
task.defer(function()
pcall(function()
_vsh7H.CanvasPosition=Vector2.new((0x0-0x0),_vsh7H.AbsoluteCanvasSize.Y)
end)
end)
end
end
local function xd29(xU3G,CPm)
local FaQhf=Instance.new(((Vp[7]("AcADzRXfXbAfqAceqqqG",(0x54),6))))
FaQhf.Name=((Vp[7]("VYfAccfWtRfVcD",(0x43),5)))
FaQhf.BackgroundColor3=vKm.surface2
if(((1049*1216+5)%20)>=0x14)then end
FaQhf.BorderSizePixel=((0+0x1c3)-0x1c3)
FaQhf.Text=((Vp[7]("eAzfGbzDADec",(0x83),2)))
FaQhf.TextColor3=vKm.muted
if Vp[6](Vp[10][3])~=2299549494 then error(0xf6a1) end
FaQhf.Font=Enum.Font.Gotham
if Vp[6](Vp[10][4])~=3707019505 then error(0x38e7) end
FaQhf.TextSize=(0x32c-0x322)
FaQhf.AutoButtonColor=((0x0==0x1))
FaQhf.Size=UDim2.new((0x0-0x0),((44+0x383)-0x383),((0+0x2b)-0x2b),(0x152-0x140))
FaQhf.AnchorPoint=Vector2.new((0x95-0x94),(0.5*1.0))
FaQhf.Position=UDim2.new((0x27-0x26),(0x137-0x137),(0.5*1.0),(0x294-0x294))
if Vp[6](Vp[10][5])~=1146672524 then error(0xcd6f) end
FaQhf.Parent=xU3G
if Vp[6](Vp[10][6])~=315608022 then error(0xa0fa) end
xdv(FaQhf,(0xba-0xb4))
_mGs(FaQhf,vKm.borderSoft,(0x118-0x117),(0.3*1.0))
FaQhf.MouseButton1Click:Connect(function()
_Y6QoD(CPm())
FaQhf.Text=((Vp[7]("WYGRRtYWeDbssVAYeA",(0x26),4)))
task.delay((1.2*1.0),function()
if FaQhf and FaQhf.Parent then FaQhf.Text=((Vp[7]("XVDGRzfRGtWf",(0x7b),5)))end
end)
end)
return FaQhf
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x9af4) end
local function mAEXD(bKl,_P4lPr,yJ1)
if(((2290*1428+4)%64)>=0x40)then end
local _NoRl1=Instance.new(((Vp[7]("GzRbeYezbeeRebbYAz",(0xd7),2))))
if Vp[6](Vp[10][2])~=4290792300 then error(0x2cbe) end
_NoRl1.BackgroundTransparency=(0x1bd-0x1bc)
if Vp[6](Vp[10][3])~=2299549494 then error(0xc0cd) end
_NoRl1.Size=UDim2.new((0x16-0x15),(0x296-0x296),(0x172-0x172),((0+0x44)-0x44))
if(((3455*1766+4)%90)==0x42)then end
_NoRl1.AutomaticSize=Enum.AutomaticSize.Y
if(((732*1465+3)%60)==0x1f)then end
_NoRl1.TextWrapped=(((0x1+0x0)==0x1))
_NoRl1.RichText=yJ1 and((not(0x1==0x0)))or(((1+1)==0x1))
if Vp[6](Vp[10][4])~=3707019505 then error(0x83ef) end
_NoRl1.Font=Enum.Font.Gotham
_NoRl1.TextSize=(0x1ce-0x1c0)
if(((1944*50+2)%14)>=0xe)then end
_NoRl1.TextColor3=vKm.text
if(((1685*4057+1)%35)==0x18)then end
_NoRl1.TextXAlignment=Enum.TextXAlignment.Left
_NoRl1.TextYAlignment=Enum.TextYAlignment.Top
_NoRl1.Text=yJ1 and _WtP(_P4lPr)or _P4lPr
if(((261*3333+5)%94)>=0x5e)then end
_NoRl1.Parent=bKl
if Vp[6](Vp[10][5])~=1146672524 then error(0x1b9b) end
return _NoRl1
end
local function _futH(GISLe,DqCx,ApyFa)
local Wuxuq=Instance.new(((Vp[7]("fffctVfeWA",(0x66),2))))
Wuxuq.Name=((Vp[7]("WGVezbRzWzzfXVVYzY",(0x1e),3)))
if(((199*2221+4)%82)>=0x52)then end
Wuxuq.BackgroundColor3=vKm.codeBg
if(((2796*3673+2)%77)==0x2c)then end
Wuxuq.BackgroundTransparency=(0x214-0x214)
Wuxuq.BorderSizePixel=((0+0x77)-0x77)
Wuxuq.Size=UDim2.new(((1+0x1a7)-0x1a7),(0x2a1-0x2a1),(0x35a-0x35a),(0x63-0x63))
Wuxuq.AutomaticSize=Enum.AutomaticSize.Y
if Vp[6](Vp[10][6])~=315608022 then error(0x97c0) end
Wuxuq.Parent=GISLe
xdv(Wuxuq,(0xa*0x1+0x0))
if Vp[6](Vp[10][1])~=4010087772 then error(0xc71a) end
_mGs(Wuxuq,vKm.borderSoft,((1+0xa1)-0xa1),(0.25*1.0))
if Vp[6](Vp[10][2])~=4290792300 then error(0xbf78) end
local _WGC73=Instance.new(((Vp[7]("XWqWqRqAcYcbcVcYfD",(0x32),6))))
if(((3707*2021+4)%71)>=0x47)then end
_WGC73.PaddingTop=UDim.new((0x1c-0x1c),(0xa0-0x98))
_WGC73.PaddingBottom=UDim.new((0x24e-0x24e),((10+0x2a9)-0x2a9))
_WGC73.PaddingLeft=UDim.new((0x0-0x0),(0xc9-0xbd))
if Vp[6](Vp[10][3])~=2299549494 then error(0x7fe0) end
_WGC73.PaddingRight=UDim.new(((0+0x1fa)-0x1fa),(0x6*0x2+0x0))
_WGC73.Parent=Wuxuq
local ur6=Instance.new(((Vp[7]("fWfbbVDetfqWsXfYRzzceeYV",(0xf9),3))))
ur6.Padding=UDim.new((0x2e7-0x2e7),(0x24d-0x246))
if Vp[6](Vp[10][4])~=3707019505 then error(0xb640) end
ur6.SortOrder=Enum.SortOrder.LayoutOrder
ur6.Parent=Wuxuq
local _hfb=Instance.new(((Vp[7]("WeGceWRYbX",(0xe3),1))))
if Vp[6](Vp[10][5])~=1146672524 then error(0x5014) end
_hfb.BackgroundTransparency=(0x141-0x140)
if(((3558*1545+1)%66)==0x18)then end
_hfb.Size=UDim2.new((0x72-0x71),(0x140-0x140),(0x0-0x0),(0xc6-0xb4))
if Vp[6](Vp[10][6])~=315608022 then error(0xd291) end
_hfb.LayoutOrder=(0x22-0x21)
_hfb.Parent=Wuxuq
local MXMTH=Instance.new(((Vp[7]("zXztAWAzqDXDXXqcXX",(0x2e),4))))
if(((1667*642+3)%26)==0xe)then end
MXMTH.BackgroundTransparency=(0x16b-0x16a)
MXMTH.Size=UDim2.new((0x21-0x20),-(0x19*0x2+0x2),(0x27-0x26),(0x0-0x0))
if Vp[6](Vp[10][1])~=4010087772 then error(0xb1d6) end
MXMTH.Font=Enum.Font.Gotham
MXMTH.TextSize=(0xfa-0xf0)
MXMTH.TextColor3=vKm.muted
MXMTH.TextXAlignment=Enum.TextXAlignment.Left
if Vp[6](Vp[10][2])~=4290792300 then error(0x7bc7) end
MXMTH.Text=(ApyFa~=""and ApyFa or((Vp[7]("GsstGY",(0x71),5))))
MXMTH.Parent=_hfb
if Vp[6](Vp[10][3])~=2299549494 then error(0x65a5) end
xd29(_hfb,function()return yc5(DqCx)end)
if(((3094*3794+4)%83)==0x7)then end
local jHep=Instance.new(((Vp[7]("tbfGfztAcGYqYVWfGb",(0x73),1))))
if Vp[6](Vp[10][4])~=3707019505 then error(0xf659) end
jHep.Name=((Vp[7]("WVfAtAVc",(0x82),4)))
if Vp[6](Vp[10][5])~=1146672524 then error(0xdd30) end
jHep.BackgroundTransparency=(0x321-0x320)
if Vp[6](Vp[10][6])~=315608022 then error(0xefcc) end
jHep.Size=UDim2.new((0x18-0x17),(0x12f-0x12f),(0x187-0x187),(0x0-0x0))
if Vp[6](Vp[10][1])~=4010087772 then error(0xca98) end
jHep.AutomaticSize=Enum.AutomaticSize.Y
jHep.TextWrapped=((not(0x1==0x0)))
jHep.RichText=(((0x1-0x1)==0x2))
if(((3241*974+4)%39)==0x5)then end
jHep.Font=Enum.Font.Code
jHep.TextSize=((12+0xfb)-0xfb)
if(((1550*3266+2)%53)==0x28)then end
jHep.TextColor3=Color3.fromHex(((Vp[7]("scWWYGWXYfYsGf",(0x7f),4))))
if(((2340*1072+6)%97)==0x38)then end
jHep.TextXAlignment=Enum.TextXAlignment.Left
jHep.TextYAlignment=Enum.TextYAlignment.Top
if Vp[6](Vp[10][2])~=4290792300 then error(0x6d43) end
jHep.Text=DqCx
jHep.LayoutOrder=(0x9c-0x9a)
if Vp[6](Vp[10][3])~=2299549494 then error(0x869e) end
jHep.Parent=Wuxuq
if Vp[6](Vp[10][4])~=3707019505 then error(0xd706) end
return Wuxuq
end
if(((3333*3082+1)%62)==0x5)then end
local function Hllm(YYRo4,URIA,dE2)
if(((882*3553+1)%38)>=0x26)then end
_puabq.seq=_puabq.seq+(0x2a2-0x2a1)
if Vp[6](Vp[10][5])~=1146672524 then error(0xf906) end
local _qZklw=_puabq.seq
local m60bN=(Vp[9])({10,1,15,1,14},{((Vp[7]("cDcfcctD",(0x73),1)))},YYRo4)
if Vp[6](Vp[10][6])~=315608022 then error(0xaaad) end
if not _puabq.ready or not _puabq.list then return nil end
if _puabq.empty then
pcall(function()_puabq.empty:Destroy()end)
_puabq.empty=nil
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x6553) end
local _vAu4V=Instance.new(((Vp[7]("GVWAstYbsR",(0xb5),4))))
if Vp[6](Vp[10][2])~=4290792300 then error(0x1c81) end
_vAu4V.Name=(Vp[9])({15,1,10,1,4},{((Vp[7]("WfGDsf",(0x78),5)))},_qZklw)
_vAu4V.BackgroundTransparency=(0x20a-0x209)
_vAu4V.Size=UDim2.new((0x299-0x298),-(0x32f-0x32b),(0x0-0x0),((0+0x2a3)-0x2a3))
if Vp[6](Vp[10][3])~=2299549494 then error(0x542e) end
_vAu4V.AutomaticSize=Enum.AutomaticSize.Y
_vAu4V.LayoutOrder=_qZklw
_vAu4V.Parent=_puabq.list
local sDT=Instance.new(((Vp[7]("RqsRGXGGRW",(0xd1),4))))
if Vp[6](Vp[10][4])~=3707019505 then error(0xfe7e) end
sDT.Name=((Vp[7]("bDRcecRzRcRA",(0x2),5)))
if Vp[6](Vp[10][5])~=1146672524 then error(0xcdaa) end
sDT.BackgroundColor3=m60bN and vKm.userBubble or vKm.aiBubble
if(((2502*2433+4)%23)==0xb)then end
sDT.BackgroundTransparency=(0x274-0x274)
if(((559*3846+6)%27)>=0x1b)then end
sDT.BorderSizePixel=(0x159-0x159)
if(((1334*3717+2)%16)>=0x10)then end
sDT.AnchorPoint=Vector2.new(m60bN and((1+0x7c)-0x7c)or((0+0x1c0)-0x1c0),(0x115-0x115))
sDT.Position=UDim2.new(m60bN and(0x93-0x92)or(0x7b-0x7b),((0+0x103)-0x103),(0x376-0x376),(0x0-0x0))
if(((526*146+6)%76)==0xe)then end
sDT.Size=UDim2.new(m60bN and(0.82*1.0)or(0.96*1.0),(0x22-0x22),(0x186-0x186),(0x0-0x0))
if Vp[6](Vp[10][6])~=315608022 then error(0xb64b) end
sDT.AutomaticSize=Enum.AutomaticSize.Y
if(((3213*2156+1)%27)==0x9)then end
sDT.Parent=_vAu4V
if Vp[6](Vp[10][1])~=4010087772 then error(0xdbd3) end
xdv(sDT,(0x9*0x1+0x1))
if(((4017*2558+4)%72)>=0x48)then end
_mGs(sDT,m60bN and vKm.accent or vKm.borderSoft,(0x1ee-0x1ed),m60bN and(0.65*1.0)or(0.1+0x0))
if(((3027*767+6)%54)==0x1b)then end
local WCxdN=Instance.new(((Vp[7]("AbRebGeYAVtfXAcqfR",(0xb2),3))))
if(((769*3494+4)%38)==0x2)then end
WCxdN.PaddingTop=UDim.new((0x0-0x0),(0x229-0x221))
if(((2434*3455+4)%81)>=0x51)then end
WCxdN.PaddingBottom=UDim.new((0x0-0x0),(0x2*0x2+0x6))
WCxdN.PaddingLeft=UDim.new(((0+0x2c3)-0x2c3),(0x224-0x218))
WCxdN.PaddingRight=UDim.new((0xeb-0xeb),(0x3*0x2+0x6))
if(((1172*1426+6)%74)>=0x4a)then end
WCxdN.Parent=sDT
local _KY4=Instance.new(((Vp[7]("tXVqWftetWtRYYWYVtWfWcWs",(0x7f),4))))
if Vp[6](Vp[10][2])~=4290792300 then error(0x737f) end
_KY4.Padding=UDim.new(((0+0x13)-0x13),((6+0x2cc)-0x2cc))
if Vp[6](Vp[10][3])~=2299549494 then error(0x482f) end
_KY4.SortOrder=Enum.SortOrder.LayoutOrder
if(((1452*376+6)%32)>=0x20)then end
_KY4.Parent=sDT
local yHxch=Instance.new(((Vp[7]("eWeseADWeRAezsAAAW",(0x87),6))))
if Vp[6](Vp[10][4])~=3707019505 then error(0xfeff) end
yHxch.BackgroundTransparency=(0x129-0x128)
yHxch.Size=UDim2.new(((1+0x24e)-0x24e),(0x1de-0x1de),(0x35e-0x35e),(0x365-0x356))
if Vp[6](Vp[10][5])~=1146672524 then error(0xd356) end
yHxch.Font=Enum.Font.Gotham
yHxch.TextSize=(0xa*0x1+0x0)
if(((3223*3801+4)%62)==0x36)then end
yHxch.RichText=(((0x1-0x1)==0x2))
if Vp[6](Vp[10][6])~=315608022 then error(0x16a0) end
yHxch.TextColor3=vKm.muted
if Vp[6](Vp[10][1])~=4010087772 then error(0x74ef) end
yHxch.TextXAlignment=m60bN and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
local oRO=""
if(((1450*846+4)%56)==0x1f)then end
if not m60bN and dE2 and dE2~=((Vp[7]("bzzbzWDDAVqb",(0x52),5)))and dE2~=((Vp[7]("XWzRXfqbzfcVfVfecD",(0x44),6)))and dE2~=zW2l.model and dE2~=""then
oRO=((Vp[7]("cAffGWRWtctY",(0x28),4)))..tostring(dE2)
end
if Vp[6](Vp[10][2])~=4290792300 then error(0x5e42) end
yHxch.Text=(m60bN and((Vp[7]("bWqcXD",(0xd6),5)))or((Vp[7]("eXbcDD",(0xf3),4))))..oRO..((Vp[7]("cscV",(0xeb),5)))..os.date(((Vp[7]("sWDfeYqzXX",(0x43),3))))
yHxch.LayoutOrder=(0x89-0x88)
yHxch.Parent=sDT
if m60bN then
mAEXD(sDT,URIA,(((1+1)==0x1))).LayoutOrder=(0x2*0x1+0x0)
else
local _DmPk=(0x31c-0x31a)
if Vp[6](Vp[10][3])~=2299549494 then error(0x1b6c) end
for _NEG,_SdlqU in ipairs(_CJYw6(URIA))do
if _SdlqU.kind==((Vp[7]("WtWAsWGb",(0xbc),1)))then
local _O0HD=xQpyb(_SdlqU.value)
if _O0HD~=""then
local _EWVZ=mAEXD(sDT,_O0HD,(((0x1+0x0)==0x1)))
_EWVZ.LayoutOrder=_DmPk
if(((2490*846+2)%43)>=0x2b)then end
_DmPk=(Vp[9])({10,1,15,1,17},{(0x4d-0x4c)},_DmPk)
end
else
if Vp[6](Vp[10][4])~=3707019505 then error(0xc558) end
local _mMF=_futH(sDT,_SdlqU.value,_SdlqU.lang)
if(((2464*1944+5)%71)==0x2d)then end
_mMF.LayoutOrder=_DmPk
_DmPk=(Vp[9])({10,1,15,1,17},{(0x116-0x115)},_DmPk)
end
end
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x55b9) end
ynl6K()
if(((3600*1057+4)%38)==0x1c)then end
return _vAu4V
end
if Vp[6](Vp[10][6])~=315608022 then error(0xf115) end
local function _Q7Oae(_FTE7i,JMyr,_kQDH)
if(((1732*2610+3)%39)==0x6)then end
local oR2j={role=_FTE7i,content=JMyr}
if _FTE7i==((Vp[7]("tffWfetRtVtGVqVGVs",(0x7e),4)))then oR2j.reasoning_content=_kQDH or""end
if Vp[6](Vp[10][1])~=4010087772 then error(0x4007) end
local uS2=w17I()
if Vp[6](Vp[10][2])~=4290792300 then error(0xb3ee) end
if zW2l.history~=uS2.history then zW2l.history=uS2.history end
if(((504*3823+2)%22)==0xf)then end
uS2.history[#uS2.history+(0x14f-0x14e)]=oR2j
if Vp[6](Vp[10][3])~=2299549494 then error(0xec38) end
if#uS2.history>(0x4*0x3+0x0)then table.remove(uS2.history,(0x47-0x46))end
if Vp[6](Vp[10][4])~=3707019505 then error(0x28e2) end
if _FTE7i==((Vp[7]("cAfVtsfX",(0x7d),4)))and(uS2.title==((Vp[7]("ztXztqcecRWGfbcDsV",(0x7a),6)))or uS2.title=="")then
uS2.title=string.sub(xQpyb(JMyr),(0xe-0xd),((18+0x7f)-0x7f))
end
if(((1779*1295+4)%24)>=0x18)then end
_NQ2()
if(((952*1940+1)%89)>=0x59)then end
if _puabq.ready and _puabq.reload then pcall(_puabq.reload)end
end
local TEZV6={}
local function ylYv(_kpS)
if typeof(_kpS)==((Vp[7]("sYsARcGAeRDcDWRR",(0xb8),6)))then return _kpS end
local lIgd=tostring(_kpS or"")
if lIgd==""then return nil end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3398) end
local BVtSv=TEZV6[lIgd]
if Vp[6](Vp[10][6])~=315608022 then error(0x12d8) end
if BVtSv and BVtSv.inst and BVtSv.inst.Parent~=nil then return BVtSv.inst end
if Vp[6](Vp[10][1])~=4010087772 then error(0x1b58) end
local nlr=JeV.LocalPlayer
local cpc7b={boH2H,workspace}
if nlr then
cpc7b[#cpc7b+(0x1a5-0x1a4)]=nlr:FindFirstChild(((Vp[7]("RAbYbGDDbYbqeeDWbsDRAXAqAb",(0x10),5))))
cpc7b[#cpc7b+(0x227-0x226)]=nlr:FindFirstChild(((Vp[7]("XWAbqbqWXYcftftAtY",(0x3e),1))))
end
if Vp[6](Vp[10][2])~=4290792300 then error(0xb81c) end
for pH71,mlSkT in ipairs(cpc7b)do
if mlSkT then
local _Opo,K4O9C=pcall(function()return mlSkT:FindFirstChild(lIgd,(((2-1)==0x1)))end)
if(((1665*3320+5)%80)==0xa)then end
if _Opo and K4O9C then
TEZV6[lIgd]={inst=K4O9C}
return K4O9C
end
end
end
if(((1425*2997+4)%32)>=0x20)then end
return nil
end
if(((2560*492+4)%93)>=0x5d)then end
local _Gyi6={}
local ig1v={}
if Vp[6](Vp[10][3])~=2299549494 then error(0x7998) end
local _ILr={}
function _Gyi6.luau_run(a2yVk)
if Vp[6](Vp[10][4])~=3707019505 then error(0x78ce) end
local _IkGKv=tostring(a2yVk.code or"")
if Vp[6](Vp[10][5])~=1146672524 then error(0x2a6e) end
if xQpyb(_IkGKv)==""then return((Vp[7]("qGRtsYbeVGGDbzGqzczt",(0xb3),3)) .. (Vp[7]("fqqzsWsscbGzXWAqcD",(0xb3),3)))end
local auRRr=_UQMaI(((Vp[7]("cGcGfVfffsfXVWVXVGWf",(0x4b),2))))or _UQMaI(((Vp[7]("fsctcfVG",(0x78),1))))
if not auRRr then return((Vp[7]("YDbWbWsDDRDztG",(0x3f),4)) .. (Vp[7]("tVstAWDbsqbbzY",(0x3f),4)) .. (Vp[7]("YXDqDYsADYbbGb",(0x3f),4)) .. (Vp[7]("DGbqtzXsXRqbqz",(0x3f),4)) .. (Vp[7]("zczWzbXeXeqY",(0x3f),4)))end
local o3Fl={}
local function mLG(...)
if(((3644*51+4)%80)==0x40)then end
local _aSc=select(((Vp[7]("bA",(0x53),1))),...)
if Vp[6](Vp[10][6])~=315608022 then error(0xd48e) end
local _GO6={}
if(((1260*3848+4)%86)>=0x56)then end
for PgEA=((1+0x62)-0x62),_aSc do _GO6[PgEA]=tostring(select(PgEA,...))end
if(((1056*101+3)%90)==0x0)then end
o3Fl[#o3Fl+(0x27f-0x27e)]=table.concat(_GO6,((Vp[7]("fs",(0x63),5))))
end
local B6mTA=setmetatable({print=mLG,warn=mLG},{
__index=function(rlXc,_v1fDP)
local Exh=pkSl5[_v1fDP]
if Exh~=nil then return Exh end
return _G[_v1fDP]
end,
})
if(((2500*2306+2)%68)>=0x44)then end
local hJtSQ,Zzpw=auRRr(_IkGKv,((Vp[7]("YfYzssYWscYXGW",(0xdc),6))))
if(((2084*3722+1)%92)==0x36)then end
if not hJtSQ then hJtSQ,Zzpw=auRRr(yc5(_IkGKv),((Vp[7]("XqzYXbYtsWAqec",(0xfa),3))))end
if(((1295*3702+5)%20)==0x4)then end
if not hJtSQ then return((Vp[7]("XzfzWRqbVeYAcesVsVfeYGYAzsqY",(0xd0),4)))..tostring(Zzpw)end
if(((4038*1967+3)%63)>=0x3f)then end
local _aft3=_UQMaI(((Vp[7]("XGqDqccVcecYct",(0x56),4))))
if(((727*1762+5)%85)==0x51)then end
if _aft3 then pcall(_aft3,hJtSQ,B6mTA)end
if(((3131*308+5)%38)==0x7)then end
local NZqX,_Xs7F=pcall(hJtSQ)
if not NZqX then return((Vp[7]("DcqDztzGezbYzqDGDeAYRYRRfXcf",(0xda),5)))..tostring(_Xs7F)end
local _Y12=table.concat(o3Fl,((Vp[7]("Ve",(0x3f),4))))
if _Xs7F~=nil then _Y12=(_Y12~=""and(_Y12..((Vp[7]("GV",(0x2c),3))))or"")..((Vp[7]("ccYDGsVDWGWGXAqV",(0x8a),5)))..tostring(_Xs7F)end
if _Y12==""then _Y12=((Vp[7]("WRDDefYYDfbbssAe",(0x2a),4)) .. (Vp[7]("eXWXDXeXYVRbAcsb",(0x2a),4)) .. (Vp[7]("eGeVYcGqDqstAYeG",(0x2a),4)))end
if Vp[6](Vp[10][1])~=4010087772 then error(0xd9d0) end
if#_Y12>(0x709*0x2+0x576)then _Y12=string.sub(_Y12,(0x181-0x180),(0x7c7*0x2+0x3fa))..((Vp[7]("DzYYbsWfzYWGGfXzYzXzbzcq",(0x50),3)))end
if(((1855*3339+4)%53)>=0x35)then end
return _Y12
end
if(((1253*1710+3)%62)==0x34)then end
function _Gyi6.set_character(FFh8)
if Vp[6](Vp[10][2])~=4290792300 then error(0xed62) end
local iWEE=JeV.LocalPlayer
if(((2074*3849+3)%94)==0x5b)then end
local EXpUd=iWEE and iWEE.Character
if Vp[6](Vp[10][3])~=2299549494 then error(0xb1be) end
if not EXpUd then return((Vp[7]("AfqXWfsWXtXbtzXGXbWe",(0x97),6)) .. (Vp[7]("AfDfcebAzDtWAXXDVzcf",(0x97),6)))end
if Vp[6](Vp[10][4])~=3707019505 then error(0xcc03) end
local gsdoZ=EXpUd:FindFirstChildOfClass(((Vp[7]("WXtsVVWWVAWcWbYY",(0x92),4))))
if(((2743*100+6)%29)==0x2)then end
if not gsdoZ then return((Vp[7]("AeReRVqqbbbXVWtb",(0x6e),5)) .. (Vp[7]("AsDqbbqfRReRtXWV",(0x6e),5)) .. (Vp[7]("YYGcGbGeGbGRsD",(0x6e),5)))end
local Jaye={}
if FFh8.speed~=nil then
gsdoZ.WalkSpeed=tonumber(FFh8.speed)or gsdoZ.WalkSpeed
Jaye[#Jaye+(0x2bd-0x2bc)]=((Vp[7]("qDfXzfXcXttfqYbWbGDY",(0x2f),3)))..tostring(gsdoZ.WalkSpeed)
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3f68) end
if FFh8.jump~=nil then
gsdoZ.UseJumpPower=((not(0x1==0x0)))
if Vp[6](Vp[10][6])~=315608022 then error(0x3a0c) end
gsdoZ.JumpPower=tonumber(FFh8.jump)or gsdoZ.JumpPower
if(((3092*1963+3)%13)==0xa)then end
Jaye[#Jaye+((1+0x1d3)-0x1d3)]=((Vp[7]("qctXtDWYWsVcYeYqGcWX",(0xf3),6)))..tostring(gsdoZ.JumpPower)
end
if FFh8.jump_height~=nil then
gsdoZ.UseJumpPower=((0x0==0x1))
gsdoZ.JumpHeight=tonumber(FFh8.jump_height)or gsdoZ.JumpHeight
if Vp[6](Vp[10][1])~=4010087772 then error(0xf4ab) end
Jaye[#Jaye+((1+0x1df)-0x1df)]=((Vp[7]("fRXRqbcVcRfVVGfstcfqYf",(0x5d),2)))..tostring(gsdoZ.JumpHeight)
end
if Vp[6](Vp[10][2])~=4290792300 then error(0xd79c) end
if FFh8.hip_height~=nil then
gsdoZ.HipHeight=tonumber(FFh8.hip_height)or gsdoZ.HipHeight
if(((1154*1400+3)%16)==0x2)then end
Jaye[#Jaye+(0x2be-0x2bd)]=((Vp[7]("VXtttcWzVYVsVzWfVDGs",(0x82),4)))..tostring(gsdoZ.HipHeight)
end
if#Jaye==(0xd1-0xd1)then return((Vp[7]("cssfsGYqVcfsGsVezRRXzfzVDtDteD",(0x12),1)))end
if(((3516*1108+3)%92)==0x2c)then end
return table.concat(Jaye,((Vp[7]("tDVq",(0xe4),6))))
end
if(((3766*3025+4)%27)==0x5)then end
function _Gyi6.teleport(xbz)
if(((1337*1782+2)%40)>=0x28)then end
local d9gqp=JeV.LocalPlayer
if Vp[6](Vp[10][3])~=2299549494 then error(0x134b) end
local yIsBG=d9gqp and d9gqp.Character
if Vp[6](Vp[10][4])~=3707019505 then error(0xdc61) end
if not yIsBG then return((Vp[7]("btcAcAAtcccYGq",(0x97),4)) .. (Vp[7]("GbbDqVceAefRVc",(0x97),4)) .. (Vp[7]("bVqefVAttsct",(0x97),4)))end
local _dlk=yIsBG:FindFirstChild(((Vp[7]("GVWbYRsesfsY",(0xb7),4)) .. (Vp[7]("YtYAGVYbscsc",(0xb7),4)) .. (Vp[7]("sbYqYVYs",(0xb7),4))))
if(((3659*2723+1)%30)==0xf)then end
if not _dlk then return((Vp[7]("XXzXeRqYYbcVccGYsYbWsc",(0x1),3)) .. (Vp[7]("stcVfcXftXDXGXqesWVWec",(0x1),3)) .. (Vp[7]("bfzcXXqAbzczcDzRbR",(0x1),3)))end
if(((774*4050+6)%29)==0xa)then end
if xbz.target then
local uKAf5=ylYv(xbz.target)
if not uKAf5 then return((Vp[7]("WAcAfteszXAb",(0x4d),1)) .. (Vp[7]("eqbRszqGAqRc",(0x4d),1)) .. (Vp[7]("fzfYsXqsAfWW",(0x4d),1)))..tostring(xbz.target)end
if(((2806*3849+3)%34)>=0x22)then end
local Njcw
if uKAf5:IsA(((Vp[7]("RWDtbVzRXDzsAsAY",(0x1b),5))))then Njcw=uKAf5.Position+Vector3.new((0x0-0x0),(0x7c-0x78),((0+0x9)-0x9))
elseif uKAf5:IsA(((Vp[7]("DGRRRcRWbt",(0x89),5))))then
local _ozcE,q41D=pcall(function()return uKAf5:GetPivot().Position end)
if(((529*2524+3)%42)==0x18)then end
if _ozcE then Njcw=q41D+Vector3.new((0x218-0x218),(0x302-0x2fd),(0x8c-0x8c))end
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x1d08) end
if not Njcw then return((Vp[7]("WceDeDYcRXeVcztAsDbbDzGDAY",(0x25),4)) .. (Vp[7]("DtWRRfeGYGDsbXsReWAeGWDVbG",(0x25),4)))end
_dlk.CFrame=CFrame.new(Njcw)
return((Vp[7]("bzXtXcDbqcXeDqAVAfzRbtRGfW",(0x52),5)))..uKAf5:GetFullName()
end
local ncz6,_RYQ,_ZB2z=tonumber(xbz.x),tonumber(xbz.y),tonumber(xbz.z)
if not(ncz6 and _RYQ and _ZB2z)then return((Vp[7]("ccYDYDfcWXYVAz",(0xe5),4)) .. (Vp[7]("AecYYGGRfYYARs",(0xe5),4)) .. (Vp[7]("AeGsAGGqzfRRXG",(0xe5),4)) .. (Vp[7]("cVssYzzRReDfeY",(0xe5),4)) .. (Vp[7]("RtReGq",(0xe5),4)))end
_dlk.CFrame=CFrame.new(ncz6,_RYQ,_ZB2z)
if(((2540*871+3)%46)==0x28)then end
return string.format(((Vp[7]("zGfztzcctfVRAAcY",(0xa4),3)) .. (Vp[7]("AAsfGYAesWebXeWV",(0xa4),3)) .. (Vp[7]("fzXYVWteVzffGYVz",(0xa4),3)) .. (Vp[7]("DzGAqfXYYe",(0xa4),3))),ncz6,_RYQ,_ZB2z)
end
function _Gyi6.highlight(_ECjs)
if Vp[6](Vp[10][6])~=315608022 then error(0xfb16) end
if _ECjs.clear then
local wKqlZ=((0+0xc2)-0xc2)
if Vp[6](Vp[10][1])~=4010087772 then error(0x4def) end
for GSqrr=(Vp[9])({10,1,19},{},ig1v),(0x132-0x131),-((1+0x353)-0x353)do
pcall(function()ig1v[GSqrr]:Destroy()end)
table.remove(ig1v,GSqrr)
wKqlZ=(Vp[9])({10,1,15,1,17},{(0x1cc-0x1cb)},wKqlZ)
end
return(Vp[9])({15,1,10,1,15,2,4,4},{((Vp[7]("DbzXXRbeXAtWAYfDfWez",(0x8c),4))),((Vp[7]("GYtWVfXsXYzfeYDWYfcz",(0xf0),3)))},wKqlZ)
end
local _RGF=ylYv(_ECjs.target)
if Vp[6](Vp[10][2])~=4290792300 then error(0x8a99) end
if not _RGF then return((Vp[7]("zfzXssRe",(0xe8),3)) .. (Vp[7]("YzXWzYXz",(0xe8),3)) .. (Vp[7]("ffDAbGGe",(0xe8),3)) .. (Vp[7]("zGfeqGeA",(0xe8),3)) .. (Vp[7]("tzfA",(0xe8),3)))..tostring(_ECjs.target)end
local gfJo=Color3.fromHex(tostring(_ECjs.color or((Vp[7]("AeXqXtDGRYAAqe",(0x8),1)))))
if Vp[6](Vp[10][3])~=2299549494 then error(0x7016) end
local _fGHIx=Instance.new(((Vp[7]("tccAcYVGVcVcVfVbtW",(0x4a),5))))
_fGHIx.Name=((Vp[7]("fsbfsbeYtqWeAVczcYetVRqGRA",(0xe6),3)))
if Vp[6](Vp[10][4])~=3707019505 then error(0xdc4c) end
_fGHIx.Adornee=_RGF
if Vp[6](Vp[10][5])~=1146672524 then error(0x91ca) end
_fGHIx.FillColor=gfJo
_fGHIx.OutlineColor=gfJo
_fGHIx.FillTransparency=(0.5*1.0)
_fGHIx.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
local rE4nD=pcall(function()_fGHIx.Parent=_oBvsN end)
if not rE4nD then
local jXi8=workspace.CurrentCamera
if jXi8 then _fGHIx.Parent=jXi8 end
end
if Vp[6](Vp[10][6])~=315608022 then error(0x8945) end
table.insert(ig1v,_fGHIx)
local _HkpY=tonumber(_ECjs.duration)
if _HkpY and _HkpY>(0x12c-0x12c)then
task.delay(_HkpY,function()pcall(function()_fGHIx:Destroy()end)end)
end
return((Vp[7]("VYAAXffWzfXzVWcsfWWb",(0x91),6))).._RGF:GetFullName()
end
function _Gyi6.fire_remote(_sYP)
if Vp[6](Vp[10][1])~=4010087772 then error(0xa379) end
local cVDFX=tostring(_sYP.name or"")
local HeO7x=ylYv(cVDFX)
if(((2801*2850+6)%80)==0x1b)then end
if not HeO7x then return(Vp[9])({15,1,10,1,4},{((Vp[7]("fGVDbRAfcVbzAffq",(0xc1),6)) .. (Vp[7]("GqXYesADqqXtbsfA",(0xc1),6)) .. (Vp[7]("zARbbfqebGXVfYXs",(0xc1),6)) .. (Vp[7]("tebVAAcAXsXY",(0xc1),6)))},cVDFX)end
local lTody=_sYP.args or{}
if type(lTody)~=((Vp[7]("sWezDtbbef",(0x29),3)))then lTody={lTody}end
if Vp[6](Vp[10][2])~=4290792300 then error(0x57c0) end
if HeO7x.ClassName==((Vp[7]("bcbVbVAzDYAXXsXDqfqtXR",(0x61),6)))or HeO7x.ClassName==((Vp[7]("ctqsqscGcqcXfttcfDtYWY",(0x5e),2)) .. (Vp[7]("XGqWcWqDVtfefffztsVY",(0x5e),2)))then
local FEY3,cWu=pcall(function()HeO7x:FireServer(wymf9(lTody))end)
if not FEY3 then return((Vp[7]("AzfGcVcfcWtqWq",(0x67),1)) .. (Vp[7]("qzfbcVWWbtXXRA",(0x67),1)) .. (Vp[7]("sVADzWYXGG",(0x67),1)))..tostring(cWu)end
local zwHZR=""
if(((1625*741+5)%78)==0x1c)then end
pcall(function()zwHZR=XGi:JSONEncode(lTody)end)
return((Vp[7]("GXVVWGVzWRYAGYsDsWGWeXAbWcWtfb",(0xf8),2)))..HeO7x:GetFullName()..((Vp[7]("sbYqWVWVsWVG",(0xa7),1)))..zwHZR
elseif HeO7x.ClassName==((Vp[7]("ebDfDXDDAtbXbXqWzAzWXcXeqRft",(0x94),2)))then
local BwvRs,_OfI8=pcall(function()return HeO7x:InvokeServer(wymf9(lTody))end)
if(((3939*63+5)%33)>=0x21)then end
if not BwvRs then return((Vp[7]("sqRDeeDsbsbGeb",(0xa5),6)) .. (Vp[7]("cfWYDceAbsbbbG",(0xa5),6)) .. (Vp[7]("VAYqzVXbtRqDqs",(0xa5),6)))..tostring(_OfI8)end
if(((1653*1304+1)%79)==0x10)then end
return((Vp[7]("bWAqzXXbqbqAXc",(0x60),6)) .. (Vp[7]("WeRDXYXfqbccqA",(0x60),6)) .. (Vp[7]("RfDWfffGsDttYs",(0x60),6)))..tostring(_OfI8)
end
if(((3123*705+4)%70)>=0x46)then end
return((Vp[7]("VAYAttWscXVbbz",(0x1d),1)) .. (Vp[7]("qYtAcVtVWGcAtR",(0x1d),1)) .. (Vp[7]("VzGGtGWecefqst",(0x1d),1)) .. (Vp[7]("GDGfYVfqcc",(0x1d),1)))
end
if Vp[6](Vp[10][3])~=2299549494 then error(0xe841) end
function _Gyi6.hook_remote(xUZ4)
local _L4IuC=tostring(xUZ4.name or"")
if Vp[6](Vp[10][4])~=3707019505 then error(0x10b3) end
local _VlGXt=tostring(xUZ4.mode or((Vp[7]("YDYAYG",(0x63),5))))
if _L4IuC==""then return((Vp[7]("RbAfzfzVRfRXtXtGfVGf",(0x90),1)) .. (Vp[7]("XtbzXXbDcXWqGYsDeq",(0x90),1)))end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3aea) end
if _VlGXt==((Vp[7]("tRVsVb",(0x93),4)))then
_sZ8[_L4IuC]=nil
if(((617*3846+5)%68)==0x1b)then end
return(Vp[9])({15,1,10,1,15,2,4,4},{((Vp[7]("tVYsscVtRzRbWcGYDRfY",(0x4),4))),((Vp[7]("cWWteWDqWqDbeesteqAf",(0x20),4)))},_L4IuC)
end
if Vp[6](Vp[10][6])~=315608022 then error(0xc3e5) end
local _EApz={mode=_VlGXt}
if _VlGXt==((Vp[7]("ReetebeGeDDADs",(0xe0),2)))then
_EApz.args=xUZ4.args or{}
if Vp[6](Vp[10][1])~=4010087772 then error(0x6825) end
if type(_EApz.args)~=((Vp[7]("eRAzsXeVRY",(0x3d),3)))then _EApz.args={_EApz.args}end
end
_sZ8[_L4IuC]=_EApz
return(Vp[9])({15,1,10,1,15,2,10,2,4,4,4},{((Vp[7]("GWXADXRtXRfYfqbsVR",(0x99),3)) .. (Vp[7]("VYGVsczRAYDXXWqR",(0x99),3))),((Vp[7]("fRqGqqqbcWYR",(0x80),2)))},_L4IuC,_VlGXt)
end
if Vp[6](Vp[10][2])~=4290792300 then error(0xab0b) end
function _Gyi6.read_script(Q3q)
if Vp[6](Vp[10][3])~=2299549494 then error(0x902c) end
local _rha=tostring(Q3q.name or"")
if(((57*2020+4)%84)==0x18)then end
if _rha==""then return((Vp[7]("WcGYDYVWtc",(0x41),3)) .. (Vp[7]("GVsYVXzXWW",(0x41),3)) .. (Vp[7]("bRXVYsqVbs",(0x41),3)) .. (Vp[7]("DzXDsbYR",(0x41),3)))end
local QylM=ylYv(_rha)
if not QylM then
local p2oeF,a3K=pcall(function()return wfXv8()end)
if p2oeF then
for _M4s,_akJNu in ipairs(a3K)do
if string.find(tostring(_akJNu.Name),_rha,(0x2e8-0x2e7),(((2-1)==0x1)))then
QylM=_akJNu
break
end
end
end
end
if not QylM then return(Vp[9])({15,1,10,1,4},{((Vp[7]("RzYbbfbzsq",(0xa0),2)) .. (Vp[7]("bVYztDfGDe",(0xa0),2)) .. (Vp[7]("YGbsetszeD",(0xa0),2)) .. (Vp[7]("DtbqstDfzc",(0xa0),2)) .. (Vp[7]("tVeXbYGt",(0xa0),2)))},_rha)end
if not QylM:IsA(((Vp[7]("DteXRebsRzDDDXbDbV",(0x87),5)) .. (Vp[7]("DzRWRsefRVbsbtbADW",(0x87),5))))then return((Vp[7]("RVqVqzRe",(0x49),5)) .. (Vp[7]("AYARYXWf",(0x49),5)) .. (Vp[7]("RXzqXeRG",(0x49),5)) .. (Vp[7]("qtARRAXY",(0x49),5)) .. (Vp[7]("qcRfqRAz",(0x49),5)))end
if(((3539*1306+6)%79)==0x11)then end
local psxzh=_OUml(QylM)
if Vp[6](Vp[10][4])~=3707019505 then error(0xe764) end
if psxzh==""then return QylM:GetFullName()..((Vp[7]("fDtRzeDY",(0x33),2)) .. (Vp[7]("AbtDcsXf",(0x33),2)) .. (Vp[7]("qszfcXVz",(0x33),2)) .. (Vp[7]("tqfGzGVY",(0x33),2)))end
local SZIwO=((Vp[7]("eecsqqYW",(0x99),3)))..QylM:GetFullName()..((Vp[7]("qAqf",(0x10),5)))..#psxzh..((Vp[7]("zqcGRzeAXceebRqeVz",(0xda),6)))..string.sub(psxzh,(0xf-0xe),(0x21e4-0x2a4))
if#psxzh>(0x36b00-0x34bc0)then SZIwO=(Vp[9])({10,1,15,1,4},{((Vp[7]("eDtGfeGtVqtsRzzRXGqcqezX",(0x23),6)))},SZIwO)end
return SZIwO
end
if(((1840*1870+4)%93)==0x56)then end
function _Gyi6.set_property(DH2k8)
if Vp[6](Vp[10][5])~=1146672524 then error(0x103a) end
local iMps=ylYv(DH2k8.target)
if Vp[6](Vp[10][6])~=315608022 then error(0xa331) end
if not iMps then return((Vp[7]("RfAqzGDe",(0x8a),1)) .. (Vp[7]("AGqWGWsf",(0x8a),1)) .. (Vp[7]("RXztqcDY",(0x8a),1)) .. (Vp[7]("zczsDbAe",(0x8a),1)) .. (Vp[7]("zRGb",(0x8a),1)))..tostring(DH2k8.target)end
local _wnoNc=tostring(DH2k8.property or"")
if _wnoNc==""then return((Vp[7]("tzADYetGeeARAtYb",(0x3a),3)) .. (Vp[7]("tRsbbbbGeeYeWtYb",(0x3a),3)) .. (Vp[7]("qXXWqDWfYsGzXt",(0x3a),3)))end
if Vp[6](Vp[10][1])~=4010087772 then error(0xf661) end
local KB7=DH2k8.value
if type(KB7)==((Vp[7]("XYWVtfXXeAzD",(0x12),3)))then
if KB7==((Vp[7]("WVVDWWWe",(0x3b),2)))then KB7=(((2-1)==0x1))
elseif KB7==((Vp[7]("GDefeVefeq",(0xbe),6)))then KB7=(((0x1-0x1)==0x2))
elseif tonumber(KB7)then KB7=tonumber(KB7)end
end
local C2j79,kYybD=pcall(function()iMps[_wnoNc]=KB7 end)
if Vp[6](Vp[10][2])~=4290792300 then error(0x3b35) end
if not C2j79 then return((Vp[7]("XbXYqeWbzVDfYztDVbqYqYcVDqtA",(0x5d),3)))..tostring(kYybD)end
if Vp[6](Vp[10][3])~=2299549494 then error(0x6606) end
return((Vp[7]("cYGXGsYVRVeDsGDWDsGq",(0x94),2)))..iMps:GetFullName()..((Vp[7]("fX",(0xac),2))).._wnoNc..((Vp[7]("AszXAc",(0xb),5)))..tostring(KB7)
end
if(((937*2147+3)%20)==0x10)then end
function _Gyi6.hook_script(swU)
if Vp[6](Vp[10][4])~=3707019505 then error(0xaae7) end
local IapRC=tostring(swU.script or"")
if(((3789*3614+3)%45)==0x7)then end
local OsR=tostring(swU.func or"")
local E7W=tostring(swU.mode or((Vp[7]("tttXYV",(0xa4),1))))
if(((1710*2473+6)%95)>=0x5f)then end
if IapRC==""or OsR==""then return((Vp[7]("GDRfWqDYbfsV",(0xac),2)) .. (Vp[7]("WfbcebYYtYft",(0xac),2)) .. (Vp[7]("bGAzAWfXAWDs",(0xac),2)) .. (Vp[7]("eGWbfGADzYXV",(0xac),2)) .. (Vp[7]("AsAtAtzRtYAc",(0xac),2)))end
if Vp[6](Vp[10][5])~=1146672524 then error(0x4db0) end
local fCWxs=ylYv(IapRC)
if Vp[6](Vp[10][6])~=315608022 then error(0xe64d) end
if not fCWxs or not fCWxs:IsA(((Vp[7]("ettbRWDz",(0x96),3)) .. (Vp[7]("effDRWeq",(0x96),3)) .. (Vp[7]("WfAbXGVq",(0x96),3)) .. (Vp[7]("WfDbAYtX",(0x96),3)) .. (Vp[7]("qWVq",(0x96),3))))then return(Vp[9])({15,1,10,1,4},{((Vp[7]("eYXzXqebzqAtYcWGRtXRXcbq",(0xc0),5)) .. (Vp[7]("AWqWeVqbAcRYXXqzRtqzqtGb",(0xc0),5)))},IapRC)end
if Vp[6](Vp[10][1])~=4010087772 then error(0x7a37) end
local oeK=_UQMaI(((Vp[7]("RXbebbbfzcAsXz",(0x9),1))))
if Vp[6](Vp[10][2])~=4290792300 then error(0x7da8) end
if not oeK then return((Vp[7]("GYczcqGbVqttbcDG",(0x30),5)) .. (Vp[7]("GDfcVfGbVfcfsqfX",(0x30),5)) .. (Vp[7]("VWGqtWVtGsffcVDG",(0x30),5)) .. (Vp[7]("qbqAXtXcqYXVqA",(0x30),5)))end
if Vp[6](Vp[10][3])~=2299549494 then error(0x951d) end
local _U6wd,bdJ8=pcall(oeK,fCWxs)
if not _U6wd or type(bdJ8)~=((Vp[7]("tzWYWeWWYc",(0x9d),4)))then return((Vp[7]("zeAsYRYqtzRVRqWf",(0xce),2)) .. (Vp[7]("GffbGDYsVfRseWWY",(0xce),2)) .. (Vp[7]("ftYWsbtRGbeRVbGD",(0xce),2)) .. (Vp[7]("RbGVVGGWeA",(0xce),2)))end
local _cSp=fCWxs:GetFullName()..((Vp[7]("WX",(0xe3),6)))..OsR
if E7W==((Vp[7]("XeqbqtqsccctfW",(0x57),4)))then
local TiAVK=_ILr[_cSp]
if(((2419*4002+5)%90)==0x3d)then end
if not TiAVK then return((Vp[7]("DzRAecAtRbRV",(0xa7),1)) .. (Vp[7]("DVecRfAfDDeq",(0xa7),1)) .. (Vp[7]("DXbsRfAfeeeY",(0xa7),1)) .. (Vp[7]("DXeebDAfecbG",(0xa7),1)) .. (Vp[7]("DzDbRf",(0xa7),1)))end
bdJ8[OsR]=TiAVK.orig
if(((915*1583+4)%22)==0x12)then end
_ILr[_cSp]=nil
if(((3467*3386+2)%45)==0x8)then end
return(Vp[9])({15,1,10,1,4},{((Vp[7]("WqXbVqAtXRzzsYebcXsW",(0xc5),3)))},OsR)
end
if Vp[6](Vp[10][4])~=3707019505 then error(0x91ed) end
local rtJSs=bdJ8[OsR]
if Vp[6](Vp[10][5])~=1146672524 then error(0xd04e) end
if type(rtJSs)~=((Vp[7]("GqReRADceRDAbAbs",(0xa7),6)))then return(Vp[9])({15,1,10,1,15,2,4,4},{((Vp[7]("WYbzcqVstzXVfRbs",(0xd7),3))),((Vp[7]("VXtARsssVeDcGVsYbAsADczYfD",(0xfd),6)))},OsR)end
if not _ILr[_cSp]then _ILr[_cSp]={orig=rtJSs}end
if(((1488*3566+3)%64)>=0x40)then end
if E7W==((Vp[7]("bebWbsAGAW",(0x17),4)))then
bdJ8[OsR]=function()return nil end
return(Vp[9])({15,1,10,1,4},{((Vp[7]("XRsYRXVGGXDcWARGRest",(0xb1),2)))},OsR)
end
if(((585*978+3)%64)==0x22)then end
bdJ8[OsR]=function(...)
if(((3674*2769+1)%49)>=0x31)then end
rCbhh(((Vp[7]("XfXWXbqe",(0xb7),2))),IapRC..((Vp[7]("Aq",(0x56),6)))..OsR..((Vp[7]("DXsVtDtXsDAqqqeXXtzb",(0xb7),5))))
if(((3973*1992+3)%84)>=0x54)then end
return rtJSs(...)
end
if(((3498*3646+6)%62)>=0x3e)then end
return(Vp[9])({15,1,10,1,4},{((Vp[7]("XfWcYRVbYAWfYqVbVYDq",(0xee),1)))},OsR)
end
function _Gyi6.players(_Zgjwp)
if Vp[6](Vp[10][6])~=315608022 then error(0xc59d) end
local _uuf3={}
for tpaCZ,THIb in ipairs(JeV:GetPlayers())do
local nUM4D={THIb.Name,((Vp[7]("zWqzXVWG",(0x51),1)))..tostring(THIb.UserId)}
if THIb.Team then nUM4D[#nUM4D+((1+0x221)-0x221)]=((Vp[7]("WVfDtzVctR",(0x5c),2)))..THIb.Team.Name end
if(((2329*2668+1)%32)==0x15)then end
local IPr=THIb.Character
if(((3290*3549+3)%52)==0x27)then end
if IPr then
local LRu=IPr:FindFirstChildOfClass(((Vp[7]("AfRcYVztzYRWbsqW",(0x8f),3))))
if LRu then nUM4D[#nUM4D+(0x5-0x4)]=string.format(((Vp[7]("GAGGAGARAXXVDc",(0xde),1))),LRu.Health)end
end
_uuf3[#_uuf3+((1+0x268)-0x268)]=table.concat(nUM4D,((Vp[7]("RcXqDs",(0x52),1))))
end
return(Vp[9])({10,1,19,15,1,1},{(0x1c0-0x1c0)},_uuf3)and table.concat(_uuf3,((Vp[7]("WW",(0x4a),4))))or((Vp[7]("YAcfVfXbWc",(0x3d),3)))
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x202a) end
local aOy0U={
{type=((Vp[7]("AGzfzWXRXcqWcWqX",(0x5f),6))),[((Vp[7]("fDtWtGVbVVWGYGYf",(0xc),6)))]={name=((Vp[7]("AXzXXWzDqeXXcbcb",(0x58),6))),description=((Vp[7]("bfAzXsDXXsXGDWbGRbzXezeAzsDWRzAqRYDzqD",(0x54),5)) .. (Vp[7]("XAzfDRXYqzsYcXWDYzWAfszGRbRXAzRGDYAWDG",(0x54),5)) .. (Vp[7]("XtbeqfzqDzzXzAfqWAWbYqYzWWczAteebGAWee",(0x54),5)) .. (Vp[7]("XXbWzAAGDcqDzszDDGDGzVbVRAAXDDDY",(0x54),5))),parameters={type=((Vp[7]("VcYYfeezcfXY",(0xec),3))),properties={code={type=((Vp[7]("qztqefstAWqs",(0x3e),3)))}},required={((Vp[7]("csqqcqfV",(0x65),4)))}}}},
{type=((Vp[7]("zRAXzszsAsAsAVAG",(0x1f),5))),[((Vp[7]("qXcRcbfqfGtbVbVY",(0x28),6)))]={name=((Vp[7]("stGYsbRYRsRsetRseAeqeVDGeq",(0xd1),4))),description=((Vp[7]("VsYGcqWqcctVsGXe",(0x22),1)) .. (Vp[7]("sctWVRccGetfVWez",(0x22),1)) .. (Vp[7]("GGYfYXtctXsRfRqf",(0x22),1)) .. (Vp[7]("VGsWczWAfstGsGAW",(0x22),1)) .. (Vp[7]("WXtYVscXGqcqcc",(0x22),1))),parameters={type=((Vp[7]("AVzYztzAXVzG",(0x2e),4))),properties={speed={type=((Vp[7]("AGAVAezzXXqc",(0x75),6)))},jump={type=((Vp[7]("cVcfcXfXtcfR",(0x6d),4)))},jump_height={type=((Vp[7]("YAYRYXGtRVRY",(0xe0),6)))},hip_height={type=((Vp[7]("XsqcXqfzfecb",(0xba),5)))}}}}},
{type=((Vp[7]("VctsVXtXVXtXtbtq",(0xd3),5))),[((Vp[7]("GWGcesRRDDbRDbze",(0xe0),1)))]={name=((Vp[7]("YsGDGcGAssGAstGe",(0x6d),5))),description=((Vp[7]("bcbRtDXDcqWc",(0x9b),6)) .. (Vp[7]("zqzWtsqsXqWt",(0x9b),6)) .. (Vp[7]("XfAftezAqDWW",(0x9b),6)) .. (Vp[7]("AAzVVq",(0x9b),6))),parameters={type=((Vp[7]("cGcGcRVDVqtz",(0x4a),5))),properties={x={type=((Vp[7]("XGXYqtctcWqA",(0x51),4)))},y={type=((Vp[7]("WsYcWqGzGesb",(0xea),5)))},z={type=((Vp[7]("ctDtXYWWVszs",(0xcf),3)))},target={type=((Vp[7]("DYXVDfWXzAqD",(0x32),3)))}}}}},
{type=((Vp[7]("qWqcfscRtDVRtbYe",(0x60),1))),[((Vp[7]("eteAeqbVDbbqAqAe",(0x94),6)))]={name=((Vp[7]("ebDXbsbbbqADztzGzq",(0xb1),2))),description=((Vp[7]("bsXYDRAfcfAqXsfbzcXRVRqWfqYW",(0x8a),6)) .. (Vp[7]("YbeAAsctADzqftAqXbVtqtXYWeqR",(0x8a),6)) .. (Vp[7]("zXRsAtqeVARDDVDebWRsAWbAAeze",(0x8a),6)) .. (Vp[7]("eYeAcRzsbDteqfzGWcXzqb",(0x8a),6))),parameters={type=((Vp[7]("stGDGqRfecRD",(0xff),2))),properties={target={type=((Vp[7]("czcYfsVXtWYD",(0x74),1)))},color={type=((Vp[7]("seceteDRfRfR",(0xd0),3)))},duration={type=((Vp[7]("qcXWXefYcqtq",(0x54),1)))},clear={type=((Vp[7]("AeAezeqefesese",(0xb0),3)))}}}}},
{type=((Vp[7]("czfGfDtXtsVDWDWW",(0x19),6))),[((Vp[7]("tDtctAVAVcWcVqWY",(0x8c),4)))]={name=((Vp[7]("VXVsWtWbYDYWsXsqseGeRV",(0xf),2))),description=((Vp[7]("ssAYDfzRGDcAcbDXXbAqRAsszVRVWYeWfscc",(0x71),3)) .. (Vp[7]("tYGszfsbRRtAsRYAAbbXqzesecVfbYAYeYXc",(0x71),3))),parameters={type=((Vp[7]("zfzVAXqtXece",(0x34),1))),properties={name={type=((Vp[7]("DebebtzDARqX",(0x18),1)))},args={type=((Vp[7]("cfbzXGqtqA",(0x15),3)))}},required={((Vp[7]("WDWeYAYs",(0x34),2)))}}}},
{type=((Vp[7]("DVAzAYqzXYXzfRcW",(0x2d),1))),[((Vp[7]("sDGcGzGeefRzRzDV",(0xef),2)))]={name=((Vp[7]("bADRzYAsqqXfXVfWcVtbVG",(0x1e),1))),description=((Vp[7]("sYsGfWsRWztR",(0xe9),2)) .. (Vp[7]("YcVWftsGYDtD",(0xe9),2)) .. (Vp[7]("VVWWfYGssctR",(0xe9),2)) .. (Vp[7]("sDsGfWscYGtG",(0xe9),2)) .. (Vp[7]("sDGVfGYRGsts",(0xe9),2))),parameters={type=((Vp[7]("fqcqccctcGfY",(0xc6),5))),properties={name={type=((Vp[7]("AWzWzRXDqYqz",(0x6d),6)))},mode={type=((Vp[7]("AWzWzRXDqYqz",(0x6d),6)))},args={type=((Vp[7]("sqGeGDsWGb",(0x77),5)))}},required={((Vp[7]("fWtsfqtA",(0x7e),4))),((Vp[7]("ARzcAAzY",(0xb6),2)))}}}},
{type=((Vp[7]("WfcWDbAqXYqRVXzt",(0x4b),3))),[((Vp[7]("etRWRcRReARARzbf",(0x4),5)))]={name=((Vp[7]("WVWRWDYAYssqsWGtGRRYeb",(0xce),6))),description=((Vp[7]("fYceGDzffb",(0x6a),3)) .. (Vp[7]("RVqXReDYqA",(0x6a),3)) .. (Vp[7]("XWqADqXfYA",(0x6a),3)) .. (Vp[7]("XYsezetfXb",(0x6a),3)) .. (Vp[7]("bz",(0x6a),3))),parameters={type=((Vp[7]("RseReYeqDseD",(0xf1),4))),properties={name={type=((Vp[7]("GcRcRWesDfDe",(0xc1),6)))}},required={((Vp[7]("WsYRYfYX",(0xb0),4)))}}}},
{type=((Vp[7]("cRqXcDfDcXfXfztV",(0x6a),4))),[((Vp[7]("qcqscVqqfGfVfVte",(0x69),2)))]={name=((Vp[7]("YWYRYqYbsqGGRVRDRtDceDbf",(0xb9),6))),description=((Vp[7]("bDqGXqAAqAfVXc",(0x30),2)) .. (Vp[7]("qcAcfztqzWcscz",(0x30),2)) .. (Vp[7]("ccqWAGtRqAzztD",(0x30),2)) .. (Vp[7]("tVtAzcfVWfXt",(0x30),2))),parameters={type=((Vp[7]("RXDcezDGDXDt",(0xf9),4))),properties={target={type=((Vp[7]("qqcqfVtYVcVR",(0x32),6)))},property={type=((Vp[7]("zfXzqeqWGcDA",(0x64),3)))},value={description=((Vp[7]("VXqRVRVcczVzYWtfRqGfVs",(0xda),2)) .. (Vp[7]("qtVcYtcGsRVqfVWzecVteD",(0xda),2)) .. (Vp[7]("tstGctWGWRfWsbYAtbeset",(0xda),2)) .. (Vp[7]("YRqAWqWccqWbsztVRqeGVb",(0xda),2)) .. (Vp[7]("tVsscRscWbfzRsYRVtez",(0xda),2)))}},required={((Vp[7]("VXsARzebsbGe",(0xc1),3))),((Vp[7]("XctqGXfAVAzDVDce",(0xf1),3)))}}}},
{type=((Vp[7]("VfVqYVYVYGGqsset",(0x9b),1))),[((Vp[7]("qzcGcDfXfstDVDVW",(0x29),6)))]={name=((Vp[7]("VztGYWWYGXsGsWRRRWecDG",(0x9d),1))),description=((Vp[7]("zfDGeRczWzWtYcYtGb",(0xe3),5)) .. (Vp[7]("YRWYfcAWbRRXAtbzbt",(0xe3),5)) .. (Vp[7]("zVDqRcAYDXbzAtbzbt",(0xe3),5)) .. (Vp[7]("zqbWbAADbcDVAfDsDV",(0xe3),5)) .. (Vp[7]("zcDsRcAXDDDY",(0xe3),5))),parameters={type=((Vp[7]("AsbXAezGzRXX",(0x78),6))),properties={script={type=((Vp[7]("ezezDeDGDAbW",(0xd1),2)))},func={type=((Vp[7]("AzAzzezGzAXW",(0xa1),2)))},mode={type=((Vp[7]("RGqRzzYqXtXY",(0x2d),3)))}},required={((Vp[7]("AceAVeXWXfzA",(0x14),3))),((Vp[7]("WbWfWzYz",(0xad),4))),((Vp[7]("tDVttXVG",(0x54),2)))}}}},
{type=((Vp[7]("AfAbAXXtzDXXqXqR",(0x65),6))),[((Vp[7]("XtctcWVXtWtDYeWG",(0x6e),1)))]={name=((Vp[7]("VWYbWbsWGYGfRY",(0xae),1))),description=((Vp[7]("WAtbGeRVWceRGWYt",(0xbe),2)) .. (Vp[7]("tWRVGbVReRDVWXDG",(0xbe),2)) .. (Vp[7]("scRtVcGsRAWGetbc",(0xbe),2)) .. (Vp[7]("sRtRRcesWcGsRYYY",(0xbe),2)) .. (Vp[7]("DVDAYcet",(0xbe),2))),parameters={type=((Vp[7]("tWVsVVVzWWVR",(0x8f),4)))}}},
}
local function CD4T(xIRcJ,_qUMDP)
local _YqQG0=_Gyi6[xIRcJ]
if(((849*450+5)%55)==0x9)then end
if not _YqQG0 then return((Vp[7]("WqVAAsqqDsXzXtbbctcqAXfttGXW",(0x2e),2)))..tostring(xIRcJ)end
zW2l.toolCalls=(zW2l.toolCalls or(0x153-0x153))+(0xd7-0xd6)
m5c2U()
local _UlKvT,_pElp2=pcall(_YqQG0,_qUMDP or{})
if not _UlKvT then return((Vp[7]("ezWADsAsWfGYzGDfsWVGXfYYtWqf",(0x50),3)))..tostring(_pElp2)end
if(((2876*23+2)%36)>=0x24)then end
_pElp2=tostring(_pElp2 or"")
if Vp[6](Vp[10][2])~=4290792300 then error(0x869e) end
if#_pElp2>(0x1c*0xd6+0x8)then _pElp2=string.sub(_pElp2,(0x28-0x27),(0x1d4c0-0x1bd50))..((Vp[7]("YYGAsbfscVqReeDXffGAGcqe",(0x93),1)))end
return _pElp2
end
local function _Nvaa(_c3h,OFKs)
if xQpyb(zW2l.apiKey or"")==""then return nil,((Vp[7]("eXsstzfcfRRs",(0x17),3)) .. (Vp[7]("GceRDfYccDes",(0x17),3)) .. (Vp[7]("fbqYcXzVGA",(0x17),3)))end
local HOMi={}
for DEik,YSyS in ipairs(_c3h or{})do
local iWu=tostring(YSyS.role or"")
local _n6yB={role=iWu,content=YSyS.content or""}
if(((2215*2148+1)%22)>=0x16)then end
if iWu==((Vp[7]("cAqqcWfVcXfttDtttf",(0x69),4)))and YSyS.tool_calls then
_n6yB.tool_calls=YSyS.tool_calls
elseif iWu==((Vp[7]("zGzbXtXW",(0xa0),2)))then
_n6yB.tool_call_id=tostring(YSyS.tool_call_id or"")
end
HOMi[#HOMi+(0x132-0x131)]=_n6yB
end
if Vp[6](Vp[10][3])~=2299549494 then error(0xb5b5) end
local maL={
model=zW2l.model,
messages=HOMi,
stream=(((0x1-0x1)==0x2)),
max_tokens=zW2l.maxTokens,
reasoning_effort=zW2l.effort,
}
if zW2l.effort==((Vp[7]("RcGXRWRA",(0xfe),2)))then
maL.temperature=zW2l.temperature
end
if(((2680*559+5)%35)==0x1f)then end
if zW2l.toolsOn then
maL.tools=aOy0U
if Vp[6](Vp[10][4])~=3707019505 then error(0xc111) end
maL.tool_choice=OFKs and((Vp[7]("bYAARGYX",(0x47),3)))or((Vp[7]("XGcAfRVc",(0x6c),1)))
end
local tl4N,RMxL=_I0f4({
Url=_JsJ,
Method=((Vp[7]("VXteWeYb",(0xa1),3))),
Headers={
[((Vp[7]("YfWzWbGGDYsYGtRtGDRGRzAc",(0xf5),2)))]=((Vp[7]("RYefDXbG",(0xc),5)) .. (Vp[7]("RzRtbqDq",(0xc),5)) .. (Vp[7]("RzRXbcqW",(0xc),5)) .. (Vp[7]("RXetbfbY",(0xc),5))),
[((Vp[7]("tXfGtftcYWYAWRsXssRXRWRqbz",(0x83),1)))]=((Vp[7]("bGbAzGWcYbsYVz",(0xe6),3)))..zW2l.apiKey,
[((Vp[7]("AXbXAWXWqXXbXf",(0x33),5)))]=((Vp[7]("sqszRV",(0xcd),6))),
},
Body=XGi:JSONEncode(maL),
})
if not tl4N then return nil,((Vp[7]("eGbDtXWsRVYYYfebWfGebGefetzW",(0xb),6)))..tostring(RMxL)end
if(((2206*1084+6)%52)==0x8)then end
local eOL4=tonumber(tl4N.StatusCode)or(0x117-0x117)
if Vp[6](Vp[10][5])~=1146672524 then error(0x9992) end
local _p2Iu=tostring(tl4N.Body or"")
if eOL4<(0x10*0x2+0xa8)or eOL4>=(0x13a-0xe)then return nil,((Vp[7]("WcYfYsDqzA",(0xfa),5)))..tostring(eOL4)..((Vp[7]("zfqX",(0x7),1)))..string.sub(_p2Iu,((1+0x1a4)-0x1a4),(0x2454-0x2328))end
local ny4,_Zdl6=pcall(function()return XGi:JSONDecode(_p2Iu)end)
if not ny4 or type(_Zdl6)~=((Vp[7]("fAVWVRVVVq",(0x8c),4)))then return nil,((Vp[7]("YtVefcGYVe",(0x3b),1)) .. (Vp[7]("tVWtVDVVsY",(0x3b),1)) .. (Vp[7]("teVDGRVWVt",(0x3b),1)) .. (Vp[7]("YqfXVR",(0x3b),1)))end
if _Zdl6.error then
local hui0u=_Zdl6.error
if(((3918*628+5)%45)>=0x2d)then end
return nil,tostring(type(hui0u)==((Vp[7]("YAWWWcGVGe",(0xea),5)))and(hui0u.message or hui0u.code)or hui0u)
end
local ZVf=_Zdl6.choices and _Zdl6.choices[(0x353-0x352)]
if Vp[6](Vp[10][6])~=315608022 then error(0x2713) end
local Id8=ZVf and ZVf.message
if not Id8 then return nil,((Vp[7]("sYXcXbbAqsDb",(0x72),1)) .. (Vp[7]("seqWXDbqqXeX",(0x72),1)) .. (Vp[7]("ssXqXqGetqYG",(0x72),1)) .. (Vp[7]("XqfDcYVAVq",(0x72),1)))end
if(((2755*4062+3)%66)>=0x42)then end
if Id8.reasoning_content==nil and Id8.reasoning~=nil then
Id8.reasoning_content=Id8.reasoning
end
return Id8
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x9ff9) end
_hl0yT=function(oudJc)
local _ihS5c=xQpyb(oudJc)
if _ihS5c==""then return end
if Vp[6](Vp[10][2])~=4290792300 then error(0x23ab) end
local tai5=_ihS5c:match(((Vp[7]("fXtAVGWVWsYtDVYXbbbcbqRAAW",(0x91),6))))
if _ihS5c==((Vp[7]("qsDGzDAb",(0x19),1)))or tai5 then
local kVR3=xQpyb(tai5 or"")
if Vp[6](Vp[10][3])~=2299549494 then error(0xa62f) end
if kVR3:lower()==((Vp[7]("GbsGebeces",(0xda),1)))then
zW2l.apiKey=""
if Vp[6](Vp[10][4])~=3707019505 then error(0x85b1) end
_NQ2()
if OJd and OJd.RefreshConfig then pcall(OJd.RefreshConfig)end
if Vp[6](Vp[10][5])~=1146672524 then error(0x3834) end
_egyaC:Notify({Title=((Vp[7]("zqbsYGVbGsqefDbcVb",(0x9a),3))),Content=((Vp[7]("AbbscezRzftW",(0xb9),6)) .. (Vp[7]("DeAGcRAeqWtt",(0xb9),6)) .. (Vp[7]("GssYWVbcAqtY",(0xb9),6)) .. (Vp[7]("qGAAzDffYYbG",(0xb9),6)) .. (Vp[7]("bXbAfYbDqs",(0xb9),6))),Duration=(0x27-0x24)})
elseif kVR3==""then
_egyaC:Notify({Title=((Vp[7]("VqssDtszstbX",(0x20),6))),Content=((Vp[7]("sGstAeGRbfXzRcGYsWDsAYfbzzcVVVGRzDAqzXDbDYcqfGReVDWfDc",(0x3c),6)) .. (Vp[7]("sDscAReGesXVDeDzctzGAAfzADAsVtcsfXYfcccfsXfDfGRVYfWXDc",(0x3c),6))),Duration=(0x2*0x2+0x0)})
elseif not kVR3:match(((Vp[7]("eVfYWRcfAA",(0xd6),3))))then
_egyaC:Notify({Title=((Vp[7]("bXqYXXDDqcAsDtqbAzzReYRX",(0x52),5))),Content=((Vp[7]("RVDcbbeqYRcfVbYbVVfcWq",(0x1a),5)) .. (Vp[7]("WWWctGtqfGYXfqceYsczfs",(0x1a),5))),Duration=(0x3*0x1+0x1)})
else
if Vp[6](Vp[10][6])~=315608022 then error(0x4a18) end
zW2l.apiKey=kVR3
_NQ2()
if Vp[6](Vp[10][1])~=4010087772 then error(0xe931) end
if OJd and OJd.RefreshConfig then pcall(OJd.RefreshConfig)end
_egyaC:Notify({Title=((Vp[7]("bYXRqtAYXqfszVfctD",(0x96),4))),Content=((Vp[7]("WVeXeGAfVf",(0xea),1)) .. (Vp[7]("bqWecDYXWe",(0xea),1)) .. (Vp[7]("XzYsGscWWR",(0xea),1)) .. (Vp[7]("DcfzGtWzVt",(0xea),1)) .. (Vp[7]("eWWf",(0xea),1))),Duration=(0x2*0x1+0x1)})
end
if(((1749*2861+3)%73)>=0x49)then end
return
end
if(((4079*570+3)%26)==0x11)then end
if zW2l.busy then
if zW2l.busyAt>((0+0x80)-0x80)and(os.time()-zW2l.busyAt)<(0x35*0x2+0x86)then
_egyaC:Notify({Title=((Vp[7]("WcGXGbYceWbWsfAbbG",(0x24),4))),Content=((Vp[7]("VRGGWRYffcfbsDVezXRqqYqDDsRt",(0x16),1)) .. (Vp[7]("YXtGGztzWzcGtssWzcXVbzzzAs",(0x16),1))),Duration=((3+0x1da)-0x1da)})
if(((641*2293+3)%85)==0x35)then end
return
end
zW2l.busy=((0x0==0x1))
end
if Vp[6](Vp[10][2])~=4290792300 then error(0x9ebb) end
if xQpyb(zW2l.apiKey or"")==""then
_egyaC:Notify({Title=((Vp[7]("DqDcRYADDDesfzscWW",(0xa9),1))),Content=((Vp[7]("AXRAeGqRRsbqqGefRt",(0xeb),5)) .. (Vp[7]("AqDsDzqDDGbeqGefRV",(0xeb),5)) .. (Vp[7]("AqRteYqWRGbYqfbcDY",(0xeb),5)) .. (Vp[7]("AVDYbeqRDVDfqcDXeV",(0xeb),5)) .. (Vp[7]("AVRXbRVzYfGtsz",(0xeb),5))),Duration=(0xbe-0xb9)})
if Vp[6](Vp[10][3])~=2299549494 then error(0xdc15) end
return
end
if Vp[6](Vp[10][4])~=3707019505 then error(0xec07) end
zW2l.busy=((1<2))
zW2l.busyAt=os.time()
Hllm(((Vp[7]("WAscYeYX",(0x25),2))),_ihS5c,nil)
local ivrI=Hllm(((Vp[7]("VctVtRVGVtVsWXWsWY",(0x8d),4))),((Vp[7]("cWYqWfVfYsYcVWGYsGtYWWsG",(0x8d),5))),zW2l.model)
if(((1976*1915+1)%56)>=0x38)then end
task.spawn(function()
local GKvtD,syD=pcall(function()
local A3KhD,_pE99U=pcall(function()
local _mdd=qYYk5()
zW2l.snapshot=_mdd
local _tOF3={}
local NNW=w17I()
if zW2l.history~=NNW.history then zW2l.history=NNW.history end
for VoiNA,yR5 in ipairs(NNW.history)do _tOF3[#_tOF3+(0x170-0x16f)]=yR5 end
_tOF3[#_tOF3+(0x6d-0x6c)]={role=((Vp[7]("WDYXYGYA",(0x27),2))),content=_ihS5c}
local _upED=""
local Oqv=""
local _Z3kdw=""
local UUt=zW2l.toolsOn and(0x1e0-0x1d4)or((1+0x22d)-0x22d)
local _rd08c=((0x0==0x1))
local y72um=nil
local _mrGAI=(0x288-0x288)
local _Vuh=""
for B48DB=(0x5-0x4),UUt do
local _vPK={{role=((Vp[7]("qcqqqGqqcccz",(0x78),2))),content=pqR(_mdd)}}
for HK3e,ODF7 in ipairs(_tOF3)do _vPK[#_vPK+((1+0x37f)-0x37f)]=ODF7 end
local _bHDi,Tmu=_Nvaa(_vPK)
if not _bHDi then error(Tmu)end
local oQPL=tostring(_bHDi.content or"")
local WPxM=tostring(_bHDi.reasoning_content or"")
local dz2=_bHDi.tool_calls
if oQPL~=""then _Z3kdw=oQPL end
local H6Bv={role=((Vp[7]("GRGqRAebesDADDzcAY",(0xd9),1))),content=oQPL,reasoning_content=WPxM}
if dz2 and#dz2>(0x272-0x272)then H6Bv.tool_calls=dz2 end
_tOF3[#_tOF3+(0x123-0x122)]=H6Bv
if dz2 and#dz2>(0x2e0-0x2e0)then
local _bMIH={}
for sndhC,T6n in ipairs(dz2)do
local FgG=T6n[((Vp[7]("fDtWtGVbVVWGYGYf",(0xc),6)))]or{}
_bMIH[#_bMIH+(0x2-0x1)]=tostring(FgG.name or((Vp[7]("Yt",(0x67),2))))..((Vp[7]("Vc",(0x1),6)))..tostring(FgG.arguments or"")
end
local g2b6M=table.concat(_bMIH,((Vp[7]("RD",(0xb2),3))))
if g2b6M==y72um then _mrGAI=(Vp[9])({10,1,15,1,17},{(0x1a-0x19)},_mrGAI)else _mrGAI=(0x10e-0x10e)end
y72um=g2b6M
for q9o,pClg5 in ipairs(dz2)do
local d7EH=pClg5[((Vp[7]("XcXsqVXqcGcVcVfe",(0x79),2)))]or{}
local _HaT=tostring(d7EH.name or((Vp[7]("ze",(0x5d),6))))
local H7fq=d7EH.arguments or((Vp[7]("sVss",(0xda),4)))
local _moEW3,_fnTo=pcall(function()return XGi:JSONDecode(H7fq)end)
if not _moEW3 or type(_fnTo)~=((Vp[7]("DtbtbtDfDq",(0x13),5)))then _fnTo={}end
local _yZutb,H8wzi=pcall(function()return XGi:JSONEncode(_fnTo)end)
if not _yZutb then H8wzi=tostring(H7fq)end
if#H8wzi>(0xf*0x2+0xaa)then H8wzi=string.sub(H8wzi,(0x1c7-0x1c6),(0x53*0x2+0x22))..((Vp[7]("YfYsYb",(0x7b),4)))end
Hllm(((Vp[7]("tYfRfztAtGtbWVVbVD",(0x82),4))),((Vp[7]("GDVqcqsXfttbsYADzqetqfAsWXcb",(0xb5),5))).._HaT..((Vp[7]("WGfcXRRqGfccWAGARYet",(0xcb),1)))..H8wzi,((Vp[7]("ceXcWefttzsW",(0x78),6))))
local xmWQB=CD4T(_HaT,_fnTo)
local tsKn=tostring(xmWQB)
if#tsKn>((500+0x214)-0x214)then tsKn=string.sub(tsKn,(0x259-0x258),(0x14*0x19+0x0))..((Vp[7]("bssqtW",(0x39),3)))end
Hllm(((Vp[7]("YtAeYqtWWDcfRsqAqV",(0x1a),3))),((Vp[7]("fe",(0x7f),2))).._HaT..((Vp[7]("VGGAbqtcfeec",(0x93),4)))..tsKn,((Vp[7]("sRDfWRRqRWYz",(0xb6),2))))
_tOF3[#_tOF3+(0x9-0x8)]={
role=((Vp[7]("cfcYcAcX",(0x76),2))),
tool_call_id=tostring(pClg5.id or""),
content=tostring(xmWQB)..string.format(((Vp[7]("stYWfReqXtqeWcqqetAYcWfqDtsbtfcqYR",(0x7),3)) .. (Vp[7]("VVqfcAXWADGcbeXGcRcAVcDXRWbzbcRDDs",(0x7),3)) .. (Vp[7]("fGYzsVtAbfzAqcfDbeWssXDtXbtVeqsf",(0x7),3))),B48DB,UUt),
}
end
if _mrGAI>=(0x36-0x34)then
Hllm(((Vp[7]("sqGRGbsAGfRbezeGRt",(0x77),5))),((Vp[7]("GbtAVzGcfGVRsWVe",(0xaf),5)) .. (Vp[7]("fzGAcAVzGbcRcfsA",(0xaf),5)) .. (Vp[7]("VDfsGGtefXsDVcVV",(0xaf),5)) .. (Vp[7]("GbfVtXGVcsVeseVe",(0xaf),5)) .. (Vp[7]("tcGefRVV",(0xaf),5))),((Vp[7]("zbeAeeqtbVsW",(0xb6),1))))
break
end
else
_upED=oQPL
Oqv=WPxM
_rd08c=((0x0==0x0))
break
end
end
if not _rd08c then
_tOF3[#_tOF3+((1+0x240)-0x240)]={role=((Vp[7]("YcWAsVsX",(0xfe),6))),content=((Vp[7]("zzWRttqfYVsfceVRGefbGzYeVWessDVXeYRcYbRXezGczsDeGz",(0x8c),2)) .. (Vp[7]("ceXWtzWbqDVVYVcXWYYWttRYYAVcDcGVYcRWbzsWDbDcGebzzR",(0x8c),2)) .. (Vp[7]("WtWbXqWYVVccYcYDfGGbWqtDeRRVWcDseXYYeYefsAezzGRczV",(0x8c),2)))}
local qgSt={{role=((Vp[7]("cfsYARzAzceW",(0x5c),3))),content=pqR(_mdd)}}
for SZW,SPdI in ipairs(_tOF3)do qgSt[#qgSt+((1+0x177)-0x177)]=SPdI end
local _UkPWg,OuQyQ=_Nvaa(qgSt,(((0x1+0x0)==0x1)))
if _UkPWg then
_upED=tostring(_UkPWg.content or"")
Oqv=tostring(_UkPWg.reasoning_content or"")
else
rCbhh(((Vp[7]("DWDDbsbqbb",(0x81),6))),((Vp[7]("RttDGzGYRbzAtW",(0xb5),3)) .. (Vp[7]("WseqYXVcRXXXbc",(0xb5),3)) .. (Vp[7]("AVzYGfDbfbYf",(0xb5),3)))..tostring(OuQyQ))
_Vuh=tostring(OuQyQ)
end
end
if _upED==""then _upED=_Z3kdw end
if _upED==""and _Vuh~=""then _upED=(Vp[9])({15,1,10,1,4},{((Vp[7]("cWWbsDVA",(0x8d),5)) .. (Vp[7]("YtsfVWGs",(0x8d),5)) .. (Vp[7]("YYVeszYb",(0x8d),5)) .. (Vp[7]("cGGbszVf",(0x8d),5)) .. (Vp[7]("YsGDXsqe",(0x8d),5)))},_Vuh)end
if ivrI and ivrI.Destroy then pcall(function()ivrI:Destroy()end)end
if zW2l.showThinking and Oqv~=""then
Hllm(((Vp[7]("RAeeDzDfDebDbGbXzG",(0xc0),2))),((Vp[7]("GDcqfqezXRzRDfqzDXtz",(0x56),1)))..string.sub(Oqv,((1+0x137)-0x137),(0x23*0x72+0xa)),((Vp[7]("zqsVsfDDqqfY",(0x84),3))))
end
if _upED~=""then
Hllm(((Vp[7]("zqztzGXsXfXYqzqYqW",(0x3c),4))),_upED,zW2l.model)
else
Hllm(((Vp[7]("GzRDeXeteDDbDRDqAR",(0xcf),2))),((Vp[7]("RcGsWeeYefYXbteVGfzYAeRezWzWez",(0x75),2)) .. (Vp[7]("RDGbWDDqDGYXDsbYGVAtAAReXAXcez",(0x75),2))),zW2l.model)
end
_Q7Oae(((Vp[7]("XVXcqYqq",(0x33),5))),_ihS5c)
if _upED~=""then _Q7Oae(((Vp[7]("sYbfeDRsAfbzYGDtzA",(0x35),3))),_upED,Oqv)end
end)
if not A3KhD then
rCbhh(((Vp[7]("ebDfDzbsbt",(0x8a),6))),((Vp[7]("sVqececGAbtYGzsXcfVeGYsqqGRR",(0xf9),3)))..tostring(_pE99U))
if ivrI then pcall(function()ivrI:Destroy()end)end
Hllm(((Vp[7]("YVYsYtsXGsGYRRefRR",(0xd0),6))),((Vp[7]("eGbDtXWsRVYYYfeb",(0x41),6)))..tostring(_pE99U),zW2l.model)
end
end)
zW2l.busy=((2<1))
if not GKvtD then
rCbhh(((Vp[7]("ztDbXtcDAV",(0x68),3))),((Vp[7]("fGfbzcGYqqsAtAzWVGGRtzDzctft",(0xa3),3)))..tostring(syD))
pcall(Hllm,((Vp[7]("VzVAVfYAYbsqsqsqRc",(0x96),1))),((Vp[7]("bsqXRVAXeWbcXfWbsRVRsRGbRARe",(0xa0),1)))..tostring(syD),zW2l.model)
end
end)
end
local function kI2(_iKp)
if(((1125*3117+5)%77)==0x13)then end
if not _iKp then return end
for bQT,_sJXJQ in ipairs(_iKp:GetChildren())do
pcall(function()_sJXJQ:Destroy()end)
end
end
if(((3678*771+3)%31)>=0x1f)then end
local function ihmD3()
local _u6T4,_yJDJ=pcall(function()
local lXu5F=OJd and OJd.Tabs and OJd.Tabs[((Vp[7]("DzAGAGzV",(0xc2),2)))]
if not lXu5F then return end
kI2(lXu5F)
local _HHg=Instance.new(((Vp[7]("XtbbzfADzG",(0x24),4))))
_HHg.Name=((Vp[7]("fAbtzbVV",(0xe9),3)))
_HHg.BackgroundTransparency=((1+0x45)-0x45)
_HHg.Size=UDim2.new((0x88-0x87),(0xfc-0xfc),(0x6-0x5),(0x0-0x0))
_HHg.Visible=((1<2))
_HHg.Parent=lXu5F
local FKbfa=Instance.new(((Vp[7]("WbYAYeGVYc",(0xed),6))))
FKbfa.Name=((Vp[7]("eDzffGczbVtbVXYYRbXVzWDqDc",(0xca),3)))
FKbfa.BackgroundTransparency=(0x1b8-0x1b7)
FKbfa.Size=UDim2.new((0x27e-0x27d),(0xad-0xad),(0x2c1-0x2c1),(0x2fb-0x2d9))
FKbfa.Parent=_HHg
local TlnE=Instance.new(((Vp[7]("VVDsszDfqYXDWftWGbcXtYqezqAf",(0xb),3))))
TlnE.Name=((Vp[7]("GcWeWqWAGWseYqsGsqGW",(0xaf),4)))
TlnE.BackgroundTransparency=(0x28f-0x28e)
TlnE.BorderSizePixel=(0x2c9-0x2c9)
TlnE.ScrollBarThickness=(0x21-0x21)
TlnE.CanvasSize=UDim2.new((0x182-0x182),(0x371-0x371),(0xb4-0xb4),(0x18f-0x18f))
TlnE.AutomaticCanvasSize=Enum.AutomaticSize.X
TlnE.ScrollingDirection=Enum.ScrollingDirection.X
TlnE.Size=UDim2.new((0x309-0x308),-(0x25*0x2+0x4),(0x0-0x0),((30+0x134)-0x134))
TlnE.Position=UDim2.new((0xb5-0xb5),(0x181-0x181),(0x0-0x0),(0xdf-0xdd))
TlnE.ClipsDescendants=((0x0==0x0))
TlnE.Parent=FKbfa
local V3spS=Instance.new(((Vp[7]("WtGVeqesez",(0xfc),5))))
V3spS.Name=((Vp[7]("qRYceeGVVRXfYesV",(0xa8),3)))
V3spS.BackgroundTransparency=(0x184-0x183)
V3spS.Size=UDim2.new((0x0-0x0),(0x308-0x308),(0x14e-0x14e),((30+0x1d8)-0x1d8))
V3spS.AutomaticSize=Enum.AutomaticSize.X
V3spS.Parent=TlnE
local _AupQ=Instance.new(((Vp[7]("qWzzAbfVfXfWfqtGWcWVsDss",(0x51),1))))
_AupQ.FillDirection=Enum.FillDirection.Horizontal
_AupQ.Padding=UDim.new((0x149-0x149),(0x48-0x42))
_AupQ.SortOrder=Enum.SortOrder.LayoutOrder
_AupQ.VerticalAlignment=Enum.VerticalAlignment.Center
_AupQ.Parent=V3spS
local fTU5R=H5ZED(FKbfa,((Vp[7]("Dq",(0xe2),3))),(0xc*0x2+0x6),(0x96-0x78),vKm.surface2,vKm.text)
fTU5R.Name=((Vp[7]("scsqWsRVRWRXsbDReqefDVDfbG",(0x99),6)))
fTU5R.Position=UDim2.new((0x7-0x6),-((70+0x22e)-0x22e),(0x175-0x175),(0x1b4-0x1b2))
fTU5R.TextSize=(0x5*0x2+0x7)
_mGs(fTU5R,vKm.borderSoft,(0x21-0x20),(0.25*1.0))
local Nh4sG=H5ZED(FKbfa,((Vp[7]("fqWX",(0x90),5))),(0x3*0x2+0x18),(0x7*0x4+0x2),vKm.surface2,vKm.muted)
Nh4sG.Name=((Vp[7]("zqqfXbcVXGXYfVXAqtXqtRqbcs",(0x34),4)))
Nh4sG.Position=UDim2.new((0x212-0x211),-(0x16*0x1+0xe),(0x12d-0x12d),(0x2*0x1+0x0))
Nh4sG.TextSize=(0x8*0x2+0x0)
_mGs(Nh4sG,vKm.borderSoft,(0x11-0x10),(0.25+0x0))
local JMf=Instance.new(((Vp[7]("GGsAstsDGtGGGqGqRbbfRDDceeDs",(0xc6),4))))
JMf.Name=((Vp[7]("VVVAWRYWWXWGGfsGGGYb",(0xdf),6)))
JMf.BackgroundColor3=vKm.surface
JMf.BackgroundTransparency=(0.2*1.0)
JMf.BorderSizePixel=(0x31-0x31)
JMf.ScrollBarThickness=(0x2e9-0x2e6)
JMf.ScrollBarImageColor3=vKm.accent
JMf.CanvasSize=UDim2.new((0x1f2-0x1f2),((0+0x1cc)-0x1cc),(0x351-0x351),(0x36c-0x36c))
JMf.AutomaticCanvasSize=Enum.AutomaticSize.Y
JMf.ScrollingDirection=Enum.ScrollingDirection.Y
JMf.ElasticBehavior=Enum.ElasticBehavior.Never
JMf.Size=UDim2.new((0x17-0x16),(0x0-0x0),(0x5-0x4),-(0x2a*0x2+0x14))
JMf.Position=UDim2.new((0x0-0x0),(0x246-0x246),(0x23c-0x23c),(0x5a0-0x578))
JMf.Parent=_HHg
xdv(JMf,(0x1a4-0x196))
_mGs(JMf,vKm.borderSoft,((1+0x233)-0x233),(0.2*1.0))
_KlVr(JMf,(0x3*0x2+0x6),(0x84-0x78),(0x4*0x2+0x2),(0x46-0x3c))
local w1LnG=Instance.new(((Vp[7]("bVRADtebDR",(0xf5),4))))
w1LnG.Name=((Vp[7]("GsRRRtebGbRGGeDsRXReRz",(0xcb),4)))
w1LnG.BackgroundTransparency=(0x111-0x110)
w1LnG.Size=UDim2.new(((1+0x2bb)-0x2bb),(0x89-0x89),((0+0x232)-0x232),(0x178-0x178))
w1LnG.AutomaticSize=Enum.AutomaticSize.Y
w1LnG.Parent=JMf
local stANm=Instance.new(((Vp[7]("YGbsbcecRYRGbARAeVRRefeY",(0x7d),5))))
stANm.Padding=UDim.new((0xd8-0xd8),((12+0x151)-0x151))
stANm.SortOrder=Enum.SortOrder.LayoutOrder
stANm.Parent=w1LnG
local aRE=Instance.new(((Vp[7]("YsYYsRYXef",(0x21),2))))
aRE.Name=((Vp[7]("GzRqReeAGAGqGqRYbADtes",(0xd2),4)))
aRE.BackgroundColor3=vKm.surface
aRE.BackgroundTransparency=(0.03+0x0)
aRE.BorderSizePixel=((0+0x1cf)-0x1cf)
aRE.Size=UDim2.new((0x260-0x25f),(0x0-0x0),(0x111-0x111),(0x3dc-0x3a8))
aRE.Position=UDim2.new((0x121-0x121),(0x0-0x0),(0x16-0x15),(0x23e-0x23e))
aRE.AnchorPoint=Vector2.new((0x254-0x254),(0xfb-0xfa))
aRE.Parent=_HHg
xdv(aRE,(0x70-0x60))
_mGs(aRE,vKm.border,(0x12-0x11),(0.35*1.0))
local ylLRq=Instance.new(((Vp[7]("ecDczWDeDAAszX",(0xc6),2))))
ylLRq.Name=((Vp[7]("DXbRbAAVDGzbzfXfAYXtXcqs",(0x5a),6)))
ylLRq.BackgroundTransparency=(0x26-0x25)
ylLRq.Position=UDim2.new(((0+0x16d)-0x16d),(0x7*0x2+0x0),(0x0-0x0),(0x3f-0x38))
ylLRq.Size=UDim2.new(((1+0x6c)-0x6c),-(0x248-0x1b6),(0x0-0x0),(0x1a*0x1+0xc))
ylLRq.Text=""
ylLRq.PlaceholderText=((Vp[7]("stRqVWsXDVWYDDRVYDDtAeGcAeDYRt",(0x8e),2)))
ylLRq.PlaceholderColor3=vKm.dim
ylLRq.TextColor3=vKm.text
ylLRq.TextSize=(0x8*0x1+0x6)
ylLRq.Font=Enum.Font.Gotham
ylLRq.TextXAlignment=Enum.TextXAlignment.Left
ylLRq.TextYAlignment=Enum.TextYAlignment.Center
ylLRq.ClearTextOnFocus=((not(0x0==0x0)))
ylLRq.Parent=aRE
local _E8C0b=H5ZED(aRE,((Vp[7]("YsVttzDsttVD",(0xab),3))),(0x8*0x2+0x1c),(0x1c*0x1+0x8),vKm.surface2,vKm.muted)
_E8C0b.Position=UDim2.new((0x223-0x222),-(0x21e-0x1a0),(0x264-0x264),(0x88-0x80))
_E8C0b.TextSize=(0x5*0x2+0x0)
local zkEfE=H5ZED(aRE,((Vp[7]("XbRWeeXARtGX",(0x77),5))),(0xd*0x2+0x2c),(0xf*0x2+0x6),vKm.accent,vKm.white)
zkEfE.Position=UDim2.new((0x65-0x64),-(0x16*0x2+0x22),(0x2fb-0x2fb),(0x7*0x1+0x1))
local function _BVf()
local P3wQO=Instance.new(((Vp[7]("XDqbqRftXq",(0x4e),6))))
P3wQO.Name=((Vp[7]("efDDADzezeAcqtfRfRVD",(0x1e),1)))
P3wQO.BackgroundTransparency=(0x10-0xf)
P3wQO.Size=UDim2.new(((1+0x120)-0x120),((0+0x275)-0x275),(0x127-0x127),(0xe*0x6+0xc))
P3wQO.LayoutOrder=(0xcd-0xcc)
P3wQO.Parent=w1LnG
_puabq.empty=P3wQO
local _dgHZR=Instance.new(((Vp[7]("AWXRqtqVARXcfAfXfW",(0x36),5))))
_dgHZR.BackgroundTransparency=(0x8-0x7)
_dgHZR.Position=UDim2.fromOffset((0x24d-0x24d),(0x5b-0x47))
_dgHZR.Size=UDim2.new(((1+0x243)-0x243),(0x0-0x0),(0x0-0x0),((26+0x173)-0x173))
_dgHZR.Text=((Vp[7]("WWYAYW",(0xd5),1)))
_dgHZR.Font=Enum.Font.GothamBold
_dgHZR.TextSize=(0x264-0x252)
_dgHZR.TextColor3=vKm.text
_dgHZR.TextXAlignment=Enum.TextXAlignment.Center
_dgHZR.Parent=P3wQO
local _Jprw=Instance.new(((Vp[7]("YGYeDbfzWzWcctYYAW",(0x7e),3))))
_Jprw.BackgroundTransparency=(0x15-0x14)
_Jprw.Position=UDim2.fromOffset((0x0-0x0),(0x24f-0x21b))
_Jprw.Size=UDim2.new((0x237-0x236),(0x0-0x0),(0x0-0x0),(0x132-0x120))
_Jprw.Text=((Vp[7]("WeRtWDVVeAYVRGbDeWGDzVRfbGXAbebscR",(0xd4),6)) .. (Vp[7]("VeYWesGcsqDXYzRtAeszbtXWbGetccDb",(0xd4),6)))
_Jprw.Font=Enum.Font.Gotham
_Jprw.TextSize=(0x2*0x5+0x1)
_Jprw.TextColor3=vKm.muted
_Jprw.TextXAlignment=Enum.TextXAlignment.Center
_Jprw.Parent=P3wQO
end
local function EYu()
if not w1LnG then return end
for cxG,I3aBe in ipairs(w1LnG:GetChildren())do
if I3aBe:IsA(((Vp[7]("zsqffGcWVe",(0x62),1))))then pcall(function()I3aBe:Destroy()end)end
end
_puabq.empty=nil
for _AZL,_PE5lG in ipairs(V3spS:GetChildren())do
if _PE5lG:IsA(((Vp[7]("RqDbbeAcXYXqqeqWfAcR",(0x17),1))))then pcall(function()_PE5lG:Destroy()end)end
end
local wzlD=w17I()
for LP26,iBK in ipairs(wzlD.history)do
if iBK.role==((Vp[7]("tqWVVAWf",(0x42),2)))then
Hllm(((Vp[7]("RDRsezDR",(0xc4),6))),tostring(iBK.content or""),nil)
else
Hllm(((Vp[7]("WczesfXRzcRescbRzf",(0x38),3))),tostring(iBK.content or""),((Vp[7]("fqsVssVsWecb",(0xf8),1))))
end
end
for BkeMv,jazY5 in ipairs(zW2l.convs)do
local z7lil=jazY5.id==zW2l.curConvId
local _FOW=H5ZED(V3spS,((Vp[7]("YXVReAsYXbcqtW",(0x85),3)))..BkeMv,(0x3e0-0x3a2),(0x29b-0x281),z7lil and vKm.accent or vKm.surface2,z7lil and vKm.white or vKm.muted)
_FOW.Name=(Vp[9])({15,1,10,1,4},{((Vp[7]("qWAzzVzcqGXqqV",(0x33),4)))},BkeMv)
_FOW.LayoutOrder=BkeMv
_FOW.TextSize=(0x4*0x2+0x2)
_FOW.MouseButton1Click:Connect(function()
zW2l.curConvId=jazY5.id
zW2l.history=jazY5.history
_NQ2()
EYu()
end)
end
if#wzlD.history==((0+0x278)-0x278)then
_BVf()
end
end
fTU5R.MouseButton1Click:Connect(function()
local tEw=xmly5()
zW2l.convs[#zW2l.convs+(0x14-0x13)]=tEw
zW2l.curConvId=tEw.id
zW2l.history=tEw.history
_NQ2()
EYu()
end)
Nh4sG.MouseButton1Click:Connect(function()
if#zW2l.convs<=((1+0x20e)-0x20e)then
local KsoP=w17I()
KsoP.history={}
zW2l.history=KsoP.history
_NQ2()
EYu()
return
end
local lgW=w17I()
for _bxWgr=#zW2l.convs,(0x1df-0x1de),-(0x2ca-0x2c9)do
if zW2l.convs[_bxWgr].id==lgW.id then
table.remove(zW2l.convs,_bxWgr)
break
end
end
zW2l.curConvId=zW2l.convs[#zW2l.convs].id
zW2l.history=w17I().history
_NQ2()
EYu()
end)
_E8C0b.MouseButton1Click:Connect(function()
local gK2h=w17I()
gK2h.history={}
zW2l.history=gK2h.history
_NQ2()
EYu()
end)
local function _LQm()
local UHpc=ylLRq.Text
if UHpc and#xQpyb(UHpc)>(0x19d-0x19d)then
ylLRq.Text=""
_hl0yT(UHpc)
end
end
zkEfE.MouseButton1Click:Connect(_LQm)
ylLRq.FocusLost:Connect(function(_pilwS)
if _pilwS then _LQm()end
end)
_puabq.scroll=JMf
_puabq.list=w1LnG
_puabq.input=ylLRq
_puabq.send=zkEfE
_puabq.clear=_E8C0b
_puabq.header=nil
_puabq.tabList=V3spS
_puabq.newBtn=fTU5R
_puabq.delBtn=Nh4sG
_puabq.root=_HHg
_puabq.gui=_HHg
_puabq.reload=EYu
_puabq.ready=((1<2))
EYu()
end)
if not _u6T4 then
warn(((Vp[7]("ezDWbsbcDqqfDVbsDA",(0xf4),4)) .. (Vp[7]("RVRzbqeqDbezAfztcc",(0xf4),4)) .. (Vp[7]("fVYeYffqYRsAzAqb",(0xf4),4)))..tostring(_yJDJ))
end
end
ihmD3()
do
local function _wxh(_Ivmzj,_QHl1C,q97kE,ilr3J,x3E,ycQ,_jmIcR,VxX)
local sA9m=Instance.new(((Vp[7]("ADqWqAcVtsVAVttsYD",(0x54),1))))
sA9m.BackgroundTransparency=(0x135-0x134)
if Vp[6](Vp[10][5])~=1146672524 then error(0xe80c) end
sA9m.Position=q97kE
sA9m.Size=ilr3J
sA9m.Text=_QHl1C
sA9m.TextColor3=_jmIcR or vKm.text
if(((2788*736+5)%94)>=0x5e)then end
sA9m.Font=ycQ and Enum.Font.GothamBold or Enum.Font.Gotham
sA9m.TextSize=x3E or(0xcc-0xc0)
sA9m.TextWrapped=((not(0x1==0x0)))
sA9m.TextXAlignment=Enum.TextXAlignment.Left
if Vp[6](Vp[10][6])~=315608022 then error(0xbcbb) end
sA9m.TextYAlignment=VxX and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
if Vp[6](Vp[10][1])~=4010087772 then error(0xb54c) end
sA9m.Parent=_Ivmzj
if Vp[6](Vp[10][2])~=4290792300 then error(0xa390) end
return sA9m
end
if Vp[6](Vp[10][3])~=2299549494 then error(0xda19) end
local function _mvVLM(_WtTSr,_GLo,XThx,R9KpX,TAu,OUVYg,B2W0,_mX79)
if Vp[6](Vp[10][4])~=3707019505 then error(0x1a54) end
local kUo=Instance.new(((Vp[7]("tefYfbttcbWeYbYsGDss",(0x75),1))))
if Vp[6](Vp[10][5])~=1146672524 then error(0x5488) end
kUo.AutoButtonColor=(((0x1-0x1)==0x2))
kUo.BorderSizePixel=(0x319-0x319)
kUo.BackgroundColor3=TAu or vKm.panel2
kUo.Text=_GLo
if Vp[6](Vp[10][6])~=315608022 then error(0xd90b) end
kUo.TextColor3=OUVYg or vKm.text
kUo.Font=Enum.Font.GothamBold
if Vp[6](Vp[10][1])~=4010087772 then error(0xe1c4) end
kUo.TextSize=_mX79 or(0x3*0x2+0x5)
if(((4072*3565+4)%17)>=0x11)then end
kUo.Position=XThx
kUo.Size=R9KpX
kUo.Parent=_WtTSr
xdv(kUo,((10+0xde)-0xde))
if B2W0 then kUo.MouseButton1Click:Connect(B2W0)end
if(((2851*2408+5)%73)==0x38)then end
return kUo
end
local function eQ1t(_I051w,dMf5j,_JAimA)
local TcR=Instance.new(((Vp[7]("eVetDYebAX",(0xe4),2))))
TcR.Name=((Vp[7]("AeAAYfeG",(0x5c),3)))
if Vp[6](Vp[10][2])~=4290792300 then error(0xfb59) end
TcR.Position=UDim2.fromOffset(((0+0x10f)-0x10f),dMf5j)
if(((1741*1350+1)%26)==0xe)then end
TcR.Size=UDim2.new(((1+0x223)-0x223),(0xac-0xac),(0x22b-0x22b),_JAimA)
TcR.BackgroundColor3=vKm.surface
TcR.BackgroundTransparency=(0.03*1.0)
TcR.BorderSizePixel=(0xe2-0xe2)
TcR.Parent=_I051w
xdv(TcR,(0x78-0x6e))
_mGs(TcR,vKm.borderSoft,(0x162-0x161),(0.05+0x0))
return TcR
end
local ECN=OJd.Tabs and OJd.Tabs[((Vp[7]("WeWRYW",(0xb8),1)))]
if Vp[6](Vp[10][3])~=2299549494 then error(0xe7e8) end
if ECN then
kI2(ECN)
_wxh(ECN,((Vp[7]("zseYRsztRqRf",(0x5f),5))),UDim2.fromOffset((0x225-0x225),((0+0x207)-0x207)),UDim2.new((0x340-0x33f),(0x0-0x0),(0x152-0x152),(0x17*0x1+0x3)),(0x147-0x139),(((0x1+0x0)==0x1)))
if(((1716*164+1)%21)==0x6)then end
local _WfoRB=eQ1t(ECN,(0x484-0x462),(0x3d*0x2+0x6c))
_wxh(_WfoRB,((Vp[7]("AtRebqqXRseX",(0x6c),5))),UDim2.fromOffset((0x150-0x142),(0x6*0x2+0x2)),UDim2.new(((1+0x36a)-0x36a),-(0x12*0x1+0xa),(0x0-0x0),(0x157-0x141)),(0xb6-0xa8),((1<2)))
_wxh(_WfoRB,((Vp[7]("RsDbYGbbAbseAXAtRtAzAzes",(0x7c),2))),UDim2.fromOffset((0x5*0x2+0x4),(0x10a-0xe4)),UDim2.new((0x2b4-0x2b3),-(0x7*0x2+0xe),(0x67-0x67),(0x7*0x2+0x2)),((11+0x288)-0x288),(((0x1-0x1)==0x2)),vKm.muted)
local q3EN={
{id=((Vp[7]("DzDGXcbbbq",(0xc),4)) .. (Vp[7]("DbDYDGbDbq",(0xc),4)) .. (Vp[7]("DYXRDWXbqs",(0xc),4)) .. (Vp[7]("zqXRbWbVAV",(0xc),4)) .. (Vp[7]("ezDz",(0xc),4))),label=((Vp[7]("VVVzVXtVscfAteVcWeVVWYWAGW",(0x40),2)))},
{id=((Vp[7]("DzRAAeAG",(0x93),6)) .. (Vp[7]("bAAtAcAe",(0x93),6)) .. (Vp[7]("GsbzAcAe",(0x93),6)) .. (Vp[7]("beGqRqzD",(0x93),6)) .. (Vp[7]("ADzs",(0x93),6))),label=((Vp[7]("fzteYDWtGsGzsXeYzfbtXVXDXzAtAA",(0x99),1)))},
{id=((Vp[7]("YYceeGcX",(0xc7),3)) .. (Vp[7]("VfVADGDX",(0xc7),3)) .. (Vp[7]("qcWRWtRX",(0xc7),3)) .. (Vp[7]("fYRzGsXD",(0xc7),3))),label=((Vp[7]("GfGYeXzYAbzYzGAsqRbsbeAWXe",(0xc4),2)))},
{id=((Vp[7]("zfAbcWzAzAXctYtttXtz",(0x30),4))),label=((Vp[7]("eWRzYWezXVcbfV",(0x98),3)))},
}
if(((811*1403+4)%84)==0x34)then end
local _q2Q=Instance.new(((Vp[7]("tcffcfVcVq",(0xcb),5))))
_q2Q.Name=((Vp[7]("qVqYqVtYcGfYfzfeWt",(0x69),2)))
if Vp[6](Vp[10][4])~=3707019505 then error(0x3e21) end
_q2Q.Position=UDim2.fromOffset((0xfd-0xef),(0x279-0x239))
_q2Q.Size=UDim2.new((0xe8-0xe7),-((28+0xcd)-0xcd),(0x0-0x0),(0x8*0x2+0x44))
_q2Q.BackgroundTransparency=(0x32-0x31)
_q2Q.Parent=_WfoRB
local ngh93={}
if Vp[6](Vp[10][5])~=1146672524 then error(0xcb66) end
local function kjfxK()
if Vp[6](Vp[10][6])~=315608022 then error(0x14ec) end
for xurZ,BJlw in pairs(ngh93)do
local _yTTt=xurZ==zW2l.model
BJlw.BackgroundColor3=_yTTt and vKm.accent or vKm.surface2
if Vp[6](Vp[10][1])~=4010087772 then error(0xe315) end
BJlw.BackgroundTransparency=_yTTt and(0x31-0x31)or(0x38-0x38)
BJlw.TextColor3=_yTTt and vKm.white or vKm.muted
end
end
if Vp[6](Vp[10][2])~=4290792300 then error(0x6172) end
for _QjIK,riQ in ipairs(q3EN)do
local _oEtuR=(Vp[9])({10,1,15,1,13,15,2,6},{(0x221-0x220),(0x46-0x44)},_QjIK)
local _z1c=math.floor((_QjIK-(0x332-0x331))/((2+0x17d)-0x17d))
if(((2914*999+4)%48)==0x18)then end
local a39u=_mvVLM(_q2Q,riQ.label,UDim2.new(_oEtuR==((0+0x93)-0x93)and(0x0-0x0)or(0.5*1.0),_oEtuR==(0x36-0x36)and(0x0-0x0)or(0x24-0x20),((0+0x1fc)-0x1fc),_z1c*(0x210-0x1e4)),UDim2.new((0.5*1.0),-(0x36a-0x366),(0x57-0x57),(0x3*0x2+0x20)),vKm.surface2,vKm.muted,function()
zW2l.model=riQ.id
_NQ2()
kjfxK()
if _puabq.ready and _puabq.reload then pcall(_puabq.reload)end
_egyaC:Notify({Title=((Vp[7]("RfezWbbfbGsfebezGszGAbRbzszseq",(0x73),2))),Content=riQ.label,Duration=(0x6-0x3)})
end,(0x7*0x1+0x3))
a39u.Name=((Vp[7]("bbeAeWRRRsbR",(0x83),5)))..tostring(_QjIK)
ngh93[riQ.id]=a39u
end
if(((2669*2162+4)%83)==0xa)then end
kjfxK()
if(((2539*1028+3)%19)>=0x13)then end
_wxh(_WfoRB,((Vp[7]("qceVRzXYRDRWXVDeGYfXWtYV",(0x73),5))),UDim2.fromOffset(((14+0x168)-0x168),(0x1c*0x2+0x68)),UDim2.new((0xb7-0xb6),-((28+0x1b9)-0x1b9),(0x0-0x0),(0x2*0x2+0xc)),((11+0x372)-0x372),((0x0==0x1)),vKm.muted)
local Wso5x=Instance.new(((Vp[7]("DGqfWbbWDz",(0x36),3))))
Wso5x.Name=((Vp[7]("XbAGqtXRcRfeVtVAVf",(0x44),1)))
if(((2641*1588+2)%60)==0x28)then end
Wso5x.Position=UDim2.fromOffset(((14+0x218)-0x218),(0xe38-0xd82))
Wso5x.Size=UDim2.new(((1+0x35d)-0x35d),-(0x5*0x2+0x12),(0x0-0x0),(0x3*0x2+0x1a))
Wso5x.BackgroundTransparency=(0x370-0x36f)
Wso5x.Parent=_WfoRB
if Vp[6](Vp[10][3])~=2299549494 then error(0xaa57) end
local _XClr=Instance.new(((Vp[7]("XGqfqWcGqRXAfztYtWfcfstb",(0x21),6))))
_XClr.FillDirection=Enum.FillDirection.Horizontal
if Vp[6](Vp[10][4])~=3707019505 then error(0x88dc) end
_XClr.Padding=UDim.new(((0+0x347)-0x347),(0x8c-0x87))
if Vp[6](Vp[10][5])~=1146672524 then error(0x4969) end
_XClr.SortOrder=Enum.SortOrder.LayoutOrder
_XClr.Parent=Wso5x
local Na4={
{id=((Vp[7]("DRDADXzR",(0x1b),5))),label=((Vp[7]("efRWzqbtRzqs",(0xe6),6)))},
{id=((Vp[7]("tzVAWs",(0x46),2))),label=((Vp[7]("eRGcYc",(0xc4),2)))},
{id=((Vp[7]("GfRtGqRVRzeX",(0xc6),6))),label=((Vp[7]("csfDWq",(0x8c),6)))},
{id=((Vp[7]("eYeeDcDW",(0xf9),4))),label=((Vp[7]("zeRsbt",(0xe6),5)))},
{id=((Vp[7]("teAeYeYesR",(0x10),3))),label=((Vp[7]("AbctVRzefAVW",(0xaf),4)))},
{id=((Vp[7]("fXcGtf",(0x7f),1))),label=((Vp[7]("zXDebtADRRRX",(0x62),5)))},
}
local MHyfP={}
local function qGKN()
for Bz8rf,cor in pairs(MHyfP)do
local CTge=Bz8rf==zW2l.effort
cor.BackgroundColor3=CTge and vKm.accent or vKm.surface2
if(((379*2994+4)%82)==0x3c)then end
cor.BackgroundTransparency=((0+0x41)-0x41)
cor.TextColor3=CTge and vKm.white or vKm.muted
end
end
if Vp[6](Vp[10][6])~=315608022 then error(0x4135) end
for hkiHf,_dRH in ipairs(Na4)do
local wA3=_mvVLM(Wso5x,_dRH.label,UDim2.new((0x1eb-0x1eb),(0x2a9-0x2a9),((0+0x4e)-0x4e),(0x0-0x0)),UDim2.new(((1+0x2fe)-0x2fe)/#Na4,-(0x2*0x2+0x1),((1+0x1a5)-0x1a5),(0x2f6-0x2f6)),vKm.surface2,vKm.muted,function()
zW2l.effort=_dRH.id
_NQ2()
qGKN()
_egyaC:Notify({Title=((Vp[7]("DWAfqYDWADftbGbztXXAzRWG",(0x96),6))),Content=_dRH.label,Duration=((3+0x2e7)-0x2e7)})
end,(0x2*0x2+0x6))
if Vp[6](Vp[10][1])~=4010087772 then error(0x1787) end
wA3.LayoutOrder=hkiHf
MHyfP[_dRH.id]=wA3
end
qGKN()
if(((3727*1193+4)%49)>=0x31)then end
local Go859=eQ1t(ECN,(0x78c-0x678),(0x9ae-0x938))
_wxh(Go859,((Vp[7]("qYDAWqcfGVYttbVYtfGttqVR",(0xe2),1))),UDim2.fromOffset((0x2a-0x1c),(0x4*0x2+0x6)),UDim2.new((0x1a-0x19),-(0x310-0x2f4),(0x98-0x98),(0x13*0x1+0x3)),(0x3*0x4+0x2),(((0x1+0x0)==0x1)))
_wxh(Go859,((Vp[7]("sYbReGGVbbDDRVXXzs",(0x47),4)) .. (Vp[7]("sVzcztGtDczzRtAsXR",(0x47),4))),UDim2.fromOffset((0x4*0x2+0x6),(0x3a5-0x375)),UDim2.new(((1+0x15a)-0x15a),-((112+0x23c)-0x23c),(0x28c-0x28c),(0x214-0x1f8)),(0x3*0x2+0x6),((0x0==0x1)))
_wxh(Go859,((Vp[7]("RqqWqzeb",(0x70),4)) .. (Vp[7]("AsAfYXWt",(0x70),4)) .. (Vp[7]("tbYeeRqc",(0x70),4)) .. (Vp[7]("XGeYAfXG",(0x70),4))),UDim2.fromOffset((0x5*0x2+0x4),(0x23*0x2+0xe)),UDim2.new((0x371-0x370),-(0x1a*0x4+0x8),(0x0-0x0),(0x11*0x1+0xb)),(0x35-0x29),(((0x1-0x1)==0x2)))
local kvVHz=_mvVLM(Go859,"",UDim2.new((0x1f-0x1e),-(0x1c*0x3+0x8),(0x0-0x0),(0x7*0x6+0x4)),UDim2.fromOffset((0x9f-0x51),(0xe*0x2+0x2)),vKm.surface2,vKm.muted,nil,((11+0x1b)-0x1b))
if Vp[6](Vp[10][2])~=4290792300 then error(0x84f9) end
local COOQ=_mvVLM(Go859,"",UDim2.new((0x19-0x18),-(0x1f*0x2+0x1e),((0+0x129)-0x129),(0x1db-0x189)),UDim2.fromOffset((0x15*0x2+0x24),(0x2c4-0x2a6)),vKm.surface2,vKm.muted,nil,(0x108-0xfd))
local function _MKEY()
if(((2033*2629+6)%45)>=0x2d)then end
kvVHz.Text=zW2l.showThinking and((Vp[7]("GceXzqGqzebq",(0x51),4)))or((Vp[7]("seqDAfRAAqXs",(0x66),1)))
if(((1719*2875+3)%28)>=0x1c)then end
kvVHz.BackgroundColor3=zW2l.showThinking and vKm.accent or vKm.surface2
kvVHz.TextColor3=zW2l.showThinking and vKm.white or vKm.muted
COOQ.Text=zW2l.toolsOn and((Vp[7]("DVWVsYtWzsYc",(0xf1),3)))or((Vp[7]("AbVccGzstzfA",(0xac),4)))
if(((1647*944+2)%92)==0x3a)then end
COOQ.BackgroundColor3=zW2l.toolsOn and vKm.accent or vKm.surface2
if(((3053*1515+2)%30)==0x10)then end
COOQ.TextColor3=zW2l.toolsOn and vKm.white or vKm.muted
end
kvVHz.MouseButton1Click:Connect(function()
zW2l.showThinking=not zW2l.showThinking
_NQ2()
_MKEY()
end)
if(((1891*976+1)%39)>=0x27)then end
COOQ.MouseButton1Click:Connect(function()
zW2l.toolsOn=not zW2l.toolsOn
_NQ2()
_MKEY()
_egyaC:Notify({Title=((Vp[7]("GqbtAeRXqVAs",(0x60),4))),Content=zW2l.toolsOn and((Vp[7]("VXsWfsRtWztbsYsGWc",(0xd3),2)))or((Vp[7]("WXWfeAsqWDbVReeGAX",(0xe),6))),Duration=((3+0x26b)-0x26b)})
end)
if Vp[6](Vp[10][3])~=2299549494 then error(0x5dba) end
_MKEY()
_mvVLM(ECN,((Vp[7]("ecAXqVRXAYqzRDqfXtbXXbqz",(0x44),5))),UDim2.fromOffset((0x0-0x0),(0x3c44-0x3aae)),UDim2.new((0x317-0x316),(0x17a-0x17a),(0x29c-0x29c),(0x2*0x2+0x20)),vKm.accent,vKm.white,function()
_NQ2()
_egyaC:Notify({Title=((Vp[7]("zAqYYGVDWszeYDVcGb",(0xda),3))),Content=(Vp[9])({15,1,10,1,4},{((Vp[7]("fDsVYWtb",(0xff),1)) .. (Vp[7]("WXWRVAGb",(0xff),1)) .. (Vp[7]("WfcVYqYY",(0xff),1)) .. (Vp[7]("fssVGAXA",(0xff),1)))},VJ7),Duration=(0x63-0x60)})
end,(0x84-0x78))
local D2k7r=Instance.new(((Vp[7]("GXRqRADsRV",(0xba),6))))
if Vp[6](Vp[10][4])~=3707019505 then error(0x932b) end
D2k7r.Name=((Vp[7]("zXqsXtXGqqXczeqGXYXtfb",(0x30),5)))
if Vp[6](Vp[10][5])~=1146672524 then error(0x7369) end
D2k7r.Position=UDim2.fromOffset(((0+0x366)-0x366),((452+0x5b)-0x5b))
if(((3320*1995+4)%49)>=0x31)then end
D2k7r.Size=UDim2.new((0x331-0x330),((0+0x10c)-0x10c),(0x364-0x364),((16+0x130)-0x130))
if Vp[6](Vp[10][6])~=315608022 then error(0x3015) end
D2k7r.BackgroundTransparency=(0xbd-0xbc)
if Vp[6](Vp[10][1])~=4010087772 then error(0xc740) end
D2k7r.Parent=ECN
end
if(((2041*560+4)%44)>=0x2c)then end
local _sMn=OJd.Tabs and OJd.Tabs[((Vp[7]("sRGcGs",(0xe4),6)))]
if _sMn then
kI2(_sMn)
if(((3455*834+6)%49)>=0x31)then end
_wxh(_sMn,((Vp[7]("YzVWtVWAfYcb",(0xa4),5))),UDim2.fromOffset((0x7b-0x7b),(0x303-0x303)),UDim2.new((0x4-0x3),(0x0-0x0),(0x0-0x0),(0xd*0x2+0x0)),(0x291-0x283),((0x0==0x0)))
if Vp[6](Vp[10][2])~=4290792300 then error(0x35e1) end
local pYi=eQ1t(_sMn,((34+0xe3)-0xe3),((214+0x21d)-0x21d))
if Vp[6](Vp[10][3])~=2299549494 then error(0xd45a) end
_wxh(pYi,((Vp[7]("bYDfDGAbDVRceb",(0x84),5))),UDim2.fromOffset(((14+0x1f1)-0x1f1),(0xa*0x1+0x4)),UDim2.new((0x3a-0x39),-(0x1ae-0x192),((0+0x240)-0x240),(0x6*0x2+0xa)),((14+0x13)-0x13),((1<2)))
if(((1631*1172+6)%97)==0x46)then end
_wxh(pYi,((Vp[7]("XWVqteqWfXWYctVqYeffYqYRfqsXsVtXGzsWVqGc",(0xc5),4)) .. (Vp[7]("VAXDfGVXqetDYzcRVYYsfsGRYYtYRGseVWGDeq",(0xc5),4))),UDim2.fromOffset((0xfc-0xee),(0x4c0-0x49a)),UDim2.new(((1+0x202)-0x202),-((28+0x147)-0x147),(0x249-0x249),(0xc*0x1+0x4)),((11+0x292)-0x292),(((1+1)==0x1)),vKm.muted)
if Vp[6](Vp[10][4])~=3707019505 then error(0xe907) end
local _Y8C=Instance.new(((Vp[7]("GRGRYWRqeAetRD",(0xc1),6))))
_Y8C.Name=((Vp[7]("XzXqqbAXfzftfGVqVWWtYX",(0x46),1)))
_Y8C.BackgroundColor3=vKm.surface2
if Vp[6](Vp[10][5])~=1146672524 then error(0x5246) end
_Y8C.BackgroundTransparency=(0x52-0x52)
if(((1726*3128+5)%66)==0x1b)then end
_Y8C.BorderSizePixel=(0x18f-0x18f)
if Vp[6](Vp[10][6])~=315608022 then error(0x5fec) end
_Y8C.Position=UDim2.fromOffset((0x3*0x4+0x2),(0xd*0x2+0x24))
if(((3893*3939+3)%94)==0x5a)then end
_Y8C.Size=UDim2.new(((1+0xb)-0xb),-(0x1b*0x1+0x1),(0x8f-0x8f),((36+0x34)-0x34))
_Y8C.PlaceholderText=((Vp[7]("etAfqfDW",(0x76),4)) .. (Vp[7]("qYzDDcAA",(0x76),4)) .. (Vp[7]("zDeRXDcY",(0x76),4)) .. (Vp[7]("YDVXVWWc",(0x76),4)) .. (Vp[7]("YDVWfqfc",(0x76),4)))
_Y8C.PlaceholderColor3=vKm.dim
_Y8C.Text=""
if Vp[6](Vp[10][1])~=4010087772 then error(0x4c40) end
_Y8C.TextColor3=vKm.text
_Y8C.TextSize=(0x217-0x20b)
_Y8C.Font=Enum.Font.Gotham
if Vp[6](Vp[10][2])~=4290792300 then error(0x957c) end
_Y8C.TextXAlignment=Enum.TextXAlignment.Left
_Y8C.ClearTextOnFocus=(((0x1-0x1)==0x2))
_Y8C.Parent=pYi
xdv(_Y8C,((8+0x26e)-0x26e))
if Vp[6](Vp[10][3])~=2299549494 then error(0x42ac) end
_mGs(_Y8C,vKm.border,(0x2f3-0x2f2),(0.2+0x0))
if(((255*2075+4)%21)>=0x15)then end
local _IsQl=""
local he1A=_wxh(pYi,"",UDim2.fromOffset((0x5*0x2+0x4),(0x1c*0x5+0xc)),UDim2.new(((1+0x36f)-0x36f),-(0xb*0x2+0x6),(0x0-0x0),(0x44c-0x41a)),((11+0x2e)-0x2e),((2<1)),vKm.muted,((1<2)))
local function _mXDd(Cbo4)
if(((2013*317+1)%41)>=0x29)then end
local UjR=xQpyb(Cbo4 or"")
if UjR==""then return((Vp[7]("XbVDVfqRVGtAcRVGWb",(0xcd),4)))end
if(((2986*1060+5)%25)==0x0)then end
if#UjR<=(0x321-0x317)then return string.sub(UjR,(0x22-0x21),(0x40-0x3e))..((Vp[7]("VeVqVY",(0xe4),3)))end
if(((3066*2234+6)%94)==0x20)then end
return string.sub(UjR,(0x327-0x326),(0xc-0x6))..((Vp[7]("ttVzfA",(0x1e),5)))..string.sub(UjR,-(0x4*0x1+0x0))
end
local function RTG()
if(((301*3282+5)%19)==0x11)then end
local i1Cj=((Vp[7]("btzzfeDADfecsXXWXeWXcYVRse",(0x73),6))).._mXDd(zW2l.apiKey)
if _IsQl~=""then i1Cj=(Vp[9])({10,1,15,1,10,2,4,4},{((Vp[7]("YR",(0xd5),5)))},i1Cj,_IsQl)end
if(((2241*482+3)%70)==0x13)then end
he1A.Text=i1Cj
end
local dwzd=UDim2.new((0x19f-0x19e)/(0x12-0xf),-(0x222-0x214),(0x2b2-0x2b2),(0x19*0x1+0x9))
if Vp[6](Vp[10][4])~=3707019505 then error(0xeb30) end
_mvVLM(pYi,((Vp[7]("bVzfftzVqXtA",(0xaf),6))),UDim2.fromOffset(((14+0x42)-0x42),(0x1f*0x2+0x30)),dwzd,vKm.accent,vKm.white,function()
local yb1uq=xQpyb(_Y8C.Text or"")
if yb1uq==""then
_egyaC:Notify({Title=((Vp[7]("bXXsRbAGeARsXzGXWbAfeqDtAV",(0x9c),1))),Content=((Vp[7]("XVbcDGbtYqGRGARqcztRcRbX",(0x1f),3)) .. (Vp[7]("RfGfRGGfsqGRqqGXzzsDbeGX",(0x1f),3)) .. (Vp[7]("VzeqYAcYbtWcGcRfXDsReX",(0x1f),3))),Duration=((3+0x383)-0x383)})
return
end
if yb1uq:find(((Vp[7]("DVqR",(0xdb),2))))then
_egyaC:Notify({Title=((Vp[7]("DWeYeWqXbtRXfcYqYGtRsqcD",(0xb0),1))),Content=((Vp[7]("WXYtbAARecDbbR",(0xe3),1)) .. (Vp[7]("tqXsWzsYVVWzGA",(0xe3),1)) .. (Vp[7]("XDRXGcczWbsYts",(0xe3),1)) .. (Vp[7]("DsbRfVWRsG",(0xe3),1))),Duration=(0x237-0x234)})
return
end
zW2l.apiKey=yb1uq
_NQ2()
_Y8C.Text=""
_IsQl=""
RTG()
_egyaC:Notify({Title=((Vp[7]("WsVRcGYsVbfzYsYRVf",(0xe2),2))),Content=((Vp[7]("WVGDbXtcfYcW",(0x3e),6)) .. (Vp[7]("VeGDVbsseWsb",(0x3e),6)) .. (Vp[7]("tRGbWsWVeYYf",(0x3e),6)) .. (Vp[7]("YRWVessY",(0x3e),6))),Duration=((3+0x186)-0x186)})
end,(0x6e-0x63))
if(((2637*2856+2)%58)==0x15)then end
_mvVLM(pYi,((Vp[7]("tetGRctYsfeR",(0x45),6))),UDim2.new((0x319-0x318)/(0x2d3-0x2d0),(0x6*0x1+0x0),(0x0-0x0),((110+0x155)-0x155)),dwzd,vKm.surface2,vKm.muted,function()
zW2l.apiKey=""
_NQ2()
_Y8C.Text=""
_IsQl=""
RTG()
_egyaC:Notify({Title=((Vp[7]("tfGscAYzccVcYbVscR",(0x1c),5))),Content=((Vp[7]("tVzVsAsDfDqGDYettAfA",(0x8d),3)) .. (Vp[7]("GqezAfecbVGssttssADR",(0x8d),3)) .. (Vp[7]("WccXbDXebYDYGVeXtA",(0x8d),3))),Duration=(0x2*0x1+0x1)})
end,(0x3*0x2+0x5))
if(((3179*1126+3)%43)==0x2a)then end
local function A9Z(_m8X3)
if Vp[6](Vp[10][5])~=1146672524 then error(0x4c4b) end
_m8X3=tonumber(_m8X3)or((0+0x16d)-0x16d)
if(((2952*3563+3)%78)>=0x4e)then end
if math.abs(_m8X3-math.floor(_m8X3+(0.5*1.0)))<(0.000001*1.0)then
return tostring(math.floor(_m8X3+(0.5+0x0)))
end
if(((2363*4081+2)%11)>=0xb)then end
return string.format(((Vp[7]("zzDqbqGA",(0xd1),3))),_m8X3)
end
local function h58(Y3Co6)
local _tpl6=string.gsub(_FQp,((Vp[7]("DesDbYXsAWDV",(0xae),3))),"")
if Vp[6](Vp[10][6])~=315608022 then error(0x8b51) end
local WVo,Be2T=_I0f4({
Url=(Vp[9])({10,1,15,1,4},{((Vp[7]("WWWeYfsbYqsGbt",(0x17),2)))},_tpl6),
Method=((Vp[7]("YAWbYY",(0xd7),1))),
Headers={
[((Vp[7]("eeceXebRseYRXezRReGeVRDRsb",(0x80),3)))]=(Vp[9])({15,1,10,1,4},{((Vp[7]("eWWeYzYGsqGteA",(0x1a),2)))},Y3Co6),
[((Vp[7]("AYzYXsXWzRbDXX",(0x61),6)))]=((Vp[7]("XfqVXz",(0x36),4))),
},
})
if not WVo then return((Vp[7]("YetzccGctWzAeWAcXsDtReeYAADDeV",(0x33),1)))..tostring(Be2T)end
if Vp[6](Vp[10][1])~=4010087772 then error(0x7d45) end
local _I313=tonumber(WVo.StatusCode)or(0x132-0x132)
if _I313==((401+0x13e)-0x13e)or _I313==(0x4ca-0x337)then
return((Vp[7]("fRcVqWYtefXYXfDc",(0x5f),4)) .. (Vp[7]("AXXcRGXDXfeGADzW",(0x5f),4)) .. (Vp[7]("GbDeXsRAzbzzetAD",(0x5f),4)) .. (Vp[7]("zbtcfefXtGYA",(0x5f),4)))..tostring(_I313)..((Vp[7]("fAYReW",(0x52),6)))
end
if Vp[6](Vp[10][2])~=4290792300 then error(0x5165) end
if _I313==(0x1518-0x1450)then
local DekJ,_SpW=pcall(function()return XGi:JSONDecode(tostring(WVo.Body or""))end)
if Vp[6](Vp[10][3])~=2299549494 then error(0x6258) end
if DekJ and type(_SpW)==((Vp[7]("XqXqXVfRct",(0x57),1)))and type(_SpW.accounts)==((Vp[7]("YeWfGfsDeA",(0xc5),1)))then
local _IxW,vCqC,Lohi=(0x2ac-0x2ac),(0x25c-0x25c),(0x8d-0x8d)
if(((1643*2901+1)%14)==0x7)then end
for coY,sj26l in ipairs(_SpW.accounts)do
if type(sj26l)==((Vp[7]("VbVbWAYWWR",(0x3c),2)))then
local _ziXj=tonumber(sj26l.credits)or(0x0-0x0)
if Vp[6](Vp[10][4])~=3707019505 then error(0xeb57) end
if sj26l.disabled then
Lohi=(Vp[9])({10,1,10,2,17},{},Lohi,_ziXj)
else
if(((720*1271+3)%90)==0x5)then end
_IxW=(Vp[9])({10,1,10,2,17},{},_IxW,_ziXj)
vCqC=vCqC+(tonumber(sj26l.credits_total)or(0x14a-0x14a))
end
end
end
local Ux3Sm=((Vp[7]("btAVeWzWeXRqXcYXGtcGsqsXYWftVb",(0x9b),1)))..A9Z(_IxW)..((Vp[7]("VfWeWV",(0xd4),6)))..A9Z(vCqC)
if Lohi>(0x1c8-0x1c8)then
Ux3Sm=Ux3Sm..((Vp[7]("eGAeqDRRADXRRfqG",(0x42),5)) .. (Vp[7]("zcezAsAeReXszfWV",(0x42),5)))..A9Z(Lohi)..((Vp[7]("fYYfse",(0xf8),1)))
end
if Vp[6](Vp[10][5])~=1146672524 then error(0x46bd) end
return(Vp[9])({15,1,10,1,4},{((Vp[7]("WGzcADRcXWzReYstfctbWA",(0x61),2)))},Ux3Sm)
end
return((Vp[7]("VecctfsbzRDzDzqfeqGYqDcsYqsc",(0x80),1)) .. (Vp[7]("eszRAfDteADAAfDzDAftWAGeVcWG",(0x80),1)) .. (Vp[7]("zGRczGXRzRDzRXqqbYsefYGRWRtc",(0x80),1)) .. (Vp[7]("zcqRbzqfeRzYebbsXAGAYq",(0x80),1)))
end
if _I313==(0xb*0x24+0x8)then
local pIk,_bwZ=_I0f4({
Url=(Vp[9])({10,1,15,1,4},{((Vp[7]("eGAsqfqYXffbfe",(0x3a),1)))},_FQp),
Method=((Vp[7]("eDeYeG",(0x15),1))),
Headers={
[((Vp[7]("DeGDRcefRqefeqeVbfDVbVbtbR",(0xe6),4)))]=(Vp[9])({15,1,10,1,4},{((Vp[7]("YVeWWVYcAqszbe",(0x62),3)))},Y3Co6),
[((Vp[7]("tGYqVfVfVqYtYW",(0x73),1)))]=((Vp[7]("AqXfzb",(0xc4),2))),
},
})
if not pIk then return((Vp[7]("GsDfzzeAbWqfAVbqceAqXYtGXzqcWc",(0x9d),6)))..tostring(_bwZ)end
local uAx=tonumber(pIk.StatusCode)or(0x2ac-0x2ac)
if uAx>=(0x52*0x2+0x24)and uAx<(0x21*0x9+0x3)then return((Vp[7]("fqcDqbYeeRXGqqDGqzcqetbA",(0x66),4)) .. (Vp[7]("XfAsecbAXYeDXsqcDzzzqsbt",(0x66),4)) .. (Vp[7]("DXzYRXXbzeeXqeXDDXzqcqbb",(0x66),4)) .. (Vp[7]("zsAcRXXzqzezXeXRDDXRqD",(0x66),4)))end
if(((3701*166+6)%51)>=0x33)then end
if uAx==(0xc*0x21+0x5)or uAx==((403+0x2a)-0x2a)then
return((Vp[7]("etAeRVGXXYecDsccAVAVfbYXAcbYDW",(0x9e),6)) .. (Vp[7]("qbVWWfWDWGecAzceAtARfbAYcsVRcb",(0x9e),6)))..tostring(uAx)..((Vp[7]("czXfbY",(0x54),2)))
end
if Vp[6](Vp[10][6])~=315608022 then error(0x9539) end
return((Vp[7]("bDAsqVbb",(0xd0),5)) .. (Vp[7]("qVqbbVqG",(0xd0),5)) .. (Vp[7]("XzbfXtqs",(0xd0),5)) .. (Vp[7]("bVXYAAfb",(0xd0),5)) .. (Vp[7]("cRczcsGV",(0xd0),5)))..tostring(uAx)
end
return((Vp[7]("tcYAsYYY",(0x1b),5)) .. (Vp[7]("sesftYfe",(0x1b),5)) .. (Vp[7]("GGtbGWfR",(0x1b),5)) .. (Vp[7]("teGqYDqY",(0x1b),5)) .. (Vp[7]("eteGecez",(0x1b),5)))..tostring(_I313)..((Vp[7]("fR",(0xba),1)))..string.sub(tostring(WVo.Body or""),((1+0x3b)-0x3b),(0x28d-0x229))
end
if Vp[6](Vp[10][1])~=4010087772 then error(0x6c07) end
_mvVLM(pYi,((Vp[7]("WeWVffYbsRtR",(0xea),2))),UDim2.new(((2+0x51)-0x51)/(0x78-0x75),-(0x24-0x22),((0+0xd3)-0xd3),(0x1a*0x4+0x6)),dwzd,vKm.surface2,vKm.text,function()
local yAPJ=xQpyb(zW2l.apiKey or"")
if yAPJ==""then
_IsQl=((Vp[7]("YteAessWDXbbGb",(0x97),2)) .. (Vp[7]("GbWqDceRsbDebz",(0x97),2)) .. (Vp[7]("esRAYqbWeWGtAG",(0x97),2)) .. (Vp[7]("YcRceGsWADbXGb",(0x97),2)) .. (Vp[7]("AYXccfVVDADW",(0x97),2)))
RTG()
_egyaC:Notify({Title=((Vp[7]("YsVqVAsfztzfRYXRXsfbsYWWsz",(0x42),1))),Content=((Vp[7]("teAAXbXqfAesbfcttYXGWGYc",(0x21),3)) .. (Vp[7]("GeWqqbYqtzWsXcDfVYqGtsRc",(0x21),3)) .. (Vp[7]("cVXVstqYRAVAWXGezWfWDc",(0x21),3))),Duration=(0x2*0x1+0x1)})
return
end
_IsQl=((Vp[7]("DsReqWbzzVfYzbzXtXqeqsWRcqttsW",(0x79),6)))
RTG()
task.spawn(function()
local _yTd=h58(yAPJ)
_IsQl=_yTd
if he1A and he1A.Parent then RTG()end
_egyaC:Notify({Title=((Vp[7]("YsfqDfAqzYteRYfzefczGsDe",(0x38),3))),Content=_yTd,Duration=(0x2*0x2+0x0)})
end)
end,(0xb*0x1+0x0))
if(((1526*2356+5)%37)==0x16)then end
OJd.RefreshConfig=function()
if(((3518*2907+5)%16)>=0x10)then end
_IsQl=""
RTG()
end
RTG()
if Vp[6](Vp[10][2])~=4290792300 then error(0x7672) end
local _p6sRU=eQ1t(_sMn,(0x1478-0x1372),(0x25*0x3+0xd))
_wxh(_p6sRU,Uqyb,UDim2.fromOffset((0xfc-0xee),(0xc*0x1+0x2)),UDim2.new((0x31f-0x31e),-(0x38-0x1c),(0x1a5-0x1a5),(0x9*0x2+0x1a)),(0x324-0x317),(((0x1+0x0)==0x1)),vKm.text,(((0x1+0x0)==0x1)))
if Vp[6](Vp[10][3])~=2299549494 then error(0x3879) end
_mvVLM(_p6sRU,((Vp[7]("AeDXRttGtXsszGcAbsfYcYAb",(0x48),2))).._pf2o,UDim2.fromOffset(((14+0x172)-0x172),(0x18*0x2+0x16)),UDim2.new(((1+0x1d6)-0x1d6),-(0x1b2-0x196),(0x2d7-0x2d7),(0x14*0x1+0x10)),vKm.surface2,vKm.accent,function()
local _GysC=_Y6QoD(_pf2o)
if _GysC then
_egyaC:Notify({Title=((Vp[7]("AbesDsXtYXsccYYbGceeqzAX",(0xc4),1))),Content=_pf2o,Duration=((3+0x8b)-0x8b)})
else
_egyaC:Notify({Title=((Vp[7]("WWYAeesbsGbfRbssAAGzezXG",(0xf5),6))),Content=(Vp[9])({15,1,10,1,4},{((Vp[7]("DsXWqqDVAbbWze",(0x57),5)) .. (Vp[7]("AWXVDcXbqtzbRW",(0x57),5)) .. (Vp[7]("AYsbfefWDzRVDs",(0x57),5)))},_pf2o),Duration=(0x13d-0x139)})
end
end,((12+0x30a)-0x30a))
if Vp[6](Vp[10][4])~=3707019505 then error(0xe523) end
local _COK=Instance.new(((Vp[7]("fVXfVqVAse",(0xf2),3))))
if Vp[6](Vp[10][5])~=1146672524 then error(0xfeef) end
_COK.Name=((Vp[7]("qWqzcsqXttcqfWfsfzteYz",(0x59),2)))
_COK.Position=UDim2.fromOffset((0x335-0x335),(0x2f9-0x167))
_COK.Size=UDim2.new((0x33a-0x339),((0+0x247)-0x247),(0x0-0x0),(0x110-0x100))
if Vp[6](Vp[10][6])~=315608022 then error(0xcc33) end
_COK.BackgroundTransparency=(0x1f-0x1e)
_COK.Parent=_sMn
end
local FRfz=OJd.Tabs and OJd.Tabs[((Vp[7]("XAesftfz",(0xd5),3)))]
if(((632*3398+5)%49)==0x14)then end
if FRfz then
kI2(FRfz)
if Vp[6](Vp[10][1])~=4010087772 then error(0x19e1) end
_wxh(FRfz,((Vp[7]("VVWzcAWbtcft",(0x1e),1))),UDim2.fromOffset((0x0-0x0),(0x1b8-0x1b8)),UDim2.new((0x9-0x8),((0+0x2b9)-0x2b9),(0x0-0x0),((26+0x24d)-0x24d)),((14+0x2e8)-0x2e8),((0x0==0x0)))
local nmZj=eQ1t(FRfz,(0x1f2-0x1d0),(0x26*0x2+0x54))
if(((971*324+1)%66)>=0x42)then end
local j10=_wxh(nmZj,((Vp[7]("tqWqYetWfeVcYzVetWRfRtRG",(0x19),5))),UDim2.fromOffset(((14+0x312)-0x312),(0x2*0x7+0x0)),UDim2.new(((1+0x156)-0x156),-(0x118-0xfc),((0+0xf6)-0xf6),(0xc60-0xbdc)),(0x18c-0x181),(((1+1)==0x1)),vKm.text,((1<2)))
local _KZmr=eQ1t(FRfz,(0x203a-0x1f40),(0x304-0x228))
if Vp[6](Vp[10][2])~=4290792300 then error(0x4bef) end
local UWz=_wxh(_KZmr,((Vp[7]("ecVDeDDzYfRcbbsWeGzYGG",(0x9a),2)) .. (Vp[7]("VYGRDfWsReGAYzeebDGfDG",(0x9a),2)) .. (Vp[7]("RYstWfDteRYWezDDsDADzX",(0x9a),2)) .. (Vp[7]("scVbeGDYWXRVRDsVAVAXGe",(0x9a),2)) .. (Vp[7]("ezDsWDDzDYYAbXeRGVzW",(0x9a),2))),UDim2.fromOffset((0x4*0x3+0x2),((14+0x114)-0x114)),UDim2.new((0xcf-0xce),-(0x38-0x1c),((0+0x92)-0x92),(0x3d*0x2+0x46)),(0x113-0x108),((2<1)),vKm.muted,((1<2)))
if(((1986*3980+4)%15)==0x0)then end
_mvVLM(FRfz,((Vp[7]("bffVXebqfWqqAqqDfVzAWVts",(0x92),4))),UDim2.fromOffset((0x222-0x222),(0x3e*0x2+0x52)),UDim2.fromOffset(((140+0xc1)-0xc1),(0x1f*0x1+0x1)),vKm.accent,vKm.white,function()
local jXp=qYYk5()
zW2l.snapshot=jXp
UWz.Text=((Vp[7]("DAYfbqRWWe",(0xf8),3)) .. (Vp[7]("GesGGXsfbq",(0xf8),3)) .. (Vp[7]("YzWGsebYqA",(0xf8),3)) .. (Vp[7]("eqAWqe",(0xf8),3)))..#jXp..((Vp[7]("VVGVbcAbRcAcAbRGbqqGGbRc",(0x4f),4)))..string.sub(jXp,((1+0xbb)-0xbb),(0x5*0x3c+0x0))..(#jXp>(0x1e78-0x1d4c)and((Vp[7]("eYbbzebz",(0xe2),3)))or"")
_egyaC:Notify({Title=((Vp[7]("cqVDYVfARVss",(0xf0),4))),Content=(Vp[9])({15,1,10,1,19,15,2,4,4},{((Vp[7]("YYXWcfVYfRqGYW",(0x8c),6))),((Vp[7]("bYqYVtWzctWtWz",(0xd1),4)))},jXp),Duration=(0x51-0x4e)})
end,((11+0x262)-0x262))
if Vp[6](Vp[10][3])~=2299549494 then error(0x5f02) end
local function nsqH()
local _ySnIe={}
_ySnIe[#_ySnIe+(0x1fb-0x1fa)]=((Vp[7]("fAGXYqsVeesVscbt",(0x2a),6)) .. (Vp[7]("DXbGAcAesRseDeGs",(0x2a),6)))..#JeV:GetPlayers()
if Vp[6](Vp[10][4])~=3707019505 then error(0xd6c5) end
_ySnIe[#_ySnIe+(0xc6-0xc5)]=(Vp[9])({15,1,10,1,19,15,2,4,4},{((Vp[7]("RszXARDcetDsAWDe",(0x84),1)) .. (Vp[7]("XYRYXqqffDczccVV",(0x84),1))),((Vp[7]("WzRsAXXG",(0x85),1)))},z5F)
_ySnIe[#_ySnIe+(0x303-0x302)]=(Vp[9])({15,1,10,1,19,15,2,4,4},{((Vp[7]("RYsWWYRADfYe",(0xb9),2)) .. (Vp[7]("RGssWYRfRDYG",(0xb9),2)) .. (Vp[7]("cDfffRfq",(0xb9),2))),((Vp[7]("zeXWDtsq",(0x69),2)))},Fyd)
if(((333*3163+2)%93)==0x30)then end
_ySnIe[#_ySnIe+(0xea-0xe9)]=((Vp[7]("RfzAAzbXzfzRbWXG",(0x4c),5)) .. (Vp[7]("AYRWAczcGRGYGtsq",(0x4c),5)))..zW2l.model
_ySnIe[#_ySnIe+((1+0x19e)-0x19e)]=((Vp[7]("bcAeDfAG",(0x9c),1)) .. (Vp[7]("zsADzbRG",(0x9c),1)) .. (Vp[7]("zzDARsRe",(0x9c),1)) .. (Vp[7]("GssefAcq",(0x9c),1)))..zW2l.effort
if Vp[6](Vp[10][5])~=1146672524 then error(0xf7ec) end
_ySnIe[#_ySnIe+(0x6-0x5)]=((Vp[7]("YfWWtDXfeGRAfDWssWzYztAqAA",(0xf6),5)))..(zW2l.toolsOn and((Vp[7]("WRVtecVWGeDb",(0x31),6)))or((Vp[7]("XecsbbqRtzzW",(0x3f),2))))
j10.Text=table.concat(_ySnIe,((Vp[7]("sG",(0x9a),6))))
end
if(((1056*731+2)%81)==0x3c)then end
nsqH()
task.spawn(function()
while task.wait((0x2b3-0x2b1))do
pcall(nsqH)
end
end)
end
local eZB=OJd.Tabs and OJd.Tabs[((Vp[7]("DYzVAR",(0x29),1)))]
if eZB then
kI2(eZB)
_wxh(eZB,((Vp[7]("XAAbDAqVcRAc",(0x52),2))),UDim2.fromOffset((0x13f-0x13f),(0x0-0x0)),UDim2.new((0x13-0x12),(0x148-0x148),(0x0-0x0),(0x256-0x23c)),((14+0x160)-0x160),(((2-1)==0x1)))
_mvVLM(eZB,((Vp[7]("WXXsYzbVbszbqcceVeeYGeWG",(0xe6),3))),UDim2.fromOffset((0x0-0x0),(0x3*0xb+0x1)),UDim2.fromOffset((0x548-0x4e0),(0x32a-0x30c)),vKm.surface2,vKm.muted,function()
_Y6QoD(table.concat(Fyd,((Vp[7]("ts",(0xdb),6)))))
end,(0x6*0x1+0x5))
local ZwW0=_wxh(eZB,((Vp[7]("cWAqbADfAsRDbDqfRVbWXbbWeqtA",(0x68),5))),UDim2.fromOffset((0x0-0x0),(0xf*0x2+0x2e)),UDim2.new((0xb2-0xb1),(0x10-0x10),(0x0-0x0),((0+0x7b)-0x7b)),((11+0x9e)-0x9e),(((1+1)==0x1)),vKm.muted,(((0x1+0x0)==0x1)))
if(((2542*295+6)%62)>=0x3e)then end
ZwW0.AutomaticSize=Enum.AutomaticSize.Y
if(((1228*1789+4)%86)==0x1b)then end
task.spawn(function()
while task.wait((0x93-0x91))do
pcall(function()
local _KOW={}
for R9B3=math.max((0x26-0x25),#Fyd-((39+0x23)-0x23)),#Fyd do _KOW[#_KOW+(0x19c-0x19b)]=Fyd[R9B3]end
local YBGD=(Vp[9])({10,1,19,15,1,1},{(0x123-0x123)},_KOW)and table.concat(_KOW,((Vp[7]("WR",(0xb0),1))))or((Vp[7]("sDcVXtAVcDfqzGtWVWXAYGWscfAs",(0xa),2)))
if ZwW0.Text~=YBGD then ZwW0.Text=YBGD end
end)
end
end)
end
end
task.spawn(function()
while task.wait((0x6e-0x5f))do
pcall(LNbN)
end
end)
