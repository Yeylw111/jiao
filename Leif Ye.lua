--[[ This file is protected by ylw ]]
local NDD={}
NDD[1],NDD[2],NDD[3]=string.byte,string.char,table.concat
NDD[4]=(function()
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
NDD[6]=function(s)
local h=0
for i=1,#s do h=(h*131+NDD[1](s,i))%0x100000000 end
return h%0x100000000
end
NDD[5]={}
do local t="eqWYfsGAVbDzRcXt" for i=1,#t do NDD[5][NDD[1](t,i)]=i-1 end end
NDD[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=NDD[2](NDD[4](NDD[5][NDD[1](s,i*2-1)]*16+NDD[5][NDD[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=NDD[2]((NDD[5][NDD[1](s,i*2-1)]*16+NDD[5][NDD[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=NDD[4](NDD[5][NDD[1](s,i*2-1)]*16+NDD[5][NDD[1](s,i*2)],(k*j)%256) o[j]=NDD[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=NDD[2]((NDD[5][NDD[1](s,i*2-1)]*16+NDD[5][NDD[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=NDD[2](NDD[4](NDD[5][NDD[1](s,i*2-1)]*16+NDD[5][NDD[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=NDD[5][NDD[1](s,i*2-1)]*16+NDD[5][NDD[1](s,i*2)] o[j]=NDD[2]((255-((e-(k+j*9)%256))%256)) end
end
return NDD[3](o)
end
NDD[9]=function(_mZ,_VOF,...)
local DT={}
local Yv=0
local _le={...}
local _skh=1
while _skh<=#_mZ do
local _e3X=_mZ[_skh]
if _e3X==12 then _skh=_skh+1 Yv=Yv+1 DT[Yv]=_VOF[_mZ[_skh]]
elseif _e3X==16 then _skh=_skh+1 Yv=Yv+1 DT[Yv]=_le[_mZ[_skh]]
elseif _e3X==8 then Yv=Yv-1 DT[Yv]=DT[Yv]+DT[Yv+1]
elseif _e3X==9 then Yv=Yv-1 DT[Yv]=DT[Yv]-DT[Yv+1]
elseif _e3X==14 then Yv=Yv-1 DT[Yv]=DT[Yv]*DT[Yv+1]
elseif _e3X==11 then Yv=Yv-1 DT[Yv]=DT[Yv]/DT[Yv+1]
elseif _e3X==17 then Yv=Yv-1 DT[Yv]=DT[Yv]%DT[Yv+1]
elseif _e3X==2 then Yv=Yv-1 DT[Yv]=DT[Yv]//DT[Yv+1]
elseif _e3X==1 then Yv=Yv-1 DT[Yv]=DT[Yv]^DT[Yv+1]
elseif _e3X==19 then Yv=Yv-1 DT[Yv]=DT[Yv]..DT[Yv+1]
elseif _e3X==7 then Yv=Yv-1 DT[Yv]=DT[Yv]==DT[Yv+1]
elseif _e3X==15 then Yv=Yv-1 DT[Yv]=DT[Yv]~=DT[Yv+1]
elseif _e3X==18 then Yv=Yv-1 DT[Yv]=DT[Yv]<DT[Yv+1]
elseif _e3X==6 then Yv=Yv-1 DT[Yv]=DT[Yv]<=DT[Yv+1]
elseif _e3X==13 then Yv=Yv-1 DT[Yv]=DT[Yv]>DT[Yv+1]
elseif _e3X==10 then Yv=Yv-1 DT[Yv]=DT[Yv]>=DT[Yv+1]
elseif _e3X==5 then DT[Yv]=-DT[Yv]
elseif _e3X==4 then DT[Yv]=not DT[Yv]
elseif _e3X==3 then DT[Yv]=#DT[Yv]
end
_skh=_skh+1
end
return DT[Yv]
end
do
local ok3,b=pcall(function() return NDD[1]("A",1)==65 and NDD[2](66)=="B" and NDD[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc95b) end
end
NDD[10]={"e1e7259e2da3d4079c328dd","47d9f27d20c0","0cadb6b0b6c2ba25adf00d63","33b2065e8bf6f32a","48a118d798a5e55442cde659ecd1","0a00cdc01d0c3c"}
if NDD[6](NDD[10][1])~=3845042939 or NDD[6](NDD[10][2])~=1980653244 or NDD[6](NDD[10][3])~=452822159 or NDD[6](NDD[10][4])~=3144078948 or NDD[6](NDD[10][5])~=1664669895 or NDD[6](NDD[10][6])~=518886509 then error(0xf468) end
NDD[11]=loadstring or load
local _wYe5A,I0mT,gti,_Aw8,Nbc,YUa8,_q4n,MPtio,WiN,_AlI,SzEi
do
local VPdht,loy,_d1ZM,D7jB,_qYE,v0JhK,C3W,Aemn,kmt2,VRu1,CMOet,_eJR,CaO,_cYg7,_g8qsn,Iik9m,njC5,gdYB,_Z2x,d2S,ikyy,Hjsu,Mb1,UW1V,fd4Tx,lKj7s,_Pck,MDr1,FZkz,ZSPN,qXax,KGwvP,V2BAm,sB1,_l8Rb,sxSP,nxpk,_hVqu,l4P,_I76d,_x43AD,_PIow6,IWJ,_g7VB,HGssE,jOwV,hvxmn,wOlY6,PnLBT,uZK,azSc,KQm,_xL1gQ,_dZuCK,isYU,JbfG,WP8x0,J42,_Sfb,fPy,YvCM,_pxZ,mkm,_QWfy,_UR5,_Xyz,MPJu,L3v8o,i6YQ,_Dn8,kHw2,lqs,bwWip,_oSa6S,_rhm,MSj2F,_PdU,wvHRB,_fe0,wy4r
_wYe5A=(NDD[11])(game:HttpGet(((NDD[7]("cGztDRbsVqRsWYYGsfsWYAGYYceXeeXbtztbccRGDAzcztVGbVAAAsAYsXqbWAYXYYffWq",(0xb1),1)) .. (NDD[7]("czzWzfbWRYRXYcYGezqRYWWVYRqfszXbXztDRRRGXcDWzcVebVWRAcARfYsbGDWsWGqt",(0xb1),1)))))()
I0mT=_wYe5A:CreateWindow({
Title=((NDD[7]("cGXDXbXqbGRDcq",(0x71),4))),
Icon=((NDD[7]("VqGcAfGt",(0xf3),2))),
Author=((NDD[7]("sAzGsAqWtAbG",(0xb0),3))),
Folder=((NDD[7]("VeGcWcGRGVscYc",(0xea),2))),
Background=((NDD[7]("VGVtARGssqqsqYGGYqeDefqstttsVDcWcqDGtAzRbAVG",(0xe1),1)) .. (NDD[7]("VWVRYbWfqYeesGWeYAeRstetXzXeVzRYczDcDzRDbDbD",(0xe1),1)) .. (NDD[7]("VtbtAzYDftfXssWAAbeDqcqRXctWtzcscqzRzGVbbcbX",(0xe1),1)) .. (NDD[7]("VDDfYbWWqzqbeRARGtszfffVzbDsbcbtRXDszt",(0xe1),1))),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x1e*0x2+0x208),(0x31d-0x151)),
Transparency=(0.0+0x1-0x1),
Theme=((NDD[7]("eftftRqe",(0x4c),6))),
SideBarWidth=(0x2*0x64+0x0),
ScrollBarEnabled=((1<2)),
})
VPdht=I0mT.UIElements.Main
if VPdht then
local wbOF7=Instance.new(((NDD[7]("RczRRqcccGRXRszD",(0x83),4))))
wbOF7.Name=((NDD[7]("GRYAYXWVqqDVzWARzfbc",(0xb9),3)))
wbOF7.Thickness=(1.5+0x1-0x1)
if NDD[6](NDD[10][1])~=3845042939 then error(0xb507) end
wbOF7.Color=Color3.fromRGB((0x13*0x3+0x3),(0x40f-0x379),(0x7d*0x2+0x5))
if NDD[6](NDD[10][2])~=1980653244 then error(0xfcd7) end
wbOF7.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local NFI=Instance.new(((NDD[7]("RAWGsGcGRGcGWAYfqfbs",(0xc0),3))))
if(((3651*988+2)%32)==0xf)then end
NFI.Name=((NDD[7]("AzsefDWAeWYDWDWDYVYqYbWX",(0x9b),5)))
if(((3436*1147+4)%94)>=0x5e)then end
NFI.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1e9-0x1e9),Color3.fromRGB((0x4f*0x2+0x2a),(0x4c*0x2+0x53),(0x1dc-0xdd))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x39*0x2+0x6),(0x22*0x2+0x7a),(0x320-0x221))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x11b)-0x11b),(0x4*0x2+0x7a),((255+0x1fd)-0x1fd))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x7)-0x7),(0x23*0x2+0x0),(0x2*0x64+0x0))),
ColorSequenceKeypoint.new(((1+0x1b7)-0x1b7),Color3.fromRGB((0xd0-0xc8),((20+0x171)-0x171),(0xbf-0x83)))
})
if NDD[6](NDD[10][3])~=452822159 then error(0x94bc) end
NFI.Enabled=(((2-1)==0x1))
NFI.Offset=Vector2.new((0x0-0x0),(0x1db-0x1db))
if NDD[6](NDD[10][4])~=3144078948 then error(0x934c) end
wbOF7.Parent=VPdht
if NDD[6](NDD[10][5])~=1664669895 then error(0xfbe8) end
NFI.Parent=wbOF7
if NDD[6](NDD[10][6])~=518886509 then error(0x5bdb) end
task.spawn(function()
local _syC=((40+0x319)-0x319)
while VPdht and VPdht.Parent do
task.wait((0.01+0x0))
NFI.Rotation=(NFI.Rotation+_syC*(0.1*1.0))%((360+0x26b)-0x26b)
end
end)
end
I0mT:EditOpenButton({
Title=((NDD[7]("VcADYDAbAsGDfD",(0xf7),2))),
Icon="",
CornerRadius=UDim.new(((0+0x78)-0x78),(0x30-0x20)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x169-0x169),Color3.fromRGB((0x286-0x1be),((235+0x1b7)-0x1b7),(0x5f*0x2+0x41))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x23*0x2+0x14),(0x240-0x196),(0x67*0x2+0x31))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x350)-0x350),((110+0x17e)-0x17e),(0x71*0x2+0x1d))),
ColorSequenceKeypoint.new((0x159-0x158),Color3.fromRGB(((10+0xae)-0xae),(0x3c0-0x3a2),((80+0x20f)-0x20f)))
}),
Draggable=((0x0==0x0)),
})
if NDD[6](NDD[10][1])~=3845042939 then error(0xea3c) end

I0mT:Tag({
Title=((NDD[7]("eDsDVDVt",(0xe1),3)) .. (NDD[7]("RXtcXVXD",(0xe1),3)) .. (NDD[7]("XtfbbRbz",(0xe1),3)) .. (NDD[7]("tDWVfbVt",(0xe1),3)) .. (NDD[7]("sVeb",(0xe1),3))),
Color=Color3.fromHex(((NDD[7]("GWGRsfsXfGseWG",(0xfc),2))))
})
if NDD[6](NDD[10][2])~=1980653244 then error(0xccc9) end

I0mT:Tag({
Title=((NDD[7]("eAeGtztfXbXWcGDV",(0xf6),6))),
Color=Color3.fromHex(((NDD[7]("tVVcfsceWYzXst",(0x6d),3))))
})
I0mT:Tag({
Title=((NDD[7]("cDDcAXRzGDGbzcGbVYzqsDAWtYcf",(0x6),4)))..os.date(((NDD[7]("eGVDDWcXtWXDfsYD",(0x68),3)))),
Color=Color3.fromHex(((NDD[7]("RRffGRsftzYYXD",(0xd8),3))))
})
loy=I0mT:Tab({
Title=((NDD[7]("AXWXfWGtqDWtsttDqRsetAXz",(0x63),4))),
Icon=((NDD[7]("YWYVeGqz",(0x43),1))),
})
if(((264*3356+3)%28)==0x4)then end

_d1ZM=loy:Section({Title=((NDD[7]("eDtXtbeb",(0x4d),6)) .. (NDD[7]("seeWesYs",(0x4d),6)) .. (NDD[7]("feYbWctt",(0x4d),6)) .. (NDD[7]("YbYbWXWA",(0x4d),6))),Opened=((not(0x1==0x0)))})
if NDD[6](NDD[10][3])~=452822159 then error(0xea4b) end

_d1ZM:Paragraph({
Title=((NDD[7]("WqqsqDqesbWsqDDW",(0x35),5)) .. (NDD[7]("YzfqscfGsAfRsqzs",(0x35),5))),
Desc=((NDD[7]("WGDzcXGtebeXGGqAqVAtetWzfbWeYGfceGqtbYXcbWXqsVfRGRWcGsAVtXYYssGYYVGAsVeWssfReGAWAfqcfRszXfVqzeWDsGYzfXtYzfVRtAbcbVRRbAzGcfzVDqqDGGGzqXDWtYXcDDRYXVzqczRq",(0xbd),5)) .. (NDD[7]("bfeeqqDGcWDAcWAseqWcAYqDYefYeResffYeYqstYRYqsbfzfsWXsAfAYGftAbYtsfGcesADGfebGssYqeGqsYqGVsbXXqbGDqYefVYcfftfbYDqRezYbteqcbzYbcctbYcDDAttReDfRYcqzeRYXt",(0xbd),5))),
Image=((NDD[7]("eqeYeqqs",(0xb2),5))),
ImageSize=(0x24*0x1+0x4),
})
if(((2736*3397+6)%67)==0x36)then end

_d1ZM=loy:Section({Title=((NDD[7]("DbbcbVDV",(0xec),6)) .. (NDD[7]("XtDqDfcf",(0xec),6)) .. (NDD[7]("ctcVRRbX",(0xec),6)) .. (NDD[7]("cbcVRcRG",(0xec),6))),Opened=((0x0==0x1))})
_d1ZM:Paragraph({
Title=((NDD[7]("DRVVbYGq",(0xd3),1)) .. (NDD[7]("RezfbtWA",(0xd3),1)) .. (NDD[7]("zGcRcfYA",(0xd3),1)) .. (NDD[7]("RXcccfYq",(0xd3),1))),
Desc=((NDD[7]("WssGGVcDqWGVsV",(0xed),3)) .. (NDD[7]("zWceWzWcbbRefs",(0xed),3)) .. (NDD[7]("zYtGYtXXbcVfcA",(0xed),3))),
Image=((NDD[7]("bqVqAzAs",(0xd3),6))),
ImageSize=(0xc8-0xa0),
})
_d1ZM=loy:Section({Title=((NDD[7]("bDbYGAqcWDXtteqA",(0xd3),3)) .. (NDD[7]("RzWAtqtcftbzzszG",(0xd3),3))),Opened=((not(0x0==0x0)))})
_d1ZM:Paragraph({
Title=((NDD[7]("WqqsqDqesbWsqDDW",(0xb5),5)) .. (NDD[7]("YzfqscfGsAfRsqzA",(0xb5),5))),
Desc=((NDD[7]("AqqDstWttcWcYzXfYztzRzXAtRDzXDtsbfRfRzAVzzRVszDfDsfYVAsDWbDAcebA",(0xea),6)) .. (NDD[7]("VqGzqqYssRtsWDfqcDtXtsRWfeGbYeGWcVXYVWRtDsGAVDzVfDDVGAYWVfGVqsfY",(0xea),6))),
Image=((NDD[7]("XccccAcq",(0x2f),6))),
ImageSize=(0x21*0x1+0x7),
})
_d1ZM=loy:Section({Title=((NDD[7]("VqAcAWsW",(0xff),2)) .. (NDD[7]("YzAbGGWG",(0xff),2)) .. (NDD[7]("fzfWYXsR",(0xff),2)) .. (NDD[7]("ftfWYcYf",(0xff),2))),Opened=((not(0x0==0x0)))})
if NDD[6](NDD[10][4])~=3144078948 then error(0xacb3) end

_d1ZM:Paragraph({
Title=((NDD[7]("zqGtAXfW",(0xf0),1)) .. (NDD[7]("ccsYAWef",(0xf0),1)) .. (NDD[7]("DzYzYbqf",(0xf0),1)) .. (NDD[7]("cYYDYbqe",(0xf0),1))),
Desc=((NDD[7]("cXDYcGGzqzYfAtWAWefsYDeXfeYzeqszqAWebzXsXDbbWWfAGRYsARse",(0x41),5)) .. (NDD[7]("GRWWeAGGYXqszARqzGtcfAqbeAfbezYtsYWfYGszfzGsWWsYGsYssRsR",(0x41),5)) .. (NDD[7]("GReVqqGbesYRAWqeYcfVqXqzfeYzeqszqAWebzXsXDbbWWsAscYGAYsq",(0x41),5)) .. (NDD[7]("GqYfWzGAqqqsAWqeeWfVWeqzVbtAVfXtseYWqYsbssAtWWfGfV",(0x41),5))),
Image=((NDD[7]("RcRzRbzc",(0x94),4))),
ImageSize=(0xb*0x2+0x12),
})
_d1ZM=loy:Section({Title=((NDD[7]("XGcDcsXs",(0x29),6)) .. (NDD[7]("WRcXXqqq",(0x29),6)) .. (NDD[7]("qRqsebcz",(0x29),6)) .. (NDD[7]("qbqseDeY",(0x29),6))),Opened=((not(0x0==0x0)))})
_d1ZM:Paragraph({
Title=((NDD[7]("WbeceWeV",(0x31),5)) .. (NDD[7]("fsYqeXfX",(0x31),5)) .. (NDD[7]("YYsbfssX",(0x31),5)) .. (NDD[7]("fzsVfssc",(0x31),5))),
Desc=((NDD[7]("VAfDWbtXfzsztXGDtVqXXsbWDs",(0x10),3)) .. (NDD[7]("qVfXGsqWWsVWqbDVeXRbtzGXVG",(0x10),3)) .. (NDD[7]("WzfXzbADRXssRWcssWezVbAXWV",(0x10),3)) .. (NDD[7]("DVDVeXVDzzWXVstWVsWWRz",(0x10),3))),
Image=((NDD[7]("eetXtRte",(0x61),4))),
ImageSize=(0xf*0x2+0xa),
})
if(((1356*3158+5)%20)==0xa)then end

_d1ZM=loy:Section({Title=((NDD[7]("VsRYzeAeDtDzDeVe",(0x2d),2)) .. (NDD[7]("bAVRVAAXAbAeGRVD",(0x2d),2))),Opened=((not(0x0==0x0)))})
if(((3112*2374+4)%28)>=0x1c)then end

_d1ZM:Paragraph({
Title=((NDD[7]("qtYYYeYDAtYzeefV",(0x28),5)) .. (NDD[7]("esGAAAGRAqsWfzsD",(0x28),5))),
Desc=((NDD[7]("cszetssWfRGGYbfAfeXRDcVqRYbfcDzbXYRcsVcXzbRWfbYYGGYzscseqtbXzReqAsqeqszYtXXWbbeYYAfGWbqsWsGDAVReceWztebYzAcGXARqVttYqtGsWcYGsRfqfzXbRGcsYDXzDfVYcqcYcYzDcqtVGqqfWGbVbGXsXzXGebscbDWAeXecGXYsYsesezsztzXqceRDcWDXDWVzRscYWDtWbzzRcGRzccVqRXctGbYRWqVsXXXcYtszfXXfDczsRRVbXWDDtbXXfqDczeAzYfYGWcsqfqetffDstAzDDzeqGVAYVGcbRqGWqRqqbbsXGRARczRqcRXebGVYcVzstYzWRzRDbzWsesbfVWbqXRYRGqfDXsVDDWRYVRcADbRXXfbcesWsAzYceAWAGVfGeRGbbYWeWtesqVDYcGReVDXGqsAfYDWbstAbADeGfWGDYbWAeRetcbRRXcVscXXzGtezqfVeVcXstVeWssAWXDzcDzczRDtRzttRcbzezDzsVVscfsGsYzGcfeXfbqDYRtbbtAGeGzfs",(0x81),1)) .. (NDD[7]("DXAcqzWeWAGqfqetsXDWtGbGzscWcctbGtscsGDsAAWVqVstfVstesfbscXqbRzbqteRGGAsVfXfRtGRqqqVsGqsGzYqGtGXqzbWzeqfeDqqGRzRRYRsGbeVYefXYffWWbftAARfYzWqYRRXbGtAzsReXsbtefqfAGefYbWefbAccXRbWVYYRfbAbzDWRscRVAtzqAARWWYcVXtVtVRYqGGtbttWzGbccDtWcYVecGXYzXDzVVbYWAAeAeeeAXDXYRWVeGqsYWWezbRccqtYttDtbXbbXfYAAqGfqRzcbWtbVqbRDYRYtqVVtYeDDGbfVebzWXfbGWeDfezYteDzDVcVcGXcsGfAseDzAqYceesDAWAVcfRfWXWctWDcVsDfcstGVcXbYWGDWsqDsqAbGtXtcWcbWftfbcbXcctsXDzVRAXAGeqbWefVWGAcXGcVReczXqbWzYRDVfRVzqXqRbbVecWRfqWVqGtVXVRzcWqVVczWRqDYRYDstfRDbYYDecDVbbbzXWWDfefqqXzsbstVbWzsDYRsRqVc",(0x81),1)) .. (NDD[7]("YDWefRecfWWDfcfqRsYqYXYcRcDRcszGcscDbcWzWfDRbtbAXGYfAtsWqXzcVqqWqDqsGVzYtXRAbzWfqbbWVeVRWtAYfcqGGDbftcVVDDeRAbAAfGbGecqDARYbYsWAADGbeXAzDeXGVsVeesAsAXAcVtcWYeAAqAWGscGqAsYzsGsqYsWfeXecctcAtzVGRDRqGcWVYAbRVfXAtGVRbVbfGsWfqcqtqXDRRRcXbftAqcDcbGbcXeWDszfRqYDtDYtXDADfDAttcVVtcXWWAGqGYssWscAbXDcDcGWsseAYfYfqGGqsqWqVqYtYDebYVebzWXADGcebseDVtqDqVbcVRcXRftfebzeqeYfRYsYetVXDRVcYXGzRDARtVbXADbXeXAbRqGetAbYRYeWGAfADeXfcDRWsWDesqVDecAcRVzRcWGAGefeDsXAcARcsczcsWVtWbbDAcDcAcAVstVXsGtezqXVsVVXstVecfDscXVDqDGcAtVXAztcXRRGbYqezfXWYAzWDfqAXRWYfYXYcRcDRtGzfXXXt",(0x81),1))),
Image=((NDD[7]("sXVeqWDf",(0xc2),3))),
ImageSize=(0x230-0x208),
})
if NDD[6](NDD[10][5])~=1664669895 then error(0xa638) end

_d1ZM=loy:Section({Title=((NDD[7]("qYebqeXe",(0x52),1)) .. (NDD[7]("AtYsqRDG",(0x52),1)) .. (NDD[7]("ebscsAzG",(0x52),1)) .. (NDD[7]("AqsRsAzG",(0x52),1))),Opened=(((0x1-0x1)==0x2))})
_d1ZM:Paragraph({
Title=((NDD[7]("AXYeYYGYqfeVeYqY",(0x57),6)) .. (NDD[7]("GcGAsRssfDfYYAeb",(0x57),6))),
Desc=((NDD[7]("cbDfcqRfzYfR",(0x7d),4)) .. (NDD[7]("YReAsbtzeeVs",(0x7d),4)) .. (NDD[7]("cbDfcqsfXtqq",(0x7d),4)) .. (NDD[7]("GYeDtXsseDXR",(0x7d),4)) .. (NDD[7]("GsWGYWsVezqD",(0x7d),4))),
Image=((NDD[7]("bDVDVfAX",(0xdc),6))),
ImageSize=(0x5c8-0x5a0),
})
if(((812*4049+4)%77)==0x25)then end

_d1ZM=loy:Section({Title=((NDD[7]("YtXsXftR",(0x66),1)) .. (NDD[7]("sYcbXVzD",(0x66),1)) .. (NDD[7]("WszqDYDD",(0x66),1)) .. (NDD[7]("sczeDYDD",(0x66),1))),Opened=(((0x1-0x1)==0x2))})
if NDD[6](NDD[10][6])~=518886509 then error(0x7924) end

_d1ZM:Paragraph({
Title=((NDD[7]("XftVtAXt",(0x63),4)) .. (NDD[7]("zVXRtYDb",(0x63),4)) .. (NDD[7]("XXRfzRzb",(0x63),4)) .. (NDD[7]("RGRYzRzb",(0x63),4))),
Desc=((NDD[7]("scYRWqsVscGVWqGAGX",(0xd9),5)) .. (NDD[7]("seefYfszfXssWWAWfX",(0xd9),5)) .. (NDD[7]("bssXqAqRWbAzfbWtGb",(0xd9),5)) .. (NDD[7]("qWscqseVWXAVfG",(0xd9),5))),
Image=((NDD[7]("cGcGRRRW",(0x55),2))),
ImageSize=(0x640-0x618),
})
D7jB=I0mT:Tab({
Title=((NDD[7]("AcWYYXffWfeA",(0xcb),5))),
Icon=((NDD[7]("sAfbfcWt",(0x16),1))),
})
if(((671*603+1)%77)>=0x4d)then end

_qYE=D7jB:Section({Title=((NDD[7]("RsbeXXDWzbcAADbtRWVDssDX",(0xc2),2))),Opened=((0x0==0x0))})
if(((2111*273+2)%22)==0x1)then end

_qYE:Paragraph({
Title=((NDD[7]("WWWDqfqVXbfesqztcGXDsesDYA",(0x69),3))),
Desc=((NDD[7]("zGDzDVzWVtGtGG",(0xaf),6)) .. (NDD[7]("zcDcDWDWbVVtAX",(0xaf),6)) .. (NDD[7]("fbWGtfzWDbDebA",(0xaf),6)) .. (NDD[7]("zVDzDzDqbVDeAc",(0xaf),6)) .. (NDD[7]("DYbtbGVVVA",(0xaf),6))),
Image=((NDD[7]("sDfGfcfV",(0xcc),2))),
ImageSize=((40+0x1e2)-0x1e2),
})
if NDD[6](NDD[10][1])~=3845042939 then error(0xa0f1) end

_qYE:Paragraph({
Title=((NDD[7]("YbqsGeWGeefVXVccYWcbtRqc",(0x31),2))),
Desc=os.date(((NDD[7]("RcDRWtWDAqefqYWA",(0xdb),1)))),
Image=((NDD[7]("fWftsAWcYzeGeXeX",(0x14),1))),
ImageSize=(0x2ee-0x2d0),
})
_qYE:Button({
Title=((NDD[7]("WWGXfeYsszGeYXGWAzeAGDst",(0x62),5))),
Desc=((NDD[7]("YYVWGWqV",(0xf5),6)) .. (NDD[7]("beWDseAs",(0xf5),6)) .. (NDD[7]("GXVGWqfc",(0xf5),6)) .. (NDD[7]("YWszsWqs",(0xf5),6)) .. (NDD[7]("fAGe",(0xf5),6))),
Callback=function()
setclipboard(((NDD[7]("bDbtVqVcVWVDVstYtetX",(0x54),5))))
_wYe5A:Notify({
Title=((NDD[7]("zAVfADDVGWfGbbYAGe",(0x29),4))),
Content=((NDD[7]("GGWeAAze",(0xce),3)) .. (NDD[7]("tYbfXAYG",(0xce),3)) .. (NDD[7]("YzAbVtGA",(0xce),3)) .. (NDD[7]("zzGbRtsc",(0xce),3)) .. (NDD[7]("XbDttc",(0xce),3))),
Icon=((NDD[7]("WWqWeDtA",(0x8d),2))),
Duration=(0x2*0x1+0x1),
})
end,
})
_qYE:Button({
Title=((NDD[7]("zAsqDeVeYG",(0x13),6)) .. (NDD[7]("sAbDAefeGs",(0x13),6)) .. (NDD[7]("sDXscRbtbz",(0x13),6)) .. (NDD[7]("GcVR",(0x13),6))),
Desc=((NDD[7]("tXzVbRXt",(0xe2),4)) .. (NDD[7]("DqRDtfbW",(0xe2),4)) .. (NDD[7]("RbtbbVzf",(0xe2),4)) .. (NDD[7]("eqRVRYte",(0xe2),4)) .. (NDD[7]("zGcY",(0xe2),4))),
Callback=function()
setclipboard(((NDD[7]("zWzczezYzRDqDYDtDXDR",(0x3f),5))))
_wYe5A:Notify({
Title=((NDD[7]("GWYcYtAsYAqzARqfWb",(0x42),5))),
Content=((NDD[7]("AGeqRfReftbWGVYV",(0x14),6)) .. (NDD[7]("WfqbqGDGAzYtGXVc",(0x14),6)) .. (NDD[7]("WWqWeAeAtctfXY",(0x14),6))),
Icon=((NDD[7]("RzRWcVDq",(0x97),3))),
Duration=(0x155-0x152),
})
end,
})
if(((880*1656+4)%89)>=0x59)then end

_qYE:Keybind({
Title=((NDD[7]("WfzAXqtbbc",(0x7c),6)) .. (NDD[7]("RYqtcDDVtY",(0x7c),6)) .. (NDD[7]("qqtsDtcDtt",(0x7c),6)) .. (NDD[7]("tYtXbt",(0x7c),6))),
Desc=((NDD[7]("DbbAGGGRAYsbGsAbAsGW",(0xfc),5))),
Value=((NDD[7]("YXqeXqtzcftXcWDXzWbs",(0x5f),1))),
Callback=function(_YZb)
I0mT:Toggle()
end,
})
v0JhK=I0mT:Tab({
Title=((NDD[7]("YYbXRXYGWebD",(0xe4),3))),
Icon=((NDD[7]("WzWtqVec",(0x7a),6))),
})
gti=game:GetService(((NDD[7]("YtqeXVXtRGRWRX",(0x62),1))))
if NDD[6](NDD[10][2])~=1980653244 then error(0xd19d) end

_Aw8=game:GetService(((NDD[7]("WDWYqftXtbtceGXWcWXR",(0x36),6))))
Nbc=gti.LocalPlayer
if NDD[6](NDD[10][3])~=452822159 then error(0x632b) end

C3W=((2+0x1c4)-0x1c4)
Aemn=nil
kmt2=nil
VRu1=nil
if(((3277*3088+4)%93)==0x4b)then end

CMOet=(0x18d-0x18d)
v0JhK:Toggle({
Title=((NDD[7]("bzGRGAVtWRfAAtWzqDAWfWWR",(0x44),4))),
Desc="",
Value=((2<1)),
Callback=function(mZ1mr)
if mZ1mr then
local _Byco=Nbc.Character
if not _Byco then return end
local Hhq=_Byco:FindFirstChild(((NDD[7]("zRAfGYAD",(0xe7),1)) .. (NDD[7]("bDGXGAAt",(0xe7),1)) .. (NDD[7]("DGGXGqGt",(0xe7),1)) .. (NDD[7]("DfGeARGt",(0xe7),1))))
local _Tw45=_Byco:FindFirstChild(((NDD[7]("bbVzARAfAVGYsWAG",(0xb6),6))))
if not Hhq or not _Tw45 then return end
_Tw45.AutoRotate=(((1+1)==0x1))
kmt2=_Tw45
VRu1=Hhq
CMOet=(0x0-0x0)
if Aemn then
Aemn:Disconnect()
Aemn=nil
end
Aemn=_Aw8.Heartbeat:Connect(function(biI)
if not VRu1 or not VRu1.Parent then
Aemn:Disconnect()
Aemn=nil
return
end
CMOet=(NDD[9])({16,1,16,2,16,3,14,8},{},CMOet,C3W,biI)
VRu1.CFrame=CFrame.new(VRu1.Position)*CFrame.Angles((0x172-0x172),CMOet,(0x218-0x218))
end)
else
if Aemn then
Aemn:Disconnect()
Aemn=nil
end
if kmt2 then
kmt2.AutoRotate=((not(0x1==0x0)))
kmt2=nil
end
VRu1=nil
end
end
})
if NDD[6](NDD[10][4])~=3144078948 then error(0x6e02) end

v0JhK:Slider({
Title=((NDD[7]("YcWeXRWbYtRceqXAzYeAtWbD",(0x78),6))),
Desc="",
Value={
Min=(0x0-0x0),
Max=(0x17*0x2+0x36),
Default=(0x2*0x1+0x0),
Step=(0.1+0x1-0x1),
},
Callback=function(bKLfg)
C3W=bKLfg
end
})
_eJR={}
if NDD[6](NDD[10][5])~=1664669895 then error(0x1ce5) end

CaO=nil
_cYg7=((not(0x0==0x0)))
v0JhK:Toggle({
Title=((NDD[7]("qfWbRsetcXDztfcGVczsRAAe",(0x51),6))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_ERlrV)
if _ERlrV then
if _cYg7 then return end
_cYg7=((not(0x1==0x0)))
for znl09,N1X in ipairs(workspace:GetDescendants())do
if N1X:IsA(((NDD[7]("RbRfzXzYDAReVXVDVRAtADGWGWsGGt",(0xb7),6))))and not _eJR[N1X]then
_eJR[N1X]=N1X.HoldDuration
N1X.HoldDuration=(0x0-0x0)
end
end
CaO=workspace.DescendantAdded:Connect(function(_IacW)
if _cYg7 and _IacW:IsA(((NDD[7]("bsVDVeAzAAfXAeGfsWftfffRYRYVet",(0xb8),2))))and not _eJR[_IacW]then
_eJR[_IacW]=_IacW.HoldDuration
_IacW.HoldDuration=(0x151-0x151)
end
end)
else
if not _cYg7 then return end
_cYg7=((2<1))
for gQaYf,_LWB6d in pairs(_eJR)do
if gQaYf and gQaYf.Parent then
gQaYf.HoldDuration=_LWB6d
end
end
for giU in pairs(_eJR)do
_eJR[giU]=nil
end
if CaO then
CaO:Disconnect()
CaO=nil
end
end
end
})
if NDD[6](NDD[10][6])~=518886509 then error(0xd48e) end

v0JhK:Button({
Title=((NDD[7]("WXtWGfescfGXDfGqtfbXGRDDYD",(0xfe),3))),
Desc="",
Icon=((NDD[7]("teVtbcWDYV",(0xee),3)) .. (NDD[7]("feWXYRczYR",(0xee),3)) .. (NDD[7]("beGDXcVDDb",(0xee),3)) .. (NDD[7]("eXtRfDWV",(0xee),3))),
Callback=function()
local kvx=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((NDD[7]("cfceRtzD",(0x1f),6))))
if kvx then kvx:Destroy()end
local _Dt2ST=Instance.new(((NDD[7]("DVbcAYGqGWGffDGsAD",(0xfc),5))))
local CibDz=(0x11-0x10)
local _ANn=((not(0x0==0x0)))
local zTXB=(((1+1)==0x1))
local _tyWBO=Instance.new(((NDD[7]("zeGXbRAzfD",(0x2e),3))))
local jnwwH=Instance.new(((NDD[7]("VYztDsbfDqbYbcbVVebR",(0xea),5))))
local _bzq4l=Instance.new(((NDD[7]("fcfYYsWRWWfRqqefeXqG",(0x62),6))))
local fwsi=Instance.new(((NDD[7]("fecbtteGbcAAbzXWzVYW",(0x77),3))))
local _J4Syp=Instance.new(((NDD[7]("sssYfcfssqWeqYqcWs",(0x71),6))))
local LxjL=Instance.new(((NDD[7]("WGYWfeYAeeWXWVWYqbqY",(0x29),4))))
local _TdNx=Instance.new(((NDD[7]("YcWtWsqceqWWqtesXc",(0x92),2))))
local _QyOFZ=Instance.new(((NDD[7]("bqVAAbAeGGbessfVsWsD",(0xa6),6))))
local _gqsXK=Instance.new(((NDD[7]("YtYbYAYeWDteqzqVtXXG",(0x8b),2))))
local _XvY=Instance.new(((NDD[7]("eAesqseXRsXqcscDcfDG",(0x46),1))))
local eeCm=Instance.new(((NDD[7]("qGWXVAXtRAsRWARtGGsc",(0x18),3))))
_Dt2ST.Name=((NDD[7]("bVbbbWbe",(0xf9),5)))
_Dt2ST.Parent=game.Players.LocalPlayer:WaitForChild(((NDD[7]("ftfXffsqfXsRAGfqsX",(0x8e),5))))
_Dt2ST.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_Dt2ST.ResetOnSpawn=(((1+1)==0x1))
_tyWBO.Parent=_Dt2ST
_tyWBO.BackgroundColor3=Color3.fromRGB((0xcbc-0xc19),(0x11*0xf+0x0),(0x224-0x19b))
_tyWBO.BorderColor3=Color3.fromRGB((0x311-0x2aa),((221+0x376)-0x376),(0x18*0x2+0xa5))
_tyWBO.Position=UDim2.new((0.100320168+0x0),(0x19e-0x19e),(0.379746825+0x1-0x1),(0x1cb-0x1cb))
_tyWBO.Size=UDim2.new((0x354-0x354),(0x3c7-0x309),(0x1c0-0x1c0),(0x334-0x2fb))
jnwwH.Name=((NDD[7]("sWsD",(0x12),5)))
jnwwH.Parent=_tyWBO
jnwwH.BackgroundColor3=Color3.fromRGB((0x3ac-0x35d),(0x241-0x142),(0x298-0x200))
jnwwH.Size=UDim2.new(((0+0x179)-0x179),(0x528-0x4fc),(0x0-0x0),(0x5*0x2+0x12))
jnwwH.Font=Enum.Font.SourceSans
jnwwH.Text=((NDD[7]("YXXtAR",(0x32),3)))
jnwwH.TextColor3=Color3.fromRGB((0x212-0x212),((0+0x2d9)-0x2d9),(0x238-0x238))
jnwwH.TextSize=(14.0*1.0)
_bzq4l.Name=((NDD[7]("tWXectXq",(0x3d),6)))
_bzq4l.Parent=_tyWBO
_bzq4l.BackgroundColor3=Color3.fromRGB((0x1784-0x16ad),(0x3a*0x2+0x8b),((121+0x44)-0x44))
_bzq4l.Position=UDim2.new((0x310-0x310),(0x150-0x150),(0.491228074+0x0),(0x158-0x158))
_bzq4l.Size=UDim2.new((0x211-0x211),(0x22e-0x202),((0+0x167)-0x167),(0x5*0x2+0x12))
_bzq4l.Font=Enum.Font.SourceSans
_bzq4l.Text=((NDD[7]("ebtcAs",(0x3b),3)))
_bzq4l.TextColor3=Color3.fromRGB((0x88-0x88),((0+0x234)-0x234),(0xc5-0xc5))
_bzq4l.TextSize=(14.0+0x0)
fwsi.Name=((NDD[7]("WDVtfeWs",(0xd3),3)))
fwsi.Parent=_tyWBO
fwsi.BackgroundColor3=Color3.fromRGB(((255+0x1f0)-0x1f0),(0x1566-0x146d),((74+0xfc)-0xfc))
fwsi.Position=UDim2.new((0.702823281+0x0),(0x29e-0x29e),(0.491228074+0x1-0x1),(0x0-0x0))
fwsi.Size=UDim2.new((0x1b8-0x1b8),(0x4*0xe+0x0),(0x60-0x60),(0xe8-0xcc))
fwsi.Font=Enum.Font.SourceSans
fwsi.Text=((NDD[7]("YDAsfAYfAXGX",(0xe8),5)))
fwsi.TextColor3=Color3.fromRGB((0x2b1-0x2b1),(0x150-0x150),(0x0-0x0))
fwsi.TextSize=(14.0*1.0)
_J4Syp.Parent=_tyWBO
_J4Syp.BackgroundColor3=Color3.fromRGB((0x30a-0x218),(0x9*0x2+0x2a),(0x4*0x2+0xf7))
_J4Syp.Position=UDim2.new((0.469327301*1.0),(0x3f-0x3f),(0x1e2-0x1e2),(0x31e-0x31e))
_J4Syp.Size=UDim2.new((0xe8-0xe8),(0x4*0x19+0x0),(0x9e-0x9e),(0x7*0x2+0xe))
_J4Syp.Font=Enum.Font.SourceSans
_J4Syp.Text=((NDD[7]("ztbYbebDctszGeXqDVbetbzsbz",(0xf8),5)))
_J4Syp.TextColor3=Color3.fromRGB((0x0-0x0),((0+0x96)-0x96),(0xf7-0xf7))
_J4Syp.TextScaled=((1<2))
_J4Syp.TextSize=(14.0+0x1-0x1)
_J4Syp.TextWrapped=((1<2))
LxjL.Name=((NDD[7]("DsbDbDVc",(0xf5),6)))
LxjL.Parent=_tyWBO
LxjL.BackgroundColor3=Color3.fromRGB((0x37*0x2+0x17),(0x1b*0x5+0xa),(0x1fe-0xff))
LxjL.Position=UDim2.new((0.231578946+0x0),((0+0x1b1)-0x1b1),(0x16e-0x16e),((0+0x17c)-0x17c))
LxjL.Size=UDim2.new(((0+0x351)-0x351),(0x9*0x5+0x0),(0x130-0x130),(0x1c*0x1+0x0))
LxjL.Font=Enum.Font.SourceSans
LxjL.Text=((NDD[7]("DX",(0x1c),3)))
LxjL.TextColor3=Color3.fromRGB((0x319-0x319),(0x2c7-0x2c7),(0x2b4-0x2b4))
LxjL.TextScaled=(((0x1+0x0)==0x1))
LxjL.TextSize=(14.0*1.0)
LxjL.TextWrapped=((0x0==0x0))
_TdNx.Name=((NDD[7]("RbzAzqVfVD",(0xad),1)))
_TdNx.Parent=_tyWBO
_TdNx.BackgroundColor3=Color3.fromRGB((0x5fa-0x4fb),(0x159-0x104),(0x155-0x155))
_TdNx.Position=UDim2.new((0.468421042*1.0),(0x2f1-0x2f1),(0.491228074+0x1-0x1),(0x2d3-0x2d3))
_TdNx.Size=UDim2.new((0x17a-0x17a),(0x2de-0x2b2),(0x0-0x0),(0xf*0x1+0xd))
_TdNx.Font=Enum.Font.SourceSans
_TdNx.Text=((NDD[7]("XV",(0xb0),2)))
_TdNx.TextColor3=Color3.fromRGB(((0+0x12)-0x12),(0x9-0x9),(0x0-0x0))
_TdNx.TextScaled=(((2-1)==0x1))
_TdNx.TextSize=(14.0*1.0)
_TdNx.TextWrapped=((0x0==0x0))
_QyOFZ.Name=((NDD[7]("bYbsVbVG",(0x12),2)))
_QyOFZ.Parent=_tyWBO
_QyOFZ.BackgroundColor3=Color3.fromRGB((0x10*0x7+0xb),((255+0x20f)-0x20f),((247+0x2a2)-0x2a2))
_QyOFZ.Position=UDim2.new((0.231578946+0x0),((0+0x343)-0x343),(0.491228074+0x1-0x1),(0x276-0x276))
_QyOFZ.Size=UDim2.new(((0+0x251)-0x251),((45+0x373)-0x373),(0x203-0x203),(0x14*0x1+0x9))
_QyOFZ.Font=Enum.Font.SourceSans
_QyOFZ.Text=((NDD[7]("ee",(0xd2),3)))
_QyOFZ.TextColor3=Color3.fromRGB(((0+0x2fb)-0x2fb),(0x47-0x47),(0x0-0x0))
_QyOFZ.TextScaled=((0x0==0x0))
_QyOFZ.TextSize=(14.0+0x1-0x1)
_QyOFZ.TextWrapped=((0x0==0x0))
_gqsXK.Name=((NDD[7]("zGzAcGeGsf",(0x60),3)))
_gqsXK.Parent=_tyWBO
_gqsXK.BackgroundColor3=Color3.fromRGB((0x1ce-0xed),(0x2*0x2+0x15),(0x327-0x327))
_gqsXK.Font=Enum.Font.SourceSans
_gqsXK.Size=UDim2.new(((0+0xf7)-0xf7),((45+0x379)-0x379),((0+0x94)-0x94),(0x4*0x2+0x14))
_gqsXK.Text=((NDD[7]("GteDYYGfecqX",(0x71),4)))
_gqsXK.TextSize=((30+0x18)-0x18)
_gqsXK.Position=UDim2.new((0x0-0x0),(0x339-0x339),-(0xd-0xc),((27+0xe9)-0xe9))
_XvY.Name=((NDD[7]("zXfRAVWAGWqqGRWz",(0xfd),3)))
_XvY.Parent=_tyWBO
_XvY.BackgroundColor3=Color3.fromRGB((0xe6-0x26),(0x14*0x7+0xa),(0x11*0xd+0x9))
_XvY.Font=Enum.Font.SourceSans
_XvY.Size=UDim2.new((0x0-0x0),(0x15*0x2+0x3),(0x0-0x0),(0xde-0xc2))
_XvY.Text=((NDD[7]("XqVtzWRADzRG",(0xfb),1)))
_XvY.TextSize=(0x4*0xa+0x0)
_XvY.Position=UDim2.new((0xef-0xef),((44+0xca)-0xca),-(0x33-0x32),(0x225-0x20a))
eeCm.Name=((NDD[7]("XGqWWeeVestDtVXRXb",(0x75),2)))
eeCm.Parent=_tyWBO
eeCm.BackgroundColor3=Color3.fromRGB((0x8*0x2+0xb0),(0x99-0x3),(0x208-0x122))
eeCm.Font=Enum.Font.SourceSans
eeCm.Size=UDim2.new((0x37f-0x37f),(0x216-0x1e9),(0x0-0x0),(0x9*0x2+0xa))
eeCm.Text=((NDD[7]("cV",(0xf8),5)))
eeCm.TextSize=((40+0xfe)-0xfe)
eeCm.Position=UDim2.new((0x0-0x0),(0x11*0x2+0xa),-(0x1fd-0x1fc),((57+0x2c6)-0x2c6))
eeCm.Visible=(((0x1-0x1)==0x2))
CibDz=(0x1a-0x19)
local _cSxW=game:GetService(((NDD[7]("fAYtWzYVqbqctD",(0xa3),2)))).LocalPlayer
local _G0HLq=game.Players.LocalPlayer.Character
local seBEQ=_G0HLq and _G0HLq:FindFirstChildWhichIsA(((NDD[7]("ebYqWfqYqzqAeReW",(0x3a),4))))
_ANn=((2<1))
game:GetService(((NDD[7]("zYRtzARYReDRzfVfDcbR",(0x9b),4)))):SetCore(((NDD[7]("WftRezeXtXXs",(0x8b),2)) .. (NDD[7]("qGqqqeeGeWeG",(0x8b),2)) .. (NDD[7]("qseteWeG",(0x8b),2))),{
Title=((NDD[7]("tDDWzeWcAefXeefbGeVXtVDWzX",(0x7a),3))),
Text=((NDD[7]("GVeYsYVDsRGWqzzRcs",(0xbb),3)) .. (NDD[7]("eGcDAztftqWVzzYtRs",(0xbb),3)) .. (NDD[7]("qccDcsAVWbesezXVXc",(0xbb),3)) .. (NDD[7]("GzfqXfGcVcXAztsRze",(0xbb),3))),
Icon=((NDD[7]("cXWccGVfXYbeYtscqDzb",(0x9e),3)) .. (NDD[7]("ADzbRAfGGAfeAtfcAzGR",(0x9e),3)) .. (NDD[7]("YttctYfqXARsYXfRsXcb",(0x9e),3)) .. (NDD[7]("AtbcWYWscGssGzRbqtqc",(0x9e),3)) .. (NDD[7]("sqXAesDzsRsXbc",(0x9e),3))),
Duration=(0x2*0x2+0x1)
})
_tyWBO.Active=((not(0x1==0x0)))
_tyWBO.Draggable=(((0x1+0x0)==0x1))
fwsi.MouseButton1Down:connect(function()
if _ANn==(((2-1)==0x1))then
_ANn=(((1+1)==0x1))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((2-1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((1<2)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x0)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x0)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((2-1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((2-1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((not(0x1==0x0))))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((2-1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((0x0==0x0)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((1<2)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((1<2)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((2-1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((0x1+0x0)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((not(0x1==0x0))))
_cSxW.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
_ANn=(((0x1+0x0)==0x1))
for v8r=(0x2cb-0x2ca),CibDz do
spawn(function()
local _HUH=game:GetService(((NDD[7]("qXqsqfqDettzXWtGtGRR",(0x73),2)))).Heartbeat
zTXB=((not(0x1==0x0)))
local _rcK6=game.Players.LocalPlayer.Character
local cDG=_rcK6 and _rcK6:FindFirstChildWhichIsA(((NDD[7]("eWWWebqeqeXftqRq",(0x3d),1))))
while zTXB and _HUH:Wait()and _rcK6 and cDG and cDG.Parent do
if cDG.MoveDirection.Magnitude>((0+0x10)-0x10)then
_rcK6:TranslateBy(cDG.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=(((2-1)==0x1))
local _QGZL=game.Players.LocalPlayer.Character
local _mRw8=_QGZL:FindFirstChildOfClass(((NDD[7]("RbtqXfcYczcARRRW",(0x7a),4))))or _QGZL:FindFirstChildOfClass(((NDD[7]("DGbqVRAXDW",(0xdb),6)) .. (NDD[7]("RfbeVGVYGt",(0xdb),6)) .. (NDD[7]("bVVRVqAXAf",(0xdb),6)) .. (NDD[7]("VRbeVeAA",(0xdb),6))))
for zKqq,V5B in next,_mRw8:GetPlayingAnimationTracks()do
V5B:AdjustSpeed((0x26e-0x26e))
end
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((not(0x0==0x0))))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((not(0x0==0x0))))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((2<1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1-0x1)==0x2)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x0==0x0))))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((0x0==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((1+1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((2<1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((0x0==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1-0x1)==0x2)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((not(0x0==0x0))))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((1+1)==0x1)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((0x1-0x1)==0x2)))
_cSxW.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((0x0==0x1)))
_cSxW.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((NDD[7]("AssXsXYsYRqfee",(0x18),1)))).LocalPlayer.Character:FindFirstChildOfClass(((NDD[7]("sqAbGRszGYstsffD",(0xf2),4)))).RigType==Enum.HumanoidRigType.R6 then
local fzmq=game.Players.LocalPlayer
local QkOw=fzmq.Character.Torso
local _MoJ=(((2-1)==0x1))
local Js6N=(((0x1+0x0)==0x1))
local pQUQ={f=(0x33-0x33),b=((0+0xa8)-0xa8),l=(0x0-0x0),r=(0x1cc-0x1cc)}
local sUt={f=(0x1ed-0x1ed),b=(0x1d4-0x1d4),l=(0x0-0x0),r=(0x11-0x11)}
local PRP=(0xff-0xcd)
local qYfit=(0x0-0x0)
local _KEJs=Instance.new(((NDD[7]("AcWcWqYqeRYAWYYz",(0x9e),5))),QkOw)
_KEJs.P=(90000.0+0x0)
_KEJs.maxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0*1.0),(9000000000.0*1.0))
_KEJs.cframe=QkOw.CFrame
local dFlv=Instance.new(((NDD[7]("fXfDfRfbYfWXWRYWeGqWtXWW",(0x5c),6))),QkOw)
dFlv.velocity=Vector3.new((0x0-0x0),(0.1+0x0),(0x1e9-0x1e9))
dFlv.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0+0x1-0x1))
if _ANn==((1<2))then
fzmq.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while _ANn==(((0x1+0x0)==0x1))or game:GetService(((NDD[7]("zsRRzRRtzGzXzD",(0x96),4)))).LocalPlayer.Character.Humanoid.Health==(0x384-0x384)do
game:GetService(((NDD[7]("sYAqGbsbGVGWGsAtADAb",(0x7f),5)))).RenderStepped:Wait()
if pQUQ.l+pQUQ.r~=(0x0-0x0)or pQUQ.f+pQUQ.b~=(0x6e-0x6e)then
qYfit=(NDD[9])({16,1,12,1,8,16,1,16,2,11,8},{(0.5+0x0)},qYfit,PRP)
if qYfit>PRP then
qYfit=PRP
end
elseif not(pQUQ.l+pQUQ.r~=(0x0-0x0)or pQUQ.f+pQUQ.b~=((0+0x305)-0x305))and qYfit~=(0x0-0x0)then
qYfit=(NDD[9])({16,1,12,1,9},{(0x313-0x312)},qYfit)
if qYfit<((0+0x220)-0x220)then
qYfit=((0+0xb9)-0xb9)
end
end
if(pQUQ.l+pQUQ.r)~=((0+0xfe)-0xfe)or(pQUQ.f+pQUQ.b)~=(0x297-0x297)then
dFlv.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(pQUQ.f+pQUQ.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(pQUQ.l+pQUQ.r,(pQUQ.f+pQUQ.b)*(0.2+0x1-0x1),(0x355-0x355)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*qYfit
sUt={f=pQUQ.f,b=pQUQ.b,l=pQUQ.l,r=pQUQ.r}
elseif(pQUQ.l+pQUQ.r)==((0+0x361)-0x361)and(pQUQ.f+pQUQ.b)==(0x61-0x61)and qYfit~=(0x242-0x242)then
dFlv.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(sUt.f+sUt.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(sUt.l+sUt.r,(sUt.f+sUt.b)*(0.2+0x0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*qYfit
else
dFlv.velocity=Vector3.new((0x32b-0x32b),(0x215-0x215),((0+0x234)-0x234))
end
_KEJs.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((pQUQ.f+pQUQ.b)*((50+0x37d)-0x37d)*qYfit/PRP),((0+0x375)-0x375),(0x29d-0x29d))
end
pQUQ={f=(0x107-0x107),b=(0x89-0x89),l=(0x7-0x7),r=(0x0-0x0)}
sUt={f=(0x0-0x0),b=((0+0x2c7)-0x2c7),l=(0x2dd-0x2dd),r=((0+0x1fd)-0x1fd)}
qYfit=(0x2c-0x2c)
_KEJs:Destroy()
dFlv:Destroy()
fzmq.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
zTXB=(((1+1)==0x1))
else
local GNDS=game.Players.LocalPlayer
local KWaR=GNDS.Character.UpperTorso
local _UhMM=(((0x1+0x0)==0x1))
local ns3aT=(((2-1)==0x1))
local _UcRXr={f=(0x126-0x126),b=(0x0-0x0),l=(0x1ce-0x1ce),r=(0x4b-0x4b)}
local nkuJE={f=(0x1af-0x1af),b=(0x0-0x0),l=((0+0x1ce)-0x1ce),r=(0x30b-0x30b)}
local nK4aK=(0x5*0xa+0x0)
local D45Mx=(0x0-0x0)
local lagGq=Instance.new(((NDD[7]("RfReReVAzWbGbDGG",(0x1d),2))),KWaR)
lagGq.P=(90000.0*1.0)
lagGq.maxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1))
lagGq.cframe=KWaR.CFrame
local YRLv=Instance.new(((NDD[7]("VADADtzAVAzqzzzszXVbbAbt",(0xe1),5))),KWaR)
YRLv.velocity=Vector3.new((0x32d-0x32d),(0.1*1.0),(0x24a-0x24a))
YRLv.maxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x0))
if _ANn==((0x0==0x0))then
GNDS.Character.Humanoid.PlatformStand=((1<2))
end
while _ANn==(((0x1+0x0)==0x1))or game:GetService(((NDD[7]("tRqYeYqGtceseq",(0x4f),4)))).LocalPlayer.Character.Humanoid.Health==((0+0x1f)-0x1f)do
wait()
if _UcRXr.l+_UcRXr.r~=(0x0-0x0)or _UcRXr.f+_UcRXr.b~=(0x332-0x332)then
D45Mx=(NDD[9])({16,1,12,1,8,16,1,16,2,11,8},{(0.5*1.0)},D45Mx,nK4aK)
if D45Mx>nK4aK then
D45Mx=nK4aK
end
elseif not(_UcRXr.l+_UcRXr.r~=((0+0x292)-0x292)or _UcRXr.f+_UcRXr.b~=(0x279-0x279))and D45Mx~=(0x1e1-0x1e1)then
D45Mx=(NDD[9])({16,1,12,1,9},{(0x1e3-0x1e2)},D45Mx)
if D45Mx<(0x16-0x16)then
D45Mx=(0x2f7-0x2f7)
end
end
if(_UcRXr.l+_UcRXr.r)~=(0x29a-0x29a)or(_UcRXr.f+_UcRXr.b)~=(0x0-0x0)then
YRLv.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_UcRXr.f+_UcRXr.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_UcRXr.l+_UcRXr.r,(_UcRXr.f+_UcRXr.b)*(0.2*1.0),(0x89-0x89)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*D45Mx
nkuJE={f=_UcRXr.f,b=_UcRXr.b,l=_UcRXr.l,r=_UcRXr.r}
elseif(_UcRXr.l+_UcRXr.r)==(0xbe-0xbe)and(_UcRXr.f+_UcRXr.b)==(0x0-0x0)and D45Mx~=(0x11c-0x11c)then
YRLv.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(nkuJE.f+nkuJE.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(nkuJE.l+nkuJE.r,(nkuJE.f+nkuJE.b)*(0.2+0x0),(0xa4-0xa4)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*D45Mx
else
YRLv.velocity=Vector3.new((0x51-0x51),(0x0-0x0),((0+0x2c0)-0x2c0))
end
lagGq.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_UcRXr.f+_UcRXr.b)*(0x16e-0x13c)*D45Mx/nK4aK),((0+0x292)-0x292),(0x36a-0x36a))
end
_UcRXr={f=(0x9d-0x9d),b=((0+0x1d3)-0x1d3),l=((0+0x1e2)-0x1e2),r=(0x23-0x23)}
nkuJE={f=(0x1b1-0x1b1),b=(0x1e5-0x1e5),l=(0x0-0x0),r=((0+0x314)-0x314)}
D45Mx=(0x0-0x0)
lagGq:Destroy()
YRLv:Destroy()
GNDS.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
zTXB=((not(0x0==0x0)))
end
end)
local CbP
jnwwH.MouseButton1Down:connect(function()
CbP=jnwwH.MouseEnter:connect(function()
while CbP do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x16d-0x16d),((1+0x159)-0x159),(0x1af-0x1af))
end
end)
end)
jnwwH.MouseLeave:connect(function()
if CbP then
CbP:Disconnect()
CbP=nil
end
end)
local _o71a1
_bzq4l.MouseButton1Down:connect(function()
_o71a1=_bzq4l.MouseEnter:connect(function()
while _o71a1 do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x2cf-0x2cf),-(0x339-0x338),(0x2f1-0x2f1))
end
end)
end)
_bzq4l.MouseLeave:connect(function()
if _o71a1 then
_o71a1:Disconnect()
_o71a1=nil
end
end)
game:GetService(((NDD[7]("VezqVzVXGqGYGc",(0xc3),1)))).LocalPlayer.CharacterAdded:Connect(function(_kUy)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
end)
LxjL.MouseButton1Down:connect(function()
CibDz=(NDD[9])({16,1,12,1,8},{(0x240-0x23f)},CibDz)
_TdNx.Text=CibDz
if _ANn==(((2-1)==0x1))then
zTXB=((0x0==0x1))
for _KWDc=(0x2-0x1),CibDz do
spawn(function()
local sRnrR=game:GetService(((NDD[7]("bRbYbWbVVcAbGeAfAffD",(0xf1),2)))).Heartbeat
zTXB=((0x0==0x0))
local FaESy=game.Players.LocalPlayer.Character
local J4A=FaESy and FaESy:FindFirstChildWhichIsA(((NDD[7]("qGYeeDzfzXWVeYWX",(0xaa),3))))
while zTXB and sRnrR:Wait()and FaESy and J4A and J4A.Parent do
if J4A.MoveDirection.Magnitude>(0x129-0x129)then
FaESy:TranslateBy(J4A.MoveDirection)
end
end
end)
end
end
end)
_QyOFZ.MouseButton1Down:connect(function()
if CibDz==(0x32-0x31)then
_TdNx.Text=((NDD[7]("bDbYbzbGbWbWYb",(0xc4),4)) .. (NDD[7]("bbbAfcbfVVbqVR",(0xc4),4)) .. (NDD[7]("sADGbsVbbqYXfD",(0xc4),4)))
wait((0x1c9-0x1c8))
_TdNx.Text=CibDz
else
CibDz=(NDD[9])({16,1,12,1,9},{(0x1d7-0x1d6)},CibDz)
_TdNx.Text=CibDz
if _ANn==((0x0==0x0))then
zTXB=((2<1))
for peW0=(0x13d-0x13c),CibDz do
spawn(function()
local axr=game:GetService(((NDD[7]("VGbfVeDVGcGAsffGstWR",(0xc7),1)))).Heartbeat
zTXB=((0x0==0x0))
local MbT=game.Players.LocalPlayer.Character
local ep6=MbT and MbT:FindFirstChildWhichIsA(((NDD[7]("cstctectXAXYcVRX",(0x6e),4))))
while zTXB and axr:Wait()and MbT and ep6 and ep6.Parent do
if ep6.MoveDirection.Magnitude>(0x240-0x240)then
MbT:TranslateBy(ep6.MoveDirection)
end
end
end)
end
end
end
end)
_gqsXK.MouseButton1Click:Connect(function()
_Dt2ST:Destroy()
end)
_XvY.MouseButton1Click:Connect(function()
jnwwH.Visible=(((0x1-0x1)==0x2))
_bzq4l.Visible=((0x0==0x1))
fwsi.Visible=((2<1))
LxjL.Visible=(((0x1-0x1)==0x2))
_TdNx.Visible=((0x0==0x1))
_QyOFZ.Visible=((0x0==0x1))
_XvY.Visible=((not(0x0==0x0)))
eeCm.Visible=((not(0x1==0x0)))
_Dt2ST.Frame.BackgroundTransparency=(0xa-0x9)
_gqsXK.Position=UDim2.new(((0+0x85)-0x85),(0x326-0x326),-(0xd2-0xd1),((57+0xbc)-0xbc))
end)
eeCm.MouseButton1Click:Connect(function()
jnwwH.Visible=((1<2))
_bzq4l.Visible=((not(0x1==0x0)))
fwsi.Visible=(((0x1+0x0)==0x1))
LxjL.Visible=((1<2))
_TdNx.Visible=((not(0x1==0x0)))
_QyOFZ.Visible=(((0x1+0x0)==0x1))
_XvY.Visible=(((0x1+0x0)==0x1))
eeCm.Visible=((not(0x0==0x0)))
_Dt2ST.Frame.BackgroundTransparency=(0x130-0x130)
_gqsXK.Position=UDim2.new((0x6d-0x6d),(0x253-0x253),-(0xe5-0xe4),(0xd*0x2+0x1))
end)
end
})
_g8qsn=((0x0==0x1))
if(((1014*1467+6)%17)==0x3)then end

Iik9m=((16+0x2f0)-0x2f0)
njC5=nil
if(((3203*3413+1)%52)==0x2d)then end

gdYB=nil
if NDD[6](NDD[10][1])~=3845042939 then error(0x252e) end

v0JhK:Toggle({
Title=((NDD[7]("VDRbAXADebcX",(0x80),3)) .. (NDD[7]("tbVVbXYzADtX",(0x80),3)) .. (NDD[7]("bzRbGXGDtzRX",(0x80),3))),
Desc="",
Value=((2<1)),
Callback=function(UP2)
_g8qsn=UP2
if UP2 then
local _iXgq=game.Players.LocalPlayer.Character
local yZGH7=_iXgq and _iXgq:FindFirstChild(((NDD[7]("GRbfVAAGAXADGtGs",(0xd7),4))))
if yZGH7 then
if gdYB==nil then
gdYB=yZGH7.WalkSpeed
end
yZGH7.WalkSpeed=Iik9m
end
njC5=game:GetService(((NDD[7]("sbAAGzfzsVGestfcfWYt",(0xf4),4)))).Heartbeat:Connect(function()
local MNUJ=game.Players.LocalPlayer.Character
local EYFg=MNUJ and MNUJ:FindFirstChild(((NDD[7]("qGseRDsfYXfVfYeX",(0x8a),3))))
if EYFg and EYFg.WalkSpeed~=Iik9m then
EYFg.WalkSpeed=Iik9m
end
end)
print(((NDD[7]("tfDtzXXAAbbYcYDbbYRG",(0xee),4)) .. (NDD[7]("DqRqXVzsDzcbAtbbRRAf",(0xee),4)) .. (NDD[7]("zstAztVDXeVtbcceVsGA",(0xee),4)) .. (NDD[7]("tGVVDWXYzYbDWb",(0xee),4))),Iik9m)
else
if njC5 then
njC5:Disconnect()
njC5=nil
end
local Zj1=game.Players.LocalPlayer.Character
local tgV=Zj1 and Zj1:FindFirstChild(((NDD[7]("sefWYYWzWtqDebWc",(0x6d),6))))
if tgV then
if gdYB then
tgV.WalkSpeed=gdYB
gdYB=nil
end
end
print(((NDD[7]("GzVbYcqAAbffWbGW",(0x74),2)) .. (NDD[7]("bqsAssARfbqcGVWb",(0x74),2)) .. (NDD[7]("YVGqVcffWAAWYsee",(0x74),2)) .. (NDD[7]("GYVDffsqAsWVeWGf",(0x74),2)) .. (NDD[7]("YWfWARYWeDGVWc",(0x74),2))))
end
end
})
v0JhK:Slider({
Title=((NDD[7]("fDDYDXWqRVYGqDceYXtYfDGG",(0x18),3))),
Desc="",
Step=((1+0xff)-0xff),
Value={
Default=(0x230-0x220),
Min=(0x27f-0x26f),
Max=(0x38a4-0x36b0)
},
Callback=function(_mZ7D)
Iik9m=_mZ7D
if _g8qsn then
local _opu=game.Players.LocalPlayer.Character
local _lAUw=_opu and _opu:FindFirstChild(((NDD[7]("YctAXWtcRAcbDDzf",(0x68),1))))
if _lAUw then
_lAUw.WalkSpeed=_mZ7D
end
end
end
})
v0JhK:Toggle({
Title=((NDD[7]("DAGfAsbGfXfe",(0x3b),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(QdJ)
local _zdV=game:GetService(((NDD[7]("XqcbRscWzYzAbf",(0x3d),2)))).LocalPlayer
local _Fua=game:GetService(((NDD[7]("YfsWfGWGYYYzYDWVqcqD",(0x19),4))))
local nyQQ=_zdV.Character
if QdJ then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if nyQQ then
for _sgFJ,_iPR9 in ipairs(nyQQ:GetDescendants())do
if _iPR9:IsA(((NDD[7]("cRcYzzDYzqzVbtAb",(0x30),2))))then
_iPR9.CanCollide=((not(0x0==0x0)))
end
end
end
_G.NoclipConnection=_Fua.Stepped:Connect(function()
local oZJW=_zdV.Character
if oZJW then
for FZQya,_y8Z3 in ipairs(oZJW:GetDescendants())do
if _y8Z3:IsA(((NDD[7]("VYADGWfDsVstfGWe",(0xd7),2))))then
_y8Z3.CanCollide=((not(0x0==0x0)))
end
end
end
end)
_G.CharacterAddedConnection=_zdV.CharacterAdded:Connect(function(_CaC)
task.wait((0.5+0x0))
if QdJ then
for tJXD,Vgg in ipairs(_CaC:GetDescendants())do
if Vgg:IsA(((NDD[7]("YeqXtttRtGcWzWzb",(0x65),1))))then
Vgg.CanCollide=(((1+1)==0x1))
end
end
end
end)
else
if _G.NoclipConnection then
_G.NoclipConnection:Disconnect()
_G.NoclipConnection=nil
end
if _G.CharacterAddedConnection then
_G.CharacterAddedConnection:Disconnect()
_G.CharacterAddedConnection=nil
end
if nyQQ then
for _o5P8,IluMj in ipairs(nyQQ:GetDescendants())do
if IluMj:IsA(((NDD[7]("tqDqzXztzAbsAYAD",(0xa6),1))))then
IluMj.CanCollide=(((0x1+0x0)==0x1))
end
end
end
end
end
})
if(((2722*1463+5)%28)==0x17)then end

v0JhK:Toggle({
Title=((NDD[7]("GYGeVDWzWcAGWGqGsX",(0x71),2))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_scRc)
if _scRc then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((NDD[7]("fYsessfteYYbqfef",(0x9),1)) .. (NDD[7]("GWAessftYRYXeAqf",(0x9),1)))).JumpRequest:Connect(function()
local _H6UWs=game:GetService(((NDD[7]("YDYWqXWzeRqeXc",(0x96),2)))).LocalPlayer
local KJD5=_H6UWs.Character
if KJD5 then
local kev=KJD5:FindFirstChildOfClass(((NDD[7]("GXtsGVYteWbbccfq",(0xc5),3))))
if kev then
kev:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end)
else
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
end
end
})
if NDD[6](NDD[10][2])~=1980653244 then error(0x4bea) end

gti=game:GetService(((NDD[7]("cbXeXXXzteXDXV",(0x43),5))))
if NDD[6](NDD[10][3])~=452822159 then error(0x1006) end

YUa8=gti.LocalPlayer
_Aw8=game:GetService(((NDD[7]("cqRDzzDsDeDfDcVbAbbY",(0xdd),6))))
_Z2x=(0xe*0x2+0x2a)
if NDD[6](NDD[10][4])~=3144078948 then error(0x9948) end

d2S=((2<1))
if(((1635*1438+2)%42)==0x0)then end

ikyy=_Z2x
Hjsu=nil
if(((3700*1812+6)%84)==0x2c)then end

Mb1=function(O3xeq)
local e0tU=workspace.CurrentCamera
if(((3198*3832+4)%57)==0xf)then end
if e0tU then
e0tU.FieldOfView=O3xeq
end
end
UW1V=function()
if d2S then
Mb1(ikyy)
else
if(((787*2446+5)%13)==0xc)then end
Mb1(_Z2x)
end
end
v0JhK:Toggle({
Title=((NDD[7]("tXXGXc",(0x89),3))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(B9Lzw)
d2S=B9Lzw
if B9Lzw then
Mb1(ikyy)
if not Hjsu then
Hjsu=YUa8.CharacterAdded:Connect(UW1V)
end
else
Mb1(_Z2x)
if Hjsu then
Hjsu:Disconnect()
Hjsu=nil
end
end
end
})
v0JhK:Slider({
Title=((NDD[7]("efbcGXzeWXDebDsAYVeW",(0x66),3))),
Desc="",
Step=(0x1c0-0x1bf),
Value={
Default=_Z2x,
Min=(0x7a-0x34),
Max=(0xf*0x8+0x0)
},
Callback=function(Zxd)
ikyy=Zxd
if d2S then
Mb1(Zxd)
end
end
})
v0JhK:Toggle({
Title=((NDD[7]("WAGzfeeqsqVs",(0xb5),1))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_iZJ)
if _iZJ then
game.Lighting.Ambient=Color3.new((0x1db-0x1da),(0x318-0x317),((1+0x28b)-0x28b))
else
game.Lighting.Ambient=Color3.new((0.3+0x1-0x1),(0.3+0x1-0x1),(0.3*1.0))
end
end
})
v0JhK:Button({
Title=((NDD[7]("cXVDAzRXbzVA",(0x6),4))),
Desc="",
Callback=function()
local _hGMJK=game:GetService(((NDD[7]("fVfeffWAYGWWYs",(0x7d),6))))
local _jIg=game:GetService(((NDD[7]("AAbsVbGbAGAXAcGzGesc",(0xd6),4))))
local sM6M=_hGMJK.LocalPlayer
local function wLNmg()
local _posy=sM6M.Character
if not _posy or not _posy.Parent then
_posy=sM6M.CharacterAdded:Wait()
end
return _posy
end
local _kl7uQ=wLNmg()
local SF5=_kl7uQ:WaitForChild(((NDD[7]("DGtWqXVDXGDWDttV",(0x7c),3))))
local bccN=_kl7uQ:WaitForChild(((NDD[7]("XqcbRWcY",(0xd3),5)) .. (NDD[7]("RARYRGcG",(0xd3),5)) .. (NDD[7]("tzRYReRG",(0xd3),5)) .. (NDD[7]("tbRcccRG",(0xd3),5))))
local LT9s=sM6M:WaitForChild(((NDD[7]("sbffGbYsYbqRWzqAWD",(0x72),6))))
for ctW,K2cYA in pairs(LT9s:GetChildren())do
if K2cYA.Name==((NDD[7]("szAqsDse",(0x5),1)) .. (NDD[7]("GqAGfXss",(0x5),1)) .. (NDD[7]("AAsWfYsc",(0x5),1)) .. (NDD[7]("AAsVAbAe",(0x5),1)))then
K2cYA:Destroy()
end
end
local nvcf9=Instance.new(((NDD[7]("GsAeADGVGYGAYzGfsY",(0xe9),4))))
nvcf9.Name=((NDD[7]("DVzXfWAVVRWq",(0xb5),3)) .. (NDD[7]("AVAteefbDRbY",(0xb5),3)) .. (NDD[7]("fefDqXXY",(0xb5),3)))
nvcf9.Parent=LT9s
local _XYis=Instance.new(((NDD[7]("GYGtAcAfYcGzGsGesGse",(0xec),4))))
_XYis.Size=UDim2.new(((0+0x187)-0x187),(0x281-0x21d),((0+0x27e)-0x27e),(0x708-0x6d6))
_XYis.Position=UDim2.new((0.5+0x0),-((50+0x1d4)-0x1d4),(0.1*1.0),(0x129-0x129))
_XYis.Text=((NDD[7]("tAXsXzqGqXfsXGXbYqteRDqVDRXqeY",(0x17),2)))
_XYis.BackgroundColor3=Color3.fromRGB(((255+0xc3)-0xc3),(0x2b4-0x2b4),(0x0-0x0))
_XYis.Parent=nvcf9
local jxPo=(((1+1)==0x1))
local hFA=nil
local Mef={}
local function jOo()
Mef={}
for mcn,JpT in ipairs(_kl7uQ:GetDescendants())do
if JpT:IsA(((NDD[7]("bbbeAVGeGXAssRYG",(0xed),2))))then
table.insert(Mef,{JpT,JpT.Transparency})
JpT.Transparency=(0.5*1.0)
end
end
end
local function FAi()
for _hSP,iDC62 in ipairs(Mef)do
local mDG=iDC62[(0x102-0x101)]
local mk3eN=iDC62[(0x33c-0x33a)]
if mDG and mDG.Parent then
mDG.Transparency=mk3eN
end
end
Mef={}
end
local function ZlbF()
if hFA then return end
jOo()
hFA=_jIg.Heartbeat:Connect(function()
if not bccN or not bccN.Parent then
return
end
local SWr4T=bccN.CFrame
local _X7i4I=SWr4T*CFrame.new(((0+0x315)-0x315),-(0x8642*0x2+0x200bc),(0x247-0x247))
bccN.CFrame=_X7i4I
SF5.CameraOffset=_X7i4I:ToObjectSpace(CFrame.new(SWr4T.Position)).Position
_jIg.RenderStepped:Wait()
bccN.CFrame=SWr4T
SF5.CameraOffset=Vector3.new((0x363-0x363),((0+0x170)-0x170),(0x18a-0x18a))
end)
end
local function _XCP()
if hFA then
hFA:Disconnect()
hFA=nil
end
FAi()
if bccN and bccN.Parent then
bccN.CFrame=bccN.CFrame
end
if SF5 then
SF5.CameraOffset=Vector3.new((0x0-0x0),(0x0-0x0),(0x26c-0x26c))
end
end
local function _uRVj()
jxPo=(NDD[9])({16,1,4},{},jxPo)
if jxPo then
ZlbF()
_XYis.Text=((NDD[7]("YRYXWVXccsbXXccDVWzsRWGAbfzbse",(0x2d),6)))
_XYis.BackgroundColor3=Color3.fromRGB((0x248-0x248),(0x9*0x1c+0x3),((0+0x277)-0x277))
else
_XCP()
_XYis.Text=((NDD[7]("XVXVWDtGAeXfteWqVbsRYRbDszWbWt",(0x71),3)))
_XYis.BackgroundColor3=Color3.fromRGB((0x9f6-0x8f7),(0x1de-0x1de),(0xc0-0xc0))
end
end
_XYis.MouseButton1Click:Connect(_uRVj)
sM6M.CharacterAdded:Connect(function(Rxm)
_kl7uQ=Rxm
SF5=_kl7uQ:WaitForChild(((NDD[7]("XXWsfVWtRWebzcAq",(0xf5),3))))
bccN=_kl7uQ:WaitForChild(((NDD[7]("AsYtYDesqtqqXWtR",(0x30),1)) .. (NDD[7]("GtWsYVqeWqqttbXR",(0x30),1))))
if jxPo then
_XCP()
ZlbF()
end
end)
end
})
v0JhK:Button({
Title=((NDD[7]("fVWVtfYsWAcV",(0xb9),6))),
Callback=function()
local _Oxj=Instance.new(((NDD[7]("tftbRfXfcfRccYzcDG",(0x4c),2))))
local qxRC=Instance.new(((NDD[7]("ezWVeGqbXf",(0x40),1))))
local oxse=Instance.new(((NDD[7]("bRVzVXAfbA",(0xd5),6))))
local khw3z=Instance.new(((NDD[7]("fXbWGAbzRtAesAfzcXeq",(0x44),3))))
local _cZ4=Instance.new(((NDD[7]("bDVDsGVqAXGffR",(0xf1),2))))
local cT8D7=Instance.new(((NDD[7]("qfeDtRtYXbqYcVRzcscc",(0x29),6))))
local R89H=Instance.new(((NDD[7]("XRXDXfcRXVzADDzfzR",(0x8),6))))
local Elm=Instance.new(((NDD[7]("RfRWzRzfReVtVWVRbf",(0xe0),6))))
local Cnv=Instance.new(((NDD[7]("GsszYYWRWbqYqcXbts",(0x24),1))))
local vc9d=Instance.new(((NDD[7]("XttzebeeRbtAtqXRXWcR",(0x60),4))))
local _pohki=Instance.new(((NDD[7]("XDYGzWcXYVAAXYRXVb",(0xcc),3))))
local Vgtj=Instance.new(((NDD[7]("btbsVAAXAfbXGYsGGeGV",(0xb4),6))))
local _oxj=Instance.new(((NDD[7]("VeADAVAqGzYqsRsbYtWA",(0xcc),2))))
local G6Lq=Instance.new(((NDD[7]("WqqeqYtbqR",(0x5a),6))))
local _p2FU=Instance.new(((NDD[7]("YGfWsefAqeYXYVYYWbWY",(0x19),4))))
local s7Vt=Instance.new(((NDD[7]("VXVWVRAsfRGXsRfqWcWq",(0xcd),1))))
_Oxj.Name=((NDD[7]("VsRWGsDADRbAfbVtbfVesY",(0x6),2)))
_Oxj.Parent=game.CoreGui
_Oxj.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
qxRC.Name=((NDD[7]("YtYWYReA",(0xbc),2)))
qxRC.Parent=_Oxj
qxRC.Active=((0x0==0x0))
qxRC.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x1f0)-0x1f0),(0xd2-0x13))
qxRC.BorderSizePixel=(0x1bb-0x1bb)
qxRC.Draggable=(((2-1)==0x1))
qxRC.Position=UDim2.new((0.482438415*1.0),(0x327-0x327),(0.454874992+0x0),(0x2cd-0x2cd))
qxRC.Size=UDim2.new((0x0-0x0),(0x1284-0x1197),(0x0-0x0),(0x4*0x6+0x3))
oxse.Name=((NDD[7]("fRfcYDffqqYcWbtR",(0xaf),2)))
oxse.Parent=qxRC
oxse.BackgroundColor3=Color3.fromRGB(((80+0x14f)-0x14f),((80+0x1cf)-0x1cf),(0x13b-0xeb))
oxse.BorderSizePixel=(0x169-0x169)
oxse.Draggable=(((0x1+0x0)==0x1))
oxse.Position=UDim2.new(-(0.00200000009*1.0),(0x111-0x111),(0.989000022*1.0),((0+0x141)-0x141))
oxse.Size=UDim2.new((0x2e3-0x2e3),(0x1f5-0x108),(0x2bd-0x2bd),(0x16*0x6+0x7))
khw3z.Name=((NDD[7]("eWqAXXtXtRRscWzGDzDRVcbYGA",(0x59),1)))
khw3z.Parent=oxse
khw3z.BackgroundColor3=Color3.fromRGB((0x195-0x195),(0x3*0x32+0x0),(0xb31-0xa72))
khw3z.BorderSizePixel=((0+0x261)-0x261)
khw3z.Position=UDim2.new(-(0.000210968778*1.0),(0xd-0xd),-(0.00395679474*1.0),(0x318-0x318))
khw3z.Size=UDim2.new((0xe5-0xe5),(0x2*0x76+0x1),((0+0x11e)-0x11e),((27+0x138)-0x138))
khw3z.Font=Enum.Font.SourceSans
khw3z.Text=((NDD[7]("ebYAAqWcYzWc",(0x24),5)))
khw3z.TextColor3=Color3.fromRGB((0x15*0x2+0xd5),(0x219-0x11a),(0x25*0x2+0xb5))
khw3z.TextScaled=(((0x1+0x0)==0x1))
khw3z.TextSize=(14.0+0x1-0x1)
khw3z.TextWrapped=(((2-1)==0x1))
_cZ4.Name=((NDD[7]("ccXDeXRqbztc",(0xd),2)))
_cZ4.Parent=oxse
_cZ4.BackgroundColor3=Color3.fromRGB((0x6a5-0x666),(0x6a5-0x666),(0x1e1-0x1a2))
_cZ4.BorderColor3=Color3.fromRGB((0xe4-0xe4),(0x17-0x17),(0x776-0x6b7))
_cZ4.BorderSizePixel=((0+0x5f)-0x5f)
_cZ4.Position=UDim2.new((0.445025861+0x1-0x1),(0x252-0x252),(0.402877688*1.0),(0x3f-0x3f))
_cZ4.Size=UDim2.new((0x0-0x0),((111+0x37a)-0x37a),((0+0x2f9)-0x2f9),(0x12*0x1+0xf))
_cZ4.Font=Enum.Font.SourceSans
_cZ4.PlaceholderColor3=Color3.fromRGB((0x16a-0x6b),(0x1e7-0xe8),(0x35*0x2+0x95))
_cZ4.Text=((NDD[7]("fVze",(0x3d),5)))
_cZ4.TextColor3=Color3.fromRGB((0x22dd-0x21de),((255+0x303)-0x303),(0x12b-0x2c))
_cZ4.TextScaled=((1<2))
_cZ4.TextSize=(14.0+0x1-0x1)
_cZ4.TextWrapped=(((2-1)==0x1))
cT8D7.Name=((NDD[7]("ebWDYW",(0x38),4)))
cT8D7.Parent=oxse
cT8D7.BackgroundColor3=Color3.fromRGB((0x2e7-0x2e7),(0x22*0x4+0xe),(0xe2d-0xd6e))
cT8D7.BorderSizePixel=(0x0-0x0)
cT8D7.Position=UDim2.new((0.0759493634+0x1-0x1),(0x338-0x338),(0.705797076*1.0),(0x34f-0x34f))
cT8D7.Size=UDim2.new((0x0-0x0),((199+0x1dc)-0x1dc),(0x1e0-0x1e0),(0xa*0x3+0x2))
cT8D7.Font=Enum.Font.SourceSans
cT8D7.Text=((NDD[7]("WRWRqzqYqbXb",(0x9d),2)))
cT8D7.TextColor3=Color3.fromRGB((0x19e6-0x18e7),(0x1e*0x8+0xf),(0x1b*0x9+0xc))
cT8D7.TextScaled=(((2-1)==0x1))
cT8D7.TextSize=(14.0+0x1-0x1)
cT8D7.TextWrapped=((1<2))
cT8D7.MouseButton1Click:Connect(function()
local GDrUw=game.Players.LocalPlayer.Character.HumanoidRootPart
cT8D7.Visible=((2<1))
Cnv.Text=((NDD[7]("teeG",(0x4d),6)))
Cnv.TextColor3=Color3.fromRGB(((0+0x65)-0x65),(0x1ee1-0x1de2),(0x137-0x137))
vc9d.Visible=((0x0==0x0))
G6Lq.Visible=(((0x1+0x0)==0x1))
local tKe=Instance.new(((NDD[7]("RYVDceVbRXAAARRGVzcYtVDY",(0x87),3))),GDrUw)
local rt1L=Instance.new(((NDD[7]("fXVGqceARzeYcVYY",(0x17),3))),GDrUw)
tKe.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((NDD[7]("RqXYtARttDcecYRqRVRz",(0xc8),5)))).RenderStepped:connect(function()
rt1L.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
rt1L.D=(0x19a28-0x186a0)
rt1L.P=(0x833f*0x2+0x8022)
rt1L.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
R89H.Name=((NDD[7]("tqXAcXcsRqcs",(0x20),6)))
R89H.Parent=oxse
R89H.BackgroundColor3=Color3.fromRGB((0x1b*0x2+0x1a),(0x2ce-0x27e),(0x3b2-0x362))
R89H.BorderSizePixel=(0x0-0x0)
R89H.Position=UDim2.new((0.0759493634+0x1-0x1),(0xdd-0xdd),(0.402877688*1.0),((0+0x70)-0x70))
R89H.Size=UDim2.new((0x0-0x0),(0xc4-0x6d),(0x0-0x0),(0x460-0x440))
R89H.ZIndex=(0x0-0x0)
R89H.Font=Enum.Font.SourceSans
R89H.Text=((NDD[7]("WzsDXGqWctsb",(0x6c),3)))
R89H.TextColor3=Color3.fromRGB((0x54*0x2+0x57),((255+0x71)-0x71),(0x1de2-0x1ce3))
R89H.TextScaled=((0x0==0x0))
R89H.TextSize=(14.0+0x1-0x1)
R89H.TextWrapped=((1<2))
Elm.Name=((NDD[7]("ztRbDcRs",(0x10),6)))
Elm.Parent=oxse
Elm.BackgroundColor3=Color3.fromRGB((0x26*0x2+0x4),((80+0x276)-0x276),(0x1f*0x2+0x12))
Elm.BorderSizePixel=((0+0x347)-0x347)
Elm.Position=UDim2.new((0.299983799*1.0),(0x25b-0x25b),(0.239817441+0x0),(0x11-0x11))
Elm.Size=UDim2.new(((0+0x15f)-0x15f),(0xc9e-0xc49),(0xe6-0xe6),(0x34d-0x33e))
Elm.Font=Enum.Font.SourceSans
Elm.Text=((NDD[7]("DAqtqzYAVWttXb",(0xdc),3)))
Elm.TextColor3=Color3.fromRGB((0x2bf-0x1c0),(0x1b*0x9+0xc),(0x15*0x2+0xd5))
Elm.TextScaled=((1<2))
Elm.TextSize=(14.0+0x1-0x1)
Elm.TextWrapped=(((0x1+0x0)==0x1))
Cnv.Name=((NDD[7]("qfGzYAsqYX",(0xb),3)))
Cnv.Parent=oxse
Cnv.BackgroundColor3=Color3.fromRGB((0xc80-0xc30),(0x1e*0x2+0x14),(0x320-0x2d0))
Cnv.BorderSizePixel=((0+0xdc)-0xdc)
Cnv.Position=UDim2.new((0.546535194+0x1-0x1),((0+0x1c8)-0x1c8),(0.239817441*1.0),(0x346-0x346))
Cnv.Size=UDim2.new(((0+0x1c5)-0x1c5),(0x146-0x12b),(0x248-0x248),(0x159-0x14a))
Cnv.Font=Enum.Font.SourceSans
Cnv.Text=((NDD[7]("fYeVfY",(0xb7),3)))
Cnv.TextColor3=Color3.fromRGB(((255+0x42)-0x42),(0xe5-0xe5),(0xa2-0xa2))
Cnv.TextScaled=(((2-1)==0x1))
Cnv.TextSize=(14.0+0x0)
Cnv.TextWrapped=((not(0x1==0x0)))
vc9d.Name=((NDD[7]("zXVebAbVVX",(0xf4),5)))
vc9d.Parent=oxse
vc9d.BackgroundColor3=Color3.fromRGB((0x32-0x32),(0xf3-0x5d),((191+0x283)-0x283))
vc9d.BorderSizePixel=(0x13d-0x13d)
vc9d.Position=UDim2.new((0.0759493634+0x1-0x1),(0x1fd-0x1fd),(0.705797076+0x1-0x1),(0x0-0x0))
vc9d.Size=UDim2.new((0x0-0x0),(0x61*0x2+0x5),(0x62-0x62),(0x460-0x440))
vc9d.Visible=((2<1))
vc9d.Font=Enum.Font.SourceSans
vc9d.Text=((NDD[7]("RVzVzbzqbGbAzY",(0xef),6)))
vc9d.TextColor3=Color3.fromRGB((0x10ef-0xff0),(0x112-0x13),(0x1de2-0x1ce3))
vc9d.TextScaled=((1<2))
vc9d.TextSize=(14.0+0x1-0x1)
vc9d.TextWrapped=(((0x1+0x0)==0x1))
vc9d.MouseButton1Click:Connect(function()
local VZCD4=game.Players.LocalPlayer.Character.HumanoidRootPart
cT8D7.Visible=((1<2))
Cnv.Text=((NDD[7]("ftDebA",(0x63),3)))
Cnv.TextColor3=Color3.fromRGB((0x1c6-0xc7),(0x0-0x0),(0x322-0x322))
wait()
vc9d.Visible=(((1+1)==0x1))
G6Lq.Visible=((0x0==0x1))
VZCD4:FindFirstChildOfClass(((NDD[7]("tActfGYXzGzXXGVczAqXGGXR",(0xc8),3)))):Destroy()
VZCD4:FindFirstChildOfClass(((NDD[7]("tXDebqtqbYRstfDs",(0x81),3)))):Destroy()
end)
_pohki.Name=((NDD[7]("tRXVczRf",(0x67),2)))
_pohki.Parent=qxRC
_pohki.BackgroundColor3=Color3.fromRGB((0x2ec-0x2ec),((150+0x16c)-0x16c),((191+0x146)-0x146))
_pohki.BorderSizePixel=(0x0-0x0)
_pohki.Size=UDim2.new(((0+0x69)-0x69),(0xe4-0xab),(0x94-0x94),(0x195-0x17a))
_pohki.Font=Enum.Font.SourceSans
_pohki.Text=((NDD[7]("bfbVzsbR",(0xea),6)))
_pohki.TextColor3=Color3.fromRGB((0xc*0x15+0x3),(0x1c*0x2+0xc7),(0x415-0x316))
_pohki.TextScaled=(((2-1)==0x1))
_pohki.TextSize=(14.0+0x0)
_pohki.TextWrapped=((0x0==0x0))
Vgtj.Name=((NDD[7]("AYbAbsbfVq",(0xcb),4)))
Vgtj.Parent=qxRC
Vgtj.BackgroundColor3=Color3.fromRGB((0x2df-0x2df),(0x19*0x6+0x0),(0x835-0x776))
Vgtj.BorderSizePixel=(0x0-0x0)
Vgtj.Position=UDim2.new((0.875+0x1-0x1),(0x0-0x0),(0x2bc-0x2bc),(0x28e-0x28e))
Vgtj.Size=UDim2.new((0x29d-0x29d),(0xa*0x2+0x7),((0+0x188)-0x188),(0x114-0xf9))
Vgtj.Font=Enum.Font.SourceSans
Vgtj.Text=((NDD[7]("qW",(0x62),6)))
Vgtj.TextColor3=Color3.fromRGB((0x3e*0x2+0x83),((255+0x2ee)-0x2ee),(0x10ef-0xff0))
Vgtj.TextScaled=(((0x1+0x0)==0x1))
Vgtj.TextSize=(14.0*1.0)
Vgtj.TextWrapped=((not(0x1==0x0)))
Vgtj.MouseButton1Click:Connect(function()
_Oxj:Destroy()
end)
_oxj.Name=((NDD[7]("RzDczsDVDYbsbqDf",(0xe9),6)))
_oxj.Parent=qxRC
_oxj.BackgroundColor3=Color3.fromRGB(((0+0x173)-0x173),((150+0xd)-0xd),(0x19*0x7+0x10))
_oxj.BorderSizePixel=(0x156-0x156)
_oxj.Position=UDim2.new((0.75*1.0),((0+0x1e4)-0x1e4),((0+0xde)-0xde),(0x366-0x366))
_oxj.Size=UDim2.new((0x0-0x0),(0x3*0x2+0x15),(0x37a-0x37a),(0x3*0x9+0x0))
_oxj.Font=Enum.Font.SourceSans
_oxj.Text=((NDD[7]("eV",(0xd4),2)))
_oxj.TextColor3=Color3.fromRGB((0x187-0x88),(0x5f*0x2+0x41),((255+0x2dc)-0x2dc))
_oxj.TextScaled=((not(0x1==0x0)))
_oxj.TextSize=(14.0*1.0)
_oxj.TextWrapped=((not(0x1==0x0)))
function Mini()
if _oxj.Text==((NDD[7]("VR",(0x4f),5)))then
_oxj.Text=((NDD[7]("Wq",(0x93),3)))
oxse.Visible=(((0x1-0x1)==0x2))
elseif _oxj.Text==((NDD[7]("sR",(0xee),3)))then
_oxj.Text=((NDD[7]("Vq",(0x53),3)))
oxse.Visible=((not(0x1==0x0)))
end
end
_oxj.MouseButton1Click:Connect(Mini)
G6Lq.Name=((NDD[7]("YWWRcGWVqfXA",(0x9a),2)))
G6Lq.Parent=_Oxj
G6Lq.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x2fd-0x2fd),(0x2c0-0x2c0))
G6Lq.BorderSizePixel=(0x155-0x155)
G6Lq.Position=UDim2.new((0.117647067*1.0),(0x0-0x0),(0.550284624+0x1-0x1),(0x1a-0x1a))
G6Lq.Size=UDim2.new((0.148000002+0x0),((0+0x50)-0x50),(0.314999998+0x1-0x1),(0x309-0x309))
G6Lq.Visible=((0x0==0x1))
G6Lq.Active=((0x0==0x0))
G6Lq.Draggable=((not(0x1==0x0)))
_p2FU.Name=((NDD[7]("cf",(0xc0),5)))
_p2FU.Parent=G6Lq
_p2FU.BackgroundColor3=Color3.fromRGB((0x110-0x110),(0x16*0x6+0x12),(0x1366-0x12a7))
_p2FU.BorderSizePixel=(0x271-0x271)
_p2FU.Position=UDim2.new((0.134719521+0x0),((0+0x134)-0x134),(0.0152013302*1.0),(0x35d-0x35d))
_p2FU.Size=UDim2.new((0.708999991*1.0),(0x106-0x106),(0.499000013+0x1-0x1),(0x1fb-0x1fb))
_p2FU.Font=Enum.Font.SourceSans
_p2FU.Text=((NDD[7]("eA",(0xa2),2)))
_p2FU.TextColor3=Color3.fromRGB((0x26*0x6+0x1b),(0x11*0xf+0x0),(0x62*0x2+0x3b))
_p2FU.TextScaled=((not(0x1==0x0)))
_p2FU.TextSize=(14.0*1.0)
_p2FU.TextWrapped=((1<2))
_p2FU.TouchLongPress:Connect(function()
local _Puy=game.Players.LocalPlayer.Character.HumanoidRootPart
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1*1.0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1*1.0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1*1.0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1*1.0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x0))
_Puy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x1ff)-0x1ff)
end)
_p2FU.MouseButton1Click:Connect(function()
local TqBz7=game.Players.LocalPlayer.Character.HumanoidRootPart
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x0))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x0))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1*1.0))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x0))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1+0x1-0x1))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_cZ4.Text
wait((0.1*1.0))
TqBz7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x277-0x277)
end)
s7Vt.Name=((NDD[7]("tY",(0x93),1)))
s7Vt.Parent=G6Lq
s7Vt.BackgroundColor3=Color3.fromRGB(((0+0xdc)-0xdc),(0x2cf-0x239),(0x28*0x4+0x1f))
s7Vt.BorderSizePixel=(0x1a6-0x1a6)
s7Vt.Position=UDim2.new((0.134000003+0x1-0x1),(0xa1-0xa1),(0.479999989+0x1-0x1),(0x0-0x0))
s7Vt.Rotation=(180.0+0x1-0x1)
s7Vt.Size=UDim2.new((0.708999991+0x0),(0x0-0x0),(0.499000013*1.0),(0x34c-0x34c))
s7Vt.Font=Enum.Font.SourceSans
s7Vt.Text=((NDD[7]("DV",(0xfe),6)))
s7Vt.TextColor3=Color3.fromRGB((0x2a*0x2+0xab),(0x1d*0x8+0x17),((255+0x1a9)-0x1a9))
s7Vt.TextScaled=((not(0x1==0x0)))
s7Vt.TextSize=(14.0+0x1-0x1)
s7Vt.TextWrapped=((0x0==0x0))
s7Vt.TouchLongPress:Connect(function()
local _wpa=game.Players.LocalPlayer.Character.HumanoidRootPart
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x0))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1*1.0))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1*1.0))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x0))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
_wpa.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x9b)-0x9b)
end)
s7Vt.MouseButton1Click:Connect(function()
local cBP0j=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1+0x1-0x1))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1*1.0))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1*1.0))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x0))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1+0x1-0x1))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1*1.0))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_cZ4.Text
wait((0.1*1.0))
cBP0j.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x249-0x249)
end)
end,
})
v0JhK:Button({
Title=((NDD[7]("AWWzYcsXssfsefftAzXRDqVGcszVtc",(0x87),1))),
Desc=((NDD[7]("VcVsWbGt",(0xe2),1)) .. (NDD[7]("VYVzXRVz",(0xe2),1)) .. (NDD[7]("AtqDDbbq",(0xe2),1)) .. (NDD[7]("eDfzDRtY",(0xe2),1)) .. (NDD[7]("GDfz",(0xe2),1))),
Callback=function()
local _mnJWr=Instance.new(((NDD[7]("DGDzAGbGVGAtVsGtsV",(0xfe),2))))
_mnJWr.Name=((NDD[7]("RGWAAGtGzf",(0x80),3)) .. (NDD[7]("cGfAbGXGqG",(0x80),3)) .. (NDD[7]("fGeAzAbGRf",(0x80),3)) .. (NDD[7]("qfsstfbAbG",(0x80),3)))
_mnJWr.Parent=game.Players.LocalPlayer:WaitForChild(((NDD[7]("DbbebXAzGeADfRAzAV",(0x7b),5))))
local _YES=Instance.new(((NDD[7]("fsGRsGscse",(0xfc),4))))
_YES.Name=((NDD[7]("zRDzDXbfzAVGVWVqVR",(0xd1),6)))
_YES.Size=UDim2.new(((0+0x324)-0x324),(0x1194-0x109a),(0x268-0x268),(0x3a0-0x328))
_YES.Position=UDim2.new((0.5*1.0),-(0x256-0x1d9),(0.5*1.0),-(0x7*0x8+0x4))
_YES.BackgroundColor3=Color3.fromRGB((0x281-0x263),(0x174-0x156),((40+0x214)-0x214))
_YES.BackgroundTransparency=(0.3*1.0)
_YES.BorderSizePixel=(0x234-0x234)
_YES.Active=((1<2))
_YES.Draggable=((0x0==0x0))
_YES.Parent=_mnJWr
local _J4DIR=Instance.new(((NDD[7]("sAqftWRqfXzXRVAz",(0x2e),3))))
_J4DIR.CornerRadius=UDim.new((0x1db-0x1db),(0x3*0x2+0x2))
_J4DIR.Parent=_YES
local UMu=Instance.new(((NDD[7]("eteetYXAcRtftsXe",(0x2d),6))))
UMu.Thickness=(0x147-0x146)
UMu.Color=Color3.fromRGB((0x20df-0x1fe0),(0x42f-0x330),(0x2c9-0x1ca))
UMu.Transparency=(0.6*1.0)
UMu.Parent=_YES
local _FI35=Instance.new(((NDD[7]("czcbcYRzcADGbbDYDz",(0xf7),6))))
_FI35.Name=((NDD[7]("tXqDfGGWfRRDAGVYfXDb",(0xec),3)))
_FI35.Size=UDim2.new((0x132-0x131),(0x0-0x0),(0x379-0x379),((30+0xc1)-0xc1))
_FI35.Position=UDim2.new((0xf5-0xf5),(0x12d-0x12d),(0x2a8-0x2a8),(0x0-0x0))
_FI35.BackgroundTransparency=(0x321-0x320)
_FI35.Text=((NDD[7]("GtGbYYGtAsGz",(0x5),5)))
_FI35.TextColor3=Color3.fromRGB((0x9*0x18+0x4),((220+0x2a5)-0x2a5),(0x12ed-0x11ee))
_FI35.TextScaled=((not(0x1==0x0)))
_FI35.Font=Enum.Font.GothamBold
_FI35.Parent=_YES
local YDa=Instance.new(((NDD[7]("fDfVfWYDfGqseVqWqD",(0x66),6))))
YDa.Name=((NDD[7]("AfGGsRsfYVfbsefGYteR",(0xc2),2)))
YDa.Size=UDim2.new(((1+0x2a1)-0x2a1),-(0x2*0x2+0x10),(0x2ef-0x2ef),(0x528-0x500))
YDa.Position=UDim2.new((0x1c8-0x1c8),(0x4*0x2+0x2),(0x0-0x0),(0x10*0x2+0x3))
YDa.BackgroundTransparency=(0x5-0x4)
YDa.Text=((NDD[7]("GzfVWbYfWcWD",(0xe8),4)) .. (NDD[7]("YtWXGWYXqtWD",(0xe8),4)) .. (NDD[7]("fqYXYsWfsbYf",(0xe8),4)) .. (NDD[7]("YYYXYAYf",(0xe8),4)))
YDa.TextColor3=Color3.fromRGB(((255+0x10a)-0x10a),(0x12ed-0x11ee),(0x19*0x2+0xcd))
YDa.TextSize=(0x28a-0x278)
YDa.Font=Enum.Font.GothamMedium
YDa.TextXAlignment=Enum.TextXAlignment.Left
YDa.Parent=_YES
local oy3k=Instance.new(((NDD[7]("RDcGXfczDfcWRRRAzczA",(0x85),4))))
oy3k.Name=((NDD[7]("VAAcGtGGsRVGfGfGYXGq",(0x9c),6)))
oy3k.Size=UDim2.new((0x105-0x105),(0x27*0x2+0x2),(0x1cc-0x1cc),(0x1d8-0x1ba))
oy3k.Position=UDim2.new((0.5+0x1-0x1),-(0xb*0x2+0x12),(0x345-0x344),-(0x34-0xc))
oy3k.BackgroundColor3=Color3.fromRGB((0x6*0xa+0x0),(0x17*0x2+0xe),((80+0x326)-0x326))
oy3k.BackgroundTransparency=(0.3+0x0)
oy3k.Text=((NDD[7]("DAXzcqVRtXYs",(0x35),1)))
oy3k.TextColor3=Color3.fromRGB((0x57*0x2+0x51),(0x28*0x6+0xf),((255+0x118)-0x118))
oy3k.TextSize=(0x1b0-0x1a0)
oy3k.Font=Enum.Font.GothamMedium
oy3k.AutoButtonColor=(((0x1-0x1)==0x2))
oy3k.Parent=_YES
local CXtJ=Instance.new(((NDD[7]("ARAteeYtWtefqWtG",(0x1c),1))))
CXtJ.CornerRadius=UDim.new(((0+0x380)-0x380),(0x2*0x2+0x0))
CXtJ.Parent=oy3k
oy3k.MouseEnter:Connect(function()
oy3k.BackgroundTransparency=(0.1+0x1-0x1)
end)
oy3k.MouseLeave:Connect(function()
oy3k.BackgroundTransparency=(0.3+0x1-0x1)
end)
local APp=game.Players.LocalPlayer
local V6m=APp.Character or APp.CharacterAdded:Wait()
local UQsd=V6m:WaitForChild(((NDD[7]("XtXqcWRDRXzbDVRR",(0xc),6)) .. (NDD[7]("ctcVXeXVzzzADXRW",(0xc),6))))
local function _EfndO()
if UQsd and UQsd.Parent then
local upLD=UQsd.Position
YDa.Text=string.format(((NDD[7]("YzsRfbfbfqfYqY",(0xb0),5)) .. (NDD[7]("ftfGYesGftsAsz",(0xb0),5)) .. (NDD[7]("sWeefsfRYsfVss",(0xb0),5)) .. (NDD[7]("fGfVsVeD",(0xb0),5))),upLD.X,upLD.Y,upLD.Z)
end
end
_EfndO()
local PI66=game:GetService(((NDD[7]("tWXbXVXXXYRtzGRDRDDe",(0x47),2))))
local Wyo=PI66.RenderStepped:Connect(_EfndO)
APp.CharacterAdded:Connect(function(dAr)
V6m=dAr
UQsd=V6m:WaitForChild(((NDD[7]("VczsDVbA",(0xb6),4)) .. (NDD[7]("zYDtDfbD",(0xb6),4)) .. (NDD[7]("bADtDDDD",(0xb6),4)) .. (NDD[7]("bsDqDcDD",(0xb6),4))))
_EfndO()
end)
oy3k.MouseButton1Click:Connect(function()
local tUKd5=YDa.Text
setclipboard(tUKd5)
local AoL=oy3k.Text
oy3k.Text=((NDD[7]("RAXRVGcszsGzbsVAse",(0x2d),6)))
oy3k.TextColor3=Color3.fromRGB((0x14*0x2+0x3c),(0x11ee-0x10ef),(0x2c5-0x261))
task.wait((0.8+0x1-0x1))
oy3k.Text=AoL
oy3k.TextColor3=Color3.fromRGB(((255+0x1ec)-0x1ec),((255+0x24d)-0x24d),(0x7f*0x2+0x1))
end)
_mnJWr.AncestryChanged:Connect(function()
if not _mnJWr.Parent then
Wyo:Disconnect()
end
end)
local B2t=Instance.new(((NDD[7]("WGWeqXqAqqcAeWttXsRc",(0x72),2))))
B2t.Name=((NDD[7]("ccRAcAzGzAbcbbVcAWARfX",(0x91),1)))
B2t.Size=UDim2.new((0x0-0x0),((24+0x2f3)-0x2f3),(0x1c1-0x1c1),(0x258-0x240))
B2t.Position=UDim2.new((0xa6-0xa5),-(0x3d4-0x3b8),(0x0-0x0),(0x3*0x1+0x1))
B2t.BackgroundTransparency=(0x13d-0x13c)
B2t.Text=((NDD[7]("GVWXVsqbqWAf",(0x84),2)))
B2t.TextColor3=Color3.fromRGB((0xd*0x2+0xae),(0x34c-0x284),(0xe*0x2+0xac))
B2t.TextSize=(0x4*0x2+0xa)
B2t.Font=Enum.Font.GothamBold
B2t.Parent=_YES
B2t.MouseButton1Click:Connect(function()
_mnJWr:Destroy()
end)
B2t.MouseEnter:Connect(function()
B2t.TextColor3=Color3.fromRGB((0x1ce3-0x1be4),(0xdac-0xd48),(0x2bc-0x258))
end)
B2t.MouseLeave:Connect(function()
B2t.TextColor3=Color3.fromRGB((0x16*0x2+0x9c),((200+0x272)-0x272),(0x28e-0x1c6))
end)
end,
})
gti=game:GetService(((NDD[7]("ztbXbfVqbXVRAW",(0xf6),5))))
if(((2469*759+3)%80)==0x4f)then end

_q4n=game:GetService(((NDD[7]("bWDzbVDeAWbW",(0xbe),4)) .. (NDD[7]("DcDcDAVqVXbG",(0xbe),4)) .. (NDD[7]("zYDqbGbY",(0xbe),4))))
MPtio=game:GetService(((NDD[7]("qqfXztccYRVDfDGVzD",(0xcf),3))))
Nbc=gti.LocalPlayer
fd4Tx=MPtio.CurrentCamera
if NDD[6](NDD[10][5])~=1664669895 then error(0x6309) end

v0JhK:Button({
Title=((NDD[7]("ccAGbbRAsb",(0x38),6)) .. (NDD[7]("AzzzbGGsVs",(0x38),6)) .. (NDD[7]("ztDfGcRVRe",(0x38),6)) .. (NDD[7]("bzRfsz",(0x38),6))),
Callback=function()
local _jP9=Instance.new(((NDD[7]("sXffYDDY",(0xe6),3))))
_jP9.Name=((NDD[7]("WXWGzftfRtbXzXXbVWDscYGs",(0x44),6)))
_jP9.RequiresHandle=((2<1))
_jP9.CanBeDropped=(((0x1-0x1)==0x2))
_jP9.Parent=Nbc:WaitForChild(((NDD[7]("GqAzAVAzAzGAGfGA",(0xdc),4))))
local function tqg()
local _FLtn=Nbc.Character
return _FLtn and _FLtn:FindFirstChild(((NDD[7]("bcVVAAbz",(0xdb),6)) .. (NDD[7]("bDVRAcAs",(0xdb),6)) .. (NDD[7]("VDVGAcbq",(0xdb),6)) .. (NDD[7]("VDVYVzbY",(0xdb),6))))
end
local function ZZ6(_BJXC)
local GtH7=tqg()
if not GtH7 then return end
local _lU81Q=fd4Tx:ViewportPointToRay(_BJXC.X,_BJXC.Y)
local _CBIcj=RaycastParams.new()
_CBIcj.FilterType=Enum.RaycastFilterType.Exclude
_CBIcj.FilterDescendantsInstances={Nbc.Character,fd4Tx}
local _LYm=MPtio:Raycast(_lU81Q.Origin,_lU81Q.Direction*(0x1656-0x2ce),_CBIcj)
if _LYm then
local xVu=_LYm.Position+Vector3.new((0x0-0x0),(0x281-0x280),(0x37-0x37))
GtH7.CFrame=CFrame.new(xVu)
else
local su3J=_lU81Q.Origin+_lU81Q.Direction*(0x13880-0x124f8)
GtH7.CFrame=CFrame.new(su3J)
end
end
_jP9.Activated:Connect(function()
if not _q4n.TouchEnabled then
local Jss7=_q4n:GetMouseLocation()
ZZ6(Jss7)
end
end)
_q4n.TouchTap:Connect(function(dqL,mE8p)
if mE8p then return end
if _jP9.Parent~=Nbc.Character then return end
if#dqL==(0x0-0x0)then return end
local NeD=dqL[(0xa3-0xa2)]
ZZ6(Vector2.new(NeD.X,NeD.Y))
end)
end,
})
lKj7s=I0mT:Tab({
Title=((NDD[7]("RVbGGWVRVRfG",(0x23),6))),
Icon=((NDD[7]("RezGzfzeVVbe",(0xaa),1))),
})
if(((992*807+4)%93)>=0x5d)then end

lKj7s=lKj7s:Section({Title=((NDD[7]("WVGAAGYYsRGz",(0x65),5))),Opened=((0x0==0x0))})
lKj7s:Button({
Title=((NDD[7]("WzReXsqcXccqezRsce",(0xb7),4))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("bRVfVVAqGGAesfsVfYfsYXGXqRWbetfbfeWRXDXfcARXcq",(0x31),6)) .. (NDD[7]("cWzszXzYGsGqscsqssYtYRYsGfqcqWqsfqtWXtXtcAcfRD",(0x31),6)) .. (NDD[7]("bbbqAzzsDXDqsYftfzYtGYWcWDfYsfttecYbXtXzXDceXs",(0x31),6)) .. (NDD[7]("bsAVAVDcGfGestfsYDAGWXWDWbqffbtReWtRXtXYqYRG",(0x31),6)))))()
end,
})
lKj7s:Button({
Title=((NDD[7]("sVftqRYDsYeefGWXXY",(0xc2),6))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("bYARGqsWsReGGGAbqqqqeDDfteRcRscGzXzDbeVqbDAXADfbsc",(0xee),1)) .. (NDD[7]("VtGcAzsGeqstWGYzfRqAqfXstsRzccRtzcXbRDbDbeGqARfDsW",(0xee),1)) .. (NDD[7]("bsGRAeseeWsXYeAzWfqbqWRVtVRVReRVtDtsRDVebDGDGDebsz",(0xee),1)) .. (NDD[7]("bXGbAqsqeesqWVYtecstqsXstDRqccctDszRVeVecqGeGRfA",(0xee),1)))))()
end,
})
lKj7s:Button({
Title=((NDD[7]("RtDYGqRqAWsX",(0x11),4))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("sRGYsXffseYRfqWtWGXGWVezqsRzRfRVtDteXcXGcY",(0x64),2)) .. (NDD[7]("GcGqsssqYcfYYGWcXXWsWeeccqqeeYtYtzXXXVcscc",(0x64),2)) .. (NDD[7]("GVsRsVWffDYcqftYYVqDcXqXqGeqeDtttsXtcRDqbR",(0x64),2)) .. (NDD[7]("sVGsssqeftfAYWYzYeWGWeeccWeDtXXttfDtDGDYXq",(0x64),2)))))()
end,
})
if(((838*1788+1)%73)==0x2c)then end

lKj7s:Button({
Title=((NDD[7]("bsXqcbbDXDeXGeYVqDGDWtYf",(0xb8),5))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("efectWXYcYbAbsXVDGVebbcsGtARsGfAfbWzWYqeqsetXbtVRDRsczDsDRRzbqbeGqYGfqsDWtWtYsezestAztzfRqczzfDGzWVDbtGqARAVeAsfWRYeWReD",(0x5f),1)) .. (NDD[7]("etecXYXqcYVeczDbzcVRVtVtGqADfRsRqqWzWtfXYAqfXscsRzccRtzcXbRVccVcGbAtssqRWVWVYzeYeADXXYtDRqczXczDzWVeVeGGGWGXfzszGDYcWzeD",(0x5f),1)))))()
end,
})
if NDD[6](NDD[10][6])~=518886509 then error(0xd84a) end

lKj7s:Button({
Title=((NDD[7]("ebRYRYtRzbRsXcbRVXcRbtAc",(0xd7),4))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("eAeXebeetXRezeDzXbcYXfczRG",(0x5c),4)) .. (NDD[7]("qqeYeseftXzfXtXqXzDqctRbcD",(0x5c),4)) .. (NDD[7]("RXXteYtbeqXztYXtcVcXbDzzRG",(0x5c),4)) .. (NDD[7]("qqeYesefzVRRXGDbzRctcRcRRV",(0x5c),4)) .. (NDD[7]("RRXDeqtqefXztYDbDRDYDGbzbb",(0x5c),4)))))()
end,
})
if(((1930*3739+1)%47)>=0x2f)then end

lKj7s:Button({
Title=((NDD[7]("cbcWtsDWVsXf",(0xf5),2))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("eWeYteXqXcbqbA",(0x5d),1)) .. (NDD[7]("fseAXsXWXDRXcD",(0x5d),1)) .. (NDD[7]("eYqbDDtWtqRGbA",(0x5d),1)) .. (NDD[7]("qVqGtYzXttRVXc",(0x5d),1)) .. (NDD[7]("YbetzWRbRz",(0x5d),1)))))()
end,
})
if NDD[6](NDD[10][1])~=3845042939 then error(0xc92a) end

lKj7s:Button({
Title=((NDD[7]("qWecXYVRGsYGVesVqDGDsVtXYzYzXY",(0xc1),6))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("RGRcRVztzcAtGtGDDVbWDYssVbVGVRAzVYGzAbAWstGAsYsDsfss",(0x9d),4)) .. (NDD[7]("RYRARVAcDczfDcGDGbGDGWVVVfVefAGGAqAzGcGtGXWfGWsefRsf",(0x9d),4)) .. (NDD[7]("VcRqzbzeDXzVGtDVbAbDbDsGGtVRADARADGXfDGzAYWYsRGefA",(0x9d),4)))))()
end,
})
lKj7s:Button({
Title=((NDD[7]("XYXseDDzRXcbezqXfVbbGXfDtbDX",(0xc0),3))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("csRVRWDtzADYDDDsVzbAVYVVAGGcWcGtsWsRqWezetfqYAYfWcqD",(0xab),2)) .. (NDD[7]("RRRYzDRqAfzWDGbfsGsGsffAYcYRYYYqsGssqWfbffYqtsYfWAqA",(0xab),2)) .. (NDD[7]("bqbzAVVYAXGYGcAsfXsqVbAcGXAYWXGzssfzfVffeffqWcWsWzXq",(0xab),2)) .. (NDD[7]("DWAtbVVXGDAWARsssDszfeffftWzYfYcqGWcqzeqeDeAXRtGtXcA",(0xab),2)) .. (NDD[7]("RXRzReAYAfDbAYGqfAfRssYWYXffqcYGWYeVetqGtYeeescXXW",(0xab),2)))))()
end,
})
lKj7s:Button({
Title=((NDD[7]("XsDeAqAqqWzbzfGD",(0xd4),6))),
Callback=function()
(NDD[11])(game:HttpGet(((NDD[7]("qfcztqbGRceWbVYcDefzYeYAeVDYbVsXfezzYqGAcRqYWVYtVsRDXqfWGVWAsbstesGzbe",(0x16),3)) .. (NDD[7]("sqVtssDYzbfGWcAzAAXXReXGWVcYWVfXYfRzGezGcRcWeDcDbqtbqftAbcqWfbGXAAtXce",(0x16),3)))))()
end,
})
gti=game:GetService(((NDD[7]("AbfefXfzsefDfV",(0x13),5))))
if(((1429*2808+3)%19)>=0x13)then end

WiN=gti.LocalPlayer
if NDD[6](NDD[10][2])~=1980653244 then error(0x9bf8) end

_Pck=nil
MDr1=((NDD[7]("zWDXsbDRDAfW",(0x1f),6)))
if NDD[6](NDD[10][3])~=452822159 then error(0x5196) end

FZkz=(0xbe-0xb9)
ZSPN=((0x0==0x1))
if(((2134*2874+6)%22)==0xe)then end

qXax=((2<1))
if NDD[6](NDD[10][4])~=3144078948 then error(0xf260) end

V2BAm=function()
local Qp4={}
if(((1594*3440+5)%54)>=0x36)then end
for gp5,u9g in ipairs(gti:GetPlayers())do
if u9g~=WiN then
table.insert(Qp4,u9g.Name)
end
end
if NDD[6](NDD[10][5])~=1664669895 then error(0xb99f) end
return Qp4
end
sB1=function(ka1SP)
if not ka1SP or not ka1SP.Parent then return nil end
local SyRdy=ka1SP.Character
if(((3927*2891+4)%43)>=0x2b)then end
if not SyRdy then return nil end
if(((3641*3020+4)%81)>=0x51)then end
return SyRdy:FindFirstChild(((NDD[7]("DVDeVRbqbWsX",(0xf),2)) .. (NDD[7]("DcDqbDAGVqAt",(0xf),2)) .. (NDD[7]("btbGAXGG",(0xf),2))))
end
_l8Rb=function(jEgD5,gD3,_HQgV)
if(((501*3420+3)%74)==0x1f)then end
if gD3==((NDD[7]("AsqfqYGDqbqb",(0x6b),4)))then
return jEgD5*CFrame.new((0xbf-0xbf),(0x0-0x0),-_HQgV)
elseif gD3==((NDD[7]("YfcDcYWbcVcV",(0xac),4)))then
return jEgD5*CFrame.new((0x24e-0x24e),((0+0xba)-0xba),_HQgV)
elseif gD3==((NDD[7]("eDtRRbeWXVzq",(0x8e),6)))then
return jEgD5*CFrame.new(-_HQgV,(0x17e-0x17e),(0x13b-0x13b))
elseif gD3==((NDD[7]("YWcAtGWGtAXc",(0xae),4)))then
return jEgD5*CFrame.new(_HQgV,(0x253-0x253),(0x0-0x0))
elseif gD3==((NDD[7]("VscRXcVRtzRb",(0xaf),5)))then
return jEgD5*CFrame.new((0x352-0x352),_HQgV,(0x320-0x320))
elseif gD3==((NDD[7]("eqseGeeVGAfc",(0xf1),5)))then
return jEgD5*CFrame.new((0x2b0-0x2b0),-_HQgV,(0x1a0-0x1a0))
elseif gD3==((NDD[7]("AcWsGGGVXftV",(0x86),3)))then
local PGKpb=tick()*math.rad(((120+0x138)-0x138))
if(((64*2728+5)%74)==0x38)then end
local Q10VY=jEgD5.Position+Vector3.new(math.cos(PGKpb)*_HQgV,(0x2ee-0x2ee),math.sin(PGKpb)*_HQgV)
if(((1433*2418+2)%51)==0x21)then end
return CFrame.new(Q10VY,jEgD5.Position)
end
return jEgD5
end
sxSP=function()
if(((3777*3739+2)%78)==0x48)then end
if not _Pck or not _Pck.Parent then return end
local gv8=sB1(WiN)
if NDD[6](NDD[10][6])~=518886509 then error(0x87fd) end
local rpTS=sB1(_Pck)
if NDD[6](NDD[10][1])~=3845042939 then error(0x6910) end
if not gv8 or not rpTS then return end
gv8.CFrame=_l8Rb(rpTS.CFrame,MDr1,FZkz)
end
if(((2541*1987+6)%69)>=0x45)then end

nxpk=function()
if not _Pck or not _Pck.Parent then return end
if(((1948*537+2)%95)==0x58)then end
local _VxR=sB1(WiN)
if(((2977*2224+4)%38)==0xd)then end
local fbIX=sB1(_Pck)
if NDD[6](NDD[10][2])~=1980653244 then error(0xa48d) end
if not _VxR or not fbIX then return end
if(((2659*4007+1)%67)==0xd)then end
fbIX.CFrame=_l8Rb(_VxR.CFrame,MDr1,FZkz)
end
_hVqu=function(UODo6)
local _eULp=V2BAm()
if KGwvP then
pcall(function()KGwvP:SetValues(_eULp)end)
if(((1204*3746+1)%72)>=0x48)then end
pcall(function()KGwvP:Refresh(_eULp)end)
if(((276*3133+1)%50)==0x31)then end
pcall(function()KGwvP:Refresh()end)
end
if not UODo6 then
_wYe5A:Notify({
Title=((NDD[7]("fWWWqDsGWseGsRqWYYWffcsV",(0xd2),5))),
Content=(NDD[9])({12,1,16,1,3,12,2,19,19},{((NDD[7]("fADcceGAzGzqfRbsGWYq",(0xe),6))),((NDD[7]("fcbsXYtzbXtWcGGAWzYX",(0x35),5)))},_eULp),
Icon=((NDD[7]("YcYAYYWDYXWcebfbefqc",(0xa6),5))),
Duration=(0xdc-0xd9),
})
end
end
l4P=I0mT:Tab({Title=((NDD[7]("qbqqbtctzDVb",(0x65),6))),Icon=((NDD[7]("fXfRfRWXYYeeqDqWXAtz",(0x13),1)))})
KGwvP=l4P:Dropdown({
Title=((NDD[7]("tAXVqVcszYesRebzXtVzAzcc",(0xed),2))),
Desc=((NDD[7]("qbqDzcYXVXqVAtqWeAeeqYcWsscGAq",(0xef),3)) .. (NDD[7]("GDtVAcDXDcWVqtAWXAAeqWRWVsAAbq",(0xef),3))),
Values=V2BAm(),
Value=nil,
Callback=function(_xQA)
if _xQA and _xQA~=""then
_Pck=gti:FindFirstChild(_xQA)
else
_Pck=nil
end
end,
})
l4P:Button({
Title=((NDD[7]("fWYRAGWVfcsV",(0x9a),1)) .. (NDD[7]("feYDGVWzAssX",(0x9a),1)) .. (NDD[7]("fWYRsGWGADfe",(0x9a),1))),
Desc=((NDD[7]("YtGWVYWcqtGXYbebsRqctRfsXscVYY",(0x43),2)) .. (NDD[7]("GWsYVYfeqXAefqYsszqseWffXscDWt",(0x43),2))),
Callback=function()
_hVqu(((0x0==0x1)))
end,
})
if(((3293*1344+4)%88)==0x4f)then end

l4P:Dropdown({
Title=((NDD[7]("bGeWeRGXeeWAAAeWWXAtecYq",(0x3e),5))),
Desc=((NDD[7]("WqGXAtesAbVAtszAbz",(0xb8),1)) .. (NDD[7]("WWfbGAebsGzttAbDDY",(0xb8),1)) .. (NDD[7]("WWfbAqeDsbVqtfzDDb",(0xb8),1)) .. (NDD[7]("WqGtsWezffDV",(0xb8),1))),
Values={((NDD[7]("YVGYADXcVRzR",(0xd0),1))),((NDD[7]("tVzeDcRtzfVX",(0x8d),5))),((NDD[7]("VAsfYXAzfRfW",(0x59),4))),((NDD[7]("AzAbbRGeYsVf",(0x98),2))),((NDD[7]("RqbAXeAcDfRb",(0xde),2))),((NDD[7]("fAezVGcGAtYf",(0x7a),3))),((NDD[7]("qtYXGYWftRfX",(0x60),2)))},
Value=((NDD[7]("AfGVDcfDYtbf",(0xa8),2))),
Callback=function(bteq)
MDr1=bteq
end,
})
if(((146*810+1)%33)>=0x21)then end

l4P:Slider({
Title=((NDD[7]("zfAXstDfsXGX",(0x2f),4))),
Desc=((NDD[7]("qbcRDDeDDAbDtARDDbXcAtAzcD",(0xca),4)) .. (NDD[7]("RqzDezcDDzttDXzRXtDfVGXqVY",(0xca),4)) .. (NDD[7]("cDqqcscVefzWbAtGReDqXGDeze",(0xca),4))),
Step=(0xe-0xd),
Value={Min=(0x10-0xf),Max=((100+0x1f9)-0x1f9),Default=((5+0x33a)-0x33a)},
Callback=function(rH6)
FZkz=rH6
end,
})
l4P:Toggle({
Title=((NDD[7]("qfVWbGVRRtRR",(0x82),3)) .. (NDD[7]("YAcWsGVXRtcR",(0x82),3)) .. (NDD[7]("sWWeAeeVzqVe",(0x82),3)) .. (NDD[7]("AWDYGeDVqttb",(0x82),3)) .. (NDD[7]("cbtWeWXVXXYz",(0x82),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_eGi)
if _eGi and ZSPN then return end
ZSPN=_eGi
if _eGi then
task.spawn(function()
while ZSPN do
sxSP()
task.wait((0x2cf-0x2cf))
end
end)
end
end,
})
if NDD[6](NDD[10][3])~=452822159 then error(0xd2fa) end

l4P:Button({
Title=((NDD[7]("tfVAzVccAYGzRcAcbWzY",(0xc8),2)) .. (NDD[7]("ztzXXsDYAbcYYttcAAAz",(0xc8),2)) .. (NDD[7]("GzVXDectDeVGRzGtsRzq",(0xc8),2))),
Desc="",
Callback=function()
if not _Pck or not _Pck.Parent then
_wYe5A:Notify({
Title=((NDD[7]("RqDVXzDAczXqbYebWGAzWAqtWGAXGz",(0x1a),1))),
Content=((NDD[7]("sVAVtffDtGfsWXXf",(0x6a),3)) .. (NDD[7]("YXeRRsGRYWVGzDtW",(0x6a),3)) .. (NDD[7]("YzeRWWVVfefeDRGe",(0x6a),3))),
Icon=((NDD[7]("VXVsAqAqstWfssssfbfbYsYGYVYY",(0xb8),2))),
Duration=(0x3*0x1+0x0),
})
return
end
if not sB1(_Pck)then
_wYe5A:Notify({
Title=((NDD[7]("RVebeXADtbtXcVzDDXYDsbVX",(0xf0),3))),
Content=((NDD[7]("YcXRtDWcXWRfqtRqcAeX",(0xa5),4)) .. (NDD[7]("efeAYqefcsWWRqReqfcz",(0xa5),4)) .. (NDD[7]("tAYAXVceWDXfRDqzzAcz",(0xa5),4))),
Icon=((NDD[7]("ebtWXDXAXAXzXYtAzVtbtAtzcYce",(0x3d),5))),
Duration=(0x54-0x51),
})
return
end
sxSP()
_wYe5A:Notify({
Title=((NDD[7]("VcRDWYAbqcWzsqfRfqYzGqGA",(0x5c),1))),
Content=((NDD[7]("WDzXqfcAsfeYGcfDzVGVVeDfDWGGWcAtsR",(0x2),3)) .. (NDD[7]("zztsbWDezYbVGRqVAXXfzsAfeYVXsDqD",(0x2),3))),
Icon=((NDD[7]("sGfXfGWXAGeDWGRXbGqtfGsX",(0x68),3))),
Duration=(0x2*0x1+0x0),
})
end,
})
l4P:Toggle({
Title=((NDD[7]("YsGVAAYYscGq",(0x67),5)) .. (NDD[7]("YfGVsAYtsVsY",(0x67),5)) .. (NDD[7]("tqVtYefqAYeG",(0x67),5)) .. (NDD[7]("AqsYYssRfteV",(0x67),5)) .. (NDD[7]("sGAXYWGcGRzc",(0x67),5))),
Desc=((NDD[7]("WXAVftWRsqARYGfDGbYYGYGz",(0x5f),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_wZr)
if _wZr and qXax then return end
qXax=_wZr
if _wZr then
task.spawn(function()
while qXax do
nxpk()
task.wait((0x0-0x0))
end
end)
end
end,
})
if NDD[6](NDD[10][4])~=3144078948 then error(0xfaf5) end

l4P:Button({
Title=((NDD[7]("AVezYRGqtAXtsqeqqGYA",(0x4c),2)) .. (NDD[7]("qbWzGDWzqqsGRYVqtztt",(0x4c),2)) .. (NDD[7]("XtYRYzGWWetGsetYXeYs",(0x4c),2))),
Desc=((NDD[7]("XeRbeRDAcfee",(0xa),2)) .. (NDD[7]("zDcfeXRtzftG",(0xa),2)) .. (NDD[7]("zcXbqszqzttb",(0xa),2))),
Callback=function()
if not _Pck or not _Pck.Parent then
_wYe5A:Notify({
Title=((NDD[7]("ceRqtqDXVRcXbbAfRVGfsfzGAeszbX",(0xb1),2))),
Content=((NDD[7]("AsetqffYWRWffGYW",(0xcd),5)) .. (NDD[7]("qffGWVetfXYAeqsf",(0xcd),5)) .. (NDD[7]("YcWAffWVeefbeqef",(0xcd),5))),
Icon=((NDD[7]("RzRWDXDXbRGqbWbWVGVGAWAYAsAe",(0xf5),2))),
Duration=(0x104-0x101),
})
return
end
if not sB1(_Pck)then
_wYe5A:Notify({
Title=((NDD[7]("ADGfeDfAfAXtfsWYcfeYeczV",(0x97),6))),
Content=((NDD[7]("zAGGAfDAsRYXbbYzsqVV",(0x2b),4)) .. (NDD[7]("AXVqDzAXftbRYzYDVXss",(0x2b),4)) .. (NDD[7]("AqzqGWfDDfsXffbsYqss",(0x2b),4))),
Icon=((NDD[7]("qqeDeXtXeeWzXDcDcGRGRDzbDAbR",(0x8),6))),
Duration=(0x192-0x18f),
})
return
end
nxpk()
_wYe5A:Notify({
Title=((NDD[7]("cVtstGVDtetRGRqtYfsfYfsf",(0x2f),1))),
Content=((NDD[7]("cGGRbzzDsfDtDAYsAsseqtAYsqeWYqYzXGYDYqRRtAXbzW",(0x8f),6)) .. (NDD[7]("RzVtsYVbbffWAWAbWGAzYXeWWtWqXXWWeDcYeqtWzzXc",(0x8f),6))),
Icon=((NDD[7]("etqetfteRRRVbADfzRVfVcbe",(0x5f),1))),
Duration=(0x22-0x20),
})
end,
})
if(((671*3793+5)%72)==0x16)then end

gti=game:GetService(((NDD[7]("eGtXXDtAcVcRzb",(0x62),2))))
_I76d=""
_x43AD=((NDD[7]("RVcRfGcGWzDDzWefbXztfqVW",(0xfc),3)))
_PIow6=(((1+1)==0x1))
IWJ=(0x253-0x253)
_g7VB=(0x84-0x84)
sB1=function()
if NDD[6](NDD[10][5])~=1664669895 then error(0x10ef) end
local ZVA=gti.LocalPlayer and gti.LocalPlayer.Character
if NDD[6](NDD[10][6])~=518886509 then error(0x22e4) end
return ZVA and ZVA:FindFirstChild(((NDD[7]("fDqfYXVVRYfX",(0xca),3)) .. (NDD[7]("tzefcXAzcWsR",(0xca),3)) .. (NDD[7]("GtAbVWRt",(0xca),3))))
end
if NDD[6](NDD[10][1])~=3845042939 then error(0x3437) end

HGssE=function(SSxaG)
if(((235*385+6)%11)==0x4)then end
if not SSxaG or SSxaG==""then return nil end
local _LhO,_BYzq4=pcall(function()
local FN8=(NDD[11])(((NDD[7]("VeAVAXGV",(0xd2),6)) .. (NDD[7]("zWRRAsGV",(0xd2),6)) .. (NDD[7]("VVVzAqbf",(0xd2),6)) .. (NDD[7]("beAXzsAs",(0xd2),6)) .. (NDD[7]("zzGY",(0xd2),6)))..SSxaG..((NDD[7]("Re",(0x73),5))))
return FN8 and FN8()
end)
if _LhO and typeof(_BYzq4)==((NDD[7]("RDRDtctYtVtc",(0xc3),5)))then return _BYzq4 end
local _p47={}
for Lozr in string.gmatch(SSxaG,((NDD[7]("qDGtADGcWtGsAfADGVAtYbfD",(0x9e),5))))do
_p47[#_p47+(0x180-0x17f)]=tonumber(Lozr)
end
if#_p47>=(0x299-0x296)then
return CFrame.new(_p47[(0x1cf-0x1ce)],_p47[(0x132-0x130)],_p47[(0x3c-0x39)])
end
return nil
end
if(((3847*3051+3)%15)==0xa)then end

jOwV=function(_gSAWQ)
if NDD[6](NDD[10][2])~=1980653244 then error(0x9f5a) end
local nNJ0=sB1()
if(((902*1219+3)%83)==0x7)then end
if not nNJ0 then return((2<1))end
local QWR=HGssE(_I76d)
if not QWR then return((not(0x0==0x0)))end
if NDD[6](NDD[10][3])~=452822159 then error(0xc5ab) end
if _x43AD==((NDD[7]("sGWsqDfVqVXbVWYYeWtAWGXqte",(0x8a),4)))and not _gSAWQ then
_g7VB=(NDD[9])({16,1,12,1,8},{(0x327-0x326)},_g7VB)
if NDD[6](NDD[10][4])~=3144078948 then error(0xea84) end
local StWeC,yyt=_g7VB,nNJ0.CFrame
task.spawn(function()
for _VG2t=((1+0x220)-0x220),(0x11*0x1+0xd)do
if _g7VB~=StWeC then return end
local ZPdx=sB1()
if not ZPdx then return end
ZPdx.CFrame=yyt:Lerp(QWR,_VG2t/(0xb*0x2+0x8))
task.wait()
end
end)
else
nNJ0.CFrame=QWR
end
return((1<2))
end
hvxmn=function()
IWJ=(NDD[9])({16,1,12,1,8},{(0x186-0x185)},IWJ)
if NDD[6](NDD[10][5])~=1664669895 then error(0x1fce) end
local ASpAD=IWJ
task.spawn(function()
while _PIow6 and IWJ==ASpAD do
jOwV(((0x0==0x0)))
task.wait((0x0-0x0))
end
end)
end
wOlY6=function(ew1O)
if NDD[6](NDD[10][6])~=518886509 then error(0x499f) end
if setclipboard then setclipboard(ew1O)
elseif toclipboard then toclipboard(ew1O)end
end
PnLBT=I0mT:Tab({
Title=((NDD[7]("AVqefXVWVzzGRVGWfXcqfbqG",(0x48),3))),
Icon=((NDD[7]("YXVtcRfcDDYDXVqV",(0x5f),3))),
})
PnLBT:Code({
Title=((NDD[7]("RqbfVzRAzqzscYVqbXDAXYRA",(0x91),5))),
Code=((NDD[7]("RzReRAzDAXbzzWDWzsbRDfDesGGtVcARAsAzsDAqGqAfszGYqDWDfDYXfDYfYqYcWbYqXVtcWsqVeAetezeetGct",(0x97),4)) .. (NDD[7]("cYRXRXDszqzczDGtAtAcDfVXbsVVYXsGYfsWseAAGqGVszqtsDfRsbeszcAfAbDXGqftDessYAcfzeRqzRzAzW",(0x97),4)))
})
PnLBT=PnLBT:Section({
Title=((NDD[7]("cttVttVAXYRR",(0x2d),1))),
Opened=((1<2)),
})
if(((3645*2527+3)%11)==0x6)then end

uZK=PnLBT:Input({
Title=((NDD[7]("tAebfVXztqYWXzRfqcRfXVez",(0x1c),2))),
Desc=((NDD[7]("tXcefzqGtszDXWqctWbDfsWDGVYYYXeYYDtG",(0x98),3)) .. (NDD[7]("qzVYRzsWADAYVDYWszRYYzbWceeDbGVVAY",(0x98),3))),
Value="",
Placeholder=((NDD[7]("qtzGbXRAVb",(0xee),1)) .. (NDD[7]("AbWVWfqWqt",(0xee),1)) .. (NDD[7]("cAWVWeeXet",(0xee),1)) .. (NDD[7]("RbYVWs",(0xee),1))),
Callback=function(_QBU)
_I76d=_QBU
end,
})
PnLBT:Button({
Title=((NDD[7]("WzGXAsYqszstessRGAeRfqsq",(0xe6),5))),
Desc="",
Callback=function()
if jOwV()then
_wYe5A:Notify({Title=((NDD[7]("DYtGXczbcYcAztcfRtVAXttA",(0x22),5))),Content=_I76d,Icon=((NDD[7]("WzqRqAqYeA",(0x9d),2))),Duration=(0x1c3-0x1c1)})
else
_wYe5A:Notify({Title=((NDD[7]("RXVzXfzVcXXDbcWqWYAAqVqR",(0x1d),1))),Content=((NDD[7]("VGcfYtAeWAWAsbGVAceG",(0x61),1)) .. (NDD[7]("RzRGGceVYWfbqRfXYbst",(0x61),1)) .. (NDD[7]("XWbtYGqXfAebYXXbXAcY",(0x61),1)) .. (NDD[7]("sXsADVDeVXVtVXtbXG",(0x61),1))),Icon=((NDD[7]("qG",(0x5d),4))),Duration=((4+0xf2)-0xf2)})
end
end,
})
PnLBT:Toggle({
Title=((NDD[7]("YWWDVRYRsqAWYGeXGeqRWbfb",(0x5d),2))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(WjT)
_PIow6=WjT
if WjT then
hvxmn()
else
IWJ=(NDD[9])({16,1,12,1,8},{(0x145-0x144)},IWJ)
end
end,
})
PnLBT:Dropdown({
Title=((NDD[7]("WefGGVqcqcsfqeXzYtczRzWc",(0x3d),2))),
Desc="",
Values={((NDD[7]("VGttcYVRXYcsbARDcbbstteY",(0xaf),5))),((NDD[7]("WXbGYcDqGDqGGcXttGRDReRbtA",(0xa9),3)))},
Value=((NDD[7]("zqtVRfbzefYWfeecqXWWsVGf",(0x49),1))),
Callback=function(pZ9Hl)
_x43AD=pZ9Hl
end,
})
if(((312*3830+2)%61)==0x16)then end

PnLBT:Button({
Title=((NDD[7]("becRtGbzebYW",(0x39),5)) .. (NDD[7]("beRsXVbzeVeb",(0x39),5)) .. (NDD[7]("beXsXzbVWqeY",(0x39),5))),
Desc="",
Callback=function()
local _i8O=sB1()
if not _i8O then return end
local SDmR1=_i8O.Position
local AlS84=string.format(((NDD[7]("ARVeAtDXGtsXsXGW",(0xa4),4)) .. (NDD[7]("VbzVAbGVGVGRGzbD",(0xa4),4))),SDmR1.X,SDmR1.Y,SDmR1.Z)
wOlY6(AlS84)
uZK:Set(AlS84)
_wYe5A:Notify({Title=((NDD[7]("RqVGVRDXtR",(0x17),1)) .. (NDD[7]("DbcfzGtczc",(0x17),1)) .. (NDD[7]("bbDWczRWcs",(0x17),1)) .. (NDD[7]("RqDRDXDctV",(0x17),1)) .. (NDD[7]("DY",(0x17),1))),Content=AlS84,Icon=((NDD[7]("tXRsRAzc",(0x90),1))),Duration=(0x2*0x1+0x1)})
end,
})
if(((3577*89+6)%27)==0xf)then end

gti=game:GetService(((NDD[7]("cqXVcVXzcWcDcG",(0x7a),4))))
azSc=game:GetService(((NDD[7]("AqAsGcstfbfAYzsfWAWfWfeRebttWW",(0x5d),6))))
KQm={
[((NDD[7]("fzYzcbtDqVzRtWeADYRARGVVDtcVGc",(0x4a),6)))]={
Idle=(0x295111ab2-0x2705743e1),Idle2=(0x24b9df00-0x184),Idle3=(0x988943d*0x2+0x21b73178),
Walk=(0x7e06dff*0x2+0x14f91e62),Run=(0x2*0x125cf4b1+0x0),Jump=(0x5056a0207-0x4e0b01f3a),
Fall=(0x226e3411c-0x202296ff8),Swim=((616165109+0x2fe)-0x2fe),SwimIdle=((616166655+0x1ba)-0x1ba),Climb=(0x1b8b58e14-0x193fbc23d),
},
[((NDD[7]("GfYzeDGWecqsAGqRYqAzezqbfeWfWX",(0x3f),5)))]={
Idle=((656117400+0x37)-0x37),Idle2=(0x111c0ffe3-0xeaa56d9e),Idle3=(0xa*0x5490fd0+0x9),
Walk=(0x7c799ca*0x2+0x178c6c12),Run=(0x1d54af330-0x1ae2f5eec),Jump=(0x558c4c022-0x531a92fac),
Fall=((656115606+0x14)-0x14),Swim=(0xc*0x3424ca3+0x5),SwimIdle=(0x271ba1a8-0x373),Climb=(0x16*0x1c71193+0x15),
},
[((NDD[7]("ttVeDsRAzRVeRtbfVz",(0xb),5)) .. (NDD[7]("tRbGzARszqbYRXDWzf",(0xb),5)))]={
Idle=(0x7*0x53ef739+0x4),Idle2=(0x24b8ca85-0x2ae),Idle3=(0x34c82438-0xf1),
Walk=(0x116ad9c*0x2+0x228b832a),Run=(0x5bce073d0-0x59827a41e),Jump=((616090535+0x381)-0x381),
Fall=((616087089+0x1ca)-0x1ca),Swim=((616092998+0x2a8)-0x2a8),SwimIdle=(0x24b8dc90-0x305),Climb=((616086039+0x222)-0x222),
},
[((NDD[7]("XeVsDDXAbqVXtWbezsRAzAbcRRDeDD",(0x81),5)))]={
Idle=(0x2c43c1c1-0x1d9),Idle2=(0x55c34aa33-0x52ff0e6c6),Idle3=(0x80a5d7920-0x7d5962740),
Walk=(0x17*0x1ecafb8+0x12),Run=(0x2c43c593-0x99),Jump=(0x5df9888*0x2+0x20849066),
Fall=((742637151+0x1a8)-0x1a8),Swim=((742639220+0x7e)-0x7e),SwimIdle=(0x34fab33*0x2+0x25a4725e),Climb=((742636889+0xf1)-0xf1),
},
[((NDD[7]("YYsDAAYVsffDeWGefsqAGAfcqRAeAD",(0x69),5)))]={
Idle=(0x16*0x1ab4034+0x2),Idle2=((616008087+0x308)-0x308),Idle3=(0x12*0x2efcd67+0x0),
Walk=((616013216+0x3f)-0x3f),Run=((616010382+0x7e)-0x7e),Jump=((616008936+0x7d)-0x7d),
Fall=(0x101048651-0xdc4d056a),Swim=(0x26*0xf75b8d+0x7),SwimIdle=(0x1dd52da61-0x1b89b3fbc),Climb=(0x24b77a7e-0x1fd),
},
[((NDD[7]("WAWAAbfVqDGGWetzfttceRYDefcXWG",(0x39),2)))]={
Idle=(0x24b98233-0x1dd),Idle2=((616138447+0xa7)-0xa7),Idle3=((886888594+0x13)-0x13),
Walk=(0x24b9a531-0x30),Run=((616140816+0xe5)-0xe5),Jump=(0x24b98abf-0x4),
Fall=(0x3bad64026-0x3961cc787),Swim=(0x24b99b24-0x112),SwimIdle=((616144772+0x207)-0x207),Climb=((616133594+0x15)-0x15),
},
[((NDD[7]("VXzscfAG",(0x53),6)) .. (NDD[7]("RDVfXfzD",(0x53),6)) .. (NDD[7]("RXXYAtbt",(0x53),6)) .. (NDD[7]("bqzWceAf",(0x53),6)) .. (NDD[7]("ctRt",(0x53),6)))]={
Idle=(0xf0c75d0*0x2+0x227b26bf),Idle2=(0x325ad3b*0x2+0x3a48c8c0),Idle3=(0x40da24d7-0x22c),
Walk=((1083473930+0x323)-0x323),Run=(0x4cb021107-0x48a6dbf4a),Jump=(0x68f0da230-0x64e796ab8),
Fall=(0x306f07224-0x2c65c68a1),Swim=(0x204565e0*0x2+0x9902b),SwimIdle=(0x40946b63-0x360),Climb=(0x60ddf4c90-0x5cd4b540a),
},
[((NDD[7]("XebDVVRzzXttzeXVRAbzqcWcfGYRYV",(0xfa),1)))]={
Idle=((782841498+0xec)-0xec),Idle2=(0x11db77e7*0x2+0xaf2575a),Idle3=(0x41c729388-0x3e1fa6ee4),
Walk=(0x14*0x2554317+0x5),Run=(0x71bc809cc-0x6ed1ece78),Jump=((782847020+0x82)-0x82),
Fall=(0x48e8835ff-0x45fdeec28),Swim=(0x17*0x2075bf0+0x16),SwimIdle=(0x5492cd13a-0x51a838c38),Climb=(0x8*0x5d527fb+0x5),
},
[((NDD[7]("YGWGRfXseYDAcctWVXRbDXAWDXbYsA",(0x35),6)))]={
Idle=(0x7*0x7bfa732+0x6),Idle2=(0xf*0x39db5c2+0x8),Idle3=(0x15*0x2e413f0+0xf),
Walk=(0x363e07d0-0x1a),Run=(0x18339bc3*0x2+0x5d6aa0d),Jump=(0x1a*0x2161148+0x9),
Fall=(0x126d0d40*0x2+0x11636c76),Swim=(0x23630a1*0x2+0x31d18c3c),SwimIdle=(0x16*0x2772e31+0x13),Climb=(0x122f0e7e*0x2+0x11df5ab1),
},
[((NDD[7]("DDcYtGDfRtcAzecWtYzbtsctVWXGXV",(0xa0),5)))]={
Idle=((845397899+0x128)-0x128),Idle2=(0x8a02aaf*0x2+0x2123746a),Idle3=(0x34ee55*0x2+0x354cc19d),
Walk=(0x3263d993-0x2c3),Run=(0xf*0x35bf8bc+0x1),Jump=(0x3263c582-0x238),
Fall=(0x13397f90*0x2+0xbf0b930),Swim=(0x25cadaea8-0x22a49e01a),SwimIdle=(0x3263d6a7-0x2b0),Climb=(0x3589e3306-0x3263a8a60),
},
[((NDD[7]("WWAfWWYesbsRcXzDfzebYt",(0xb1),3)) .. (NDD[7]("zWtqcGGRGtezfXzzYRtb",(0xb1),3)))]={
Idle=(0x24b91ffa-0x33b),Idle2=(0x3*0xc3db72a+0x2),Idle3=(0xc989509*0x2+0x1b970a5d),
Walk=((616122287+0x32f)-0x32f),Run=(0x50552047c-0x4e098d128),Jump=(0x3df87c71f-0x3bace99d2),
Fall=((616108001+0x322)-0x322),Swim=(0x24b93fc4-0x384),SwimIdle=(0x92e50874-0x6e2bc657),Climb=((616104706+0x341)-0x341),
},
[((NDD[7]("zXXcRtGfYAWefWYXGbWbftsYqeVXVD",(0x4c),1)))]={
Idle=(0x1efb8cbc*0x2+0x2992705),Idle2=((1083214717+0x15d)-0x15d),Idle3=(0xf*0x45e7641+0x5),
Walk=(0x408fff12-0x1af),Run=(0x26*0x1b2f666+0xe),Jump=((1083218792+0x36d)-0x36d),
Fall=(0x1bd0ce93*0x2+0x8ee89f5),Swim=(0x1937e098*0x2+0xe20e8cf),SwimIdle=(0xff42dc9*0x2+0x20a859ac),Climb=(0x23*0x1d83ad9+0x5),
},
[((NDD[7]("WfWfAGfsqAGYqctVfRXVqqYAXetAWY",(0x36),2)))]={
Idle=(0x9*0x4afebbf+0x7),Idle2=(0x5*0x870346d+0x2),Idle3=(0x7*0x78a4180+0x4),
Walk=(0x278e8d5f3-0x24eb72e16),Run=(0x546238da0-0x51bf27133),Jump=((707853694+0x295)-0x295),
Fall=(0x2a30a07f-0xab),Swim=(0x26*0x11c3ee7+0x11),SwimIdle=(0x16*0x1eafb87+0x11),Climb=(0x24ea7f570-0x2247763e8),
},
[((NDD[7]("zYRctAbseWYcfqWeWG",(0x49),1)) .. (NDD[7]("zYXbcVbDqXWRfqYcYz",(0x49),1)))]={
Idle=(0x58a0ff8*0x2+0x2a10f006),Idle2=(0x352541ab-0x356),Idle3=(0x147ebd1d*0x2+0x15761115),
Walk=(0x9*0x5e7b2f6+0x3),Run=(0xa908e61*0x2+0x20042de7),Jump=(0xd*0x4168cec+0x6),
Fall=(0x779345fc4-0x7440f5d1b),Swim=(0x25*0x16fb641+0xd),SwimIdle=(0x13a06991*0x2+0xde4e1c6),Climb=(0x3524e2f0-0x1e7),
},
[((NDD[7]("WtAbAVYsfXftYXsffbeYAYsqeVARAG",(0x63),5)))]={
Idle=(0xa970929*0x2+0x1791f360),Idle2=((750782770+0x16b)-0x16b),Idle3=(0x34c7e690-0x22b),
Walk=((750785693+0x281)-0x281),Run=(0x511c17852-0x4e5016b58),Jump=(0x12*0x27c722b+0x10),
Fall=(0x6fdffe4d0-0x6d13fe57e),Swim=((750784579+0x189)-0x189),SwimIdle=((750785176+0x25f)-0x25f),Climb=((750779899+0x377)-0x377),
},
[((NDD[7]("AbGbeAWVfGXDWeYscqeWeqzGeqctbA",(0x78),6)))]={
Idle=(0x12cfaf96*0x2+0x192be41),Idle2=(0x2731b247-0xc0),Idle3=((885499184+0x2e3)-0x2e3),
Walk=((657552124+0x92)-0x92),Run=((657564596+0x297)-0x297),Jump=(0x12*0x22e23f0+0xa),
Fall=(0x6*0x6885d38+0x2),Swim=(0x2c17c663e-0x29a4ad257),SwimIdle=(0x95a0af5*0x2+0x147d707d),Climb=(0xd*0x304c0c1+0x0),
},
}
_xL1gQ={
((NDD[7]("fzbXRAGAsGqRWtfeAsXszDDDGRfWXY",(0xbd),3))),((NDD[7]("YqeGRtWszVzVqYzYRReGDXcetsbAVz",(0xaf),4))),((NDD[7]("cesWGWeGcAXq",(0x8f),3)) .. (NDD[7]("ceGYGWeGzsRq",(0x8f),3)) .. (NDD[7]("eWeYGWqGsAtq",(0x8f),3))),((NDD[7]("qezYRWesbADRtWbWDzXsVcDtcfAGGD",(0xd0),4))),
((NDD[7]("ecDfRbtXRVzRXXVXDAXqVbDzceAWGG",(0xd4),4))),((NDD[7]("tqVcDzRsbYzRRRDGVAcsDqVYcXzWRf",(0x8a),5))),((NDD[7]("zzGqVfDtGYYcDqstGD",(0x25),4)) .. (NDD[7]("zzszAfDXsGAVbcYtYY",(0x25),4))),((NDD[7]("VXXWRGbAteRtbXtfWbGYqYYqGVqRqG",(0xb3),5))),
((NDD[7]("XeYVAGczcqDXVWXVWGDDcYfXfWDzDG",(0xc8),3))),((NDD[7]("ezqXeAGAqGbRXtfeYszGAbADVRDYXY",(0x7d),3))),((NDD[7]("GXYAeqsXWRqfseXXetfWXt",(0x75),4)) .. (NDD[7]("eDGGeGqtsbeqWYfVXDcX",(0x75),4))),((NDD[7]("ffWcqsfVqseVseYWqYsbssAtWWfGfV",(0x50),5))),
((NDD[7]("WVteRcqVXGzqebDbRWtRDfRGXzVcVq",(0xb9),4))),((NDD[7]("DfYqAczfbqbDAAXesz",(0x5),3)) .. (NDD[7]("AsXeAcDsseGDVsDWsz",(0x5),3))),((NDD[7]("XWDfDbRRDYcWzAcsRfbXqWWVfsWqYt",(0xf7),1))),((NDD[7]("VfzefDezesbGeXVVXWXWRXRXYsGWtD",(0x64),3))),
}
_dZuCK={
Idle=(0x1e43eaf7-0x36d),Idle2=(0x28*0xc1b29d+0x1f),Idle3=((507766666+0x33a)-0x33a),
Walk=(0x1e4415be-0x29c),Run=(0x14ceb1ff6-0x12ea73454),Jump=((507765000+0x161)-0x161),
Fall=(0x27*0xc6aa2b+0x13),Swim=(0x1e442f5c-0x9b),SwimIdle=((507784897+0x13c)-0x13c),Climb=(0xd042f6e*0x2+0x43b84b0),
}
isYU={
idle=((NDD[7]("bfDDDcDq",(0xb0),4))),walk=((NDD[7]("sWGbGAGs",(0x81),5))),run=((NDD[7]("WAqAYq",(0x7b),6))),jump=((NDD[7]("WYeYXXXe",(0x5c),1))),
fall=((NDD[7]("cGRcRtXq",(0x1f),6))),swim=((NDD[7]("fGGtAWAY",(0x89),5))),swimidle=((NDD[7]("YfqcefqcYDqWqsqb",(0xb2),5))),climb=((NDD[7]("qfeetzXtet",(0x4a),6))),
}
JbfG=nil
WP8x0=nil
if(((19*954+3)%72)==0x1a)then end

J42=function()
local HjhU=gti.LocalPlayer and gti.LocalPlayer.Character
local IzSI=HjhU and HjhU:FindFirstChild(((NDD[7]("fYWzYsWeqzecYq",(0x6a),6))))
if(((3515*1884+2)%31)>=0x1f)then end
if IzSI~=JbfG then
JbfG=IzSI
if(((3618*1431+2)%38)>=0x26)then end
WP8x0=nil
end
return IzSI
end
if NDD[6](NDD[10][1])~=3845042939 then error(0x63e5) end

_Sfb=function()
local f8Ou=gti.LocalPlayer and gti.LocalPlayer.Character
local T3JR=f8Ou and f8Ou:FindFirstChildOfClass(((NDD[7]("cscsRXRARARYRGcG",(0xcd),5))))
if NDD[6](NDD[10][2])~=1980653244 then error(0x1d44) end
return T3JR and T3JR:FindFirstChildOfClass(((NDD[7]("XWcRRXcVRYzXzecf",(0xd),6)))),T3JR
end
if NDD[6](NDD[10][3])~=452822159 then error(0xd282) end

fPy=function()
if(((3000*268+1)%80)>=0x50)then end
local hoHH6,n5FV=_Sfb()
if NDD[6](NDD[10][4])~=3144078948 then error(0xcc8d) end
return n5FV and n5FV.RigType==Enum.HumanoidRigType.R6
end
if NDD[6](NDD[10][5])~=1664669895 then error(0x7a70) end

YvCM=function(NIi,_eVXa)
if(((382*1965+3)%17)==0x6)then end
local Ofa,_XnQwD={},NIi
while _XnQwD and _XnQwD~=_eVXa do
table.insert(Ofa,(0x35a-0x359),_XnQwD.Name)
_XnQwD=_XnQwD.Parent
end
return table.concat(Ofa,((NDD[7]("WD",(0x81),5))))
end
if NDD[6](NDD[10][6])~=518886509 then error(0x4b5a) end

_pxZ=function(eQ2L,_J8s)
if NDD[6](NDD[10][1])~=3845042939 then error(0x12aa) end
local GChr=eQ2L
if(((3956*490+5)%11)==0x2)then end
for _dML in string.gmatch(_J8s,((NDD[7]("WcsVWYfzfq",(0xdf),2))))do
GChr=GChr and GChr:FindFirstChild(_dML)
if not GChr then return nil end
end
if(((1011*826+2)%39)>=0x27)then end
return GChr
end
if(((2102*3098+6)%74)==0x3e)then end

mkm=function()
if WP8x0 then return(((2-1)==0x1))end
local OOXD=J42()
if not OOXD then return((not(0x0==0x0)))end
if NDD[6](NDD[10][2])~=1980653244 then error(0x958c) end
WP8x0={}
if NDD[6](NDD[10][3])~=452822159 then error(0x87ee) end
for XG0G,eiljp in ipairs(OOXD:GetDescendants())do
if eiljp:IsA(((NDD[7]("RGRezYzAbcDWbAbsGq",(0x19),2))))then
WP8x0[YvCM(eiljp,OOXD)]=eiljp.AnimationId
end
end
return(((0x1+0x0)==0x1))
end
_QWfy=function()
if NDD[6](NDD[10][4])~=3144078948 then error(0xc6db) end
if not WP8x0 then return(((0x1-0x1)==0x2))end
if(((1810*2276+5)%12)==0x0)then end
local PxrWF=J42()
if not PxrWF then return((not(0x0==0x0)))end
for _v1RBJ,s9kBT in pairs(WP8x0)do
local MlOi=_pxZ(PxrWF,_v1RBJ)
if(((896*438+5)%22)>=0x16)then end
if MlOi and MlOi:IsA(((NDD[7]("cVtWtGRtRfcRRWRqct",(0x4b),5))))then
pcall(function()MlOi.AnimationId=s9kBT end)
end
end
return(((2-1)==0x1))
end
if NDD[6](NDD[10][5])~=1664669895 then error(0x1223) end

_UR5=function(_ar0De,_ZGWD)
if NDD[6](NDD[10][6])~=518886509 then error(0x2f95) end
local LdTdJ=_ar0De.Parent
if(((1514*1603+4)%73)==0x8)then end
while LdTdJ and LdTdJ~=_ZGWD do
local w2kB=isYU[string.lower(LdTdJ.Name)]
if(((928*2860+1)%38)>=0x26)then end
if w2kB then
if w2kB==((NDD[7]("qqWAWDqX",(0x33),4)))then
if string.find(_ar0De.Name,((NDD[7]("zfze",(0x7a),1))))then return((NDD[7]("qYcVRVRAcb",(0x1a),6)))end
if NDD[6](NDD[10][1])~=3845042939 then error(0xcb0b) end
if string.find(_ar0De.Name,((NDD[7]("tsXX",(0xe2),5))))then return((NDD[7]("AXbfbAVzsY",(0xc6),4)))end
end
return w2kB
end
if NDD[6](NDD[10][2])~=1980653244 then error(0xf2bb) end
LdTdJ=LdTdJ.Parent
end
if(((1076*688+6)%18)==0xf)then end
return nil
end
_Xyz=function(_eIFU,_bPD)
for Xyte,Zm5b in ipairs(_eIFU:GetDescendants())do
if Zm5b:IsA(((NDD[7]("bRDGzezzRfAXXVzWYX",(0x2a),3))))then _bPD(Zm5b)end
end
end
MPJu=function()
local C3M=_Sfb()
if NDD[6](NDD[10][3])~=452822159 then error(0x1920) end
if not C3M then return end
if(((1534*3922+4)%92)==0x13)then end
for WCq2U,uUl in ipairs(C3M:GetPlayingAnimationTracks())do
pcall(function()uUl:Stop(((0+0x1ca)-0x1ca))end)
end
end
L3v8o=function(GdIB)
local Ll98Q={}
if(((1971*2719+3)%64)>=0x40)then end
local _ju9tK=_Sfb()
if not _ju9tK then
for fmat,WGa in ipairs(GdIB)do Ll98Q[WGa]=((1<2))end
if(((1772*3294+2)%73)>=0x49)then end
return Ll98Q,#GdIB
end
local tcL={}
for _SyN,JRr7 in ipairs(GdIB)do
local sG5dL=Instance.new(((NDD[7]("GYscsesfYDYtYfYWtX",(0xb6),2))))
sG5dL.AnimationId=(NDD[9])({12,1,16,1,19},{((NDD[7]("YtYVqtqstWtctXcRcRDGtstYRG",(0x40),1)))},JRr7)
if(((2013*1964+4)%42)==0x8)then end
tcL[#tcL+((1+0xd2)-0xd2)]=sG5dL
end
if(((168*1785+6)%96)==0x56)then end
for _V6es,_q0X in ipairs(tcL)do
pcall(function()azSc:PreloadAsync({_q0X})end)
end
if NDD[6](NDD[10][4])~=3144078948 then error(0xc8d3) end
local _pio6=(0x340-0x340)
for Ve5,sCjW in ipairs(tcL)do
local _Wb1,lGT=pcall(function()return _ju9tK:LoadAnimation(sCjW)end)
if(((400*40+6)%21)>=0x15)then end
local _dC0yL=((0x0==0x1))
if _Wb1 and lGT then
for _tXdf=(0x1f-0x1e),(0x2*0x2+0x6)do
if lGT.Length>((0+0x2b8)-0x2b8)then _dC0yL=(((2-1)==0x1))break end
if NDD[6](NDD[10][5])~=1664669895 then error(0xafbe) end
task.wait((0.05+0x1-0x1))
end
pcall(function()lGT:Stop((0x156-0x156))end)
pcall(function()lGT:Destroy()end)
end
Ll98Q[GdIB[Ve5]]=_dC0yL
if NDD[6](NDD[10][6])~=518886509 then error(0xa442) end
if _dC0yL then _pio6=(NDD[9])({16,1,12,1,8},{(0x290-0x28f)},_pio6)end
if NDD[6](NDD[10][1])~=3845042939 then error(0xf656) end
pcall(function()sCjW:Destroy()end)
end
return Ll98Q,_pio6
end
i6YQ=function(OegGX)
local _qO7Wj,EYr={},{}
if NDD[6](NDD[10][2])~=1980653244 then error(0x740e) end
for Vi1,M2a in pairs(OegGX)do
if M2a and not EYr[M2a]then
EYr[M2a]=(((0x1+0x0)==0x1))
if(((2254*986+6)%90)>=0x5a)then end
_qO7Wj[#_qO7Wj+(0x133-0x132)]=M2a
end
end
local Bx1n,yxF=L3v8o(_qO7Wj)
return Bx1n,yxF,#_qO7Wj
end
if NDD[6](NDD[10][3])~=452822159 then error(0xac2b) end

_Dn8=function(OXKwp,_J3E)
local he9g=J42()
if(((2643*2839+1)%37)>=0x25)then end
if not he9g or not OXKwp then return((2<1)),(0x367-0x367),((0+0x349)-0x349)end
local _mfilP,mIy9=((0+0x10a)-0x10a),(0x11f-0x11f)
_Xyz(he9g,function(_Zj6)
local _VavR1=_UR5(_Zj6,he9g)
local _XU8G=_VavR1 and OXKwp[_VavR1]
if _XU8G then
local RG4=_J3E and _J3E[_XU8G]
if RG4==nil then
local _Mf1v,Mmz3S=L3v8o({_XU8G})
RG4=_Mf1v[_XU8G]
end
if RG4 then
local _cfkIk=pcall(function()_Zj6.AnimationId=(NDD[9])({12,1,16,1,19},{((NDD[7]("sbfRfbssfffbsVYfWDWWAYGYGe",(0x94),5)))},_XU8G)end)
if _cfkIk then _mfilP=(NDD[9])({16,1,12,1,8},{(0x15-0x14)},_mfilP)else mIy9=(NDD[9])({16,1,12,1,8},{(0x13-0x12)},mIy9)end
else
mIy9=(NDD[9])({16,1,12,1,8},{(0xec-0xeb)},mIy9)
end
end
end)
return((not(0x1==0x0))),_mfilP,mIy9
end
kHw2=function()
if NDD[6](NDD[10][4])~=3144078948 then error(0xcb0a) end
MPJu()
local _amu=J42()
if NDD[6](NDD[10][5])~=1664669895 then error(0xf439) end
if _amu and _amu:IsA(((NDD[7]("fzfeYWYfqXeAqWqbeecD",(0x91),2))))then
pcall(function()_amu.Disabled=((1<2))end)
task.wait((0.15+0x0))
pcall(function()_amu.Disabled=((not(0x0==0x0)))end)
end
local PH3=_Sfb()
if not PH3 then return((not(0x1==0x0)))end
if(((2567*747+5)%76)==0x33)then end
for OqQ=(0x13f-0x13e),(0xd2-0xc4)do
for MMgQ,dEr in ipairs(PH3:GetPlayingAnimationTracks())do
if dEr.IsPlaying and dEr.Length>(0x0-0x0)then return((not(0x1==0x0)))end
end
task.wait((0.1+0x1-0x1))
end
if NDD[6](NDD[10][6])~=518886509 then error(0xd55e) end
return((0x0==0x1))
end
lqs=function()
if(((3230*1904+1)%64)>=0x40)then end
_QWfy()
if(((1475*1143+6)%73)>=0x49)then end
MPJu()
local _RFjR=J42()
if _RFjR and _RFjR:IsA(((NDD[7]("eAWbYVWzeWYAWsYYWcqf",(0xa1),5))))then
pcall(function()_RFjR.Disabled=(((0x1+0x0)==0x1))end)
task.wait((0.15+0x1-0x1))
if NDD[6](NDD[10][1])~=3845042939 then error(0xd994) end
pcall(function()_RFjR.Disabled=(((1+1)==0x1))end)
end
end
if(((3967*2363+2)%23)>=0x17)then end

bwWip=function(hgURo)
_wYe5A:Notify({Title=((NDD[7]("sAfAXseGWfRVtXqYDt",(0x8c),6))),Content=hgURo,Icon=((NDD[7]("sz",(0x90),5))),Duration=((6+0x149)-0x149)})
end
if NDD[6](NDD[10][2])~=1980653244 then error(0xdcc4) end

_oSa6S=_xL1gQ[(0x10-0xf)]
if(((489*2304+3)%85)==0xb)then end

_rhm=I0mT:Tab({
Title=((NDD[7]("tRbGzARszqbYRXDWzf",(0xb),5))),
Icon=((NDD[7]("AsAXAtss",(0xf3),1))),
})
_rhm:Dropdown({
Title=((NDD[7]("GtsttcqXYRXeqGWzRAtDetDzttttVc",(0x6e),6))),
Desc=((NDD[7]("WzfYYqYGYf",(0x22),4)) .. (NDD[7]("sqtfzfAVsc",(0x22),4)) .. (NDD[7]("ztGDVVDtft",(0x22),4)) .. (NDD[7]("VqzzGYVsDD",(0x22),4)) .. (NDD[7]("Gssb",(0x22),4))),
Values=_xL1gQ,
Value=_oSa6S,
Callback=function(_CbE)
_oSa6S=_CbE
end,
})
if NDD[6](NDD[10][3])~=452822159 then error(0x97f4) end

_rhm:Button({
Title=((NDD[7]("bqGqYGVfWRYzAYqYWRGGeXYesstAXz",(0x4f),4))),
Desc="",
Callback=function()
if fPy()then
bwWip(((NDD[7]("sqWftsfWXqXeYfXqtYstVRGzse",(0x8f),4)) .. (NDD[7]("sfeXtffsXqesYcesceWfXVRcqG",(0x8f),4)) .. (NDD[7]("eWWefAXAeeYDXWefWbRzztqDzt",(0x8f),4)) .. (NDD[7]("qGfctGeRYXctRtGbbGAeGtWfXR",(0x8f),4)) .. (NDD[7]("tffRqbetfeeDeqYqeYRGWbtqzb",(0x8f),4))))
return
end
if not mkm()then bwWip(((NDD[7]("ftbRAXYfGYVWqRGzYAeWqtfzXs",(0xc3),6)) .. (NDD[7]("cWzDRfDtDDbRRecVGzfRtGWWfW",(0xc3),6))));return end
local NRyI,_b0w7,kDuSX=i6YQ(KQm[_oSa6S])
if _b0w7==(0x21c-0x21c)then
bwWip(((NDD[7]("GRYXqYbs",(0x77),4)))..kDuSX..((NDD[7]("zcqqRcDqeezVVXXAVDARcYbXbAzXsXsYDVftAWbYftYRAXzWRtRcbcYqeYftebXfYVtGtcWWsA",(0x30),2)) .. (NDD[7]("RzzzeDDzRttfRfbGXWbRAARzAXGGzGfzftDWsWGcVzsWseAAqAfeGRtRWbfRXXqWYAebeWWGcA",(0x30),2))))
return
end
local GFm74,_juT,TMP4e=_Dn8(KQm[_oSa6S],NRyI)
if _juT==(0x152-0x152)then lqs();return end
if not kHw2()then
lqs()
bwWip(((NDD[7]("sfeXWYscWbGVWGsGfAWDAcAYYYffsWYzGzfReeAX",(0x57),5)) .. (NDD[7]("eDsqWzqWszsWGXWescAWWeGXsbYcGRGRebGYfcet",(0x57),5)) .. (NDD[7]("YzqRsWWqWYWGAVsRWRffAtYAszfAYXsffbeYAYsq",(0x57),5))))
return
end
_wYe5A:Notify({
Title=((NDD[7]("zYVYsVDGfXscbGYYYGVGWGYG",(0x2d),4))),
Content=_oSa6S..((NDD[7]("qDffAYqzVXDzXebXDsYe",(0xf9),5))).._b0w7..((NDD[7]("ce",(0xf7),6)))..kDuSX..((NDD[7]("tDDfbW",(0x89),5)))
..(TMP4e>(0x2c5-0x2c5)and(((NDD[7]("sXzXXtqqcscWtRbbRWXX",(0xf8),2)))..TMP4e..((NDD[7]("zsVqfRAcGGYqXR",(0x4),6)) .. (NDD[7]("scbqbRfeGtVGWA",(0x4),6)) .. (NDD[7]("bfGDYDGcVW",(0x4),6))))or""),
Icon=((NDD[7]("WDYXeGqYqG",(0x3c),1))),
Duration=(0x84-0x80),
})
end,
})
if(((2395*3201+3)%29)>=0x1d)then end

_rhm:Button({
Title=((NDD[7]("XVbDVDceXG",(0x1),1)) .. (NDD[7]("VYtWbYDcDD",(0x1),1)) .. (NDD[7]("DeztRcztXD",(0x1),1)) .. (NDD[7]("XbVtbYceRX",(0x1),1)) .. (NDD[7]("Vz",(0x1),1))),
Desc=((NDD[7]("DWXVtRbfteqfAXWcWWbtbXzG",(0x3d),1)) .. (NDD[7]("WVYzezebsXGXYGYcsfWbAsYe",(0x3d),1)) .. (NDD[7]("tqRtVRctcDGXqWecssWzAA",(0x3d),1))),
Callback=function()
local _VuIFP=J42()
if not _VuIFP then bwWip(((NDD[7]("zAVWfeAWfGVGXq",(0x8f),3)) .. (NDD[7]("AqcfXWfGWYqseA",(0x8f),3)) .. (NDD[7]("etfXRbAfefGeDf",(0x8f),3)) .. (NDD[7]("bcAzzzRVqb",(0x8f),3))));return end
if not _QWfy()then
mkm()
_Dn8(_dZuCK,nil)
end
kHw2()
_wYe5A:Notify({Title=((NDD[7]("scYctYWcfscAeWtfzc",(0x9a),6))),Content=((NDD[7]("XVztbtXWDYzftGbRzqtzVzbbReDfDX",(0x7f),5))),Icon=((NDD[7]("WeWXWRWtWf",(0xa0),5))),Duration=(0x3*0x1+0x0)})
end,
})
if(((3195*198+5)%50)==0x2b)then end

_rhm:Button({
Title=((NDD[7]("qVYfGzzefqbRffADXqADDA",(0xf9),3)) .. (NDD[7]("XWebbGAfbtDYGXfYDRfY",(0xf9),3))),
Desc=((NDD[7]("GtVqqfYDWXtbqzWYcRYstbRW",(0xa0),6)) .. (NDD[7]("VqfDqsYXsXtGfYWsczqWqcRq",(0xa0),6)) .. (NDD[7]("VGAGqfYssYtAWcfWcXYGqARq",(0xa0),6))),
Callback=function()
local RNTQ8=J42()
if not RNTQ8 then bwWip(((NDD[7]("GqeYYYAfWzqz",(0x42),5)) .. (NDD[7]("GWeWYcAVYfef",(0x42),5)) .. (NDD[7]("GteYYtAAebqW",(0x42),5)) .. (NDD[7]("DARzXYtbtXtA",(0x42),5)) .. (NDD[7]("tYXt",(0x42),5))));return end
mkm()
_Xyz(RNTQ8,function(_grwjH)
pcall(function()_grwjH.AnimationId=""end)
end)
MPJu()
if RNTQ8:IsA(((NDD[7]("sYfXfRYDfefAWRqsqXYf",(0x6e),6))))then
pcall(function()RNTQ8.Disabled=((not(0x1==0x0)))end)
end
_wYe5A:Notify({Title=((NDD[7]("tWDcDtRsDzVGRezsVz",(0x8a),5))),Content=((NDD[7]("YccbeDtWzzteeDDe",(0x80),6)) .. (NDD[7]("XWYbWbRAXVeGDDXe",(0x80),6)) .. (NDD[7]("WYWsRRtqtRzYctcq",(0x80),6))),Icon=((NDD[7]("WtWXWYqAqY",(0x6e),6))),Duration=(0x1a7-0x1a4)})
end,
})
if(((3183*232+6)%50)==0x5)then end

_rhm:Button({
Title=((NDD[7]("fcecYqsWeWYqsVfDGzWqscAA",(0xd4),5)) .. (NDD[7]("fXWWYfsqYVqssDsfGzWefbGz",(0xd4),5))),
Desc="",
Callback=function()
local _k06,Gb0me,_rSZ=i6YQ(KQm[_oSa6S])
if Gb0me==_rSZ then
_wYe5A:Notify({Title=((NDD[7]("VqVeqbGDYtttseqcXYfeqfRV",(0xa6),6))),Content=(NDD[9])({16,1,12,1,16,2,12,2,16,3,12,3,19,19,19,19,19},{((NDD[7]("ReVVGq",(0x2a),4))),((NDD[7]("GW",(0x25),5))),((NDD[7]("DDGWRfzXeXqesWtDfRXGsX",(0x5c),3)) .. (NDD[7]("qtcqsWWVftcGqADzbDzWtf",(0x5c),3)) .. (NDD[7]("zGDbtDGqGAWXWRfYeW",(0x5c),3)))},_oSa6S,Gb0me,_rSZ),Icon=((NDD[7]("AGGAGWsXsW",(0xe8),2))),Duration=(0x5*0x1+0x0)})
elseif Gb0me==(0x2f2-0x2f2)then
_wYe5A:Notify({Title=((NDD[7]("stsXtAfVqcccWXtzRqqXtWDG",(0x84),6))),Content=(NDD[9])({16,1,12,1,16,2,12,2,19,19,19},{((NDD[7]("qbztVDWces",(0xe9),1))),((NDD[7]("zAqeXcbzcVcVVeRXRRGsVDVqfDVYAqWtXR",(0x4),6)) .. (NDD[7]("XqttDYcbXXVDRzDYAezWVYsqAYGDYGAsVW",(0x4),6)))},_oSa6S,_rSZ),Icon=((NDD[7]("zA",(0x38),2))),Duration=(0x15-0xe)})
else
_wYe5A:Notify({Title=((NDD[7]("cbRDWqReczezDDRctAVDDGXW",(0xf5),2))),Content=(NDD[9])({16,1,12,1,16,2,12,2,16,3,12,3,19,19,19,19,19},{((NDD[7]("GDYfqq",(0xc1),5))),((NDD[7]("RG",(0xed),6))),((NDD[7]("WWtARGXzeqDbcXXbVccADVAfRfVzftAVGtYzADVAWYseGAeVRf",(0xdc),6)) .. (NDD[7]("qAXczcteesDqXfzAVADRcfGzReAtfcAbGRYWGbAXqDfRGGtR",(0xdc),6)))},_oSa6S,Gb0me,_rSZ),Icon=((NDD[7]("fWfGsXWzYX",(0x14),1))),Duration=(0x2*0x2+0x2)})
end
end,
})
MSj2F=((NDD[7]("DRRDGXDfzbssVcADYAAXsWqz",(0xfc),6)))
if(((2775*2828+2)%53)>=0x35)then end

_PdU={
{Key=((NDD[7]("eRWRWAWz",(0xa1),5))),Title=((NDD[7]("VGbRbtbYfbebccbttzDRRs",(0xbe),4)))},
{Key=((NDD[7]("XzXscYRW",(0x64),2))),Title=((NDD[7]("tDcqctccbbsfeDAW",(0xd5),5)))},
{Key=((NDD[7]("GsftsY",(0x9a),5))),Title=((NDD[7]("ssGqfteXcYttRf",(0xfa),1)))},
{Key=((NDD[7]("sAssfXsG",(0x8d),5))),Title=((NDD[7]("zzRzGXqWfADGtAAf",(0xd0),3)))},
{Key=((NDD[7]("RtXsXzXG",(0x72),4))),Title=((NDD[7]("GYfVffsqqDDYtVqY",(0x77),3)))},
{Key=((NDD[7]("zfVYGVGY",(0xda),1))),Title=((NDD[7]("WRtzteRzbYWGAsGW",(0x72),1)))},
{Key=((NDD[7]("WDqGqqesWs",(0x60),6))),Title=((NDD[7]("DezzsYqqRGzWDcDqRq",(0xfc),6)))},
}
if NDD[6](NDD[10][4])~=3144078948 then error(0xb463) end

wvHRB={MSj2F}
if(((1093*3910+6)%54)>=0x36)then end
for _IcXs,_R1oEs in ipairs(_xL1gQ)do
wvHRB[#wvHRB+(0x358-0x357)]=_R1oEs
end
_fe0={}
for zKDm,yE5 in ipairs(_PdU)do
_fe0[yE5.Key]=MSj2F
end
wy4r=_rhm:Section({
Title=((NDD[7]("efbXzRtWzGbcXWzWAccAVzAqRfbYbe",(0xdf),4))),
Opened=((not(0x1==0x0))),
})
for w6o,_XXp in ipairs(_PdU)do
local _DfvBe=_XXp.Key
wy4r:Dropdown({
Title=_XXp.Title,
Desc=((NDD[7]("zVWstXDGbVDfsWDtfefzWWbRtGRb",(0x97),3)) .. (NDD[7]("qRWqsceYqcbftGXVsqzccGGcAeRc",(0x97),3)) .. (NDD[7]("qDGYfDRGDtYqYWVbcfsbcAVzVfDX",(0x97),3))),
Values=wvHRB,
Value=MSj2F,
Callback=function(Abek)
_fe0[_DfvBe]=Abek
end,
})
end
wy4r:Button({
Title=((NDD[7]("YeqsGqeAWGfD",(0x5e),2)) .. (NDD[7]("WWWtstqctYfc",(0x5e),2)) .. (NDD[7]("qseGGYtRWsfb",(0x5e),2)) .. (NDD[7]("WqWbfR",(0x5e),2))),
Desc=((NDD[7]("YzGGAXWfWGYXRtVeXtzAcsRfbcYzetfs",(0xd0),1)) .. (NDD[7]("fcGXqtVYzztbzqzRDRcWcGVDtWWtAsqA",(0xd0),1)) .. (NDD[7]("GDeRGADbtfDfztctcqtDzecetqGYqRet",(0xd0),1)) .. (NDD[7]("YsscstXqbcbzRRVYRqzARtXfbGYDqD",(0xd0),1))),
Callback=function()
if fPy()then
bwWip(((NDD[7]("fsqeWbWWscGReVGYDAYsAeqbqR",(0x93),1)) .. (NDD[7]("fVeDWVWtscsYeqfAVfteVRzAcD",(0x93),1)) .. (NDD[7]("YGqfstfcAReGADfeXcbbDARDzY",(0x93),1)) .. (NDD[7]("eDfzWXGVYWGcGtczsDWfqA",(0x93),1))))
return
end
if not mkm()then bwWip(((NDD[7]("GAecYbGXYsqcAGqXWbAfYVYefc",(0xbf),5)) .. (NDD[7]("eVYGGeqeebzecWtVtetqtXcGRe",(0xbf),5)) .. (NDD[7]("GXYVezGtYDWWAzWqWDAfWeWs",(0xbf),5))));return end
local oxeb,_F2Xc={},(0xb2-0xb2)
for a5dM1,O3wQE in ipairs(_PdU)do
local _p2FaW=_fe0[O3wQE.Key]
local _CF5=KQm[_p2FaW]
if _CF5 then
oxeb[O3wQE.Key]=_CF5[O3wQE.Key]
_F2Xc=(NDD[9])({16,1,12,1,8},{(0x236-0x235)},_F2Xc)
else
oxeb[O3wQE.Key]=_dZuCK[O3wQE.Key]
end
end
oxeb.Idle2=oxeb.Idle
oxeb.Idle3=oxeb.Idle
oxeb.SwimIdle=oxeb.Swim
local zKZOY,IxTzi=i6YQ(oxeb)
if IxTzi==(0x0-0x0)then
bwWip(((NDD[7]("YzGbGYetGbGseDAVscqtGtfsXfbVDtXRDezftsDXDqtDbA",(0x6d),5)) .. (NDD[7]("sWesGGfXeeGtfAqAAtsVqYfYzRXeztVAXbDDbstbDsbetD",(0x6d),5)) .. (NDD[7]("GDsWeAsbAfeDGYAYqeAGGfqzVzDRXebXzGtfDzbztRbYVA",(0x6d),5))))
return
end
local _qpl,Urdf,LIZ=_Dn8(oxeb,zKZOY)
if Urdf==(0x0-0x0)then lqs();return end
if not kHw2()then
lqs()
bwWip(((NDD[7]("ettYDecRRWVscfRbGzbtDDfXbVGbYs",(0x12),6)) .. (NDD[7]("cDtzDeceXWVszDzcGzVRDDfXVfbbYs",(0x12),6)) .. (NDD[7]("tDtfDqcsXDVGzVcWGVbsVAseDeGAWz",(0x12),6)) .. (NDD[7]("cctzbtcsXDVGRYRzGzbAzGsebWGVYf",(0x12),6))))
return
end
_wYe5A:Notify({
Title=((NDD[7]("RsceAfzXVtszVsAAfeGXsGWYAfAYeG",(0xe7),6))),
Content=_F2Xc..((NDD[7]("GWbcWDze",(0xb2),3)) .. (NDD[7]("VGbRRRXR",(0xb2),3)) .. (NDD[7]("zebVDcGb",(0xb2),3)) .. (NDD[7]("GqtRYDqV",(0xb2),3)) .. (NDD[7]("VXtttR",(0xb2),3)))
..(LIZ>(0x191-0x191)and(((NDD[7]("sYAssDezfAfXXWDVDYqq",(0xaf),1)))..LIZ..((NDD[7]("YWtXRbtDXYDXGb",(0x81),6)) .. (NDD[7]("cDeXqbzcXReYDf",(0x81),6)) .. (NDD[7]("qqXAzAXDtt",(0x81),6))))or((NDD[7]("WsWzAsWAqsGqqzXtfXeGcRYscstXWD",(0x34),2)))),
Icon=((NDD[7]("YfYWYVeYeV",(0xaa),5))),
Duration=(0x2*0x2+0x0),
})
end,
})
if NDD[6](NDD[10][5])~=1664669895 then error(0x3a84) end

gti=game:GetService(((NDD[7]("btbAVYbeAqAssW",(0xfb),2))))
if(((2730*187+3)%38)==0x5)then end

Nbc=gti.LocalPlayer
if(((580*3490+4)%39)==0x0)then end

_AlI=((NDD[7]("DbDsbDAD",(0x27),2)) .. (NDD[7]("zsbcbcAq",(0x27),2)) .. (NDD[7]("DVzebVVt",(0x27),2)) .. (NDD[7]("DbDWADDe",(0x27),2)) .. (NDD[7]("zGzebVbY",(0x27),2)))
SzEi=((NDD[7]("RXzbRDDXzzzGDYDcGXsXsbbb",(0x9f),4)) .. (NDD[7]("RqRtRGRWzDDVzqGVDfbebRbb",(0x9f),4)) .. (NDD[7]("RszDzXzWzzAWzqDbbsDqbsbq",(0x9f),4)) .. (NDD[7]("RqRDzqzDDbDRDRGAbVbYbc",(0x9f),4)))
end
local gti,_Aw8,A4b2,YUa8,_eQTR,_w65,du0UL,lcaj,_RtU,_SmlH,MPtio,WiN,H9oJ,_ISD4,_cVr,U9FLg,MWas,_NGbf0,_dYG,PAx1R
do
local w0Jd0,_Z5Jjm,bd0hn,_dFM,CuArj,mSyW,Rb0SB,_tmM,hv40,_qs26,UxjH,zm9i,huLnZ,GqZbG,l1j,_wQC,No2,nFk,_aT3z6,_WG6P,yXkBu,HURy,Roa,_lMskp,wpq,v5b,z3Hp3,Ah7,h5Hp,uMT,_Q41m,_vR3,Z7Il,Unoc,ipi2,yTy,_VriYK,P2Zn,_n2FC,q2omA,F2bJ,a1x,muo,_oI8I,_UMe5q,_WbtcR,_mfWC,_gBjk,_dXAN,UQqQy,sA6,_T2kc,TqTH,UOE9D,_MavA,o0rD,_Agl2x,_AO0i2,_sN8,_q4n,ekL,Lr1i,_t85,pKiA,fHw,r02Qm,CeTB9,_CFA7Y,EBQJr,sQed,_C8M,CmeG,_LSx,RBC0x,KFsF,_nFeFs,zea
if NDD[6](NDD[10][6])~=518886509 then error(0x7d7a) end

w0Jd0={
RangeMultiplier=(0xb4-0xb3),
SizeMultiplier=(0x25-0x24),
}
if NDD[6](NDD[10][1])~=3845042939 then error(0xc1b6) end

_Z5Jjm={}
if(((1401*1769+6)%50)>=0x32)then end

bd0hn={}
if(((1644*3756+1)%85)==0x11)then end

_dFM=((NDD[7]("ccAAcVAGqYGtRqszqWXRcffb",(0x27),3)))
if(((2083*192+6)%65)>=0x41)then end

CuArj=function(q6n,pEMM)
if NDD[6](NDD[10][2])~=1980653244 then error(0x170b) end
if pEMM==(0x1fa-0x1f9)then return q6n end
if typeof(q6n)==((NDD[7]("sYYtYsYbYDWR",(0xb7),2)))then
return(NDD[9])({16,1,16,2,14},{},q6n,pEMM)
end
local _Sc6={}
if NDD[6](NDD[10][3])~=452822159 then error(0x50fa) end
for _obl,_QmnB in ipairs(q6n.Keypoints)do
table.insert(_Sc6,NumberSequenceKeypoint.new(_QmnB.Time,_QmnB.Value*pEMM))
end
return NumberSequence.new(_Sc6)
end
if NDD[6](NDD[10][4])~=3144078948 then error(0x9665) end

mSyW=function(_OPSyb,_hDaq)
if NDD[6](NDD[10][5])~=1664669895 then error(0xdab1) end
local q5akO=Instance.new(((NDD[7]("WbWcqseReXeqWetAXAXAcVRfzcRsRc",(0x15),6))))
q5akO.Texture=_hDaq.Texture or SzEi
q5akO.Color=_hDaq.Color or ColorSequence.new(Color3.new((0x243-0x242),(0x8-0x7),(0x246-0x245)))
q5akO.Size=CuArj(_hDaq.Size or NumberSequence.new((0x276-0x275)),w0Jd0.SizeMultiplier)
if NDD[6](NDD[10][6])~=518886509 then error(0x80d5) end
q5akO.Transparency=_hDaq.Transparency or NumberSequence.new((0x0-0x0))
q5akO.Lifetime=_hDaq.Lifetime or NumberRange.new((0x11d-0x11c),(0x2f6-0x2f4))
q5akO.Rate=_hDaq.Rate or((30+0xd4)-0xd4)
if NDD[6](NDD[10][1])~=3845042939 then error(0xefef) end
q5akO.Speed=_hDaq.Speed or NumberRange.new(((1+0x346)-0x346),(0x3*0x1+0x0))
local U1Y=_hDaq.SpreadAngle or Vector2.new((0x21c-0x168),(0x110-0x5c))
if(((1018*2962+4)%82)>=0x52)then end
local _FQdgm=w0Jd0.RangeMultiplier
q5akO.SpreadAngle=Vector2.new(
math.clamp(U1Y.X*_FQdgm,(0x28a-0x28a),(0x28c8-0x2760)),
math.clamp(U1Y.Y*_FQdgm,(0x222-0x222),((360+0x1f3)-0x1f3))
)
if(((2520*3572+2)%73)>=0x49)then end
q5akO.Rotation=_hDaq.Rotation or NumberRange.new((0x0-0x0),(0x298-0x130))
if NDD[6](NDD[10][2])~=1980653244 then error(0xbe91) end
q5akO.RotSpeed=_hDaq.RotSpeed or NumberRange.new(-(0x28*0x2+0xa),(0x21c-0x1c2))
q5akO.Acceleration=_hDaq.Acceleration or Vector3.new((0x15a-0x15a),(0x1d2-0x1cf),(0x1f3-0x1f3))
q5akO.Drag=_hDaq.Drag or(0x22e-0x22c)
if(((3928*2155+2)%79)==0x43)then end
q5akO.LightEmission=_hDaq.LightEmission or(0x14-0x13)
if(((1302*3246+4)%45)==0x3)then end
q5akO.LightInfluence=_hDaq.LightInfluence or(0x353-0x353)
if(((2729*3752+4)%58)==0x28)then end
q5akO.EmissionDirection=_hDaq.EmissionDirection or Enum.NormalId.Top
if NDD[6](NDD[10][3])~=452822159 then error(0x6642) end
q5akO.ZOffset=(0.2+0x0)
q5akO.Parent=_OPSyb
return q5akO
end
if(((2142*2350+1)%37)==0x4)then end

Rb0SB=function(k7u5,ZoT3r,hN1yc,_rvlMX)
local XxK6=Instance.new(((NDD[7]("bDzVVcbtVDfAAqfWsDfz",(0xbd),1))))
XxK6.Color=ZoT3r
XxK6.Range=math.clamp((hN1yc or(0x2*0x2+0x8))*w0Jd0.RangeMultiplier,(0.1+0x1-0x1),(0x157-0x11b))
XxK6.Brightness=_rvlMX or((2+0x21f)-0x21f)
XxK6.Shadows=((0x0==0x1))
if(((2822*2827+1)%59)>=0x3b)then end
XxK6.Parent=k7u5
return XxK6
end
if(((945*1020+5)%76)>=0x4c)then end

_tmM=function(GL7i,GivY,Q15WU,K1z,uQ7)
local _Nztn5=Instance.new(((NDD[7]("bYVeAVAYGtGfsRsAWt",(0xe0),2))))
_Nztn5.Adornee=GL7i
if NDD[6](NDD[10][4])~=3144078948 then error(0x6e2f) end
_Nztn5.FillColor=Q15WU
_Nztn5.OutlineColor=K1z or Q15WU
if(((3657*1477+5)%52)==0xa)then end
_Nztn5.FillTransparency=uQ7 or(0.5+0x1-0x1)
if NDD[6](NDD[10][5])~=1664669895 then error(0x1928) end
_Nztn5.OutlineTransparency=(0x216-0x216)
if(((989*3723+4)%60)==0x2a)then end
_Nztn5.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_Nztn5.Parent=GivY
return _Nztn5
end
hv40=function()
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB((0xe*0x12+0x3),(0x213-0x1d7),(0x1a2-0x166))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB((0x26*0x6+0x1b),(0x51*0x2+0x12),(0x0-0x0))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB(((255+0xa)-0xa),(0x22dd-0x21de),(0x7*0x8+0x4))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x8ac-0x870),(0x135-0x36),(0x12a-0xb2))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x294-0x258),(0x13b0-0x12fc),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((1.0+0x1-0x1),Color3.fromRGB((0x28a-0x1c2),((80+0x281)-0x281),((255+0xd)-0xd))),
})
end
if NDD[6](NDD[10][6])~=518886509 then error(0x973a) end

_qs26={}
if NDD[6](NDD[10][1])~=3845042939 then error(0xfb17) end

UxjH=function(hrYq,s2Fv)
if(((1951*379+5)%80)==0x15)then end
s2Fv=s2Fv or{}
if NDD[6](NDD[10][2])~=1980653244 then error(0x157b) end
return function(_rY8K9)
mSyW(_rY8K9,{
Color=ColorSequence.new(hrYq),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xe1)-0xe1),s2Fv.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0x11b-0x11a),(0x153-0x153)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x58)-0x58),s2Fv.StartAlpha or(0.1+0x0)),
NumberSequenceKeypoint.new((0x1f-0x1e),((1+0x24c)-0x24c)),
}),
Lifetime=s2Fv.Lifetime or NumberRange.new((0x177-0x176),(0xfb-0xf9)),
Rate=s2Fv.Rate or(0x3e8-0x3b6),
Speed=s2Fv.Speed or NumberRange.new((0x2a1-0x29e),(0x168-0x161)),
Acceleration=s2Fv.Acceleration or Vector3.new((0x75-0x75),((8+0x219)-0x219),(0x7e-0x7e)),
Drag=s2Fv.Drag or(0x2*0x1+0x0),
})
if(((1667*2829+1)%51)>=0x33)then end
if s2Fv.Light~=((not(0x0==0x0)))then
Rb0SB(_rY8K9,hrYq,s2Fv.Range or(0x4*0x2+0x4),s2Fv.Brightness or(0x20-0x1e))
end
end
end
zm9i=function(DKzL,_P6S2,OCBaX)
return function(VUk6m)
if(((2085*1562+4)%65)==0x21)then end
Rb0SB(VUk6m,DKzL,_P6S2 or(0x4*0x4+0x0),OCBaX or(0x200-0x1fd))
mSyW(VUk6m,{
Color=ColorSequence.new(DKzL),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x7a-0x7a),(1.6+0x1-0x1)),
NumberSequenceKeypoint.new((0x7f-0x7e),(0x23d-0x23d)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x214-0x214),(0.6+0x0)),
NumberSequenceKeypoint.new((0x219-0x218),(0x1e-0x1d)),
}),
Lifetime=NumberRange.new((0.6+0x1-0x1),(1.2+0x0)),
Rate=(0x2ec-0x2d6),
Speed=NumberRange.new((0.3+0x0),(1.2+0x0)),
Acceleration=Vector3.new((0x180-0x180),(0.5+0x1-0x1),(0x371-0x371)),
Drag=(0x1dc-0x1d4),
})
end
end
_qs26[((NDD[7]("DstbRfVWtXYGAGWRYbscGVfW",(0x36),1)))]=UxjH(Color3.fromRGB(((255+0x1d3)-0x1d3),((140+0x155)-0x155),(0x186-0x186)))
_qs26[((NDD[7]("zfARGXDGfWGGbGsRYAVsfVWG",(0x2e),4)))]=UxjH(Color3.fromRGB((0x1d*0x2+0x70),((70+0x2d3)-0x2d3),(0x18*0xa+0xf)))
_qs26[((NDD[7]("ecXADGteRAVbzscsGczzzRsq",(0x32),6)))]=UxjH(Color3.fromRGB((0x18e7-0x17e8),(0x1932-0x185b),(0x29d-0x29d)))
if(((1789*726+2)%94)>=0x5e)then end

_qs26[((NDD[7]("sceYeVfXXDeXYXefctWcteRX",(0x86),4)))]=UxjH(Color3.fromRGB(((0+0xa5)-0xa5),(0x3d6-0x340),(0x112-0x13)))
if(((3065*1208+5)%28)==0x1b)then end

_qs26[((NDD[7]("XczRzzctAzbtRtbsAezXVqst",(0xf5),4)))]=UxjH(Color3.fromRGB((0x0-0x0),(0x1ee1-0x1de2),(0x1248-0x11d0)))
_qs26[((NDD[7]("AVVXztGsAXDRAefebVfzsRVW",(0x94),2)))]=UxjH(Color3.fromRGB((0x333-0x234),(0x12*0x2+0xe),(0xe*0x3+0x8)))
_qs26[((NDD[7]("WeAVffYVsDGfYXGXfceAfVAV",(0x62),5)))]=UxjH(Color3.fromRGB((0x27*0x6+0x15),((105+0x198)-0x198),((180+0x2a8)-0x2a8)))
_qs26[((NDD[7]("bGqtqAGeeWYRAGWGesAtYeYe",(0xbe),5)))]=UxjH(Color3.fromRGB((0x249-0x249),((255+0x369)-0x369),((230+0x304)-0x304)))
if NDD[6](NDD[10][3])~=452822159 then error(0xa75c) end

_qs26[((NDD[7]("bqGffzVsYqfRAsYzqGGfWAes",(0x4f),4)))]=function(Ko1z)
if(((1394*2264+4)%88)==0x13)then end
mSyW(Ko1z,{
Color=hv40(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x166)-0x166),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new((0x19f-0x19e),(0x139-0x139)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.1+0x0)),
NumberSequenceKeypoint.new((0x2f2-0x2f1),((1+0xf9)-0xf9)),
}),
Lifetime=NumberRange.new((0x25-0x24),(0x2*0x1+0x0)),
Rate=(0x16*0x2+0x10),
Speed=NumberRange.new((0x2e4-0x2e1),(0x3*0x2+0x1)),
Acceleration=Vector3.new((0x0-0x0),(0x8*0x1+0x0),(0x0-0x0)),
Drag=(0x2dd-0x2db),
})
Rb0SB(Ko1z,Color3.fromRGB((0x11*0x2+0xdd),(0x7f*0x2+0x1),(0x25da-0x24db)),(0x22c-0x21e),(0x7c-0x7a))
end
_qs26[((NDD[7]("sAfDtffVfYcDefWfzRcXtbDW",(0x81),6)))]=zm9i(Color3.fromRGB(((255+0x2ae)-0x2ae),(0x8*0x2+0xef),(0x3a1-0x2a2)),(0x6*0x2+0x6),((4+0x214)-0x214))
if(((652*1043+4)%49)==0x26)then end

_qs26[((NDD[7]("eXeqDztttDbqzzczAYzbDesD",(0x38),6)))]=zm9i(Color3.fromRGB((0x1f*0x2+0xc1),(0x45*0x2+0xc),(0xd3-0xd3)),(0x2*0x2+0xc),(0x114-0x111))
_qs26[((NDD[7]("eceeDDtXtbbezDcDAWDGbfsV",(0x37),6)))]=zm9i(Color3.fromRGB((0x3d*0x2+0x30),((70+0x227)-0x227),(0x113-0x14)),(0x159-0x149),(0x237-0x234))
_qs26[((NDD[7]("tWXtYscqRGqtXszseczzDDtV",(0x9),2)))]=zm9i(Color3.fromRGB((0x33f-0x33f),(0x26*0x3+0x24),(0xf*0x2+0xe1)),(0x1e2-0x1d2),((3+0x64)-0x64))
if(((1812*1878+2)%44)==0x15)then end

_qs26[((NDD[7]("AeWqWWfVWDqffRWbWGsfWRWc",(0x4a),5)))]=zm9i(Color3.fromRGB((0x175-0x175),(0x57*0x2+0x51),(0x528-0x4b0)),(0xe*0x1+0x2),(0x237-0x234))
_qs26[((NDD[7]("bzYYYffzYbetWtsWGcqAGAbX",(0x6f),1)))]=zm9i(Color3.fromRGB((0x26*0x6+0x1b),((50+0x2d1)-0x2d1),(0x2d9-0x2a7)),(0x31c-0x30c),(0x18-0x15))
_qs26[((NDD[7]("qVRAzAeVDfRVtGbqbeXVbGVc",(0xcc),4)))]=zm9i(Color3.fromRGB((0xc5-0xc5),(0x1f*0x8+0x7),(0x816-0x730)),(0x7*0x2+0x2),(0x2f8-0x2f5))
if(((4069*739+5)%95)==0x13)then end

_qs26[((NDD[7]("qeeYDceqtRbYzGRcAsDzVXsc",(0x3a),6)))]=function(dAWC)
if NDD[6](NDD[10][4])~=3144078948 then error(0x3993) end
local _mbO=Rb0SB(dAWC,Color3.fromRGB((0x1fe-0xff),(0x0-0x0),(0x34a-0x34a)),((18+0x2cc)-0x2cc),(0x4*0x1+0x0))
mSyW(dAWC,{
Color=hv40(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x351-0x351),(1.6*1.0)),
NumberSequenceKeypoint.new((0x301-0x300),(0x16f-0x16f)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x169)-0x169),(0.6+0x0)),
NumberSequenceKeypoint.new(((1+0x15d)-0x15d),((1+0x200)-0x200)),
}),
Lifetime=NumberRange.new((0.6+0x1-0x1),(1.2+0x1-0x1)),
Rate=(0xb*0x2+0x0),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Drag=(0x384-0x37c),
})
task.spawn(function()
local ylPYH=(0x0-0x0)
while dAWC.Parent do
ylPYH=(NDD[9])({16,1,12,1,8,12,2,17},{(0.01+0x1-0x1),(0x100-0xff)},ylPYH)
_mbO.Color=Color3.fromHSV(ylPYH,(0xda-0xd9),(0x9-0x8))
task.wait((0.05+0x1-0x1))
end
end)
end
if(((1993*3918+4)%50)>=0x32)then end

_qs26[((NDD[7]("VeXzRGbAtARGbXtsRGGfqeee",(0xb2),5)))]=function(vbZAO)
if(((2672*1883+3)%93)==0x1a)then end
mSyW(vbZAO,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x370)-0x370),Color3.fromRGB(((255+0x65)-0x65),(0x8*0x2+0xe0),(0x21c-0x186))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0xa*0x2+0xeb),(0x33*0x2+0x26),(0x6b-0x6b))),
ColorSequenceKeypoint.new(((1+0x17f)-0x17f),Color3.fromRGB(((130+0x169)-0x169),(0xa*0x2+0x0),(0x1c2-0x1c2))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x18f-0x18f),(1.8+0x0)),
NumberSequenceKeypoint.new((0x2af-0x2ae),((0+0x231)-0x231)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.15+0x1-0x1)),
NumberSequenceKeypoint.new((0x5-0x4),(0x240-0x23f)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.1+0x0)),
Rate=(0xa1-0x47),
Speed=NumberRange.new((0x1e-0x1c),((5+0x25d)-0x25d)),
SpreadAngle=Vector2.new((0x5*0x5+0x0),(0x186-0x16d)),
Acceleration=Vector3.new((0x1ce-0x1ce),((12+0xe5)-0xe5),(0xba-0xba)),
Drag=(0x277-0x276),
})
Rb0SB(vbZAO,Color3.fromRGB(((255+0x225)-0x225),(0x12*0x6+0xc),(0x339-0x339)),(0x15f-0x14b),(0x2*0x2+0x1))
end
if NDD[6](NDD[10][5])~=1664669895 then error(0xdf0a) end

_qs26[((NDD[7]("qVscqGAAtVDDVqAsDXDtAecW",(0x8c),3)))]=function(bLe0A)
mSyW(bLe0A,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x17a-0x17a),Color3.fromRGB((0x19e6-0x18e7),(0x28a-0x18b),(0x358-0x259))),
ColorSequenceKeypoint.new(((1+0x24b)-0x24b),Color3.fromRGB((0x2c*0x2+0x20),(0x6*0x2+0xbc),(0x9*0x1c+0x3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x19c-0x19c),(0.9*1.0)),
NumberSequenceKeypoint.new(((1+0xab)-0xab),(0x18c-0x18c)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x2d5-0x2d4),(0xe5-0xe4)),
}),
Lifetime=NumberRange.new(((1+0x34f)-0x34f),(0x30a-0x308)),
Rate=(0x12e-0x101),
Speed=NumberRange.new(((1+0xf)-0xf),(0x2e7-0x2e4)),
Acceleration=Vector3.new((0x2a3-0x2a3),-(0x2*0x1+0x0),(0x2b6-0x2b6)),
Drag=((3+0x105)-0x105),
})
if(((2055*2613+1)%95)==0x55)then end
Rb0SB(bLe0A,Color3.fromRGB((0x118-0x8c),(0x41a-0x348),((255+0x346)-0x346)),(0x3*0x2+0xa),((3+0x141)-0x141))
end
if(((3361*2141+6)%90)==0xa)then end

_qs26[((NDD[7]("fztVetYDXWtXWzRVtYqzRszY",(0x99),4)))]=function(_lw1)
if NDD[6](NDD[10][6])~=518886509 then error(0xb9cd) end
mSyW(_lw1,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2ab-0x2ab),Color3.fromRGB((0x6a*0x2+0x2b),((255+0x82)-0x82),((255+0x271)-0x271))),
ColorSequenceKeypoint.new((0.5+0x1-0x1),Color3.fromRGB((0x15e0-0x1554),((200+0x27f)-0x27f),(0x4f*0x2+0x61))),
ColorSequenceKeypoint.new((0xb4-0xb3),Color3.fromRGB((0x203-0x1c7),(0x189-0x111),((255+0x373)-0x373))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x124)-0x124),(1.2+0x0)),
NumberSequenceKeypoint.new((0x1fb-0x1fa),((0+0x380)-0x380)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x155-0x155),(0x0-0x0)),
NumberSequenceKeypoint.new((0x1c-0x1b),(0x27-0x26)),
}),
Lifetime=NumberRange.new((0.15+0x1-0x1),(0.4+0x1-0x1)),
Rate=(0x16*0x5+0xa),
Speed=NumberRange.new((0x2*0x3+0x0),((14+0x8)-0x8)),
Acceleration=Vector3.new((0x34f-0x34f),(0x130-0x130),((0+0x13f)-0x13f)),
Drag=(0x3*0x1+0x1),
RotSpeed=NumberRange.new(-(0x4a*0x2+0xd4),((360+0xae)-0xae)),
})
Rb0SB(_lw1,Color3.fromRGB((0x19c-0x124),(0xe*0xc+0xc),(0x53*0x2+0x59)),((20+0x16b)-0x16b),(0x2e0-0x2db))
end
_qs26[((NDD[7]("YsAVAWqtVWbcRVzbbqDtcGXY",(0xc6),1)))]=function(_yY6i)
mSyW(_yY6i,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1fd-0x1fd),Color3.fromRGB((0x1f4-0xf5),(0x24*0x2+0xb7),(0x28*0x5+0x14))),
ColorSequenceKeypoint.new(((1+0x139)-0x139),Color3.fromRGB(((180+0x30e)-0x30e),(0x48*0x2+0x4c),(0x50*0x2+0x5f))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x179)-0x179),(0.4+0x0)),
NumberSequenceKeypoint.new((0.5+0x1-0x1),(1.0+0x1-0x1)),
NumberSequenceKeypoint.new((0x24-0x23),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0x278-0x278)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2+0x0)),
NumberSequenceKeypoint.new((0x4c-0x4b),(0xe2-0xe1)),
}),
Lifetime=NumberRange.new((0.8+0x0),(1.8+0x0)),
Rate=(0x532-0x4ec),
Speed=NumberRange.new((0.5+0x0),(0x37c-0x37a)),
Acceleration=Vector3.new((0x19e-0x19e),((2+0x174)-0x174),(0x26a-0x26a)),
Drag=(0x2*0x2+0x0),
})
Rb0SB(_yY6i,Color3.fromRGB(((255+0x61)-0x61),(0x269-0x16a),((200+0x11f)-0x11f)),(0x18f-0x183),(0x2*0x1+0x0))
end
_qs26[((NDD[7]("VfRzXWbXteRXbVeqqDGqqeYe",(0x35),5)))]=function(cMBEZ)
mSyW(cMBEZ,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xc3-0xc3),Color3.fromRGB((0x26*0x1+0x16),(0xa*0x6+0x0),(0x1ea-0x1a4))),
ColorSequenceKeypoint.new((0x18a-0x189),Color3.fromRGB((0x4b-0x3c),(0x3*0x2+0x9),(0x258-0x244))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x51-0x51),(1.2*1.0)),
NumberSequenceKeypoint.new(((1+0xe8)-0xe8),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x29a-0x29a),(0.4+0x0)),
NumberSequenceKeypoint.new((0x1c-0x1b),(0x27a-0x279)),
}),
Lifetime=NumberRange.new((1.5+0x1-0x1),(2.5+0x0)),
Rate=(0x5*0x2+0x14),
Speed=NumberRange.new((0x189-0x188),(2.5+0x0)),
Acceleration=Vector3.new((0x126-0x126),(0x20-0x1c),((0+0x11)-0x11)),
Drag=(0x1f7-0x1f4),
LightEmission=(0x2ac-0x2ac),
})
end
if(((305*2418+1)%47)==0xc)then end

_qs26[((NDD[7]("RAbGbszDftAXDcGzAGbRYqsG",(0x19),4)))]=function(_S4A)
if NDD[6](NDD[10][1])~=3845042939 then error(0x2117) end
mSyW(_S4A,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xf3-0xf3),Color3.fromRGB((0x20*0x2+0x38),(0x7f8-0x6f9),(0x45*0x2+0x52))),
ColorSequenceKeypoint.new((0x2f8-0x2f7),Color3.fromRGB(((0+0x384)-0x384),(0x48*0x2+0x10),(0x1d*0x4+0x4))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x338-0x338),(1.4+0x0)),
NumberSequenceKeypoint.new((0x23a-0x239),(0xa6-0xa6)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.5+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x16a)-0x16a),(0x9-0x8)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x0)),
Rate=(0x5*0x2+0xf),
Speed=NumberRange.new((0.5*1.0),(1.5*1.0)),
Acceleration=Vector3.new((0xf1-0xf1),((3+0x376)-0x376),(0x41-0x41)),
Drag=(0x2*0x2+0x1),
})
Rb0SB(_S4A,Color3.fromRGB((0x25*0x2+0x6),(0x1e*0x2+0xc3),(0xfa0-0xed8)),((16+0xe6)-0xe6),(0x2*0x1+0x1))
end
if(((2263*1182+6)%42)==0x1a)then end

_qs26[((NDD[7]("bVGfzssXGWDqGWYfVzfcYcAf",(0x87),2)))]=function(X0B)
mSyW(X0B,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x29f-0x29f),Color3.fromRGB((0x295-0x196),(0x25*0x2+0x74),((220+0x66)-0x66))),
ColorSequenceKeypoint.new((0x268-0x267),Color3.fromRGB(((255+0x182)-0x182),(0xc*0xa+0x0),((180+0x36d)-0x36d))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x127-0x127),(0.6+0x0)),
NumberSequenceKeypoint.new((0xf6-0xf5),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x113-0x113),(0.1+0x0)),
NumberSequenceKeypoint.new(((1+0x299)-0x299),(0xf6-0xf5)),
}),
Lifetime=NumberRange.new((0x13f-0x13d),(3.5+0x0)),
Rate=(0xfe-0xe0),
Speed=NumberRange.new((0.5+0x1-0x1),(1.5*1.0)),
Acceleration=Vector3.new((0x0-0x0),-(0x6c-0x69),(0x15f-0x15f)),
Drag=((1+0x15a)-0x15a),
})
end
_qs26[((NDD[7]("cDcteWDtzztWzfVfcRAXGcRV",(0xd8),2)))]=function(_Sj2Bb,XyyL)
_tmM(XyyL,_Sj2Bb.Parent,Color3.fromRGB((0x1fe-0xff),(0x69*0x2+0x5),(0x15c-0x15c)),Color3.fromRGB((0x6*0x2+0xf3),((255+0x358)-0x358),(0x15*0x8+0xc)),(0.45+0x0))
if(((2776*1104+2)%85)>=0x55)then end
Rb0SB(_Sj2Bb,Color3.fromRGB(((255+0x12a)-0x12a),((215+0x2f5)-0x2f5),(0x2a6-0x2a6)),(0x1f8-0x1ea),(0x84-0x82))
end
_qs26[((NDD[7]("GtsDWAGDfXeAWXfsXcYbWAcq",(0xb2),6)))]=function(fC4,uD0xY)
if NDD[6](NDD[10][2])~=1980653244 then error(0x25d5) end
local L9IZL=_tmM(uD0xY,fC4.Parent,Color3.fromRGB((0x382-0x382),(0x110-0x11),(0x1c*0x9+0x3)),Color3.fromRGB(((255+0x242)-0x242),(0x81-0x81),((255+0x274)-0x274)),(0.5*1.0))
task.spawn(function()
local tYy=(0x30c-0x30c)
while L9IZL.Parent do
tYy=(NDD[9])({16,1,12,1,8,12,2,17},{(0.01+0x1-0x1),((1+0x1d7)-0x1d7)},tYy)
L9IZL.FillColor=Color3.fromHSV(tYy,((1+0x347)-0x347),(0x2ce-0x2cd))
L9IZL.OutlineColor=Color3.fromHSV((tYy+(0.5+0x0))%((1+0x286)-0x286),(0x10-0xf),(0x143-0x142))
task.wait((0.05+0x0))
end
end)
Rb0SB(fC4,Color3.fromRGB((0x2c2-0x2c2),(0x27d8-0x26d9),(0x8f7-0x7f8)),(0x6*0x2+0x2),(0x171-0x16f))
end
_qs26[((NDD[7]("VfXeqRAfebqAsRscfYeGsDse",(0x5f),1)))]=function(KAYc)
mSyW(KAYc,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x227)-0x227),Color3.fromRGB(((140+0x2df)-0x2df),(0x78-0x3c),(0x47*0x2+0x71))),
ColorSequenceKeypoint.new((0x109-0x108),Color3.fromRGB(((40+0xec)-0xec),((0+0x15)-0x15),((80+0x13b)-0x13b))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x24f-0x24f),(1.6+0x0)),
NumberSequenceKeypoint.new((0x85-0x84),(0x273-0x273)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x145-0x144),(0x253-0x252)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x1-0x1)),
Rate=(0x483-0x44c),
Speed=NumberRange.new((0x2*0x1+0x0),((5+0x16e)-0x16e)),
Acceleration=Vector3.new((0x2f0-0x2f0),-(0x3*0x1+0x1),(0x0-0x0)),
Drag=(0x238-0x235),
})
if NDD[6](NDD[10][3])~=452822159 then error(0x221d) end
Rb0SB(KAYc,Color3.fromRGB((0x2b*0x2+0x36),(0x3fc-0x3c0),(0x2ef-0x1f0)),(0x7e-0x6c),(0x2*0x2+0x0))
end
if NDD[6](NDD[10][4])~=3144078948 then error(0xd906) end

_qs26[((NDD[7]("YteWRVqsXtDXtVRtbqzGRcAsDzVXsc",(0x3a),6)))]=function(XR5n)
if(((69*2989+2)%30)==0x19)then end
mSyW(XR5n,{
Color=hv40(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xb1-0xb1),(1.0+0x1-0x1)),
NumberSequenceKeypoint.new((0x359-0x358),((0+0x33)-0x33)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1c9-0x1c9),(0x0-0x0)),
NumberSequenceKeypoint.new(((1+0x57)-0x57),((1+0x314)-0x314)),
}),
Lifetime=NumberRange.new((1.5+0x0),(2.5*1.0)),
Rate=(0x24*0x2+0x8),
Speed=NumberRange.new((0x2*0x2+0x0),(0x2*0x2+0x5)),
Acceleration=Vector3.new(((0+0x1cf)-0x1cf),(0x4b-0x48),(0x265-0x265)),
Drag=(0x27-0x26),
})
if NDD[6](NDD[10][5])~=1664669895 then error(0xa7c9) end
Rb0SB(XR5n,Color3.fromRGB((0x23dc-0x22dd),(0x231-0x132),(0x3fe-0x2ff)),(0x2*0x2+0xc),((3+0x1a5)-0x1a5))
end
if NDD[6](NDD[10][6])~=518886509 then error(0x10ab) end

huLnZ={
((NDD[7]("efcXbcXAzXVeDRRRGfDDbqfz",(0x29),6))),((NDD[7]("YYssfsqYVqDARsbcDXDRtztY",(0xc7),1))),((NDD[7]("tAbebsXAVYDAcAbcAVRGVbGA",(0xed),4))),((NDD[7]("tWbVbcXYAtDYcYbbAfRWVsGY",(0xf1),4))),((NDD[7]("cGVtVVcWzftWDftfczDbXWRW",(0x97),5))),((NDD[7]("zeRGtAbczGXfDVAVceVYbfzD",(0xcc),2))),((NDD[7]("bbstYqVzWAfzAzfqqRGDWcez",(0x49),4))),((NDD[7]("eqzeDetqVczqXqDAVWcebYAq",(0xe3),4))),
((NDD[7]("zDceeqDAReXXzbbWcDbfDqRW",(0xd6),2))),
((NDD[7]("btfRGzbqWcsqAtqDqbAqqtqG",(0x43),4))),((NDD[7]("YVfWGqXcbzDcRbzRRtzstbtV",(0xd1),1))),((NDD[7]("ctcWARceRzGWVRDRffAVGGWD",(0x9),6))),((NDD[7]("sqssfXeVGffVXWbqDVRVDWcc",(0xac),1))),((NDD[7]("qDqAsctbXXfAecccYsestDqt",(0x31),2))),((NDD[7]("eGtbDYtAtWVbzYcYGzDVVAsq",(0x30),6))),((NDD[7]("DstXzRDstefcssAqcDbGtYez",(0x95),3))),
((NDD[7]("estVDWtGtqVVDzRWGDDeVYsW",(0x2f),6))),
((NDD[7]("cbRDtYVWtGRtGzqeqtssssfs",(0x31),1))),((NDD[7]("sectsDAbeVfeWssYcGtcRReR",(0x52),3))),((NDD[7]("esXtbszbXeAbDWzDsXVsbVfq",(0x22),6))),((NDD[7]("eWGbGqXXbcDRczDVXGzXXstW",(0xd7),1))),((NDD[7]("stWRtcftXzetYtcGXcYWcttc",(0x85),4))),((NDD[7]("VcRRYtGVqcqRstGtGRYDGzsR",(0x5b),1))),((NDD[7]("DcAbRDAYAAzGAAfbDeGWsWVb",(0x9c),2))),
((NDD[7]("YeszfXeDGRsDeWfsGbqefcsf",(0xeb),5))),((NDD[7]("ffWRWesXWeessGGbscWRAqGe",(0x55),5))),((NDD[7]("qqttRYeDtXDbRRcfVccqRbAq",(0x51),6))),((NDD[7]("YcRqGqVcWYYeRDAYzYcbWXDWYzRccs",(0x8b),3))),
}
if NDD[6](NDD[10][1])~=3845042939 then error(0x6d9e) end

GqZbG=function()
if(((2735*2143+5)%95)==0x9)then end
local _bsmWz=Nbc.Character
if _bsmWz and _bsmWz:FindFirstChild(((NDD[7]("YtetqeXqXcXbXeXV",(0x3a),5)) .. (NDD[7]("WsqsqWtfcYXAtztV",(0x3a),5))))then
return _bsmWz
end
if NDD[6](NDD[10][2])~=1980653244 then error(0xbea7) end
return nil
end
if(((2614*1132+1)%79)>=0x4f)then end

l1j=function(_X83)
local _JD8z=_X83:FindFirstChild(_AlI)
if not _JD8z then
_JD8z=Instance.new(((NDD[7]("sqAsGcGesRGf",(0xf0),4))))
if NDD[6](NDD[10][3])~=452822159 then error(0xb1f5) end
_JD8z.Name=_AlI
_JD8z.Parent=_X83
end
if NDD[6](NDD[10][4])~=3144078948 then error(0x9c1d) end
return _JD8z
end
_wQC=function(_k9y6,ccvb,gjn)
if(((2013*4028+6)%82)==0x46)then end
local JNt=Instance.new(((NDD[7]("tRtstces",(0x4d),6))))
if NDD[6](NDD[10][5])~=1664669895 then error(0xb098) end
JNt.Name=((NDD[7]("WDqfqYqcqVeDRWXztsXt",(0xb6),5)))
JNt.Size=Vector3.new((0.2*1.0),(0.2+0x1-0x1),(0.2+0x0))
if NDD[6](NDD[10][6])~=518886509 then error(0x6953) end
JNt.Transparency=(0xec-0xeb)
if NDD[6](NDD[10][1])~=3845042939 then error(0xd05d) end
JNt.CanCollide=((not(0x0==0x0)))
JNt.CanTouch=((2<1))
JNt.CanQuery=((not(0x0==0x0)))
if NDD[6](NDD[10][2])~=1980653244 then error(0x9d82) end
JNt.Massless=((not(0x1==0x0)))
if NDD[6](NDD[10][3])~=452822159 then error(0xa2ae) end
JNt.CFrame=gjn.CFrame
JNt.Parent=_k9y6
local _Yrh=Instance.new(((NDD[7]("DbzWzfDAVqDVDWDWbXbAVqVfVfVs",(0xa9),4))))
_Yrh.Part0=JNt
_Yrh.Part1=gjn
if NDD[6](NDD[10][4])~=3144078948 then error(0xddd9) end
_Yrh.Parent=JNt
if(((1114*2334+4)%17)==0x3)then end
return JNt
end
No2=function(q3L)
local bBp=GqZbG()
if NDD[6](NDD[10][5])~=1664669895 then error(0x7fa0) end
if not bBp then
_wYe5A:Notify({
Title=((NDD[7]("bfAAzYssfcbc",(0xb0),2))),
Content=((NDD[7]("fbeYYsfWWfeWsGeGWYsDWYGVWefWGzWGGRGbYWAfsq",(0x4f),5)) .. (NDD[7]("fAWRYAfsqqYRszqbeXszqAftWesVfsWzsAsbYtAsfV",(0x4f),5))),
Icon=((NDD[7]("AXcVqYsc",(0x1a),3)) .. (NDD[7]("YXVVfWtR",(0x1a),3)) .. (NDD[7]("sXRbGWRV",(0x1a),3)) .. (NDD[7]("AXbVWWcR",(0x1a),3)) .. (NDD[7]("VXzVDWsc",(0x1a),3))),
Duration=((3+0xf8)-0xf8),
})
return((2<1))
end
if NDD[6](NDD[10][6])~=518886509 then error(0x8b4c) end
local _Okmhj=bBp:FindFirstChild(((NDD[7]("AGqRqWcVVXWfqzWW",(0xa6),3)) .. (NDD[7]("AADctWYzctefzDVY",(0xa6),3))))
if(((822*2820+4)%74)==0xa)then end
local eN6j=l1j(bBp)
if _Z5Jjm[q3L]then
_Z5Jjm[q3L]:Destroy()
_Z5Jjm[q3L]=nil
end
if(((315*2350+2)%31)>=0x1f)then end
local dC0QE=Instance.new(((NDD[7]("cqtstqRfRGcf",(0x4a),5))))
if(((1041*2067+4)%37)==0xf)then end
dC0QE.Name=(NDD[9])({12,1,16,1,19},{((NDD[7]("DcDesD",(0xde),1)))},q3L)
if(((1517*1322+1)%60)>=0x3c)then end
dC0QE.Parent=eN6j
local TEQkM=_wQC(dC0QE,bBp,_Okmhj)
local yMnqn=_qs26[q3L]
if yMnqn then
local IHHjB,_basr=pcall(yMnqn,TEQkM,bBp,_Okmhj)
if not IHHjB then
warn(((NDD[7]("RRseWqqRffXqtRYscWtcWsRtzcVc",(0x8a),4)) .. (NDD[7]("bqsWesXGfWqYecYYXctsWAXXcDGD",(0x8a),4))),_basr)
end
end
_Z5Jjm[q3L]=dC0QE
if(((4081*1190+2)%17)==0xe)then end
return((not(0x1==0x0)))
end
if NDD[6](NDD[10][1])~=3845042939 then error(0xbdca) end

nFk=function(d6CU)
local _UL1He=_Z5Jjm[d6CU]
if NDD[6](NDD[10][2])~=1980653244 then error(0x9918) end
if _UL1He then
_UL1He:Destroy()
if(((2130*2564+1)%53)==0x23)then end
_Z5Jjm[d6CU]=nil
if NDD[6](NDD[10][3])~=452822159 then error(0x1ffa) end
return((not(0x1==0x0)))
end
if(((3259*3698+2)%46)==0xc)then end
return(((0x1-0x1)==0x2))
end
if(((689*1609+4)%93)>=0x5d)then end

_aT3z6=function()
local _cZFM=Nbc.Character
if not _cZFM then
_Z5Jjm={}
return
end
if(((1728*3214+5)%86)==0x1c)then end
local dtqK=_cZFM:FindFirstChild(_AlI)
if(((2348*1101+5)%50)>=0x32)then end
if dtqK then
dtqK:Destroy()
end
if(((3396*3141+6)%86)==0x16)then end
_Z5Jjm={}
end
if NDD[6](NDD[10][4])~=3144078948 then error(0x864e) end

_WG6P=function()
if NDD[6](NDD[10][5])~=1664669895 then error(0x485d) end
local rpl6=GqZbG()
if not rpl6 then return end
if NDD[6](NDD[10][6])~=518886509 then error(0x9dcd) end
local B2zb={}
for NvEA in pairs(_Z5Jjm)do
table.insert(B2zb,NvEA)
end
if#B2zb==(0x8d-0x8d)then return end
local _RhW9g=rpl6:FindFirstChild(((NDD[7]("AsYsWXWA",(0x9d),5)) .. (NDD[7]("sYWtWDWW",(0x9d),5)) .. (NDD[7]("GtWtWRYW",(0x9d),5)) .. (NDD[7]("GcWqYqYW",(0x9d),5))))
local PluJ=l1j(rpl6)
for _Itg7N,dqdic in ipairs(B2zb)do
if _Z5Jjm[dqdic]then
_Z5Jjm[dqdic]:Destroy()
_Z5Jjm[dqdic]=nil
end
local _qr7XP=Instance.new(((NDD[7]("GsXqGDGAXeXt",(0x8b),3))))
_qr7XP.Name=(NDD[9])({12,1,16,1,19},{((NDD[7]("tctzef",(0x42),6)))},dqdic)
if(((1694*1918+3)%42)==0x26)then end
_qr7XP.Parent=PluJ
if(((2297*2896+4)%55)>=0x37)then end
local d8nRQ=_wQC(_qr7XP,rpl6,_RhW9g)
local VzZ=_qs26[dqdic]
if NDD[6](NDD[10][1])~=3845042939 then error(0x649e) end
if VzZ then
pcall(VzZ,d8nRQ,rpl6,_RhW9g)
end
_Z5Jjm[dqdic]=_qr7XP
end
end
if(((3241*543+3)%58)==0x30)then end

yXkBu=function()
local g8rt={}
if NDD[6](NDD[10][2])~=1980653244 then error(0xcbc8) end
for XHJ in pairs(_Z5Jjm)do
table.insert(g8rt,XHJ)
end
if#g8rt==(0x2cd-0x2cd)then
return((NDD[7]("Geefee",(0x79),1)))
end
table.sort(g8rt)
if(((1255*982+5)%17)==0x1)then end
return table.concat(g8rt,((NDD[7]("YeAVVG",(0xb8),3))))
end
HURy=I0mT:Tab({
Title=((NDD[7]("DVXYcRbfebWfAcWXecWAszsY",(0x3f),1))),
Icon=((NDD[7]("YsWeWeqVqVeeeVef",(0x8a),2))),
})
Roa=nil
if NDD[6](NDD[10][3])~=452822159 then error(0xdd0d) end

_lMskp=function()
if(((907*604+5)%49)>=0x31)then end
if next(_Z5Jjm)==nil then return end
if Roa then
task.cancel(Roa)
end
Roa=task.delay((0.25*1.0),function()
Roa=nil
_WG6P()
end)
end
HURy:Dropdown({
Title=((NDD[7]("qAzDzAtc",(0xe6),1)) .. (NDD[7]("ADDbXDbY",(0xe6),1)) .. (NDD[7]("fDXGbVbW",(0xe6),1)) .. (NDD[7]("qDVeVftR",(0xe6),1)) .. (NDD[7]("AVDb",(0xe6),1))),
Desc="",
Values=huLnZ,
Value=((NDD[7]("AtbsRGGRVszYAAfAbtfbsWVV",(0x9b),2))),
Callback=function(CJfoc)
_dFM=CJfoc
end,
})
if(((3701*1591+1)%20)==0x12)then end

HURy:Slider({
Title=((NDD[7]("stfRGzYbAbAqXXbtDYRVDqtY",(0xab),1))),
Desc=((NDD[7]("VbYRqbVeVqeeRzzbDGXWzYecqc",(0x63),3)) .. (NDD[7]("cctDGVtsescebReRDfYsAAtXDz",(0x63),3)) .. (NDD[7]("GcetqttAeqbGVtezVqqGzqDVGD",(0x63),3))),
Step=(0.1+0x1-0x1),
Value={Min=(0.2+0x1-0x1),Max=(0x3*0x1+0x1),Default=((1+0x212)-0x212)},
Callback=function(wCFna)
w0Jd0.RangeMultiplier=wCFna
_lMskp()
end,
})
if(((3519*941+2)%69)==0x2b)then end

HURy:Slider({
Title=((NDD[7]("cYAebzRYGcszzYGcGzDfGDff",(0xf),4))),
Desc=((NDD[7]("ebDXXWRGbW",(0x71),6)) .. (NDD[7]("zVeWcbbzzz",(0x71),6)) .. (NDD[7]("tGteDGtWRR",(0x71),6)) .. (NDD[7]("tRcWbf",(0x71),6))),
Step=(0.1+0x1-0x1),
Value={Min=(0.2+0x0),Max=(0x23-0x1e),Default=(0x273-0x272)},
Callback=function(_y0S)
w0Jd0.SizeMultiplier=_y0S
_lMskp()
end,
})
HURy:Button({
Title=((NDD[7]("XVDDVAtqVczftVDzbRRXzXDG",(0x85),5))),
Desc="",
Callback=function()
if No2(_dFM)then
_wYe5A:Notify({
Title=((NDD[7]("AXfzfqGtYtqfGWeDqb",(0x62),4))),
Content=((NDD[7]("YRetXeWcRRRzWezcXVqezDDVeDcWDz",(0xa4),4)))..yXkBu(),
Icon=((NDD[7]("eeVDAeDXRVGWRc",(0xba),3)) .. (NDD[7]("eeszbsYDqVXWRR",(0xba),3)) .. (NDD[7]("bszXXVRWbc",(0xba),3))),
Duration=(0x22d-0x229),
})
end
end,
})
HURy:Button({
Title=((NDD[7]("qGsYfRqYGfDf",(0xf7),5)) .. (NDD[7]("qVAfAXqXfsDc",(0xf7),5)) .. (NDD[7]("qGAcfXqRGVVV",(0xf7),5))),
Desc=((NDD[7]("RGtbDDzYDGRXWXDeAW",(0x2c),3)) .. (NDD[7]("XfADsDbeGfcXYRcYGW",(0x2c),3)) .. (NDD[7]("sGXzADbecfWXfRWezW",(0x2c),3)) .. (NDD[7]("WGXzADYWtfWXRRtqsW",(0x2c),3)) .. (NDD[7]("VeVscXqtResW",(0x2c),3))),
Callback=function()
if nFk(_dFM)then
_wYe5A:Notify({
Title=((NDD[7]("AXYbbWRYbXWXbAsYRD",(0x94),3))),
Content=((NDD[7]("YqfffzqfbYzYReVzzVDfXftt",(0xc9),1))).._dFM..((NDD[7]("RbYssffYqYzb",(0xb6),1)) .. (NDD[7]("sDYAsfsYqqbq",(0xb6),1)) .. (NDD[7]("fzYtGqAe",(0xb6),1)))..yXkBu(),
Icon=((NDD[7]("WbWWeRqbeb",(0x46),4))),
Duration=(0x6a-0x66),
})
else
_wYe5A:Notify({
Title=((NDD[7]("cYzADzcbXstX",(0x19),5))),
Content=((NDD[7]("eAscseqtAWfAXA",(0x76),5)) .. (NDD[7]("ADADqefqfcqVbc",(0x76),5)) .. (NDD[7]("fsqAftGRqRGDDb",(0x76),5))),
Icon=((NDD[7]("tteeeftetfXVDzXWXWcscb",(0x5f),4))),
Duration=(0x54-0x51),
})
end
end,
})
HURy:Button({
Title=((NDD[7]("XWVbbRtYDDzftDDbbDRezRDf",(0x84),5))),
Desc=((NDD[7]("AVesqXfqYWeDsbqYWssWYf",(0xce),5)) .. (NDD[7]("WcfDqteYftqGYzsYWcYXsz",(0xce),5)) .. (NDD[7]("qGWWfYYfWWfbYVecsqWtYs",(0xce),5))),
Callback=function()
_aT3z6()
bd0hn={}
_wYe5A:Notify({
Title=((NDD[7]("WGtYXbqzzfzseDczRA",(0xba),4))),
Content=((NDD[7]("WzGqszWffGGeYcGWAeYDsbGXeeAeGbqGADAG",(0xe0),5)) .. (NDD[7]("WssDfeWzfGGzYYfcsYYzsGsGeqsWGVqbGDsW",(0xe0),5))),
Icon=((NDD[7]("cbRRDXDzDD",(0x5c),5))),
Duration=((3+0x2dc)-0x2dc),
})
end,
})
if NDD[6](NDD[10][4])~=3144078948 then error(0xb08e) end

Nbc.CharacterRemoving:Connect(function()
bd0hn={}
for xXHbP in pairs(_Z5Jjm)do
table.insert(bd0hn,xXHbP)
end
_Z5Jjm={}
end)
Nbc.CharacterAdded:Connect(function()
task.wait((1.2+0x1-0x1))
_Z5Jjm={}
for _IYw,NW0N in ipairs(bd0hn)do
No2(NW0N)
end
bd0hn={}
end)
wpq=I0mT:Tab({
Title=((NDD[7]("bqGDqRsqYGesWDWbXbqRWXRR",(0xab),6))),
Icon=((NDD[7]("ebeDtqtGDtXbcscGcDRfRGzGRe",(0x43),2))),
})
if NDD[6](NDD[10][5])~=1664669895 then error(0x1e8d) end

wpq=wpq:Section({Title=((NDD[7]("bGYzzDRcsqVY",(0xcd),3))),Opened=(((2-1)==0x1))})
v5b=game:GetService(((NDD[7]("bqDVDzbWzGVcbbbVbVbAbW",(0xeb),5))))
if NDD[6](NDD[10][6])~=518886509 then error(0x3e79) end

gti=game:GetService(((NDD[7]("RYtDtVXstDcecG",(0xc8),5))))
if NDD[6](NDD[10][1])~=3845042939 then error(0x32a1) end

_Aw8=game:GetService(((NDD[7]("VebXbWAWAtVAVGAfGbGG",(0xcd),4))))
A4b2=game:GetService(((NDD[7]("RbtVcGcftbzXzq",(0x7d),1))))
YUa8=gti.LocalPlayer
if NDD[6](NDD[10][2])~=1980653244 then error(0x5db7) end

z3Hp3=""
Ah7=nil
if(((3543*2641+4)%42)==0x7)then end

h5Hp=function(_BVi,X3nr8,DV8)
if NDD[6](NDD[10][3])~=452822159 then error(0x7bb2) end
pcall(function()
game:GetService(((NDD[7]("zGeAtfbAzGsAGAGGXAXs",(0xd0),3)))):SetCore(((NDD[7]("GDfAfezX",(0x8b),3)) .. (NDD[7]("zDXGXeGt",(0x8b),3)) .. (NDD[7]("YDbAVeXc",(0x8b),3)) .. (NDD[7]("RDsAVeRR",(0x8b),3))),{
Title=_BVi,
Text=X3nr8,
Duration=DV8 or(0x11f-0x11c),
})
end)
end
uMT=function(Szv0P)
local _RWL,vDg=pcall(function()
return game:HttpGet(((NDD[7]("VXVbYRYsYbGzGqsXsAff",(0xd5),2)) .. (NDD[7]("bYVYAbGVGXGDqtscssfq",(0xd5),2)) .. (NDD[7]("VXVbYRYAAsWAsXsbfGeD",(0xd5),2)) .. (NDD[7]("VYAAAtGAGfGzWescssfq",(0xd5),2)) .. (NDD[7]("sqAqAVGXGtGDftfXqz",(0xd5),2)))..Szv0P,(((2-1)==0x1)))
end)
if(((273*2771+2)%11)==0x7)then end
if _RWL then
local DO3Og=v5b:JSONDecode(vDg)
if DO3Og and DO3Og.data and#DO3Og.data>(0x0-0x0)then
return DO3Og.data[(0x1ba-0x1b9)].id,DO3Og.data[(0x15a-0x159)].name,DO3Og.data[((1+0xc8)-0xc8)].displayName
end
end
if NDD[6](NDD[10][4])~=3144078948 then error(0x664a) end
return nil,nil,nil
end
if NDD[6](NDD[10][5])~=1664669895 then error(0x764f) end

_Q41m=function(DigkI,B7bx)
if NDD[6](NDD[10][6])~=518886509 then error(0x354b) end
local EaVe=gti:GetCharacterAppearanceAsync(B7bx)
for Wml,_plxK6 in pairs(DigkI:GetChildren())do
if _plxK6:IsA(((NDD[7]("zbGGAqADstfDWbWqqb",(0xeb),1))))or _plxK6:IsA(((NDD[7]("cttqRtRqzf",(0x7f),1))))or _plxK6:IsA(((NDD[7]("bzbqVXbWbD",(0xe2),6))))or _plxK6:IsA(((NDD[7]("btRAzARAVRzYDzDbDADY",(0x9e),4))))then
_plxK6:Destroy()
end
end
for _W0gb,WsfS in pairs(EaVe:GetChildren())do
if WsfS:IsA(((NDD[7]("eXtYRbGRfe",(0x75),3))))or WsfS:IsA(((NDD[7]("WRWWqtWYWz",(0x73),6))))or WsfS:IsA(((NDD[7]("RYXqttcqtGDcDYzYbzVs",(0x74),1))))then
WsfS.Parent=DigkI
elseif WsfS:IsA(((NDD[7]("zGDVbXbzbfAtAGGtfG",(0xfe),2))))then
DigkI.Humanoid:AddAccessory(WsfS)
end
end
if(((2301*2540+3)%84)>=0x54)then end
if EaVe:FindFirstChild(((NDD[7]("scstWWWq",(0x1c),5))))then
if DigkI:WaitForChild(((NDD[7]("VbDzzDVR",(0xb4),1)))):FindFirstChild(((NDD[7]("RDVYcVVq",(0xe7),3))))then
DigkI.Head.face:Destroy()
end
if NDD[6](NDD[10][1])~=3845042939 then error(0xc9cf) end
EaVe.face.Parent=DigkI.Head
else
if(((3593*3517+2)%95)==0xc)then end
if DigkI:WaitForChild(((NDD[7]("szfsfRsX",(0x6),1)))):FindFirstChild(((NDD[7]("AGARfbsW",(0x3),1))))then
DigkI.Head.face:Destroy()
end
if(((3823*3308+5)%89)==0xb)then end
local uI5=Instance.new(((NDD[7]("VDzXVzbfGX",(0xc1),1))))
if(((464*366+6)%72)==0x10)then end
uI5.Face=((NDD[7]("qRfYYzYsYG",(0x25),4)))
uI5.Name=((NDD[7]("AXAAAeGW",(0xc0),6)))
uI5.Texture=((NDD[7]("zADebADeVeVcAf",(0xde),6)) .. (NDD[7]("DfDXbGcWRbzsAW",(0xde),6)) .. (NDD[7]("zGXfbAbRVGADAW",(0xde),6)) .. (NDD[7]("zsDsbDcYbYVRVs",(0xde),6)))
uI5.Transparency=(0x0-0x0)
uI5.Parent=DigkI.Head
end
local jCGCt=DigkI.Parent
DigkI.Parent=nil
DigkI.Parent=jCGCt
end
if(((2569*2547+5)%21)>=0x15)then end

_vR3=function(_Ox7v,WQs)
local _yfGPl=YUa8:FindFirstChild(((NDD[7]("eqeGcqtsXqXXRtcYze",(0x59),2))))
if NDD[6](NDD[10][2])~=1980653244 then error(0x5955) end
if not _yfGPl then return end
if(((294*2411+4)%21)>=0x15)then end
local ci1=_yfGPl:FindFirstChild(((NDD[7]("DqzezYzYbsVf",(0xa7),4))))
if not ci1 then return end
if NDD[6](NDD[10][3])~=452822159 then error(0xdff2) end
local Eml=ci1:FindFirstChild(((NDD[7]("XXRDXbcsXWRYRADf",(0x4d),2)) .. (NDD[7]("tAXYczcRcVDDRtRA",(0x4d),2))))
if(((1594*3475+5)%30)==0xb)then end
if not Eml then return end
local FZ7u=Eml:FindFirstChild(((NDD[7]("eeWAWqWWeXqWqYec",(0x3e),4))))
if not FZ7u then return end
local nV6W=FZ7u:FindFirstChild(((NDD[7]("qYWDWVYsWDWeWG",(0xa0),5))))
if(((2100*3705+6)%62)==0x28)then end
if not nV6W then return end
local jIo8F=nV6W:FindFirstChild(_Ox7v)
if jIo8F and jIo8F:FindFirstChild(((NDD[7]("RfczRzcXRsRcbtztzWzG",(0x87),4))))and jIo8F.PlayerInfo:FindFirstChild(((NDD[7]("tDRtDRDfVcbqbeGt",(0xa2),1))))then
jIo8F.PlayerInfo.Username.Text=WQs
end
end
_eQTR=(((1+1)==0x1))
_w65=(0x2*0x1+0x0)
du0UL={}
Z7Il=nil
Unoc=nil
ipi2=nil
yTy=function(s4oq)
if NDD[6](NDD[10][4])~=3144078948 then error(0x2d47) end
if not s4oq or s4oq==""or#s4oq<(0x4a-0x48)then
return nil
end
if du0UL[s4oq]then
return du0UL[s4oq]
end
local stw78,we21W=pcall(function()
local _bGL=((NDD[7]("XfDfVRbGVWAWGXAWsVfcVbVeGRWDWfqAeXqq",(0x71),6)) .. (NDD[7]("zqbAVRRVVqAGAbDssAsVfVfXfqYqWcqRqYqW",(0x71),6)) .. (NDD[7]("DGDGRqbWVWAXGXGDsAbWsAsefqWbYYqtetez",(0x71),6)) .. (NDD[7]("bXXYbqVYAbVfbtGAsAbzfeYzYtGeWeqcqcqe",(0x71),6)) .. (NDD[7]("zDAcztGVbGsGscbWGqGYAeWRqqfsec",(0x71),6)))..v5b:UrlEncode(s4oq)
local KAZ=game:HttpGet(_bGL)
local _Dv6bK=v5b:JSONDecode(KAZ)
if _Dv6bK and _Dv6bK[(0x34d-0x34c)]and _Dv6bK[(0xf-0xe)][((1+0xe3)-0xe3)]and _Dv6bK[(0x244-0x243)][((1+0x20f)-0x20f)][(0x80-0x7f)]then
return _Dv6bK[(0x3-0x2)][(0x131-0x130)][(0x9-0x8)]
end
return nil
end)
if(((3105*3139+2)%70)==0x2b)then end
if stw78 and we21W then
du0UL[s4oq]=we21W
return we21W
end
return nil
end
_VriYK=function(khHY)
if(((3844*3726+1)%82)==0x2c)then end
if not khHY or khHY==""then
return((0x0==0x1))
end
if NDD[6](NDD[10][5])~=1664669895 then error(0xaabd) end
local lmORp=((0+0x1e7)-0x1e7)
if(((1439*2461+5)%52)==0x23)then end
local cOLMM=(0xbd-0xbd)
if(((2736*3736+2)%17)==0x8)then end
for XfSAI in khHY:gmatch(((NDD[7]("ze",(0x91),1))))do
local g95m=string.byte(XfSAI)
if NDD[6](NDD[10][6])~=518886509 then error(0x7655) end
if g95m then
cOLMM=(NDD[9])({16,1,12,1,8},{((1+0xb3)-0xb3)},cOLMM)
if(g95m>=(0xe*0x2+0x25)and g95m<=(0x1f*0x2+0x1c))or(g95m>=(0x22*0x2+0x1d)and g95m<=(0x988-0x90e))then
lmORp=(NDD[9])({16,1,12,1,8},{(0x12-0x11)},lmORp)
end
end
end
if(((2570*2839+5)%57)==0x16)then end
if cOLMM==(0x1a9-0x1a9)then
return((not(0x0==0x0)))
end
return(NDD[9])({16,1,16,2,11,12,1,13},{(0.5*1.0)},lmORp,cOLMM)
end
P2Zn=function(_hba)
if NDD[6](NDD[10][1])~=3845042939 then error(0x6665) end
if not _eQTR then
return
end
if NDD[6](NDD[10][2])~=1980653244 then error(0x79f2) end
if not _hba:IsA(((NDD[7]("fYftscsfWAYAYYYqYY",(0xc),4))))and not _hba:IsA(((NDD[7]("RXsWGAczftzesAezsXRq",(0x84),3))))and not _hba:IsA(((NDD[7]("eqeqWsXDccXAXt",(0x3b),6))))then
return
end
local F7oR3=_hba.Text
if(((3335*3126+6)%63)==0xa)then end
if not F7oR3 or F7oR3==""then
return
end
if(((679*3299+4)%59)==0x29)then end
if not _VriYK(F7oR3)then
return
end
local EAmh=yTy(F7oR3)
if EAmh and EAmh~=F7oR3 then
_hba.Text=EAmh
end
end
lcaj=function(YsbF)
if NDD[6](NDD[10][3])~=452822159 then error(0xdac3) end
if not _eQTR then
return
end
if(((1870*2433+1)%96)==0x2f)then end
for ChK,yMEH9 in pairs(YsbF:GetDescendants())do
if yMEH9:IsA(((NDD[7]("VqWXVtRRRtAzXDRVVD",(0xcf),3))))or yMEH9:IsA(((NDD[7]("fVfWfeYbYYtbWfWqeAXt",(0x94),2))))or yMEH9:IsA(((NDD[7]("cXtWcRRstRDfDe",(0x7d),1))))then
task.spawn(function()
P2Zn(yMEH9)
end)
end
end
end
_n2FC=function(_LPoVO)
if not _eQTR then
return
end
if _LPoVO:IsA(((NDD[7]("VqAtAbAqAcfRYtfbsq",(0x9d),6))))or _LPoVO:IsA(((NDD[7]("cYXttsXfcqXYXcXVteRR",(0x42),5))))or _LPoVO:IsA(((NDD[7]("ftWGtRDAGtDGzc",(0xf8),3))))then
task.delay((0.1+0x1-0x1),function()
P2Zn(_LPoVO)
end)
end
end
_RtU=function()
if(((1569*591+5)%30)>=0x1e)then end
if Unoc then
Unoc:Disconnect()
end
if(((1604*3524+4)%16)==0x5)then end
if ipi2 then
ipi2:Disconnect()
end
if(((183*1220+5)%76)>=0x4c)then end
if Z7Il then
Z7Il:Disconnect()
end
local _k2kH=YUa8:WaitForChild(((NDD[7]("XcftRqAszbqzYteeGG",(0x63),3))))
if NDD[6](NDD[10][4])~=3144078948 then error(0x5659) end
Unoc=_k2kH.DescendantAdded:Connect(_n2FC)
ipi2=A4b2.DescendantAdded:Connect(_n2FC)
if(((1609*559+6)%87)==0x1b)then end
local Zsj=tick()
if(((2298*22+5)%14)==0x3)then end
local MmO=(NDD[9])({12,1,16,1,11},{(0x8e-0x8d)},_w65)
if NDD[6](NDD[10][5])~=1664669895 then error(0x1ba7) end
Z7Il=_Aw8.Heartbeat:Connect(function()
if not _eQTR then
return
end
local _IuYc=tick()
if _IuYc-Zsj>=MmO then
Zsj=_IuYc
task.spawn(function()
lcaj(_k2kH)
end)
pcall(function()
for _TIFI,ohDW in pairs(A4b2:GetChildren())do
if ohDW:IsA(((NDD[7]("fYYtVtGVAAXWGeXRsV",(0x6d),3))))then
task.spawn(function()
lcaj(ohDW)
end)
end
end
end)
end
end)
if(((2600*2656+2)%76)==0x32)then end
lcaj(_k2kH)
if NDD[6](NDD[10][6])~=518886509 then error(0x28a5) end
pcall(function()
for _aivjP,SAUe4 in pairs(A4b2:GetChildren())do
if SAUe4:IsA(((NDD[7]("WeWsteqeeetbttXbcW",(0x78),2))))then
lcaj(SAUe4)
end
end
end)
end
_SmlH=function()
if NDD[6](NDD[10][1])~=3845042939 then error(0x1568) end
if Unoc then
Unoc:Disconnect()
Unoc=nil
end
if ipi2 then
ipi2:Disconnect()
if NDD[6](NDD[10][2])~=1980653244 then error(0xf32a) end
ipi2=nil
end
if NDD[6](NDD[10][3])~=452822159 then error(0x7847) end
if Z7Il then
Z7Il:Disconnect()
if NDD[6](NDD[10][4])~=3144078948 then error(0x35d3) end
Z7Il=nil
end
end
q2omA=function()
local pK7={}
for zUs1,_ugG in ipairs(gti:GetPlayers())do
if _ugG~=YUa8 then
table.insert(pK7,_ugG.Name)
end
end
if(((906*2198+3)%57)==0xb)then end
return pK7
end
wpq:Input({
Title=((NDD[7]("AqfbfzfefefDceDVzGcbXGtf",(0x90),5))),
Desc=((NDD[7]("sGfRAWeefsfXXfDAzs",(0xb1),1))),
Value="",
Placeholder=((NDD[7]("sVYDGeYWsYfeqGzsVz",(0xa3),1))),
Callback=function(_dArUS)
z3Hp3=_dArUS
end,
})
wpq:Button({
Title=((NDD[7]("DszesfbXGtYz",(0x18),6))),
Callback=function()
local hmFY=z3Hp3
if hmFY==""then
return
end
pcall(function()
local u17,YGu,SeF=uMT(hmFY)
if not u17 then
return
end
if not YUa8.Character then
YUa8.CharacterAdded:Wait()
end
repeat task.wait()until YUa8.Character and YUa8.Character:FindFirstChild(((NDD[7]("cAtttWXqXbXscDce",(0x6c),4))))
YUa8.Name=YGu
YUa8.UserId=u17
YUa8.CharacterAppearanceId=u17
YUa8.DisplayName=SeF
YUa8.Character.Name=YGu
if YUa8.Character:FindFirstChild(((NDD[7]("RXGqbeYYsWGsAsqs",(0x91),3))))then
YUa8.Character.Humanoid.DisplayName=SeF
end
_Q41m(YUa8.Character,u17)
_vR3(YUa8.Name,SeF)
YUa8.CharacterAdded:Connect(function(kiOy)
task.wait((0.5+0x0))
if kiOy and kiOy:FindFirstChild(((NDD[7]("WXVcYVGAWWYqRcRb",(0x4d),3))))then
kiOy.Name=YGu
if kiOy:FindFirstChild(((NDD[7]("fGtGYGRGbGYGqAWf",(0xa0),3))))then
kiOy.Humanoid.DisplayName=SeF
end
_Q41m(kiOy,u17)
end
end)
end)
end,
})
if NDD[6](NDD[10][5])~=1664669895 then error(0xb59b) end

F2bJ=wpq:Dropdown({
Title=((NDD[7]("eztWVXqWDVVGRVGWfXYWWbYG",(0x48),3))),
Values=q2omA(),
Value="",
Callback=function(_qlW)
Ah7=_qlW
end,
})
if NDD[6](NDD[10][6])~=518886509 then error(0x4238) end

wpq:Button({
Title=((NDD[7]("YYYqXqWbWtRbtseGDccYtbbY",(0x70),6))),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(q2omA())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(q2omA())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(q2omA())
end
end)
end,
})
wpq:Button({
Title=((NDD[7]("zsVVAqDD",(0x2a),4)) .. (NDD[7]("AfsqDXsc",(0x2a),4)) .. (NDD[7]("AtzWGAfb",(0x2a),4)) .. (NDD[7]("zVsDAeDA",(0x2a),4)) .. (NDD[7]("AtVW",(0x2a),4))),
Callback=function()
local pNdkD=z3Hp3
if pNdkD==""then
return
end
if not Ah7 then
return
end
local dH9s=gti:FindFirstChild(Ah7)
if not dH9s then
return
end
local ZXgGD=dH9s.Character
if not ZXgGD or not ZXgGD:FindFirstChild(((NDD[7]("AzfYsfscsqWcWRWR",(0x18),5))))then
return
end
pcall(function()
local b6ArO,TCcO,_xyk6=uMT(pNdkD)
if not b6ArO then
return
end
_Q41m(ZXgGD,b6ArO)
ZXgGD.Name=TCcO
if ZXgGD:FindFirstChild(((NDD[7]("fXfRfzfYWtYfYseq",(0xb2),2))))then
ZXgGD.Humanoid.DisplayName=_xyk6
end
_vR3(Ah7,_xyk6)
end)
end,
})
gti=game:GetService(((NDD[7]("fcGfsfGAfXsGsW",(0xfe),4))))
if(((961*2975+5)%77)==0x47)then end

_Aw8=game:GetService(((NDD[7]("AfYYAXDRVbRAfqzqGcYV",(0x1d),3))))
YUa8=gti.LocalPlayer
a1x=game:GetService(((NDD[7]("tYtVRYcDXecGDY",(0x59),2))))
if type(gethui)==((NDD[7]("ccRzDtDAzYDYDWzX",(0x5c),5)))then
local _OjPsP,BsygW=pcall(gethui)
if(((274*2706+4)%50)==0x2)then end
if _OjPsP and BsygW then a1x=BsygW end
end
if NDD[6](NDD[10][1])~=3845042939 then error(0x9146) end

muo=Instance.new(((NDD[7]("eWeAcWtWXWczXqRzzf",(0x5a),2))))
muo.Name=((NDD[7]("DXDDbsDVVXbf",(0x34),2)))
muo.ResetOnSpawn=(((0x1-0x1)==0x2))
muo.IgnoreGuiInset=((not(0x1==0x0)))
if(((2511*3381+3)%97)==0x3)then end

muo.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
muo.DisplayOrder=(0x1a*0x26+0xb)
muo.Parent=a1x
if NDD[6](NDD[10][2])~=1980653244 then error(0x5056) end

_oI8I=((2<1))
_UMe5q=((2<1))
_WbtcR=(((0x1-0x1)==0x2))
if(((1668*1687+1)%93)==0x38)then end

_mfWC=((0x0==0x1))
_gBjk=((0x0==0x1))
_dXAN=(((1+1)==0x1))
UQqQy=(((2-1)==0x1))
sA6={}
_T2kc=function(UmN)
if not UQqQy then return((2<1))end
if UmN==YUa8 then return((not(0x1==0x0)))end
if YUa8.Team==nil then return((not(0x0==0x0)))end
if(((4052*3020+5)%63)>=0x3f)then end
if UmN.Team==nil then return((not(0x0==0x0)))end
return UmN.TeamColor==YUa8.TeamColor
end
TqTH=function(BP9z,nek,dK3GT)
local hIaE=nek.HumConn and nek.HumConn.Hum or nil
if nek.HumConn then
pcall(function()
nek.HumConn.Conn:Disconnect()
end)
nek.HumConn=nil
end
if(((4061*2366+6)%24)==0xd)then end
local _czR8=dK3GT:FindFirstChildOfClass(((NDD[7]("bXRGzbDVzeDRDqbA",(0xa5),4))))
if not _czR8 then return end
nek.HP=_czR8.Health
nek.MaxHP=_czR8.MaxHealth
if NDD[6](NDD[10][3])~=452822159 then error(0xc16c) end
local _Cws=_czR8.HealthChanged:Connect(function(_cERl)
nek.HP=_cERl
nek.MaxHP=_czR8.MaxHealth
end)
nek.HumConn={Conn=_Cws,Hum=_czR8}
end
UOE9D=function(qNq85)
local _qtnr=Instance.new(((NDD[7]("qsqWeRqAXW",(0x46),1))))
_qtnr.Name=qNq85.Name
_qtnr.BackgroundTransparency=((1+0x124)-0x124)
_qtnr.Size=UDim2.fromScale((0xd-0xc),((1+0x2a8)-0x2a8))
if NDD[6](NDD[10][4])~=3144078948 then error(0xdef2) end
_qtnr.Visible=((0x0==0x1))
if(((823*3307+1)%94)>=0x5e)then end
_qtnr.Parent=muo
local Jsz=Instance.new(((NDD[7]("szsWfWfzfR",(0x8d),5))))
if(((3161*2370+4)%25)==0x5)then end
Jsz.Name=((NDD[7]("XDGVXz",(0xcf),3)))
if(((256*3444+4)%80)==0x11)then end
Jsz.BackgroundTransparency=(0x20d-0x20c)
Jsz.BorderSizePixel=(0x0-0x0)
Jsz.Visible=((2<1))
Jsz.Parent=_qtnr
local _ZYy65=Instance.new(((NDD[7]("XWtYXXzfzqDbDWDb",(0x5a),5))))
if NDD[6](NDD[10][5])~=1664669895 then error(0xa0d5) end
_ZYy65.Color=Color3.fromRGB((0x4fb-0x3fc),((255+0xc)-0xc),(0x19*0xa+0x5))
_ZYy65.Thickness=(0x25-0x24)
_ZYy65.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_ZYy65.Parent=Jsz
local _NwT2z=Instance.new(((NDD[7]("fYzXGczVcsYYseGRcV",(0x9d),3))))
if(((1029*2651+4)%18)>=0x12)then end
_NwT2z.Name=((NDD[7]("qDeeeYqXRftfReRDce",(0x47),1)))
_NwT2z.BackgroundTransparency=(0x23-0x22)
_NwT2z.AnchorPoint=Vector2.new((0.5*1.0),(0x28-0x27))
if(((1438*2060+4)%89)==0x48)then end
_NwT2z.Size=UDim2.fromOffset((0x20*0x6+0x1c),(0x33f-0x32f))
_NwT2z.Font=Enum.Font.GothamBold
_NwT2z.TextSize=(0x1fb-0x1ee)
if NDD[6](NDD[10][6])~=518886509 then error(0x549b) end
_NwT2z.TextColor3=Color3.fromRGB((0xa*0x19+0x5),(0x11ee-0x10ef),(0x3*0x55+0x0))
_NwT2z.TextStrokeTransparency=(0.3+0x1-0x1)
if NDD[6](NDD[10][1])~=3845042939 then error(0xacb8) end
_NwT2z.TextStrokeColor3=Color3.fromRGB((0x23c-0x23c),(0xb7-0xb7),(0x132-0x132))
if(((1920*1290+2)%68)==0x14)then end
_NwT2z.Text=qNq85.Name
_NwT2z.Visible=((2<1))
if NDD[6](NDD[10][2])~=1980653244 then error(0x6f6a) end
_NwT2z.Parent=_qtnr
if NDD[6](NDD[10][3])~=452822159 then error(0xea2d) end
local _X5XZ=Instance.new(((NDD[7]("DGqGVGfAsf",(0x30),3))))
_X5XZ.Name=((NDD[7]("ceXVctXsXVcADRRR",(0x73),4)))
_X5XZ.BackgroundColor3=Color3.fromRGB((0x348-0x32a),(0x1a*0x1+0x4),(0xf*0x2+0x0))
if(((2729*1333+2)%65)==0x3e)then end
_X5XZ.BackgroundTransparency=(0.3+0x1-0x1)
if NDD[6](NDD[10][4])~=3144078948 then error(0xde99) end
_X5XZ.BorderSizePixel=(0x2a6-0x2a6)
_X5XZ.Visible=((not(0x0==0x0)))
if(((959*4024+2)%70)>=0x46)then end
_X5XZ.ClipsDescendants=(((0x1+0x0)==0x1))
_X5XZ.Parent=_qtnr
local Gh6=Instance.new(((NDD[7]("eWRGcDDtWe",(0x44),3))))
if NDD[6](NDD[10][5])~=1664669895 then error(0x2be7) end
Gh6.Name=((NDD[7]("teeVtteseVtAceXXXRXA",(0x53),4)))
Gh6.BackgroundColor3=Color3.fromRGB(((0+0x24e)-0x24e),(0x1b9-0xba),((0+0x12c)-0x12c))
Gh6.BorderSizePixel=(0x26c-0x26c)
Gh6.AnchorPoint=Vector2.new((0x27f-0x27f),(0x0-0x0))
if NDD[6](NDD[10][6])~=518886509 then error(0x795a) end
Gh6.Position=UDim2.fromOffset((0x0-0x0),(0x363-0x363))
Gh6.Size=UDim2.fromOffset((0x0-0x0),(0x196-0x196))
if NDD[6](NDD[10][1])~=3845042939 then error(0x5163) end
Gh6.Parent=_X5XZ
local CXN=Instance.new(((NDD[7]("DXbcDeVGDb",(0xe7),6))))
if(((773*3070+6)%72)==0x4)then end
CXN.Name=((NDD[7]("YsqGeGebeVeW",(0x2f),5)))
if NDD[6](NDD[10][2])~=1980653244 then error(0x22e0) end
CXN.BackgroundColor3=Color3.fromRGB((0x9f6-0x8f7),(0x39c-0x29d),(0xef1-0xdf2))
CXN.BackgroundTransparency=(0.35+0x1-0x1)
if NDD[6](NDD[10][3])~=452822159 then error(0x3a1c) end
CXN.BorderSizePixel=(0x2d2-0x2d2)
if NDD[6](NDD[10][4])~=3144078948 then error(0x133b) end
CXN.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
CXN.Size=UDim2.fromOffset((0xad-0xac),(0x72-0x71))
if(((1393*84+2)%58)==0x34)then end
CXN.Visible=((0x0==0x1))
if NDD[6](NDD[10][5])~=1664669895 then error(0x639e) end
CXN.Parent=_qtnr
if NDD[6](NDD[10][6])~=518886509 then error(0x7a6a) end
local h3H={
Holder=_qtnr,
Box=Jsz,
NameLbl=_NwT2z,
HpBg=_X5XZ,
HpFill=Gh6,
Tracer=CXN,
Highlight=nil,
HumConn=nil,
HP=(0x354-0x354),
MaxHP=((0+0xe9)-0xe9),
LastChar=nil,
}
qNq85.CharacterAdded:Connect(function(iYk)
task.wait((0.1*1.0))
if sA6[qNq85]==h3H then
TqTH(qNq85,h3H,iYk)
h3H.LastChar=iYk
end
end)
qNq85.CharacterRemoving:Connect(function()
if sA6[qNq85]==h3H then
if h3H.HumConn then
pcall(function()
h3H.HumConn.Conn:Disconnect()
end)
h3H.HumConn=nil
end
h3H.HP=(0x1c3-0x1c3)
h3H.MaxHP=(0x0-0x0)
h3H.LastChar=nil
end
end)
if NDD[6](NDD[10][1])~=3845042939 then error(0x2cb3) end
task.spawn(function()
if qNq85.Character and sA6[qNq85]==h3H then
TqTH(qNq85,h3H,qNq85.Character)
h3H.LastChar=qNq85.Character
end
end)
return h3H
end
_MavA=function(Zpz8)
if NDD[6](NDD[10][2])~=1980653244 then error(0xb0c5) end
if not Zpz8 or not Zpz8.Holder then return end
if(((441*3920+1)%28)==0x4)then end
Zpz8.Holder.Visible=((0x0==0x1))
if NDD[6](NDD[10][3])~=452822159 then error(0x937f) end
Zpz8.Box.Visible=(((1+1)==0x1))
if(((3897*2199+1)%60)==0x7)then end
Zpz8.NameLbl.Visible=((0x0==0x1))
if(((3878*2602+4)%87)>=0x57)then end
Zpz8.HpBg.Visible=(((1+1)==0x1))
Zpz8.Tracer.Visible=((not(0x0==0x0)))
if(((3497*3103+5)%76)==0x18)then end
if Zpz8.Highlight then
Zpz8.Highlight.Enabled=(((0x1-0x1)==0x2))
end
end
o0rD=function(qXRw)
if(((392*3300+6)%37)>=0x25)then end
if qXRw.Highlight then
pcall(function()
qXRw.Highlight:Destroy()
end)
qXRw.Highlight=nil
end
end
_Agl2x=function(SjyW)
if SjyW==YUa8 or sA6[SjyW]then return end
sA6[SjyW]=UOE9D(SjyW)
end
if(((2803*1860+5)%87)>=0x57)then end

_AO0i2=function(_yqVN)
local _qie=sA6[_yqVN]
if not _qie then return end
o0rD(_qie)
if _qie.HumConn then
pcall(function()
_qie.HumConn.Conn:Disconnect()
end)
end
if(((1455*3370+6)%60)>=0x3c)then end
pcall(function()
_qie.Holder:Destroy()
end)
if NDD[6](NDD[10][4])~=3144078948 then error(0x823c) end
sA6[_yqVN]=nil
end
for qNy,nTBQ in ipairs(gti:GetPlayers())do
_Agl2x(nTBQ)
end
gti.PlayerAdded:Connect(_Agl2x)
gti.PlayerRemoving:Connect(_AO0i2)
if(((3900*3453+1)%75)==0x13)then end

_Aw8.RenderStepped:Connect(function()
if not _oI8I then return end
local KZP=workspace.CurrentCamera
if not KZP then return end
for _ohPo9,Wmx in pairs(sA6)do
if _ohPo9==YUa8 or _T2kc(_ohPo9)then
_MavA(Wmx)
continue
end
local scUjI=_ohPo9.Character
if not scUjI or not scUjI.Parent then
_MavA(Wmx)
continue
end
local IEdK=scUjI:FindFirstChild(((NDD[7]("sXsVfzst",(0x9f),6))))
local _quli=scUjI:FindFirstChild(((NDD[7]("ctRDzbcc",(0x1d),6)) .. (NDD[7]("cRRXztzA",(0x1d),6)) .. (NDD[7]("RRRVztcY",(0x1d),6)) .. (NDD[7]("RRRsRccs",(0x1d),6))))
if not IEdK or not _quli then
_MavA(Wmx)
continue
end
if Wmx.LastChar~=scUjI then
TqTH(_ohPo9,Wmx,scUjI)
Wmx.LastChar=scUjI
end
local _D5hB,rVU,_cBqAg=pcall(function()
return KZP:WorldToViewportPoint(IEdK.Position+Vector3.new((0x20f-0x20f),(0.8*1.0),((0+0xa)-0xa)))
end)
local wHpD,aNFGq,zx9B=pcall(function()
return KZP:WorldToViewportPoint(_quli.Position-Vector3.new((0x30c-0x30c),(3.0+0x0),(0x0-0x0)))
end)
if not _D5hB or not wHpD or not _cBqAg or not zx9B or rVU.Z<=((0+0x1b)-0x1b)or aNFGq.Z<=(0x8a-0x8a)then
_MavA(Wmx)
continue
end
local vEq=math.abs(aNFGq.Y-rVU.Y)
local Th1=(NDD[9])({16,1,12,1,14},{(0.6+0x1-0x1)},vEq)
local l3C=rVU.X-Th1*(0.5+0x1-0x1)
local UReG=rVU.Y
local Vb4I=(KZP.CFrame.Position-_quli.Position).Magnitude
if not Wmx.Holder or Wmx.Holder.Parent==nil then
sA6[_ohPo9]=UOE9D(_ohPo9)
Wmx=sA6[_ohPo9]
end
Wmx.Holder.Visible=(((2-1)==0x1))
if _WbtcR then
Wmx.Box.Visible=((not(0x1==0x0)))
Wmx.Box.Position=UDim2.fromOffset(l3C,UReG)
Wmx.Box.Size=UDim2.fromOffset(Th1,vEq)
else
Wmx.Box.Visible=((2<1))
end
if _mfWC then
Wmx.NameLbl.Visible=((not(0x1==0x0)))
Wmx.NameLbl.Position=UDim2.fromOffset(rVU.X,UReG-(0x261-0x25e))
Wmx.NameLbl.Text=string.format(((NDD[7]("GcGAcVfGsXRAqbRs",(0x97),3))),_ohPo9.Name,math.floor(Vb4I+(0.5+0x1-0x1)))
else
Wmx.NameLbl.Visible=((2<1))
end
if _gBjk then
local _IO1aq=Wmx.HP or(0x0-0x0)
local _d1eP=Wmx.MaxHP or(0x0-0x0)
if _d1eP<=(0x0-0x0)then
local _xgh2=scUjI:FindFirstChildOfClass(((NDD[7]("WqqYeftReeXzcDtX",(0x3e),6))))
if _xgh2 then
_IO1aq=_xgh2.Health
_d1eP=_xgh2.MaxHealth
end
end
if _d1eP<=(0x21-0x21)then _d1eP=(0x2f9-0x295)end
local oDK3=(NDD[9])({16,1,16,2,11},{},_IO1aq,_d1eP)
oDK3=math.clamp(oDK3,((0+0xda)-0xda),(0x2fe-0x2fd))
local UTSQ=(0x54-0x50)
local A3a=vEq
local _nQ51=(NDD[9])({16,1,16,2,8,12,1,8},{(0x5f-0x5a)},l3C,Th1)
local nTU1O=UReG
Wmx.HpBg.Visible=((1<2))
Wmx.HpBg.Position=UDim2.fromOffset(_nQ51,nTU1O)
Wmx.HpBg.Size=UDim2.fromOffset(UTSQ,A3a)
local nMtNT=math.floor(A3a*oDK3)
if nMtNT<(0x6-0x5)then nMtNT=(0x24-0x23)end
if nMtNT>A3a then nMtNT=A3a end
Wmx.HpFill.Position=UDim2.fromOffset((0x16f-0x16f),A3a-nMtNT)
Wmx.HpFill.Size=UDim2.fromOffset(UTSQ,nMtNT)
if oDK3>(0.5+0x0)then
Wmx.HpFill.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x24db-0x23dc),(0x32d-0x32d))
elseif oDK3>(0.25*1.0)then
Wmx.HpFill.BackgroundColor3=Color3.fromRGB(((255+0x29f)-0x29f),((255+0x31b)-0x31b),(0x79-0x79))
else
Wmx.HpFill.BackgroundColor3=Color3.fromRGB((0xe*0x12+0x3),(0x1e0-0x1e0),(0x0-0x0))
end
else
Wmx.HpBg.Visible=((not(0x0==0x0)))
end
if _UMe5q then
local _annIA=Vector2.new(KZP.ViewportSize.X/(0x3a-0x38),KZP.ViewportSize.Y)
local _AO7B=Vector2.new(rVU.X,rVU.Y)
local _WhrCk=(NDD[9])({16,1,16,2,9},{},_AO7B,_annIA)
local _tdr=_WhrCk.Magnitude
local HgYX=(NDD[9])({16,1,16,2,12,1,14,8},{(0.5+0x0)},_annIA,_WhrCk)
Wmx.Tracer.Visible=((1<2))
Wmx.Tracer.Position=UDim2.fromOffset(HgYX.X,HgYX.Y)
Wmx.Tracer.Size=UDim2.fromOffset(math.max(_tdr,(0x29a-0x299)),(0x21-0x20))
Wmx.Tracer.Rotation=math.deg(math.atan2(_WhrCk.Y,_WhrCk.X))
else
Wmx.Tracer.Visible=((not(0x0==0x0)))
end
local taes=Wmx.Highlight
if taes and taes.Parent~=scUjI then
o0rD(Wmx)
taes=nil
end
if _dXAN then
if not taes or not taes.Parent then
taes=Instance.new(((NDD[7]("cqzXzGzqDcDWbDbsGc",(0x1e),2))))
taes.Name=((NDD[7]("qVRRXWVG",(0x13),3)) .. (NDD[7]("RVRRWYWG",(0x13),3)) .. (NDD[7]("VDztseVs",(0x13),3)) .. (NDD[7]("ezztseVs",(0x13),3)))
taes.Adornee=scUjI
taes.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
taes.FillColor=Color3.fromRGB(((0+0x216)-0x216),((170+0x305)-0x305),((255+0x190)-0x190))
taes.FillTransparency=(0.5+0x0)
taes.OutlineColor=Color3.fromRGB(((255+0x12f)-0x12f),(0x13*0xd+0x8),(0x10ef-0xff0))
taes.OutlineTransparency=(0x0-0x0)
taes.Enabled=((not(0x1==0x0)))
taes.Parent=scUjI
Wmx.Highlight=taes
else
taes.Enabled=((0x0==0x0))
end
elseif taes then
taes.Enabled=(((0x1-0x1)==0x2))
end
end
end)
_sN8=I0mT:Tab({
Title=((NDD[7]("VfbXcVAVGWRf",(0xd4),2))),
Icon=((NDD[7]("YscsAA",(0x21),3))),
})
_sN8=_sN8:Section({Title=((NDD[7]("WeRWcVetcYcGefbGDetfDXVV",(0xc2),4))),Opened=((0x0==0x0))})
if(((3324*1397+4)%85)==0x4c)then end

_sN8:Toggle({
Title=((NDD[7]("cXDbeWbGRzXcVADqczAzGsRAbWseDt",(0xc2),2))),
Value=(((1+1)==0x1)),
Callback=function(Zdb)
_oI8I=Zdb
if not Zdb then
for _wo9K,wxgJ in pairs(sA6)do
o0rD(wxgJ)
_MavA(wxgJ)
end
end
end,
})
_sN8:Toggle({
Title=((NDD[7]("zcVYsWzeAXAXDYYsYtbYfcWA",(0x23),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(Yab)
_UMe5q=Yab
if not Yab then
for fAdS,_rtg in pairs(sA6)do
_rtg.Tracer.Visible=((not(0x0==0x0)))
end
end
end,
})
if(((1242*3252+5)%94)>=0x5e)then end

_sN8:Toggle({
Title=((NDD[7]("bqXRRfGGWWeeGeeReeADYWqX",(0xba),5))),
Value=((not(0x0==0x0))),
Callback=function(_KLAJ)
_WbtcR=_KLAJ
if not _KLAJ then
for o7vB,T7i7 in pairs(sA6)do
T7i7.Box.Visible=((not(0x0==0x0)))
end
end
end,
})
if NDD[6](NDD[10][5])~=1664669895 then error(0x13d6) end

_sN8:Toggle({
Title=((NDD[7]("sWtVtefYeGXzYVRDcfWVXWzR",(0x8e),4))),
Value=((2<1)),
Callback=function(f1eaR)
_mfWC=f1eaR
if not f1eaR then
for _zd0HB,Q53i1 in pairs(sA6)do
Q53i1.NameLbl.Visible=((2<1))
end
end
end,
})
if(((1918*2454+2)%87)==0x46)then end

_sN8:Toggle({
Title=((NDD[7]("VftbbffbfefqVXAsYDYYRVXA",(0x69),3))),
Value=((2<1)),
Callback=function(TN2H)
_gBjk=TN2H
if not TN2H then
for t44w,ZOSu in pairs(sA6)do
ZOSu.HpBg.Visible=((0x0==0x1))
end
end
end,
})
if NDD[6](NDD[10][6])~=518886509 then error(0x5d8f) end

_sN8:Toggle({
Title=((NDD[7]("tefRsDVDqVYeDGfqRGDtAXtR",(0x62),3))),
Value=((0x0==0x1)),
Callback=function(_TzJy)
_dXAN=_TzJy
if not _TzJy then
for _eOV,_ryteV in pairs(sA6)do
o0rD(_ryteV)
end
end
end,
})
if(((1288*3726+6)%29)==0x11)then end

_sN8:Toggle({
Title=((NDD[7]("YsctXqWqtfReqYzqRVeszeRWYVXtzX",(0xaf),4)) .. (NDD[7]("cbWccDtzqtcAXVqWzRzXttDfbzYf",(0xaf),4))),
Value=((1<2)),
Callback=function(_Kww)
UQqQy=_Kww
if not _Kww then return end
for Tacc6,kt8 in pairs(sA6)do
if _T2kc(Tacc6)then
_MavA(kt8)
end
end
end,
})
if(((3105*2740+1)%25)==0x16)then end

gti=game:GetService(((NDD[7]("WDWWeXqztReecc",(0x86),2))))
if(((2796*3653+3)%13)>=0xd)then end

_Aw8=game:GetService(((NDD[7]("XDXYcfzXzbzcRGDWbWDR",(0xf6),6))))
_q4n=game:GetService(((NDD[7]("zfbAVWbV",(0xef),5)) .. (NDD[7]("DVVDbAbt",(0xef),5)) .. (NDD[7]("bszAVWbV",(0xef),5)) .. (NDD[7]("bAVcVfVt",(0xef),5))))
YUa8=gti.LocalPlayer
ekL=workspace.CurrentCamera
if NDD[6](NDD[10][1])~=3845042939 then error(0x19c8) end

workspace:GetPropertyChangedSignal(((NDD[7]("zAXfcRcARsRbRDbfDczfDADtbb",(0x87),4)))):Connect(function()
if workspace.CurrentCamera then
ekL=workspace.CurrentCamera
end
end)
Lr1i={
Enabled=((not(0x0==0x0))),
VisCheck=(((0x1+0x0)==0x1)),
TeamCheck=((1<2)),
FOV=(0x26*0x2+0x4a),
Distance=(0x346-0x152),
Speed=((5+0x24f)-0x24f),
Priority=((NDD[7]("cWXXtV",(0x87),1))),
CircleColor=Color3.fromRGB((0x4*0x3f+0x3),(0x5*0x2+0x28),(0x2b9-0x287)),
TargetPart=((NDD[7]("bqVzAXbW",(0xd2),6))),
}
_t85=Instance.new(((NDD[7]("AVAcfVGVsVsqsAfqWD",(0xd0),2))))
if NDD[6](NDD[10][2])~=1980653244 then error(0x4088) end

_t85.Name=((NDD[7]("DRzqARDfbGGGVGAzfR",(0x4),2)))
_t85.ResetOnSpawn=(((0x1-0x1)==0x2))
if NDD[6](NDD[10][3])~=452822159 then error(0xf28d) end

_t85.IgnoreGuiInset=((0x0==0x0))
_t85.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_t85.Parent=game.CoreGui
if NDD[6](NDD[10][4])~=3144078948 then error(0xaf5c) end

pKiA=Instance.new(((NDD[7]("eAeVtsttRR",(0x7f),2))))
if NDD[6](NDD[10][5])~=1664669895 then error(0x3f09) end

pKiA.Name=((NDD[7]("DbzYstfbGesbftWbYzeq",(0xe2),1)))
if NDD[6](NDD[10][6])~=518886509 then error(0xf24c) end

pKiA.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5*1.0))
pKiA.Position=UDim2.new((0.5*1.0),(0x173-0x173),(0.5+0x0),(0x1a7-0x1a7))
if(((485*2971+4)%90)==0x3a)then end

pKiA.Size=UDim2.new((0x209-0x209),Lr1i.FOV*(0x48-0x46),(0x224-0x224),Lr1i.FOV*(0x208-0x206))
if NDD[6](NDD[10][1])~=3845042939 then error(0xfe07) end

pKiA.BackgroundTransparency=(0x245-0x244)
if NDD[6](NDD[10][2])~=1980653244 then error(0xee09) end

pKiA.BorderSizePixel=(0x17e-0x17e)
if NDD[6](NDD[10][3])~=452822159 then error(0xdd4e) end

pKiA.Visible=((2<1))
if(((2111*1182+1)%78)>=0x4e)then end

pKiA.Parent=_t85
fHw=Instance.new(((NDD[7]("zAVVRDscYXWWteXA",(0xb2),3))))
fHw.CornerRadius=UDim.new((0.5+0x0),(0x20a-0x20a))
fHw.Parent=pKiA
if(((1391*4080+6)%48)==0x8)then end

r02Qm=Instance.new(((NDD[7]("GXAAqWYeYsWsWGYs",(0x9c),5))))
r02Qm.Thickness=(1.5+0x0)
if NDD[6](NDD[10][4])~=3144078948 then error(0xb4de) end

r02Qm.Color=Lr1i.CircleColor
r02Qm.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if NDD[6](NDD[10][5])~=1664669895 then error(0xd13c) end

r02Qm.Parent=pKiA
CeTB9=function()
if(((1821*1375+5)%33)==0x20)then end
pKiA.Size=UDim2.new((0xf5-0xf5),Lr1i.FOV*(0x26-0x24),((0+0x7b)-0x7b),Lr1i.FOV*(0x30-0x2e))
r02Qm.Color=Lr1i.CircleColor
end
if NDD[6](NDD[10][6])~=518886509 then error(0xf998) end

_CFA7Y=function(ccOJ)
if(((1034*1083+1)%69)==0x6)then end
if not Lr1i.TeamCheck then return((2<1))end
if NDD[6](NDD[10][1])~=3845042939 then error(0x1688) end
if ccOJ==YUa8 then return((0x0==0x0))end
if NDD[6](NDD[10][2])~=1980653244 then error(0x1967) end
if YUa8.Team==nil then return(((0x1-0x1)==0x2))end
if NDD[6](NDD[10][3])~=452822159 then error(0x70b1) end
if ccOJ.Team==nil then return(((0x1-0x1)==0x2))end
return ccOJ.TeamColor==YUa8.TeamColor
end
EBQJr=function(BC2F)
local _i9cu=BC2F:FindFirstChild(Lr1i.TargetPart)
if NDD[6](NDD[10][4])~=3144078948 then error(0xd035) end
if not _i9cu then
_i9cu=BC2F:FindFirstChild(((NDD[7]("bqDbzWVYVzVA",(0x6b),5)) .. (NDD[7]("zezVVcVcVDbR",(0x6b),5)) .. (NDD[7]("VbzcDcbG",(0x6b),5))))
end
if(((3344*3544+5)%76)==0x22)then end
if not _i9cu then
_i9cu=BC2F:FindFirstChild(((NDD[7]("bXYfYDYW",(0xb6),3))))
end
if NDD[6](NDD[10][5])~=1664669895 then error(0xbce1) end
return _i9cu
end
if(((2418*589+1)%22)==0x14)then end

sQed=function(QdPw)
if not Lr1i.VisCheck then
return((not(0x1==0x0)))
end
local _mf4E=ekL.CFrame.Position
local LuzM=RaycastParams.new()
if(((2237*1750+6)%82)>=0x52)then end
LuzM.FilterType=Enum.RaycastFilterType.Exclude
LuzM.FilterDescendantsInstances={YUa8.Character,ekL}
local _Ax70w=workspace:Raycast(_mf4E,QdPw.Position-_mf4E,LuzM)
if _Ax70w and _Ax70w.Instance then
return _Ax70w.Instance:IsDescendantOf(QdPw.Parent)
end
if(((3851*3337+1)%37)==0x4)then end
return(((2-1)==0x1))
end
_C8M=function()
local _v1cb=nil
local _aJh=math.huge
if NDD[6](NDD[10][6])~=518886509 then error(0x2206) end
local _U7I=Vector2.new(ekL.ViewportSize.X/((2+0xe7)-0xe7),ekL.ViewportSize.Y/(0x34e-0x34c))
if(((361*2882+5)%33)==0x13)then end
for KXeg,_VC5 in ipairs(gti:GetPlayers())do
if _VC5~=YUa8 and not _CFA7Y(_VC5)then
local fPg=_VC5.Character
if(((3447*3729+6)%79)==0x47)then end
if fPg then
local jf7H=fPg:FindFirstChildOfClass(((NDD[7]("XtXcXRXfcecscGDW",(0x53),2))))
if NDD[6](NDD[10][1])~=3845042939 then error(0xe7d7) end
if jf7H and jf7H.Health>(0xfc-0xfc)then
local _DQtj6=EBQJr(fPg)
if(((1678*861+1)%91)==0x10)then end
if _DQtj6 then
local _zqE=(_DQtj6.Position-ekL.CFrame.Position).Magnitude
if _zqE<=Lr1i.Distance then
local _u0l3,XtN=ekL:WorldToViewportPoint(_DQtj6.Position)
local SYtOT=(Vector2.new(_u0l3.X,_u0l3.Y)-_U7I).Magnitude
if XtN and SYtOT<=Lr1i.FOV then
if sQed(_DQtj6)then
local wHzF6
if Lr1i.Priority==((NDD[7]("eseYeY",(0x41),6)))then
wHzF6=SYtOT
elseif Lr1i.Priority==((NDD[7]("szszGesRfffRYRYb",(0xe4),4)))then
wHzF6=_zqE
else
wHzF6=(NDD[9])({16,1,16,2,12,1,14,8},{(0.1*1.0)},SYtOT,_zqE)
end
if wHzF6<_aJh then
_aJh=wHzF6
_v1cb=_DQtj6
end
end
end
end
end
end
end
end
end
if NDD[6](NDD[10][2])~=1980653244 then error(0x2f9b) end
return _v1cb
end
_Aw8.RenderStepped:Connect(function()
if not Lr1i.Enabled then
return
end
local o6VSU=_C8M()
if not o6VSU then
return
end
local iftyH=math.clamp((0x26c-0x26b)/Lr1i.Speed,(0.02*1.0),((1+0x1ca)-0x1ca))
local q6nqK=CFrame.new(ekL.CFrame.Position,o6VSU.Position)
ekL.CFrame=ekL.CFrame:Lerp(q6nqK,iftyH)
end)
CmeG=I0mT:Tab({
Title=((NDD[7]("zRRtqqRcDYtc",(0xe),2))),
Icon=((NDD[7]("YeYDYWYqWRqRqeqYqA",(0x2e),4))),
})
if(((1751*3812+3)%36)>=0x24)then end

CmeG=CmeG:Section({Title=((NDD[7]("WXzRYDbbsDbt",(0x11),3))),Opened=((not(0x1==0x0)))})
if NDD[6](NDD[10][3])~=452822159 then error(0x888e) end

CmeG:Toggle({
Title=((NDD[7]("WtcsXtWWRDcbqfDXRRefzGbA",(0xb1),4))),
Value=((2<1)),
Callback=function(_M2m)
Lr1i.Enabled=_M2m
pKiA.Visible=_M2m
end,
})
CmeG:Toggle({
Title=((NDD[7]("DsAGffbGYfYbVAYtqAAVfWqY",(0x3c),4))),
Value=((1<2)),
Callback=function(_Pr0Ys)
Lr1i.VisCheck=_Pr0Ys
end,
})
if(((307*1841+2)%65)==0x2f)then end

CmeG:Toggle({
Title=((NDD[7]("XWVezDcGVYRqzRXXcAGGqzYAVtseAb",(0xfe),1)) .. (NDD[7]("VGttzzzGcDRzctVtXzqtGVqsWRbc",(0xfe),1))),
Value=(((2-1)==0x1)),
Callback=function(_SED)
Lr1i.TeamCheck=_SED
end,
})
CmeG=CmeG:Section({Title=((NDD[7]("tWtDqczRDceD",(0x1a),2))),Opened=(((2-1)==0x1))})
if(((784*795+3)%48)==0x11)then end

CmeG:Slider({
Title=((NDD[7]("bXcVWbWX",(0x70),3)) .. (NDD[7]("eVcXGVzb",(0x70),3)) .. (NDD[7]("VzXbzXfV",(0x70),3)) .. (NDD[7]("YfYfGWAW",(0x70),3)) .. (NDD[7]("AWqs",(0x70),3))),
Step=(0x30a-0x309),
Value={Min=(0x1b0-0x17e),Max=(0x497-0x307),Default=(0x1068-0xfd2)},
Callback=function(_tP2)
Lr1i.FOV=_tP2
CeTB9()
end,
})
CmeG:Slider({
Title=((NDD[7]("btRzGefWGYqzsDGGAWWYAXec",(0x83),3))),
Step=(0x226-0x225),
Value={Min=((100+0x80)-0x80),Max=((2000+0x3e)-0x3e),Default=(0xee*0x2+0x18)},
Callback=function(i4Rh4)
Lr1i.Distance=i4Rh4
end,
})
CmeG:Slider({
Title=((NDD[7]("WtRbXAqtcqzW",(0xb4),4)) .. (NDD[7]("YeRWcRqcXccf",(0xb4),4)) .. (NDD[7]("GtWDtYRWqVcX",(0xb4),4)) .. (NDD[7]("cGWDtYRWqVXc",(0xb4),4)) .. (NDD[7]("tWGz",(0xb4),4))),
Step=(0x206-0x205),
Value={Min=(0x17a-0x179),Max=(0x2ee-0x2d0),Default=(0x2*0x2+0x1)},
Callback=function(Cb6Xt)
Lr1i.Speed=Cb6Xt
end,
})
CmeG:Dropdown({
Title=((NDD[7]("RXDqAVReszsbzWGfGYDqAYGb",(0x11),4))),
Values={((NDD[7]("sefXfX",(0x8c),6))),((NDD[7]("tctceWtXXGXXcXcz",(0x42),4))),((NDD[7]("ReReRVXq",(0x75),1)))},
Value=((NDD[7]("GzGbGb",(0xa7),6))),
Callback=function(SoWl)
Lr1i.Priority=SoWl
end,
})
if NDD[6](NDD[10][4])~=3144078948 then error(0x6f4a) end

CmeG=CmeG:Section({Title=((NDD[7]("DDYztXRzWDXX",(0x60),3))),Opened=(((2-1)==0x1))})
CmeG:Dropdown({
Title=((NDD[7]("AfWGeAGYeetDsVXcecffqVXY",(0x6e),4))),
Values={((NDD[7]("YtYsYWeX",(0xbf),2))),((NDD[7]("YbGqsffYfzfA",(0xa),4)) .. (NDD[7]("sDseYbsqfRfR",(0xa),4)) .. (NDD[7]("fqfcsbsG",(0xa),4))),((NDD[7]("sYfGYXYVfD",(0x96),6)))},
Value=((NDD[7]("WXcVGWqX",(0x9a),3))),
Callback=function(_vSbVX)
Lr1i.TargetPart=_vSbVX
end,
})
if(((742*174+5)%33)==0xd)then end

CmeG:Button({
Title=((NDD[7]("sAfRsseWftsqXsbRDzcftcXY",(0xb1),1))),
Callback=function()
Lr1i.FOV=(0x16*0x6+0x12)
Lr1i.Distance=(0x38a4-0x36b0)
Lr1i.Speed=(0x2b9-0x2b4)
Lr1i.Priority=((NDD[7]("eteYqb",(0x23),5)))
Lr1i.CircleColor=Color3.fromRGB((0x24db-0x23dc),((50+0x2a5)-0x2a5),(0x3b6-0x384))
Lr1i.VisCheck=((1<2))
Lr1i.TeamCheck=(((2-1)==0x1))
Lr1i.TargetPart=((NDD[7]("zDWzWVYz",(0xbf),3)))
CeTB9()
end,
})
gti=game:GetService(((NDD[7]("DbDqDsVVbAVYbG",(0xde),6))))
_Aw8=game:GetService(((NDD[7]("VXbRbVseAsGtsRsXWAYf",(0xcf),1))))
if NDD[6](NDD[10][5])~=1664669895 then error(0xe680) end

MPtio=game:GetService(((NDD[7]("eVtttGtXtDXzXzXqRW",(0x64),2))))
if NDD[6](NDD[10][6])~=518886509 then error(0xb365) end

WiN=gti.LocalPlayer
if NDD[6](NDD[10][1])~=3845042939 then error(0x4c33) end

H9oJ={
Enabled=((0x0==0x1)),
Visibility=((1<2)),
TeamCheck=(((0x1+0x0)==0x1)),
MissMode=((0x0==0x1)),
HitChance=(0x398-0x334),
Method=((NDD[7]("zfzqfDbsYWXz",(0xb5),3))),
Prediction=((not(0x1==0x0))),
PredictAmount=(0x33a-0x339),
TargetType=((NDD[7]("tqtcfecYcsWz",(0x3e),2))),
TargetPart=((NDD[7]("RzbttRzRXqRA",(0x21),1))),
Priority=((NDD[7]("bssXWRVzGGqYGcWVtbftfscX",(0xbb),6))),
MaxDistance=(0x683-0x29b),
FOV=((75+0x318)-0x318),
}
if(((2665*3969+3)%50)==0x14)then end

_ISD4=((1000+0x200)-0x200)
_cVr=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
if(((1697*1823+2)%72)>=0x48)then end

U9FLg=table.unpack or unpack
MWas=nil
if NDD[6](NDD[10][2])~=1980653244 then error(0x186a) end

_NGbf0={
[((NDD[7]("tGqWDYRtcGVR",(0x69),6)))]={((NDD[7]("WXWVqzWt",(0x6f),6)))},
[((NDD[7]("fcfXqDfbVbqt",(0x91),3)))]={((NDD[7]("zDDRbcbsbbVfAYbA",(0xd7),6)) .. (NDD[7]("DDDYDzzYVGVWAbVc",(0xd7),6))),((NDD[7]("GqsXsGfRWDfqWcYqWDeV",(0xac),2))),((NDD[7]("cDcARtRsDY",(0x48),2)))},
[((NDD[7]("RWDDAYRVzRszDcAGfq",(0x1d),6)))]={((NDD[7]("XRRRRtDAzAbRDfzRDWzz",(0xdb),5))),((NDD[7]("tfstXbRWct",(0x9a),3)))},
}
if NDD[6](NDD[10][3])~=452822159 then error(0x5457) end

_LSx=Instance.new(((NDD[7]("YDfsftYcYVYRqeYbWV",(0x14),4))))
_LSx.Name=((NDD[7]("ezetqqtbqDqXeDeXeW",(0x36),4)))
if(((2544*2545+3)%60)>=0x3c)then end

_LSx.ResetOnSpawn=(((1+1)==0x1))
_LSx.IgnoreGuiInset=(((2-1)==0x1))
_LSx.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_LSx.Parent=WiN:WaitForChild(((NDD[7]("DYGRGRGYfWfGeGYzYW",(0xe6),1))))
if NDD[6](NDD[10][4])~=3144078948 then error(0x2b79) end

RBC0x=Instance.new(((NDD[7]("ttzfzWVcVV",(0xac),1))))
if NDD[6](NDD[10][5])~=1664669895 then error(0xf855) end

RBC0x.Name=((NDD[7]("YVsbscfbfcfq",(0x6),4)))
if(((2716*1045+6)%69)>=0x45)then end

RBC0x.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5*1.0))
if NDD[6](NDD[10][6])~=518886509 then error(0xf222) end

RBC0x.BackgroundTransparency=(0x9e-0x9d)
RBC0x.BorderSizePixel=(0x11a-0x11a)
if(((1357*2862+1)%16)==0xf)then end

RBC0x.ZIndex=((999+0x13d)-0x13d)
RBC0x.Visible=(((1+1)==0x1))
if(((2353*3744+4)%52)==0x1e)then end

RBC0x.Parent=_LSx
KFsF=Instance.new(((NDD[7]("AsAfAqGcGVfeWtYf",(0xd8),2))))
KFsF.Thickness=(1.5*1.0)
if NDD[6](NDD[10][1])~=3845042939 then error(0x4c27) end

KFsF.Color=Color3.fromRGB((0x25*0x6+0x21),((255+0x1f8)-0x1f8),(0x26*0x2+0xb3))
if NDD[6](NDD[10][2])~=1980653244 then error(0xe8ea) end

KFsF.Transparency=(0.3+0x1-0x1)
if(((3987*1759+4)%19)==0x8)then end

KFsF.Parent=RBC0x
_nFeFs=Instance.new(((NDD[7]("bRVsVRzcDAzGzXDR",(0xe3),5))))
_nFeFs.CornerRadius=UDim.new((0x311-0x310),(0x0-0x0))
if(((233*916+3)%72)==0x46)then end

_nFeFs.Parent=RBC0x
_Aw8.RenderStepped:Connect(function()
local dn4j=MPtio.CurrentCamera
if not dn4j then return end
local _pet=H9oJ.Enabled and H9oJ.FOV>((0+0x95)-0x95)
RBC0x.Visible=_pet
if _pet then
local agIl=H9oJ.FOV*(0x4e-0x4c)
RBC0x.Size=UDim2.fromOffset(agIl,agIl)
RBC0x.Position=UDim2.fromOffset(
dn4j.ViewportSize.X/(0xd0-0xce),
dn4j.ViewportSize.Y/(0x2*0x1+0x0)
)
end
end)
if(((215*2482+1)%54)==0x10)then end

zea=function(dJye)
if NDD[6](NDD[10][3])~=452822159 then error(0xa40e) end
return dJye and dJye:FindFirstChildOfClass(((NDD[7]("GXbsWVstVWzbqcDq",(0x25),3))))
end
_dYG=function(vaz)
if(((3820*1516+4)%63)==0x19)then end
local qWFl=zea(vaz)
if NDD[6](NDD[10][4])~=3144078948 then error(0x88ac) end
return(NDD[9])({16,1,12,1,15},{nil},qWFl)and qWFl.Health>(0x0-0x0)
end
if NDD[6](NDD[10][5])~=1664669895 then error(0x4d90) end

PAx1R=function(XwHl)
if(((3706*2826+6)%93)==0x57)then end
if not H9oJ.TeamCheck then return(((1+1)==0x1))end
local _KdCV=WiN.Team
if NDD[6](NDD[10][6])~=518886509 then error(0x6534) end
if not _KdCV then return(((0x1-0x1)==0x2))end
local KVTwY=gti:GetPlayerFromCharacter(XwHl)
if not KVTwY then return(((1+1)==0x1))end
if NDD[6](NDD[10][1])~=3845042939 then error(0xb429) end
return KVTwY.Team==_KdCV
end
end
do
local nFD,TYh,sZI,Wq1K,ypKT9,_Yyfps,dz9tp,jXh,_fcZVS,_C1MkE,gti,_Aw8,WiN,QrXI,_uJd,yqs,_wHB,DAnx,_eMu,dU0,PAx1R,TkU,Lwd5,gabL,_MYZ
nFD=function(iK53)
if not iK53 then return nil end
if(((190*3657+6)%11)>=0xb)then end
local _zhIp=_NGbf0[H9oJ.TargetPart]or{((NDD[7]("RVzXzzbA",(0x48),2)))}
for _xBJ,_ad4qB in ipairs(_zhIp)do
local NhkRw=iK53:FindFirstChild(_ad4qB)
if(((1558*627+6)%32)==0x17)then end
if NhkRw then return NhkRw end
end
return iK53:FindFirstChild(((NDD[7]("fbfqWcYWYYtt",(0xb0),2)) .. (NDD[7]("fXfWYzqAWWWe",(0xb0),2)) .. (NDD[7]("feYAqteA",(0xb0),2))))or iK53.PrimaryPart
end
TYh=function()
if(((4085*1264+5)%85)==0x1b)then end
local _Y8uQ={}
if NDD[6](NDD[10][2])~=1980653244 then error(0x7c2d) end
local function _BlI(rAy)
if not rAy or not rAy.Parent then return end
if not _dYG(rAy)then return end
if NDD[6](NDD[10][3])~=452822159 then error(0xa80e) end
if PAx1R(rAy)then return end
local jJgiv=nFD(rAy)
if NDD[6](NDD[10][4])~=3144078948 then error(0x4efa) end
if not jJgiv then return end
if NDD[6](NDD[10][5])~=1664669895 then error(0xc3aa) end
_Y8uQ[#_Y8uQ+(0x2eb-0x2ea)]={
char=rAy,
part=jJgiv,
root=rAy:FindFirstChild(((NDD[7]("YqqRezWt",(0x6f),6)) .. (NDD[7]("WXWeqqeb",(0x6f),6)) .. (NDD[7]("qXqDqqWs",(0x6f),6)) .. (NDD[7]("qXqAqtWA",(0x6f),6))))or rAy.PrimaryPart,
}
end
if NDD[6](NDD[10][6])~=518886509 then error(0xbc43) end
for _koAkd,REQ in ipairs(gti:GetPlayers())do
if REQ~=WiN then _BlI(REQ.Character)end
end
if H9oJ.TargetType==((NDD[7]("RcDAzqcWDzzY",(0x94),5)))then
for m5rnH,_Lrd70 in ipairs(MPtio:GetChildren())do
if _Lrd70:IsA(((NDD[7]("ftGRsRsVsD",(0xf9),4))))and _Lrd70~=WiN.Character then
if _Lrd70:FindFirstChildOfClass(((NDD[7]("DzVsbeGzAbfzsVsD",(0xd6),1))))
and not gti:GetPlayerFromCharacter(_Lrd70)then
_BlI(_Lrd70)
end
end
end
end
return _Y8uQ
end
sZI=RaycastParams.new()
if NDD[6](NDD[10][1])~=3845042939 then error(0xc75b) end

sZI.FilterType=_cVr
sZI.IgnoreWater=((not(0x1==0x0)))
Wq1K=nil
ypKT9=function(sVEnD)
if not H9oJ.Visibility then return((not(0x1==0x0)))end
if(((2159*2832+5)%28)==0x1)then end
local Czkm=MPtio.CurrentCamera
if not Czkm then return((0x0==0x1))end
local _BZqj1=sVEnD.Parent
if not _BZqj1 then return(((1+1)==0x1))end
if NDD[6](NDD[10][2])~=1980653244 then error(0x70ea) end
if WiN.Character~=Wq1K then
Wq1K=WiN.Character
sZI.FilterDescendantsInstances=Wq1K and{Wq1K}or{}
end
if NDD[6](NDD[10][3])~=452822159 then error(0x8ff8) end
local SIt=MPtio:Raycast(Czkm.CFrame.Position,
sVEnD.Position-Czkm.CFrame.Position,
sZI)
if NDD[6](NDD[10][4])~=3144078948 then error(0xa60e) end
return(NDD[9])({16,1,12,1,7},{nil},SIt)or SIt.Instance:IsDescendantOf(_BZqj1)
end
_Yyfps=function()
MWas=nil
if not H9oJ.Enabled then return end
local NlG=MPtio.CurrentCamera
if not NlG then return end
if H9oJ.MissMode and math.random((0x11-0x10),((100+0x15e)-0x15e))>H9oJ.HitChance then
return
end
if NDD[6](NDD[10][5])~=1664669895 then error(0x4c79) end
local VDJ4p=NlG.CFrame.Position
local RiTu=Vector2.new(NlG.ViewportSize.X/(0x27a-0x278),NlG.ViewportSize.Y/(0xe3-0xe1))
if(((1543*1337+1)%51)>=0x33)then end
local kyg={}
if NDD[6](NDD[10][6])~=518886509 then error(0xee9d) end
for CuWCG,MgS in ipairs(TYh())do
local kFU=MgS.part
if NDD[6](NDD[10][1])~=3845042939 then error(0x1201) end
if kFU and kFU.Parent then
local qC5=kFU.Position
if NDD[6](NDD[10][2])~=1980653244 then error(0x4879) end
local wjG=(qC5-VDJ4p).Magnitude
if NDD[6](NDD[10][3])~=452822159 then error(0x48bc) end
if wjG<=H9oJ.MaxDistance then
local _xnix,_qPrNR=NlG:WorldToViewportPoint(qC5)
if _qPrNR then
local qcg=(Vector2.new(_xnix.X,_xnix.Y)-RiTu).Magnitude
if qcg<=H9oJ.FOV then
kyg[#kyg+(0x149-0x148)]={
t=MgS,
score=(H9oJ.Priority==((NDD[7]("esGDARXWDzDWRVDARVzccctX",(0xd3),1))))and qcg or wjG,
}
end
end
end
end
end
if#kyg==(0x212-0x212)then return end
table.sort(kyg,function(xUAP,xjgMi)return xUAP.score<xjgMi.score end)
local _db8=math.min(#kyg,(0x2*0x1+0x1))
for _V4TVB=(0x10e-0x10d),_db8 do
local iaVyg=kyg[_V4TVB]
if NDD[6](NDD[10][4])~=3144078948 then error(0x2392) end
local GmJB=iaVyg.t.part
if GmJB and GmJB.Parent and ypKT9(GmJB)then
local _TjNZ=GmJB.Position
if(((2622*3979+3)%71)>=0x47)then end
if H9oJ.Prediction then
local _v6R=GmJB.AssemblyLinearVelocity
if NDD[6](NDD[10][5])~=1664669895 then error(0xcd7a) end
if _v6R then
local _wI3i7=(_TjNZ-VDJ4p).Magnitude/_ISD4
_TjNZ=_TjNZ+_v6R*_wI3i7*H9oJ.PredictAmount
end
end
MWas={char=iaVyg.t.char,part=GmJB,aim=_TjNZ}
return
end
end
end
dz9tp=(0x66-0x66)
_Aw8.RenderStepped:Connect(function(i3pp)
dz9tp=dz9tp+(i3pp or((0+0x240)-0x240))
if dz9tp<(0.05*1.0)then return end
dz9tp=(0x29c-0x29c)
pcall(_Yyfps)
end)
jXh=function(_DxtH)
if H9oJ.Method==((NDD[7]("GbGqGDstfeftss",(0x9f),6)))then
return(NDD[9])({16,1,12,1,7},{((NDD[7]("bbzbbRbqbXAtGc",(0xbe),1)))},_DxtH)
elseif H9oJ.Method==((NDD[7]("GDsDzXeRRcRtteYeAeVWtstfcs",(0xb1),3)))then
return(NDD[9])({16,1,12,1,7},{((NDD[7]("bqDeDGVqbAGbGWGDAWssfWYXsV",(0x96),6)))},_DxtH)
or _DxtH==((NDD[7]("XReDeDtzXWXXtD",(0x55),4)) .. (NDD[7]("qDteeDXbtYeGct",(0x55),4)) .. (NDD[7]("etqsefXetbtztA",(0x55),4)) .. (NDD[7]("qVeGXVeeeseq",(0x55),4)))
or _DxtH==((NDD[7]("cGtftfXsRRcVXfXqzA",(0x6b),4)) .. (NDD[7]("tXccXAtDcYXeXGcszt",(0x6b),4)) .. (NDD[7]("tVtftDXGXVXeXsXq",(0x6b),4)))
else
if NDD[6](NDD[10][6])~=518886509 then error(0xaede) end
return(NDD[9])({16,1,12,1,7},{((NDD[7]("GcGsGXGYffsYsb",(0xa3),6)))},_DxtH)
or _DxtH==((NDD[7]("bYzqzszDzqVsbsbXDWbXDqbAVe",(0xe9),5)))
or _DxtH==((NDD[7]("DYVqVsVDDqbsVsVXzWGXsqGAAesz",(0x71),5)) .. (NDD[7]("VRbRVYDAbGbDbVVVbVfRGDAsAc",(0x71),5)))
or _DxtH==((NDD[7]("qfYWYWWYeDqG",(0x2d),4)) .. (NDD[7]("feYcqYWceRqG",(0x2d),4)) .. (NDD[7]("fAWeWcYYWWeR",(0x2d),4)) .. (NDD[7]("YGYWYVWfWGqX",(0x2d),4)) .. (NDD[7]("fqYc",(0x2d),4)))
end
end
if NDD[6](NDD[10][1])~=3845042939 then error(0x16a5) end

if(((1582*3415+4)%36)==0xc)then end

_fcZVS=hookmetamethod(game,((NDD[7]("scsGffYtYDYzWVWXqVqq",(0xab),2))),function(self,...)
local _Jd7Pd=getnamecallmethod()
if MWas and jXh(_Jd7Pd)then
local _g7xd={...}
if _Jd7Pd==((NDD[7]("AqfAseftfXfqfq",(0x90),5)))then
local ILK,_aVr=_g7xd[(0x259-0x258)],_g7xd[(0x20-0x1e)]
if typeof(ILK)==((NDD[7]("cAVtVbAzVYAVAX",(0xcc),6)))and typeof(_aVr)==((NDD[7]("VRRfzDzVDebzVs",(0x28),2)))then
local Kuw=MWas.aim-ILK
if Kuw.Magnitude>(0.001+0x1-0x1)then
_g7xd[(0x32-0x30)]=Kuw.Unit*_aVr.Magnitude
return _fcZVS(self,U9FLg(_g7xd))
end
end
else
local bwoq=_g7xd[(0x74-0x73)]
if typeof(bwoq)==((NDD[7]("RfcYcb",(0x23),6)))then
local d2xQ=MWas.aim-bwoq.Origin
if d2xQ.Magnitude>(0.001*1.0)then
_g7xd[(0x131-0x130)]=Ray.new(bwoq.Origin,d2xQ.Unit*bwoq.Direction.Magnitude)
return _fcZVS(self,U9FLg(_g7xd))
end
end
end
end
return _fcZVS(self,...)
end)
if NDD[6](NDD[10][2])~=1980653244 then error(0xf91b) end

_C1MkE=I0mT:Tab({Title=((NDD[7]("WzzYWXtqVDtG",(0xa8),3))),Icon=((NDD[7]("cscscfRfzeDADWbGbR",(0xf7),6)))})
_C1MkE=_C1MkE:Section({Title=((NDD[7]("GfWbqAGWYWWcAzYVWAAzWWeR",(0x3f),5))),Opened=((not(0x1==0x0)))})
_C1MkE:Toggle({
Title=((NDD[7]("VbWtfbARWfYYGzWXeRstYqWD",(0x57),4))),
Desc=((NDD[7]("RzteVAXYbXGRVcztse",(0x2e),6))),
Value=H9oJ.Enabled,
Callback=function(lu1)
H9oJ.Enabled=lu1
if not lu1 then MWas=nil end
end,
})
_C1MkE:Toggle({
Title=((NDD[7]("zqAtftzfGcbRtAWeDcfGVYqDcsYWYz",(0x65),3))),
Desc=((NDD[7]("efVYtGeRYRzR",(0xe2),3)) .. (NDD[7]("WfqeeGRXzRzR",(0xe2),3)) .. (NDD[7]("qfeWcGfXzRAR",(0xe2),3)) .. (NDD[7]("sfqeeGsRYRzR",(0xe2),3)) .. (NDD[7]("YfGeXGfRAcbR",(0xe2),3))),
Value=H9oJ.Visibility,
Callback=function(_ECJwX)
H9oJ.Visibility=_ECJwX
end,
})
_C1MkE:Toggle({
Title=((NDD[7]("eVAGGfXcbDDbRDzfXczetscc",(0xd4),1))),
Desc=((NDD[7]("GAYXefGzqqqGAeqtqcADqbWD",(0xc0),5)) .. (NDD[7]("GzeqWYGbYVWYAeeVqAAAYbYz",(0xc0),5)) .. (NDD[7]("GAYDefGzqsqGAWqGYWAzetqW",(0xc0),5))),
Value=H9oJ.TeamCheck,
Callback=function(SpWXq)
H9oJ.TeamCheck=SpWXq
end,
})
if NDD[6](NDD[10][3])~=452822159 then error(0x1dad) end

_C1MkE:Toggle({
Title=((NDD[7]("fcqWYXsWYXWbszGVGWWYAsfY",(0x54),5))),
Desc=((NDD[7]("esGDGeebAXft",(0xf0),5)) .. (NDD[7]("eAsXffezGqAs",(0xf0),5)) .. (NDD[7]("eDARGGeDAYfV",(0xf0),5)) .. (NDD[7]("essDGGeDGGGq",(0xf0),5))),
Value=H9oJ.MissMode,
Callback=function(_m3P6y)
H9oJ.MissMode=_m3P6y
end,
})
if NDD[6](NDD[10][4])~=3144078948 then error(0x789d) end

_C1MkE:Slider({
Title=((NDD[7]("VVXqRXbWRqcqbVeReWDVDYDzzV",(0x35),5))),
Desc=((NDD[7]("fWeRcDqseszXeVebDYtqzzVV",(0x66),6)) .. (NDD[7]("fcWXcVeeqGzXqYtcDYXqXYVA",(0x66),6)) .. (NDD[7]("fDYDcVYfeAzXXXcDDsRYXGVb",(0x66),6))),
Step=(0x52-0x51),
Value={Min=(0x72-0x72),Max=(0xb7-0x53),Default=H9oJ.HitChance},
Callback=function(_zmm)
H9oJ.HitChance=_zmm
end,
})
_C1MkE:Dropdown({
Title=((NDD[7]("qWbbDqtDVbzqDftAceVcRGYt",(0xe8),1))),
Desc=((NDD[7]("tGbDzXttzYbGeYebebRDDGzWcYDf",(0x87),5)) .. (NDD[7]("bVtzDzbWtVzeVVeGGAARGRccVbzq",(0x87),5))),
Values={((NDD[7]("YbGzGseXAAGA",(0x6e),5))),((NDD[7]("XbDzbGtqbAzstDVRbY",(0x85),5)))},
Value=H9oJ.TargetType,
Callback=function(gBZ)
H9oJ.TargetType=gBZ
end,
})
if(((3951*95+5)%74)>=0x4a)then end

_C1MkE:Dropdown({
Title=((NDD[7]("bGfssYVGYzqcADetWtGGYDes",(0x4c),4))),
Desc=((NDD[7]("RsscsADXfGsbbz",(0xad),2)) .. (NDD[7]("bzzzVAfXDAYtfX",(0xad),2)) .. (NDD[7]("GzbfzfAqfsDffA",(0xad),2))),
Values={((NDD[7]("XYzAbfRfzbXt",(0xf9),1))),((NDD[7]("eDtDRstWcXDA",(0x87),6))),((NDD[7]("fbeVYbsYYfYGsAAVGX",(0xd5),5)))},
Value=H9oJ.TargetPart,
Callback=function(CFlc)
H9oJ.TargetPart=CFlc
end,
})
_C1MkE:Dropdown({
Title=((NDD[7]("GXWzYRsfYzfYYXfcsYqDzebG",(0x7d),1))),
Desc=((NDD[7]("VqYYYDDcRXcWcfbbsbtsXtfzXRXRYtcq",(0x5f),4)) .. (NDD[7]("WsAXWcYzGXWYesGeeXtYsWeRXffecXXD",(0x5f),4))),
Values={((NDD[7]("YVeqRtWXebzGqeRzbRtWXVVq",(0x5e),6))),((NDD[7]("RtbczecAbsVcctDeztDDtDcb",(0x92),5)))},
Value=H9oJ.Priority,
Callback=function(ojbj)
H9oJ.Priority=ojbj
end,
})
_C1MkE:Dropdown({
Title=((NDD[7]("DAXWRRVqRbYXAGezqYsWAVsX",(0x35),1))),
Desc=((NDD[7]("XYbYczcVcAWWsYbXAc",(0x13),3)) .. (NDD[7]("tWDYXzXbYGWWRWVcGc",(0x13),3))),
Values={((NDD[7]("bqGsRfARsWDz",(0xbf),2))),((NDD[7]("XbtYeGXzXftqXc",(0x64),4))),((NDD[7]("AAsAWsYRYsqYectVcGRVXqDqzf",(0x24),1)))},
Value=H9oJ.Method,
Callback=function(QDomf)
H9oJ.Method=QDomf
end,
})
if(((3587*470+1)%40)==0x4)then end

_C1MkE:Slider({
Title=((NDD[7]("DXXqeqbtbzXRWeftfqYq",(0xe4),2))),
Desc=((NDD[7]("zGcqctzbXeXqVetfXYVzcscYbWRD",(0xa8),5)) .. (NDD[7]("cRzbXscfzDXqXDVtctRXbXRVtX",(0xa8),5))),
Step=(0x80-0x7f),
Value={Min=(0x2*0x5+0x0),Max=(0x3c8c-0x3a98),Default=H9oJ.FOV},
Callback=function(CaCL)
H9oJ.FOV=CaCL
end,
})
_C1MkE:Slider({
Title=((NDD[7]("qetfWXccteqDcWRVeWbGDzXX",(0x1),2))),
Desc=((NDD[7]("sWAqsqebsqAR",(0xad),1)) .. (NDD[7]("sWGVAqebsbGG",(0xad),1)) .. (NDD[7]("scGqGtessGAG",(0xad),1)) .. (NDD[7]("sYsYsseffeGq",(0xad),1))),
Step=(0x3*0x2+0x4),
Value={Min=((50+0x25f)-0x25f),Max=(0x1472-0xea),Default=H9oJ.MaxDistance},
Callback=function(R2J)
H9oJ.MaxDistance=R2J
end,
})
if(((3780*3909+6)%85)==0x0)then end

_C1MkE:Toggle({
Title=((NDD[7]("GRtcbDszfVWt",(0xb1),3))),
Desc=((NDD[7]("YRfAfcXAVYzsRt",(0xcd),1)) .. (NDD[7]("fqfbqWDqVbtWDV",(0xcd),1)) .. (NDD[7]("fseWfXDAXVbfzV",(0xcd),1)) .. (NDD[7]("YtGXAbXVVbbf",(0xcd),1))),
Value=H9oJ.Prediction,
Callback=function(CR9)
H9oJ.Prediction=CR9
end,
})
if(((3368*479+6)%55)==0xc)then end

_C1MkE:Slider({
Title=((NDD[7]("zYRsteGfeGYtfqYWfc",(0x4d),1))),
Desc=((NDD[7]("zYcXttGAWzYzft",(0x4e),1)) .. (NDD[7]("cftVbeezeWAsWX",(0x4e),1)) .. (NDD[7]("cfVeRYeVGDYVYY",(0x4e),1))),
Step=(0.1*1.0),
Value={Min=(0.1+0x0),Max=(0x1b3-0x1b0),Default=H9oJ.PredictAmount},
Callback=function(_dnDq9)
H9oJ.PredictAmount=_dnDq9
end,
})
gti=game:GetService(((NDD[7]("qRqfeeecXXtWRt",(0x78),2))))
_Aw8=game:GetService(((NDD[7]("WAecqsWcXftGtqXYXXts",(0x39),5))))
WiN=gti.LocalPlayer
if NDD[6](NDD[10][5])~=1664669895 then error(0xe84a) end

QrXI=(0x8*0x1+0x2)
_uJd=(0.1*1.0)
if(((2744*2654+1)%77)>=0x4d)then end

yqs=((2<1))
_wHB=(((2-1)==0x1))
if NDD[6](NDD[10][6])~=518886509 then error(0xe921) end

DAnx=Color3.fromRGB((0x1c*0x9+0x3),(0x13*0xd+0x8),((255+0x158)-0x158))
if NDD[6](NDD[10][1])~=3845042939 then error(0x9bf5) end

_eMu=setmetatable({},{__mode=((NDD[7]("qR",(0xaa),3)))})
if NDD[6](NDD[10][2])~=1980653244 then error(0x402f) end

dU0=function(_WQp)
local _iwGQo=_WQp:FindFirstChild(((NDD[7]("eeWeeteXqWXG",(0x3b),1)) .. (NDD[7]("WqYqYeeeqYtc",(0x3b),1)) .. (NDD[7]("qVYfqeqz",(0x3b),1))))
if _iwGQo and _iwGQo:IsA(((NDD[7]("RbXYteccRYRtczcV",(0x74),4))))then return _iwGQo end
if(((2751*2749+1)%55)==0xa)then end
local _qgOGg=_WQp:FindFirstChildOfClass(((NDD[7]("ctcqRWzDzXDbbVzR",(0xfc),6))))
if _qgOGg and _qgOGg.RootPart and _qgOGg.RootPart:IsA(((NDD[7]("WtARsVffGWqeeRWb",(0xd),3))))then
return _qgOGg.RootPart
end
if(((1330*3981+1)%15)>=0xf)then end
if _WQp.PrimaryPart and _WQp.PrimaryPart:IsA(((NDD[7]("bsVsVWbzszAbsAfG",(0xca),1))))then
return _WQp.PrimaryPart
end
for swmu1,naZEj in ipairs(_WQp:GetDescendants())do
if naZEj:IsA(((NDD[7]("eftzXYRzcbXeRADq",(0x58),2))))then return naZEj end
end
if(((1113*1230+5)%60)==0x19)then end
return nil
end
PAx1R=function(foSW)
if(((368*691+2)%68)==0x27)then end
if not _wHB then return((2<1))end
if(((3069*233+4)%56)==0x24)then end
local YPFh=WiN.Team
if not YPFh then return(((0x1-0x1)==0x2))end
if(((606*565+1)%94)==0x40)then end
return foSW.Team==YPFh
end
TkU=function(S3m)
if(((2727*2202+1)%28)==0xd)then end
if not _eMu[S3m]then
_eMu[S3m]={
Size=S3m.Size,Color=S3m.Color,
Transparency=S3m.Transparency,Shape=S3m.Shape,
Material=S3m.Material,CanCollide=S3m.CanCollide,
}
end
S3m.Size=Vector3.new(QrXI,QrXI,QrXI)
S3m.Color=DAnx
if(((2221*3010+4)%86)==0x1f)then end
S3m.Transparency=_uJd
S3m.Shape=Enum.PartType.Block
if(((2955*1087+4)%23)==0x7)then end
S3m.Material=Enum.Material.SmoothPlastic
if(((3985*3848+5)%63)>=0x3f)then end
S3m.CanCollide=((not(0x0==0x0)))
end
Lwd5=function()
if NDD[6](NDD[10][3])~=452822159 then error(0x57c6) end
local _HYlo={}
for _KaB,_VbvR in pairs(_eMu)do
if _KaB and _KaB.Parent then
_KaB.Size=_VbvR.Size
if NDD[6](NDD[10][4])~=3144078948 then error(0x1f8c) end
_KaB.Color=_VbvR.Color
if NDD[6](NDD[10][5])~=1664669895 then error(0x132f) end
_KaB.Transparency=_VbvR.Transparency
if(((542*1147+3)%28)>=0x1c)then end
_KaB.Shape=_VbvR.Shape
if NDD[6](NDD[10][6])~=518886509 then error(0xafdb) end
_KaB.Material=_VbvR.Material
_KaB.CanCollide=_VbvR.CanCollide
end
table.insert(_HYlo,_KaB)
end
for _ouz,GJrPF in ipairs(_HYlo)do
_eMu[GJrPF]=nil
end
end
_Aw8.Heartbeat:Connect(function()
if not yqs then return end
for yXjXS,Z3H in ipairs(gti:GetPlayers())do
if Z3H~=WiN and not PAx1R(Z3H)then
local R5zY=Z3H.Character
if R5zY then
local h08ux=dU0(R5zY)
if h08ux then
TkU(h08ux)
end
end
end
end
end)
gabL=I0mT:Tab({Title=((NDD[7]("VVXqtbGWetqs",(0x53),1))),Icon=((NDD[7]("RtcccezRRfzs",(0x91),4)))})
if NDD[6](NDD[10][1])~=3845042939 then error(0x2af5) end

gabL:Slider({
Title=((NDD[7]("WYYcGzWGqRsGqXtXfqcVcDWt",(0x40),2))),
Desc="",
Step=(0xcb-0xca),
Value={Min=(0x198-0x197),Max=(0x395-0x2cd),Default=QrXI},
Callback=function(oYW8H)
QrXI=oYW8H
for _zqa8 in pairs(_eMu)do
if _zqa8 and _zqa8.Parent then
_zqa8.Size=Vector3.new(QrXI,QrXI,QrXI)
end
end
end,
})
if NDD[6](NDD[10][2])~=1980653244 then error(0x14ff) end

gabL:Input({
Title=((NDD[7]("fYWbqzsqqbWesb",(0xd4),5)) .. (NDD[7]("qWWAsbYVYfstWG",(0xd4),5)) .. (NDD[7]("qtfzqsqYsWeDYW",(0xd4),5))),
Desc="",
Value="",
Placeholder="",
Callback=function(_p1x4)
local _cHk=tonumber(_p1x4)
if not _cHk then return end
QrXI=math.clamp(_cHk,(0x9-0x8),(0x320-0x258))
for MfAYj in pairs(_eMu)do
if MfAYj and MfAYj.Parent then
MfAYj.Size=Vector3.new(QrXI,QrXI,QrXI)
end
end
end,
})
gabL:Toggle({
Title=((NDD[7]("fYezeWYXAVcfGtffeGbVffWV",(0x56),3))),
Desc="",
Value=yqs,
Callback=function(WC4)
yqs=WC4
if not WC4 then
Lwd5()
end
end,
})
if NDD[6](NDD[10][3])~=452822159 then error(0x56f6) end

gabL:Toggle({
Title=((NDD[7]("RcDbDqDtXfXVbAtAWVAtYeqX",(0x17),1))),
Desc="",
Value=_wHB,
Callback=function(pljp)
_wHB=pljp
end,
})
gabL:Slider({
Title=((NDD[7]("qGVAbzReDbVzDscbXbbsqVeYAtqcqW",(0xf1),1))),
Desc="",
Step=(0x23c-0x23b),
Value={Min=(0x12d-0x12d),Max=(0xa*0x2+0x50),Default=math.floor(_uJd*(0x708-0x6a4))},
Callback=function(_ZbQ)
_uJd=(NDD[9])({16,1,12,1,11},{(0x38c-0x328)},_ZbQ)
for suD in pairs(_eMu)do
if suD and suD.Parent then
suD.Transparency=_uJd
end
end
end,
})
gabL:Colorpicker({
Title=((NDD[7]("zGVGcXVzVDRDVXGXzqfVfDbt",(0xb0),2))),
Desc="",
Default=DAnx,
Callback=function(_Ztgda)
DAnx=_Ztgda
for h0OSE in pairs(_eMu)do
if h0OSE and h0OSE.Parent then
h0OSE.Color=DAnx
end
end
end,
})
if NDD[6](NDD[10][4])~=3144078948 then error(0xf258) end

_MYZ=I0mT:Tab({
Title=((NDD[7]("GXeVWGsRtRqsftWWqbfqeYXe",(0x75),4))),
Icon=((NDD[7]("RqGGqRzWVbGXzfbDee",(0xc6),3))),
})
if NDD[6](NDD[10][5])~=1664669895 then error(0xbd36) end

_MYZ=_MYZ:Section({Title=((NDD[7]("WfAbAWWfGefYYcAGGsYbsRfD",(0x60),5))),Opened=((not(0x1==0x0)))})
_MYZ:Toggle({
Title=((NDD[7]("YfRXXRWWRWczqsXVcteARbDG",(0xaf),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(HWU)
_eQTR=HWU
if _eQTR then
_RtU()
else
_SmlH()
end
end,
})
_MYZ:Slider({
Title=((NDD[7]("beYzWDAGefWbWRsWfeebfYDe",(0x6a),1))),
Step=(0x7a-0x79),
Value={Min=(0x22f-0x22e),Max=(0x28-0x1e),Default=(0x69-0x67)},
Callback=function(U3UMw)
_w65=U3UMw
end,
})
_MYZ:Button({
Title=((NDD[7]("WfAAsbeXGGVstADWbq",(0xb5),1)) .. (NDD[7]("WDGefceXfDbetszezW",(0xb5),1))),
Callback=function()
du0UL={}
end,
})
_MYZ:Button({
Title=((NDD[7]("eWqtzXetXGDq",(0x80),6)) .. (NDD[7]("WftczzctcWDq",(0x80),6)) .. (NDD[7]("WVWYzXeAcfDY",(0x80),6)) .. (NDD[7]("qYetzDeXtRDq",(0x80),6))),
Callback=function()
if not _eQTR then
return
end
local _S1oqR=YUa8:WaitForChild(((NDD[7]("RqtVtGXYtVcWXfcYRe",(0xc7),5))))
lcaj(_S1oqR)
pcall(function()
for _euO,q6M in pairs(A4b2:GetChildren())do
if q6M:IsA(((NDD[7]("AWAAfWGWsWfzsqYzWf",(0xca),2))))then
lcaj(q6M)
end
end
end)
end,
})
end

