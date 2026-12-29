--[[ This file is protected by ylw ]]
local CCi={}
CCi[1],CCi[2],CCi[3]=string.byte,string.char,table.concat
CCi[4]=(function()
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
CCi[6]=function(s)
local h=0
for i=1,#s do h=(h*131+CCi[1](s,i))%0x100000000 end
return h%0x100000000
end
CCi[5]={}
do local t="VsfRebAzYWGXtcqD" for i=1,#t do CCi[5][CCi[1](t,i)]=i-1 end end
CCi[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=CCi[2](CCi[4](CCi[5][CCi[1](s,i*2-1)]*16+CCi[5][CCi[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=CCi[2]((CCi[5][CCi[1](s,i*2-1)]*16+CCi[5][CCi[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=CCi[4](CCi[5][CCi[1](s,i*2-1)]*16+CCi[5][CCi[1](s,i*2)],(k*j)%256) o[j]=CCi[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=CCi[2]((CCi[5][CCi[1](s,i*2-1)]*16+CCi[5][CCi[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=CCi[2](CCi[4](CCi[5][CCi[1](s,i*2-1)]*16+CCi[5][CCi[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=CCi[5][CCi[1](s,i*2-1)]*16+CCi[5][CCi[1](s,i*2)] o[j]=CCi[2]((255-((e-(k+j*9)%256))%256)) end
end
return CCi[3](o)
end
CCi[9]=function(KZZ,Eq4,...)
local AVY={}
local _yCP=0
local TT={...}
local jJO=1
while jJO<=#KZZ do
local BXS=KZZ[jJO]
if BXS==12 then jJO=jJO+1 _yCP=_yCP+1 AVY[_yCP]=Eq4[KZZ[jJO]]
elseif BXS==19 then jJO=jJO+1 _yCP=_yCP+1 AVY[_yCP]=TT[KZZ[jJO]]
elseif BXS==8 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]+AVY[_yCP+1]
elseif BXS==13 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]-AVY[_yCP+1]
elseif BXS==2 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]*AVY[_yCP+1]
elseif BXS==1 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]/AVY[_yCP+1]
elseif BXS==9 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]%AVY[_yCP+1]
elseif BXS==5 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]//AVY[_yCP+1]
elseif BXS==15 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]^AVY[_yCP+1]
elseif BXS==14 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]..AVY[_yCP+1]
elseif BXS==7 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]==AVY[_yCP+1]
elseif BXS==17 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]~=AVY[_yCP+1]
elseif BXS==18 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]<AVY[_yCP+1]
elseif BXS==6 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]<=AVY[_yCP+1]
elseif BXS==4 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]>AVY[_yCP+1]
elseif BXS==11 then _yCP=_yCP-1 AVY[_yCP]=AVY[_yCP]>=AVY[_yCP+1]
elseif BXS==16 then AVY[_yCP]=-AVY[_yCP]
elseif BXS==3 then AVY[_yCP]=not AVY[_yCP]
elseif BXS==10 then AVY[_yCP]=#AVY[_yCP]
end
jJO=jJO+1
end
return AVY[_yCP]
end
do
local ok3,b=pcall(function() return CCi[1]("A",1)==65 and CCi[2](66)=="B" and CCi[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1230) end
end
CCi[10]={"94ffb17d65a316751dc5f1020fc2","64f255e19ef1e474cb6d2f45","608a5c0cd3a040","8449dfbeaf047af0deb301"}
if CCi[6](CCi[10][1])~=1344759042 or CCi[6](CCi[10][2])~=2428800859 or CCi[6](CCi[10][3])~=2950537126 or CCi[6](CCi[10][4])~=267184406 then error(0xb47c) end
CCi[11]=loadstring or load;
local kRgs4=CCi[11](game:HttpGet(((CCi[7]("fDRXfzftsGsscssRDAVVXAGDXRqbcXcYcsXq",(0x4f),2)) .. (CCi[7]("RfsDqqfbfVVccssVVRDRDXqqqYcbcctWcVtX",(0x4f),2)) .. (CCi[7]("RsfzfefVqVscVWVsVzXcXeGDGGGRWtcXtWtD",(0x4f),2)) .. (CCi[7]("ftfWsqcsVGDqqDDeGDqzcXttcsYttW",(0x4f),2)))))()
local gjpJ=kRgs4:CreateWindow({
Title=((CCi[7]("fzfGbGVXDDDGVG",(0x4e),6))),
Icon=((CCi[7]("VfDXqYDV",(0x6e),4))),
Author=((CCi[7]("AezAsYAtbGAV",(0xf9),4))),
Folder=((CCi[7]("XWWcWfWYfsbcAf",(0xf9),5))),
Background=((CCi[7]("AbbfsAeReDRXeVfqfbqAcDqRsbVXVYVsqq",(0x7f),2)) .. (CCi[7]("AYsqbzefeRRcDXDAqDqYfzsbsXVVqcXtDR",(0x7f),2)) .. (CCi[7]("bDbVbbsVecRzfcfGfAqAfRVDVzVctRVeqz",(0x7f),2)) .. (CCi[7]("bbbReWbVeAeseRReffsAsbsVVRVYDcXtDe",(0x7f),2)) .. (CCi[7]("bcbcbYVDsRVbDDDGDfqDqWcqcfcstcteXz",(0x7f),2))),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x6f*0x2+0x166),(0xe*0x20+0xc)),
Transparency=(0.0+0x0),
Theme=((CCi[7]("fAfAVqqG",(0x9f),2))),
SideBarWidth=(0x16a8-0x15e0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
do
local _R4rj8=_G
if(((1877*2385+3)%18)==0x4)then end
if type(getgenv)==((CCi[7]("YRYzWsADAceDbtfq",(0xd8),1)))then
local WE16,_wPKlY=pcall(getgenv)
if(((2719*3664+1)%78)==0x0)then end
if WE16 and type(_wPKlY)==((CCi[7]("teGtGYGcGs",(0xab),4)))then
_R4rj8=_wPKlY
end
end
_R4rj8.LeifYe=_R4rj8.LeifYe or{}
_R4rj8.LeifYe.Window=gjpJ
if CCi[6](CCi[10][1])~=1344759042 then error(0x97a9) end
_R4rj8.LeifYe.WindUI=kRgs4
end
if CCi[6](CCi[10][2])~=2428800859 then error(0xdd5c) end
local _HRym=gjpJ.UIElements.Main
if CCi[6](CCi[10][3])~=2950537126 then error(0x51a3) end
if _HRym then
local JLpk=Instance.new(((CCi[7]("ztzXzYzeADezRARX",(0xdf),2))))
if(((1827*3356+1)%39)==0xb)then end
JLpk.Name=((CCi[7]("YeYRYVztzzeDbGARbRff",(0xd9),2)))
JLpk.Thickness=(1.5+0x0)
if CCi[6](CCi[10][4])~=267184406 then error(0xe34a) end
JLpk.Color=Color3.fromRGB((0xa*0x6+0x0),(0xce4-0xc4e),((255+0x2cf)-0x2cf))
JLpk.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local wf0=Instance.new(((CCi[7]("RWRVtsqststWcRGfXGWb",(0x5f),1))))
if(((3488*2106+3)%11)==0x7)then end
wf0.Name=((CCi[7]("DVsbsWVeqsVzDsqDqDqAqGqX",(0x4d),4)))
wf0.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x98-0x98),Color3.fromRGB((0x24*0x2+0x80),(0x2*0x2+0xe7),(0x61*0x2+0x3d))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0x254)-0x254),(0xe*0x2+0xa2),(0x11f-0x20))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0x2fd)-0x2fd),(0x5*0x1a+0x0),(0x1fe0-0x1ee1))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2*0x2+0x10),(0x7*0xa+0x0),(0x2ad-0x1e5))),
ColorSequenceKeypoint.new((0x3c-0x3b),Color3.fromRGB((0x28-0x20),(0x1f8-0x1e4),(0xc3-0x87)))
})
wf0.Enabled=(((2-1)==0x1))
wf0.Offset=Vector2.new(((0+0x103)-0x103),(0x29-0x29))
JLpk.Parent=_HRym
if CCi[6](CCi[10][1])~=1344759042 then error(0x9547) end
wf0.Parent=JLpk
if(((648*3754+1)%52)==0xd)then end
task.spawn(function()
local emq=((40+0x230)-0x230)
while _HRym and _HRym.Parent do
task.wait((0.01+0x0))
wf0.Rotation=(wf0.Rotation+emq*(0.1*1.0))%(0x2328-0x21c0)
end
end)
end
gjpJ:EditOpenButton({
Title=((CCi[7]("YczGRGzWzbAGeG",(0xf7),2))),
Icon="",
CornerRadius=UDim.new((0x1f4-0x1f4),(0x1c5-0x1b5)),
StrokeThickness=(0x12-0x10),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x225-0x225),Color3.fromRGB((0x1a90-0x19c8),(0x4*0x3a+0x3),(0x42*0x2+0x7b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x6*0x2+0x4e),((170+0x7d)-0x7d),((255+0x85)-0x85))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x21c-0x1fe),(0xe*0x7+0xc),((255+0x265)-0x265))),
ColorSequenceKeypoint.new((0x13-0x12),Color3.fromRGB((0x5*0x2+0x0),(0xc*0x2+0x6),(0x20*0x2+0x10)))
}),
Draggable=((1<2)),
})
gjpJ:Tag({
Title=((CCi[7]("fqesWYYA",(0xe8),3)) .. (CCi[7]("qGqADGqR",(0xe8),3)) .. (CCi[7]("tXbfYqWf",(0xe8),3)) .. (CCi[7]("cqRRbXYA",(0xe8),3)) .. (CCi[7]("eGVV",(0xe8),3))),
Color=Color3.fromHex(((CCi[7]("fqRYfVfGsfstDf",(0xc8),2))))
})
gjpJ:Tag({
Title=((CCi[7]("qYXqXAXRGtGGGfGf",(0x69),4))),
Color=Color3.fromHex(((CCi[7]("eWAzsGDtcAGYce",(0xe6),3))))
})
gjpJ:Tag({
Title=((CCi[7]("XtqsttYzqtqbYcDWtzWcqVtqezGV",(0xab),5)))..os.date(((CCi[7]("qqVsftzDVAfcRDVz",(0x55),3)))),
Color=Color3.fromHex(((CCi[7]("YszbAtAbAYbqAG",(0x85),6))))
})
if(((2924*2281+6)%64)==0x39)then end
local lkN=gjpJ:Tab({
Title=((CCi[7]("sXsXAYfYDGbRszDARDVAqAfG",(0x3d),2))),
Icon=((CCi[7]("fDRDVXsY",(0x40),1))),
})
local hq9=lkN:Section({Title=((CCi[7]("YqXqADARbqAq",(0xb2),6)) .. (CCi[7]("XzXVGezAGRbb",(0xb2),6)) .. (CCi[7]("GfWqWfYt",(0xb2),6))),Opened=(((2-1)==0x1))})
hq9:Paragraph({
Title=((CCi[7]("VesYszVDteDY",(0x43),4)) .. (CCi[7]("sccRVecGcftD",(0x43),4)) .. (CCi[7]("qAqectct",(0x43),4))),
Desc=((CCi[7]("secDVtYqAeeqYVRGsqzbVzstAeVtsXGVeqqqDDefsfVcRVqGDffeqXczsAXDcsVzXXGtfDAbRVbcqezAYXcRzXYG",(0x42),4)) .. (CCi[7]("qYWYAWeqYWbGfczDfbRGzVVfVtAVsGDeYWXDYGXzRXqXDDfttqcqstXDtqVccfGeVVtztGDstVWDsXbssteWttAt",(0x42),4)) .. (CCi[7]("AsWXeRAbYGfGRXzqeqeWAXRqsbbcDDVeYWXDYGXzWAWWRVcVqGfftVXcsftGtsVRGRXeztAqqXYtYfcGGtWV",(0x42),4))),
Image=((CCi[7]("tXXXXbGD",(0xd),6))),
ImageSize=((40+0x27b)-0x27b),
})
if(((2513*1685+1)%67)==0x13)then end
local j1q=lkN:Section({Title=((CCi[7]("DAGfXcYztqGfAcRb",(0xad),1)) .. (CCi[7]("qtDADGcstVtGfAfz",(0xad),1))),Opened=((2<1))})
if CCi[6](CCi[10][2])~=2428800859 then error(0x2d97) end
j1q:Paragraph({
Title=((CCi[7]("RcsXqfDq",(0x64),1)) .. (CCi[7]("bsfzqqXY",(0x64),1)) .. (CCi[7]("fzeDGbGY",(0x64),1)) .. (CCi[7]("bDeDGbGG",(0x64),1))),
Desc=((CCi[7]("GVYDqszAGftcAVYzXWfAAtbsWceWfYYGDzXqqz",(0x85),2)) .. (CCi[7]("fGbGeYeqeXsfRXDWYRbAGXezAtWzVbttDbXRqW",(0x85),2)) .. (CCi[7]("RbbqstbfYezRtbzsYqGDsDeYRDWbbsfXzDcttc",(0x85),2)) .. (CCi[7]("tWGeqbWAzXttWcWYXGbXzsGfetRXYcRWbAzzqW",(0x85),2))),
Image=((CCi[7]("AebeeqeY",(0xa6),6))),
ImageSize=(0xd*0x2+0xe),
})
if(((369*2130+4)%28)==0xf)then end
local _kKJ=lkN:Section({Title=((CCi[7]("sGVqVWsW",(0x5d),6)) .. (CCi[7]("AVsfsbeb",(0x5d),6)) .. (CCi[7]("bVeWRcVD",(0x5d),6)) .. (CCi[7]("eDeWRcRz",(0x5d),6))),Opened=((not(0x0==0x0)))})
if(((2006*4011+3)%71)==0x28)then end
_kKJ:Paragraph({
Title=((CCi[7]("cstbtGtV",(0xcd),5)) .. (CCi[7]("XcDWtAYA",(0xcd),5)) .. (CCi[7]("tXWsYcWA",(0xcd),5)) .. (CCi[7]("XRWsYcWz",(0xcd),5))),
Desc=((CCi[7]("fecYbzYVezzWVsczWWtqtYzqXstYAsYbzteWWXAffqADbfsfeebqDeGefffccssbfAXeRzAVfz",(0x7a),6)) .. (CCi[7]("RffXtbDWVDGXRqRcbbsbszVsffGVGAbszVAzRRzfzDsXWGtRYGXteeefcXVVDztVqWqeGbcG",(0x7a),6))),
Image=((CCi[7]("RqYYGfzt",(0x1a),3))),
ImageSize=(0x230-0x208),
})
local T3SC=lkN:Section({Title=((CCi[7]("eYbtbXbR",(0xff),4)) .. (CCi[7]("stbVbzVc",(0xff),4)) .. (CCi[7]("bffYfVsc",(0xff),4)) .. (CCi[7]("fGfYfVsc",(0xff),4))),Opened=(((0x1-0x1)==0x2))})
T3SC:Paragraph({
Title=((CCi[7]("GGebqXqXRffWztbs",(0x95),3)) .. (CCi[7]("GXDsAcVXbzbcRWDV",(0x95),3))),
Desc=((CCi[7]("bqeYVRYeGcze",(0xc7),6)) .. (CCi[7]("eReeVbbYsqqX",(0xc7),6)) .. (CCi[7]("csWYtGbAeDqW",(0xc7),6)) .. (CCi[7]("zeVqAGbWDRzf",(0xc7),6)) .. (CCi[7]("AzbsDset",(0xc7),6))),
Image=((CCi[7]("VsDsqXqb",(0x43),6))),
ImageSize=(0x183-0x15b),
})
local Q7u4n=lkN:Section({Title=((CCi[7]("qVctcsXs",(0x5e),2)) .. (CCi[7]("WGcYtbYb",(0x5e),2)) .. (CCi[7]("GGGsWcXX",(0x5e),2)) .. (CCi[7]("XRGsWtWR",(0x5e),2))),Opened=(((1+1)==0x1))})
if CCi[6](CCi[10][3])~=2950537126 then error(0x1bbc) end
Q7u4n:Paragraph({
Title=((CCi[7]("XsAbAGAV",(0xfd),5)) .. (CCi[7]("ccbWAAfA",(0xfd),5)) .. (CCi[7]("GXRsfcRA",(0xfd),5)) .. (CCi[7]("cRRVfcRD",(0xfd),5))),
Desc=((CCi[7]("DVsWczRXeeYGebetzsVARzbtfYqXeYXWYVGW",(0x47),2)) .. (CCi[7]("GtbYRzWWVAtcDAXesVefAeVDDfbRVqDqRcGX",(0x47),2)) .. (CCi[7]("YfesWDeDRRYzRXsqzfesRAbqDAfYeYXzcqVG",(0x47),2)) .. (CCi[7]("bDAtWtbGRVYGtGRtfsAcsWDYbGtzYqXzzbGX",(0x47),2)) .. (CCi[7]("AGecYWfXfRzReVVAbcsRffeXqbVqRf",(0x47),2))),
Image=((CCi[7]("tstsXzGc",(0x40),2))),
ImageSize=(0x460-0x438),
})
local jVb=lkN:Section({Title=((CCi[7]("YAWGWWWs",(0xc1),4)) .. (CCi[7]("bGYqWbeX",(0xc1),4)) .. (CCi[7]("WVAAbqbX",(0xc1),4)) .. (CCi[7]("AYAbbqAR",(0xc1),4))),Opened=(((1+1)==0x1))})
if(((1273*222+6)%19)>=0x13)then end
jVb:Paragraph({
Title=((CCi[7]("VYReRzVc",(0x37),1)) .. (CCi[7]("AeVYRXeX",(0x37),1)) .. (CCi[7]("sfAVzVbX",(0x37),1)) .. (CCi[7]("AGAszVbR",(0x37),1))),
Desc=((CCi[7]("sqcVWGYAbXXfcqRfRYYAzXbfqqzRsGWAAYRfVqbcVfAc",(0xd8),3)) .. (CCi[7]("cqAcbfXcRfcDczYqfAcDfWcsqqWfXWYAtbYGcbYGWWGf",(0xd8),3)) .. (CCi[7]("bWqAqXqVeqcVeXbAsYYVXqsffGtADGfseqqVfGcAbGfR",(0xd8),3)) .. (CCi[7]("RWXVzqccYfqcYfYtGefcWfDcqYbRRqAfbWeAWGzVqqbf",(0xd8),3)) .. (CCi[7]("sRVqsbGGXAAqzAYtYfeRsXAAsGWVRqVfDWGA",(0xd8),3))),
Image=((CCi[7]("bAYAsAGA",(0xc0),3))),
ImageSize=(0x28*0x1+0x0),
})
local iZSW=lkN:Section({Title=((CCi[7]("czXbeGRzeVeD",(0x8b),3)) .. (CCi[7]("esbbRDtesecc",(0x8b),3)) .. (CCi[7]("bDeRsbAW",(0x8b),3))),Opened=((2<1))})
iZSW:Paragraph({
Title=((CCi[7]("tcqsqVcY",(0x7a),4)) .. (CCi[7]("GscbctWf",(0x7a),4)) .. (CCi[7]("czGcGbGf",(0x7a),4)) .. (CCi[7]("GDGtGbGW",(0x7a),4))),
Desc=((CCi[7]("efVcAqGWtccYYqDsVtAWVDscbceAbqRXefbWfReXRAzzcVtGDYXXtbtqGGzbscsbbtesAYVebsbGqqWeGVtXYtqcXVqzcYbtcfXcDqbbsVbGRDbXetsGXzYVtVXqGWAtVfecfqAeRzRXeffbztfzbXzz",(0xc),1)) .. (CCi[7]("DVGAGsAVsAzsRGWRsbRXzRftfefbAezRVVzAYsDWWYGzcstccsXYDzDsAfVWRseWRVeXRbztAVsDYcXbteXzWRGVcsDYYWqVfbXADYWXqVffbXAzseAbXDRztcXbWbGWDzDtWzRWVezffXRzfebbAD",(0xc),1))),
Image=((CCi[7]("qbqDqbqW",(0xc0),5))),
ImageSize=(0x2d3-0x2ab),
})
if(((1255*3576+2)%85)==0x26)then end
local cOzU=lkN:Section({Title=((CCi[7]("cXVXXtXVGXXX",(0xff),6)) .. (CCi[7]("VeDcDstRDVGf",(0xff),6)) .. (CCi[7]("qtqXqVcW",(0xff),6))),Opened=(((1+1)==0x1))})
cOzU:Paragraph({
Title=((CCi[7]("cAcftzGz",(0x54),2)) .. (CCi[7]("WVtqXXzX",(0x54),2)) .. (CCi[7]("GVWzWRXs",(0x54),2)) .. (CCi[7]("GAWzWfYW",(0x54),2))),
Desc=((CCi[7]("tWWetsebDAqf",(0x8d),4)) .. (CCi[7]("bRDRVbeeDRDc",(0x8d),4)) .. (CCi[7]("bRVbVzeeDDDG",(0x8d),4)) .. (CCi[7]("bzDVDV",(0x8d),4))),
Image=((CCi[7]("tGzRbYYs",(0xe7),3))),
ImageSize=(0xf*0x2+0xa),
})
local lfE=lkN:Section({Title=((CCi[7]("VeRVVXVWbtcV",(0x3b),1)) .. (CCi[7]("fczbRebqbfXW",(0x3b),1)) .. (CCi[7]("AAAbetbG",(0x3b),1))),Opened=((2<1))})
if(((3742*2771+6)%15)>=0xf)then end
lfE:Paragraph({
Title=((CCi[7]("YRWzWAYqeRzzzqRe",(0xc4),4)) .. (CCi[7]("YcARbXbYbseqezeW",(0xc4),4))),
Desc=((CCi[7]("zqsRXGtAVGsVcqDfRWtAtWbVbqqsYYGARWGRAqVcffDc",(0x48),3)) .. (CCi[7]("RXXARXzVAqtVVXzAAYAsVqqfbWqAtWVRRqWfGWXADYWR",(0x48),3)) .. (CCi[7]("fYVszqbRsYeAAGRVsqXRzXtAWbeGVbAGRGVVtqXV",(0x48),3))),
Image=((CCi[7]("DWDzDbqW",(0x68),4))),
ImageSize=(0x140-0x118),
})
local tjxW=lkN:Section({Title=((CCi[7]("ffsqsRDR",(0xa0),2)) .. (CCi[7]("ctsGVztz",(0xa0),2)) .. (CCi[7]("qtqRcDDc",(0xa0),2)) .. (CCi[7]("DVqRcqcb",(0xa0),2))),Opened=((0x0==0x1))})
if CCi[6](CCi[10][4])~=267184406 then error(0xb598) end
tjxW:Paragraph({
Title=((CCi[7]("zGYqYcYb",(0xcd),4)) .. (CCi[7]("eqYfYWRD",(0xcd),4)) .. (CCi[7]("YebGbfeD",(0xcd),4)) .. (CCi[7]("btbWbfbR",(0xcd),4))),
Desc=((CCi[7]("XzsceWeXsDtWGqWzXRYWqqfYGVWVeRAXRYczWfttceVA",(0xb3),3)) .. (CCi[7]("XGqbGfGRAcGcqbtDzDsbzteXzVYRRfzXbGYbWfVRXqqc",(0xb3),3)) .. (CCi[7]("qtGbbeszstGGeqcetfYWtteWGVtsVsXXfYczWftsGDcc",(0xb3),3)) .. (CCi[7]("DtGbRzVzqqqWbqzesReWXsVReXeWsstDGtWbXbYzXcAY",(0xb3),3)) .. (CCi[7]("DzReszfcGGeqDzAfeWXsVReXeWeRccXtYAAeezzqXX",(0xb3),3))),
Image=((CCi[7]("RbRDRbRW",(0xa8),5))),
ImageSize=(0x18*0x1+0x10),
})
if(((2704*2971+6)%19)>=0x13)then end
local Gtv0w=lkN:Section({Title=((CCi[7]("GscsYfzAzsYs",(0xc5),6)) .. (CCi[7]("tGtRXzYWXAAY",(0xc5),6)) .. (CCi[7]("XbXsGAWD",(0xc5),6))),Opened=(((0x1-0x1)==0x2))})
if(((2903*1763+2)%67)==0x17)then end
Gtv0w:Paragraph({
Title=((CCi[7]("sXVssYsYGXtstVWf",(0x4a),1)) .. (CCi[7]("VsbbbDeqGbGYYXYs",(0x4a),1))),
Desc=((CCi[7]("RebWfYWcDscqAWRWRGADseRYqA",(0xb6),5)) .. (CCi[7]("VAWAtWqVWqDfszGectGscVzYsD",(0xb6),5)) .. (CCi[7]("qtWzqqttbXfbGGcWAffzsczYft",(0xb6),5)) .. (CCi[7]("cfbffqbRfAWGRcfeAqVGVt",(0xb6),5))),
Image=((CCi[7]("XbXbGXGs",(0x34),2))),
ImageSize=(0x19*0x1+0xf),
})
local _IZOAv=lkN:Section({Title=((CCi[7]("RqbfbseW",(0x9),4)) .. (CCi[7]("sfeAecVR",(0x9),4)) .. (CCi[7]("eYsqsAsR",(0x9),4)) .. (CCi[7]("fVscsAsb",(0x9),4))),Opened=((0x0==0x1))})
_IZOAv:Paragraph({
Title=((CCi[7]("ADbbbeftzzRc",(0x16),1)) .. (CCi[7]("eAsVAXzXzWbe",(0x16),1)) .. (CCi[7]("VcVVsRzY",(0x16),1))),
Desc=((CCi[7]("tffXsDbWGesAqzRcVtDqfWbtARAAGqtbDqXftzqYWtzAcYAWzDtVDRDGDtebbtWbeWbqzDefRVAXRWRebAYGWsWfctDRftqVDbsAXVGeVbGRtqqcfsfYfYbebWebebRbRXRAfqcesfVGVVVGqbGGXsXVsssfetWWWfzfzWzzDbXXseXzctVsWAWtqtGYGDcefsVfVWVAbfeAGzeWAYWfefstzqfARfAWDqfYbRYeYXYzqXVbRVqfttsstAGYDtWcGbqYbYsDeYVAYzzsXAYzYVGebbRYYtDcteqcGXfGRGbqVcVXeGDAsVRXDXqtstcWXzVWzYRDAY",(0x6),2)) .. (CCi[7]("AqGfGWGtWqVqDYRcDVcbfWccccseqfGzDqtbWAqGscfefAsWzWAfXWzRAWGReRRqYDbAbfzWGcXeXbGWsWVReYDXqVReqYqYsDtDcWVWXftWDbfYfDfDfeWDWRtRWbbsXVzYRDWXbzfcYzXYXDXqXefWsVbRsYqGescDqDfGtGccsAeYeDeceeXtGsqRYcWqtDWcAVXWqcDeDsqWefbAYGeGbRzRVXsGAVVbVGeGDtcGRbAYADAXAetRtRVeXftYqcXRYDcXWzActzAeAAXsbWzeWWAAfqYbbfsWzVGeGXGAGVVbVDRDVqDXfGDzXDsYtWGfVeReRX",(0x6),2)) .. (CCi[7]("fbAzDXDqbRVeVGRDVWDGfYDsXYsRezeqbseetGXqqeGWGYtcWszAXYzWAVGRAYRGWstftWtXXDfzRcbcfRVfetztYRYezWDGcbsztRGtVRcVtXqcYsWAcWVtsRsRVWbcbfGzeteeWfeXetzqssefAzVXfebeYzYqYcYeXGXeqecGseWzWsRGesRDRzGcYsczWRWDtfDeDXDYDsbebbYDfqbbzWRGsWAbVqVebsYeYXYzYscGtsfRcfGtVqcXGYDbGGXtcDsesXsAsszGAtGDeeAXWcRRfzYYfYfDzVRYscbcYDWAWGYXDfqVfttsXzsWcRGzVetGXf",(0x6),2)) .. (CCi[7]("XzXXGqqRcAtqtqzYzDYfzAcsDfsRqsteVVtsWXqWscfefAsXYWWeXzzRAWGReeRWYDbAeVzWGcXeXbGXsGVRetDqqRReDWDesDXRtWVGXeGRDefYfDfDfAYeWftRzAAeXVAXbDWWcqcAcVfzRqzsfXsYbXYqWbWeYtqzVbfYDtcbsAeYeDeceAtfXRqRGYzXcVzRzAXXqcDeDsqXbWRXYYsteczfefRebDssDDeXcDVqRetcDzffcXtYVGRqebesRtYbXAcXWGWetzbXAsXsAqRcWttqcbcVttRGfeAWRYDcbefsqResceVefGtDXqsWeWbVbeeAtz",(0x6),2)) .. (CCi[7]("DYsceXssDRRYAGzszRAWtbteVbcfGYDsWeXtcqGzGstAYeYXXVebzAWXbfAsYGXXtftRXGRWsebAVfqXefcAqtfctYDesWeXbfbfeGXztfqbGsWzcsYbWfXqbReqGzcXqfqscGezbfzbRsfzAsDXVRetqVqcRXcGDDfectqtsVcqtXDWftRRRsfXzDzVtXzAbqXfDzqGzRRYYDbtsqztfDRRAAVYfsbsYeYXYYYRXtGGGDGbzfebWAYAzteXfffWfbfsYqzYXczVbbGWbcbcWefXbVzqfRsGAWfGfebAsRqfeszRzGzbzftYXYVDccGDDXfc",(0x6),2))),
Image=((CCi[7]("tXcWcDcR",(0x55),5))),
ImageSize=((40+0x2dc)-0x2dc),
})
if(((3458*2991+4)%31)==0xd)then end
local sS4Aj=lkN:Section({Title=((CCi[7]("RfqqDstR",(0x71),1)) .. (CCi[7]("bqcfDcYb",(0x71),1)) .. (CCi[7]("fYXGXAWb",(0x71),1)) .. (CCi[7]("bVXXXAWb",(0x71),1))),Opened=(((0x1-0x1)==0x2))})
if(((4025*532+1)%55)>=0x37)then end
sS4Aj:Paragraph({
Title=((CCi[7]("ftfVsXfX",(0x6f),6)) .. (CCi[7]("zffefzbz",(0x6f),6)) .. (CCi[7]("AfbXeDfs",(0x6f),6)) .. (CCi[7]("AsbXbVeW",(0x6f),6))),
Desc=((CCi[7]("stqRXseARsfVeWsV",(0x63),6)) .. (CCi[7]("tbeeAcReAAqzqYYA",(0x63),6)) .. (CCi[7]("fRVsXfVbDbWYtYqA",(0x63),6)) .. (CCi[7]("qRqqWcXDtzYe",(0x63),6))),
Image=((CCi[7]("XzXcXXXD",(0xe7),5))),
ImageSize=(0x12*0x2+0x4),
})
if(((1091*1201+5)%58)==0xf)then end
local iILk=lkN:Section({Title=((CCi[7]("VDfRfVfGADVXRVzY",(0x20),5)) .. (CCi[7]("sbzzAzztAsAfzXAY",(0x20),5))),Opened=((2<1))})
iILk:Paragraph({
Title=((CCi[7]("VGtzAVcD",(0x1b),3)) .. (CCi[7]("AqVzGRsW",(0x1b),3)) .. (CCi[7]("ADXRfbzq",(0x1b),3)) .. (CCi[7]("ADXRRbDW",(0x1b),3))),
Desc=((CCi[7]("YXqfDRYGDRcqWRcbcYWXRcVXAfVbstzbfX",(0x30),5)) .. (CCi[7]("qVeAYDtVtcWGtGDAWqcGfAAsfWRtAfftsf",(0x30),5))),
Image=((CCi[7]("RGfGfesq",(0x7c),6))),
ImageSize=(0x31b-0x2f3),
})
local _lXg2f=gjpJ:Tab({
Title=((CCi[7]("DAtssDcRqGVY",(0x1d),2))),
Icon=((CCi[7]("VqVbRXss",(0x56),3))),
})
if CCi[6](CCi[10][1])~=1344759042 then error(0xe9fe) end
local _bBNjv=_lXg2f:Section({Title=((CCi[7]("YtqWctWAtDDAWDtsfVAfVAfb",(0x33),5))),Opened=((not(0x1==0x0)))})
_bBNjv:Paragraph({
Title=((CCi[7]("DDVsqXRXtctWbYWXzsesAAYXfb",(0x2),6))),
Desc=((CCi[7]("WDWYWsWGWGWbYbzDzYzWzVAXbqeebzAzAV",(0x8),2)) .. (CCi[7]("XVGeWcWXYtYGYzzzzsAGbfAbtYcXDcfD",(0x8),2))),
Image=((CCi[7]("VqVcqeDA",(0x3c),5))),
ImageSize=((40+0x1c6)-0x1c6),
})
if CCi[6](CCi[10][2])~=2428800859 then error(0xca50) end
_bBNjv:Paragraph({
Title=((CCi[7]("WttsqtAzVtVbAcsWfzzcVVfq",(0x3b),5))),
Desc=os.date(((CCi[7]("tAAfRfeAsfffRbVf",(0x50),3)))),
Image=((CCi[7]("DYDsDzqXqDqVcYqe",(0x66),4))),
ImageSize=(0xf*0x2+0x0),
})
_bBNjv:Button({
Title=((CCi[7]("bDARbWVeAAecqDGXYAtGXRDq",(0xad),1))),
Desc=((CCi[7]("bXzGseRGbDDWeYfYcq",(0xbb),6)) .. (CCi[7]("etAbsRRtRRDAfXeRcq",(0xbb),6))),
Callback=function()
setclipboard(((CCi[7]("YsztzAzGzsAzAGAVbXbX",(0xab),4))))
kRgs4:Notify({
Title=((CCi[7]("bRsqzesbfbbDfbfReG",(0x5e),2))),
Content=((CCi[7]("XbqeVRGectXWYz",(0x66),6)) .. (CCi[7]("ADAfAfbYeDccXf",(0x66),6)) .. (CCi[7]("bGbAecRDRq",(0x66),6))),
Icon=((CCi[7]("YRzRAXbY",(0xee),2))),
Duration=(0x5d-0x5a),
})
end,
})
if CCi[6](CCi[10][3])~=2950537126 then error(0xbe76) end
_bBNjv:Button({
Title=((CCi[7]("XAzARqAe",(0x3a),3)) .. (CCi[7]("RRqVsDXf",(0x3a),3)) .. (CCi[7]("XVGADGDR",(0x3a),3)) .. (CCi[7]("sVDVAsfD",(0x3a),3)) .. (CCi[7]("es",(0x3a),3))),
Desc=((CCi[7]("DsGXYDqfYV",(0xef),4)) .. (CCi[7]("tfqtYGGccc",(0xef),4)) .. (CCi[7]("WbXsqGXsGt",(0xef),4)) .. (CCi[7]("DfGets",(0xef),4))),
Callback=function()
setclipboard(((CCi[7]("etetezRzRsfGfXffscsV",(0xd6),2))))
kRgs4:Notify({
Title=((CCi[7]("VVtXfstfcfVtcfcVDz",(0xb),2))),
Content=((CCi[7]("eXcqXXWYbqXbsYqYVqqWsXfq",(0x60),3)) .. (CCi[7]("fRXRDRVRXRbRzRDRXRDRtW",(0x60),3))),
Icon=((CCi[7]("sYssDsDc",(0xbc),5))),
Duration=((3+0x89)-0x89),
})
end,
})
if(((1942*2153+3)%85)==0x47)then end
_bBNjv:Keybind({
Title=((CCi[7]("eARVsfeffWfs",(0xcf),5)) .. (CCi[7]("eesYfzeDfYVR",(0xcf),5)) .. (CCi[7]("eAVqRVeDffsR",(0xcf),5))),
Desc=((CCi[7]("tWcXcecVczXstsXcXbXq",(0x84),4))),
Value=((CCi[7]("czqsqtqAqbtzDDDRDXce",(0x41),5))),
Callback=function(_aonp)
gjpJ:Toggle()
end,
})
if(((121*251+6)%63)>=0x3f)then end
local zkmnp=((CCi[7]("DWqGcDtYXAqYDVtRYXAzAeVqeGbRRRRt",(0x84),1)) .. (CCi[7]("qeDtcqtXGVGVXtYRWzzfzAeqbWsefeRX",(0x84),1)) .. (CCi[7]("DtXsDfccXtXqGYcctYRzRteGeebXfYzX",(0x84),1)) .. (CCi[7]("qRDXtctXqGXGXGYcWczbRtecetbRfWzX",(0x84),1)) .. (CCi[7]("ccDXtfcqqVqVqDXbWtReRcetbYbX",(0x84),1)))
if CCi[6](CCi[10][4])~=267184406 then error(0xb95e) end
local kZ61A=gjpJ:Tab({
Title=((CCi[7]("VXVDbAcAeYXGAfGbYqbcDVAf",(0xfc),3))),
Icon=((CCi[7]("AcbAbzec",(0xb),1))),
})
kZ61A:Button({
Title=((CCi[7]("WYVVRzetVtVRYzXc",(0x70),1)) .. (CCi[7]("seqtXzDccebzeXef",(0x70),1)) .. (CCi[7]("WGsqRDeVVXRf",(0x70),1))),
Desc=((CCi[7]("cctbqcYeqWtVAcVbfteGVXADRq",(0x2d),1)) .. (CCi[7]("YeDqXftsqWWtfbfXeXVqVWftAY",(0x2d),1)) .. (CCi[7]("XGGRqtqXYYtVsWzcfssfbXbbbc",(0x2d),1)) .. (CCi[7]("cDtDqeYetGqsAcsfsYeWfsAtRs",(0x2d),1)) .. (CCi[7]("GVtRXftsqWWtfbfXeXVqVW",(0x2d),1))),
Callback=function()
local USry1,eJP=pcall(function()
local _VCaLB=type(zkmnp)==((CCi[7]("AYDDYffYecRf",(0x5),3)))and zkmnp:match(((CCi[7]("RGRWzXfAfRfVsGVcVYeGDbfz",(0xc2),2))))or""
if _VCaLB==""then
error(((CCi[7]("YAbfeWAqVRsWbGsqVRebqeDGRfqVDtsq",(0x2f),2)) .. (CCi[7]("bzztRWfAAYVeDGbRsqVDescqVzRRDzcD",(0x2f),2)) .. (CCi[7]("RYsqzARbfeAsfffAeXVtDbRYqbtYfbDs",(0x2f),2)) .. (CCi[7]("cAcbcsceGVGtXWXYWYWeYWYWbA",(0x2f),2))))
end
local nuz=game:HttpGet(_VCaLB)
if type(nuz)~=((CCi[7]("bbebesfDfest",(0x87),6)))or#nuz==(0x11b-0x11b)then
error(((CCi[7]("cDVXXGtfqDXsWcczGYGstbAsYzGtqsqtsYVbtbVeVVDbcb",(0x82),2)) .. (CCi[7]("cAXqDbtsXYccWVYAtWzsWbXzzVbGWDbeRAYGfXRRzAfR",(0x82),2))))
end
local _bGlfn=CCi[11](nuz)
if not _bGlfn then
error(((CCi[7]("YRXzXtXqDXYzYecAtzVcbsAAsXbWAYsWbXXRqcXtGqqsGcYqDDXbGGtAYV",(0xe6),5)) .. (CCi[7]("eDReeGzcRRbGzXVfzXeAVXAAzesfefeGsWWGGGqcWXGYDeXGWXDtYYWe",(0xe6),5))))
end
_bGlfn()
end)
if USry1 then
kRgs4:Notify({
Title=((CCi[7]("RDYGRVfsRVbXYXzzsfXVGqDc",(0x93),3))),
Content=((CCi[7]("WtfqRWzcffRDfeADbXVqbXXcDWXtWDcfDGcsXGcRDfARfW",(0x67),1)) .. (CCi[7]("qbAWVcfAeDfWeWfGbebWXGAAzWzXVGAqfsXYcqDsWDssRG",(0x67),1)) .. (CCi[7]("WVRXVfztRfRsfzebeRVszbXqDbXWXVcftRqXXYDAcc",(0x67),1))),
Icon=((CCi[7]("XXXeXYGYGGcbWeYeYVzVzeARbseA",(0xb2),6))),
Duration=((3+0xa1)-0xa1),
})
else
kRgs4:Notify({
Title=((CCi[7]("qcWDYftzYsDeXRtztsWbRqRf",(0xfb),1))),
Content=tostring(eJP),
Icon=((CCi[7]("YszGAtbDAzbXbXeDsfesezRXeReV",(0xee),4))),
Duration=(0x2*0x2+0x1),
})
end
end,
})
if CCi[6](CCi[10][1])~=1344759042 then error(0xc835) end
local _NIzOd=gjpJ:Tab({
Title=((CCi[7]("YWVcXfAXsqYb",(0xfb),3))),
Icon=((CCi[7]("tetcGqGG",(0xa4),1))),
})
local _Th0rr=game:GetService(((CCi[7]("qWqsqbtYcztRcA",(0x1e),6))))
local _L1Vpn=game:GetService(((CCi[7]("ebbsbDAcfqfGsRsXstqW",(0xa),1))))
local RtegV=_Th0rr.LocalPlayer
if(((3284*2707+2)%63)==0x19)then end
local _kyf=(0x33d-0x33b)
local _KhO=nil
local _M8v=(0x134-0x134)
_NIzOd:Toggle({
Title=((CCi[7]("eeszVVfVbceYVYAtYRDcWDYR",(0x93),1))),
Value=((not(0x0==0x0))),
Callback=function(lMdJy)
if _KhO then
_KhO:Disconnect()
_KhO=nil
end
if not lMdJy then
local nxkx=RtegV.Character
local _Gft1E=nxkx and nxkx:FindFirstChildOfClass(((CCi[7]("GXWcYqYAYGzbAeYY",(0xc8),6))))
if _Gft1E then
_Gft1E.AutoRotate=((1<2))
end
return
end
_M8v=(0x1d3-0x1d3)
_KhO=_L1Vpn.Heartbeat:Connect(function(MJ1d)
local UX9=RtegV.Character
local yFG=UX9 and UX9:FindFirstChild(((CCi[7]("qRtcGYXRXsYR",(0x9e),1)) .. (CCi[7]("tfctWzXcXVWY",(0x9e),1)) .. (CCi[7]("DXcWXzGA",(0x9e),1))))
local v7oJ=UX9 and UX9:FindFirstChildOfClass(((CCi[7]("zYAGbXbRbzefRsbb",(0x95),6))))
if not yFG or not v7oJ then return end
if v7oJ.AutoRotate then
v7oJ.AutoRotate=(((1+1)==0x1))
end
_M8v=(_M8v+_kyf*MJ1d)%(math.pi*(0x18-0x16))
yFG.CFrame=CFrame.new(yFG.Position)*CFrame.Angles(((0+0xbd)-0xbd),_M8v,(0x0-0x0))
end)
end
})
_NIzOd:Slider({
Title=((CCi[7]("YfAbRsAqYesfeAftDYetRzcD",(0xbd),6))),
Value={
Min=(0x0-0x0),
Max=(0x11*0x5+0xf),
Default=(0x2d0-0x2ce),
Step=(0.1*1.0),
},
Callback=function(_mWuca)
_kyf=_mWuca
end
})
local _zNQ={}
if CCi[6](CCi[10][2])~=2428800859 then error(0x1517) end
local pD1Os=nil
local W20f3=((0x0==0x1))
local uV60=(0x231-0x231)
_NIzOd:Toggle({
Title=((CCi[7]("eDfYzAfGzczbsVXXWtDqGfWc",(0x99),1))),
Value=((not(0x0==0x0))),
Callback=function(uFZ)
if uFZ then
if W20f3 then return end
W20f3=(((0x1+0x0)==0x1))
for _QdS,qlJ in ipairs(workspace:GetDescendants())do
if qlJ:IsA(((CCi[7]("RXXDfftAeXGczRAztGeqefWzXGGDts",(0xc4),3))))and not _zNQ[qlJ]then
_zNQ[qlJ]=qlJ.HoldDuration
qlJ.HoldDuration=(0xdc-0xdc)
end
end
pD1Os=workspace.DescendantAdded:Connect(function(_ZGFF)
if W20f3 and _ZGFF:IsA(((CCi[7]("btbsezefRqsbRzfXsWsAVXsRVRDDcA",(0x7f),2))))and not _zNQ[_ZGFF]then
_zNQ[_ZGFF]=_ZGFF.HoldDuration
_ZGFF.HoldDuration=(0x0-0x0)
end
end)
uV60=(CCi[9])({19,1,12,1,8},{(0x182-0x181)},uV60)
local q7m=uV60
task.spawn(function()
while W20f3 and q7m==uV60 do
for s0I in pairs(_zNQ)do
if s0I and s0I.Parent and s0I:IsA(((CCi[7]("AXAVbAbsecfeeARGfYfbsGffsfVqqb",(0x8e),2))))and s0I.HoldDuration~=(0x0-0x0)then
s0I.HoldDuration=(0x1c9-0x1c9)
end
end
task.wait((0.5+0x0))
end
end)
else
if not W20f3 then return end
W20f3=((0x0==0x1))
uV60=(CCi[9])({19,1,12,1,8},{(0x37f-0x37e)},uV60)
for Vtm0,SZWh in pairs(_zNQ)do
if Vtm0 and Vtm0.Parent then
Vtm0.HoldDuration=SZWh
end
end
for _YIZb in pairs(_zNQ)do
_zNQ[_YIZb]=nil
end
if pD1Os then
pD1Os:Disconnect()
pD1Os=nil
end
end
end
})
if CCi[6](CCi[10][3])~=2950537126 then error(0x8d79) end
_NIzOd:Button({
Title=((CCi[7]("AqztXtAXAWGYscVGtGVWVbDGcG",(0x87),2))),
Icon=((CCi[7]("fDfXstsfetVXDeqWqAcD",(0x44),6)) .. (CCi[7]("fWfYsWVcVcRGqtDVcY",(0x44),6))),
Callback=function()
local _RUSQ=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((CCi[7]("GVXsXGXY",(0xe5),5))))
if _RUSQ then _RUSQ:Destroy()end
local YsH=Instance.new(((CCi[7]("AAAXRAbAeARDebfDsY",(0xbe),2))))
local LYcnf=(0x4-0x3)
local x95Ev=(((0x1-0x1)==0x2))
local pHVE=(((1+1)==0x1))
local _O2BiG=Instance.new(((CCi[7]("XAXzGeGqzX",(0x2e),2))))
local KTX=Instance.new(((CCi[7]("GtAVAGAXAqetRffzVDVR",(0xeb),1))))
local meR=Instance.new(((CCi[7]("fXqzDcDttWDXqbqVDYDe",(0x3e),5))))
local B29nD=Instance.new(((CCi[7]("fRfDRcReDcfXfbfVsAsV",(0x2c),4))))
local m6N=Instance.new(((CCi[7]("cDDccctADRGcXXYRWD",(0x7e),1))))
local CeD5=Instance.new(((CCi[7]("DeqqqtqbcDGbcVtcXRWX",(0x40),2))))
local _Z0aE=Instance.new(((CCi[7]("qbcstDtqDsGsGsGRGb",(0xd7),5))))
local _knb9=Instance.new(((CCi[7]("VzRRfsfYscszssstVeVV",(0x28),5))))
local _pMT=Instance.new(((CCi[7]("AYtbWDRGzbqRfXWAqVsq",(0x5b),3))))
local ka7=Instance.new(((CCi[7]("YGcYXzDbfRsfXDRcfGzX",(0x3e),3))))
local _hmpaT=Instance.new(((CCi[7]("tXczqbctGbcRtctYXqXY",(0x84),4))))
YsH.Name=((CCi[7]("fYRRRAVf",(0x38),1)))
YsH.Parent=game.Players.LocalPlayer:WaitForChild(((CCi[7]("WsztGsAczsbeAReDAf",(0xaa),6))))
YsH.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
YsH.ResetOnSpawn=(((1+1)==0x1))
_O2BiG.Parent=YsH
_O2BiG.BackgroundColor3=Color3.fromRGB((0xf*0xa+0xd),((255+0x17a)-0x17a),(0x1344-0x12bb))
_O2BiG.BorderColor3=Color3.fromRGB((0x265-0x1fe),(0x182c-0x174f),(0x8*0x2+0xc5))
_O2BiG.Position=UDim2.new((0.100320168*1.0),((0+0x105)-0x105),(0.379746825*1.0),(0x329-0x329))
_O2BiG.Size=UDim2.new((0x219-0x219),(0x31c-0x25e),(0x2bf-0x2bf),(0x6*0x9+0x3))
KTX.Name=((CCi[7]("fAfA",(0x28),5)))
KTX.Parent=_O2BiG
KTX.BackgroundColor3=Color3.fromRGB((0x3*0x1a+0x1),(0x51*0x2+0x5d),(0x3e*0x2+0x1c))
KTX.Size=UDim2.new((0x150-0x150),(0x17f-0x153),(0x1c6-0x1c6),(0x428-0x40c))
KTX.Font=Enum.Font.SourceSans
KTX.Text=((CCi[7]("tzWqGR",(0x90),5)))
KTX.TextColor3=Color3.fromRGB((0x33b-0x33b),(0x96-0x96),(0x23e-0x23e))
KTX.TextSize=(14.0*1.0)
meR.Name=((CCi[7]("fsVDVqsV",(0x6c),6)))
meR.Parent=_O2BiG
meR.BackgroundColor3=Color3.fromRGB((0x62*0x2+0x13),(0xe*0x12+0x3),(0x2d6-0x25d))
meR.Position=UDim2.new((0x0-0x0),(0x10a-0x10a),(0.491228074*1.0),(0x0-0x0))
meR.Size=UDim2.new((0x0-0x0),(0x25*0x1+0x7),(0x80-0x80),(0x1a4-0x188))
meR.Font=Enum.Font.SourceSans
meR.Text=((CCi[7]("DqWDXD",(0xd),1)))
meR.TextColor3=Color3.fromRGB((0x1c5-0x1c5),(0x0-0x0),(0x251-0x251))
meR.TextSize=(14.0*1.0)
B29nD.Name=((CCi[7]("DRDbqcqz",(0x71),2)))
B29nD.Parent=_O2BiG
B29nD.BackgroundColor3=Color3.fromRGB((0x4fb-0x3fc),(0x371-0x278),(0x29a-0x250))
B29nD.Position=UDim2.new((0.702823281*1.0),(0x17b-0x17b),(0.491228074*1.0),((0+0x142)-0x142))
B29nD.Size=UDim2.new((0x0-0x0),((56+0x27a)-0x27a),(0x336-0x336),(0xb*0x2+0x6))
B29nD.Font=Enum.Font.SourceSans
B29nD.Text=((CCi[7]("AVfDsszGRese",(0xc3),5)))
B29nD.TextColor3=Color3.fromRGB((0x14a-0x14a),(0x206-0x206),(0x109-0x109))
B29nD.TextSize=(14.0+0x0)
m6N.Parent=_O2BiG
m6N.BackgroundColor3=Color3.fromRGB((0xb*0x16+0x0),(0x7*0x2+0x2e),(0x2*0x2+0xfb))
m6N.Position=UDim2.new((0.469327301*1.0),(0x11-0x11),(0xc4-0xc4),(0x1c5-0x1c5))
m6N.Size=UDim2.new((0x377-0x377),((100+0x1f3)-0x1f3),(0x35e-0x35e),(0xa*0x2+0x8))
m6N.Font=Enum.Font.SourceSans
m6N.Text=((CCi[7]("XeVGfGcsDADqGfscsqcAcfYqGY",(0x6c),3)))
m6N.TextColor3=Color3.fromRGB((0x7a-0x7a),(0x0-0x0),(0x102-0x102))
m6N.TextScaled=((1<2))
m6N.TextSize=(14.0*1.0)
m6N.TextWrapped=(((0x1+0x0)==0x1))
CeD5.Name=((CCi[7]("sVVzVXVe",(0x5b),4)))
CeD5.Parent=_O2BiG
CeD5.BackgroundColor3=Color3.fromRGB((0x3d*0x2+0xb),(0x21*0x4+0xd),((255+0x12f)-0x12f))
CeD5.Position=UDim2.new((0.231578946+0x0),(0x0-0x0),(0x36a-0x36a),((0+0x280)-0x280))
CeD5.Size=UDim2.new(((0+0x1e8)-0x1e8),((45+0x28f)-0x28f),((0+0x1c2)-0x1c2),((28+0x1b8)-0x1b8))
CeD5.Font=Enum.Font.SourceSans
CeD5.Text=((CCi[7]("Vt",(0xda),2)))
CeD5.TextColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x1f9-0x1f9))
CeD5.TextScaled=((1<2))
CeD5.TextSize=(14.0*1.0)
CeD5.TextWrapped=(((0x1+0x0)==0x1))
_Z0aE.Name=((CCi[7]("ARcfXbebWA",(0xa1),3)))
_Z0aE.Parent=_O2BiG
_Z0aE.BackgroundColor3=Color3.fromRGB(((255+0x274)-0x274),((85+0x46)-0x46),(0x26d-0x26d))
_Z0aE.Position=UDim2.new((0.468421042*1.0),(0x235-0x235),(0.491228074*1.0),(0x6d-0x6d))
_Z0aE.Size=UDim2.new((0x0-0x0),(0x1b8-0x18c),(0x8-0x8),((28+0x272)-0x272))
_Z0aE.Font=Enum.Font.SourceSans
_Z0aE.Text=((CCi[7]("Wb",(0x5d),2)))
_Z0aE.TextColor3=Color3.fromRGB((0x174-0x174),(0x36-0x36),(0x110-0x110))
_Z0aE.TextScaled=((not(0x1==0x0)))
_Z0aE.TextSize=(14.0*1.0)
_Z0aE.TextWrapped=((not(0x1==0x0)))
_knb9.Name=((CCi[7]("tttRtRXb",(0x9c),4)))
_knb9.Parent=_O2BiG
_knb9.BackgroundColor3=Color3.fromRGB(((123+0x129)-0x129),(0x53*0x2+0x59),(0x7b*0x2+0x1))
_knb9.Position=UDim2.new((0.231578946*1.0),(0xfb-0xfb),(0.491228074*1.0),(0x2ea-0x2ea))
_knb9.Size=UDim2.new((0xa4-0xa4),(0xe*0x2+0x11),(0x21b-0x21b),(0x6*0x4+0x5))
_knb9.Font=Enum.Font.SourceSans
_knb9.Text=((CCi[7]("fb",(0xf1),2)))
_knb9.TextColor3=Color3.fromRGB((0x313-0x313),((0+0x343)-0x343),(0x0-0x0))
_knb9.TextScaled=((1<2))
_knb9.TextSize=(14.0*1.0)
_knb9.TextWrapped=(((0x1+0x0)==0x1))
_pMT.Name=((CCi[7]("fqbzXqDAft",(0x18),3)))
_pMT.Parent=_O2BiG
_pMT.BackgroundColor3=Color3.fromRGB((0x3f*0x2+0x63),((25+0xe9)-0xe9),(0x303-0x303))
_pMT.Font=Enum.Font.SourceSans
_pMT.Size=UDim2.new((0x20b-0x20b),(0xd*0x2+0x13),(0x240-0x240),(0xf*0x1+0xd))
_pMT.Text=((CCi[7]("XqbWYfXRbtAc",(0x22),4)))
_pMT.TextSize=(0xb4-0x96)
_pMT.Position=UDim2.new((0x0-0x0),(0x188-0x188),-(0x20a-0x209),(0x11*0x1+0xa))
ka7.Name=((CCi[7]("stsRsRVWVYDDVXDs",(0x4c),4)))
ka7.Parent=_O2BiG
ka7.BackgroundColor3=Color3.fromRGB(((192+0x291)-0x291),(0x8*0x12+0x6),(0x730-0x64a))
ka7.Font=Enum.Font.SourceSans
ka7.Size=UDim2.new(((0+0x118)-0x118),(0x6ae-0x681),((0+0x3e)-0x3e),(0x150-0x134))
ka7.Text=((CCi[7]("zfYGcfttYzVW",(0x97),3)))
ka7.TextSize=(0x6*0x2+0x1c)
ka7.Position=UDim2.new((0x52-0x52),(0x3f4-0x3c8),-(0x2-0x1),(0x2e7-0x2cc))
_hmpaT.Name=((CCi[7]("sXWAqDeAYqzAYqAAGq",(0x78),3)))
_hmpaT.Parent=_O2BiG
_hmpaT.BackgroundColor3=Color3.fromRGB((0x152-0x92),((150+0x2e9)-0x2e9),(0xb*0x2+0xd0))
_hmpaT.Font=Enum.Font.SourceSans
_hmpaT.Size=UDim2.new((0x2bf-0x2bf),(0x11c-0xef),(0x265-0x265),(0x3*0x9+0x1))
_hmpaT.Text=((CCi[7]("Xe",(0xd7),6)))
_hmpaT.TextSize=(0x13*0x2+0x2)
_hmpaT.Position=UDim2.new((0x209-0x209),(0x33c-0x310),-(0x21-0x20),(0x87-0x4e))
_hmpaT.Visible=(((1+1)==0x1))
LYcnf=(0xa-0x9)
local _K9G=game:GetService(((CCi[7]("zqbzfWftVzscVD",(0x21),1)))).LocalPlayer
local ZNDLG=game.Players.LocalPlayer.Character
local _HQ1=ZNDLG and ZNDLG:FindFirstChildWhichIsA(((CCi[7]("qAVqVsDVDYDeqWcD",(0x5d),4))))
x95Ev=((2<1))
game:GetService(((CCi[7]("ceqVtVcttDGcGzGbWGWb",(0x7a),1)))):SetCore(((CCi[7]("stRWVzsf",(0x42),1)) .. (CCi[7]("VsRRscsD",(0x42),1)) .. (CCi[7]("fWRbVGsz",(0x42),1)) .. (CCi[7]("RXRbVAsY",(0x42),1))),{
Title=((CCi[7]("YeWYWzYDeezYzDDqXRGWqqGfYY",(0xc3),4))),
Text=((CCi[7]("etRszceqebAbVYRfbeVzVGRc",(0x50),2)) .. (CCi[7]("ebYbReRfzsqAcRWRcftqtRGR",(0x50),2)) .. (CCi[7]("RRRARbzDfGRsAfsbsteczqqR",(0x50),2))),
Icon=((CCi[7]("zqRffXfDbVbebbeseAeRfAfD",(0xb6),2)) .. (CCi[7]("AqAtffAWbRbGbRsGVDRVReRA",(0xb6),2)) .. (CCi[7]("RVRzfcfAfVsDsssVVfDtDWDG",(0xb6),2)) .. (CCi[7]("RRRsfAfXeDVAVWVzDtVsRe",(0xb6),2))),
Duration=(0x4*0x1+0x1)
})
_O2BiG.Active=(((2-1)==0x1))
_O2BiG.Draggable=(((2-1)==0x1))
B29nD.MouseButton1Down:connect(function()
if x95Ev==(((2-1)==0x1))then
x95Ev=(((0x1-0x1)==0x2))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((2-1)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x0)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x1==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1+0x0)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,(((0x1+0x0)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x0)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((not(0x1==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((1<2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x0)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((not(0x1==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1+0x0)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((2-1)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((1<2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((2-1)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1+0x0)==0x1)))
_K9G.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
x95Ev=(((0x1+0x0)==0x1))
for U7qeZ=(0x323-0x322),LYcnf do
spawn(function()
local _LLvXs=game:GetService(((CCi[7]("fXDRDcDRtYtYXsXcYfYX",(0x6c),1)))).Heartbeat
pHVE=((not(0x1==0x0)))
local CYwZ7=game.Players.LocalPlayer.Character
local _f5Z9=CYwZ7 and CYwZ7:FindFirstChildWhichIsA(((CCi[7]("DYfVsRVfVGVADXDs",(0x4b),4))))
while pHVE and _LLvXs:Wait()and CYwZ7 and _f5Z9 and _f5Z9.Parent do
if _f5Z9.MoveDirection.Magnitude>(0xdb-0xdb)then
CYwZ7:TranslateBy(_f5Z9.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x0))
local Z7Pt=game.Players.LocalPlayer.Character
local _cKC=Z7Pt:FindFirstChildOfClass(((CCi[7]("fXsRVeVcVsscstst",(0x30),5))))or Z7Pt:FindFirstChildOfClass(((CCi[7]("GeYAYfYR",(0x71),5)) .. (CCi[7]("YeWtYfYs",(0x71),5)) .. (CCi[7]("YXGXYeYV",(0x71),5)) .. (CCi[7]("WsWGYeYf",(0x71),5)) .. (CCi[7]("YWYcWW",(0x71),5))))
for V4uBD,pLX in next,_cKC:GetPlayingAnimationTracks()do
pLX:AdjustSpeed((0x41-0x41))
end
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((0x1-0x1)==0x2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((not(0x0==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1-0x1)==0x2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x0==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((0x1-0x1)==0x2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((0x1-0x1)==0x2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((1+1)==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((2<1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1-0x1)==0x2)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((not(0x0==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((2<1)))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x0==0x0))))
_K9G.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((0x0==0x1)))
_K9G.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((CCi[7]("XRYGYYWbYGYVYA",(0xf0),5)))).LocalPlayer.Character:FindFirstChildOfClass(((CCi[7]("GsWWYfWRWXWzWfWG",(0xf3),5)))).RigType==Enum.HumanoidRigType.R6 then
local Eo9A=game.Players.LocalPlayer
local _UxMf=Eo9A.Character.Torso
local yzX=((1<2))
local FF1=((1<2))
local Yw6={f=((0+0xb7)-0xb7),b=(0x0-0x0),l=(0x0-0x0),r=(0x272-0x272)}
local _RsIv={f=(0x359-0x359),b=(0x67-0x67),l=(0x320-0x320),r=(0x4d-0x4d)}
local _Qybz3=(0x60e-0x5dc)
local O98=(0x114-0x114)
local _e171p=Instance.new(((CCi[7]("RDRXRXVffcsssbqs",(0x98),2))),_UxMf)
_e171p.P=(90000.0*1.0)
_e171p.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0+0x0))
_e171p.cframe=_UxMf.CFrame
local _sANE=Instance.new(((CCi[7]("bqbfeVRRRYfqfVVGfAVGVqcG",(0x91),2))),_UxMf)
_sANE.velocity=Vector3.new((0x0-0x0),(0.1+0x0),(0x0-0x0))
_sANE.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0*1.0))
if x95Ev==((1<2))then
Eo9A.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while x95Ev==((0x0==0x0))or game:GetService(((CCi[7]("ARftftfRVfVADf",(0x26),1)))).LocalPlayer.Character.Humanoid.Health==(0x0-0x0)do
game:GetService(((CCi[7]("tAcqcADDczsqWbsqVzYc",(0xa8),3)))).RenderStepped:Wait()
if Yw6.l+Yw6.r~=(0x75-0x75)or Yw6.f+Yw6.b~=(0x7b-0x7b)then
O98=(CCi[9])({19,1,12,1,8,19,1,19,2,1,8},{(0.5*1.0)},O98,_Qybz3)
if O98>_Qybz3 then
O98=_Qybz3
end
elseif not(Yw6.l+Yw6.r~=(0x22-0x22)or Yw6.f+Yw6.b~=(0xa-0xa))and O98~=(0x82-0x82)then
O98=(CCi[9])({19,1,12,1,13},{(0x1a0-0x19f)},O98)
if O98<((0+0x1b5)-0x1b5)then
O98=(0x260-0x260)
end
end
if(Yw6.l+Yw6.r)~=(0x226-0x226)or(Yw6.f+Yw6.b)~=(0x0-0x0)then
_sANE.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(Yw6.f+Yw6.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(Yw6.l+Yw6.r,(Yw6.f+Yw6.b)*(0.2*1.0),(0x7d-0x7d)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*O98
_RsIv={f=Yw6.f,b=Yw6.b,l=Yw6.l,r=Yw6.r}
elseif(Yw6.l+Yw6.r)==((0+0x130)-0x130)and(Yw6.f+Yw6.b)==(0x55-0x55)and O98~=(0xd8-0xd8)then
_sANE.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_RsIv.f+_RsIv.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_RsIv.l+_RsIv.r,(_RsIv.f+_RsIv.b)*(0.2+0x0),(0x1ba-0x1ba)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*O98
else
_sANE.velocity=Vector3.new((0x382-0x382),(0x22f-0x22f),(0x326-0x326))
end
_e171p.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((Yw6.f+Yw6.b)*((50+0x5b)-0x5b)*O98/_Qybz3),(0x0-0x0),(0x29b-0x29b))
end
Yw6={f=((0+0x2c6)-0x2c6),b=(0x1c4-0x1c4),l=(0x21a-0x21a),r=(0x0-0x0)}
_RsIv={f=(0x29a-0x29a),b=(0x12d-0x12d),l=(0x34e-0x34e),r=((0+0x1d0)-0x1d0)}
O98=(0x0-0x0)
_e171p:Destroy()
_sANE:Destroy()
Eo9A.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
pHVE=((not(0x0==0x0)))
else
local VDzh=game.Players.LocalPlayer
local _IJbd=VDzh.Character.UpperTorso
local em4T=(((2-1)==0x1))
local lb0=((1<2))
local _T2B={f=(0x33c-0x33c),b=(0x97-0x97),l=(0x29d-0x29d),r=(0x0-0x0)}
local _RTt={f=(0x0-0x0),b=(0x94-0x94),l=(0x0-0x0),r=(0x0-0x0)}
local dE3=(0x1f4-0x1c2)
local hc0FC=(0x0-0x0)
local VZt=Instance.new(((CCi[7]("sDVDVzsDfqsbscsc",(0x2d),5))),_IJbd)
VZt.P=(90000.0+0x0)
VZt.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0*1.0))
VZt.cframe=_IJbd.CFrame
local _M7Qd=Instance.new(((CCi[7]("ssRWRcfbVWVzVWVzVYVzVbVc",(0xa8),5))),_IJbd)
_M7Qd.velocity=Vector3.new(((0+0x21c)-0x21c),(0.1+0x0),(0x0-0x0))
_M7Qd.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0*1.0))
if x95Ev==((0x0==0x0))then
VDzh.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while x95Ev==((0x0==0x0))or game:GetService(((CCi[7]("RsVYVAsRVYVfVV",(0x2f),5)))).LocalPlayer.Character.Humanoid.Health==(0x1c1-0x1c1)do
wait()
if _T2B.l+_T2B.r~=(0x0-0x0)or _T2B.f+_T2B.b~=(0x0-0x0)then
hc0FC=(CCi[9])({19,1,12,1,8,19,1,19,2,1,8},{(0.5+0x0)},hc0FC,dE3)
if hc0FC>dE3 then
hc0FC=dE3
end
elseif not(_T2B.l+_T2B.r~=((0+0x383)-0x383)or _T2B.f+_T2B.b~=(0xe6-0xe6))and hc0FC~=((0+0x1ae)-0x1ae)then
hc0FC=(CCi[9])({19,1,12,1,13},{(0x351-0x350)},hc0FC)
if hc0FC<(0x1da-0x1da)then
hc0FC=(0x122-0x122)
end
end
if(_T2B.l+_T2B.r)~=(0x102-0x102)or(_T2B.f+_T2B.b)~=(0xc1-0xc1)then
_M7Qd.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_T2B.f+_T2B.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_T2B.l+_T2B.r,(_T2B.f+_T2B.b)*(0.2+0x0),(0x172-0x172)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*hc0FC
_RTt={f=_T2B.f,b=_T2B.b,l=_T2B.l,r=_T2B.r}
elseif(_T2B.l+_T2B.r)==((0+0x26c)-0x26c)and(_T2B.f+_T2B.b)==(0x257-0x257)and hc0FC~=(0x0-0x0)then
_M7Qd.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_RTt.f+_RTt.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_RTt.l+_RTt.r,(_RTt.f+_RTt.b)*(0.2*1.0),((0+0x120)-0x120)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*hc0FC
else
_M7Qd.velocity=Vector3.new((0x13f-0x13f),(0x62-0x62),(0x0-0x0))
end
VZt.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_T2B.f+_T2B.b)*((50+0x20c)-0x20c)*hc0FC/dE3),((0+0x349)-0x349),(0xd6-0xd6))
end
_T2B={f=(0x0-0x0),b=((0+0x260)-0x260),l=(0x145-0x145),r=(0x2de-0x2de)}
_RTt={f=(0x35-0x35),b=(0x0-0x0),l=((0+0x95)-0x95),r=(0xa5-0xa5)}
hc0FC=(0xc2-0xc2)
VZt:Destroy()
_M7Qd:Destroy()
VDzh.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
pHVE=((0x0==0x1))
end
end)
local oS6H
KTX.MouseButton1Down:connect(function()
oS6H=KTX.MouseEnter:connect(function()
while oS6H do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x79-0x79),(0xbf-0xbe),(0xe1-0xe1))
end
end)
end)
KTX.MouseLeave:connect(function()
if oS6H then
oS6H:Disconnect()
oS6H=nil
end
end)
local VqFM
meR.MouseButton1Down:connect(function()
VqFM=meR.MouseEnter:connect(function()
while VqFM do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),-((1+0xa2)-0xa2),(0x78-0x78))
end
end)
end)
meR.MouseLeave:connect(function()
if VqFM then
VqFM:Disconnect()
VqFM=nil
end
end)
game:GetService(((CCi[7]("bXAfzVAczfAYAq",(0x4),5)))).LocalPlayer.CharacterAdded:Connect(function(_y79M)
wait((0.7+0x0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
end)
CeD5.MouseButton1Down:connect(function()
LYcnf=(CCi[9])({19,1,12,1,8},{((1+0xe6)-0xe6)},LYcnf)
_Z0aE.Text=LYcnf
if x95Ev==((not(0x1==0x0)))then
pHVE=((2<1))
for _nky=((1+0x1b2)-0x1b2),LYcnf do
spawn(function()
local PMh5=game:GetService(((CCi[7]("fRVXqbtXtVtVtWGbXGYR",(0x64),1)))).Heartbeat
pHVE=(((0x1+0x0)==0x1))
local _xZ2u=game.Players.LocalPlayer.Character
local _Fn2iW=_xZ2u and _xZ2u:FindFirstChildWhichIsA(((CCi[7]("WVWVWDWqAfzAeDbz",(0xcb),1))))
while pHVE and PMh5:Wait()and _xZ2u and _Fn2iW and _Fn2iW.Parent do
if _Fn2iW.MoveDirection.Magnitude>(0x356-0x356)then
_xZ2u:TranslateBy(_Fn2iW.MoveDirection)
end
end
end)
end
end
end)
_knb9.MouseButton1Down:connect(function()
if LYcnf==(0x7-0x6)then
_Z0aE.Text=((CCi[7]("GzWDWAWGYD",(0xea),6)) .. (CCi[7]("DAGYGfcXzq",(0xea),6)) .. (CCi[7]("DAWGWsWAYA",(0xea),6)) .. (CCi[7]("DAWDGRWRzq",(0xea),6)) .. (CCi[7]("ts",(0xea),6)))
wait((0x272-0x271))
_Z0aE.Text=LYcnf
else
LYcnf=(CCi[9])({19,1,12,1,13},{(0x22e-0x22d)},LYcnf)
_Z0aE.Text=LYcnf
if x95Ev==((not(0x1==0x0)))then
pHVE=(((1+1)==0x1))
for KBF5j=(0x27e-0x27d),LYcnf do
spawn(function()
local zR7z=game:GetService(((CCi[7]("eteRefeYRcfWsVfefeDG",(0xa1),2)))).Heartbeat
pHVE=(((2-1)==0x1))
local LeU=game.Players.LocalPlayer.Character
local wR2=LeU and LeU:FindFirstChildWhichIsA(((CCi[7]("cDqDDVtstctWtVtY",(0xca),5))))
while pHVE and zR7z:Wait()and LeU and wR2 and wR2.Parent do
if wR2.MoveDirection.Magnitude>(0x1b2-0x1b2)then
LeU:TranslateBy(wR2.MoveDirection)
end
end
end)
end
end
end
end)
_pMT.MouseButton1Click:Connect(function()
YsH:Destroy()
end)
ka7.MouseButton1Click:Connect(function()
KTX.Visible=((not(0x0==0x0)))
meR.Visible=((0x0==0x1))
B29nD.Visible=((0x0==0x1))
CeD5.Visible=((0x0==0x1))
_Z0aE.Visible=(((1+1)==0x1))
_knb9.Visible=(((0x1-0x1)==0x2))
ka7.Visible=((0x0==0x1))
_hmpaT.Visible=(((0x1+0x0)==0x1))
YsH.Frame.BackgroundTransparency=(0x1d5-0x1d4)
_pMT.Position=UDim2.new((0x0-0x0),(0x119-0x119),-((1+0x160)-0x160),(0x51f-0x4e6))
end)
_hmpaT.MouseButton1Click:Connect(function()
KTX.Visible=((not(0x1==0x0)))
meR.Visible=(((0x1+0x0)==0x1))
B29nD.Visible=(((0x1+0x0)==0x1))
CeD5.Visible=(((2-1)==0x1))
_Z0aE.Visible=((1<2))
_knb9.Visible=(((2-1)==0x1))
ka7.Visible=((not(0x1==0x0)))
_hmpaT.Visible=(((0x1-0x1)==0x2))
YsH.Frame.BackgroundTransparency=(0x321-0x321)
_pMT.Position=UDim2.new((0x0-0x0),(0x364-0x364),-(0x1d0-0x1cf),(0x2*0xd+0x1))
end)
end
})
local _bupJ5=(((1+1)==0x1))
local UZ9=(0x7*0x2+0x2)
local WXaOA=nil
local U4Bt6=nil
_NIzOd:Toggle({
Title=((CCi[7]("VXAXGzDfXAYzcXqqqc",(0xe1),1)) .. (CCi[7]("VzzXWzDsWcYscGccqD",(0xe1),1))),
Value=((0x0==0x1)),
Callback=function(dec8)
_bupJ5=dec8
if dec8 then
local ghs6s=game.Players.LocalPlayer.Character
local _bVIue=ghs6s and ghs6s:FindFirstChild(((CCi[7]("YeGtYXWfAqAfzReR",(0xbf),1))))
if _bVIue then
if U4Bt6==nil then
U4Bt6=_bVIue.WalkSpeed
end
_bVIue.WalkSpeed=UZ9
end
WXaOA=game:GetService(((CCi[7]("GcGAWzYsztYVYWAbbbAD",(0xb9),6)))).Heartbeat:Connect(function()
local rg1O=game.Players.LocalPlayer.Character
local _r5weK=rg1O and rg1O:FindFirstChild(((CCi[7]("WctbXYGzGDGXGVWA",(0xa6),4))))
if _r5weK and _r5weK.WalkSpeed~=UZ9 then
_r5weK.WalkSpeed=UZ9
end
end)
print(((CCi[7]("WfecbtYbszRszsezRsAeVcfcbe",(0x50),4)) .. (CCi[7]("AfbYYAfteAzWfsRVzfRGVbbXVG",(0x50),4)) .. (CCi[7]("bWYtesfRYVsfftAcRcfeXR",(0x50),4))),UZ9)
else
if WXaOA then
WXaOA:Disconnect()
WXaOA=nil
end
local Tev=game.Players.LocalPlayer.Character
local mhQ6=Tev and Tev:FindFirstChild(((CCi[7]("tYXGGXGRGzWfYsGb",(0xe5),6))))
if mhQ6 then
if U4Bt6 then
mhQ6.WalkSpeed=U4Bt6
U4Bt6=nil
end
end
print(((CCi[7]("XYtbcqYsqXDsWbtXcWWtqWRWAARsRXAWVGfsztVD",(0x2e),5)) .. (CCi[7]("DfYccWqeYfqqqqWstcctWYRzRsAVVYfqAGRAsY",(0x2e),5))))
end
end
})
_NIzOd:Slider({
Title=((CCi[7]("DYVbfWctXAsYcVGXDDtqXRqt",(0xfe),2))),
Step=(0x6-0x5),
Value={
Default=(0xc*0x1+0x4),
Min=((16+0xb2)-0xb2),
Max=(0x3e80-0x3c8c)
},
Callback=function(rNl)
UZ9=rNl
if _bupJ5 then
local _Ziq=game.Players.LocalPlayer.Character
local J6qe=_Ziq and _Ziq:FindFirstChild(((CCi[7]("fbfRffsGVAVXVtcY",(0x89),2))))
if J6qe then
J6qe.WalkSpeed=rNl
end
end
end
})
if CCi[6](CCi[10][4])~=267184406 then error(0x11cb) end
_NIzOd:Toggle({
Title=((CCi[7]("VzzReGResVRX",(0x45),3))),
Value=((0x0==0x1)),
Callback=function(qAr)
local _mfpD=game:GetService(((CCi[7]("btzbezeGfbRDfW",(0xff),1)))).LocalPlayer
local _jEZ=game:GetService(((CCi[7]("YszYzzzczfbqebbWbWfD",(0xd6),2))))
local _x9n=_mfpD.Character
if qAr then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if _x9n then
for _lPWB,_Bnu in ipairs(_x9n:GetDescendants())do
if _Bnu:IsA(((CCi[7]("fzzRbqRWAAsRVqfY",(0xc),3))))then
_Bnu.CanCollide=((not(0x0==0x0)))
end
end
end
_G.NoclipConnection=_jEZ.Stepped:Connect(function()
local I3usH=_mfpD.Character
if I3usH then
for oat,AldL7 in ipairs(I3usH:GetDescendants())do
if AldL7:IsA(((CCi[7]("XqcYqbcfXYtecVtc",(0x7f),4))))then
AldL7.CanCollide=((not(0x0==0x0)))
end
end
end
end)
_G.CharacterAddedConnection=_mfpD.CharacterAdded:Connect(function(VEt)
task.wait((0.5*1.0))
if qAr then
for pP6d,_T51Jm in ipairs(VEt:GetDescendants())do
if _T51Jm:IsA(((CCi[7]("etebecbbRzfVfWRD",(0x79),6))))then
_T51Jm.CanCollide=(((0x1-0x1)==0x2))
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
if _x9n then
for lrkbE,RUE in ipairs(_x9n:GetDescendants())do
if RUE:IsA(((CCi[7]("czXWXGXDWqqsDfcA",(0xf2),3))))then
RUE.CanCollide=((0x0==0x0))
end
end
end
end
end
})
_NIzOd:Toggle({
Title=((CCi[7]("DYDbsDtVtfVXXXGXDR",(0x6),2))),
Value=(((1+1)==0x1)),
Callback=function(_yMPBY)
if _yMPBY then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((CCi[7]("YRbzzWAbAtez",(0xeb),2)) .. (CCi[7]("YzzRbGzeAqAf",(0xeb),2)) .. (CCi[7]("AtARAfAY",(0xeb),2)))).JumpRequest:Connect(function()
local VUppy=game:GetService(((CCi[7]("cttWGzARqsRtDY",(0xfd),3)))).LocalPlayer
local OpExD=VUppy.Character
if OpExD then
local _ugANf=OpExD:FindFirstChildOfClass(((CCi[7]("VbVRVfDGqAqXqtXY",(0x69),2))))
if _ugANf then
_ugANf:ChangeState(Enum.HumanoidStateType.Jumping)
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
local lbRr=game:GetService(((CCi[7]("GYXDGDtfGWXsGc",(0xa3),4))))
if(((541*3451+1)%19)==0x12)then end
local ypNU9=lbRr.LocalPlayer
local Sdd6=game:GetService(((CCi[7]("sWRXRDVzRffYfXVWVVVR",(0xa4),5))))
local _ZvIb=(0x73-0x2d)
if(((2548*1932+5)%41)==0x26)then end
local _ra8Ts=(((1+1)==0x1))
local Wkbn=_ZvIb
if(((54*1062+2)%51)>=0x33)then end
local shW=nil
local function L9nbh(mlTm)
local hO9m=workspace.CurrentCamera
if CCi[6](CCi[10][1])~=1344759042 then error(0xacde) end
if hO9m then
hO9m.FieldOfView=mlTm
end
end
_NIzOd:Toggle({
Title=((CCi[7]("cRczcW",(0x6e),4))),
Value=((not(0x0==0x0))),
Callback=function(TlA)
_ra8Ts=TlA
if shW then
shW:Disconnect()
shW=nil
end
if TlA then
L9nbh(Wkbn)
shW=Sdd6.Heartbeat:Connect(function()
local _JoFz=workspace.CurrentCamera
if _JoFz and _JoFz.FieldOfView~=Wkbn then
_JoFz.FieldOfView=Wkbn
end
end)
else
L9nbh(_ZvIb)
end
end
})
_NIzOd:Slider({
Title=((CCi[7]("qcqsqzWebfsqsGfbzReW",(0x54),5))),
Step=(0x59-0x58),
Value={
Default=_ZvIb,
Min=((70+0x2cc)-0x2cc),
Max=(0xe88-0xe10)
},
Callback=function(UvP0p)
Wkbn=UvP0p
if _ra8Ts then
L9nbh(UvP0p)
end
end
})
local _R3W1=nil
local _nEU=nil
local _IHa=Color3.new((0x355-0x354),(0x1f-0x1e),(0x9-0x8))
if CCi[6](CCi[10][2])~=2428800859 then error(0x3d13) end
_NIzOd:Toggle({
Title=((CCi[7]("tXqbsDtttcVz",(0x1b),2))),
Value=(((1+1)==0x1)),
Callback=function(t7u)
if _R3W1 then
_R3W1:Disconnect()
_R3W1=nil
end
if t7u then
if _nEU==nil then
_nEU=game.Lighting.Ambient
end
game.Lighting.Ambient=_IHa
_R3W1=Sdd6.Heartbeat:Connect(function()
if game.Lighting.Ambient~=_IHa then
game.Lighting.Ambient=_IHa
end
end)
else
game.Lighting.Ambient=_nEU or Color3.new((0.3+0x0),(0.3*1.0),(0.3+0x0))
_nEU=nil
end
end
})
_NIzOd:Button({
Title=((CCi[7]("ceXtYbcetsAW",(0x4a),6))),
Callback=function()
local bMnGW=game:GetService(((CCi[7]("zDWAYAWWYVYYYe",(0xcc),4))))
local k5CbA=game:GetService(((CCi[7]("tWtVXDtbXGGAYcGsGszz",(0x1e),2))))
local UVU=bMnGW.LocalPlayer
local function _IqF7b()
local QPV=UVU.Character
if not QPV or not QPV.Parent then
QPV=UVU.CharacterAdded:Wait()
end
return QPV
end
local ot4rK=_IqF7b()
local XCW5=ot4rK:WaitForChild(((CCi[7]("tWDsqGqXqRDDDGDf",(0xbf),5))))
local XtE=ot4rK:WaitForChild(((CCi[7]("WtteXzGAGqGG",(0xa7),4)) .. (CCi[7]("XcXRWtXeGDGD",(0xa7),4)) .. (CCi[7]("GeXVXtXW",(0xa7),4))))
local emX=UVU:WaitForChild(((CCi[7]("zVqzVqARbYeDXeGGRR",(0x36),3))))
for lI1,D6xY8 in pairs(emX:GetChildren())do
if D6xY8.Name==((CCi[7]("sYRGfsRR",(0xa7),5)) .. (CCi[7]("ffRcRbRA",(0xa7),5)) .. (CCi[7]("ResWRYRq",(0xa7),5)) .. (CCi[7]("ResRVfsR",(0xa7),5)))then
D6xY8:Destroy()
end
end
local GMcqK=Instance.new(((CCi[7]("bRbqAYbAbsbbfWbfes",(0xfb),4))))
GMcqK.Name=((CCi[7]("sfVAVRqXDtDbtXcG",(0x4e),1)) .. (CCi[7]("RqfbsGqAqGcXDtDD",(0x4e),1)))
GMcqK.Parent=emX
local daXEm=Instance.new(((CCi[7]("DbVsVDVAtDDcDzDfqYqf",(0x5a),4))))
daXEm.Size=UDim2.new((0x0-0x0),(0x5*0x2+0x5a),((0+0x83)-0x83),(0x1ef-0x1bd))
daXEm.Position=UDim2.new((0.5*1.0),-(0x15*0x2+0x8),(0.1*1.0),(0x0-0x0))
daXEm.Text=((CCi[7]("tqXttfqcDbstXctVVYtzGsqDYRXYcG",(0xee),2)))
daXEm.BackgroundColor3=Color3.fromRGB(((255+0xe9)-0xe9),(0x210-0x210),((0+0x128)-0x128))
daXEm.Parent=GMcqK
local _P2s0=((not(0x0==0x0)))
local ybvm=nil
local _lv0={}
local function _HWe()
_lv0={}
for WDmon,_OXF3w in ipairs(ot4rK:GetDescendants())do
if _OXF3w:IsA(((CCi[7]("XRWbYeWDGcAszszf",(0x77),5))))then
table.insert(_lv0,{_OXF3w,_OXF3w.Transparency})
_OXF3w.Transparency=(0.5+0x0)
end
end
end
local function XtDR1()
for SxR,gp7F in ipairs(_lv0)do
local _KNTzi=gp7F[(0x19-0x18)]
local g4E7n=gp7F[(0x2*0x1+0x0)]
if _KNTzi and _KNTzi.Parent then
_KNTzi.Transparency=g4E7n
end
end
_lv0={}
end
local function Soi()
if ybvm then return end
_HWe()
ybvm=k5CbA.Heartbeat:Connect(function()
if not XtE or not XtE.Parent then
return
end
local _Het=XtE.CFrame
local k8JYX=_Het*CFrame.new((0xd3-0xd3),-((200000+0x22b)-0x22b),(0x172-0x172))
XtE.CFrame=k8JYX
XCW5.CameraOffset=k8JYX:ToObjectSpace(CFrame.new(_Het.Position)).Position
k5CbA.RenderStepped:Wait()
XtE.CFrame=_Het
XCW5.CameraOffset=Vector3.new((0x19-0x19),(0x142-0x142),(0x2e3-0x2e3))
end)
end
local function Vkgo()
if ybvm then
ybvm:Disconnect()
ybvm=nil
end
XtDR1()
if XtE and XtE.Parent then
XtE.CFrame=XtE.CFrame
end
if XCW5 then
XCW5.CameraOffset=Vector3.new((0xd7-0xd7),((0+0x236)-0x236),(0x26a-0x26a))
end
end
local function eJK31()
_P2s0=(CCi[9])({19,1,3},{},_P2s0)
if _P2s0 then
Soi()
daXEm.Text=((CCi[7]("eAfRsGebRYsDbtfffXbAzXADXqGAXG",(0xd0),5)))
daXEm.BackgroundColor3=Color3.fromRGB((0x1d4-0x1d4),(0x46*0x2+0x73),((0+0xfb)-0xfb))
else
Vkgo()
daXEm.Text=((CCi[7]("VqbfzsssAzbbseWGWRqqXRGzzAzqAf",(0x74),5)))
daXEm.BackgroundColor3=Color3.fromRGB((0x1f*0x8+0x7),(0x125-0x125),(0x329-0x329))
end
end
daXEm.MouseButton1Click:Connect(eJK31)
UVU.CharacterAdded:Connect(function(smk)
ot4rK=smk
XCW5=ot4rK:WaitForChild(((CCi[7]("tAtAcAsAcAeARzXe",(0x30),3))))
XtE=ot4rK:WaitForChild(((CCi[7]("RADeGfGVfqDteXYG",(0xe),3)) .. (CCi[7]("RzebefeRzDctqGfX",(0xe),3))))
if _P2s0 then
Vkgo()
Soi()
end
end)
end
})
_NIzOd:Button({
Title=((CCi[7]("XbtGqYAXfcRX",(0x4f),1))),
Callback=function()
local vI7=Instance.new(((CCi[7]("cfccqzcbcVceGYcstV",(0x7c),4))))
local fPa=Instance.new(((CCi[7]("zzAAAWeDzf",(0xb0),6))))
local _LEhMz=Instance.new(((CCi[7]("qRcfcbXXcq",(0x1c),6))))
local _kaRIn=Instance.new(((CCi[7]("qAzAeztzbzGeezVzbAtb",(0x80),3))))
local C26e=Instance.new(((CCi[7]("bsAczRzGbRzXAD",(0x1),5))))
local _ELO=Instance.new(((CCi[7]("YzXRGsGYWcWzWsWtYeYV",(0x68),5))))
local WRlM=Instance.new(((CCi[7]("GDGsWzYDzRWeWszzbD",(0x4),2))))
local _inZ=Instance.new(((CCi[7]("btVAfVGGXAADbWtfVD",(0x4a),3))))
local rr7=Instance.new(((CCi[7]("eGeqeVRssqRqVqstqG",(0x11),1))))
local YD4=Instance.new(((CCi[7]("XcXRGbWtWfXtYszezqYA",(0xd2),6))))
local _grH=Instance.new(((CCi[7]("cbqXqRctDWGRGcXWYb",(0x74),1))))
local _sJU4=Instance.new(((CCi[7]("YRXDGbWeGsWRWcWYYVWt",(0xea),5))))
local FAnp=Instance.new(((CCi[7]("cbtXXcXeGGceWWYtWAWq",(0xea),6))))
local PMk=Instance.new(((CCi[7]("sYsWVAsVcc",(0x90),2))))
local c9M=Instance.new(((CCi[7]("RcRRfbstsfRtVsDeDqVA",(0x52),6))))
local _lTpY=Instance.new(((CCi[7]("sWRbfXffsXfWfXsAVGVA",(0x25),5))))
vI7.Name=((CCi[7]("sWVVVVqXXRtzcYcRqzGfcR",(0x52),1)))
vI7.Parent=game.CoreGui
vI7.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
fPa.Name=((CCi[7]("zqGzWsWf",(0xc1),4)))
fPa.Parent=vI7
fPa.Active=((not(0x1==0x0)))
fPa.BackgroundColor3=Color3.fromRGB((0x1e1-0x1e1),(0x15ae-0x1518),(0x3bb-0x2fc))
fPa.BorderSizePixel=((0+0x114)-0x114)
fPa.Draggable=((1<2))
fPa.Position=UDim2.new((0.482438415*1.0),((0+0x2f6)-0x2f6),(0.454874992+0x0),((0+0x241)-0x241))
fPa.Size=UDim2.new((0x1c3-0x1c3),(0x10*0xe+0xd),(0x80-0x80),((27+0x10)-0x10))
_LEhMz.Name=((CCi[7]("zVzsbqAYRbAsecfV",(0xd3),2)))
_LEhMz.Parent=fPa
_LEhMz.BackgroundColor3=Color3.fromRGB(((80+0x1e1)-0x1e1),(0x1b*0x2+0x1a),(0x1a2-0x152))
_LEhMz.BorderSizePixel=(0x335-0x335)
_LEhMz.Draggable=(((2-1)==0x1))
_LEhMz.Position=UDim2.new(-(0.00200000009+0x0),(0x0-0x0),(0.989000022+0x0),((0+0x23e)-0x23e))
_LEhMz.Size=UDim2.new((0x221-0x221),(0x2*0x76+0x1),(0x0-0x0),(0x19*0x2+0x59))
_kaRIn.Name=((CCi[7]("cAcVtYcRXGtbGcGfWDGbWWYYYs",(0x16),2)))
_kaRIn.Parent=_LEhMz
_kaRIn.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x277)-0x277),(0x6b7-0x5f8))
_kaRIn.BorderSizePixel=(0x1e0-0x1e0)
_kaRIn.Position=UDim2.new(-(0.000210968778+0x0),(0x0-0x0),-(0.00395679474+0x0),((0+0x366)-0x366))
_kaRIn.Size=UDim2.new((0x28a-0x28a),(0x3d*0x2+0x73),((0+0x2d3)-0x2d3),(0x13*0x1+0x8))
_kaRIn.Font=Enum.Font.SourceSans
_kaRIn.Text=((CCi[7]("WGYYYqfqYVef",(0xf9),2)))
_kaRIn.TextColor3=Color3.fromRGB(((255+0xf1)-0xf1),((255+0xcc)-0xcc),(0x20df-0x1fe0))
_kaRIn.TextScaled=((not(0x1==0x0)))
_kaRIn.TextSize=(14.0+0x0)
_kaRIn.TextWrapped=((not(0x1==0x0)))
C26e.Name=((CCi[7]("RetAqVfsDscY",(0xb0),4)))
C26e.Parent=_LEhMz
C26e.BackgroundColor3=Color3.fromRGB((0x4ad-0x46e),(0x18*0x2+0xf),(0x15*0x3+0x0))
C26e.BorderColor3=Color3.fromRGB((0x0-0x0),((0+0x198)-0x198),(0xeec-0xe2d))
C26e.BorderSizePixel=(0x216-0x216)
C26e.Position=UDim2.new((0.445025861*1.0),(0x17b-0x17b),(0.402877688*1.0),(0x26e-0x26e))
C26e.Size=UDim2.new((0x209-0x209),(0x31d-0x2ae),(0x36f-0x36f),(0x2e8-0x2c7))
C26e.Font=Enum.Font.SourceSans
C26e.PlaceholderColor3=Color3.fromRGB(((255+0x1be)-0x1be),(0x14eb-0x13ec),(0x20*0x7+0x1f))
C26e.Text=((CCi[7]("YWsA",(0x45),3)))
C26e.TextColor3=Color3.fromRGB((0x1a*0x9+0x15),(0x5*0x2+0xf5),(0x105-0x6))
C26e.TextScaled=((1<2))
C26e.TextSize=(14.0*1.0)
C26e.TextWrapped=((1<2))
_ELO.Name=((CCi[7]("GVGets",(0xff),6)))
_ELO.Parent=_LEhMz
_ELO.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0xba-0x24),(0x26f-0x1b0))
_ELO.BorderSizePixel=(0x270-0x270)
_ELO.Position=UDim2.new((0.0759493634+0x0),(0x31a-0x31a),(0.705797076+0x0),(0x2e9-0x2e9))
_ELO.Size=UDim2.new(((0+0x38)-0x38),((199+0x14b)-0x14b),(0xd1-0xd1),(0x1bf-0x19f))
_ELO.Font=Enum.Font.SourceSans
_ELO.Text=((CCi[7]("qGqGcWcsczGz",(0x5b),2)))
_ELO.TextColor3=Color3.fromRGB((0x25b-0x15c),(0x1c*0x9+0x3),(0x12ed-0x11ee))
_ELO.TextScaled=((1<2))
_ELO.TextSize=(14.0+0x0)
_ELO.TextWrapped=(((0x1+0x0)==0x1))
_ELO.MouseButton1Click:Connect(function()
local _v3MF=game.Players.LocalPlayer.Character.HumanoidRootPart
_ELO.Visible=((2<1))
rr7.Text=((CCi[7]("sGDe",(0x9e),2)))
rr7.TextColor3=Color3.fromRGB((0xed-0xed),(0x8f7-0x7f8),((0+0x363)-0x363))
YD4.Visible=(((2-1)==0x1))
PMk.Visible=((not(0x1==0x0)))
local vW6=Instance.new(((CCi[7]("qRbffVAsVqbDAtXqqXbXeYzX",(0x5f),3))),_v3MF)
local Sn6=Instance.new(((CCi[7]("eXARAXAXbfAsAWzs",(0x3),5))),_v3MF)
vW6.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((CCi[7]("zfbYbeseRssRsYsfqXDV",(0x13),1)))).RenderStepped:connect(function()
Sn6.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
Sn6.D=(0x10*0x138+0x8)
Sn6.P=(0x189ac-0x30c)
Sn6.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
WRlM.Name=((CCi[7]("ctDeqecDcGce",(0x72),4)))
WRlM.Parent=_LEhMz
WRlM.BackgroundColor3=Color3.fromRGB((0x384-0x334),(0x5*0x2+0x46),(0x13*0x4+0x4))
WRlM.BorderSizePixel=(0x3d-0x3d)
WRlM.Position=UDim2.new((0.0759493634+0x0),(0x76-0x76),(0.402877688+0x0),(0x0-0x0))
WRlM.Size=UDim2.new((0xf1-0xf1),(0x6*0xe+0x3),((0+0x2c1)-0x2c1),(0xf*0x2+0x2))
WRlM.ZIndex=((0+0x287)-0x287)
WRlM.Font=Enum.Font.SourceSans
WRlM.Text=((CCi[7]("WtAWbDbAefbA",(0xa1),6)))
WRlM.TextColor3=Color3.fromRGB((0x51*0x2+0x5d),((255+0x1c3)-0x1c3),(0x2c1-0x1c2))
WRlM.TextScaled=((0x0==0x0))
WRlM.TextSize=(14.0*1.0)
WRlM.TextWrapped=(((0x1+0x0)==0x1))
_inZ.Name=((CCi[7]("WzXRWXGW",(0xb7),4)))
_inZ.Parent=_LEhMz
_inZ.BackgroundColor3=Color3.fromRGB((0x1d9-0x189),(0x870-0x820),((80+0x300)-0x300))
_inZ.BorderSizePixel=(0x0-0x0)
_inZ.Position=UDim2.new((0.299983799+0x0),(0x28-0x28),(0.239817441*1.0),(0x13c-0x13c))
_inZ.Size=UDim2.new((0x4f-0x4f),(0x22*0x2+0x11),(0x18b-0x18b),((15+0x341)-0x341))
_inZ.Font=Enum.Font.SourceSans
_inZ.Text=((CCi[7]("fAeffGRYRefcqD",(0x28),4)))
_inZ.TextColor3=Color3.fromRGB(((255+0x23)-0x23),(0xa*0x19+0x5),((255+0x19f)-0x19f))
_inZ.TextScaled=(((2-1)==0x1))
_inZ.TextSize=(14.0*1.0)
_inZ.TextWrapped=((0x0==0x0))
rr7.Name=((CCi[7]("GXAVAGeqAA",(0xb1),6)))
rr7.Parent=_LEhMz
rr7.BackgroundColor3=Color3.fromRGB(((80+0x332)-0x332),((80+0xff)-0xff),((80+0x244)-0x244))
rr7.BorderSizePixel=(0x109-0x109)
rr7.Position=UDim2.new((0.546535194*1.0),(0x281-0x281),(0.239817441+0x0),(0x35f-0x35f))
rr7.Size=UDim2.new(((0+0x85)-0x85),(0x129-0x10e),(0x29b-0x29b),(0x5*0x2+0x5))
rr7.Font=Enum.Font.SourceSans
rr7.Text=((CCi[7]("cbtqXV",(0x5a),2)))
rr7.TextColor3=Color3.fromRGB((0x23e-0x13f),(0x10f-0x10f),(0x309-0x309))
rr7.TextScaled=(((2-1)==0x1))
rr7.TextSize=(14.0*1.0)
rr7.TextWrapped=(((0x1+0x0)==0x1))
YD4.Name=((CCi[7]("YVXAXcXfWY",(0x69),5)))
YD4.Parent=_LEhMz
YD4.BackgroundColor3=Color3.fromRGB((0x76-0x76),(0x13*0x7+0x11),(0x50*0x2+0x1f))
YD4.BorderSizePixel=(0x30d-0x30d)
YD4.Position=UDim2.new((0.0759493634+0x0),(0x0-0x0),(0.705797076*1.0),(0x0-0x0))
YD4.Size=UDim2.new(((0+0x1a3)-0x1a3),((199+0x361)-0x361),(0x12-0x12),(0x5*0x6+0x2))
YD4.Visible=((0x0==0x1))
YD4.Font=Enum.Font.SourceSans
YD4.Text=((CCi[7]("zVRGDeXqeWtfAq",(0x2a),3)))
YD4.TextColor3=Color3.fromRGB((0x3*0x2+0xf9),(0x73*0x2+0x19),((255+0x11)-0x11))
YD4.TextScaled=(((2-1)==0x1))
YD4.TextSize=(14.0*1.0)
YD4.TextWrapped=(((0x1+0x0)==0x1))
YD4.MouseButton1Click:Connect(function()
local _sssq=game.Players.LocalPlayer.Character.HumanoidRootPart
_ELO.Visible=(((0x1+0x0)==0x1))
rr7.Text=((CCi[7]("eYRDec",(0x94),6)))
rr7.TextColor3=Color3.fromRGB((0x424-0x325),(0x369-0x369),(0x163-0x163))
wait()
YD4.Visible=((2<1))
PMk.Visible=((0x0==0x1))
_sssq:FindFirstChildOfClass(((CCi[7]("cDcRtsXeXWGDGsYXGzYXYDbX",(0x12),2)))):Destroy()
_sssq:FindFirstChildOfClass(((CCi[7]("YbGbGWGWWeGDGXXR",(0xe2),5)))):Destroy()
end)
_grH.Name=((CCi[7]("WYXcYeYt",(0xc1),1)))
_grH.Parent=fPa
_grH.BackgroundColor3=Color3.fromRGB((0x368-0x368),((150+0x382)-0x382),((191+0x21c)-0x21c))
_grH.BorderSizePixel=(0xa5-0xa5)
_grH.Size=UDim2.new(((0+0x294)-0x294),(0x8*0x2+0x29),(0x4e-0x4e),((27+0x140)-0x140))
_grH.Font=Enum.Font.SourceSans
_grH.Text=((CCi[7]("WDeVAVqz",(0x82),3)))
_grH.TextColor3=Color3.fromRGB(((255+0xd0)-0xd0),(0x3fc-0x2fd),((255+0x343)-0x343))
_grH.TextScaled=((0x0==0x0))
_grH.TextSize=(14.0*1.0)
_grH.TextWrapped=((not(0x1==0x0)))
_sJU4.Name=((CCi[7]("eqbbeGeVsV",(0xc6),2)))
_sJU4.Parent=fPa
_sJU4.BackgroundColor3=Color3.fromRGB((0xa3-0xa3),(0x1c*0x5+0xa),(0x13*0xa+0x1))
_sJU4.BorderSizePixel=(0x0-0x0)
_sJU4.Position=UDim2.new((0.875*1.0),(0x0-0x0),(0x36f-0x36f),(0x65-0x65))
_sJU4.Size=UDim2.new(((0+0x23e)-0x23e),(0x6*0x2+0xf),(0xd7-0xd7),(0xba-0x9f))
_sJU4.Font=Enum.Font.SourceSans
_sJU4.Text=((CCi[7]("tA",(0x8d),4)))
_sJU4.TextColor3=Color3.fromRGB((0x195-0x96),((255+0xe)-0xe),(0x1e*0x8+0xf))
_sJU4.TextScaled=((0x0==0x0))
_sJU4.TextSize=(14.0+0x0)
_sJU4.TextWrapped=((not(0x1==0x0)))
_sJU4.MouseButton1Click:Connect(function()
vI7:Destroy()
end)
FAnp.Name=((CCi[7]("fteReRRWRYfDRXfs",(0x1c),4)))
FAnp.Parent=fPa
FAnp.BackgroundColor3=Color3.fromRGB((0x13a-0x13a),(0x3a8-0x312),(0x1c*0x2+0x87))
FAnp.BorderSizePixel=(0x0-0x0)
FAnp.Position=UDim2.new((0.75*1.0),(0xa1-0xa1),((0+0x306)-0x306),(0xd5-0xd5))
FAnp.Size=UDim2.new(((0+0xac)-0xac),(0xf3-0xd8),(0x42-0x42),(0x144-0x129))
FAnp.Font=Enum.Font.SourceSans
FAnp.Text=((CCi[7]("Az",(0xb5),3)))
FAnp.TextColor3=Color3.fromRGB((0x10*0xf+0xf),(0x1a*0x9+0x15),(0x3e*0x2+0x83))
FAnp.TextScaled=((0x0==0x0))
FAnp.TextSize=(14.0*1.0)
FAnp.TextWrapped=((not(0x1==0x0)))
function Mini()
if FAnp.Text==((CCi[7]("As",(0xc7),4)))then
FAnp.Text=((CCi[7]("Xt",(0x8a),2)))
_LEhMz.Visible=((not(0x0==0x0)))
elseif FAnp.Text==((CCi[7]("Rc",(0xe9),4)))then
FAnp.Text=((CCi[7]("zb",(0x4b),1)))
_LEhMz.Visible=(((2-1)==0x1))
end
end
FAnp.MouseButton1Click:Connect(Mini)
PMk.Name=((CCi[7]("WfXRXXbcGzGs",(0xaf),4)))
PMk.Parent=vI7
PMk.BackgroundColor3=Color3.fromRGB(((0+0x30)-0x30),(0x261-0x261),(0x31d-0x31d))
PMk.BorderSizePixel=(0x0-0x0)
PMk.Position=UDim2.new((0.117647067*1.0),(0x0-0x0),(0.550284624+0x0),(0x15b-0x15b))
PMk.Size=UDim2.new((0.148000002*1.0),(0x0-0x0),(0.314999998*1.0),(0x0-0x0))
PMk.Visible=((0x0==0x1))
PMk.Active=((not(0x1==0x0)))
PMk.Draggable=((1<2))
c9M.Name=((CCi[7]("DG",(0x8f),3)))
c9M.Parent=PMk
c9M.BackgroundColor3=Color3.fromRGB((0x370-0x370),(0x23e-0x1a8),(0x1adc-0x1a1d))
c9M.BorderSizePixel=(0x2db-0x2db)
c9M.Position=UDim2.new((0.134719521+0x0),(0x0-0x0),(0.0152013302+0x0),((0+0x15d)-0x15d))
c9M.Size=UDim2.new((0.708999991+0x0),(0x0-0x0),(0.499000013*1.0),((0+0xe4)-0xe4))
c9M.Font=Enum.Font.SourceSans
c9M.Text=((CCi[7]("zR",(0x20),1)))
c9M.TextColor3=Color3.fromRGB((0x24*0x7+0x3),((255+0x14c)-0x14c),(0xbf4-0xaf5))
c9M.TextScaled=(((0x1+0x0)==0x1))
c9M.TextSize=(14.0*1.0)
c9M.TextWrapped=((not(0x1==0x0)))
c9M.TouchLongPress:Connect(function()
local JKQ=game.Players.LocalPlayer.Character.HumanoidRootPart
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1+0x0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1+0x0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1+0x0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
JKQ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
c9M.MouseButton1Click:Connect(function()
local pcI=game.Players.LocalPlayer.Character.HumanoidRootPart
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1+0x0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1+0x0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1+0x0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*C26e.Text
wait((0.1*1.0))
pcI.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
_lTpY.Name=((CCi[7]("YA",(0xb3),3)))
_lTpY.Parent=PMk
_lTpY.BackgroundColor3=Color3.fromRGB((0x174-0x174),((150+0x2a9)-0x2a9),((191+0x1d9)-0x1d9))
_lTpY.BorderSizePixel=((0+0x10c)-0x10c)
_lTpY.Position=UDim2.new((0.134000003+0x0),((0+0x237)-0x237),(0.479999989*1.0),(0x319-0x319))
_lTpY.Rotation=(180.0*1.0)
_lTpY.Size=UDim2.new((0.708999991*1.0),(0x2b7-0x2b7),(0.499000013*1.0),(0x21-0x21))
_lTpY.Font=Enum.Font.SourceSans
_lTpY.Text=((CCi[7]("Xt",(0xd5),1)))
_lTpY.TextColor3=Color3.fromRGB(((255+0x155)-0x155),(0x6*0x2a+0x3),((255+0x1b6)-0x1b6))
_lTpY.TextScaled=(((0x1+0x0)==0x1))
_lTpY.TextSize=(14.0+0x0)
_lTpY.TextWrapped=((not(0x1==0x0)))
_lTpY.TouchLongPress:Connect(function()
local GhD=game.Players.LocalPlayer.Character.HumanoidRootPart
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
GhD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x215)-0x215)
end)
_lTpY.MouseButton1Click:Connect(function()
local sjC=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1*1.0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-C26e.Text
wait((0.1+0x0))
sjC.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x12c-0x12c)
end)
end,
})
_NIzOd:Button({
Title=((CCi[7]("XfqXDcWqsbVbeeVDRXftAseAsbzYXc",(0x47),1))),
Callback=function()
local qyhu=Instance.new(((CCi[7]("WfGcGWYcWVAteYAWeV",(0xb4),1))))
qyhu.Name=((CCi[7]("AWWVYXYWzAzAzA",(0xd5),4)) .. (CCi[7]("YzWbYsbXzXYVzY",(0xd5),4)) .. (CCi[7]("WfYfWbbqAzbA",(0xd5),4)))
qyhu.Parent=game.Players.LocalPlayer:WaitForChild(((CCi[7]("qbcecGtzGeXAYVXDGe",(0x59),5))))
local wxXp5=Instance.new(((CCi[7]("tfXsXeWGXc",(0xfb),6))))
wxXp5.Name=((CCi[7]("YGGXGeXqWbGeXYXsXG",(0xe2),5)))
wxXp5.Size=UDim2.new((0x352-0x352),((250+0x19)-0x19),(0x2e7-0x2e7),(0x1158-0x10e0))
wxXp5.Position=UDim2.new((0.5+0x0),-(0x1388-0x130b),(0.5*1.0),-(0xa*0x6+0x0))
wxXp5.BackgroundColor3=Color3.fromRGB((0xb7-0x99),(0xb4-0x96),(0x320-0x2f8))
wxXp5.BackgroundTransparency=(0.3+0x0)
wxXp5.BorderSizePixel=((0+0x10f)-0x10f)
wxXp5.Active=(((2-1)==0x1))
wxXp5.Draggable=((1<2))
wxXp5.Parent=qyhu
local ocm=Instance.new(((CCi[7]("AzGqbAeDcAqtVesc",(0x48),3))))
ocm.CornerRadius=UDim.new((0xc2-0xc2),(0x3*0x2+0x2))
ocm.Parent=wxXp5
local _Eyjl=Instance.new(((CCi[7]("cGtWtqqGqRcXcftz",(0x76),4))))
_Eyjl.Thickness=(0x27c-0x27b)
_Eyjl.Color=Color3.fromRGB((0x125-0x26),(0xd*0x13+0x8),(0x24*0x7+0x3))
_Eyjl.Transparency=(0.6+0x0)
_Eyjl.Parent=wxXp5
local _qr08=Instance.new(((CCi[7]("eczWAzbAAWeWeWeXbc",(0x8b),5))))
_qr08.Name=((CCi[7]("DqVqseVzDXccqcqWqzqW",(0x51),4)))
_qr08.Size=UDim2.new((0x259-0x258),(0x0-0x0),((0+0x10f)-0x10f),(0x1d*0x1+0x1))
_qr08.Position=UDim2.new((0x0-0x0),(0xa7-0xa7),((0+0x167)-0x167),(0x1d0-0x1d0))
_qr08.BackgroundTransparency=(0x25d-0x25c)
_qr08.Text=((CCi[7]("DWqzqcYccDts",(0x58),2)))
_qr08.TextColor3=Color3.fromRGB((0x157c-0x14a0),(0x27*0x5+0x19),(0x6d*0x2+0x25))
_qr08.TextScaled=(((0x1+0x0)==0x1))
_qr08.Font=Enum.Font.GothamBold
_qr08.Parent=wxXp5
local dVoa=Instance.new(((CCi[7]("WbYzzczbbWzGzzbceb",(0xea),2))))
dVoa.Name=((CCi[7]("qGtRtVtVcsDecGctGeGY",(0xd3),5)))
dVoa.Size=UDim2.new((0x18-0x17),-((20+0x164)-0x164),(0x274-0x274),(0x118-0xf0))
dVoa.Position=UDim2.new((0x1c8-0x1c8),(0xd3-0xc9),((0+0x33b)-0x33b),(0x299-0x276))
dVoa.BackgroundTransparency=(0x11b-0x11a)
dVoa.Text=((CCi[7]("bbetezRVeRbG",(0xfb),2)) .. (CCi[7]("bbRqbsAWfWfq",(0xfb),2)) .. (CCi[7]("bDzYRzRtRWRV",(0xfb),2)) .. (CCi[7]("ezRqRWff",(0xfb),2)))
dVoa.TextColor3=Color3.fromRGB((0x21de-0x20df),(0x26d9-0x25da),(0x1ee1-0x1de2))
dVoa.TextSize=(0x156-0x144)
dVoa.Font=Enum.Font.GothamMedium
dVoa.TextXAlignment=Enum.TextXAlignment.Left
dVoa.Parent=wxXp5
local _SeV=Instance.new(((CCi[7]("XWGDGsWYYqXYzczVzGYf",(0xce),6))))
_SeV.Name=((CCi[7]("fqbbbsbbsWezesRtRfft",(0x10),4)))
_SeV.Size=UDim2.new((0x83-0x83),((80+0x218)-0x218),((0+0x330)-0x330),(0xf*0x2+0x0))
_SeV.Position=UDim2.new((0.5+0x0),-(0xfc-0xd4),(0x1cf-0x1ce),-(0x21c-0x1f4))
_SeV.BackgroundColor3=Color3.fromRGB((0x7*0x2+0x2e),(0x8ac-0x870),(0x1f*0x2+0x12))
_SeV.BackgroundTransparency=(0.3*1.0)
_SeV.Text=((CCi[7]("sDGRWWteGAYc",(0xed),1)))
_SeV.TextColor3=Color3.fromRGB((0x26*0x6+0x1b),((255+0xd)-0xd),(0xcf3-0xbf4))
_SeV.TextSize=((16+0x52)-0x52)
_SeV.Font=Enum.Font.GothamMedium
_SeV.AutoButtonColor=((not(0x0==0x0)))
_SeV.Parent=wxXp5
local _HeD=Instance.new(((CCi[7]("XAXWXqAbAbeGbeet",(0xd6),1))))
_HeD.CornerRadius=UDim.new((0x0-0x0),(0x129-0x125))
_HeD.Parent=_SeV
_SeV.MouseEnter:Connect(function()
_SeV.BackgroundTransparency=(0.1*1.0)
end)
_SeV.MouseLeave:Connect(function()
_SeV.BackgroundTransparency=(0.3*1.0)
end)
local hrS2y=game.Players.LocalPlayer
local _A5EZ=hrS2y.Character or hrS2y.CharacterAdded:Wait()
local qaKyZ=_A5EZ:WaitForChild(((CCi[7]("cDqDDVtstctWtVtY",(0xca),5)) .. (CCi[7]("tbDbDfceDRtzcXcY",(0xca),5))))
local function _DcUZo()
if qaKyZ and qaKyZ.Parent then
local gOR=qaKyZ.Position
dVoa.Text=string.format(((CCi[7]("XsYqADADzRzsGs",(0xa2),4)) .. (CCi[7]("YbzeGYYeAbAbAW",(0xa2),4)) .. (CCi[7]("YGXGzXAGWDzGbX",(0xa2),4)) .. (CCi[7]("zqYfYVXV",(0xa2),4))),gOR.X,gOR.Y,gOR.Z)
end
end
_DcUZo()
local rfu=game:GetService(((CCi[7]("fAsDsVDGDbDWVfcqtqqY",(0x32),6))))
local _tk3Dp=rfu.RenderStepped:Connect(_DcUZo)
hrS2y.CharacterAdded:Connect(function(yJs)
_A5EZ=yJs
qaKyZ=_A5EZ:WaitForChild(((CCi[7]("RDRcRtRefVfbfADf",(0xa3),2)) .. (CCi[7]("eDeAfqsARRfzfVDt",(0xa3),2))))
_DcUZo()
end)
_SeV.MouseButton1Click:Connect(function()
local ijEe=dVoa.Text
setclipboard(ijEe)
local _AZA=_SeV.Text
_SeV.Text=((CCi[7]("YXXVeGWWzWfDbWeXse",(0xf1),6)))
_SeV.TextColor3=Color3.fromRGB(((100+0x252)-0x252),(0x64*0x2+0x37),((100+0x241)-0x241))
task.wait((0.8*1.0))
_SeV.Text=_AZA
_SeV.TextColor3=Color3.fromRGB((0x67*0x2+0x31),(0x6f9-0x5fa),(0x1b*0x9+0xc))
end)
qyhu.AncestryChanged:Connect(function()
if not qyhu.Parent then
_tk3Dp:Disconnect()
end
end)
local Vzs=Instance.new(((CCi[7]("qfWtWzzstXfAfDeWAfcD",(0x9a),3))))
Vzs.Name=((CCi[7]("AsbzeWeVRAAVRescsYsfRf",(0x6d),6)))
Vzs.Size=UDim2.new((0x60-0x60),(0x6*0x2+0xc),(0x0-0x0),((24+0x1fc)-0x1fc))
Vzs.Position=UDim2.new((0x2d-0x2c),-(0xe*0x2+0x0),((0+0x31d)-0x31d),(0x2*0x2+0x0))
Vzs.BackgroundTransparency=((1+0x2e0)-0x2e0)
Vzs.Text=((CCi[7]("YVDAVRzbsGsV",(0x5c),1)))
Vzs.TextColor3=Color3.fromRGB(((200+0x34e)-0x34e),(0x2c*0x2+0x70),(0x1518-0x1450))
Vzs.TextSize=(0x1b9-0x1a7)
Vzs.Font=Enum.Font.GothamBold
Vzs.Parent=wxXp5
Vzs.MouseButton1Click:Connect(function()
qyhu:Destroy()
end)
Vzs.MouseEnter:Connect(function()
Vzs.TextColor3=Color3.fromRGB((0xd*0x13+0x8),((100+0x101)-0x101),((100+0x87)-0x87))
end)
Vzs.MouseLeave:Connect(function()
Vzs.TextColor3=Color3.fromRGB((0x329-0x261),(0xed8-0xe10),((200+0x344)-0x344))
end)
end,
})
local aFa8=game:GetService(((CCi[7]("VqfbsbfYVDszsR",(0x3d),4))))
if(((1398*1348+1)%96)==0x41)then end
local _tUv=game:GetService(((CCi[7]("fDeYRbRc",(0x21),4)) .. (CCi[7]("fReReVeV",(0x21),4)) .. (CCi[7]("eqfYRbRc",(0x21),4)) .. (CCi[7]("bVRqRRRV",(0x21),4))))
if(((409*324+5)%57)==0x22)then end
local _kFKaF=game:GetService(((CCi[7]("VGVbVbqDqfqqtGcXGV",(0x50),1))))
if(((492*1751+2)%30)==0x6)then end
local j0v=aFa8.LocalPlayer
local PRi2y=_kFKaF.CurrentCamera
_NIzOd:Button({
Title=((CCi[7]("tDAYYXXWeX",(0x2a),6)) .. (CCi[7]("AcGcYYbzzz",(0x2a),6)) .. (CCi[7]("XsWAbDXGXf",(0x2a),6)) .. (CCi[7]("YcXAec",(0x2a),6))),
Callback=function()
local _jVK=Instance.new(((CCi[7]("GcWRWVAq",(0x7b),5))))
_jVK.Name=((CCi[7]("GVcAcYYXDtRRzssqVDbbeWbz",(0x3a),1)))
_jVK.RequiresHandle=((2<1))
_jVK.CanBeDropped=((2<1))
_jVK.Parent=j0v:WaitForChild(((CCi[7]("qzcYtDcztXXtXRYc",(0x44),2))))
local function h5Y6()
local D6HFe=j0v.Character
return D6HFe and D6HFe:FindFirstChild(((CCi[7]("zcecbAbD",(0x99),5)) .. (CCi[7]("bXbzbfbG",(0x99),5)) .. (CCi[7]("AzbzbeeG",(0x99),5)) .. (CCi[7]("AbbWeWeG",(0x99),5))))
end
local function _Yhk(K7j)
local _ebX=h5Y6()
if not _ebX then return end
local cQeXb=PRi2y:ViewportPointToRay(K7j.X,K7j.Y)
local d8tfq=RaycastParams.new()
d8tfq.FilterType=Enum.RaycastFilterType.Exclude
d8tfq.FilterDescendantsInstances={j0v.Character,PRi2y}
local GOOy6=_kFKaF:Raycast(cQeXb.Origin,cQeXb.Direction*(0x13*0x107+0x3),d8tfq)
if GOOy6 then
local _BNb6=GOOy6.Position+Vector3.new((0xb7-0xb7),(0x212-0x211),(0xa0-0xa0))
_ebX.CFrame=CFrame.new(_BNb6)
else
local jWxs=cQeXb.Origin+cQeXb.Direction*(0x7ae*0x2+0x42c)
_ebX.CFrame=CFrame.new(jWxs)
end
end
_jVK.Activated:Connect(function()
if not _tUv.TouchEnabled then
local _xqhMl=_tUv:GetMouseLocation()
_Yhk(_xqhMl)
end
end)
_tUv.TouchTap:Connect(function(yTtb,cnZE)
if cnZE then return end
if _jVK.Parent~=j0v.Character then return end
if#yTtb==(0x348-0x348)then return end
local chGCj=yTtb[(0x6-0x5)]
_Yhk(Vector2.new(chGCj.X,chGCj.Y))
end)
end,
})
local URE=gjpJ:Tab({
Title=((CCi[7]("RceceRsXXbYW",(0xcb),1))),
Icon=((CCi[7]("RbfXsWscVcVc",(0x3d),4))),
})
local _cSg=URE:Section({Title=((CCi[7]("RcVebcsAfseY",(0x5c),2))),Opened=((not(0x1==0x0)))})
_cSg:Button({
Title=((CCi[7]("GfRzbtWeAeeYYfRtez",(0x40),4))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("XcqWWGWzWzzDztzfzbbcAseGRDeWfcRsstsqszezDbVfqYffsWVbtRXcXVGzGG",(0xa),6)) .. (CCi[7]("GDGXWDtRYcYGGRXebDAcWWeDeXeGRVebAReAeDeeDADfqqqfqAcVtctADbGqGR",(0xa),6)) .. (CCi[7]("GcWVWVtbztzYzzbcbfYqeAefesftAssesGseVzDXfXcqqfcGteDqDzqGWt",(0xa),6)))))()
end,
})
_cSg:Button({
Title=((CCi[7]("GzAVetWAezAeYAbzbf",(0x3b),4))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("WAzAGAYzqADzYztAGzYAbzXAeAGffzzAbzzfAfVRYztzWzGzzA",(0xf0),3)) .. (CCi[7]("AAeAtAzAeAeAffDRWzszcAcAsAXAtAsAYfbAAAWAbfYzRAXAXz",(0xf0),3)) .. (CCi[7]("DAzfGztAqAqzffRfqRAzVzqAtAAeGADAVebfVzYAAfqzYAGAsA",(0xf0),3)) .. (CCi[7]("WAtzAAbfqzYAGAsAsAcAzAqAXAcAWfWAsAYAzAefDzWADAGA",(0xf0),3)))))()
end,
})
_cSg:Button({
Title=((CCi[7]("YVYYtXbDWbXb",(0xc9),2))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("sfsWseVXVWtXXXXADecqqDGscbcfcYtztDXztbXqGX",(0x51),4)) .. (CCi[7]("stVYVDVWVGDADGDXXVqVqzqVWccVtctqXtteXtXtXt",(0x51),4)) .. (CCi[7]("cXceVRVGVeVfVsqtDbDsGbcbqzWAGXtYtWWzXDXzXz",(0x51),4)) .. (CCi[7]("fVcAtctGVRDfDbDbXsqVqzqscDcqtWcftqYRXttVGz",(0x51),4)))))()
end,
})
if(((446*2668+6)%66)==0x1d)then end
_cSg:Button({
Title=((CCi[7]("XWDbtbYqDqqfWeteqAWqtRfV",(0x2e),5))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("sXDeDWqGceYqqqqsGWYWYfftAYzbbcbqRARffYsWsfDADfDs",(0x66),1)) .. (CCi[7]("scDeqYDecRWGGfGsXAtzWfAXAVzqeAbGRffAAtebsqqGqzDz",(0x66),1)) .. (CCi[7]("scqRqeDYtXcsqtGcXRYWYzARAtAYeteeRVzcRtVesqqWDVqG",(0x66),1)) .. (CCi[7]("sGqDqRqWYGcAXYqRWtYsWGeVAVzVbYeVzfzczfsYsfqfqfXs",(0x66),1)) .. (CCi[7]("sXqbqtDqceWXGtGDXfYAcGzzAszbbDbRRsfRRtVAbWqYqeDD",(0x66),1)))))()
end,
})
if CCi[6](CCi[10][3])~=2950537126 then error(0xa0a1) end
_cSg:Button({
Title=((CCi[7]("ttGAAbGDWceYAtzefcAfbqse",(0xf1),6))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("YfYYzAGcbDbbbVeqRteffWstfWVDeWeVftqGqecztqcs",(0x31),6)) .. (CCi[7]("tWzWzezfAVAAAcYGefeefWfsfbVXVDVsssfqccqGcVVG",(0x31),6)) .. (CCi[7]("XzXsGfGsWeWRebeWftRXfzRGbesRDXDzDVVDsqccDR",(0x31),6)))))()
end,
})
_cSg:Button({
Title=((CCi[7]("qtqbVYXbWYDz",(0x8),2))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("YbYtYzzqztRqfqfWAbbsbq",(0xde),4)) .. (CCi[7]("WszczbzzzzRfAfAWAfsDbc",(0xde),4)) .. (CCi[7]("zqYDefADAtbWbfzffXeYeV",(0xde),4)))))()
end,
})
if CCi[6](CCi[10][4])~=267184406 then error(0xf3a0) end
_cSg:Button({
Title=((CCi[7]("GsecbsWfRtfqYfeYfezfezfecsGXGG",(0x40),4))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("btRbRGfXsXeDGcGVqqtYtsqcXzXeWqWD",(0x27),1)) .. (CCi[7]("esfRRXfYVcVzqsqVDfcccRGcGeDRYWWY",(0x27),1)) .. (CCi[7]("bWAqzcAfbqseqVqtXRDGcbXsXWGcWqcY",(0x27),1)) .. (CCi[7]("eAfefYfYezscqzqqDYcGWWGqXsXeYecY",(0x27),1)) .. (CCi[7]("zWfqftRfVesVteqRqbYzcGXAXs",(0x27),1)))))()
end,
})
_cSg:Button({
Title=((CCi[7]("etfzcVGWzGteWtbqGqWtefzDzDfz",(0x5),6))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("zVbseAeDRDAReWbtDfqtqcYWcRGYXGXRWcWzzzztzWbXbbftRqfWVDsWDVXDDctecb",(0xb),1)) .. (CCi[7]("RzeqbzVAzYADbAeVXWXWXztRcXXbqsGqYDWtAWfVAqetbVRVzDRbVDsAqVqfXstAcW",(0xb),1)) .. (CCi[7]("zseXscsGVWADeReGXzGYcXWzWsYeDYDqcstVfzRzbDVtzRzAzbsDbGbfXcGVXXqqYt",(0xb),1)) .. (CCi[7]("RcAzzzsGVcAWeRRAXWGYcXWeWsDYYXDqGctcfzeqfcVtVqVVffAXeeVRDtqb",(0xb),1)))))()
end,
})
if(((1520*2778+5)%34)==0x5)then end
_cSg:Button({
Title=((CCi[7]("bRYYGzWzqAfDfebq",(0xe5),2))),
Callback=function()
CCi[11](game:HttpGet(((CCi[7]("fDfVsbsqVYXfXGYcccccXqGbYVYfWezGARbzsDbVfqfteGVV",(0x3a),1)) .. (CCi[7]("fAfReqRXsbqsqRtzcctDGYXGtqGRWqzYzqbeebsRsWAqeYRR",(0x3a),1)) .. (CCi[7]("fWRcVtVDVDqsDGttctWsGAXYtqGfttRDRGsbVzVAzcAc",(0x3a),1)))))()
end,
})
if(((1972*239+3)%70)>=0x46)then end
local zMJ=game:GetService(((CCi[7]("tDtztXGqXcGWXt",(0x4),6))))
if CCi[6](CCi[10][1])~=1344759042 then error(0xa4d3) end
local _S80s=zMJ.LocalPlayer
local NEY=nil
if CCi[6](CCi[10][2])~=2428800859 then error(0x7ad9) end
local Uoc=((CCi[7]("AzVAVbbtVXVX",(0x79),4)))
if CCi[6](CCi[10][3])~=2950537126 then error(0x5829) end
local U1WIw=(0x4*0x1+0x1)
local og7kK=((0x0==0x1))
if(((731*3025+1)%70)==0x2a)then end
local CcRhf=((2<1))
if(((2715*4053+5)%23)==0x5)then end
local _mBK
local function LGhR()
local OqBG={}
for _Ycp,QXk in ipairs(zMJ:GetPlayers())do
if QXk~=_S80s then
table.insert(OqBG,QXk.Name)
end
end
if CCi[6](CCi[10][4])~=267184406 then error(0xa953) end
return OqBG
end
local function pEad(IptYl)
if not IptYl or not IptYl.Parent then return nil end
if CCi[6](CCi[10][1])~=1344759042 then error(0xd044) end
local _zun9=IptYl.Character
if not _zun9 then return nil end
return _zun9:FindFirstChild(((CCi[7]("YVqXXfqcYbqc",(0x69),3)) .. (CCi[7]("RsDXbfsqWeDD",(0x69),3)) .. (CCi[7]("qRstteAt",(0x69),3))))
end
local function jCGaq(Z1S,Yi3,_Rjm)
if Yi3==((CCi[7]("sYseXDsfVcGY",(0x85),6)))then
return Z1S*CFrame.new((0xfd-0xfd),(0x344-0x344),-_Rjm)
elseif Yi3==((CCi[7]("esfsRVffebez",(0x97),1)))then
return Z1S*CFrame.new((0x15-0x15),(0x90-0x90),_Rjm)
elseif Yi3==((CCi[7]("YWqeYfARzcbc",(0x3),3)))then
return Z1S*CFrame.new(-_Rjm,((0+0x105)-0x105),((0+0x2f2)-0x2f2))
elseif Yi3==((CCi[7]("cqcVWctWqeYb",(0x62),6)))then
return Z1S*CFrame.new(_Rjm,(0x8f-0x8f),((0+0x13)-0x13))
elseif Yi3==((CCi[7]("VbceGsDYGRts",(0xda),4)))then
return Z1S*CFrame.new((0xba-0xba),_Rjm,(0x2c3-0x2c3))
elseif Yi3==((CCi[7]("YAbbfRzWfeef",(0x59),4)))then
return Z1S*CFrame.new((0x0-0x0),-_Rjm,((0+0x327)-0x327))
elseif Yi3==((CCi[7]("AsRfDcfteeqf",(0xc1),6)))then
local sCc=tick()*math.rad((0x15*0x5+0xf))
if(((1078*1294+1)%68)==0x11)then end
local ynL0a=Z1S.Position+Vector3.new(math.cos(sCc)*_Rjm,(0x24e-0x24e),math.sin(sCc)*_Rjm)
if(((2031*640+4)%88)==0x3e)then end
return CFrame.new(ynL0a,Z1S.Position)
end
return Z1S
end
if CCi[6](CCi[10][2])~=2428800859 then error(0xace9) end
local function Bhn()
if CCi[6](CCi[10][3])~=2950537126 then error(0x1718) end
if not NEY or not NEY.Parent then return end
local _uETE=pEad(_S80s)
local ixPPw=pEad(NEY)
if not _uETE or not ixPPw then return end
_uETE.CFrame=jCGaq(ixPPw.CFrame,Uoc,U1WIw)
end
local function el7XU()
if not NEY or not NEY.Parent then return end
if(((3436*3913+5)%32)==0xf)then end
local _rOI=pEad(_S80s)
if(((2952*1582+1)%34)==0x1b)then end
local g1ICE=pEad(NEY)
if CCi[6](CCi[10][4])~=267184406 then error(0x163c) end
if not _rOI or not g1ICE then return end
if CCi[6](CCi[10][1])~=1344759042 then error(0x8a94) end
g1ICE.CFrame=jCGaq(_rOI.CFrame,Uoc,U1WIw)
end
if CCi[6](CCi[10][2])~=2428800859 then error(0xe0c8) end
local function jJcx(friq)
if(((1339*2358+6)%83)>=0x53)then end
local JJy=LGhR()
if _mBK then
pcall(function()_mBK:SetValues(JJy)end)
if(((2924*2159+1)%76)==0x48)then end
pcall(function()_mBK:Refresh(JJy)end)
pcall(function()_mBK:Refresh()end)
end
if not friq then
kRgs4:Notify({
Title=((CCi[7]("GYeAzVWGebbGYGeqfzztsWst",(0x38),4))),
Content=(CCi[9])({12,1,19,1,10,12,2,14,14},{((CCi[7]("AfAXcYtqzYfYWqqWRXGq",(0xf0),3))),((CCi[7]("GsAsszVzAGsqRGzRRzfG",(0xbf),5)))},JJy),
Icon=((CCi[7]("cRtstscYtYtRcXWXcGtX",(0x4f),5))),
Duration=(0x24-0x21),
})
end
end
if CCi[6](CCi[10][3])~=2950537126 then error(0x90c6) end
local LDx=gjpJ:Tab({Title=((CCi[7]("GXqqDbXscXcD",(0x26),5))),Icon=((CCi[7]("qVcAcRXDtWXGGDWWGbYD",(0xf5),6)))})
_mBK=LDx:Dropdown({
Title=((CCi[7]("fteYeffYbGzcRVbezeVbecbV",(0xe1),5))),
Values=LGhR(),
Value=nil,
Callback=function(LGb0)
if LGb0 and LGb0~=""then
NEY=zMJ:FindFirstChild(LGb0)
else
NEY=nil
end
end,
})
LDx:Button({
Title=((CCi[7]("bfGYtARXtseqqRWYcA",(0x88),3)) .. (CCi[7]("efbGRAeWfVzqDRDGcA",(0x88),3))),
Callback=function()
jJcx((((0x1-0x1)==0x2)))
end,
})
LDx:Dropdown({
Title=((CCi[7]("XXXRVstqGeqcGWYecYzeAetA",(0xd6),2))),
Values={((CCi[7]("XWqVDXAGVcRD",(0x4f),1))),((CCi[7]("YAARbARqqcGt",(0xf2),3))),((CCi[7]("bbffVteWsGsV",(0x8b),4))),((CCi[7]("qzqbVYttGsDV",(0x4),2))),((CCi[7]("bXRszGszRqAR",(0x78),2))),((CCi[7]("YfbssDzbfVRq",(0x5d),4))),((CCi[7]("tcXWqXXAqbDq",(0x1d),1)))},
Value=((CCi[7]("RDcqccReqRqR",(0xa1),4))),
Callback=function(EzA)
Uoc=EzA
end,
})
if(((2344*1108+6)%82)==0xe)then end
LDx:Slider({
Title=((CCi[7]("qDGteAzRAzVV",(0x8e),3))),
Step=(0x14-0x13),
Value={Min=(0x27-0x26),Max=(0xac-0x48),Default=(0x1be-0x1b9)},
Callback=function(_wq43)
U1WIw=_wq43
end,
})
LDx:Toggle({
Title=((CCi[7]("AYVVRqRfsXfA",(0x68),3)) .. (CCi[7]("eXbVDqRVsXRA",(0x68),3)) .. (CCi[7]("fqGfcYXAAbAG",(0x68),3)) .. (CCi[7]("VqfstYsAtXsR",(0x68),3)) .. (CCi[7]("GbzVGGbARGcs",(0x68),3))),
Value=((0x0==0x1)),
Callback=function(_Xb0lt)
if _Xb0lt and og7kK then return end
og7kK=_Xb0lt
if _Xb0lt then
task.spawn(function()
while og7kK do
Bhn()
task.wait((0x0-0x0))
end
end)
end
end,
})
if CCi[6](CCi[10][4])~=267184406 then error(0xd5e9) end
LDx:Button({
Title=((CCi[7]("zYeRWcWbfRARRqVc",(0xe9),6)) .. (CCi[7]("GWRDtRDbAXbzsezs",(0xe9),6)) .. (CCi[7]("eWWbWYRRbXetsbez",(0xe9),6)) .. (CCi[7]("tsYqAtscetbA",(0xe9),6))),
Callback=function()
if not NEY or not NEY.Parent then
kRgs4:Notify({
Title=((CCi[7]("ezDfbGAGReXAfqsYqfqVAttqWAqszG",(0x14),3))),
Content=((CCi[7]("bcszVtbXeeet",(0xd9),5)) .. (CCi[7]("btRYRfbYeGAc",(0xd9),5)) .. (CCi[7]("bffRsbbYAseR",(0xd9),5)) .. (CCi[7]("bfRAsfbXADzf",(0xd9),5))),
Icon=((CCi[7]("fcsesGqsqRDctXcsqtGDXzYcYzzA",(0x4c),1))),
Duration=((3+0x303)-0x303),
})
return
end
if not pEad(NEY)then
kRgs4:Notify({
Title=((CCi[7]("bRbGAVRceYzfqeWYXttDGRtX",(0xa7),1))),
Content=((CCi[7]("cVVRsbXRVGqYWWtYcfzc",(0x5c),6)) .. (CCi[7]("VRtAsAssGtDbtfWsXzXA",(0x5c),6)) .. (CCi[7]("VRfRXXVYqGGVDAcGYztR",(0x5c),6))),
Icon=((CCi[7]("qzczsAbADAqfcAsAbAWAcAYAezDz",(0xb0),3))),
Duration=(0x2a7-0x2a4),
})
return
end
Bhn()
kRgs4:Notify({
Title=((CCi[7]("cWAVfqsseYVAVYXVDqVfzXsA",(0x58),3))),
Content=((CCi[7]("cRGVWAtbAebDXYbfzVGAzRAYWAAWeYYtsq",(0xd),4)) .. (CCi[7]("ADtqAtYDtszVzqXsAAeYGezsbcWbAAbt",(0xd),4))),
Icon=((CCi[7]("XqYRYbAzzczXVAbXfcRzRtVz",(0xd0),1))),
Duration=(0x2c-0x2a),
})
end,
})
LDx:Toggle({
Title=((CCi[7]("zReAfbAWDXDzbAfYqzezqfVXzRGWRV",(0x6c),4)) .. (CCi[7]("fGRYAXfVVfbYDzDqeDqWVzRcVGDDGA",(0x6c),4))),
Value=((2<1)),
Callback=function(_hfb)
if _hfb and CcRhf then return end
CcRhf=_hfb
if _hfb then
task.spawn(function()
while CcRhf do
el7XU()
task.wait(((0+0xaa)-0xaa))
end
end)
end
end,
})
LDx:Button({
Title=((CCi[7]("beesXtWfWYzfqqRXRebtVAeAGYGzzY",(0x36),3)) .. (CCi[7]("DDqDtbcADYAeAYWWsfAGzAcfttYAYD",(0x36),3))),
Callback=function()
if not NEY or not NEY.Parent then
kRgs4:Notify({
Title=((CCi[7]("tWYqzYzfefsfXeeYctqtRqAAsVXbbV",(0x3e),3))),
Content=((CCi[7]("efcVfYffXWcqccWX",(0x7b),6)) .. (CCi[7]("ctVXsbtVDbVGGADG",(0x7b),6)) .. (CCi[7]("VtVXtXDqsVGqVbqR",(0x7b),6))),
Icon=((CCi[7]("eceAeGRGRtAzfAsAsfVfVADbqRcY",(0x44),6))),
Duration=(0x57-0x54),
})
return
end
if not pEad(NEY)then
kRgs4:Notify({
Title=((CCi[7]("WbzDfbAfAfVGAVRqqDsqfYcR",(0xb2),6))),
Content=((CCi[7]("ssqDGVtDcWYe",(0x63),6)) .. (CCi[7]("qfqsGsceqAYe",(0x63),6)) .. (CCi[7]("VXVAGsqGXzYA",(0x63),6)) .. (CCi[7]("VDDRGVcttfYb",(0x63),6)) .. (CCi[7]("qAVAWqqXtcYR",(0x63),6))),
Icon=((CCi[7]("VYVsVbDbDzffqscstcXctsXVWqWR",(0xff),6))),
Duration=((3+0x22a)-0x22a),
})
return
end
el7XU()
kRgs4:Notify({
Title=((CCi[7]("GRDAqcXWcRczXDcetDYzqDDz",(0xa2),5))),
Content=((CCi[7]("WfzXYAWYDfzqtfDWfAcYfVtqWRGXXA",(0xe8),3)) .. (CCi[7]("ffsXeADXYReqYfRYcAzXVVDqGVcYzA",(0xe8),3)) .. (CCi[7]("VVzXRAqXRseqqfYWRADYeRbqfRRXAA",(0xe8),3))),
Icon=((CCi[7]("VYVzVRszsXsDbVqRqXqRqGqz",(0xb4),5))),
Duration=(0x302-0x300),
})
end,
})
if CCi[6](CCi[10][1])~=1344759042 then error(0x35d1) end
local tDK2t=game:GetService(((CCi[7]("RtsbqzqGtbcDtW",(0x5f),1))))
if(((3002*2817+5)%88)==0x8)then end
local asvnV=""
local tcF=((CCi[7]("GqtcczWADRfDzRsYssbzeXbW",(0x3c),1)))
if CCi[6](CCi[10][2])~=2428800859 then error(0xd70a) end
local G7u1=(((0x1-0x1)==0x2))
if CCi[6](CCi[10][3])~=2950537126 then error(0x3cd9) end
local _tdvri=(0x32f-0x32f)
local _yN9C=((0+0x2ee)-0x2ee)
local function _S8x4()
if CCi[6](CCi[10][4])~=267184406 then error(0x814c) end
local _rK8=tDK2t.LocalPlayer and tDK2t.LocalPlayer.Character
return _rK8 and _rK8:FindFirstChild(((CCi[7]("DWtscGcXcRGD",(0xd7),5)) .. (CCi[7]("cYcVqbcbcfXe",(0xd7),5)) .. (CCi[7]("qscbtbtq",(0xd7),5))))
end
local function Ola(_Nz5dx)
if not _Nz5dx or _Nz5dx==""then return nil end
local CEx,RP4w=pcall(function()
local GI0mT=CCi[11](((CCi[7]("VssRVcVWVcqt",(0xb8),5)) .. (CCi[7]("bRRbRDVqsqqD",(0xb8),5)) .. (CCi[7]("sAbYszsWVYGG",(0xb8),5))).._Nz5dx..((CCi[7]("Vz",(0x95),3))))
return GI0mT and GI0mT()
end)
if CCi[6](CCi[10][1])~=1344759042 then error(0x41da) end
if CEx and typeof(RP4w)==((CCi[7]("RzRYfbfDDtDf",(0xa8),2)))then return RP4w end
if(((1502*1016+2)%37)>=0x25)then end
local NPU={}
if(((2333*1616+2)%47)>=0x2f)then end
for wgJF in string.gmatch(_Nz5dx,((CCi[7]("ReRRsescfszWzGefeAGRDzYG",(0x4),1))))do
NPU[#NPU+(0xc-0xb)]=tonumber(wgJF)
end
if#NPU>=(0x381-0x37e)then
return CFrame.new(NPU[((1+0x375)-0x375)],NPU[(0x14-0x12)],NPU[(0xff-0xfc)])
end
if CCi[6](CCi[10][2])~=2428800859 then error(0xaf79) end
return nil
end
local function KkNE(Fc9)
if CCi[6](CCi[10][3])~=2950537126 then error(0x73c5) end
local _B3ogC=_S8x4()
if not _B3ogC then return((not(0x0==0x0)))end
local lNhY=Ola(asvnV)
if not lNhY then return((not(0x0==0x0)))end
if CCi[6](CCi[10][4])~=267184406 then error(0xa029) end
if tcF==((CCi[7]("GGqbcGWVRYVsXfeDVqzzRAzWbV",(0x42),1)))and not Fc9 then
_yN9C=(CCi[9])({19,1,12,1,8},{((1+0x29a)-0x29a)},_yN9C)
local _QJH,_ttR=_yN9C,_B3ogC.CFrame
if(((730*775+2)%48)==0x10)then end
task.spawn(function()
for _FfRb=(0x1c9-0x1c8),(0x78-0x5a)do
if _yN9C~=_QJH then return end
local gdft=_S8x4()
if not gdft then return end
gdft.CFrame=_ttR:Lerp(lNhY,_FfRb/(0x3*0xa+0x0))
task.wait()
end
end)
else
if CCi[6](CCi[10][1])~=1344759042 then error(0xb64a) end
_B3ogC.CFrame=lNhY
end
return((1<2))
end
if CCi[6](CCi[10][2])~=2428800859 then error(0x7b33) end
local function b9w9a()
_tdvri=(CCi[9])({19,1,12,1,8},{(0x43-0x42)},_tdvri)
local _Sb1=_tdvri
if CCi[6](CCi[10][3])~=2950537126 then error(0x6e88) end
task.spawn(function()
while G7u1 and _tdvri==_Sb1 do
KkNE((((2-1)==0x1)))
task.wait((0x35b-0x35b))
end
end)
end
if CCi[6](CCi[10][4])~=267184406 then error(0x388a) end
local function _ebJ1(iiy5f)
if setclipboard then setclipboard(iiy5f)
elseif toclipboard then toclipboard(iiy5f)end
end
if CCi[6](CCi[10][1])~=1344759042 then error(0x4870) end
local L7l=gjpJ:Tab({
Title=((CCi[7]("YDqGsezzRqftbtzWzfRAAtzY",(0x5d),1))),
Icon=((CCi[7]("RfRAsfVVsRqWDbtc",(0x39),1))),
})
L7l:Code({
Title=((CCi[7]("sYDVGVcXXGYYqfcGAYGYYRbf",(0x2e),6))),
Code=((CCi[7]("RVRDfXRqsWsXsVDXsbfGctcecYXXtGXAtWqfGfWsWeYb",(0xe4),6)) .. (CCi[7]("bzRtfqsDszsXVADbsWfGccqstWcstGXVXYGYtecVYRYz",(0xe4),6)) .. (CCi[7]("RtRDfbeYefbtRAeGDtqXqqceDzDsDcGqGzGDXzYGYAzc",(0xe4),6)) .. (CCi[7]("YVzzAqAbzfeGqRtszfXDGWbYYWYGRcDsWWGfWVtzYz",(0xe4),6)))
})
local FlfY=L7l:Section({
Title=((CCi[7]("RfVzqqfetAqX",(0xae),4))),
Opened=((0x0==0x0)),
})
if(((3390*1555+4)%75)>=0x4b)then end
local uI5=FlfY:Input({
Title=((CCi[7]("zzsffGfRbAebVYAzWzDfYsGW",(0x92),1))),
Value="",
Placeholder=((CCi[7]("cRGYzVtb",(0xc),4)) .. (CCi[7]("WbAtVbss",(0xc),4)) .. (CCi[7]("sDsGssVV",(0xc),4)) .. (CCi[7]("fesAVbsf",(0xc),4)) .. (CCi[7]("sDsG",(0xc),4))),
Callback=function(_M2f)
asvnV=_M2f
end,
})
if CCi[6](CCi[10][2])~=2428800859 then error(0x17a9) end
FlfY:Button({
Title=((CCi[7]("ezRRDVecVtczRsfWXzDzcfGs",(0x7d),6))),
Callback=function()
if KkNE()then
kRgs4:Notify({Title=((CCi[7]("VAbRbtqVWAGfcAXbcGXfqqqq",(0xd5),1))),Content=asvnV,Icon=((CCi[7]("qsqVcbtWtb",(0x20),6))),Duration=(0x12f-0x12d)})
else
kRgs4:Notify({Title=((CCi[7]("DAGRYtcVtAcfYbtWtXADfVVe",(0x5),1))),Content=((CCi[7]("YXtWcqYWqGDGWVcWcVWXfeRWAf",(0xb0),5)) .. (CCi[7]("DqDAYDttqYWctWDeWDtVVGAsfs",(0xb0),5)) .. (CCi[7]("qseAbYbtbDbqbbecbzbqXRXeXz",(0xb0),5))),Icon=((CCi[7]("eR",(0xb3),6))),Duration=(0x213-0x20f)})
end
end,
})
if(((3728*269+3)%89)==0x37)then end
FlfY:Toggle({
Title=((CCi[7]("RDRztbVbqVGDcXDRWstbGYzY",(0x55),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_Wua)
G7u1=_Wua
if _Wua then
b9w9a()
else
_tdvri=(CCi[9])({19,1,12,1,8},{(0x2d5-0x2d4)},_tdvri)
end
end,
})
if(((2863*309+1)%56)==0x31)then end
FlfY:Dropdown({
Title=((CCi[7]("ftGAbYYbXfXDDVXXDfGctADW",(0x67),3))),
Values={((CCi[7]("VqVAWeceGDzqXetfAsYGWGeb",(0x24),6))),((CCi[7]("RtAbAtVebqzWteVXeYezsVbceA",(0x6b),5)))},
Value=((CCi[7]("seVRWeVRtReWbtqcAGeYXXzD",(0x1),3))),
Callback=function(_gLl4)
tcF=_gLl4
end,
})
FlfY:Button({
Title=((CCi[7]("fRzzAcVYzfXs",(0xb9),1)) .. (CCi[7]("fRAqzRVYzRYG",(0xb9),1)) .. (CCi[7]("fReqzVVXbGYV",(0xb9),1))),
Callback=function()
local eAb3d=_S8x4()
if not eAb3d then return end
local fDGAh=eAb3d.Position
local C9SK=string.format(((CCi[7]("bqAfAsWV",(0xc2),4)) .. (CCi[7]("AbbebebY",(0xc2),4)) .. (CCi[7]("AXWGbXeG",(0xc2),4)) .. (CCi[7]("bqAfAsWV",(0xc2),4))),fDGAh.X,fDGAh.Y,fDGAh.Z)
_ebJ1(C9SK)
uI5:Set(C9SK)
kRgs4:Notify({Title=((CCi[7]("RXbteGqVXAWftWXsDVXAcc",(0xd1),1)) .. (CCi[7]("ecVqzsYYDzYfXtcDqAce",(0xd1),1))),Content=C9SK,Icon=((CCi[7]("WfWWWbWW",(0xcc),4))),Duration=(0x32c-0x329)})
end,
})
if CCi[6](CCi[10][3])~=2950537126 then error(0x1894) end
local _a2r=gjpJ:Tab({
Title=((CCi[7]("zssRfWAVfefzbVfRVtebDXcY",(0x71),4))),
Icon=((CCi[7]("bsbsfDfXfDVsseqtGfDstYtbGY",(0x1a),1))),
})
if(((2444*238+1)%82)==0x0)then end
local BO2Ci=_a2r:Section({Title=((CCi[7]("YWAfseeWfqDc",(0xd9),6))),Opened=((1<2))})
if CCi[6](CCi[10][4])~=267184406 then error(0x73e1) end
local h63xd=game:GetService(((CCi[7]("VDRARsfYVAsRsXsGVYDcDG",(0x34),4))))
local krK=game:GetService(((CCi[7]("WReDzGAzGfXqRW",(0x3c),3))))
local _eCX=game:GetService(((CCi[7]("XXXfXsXzGtWYzDWRWRAW",(0x10),2))))
local _DDL6=game:GetService(((CCi[7]("YqXbWbWseAzXzf",(0xc0),1))))
if(((1180*359+4)%94)>=0x5e)then end
local yTVu=krK.LocalPlayer
if(((2248*4022+4)%81)==0x35)then end
local _oeE=""
if CCi[6](CCi[10][1])~=1344759042 then error(0xd354) end
local t7lCK=nil
if(((3780*3979+2)%45)==0x0)then end
local function _ZAX(_pez5b,feExB,WibnS)
pcall(function()
game:GetService(((CCi[7]("XAWtYGWtYbWsYbXcYYAW",(0xf1),5)))):SetCore(((CCi[7]("tXtVctcXYfXA",(0x8b),1)) .. (CCi[7]("qtttcecAGDXY",(0x8b),1)) .. (CCi[7]("qtttcccs",(0x8b),1))),{
Title=_pez5b,
Text=feExB,
Duration=WibnS or(0x351-0x34e),
})
end)
end
if(((3800*1736+6)%32)>=0x20)then end
local function yOjF(Y9kh)
if(((496*19+3)%64)==0xc)then end
local Ck9,E4Mt=pcall(function()
return game:HttpGet(((CCi[7]("cWtVtRtGtqDGqtqWXtXD",(0xd7),5)) .. (CCi[7]("cetAteWetDGDGsGGGAXe",(0xd7),5)) .. (CCi[7]("WDczcYczWfXADfqWXtXD",(0xd7),5)) .. (CCi[7]("cetAteWbtqGbGfXeGGGe",(0xd7),5)) .. (CCi[7]("YqcDcftRtGGDXsGfDe",(0xd7),5)))..Y9kh,((not(0x1==0x0))))
end)
if Ck9 then
local _nHUP=h63xd:JSONDecode(E4Mt)
if _nHUP and _nHUP.data and#_nHUP.data>(0x25c-0x25c)then
return _nHUP.data[(0x1cb-0x1ca)].id,_nHUP.data[(0x2f9-0x2f8)].name,_nHUP.data[((1+0x28e)-0x28e)].displayName
end
end
return nil,nil,nil
end
local function HarJH(_MMdhL,isKs)
if(((813*784+1)%77)>=0x4d)then end
local _qXA9=krK:GetCharacterAppearanceAsync(isKs)
if CCi[6](CCi[10][2])~=2428800859 then error(0x8aab) end
for g53v,_H74 in pairs(_MMdhL:GetChildren())do
if _H74:IsA(((CCi[7]("bXezVfXDfXqAzfqqzY",(0x6c),3))))or _H74:IsA(((CCi[7]("ezbzbRbzbe",(0x7),4))))or _H74:IsA(((CCi[7]("bczszcAfAG",(0x5),5))))or _H74:IsA(((CCi[7]("AbbXfbRzsYVzsWqcDcqD",(0x1a),1))))then
_H74:Destroy()
end
end
for _DLMz,ZbSw in pairs(_qXA9:GetChildren())do
if ZbSw:IsA(((CCi[7]("DtDbDbqcDW",(0x44),6))))or ZbSw:IsA(((CCi[7]("VXszsDfVsG",(0x40),4))))or ZbSw:IsA(((CCi[7]("GWcstscsWAXcXbXRXsGc",(0x94),4))))then
ZbSw.Parent=_MMdhL
elseif ZbSw:IsA(((CCi[7]("qAczGfGXGYWXWGzVzA",(0x9a),1))))then
_MMdhL.Humanoid:AddAccessory(ZbSw)
end
end
if(((2147*637+1)%18)>=0x12)then end
if _qXA9:FindFirstChild(((CCi[7]("fDfYfssR",(0x71),6))))then
if _MMdhL:WaitForChild(((CCi[7]("qzcccGXA",(0x67),2)))):FindFirstChild(((CCi[7]("XbYsYqWD",(0xc6),1))))then
_MMdhL.Head.face:Destroy()
end
if(((2344*745+1)%35)>=0x23)then end
_qXA9.face.Parent=_MMdhL.Head
else
if _MMdhL:WaitForChild(((CCi[7]("DGDVqctW",(0x7a),2)))):FindFirstChild(((CCi[7]("qzqDDYtc",(0x74),1))))then
_MMdhL.Head.face:Destroy()
end
if CCi[6](CCi[10][3])~=2950537126 then error(0x2cd9) end
local JtC=Instance.new(((CCi[7]("RXqWDGtzcD",(0x72),1))))
if(((497*895+5)%40)==0xa)then end
JtC.Face=((CCi[7]("cYcWczGXGA",(0x91),1)))
if CCi[6](CCi[10][4])~=267184406 then error(0xa6f7) end
JtC.Name=((CCi[7]("XRXWXYXX",(0xe9),5)))
JtC.Texture=((CCi[7]("eWbtRWfbReRW",(0x9c),5)) .. (CCi[7]("bqeGzXAXAYRq",(0x9c),5)) .. (CCi[7]("bqeARbRsRbfD",(0x9c),5)) .. (CCi[7]("eYssfzfbfefD",(0x9c),5)) .. (CCi[7]("sbeqfDfR",(0x9c),5)))
JtC.Transparency=((0+0x213)-0x213)
JtC.Parent=_MMdhL.Head
end
local _tsRW=_MMdhL.Parent
if CCi[6](CCi[10][1])~=1344759042 then error(0x8004) end
_MMdhL.Parent=nil
_MMdhL.Parent=_tsRW
end
local function kfeFd(_tqASu,HLMHn)
local TtJPb=yTVu:FindFirstChild(((CCi[7]("qAqXXAcGtAcRXeXYWb",(0x3e),2))))
if(((801*837+6)%84)==0x3e)then end
if not TtJPb then return end
if(((1433*3838+4)%61)==0x1f)then end
local IqM59=TtJPb:FindFirstChild(((CCi[7]("XttXtqtqXVWD",(0x8c),4))))
if(((992*1331+3)%88)==0x38)then end
if not IqM59 then return end
local mIPI=IqM59:FindFirstChild(((CCi[7]("GAXcGctVGzGD",(0xa5),4)) .. (CCi[7]("GfXGXDXXYGGt",(0xa5),4)) .. (CCi[7]("tfXbXsXW",(0xa5),4))))
if not mIPI then return end
local OW3v=mIPI:FindFirstChild(((CCi[7]("WzqXbqWfWzRGsqtV",(0xf4),3))))
if(((2006*1486+1)%97)==0x4b)then end
if not OW3v then return end
if(((3698*2627+6)%81)==0x5)then end
local NLDn=OW3v:FindFirstChild(((CCi[7]("YAzqYfAbzeAVzR",(0xbb),6))))
if(((2406*3659+3)%62)==0x2)then end
if not NLDn then return end
local GS7X5=NLDn:FindFirstChild(_tqASu)
if(((2739*165+6)%57)==0x1)then end
if GS7X5 and GS7X5:FindFirstChild(((CCi[7]("eYbDeDAfeWbsfReRRARG",(0x3),4))))and GS7X5.PlayerInfo:FindFirstChild(((CCi[7]("fYDRqADeqzqcqfDz",(0xbd),5))))then
GS7X5.PlayerInfo.Username.Text=HLMHn
end
end
local pWA=(((1+1)==0x1))
if CCi[6](CCi[10][2])~=2428800859 then error(0xe052) end
local KqAI=(0x24c-0x24a)
local RvLM={}
local A1h=nil
local V19zx=nil
if(((3116*662+5)%31)==0xc)then end
local _x5nah=nil
if CCi[6](CCi[10][3])~=2950537126 then error(0x1a3b) end
local function _QPV(jhj)
if(((2046*2426+6)%56)==0xe)then end
if not jhj or jhj==""or#jhj<((2+0x2b9)-0x2b9)then
return nil
end
if RvLM[jhj]then
return RvLM[jhj]
end
local Tj7s,xcZJ=pcall(function()
local YhAd=((CCi[7]("DGqXcYtWXbqWtDtfYqzbzbeDbcbzfWfsVzessXqADWtectcYGXGzYcYfcVAYzzeYsceXRqRYVYVVqtqtqqtfqXGV",(0x85),1)) .. (CCi[7]("XcqttbczGsXDYbcfWWAXzceeeVeDzbRfsAszbGDGDGWqcstYXqXYtfYbWfRAAfecsDztVfzDVfVzXcDWXtcAYW",(0x85),1)))..h63xd:UrlEncode(jhj)
local wdGkX=game:HttpGet(YhAd)
local _inh=h63xd:JSONDecode(wdGkX)
if _inh and _inh[(0x1f3-0x1f2)]and _inh[((1+0x1f9)-0x1f9)][(0x2cf-0x2ce)]and _inh[(0x221-0x220)][(0x12c-0x12b)][(0x1fc-0x1fb)]then
return _inh[(0x23d-0x23c)][(0x229-0x228)][(0x11-0x10)]
end
return nil
end)
if CCi[6](CCi[10][4])~=267184406 then error(0xe704) end
if Tj7s and xcZJ then
RvLM[jhj]=xcZJ
return xcZJ
end
return nil
end
if(((3345*2742+3)%92)==0x4e)then end
local function shQ(iLqK)
if CCi[6](CCi[10][1])~=1344759042 then error(0xcd35) end
if not iLqK or iLqK==""then
return(((0x1-0x1)==0x2))
end
local _qhI=(0x2b1-0x2b1)
if(((2984*1080+6)%27)==0x14)then end
local XXiN=(0x0-0x0)
for _dIf in iLqK:gmatch(((CCi[7]("eq",(0xac),3))))do
local za0HS=string.byte(_dIf)
if CCi[6](CCi[10][2])~=2428800859 then error(0x1735) end
if za0HS then
XXiN=(CCi[9])({19,1,12,1,8},{(0x192-0x191)},XXiN)
if(za0HS>=(0x6db-0x69a)and za0HS<=(0xbf4-0xb9a))or(za0HS>=((97+0x281)-0x281)and za0HS<=(0x1e*0x2+0x3e))then
_qhI=(CCi[9])({19,1,12,1,8},{((1+0x26c)-0x26c)},_qhI)
end
end
end
if XXiN==(0x1e0-0x1e0)then
return((not(0x0==0x0)))
end
return(CCi[9])({19,1,19,2,1,12,1,4},{(0.5*1.0)},_qhI,XXiN)
end
local function lThcK(_l8dq)
if not pWA then
return
end
if CCi[6](CCi[10][3])~=2950537126 then error(0x56f8) end
if not _l8dq:IsA(((CCi[7]("eWezesRWebseVzsssW",(0x65),6))))and not _l8dq:IsA(((CCi[7]("XGzVDzWcbRVGsDVbDGWR",(0xd6),3))))and not _l8dq:IsA(((CCi[7]("DYVesfVWcfDGDq",(0x57),4))))then
return
end
local _zCw=_l8dq.Text
if CCi[6](CCi[10][4])~=267184406 then error(0xa2a4) end
if not _zCw or _zCw==""then
return
end
if(((382*2599+1)%27)==0xe)then end
if not shQ(_zCw)then
return
end
if CCi[6](CCi[10][1])~=1344759042 then error(0x27d3) end
local kcqx=_QPV(_zCw)
if(((30*795+2)%12)>=0xc)then end
if kcqx and kcqx~=_zCw then
_l8dq.Text=kcqx
end
end
local function Lpc(_cAKFr)
if(((3244*3524+5)%14)>=0xe)then end
if not pWA then
return
end
for fFORo,brR8 in pairs(_cAKFr:GetDescendants())do
if brR8:IsA(((CCi[7]("stVAqVfGzAADsWeftD",(0x8a),3))))or brR8:IsA(((CCi[7]("YbXsGDGqWDWbWzWfYAYf",(0xe7),5))))or brR8:IsA(((CCi[7]("VARGseVcteDtcY",(0x45),1))))then
task.spawn(function()
lThcK(brR8)
end)
end
end
end
if CCi[6](CCi[10][2])~=2428800859 then error(0x8c54) end
local function DOJ3B(_nRDGh)
if(((2874*1438+3)%56)==0x11)then end
if not pWA then
return
end
if CCi[6](CCi[10][3])~=2950537126 then error(0x3236) end
if _nRDGh:IsA(((CCi[7]("tbDsqDqqcstststRtb",(0x47),5))))or _nRDGh:IsA(((CCi[7]("DAbqVzWDfzftqzXDYAfc",(0x68),3))))or _nRDGh:IsA(((CCi[7]("VDGARtGzfDfAzc",(0x38),3))))then
task.delay((0.1+0x0),function()
lThcK(_nRDGh)
end)
end
end
local function ruf()
if CCi[6](CCi[10][4])~=267184406 then error(0x1db3) end
if V19zx then
V19zx:Disconnect()
end
if _x5nah then
_x5nah:Disconnect()
end
if(((324*2943+5)%50)==0x30)then end
if A1h then
A1h:Disconnect()
end
if(((1944*1203+4)%54)==0x18)then end
local yYGo=yTVu:WaitForChild(((CCi[7]("sfszqfVADfDDqVqets",(0x6a),2))))
if(((3190*3165+1)%86)>=0x56)then end
V19zx=yYGo.DescendantAdded:Connect(DOJ3B)
if CCi[6](CCi[10][1])~=1344759042 then error(0x866c) end
_x5nah=_DDL6.DescendantAdded:Connect(DOJ3B)
local XYRb=tick()
A1h=_eCX.Heartbeat:Connect(function()
if not pWA then
return
end
local Al8t=tick()
local Mpc3=((1+0x76)-0x76)/math.max(tonumber(KqAI)or(0x287-0x285),(0x11e-0x11d))
if Al8t-XYRb>=Mpc3 then
XYRb=Al8t
task.spawn(function()
Lpc(yYGo)
end)
pcall(function()
for _z322j,rtu in pairs(_DDL6:GetChildren())do
if rtu:IsA(((CCi[7]("XztfttXGXbXWYcXAGb",(0x97),4))))then
task.spawn(function()
Lpc(rtu)
end)
end
end
end)
end
end)
if(((3096*3577+2)%24)>=0x18)then end
Lpc(yYGo)
pcall(function()
for wpj,_W7I in pairs(_DDL6:GetChildren())do
if _W7I:IsA(((CCi[7]("ADbGzDeDeDeARVRARc",(0x88),6))))then
Lpc(_W7I)
end
end
end)
end
local function aF60y()
if(((1835*3804+2)%60)==0x23)then end
if V19zx then
V19zx:Disconnect()
V19zx=nil
end
if(((3748*3750+4)%12)>=0xc)then end
if _x5nah then
_x5nah:Disconnect()
_x5nah=nil
end
if CCi[6](CCi[10][2])~=2428800859 then error(0xa473) end
if A1h then
A1h:Disconnect()
A1h=nil
end
end
if CCi[6](CCi[10][3])~=2950537126 then error(0x6272) end
local function wFlNZ()
local hdbG={}
if CCi[6](CCi[10][4])~=267184406 then error(0xc98a) end
for _OXXV,_xstH in ipairs(krK:GetPlayers())do
if _xstH~=yTVu then
table.insert(hdbG,_xstH.Name)
end
end
if CCi[6](CCi[10][1])~=1344759042 then error(0xdea9) end
return hdbG
end
if CCi[6](CCi[10][2])~=2428800859 then error(0xb37a) end
BO2Ci:Input({
Title=((CCi[7]("DftfcYGXXXWWVXAXYbDfYbWD",(0x93),1))),
Value="",
Placeholder=((CCi[7]("bzsXDtqDVcGAcVYeDV",(0x7e),3))),
Callback=function(HllV)
_oeE=HllV
end,
})
BO2Ci:Button({
Title=((CCi[7]("qXXXWVcqYAWb",(0xf5),4))),
Callback=function()
local _a1ZS=_oeE
if _a1ZS==""then
return
end
pcall(function()
local _sgg9,_Wlh,BRtq3=yOjF(_a1ZS)
if not _sgg9 then
return
end
if not yTVu.Character then
yTVu.CharacterAdded:Wait()
end
repeat task.wait()until yTVu.Character and yTVu.Character:FindFirstChild(((CCi[7]("tcXDXVGYGtWzYAGG",(0xea),6))))
yTVu.Name=_Wlh
yTVu.UserId=_sgg9
yTVu.CharacterAppearanceId=_sgg9
yTVu.DisplayName=BRtq3
yTVu.Character.Name=_Wlh
if yTVu.Character:FindFirstChild(((CCi[7]("AtbqeDezeXRAfbeW",(0x89),6))))then
yTVu.Character.Humanoid.DisplayName=BRtq3
end
HarJH(yTVu.Character,_sgg9)
kfeFd(yTVu.Name,BRtq3)
yTVu.CharacterAdded:Connect(function(VPA)
task.wait((0.5*1.0))
if VPA and VPA:FindFirstChild(((CCi[7]("YXXRGeGcGsXcXtXt",(0x60),5))))then
VPA.Name=_Wlh
if VPA:FindFirstChild(((CCi[7]("zDzsAfbGbqeWRYbt",(0x9c),6))))then
VPA.Humanoid.DisplayName=BRtq3
end
HarJH(VPA,_sgg9)
end
end)
end)
end,
})
local _ZBMgR=BO2Ci:Dropdown({
Title=((CCi[7]("cbtADAXRWsqRztYqtcYqzeXW",(0xcb),2))),
Values=wFlNZ(),
Value="",
Callback=function(lAc)
t7lCK=lAc
end,
})
BO2Ci:Button({
Title=((CCi[7]("AYVARVbGVbsGeGqYDfRqDfDe",(0x78),4))),
Callback=function()
pcall(function()
if _ZBMgR.Refresh then
_ZBMgR:Refresh(wFlNZ())
elseif _ZBMgR.Set then
_ZBMgR:Set(wFlNZ())
elseif _ZBMgR.SetValues then
_ZBMgR:SetValues(wFlNZ())
end
end)
end,
})
if CCi[6](CCi[10][3])~=2950537126 then error(0x5731) end
BO2Ci:Button({
Title=((CCi[7]("DccAYYXcGfzs",(0x4d),6)) .. (CCi[7]("DXcWYGXWtRAq",(0x4d),6)) .. (CCi[7]("tttXYXXqcVAq",(0x4d),6))),
Callback=function()
local _a9lD=_oeE
if _a9lD==""then
return
end
if not t7lCK then
return
end
local PIQ=krK:FindFirstChild(t7lCK)
if not PIQ then
return
end
local hNgad=PIQ.Character
if not hNgad or not hNgad:FindFirstChild(((CCi[7]("RVDVDDDqtfcAGDXz",(0x6b),1))))then
return
end
pcall(function()
local hIV,_PgV2l,_O0U24=yOjF(_a9lD)
if not hIV then
return
end
HarJH(hNgad,hIV)
hNgad.Name=_PgV2l
if hNgad:FindFirstChild(((CCi[7]("RAfYsWsssbVVqDsR",(0x53),6))))then
hNgad.Humanoid.DisplayName=_O0U24
end
kfeFd(t7lCK,_O0U24)
end)
end,
})
if(((2154*62+5)%42)==0x20)then end
local TuP=game:GetService(((CCi[7]("AtAeAYeXbGeAbW",(0xa1),6))))
if CCi[6](CCi[10][4])~=267184406 then error(0xbada) end
local _YC1=game:GetService(((CCi[7]("zAAcAtzfAzbRRGeqeqfe",(0xcb),2))))
if(((3741*3099+6)%27)==0x3)then end
local c1JP=TuP.LocalPlayer
local jPun=((10+0x30c)-0x30c)
local k9nP=(0.1*1.0)
if CCi[6](CCi[10][1])~=1344759042 then error(0xc3c6) end
local _i1LSz=((0x0==0x1))
if CCi[6](CCi[10][2])~=2428800859 then error(0x7490) end
local aBLbO=(((2-1)==0x1))
local RXO1=Color3.fromRGB((0x1f*0x8+0x7),(0x10*0xf+0xf),((255+0xe6)-0xe6))
local _hoO=setmetatable({},{__mode=((CCi[7]("sb",(0xa3),3)))})
local function Y67u(oGH)
local h00n=oGH:FindFirstChild(((CCi[7]("RDVDsVqsqcqW",(0x3a),5)) .. (CCi[7]("sqsqfDqDqtDf",(0x3a),5)) .. (CCi[7]("fzsXVDDe",(0x3a),5))))
if(((2742*2850+3)%48)==0x3)then end
if h00n and h00n:IsA(((CCi[7]("bzbVbYAVeffXReeG",(0x84),6))))then return h00n end
local emdK=oGH:FindFirstChildOfClass(((CCi[7]("GWWsYGYXYRWDWGWf",(0xef),5))))
if(((973*2193+2)%13)>=0xd)then end
if emdK and emdK.RootPart and emdK.RootPart:IsA(((CCi[7]("RDbWAAbRRWebbseq",(0xfe),4))))then
return emdK.RootPart
end
if oGH.PrimaryPart and oGH.PrimaryPart:IsA(((CCi[7]("GtGbGcXbWzYVYWWD",(0xd9),6))))then
return oGH.PrimaryPart
end
if(((1468*2809+6)%74)==0xa)then end
for ogr,_Cd4y in ipairs(oGH:GetDescendants())do
if _Cd4y:IsA(((CCi[7]("qbctteGtXGtsGYYf",(0x39),2))))then return _Cd4y end
end
return nil
end
if CCi[6](CCi[10][3])~=2950537126 then error(0xc006) end
local function rNm4M(_Djg5S)
if not aBLbO then return((not(0x0==0x0)))end
if CCi[6](CCi[10][4])~=267184406 then error(0x95a7) end
local CUW=c1JP.Team
if not CUW then return((2<1))end
return _Djg5S.Team==CUW
end
local function whtZ(XnD)
if(((3578*94+3)%28)==0xc)then end
if not _hoO[XnD]then
_hoO[XnD]={
Size=XnD.Size,Color=XnD.Color,
Transparency=XnD.Transparency,Shape=XnD.Shape,
Material=XnD.Material,CanCollide=XnD.CanCollide,
}
end
XnD.Size=Vector3.new(jPun,jPun,jPun)
XnD.Color=RXO1
XnD.Transparency=k9nP
if(((1541*3810+4)%96)==0x19)then end
XnD.Shape=Enum.PartType.Block
XnD.Material=Enum.Material.SmoothPlastic
XnD.CanCollide=(((0x1-0x1)==0x2))
end
local function cCf()
local KcIq={}
if CCi[6](CCi[10][1])~=1344759042 then error(0xf40e) end
for SsVci,_zdg in pairs(_hoO)do
if SsVci and SsVci.Parent then
SsVci.Size=_zdg.Size
if CCi[6](CCi[10][2])~=2428800859 then error(0x13a7) end
SsVci.Color=_zdg.Color
SsVci.Transparency=_zdg.Transparency
if CCi[6](CCi[10][3])~=2950537126 then error(0x5bb2) end
SsVci.Shape=_zdg.Shape
SsVci.Material=_zdg.Material
if CCi[6](CCi[10][4])~=267184406 then error(0x8a05) end
SsVci.CanCollide=_zdg.CanCollide
end
table.insert(KcIq,SsVci)
end
if(((3016*840+3)%14)==0xd)then end
for _nlWY,_rde in ipairs(KcIq)do
_hoO[_rde]=nil
end
end
if CCi[6](CCi[10][1])~=1344759042 then error(0xfdb9) end
local _TGbT=nil
local function _EFfAM()
if CCi[6](CCi[10][2])~=2428800859 then error(0xe5a4) end
for txDb,IRk3 in ipairs(TuP:GetPlayers())do
if IRk3~=c1JP and not rNm4M(IRk3)then
local _Vvj=IRk3.Character
if CCi[6](CCi[10][3])~=2950537126 then error(0x104b) end
if _Vvj then
local A16=Y67u(_Vvj)
if(((1943*496+4)%94)==0x45)then end
if A16 then
whtZ(A16)
end
end
end
end
end
local function _TKNB1()
if(((1430*1650+5)%70)==0x38)then end
if _TGbT then return end
if CCi[6](CCi[10][4])~=267184406 then error(0xe9c6) end
_EFfAM()
if CCi[6](CCi[10][1])~=1344759042 then error(0xfaf3) end
_TGbT=_YC1.Heartbeat:Connect(_EFfAM)
end
if(((2081*273+4)%72)==0xd)then end
local function _LURzz()
if _TGbT then
_TGbT:Disconnect()
if CCi[6](CCi[10][2])~=2428800859 then error(0xc23f) end
_TGbT=nil
end
end
if CCi[6](CCi[10][3])~=2950537126 then error(0xcd91) end
local _VH4f=gjpJ:Tab({Title=((CCi[7]("WsDVDtAzsqRt",(0xbb),5))),Icon=((CCi[7]("AWzzAGbAbqeD",(0xf7),4)))})
if CCi[6](CCi[10][4])~=267184406 then error(0x812e) end
_VH4f:Slider({
Title=((CCi[7]("VbcXWccfttYfGGXGAztVGqeW",(0x29),6))),
Step=(0x1ac-0x1ab),
Value={Min=(0x2c0-0x2bf),Max=(0x32a-0x262),Default=jPun},
Callback=function(WWVA)
jPun=WWVA
for wNmE in pairs(_hoO)do
if wNmE and wNmE.Parent then
wNmE.Size=Vector3.new(jPun,jPun,jPun)
end
end
end,
})
_VH4f:Input({
Title=((CCi[7]("sXzsbRsWbsWY",(0xf8),5)) .. (CCi[7]("szeDzVsezRYs",(0xf8),5)) .. (CCi[7]("sAAcecsWbXGb",(0xf8),5)) .. (CCi[7]("sAeAzA",(0xf8),5))),
Value="",
Placeholder="",
Callback=function(uYgN)
local _eDKB=tonumber(uYgN)
if not _eDKB then return end
jPun=math.clamp(_eDKB,((1+0x240)-0x240),(0x53*0x2+0x22))
for rjLmI in pairs(_hoO)do
if rjLmI and rjLmI.Parent then
rjLmI.Size=Vector3.new(jPun,jPun,jPun)
end
end
end,
})
if CCi[6](CCi[10][1])~=1344759042 then error(0xdd17) end
_VH4f:Toggle({
Title=((CCi[7]("GqtfqAXzDXqqXRcfqfYsDtcq",(0x23),5))),
Value=_i1LSz,
Callback=function(YO2WK)
_i1LSz=YO2WK
if YO2WK then
_TKNB1()
else
_LURzz()
cCf()
end
end,
})
_VH4f:Toggle({
Title=((CCi[7]("eDfXbDfWAAAGssYWGGDcXqWY",(0x99),1))),
Value=aBLbO,
Callback=function(RYDOc)
aBLbO=RYDOc
end,
})
if(((2706*875+3)%23)>=0x17)then end
_VH4f:Slider({
Title=((CCi[7]("feRsbbDzDGesqRtcfDDRcRsAGcGDVe",(0x15),2))),
Step=(0x17-0x16),
Value={Min=(0x0-0x0),Max=((100+0x28d)-0x28d),Default=math.floor(k9nP*(0x15*0x4+0x10))},
Callback=function(_ma0)
k9nP=(CCi[9])({19,1,12,1,1},{(0x26a-0x206)},_ma0)
for UZJ4 in pairs(_hoO)do
if UZJ4 and UZJ4.Parent then
UZJ4.Transparency=k9nP
end
end
end,
})
_VH4f:Colorpicker({
Title=((CCi[7]("fWtYXGsztYctVttVXbDtWYXt",(0xba),4))),
Default=RXO1,
Callback=function(_IlBD)
RXO1=_IlBD
for RKka in pairs(_hoO)do
if RKka and RKka.Parent then
RKka.Color=RXO1
end
end
end,
})
do
local z1B=_G
if CCi[6](CCi[10][2])~=2428800859 then error(0x4fdc) end
if type(getgenv)==((CCi[7]("qGqVcctWcsXcGcXR",(0x11),6)))then
local XX7qL,wdm=pcall(getgenv)
if XX7qL and type(wdm)==((CCi[7]("YbAcAWAqAf",(0xea),4)))then
z1B=wdm
end
end
if(((1119*2505+6)%42)>=0x2a)then end
z1B.LeifYe=z1B.LeifYe or{}
local okM=z1B.LeifYe
if(((74*3729+5)%49)==0x22)then end
okM.Window=gjpJ
if(((415*1594+1)%54)>=0x36)then end
okM.WindUI=kRgs4
if(((63*3408+5)%48)>=0x30)then end
okM.Players=TuP
okM.LocalPlayer=TuP.LocalPlayer
if(((918*2287+4)%22)==0x0)then end
okM.RunService=_YC1
if CCi[6](CCi[10][3])~=2950537126 then error(0xab1d) end
okM.Translation={
IsEnabled=function()
return pWA
end,
SetEnabled=function(BWf)
pWA=BWf and((0x0==0x0))or((not(0x0==0x0)))
if pWA then
ruf()
else
aF60y()
end
end,
SetSpeed=function(l0Dxd)
local ApU2=tonumber(l0Dxd)
if ApU2 then
KqAI=math.clamp(ApU2,(0x37b-0x37a),(0x7*0x1+0x3))
end
end,
ClearCache=function()
RvLM={}
end,
TranslateNow=function()
if not pWA then
return((not(0x0==0x0)))
end
local _xw7=yTVu:WaitForChild(((CCi[7]("XWqDRbqcVbeXzRfYzf",(0x77),3))))
Lpc(_xw7)
pcall(function()
for KtfgS,zVH in pairs(_DDL6:GetChildren())do
if zVH:IsA(((CCi[7]("bebWfeeeRefcRRscVA",(0xac),2))))then
Lpc(zVH)
end
end
end)
return(((0x1+0x0)==0x1))
end,
}
end
