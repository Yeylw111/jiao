--[[ This file is protected by ylw ]]
local sby={}
sby[1],sby[2],sby[3]=string.byte,string.char,table.concat
sby[4]=(function()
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
sby[6]=function(s)
local h=0
for i=1,#s do h=(h*131+sby[1](s,i))%0x100000000 end
return h%0x100000000
end
sby[5]={}
do local t="DYXcVqWGfRAtezsb" for i=1,#t do sby[5][sby[1](t,i)]=i-1 end end
sby[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=sby[2](sby[4](sby[5][sby[1](s,i*2-1)]*16+sby[5][sby[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=sby[2]((sby[5][sby[1](s,i*2-1)]*16+sby[5][sby[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=sby[4](sby[5][sby[1](s,i*2-1)]*16+sby[5][sby[1](s,i*2)],(k*j)%256) o[j]=sby[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=sby[2]((sby[5][sby[1](s,i*2-1)]*16+sby[5][sby[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=sby[2](sby[4](sby[5][sby[1](s,i*2-1)]*16+sby[5][sby[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=sby[5][sby[1](s,i*2-1)]*16+sby[5][sby[1](s,i*2)] o[j]=sby[2]((255-((e-(k+j*9)%256))%256)) end
end
return sby[3](o)
end
sby[9]=function(w8P,MWw,...)
local _A2Q={}
local _GI=0
local q3={...}
local CUE=1
while CUE<=#w8P do
local Q4=w8P[CUE]
if Q4==14 then CUE=CUE+1 _GI=_GI+1 _A2Q[_GI]=MWw[w8P[CUE]]
elseif Q4==8 then CUE=CUE+1 _GI=_GI+1 _A2Q[_GI]=q3[w8P[CUE]]
elseif Q4==17 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]+_A2Q[_GI+1]
elseif Q4==13 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]-_A2Q[_GI+1]
elseif Q4==3 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]*_A2Q[_GI+1]
elseif Q4==18 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]/_A2Q[_GI+1]
elseif Q4==10 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]%_A2Q[_GI+1]
elseif Q4==4 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]//_A2Q[_GI+1]
elseif Q4==5 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]^_A2Q[_GI+1]
elseif Q4==12 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI].._A2Q[_GI+1]
elseif Q4==9 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]==_A2Q[_GI+1]
elseif Q4==16 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]~=_A2Q[_GI+1]
elseif Q4==11 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]<_A2Q[_GI+1]
elseif Q4==19 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]<=_A2Q[_GI+1]
elseif Q4==2 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]>_A2Q[_GI+1]
elseif Q4==6 then _GI=_GI-1 _A2Q[_GI]=_A2Q[_GI]>=_A2Q[_GI+1]
elseif Q4==7 then _A2Q[_GI]=-_A2Q[_GI]
elseif Q4==1 then _A2Q[_GI]=not _A2Q[_GI]
elseif Q4==15 then _A2Q[_GI]=#_A2Q[_GI]
end
CUE=CUE+1
end
return _A2Q[_GI]
end
do
local ok3,b=pcall(function() return sby[1]("A",1)==65 and sby[2](66)=="B" and sby[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6d19) end
end
sby[10]={"77d50703c9ce8e497b6cf7ab","ed57eb6a9378099343dd26eb9","ceddb07b078dc2f3f3fb857","860672a6065937773ff9b8ae9538","d401c82208ab4"}
if sby[6](sby[10][1])~=2050282867 or sby[6](sby[10][2])~=3370614890 or sby[6](sby[10][3])~=2048265731 or sby[6](sby[10][4])~=4099076799 or sby[6](sby[10][5])~=3787874593 then error(0x9bfe) end
sby[11]=loadstring or load
local _tkOXg=(sby[11])(game:HttpGet(((sby[7]("cfYeXDDtDzDWcWsVbYzGYYDfbVtXAeRbRWRR",(0xf9),6)) .. (sby[7]("cqcfqRYXDGDAcWsGsVsVeeeRtbeXAAAsRGfe",(0xf9),6)) .. (sby[7]("cWcDXcYGVGbAbsbWsDYAYcDfbzbVstReRsff",(0xf9),6)) .. (sby[7]("DtbsbRcWszsRsfzcDfeDtettAWztfs",(0xf9),6)))))()
if(((3344*367+2)%91)==0x57)then end
local jb8=_tkOXg:CreateWindow({
Title=((sby[7]("RYYcVGWXqqzVfq",(0x41),3))),
Icon=((sby[7]("AcbqbqtW",(0xe1),3))),
Author=((sby[7]("WVWADDqVqWcD",(0xf9),1))),
Folder=((sby[7]("fADzqWGWqAzsfD",(0x44),3))),
Background=((sby[7]("XRcDcccAcsWAGeGRcscqXtDAYDDAVqDzYsYRqfXcYfbRsbbYtftztstzbbbYbAbYfszWeWzzfXeXzWzDeARczG",(0x1f),5)) .. (sby[7]("XVXqXccRWXczcXcbcGGccWDbDVDbDscYYqYtDDYVYYsbsXsXzWtztfAtAcAfAsAGRRRDRXRRRbfRRzeWzGzt",(0x1f),5))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0xb*0x34+0x8),(0x1f7-0x2b)),
Transparency=(0.0+0x1-0x1),
Theme=((sby[7]("sszssWbA",(0x36),6))),
SideBarWidth=((200+0x158)-0x158),
ScrollBarEnabled=(((2-1)==0x1)),
})
local TD9=jb8.UIElements.Main
if(((847*2411+4)%42)==0x16)then end
if TD9 then
local Z8J=Instance.new(((sby[7]("qWRWtWVGeGRqqVtq",(0xe0),3))))
Z8J.Name=((sby[7]("ADeqeRtVRztRtXAAAYRW",(0x9d),4)))
if(((858*2737+2)%77)==0x13)then end
Z8J.Thickness=(1.5*1.0)
Z8J.Color=Color3.fromRGB(((60+0x35a)-0x35a),((150+0x15b)-0x15b),(0x42*0x2+0x7b))
Z8J.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local xAGV9=Instance.new(((sby[7]("GzGAGAWzWRWcVRWtWDVt",(0x98),6))))
xAGV9.Name=((sby[7]("VzVDcDXzXYYGXYsbDWDbbbes",(0x85),2)))
xAGV9.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x13d-0x13d),Color3.fromRGB((0xd48-0xc80),(0x3d1-0x2e6),(0x1ee1-0x1de2))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x2c*0x2+0x20),(0x128e-0x11d0),(0x34f-0x250))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x8*0x2+0x18),(0x32*0x2+0x1e),(0x79*0x2+0xd))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x6*0x3+0x2),(0x230-0x1ea),((200+0x1d6)-0x1d6))),
ColorSequenceKeypoint.new((0x192-0x191),Color3.fromRGB((0x8*0x1+0x0),(0x231-0x21d),(0x3*0x14+0x0)))
})
if(((1927*1586+6)%65)>=0x41)then end
xAGV9.Enabled=((0x0==0x0))
if(((4074*2919+4)%23)==0x16)then end
xAGV9.Offset=Vector2.new((0x265-0x265),((0+0x228)-0x228))
Z8J.Parent=TD9
if(((1240*4034+5)%69)==0x32)then end
xAGV9.Parent=Z8J
if sby[6](sby[10][1])~=2050282867 then error(0x5123) end
task.spawn(function()
local Nrnbx=(0xf*0x2+0xa)
while TD9 and TD9.Parent do
task.wait((0.01*1.0))
xAGV9.Rotation=(xAGV9.Rotation+Nrnbx*(0.1+0x0))%(0x5a0-0x438)
end
end)
end
if sby[6](sby[10][2])~=3370614890 then error(0xb137) end
jb8:EditOpenButton({
Title=((sby[7]("sXbWbqszAXzWzz",(0x65),4))),
Icon="",
CornerRadius=UDim.new(((0+0xc)-0xc),(0x6*0x2+0x4)),
StrokeThickness=(0x21c-0x21a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x53-0x53),Color3.fromRGB((0x12*0xb+0x2),(0x36*0x2+0x7f),(0x27*0x2+0xb1))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x11*0x5+0x5),(0x11e-0x74),(0x46a-0x36b))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x49-0x2b),(0xb2c-0xabe),((255+0x303)-0x303))),
ColorSequenceKeypoint.new((0x187-0x186),Color3.fromRGB((0x2*0x2+0x6),(0xc*0x2+0x6),(0x320-0x2d0)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
jb8:Tag({
Title=((sby[7]("XWDbesDsXDtq",(0x93),6)) .. (sby[7]("YXYYzYDWDDtW",(0x93),6)) .. (sby[7]("YbcYebbqsetq",(0x93),6))),
Color=Color3.fromHex(((sby[7]("RXRefVfsGWfDqW",(0x2c),2))))
})
jb8:Tag({
Title=((sby[7]("WcDRYqDsWbGVWRGe",(0x99),5))),
Color=Color3.fromHex(((sby[7]("qqeqzWztsefGbV",(0x69),1))))
})
if(((1199*831+2)%51)>=0x33)then end
jb8:Tag({
Title=((sby[7]("WRXVcqqWVRVDceGDVXsfRRAbYXYq",(0x7f),1)))..os.date(((sby[7]("testtAAzbDAtRszf",(0x64),4)))),
Color=Color3.fromHex(((sby[7]("WRqzqVVzqDVWqX",(0x6d),6))))
})
local YaQTT=jb8:Tab({
Title=((sby[7]("DqGzqzDAGRVXYDGzqGYtRDfs",(0xf0),5))),
Icon=((sby[7]("YcDebsbV",(0x8b),2))),
})
if sby[6](sby[10][3])~=2048265731 then error(0xa5d8) end
local XG7J2=YaQTT:Section({Title=((sby[7]("YWXAXRXYzWDAYYeG",(0x31),4)) .. (sby[7]("XDbWssstsVsYzAzz",(0x31),4))),Opened=(((0x1+0x0)==0x1))})
XG7J2:Paragraph({
Title=((sby[7]("bbYcYXDA",(0x48),4)) .. (sby[7]("zcDGDseV",(0x48),4)) .. (sby[7]("DRzbzGzV",(0x48),4)) .. (sby[7]("sYzszGzA",(0x48),4))),
Desc=((sby[7]("RzcsVWfRbReDsR",(0x87),2)) .. (sby[7]("qVRWqXcefYcWYf",(0x87),2)) .. (sby[7]("VVcfRcVfVYGAcY",(0x87),2))),
Image=((sby[7]("AWAVAXRW",(0xbb),4))),
ImageSize=(0x28*0x1+0x0),
})
local XG7J2=YaQTT:Section({Title=((sby[7]("tGVqDADGsDYb",(0xdb),3)) .. (sby[7]("XYAqGbbVtVfz",(0xdb),3)) .. (sby[7]("cbGctqcR",(0xdb),3))),Opened=((0x0==0x1))})
if sby[6](sby[10][4])~=4099076799 then error(0xb892) end
XG7J2:Paragraph({
Title=((sby[7]("bGDtDADXtGst",(0x50),4)) .. (sby[7]("YDeWbGezeqeX",(0x50),4)) .. (sby[7]("zRzWebzY",(0x50),4))),
Desc=((sby[7]("AtGbqARtVecYfXVXXtWsYtbsqtDXbYVcsbDeXzRbWWfb",(0x2d),2)) .. (sby[7]("GGAqGXcVRXXVqqGAYfXVWGXRDtqXbzYzcbbbsYXfeYbY",(0x2d),2)) .. (sby[7]("VYVGRYqzXWGzcfYYWfcVXzqDeXfRtXGDsAebXDec",(0x2d),2))),
Image=((sby[7]("eWeVzWAX",(0x93),1))),
ImageSize=(0x309-0x2e1),
})
if(((81*1565+1)%26)==0x11)then end
local XG7J2=YaQTT:Section({Title=((sby[7]("qXWWWqqz",(0xf5),4)) .. (sby[7]("XWqAWYYG",(0xf5),4)) .. (sby[7]("qecXXAXG",(0xf5),4)) .. (sby[7]("cVcYXAXt",(0xf5),4))),Opened=((not(0x0==0x0)))})
if(((202*1139+3)%79)==0x5)then end
XG7J2:Paragraph({
Title=((sby[7]("zXDDVRWDfsbfAXts",(0x7a),3)) .. (sby[7]("RctVzbfDstfesGYb",(0x7a),3))),
Desc=((sby[7]("AVXRqfszfYAsbRARAAbbfVffeAtYfGeqfzAAYqWcYDWc",(0xfe),5)) .. (sby[7]("YAfbAVszAVffbftsRtbXtXAYDcGzDXGYetfzRtzzRbtc",(0xfe),5)) .. (sby[7]("YRRsffszfYAbbVfztbbbRXAAeAAWtcetttRAzDtXRtzW",(0xfe),5)) .. (sby[7]("VXtbseRbAqsGtcfecGVYcWGzeWtttReAfbtqzYfVRtzG",(0xfe),5)) .. (sby[7]("GbfcsDfXRVsWRXARcGVYcWGzeWAefYetttfRzDtVts",(0xfe),5))),
Image=((sby[7]("bYezzzzt",(0x8a),1))),
ImageSize=(0x1e0-0x1b8),
})
local XG7J2=YaQTT:Section({Title=((sby[7]("YGXtXAXXzGDtYXef",(0x30),4)) .. (sby[7]("XYbGsbsesqsXztzt",(0x30),4))),Opened=((not(0x0==0x0)))})
if sby[6](sby[10][5])~=3787874593 then error(0x63e5) end
XG7J2:Paragraph({
Title=((sby[7]("VVqfqGVb",(0x3),4)) .. (sby[7]("YfVeqcDR",(0x3),4)) .. (sby[7]("VsXVYeYR",(0x3),4)) .. (sby[7]("XWXcYeYe",(0x3),4))),
Desc=((sby[7]("GqVWcbWcYVbGVttefcAe",(0x4a),2)) .. (sby[7]("XWYqWGYccDqYebzVDDsA",(0x4a),2)) .. (sby[7]("VVXVWGbsDDqqecfAtcGY",(0x4a),2)) .. (sby[7]("VzVfWADtXYqXecfAtcGY",(0x4a),2)) .. (sby[7]("YYDRWtYtcDqYecfAtcGY",(0x4a),2))),
Image=((sby[7]("zssDqXDV",(0x62),3))),
ImageSize=(0x13*0x2+0x2),
})
local XG7J2=YaQTT:Section({Title=((sby[7]("YYDqDADD",(0xad),5)) .. (sby[7]("GzcRDWVW",(0xad),5)) .. (sby[7]("DtqYVzqW",(0xad),5)) .. (sby[7]("GcqDVzqV",(0xad),5))),Opened=((2<1))})
if sby[6](sby[10][1])~=2050282867 then error(0x59fc) end
XG7J2:Paragraph({
Title=((sby[7]("XVcfcGXb",(0x23),4)) .. (sby[7]("bfXeccsR",(0x23),4)) .. (sby[7]("XsDVbebR",(0x23),4)) .. (sby[7]("DWDcbebt",(0x23),4))),
Desc=((sby[7]("fcGcWssczbRbtzbYfXAAzcWGRttqVtDAbcsVzsqRWXDbcAqfbYVcXczfXfDqteGAWcqqVseWzYGbeqAVWcfqtXVRDqsssYzRGDVeDfcfYbsbVGXfzXYzDftfbWDfRzqAVccGXstbAbqsADGAVqWbfcXGqtGqDtqsVebYcRDszRbeXVtzsDDRAXqsVGcecXtzAcWcfVfGVfWtRcXAWRfDDsestGAcXAXWzefYbbYstfzRzGReqRVXXbzGtDWGAcGsVzfRRbXzfeWWYqzXttARqDXRsDYebGeWbcbqAAeeeYfbVtcVXceRAXqRRqGDcbRqRYXDGXcGDfeVAzRzWYVeqDVDVDXAYbYGWYYcDtDqstDDXtYVDqRVfccRzezcsceetscDqAbYcsDRzVXbYRtRszzWAYVVqcceXbzcebqsAeGzVcfcRRXGWbqcDeWGXzbXtYRAfsYAbDtqbcbRAVzbszfRzfeDWzszYWzzDbGsfVXbVsVqYYqDqzbRGfAYWfRADtsttGbfsARtzbtqGAAAARWRReAsVeezbWtz",(0x10),6)) .. (sby[7]("etDRDtAbDteeRWsztcGfAbtXWDYeDqbRssRqqVYbqDVWDcqbVRsRYeczesfeGqWAqssDsWRYtXzzGWRReGqRtWGWVDftfeXYsYeAtWtVXccfsWVXXbeADRbcAszVzcRqtesqGAcWYbDeDRGcWbcRWVqqXDVeqGDqcVczsAYqcceeftGVWXqssWeDRDtAetGYcYYADRDVGcffcWGAfYYAczcXDDqecGsVAYfAGAGVYDDtAWbYsRfteXtYWbeeftqWAXGRcRbWzbzDeRfcGRcRccsRqWVeRcGeWsWWsDbeRWeAAsGtcRXXYqDeRRffcsfbqfXVqcWVDfVbVRseARRXfWGeYcYeAAstDYfbtXzqGftcRYqsYRDXbGseGcGYYsGRVXDDqAqWsqcqYsezbqDDtDWsqGVcVXetezGYeeeWqVfAAWcRWcWtXXzseGtVtXcXcfscXDXteGDcbcAeesbRRXttzAGWccYeDADGRGRscGWzWGYzWzWXDYXAYssGAcfeGtGGbGbzAfsqbDfeeftfGYtYRGqGRsGGctbf",(0x10),6)) .. (sby[7]("XzbftAsVbXRzqtVVcXXeeDtYWDfcRzVVRYqRXGVsVVDbVYXAbqqDDbzAYcbVttGAWcqXVttezYGbeceAWctbRRVfRzWYXesAzcecttcsXcbDXVYszVYDbctGYXDGRsqAVccVXtAsRcWDRVfsVVRAfXXRfqWfDAqtXWbYXRDRzqbGbAteGRWXqVVAsWsqGAtbeGWcDsDtGXRzcWqRfGYRqWVXbbVzXVsVAYfAGzGXXRXtYWYDccqDsbsbsRDAXcDeDDbVGGGzXfWqGDDeVfcfbYVAYqzGXXYttestsYRbzXbcfVVXXtXDYcAzAzVWWffWXAsfzYtztAGqGXWAqAADfRGWGXDGzWAqeGzVfftGezWbXtYVDXbzGbWVcYWqqbYqWVqbbRXXXfzbRtfVGcWzssbqRezAsqfVAbAVWReqRbVsRVRqcVbDzReReXqVcWbqcXcVzfDzDRtbWAWXqfbYeAfGtzeDWzXAYcDVbeRYWccDVeWcYXzDtRAtAXYWYqzqDDYztfDqbXRzqtVVcGXzAbtzWDteGtVWWWWV",(0x10),6))),
Image=((sby[7]("XtcRcbcc",(0x25),5))),
ImageSize=(0x578-0x550),
})
local XG7J2=YaQTT:Section({Title=((sby[7]("XXcWcqXzsXYWYzzc",(0x25),4)) .. (sby[7]("XeDXbAbGbDszsWsc",(0x25),4))),Opened=(((1+1)==0x1))})
XG7J2:Paragraph({
Title=((sby[7]("eRszsXsftYezbXtA",(0xc1),5)) .. (sby[7]("zctRAqtstbAVtRAt",(0xc1),5))),
Desc=((sby[7]("DAVtfDqDGDbqsYzXsfYf",(0xad),3)) .. (sby[7]("ztVtAXscqDtVDWtXqfeV",(0xad),3)) .. (sby[7]("RRDbbWqDzVYbeeDzcVDq",(0xad),3))),
Image=((sby[7]("stbRbbbc",(0x45),5))),
ImageSize=(0xb*0x2+0x12),
})
local XG7J2=YaQTT:Section({Title=((sby[7]("zDeezbAq",(0x8f),1)) .. (sby[7]("tebDzcsc",(0x8f),1)) .. (sby[7]("eARfRfbc",(0x8f),1)) .. (sby[7]("tXRRRfbc",(0x8f),1))),Opened=((not(0x0==0x0)))})
XG7J2:Paragraph({
Title=((sby[7]("YcDRYDsDtcbR",(0x52),1)) .. (sby[7]("cAVeXbtGtzRD",(0x52),1)) .. (sby[7]("GYqeqGtW",(0x52),1))),
Desc=((sby[7]("AVWcVefbceYbGe",(0x8d),2)) .. (sby[7]("VzRecbWqfGcsVY",(0x8d),2)) .. (sby[7]("WARzzDXeqAfDXq",(0x8d),2)) .. (sby[7]("WqqtRqcGWYfccW",(0x8d),2)) .. (sby[7]("cfWeRfqfVRGR",(0x8d),2))),
Image=((sby[7]("qAqfqWVA",(0x7),4))),
ImageSize=(0x12d-0x105),
})
if(((3320*1050+6)%93)==0x22)then end
local NFbz2=jb8:Tab({
Title=((sby[7]("VDfcYXVGeqqY",(0x1f),3))),
Icon=((sby[7]("DqbYzbzt",(0x47),6))),
})
local xYq=NFbz2:Section({Title=((sby[7]("VDXzYfVADtcAqcDqYeXWVXWR",(0xd1),5))),Opened=((not(0x1==0x0)))})
if(((2601*218+5)%95)==0x16)then end
xYq:Paragraph({
Title=((sby[7]("YRDGDzAzDtbbWDDzXGVGYXzzcc",(0x47),2))),
Desc=((sby[7]("DeDWbbDDbGbXsqetzssssG",(0x8f),2)) .. (sby[7]("YWGRfeAssDzRzXetzVzVeb",(0x8f),2)) .. (sby[7]("YVDfDYbbbDssstztzqestW",(0x8f),2))),
Image=((sby[7]("WDWtGsWe",(0x89),5))),
ImageSize=(0x12f-0x107),
})
xYq:Paragraph({
Title=((sby[7]("AWbtzAAReWzbtcebsztGbWzD",(0xa0),5))),
Desc=os.date(((sby[7]("XsqzXeYbWXYzYDVA",(0xf2),4)))),
Image=((sby[7]("tDfYfYRbWRGDVDqe",(0xc6),1))),
ImageSize=(0x4b0-0x492),
})
xYq:Button({
Title=((sby[7]("AVGqeVGefbtYGRVVRActVtfq",(0x99),2))),
Desc=((sby[7]("XfGVqscc",(0x65),5)) .. (sby[7]("VqWWcWqs",(0x65),5)) .. (sby[7]("GzcqqAGe",(0x65),5)) .. (sby[7]("XqWVWGcD",(0x65),5)) .. (sby[7]("qDWb",(0x65),5))),
Callback=function()
setclipboard(((sby[7]("tsAcAqAYAsAsRRRGRVRX",(0xc6),5))))
_tkOXg:Notify({
Title=((sby[7]("fszRecRYzcbGRfDfcq",(0xb4),5))),
Content=((sby[7]("qDDVYRXqVe",(0xda),5)) .. (sby[7]("DDqqDYqAbX",(0xda),5)) .. (sby[7]("fWfAfVbqbc",(0xda),5)) .. (sby[7]("fbfRfsbf",(0xda),5))),
Icon=((sby[7]("DRYDDeYD",(0x55),4))),
Duration=(0x379-0x376),
})
end,
})
xYq:Button({
Title=((sby[7]("cGXAtWbWcssV",(0xba),3)) .. (sby[7]("DVAAWWsGAbbV",(0xba),3)) .. (sby[7]("zRYDGDWYAb",(0xba),3))),
Desc=((sby[7]("btqYbXDXce",(0x50),2)) .. (sby[7]("qfYeszVcDz",(0x50),2)) .. (sby[7]("XGXDVzDfsD",(0x50),2)) .. (sby[7]("XVbtcz",(0x50),2))),
Callback=function()
setclipboard(((sby[7]("WVWqqsqtVsVRVcVGVDcV",(0xca),4))))
_tkOXg:Notify({
Title=((sby[7]("XeGtGzcGGYqqcsqWqG",(0xe3),5))),
Content=((sby[7]("RRczYbWsDR",(0x3d),5)) .. (sby[7]("bfzYWWDRcs",(0x3d),5)) .. (sby[7]("RXceYRtqtD",(0x3d),5)) .. (sby[7]("VAtRtXtGtR",(0x3d),5)) .. (sby[7]("VVtGtc",(0x3d),5))),
Icon=((sby[7]("YRDRDYss",(0x84),2))),
Duration=((3+0x30f)-0x30f),
})
end,
})
if sby[6](sby[10][2])~=3370614890 then error(0xba90) end
local stdEc=jb8:Tab({
Title=((sby[7]("VGRDRWfefeee",(0xb2),3))),
Icon=((sby[7]("bsbzbVsW",(0xc4),5))),
})
local Aoxd,dN7Qv,ZYU,yVRLe,ovqP,_IObuQ,WwICX,e568g
do
local _LSW=19044
while _LSW~=29630 do
if _LSW==19044 then
Aoxd=game:GetService(((sby[7]("eqbVbAsGeVzWzV",(0xc9),5))))
_LSW=25607
elseif _LSW==25607 then
dN7Qv=game:GetService(((sby[7]("tWzVefAftqtzteAARbRe",(0x97),4))))
_LSW=30289
elseif _LSW==30289 then
ZYU=Aoxd.LocalPlayer
_LSW=25668
elseif _LSW==25668 then
yVRLe=(0x2*0x1+0x0)
_LSW=30547
elseif _LSW==30547 then
ovqP=nil
_LSW=27210
elseif _LSW==27210 then
_IObuQ=nil
_LSW=13399
elseif _LSW==13399 then
WwICX=nil
_LSW=15265
elseif _LSW==15265 then
e568g=((0+0x211)-0x211)
_LSW=29630
else
_LSW=29630
end
end
end
if sby[6](sby[10][3])~=2048265731 then error(0xe657) end
stdEc:Toggle({
Title=((sby[7]("YXtRAAbAAcRsAXeWzqfceqXR",(0xe9),1))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(YnKl)
if YnKl then
local i9V=ZYU.Character
if not i9V then return end
local _LfmW=i9V:FindFirstChild(((sby[7]("qcqYqDVfcVcRcADW",(0xb7),2)) .. (sby[7]("WcqAVXXAVGctcVYD",(0xb7),2))))
local Zcc=i9V:FindFirstChild(((sby[7]("YsVWcRXfcDXeXYYG",(0x25),4))))
if not _LfmW or not Zcc then return end
Zcc.AutoRotate=(((1+1)==0x1))
_IObuQ=Zcc
WwICX=_LfmW
e568g=(0x0-0x0)
if ovqP then
ovqP:Disconnect()
ovqP=nil
end
ovqP=dN7Qv.Heartbeat:Connect(function(N7lhL)
if not WwICX or not WwICX.Parent then
ovqP:Disconnect()
ovqP=nil
return
end
e568g=(sby[9])({8,1,8,2,8,3,3,17},{},e568g,yVRLe,N7lhL)
WwICX.CFrame=CFrame.new(WwICX.Position)*CFrame.Angles((0x0-0x0),e568g,(0x111-0x111))
end)
else
if ovqP then
ovqP:Disconnect()
ovqP=nil
end
if _IObuQ then
_IObuQ.AutoRotate=(((0x1+0x0)==0x1))
_IObuQ=nil
end
WwICX=nil
end
end
})
if sby[6](sby[10][4])~=4099076799 then error(0xb425) end
stdEc:Slider({
Title=((sby[7]("tzbbbsWAcXcDVDcWqecqWGVe",(0x4e),1))),
Desc="",
Value={
Min=(0x0-0x0),
Max=(0x22*0x2+0x20),
Default=((2+0x101)-0x101),
Step=(0.1+0x0),
},
Callback=function(XiKLG)
yVRLe=XiKLG
end
})
local _bdZNf,_i8LDf,EXL8X
do
local BL6Wm=27016
while BL6Wm~=28022 do
if BL6Wm==27016 then
_bdZNf={}
BL6Wm=9128
elseif BL6Wm==9128 then
_i8LDf=nil
BL6Wm=26066
elseif BL6Wm==26066 then
EXL8X=((2<1))
BL6Wm=28022
else
BL6Wm=28022
end
end
end
if sby[6](sby[10][5])~=3787874593 then error(0x6ab2) end
stdEc:Toggle({
Title=((sby[7]("fbceqXGscRYbWeczYDqsbsYG",(0x55),4))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(wptw1)
if wptw1 then
if EXL8X then return end
EXL8X=((not(0x1==0x0)))
for _lXJ,iRW in ipairs(workspace:GetDescendants())do
if iRW:IsA(((sby[7]("btbWbDsqzRbXeDtetstYAeRVRVffAY",(0xe9),6))))and not _bdZNf[iRW]then
_bdZNf[iRW]=iRW.HoldDuration
iRW.HoldDuration=(0x8a-0x8a)
end
end
_i8LDf=workspace.DescendantAdded:Connect(function(SYD)
if EXL8X and SYD:IsA(((sby[7]("GGRVfeRDGeGtGXGfGfVAWGqbqfqWqq",(0xd4),4))))and not _bdZNf[SYD]then
_bdZNf[SYD]=SYD.HoldDuration
SYD.HoldDuration=((0+0x2d0)-0x2d0)
end
end)
else
if not EXL8X then return end
EXL8X=((2<1))
for ZdYz,nPOD in pairs(_bdZNf)do
if ZdYz and ZdYz.Parent then
ZdYz.HoldDuration=nPOD
end
end
for Euh in pairs(_bdZNf)do
_bdZNf[Euh]=nil
end
if _i8LDf then
_i8LDf:Disconnect()
_i8LDf=nil
end
end
end
})
stdEc:Button({
Title=((sby[7]("cqscbAeWfzscAXczVXGDYcARRR",(0x6c),1))),
Desc="",
Icon=((sby[7]("XADGtcWsRA",(0x4c),3)) .. (sby[7]("RAAWYXRbRs",(0x4c),3)) .. (sby[7]("VAsXecesDt",(0x4c),3)) .. (sby[7]("fWzXDsfA",(0x4c),3))),
Callback=function()
local ivpw=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((sby[7]("DfDRDXDD",(0xb1),5))))
if ivpw then ivpw:Destroy()end
local IsY8=Instance.new(((sby[7]("czebbYRVDRYAYsYDXW",(0x13),3))))
local _iB5be=(0x13-0x12)
local nP2=((2<1))
local _SnE9=((0x0==0x1))
local XE5c=Instance.new(((sby[7]("qVVcVWXeVb",(0x8d),6))))
local gyK=Instance.new(((sby[7]("bRzqeteXbteRettWAAAW",(0xd5),5))))
local _HTX=Instance.new(((sby[7]("VVtcAbeeGRbqccRDseYf",(0x5d),3))))
local LCde=Instance.new(((sby[7]("bDsAsfsYztAYeeeRAbRG",(0x3c),2))))
local b75sB=Instance.new(((sby[7]("XGRsfRfDtRXceeWVqe",(0x19),3))))
local g4o=Instance.new(((sby[7]("GeffRWfzqWfVGsGRWbWR",(0xd3),4))))
local HHY=Instance.new(((sby[7]("GAWeWXqAcsqbqeVXXA",(0xcf),2))))
local _S9j=Instance.new(((sby[7]("eXtfAAAYRGeYfWGRfcft",(0xd7),6))))
local _RpG9z=Instance.new(((sby[7]("WAGWfVGtVVGXWeWGqzqG",(0xe5),4))))
local kSEqT=Instance.new(((sby[7]("RsAAtfAbGfAWADRtRYft",(0xb1),4))))
local X45=Instance.new(((sby[7]("qtqYVccAcDqAYbYXYeXV",(0x70),6))))
IsY8.Name=((sby[7]("tqARRARb",(0x2b),2)))
IsY8.Parent=game.Players.LocalPlayer:WaitForChild(((sby[7]("eXeGRXtWAXAbRDRVGY",(0x1a),2))))
IsY8.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
IsY8.ResetOnSpawn=(((0x1-0x1)==0x2))
XE5c.Parent=IsY8
XE5c.BackgroundColor3=Color3.fromRGB(((163+0x181)-0x181),(0x14*0x2+0xd7),(0x6*0x16+0x5))
XE5c.BorderColor3=Color3.fromRGB((0xc*0x2+0x4f),(0x201-0x124),(0x3a3-0x2ce))
XE5c.Position=UDim2.new((0.100320168*1.0),(0x1a2-0x1a2),(0.379746825*1.0),(0x0-0x0))
XE5c.Size=UDim2.new((0x236-0x236),((190+0x266)-0x266),(0x2f-0x2f),(0x284-0x24b))
gyK.Name=((sby[7]("bXsf",(0x7e),4)))
gyK.Parent=XE5c
gyK.BackgroundColor3=Color3.fromRGB((0xdd-0x8e),(0x24db-0x23dc),(0x33e-0x2a6))
gyK.Size=UDim2.new((0x31d-0x31d),(0x23c-0x210),(0x339-0x339),(0x3*0x2+0x16))
gyK.Font=Enum.Font.SourceSans
gyK.Text=((sby[7]("YttAfb",(0xfe),5)))
gyK.TextColor3=Color3.fromRGB((0x6e-0x6e),(0x15e-0x15e),(0x0-0x0))
gyK.TextSize=(14.0*1.0)
_HTX.Name=((sby[7]("GRVbqVVf",(0xd),5)))
_HTX.Parent=XE5c
_HTX.BackgroundColor3=Color3.fromRGB((0xa14-0x93d),(0x11ee-0x10ef),(0x25d-0x1e4))
_HTX.Position=UDim2.new((0x382-0x382),(0x1e3-0x1e3),(0.491228074*1.0),(0x0-0x0))
_HTX.Size=UDim2.new(((0+0x2d)-0x2d),(0x8*0x5+0x4),(0x254-0x254),(0x282-0x266))
_HTX.Font=Enum.Font.SourceSans
_HTX.Text=((sby[7]("YGtffW",(0xe6),1)))
_HTX.TextColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x12-0x12))
_HTX.TextSize=(14.0+0x1-0x1)
LCde.Name=((sby[7]("WDVsVWce",(0xa3),6)))
LCde.Parent=XE5c
LCde.BackgroundColor3=Color3.fromRGB(((255+0x123)-0x123),(0x1a*0x9+0xf),(0x612-0x5c8))
LCde.Position=UDim2.new((0.702823281+0x1-0x1),(0x55-0x55),(0.491228074+0x0),(0x358-0x358))
LCde.Size=UDim2.new((0x1b1-0x1b1),(0x14*0x2+0x10),(0x24e-0x24e),(0x4*0x7+0x0))
LCde.Font=Enum.Font.SourceSans
LCde.Text=((sby[7]("qYDWbeVYbqzt",(0x93),4)))
LCde.TextColor3=Color3.fromRGB((0x74-0x74),(0xba-0xba),((0+0x15)-0x15))
LCde.TextSize=(14.0+0x0)
b75sB.Parent=XE5c
b75sB.BackgroundColor3=Color3.fromRGB((0x14cc-0x13da),(0xa*0x2+0x28),((255+0x24a)-0x24a))
b75sB.Position=UDim2.new((0.469327301*1.0),(0x1ca-0x1ca),(0x26f-0x26f),(0x106-0x106))
b75sB.Size=UDim2.new(((0+0x1cc)-0x1cc),(0x10*0x2+0x44),(0x21f-0x21f),(0x3b8-0x39c))
b75sB.Font=Enum.Font.SourceSans
b75sB.Text=((sby[7]("eYbqbAbDtReqbAVtDWcWVcDbcz",(0x45),5)))
b75sB.TextColor3=Color3.fromRGB(((0+0x226)-0x226),(0x2fc-0x2fc),(0x145-0x145))
b75sB.TextScaled=((0x0==0x0))
b75sB.TextSize=(14.0+0x0)
b75sB.TextWrapped=((0x0==0x0))
g4o.Name=((sby[7]("zfebzcee",(0x93),4)))
g4o.Parent=XE5c
g4o.BackgroundColor3=Color3.fromRGB((0x1b*0x2+0x4f),(0x106d-0xfdc),(0x5*0x33+0x0))
g4o.Position=UDim2.new((0.231578946+0x0),((0+0x140)-0x140),(0xea-0xea),((0+0x2b)-0x2b))
g4o.Size=UDim2.new(((0+0x2a)-0x2a),(0x32a-0x2fd),(0x2a2-0x2a2),(0x310-0x2f4))
g4o.Font=Enum.Font.SourceSans
g4o.Text=((sby[7]("fc",(0x31),3)))
g4o.TextColor3=Color3.fromRGB((0xa1-0xa1),((0+0x17c)-0x17c),(0xa8-0xa8))
g4o.TextScaled=((not(0x1==0x0)))
g4o.TextSize=(14.0*1.0)
g4o.TextWrapped=((1<2))
HHY.Name=((sby[7]("XYYRDRDVbs",(0x4d),4)))
HHY.Parent=XE5c
HHY.BackgroundColor3=Color3.fromRGB((0x9*0x1c+0x3),(0x244-0x1ef),(0x2ac-0x2ac))
HHY.Position=UDim2.new((0.468421042+0x1-0x1),(0x2b0-0x2b0),(0.491228074+0x0),(0xec-0xec))
HHY.Size=UDim2.new((0x233-0x233),(0xb0-0x84),(0x331-0x331),((28+0x1b8)-0x1b8))
HHY.Font=Enum.Font.SourceSans
HHY.Text=((sby[7]("tD",(0x78),2)))
HHY.TextColor3=Color3.fromRGB((0xff-0xff),(0x270-0x270),((0+0x2b4)-0x2b4))
HHY.TextScaled=((0x0==0x0))
HHY.TextSize=(14.0+0x0)
HHY.TextWrapped=((not(0x1==0x0)))
_S9j.Name=((sby[7]("ARADADRX",(0xbf),4)))
_S9j.Parent=XE5c
_S9j.BackgroundColor3=Color3.fromRGB(((123+0x349)-0x349),((255+0x33b)-0x33b),(0x294-0x19d))
_S9j.Position=UDim2.new((0.231578946*1.0),(0x0-0x0),(0.491228074+0x1-0x1),(0x21f-0x21f))
_S9j.Size=UDim2.new(((0+0x257)-0x257),(0xe1-0xb4),(0x1a1-0x1a1),(0x5*0x5+0x4))
_S9j.Font=Enum.Font.SourceSans
_S9j.Text=((sby[7]("bW",(0x32),4)))
_S9j.TextColor3=Color3.fromRGB((0x2bc-0x2bc),(0x198-0x198),(0x1e0-0x1e0))
_S9j.TextScaled=(((2-1)==0x1))
_S9j.TextSize=(14.0*1.0)
_S9j.TextWrapped=((0x0==0x0))
_RpG9z.Name=((sby[7]("VDVbXebAAA",(0x9e),3)))
_RpG9z.Parent=XE5c
_RpG9z.BackgroundColor3=Color3.fromRGB((0x2a*0x2+0x8d),(0x96-0x7d),(0x70-0x70))
_RpG9z.Font=Enum.Font.SourceSans
_RpG9z.Size=UDim2.new((0x192-0x192),((45+0x210)-0x210),(0x183-0x183),(0x371-0x355))
_RpG9z.Text=((sby[7]("WeYcYDqRXAWG",(0x7c),1)))
_RpG9z.TextSize=(0x366-0x348)
_RpG9z.Position=UDim2.new(((0+0x78)-0x78),(0x28-0x28),-((1+0x16e)-0x16e),(0x5*0x2+0x11))
kSEqT.Name=((sby[7]("bDzXzAezeftAtWAR",(0xe),6)))
kSEqT.Parent=XE5c
kSEqT.BackgroundColor3=Color3.fromRGB((0xa*0x2+0xac),((150+0x29c)-0x29c),(0xd7a-0xc94))
kSEqT.Font=Enum.Font.SourceSans
kSEqT.Size=UDim2.new((0xcb-0xcb),((45+0x366)-0x366),(0x273-0x273),((28+0x2e4)-0x2e4))
kSEqT.Text=((sby[7]("XVYctRDfbqRz",(0x7e),6)))
kSEqT.TextSize=((40+0xcd)-0xcd)
kSEqT.Position=UDim2.new((0x65-0x65),((44+0x50)-0x50),-(0xb6-0xb5),(0xe*0x1+0xd))
X45.Name=((sby[7]("sAbzebeGzWAYAbfGzz",(0x7a),1)))
X45.Parent=XE5c
X45.BackgroundColor3=Color3.fromRGB((0xd1-0x11),(0x10fe-0x1068),((230+0x2a8)-0x2a8))
X45.Font=Enum.Font.SourceSans
X45.Size=UDim2.new(((0+0x82)-0x82),(0x1a6-0x179),(0x9f-0x9f),(0x9*0x2+0xa))
X45.Text=((sby[7]("cX",(0x8b),5)))
X45.TextSize=(0x280-0x258)
X45.Position=UDim2.new((0x31e-0x31e),(0x5d8-0x5ac),-((1+0x234)-0x234),((57+0x37c)-0x37c))
X45.Visible=((0x0==0x1))
_iB5be=(0x24-0x23)
local JnsfD=game:GetService(((sby[7]("AseqtqefAbtGtc",(0x9d),4)))).LocalPlayer
local BjJD=game.Players.LocalPlayer.Character
local wUPbT=BjJD and BjJD:FindFirstChildWhichIsA(((sby[7]("tesVzGeWeseAtbtq",(0x87),4))))
nP2=(((1+1)==0x1))
game:GetService(((sby[7]("DVDRzVbfsVsescetzGAb",(0x55),2)))):SetCore(((sby[7]("YVDDbeYVbqsXsXst",(0x36),6)) .. (sby[7]("DbDqDXssbfszzszf",(0x36),6))),{
Title=((sby[7]("RscXGVXqAVssYVfYsVzsYeDAsA",(0x2e),3))),
Text=((sby[7]("VXYzYeXcWGWtYWVXtcbstXRt",(0x97),1)) .. (sby[7]("sfzVzGAzbfteRGYWAbfGesRX",(0x97),1)) .. (sby[7]("XfRYqWGtGADzVXqzbefWtbte",(0x97),1))),
Icon=((sby[7]("VGqAVcVAXRcYXAXfGGGbGeXXXDXecAqb",(0x99),5)) .. (sby[7]("GVVtVfqtcqWXXsXsGDWqWXWWWsWzWGqD",(0x99),5)) .. (sby[7]("DVDRDbYfcWGRGWGbGzGWctWtWfWRWb",(0x99),5))),
Duration=(0x2*0x2+0x1)
})
XE5c.Active=(((0x1+0x0)==0x1))
XE5c.Draggable=((1<2))
LCde.MouseButton1Down:connect(function()
if nP2==((0x0==0x0))then
nP2=(((1+1)==0x1))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((1<2)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((not(0x1==0x0))))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((1<2)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x1==0x0))))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x0)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x0)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((0x0==0x0)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((1<2)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((1<2)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((not(0x1==0x0))))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((1<2)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((2-1)==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((2-1)==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((1<2)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((1<2)))
JnsfD.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
nP2=(((2-1)==0x1))
for _stKF=(0x16b-0x16a),_iB5be do
spawn(function()
local p9NR8=game:GetService(((sby[7]("ffVzfszXGqtRtRebRYVW",(0x63),3)))).Heartbeat
_SnE9=(((2-1)==0x1))
local TBy=game.Players.LocalPlayer.Character
local GHA=TBy and TBy:FindFirstChildWhichIsA(((sby[7]("WcqtqeqqqRqqqVXV",(0x94),5))))
while _SnE9 and p9NR8:Wait()and TBy and GHA and GHA.Parent do
if GHA.MoveDirection.Magnitude>(0xc2-0xc2)then
TBy:TranslateBy(GHA.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x1==0x0)))
local icfEa=game.Players.LocalPlayer.Character
local HwNLX=icfEa:FindFirstChildOfClass(((sby[7]("seeVzcAAtWfARtRt",(0x97),1))))or icfEa:FindFirstChildOfClass(((sby[7]("sWeVeVzzzXeXzD",(0x52),5)) .. (sby[7]("efeVsszbzzeXet",(0x52),5)) .. (sby[7]("efeWeYzqeY",(0x52),5))))
for _NIEtA,_bTXH in next,HwNLX:GetPlayingAnimationTracks()do
_bTXH:AdjustSpeed((0x0-0x0))
end
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((2<1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((2<1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((1+1)==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((1+1)==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((not(0x0==0x0))))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((0x0==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((2<1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((2<1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((not(0x0==0x0))))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((not(0x0==0x0))))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x1)))
JnsfD.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((not(0x0==0x0))))
JnsfD.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((sby[7]("XzsesXbbsebsbe",(0xbd),5)))).LocalPlayer.Character:FindFirstChildOfClass(((sby[7]("fYGbGsGWWXWGWfcV",(0xe5),2)))).RigType==Enum.HumanoidRigType.R6 then
local _GoA0=game.Players.LocalPlayer
local zOYYs=_GoA0.Character.Torso
local LTU=((1<2))
local Z8q2I=(((0x1+0x0)==0x1))
local XeX={f=(0x1a2-0x1a2),b=(0x0-0x0),l=(0x0-0x0),r=((0+0x121)-0x121)}
local _ApR={f=(0x1b2-0x1b2),b=(0x175-0x175),l=(0x0-0x0),r=(0x24d-0x24d)}
local AuXRS=(0x14*0x2+0xa)
local _Z2l=(0x0-0x0)
local LvN7=Instance.new(((sby[7]("bseDqYzYYcXqtVDq",(0x21),3))),zOYYs)
LvN7.P=(90000.0*1.0)
LvN7.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0+0x0))
LvN7.cframe=zOYYs.CFrame
local Zhxr=Instance.new(((sby[7]("DfcfDDDfXfssbVeAzYzWtfAD",(0x3d),1))),zOYYs)
Zhxr.velocity=Vector3.new((0x94-0x94),(0.1+0x1-0x1),(0x251-0x251))
Zhxr.maxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1))
if nP2==((1<2))then
_GoA0.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while nP2==(((2-1)==0x1))or game:GetService(((sby[7]("GWWsGXqqWVqDWc",(0xab),6)))).LocalPlayer.Character.Humanoid.Health==(0x205-0x205)do
game:GetService(((sby[7]("beXbYsRDVYfcGYqqGqtV",(0x91),3)))).RenderStepped:Wait()
if XeX.l+XeX.r~=(0x0-0x0)or XeX.f+XeX.b~=(0x0-0x0)then
_Z2l=(sby[9])({8,1,14,1,17,8,1,8,2,18,17},{(0.5*1.0)},_Z2l,AuXRS)
if _Z2l>AuXRS then
_Z2l=AuXRS
end
elseif not(XeX.l+XeX.r~=(0x331-0x331)or XeX.f+XeX.b~=(0x2f1-0x2f1))and _Z2l~=(0x359-0x359)then
_Z2l=(sby[9])({8,1,14,1,13},{((1+0x40)-0x40)},_Z2l)
if _Z2l<(0x0-0x0)then
_Z2l=(0x249-0x249)
end
end
if(XeX.l+XeX.r)~=(0x345-0x345)or(XeX.f+XeX.b)~=(0x181-0x181)then
Zhxr.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(XeX.f+XeX.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(XeX.l+XeX.r,(XeX.f+XeX.b)*(0.2+0x0),(0xd0-0xd0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_Z2l
_ApR={f=XeX.f,b=XeX.b,l=XeX.l,r=XeX.r}
elseif(XeX.l+XeX.r)==((0+0x5e)-0x5e)and(XeX.f+XeX.b)==(0x0-0x0)and _Z2l~=(0x2c3-0x2c3)then
Zhxr.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_ApR.f+_ApR.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_ApR.l+_ApR.r,(_ApR.f+_ApR.b)*(0.2*1.0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_Z2l
else
Zhxr.velocity=Vector3.new((0x90-0x90),(0x368-0x368),(0x69-0x69))
end
LvN7.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((XeX.f+XeX.b)*(0x1f4-0x1c2)*_Z2l/AuXRS),(0xa9-0xa9),(0x177-0x177))
end
XeX={f=(0x1a1-0x1a1),b=(0x208-0x208),l=(0x0-0x0),r=(0x0-0x0)}
_ApR={f=(0x349-0x349),b=(0x0-0x0),l=(0x277-0x277),r=(0x1c2-0x1c2)}
_Z2l=(0x185-0x185)
LvN7:Destroy()
Zhxr:Destroy()
_GoA0.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
_SnE9=((0x0==0x1))
else
local ePP2=game.Players.LocalPlayer
local Hvc=ePP2.Character.UpperTorso
local x0Se6=((1<2))
local H2h2=(((0x1+0x0)==0x1))
local KIbsm={f=(0x1f8-0x1f8),b=(0x307-0x307),l=(0x120-0x120),r=(0x0-0x0)}
local LfcHX={f=((0+0x11f)-0x11f),b=(0x205-0x205),l=(0x0-0x0),r=((0+0x6c)-0x6c)}
local _o7wAC=(0x17*0x2+0x4)
local sIRP=(0x1ac-0x1ac)
local uDux=Instance.new(((sby[7]("AeADRDtRGsfAGWRA",(0xd4),6))),Hvc)
uDux.P=(90000.0*1.0)
uDux.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*1.0))
uDux.cframe=Hvc.CFrame
local g1VY=Instance.new(((sby[7]("sbstszsAzqebezzcAGtcRbec",(0xfd),6))),Hvc)
g1VY.velocity=Vector3.new((0x0-0x0),(0.1+0x1-0x1),(0x12e-0x12e))
g1VY.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0+0x1-0x1))
if nP2==((not(0x1==0x0)))then
ePP2.Character.Humanoid.PlatformStand=(((0x1+0x0)==0x1))
end
while nP2==(((2-1)==0x1))or game:GetService(((sby[7]("ccDbYAsGfXGszR",(0xdc),3)))).LocalPlayer.Character.Humanoid.Health==(0x0-0x0)do
wait()
if KIbsm.l+KIbsm.r~=((0+0xad)-0xad)or KIbsm.f+KIbsm.b~=(0xd8-0xd8)then
sIRP=(sby[9])({8,1,14,1,17,8,1,8,2,18,17},{(0.5+0x1-0x1)},sIRP,_o7wAC)
if sIRP>_o7wAC then
sIRP=_o7wAC
end
elseif not(KIbsm.l+KIbsm.r~=(0x70-0x70)or KIbsm.f+KIbsm.b~=(0x222-0x222))and sIRP~=((0+0x2d6)-0x2d6)then
sIRP=(sby[9])({8,1,14,1,13},{(0x282-0x281)},sIRP)
if sIRP<((0+0x2cc)-0x2cc)then
sIRP=(0x0-0x0)
end
end
if(KIbsm.l+KIbsm.r)~=((0+0x1d8)-0x1d8)or(KIbsm.f+KIbsm.b)~=(0xe8-0xe8)then
g1VY.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(KIbsm.f+KIbsm.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(KIbsm.l+KIbsm.r,(KIbsm.f+KIbsm.b)*(0.2*1.0),(0x2ba-0x2ba)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*sIRP
LfcHX={f=KIbsm.f,b=KIbsm.b,l=KIbsm.l,r=KIbsm.r}
elseif(KIbsm.l+KIbsm.r)==(0x180-0x180)and(KIbsm.f+KIbsm.b)==(0x330-0x330)and sIRP~=(0x0-0x0)then
g1VY.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(LfcHX.f+LfcHX.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(LfcHX.l+LfcHX.r,(LfcHX.f+LfcHX.b)*(0.2*1.0),((0+0x1f2)-0x1f2)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*sIRP
else
g1VY.velocity=Vector3.new(((0+0x7f)-0x7f),(0x231-0x231),(0x0-0x0))
end
uDux.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((KIbsm.f+KIbsm.b)*(0x5*0x2+0x28)*sIRP/_o7wAC),(0x1c1-0x1c1),(0x226-0x226))
end
KIbsm={f=(0x1f1-0x1f1),b=(0x57-0x57),l=(0xa6-0xa6),r=(0x187-0x187)}
LfcHX={f=(0x0-0x0),b=(0x0-0x0),l=((0+0xd3)-0xd3),r=(0x231-0x231)}
sIRP=(0x197-0x197)
uDux:Destroy()
g1VY:Destroy()
ePP2.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
_SnE9=(((1+1)==0x1))
end
end)
local FVoeD
gyK.MouseButton1Down:connect(function()
FVoeD=gyK.MouseEnter:connect(function()
while FVoeD do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0xd8-0xd8),(0x11c-0x11b),(0x1db-0x1db))
end
end)
end)
gyK.MouseLeave:connect(function()
if FVoeD then
FVoeD:Disconnect()
FVoeD=nil
end
end)
local qH4c
_HTX.MouseButton1Down:connect(function()
qH4c=_HTX.MouseEnter:connect(function()
while qH4c do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x99-0x99),-(0x14b-0x14a),(0x314-0x314))
end
end)
end)
_HTX.MouseLeave:connect(function()
if qH4c then
qH4c:Disconnect()
qH4c=nil
end
end)
game:GetService(((sby[7]("XXcqqRRtYbeDDW",(0x3),3)))).LocalPlayer.CharacterAdded:Connect(function(RTBi)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
end)
g4o.MouseButton1Down:connect(function()
_iB5be=(sby[9])({8,1,14,1,17},{(0x8a-0x89)},_iB5be)
HHY.Text=_iB5be
if nP2==((1<2))then
_SnE9=((2<1))
for _pfmnT=(0x8c-0x8b),_iB5be do
spawn(function()
local _VoU=game:GetService(((sby[7]("cWXzXecXXGYcbADsDssV",(0x8b),2)))).Heartbeat
_SnE9=(((0x1+0x0)==0x1))
local rFc=game.Players.LocalPlayer.Character
local _gAUr=rFc and rFc:FindFirstChildWhichIsA(((sby[7]("XzYbYDDfDebGsWDA",(0x4a),6))))
while _SnE9 and _VoU:Wait()and rFc and _gAUr and _gAUr.Parent do
if _gAUr.MoveDirection.Magnitude>(0x16c-0x16c)then
rFc:TranslateBy(_gAUr.MoveDirection)
end
end
end)
end
end
end)
_S9j.MouseButton1Down:connect(function()
if _iB5be==((1+0x66)-0x66)then
HHY.Text=((sby[7]("YWDbYGYXDsDstqbXbDAWsz",(0x48),4)) .. (sby[7]("YfXYYeeVYcDXbWbsAttG",(0x48),4)))
wait((0x2ed-0x2ec))
HHY.Text=_iB5be
else
_iB5be=(sby[9])({8,1,14,1,13},{(0x220-0x21f)},_iB5be)
HHY.Text=_iB5be
if nP2==((0x0==0x0))then
_SnE9=((2<1))
for _DD8=(0x1ea-0x1e9),_iB5be do
spawn(function()
local _yUko=game:GetService(((sby[7]("YAYYYDYWDtbGzsbXbXef",(0x6f),2)))).Heartbeat
_SnE9=(((0x1+0x0)==0x1))
local KKPxQ=game.Players.LocalPlayer.Character
local pyvJ=KKPxQ and KKPxQ:FindFirstChildWhichIsA(((sby[7]("WtRcfWGqGzGRWsWV",(0xd8),4))))
while _SnE9 and _yUko:Wait()and KKPxQ and pyvJ and pyvJ.Parent do
if pyvJ.MoveDirection.Magnitude>(0x176-0x176)then
KKPxQ:TranslateBy(pyvJ.MoveDirection)
end
end
end)
end
end
end
end)
_RpG9z.MouseButton1Click:Connect(function()
IsY8:Destroy()
end)
kSEqT.MouseButton1Click:Connect(function()
gyK.Visible=(((0x1-0x1)==0x2))
_HTX.Visible=(((0x1-0x1)==0x2))
LCde.Visible=((not(0x0==0x0)))
g4o.Visible=(((0x1-0x1)==0x2))
HHY.Visible=(((0x1-0x1)==0x2))
_S9j.Visible=((2<1))
kSEqT.Visible=(((1+1)==0x1))
X45.Visible=(((2-1)==0x1))
IsY8.Frame.BackgroundTransparency=(0x2f-0x2e)
_RpG9z.Position=UDim2.new(((0+0x348)-0x348),(0x205-0x205),-(0x11a-0x119),(0x876-0x83d))
end)
X45.MouseButton1Click:Connect(function()
gyK.Visible=(((0x1+0x0)==0x1))
_HTX.Visible=((not(0x1==0x0)))
LCde.Visible=(((2-1)==0x1))
g4o.Visible=((0x0==0x0))
HHY.Visible=((0x0==0x0))
_S9j.Visible=(((0x1+0x0)==0x1))
kSEqT.Visible=(((0x1+0x0)==0x1))
X45.Visible=((2<1))
IsY8.Frame.BackgroundTransparency=(0x0-0x0)
_RpG9z.Position=UDim2.new((0x29f-0x29f),(0x374-0x374),-((1+0x105)-0x105),(0x9*0x3+0x0))
end)
end
})
local _JQtvr,F7wQ,_b3B7U,_FXG
do
local VYij=17549
while VYij~=25969 do
if VYij==17549 then
_JQtvr=((2<1))
VYij=14462
elseif VYij==14462 then
F7wQ=(0x8*0x2+0x0)
VYij=14225
elseif VYij==14225 then
_b3B7U=nil
VYij=14223
elseif VYij==14223 then
_FXG=nil
VYij=25969
else
VYij=25969
end
end
end
stdEc:Toggle({
Title=((sby[7]("WqYzcqVD",(0x73),1)) .. (sby[7]("YVXqGzDD",(0x73),1)) .. (sby[7]("ctWVYAcf",(0x73),1)) .. (sby[7]("WVcXcVVY",(0x73),1)) .. (sby[7]("YVcV",(0x73),1))),
Desc="",
Value=((2<1)),
Callback=function(pCxsZ)
_JQtvr=pCxsZ
if pCxsZ then
local _R1IN=game.Players.LocalPlayer.Character
local _gNG=_R1IN and _R1IN:FindFirstChild(((sby[7]("AWqXqsWAWWfXWbRf",(0x1c),3))))
if _gNG then
if _FXG==nil then
_FXG=_gNG.WalkSpeed
end
_gNG.WalkSpeed=F7wQ
end
_b3B7U=game:GetService(((sby[7]("bbeqzzsqzeeseRAtAWAz",(0x55),5)))).Heartbeat:Connect(function()
local _rSNAq=game.Players.LocalPlayer.Character
local yyY=_rSNAq and _rSNAq:FindFirstChild(((sby[7]("zVbesbzssWsXzGez",(0x6f),4))))
if yyY and yyY.WalkSpeed~=F7wQ then
yyY.WalkSpeed=F7wQ
end
end)
print(((sby[7]("DDqctAsGRttGzYbz",(0xda),1)) .. (sby[7]("VRYXRqtGbsRbfGAG",(0xda),1)) .. (sby[7]("GGqtsWRAtceGfRes",(0xda),1)) .. (sby[7]("DDWbAbsfttAbzeeX",(0xda),1)) .. (sby[7]("GfYYttAfXY",(0xda),1))),F7wQ)
else
if _b3B7U then
_b3B7U:Disconnect()
_b3B7U=nil
end
local GD5=game.Players.LocalPlayer.Character
local LZ1=GD5 and GD5:FindFirstChild(((sby[7]("ADRXfcGtGbWAqRGz",(0xbd),6))))
if LZ1 then
if _FXG then
LZ1.WalkSpeed=_FXG
_FXG=nil
end
end
print(((sby[7]("DeeGzWbbRYAtsteY",(0xd6),4)) .. (sby[7]("zcDWAbebbWectRsG",(0xd6),4)) .. (sby[7]("AAzcDVAztsbtecfs",(0xd6),4)) .. (sby[7]("DsADtAbtettXsetR",(0xd6),4)) .. (sby[7]("zGDWRetfbWtDRV",(0xd6),4))))
end
end
})
if sby[6](sby[10][1])~=2050282867 then error(0xee6e) end
stdEc:Slider({
Title=((sby[7]("GWfcAGqAcVRWVsXRGzVecYWA",(0x7c),2))),
Desc="",
Step=(0x93-0x92),
Value={
Default=(0x348-0x338),
Min=(0x2*0x2+0xc),
Max=(0x1770-0x157c)
},
Callback=function(_g1jP)
print(((sby[7]("sXeARGtGtsGt",(0x5b),6)) .. (sby[7]("DRsGRfeGzYGe",(0x5b),6)) .. (sby[7]("sAezRRzWseGA",(0x5b),6)) .. (sby[7]("VVtttVGb",(0x5b),6))),_g1jP)
F7wQ=_g1jP
if _JQtvr then
local W6cxF=game.Players.LocalPlayer.Character
local ypUOp=W6cxF and W6cxF:FindFirstChild(((sby[7]("VWWsVqqVXeXDcqDz",(0x1),1))))
if ypUOp then
ypUOp.WalkSpeed=_g1jP
end
end
end
})
stdEc:Toggle({
Title=((sby[7]("YeAYAAeGfzAq",(0xee),1))),
Desc="",
Value=((2<1)),
Callback=function(LWm)
local sRWi=game:GetService(((sby[7]("qqWVWAGGGVWWWV",(0x1),5)))).LocalPlayer
local rlU=game:GetService(((sby[7]("GsGqGVGAWbqtVXqWqWXe",(0xd3),2))))
local _c0R=sRWi.Character
if LWm then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if _c0R then
for FBBqC,xg6 in ipairs(_c0R:GetDescendants())do
if xg6:IsA(((sby[7]("WWqbWGWbqYcAVcqR",(0x93),6))))then
xg6.CanCollide=((0x0==0x1))
end
end
end
_G.NoclipConnection=rlU.Stepped:Connect(function()
local PUc=sRWi.Character
if PUc then
for _bOWq,aWw in ipairs(PUc:GetDescendants())do
if aWw:IsA(((sby[7]("DGXRcfXtDYcqXqXs",(0x21),5))))then
aWw.CanCollide=((0x0==0x1))
end
end
end
end)
_G.CharacterAddedConnection=sRWi.CharacterAdded:Connect(function(YrJ)
task.wait((0.5*1.0))
if LWm then
for Th1y,_U4Moc in ipairs(YrJ:GetDescendants())do
if _U4Moc:IsA(((sby[7]("WGttDsRYVWttYsAD",(0x84),3))))then
_U4Moc.CanCollide=(((0x1-0x1)==0x2))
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
if _c0R then
for _CpEv,mwW1 in ipairs(_c0R:GetDescendants())do
if mwW1:IsA(((sby[7]("qDVRqYqRctXVXzVc",(0x7d),6))))then
mwW1.CanCollide=((0x0==0x0))
end
end
end
end
end
})
stdEc:Toggle({
Title=((sby[7]("fbbtebRtsesfRceRcX",(0xb3),5))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(vyE)
if vyE then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((sby[7]("VRWXVbqG",(0x7),4)) .. (sby[7]("czqzqAqA",(0x7),4)) .. (sby[7]("WfVXVbqG",(0x7),4)) .. (sby[7]("WAqfVzVA",(0x7),4)))).JumpRequest:Connect(function()
local rpC=game:GetService(((sby[7]("DDbfbezbsszAsz",(0x35),6)))).LocalPlayer
local _GLf=rpC.Character
if _GLf then
local _WrBw=_GLf:FindFirstChildOfClass(((sby[7]("YzVqcfXGXbXtXDYW",(0x26),4))))
if _WrBw then
_WrBw:ChangeState(Enum.HumanoidStateType.Jumping)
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
local Aoxd,m20iI,dN7Qv,Nq3Q,soQD,uGLWP,Rwmbv
do
local _FUxnN=11504
while _FUxnN~=19872 do
if _FUxnN==11504 then
Aoxd=game:GetService(((sby[7]("eRbDbszteDzAzf",(0xcb),5))))
_FUxnN=24721
elseif _FUxnN==24721 then
m20iI=Aoxd.LocalPlayer
_FUxnN=12107
elseif _FUxnN==12107 then
dN7Qv=game:GetService(((sby[7]("eszezfRDtqAbReRsWGGV",(0x8f),1))))
_FUxnN=27851
elseif _FUxnN==27851 then
Nq3Q=(0x15*0x3+0x7)
_FUxnN=19943
elseif _FUxnN==19943 then
soQD=(((1+1)==0x1))
_FUxnN=31772
elseif _FUxnN==31772 then
uGLWP=Nq3Q
_FUxnN=12837
elseif _FUxnN==12837 then
Rwmbv=nil
_FUxnN=19872
else
_FUxnN=19872
end
end
end
if(((80*3696+6)%58)==0x20)then end
local function GMi(jBxiL)
if(((2753*2926+1)%24)>=0x18)then end
local uNFMk=workspace.CurrentCamera
if uNFMk then
uNFMk.FieldOfView=jBxiL
end
end
local function _EQm()
if soQD then
GMi(uGLWP)
else
GMi(Nq3Q)
end
end
stdEc:Toggle({
Title=((sby[7]("DcDGDR",(0x3e),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(OL5)
soQD=OL5
if OL5 then
GMi(uGLWP)
if not Rwmbv then
Rwmbv=m20iI.CharacterAdded:Connect(_EQm)
end
else
GMi(Nq3Q)
if Rwmbv then
Rwmbv:Disconnect()
Rwmbv=nil
end
end
end
})
if sby[6](sby[10][2])~=3370614890 then error(0x3448) end
stdEc:Slider({
Title=((sby[7]("tzzGDqeDtWbDXVqcVqcq",(0xe8),2))),
Desc="",
Step=(0x7-0x6),
Value={
Default=Nq3Q,
Min=(0x2b7-0x271),
Max=(0x10*0x2+0x58)
},
Callback=function(_KpHC)
uGLWP=_KpHC
if soQD then
GMi(_KpHC)
end
end
})
stdEc:Toggle({
Title=((sby[7]("bXDeVWbcbVXs",(0x42),2))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(vfx)
if vfx then
game.Lighting.Ambient=Color3.new(((1+0x2d3)-0x2d3),(0x2d2-0x2d1),((1+0x1cf)-0x1cf))
else
game.Lighting.Ambient=Color3.new((0.3+0x1-0x1),(0.3+0x1-0x1),(0.3+0x0))
end
end
})
stdEc:Button({
Title=((sby[7]("zWbYeWcbfzfe",(0x12),3))),
Desc="",
Callback=function()
local hIy6i=game:GetService(((sby[7]("szAeAXtbAetste",(0xdd),5))))
local zpD=game:GetService(((sby[7]("zWezeezXeGtcRAAsAsfV",(0x2b),2))))
local _tv9Us=hIy6i.LocalPlayer
local function NAj()
local A9xYR=_tv9Us.Character
if not A9xYR or not A9xYR.Parent then
A9xYR=_tv9Us.CharacterAdded:Wait()
end
return A9xYR
end
local v5mSO=NAj()
local _Gbxb=v5mSO:WaitForChild(((sby[7]("AqfqRsRGRGRcRWWW",(0xf5),5))))
local _hiT=v5mSO:WaitForChild(((sby[7]("sAstXRct",(0xbf),3)) .. (sby[7]("tAAtffqR",(0xbf),3)) .. (sby[7]("ttetffRA",(0xbf),3)) .. (sby[7]("ttYAWftA",(0xbf),3))))
local zY5d=_tv9Us:WaitForChild(((sby[7]("tbRsRVfYRsfeVWGYWs",(0xf6),5))))
for uOEm3,mFB in pairs(zY5d:GetChildren())do
if mFB.Name==((sby[7]("RWXDXAVqtstRGXzs",(0x4a),3)) .. (sby[7]("eVqcefXVWsXfVDYe",(0x4a),3)))then
mFB:Destroy()
end
end
local _bid1=Instance.new(((sby[7]("WXWzGGWqWDWVcfWYqD",(0xec),4))))
_bid1.Name=((sby[7]("bXbfsRtz",(0x6d),2)) .. (sby[7]("bqsVsVsG",(0x6d),2)) .. (sby[7]("szbYefzR",(0x6d),2)) .. (sby[7]("zXzGeXzR",(0x6d),2)))
_bid1.Parent=zY5d
local n1cKT=Instance.new(((sby[7]("qWVecscqXtqqYADzYGYb",(0x6b),6))))
n1cKT.Size=UDim2.new((0x0-0x0),(0x1b3-0x14f),(0x54-0x54),((50+0x20f)-0x20f))
n1cKT.Position=UDim2.new((0.5+0x0),-(0x1d*0x1+0x15),(0.1+0x1-0x1),(0x384-0x384))
n1cKT.Text=((sby[7]("XcbqtVYVtAzVDRtqAWbReWtXGtWRWb",(0xbd),4)))
n1cKT.BackgroundColor3=Color3.fromRGB(((255+0xf7)-0xf7),(0x0-0x0),((0+0xdd)-0xdd))
n1cKT.Parent=_bid1
local _tFf0=(((0x1-0x1)==0x2))
local _jKVS=nil
local _ZAL0={}
local function dBQd()
_ZAL0={}
for mevTL,zV3dN in ipairs(v5mSO:GetDescendants())do
if zV3dN:IsA(((sby[7]("XbYtbVbYbYebeRte",(0x60),1))))then
table.insert(_ZAL0,{zV3dN,zV3dN.Transparency})
zV3dN.Transparency=(0.5*1.0)
end
end
end
local function _lbuPw()
for xLB,_pyI in ipairs(_ZAL0)do
local _gmbn=_pyI[(0x6-0x5)]
local _pPJu=_pyI[(0x356-0x354)]
if _gmbn and _gmbn.Parent then
_gmbn.Transparency=_pPJu
end
end
_ZAL0={}
end
local function _MqC2Q()
if _jKVS then return end
dBQd()
_jKVS=zpD.Heartbeat:Connect(function()
if not _hiT or not _hiT.Parent then
return
end
local AZR=_hiT.CFrame
local _ZDY=AZR*CFrame.new((0x9a-0x9a),-(0x30dd0-0x90),(0x367-0x367))
_hiT.CFrame=_ZDY
_Gbxb.CameraOffset=_ZDY:ToObjectSpace(CFrame.new(AZR.Position)).Position
zpD.RenderStepped:Wait()
_hiT.CFrame=AZR
_Gbxb.CameraOffset=Vector3.new((0x2d8-0x2d8),((0+0x12c)-0x12c),(0x15b-0x15b))
end)
end
local function _LYFT()
if _jKVS then
_jKVS:Disconnect()
_jKVS=nil
end
_lbuPw()
if _hiT and _hiT.Parent then
_hiT.CFrame=_hiT.CFrame
end
if _Gbxb then
_Gbxb.CameraOffset=Vector3.new(((0+0x7c)-0x7c),(0x3f-0x3f),(0x2f8-0x2f8))
end
end
local function _gUkMQ()
_tFf0=(sby[9])({8,1,1},{},_tFf0)
if _tFf0 then
_MqC2Q()
n1cKT.Text=((sby[7]("fVstefWYDXDbVWXWqRcsqRqtfVWWWD",(0x54),1)))
n1cKT.BackgroundColor3=Color3.fromRGB(((0+0xaa)-0xaa),((255+0x312)-0x312),(0x0-0x0))
else
_LYFT()
n1cKT.Text=((sby[7]("XDWsqbDRWRARbAtAtzzXbzbbYfDXDe",(0xb8),1)))
n1cKT.BackgroundColor3=Color3.fromRGB((0x20df-0x1fe0),(0x11d-0x11d),(0x76-0x76))
end
end
n1cKT.MouseButton1Click:Connect(_gUkMQ)
_tv9Us.CharacterAdded:Connect(function(_IxWF7)
v5mSO=_IxWF7
_Gbxb=v5mSO:WaitForChild(((sby[7]("YDcfXtYAXXYsYcDR",(0x33),4))))
_hiT=v5mSO:WaitForChild(((sby[7]("GsWGqefqDADczRec",(0x47),3)) .. (sby[7]("GbzWteWWqtXcGfWX",(0x47),3))))
if _tFf0 then
_LYFT()
_MqC2Q()
end
end)
end
})
if sby[6](sby[10][3])~=2048265731 then error(0xc6a1) end
stdEc:Button({
Title=((sby[7]("tDbbeYfAzfes",(0x2b),5))),
Callback=function()
local _se0Ts=Instance.new(((sby[7]("XtsWsDbAeRzGfYAWfR",(0x6b),1))))
local behr=Instance.new(((sby[7]("GXGcWDWAcG",(0xea),2))))
local _Ns6=Instance.new(((sby[7]("YWXbDtYAsY",(0x43),1))))
local mFMyI=Instance.new(((sby[7]("scsbbzbVtzstsqsDzWzD",(0x6c),4))))
local hFUf=Instance.new(((sby[7]("XbYtbRbDeqsqbq",(0xbc),5))))
local WTr=Instance.new(((sby[7]("WGGcfYGfVYWbWRWVqAqV",(0xe8),4))))
local JMH1=Instance.new(((sby[7]("WcqqVtVcXGVfVqXtYc",(0xb8),2))))
local _GbCo=Instance.new(((sby[7]("RGActYtffctctGtztG",(0xe0),5))))
local aZSyX=Instance.new(((sby[7]("DsYAXfYbbXDXbsbebs",(0x41),4))))
local sTqAQ=Instance.new(((sby[7]("DXbfsAsYzGDYeWtRecet",(0x17),6))))
local jroe=Instance.new(((sby[7]("tcfbRqfVtbRGRtRRRc",(0x72),5))))
local _R8Ll=Instance.new(((sby[7]("GqWbWzWWWDXWqYVscVYe",(0xc1),2))))
local qr1SU=Instance.new(((sby[7]("RAAWtVAtGVAXReRGfzfG",(0xb5),4))))
local _It4=Instance.new(((sby[7]("YsYbDeYWsc",(0x96),2))))
local PnR=Instance.new(((sby[7]("AbRtGRGDVqGbGRWVGeGf",(0xfc),5))))
local fiN3=Instance.new(((sby[7]("AzAcRqfefXAeGYWVWsGW",(0xc2),6))))
_se0Ts.Name=((sby[7]("GVRqRzfecAGefqGVXWGGXs",(0xcd),4)))
_se0Ts.Parent=game.CoreGui
_se0Ts.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
behr.Name=((sby[7]("WqqWVWVz",(0x8f),5)))
behr.Parent=_se0Ts
behr.Active=((not(0x1==0x0)))
behr.BackgroundColor3=Color3.fromRGB((0x24c-0x24c),((150+0x27c)-0x27c),(0xd2-0x13))
behr.BorderSizePixel=(0x166-0x166)
behr.Draggable=((1<2))
behr.Position=UDim2.new((0.482438415+0x1-0x1),((0+0x280)-0x280),(0.454874992+0x1-0x1),(0x318-0x318))
behr.Size=UDim2.new((0x0-0x0),(0x23*0x2+0xa7),(0x0-0x0),(0xc*0x2+0x3))
_Ns6.Name=((sby[7]("tbRDfWVVGGWRWWWt",(0x7b),5)))
_Ns6.Parent=behr
_Ns6.BackgroundColor3=Color3.fromRGB((0x6e0-0x690),((80+0x2b1)-0x2b1),(0xe1-0x91))
_Ns6.BorderSizePixel=(0x1be-0x1be)
_Ns6.Draggable=((not(0x1==0x0)))
_Ns6.Position=UDim2.new(-(0.00200000009+0x1-0x1),((0+0x170)-0x170),(0.989000022*1.0),((0+0x149)-0x149))
_Ns6.Size=UDim2.new((0x21c-0x21c),(0x137-0x4a),(0x2cf-0x2cf),(0x20*0x4+0xb))
mFMyI.Name=((sby[7]("qbGAGRcqDcYbYzAfeGfcXYReAt",(0xed),3)))
mFMyI.Parent=_Ns6
mFMyI.BackgroundColor3=Color3.fromRGB((0x9d-0x9d),(0x402-0x36c),(0x8*0x2+0xaf))
mFMyI.BorderSizePixel=(0x12-0x12)
mFMyI.Position=UDim2.new(-(0.000210968778*1.0),(0x0-0x0),-(0.00395679474+0x1-0x1),(0x8e-0x8e))
mFMyI.Size=UDim2.new(((0+0x19e)-0x19e),((237+0x1d9)-0x1d9),(0x8e-0x8e),(0x17*0x1+0x4))
mFMyI.Font=Enum.Font.SourceSans
mFMyI.Text=((sby[7]("bcsYsGfGzRRt",(0x52),2)))
mFMyI.TextColor3=Color3.fromRGB((0x12ed-0x11ee),(0x6f9-0x5fa),((255+0x11c)-0x11c))
mFMyI.TextScaled=((1<2))
mFMyI.TextSize=(14.0*1.0)
mFMyI.TextWrapped=((0x0==0x0))
hFUf.Name=((sby[7]("GfqtXGWVGADf",(0xe9),6)))
hFUf.Parent=_Ns6
hFUf.BackgroundColor3=Color3.fromRGB((0x3bb-0x37c),(0x9e-0x5f),((63+0x26b)-0x26b))
hFUf.BorderColor3=Color3.fromRGB((0x40-0x40),((0+0x29)-0x29),(0x23*0x5+0x10))
hFUf.BorderSizePixel=((0+0x12b)-0x12b)
hFUf.Position=UDim2.new((0.445025861+0x0),(0x323-0x323),(0.402877688+0x0),(0x0-0x0))
hFUf.Size=UDim2.new((0x1df-0x1df),(0x2c*0x2+0x17),(0x11a-0x11a),(0x6*0x5+0x3))
hFUf.Font=Enum.Font.SourceSans
hFUf.PlaceholderColor3=Color3.fromRGB((0x1e*0x8+0xf),(0x1ce3-0x1be4),(0x7*0x24+0x3))
hFUf.Text=((sby[7]("fXfA",(0xda),5)))
hFUf.TextColor3=Color3.fromRGB((0x54*0x2+0x57),(0x21de-0x20df),(0x3d*0x2+0x85))
hFUf.TextScaled=(((0x1+0x0)==0x1))
hFUf.TextSize=(14.0+0x1-0x1)
hFUf.TextWrapped=(((0x1+0x0)==0x1))
WTr.Name=((sby[7]("tqWeGV",(0xe6),1)))
WTr.Parent=_Ns6
WTr.BackgroundColor3=Color3.fromRGB((0x317-0x317),(0x1068-0xfd2),(0x3b6-0x2f7))
WTr.BorderSizePixel=(0x28a-0x28a)
WTr.Position=UDim2.new((0.0759493634+0x1-0x1),(0x26b-0x26b),(0.705797076*1.0),(0x0-0x0))
WTr.Size=UDim2.new((0x33a-0x33a),(0x168b-0x15c4),((0+0xeb)-0xeb),((32+0x2c7)-0x2c7))
WTr.Font=Enum.Font.SourceSans
WTr.Text=((sby[7]("GqqcXtcqDfYV",(0x23),1)))
WTr.TextColor3=Color3.fromRGB((0x3*0x2+0xf9),(0x13*0xd+0x8),(0x263-0x164))
WTr.TextScaled=((not(0x1==0x0)))
WTr.TextSize=(14.0+0x1-0x1)
WTr.TextWrapped=((1<2))
WTr.MouseButton1Click:Connect(function()
local _jee=game.Players.LocalPlayer.Character.HumanoidRootPart
WTr.Visible=((not(0x0==0x0)))
aZSyX.Text=((sby[7]("XXYW",(0xe2),3)))
aZSyX.TextColor3=Color3.fromRGB((0x0-0x0),(0x37b-0x27c),(0x0-0x0))
sTqAQ.Visible=((0x0==0x0))
_It4.Visible=((not(0x1==0x0)))
local EQD2=Instance.new(((sby[7]("RYtRARtRRYRtRzRtfAftRYRY",(0xac),4))),_jee)
local _JWZ=Instance.new(((sby[7]("AGRzRtGqqsqbVYXb",(0xd8),1))),_jee)
EQD2.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((sby[7]("WRVtXbYGXXcfctcRcDcc",(0x1c),5)))).RenderStepped:connect(function()
_JWZ.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
_JWZ.D=(0x17318-0x15f90)
_JWZ.P=((100000+0x83)-0x83)
_JWZ.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
JMH1.Name=((sby[7]("ezeGeDtRtzRR",(0x3f),2)))
JMH1.Parent=_Ns6
JMH1.BackgroundColor3=Color3.fromRGB((0x6*0x2+0x44),(0x10c-0xbc),(0x1f*0x2+0x12))
JMH1.BorderSizePixel=((0+0x1df)-0x1df)
JMH1.Position=UDim2.new((0.0759493634+0x1-0x1),(0x150-0x150),(0.402877688+0x0),(0x0-0x0))
JMH1.Size=UDim2.new((0x0-0x0),(0x8*0xa+0x7),(0xbc-0xbc),(0x18*0x1+0x8))
JMH1.ZIndex=(0x208-0x208)
JMH1.Font=Enum.Font.SourceSans
JMH1.Text=((sby[7]("WececeDcYGtA",(0x32),1)))
JMH1.TextColor3=Color3.fromRGB(((255+0x2da)-0x2da),(0x381-0x282),(0x1de2-0x1ce3))
JMH1.TextScaled=((1<2))
JMH1.TextSize=(14.0+0x0)
JMH1.TextWrapped=(((0x1+0x0)==0x1))
_GbCo.Name=((sby[7]("GsRAfXRD",(0xd0),4)))
_GbCo.Parent=_Ns6
_GbCo.BackgroundColor3=Color3.fromRGB((0xb90-0xb40),(0x550-0x500),(0x6*0x2+0x44))
_GbCo.BorderSizePixel=(0xc2-0xc2)
_GbCo.Position=UDim2.new((0.299983799+0x0),((0+0x273)-0x273),(0.239817441*1.0),(0x300-0x300))
_GbCo.Size=UDim2.new((0x13c-0x13c),((85+0x99)-0x99),(0x119-0x119),((15+0x89)-0x89))
_GbCo.Font=Enum.Font.SourceSans
_GbCo.Text=((sby[7]("GtRGGbfzfRfXVV",(0xd3),4)))
_GbCo.TextColor3=Color3.fromRGB((0x12*0xe+0x3),(0x14*0xc+0xf),(0x1e0-0xe1))
_GbCo.TextScaled=(((2-1)==0x1))
_GbCo.TextSize=(14.0+0x1-0x1)
_GbCo.TextWrapped=((0x0==0x0))
aZSyX.Name=((sby[7]("sWXYDGYcst",(0x91),2)))
aZSyX.Parent=_Ns6
aZSyX.BackgroundColor3=Color3.fromRGB((0x3c5-0x375),(0x8*0x2+0x40),(0x121-0xd1))
aZSyX.BorderSizePixel=(0x2b9-0x2b9)
aZSyX.Position=UDim2.new((0.546535194+0x0),((0+0xbe)-0xbe),(0.239817441+0x0),(0x0-0x0))
aZSyX.Size=UDim2.new((0x0-0x0),(0x27f-0x264),(0xb2-0xb2),(0x2*0x7+0x1))
aZSyX.Font=Enum.Font.SourceSans
aZSyX.Text=((sby[7]("zYefzW",(0x1d),6)))
aZSyX.TextColor3=Color3.fromRGB((0x370-0x271),(0x0-0x0),(0x286-0x286))
aZSyX.TextScaled=((0x0==0x0))
aZSyX.TextSize=(14.0*1.0)
aZSyX.TextWrapped=((1<2))
sTqAQ.Name=((sby[7]("fDRVfGffRD",(0xd0),4)))
sTqAQ.Parent=_Ns6
sTqAQ.BackgroundColor3=Color3.fromRGB(((0+0x2fa)-0x2fa),(0x18*0x2+0x66),((191+0x25b)-0x25b))
sTqAQ.BorderSizePixel=(0x0-0x0)
sTqAQ.Position=UDim2.new((0.0759493634+0x0),(0x1e4-0x1e4),(0.705797076+0x1-0x1),((0+0x2f)-0x2f))
sTqAQ.Size=UDim2.new((0x2da-0x2da),(0x23*0x2+0x81),((0+0x27e)-0x27e),((32+0x115)-0x115))
sTqAQ.Visible=(((1+1)==0x1))
sTqAQ.Font=Enum.Font.SourceSans
sTqAQ.Text=((sby[7]("eeeetttctsAzfY",(0x36),2)))
sTqAQ.TextColor3=Color3.fromRGB((0x22*0x7+0x11),(0xff0-0xef1),(0x20df-0x1fe0))
sTqAQ.TextScaled=((not(0x1==0x0)))
sTqAQ.TextSize=(14.0*1.0)
sTqAQ.TextWrapped=((not(0x1==0x0)))
sTqAQ.MouseButton1Click:Connect(function()
local P6slp=game.Players.LocalPlayer.Character.HumanoidRootPart
WTr.Visible=(((0x1+0x0)==0x1))
aZSyX.Text=((sby[7]("cGscbV",(0x6b),1)))
aZSyX.TextColor3=Color3.fromRGB((0x377-0x278),(0x331-0x331),((0+0x47)-0x47))
wait()
sTqAQ.Visible=(((0x1-0x1)==0x2))
_It4.Visible=(((0x1-0x1)==0x2))
P6slp:FindFirstChildOfClass(((sby[7]("eAtsAeRbAVRAfeGWRXGWGAVW",(0xfd),2)))):Destroy()
P6slp:FindFirstChildOfClass(((sby[7]("WtVcVtVtGXVYVRqY",(0x93),5)))):Destroy()
end)
jroe.Name=((sby[7]("DcARXeVD",(0x25),3)))
jroe.Parent=behr
jroe.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x6*0x19+0x0),(0x189f-0x17e0))
jroe.BorderSizePixel=((0+0xd1)-0xd1)
jroe.Size=UDim2.new((0x326-0x326),(0x8e8-0x8af),(0x364-0x364),(0x6*0x4+0x3))
jroe.Font=Enum.Font.SourceSans
jroe.Text=((sby[7]("VGccDWDb",(0xb2),2)))
jroe.TextColor3=Color3.fromRGB((0x7*0x24+0x3),(0x1e*0x8+0xf),((255+0xa2)-0xa2))
jroe.TextScaled=(((2-1)==0x1))
jroe.TextSize=(14.0*1.0)
jroe.TextWrapped=((0x0==0x0))
_R8Ll.Name=((sby[7]("bVYfYWYqDX",(0x4a),4)))
_R8Ll.Parent=behr
_R8Ll.BackgroundColor3=Color3.fromRGB((0x308-0x308),((150+0x1ae)-0x1ae),(0x40b-0x34c))
_R8Ll.BorderSizePixel=(0x0-0x0)
_R8Ll.Position=UDim2.new((0.875+0x0),(0x80-0x80),(0x0-0x0),(0x0-0x0))
_R8Ll.Size=UDim2.new((0x0-0x0),(0xa2-0x87),(0x0-0x0),(0xc*0x2+0x3))
_R8Ll.Font=Enum.Font.SourceSans
_R8Ll.Text=((sby[7]("eb",(0x4a),5)))
_R8Ll.TextColor3=Color3.fromRGB((0x1ce3-0x1be4),(0x1b*0x9+0xc),(0x23*0x7+0xa))
_R8Ll.TextScaled=((not(0x1==0x0)))
_R8Ll.TextSize=(14.0+0x1-0x1)
_R8Ll.TextWrapped=((not(0x1==0x0)))
_R8Ll.MouseButton1Click:Connect(function()
_se0Ts:Destroy()
end)
qr1SU.Name=((sby[7]("RVtqtYftfffYRYft",(0xeb),5)))
qr1SU.Parent=behr
qr1SU.BackgroundColor3=Color3.fromRGB(((0+0x19c)-0x19c),(0xf*0xa+0x0),(0x3b0-0x2f1))
qr1SU.BorderSizePixel=(0x16-0x16)
qr1SU.Position=UDim2.new((0.75+0x1-0x1),(0x339-0x339),(0x32a-0x32a),(0x9c-0x9c))
qr1SU.Size=UDim2.new((0x80-0x80),(0x3b1-0x396),(0x32f-0x32f),((27+0x165)-0x165))
qr1SU.Font=Enum.Font.SourceSans
qr1SU.Text=((sby[7]("ts",(0x6c),3)))
qr1SU.TextColor3=Color3.fromRGB((0x1fe-0xff),(0x1de2-0x1ce3),(0x26d9-0x25da))
qr1SU.TextScaled=((0x0==0x0))
qr1SU.TextSize=(14.0+0x0)
qr1SU.TextWrapped=((0x0==0x0))
function Mini()
if qr1SU.Text==((sby[7]("fW",(0xab),6)))then
qr1SU.Text=((sby[7]("Ys",(0x41),6)))
_Ns6.Visible=((2<1))
elseif qr1SU.Text==((sby[7]("sG",(0xbf),1)))then
qr1SU.Text=((sby[7]("Gq",(0x9a),6)))
_Ns6.Visible=((not(0x1==0x0)))
end
end
qr1SU.MouseButton1Click:Connect(Mini)
_It4.Name=((sby[7]("bWesWXYbGWte",(0xd8),3)))
_It4.Parent=_se0Ts
_It4.BackgroundColor3=Color3.fromRGB((0x105-0x105),(0x9d-0x9d),(0x17d-0x17d))
_It4.BorderSizePixel=((0+0x288)-0x288)
_It4.Position=UDim2.new((0.117647067*1.0),((0+0x34d)-0x34d),(0.550284624+0x1-0x1),(0x261-0x261))
_It4.Size=UDim2.new((0.148000002+0x1-0x1),(0x10d-0x10d),(0.314999998+0x1-0x1),((0+0x160)-0x160))
_It4.Visible=((2<1))
_It4.Active=((1<2))
_It4.Draggable=(((2-1)==0x1))
PnR.Name=((sby[7]("GA",(0xd8),4)))
PnR.Parent=_It4
PnR.BackgroundColor3=Color3.fromRGB(((0+0x7)-0x7),(0x39*0x2+0x24),(0x46*0x2+0x33))
PnR.BorderSizePixel=(0x0-0x0)
PnR.Position=UDim2.new((0.134719521+0x1-0x1),(0x12a-0x12a),(0.0152013302+0x0),((0+0x5e)-0x5e))
PnR.Size=UDim2.new((0.708999991*1.0),(0x338-0x338),(0.499000013+0x0),(0x0-0x0))
PnR.Font=Enum.Font.SourceSans
PnR.Text=((sby[7]("qq",(0x4),4)))
PnR.TextColor3=Color3.fromRGB(((255+0x18c)-0x18c),(0x23dc-0x22dd),(0x6e*0x2+0x23))
PnR.TextScaled=((0x0==0x0))
PnR.TextSize=(14.0+0x0)
PnR.TextWrapped=(((2-1)==0x1))
PnR.TouchLongPress:Connect(function()
local AnS=game.Players.LocalPlayer.Character.HumanoidRootPart
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x1-0x1))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
AnS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x15-0x15)
end)
PnR.MouseButton1Click:Connect(function()
local _vtY=game.Players.LocalPlayer.Character.HumanoidRootPart
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x1-0x1))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x1-0x1))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x1-0x1))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x1-0x1))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x1-0x1))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1+0x0))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*hFUf.Text
wait((0.1*1.0))
_vtY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x383-0x383)
end)
fiN3.Name=((sby[7]("se",(0xde),5)))
fiN3.Parent=_It4
fiN3.BackgroundColor3=Color3.fromRGB((0x350-0x350),(0x16*0x2+0x6a),(0x5*0x26+0x1))
fiN3.BorderSizePixel=(0x8-0x8)
fiN3.Position=UDim2.new((0.134000003+0x1-0x1),(0x0-0x0),(0.479999989+0x1-0x1),(0x8a-0x8a))
fiN3.Rotation=(180.0+0x1-0x1)
fiN3.Size=UDim2.new((0.708999991+0x1-0x1),(0x179-0x179),(0.499000013+0x0),(0xe6-0xe6))
fiN3.Font=Enum.Font.SourceSans
fiN3.Text=((sby[7]("YG",(0x42),4)))
fiN3.TextColor3=Color3.fromRGB((0x292-0x193),(0x420-0x321),(0x1ce3-0x1be4))
fiN3.TextScaled=((1<2))
fiN3.TextSize=(14.0*1.0)
fiN3.TextWrapped=((0x0==0x0))
fiN3.TouchLongPress:Connect(function()
local QxJ=game.Players.LocalPlayer.Character.HumanoidRootPart
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x1-0x1))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1*1.0))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x1-0x1))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x1-0x1))
QxJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x2c3-0x2c3)
end)
fiN3.MouseButton1Click:Connect(function()
local _UW6eP=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1*1.0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1*1.0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1*1.0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x1-0x1))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x1-0x1))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-hFUf.Text
wait((0.1+0x0))
_UW6eP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x210)-0x210)
end)
end,
})
stdEc:Button({
Title=((sby[7]("cGqVGfYzRffXbRfetsAcsVeqffbbcD",(0xc4),1))),
Desc=((sby[7]("cbVqsqcGYR",(0xb0),2)) .. (sby[7]("tRqeWXAcXs",(0xb0),2)) .. (sby[7]("GffcAAVqqG",(0xb0),2)) .. (sby[7]("GeVcRe",(0xb0),2))),
Callback=function()
local _ljM=Instance.new(((sby[7]("bVeRzbzqzWzfbseRzW",(0xd2),5))))
_ljM.Name=((sby[7]("YeXcYRYXzb",(0x95),2)) .. (sby[7]("YzXqDtYYDq",(0x95),2)) .. (sby[7]("XVXYYzDesD",(0x95),2)) .. (sby[7]("DYDWbYYebz",(0x95),2)))
_ljM.Parent=game.Players.LocalPlayer:WaitForChild(((sby[7]("bDbqeDsVzDzztseXRb",(0x48),2))))
local rKSH7=Instance.new(((sby[7]("sVbsffccss",(0x8a),3))))
rKSH7.Name=((sby[7]("sAcWYXDbXfRWDXAsDf",(0xdc),3)))
rKSH7.Size=UDim2.new((0x0-0x0),(0x36c-0x272),((0+0xc4)-0xc4),(0xd20-0xca8))
rKSH7.Position=UDim2.new((0.5+0x1-0x1),-(0x3d*0x2+0x3),(0.5+0x0),-(0x17*0x2+0xe))
rKSH7.BackgroundColor3=Color3.fromRGB(((30+0x222)-0x222),(0x21c-0x1fe),((40+0x2a8)-0x2a8))
rKSH7.BackgroundTransparency=(0.3*1.0)
rKSH7.BorderSizePixel=((0+0x293)-0x293)
rKSH7.Active=((not(0x1==0x0)))
rKSH7.Draggable=((not(0x1==0x0)))
rKSH7.Parent=_ljM
local _g6Na=Instance.new(((sby[7]("DXYcYsDbYYDfDeYs",(0xaa),5))))
_g6Na.CornerRadius=UDim.new((0x0-0x0),(0x3*0x2+0x2))
_g6Na.Parent=rKSH7
local _r9rn=Instance.new(((sby[7]("eVeceDtetGfbGsfc",(0x27),2))))
_r9rn.Thickness=(0x14-0x13)
_r9rn.Color=Color3.fromRGB((0x1d2-0xd3),((255+0x5b)-0x5b),((255+0x148)-0x148))
_r9rn.Transparency=(0.6*1.0)
_r9rn.Parent=rKSH7
local Ht2=Instance.new(((sby[7]("WtXGczceDGXbcccYct",(0x9e),5))))
Ht2.Name=((sby[7]("zYsYbbsXbVzfbWbfbfee",(0xc1),5)))
Ht2.Size=UDim2.new((0x1cf-0x1ce),(0x0-0x0),(0x0-0x0),(0xd*0x2+0x4))
Ht2.Position=UDim2.new((0x102-0x102),(0x1b0-0x1b0),(0xd5-0xd5),(0x1a9-0x1a9))
Ht2.BackgroundTransparency=(0x2e7-0x2e6)
Ht2.Text=((sby[7]("RYfbzRfqRcGq",(0x78),5)))
Ht2.TextColor3=Color3.fromRGB((0x45c-0x380),(0x1658-0x157c),(0x24db-0x23dc))
Ht2.TextScaled=(((0x1+0x0)==0x1))
Ht2.Font=Enum.Font.GothamBold
Ht2.Parent=rKSH7
local djC1t=Instance.new(((sby[7]("fAfffXGAfWqqVfqXqA",(0xa6),6))))
djC1t.Name=((sby[7]("GtXAczXzDfcqsGbYeqeY",(0x2b),1)))
djC1t.Size=UDim2.new(((1+0x1de)-0x1de),-(0x2a-0x16),((0+0x195)-0x195),(0x1e0-0x1b8))
djC1t.Position=UDim2.new((0x9b-0x9b),(0x1db-0x1d1),(0x101-0x101),(0x2*0x2+0x1f))
djC1t.BackgroundTransparency=(0x28-0x27)
djC1t.Text=((sby[7]("qVcGVGYXfefbXfDtVVXGVG",(0xc2),3)) .. (sby[7]("qqGWzYYXszXRefeAVqWWeY",(0xc2),3)))
djC1t.TextColor3=Color3.fromRGB((0xbf4-0xaf5),(0x7b*0x2+0x9),(0x2b5-0x1b6))
djC1t.TextSize=(0xb4-0xa2)
djC1t.Font=Enum.Font.GothamMedium
djC1t.TextXAlignment=Enum.TextXAlignment.Left
djC1t.Parent=rKSH7
local Xmqf=Instance.new(((sby[7]("ccDbYqDVcYDcDzDfYDse",(0x32),5))))
Xmqf.Name=((sby[7]("qAqVqXVtVqDtctXtXcbD",(0xa6),2)))
Xmqf.Size=UDim2.new((0x57-0x57),(0x22*0x2+0xc),(0x1b7-0x1b7),(0x5*0x2+0x14))
Xmqf.Position=UDim2.new((0.5+0x1-0x1),-(0x208-0x1e0),(0x179-0x178),-((40+0x36e)-0x36e))
Xmqf.BackgroundColor3=Color3.fromRGB((0x15*0x2+0x12),((60+0x60)-0x60),(0x1a*0x2+0x1c))
Xmqf.BackgroundTransparency=(0.3+0x1-0x1)
Xmqf.Text=((sby[7]("GtcqYRWeDAcc",(0x65),4)))
Xmqf.TextColor3=Color3.fromRGB((0x74*0x2+0x17),(0x1b3-0xb4),((255+0x2d7)-0x2d7))
Xmqf.TextSize=(0x1dc-0x1cc)
Xmqf.Font=Enum.Font.GothamMedium
Xmqf.AutoButtonColor=(((0x1-0x1)==0x2))
Xmqf.Parent=rKSH7
local _bBFe=Instance.new(((sby[7]("XAeqzAeReYAsAfAf",(0x72),1))))
_bBFe.CornerRadius=UDim.new((0x275-0x275),(0x2a5-0x2a1))
_bBFe.Parent=Xmqf
Xmqf.MouseEnter:Connect(function()
Xmqf.BackgroundTransparency=(0.1+0x0)
end)
Xmqf.MouseLeave:Connect(function()
Xmqf.BackgroundTransparency=(0.3*1.0)
end)
local _ljSl=game.Players.LocalPlayer
local TZF=_ljSl.Character or _ljSl.CharacterAdded:Wait()
local _CBNre=TZF:WaitForChild(((sby[7]("YzXzcWcbDbDt",(0x29),5)) .. (sby[7]("ceceDRcYDsYD",(0x29),5)) .. (sby[7]("DqcRXRXA",(0x29),5))))
local function _riaL7()
if _CBNre and _CBNre.Parent then
local _iGyUI=_CBNre.Position
djC1t.Text=string.format(((sby[7]("zGAWfRRcsz",(0x82),1)) .. (sby[7]("tsbAfqRWRA",(0x82),1)) .. (sby[7]("tqtefeRfbX",(0x82),1)) .. (sby[7]("sRtDfRsebR",(0x82),1)) .. (sby[7]("AbtRfGfGAq",(0x82),1))),_iGyUI.X,_iGyUI.Y,_iGyUI.Z)
end
end
_riaL7()
local QRrK=game:GetService(((sby[7]("XtXVYqbbbAbsDGsczcsz",(0x37),6))))
local _zrb=QRrK.RenderStepped:Connect(_riaL7)
_ljSl.CharacterAdded:Connect(function(LO69)
TZF=LO69
_CBNre=TZF:WaitForChild(((sby[7]("RWRtReWf",(0x19),2)) .. (sby[7]("RRRGRWfs",(0x19),2)) .. (sby[7]("ARRzRWGX",(0x19),2)) .. (sby[7]("ARADffGD",(0x19),2))))
_riaL7()
end)
Xmqf.MouseButton1Click:Connect(function()
local _MSyL=djC1t.Text
setclipboard(_MSyL)
local kbOub=Xmqf.Text
Xmqf.Text=((sby[7]("sYqfVffVsftWDqDbsV",(0xba),3)))
Xmqf.TextColor3=Color3.fromRGB((0x8fc-0x898),(0x4a*0x2+0x6b),(0x24*0x2+0x1c))
task.wait((0.8+0x0))
Xmqf.Text=kbOub
Xmqf.TextColor3=Color3.fromRGB(((255+0x17c)-0x17c),(0x5d*0x2+0x45),((255+0x2c7)-0x2c7))
end)
_ljM.AncestryChanged:Connect(function()
if not _ljM.Parent then
_zrb:Disconnect()
end
end)
local rJP1=Instance.new(((sby[7]("sbbtDRDDeRbGbYsesXze",(0x60),4))))
rJP1.Name=((sby[7]("sXzfeAeYtGsYtqRsRRRctc",(0xee),6)))
rJP1.Size=UDim2.new(((0+0x315)-0x315),((24+0x334)-0x334),(0x0-0x0),(0x2a0-0x288))
rJP1.Position=UDim2.new((0x77-0x76),-(0x8*0x2+0xc),(0x0-0x0),(0x54-0x50))
rJP1.BackgroundTransparency=(0x108-0x107)
rJP1.Text=((sby[7]("zYecAXcqGWXY",(0xbf),3)))
rJP1.TextColor3=Color3.fromRGB((0x1db0-0x1ce8),(0x4b0-0x3e8),(0x1a*0x2+0x94))
rJP1.TextSize=(0x4*0x4+0x2)
rJP1.Font=Enum.Font.GothamBold
rJP1.Parent=rKSH7
rJP1.MouseButton1Click:Connect(function()
_ljM:Destroy()
end)
rJP1.MouseEnter:Connect(function()
rJP1.TextColor3=Color3.fromRGB((0x152-0x53),((100+0x1d0)-0x1d0),((100+0x267)-0x267))
end)
rJP1.MouseLeave:Connect(function()
rJP1.TextColor3=Color3.fromRGB((0x190-0xc8),((200+0x1b9)-0x1b9),((200+0x1ca)-0x1ca))
end)
end,
})
if sby[6](sby[10][4])~=4099076799 then error(0x48b1) end
local ZSpd=jb8:Tab({
Title=((sby[7]("RWzsefRfeWYX",(0x38),5))),
Icon=((sby[7]("YAcVfsRfYcsz",(0x9a),3))),
})
if(((584*3430+1)%63)==0x22)then end
local ZSpd=ZSpd:Section({Title=((sby[7]("bVARfszzeDsq",(0x4),1))),Opened=((1<2))})
if sby[6](sby[10][5])~=3787874593 then error(0x54c0) end
ZSpd:Button({
Title=((sby[7]("XGXADAXXsGtsRsDDGX",(0xc),3))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("ftqqGYsteWWDAecWXXfetRWWVsbffVAAbbWYVDXtAWzYez",(0x4b),3)) .. (sby[7]("WbWWzqebbWqYczVWVcseqRbXetcfqqWssbfqRYGAAWGDtz",(0x4b),3)) .. (sby[7]("ztXVDDXsVcqqReAGAcsestGXAbRAGYebXtYDRYtAbGtYDs",(0x4b),3)) .. (sby[7]("WVGDYAGcADWzAWVXqzczWXAbbfGqAAcAfVWYGAWGWVGe",(0x4b),3)))))()
end,
})
if(((3651*2028+5)%19)==0x0)then end
ZSpd:Button({
Title=((sby[7]("GAGcRWWfcbfXXecVWb",(0x81),2))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("ebeAtGGttAAzRzAqRfRXGbfGGcGAGqqtWGqcqfVWczbzcbXXXesXztzbYYDGDVbzsA",(0x7b),2)) .. (sby[7]("zfeeeDteffAsAYGfqGReGsVXfDWeWVWGqcqGVRVAVqcGbGbXcDXVYfYVDDDWbRbDtY",(0x7b),2)) .. (sby[7]("eczDeDGttfAVReRbftfbfYfXGzWbXbWGqtVeqYDeVRccXRXWXXsXYbDtDcDRtbtWtc",(0x7b),2)))))()
end,
})
ZSpd:Button({
Title=((sby[7]("zXAWWVeVGqWY",(0xe),4))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("fVffGcGqWsRsVeqRcbGRGDqeYAYVDGbsDY",(0x61),6)) .. (sby[7]("eAfcGfGtAGqfqqqqczcAcDccYtYbDfbzDG",(0x61),6)) .. (sby[7]("fWftGXWzWGqzWDftfDcXXsXAYsXXDeDRDX",(0x61),6)) .. (sby[7]("feeYtAAzqbqtqGVtWbcRcWVbWDDtYRVqbq",(0x61),6)) .. (sby[7]("fbGXGXAGqfqDqqcecGcYXGXAqqDzDRDf",(0x61),6)))))()
end,
})
ZSpd:Button({
Title=((sby[7]("WVGtRAVDqffWXWXfGXXqYqqz",(0x70),2))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("DYDtbcbcsGAAztzteAeAtzeYtqttAeADqbqARffefDGeWfWsWYqfYRqDVtcfbectXsYsXWYRYcDDDfbVbtbWzesfzVzReGtsGseDAcAzWcqeWDRXfffqGsWt",(0xfc),2)) .. (sby[7]("DYDsbstRbDzssRsYezzGeceYeYGVAeADRYRWqYfsGfWsWtWGXGWVqDVfVsDVbtbfcWXAYsYAsWDebbzWtqbAzeADzbzcezeDeVAAAbAVAXfsqcRXfAGWGsWW",(0xfc),2)))))()
end,
})
ZSpd:Button({
Title=((sby[7]("bstftfbYAstAsXRYfczYRVGX",(0xe2),4))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("VYcWXfXAYVYzYAbzDGtztWtAsesXzbzfeq",(0x56),2)) .. (sby[7]("VDcfXVXsYAYfbfetDesbbRAbszzGzRRXzD",(0x56),2)) .. (sby[7]("VYcqXebzzsDbsReRDRbsbDbXzeeqRfzDts",(0x56),2)) .. (sby[7]("sssVsczVzYeXDDsebRzAzsttRYeX",(0x56),2)))))()
end,
})
ZSpd:Button({
Title=((sby[7]("RGRRWWRGcefV",(0xa),3))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("GYWfWtqXqWYXDVDYVYqqVV",(0x8b),5)) .. (sby[7]("WzGRGzVtVtDWVfVYqeYtVq",(0x8b),5)) .. (sby[7]("GfWtcDVcVWGzGfqWDGWeWX",(0x8b),5)))))()
end,
})
ZSpd:Button({
Title=((sby[7]("YseAesDbtRAtbbeqAYsbeVAYVsXfXG",(0xc3),4))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("RtsAsfffGWVWfVqqzWcXVDVDfAGtcRRettfARRWR",(0xef),3)) .. (sby[7]("RARtzfteWccXsDbqeXGctVXDRszbzzVzVAbtbRtR",(0xef),3)) .. (sby[7]("GAVbbRRRsWqGRVzYDcXcDDVDfAesRzczRtbtstYz",(0xef),3)) .. (sby[7]("eRAGeGbDtVbXXYDDAYssAbWeGbVsXtVfbR",(0xef),3)))))()
end,
})
ZSpd:Button({
Title=((sby[7]("YXtseXDcAzRbbctRRqsctfRqVXXY",(0xcf),4))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("VGVsVRVDcsDDbDstXRYcXVzWDADGDzbeDVsebAbcsDsfzVztzqzW",(0x1c),4)) .. (sby[7]("VVVfVRbsXscqXsstXXYGsWzezReseeezectGsRsbsbAqsWzczDez",(0x1c),4)) .. (sby[7]("DsVecAcWcsbqXRXYYfYWXDzGYDbbDXDXtsAbeAtWADAbAfRYAfRX",(0x1c),4)) .. (sby[7]("DVYbDtbqDVbtsWbVbAzGbXzzefsDeRtRefttAAeqAbRttctYfeAc",(0x1c),4)) .. (sby[7]("DbbbYADRbDDGbVsYbDbGzXszzteczAeqtVeXefbXtYAVsqsVzt",(0x1c),4)))))()
end,
})
if(((541*4044+1)%59)>=0x3b)then end
ZSpd:Button({
Title=((sby[7]("RGeceAsRRWtsVYGW",(0xd8),1))),
Callback=function()
(sby[11])(game:HttpGet(((sby[7]("ebeDtqtsAfzXzAXzGzGzqsVqXDXX",(0x9a),1)) .. (sby[7]("eseVtqtzbqfWRDGWXDWsVfVYWeDq",(0x9a),1)) .. (sby[7]("eRzztGAtARRtRVWsXXVbVAVVXAXD",(0x9a),1)) .. (sby[7]("zcRRRcbfbWARRtWtWXGzqzqbXecs",(0x9a),1)) .. (sby[7]("zVRRAsADbWtAeVcGXXXzYbDsGqWq",(0x9a),1)))))()
end,
})
local Aoxd,_CfCta,BjB70,YiK7,HfshP,pwN4,wJDl8,PHHKO
do
local eNR=30477
while eNR~=29707 do
if eNR==30477 then
Aoxd=game:GetService(((sby[7]("DGeGeWzGsWWWqq",(0x50),3))))
eNR=14566
elseif eNR==14566 then
_CfCta=Aoxd.LocalPlayer
eNR=19821
elseif eNR==19821 then
BjB70=nil
eNR=19999
elseif eNR==19999 then
YiK7=((sby[7]("VDcVGRYWDtWD",(0x74),2)))
eNR=8353
elseif eNR==8353 then
HfshP=(0x37-0x32)
eNR=16991
elseif eNR==16991 then
pwN4=((not(0x0==0x0)))
eNR=16502
elseif eNR==16502 then
wJDl8=((0x0==0x1))
eNR=29707
else
eNR=29707
end
end
end
if(((3630*837+6)%47)==0x1c)then end
local function Hxtp()
local _M7YN={}
for JQ61,xIQ in ipairs(Aoxd:GetPlayers())do
if xIQ~=_CfCta then
table.insert(_M7YN,xIQ.Name)
end
end
return _M7YN
end
local function _w19(bFs)
if not bFs or not bFs.Parent then return nil end
local AfY0i=bFs.Character
if not AfY0i then return nil end
if sby[6](sby[10][1])~=2050282867 then error(0x7ae2) end
return AfY0i:FindFirstChild(((sby[7]("fbfGGcGfGRVq",(0xf6),2)) .. (sby[7]("RVfffYqzWfWW",(0xf6),2)) .. (sby[7]("fWGzWqVz",(0xf6),2))))
end
local function dvjJo(_hZIB,B4Ztb,pzD)
if sby[6](sby[10][2])~=3370614890 then error(0xc792) end
if B4Ztb==((sby[7]("WAWWYYWVqbbA",(0xd7),6)))then
return _hZIB*CFrame.new((0x2bb-0x2bb),(0x22a-0x22a),-pzD)
elseif B4Ztb==((sby[7]("RXYzVscVsYAA",(0xf4),3)))then
return _hZIB*CFrame.new((0x0-0x0),(0x2c4-0x2c4),pzD)
elseif B4Ztb==((sby[7]("AfszeYRecbcG",(0x40),1)))then
return _hZIB*CFrame.new(-pzD,((0+0x7d)-0x7d),(0x2d7-0x2d7))
elseif B4Ztb==((sby[7]("tDqqGVAVGqWt",(0x30),4)))then
return _hZIB*CFrame.new(pzD,(0x193-0x193),(0xb4-0xb4))
elseif B4Ztb==((sby[7]("qcRqqseeYcfX",(0xcc),3)))then
return _hZIB*CFrame.new((0x3d-0x3d),pzD,(0x0-0x0))
elseif B4Ztb==((sby[7]("fVRsVqRGWYXe",(0x8),6)))then
return _hZIB*CFrame.new((0x1a6-0x1a6),-pzD,(0x0-0x0))
elseif B4Ztb==((sby[7]("zbtDGtAAeXWD",(0x3f),6)))then
local oyL=tick()*math.rad((0x1a*0x2+0x44))
local Lve=_hZIB.Position+Vector3.new(math.cos(oyL)*pzD,(0x287-0x287),math.sin(oyL)*pzD)
return CFrame.new(Lve,_hZIB.Position)
end
return _hZIB
end
local function Ipf()
if(((1404*2762+4)%43)==0x11)then end
if not BjB70 or not BjB70.Parent then return end
local _QLy=_w19(_CfCta)
local _P5Dw=_w19(BjB70)
if(((1109*4025+1)%65)==0x2b)then end
if not _QLy or not _P5Dw then return end
if(((413*2876+1)%96)==0x4)then end
_QLy.CFrame=dvjJo(_P5Dw.CFrame,YiK7,HfshP)
end
local function Ur0()
if not BjB70 or not BjB70.Parent then return end
if(((2483*1856+3)%46)==0x24)then end
local _PvOc=_w19(_CfCta)
if sby[6](sby[10][3])~=2048265731 then error(0x5caf) end
local BSOZ=_w19(BjB70)
if not _PvOc or not BSOZ then return end
BSOZ.CFrame=dvjJo(_PvOc.CFrame,YiK7,HfshP)
end
local function mI4(_nxi)
if(((4030*2856+3)%70)==0x20)then end
local _qxO=Hxtp()
if sby[6](sby[10][4])~=4099076799 then error(0xa0f8) end
if PHHKO then
pcall(function()PHHKO:SetValues(_qxO)end)
if(((4004*528+6)%43)==0x10)then end
pcall(function()PHHKO:Refresh(_qxO)end)
if sby[6](sby[10][5])~=3787874593 then error(0x5bb3) end
pcall(function()PHHKO:Refresh()end)
end
if(((1821*912+5)%11)==0x4)then end
if not _nxi then
_tkOXg:Notify({
Title=((sby[7]("YVGeVDYeWttDsWAffqsAfGfX",(0xf7),5))),
Content=(sby[9])({14,1,8,1,15,14,2,12,12},{((sby[7]("DXVRRXstRXAqzDeGbsGe",(0xda),1))),((sby[7]("WGAbzzzztVzfbDtRbYzV",(0x22),5)))},_qxO),
Icon=((sby[7]("WtGRGRqDVDqtVcDcqXVc",(0xb),5))),
Duration=((3+0x102)-0x102),
})
end
end
local L0ip=jb8:Tab({Title=((sby[7]("qzDDYbXtVqVR",(0x5b),5))),Icon=((sby[7]("YsqAbWqczsDAAWfcfsAA",(0x4c),3)))})
if sby[6](sby[10][1])~=2050282867 then error(0x59ef) end
PHHKO=L0ip:Dropdown({
Title=((sby[7]("fbttsDtYGDGtsfWGXXXYXsDz",(0x93),3))),
Desc=((sby[7]("qsqWsVXVbbesXfbAAbsqbARWsAsAGf",(0x59),6)) .. (sby[7]("XRXfsfYtXzetXXDDtYsDsARqsbzDGA",(0x59),6))),
Values=Hxtp(),
Value=nil,
Callback=function(DJW4)
if DJW4 and DJW4~=""then
BjB70=Aoxd:FindFirstChild(DJW4)
else
BjB70=nil
end
end,
})
L0ip:Button({
Title=((sby[7]("XeqsqVYWWttAbDAARf",(0xbc),1)) .. (sby[7]("XeGfqqYqGqRzbbfqRR",(0xbc),1))),
Desc=((sby[7]("DXXGVGsVYcXVetYtYfAz",(0x8e),6)) .. (sby[7]("VtbRVfVczsXGbVecDRDG",(0x8e),6)) .. (sby[7]("cYcDbDXccqzcbXsstfss",(0x8e),6))),
Callback=function()
mI4(((not(0x0==0x0))))
end,
})
if sby[6](sby[10][2])~=3370614890 then error(0xd81a) end
L0ip:Dropdown({
Title=((sby[7]("XfXDWsctYYqAYWbYVqsYzYcc",(0x43),2))),
Desc=((sby[7]("GsqYcDGVDWDXWXDsXfqVDc",(0x61),4)) .. (sby[7]("qXGAcbVVWActDAqsDzYtVs",(0x61),4)) .. (sby[7]("cAYeGGXqDAWqcRDVqRXAYW",(0x61),4))),
Values={((sby[7]("cXzYzDXGzWzW",(0xae),4))),((sby[7]("teAVbAAcctVG",(0x19),3))),((sby[7]("WRbVeXYczzfz",(0xd3),3))),((sby[7]("YAYfctbbzVXc",(0x37),2))),((sby[7]("bYDttXDqesRR",(0x75),6))),((sby[7]("WGfYXfGAVVDb",(0xeb),6))),((sby[7]("sbRYAzsDAbfV",(0xf3),4)))},
Value=((sby[7]("AczAszfVsGXq",(0x39),1))),
Callback=function(t87)
YiK7=t87
end,
})
L0ip:Slider({
Title=((sby[7]("GfXAcGqDWXWA",(0x83),1))),
Desc=((sby[7]("cXbqecXceDtcYDsceXDWRfRVbcRRRXsctXfczGfW",(0xb1),4)) .. (sby[7]("bfXtsDeXYztbzqDezDzcbbAzRXbYttResYRtAt",(0xb1),4))),
Step=(0x287-0x286),
Value={Min=(0x5b-0x5a),Max=(0x2a*0x2+0x10),Default=(0x2*0x2+0x1)},
Callback=function(US2Y)
HfshP=US2Y
end,
})
L0ip:Toggle({
Title=((sby[7]("AqbXbtfYbqDcWAXDXRqc",(0x34),1)) .. (sby[7]("eVbzGtccRzDqXqGRYsDG",(0x34),1)) .. (sby[7]("AcefeRfbssXeWRceXsst",(0x34),1))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(EAS)
if EAS and pwN4 then return end
pwN4=EAS
if EAS then
task.spawn(function()
while pwN4 do
Ipf()
task.wait((0x156-0x156))
end
end)
end
end,
})
L0ip:Button({
Title=((sby[7]("qtGffVDAbWeVbbzV",(0x9a),3)) .. (sby[7]("AftfXRDDGXDVqARX",(0x9a),3)) .. (sby[7]("AsYbbVXeGctqWAcD",(0x9a),3)) .. (sby[7]("VRGAWXADzsXc",(0x9a),3))),
Desc="",
Callback=function()
if not BjB70 or not BjB70.Parent then
_tkOXg:Notify({
Title=((sby[7]("DDWebbXWcbfeRGRDXzeWGYDADqDcft",(0xe5),3))),
Content=((sby[7]("GVAsebfXtX",(0x3c),3)) .. (sby[7]("VXWftesWtV",(0x3c),3)) .. (sby[7]("eWVReAsXfV",(0x3c),3)) .. (sby[7]("eVfseeGXqX",(0x3c),3)) .. (sby[7]("RtqsXWAW",(0x3c),3))),
Icon=((sby[7]("WcqeWDqDqXGzceXeXfYfYeDtbRss",(0x5a),6))),
Duration=(0x6f-0x6c),
})
return
end
if not _w19(BjB70)then
_tkOXg:Notify({
Title=((sby[7]("eqetYqeftfDDRAAestAeRXzG",(0xe9),2))),
Content=((sby[7]("WeDcDtqVYbVtcsWfqAsq",(0x7e),1)) .. (sby[7]("XqXsVDDbXeXRqDWtYqtX",(0x7e),1)) .. (sby[7]("XAGscRctqGWtVtDsGAtX",(0x7e),1))),
Icon=((sby[7]("ADRGfcfcGYcWWGWGqtqtVGVfVAVq",(0xca),2))),
Duration=((3+0x37a)-0x37a),
})
return
end
Ipf()
_tkOXg:Notify({
Title=((sby[7]("GqDcRVsDfDVRqsWzYAARDRAb",(0xe1),3))),
Content=((sby[7]("DfzqetbARRRVszfGAqztAfRzetRsGzeYqc",(0xd8),4)) .. (sby[7]("AVDcAYeVbWAqtcsWRtGzzRAWRXeARtRY",(0xd8),4))),
Icon=((sby[7]("fWfqGAWsWARGqWVWVWXsXsXt",(0x86),6))),
Duration=(0x2be-0x2bc),
})
end,
})
if(((3566*1862+3)%67)==0x3b)then end
L0ip:Toggle({
Title=((sby[7]("WWsRYtGbAVctRGqXXDGtGcDYVYYest",(0xc7),6)) .. (sby[7]("bDRcfVVzGbRRXbGeGbYAWeVAbtXAcV",(0xc7),6))),
Desc=((sby[7]("YzsYAqztsWRVeVetGfezRDqV",(0x3b),6))),
Value=((2<1)),
Callback=function(cLqsV)
if cLqsV and wJDl8 then return end
wJDl8=cLqsV
if cLqsV then
task.spawn(function()
while wJDl8 do
Ur0()
task.wait((0x0-0x0))
end
end)
end
end,
})
L0ip:Button({
Title=((sby[7]("eYYszzAfDXbAffefAcGX",(0x4e),6)) .. (sby[7]("XDbsAbzssfRcYWVftsAA",(0x4e),6)) .. (sby[7]("VAszzsAGzRbcfRzWzRGV",(0x4e),6))),
Desc=((sby[7]("GWtRqVfYAz",(0xb7),2)) .. (sby[7]("eXfcWfAAWA",(0xb7),2)) .. (sby[7]("WeGAtVVtWq",(0xb7),2)) .. (sby[7]("qqfYAz",(0xb7),2))),
Callback=function()
if not BjB70 or not BjB70.Parent then
_tkOXg:Notify({
Title=((sby[7]("eVtqsqAXfDzXfzWfteqfVfAAWVVbRX",(0xa5),2))),
Content=((sby[7]("ebeRWDfqfVVX",(0x22),6)) .. (sby[7]("AsecqbtctcVY",(0x22),6)) .. (sby[7]("zDAsqbfsRfVc",(0x22),6)) .. (sby[7]("AYADWDRcAqVc",(0x22),6))),
Icon=((sby[7]("AfRtRbWXGsGAVWqXWRcDcXDsDAbY",(0xcf),1))),
Duration=(0xdf-0xdc),
})
return
end
if not _w19(BjB70)then
_tkOXg:Notify({
Title=((sby[7]("qVcssVXYXYeRYbbzAszzsGRX",(0x71),6))),
Content=((sby[7]("XfGWXfRXfseXeReW",(0xb8),3)) .. (sby[7]("RscYfteWfteXXsXX",(0xb8),3)) .. (sby[7]("qfeYcsfXetVWAfXD",(0xb8),3)) .. (sby[7]("GtDDWsDYDAcW",(0xb8),3))),
Icon=((sby[7]("DGDDbXsqszsYsYzqRfeGezeYeReW",(0x68),4))),
Duration=((3+0x265)-0x265),
})
return
end
Ur0()
_tkOXg:Notify({
Title=((sby[7]("sqeGReYesDzqYWWRXADzRYsc",(0xad),3))),
Content=((sby[7]("YVARtVbtbYDYYsVqVAGDsRRG",(0xc9),3)) .. (sby[7]("eWztqVYAeDXYAssqtAqYqRfG",(0xc9),3)) .. (sby[7]("sVWfXVfAAcbYDeVWAAVDsRRG",(0xc9),3)) .. (sby[7]("fRfcfYtzXVGARYqtAG",(0xc9),3))),
Icon=((sby[7]("zbADAVfDReRfXGGVVeqVqzXD",(0xaf),1))),
Duration=(0x2a-0x28),
})
end,
})
local Aoxd,_Gytu5,_xHHv,v0N,HNaz,D2gd
do
local _SJzms=16572
while _SJzms~=32069 do
if _SJzms==16572 then
Aoxd=game:GetService(((sby[7]("ccDADfYqDADDDW",(0xb0),5))))
_SJzms=18359
elseif _SJzms==18359 then
_Gytu5=""
_SJzms=20402
elseif _SJzms==20402 then
_xHHv=((sby[7]("cYXRtGbGzXAYzGsqfVAztzWf",(0x47),6)))
_SJzms=25395
elseif _SJzms==25395 then
v0N=(((1+1)==0x1))
_SJzms=18544
elseif _SJzms==18544 then
HNaz=(0x207-0x207)
_SJzms=25509
elseif _SJzms==25509 then
D2gd=(0x0-0x0)
_SJzms=32069
else
_SJzms=32069
end
end
end
local function _w19()
if sby[6](sby[10][3])~=2048265731 then error(0x8c48) end
local IUGT=Aoxd.LocalPlayer and Aoxd.LocalPlayer.Character
if sby[6](sby[10][4])~=4099076799 then error(0x1c8d) end
return IUGT and IUGT:FindFirstChild(((sby[7]("cWbsbqeV",(0x71),1)) .. (sby[7]("YDsVbYeY",(0x71),1)) .. (sby[7]("XesVbGzY",(0x71),1)) .. (sby[7]("XssAsAzY",(0x71),1))))
end
if sby[6](sby[10][5])~=3787874593 then error(0x4339) end
local function g1TVo(cpV)
if sby[6](sby[10][1])~=2050282867 then error(0x84d2) end
if not cpV or cpV==""then return nil end
local _YqPX6,iTvsH=pcall(function()
local O5l=(sby[11])(((sby[7]("AbfqRGRcRtfX",(0xed),5)) .. (sby[7]("bzAcAqRVfffY",(0xed),5)) .. (sby[7]("tfesfzfcRseV",(0xed),5)))..cpV..((sby[7]("fR",(0x9b),4))))
return O5l and O5l()
end)
if sby[6](sby[10][2])~=3370614890 then error(0xa86e) end
if _YqPX6 and typeof(iTvsH)==((sby[7]("YRYADGYYzszV",(0x8a),2)))then return iTvsH end
if(((3802*554+3)%42)==0x1d)then end
local i2H={}
if sby[6](sby[10][3])~=2048265731 then error(0x1bf3) end
for _eImSj in string.gmatch(cpV,((sby[7]("zcXsXbcfVsYeWYGbWYVsYeAb",(0xe9),1))))do
i2H[#i2H+(0x3-0x2)]=tonumber(_eImSj)
end
if(((946*2185+5)%92)>=0x5c)then end
if#i2H>=(0x18e-0x18b)then
return CFrame.new(i2H[(0x2ba-0x2b9)],i2H[((2+0x146)-0x146)],i2H[(0x1dc-0x1d9)])
end
return nil
end
if(((2742*2084+4)%52)==0x1)then end
local function TTbg(_EsiW)
local Ng3=_w19()
if(((2723*3614+1)%65)==0x32)then end
if not Ng3 then return(((0x1-0x1)==0x2))end
if sby[6](sby[10][4])~=4099076799 then error(0x45b9) end
local _cmz74=g1TVo(_Gytu5)
if not _cmz74 then return((not(0x0==0x0)))end
if(((3034*2184+5)%85)==0x11)then end
if _xHHv==((sby[7]("tRDXRDqbVYDscVXqDRVWAqfbzV",(0x8a),3)))and not _EsiW then
D2gd=(sby[9])({8,1,14,1,17},{(0x150-0x14f)},D2gd)
if sby[6](sby[10][5])~=3787874593 then error(0xed6a) end
local _GXpTd,_Xf8YY=D2gd,Ng3.CFrame
if sby[6](sby[10][1])~=2050282867 then error(0xb322) end
task.spawn(function()
for vDpT=(0x2a9-0x2a8),((30+0x176)-0x176)do
if D2gd~=_GXpTd then return end
local _A5zv=_w19()
if not _A5zv then return end
_A5zv.CFrame=_Xf8YY:Lerp(_cmz74,vDpT/(0x5*0x2+0x14))
task.wait()
end
end)
else
Ng3.CFrame=_cmz74
end
return(((2-1)==0x1))
end
if(((1033*2481+3)%88)==0x4f)then end
local function _jBvaq()
HNaz=(sby[9])({8,1,14,1,17},{(0x91-0x90)},HNaz)
local vri=HNaz
task.spawn(function()
while v0N and HNaz==vri do
TTbg(((not(0x1==0x0))))
task.wait((0x34b-0x34b))
end
end)
end
local function _AzemT(Jy0E)
if setclipboard then setclipboard(Jy0E)
elseif toclipboard then toclipboard(Jy0E)end
end
if(((1655*2893+1)%49)==0x21)then end
local _VqxR2=jb8:Tab({
Title=((sby[7]("cscWeVDVzbAsDXsDRYzsefGG",(0x54),6))),
Icon=((sby[7]("AsVzAfzGsXDDVeVA",(0xd),3))),
})
if(((2015*3263+6)%79)>=0x4f)then end
_VqxR2:Code({
Title=((sby[7]("VGqbRbqVWqfGYzYqGGXGceqz",(0x72),2))),
Code=((sby[7]("fefbReRYzRAARYWYGAWcGtGbXYqsGAGtGAGXGYVfVWqcVfVXYzGqqYqzVzXcXWceXsceGbYeXXcGceDsDeDbDzcs",(0x74),5)) .. (sby[7]("fVfYfqAVRWfffRXsVDVDGtWzWXGGcqXqctqzWGqWVWVGVfYsqzqcVsYVzAscssAzzWzstGbVzDGcqGVDVcVWVR",(0x74),5)))
})
if sby[6](sby[10][2])~=3370614890 then error(0xc050) end
local _VqxR2=_VqxR2:Section({
Title=((sby[7]("csqbbzXbYXsc",(0xc0),6))),
Opened=(((2-1)==0x1)),
})
local KoB=_VqxR2:Input({
Title=((sby[7]("VqYWsWccessRXVzGeqYWetAz",(0x9e),4))),
Desc=((sby[7]("ezbXtcYtVYWcccYDVb",(0x62),2)) .. (sby[7]("fqXWVbGtzbRsAceRfR",(0x62),2)) .. (sby[7]("zYeAeVAeDGXVqebtXG",(0x62),2)) .. (sby[7]("eAectsAqAAAeRDRq",(0x62),2))),
Value="",
Placeholder=((sby[7]("qRAAWscb",(0x1b),6)) .. (sby[7]("DzYqAAGz",(0x1b),6)) .. (sby[7]("YsDRbebc",(0x1b),6)) .. (sby[7]("DeYqDDss",(0x1b),6)) .. (sby[7]("bebc",(0x1b),6))),
Callback=function(_t7s5)
_Gytu5=_t7s5
end,
})
_VqxR2:Button({
Title=((sby[7]("tXzDsXbWbtAeVeesAWADzGeD",(0x8e),3))),
Desc="",
Callback=function()
if TTbg()then
_tkOXg:Notify({Title=((sby[7]("XeWRVXDWGeffbDAtADzfeDef",(0xbb),1))),Content=_Gytu5,Icon=((sby[7]("stsAzbzceb",(0x2a),6))),Duration=(0x2*0x1+0x0)})
else
_tkOXg:Notify({Title=((sby[7]("eYRVfteGtYtqzXRsfeAfbGsc",(0x91),5))),Content=((sby[7]("VGDRDecqzDesXWzz",(0x9c),4)) .. (sby[7]("DAcbbADzcDsczYXX",(0x9c),4)) .. (sby[7]("bbsYVVDezGXAbbeG",(0x9c),4)) .. (sby[7]("VVDDzGGDGeGWGYWf",(0x9c),4)) .. (sby[7]("GbfbfYGDGzGWGY",(0x9c),4))),Icon=((sby[7]("zb",(0x52),5))),Duration=((4+0x222)-0x222)})
end
end,
})
if(((3100*4081+6)%32)==0x1e)then end
_VqxR2:Toggle({
Title=((sby[7]("GAVscqWzDbXtqtXsDzqYsczb",(0x66),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_J7a)
v0N=_J7a
if _J7a then
_jBvaq()
else
HNaz=(sby[9])({8,1,14,1,17},{(0x384-0x383)},HNaz)
end
end,
})
if(((3544*2955+5)%89)==0x4a)then end
_VqxR2:Dropdown({
Title=((sby[7]("sXGVGfzDGDfReYGsGXtYfcqY",(0x2),4))),
Desc="",
Values={((sby[7]("RtRcXYWYceDtVYVbssYGXGzX",(0xb1),6))),((sby[7]("AcGXWGRqWqcWebfDVbVVGcXscz",(0x3d),4)))},
Value=((sby[7]("VWcbYcVeXcYqqGDAYRqqcbVc",(0x4f),5))),
Callback=function(esGm)
_xHHv=esGm
end,
})
if sby[6](sby[10][3])~=2048265731 then error(0xfc43) end
_VqxR2:Button({
Title=((sby[7]("VtGfRsVfXAWs",(0x30),3)) .. (sby[7]("bfWfRsARttWs",(0x30),3)) .. (sby[7]("qfbAAsRRtRWs",(0x30),3))),
Desc="",
Callback=function()
local reXvI=_w19()
if not reXvI then return end
local a8r=reXvI.Position
local _c7Q3=string.format(((sby[7]("XeXXczGV",(0x3),5)) .. (sby[7]("XqXeXAce",(0x3),5)) .. (sby[7]("ctWAXccX",(0x3),5)) .. (sby[7]("XeXXczGV",(0x3),5))),a8r.X,a8r.Y,a8r.Z)
_AzemT(_c7Q3)
KoB:Set(_c7Q3)
_tkOXg:Notify({Title=((sby[7]("DeqtqzYGqYGqYsGWtGsYtA",(0xf3),5)) .. (sby[7]("GADRWWGbYDWqWtYfAYfc",(0xf3),5))),Content=_c7Q3,Icon=((sby[7]("fbRWGWWA",(0xdf),1))),Duration=(0x1e-0x1b)})
end,
})
local Aoxd=game:GetService(((sby[7]("sVbtstbssqszsR",(0x67),4))))
if sby[6](sby[10][4])~=4099076799 then error(0xb3cb) end
local _nlPGh=game:GetService(((sby[7]("WVWfWDqXcecAXsVGYAYGYGbbbebXYq",(0x50),6))))
if(((3908*3770+2)%62)==0x15)then end
local yYcg={
[((sby[7]("RtftXRVAWfDeVXqGbcYGYWzfbbXftz",(0x9a),6)))]={
Idle=(0x24b9d711-0x40),Idle2=(0x6e2d9874-0x4973baf8),Idle3=(0x76c2ca608-0x737644c16),
Walk=(0x10d18312*0x2+0x316f43c),Run=(0x24b9e9b1-0x4f),Jump=((616161997+0xf7)-0xf7),
Fall=((616157476+0x47)-0x47),Swim=(0x24b9ef04-0xf),SwimIdle=(0x43b7fe5*0x2+0x1c42f535),Climb=(0x24b9cbfd-0x26),
},
[((sby[7]("bRRAqzDbXeWfVzzDGGfXfctXcqWqYY",(0x4f),3)))]={
Idle=(0x271b8e980-0x24a9d5ae8),Idle2=(0x4953b2416-0x46e1f91d1),Idle3=(0x80d4e183f-0x7d8737a16),
Walk=((656121766+0x1da)-0x1da),Run=((656118852+0x27b)-0x27b),Jump=((656117878+0x199)-0x199),
Fall=(0x9*0x4586466+0x0),Swim=(0x28*0xfa4a31+0x1),SwimIdle=(0xb*0x38e25a7+0x8),Climb=(0x3d1afc3df-0x3aa944128),
},
[((sby[7]("RtYWXzVY",(0x70),1)) .. (sby[7]("sVXXGcYs",(0x70),1)) .. (sby[7]("eGWbYzDe",(0x70),1)) .. (sby[7]("RAYsXeVY",(0x70),1)) .. (sby[7]("bYDb",(0x70),1)))]={
Idle=(0x24b8c426-0x193),Idle2=(0x16f37ce66-0x14a7f068f),Idle3=(0x2e2f1ede2-0x2ae29ca9b),
Walk=(0x24b8e1e6-0x384),Run=(0xf*0x272b883+0x5),Jump=(0x24b8cd10-0x169),
Fall=(0x294fd5f72-0x27044a141),Swim=(0x193f12a02-0x16f3854bc),SwimIdle=(0x868e178*0x2+0x13e7169b),Climb=(0x24b8bc42-0x22b),
},
[((sby[7]("cDzcsXXqtGeeYXtXetDqAzebbVRWfA",(0xb0),4)))]={
Idle=(0x12*0x2758aa9+0x6),Idle2=(0x2c43c3af-0x42),Idle3=(0x34c7548e-0x2ae),
Walk=(0x14046e63*0x2+0x43aecd4),Run=(0x1d*0x186c02b+0x1b),Jump=(0x23f70d2fe-0x2132d1188),
Fall=(0x3eb14b9*0x2+0x246d94ed),Swim=(0x2c43c773-0xff),SwimIdle=(0x2c43cc1a-0x356),Climb=((742636889+0x2b8)-0x2b8),
},
[((sby[7]("cAWtqAsqAqtcebtzsetWeAzDRzDRYG",(0xcf),1)))]={
Idle=(0x24b78517-0x9d),Idle2=((616008087+0x1b1)-0x1b1),Idle3=(0x84271b1b0-0x80d954072),
Walk=((616013216+0x2e)-0x2e),Run=(0x24b7951d-0x28f),Jump=(0x4463e15*0x2+0x1c2b10be),
Fall=((616005863+0x232)-0x232),Swim=(0x24b798d9-0x1e4),SwimIdle=(0x24b79ad8-0x33),Climb=(0x5d35f05*0x2+0x1910ba77),
},
[((sby[7]("RWRWsftGfRzqfbWAtsWeGtARGcVzRq",(0xa8),2)))]={
Idle=(0x498b6e0*0x2+0x1b881296),Idle2=(0x25*0xfe1866+0x11),Idle3=((886888594+0xff)-0xff),
Walk=(0x20227060e-0x1dd6d610d),Run=(0x24b99285-0x275),Jump=(0x10df1d2a*0x2+0x2fb5067),
Fall=(0x15*0x1bfb069+0x2),Swim=(0xff97a4b*0x2+0x4c6a57c),SwimIdle=(0x34cad54dc-0x327f3b558),Climb=(0xdcc1000*0x2+0x92153da),
},
[((sby[7]("qWXWDYqV",(0xd8),5)) .. (sby[7]("YXcWqDYD",(0xd8),5)) .. (sby[7]("DbqcccYV",(0xd8),5)) .. (sby[7]("qVXXDXqR",(0xd8),5)) .. (sby[7]("cbcc",(0xd8),5)))]={
Idle=(0x449d5384f-0x4094125f0),Idle2=(0x40942597-0x261),Idle3=((1088037547+0x1de)-0x1de),
Walk=(0x15*0x313430c+0xe),Run=(0xe710db1*0x2+0x23b2365b),Jump=(0x10541c72*0x2+0x1febfe94),
Fall=(0x10250260c-0xc1bc1c89),Swim=((1083464683+0x2ee)-0x2ee),SwimIdle=(0x54c2c883f-0x50b98203c),Climb=((1083439238+0x1a2)-0x1a2),
},
[((sby[7]("YbDbAzesseRDeWztGGReeqqefbAYcb",(0x1e),6)))]={
Idle=((782841498+0x118)-0x118),Idle2=(0x201460eb8-0x1d29cc790),Idle3=(0x3a78267d-0x1d9),
Walk=(0x22feee5cc-0x20145a7fb),Run=((782842708+0x26e)-0x26e),Jump=(0x8*0x5d52985+0x4),
Fall=(0x2ea94d14-0x33d),Swim=(0x19*0x1ddcf77+0x7),SwimIdle=(0x2ea946a3-0x1a1),Climb=((782843869+0x2c2)-0x2c2),
},
[((sby[7]("GcGceqRVWWtXWeVGRtqDqtfGctVWGX",(0x85),2)))]={
Idle=(0x4*0xd8f6499+0x0),Idle2=((910009958+0x232)-0x232),Idle3=(0x2*0x1e5ad15f+0x1),
Walk=((910034870+0x2ce)-0x2ce),Run=((910025107+0x1c7)-0x1c7),Jump=((910016857+0x16d)-0x16d),
Fall=(0x7342becac-0x6fdee65b6),Swim=(0x363ded92-0x14),SwimIdle=(0x18*0x2429503+0x1),Climb=(0x17bae45bb-0x14570ce0e),
},
[((sby[7]("eYADbzAGzeseRcDRcfGAcsDeXYqzqt",(0x1b),1)))]={
Idle=(0x3263c111-0x186),Idle2=((845400520+0x2b)-0x2b),Idle3=((901160519+0x28c)-0x28c),
Walk=(0x67edeb0d0-0x64c7ada00),Run=(0x32639348-0x43),Jump=((845398858+0xb3)-0xb3),
Fall=((845396048+0x35)-0x35),Swim=(0x12106102*0x2+0xe430c8a),SwimIdle=(0xf10e7c3*0x2+0x14420471),Climb=(0x3263ab7a-0x2d4),
},
[((sby[7]("zcftRGtzqVGsAR",(0xba),2)) .. (sby[7]("GqeRWYGYtfGRVe",(0xba),2)) .. (sby[7]("GDGDeXRYWcAbWR",(0xba),2)))]={
Idle=(0x24b91dc1-0x102),Idle2=(0x27d1376*0x2+0x1fbefe94),Idle3=((885535855+0x31c)-0x31c),
Walk=(0x3df8a8f75-0x3bad147c6),Run=(0x22*0x1148182+0x10),Jump=(0xffffe9b*0x2+0x4b93017),
Fall=(0x226d7ee2f-0x2021ede4e),Swim=((616119360+0x1a9)-0x1a9),SwimIdle=(0xc*0x30f702d+0x1),Climb=(0x24b90530-0x22e),
},
[((sby[7]("XDYDAsebszRYeGzeGfRARYqsGzAqVD",(0x1f),6)))]={
Idle=(0x89328909a-0x85298501d),Idle2=((1083214717+0x34c)-0x34c),Idle3=((1099492820+0x1f9)-0x1f9),
Walk=((1083178339+0x2d8)-0x2d8),Run=((1083216690+0x375)-0x375),Jump=(0x2451576a8-0x20484db40),
Fall=((1083189019+0x14a)-0x14a),Swim=(0x4090abfc-0x1fd),SwimIdle=(0x9*0x72c85ea+0x4),Climb=(0x11*0x3cc3cec+0x4),
},
[((sby[7]("bDRDAqzfbXzbfYbtzWWeDeYsqGccVR",(0x9),1)))]={
Idle=((707742142+0x27e)-0x27e),Idle2=(0x2a31092d-0x30a),Idle3=(0xd*0x40f5e58+0xc),
Walk=(0x321af7567-0x2f77dcd8a),Run=((707861613+0x1b7)-0x1b7),Jump=((707853694+0x1f5)-0x1f5),
Fall=(0x375fd1c64-0x34bcc7c90),Swim=(0x4c796c84f-0x49d6571f4),SwimIdle=(0x2a319dc6-0x1b),Climb=(0xf91c9df*0x2+0xb0cfdca),
},
[((sby[7]("WqXRbzqRbV",(0x7b),4)) .. (sby[7]("XAWDDGDRqY",(0x7b),4)) .. (sby[7]("DAXcqzDqXG",(0x7b),4)) .. (sby[7]("WqDGbt",(0x7b),4)))]={
Idle=(0x3bc9b1f4c-0x387760f56),Idle2=(0x5*0xaa10c77+0x2),Idle3=(0x3e738d22-0x1d3),
Walk=((891636393+0x268)-0x268),Run=(0x6a4a9552-0x35254aa9),Jump=(0x16f4785a*0x2+0x73c374e),
Fall=(0x352505a6-0x2fd),Swim=(0x78a712e*0x2+0x26107516),SwimIdle=(0x5*0xaa1242e+0x2),Climb=(0x7792fa544-0x7440ac43b),
},
[((sby[7]("VAfeXfYcRcGXtVzfbeAztbVWYYeGAD",(0xce),3)))]={
Idle=(0x2cc005b20-0x29f40556e),Idle2=(0x2cc00972-0x40),Idle3=(0x2e2ee7d86-0x2ae269921),
Walk=(0xb5e13c7*0x2+0x1603ed0f),Run=(0x2*0x1660067d+0x0),Jump=(0x21*0x15b2700+0x16),
Fall=(0xedb2e18*0x2+0xf09a322),Swim=(0x245c0d367-0x21900c324),SwimIdle=(0x2cc012980-0x29f4116e8),Climb=((750779899+0x2fe)-0x2fe),
},
[((sby[7]("AAeeVfRcGccXzVzfzeXsResWzcGWGD",(0xee),3)))]={
Idle=((657595757+0x29)-0x29),Idle2=((657568135+0x5)-0x5),Idle3=(0x6d5c015*0x2+0x271c2506),
Walk=(0x2c17a15b8-0x29a48a2bc),Run=(0xc3f83284-0x9cc68ed0),Jump=(0x18*0x1a29af4+0xa),
Fall=(0x27323256-0x304),Swim=((657560551+0x112)-0x112),SwimIdle=((657557095+0x30)-0x30),Climb=(0x4e7b939a0-0x4c07b6fd3),
},
}
local zJTV={
((sby[7]("bVsVfXAceYWqRttDVeGDWbcYqffYYW",(0xf3),6))),((sby[7]("DsscAeDXRqRqbDRDARscftAzzXGVWf",(0xd2),4))),((sby[7]("WADqYeqWqRWq",(0x7f),1)) .. (sby[7]("WfXcYeqWVAWq",(0x7f),1)) .. (sby[7]("WtDzYzqWVeVf",(0x7f),1))),((sby[7]("XzzDzbXXtVeRDbAbefDXAAeebYRcfG",(0xb3),4))),
((sby[7]("qtqtAzGeVsRAqVXbfcVqVqWbXsbzqA",(0x6d),2))),((sby[7]("DbbbRztszefDtWetWGARfAVeGXffcD",(0xe),6))),((sby[7]("cRqcRcqeXzGt",(0x8f),2)) .. (sby[7]("WYceRDWDVRGb",(0x8f),2)) .. (sby[7]("cscsRDqbcYGz",(0x8f),2))),((sby[7]("qqbGDzVVzbDecqzqssXfzDbXYGtRAz",(0x8d),4))),
((sby[7]("bqsqfcAVeXWWRetYVzffWzcYWzqXYW",(0xf4),6))),((sby[7]("WfYYcfWXDzYqGWYecYGtDtYRVDXVXs",(0x3f),5))),((sby[7]("eXbAzsAfDYeGfe",(0x6c),6)) .. (sby[7]("XDteYVbVRzeesR",(0x6c),6)) .. (sby[7]("XqYqtczVbXRWee",(0x6c),6))),((sby[7]("RsDzXbVVYGDDXXqsVRDRWbtcbDAsAA",(0x6c),1))),
((sby[7]("ceXeeAstDRAzscbfRVsfAbGReDRRqz",(0x3b),6))),((sby[7]("XGtsYWsWAW",(0x83),6)) .. (sby[7]("eADsDeAbsY",(0x83),6)) .. (sby[7]("bVYXtWseDY",(0x83),6)) .. (sby[7]("YfDfAW",(0x83),6))),((sby[7]("YczzzADqtVAtbVRVAzsGfbtYzWGfWe",(0xce),4))),((sby[7]("fDfDzXAYGctbGRqVAfWGqfRccfVAfX",(0x92),2))),
}
local _BXu={
Idle=(0x1e43e977-0x1ed),Idle2=((507766951+0x305)-0x305),Idle3=(0x4ba9c2d90-0x49c584606),
Walk=(0x97545faa-0x79104c88),Run=(0x14ceb1ff6-0x12ea73454),Jump=(0x26*0xcbe43c+0x20),
Fall=(0x1e43ee96-0x1f6),Swim=(0x423526463-0x4050e35a2),SwimIdle=(0x202871ad1-0x1e442ec10),Climb=(0x20*0xf21f1c+0xc),
}
local wS25={
idle=((sby[7]("zXeXeYzc",(0x14),6))),walk=((sby[7]("qRGAVVqs",(0x1),1))),run=((sby[7]("VzVzXc",(0xca),2))),jump=((sby[7]("eAeDeYfb",(0x3e),2))),
fall=((sby[7]("VDqWqeqG",(0x1),4))),swim=((sby[7]("WVqbVfWc",(0xae),6))),swimidle=((sby[7]("AseztAtRRDAWARRz",(0xa0),4))),climb=((sby[7]("AAAWeXbsXf",(0x1c),3))),
}
if(((384*874+2)%92)==0x15)then end
local Ic50n=nil
local TSU2=nil
if(((370*3391+3)%11)==0x0)then end
local function NTCLL()
if(((2442*1931+2)%36)==0x2)then end
local _kCX=Aoxd.LocalPlayer and Aoxd.LocalPlayer.Character
if(((2610*1410+2)%31)==0x3)then end
local AqOie=_kCX and _kCX:FindFirstChild(((sby[7]("bszGWstWzszWDe",(0x18),3))))
if sby[6](sby[10][5])~=3787874593 then error(0x9f02) end
if AqOie~=Ic50n then
Ic50n=AqOie
if(((3569*1348+5)%81)>=0x51)then end
TSU2=nil
end
return AqOie
end
local function kwxDs()
local _Zme8b=Aoxd.LocalPlayer and Aoxd.LocalPlayer.Character
local _Old2=_Zme8b and _Zme8b:FindFirstChildOfClass(((sby[7]("bAeAAYtfffReWRWR",(0xa5),1))))
if(((2854*1839+6)%63)==0x1e)then end
return _Old2 and _Old2:FindFirstChildOfClass(((sby[7]("YXcfcDcYcsYWDAYA",(0xa8),5)))),_Old2
end
local function Jks()
local aPw60,Om3=kwxDs()
return Om3 and Om3.RigType==Enum.HumanoidRigType.R6
end
if sby[6](sby[10][1])~=2050282867 then error(0x445b) end
local function bR4(_N1L,FoY8T)
if sby[6](sby[10][2])~=3370614890 then error(0x3dfe) end
local DHx,_o0BPr={},_N1L
while _o0BPr and _o0BPr~=FoY8T do
table.insert(DHx,((1+0xc0)-0xc0),_o0BPr.Name)
if(((850*378+1)%49)==0x14)then end
_o0BPr=_o0BPr.Parent
end
return table.concat(DHx,((sby[7]("Wf",(0xa2),5))))
end
if sby[6](sby[10][3])~=2048265731 then error(0xd723) end
local function zZr(M6Z,aijkV)
if sby[6](sby[10][4])~=4099076799 then error(0xb0f0) end
local _ZZjM=M6Z
for _PTpvH in string.gmatch(aijkV,((sby[7]("WcXfVzYqDb",(0x62),6))))do
_ZZjM=_ZZjM and _ZZjM:FindFirstChild(_PTpvH)
if not _ZZjM then return nil end
end
return _ZZjM
end
local function _KsKeP()
if sby[6](sby[10][5])~=3787874593 then error(0xc357) end
if TSU2 then return((0x0==0x0))end
local JJP=NTCLL()
if not JJP then return((not(0x0==0x0)))end
if sby[6](sby[10][1])~=2050282867 then error(0x8314) end
TSU2={}
for O90,ABvdi in ipairs(JJP:GetDescendants())do
if ABvdi:IsA(((sby[7]("qtfcGRGfWGGqWqWWWD",(0xe1),4))))then
TSU2[bR4(ABvdi,JJP)]=ABvdi.AnimationId
end
end
if sby[6](sby[10][2])~=3370614890 then error(0xec05) end
return((0x0==0x0))
end
if sby[6](sby[10][3])~=2048265731 then error(0x2011) end
local function cZ9mW()
if not TSU2 then return(((0x1-0x1)==0x2))end
if(((996*655+6)%63)>=0x3f)then end
local _BE75=NTCLL()
if not _BE75 then return((2<1))end
if(((987*1553+4)%78)==0x2d)then end
for GjE,_fgmZ in pairs(TSU2)do
local _aRVme=zZr(_BE75,GjE)
if _aRVme and _aRVme:IsA(((sby[7]("szYqDtDAbRDGbGbfbX",(0x4f),4))))then
pcall(function()_aRVme.AnimationId=_fgmZ end)
end
end
if(((496*358+1)%13)==0x1)then end
return(((0x1+0x0)==0x1))
end
if(((961*2232+1)%69)>=0x45)then end
local function Gx576(uWT,gzRDG)
local TJicW=uWT.Parent
if sby[6](sby[10][4])~=4099076799 then error(0x964d) end
while TJicW and TJicW~=gzRDG do
local Vf1I=wS25[string.lower(TJicW.Name)]
if sby[6](sby[10][5])~=3787874593 then error(0xb6ba) end
if Vf1I then
if Vf1I==((sby[7]("zzeqeXzs",(0x87),1)))then
if string.find(uWT.Name,((sby[7]("sAsG",(0xd4),3))))then return((sby[7]("tzWqWXGsYt",(0xe7),1)))end
if string.find(uWT.Name,((sby[7]("tVtt",(0x82),2))))then return((sby[7]("sDeAtcDftc",(0x27),3)))end
end
if(((2305*1140+6)%14)==0x5)then end
return Vf1I
end
if sby[6](sby[10][1])~=2050282867 then error(0x4221) end
TJicW=TJicW.Parent
end
return nil
end
if(((2810*2865+1)%21)==0x11)then end
local function nXE1O(BDm,CsfTs)
if sby[6](sby[10][2])~=3370614890 then error(0xb2e0) end
for yK5,WjB0s in ipairs(BDm:GetDescendants())do
if WjB0s:IsA(((sby[7]("sWDsDVDcbXDDbDbYst",(0x56),4))))then CsfTs(WjB0s)end
end
end
if(((1339*3190+6)%14)>=0xe)then end
local function _c2RP()
local V5dIL=kwxDs()
if(((1824*693+4)%60)==0x9)then end
if not V5dIL then return end
if sby[6](sby[10][3])~=2048265731 then error(0x7c58) end
for _w6ypp,_sNw in ipairs(V5dIL:GetPlayingAnimationTracks())do
pcall(function()_sNw:Stop((0x61-0x61))end)
end
end
if sby[6](sby[10][4])~=4099076799 then error(0x4d4d) end
local function _JPjq(IlKS)
if(((1471*1696+5)%45)==0x10)then end
local ssJY={}
if sby[6](sby[10][5])~=3787874593 then error(0x3834) end
local _pFAbc=kwxDs()
if not _pFAbc then
for _OEws,_TGiE in ipairs(IlKS)do ssJY[_TGiE]=((0x0==0x0))end
return ssJY,#IlKS
end
local SNh73={}
if sby[6](sby[10][1])~=2050282867 then error(0xc459) end
for UzC7,AYX in ipairs(IlKS)do
local eFo=Instance.new(((sby[7]("DbcqDYYfscbtbqeWzf",(0x41),1))))
if(((1419*3890+1)%40)>=0x28)then end
eFo.AnimationId=(sby[9])({14,1,8,1,12},{((sby[7]("bDztsezDzzzfeqebtbtqfWGWGY",(0x7d),4)))},AYX)
SNh73[#SNh73+((1+0x4a)-0x4a)]=eFo
end
if(((1395*1216+6)%50)>=0x32)then end
for _Eyk,_jps in ipairs(SNh73)do
pcall(function()_nlPGh:PreloadAsync({_jps})end)
end
local LXRw7=(0x35f-0x35f)
if(((1280*2347+1)%11)==0x7)then end
for sTB,HCp in ipairs(SNh73)do
local _HcVt7,lUk8=pcall(function()return _pFAbc:LoadAnimation(HCp)end)
local _hqA=(((1+1)==0x1))
if _HcVt7 and lUk8 then
for _eM0Mv=((1+0x24c)-0x24c),(0x6*0x1+0x4)do
if lUk8.Length>(0x21-0x21)then _hqA=(((0x1+0x0)==0x1))break end
if sby[6](sby[10][2])~=3370614890 then error(0x84ea) end
task.wait((0.05+0x1-0x1))
end
pcall(function()lUk8:Stop((0x333-0x333))end)
pcall(function()lUk8:Destroy()end)
end
ssJY[IlKS[sTB]]=_hqA
if sby[6](sby[10][3])~=2048265731 then error(0x1cf3) end
if _hqA then LXRw7=(sby[9])({8,1,14,1,17},{(0x103-0x102)},LXRw7)end
pcall(function()HCp:Destroy()end)
end
return ssJY,LXRw7
end
local function VAJB(BcK)
if sby[6](sby[10][4])~=4099076799 then error(0xa4e6) end
local D8DAo,BrB={},{}
for _xZI,IEk in pairs(BcK)do
if IEk and not BrB[IEk]then
BrB[IEk]=((1<2))
if(((2274*3314+3)%44)==0xc)then end
D8DAo[#D8DAo+(0x7-0x6)]=IEk
end
end
local HoQ0,_nnUnq=_JPjq(D8DAo)
return HoQ0,_nnUnq,#D8DAo
end
local function _l9A(_Niy,Ht9UV)
if(((3634*661+4)%57)>=0x39)then end
local z809N=NTCLL()
if not z809N or not _Niy then return(((1+1)==0x1)),(0x0-0x0),(0x1ee-0x1ee)end
if(((388*1020+2)%55)==0x16)then end
local Wwk,hMJQ5=(0x145-0x145),(0x0-0x0)
if sby[6](sby[10][5])~=3787874593 then error(0xb353) end
nXE1O(z809N,function(s22nw)
local _Iqo=Gx576(s22nw,z809N)
local vvX=_Iqo and _Niy[_Iqo]
if vvX then
local _RcKvI=Ht9UV and Ht9UV[vvX]
if _RcKvI==nil then
local _FD0uu,_HNQ13=_JPjq({vvX})
_RcKvI=_FD0uu[vvX]
end
if _RcKvI then
local _F492K=pcall(function()s22nw.AnimationId=(sby[9])({14,1,8,1,12},{((sby[7]("YecADYcAeDGGqezcfRfsbqWADY",(0x26),3)))},vvX)end)
if _F492K then Wwk=(sby[9])({8,1,14,1,17},{(0x14d-0x14c)},Wwk)else hMJQ5=(sby[9])({8,1,14,1,17},{(0x26f-0x26e)},hMJQ5)end
else
hMJQ5=(sby[9])({8,1,14,1,17},{((1+0x2d6)-0x2d6)},hMJQ5)
end
end
end)
return((not(0x1==0x0))),Wwk,hMJQ5
end
if(((4007*3242+1)%97)==0x17)then end
local function O4O()
_c2RP()
if sby[6](sby[10][1])~=2050282867 then error(0xd790) end
local _ugQ=NTCLL()
if _ugQ and _ugQ:IsA(((sby[7]("VsWfGqWXVtqWWDqXqVqc",(0xef),4))))then
pcall(function()_ugQ.Disabled=(((0x1+0x0)==0x1))end)
task.wait((0.15+0x0))
if(((1193*3698+3)%94)>=0x5e)then end
pcall(function()_ugQ.Disabled=(((1+1)==0x1))end)
end
if sby[6](sby[10][2])~=3370614890 then error(0xae08) end
local _Tc2aF=kwxDs()
if(((4037*3511+6)%73)>=0x49)then end
if not _Tc2aF then return(((0x1+0x0)==0x1))end
for V6p=((1+0x250)-0x250),(0x1ea-0x1dc)do
for _RS9,qie in ipairs(_Tc2aF:GetPlayingAnimationTracks())do
if qie.IsPlaying and qie.Length>(0x1ed-0x1ed)then return((0x0==0x0))end
end
task.wait((0.1+0x1-0x1))
end
return((2<1))
end
if(((4050*3842+2)%56)>=0x38)then end
local function xIs6()
if(((2612*3953+5)%50)==0x1e)then end
cZ9mW()
if(((3891*2138+2)%73)==0x16)then end
_c2RP()
local _gG5=NTCLL()
if _gG5 and _gG5:IsA(((sby[7]("XqYqbXstefeteGAttbAf",(0x5a),1))))then
pcall(function()_gG5.Disabled=(((2-1)==0x1))end)
task.wait((0.15*1.0))
pcall(function()_gG5.Disabled=(((1+1)==0x1))end)
end
end
local function CVug(a232)
_tkOXg:Notify({Title=((sby[7]("zYeDzRtzeeGADRAAzb",(0x81),3))),Content=a232,Icon=((sby[7]("Dq",(0x6e),4))),Duration=(0x18d-0x187)})
end
local _btMMc=zJTV[(0x2ea-0x2e9)]
if(((3617*1848+5)%46)==0xb)then end
local _DIdog=jb8:Tab({
Title=((sby[7]("DsGXAzbqftRGzeeAzW",(0xde),1))),
Icon=((sby[7]("VAcbceYV",(0x32),1))),
})
if(((1304*1405+2)%91)==0xc)then end
_DIdog:Dropdown({
Title=((sby[7]("YAYAWectDzqRYcssVXbbzAXseAtAYe",(0x2c),2))),
Desc=((sby[7]("zGGXWYXeVf",(0x6d),3)) .. (sby[7]("AfqsYRzfsA",(0x6d),3)) .. (sby[7]("fRsAzetcDc",(0x6d),3)) .. (sby[7]("GbDbDsAVsG",(0x6d),3)) .. (sby[7]("fXAq",(0x6d),3))),
Values=zJTV,
Value=_btMMc,
Callback=function(Zed)
_btMMc=Zed
end,
})
if(((3026*2516+6)%32)==0xf)then end
_DIdog:Button({
Title=((sby[7]("cWqAGRYzRcteeVAVRcAbeYzRfAbDDe",(0xc6),1))),
Desc="",
Callback=function()
if Jks()then
CVug(((sby[7]("qAGbqWXzVXVccGVeGfbAfbzWec",(0xde),5)) .. (sby[7]("qGWqqGXDVXGecsWfqtcbGcGfDq",(0xde),5)) .. (sby[7]("XRGtXDVXWcXRVqWbcXqWqfDqWe",(0xde),5)) .. (sby[7]("YqXVqYWGXzVXqDbVfqstsfDbqb",(0xde),5)) .. (sby[7]("cGXGGXGAXcGRWXceWfqzcXqeWA",(0xde),5))))
return
end
if not _KsKeP()then CVug(((sby[7]("cXVfzXRszWVR",(0x27),3)) .. (sby[7]("ectRYXGseWGR",(0x27),3)) .. (sby[7]("AXWAsXqszWAR",(0x27),3)) .. (sby[7]("beYqDARcqAXq",(0x27),3)) .. (sby[7]("YfWD",(0x27),3))));return end
local UOV,_mqZR3,gNwcF=VAJB(yYcg[_btMMc])
if _mqZR3==(0xf9-0xf9)then
CVug(((sby[7]("GWDsVYqc",(0xdd),3)))..gNwcF..((sby[7]("eqDeqcVVYVGsqbYzWRttXcVbVzXesAfstzbzAWfzeVAzAAeeRqffzqtstWzRtAsAAeetscAtzt",(0xf1),5)) .. (sby[7]("VqDDqWqcYqVeGAYsVGfWsetAfqsRtfADbYAGfWbfAzAqeXAVtXzqtRRszsAffVAWbzeqAseYeR",(0xf1),5))))
return
end
local _kxB,_QXn0,_KZ5t=_l9A(yYcg[_btMMc],UOV)
if _QXn0==(0x238-0x238)then xIs6();return end
if not O4O()then
xIs6()
CVug(((sby[7]("DDzDAqbcRtAAsXfffYzVRtfqeqGWqstqqqWsAfqD",(0xe0),4)) .. (sby[7]("zWbtAztVszRVAAzsfGAezfADWttbfefXtcVzWtAY",(0xe0),4)) .. (sby[7]("AqtsbWAGAqsftfRXzfGWRReRWzGRtAqAGcAzqqGG",(0xe0),4))))
return
end
_tkOXg:Notify({
Title=((sby[7]("eVRstceztRRfzqtsARzRtqzz",(0x8f),5))),
Content=_btMMc..((sby[7]("sDWYVWRXqcXeGtYGVVGD",(0x7a),2))).._mqZR3..((sby[7]("sR",(0xb3),2)))..gNwcF..((sby[7]("DWesRW",(0xe4),4)))
..(_KZ5t>(0x249-0x249)and(((sby[7]("fYsYYXcVbfbqYbtesqYY",(0x1b),2))).._KZ5t..((sby[7]("scfsYDqeft",(0x89),3)) .. (sby[7]("qGzeeqeADX",(0x89),3)) .. (sby[7]("DqGAYYqtbG",(0x89),3)) .. (sby[7]("szVDqeDc",(0x89),3))))or""),
Icon=((sby[7]("GccXYqDVbG",(0xc1),3))),
Duration=(0x288-0x284),
})
end,
})
if sby[6](sby[10][3])~=2048265731 then error(0x9bca) end
_DIdog:Button({
Title=((sby[7]("eGAbRRAzbY",(0x14),1)) .. (sby[7]("AeeGfDzDtz",(0x14),1)) .. (sby[7]("fbfAzseXbz",(0x14),1)) .. (sby[7]("eWtAfDAzzR",(0x14),1)) .. (sby[7]("AV",(0x14),1))),
Desc=((sby[7]("VWVqzsYeXVeVDfzfAW",(0x86),6)) .. (sby[7]("bYAzVeVeVWVGcYVqWs",(0x86),6)) .. (sby[7]("sscqDRzXbRYctAbbsD",(0x86),6)) .. (sby[7]("YXcDzVDAYbttbcsD",(0x86),6))),
Callback=function()
local OEJ=NTCLL()
if not OEJ then CVug(((sby[7]("fsXeqeGzVeYeWbDzcD",(0x53),4)) .. (sby[7]("RDVAcDfYYzVYGYYbDV",(0x53),4)) .. (sby[7]("efsVDeDXDYbDbssA",(0x53),4))));return end
if not cZ9mW()then
_KsKeP()
_l9A(_BXu,nil)
end
O4O()
_tkOXg:Notify({Title=((sby[7]("AetebWAefVsXAGAqee",(0xe0),2))),Content=((sby[7]("AsbYzqtfbzbXtezWbGfqbYzcfssXbV",(0xa2),5))),Icon=((sby[7]("DqbWbYszsY",(0x77),2))),Duration=(0x1e-0x1b)})
end,
})
_DIdog:Button({
Title=((sby[7]("AAzVeRRbYAcV",(0x42),1)) .. (sby[7]("AGztecRscRct",(0x42),1)) .. (sby[7]("AAzWeYRYYGXt",(0x42),1)) .. (sby[7]("AAzDse",(0x42),1))),
Desc=((sby[7]("btRXtXAcbfsVfseYccGGYscDqsqXGtDfVAWf",(0x10),1)) .. (sby[7]("bqAcfqADsRzVfesXDYGGYqDVqsqXWfDqWYGb",(0x10),1))),
Callback=function()
local oYD5=NTCLL()
if not oYD5 then CVug(((sby[7]("GcYYXqGAYRXR",(0x49),5)) .. (sby[7]("GDYDXtGWDWcW",(0x49),5)) .. (sby[7]("GzYYXRGRctXD",(0x49),5)) .. (sby[7]("tqzRbqbGeeeq",(0x49),5)) .. (sby[7]("sYbz",(0x49),5))));return end
_KsKeP()
nXE1O(oYD5,function(e7E)
pcall(function()e7E.AnimationId=""end)
end)
_c2RP()
if oYD5:IsA(((sby[7]("AXRGfRftGqqsWRGDqGcY",(0xe8),2))))then
pcall(function()oYD5.Disabled=((1<2))end)
end
_tkOXg:Notify({Title=((sby[7]("fWqcVRGGYqXfWeYGYz",(0x5a),4))),Content=((sby[7]("qcAcRXWVqfAeVsqzGWqDfVGD",(0xfe),3)) .. (sby[7]("AXGcGXqqfAfezbfzAWAXcVAD",(0xfe),3))),Icon=((sby[7]("VeczcfcVXf",(0xbe),2))),Duration=(0x1d-0x1a)})
end,
})
_DIdog:Button({
Title=((sby[7]("AqVYRXqbXqfXqWDA",(0xe8),6)) .. (sby[7]("VAAYRYXbqDWsYXVf",(0xe8),6)) .. (sby[7]("ffAWcGWeGGYtVAWY",(0xe8),6))),
Desc="",
Callback=function()
local RCEDd,Efq,qy0H=VAJB(yYcg[_btMMc])
if Efq==qy0H then
_tkOXg:Notify({Title=((sby[7]("sRGDGssDAADWefzcestDsAfW",(0xe8),3))),Content=(sby[9])({8,1,14,1,8,2,14,2,8,3,14,3,12,12,12,12,12},{((sby[7]("fYeGYX",(0x61),1))),((sby[7]("eW",(0x90),2))),((sby[7]("qcDbscVXbAzDXRqz",(0x36),2)) .. (sby[7]("XtXVVfbRzecDbcee",(0x36),2)) .. (sby[7]("XzVeYsszcfzGDDXe",(0x36),2)) .. (sby[7]("DbbVVDsWDqXReD",(0x36),2)))},_btMMc,Efq,qy0H),Icon=((sby[7]("WcGXsqAVAG",(0x91),3))),Duration=(0x2*0x2+0x1)})
elseif Efq==(0x0-0x0)then
_tkOXg:Notify({Title=((sby[7]("VRVfsYcXDGeGYfsqAtDfzeRD",(0x6e),6))),Content=(sby[9])({8,1,14,1,8,2,14,2,12,12,12},{((sby[7]("eWfAzRWDGX",(0x1c),1))),((sby[7]("XszscYVbADRXcffXbV",(0xf6),3)) .. (sby[7]("DsssfXYzADzXRtfXDs",(0xf6),3)) .. (sby[7]("DzbsXccbVDDccRWXbe",(0xf6),3)) .. (sby[7]("DYfztDqXVAtXVb",(0xf6),3)))},_btMMc,qy0H),Icon=((sby[7]("VA",(0xba),6))),Duration=((7+0x318)-0x318)})
else
_tkOXg:Notify({Title=((sby[7]("eXRXtsAzszssRGzYDDGbXsXc",(0x17),1))),Content=(sby[9])({8,1,14,1,8,2,14,2,8,3,14,3,12,12,12,12,12},{((sby[7]("bcbGsD",(0x1e),3))),((sby[7]("zR",(0x2b),3))),((sby[7]("WcttqfzGYtWWXVYzfVsRsztXqAbcXDqbbYqsGetVReRXbWsAqf",(0x5a),3)) .. (sby[7]("tRezbXsfADbDezXYssXztVeeVDXqDAYYAtbfRWWAcWAVeezV",(0x5a),3)))},_btMMc,Efq,qy0H),Icon=((sby[7]("fAfRGsGXWs",(0xc9),6))),Duration=(0x130-0x12a)})
end
end,
})
if(((1927*1296+3)%59)==0x23)then end
local XPX=((sby[7]("zXfqzRAesRssAfzAbttYezsG",(0x1c),5)))
local _Kl8Q={
{Key=((sby[7]("qbGqGfWe",(0xe5),4))),Title=((sby[7]("sXbGAVbetAfAVWbfsfsGbR",(0x3a),6)))},
{Key=((sby[7]("XzXcXqXW",(0x75),6))),Title=((sby[7]("WRWsGVWsYssYARRb",(0xe9),4)))},
{Key=((sby[7]("tWfVRD",(0xd7),1))),Title=((sby[7]("zbsqbztWGYXtDs",(0xc5),5)))},
{Key=((sby[7]("fztbADAD",(0x62),5))),Title=((sby[7]("tcDesfqGVcsqGqtq",(0x11),3)))},
{Key=((sby[7]("fXtqtVtq",(0xd1),3))),Title=((sby[7]("eRbcbRbVttGWcYYR",(0x46),5)))},
{Key=((sby[7]("ttzAeGeW",(0x93),4))),Title=((sby[7]("beYtDfDGtqGWVccs",(0x52),4)))},
{Key=((sby[7]("VWWVWXWcGc",(0x81),5))),Title=((sby[7]("zeDDbfbGsGADWXbsYz",(0x62),4)))},
}
local R3Tie={XPX}
for iCghE,_Fn8jX in ipairs(zJTV)do
R3Tie[#R3Tie+(0x17c-0x17b)]=_Fn8jX
end
local _JHGgw={}
for HA8,_YPmw in ipairs(_Kl8Q)do
_JHGgw[_YPmw.Key]=XPX
end
local _ejtm=_DIdog:Section({
Title=((sby[7]("VfsXDDcWbAsYXWbWeYYtebtqDfzGzV",(0x9b),4))),
Opened=(((2-1)==0x1)),
})
if sby[6](sby[10][4])~=4099076799 then error(0x361e) end
for _tcz0,iTmx in ipairs(_Kl8Q)do
local DvTLH=iTmx.Key
_ejtm:Dropdown({
Title=iTmx.Title,
Desc=((sby[7]("WYYeDtVeccWRcAGYqXYstttzeffXRbAXzseRfAeWYV",(0x77),1)) .. (sby[7]("WDXeXYVeXeWzcGVeVWYztstReqAGRXADeDzAftbGDz",(0x77),1))),
Values=R3Tie,
Value=XPX,
Callback=function(ruSDL)
_JHGgw[DvTLH]=ruSDL
end,
})
end
if(((3987*1211+3)%92)>=0x5c)then end
_ejtm:Button({
Title=((sby[7]("cRXVfttDsYRebVYAVXYRDG",(0x59),3)) .. (sby[7]("RDbAtWtGVsXcbeRDbebD",(0x59),3))),
Desc=((sby[7]("ttcVWscWVWqAqVWfzffctAbVfDYeWVebcsccVbWDVXeAAXcettfVWWfzRAAADVDf",(0x66),3)) .. (sby[7]("eXcbGDADetDXtsXtqVReRWAWYfqGVfRADXeAAWDcReGWzbVsfcebADVXctAXYz",(0x66),3))),
Callback=function()
if Jks()then
CVug(((sby[7]("ezffzYAAzqsVRDYtcbtzbffYsVcRGRGRYDfeADbDRDtqAcbzbf",(0x1b),1)) .. (sby[7]("esAcbtAAzWeYRYYGXtGfXWcXXYqsGVDzWeAAbVRcAzYRYVWXqq",(0x1b),1))))
return
end
if not _KsKeP()then CVug(((sby[7]("cYRAzfWsfVzWWcAqqYVVWXfDbRRsWseAefqADb",(0x61),3)) .. (sby[7]("VtXRbbXtzVeDeWbGGqDXAXbWbYDYbcqXtqXVGq",(0x61),3))));return end
local hmUT2,_EdA8k={},(0x259-0x259)
for z21,Ii3 in ipairs(_Kl8Q)do
local WLry=_JHGgw[Ii3.Key]
local kqIr=yYcg[WLry]
if kqIr then
hmUT2[Ii3.Key]=kqIr[Ii3.Key]
_EdA8k=(sby[9])({8,1,14,1,17},{(0x8d-0x8c)},_EdA8k)
else
hmUT2[Ii3.Key]=_BXu[Ii3.Key]
end
end
hmUT2.Idle2=hmUT2.Idle
hmUT2.Idle3=hmUT2.Idle
hmUT2.SwimIdle=hmUT2.Swim
local GhB,mtm=VAJB(hmUT2)
if mtm==(0x0-0x0)then
CVug(((sby[7]("DVWWGesDRWAAzqtGsXtDbDeARtYGcDVcYbYtXAWYqsYqff",(0xd5),1)) .. (sby[7]("WzDAGRAYbbADRfzfeDbGfeeeecWbXDXfqWDqVAcWqAGbsq",(0xd5),1)) .. (sby[7]("qqqzYftWfteqteteAbzRbtRVbVXcGbcYDRqtGVqVDcGeRf",(0xd5),1))))
return
end
local xbxlU,_bUnY,_wTF9=_l9A(hmUT2,GhB)
if _bUnY==(0x115-0x115)then xIs6();return end
if not O4O()then
xIs6()
CVug(((sby[7]("ceWWVtDqGYVDDsGsGbYXVqqtYtRefAscfcAVsffWAsbzfGtWeGtWfAeetRfs",(0xeb),5)) .. (sby[7]("cWWDqcDGqXqADcWRqtYYGzqXYfRtRzsDtXRWsARAAqbzRqfYeVAsfbeztRft",(0xeb),5))))
return
end
_tkOXg:Notify({
Title=((sby[7]("VYzfztcDDYszYbsesXYDsDtqDcAttA",(0xa3),4))),
Content=_EdA8k..((sby[7]("DeYccfWz",(0x46),2)) .. (sby[7]("VWDczscX",(0x46),2)) .. (sby[7]("sRVcbDDA",(0x46),2)) .. (sby[7]("beDRcRbG",(0x46),2)) .. (sby[7]("sVDzcY",(0x46),2)))
..(_wTF9>(0x139-0x139)and(((sby[7]("DRzYRebctztVsVtWGRDz",(0xe1),4))).._wTF9..((sby[7]("fRqXGtGAcRqXGAsYRstY",(0x9c),1)) .. (sby[7]("VsXXWtcqqGVXYctRfz",(0x9c),1))))or((sby[7]("sVeYAADRqqcWbsRfqXGXGeDstVWcXA",(0xd4),3)))),
Icon=((sby[7]("btRXAzzVRb",(0xa9),3))),
Duration=(0x2ad-0x2a9),
})
end,
})
local Aoxd,ZYU,_YraMI,Fav
do
local m0oG=20182
while m0oG~=24471 do
if m0oG==20182 then
Aoxd=game:GetService(((sby[7]("GzVcXfDbAVDAsc",(0xe6),3))))
m0oG=21296
elseif m0oG==21296 then
ZYU=Aoxd.LocalPlayer
m0oG=30012
elseif m0oG==30012 then
_YraMI=((sby[7]("WcGbGtGDqD",(0xfd),2)) .. (sby[7]("fcGAfVWeWe",(0xfd),2)) .. (sby[7]("fWqsfVGDGf",(0xfd),2)) .. (sby[7]("RcfzGqGDWA",(0xfd),2)))
m0oG=19538
elseif m0oG==19538 then
Fav=((sby[7]("GAWqGWqAWGWXVbqRYADA",(0xf3),4)) .. (sby[7]("cGGGWcGYWfWVqeVAqcDA",(0xf3),4)) .. (sby[7]("GfWVGDWzqzqXqWVAqcDA",(0xf3),4)) .. (sby[7]("GtGcqbWtqbqtVbqfcbVf",(0xf3),4)) .. (sby[7]("WRWeWeXGqfqcqz",(0xf3),4)))
m0oG=24471
else
m0oG=24471
end
end
end
if(((3272*2355+2)%84)==0x34)then end
local PBF3t={
RangeMultiplier=(0xe-0xd),
SizeMultiplier=(0x176-0x175),
}
local mKZe,eKt,_daeR
do
local qeF4=12078
while qeF4~=28263 do
if qeF4==12078 then
mKZe={}
qeF4=20179
elseif qeF4==20179 then
eKt={}
qeF4=30108
elseif qeF4==30108 then
_daeR=((sby[7]("zzRtfWzDWeRDeDfWWYAbGXqD",(0x4),4)))
qeF4=28263
else
qeF4=28263
end
end
end
if sby[6](sby[10][5])~=3787874593 then error(0x5edc) end
local function _QwP(jqz,_fWoya)
if _fWoya==(0xbe-0xbd)then return jqz end
if typeof(jqz)==((sby[7]("DYAcsXVqcqzG",(0x31),3)))then
return(sby[9])({8,1,8,2,3},{},jqz,_fWoya)
end
if(((3436*394+3)%40)==0xb)then end
local _pxA={}
for ty4n,mRa in ipairs(jqz.Keypoints)do
table.insert(_pxA,NumberSequenceKeypoint.new(mRa.Time,mRa.Value*_fWoya))
end
return NumberSequence.new(_pxA)
end
if sby[6](sby[10][1])~=2050282867 then error(0xdee7) end
local function _hJkfQ(gAUy,_Fr1)
if(((3792*897+6)%96)>=0x60)then end
local _s4v=Instance.new(((sby[7]("tGftRbfVRARqRqRRtAWbWeGeGbWtWc",(0x72),5))))
_s4v.Texture=_Fr1.Texture or Fav
if sby[6](sby[10][2])~=3370614890 then error(0xe567) end
_s4v.Color=_Fr1.Color or ColorSequence.new(Color3.new((0x36f-0x36e),(0x1d1-0x1d0),((1+0x2f6)-0x2f6)))
if sby[6](sby[10][3])~=2048265731 then error(0x639f) end
_s4v.Size=_QwP(_Fr1.Size or NumberSequence.new((0x20d-0x20c)),PBF3t.SizeMultiplier)
if(((1074*785+2)%14)==0xb)then end
_s4v.Transparency=_Fr1.Transparency or NumberSequence.new((0x0-0x0))
if sby[6](sby[10][4])~=4099076799 then error(0x1902) end
_s4v.Lifetime=_Fr1.Lifetime or NumberRange.new((0x26-0x25),((2+0x2e)-0x2e))
_s4v.Rate=_Fr1.Rate or(0x2fe-0x2e0)
_s4v.Speed=_Fr1.Speed or NumberRange.new(((1+0x210)-0x210),(0x2e4-0x2e1))
local S8Pd=_Fr1.SpreadAngle or Vector2.new((0xf78-0xec4),((180+0x8e)-0x8e))
local _BY1O=PBF3t.RangeMultiplier
_s4v.SpreadAngle=Vector2.new(
math.clamp(S8Pd.X*_BY1O,(0x0-0x0),(0x25*0x9+0x1b)),
math.clamp(S8Pd.Y*_BY1O,((0+0xeb)-0xeb),(0x1ef0-0x1d88))
)
if sby[6](sby[10][5])~=3787874593 then error(0xe5fe) end
_s4v.Rotation=_Fr1.Rotation or NumberRange.new((0x0-0x0),(0x43f-0x2d7))
_s4v.RotSpeed=_Fr1.RotSpeed or NumberRange.new(-(0x6*0xf+0x0),((90+0x173)-0x173))
if sby[6](sby[10][1])~=2050282867 then error(0xfe47) end
_s4v.Acceleration=_Fr1.Acceleration or Vector3.new((0x292-0x292),(0x3*0x1+0x0),((0+0x180)-0x180))
if sby[6](sby[10][2])~=3370614890 then error(0x30a4) end
_s4v.Drag=_Fr1.Drag or(0x1be-0x1bc)
if sby[6](sby[10][3])~=2048265731 then error(0x840d) end
_s4v.LightEmission=_Fr1.LightEmission or(0x2cb-0x2ca)
if sby[6](sby[10][4])~=4099076799 then error(0xa16f) end
_s4v.LightInfluence=_Fr1.LightInfluence or(0x28c-0x28c)
if sby[6](sby[10][5])~=3787874593 then error(0x1eb8) end
_s4v.EmissionDirection=_Fr1.EmissionDirection or Enum.NormalId.Top
if(((3757*3666+1)%23)>=0x17)then end
_s4v.ZOffset=(0.2*1.0)
_s4v.Parent=gAUy
return _s4v
end
if sby[6](sby[10][1])~=2050282867 then error(0xc0a0) end
local function _QcsmI(PzM,Pfe,Thf,KCw)
local _Y7ahu=Instance.new(((sby[7]("sGzqzVAstGfAADAtAGAW",(0xda),5))))
if sby[6](sby[10][2])~=3370614890 then error(0x1f0e) end
_Y7ahu.Color=Pfe
_Y7ahu.Range=math.clamp((Thf or(0x2*0x2+0x8))*PBF3t.RangeMultiplier,(0.1*1.0),(0x5dc-0x5a0))
_Y7ahu.Brightness=KCw or(0x28a-0x288)
if(((3633*2355+5)%46)==0xd)then end
_Y7ahu.Shadows=((not(0x0==0x0)))
_Y7ahu.Parent=PzM
return _Y7ahu
end
local function _jgfOM(KA6k,nXFY1,_ajZL,coIt,_fhAA)
if sby[6](sby[10][3])~=2048265731 then error(0xa728) end
local S2YwR=Instance.new(((sby[7]("DzXYXeXWczczcDcXXR",(0x21),5))))
S2YwR.Adornee=KA6k
S2YwR.FillColor=_ajZL
S2YwR.OutlineColor=coIt or _ajZL
S2YwR.FillTransparency=_fhAA or(0.5+0x0)
S2YwR.OutlineTransparency=((0+0x296)-0x296)
if sby[6](sby[10][4])~=4099076799 then error(0xfd82) end
S2YwR.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if sby[6](sby[10][5])~=3787874593 then error(0x71fd) end
S2YwR.Parent=nXFY1
if(((3847*3590+2)%44)>=0x2c)then end
return S2YwR
end
local function _qHM()
if sby[6](sby[10][1])~=2050282867 then error(0x1863) end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB((0x44b-0x34c),(0x19*0x2+0xa),(0x13*0x3+0x3))),
ColorSequenceKeypoint.new((0.2+0x0),Color3.fromRGB((0x16*0xb+0xd),(0x3ae-0x2fa),(0x0-0x0))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x3*0x55+0x0),(0x13*0xd+0x8),(0x1c*0x2+0x4))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x217-0x1db),((255+0x380)-0x380),(0x23*0x3+0xf))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((60+0x24a)-0x24a),(0xd*0xd+0xb),(0x17c-0x7d))),
ColorSequenceKeypoint.new((1.0+0x0),Color3.fromRGB((0x4b0-0x3e8),((80+0x2f6)-0x2f6),(0x2*0x7f+0x1))),
})
end
if(((2357*25+3)%40)==0xb)then end
local _HQc={}
local function NgEL(_JsS9,_X5zU)
if sby[6](sby[10][2])~=3370614890 then error(0x55af) end
_X5zU=_X5zU or{}
return function(oEdX)
if sby[6](sby[10][3])~=2048265731 then error(0xc2ce) end
_hJkfQ(oEdX,{
Color=ColorSequence.new(_JsS9),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1b-0x1b),_X5zU.Size or(0.8+0x1-0x1)),
NumberSequenceKeypoint.new((0x1bc-0x1bb),(0x170-0x170)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xdd-0xdd),_X5zU.StartAlpha or(0.1+0x0)),
NumberSequenceKeypoint.new((0xb-0xa),(0x191-0x190)),
}),
Lifetime=_X5zU.Lifetime or NumberRange.new((0x244-0x243),(0x2b2-0x2b0)),
Rate=_X5zU.Rate or(0x19*0x2+0x0),
Speed=_X5zU.Speed or NumberRange.new((0x4b-0x48),(0x2*0x2+0x3)),
Acceleration=_X5zU.Acceleration or Vector3.new((0x94-0x94),(0x3*0x2+0x2),(0x15-0x15)),
Drag=_X5zU.Drag or(0x2*0x1+0x0),
})
if _X5zU.Light~=(((1+1)==0x1))then
_QcsmI(oEdX,_JsS9,_X5zU.Range or(0xb1-0xa5),_X5zU.Brightness or((2+0x93)-0x93))
end
end
end
if sby[6](sby[10][4])~=4099076799 then error(0xf840) end
local function cm9c(v15pX,DP8z,pk6)
return function(Kjxva)
if(((834*4020+6)%21)==0xd)then end
_QcsmI(Kjxva,v15pX,DP8z or((16+0xc9)-0xc9),pk6 or(0x69-0x66))
if sby[6](sby[10][5])~=3787874593 then error(0x84d5) end
_hJkfQ(Kjxva,{
Color=ColorSequence.new(v15pX),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6+0x0)),
NumberSequenceKeypoint.new(((1+0x365)-0x365),(0x47-0x47)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xa1)-0xa1),(0.6+0x0)),
NumberSequenceKeypoint.new((0x28a-0x289),((1+0xdf)-0xdf)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=(0x7*0x2+0x8),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Acceleration=Vector3.new((0x1db-0x1db),(0.5+0x1-0x1),(0xda-0xda)),
Drag=(0x296-0x28e),
})
end
end
do
local _q52A=24738
while _q52A~=22141 do
if _q52A==24738 then
_HQc[((sby[7]("tzGtWWtDVeGDADWWVYfbqXcD",(0x24),4)))]=NgEL(Color3.fromRGB(((255+0x229)-0x229),((140+0xbf)-0xbf),(0x2dd-0x2dd)))
_q52A=16560
elseif _q52A==16560 then
_HQc[((sby[7]("qzRGYfYWYcVbDYttRXAbVqGR",(0x7),3)))]=NgEL(Color3.fromRGB((0x352-0x2a8),((70+0x17e)-0x17e),(0x3*0x2+0xf9)))
_q52A=29531
elseif _q52A==29531 then
_HQc[((sby[7]("XfVcqWXXVVWXcVWVVtcRGXGX",(0x5f),5)))]=NgEL(Color3.fromRGB((0x44*0x2+0x77),(0x40*0x2+0x57),(0x288-0x288)))
_q52A=27689
elseif _q52A==27689 then
_HQc[((sby[7]("DAGeWYsYRbRYzGfbzftXeRsY",(0xd5),1)))]=NgEL(Color3.fromRGB(((0+0x6c)-0x6c),(0x9f6-0x960),(0x24e-0x14f)))
_q52A=10381
elseif _q52A==10381 then
_HQc[((sby[7]("RttYsXffAYebRcWcttftfDAq",(0xb7),2)))]=NgEL(Color3.fromRGB(((0+0x375)-0x375),(0x24*0x7+0x3),((120+0xc9)-0xc9)))
_q52A=32496
elseif _q52A==32496 then
_HQc[((sby[7]("RcctXeGcXYDGXqGzVsDeqtRc",(0x67),1)))]=NgEL(Color3.fromRGB((0x3f8-0x2f9),((50+0x92)-0x92),(0x1c*0x1+0x16)))
_q52A=31954
elseif _q52A==31954 then
_HQc[((sby[7]("GeYAceXAVWWsDsVVRYbqtDtA",(0x8e),1)))]=NgEL(Color3.fromRGB((0x1b*0x2+0xc9),(0x6f9-0x690),(0x6*0x1e+0x0)))
_q52A=13864
elseif _q52A==13864 then
_HQc[((sby[7]("GADtDtGVYWYDVXYAcRVtYeXV",(0x48),5)))]=NgEL(Color3.fromRGB(((0+0xa1)-0xa1),(0xaf5-0x9f6),(0x24c-0x166)))
_q52A=22141
else
_q52A=22141
end
end
end
if(((387*2458+6)%79)==0x30)then end
_HQc[((sby[7]("qRccbXceYczqbAYYtRsbzXAY",(0x7e),6)))]=function(q4o)
if(((182*2692+4)%95)==0x48)then end
_hJkfQ(q4o,{
Color=_qHM(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x28e-0x28e),(0.9*1.0)),
NumberSequenceKeypoint.new((0x121-0x120),(0x1f1-0x1f1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.1*1.0)),
NumberSequenceKeypoint.new((0xe-0xd),(0x6-0x5)),
}),
Lifetime=NumberRange.new(((1+0x104)-0x104),(0x54-0x52)),
Rate=((60+0x132)-0x132),
Speed=NumberRange.new(((3+0x281)-0x281),(0x11a-0x113)),
Acceleration=Vector3.new((0x1fe-0x1fe),(0x8*0x1+0x0),(0x75-0x75)),
Drag=(0xfa-0xf8),
})
if sby[6](sby[10][1])~=2050282867 then error(0xd2bb) end
_QcsmI(q4o,Color3.fromRGB((0x451-0x352),((255+0x1cb)-0x1cb),(0x11ee-0x10ef)),(0x150-0x142),(0x2*0x1+0x0))
end
do
local c8Ut=10266
while c8Ut~=26755 do
if c8Ut==10266 then
_HQc[((sby[7]("GVWGYYWqWDbGXYVYzRbtYWtb",(0x9e),6)))]=cm9c(Color3.fromRGB((0x35*0x2+0x95),(0x3ae-0x2af),(0x1c1-0xc2)),((18+0x11e)-0x11e),(0x4c-0x48))
c8Ut=29750
elseif c8Ut==29750 then
_HQc[((sby[7]("AbsqzWtAzesAtsztsffXbsbb",(0x23),5)))]=cm9c(Color3.fromRGB((0x5fa-0x4fb),(0x16*0x6+0x12),(0xd-0xd)),(0xa*0x1+0x6),(0x201-0x1fe))
c8Ut=27906
elseif c8Ut==27906 then
_HQc[((sby[7]("AqtscesqbDfzzqtYzAeqsYAt",(0xd5),3)))]=cm9c(Color3.fromRGB((0x14*0x2+0x82),(0x39c-0x356),(0x11*0x2+0xdd)),(0xc0-0xb0),(0x3f-0x3c))
c8Ut=30220
elseif c8Ut==30220 then
_HQc[((sby[7]("qRYRWsYfqfzsXtYffsqRcRDs",(0x80),3)))]=cm9c(Color3.fromRGB((0x185-0x185),(0x40d-0x377),(0x77*0x2+0x11)),((16+0x1e2)-0x1e2),(0x31-0x2e))
c8Ut=12704
elseif c8Ut==12704 then
_HQc[((sby[7]("VfDRDAqDcXDeXVVYVsXeqVVq",(0x56),5)))]=cm9c(Color3.fromRGB((0x0-0x0),(0x27*0x6+0x15),((120+0x1a4)-0x1a4)),(0x30-0x20),(0x2*0x1+0x1))
c8Ut=21446
elseif c8Ut==21446 then
_HQc[((sby[7]("XWGsWqXXVVWXcWqcqDcAVWGG",(0xdf),5)))]=cm9c(Color3.fromRGB((0x13ec-0x12ed),((50+0x17b)-0x17b),(0x514-0x4e2)),(0x180-0x170),(0x36-0x33))
c8Ut=32729
elseif c8Ut==32729 then
_HQc[((sby[7]("sfsqXteGteYqztAtDcAWAAsb",(0xff),2)))]=cm9c(Color3.fromRGB(((0+0x6c)-0x6c),(0x42a-0x32b),(0x5*0x2e+0x0)),((16+0x281)-0x281),(0x267-0x264))
c8Ut=26755
else
c8Ut=26755
end
end
end
_HQc[((sby[7]("XDYctzYYDeAceWzzfqttRsWz",(0x4a),6)))]=function(_y7Ao6)
local _sNwxt=_QcsmI(_y7Ao6,Color3.fromRGB((0x5*0x33+0x0),((0+0x1da)-0x1da),(0x17c-0x17c)),(0x338-0x326),(0x78-0x74))
_hJkfQ(_y7Ao6,{
Color=_qHM(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1a4-0x1a4),(1.6*1.0)),
NumberSequenceKeypoint.new((0x27-0x26),(0x30a-0x30a)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x102-0x102),(0.6+0x0)),
NumberSequenceKeypoint.new((0xfd-0xfc),((1+0x187)-0x187)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2+0x1-0x1)),
Rate=(0x4*0x2+0xe),
Speed=NumberRange.new((0.3*1.0),(1.2+0x0)),
Drag=(0x2*0x2+0x4),
})
task.spawn(function()
local QfAQL=(0x35b-0x35b)
while _y7Ao6.Parent do
QfAQL=(sby[9])({8,1,14,1,17,14,2,10},{(0.01+0x1-0x1),(0x34c-0x34b)},QfAQL)
_sNwxt.Color=Color3.fromHSV(QfAQL,(0x319-0x318),((1+0x202)-0x202))
task.wait((0.05+0x0))
end
end)
end
if(((1310*2538+1)%84)==0x5)then end
_HQc[((sby[7]("GWGeeWRXqttXGVVYRzqAXRff",(0x9a),2)))]=function(hHpGp)
_hJkfQ(hHpGp,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xe8)-0xe8),Color3.fromRGB((0x1b8-0xb9),(0x76*0x2+0x4),(0x39*0x2+0x24))),
ColorSequenceKeypoint.new((0.4+0x1-0x1),Color3.fromRGB((0x27d8-0x26d9),(0x405-0x379),((0+0x270)-0x270))),
ColorSequenceKeypoint.new((0x9-0x8),Color3.fromRGB((0x1b*0x2+0x4c),((20+0x12a)-0x12a),(0x208-0x208))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x77-0x77),(1.8+0x0)),
NumberSequenceKeypoint.new((0xf1-0xf0),(0x10-0x10)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x35e)-0x35e),(0.15+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x145)-0x145),(0x12-0x11)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1+0x1-0x1)),
Rate=((90+0x320)-0x320),
Speed=NumberRange.new(((2+0x1fd)-0x1fd),(0x78-0x73)),
SpreadAngle=Vector2.new((0x14*0x1+0x5),(0x12*0x1+0x7)),
Acceleration=Vector3.new(((0+0x13)-0x13),(0x2*0x2+0x8),(0x48-0x48)),
Drag=(0x8-0x7),
})
if(((3194*2669+4)%73)==0x48)then end
_QcsmI(hHpGp,Color3.fromRGB((0x22*0x7+0x11),(0x1b*0x2+0x42),(0x233-0x233)),(0x5*0x2+0xa),(0x69-0x64))
end
if sby[6](sby[10][2])~=3370614890 then error(0x7b4e) end
_HQc[((sby[7]("eRebYRsqAsDqtcAebXtXfYzR",(0xed),2)))]=function(_nAEk)
_hJkfQ(_nAEk,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x11f-0x20),(0x1fe-0xff),(0x36*0x2+0x93))),
ColorSequenceKeypoint.new(((1+0x1ee)-0x1ee),Color3.fromRGB((0x3c0-0x348),(0xd*0xf+0x5),(0x35f-0x260))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x204-0x204),(0.9*1.0)),
NumberSequenceKeypoint.new((0x18-0x17),(0x68-0x68)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x0)),
NumberSequenceKeypoint.new((0x11-0x10),((1+0x21f)-0x21f)),
}),
Lifetime=NumberRange.new((0x1f5-0x1f4),(0x24-0x22)),
Rate=((45+0xf2)-0xf2),
Speed=NumberRange.new((0x292-0x291),(0x22d-0x22a)),
Acceleration=Vector3.new((0x6f-0x6f),-(0x169-0x167),((0+0x238)-0x238)),
Drag=((3+0x163)-0x163),
})
if sby[6](sby[10][3])~=2048265731 then error(0xb74e) end
_QcsmI(_nAEk,Color3.fromRGB((0x2e4-0x258),(0x257-0x185),(0x429-0x32a)),(0x180-0x170),(0x3*0x1+0x0))
end
if sby[6](sby[10][4])~=4099076799 then error(0x9fb6) end
_HQc[((sby[7]("GVctYVVYczYRVfctDeqsXscW",(0xcd),5)))]=function(mfIJ)
if(((343*2039+3)%80)>=0x50)then end
_hJkfQ(mfIJ,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0xaf5-0x9f6),(0x1eb-0xec),(0x2b*0x2+0xa9))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0x8*0x11+0x4),((200+0x25f)-0x25f),((255+0x310)-0x310))),
ColorSequenceKeypoint.new((0x2a2-0x2a1),Color3.fromRGB((0x1b*0x2+0x6),(0xd20-0xca8),(0xf*0x11+0x0))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x30b-0x30b),(1.2+0x0)),
NumberSequenceKeypoint.new((0x11a-0x119),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2dc-0x2dc),(0x343-0x343)),
NumberSequenceKeypoint.new((0x53-0x52),((1+0x23e)-0x23e)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4*1.0)),
Rate=(0x1b*0x4+0xc),
Speed=NumberRange.new((0xe4-0xde),(0xb*0x1+0x3)),
Acceleration=Vector3.new((0x0-0x0),(0x0-0x0),(0x218-0x218)),
Drag=(0x2*0x2+0x0),
RotSpeed=NumberRange.new(-((360+0x10f)-0x10f),(0x323-0x1bb)),
})
_QcsmI(mfIJ,Color3.fromRGB((0x26*0x3+0x6),(0x256-0x1a2),((255+0x69)-0x69)),(0x2*0x2+0x10),(0xd-0x8))
end
_HQc[((sby[7]("RefYRDfRXYYcqAAbGXRfYbAq",(0xcb),3)))]=function(_Grb)
if sby[6](sby[10][5])~=3787874593 then error(0xaabf) end
_hJkfQ(_Grb,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x229-0x229),Color3.fromRGB(((255+0x2ac)-0x2ac),((255+0xc2)-0xc2),(0x17*0x2+0xae))),
ColorSequenceKeypoint.new((0x2f5-0x2f4),Color3.fromRGB(((180+0x197)-0x197),(0x2cd-0x1f1),(0x3*0x2+0xf9))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x161-0x161),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5+0x1-0x1),(1.0+0x0)),
NumberSequenceKeypoint.new((0x28-0x27),(0x2dc-0x2dc)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x17c-0x17c),((0+0x327)-0x327)),
NumberSequenceKeypoint.new((0.5+0x1-0x1),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x17-0x16),(0x26-0x25)),
}),
Lifetime=NumberRange.new((0.8+0x0),(1.8+0x0)),
Rate=(0x25*0x1+0x21),
Speed=NumberRange.new((0.5+0x1-0x1),(0x6-0x4)),
Acceleration=Vector3.new(((0+0x23)-0x23),(0x9b-0x99),(0x42-0x42)),
Drag=(0xc4-0xc0),
})
_QcsmI(_Grb,Color3.fromRGB((0x50*0x2+0x5f),(0x1fe-0xff),(0xb*0x12+0x2)),(0x2d3-0x2c7),(0x2e-0x2c))
end
if sby[6](sby[10][1])~=2050282867 then error(0x1c08) end
_HQc[((sby[7]("AcbtAXebDfqVDbfWRWDttGRf",(0x6),3)))]=function(vq6)
if sby[6](sby[10][2])~=3370614890 then error(0x561f) end
_hJkfQ(vq6,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1a*0x2+0x8),((60+0x7f)-0x7f),(0x2*0x2+0x42))),
ColorSequenceKeypoint.new(((1+0x276)-0x276),Color3.fromRGB(((15+0x86)-0x86),(0x1ef-0x1e0),(0x2cc-0x2b8))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1c-0x1c),(1.2*1.0)),
NumberSequenceKeypoint.new(((1+0x2e9)-0x2e9),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x21-0x21),(0.4+0x1-0x1)),
NumberSequenceKeypoint.new((0x1a4-0x1a3),((1+0xe4)-0xe4)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x3*0xa+0x0),
Speed=NumberRange.new((0xb-0xa),(2.5+0x0)),
Acceleration=Vector3.new((0x10b-0x10b),(0x3*0x1+0x1),(0x1b3-0x1b3)),
Drag=(0xb1-0xae),
LightEmission=(0x0-0x0),
})
end
if(((2404*2340+3)%73)>=0x49)then end
_HQc[((sby[7]("tGfWfqAAcbWsRzqtWWfeXYVW",(0x29),4)))]=function(_HQy)
_hJkfQ(_HQy,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x25-0x25),Color3.fromRGB(((120+0xb9)-0xb9),(0x27*0x2+0xb1),(0x15*0x2+0xb2))),
ColorSequenceKeypoint.new((0xa3-0xa2),Color3.fromRGB((0x92-0x92),(0x17c0-0x1720),(0x9*0xd+0x3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.4+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0xa9)-0xa9),(0x273-0x273)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x86-0x86),(0.5+0x1-0x1)),
NumberSequenceKeypoint.new((0x1f5-0x1f4),(0x24e-0x24d)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x0)),
Rate=(0x1a9-0x190),
Speed=NumberRange.new((0.5+0x1-0x1),(1.5*1.0)),
Acceleration=Vector3.new((0x1d7-0x1d7),(0x246-0x243),(0x14c-0x14c)),
Drag=(0xc3-0xbe),
})
_QcsmI(_HQy,Color3.fromRGB((0x213-0x1c3),(0x5fa-0x4fb),(0x1450-0x1388)),((16+0x1f0)-0x1f0),(0x98-0x95))
end
if(((209*23+3)%76)==0x25)then end
_HQc[((sby[7]("GVVDRYcAcsGzcsYDWGXRYRqD",(0x63),2)))]=function(I6QQ)
_hJkfQ(I6QQ,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x6a)-0x6a),Color3.fromRGB((0x15*0xc+0x3),(0xbe0-0xb22),(0xfc-0x20))),
ColorSequenceKeypoint.new((0x19-0x18),Color3.fromRGB(((255+0x38)-0x38),(0x8*0xf+0x0),((180+0x2cb)-0x2cb))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x284-0x284),(0.6+0x1-0x1)),
NumberSequenceKeypoint.new((0x11-0x10),(0.3+0x1-0x1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e1-0x2e1),(0.1*1.0)),
NumberSequenceKeypoint.new((0xe6-0xe5),(0x81-0x80)),
}),
Lifetime=NumberRange.new((0x2*0x1+0x0),(3.5+0x0)),
Rate=(0x18*0x1+0x6),
Speed=NumberRange.new((0.5+0x0),(1.5*1.0)),
Acceleration=Vector3.new(((0+0x52)-0x52),-((3+0x255)-0x255),(0x0-0x0)),
Drag=(0x27f-0x27e),
})
end
if(((4076*2404+6)%15)==0x9)then end
_HQc[((sby[7]("RAzGeWYzYAcXRcqeqseqRDWA",(0xf4),3)))]=function(uKWnk,XTXN)
if sby[6](sby[10][3])~=2048265731 then error(0x8fee) end
_jgfOM(XTXN,uKWnk.Parent,Color3.fromRGB((0xd*0x13+0x8),(0xb*0x13+0x6),(0xcc-0xcc)),Color3.fromRGB((0x38*0x2+0x8f),(0x23*0x2+0xb9),(0x1a04-0x1950)),(0.45+0x1-0x1))
_QcsmI(uKWnk,Color3.fromRGB((0x1a*0x9+0x15),(0x407-0x330),(0x138-0x138)),((14+0x8a)-0x8a),((2+0x53)-0x53))
end
if sby[6](sby[10][4])~=4099076799 then error(0x7dea) end
_HQc[((sby[7]("bbAzRbsbRttWsYRsfWezRsfz",(0xe5),4)))]=function(q6LqK,mhjt)
if sby[6](sby[10][5])~=3787874593 then error(0xbfa5) end
local q8r=_jgfOM(mhjt,q6LqK.Parent,Color3.fromRGB((0x2e1-0x2e1),(0x1f*0x8+0x7),(0x3c*0x2+0x87)),Color3.fromRGB((0x14*0xc+0xf),(0x3e-0x3e),((255+0x5d)-0x5d)),(0.5+0x1-0x1))
task.spawn(function()
local k9g=(0x0-0x0)
while q8r.Parent do
k9g=(sby[9])({8,1,14,1,17,14,2,10},{(0.01+0x0),(0x1f-0x1e)},k9g)
q8r.FillColor=Color3.fromHSV(k9g,(0x16-0x15),(0x33c-0x33b))
q8r.OutlineColor=Color3.fromHSV((k9g+(0.5+0x0))%((1+0x2f2)-0x2f2),(0x230-0x22f),(0x316-0x315))
task.wait((0.05*1.0))
end
end)
if(((4032*3375+1)%46)>=0x2e)then end
_QcsmI(q6LqK,Color3.fromRGB((0x90-0x90),(0x21de-0x20df),(0x2*0x7f+0x1)),(0x242-0x234),(0x2*0x1+0x0))
end
if(((236*3879+4)%29)==0x2)then end
_HQc[((sby[7]("YcWGRtscAstDstfAfVbYAztG",(0xfc),5)))]=function(PAP)
if sby[6](sby[10][1])~=2050282867 then error(0xd522) end
_hJkfQ(PAP,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2a-0x2a),Color3.fromRGB((0x94c-0x8c0),(0x7*0x8+0x4),((255+0x166)-0x166))),
ColorSequenceKeypoint.new(((1+0x35a)-0x35a),Color3.fromRGB((0x5c8-0x5a0),(0x20a-0x20a),(0x1a*0x3+0x2))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x187)-0x187),(1.6+0x0)),
NumberSequenceKeypoint.new((0x10f-0x10e),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x270-0x270),(0.2*1.0)),
NumberSequenceKeypoint.new(((1+0x13b)-0x13b),((1+0x19d)-0x19d)),
}),
Lifetime=NumberRange.new((1.2+0x1-0x1),(2.2*1.0)),
Rate=(0x7*0x2+0x29),
Speed=NumberRange.new((0x28a-0x288),(0x5*0x1+0x0)),
Acceleration=Vector3.new((0x290-0x290),-(0x2b3-0x2af),(0x238-0x238)),
Drag=(0x92-0x8f),
})
_QcsmI(PAP,Color3.fromRGB((0xe*0xa+0x0),(0x384-0x348),(0x13ec-0x12ed)),(0x3*0x6+0x0),(0x24-0x20))
end
if(((555*2882+4)%34)>=0x22)then end
_HQc[((sby[7]("sfttAXzeffAceeRXWzttGsqeAzGGcs",(0xf8),4)))]=function(B7cV)
_hJkfQ(B7cV,{
Color=_qHM(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xb5-0xb5),(1.0*1.0)),
NumberSequenceKeypoint.new((0x15d-0x15c),((0+0x1ff)-0x1ff)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),((0+0x2b1)-0x2b1)),
NumberSequenceKeypoint.new(((1+0x8e)-0x8e),(0x1b-0x1a)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x5f0-0x5a0),
Speed=NumberRange.new((0x2*0x2+0x0),(0x87-0x7e)),
Acceleration=Vector3.new((0x0-0x0),(0x3*0x1+0x0),(0xbc-0xbc)),
Drag=(0x20-0x1f),
})
if sby[6](sby[10][2])~=3370614890 then error(0x5567) end
_QcsmI(B7cV,Color3.fromRGB((0xef1-0xdf2),(0x23*0x7+0xa),(0x4d*0x2+0x65)),(0x2be-0x2ae),(0x3*0x1+0x0))
end
local y0FU={
((sby[7]("GYXbYAWVDDXVqVYAbqVcDWsV",(0x70),4))),((sby[7]("XGsbsYYRtqzRDRebAAbfttRR",(0xbb),4))),((sby[7]("RWAezzfcReeAfsqstWqfVGAX",(0xb2),2))),((sby[7]("XtqqqVXVVWWDcXWAVRctVeGV",(0x60),5))),((sby[7]("YebWtqbbzWRfeVsVGeReRGWX",(0x41),6))),((sby[7]("qVXsszcGDszDbeYetVbYzDRA",(0x79),6))),((sby[7]("zAbXeAAseDbsAfsDeGtzbWes",(0x1d),5))),((sby[7]("qRXDqfcbWzVcYRtRfAeDRbAb",(0xa3),1))),
((sby[7]("RsGYqfRXcsqRfXVfXcGYcVYX",(0x42),4))),
((sby[7]("qVqYRGccXffYVGYGWbczYXqR",(0x6b),2))),((sby[7]("tztADDReRYsAtDfDzffXfteY",(0xd4),2))),((sby[7]("XsXtGYDzDXqtXYbYVRDqDGcc",(0x45),2))),((sby[7]("RGczVXffXVVfGWYYYDWfYWDz",(0x4c),4))),((sby[7]("fRDzcWfVtfbAVctVGsVbecVX",(0x3c),3))),((sby[7]("WscWXzGAYeXAGsYtXfVXcscb",(0x43),5))),((sby[7]("DttAAAbtRGttsRfVfcztfRfD",(0xd9),4))),
((sby[7]("YGYVqAbWstVVYYsAcXsebRYA",(0x2e),2))),
((sby[7]("teRecfGesDGGRYWceXbGeWYY",(0x6f),3))),((sby[7]("YqbbAqeRbDfReteXWeRetzqq",(0x32),6))),((sby[7]("qDcAsDDVXteVszDqARzDscfe",(0x6d),6))),((sby[7]("DzDfWqXYDGqXstsDcRsezsXq",(0x38),2))),((sby[7]("qVGYVWDeGfVeseRttAztAVbX",(0xb0),1))),((sby[7]("fzAscbWYWfXXVzGfDRXAXqbD",(0xcd),6))),((sby[7]("sztDRVzAtqbztDeqstWfYzXG",(0xfe),1))),
((sby[7]("zsWsYfWseXRGtYtccXqVAWbY",(0x6f),3))),((sby[7]("WXcRzXXbDAXVqbqGqWztXqWf",(0xf6),3))),((sby[7]("AscWRfcWYYVbXYWRXXWetGYR",(0x97),3))),((sby[7]("qeXbYWqDbeYGVDDWsYXbbXzDXYsttX",(0x84),4))),
}
local function jjTzC()
local _O5f=ZYU.Character
if(((148*471+5)%65)==0x31)then end
if _O5f and _O5f:FindFirstChild(((sby[7]("YcYzYfscsYbceDzX",(0x4e),1)) .. (sby[7]("DRDGYAbWzbbzzteX",(0x4e),1))))then
return _O5f
end
return nil
end
local function kLTS(a84yG)
if sby[6](sby[10][3])~=2048265731 then error(0x1909) end
local DTnvq=a84yG:FindFirstChild(_YraMI)
if(((1598*2480+3)%33)>=0x21)then end
if not DTnvq then
DTnvq=Instance.new(((sby[7]("qsWXqAVRczqz",(0x9b),6))))
DTnvq.Name=_YraMI
DTnvq.Parent=a84yG
end
return DTnvq
end
if sby[6](sby[10][4])~=4099076799 then error(0xc012) end
local function Jdqhk(ijbGW,_HKTW,WXc)
if sby[6](sby[10][5])~=3787874593 then error(0xa9f2) end
local cqr6B=Instance.new(((sby[7]("WAXWXWYq",(0x2d),1))))
cqr6B.Name=((sby[7]("tDRsRzRtWXGDVVWqGbGq",(0x79),5)))
if sby[6](sby[10][1])~=2050282867 then error(0x31ec) end
cqr6B.Size=Vector3.new((0.2+0x0),(0.2+0x0),(0.2+0x1-0x1))
cqr6B.Transparency=(0x75-0x74)
if sby[6](sby[10][2])~=3370614890 then error(0x81dd) end
cqr6B.CanCollide=((not(0x0==0x0)))
cqr6B.CanTouch=(((0x1-0x1)==0x2))
cqr6B.CanQuery=(((1+1)==0x1))
cqr6B.Massless=((0x0==0x0))
if(((2918*2558+5)%36)>=0x24)then end
cqr6B.CFrame=WXc.CFrame
cqr6B.Parent=ijbGW
local _sxOZ=Instance.new(((sby[7]("zWzbsYzVAszqebebeteVAstYtYtX",(0x7c),4))))
_sxOZ.Part0=cqr6B
if sby[6](sby[10][3])~=2048265731 then error(0x92e7) end
_sxOZ.Part1=WXc
if sby[6](sby[10][4])~=4099076799 then error(0xa9bb) end
_sxOZ.Parent=cqr6B
if(((390*1995+4)%24)>=0x18)then end
return cqr6B
end
local function UFRLV(FhPQ)
local jCV1A=jjTzC()
if sby[6](sby[10][5])~=3787874593 then error(0x64e2) end
if not jCV1A then
_tkOXg:Notify({
Title=((sby[7]("RbbcsbWqXYcX",(0x3b),5))),
Content=((sby[7]("szAGfzzsGARseeRXGG",(0xf6),4)) .. (sby[7]("stReAqztGtfeebRbRA",(0xf6),4)) .. (sby[7]("sAAsfGzeGRGezWRsWR",(0xf6),4)) .. (sby[7]("szAbtXzzRRGReeGXWt",(0xf6),4)) .. (sby[7]("sAfWffzsADfY",(0xf6),4))),
Icon=((sby[7]("zsDzeetetfAfAeRtfRGs",(0xea),6)) .. (sby[7]("zqeteftVtsARAeRfRfGA",(0xea),6))),
Duration=(0x69-0x66),
})
return((2<1))
end
local KtmRK=jCV1A:FindFirstChild(((sby[7]("zszWzzzeAVtf",(0x89),1)) .. (sby[7]("bbeGsXzXAqAc",(0x89),1)) .. (sby[7]("eWeXeXeR",(0x89),1))))
local bgl=kLTS(jCV1A)
if sby[6](sby[10][1])~=2050282867 then error(0xfbc1) end
if mKZe[FhPQ]then
mKZe[FhPQ]:Destroy()
if sby[6](sby[10][2])~=3370614890 then error(0xbc48) end
mKZe[FhPQ]=nil
end
local B6NG=Instance.new(((sby[7]("AfAeAVRcfGAG",(0xe5),6))))
if sby[6](sby[10][3])~=2048265731 then error(0x2879) end
B6NG.Name=(sby[9])({14,1,8,1,12},{((sby[7]("eceYeA",(0x8),6)))},FhPQ)
B6NG.Parent=bgl
if sby[6](sby[10][4])~=4099076799 then error(0x599b) end
local sNvze=Jdqhk(B6NG,jCV1A,KtmRK)
local gLad=_HQc[FhPQ]
if(((1544*1020+3)%27)==0x10)then end
if gLad then
local eJxQ,ORu3=pcall(gLad,sNvze,jCV1A,KtmRK)
if sby[6](sby[10][5])~=3787874593 then error(0x41a2) end
if not eJxQ then
warn(((sby[7]("DfXecXGeVfYYWfXcbeqcYbYfctAt",(0x49),2)) .. (sby[7]("sqVRqYGsVDXeWWcVXsqYsRbeczGD",(0x49),2))),ORu3)
end
end
if sby[6](sby[10][1])~=2050282867 then error(0xca61) end
mKZe[FhPQ]=B6NG
return(((0x1+0x0)==0x1))
end
if sby[6](sby[10][2])~=3370614890 then error(0x6826) end
local function dJ8r(_QGF)
local _EbY=mKZe[_QGF]
if _EbY then
_EbY:Destroy()
if(((2292*864+4)%29)==0x15)then end
mKZe[_QGF]=nil
return(((2-1)==0x1))
end
return(((0x1-0x1)==0x2))
end
local function JxyV()
local _HO8=ZYU.Character
if not _HO8 then
mKZe={}
if sby[6](sby[10][3])~=2048265731 then error(0x145d) end
return
end
if sby[6](sby[10][4])~=4099076799 then error(0x9450) end
local _kGIlQ=_HO8:FindFirstChild(_YraMI)
if(((61*3356+3)%93)>=0x5d)then end
if _kGIlQ then
_kGIlQ:Destroy()
end
if sby[6](sby[10][5])~=3787874593 then error(0xf425) end
mKZe={}
end
local function _IkE()
if sby[6](sby[10][1])~=2050282867 then error(0x838b) end
local _I9juq=jjTzC()
if not _I9juq then return end
local _r8Q={}
for vli in pairs(mKZe)do
table.insert(_r8Q,vli)
end
if#_r8Q==(0x192-0x192)then return end
if sby[6](sby[10][2])~=3370614890 then error(0xa96c) end
local xcS=_I9juq:FindFirstChild(((sby[7]("tAzGDYXb",(0xab),3)) .. (sby[7]("sARGADVz",(0xab),3)) .. (sby[7]("stbGADfs",(0xab),3)) .. (sby[7]("stXWVDAs",(0xab),3))))
local _abv=kLTS(_I9juq)
if sby[6](sby[10][3])~=2048265731 then error(0x7526) end
for HqKEk,vdeCE in ipairs(_r8Q)do
if mKZe[vdeCE]then
mKZe[vdeCE]:Destroy()
if(((712*2902+3)%94)==0x13)then end
mKZe[vdeCE]=nil
end
local _y4pk=Instance.new(((sby[7]("cYcqXzYeYDcD",(0x6e),6))))
_y4pk.Name=(sby[9])({14,1,8,1,12},{((sby[7]("GbzRVA",(0x2e),3)))},vdeCE)
if sby[6](sby[10][4])~=4099076799 then error(0x1481) end
_y4pk.Parent=_abv
if sby[6](sby[10][5])~=3787874593 then error(0x77ca) end
local _ifG2r=Jdqhk(_y4pk,_I9juq,xcS)
local sgg=_HQc[vdeCE]
if sgg then
pcall(sgg,_ifG2r,_I9juq,xcS)
end
if sby[6](sby[10][1])~=2050282867 then error(0xc270) end
mKZe[vdeCE]=_y4pk
end
end
local function rAifz()
if sby[6](sby[10][2])~=3370614890 then error(0x3237) end
local ejNV={}
for F8TqL in pairs(mKZe)do
table.insert(ejNV,F8TqL)
end
if sby[6](sby[10][3])~=2048265731 then error(0x29ce) end
if#ejNV==(0x84-0x84)then
return((sby[7]("cfGeqf",(0xd1),1)))
end
table.sort(ejNV)
return table.concat(ejNV,((sby[7]("RWXsXA",(0x48),4))))
end
local GCN=jb8:Tab({
Title=((sby[7]("YeDWAezDbGRDeqzeGqRRRDqz",(0x39),6))),
Icon=((sby[7]("bDbWsfbssVbsbDst",(0xc0),5))),
})
if sby[6](sby[10][4])~=4099076799 then error(0x6f51) end
local Wpn80=nil
if sby[6](sby[10][5])~=3787874593 then error(0xce26) end
local function sEyi()
if sby[6](sby[10][1])~=2050282867 then error(0xab34) end
if next(mKZe)==nil then return end
if sby[6](sby[10][2])~=3370614890 then error(0x81cb) end
if Wpn80 then
task.cancel(Wpn80)
end
Wpn80=task.delay((0.25+0x1-0x1),function()
Wpn80=nil
_IkE()
end)
end
if(((1155*3252+6)%33)==0x10)then end
GCN:Dropdown({
Title=((sby[7]("AtsfsbtbzXbG",(0x26),5)) .. (sby[7]("AfztsetseszW",(0x26),5)) .. (sby[7]("AWzXzetszDbG",(0x26),5))),
Desc="",
Values=y0FU,
Value=((sby[7]("eqfbtDeVAWfDzXfAARztsezV",(0x90),5))),
Callback=function(JRU)
_daeR=JRU
end,
})
GCN:Slider({
Title=((sby[7]("fRbXcYGccGXGqVVqqqDWWtVR",(0x61),1))),
Desc=((sby[7]("WAXWDsqXqqGDceWRqAsG",(0x80),1)) .. (sby[7]("DfYcVbcfVXXtVDqeYDRD",(0x80),1)) .. (sby[7]("DYGzYqXWXVWcVtDsGeAt",(0x80),1)) .. (sby[7]("WtDbDVqeWWqecsqXqc",(0x80),1))),
Step=(0.1+0x1-0x1),
Value={Min=(0.2+0x0),Max=(0x2*0x2+0x0),Default=((1+0xb0)-0xb0)},
Callback=function(_S6fVC)
PBF3t.RangeMultiplier=_S6fVC
sEyi()
end,
})
GCN:Slider({
Title=((sby[7]("XesWqfWqGXDbsXzAbXXsqWRR",(0xe7),3))),
Desc=((sby[7]("qsDDYWXVqYGW",(0x5b),5)) .. (sby[7]("qsDsXzXGWfqf",(0x5b),5)) .. (sby[7]("qeYfYfXGGqVG",(0x5b),5))),
Step=(0.1+0x0),
Value={Min=(0.2*1.0),Max=((5+0x161)-0x161),Default=(0x2b7-0x2b6)},
Callback=function(VI8QR)
PBF3t.SizeMultiplier=VI8QR
sEyi()
end,
})
if sby[6](sby[10][3])~=2048265731 then error(0x2b38) end
GCN:Button({
Title=((sby[7]("zcbReVtAbszbWcYfXGVzXzVz",(0x29),1))),
Desc="",
Callback=function()
if UFRLV(_daeR)then
_tkOXg:Notify({
Title=((sby[7]("qRcsfAcDVbGccRcGqs",(0x72),2))),
Content=((sby[7]("RXWGXtfRGcYRczWVbzVsVRsVXzbAeR",(0xa6),6)))..rAifz(),
Icon=((sby[7]("zXeReqeARezRzWzzzVAc",(0xd1),5)) .. (sby[7]("ffztztebeczbztzbes",(0xd1),5))),
Duration=(0x2*0x2+0x0),
})
end
end,
})
GCN:Button({
Title=((sby[7]("tWXqWsbV",(0x8a),3)) .. (sby[7]("XDDDqsYc",(0x8a),3)) .. (sby[7]("bXYqqAYX",(0x8a),3)) .. (sby[7]("VWDqfebV",(0x8a),3)) .. (sby[7]("Rezc",(0x8a),3))),
Desc=((sby[7]("DAAbeqbztfeGbDRtAYzeAtGRebWbWfeDGWqWtVVzVz",(0xd6),4)) .. (sby[7]("DsADAVbAeRtRssRefYsYGqRYezRefReYqsfRtYqtVR",(0xd6),4))),
Callback=function()
if dJ8r(_daeR)then
_tkOXg:Notify({
Title=((sby[7]("sYebYfscefDYeqecsA",(0xfe),2))),
Content=((sby[7]("bsYRVqzqDXXqzseeYqsDeqbs",(0x10),2))).._daeR..((sby[7]("zVAVzWszffqA",(0x5c),6)) .. (sby[7]("beAXeWszfWet",(0x5c),6)) .. (sby[7]("sqtAGsze",(0x5c),6)))..rAifz(),
Icon=((sby[7]("tGttAXAeAG",(0x2c),2))),
Duration=(0x4*0x1+0x0),
})
else
_tkOXg:Notify({
Title=((sby[7]("qzDGzAbXAAeG",(0xa9),3))),
Content=((sby[7]("stARAestfWAtbcfzRcbtRf",(0x80),5)) .. (sby[7]("tqsDRqAWsAAffYbbfbtW",(0x80),5))),
Icon=((sby[7]("DtDeYDbeDDbVtGsssssYsq",(0x53),4))),
Duration=(0x3*0x1+0x0),
})
end
end,
})
if sby[6](sby[10][4])~=4099076799 then error(0x7d7d) end
GCN:Button({
Title=((sby[7]("WbGqtbftqVAtWtGcRWcqXffc",(0x93),2))),
Desc=((sby[7]("RqszRDRszffzGteVfbGVAz",(0xbf),2)) .. (sby[7]("bXfRRfzsGAAYeWfWfstqGf",(0xbf),2)) .. (sby[7]("RVRAsVtDGRzDWtGGtAVzVb",(0xbf),2))),
Callback=function()
JxyV()
eKt={}
_tkOXg:Notify({
Title=((sby[7]("ADDtXfDVYAGWVqfbXV",(0x7a),3))),
Content=((sby[7]("XzbWeYbYzRAXebsbfGzVtWWe",(0x4c),6)) .. (sby[7]("bsXqtsYcbGAVDYsbfRsXecWz",(0x4c),6)) .. (sby[7]("YcYqteYGztAVebeYfAzsefWs",(0x4c),6))),
Icon=((sby[7]("XfWseVstVD",(0x66),3))),
Duration=(0x2*0x1+0x1),
})
end,
})
if(((3022*2643+6)%52)>=0x34)then end
ZYU.CharacterRemoving:Connect(function()
eKt={}
for _wNtF in pairs(mKZe)do
table.insert(eKt,_wNtF)
end
mKZe={}
end)
ZYU.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
mKZe={}
for WZA1H,_HuX in ipairs(eKt)do
UFRLV(_HuX)
end
eKt={}
end)
if sby[6](sby[10][5])~=3787874593 then error(0xd214) end
local ezXK=jb8:Tab({
Title=((sby[7]("sGbscebGDXXcsszbDbeeAAbe",(0xe),2))),
Icon=((sby[7]("qbVRVYqGVYqYqAqDWeXRXWcRXW",(0x13),5))),
})
if(((3770*2315+2)%79)==0x28)then end
local ezXK=ezXK:Section({Title=((sby[7]("DYzVtzbWAefR",(0xde),4))),Opened=(((0x1+0x0)==0x1))})
local tepdq=game:GetService(((sby[7]("cYqfqcVAXfcqczceXAYbYe",(0x12),4))))
if(((652*328+4)%26)==0xb)then end
local Aoxd=game:GetService(((sby[7]("zVtRDbfczRVeVD",(0x45),3))))
if sby[6](sby[10][1])~=2050282867 then error(0x7baf) end
local dN7Qv=game:GetService(((sby[7]("XsVeVDXDXzcqcVXXYGYV",(0x1f),4))))
local xX3=game:GetService(((sby[7]("qqVeVXqfDzXXDz",(0x9),1))))
local m20iI=Aoxd.LocalPlayer
if sby[6](sby[10][2])~=3370614890 then error(0xfdaa) end
local _YsAAz=""
local YF6=nil
local function qTR(ejJJ,Ytu,JOps)
if(((1716*661+1)%89)==0x33)then end
pcall(function()
game:GetService(((sby[7]("sAfYVVAztXGRtbsVDtRc",(0xa6),3)))):SetCore(((sby[7]("fDqfWGWAqAVY",(0xe7),2)) .. (sby[7]("GXWzWeWXqsWX",(0xe7),2)) .. (sby[7]("GYWtqsWX",(0xe7),2))),{
Title=ejJJ,
Text=Ytu,
Duration=JOps or((3+0x2a7)-0x2a7),
})
end)
end
if sby[6](sby[10][3])~=2048265731 then error(0x7e5c) end
local function CN7N2(Bp6Zw)
local _z3g9X,XmpV=pcall(function()
return game:HttpGet(((sby[7]("RtGVGRWAqVDsWsWYXsYtYDbDbetXztzRAYtetXRXzRWGGsGcDV",(0xe6),1)) .. (sby[7]("fqcYXXWbqVqYccczGVYtYDscbzbbeYfRAftqAVRzRfGWGqXc",(0xe6),1)))..Bp6Zw,((1<2)))
end)
if _z3g9X then
local nHM=tepdq:JSONDecode(XmpV)
if nHM and nHM.data and#nHM.data>((0+0x3b)-0x3b)then
return nHM.data[(0x1a-0x19)].id,nHM.data[(0xd8-0xd7)].name,nHM.data[(0x2f2-0x2f1)].displayName
end
end
return nil,nil,nil
end
if sby[6](sby[10][4])~=4099076799 then error(0xa842) end
local function gOXS(eYE,YYl8K)
if(((1411*840+6)%57)==0x2e)then end
local N3dN=Aoxd:GetCharacterAppearanceAsync(YYl8K)
for jzc,_EoV0c in pairs(eYE:GetChildren())do
if _EoV0c:IsA(((sby[7]("VeVAVVcGXsccXeXcce",(0x75),6))))or _EoV0c:IsA(((sby[7]("zVsXsVsXsG",(0x42),5))))or _EoV0c:IsA(((sby[7]("eDtAAzRRfY",(0x2a),2))))or _EoV0c:IsA(((sby[7]("etscststzWbGbGbYzczG",(0xc3),5))))then
_EoV0c:Destroy()
end
end
for pPd,Bbp6 in pairs(N3dN:GetChildren())do
if Bbp6:IsA(((sby[7]("sADcDzRVte",(0x89),3))))or Bbp6:IsA(((sby[7]("RzttfRfDGX",(0xc0),1))))or Bbp6:IsA(((sby[7]("ezbcezebfDtbtYfqfqGG",(0x82),1))))then
Bbp6.Parent=eYE
elseif Bbp6:IsA(((sby[7]("fRtWfYfAfbGAGRqYVR",(0xbb),1))))then
eYE.Humanoid:AddAccessory(Bbp6)
end
end
if(((3451*1761+4)%26)>=0x1a)then end
if N3dN:FindFirstChild(((sby[7]("RXfffqfX",(0xcf),4))))then
if eYE:WaitForChild(((sby[7]("qWRAqsDD",(0x84),3)))):FindFirstChild(((sby[7]("czDRYWsG",(0x4e),1))))then
eYE.Head.face:Destroy()
end
N3dN.face.Parent=eYE.Head
else
if(((1610*3340+6)%97)>=0x61)then end
if eYE:WaitForChild(((sby[7]("AtectAtf",(0x98),4)))):FindFirstChild(((sby[7]("RssDbXRV",(0xf2),3))))then
eYE.Head.face:Destroy()
end
if(((711*2363+3)%74)>=0x4a)then end
local HxaCy=Instance.new(((sby[7]("qfqAVbVVqe",(0x98),6))))
if(((2858*3123+1)%37)==0x1c)then end
HxaCy.Face=((sby[7]("DccWAAebYD",(0x74),3)))
HxaCy.Name=((sby[7]("WsReDAsf",(0x8e),3)))
if(((1536*3368+4)%31)==0x11)then end
HxaCy.Texture=((sby[7]("WRGDWRqDWDVcVe",(0xd3),2)) .. (sby[7]("GeWXWAYsYGYtVs",(0xd3),2)) .. (sby[7]("WAXeWRqVqAqWVs",(0xd3),2)) .. (sby[7]("WtWtWWYzVzVVct",(0xd3),2)))
if(((510*3969+1)%94)>=0x5e)then end
HxaCy.Transparency=(0x22b-0x22b)
HxaCy.Parent=eYE.Head
end
if sby[6](sby[10][5])~=3787874593 then error(0x4d73) end
local _rXc5=eYE.Parent
if(((637*3841+1)%17)>=0x11)then end
eYE.Parent=nil
if(((3565*275+5)%48)==0x2a)then end
eYE.Parent=_rXc5
end
if(((336*1919+5)%94)==0x9)then end
local function _chSf(_xSt,ixhhn)
local _qPRf9=m20iI:FindFirstChild(((sby[7]("WtXVcVYtDADsessceA",(0x2e),1))))
if sby[6](sby[10][1])~=2050282867 then error(0x593c) end
if not _qPRf9 then return end
local DfJ=_qPRf9:FindFirstChild(((sby[7]("XqXAcecDXYDW",(0xb2),2))))
if not DfJ then return end
local xDW2=DfJ:FindFirstChild(((sby[7]("DeXcYcXW",(0x3f),4)) .. (sby[7]("XYXRbsYW",(0x3f),4)) .. (sby[7]("XbXtbAYe",(0x3f),4)) .. (sby[7]("XfYtYGYb",(0x3f),4))))
if sby[6](sby[10][2])~=3370614890 then error(0x1167) end
if not xDW2 then return end
if(((3689*566+6)%32)==0xe)then end
local hEft=xDW2:FindFirstChild(((sby[7]("GbGRWeqeWVqGqYYs",(0xd4),2))))
if sby[6](sby[10][3])~=2048265731 then error(0x1ccd) end
if not hEft then return end
if(((278*3586+5)%20)==0x7)then end
local _aLD=hEft:FindFirstChild(((sby[7]("tztqtRReAtRGAA",(0xf2),6))))
if not _aLD then return end
if sby[6](sby[10][4])~=4099076799 then error(0x8988) end
local wYl9=_aLD:FindFirstChild(_xSt)
if sby[6](sby[10][5])~=3787874593 then error(0xdc19) end
if wYl9 and wYl9:FindFirstChild(((sby[7]("szAeAXtbAetsfWtetctG",(0xdd),5))))and wYl9.PlayerInfo:FindFirstChild(((sby[7]("AsWbWezzztstVRWA",(0x3f),3))))then
wYl9.PlayerInfo.Username.Text=ixhhn
end
end
local MolBL,Jkme,_mcBD,uq0z,Q3i,ufbDw
do
local Z2Ii=22404
while Z2Ii~=25414 do
if Z2Ii==22404 then
MolBL=(((0x1-0x1)==0x2))
Z2Ii=24994
elseif Z2Ii==24994 then
Jkme=((2+0x256)-0x256)
Z2Ii=18705
elseif Z2Ii==18705 then
_mcBD={}
Z2Ii=9764
elseif Z2Ii==9764 then
uq0z=nil
Z2Ii=18451
elseif Z2Ii==18451 then
Q3i=nil
Z2Ii=23414
elseif Z2Ii==23414 then
ufbDw=nil
Z2Ii=25414
else
Z2Ii=25414
end
end
end
if(((2686*3270+3)%73)==0x39)then end
local function wO5C(_z3J89)
if not _z3J89 or _z3J89==""or#_z3J89<(0x2*0x1+0x0)then
return nil
end
if _mcBD[_z3J89]then
return _mcBD[_z3J89]
end
local HgQLW,KQtc=pcall(function()
local VR7g=((sby[7]("WRGAWbqfVWGfWDGcYzDVsXbssseWzWtDtVbDfeRGWAGq",(0xf4),1)) .. (sby[7]("WzWtGAqfqecYWYcbDWYtAesVsbetzRtGtztbRbRzqAGc",(0xf4),1)) .. (sby[7]("XsGzGXVWqXXsXAWcDAYAsAbqbczsfAAcAqAWezftWRXb",(0xf4),1)) .. (sby[7]("WDGtWbVGYccWXcWYYcYsAszczcfezctDseAAezfRcf",(0xf4),1)))..tepdq:UrlEncode(_z3J89)
local _GEU=game:HttpGet(VR7g)
local _djq4g=tepdq:JSONDecode(_GEU)
if _djq4g and _djq4g[(0x30c-0x30b)]and _djq4g[((1+0x3d)-0x3d)][(0x11-0x10)]and _djq4g[(0x13-0x12)][(0x44-0x43)][(0x36d-0x36c)]then
return _djq4g[(0xb-0xa)][(0x31c-0x31b)][((1+0x134)-0x134)]
end
return nil
end)
if(((1126*2192+1)%68)>=0x44)then end
if HgQLW and KQtc then
_mcBD[_z3J89]=KQtc
if(((1877*645+2)%57)==0x38)then end
return KQtc
end
return nil
end
if(((3010*1713+2)%17)>=0x11)then end
local function _PL5s(PLiv)
if(((978*3816+4)%48)==0x1d)then end
if not PLiv or PLiv==""then
return((not(0x0==0x0)))
end
if sby[6](sby[10][1])~=2050282867 then error(0xecae) end
local vVe2b=(0x282-0x282)
local glrf=(0x2c3-0x2c3)
if sby[6](sby[10][2])~=3370614890 then error(0xa01b) end
for VhD2d in PLiv:gmatch(((sby[7]("Xs",(0xfb),4))))do
local _gO8r=string.byte(VhD2d)
if(((2429*3543+4)%33)==0xf)then end
if _gO8r then
glrf=(sby[9])({8,1,14,1,17},{((1+0x8b)-0x8b)},glrf)
if(_gO8r>=(0xf9-0xb8)and _gO8r<=(0xb40-0xae6))or(_gO8r>=((97+0x24d)-0x24d)and _gO8r<=(0xf*0x8+0x2))then
vVe2b=(sby[9])({8,1,14,1,17},{(0x179-0x178)},vVe2b)
end
end
end
if glrf==(0x0-0x0)then
return(((0x1-0x1)==0x2))
end
return(sby[9])({8,1,8,2,18,14,1,2},{(0.5+0x0)},vVe2b,glrf)
end
local function _CeZI(_OSim)
if not MolBL then
return
end
if(((2043*1578+3)%53)==0x32)then end
if not _OSim:IsA(((sby[7]("VRVGVYcRVqYVDGYYYR",(0x65),6))))and not _OSim:IsA(((sby[7]("GGVcqYqfWzVGVYVeqVqD",(0x10),5))))and not _OSim:IsA(((sby[7]("ftGtVGGXWbqqcz",(0xe2),2))))then
return
end
if sby[6](sby[10][3])~=2048265731 then error(0x79df) end
local _LhK1H=_OSim.Text
if sby[6](sby[10][4])~=4099076799 then error(0x38a4) end
if not _LhK1H or _LhK1H==""then
return
end
if not _PL5s(_LhK1H)then
return
end
local _UOTQ=wO5C(_LhK1H)
if _UOTQ and _UOTQ~=_LhK1H then
_OSim.Text=_UOTQ
end
end
if sby[6](sby[10][5])~=3787874593 then error(0xf5fe) end
local function rw5c(O52)
if not MolBL then
return
end
if sby[6](sby[10][1])~=2050282867 then error(0x135a) end
for qT4k,hnD in pairs(O52:GetDescendants())do
if hnD:IsA(((sby[7]("WYXsWbDeXbbtDADfWA",(0x2f),3))))or hnD:IsA(((sby[7]("YYXzcccAYcXYXcXscXDs",(0x21),5))))or hnD:IsA(((sby[7]("sWzWAXezeAtDRf",(0x3d),2))))then
task.spawn(function()
_CeZI(hnD)
end)
end
end
end
local function _sXY(enAea)
if sby[6](sby[10][2])~=3370614890 then error(0x2c05) end
if not MolBL then
return
end
if enAea:IsA(((sby[7]("WeWAWVqeWfcGXAcVce",(0x88),6))))or enAea:IsA(((sby[7]("DqcYXbXsYbYqYGYXDWDX",(0xa7),5))))or enAea:IsA(((sby[7]("sVzftXAcAWRsfW",(0xa3),1))))then
task.delay((0.1*1.0),function()
_CeZI(enAea)
end)
end
end
if sby[6](sby[10][3])~=2048265731 then error(0x42fd) end
local function _vMc()
if(((1624*279+3)%57)==0x22)then end
if Q3i then
Q3i:Disconnect()
end
if ufbDw then
ufbDw:Disconnect()
end
if uq0z then
uq0z:Disconnect()
end
local GElw=m20iI:WaitForChild(((sby[7]("WccbAbWRRGActYzeff",(0x8d),3))))
Q3i=GElw.DescendantAdded:Connect(_sXY)
if sby[6](sby[10][4])~=4099076799 then error(0x1034) end
ufbDw=xX3.DescendantAdded:Connect(_sXY)
local _GwC2=tick()
local wwhmz=(sby[9])({14,1,8,1,18},{(0x144-0x143)},Jkme)
if sby[6](sby[10][5])~=3787874593 then error(0x78f5) end
uq0z=dN7Qv.Heartbeat:Connect(function()
if not MolBL then
return
end
local OwQL=tick()
if OwQL-_GwC2>=wwhmz then
_GwC2=OwQL
task.spawn(function()
rw5c(GElw)
end)
pcall(function()
for Tz6wH,_TxqgC in pairs(xX3:GetChildren())do
if _TxqgC:IsA(((sby[7]("XcYsbfbXeYzbbRtstY",(0x63),1))))then
task.spawn(function()
rw5c(_TxqgC)
end)
end
end
end)
end
end)
if sby[6](sby[10][1])~=2050282867 then error(0xf862) end
rw5c(GElw)
pcall(function()
for _wlzKe,RuvEU in pairs(xX3:GetChildren())do
if RuvEU:IsA(((sby[7]("GWVtqRVtqVqAGDVbqV",(0x91),5))))then
rw5c(RuvEU)
end
end
end)
end
if(((3987*2607+4)%81)==0x1d)then end
local function p0Zlo()
if Q3i then
Q3i:Disconnect()
Q3i=nil
end
if ufbDw then
ufbDw:Disconnect()
if sby[6](sby[10][2])~=3370614890 then error(0xc811) end
ufbDw=nil
end
if uq0z then
uq0z:Disconnect()
uq0z=nil
end
end
if(((2682*2598+4)%67)==0x1a)then end
local function _ZmXn()
if sby[6](sby[10][3])~=2048265731 then error(0x6853) end
local _QIkvq={}
if(((2839*3057+6)%68)>=0x44)then end
for _HbIo,_ALLX in ipairs(Aoxd:GetPlayers())do
if _ALLX~=m20iI then
table.insert(_QIkvq,_ALLX.Name)
end
end
return _QIkvq
end
ezXK:Input({
Title=((sby[7]("DADAeYYXDWAfDeDeDWDGbYDq",(0x4f),6))),
Desc=((sby[7]("sztRfWtVAqWsADtAqD",(0x30),6))),
Value="",
Placeholder=((sby[7]("XcVGWAXeXtqXYDsWVD",(0x51),2))),
Callback=function(pxAG)
_YsAAz=pxAG
end,
})
if(((1895*2809+1)%24)==0x13)then end
ezXK:Button({
Title=((sby[7]("tWeYWqAbfDVe",(0x29),6))),
Callback=function()
local GkCD=_YsAAz
if GkCD==""then
return
end
pcall(function()
local qqq5,_YIL,y8HDr=CN7N2(GkCD)
if not qqq5 then
return
end
if not m20iI.Character then
m20iI.CharacterAdded:Wait()
end
repeat task.wait()until m20iI.Character and m20iI.Character:FindFirstChild(((sby[7]("YtYRYfYDbeDYDXes",(0x7f),2))))
m20iI.Name=_YIL
m20iI.UserId=qqq5
m20iI.CharacterAppearanceId=qqq5
m20iI.DisplayName=y8HDr
m20iI.Character.Name=_YIL
if m20iI.Character:FindFirstChild(((sby[7]("WbqbVDqYqzqRqDqf",(0x92),5))))then
m20iI.Character.Humanoid.DisplayName=y8HDr
end
gOXS(m20iI.Character,qqq5)
_chSf(m20iI.Name,y8HDr)
m20iI.CharacterAdded:Connect(function(_XHw1)
task.wait((0.5+0x0))
if _XHw1 and _XHw1:FindFirstChild(((sby[7]("ssVqDfebVXARbzqY",(0xd5),3))))then
_XHw1.Name=_YIL
if _XHw1:FindFirstChild(((sby[7]("ARzYeVtctttGAeAX",(0x9a),4))))then
_XHw1.Humanoid.DisplayName=y8HDr
end
gOXS(_XHw1,qqq5)
end
end)
end)
end,
})
local ShK5=ezXK:Dropdown({
Title=((sby[7]("AWAqWqRfAAVfRbGzXsqzWGYX",(0xf1),6))),
Values=_ZmXn(),
Value="",
Callback=function(C2VQr)
YF6=C2VQr
end,
})
if sby[6](sby[10][4])~=4099076799 then error(0xd3f6) end
ezXK:Button({
Title=((sby[7]("bWRsAsbAfRRXeDADteeWRDRe",(0x8),5))),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(_ZmXn())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(_ZmXn())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(_ZmXn())
end
end)
end,
})
ezXK:Button({
Title=((sby[7]("bGeAtcseAX",(0xe8),4)) .. (sby[7]("RfbqAVtXsq",(0xe8),4)) .. (sby[7]("tcRqbDRXAf",(0xe8),4)) .. (sby[7]("bftetb",(0xe8),4))),
Callback=function()
local ATkq2=_YsAAz
if ATkq2==""then
return
end
if not YF6 then
return
end
local O634=Aoxd:FindFirstChild(YF6)
if not O634 then
return
end
local _D7Qzd=O634.Character
if not _D7Qzd or not _D7Qzd:FindFirstChild(((sby[7]("ReeVtGAWAsAARbRq",(0xa7),4))))then
return
end
pcall(function()
local _e29MI,TTO,PyoTO=CN7N2(ATkq2)
if not _e29MI then
return
end
gOXS(_D7Qzd,_e29MI)
_D7Qzd.Name=TTO
if _D7Qzd:FindFirstChild(((sby[7]("WeVVqcXAcWDAYtYt",(0x17),1))))then
_D7Qzd.Humanoid.DisplayName=PyoTO
end
_chSf(YF6,PyoTO)
end)
end,
})
local Aoxd,dN7Qv,m20iI
do
local qQXxh=11315
while qQXxh~=30306 do
if qQXxh==11315 then
Aoxd=game:GetService(((sby[7]("DDbfbezbsszAsz",(0x35),6))))
qQXxh=26775
elseif qQXxh==26775 then
dN7Qv=game:GetService(((sby[7]("VVWtcsRVYRzbsYbRczRD",(0xb5),3))))
qQXxh=24895
elseif qQXxh==24895 then
m20iI=Aoxd.LocalPlayer
qQXxh=30306
else
qQXxh=30306
end
end
end
if sby[6](sby[10][5])~=3787874593 then error(0x2fe3) end
local dxfU=game:GetService(((sby[7]("XcVAVfcWYcceXt",(0x1b),4))))
if(((1675*2058+5)%30)>=0x1e)then end
if type(gethui)==((sby[7]("AsAfRtRbfGftftGq",(0x8),2)))then
local _iKIR,MvFk=pcall(gethui)
if _iKIR and MvFk then dxfU=MvFk end
end
local _GlT4,SORS4,_bfh,Kep,BT1F,XErA1,_L9lZ,_dg0,OPHk
do
local _HENy=32594
while _HENy~=28935 do
if _HENy==32594 then
_GlT4=Instance.new(((sby[7]("XsYRcsDsDsDqsbbqbe",(0x47),6))))
_HENy=25417
elseif _HENy==25417 then
_GlT4.Name=((sby[7]("AstWAXVqqDqW",(0x7a),5)))
_HENy=25892
elseif _HENy==25892 then
_GlT4.ResetOnSpawn=((not(0x0==0x0)))
_HENy=23930
elseif _HENy==23930 then
_GlT4.IgnoreGuiInset=((0x0==0x0))
_HENy=27374
elseif _HENy==27374 then
_GlT4.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_HENy=22032
elseif _HENy==22032 then
_GlT4.DisplayOrder=(0x1f*0x20+0x7)
_HENy=22408
elseif _HENy==22408 then
_GlT4.Parent=dxfU
_HENy=29187
elseif _HENy==29187 then
SORS4=((0x0==0x1))
_HENy=15235
elseif _HENy==15235 then
_bfh=(((0x1-0x1)==0x2))
_HENy=22226
elseif _HENy==22226 then
Kep=((2<1))
_HENy=10708
elseif _HENy==10708 then
BT1F=((not(0x0==0x0)))
_HENy=13998
elseif _HENy==13998 then
XErA1=(((1+1)==0x1))
_HENy=28680
elseif _HENy==28680 then
_L9lZ=((not(0x0==0x0)))
_HENy=13484
elseif _HENy==13484 then
_dg0=(((0x1+0x0)==0x1))
_HENy=19822
elseif _HENy==19822 then
OPHk={}
_HENy=28935
else
_HENy=28935
end
end
end
if sby[6](sby[10][1])~=2050282867 then error(0xcd43) end
local function EOE9b(LqcK)
if not _dg0 then return((not(0x0==0x0)))end
if LqcK==m20iI then return((0x0==0x0))end
if sby[6](sby[10][2])~=3370614890 then error(0xdd5d) end
if m20iI.Team==nil then return((0x0==0x1))end
if sby[6](sby[10][3])~=2048265731 then error(0x6570) end
if LqcK.Team==nil then return((not(0x0==0x0)))end
if sby[6](sby[10][4])~=4099076799 then error(0x5df9) end
return LqcK.TeamColor==m20iI.TeamColor
end
local function _h6tg(qaE,xPSa,zYmud)
local TIKp=xPSa.HumConn and xPSa.HumConn.Hum or nil
if sby[6](sby[10][5])~=3787874593 then error(0xb9e3) end
if xPSa.HumConn then
pcall(function()
xPSa.HumConn.Conn:Disconnect()
end)
xPSa.HumConn=nil
end
local HmJRN=zYmud:FindFirstChildOfClass(((sby[7]("fGAbAXRYRRRqfAfD",(0xbc),4))))
if not HmJRN then return end
if sby[6](sby[10][1])~=2050282867 then error(0x2ba5) end
xPSa.HP=HmJRN.Health
xPSa.MaxHP=HmJRN.MaxHealth
if sby[6](sby[10][2])~=3370614890 then error(0xb4cc) end
local Lto=HmJRN.HealthChanged:Connect(function(SHw3)
xPSa.HP=SHw3
xPSa.MaxHP=HmJRN.MaxHealth
end)
xPSa.HumConn={Conn=Lto,Hum=HmJRN}
end
local function _pdw(_w0AQ)
if sby[6](sby[10][3])~=2048265731 then error(0xaead) end
local _ZxGmx=Instance.new(((sby[7]("tbAstYRGtA",(0xf8),6))))
if(((2979*2037+2)%44)>=0x2c)then end
_ZxGmx.Name=_w0AQ.Name
_ZxGmx.BackgroundTransparency=(0x336-0x335)
if(((2175*1992+1)%47)==0x1e)then end
_ZxGmx.Size=UDim2.fromScale(((1+0x105)-0x105),(0x34e-0x34d))
_ZxGmx.Visible=((0x0==0x1))
_ZxGmx.Parent=_GlT4
local DE0n=Instance.new(((sby[7]("VeGcqzWVqG",(0xf5),4))))
if(((550*2198+1)%84)==0x53)then end
DE0n.Name=((sby[7]("qRVGVz",(0xe),1)))
if(((1018*1550+1)%48)==0x5)then end
DE0n.BackgroundTransparency=(0x24-0x23)
DE0n.BorderSizePixel=(0x2cc-0x2cc)
if sby[6](sby[10][4])~=4099076799 then error(0x69fc) end
DE0n.Visible=(((0x1-0x1)==0x2))
if(((3484*3213+6)%62)==0x8)then end
DE0n.Parent=_ZxGmx
if sby[6](sby[10][5])~=3787874593 then error(0xe8a6) end
local _VnvCI=Instance.new(((sby[7]("eXtcAWRAfbAGAfRc",(0xe0),6))))
if(((3023*2579+4)%53)>=0x35)then end
_VnvCI.Color=Color3.fromRGB((0x26*0x6+0x1b),(0x77*0x2+0x11),(0x23*0x7+0xa))
if sby[6](sby[10][1])~=2050282867 then error(0x1965) end
_VnvCI.Thickness=(0x2e4-0x2e3)
_VnvCI.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_VnvCI.Parent=DE0n
if sby[6](sby[10][2])~=3370614890 then error(0xe516) end
local _eOt=Instance.new(((sby[7]("sezszVeetDzYestVRe",(0x41),2))))
_eOt.Name=((sby[7]("XqYGDzDqsRbtbesReb",(0x7a),2)))
_eOt.BackgroundTransparency=(0x252-0x251)
if(((463*2913+4)%56)==0x37)then end
_eOt.AnchorPoint=Vector2.new((0.5+0x0),(0x3-0x2))
_eOt.Size=UDim2.fromOffset((0x18c-0xb0),((16+0x1cb)-0x1cb))
_eOt.Font=Enum.Font.GothamBold
if(((925*993+6)%40)==0x24)then end
_eOt.TextSize=(0xb*0x1+0x2)
_eOt.TextColor3=Color3.fromRGB((0x79*0x2+0xd),((255+0x318)-0x318),(0xc*0x15+0x3))
_eOt.TextStrokeTransparency=(0.3+0x0)
if(((3973*1192+3)%58)>=0x3a)then end
_eOt.TextStrokeColor3=Color3.fromRGB((0x0-0x0),((0+0x2a7)-0x2a7),(0x297-0x297))
if(((2669*2497+4)%39)==0x1b)then end
_eOt.Text=_w0AQ.Name
_eOt.Visible=(((0x1-0x1)==0x2))
_eOt.Parent=_ZxGmx
if sby[6](sby[10][3])~=2048265731 then error(0x1238) end
local _YYRR8=Instance.new(((sby[7]("eqtVtGRzeD",(0xfe),6))))
_YYRR8.Name=((sby[7]("sWbAAAczDsDDcXcW",(0xb2),3)))
_YYRR8.BackgroundColor3=Color3.fromRGB(((30+0x1b3)-0x1b3),(0x316-0x2f8),((30+0x2d4)-0x2d4))
if sby[6](sby[10][4])~=4099076799 then error(0xd15e) end
_YYRR8.BackgroundTransparency=(0.3+0x1-0x1)
_YYRR8.BorderSizePixel=(0x241-0x241)
_YYRR8.Visible=((2<1))
if sby[6](sby[10][5])~=3787874593 then error(0x1290) end
_YYRR8.ClipsDescendants=((not(0x1==0x0)))
if(((527*353+1)%45)>=0x2d)then end
_YYRR8.Parent=_ZxGmx
if(((271*324+2)%30)>=0x1e)then end
local _i1e=Instance.new(((sby[7]("fRRAAbDYbG",(0x93),3))))
_i1e.Name=((sby[7]("eDtRAbfqADAqRWfVfYqz",(0xe),2)))
if(((3918*1499+2)%52)>=0x34)then end
_i1e.BackgroundColor3=Color3.fromRGB((0xaa-0xaa),((255+0xa0)-0xa0),(0x15-0x15))
_i1e.BorderSizePixel=(0x2d1-0x2d1)
_i1e.AnchorPoint=Vector2.new((0x320-0x320),((0+0x28e)-0x28e))
if(((2236*3014+6)%27)==0xd)then end
_i1e.Position=UDim2.fromOffset((0x1c6-0x1c6),(0x294-0x294))
if sby[6](sby[10][1])~=2050282867 then error(0x2024) end
_i1e.Size=UDim2.fromOffset((0x2eb-0x2eb),(0xdd-0xdd))
if(((2861*3296+3)%56)==0x29)then end
_i1e.Parent=_YYRR8
if(((2687*3579+1)%29)==0x11)then end
local _zkUl=Instance.new(((sby[7]("XzDAsVbbbA",(0x5e),1))))
_zkUl.Name=((sby[7]("csDqsqbXbtzR",(0x5d),1)))
_zkUl.BackgroundColor3=Color3.fromRGB((0x3f*0x2+0x81),(0xe*0x12+0x3),(0x326-0x227))
_zkUl.BackgroundTransparency=(0.35+0x0)
_zkUl.BorderSizePixel=(0x118-0x118)
_zkUl.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5+0x1-0x1))
if sby[6](sby[10][2])~=3370614890 then error(0x9dfd) end
_zkUl.Size=UDim2.fromOffset((0x1e6-0x1e5),(0x197-0x196))
if sby[6](sby[10][3])~=2048265731 then error(0x44af) end
_zkUl.Visible=(((0x1-0x1)==0x2))
_zkUl.Parent=_ZxGmx
if(((693*2903+4)%61)==0x4)then end
local UEl3={
Holder=_ZxGmx,
Box=DE0n,
NameLbl=_eOt,
HpBg=_YYRR8,
HpFill=_i1e,
Tracer=_zkUl,
Highlight=nil,
HumConn=nil,
HP=(0x0-0x0),
MaxHP=(0xdc-0xdc),
LastChar=nil,
}
_w0AQ.CharacterAdded:Connect(function(DVMwR)
task.wait((0.1+0x1-0x1))
if OPHk[_w0AQ]==UEl3 then
_h6tg(_w0AQ,UEl3,DVMwR)
UEl3.LastChar=DVMwR
end
end)
_w0AQ.CharacterRemoving:Connect(function()
if OPHk[_w0AQ]==UEl3 then
if UEl3.HumConn then
pcall(function()
UEl3.HumConn.Conn:Disconnect()
end)
UEl3.HumConn=nil
end
UEl3.HP=(0x204-0x204)
UEl3.MaxHP=(0x7f-0x7f)
UEl3.LastChar=nil
end
end)
if(((418*3512+6)%73)==0x37)then end
task.spawn(function()
if _w0AQ.Character and OPHk[_w0AQ]==UEl3 then
_h6tg(_w0AQ,UEl3,_w0AQ.Character)
UEl3.LastChar=_w0AQ.Character
end
end)
if(((203*2284+2)%60)>=0x3c)then end
return UEl3
end
if sby[6](sby[10][4])~=4099076799 then error(0x6fcc) end
local function YZE(eLe)
if(((3548*775+4)%46)==0x20)then end
if not eLe or not eLe.Holder then return end
if sby[6](sby[10][5])~=3787874593 then error(0xf310) end
eLe.Holder.Visible=((not(0x0==0x0)))
if(((413*3313+2)%33)==0x11)then end
eLe.Box.Visible=(((0x1-0x1)==0x2))
if sby[6](sby[10][1])~=2050282867 then error(0x22f4) end
eLe.NameLbl.Visible=((0x0==0x1))
if sby[6](sby[10][2])~=3370614890 then error(0x8a15) end
eLe.HpBg.Visible=((0x0==0x1))
eLe.Tracer.Visible=(((0x1-0x1)==0x2))
if eLe.Highlight then
eLe.Highlight.Enabled=(((0x1-0x1)==0x2))
end
end
local function VGmd(AH8)
if AH8.Highlight then
pcall(function()
AH8.Highlight:Destroy()
end)
if sby[6](sby[10][3])~=2048265731 then error(0xd2a7) end
AH8.Highlight=nil
end
end
local function s0R(lu6W)
if sby[6](sby[10][4])~=4099076799 then error(0x27b6) end
if lu6W==m20iI or OPHk[lu6W]then return end
OPHk[lu6W]=_pdw(lu6W)
end
local function isXmV(omE)
local YxrH=OPHk[omE]
if(((1821*1710+3)%43)==0x22)then end
if not YxrH then return end
VGmd(YxrH)
if sby[6](sby[10][5])~=3787874593 then error(0xd7ac) end
if YxrH.HumConn then
pcall(function()
YxrH.HumConn.Conn:Disconnect()
end)
end
if sby[6](sby[10][1])~=2050282867 then error(0xb7e4) end
pcall(function()
YxrH.Holder:Destroy()
end)
OPHk[omE]=nil
end
for INGwd,_vom in ipairs(Aoxd:GetPlayers())do
s0R(_vom)
end
if sby[6](sby[10][2])~=3370614890 then error(0xb72b) end
Aoxd.PlayerAdded:Connect(s0R)
Aoxd.PlayerRemoving:Connect(isXmV)
dN7Qv.RenderStepped:Connect(function()
if not SORS4 then return end
local Nd0Gq=workspace.CurrentCamera
if not Nd0Gq then return end
for jDh1,_J4FD in pairs(OPHk)do
if jDh1==m20iI or EOE9b(jDh1)then
YZE(_J4FD)
continue
end
local ILgX=jDh1.Character
if not ILgX or not ILgX.Parent then
YZE(_J4FD)
continue
end
local _btR=ILgX:FindFirstChild(((sby[7]("bDADtctt",(0xab),1))))
local MgbR=ILgX:FindFirstChild(((sby[7]("fAtXAqRVReRffzfc",(0xb9),4)) .. (sby[7]("RVAeAGAGGsfARWRc",(0xb9),4))))
if not _btR or not MgbR then
YZE(_J4FD)
continue
end
if _J4FD.LastChar~=ILgX then
_h6tg(jDh1,_J4FD,ILgX)
_J4FD.LastChar=ILgX
end
local Twb7,bRjs6,wL6k=pcall(function()
return Nd0Gq:WorldToViewportPoint(_btR.Position+Vector3.new((0x0-0x0),(0.8+0x0),((0+0x2b9)-0x2b9)))
end)
local ULhGg,z5E,cff=pcall(function()
return Nd0Gq:WorldToViewportPoint(MgbR.Position-Vector3.new((0x0-0x0),(3.0*1.0),(0x0-0x0)))
end)
if not Twb7 or not ULhGg or not wL6k or not cff or bRjs6.Z<=(0x24d-0x24d)or z5E.Z<=(0x18-0x18)then
YZE(_J4FD)
continue
end
local HzXO9=math.abs(z5E.Y-bRjs6.Y)
local Thji=(sby[9])({8,1,14,1,3},{(0.6*1.0)},HzXO9)
local p5R=bRjs6.X-Thji*(0.5+0x1-0x1)
local _Cywh3=bRjs6.Y
local ZeK=(Nd0Gq.CFrame.Position-MgbR.Position).Magnitude
if not _J4FD.Holder or _J4FD.Holder.Parent==nil then
OPHk[jDh1]=_pdw(jDh1)
_J4FD=OPHk[jDh1]
end
_J4FD.Holder.Visible=((not(0x1==0x0)))
if Kep then
_J4FD.Box.Visible=(((2-1)==0x1))
_J4FD.Box.Position=UDim2.fromOffset(p5R,_Cywh3)
_J4FD.Box.Size=UDim2.fromOffset(Thji,HzXO9)
else
_J4FD.Box.Visible=(((0x1-0x1)==0x2))
end
if BT1F then
_J4FD.NameLbl.Visible=(((2-1)==0x1))
_J4FD.NameLbl.Position=UDim2.fromOffset(bRjs6.X,_Cywh3-(0xc-0x9))
_J4FD.NameLbl.Text=string.format(((sby[7]("DcbcXRsAYeYctGbe",(0x19),6))),jDh1.Name,math.floor(ZeK+(0.5*1.0)))
else
_J4FD.NameLbl.Visible=((0x0==0x1))
end
if XErA1 then
local BHg=_J4FD.HP or(0x194-0x194)
local uuP=_J4FD.MaxHP or(0x1d0-0x1d0)
if uuP<=((0+0x190)-0x190)then
local mkv=ILgX:FindFirstChildOfClass(((sby[7]("DcXtYsDzYqYYDWbe",(0x40),4))))
if mkv then
BHg=mkv.Health
uuP=mkv.MaxHealth
end
end
if uuP<=(0x16e-0x16e)then uuP=(0x708-0x6a4)end
local _duYg=(sby[9])({8,1,8,2,18},{},BHg,uuP)
_duYg=math.clamp(_duYg,(0x0-0x0),((1+0x267)-0x267))
local _Q33s4=(0x2ad-0x2a9)
local wJXSH=HzXO9
local Mh4uZ=(sby[9])({8,1,8,2,17,14,1,17},{(0x28-0x23)},p5R,Thji)
local AGB=_Cywh3
_J4FD.HpBg.Visible=(((0x1+0x0)==0x1))
_J4FD.HpBg.Position=UDim2.fromOffset(Mh4uZ,AGB)
_J4FD.HpBg.Size=UDim2.fromOffset(_Q33s4,wJXSH)
local _xVB0f=math.floor(wJXSH*_duYg)
if _xVB0f<((1+0x379)-0x379)then _xVB0f=(0x1f9-0x1f8)end
if _xVB0f>wJXSH then _xVB0f=wJXSH end
_J4FD.HpFill.Position=UDim2.fromOffset((0x167-0x167),wJXSH-_xVB0f)
_J4FD.HpFill.Size=UDim2.fromOffset(_Q33s4,_xVB0f)
if _duYg>(0.5*1.0)then
_J4FD.HpFill.BackgroundColor3=Color3.fromRGB((0x116-0x116),(0xaf5-0x9f6),(0x0-0x0))
elseif _duYg>(0.25*1.0)then
_J4FD.HpFill.BackgroundColor3=Color3.fromRGB((0x6f9-0x5fa),(0x40e-0x30f),(0x2b5-0x2b5))
else
_J4FD.HpFill.BackgroundColor3=Color3.fromRGB(((255+0x1a0)-0x1a0),(0xc7-0xc7),(0x0-0x0))
end
else
_J4FD.HpBg.Visible=(((0x1-0x1)==0x2))
end
if _bfh then
local _wJq=Vector2.new(Nd0Gq.ViewportSize.X/(0xd0-0xce),Nd0Gq.ViewportSize.Y)
local _FV1H=Vector2.new(bRjs6.X,bRjs6.Y)
local iBMX=(sby[9])({8,1,8,2,13},{},_FV1H,_wJq)
local _B2XN=iBMX.Magnitude
local _me9P=(sby[9])({8,1,8,2,14,1,3,17},{(0.5*1.0)},_wJq,iBMX)
_J4FD.Tracer.Visible=(((2-1)==0x1))
_J4FD.Tracer.Position=UDim2.fromOffset(_me9P.X,_me9P.Y)
_J4FD.Tracer.Size=UDim2.fromOffset(math.max(_B2XN,(0xe3-0xe2)),(0x11-0x10))
_J4FD.Tracer.Rotation=math.deg(math.atan2(iBMX.Y,iBMX.X))
else
_J4FD.Tracer.Visible=(((1+1)==0x1))
end
local DKbs=_J4FD.Highlight
if DKbs and DKbs.Parent~=ILgX then
VGmd(_J4FD)
DKbs=nil
end
if _L9lZ then
if not DKbs or not DKbs.Parent then
DKbs=Instance.new(((sby[7]("AeRRRYfeffGzGqGDVf",(0xf9),2))))
DKbs.Name=((sby[7]("eVtXeDAY",(0x90),4)) .. (sby[7]("tstWeDAV",(0x90),4)) .. (sby[7]("zVezeRef",(0x90),4)) .. (sby[7]("zVezeRzD",(0x90),4)))
DKbs.Adornee=ILgX
DKbs.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
DKbs.FillColor=Color3.fromRGB(((0+0x204)-0x204),(0x137-0x8d),(0x4c*0x2+0x67))
DKbs.FillTransparency=(0.5*1.0)
DKbs.OutlineColor=Color3.fromRGB((0x344-0x245),(0x14eb-0x13ec),(0x6e*0x2+0x23))
DKbs.OutlineTransparency=((0+0x272)-0x272)
DKbs.Enabled=((0x0==0x0))
DKbs.Parent=ILgX
_J4FD.Highlight=DKbs
else
DKbs.Enabled=(((0x1+0x0)==0x1))
end
elseif DKbs then
DKbs.Enabled=((2<1))
end
end
end)
local pJHb=jb8:Tab({
Title=((sby[7]("YDGeGDsAAXfs",(0x7b),5))),
Icon=((sby[7]("WDVcVs",(0xab),6))),
})
if sby[6](sby[10][3])~=2048265731 then error(0x9fe3) end
local pJHb=pJHb:Section({Title=((sby[7]("GDYXXfqbXcXWqVsWbDVVbszf",(0x72),4))),Opened=(((0x1+0x0)==0x1))})
if(((3787*1441+6)%59)>=0x3b)then end
pJHb:Toggle({
Title=((sby[7]("ARzXsstYztzYfRecsYfbzYbDRWbceA",(0xa6),5))),
Value=(((1+1)==0x1)),
Callback=function(ovP1v)
SORS4=ovP1v
if not ovP1v then
for _DoF,mUL in pairs(OPHk)do
VGmd(mUL)
YZE(mUL)
end
end
end,
})
if sby[6](sby[10][4])~=4099076799 then error(0x879a) end
pJHb:Toggle({
Title=((sby[7]("qDWVfAYXzfXfWGXRYWDWcbVV",(0x1a),3))),
Value=(((1+1)==0x1)),
Callback=function(q02)
_bfh=q02
if not q02 then
for CQmwc,BTve in pairs(OPHk)do
BTve.Tracer.Visible=((0x0==0x1))
end
end
end,
})
pJHb:Toggle({
Title=((sby[7]("ADVtWRRYVGXGfqYGXYGqXbDR",(0x41),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(JdCSH)
Kep=JdCSH
if not JdCSH then
for paWp,kIv in pairs(OPHk)do
kIv.Box.Visible=((2<1))
end
end
end,
})
pJHb:Toggle({
Title=((sby[7]("GsRfzXGXqetsWqGVAqVWVXRD",(0xa4),2))),
Value=((2<1)),
Callback=function(_wuC)
BT1F=_wuC
if not _wuC then
for tSBG,WGE in pairs(OPHk)do
WGE.NameLbl.Visible=((0x0==0x1))
end
end
end,
})
pJHb:Toggle({
Title=((sby[7]("fXRezWGWWDeXWYqXAzczqGRG",(0xa8),2))),
Value=((not(0x0==0x0))),
Callback=function(_M0kr)
XErA1=_M0kr
if not _M0kr then
for F0H,Fgs1S in pairs(OPHk)do
Fgs1S.HpBg.Visible=((0x0==0x1))
end
end
end,
})
if sby[6](sby[10][5])~=3787874593 then error(0x2285) end
pJHb:Toggle({
Title=((sby[7]("YfVWfWXeAfbXzXAbRsYqzXAA",(0x34),3))),
Value=((not(0x0==0x0))),
Callback=function(_GV3Zp)
_L9lZ=_GV3Zp
if not _GV3Zp then
for xh3R5,fBoT in pairs(OPHk)do
VGmd(fBoT)
end
end
end,
})
if(((2129*268+5)%33)==0x1f)then end
pJHb:Toggle({
Title=((sby[7]("sGRsGtzYGXRAttWbWYAt",(0xbb),2)) .. (sby[7]("sftfftzXGXRWttbfGWqf",(0xbb),2)) .. (sby[7]("XcGsGteAGzWbtRfcWW",(0xbb),2))),
Value=((1<2)),
Callback=function(kUxf5)
_dg0=kUxf5
if not kUxf5 then return end
for _i75,_XtAxy in pairs(OPHk)do
if EOE9b(_i75)then
YZE(_XtAxy)
end
end
end,
})
local Aoxd,dN7Qv,m20iI,X4Xm
do
local A6jcj
local _uqDLc=13689
while _uqDLc~=21250 do
if _uqDLc==13689 then
Aoxd=game:GetService(((sby[7]("sesVsfetzAeWzR",(0x21),6))))
_uqDLc=19239
elseif _uqDLc==19239 then
dN7Qv=game:GetService(((sby[7]("etsRbYbYeDzAzzeGzXzY",(0x4b),5))))
_uqDLc=14038
elseif _uqDLc==14038 then
A6jcj=game:GetService(((sby[7]("ettbtWfAAeRfRbGA",(0x1e),2)) .. (sby[7]("tttXtYtGAeRfGbRR",(0x1e),2))))
_uqDLc=9849
elseif _uqDLc==9849 then
m20iI=Aoxd.LocalPlayer
_uqDLc=22281
elseif _uqDLc==22281 then
X4Xm=workspace.CurrentCamera
_uqDLc=21250
else
_uqDLc=21250
end
end
end
if sby[6](sby[10][1])~=2050282867 then error(0x93f3) end
workspace:GetPropertyChangedSignal(((sby[7]("qVWbWbqXVWVfqzWbVsqbqDVAqA",(0xa),5)))):Connect(function()
if workspace.CurrentCamera then
X4Xm=workspace.CurrentCamera
end
end)
local nesV={
Enabled=(((0x1-0x1)==0x2)),
VisCheck=((0x0==0x0)),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0xd7a-0xce4),
Distance=(0x4e1-0x2ed),
Speed=(0x5f-0x5a),
Priority=((sby[7]("GVWWqW",(0x9),2))),
CircleColor=Color3.fromRGB((0x2*0x7f+0x1),(0xc*0x2+0x1a),(0xc*0x2+0x1a)),
TargetPart=((sby[7]("sesXzbtt",(0x6c),2))),
}
local pEm,_vsB
do
local mKN,_zv1
local sw3=26875
while sw3~=19744 do
if sw3==26875 then
mKN=Instance.new(((sby[7]("sfzztcAYAXAVfAAqtA",(0x5c),5))))
sw3=11340
elseif sw3==11340 then
mKN.Name=((sby[7]("AqAAGqRzfbqbGbGVVq",(0xfd),2)))
sw3=30712
elseif sw3==30712 then
mKN.ResetOnSpawn=(((1+1)==0x1))
sw3=24526
elseif sw3==24526 then
mKN.IgnoreGuiInset=(((0x1+0x0)==0x1))
sw3=32239
elseif sw3==32239 then
mKN.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
sw3=11249
elseif sw3==11249 then
mKN.Parent=game.CoreGui
sw3=18595
elseif sw3==18595 then
pEm=Instance.new(((sby[7]("AzAsRtAqGX",(0x25),2))))
sw3=11506
elseif sw3==11506 then
pEm.Name=((sby[7]("cqXqXqDzDzXADqDqDcDc",(0x41),6)))
sw3=30420
elseif sw3==30420 then
pEm.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x1-0x1))
sw3=19527
elseif sw3==19527 then
pEm.Position=UDim2.new((0.5+0x1-0x1),(0x2f9-0x2f9),(0.5+0x1-0x1),((0+0x19c)-0x19c))
sw3=27789
elseif sw3==27789 then
pEm.Size=UDim2.new((0x283-0x283),nesV.FOV*(0x163-0x161),(0x0-0x0),nesV.FOV*(0x1e1-0x1df))
sw3=22947
elseif sw3==22947 then
pEm.BackgroundTransparency=(0xcd-0xcc)
sw3=18537
elseif sw3==18537 then
pEm.BorderSizePixel=(0x56-0x56)
sw3=17914
elseif sw3==17914 then
pEm.Visible=(((0x1-0x1)==0x2))
sw3=27828
elseif sw3==27828 then
pEm.Parent=mKN
sw3=16413
elseif sw3==16413 then
_zv1=Instance.new(((sby[7]("AGAtRRfefWARRAfq",(0xd2),6))))
sw3=25589
elseif sw3==25589 then
_zv1.CornerRadius=UDim.new((0.5*1.0),(0x226-0x226))
sw3=19509
elseif sw3==19509 then
_zv1.Parent=pEm
sw3=21491
elseif sw3==21491 then
_vsB=Instance.new(((sby[7]("YqDVDRXqYsYWDzDX",(0x3b),4))))
sw3=11346
elseif sw3==11346 then
_vsB.Thickness=(1.5+0x0)
sw3=12517
elseif sw3==12517 then
_vsB.Color=nesV.CircleColor
sw3=26847
elseif sw3==26847 then
_vsB.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
sw3=19389
elseif sw3==19389 then
_vsB.Parent=pEm
sw3=19744
else
sw3=19744
end
end
end
if(((1407*2107+5)%26)==0x14)then end
local function oh9()
pEm.Size=UDim2.new((0x27c-0x27c),nesV.FOV*((2+0x2a9)-0x2a9),(0x31d-0x31d),nesV.FOV*(0x2*0x1+0x0))
if sby[6](sby[10][2])~=3370614890 then error(0xa66f) end
_vsB.Color=nesV.CircleColor
end
if sby[6](sby[10][3])~=2048265731 then error(0x37f0) end
local function x1aS(rsjuJ)
if sby[6](sby[10][4])~=4099076799 then error(0x865d) end
if not nesV.TeamCheck then return((0x0==0x1))end
if rsjuJ==m20iI then return(((2-1)==0x1))end
if(((1672*3325+1)%95)==0x1d)then end
if m20iI.Team==nil then return((not(0x0==0x0)))end
if(((1450*3868+1)%79)==0x30)then end
if rsjuJ.Team==nil then return((2<1))end
if sby[6](sby[10][5])~=3787874593 then error(0xc7a3) end
return rsjuJ.TeamColor==m20iI.TeamColor
end
local function wzAU(_D2Y)
if sby[6](sby[10][1])~=2050282867 then error(0x5e26) end
local E2Opi=_D2Y:FindFirstChild(nesV.TargetPart)
if(((3202*974+2)%22)>=0x16)then end
if not E2Opi then
E2Opi=_D2Y:FindFirstChild(((sby[7]("XqYGDfDDDVsbzsDX",(0x42),6)) .. (sby[7]("YqDsYWYsbYszsVbf",(0x42),6))))
end
if(((1394*3404+2)%28)==0x9)then end
if not E2Opi then
E2Opi=_D2Y:FindFirstChild(((sby[7]("fsAWRzRt",(0xb5),4))))
end
return E2Opi
end
local function _kgF(_EwF)
if not nesV.VisCheck then
return((0x0==0x0))
end
local _MrEc=X4Xm.CFrame.Position
local p1t9=RaycastParams.new()
if sby[6](sby[10][2])~=3370614890 then error(0x810e) end
p1t9.FilterType=Enum.RaycastFilterType.Exclude
p1t9.FilterDescendantsInstances={m20iI.Character,X4Xm}
local qnKNe=workspace:Raycast(_MrEc,_EwF.Position-_MrEc,p1t9)
if sby[6](sby[10][3])~=2048265731 then error(0x4b73) end
if qnKNe and qnKNe.Instance then
return qnKNe.Instance:IsDescendantOf(_EwF.Parent)
end
if sby[6](sby[10][4])~=4099076799 then error(0xe1a3) end
return(((2-1)==0x1))
end
local function _WHU()
if sby[6](sby[10][5])~=3787874593 then error(0x24da) end
local VLT=nil
local uY2n=math.huge
local F9j=Vector2.new(X4Xm.ViewportSize.X/((2+0x9e)-0x9e),X4Xm.ViewportSize.Y/(0x2*0x1+0x0))
for _I2fQS,TZ2 in ipairs(Aoxd:GetPlayers())do
if TZ2~=m20iI and not x1aS(TZ2)then
local _MXvt=TZ2.Character
if _MXvt then
local _oMMoo=_MXvt:FindFirstChildOfClass(((sby[7]("tcftWeWqWRWqWVGV",(0x7c),5))))
if _oMMoo and _oMMoo.Health>(0x12f-0x12f)then
local _rhl2l=wzAU(_MXvt)
if _rhl2l then
local QLUiP=(_rhl2l.Position-X4Xm.CFrame.Position).Magnitude
if(((2506*726+3)%48)==0x3)then end
if QLUiP<=nesV.Distance then
local BZxL,_SVn=X4Xm:WorldToViewportPoint(_rhl2l.Position)
if(((121*2389+4)%41)==0x21)then end
local evTT=(Vector2.new(BZxL.X,BZxL.Y)-F9j).Magnitude
if _SVn and evTT<=nesV.FOV then
if _kgF(_rhl2l)then
local _mnO4Q
if nesV.Priority==((sby[7]("zAzfzf",(0x16),6)))then
_mnO4Q=evTT
elseif nesV.Priority==((sby[7]("tGAstXRsAAAXRYfq",(0x3a),2)))then
_mnO4Q=QLUiP
else
if sby[6](sby[10][1])~=2050282867 then error(0x5a78) end
_mnO4Q=(sby[9])({8,1,8,2,14,1,3,17},{(0.1+0x0)},evTT,QLUiP)
end
if _mnO4Q<uY2n then
uY2n=_mnO4Q
VLT=_rhl2l
end
end
end
end
end
end
end
end
end
if sby[6](sby[10][2])~=3370614890 then error(0x9fa2) end
return VLT
end
if(((1686*3308+6)%50)>=0x32)then end
dN7Qv.RenderStepped:Connect(function()
if not nesV.Enabled then
return
end
local _EjVj=_WHU()
if not _EjVj then
return
end
local _tDm=math.clamp((0x214-0x213)/nesV.Speed,(0.02+0x0),((1+0x37d)-0x37d))
local KUkfD=CFrame.new(X4Xm.CFrame.Position,_EjVj.Position)
X4Xm.CFrame=X4Xm.CFrame:Lerp(KUkfD,_tDm)
end)
if(((3000*1984+6)%64)>=0x40)then end
local _TJkW=jb8:Tab({
Title=((sby[7]("sAfftWesAfeG",(0xf5),1))),
Icon=((sby[7]("tWAAtVAzRXfefWfcRb",(0xe9),5))),
})
if sby[6](sby[10][3])~=2048265731 then error(0x3cb9) end
local _TJkW=_TJkW:Section({Title=((sby[7]("VzWDAXqscVfs",(0x9f),2))),Opened=((0x0==0x0))})
if sby[6](sby[10][4])~=4099076799 then error(0x2e49) end
_TJkW:Toggle({
Title=((sby[7]("GsqtDRczqGszXVXbzcDXYftA",(0x97),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_DE5)
nesV.Enabled=_DE5
pEm.Visible=_DE5
end,
})
_TJkW:Toggle({
Title=((sby[7]("fVqqXcGqYcYfWWYsbWqGXYbX",(0x5d),4))),
Value=((0x0==0x0)),
Callback=function(aY22O)
nesV.VisCheck=aY22O
end,
})
if(((1779*2764+4)%55)==0x30)then end
_TJkW:Toggle({
Title=((sby[7]("YDGtWAbVfXADWbsz",(0x73),3)) .. (sby[7]("VDAsbetzYWcDffcR",(0x73),3)) .. (sby[7]("YYttzAVGRXYYDbDz",(0x73),3)) .. (sby[7]("AzGVAYtffA",(0x73),3))),
Value=((0x0==0x0)),
Callback=function(KPELr)
nesV.TeamCheck=KPELr
end,
})
if sby[6](sby[10][5])~=3787874593 then error(0xa517) end
local _TJkW=_TJkW:Section({Title=((sby[7]("cYYRsWcGcWeR",(0xaa),6))),Opened=((0x0==0x0))})
_TJkW:Slider({
Title=((sby[7]("RbfXcDfVWGYq",(0xf2),6)) .. (sby[7]("GcfccDfRGGYX",(0xf2),6)) .. (sby[7]("bsefeWeWztzA",(0xf2),6))),
Step=(0x269-0x268),
Value={Min=(0x47e-0x44c),Max=((400+0x366)-0x366),Default=(0x5*0x1e+0x0)},
Callback=function(RJePZ)
nesV.FOV=RJePZ
oh9()
end,
})
_TJkW:Slider({
Title=((sby[7]("GbWccDVAAcRcXAVsRXRtDscq",(0xbb),3))),
Step=((1+0x28f)-0x28f),
Value={Min=((100+0x7e)-0x7e),Max=(0x1e*0x42+0x14),Default=(0xbe*0x2+0x78)},
Callback=function(Yd0s)
nesV.Distance=Yd0s
end,
})
if(((1284*1077+1)%91)>=0x5b)then end
_TJkW:Slider({
Title=((sby[7]("szAftXbDAzAsbWRDbA",(0x74),3)) .. (sby[7]("YbbsfVzceAqXcWVcXA",(0x74),3)) .. (sby[7]("cXRWVcYAGfcGWWfe",(0x74),3))),
Step=(0x285-0x284),
Value={Min=((1+0x1b0)-0x1b0),Max=(0x3a2-0x384),Default=(0x2*0x2+0x1)},
Callback=function(g6j4)
nesV.Speed=g6j4
end,
})
if sby[6](sby[10][1])~=2050282867 then error(0x6b62) end
_TJkW:Dropdown({
Title=((sby[7]("cWWcGVYefcRteWtDRtAcsbzG",(0xc5),1))),
Values={((sby[7]("XRczXc",(0xb6),5))),((sby[7]("RcfAfsGAfWGsWzWY",(0x16),2))),((sby[7]("DDAWtWfq",(0xa1),3)))},
Value=((sby[7]("AtARAR",(0xe7),6))),
Callback=function(_ZtF)
nesV.Priority=_ZtF
end,
})
local _TJkW=_TJkW:Section({Title=((sby[7]("GWcGVXWWcGXc",(0x6d),4))),Opened=(((0x1+0x0)==0x1))})
_TJkW:Dropdown({
Title=((sby[7]("VeVWsfXqfDqbAXAtfXAzDGfR",(0xf7),3))),
Values={((sby[7]("YGXbXWXV",(0x2c),4))),((sby[7]("GYWRWzqfVGWt",(0xab),6)) .. (sby[7]("WeWfqbGcqfVA",(0xab),6)) .. (sby[7]("qAqcqtWc",(0xab),6))),((sby[7]("YXDbDGbzzt",(0x80),2)))},
Value=((sby[7]("qXVfVqXY",(0xd2),2))),
Callback=function(iTC5)
nesV.TargetPart=iTC5
end,
})
_TJkW:Button({
Title=((sby[7]("AczDsRRWecXqGYXDcbqfGYGG",(0x3d),1))),
Callback=function()
nesV.FOV=(0xd7a-0xce4)
nesV.Distance=(0x2*0xfa+0x0)
nesV.Speed=(0x2*0x2+0x1)
nesV.Priority=((sby[7]("DbDzDz",(0x4b),6)))
nesV.CircleColor=Color3.fromRGB((0x3b1-0x2b2),(0x16f-0x13d),(0x60e-0x5dc))
nesV.VisCheck=(((2-1)==0x1))
nesV.TeamCheck=((1<2))
nesV.TargetPart=((sby[7]("tXAYXetR",(0x3d),3)))
oh9()
end,
})
local Aoxd,dN7Qv,_QNBQ,_CfCta
do
local HXB=25410
while HXB~=28628 do
if HXB==25410 then
Aoxd=game:GetService(((sby[7]("zbzGeczDtYtqRX",(0x3b),2))))
HXB=16030
elseif HXB==16030 then
dN7Qv=game:GetService(((sby[7]("WXzVDWqReteeGzYDbcGG",(0x52),3))))
HXB=9820
elseif HXB==9820 then
_QNBQ=game:GetService(((sby[7]("qWWtGqWYGsWDGXGqGe",(0x7f),5))))
HXB=24062
elseif HXB==24062 then
_CfCta=Aoxd.LocalPlayer
HXB=28628
else
HXB=28628
end
end
end
if sby[6](sby[10][2])~=3370614890 then error(0xc122) end
local kac={
Enabled=(((0x1-0x1)==0x2)),
Visibility=((0x0==0x0)),
TeamCheck=((not(0x1==0x0))),
MissMode=((not(0x0==0x0))),
HitChance=(0x1b*0x2+0x2e),
Method=((sby[7]("DWzAcRbYeGXD",(0x34),2))),
Prediction=(((2-1)==0x1)),
PredictAmount=(0x264-0x263),
TargetType=((sby[7]("WfVebRqWVVzs",(0xbc),6))),
TargetPart=((sby[7]("XtVGzfDVDteY",(0x9e),6))),
Priority=((sby[7]("VGXfcAXeWRWDYWWYfAbbRtAD",(0x95),1))),
MaxDistance=(0x52b-0x143),
FOV=(0xc*0x2+0x33),
}
local lW33c,_DFM,g3gCp,_cjQ7
do
local G7SQD=30409
while G7SQD~=32578 do
if G7SQD==30409 then
lW33c=(0x5ef-0x207)
G7SQD=29612
elseif G7SQD==29612 then
_DFM=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
G7SQD=30109
elseif G7SQD==30109 then
g3gCp=table.unpack or unpack
G7SQD=12319
elseif G7SQD==12319 then
_cjQ7=nil
G7SQD=32578
else
G7SQD=32578
end
end
end
if(((2670*3138+5)%81)==0x4d)then end
local qomP={
[((sby[7]("sXtDRqeGtfsD",(0xfa),1)))]={((sby[7]("DbXbXecV",(0xa2),5)))},
[((sby[7]("ztfeRWzRfWbD",(0x98),5)))]={((sby[7]("AtzceWtqtztR",(0x98),4)) .. (sby[7]("eeeXAtectsts",(0x98),4)) .. (sby[7]("tctbetef",(0x98),4))),((sby[7]("XYbYbsbszAsYAztzAbfW",(0x67),1))),((sby[7]("GAGGWbWqVc",(0xe8),2)))},
[((sby[7]("VXVAGYDeDfqRbGYsVc",(0x58),2)))]={((sby[7]("XDYzYqDtsRDDsebDsReG",(0x6b),2))),((sby[7]("VGGRWtWbGD",(0x88),5)))},
}
local _DM7h
do
local NAVfq,iv80l,_dwkW
local _qRI=14596
while _qRI~=22154 do
if _qRI==14596 then
NAVfq=Instance.new(((sby[7]("ReAGtYRbRARsGXRtfA",(0xb2),4))))
_qRI=26374
elseif _qRI==26374 then
NAVfq.Name=((sby[7]("fzGzGzWqWqfXWWWVWV",(0xa2),6)))
_qRI=11891
elseif _qRI==11891 then
NAVfq.ResetOnSpawn=((not(0x0==0x0)))
_qRI=27773
elseif _qRI==27773 then
NAVfq.IgnoreGuiInset=(((2-1)==0x1))
_qRI=28958
elseif _qRI==28958 then
NAVfq.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_qRI=8351
elseif _qRI==8351 then
NAVfq.Parent=_CfCta:WaitForChild(((sby[7]("YXbzXXssbXzqsVzDsc",(0x2b),6))))
_qRI=15663
elseif _qRI==15663 then
_DM7h=Instance.new(((sby[7]("YYcfXXXRYe",(0x30),4))))
_qRI=19353
elseif _qRI==19353 then
_DM7h.Name=((sby[7]("RfRfffRDfDqc",(0x9),2)))
_qRI=10086
elseif _qRI==10086 then
_DM7h.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
_qRI=25331
elseif _qRI==25331 then
_DM7h.BackgroundTransparency=((1+0x246)-0x246)
_qRI=11355
elseif _qRI==11355 then
_DM7h.BorderSizePixel=(0x0-0x0)
_qRI=16351
elseif _qRI==16351 then
_DM7h.ZIndex=(0xc*0x2+0x3cf)
_qRI=11729
elseif _qRI==11729 then
_DM7h.Visible=(((1+1)==0x1))
_qRI=12700
elseif _qRI==12700 then
_DM7h.Parent=NAVfq
_qRI=23015
elseif _qRI==23015 then
iv80l=Instance.new(((sby[7]("XYefzzsbzAzAARAA",(0x67),1))))
_qRI=25621
elseif _qRI==25621 then
iv80l.Thickness=(1.5*1.0)
_qRI=13862
elseif _qRI==13862 then
iv80l.Color=Color3.fromRGB((0x260-0x161),(0xf*0x11+0x0),(0xa*0x19+0x5))
_qRI=9889
elseif _qRI==9889 then
iv80l.Transparency=(0.3+0x1-0x1)
_qRI=16402
elseif _qRI==16402 then
iv80l.Parent=_DM7h
_qRI=26588
elseif _qRI==26588 then
_dwkW=Instance.new(((sby[7]("stfXRtfAfDRYWRWt",(0xb1),1))))
_qRI=17529
elseif _qRI==17529 then
_dwkW.CornerRadius=UDim.new((0xe-0xd),(0xda-0xda))
_qRI=20520
elseif _qRI==20520 then
_dwkW.Parent=_DM7h
_qRI=22154
else
_qRI=22154
end
end
end
if(((1181*2926+1)%18)>=0x12)then end
dN7Qv.RenderStepped:Connect(function()
local i87=_QNBQ.CurrentCamera
if not i87 then return end
local _StP=kac.Enabled and kac.FOV>(0x177-0x177)
_DM7h.Visible=_StP
if _StP then
local NLd=kac.FOV*(0x3a-0x38)
_DM7h.Size=UDim2.fromOffset(NLd,NLd)
_DM7h.Position=UDim2.fromOffset(
i87.ViewportSize.X/((2+0x191)-0x191),
i87.ViewportSize.Y/(0x2*0x1+0x0)
)
end
end)
if sby[6](sby[10][3])~=2048265731 then error(0xfa52) end
local function mvIJ(kQr)
if sby[6](sby[10][4])~=4099076799 then error(0x9b25) end
return kQr and kQr:FindFirstChildOfClass(((sby[7]("tetAtRtYRzAXAcWb",(0x20),2))))
end
if sby[6](sby[10][5])~=3787874593 then error(0xb7fb) end
local function kkwR4(_ZT0)
if sby[6](sby[10][1])~=2050282867 then error(0xa2bd) end
local AtuN=mvIJ(_ZT0)
return(sby[9])({8,1,14,1,16},{nil},AtuN)and AtuN.Health>((0+0x1c4)-0x1c4)
end
local function _K3J(_vuxJ2)
if not kac.TeamCheck then return((not(0x0==0x0)))end
local lw0r5=_CfCta.Team
if(((2122*3037+2)%38)==0x9)then end
if not lw0r5 then return((not(0x0==0x0)))end
if sby[6](sby[10][2])~=3370614890 then error(0xc9fd) end
local _LnpS5=Aoxd:GetPlayerFromCharacter(_vuxJ2)
if(((1454*3970+6)%82)==0x30)then end
if not _LnpS5 then return((not(0x0==0x0)))end
if(((4069*2694+3)%16)==0xd)then end
return _LnpS5.Team==lw0r5
end
local function _f0EN(NmD)
if not NmD then return nil end
if(((3612*2924+6)%95)==0x47)then end
local stC=qomP[kac.TargetPart]or{((sby[7]("bRztAAte",(0xa4),1)))}
if(((2515*1190+3)%29)==0x9)then end
for nhkF,_vwlr in ipairs(stC)do
local J2n=NmD:FindFirstChild(_vwlr)
if(((2164*2013+4)%44)==0x24)then end
if J2n then return J2n end
end
if sby[6](sby[10][3])~=2048265731 then error(0xdfdf) end
return NmD:FindFirstChild(((sby[7]("qRWtVWqRXtcz",(0x4),1)) .. (sby[7]("GfGAGRqGXAXW",(0x4),1)) .. (sby[7]("VYGbqRVe",(0x4),1))))or NmD.PrimaryPart
end
if sby[6](sby[10][4])~=4099076799 then error(0x1d33) end
local function yetp()
local yPzv={}
if(((3977*1002+1)%44)==0x1d)then end
local function EU3m(vEC)
if not vEC or not vEC.Parent then return end
if not kkwR4(vEC)then return end
if sby[6](sby[10][5])~=3787874593 then error(0xef1a) end
if _K3J(vEC)then return end
if(((729*1817+2)%38)>=0x26)then end
local TJj=_f0EN(vEC)
if not TJj then return end
yPzv[#yPzv+(0x27-0x26)]={
char=vEC,
part=TJj,
root=vEC:FindFirstChild(((sby[7]("DXYRzzeY",(0x45),3)) .. (sby[7]("qXqRGeAc",(0x45),3)) .. (sby[7]("qccRGeWD",(0x45),3)) .. (sby[7]("qcsfReVD",(0x45),3))))or vEC.PrimaryPart,
}
end
for nUr0,N2v in ipairs(Aoxd:GetPlayers())do
if N2v~=_CfCta then EU3m(N2v.Character)end
end
if(((3560*4089+6)%31)>=0x1f)then end
if kac.TargetType==((sby[7]("bzRGAYeXttAc",(0xc),5)))then
for oG6,iXLU in ipairs(_QNBQ:GetChildren())do
if iXLU:IsA(((sby[7]("WAqeqVqfXb",(0xdb),2))))and iXLU~=_CfCta.Character then
if iXLU:FindFirstChildOfClass(((sby[7]("VsqYGDAcYXYqzqeq",(0x41),3))))
and not Aoxd:GetPlayerFromCharacter(iXLU)then
EU3m(iXLU)
end
end
end
end
if(((3266*1193+6)%17)==0x4)then end
return yPzv
end
local function bYPc(qxb)
if not kac.Visibility then return(((0x1+0x0)==0x1))end
local lGd=_QNBQ.CurrentCamera
if(((1245*1889+3)%24)>=0x18)then end
if not lGd then return((not(0x0==0x0)))end
if(((1033*218+3)%62)==0x3b)then end
local jv2F=RaycastParams.new()
jv2F.FilterType=_DFM
if sby[6](sby[10][1])~=2050282867 then error(0x9c27) end
jv2F.FilterDescendantsInstances=_CfCta.Character and{_CfCta.Character}or{}
jv2F.IgnoreWater=((0x0==0x0))
if(((542*3823+1)%24)>=0x18)then end
local B0oRH=_QNBQ:Raycast(lGd.CFrame.Position,
qxb.Position-lGd.CFrame.Position,
jv2F)
return(sby[9])({8,1,14,1,9},{nil},B0oRH)or B0oRH.Instance:IsDescendantOf(qxb.Parent)
end
if sby[6](sby[10][2])~=3370614890 then error(0xbf05) end
local function _uNm51()
_cjQ7=nil
if sby[6](sby[10][3])~=2048265731 then error(0x36a0) end
if not kac.Enabled then return end
local vYoCG=_QNBQ.CurrentCamera
if sby[6](sby[10][4])~=4099076799 then error(0xe4f6) end
if not vYoCG then return end
if kac.MissMode and math.random((0x10-0xf),(0x1e*0x2+0x28))>kac.HitChance then
return
end
local pUjVB=vYoCG.CFrame.Position
if(((495*2963+4)%29)==0x5)then end
local _TVQ=Vector2.new(vYoCG.ViewportSize.X/(0x27c-0x27a),vYoCG.ViewportSize.Y/(0x2*0x1+0x0))
if(((2209*729+1)%68)==0x3)then end
local LXc8j,_UiUs=nil,math.huge
for MeG,lIf in ipairs(yetp())do
local OOGm=lIf.part
if OOGm then
local eqAnE=OOGm.Position
if sby[6](sby[10][5])~=3787874593 then error(0xa081) end
local HIdiA=(eqAnE-pUjVB).Magnitude
if HIdiA<=kac.MaxDistance then
local TVNOv,_XoA=vYoCG:WorldToViewportPoint(eqAnE)
if _XoA then
local r9EW=(Vector2.new(TVNOv.X,TVNOv.Y)-_TVQ).Magnitude
if(((1017*1431+1)%30)==0x5)then end
if r9EW<=kac.FOV then
local _FQR6=(kac.Priority==((sby[7]("fVscsYfbzXbcRqsAbRRVeDYc",(0xaf),5))))and r9EW or HIdiA
if _FQR6<_UiUs then
if bYPc(OOGm)then
LXc8j,_UiUs=lIf,_FQR6
end
end
end
end
end
end
end
if LXc8j then
local kJvMf=LXc8j.part
local a3V3o=kJvMf.Position
if sby[6](sby[10][1])~=2050282867 then error(0x69ac) end
if kac.Prediction and LXc8j.root then
local Zt96M=(a3V3o-pUjVB).Magnitude
if(((4069*1705+4)%23)==0x8)then end
local _tWa=(sby[9])({8,1,8,2,18},{},Zt96M,lW33c)
a3V3o=a3V3o+LXc8j.root.AssemblyLinearVelocity*_tWa*kac.PredictAmount
end
_cjQ7={char=LXc8j.char,part=kJvMf,aim=a3V3o}
end
end
dN7Qv.RenderStepped:Connect(function()
pcall(_uNm51)
end)
if(((1777*803+4)%96)==0x1b)then end
local function _LzRP(hHP9D)
if(((4059*154+6)%62)==0x13)then end
if kac.Method==((sby[7]("DfDDsGsXbYzXte",(0x63),2)))then
return(sby[9])({8,1,14,1,9},{((sby[7]("AzWcGeWtWAGzWq",(0xfe),5)))},hHP9D)
elseif kac.Method==((sby[7]("stzcARtDtYfbfRGeqAVeGzqzcD",(0xa0),1)))then
return(sby[9])({8,1,14,1,9},{((sby[7]("tARtfqRAGVRXfRGYqRWWWRqzcc",(0xe6),2)))},hHP9D)
or hHP9D==((sby[7]("AXeDeDtYRfAVtDAzfcRzGefWRRGX",(0x9f),4)) .. (sby[7]("eqettARWAbtYAzAtRRGtRcRfRV",(0x9f),4)))
or hHP9D==((sby[7]("YVcWDXYzzWbXzXzRbq",(0x45),1)) .. (sby[7]("ceDzDzDDzYbAzVeqsz",(0x45),1)) .. (sby[7]("cAcWYfYesAbAzczR",(0x45),1)))
else
if(((1439*2145+3)%22)>=0x16)then end
return(sby[9])({8,1,14,1,9},{((sby[7]("zXsesceVzqtXtA",(0x73),1)))},hHP9D)
or hHP9D==((sby[7]("fcRXRfGcfRqtqVqeWVVGcVcDVA",(0x88),6)))
or hHP9D==((sby[7]("WcGsqbVRqscfqWVzcqYzXAXzXYbG",(0xaa),2)) .. (sby[7]("GRGYWDceVsqVVAVXcVDbXGXeYA",(0xaa),2)))
or hHP9D==((sby[7]("cAqfqfVRcDceVfVqYtcqYVYscY",(0x7),4)) .. (sby[7]("VtqfqsVzcGVccbVqcYccXtcDXe",(0x7),4)))
end
end
if(((731*1328+1)%24)>=0x18)then end
local fqW
fqW=hookmetamethod(game,((sby[7]("DeDRcGczcXDGDWDRDGDX",(0x28),5))),function(self,...)
local Qs3=getnamecallmethod()
if _cjQ7 and _LzRP(Qs3)then
local rWI8={...}
if Qs3==((sby[7]("zzbcsebtbAszzq",(0x46),5)))then
local _wd8,_uaLO=rWI8[(0xd1-0xd0)],rWI8[(0x20-0x1e)]
if typeof(_wd8)==((sby[7]("DcczcfXADsYWqV",(0xa9),5)))and typeof(_uaLO)==((sby[7]("qVWAGbqzqRcYWc",(0xf5),1)))then
local _Npmym=_cjQ7.aim-_wd8
if _Npmym.Magnitude>(0.001+0x0)then
rWI8[(0xe-0xc)]=_Npmym.Unit*_uaLO.Magnitude
return fqW(self,g3gCp(rWI8))
end
end
else
local SzMG=rWI8[(0x18-0x17)]
if typeof(SzMG)==((sby[7]("XesAsY",(0x71),1)))then
local rN3DA=_cjQ7.aim-SzMG.Origin
if rN3DA.Magnitude>(0.001+0x1-0x1)then
rWI8[(0x1be-0x1bd)]=Ray.new(SzMG.Origin,rN3DA.Unit*SzMG.Direction.Magnitude)
return fqW(self,g3gCp(rWI8))
end
end
end
end
return fqW(self,...)
end)
if(((1329*2992+3)%78)>=0x4e)then end
local fqZdQ=jb8:Tab({Title=((sby[7]("stqcAsRYeAzW",(0x88),3))),Icon=((sby[7]("VzVzVeceXfYbYADsYV",(0x6f),6)))})
local fqZdQ=fqZdQ:Section({Title=((sby[7]("VeDbszVDYXDtcYbXbzXYbXzs",(0x94),4))),Opened=(((0x1+0x0)==0x1))})
if sby[6](sby[10][2])~=3370614890 then error(0x70fe) end
fqZdQ:Toggle({
Title=((sby[7]("sXRAAXbGfGtsbetYfbeARARq",(0x2),5))),
Desc=((sby[7]("ADVDetYAVVqXcXDssz",(0x83),3))),
Value=kac.Enabled,
Callback=function(lYyEv)
kac.Enabled=lYyEv
if not lYyEv then _cjQ7=nil end
end,
})
fqZdQ:Toggle({
Title=((sby[7]("GVGYXYGsqXDWceqAstVGYfesbsYqtW",(0x93),6))),
Desc=((sby[7]("fqXAVDGfXADtWGDVbsqtYqsbVzsWsf",(0x5b),4)) .. (sby[7]("fqXYYtGWYtcWWAXVbRqADRYGVAbbsY",(0x5b),4))),
Value=kac.Visibility,
Callback=function(I1H)
kac.Visibility=I1H
end,
})
if(((2462*247+6)%97)==0xf)then end
fqZdQ:Toggle({
Title=((sby[7]("tWWDWXAcVfcbRVcXVRfWcYVc",(0x2e),4))),
Desc=((sby[7]("WsqbXfqAGVDAqtXfbcVfcszGXbDetADtzGAX",(0x7e),6)) .. (sby[7]("WRWfXfqtWzDtWqVWbDVYDRzfYVYXtfDebbAY",(0x7e),6))),
Value=kac.TeamCheck,
Callback=function(_oyF)
kac.TeamCheck=_oyF
end,
})
fqZdQ:Toggle({
Title=((sby[7]("eqRAAWeAAWAYzcRDRAztbzet",(0x10),5))),
Desc=((sby[7]("RRqsYfefss",(0x80),3)) .. (sby[7]("bszADtVsqt",(0x80),3)) .. (sby[7]("GfARYsGfWf",(0x80),3)) .. (sby[7]("VtWsXteRss",(0x80),3)) .. (sby[7]("cRYfWsGf",(0x80),3))),
Value=kac.MissMode,
Callback=function(uWTm8)
kac.MissMode=uWTm8
end,
})
fqZdQ:Slider({
Title=((sby[7]("eeAGbstVsqeGRDDAYWtsfcRzse",(0x1c),1))),
Desc=((sby[7]("YqDqtsDfDRAcbYttff",(0x66),6)) .. (sby[7]("XsYftsbebsAXbYttfR",(0x66),6)) .. (sby[7]("bRYetbYGbfAXeAsDff",(0x66),6)) .. (sby[7]("XbYbtzYRseAczctbfA",(0x66),6))),
Step=(0x36c-0x36b),
Value={Min=((0+0x105)-0x105),Max=((100+0x19c)-0x19c),Default=kac.HitChance},
Callback=function(sKYsM)
kac.HitChance=sKYsM
end,
})
if sby[6](sby[10][3])~=2048265731 then error(0xd036) end
fqZdQ:Dropdown({
Title=((sby[7]("bVActYsVRRGtzWRYGXeGfeRY",(0xee),4))),
Desc=((sby[7]("WVRGRbfRYfDRcRbWzVXW",(0x38),2)) .. (sby[7]("DsqebfXqqYsVbDcceWef",(0x38),2)) .. (sby[7]("bRXqqYRsAVRtWWsA",(0x38),2))),
Values={((sby[7]("ftXRYtGeXzYq",(0x56),4))),((sby[7]("AtsRzDtbzqbGfVeAzY",(0x26),5)))},
Value=kac.TargetType,
Callback=function(ryo)
kac.TargetType=ryo
end,
})
if(((168*2621+3)%27)==0x3)then end
fqZdQ:Dropdown({
Title=((sby[7]("ccbAeAbzYRAADcsYRXeYetGW",(0x55),6))),
Desc=((sby[7]("tAqcAtffcW",(0x15),6)) .. (sby[7]("qetVRqcbRG",(0x15),6)) .. (sby[7]("AsGtVtWbRf",(0x15),6)) .. (sby[7]("fVqVfGAccV",(0x15),6)) .. (sby[7]("RD",(0x15),6))),
Values={((sby[7]("cfbXbzXzeXsX",(0xa8),4))),((sby[7]("GYYeYeXqGVWf",(0x8c),1))),((sby[7]("GVqeXqGAWsDzqbXfbc",(0xcf),6)))},
Value=kac.TargetPart,
Callback=function(_hi4)
kac.TargetPart=_hi4
end,
})
fqZdQ:Dropdown({
Title=((sby[7]("AAGzqVRecGcqfsVtcbGsqDYs",(0x35),4))),
Desc=((sby[7]("GGcfcWcWqceXeqGc",(0x50),6)) .. (sby[7]("YGAqbVbDfzsqztGc",(0x50),6)) .. (sby[7]("tDDGsqRWeqebGAeb",(0x50),6)) .. (sby[7]("bsDWADbfeefXzzts",(0x50),6))),
Values={((sby[7]("cVqcqYcbWXWcDqGAWRDVqDWc",(0xe7),5))),((sby[7]("GqYGcsVYDbYGVRXscqqDDVXb",(0xcd),5)))},
Value=kac.Priority,
Callback=function(piW4)
kac.Priority=piW4
end,
})
fqZdQ:Dropdown({
Title=((sby[7]("DXeeRAtzzGGsRsRcWYtDfAVR",(0x26),6))),
Desc=((sby[7]("DzsczqfVqRYAGzDXcc",(0x5d),3)) .. (sby[7]("YezcsqtqtfYAseYYXc",(0x5d),3))),
Values={((sby[7]("qXszDtVGzebe",(0x8e),4))),((sby[7]("ebzRsezYeAzGzc",(0x7e),4))),((sby[7]("etbceRzDRYAbARRetAWeqzGzqD",(0x80),1)))},
Value=kac.Method,
Callback=function(_z7ysK)
kac.Method=_z7ysK
end,
})
if sby[6](sby[10][4])~=4099076799 then error(0xef97) end
fqZdQ:Slider({
Title=((sby[7]("YczDADbXsWfqVYDXDDDD",(0x3e),6))),
Desc=((sby[7]("DWWYWbDRqDGYYD",(0xf0),5)) .. (sby[7]("GbWsDeVfVfYGVq",(0xf0),5)) .. (sby[7]("WeDRqqWVDAGYGA",(0xf0),5)) .. (sby[7]("DVqXVRDcqcGt",(0xf0),5))),
Step=(0x68-0x67),
Value={Min=(0xa*0x1+0x0),Max=(0x3*0x2+0x1ee),Default=kac.FOV},
Callback=function(_Pdlfd)
kac.FOV=_Pdlfd
end,
})
fqZdQ:Slider({
Title=((sby[7]("GbDDYbVGDYDbVcYRXeqcYYDY",(0x4b),5))),
Desc=((sby[7]("AbbeeftfsezY",(0x22),5)) .. (sby[7]("AbsqsftfsVet",(0x22),5)) .. (sby[7]("ADsebWtVstzt",(0x22),5)) .. (sby[7]("Aszseetqbzee",(0x22),5))),
Step=(0x2*0x2+0x6),
Value={Min=((50+0x152)-0x152),Max=(0xa*0x1f4+0x0),Default=kac.MaxDistance},
Callback=function(Z2r0)
kac.MaxDistance=Z2r0
end,
})
fqZdQ:Toggle({
Title=((sby[7]("WfXWDcWbDqcV",(0xbf),5))),
Desc=((sby[7]("ttAYsWAWGszDReGett",(0xce),2)) .. (sby[7]("tceDsVRGGYzcWAGett",(0xce),2)) .. (sby[7]("RefzsffqGAebGcWttt",(0xce),2))),
Value=kac.Prediction,
Callback=function(rHW)
kac.Prediction=rHW
end,
})
if sby[6](sby[10][5])~=3787874593 then error(0xf453) end
fqZdQ:Slider({
Title=((sby[7]("XAzsttYGtqeeDeAqAf",(0xba),4))),
Desc=((sby[7]("YAsctXDfeXeDbARsRAsAfR",(0xc9),4)) .. (sby[7]("tbYWAbtXDWebRsbVAsRb",(0xc9),4))),
Step=(0.1+0x0),
Value={Min=(0.1*1.0),Max=(0x94-0x91),Default=kac.PredictAmount},
Callback=function(YwP9X)
kac.PredictAmount=YwP9X
end,
})
local Aoxd,dN7Qv,_CfCta,qG1,_y4m,_ZZlmh,_sqxT,_cN2Md,SsK
do
local JIz=21502
while JIz~=20334 do
if JIz==21502 then
Aoxd=game:GetService(((sby[7]("zqGcRDAbtezAft",(0x8e),3))))
JIz=23890
elseif JIz==23890 then
dN7Qv=game:GetService(((sby[7]("fVAXRWGWfcftfAGfWzWA",(0xc9),4))))
JIz=17604
elseif JIz==17604 then
_CfCta=Aoxd.LocalPlayer
JIz=17747
elseif JIz==17747 then
qG1=(0x2*0x5+0x0)
JIz=31304
elseif JIz==31304 then
_y4m=(0.1+0x0)
JIz=17034
elseif JIz==17034 then
_ZZlmh=((not(0x0==0x0)))
JIz=25967
elseif JIz==25967 then
_sqxT=(((0x1+0x0)==0x1))
JIz=18143
elseif JIz==18143 then
_cN2Md=Color3.fromRGB((0x38e-0x28f),(0x25*0x6+0x21),(0x43b-0x33c))
JIz=9933
elseif JIz==9933 then
SsK=setmetatable({},{__mode=((sby[7]("RX",(0xf5),6)))})
JIz=20334
else
JIz=20334
end
end
end
if sby[6](sby[10][1])~=2050282867 then error(0x41c0) end
local function VeX(_qImq)
if sby[6](sby[10][2])~=3370614890 then error(0x32b3) end
local hhD=_qImq:FindFirstChild(((sby[7]("YfYzYssA",(0x9b),2)) .. (sby[7]("YtYRYfYD",(0x9b),2)) .. (sby[7]("XtYbYfbV",(0x9b),2)) .. (sby[7]("XtXXDAbX",(0x9b),2))))
if hhD and hhD:IsA(((sby[7]("eAbVzYeAseAfAVRG",(0x7b),1))))then return hhD end
if sby[6](sby[10][3])~=2048265731 then error(0x5b2b) end
local c1so=_qImq:FindFirstChildOfClass(((sby[7]("GDcDcbcsDXYWsbbG",(0x2b),1))))
if sby[6](sby[10][4])~=4099076799 then error(0x9b8d) end
if c1so and c1so.RootPart and c1so.RootPart:IsA(((sby[7]("bAbYzReYebzWtzRG",(0x4e),2))))then
return c1so.RootPart
end
if sby[6](sby[10][5])~=3787874593 then error(0x55e6) end
if _qImq.PrimaryPart and _qImq.PrimaryPart:IsA(((sby[7]("WXVeVRXXDVDDYeDb",(0x13),1))))then
return _qImq.PrimaryPart
end
for Li9qd,_DeAzC in ipairs(_qImq:GetDescendants())do
if _DeAzC:IsA(((sby[7]("bsYfXqYXbfDVYDDz",(0x3f),4))))then return _DeAzC end
end
return nil
end
local function _K3J(aegf)
if not _sqxT then return((0x0==0x1))end
if(((862*689+6)%45)==0x12)then end
local YqtC=_CfCta.Team
if not YqtC then return(((1+1)==0x1))end
if(((745*1416+1)%75)==0xa)then end
return aegf.Team==YqtC
end
local function _hPXsw(_UXpH1)
if not SsK[_UXpH1]then
SsK[_UXpH1]={
Size=_UXpH1.Size,Color=_UXpH1.Color,
Transparency=_UXpH1.Transparency,Shape=_UXpH1.Shape,
Material=_UXpH1.Material,CanCollide=_UXpH1.CanCollide,
}
end
if(((3785*1593+3)%64)>=0x40)then end
_UXpH1.Size=Vector3.new(qG1,qG1,qG1)
_UXpH1.Color=_cN2Md
_UXpH1.Transparency=_y4m
_UXpH1.Shape=Enum.PartType.Block
if(((3764*2475+4)%80)>=0x50)then end
_UXpH1.Material=Enum.Material.SmoothPlastic
if(((3186*2519+1)%94)==0x30)then end
_UXpH1.CanCollide=((0x0==0x1))
end
local function S7u5A()
local _JbS={}
if(((733*1226+3)%50)==0xe)then end
for esi,_vva in pairs(SsK)do
if esi and esi.Parent then
esi.Size=_vva.Size
if sby[6](sby[10][1])~=2050282867 then error(0x40a8) end
esi.Color=_vva.Color
esi.Transparency=_vva.Transparency
esi.Shape=_vva.Shape
esi.Material=_vva.Material
esi.CanCollide=_vva.CanCollide
end
table.insert(_JbS,esi)
end
for gbn,bPrjH in ipairs(_JbS)do
SsK[bPrjH]=nil
end
end
dN7Qv.Heartbeat:Connect(function()
if not _ZZlmh then return end
for JbnQu,cUp in ipairs(Aoxd:GetPlayers())do
if cUp~=_CfCta and not _K3J(cUp)then
local _Dk00=cUp.Character
if _Dk00 then
local _yoq7=VeX(_Dk00)
if _yoq7 then
_hPXsw(_yoq7)
end
end
end
end
end)
local nYS8=jb8:Tab({Title=((sby[7]("YYGDGesGRste",(0xfb),5))),Icon=((sby[7]("fcRYfVGDGfWR",(0xdd),4)))})
nYS8:Slider({
Title=((sby[7]("DqYbVzDfbscfDDsDXctAteYY",(0x22),2))),
Desc=((sby[7]("bRetRRtssWGz",(0x5a),6)) .. (sby[7]("zRzfRfetzzGt",(0x5a),6)) .. (sby[7]("XDXVDRDtXcVX",(0x5a),6)) .. (sby[7]("AAeeezfbVtsA",(0x5a),6)) .. (sby[7]("tctc",(0x5a),6))),
Step=((1+0x11a)-0x11a),
Value={Min=(0xf8-0xf7),Max=(0x262-0x19a),Default=qG1},
Callback=function(QWiFV)
qG1=QWiFV
for _Hli9S in pairs(SsK)do
if _Hli9S and _Hli9S.Parent then
_Hli9S.Size=Vector3.new(qG1,qG1,qG1)
end
end
end,
})
if sby[6](sby[10][2])~=3370614890 then error(0x9c89) end
nYS8:Toggle({
Title=((sby[7]("stqYWsVDDffWctGXtstXRfeW",(0xb8),3))),
Desc=((sby[7]("WWXYYGqYXcbXcz",(0x50),2)) .. (sby[7]("DbWYDRXGVRYVze",(0x50),2)) .. (sby[7]("sAeXRcXXYcVcDD",(0x50),2)) .. (sby[7]("sVzVeDet",(0x50),2))),
Value=_ZZlmh,
Callback=function(_Xo8)
_ZZlmh=_Xo8
if not _Xo8 then
S7u5A()
end
end,
})
if(((2299*1562+4)%40)>=0x28)then end
nYS8:Toggle({
Title=((sby[7]("qGDYDcVcYWsXcqzcsAXGzXsV",(0x8d),4))),
Desc=((sby[7]("ffzAeRWbXtXWVtXtVVceGA",(0x53),1)) .. (sby[7]("bbfReWDAGcXbDGqsWWWc",(0x53),1))),
Value=_sqxT,
Callback=function(G440)
_sqxT=G440
end,
})
if sby[6](sby[10][3])~=2048265731 then error(0xdae7) end
nYS8:Slider({
Title=((sby[7]("AWVqcGRVVqqRfRYtXqGGXVYqWGcGYs",(0x3d),4))),
Desc=((sby[7]("XqVYVGcD",(0x1e),4)) .. (sby[7]("VeqDbctG",(0x1e),4)) .. (sby[7]("qzWGtRWW",(0x1e),4)) .. (sby[7]("WttzfzGV",(0x1e),4)) .. (sby[7]("bzDDbfbG",(0x1e),4))),
Step=(0xb-0xa),
Value={Min=(0x3c-0x3c),Max=(0x275-0x211),Default=math.floor(_y4m*(0xa*0x2+0x50))},
Callback=function(zWz1z)
_y4m=(sby[9])({8,1,14,1,18},{(0xaf0-0xa8c)},zWz1z)
for aJY in pairs(SsK)do
if aJY and aJY.Parent then
aJY.Transparency=_y4m
end
end
end,
})
nYS8:Colorpicker({
Title=((sby[7]("GGXDcAXcVfqVDVqfRtbeAfRe",(0x92),1))),
Desc=((sby[7]("XXVVRVfq",(0x1),3)) .. (sby[7]("WADYfqbG",(0x1),3)) .. (sby[7]("VsGzsRff",(0x1),3)) .. (sby[7]("ezXRReAA",(0x1),3)) .. (sby[7]("XfRAfb",(0x1),3))),
Default=_cN2Md,
Callback=function(_PWo)
_cN2Md=_PWo
for bFyi in pairs(SsK)do
if bFyi and bFyi.Parent then
bFyi.Color=_cN2Md
end
end
end,
})
local bbPcP=jb8:Tab({
Title=((sby[7]("GRqXYDcVXGbWXeVYzzDbXRtb",(0x9f),6))),
Icon=((sby[7]("bqeGzzAGtfttfDRYGX",(0x8c),1))),
})
if(((46*288+5)%74)==0x33)then end
local bbPcP=bbPcP:Section({Title=((sby[7]("bsAcAVeAfAtRecfDfbzcfARV",(0x8b),5))),Opened=((0x0==0x0))})
if(((3769*2681+2)%61)==0x3)then end
bbPcP:Toggle({
Title=((sby[7]("YGbDAszXeqRVeAzbGtAzeGqz",(0x3d),6))),
Value=((2<1)),
Callback=function(B1G)
MolBL=B1G
if MolBL then
_vMc()
else
p0Zlo()
end
end,
})
if sby[6](sby[10][4])~=4099076799 then error(0xe608) end
bbPcP:Slider({
Title=((sby[7]("YWVtVeYXqXRYsAfWRWsRtqtV",(0x77),5))),
Step=(0x4c-0x4b),
Value={Min=(0x27-0x26),Max=((10+0x27a)-0x27a),Default=(0x2*0x1+0x0)},
Callback=function(B3giY)
Jkme=B3giY
end,
})
bbPcP:Button({
Title=((sby[7]("AWDfVAcbYYAc",(0xcd),3)) .. (sby[7]("zGbttAzeWYtc",(0xcd),3)) .. (sby[7]("VGztWAqsqYtc",(0xcd),3))),
Callback=function()
_mcBD={}
end,
})
bbPcP:Button({
Title=((sby[7]("fGeWbYWXYR",(0x53),1)) .. (sby[7]("zcfAeqceGe",(0x53),1)) .. (sby[7]("ebbeRbcADG",(0x53),1)) .. (sby[7]("fqsVbGWDDY",(0x53),1)) .. (sby[7]("sefVsGXq",(0x53),1))),
Callback=function()
if not MolBL then
return
end
local o2LqZ=m20iI:WaitForChild(((sby[7]("qzebYYYqARqtfbADcW",(0x33),3))))
rw5c(o2LqZ)
pcall(function()
for _HTEDG,Ilm in pairs(xX3:GetChildren())do
if Ilm:IsA(((sby[7]("WXVzGXVXVXcRXcXRcD",(0x7b),6))))then
rw5c(Ilm)
end
end
end)
end,
})
