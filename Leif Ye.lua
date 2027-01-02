--[[ This file is protected by ylw ]]
local iG={}
iG[1],iG[2],iG[3]=string.byte,string.char,table.concat
iG[4]=(function()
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
iG[6]=function(s)
local h=0
for i=1,#s do h=(h*131+iG[1](s,i))%0x100000000 end
return h%0x100000000
end
iG[5]={}
do local t="beYDAGqXfzctsRWV" for i=1,#t do iG[5][iG[1](t,i)]=i-1 end end
iG[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=iG[2](iG[4](iG[5][iG[1](s,i*2-1)]*16+iG[5][iG[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=iG[2]((iG[5][iG[1](s,i*2-1)]*16+iG[5][iG[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=iG[4](iG[5][iG[1](s,i*2-1)]*16+iG[5][iG[1](s,i*2)],(k*j)%256) o[j]=iG[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=iG[2]((iG[5][iG[1](s,i*2-1)]*16+iG[5][iG[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=iG[2](iG[4](iG[5][iG[1](s,i*2-1)]*16+iG[5][iG[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=iG[5][iG[1](s,i*2-1)]*16+iG[5][iG[1](s,i*2)] o[j]=iG[2]((255-((e-(k+j*9)%256))%256)) end
end
return iG[3](o)
end
iG[9]=function(_qU,_DN,...)
local _wk={}
local th=0
local _JTR={...}
local C3=1
while C3<=#_qU do
local efi=_qU[C3]
if efi==16 then C3=C3+1 th=th+1 _wk[th]=_DN[_qU[C3]]
elseif efi==17 then C3=C3+1 th=th+1 _wk[th]=_JTR[_qU[C3]]
elseif efi==3 then th=th-1 _wk[th]=_wk[th]+_wk[th+1]
elseif efi==10 then th=th-1 _wk[th]=_wk[th]-_wk[th+1]
elseif efi==12 then th=th-1 _wk[th]=_wk[th]*_wk[th+1]
elseif efi==15 then th=th-1 _wk[th]=_wk[th]/_wk[th+1]
elseif efi==8 then th=th-1 _wk[th]=_wk[th]%_wk[th+1]
elseif efi==13 then th=th-1 _wk[th]=_wk[th]//_wk[th+1]
elseif efi==14 then th=th-1 _wk[th]=_wk[th]^_wk[th+1]
elseif efi==5 then th=th-1 _wk[th]=_wk[th].._wk[th+1]
elseif efi==4 then th=th-1 _wk[th]=_wk[th]==_wk[th+1]
elseif efi==19 then th=th-1 _wk[th]=_wk[th]~=_wk[th+1]
elseif efi==2 then th=th-1 _wk[th]=_wk[th]<_wk[th+1]
elseif efi==18 then th=th-1 _wk[th]=_wk[th]<=_wk[th+1]
elseif efi==1 then th=th-1 _wk[th]=_wk[th]>_wk[th+1]
elseif efi==11 then th=th-1 _wk[th]=_wk[th]>=_wk[th+1]
elseif efi==7 then _wk[th]=-_wk[th]
elseif efi==9 then _wk[th]=not _wk[th]
elseif efi==6 then _wk[th]=#_wk[th]
end
C3=C3+1
end
return _wk[th]
end
do
local ok3,b=pcall(function() return iG[1]("A",1)==65 and iG[2](66)=="B" and iG[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x8f4d) end
end
iG[10]={"a0ec2d3446bcb58bfd2","b5a37c88f30dc4bd382b2","d5b1a784edb4344933e91","bba38f59f6dfb70bb25b","d15866529d91dcd48","4420e62b77b4085e264938a"}
if iG[6](iG[10][1])~=4098974664 or iG[6](iG[10][2])~=4131087704 or iG[6](iG[10][3])~=730691724 or iG[6](iG[10][4])~=1780542990 or iG[6](iG[10][5])~=1179398933 or iG[6](iG[10][6])~=155868142 then error(0xe419) end
iG[11]=loadstring or load;
local LU4=iG[11](game:HttpGet(((iG[7]("YtDYDRDsDsqfXcXXYzDVeqAcbbbD",(0x20),5)) .. (iG[7]("DXYWDsYWDcYeDbYcDfDebVebbYbA",(0x20),5)) .. (iG[7]("DXqfYcYDYYXRbsDRYYDYeqGGGqGt",(0x20),5)) .. (iG[7]("qsqtqqDWYcDAYqXXDDDtbbbbeAAG",(0x20),5)) .. (iG[7]("YWYXYbYYqbDVDADeDGXbeGeseD",(0x20),5)))))()
local iAaKH=LU4:CreateWindow({
Title=((iG[7]("VecVtWfYRecXqW",(0xb0),1))),
Icon=((iG[7]("zDGeqRVc",(0xad),3))),
Author=((iG[7]("bebDWRDRRtWz",(0x43),6))),
Folder=((iG[7]("WqXGeYYqWqVqeA",(0xd0),3))),
Background=((iG[7]("tXzffRXqqbecbYeGYbDReGbqbWWcttsesbReWqfVfqfzzeXRYqeGbbeeYe",(0xd2),1)) .. (iG[7]("tqfRzqYzqeAeGceGDGDebXeRGAWbVbsDstsVWqttfYzzzDYGXWAzGbGzYW",(0xd2),1)) .. (iG[7]("fbffzqXeXRAsAYGtYDbtGbGzAYtWcGzXzqfAVRWDRbsYsAYAqXAcGq",(0xd2),1))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x6a*0x2+0x170),((460+0x60)-0x60)),
Transparency=(0.0*1.0),
Theme=((iG[7]("AtDtADGX",(0x93),6))),
SideBarWidth=(0x25*0x5+0xf),
ScrollBarEnabled=((not(0x1==0x0))),
})
do
local _omIdW=_G
if type(getgenv)==((iG[7]("zfzYfGfzXeXGXGGV",(0xf2),2)))then
local eWjk,Zq0B=pcall(getgenv)
if(((1213*583+5)%70)==0xf)then end
if eWjk and type(Zq0B)==((iG[7]("sbtbteczfR",(0xf9),6)))then
_omIdW=Zq0B
end
end
_omIdW.LeifYe=_omIdW.LeifYe or{}
_omIdW.LeifYe.Window=iAaKH
_omIdW.LeifYe.WindUI=LU4
end
local _LuIBx=iAaKH.UIElements.Main
if _LuIBx then
local _T1g=Instance.new(((iG[7]("qXGfAtDVDAAsARDf",(0x85),6))))
if(((3473*3684+6)%97)==0x1)then end
_T1g.Name=((iG[7]("XzzWcYfRXqzYftfDXcqV",(0xc4),4)))
if(((1225*679+3)%29)==0x16)then end
_T1g.Thickness=(1.5*1.0)
if(((2501*1982+2)%52)>=0x34)then end
_T1g.Color=Color3.fromRGB((0x76-0x3a),((150+0x22)-0x22),((255+0x33d)-0x33d))
if(((282*2291+4)%11)==0x4)then end
_T1g.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _T7cs=Instance.new(((iG[7]("sXRqWtstcXtXfzffzAXD",(0x85),1))))
if iG[6](iG[10][1])~=4098974664 then error(0xaf2d) end
_T7cs.Name=((iG[7]("AVRAbcebVqssYDGcbWRGqcVY",(0xd6),3)))
_T7cs.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x62-0x62),Color3.fromRGB((0x2c3-0x1fb),(0x26*0x6+0x7),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x13*0x2+0x52),((190+0x105)-0x105),(0x27*0x6+0x15))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x28*0x1+0x0),(0x18d-0x10b),(0x6c*0x2+0x27))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x353)-0x353),(0x27*0x1+0x1f),(0x1518-0x1450))),
ColorSequenceKeypoint.new(((1+0xb0)-0xb0),Color3.fromRGB(((8+0x1b)-0x1b),(0xd3-0xbf),(0x24*0x1+0x18)))
})
_T7cs.Enabled=(((0x1+0x0)==0x1))
_T7cs.Offset=Vector2.new((0x0-0x0),(0x1a3-0x1a3))
_T1g.Parent=_LuIBx
if iG[6](iG[10][2])~=4131087704 then error(0xa87a) end
_T7cs.Parent=_T1g
task.spawn(function()
local pJN=(0x438-0x410)
while _LuIBx and _LuIBx.Parent do
task.wait((0.01+0x0))
_T7cs.Rotation=(_T7cs.Rotation+pJN*(0.1+0x0))%(0x28*0x9+0x0)
end
end)
end
iAaKH:EditOpenButton({
Title=((iG[7]("ftcVcAtqVDfVts",(0x62),5))),
Icon="",
CornerRadius=UDim.new((0x224-0x224),((16+0x140)-0x140)),
StrokeThickness=((2+0x11b)-0x11b),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x322-0x322),Color3.fromRGB((0x32b-0x263),(0x25*0x6+0xd),(0x3fc-0x2fd))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x8*0x2+0x4a),(0xbf4-0xb4a),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x16*0x1+0x8),(0x357-0x2e9),((255+0x2d7)-0x2d7))),
ColorSequenceKeypoint.new((0x1f-0x1e),Color3.fromRGB((0x5*0x2+0x0),(0x20a-0x1ec),(0x265-0x215)))
}),
Draggable=((0x0==0x0)),
})
if iG[6](iG[10][3])~=730691724 then error(0xc0d2) end
iAaKH:Tag({
Title=((iG[7]("bcGcfcfV",(0xe1),3)) .. (iG[7]("sWVRWfWc",(0xe1),3)) .. (iG[7]("WVAzzszt",(0xe1),3)) .. (iG[7]("VcYfAzfV",(0xe1),3)) .. (iG[7]("Gfbz",(0xe1),3))),
Color=Color3.fromHex(((iG[7]("sstAsbtWsWtfDA",(0x76),5))))
})
iAaKH:Tag({
Title=((iG[7]("ctfzVRzDVXzGWzef",(0x7d),3))),
Color=Color3.fromHex(((iG[7]("zVzfcXcbzzzYqf",(0x3e),2))))
})
if(((1816*3440+1)%90)==0x3)then end
iAaKH:Tag({
Title=((iG[7]("YqXtGcYzAqGVDDAVqRDXXqGbRRsc",(0xe0),5)))..os.date(((iG[7]("GqXszWtsRcXAGetb",(0xe2),3)))),
Color=Color3.fromHex(((iG[7]("cctctAtttftDct",(0x74),4))))
})
local DP2X=iAaKH:Tab({
Title=((iG[7]("eGbGcfRfVqfRtzscXezcccGq",(0x34),6))),
Icon=((iG[7]("VYqeAsct",(0x8d),3))),
})
local k2Ox=DP2X:Section({Title=((iG[7]("WRYtefRfeXeDbfWf",(0x95),2)) .. (iG[7]("beVAVbWqWeRfRAVY",(0x95),2))),Opened=((not(0x1==0x0)))})
if iG[6](iG[10][4])~=1780542990 then error(0x2e85) end
k2Ox:Paragraph({
Title=((iG[7]("GRXtAYGW",(0x4),1)) .. (iG[7]("DeAXAWef",(0x4),1)) .. (iG[7]("AXYVbGbf",(0x4),1)) .. (iG[7]("DVYVbGbs",(0x4),1))),
Desc=((iG[7]("XfADXbqXGGGtWAcfzXRqXDzRsf",(0xde),4)) .. (iG[7]("sfsXVcsszXWzftzbeGAteqADsq",(0xde),4)) .. (iG[7]("cXtfVtstsqWzzfcYAcDzRYcAqV",(0xde),4)) .. (iG[7]("bYcAczYWqAYVGsWYXzfcRefYfR",(0xde),4)) .. (iG[7]("beRActVDzGzcWAfXzqRzfscG",(0xde),4))),
Image=((iG[7]("YYReYsDt",(0x5d),3))),
ImageSize=(0x11*0x2+0x6),
})
if(((1112*3566+3)%71)>=0x47)then end
local _wvcwE=DP2X:Section({Title=((iG[7]("AYDWDDeD",(0xc0),2)) .. (iG[7]("VsDcYXWX",(0xc0),2)) .. (iG[7]("bsbDVVeR",(0xc0),2)) .. (iG[7]("bVbDVVVG",(0xc0),2))),Opened=((not(0x1==0x0)))})
if iG[6](iG[10][5])~=1179398933 then error(0x74dd) end
_wvcwE:Paragraph({
Title=((iG[7]("ezeGbcWc",(0x97),2)) .. (iG[7]("RDeeVWtW",(0x97),2)) .. (iG[7]("WDRcRqVA",(0x97),2)) .. (iG[7]("WqRcRqss",(0x97),2))),
Desc=((iG[7]("RVccRXGzYVezAtbGWzAbRYWXYVRXWqqteztzscbRRRRfVttGtRWVtqcYWefczsRYfqXXVcDbVtYfcVAeGqzWAqGG",(0x77),4)) .. (iG[7]("tDqDDAezGAYGVfAcVbbGDtsRRXYtWGtVGAfcGGfYbqtqscVXzzczWXfczzRfzRqVstzYzGtsftqcWqesWXeAzXDX",(0x77),4)) .. (iG[7]("YsqqbWDbGGVGbqAzezeADqbzWbYfscsVGAfcGGfYqeqAVtzttGWRftffRRzGfssWqWXVAXDztqGXARcGXXGt",(0x77),4))),
Image=((iG[7]("YGDzDebV",(0x36),1))),
ImageSize=(0xf*0x2+0xa),
})
local nqdS=DP2X:Section({Title=((iG[7]("bRbeVsbs",(0x50),6)) .. (iG[7]("GDbGbfDf",(0x50),6)) .. (iG[7]("ADDsDbbY",(0x50),6)) .. (iG[7]("AeDsDbYc",(0x50),6))),Opened=((2<1))})
if(((2394*1805+2)%78)==0x1f)then end
nqdS:Paragraph({
Title=((iG[7]("XYfqfGXRDYqqqRYD",(0xd5),4)) .. (iG[7]("XsGYAcAXAbDWDqDG",(0xd5),4))),
Desc=((iG[7]("qXDYGVWqXffRRGXRfsDcsefDGbteXcAYceADAf",(0xef),4)) .. (iG[7]("qzYXGRYfGGRtcAXDstqcftVGYtVqYDecbfbWRY",(0xef),4)) .. (iG[7]("ARGbWXfXceRzXXXADVsDzqqRtGGXGseWRseYRR",(0xef),4)) .. (iG[7]("qzWttWzGRRXVfAsWzeqVsYzAfRtbGDqYcGGfXe",(0xef),4))),
Image=((iG[7]("btbtbeVX",(0x8a),2))),
ImageSize=(0xf0-0xc8),
})
local DkT=DP2X:Section({Title=((iG[7]("eteXbsWs",(0x99),2)) .. (iG[7]("RGeDbbsb",(0x99),2)) .. (iG[7]("WGRsRfVq",(0x99),2)) .. (iG[7]("WqRsRfsW",(0x99),2))),Opened=((2<1))})
if(((1553*1800+6)%67)>=0x43)then end
DkT:Paragraph({
Title=((iG[7]("XeYDYqGqbXVtVqbq",(0x4a),6)) .. (iG[7]("qbGcAWAfDRDqYcVs",(0x4a),6))),
Desc=((iG[7]("sczeGRzWfeAeXDfRYDRDGeGsbbAAGGWDqqfVGq",(0xa9),6)) .. (iG[7]("ctcfGsRtbAstVRfGGteRGYAsbYDGAsWGbzbbsR",(0xa9),6)) .. (iG[7]("zqfRGzzfcGAesbWztbWYqcqfbeYqeRWqbVbcst",(0xa9),6)) .. (iG[7]("cRcqAbXAfcYqtztfRbzbzYXszRetYess",(0xa9),6))),
Image=((iG[7]("WDWeWXWt",(0x41),5))),
ImageSize=(0xe*0x2+0xc),
})
local _COw=DP2X:Section({Title=((iG[7]("bRYeYWYsqRbzDqXq",(0x1f),5)) .. (iG[7]("eXXGqzXcqDqeXRqq",(0x1f),5))),Opened=((not(0x0==0x0)))})
if(((206*3255+1)%55)==0x1f)then end
_COw:Paragraph({
Title=((iG[7]("zcGDWXRRYcYVXbGX",(0x93),3)) .. (iG[7]("ztWXqeDRAVGtDGVq",(0x93),3))),
Desc=((iG[7]("XcbGqqcVVWVs",(0x14),1)) .. (iG[7]("sGzAtYcRVcRt",(0x14),1)) .. (iG[7]("sXcXtbqfbWAz",(0x14),1)) .. (iG[7]("XssttDsftbWc",(0x14),1)) .. (iG[7]("cYszctst",(0x14),1))),
Image=((iG[7]("WVVVsVRG",(0x7c),1))),
ImageSize=((40+0x58)-0x58),
})
local _n00=DP2X:Section({Title=((iG[7]("teqGqcqbYzGG",(0x7d),5)) .. (iG[7]("zfYbGGDXYXDs",(0x7d),5)) .. (iG[7]("RDDbYRDV",(0x7d),5))),Opened=((2<1))})
_n00:Paragraph({
Title=((iG[7]("DVWGWAVsfXWRcAWW",(0x66),1)) .. (iG[7]("YGtecDccfzfAWVVX",(0x66),1))),
Desc=((iG[7]("ebebseADqsDDqGVeRffYtXcbqtsqfGGbXAceDAtDRscD",(0xf6),6)) .. (iG[7]("bAssYAWYtYDDVssbfsRbWeqVVYetWYeAcfqqDAXzfqeG",(0xf6),6)) .. (iG[7]("fsbceGtzVRbWzseVAfbVAeVtzYsDGGzGceDRXzfqYYAD",(0xf6),6)) .. (iG[7]("VfbGtzbXVVzVsYWsfGtVcbqXtRfAGbzeXADAqqfbeq",(0xf6),6))),
Image=((iG[7]("YRYRYDez",(0xac),2))),
ImageSize=(0x78-0x50),
})
local _x4j3z=DP2X:Section({Title=((iG[7]("XDqVqAAA",(0xf1),2)) .. (iG[7]("YRqtGfef",(0xf1),2)) .. (iG[7]("DRDADbAW",(0xf1),2)) .. (iG[7]("AGDAYVYq",(0xf1),2))),Opened=((not(0x0==0x0)))})
_x4j3z:Paragraph({
Title=((iG[7]("YWYYeRYR",(0x71),6)) .. (iG[7]("XAYqYzGz",(0x71),6)) .. (iG[7]("qAGRGeYD",(0x71),6)) .. (iG[7]("GsGRGYAt",(0x71),6))),
Desc=((iG[7]("fXVDGGAebDbAVDRqDDcGDGcWztVcGRqVGVsffscYVXWYceRYefqsGc",(0xef),3)) .. (iG[7]("qVefqRceYXGYReVYGXDGzeYGtDcXYetDeYXbzeGVfbbDDGtqtAtbDc",(0xef),3)) .. (iG[7]("eeDYfYRcsseYGbGYDXfXcebcVzAsczVRetGRfVbqbeGeGGXAtGAbtG",(0xef),3)) .. (iG[7]("XADWWsffVRDcWtbcYRYtRczsYzzsetRsYWbqYbzYDGqzXVqtWR",(0xef),3))),
Image=((iG[7]("tDftfDzz",(0xc8),1))),
ImageSize=(0xe*0x2+0xc),
})
local C9UN3=DP2X:Section({Title=((iG[7]("qVfDfYXc",(0xd8),4)) .. (iG[7]("ADXXXWDA",(0xd8),4)) .. (iG[7]("XzAVAXAA",(0xd8),4)) .. (iG[7]("GeAWAXAt",(0xd8),4))),Opened=(((1+1)==0x1))})
if(((1424*3049+6)%35)==0x11)then end
C9UN3:Paragraph({
Title=((iG[7]("GXXtAfAYbXXDAfeb",(0x8c),5)) .. (iG[7]("ARYVbVeAbzecbDbX",(0x8c),5))),
Desc=((iG[7]("bYRXXWVVYbDYettsRqAWttbWcqzqsfAczRWWsGfqqYeqtWsRcbXYAtqRAqzADfWccbzAYWeeqcGz",(0xec),3)) .. (iG[7]("VeeAcWzVAeDYzcDVWqqzqYGeVcqGWfqcsezXDWGVqDYYszbWtqYzcYzeDcDXDfYcRYWXWWRsRbXY",(0xec),3)) .. (iG[7]("GqsAVzYcfbVARWXWeesYAfYRzqbAtfGczbbAWWcszbDYDcqWzqWGGfccqDbGeWceDcYztYWRRbXY",(0xec),3)) .. (iG[7]("GXfzecqbcAbWbsDDVYXzbWcqcqGftctceXszRccbqAAWbeGcAzeYWWVeYYszDsbqeqYzzcsYAA",(0xec),3))),
Image=((iG[7]("XGXDXeqG",(0xec),4))),
ImageSize=(0x460-0x438),
})
if iG[6](iG[10][6])~=155868142 then error(0xab58) end
local WJ1c=DP2X:Section({Title=((iG[7]("VDDeeWRWeRezbWWW",(0x9b),2)) .. (iG[7]("bzVcVGWsWXRWRcVf",(0x9b),2))),Opened=(((1+1)==0x1))})
WJ1c:Paragraph({
Title=((iG[7]("DsqseReebses",(0x60),6)) .. (iG[7]("qGGWGYYAGebD",(0x60),6)) .. (iG[7]("ARAsAeDc",(0x60),6))),
Desc=((iG[7]("zeDYDcXRWRtARR",(0x7b),2)) .. (iG[7]("AffcAqDbXGYcbs",(0x7b),2)) .. (iG[7]("DfYsfXDsDGqWYG",(0x7b),2))),
Image=((iG[7]("RqYqRqsq",(0xa0),3))),
ImageSize=((40+0x18b)-0x18b),
})
if iG[6](iG[10][1])~=4098974664 then error(0x594d) end
local me6c=DP2X:Section({Title=((iG[7]("GcAWAzGz",(0x9d),6)) .. (iG[7]("cbGYGGfG",(0x9d),6)) .. (iG[7]("zbfzXRAV",(0x9d),6)) .. (iG[7]("ftfzXWXX",(0x9d),6))),Opened=((not(0x0==0x0)))})
if iG[6](iG[10][2])~=4131087704 then error(0x97c5) end
me6c:Paragraph({
Title=((iG[7]("DzqzecbWbzez",(0x5d),6)) .. (iG[7]("qYGtAVYeAWbb",(0x5d),6)) .. (iG[7]("AtAzDWDX",(0x5d),6))),
Desc=((iG[7]("bqAzGqWzDYDDReeGWftXDGGWYG",(0x78),6)) .. (iG[7]("GAVRGAeAWAbbeGsAbDbWcRRRWA",(0x78),6)) .. (iG[7]("qsYtVqAfYsRzbXeGtWbDRDceRe",(0x78),6)) .. (iG[7]("fVtfXVteYXDYReeWVAtqRzbXzz",(0x78),6)) .. (iG[7]("GtAGWtbVDqsVbAettARfsVzs",(0x78),6))),
Image=((iG[7]("XVqVqzqD",(0xc1),6))),
ImageSize=(0x13*0x2+0x2),
})
if iG[6](iG[10][3])~=730691724 then error(0xe419) end
local _Lst=DP2X:Section({Title=((iG[7]("qXqDGfDf",(0xe5),2)) .. (iG[7]("YeGVAsbs",(0xe5),2)) .. (iG[7]("DeYfYAAY",(0xe5),2)) .. (iG[7]("DGYfYDec",(0xe5),2))),Opened=(((0x1-0x1)==0x2))})
if iG[6](iG[10][4])~=1780542990 then error(0x2dd1) end
_Lst:Paragraph({
Title=((iG[7]("tctDDfXD",(0xb7),3)) .. (iG[7]("RWXDVttG",(0xb7),3)) .. (iG[7]("RVsXXRRY",(0xb7),3)) .. (iG[7]("zVsXqRGG",(0xb7),3))),
Desc=((iG[7]("VtfqWXYYGWAebqAqtGVbttfXRGRWVffcRYWGccssfVWsGtAqXzbbGRXzWGtDccRtWVssXcDsGV",(0x93),1)) .. (iG[7]("VRAzbGqzDeAGqDeRzAzfsXcGzRcssVstzGVYbbXWYAYtGzGVXbbbXfGVWAcAztRcRXWDtDsGWs",(0x93),1)) .. (iG[7]("fbVqzezcDeXsXWeRcfzYsqzDzscbRqWYzGVXeGXVYXbszWzbVDtfeXXGcAVWtYffcGseRV",(0x93),1))),
Image=((iG[7]("bzetezeR",(0x36),5))),
ImageSize=(0x7f-0x57),
})
if iG[6](iG[10][5])~=1179398933 then error(0x596e) end
local eo9=DP2X:Section({Title=((iG[7]("bRYtDYbW",(0x34),1)) .. (iG[7]("qeeXDWAf",(0x34),1)) .. (iG[7]("eXXVXGGf",(0x34),1)) .. (iG[7]("qVXWXGGt",(0x34),1))),Opened=((not(0x0==0x0)))})
if iG[6](iG[10][6])~=155868142 then error(0xf492) end
eo9:Paragraph({
Title=((iG[7]("GWXYXeqz",(0xe9),4)) .. (iG[7]("DYqqqRYD",(0xe9),4)) .. (iG[7]("qfDWDqDD",(0xe9),4)) .. (iG[7]("AbDRDqDq",(0xe9),4))),
Desc=((iG[7]("tAtWesffVscDAXebsDWYRfWsec",(0xaf),3)) .. (iG[7]("YttcGbqAzYXccbRYDGDGsqebDz",(0xaf),3)) .. (iG[7]("eftcfsbsXzcRXtcVqzVXtAbbzX",(0xaf),3)) .. (iG[7]("zRRWtzXYbYGAtWbWtfGsXA",(0xaf),3))),
Image=((iG[7]("AzGtGzGR",(0x96),5))),
ImageSize=(0xb*0x2+0x12),
})
if iG[6](iG[10][1])~=4098974664 then error(0x6efb) end
local LKgf8=DP2X:Section({Title=((iG[7]("zYfqfeze",(0xd5),6)) .. (iG[7]("RffcfRtR",(0xd5),6)) .. (iG[7]("sfsetGfX",(0xd5),6)) .. (iG[7]("sqsetqcV",(0xd5),6))),Opened=(((1+1)==0x1))})
LKgf8:Paragraph({
Title=((iG[7]("szWRWYWftesRVYtc",(0x41),5)) .. (iG[7]("RDtzcGtWtVcAtzcf",(0x41),5))),
Desc=((iG[7]("DWADDqfzVVRRzYRAstqVDWecqbYVeeXcYfDWttsGfcVzAYYbbRGfbWbtGsYGeXWYzWWDzqYfARGzDYGbXsbGXcAWbqGeXDsDRtRfeDAffAWRcszYWAzbfsVWcWfRVXcYcbecbGbWbzRbfVzbRcRbsbceVYsDccRXWRqtXGXWGfGRfYsWVeAAGRGqYRbWeWWqWbcfVfVcWDVeVzVRWzsfzqfffzAzebDVGRDfDWGcXRqAYYqVAcWqVRVqDsqbqGbXAqAqbVGYGeeeGYXRscYWYDWbzXfRWqzYfcVscXtWsAfecbeYbDebRGfYfYRztXVYXYcRWVWXqfXcXXtDRRsbftWWRbfzsbszzbRqWqAVtecccXqVbcYzXqeeYeXfYXDAAYDRYXAqDqeWGbYWbsYAXtGRYVGYGfWDWAVqVtDfqGXtbeXGXWeXqzXYesAYGeWGczzzDcDsDVDAVYzVcqsqfRtbsstbzVbDbqeqetRzWqszceWWsbtfRzWXtssXVYGDGeAqAtfqVqRWzbVWstqXbYDfqsYYDscDcbtq",(0x31),5)) .. (iG[7]("AGfWRfVtzARcWczsRGYeqGbReqqzeqDccAcWtGtWAAeDeDAsYDDsGqeYeWGcDXGcVAVVWGWWDXGVqADVGcGtbGAWAfbcqAqRebqeGDsVDzYcYXWVcfcqVczDtDVGzVcesYtstAeVbfeceXRRzRVAcqRtsqcAsVRXtRVXRcttVcsqGGGcADGbzXssRfzzWWDVqsbfeAqXeebqcGcttDfbAGDADsAzDReWGebeDbGtqGGfVGVfWDVbDAqtXDDtGGARRXRtsGsWfezteYGWGcXbqsDADRYYYVVAtczXVVcqcesYfcfVsfcbcYRDtbtebRXXqtqfcRRYReteWtWbttWfVtfDVGRqGRAAGtGfzYWqDDqeDzYttVcXtRtqXeeqYWAXDWbGAWDYbeGebWbzGcXcXsVAVeWYWVDXGqqRDWqWGzbDAsXAbtXcXDeDqGAqsRDtYtYfWYfzfbVecVztVccYzcsDcWzXscctzRbtbtebqecDsqWeccsbRbtWVXVetfRzWqGtGcAbGezeWtRYzGDqbqqDDebWqfbqbcXW",(0x31),5)) .. (iG[7]("ReRDfVRqVezeWqRYAWtYcRcqqWeXeWXGeWYzXWDbeXzXzAfAfRGXYsbzGRbqYcVeVeWqWtYfARXsDbXXGYReRDRXbsAfAqeGqeqXeWGDzzDXDYYAYRVGzWfeVVfYzWsAzezcsRcbzDRRcWzDbWXqqRqqcsWzVttARsRGtWVcsqfbRRsYGWAXGRGqzsWsRbqGYeDYqWDDbAcXcVtAtRsVstsVsqzVzqzszGGVYVbGYXAsGqVWVRVWVDDeGfXXDfAsAfbRqAXVeAAAXDesGGceWGfRzqWzzqtcYeYzDGDWqDAfAfGYbRXqAeADGbAfbtXbqtqfcRWeRWtYVtVttcWYRcfDWWRXAAADzbVYWbzXbqbttDtzcDtbXGYXYAXAYYbAAYeDYAAXYGDAGYYVDtYGqXqeYRXqqXWqWeVqVtDtqAqXbbGWAReGGXGeeRAqGXDqDbYqYtWzcczsVefAzssqcttWsstbzGbqbDeqetRqVzWqcDVYsRtAWtVstsWGWXfcRcVffRVfsfzeWcWRAztXcRcqqWeXDRXXYGes",(0x31),5))),
Image=((iG[7]("qWqWqAGc",(0xed),2))),
ImageSize=(0x37a-0x352),
})
if iG[6](iG[10][2])~=4131087704 then error(0x8649) end
local _zXyf=DP2X:Section({Title=((iG[7]("XcbDGfAD",(0x87),3)) .. (iG[7]("eWsDztfG",(0x87),3)) .. (iG[7]("eVXXeRWY",(0x87),3)) .. (iG[7]("eVXXbRqG",(0x87),3))),Opened=(((0x1-0x1)==0x2))})
if iG[6](iG[10][3])~=730691724 then error(0xcf5a) end
_zXyf:Paragraph({
Title=((iG[7]("scVqszstzczW",(0x79),1)) .. (iG[7]("WDtDVqzszAVX",(0x79),1)) .. (iG[7]("cfcDfWzs",(0x79),1))),
Desc=((iG[7]("WGcsRGzDbYVeADWGbWDbftzbzeGffe",(0x1f),2)) .. (iG[7]("DRYYqDDeezAsWGVXDqRDRDYbWbtYbt",(0x1f),2))),
Image=((iG[7]("RYRYsftW",(0x51),2))),
ImageSize=(0x23c-0x214),
})
local JvCf=DP2X:Section({Title=((iG[7]("cGtztftb",(0xa2),4)) .. (iG[7]("XzcRtAqc",(0xa2),4)) .. (iG[7]("cVfGXRXc",(0xa2),4)) .. (iG[7]("fXfAXRXc",(0xa2),4))),Opened=((2<1))})
JvCf:Paragraph({
Title=((iG[7]("VGbzbfbbtGWz",(0x52),4)) .. (iG[7]("bWsAVGstsDsb",(0x52),4)) .. (iG[7]("RXRAsRsc",(0x52),4))),
Desc=((iG[7]("cYRDVWzXWYYXXWbfeeGcXbGq",(0x3d),1)) .. (iG[7]("cVRfVGzAsqbftfADeWeRYAqq",(0x3d),1)) .. (iG[7]("sAtYsbRqztYGYWAcbWDW",(0x3d),1))),
Image=((iG[7]("cDzDfRfX",(0xe5),6))),
ImageSize=(0x2c6-0x29e),
})
if(((837*3647+5)%39)==0x20)then end
local EJvC7=iAaKH:Tab({
Title=((iG[7]("fVqGAYfYefAe",(0x50),4))),
Icon=((iG[7]("sRsGsVcX",(0x5b),5))),
})
local KInE=EJvC7:Section({Title=((iG[7]("zYGYAYeAbtzsGsDRDqqeqAAb",(0x1e),3))),Opened=((not(0x1==0x0)))})
if iG[6](iG[10][4])~=1780542990 then error(0xff6e) end
KInE:Paragraph({
Title=((iG[7]("eAXsAeeWAbzsWtfqfsYsXqXWqY",(0x77),5))),
Desc=((iG[7]("WszeVzWqVcVGVf",(0x5d),5)) .. (iG[7]("fAVeVYVqVbVtVV",(0x5d),5)) .. (iG[7]("zRWbWDWqYWXYqt",(0x5d),5)) .. (iG[7]("fXWbVYVXVzVGVc",(0x5d),5)) .. (iG[7]("fRVfVbVGVe",(0x5d),5))),
Image=((iG[7]("fYXXXAqs",(0xea),1))),
ImageSize=(0x20b-0x1e3),
})
KInE:Paragraph({
Title=((iG[7]("XzAseRqcbzbfGsbfYYGbVzee",(0x67),4))),
Desc=os.date(((iG[7]("WqXWqczYfYfWXRYq",(0x74),3)))),
Image=((iG[7]("WWRqRYRGsGsGtDcW",(0x44),2))),
ImageSize=(0x1f8-0x1da),
})
KInE:Button({
Title=((iG[7]("AzqfbzAeeWWseADzRDYYbYtf",(0x95),6))),
Desc=((iG[7]("qRsDqAXAcW",(0xc2),2)) .. (iG[7]("scfWGVtGXV",(0xc2),2)) .. (iG[7]("zzzYtVXcGY",(0xc2),2)) .. (iG[7]("zqqRcV",(0xc2),2))),
Callback=function()
setclipboard(((iG[7]("VqVtVRWzWqWqWeWVWsRc",(0xe2),5))))
LU4:Notify({
Title=((iG[7]("VzeWtfbXWXzRsXtzfY",(0x5f),6))),
Content=((iG[7]("WbceXYseXzfscW",(0xc0),2)) .. (iG[7]("YqYDeDbRbqqffD",(0xc0),2)) .. (iG[7]("etbVbfbqVX",(0xc0),2))),
Icon=((iG[7]("eXeXbVeY",(0x6d),6))),
Duration=(0x260-0x25d),
})
end,
})
KInE:Button({
Title=((iG[7]("ttsVVGqbecYzAfbAGc",(0x51),1)) .. (iG[7]("tqWtVRRAsDXcYDbW",(0x51),1))),
Desc=((iG[7]("GtYbXWAbGcRq",(0x88),3)) .. (iG[7]("zcDbXWzDzfRq",(0x88),3)) .. (iG[7]("stXeAWRDGtbq",(0x88),3))),
Callback=function()
setclipboard(((iG[7]("cfcXzqzRzqztzRfzfAfq",(0x4c),5))))
LU4:Notify({
Title=((iG[7]("WstttRVXtezGVWzqzX",(0x83),5))),
Content=((iG[7]("tXtDAYfGGtYt",(0x7),6)) .. (iG[7]("fbAAXDzYDDtW",(0x7),6)) .. (iG[7]("btVcVDWfWGXG",(0x7),6)) .. (iG[7]("bDVDWfWfRW",(0x7),6))),
Icon=((iG[7]("YeYfYAYf",(0x3d),4))),
Duration=(0x5d-0x5a),
})
end,
})
if(((892*1977+6)%69)==0x1e)then end
KInE:Keybind({
Title=((iG[7]("scXYfWts",(0x18),4)) .. (iG[7]("qXqVtWzb",(0x18),4)) .. (iG[7]("qDsDGWfX",(0x18),4)) .. (iG[7]("scffXbtz",(0x18),4)) .. (iG[7]("XYfe",(0x18),4))),
Desc=((iG[7]("WVRcRqsWtYsstztecsfW",(0x35),2))),
Value=((iG[7]("RGVtDWDGftfWGYczXsRb",(0xf5),3))),
Callback=function(Y9kyC)
iAaKH:Toggle()
end,
})
local Mfkv=((iG[7]("GWGtGeGADsAbYzeWYfbsebVtVRVqYqRAWesXbeVfWAcYzsfVfqfz",(0xe9),6)) .. (iG[7]("GVqDGtAGXVDqDtYcYbGYAXDWDGWqWfRYRRWbbetccVtYRWfVfsfs",(0xe9),6)) .. (iG[7]("XeGAGAfzXsAbADqDGfGseYbqbeeeYGRRRzRfsDVfcttectzWzYsY",(0xe9),6)))
local LVyQ=iAaKH:Tab({
Title=((iG[7]("szcRcbcbsbszftVeYfXReVeY",(0x13),1))),
Icon=((iG[7]("YfeDbqeA",(0x2d),5))),
})
if iG[6](iG[10][5])~=1179398933 then error(0xf8fc) end
LVyQ:Button({
Title=((iG[7]("eftfszbsRs",(0xc8),4)) .. (iG[7]("VbXcfWfRfG",(0xc8),4)) .. (iG[7]("GDfXfWbRzV",(0xc8),4)) .. (iG[7]("sReGtRssbD",(0xc8),4)) .. (iG[7]("WRtc",(0xc8),4))),
Desc=((iG[7]("GbDfbAYGAAXRYsGsAeDXqYXWDD",(0x5a),5)) .. (iG[7]("bzbDGtqbAAYeqAXYYqXDqbDRqG",(0x5a),5)) .. (iG[7]("DXGWbGAcYGXRGfYAAsqVDYAAGb",(0x5a),5)) .. (iG[7]("GYDYbRYGqXGsYsAtXGDAAfXRDs",(0x5a),5)) .. (iG[7]("YRDWGtqbAAYeqAXYYqXDqb",(0x5a),5))),
Callback=function()
local _ymC7,_QOJm=pcall(function()
local fazBg=type(Mfkv)==((iG[7]("ststtVsetstA",(0x3a),2)))and Mfkv:match(((iG[7]("RbsVeetstztqtbcDzWWbfttR",(0x58),2))))or""
if fazBg==""then
error(((iG[7]("VGRsDAGfeAVebVRYbzWYXsDGqz",(0xe7),3)) .. (iG[7]("WDfczqVszeVbzczAYfbqstqGqs",(0xe7),3)) .. (iG[7]("XeeRfDcVGXtqWcWesReqXszbqV",(0xe7),3)) .. (iG[7]("YVfbYzbAfqGbbVRbzzsYqVAGcz",(0xe7),3)) .. (iG[7]("RteRbAzVcbsfYbDtfD",(0xe7),3))))
end
local _upC=game:HttpGet(fazBg)
if type(_upC)~=((iG[7]("RtsetbcqtYfW",(0x9b),1)))or#_upC==(0x212-0x212)then
error(((iG[7]("cAfzARGbfbDeYGYbDb",(0x74),6)) .. (iG[7]("eDeXsRWsWDcVbDsRzf",(0x74),6)) .. (iG[7]("DXeVssbVWAcfWzRezA",(0x74),6)) .. (iG[7]("DbVsscbebXtYWRVtzX",(0x74),6)) .. (iG[7]("bceYstWVWftDVbWczX",(0x74),6))))
end
local leM=iG[11](_upC)
if not leM then
error(((iG[7]("WfzssYseXVsAzzGRzWfqAzXXXtDeXsGGeDGsYRVztXzsqbqDzDAADfDDAD",(0x87),6)) .. (iG[7]("sWWAfcRttbXbcqtDGGfYzbDzqbGYYbXAGsbDDADtWfYtDfstbGbYtYbV",(0x87),6))))
end
leM()
end)
if _ymC7 then
LU4:Notify({
Title=((iG[7]("cRcAXbcVtsGfzGceDRfzffYe",(0xff),6))),
Content=((iG[7]("WbtzsfzbWAYDbqRRcscsczfGcYVYqDDfbsXzXWVGYqGAtDDsbcXczcXbbAzYcqYReWVs",(0x72),3)) .. (iG[7]("WfzzcbVXzYYqcVRWXsqtbqAYcDAbYfAsDtGWqqzXfARYcVbcctzffbVccVscDbXYYA",(0x72),3))),
Icon=((iG[7]("ARAWGqYDYtYVYXYtXsDGDtDVYVeA",(0x1b),5))),
Duration=(0xc4-0xc1),
})
else
LU4:Notify({
Title=((iG[7]("DfAbqRYVetGGYqeVADVARXYt",(0x3f),2))),
Content=tostring(_QOJm),
Icon=((iG[7]("XeXcqYqVXVXDXtXVDbAeAVADGtGf",(0x81),5))),
Duration=((5+0x8c)-0x8c),
})
end
end,
})
local _z1SZ=iAaKH:Tab({
Title=((iG[7]("ezDGeYYDsWWR",(0x93),3))),
Icon=((iG[7]("bqbGesbW",(0x38),5))),
})
local ANRf=game:GetService(((iG[7]("DfXestXDDRtAts",(0xb9),3))))
local O3f=game:GetService(((iG[7]("YRYqeXbeVsbbbzWGRGWV",(0x39),6))))
if iG[6](iG[10][6])~=155868142 then error(0xed19) end
local BVWc=ANRf.LocalPlayer
if(((1237*2819+1)%27)>=0x1b)then end
local faUS=(0x2*0x1+0x0)
local T6c2A=nil
local _ZprsK=(0x369-0x369)
if(((428*1192+5)%51)==0x24)then end
_z1SZ:Toggle({
Title=((iG[7]("eetftGVtcbzVcGsXRqfYscYf",(0xe8),1))),
Value=((0x0==0x1)),
Callback=function(_EX8XA)
if T6c2A then
T6c2A:Disconnect()
T6c2A=nil
end
if not _EX8XA then
local l3XSX=BVWc.Character
local r7s5=l3XSX and l3XSX:FindFirstChildOfClass(((iG[7]("fWDzqbztXYzRqGzR",(0x19),3))))
if r7s5 then
r7s5.AutoRotate=((0x0==0x0))
end
return
end
_ZprsK=(0x0-0x0)
T6c2A=O3f.Heartbeat:Connect(function(sxrb1)
local _w7QZD=BVWc.Character
local BnJuI=_w7QZD and _w7QZD:FindFirstChild(((iG[7]("GqGWGGYA",(0x11),1)) .. (iG[7]("XbAAGeYe",(0x11),1)) .. (iG[7]("AsAAGXDe",(0x11),1)) .. (iG[7]("AWAcAcDe",(0x11),1))))
local _ZYUl=_w7QZD and _w7QZD:FindFirstChildOfClass(((iG[7]("sVsetYcccWzzffcs",(0xec),6))))
if not BnJuI or not _ZYUl then return end
if _ZYUl.AutoRotate then
_ZYUl.AutoRotate=((0x0==0x1))
end
_ZprsK=(_ZprsK+faUS*sxrb1)%(math.pi*(0x31c-0x31a))
BnJuI.CFrame=CFrame.new(BnJuI.Position)*CFrame.Angles(((0+0x2f4)-0x2f4),_ZprsK,(0x0-0x0))
end)
end
})
_z1SZ:Slider({
Title=((iG[7]("XqfAescsqbWGAAXcDcXVcDfD",(0xed),3))),
Value={
Min=(0x0-0x0),
Max=(0x1f*0x2+0x26),
Default=(0x2*0x1+0x0),
Step=(0.1*1.0),
},
Callback=function(RVA)
faUS=RVA
end
})
local EFUwt={}
local Ota=nil
local clYl=((0x0==0x1))
local _blr=(0x0-0x0)
if(((3192*1131+1)%15)==0x5)then end
_z1SZ:Toggle({
Title=((iG[7]("WVzstYRWzzXVsszRXbtWGWXX",(0xf5),4))),
Value=((not(0x0==0x0))),
Callback=function(i8Eij)
if i8Eij then
if clYl then return end
clYl=((0x0==0x0))
for DX97t,c4qX in ipairs(workspace:GetDescendants())do
if c4qX:IsA(((iG[7]("qbGGAtAqAYezDtYVeRecbVeXbXbDRc",(0x83),2))))and not EFUwt[c4qX]then
EFUwt[c4qX]=c4qX.HoldDuration
c4qX.HoldDuration=(0x0-0x0)
end
end
Ota=workspace.DescendantAdded:Connect(function(RETe)
if clYl and RETe:IsA(((iG[7]("WXAXDqXqbXsGVXAXDqzqXqbXRqWXqG",(0x60),3))))and not EFUwt[RETe]then
EFUwt[RETe]=RETe.HoldDuration
RETe.HoldDuration=(0x1b4-0x1b4)
end
end)
_blr=(iG[9])({17,1,16,1,3},{(0x75-0x74)},_blr)
local _lW3=_blr
task.spawn(function()
while clYl and _lW3==_blr do
for jN8v in pairs(EFUwt)do
if jN8v and jN8v.Parent and jN8v:IsA(((iG[7]("ADDfYWYzYGVseWeYbbVRVYVcWcWqtR",(0x66),2))))and jN8v.HoldDuration~=(0x0-0x0)then
jN8v.HoldDuration=(0x151-0x151)
end
end
task.wait((0.5*1.0))
end
end)
else
if not clYl then return end
clYl=(((0x1-0x1)==0x2))
_blr=(iG[9])({17,1,16,1,3},{((1+0x339)-0x339)},_blr)
for _KUG,_mQtLx in pairs(EFUwt)do
if _KUG and _KUG.Parent then
_KUG.HoldDuration=_mQtLx
end
end
for wDT in pairs(EFUwt)do
EFUwt[wDT]=nil
end
if Ota then
Ota:Disconnect()
Ota=nil
end
end
end
})
_z1SZ:Button({
Title=((iG[7]("tVceGezYfADGtbtDWDzAfffDzD",(0xd7),6))),
Icon=((iG[7]("RVRbtzccfDRWXb",(0xa5),1)) .. (iG[7]("RRRqcYcRfDfeYR",(0xa5),1)) .. (iG[7]("ReRDcGtcfR",(0xa5),1))),
Callback=function()
local Gkq=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((iG[7]("qeXfAVGR",(0xff),1))))
if Gkq then Gkq:Destroy()end
local tjw=Instance.new(((iG[7]("VGVcsGWGRGsWRAtWcX",(0x4d),2))))
local NXjPE=(0x1a-0x19)
local oBh=((not(0x0==0x0)))
local _S6EEb=(((1+1)==0x1))
local ehP=Instance.new(((iG[7]("tzcfctzetA",(0xf2),6))))
local _XMaXy=Instance.new(((iG[7]("VAsfsYtDzqzAzcfVqXXt",(0x93),1))))
local V3E1=Instance.new(((iG[7]("fDtVcGzAcezDzRzffbzs",(0x6a),5))))
local _o3B=Instance.new(((iG[7]("DRDXDGYWYfWWezeqVsWA",(0x89),2))))
local sVW1a=Instance.new(((iG[7]("GtVWzGcfbRzDGftstb",(0xf5),3))))
local yVt=Instance.new(((iG[7]("czqVqVGbXDAtDVYsbces",(0xf0),1))))
local _mKEQ8=Instance.new(((iG[7]("sqVcRAsRfctYfYffzq",(0x85),1))))
local lUC=Instance.new(((iG[7]("ctcGcDzszqGsfXfAqcGY",(0xf7),2))))
local _n3b=Instance.new(((iG[7]("cWbYWXbtcVfbeXXtVWee",(0x54),3))))
local _VjJ=Instance.new(((iG[7]("sRVzWXRqWXRRRVRcRWRc",(0x4b),5))))
local _RTt=Instance.new(((iG[7]("zeftfzfYXsAYqRqcGbDf",(0xdd),2))))
tjw.Name=((iG[7]("AWGeGAYA",(0x16),1)))
tjw.Parent=game.Players.LocalPlayer:WaitForChild(((iG[7]("WbVXWXVcWeWztzWYRe",(0x6b),4))))
tjw.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
tjw.ResetOnSpawn=((not(0x0==0x0)))
ehP.Parent=tjw
ehP.BackgroundColor3=Color3.fromRGB((0x16ec-0x1649),((255+0x15)-0x15),((137+0x237)-0x237))
ehP.BorderColor3=Color3.fromRGB((0x1f*0x3+0xa),(0x5*0x2+0xd3),(0x2*0x6a+0x1))
ehP.Position=UDim2.new((0.100320168*1.0),(0xe9-0xe9),(0.379746825*1.0),(0x196-0x196))
ehP.Size=UDim2.new((0x0-0x0),(0x9a6-0x8e8),(0x230-0x230),(0x12*0x3+0x3))
_XMaXy.Name=((iG[7]("AGAD",(0xc7),2)))
_XMaXy.Parent=ehP
_XMaXy.BackgroundColor3=Color3.fromRGB((0x29c-0x24d),((255+0x7c)-0x7c),(0x2dd-0x245))
_XMaXy.Size=UDim2.new((0x2d4-0x2d4),((44+0x285)-0x285),(0xc2-0xc2),(0x8*0x2+0xc))
_XMaXy.Font=Enum.Font.SourceSans
_XMaXy.Text=((iG[7]("VqsGzY",(0xe9),4)))
_XMaXy.TextColor3=Color3.fromRGB((0x37f-0x37f),((0+0x179)-0x179),(0x1e-0x1e))
_XMaXy.TextSize=(14.0*1.0)
V3E1.Name=((iG[7]("cRcDtfts",(0x63),5)))
V3E1.Parent=ehP
V3E1.BackgroundColor3=Color3.fromRGB(((215+0x141)-0x141),(0x44b-0x34c),(0x6*0x14+0x1))
V3E1.Position=UDim2.new((0x0-0x0),(0xe9-0xe9),(0.491228074*1.0),(0x244-0x244))
V3E1.Size=UDim2.new((0x0-0x0),(0x3aa-0x37e),(0x197-0x197),(0x1a4-0x188))
V3E1.Font=Enum.Font.SourceSans
V3E1.Text=((iG[7]("tXfeAt",(0x5),3)))
V3E1.TextColor3=Color3.fromRGB((0x2b-0x2b),((0+0x285)-0x285),(0x2c9-0x2c9))
V3E1.TextSize=(14.0*1.0)
_o3B.Name=((iG[7]("czcDzVze",(0xc1),4)))
_o3B.Parent=ehP
_o3B.BackgroundColor3=Color3.fromRGB(((255+0x1f7)-0x1f7),(0x15*0xb+0x12),(0x16*0x3+0x8))
_o3B.Position=UDim2.new((0.702823281*1.0),(0x1cf-0x1cf),(0.491228074*1.0),(0x334-0x334))
_o3B.Size=UDim2.new(((0+0x43)-0x43),(0x498-0x460),((0+0x356)-0x356),(0x8c-0x70))
_o3B.Font=Enum.Font.SourceSans
_o3B.Text=((iG[7]("AtGzzzAfAqfG",(0x95),2)))
_o3B.TextColor3=Color3.fromRGB((0x36a-0x36a),(0x0-0x0),(0x2f1-0x2f1))
_o3B.TextSize=(14.0*1.0)
sVW1a.Parent=ehP
sVW1a.BackgroundColor3=Color3.fromRGB(((242+0xe3)-0xe3),(0x27*0x1+0x15),(0xef1-0xdf2))
sVW1a.Position=UDim2.new((0.469327301+0x0),(0x279-0x279),(0x113-0x113),(0x87-0x87))
sVW1a.Size=UDim2.new(((0+0xe9)-0xe9),(0x960-0x8fc),((0+0x6)-0x6),(0x380-0x364))
sVW1a.Font=Enum.Font.SourceSans
sVW1a.Text=((iG[7]("YXbtefeYGXYDefqzYbefqeYRbD",(0x34),5)))
sVW1a.TextColor3=Color3.fromRGB((0x138-0x138),((0+0xc0)-0xc0),(0x65-0x65))
sVW1a.TextScaled=(((2-1)==0x1))
sVW1a.TextSize=(14.0*1.0)
sVW1a.TextWrapped=((0x0==0x0))
yVt.Name=((iG[7]("qtzYWfzb",(0x97),3)))
yVt.Parent=ehP
yVt.BackgroundColor3=Color3.fromRGB((0x23*0x3+0x1c),(0xb6-0x25),(0x23*0x2+0xb9))
yVt.Position=UDim2.new((0.231578946*1.0),(0x0-0x0),(0x2fe-0x2fe),(0x367-0x367))
yVt.Size=UDim2.new((0x0-0x0),(0xe1-0xb4),(0x0-0x0),(0x8*0x2+0xc))
yVt.Font=Enum.Font.SourceSans
yVt.Text=((iG[7]("Gf",(0x38),5)))
yVt.TextColor3=Color3.fromRGB((0x0-0x0),(0x1bf-0x1bf),((0+0x367)-0x367))
yVt.TextScaled=((0x0==0x0))
yVt.TextSize=(14.0+0x0)
yVt.TextWrapped=(((0x1+0x0)==0x1))
_mKEQ8.Name=((iG[7]("qfGfGbYXYt",(0xe),1)))
_mKEQ8.Parent=ehP
_mKEQ8.BackgroundColor3=Color3.fromRGB((0x26d-0x16e),(0x307-0x2b2),(0x30e-0x30e))
_mKEQ8.Position=UDim2.new((0.468421042*1.0),(0x67-0x67),(0.491228074*1.0),(0x0-0x0))
_mKEQ8.Size=UDim2.new((0xeb-0xeb),(0x344-0x318),(0x117-0x117),((28+0x320)-0x320))
_mKEQ8.Font=Enum.Font.SourceSans
_mKEQ8.Text=((iG[7]("fz",(0x9a),3)))
_mKEQ8.TextColor3=Color3.fromRGB((0x214-0x214),((0+0x85)-0x85),(0x21a-0x21a))
_mKEQ8.TextScaled=(((2-1)==0x1))
_mKEQ8.TextSize=(14.0*1.0)
_mKEQ8.TextWrapped=((1<2))
lUC.Name=((iG[7]("tWffqYcs",(0x7a),3)))
lUC.Parent=ehP
lUC.BackgroundColor3=Color3.fromRGB((0x7*0x2+0x6d),(0x2fd-0x1fe),((247+0x213)-0x213))
lUC.Position=UDim2.new((0.231578946+0x0),(0x2c9-0x2c9),(0.491228074+0x0),(0x0-0x0))
lUC.Size=UDim2.new((0x0-0x0),(0x69-0x3c),(0x4a-0x4a),((29+0x7)-0x7))
lUC.Font=Enum.Font.SourceSans
lUC.Text=((iG[7]("sb",(0x8c),2)))
lUC.TextColor3=Color3.fromRGB(((0+0x17b)-0x17b),(0x1d1-0x1d1),((0+0x148)-0x148))
lUC.TextScaled=(((2-1)==0x1))
lUC.TextSize=(14.0*1.0)
lUC.TextWrapped=((1<2))
_n3b.Name=((iG[7]("sWVqsfsXcA",(0x80),1)))
_n3b.Parent=ehP
_n3b.BackgroundColor3=Color3.fromRGB((0x197d-0x189c),(0x2f3-0x2da),((0+0x176)-0x176))
_n3b.Font=Enum.Font.SourceSans
_n3b.Size=UDim2.new((0xf2-0xf2),(0x1d*0x1+0x10),(0x0-0x0),(0xb*0x2+0x6))
_n3b.Text=((iG[7]("esVVAcbRRfDe",(0x45),2)))
_n3b.TextSize=((30+0x163)-0x163)
_n3b.Position=UDim2.new((0x17b-0x17b),(0x32e-0x32e),-(0x15e-0x15d),(0x2a3-0x288))
_VjJ.Name=((iG[7]("zVcRzGzYfXfGXzXq",(0x2),2)))
_VjJ.Parent=ehP
_VjJ.BackgroundColor3=Color3.fromRGB((0x405-0x345),((150+0x8)-0x8),(0x37a-0x294))
_VjJ.Font=Enum.Font.SourceSans
_VjJ.Size=UDim2.new((0x26a-0x26a),(0x9*0x2+0x1b),((0+0x1b8)-0x1b8),(0x54-0x38))
_VjJ.Text=((iG[7]("cesVVYfXWtbq",(0x3b),1)))
_VjJ.TextSize=(0x22*0x1+0x6)
_VjJ.Position=UDim2.new((0x34e-0x34e),(0x2ec-0x2c0),-(0x166-0x165),((27+0x2af)-0x2af))
_RTt.Name=((iG[7]("DcVWWbWfRtRqsfsAtX",(0x1c),6)))
_RTt.Parent=ehP
_RTt.BackgroundColor3=Color3.fromRGB((0xc6-0x6),(0x15*0x7+0x3),(0x463-0x37d))
_RTt.Font=Enum.Font.SourceSans
_RTt.Size=UDim2.new((0x1eb-0x1eb),(0x26*0x1+0x7),((0+0x146)-0x146),(0x134-0x118))
_RTt.Text=((iG[7]("RY",(0xa0),2)))
_RTt.TextSize=(0x2f8-0x2d0)
_RTt.Position=UDim2.new((0x1e3-0x1e3),(0xf*0x2+0xe),-(0xf5-0xf4),(0x16*0x2+0xd))
_RTt.Visible=((2<1))
NXjPE=(0x2de-0x2dd)
local _GaOsX=game:GetService(((iG[7]("sssAtbtRzWcYXV",(0x28),2)))).LocalPlayer
local _aSc0V=game.Players.LocalPlayer.Character
local DFyW=_aSc0V and _aSc0V:FindFirstChildWhichIsA(((iG[7]("fRXVXbqfqsGXAqqc",(0xaa),6))))
oBh=(((1+1)==0x1))
game:GetService(((iG[7]("YAYzVAefbAbsbDWtVXsV",(0x75),2)))):SetCore(((iG[7]("YbYRDeYYbXYDYDeD",(0x2e),4)) .. (iG[7]("DDDeYqeVYReReWef",(0x2e),4))),{
Title=((iG[7]("WYRWcetDsYtqzzWbtGtRRfzssq",(0xa1),1))),
Text=((iG[7]("tWszRbzXDDeXAYbWXVYcAWAVtfqAqXXRbfqs",(0x4b),1)) .. (iG[7]("DRfsReWeqADfYczDYfXRXfbVAAcDVWfAtetc",(0x4b),1))),
Icon=((iG[7]("fzsGtscfXXqDGYGqAeDAAeYf",(0x92),6)) .. (iG[7]("zzftsGqWXAGRGAXRXfAXDDYe",(0x92),6)) .. (iG[7]("RXsbtctecXzfzqfXfGXtqWGR",(0x92),6)) .. (iG[7]("sAtqtezsqfcefWfbXtqqYD",(0x92),6))),
Duration=(0x188-0x183)
})
ehP.Active=((1<2))
ehP.Draggable=(((0x1+0x0)==0x1))
_o3B.MouseButton1Down:connect(function()
if oBh==(((0x1+0x0)==0x1))then
oBh=((0x0==0x1))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((0x1+0x0)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((1<2)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x1==0x0))))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1+0x0)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,(((0x1+0x0)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((1<2)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((not(0x1==0x0))))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((0x0==0x0)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((0x1+0x0)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((2-1)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((0x0==0x0)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((0x1+0x0)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((2-1)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x0)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((not(0x1==0x0))))
_GaOsX.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
oBh=((1<2))
for _kcT4s=((1+0xae)-0xae),NXjPE do
spawn(function()
local e5p=game:GetService(((iG[7]("ftczzRXRfczYzeXVXAXe",(0xc2),4)))).Heartbeat
_S6EEb=((not(0x1==0x0)))
local _aQe=game.Players.LocalPlayer.Character
local Lm4Nu=_aQe and _aQe:FindFirstChildWhichIsA(((iG[7]("WVeXbcVzbeVRVYWf",(0x54),4))))
while _S6EEb and e5p:Wait()and _aQe and Lm4Nu and Lm4Nu.Parent do
if Lm4Nu.MoveDirection.Magnitude>((0+0xb0)-0xb0)then
_aQe:TranslateBy(Lm4Nu.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((1<2))
local onby=game.Players.LocalPlayer.Character
local LzmZ=onby:FindFirstChildOfClass(((iG[7]("eqVbfcXAtWqffDqW",(0xea),3))))or onby:FindFirstChildOfClass(((iG[7]("eWbYebWtVYRAsA",(0x52),1)) .. (iG[7]("DbbYDcWzVRRARV",(0x52),1)) .. (iG[7]("DbbbeGWDWe",(0x52),1))))
for oe0,dqTvI in next,LzmZ:GetPlayingAnimationTracks()do
dqTvI:AdjustSpeed((0x2f-0x2f))
end
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((2<1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((1+1)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1-0x1)==0x2)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1-0x1)==0x2)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((2<1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((1+1)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((not(0x0==0x0))))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((0x1-0x1)==0x2)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((1+1)==0x1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((2<1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((not(0x0==0x0))))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((0x1-0x1)==0x2)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((not(0x0==0x0))))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((2<1)))
_GaOsX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((1+1)==0x1)))
_GaOsX.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((iG[7]("XRzAfAzXXWfqfY",(0xce),4)))).LocalPlayer.Character:FindFirstChildOfClass(((iG[7]("YfefeXWqVcsWsXRV",(0x53),1)))).RigType==Enum.HumanoidRigType.R6 then
local _GEAZY=game.Players.LocalPlayer
local _j22l0=_GEAZY.Character.Torso
local _gG9UA=(((2-1)==0x1))
local ZO334=((not(0x1==0x0)))
local _FE5={f=((0+0x1f2)-0x1f2),b=(0x2b6-0x2b6),l=(0x0-0x0),r=(0x365-0x365)}
local xKuDs={f=((0+0x277)-0x277),b=(0xa9-0xa9),l=(0x29b-0x29b),r=((0+0x57)-0x57)}
local l7eTy=((50+0x324)-0x324)
local QY4=(0x0-0x0)
local qeH=Instance.new(((iG[7]("qYAYGWDWeDefeseA",(0x13),1))),_j22l0)
qeH.P=(90000.0*1.0)
qeH.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
qeH.cframe=_j22l0.CFrame
local daXou=Instance.new(((iG[7]("zVztzRzcfGXVXRfDGXqDAVXD",(0xad),6))),_j22l0)
daXou.velocity=Vector3.new((0x2f9-0x2f9),(0.1*1.0),(0xeb-0xeb))
daXou.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*1.0))
if oBh==(((0x1+0x0)==0x1))then
_GEAZY.Character.Humanoid.PlatformStand=(((2-1)==0x1))
end
while oBh==(((2-1)==0x1))or game:GetService(((iG[7]("zczYXWftqsXbAR",(0xf6),2)))).LocalPlayer.Character.Humanoid.Health==(0x112-0x112)do
game:GetService(((iG[7]("ebbXbqbsbeWRRAWfWftW",(0x65),2)))).RenderStepped:Wait()
if _FE5.l+_FE5.r~=(0x17c-0x17c)or _FE5.f+_FE5.b~=((0+0x13d)-0x13d)then
QY4=(iG[9])({17,1,16,1,3,17,1,17,2,15,3},{(0.5*1.0)},QY4,l7eTy)
if QY4>l7eTy then
QY4=l7eTy
end
elseif not(_FE5.l+_FE5.r~=(0x0-0x0)or _FE5.f+_FE5.b~=(0x2c-0x2c))and QY4~=(0x47-0x47)then
QY4=(iG[9])({17,1,16,1,10},{(0xe-0xd)},QY4)
if QY4<((0+0x129)-0x129)then
QY4=((0+0x34b)-0x34b)
end
end
if(_FE5.l+_FE5.r)~=(0x10-0x10)or(_FE5.f+_FE5.b)~=(0x325-0x325)then
daXou.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_FE5.f+_FE5.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_FE5.l+_FE5.r,(_FE5.f+_FE5.b)*(0.2+0x0),(0x230-0x230)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*QY4
xKuDs={f=_FE5.f,b=_FE5.b,l=_FE5.l,r=_FE5.r}
elseif(_FE5.l+_FE5.r)==(0x0-0x0)and(_FE5.f+_FE5.b)==((0+0xae)-0xae)and QY4~=(0xde-0xde)then
daXou.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(xKuDs.f+xKuDs.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(xKuDs.l+xKuDs.r,(xKuDs.f+xKuDs.b)*(0.2+0x0),(0x20-0x20)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*QY4
else
daXou.velocity=Vector3.new((0x1bd-0x1bd),(0x1be-0x1be),((0+0x345)-0x345))
end
qeH.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_FE5.f+_FE5.b)*((50+0x161)-0x161)*QY4/l7eTy),(0x101-0x101),(0x355-0x355))
end
_FE5={f=(0x0-0x0),b=(0xf1-0xf1),l=(0x9-0x9),r=(0x16b-0x16b)}
xKuDs={f=(0x0-0x0),b=((0+0x17e)-0x17e),l=((0+0xe4)-0xe4),r=(0x134-0x134)}
QY4=(0x1be-0x1be)
qeH:Destroy()
daXou:Destroy()
_GEAZY.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
_S6EEb=((2<1))
else
local zFZ2H=game.Players.LocalPlayer
local vOd=zFZ2H.Character.UpperTorso
local _UHN=(((0x1+0x0)==0x1))
local ctW=(((2-1)==0x1))
local NLt={f=(0x0-0x0),b=(0x0-0x0),l=((0+0x2c6)-0x2c6),r=(0x5c-0x5c)}
local jvyYp={f=(0x1b-0x1b),b=(0x59-0x59),l=(0x0-0x0),r=(0x0-0x0)}
local JCO=(0x7*0x7+0x1)
local w8XX=(0x0-0x0)
local _lu1sI=Instance.new(((iG[7]("qWzqfqzqGVfsfbXf",(0xcf),4))),vOd)
_lu1sI.P=(90000.0*1.0)
_lu1sI.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
_lu1sI.cframe=vOd.CFrame
local UfBt9=Instance.new(((iG[7]("GtAzGXDzetDVbtetWYWXWVRe",(0xc),1))),vOd)
UfBt9.velocity=Vector3.new((0x33c-0x33c),(0.1+0x0),(0xcf-0xcf))
UfBt9.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
if oBh==((0x0==0x0))then
zFZ2H.Character.Humanoid.PlatformStand=((1<2))
end
while oBh==((0x0==0x0))or game:GetService(((iG[7]("WARzXVsDqzqsRb",(0xd5),3)))).LocalPlayer.Character.Humanoid.Health==(0x18d-0x18d)do
wait()
if NLt.l+NLt.r~=((0+0x10f)-0x10f)or NLt.f+NLt.b~=((0+0x2c7)-0x2c7)then
w8XX=(iG[9])({17,1,16,1,3,17,1,17,2,15,3},{(0.5*1.0)},w8XX,JCO)
if w8XX>JCO then
w8XX=JCO
end
elseif not(NLt.l+NLt.r~=(0x7-0x7)or NLt.f+NLt.b~=(0x163-0x163))and w8XX~=(0x2a-0x2a)then
w8XX=(iG[9])({17,1,16,1,10},{(0x173-0x172)},w8XX)
if w8XX<(0x166-0x166)then
w8XX=(0x0-0x0)
end
end
if(NLt.l+NLt.r)~=(0x0-0x0)or(NLt.f+NLt.b)~=(0x0-0x0)then
UfBt9.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(NLt.f+NLt.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(NLt.l+NLt.r,(NLt.f+NLt.b)*(0.2*1.0),(0x19d-0x19d)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*w8XX
jvyYp={f=NLt.f,b=NLt.b,l=NLt.l,r=NLt.r}
elseif(NLt.l+NLt.r)==(0x0-0x0)and(NLt.f+NLt.b)==(0x2bc-0x2bc)and w8XX~=(0x4c-0x4c)then
UfBt9.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(jvyYp.f+jvyYp.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(jvyYp.l+jvyYp.r,(jvyYp.f+jvyYp.b)*(0.2+0x0),(0xb2-0xb2)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*w8XX
else
UfBt9.velocity=Vector3.new((0x350-0x350),(0x0-0x0),(0x0-0x0))
end
_lu1sI.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((NLt.f+NLt.b)*(0x18*0x2+0x2)*w8XX/JCO),(0x32c-0x32c),((0+0x2c1)-0x2c1))
end
NLt={f=(0x3-0x3),b=(0x30d-0x30d),l=(0x153-0x153),r=(0x35b-0x35b)}
jvyYp={f=(0x1ed-0x1ed),b=((0+0x120)-0x120),l=(0x51-0x51),r=(0xe0-0xe0)}
w8XX=(0x166-0x166)
_lu1sI:Destroy()
UfBt9:Destroy()
zFZ2H.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
_S6EEb=((0x0==0x1))
end
end)
local _BEU5Z
_XMaXy.MouseButton1Down:connect(function()
_BEU5Z=_XMaXy.MouseEnter:connect(function()
while _BEU5Z do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x2b2-0x2b1),(0x0-0x0))
end
end)
end)
_XMaXy.MouseLeave:connect(function()
if _BEU5Z then
_BEU5Z:Disconnect()
_BEU5Z=nil
end
end)
local lp7Yq
V3E1.MouseButton1Down:connect(function()
lp7Yq=V3E1.MouseEnter:connect(function()
while lp7Yq do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new(((0+0x21d)-0x21d),-(0x5a-0x59),(0x149-0x149))
end
end)
end)
V3E1.MouseLeave:connect(function()
if lp7Yq then
lp7Yq:Disconnect()
lp7Yq=nil
end
end)
game:GetService(((iG[7]("WtcAtAztfcfWXc",(0xae),1)))).LocalPlayer.CharacterAdded:Connect(function(xO9PT)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
end)
yVt.MouseButton1Down:connect(function()
NXjPE=(iG[9])({17,1,16,1,3},{(0x172-0x171)},NXjPE)
_mKEQ8.Text=NXjPE
if oBh==((not(0x1==0x0)))then
_S6EEb=((2<1))
for _KJw50=(0x2bf-0x2be),NXjPE do
spawn(function()
local El1f=game:GetService(((iG[7]("eWDsDbebeRYGYAeYbXbA",(0x2f),4)))).Heartbeat
_S6EEb=((not(0x1==0x0)))
local _FI5Pk=game.Players.LocalPlayer.Character
local yKy=_FI5Pk and _FI5Pk:FindFirstChildWhichIsA(((iG[7]("fVtVcbtetRtztbtf",(0x62),5))))
while _S6EEb and El1f:Wait()and _FI5Pk and yKy and yKy.Parent do
if yKy.MoveDirection.Magnitude>(0x114-0x114)then
_FI5Pk:TranslateBy(yKy.MoveDirection)
end
end
end)
end
end
end)
lUC.MouseButton1Down:connect(function()
if NXjPE==(0x68-0x67)then
_mKEQ8.Text=((iG[7]("WXVbVbsGRXteVYtRfzRzqc",(0x77),1)) .. (iG[7]("WeWYWRftsscRtDtesssf",(0x77),1)))
wait((0x33b-0x33a))
_mKEQ8.Text=NXjPE
else
NXjPE=(iG[9])({17,1,16,1,10},{(0x235-0x234)},NXjPE)
_mKEQ8.Text=NXjPE
if oBh==(((2-1)==0x1))then
_S6EEb=((2<1))
for pmC2=(0x9-0x8),NXjPE do
spawn(function()
local _Kwn=game:GetService(((iG[7]("VeRDsXVVscsbsDReRfRt",(0x50),5)))).Heartbeat
_S6EEb=((not(0x1==0x0)))
local Sr55z=game.Players.LocalPlayer.Character
local ve2=Sr55z and Sr55z:FindFirstChildWhichIsA(((iG[7]("qVzXfcXzfeXRXYqf",(0xd4),4))))
while _S6EEb and _Kwn:Wait()and Sr55z and ve2 and ve2.Parent do
if ve2.MoveDirection.Magnitude>((0+0x14b)-0x14b)then
Sr55z:TranslateBy(ve2.MoveDirection)
end
end
end)
end
end
end
end)
_n3b.MouseButton1Click:Connect(function()
tjw:Destroy()
end)
_VjJ.MouseButton1Click:Connect(function()
_XMaXy.Visible=(((0x1-0x1)==0x2))
V3E1.Visible=((not(0x0==0x0)))
_o3B.Visible=((2<1))
yVt.Visible=((0x0==0x1))
_mKEQ8.Visible=((0x0==0x1))
lUC.Visible=((0x0==0x1))
_VjJ.Visible=((not(0x0==0x0)))
_RTt.Visible=((not(0x1==0x0)))
tjw.Frame.BackgroundTransparency=(0x30c-0x30b)
_n3b.Position=UDim2.new(((0+0x13c)-0x13c),(0xf4-0xf4),-(0x279-0x278),((57+0xac)-0xac))
end)
_RTt.MouseButton1Click:Connect(function()
_XMaXy.Visible=(((0x1+0x0)==0x1))
V3E1.Visible=((0x0==0x0))
_o3B.Visible=((1<2))
yVt.Visible=((0x0==0x0))
_mKEQ8.Visible=((not(0x1==0x0)))
lUC.Visible=((0x0==0x0))
_VjJ.Visible=((not(0x1==0x0)))
_RTt.Visible=(((0x1-0x1)==0x2))
tjw.Frame.BackgroundTransparency=(0xfc-0xfc)
_n3b.Position=UDim2.new((0x22c-0x22c),(0x0-0x0),-(0x13d-0x13c),(0x2b4-0x299))
end)
end
})
local _EACB=((not(0x0==0x0)))
if(((3498*3468+4)%82)==0x11)then end
local A7cDx=((16+0xb2)-0xb2)
local BdmZ=nil
local LbN2=nil
_z1SZ:Toggle({
Title=((iG[7]("eWbDAVebWcDf",(0x4c),2)) .. (iG[7]("eGWVGeesbeDc",(0x4c),2)) .. (iG[7]("YVbDAWbVezDX",(0x4c),2))),
Value=((2<1)),
Callback=function(BHW)
_EACB=BHW
if BHW then
local gEJ8c=game.Players.LocalPlayer.Character
local Ji4ty=gEJ8c and gEJ8c:FindFirstChild(((iG[7]("YGYDYYecbqbtbsRf",(0x89),2))))
if Ji4ty then
if LbN2==nil then
LbN2=Ji4ty.WalkSpeed
end
Ji4ty.WalkSpeed=A7cDx
end
BdmZ=game:GetService(((iG[7]("AcqfGsDsAzGeGbDWDDDb",(0x3),4)))).Heartbeat:Connect(function()
local cHN=game.Players.LocalPlayer.Character
local fr0zg=cHN and cHN:FindFirstChild(((iG[7]("YWWRXfAXcYeefRqz",(0xed),3))))
if fr0zg and fr0zg.WalkSpeed~=A7cDx then
fr0zg.WalkSpeed=A7cDx
end
end)
print(((iG[7]("GRqbqVbfqWqAWsccfsszcfVbtDRAsYzfecDfAD",(0xad),1)) .. (iG[7]("YWqVDtGRqYeszDttsAfVttcbRqVszGsXYscR",(0xad),1))),A7cDx)
else
if BdmZ then
BdmZ:Disconnect()
BdmZ=nil
end
local _EFHaD=game.Players.LocalPlayer.Character
local MaRZ=_EFHaD and _EFHaD:FindFirstChild(((iG[7]("DDbtWsWGWzWGWAVA",(0x3c),5))))
if MaRZ then
if LbN2 then
MaRZ.WalkSpeed=LbN2
LbN2=nil
end
end
print(((iG[7]("YbXDGcbXXtzXVezR",(0xba),1)) .. (iG[7]("qzDYXGGXeWtVcXsX",(0xba),1)) .. (iG[7]("AYqXbfXzGqWXczcW",(0xba),1)) .. (iG[7]("YWGAXWbtAecWVbzG",(0xba),1)) .. (iG[7]("XGDYqbAseWcszf",(0xba),1))))
end
end
})
_z1SZ:Slider({
Title=((iG[7]("tszVqtcftWAsfAzzDGGqqeef",(0xf7),6))),
Step=(0xc-0xb),
Value={
Default=(0x70-0x60),
Min=((16+0x76)-0x76),
Max=(0x5*0x64+0x0)
},
Callback=function(_v9ZZm)
A7cDx=_v9ZZm
if _EACB then
local _DfBtm=game.Players.LocalPlayer.Character
local jxXh=_DfBtm and _DfBtm:FindFirstChild(((iG[7]("RcRfRXsVttsbsefR",(0x3e),2))))
if jxXh then
jxXh.WalkSpeed=_v9ZZm
end
end
end
})
if(((2542*2677+5)%86)>=0x56)then end
_z1SZ:Toggle({
Title=((iG[7]("XGqDeXDAAeVc",(0xd9),6))),
Value=((0x0==0x1)),
Callback=function(QaAx)
local MnVP8=game:GetService(((iG[7]("eqcRcGstRDWfzY",(0x97),3)))).LocalPlayer
local NS0=game:GetService(((iG[7]("ccYbcqYRADYfcRGAztsD",(0xe6),3))))
local _cYA=MnVP8.Character
if QaAx then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if _cYA then
for NiOH,VQb in ipairs(_cYA:GetDescendants())do
if VQb:IsA(((iG[7]("tqqbXRXWXfGADbDt",(0xe7),1))))then
VQb.CanCollide=((0x0==0x1))
end
end
end
_G.NoclipConnection=NS0.Stepped:Connect(function()
local _i18DE=MnVP8.Character
if _i18DE then
for _ZBHi,R8fO in ipairs(_i18DE:GetDescendants())do
if R8fO:IsA(((iG[7]("AbDXeVbXeGesbDRR",(0x94),2))))then
R8fO.CanCollide=((0x0==0x1))
end
end
end
end)
_G.CharacterAddedConnection=MnVP8.CharacterAdded:Connect(function(OiB)
task.wait((0.5*1.0))
if QaAx then
for ttVd6,_hqa in ipairs(OiB:GetDescendants())do
if _hqa:IsA(((iG[7]("GsGGGRqGAXDbDzAV",(0x89),6))))then
_hqa.CanCollide=(((1+1)==0x1))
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
if _cYA then
for KmzEH,_mjlQp in ipairs(_cYA:GetDescendants())do
if _mjlQp:IsA(((iG[7]("XVzqDscqAccYefcD",(0x87),3))))then
_mjlQp.CanCollide=(((0x1+0x0)==0x1))
end
end
end
end
end
})
_z1SZ:Toggle({
Title=((iG[7]("cRAtAAqRqXbqDftGbf",(0x66),3))),
Value=((not(0x0==0x0))),
Callback=function(AGHq)
if AGHq then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((iG[7]("VqeYWbWAsRWY",(0x2f),6)) .. (iG[7]("VYVqVVRGstsX",(0x2f),6)) .. (iG[7]("WRWqRXse",(0x2f),6)))).JumpRequest:Connect(function()
local UIQ=game:GetService(((iG[7]("tfsVtVRYtzsetR",(0x93),4)))).LocalPlayer
local _uYMaA=UIQ.Character
if _uYMaA then
local _zaB=_uYMaA:FindFirstChildOfClass(((iG[7]("sDVtVsVGVzVGVAsA",(0x44),5))))
if _zaB then
_zaB:ChangeState(Enum.HumanoidStateType.Jumping)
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
if(((3145*2691+5)%54)>=0x36)then end
local aW1J=game:GetService(((iG[7]("sVsXstcWtRczts",(0x4),6))))
if(((63*1605+5)%32)>=0x20)then end
local OXjfB=aW1J.LocalPlayer
local ZoRC=game:GetService(((iG[7]("sDtctztVtAcbfXztztXe",(0x18),2))))
if(((1756*624+5)%91)==0x35)then end
local pzieZ=((70+0x1e8)-0x1e8)
local WRZHX=(((0x1-0x1)==0x2))
if iG[6](iG[10][1])~=4098974664 then error(0x53c7) end
local _IFMU=pzieZ
local Pb4i=nil
local function _F3UW(IKFx)
if iG[6](iG[10][2])~=4131087704 then error(0x998b) end
local SoJll=workspace.CurrentCamera
if iG[6](iG[10][3])~=730691724 then error(0xd595) end
if SoJll then
SoJll.FieldOfView=IKFx
end
end
if(((278*1787+4)%45)==0x1e)then end
_z1SZ:Toggle({
Title=((iG[7]("VeWVWV",(0x2d),6))),
Value=((not(0x0==0x0))),
Callback=function(_os15)
WRZHX=_os15
if Pb4i then
Pb4i:Disconnect()
Pb4i=nil
end
if _os15 then
_F3UW(_IFMU)
Pb4i=ZoRC.Heartbeat:Connect(function()
local _D1x=workspace.CurrentCamera
if _D1x and _D1x.FieldOfView~=_IFMU then
_D1x.FieldOfView=_IFMU
end
end)
else
_F3UW(pzieZ)
end
end
})
if(((731*3481+4)%19)==0x3)then end
_z1SZ:Slider({
Title=((iG[7]("ssRfVYzeGtqVXVbbAYXb",(0x7d),1))),
Step=(0x287-0x286),
Value={
Default=pzieZ,
Min=(0xb*0x2+0x30),
Max=(0x24*0x3+0xc)
},
Callback=function(l9c)
_IFMU=l9c
if WRZHX then
_F3UW(l9c)
end
end
})
local hPpM=nil
if(((2387*2858+1)%91)==0x58)then end
local FeU=nil
local u8g=Color3.new((0xf1-0xf0),((1+0x6a)-0x6a),((1+0xe4)-0xe4))
_z1SZ:Toggle({
Title=((iG[7]("VbcWzWfGsYzc",(0xc4),3))),
Value=((2<1)),
Callback=function(pHXo1)
if hPpM then
hPpM:Disconnect()
hPpM=nil
end
if pHXo1 then
if FeU==nil then
FeU=game.Lighting.Ambient
end
game.Lighting.Ambient=u8g
hPpM=ZoRC.Heartbeat:Connect(function()
if game.Lighting.Ambient~=u8g then
game.Lighting.Ambient=u8g
end
end)
else
game.Lighting.Ambient=FeU or Color3.new((0.3*1.0),(0.3*1.0),(0.3*1.0))
FeU=nil
end
end
})
_z1SZ:Button({
Title=((iG[7]("AGYRVqAGDYRc",(0xbb),6))),
Callback=function()
local zEB=game:GetService(((iG[7]("XeAYGcDeDbebes",(0x14),1))))
local _kxpy=game:GetService(((iG[7]("qtAzGeeeYbDcDRYXDYDe",(0x1b),5))))
local _pvWH=zEB.LocalPlayer
local function u5gFI()
local h4u6N=_pvWH.Character
if not h4u6N or not h4u6N.Parent then
h4u6N=_pvWH.CharacterAdded:Wait()
end
return h4u6N
end
local nTe=u5gFI()
local _VWY=nTe:WaitForChild(((iG[7]("RWtDAARzRcfVteVX",(0x73),3))))
local njPTr=nTe:WaitForChild(((iG[7]("XsqXGqXc",(0xba),6)) .. (iG[7]("XzqtGsGA",(0xba),6)) .. (iG[7]("qzqGGsXb",(0xba),6)) .. (iG[7]("qzqYqcXY",(0xba),6))))
local f77oP=_pvWH:WaitForChild(((iG[7]("YYbRDYVWbYWGVAWbVD",(0x3b),6))))
for dWOUk,WE2u7 in pairs(f77oP:GetChildren())do
if WE2u7.Name==((iG[7]("YqfYVWetqqRDzWcf",(0x3c),3)) .. (iG[7]("XAVeesXctqAYcsqc",(0x3c),3)))then
WE2u7:Destroy()
end
end
local yJi=Instance.new(((iG[7]("tRsfRYsbtttVzDtsct",(0x91),4))))
yJi.Name=((iG[7]("sYVecWsRVcec",(0x8e),3)) .. (iG[7]("eYDbWsVsRccf",(0x8e),3)) .. (iG[7]("csVVqfRf",(0x8e),3)))
yJi.Parent=f77oP
local eu8=Instance.new(((iG[7]("bqDceAbRsAWqRARzRGcz",(0x45),1))))
eu8.Size=UDim2.new((0x0-0x0),(0x16*0x2+0x38),(0x101-0x101),((50+0x1fa)-0x1fa))
eu8.Position=UDim2.new((0.5*1.0),-(0x1c2-0x190),(0.1+0x0),(0x0-0x0))
eu8.Text=((iG[7]("tscctbRtWDbcctcWVqtGfVRRXecqsf",(0xdc),2)))
eu8.BackgroundColor3=Color3.fromRGB((0x12ed-0x11ee),(0xb0-0xb0),(0x2b0-0x2b0))
eu8.Parent=yJi
local BNos=((0x0==0x1))
local _ram5=nil
local GIXIo={}
local function _l7yGD()
GIXIo={}
for _aIQh,_aRr in ipairs(nTe:GetDescendants())do
if _aRr:IsA(((iG[7]("YVtsRfbAqYGbfsWz",(0xcd),3))))then
table.insert(GIXIo,{_aRr,_aRr.Transparency})
_aRr.Transparency=(0.5*1.0)
end
end
end
local function ooRK()
for dbiUY,Uot in ipairs(GIXIo)do
local _tGy=Uot[((1+0x194)-0x194)]
local zezir=Uot[(0xdb-0xd9)]
if _tGy and _tGy.Parent then
_tGy.Transparency=zezir
end
end
GIXIo={}
end
local function uV7cW()
if _ram5 then return end
_l7yGD()
_ram5=_kxpy.Heartbeat:Connect(function()
if not njPTr or not njPTr.Parent then
return
end
local uaxG=njPTr.CFrame
local xZf=uaxG*CFrame.new((0x34f-0x34f),-(0x2ab980-0x27ac40),(0x23c-0x23c))
njPTr.CFrame=xZf
_VWY.CameraOffset=xZf:ToObjectSpace(CFrame.new(uaxG.Position)).Position
_kxpy.RenderStepped:Wait()
njPTr.CFrame=uaxG
_VWY.CameraOffset=Vector3.new((0x340-0x340),(0x25b-0x25b),(0x195-0x195))
end)
end
local function vGc()
if _ram5 then
_ram5:Disconnect()
_ram5=nil
end
ooRK()
if njPTr and njPTr.Parent then
njPTr.CFrame=njPTr.CFrame
end
if _VWY then
_VWY.CameraOffset=Vector3.new((0x307-0x307),(0x0-0x0),((0+0x103)-0x103))
end
end
local function nDX()
BNos=(iG[9])({17,1,9},{},BNos)
if BNos then
uV7cW()
eu8.Text=((iG[7]("GAGqAbbGWRtqbGVYzcsRRcXVcsReqf",(0x45),6)))
eu8.BackgroundColor3=Color3.fromRGB((0x11b-0x11b),(0x11*0xf+0x0),(0x316-0x316))
else
vGc()
eu8.Text=((iG[7]("zDsWttWcRVeqtGAzzcRYAGYWzsXDfY",(0xdc),3)))
eu8.BackgroundColor3=Color3.fromRGB(((255+0x7)-0x7),(0x0-0x0),(0x5f-0x5f))
end
end
eu8.MouseButton1Click:Connect(nDX)
_pvWH.CharacterAdded:Connect(function(bnBj)
nTe=bnBj
_VWY=nTe:WaitForChild(((iG[7]("RqsfRcesRWAbDDtq",(0x32),3))))
njPTr=nTe:WaitForChild(((iG[7]("zRcRtqtV",(0x69),5)) .. (iG[7]("tttXtYtc",(0x69),5)) .. (iG[7]("fXtXtAcc",(0x69),5)) .. (iG[7]("fGtzczcc",(0x69),5))))
if BNos then
vGc()
uV7cW()
end
end)
end
})
_z1SZ:Button({
Title=((iG[7]("YtDtGVbWbsAt",(0x5b),2))),
Callback=function()
local qn1=Instance.new(((iG[7]("qGqcDGGGAGDWAAYWeX",(0xbd),2))))
local ylpY=Instance.new(((iG[7]("GfbWtAAtGY",(0x36),3))))
local eVD=Instance.new(((iG[7]("eWAGYVDqYz",(0x23),4))))
local u7eD=Instance.new(((iG[7]("XDAVGGAAXeADARAfGbYs",(0x92),5))))
local _G3Td=Instance.new(((iG[7]("YbtbsesDcAzAYA",(0x61),3))))
local _RzSO=Instance.new(((iG[7]("sVsRsRtqfRczzRfYqsXW",(0x8e),1))))
local pAbJ=Instance.new(((iG[7]("RsRcRAssRfcXzccAcs",(0xf8),6))))
local ZvC=Instance.new(((iG[7]("bGDeYVYWeebebebDbG",(0xa7),5))))
local rRv=Instance.new(((iG[7]("YzYXYeezYGVAWXVeVz",(0x45),6))))
local RoXH=Instance.new(((iG[7]("cttXsGtsfGtDcRcfzWzf",(0xa4),4))))
local IpouJ=Instance.new(((iG[7]("fetRcDcccRfGfGfVfe",(0x69),5))))
local _ram3=Instance.new(((iG[7]("DVbtbzbbDGbVbzVAWsWf",(0xb4),5))))
local _W63eN=Instance.new(((iG[7]("VDsVRGsAVesDsRsfRbcs",(0xd2),5))))
local _aIkCO=Instance.new(((iG[7]("DWDVYsDqbD",(0xb6),2))))
local qastL=Instance.new(((iG[7]("ccYfDXAGsDbYVVsRfcYt",(0x6e),3))))
local _PQnDp=Instance.new(((iG[7]("RVRzRXRbsczbtttfzWfq",(0x2b),2))))
qn1.Name=((iG[7]("bztsbztXcYcXWGfVXcXWzt",(0xd9),6)))
qn1.Parent=game.CoreGui
qn1.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ylpY.Name=((iG[7]("RVRYRscX",(0x5c),2)))
ylpY.Parent=qn1
ylpY.Active=(((2-1)==0x1))
ylpY.BackgroundColor3=Color3.fromRGB((0x17a-0x17a),((150+0x265)-0x265),((191+0x10a)-0x10a))
ylpY.BorderSizePixel=(0xe4-0xe4)
ylpY.Draggable=((not(0x1==0x0)))
ylpY.Position=UDim2.new((0.482438415*1.0),(0x0-0x0),(0.454874992*1.0),(0x240-0x240))
ylpY.Size=UDim2.new((0x0-0x0),(0x45*0x2+0x63),(0xdc-0xdc),((27+0xa5)-0xa5))
eVD.Name=((iG[7]("sWtRsbcqszfRzecW",(0xec),6)))
eVD.Parent=ylpY
eVD.BackgroundColor3=Color3.fromRGB((0xb0-0x60),(0x8*0xa+0x0),((80+0x182)-0x182))
eVD.BorderSizePixel=(0x0-0x0)
eVD.Draggable=(((2-1)==0x1))
eVD.Position=UDim2.new(-(0.00200000009*1.0),(0x0-0x0),(0.989000022*1.0),(0x177-0x177))
eVD.Size=UDim2.new((0x49-0x49),(0x66*0x2+0x21),(0x34e-0x34e),(0x1e*0x4+0x13))
u7eD.Name=((iG[7]("qfqDqfqfGqARAsGfAeAWDXDDYR",(0xf7),4)))
u7eD.Parent=eVD
u7eD.BackgroundColor3=Color3.fromRGB((0x194-0x194),((150+0x2ef)-0x2ef),(0x28*0x4+0x1f))
u7eD.BorderSizePixel=(0x349-0x349)
u7eD.Position=UDim2.new(-(0.000210968778*1.0),(0x2f6-0x2f6),-(0.00395679474+0x0),(0x0-0x0))
u7eD.Size=UDim2.new((0x8d-0x8d),((237+0xa9)-0xa9),(0x33e-0x33e),(0x438-0x41d))
u7eD.Font=Enum.Font.SourceSans
u7eD.Text=((iG[7]("AXDGDtRtYRWV",(0xa6),2)))
u7eD.TextColor3=Color3.fromRGB((0xf*0x11+0x0),((255+0x18b)-0x18b),(0x15*0xc+0x3))
u7eD.TextScaled=(((2-1)==0x1))
u7eD.TextSize=(14.0*1.0)
u7eD.TextWrapped=((not(0x1==0x0)))
_G3Td.Name=((iG[7]("AXGAXfYtbGqX",(0x77),2)))
_G3Td.Parent=eVD
_G3Td.BackgroundColor3=Color3.fromRGB((0x276-0x237),(0x1b*0x2+0x9),(0x6*0x2+0x33))
_G3Td.BorderColor3=Color3.fromRGB((0x223-0x223),(0x364-0x364),(0xa72-0x9b3))
_G3Td.BorderSizePixel=(0x25c-0x25c)
_G3Td.Position=UDim2.new((0.445025861*1.0),(0xee-0xee),(0.402877688*1.0),(0x2af-0x2af))
_G3Td.Size=UDim2.new((0x1bf-0x1bf),(0x8*0x2+0x5f),(0x168-0x168),(0x303-0x2e2))
_G3Td.Font=Enum.Font.SourceSans
_G3Td.PlaceholderColor3=Color3.fromRGB((0x369-0x26a),(0x3be-0x2bf),(0x305-0x206))
_G3Td.Text=((iG[7]("fsfc",(0x4e),2)))
_G3Td.TextColor3=Color3.fromRGB((0xf*0x11+0x0),(0x17*0xb+0x2),(0x3fc-0x2fd))
_G3Td.TextScaled=(((2-1)==0x1))
_G3Td.TextSize=(14.0+0x0)
_G3Td.TextWrapped=(((0x1+0x0)==0x1))
_RzSO.Name=((iG[7]("YebRWb",(0x93),2)))
_RzSO.Parent=eVD
_RzSO.BackgroundColor3=Color3.fromRGB((0xaa-0xaa),((150+0x14a)-0x14a),(0x8*0x17+0x7))
_RzSO.BorderSizePixel=(0x11a-0x11a)
_RzSO.Position=UDim2.new((0.0759493634*1.0),(0x0-0x0),(0.705797076*1.0),(0x170-0x170))
_RzSO.Size=UDim2.new((0x2e0-0x2e0),(0x3f5-0x32e),(0x26e-0x26e),(0x9*0x2+0xe))
_RzSO.Font=Enum.Font.SourceSans
_RzSO.Text=((iG[7]("qWqWGRGGGtYt",(0xdf),2)))
_RzSO.TextColor3=Color3.fromRGB((0xb*0x2+0xe9),(0x3fc-0x2fd),(0x15ea-0x14eb))
_RzSO.TextScaled=((0x0==0x0))
_RzSO.TextSize=(14.0*1.0)
_RzSO.TextWrapped=((1<2))
_RzSO.MouseButton1Click:Connect(function()
local oYX51=game.Players.LocalPlayer.Character.HumanoidRootPart
_RzSO.Visible=((2<1))
rRv.Text=((iG[7]("efVY",(0x9c),2)))
rRv.TextColor3=Color3.fromRGB(((0+0x2f4)-0x2f4),((255+0x249)-0x249),(0x230-0x230))
RoXH.Visible=((1<2))
_aIkCO.Visible=(((2-1)==0x1))
local R3Tk=Instance.new(((iG[7]("bYVWbbVRWfWYWbWqtcsqtYRq",(0x10),6))),oYX51)
local tS9=Instance.new(((iG[7]("bAYsesYsVGYYeqbW",(0x39),4))),oYX51)
R3Tk.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((iG[7]("cefDzXcVzcXbXDqeqfqt",(0x78),5)))).RenderStepped:connect(function()
tS9.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
tS9.D=(0x1575-0x1ed)
tS9.P=((100000+0x2bb)-0x2bb)
tS9.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
pAbJ.Name=((iG[7]("XqXbqzqYqqAY",(0xe8),2)))
pAbJ.Parent=eVD
pAbJ.BackgroundColor3=Color3.fromRGB((0x11*0x2+0x2e),(0x910-0x8c0),((80+0x1d5)-0x1d5))
pAbJ.BorderSizePixel=(0xcf-0xcf)
pAbJ.Position=UDim2.new((0.0759493634*1.0),(0x26a-0x26a),(0.402877688+0x0),(0x282-0x282))
pAbJ.Size=UDim2.new((0x32-0x32),(0x92d-0x8d6),(0x113-0x113),((32+0x196)-0x196))
pAbJ.ZIndex=(0x287-0x287)
pAbJ.Font=Enum.Font.SourceSans
pAbJ.Text=((iG[7]("VttYsqXcsVGe",(0x64),3)))
pAbJ.TextColor3=Color3.fromRGB((0x22dd-0x21de),(0xef1-0xdf2),(0x1fe0-0x1ee1))
pAbJ.TextScaled=((0x0==0x0))
pAbJ.TextSize=(14.0*1.0)
pAbJ.TextWrapped=(((2-1)==0x1))
ZvC.Name=((iG[7]("XDfVXXfG",(0xdb),4)))
ZvC.Parent=eVD
ZvC.BackgroundColor3=Color3.fromRGB((0xd*0x2+0x36),(0x22*0x2+0xc),(0x83-0x33))
ZvC.BorderSizePixel=(0x167-0x167)
ZvC.Position=UDim2.new((0.299983799+0x0),(0x0-0x0),(0.239817441*1.0),(0x0-0x0))
ZvC.Size=UDim2.new((0x33e-0x33e),(0x12*0x4+0xd),(0x2dd-0x2dd),((15+0x211)-0x211))
ZvC.Font=Enum.Font.SourceSans
ZvC.Text=((iG[7]("VftqctcDcRzecz",(0xf4),6)))
ZvC.TextColor3=Color3.fromRGB((0x17e-0x7f),(0xd*0x13+0x8),(0x25da-0x24db))
ZvC.TextScaled=((0x0==0x0))
ZvC.TextSize=(14.0*1.0)
ZvC.TextWrapped=(((2-1)==0x1))
rRv.Name=((iG[7]("bAYWDseAGe",(0x2a),5)))
rRv.Parent=eVD
rRv.BackgroundColor3=Color3.fromRGB((0x2*0x28+0x0),(0x6*0x2+0x44),(0xb40-0xaf0))
rRv.BorderSizePixel=(0x0-0x0)
rRv.Position=UDim2.new((0.546535194*1.0),((0+0x15e)-0x15e),(0.239817441*1.0),(0x2df-0x2df))
rRv.Size=UDim2.new(((0+0x2e6)-0x2e6),(0x1a*0x1+0x1),(0x200-0x200),(0x6*0x2+0x3))
rRv.Font=Enum.Font.SourceSans
rRv.Text=((iG[7]("GXAWGs",(0xa3),6)))
rRv.TextColor3=Color3.fromRGB((0x39*0x2+0x8d),(0x0-0x0),(0x223-0x223))
rRv.TextScaled=((0x0==0x0))
rRv.TextSize=(14.0*1.0)
rRv.TextWrapped=((1<2))
RoXH.Name=((iG[7]("cVcqWWGqfR",(0xd8),3)))
RoXH.Parent=eVD
RoXH.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x672-0x5dc),((191+0xc5)-0xc5))
RoXH.BorderSizePixel=(0x0-0x0)
RoXH.Position=UDim2.new((0.0759493634*1.0),(0xcf-0xcf),(0.705797076*1.0),(0x4d-0x4d))
RoXH.Size=UDim2.new(((0+0xac)-0xac),(0x39*0x2+0x55),(0x1bc-0x1bc),(0xf*0x2+0x2))
RoXH.Visible=((2<1))
RoXH.Font=Enum.Font.SourceSans
RoXH.Text=((iG[7]("qXAVGcARARGWGb",(0x90),5)))
RoXH.TextColor3=Color3.fromRGB((0x39*0x2+0x8d),((255+0x2d8)-0x2d8),(0x46*0x2+0x73))
RoXH.TextScaled=(((0x1+0x0)==0x1))
RoXH.TextSize=(14.0*1.0)
RoXH.TextWrapped=((not(0x1==0x0)))
RoXH.MouseButton1Click:Connect(function()
local GuN=game.Players.LocalPlayer.Character.HumanoidRootPart
_RzSO.Visible=((1<2))
rRv.Text=((iG[7]("VfbcbG",(0x52),4)))
rRv.TextColor3=Color3.fromRGB((0xa*0x2+0xeb),((0+0x73)-0x73),(0x33b-0x33b))
wait()
RoXH.Visible=((0x0==0x1))
_aIkCO.Visible=((not(0x0==0x0)))
GuN:FindFirstChildOfClass(((iG[7]("XzqRGtAWGDAzDtYGAeYGYzVG",(0xac),2)))):Destroy()
GuN:FindFirstChildOfClass(((iG[7]("RbVfWfVfseWWWYRc",(0x6d),4)))):Destroy()
end)
IpouJ.Name=((iG[7]("bAbVebef",(0x4d),4)))
IpouJ.Parent=ylpY
IpouJ.BackgroundColor3=Color3.fromRGB((0x32d-0x32d),(0x11*0x8+0xe),(0x1f6-0x137))
IpouJ.BorderSizePixel=(0x129-0x129)
IpouJ.Size=UDim2.new((0x282-0x282),(0x365-0x32c),(0xfc-0xfc),((27+0x1b6)-0x1b6))
IpouJ.Font=Enum.Font.SourceSans
IpouJ.Text=((iG[7]("VDWWsXRX",(0x51),5)))
IpouJ.TextColor3=Color3.fromRGB(((255+0xb1)-0xb1),(0x3fc-0x2fd),(0x2ac-0x1ad))
IpouJ.TextScaled=((1<2))
IpouJ.TextSize=(14.0+0x0)
IpouJ.TextWrapped=(((0x1+0x0)==0x1))
_ram3.Name=((iG[7]("ztfzzRfsqz",(0xcb),1)))
_ram3.Parent=ylpY
_ram3.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x15d)-0x15d),(0x2cd-0x20e))
_ram3.BorderSizePixel=(0x315-0x315)
_ram3.Position=UDim2.new((0.875*1.0),(0x2e3-0x2e3),(0x0-0x0),(0x1d3-0x1d3))
_ram3.Size=UDim2.new(((0+0xaa)-0xaa),(0x7*0x2+0xd),(0x155-0x155),(0x237-0x21c))
_ram3.Font=Enum.Font.SourceSans
_ram3.Text=((iG[7]("tb",(0xdb),1)))
_ram3.TextColor3=Color3.fromRGB((0x10ef-0xff0),(0x8*0x1f+0x7),((255+0x79)-0x79))
_ram3.TextScaled=(((2-1)==0x1))
_ram3.TextSize=(14.0*1.0)
_ram3.TextWrapped=((1<2))
_ram3.MouseButton1Click:Connect(function()
qn1:Destroy()
end)
_W63eN.Name=((iG[7]("XXfWfWfAfDXcfqqs",(0xd1),4)))
_W63eN.Parent=ylpY
_W63eN.BackgroundColor3=Color3.fromRGB((0x149-0x149),(0x7*0x2+0x88),(0x34*0x2+0x57))
_W63eN.BorderSizePixel=(0x22-0x22)
_W63eN.Position=UDim2.new((0.75*1.0),((0+0x282)-0x282),(0x0-0x0),(0x11c-0x11c))
_W63eN.Size=UDim2.new((0x323-0x323),((27+0x2f)-0x2f),(0x12c-0x12c),((27+0xe3)-0xe3))
_W63eN.Font=Enum.Font.SourceSans
_W63eN.Text=((iG[7]("bD",(0xcf),2)))
_W63eN.TextColor3=Color3.fromRGB((0x31e-0x21f),(0x7b*0x2+0x9),(0xbf4-0xaf5))
_W63eN.TextScaled=((1<2))
_W63eN.TextSize=(14.0+0x0)
_W63eN.TextWrapped=((0x0==0x0))
function Mini()
if _W63eN.Text==((iG[7]("ts",(0x6e),3)))then
_W63eN.Text=((iG[7]("bf",(0x90),5)))
eVD.Visible=((not(0x0==0x0)))
elseif _W63eN.Text==((iG[7]("ef",(0xaa),3)))then
_W63eN.Text=((iG[7]("bf",(0x11),5)))
eVD.Visible=((1<2))
end
end
_W63eN.MouseButton1Click:Connect(Mini)
_aIkCO.Name=((iG[7]("fbYDAqYAWAVG",(0x91),3)))
_aIkCO.Parent=qn1
_aIkCO.BackgroundColor3=Color3.fromRGB(((0+0x2a8)-0x2a8),(0x0-0x0),(0x7a-0x7a))
_aIkCO.BorderSizePixel=(0x2e7-0x2e7)
_aIkCO.Position=UDim2.new((0.117647067*1.0),(0x1dd-0x1dd),(0.550284624*1.0),((0+0x8c)-0x8c))
_aIkCO.Size=UDim2.new((0.148000002*1.0),(0x340-0x340),(0.314999998+0x0),((0+0x360)-0x360))
_aIkCO.Visible=(((1+1)==0x1))
_aIkCO.Active=((not(0x1==0x0)))
_aIkCO.Draggable=((1<2))
qastL.Name=((iG[7]("fb",(0xd2),4)))
qastL.Parent=_aIkCO
qastL.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x296)-0x296),(0xd*0xe+0x9))
qastL.BorderSizePixel=((0+0x197)-0x197)
qastL.Position=UDim2.new((0.134719521+0x0),(0x19b-0x19b),(0.0152013302*1.0),(0x0-0x0))
qastL.Size=UDim2.new((0.708999991*1.0),(0x33f-0x33f),(0.499000013*1.0),(0x272-0x272))
qastL.Font=Enum.Font.SourceSans
qastL.Text=((iG[7]("Df",(0xdd),3)))
qastL.TextColor3=Color3.fromRGB((0x22*0x2+0xbb),((255+0x1a1)-0x1a1),(0x4f*0x2+0x61))
qastL.TextScaled=((0x0==0x0))
qastL.TextSize=(14.0+0x0)
qastL.TextWrapped=(((2-1)==0x1))
qastL.TouchLongPress:Connect(function()
local vcIg=game.Players.LocalPlayer.Character.HumanoidRootPart
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
vcIg.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
qastL.MouseButton1Click:Connect(function()
local ieBoZ=game.Players.LocalPlayer.Character.HumanoidRootPart
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1+0x0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_G3Td.Text
wait((0.1*1.0))
ieBoZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0xf2-0xf2)
end)
_PQnDp.Name=((iG[7]("Rb",(0xc0),5)))
_PQnDp.Parent=_aIkCO
_PQnDp.BackgroundColor3=Color3.fromRGB((0x2ce-0x2ce),((150+0x32b)-0x32b),(0x28*0x4+0x1f))
_PQnDp.BorderSizePixel=((0+0x126)-0x126)
_PQnDp.Position=UDim2.new((0.134000003*1.0),(0x0-0x0),(0.479999989+0x0),(0x2d9-0x2d9))
_PQnDp.Rotation=(180.0*1.0)
_PQnDp.Size=UDim2.new((0.708999991*1.0),((0+0x2e9)-0x2e9),(0.499000013+0x0),((0+0x1a1)-0x1a1))
_PQnDp.Font=Enum.Font.SourceSans
_PQnDp.Text=((iG[7]("VV",(0x1a),3)))
_PQnDp.TextColor3=Color3.fromRGB((0xa*0x2+0xeb),(0x444-0x345),(0x3f*0x2+0x81))
_PQnDp.TextScaled=((0x0==0x0))
_PQnDp.TextSize=(14.0+0x0)
_PQnDp.TextWrapped=((not(0x1==0x0)))
_PQnDp.TouchLongPress:Connect(function()
local KCu7=game.Players.LocalPlayer.Character.HumanoidRootPart
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
KCu7.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x2f0)-0x2f0)
end)
_PQnDp.MouseButton1Click:Connect(function()
local GCsb=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1+0x0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_G3Td.Text
wait((0.1*1.0))
GCsb.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0xf5)-0xf5)
end)
end,
})
_z1SZ:Button({
Title=((iG[7]("XtAYztGAGVfqYeDDXYeGetGsbDVDAf",(0x5b),2))),
Callback=function()
local yqlL1=Instance.new(((iG[7]("AYXXqGXVXfAWqAGDAb",(0x87),5))))
yqlL1.Name=((iG[7]("czctRVDbGX",(0x63),3)) .. (iG[7]("tzstDVYbVG",(0x63),3)) .. (iG[7]("YzfteWGbYX",(0x63),3)) .. (iG[7]("XtRzGRGeXG",(0x63),3)))
yqlL1.Parent=game.Players.LocalPlayer:WaitForChild(((iG[7]("VVbAsVVDRVWssRRecW",(0x57),2))))
local tSvP7=Instance.new(((iG[7]("tXcqczfVtY",(0xf0),6))))
tSvP7.Name=((iG[7]("AWqXqbqYAzqbXAXGXW",(0x80),5)))
tSvP7.Size=UDim2.new((0x17a-0x17a),((250+0x269)-0x269),(0x377-0x377),(0x145-0xcd))
tSvP7.Position=UDim2.new((0.5*1.0),-(0x1f*0x2+0x3f),(0.5*1.0),-(0x41-0x5))
tSvP7.BackgroundColor3=Color3.fromRGB(((30+0x1b0)-0x1b0),((30+0x1fb)-0x1fb),(0x118-0xf0))
tSvP7.BackgroundTransparency=(0.3*1.0)
tSvP7.BorderSizePixel=(0xe5-0xe5)
tSvP7.Active=((0x0==0x0))
tSvP7.Draggable=(((0x1+0x0)==0x1))
tSvP7.Parent=yqlL1
local _D1Jo=Instance.new(((iG[7]("XcqqqfqGGtYfYXYs",(0xd0),2))))
_D1Jo.CornerRadius=UDim.new((0x0-0x0),(0x60-0x58))
_D1Jo.Parent=tSvP7
local H2mpV=Instance.new(((iG[7]("VcVzVqVYWRsGtAtz",(0x5d),2))))
H2mpV.Thickness=(0x17-0x16)
H2mpV.Color=Color3.fromRGB((0x31f-0x220),(0x15*0xc+0x3),(0x4*0x3f+0x3))
H2mpV.Transparency=(0.6*1.0)
H2mpV.Parent=tSvP7
local MazYv=Instance.new(((iG[7]("YWYbeqbWVYeDebVqRW",(0x83),2))))
MazYv.Name=((iG[7]("WfeGXWXtAqseqcfqAbcW",(0xeb),3)))
MazYv.Size=UDim2.new((0x311-0x310),((0+0x156)-0x156),((0+0x27f)-0x27f),(0x9*0x2+0xc))
MazYv.Position=UDim2.new((0x2e9-0x2e9),(0x16a-0x16a),(0x12-0x12),(0x2ab-0x2ab))
MazYv.BackgroundTransparency=(0x6f-0x6e)
MazYv.Text=((iG[7]("bXAWDXtcAXsW",(0xe8),3)))
MazYv.TextColor3=Color3.fromRGB((0x260-0x184),((220+0x323)-0x323),(0x163-0x64))
MazYv.TextScaled=(((2-1)==0x1))
MazYv.Font=Enum.Font.GothamBold
MazYv.Parent=tSvP7
local _yU5D=Instance.new(((iG[7]("tDzeXzXcGXAzGXYXYD",(0xda),1))))
_yU5D.Name=((iG[7]("GWAGGfDqDGeYbcecWbVW",(0x10),1)))
_yU5D.Size=UDim2.new((0x298-0x297),-(0xe*0x1+0x6),((0+0x336)-0x336),(0x28b-0x263))
_yU5D.Position=UDim2.new((0x267-0x267),(0x1a6-0x19c),(0x0-0x0),(0xe*0x2+0x7))
_yU5D.BackgroundTransparency=(0x2b7-0x2b6)
_yU5D.Text=((iG[7]("efXXXcGXGctecYtt",(0x33),1)) .. (iG[7]("ezXXXcGXGctecYtt",(0x33),1)) .. (iG[7]("ecXXXcGXGcte",(0x33),1)))
_yU5D.TextColor3=Color3.fromRGB((0x5*0x33+0x0),(0x287-0x188),(0x5f*0x2+0x41))
_yU5D.TextSize=(0x6*0x3+0x0)
_yU5D.Font=Enum.Font.GothamMedium
_yU5D.TextXAlignment=Enum.TextXAlignment.Left
_yU5D.Parent=tSvP7
local IYf=Instance.new(((iG[7]("YeetezeYbsRYVRVcWbsf",(0x6d),2))))
IYf.Name=((iG[7]("WfbGzVVcVGcDVtGqsbYV",(0x1b),3)))
IYf.Size=UDim2.new((0x0-0x0),((80+0x261)-0x261),((0+0x1de)-0x1de),(0xd*0x2+0x4))
IYf.Position=UDim2.new((0.5*1.0),-(0x17*0x1+0x11),(0x1f-0x1e),-(0x258-0x230))
IYf.BackgroundColor3=Color3.fromRGB((0x1e0-0x1a4),(0x6cc-0x690),((80+0x231)-0x231))
IYf.BackgroundTransparency=(0.3+0x0)
IYf.Text=((iG[7]("qAfzYDXYGYbf",(0xe5),6)))
IYf.TextColor3=Color3.fromRGB(((255+0x1f2)-0x1f2),((255+0x185)-0x185),(0x17e8-0x16e9))
IYf.TextSize=(0x230-0x220)
IYf.Font=Enum.Font.GothamMedium
IYf.AutoButtonColor=((0x0==0x1))
IYf.Parent=tSvP7
local eQs7=Instance.new(((iG[7]("fVXWXDzczffVfefz",(0xc1),4))))
eQs7.CornerRadius=UDim.new((0x1d6-0x1d6),(0x2*0x2+0x0))
eQs7.Parent=IYf
IYf.MouseEnter:Connect(function()
IYf.BackgroundTransparency=(0.1*1.0)
end)
IYf.MouseLeave:Connect(function()
IYf.BackgroundTransparency=(0.3+0x0)
end)
local _sGc=game.Players.LocalPlayer
local UycZk=_sGc.Character or _sGc.CharacterAdded:Wait()
local _z3f6q=UycZk:WaitForChild(((iG[7]("VqVWYXDs",(0xb8),3)) .. (iG[7]("cqtWfqGW",(0xb8),3)) .. (iG[7]("cXRWfqzR",(0xb8),3)) .. (iG[7]("cXbVqqtR",(0xb8),3))))
local function Q8nY()
if _z3f6q and _z3f6q.Parent then
local BjF7L=_z3f6q.Position
_yU5D.Text=string.format(((iG[7]("DtActeDGzXzqeeseDA",(0xb1),3)) .. (iG[7]("DtActeDGzXzqeeseYA",(0xb1),3)) .. (iG[7]("teDGzXzqeeseeA",(0xb1),3))),BjF7L.X,BjF7L.Y,BjF7L.Z)
end
end
Q8nY()
local uEAz=game:GetService(((iG[7]("DVbGeRYGesbWbzWtWqWR",(0x35),5))))
local _qf0s=uEAz.RenderStepped:Connect(Q8nY)
_sGc.CharacterAdded:Connect(function(CzKa)
UycZk=CzKa
_z3f6q=UycZk:WaitForChild(((iG[7]("fqcWcezbzfzA",(0xbd),4)) .. (iG[7]("cXzRfqzWzzzz",(0xbd),4)) .. (iG[7]("fWzccqcD",(0xbd),4))))
Q8nY()
end)
IYf.MouseButton1Click:Connect(function()
local _KHRAb=_yU5D.Text
setclipboard(_KHRAb)
local _oJyli=IYf.Text
IYf.Text=((iG[7]("VGsYtfWqcbfARXXGzW",(0xeb),4)))
IYf.TextColor3=Color3.fromRGB(((100+0x298)-0x298),(0x7f8-0x6f9),((100+0x273)-0x273))
task.wait((0.8*1.0))
IYf.Text=_oJyli
IYf.TextColor3=Color3.fromRGB((0x33*0x2+0x99),(0x11e-0x1f),(0x21de-0x20df))
end)
yqlL1.AncestryChanged:Connect(function()
if not yqlL1.Parent then
_qf0s:Disconnect()
end
end)
local _iSkQ=Instance.new(((iG[7]("cAzWzszGfVGGfbXRqDAt",(0xf0),2))))
_iSkQ.Name=((iG[7]("XWYqAVbXYVzAtWeXcWGqVs",(0xc8),3)))
_iSkQ.Size=UDim2.new((0x0-0x0),(0x7*0x2+0xa),(0x189-0x189),(0xc*0x2+0x0))
_iSkQ.Position=UDim2.new((0x282-0x281),-(0x8*0x3+0x4),((0+0xef)-0xef),(0x1fa-0x1f6))
_iSkQ.BackgroundTransparency=((1+0x2be)-0x2be)
_iSkQ.Text=((iG[7]("tRsGDcbDtcsX",(0x59),3)))
_iSkQ.TextColor3=Color3.fromRGB((0xe*0x2+0xac),((200+0x213)-0x213),(0x13*0xa+0xa))
_iSkQ.TextSize=(0xeb-0xd9)
_iSkQ.Font=Enum.Font.GothamBold
_iSkQ.Parent=tSvP7
_iSkQ.MouseButton1Click:Connect(function()
yqlL1:Destroy()
end)
_iSkQ.MouseEnter:Connect(function()
_iSkQ.TextColor3=Color3.fromRGB(((255+0x31)-0x31),(0x7*0xe+0x2),(0x5dc-0x578))
end)
_iSkQ.MouseLeave:Connect(function()
_iSkQ.TextColor3=Color3.fromRGB(((200+0x36f)-0x36f),(0x898-0x7d0),((200+0x35d)-0x35d))
end)
end,
})
if(((438*2869+5)%89)>=0x59)then end
local BJq=game:GetService(((iG[7]("RfDeqtVDzRXARs",(0xd9),3))))
if(((2059*1066+5)%46)==0x19)then end
local GEj=game:GetService(((iG[7]("qDGXAWYYAADbDXeY",(0xb6),2)) .. (iG[7]("GDAcAzAVAADbeXDe",(0xb6),2))))
if iG[6](iG[10][4])~=1780542990 then error(0xe040) end
local _LjhBM=game:GetService(((iG[7]("YYWRVRVXRcsqcYtDtf",(0x68),1))))
local aD0h=BJq.LocalPlayer
local iTIaM=_LjhBM.CurrentCamera
if iG[6](iG[10][5])~=1179398933 then error(0x114d) end
_z1SZ:Button({
Title=((iG[7]("RVXGcXsW",(0x3),4)) .. (iG[7]("XVcWRYcG",(0x3),4)) .. (iG[7]("zfRsqWqc",(0x3),4)) .. (iG[7]("RRcczDsW",(0x3),4)) .. (iG[7]("XRcc",(0x3),4))),
Callback=function()
local dkZ=Instance.new(((iG[7]("tfzqqzXV",(0xdf),1))))
dkZ.Name=((iG[7]("fcVfDWXeYqeGGVXAXGbtqVXR",(0x60),1)))
dkZ.RequiresHandle=(((0x1-0x1)==0x2))
dkZ.CanBeDropped=((not(0x0==0x0)))
dkZ.Parent=aD0h:WaitForChild(((iG[7]("eqtcqWqDWqbcDWDb",(0x14),3))))
local function J5T()
local _o7Rs=aD0h.Character
return _o7Rs and _o7Rs:FindFirstChild(((iG[7]("GcAsDRDGDzYAeDDX",(0x77),6)) .. (iG[7]("AcADAtGDYqYYezYR",(0x77),6))))
end
local function _ipJ(_PTL)
local yiL=J5T()
if not yiL then return end
local _CnJbA=iTIaM:ViewportPointToRay(_PTL.X,_PTL.Y)
local _Wn6=RaycastParams.new()
_Wn6.FilterType=Enum.RaycastFilterType.Exclude
_Wn6.FilterDescendantsInstances={aD0h.Character,iTIaM}
local oGrsY=_LjhBM:Raycast(_CnJbA.Origin,_CnJbA.Direction*(0x330*0x2+0xd28),_Wn6)
if oGrsY then
local _I1x=oGrsY.Position+Vector3.new((0x13c-0x13c),(0x2aa-0x2a9),(0x0-0x0))
yiL.CFrame=CFrame.new(_I1x)
else
local _IL0=_CnJbA.Origin+_CnJbA.Direction*(0xc350-0xafc8)
yiL.CFrame=CFrame.new(_IL0)
end
end
dkZ.Activated:Connect(function()
if not GEj.TouchEnabled then
local pEFJ=GEj:GetMouseLocation()
_ipJ(pEFJ)
end
end)
GEj.TouchTap:Connect(function(OYK,d8xSR)
if d8xSR then return end
if dkZ.Parent~=aD0h.Character then return end
if#OYK==(0x0-0x0)then return end
local ewN=OYK[((1+0x1e9)-0x1e9)]
_ipJ(Vector2.new(ewN.X,ewN.Y))
end)
end,
})
local _jg6rc=iAaKH:Tab({
Title=((iG[7]("GzeXetAzezWt",(0x87),4))),
Icon=((iG[7]("zVztfXfXXeqD",(0xd2),6))),
})
if iG[6](iG[10][6])~=155868142 then error(0x5632) end
local DHqGQ=_jg6rc:Section({Title=((iG[7]("fGcWAGXsqeYc",(0x7),6))),Opened=((not(0x1==0x0)))})
DHqGQ:Button({
Title=((iG[7]("cYRDVAfAsAYbXqbAez",(0x38),1))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("bVeWezbbbbAsGqGDbRWDVYcqWsWXWGVsWYVfWf",(0x32),5)) .. (iG[7]("eAbVeVeDesefbRezeeVqctWtWAWDtWVDVWVGVV",(0x32),5)) .. (iG[7]("bfbqesbqAYGzDfGeYtVbWAWeWGcDVDWRtcRRVA",(0x32),5)) .. (iG[7]("bfYfbYesbYbbAfGeGbVbWbWWVfceVzVeVqVWWW",(0x32),5)) .. (iG[7]("AfbXbsezeRGzbRbWeWWtWtcqWXVtVb",(0x32),5)))))()
end,
})
DHqGQ:Button({
Title=((iG[7]("qRDYDYGAYGXqDsGVAf",(0x7d),1))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("XbGsGcAzDWDsqsqeeDbVbtVVbDWRWcWDeYstsbsDWVcbzRzRfGfYXfXtqDqXGbAGAVDDDXYYYAeRARVtbfWWYfeVbtszsDtqcRtb",(0x10),6)) .. (iG[7]("qXAcAcXVDYDqYWeteVbtbzVfWRWtetRDsVsWtzWWcecXcezAfftfqtqVqXGeftfAXXYzYGYeeGDzbDbbezYcRGWDbVsesGtRcc",(0x10),6)))))()
end,
})
if(((332*2850+6)%26)>=0x1a)then end
DHqGQ:Button({
Title=((iG[7]("bGRzzXVXcfzA",(0xdb),4))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("XDsqetWWWYGYttVWYDRYsWVtADzXWtfVqY",(0xe4),3)) .. (iG[7]("RqzqccAWXqVXYctWADsqscqWGDsqztzVsY",(0xe4),3)) .. (iG[7]("eDeqbtqVXYAqVceceXAXYtzWfYtqGcGWzY",(0xe4),3)) .. (iG[7]("VYtYfWqtVDcXbceWYbRqccYscqbXfceccD",(0xe4),3)) .. (iG[7]("GqbttWXqVXVttWGDDXRccWAYqYAcGWVY",(0xe4),3)))))()
end,
})
DHqGQ:Button({
Title=((iG[7]("tzVtRzqbbqYsAfbcGqDbGVAW",(0x52),1))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("fqXeWWfsWtzfcqeARDzbcVDRecGzqqVGeYYbscfRRctzfYtbtXRetVsRetcf",(0x2e),3)) .. (iG[7]("XYeeeWGszccsbqWARYGbcWfsccqzbqYAXqAGAVWRbcqfGqtAfYzbAcGsccef",(0x2e),3)) .. (iG[7]("tqYGqVsRqcffXARAqYtYAcVRecRsRXGAXYsbqVWsecbfzqGAsqRezVRsetef",(0x2e),3)) .. (iG[7]("XYqesWDfqcqfqXbGcYcebWfsqtVsbqYAzYfbRcsRfcffYqsAWqReRWRsXtRs",(0x2e),3)))))()
end,
})
if iG[6](iG[10][1])~=4098974664 then error(0xd20d) end
DHqGQ:Button({
Title=((iG[7]("eYYfGzVVbeAqeYVcDeWsWbec",(0x2e),2))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("scRtsftzcGRzRVRYXfXqGDAYGRDzDeeGbq",(0x95),1)) .. (iG[7]("RefeRYcscYssfYzsXRDfXeGVGXDRDReXbe",(0x95),1)) .. (iG[7]("sDsDzezctGzezzfRXWDcqYGAeDbWDGbcbq",(0x95),1)) .. (iG[7]("sXfYWscGtXzczGfVYXYYeGbfbRXR",(0x95),1)))))()
end,
})
DHqGQ:Button({
Title=((iG[7]("VGGYRccqWYWt",(0x65),3))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("efesAWAAAeDcYX",(0xb8),2)) .. (iG[7]("AtAXAVAXYWDqWW",(0xb8),2)) .. (iG[7]("efAVAcDXVtDAYf",(0xb8),2)) .. (iG[7]("DWAGDsbDAAYXDe",(0xb8),2)) .. (iG[7]("DbYsbDDWeY",(0xb8),2)))))()
end,
})
if(((2282*1095+1)%27)==0xd)then end
DHqGQ:Button({
Title=((iG[7]("qqecDcAeYeARYtqtXzeetscVAWefbD",(0x73),1))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("bcetbfVzWGzzzVzYtftqzDRVzzqYqsAR",(0x55),1)) .. (iG[7]("eXbRbzVcVDReRDRYcAcDfezVfcYGXtAc",(0x55),1)) .. (iG[7]("bVAbAVtbcbsYRYRWWGfAfXfDzXXtqsbc",(0x55),1)) .. (iG[7]("ebbcecVctzstRGRscWcAstzszVqYXqbc",(0x55),1)) .. (iG[7]("YVbbeWWbVcsqVqRetDVzfffAzV",(0x55),1)))))()
end,
})
if(((1463*3615+3)%89)>=0x59)then end
DHqGQ:Button({
Title=((iG[7]("zzetDzAbYqAsYfqcXqebtVcWAzeW",(0x72),1))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("XYYRqcGAAcAXADbDAbYsYAYcWbeGbsbDbctRVtWVRRzVzVzRzbfqfGXsXczVzWGtzYfRXcDWXRXbqbqfGtGGAYAcDqDRDfeWYceqetbzbbsbbYWGWVcGzWcYRAscsXsbcR",(0x3e),2)) .. (iG[7]("XYqVqAeXefAReXbGWtVbVzRqWYWfseRcsXcstDtczXcAczfYfqzbqRfqXsGfqbqcADAfAzYWDYDRezYYYtbAetbzWVVfVGRcWAWssGszRDtbtttqztcGcRfqfzsetGcq",(0x3e),2)))))()
end,
})
if iG[6](iG[10][2])~=4131087704 then error(0x7ec7) end
DHqGQ:Button({
Title=((iG[7]("ftsbRVsVeWqXGszq",(0x1d),2))),
Callback=function()
iG[11](game:HttpGet(((iG[7]("GsqDGWGGGDeGbGbbDWYfDzDbetYG",(0x7),4)) .. (iG[7]("GRGVGWGfbWAzDtAGVtDzYDDAWXbf",(0x7),4)) .. (iG[7]("qYGfqbAcGYAWDXDRVzecYGYVYeYD",(0x7),4)) .. (iG[7]("qfesDsetbResAADcDzYfDqYqYXYe",(0x7),4)) .. (iG[7]("qXesGzGDbRYRbXbqVzVfVfVGWWWf",(0x7),4)))))()
end,
})
if iG[6](iG[10][3])~=730691724 then error(0x40b3) end
local _iQx=game:GetService(((iG[7]("fDXtXVqYXeGRXb",(0xb8),6))))
if(((3564*3979+2)%39)==0x26)then end
local kVR=_iQx.LocalPlayer
local _Tjcz3=nil
if iG[6](iG[10][4])~=1780542990 then error(0x7c61) end
local _NZa2=((iG[7]("RYtDtbczRWWA",(0x1a),5)))
if(((877*2410+5)%42)==0x8)then end
local mr2tG=(0x2*0x2+0x1)
local fYueI=((not(0x0==0x0)))
if(((2797*605+4)%96)==0x48)then end
local PgXv3=((0x0==0x1))
local eCOm
local function _gmpL()
local cga={}
for BMq,_aelgc in ipairs(_iQx:GetPlayers())do
if _aelgc~=kVR then
table.insert(cga,_aelgc.Name)
end
end
if iG[6](iG[10][5])~=1179398933 then error(0xdfd7) end
return cga
end
if(((3708*761+2)%19)==0x7)then end
local function _o1D(_Ya1Q)
if iG[6](iG[10][6])~=155868142 then error(0x1e3f) end
if not _Ya1Q or not _Ya1Q.Parent then return nil end
if(((2542*451+2)%92)==0x37)then end
local cAVYT=_Ya1Q.Character
if iG[6](iG[10][1])~=4098974664 then error(0x402e) end
if not cAVYT then return nil end
return cAVYT:FindFirstChild(((iG[7]("DsVAWDVcsqRcctct",(0x67),1)) .. (iG[7]("YqWWWeWVVfRAtbtt",(0x67),1))))
end
if(((2281*1217+6)%92)==0x32)then end
local function QRSJJ(mr9hY,htdG,pzSiU)
if htdG==((iG[7]("qbbebqqXbsDq",(0x41),5)))then
return mr9hY*CFrame.new((0x27c-0x27c),(0x368-0x368),-pzSiU)
elseif htdG==((iG[7]("ztAeDczbDVDV",(0x45),4)))then
return mr9hY*CFrame.new((0x0-0x0),(0x0-0x0),pzSiU)
elseif htdG==((iG[7]("AttDqWbYftYq",(0x78),3)))then
return mr9hY*CFrame.new(-pzSiU,(0x306-0x306),(0x2c1-0x2c1))
elseif htdG==((iG[7]("WAfecfsbftVt",(0xf4),1)))then
return mr9hY*CFrame.new(pzSiU,(0x34-0x34),(0x1c2-0x1c2))
elseif htdG==((iG[7]("teAcXYtRfGAz",(0x7),3)))then
return mr9hY*CFrame.new((0x0-0x0),pzSiU,((0+0x334)-0x334))
elseif htdG==((iG[7]("zqsXbXXVDbbc",(0x65),1)))then
return mr9hY*CFrame.new(((0+0x257)-0x257),-pzSiU,((0+0x25e)-0x25e))
elseif htdG==((iG[7]("ecfAtfsDfcct",(0xf0),1)))then
local _ArEe=tick()*math.rad(((120+0x13d)-0x13d))
local x6Qt=mr9hY.Position+Vector3.new(math.cos(_ArEe)*pzSiU,(0x1fc-0x1fc),math.sin(_ArEe)*pzSiU)
if(((3826*17+2)%27)==0x12)then end
return CFrame.new(x6Qt,mr9hY.Position)
end
if(((2539*70+1)%95)==0x3b)then end
return mr9hY
end
local function sooNx()
if not _Tjcz3 or not _Tjcz3.Parent then return end
local Le9x=_o1D(kVR)
local lwpiz=_o1D(_Tjcz3)
if not Le9x or not lwpiz then return end
Le9x.CFrame=QRSJJ(lwpiz.CFrame,_NZa2,mr2tG)
end
if(((2717*2442+6)%92)>=0x5c)then end
local function _zgKh()
if not _Tjcz3 or not _Tjcz3.Parent then return end
if iG[6](iG[10][2])~=4131087704 then error(0xb8fa) end
local Pde=_o1D(kVR)
if(((2466*331+6)%11)==0x1)then end
local udJ=_o1D(_Tjcz3)
if iG[6](iG[10][3])~=730691724 then error(0xe86d) end
if not Pde or not udJ then return end
udJ.CFrame=QRSJJ(Pde.CFrame,_NZa2,mr2tG)
end
if iG[6](iG[10][4])~=1780542990 then error(0xb3d2) end
local function sRc3f(Qva)
local hA4mW=_gmpL()
if(((1745*2804+2)%49)==0x0)then end
if eCOm then
pcall(function()eCOm:SetValues(hA4mW)end)
if(((1622*1646+6)%86)>=0x56)then end
pcall(function()eCOm:Refresh(hA4mW)end)
pcall(function()eCOm:Refresh()end)
end
if not Qva then
LU4:Notify({
Title=((iG[7]("DRsRDfcVzYRXzesYRYtqGqte",(0xef),3))),
Content=(iG[9])({16,1,17,1,6,16,2,5,5},{((iG[7]("btAqztVbctcYRzssWXAD",(0xe1),1))),((iG[7]("AGfRVtWDzqVcRWzVRDDq",(0xb1),5)))},hA4mW),
Icon=((iG[7]("tDtWWtcXzDzffYfGXRqX",(0xd1),6))),
Duration=(0x3f-0x3c),
})
end
end
if(((1670*208+4)%71)>=0x47)then end
local KFR0t=iAaKH:Tab({Title=((iG[7]("tftfGWRcYttW",(0xf0),3))),Icon=((iG[7]("GVARGRAtAADzAXDXDfDY",(0xa),4)))})
if iG[6](iG[10][5])~=1179398933 then error(0xf934) end
eCOm=KFR0t:Dropdown({
Title=((iG[7]("ARDWqWYtbzGteqVeAGWeReDD",(0x43),2))),
Values=_gmpL(),
Value=nil,
Callback=function(cmf)
if cmf and cmf~=""then
_Tjcz3=_iQx:FindFirstChild(cmf)
else
_Tjcz3=nil
end
end,
})
if iG[6](iG[10][6])~=155868142 then error(0x33ff) end
KFR0t:Button({
Title=((iG[7]("GsDAbfYAGDXfYsAbXf",(0x5b),5)) .. (iG[7]("GseYbzYXARGVYDqVXz",(0x5b),5))),
Callback=function()
sRc3f(((2<1)))
end,
})
if(((3135*3919+2)%28)==0x15)then end
KFR0t:Dropdown({
Title=((iG[7]("XWebeAqsbsYGGRbfYqARVDWV",(0x66),4))),
Values={((iG[7]("RVRtfqRzRAqV",(0x4c),6))),((iG[7]("csGYAtceGbGb",(0x34),4))),((iG[7]("ssztfzRcftfe",(0x93),5))),((iG[7]("YzYXAcbWWDDY",(0x46),2))),((iG[7]("GDeGGWAseDbY",(0x4c),3))),((iG[7]("tVWqWcfYVeRD",(0x2c),5))),((iG[7]("tqRcVftRWqVG",(0xa7),5)))},
Value=((iG[7]("RAtRtcRDcbWY",(0x17),5))),
Callback=function(rmrLN)
_NZa2=rmrLN
end,
})
if iG[6](iG[10][1])~=4098974664 then error(0xdae7) end
KFR0t:Slider({
Title=((iG[7]("fssqWDqsDWeW",(0x57),1))),
Step=(0x23d-0x23c),
Value={Min=((1+0x383)-0x383),Max=(0x340-0x2dc),Default=((5+0x24b)-0x24b)},
Callback=function(_Jo4)
mr2tG=_Jo4
end,
})
if(((1534*991+4)%47)==0x2c)then end
KFR0t:Toggle({
Title=((iG[7]("DWsYVAGfXReAXbYtVzGAAsRcecVGsA",(0xa0),6)) .. (iG[7]("szzqXAYGGAGWbzGGGfVDetbsRGbXYe",(0xa0),6))),
Value=((2<1)),
Callback=function(_p5rQj)
if _p5rQj and fYueI then return end
fYueI=_p5rQj
if _p5rQj then
task.spawn(function()
while fYueI do
sooNx()
task.wait((0x16a-0x16a))
end
end)
end
end,
})
if(((3005*2120+5)%40)==0xd)then end
KFR0t:Button({
Title=((iG[7]("YGXfqXYDARGeDXqWGzDcXDADsGtDbD",(0xdf),5)) .. (iG[7]("AqqWYYXRXsDYGGAADWAXXebAAGqVtq",(0xdf),5))),
Callback=function()
if not _Tjcz3 or not _Tjcz3.Parent then
LU4:Notify({
Title=((iG[7]("ActfRRYWbRqfRRsbsXAYbDcYsXGXce",(0xcf),3))),
Content=((iG[7]("YzqeqsbRXbfcWqzscbRbsfVz",(0xb4),1)) .. (iG[7]("YqGGXGbWGGfGWfzYfbRDWRWq",(0xb4),1))),
Icon=((iG[7]("ADDeXWVsGcfsYqAAWYAbcWGsVtcz",(0xee),3))),
Duration=((3+0x163)-0x163),
})
return
end
if not _o1D(_Tjcz3)then
LU4:Notify({
Title=((iG[7]("GAfqfsWVzefGzqVtzceRADfD",(0xfd),3))),
Content=((iG[7]("VqzAWtszXccztDGW",(0x3d),6)) .. (iG[7]("zVWftGfAccczqzzs",(0x3d),6)) .. (iG[7]("VtRVfssfcWXesets",(0x3d),6)) .. (iG[7]("sbWbXfsGcXGR",(0x3d),6))),
Icon=((iG[7]("tGcWtYcYcAsVfWXWXcqcqWGRAtAb",(0xac),6))),
Duration=((3+0x128)-0x128),
})
return
end
sooNx()
LU4:Notify({
Title=((iG[7]("AcGqVYDWDRRqDYYctfVfRDcY",(0x7e),6))),
Content=((iG[7]("VRscsbWVfWfzWY",(0xe3),4)) .. (iG[7]("zVtRVDsbtGWDtq",(0xe3),4)) .. (iG[7]("tfVsfWfcWzfXcc",(0xe3),4)) .. (iG[7]("VVcWtsWVcAfqWY",(0xe3),4)) .. (iG[7]("RYtWVqsXtR",(0xe3),4))),
Icon=((iG[7]("AfAXADGXGtGVebYDYtYDYcYX",(0x94),5))),
Duration=(0x2*0x1+0x0),
})
end,
})
if iG[6](iG[10][2])~=4131087704 then error(0x9c54) end
KFR0t:Toggle({
Title=((iG[7]("RVVAVGftWVVR",(0x2e),1)) .. (iG[7]("RWVARGfXWcsV",(0x2e),1)) .. (iG[7]("eteDtYVzsezc",(0x2e),1)) .. (iG[7]("ztsVtXWAVRzA",(0x2e),1)) .. (iG[7]("tsWYtbRGRWYe",(0x2e),1))),
Value=((0x0==0x1)),
Callback=function(LzSX)
if LzSX and PgXv3 then return end
PgXv3=LzSX
if LzSX then
task.spawn(function()
while PgXv3 do
_zgKh()
task.wait(((0+0x112)-0x112))
end
end)
end
end,
})
KFR0t:Button({
Title=((iG[7]("qARefVbzbRAbRDbAYztVtXezszRWVV",(0x14),2)) .. (iG[7]("RcYXYqARbtWeDtRWstYbtWRbbVRbtq",(0x14),2))),
Callback=function()
if not _Tjcz3 or not _Tjcz3.Parent then
LU4:Notify({
Title=((iG[7]("sAsDfDtqsfqqzttbAscbcbYWqAqzeq",(0xf4),6))),
Content=((iG[7]("cRcDVssXtfWc",(0xfb),2)) .. (iG[7]("sWczVRzzfzWt",(0xfb),2)) .. (iG[7]("cstWVRtWcAWz",(0xfb),2)) .. (iG[7]("RtssVstzzXWz",(0xfb),2))),
Icon=((iG[7]("efbVVtVtWzcWRVRVRDRDtVsbsYtR",(0x42),2))),
Duration=(0xa2-0x9f),
})
return
end
if not _o1D(_Tjcz3)then
LU4:Notify({
Title=((iG[7]("bzbVGzbsVsAARWVbYVVbRqet",(0x2d),2))),
Content=((iG[7]("sbeRWqRDXccGDDtt",(0xc5),3)) .. (iG[7]("XqGcAGfXXVcGRAGV",(0xc5),3)) .. (iG[7]("tbccVbsDDVYeGYGR",(0xc5),3)) .. (iG[7]("tGAezcqqVbAt",(0xc5),3))),
Icon=((iG[7]("RRRqRcscssVXtqcqcYzYzqfGXDqf",(0xd4),6))),
Duration=((3+0x2f9)-0x2f9),
})
return
end
_zgKh()
LU4:Notify({
Title=((iG[7]("DGezqReebYGzWRWGAXVXbsYR",(0x42),2))),
Content=((iG[7]("sYzRzVRqtztsRWcXzecAWGsVcVVYVe",(0x92),5)) .. (iG[7]("sWcccsRGttfqRettzGcXVYVzcDVAVc",(0x92),5)) .. (iG[7]("sVzAzARVfVtWRVcbzDcXRzVfcAVYRf",(0x92),5))),
Icon=((iG[7]("qbGeAsAfDsVVDbDbYbYfefbt",(0xa1),2))),
Duration=(0x1a3-0x1a1),
})
end,
})
local eKD=game:GetService(((iG[7]("VGbsVsbVVqVWVc",(0x56),4))))
local P8Ef=""
if(((1065*2197+2)%48)==0x5)then end
local _ZUp=((iG[7]("XWXqRfffzRtWXfGcctXYGYzX",(0xa9),2)))
local wZA=((2<1))
local hvo=(0x1f1-0x1f1)
if(((2563*566+3)%92)==0x33)then end
local JEcBI=(0x0-0x0)
if(((500*1899+2)%12)>=0xc)then end
local function XzGLU()
if(((3615*1243+4)%22)>=0x16)then end
local KgC=eKD.LocalPlayer and eKD.LocalPlayer.Character
return KgC and KgC:FindFirstChild(((iG[7]("tqWWfXWs",(0x68),3)) .. (iG[7]("WqcWYqfW",(0x68),3)) .. (iG[7]("WXsWYqAR",(0x68),3)) .. (iG[7]("WXeVsqqR",(0x68),3))))
end
local function LfO(n3QEN)
if not n3QEN or n3QEN==""then return nil end
if iG[6](iG[10][3])~=730691724 then error(0xe8bd) end
local _SpHHF,_Odo=pcall(function()
local _yB5e=iG[11](((iG[7]("eXeXbtVzWtsfzDfDft",(0x58),1)) .. (iG[7]("eXeDeYWztXsfRqtXWG",(0x58),1)))..n3QEN..((iG[7]("qz",(0x39),2))))
return _yB5e and _yB5e()
end)
if iG[6](iG[10][4])~=1780542990 then error(0x9294) end
if _SpHHF and typeof(_Odo)==((iG[7]("RbsWVGRVWqRz",(0x6e),4)))then return _Odo end
if iG[6](iG[10][5])~=1179398933 then error(0x9a8e) end
local wyZeJ={}
if(((1955*2981+3)%63)>=0x3f)then end
for _gvYDw in string.gmatch(n3QEN,((iG[7]("WYVzRWstzVYDDbbsebezYRXs",(0xba),1))))do
wyZeJ[#wyZeJ+(0x1c-0x1b)]=tonumber(_gvYDw)
end
if#wyZeJ>=(0x33-0x30)then
return CFrame.new(wyZeJ[(0x136-0x135)],wyZeJ[(0x4c-0x4a)],wyZeJ[(0x2*0x1+0x1)])
end
return nil
end
local function h2j(_Tg5j)
local ph4=XzGLU()
if iG[6](iG[10][6])~=155868142 then error(0x39d5) end
if not ph4 then return((not(0x0==0x0)))end
if iG[6](iG[10][1])~=4098974664 then error(0xd21f) end
local C6rg7=LfO(P8Ef)
if(((2088*338+5)%37)>=0x25)then end
if not C6rg7 then return((0x0==0x1))end
if _ZUp==((iG[7]("GzDWXXDsDtqbcDVWYeAGbtbcYV",(0x43),2)))and not _Tg5j then
JEcBI=(iG[9])({17,1,16,1,3},{(0x12-0x11)},JEcBI)
local FDVgy,RxcS=JEcBI,ph4.CFrame
if(((838*2971+3)%63)>=0x3f)then end
task.spawn(function()
for jk0Cg=(0x163-0x162),((30+0x17)-0x17)do
if JEcBI~=FDVgy then return end
local r0M=XzGLU()
if not r0M then return end
r0M.CFrame=RxcS:Lerp(C6rg7,jk0Cg/(0x2b2-0x294))
task.wait()
end
end)
else
ph4.CFrame=C6rg7
end
if iG[6](iG[10][2])~=4131087704 then error(0xe67a) end
return(((2-1)==0x1))
end
if iG[6](iG[10][3])~=730691724 then error(0xc707) end
local function TqBXm()
if(((1524*458+6)%89)>=0x59)then end
hvo=(iG[9])({17,1,16,1,3},{((1+0x33)-0x33)},hvo)
if(((3593*472+6)%87)==0x5)then end
local xsPBK=hvo
task.spawn(function()
while wZA and hvo==xsPBK do
h2j((((2-1)==0x1)))
task.wait((0xcd-0xcd))
end
end)
end
if(((1899*177+5)%54)==0x6)then end
local function WT2(V8C)
if iG[6](iG[10][4])~=1780542990 then error(0x6b58) end
if setclipboard then setclipboard(V8C)
elseif toclipboard then toclipboard(V8C)end
end
local e1S=iAaKH:Tab({
Title=((iG[7]("XAbzbXXsDRYXAXecbzAGYVDD",(0xc7),5))),
Icon=((iG[7]("qRADAeYRYADAbqef",(0xc),1))),
})
if iG[6](iG[10][5])~=1179398933 then error(0xf08e) end
e1S:Code({
Title=((iG[7]("DXqcXzDGGVqDbeGDAfbzGeXG",(0x68),5))),
Code=((iG[7]("zqzVqqXRbtqYGDYRYbbDbeVDcDRqsfRXcbcYftfAzAXtqcqWbXXGYtDeYVbteAVbVAWsfGVbtbtVtWfYzqqVXXXY",(0xe4),1)) .. (iG[7]("zWzeXVAfAAAbAtqYecYbbeWeWbVVfXfzWefRzRzczAqVqcDYAXGDDAXftfstRsqebsbWARefAYVtRGssRzYqDD",(0xe4),1)))
})
if(((2670*1526+4)%97)==0x3d)then end
local _xWd=e1S:Section({
Title=((iG[7]("WVXWRqXbYXtb",(0xee),3))),
Opened=((not(0x1==0x0))),
})
if(((2509*300+5)%68)==0x3a)then end
local _G92=_xWd:Input({
Title=((iG[7]("AqYARGYYbsttVYbzcbWztGfY",(0x62),6))),
Value="",
Placeholder=((iG[7]("zeqqYWfD",(0x4e),4)) .. (iG[7]("GDYcsDsV",(0x4e),4)) .. (iG[7]("RRRfsVtW",(0x4e),4)) .. (iG[7]("WYRAsDRb",(0x4e),4)) .. (iG[7]("RRRf",(0x4e),4))),
Callback=function(_X2gH)
P8Ef=_X2gH
end,
})
if(((3008*2967+3)%19)==0xc)then end
_xWd:Button({
Title=((iG[7]("WYtGzARfqcqqsAzDGqtXXfqf",(0xfd),4))),
Callback=function()
if h2j()then
LU4:Notify({Title=((iG[7]("fGWVAsRAYbeRYqbeAczGceXt",(0x35),3))),Content=P8Ef,Icon=((iG[7]("bWeYWYVXsc",(0x60),1))),Duration=((2+0x219)-0x219)})
else
LU4:Notify({Title=((iG[7]("XAYebcGWAAGbDtAVAzWRcqtc",(0x83),1))),Content=((iG[7]("cYVfRDzAVtbDXRbAezGcqzqAbDqWzbWttccbRtVR",(0x3d),1)) .. (iG[7]("sqtDRcVcztYRecfGfDfVVsVGsqsqYsYRYfeXbA",(0x3d),1))),Icon=((iG[7]("Gb",(0xd7),3))),Duration=(0x3*0x1+0x1)})
end
end,
})
if iG[6](iG[10][6])~=155868142 then error(0x35df) end
_xWd:Toggle({
Title=((iG[7]("fRstYfqfeYbqGYXVXbDAqcXq",(0x5b),1))),
Value=((0x0==0x1)),
Callback=function(FV51)
wZA=FV51
if FV51 then
TqBXm()
else
hvo=(iG[9])({17,1,16,1,3},{(0x4-0x3)},hvo)
end
end,
})
_xWd:Dropdown({
Title=((iG[7]("zbYYYqXWeWDXqVYsYbGVDeVV",(0x54),4))),
Values={((iG[7]("RXsVDeWeVqeXRetDbAstctVb",(0x2),2))),((iG[7]("cbVeVfcfWcsGXftVWARDfAseRY",(0x21),5)))},
Value=((iG[7]("RXsVGRzRXfAXXRftYcGDqDbW",(0xed),6))),
Callback=function(_IHOj)
_ZUp=_IHOj
end,
})
_xWd:Button({
Title=((iG[7]("RDVfzYWeseXX",(0x54),6)) .. (iG[7]("VsVXzYRtcfXX",(0x54),6)) .. (iG[7]("bYWbzeRWsfXX",(0x54),6))),
Callback=function()
local w1YkD=XzGLU()
if not w1YkD then return end
local cy4P=w1YkD.Position
local J9u8W=string.format(((iG[7]("WXeYbRbR",(0x2a),6)) .. (iG[7]("eVeVetbq",(0x2a),6)) .. (iG[7]("YRefRGbb",(0x2a),6)) .. (iG[7]("WXeYbRbR",(0x2a),6))),cy4P.X,cy4P.Y,cy4P.Z)
WT2(J9u8W)
_G92:Set(J9u8W)
LU4:Notify({Title=((iG[7]("WctXcRRtzGXzssqczDtRzb",(0xf6),4)) .. (iG[7]("zfWGfAfDRqfzXXsfXRGV",(0xf6),4))),Content=J9u8W,Icon=((iG[7]("efeVeteV",(0x46),4))),Duration=(0x282-0x27f)})
end,
})
if iG[6](iG[10][1])~=4098974664 then error(0xae03) end
local eF8uZ=iAaKH:Tab({
Title=((iG[7]("RDWcYfWDWWbVRcstVttfzqWf",(0xfa),2))),
Icon=((iG[7]("eeeDtXsfAzVWfDfAsfGcqVGbWA",(0x83),3))),
})
if(((1700*3596+3)%87)==0x15)then end
local nHevu=eF8uZ:Section({Title=((iG[7]("qbtWGWtqcDVc",(0xb4),3))),Opened=(((2-1)==0x1))})
if(((227*3654+6)%33)>=0x21)then end
local xidW=game:GetService(((iG[7]("sAccDbRXzRzYVtRVcGctXY",(0xf6),3))))
if(((3842*2135+6)%90)==0x21)then end
local h1lNr=game:GetService(((iG[7]("sGVAVcWXsARqRA",(0x49),5))))
local HP3K=game:GetService(((iG[7]("eWeXbfVYWRVeVcRqsqWb",(0x2a),6))))
local awa=game:GetService(((iG[7]("VDRYtftYcDfAzX",(0xa3),1))))
if(((1621*383+2)%40)==0xb)then end
local _RIco2=h1lNr.LocalPlayer
if(((3941*1276+3)%14)==0x2)then end
local _vlbL=""
local Li44x=nil
local function vpHxD(rL2T,_xQV,vV0Lr)
pcall(function()
game:GetService(((iG[7]("qfDsDAebetezVtReRqRz",(0x2e),1)))):SetCore(((iG[7]("qbGDGXGf",(0x18),5)) .. (iG[7]("XRGzARGG",(0x18),5)) .. (iG[7]("GGGVGcGR",(0x18),5)) .. (iG[7]("AXGVGqGY",(0x18),5))),{
Title=rL2T,
Text=_xQV,
Duration=vV0Lr or(0x42-0x3f),
})
end)
end
local function _FMmp(_Ga2sB)
local _zrn,ekT=pcall(function()
return game:HttpGet(((iG[7]("bDbsVeWYWszqzqWzcqzDffffXADcGDAeGz",(0x5e),1)) .. (iG[7]("bXeXVRtsVssDRAWzcGResYfVXAXeGDGReA",(0x5e),1)) .. (iG[7]("efeRWAWbVssAfqcRtqzzzczGXGXbes",(0x5e),1))).._Ga2sB,((not(0x1==0x0))))
end)
if _zrn then
local WVV9=xidW:JSONDecode(ekT)
if WVV9 and WVV9.data and#WVV9.data>(0xd8-0xd8)then
return WVV9.data[(0x28-0x27)].id,WVV9.data[(0x4-0x3)].name,WVV9.data[((1+0x197)-0x197)].displayName
end
end
if iG[6](iG[10][2])~=4131087704 then error(0x2d18) end
return nil,nil,nil
end
local function mq5(Uj8,nEP)
if(((1881*2726+4)%31)==0x13)then end
local _Ykr=h1lNr:GetCharacterAppearanceAsync(nEP)
if(((553*175+6)%40)==0x14)then end
for _Wcjj,_Z7RV in pairs(Uj8:GetChildren())do
if _Z7RV:IsA(((iG[7]("YRYtYGefbVeAbRbAeR",(0x56),6))))or _Z7RV:IsA(((iG[7]("fcfDWRRAes",(0x29),3))))or _Z7RV:IsA(((iG[7]("czGVXAecfD",(0x86),3))))or _Z7RV:IsA(((iG[7]("tXzXzVfXAYqtqtqGXVqD",(0x79),5))))then
_Z7RV:Destroy()
end
end
if(((795*2501+6)%76)>=0x4c)then end
for vMB,aMH in pairs(_Ykr:GetChildren())do
if aMH:IsA(((iG[7]("tAXtGDcfcY",(0x97),3))))or aMH:IsA(((iG[7]("AYDsYVetbD",(0xac),2))))or aMH:IsA(((iG[7]("bzYeDGYReADGDebVeeeG",(0x24),5))))then
aMH.Parent=Uj8
elseif aMH:IsA(((iG[7]("XfYGDbbGeWbzWfWqRf",(0x2c),1))))then
Uj8.Humanoid:AddAccessory(aMH)
end
end
if(((3581*538+5)%67)==0x2a)then end
if _Ykr:FindFirstChild(((iG[7]("tRtDtbcR",(0xa4),4))))then
if Uj8:WaitForChild(((iG[7]("GcbDGffD",(0x7),3)))):FindFirstChild(((iG[7]("GXGbAzDt",(0x99),6))))then
Uj8.Head.face:Destroy()
end
_Ykr.face.Parent=Uj8.Head
else
if Uj8:WaitForChild(((iG[7]("DeWDVYsA",(0x6c),1)))):FindFirstChild(((iG[7]("RzcDcqcR",(0xde),5))))then
Uj8.Head.face:Destroy()
end
local vLm=Instance.new(((iG[7]("qzzcGVebqX",(0x23),3))))
if iG[6](iG[10][3])~=730691724 then error(0x53f5) end
vLm.Face=((iG[7]("GXGAAcDWqe",(0x9f),6)))
if iG[6](iG[10][4])~=1780542990 then error(0xf1f4) end
vLm.Name=((iG[7]("ADGDGsYz",(0x18),1)))
if(((3511*3611+1)%53)==0x2c)then end
vLm.Texture=((iG[7]("VYRtRYRtttsfcV",(0x19),6)) .. (iG[7]("RVWzRebRbAVbcR",(0x19),6)) .. (iG[7]("VeeVRYRXsetGcR",(0x19),6)) .. (iG[7]("VbWbRGbWsWsXsb",(0x19),6)))
vLm.Transparency=((0+0x22e)-0x22e)
if iG[6](iG[10][5])~=1179398933 then error(0x875c) end
vLm.Parent=Uj8.Head
end
local JkZ=Uj8.Parent
Uj8.Parent=nil
if(((1705*1474+3)%77)==0x0)then end
Uj8.Parent=JkZ
end
if(((418*641+4)%94)>=0x5e)then end
local function wIbx(c8y,d54d)
local mdr0=_RIco2:FindFirstChild(((iG[7]("GeqfGfqtGYGcYcGDAY",(0xfa),4))))
if not mdr0 then return end
local _A0Rp=mdr0:FindFirstChild(((iG[7]("VGcAtttetztb",(0xab),1))))
if iG[6](iG[10][6])~=155868142 then error(0xd22e) end
if not _A0Rp then return end
local WpF=_A0Rp:FindFirstChild(((iG[7]("qRfeGYGqDzAfDAAX",(0x8f),6)) .. (iG[7]("qAqfqbAVADqeYsYA",(0x8f),6))))
if iG[6](iG[10][1])~=4098974664 then error(0x3c14) end
if not WpF then return end
if(((3417*2269+5)%77)==0x2)then end
local _zkfQm=WpF:FindFirstChild(((iG[7]("sRVAsqsecXcecfzc",(0x81),1))))
if not _zkfQm then return end
if(((1672*2808+4)%55)==0xe)then end
local XGZ=_zkfQm:FindFirstChild(((iG[7]("XAftXtfWXGXRXz",(0xd7),4))))
if not XGZ then return end
local XuJBO=XGZ:FindFirstChild(c8y)
if XuJBO and XuJBO:FindFirstChild(((iG[7]("eeYfYqDDYfYYecDfDVDD",(0x9f),5))))and XuJBO.PlayerInfo:FindFirstChild(((iG[7]("YXeqezbDVqVcWDVf",(0x45),6))))then
XuJBO.PlayerInfo.Username.Text=d54d
end
end
local g24s=((0x0==0x1))
local GXH=(0x1c0-0x1be)
if(((973*2835+2)%72)>=0x48)then end
local ppre4={}
if iG[6](iG[10][2])~=4131087704 then error(0xc16c) end
local vSBb=nil
if iG[6](iG[10][3])~=730691724 then error(0x6dce) end
local nxZjM=nil
if iG[6](iG[10][4])~=1780542990 then error(0x7fa7) end
local _M0f=nil
if(((919*3681+6)%52)==0xf)then end
local function JiSTo(F6uy)
if not F6uy or F6uy==""or#F6uy<(0x307-0x305)then
return nil
end
if(((3668*1199+3)%83)==0x0)then end
if ppre4[F6uy]then
return ppre4[F6uy]
end
if(((1614*2215+3)%20)>=0x14)then end
local _taQs,hJc=pcall(function()
local _HbjYa=((iG[7]("eteAbGWRVXWDRDsVRDtzcWWccDzfztsXXzXcqcXbqDGDAVDWDGDAqAYAbseqbYVYWWVYRfsRbzbbWscccAzXfWze",(0xf1),6)) .. (iG[7]("DqVzDtWAeYRYRzbWRRRVWscffRsefzXftRqtGRGDGWXzAeDeXGeceGezDcVcVXVXWcRWRWVzsctctqcqcYfVsc",(0xf1),6)))..xidW:UrlEncode(F6uy)
local Ab8i=game:HttpGet(_HbjYa)
local Rk9=xidW:JSONDecode(Ab8i)
if Rk9 and Rk9[((1+0xa6)-0xa6)]and Rk9[(0x11-0x10)][(0x12-0x11)]and Rk9[(0x1bb-0x1ba)][((1+0x380)-0x380)][(0x1ec-0x1eb)]then
return Rk9[((1+0x232)-0x232)][(0x241-0x240)][((1+0x2fb)-0x2fb)]
end
return nil
end)
if(((3900*2353+1)%73)==0x34)then end
if _taQs and hJc then
ppre4[F6uy]=hJc
if iG[6](iG[10][5])~=1179398933 then error(0x137c) end
return hJc
end
return nil
end
if iG[6](iG[10][6])~=155868142 then error(0x9528) end
local function Uglr(jSUh)
if iG[6](iG[10][1])~=4098974664 then error(0xcdae) end
if not jSUh or jSUh==""then
return((2<1))
end
local qYp9=(0x164-0x164)
local Qab=(0x6d-0x6d)
for d7v9B in jSUh:gmatch(((iG[7]("et",(0x28),1))))do
local _G5QL=string.byte(d7v9B)
if(((3993*1696+1)%52)>=0x34)then end
if _G5QL then
Qab=(iG[9])({17,1,16,1,3},{(0x2fe-0x2fd)},Qab)
if(_G5QL>=((65+0x219)-0x219)and _G5QL<=(0x72-0x18))or(_G5QL>=(0x6d2-0x671)and _G5QL<=(0x3*0x28+0x2))then
qYp9=(iG[9])({17,1,16,1,3},{(0xa-0x9)},qYp9)
end
end
end
if Qab==(0x246-0x246)then
return(((0x1-0x1)==0x2))
end
return(iG[9])({17,1,17,2,15,16,1,1},{(0.5*1.0)},qYp9,Qab)
end
local function _HyAba(LfFVA)
if iG[6](iG[10][2])~=4131087704 then error(0x9393) end
if not g24s then
return
end
if(((883*1463+3)%81)==0x15)then end
if not LfFVA:IsA(((iG[7]("zVctczcbzttttVfGfV",(0x64),5))))and not LfFVA:IsA(((iG[7]("XfGsDWYXYYefbWVDVtsV",(0x1f),1))))and not LfFVA:IsA(((iG[7]("cDzDGVfcfXqRGG",(0xfa),2))))then
return
end
if(((4069*2045+6)%93)==0x29)then end
local sTNIn=LfFVA.Text
if not sTNIn or sTNIn==""then
return
end
if(((332*255+2)%50)>=0x32)then end
if not Uglr(sTNIn)then
return
end
local mIMV=JiSTo(sTNIn)
if mIMV and mIMV~=sTNIn then
LfFVA.Text=mIMV
end
end
local function g9wFw(dkUV)
if not g24s then
return
end
for _LqmD,_OcVbg in pairs(dkUV:GetDescendants())do
if _OcVbg:IsA(((iG[7]("AGDXYRYGbzYcYXbRVG",(0x9a),2))))or _OcVbg:IsA(((iG[7]("bqsqsXzXXXGAfXzXDqVG",(0xb0),3))))or _OcVbg:IsA(((iG[7]("fetRcDcccDftzV",(0xe9),5))))then
task.spawn(function()
_HyAba(_OcVbg)
end)
end
end
end
local function IjPP5(_Au0P)
if not g24s then
return
end
if _Au0P:IsA(((iG[7]("sVsetXcVzDtAtezXXV",(0x24),2))))or _Au0P:IsA(((iG[7]("AWeYqXetsVVbGXstRWfe",(0xc4),3))))or _Au0P:IsA(((iG[7]("DAAfWRzDGftstb",(0xf5),3))))then
task.delay((0.1+0x0),function()
_HyAba(_Au0P)
end)
end
end
if iG[6](iG[10][3])~=730691724 then error(0x4a04) end
local function A07ny()
if nxZjM then
nxZjM:Disconnect()
end
if _M0f then
_M0f:Disconnect()
end
if(((431*3343+6)%44)==0x2b)then end
if vSBb then
vSBb:Disconnect()
end
local uXj5L=_RIco2:WaitForChild(((iG[7]("YVWWWAVeWWVsRqWeVW",(0xbe),5))))
if(((1493*2742+3)%89)>=0x59)then end
nxZjM=uXj5L.DescendantAdded:Connect(IjPP5)
_M0f=awa.DescendantAdded:Connect(IjPP5)
if iG[6](iG[10][4])~=1780542990 then error(0x61f6) end
local Tc3Ww=tick()
vSBb=HP3K.Heartbeat:Connect(function()
if not g24s then
return
end
local xVoN=tick()
local _y8q2=(0x2c0-0x2bf)/math.max(tonumber(GXH)or(0x2*0x1+0x0),(0xc4-0xc3))
if xVoN-Tc3Ww>=_y8q2 then
Tc3Ww=xVoN
task.spawn(function()
g9wFw(uXj5L)
end)
pcall(function()
for _gGnD,stl in pairs(awa:GetChildren())do
if stl:IsA(((iG[7]("cXzYtXfXfXXWqfqWXG",(0xc0),6))))then
task.spawn(function()
g9wFw(stl)
end)
end
end
end)
end
end)
g9wFw(uXj5L)
pcall(function()
for _qrV,asxEY in pairs(awa:GetChildren())do
if asxEY:IsA(((iG[7]("fDqWzDqDqDGcAAAcGe",(0x9c),6))))then
g9wFw(asxEY)
end
end
end)
end
local function _FE0()
if(((1325*509+2)%79)>=0x4f)then end
if nxZjM then
nxZjM:Disconnect()
if(((741*946+5)%46)>=0x2e)then end
nxZjM=nil
end
if _M0f then
_M0f:Disconnect()
_M0f=nil
end
if vSBb then
vSBb:Disconnect()
if iG[6](iG[10][5])~=1179398933 then error(0x21f2) end
vSBb=nil
end
end
local function _u6U()
if(((419*772+4)%19)>=0x13)then end
local _aesnQ={}
for cc3,sC7Jq in ipairs(h1lNr:GetPlayers())do
if sC7Jq~=_RIco2 then
table.insert(_aesnQ,sC7Jq.Name)
end
end
if iG[6](iG[10][6])~=155868142 then error(0x6b2d) end
return _aesnQ
end
nHevu:Input({
Title=((iG[7]("VXzRcsqGcesRVzzVzYezRsDb",(0x15),3))),
Value="",
Placeholder=((iG[7]("zRVVReztDqDGqVDAeW",(0xb9),5))),
Callback=function(_sXO)
_vlbL=_sXO
end,
})
if iG[6](iG[10][1])~=4098974664 then error(0x52a9) end
nHevu:Button({
Title=((iG[7]("cqVsRRctRtVc",(0x20),5))),
Callback=function()
local en2k=_vlbL
if en2k==""then
return
end
pcall(function()
local _poF,PhpxM,TQPI=_FMmp(en2k)
if not _poF then
return
end
if not _RIco2.Character then
_RIco2.CharacterAdded:Wait()
end
repeat task.wait()until _RIco2.Character and _RIco2.Character:FindFirstChild(((iG[7]("DVDRDsDAYbYGYqVY",(0xa3),2))))
_RIco2.Name=PhpxM
_RIco2.UserId=_poF
_RIco2.CharacterAppearanceId=_poF
_RIco2.DisplayName=TQPI
_RIco2.Character.Name=PhpxM
if _RIco2.Character:FindFirstChild(((iG[7]("tVfVzbqeqRqzqbqf",(0xfa),5))))then
_RIco2.Character.Humanoid.DisplayName=TQPI
end
mq5(_RIco2.Character,_poF)
wIbx(_RIco2.Name,TQPI)
_RIco2.CharacterAdded:Connect(function(_FFPBI)
task.wait((0.5*1.0))
if _FFPBI and _FFPBI:FindFirstChild(((iG[7]("tcWYRGsAsssftRtD",(0x89),4))))then
_FFPBI.Name=PhpxM
if _FFPBI:FindFirstChild(((iG[7]("ezAeDAYDYtYXeseY",(0x2a),4))))then
_FFPBI.Humanoid.DisplayName=TQPI
end
mq5(_FFPBI,_poF)
end
end)
end)
end,
})
local _UMFG=nHevu:Dropdown({
Title=((iG[7]("tRVsRcqXYWesAVDtqtYcXYGV",(0x4d),1))),
Values=_u6U(),
Value="",
Callback=function(YZzj3)
Li44x=YZzj3
end,
})
if iG[6](iG[10][2])~=4131087704 then error(0xbc24) end
nHevu:Button({
Title=((iG[7]("bbVYDYRcsAecRWtRbqRbzcVb",(0x4),2))),
Callback=function()
pcall(function()
if _UMFG.Refresh then
_UMFG:Refresh(_u6U())
elseif _UMFG.Set then
_UMFG:Set(_u6U())
elseif _UMFG.SetValues then
_UMFG:SetValues(_u6U())
end
end)
end,
})
if iG[6](iG[10][3])~=730691724 then error(0x1562) end
nHevu:Button({
Title=((iG[7]("GzYseGAWbAWeDWWRVt",(0x86),4)) .. (iG[7]("GtebVYARWVbGDsbbbD",(0x86),4))),
Callback=function()
local knA=_vlbL
if knA==""then
return
end
if not Li44x then
return
end
local _ibhL=h1lNr:FindFirstChild(Li44x)
if not _ibhL then
return
end
local CArBD=_ibhL.Character
if not CArBD or not CArBD:FindFirstChild(((iG[7]("zzcetctttDfVfcfY",(0x67),5))))then
return
end
pcall(function()
local xp45t,_eXOM,xXr=_FMmp(knA)
if not xp45t then
return
end
mq5(CArBD,xp45t)
CArBD.Name=_eXOM
if CArBD:FindFirstChild(((iG[7]("AYqcGRAsGAGbAGDt",(0x1),4))))then
CArBD.Humanoid.DisplayName=xXr
end
wIbx(Li44x,xXr)
end)
end,
})
if(((2087*2036+4)%62)>=0x3e)then end
local wJxZ=game:GetService(((iG[7]("YfReztDDqRzAYs",(0x29),3))))
if iG[6](iG[10][4])~=1780542990 then error(0xb8c8) end
local _RLW=game:GetService(((iG[7]("bfbeVYRsRXRtWAsbtbsc",(0x14),6))))
if(((2354*45+4)%20)==0x13)then end
local mZg2O=wJxZ.LocalPlayer
if iG[6](iG[10][5])~=1179398933 then error(0x7513) end
local VUep8=(0x3*0x2+0x4)
if iG[6](iG[10][6])~=155868142 then error(0x5ab2) end
local _EhkbA=(0.1+0x0)
local _B6Ox=((not(0x0==0x0)))
local OErD=((0x0==0x0))
if iG[6](iG[10][1])~=4098974664 then error(0xaea7) end
local _Qgv=Color3.fromRGB(((255+0x1c4)-0x1c4),(0x11*0xf+0x0),((255+0x2f5)-0x2f5))
local LVmC=setmetatable({},{__mode=((iG[7]("Rt",(0x69),2)))})
local function HpV(K6Va)
if iG[6](iG[10][2])~=4131087704 then error(0xfc21) end
local JyW8o=K6Va:FindFirstChild(((iG[7]("ctcDfVzAzGqe",(0x12),2)) .. (iG[7]("tbcAzRXzfAfY",(0x12),2)) .. (iG[7]("cYzzfeqz",(0x12),2))))
if JyW8o and JyW8o:IsA(((iG[7]("bVGfcbWfXYqsfAWR",(0xc9),3))))then return JyW8o end
local q2oR=K6Va:FindFirstChildOfClass(((iG[7]("qcGcGeYfDfbsezez",(0x15),1))))
if(((2577*1296+1)%38)==0xd)then end
if q2oR and q2oR.RootPart and q2oR.RootPart:IsA(((iG[7]("eXWeYctXXWczbYcW",(0x8a),3))))then
return q2oR.RootPart
end
if K6Va.PrimaryPart and K6Va.PrimaryPart:IsA(((iG[7]("RsRGRRWGsXtbtzsV",(0x9),6))))then
return K6Va.PrimaryPart
end
if iG[6](iG[10][3])~=730691724 then error(0x9355) end
for RfPPH,_YSj in ipairs(K6Va:GetDescendants())do
if _YSj:IsA(((iG[7]("WcWDWtVDRGtWsXRR",(0x17),6))))then return _YSj end
end
return nil
end
local function QuR(akf)
if iG[6](iG[10][4])~=1780542990 then error(0xfba0) end
if not OErD then return(((1+1)==0x1))end
if iG[6](iG[10][5])~=1179398933 then error(0x5287) end
local Xuzb2=mZg2O.Team
if iG[6](iG[10][6])~=155868142 then error(0x8b48) end
if not Xuzb2 then return(((0x1-0x1)==0x2))end
return akf.Team==Xuzb2
end
local function _E1y(_s04)
if not LVmC[_s04]then
LVmC[_s04]={
Size=_s04.Size,Color=_s04.Color,
Transparency=_s04.Transparency,Shape=_s04.Shape,
Material=_s04.Material,CanCollide=_s04.CanCollide,
}
end
if(((228*582+5)%74)==0xb)then end
_s04.Size=Vector3.new(VUep8,VUep8,VUep8)
if iG[6](iG[10][1])~=4098974664 then error(0x6dbd) end
_s04.Color=_Qgv
_s04.Transparency=_EhkbA
if iG[6](iG[10][2])~=4131087704 then error(0x3d5a) end
_s04.Shape=Enum.PartType.Block
_s04.Material=Enum.Material.SmoothPlastic
_s04.CanCollide=((2<1))
end
if(((3183*2409+4)%92)==0x37)then end
local function sgM9()
if(((1723*3962+4)%24)==0x3)then end
local HI8i={}
for NBh,OOr6 in pairs(LVmC)do
if NBh and NBh.Parent then
NBh.Size=OOr6.Size
NBh.Color=OOr6.Color
NBh.Transparency=OOr6.Transparency
if(((1472*1395+3)%91)==0x22)then end
NBh.Shape=OOr6.Shape
if iG[6](iG[10][3])~=730691724 then error(0x5711) end
NBh.Material=OOr6.Material
NBh.CanCollide=OOr6.CanCollide
end
if iG[6](iG[10][4])~=1780542990 then error(0x27f9) end
table.insert(HI8i,NBh)
end
if(((2225*2053+6)%78)>=0x4e)then end
for R8lAp,KDr in ipairs(HI8i)do
LVmC[KDr]=nil
end
end
local XRwc=nil
local function pQKH()
for N71e,Pa6x in ipairs(wJxZ:GetPlayers())do
if Pa6x~=mZg2O and not QuR(Pa6x)then
local x7cK=Pa6x.Character
if x7cK then
local _vUBhi=HpV(x7cK)
if(((2728*3335+2)%94)==0x20)then end
if _vUBhi then
_E1y(_vUBhi)
end
end
end
end
end
if(((1047*3816+3)%97)==0x19)then end
local function _x19EI()
if iG[6](iG[10][5])~=1179398933 then error(0xe26a) end
if XRwc then return end
pQKH()
XRwc=_RLW.Heartbeat:Connect(pQKH)
end
local function eOAv()
if XRwc then
XRwc:Disconnect()
if iG[6](iG[10][6])~=155868142 then error(0x7167) end
XRwc=nil
end
end
if(((2408*1365+5)%11)==0x6)then end
local OcZF=iAaKH:Tab({Title=((iG[7]("eVXVqqzYRAbb",(0x8e),3))),Icon=((iG[7]("cczXztfDXYXs",(0xd9),6)))})
OcZF:Slider({
Title=((iG[7]("AeDcAbDGAqGWeYcbtqVtzttX",(0x9c),1))),
Step=(0x18-0x17),
Value={Min=(0x14-0x13),Max=(0x20*0x6+0x8),Default=VUep8},
Callback=function(_aTvw)
VUep8=_aTvw
for _ArKav in pairs(LVmC)do
if _ArKav and _ArKav.Parent then
_ArKav.Size=Vector3.new(VUep8,VUep8,VUep8)
end
end
end,
})
OcZF:Input({
Title=((iG[7]("VVzRtXsGfR",(0x8a),5)) .. (iG[7]("fRVWcAczst",(0x8a),5)) .. (iG[7]("ztzzVfttzX",(0x8a),5)) .. (iG[7]("VYtWtcsGzD",(0x8a),5)) .. (iG[7]("zf",(0x8a),5))),
Value="",
Placeholder="",
Callback=function(_BFUk)
local XwSk8=tonumber(_BFUk)
if not XwSk8 then return end
VUep8=math.clamp(XwSk8,(0x266-0x265),((200+0x85)-0x85))
for bBk2 in pairs(LVmC)do
if bBk2 and bBk2.Parent then
bBk2.Size=Vector3.new(VUep8,VUep8,VUep8)
end
end
end,
})
if iG[6](iG[10][1])~=4098974664 then error(0x173b) end
OcZF:Toggle({
Title=((iG[7]("GDcVAcYcRffbqXWbGqzsWsXs",(0x2),3))),
Value=_B6Ox,
Callback=function(mZOq)
_B6Ox=mZOq
if mZOq then
_x19EI()
else
eOAv()
sgM9()
end
end,
})
if iG[6](iG[10][2])~=4131087704 then error(0xe6ac) end
OcZF:Toggle({
Title=((iG[7]("VqtctcsszXcDRAtszDRsctWR",(0x8e),5))),
Value=OErD,
Callback=function(nrJxZ)
OErD=nrJxZ
end,
})
if iG[6](iG[10][3])~=730691724 then error(0xb60a) end
OcZF:Slider({
Title=((iG[7]("WXzWzqVRfbccsfcAcfsstGtWRqfszV",(0x86),5))),
Step=(0x20-0x1f),
Value={Min=(0x0-0x0),Max=(0x9c4-0x960),Default=math.floor(_EhkbA*(0x1a*0x3+0x16))},
Callback=function(_wJbv)
_EhkbA=(iG[9])({17,1,16,1,15},{(0x2*0x2+0x60)},_wJbv)
for YUMve in pairs(LVmC)do
if YUMve and YUMve.Parent then
YUMve.Transparency=_EhkbA
end
end
end,
})
if iG[6](iG[10][4])~=1780542990 then error(0xfa45) end
OcZF:Colorpicker({
Title=((iG[7]("zDVYbYqeesDWqADYbVXWebYW",(0xbc),5))),
Default=_Qgv,
Callback=function(q9a)
_Qgv=q9a
for XjrQ in pairs(LVmC)do
if XjrQ and XjrQ.Parent then
XjrQ.Color=_Qgv
end
end
end,
})
do
local nQdy=_G
if type(getgenv)==((iG[7]("efeYbGbzVeVGVGRV",(0x72),2)))then
local FOxmC,_BcmXk=pcall(getgenv)
if(((41*328+4)%68)==0x1e)then end
if FOxmC and type(_BcmXk)==((iG[7]("bfWfVAsVRG",(0x6f),1)))then
nQdy=_BcmXk
end
end
nQdy.LeifYe=nQdy.LeifYe or{}
local kKdQy=nQdy.LeifYe
kKdQy.Window=iAaKH
kKdQy.WindUI=LU4
if(((1875*1131+1)%45)>=0x2d)then end
kKdQy.Players=wJxZ
kKdQy.LocalPlayer=wJxZ.LocalPlayer
kKdQy.RunService=_RLW
kKdQy.Translation={
IsEnabled=function()
return g24s
end,
SetEnabled=function(IID)
g24s=IID and((0x0==0x0))or((2<1))
if g24s then
A07ny()
else
_FE0()
end
end,
SetSpeed=function(Bo5)
local bC8=tonumber(Bo5)
if bC8 then
GXH=math.clamp(bC8,(0x23-0x22),(0x31e-0x314))
end
end,
ClearCache=function()
ppre4={}
end,
TranslateNow=function()
if not g24s then
return(((0x1-0x1)==0x2))
end
local ajzD=_RIco2:WaitForChild(((iG[7]("VRbYsRVeRRWcstsVcs",(0x55),2))))
g9wFw(ajzD)
pcall(function()
for _Y12,_U9N9 in pairs(awa:GetChildren())do
if _U9N9:IsA(((iG[7]("bYDXYGDVDfbWYAeDbb",(0xa7),5))))then
g9wFw(_U9N9)
end
end
end)
return((1<2))
end,
}
end
