--[[ This file is protected by ylw ]]
local _LB={}
_LB[1],_LB[2],_LB[3]=string.byte,string.char,table.concat
_LB[4]=(function()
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
_LB[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_LB[1](s,i))%0x100000000 end
return h%0x100000000
end
_LB[5]={}
do local t="sbAqGXDzVfYetRWc" for i=1,#t do _LB[5][_LB[1](t,i)]=i-1 end end
_LB[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_LB[2](_LB[4](_LB[5][_LB[1](s,i*2-1)]*16+_LB[5][_LB[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_LB[2]((_LB[5][_LB[1](s,i*2-1)]*16+_LB[5][_LB[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_LB[4](_LB[5][_LB[1](s,i*2-1)]*16+_LB[5][_LB[1](s,i*2)],(k*j)%256) o[j]=_LB[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_LB[2]((_LB[5][_LB[1](s,i*2-1)]*16+_LB[5][_LB[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_LB[2](_LB[4](_LB[5][_LB[1](s,i*2-1)]*16+_LB[5][_LB[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_LB[5][_LB[1](s,i*2-1)]*16+_LB[5][_LB[1](s,i*2)] o[j]=_LB[2]((255-((e-(k+j*9)%256))%256)) end
end
return _LB[3](o)
end
_LB[9]=function(NFr,ezQ,...)
local kN={}
local qI2=0
local A7V={...}
local Yk=1
while Yk<=#NFr do
local _Lp0=NFr[Yk]
if _Lp0==14 then Yk=Yk+1 qI2=qI2+1 kN[qI2]=ezQ[NFr[Yk]]
elseif _Lp0==11 then Yk=Yk+1 qI2=qI2+1 kN[qI2]=A7V[NFr[Yk]]
elseif _Lp0==12 then qI2=qI2-1 kN[qI2]=kN[qI2]+kN[qI2+1]
elseif _Lp0==9 then qI2=qI2-1 kN[qI2]=kN[qI2]-kN[qI2+1]
elseif _Lp0==19 then qI2=qI2-1 kN[qI2]=kN[qI2]*kN[qI2+1]
elseif _Lp0==8 then qI2=qI2-1 kN[qI2]=kN[qI2]/kN[qI2+1]
elseif _Lp0==18 then qI2=qI2-1 kN[qI2]=kN[qI2]%kN[qI2+1]
elseif _Lp0==3 then qI2=qI2-1 kN[qI2]=kN[qI2]//kN[qI2+1]
elseif _Lp0==1 then qI2=qI2-1 kN[qI2]=kN[qI2]^kN[qI2+1]
elseif _Lp0==15 then qI2=qI2-1 kN[qI2]=kN[qI2]..kN[qI2+1]
elseif _Lp0==7 then qI2=qI2-1 kN[qI2]=kN[qI2]==kN[qI2+1]
elseif _Lp0==6 then qI2=qI2-1 kN[qI2]=kN[qI2]~=kN[qI2+1]
elseif _Lp0==16 then qI2=qI2-1 kN[qI2]=kN[qI2]<kN[qI2+1]
elseif _Lp0==5 then qI2=qI2-1 kN[qI2]=kN[qI2]<=kN[qI2+1]
elseif _Lp0==10 then qI2=qI2-1 kN[qI2]=kN[qI2]>kN[qI2+1]
elseif _Lp0==13 then qI2=qI2-1 kN[qI2]=kN[qI2]>=kN[qI2+1]
elseif _Lp0==4 then kN[qI2]=-kN[qI2]
elseif _Lp0==2 then kN[qI2]=not kN[qI2]
elseif _Lp0==17 then kN[qI2]=#kN[qI2]
end
Yk=Yk+1
end
return kN[qI2]
end
do
local ok3,b=pcall(function() return _LB[1]("A",1)==65 and _LB[2](66)=="B" and _LB[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcbe7) end
end
_LB[10]={"05eba13cfcaed09cbd2aea8","57b2f94822432f33f351caa427","3db4e873f8c47e552061d0f8da9","13d8ce71bf2a","0be13effbea45e927d59a8","626e2facbc55b62854a"}
if _LB[6](_LB[10][1])~=2159649122 or _LB[6](_LB[10][2])~=2910767647 or _LB[6](_LB[10][3])~=666869758 or _LB[6](_LB[10][4])~=100013073 or _LB[6](_LB[10][5])~=1485444535 or _LB[6](_LB[10][6])~=706836222 then error(0x71c9) end;
local _BW7RT={
LandingHalo={Enabled=((1<2)),EndRadius=(4.65+0x0),Duration=(0.82+0x0)},
JumpBurst={Enabled=(((0x1+0x0)==0x1)),EndRadius=(2.95*1.0),Duration=(0.64*1.0)},
LandingParticles={Enabled=((not(0x1==0x0))),Count=((19+0x232)-0x232)},
Footsteps={Enabled=((0x0==0x0)),Interval=(0.145+0x0),Stride=(2.65*1.0)},
SpeedTrail={Enabled=(((2-1)==0x1)),MinSpeed=(4.5+0x0),LifeTime=(0.46+0x0),Width=(0.38*1.0)},
NearView={Enabled=(((2-1)==0x1)),Intensity=(0.82*1.0)},
Ambient={
Enabled=((0x0==0x0)),Count=(0x126-0x118),Radius=(2.12*1.0),Speed=(1.36*1.0),Brightness=(1.04*1.0),Rainbow=((0x0==0x0)),
},
Crown={
Enabled=((1<2)),Diameter=(1.54*1.0),Lift=(0.22*1.0),Sparkle=((0x0==0x0)),
Color=Color3.fromRGB((0x1e*0x8+0x6),(0x160-0xa9),(0x359-0x305)),GemColor=Color3.fromRGB((0x37*0x2+0x57),((19+0x94)-0x94),(0x188-0x150)),
},
OwnGlow={Enabled=((not(0x1==0x0))),Brightness=(0.62+0x0),Range=(7.5*1.0)},
Environment={Enabled=((0x0==0x0)),UseClockTime=(((0x1+0x0)==0x1)),ClockTime=(15.6*1.0),Bloom=(0.29*1.0)},
CameraFOV={Enabled=((not(0x0==0x0))),FOV=(0x9*0x9+0x4),Duration=(1.2*1.0)},
Vignette={Enabled=((not(0x1==0x0))),LowHP=(0x11*0x2+0x6)},
HUD={Enabled=((not(0x1==0x0)))},
NameCards={
Enabled=(((0x1+0x0)==0x1)),
Transparency=(0.65+0x0),
MaxDistance=(0x1450-0x1388),
WallCheck=(((2-1)==0x1)),
DefaultCollapsed=((0x0==0x0)),
},
Cape={
Enabled=(((0x1+0x0)==0x1)),Embroidery=((0x0==0x0)),Trim=((0x0==0x0)),
Color=Color3.fromRGB((0x20b-0x174),(0xdf-0xc7),(0x1b*0x1+0x16)),TrimColor=Color3.fromRGB((0x8*0x1c+0x1),((181+0xf9)-0xf9),(0xf30-0xec4)),
Width=(1.48*1.0),Length=(2.14+0x0),HemFlare=(1.5+0x0),Split=(0.18*1.0),
Rows=(0x2c9-0x2c0),
ShoulderY=(0.85*1.0),BackZ=(0.76+0x0),BackCurve=(0.51*1.0),HemDroop=(0.065*1.0),
GroundCollide=((not(0x1==0x0))),TailFlick=(1.05*1.0),Drag=(1.05*1.0),Flutter=(0.87*1.0),WaveSpeed=(1.77+0x0),
},
}
if _LB[6](_LB[10][1])~=2159649122 then error(0xe854) end
local NSb={
seal=((_LB[7]("RGtDbVseztbczbsAzXYDXfVYDtcYDbsAqXWActYcqRscGbGqVG",(0x2),3)) .. (_LB[7]("tsAqRtGcGfGesXzzDbqqtVeeRtsWbbsqWstDcVqYWVGcWsXAGX",(0x2),3)) .. (_LB[7]("ebeqbVbcXfDezsGzXbbqbRzcAfbefXszDbfqsRXYsfDesXbzzb",(0x2),3)) .. (_LB[7]("DDbGztsVefzYzXzszsRADRXYDfGebXzAXbfqDVbYGfGefXzzDG",(0x2),3)) .. (_LB[7]("XttWAbtDWGqDGVAeWVDWcsbqDbfqXtfcVfXYzXXsXs",(0x2),3))),
echo=((_LB[7]("cVzzqWeXbtXWcAeftsecWDVtzGYAXYGbDVRzVWVXetGWADYtGXqeqActAbbDccXsRtDAqebbRfRWAzRReXceWAeVRscDbWRGXRcDVYcsWVGYXqAfGGXesADffb",(0x17),3)) .. (_LB[7]("bAYeqbcRcWzzWtfXXWWqfVDsAqeYzsfVzzVceXcetYRXGWsbbVeDXtYGeGfeGsWVtAbWsXqtGWXAzfVXRYcDRRbGsqqctbYVAAtWfXVtWWtAcfGsXcADbRbG",(0x17),3))),
step=((_LB[7]("WcqsVtAAWecbGfXWfzeRtXeeRAXVAscDAWcGAReDqYXsbVtYtqVfbGbeXAGfVb",(0x7),3)) .. (_LB[7]("RYXbRVezqWeXcfYetAffVscczzDRVXbqsYsbzVszsWXXWffcczqtAGseWzRVcb",(0x7),3)) .. (_LB[7]("VRVsqfezcetXctYetzRfbsWYfqqRqGWqbYsGRVRzzezXGtzeDzGfXsAcbDDRqG",(0x7),3)) .. (_LB[7]("eAXeebGRYcczRRYGzWcqfVzssqWYqstVRzbcqXDeDYDXsWzbqVVDXtXG",(0x7),3))),
mote=((_LB[7]("fRYGfcfDfGXDGDGbzcDfzYAtDsXRDqXAXYGAXsGfqDqWAYqbAe",(0xc6),4)) .. (_LB[7]("YffXfffYGczcVDzcqtzfzqXcDXDWXtbebfbXsRstszsAcDcqWt",(0xc6),4)) .. (_LB[7]("DtDbXeXtXbVbGzGYGGqfqeAWAtAYbcbRbtbDGssYsVccAYcYcX",(0xc6),4)) .. (_LB[7]("feDzDGXYXXzRzRGYGbDWqqqqqsXVADbfsYAXbscesYsWWtsGsA",(0xc6),4)) .. (_LB[7]("XYzXDAGeXfXXqtGYGGzVzbDXAVDbXWXWGYsWGeGGqV",(0xc6),4))),
silk=((_LB[7]("feYAfRfGfAXGGGqczRDzzVAYXWXeDbXsXVGsGWGzqGqtAVAcAfAYbDbYbeRsssszsseRcYcGWsWDWcRRftfYfDVWVRVVVqzzzGDRzsDXXcDsXXVXGeGWGVqRqc",(0xc8),4)) .. (_LB[7]("DqDbXcXGXAXbGezXqcqRqGXcAcAYXqbcbtbAsRqXqXsAcfADWeWeWVbsRWRbtARRtVeqtAtDYGeteYfXesfRVDfGfszzVXzceqYtYsDqYAfqfbVeGfVDzczq",(0xc8),4))),
regalia=((_LB[7]("sAcbWcWsRDRXfztqeGebYzfVfzVtVXzXDtDqXWXAGYGGccWfWWcsRVtWsztseXeVWGfXfAfAzYzzDRzsXVXtGXqYGGAVAtbzbfbAGAcscRWqbRbGsseWeVYeYAYX",(0x5),6)) .. (_LB[7]("teeeesWfYRftfsfAVqztDDYsXcGcGGzGDYzGXzGcXfqWAzqWbXscAqcRcRsVWcRDWRRYtffqezesYtDRfDVfXAGWzADfXeXGbtGbqVsGAebWbVRWsGcYcXWcWsRY",(0x5),6))),
sweep=((_LB[7]("cfsscecAcseAYAfRRetXRDVVetefecYWeDfWYtYXfAfYVDVRVz",(0x6a),4)) .. (_LB[7]("sXcbcXcDYeReWARefVRXtceetbtYeVzzzXzbDfDVDqXWXAGcGV",(0x6a),4)) .. (_LB[7]("tVeRezeVYRRRYqYDYsfXfzVYVVVDzezfzVzAftDDDGXeVDXDXb",(0x6a),4)) .. (_LB[7]("cztqtseDebRfRfYDfRtYVcVcVteGVAzXDDVbDtXzDDDYGVDsXW",(0x6a),4)) .. (_LB[7]("eDRbeWYzeXebfVYDYsRGtRtbVGtqtAYeYDYtDXYAfeVc",(0x6a),4))),
sweepR=((_LB[7]("cXesfYfcYbVfzceVzbDDDffXGDGqGqAeAVbWAbsfsRcDWecXRfRRtVtYtqcqYbYWfGtWtXebDcDfXtXqXD",(0xb6),6)) .. (_LB[7]("tsetWsRztftAVYYcYDzAffVtVDGtzADVDqXRGWGVGAqbAcAsbDbXRzsqcGcbWzRVRztttXeXYtYqfWfAVY",(0xb6),6)) .. (_LB[7]("ecYcYGRResVfVeVADzDAfRXtGtGbzbDzzbXGGtXDqeAGqebAstAscYcYsXWtRqWYRztDfseGYRYfDYfqVD",(0xb6),6))),
brocade=((_LB[7]("ztzAYzYRfVVDVWVVqczDzbXWAADbXGGGGtqcqfADAWbYAbbtsAsWcYccWRWGYGWDtfRqVfVAVDeVYWYeYGfb",(0x22),2)) .. (_LB[7]("ztzfYsfGDsXfXzGWzDGbqYXWAzAGbYGGsWsVcRcqcAWVRWRcRbRstYeeWfYRYtfcfffVVfVGzezezGDRDAXW",(0x22),2)) .. (_LB[7]("YbYbftXqVqzezbDtzbDRXDbtGRGRGVsVsAWVcXWRRqRWWXeWRztRYfecYcfGfRYDzcVAVqYfzXDtDsVc",(0x22),2))),
}
local _DjHO=game:GetService(((_LB[7]("bbAVADqqAVAAAs",(0x1f),5))))
local _FtS9=game:GetService(((_LB[7]("XDzGDVGVXXXRXtGYqcqt",(0xf7),4))))
local yB4ZM=game:GetService(((_LB[7]("DtDqDADVXRGfqsGDGqqtsf",(0xba),2))))
local la0G=game:GetService(((_LB[7]("tWeWeYYDYfYbfDYY",(0xee),6))))
local _fSK9=game:GetService(((_LB[7]("AAbebGctcsWcRcRfWV",(0x37),6))))
local tBt=_DjHO.LocalPlayer
local Uee=tBt:WaitForChild(((_LB[7]("DtAXqzbYbXsctRWAtR",(0x2f),1))))
if(((4017*2172+4)%37)==0x24)then end
local VPLJe=((_LB[7]("tcRVftfVVWffVtYD",(0xe0),6)) .. (_LB[7]("tVYYesfWfbffYYVf",(0xe0),6)))..tBt.UserId
local TsSm,nO75,o7t1,MU7j=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromRGB
if(((2866*2737+4)%25)==0x3)then end
local fVE,_yLGYP,axGYD,_WfE=math.sin,math.cos,math.pi,math.clamp
if(((171*519+1)%22)>=0x16)then end
local k9vIS,QZ1w,Tjq,URl=MU7j(((255+0x1ed)-0x1ed),(0x321-0x22f),(0x26*0x2+0x80)),_BW7RT.Crown.Color,MU7j((0x26*0x6+0x1b),(0xec-0x78),(0xd05-0xca0)),_BW7RT.Crown.GemColor
local _at5,_sTjqL=MU7j((0xb05-0xaaa),(0xe*0x1+0x3),(0x7*0x2+0x18)),MU7j(((255+0x187)-0x187),(0xe*0x12+0x3),(0x17e8-0x16e9))
local function FPtZ4(PG5)return(_LB[9])({11,1,11,1,19,14,1,14,2,11,1,19,9,19},{(0x182-0x17f),(0x251-0x24f)},PG5)end
if(((3925*3892+3)%28)==0x16)then end
local function Ut6lC(_tLvtz,Biu,_iUSR)return(_LB[9])({11,1,11,2,11,1,9,11,3,19,12},{},_tLvtz,Biu,_iUSR)end
if(((2237*657+3)%53)==0x27)then end
local function njN(X1WAd,e4NkM,i3vsE)
local _EYnf6=Instance.new(X1WAd)
if i3vsE then for L2LBT,_FjI in pairs(i3vsE)do _EYnf6[L2LBT]=_FjI end end
if _LB[6](_LB[10][2])~=2910767647 then error(0x3991) end
_EYnf6.Parent=e4NkM
if _LB[6](_LB[10][3])~=666869758 then error(0x85e2) end
return _EYnf6
end
if _LB[6](_LB[10][4])~=100013073 then error(0x8612) end
local function EKbUk(...)
local pfuzF,vZMjw={...},select(((_LB[7]("GD",(0x61),6))),...)
for NmX=(0x2e6-0x2e5),vZMjw do pfuzF[NmX]=NumberSequenceKeypoint.new((NmX-(0x225-0x224))/(vZMjw-((1+0x12d)-0x12d)),pfuzF[NmX])end
if(((3763*1584+1)%66)>=0x42)then end
return NumberSequence.new(pfuzF)
end
if(((1205*3163+3)%71)==0x2)then end
local function _PA1QS(ALPX7,rxo)
local rzYEO,vCMX6=pcall(rxo)
if not rzYEO then warn(((_LB[7]("GAtffVVzetXXXYAbRc",(0x14),4)))..ALPX7..((_LB[7]("GeXW",(0x1d),2)))..tostring(vCMX6))end
return rzYEO
end
local t3e4=Uee:FindFirstChild(VPLJe)
if _LB[6](_LB[10][5])~=1485444535 then error(0x2460) end
if t3e4 then
local SNc=t3e4:FindFirstChild(((_LB[7]("DczDXRXYXYGtqA",(0xd9),2))))
if _LB[6](_LB[10][6])~=706836222 then error(0x312a) end
if SNc and SNc:IsA(((_LB[7]("WstRtfWz",(0x21),6)) .. (_LB[7]("RctcRstV",(0x21),6)) .. (_LB[7]("WbtReRWq",(0x21),6)) .. (_LB[7]("RDtttfeX",(0x21),6))))then SNc:Invoke()end
if(((2640*2267+1)%80)==0x30)then end
t3e4:Destroy()
end
_FtS9:UnbindFromRenderStep(VPLJe)
if _LB[6](_LB[10][1])~=2159649122 then error(0xc0c1) end
local o7d=_fSK9:FindFirstChild(VPLJe)
if o7d and o7d:IsA(((_LB[7]("esRGtteceetq",(0x91),4))))then o7d:Destroy()end
local Juj=njN(((_LB[7]("eRcRcYseAVVe",(0xef),3))),_fSK9,{Name=VPLJe})
if(((3710*3635+4)%71)>=0x47)then end
local EuYI2=njN(((_LB[7]("VGVcffVzVAVDXYVqzA",(0xca),4))),Uee,{Name=VPLJe,ResetOnSpawn=(((0x1-0x1)==0x2)),IgnoreGuiInset=(((0x1+0x0)==0x1)),DisplayOrder=(0x28d-0x28c)})
local _WGYp3=njN(((_LB[7]("fXeqeqVGVAVGVXVf",(0x6a),5)) .. (_LB[7]("fbYceqVqfzVcVDVA",(0x6a),5))),EuYI2,{Name=((_LB[7]("etfqGVGWbGRYDq",(0x46),3)))})
if _LB[6](_LB[10][2])~=2910767647 then error(0xf844) end
local BAG,F4K5R,xZfR,_ffj={},(((0x1+0x0)==0x1)),nil,nil
if _LB[6](_LB[10][3])~=666869758 then error(0x5191) end
local function u6Tn8(_dy6,JYfN9)
if _LB[6](_LB[10][4])~=100013073 then error(0xeaf7) end
local _djruT=_dy6:Connect(JYfN9)
if(((2950*4090+2)%62)==0x12)then end
BAG[#BAG+((1+0xe2)-0xe2)]=_djruT
return _djruT
end
local function e8h()
if(((2316*3346+1)%35)==0x8)then end
if not F4K5R then return end
F4K5R=(((1+1)==0x1))
if xZfR then xZfR()xZfR=nil end
if _LB[6](_LB[10][5])~=1485444535 then error(0xc566) end
if _ffj then _ffj()_ffj=nil end
if(((2730*542+2)%86)==0x15)then end
for EJvh9,bSBnw in ipairs(BAG)do bSBnw:Disconnect()end
if _fSK9:FindFirstChild(VPLJe)==Juj then
_FtS9:UnbindFromRenderStep(VPLJe)
if(((1114*808+2)%65)>=0x41)then end
Juj:Destroy()
end
end
if _LB[6](_LB[10][6])~=706836222 then error(0x1aa8) end
_WGYp3.OnInvoke=e8h
u6Tn8(EuYI2.Destroying,e8h)
local vjz={}
if _LB[6](_LB[10][1])~=2159649122 then error(0xe26c) end
local n4BM2=((_LB[7]("WXRctGtbfz",(0x4e),2)) .. (_LB[7]("eVtfeeYAtW",(0x4e),2)) .. (_LB[7]("WXtcRbtWeD",(0x4e),2)) .. (_LB[7]("fDRAeG",(0x4e),2)))
local _kFFjv=((_LB[7]("DDYAeeec",(0xf6),5)))
if(((1589*1035+4)%58)==0x38)then end
local function _kMaQ(fNu)
local fdSps,_scA=pcall(function()return game:HttpGet(fNu)end)
if fdSps and type(_scA)==((_LB[7]("zszAzeDXDbzX",(0x80),5)))and#_scA>((0+0x98)-0x98)then return _scA end
if(((1218*1908+6)%63)>=0x3f)then end
local m8p,SDK=pcall(function()
return request({Url=fNu,Method=((_LB[7]("cqRRRV",(0x8a),2)))}).Body
end)
if(((3155*2453+4)%87)>=0x57)then end
if m8p and type(SDK)==((_LB[7]("WsbecAWtzXYW",(0x99),3)))and#SDK>(0x258-0x258)then return SDK end
return nil
end
local function GYWi(sovC)
return type(sovC)==((_LB[7]("GsGAGeXXXbAX",(0x98),5)))and#sovC>(0x205-0x1a1)
and sovC:sub((0x1e-0x1d),(0x2*0x2+0x0))==_kFFjv
end
local function _ugog(N8XZ)
local RXyfq,dTw4A=pcall(getcustomasset,N8XZ)
if RXyfq and type(dTw4A)==((_LB[7]("WWWYWqRXRXtf",(0x80),4)))and#dTw4A>(0x277-0x277)then return dTw4A end
if _LB[6](_LB[10][2])~=2910767647 then error(0x9f05) end
return nil
end
local function _rWy7()
if type(getcustomasset)~=((_LB[7]("zXzczqDqDcXcDsXY",(0xec),4)))then return end
for b8V7L,_Pm5 in ipairs({((_LB[7]("qtqzqGqG",(0xa6),5))),((_LB[7]("czcscscA",(0x69),4))),((_LB[7]("DVDYGGXG",(0x8c),5))),((_LB[7]("AYRYGVsf",(0xdf),3))),((_LB[7]("YffcffVD",(0xf1),6))),((_LB[7]("cfcYcDWGWqRYWs",(0x67),2))),((_LB[7]("GAqsAfqGAf",(0xaf),2))),((_LB[7]("fbfszfzGzYXz",(0xdd),4))),((_LB[7]("cYRzRRRtYReRVq",(0x8b),1)))})do
local VOj=(_LB[9])({11,1,14,1,11,2,14,2,15,15,15},{((_LB[7]("Ge",(0xb9),3))),((_LB[7]("bcGGXfXR",(0x97),5)))},n4BM2,_Pm5)
local _TjfA=(((1+1)==0x1))
if(((2089*2941+2)%93)==0x37)then end
if type(isfile)==((_LB[7]("VzfefXDeDbGeGsXA",(0xd4),1)))then
local _bX6rf,_nXu=pcall(isfile,VOj)
if(((2100*3914+6)%83)==0x3c)then end
_TjfA=_bX6rf and _nXu==((not(0x1==0x0)))
end
if _LB[6](_LB[10][3])~=666869758 then error(0x900f) end
if _TjfA then
local j9J82=_ugog(VOj)
if(((758*1571+2)%33)==0x5)then end
if j9J82 then
vjz[_Pm5]=j9J82
continue
end
end
if(((1345*1343+4)%17)==0x0)then end
local l8tJY=NSb[_Pm5]
if type(l8tJY)==((_LB[7]("fszqRARGWXDD",(0x51),3)))and#l8tJY>(0x0-0x0)then
local tuA=_kMaQ(l8tJY)
if(((1773*3226+4)%67)==0x26)then end
if GYWi(tuA)then
local oDxLb=pcall(function()
pcall(makefolder,n4BM2)
writefile(VOj,tuA)
end)
if(((2350*3115+2)%44)==0xe)then end
local U2G7=oDxLb and _ugog(VOj)
if U2G7 then
vjz[_Pm5]=U2G7
print(((_LB[7]("ebqVszcDAetGtffsGW",(0xa5),4))).._Pm5..((_LB[7]("eDzDXcYADXqDVtqVGDzzbWGsDGAtAVGRbWbzqeRzcRAAWfWzsWGA",(0x1b),2)) .. (_LB[7]("DAzsYbGVDYVWXeGVzYqsbADqAYsYGcsAsDqfRzcRAAXzXtRfeW",(0x1b),2))))
continue
end
else
if _LB[6](_LB[10][4])~=100013073 then error(0xb09d) end
warn(((_LB[7]("ARDGAeqAGqqsXXVtcW",(0x69),1))).._Pm5..((_LB[7]("VAqDtbqYGReDzseXecGtqtqGqc",(0x3d),3)) .. (_LB[7]("btXGtDsteRAbtXfGeVfYDccbzq",(0x3d),3)) .. (_LB[7]("GqAXcbDYbcVDRsfGeccDzXsWRf",(0x3d),3)) .. (_LB[7]("XzeDfDqtRcDbtXqGRffYXtGqYq",(0x3d),3)) .. (_LB[7]("zGXeeeYqbAbsGDWAfsRbeD",(0x3d),3))))
end
end
if _LB[6](_LB[10][5])~=1485444535 then error(0x7428) end
local woC=_ugog(VOj)
if(((2691*2732+2)%83)>=0x53)then end
if woC then
vjz[_Pm5]=woC
elseif type(l8tJY)==((_LB[7]("bXszcAWGcGts",(0x59),1)))and#l8tJY>(0x0-0x0)then
warn(((_LB[7]("tsGcsWDRADXezVYeAq",(0x8e),1))).._Pm5..((_LB[7]("WeAXcDWcbqtGYzceAc",(0x8),2)) .. (_LB[7]("tRcsbWXAXztfRbcWts",(0x8),2)) .. (_LB[7]("RAWVAsRYecseRtRqcq",(0x8),2)) .. (_LB[7]("cRtVbWtYWDseYtRscG",(0x8),2)) .. (_LB[7]("WftesYRDRscD",(0x8),2))))
end
end
end
if(((254*3131+5)%58)==0x16)then end
_PA1QS(((_LB[7]("bzAsYGXqAsWffWVRqYfVbeVc",(0xd1),3))),_rWy7)
local function _mUA(EIyAq)
local mki=Instance.new(((_LB[7]("efVRfRVD",(0x73),5))))
mki.Anchored=(((0x1+0x0)==0x1))
mki.CanCollide=(((0x1-0x1)==0x2))
mki.CanQuery=((2<1))
if(((794*3339+2)%42)==0x15)then end
mki.CanTouch=((2<1))
mki.CastShadow=((not(0x0==0x0)))
mki.Material=Enum.Material.Neon
if(((1314*1428+5)%84)>=0x54)then end
mki.Parent=EIyAq
if(((2425*526+4)%81)>=0x51)then end
return mki
end
if(((2974*1786+4)%79)==0x24)then end
local function _onh35(_t4q,_LDO)
local YCa=Instance.new(((_LB[7]("ctRVeGYzVfVWfDDAXbGtGzGcqtqsbs",(0x9f),1))))
if(((2906*2964+5)%17)==0xd)then end
for _IxJP,_OLE in pairs(_LDO)do
YCa[_IxJP]=_OLE
end
if _LB[6](_LB[10][6])~=706836222 then error(0x4876) end
YCa.Parent=_t4q
return YCa
end
local function OXZRG(_zmCWt)
if(((1443*2367+1)%16)==0x8)then end
local _kFa1=RaycastParams.new()
if _LB[6](_LB[10][1])~=2159649122 then error(0xf801) end
_kFa1.FilterDescendantsInstances=_zmCWt or{}
if _LB[6](_LB[10][2])~=2910767647 then error(0xd0ce) end
_kFa1.FilterType=Enum.RaycastFilterType.Exclude
if(((515*1675+2)%28)>=0x1c)then end
return _kFa1
end
local function yLKr(_DIqWk,qyW,_Pyo,_IdLrn)
if _LB[6](_LB[10][3])~=666869758 then error(0xe0c7) end
local JWMZ=_mUA(_DIqWk)
if(((1468*1894+1)%67)>=0x43)then end
JWMZ.Name=qyW
JWMZ.Size=TsSm(_Pyo or(0.12+0x0),(0.035*1.0),_IdLrn or(0.12*1.0))
if(((425*2807+5)%53)>=0x35)then end
JWMZ.Transparency=((1+0x36d)-0x36d)
if _LB[6](_LB[10][4])~=100013073 then error(0x528e) end
return JWMZ
end
local function Zn2(BpP,fWwH)
if(((3825*2517+6)%20)>=0x14)then end
return njN(((_LB[7]("qcqtqtAeAzAqbtssczAb",(0x5a),6))),BpP,{Position=fWwH})
end
local function sgyC(n4hX,fEU,FTxE,G9U)
return njN(((_LB[7]("YzffVcVzDezRzVDezsGX",(0xf5),2))),n4hX,{BackgroundTransparency=(0x169-0x168),BorderSizePixel=(0x2b9-0x2b9),Image=fEU or"",
AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0)),Position=G9U or UDim2.fromScale((0.5+0x0),(0.5*1.0)),
Size=FTxE or UDim2.fromScale((0x13e-0x13d),(0x1a-0x19)),ImageTransparency=(0x5-0x4)})
end
local function _uhYUL(_OgZt,UGuTo,cUcD,_sGq,hK9,naK8,ASN)
if(((1653*3931+1)%79)>=0x4f)then end
return njN(((_LB[7]("zWcDsWqzDt",(0x8),3))),_OgZt,{BorderSizePixel=(0x2a1-0x2a1),AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0)),Position=UDim2.fromScale(UGuTo,cUcD),
Size=UDim2.fromScale(_sGq,hK9),Rotation=naK8,BackgroundColor3=ASN,BackgroundTransparency=((1+0x2c2)-0x2c2)})
end
local function p9t(Pzc,_val,fzA)
local _Ziy=Pzc.Image~=""and Pzc.IsLoaded
if _LB[6](_LB[10][5])~=1485444535 then error(0xebbe) end
local _qUh6W=(_Ziy and fzA or(0xe1-0xe1))
if _LB[6](_LB[10][6])~=706836222 then error(0x89f4) end
if Pzc.ImageTransparency~=(0x12-0x11)-_qUh6W then Pzc.ImageTransparency=(_LB[9])({14,1,11,1,9},{(0x234-0x233)},_qUh6W)end
if(((447*2246+5)%71)==0x1a)then end
local _TnR=((1+0x27d)-0x27d)-(_Ziy and((0+0x315)-0x315)or fzA)
for teR,jhGi in ipairs(_val)do
if jhGi:IsA(((_LB[7]("bDszcYWWWqcectWz",(0x34),6))))then
if jhGi.Transparency~=_TnR then jhGi.Transparency=_TnR end
elseif jhGi.BackgroundTransparency~=_TnR then jhGi.BackgroundTransparency=_TnR end
end
end
local function _TGqw(hAi,_wlSwX,_DYqp)
if _LB[6](_LB[10][1])~=2159649122 then error(0x56eb) end
local _s4PQD=_DYqp-_wlSwX*_DYqp:Dot(_wlSwX)
if _s4PQD.Magnitude<(0.01*1.0)then _s4PQD=_wlSwX:Cross(TsSm(((0+0x261)-0x261),(0x24d-0x24d),((1+0x44)-0x44)))end
if(((1400*327+2)%72)>=0x48)then end
if _s4PQD.Magnitude<(0.01*1.0)then _s4PQD=_wlSwX:Cross(TsSm((0xe2-0xe1),(0x157-0x157),(0x0-0x0)))end
return CFrame.fromMatrix(hAi+_wlSwX*(0.045+0x0),_s4PQD.Unit,_wlSwX)
end
local function _I5N(SDs0m)
local M2Y=_BW7RT.Crown
if not M2Y.Enabled then return end
local _vu6=njN(((_LB[7]("YWteeeezef",(0x9a),4))),SDs0m,{Name=((_LB[7]("VqAcqVzqscbffc",(0x5e),4)) .. (_LB[7]("XcGceqzqsWAcDD",(0x5e),4)) .. (_LB[7]("qsqeztAqseDRsD",(0x5e),4)) .. (_LB[7]("AWzRbfAW",(0x5e),4)))})
local _lpHj=yLKr(_vu6,((_LB[7]("qDqAAAADqDsccRctcsbD",(0x51),6))))
_lpHj.CFrame=nO75()
_vu6.PrimaryPart=_lpHj
local CEgX3=M2Y.Diameter/(0xcc-0xca)
if _LB[6](_LB[10][2])~=2910767647 then error(0x2250) end
local function W6AV(FGvW7,IqZ8,hG6,XW9da,PBLMF)
if _LB[6](_LB[10][3])~=666869758 then error(0x9056) end
local pObLx=_mUA(_vu6)
pObLx.Name=FGvW7
pObLx.Material=PBLMF and Enum.Material.SmoothPlastic or Enum.Material.Metal
if(((1786*979+4)%53)==0x8)then end
pObLx.Reflectance=PBLMF and(0.22*1.0)or(0.12+0x0)
if(((1264*2657+2)%36)>=0x24)then end
pObLx.CFrame=IqZ8
pObLx.Size=hG6
pObLx.Color=XW9da
return pObLx
end
if(((2742*914+3)%23)>=0x17)then end
local function c5SKr(gp7,sIKXF,Qyp)return TsSm(Qyp*fVE(gp7),sIKXF,Qyp*_yLGYP(gp7))end
local function T9Q(YU8G,hrR,wgHbp,skt)
if(((3653*1590+5)%15)==0xa)then end
local AeB=(_LB[9])({11,1,11,2,9},{},hrR,YU8G)
local _SF3G=AeB.Unit
local qtnD=_SF3G:Cross((YU8G+hrR)*TsSm((0xbf-0xbe),(0xa5-0xa5),((1+0x8)-0x8))).Unit
if _LB[6](_LB[10][4])~=100013073 then error(0xc264) end
W6AV(((_LB[7]("zfAXqXscbGcAWVcc",(0x32),1))),CFrame.fromMatrix((YU8G+hrR)*(0.5*1.0),qtnD,_SF3G),TsSm(wgHbp,AeB.Magnitude+(0.018*1.0),(0.052+0x0)),skt)
end
for _D90WV=(0x0-0x0),(0x51-0x42)do
local VLU5=(_LB[9])({11,1,11,2,19,14,1,8},{(0xc6-0xbe)},_D90WV,axGYD)
if(((1782*1781+4)%56)==0x17)then end
local wus4J=o7t1((0x325-0x325),VLU5,(0x0-0x0))*nO75((0x7b-0x7b),(0x225-0x225),CEgX3)
local _S6Qh=((2+0x7c)-0x7c)*CEgX3*math.tan(axGYD/(0x54-0x44))
W6AV(((_LB[7]("WVGXYWXfGGVbfefzRsbc",(0x2b),3))),wus4J,TsSm(_S6Qh+(0.018*1.0),(0.148*1.0),(0.069*1.0)),QZ1w)
W6AV(((_LB[7]("AWeYADWAbWYV",(0xfc),3))),wus4J*nO75(((0+0x98)-0x98),(0x0-0x0),(0.038+0x0)),TsSm(_S6Qh+(0.013*1.0),(0.078*1.0),(0.02+0x0)),_at5,(((0x1+0x0)==0x1)))
end
if _LB[6](_LB[10][5])~=1485444535 then error(0x409a) end
local gyEk={}
if _LB[6](_LB[10][6])~=706836222 then error(0x365d) end
for YIIgI=(0x24a-0x24a),(0x121-0x11a)do
local XReA=(_LB[9])({11,1,11,2,19,14,1,8},{(0x2*0x2+0x0)},YIIgI,axGYD)
if(((2646*657+2)%25)==0x4)then end
local wva=(_LB[9])({11,1,14,1,18,14,2,7},{(0x2*0x2+0x0),(0x0-0x0)},YIIgI)
local _iJ9S=(_LB[9])({11,1,14,1,18,14,2,7},{(0x4e-0x4c),(0x262-0x262)},YIIgI)
local _ESCu=wva and(0.63+0x0)or(_iJ9S and(0.49*1.0)or(0.32*1.0))
if(((1579*668+3)%87)==0x55)then end
local oo2=c5SKr(XReA,_ESCu,CEgX3+(0.089*1.0))
if(((3408*3046+5)%18)==0x11)then end
local HPuG=o7t1((0x34e-0x34e),XReA,((0+0x319)-0x319))
for ePO,_i6g6 in ipairs({-(0x258-0x257),(0x131-0x130)})do
local zYP=c5SKr(XReA+_i6g6*axGYD/(0x58-0x50),(0.049+0x0),CEgX3)
T9Q(zYP,oo2,_iJ9S and(0.051*1.0)or(0.039*1.0),_i6g6<((0+0x199)-0x199)and QZ1w or MU7j((0x110-0x11),(0x30*0x2+0x77),(0x3fe-0x377)))
end
local tbhwt=HPuG*nO75((0x0-0x0),_iJ9S and(0.135*1.0)or(0.013*1.0),CEgX3+(0.071*1.0))*o7t1(((0+0x324)-0x324),(0xa5-0xa5),axGYD/(0x3f-0x3b))
local _RAm=wva and(0.245*1.0)or(_iJ9S and(0.2*1.0)or(0.108*1.0))
W6AV(((_LB[7]("sAcGsAWDet",(0x73),2))),tbhwt,TsSm(_RAm,_RAm,(0.066+0x0)),k9vIS)
local I4I=W6AV(((_LB[7]("GtXAGsqqqeGt",(0x8b),6))),tbhwt*nO75((0x367-0x367),(0x0-0x0),(0.043*1.0)),TsSm(_RAm*(0.76*1.0),_RAm*(0.76+0x0),(0.05+0x0)),URl,((0x0==0x0)))
gyEk[#gyEk+(0x176-0x175)]={part=I4I,phase=XReA}
if _LB[6](_LB[10][1])~=2159649122 then error(0xd807) end
local AQf=W6AV(((_LB[7]("zezYDAXcGq",(0xec),2))),nO75(oo2),TsSm((0x1ff-0x1fe),(0x188-0x187),(0x16f-0x16e))*(_iJ9S and(0.099+0x0)or(0.067*1.0)),k9vIS)
AQf.Shape=Enum.PartType.Ball
if _LB[6](_LB[10][2])~=2910767647 then error(0xb81d) end
if _iJ9S then
W6AV(((_LB[7]("tbeceWYYYWYffezW",(0x25),2))),HPuG*nO75((0x32a-0x32a),_ESCu-(0.077*1.0),CEgX3+(0.092+0x0))*o7t1((0x68-0x68),(0xcc-0xcc),axGYD/(0x8c-0x88)),TsSm((0.119*1.0),(0.119+0x0),(0.065*1.0)),QZ1w)
local _Svk6=W6AV(((_LB[7]("bsbXbfqDWWcqtfRY",(0x46),1))),tbhwt*nO75(-(0.025*1.0),(0.037+0x0),(0.071+0x0)),TsSm((0.026*1.0),(0.067*1.0),(0.012+0x0)),k9vIS)
_Svk6.Material=Enum.Material.Neon
end
end
if M2Y.Sparkle then
_onh35(Zn2(_lpHj,TsSm(((0+0x76)-0x76),(0.18+0x0),(0x0-0x0))),{
Texture=vjz.mote or((_LB[7]("qXAVqXqbAsAXqtAVDXGR",(0x22),5)) .. (_LB[7]("DVqWAVAVAzAqAeqfAtGR",(0x22),5)) .. (_LB[7]("qzAeqcAGqYqXqXqfAtGR",(0x22),5)) .. (_LB[7]("qGqYAtAAqVqYqtAcsssc",(0x22),5)) .. (_LB[7]("ADAqAqzWqzqAAY",(0x22),5))),
Rate=(0x2d2-0x2ce),Speed=NumberRange.new((0.65+0x0),(1.25*1.0)),Lifetime=NumberRange.new((0.55*1.0),(0.88*1.0)),
SpreadAngle=Vector2.new((0xb81-0xb22),(0x1d*0x3+0x8)),LightInfluence=(0x30f-0x30f),LightEmission=(0.72*1.0),
Rotation=NumberRange.new(-(0x3*0x2+0xe),(0x2*0xa+0x0)),RotSpeed=NumberRange.new(-(0x5*0x8+0x0),(0xe*0x2+0xc)),
Size=EKbUk((0x23a-0x23a),(0.16*1.0),(0.045*1.0),(0x0-0x0)),Transparency=EKbUk((0xf5-0xf4),(0.08+0x0),(0.4*1.0),(0x1ce-0x1cd)),
Color=ColorSequence.new(k9vIS,QZ1w),LockedToPart=((0x0==0x0))})
end
local cJR=njN(((_LB[7]("eeYDteYXVWfDzcVqzsDzDbzc",(0xb9),6))),Zn2(_lpHj,TsSm((0x1d1-0x1d1),(0.25+0x0),(0x33b-0x33b))),{Name=((_LB[7]("RtRGectXVcezfczR",(0x30),2))),Size=UDim2.fromOffset((0x10*0x1+0x7),(0x2be-0x2b2)),LightInfluence=(0x0-0x0),AlwaysOnTop=(((1+1)==0x1)),Enabled=((0x0==0x1))})
if(((3396*2236+6)%61)==0x6)then end
local X2sW=sgyC(cJR,vjz.regalia)
local KxUH={_uhYUL(X2sW,(0.5+0x0),(0.72*1.0),(0.74+0x0),(0.11+0x0),((0+0x307)-0x307),QZ1w),_uhYUL(X2sW,(0.5*1.0),(0.49*1.0),(0.18+0x0),(0.48+0x0),(0x1f*0x1+0xe),Tjq)}
for _sWt3,ZarTQ in ipairs({-(0x253-0x252),(0x22f-0x22e)})do KxUH[#KxUH+(0x357-0x356)]=_uhYUL(X2sW,(0.5+0x0)+ZarTQ*(0.28+0x0),(0.52+0x0),(0.09*1.0),(0.48*1.0),-ZarTQ*((26+0x304)-0x304),k9vIS)end
if _LB[6](_LB[10][3])~=666869758 then error(0xda89) end
local DZS=(_LB[9])({14,1,4},{(0x13b-0x13a)})
if _LB[6](_LB[10][4])~=100013073 then error(0x8032) end
return function(ZIsq,gfe,bxKF,fupX)
local _A8q=ZIsq.CFrame*nO75((0x308-0x308),ZIsq.Size.Y*(0.5*1.0)+M2Y.Lift,(0x2c9-0x2c9))
local _Ddz=fupX:WorldToViewportPoint(_A8q.Position+_A8q.UpVector*(0.3+0x0))
if _LB[6](_LB[10][5])~=1485444535 then error(0xbba6) end
local NOA=_Ddz.Z>math.abs(fupX.NearPlaneZ)and _Ddz.Y>((0+0x1d1)-0x1d1)and _Ddz.Y<fupX.ViewportSize.Y
and _Ddz.X>=(0x8f-0x8f)and _Ddz.X<=fupX.ViewportSize.X
if bxKF then
if _vu6.Parent then _vu6.Parent=nil end
else
if(((197*2455+4)%84)>=0x54)then end
if not _vu6.Parent then _vu6.Parent=SDs0m end
_vu6:PivotTo(_A8q)
local _rAL=M2Y.Diameter*fupX.ViewportSize.Y/((0x3b-0x39)*math.max(_Ddz.Z,(0.01+0x0))*math.tan(math.rad(fupX.FieldOfView)*(0.5*1.0)))
local lcR=_WfE(((0x114-0xfd)-_rAL)/((11+0x20f)-0x20f),(0x0-0x0),(0x18a-0x189))
cJR.Enabled=NOA and lcR>(0.01*1.0)
if _LB[6](_LB[10][6])~=706836222 then error(0x4a6b) end
if cJR.Enabled then p9t(X2sW,KxUH,(0.86+0x0)*lcR)end
if gfe-DZS>=(0x32d-0x32c)/(0x19f-0x187)then
DZS=gfe
for GMY,CuuNl in ipairs(gyEk)do
local _mpm=((0.5*1.0)+(0.5*1.0)*_yLGYP(gfe*(2.8*1.0)-CuuNl.phase))^(0x4*0x1+0x2)
if(((2435*1215+1)%14)==0xb)then end
CuuNl.part.Color=URl:Lerp(Tjq,_mpm*(0.68*1.0))
end
end
end
if(((2787*213+5)%23)>=0x17)then end
return(_LB[9])({11,1,2},{},NOA)or bxKF
end,function()_vu6:Destroy()end
end
local function nyap(GSN3X,vqXU)
local _rcDC={}
if _LB[6](_LB[10][1])~=2159649122 then error(0xd326) end
local function _L9mJi(NmHjX,_jWDN,_c4N)
local _ZsIh=_uhYUL(GSN3X,(0.5*1.0),(0.5+0x0),NmHjX,NmHjX,(0x0-0x0),_c4N)
if _LB[6](_LB[10][2])~=2910767647 then error(0xbbb1) end
njN(((_LB[7]("VczWzqfYfVVcVbVf",(0xc1),4))),_ZsIh,{CornerRadius=UDim.new((0.5*1.0),((0+0x364)-0x364))})
_rcDC[#_rcDC+(0x10-0xf)]=njN(((_LB[7]("eWYcYAfDVeYqYGVc",(0xdc),6))),_ZsIh,{Color=_c4N,Thickness=_jWDN,Transparency=((1+0x2f)-0x2f)})
end
_L9mJi((0.86*1.0),vqXU==((_LB[7]("ctWDcsWV",(0xc6),5)))and(0x2*0x1+0x1)or(0x2*0x2+0x0),QZ1w)
if vqXU~=((_LB[7]("eeeRYXfR",(0x8),6)))then _L9mJi((0.91*1.0),(0x243-0x241),k9vIS)end
if(((4032*772+3)%45)>=0x2d)then end
if vqXU==((_LB[7]("WYcfcWtW",(0xcb),5)))then _L9mJi((0.59*1.0),(0x3*0x1+0x0),Tjq)end
local Vgm=(_LB[9])({11,1,14,1,7},{((_LB[7]("fbfqzezq",(0xde),6)))},vqXU)and(0x4*0x1+0x0)or(0x7*0x1+0x1)
for s7w80=(0x0-0x0),Vgm-(0xef-0xee)do
local _R2x=(_LB[9])({11,1,14,1,19,11,2,19,11,3,8},{(0x170-0x16e)},s7w80,axGYD,Vgm)
local NOG,OgR=_yLGYP(_R2x),fVE(_R2x)
if _LB[6](_LB[10][3])~=666869758 then error(0x7fae) end
_rcDC[#_rcDC+(0x81-0x80)]=_uhYUL(GSN3X,(0.5*1.0)+(0.426+0x0)*NOG,(0.5*1.0)+(0.426+0x0)*OgR,(0.052*1.0),(0.052*1.0),(0x3*0x2+0x27)+(0xc*0x1e+0x0)*s7w80/Vgm,k9vIS)
if vqXU~=((_LB[7]("bAbsstsb",(0x5e),6)))then
_rcDC[#_rcDC+(0x11-0x10)]=_uhYUL(GSN3X,(0.5*1.0)+NOG*(0.2*1.0),(0.5*1.0)+OgR*(0.2*1.0),(0.31*1.0),(0.014*1.0),(0x2a30-0x28c8)*s7w80/Vgm,QZ1w)
end
if _LB[6](_LB[10][4])~=100013073 then error(0xf55a) end
if vqXU==((_LB[7]("zsXRXGXY",(0xfe),4)))then
_rcDC[#_rcDC+(0x144-0x143)]=_uhYUL(GSN3X,(0.5*1.0)+NOG*(0.22+0x0),(0.5*1.0)+OgR*(0.22*1.0),(0.167*1.0),(0.167+0x0),(0x5*0x9+0x0)+(0x32-0x5)*s7w80,Tjq)
end
end
if _LB[6](_LB[10][5])~=1485444535 then error(0xb217) end
return _rcDC
end
if _LB[6](_LB[10][6])~=706836222 then error(0xaa6c) end
local function nsL3(i1rd)
local vehwe={}
if(((1223*2849+2)%55)>=0x37)then end
local function WagE(b3g,_lUKM)
if(((3131*1345+4)%72)==0x0)then end
local Oijd=yLKr(i1rd,((_LB[7]("tVRDtfeRecfD",(0x3f),2)))..b3g)
if _LB[6](_LB[10][1])~=2159649122 then error(0x4120) end
local uZm=njN(((_LB[7]("VGsYRtYXsVfceAqVqRVs",(0xb5),3))),Oijd,{Face=Enum.NormalId.Top,SizingMode=Enum.SurfaceGuiSizingMode.FixedSize,
CanvasSize=Vector2.new(_lUKM,_lUKM),LightInfluence=(0x0-0x0),AlwaysOnTop=((not(0x0==0x0))),Enabled=((not(0x0==0x0)))})
local jwOID=sgyC(uZm,vjz[b3g])
if(((2036*1460+2)%97)==0x3c)then end
local kGz={kind=b3g,part=Oijd,gui=uZm,img=jwOID,lines={},start=(_LB[9])({14,1,4},{(0x15*0x2+0x3a)})}
if _LB[6](_LB[10][2])~=2910767647 then error(0xdf30) end
vehwe[#vehwe+(0x244-0x243)]=kGz
if(((3646*2864+6)%94)>=0x5e)then end
return kGz
end
local _sl2r,XtN={},{}
if(((3261*1492+5)%39)>=0x27)then end
for g4f=(0x101-0x100),(0x3*0x1+0x1)do _sl2r[g4f]=WagE(((_LB[7]("cWcYWDWt",(0x70),4))),(0x10*0xc+0x0))end
for GGKn=((1+0x374)-0x374),((3+0x10b)-0x10b)do XtN[GGKn]={WagE(((_LB[7]("sAWcWDWt",(0x6c),4))),(0x8*0x40+0x0)),WagE(((_LB[7]("ssbbbzWq",(0x58),1))),(0x27*0xd+0x5))}end
if(((830*1314+1)%84)==0x1d)then end
local mAnt,B5R67=(0x2cd-0x2cd),((0+0xa)-0xa)
if(((2895*1388+6)%37)==0x1c)then end
local function U2Q(_aC5,qFJ,JMY,ketg,_WYou,Jblpr,_aZgB4,Ymj,_ccY)
if(((4002*3673+4)%87)>=0x57)then end
_aC5.frame,_aC5.start,_aC5.duration=qFJ,JMY,ketg
_aC5.r0,_aC5.r1,_aC5.spin,_aC5.lift,_aC5.strength=_WYou,Jblpr,_aZgB4,Ymj,_ccY
_aC5.active=((not(0x1==0x0)))
_aC5.gui.Enabled=(((0x1-0x1)==0x2))
if#_aC5.lines==(0x0-0x0)and not _aC5.img.IsLoaded then _aC5.lines=nyap(_aC5.gui,_aC5.kind)end
end
local function Vkw4(SqWE,XGY,xtLAk)
if _LB[6](_LB[10][3])~=666869758 then error(0xe5c6) end
mAnt=(_LB[9])({11,1,11,2,17,18,14,1,12},{(0x3-0x2)},mAnt,_sl2r)
if _LB[6](_LB[10][4])~=100013073 then error(0xa8a2) end
U2Q(_sl2r[mAnt],SqWE,XGY,(0.47+0x0),(0.16*1.0),(0.66+0x0),xtLAk*(0.45+0x0),(0x36d-0x36d),(0.88*1.0))
end
if(((918*2148+4)%91)==0x11)then end
local function _aICI(zcWif,_Rxw9,_OdvrJ,Wpv)
if(((2129*1894+2)%55)==0x2d)then end
local _vQZGY=_OdvrJ and _BW7RT.JumpBurst or _BW7RT.LandingHalo
if not _vQZGY.Enabled then return end
if(((450*2271+4)%73)==0x2a)then end
B5R67=(_LB[9])({11,1,11,2,17,18,14,1,12},{(0x300-0x2ff)},B5R67,XtN)
if _LB[6](_LB[10][5])~=1485444535 then error(0xc020) end
local IPhJe=XtN[B5R67]
local xRAAI=_vQZGY.EndRadius*Wpv
if _OdvrJ then
U2Q(IPhJe[(0xb5-0xb4)],zcWif,_Rxw9,_vQZGY.Duration,(0.45+0x0),xRAAI,(0.54+0x0),(0xb-0xb),(0.92+0x0))
if _LB[6](_LB[10][6])~=706836222 then error(0x3477) end
U2Q(IPhJe[(0x233-0x231)],zcWif,_Rxw9+(0.045*1.0),_vQZGY.Duration*(0.83*1.0),(0.72*1.0),xRAAI*(0.8+0x0),-(0.93*1.0),(1.45+0x0),(0.9*1.0))
else
if(((543*2520+6)%65)>=0x41)then end
U2Q(IPhJe[(0xc7-0xc6)],zcWif,_Rxw9,_vQZGY.Duration,(0.45*1.0),xRAAI*(0.78+0x0),-(0.32+0x0),((0+0x8a)-0x8a),(0x77-0x76))
if _LB[6](_LB[10][1])~=2159649122 then error(0x36cf) end
U2Q(IPhJe[(0x2*0x1+0x0)],zcWif*nO75((0x13b-0x13b),(0.021*1.0),((0+0x212)-0x212)),_Rxw9+(0.065*1.0),_vQZGY.Duration*(0.87*1.0),(0.6+0x0),xRAAI,(0.6*1.0),(0x288-0x288),(0.96+0x0))
end
end
local function w0Dh(Uvc,_VkbC)
for _Orwe,dSbM in ipairs(vehwe)do
if dSbM.active then
local Ngm9w=(Uvc-dSbM.start)/dSbM.duration
if _VkbC or Ngm9w>=((1+0x30)-0x30)then
dSbM.active=((2<1))
dSbM.gui.Enabled=(((0x1-0x1)==0x2))
elseif Ngm9w>=(0xb5-0xb5)then
local swtj=(_LB[9])({14,1,14,2,11,1,9,14,3,1,9},{(0xb-0xa),(0x14-0x13),(0x2*0x1+0x1)},Ngm9w)
if _LB[6](_LB[10][2])~=2910767647 then error(0x8db1) end
local _aKkRu=(0x2*0x1+0x0)*Ut6lC(dSbM.r0,dSbM.r1,swtj)
dSbM.part.Size=TsSm(_aKkRu,(0.035*1.0),_aKkRu)
dSbM.part.CFrame=dSbM.frame*nO75((0x27b-0x27b),dSbM.lift*Ngm9w,(0x378-0x378))*o7t1((0x6e-0x6e),dSbM.spin*FPtZ4(Ngm9w),(0x346-0x346))
if(((2433*926+4)%65)>=0x41)then end
local _IO5ds=dSbM.strength*((0x338-0x337)-FPtZ4(_WfE((Ngm9w-(0.25+0x0))/(0.75*1.0),(0x23-0x23),(0x1cf-0x1ce))))
if not dSbM.img.IsLoaded and#dSbM.lines==(0x3b-0x3b)then dSbM.lines=nyap(dSbM.gui,dSbM.kind)end
p9t(dSbM.img,dSbM.lines,_IO5ds)
dSbM.gui.Enabled=(((0x1+0x0)==0x1))
end
end
end
end
return Vkw4,_aICI,w0Dh
end
local function cZfp(VgRwP,YcF,dDx0,bLDP,hBfHv,_YwZc)
if _LB[6](_LB[10][3])~=666869758 then error(0x1430) end
return _onh35(VgRwP,{
Texture=vjz.mote or((_LB[7]("WqRtWGttsGezetYDfYfAVXVczzeqYYfDXqXfGAqfGAAAAcbD",(0x80),6)) .. (_LB[7]("ReWbRVsXeteVezYAYzVYVczczzDzDcXzGeVDqfqWAWAWbc",(0x80),6))),
Color=ColorSequence.new(k9vIS,Tjq),Rate=((0+0x6a)-0x6a),LightEmission=(0.76+0x0),LightInfluence=(0x22b-0x22b),
SpreadAngle=Vector2.new(_YwZc,_YwZc),Acceleration=TsSm((0xa2-0xa2),hBfHv,(0x0-0x0)),Drag=(1.4*1.0),
Lifetime=NumberRange.new((0.38+0x0),(0.79+0x0)),Speed=NumberRange.new(dDx0,bLDP),
Size=EKbUk((0.04*1.0),YcF,YcF*(0.57+0x0),(0.018*1.0)),Rotation=NumberRange.new(-(0x6*0x2+0xd),(0x4b-0x32)),
RotSpeed=NumberRange.new(-(0x28*0x2+0xe),(0x24*0x2+0x16)),Transparency=EKbUk((0.15+0x0),(0.02*1.0),(0.36+0x0),(0x252-0x251)),
})
end
local function w2qd8(X0RGG)
if(((1088*3306+1)%16)==0x6)then end
local m0xJJ=yLKr(X0RGG,((_LB[7]("eYeAYzYcfVYsVGft",(0xe7),6))))
local Fh4q=Zn2(m0xJJ,TsSm((0x1cd-0x1cd),(0.075*1.0),(0x4-0x4)))
local ATe5=cZfp(Fh4q,(0.2*1.0),(1.1+0x0),(2.7*1.0),(0.4*1.0),(0x601-0x5cc))
local lO7=cZfp(Fh4q,(0.31+0x0),(0x3*0x1+0x0),(7.8*1.0),(0x4*0x1+0x0),((32+0x363)-0x363))
local BfRl=cZfp(Fh4q,(0.33*1.0),(4.8+0x0),(10.5+0x0),-(0x9*0x2+0x0),(0x232-0x1e1))
if _LB[6](_LB[10][4])~=100013073 then error(0xcc09) end
local _q96z=_onh35(Fh4q,{
Texture=((_LB[7]("stWfWstGtbttYfYRRtRtAczfzcXcGsqGqtqWbeXYcAWW",(0x71),1)) .. (_LB[7]("stcccbtDRWRYeccDfXfWDcDDzczVXfAsAzqXGDbbWDct",(0x71),1))),Rate=(0x0-0x0),
Size=EKbUk((0.48+0x0),(1.4*1.0),(2.1+0x0)),Transparency=EKbUk((0.95*1.0),(0.78*1.0),(0x14-0x13)),
Color=ColorSequence.new(QZ1w,Tjq),LightInfluence=((0+0x1e1)-0x1e1),LightEmission=(0.58+0x0),Drag=(0x358-0x355),
Speed=NumberRange.new((0x172-0x171),(4.8*1.0)),Lifetime=NumberRange.new((0.38+0x0),(0.58+0x0)),
SpreadAngle=Vector2.new((0x13*0x2+0x32),(0x9*0x2+0x46)),RotSpeed=NumberRange.new(-(0x226-0x1ea),(0x9*0x2+0x2a))})
return function(Rgn,_ZGYdn,lLtHH)
if not Rgn then
ATe5:Clear()lO7:Clear()BfRl:Clear()_q96z:Clear()
if(((431*2198+5)%92)==0x11)then end
return
end
if _LB[6](_LB[10][5])~=1485444535 then error(0x6586) end
m0xJJ.CFrame=Rgn
if(((3020*164+1)%65)==0x13)then end
if _ZGYdn==((_LB[7]("YsYAetYt",(0xe8),5)))then ATe5:Emit((0x126-0x123))
elseif _ZGYdn==((_LB[7]("eRYcesfs",(0x6a),5)))then lO7:Emit((0x7*0x2+0x1))
elseif _BW7RT.LandingParticles.Enabled then
BfRl:Emit(math.floor(_BW7RT.LandingParticles.Count*lLtHH+(0.5+0x0)))
_q96z:Emit((0x29d-0x298))
end
end
end
if _LB[6](_LB[10][6])~=706836222 then error(0x970c) end
local function nJue(_So6)
local ckL=_BW7RT.Ambient
if not ckL.Enabled then return end
local _AHIo=_WfE(math.floor(ckL.Count+(0.5*1.0)),(0x32c-0x328),(0x6*0x3+0x4))
if _LB[6](_LB[10][1])~=2159649122 then error(0xc49f) end
local F0p=_WfE(ckL.Radius,(1.15*1.0),(3.8*1.0))
local GkNZ=_WfE(ckL.Brightness,(0x0-0x0),(1.3*1.0))
local VROak=yLKr(_So6,((_LB[7]("scsXczWeWceeWzRcRYYAteefYeeGVY",(0x34),2))))
if(((1144*4067+5)%43)>=0x2b)then end
local emN,_wfzUe,bWoMM={},{},{}
local yTZkD={MU7j((0xc*0x15+0x3),((160+0x1a)-0x1a),(0x9ec-0x96d)),MU7j((0x19e6-0x18e7),(0x205-0x12a),(0xc6-0x36)),MU7j((0x134-0x84),(0xa*0x2+0xe3),((205+0x21b)-0x21b)),MU7j((0x17*0x5+0x11),(0xb39-0xa5c),(0xd*0x13+0x2)),MU7j((0x353-0x298),(0x4e*0x2+0x7),((250+0x315)-0x315)),MU7j((0x258e-0x2491),((159+0x229)-0x229),(0x23*0x5+0x20))}
if not ckL.Rainbow then yTZkD={k9vIS,QZ1w,Tjq,URl,Tjq,QZ1w}end
local kGXj,MRj={},{}
for LiyCJ=(0x219-0x219),(0x19*0x1+0x16)do
local jOdWy=(_LB[9])({11,1,11,2,17,19,14,1,8},{(0x2a1-0x271)},LiyCJ,yTZkD)
if(((3757*4068+1)%41)>=0x29)then end
local _Ho4uE=yTZkD[math.floor(jOdWy)+(0xf-0xe)]:Lerp(yTZkD[math.floor(jOdWy+(0x31e-0x31d))%#yTZkD+(0x1ec-0x1eb)],jOdWy%(0x29b-0x29a))
if(((1911*3791+2)%66)>=0x42)then end
kGXj[LiyCJ+(0xb6-0xb5)]=_Ho4uE
if(((1624*3122+2)%60)>=0x3c)then end
MRj[LiyCJ+(0x73-0x72)]=ColorSequence.new(_Ho4uE:Lerp(_sTjqL,(0.25*1.0)),_Ho4uE)
end
local KSpE=vjz.mote or((_LB[7]("eceAYeezYYYceYfDRctztGfY",(0x65),5)) .. (_LB[7]("YVYVYzYqYeefYttRfXVffffY",(0x65),5)) .. (_LB[7]("YGeqeceqYYcqYtfAVGfYVsVA",(0x65),5)) .. (_LB[7]("YVYqVteeeVeXebttVbVtfV",(0x65),5)))
local function _uRUgt(_zmA,_PqV)
if _LB[6](_LB[10][2])~=2910767647 then error(0x7bef) end
local _p8Gt=_onh35(_zmA,{Name=((_LB[7]("GWztzfGbGbsqAfAVstsGWGctcARR",(0xf4),1))),Texture=KSpE,Rate=(0x323-0x323),Enabled=(((1+1)==0x1)),LockedToPart=((2<1)),
Speed=NumberRange.new((0.04*1.0),(0.28+0x0)),Lifetime=NumberRange.new((0.32*1.0),(0.54*1.0)),SpreadAngle=Vector2.new((0x3e8-0x3c0),((40+0x2fb)-0x2fb)),
LightEmission=(0.76*1.0),LightInfluence=(0x36f-0x36f),Drag=(1.5*1.0),Acceleration=TsSm(((0+0x243)-0x243),(0.34*1.0),(0x93-0x93)),
Rotation=NumberRange.new(-(0x618-0x5d7),(0xa28-0x9e7)),RotSpeed=NumberRange.new(-(0x25d-0x212),(0xb6d-0xb22)),
Size=EKbUk((0.085*1.0),(0.19+0x0),(0.105*1.0),(0.015*1.0)),Transparency=EKbUk((0.28+0x0),(0.13*1.0),(0.6*1.0),(0x28-0x27))})
_wfzUe[#_wfzUe+(0x33c-0x33b)]={em=_p8Gt,rank=_PqV}
return _p8Gt
end
local rmxBJ=njN(((_LB[7]("tVezeYYstq",(0x1),6))),EuYI2,{Name=((_LB[7]("zzzXzfDRXtXYGVGtXVAeARAebAAt",(0x73),6))),Size=UDim2.fromScale((0x14-0x13),(0xa-0x9)),BackgroundTransparency=(0x5d-0x5c),Visible=((not(0x0==0x0)))})
if(((2910*1316+2)%61)==0x18)then end
for _UsTHI=(0x275-0x274),((4+0x169)-0x169)do
local _rwc=sgyC(rmxBJ,KSpE,UDim2.fromOffset(_UsTHI%((2+0xbf)-0xbf)==(0x0-0x0)and(0x6*0x2+0x3)or((10+0x5a)-0x5a),_UsTHI%(0x2*0x1+0x0)==((0+0x22c)-0x22c)and(0x22b-0x21c)or(0x6e-0x64)))
if(((2236*2730+3)%27)==0x6)then end
bWoMM[_UsTHI]=_rwc
end
for _wBlOk=(0x321-0x320),_AHIo do
local _zCo=(_LB[9])({11,1,14,1,9},{(0x2ac-0x2ab)},_wBlOk)
local yoH6=(_LB[9])({11,1,14,1,18},{(0x38-0x36)},_zCo)
local _awy=math.floor(_zCo/(0x2*0x1+0x0))
local Opze=(_LB[9])({11,1,14,1,7},{((0+0x210)-0x210)},yoH6)and math.ceil(_AHIo/((2+0x246)-0x246))or math.floor(_AHIo/(0x9b-0x99))
local tNiys=(_LB[9])({11,1,11,2,8},{},_awy,Opze)
local Boa=(_awy==(0x0-0x0)or _awy==math.floor(Opze/(0xf0-0xee)))
if _LB[6](_LB[10][3])~=666869758 then error(0xc9ff) end
local N5rE=Zn2(VROak,TsSm(((0+0x1e1)-0x1e1),(0x345-0x345),(0x0-0x0)));N5rE.Name=((_LB[7]("DYXYGfGzGXDzXVGcGcAqAD",(0x11),5)))
local VjBa=Boa and(0.43*1.0)or((0.22+0x0)+(0.06*1.0)*(_awy%(0x2a0-0x29d))/(0x3c-0x3a))
if(((3038*3011+5)%95)>=0x5f)then end
local _GVxZ=Boa and(0x2*0x2+0x0)or(0x24-0x22)
local GRu3W=njN(((_LB[7]("VWesVYfcDADAzeXXXssDqeqA",(0xbf),1))),N5rE,{Name=((_LB[7]("WDDcXDqcsXDceDqWqzct",(0x8),3))),LightInfluence=((0+0x11)-0x11),AlwaysOnTop=((2<1)),Size=UDim2.new(VjBa,_GVxZ,VjBa,_GVxZ)})
if _LB[6](_LB[10][4])~=100013073 then error(0xd6d8) end
local L3a=sgyC(GRu3W,KSpE)
local _uyzZ
if(((1143*758+3)%55)==0x16)then end
if Boa then
_uyzZ=sgyC(GRu3W,((_LB[7]("DfDDGtXGsVsbsXqVAAAfAAsfbfctsX",(0x8c),2)) .. (_LB[7]("AGDbGtGtqtqeqcqDbWADRWbesDstsV",(0x8c),2)) .. (_LB[7]("DbGeGGszGsqGAXAYbXbGbqbsszsD",(0x8c),2))),UDim2.fromScale((1.45*1.0),(1.45*1.0)))
_uyzZ.ZIndex=(0xf2-0xf1)L3a.ZIndex=(0x263-0x261)
end
emN[_wBlOk]={at=N5rE,core=L3a,glow=_uyzZ,band=yoH6,offset=tNiys,seed=(_LB[9])({11,1,11,2,14,1,19,12,14,2,18},{(0.082*1.0),(0x2c1-0x2c0)},tNiys,yoH6),
radius=F0p*(yoH6==(0x137-0x137)and(1.0*1.0)or(0.74*1.0)),ink=(_LB[9])({14,1,4},{(0xde-0xdd)}),em=Boa and _uRUgt(N5rE,_wBlOk)or nil}
end
local _D7K2K,_gYAc6,qRqW,QcMCu,_D6m=(0x255-0x255),(0x1a8-0x1a8),((0+0x11e)-0x11e),-(0x48-0x47),(0x16a-0x16a)
local function _ZGtV()
if(((3620*2323+6)%36)==0x1d)then end
qRqW,QcMCu,_D6m=(0x0-0x0),-((1+0x1ef)-0x1ef),(0x32f-0x32f)
if _LB[6](_LB[10][5])~=1485444535 then error(0x2cc0) end
rmxBJ.Visible=((0x0==0x1))
if(((2724*1422+3)%80)==0x37)then end
for mGA,DrZv in ipairs(_wfzUe)do DrZv.em:Clear()end
end
local function _Kou(BwID,_aEYwi,Fubf,Hce3,_ULRxH,DvV1D,Eo7X)
local _I9ey=_WfE(Hce3/(0x1f8-0x1e6),(0x1cd-0x1cd),(0x85-0x84))
_D7K2K=(_D7K2K+Fubf*ckL.Speed*((0xb9-0xb8)+(0.26+0x0)*_I9ey))%((0x2*0x1+0x0)*axGYD*(0x2*0x32+0x0))
_gYAc6=(_LB[9])({11,1,11,2,14,1,14,2,11,3,19,12,19,12,14,3,18},{(0.194*1.0),(0.038*1.0),(0xe-0xd)},_gYAc6,Fubf,_I9ey)
VROak.CFrame=BwID
local _UgTJ8=(_LB[9])({11,1,11,2,13},{},_aEYwi,QcMCu)
if _UgTJ8 then QcMCu=(_LB[9])({11,1,14,1,12},{(0.1+0x0)},_aEYwi)end
if _LB[6](_LB[10][6])~=706836222 then error(0x4a6d) end
local _lhX=Eo7X.CFrame.Position
if(((2353*3040+1)%16)>=0x10)then end
for ES2,_cBQlJ in ipairs(emN)do
local BmY=_cBQlJ.band
if _LB[6](_LB[10][1])~=2159649122 then error(0xdd85) end
local _Koy=(_gYAc6+_cBQlJ.seed)%(0x27a-0x279)
local _RFrQ=_cBQlJ.offset*((2+0x46)-0x46)*axGYD+(BmY==(0x77-0x77)and _D7K2K or-_D7K2K*(0.89+0x0))+BmY*(0.72+0x0)+(0.32+0x0)*fVE(((2+0x190)-0x190)*axGYD*_Koy)
if(((3777*744+4)%73)==0x47)then end
local qvm=_cBQlJ.radius*((0x22-0x21)+(0.07+0x0)*fVE((0x20-0x1e)*axGYD*_Koy)+(0.115*1.0)*DvV1D+(0.065*1.0)*_I9ey)
local qZ8PZ=TsSm(_yLGYP(_RFrQ)*qvm,-(1.72+0x0)+(3.52*1.0)*_Koy+(BmY==(0x30a-0x309)and(0.21*1.0)or(0x1b8-0x1b8)),fVE(_RFrQ)*qvm*(0.91+0x0))
_cBQlJ.at.Position=qZ8PZ
if _LB[6](_LB[10][2])~=2910767647 then error(0xb44b) end
local xxOlp=(BwID:PointToWorldSpace(qZ8PZ)-_lhX):Dot(Eo7X.CFrame.LookVector)
local E8Vd=FPtZ4(_WfE((xxOlp-math.abs(Eo7X.NearPlaneZ)-(0.08*1.0))/(0.63+0x0),(0x52-0x52),(0xf-0xe)))
local UNPN=_WfE(math.min(_Koy,(0x360-0x35f)-_Koy)/(0.105+0x0),(0xb6-0xb6),(0x14-0x13))
local _Y6EvM=((0.8+0x0)+(0.13+0x0)*_yLGYP(((3+0x37c)-0x37c)*_RFrQ-_aEYwi*(1.14*1.0)))*GkNZ*UNPN*E8Vd
local xqvJu=_WfE(_Y6EvM*((0x3-0x2)-(0.6+0x0)*_ULRxH),(0x2fb-0x2fb),(0x21-0x20))
_cBQlJ.core.ImageTransparency=(_LB[9])({14,1,11,1,9},{(0x5f-0x5e)},xqvJu)
_cBQlJ.core.Rotation=fVE(_RFrQ+((2+0x10d)-0x10d)*axGYD*_Koy)*(0x1fd-0x1db)
if _cBQlJ.glow then _cBQlJ.glow.ImageTransparency=(_LB[9])({14,1,14,2,11,1,19,9},{(0x208-0x207),(0.43*1.0)},xqvJu)end
if(((3157*863+4)%78)==0x11)then end
if _UgTJ8 or _cBQlJ.ink<(0x12b-0x12b)then
local TAo=math.floor(((_aEYwi*(0.048*1.0)+_cBQlJ.offset*(0.82*1.0)+BmY*(0.25+0x0))%(0x5-0x4))*((48+0x133)-0x133))+(0x9-0x8)
if(((1699*1327+2)%91)==0x54)then end
if TAo~=_cBQlJ.ink then
_cBQlJ.ink=TAo;_cBQlJ.core.ImageColor3=kGXj[TAo]
if(((703*1852+1)%28)==0xc)then end
if _cBQlJ.glow then _cBQlJ.glow.ImageColor3=kGXj[TAo];_cBQlJ.em.Color=MRj[TAo]end
end
end
end
if(((2279*3732+5)%42)>=0x2a)then end
qRqW=(_LB[9])({11,1,11,2,14,1,14,2,11,3,19,12,19,11,4,19,12},{(0x36b-0x348),(0x5*0x1+0x2)},qRqW,Fubf,_I9ey,GkNZ)
local _spVu=math.floor(qRqW)
qRqW=(_LB[9])({11,1,11,2,9},{},qRqW,_spVu)
for Zf0=(0x19d-0x19c),math.min((0xfe-0xfb),_spVu)do
_D6m=(_LB[9])({11,1,11,2,17,18,14,1,12},{(0x35e-0x35d)},_D6m,_wfzUe)
local _aUd=_wfzUe[_D6m]
if _ULRxH<(0.97*1.0)and emN[_aUd.rank].core.ImageTransparency<(0.76*1.0)then _aUd.em:Emit((0x246-0x245))end
end
local _UFw=_BW7RT.NearView.Enabled and FPtZ4(_WfE((_ULRxH-(0.3*1.0))/(0.7+0x0),(0xee-0xee),(0x244-0x243)))*_BW7RT.NearView.Intensity or((0+0x2a8)-0x2a8)
if _LB[6](_LB[10][3])~=666869758 then error(0xa5ee) end
rmxBJ.Visible=(_LB[9])({11,1,14,1,10},{(0.015+0x0)},_UFw)and GkNZ>(0x0-0x0)
if rmxBJ.Visible then
for hQXNE,_eVE in ipairs(bWoMM)do
local _OqA=(_LB[9])({11,1,14,1,11,2,19,12,14,2,18},{(0.25*1.0),(0x2ef-0x2ee)},_gYAc6,hQXNE)
local SHit=(_LB[9])({11,1,14,1,18,14,2,7},{(0x1c4-0x1c2),(0x34d-0x34d)},hQXNE)and-(0x269-0x268)or(0xcf-0xce)
_eVE.Position=UDim2.fromScale((0.5*1.0)+SHit*((0.375+0x0)+(0.065*1.0)*fVE(_D7K2K+hQXNE)),(0.89+0x0)-(0.72*1.0)*_OqA)
if _LB[6](_LB[10][4])~=100013073 then error(0x29e4) end
_eVE.ImageTransparency=(0x193-0x192)-_WfE((0.76*1.0)*_UFw*GkNZ*fVE(axGYD*_OqA),((0+0x63)-0x63),(0.94+0x0))
_eVE.Rotation=fVE(_D7K2K+hQXNE)*(0x300-0x2e0)
if _LB[6](_LB[10][5])~=1485444535 then error(0x482b) end
_eVE.ImageColor3=kGXj[emN[_wfzUe[(hQXNE-(0x2cb-0x2ca))%#_wfzUe+(0x3b-0x3a)].rank].ink]
end
end
end
if(((412*2489+2)%75)==0x7)then end
return _Kou,_ZGtV
end
if(((1296*3939+6)%73)==0x26)then end
local function _E6k(NZDbl)
local Ut5B=_BW7RT.SpeedTrail
local G7u=yLKr(NZDbl,((_LB[7]("WeDVcDzGcAcAsWGttYbe",(0x2e),3))))
local xtyp2={}
local lC4g=ColorSequence.new({ColorSequenceKeypoint.new((0x32d-0x32d),k9vIS),ColorSequenceKeypoint.new((0.26+0x0),QZ1w),
ColorSequenceKeypoint.new((0.65*1.0),Tjq),ColorSequenceKeypoint.new((0x314-0x313),URl)})
local function _y6nj(nhWbE,yMA,_yf5)
if _LB[6](_LB[10][6])~=706836222 then error(0x7c1a) end
return njN(((_LB[7]("YztsYYYRYe",(0xa8),4))),G7u,{
Attachment0=nhWbE,Attachment1=yMA,Enabled=((not(0x0==0x0))),FaceCamera=(((0x1+0x0)==0x1)),
Lifetime=Ut5B.LifeTime*(_yf5 and(0.84*1.0)or(0xa4-0xa3)),MinLength=(0.036+0x0),
Texture=(not _yf5 and vjz.silk)or"",TextureMode=Enum.TextureMode.Stretch,
LightInfluence=((0+0x119)-0x119),LightEmission=_yf5 and(0.85+0x0)or(0.52*1.0),
WidthScale=_yf5 and EKbUk((0.1+0x0),(0.13*1.0),(0.065*1.0),(0x1c-0x1c))or EKbUk((0.54*1.0),(0x8-0x7),(0.72+0x0),(0.27*1.0),((0+0x214)-0x214)),
Transparency=_yf5 and EKbUk((0.12+0x0),(0.02*1.0),(0.29+0x0),((1+0x118)-0x118))or EKbUk((0.6*1.0),(0.18+0x0),(0.49*1.0),(0.71+0x0),(0x313-0x312)),
Color=_yf5 and ColorSequence.new(k9vIS,QZ1w)or lC4g})
end
if(((2910*807+4)%36)==0x11)then end
if Ut5B.Enabled then
for QNQK,A6uU6 in ipairs({-((1+0x6)-0x6),(0x309-0x308)})do
local kWAg1,_Gbev1=Zn2(G7u,TsSm(A6uU6,(0xdd-0xdd),(0x0-0x0))),Zn2(G7u,TsSm(A6uU6,(0.3*1.0),(0x0-0x0)))
local x8zt=cZfp(kWAg1,(0.145*1.0),(0.25+0x0),(1.25*1.0),(1.5*1.0),(0x11*0x4+0x2))
if _LB[6](_LB[10][1])~=2159649122 then error(0x9cae) end
x8zt.Enabled=(((0x1-0x1)==0x2))
x8zt.Rate=(0x4*0x2+0x1)
if _LB[6](_LB[10][2])~=2910767647 then error(0x5d57) end
xtyp2[#xtyp2+((1+0x318)-0x318)]={s=A6uU6,a=kWAg1,b=_Gbev1,edge=_y6nj(kWAg1,_Gbev1,((2<1))),thread=_y6nj(kWAg1,_Gbev1,(((0x1+0x0)==0x1))),dust=x8zt}
end
end
if(((1443*1528+2)%47)==0x11)then end
local biq
if _LB[6](_LB[10][3])~=666869758 then error(0x7ede) end
if _BW7RT.OwnGlow.Enabled then
biq=njN(((_LB[7]("tcWfRWRWRceAtYtqectD",(0x7c),4))),G7u,{Name=((_LB[7]("cRcscGRtRfRRWf",(0x2d),6))),Color=MU7j((0x6*0x2+0xf3),((191+0x1a3)-0x1a3),(0xe*0x2+0x6c)),Range=_BW7RT.OwnGlow.Range,Shadows=((2<1))})
end
local _mKe=(((0x1-0x1)==0x2))
if(((3237*2945+5)%70)>=0x46)then end
local function FO6S()
if _LB[6](_LB[10][4])~=100013073 then error(0x12fc) end
_mKe=(((0x1-0x1)==0x2))
for yUxYA,_AjGuc in ipairs(xtyp2)do
_AjGuc.edge.Enabled=((0x0==0x1))_AjGuc.thread.Enabled=((not(0x0==0x0)))_AjGuc.dust.Enabled=(((0x1-0x1)==0x2))
_AjGuc.edge:Clear()_AjGuc.thread:Clear()_AjGuc.dust:Clear()
end
end
if(((3612*1003+3)%13)==0x5)then end
local function _yDZJf(DQY,dKFy,_A2Cs,Obfy,_pE5M,_VaB,xCQeB)
G7u.CFrame=DQY
local jLNy=Obfy and _A2Cs>Ut5B.MinSpeed*(_mKe and(0.78+0x0)or(0x35-0x34))
if _LB[6](_LB[10][5])~=1485444535 then error(0xec14) end
local AwS0=Ut5B.Width*xCQeB*((0.74*1.0)+(0.26*1.0)*_WfE(_A2Cs/(0xac-0x9c),(0x264-0x264),(0xd0-0xcf)))
for wIE52,mfb in ipairs(xtyp2)do
local j4Hb=dKFy*(4.2+0x0)+mfb.s*(0.7*1.0)
local _ZS1=TsSm(mfb.s*((0.92*1.0)+(0.09*1.0)*fVE(j4Hb)),-(0.72*1.0)+(0.18+0x0)*_yLGYP(j4Hb)+(0.16*1.0)*_VaB,(0.37*1.0))
if _LB[6](_LB[10][6])~=706836222 then error(0x1246) end
local MjT=TsSm(mfb.s*(0.16*1.0),(0.47+0x0),(0x64-0x64))*AwS0
mfb.a.Position=(_LB[9])({11,1,11,2,9},{},_ZS1,MjT)
if _LB[6](_LB[10][1])~=2159649122 then error(0x8d0c) end
mfb.b.Position=(_LB[9])({11,1,11,2,12},{},_ZS1,MjT)
if jLNy~=_mKe then
mfb.edge.Enabled=jLNy mfb.thread.Enabled=jLNy mfb.dust.Enabled=jLNy
end
end
if _LB[6](_LB[10][2])~=2910767647 then error(0xb0e7) end
_mKe=jLNy
if(((1761*3783+6)%50)==0x3)then end
if biq then biq.Brightness=_BW7RT.OwnGlow.Brightness*((0.88*1.0)+(0.1*1.0)*fVE(dKFy*(1.9+0x0))+(0.34*1.0)*_VaB)*((0x12e-0x12d)-(0.5+0x0)*_pE5M)end
if(((3839*850+2)%31)==0x1)then end
return jLNy and Ut5B.Enabled
end
return _yDZJf,FO6S
end
local function _AePQx()
local yrHwA=njN(((_LB[7]("tVWcRfWsRq",(0x79),4))),EuYI2,{Name=((_LB[7]("fsVDVVffGXzcGGXVGf",(0xc8),1))),Size=UDim2.fromScale(((1+0x1c)-0x1c),(0x204-0x203)),BackgroundTransparency=((1+0x1cc)-0x1cc),Visible=((not(0x0==0x0)))})
local mvc=sgyC(yrHwA,vjz.regalia,UDim2.fromOffset((0x2b9-0x24f),(0xd*0x3+0x3)),UDim2.new((0.5*1.0),((0+0x28e)-0x28e),((0+0x2ff)-0x2ff),(0xe*0x2+0x3)))
if _LB[6](_LB[10][3])~=666869758 then error(0x8e82) end
local uQBeS={}
if _LB[6](_LB[10][4])~=100013073 then error(0xf7b3) end
for OHk,L4Y in ipairs({-(0xa0-0x9f),(0x2d7-0x2d6)})do
uQBeS[#uQBeS+((1+0x93)-0x93)]=_uhYUL(mvc,(0.5+0x0)+L4Y*(0.15*1.0),(0.67*1.0),(0.32*1.0),(0.045*1.0),-L4Y*(0x6*0x1+0x1),QZ1w)
if(((3188*2752+5)%25)==0xf)then end
uQBeS[#uQBeS+(0x272-0x271)]=_uhYUL(mvc,(0.5*1.0)+L4Y*(0.07*1.0),(0.4*1.0),(0.23*1.0),(0.045+0x0),L4Y*(0x17*0x1+0x12),k9vIS)
uQBeS[#uQBeS+(0x108-0x107)]=_uhYUL(mvc,(0.5+0x0)+L4Y*(0.21*1.0),(0.51*1.0),(0.19*1.0),(0.045*1.0),-L4Y*((31+0x349)-0x349),QZ1w)
if _LB[6](_LB[10][5])~=1485444535 then error(0x9900) end
uQBeS[#uQBeS+(0x23e-0x23d)]=_uhYUL(mvc,(0.5+0x0)+L4Y*(0.3*1.0),(0.52+0x0),(0.037*1.0),(0.35+0x0),L4Y*(0x9*0x1+0x5),QZ1w)
end
if(((896*258+2)%87)==0x4)then end
uQBeS[#uQBeS+(0x89-0x88)]=_uhYUL(mvc,(0.5*1.0),(0.46+0x0),(0.092*1.0),(0.233+0x0),(0xdc-0xaf),URl)
local U1c7={}
if _LB[6](_LB[10][6])~=706836222 then error(0x7a1d) end
for x1vRx,iM7Hw in ipairs({-(0x70-0x6f),((1+0x158)-0x158)})do
local dfMaS=sgyC(yrHwA,iM7Hw==-((1+0x25c)-0x25c)and vjz.sweep or vjz.sweepR,UDim2.fromScale((0.124*1.0),(0.32+0x0)))
local l0u={}
if(((2156*2514+3)%38)>=0x26)then end
for _fxfg=(0x2f2-0x2f1),(0x2*0x1+0x1)do
l0u[#l0u+(0x2fb-0x2fa)]=_uhYUL(dfMaS,(0.5*1.0)+iM7Hw*((0.25*1.0)-_fxfg*(0.1+0x0)),(0.48+0x0)+_fxfg*(0.06*1.0),(0.016*1.0),(0.75+0x0)-_fxfg*(0.11*1.0),iM7Hw*((0x207-0x1fb)+_fxfg*((6+0x198)-0x198)),_fxfg==(0x319-0x317)and Tjq or QZ1w)
end
local _kaHH=sgyC(yrHwA,vjz.mote or((_LB[7]("XAGfqbqfcbAWbfbcbebqbscDcWeAYeYcWAttRqtteqtqYDYc",(0x36),2)) .. (_LB[7]("GYqGARcsAfbRsWbqcWsecDcDWWWWRDRWRYVcttezezYzYD",(0x36),2))),UDim2.fromOffset((0x4*0x2+0x12),(0xb6-0x9c)))
if(((1557*1560+2)%45)==0x4)then end
_kaHH.ImageColor3=k9vIS
if _LB[6](_LB[10][1])~=2159649122 then error(0x287b) end
U1c7[#U1c7+((1+0x2e1)-0x2e1)]={s=iM7Hw,img=dfMaS,lines=l0u,star=_kaHH}
end
local EukE=sgyC(yrHwA,vjz.echo,UDim2.fromOffset((0x175c-0x1676),(0x11*0xd+0x9)),UDim2.fromScale((0.5+0x0),(1.13+0x0)))
local EX0Pm={}
local _JkgYg,_Z7r=(0x199-0x199),(0x0-0x0)
return function(_VDQ,lBrS,kknM,MdcwL,wBf,_XJS,clZ)
if _LB[6](_LB[10][2])~=2910767647 then error(0x6916) end
if not _VDQ then _JkgYg,_Z7r=(0x1bd-0x1bd),(0x0-0x0)yrHwA.Visible=((0x0==0x1))return end
if _LB[6](_LB[10][3])~=666869758 then error(0x4a56) end
local _v2O9=kknM*(wBf and(0.62*1.0)or(0x0-0x0))
if(((1599*2019+3)%65)==0x2a)then end
local Agi6d=(0x27-0x26)-math.exp(-_VDQ*((14+0x2de)-0x2de))
if _LB[6](_LB[10][4])~=100013073 then error(0x21bc) end
_JkgYg=Ut6lC(_JkgYg,_v2O9,Agi6d)
_Z7r=Ut6lC(_Z7r,MdcwL and kknM or(0x0-0x0),Agi6d)
local olg=(_LB[9])({11,1,11,2,19},{},kknM,_XJS)
local _N4k=_WfE(_BW7RT.NearView.Intensity,(0x0-0x0),((1+0x108)-0x108))
if(((1637*1610+5)%54)>=0x36)then end
yrHwA.Visible=_BW7RT.NearView.Enabled and math.max(_Z7r,_JkgYg,olg)>(0.018*1.0)
if not yrHwA.Visible then return end
if _LB[6](_LB[10][5])~=1485444535 then error(0x8f77) end
p9t(mvc,uQBeS,_Z7r*_N4k)
if _LB[6](_LB[10][6])~=706836222 then error(0x873c) end
for _SbZ,UYf2D in ipairs(U1c7)do
local _GrHzD=UYf2D.s
if(((1829*1479+3)%37)==0x23)then end
local _EN5kg=(0.7*1.0)+fVE(lBrS*(0x114-0x111)+_GrHzD)*(0.023*1.0)+(clZ and-(0.16*1.0)or(0.075*1.0))*olg
if _LB[6](_LB[10][1])~=2159649122 then error(0x3461) end
UYf2D.img.Position=UDim2.fromScale((0.5*1.0)+_GrHzD*(0.443+0x0),_EN5kg)
p9t(UYf2D.img,UYf2D.lines,_WfE(_JkgYg+olg,(0x203-0x203),(0x1b-0x1a))*_N4k)
if _LB[6](_LB[10][2])~=2910767647 then error(0xb7bf) end
UYf2D.star.Position=UDim2.fromScale((0.5*1.0)+_GrHzD*((0.4*1.0)+(0.043*1.0)*olg),_EN5kg+(0.06*1.0))
UYf2D.star.ImageTransparency=(0x35e-0x35d)-_N4k*_WfE(_JkgYg*(0.48*1.0)+olg,((0+0x1a)-0x1a),((1+0x15e)-0x15e))
end
if olg>(0.01*1.0)and not EukE.IsLoaded and#EX0Pm==(0x1c1-0x1c1)then EX0Pm=nyap(EukE,((_LB[7]("qRAcAqbW",(0xb2),2))))end
EukE.Rotation=(clZ and(0xe7-0xe6)or-(0x262-0x261))*olg*(0x222-0x1f8)
if(((2207*1627+3)%16)==0x4)then end
EukE.Position=UDim2.fromScale((0.5*1.0),(1.14*1.0)-(0.1*1.0)*olg)
p9t(EukE,EX0Pm,olg*_N4k)
end
end
if _LB[6](_LB[10][3])~=666869758 then error(0x543c) end
local function oOt0(_K4L1Y)
if(((1550*3805+2)%22)>=0x16)then end
local _aSFlp={}
for _bnK=(0x1af-0x1ae),(0x1fe-0x1fc)do
local _XlhbZ=yLKr(_K4L1Y,((_LB[7]("efYqYGfcDt",(0x22),2))))
local _z8BW,dfKk8=Zn2(_XlhbZ,TsSm(-(0.082+0x0),(0x0-0x0),(0x2ed-0x2ed))),Zn2(_XlhbZ,TsSm((0.082+0x0),(0x226-0x226),(0x2e8-0x2e8)))
if(((1283*1512+2)%87)==0x2f)then end
local _HX4VP=njN(((_LB[7]("WWeXeXVVVA",(0xad),1))),_XlhbZ,{Attachment0=_z8BW,Attachment1=dfKk8,FaceCamera=((0x0==0x0)),Enabled=(((0x1-0x1)==0x2)),
WidthScale=EKbUk((0.47*1.0),(0x30-0x2f),(0.4+0x0),(0x1f0-0x1f0)),Transparency=EKbUk((0.12*1.0),(0.05*1.0),(0.46*1.0),(0x3b-0x3a)),
MinLength=(0.02*1.0),Lifetime=(0.19*1.0),LightEmission=(0.76+0x0),LightInfluence=((0+0x1f8)-0x1f8),
Color=ColorSequence.new(k9vIS,_bnK==(0x28-0x27)and QZ1w or Tjq)})
local ryj0=njN(((_LB[7]("ARbVqRbzsssVcbcXWARfRqcb",(0x2b),6))),_XlhbZ,{Size=UDim2.new((0.42*1.0),(0x4*0x1+0x2),(0.42*1.0),(0x2*0x2+0x2)),LightInfluence=(0x1d8-0x1d8),AlwaysOnTop=(((0x1-0x1)==0x2)),Enabled=(((0x1-0x1)==0x2))})
local jmRWR=sgyC(ryj0,vjz.mote or((_LB[7]("zczADezzDYDczYXDbcszsGXY",(0x85),5)) .. (_LB[7]("DVDVDzDqDezfDtsRXXGfXfXY",(0x85),5)) .. (_LB[7]("DGzqzczqDYqqDtXAGGXYGsGA",(0x85),5)) .. (_LB[7]("DVDqGtzezVzXzbstGbGtXV",(0x85),5))))
if(((2789*3002+3)%52)==0x33)then end
jmRWR.ImageColor3=k9vIS
_aSFlp[_bnK]={p=_XlhbZ,tail=_HX4VP,badge=ryj0,flare=jmRWR}
end
local xlV,LQoay,_zOQ,_gDyc
if _LB[6](_LB[10][4])~=100013073 then error(0xeaa8) end
local function baI()
for oCp3,_PooqM in ipairs(_aSFlp)do
_PooqM.tail.Enabled=((2<1))_PooqM.tail:Clear()_PooqM.badge.Enabled=((not(0x0==0x0)))
end
xlV=nil
end
local function iXPn(xMx,ECD,_kvz,jayo)
baI()
if(((2757*1368+3)%46)==0x2)then end
xlV,LQoay,_zOQ,_gDyc=xMx,ECD,_kvz,jayo
end
local function _w8Ly9(PnD)
if(((737*234+4)%13)==0x7)then end
if not xlV then return end
local IL0Iq=_WfE((PnD-LQoay)/(_zOQ and(0.49+0x0)or(0.43+0x0)),(0x0-0x0),((1+0x30e)-0x30e))
if(((3976*201+3)%83)>=0x53)then end
local wOy=(_LB[9])({14,1,14,2,11,1,9,14,3,1,9},{(0xe-0xd),(0x33b-0x33a),(0x253-0x251)},IL0Iq)
local bln=_zOQ and(5.8*1.0)*IL0Iq or(-(2.2*1.0)*wOy)
if(((3801*2951+5)%52)>=0x34)then end
local QjQqV=(_zOQ and((0.68*1.0)+(0.95*1.0)*fVE(IL0Iq*axGYD*(0.7+0x0)))or((0.8*1.0)+(3.4*1.0)*wOy))*_gDyc
local kQz=_zOQ and((0.15*1.0)+(3.75+0x0)*IL0Iq)or((0.13+0x0)+(0.65+0x0)*fVE(axGYD*IL0Iq))
if _LB[6](_LB[10][5])~=1485444535 then error(0x1262) end
for FeKb,E8d in ipairs(_aSFlp)do
local ac3G=(_LB[9])({11,1,11,2,11,3,19,12},{},bln,axGYD,FeKb)
E8d.p.CFrame=xlV*o7t1((0x10c-0x10c),ac3G,(0x98-0x98))*nO75((0x2e7-0x2e7),kQz,QjQqV)
if(((1921*161+4)%77)>=0x4d)then end
E8d.tail.Enabled=(_LB[9])({11,1,14,1,16},{(0x146-0x145)},IL0Iq)
E8d.badge.Enabled=(_LB[9])({11,1,14,1,16},{(0x1e5-0x1e4)},IL0Iq)
if _LB[6](_LB[10][6])~=706836222 then error(0xf464) end
E8d.flare.ImageTransparency=FPtZ4(IL0Iq)*(0.95*1.0)
E8d.flare.Rotation=(_LB[9])({14,1,11,1,19},{(0x9*0xd+0x3)},IL0Iq)
end
if(((1571*2332+6)%14)==0xd)then end
if IL0Iq>=(0x8-0x7)then xlV=nil end
end
if _LB[6](_LB[10][1])~=2159649122 then error(0x8a68) end
return iXPn,_w8Ly9,baI
end
local function WFZr()
local e6vd=njN(((_LB[7]("RqRztceWeARA",(0x10),6))),nil,{Name=((_LB[7]("AfszsVscbRqesXbGbtWRWDWVcRcc",(0xb1),5)))})
if(((1718*687+5)%94)==0x1b)then end
local function _nuzoJ()end
local Wl2,FkC,YsZ,msR,IEeZ,_bSxb,nmy,HGuXf,_lsRO,RL6,bKv4,gM0I
if(((3664*1195+6)%60)>=0x3c)then end
local _Avxo,_XvVY
if(((1175*2407+5)%58)>=0x3a)then end
_PA1QS(((_LB[7]("eGWWtAfRqtsbGzqDAGARDXzY",(0x46),1))),function()_Avxo,_XvVY=nJue(e6vd)end)
_Avxo,_XvVY=_Avxo or _nuzoJ,_XvVY or _nuzoJ
_PA1QS(((_LB[7]("bYWVYWzfYVRWfVzfsW",(0x90),3))),function()Wl2,FkC=_I5N(e6vd)end)
if _LB[6](_LB[10][2])~=2910767647 then error(0xf219) end
_PA1QS(((_LB[7]("fzYGGWfYDqqb",(0x11),6))),function()YsZ=_AePQx()end)
_PA1QS(((_LB[7]("RbeVYAXtWzXf",(0x37),3))),function()msR,IEeZ,_bSxb=nsL3(e6vd)end)
_PA1QS(((_LB[7]("zbbWAsDbAzsY",(0x70),4))),function()nmy=w2qd8(e6vd)end)
if(((4041*2885+5)%95)>=0x5f)then end
_PA1QS(((_LB[7]("AtGDbYsqtYtz",(0x99),3))),function()HGuXf,_lsRO=_E6k(e6vd)end)
_PA1QS(((_LB[7]("tXtqDttVVeXb",(0x2f),6))),function()RL6,bKv4,gM0I=oOt0(e6vd)end)
YsZ,msR,IEeZ,_bSxb,nmy=YsZ or _nuzoJ,msR or _nuzoJ,IEeZ or _nuzoJ,_bSxb or _nuzoJ,nmy or _nuzoJ
HGuXf,_lsRO,RL6,bKv4,gM0I=HGuXf or _nuzoJ,_lsRO or _nuzoJ,RL6 or _nuzoJ,bKv4 or _nuzoJ,gM0I or _nuzoJ
if _LB[6](_LB[10][3])~=666869758 then error(0x1edd) end
local SDQtC=Enum.HumanoidStateType
if _LB[6](_LB[10][4])~=100013073 then error(0x8317) end
local _zehu2,xXTIH,_ghZH,_DPQbn,yiu,X5N
if _LB[6](_LB[10][5])~=1485444535 then error(0x8d0f) end
local _uIUu,JK5Rm,XSYOv,tT9,nbwJ0,cLcw8,MPo6G,pKH,UikbI
if _LB[6](_LB[10][6])~=706836222 then error(0x6721) end
local _zGvM=((0+0x1f9)-0x1f9)
local function _qO8()
_XvVY()_lsRO()gM0I()nmy(nil)_bSxb(_zGvM,((1<2)))YsZ(nil)
_uIUu=nil
JK5Rm,XSYOv,tT9,nbwJ0,cLcw8=(((1+1)==0x1)),((0x0==0x1)),-(0xb4-0xaa),-(0x2*0x2+0x6),(0x334-0x334)
if _LB[6](_LB[10][1])~=2159649122 then error(0x99dd) end
MPo6G,pKH,UikbI=(0x30-0x30),((0+0x300)-0x300),((1+0x336)-0x336)
end
if(((2936*1159+6)%38)==0xa)then end
local function yAZF()
if X5N then X5N:Disconnect()X5N=nil end
if _zehu2 then _qO8()end
_zehu2,xXTIH,_ghZH,_DPQbn,yiu=nil,nil,nil,nil,nil
e6vd.Parent=nil
end
if(((3247*3405+6)%35)==0x7)then end
xZfR=function()
yAZF()
if FkC then FkC()end
if(((2681*2315+2)%24)>=0x18)then end
e6vd:Destroy()
end
local function nHF(C3mt)
if _LB[6](_LB[10][2])~=2910767647 then error(0xce9e) end
local _bu7=xXTIH.CFrame
local _DFr=_fSK9:Raycast(_bu7.Position+_bu7.RightVector*C3mt+TsSm((0xb-0xb),(0.38*1.0),(0x21f-0x21f)),
TsSm((0x318-0x318),-math.max((5.2*1.0),_DPQbn.HipHeight+xXTIH.Size.Y/(0x2*0x1+0x0)+(2.2+0x0)),(0x0-0x0)),yiu)
if _LB[6](_LB[10][3])~=666869758 then error(0xd04d) end
if _DFr and _DFr.Normal.Y>(0.2+0x0)then
return _TGqw(_DFr.Position,_DFr.Normal,_bu7.RightVector)
end
end
if(((3004*3116+6)%15)==0x2)then end
local function uZH(WuJ)
if WuJ and not _BW7RT.JumpBurst.Enabled then return end
if not WuJ and not(_BW7RT.LandingHalo.Enabled or _BW7RT.LandingParticles.Enabled)then return end
if _LB[6](_LB[10][4])~=100013073 then error(0x68b1) end
local at7x=nHF((0x0-0x0))
local rwW=WuJ and(0xb0-0xaf)or _WfE((0.73+0x0)+cLcw8/(0x3ff-0x378),(0.78*1.0),(1.24*1.0))
nbwJ0,XSYOv=_zGvM,WuJ
if _LB[6](_LB[10][5])~=1485444535 then error(0xb887) end
if at7x then
IEeZ(at7x,_zGvM,WuJ,rwW)
nmy(at7x,WuJ and((_LB[7]("qzARAWbt",(0xab),2)))or((_LB[7]("bXsXsRcW",(0x52),4))),rwW)
if WuJ or _BW7RT.LandingHalo.Enabled then RL6(at7x,_zGvM,WuJ,rwW)end
elseif WuJ then
local VShzv=nO75(xXTIH.Position-TsSm((0x50-0x50),math.max((2.5+0x0),_DPQbn.HipHeight+xXTIH.Size.Y*(0.5+0x0)),(0x162-0x162)))
if _LB[6](_LB[10][6])~=706836222 then error(0x54c5) end
nmy(VShzv,((_LB[7]("VXzeztDY",(0xf9),2))),(0xd8-0xd7))RL6(VShzv,_zGvM,(((2-1)==0x1)),((1+0x31b)-0x31b))
end
end
local function H1f(k6CZa)
if _LB[6](_LB[10][1])~=2159649122 then error(0xbdc4) end
if not _zehu2 or not xXTIH.Parent or _DPQbn.Health<=((0+0x177)-0x177)then return end
if k6CZa==SDQtC.Jumping then
if _zGvM-tT9>(0.14+0x0)then
JK5Rm,tT9,cLcw8=((1<2)),_zGvM,(0x0-0x0)
uZH(((0x0==0x0)))
end
elseif k6CZa==SDQtC.Freefall then
if not JK5Rm then JK5Rm,tT9,cLcw8=((1<2)),_zGvM,((0+0x14f)-0x14f)end
elseif k6CZa==SDQtC.Landed or k6CZa==SDQtC.Running then
if JK5Rm then
JK5Rm=((0x0==0x1))
if _zGvM-tT9>(0.085*1.0)or cLcw8>(0x6*0x1+0x3)then uZH(((2<1)))end
if _LB[6](_LB[10][2])~=2910767647 then error(0xed0c) end
cLcw8,pKH,MPo6G=(0x0-0x0),(0xae-0xae),((0+0x3)-0x3)
end
elseif k6CZa==SDQtC.Swimming or k6CZa==SDQtC.Seated or k6CZa==SDQtC.Climbing then
JK5Rm,cLcw8=((2<1)),(0x12b-0x12b)
end
end
if _LB[6](_LB[10][3])~=666869758 then error(0xff80) end
local function _aem3L(boyt)
yAZF()
if _LB[6](_LB[10][4])~=100013073 then error(0x28ae) end
local zQOtr=boyt:FindFirstChild(((_LB[7]("WDRYsWGAGDAYccRs",(0x54),3)) .. (_LB[7]("WzDeWWYbbzsYXWzb",(0x54),3))))
if _LB[6](_LB[10][5])~=1485444535 then error(0xb6e1) end
local wkXx7=boyt:FindFirstChild(((_LB[7]("cAWVWXtb",(0x72),2))))
if(((2673*1710+5)%76)>=0x4c)then end
local _cLCI=boyt:FindFirstChildOfClass(((_LB[7]("eGRttceWtDtAezYR",(0x8f),4))))
if _LB[6](_LB[10][6])~=706836222 then error(0x3d4d) end
if not zQOtr or not wkXx7 or not _cLCI or _cLCI.Health<=(0x7-0x7)then return((not(0x0==0x0)))end
_zehu2,xXTIH,_ghZH,_DPQbn=boyt,zQOtr,wkXx7,_cLCI
yiu=OXZRG({boyt,Juj})
if _LB[6](_LB[10][1])~=2159649122 then error(0x1aca) end
yiu.RespectCanCollide=(((0x1+0x0)==0x1))
_qO8()
e6vd.Parent=Juj
if(((758*241+2)%77)==0x45)then end
X5N=_DPQbn.StateChanged:Connect(function(_MRAUJ,GyUn)
if F4K5R and Juj.Parent and _zehu2==boyt and _DPQbn==_cLCI then H1f(GyUn)end
end)
H1f(_cLCI:GetState())
return((0x0==0x0))
end
local function dvVEE(kRqWP)
if(((1102*1282+6)%30)==0x17)then end
if not F4K5R or not EuYI2.Parent or not Juj.Parent then yAZF()e8h()return end
local rur,_sy56=_fSK9.CurrentCamera,tBt.Character
if not rur or not _sy56 or not _sy56:IsDescendantOf(_fSK9)then
if _zehu2 then yAZF()end
return
end
if _sy56~=_zehu2 or not xXTIH.Parent or not _ghZH.Parent or not _DPQbn.Parent or _DPQbn.Health<=(0x0-0x0)then
if not _aem3L(_sy56)then return end
end
if _LB[6](_LB[10][2])~=2910767647 then error(0xdca9) end
kRqWP=math.min((0.15+0x0),kRqWP)
if _LB[6](_LB[10][3])~=666869758 then error(0xba27) end
_zGvM=(_LB[9])({11,1,11,2,12},{},_zGvM,kRqWP)
if _LB[6](_LB[10][4])~=100013073 then error(0x9b69) end
local _AUbu7=xXTIH.CFrame
if(((129*3151+1)%73)==0x35)then end
local quLk=_uIUu and _AUbu7.Position-_uIUu or TsSm(((0+0x306)-0x306),(0x5d-0x5d),(0x10b-0x10b))
if quLk.Magnitude>(0x1c8-0x1bc)then _qO8()quLk=TsSm(((0+0x2ad)-0x2ad),(0x36b-0x36b),(0xc7-0xc7))end
_uIUu=_AUbu7.Position
local Febq=xXTIH.AssemblyLinearVelocity
if(((824*3973+2)%61)==0x1d)then end
local g5fc=math.sqrt(Febq.X*Febq.X+Febq.Z*Febq.Z)
local ucw=_DPQbn:GetState()
if ucw==SDQtC.Freefall or ucw==SDQtC.Jumping then
if not JK5Rm then H1f(ucw)end
cLcw8=math.max(cLcw8,-Febq.Y)
elseif JK5Rm then H1f(ucw)end
local ZFAzi=ucw==SDQtC.Running or ucw==SDQtC.Landed
local kkP8=_DPQbn.MoveDirection.Magnitude>(0.05+0x0)and ZFAzi and _DPQbn.FloorMaterial~=Enum.Material.Air
local lsDGa=(rur.CFrame.Position-_ghZH.Position).Magnitude
if(((3420*2361+2)%82)==0x6)then end
local _BFON=(_LB[9])({11,1,14,1,16},{(0.76+0x0)},lsDGa)or(lsDGa<(1.5+0x0)and(rur.CFrame.Position-rur.Focus.Position).Magnitude<(0.75*1.0))
if _LB[6](_LB[10][5])~=1485444535 then error(0x8543) end
local _xDEw=lsDGa*math.tan(math.rad(rur.FieldOfView)*(0.5*1.0))/(0.7002*1.0)
if _LB[6](_LB[10][6])~=706836222 then error(0xafdc) end
local B1zS=_BFON and(0x12-0x11)or FPtZ4(_WfE(((5.4*1.0)-math.min(lsDGa,_xDEw))/(3.1*1.0),(0x311-0x311),((1+0x168)-0x168)))
if _LB[6](_LB[10][1])~=2159649122 then error(0x206c) end
local _Oqo=Wl2 and Wl2(_ghZH,_zGvM,_BFON,rur)
local Snw=(_AUbu7.Position-rur.CFrame.Position).Magnitude
if _LB[6](_LB[10][2])~=2910767647 then error(0xd641) end
local _ybZ=_WfE((0x3e-0x3c)*Snw*math.tan(math.rad(rur.FieldOfView)*(0.5*1.0))/math.max((0x306-0x305),rur.ViewportSize.Y)*(0x4*0x2+0x4),(0x236-0x235),(1.95*1.0))
if _LB[6](_LB[10][3])~=666869758 then error(0x25b0) end
local TXTn1=(0x14-0x13)-FPtZ4(_WfE((_zGvM-nbwJ0)/(XSYOv and(0.54+0x0)or(0.64*1.0)),(0x2f8-0x2f8),(0x1cc-0x1cb)))
local _EANV=kkP8 or(JK5Rm and g5fc>(0x7f-0x7c))
local cpLk=HGuXf(_AUbu7,_zGvM,g5fc,_EANV,B1zS,TXTn1,_ybZ)
if(((2095*2781+4)%53)>=0x35)then end
_Avxo(_AUbu7,_zGvM,kRqWP,g5fc,B1zS,TXTn1,rur)
if _BW7RT.Footsteps.Enabled and kkP8 and g5fc>(1.8+0x0)then
MPo6G=(_LB[9])({11,1,11,2,12},{},MPo6G,kRqWP)
pKH=pKH+math.sqrt(quLk.X^(0x322-0x320)+quLk.Z^((2+0x267)-0x267))
if(((227*33+4)%82)>=0x52)then end
if MPo6G>=_BW7RT.Footsteps.Interval and pKH>=_BW7RT.Footsteps.Stride then
MPo6G=((0+0x120)-0x120)
pKH=math.min(pKH-_BW7RT.Footsteps.Stride,(0.5*1.0))
if(((3487*2002+1)%43)==0x6)then end
local kJY=nHF((0.39*1.0)*UikbI)
if(((3101*2252+4)%90)==0x1d)then end
if kJY then msR(kJY,_zGvM,UikbI)nmy(kJY,((_LB[7]("eDYDeYft",(0xb8),1))),((1+0xa9)-0xa9))UikbI=(_LB[9])({11,1,4},{},UikbI)end
end
else
if(((3048*3543+1)%97)==0x5b)then end
MPo6G,pKH=(0x1c8-0x1c8),((0+0x2ce)-0x2ce)
end
YsZ(kRqWP,_zGvM,B1zS,_Oqo,cpLk,TXTn1,XSYOv)
if _LB[6](_LB[10][4])~=100013073 then error(0x7766) end
_bSxb(_zGvM,((0x0==0x1)))
bKv4(_zGvM)
end
if(((3603*1344+5)%91)==0x1b)then end
_FtS9:BindToRenderStep(VPLJe,Enum.RenderPriority.Camera.Value+(0x2*0x1+0x0),dvVEE)
end
if(((2846*2479+4)%52)>=0x34)then end
local function FNem(lUr,id9hB,X43dN,juP,_ho3X,_v2b0L,_n4Rm)
if _LB[6](_LB[10][5])~=1485444535 then error(0x2b10) end
local xkd=Instance.new(((_LB[7]("eRtfRztWYbebYRYeYR",(0x92),4))))
xkd.Text=id9hB
if _LB[6](_LB[10][6])~=706836222 then error(0x5164) end
xkd.Position=X43dN
if(((1973*3714+4)%34)==0x18)then end
xkd.Size=juP
if _LB[6](_LB[10][1])~=2159649122 then error(0x2bab) end
xkd.BackgroundTransparency=((1+0x183)-0x183)
xkd.TextXAlignment=Enum.TextXAlignment.Left
if(((2811*2558+6)%46)==0xd)then end
xkd.Font=_v2b0L or Enum.Font.Gotham
if(((1220*2307+5)%86)>=0x56)then end
xkd.TextSize=_ho3X or(0x2*0x2+0x8)
xkd.TextColor3=_n4Rm or Color3.fromRGB(((255+0x161)-0x161),(0x111-0x12),(0xef1-0xdf2))
if(((1687*2668+6)%66)>=0x42)then end
xkd.Parent=lUr
if(((1658*3961+4)%53)>=0x35)then end
return xkd
end
local function _LrY()
local _bjI=_BW7RT.Environment
if _LB[6](_LB[10][2])~=2910767647 then error(0x812a) end
local function DtM(JFGp,_jmQq)
local _idQ4=(_LB[9])({11,1,11,2,15},{},VPLJe,JFGp)
if(((3991*1991+5)%55)>=0x37)then end
local _vh9P=la0G:FindFirstChild(_idQ4)
if(((440*2766+1)%25)==0x2)then end
if not _bjI.Enabled then if _vh9P then _vh9P:Destroy()end return end
if not _vh9P then _vh9P=njN(JFGp,la0G,{Name=_idQ4})end
for pq1Kx,_NIk in pairs(_jmQq)do _vh9P[pq1Kx]=_NIk end
end
if _LB[6](_LB[10][3])~=666869758 then error(0xc7fa) end
if _bjI.Enabled and _bjI.UseClockTime then la0G.ClockTime=_bjI.ClockTime end
if(((3924*1875+3)%45)>=0x2d)then end
DtM(((_LB[7]("XzzGzGzbGtDbGbGtGVXqGz",(0x89),5))),{Intensity=_bjI.Bloom,Threshold=(1.15*1.0),Size=(0xe*0x1+0x5)})
DtM(((_LB[7]("sDAzAzAbAqbz",(0x21),5)) .. (_LB[7]("AYqYqfAeqAAs",(0x21),5)) .. (_LB[7]("AtAzAXseqzqA",(0x21),5)) .. (_LB[7]("AsAeqc",(0x21),5))),{Contrast=(0.065*1.0),Brightness=(0.008*1.0),Saturation=(0.075+0x0),TintColor=MU7j(((255+0x2df)-0x2df),(0x3f9-0x300),((244+0x137)-0x137))})
if(((754*3092+1)%53)==0x1)then end
DtM(((_LB[7]("fWWYVfVGVqetRtzfWzRbbbYRtV",(0xfd),3))),{Intensity=(0.045+0x0),Spread=(0.51*1.0)})
end
if(((2150*1101+6)%19)==0x11)then end
local function Sx19()
if not _BW7RT.HUD.Enabled then return end
if _LB[6](_LB[10][4])~=100013073 then error(0xf042) end
local _n1AK2=njN(((_LB[7]("GWqRGsADGf",(0x87),6))),EuYI2,{Name=((_LB[7]("VXeceYVbVcVcVVYGeYeD",(0xea),5))),Size=UDim2.fromOffset((0x4f*0x2+0x2a),((58+0x105)-0x105)),Position=UDim2.fromOffset((0x1a4-0x198),((56+0x359)-0x359)),
BackgroundColor3=_sTjqL,BorderSizePixel=(0xbc-0xbc),BackgroundTransparency=(0.16*1.0)})
njN(((_LB[7]("WqRAtzWWWtWqRXRR",(0x6d),4))),_n1AK2,{CornerRadius=UDim.new((0x247-0x247),(0x6*0x2+0x1))})
njN(((_LB[7]("WbVVVfYfVffbDeDYzAXR",(0xa7),1))),_n1AK2,{Color=ColorSequence.new(MU7j(((62+0x111)-0x111),((26+0x85)-0x85),(0x24*0x1+0x2)),MU7j((0x299-0x286),(0x231-0x220),(0x138-0x11d))),Rotation=(0x4*0x4+0x3)})
njN(((_LB[7]("etYRYsfGVfYbYAVR",(0xda),6))),_n1AK2,{Color=QZ1w,Thickness=(0x18-0x17),Transparency=(0.47*1.0)})
if(((1567*897+5)%31)>=0x1f)then end
FNem(_n1AK2,((_LB[7]("XXecYWsftVtRcA",(0x4),2)) .. (_LB[7]("beGWGzGsGVqAAe",(0x4),2)) .. (_LB[7]("etYDcWezYA",(0x4),2))),UDim2.fromOffset((0x46-0x38),(0x3*0x2+0x0)),UDim2.fromOffset(((110+0x27d)-0x27d),(0x130-0x11d)),(0xb*0x1+0x3),Enum.Font.GothamBold,k9vIS)
local Vn5Dj=FNem(_n1AK2,((_LB[7]("fWfzfRVfVA",(0x4e),2))),UDim2.fromOffset(((140+0x23f)-0x23f),((6+0x252)-0x252)),UDim2.fromOffset((0x7*0x2+0x20),(0x6*0x2+0x7)),((13+0xc5)-0xc5),Enum.Font.Gotham,QZ1w)
if _LB[6](_LB[10][5])~=1485444535 then error(0x3ff5) end
Vn5Dj.TextXAlignment=Enum.TextXAlignment.Right
local VAHT=FNem(_n1AK2,((_LB[7]("etXzGzsbsWbDDXzX",(0xed),1)) .. (_LB[7]("RYAzqGWqffbeDVzX",(0xed),1)) .. (_LB[7]("RYAYqfsbGqGV",(0xed),1))),UDim2.fromOffset(((14+0x333)-0x333),(0x9f-0x82)),UDim2.fromOffset((0x1b*0x6+0x10),((20+0x1e3)-0x1e3)),(0xa*0x1+0x2),Enum.Font.GothamMedium,MU7j((0xf*0xf+0xe),(0x428-0x34d),(0x16*0x9+0x2)))
if _LB[6](_LB[10][6])~=706836222 then error(0x7a2b) end
local Vqv,VO4Z=((0+0x29b)-0x29b),(0xc1-0xc1)
u6Tn8(_FtS9.RenderStepped,function(C5uJ)
VO4Z=VO4Z+(0x269-0x268)Vqv=(_LB[9])({11,1,11,2,12},{},Vqv,C5uJ)
if Vqv<(0.5*1.0)then return end
local adVRt=math.floor(VO4Z/Vqv+(0.5+0x0))
VO4Z,Vqv=(0x0-0x0),(0x57-0x57)
local uRZ,YzAjl=pcall(function()return tBt:GetNetworkPing()end)
local PbDh=(uRZ and type(YzAjl)==((_LB[7]("WDWYWGRseceR",(0x23),6))))and tostring(math.floor(YzAjl*(0x8c*0x2+0x2d0)+(0.5*1.0)))or((_LB[7]("GRGs",(0x53),1)))
local eQRH6=math.floor(la0G.ClockTime*(0x2b9-0x27d))%(0x4380-0x3de0)
Vn5Dj.Text=string.format(((_LB[7]("YeseDsttzYXADtVffz",(0xc5),3))),math.floor(eQRH6/(0x1e*0x2+0x0)),eQRH6%(0x384-0x348))
VAHT.Text=string.format(((_LB[7]("WAzAzDtRtDeceVWGRYtfftRffq",(0x67),2)) .. (_LB[7]("VGReRGtRtDbAsXebcRYVftfXVW",(0x67),2)) .. (_LB[7]("DWDzVYeccteDYYYqftfXAX",(0x67),2))),adVRt,PbDh,#_DjHO:GetPlayers())
end)
end
if(((3031*1408+3)%19)==0xc)then end
local function _DqSJO()
local _Hwan=_BW7RT.Vignette
if(((2824*2957+1)%14)==0x7)then end
local Kx5Gj={}
if _Hwan.Enabled then
for Pjc7j=(0x349-0x349),(0x2*0x1+0x1)do
local z3Xq=njN(((_LB[7]("WqsYcGceWW",(0x5e),4))),EuYI2,{Name=((_LB[7]("VqfefYVzDGVYzGzAzADfDRDW",(0xca),4))),BorderSizePixel=(0x0-0x0),BackgroundColor3=URl,BackgroundTransparency=(0x12-0x11),
Size=(_LB[9])({11,1,14,1,18,14,2,7},{(0x1b0-0x1ae),(0x0-0x0)},Pjc7j)and UDim2.fromScale((0.085+0x0),(0x53-0x52))or UDim2.fromScale((0x46-0x45),(0.115*1.0)),
Position=UDim2.fromScale(Pjc7j==(0x2*0x1+0x0)and(0.915*1.0)or(0x0-0x0),Pjc7j==((3+0xb8)-0xb8)and(0.885*1.0)or(0x0-0x0))})
if _LB[6](_LB[10][1])~=2159649122 then error(0x6e91) end
njN(((_LB[7]("YXfGVReqfRfefefAfDfz",(0xab),4))),z3Xq,{Rotation=(_LB[9])({11,1,14,1,19},{(0xf*0x6+0x0)},Pjc7j),Transparency=EKbUk((0x20f-0x20f),(0.62*1.0),(0.91+0x0),((1+0x289)-0x289))})
if _LB[6](_LB[10][2])~=2910767647 then error(0xbb4c) end
Kx5Gj[#Kx5Gj+(0x2cb-0x2ca)]=z3Xq
end
end
local dkq,_SD9,_ZZRS,nKh4,PiQBn=(0x2b9-0x2b9),nil,nil,(0x0-0x0),(0x250-0x250)
u6Tn8(_FtS9.RenderStepped,function(xxr)
local _oCuP=_fSK9.CurrentCamera
local s7e=_BW7RT.CameraFOV
if _oCuP and s7e.Enabled then
if _oCuP~=_SD9 then _SD9,_ZZRS,nKh4=_oCuP,_oCuP.FieldOfView,((0+0x334)-0x334)end
if nKh4<s7e.Duration then
nKh4=(_LB[9])({11,1,11,2,12},{},nKh4,xxr)
_oCuP.FieldOfView=Ut6lC(_ZZRS,_WfE(s7e.FOV,((40+0x1b)-0x1b),(0xd20-0xca8)),FPtZ4(math.min(nKh4/s7e.Duration,((1+0x306)-0x306))))
end
end
if not _Hwan.Enabled then return end
dkq=(_LB[9])({11,1,11,2,12},{},dkq,xxr)
local Hi5L=tBt.Character
local _UEwjS=Hi5L and Hi5L:FindFirstChildOfClass(((_LB[7]("VfebYYYeYqeceYeA",(0xdf),5))))
local s0b=_UEwjS and _UEwjS.Health/math.max((0x17-0x16),_UEwjS.MaxHealth)or(0x5-0x4)
local nSK=_WfE((0x20-0x1f)-s0b/math.max(_Hwan.LowHP/((100+0x1cc)-0x1cc),(0.01*1.0)),(0x327-0x327),(0x3-0x2))
if PiQBn==(0x332-0x332)and nSK==(0x0-0x0)then return end
PiQBn=Ut6lC(PiQBn,nSK*((0.49*1.0)+(0.09*1.0)*fVE(dkq*(5.5+0x0))),((1+0x29e)-0x29e)-math.exp(-xxr*(0x18c-0x181)))
if PiQBn<(0.001*1.0)and nSK==(0x263-0x263)then PiQBn=(0x196-0x196)end
for _zwckh,ZDFfx in ipairs(Kx5Gj)do ZDFfx.BackgroundTransparency=(_LB[9])({14,1,11,1,9},{(0xf-0xe)},PiQBn)end
end)
end
local function _XlFV()
if not _BW7RT.NameCards.Enabled then return end
if _LB[6](_LB[10][3])~=666869758 then error(0xbd9e) end
local ksDgX=EuYI2
local _UEME={}
if(((2247*1004+6)%65)>=0x41)then end
local function _uLr4(AkUCI)
if(((913*1625+1)%58)>=0x3a)then end
if AkUCI.UserId and AkUCI.UserId>(0x37d-0x37d)then
return AkUCI.UserId
end
local _YmH,uS5po=pcall(function()
return _DjHO:GetUserIdFromNameAsync(AkUCI.Name)
end)
if(((42*309+5)%82)>=0x52)then end
if _YmH and uS5po and uS5po>(0x2fd-0x2fd)then
return uS5po
end
if _LB[6](_LB[10][4])~=100013073 then error(0x1544) end
return nil
end
if _LB[6](_LB[10][5])~=1485444535 then error(0x8ea5) end
local function _ho5H(NYu,_iGjw)
if(((2706*2682+3)%93)==0x12)then end
local oF9,BXm=pcall(function()
return _DjHO:GetUserThumbnailAsync(NYu,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
end)
if _LB[6](_LB[10][6])~=706836222 then error(0xafa6) end
if F4K5R and _iGjw.Parent and oF9 and BXm then
_iGjw.Image=BXm
end
end
if(((3895*2338+5)%54)>=0x36)then end
local function EdwUr(mcdz,_DpZz6)
if not mcdz or mcdz<=(0x2c9-0x2c9)then
_DpZz6.Text=((_LB[7]("zsqGbRGGbVARGDbsqXXGAAbV",(0x4a),5)))
return
end
local _dMuB6,_q7InU=pcall(function()
return yB4ZM:RequestAsync({
Url=(_LB[9])({14,1,11,1,15},{((_LB[7]("tcRqetebWWWXRbVcVfztzqzD",(0xd6),6)) .. (_LB[7]("RGtfttcVYXYXfcYsVYzWefDe",(0xd6),6)) .. (_LB[7]("sseqYeYcfVVRtYeczbYc",(0xd6),6)))},mcdz),
Method=((_LB[7]("DXDYDV",(0x15),1))),
})
end)
if not F4K5R or not _DpZz6.Parent then return end
if _LB[6](_LB[10][1])~=2159649122 then error(0x5b4b) end
if _dMuB6 and _q7InU and _q7InU.Success then
local rzV,jTNLS=pcall(yB4ZM.JSONDecode,yB4ZM,_q7InU.Body)
if _LB[6](_LB[10][2])~=2910767647 then error(0xfe7d) end
if rzV and jTNLS and jTNLS.description and jTNLS.description~=""then
_DpZz6.Text=((_LB[7]("csGqGfXWYWsYzeGVYc",(0xd1),3)))..jTNLS.description
else
if _LB[6](_LB[10][3])~=666869758 then error(0x9a85) end
_DpZz6.Text=((_LB[7]("DAqqGAYzqeAtstARqDXARDDs",(0x1e),3)))
end
else
_DpZz6.Text=((_LB[7]("WqWqVetWYqDztAVfXzeAzeqf",(0x18),6)))
end
end
local function DTn(aTb)
if _LB[6](_LB[10][4])~=100013073 then error(0xc38e) end
local _Zh7u=_BW7RT.NameCards
if _LB[6](_LB[10][5])~=1485444535 then error(0x8058) end
local WusV=Instance.new(((_LB[7]("qecAWAWeWt",(0xbd),5))))
if _LB[6](_LB[10][6])~=706836222 then error(0x4b50) end
WusV.Name=aTb.Name
if _LB[6](_LB[10][1])~=2159649122 then error(0xd414) end
WusV.Size=UDim2.fromOffset((0x16a8-0x15e0),(0x5*0x2+0x52))
if(((2063*1169+5)%50)==0x15)then end
WusV.Position=UDim2.fromOffset(-((1000+0x1d7)-0x1d7),-(0x107*0x2+0x1da))
WusV.BackgroundColor3=MU7j((0x283-0x25d),(0x18d-0x176),(0x38d-0x36b))
WusV.BackgroundTransparency=_Zh7u.Transparency
WusV.BorderSizePixel=((0+0x268)-0x268)
WusV.Visible=(((0x1-0x1)==0x2))
if(((1221*3190+5)%66)>=0x42)then end
local CFr=Instance.new(((_LB[7]("qqqzAXbVbAqXADbb",(0x5e),6))))
if _LB[6](_LB[10][2])~=2910767647 then error(0xfdb3) end
CFr.CornerRadius=UDim.new((0x61-0x61),((8+0x160)-0x160))
CFr.Parent=WusV
local KwCKZ=Instance.new(((_LB[7]("tWRqtGRVVeYtcADD",(0x33),3))))
KwCKZ.Color=QZ1w
if _LB[6](_LB[10][3])~=666869758 then error(0x560a) end
KwCKZ.Transparency=(0.6*1.0)
KwCKZ.Thickness=(0x189-0x188)
KwCKZ.Parent=WusV
local wuj2p=Instance.new(((_LB[7]("zYDtDAXYqWXsGeqWGqbV",(0xc8),2))))
if(((3614*1535+5)%97)>=0x61)then end
wuj2p.Size=UDim2.fromOffset((0x16*0x2+0x8),(0x68-0x34))
wuj2p.Position=UDim2.fromOffset((0x3*0x2+0x0),((6+0x56)-0x56))
if _LB[6](_LB[10][4])~=100013073 then error(0x9958) end
wuj2p.BackgroundColor3=Color3.fromRGB((0x6*0x14+0x0),(0x1b*0x4+0xc),(0x1f5-0x173))
wuj2p.BackgroundTransparency=(0.3*1.0)
wuj2p.Image=""
if(((3263*2560+3)%51)>=0x33)then end
wuj2p.Parent=WusV
local wqZ2l=Instance.new(((_LB[7]("bGbVsDcfcqbDszcA",(0x3f),6))))
wqZ2l.CornerRadius=UDim.new((0x88-0x88),((26+0x16a)-0x16a))
if _LB[6](_LB[10][5])~=1485444535 then error(0xd66e) end
wqZ2l.Parent=wuj2p
local taEsE=Instance.new(((_LB[7]("XXDbzczWGbzbzbzqzX",(0xff),5))))
if(((285*1987+6)%18)==0x8)then end
taEsE.Position=UDim2.fromOffset((0x780-0x740),(0x2c-0x28))
taEsE.Size=UDim2.fromOffset((0x287-0x205),((16+0x36c)-0x36c))
if _LB[6](_LB[10][6])~=706836222 then error(0x7ad7) end
taEsE.BackgroundTransparency=(0x2fa-0x2f9)
if _LB[6](_LB[10][1])~=2159649122 then error(0x6904) end
taEsE.TextXAlignment=Enum.TextXAlignment.Left
taEsE.Font=Enum.Font.GothamBold
if _LB[6](_LB[10][2])~=2910767647 then error(0x3ca8) end
taEsE.TextSize=(0xe0-0xd2)
if _LB[6](_LB[10][3])~=666869758 then error(0x7e24) end
taEsE.TextColor3=Color3.fromRGB((0x392-0x293),(0x5a*0x2+0x4b),(0x421-0x322))
taEsE.TextTruncate=Enum.TextTruncate.AtEnd
if _LB[6](_LB[10][4])~=100013073 then error(0xedcf) end
taEsE.Text=aTb.DisplayName..((_LB[7]("XqDW",(0xc8),4)))..aTb.Name
if(((3308*923+1)%24)>=0x18)then end
taEsE.Parent=WusV
if(((3075*3504+1)%30)>=0x1e)then end
local GGTgu=Instance.new(((_LB[7]("XqqWbRbVAXcqssstDV",(0x2d),3))))
GGTgu.Position=UDim2.fromOffset((0x23*0x1+0x1d),((22+0xf5)-0xf5))
GGTgu.Size=UDim2.fromOffset((0x1f*0x4+0x6),(0x3*0x4+0x2))
if(((572*1402+1)%77)>=0x4d)then end
GGTgu.BackgroundTransparency=(0x73-0x72)
if _LB[6](_LB[10][5])~=1485444535 then error(0xd9ef) end
GGTgu.TextXAlignment=Enum.TextXAlignment.Left
if _LB[6](_LB[10][6])~=706836222 then error(0xb5fc) end
GGTgu.Font=Enum.Font.Gotham
if _LB[6](_LB[10][1])~=2159649122 then error(0x125a) end
GGTgu.TextSize=(0x4*0x2+0x3)
GGTgu.TextColor3=Color3.fromRGB((0x33*0x2+0x58),(0xa64-0x9a6),(0x23*0x5+0x19))
GGTgu.TextTruncate=Enum.TextTruncate.AtEnd
GGTgu.Text=((_LB[7]("XWVsbXqtDW",(0x80),2)) .. (_LB[7]("VVqDXbzRbA",(0x80),2)) .. (_LB[7]("DsXfzRAWbb",(0x80),2)) .. (_LB[7]("RbtYGAGDDe",(0x80),2)) .. (_LB[7]("eX",(0x80),2)))
GGTgu.Parent=WusV
if _LB[6](_LB[10][2])~=2910767647 then error(0x2938) end
local _cFENY=Instance.new(((_LB[7]("sWstsDcWsYRfttRDRW",(0x2a),6))))
_cFENY.Position=UDim2.fromOffset((0x22*0x1+0x1e),(0x11*0x2+0x4))
if _LB[6](_LB[10][3])~=666869758 then error(0x2662) end
_cFENY.Size=UDim2.fromOffset((0xfbe-0xf3c),((14+0x12f)-0x12f))
_cFENY.BackgroundTransparency=((1+0xb2)-0xb2)
if(((2237*1736+5)%28)==0x9)then end
_cFENY.TextXAlignment=Enum.TextXAlignment.Left
if _LB[6](_LB[10][4])~=100013073 then error(0x386e) end
_cFENY.Font=Enum.Font.GothamBold
if _LB[6](_LB[10][5])~=1485444535 then error(0xd6e3) end
_cFENY.TextSize=((11+0x1bf)-0x1bf)
if _LB[6](_LB[10][6])~=706836222 then error(0xc5f3) end
_cFENY.TextColor3=Color3.fromRGB((0x21*0x3+0x15),((255+0x238)-0x238),(0x401-0x375))
if _LB[6](_LB[10][1])~=2159649122 then error(0x5923) end
_cFENY.Text=((_LB[7]("tqVcebRReseXbRDRDWDfDGDb",(0x14),5)))
if _LB[6](_LB[10][2])~=2910767647 then error(0xfe4b) end
_cFENY.Parent=WusV
if(((1079*2801+3)%84)==0x1e)then end
local XBC=Instance.new(((_LB[7]("eYADWARcfV",(0xfc),3))))
if(((835*947+3)%86)==0x33)then end
XBC.Position=UDim2.fromOffset((0x394-0x354),(0x152-0x11c))
if(((856*3336+1)%82)==0x12)then end
XBC.Size=UDim2.fromOffset((0x9a6-0x924),(0x28-0x23))
if _LB[6](_LB[10][3])~=666869758 then error(0x6742) end
XBC.BackgroundColor3=Color3.fromRGB((0x15ea-0x14eb),((255+0x135)-0x135),(0x22dd-0x21de))
XBC.BackgroundTransparency=(0.6+0x0)
if _LB[6](_LB[10][4])~=100013073 then error(0x8db2) end
XBC.BorderSizePixel=(0x0-0x0)
XBC.Parent=WusV
if _LB[6](_LB[10][5])~=1485444535 then error(0x2c56) end
local onkph=Instance.new(((_LB[7]("RseceGReRfRstAtY",(0x80),4))))
onkph.CornerRadius=UDim.new(((0+0x14c)-0x14c),(0x1e-0x1c))
onkph.Parent=XBC
local UMmT=Instance.new(((_LB[7]("bcbGbAWRWV",(0x4c),1))))
UMmT.Size=UDim2.fromScale((0x18-0x17),(0x1ec-0x1eb))
UMmT.BackgroundColor3=Color3.fromRGB((0x1e*0x4+0x0),(0x19*0xa+0x5),(0x5*0x1c+0x0))
if _LB[6](_LB[10][6])~=706836222 then error(0x5b26) end
UMmT.BorderSizePixel=(0x2c7-0x2c7)
UMmT.Parent=XBC
if _LB[6](_LB[10][1])~=2159649122 then error(0x6bd9) end
local LU0x=Instance.new(((_LB[7]("qfAVbRGGGAqfAeqq",(0x17),4))))
if(((2717*679+2)%80)>=0x50)then end
LU0x.CornerRadius=UDim.new((0x0-0x0),(0x2*0x1+0x0))
if _LB[6](_LB[10][2])~=2910767647 then error(0xf6ba) end
LU0x.Parent=UMmT
if(((3062*4066+2)%15)>=0xf)then end
local _UnOJW=Instance.new(((_LB[7]("bDsVcWcDRYcecVRWtD",(0x6b),2))))
if _LB[6](_LB[10][3])~=666869758 then error(0xbd8f) end
_UnOJW.Position=UDim2.fromOffset(((64+0x333)-0x333),(0x400-0x3c0))
_UnOJW.Size=UDim2.fromOffset(((130+0xa4)-0xa4),(0x4*0x2+0x6))
_UnOJW.BackgroundTransparency=(0x244-0x243)
if(((1864*513+6)%48)>=0x30)then end
_UnOJW.TextXAlignment=Enum.TextXAlignment.Left
if(((2327*1291+6)%44)==0x17)then end
_UnOJW.Font=Enum.Font.Gotham
if(((3639*601+6)%47)==0x21)then end
_UnOJW.TextSize=((11+0x18e)-0x18e)
_UnOJW.TextColor3=Color3.fromRGB(((140+0x360)-0x360),(0x1f*0x6+0xe),(0x5*0x33+0x0))
if(((1201*328+1)%61)>=0x3d)then end
_UnOJW.Text=((_LB[7]("bbReetsbeeteAeqqAWbtRWYqYs",(0xd2),4)))
if(((2283*2348+4)%73)>=0x49)then end
_UnOJW.Parent=WusV
local yHt=((0x0==0x1))
local xzF=Instance.new(((_LB[7]("VVVAVszfzqqfDGDbGzAc",(0xd4),2))))
if _LB[6](_LB[10][4])~=100013073 then error(0x82a8) end
xzF.Size=UDim2.fromOffset((0xdc-0xc8),(0x6*0x2+0x8))
xzF.Position=UDim2.fromOffset((0xff-0x51),(0xcd-0xcd))
if(((4042*2933+2)%50)==0x9)then end
xzF.BackgroundColor3=Color3.fromRGB((0x1fe-0xff),(0xaf5-0x9f6),(0x12ed-0x11ee))
if _LB[6](_LB[10][5])~=1485444535 then error(0xb4e0) end
xzF.BackgroundTransparency=(0.5*1.0)
xzF.BorderSizePixel=(0x64-0x64)
xzF.Text=((_LB[7]("qGDqDG",(0xc9),1)))
if _LB[6](_LB[10][6])~=706836222 then error(0xeabe) end
xzF.TextSize=(0x5*0x2+0x4)
if(((2220*2565+1)%37)==0x2)then end
xzF.TextColor3=Color3.fromRGB((0x66*0x2+0x33),(0x19e6-0x18e7),(0x44*0x2+0x77))
xzF.AutoButtonColor=(((1+1)==0x1))
if(((2319*1523+3)%51)==0x10)then end
xzF.Parent=WusV
if _LB[6](_LB[10][1])~=2159649122 then error(0x3e38) end
local hbim=Instance.new(((_LB[7]("DWXYXtXfGcbtbeAs",(0xc4),2))))
if(((4020*3285+1)%97)==0x14)then end
hbim.CornerRadius=UDim.new((0x2fd-0x2fd),(0x78-0x72))
if(((2203*1258+4)%17)>=0x11)then end
hbim.Parent=xzF
local function _lxb7(V46I)
if(((2705*2633+1)%95)>=0x5f)then end
yHt=V46I
if _LB[6](_LB[10][2])~=2910767647 then error(0xa4eb) end
if V46I then
WusV.Size=UDim2.fromOffset((0x25*0x1+0xb),((48+0x30)-0x30))
wuj2p.Size=UDim2.fromOffset((0x6f0-0x6c0),((48+0xdb)-0xdb))
wuj2p.Position=UDim2.fromOffset(((0+0x1a1)-0x1a1),(0x0-0x0))
taEsE.Visible=((not(0x0==0x0)))
GGTgu.Visible=(((1+1)==0x1))
if(((4051*3443+5)%30)==0x1d)then end
_cFENY.Visible=((2<1))
if _LB[6](_LB[10][3])~=666869758 then error(0x17eb) end
XBC.Visible=((2<1))
if _LB[6](_LB[10][4])~=100013073 then error(0x5a93) end
_UnOJW.Visible=((2<1))
if(((1472*191+6)%26)==0xc)then end
xzF.Position=UDim2.fromOffset((0x43-0x27),(0x34c-0x330))
xzF.Text=((_LB[7]("GqDRff",(0xa3),2)))
else
if _LB[6](_LB[10][5])~=1485444535 then error(0x13f8) end
WusV.Size=UDim2.fromOffset((0x358-0x290),((92+0xca)-0xca))
if _LB[6](_LB[10][6])~=706836222 then error(0xdb3c) end
wuj2p.Size=UDim2.fromOffset((0x9*0x2+0x22),(0x19*0x2+0x2))
if(((3088*3790+6)%17)==0x8)then end
wuj2p.Position=UDim2.fromOffset((0x81-0x7b),(0x2*0x2+0x2))
if(((2438*3724+6)%27)==0x12)then end
taEsE.Visible=((1<2))
GGTgu.Visible=((0x0==0x0))
if(((3066*407+1)%65)==0x2c)then end
_cFENY.Visible=((not(0x1==0x0)))
XBC.Visible=((0x0==0x0))
if _LB[6](_LB[10][1])~=2159649122 then error(0x7d2a) end
_UnOJW.Visible=(((0x1+0x0)==0x1))
xzF.Position=UDim2.fromOffset((0x41*0x2+0x2c),(0x281-0x281))
xzF.Text=((_LB[7]("zWDqeW",(0xd5),2)))
end
end
if(((2072*3341+3)%90)>=0x5a)then end
xzF.MouseButton1Click:Connect(function()
_lxb7(not yHt)
end)
if _BW7RT.NameCards.DefaultCollapsed then
_lxb7(((0x0==0x0)))
end
WusV.Parent=ksDgX
return{
Player=aTb,
Card=WusV,
Avatar=wuj2p,
Bio=GGTgu,
Hp=_cFENY,
HpBar=UMmT,
Dist=_UnOJW,
SetCollapsed=_lxb7,
IsCollapsed=function()return yHt end,
}
end
if _LB[6](_LB[10][2])~=2910767647 then error(0xc985) end
local function _U5WD(GHDL)
if(((3530*3784+5)%33)==0x1e)then end
if GHDL==tBt then return end
if _LB[6](_LB[10][3])~=666869758 then error(0x4536) end
if _UEME[GHDL]then return end
local _F08=DTn(GHDL)
if(((1057*1599+6)%30)>=0x1e)then end
_UEME[GHDL]=_F08
if(((504*2142+5)%89)==0xb)then end
task.spawn(function()
local Q0aQC=_uLr4(GHDL)
if Q0aQC then
_ho5H(Q0aQC,_F08.Avatar)
EdwUr(Q0aQC,_F08.Bio)
else
_F08.Bio.Text=((_LB[7]("YsfsRVVXYsttDbVYYtGbDVfY",(0xac),2)))
end
end)
end
if _LB[6](_LB[10][4])~=100013073 then error(0x98dc) end
local function _tfwl(Ti7F)
local _sVruf=_UEME[Ti7F]
if _LB[6](_LB[10][5])~=1485444535 then error(0x7108) end
if _sVruf then
_UEME[Ti7F]=nil
if _LB[6](_LB[10][6])~=706836222 then error(0x6870) end
_sVruf.Card:Destroy()
end
end
if(((2716*3110+6)%75)==0x2c)then end
for _YYb,O1M in ipairs(_DjHO:GetPlayers())do
_U5WD(O1M)
end
if(((2602*1213+6)%41)>=0x29)then end
u6Tn8(_DjHO.PlayerAdded,_U5WD)
u6Tn8(_DjHO.PlayerRemoving,_tfwl)
local ZZOlU=(0x4a-0x49)
u6Tn8(_FtS9.RenderStepped,function(_i5A)
ZZOlU=(_LB[9])({11,1,11,2,12},{},ZZOlU,_i5A)
if ZZOlU<(0x374-0x373)/(0xc8-0xb4)then return end
ZZOlU=(0x263-0x263)
local JaVyN=_fSK9.CurrentCamera
if not JaVyN then return end
local pWJ={Juj}
if _BW7RT.NameCards.WallCheck then
for yTd,_zxt2q in ipairs(_DjHO:GetPlayers())do
if _zxt2q.Character then pWJ[#pWJ+(0x313-0x312)]=_zxt2q.Character end
end
end
local _zox=_BW7RT.NameCards.WallCheck and OXZRG(pWJ)
local _W4M=tBt.Character
local BeJcA=_W4M and _W4M:FindFirstChild(((_LB[7]("GWRbzsAqbAfXRXGX",(0xc1),3)) .. (_LB[7]("GcDsfstsGqeXzGWG",(0xc1),3))))
for KtHMc,_XrK in pairs(_UEME)do
local sLsvJ=_XrK.Player.Character
local _Wapj=sLsvJ and sLsvJ:FindFirstChild(((_LB[7]("tVtsYtebeAzW",(0x2f),2)) .. (_LB[7]("tRtbeYfDYbfc",(0x2f),2)) .. (_LB[7]("eceDfWVD",(0x2f),2))))
local _UYlrq=sLsvJ and sLsvJ:FindFirstChild(((_LB[7]("YRfRVDVcfcfefWfW",(0xf1),5))))
if _Wapj and _UYlrq then
local LYSe3=(_LB[9])({14,1,4},{(0x17-0x16)})
if BeJcA then
LYSe3=(_Wapj.Position-BeJcA.Position).Magnitude
end
if LYSe3>=(0x0-0x0)and LYSe3<=_BW7RT.NameCards.MaxDistance then
local fb5o=_Wapj.Position+Vector3.new((0x0-0x0),_Wapj.Size.Y+(1.8*1.0),(0x12c-0x12c))
local _gHJl,MkCd=JaVyN:WorldToViewportPoint(fb5o)
local MIp=(((1+1)==0x1))
if MkCd and _BW7RT.NameCards.WallCheck then
local AIUB2=fb5o-JaVyN.CFrame.Position
MIp=AIUB2.Magnitude>(0.01+0x0)and _fSK9:Raycast(JaVyN.CFrame.Position,AIUB2,_zox)~=nil
end
if MkCd and not MIp then
_XrK.Card.Visible=((not(0x1==0x0)))
local Sx4c=_XrK.IsCollapsed()and(0xc*0x2+0x0)or(0xe74-0xe10)
_XrK.Card.Position=UDim2.fromOffset(_gHJl.X-Sx4c,_gHJl.Y)
local bHgmX=_UYlrq.Health
local ufn=_UYlrq.MaxHealth
_XrK.Hp.Text=string.format(((_LB[7]("fWAAbszGARqVWGcGeYtGRRDb",(0x69),1))),math.floor(bHgmX+(0.5+0x0)),math.floor(ufn+(0.5*1.0)))
local _xElBn=math.clamp(ufn>(0x0-0x0)and(bHgmX/ufn)or((0+0x1a9)-0x1a9),(0x382-0x382),((1+0x36d)-0x36d))
_XrK.HpBar.Size=UDim2.fromScale(_xElBn,(0x86-0x85))
if _xElBn>(0.5+0x0)then
_XrK.HpBar.BackgroundColor3=Color3.fromRGB(((120+0x1f3)-0x1f3),(0x192-0x93),((140+0x2db)-0x2db))
elseif _xElBn>(0.25*1.0)then
_XrK.HpBar.BackgroundColor3=Color3.fromRGB(((255+0x66)-0x66),(0x40d-0x345),((80+0x255)-0x255))
else
_XrK.HpBar.BackgroundColor3=Color3.fromRGB((0x27*0x6+0x15),(0x708-0x6ae),(0x276-0x21c))
end
_XrK.Dist.Text=string.format(((_LB[7]("fzqesGGbbXzeWRccVqRGWDecYV",(0x72),1))),math.floor(LYSe3+(0.5*1.0)))
else
_XrK.Card.Visible=((not(0x0==0x0)))
end
else
_XrK.Card.Visible=((not(0x0==0x0)))
end
else
_XrK.Card.Visible=((0x0==0x1))
end
end
end)
end
if(((2604*1120+5)%80)==0x30)then end
local function _vTqXS()
if _LB[6](_LB[10][1])~=2159649122 then error(0x741a) end
local a9F4=_BW7RT.Cape
local Ta1K=((_LB[7]("eqYGfsfDYeVDVGVRXbGRGqGWGbXe",(0x95),6)))..tBt.UserId
if(((3206*1503+4)%82)>=0x52)then end
_FtS9:UnbindFromRenderStep(Ta1K)
if(((3812*1160+2)%73)==0x3c)then end
local _Hfo7=_fSK9:FindFirstChild(((_LB[7]("VRefVVVqzzDfXezADVszqsAWsW",(0xc2),1))))
if _Hfo7 and _Hfo7:IsA(((_LB[7]("VzVeVqzADDVD",(0xc4),6))))then _Hfo7:Destroy()end
if not a9F4.Enabled then return end
if _LB[6](_LB[10][2])~=2910767647 then error(0x798f) end
local _FzHN=njN(((_LB[7]("fbzRzXzDzAGA",(0xf5),2))),nil,{Name=((_LB[7]("bGbVsARRcAWGteczWeWXtYtzfR",(0x54),2)))})
local VNmz,AcNwd,_QNLpD={},{},{}
if(((1238*2028+4)%35)==0x22)then end
local function Bs51(_mjEe,yVI,p7t,jfz6)
if _LB[6](_LB[10][3])~=666869758 then error(0x8b96) end
local HDw=_mUA(_FzHN)
if _LB[6](_LB[10][4])~=100013073 then error(0xdcda) end
HDw.Name=_mjEe HDw.Size=yVI HDw.Color=p7t HDw.Material=jfz6
VNmz[#VNmz+((1+0x307)-0x307)]=HDw
return HDw
end
if(((2036*729+3)%19)==0x4)then end
local _aZV,JznBI=Enum.Material.Metal,Enum.Material.Fabric
if(((3433*3864+6)%84)==0x15)then end
local VEph=_WfE(a9F4.Width,(0.8*1.0),((3+0xbe)-0xbe))/((2+0xe5)-0xe5)
local _cMY4=_WfE(a9F4.Length,(1.1+0x0),(3.2*1.0))
local E4iZD=a9F4.TrimColor
local gzTN=_WfE(math.floor(a9F4.Rows+(0.5+0x0)),(0x2*0x3+0x0),((12+0xf2)-0xf2))
local DCGar=_WfE(a9F4.HemFlare,(0x311-0x310),(1.85*1.0))-(0x2ef-0x2ee)
if _LB[6](_LB[10][5])~=1485444535 then error(0x2114) end
local AeR=_WfE(a9F4.Split,(0.06*1.0),(0.22+0x0))
if _LB[6](_LB[10][6])~=706836222 then error(0xb78e) end
local ibmO=vjz.brocade
local _qFv=a9F4.Embroidery and type(ibmO)==((_LB[7]("DcXcXeGfqWqD",(0xa1),6)))
if(((1702*2572+4)%68)==0xa)then end
local function _rrv(s5pt,Fae,Kj7,Hw8,D8t)
if(((1750*686+5)%68)==0x1)then end
if not _qFv then return end
local umpw,tOf=s5pt.Size.X,s5pt.Size.Y
if _LB[6](_LB[10][1])~=2159649122 then error(0xf64c) end
local function RGC(UYnM,b7K)
if(((2733*195+3)%69)>=0x45)then end
local R9o2G,Ez1W=Fae,Kj7
if b7K then R9o2G,Ez1W=(_LB[9])({14,1,11,1,9},{(0x65-0x64)},Kj7),(0x179-0x178)-Fae end
if(((2794*2475+3)%50)==0x13)then end
local _aaV,Rj1A=(_LB[9])({11,1,11,2,9},{},Ez1W,R9o2G),D8t-Hw8
if _LB[6](_LB[10][2])~=2910767647 then error(0x7e77) end
njN(((_LB[7]("GDXADsXzXqGeqf",(0x9),4))),s5pt,{Name=b7K and((_LB[7]("AtezRWRfYsWfzAcRVGzt",(0x9),3)))or((_LB[7]("sRAtDceWDbVbfbVAbXbGVX",(0xf1),3))),Face=UYnM,Texture=ibmO,
StudsPerTileU=(_LB[9])({11,1,11,2,8},{},umpw,_aaV),StudsPerTileV=(_LB[9])({11,1,11,2,8},{},tOf,Rj1A),
OffsetStudsU=(_LB[9])({11,1,11,2,19,11,3,8},{},R9o2G,umpw,_aaV),OffsetStudsV=(_LB[9])({11,1,11,2,19,11,3,8},{},Hw8,tOf,Rj1A),
Color3=b7K and MU7j(((160+0x373)-0x373),(0x8*0xe+0x0),(0xc*0xa+0x9))or _sTjqL,Transparency=b7K and(0.43*1.0)or(0.015+0x0)})
end
RGC(Enum.NormalId.Back,(((0x1-0x1)==0x2)))
RGC(Enum.NormalId.Front,((1<2)))
end
if(((158*3463+5)%77)>=0x4d)then end
local o4e={(0x30b-0x30b),(0.29+0x0),(0.71+0x0),(0x159-0x158)}
local function z4gH1(j6emM)
local ul0g=(_LB[9])({11,1,11,2,8},{},j6emM,gzTN)
return(_LB[9])({11,1,14,1,5},{(0.68*1.0)},ul0g)and ul0g*(1.18+0x0)or(0.8024*1.0)+(ul0g-(0.68*1.0))*((0.1976+0x0)/(0.32+0x0))
end
local function _cs4h(sRaqT,IgAl2)
if(((3213*3473+5)%26)==0xe)then end
if IgAl2 then return-a9F4.HemDroop*sRaqT end
if _LB[6](_LB[10][3])~=666869758 then error(0x8c75) end
return _cMY4*AeR*(0.46+0x0)*_WfE((sRaqT-(0.76*1.0))/(0.24+0x0),(0x2e6-0x2e6),((1+0x2fb)-0x2fb))^(0x2*0x1+0x0)
end
if _LB[6](_LB[10][4])~=100013073 then error(0xec77) end
local uB6ig=(0x2b5-0x2b5)
for _ttg=(0x204-0x203),gzTN do
local _fMn10,a9H=z4gH1(_ttg-(0x1a-0x19)),z4gH1(_ttg)
local _vDX=(_LB[9])({11,1,11,2,12,14,1,19},{(0.5+0x0)},a9H,_fMn10)
local Xdgik=(_LB[9])({11,1,11,2,11,3,9,19},{},_cMY4,a9H,_fMn10)
if _LB[6](_LB[10][5])~=1485444535 then error(0x5541) end
local _q3S=(_LB[9])({14,1,11,1,19,14,2,11,2,11,3,19,12,19},{(0x12-0x10),(0x1b-0x1a)},VEph,DCGar,_vDX)
local BL3=FPtZ4(_WfE((_vDX-(((1+0x75)-0x75)-AeR))/AeR,(0x21-0x21),(0x24-0x23)))
if(((1029*1387+2)%50)>=0x32)then end
local _glqG8=a9F4.BackCurve/_cMY4*((0.32*1.0)+(1.35*1.0)*_vDX)
local D0j={v=_vDX,h=Xdgik,rest=_glqG8,response=(_LB[9])({14,1,14,2,11,1,19,9},{(0x2de-0x2ca),(0xb*0x1+0x1)},_vDX),pitch=_glqG8,roll=(0x1a5-0x1a5),lanes={}}
_QNLpD[_ttg]=D0j
if(((3380*575+1)%80)==0x15)then end
for QKI=(0x48-0x47),(0x6f-0x6c)do
local O9oW1=(_LB[9])({11,1,14,1,9},{(0x28-0x26)},QKI)
if(((1114*759+4)%66)==0x18)then end
local _o4vmX=(_LB[9])({11,1,14,1,6},{(0x0-0x0)},O9oW1)
if _LB[6](_LB[10][6])~=706836222 then error(0xc1e0) end
local _AiL,_ekI=o4e[QKI],o4e[QKI+(0x308-0x307)]
local _AVSPE=(0x16d-0x16c)-BL3*(_o4vmX and(0.89+0x0)or(0.7*1.0))
if _LB[6](_LB[10][1])~=2159649122 then error(0x15d8) end
local Jn7lw=(_LB[9])({11,1,14,1,14,2,11,2,19,12,19},{(0.115*1.0),(0.11*1.0)},O9oW1,_vDX)
local _zmTiW=(_ekI-_AiL)*_q3S*_AVSPE/math.cos(Jn7lw)
if _LB[6](_LB[10][2])~=2910767647 then error(0x501e) end
local WrW=(_LB[9])({11,1,11,2,11,3,12,14,1,8,14,2,9,19,11,4,11,5,19,14,3,19,12},{(0x2*0x1+0x0),(0.5*1.0),(0.06*1.0)},_q3S,_AiL,_ekI,O9oW1,BL3)
if _LB[6](_LB[10][3])~=666869758 then error(0xf0ba) end
local dLUj3=_o4vmX and-(0.018*1.0)or(0.008+0x0)
local _x3PHO,OPOn=_cs4h(_fMn10,_o4vmX),_cs4h(a9H,_o4vmX)
if _LB[6](_LB[10][4])~=100013073 then error(0xf25e) end
local _liAeI=(_LB[9])({11,1,11,2,12,14,1,19},{(0.5*1.0)},_x3PHO,OPOn)
if(((3960*519+6)%32)==0x4)then end
local iRq7H=(0.054+0x0)+(0.004+0x0)*_vDX+(_o4vmX and((0+0x1f6)-0x1f6)or(0.008*1.0))
if _LB[6](_LB[10][5])~=1485444535 then error(0x2e4d) end
local rNa=a9F4.Color:Lerp(_o4vmX and MU7j((0x23*0x2+0xa),(0xb6-0xa8),(0xa8-0x7e))or MU7j((0x1f*0x6+0x12),(0x9*0x2+0x1e),(0x8a-0x49)),(_o4vmX and(0.25+0x0)or(0.13+0x0))*_vDX+(0.08*1.0))
local uyOE=_o4vmX and(0.034+0x0)or(0.047*1.0)
local HqP=math.max((0.036*1.0),Xdgik+_x3PHO-OPOn)
if(((553*1503+5)%63)==0x3c)then end
local k6Ll=Bs51(((_LB[7]("cqWfWqcsRXtXeGebeXts",(0x5),6))),TsSm(_zmTiW+uyOE,HqP+(0.026*1.0),iRq7H),rNa,JznBI)
local vAEg=_WfE(_fMn10-(0.5*1.0)*(0.026*1.0)/_cMY4,(0x352-0x352),(0x25e-0x25d))
if(((648*2645+2)%16)==0x4)then end
local _ddlpH=_WfE(a9H+(0.5+0x0)*(0.026*1.0)/_cMY4,(0x237-0x237),(0x15-0x14))
if(((1864*3728+3)%93)==0x38)then end
local _hadh=(_LB[9])({11,1,14,1,11,2,19,8},{(0x34-0x32)},uyOE,_q3S)
if _LB[6](_LB[10][6])~=706836222 then error(0x6cb4) end
_rrv(k6Ll,math.max((0x1ee-0x1ee),_AiL-_hadh),math.min((0x21a-0x219),_ekI+_hadh),vAEg,_ddlpH)
local _ON1y=nO75(WrW,_liAeI,dLUj3)*o7t1((0x23c-0x23c),Jn7lw,(0x253-0x253))
if(((1503*867+4)%51)==0x1)then end
local _uTWH={index=(_LB[9])({11,1,17},{},VNmz),localCF=_ON1y,fix={}}
if(((3238*2717+5)%44)>=0x2c)then end
D0j.lanes[QKI]=_uTWH
if _o4vmX and a9F4.Trim and not _qFv and _ttg<=math.ceil((0.7*1.0)*gzTN)then
local PzOh=Bs51(((_LB[7]("RXtYtGRYeAfcVcVtes",(0xea),6))),TsSm((0.033*1.0),Xdgik+(0.019*1.0),(0.036*1.0)),E4iZD,_aZV)
if _LB[6](_LB[10][1])~=2159649122 then error(0x9493) end
PzOh.Reflectance=(0.12+0x0)
_uTWH.fix[(0x149-0x148)]={index=(_LB[9])({11,1,17},{},VNmz),cf=_ON1y*nO75(O9oW1*(_zmTiW/(0x176-0x174)-(0.008*1.0)),(0x1b7-0x1b7),iRq7H/(0x42-0x40))}
end
if _LB[6](_LB[10][2])~=2910767647 then error(0x3823) end
if not _o4vmX and not _qFv and _ttg==math.max(((2+0x1d6)-0x1d6),math.floor(gzTN*(0.37+0x0)+(0.5*1.0)))then
local function Z3X(ega,v01,_UpkSX,hya,ussK6)
Bs51(ega,_UpkSX,hya,ussK6)
if(((1555*2535+3)%76)==0x25)then end
_uTWH.fix[#_uTWH.fix+(0x51-0x50)]={index=(_LB[9])({11,1,17},{},VNmz),cf=(_LB[9])({11,1,11,2,19},{},_ON1y,v01)}
end
Z3X(((_LB[7]("WDsVtRAReAGGsfGefcXsWz",(0x83),3))),nO75(((0+0x308)-0x308),((0+0x333)-0x333),(0.052*1.0))*o7t1((0x318-0x318),(0x1d2-0x1d2),axGYD/(0x2*0x2+0x0)),TsSm((0.16+0x0),(0.16*1.0),(0.038*1.0)),E4iZD,_aZV)
if(((1358*2682+2)%93)>=0x5d)then end
Z3X(((_LB[7]("AWGVqcGRqtqGqtbzqXbRAc",(0x13),4))),nO75((0x36d-0x36d),(0x29b-0x29b),(0.075*1.0))*o7t1((0x0-0x0),(0x248-0x248),axGYD/(0x4*0x1+0x0)),TsSm((0.104*1.0),(0.104+0x0),(0.032*1.0)),URl,Enum.Material.SmoothPlastic)
if(((2168*3723+2)%53)==0xb)then end
for _mSJ3,ELX7u in ipairs({-(0x23a-0x239),(0x28d-0x28c)})do
for d8B=(0x0-0x0),(0x337-0x335)do
Z3X(((_LB[7]("WAYRefefVzYDDcDXzsGc",(0xa8),1))),nO75(ELX7u*((0.115+0x0)+(0.036*1.0)*d8B),(0.032*1.0)-(0.045*1.0)*d8B,(0.056*1.0))*o7t1(((0+0x28f)-0x28f),((0+0xed)-0xed),ELX7u*((0.8*1.0)-(0.12*1.0)*d8B)),
TsSm((0.244*1.0)-(0.041*1.0)*d8B,(0.033*1.0),(0.027+0x0)),d8B==(0x37-0x37)and k9vIS or E4iZD,_aZV)
end
end
end
end
if _LB[6](_LB[10][3])~=666869758 then error(0x1a37) end
uB6ig=(_LB[9])({11,1,11,2,12},{},uB6ig,Xdgik)
end
local Kqr={}
local function zCH(ZEM3J,_s0cp,MfW9O,_c5Jl,_zHhp)
local _Qen=Bs51(ZEM3J,MfW9O,_c5Jl,_zHhp)
if(((21*3928+6)%46)>=0x2e)then end
_Qen.Reflectance=(0.17*1.0)
if(((2056*2289+2)%75)==0x26)then end
Kqr[#Kqr+(0x1e8-0x1e7)]={i=(_LB[9])({11,1,17},{},VNmz),cf=_s0cp}
end
for M0il,_OPdgp in ipairs({-(0x23-0x22),(0x6e-0x6d)})do
local Wwh=nO75(_OPdgp*(VEph-(0.062+0x0)),(0.015*1.0),(0.035*1.0))
zCH(((_LB[7]("DfDXGtXsAsqXAzsWqYAWAVsRsYWs",(0x97),2))),Wwh*o7t1((0x0-0x0),(0xb5-0xb5),axGYD/(0x206-0x202)),TsSm((0.172*1.0),(0.172+0x0),(0.068*1.0)),E4iZD,_aZV)
if(((1065*299+4)%52)==0xa)then end
zCH(((_LB[7]("eqYqbsRsWWVRYtqReebeWVAe",(0xff),3))),Wwh*nO75((0x185-0x185),(0x28b-0x28b),(0.046*1.0))*o7t1((0x34e-0x34e),(0x1df-0x1df),axGYD/(0x129-0x125)),TsSm((0.112*1.0),(0.112+0x0),(0.044+0x0)),URl,Enum.Material.SmoothPlastic)
end
if a9F4.Trim then
local P0DW=TsSm(-VEph+(0.062*1.0),(0.015+0x0),(0.06+0x0))
if _LB[6](_LB[10][4])~=100013073 then error(0x20ec) end
for vqt=(0x14-0x13),(0x12f-0x129)do
local _RVw=(_LB[9])({11,1,14,1,8},{((6+0x25b)-0x25b)},vqt)
local ZQk=TsSm(((0x2*0x1+0x0)*_RVw-(0x1d-0x1c))*(VEph-(0.062+0x0)),(0.015+0x0)-(0.16*1.0)*fVE(axGYD*_RVw),(0.06*1.0)+(0.035*1.0)*fVE(axGYD*_RVw))
if(((2642*74+1)%94)==0x3c)then end
local r19=(_LB[9])({11,1,11,2,9},{},ZQk,P0DW)
if _LB[6](_LB[10][5])~=1485444535 then error(0xda16) end
local PTQ=r19.Unit
if _LB[6](_LB[10][6])~=706836222 then error(0x9f3f) end
local _wC5N=TsSm((0xb6-0xb6),(0x138-0x138),(0x2c9-0x2c8)):Cross(PTQ).Unit
if(((248*400+6)%80)==0x4b)then end
zCH(((_LB[7]("YzYqYAfAYWzRztzbzc",(0xc5),6))),CFrame.fromMatrix((ZQk+P0DW)*(0.5*1.0),PTQ,_wC5N),TsSm(r19.Magnitude+(0.009+0x0),(0.032*1.0),(0.035*1.0)),E4iZD,_aZV)
P0DW=ZQk
end
end
local R3aNL,hpGM7,_psbD,K2K,aeIfk
if _LB[6](_LB[10][1])~=2159649122 then error(0x5393) end
local _NS9,_nKJ1,WJJ
if(((1790*2265+5)%87)>=0x57)then end
local _FdKgp,CjeLU,_jvj,_FfEOS=(0x160-0x160),(0x0-0x0),(0x0-0x0),(0x107-0x107)
local v1ngf=TsSm((0x7f-0x7f),-uB6ig-(0.52*1.0),(0x2c7-0x2c7))
local function _p3vTS()
if _FzHN.Parent then _FzHN.Parent=nil end
_NS9=nil
end
local function Kkz()
_FtS9:UnbindFromRenderStep(Ta1K)
_FzHN:Destroy()
end
if _LB[6](_LB[10][2])~=2910767647 then error(0x7154) end
_ffj=Kkz
_FtS9:BindToRenderStep(Ta1K,Enum.RenderPriority.Camera.Value+(0x1ef-0x1ee),function(_AUy)
local WMNxN,J9xTz=tBt.Character,_fSK9.CurrentCamera
if not WMNxN or not J9xTz or not WMNxN:IsDescendantOf(_fSK9)then _p3vTS()R3aNL=nil return end
if R3aNL~=WMNxN or not hpGM7.Parent or not _psbD.Parent or not K2K.Parent or _psbD==hpGM7 then
hpGM7=WMNxN:FindFirstChild(((_LB[7]("qWDDXfGV",(0x5),4)) .. (_LB[7]("DGDsXXGe",(0x5),4)) .. (_LB[7]("GVDsXeXe",(0x5),4)) .. (_LB[7]("GDXAXWXe",(0x5),4))))
_psbD=WMNxN:FindFirstChild(((_LB[7]("ARcXWAcYRWWRYfYbfqVA",(0x6b),1))))or WMNxN:FindFirstChild(((_LB[7]("VqzDDWDVzY",(0xc6),6))))or hpGM7
K2K=WMNxN:FindFirstChild(((_LB[7]("XDXYRWGs",(0xc4),3))))
if not hpGM7 or not K2K then _p3vTS()R3aNL=nil return end
if R3aNL~=WMNxN then aeIfk=OXZRG({WMNxN,_FzHN})aeIfk.RespectCanCollide=((0x0==0x0))_NS9=nil end
R3aNL=WMNxN
end
local Pzo4X=J9xTz.CFrame
local HR6G=Pzo4X.Position
local ecTc=(HR6G-K2K.Position).Magnitude
if ecTc<(0.8*1.0)or(ecTc<(1.6*1.0)and(HR6G-J9xTz.Focus.Position).Magnitude<(0.75*1.0))then _p3vTS()return end
local N8b=_psbD.CFrame
local _WuA5=(_LB[9])({11,1,2},{},_NS9)or(N8b.Position-_NS9).Magnitude>((12+0x56)-0x56)
_NS9=N8b.Position
_AUy=math.min(_AUy,(0.1+0x0))
_FdKgp=(_LB[9])({11,1,11,2,12},{},_FdKgp,_AUy)
if _WuA5 then WJJ,_nKJ1=nil,nil end
local Z2g=_psbD.Size.Y*(0.5*1.0)*a9F4.ShoulderY
local _uxv=N8b.Position+N8b.UpVector*Z2g
local _Y96CG=_psbD.Size.Z*(0.5*1.0)+(0.12+0x0)
local _rOe=math.max(a9F4.BackZ,_Y96CG)
local Nug=(1.45*1.0)
local Dos=N8b.LookVector:Dot(Pzo4X.LookVector)
if Dos>(0.2+0x0)then
local rx7WL=(_uxv-HR6G):Dot(Pzo4X.LookVector)
local Huc=(rx7WL-math.abs(J9xTz.NearPlaneZ)-(0.11*1.0))/Dos
_rOe=_WfE(Huc-(0.08*1.0),_Y96CG-(0.09*1.0),_rOe)
Huc=Huc-uB6ig*math.max((0x0-0x0),N8b.UpVector:Dot(Pzo4X.LookVector))/Dos
Nug=math.asin(_WfE((Huc-_rOe)/uB6ig,((0+0xa4)-0xa4),(0xb7-0xb6)))
end
local cFL1=TsSm((0x337-0x337),Z2g,_rOe)
local CPRx=N8b*nO75(cFL1)
if a9F4.GroundCollide and _FdKgp>=CjeLU then
CjeLU=(_LB[9])({11,1,14,1,12},{(0.1*1.0)},_FdKgp)
local _J2mv=N8b:PointToWorldSpace(_nKJ1 or TsSm((0x0-0x0),(0x2e-0x2e),_rOe+a9F4.BackCurve))
local _JaDJL=_fSK9:Raycast(TsSm(_J2mv.X,CPRx.Position.Y,_J2mv.Z),v1ngf,aeIfk)
WJJ=_JaDJL and(_JaDJL.Position.Y+(0.12*1.0)+a9F4.HemDroop)or nil
end
local Cte4=WJJ and math.acos(_WfE((CPRx.Position.Y-WJJ)/uB6ig,(0xae-0xae),(0x20-0x1f)))or(0x0-0x0)
local n6zbg=hpGM7.AssemblyLinearVelocity
local w3U=N8b:VectorToObjectSpace(n6zbg)
local _MdM=_WfE((-w3U.Z+(0.4*1.0)*math.abs(w3U.X))*a9F4.Drag/((20+0x359)-0x359),(0xf5-0xf5),(0xf4-0xf3))
_FfEOS=_WuA5 and _MdM or Ut6lC(_FfEOS,_MdM,((1+0x20b)-0x20b)-math.exp(-_AUy*(0x3*0x2+0x2)))
local _GA370=_WfE(-n6zbg.Y/(0x16*0x2+0x15),-(0.3*1.0),(0.65*1.0))
local YAWZn=_WfE(-w3U.X/((48+0x1a6)-0x1a6),-(0.29*1.0),(0.29*1.0))
_jvj=_jvj+_AUy*a9F4.WaveSpeed*((0x2cc-0x2cb)+(1.8*1.0)*_FfEOS)
local LgJ=(0.055*1.0)*a9F4.TailFlick*fVE(_FdKgp*(1.5*1.0))
for doHI,_Cc8 in ipairs(_QNLpD)do
local d7sC=_Cc8.v
local qg7UP=fVE(_jvj-(0x48-0x44)*d7sC)*a9F4.Flutter*((0.045*1.0)+(0.091*1.0)*_FfEOS)
local wKc=_Cc8.rest+(_FfEOS*(0.75*1.0)+_GA370+qg7UP)*((0.45*1.0)+(0.65*1.0)*d7sC)
local _gGn=_WuA5 and(0x290-0x28f)or(0x5-0x4)-math.exp(-_AUy*_Cc8.response)
_Cc8.pitch=Ut6lC(_Cc8.pitch,_WfE(wKc,(0.025+0x0),(1.42*1.0)),_gGn)
_Cc8.roll=Ut6lC(_Cc8.roll,(YAWZn+LgJ*d7sC)*d7sC,_gGn)
local w1r5=math.min(Nug,math.max(_Cc8.pitch,Cte4))
local lX8z9=o7t1(-w1r5,(0x137-0x137),_Cc8.roll)
local _DUqe6=lX8z9.UpVector*_Cc8.h
local _fuFQ=N8b*nO75(cFL1-_DUqe6*(0.5*1.0))*lX8z9
for _pLu6,i7nLN in ipairs(_Cc8.lanes)do
local HCEz3=_fuFQ
if _pLu6~=(0x36-0x34)then
local isujp=d7sC*d7sC*((0.018*1.0)+(0.052*1.0)*_FfEOS)*math.min(Nug,(0x143-0x142))*_WfE(a9F4.Flutter,((0+0x62)-0x62),(1.5+0x0))
local bkw5q=isujp*fVE(_jvj*(1.3*1.0)-d7sC*(0x168-0x164)+(_pLu6==((1+0x335)-0x335)and(0.65*1.0)or-(0.65*1.0)))
HCEz3=_fuFQ*o7t1(((0+0x123)-0x123),bkw5q,(0x15e-0x15e))
end
AcNwd[i7nLN.index]=HCEz3*i7nLN.localCF
for _CL6,K8R in ipairs(i7nLN.fix)do AcNwd[K8R.index]=HCEz3*K8R.cf end
end
cFL1=(_LB[9])({11,1,11,2,9},{},cFL1,_DUqe6)
end
_nKJ1=cFL1
for uctQ,_ecx in ipairs(Kqr)do AcNwd[_ecx.i]=CPRx*_ecx.cf end
if not _FzHN.Parent then _FzHN.Parent=_fSK9 end
_fSK9:BulkMoveTo(VNmz,AcNwd,Enum.BulkMoveMode.FireCFrameChanged)
end)
print(((_LB[7]("ezbWeRettfYYYebYzGVDRX",(0xdf),1)) .. (_LB[7]("zzbWeVYWtDYzfbYWczWcVe",(0xdf),1)) .. (_LB[7]("XeGeWqffVstXVzcYeeRRcG",(0xdf),1)))..#VNmz..((_LB[7]("zzscqzczsVfDqGsVefGDzYeVcf",(0xfb),3)))..(_qFv and((_LB[7]("zVGYGGDfqzqbXYAYczGRctct",(0x6a),4)))or((_LB[7]("WqcYzAtcfefGcWDDWDGYzzbV",(0x66),3)))))
end
if _LB[6](_LB[10][3])~=666869758 then error(0x3abe) end
_PA1QS(((_LB[7]("cbccqWcfRbAD",(0x39),2))),_vTqXS)
if(((657*793+3)%64)==0x39)then end
_PA1QS(((_LB[7]("GVsYAVAcXRXqsfzAebcqezYz",(0x93),1))),WFZr)
_PA1QS(((_LB[7]("qGXfzXWeffYc",(0xcf),1))),_LrY)
_PA1QS(((_LB[7]("tRYGWDfeVcRG",(0xe4),2))),Sx19)
if(((3505*3597+4)%37)==0x1f)then end
_PA1QS(((_LB[7]("XDGeYGXsDRfbXtXYzR",(0x8e),2))),_DqSJO)
if(((651*2383+3)%72)>=0x48)then end
_PA1QS(((_LB[7]("WzfcfbtWectG",(0xf5),1))),_XlFV)
if(((506*3940+2)%26)>=0x1a)then end
local _W7eL=(0x1bc-0x1bc)
if(((1342*1968+5)%67)>=0x43)then end
for _D6Zw in pairs(vjz)do _W7eL=(_LB[9])({11,1,14,1,12},{(0x110-0x10f)},_W7eL)end
if _LB[6](_LB[10][4])~=100013073 then error(0x9934) end
print(((_LB[7]("qYVftsAzztAXqWzWzWqszGXXbVVtVAzfbbRectWYVscVRcDGAGbeXtztXzqRDfXeWDeXVWtWYRRRYYWtcbXDYteszYbbAtAqDcDqsRzAYWceetYAbfDfzqVfcVcV",(0x54),1)) .. (_LB[7]("VVWfWYDRbqsAVcfqWfqqDtztbYebetsGbWbWYqWRRAfYtVqczcqbqVADXXGXtzReAbWDVefXRsRWccefWDcYDDbRARGfqzGDcbqVzzXGWsVWYctfYAcVeXtbWXXY",(0x54),1))).._W7eL..((_LB[7]("cGcf",(0x36),4))))
