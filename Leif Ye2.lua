--[[ This file is protected by ylw ]]
local _Ssk={}
_Ssk[1],_Ssk[2],_Ssk[3]=string.byte,string.char,table.concat
_Ssk[4]=(function()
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
_Ssk[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Ssk[1](s,i))%0x100000000 end
return h%0x100000000
end
_Ssk[5]={}
do local t="tDfYVsGqWAzecRXb" for i=1,#t do _Ssk[5][_Ssk[1](t,i)]=i-1 end end
_Ssk[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Ssk[2](_Ssk[4](_Ssk[5][_Ssk[1](s,i*2-1)]*16+_Ssk[5][_Ssk[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Ssk[2]((_Ssk[5][_Ssk[1](s,i*2-1)]*16+_Ssk[5][_Ssk[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Ssk[4](_Ssk[5][_Ssk[1](s,i*2-1)]*16+_Ssk[5][_Ssk[1](s,i*2)],(k*j)%256) o[j]=_Ssk[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Ssk[2]((_Ssk[5][_Ssk[1](s,i*2-1)]*16+_Ssk[5][_Ssk[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Ssk[2](_Ssk[4](_Ssk[5][_Ssk[1](s,i*2-1)]*16+_Ssk[5][_Ssk[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Ssk[5][_Ssk[1](s,i*2-1)]*16+_Ssk[5][_Ssk[1](s,i*2)] o[j]=_Ssk[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Ssk[3](o)
end
_Ssk[8]={((_Ssk[7]("eYqYGXzDqtYcAGstfzWqVDfq",(0x2f),4))),((_Ssk[7]("tARfztbbRzWqXDAcGRcYeAsfqYqbYs",(0x14),6))),((_Ssk[7]("qsAceXVbGVzqqtGDADVXfcqXVefbGA",(0x7b),2))),((_Ssk[7]("zRDctRRGtWffeWGbGX",(0x86),6))),((_Ssk[7]("RVcteYzqesWb",(0x9a),1))),((_Ssk[7]("cbWVfXYVYGcYebXbeqXWRRsczbeq",(0xdd),1))),((_Ssk[7]("tXtctetYXbbVbscD",(0x72),2))),((_Ssk[7]("ARcseWzq",(0xa6),4)) .. (_Ssk[7]("cYebeVzz",(0xa6),4)) .. (_Ssk[7]("zqebezez",(0xa6),4)) .. (_Ssk[7]("zseDeRez",(0xa6),4))),((_Ssk[7]("YGbbcRfctqeVtXcAAzbtXGqbztzcGf",(0x41),6))),((_Ssk[7]("fesfqVtsDzsRfGDqVqtVXfYVtDXsDb",(0x31),2))),((_Ssk[7]("szYqWtzbVzfqsfDXGA",(0x6c),3))),((_Ssk[7]("fYtRtetGtbDbDftVDRYetzXe",(0xaf),5))),((_Ssk[7]("qeGqYtqX",(0x7b),3)) .. (_Ssk[7]("qzDVRDfR",(0x7b),3)) .. (_Ssk[7]("DzesWDfR",(0x7b),3)) .. (_Ssk[7]("bzzsVtVR",(0x7b),3)) .. (_Ssk[7]("cefqVtsc",(0x7b),3))),((_Ssk[7]("DWYbfAYtfY",(0x29),4))),((_Ssk[7]("VfVDzXsRVeAe",(0xae),3))),((_Ssk[7]("GbsXGYqbqWqtGqsc",(0xe1),4))),((_Ssk[7]("eGeqzVzXqe",(0x2e),2))),((_Ssk[7]("YcXcXDbAReXsefzsecAWAf",(0x68),1))),((_Ssk[7]("sbVXsYGbGWGtsqVc",(0xf1),4))),((_Ssk[7]("cVAcADzXXbXRAARAtRqttfft",(0x16),1))),((_Ssk[7]("GVfVDbsffDXRVqtDReYWbfRW",(0x7e),4))),((_Ssk[7]("tDVtcfYGtztcAcfRbGttDGAt",(0xee),3))),((_Ssk[7]("eGbWbeeXXsXtWecDXbWVcWXt",(0x27),5))),((_Ssk[7]("DYbszetVRzAtRseWqWRYeqsA",(0x3a),6))),((_Ssk[7]("zXRXccesbRcceDbeRAWz",(0xa2),5)) .. (_Ssk[7]("XtRWzfXcReeXXXcDeWcV",(0xa2),5)) .. (_Ssk[7]("bczbRGXzeGbWcYeYXYXe",(0xa2),5))),((_Ssk[7]("tDcDecXbeXWzXVAXqWRsWbqs",(0xe1),4))),((_Ssk[7]("bAeAeVXqeGWfRcAGqtcRWqGR",(0xe9),4))),((_Ssk[7]("zXRWczAsRYYcqbtYYqsGGcVz",(0x3c),1))),((_Ssk[7]("tzteDt",(0x36),5))),((_Ssk[7]("cfAXAzszAWctVqDtAGtcWcVc",(0x32),3))),((_Ssk[7]("zAzfWbAq",(0xc7),4))),((_Ssk[7]("zeAzqXVzGWVXVAqzDXWWGWYX",(0x50),3))),((_Ssk[7]("stqttWVeYcXcVVffRVbYtRez",(0x97),6))),((_Ssk[7]("feYAXtDAfccGDqtzzeXWXGWc",(0x6d),6))),((_Ssk[7]("ezcXbfGeVcAs",(0x1b),3)) .. (_Ssk[7]("cAGRYfceRXGs",(0x1b),3)) .. (_Ssk[7]("VAcXtfcebRGs",(0x1b),3)) .. (_Ssk[7]("szWcYffeqcVs",(0x1b),3)) .. (_Ssk[7]("cAtbYfsWzbWs",(0x1b),3))),((_Ssk[7]("WYbeYqGetcDqsYVbGq",(0x59),1)) .. (_Ssk[7]("WYRRYGGWDfYtscGtGG",(0x59),1))),((_Ssk[7]("GfVAXfVRszYVXReVsGWzAGqW",(0xf6),3))),((_Ssk[7]("WYRGYeqsfftfsDGDsstWVzGW",(0x5e),1))),((_Ssk[7]("qqsAtbGWYXbVVzDfRRtctYeb",(0x9e),6))),((_Ssk[7]("fVGzGsfWqqsfYRqbsRYGVGqG",(0x60),5))),((_Ssk[7]("XDsWbfeXVztVVRRVcGXztsYW",(0xa6),3))),((_Ssk[7]("AGzVRXqsWbcAGYWeetqDGzAX",(0xb0),2))),((_Ssk[7]("bfAWeDReRebq",(0xa),1)) .. (_Ssk[7]("bbWYeqRGXccz",(0xa),1)) .. (_Ssk[7]("bXzVeWRqXzXD",(0xa),1))),((_Ssk[7]("sGbWtXVstAtcYAbYcR",(0x8c),4)) .. (_Ssk[7]("sqDDbqVGbqbYYGRcRW",(0x8c),4))),((_Ssk[7]("fGqDbGeXDcec",(0x22),3))),((_Ssk[7]("fWVbqDtfDqszbtfsVVRXRWfbbXXfDc",(0x2e),2))),((_Ssk[7]("DGRtXttqzAebbGezeRXWAAqWRezRqz",(0xcc),4))),((_Ssk[7]("RWzcqzRAeVGDWWWqVqqzWcfzVRsAtb",(0xee),6))),((_Ssk[7]("RVAtWfRAeWcVztbqcWzWcRRVebXscc",(0x98),5))),((_Ssk[7]("AcAeseWXztYXWeWYfsGVsctA",(0xe7),6))),((_Ssk[7]("qbDYfcsAGRGYttsGsWXAzAzA",(0x8a),1))),((_Ssk[7]("qssAAYVfssqbDAVfGGDsffsfDtXGVt",(0x51),2))),((_Ssk[7]("VYsGsVscVRefes",(0xb8),5))),((_Ssk[7]("XzXfWVcYeeGWAWWDVczAAsYf",(0x10),6)) .. (_Ssk[7]("cscVWVeqcAGqzeWXVXzYAsYf",(0x10),6))),((_Ssk[7]("bRDWGtefsDzeVWeVcfRYRXsR",(0xd3),3))),((_Ssk[7]("YtYWsebzXeVW",(0x58),2))),((_Ssk[7]("GWYDbbsXYAXGtRtcccbbDDzbRfRXAV",(0x73),6))),((_Ssk[7]("zfqGVVzYqXfesfsDDDVVsGbVDqfYRA",(0xb8),6))),((_Ssk[7]("zcGGqGARYbssWcstsYqXfbtXqDVYDt",(0x36),4))),((_Ssk[7]("bWDczfteGXts",(0x8b),3)) .. (_Ssk[7]("seeXqfqWRbXs",(0x8b),3)) .. (_Ssk[7]("fAsRqfYebXbs",(0x8b),3))),((_Ssk[7]("GcYGDqscDGfGVetstYYctfRc",(0x77),4))),((_Ssk[7]("seYDDYsADDsWfDqDVffGGGVAYtqcGG",(0x58),5))),((_Ssk[7]("WbXcbVcGcDYtYR",(0xb2),1))),((_Ssk[7]("AqWtVezWAVYD",(0xf),6)) .. (_Ssk[7]("AAWDVzqbAAfb",(0xf),6)) .. (_Ssk[7]("eYzeVRWcWVYD",(0xf),6)) .. (_Ssk[7]("zzWRVRzfAVYD",(0xf),6)) .. (_Ssk[7]("WXWRVRWtAfYt",(0xf),6))),((_Ssk[7]("sXscsesYYbVVVsDD",(0xc2),2))),((_Ssk[7]("WAztAtzYWzAfqDqb",(0xc2),4)) .. (_Ssk[7]("AXzeWXqAAqWAWtWV",(0xc2),4)) .. (_Ssk[7]("zRAszYAYAVWX",(0xc2),4))),((_Ssk[7]("zfVXsfAGVDYYDttWbGtVtf",(0x3f),4))),((_Ssk[7]("AzAYAGGcqG",(0xfb),5))),((_Ssk[7]("bWzVzWXcAqWAGGsXVcszsW",(0xe9),4))),((_Ssk[7]("YffzDGfYtVtWXs",(0x8e),2))),((_Ssk[7]("fqeRXVDqcYcVtezcRtbAcRzDfs",(0xba),4))),((_Ssk[7]("ARAYqAqbqeff",(0xfb),2))),((_Ssk[7]("tDVzbzXzYfzt",(0x3e),2)) .. (_Ssk[7]("XtRGeccfeXRs",(0x3e),2)) .. (_Ssk[7]("VRtYDfYeGczf",(0x3e),2)) .. (_Ssk[7]("stDfbXYWtGcc",(0x3e),2)) .. (_Ssk[7]("bDbA",(0x3e),2))),((_Ssk[7]("VcVffWfXfzXDRzRV",(0x9c),2))),((_Ssk[7]("qfGcqGGtsVWRWVqA",(0xa3),6))),((_Ssk[7]("eYzAzVXDRAcqRsRY",(0x7d),4))),((_Ssk[7]("RVcfcbYcGeVAsDYsYs",(0xd8),1))),((_Ssk[7]("sRsYYAYbYeVeqVAWVqsVWVVfDWqf",(0x83),2))),((_Ssk[7]("fXbbcbDceqRf",(0xb5),4)) .. (_Ssk[7]("fXcWXGDcXtcq",(0xb5),4)) .. (_Ssk[7]("fzbzcszAzDWb",(0xb5),4)) .. (_Ssk[7]("eeeAffccXfDG",(0xb5),4)) .. (_Ssk[7]("cRRt",(0xb5),4))),((_Ssk[7]("YbqDWefDGzGWtAfXVXXe",(0xcb),6)) .. (_Ssk[7]("zczGetAzWXGXYstDVffs",(0xcb),6))),((_Ssk[7]("qzDbsf",(0x52),1))),((_Ssk[7]("fWAtXXRcAGDeDsbzXVXcXVXcczezqs",(0x38),5)) .. (_Ssk[7]("RccDADcfXcGqttfRGRDfDWqftfDfqz",(0x38),5)) .. (_Ssk[7]("XAbfteDYDRbqbRGXDXYXqWDYDW",(0x38),5)))}
_Ssk[9]=function(gmS,_eFA,...)
local pbz={}
local _TA=0
local LGh={...}
local ge=1
while ge<=#gmS do
local Ln=gmS[ge]
if Ln==3 then ge=ge+1 _TA=_TA+1 pbz[_TA]=_eFA[gmS[ge]]
elseif Ln==4 then ge=ge+1 _TA=_TA+1 pbz[_TA]=LGh[gmS[ge]]
elseif Ln==16 then _TA=_TA-1 pbz[_TA]=pbz[_TA]+pbz[_TA+1]
elseif Ln==6 then _TA=_TA-1 pbz[_TA]=pbz[_TA]-pbz[_TA+1]
elseif Ln==8 then _TA=_TA-1 pbz[_TA]=pbz[_TA]*pbz[_TA+1]
elseif Ln==14 then _TA=_TA-1 pbz[_TA]=pbz[_TA]/pbz[_TA+1]
elseif Ln==7 then _TA=_TA-1 pbz[_TA]=pbz[_TA]%pbz[_TA+1]
elseif Ln==15 then _TA=_TA-1 pbz[_TA]=pbz[_TA]//pbz[_TA+1]
elseif Ln==17 then _TA=_TA-1 pbz[_TA]=pbz[_TA]^pbz[_TA+1]
elseif Ln==18 then _TA=_TA-1 pbz[_TA]=pbz[_TA]..pbz[_TA+1]
elseif Ln==12 then _TA=_TA-1 pbz[_TA]=pbz[_TA]==pbz[_TA+1]
elseif Ln==10 then _TA=_TA-1 pbz[_TA]=pbz[_TA]~=pbz[_TA+1]
elseif Ln==5 then _TA=_TA-1 pbz[_TA]=pbz[_TA]<pbz[_TA+1]
elseif Ln==19 then _TA=_TA-1 pbz[_TA]=pbz[_TA]<=pbz[_TA+1]
elseif Ln==9 then _TA=_TA-1 pbz[_TA]=pbz[_TA]>pbz[_TA+1]
elseif Ln==1 then _TA=_TA-1 pbz[_TA]=pbz[_TA]>=pbz[_TA+1]
elseif Ln==13 then pbz[_TA]=-pbz[_TA]
elseif Ln==11 then pbz[_TA]=not pbz[_TA]
elseif Ln==2 then pbz[_TA]=#pbz[_TA]
end
ge=ge+1
end
return pbz[_TA]
end
do
local ok3,b=pcall(function() return _Ssk[1]("A",1)==65 and _Ssk[2](66)=="B" and _Ssk[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2d52) end
end
_Ssk[10]={"d4372ae4b57ef4ff7ba","734db0a2df28cfdf52","a2240c29d028","01529f3713cb97b41","e7f5a5222f3fee","e259239962da"}
if _Ssk[6](_Ssk[10][1])~=1762878245 or _Ssk[6](_Ssk[10][2])~=2384769677 or _Ssk[6](_Ssk[10][3])~=284237867 or _Ssk[6](_Ssk[10][4])~=4153016209 or _Ssk[6](_Ssk[10][5])~=2645882924 or _Ssk[6](_Ssk[10][6])~=1823521767 then error(0x7359) end
local _joyU={
TargetName=nil,
TeamCheck=(((1+1)==0x1)),
MarkerColor=Color3.fromRGB((0x0-0x0),(0x1af-0xb0),(0x15f-0xfb)),
ViewMode=(_Ssk[8][1]),
ViewEnabled=((not(0x0==0x0))),
SavedView=nil,
UnlockZoom=((2<1)),
SavedZoom=nil,
AimMode=(_Ssk[8][2]),
AimEnabled=((0x0==0x1)),
AimContinuous=((0x0==0x1)),
AimRange=(0x9*0x2+0x20),
SelfMode=(_Ssk[8][3]),
SelfEnabled=(((0x1-0x1)==0x2)),
SelfContinuous=(((1+1)==0x1)),
SelfRange=(0x8*0x2+0x22),
}
if(((2614*458+4)%63)>=0x3f)then end
local _jtgVD=(_Ssk[8][4])
local function sJw4(_CNJZ)
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0x9b7f) end
if _CNJZ==LocalPlayer then
return _CNJZ.Name.._jtgVD
end
if(((3273*351+5)%22)==0xc)then end
return _CNJZ.Name
end
local function _i0Q(yc6)
if type(yc6)~=(_Ssk[8][5])then
return nil
end
return(yc6:gsub((_Ssk[8][6]),""))
end
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0xb3f6) end
local function yyGGC()
local _OmYL={}
for _Jb64,jV2wd in ipairs(Players:GetPlayers())do
table.insert(_OmYL,sJw4(jV2wd))
end
if(((1954*2842+3)%71)==0x3c)then end
table.sort(_OmYL,function(_vnlX,WMWg)
return string.lower(_vnlX)<string.lower(WMWg)
end)
return _OmYL
end
local function okfO(BSf)
if not BSf then
return nil
end
for I03,qA1Ks in ipairs(Players:GetPlayers())do
if qA1Ks.Name==BSf then
return qA1Ks
end
end
if(((2870*2322+3)%62)==0x2d)then end
return nil
end
local function SG7(_nd1)
local FhAs=LocalPlayer.Team
if(((285*2957+2)%35)>=0x23)then end
return(_Ssk[9])({4,1,3,1,10},{nil},FhAs)and _nd1~=LocalPlayer and _nd1.Team==FhAs
end
local function dENz(_nE6)
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0x9405) end
local XWdNU=_nE6 and _nE6.Character
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0xc09e) end
if not XWdNU then
return nil
end
local _Llweq=XWdNU:FindFirstChildOfClass((_Ssk[8][7]))
if not _Llweq or _Llweq.Health<=(0x21c-0x21c)then
return nil
end
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0xcccc) end
local _MLuKc=XWdNU:FindFirstChild((_Ssk[8][8]))
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0xdefa) end
if not _MLuKc then
_MLuKc=_Llweq.RootPart
end
return _MLuKc
end
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0x363c) end
local function LnD(ocJEx,uuY)
local bSGTo=dENz(LocalPlayer)
local XXAaS=Workspace.CurrentCamera
if not bSGTo or not XXAaS then
return nil
end
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0xf37a) end
local joVL=bSGTo.Position
local _fbK=XXAaS.CFrame.Position
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0x241d) end
local ovpG=XXAaS.CFrame.LookVector
local xckv=nil
local A2N=nil
for Tzkjd,GIfu in ipairs(Players:GetPlayers())do
if GIfu~=LocalPlayer and not(_joyU.TeamCheck and SG7(GIfu))then
local _pWY6=dENz(GIfu)
if _pWY6 then
local _eFdWh=(_pWY6.Position-joVL).Magnitude
if _eFdWh<=uuY then
local XDV
if ocJEx==(_Ssk[8][9])then
local zGVY=_pWY6.Position-_fbK
XDV=zGVY.Magnitude>(0.001*1.0)and ovpG:Dot(zGVY.Unit)or-(0x3c-0x3a)
elseif ocJEx==(_Ssk[8][10])then
XDV=(_Ssk[9])({4,1,13},{},_eFdWh)
else
XDV=_eFdWh
end
if not A2N or XDV>A2N then
A2N=XDV
xckv=GIfu
end
end
end
end
end
return xckv
end
if(((507*490+3)%89)==0x3f)then end
local function qFqS0(bJ6U,_SYCd0,_iy2)
if(((2362*1964+1)%85)>=0x55)then end
if bJ6U then
local sXBs=okfO(_joyU.TargetName)
if(((1271*1072+3)%69)==0x3a)then end
if not sXBs or sXBs==LocalPlayer then
return nil
end
if _joyU.TeamCheck and SG7(sXBs)then
return nil
end
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0x4f2a) end
if dENz(sXBs)then
return sXBs
end
return nil
end
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0xceb1) end
return LnD(_SYCd0,_iy2)
end
local _LFo=nil
local _XV3=nil
local _RUHjI=nil
local _VulX8=nil
local qzNG=nil
if(((625*1943+4)%16)==0x0)then end
local _J3SF6=nil
local rh6XO=(0x0-0x0)
local function w8dG()
if _LFo then
_LFo:Destroy()
end
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0x4b11) end
_LFo=nil
if(((1043*3636+6)%42)>=0x2a)then end
_XV3=nil
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0xb980) end
_RUHjI=nil
if(((1701*229+1)%86)==0x19)then end
_VulX8=nil
qzNG=nil
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0x90d6) end
_J3SF6=nil
rh6XO=((0+0x31f)-0x31f)
end
local function _raLs(YYB)
if qzNG then
qzNG.Color=YYB
end
if(((937*3589+2)%84)>=0x54)then end
if _J3SF6 then
_J3SF6.Color=YYB
end
if _RUHjI then
_RUHjI.BackgroundColor3=YYB
end
end
if(((678*953+4)%87)>=0x57)then end
local function Nnq()
if(((1433*502+5)%27)>=0x1b)then end
local GrQ=LocalPlayer:FindFirstChildOfClass((_Ssk[8][11]))
if(((3285*1343+4)%82)==0x12)then end
if not GrQ then
return nil
end
local _m5Q=Instance.new((_Ssk[8][12]))
if(((1639*765+1)%43)==0xd)then end
_m5Q.Name=(_Ssk[8][13])
_m5Q.Size=UDim2.fromOffset((0x3de-0x384),((90+0x193)-0x193))
_m5Q.AlwaysOnTop=(((0x1+0x0)==0x1))
_m5Q.LightInfluence=(0x2ef-0x2ef)
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0x23fd) end
_m5Q.MaxDistance=(0xd2*0x2+0x244)
_m5Q.StudsOffset=Vector3.new(((0+0x156)-0x156),(1.5*1.0),((0+0x17d)-0x17d))
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0x3a09) end
_m5Q.ClipsDescendants=((0x0==0x1))
if(((870*411+4)%34)==0x5)then end
local VNjiY=Instance.new((_Ssk[8][14]))
if(((3581*3761+1)%24)==0x13)then end
VNjiY.Name=(_Ssk[8][15])
VNjiY.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
if(((1144*1942+6)%17)>=0x11)then end
VNjiY.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
VNjiY.Size=UDim2.fromScale((0.6*1.0),(0.6*1.0))
VNjiY.BackgroundColor3=_joyU.MarkerColor
VNjiY.BackgroundTransparency=(0.85*1.0)
VNjiY.Rotation=(0x195-0x168)
VNjiY.Parent=_m5Q
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0xb3d2) end
local F2VJ=Instance.new((_Ssk[8][16]))
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0xcd94) end
F2VJ.Thickness=(0x289-0x286)
F2VJ.Color=_joyU.MarkerColor
F2VJ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0x51cd) end
F2VJ.Parent=VNjiY
if(((3135*2308+1)%56)>=0x38)then end
local _zr6j=Instance.new((_Ssk[8][17]))
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0xe071) end
_zr6j.Name=(_Ssk[8][18])
_zr6j.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0x2ff4) end
_zr6j.Position=UDim2.fromScale((0.5*1.0),(0.5+0x0))
_zr6j.Size=UDim2.fromScale((0.32*1.0),(0.32+0x0))
if(((2867*2059+3)%20)==0x2)then end
_zr6j.BackgroundTransparency=(0x99-0x98)
if(((3662*2002+3)%73)==0x48)then end
_zr6j.Rotation=(0x519-0x4ec)
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0xa8e4) end
_zr6j.Parent=_m5Q
if(((3364*1379+4)%41)>=0x29)then end
local lsYF=Instance.new((_Ssk[8][19]))
if(((594*160+4)%12)==0x7)then end
lsYF.Thickness=((2+0x373)-0x373)
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0x9bae) end
lsYF.Color=_joyU.MarkerColor
lsYF.Transparency=(0.25*1.0)
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0x1404) end
lsYF.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2614*757+6)%41)>=0x29)then end
lsYF.Parent=_zr6j
_m5Q.Parent=GrQ
if(((829*1829+1)%63)>=0x3f)then end
_LFo=_m5Q
if(((2669*3453+5)%77)==0x34)then end
_RUHjI=VNjiY
_VulX8=_zr6j
qzNG=F2VJ
if(((3575*2091+3)%25)>=0x19)then end
_J3SF6=lsYF
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0xf2b5) end
rh6XO=(0x116-0x116)
if(((806*2732+6)%19)==0xd)then end
return _m5Q
end
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0xe2ea) end
local function _Qr3J(_cIcd)
if not _cIcd then
w8dG()
if(((3057*2765+1)%53)>=0x35)then end
return
end
if _LFo and not _LFo.Parent then
w8dG()
end
local m9G=dENz(_cIcd)
if not m9G then
w8dG()
return
end
if(((295*1280+4)%94)>=0x5e)then end
if not _LFo then
Nnq()
end
if _LFo then
_LFo.Adornee=m9G
if(((78*326+5)%34)==0x14)then end
_XV3=_cIcd
end
end
local eY0={
[(_Ssk[8][20])]={mode=Enum.CameraMode.Classic,min=(0x2*0x2+0x4),max=(12.5+0x0),text=(_Ssk[8][21])},
[(_Ssk[8][22])]={mode=Enum.CameraMode.LockFirstPerson,min=(0.5*1.0),max=(0.5*1.0),text=(_Ssk[8][23])},
[(_Ssk[8][24])]={mode=Enum.CameraMode.Classic,min=(12.5*1.0),max=(12.5*1.0),text=(_Ssk[8][25])},
}
if(((499*744+1)%67)==0x3a)then end
local function zxtEj()
if not _joyU.UnlockZoom then
return
end
pcall(function()
LocalPlayer.CameraMinZoomDistance=(0.5*1.0)
LocalPlayer.CameraMaxZoomDistance=(0x40*0x2+0x110)
end)
end
if(((3052*419+5)%75)>=0x4b)then end
local function WBpZq()
if not _joyU.ViewEnabled then
return
end
local _UDQa4=eY0[_joyU.ViewMode]or eY0[(_Ssk[8][26])]
if(((2006*4087+2)%69)==0x1a)then end
local _awG=_UDQa4.min
local u2Np=_UDQa4.max
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0xf337) end
if _joyU.UnlockZoom and _joyU.ViewMode==(_Ssk[8][27])then
_awG=(0.5*1.0)
u2Np=((400+0x19a)-0x19a)
end
pcall(function()
LocalPlayer.CameraMaxZoomDistance=u2Np
LocalPlayer.CameraMinZoomDistance=_awG
LocalPlayer.CameraMode=_UDQa4.mode
local HLGV=Workspace.CurrentCamera
if HLGV then
HLGV.CameraType=Enum.CameraType.Custom
end
end)
end
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0xa268) end
local function Pav(mm7)
if mm7 then
if not _joyU.SavedView then
_joyU.SavedView={
mode=LocalPlayer.CameraMode,
min=LocalPlayer.CameraMinZoomDistance,
max=LocalPlayer.CameraMaxZoomDistance,
}
end
_joyU.ViewEnabled=(((0x1+0x0)==0x1))
if(((2189*849+2)%77)>=0x4d)then end
WBpZq()
else
_joyU.ViewEnabled=((not(0x0==0x0)))
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0xf303) end
if _joyU.UnlockZoom then
zxtEj()
elseif _joyU.SavedView then
pcall(function()
LocalPlayer.CameraMode=_joyU.SavedView.mode
LocalPlayer.CameraMaxZoomDistance=_joyU.SavedView.max
LocalPlayer.CameraMinZoomDistance=_joyU.SavedView.min
end)
if(((2761*2891+2)%79)>=0x4f)then end
_joyU.SavedView=nil
end
end
end
local function baegD(ON3rF)
_joyU.UnlockZoom=ON3rF
if(((2722*2234+2)%44)==0x2b)then end
if ON3rF then
if not _joyU.SavedZoom then
_joyU.SavedZoom={
min=LocalPlayer.CameraMinZoomDistance,
max=LocalPlayer.CameraMaxZoomDistance,
}
end
if _joyU.ViewEnabled then
WBpZq()
else
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0x86c6) end
zxtEj()
end
else
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0x3fea) end
if _joyU.ViewEnabled then
WBpZq()
elseif _joyU.SavedZoom then
pcall(function()
LocalPlayer.CameraMaxZoomDistance=_joyU.SavedZoom.max
LocalPlayer.CameraMinZoomDistance=_joyU.SavedZoom.min
end)
end
_joyU.SavedZoom=nil
end
end
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0x3bda) end
local cqkV=Window:Tab({
Title=(_Ssk[8][28]),
Icon=(_Ssk[8][29]),
})
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0xadbb) end
local zTjG=cqkV:Section({
Title=(_Ssk[8][30]),
Icon=(_Ssk[8][31]),
Opened=((0x0==0x0)),
})
local DYDu=zTjG:Dropdown({
Title=(_Ssk[8][32]),
Values=yyGGC(),
Value=nil,
SearchBarEnabled=((1<2)),
Callback=function(_rUoqx)
_joyU.TargetName=_i0Q(_rUoqx)
end,
})
zTjG:Colorpicker({
Title=(_Ssk[8][33]),
Default=Color3.fromRGB((0x2c0-0x2c0),(0x1e*0x8+0xf),(0x3e8-0x384)),
Callback=function(B4Atg)
_joyU.MarkerColor=B4Atg
_raLs(B4Atg)
end,
})
zTjG:Toggle({
Title=(_Ssk[8][34]),
Value=((not(0x0==0x0))),
Callback=function(OWx)
_joyU.TeamCheck=OWx
end,
})
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0x3112) end
zTjG:Toggle({
Title=(_Ssk[8][35]),
Value=((0x0==0x1)),
Callback=function(_M0H)
baegD(_M0H)
end,
})
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0xc69c) end
zTjG:Button({
Title=(_Ssk[8][36]),
Callback=function()
local _Nar=yyGGC()
if DYDu then
DYDu.Values=_Nar
DYDu:Refresh(_Nar)
end
if _joyU.TargetName and not okfO(_joyU.TargetName)then
_joyU.TargetName=nil
end
end,
})
local _VbFSZ=cqkV:Section({
Title=(_Ssk[8][37]),
Opened=(((0x1+0x0)==0x1)),
})
_VbFSZ:Dropdown({
Title=(_Ssk[8][38]),
Values={(_Ssk[8][39]),(_Ssk[8][40]),(_Ssk[8][41])},
Value=(_Ssk[8][42]),
Callback=function(akoUX)
_joyU.ViewMode=akoUX
if _joyU.ViewEnabled then
WBpZq()
end
end,
})
_VbFSZ:Toggle({
Title=(_Ssk[8][43]),
Value=(((1+1)==0x1)),
Callback=function(CA8t)
Pav(CA8t)
end,
})
if(((220*3161+4)%27)>=0x1b)then end
local _Jt4tE=cqkV:Section({
Title=(_Ssk[8][44]),
Opened=((1<2)),
})
_Jt4tE:Dropdown({
Title=(_Ssk[8][45]),
Values={(_Ssk[8][46]),(_Ssk[8][47]),(_Ssk[8][48])},
Value=(_Ssk[8][49]),
Callback=function(nBX)
_joyU.AimMode=nBX
end,
})
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0xff03) end
_Jt4tE:Toggle({
Title=(_Ssk[8][50]),
Value=((not(0x0==0x0))),
Callback=function(J0fw)
_joyU.AimEnabled=J0fw
end,
})
local HmDmU=_Jt4tE:Slider({
Title=(_Ssk[8][51]),
Step=(0x222-0x221),
Value={Min=(0x0-0x0),Max=(0x11e-0x56),Default=(0x113-0xe1)},
Callback=function(_tfh)
_joyU.AimRange=_tfh
end,
})
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0x212c) end
_Jt4tE:Input({
Title=(_Ssk[8][52]),
Value="",
Placeholder=(_Ssk[8][53]),
Callback=function(_CVsL)
local VIJ0=tonumber(_CVsL)
if not VIJ0 then
return
end
VIJ0=math.clamp(math.floor(VIJ0+(0.5+0x0)),(0x0-0x0),((200+0x204)-0x204))
_joyU.AimRange=VIJ0
if HmDmU then
HmDmU:Set(VIJ0)
end
end,
})
_Jt4tE:Toggle({
Title=(_Ssk[8][54]),
Value=(((1+1)==0x1)),
Callback=function(_N015)
_joyU.AimContinuous=_N015
end,
})
local BYo=cqkV:Section({
Title=(_Ssk[8][55]),
Opened=(((2-1)==0x1)),
})
if(((867*1121+3)%70)==0x3f)then end
BYo:Dropdown({
Title=(_Ssk[8][56]),
Values={(_Ssk[8][57]),(_Ssk[8][58])},
Value=(_Ssk[8][59]),
Callback=function(ztJSF)
_joyU.SelfMode=ztJSF
end,
})
if(((2257*1204+1)%22)>=0x16)then end
BYo:Toggle({
Title=(_Ssk[8][60]),
Value=(((1+1)==0x1)),
Callback=function(_UpLt)
_joyU.SelfEnabled=_UpLt
end,
})
local _RvW=BYo:Slider({
Title=(_Ssk[8][61]),
Step=(0xb-0xa),
Value={Min=((0+0x27c)-0x27c),Max=(0x1f40-0x1e78),Default=(0x47e-0x44c)},
Callback=function(n0B)
_joyU.SelfRange=n0B
end,
})
BYo:Input({
Title=(_Ssk[8][62]),
Value="",
Placeholder=(_Ssk[8][63]),
Callback=function(_hAYVL)
local IAFg=tonumber(_hAYVL)
if not IAFg then
return
end
IAFg=math.clamp(math.floor(IAFg+(0.5*1.0)),(0x0-0x0),(0x1838-0x1770))
_joyU.SelfRange=IAFg
if _RvW then
_RvW:Set(IAFg)
end
end,
})
BYo:Toggle({
Title=(_Ssk[8][64]),
Value=((not(0x0==0x0))),
Callback=function(_L1E)
_joyU.SelfContinuous=_L1E
end,
})
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0xe94b) end
local function gpO()
if(((1034*3112+1)%86)==0x38)then end
local _K7xK2=yyGGC()
if DYDu then
DYDu.Values=_K7xK2
if(((470*2344+6)%18)==0x2)then end
DYDu:Refresh(_K7xK2)
end
if _joyU.TargetName and not okfO(_joyU.TargetName)then
_joyU.TargetName=nil
end
end
Players.PlayerAdded:Connect(function()
task.defer(gpO)
end)
Players.PlayerRemoving:Connect(function()
task.defer(gpO)
end)
local MFF=((0x0==0x1))
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0x1ea9) end
local _D4Z=((0+0x2e0)-0x2e0)
local IndV=(0x1a7-0x1a7)
local function _p97(_XTKMS)
local _FEV=LocalPlayer.Character
local HXbq=_FEV and _FEV:FindFirstChildOfClass((_Ssk[8][65]))
if(((1014*2450+3)%61)==0x34)then end
if not HXbq then
return
end
if _XTKMS then
if HXbq.AutoRotate then
HXbq.AutoRotate=((not(0x0==0x0)))
if(((464*1164+6)%18)==0x1)then end
MFF=(((2-1)==0x1))
end
elseif MFF then
HXbq.AutoRotate=(((2-1)==0x1))
MFF=((not(0x0==0x0)))
end
end
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0xae24) end
local function _CRx(_sK30z)
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0x9f38) end
local BSN=Workspace.CurrentCamera
if(((1214*1348+6)%90)==0x2f)then end
if not BSN then
return
end
if(((3088*1359+5)%90)>=0x5a)then end
BSN.CFrame=CFrame.lookAt(BSN.CFrame.Position,_sK30z)
end
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0xdd85) end
local function _DqjNo(gcFKK)
local _sge=dENz(LocalPlayer)
if not _sge then
return
end
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0xaa5c) end
local OKd=Vector3.new(gcFKK.X,_sge.Position.Y,gcFKK.Z)
if(OKd-_sge.Position).Magnitude<(0.05*1.0)then
return
end
local V9sp8=CFrame.lookAt(_sge.Position,OKd)
if(((1842*1568+4)%80)>=0x50)then end
_sge.CFrame=_sge.CFrame:Lerp(V9sp8,(0.5*1.0))
end
if(((2658*1641+1)%52)>=0x34)then end
local function jYGPC(vOl)
if _joyU.ViewEnabled then
_D4Z=_D4Z+(vOl or(0x0-0x0))
if _D4Z>=(0.5+0x0)then
_D4Z=((0+0xd3)-0xd3)
WBpZq()
end
elseif _joyU.UnlockZoom then
IndV=IndV+(vOl or(0x24-0x24))
if IndV>=(0.5*1.0)then
IndV=(0xc2-0xc2)
if _Ssk[6](_Ssk[10][2])~=2384769677 then error(0xbbde) end
zxtEj()
end
end
local Z8O7M=nil
if _Ssk[6](_Ssk[10][3])~=284237867 then error(0x86d7) end
if _joyU.AimEnabled or _joyU.AimContinuous then
local tYCO=qFqS0(_joyU.AimContinuous,_joyU.AimMode,_joyU.AimRange)
local jvOh=dENz(tYCO)
if jvOh then
_CRx(jvOh.Position)
Z8O7M=tYCO
end
end
if _joyU.SelfEnabled or _joyU.SelfContinuous then
local HYt2=qFqS0(_joyU.SelfContinuous,_joyU.SelfMode,_joyU.SelfRange)
local _B3k4=dENz(HYt2)
if(((443*996+3)%22)==0x6)then end
if _B3k4 then
_p97((((0x1+0x0)==0x1)))
if(((1229*2683+5)%72)==0x18)then end
_DqjNo(_B3k4.Position)
if not Z8O7M then
Z8O7M=HYt2
end
else
if _Ssk[6](_Ssk[10][4])~=4153016209 then error(0x5efc) end
_p97(((0x0==0x1)))
end
else
_p97((((0x1-0x1)==0x2)))
end
_Qr3J(Z8O7M)
if _RUHjI then
rh6XO=(rh6XO+(vOl or(0x0-0x0))*(0x33a-0x2ae))%((360+0x11a)-0x11a)
if _Ssk[6](_Ssk[10][5])~=2645882924 then error(0x63bf) end
_RUHjI.Rotation=(_Ssk[9])({3,1,4,1,16},{(0xbf-0x92)},rh6XO)
if _VulX8 then
_VulX8.Rotation=(_Ssk[9])({3,1,4,1,3,2,8,6},{(0x573-0x546),(1.4*1.0)},rh6XO)
end
end
end
if _Ssk[6](_Ssk[10][6])~=1823521767 then error(0xd948) end
RunService:BindToRenderStep(
(_Ssk[8][66]),
Enum.RenderPriority.Camera.Value+(0x28f-0x28e),
jYGPC
)
local YwN=Window:Tab({
Title=(_Ssk[8][67]),
Icon=(_Ssk[8][68]),
})
local _zOE4=YwN:Section({Title=(_Ssk[8][69]),Opened=(((2-1)==0x1))})
local ELF=game:GetService((_Ssk[8][70]))
local function eHx(V4QR)
local _jJN=(_Ssk[8][71])..tostring(V4QR)..(_Ssk[8][72])
if(((2593*1244+5)%70)==0x4)then end
task.delay(((1+0xe4)-0xe4),function()
local _lt1DL=pcall(function()
ELF.LocalPlayer:Kick(_jJN)
end)
if not _lt1DL then
warn((_Ssk[8][73]))
end
end)
end
_zOE4:Button({
Title=(_Ssk[8][74]),
Callback=function()
eHx((0x15d-0xf9))
end,
})
_zOE4:Button({
Title=(_Ssk[8][75]),
Callback=function()
eHx((0x1068-0xfa0))
end,
})
_zOE4:Button({
Title=(_Ssk[8][76]),
Callback=function()
eHx((0xf3*0x2+0xe))
end,
})
_zOE4:Button({
Title=(_Ssk[8][77]),
Callback=function()
eHx(((1000+0xfa)-0xfa))
end,
})
local pcr8M=""
if _Ssk[6](_Ssk[10][1])~=1762878245 then error(0x1504) end
local loB2f=_zOE4:Input({
Title=(_Ssk[8][78]),
Value="",
Placeholder=(_Ssk[8][79]),
Callback=function(_LTj)
pcr8M=_LTj
end,
})
_zOE4:Button({
Title=(_Ssk[8][80]),
Callback=function()
local _RUvw=pcr8M
if loB2f and loB2f.Value~=nil then
_RUvw=loB2f.Value
end
local c3K=tonumber((tostring(_RUvw):gsub((_Ssk[8][81]),"")))
if not c3K or c3K<=(0x130-0x130)then
warn((_Ssk[8][82]))
return
end
eHx(math.floor(c3K))
end,
})
