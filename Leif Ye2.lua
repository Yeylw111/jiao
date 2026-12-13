--[[ This file is protected by ylw ]]
local Kf={}
Kf[1],Kf[2],Kf[3]=string.byte,string.char,table.concat
Kf[4]=(function()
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
Kf[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Kf[1](s,i))%0x100000000 end
return h%0x100000000
end
Kf[5]={}
do local t="VstqYecDzWRXfbGA" for i=1,#t do Kf[5][Kf[1](t,i)]=i-1 end end
Kf[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Kf[2](Kf[4](Kf[5][Kf[1](s,i*2-1)]*16+Kf[5][Kf[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Kf[2]((Kf[5][Kf[1](s,i*2-1)]*16+Kf[5][Kf[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Kf[4](Kf[5][Kf[1](s,i*2-1)]*16+Kf[5][Kf[1](s,i*2)],(k*j)%256) o[j]=Kf[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Kf[2]((Kf[5][Kf[1](s,i*2-1)]*16+Kf[5][Kf[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Kf[2](Kf[4](Kf[5][Kf[1](s,i*2-1)]*16+Kf[5][Kf[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Kf[5][Kf[1](s,i*2-1)]*16+Kf[5][Kf[1](s,i*2)] o[j]=Kf[2]((255-((e-(k+j*9)%256))%256)) end
end
return Kf[3](o)
end
Kf[8]={((Kf[7]("GGbRGGGbGeWRfGbeWbfqzsYtVWAqqqbqVttq",(0x68),4)) .. (Kf[7]("sXqGDVtGsceAVYsqeRttAXYYVcVWqtfbfXtY",(0x68),4)) .. (Kf[7]("sfqeDsteVXWRfsbebYffzsXeXfYsVWbYtzfY",(0x68),4)) .. (Kf[7]("tVDcYzsYcDsXVsecVDstYWGVAsqzGWAY",(0x68),4))),((Kf[7]("qAqDqXsGtbsWtf",(0x74),6))),((Kf[7]("XXXtXsXDRfWzDAWqWqcW",(0x10),2))),((Kf[7]("YRtfGtqXssfDsbGeXVbAbcWt",(0x71),6))),((Kf[7]("XecADARYYsqXWecRtWzDqzsDDRYfsW",(0x2d),4))),((Kf[7]("DeqGVfcXYcAqsRsWbWVfsGXfbAGXRs",(0x80),6))),((Kf[7]("qDVfbWXWGsXbbtfqec",(0xa),1))),((Kf[7]("YfYzYsqqqqtD",(0x22),4))),((Kf[7]("zbzXzVVeVYtXGWXAsWetYzYczzqq",(0x7),2))),((Kf[7]("bAVDARGWAsGbGtbz",(0x64),4))),((Kf[7]("sAtAqVVs",(0xaa),5)) .. (Kf[7]("qWqeqYVY",(0xaa),5)) .. (Kf[7]("VeqeqtsY",(0xaa),5)) .. (Kf[7]("VDqXtAsY",(0xaa),5))),((Kf[7]("bXWeRefRcDcsXXWVYARbeGqbRVDtqA",(0x7),4))),((Kf[7]("ReffGGDAWYbDRVWsfsDGefRGDXeAWW",(0xab),2))),((Kf[7]("RRfsXsfYRXXqzqRfWX",(0xa1),4))),((Kf[7]("bYfRbfbsRzXzzezqWRYfcbYf",(0x89),1))),((Kf[7]("sfWAbVYtYD",(0x42),3)) .. (Kf[7]("qbeGeVGsce",(0x42),3)) .. (Kf[7]("WGXGAVDtzc",(0x42),3)) .. (Kf[7]("cbeGDVRqeY",(0x42),3))),((Kf[7]("bVbsbsbVRA",(0x89),1))),((Kf[7]("ecDWDGcAcqDs",(0x81),5))),((Kf[7]("DYceezYfYseWeRYe",(0x92),6))),((Kf[7]("VAqGtGqAqV",(0xa3),5))),((Kf[7]("AAsAsRVfsYAVVWVzGAAXGW",(0x45),4))),((Kf[7]("tsstVeAWGGVcVDAt",(0x3f),6))),((Kf[7]("fRWcGXXVbWGDWqtAsqYRVztG",(0x20),1))),((Kf[7]("DbqDfzeDYtXAXtRzetbAfYDW",(0x7),3))),((Kf[7]("cqqbqtYAVVYeqRDzcRssRszs",(0x77),1))),((Kf[7]("cADbXDYGczRtqqcYzWYRYqDD",(0x89),2))),((Kf[7]("fDRWeAXzzGYYzWcftfzDcXVb",(0xee),6))),((Kf[7]("DbcVtVDXeAVs",(0xe2),6)) .. (Kf[7]("zecDsbDcYfVt",(0xe2),6)) .. (Kf[7]("DReDsbDYqDAX",(0xe2),6)) .. (Kf[7]("ebDqtVYsYbVq",(0xe2),6)) .. (Kf[7]("zGetscctYeVe",(0xe2),6))),((Kf[7]("XDAsfcWqqfszDcVfqGtbDeYb",(0x43),1))),((Kf[7]("cXDWXqYRcYWGqzcVzeYcqADq",(0x85),2))),((Kf[7]("qWeGXctYsRARGqDcGGeGqVWt",(0xec),3))),((Kf[7]("XqWcRs",(0xfe),6))),((Kf[7]("cGYWWbqWtWzXesYtDttAVbeA",(0x71),2))),((Kf[7]("DVDYebet",(0xbf),6))),((Kf[7]("WsWVeVzqWeqqDDeRsRcAcsAG",(0xdc),6))),((Kf[7]("RGDGbczqztfteRcfRRDXesWY",(0xa8),2))),((Kf[7]("sqtsfzVssYRGAAAtWqbVfGDY",(0x55),6))),((Kf[7]("tDDeDcqsYAeAVccR",(0xe6),5)) .. (Kf[7]("ccqDDXcGqfctYzVt",(0xe6),5)) .. (Kf[7]("eXcfqVDfDfqXescX",(0xe6),5)) .. (Kf[7]("tcYXYeqbeqcz",(0xe6),5))),((Kf[7]("cWzAXeYA",(0x2c),6)) .. (Kf[7]("fseAzbWG",(0x2c),6)) .. (Kf[7]("WWWzezzX",(0x2c),6)) .. (Kf[7]("cDRAXeYA",(0x2c),6)) .. (Kf[7]("WeWq",(0x2c),6))),((Kf[7]("zcqztYqRRtqssAbDRRAqczVD",(0x89),3))),((Kf[7]("fsztWsbezzWcbqWWfDRfGVbz",(0x93),5))),((Kf[7]("efsfsDYRsWGeqAAWbqqVGRbV",(0x86),4))),((Kf[7]("cRqfqADttssfDDVetqYVVfqf",(0x45),5))),((Kf[7]("fqRqfeXYAVAsWVttsYDDVXtX",(0x1d),1))),((Kf[7]("fssVctVczRAfcfAbXcXVqcVV",(0x7e),3))),((Kf[7]("VfGcqYfzAbsA",(0x33),2)) .. (Kf[7]("GAAbqDfGGztt",(0x33),2)) .. (Kf[7]("scADqzbsfstq",(0x33),2))),((Kf[7]("VtRYXRAs",(0xe0),4)) .. (Kf[7]("fWffAWXq",(0xe0),4)) .. (Kf[7]("RsAGXzWG",(0xe0),4)) .. (Kf[7]("VsXtRGAs",(0xe0),4)) .. (Kf[7]("RXRD",(0xe0),4))),((Kf[7]("bebbVVWAWVGb",(0xfd),2))),((Kf[7]("zXYeeeDRsDsscXYVAAebVGGbeVttGA",(0x57),4))),((Kf[7]("fYzbeXXRWeYtcWcztzeXcbVXtGqRAV",(0xcf),6))),((Kf[7]("fVzfWcbDXbWAbfWtzWRYbWfzRqAsfb",(0x92),5))),((Kf[7]("RtGGAVRXbcbtXtGebGzcAAGczsbqAG",(0xa1),5))),((Kf[7]("AGXWRAbRbffzzsAbtWczqYss",(0xb),1))),((Kf[7]("YfGGYzqbqtADcscsYtXYGeYs",(0xcf),3))),((Kf[7]("esebsqeYqsADYbsYGVtsVYfYAcsVRc",(0x86),6))),((Kf[7]("ztWAGsAWbYfqqV",(0xa5),1))),((Kf[7]("XXftGDDRDGbs",(0xe4),2)) .. (Kf[7]("WAWDGeWczGbs",(0xe4),2)) .. (Kf[7]("RzXeGezVDGbs",(0xe4),2)) .. (Kf[7]("fYXeGeRtzVbt",(0xe4),2))),((Kf[7]("sYVfRGGbGeWtfYRfDeRRfYeR",(0x3a),6))),((Kf[7]("tRDXAGXzszXG",(0x20),3))),((Kf[7]("cetWtDYGqzcRqeDqefssWzWsAcWYRW",(0x75),1))),((Kf[7]("bGWRzYRefXGsRGGVGDXtfXbRXebAAA",(0x1b),5))),((Kf[7]("cYqsWWcfDzWVtVDtXXRzWDXtRtVffb",(0xb3),3))),((Kf[7]("eDYecAtV",(0x5e),5)) .. (Kf[7]("VecWtqeY",(0x5e),5)) .. (Kf[7]("tttDeeeW",(0x5e),5)) .. (Kf[7]("ezYfcftb",(0x5e),5)) .. (Kf[7]("ssDY",(0x5e),5))),((Kf[7]("AYfVbYqqYtWWqbtADRsRAWfA",(0x41),3))),((Kf[7]("DqDRtcDWWqXGGVeXYcAWDtXGztVzqc",(0xb8),3))),((Kf[7]("bDYXWAqtDcsRzA",(0x8c),3))),((Kf[7]("cGVAAAcVtAsfetGfVRYq",(0x73),4)) .. (Kf[7]("YttGcYsesseYARAcYcGD",(0x73),4)) .. (Kf[7]("VAcztfsqeXAbsqYRVGss",(0x73),4))),((Kf[7]("zcsGRcAGAcDGtDXf",(0x38),3))),((Kf[7]("qWVVVGVXsV",(0x33),5)) .. (Kf[7]("sXqRVcsDVt",(0x33),5)) .. (Kf[7]("qctqsbsXsV",(0x33),5)) .. (Kf[7]("VDszVGVcsf",(0x33),5)) .. (Kf[7]("VcVt",(0x33),5))),((Kf[7]("qtbGGttcbsfqRVWzzcWYWt",(0xaf),4))),((Kf[7]("qYDRRqqzes",(0x67),3))),((Kf[7]("tXtetAsWVbGcbYDXXXXXcq",(0x41),6))),((Kf[7]("DVczeYcsYtYctq",(0xcc),2))),((Kf[7]("fqYeefcfbcfVtbbDAVYReestGX",(0x85),3))),((Kf[7]("DRfDXARbXXXW",(0xa1),4))),((Kf[7]("XGVGDfYGszcb",(0xf1),5)) .. (Kf[7]("DeWRzYzfzYzf",(0xf1),5)) .. (Kf[7]("XzfzVqeceqss",(0xf1),5)) .. (Kf[7]("ctetVGYRYVsf",(0xf1),5)) .. (Kf[7]("esYb",(0xf1),5))),((Kf[7]("AVAGGXWRWRcVDRcY",(0xb4),1))),((Kf[7]("cDcVeXWzWVDGzfzR",(0xc6),4))),((Kf[7]("ecYVYbAzAzfcfYfc",(0x56),1))),((Kf[7]("YqqbqzqqDVczeccYct",(0xe9),4))),((Kf[7]("YsqscWqeDqDVsqXbWzcfYYeRqVtR",(0x9c),1))),((Kf[7]("XfbAAbWGVbqVYR",(0x47),1)) .. (Kf[7]("bqfXzXbestDssX",(0x47),1)) .. (Kf[7]("bbsqVssWAbGbYY",(0x47),1)) .. (Kf[7]("fsbszDAfVD",(0x47),1))),((Kf[7]("GVtAARfRsb",(0x2e),2)) .. (Kf[7]("qcAYfRtYfX",(0x2e),2)) .. (Kf[7]("bRVqtDbcGq",(0x2e),2)) .. (Kf[7]("fWXAReRXRD",(0x2e),2))),((Kf[7]("zYbDzf",(0x4f),5))),((Kf[7]("XGYYAVAYqzGqbeXtRRWzRcRYzYYtVe",(0x98),4)) .. (Kf[7]("stseYsstGttAfRGetsbtXRstXfRRVY",(0x98),4)) .. (Kf[7]("AbGtfXfqXsXAXbtcbVGcsRXqXc",(0x98),4))),((Kf[7]("szbGqeGXARtqXbGcVRXWfcAcXYzRGY",(0xf5),2))),((Kf[7]("qztWVtVc",(0x40),1))),((Kf[7]("VAAVqtDRXAWccYDXzRVscctGAGYVWt",(0x1c),3))),((Kf[7]("scXVfGVYfzRAAY",(0xcd),4)) .. (Kf[7]("GDXtVfbDXfARWD",(0xcd),4)) .. (Kf[7]("GzVGRRRYAAfqfW",(0xcd),4))),((Kf[7]("qzVXetGcVYqAAefGtDfGAtseXtRcVsRRfWGXRYWsbq",(0xe7),2)) .. (Kf[7]("RzRsWRscAtqGbcbWtWAeXXstfzbDVVWeRYGRXcWWbe",(0xe7),2))),((Kf[7]("qXRGbVbDRXWGts",(0x64),3))),((Kf[7]("ARVcsYVXbYAfVV",(0x55),4))),((Kf[7]("sAGRfAVbRRbz",(0xc4),4))),((Kf[7]("YGGfRcGVbDWV",(0xfe),3)) .. (Kf[7]("GAXAzcWtAezV",(0xfe),3)) .. (Kf[7]("DbWzzAqfcXAf",(0xfe),3)) .. (Kf[7]("DfzzAttsXtVY",(0xfe),3)) .. (Kf[7]("DqDtztDe",(0xfe),3))),((Kf[7]("VWbYXWADWYftGzRtRRbfRqzA",(0xda),4))),((Kf[7]("qeqetYtVeqstVtVtGRGRGD",(0x42),6)))}
Kf[9]=function(_uZ,kDs,...)
local _UR={}
local _JF=0
local Ul={...}
local _nF=1
while _nF<=#_uZ do
local _FE=_uZ[_nF]
if _FE==13 then _nF=_nF+1 _JF=_JF+1 _UR[_JF]=kDs[_uZ[_nF]]
elseif _FE==4 then _nF=_nF+1 _JF=_JF+1 _UR[_JF]=Ul[_uZ[_nF]]
elseif _FE==6 then _JF=_JF-1 _UR[_JF]=_UR[_JF]+_UR[_JF+1]
elseif _FE==18 then _JF=_JF-1 _UR[_JF]=_UR[_JF]-_UR[_JF+1]
elseif _FE==7 then _JF=_JF-1 _UR[_JF]=_UR[_JF]*_UR[_JF+1]
elseif _FE==17 then _JF=_JF-1 _UR[_JF]=_UR[_JF]/_UR[_JF+1]
elseif _FE==14 then _JF=_JF-1 _UR[_JF]=_UR[_JF]%_UR[_JF+1]
elseif _FE==11 then _JF=_JF-1 _UR[_JF]=_UR[_JF]//_UR[_JF+1]
elseif _FE==9 then _JF=_JF-1 _UR[_JF]=_UR[_JF]^_UR[_JF+1]
elseif _FE==5 then _JF=_JF-1 _UR[_JF]=_UR[_JF].._UR[_JF+1]
elseif _FE==10 then _JF=_JF-1 _UR[_JF]=_UR[_JF]==_UR[_JF+1]
elseif _FE==19 then _JF=_JF-1 _UR[_JF]=_UR[_JF]~=_UR[_JF+1]
elseif _FE==8 then _JF=_JF-1 _UR[_JF]=_UR[_JF]<_UR[_JF+1]
elseif _FE==12 then _JF=_JF-1 _UR[_JF]=_UR[_JF]<=_UR[_JF+1]
elseif _FE==2 then _JF=_JF-1 _UR[_JF]=_UR[_JF]>_UR[_JF+1]
elseif _FE==15 then _JF=_JF-1 _UR[_JF]=_UR[_JF]>=_UR[_JF+1]
elseif _FE==1 then _UR[_JF]=-_UR[_JF]
elseif _FE==16 then _UR[_JF]=not _UR[_JF]
elseif _FE==3 then _UR[_JF]=#_UR[_JF]
end
_nF=_nF+1
end
return _UR[_JF]
end
do
local ok3,b=pcall(function() return Kf[1]("A",1)==65 and Kf[2](66)=="B" and Kf[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf5dd) end
end
Kf[10]={"b9cb0bffee1a99bde","415d00d5ed296954","26e3249cf827490a60533fcc1","b4c6953c3024","21a4bd9051def4fa"}
if Kf[6](Kf[10][1])~=1964768347 or Kf[6](Kf[10][2])~=3347707033 or Kf[6](Kf[10][3])~=191398695 or Kf[6](Kf[10][4])~=3427363232 or Kf[6](Kf[10][5])~=223149477 then error(0x722c) end
local GzQfQ=((getgenv and getgenv())or _G).LeifYe
if Kf[6](Kf[10][1])~=1964768347 then error(0xf1b2) end
if not GzQfQ or not GzQfQ.Window then
warn((Kf[8][1]))
return
end
local wHi=GzQfQ.Window
if(((499*146+5)%18)==0xe)then end
local uwgK5=GzQfQ.Players or game:GetService((Kf[8][2]))
if Kf[6](Kf[10][2])~=3347707033 then error(0x4ab4) end
local gW3=GzQfQ.LocalPlayer or uwgK5.LocalPlayer
if Kf[6](Kf[10][3])~=191398695 then error(0x7894) end
local ZLun=GzQfQ.RunService or game:GetService((Kf[8][3]))
if Kf[6](Kf[10][4])~=3427363232 then error(0x627f) end
local wf0={
TargetName=nil,
TeamCheck=(((0x1-0x1)==0x2)),
MarkerColor=Color3.fromRGB((0x367-0x367),(0x18e7-0x17e8),((100+0x21f)-0x21f)),
ViewMode=(Kf[8][4]),
ViewEnabled=((0x0==0x1)),
SavedView=nil,
UnlockZoom=(((0x1-0x1)==0x2)),
SavedZoom=nil,
AimMode=(Kf[8][5]),
AimEnabled=((0x0==0x1)),
AimContinuous=((0x0==0x1)),
AimRange=(0x10*0x2+0x12),
SelfMode=(Kf[8][6]),
SelfEnabled=((not(0x0==0x0))),
SelfContinuous=((0x0==0x1)),
SelfRange=(0xa*0x2+0x1e),
}
local lUi=(Kf[8][7])
local function _L5Q(_ojy)
if Kf[6](Kf[10][5])~=223149477 then error(0x1693) end
if _ojy==gW3 then
return _ojy.Name..lUi
end
if(((3623*354+5)%12)>=0xc)then end
return _ojy.Name
end
local function DiVv9(gtJjZ)
if type(gtJjZ)~=(Kf[8][8])then
return nil
end
return(gtJjZ:gsub((Kf[8][9]),""))
end
if(((2036*3720+5)%94)>=0x5e)then end
local function Qvi()
local OUdEe={}
if(((1851*1281+4)%70)==0x3b)then end
for _KtH,_j6C in ipairs(uwgK5:GetPlayers())do
table.insert(OUdEe,_L5Q(_j6C))
end
table.sort(OUdEe,function(_pwlk7,_f8jMv)
return string.lower(_pwlk7)<string.lower(_f8jMv)
end)
return OUdEe
end
local function Q8h(_nVW0)
if Kf[6](Kf[10][1])~=1964768347 then error(0xbe5e) end
if not _nVW0 then
return nil
end
for YAk,GsZS3 in ipairs(uwgK5:GetPlayers())do
if GsZS3.Name==_nVW0 then
return GsZS3
end
end
if(((2359*356+4)%66)==0x2a)then end
return nil
end
if(((3615*3782+6)%85)==0x20)then end
local function COO(_BvI)
if(((668*3730+2)%42)>=0x2a)then end
local BGJhh=gW3.Team
return(Kf[9])({4,1,13,1,19},{nil},BGJhh)and _BvI~=gW3 and _BvI.Team==BGJhh
end
local function wsJeT(Jjm)
local _nJn5=Jjm and Jjm.Character
if(((2726*3743+6)%96)==0x2b)then end
if not _nJn5 then
return nil
end
local _HD5C=_nJn5:FindFirstChildOfClass((Kf[8][10]))
if not _HD5C or _HD5C.Health<=(0x6d-0x6d)then
return nil
end
if Kf[6](Kf[10][2])~=3347707033 then error(0xa503) end
local _bL5n=_nJn5:FindFirstChild((Kf[8][11]))
if Kf[6](Kf[10][3])~=191398695 then error(0xce04) end
if not _bL5n then
_bL5n=_HD5C.RootPart
end
return _bL5n
end
if Kf[6](Kf[10][4])~=3427363232 then error(0x1d40) end
local function _S2eK(Hm3jx,_qLsVM)
if(((3996*625+2)%40)==0x10)then end
local Q2jKo=wsJeT(gW3)
local lRPHJ=Workspace.CurrentCamera
if(((152*239+6)%49)==0x1e)then end
if not Q2jKo or not lRPHJ then
return nil
end
if Kf[6](Kf[10][5])~=223149477 then error(0x156a) end
local jls=Q2jKo.Position
if(((2602*440+3)%56)==0x2e)then end
local j5y=lRPHJ.CFrame.Position
local _zLn3i=lRPHJ.CFrame.LookVector
local _Q80=nil
if(((2697*1955+5)%85)>=0x55)then end
local OZz=nil
if Kf[6](Kf[10][1])~=1964768347 then error(0x4ccc) end
for _o4W,_lPW in ipairs(uwgK5:GetPlayers())do
if _lPW~=gW3 and not(wf0.TeamCheck and COO(_lPW))then
local _ZkIOX=wsJeT(_lPW)
if(((3091*3349+3)%65)==0x1c)then end
if _ZkIOX then
local _Bl38R=(_ZkIOX.Position-jls).Magnitude
if(((875*3199+3)%29)>=0x1d)then end
if _Bl38R<=_qLsVM then
local oqgw6
if Hm3jx==(Kf[8][12])then
local dEhxn=_ZkIOX.Position-j5y
if Kf[6](Kf[10][2])~=3347707033 then error(0x22d4) end
oqgw6=dEhxn.Magnitude>(0.001*1.0)and _zLn3i:Dot(dEhxn.Unit)or-(0x6-0x4)
elseif Hm3jx==(Kf[8][13])then
oqgw6=(Kf[9])({4,1,1},{},_Bl38R)
else
if Kf[6](Kf[10][3])~=191398695 then error(0xaffb) end
oqgw6=_Bl38R
end
if not OZz or oqgw6>OZz then
OZz=oqgw6
if(((2476*643+2)%37)==0x24)then end
_Q80=_lPW
end
end
end
end
end
if(((1665*2446+1)%41)>=0x29)then end
return _Q80
end
if Kf[6](Kf[10][4])~=3427363232 then error(0xb9d5) end
local function _gYm(e0TaY,s3e,_MUv0k)
if e0TaY then
local K4LJ=Q8h(wf0.TargetName)
if not K4LJ or K4LJ==gW3 then
return nil
end
if(((1211*945+2)%60)>=0x3c)then end
if wf0.TeamCheck and COO(K4LJ)then
return nil
end
if Kf[6](Kf[10][5])~=223149477 then error(0xa55a) end
if wsJeT(K4LJ)then
return K4LJ
end
return nil
end
return _S2eK(s3e,_MUv0k)
end
if Kf[6](Kf[10][1])~=1964768347 then error(0x54ad) end
local IPt=nil
if(((1925*2328+6)%83)==0x40)then end
local Vnv=nil
if Kf[6](Kf[10][2])~=3347707033 then error(0xfd4a) end
local _xGj=nil
local _BKP2k=nil
local _PQ5Qv=nil
local _cOf=nil
local c6asG=((0+0x2ab)-0x2ab)
if(((123*2730+4)%43)==0xf)then end
local function T83()
if IPt then
IPt:Destroy()
end
if Kf[6](Kf[10][3])~=191398695 then error(0x7482) end
IPt=nil
if Kf[6](Kf[10][4])~=3427363232 then error(0x2797) end
Vnv=nil
if(((2990*3531+5)%36)==0xa)then end
_xGj=nil
if Kf[6](Kf[10][5])~=223149477 then error(0x90e1) end
_BKP2k=nil
if Kf[6](Kf[10][1])~=1964768347 then error(0x6617) end
_PQ5Qv=nil
_cOf=nil
if Kf[6](Kf[10][2])~=3347707033 then error(0x8b34) end
c6asG=(0x26e-0x26e)
end
local function LEkWV(Tad)
if Kf[6](Kf[10][3])~=191398695 then error(0xa3be) end
if _PQ5Qv then
_PQ5Qv.Color=Tad
end
if _cOf then
_cOf.Color=Tad
end
if(((2627*2304+5)%43)==0x1)then end
if _xGj then
_xGj.BackgroundColor3=Tad
end
end
local function uQI()
if Kf[6](Kf[10][4])~=3427363232 then error(0x4fc0) end
local HlJjw=gW3:FindFirstChildOfClass((Kf[8][14]))
if not HlJjw then
return nil
end
if Kf[6](Kf[10][5])~=223149477 then error(0x9ec8) end
local _CwQ3=Instance.new((Kf[8][15]))
if(((2064*1820+4)%21)>=0x15)then end
_CwQ3.Name=(Kf[8][16])
if Kf[6](Kf[10][1])~=1964768347 then error(0x6d00) end
_CwQ3.Size=UDim2.fromOffset((0x924-0x8ca),(0x7*0xc+0x6))
if Kf[6](Kf[10][2])~=3347707033 then error(0x7251) end
_CwQ3.AlwaysOnTop=(((0x1+0x0)==0x1))
_CwQ3.LightInfluence=(0x366-0x366)
if Kf[6](Kf[10][3])~=191398695 then error(0x1d1a) end
_CwQ3.MaxDistance=(0x4*0xfa+0x0)
if(((1847*1903+5)%81)>=0x51)then end
_CwQ3.StudsOffset=Vector3.new((0x0-0x0),(1.5*1.0),(0x148-0x148))
if Kf[6](Kf[10][4])~=3427363232 then error(0x91b2) end
_CwQ3.ClipsDescendants=(((1+1)==0x1))
if(((461*728+3)%79)>=0x4f)then end
local _bgx=Instance.new((Kf[8][17]))
if Kf[6](Kf[10][5])~=223149477 then error(0xf445) end
_bgx.Name=(Kf[8][18])
if Kf[6](Kf[10][1])~=1964768347 then error(0x21e1) end
_bgx.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
if Kf[6](Kf[10][2])~=3347707033 then error(0xb38a) end
_bgx.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
if(((3083*1577+3)%92)>=0x5c)then end
_bgx.Size=UDim2.fromScale((0.6+0x0),(0.6*1.0))
_bgx.BackgroundColor3=wf0.MarkerColor
_bgx.BackgroundTransparency=(0.85*1.0)
if Kf[6](Kf[10][3])~=191398695 then error(0x88bb) end
_bgx.Rotation=(0x168-0x13b)
_bgx.Parent=_CwQ3
if(((2753*153+2)%46)>=0x2e)then end
local _qIeG=Instance.new((Kf[8][19]))
_qIeG.Thickness=(0x199-0x196)
if(((3174*3094+4)%51)==0x15)then end
_qIeG.Color=wf0.MarkerColor
if(((234*1211+3)%58)==0xb)then end
_qIeG.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((43*2500+6)%51)>=0x33)then end
_qIeG.Parent=_bgx
local _Voy=Instance.new((Kf[8][20]))
_Voy.Name=(Kf[8][21])
_Voy.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
if Kf[6](Kf[10][4])~=3427363232 then error(0xcc82) end
_Voy.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
_Voy.Size=UDim2.fromScale((0.32*1.0),(0.32+0x0))
_Voy.BackgroundTransparency=(0x1d0-0x1cf)
_Voy.Rotation=(0x14*0x2+0x5)
if(((1250*1206+5)%58)>=0x3a)then end
_Voy.Parent=_CwQ3
local d1gX3=Instance.new((Kf[8][22]))
d1gX3.Thickness=((2+0x1f7)-0x1f7)
if Kf[6](Kf[10][5])~=223149477 then error(0x8a48) end
d1gX3.Color=wf0.MarkerColor
d1gX3.Transparency=(0.25*1.0)
d1gX3.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if Kf[6](Kf[10][1])~=1964768347 then error(0x2b98) end
d1gX3.Parent=_Voy
_CwQ3.Parent=HlJjw
IPt=_CwQ3
if(((374*1571+6)%26)>=0x1a)then end
_xGj=_bgx
_BKP2k=_Voy
_PQ5Qv=_qIeG
if(((1983*1333+2)%93)>=0x5d)then end
_cOf=d1gX3
c6asG=(0x316-0x316)
return _CwQ3
end
if Kf[6](Kf[10][2])~=3347707033 then error(0x2c60) end
local function ceZ(_ss4nD)
if Kf[6](Kf[10][3])~=191398695 then error(0xfd28) end
if not _ss4nD then
T83()
if(((976*3075+4)%31)==0x16)then end
return
end
if Kf[6](Kf[10][4])~=3427363232 then error(0xa128) end
if IPt and not IPt.Parent then
T83()
end
if(((2418*1766+6)%13)>=0xd)then end
local wyIb9=wsJeT(_ss4nD)
if not wyIb9 then
T83()
if Kf[6](Kf[10][5])~=223149477 then error(0x6635) end
return
end
if not IPt then
uQI()
end
if(((3716*3927+4)%84)==0x35)then end
if IPt then
IPt.Adornee=wyIb9
if Kf[6](Kf[10][1])~=1964768347 then error(0x4ac8) end
Vnv=_ss4nD
end
end
if(((846*1750+3)%50)>=0x32)then end
local f4DsW={
[(Kf[8][23])]={mode=Enum.CameraMode.Classic,min=(0x2*0x4+0x0),max=(12.5+0x0),text=(Kf[8][24])},
[(Kf[8][25])]={mode=Enum.CameraMode.LockFirstPerson,min=(0.5+0x0),max=(0.5+0x0),text=(Kf[8][26])},
[(Kf[8][27])]={mode=Enum.CameraMode.Classic,min=(12.5*1.0),max=(12.5*1.0),text=(Kf[8][28])},
}
if(((3433*3015+6)%67)==0x40)then end
local function FTG()
if(((1554*1132+4)%77)==0x38)then end
if not wf0.UnlockZoom then
return
end
pcall(function()
gW3.CameraMinZoomDistance=(0.5*1.0)
gW3.CameraMaxZoomDistance=(0x18*0x10+0x10)
end)
end
local function CI8j()
if Kf[6](Kf[10][2])~=3347707033 then error(0x2aab) end
if not wf0.ViewEnabled then
return
end
local Y3X=f4DsW[wf0.ViewMode]or f4DsW[(Kf[8][29])]
local luzTN=Y3X.min
local pzgfM=Y3X.max
if(((3517*659+6)%22)>=0x16)then end
if wf0.UnlockZoom and wf0.ViewMode==(Kf[8][30])then
luzTN=(0.5*1.0)
pzgfM=(0x4b0-0x320)
end
if Kf[6](Kf[10][3])~=191398695 then error(0x4699) end
pcall(function()
gW3.CameraMaxZoomDistance=pzgfM
gW3.CameraMinZoomDistance=luzTN
gW3.CameraMode=Y3X.mode
local S6R=Workspace.CurrentCamera
if S6R then
S6R.CameraType=Enum.CameraType.Custom
end
end)
end
local function ORKMK(BYB)
if(((824*3604+4)%55)==0x7)then end
if BYB then
if not wf0.SavedView then
wf0.SavedView={
mode=gW3.CameraMode,
min=gW3.CameraMinZoomDistance,
max=gW3.CameraMaxZoomDistance,
}
end
if Kf[6](Kf[10][4])~=3427363232 then error(0x3e61) end
wf0.ViewEnabled=(((0x1+0x0)==0x1))
if(((2781*3121+1)%20)==0x8)then end
CI8j()
else
wf0.ViewEnabled=((0x0==0x1))
if Kf[6](Kf[10][5])~=223149477 then error(0xdfdc) end
if wf0.UnlockZoom then
FTG()
elseif wf0.SavedView then
pcall(function()
gW3.CameraMode=wf0.SavedView.mode
gW3.CameraMaxZoomDistance=wf0.SavedView.max
gW3.CameraMinZoomDistance=wf0.SavedView.min
end)
wf0.SavedView=nil
end
end
end
local function OWc(BZ4)
wf0.UnlockZoom=BZ4
if(((1994*2399+4)%68)>=0x44)then end
if BZ4 then
if not wf0.SavedZoom then
wf0.SavedZoom={
min=gW3.CameraMinZoomDistance,
max=gW3.CameraMaxZoomDistance,
}
end
if wf0.ViewEnabled then
CI8j()
else
if(((1620*2489+5)%65)==0x17)then end
FTG()
end
else
if Kf[6](Kf[10][1])~=1964768347 then error(0x623b) end
if wf0.ViewEnabled then
CI8j()
elseif wf0.SavedZoom then
pcall(function()
gW3.CameraMaxZoomDistance=wf0.SavedZoom.max
gW3.CameraMinZoomDistance=wf0.SavedZoom.min
end)
end
wf0.SavedZoom=nil
end
end
if Kf[6](Kf[10][2])~=3347707033 then error(0x2dfc) end
local afaQ=wHi:Tab({
Title=(Kf[8][31]),
Icon=(Kf[8][32]),
})
local t87=afaQ:Section({
Title=(Kf[8][33]),
Icon=(Kf[8][34]),
Opened=((not(0x1==0x0))),
})
local f8Ii=t87:Dropdown({
Title=(Kf[8][35]),
Values=Qvi(),
Value=nil,
SearchBarEnabled=((0x0==0x0)),
Callback=function(g5r4)
wf0.TargetName=DiVv9(g5r4)
end,
})
t87:Colorpicker({
Title=(Kf[8][36]),
Default=Color3.fromRGB((0x0-0x0),(0xdf2-0xcf3),(0xf*0x6+0xa)),
Callback=function(mbqi)
wf0.MarkerColor=mbqi
LEkWV(mbqi)
end,
})
if Kf[6](Kf[10][3])~=191398695 then error(0xd840) end
t87:Toggle({
Title=(Kf[8][37]),
Value=((not(0x0==0x0))),
Callback=function(_INSn)
wf0.TeamCheck=_INSn
end,
})
t87:Toggle({
Title=(Kf[8][38]),
Value=(((1+1)==0x1)),
Callback=function(_Tit)
OWc(_Tit)
end,
})
if(((2276*424+5)%63)==0x2b)then end
t87:Button({
Title=(Kf[8][39]),
Callback=function()
local _A0D7Y=Qvi()
if f8Ii then
f8Ii.Values=_A0D7Y
f8Ii:Refresh(_A0D7Y)
end
if wf0.TargetName and not Q8h(wf0.TargetName)then
wf0.TargetName=nil
end
end,
})
local ewqNw=afaQ:Section({
Title=(Kf[8][40]),
Opened=(((2-1)==0x1)),
})
ewqNw:Dropdown({
Title=(Kf[8][41]),
Values={(Kf[8][42]),(Kf[8][43]),(Kf[8][44])},
Value=(Kf[8][45]),
Callback=function(DnNl)
wf0.ViewMode=DnNl
if wf0.ViewEnabled then
CI8j()
end
end,
})
ewqNw:Toggle({
Title=(Kf[8][46]),
Value=((not(0x0==0x0))),
Callback=function(_ug7)
ORKMK(_ug7)
end,
})
if Kf[6](Kf[10][4])~=3427363232 then error(0xa503) end
local _Sls1=afaQ:Section({
Title=(Kf[8][47]),
Opened=((1<2)),
})
if(((839*754+2)%12)>=0xc)then end
_Sls1:Dropdown({
Title=(Kf[8][48]),
Values={(Kf[8][49]),(Kf[8][50]),(Kf[8][51])},
Value=(Kf[8][52]),
Callback=function(bNNY)
wf0.AimMode=bNNY
end,
})
_Sls1:Toggle({
Title=(Kf[8][53]),
Value=((not(0x0==0x0))),
Callback=function(eZ3)
wf0.AimEnabled=eZ3
end,
})
local Nz2Xz=_Sls1:Slider({
Title=(Kf[8][54]),
Step=(0x13-0x12),
Value={Min=(0x304-0x304),Max=((200+0x2bf)-0x2bf),Default=(0x6d6-0x6a4)},
Callback=function(_p5Bum)
wf0.AimRange=_p5Bum
end,
})
if(((2506*3846+5)%17)>=0x11)then end
_Sls1:Input({
Title=(Kf[8][55]),
Value="",
Placeholder=(Kf[8][56]),
Callback=function(SOwF)
local Tv7=tonumber(SOwF)
if not Tv7 then
return
end
Tv7=math.clamp(math.floor(Tv7+(0.5+0x0)),(0x93-0x93),(0x4f*0x2+0x2a))
wf0.AimRange=Tv7
if Nz2Xz then
Nz2Xz:Set(Tv7)
end
end,
})
if(((2800*382+2)%69)==0x24)then end
_Sls1:Toggle({
Title=(Kf[8][57]),
Value=(((1+1)==0x1)),
Callback=function(NW7)
wf0.AimContinuous=NW7
end,
})
local tE7VS=afaQ:Section({
Title=(Kf[8][58]),
Opened=((0x0==0x0)),
})
if Kf[6](Kf[10][5])~=223149477 then error(0x66c4) end
tE7VS:Dropdown({
Title=(Kf[8][59]),
Values={(Kf[8][60]),(Kf[8][61])},
Value=(Kf[8][62]),
Callback=function(_IoD)
wf0.SelfMode=_IoD
end,
})
tE7VS:Toggle({
Title=(Kf[8][63]),
Value=((2<1)),
Callback=function(QdCC)
wf0.SelfEnabled=QdCC
end,
})
local _CM8f=tE7VS:Slider({
Title=(Kf[8][64]),
Step=(0x1db-0x1da),
Value={Min=((0+0x27c)-0x27c),Max=(0x321-0x259),Default=((50+0xe6)-0xe6)},
Callback=function(KuY)
wf0.SelfRange=KuY
end,
})
if(((1074*2848+2)%36)>=0x24)then end
tE7VS:Input({
Title=(Kf[8][65]),
Value="",
Placeholder=(Kf[8][66]),
Callback=function(_wDQ)
local _g3O=tonumber(_wDQ)
if not _g3O then
return
end
_g3O=math.clamp(math.floor(_g3O+(0.5*1.0)),(0x202-0x202),(0x59*0x2+0x16))
wf0.SelfRange=_g3O
if _CM8f then
_CM8f:Set(_g3O)
end
end,
})
tE7VS:Toggle({
Title=(Kf[8][67]),
Value=(((1+1)==0x1)),
Callback=function(nYf)
wf0.SelfContinuous=nYf
end,
})
local function uwCzf()
local uKowr=Qvi()
if(((181*39+3)%12)==0x7)then end
if f8Ii then
f8Ii.Values=uKowr
if Kf[6](Kf[10][1])~=1964768347 then error(0xf9be) end
f8Ii:Refresh(uKowr)
end
if(((3297*3920+1)%49)==0x1f)then end
if wf0.TargetName and not Q8h(wf0.TargetName)then
wf0.TargetName=nil
end
end
if Kf[6](Kf[10][2])~=3347707033 then error(0x9d21) end
uwgK5.PlayerAdded:Connect(function()
task.defer(uwCzf)
end)
uwgK5.PlayerRemoving:Connect(function()
task.defer(uwCzf)
end)
if(((2777*2275+6)%38)==0x25)then end
local _eiQ=(((0x1-0x1)==0x2))
if Kf[6](Kf[10][3])~=191398695 then error(0x23a0) end
local wxN=(0xcc-0xcc)
local NiWB=(0x173-0x173)
local function _l89qE(_m3l)
local _IsAWT=gW3.Character
if Kf[6](Kf[10][4])~=3427363232 then error(0x5545) end
local _sQwi=_IsAWT and _IsAWT:FindFirstChildOfClass((Kf[8][68]))
if not _sQwi then
return
end
if(((3276*1995+4)%28)==0x7)then end
if _m3l then
if _sQwi.AutoRotate then
_sQwi.AutoRotate=((not(0x0==0x0)))
_eiQ=((1<2))
end
elseif _eiQ then
_sQwi.AutoRotate=(((2-1)==0x1))
_eiQ=(((1+1)==0x1))
end
end
local function Sj2UW(Gto)
local VcTz=Workspace.CurrentCamera
if Kf[6](Kf[10][5])~=223149477 then error(0x9e71) end
if not VcTz then
return
end
if Kf[6](Kf[10][1])~=1964768347 then error(0x4f36) end
VcTz.CFrame=CFrame.lookAt(VcTz.CFrame.Position,Gto)
end
if(((337*2299+5)%68)==0x39)then end
local function _ydrls(ihJ)
local _EkA2q=wsJeT(gW3)
if not _EkA2q then
return
end
if Kf[6](Kf[10][2])~=3347707033 then error(0x7677) end
local ipK=Vector3.new(ihJ.X,_EkA2q.Position.Y,ihJ.Z)
if(ipK-_EkA2q.Position).Magnitude<(0.05+0x0)then
return
end
local Tbw=CFrame.lookAt(_EkA2q.Position,ipK)
_EkA2q.CFrame=_EkA2q.CFrame:Lerp(Tbw,(0.5*1.0))
end
if Kf[6](Kf[10][3])~=191398695 then error(0xae7e) end
local function Wf3(_rsQ)
if wf0.ViewEnabled then
wxN=wxN+(_rsQ or(0x254-0x254))
if(((836*3348+5)%23)>=0x17)then end
if wxN>=(0.5*1.0)then
wxN=(0x2e3-0x2e3)
CI8j()
end
elseif wf0.UnlockZoom then
NiWB=NiWB+(_rsQ or(0x16-0x16))
if NiWB>=(0.5+0x0)then
NiWB=(0x0-0x0)
if(((400*2934+3)%62)==0x1e)then end
FTG()
end
end
if(((3940*2405+6)%73)>=0x49)then end
local mgC=nil
if(((3217*2560+2)%33)==0x16)then end
if wf0.AimEnabled or wf0.AimContinuous then
local _lOGFJ=_gYm(wf0.AimContinuous,wf0.AimMode,wf0.AimRange)
local oTiHr=wsJeT(_lOGFJ)
if oTiHr then
Sj2UW(oTiHr.Position)
if Kf[6](Kf[10][4])~=3427363232 then error(0x2e96) end
mgC=_lOGFJ
end
end
if(((3396*2661+4)%23)>=0x17)then end
if wf0.SelfEnabled or wf0.SelfContinuous then
local FsG=_gYm(wf0.SelfContinuous,wf0.SelfMode,wf0.SelfRange)
if(((639*2572+1)%37)==0x17)then end
local Svej=wsJeT(FsG)
if Svej then
_l89qE(((not(0x1==0x0))))
_ydrls(Svej.Position)
if not mgC then
mgC=FsG
end
else
if(((2640*1413+2)%58)==0x4)then end
_l89qE((((0x1-0x1)==0x2)))
end
else
if Kf[6](Kf[10][5])~=223149477 then error(0xda82) end
_l89qE(((0x0==0x1)))
end
if(((3038*535+4)%48)==0x19)then end
ceZ(mgC)
if _xGj then
c6asG=(c6asG+(_rsQ or(0x24a-0x24a))*((140+0x109)-0x109))%(0x2fd0-0x2e68)
_xGj.Rotation=(Kf[9])({13,1,4,1,6},{(0x10e-0xe1)},c6asG)
if Kf[6](Kf[10][1])~=1964768347 then error(0x9900) end
if _BKP2k then
_BKP2k.Rotation=(Kf[9])({13,1,4,1,13,2,7,18},{((45+0x159)-0x159),(1.4*1.0)},c6asG)
end
end
end
ZLun:BindToRenderStep(
(Kf[8][69]),
Enum.RenderPriority.Camera.Value+(0x145-0x144),
Wf3
)
local _vJmpc=wHi:Tab({
Title=(Kf[8][70]),
Icon=(Kf[8][71]),
})
if(((979*3045+6)%69)>=0x45)then end
local xYJXZ=_vJmpc:Section({Title=(Kf[8][72]),Opened=((1<2))})
if Kf[6](Kf[10][2])~=3347707033 then error(0xeccb) end
local VVG=game:GetService((Kf[8][73]))
if Kf[6](Kf[10][3])~=191398695 then error(0x9a13) end
local function U96yb(XUH0)
local w8f5C=(Kf[8][74])..tostring(XUH0)..(Kf[8][75])
task.delay((0x132-0x131),function()
local W7d=pcall(function()
VVG.LocalPlayer:Kick(w8f5C)
end)
if not W7d then
warn((Kf[8][76]))
end
end)
end
if Kf[6](Kf[10][4])~=3427363232 then error(0x8f37) end
xYJXZ:Button({
Title=(Kf[8][77]),
Callback=function()
U96yb((0x1ef-0x18b))
end,
})
xYJXZ:Button({
Title=(Kf[8][78]),
Callback=function()
U96yb((0x39a-0x2d2))
end,
})
xYJXZ:Button({
Title=(Kf[8][79]),
Callback=function()
U96yb((0x346-0x152))
end,
})
if(((3719*3665+1)%67)==0x2b)then end
xYJXZ:Button({
Title=(Kf[8][80]),
Callback=function()
U96yb((0x9c40-0x9858))
end,
})
if Kf[6](Kf[10][5])~=223149477 then error(0x4040) end
local brtQj=""
local kHR=xYJXZ:Input({
Title=(Kf[8][81]),
Value="",
Placeholder=(Kf[8][82]),
Callback=function(tEh)
brtQj=tEh
end,
})
xYJXZ:Button({
Title=(Kf[8][83]),
Callback=function()
local IDz=brtQj
if kHR and kHR.Value~=nil then
IDz=kHR.Value
end
local lNF5U=tonumber((tostring(IDz):gsub((Kf[8][84]),"")))
if not lNF5U or lNF5U<=(0x0-0x0)then
warn((Kf[8][85]))
return
end
U96yb(math.floor(lNF5U))
end,
})
if(((2153*322+3)%83)==0xd)then end
local AtiGq=wHi:Tab({
Title=(Kf[8][86]),
Icon=(Kf[8][87]),
})
if Kf[6](Kf[10][1])~=1964768347 then error(0x2709) end
local of4V=AtiGq:Section({Title=(Kf[8][88]),Opened=((0x0==0x0))})
local _RoTfh=""
local _MSoEq=of4V:Input({
Title=(Kf[8][89]),
Desc="",
Value="",
Placeholder=(Kf[8][90]),
Callback=function(_CsZO)
_RoTfh=_CsZO or""
end,
})
if(((4072*1488+4)%53)>=0x35)then end
local function _dRJE()
if _RoTfh~=""then return _RoTfh end
if Kf[6](Kf[10][2])~=3347707033 then error(0xc23a) end
local gmN2,WlUL=pcall(function()
local ZwlK=_MSoEq and _MSoEq.ElementFrame
if not ZwlK then return nil end
local PgHOk=ZwlK:FindFirstChild((Kf[8][91]),((1<2)))
if PgHOk and PgHOk:IsA((Kf[8][92]))then return PgHOk.Text end
end)
if gmN2 and WlUL and WlUL~=""then return WlUL end
if(((1974*234+4)%95)==0x4c)then end
return""
end
if Kf[6](Kf[10][3])~=191398695 then error(0x4ebf) end
of4V:Button({
Title=(Kf[8][93]),
Desc="",
Callback=function()
local nhh=_dRJE()
if nhh==""then nhh=(Kf[8][94])end
local SFP4,RO1U=pcall(function()
game.Players.LocalPlayer:Kick(nhh)
end)
if not SFP4 then
WindUI:Notify({Title=(Kf[8][95]),Content=tostring(RO1U),Icon=(Kf[8][96])})
end
end,
})
