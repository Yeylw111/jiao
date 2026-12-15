--[[ This file is protected by ylw ]]
local _Sm={}
_Sm[1],_Sm[2],_Sm[3]=string.byte,string.char,table.concat
_Sm[4]=(function()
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
_Sm[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Sm[1](s,i))%0x100000000 end
return h%0x100000000
end
_Sm[5]={}
do local t="RYGWczXbfADtVsqe" for i=1,#t do _Sm[5][_Sm[1](t,i)]=i-1 end end
_Sm[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Sm[2](_Sm[4](_Sm[5][_Sm[1](s,i*2-1)]*16+_Sm[5][_Sm[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Sm[2]((_Sm[5][_Sm[1](s,i*2-1)]*16+_Sm[5][_Sm[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Sm[4](_Sm[5][_Sm[1](s,i*2-1)]*16+_Sm[5][_Sm[1](s,i*2)],(k*j)%256) o[j]=_Sm[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Sm[2]((_Sm[5][_Sm[1](s,i*2-1)]*16+_Sm[5][_Sm[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Sm[2](_Sm[4](_Sm[5][_Sm[1](s,i*2-1)]*16+_Sm[5][_Sm[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Sm[5][_Sm[1](s,i*2-1)]*16+_Sm[5][_Sm[1](s,i*2)] o[j]=_Sm[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Sm[3](o)
end
_Sm[9]=function(kt,Nt,...)
local wyu={}
local y3C=0
local _Mqi={...}
local t2=1
while t2<=#kt do
local _QL=kt[t2]
if _QL==15 then t2=t2+1 y3C=y3C+1 wyu[y3C]=Nt[kt[t2]]
elseif _QL==11 then t2=t2+1 y3C=y3C+1 wyu[y3C]=_Mqi[kt[t2]]
elseif _QL==8 then y3C=y3C-1 wyu[y3C]=wyu[y3C]+wyu[y3C+1]
elseif _QL==3 then y3C=y3C-1 wyu[y3C]=wyu[y3C]-wyu[y3C+1]
elseif _QL==19 then y3C=y3C-1 wyu[y3C]=wyu[y3C]*wyu[y3C+1]
elseif _QL==7 then y3C=y3C-1 wyu[y3C]=wyu[y3C]/wyu[y3C+1]
elseif _QL==4 then y3C=y3C-1 wyu[y3C]=wyu[y3C]%wyu[y3C+1]
elseif _QL==18 then y3C=y3C-1 wyu[y3C]=wyu[y3C]//wyu[y3C+1]
elseif _QL==17 then y3C=y3C-1 wyu[y3C]=wyu[y3C]^wyu[y3C+1]
elseif _QL==2 then y3C=y3C-1 wyu[y3C]=wyu[y3C]..wyu[y3C+1]
elseif _QL==6 then y3C=y3C-1 wyu[y3C]=wyu[y3C]==wyu[y3C+1]
elseif _QL==16 then y3C=y3C-1 wyu[y3C]=wyu[y3C]~=wyu[y3C+1]
elseif _QL==13 then y3C=y3C-1 wyu[y3C]=wyu[y3C]<wyu[y3C+1]
elseif _QL==5 then y3C=y3C-1 wyu[y3C]=wyu[y3C]<=wyu[y3C+1]
elseif _QL==10 then y3C=y3C-1 wyu[y3C]=wyu[y3C]>wyu[y3C+1]
elseif _QL==1 then y3C=y3C-1 wyu[y3C]=wyu[y3C]>=wyu[y3C+1]
elseif _QL==14 then wyu[y3C]=-wyu[y3C]
elseif _QL==12 then wyu[y3C]=not wyu[y3C]
elseif _QL==9 then wyu[y3C]=#wyu[y3C]
end
t2=t2+1
end
return wyu[y3C]
end
do
local ok3,b=pcall(function() return _Sm[1]("A",1)==65 and _Sm[2](66)=="B" and _Sm[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x8090) end
end
_Sm[10]={"4996a6cd61d572e7361969391f","6db333e08cf204b24aa2786a6092","9a205a6a02f4556","58b8486ff2510c0acbe4"}
if _Sm[6](_Sm[10][1])~=3982203702 or _Sm[6](_Sm[10][2])~=4236850926 or _Sm[6](_Sm[10][3])~=2471984193 or _Sm[6](_Sm[10][4])~=3654364735 then error(0x7e4e) end
_Sm[11]=loadstring or load
local _t9NZp,_eux,m20Al,_iyrvM,wVSMB,vSC,ADeR,JCc,lYKt5,HCH2,Yg9,_GgDWa,MH6y,_vfJ1,_YV7,_cWMv
do
local KdM,_bBbm,Hp6Xz,Ru5,_IJCH,cDBU8,VbR,ynl,_eEvxV,_TcVu,_hHtTt,ae6,qB2H,oC7,DtH3p,EN9j2,Xk5,ppMi,_Xlk,SK2G,_M84,Gik,_eWuBn,_PPtsz,lfhmy,jlqij,h8tIc,U2qc,Kgjlz,sWzC,CKwnr,_BG3,_jCg,eQh,TmD,Tu3,rAujV,rBZwS,zy8,mq9Q,b7nw,PLk,_w6NJs,HUEIV,TSpJF,dDIr,CY0,SPiW8,ANpU,_Bfo,ugi,EnQ,HhCaA,di0,_AXEy,MEG,N9cg,_jvdBx,R9wH,_k2P,djPY,_cRvyd,V2Vn,ZVfI,bmQU5,_VR4BS,_vAN,_qQq,A1jTd,_zYZGw,qd31,_aew,_sXCXn,_Pjhaf,T3L,Ex6,jZz,_eAo,AObOh,_yMF,GctV,_Ws8,ozi,_er1V,Csa0i,tiXa,_IY2g,oRuLv,_VYrN,FNHHz,_DkJ,N0M,_y31r,_DPzm
_t9NZp=(_Sm[11])(game:HttpGet(((_Sm[7]("tcfsWXsDARbfVDqWcAecAtWGRADY",(0x27),3)) .. (_Sm[7]("VcDsAWctbRXAYecbssActDGGVfXR",(0x27),3)) .. (_Sm[7]("WYqfVbsDcRVfXqfcYfYzXDcWDVXR",(0x27),3)) .. (_Sm[7]("sRVVAGttsRsAVDGXfVAzttfbAVsz",(0x27),3)) .. (_Sm[7]("tVzWqDXctADqRbWVWYbDqWzfeY",(0x27),3)))))()
_eux=_t9NZp:CreateWindow({
Title=((_Sm[7]("VWVXeXDbAtAXDX",(0xea),6))),
Icon=((_Sm[7]("VftctttX",(0x3a),2))),
Author=((_Sm[7]("AbfYstfbXsbW",(0xf9),5))),
Folder=((_Sm[7]("VXWztGDXcXtXWc",(0xf0),3))),
Background=((_Sm[7]("sbtXtYtftfeceqettRtWDAffAXfcVbfefR",(0xde),5)) .. (_Sm[7]("sGqsAVDstGDGDXqzqXqteGfDfDfbfXVWAs",(0xde),5)) .. (_Sm[7]("sqtzqDtDDqDfDGettetetVfcARVAfcfsfX",(0xde),5)) .. (_Sm[7]("sYqsDVDzDDDAtcfttWtzDDfqfefAfffftR",(0xde),5)) .. (_Sm[7]("fqezeVeqetetqfqVqWqeqqsGsDVfAAfGff",(0xde),5))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset(((580+0x2c2)-0x2c2),(0x532-0x366)),
Transparency=(0.0+0x0),
Theme=((_Sm[7]("fqfqbXzG",(0x7),2))),
SideBarWidth=(0x50*0x2+0x28),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((2618*2612+4)%76)>=0x4c)then end

KdM=_eux.UIElements.Main
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xb1aa) end
if KdM then
local _naVs=Instance.new(((_Sm[7]("qXsbVDtqtWVtVVtb",(0x4),6))))
_naVs.Name=((_Sm[7]("DVsYszVRDAVztqtXDsDG",(0x91),4)))
_naVs.Thickness=(1.5*1.0)
_naVs.Color=Color3.fromRGB((0x26*0x1+0x16),((150+0xb9)-0xb9),(0x44*0x2+0x77))
if(((2520*146+5)%23)==0x3)then end
_naVs.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x952c) end
local _amrK=Instance.new(((_Sm[7]("GfVWsRsXsRsDDGtsftfX",(0x70),1))))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x9968) end
_amrK.Name=((_Sm[7]("DtDzVVXbRqfAsYWAeGDVAcfs",(0xa9),3)))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xc9f9) end
_amrK.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f1-0x1f1),Color3.fromRGB((0x3f*0x2+0x4a),(0x1a*0x9+0x1),(0x4*0x3f+0x3))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x26*0x3+0x6),(0x3*0x3f+0x1),(0x2*0x2+0xfb))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x26*0x1+0x2),(0x410-0x38e),((255+0x346)-0x346))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x11*0x1+0x3),(0x3d4-0x38e),(0x5*0x28+0x0))),
ColorSequenceKeypoint.new(((1+0x265)-0x265),Color3.fromRGB((0x138-0x130),(0x2d0-0x2bc),((60+0x1ec)-0x1ec)))
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xec1f) end
_amrK.Enabled=((1<2))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x621f) end
_amrK.Offset=Vector2.new((0x0-0x0),(0xbf-0xbf))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x548f) end
_naVs.Parent=KdM
if(((834*3638+5)%16)>=0x10)then end
_amrK.Parent=_naVs
task.spawn(function()
local F6b=((40+0x295)-0x295)
while KdM and KdM.Parent do
task.wait((0.01+0x0))
_amrK.Rotation=(_amrK.Rotation+F6b*(0.1*1.0))%(0x26*0x9+0x12)
end
end)
end
_eux:EditOpenButton({
Title=((_Sm[7]("DYAeXqbGRYbbzq",(0xe0),1))),
Icon="",
CornerRadius=UDim.new((0x21e-0x21e),(0xe0-0xd0)),
StrokeThickness=(0x19c-0x19a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x36b-0x36b),Color3.fromRGB(((200+0x160)-0x160),((235+0x2ae)-0x2ae),((255+0x3c)-0x3c))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x16*0x2+0x2e),((170+0x2a5)-0x2a5),(0xbf4-0xaf5))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x226-0x208),(0x1b*0x4+0x2),((255+0x2a0)-0x2a0))),
ColorSequenceKeypoint.new((0x12b-0x12a),Color3.fromRGB(((10+0x291)-0x291),(0x233-0x215),(0x1a6-0x156)))
}),
Draggable=((0x0==0x0)),
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x1b36) end

_eux:Tag({
Title=((_Sm[7]("RAbfAXeqAW",(0xe2),1)) .. (_Sm[7]("csYADstYVX",(0xe2),1)) .. (_Sm[7]("cYcDqeDqAt",(0xe2),1)) .. (_Sm[7]("RfbGDR",(0xe2),1))),
Color=Color3.fromHex(((_Sm[7]("bcGGccWftqsqAR",(0x4a),1))))
})
_eux:Tag({
Title=((_Sm[7]("AeesqYqGetqAezqq",(0x63),5))),
Color=Color3.fromHex(((_Sm[7]("zcGzAYDRebRXRW",(0x31),3))))
})
_eux:Tag({
Title=((_Sm[7]("fcfGebGqXVqXzYDsfXXYVDYXYYWt",(0x65),3)))..os.date(((_Sm[7]("qsYVqtsqGYsVVeRA",(0x33),4)))),
Color=Color3.fromHex(((_Sm[7]("sXDRDGVVfAbeVV",(0xfe),3))))
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x16a8) end

_bBbm=_eux:Tab({
Title=((_Sm[7]("sVcVXfssDRfbtYeGYGYXfbbY",(0x1f),3))),
Icon=((_Sm[7]("YbqbqWeR",(0x68),1))),
})
if(((535*3663+6)%12)==0x5)then end

Hp6Xz=_bBbm:Section({Title=((_Sm[7]("WDAWefAW",(0x57),3)) .. (_Sm[7]("zqzWWtzz",(0x57),3)) .. (_Sm[7]("zeqbtsWG",(0x57),3)) .. (_Sm[7]("zeqbtstz",(0x57),3))),Opened=((not(0x1==0x0)))})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x8b38) end

Hp6Xz:Paragraph({
Title=((_Sm[7]("VWbzbfDfzAcscfzf",(0x9c),6)) .. (_Sm[7]("tWDVDRADfeffbVcq",(0x9c),6))),
Desc=((_Sm[7]("qtAXAbWRceXeYDtYAYVR",(0xa3),1)) .. (_Sm[7]("YeRcGVzqXesYDzGRczVR",(0xa3),1)) .. (_Sm[7]("WfWsGezeXbYXXqff",(0xa3),1))),
Image=((_Sm[7]("YtqAqeqW",(0x3d),5))),
ImageSize=((40+0x13a)-0x13a),
})
Ru5=_bBbm:Section({Title=((_Sm[7]("AetWtRtDeettfRVf",(0xe8),5)) .. (_Sm[7]("fzqbebqVeYsGVtsY",(0xe8),5))),Opened=((2<1))})
Ru5:Paragraph({
Title=((_Sm[7]("DefWfRfDVeDtARsf",(0xf0),5)) .. (_Sm[7]("tzsbVbsVVYVGstVY",(0xf0),5))),
Desc=((_Sm[7]("qeqDAWWqXAcGqXtbAVVsfqqAtfVXqYzbsetD",(0xa7),1)) .. (_Sm[7]("qAGAXVbRRYbcAzqDDRDDYXYfbtRRfWebYqbX",(0xa7),1)) .. (_Sm[7]("RfcfAzWqzXbRqctfDbVVtVqWtzsbezAeRbGV",(0xa7),1)) .. (_Sm[7]("qAqYAzeRtzYVfGAzettsAqXVtfsDVRAGGDRt",(0xa7),1)) .. (_Sm[7]("zRbfcbWWzRzbqbffDXVetAsWtbeAsR",(0xa7),1))),
Image=((_Sm[7]("fbfsftfe",(0xef),5))),
ImageSize=((40+0x270)-0x270),
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc3ed) end

_IJCH=_bBbm:Section({Title=((_Sm[7]("tqtGDsts",(0x1),6)) .. (_Sm[7]("RctXtAqA",(0x1),6)) .. (_Sm[7]("ecqsqYtW",(0x1),6)) .. (_Sm[7]("qVqsqGst",(0x1),6))),Opened=(((1+1)==0x1))})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xf448) end

_IJCH:Paragraph({
Title=((_Sm[7]("zXAcfYcYfRbVbYzY",(0xfe),2)) .. (_Sm[7]("XqzszfcecDcYWszt",(0xfe),2))),
Desc=((_Sm[7]("VWbDXVDqcezeAAztXzfWeztVqzDWecqDsRsXsGqAqtWcqcscYVfVzWbVWDDztWqsfcAqsfAeARVRbsztDsbczAADXfzRfWYVGqXsssDcVs",(0x6b),2)) .. (_Sm[7]("YRWVGAqAGfGcYAeAszzVzzbAGDRsXYYsRGcqeDsAWtDfXeAfzXbYXebqczXqAzVYqsAefcsRAYXDtAbzXGDcXfWeAYGtzffcYDRqXAYqYb",(0x6b),2))),
Image=((_Sm[7]("WDsbGRWs",(0x5b),3))),
ImageSize=(0x25*0x1+0x3),
})
if(((1684*331+3)%16)>=0x10)then end

cDBU8=_bBbm:Section({Title=((_Sm[7]("GWYbYVYq",(0x36),5)) .. (_Sm[7]("ceGtYRzf",(0x36),5)) .. (_Sm[7]("WAcWztcf",(0x36),5)) .. (_Sm[7]("cYcGztce",(0x36),5))),Opened=(((1+1)==0x1))})
cDBU8:Paragraph({
Title=((_Sm[7]("AcfRAtAA",(0xcb),1)) .. (_Sm[7]("eftVAbse",(0xcb),1)) .. (_Sm[7]("fqscsVVe",(0xcb),1)) .. (_Sm[7]("eXszsVVf",(0xcb),1))),
Desc=((_Sm[7]("tDYfzAsAVDeDtbAzqbzXYscXRcfVfYtXzAczDGXfcRfVGtYVbARtRGXcsYAfVY",(0x5f),2)) .. (_Sm[7]("VcYXVGseRRsGVsqeARDXsbcfReWfeXfXcsDXzeXDAYGXYqfRWRczXXWXetzGYe",(0x5f),2)) .. (_Sm[7]("GYqRszRDDsAAeXtVAcqRceYXWeesXfcetYXRWDAVXAWXfWWfcDXsseDXVefseV",(0x5f),2)) .. (_Sm[7]("scYbVcDbRctsDbqVDYfWsbbffRVWXWzfDsXezzADWzcYfcYbYAXeReRRzsqeqX",(0x5f),2)) .. (_Sm[7]("sRtReWfDfVqYbtDcVfbbfctcbGcfDGqGXRcRfWYDYVbYseDXVefsYG",(0x5f),2))),
Image=((_Sm[7]("fXzDeqzG",(0x34),3))),
ImageSize=(0x11*0x2+0x6),
})
VbR=_bBbm:Section({Title=((_Sm[7]("YtYbRVqV",(0x99),2)) .. (_Sm[7]("szYWRRVR",(0x99),2)) .. (_Sm[7]("qzsVsfeX",(0x99),2)) .. (_Sm[7]("qtsVsbVq",(0x99),2))),Opened=(((1+1)==0x1))})
VbR:Paragraph({
Title=((_Sm[7]("cAXsXGXfWYcs",(0x81),5)) .. (_Sm[7]("XRGfzsWeWeGc",(0x81),5)) .. (_Sm[7]("GtWfGzWf",(0x81),5))),
Desc=((_Sm[7]("eAcfWRsszsfXcs",(0xa0),6)) .. (_Sm[7]("cGeRGcGDszYRYq",(0xa0),6)) .. (_Sm[7]("zGcqqWYqYzVVRz",(0xa0),6))),
Image=((_Sm[7]("fRbRXDXc",(0xc2),6))),
ImageSize=(0x1a*0x1+0xe),
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x16eb) end

ynl=_bBbm:Section({Title=((_Sm[7]("VDzbfRGe",(0xeb),3)) .. (_Sm[7]("DqAbcWqA",(0xeb),3)) .. (_Sm[7]("DeGWVzfq",(0xeb),3)) .. (_Sm[7]("eeGWszRA",(0xeb),3))),Opened=((not(0x0==0x0)))})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x916c) end

ynl:Paragraph({
Title=((_Sm[7]("zDXqXsXzYDcq",(0xed),4)) .. (_Sm[7]("bWGAzDWRGfGz",(0xed),4)) .. (_Sm[7]("WVWAWGWc",(0xed),4))),
Desc=((_Sm[7]("GVzYGRXcWeYqXVRRYAbDYYRGbsRGRscYGDRtccYYRVzG",(0x3a),5)) .. (_Sm[7]("VDeVAtYfGVXqWXYcXARDWDbqRbYbczYVGbcsGeRAzXRX",(0x3a),5)) .. (_Sm[7]("efAeeRGYDWssDGsYXtGfGebeYGWbcXGsYqcVWfWf",(0x3a),5))),
Image=((_Sm[7]("sAVAVWts",(0x1b),6))),
ImageSize=(0xf*0x2+0xa),
})
if(((1053*2864+6)%18)>=0x12)then end

_eEvxV=_bBbm:Section({Title=((_Sm[7]("cGcsVcfs",(0x49),3)) .. (_Sm[7]("GXfsRbct",(0x49),3)) .. (_Sm[7]("GbWAfYGV",(0x49),3)) .. (_Sm[7]("XbWAAYDt",(0x49),3))),Opened=((0x0==0x1))})
_eEvxV:Paragraph({
Title=((_Sm[7]("sYfWfXtXXbztzXXX",(0xaa),6)) .. (_Sm[7]("tstDDeDfAsAXfDzV",(0xaa),6))),
Desc=((_Sm[7]("zcYecVVeXefRVWAWfqtYXRXDDXceXYAbctWVteezVRqsbRYWGGXYGXefzXYGqecXRfszXeDzbRAsYeezseYYVtDeRWtcDReWAWDzqcAWAsszbD",(0x2),4)) .. (_Sm[7]("fWssXefcVVbcfWttztXVDebebDDYcDzVAGcXWbtDeRttqfXtYqRVzsYGeccVYeeqcGscsRGeVeseGWtAqqcVfGcsbDesAstXeRAftDsefYbz",(0x2),4))),
Image=((_Sm[7]("qqRVcDff",(0xee),3))),
ImageSize=(0x12*0x2+0x4),
})
_TcVu=_bBbm:Section({Title=((_Sm[7]("tttbDVfV",(0x39),2)) .. (_Sm[7]("bztWDRXR",(0x39),2)) .. (_Sm[7]("fzbVbfAX",(0x39),2)) .. (_Sm[7]("ffbVbbXq",(0x39),2))),Opened=(((1+1)==0x1))})
_TcVu:Paragraph({
Title=((_Sm[7]("qXGcYYsYYRRVRYqY",(0x8e),2)) .. (_Sm[7]("eAqsqfsesDsYVsqt",(0x8e),2))),
Desc=((_Sm[7]("YVWtWGeqWscDqXXzfqzz",(0xa8),6)) .. (_Sm[7]("XtXVRDcqGYeRXGcsYYYb",(0xa8),6)) .. (_Sm[7]("cszsRDXWzYqVXqAbzqAR",(0xa8),6)) .. (_Sm[7]("ccWARbzXWRqeXqAbzqAR",(0xa8),6)) .. (_Sm[7]("fRbfRXcXGYeRXqAbzqAR",(0xa8),6))),
Image=((_Sm[7]("AAfAfWbs",(0xdb),6))),
ImageSize=(0xc*0x2+0x10),
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x2d04) end

_hHtTt=_bBbm:Section({Title=((_Sm[7]("zRXcXWztYRcc",(0xf7),4)) .. (_Sm[7]("XAYezRGXYqYt",(0xf7),4)) .. (_Sm[7]("WGGeGfGb",(0xf7),4))),Opened=(((1+1)==0x1))})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x1f35) end

_hHtTt:Paragraph({
Title=((_Sm[7]("AstYtRDfzsAYAfcq",(0xaa),4)) .. (_Sm[7]("DbbsbzbGXtXfXYXR",(0xaa),4))),
Desc=((_Sm[7]("GGzbGGXzRtGYXqGRGbbtGDRXbcRWWscqYcRDfeqAAqqzzqWcXYGVbDbbGfcAbteXfGebfGRcbAXzRqXczRYYXqzGYGtsAeWbGbGVqbDcAReYtRfXVfDctfVGADDYsttXtVRqYYXGbsDVeWqctXVcsctsqXqefXqWsYzecYzGcVcYAqsDYstRDADDsAqGeGeGeVtVqVsXsbVsVzVAVzsVfGAcAsGzbVctGYcVcDWXXAbfWqbtXXsGVAVDRfcVcAYWzDzGYttqDzqsDqfAGXWDWbeVfWDYVDDXtXVfAWAGsRAstVRXXeXcDYeqeXtzstqXXqtAetVtzVcXctfbeYscAeeGVcXzGVWsXVGGYGDWDztXttbtGXYscGGsYzzcRtGRzqGAWWGDcGXGGVzDXRWRXecYWtbq",(0xbb),5)) .. (_Sm[7]("qqcscqDVDzXqReYYbbRtRcbsRbGccXYfRbctRWGWfcfDAzAqGccYbVGVXWcXWXcDXAqsqVVVVzRecVXWYbzRbDYGbbtYqXAsDcWsWtWVWzeRAVtcVXDRAYVsDVfqsXAffDRsRDXVXzDqefsttceDVDtVezVYfzqseXfAeXsDcccqzzzqXcWWWWXVRWYVbXWGWqbDYbWDAcAefzfqzbWeRczeWDbtGzXqXfGDcccsWRcYbWqesAVDVbRecfcXYDbWzWYzbefYqGAVAcWeGfWDWbestsAcVXttDXVcDetbssAbtDstsDqXbzbDXWbRtbqVeftAVqsefVqfecfbeYqXczctzWDRXzYcYVXAYsWqbYGYYRbtRzWfAzAffWARzcRtYWztWzXsebetqzqqDYttWGbqbDAR",(0xbb),5)) .. (_Sm[7]("YXcqctDVDzXqGcRYbzGVYbbVWRRzcXWXWfcAGXWefbfsAzAqGbzfcbGebYXDWzzqcYWAcWzfsbsqVzVqYfXVczYecWDYWYWYGbGVqbAfDcesfRtWVctfAbVeAcfWscfVfXRqRbXVXzDsVfettcqcqetseXeqfzqVqAfAeWVfcbcYzzzqXfRWYXXeWzYYbcYcGRbAYfYAcRWYRWAsfYADAbzsWVXtGczXcDGcXYbeWGXWzfqssRVDVbRebYzfYtcRbVYAcbfRqGAVAcqfDzDeeWDGAsVztGfqYDYqRYYGsGDWDDsAVDezDGqcetXWXRbfbAttVRssfYsGeqzsczzDzbAVqYGfXcGtRXtsteDWbRWVWGbAWzWtcGRbWzfWfXAfAAzAWGzzGWzXcDGfXzXXWYzcbeRA",(0xbb),5)) .. (_Sm[7]("qRszcVtcDtDfXqGtGzbGYqYbbfRcRccGYWRcAVfzAtAfzqGqXqGWXWbRGfXscXqzqYeGeefsfsfYfcssVfsDsbYsXAttqzfqAfWfWeWVWzeeADtzVXfDfDVeDGDYsXfXtssDAbqWDWVWscDtVfeVXWXtbWcRGYRDRXYcceWcRbRsYGRDtztXDADDXtWeYVbRWzWsbfGRYVcsGVYzADfzzGWRGXGAcccAeseeqYeGWWXAXXWXzVcGRRzYXGYAXbbXYVXAbAqbDYDeqetctAGRGWWcWsVzDXDzVqAffesbAYAesefcqAbRbGXcXstbqfsqteVGsqfcqseRfqeGVtcRcYzczsXfWtGcXsWcRebXGsWGbqGbYAcVYfWDctGXRDzWGcGtftezqtqfGVzzXWWYXbzq",(0xbb),5))),
Image=((_Sm[7]("GVGDGfYV",(0x35),4))),
ImageSize=(0x4d8-0x4b0),
})
if(((151*3531+1)%15)==0x0)then end

ae6=_bBbm:Section({Title=((_Sm[7]("zRYRcectcRGR",(0xcd),2)) .. (_Sm[7]("GbYqYDWfetWA",(0xcd),2)) .. (_Sm[7]("YAYRRtRG",(0xcd),2))),Opened=(((0x1-0x1)==0x2))})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x7999) end

ae6:Paragraph({
Title=((_Sm[7]("GtReRcYXzWGe",(0x32),5)) .. (_Sm[7]("RGcDWtcYzscX",(0x32),5)) .. (_Sm[7]("cAzDcWcY",(0x32),5))),
Desc=((_Sm[7]("zzbqczbbefeAAbqzDVbDReeDqAYGsA",(0x2c),6)) .. (_Sm[7]("esRftbsAqYAqezsWfcsbVbXDADtfce",(0x2c),6))),
Image=((_Sm[7]("YDeetRbz",(0x13),3))),
ImageSize=(0x6*0x2+0x1c),
})
qB2H=_bBbm:Section({Title=((_Sm[7]("YAWsWGWfcYWs",(0xa9),5)) .. (_Sm[7]("WRbfRsXecezc",(0xa9),5)) .. (_Sm[7]("btXfbzXq",(0xa9),5))),Opened=((0x0==0x1))})
qB2H:Paragraph({
Title=((_Sm[7]("bsztGGWq",(0x24),1)) .. (_Sm[7]("YYXbGqbf",(0x24),1)) .. (_Sm[7]("XbReXzXf",(0x24),1)) .. (_Sm[7]("YeRqXzXf",(0x24),1))),
Desc=((_Sm[7]("eDRGWzzqVssRcG",(0xcc),3)) .. (_Sm[7]("XVAXRcetWDDGYX",(0xcc),3)) .. (_Sm[7]("zqDXeqRfqeVXsz",(0xcc),3)) .. (_Sm[7]("qqfGDGsfAeYXqX",(0xcc),3)) .. (_Sm[7]("sRWbVqRebGAG",(0xcc),3))),
Image=((_Sm[7]("cWcYcbct",(0x91),5))),
ImageSize=(0x25*0x1+0x3),
})
oC7=_eux:Tab({
Title=((_Sm[7]("qYRXAfscDsbe",(0x5b),6))),
Icon=((_Sm[7]("eqeqeRqR",(0x71),4))),
})
DtH3p=oC7:Section({Title=((_Sm[7]("WbRGXRYcGtcAqVYYWceVVbGR",(0x34),2))),Opened=(((0x1+0x0)==0x1))})
if(((3610*786+6)%29)==0xc)then end

DtH3p:Paragraph({
Title=((_Sm[7]("cbcAWWfWYzYYDRqWtAfADqsWXs",(0x4a),6))),
Desc=((_Sm[7]("fDfestVcscsWsDVAVG",(0xec),5)) .. (_Sm[7]("qDqqsfsWsbVDVssRsW",(0xec),5)) .. (_Sm[7]("WVXRczsqVbstsVVRVD",(0xec),5)) .. (_Sm[7]("qqqqsAsbscsG",(0xec),5))),
Image=((_Sm[7]("RfeWqXec",(0xbd),5))),
ImageSize=(0xa*0x2+0x14),
})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xf09a) end

DtH3p:Paragraph({
Title=((_Sm[7]("tfsseRfWqRqYfAqzVWAYqVVD",(0x2d),5))),
Desc=os.date(((_Sm[7]("cGbfXbYqzscVYbcG",(0x5f),6)))),
Image=((_Sm[7]("ebsestsqVqVqtVtb",(0x4d),2))),
ImageSize=((30+0x132)-0x132),
})
DtH3p:Button({
Title=((_Sm[7]("zRYVWXztcAbGGRbcXAWzzVXY",(0x59),5))),
Desc=((_Sm[7]("cDYXWfzsWWRf",(0x56),5)) .. (_Sm[7]("cDWDRzzsWGYc",(0x56),5)) .. (_Sm[7]("cbRXRYzqGXRY",(0x56),5))),
Callback=function()
setclipboard(((_Sm[7]("zAcctGtXDAAAfqeRqWqz",(0x5b),1))))
_t9NZp:Notify({
Title=((_Sm[7]("ceYDbRYYGYztGYYecX",(0x5a),2))),
Content=((_Sm[7]("DYccqWAsqzGYcDRzXYtt",(0xc5),3)) .. (_Sm[7]("XqYtzRYssDcbsVfAsX",(0xc5),3))),
Icon=((_Sm[7]("GAYAYYeq",(0x94),2))),
Duration=((3+0xee)-0xee),
})
end,
})
if(((3645*3235+5)%58)>=0x3a)then end

DtH3p:Button({
Title=((_Sm[7]("YWDbAsef",(0xe9),1)) .. (_Sm[7]("bqtzecDR",(0xe9),1)) .. (_Sm[7]("XDqtARAf",(0xe9),1)) .. (_Sm[7]("DbzGezAG",(0xe9),1)) .. (_Sm[7]("cY",(0xe9),1))),
Desc=((_Sm[7]("WRqDVqGYteqfYGtRsW",(0xb0),4)) .. (_Sm[7]("WRVeqtGcqtqXYWVzqG",(0xb0),4))),
Callback=function()
setclipboard(((_Sm[7]("RXRbRReseRqtqzqAqGsX",(0x28),4))))
_t9NZp:Notify({
Title=((_Sm[7]("cbqfVDYRtXXqceqWAG",(0xcc),3))),
Content=((_Sm[7]("cqYtzcRGfXVesecV",(0x2),3)) .. (_Sm[7]("XWAsWeDWVWefbeeD",(0x2),3)) .. (_Sm[7]("RsbeAARtYzYbAY",(0x2),3))),
Icon=((_Sm[7]("eWqWstVf",(0x5e),2))),
Duration=(0x24-0x21),
})
end,
})
DtH3p:Keybind({
Title=((_Sm[7]("GczGbVGc",(0x60),5)) .. (_Sm[7]("cbzbGVbR",(0x60),5)) .. (_Sm[7]("cWGWcVbe",(0x60),5)) .. (_Sm[7]("GcXVzqGA",(0x60),5)) .. (_Sm[7]("cVXz",(0x60),5))),
Desc=((_Sm[7]("ssqeqfqcqtVzszsYVAsG",(0x70),4))),
Value=((_Sm[7]("cWGqGDGGRXGRRsRzRRqG",(0x89),2))),
Callback=function(a2UrR)
_eux:Toggle()
end,
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xcb17) end

EN9j2=_eux:Tab({
Title=((_Sm[7]("tGcczADYcAzfARWRcYfczcce",(0x32),4))),
Icon=((_Sm[7]("zWVYfsfD",(0xdd),3))),
})
if(((3953*234+6)%90)==0x53)then end

EN9j2:Button({
Title=((_Sm[7]("WYXtcqYWtzDfXqcD",(0xc7),1)) .. (_Sm[7]("tsfbVqDGXseVDGtz",(0xc7),1)) .. (_Sm[7]("WWbzcXYetGAA",(0xc7),1))),
Desc=((_Sm[7]("fVtRDGXeDffqzbDzADWVzsffGYccbGRc",(0xe3),6)) .. (_Sm[7]("tbfWsXAeXDVzbqcqbzfRGezYzAYXXsct",(0xe3),6)) .. (_Sm[7]("tfqGbttsDDXRfVDtczAXbVGfcAbDRVzD",(0xe3),6)) .. (_Sm[7]("tcteXqARAfzzDVfDWtAcbzYezfzbRz",(0xe3),6))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("XRXYzXzecebWbAcVRGYVestAVWsfVDDWDsfbfbfVXAXtczzVGqWAWeRARRDeqsecVzADAtDDDzfzfY",(0xfb),1)) .. (_Sm[7]("WAGcYWRRzXGRWbRVzeReqeeYsbAqsXDqtAfYfYsRXYbfcezsXeRYWeRqYGDctVDteYsReRqYtRAVAb",(0xfb),1)))))()
_t9NZp:Notify({
Title=((_Sm[7]("DtXbfXzqRftGVYGVfqYzqRsD",(0xb4),3))),
Content=((_Sm[7]("zfXqeXWRWAVebtXRqWYGettDGbXGeGeVRs",(0x83),3)) .. (_Sm[7]("bbWtGzbcYeqsseVzDWAXfVDAqYDcRGcfft",(0x83),3)) .. (_Sm[7]("YDcqXzfYqADqqfXRWGYRRtccYDRqqeARsz",(0x83),3)) .. (_Sm[7]("XDbcccRVzVeetbsYcXcqGDRYezGYzfVt",(0x83),3))),
Icon=((_Sm[7]("RYeRqXesVbsYDetzeRftAtXYXWXD",(0x68),1))),
Duration=(0x1db-0x1d8),
})
end,
})
Xk5=_eux:Tab({
Title=((_Sm[7]("fDeqsDAWsbVD",(0xb5),5))),
Icon=((_Sm[7]("RsYYeDqe",(0x5c),6))),
})
ppMi=game:GetService(((_Sm[7]("WztWbRGezVYDXt",(0x6e),3))))
_Xlk=game:GetService(((_Sm[7]("bDAffVXVbAfYfRXqXWXR",(0xd3),4))))
SK2G=ppMi.LocalPlayer
_M84=(0x220-0x21e)
if(((903*3537+6)%85)==0x40)then end

Gik=nil
_eWuBn=nil
if(((648*871+6)%14)==0x0)then end

_PPtsz=nil
if(((2385*3884+2)%93)==0x46)then end

lfhmy=(0x115-0x115)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x80bf) end

Xk5:Toggle({
Title=((_Sm[7]("zXscRVcsYYtzsczAcDRVtYVW",(0x8d),3))),
Desc="",
Value=((2<1)),
Callback=function(vqpF)
if vqpF then
local NLrT=SK2G.Character
if not NLrT then return end
local _JGRt=NLrT:FindFirstChild(((_Sm[7]("RqYWYcqR",(0x91),2)) .. (_Sm[7]("YYReRqRX",(0x91),2)) .. (_Sm[7]("GYYzRqqD",(0x91),2)) .. (_Sm[7]("GYYfRRqf",(0x91),2))))
local _pkA8G=NLrT:FindFirstChild(((_Sm[7]("cRXfztcDzGcqcWWA",(0x3),4))))
if not _JGRt or not _pkA8G then return end
_pkA8G.AutoRotate=((2<1))
_eWuBn=_pkA8G
_PPtsz=_JGRt
lfhmy=(0x0-0x0)
if Gik then
Gik:Disconnect()
Gik=nil
end
Gik=_Xlk.Heartbeat:Connect(function(Nnu)
if not _PPtsz or not _PPtsz.Parent then
Gik:Disconnect()
Gik=nil
return
end
lfhmy=(_Sm[9])({11,1,11,2,11,3,19,8},{},lfhmy,_M84,Nnu)
_PPtsz.CFrame=CFrame.new(_PPtsz.Position)*CFrame.Angles((0x95-0x95),lfhmy,(0x0-0x0))
end)
else
if Gik then
Gik:Disconnect()
Gik=nil
end
if _eWuBn then
_eWuBn.AutoRotate=(((2-1)==0x1))
_eWuBn=nil
end
_PPtsz=nil
end
end
})
Xk5:Slider({
Title=((_Sm[7]("fcAYtzXfcGDcXRXDfqGDGebb",(0x8a),2))),
Desc="",
Value={
Min=(0x0-0x0),
Max=(0x2*0x2+0x60),
Default=(0x50-0x4e),
Step=(0.1+0x0),
},
Callback=function(r46M)
_M84=r46M
end
})
jlqij={}
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xe67f) end

h8tIc=nil
U2qc=((2<1))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x69a9) end

Xk5:Toggle({
Title=((_Sm[7]("fqWtzYbsWfYqXtWVRezsesYX",(0x56),4))),
Desc="",
Value=((0x0==0x1)),
Callback=function(jswz)
if jswz then
if U2qc then return end
U2qc=(((0x1+0x0)==0x1))
for _yORYd,_doEny in ipairs(workspace:GetDescendants())do
if _doEny:IsA(((_Sm[7]("WWzRcfcVWfWbGqWcWcRXGWYtYcYGYY",(0x18),4))))and not jlqij[_doEny]then
jlqij[_doEny]=_doEny.HoldDuration
_doEny.HoldDuration=((0+0x9e)-0x9e)
end
end
h8tIc=workspace.DescendantAdded:Connect(function(JST)
if U2qc and JST:IsA(((_Sm[7]("AtAXARfzbAAGXRzVzqzYcVWcWcGfcY",(0x89),6))))and not jlqij[JST]then
jlqij[JST]=JST.HoldDuration
JST.HoldDuration=(0x17a-0x17a)
end
end)
else
if not U2qc then return end
U2qc=((0x0==0x1))
for NVfc,WWe in pairs(jlqij)do
if NVfc and NVfc.Parent then
NVfc.HoldDuration=WWe
end
end
for cNSlh in pairs(jlqij)do
jlqij[cNSlh]=nil
end
if h8tIc then
h8tIc:Disconnect()
h8tIc=nil
end
end
end
})
if(((3159*561+3)%28)==0x11)then end

Xk5:Button({
Title=((_Sm[7]("fGXcYczzcbefbWbXDXzbctcXzX",(0x9a),6))),
Desc="",
Icon=((_Sm[7]("GXGGYWRAcWRGqtqRsssX",(0x3b),6)) .. (_Sm[7]("GRYeYRRcRcWYqWqbVe",(0x3b),6))),
Callback=function()
local _Ifqz=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((_Sm[7]("XWzGzzzz",(0x5),4))))
if _Ifqz then _Ifqz:Destroy()end
local UtzO=Instance.new(((_Sm[7]("bffWfsbtbXbDcqbbXX",(0xd6),4))))
local pai=(0x226-0x225)
local ldZQ=((not(0x0==0x0)))
local d1t=((0x0==0x1))
local _EMmO=Instance.new(((_Sm[7]("GeRcqGesef",(0x5c),1))))
local JZ4=Instance.new(((_Sm[7]("WbRWYYYfGsRbRYRVYcYR",(0x30),5))))
local _X2CS=Instance.new(((_Sm[7]("ztzYcWWDWRzDYeYGYVGc",(0x70),6))))
local _V3iW=Instance.new(((_Sm[7]("tstWDzAVAGtVfYbcbqfX",(0xd2),6))))
local _Rgmkb=Instance.new(((_Sm[7]("fAAzDWADXsbsbAbbbA",(0xc6),4))))
local HxUer=Instance.new(((_Sm[7]("eVVbReYfGYDAqWWVfcDV",(0xe9),3))))
local Xuefi=Instance.new(((_Sm[7]("XqGGGVYzGGYDqDeRVq",(0x2d),1))))
local _sZGX=Instance.new(((_Sm[7]("bWXAztzGcfbGWbGDWcWV",(0x88),6))))
local _iSJ=Instance.new(((_Sm[7]("stsYVWtDtRsDAeAGAVDc",(0xf0),6))))
local wjlQ=Instance.new(((_Sm[7]("RbYWGYYfqYReRARceDec",(0x48),4))))
local _aM414=Instance.new(((_Sm[7]("YbGWWYGfeYYeYAYcRDRc",(0x38),4))))
UtzO.Name=((_Sm[7]("XqtRsGtc",(0x62),3)))
UtzO.Parent=game.Players.LocalPlayer:WaitForChild(((_Sm[7]("VVVzsbtDtzDeDsfGXs",(0x8f),1))))
UtzO.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
UtzO.ResetOnSpawn=((not(0x0==0x0)))
_EMmO.Parent=UtzO
_EMmO.BackgroundColor3=Color3.fromRGB((0x346-0x2a3),(0x1f*0x8+0x7),(0x1e*0x2+0x4d))
_EMmO.BorderColor3=Color3.fromRGB(((103+0x7d)-0x7d),((221+0x2f0)-0x2f0),(0x52*0x2+0x31))
_EMmO.Position=UDim2.new((0.100320168+0x0),(0x1c4-0x1c4),(0.379746825*1.0),(0x82-0x82))
_EMmO.Size=UDim2.new((0x1d6-0x1d6),(0x1b76-0x1ab8),(0xad-0xad),(0x9*0x6+0x3))
JZ4.Name=((_Sm[7]("DbRb",(0x50),3)))
JZ4.Parent=_EMmO
JZ4.BackgroundColor3=Color3.fromRGB((0x58e-0x53f),(0x7*0x24+0x3),((152+0x126)-0x126))
JZ4.Size=UDim2.new((0x0-0x0),(0xc8-0x9c),(0x129-0x129),(0x7*0x4+0x0))
JZ4.Font=Enum.Font.SourceSans
JZ4.Text=((_Sm[7]("tzfczY",(0x2a),4)))
JZ4.TextColor3=Color3.fromRGB((0x1ab-0x1ab),((0+0x104)-0x104),(0x17a-0x17a))
JZ4.TextSize=(14.0*1.0)
_X2CS.Name=((_Sm[7]("RXRVReRY",(0x59),4)))
_X2CS.Parent=_EMmO
_X2CS.BackgroundColor3=Color3.fromRGB(((215+0x128)-0x128),(0x36e-0x26f),(0x3e2-0x369))
_X2CS.Position=UDim2.new((0x196-0x196),(0x0-0x0),(0.491228074+0x0),(0x43-0x43))
_X2CS.Size=UDim2.new((0x0-0x0),(0x129-0xfd),(0x0-0x0),(0x4*0x2+0x14))
_X2CS.Font=Enum.Font.SourceSans
_X2CS.Text=((_Sm[7]("sfeYss",(0x2f),1)))
_X2CS.TextColor3=Color3.fromRGB((0x85-0x85),((0+0x126)-0x126),((0+0x346)-0x346))
_X2CS.TextSize=(14.0*1.0)
_V3iW.Name=((_Sm[7]("eXVfsVDX",(0x8c),1)))
_V3iW.Parent=_EMmO
_V3iW.BackgroundColor3=Color3.fromRGB((0x18*0xa+0xf),((249+0x7)-0x7),(0x14*0x2+0x22))
_V3iW.Position=UDim2.new((0.702823281*1.0),(0x27f-0x27f),(0.491228074*1.0),(0x1d3-0x1d3))
_V3iW.Size=UDim2.new((0x0-0x0),(0x10*0x3+0x8),(0xa8-0xa8),(0x275-0x259))
_V3iW.Font=Enum.Font.SourceSans
_V3iW.Text=((_Sm[7]("qYtXtVVbAsVz",(0xfb),1)))
_V3iW.TextColor3=Color3.fromRGB((0x2db-0x2db),(0x0-0x0),(0x0-0x0))
_V3iW.TextSize=(14.0+0x0)
_Rgmkb.Parent=_EMmO
_Rgmkb.BackgroundColor3=Color3.fromRGB((0x2d7-0x1e5),(0x23*0x1+0x19),(0x189-0x8a))
_Rgmkb.Position=UDim2.new((0.469327301*1.0),((0+0x25d)-0x25d),(0xbd-0xbd),(0x76-0x76))
_Rgmkb.Size=UDim2.new((0x63-0x63),(0x1c4-0x160),((0+0x206)-0x206),(0xe0-0xc4))
_Rgmkb.Font=Enum.Font.SourceSans
_Rgmkb.Text=((_Sm[7]("AqtGtYDAzqAGAAYfVsVWRftVDG",(0xa9),4)))
_Rgmkb.TextColor3=Color3.fromRGB((0x3-0x3),((0+0x174)-0x174),(0x1b1-0x1b1))
_Rgmkb.TextScaled=((1<2))
_Rgmkb.TextSize=(14.0*1.0)
_Rgmkb.TextWrapped=((not(0x1==0x0)))
HxUer.Name=((_Sm[7]("cWfReVAD",(0x9d),3)))
HxUer.Parent=_EMmO
HxUer.BackgroundColor3=Color3.fromRGB((0x2*0x42+0x1),(0x2f*0x2+0x33),(0xf*0x11+0x0))
HxUer.Position=UDim2.new((0.231578946*1.0),(0x0-0x0),(0xa7-0xa7),(0x1c5-0x1c5))
HxUer.Size=UDim2.new((0x356-0x356),(0x10*0x2+0xd),((0+0x1b0)-0x1b0),(0xb*0x2+0x6))
HxUer.Font=Enum.Font.SourceSans
HxUer.Text=((_Sm[7]("cR",(0x5e),1)))
HxUer.TextColor3=Color3.fromRGB((0x1de-0x1de),(0x13b-0x13b),(0x32-0x32))
HxUer.TextScaled=((1<2))
HxUer.TextSize=(14.0*1.0)
HxUer.TextWrapped=((not(0x1==0x0)))
Xuefi.Name=((_Sm[7]("VffqbcXtfY",(0xb6),3)))
Xuefi.Parent=_EMmO
Xuefi.BackgroundColor3=Color3.fromRGB(((255+0x174)-0x174),(0x164-0x10f),(0x143-0x143))
Xuefi.Position=UDim2.new((0.468421042+0x0),(0xc1-0xc1),(0.491228074+0x0),(0x2a6-0x2a6))
Xuefi.Size=UDim2.new((0x92-0x92),(0xf*0x2+0xe),(0x2ef-0x2ef),((28+0x2b3)-0x2b3))
Xuefi.Font=Enum.Font.SourceSans
Xuefi.Text=((_Sm[7]("Wb",(0xff),2)))
Xuefi.TextColor3=Color3.fromRGB((0x25e-0x25e),(0x33-0x33),(0x5a-0x5a))
Xuefi.TextScaled=((1<2))
Xuefi.TextSize=(14.0+0x0)
Xuefi.TextWrapped=(((2-1)==0x1))
_sZGX.Name=((_Sm[7]("XsXcbccG",(0xf3),1)))
_sZGX.Parent=_EMmO
_sZGX.BackgroundColor3=Color3.fromRGB((0x24*0x3+0xf),(0x22*0x2+0xbb),(0x2*0x7b+0x1))
_sZGX.Position=UDim2.new((0.231578946*1.0),(0x158-0x158),(0.491228074*1.0),(0x100-0x100))
_sZGX.Size=UDim2.new((0x0-0x0),(0x6db-0x6ae),(0x0-0x0),(0xc*0x2+0x5))
_sZGX.Font=Enum.Font.SourceSans
_sZGX.Text=((_Sm[7]("Xf",(0x8d),6)))
_sZGX.TextColor3=Color3.fromRGB((0x244-0x244),(0x0-0x0),(0x0-0x0))
_sZGX.TextScaled=((0x0==0x0))
_sZGX.TextSize=(14.0*1.0)
_sZGX.TextWrapped=(((0x1+0x0)==0x1))
_iSJ.Name=((_Sm[7]("tDsqsVstVf",(0x84),4)))
_iSJ.Parent=_EMmO
_iSJ.BackgroundColor3=Color3.fromRGB((0x58*0x2+0x31),(0xa*0x2+0x5),((0+0x13b)-0x13b))
_iSJ.Font=Enum.Font.SourceSans
_iSJ.Size=UDim2.new((0x31d-0x31d),(0x58-0x2b),(0x243-0x243),((28+0x267)-0x267))
_iSJ.Text=((_Sm[7]("YeRGcsYRstWc",(0x48),2)))
_iSJ.TextSize=(0x6b-0x4d)
_iSJ.Position=UDim2.new((0x69-0x69),((0+0x289)-0x289),-(0x7-0x6),(0x359-0x33e))
wjlQ.Name=((_Sm[7]("XXbczVzAcqcVcRWs",(0xc9),2)))
wjlQ.Parent=_EMmO
wjlQ.BackgroundColor3=Color3.fromRGB((0x3c3-0x303),(0x22*0x4+0xe),(0xac8-0x9e2))
wjlQ.Font=Enum.Font.SourceSans
wjlQ.Size=UDim2.new((0x0-0x0),((45+0xe)-0xe),((0+0x8a)-0x8a),(0x6*0x4+0x4))
wjlQ.Text=((_Sm[7]("ccftDXzbWszc",(0xca),3)))
wjlQ.TextSize=(0x1ee-0x1c6)
wjlQ.Position=UDim2.new(((0+0x50)-0x50),(0x370-0x344),-(0x1d-0x1c),(0x187-0x16c))
_aM414.Name=((_Sm[7]("WRecsXsqsYVVtqtDDs",(0x12),6)))
_aM414.Parent=_EMmO
_aM414.BackgroundColor3=Color3.fromRGB(((192+0x82)-0x82),(0x15ae-0x1518),(0x20*0x7+0x6))
_aM414.Font=Enum.Font.SourceSans
_aM414.Size=UDim2.new((0x201-0x201),(0x136-0x109),((0+0x256)-0x256),(0x3f0-0x3d4))
_aM414.Text=((_Sm[7]("te",(0xe2),6)))
_aM414.TextSize=(0x22*0x1+0x6)
_aM414.Position=UDim2.new((0x2f7-0x2f7),(0x344-0x318),-(0x27-0x26),(0x4*0x2+0x31))
_aM414.Visible=(((0x1-0x1)==0x2))
pai=((1+0x51)-0x51)
local fCuX=game:GetService(((_Sm[7]("YeYbYteqRseARV",(0x54),6)))).LocalPlayer
local whQ=game.Players.LocalPlayer.Character
local n5u=whQ and whQ:FindFirstChildWhichIsA(((_Sm[7]("sRVGtWDtDeADfADs",(0xed),6))))
ldZQ=(((0x1-0x1)==0x2))
game:GetService(((_Sm[7]("fGDRtXDfDAfzAYDYAVfz",(0xe7),5)))):SetCore(((_Sm[7]("AsDDDqAe",(0xb1),4)) .. (_Sm[7]("AftctcDc",(0xb1),4)) .. (_Sm[7]("tRDqDWAV",(0xb1),4)) .. (_Sm[7]("tqDqDeDA",(0xb1),4))),{
Title=((_Sm[7]("YbRsYVqcDeVzVVzeXRcqWzctbt",(0x4e),1))),
Text=((_Sm[7]("etfVfYVqAXDGVtfefDseDeAXRsGYGqGVXsRA",(0xd),5)) .. (_Sm[7]("bfVAfRtfVYfsDWYGssffAAsXeYqXtbszscse",(0xd),5))),
Icon=((_Sm[7]("cWGYzAsGXtqYRfcGqqbAVYetGWVVYcWq",(0x19),3)) .. (_Sm[7]("tWeccsWXGeRRDAWGfqWAecWDWGbVRzRs",(0x19),3)) .. (_Sm[7]("bcRszXeeAzAfqGAttVczRDRXRfGYRD",(0x19),3))),
Duration=(0xc8-0xc3)
})
_EMmO.Active=((1<2))
_EMmO.Draggable=((1<2))
_V3iW.MouseButton1Down:connect(function()
if ldZQ==(((2-1)==0x1))then
ldZQ=(((1+1)==0x1))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x0)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((2-1)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x1==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x1==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x0)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((not(0x1==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((1<2)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((0x0==0x0)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((0x1+0x0)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1+0x0)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((1<2)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x0)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((2-1)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((2-1)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((0x0==0x0)))
fCuX.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
ldZQ=((not(0x1==0x0)))
for us4=(0x1f5-0x1f4),pai do
spawn(function()
local lxA=game:GetService(((_Sm[7]("YGRARfRqRWqesXqDqDVR",(0x67),2)))).Heartbeat
d1t=((not(0x1==0x0)))
local _eQnX=game.Players.LocalPlayer.Character
local PZw=_eQnX and _eQnX:FindFirstChildWhichIsA(((_Sm[7]("tDDVAsAzAAfcbWAb",(0xd7),6))))
while d1t and lxA:Wait()and _eQnX and PZw and PZw.Parent do
if PZw.MoveDirection.Magnitude>(0x269-0x269)then
_eQnX:TranslateBy(PZw.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((1<2))
local _Vphs2=game.Players.LocalPlayer.Character
local _Xw35N=_Vphs2:FindFirstChildOfClass(((_Sm[7]("YXYqYzqceVeRVzss",(0x51),1))))or _Vphs2:FindFirstChildOfClass(((_Sm[7]("bzGeGbWX",(0x27),1)) .. (_Sm[7]("zzWzGbWc",(0x27),1)) .. (_Sm[7]("zDRGGYWz",(0x27),1)) .. (_Sm[7]("cRWWGYWb",(0x27),1)) .. (_Sm[7]("zfGcWV",(0x27),1))))
for xd12,NNJ in next,_Xw35N:GetPlayingAnimationTracks()do
NNJ:AdjustSpeed((0x1b2-0x1b2))
end
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((not(0x0==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1-0x1)==0x2)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((1+1)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x0==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((1+1)==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((not(0x0==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((not(0x0==0x0))))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((2<1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((2<1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((0x1-0x1)==0x2)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x1)))
fCuX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((0x0==0x1)))
fCuX.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((_Sm[7]("YWGDGfWzGDGRGX",(0xa0),5)))).LocalPlayer.Character:FindFirstChildOfClass(((_Sm[7]("bqGbsVczRDcWzARW",(0x87),3)))).RigType==Enum.HumanoidRigType.R6 then
local Is4D=game.Players.LocalPlayer
local _ap3G=Is4D.Character.Torso
local BQHje=((0x0==0x0))
local _gaFCz=((not(0x1==0x0)))
local d3F={f=(0x1fa-0x1fa),b=(0x9a-0x9a),l=(0x10d-0x10d),r=(0x31e-0x31e)}
local _f23={f=(0x1af-0x1af),b=(0x17d-0x17d),l=(0x0-0x0),r=(0x33f-0x33f)}
local NR70=((50+0x25a)-0x25a)
local RVz=(0x4-0x4)
local RJ6=Instance.new(((_Sm[7]("WbGtYtccRAYzRYGz",(0x5f),6))),_ap3G)
RJ6.P=(90000.0*1.0)
RJ6.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0*1.0))
RJ6.cframe=_ap3G.CFrame
local NxufF=Instance.new(((_Sm[7]("qssssYVYqsstDsDtDcDWtADA",(0xd6),5))),_ap3G)
NxufF.velocity=Vector3.new(((0+0x89)-0x89),(0.1*1.0),(0x2af-0x2af))
NxufF.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0*1.0))
if ldZQ==((not(0x1==0x0)))then
Is4D.Character.Humanoid.PlatformStand=(((2-1)==0x1))
end
while ldZQ==((1<2))or game:GetService(((_Sm[7]("AXfqbDfbXfXVcA",(0xf2),2)))).LocalPlayer.Character.Humanoid.Health==((0+0x1f0)-0x1f0)do
game:GetService(((_Sm[7]("YfYYRGqVqbqtecsRVRsD",(0x24),6)))).RenderStepped:Wait()
if d3F.l+d3F.r~=((0+0x4f)-0x4f)or d3F.f+d3F.b~=(0x2a6-0x2a6)then
RVz=(_Sm[9])({11,1,15,1,8,11,1,11,2,7,8},{(0.5+0x0)},RVz,NR70)
if RVz>NR70 then
RVz=NR70
end
elseif not(d3F.l+d3F.r~=(0x380-0x380)or d3F.f+d3F.b~=(0x88-0x88))and RVz~=(0x1c7-0x1c7)then
RVz=(_Sm[9])({11,1,15,1,3},{(0x121-0x120)},RVz)
if RVz<(0x0-0x0)then
RVz=(0x216-0x216)
end
end
if(d3F.l+d3F.r)~=(0x19-0x19)or(d3F.f+d3F.b)~=(0xb4-0xb4)then
NxufF.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(d3F.f+d3F.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(d3F.l+d3F.r,(d3F.f+d3F.b)*(0.2*1.0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*RVz
_f23={f=d3F.f,b=d3F.b,l=d3F.l,r=d3F.r}
elseif(d3F.l+d3F.r)==(0x0-0x0)and(d3F.f+d3F.b)==(0x0-0x0)and RVz~=(0x36a-0x36a)then
NxufF.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_f23.f+_f23.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_f23.l+_f23.r,(_f23.f+_f23.b)*(0.2+0x0),(0x355-0x355)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*RVz
else
NxufF.velocity=Vector3.new((0x7e-0x7e),(0x1c-0x1c),((0+0x248)-0x248))
end
RJ6.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((d3F.f+d3F.b)*(0x15*0x2+0x8)*RVz/NR70),(0x226-0x226),(0x24b-0x24b))
end
d3F={f=(0x4a-0x4a),b=(0x7b-0x7b),l=(0x22c-0x22c),r=(0x317-0x317)}
_f23={f=((0+0x123)-0x123),b=(0x1d2-0x1d2),l=(0x17b-0x17b),r=(0x204-0x204)}
RVz=((0+0x309)-0x309)
RJ6:Destroy()
NxufF:Destroy()
Is4D.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
d1t=(((0x1-0x1)==0x2))
else
local BGVz=game.Players.LocalPlayer
local _ZUX=BGVz.Character.UpperTorso
local xuA=((1<2))
local KUs3h=((1<2))
local _aRVI={f=(0x0-0x0),b=((0+0x230)-0x230),l=((0+0x32b)-0x32b),r=(0x2e1-0x2e1)}
local gsLAF={f=(0x1b8-0x1b8),b=(0x111-0x111),l=(0x1bf-0x1bf),r=(0x0-0x0)}
local Uit=(0x19*0x2+0x0)
local _c1oZT=(0x6c-0x6c)
local _PPhM9=Instance.new(((_Sm[7]("VXqqsqqqtbqcsfsR",(0x77),4))),_ZUX)
_PPhM9.P=(90000.0*1.0)
_PPhM9.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*1.0))
_PPhM9.cframe=_ZUX.CFrame
local _FiN=Instance.new(((_Sm[7]("XXzDcfWtcRWXGfYGGqYGYXqG",(0x99),2))),_ZUX)
_FiN.velocity=Vector3.new((0x0-0x0),(0.1*1.0),(0xbf-0xbf))
_FiN.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
if ldZQ==((not(0x1==0x0)))then
BGVz.Character.Humanoid.PlatformStand=(((2-1)==0x1))
end
while ldZQ==(((0x1+0x0)==0x1))or game:GetService(((_Sm[7]("tbGbsXAbAXVXfz",(0x80),3)))).LocalPlayer.Character.Humanoid.Health==((0+0x12b)-0x12b)do
wait()
if _aRVI.l+_aRVI.r~=(0x0-0x0)or _aRVI.f+_aRVI.b~=((0+0x243)-0x243)then
_c1oZT=(_Sm[9])({11,1,15,1,8,11,1,11,2,7,8},{(0.5*1.0)},_c1oZT,Uit)
if _c1oZT>Uit then
_c1oZT=Uit
end
elseif not(_aRVI.l+_aRVI.r~=(0x242-0x242)or _aRVI.f+_aRVI.b~=(0x2a0-0x2a0))and _c1oZT~=((0+0x2d0)-0x2d0)then
_c1oZT=(_Sm[9])({11,1,15,1,3},{(0x35e-0x35d)},_c1oZT)
if _c1oZT<(0x29b-0x29b)then
_c1oZT=((0+0x18)-0x18)
end
end
if(_aRVI.l+_aRVI.r)~=((0+0x2d5)-0x2d5)or(_aRVI.f+_aRVI.b)~=(0x0-0x0)then
_FiN.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_aRVI.f+_aRVI.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_aRVI.l+_aRVI.r,(_aRVI.f+_aRVI.b)*(0.2*1.0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_c1oZT
gsLAF={f=_aRVI.f,b=_aRVI.b,l=_aRVI.l,r=_aRVI.r}
elseif(_aRVI.l+_aRVI.r)==((0+0x19d)-0x19d)and(_aRVI.f+_aRVI.b)==(0xf7-0xf7)and _c1oZT~=(0x275-0x275)then
_FiN.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(gsLAF.f+gsLAF.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(gsLAF.l+gsLAF.r,(gsLAF.f+gsLAF.b)*(0.2*1.0),(0x258-0x258)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_c1oZT
else
_FiN.velocity=Vector3.new((0x60-0x60),(0x0-0x0),(0x36f-0x36f))
end
_PPhM9.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_aRVI.f+_aRVI.b)*(0x14e-0x11c)*_c1oZT/Uit),(0x232-0x232),(0x0-0x0))
end
_aRVI={f=(0x2eb-0x2eb),b=(0x0-0x0),l=(0x13b-0x13b),r=((0+0x372)-0x372)}
gsLAF={f=(0xe5-0xe5),b=(0x140-0x140),l=(0x0-0x0),r=(0x266-0x266)}
_c1oZT=(0x27b-0x27b)
_PPhM9:Destroy()
_FiN:Destroy()
BGVz.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
d1t=(((0x1-0x1)==0x2))
end
end)
local uYb
JZ4.MouseButton1Down:connect(function()
uYb=JZ4.MouseEnter:connect(function()
while uYb do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x1b4-0x1b4),(0x6-0x5),(0x1a-0x1a))
end
end)
end)
JZ4.MouseLeave:connect(function()
if uYb then
uYb:Disconnect()
uYb=nil
end
end)
local _aMs
_X2CS.MouseButton1Down:connect(function()
_aMs=_X2CS.MouseEnter:connect(function()
while _aMs do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x2a6-0x2a6),-(0x13-0x12),(0x0-0x0))
end
end)
end)
_X2CS.MouseLeave:connect(function()
if _aMs then
_aMs:Disconnect()
_aMs=nil
end
end)
game:GetService(((_Sm[7]("YGRDRqeYRRqVee",(0x47),6)))).LocalPlayer.CharacterAdded:Connect(function(j2OK)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
end)
HxUer.MouseButton1Down:connect(function()
pai=(_Sm[9])({11,1,15,1,8},{(0x33c-0x33b)},pai)
Xuefi.Text=pai
if ldZQ==((not(0x1==0x0)))then
d1t=(((1+1)==0x1))
for JSP=(0x1df-0x1de),pai do
spawn(function()
local ZK91=game:GetService(((_Sm[7]("sXbXAXDbDbYXWzGXsbXz",(0x40),3)))).Heartbeat
d1t=((1<2))
local GMn=game.Players.LocalPlayer.Character
local ytEo=GMn and GMn:FindFirstChildWhichIsA(((_Sm[7]("AYDAtGfWftfbfGfD",(0x6b),5))))
while d1t and ZK91:Wait()and GMn and ytEo and ytEo.Parent do
if ytEo.MoveDirection.Magnitude>((0+0x347)-0x347)then
GMn:TranslateBy(ytEo.MoveDirection)
end
end
end)
end
end
end)
_sZGX.MouseButton1Down:connect(function()
if pai==(0x25-0x24)then
Xuefi.Text=((_Sm[7]("GDVsVAVYtftVtY",(0xc),6)) .. (_Sm[7]("sbVqsWVWRXtftG",(0xc),6)) .. (_Sm[7]("YAGYVDVqtqDAec",(0xc),6)))
wait((0x17-0x16))
Xuefi.Text=pai
else
pai=(_Sm[9])({11,1,15,1,3},{(0x16a-0x169)},pai)
Xuefi.Text=pai
if ldZQ==((not(0x1==0x0)))then
d1t=((not(0x0==0x0)))
for _NwJB=(0x1e-0x1d),pai do
spawn(function()
local I6yQp=game:GetService(((_Sm[7]("YbGbWYWeYVecqzVAVqse",(0x38),1)))).Heartbeat
d1t=(((0x1+0x0)==0x1))
local _oHsq=game.Players.LocalPlayer.Character
local e0H4P=_oHsq and _oHsq:FindFirstChildWhichIsA(((_Sm[7]("fqbAqRstbGzsqzzs",(0xd9),3))))
while d1t and I6yQp:Wait()and _oHsq and e0H4P and e0H4P.Parent do
if e0H4P.MoveDirection.Magnitude>(0x0-0x0)then
_oHsq:TranslateBy(e0H4P.MoveDirection)
end
end
end)
end
end
end
end)
_iSJ.MouseButton1Click:Connect(function()
UtzO:Destroy()
end)
wjlQ.MouseButton1Click:Connect(function()
JZ4.Visible=(((0x1-0x1)==0x2))
_X2CS.Visible=((2<1))
_V3iW.Visible=((0x0==0x1))
HxUer.Visible=(((0x1-0x1)==0x2))
Xuefi.Visible=((not(0x0==0x0)))
_sZGX.Visible=(((1+1)==0x1))
wjlQ.Visible=((0x0==0x1))
_aM414.Visible=((1<2))
UtzO.Frame.BackgroundTransparency=(0x287-0x286)
_iSJ.Position=UDim2.new((0xd6-0xd6),(0x0-0x0),-(0x7f-0x7e),(0x11f-0xe6))
end)
_aM414.MouseButton1Click:Connect(function()
JZ4.Visible=((not(0x1==0x0)))
_X2CS.Visible=((1<2))
_V3iW.Visible=(((2-1)==0x1))
HxUer.Visible=((not(0x1==0x0)))
Xuefi.Visible=((0x0==0x0))
_sZGX.Visible=((0x0==0x0))
wjlQ.Visible=((1<2))
_aM414.Visible=(((0x1-0x1)==0x2))
UtzO.Frame.BackgroundTransparency=(0xc6-0xc6)
_iSJ.Position=UDim2.new(((0+0x42)-0x42),(0x36-0x36),-(0x25-0x24),(0x30f-0x2f4))
end)
end
})
if(((1859*740+4)%40)==0x1)then end

Kgjlz=(((1+1)==0x1))
if(((2473*2230+4)%82)==0x34)then end

sWzC=(0x1d0-0x1c0)
CKwnr=nil
_BG3=nil
if(((3555*1026+5)%35)==0x2)then end

Xk5:Toggle({
Title=((_Sm[7]("fcsRAYXttA",(0xcd),2)) .. (_Sm[7]("sADcfAVGbV",(0xcd),2)) .. (_Sm[7]("AqDfVXbDzc",(0xcd),2)) .. (_Sm[7]("AtXetD",(0xcd),2))),
Desc="",
Value=((2<1)),
Callback=function(eYrPf)
Kgjlz=eYrPf
if eYrPf then
local _ZJx=game.Players.LocalPlayer.Character
local YRar=_ZJx and _ZJx:FindFirstChild(((_Sm[7]("fqYADReteGbsGzts",(0x39),3))))
if YRar then
if _BG3==nil then
_BG3=YRar.WalkSpeed
end
YRar.WalkSpeed=sWzC
end
CKwnr=game:GetService(((_Sm[7]("GqsDeXtWXeqDRzcGceDA",(0x8c),3)))).Heartbeat:Connect(function()
local w59=game.Players.LocalPlayer.Character
local _nlMY=w59 and w59:FindFirstChild(((_Sm[7]("fsbebRXfXVzbcXXD",(0xaa),6))))
if _nlMY and _nlMY.WalkSpeed~=sWzC then
_nlMY.WalkSpeed=sWzC
end
end)
print(((_Sm[7]("YYDcDtecDDDfDRqq",(0xe9),1)) .. (_Sm[7]("zfqzfcDcVefReXtc",(0xe9),1)) .. (_Sm[7]("XXDVebfAfGsfefss",(0xe9),1)) .. (_Sm[7]("YYAftqetfDtRDssY",(0xe9),1)) .. (_Sm[7]("XAqXDDttYR",(0xe9),1))),sWzC)
else
if CKwnr then
CKwnr:Disconnect()
CKwnr=nil
end
local oWJ=game.Players.LocalPlayer.Character
local MdEi1=oWJ and oWJ:FindFirstChild(((_Sm[7]("DDsGVztctVtfDsDW",(0x99),4))))
if MdEi1 then
if _BG3 then
MdEi1.WalkSpeed=_BG3
_BG3=nil
end
end
print(((_Sm[7]("AGcszVfzYbWYbYcb",(0x50),4)) .. (_Sm[7]("zAfVWzzzbVcAWeXs",(0x50),4)) .. (_Sm[7]("WRzAfDWWccfYcAYc",(0x50),4)) .. (_Sm[7]("AcGXcRfYzYWfbGWe",(0x50),4)) .. (_Sm[7]("zsfVGGWqbVWXYD",(0x50),4))))
end
end
})
if(((2993*3509+4)%80)==0x14)then end

Xk5:Slider({
Title=((_Sm[7]("eXGcsVfVXRVzVcqAXDAVXRbW",(0xd),3))),
Desc="",
Step=(0x158-0x157),
Value={
Default=(0xb*0x1+0x5),
Min=(0x345-0x335),
Max=((500+0x193)-0x193)
},
Callback=function(ePPb)
sWzC=ePPb
if Kgjlz then
local hLok=game.Players.LocalPlayer.Character
local _UO1k4=hLok and hLok:FindFirstChild(((_Sm[7]("zszbcGzsGbWARDYc",(0x8),1))))
if _UO1k4 then
_UO1k4.WalkSpeed=ePPb
end
end
end
})
Xk5:Toggle({
Title=((_Sm[7]("zVYbbqGYXzzW",(0x5c),5))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(qqc7X)
local _wVqDd=game:GetService(((_Sm[7]("AVtzfbfDXzbeXA",(0xbf),1)))).LocalPlayer
local _gfchX=game:GetService(((_Sm[7]("cYXWbbcebDzRzWcYcfct",(0x8),5))))
local fZbG=_wVqDd.Character
if qqc7X then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if fZbG then
for _pNS,kcGoY in ipairs(fZbG:GetDescendants())do
if kcGoY:IsA(((_Sm[7]("YbRqeXsqqVeWsDtc",(0x6b),2))))then
kcGoY.CanCollide=(((1+1)==0x1))
end
end
end
_G.NoclipConnection=_gfchX.Stepped:Connect(function()
local _Styk=_wVqDd.Character
if _Styk then
for _LZtMX,n3n in ipairs(_Styk:GetDescendants())do
if n3n:IsA(((_Sm[7]("RfRYRAYYeWsVqzet",(0x35),6))))then
n3n.CanCollide=((2<1))
end
end
end
end)
_G.CharacterAddedConnection=_wVqDd.CharacterAdded:Connect(function(JlCwf)
task.wait((0.5*1.0))
if qqc7X then
for T0N1,kjE in ipairs(JlCwf:GetDescendants())do
if kjE:IsA(((_Sm[7]("eXYRYsRDeReVRfRz",(0x47),4))))then
kjE.CanCollide=((2<1))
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
if fZbG then
for _z0E,_Ru17J in ipairs(fZbG:GetDescendants())do
if _Ru17J:IsA(((_Sm[7]("AbfWAVAAzAbbzYcc",(0xc8),1))))then
_Ru17J.CanCollide=((1<2))
end
end
end
end
end
})
Xk5:Toggle({
Title=((_Sm[7]("WYGcqDWAGbVqRqRqtX",(0x94),6))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(Sd6)
if Sd6 then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((_Sm[7]("cAWzWVYb",(0xbb),2)) .. (_Sm[7]("cVcRWbRt",(0xbb),2)) .. (_Sm[7]("cAWzYVWX",(0xbb),2)) .. (_Sm[7]("WVWWWGWf",(0xbb),2)))).JumpRequest:Connect(function()
local x0al=game:GetService(((_Sm[7]("DGADAqfYARbVfe",(0xd7),6)))).LocalPlayer
local _VPv=x0al.Character
if _VPv then
local _mb1=_VPv:FindFirstChildOfClass(((_Sm[7]("RXcqfXqqtXqqfbqV",(0x68),3))))
if _mb1 then
_mb1:ChangeState(Enum.HumanoidStateType.Jumping)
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
_jCg=game:GetService(((_Sm[7]("VtqGsGqzVVscsR",(0x80),4))))
eQh=_jCg.LocalPlayer
TmD=game:GetService(((_Sm[7]("WDzfcVGVWAcYcRGqGWGR",(0x13),4))))
if(((725*3435+6)%35)==0x11)then end

Tu3=(0x4*0x11+0x2)
if(((748*248+6)%77)>=0x4d)then end

rAujV=((0x0==0x1))
rBZwS=Tu3
zy8=nil
mq9Q=function(WdX)
local NusQ2=workspace.CurrentCamera
if NusQ2 then
NusQ2.FieldOfView=WdX
end
end
b7nw=function()
if rAujV then
mq9Q(rBZwS)
else
mq9Q(Tu3)
end
end
Xk5:Toggle({
Title=((_Sm[7]("DYGVff",(0xec),3))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_GHzTx)
rAujV=_GHzTx
if _GHzTx then
mq9Q(rBZwS)
if not zy8 then
zy8=eQh.CharacterAdded:Connect(b7nw)
end
else
mq9Q(Tu3)
if zy8 then
zy8:Disconnect()
zy8=nil
end
end
end
})
if(((2259*3883+3)%59)==0x14)then end

Xk5:Slider({
Title=((_Sm[7]("AYAzAbzVYVsXscRssWDs",(0xb0),4))),
Desc="",
Step=(0x337-0x336),
Value={
Default=Tu3,
Min=(0x134-0xee),
Max=(0x3c*0x2+0x0)
},
Callback=function(tF23)
rBZwS=tF23
if rAujV then
mq9Q(tF23)
end
end
})
if(((462*2175+1)%16)==0xf)then end

Xk5:Toggle({
Title=((_Sm[7]("tbbYXcDtXzWe",(0x29),4))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(ENZz)
if ENZz then
game.Lighting.Ambient=Color3.new((0x6-0x5),(0x1c-0x1b),(0x118-0x117))
else
game.Lighting.Ambient=Color3.new((0.3+0x0),(0.3*1.0),(0.3+0x0))
end
end
})
Xk5:Button({
Title=((_Sm[7]("ceGAzRGzXRcV",(0x99),1))),
Desc="",
Callback=function()
local _Jdr=game:GetService(((_Sm[7]("WsYVYGReYVRqRV",(0x35),5))))
local _PjgDg=game:GetService(((_Sm[7]("cbXsbzcscczXzYcWcqzz",(0x89),5))))
local _k54=_Jdr.LocalPlayer
local function CDfv()
local _cqBO9=_k54.Character
if not _cqBO9 or not _cqBO9.Parent then
_cqBO9=_k54.CharacterAdded:Wait()
end
return _cqBO9
end
local Lhu=CDfv()
local _f7cP=Lhu:WaitForChild(((_Sm[7]("VXRXzXzXsXRXtbbc",(0xf0),3))))
local _Xbm=Lhu:WaitForChild(((_Sm[7]("tfDWAGtX",(0xf6),6)) .. (_Sm[7]("tzDbAfAR",(0xf6),6)) .. (_Sm[7]("DzDYAfDV",(0xf6),6)) .. (_Sm[7]("DzAqDXDq",(0xf6),6))))
local Zu3=_k54:WaitForChild(((_Sm[7]("WzYqYqezeVscectzDc",(0x58),1))))
for S1b,sM7gj in pairs(Zu3:GetChildren())do
if sM7gj.Name==((_Sm[7]("YqWqcYGe",(0x26),4)) .. (_Sm[7]("cfWAGsWG",(0x26),4)) .. (_Sm[7]("WDYsWDGD",(0x26),4)) .. (_Sm[7]("WDYbGRRe",(0x26),4)))then
sM7gj:Destroy()
end
end
local _zxxC=Instance.new(((_Sm[7]("bWcqcfGGWYReGARqqY",(0x13),1))))
_zxxC.Name=((_Sm[7]("VAtXtbDYDRtV",(0xfd),6)) .. (_Sm[7]("VqtDsWtGDGDW",(0xfd),6)) .. (_Sm[7]("sbVGVbDR",(0xfd),6)))
_zxxC.Parent=Zu3
local OPMU=Instance.new(((_Sm[7]("scstXeXccAWszWffzVcR",(0x5),3))))
OPMU.Size=UDim2.new((0x0-0x0),(0x23*0x2+0x1e),(0x0-0x0),(0x2aa-0x278))
OPMU.Position=UDim2.new((0.5*1.0),-(0x640-0x60e),(0.1+0x0),((0+0x146)-0x146))
OPMU.Text=((_Sm[7]("RceGefGWGtzGeWeXWqessbGztAqqYR",(0x24),2)))
OPMU.BackgroundColor3=Color3.fromRGB((0x8*0x1f+0x7),(0x2cf-0x2cf),(0x0-0x0))
OPMU.Parent=_zxxC
local gfpC=((not(0x0==0x0)))
local Dfq=nil
local _hA9={}
local function _jTaZ()
_hA9={}
for dzESP,BVIE in ipairs(Lhu:GetDescendants())do
if BVIE:IsA(((_Sm[7]("eGqAsYtAVbVqtzfe",(0x46),2))))then
table.insert(_hA9,{BVIE,BVIE.Transparency})
BVIE.Transparency=(0.5*1.0)
end
end
end
local function fKO()
for _cSf8E,qCP in ipairs(_hA9)do
local _R4Jo4=qCP[(0x32e-0x32d)]
local _bSZw=qCP[(0x32-0x30)]
if _R4Jo4 and _R4Jo4.Parent then
_R4Jo4.Transparency=_bSZw
end
end
_hA9={}
end
local function iF4()
if Dfq then return end
_jTaZ()
Dfq=_PjgDg.Heartbeat:Connect(function()
if not _Xbm or not _Xbm.Parent then
return
end
local _KKxK=_Xbm.CFrame
local JYTS=_KKxK*CFrame.new(((0+0x2c4)-0x2c4),-((200000+0x253)-0x253),(0x26a-0x26a))
_Xbm.CFrame=JYTS
_f7cP.CameraOffset=JYTS:ToObjectSpace(CFrame.new(_KKxK.Position)).Position
_PjgDg.RenderStepped:Wait()
_Xbm.CFrame=_KKxK
_f7cP.CameraOffset=Vector3.new((0x48-0x48),(0x2a8-0x2a8),((0+0xc9)-0xc9))
end)
end
local function _sz53e()
if Dfq then
Dfq:Disconnect()
Dfq=nil
end
fKO()
if _Xbm and _Xbm.Parent then
_Xbm.CFrame=_Xbm.CFrame
end
if _f7cP then
_f7cP.CameraOffset=Vector3.new((0x347-0x347),(0x2dd-0x2dd),(0x307-0x307))
end
end
local function lic()
gfpC=(_Sm[9])({11,1,12},{},gfpC)
if gfpC then
iF4()
OPMU.Text=((_Sm[7]("cGGeYqzAGcYtzRGXGeGDbeXWtGDGDX",(0x52),5)))
OPMU.BackgroundColor3=Color3.fromRGB(((0+0x351)-0x351),(0x2f*0x2+0xa1),(0x126-0x126))
else
_sz53e()
OPMU.Text=((_Sm[7]("DXeDVADAseestVVGVttXstVeYqRXYD",(0x20),5)))
OPMU.BackgroundColor3=Color3.fromRGB((0x375-0x276),(0x120-0x120),(0x0-0x0))
end
end
OPMU.MouseButton1Click:Connect(lic)
_k54.CharacterAdded:Connect(function(GR47)
Lhu=GR47
_f7cP=Lhu:WaitForChild(((_Sm[7]("bqGbsVczRDcWzARW",(0x87),3))))
_Xbm=Lhu:WaitForChild(((_Sm[7]("qzVzsqsb",(0x55),5)) .. (_Sm[7]("VWsesDsG",(0x55),5)) .. (_Sm[7]("eesesVVG",(0x55),5)) .. (_Sm[7]("essYVYVG",(0x55),5))))
if gfpC then
_sz53e()
iF4()
end
end)
end
})
if(((2916*332+1)%52)>=0x34)then end

Xk5:Button({
Title=((_Sm[7]("cezefWWGWRXe",(0x7f),2))),
Callback=function()
local _GRMje=Instance.new(((_Sm[7]("AqDAtWDYAVDRbcAsfV",(0xb0),4))))
local r4dZl=Instance.new(((_Sm[7]("GcYsYsqceW",(0x55),1))))
local _sDO=Instance.new(((_Sm[7]("YXWsGbGqGY",(0x2b),4))))
local _fvtJS=Instance.new(((_Sm[7]("zqzccXWsWWzsGGYzYeGb",(0x73),6))))
local Xe5G=Instance.new(((_Sm[7]("AfDctGDAbGADAq",(0xb7),4))))
local _UimO=Instance.new(((_Sm[7]("scztXeqccAtszWRfzVVR",(0x85),3))))
local E0RQ=Instance.new(((_Sm[7]("VzeYqeqqsYVYVYVWVz",(0x47),5))))
local CEE=Instance.new(((_Sm[7]("XebtfAfRzWXWzezsze",(0xe0),4))))
local GpFTU=Instance.new(((_Sm[7]("AcfXbVbczfbAbXzVcc",(0xe9),2))))
local DphTX=Instance.new(((_Sm[7]("AfesseXGqzYtftsqtRWX",(0x73),3))))
local BHSL=Instance.new(((_Sm[7]("zRbcXXzebcGcWRWDRR",(0xf7),1))))
local PlZ=Instance.new(((_Sm[7]("VbVzszVqfzDYAzADAcXX",(0x86),1))))
local _jNR8=Instance.new(((_Sm[7]("ebqssesXVVeXttDqtfVR",(0xc),6))))
local IB2a=Instance.new(((_Sm[7]("XsGDDtzAzt",(0x3f),3))))
local L7u2y=Instance.new(((_Sm[7]("GqGcYXRsRWGseGqzqeeb",(0x43),6))))
local Q5mR=Instance.new(((_Sm[7]("YbWzGzYqWzeYqzqDVcsX",(0x36),1))))
_GRMje.Name=((_Sm[7]("qYVXscssAWsYVVszAetceb",(0x52),5)))
_GRMje.Parent=game.CoreGui
_GRMje.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
r4dZl.Name=((_Sm[7]("GRcAWWWc",(0x1f),4)))
r4dZl.Parent=_GRMje
r4dZl.Active=((not(0x1==0x0)))
r4dZl.BackgroundColor3=Color3.fromRGB((0xfd-0xfd),(0x24*0x2+0x4e),(0x3a7-0x2e8))
r4dZl.BorderSizePixel=(0x26f-0x26f)
r4dZl.Draggable=((not(0x1==0x0)))
r4dZl.Position=UDim2.new((0.482438415*1.0),((0+0x10d)-0x10d),(0.454874992*1.0),(0x0-0x0))
r4dZl.Size=UDim2.new((0x337-0x337),(0x1c1-0xd4),((0+0x2b7)-0x2b7),((27+0x109)-0x109))
_sDO.Name=((_Sm[7]("RRWeYAGtRfqXeAVc",(0x39),1)))
_sDO.Parent=r4dZl
_sDO.BackgroundColor3=Color3.fromRGB((0x2d0-0x280),(0xf*0x5+0x5),(0x3*0x2+0x4a))
_sDO.BorderSizePixel=(0x0-0x0)
_sDO.Draggable=((0x0==0x0))
_sDO.Position=UDim2.new(-(0.00200000009*1.0),(0xfc-0xfc),(0.989000022+0x0),((0+0xa1)-0xa1))
_sDO.Size=UDim2.new((0x339-0x339),(0x4a1-0x3b4),((0+0x13f)-0x13f),(0xb*0x2+0x75))
_fvtJS.Name=((_Sm[7]("YbYGYbReYAqRqWeeqqeAeceGeG",(0x38),5)))
_fvtJS.Parent=_sDO
_fvtJS.BackgroundColor3=Color3.fromRGB((0x273-0x273),(0x3b5-0x31f),(0x5b*0x2+0x9))
_fvtJS.BorderSizePixel=(0x12b-0x12b)
_fvtJS.Position=UDim2.new(-(0.000210968778*1.0),(0x18f-0x18f),-(0.00395679474*1.0),((0+0x331)-0x331))
_fvtJS.Size=UDim2.new(((0+0x13b)-0x13b),(0x438-0x34b),(0x0-0x0),(0xb*0x2+0x5))
_fvtJS.Font=Enum.Font.SourceSans
_fvtJS.Text=((_Sm[7]("ztXzWeztcAze",(0xb),5)))
_fvtJS.TextColor3=Color3.fromRGB((0x21*0x7+0x18),(0x22e-0x12f),(0x3b9-0x2ba))
_fvtJS.TextScaled=((0x0==0x0))
_fvtJS.TextSize=(14.0+0x0)
_fvtJS.TextWrapped=((1<2))
Xe5G.Name=((_Sm[7]("DfftzbAcDDWf",(0x19),6)))
Xe5G.Parent=_sDO
Xe5G.BackgroundColor3=Color3.fromRGB((0x22*0x1+0x1d),(0x1e*0x2+0x3),(0x4ad-0x46e))
Xe5G.BorderColor3=Color3.fromRGB((0x18c-0x18c),(0x0-0x0),(0x41*0x2+0x3d))
Xe5G.BorderSizePixel=(0x28b-0x28b)
Xe5G.Position=UDim2.new((0.445025861+0x0),((0+0x1da)-0x1da),(0.402877688*1.0),(0xd0-0xd0))
Xe5G.Size=UDim2.new((0x0-0x0),(0x1158-0x10e9),(0x3e-0x3e),(0x7*0x2+0x13))
Xe5G.Font=Enum.Font.SourceSans
Xe5G.PlaceholderColor3=Color3.fromRGB(((255+0x120)-0x120),(0xbf4-0xaf5),(0x1d*0x2+0xc5))
Xe5G.Text=((_Sm[7]("VRVf",(0xf9),5)))
Xe5G.TextColor3=Color3.fromRGB((0x34b-0x24c),(0x14eb-0x13ec),((255+0x1fe)-0x1fe))
Xe5G.TextScaled=((not(0x1==0x0)))
Xe5G.TextSize=(14.0*1.0)
Xe5G.TextWrapped=((1<2))
_UimO.Name=((_Sm[7]("efDbDY",(0xb1),1)))
_UimO.Parent=_sDO
_UimO.BackgroundColor3=Color3.fromRGB((0x255-0x255),(0x2c*0x2+0x3e),(0x184-0xc5))
_UimO.BorderSizePixel=(0x198-0x198)
_UimO.Position=UDim2.new((0.0759493634*1.0),(0x165-0x165),(0.705797076*1.0),(0x132-0x132))
_UimO.Size=UDim2.new((0x0-0x0),((199+0xdc)-0xdc),(0x0-0x0),((32+0x384)-0x384))
_UimO.Font=Enum.Font.SourceSans
_UimO.Text=((_Sm[7]("cVWVWsWzYeWe",(0x7c),6)))
_UimO.TextColor3=Color3.fromRGB((0x5fa-0x4fb),(0x75*0x2+0x15),(0x44*0x2+0x77))
_UimO.TextScaled=((not(0x1==0x0)))
_UimO.TextSize=(14.0+0x0)
_UimO.TextWrapped=((1<2))
_UimO.MouseButton1Click:Connect(function()
local s37CN=game.Players.LocalPlayer.Character.HumanoidRootPart
_UimO.Visible=((2<1))
GpFTU.Text=((_Sm[7]("eDYR",(0x57),6)))
GpFTU.TextColor3=Color3.fromRGB(((0+0x29a)-0x29a),(0x1ce3-0x1be4),(0x0-0x0))
DphTX.Visible=(((0x1+0x0)==0x1))
IB2a.Visible=((0x0==0x0))
local K6Lrl=Instance.new(((_Sm[7]("zzctzzcbYsWsRAYsYVqzqsse",(0xa),1))),s37CN)
local pWj=Instance.new(((_Sm[7]("cYWzGzcqYWYeRtGe",(0x69),6))),s37CN)
K6Lrl.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((_Sm[7]("bGzfzcYcWYYWYfYGqteR",(0x13),1)))).RenderStepped:connect(function()
pWj.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
pWj.D=(0x1436-0xae)
pWj.P=(0xa1a*0x2+0x1726c)
pWj.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
E0RQ.Name=((_Sm[7]("YVYsXDbtYAWD",(0xf),3)))
E0RQ.Parent=_sDO
E0RQ.BackgroundColor3=Color3.fromRGB((0x460-0x410),(0x640-0x5f0),(0x11*0x2+0x2e))
E0RQ.BorderSizePixel=(0x382-0x382)
E0RQ.Position=UDim2.new((0.0759493634+0x0),(0x171-0x171),(0.402877688*1.0),(0x379-0x379))
E0RQ.Size=UDim2.new((0x0-0x0),((87+0x23b)-0x23b),(0x223-0x223),(0x7*0x2+0x12))
E0RQ.ZIndex=(0x71-0x71)
E0RQ.Font=Enum.Font.SourceSans
E0RQ.Text=((_Sm[7]("VtqqqfqYqzVY",(0x67),2)))
E0RQ.TextColor3=Color3.fromRGB((0x38*0x2+0x8f),(0x1ce3-0x1be4),(0x37f-0x280))
E0RQ.TextScaled=(((0x1+0x0)==0x1))
E0RQ.TextSize=(14.0*1.0)
E0RQ.TextWrapped=((0x0==0x0))
CEE.Name=((_Sm[7]("AYAtbeAb",(0xe2),6)))
CEE.Parent=_sDO
CEE.BackgroundColor3=Color3.fromRGB(((80+0xfd)-0xfd),(0xc30-0xbe0),(0x22f-0x1df))
CEE.BorderSizePixel=(0x242-0x242)
CEE.Position=UDim2.new((0.299983799*1.0),(0x1b4-0x1b4),(0.239817441*1.0),(0x2f1-0x2f1))
CEE.Size=UDim2.new((0x44-0x44),(0x9*0x2+0x43),(0x0-0x0),((15+0x205)-0x205))
CEE.Font=Enum.Font.SourceSans
CEE.Text=((_Sm[7]("WGcqWXcccRWAet",(0x1c),4)))
CEE.TextColor3=Color3.fromRGB(((255+0x2d7)-0x2d7),(0x1fe-0xff),(0x1fe-0xff))
CEE.TextScaled=(((0x1+0x0)==0x1))
CEE.TextSize=(14.0+0x0)
CEE.TextWrapped=(((0x1+0x0)==0x1))
GpFTU.Name=((_Sm[7]("GXeXqqqfAt",(0x68),1)))
GpFTU.Parent=_sDO
GpFTU.BackgroundColor3=Color3.fromRGB((0xd*0x6+0x2),(0x25*0x2+0x6),(0x1cc-0x17c))
GpFTU.BorderSizePixel=(0x382-0x382)
GpFTU.Position=UDim2.new((0.546535194+0x0),(0x199-0x199),(0.239817441*1.0),((0+0xc)-0xc))
GpFTU.Size=UDim2.new(((0+0x113)-0x113),(0x402-0x3e7),(0x0-0x0),(0x13b-0x12c))
GpFTU.Font=Enum.Font.SourceSans
GpFTU.Text=((_Sm[7]("GzYqRR",(0xaa),2)))
GpFTU.TextColor3=Color3.fromRGB((0x23dc-0x22dd),((0+0x237)-0x237),((0+0xc)-0xc))
GpFTU.TextScaled=((not(0x1==0x0)))
GpFTU.TextSize=(14.0*1.0)
GpFTU.TextWrapped=(((0x1+0x0)==0x1))
DphTX.Name=((_Sm[7]("sDXGAstceV",(0xa9),3)))
DphTX.Parent=_sDO
DphTX.BackgroundColor3=Color3.fromRGB((0x28e-0x28e),(0x7*0x15+0x3),(0x399-0x2da))
DphTX.BorderSizePixel=(0x380-0x380)
DphTX.Position=UDim2.new((0.0759493634*1.0),((0+0x2b8)-0x2b8),(0.705797076+0x0),(0x0-0x0))
DphTX.Size=UDim2.new((0x270-0x270),((199+0x36c)-0x36c),(0x2ee-0x2ee),((32+0xe)-0xe))
DphTX.Visible=(((0x1-0x1)==0x2))
DphTX.Font=Enum.Font.SourceSans
DphTX.Text=((_Sm[7]("XAXAzfzRztcDYq",(0xd3),2)))
DphTX.TextColor3=Color3.fromRGB((0x16*0x2+0xd3),(0x45e-0x35f),(0xe*0x12+0x3))
DphTX.TextScaled=((0x0==0x0))
DphTX.TextSize=(14.0*1.0)
DphTX.TextWrapped=((not(0x1==0x0)))
DphTX.MouseButton1Click:Connect(function()
local hgrE=game.Players.LocalPlayer.Character.HumanoidRootPart
_UimO.Visible=((1<2))
GpFTU.Text=((_Sm[7]("zfzYWW",(0xdd),2)))
GpFTU.TextColor3=Color3.fromRGB((0x2f*0x2+0xa1),(0x1ee-0x1ee),((0+0x2ae)-0x2ae))
wait()
DphTX.Visible=(((1+1)==0x1))
IB2a.Visible=(((0x1-0x1)==0x2))
hgrE:FindFirstChildOfClass(((_Sm[7]("zAcsWtGqWWGAYtRzGYRzRAsz",(0x8c),2)))):Destroy()
hgrE:FindFirstChildOfClass(((_Sm[7]("eeetetVGqssYszDY",(0x58),2)))):Destroy()
end)
BHSL.Name=((_Sm[7]("DftWtctV",(0xa9),4)))
BHSL.Parent=r4dZl
BHSL.BackgroundColor3=Color3.fromRGB((0x2d1-0x2d1),((150+0x25f)-0x25f),(0x132-0x73))
BHSL.BorderSizePixel=(0x130-0x130)
BHSL.Size=UDim2.new((0x1d6-0x1d6),(0x13*0x2+0x13),(0x0-0x0),((27+0x123)-0x123))
BHSL.Font=Enum.Font.SourceSans
BHSL.Text=((_Sm[7]("qfscDbtR",(0x53),2)))
BHSL.TextColor3=Color3.fromRGB(((255+0x188)-0x188),(0x55*0x2+0x55),((255+0x326)-0x326))
BHSL.TextScaled=(((2-1)==0x1))
BHSL.TextSize=(14.0*1.0)
BHSL.TextWrapped=(((2-1)==0x1))
PlZ.Name=((_Sm[7]("fRDcDGDYfq",(0xbe),4)))
PlZ.Parent=r4dZl
PlZ.BackgroundColor3=Color3.fromRGB((0xbd-0xbd),(0x38*0x2+0x26),(0x1a1d-0x195e))
PlZ.BorderSizePixel=(0xb2-0xb2)
PlZ.Position=UDim2.new((0.875*1.0),(0x1f4-0x1f4),((0+0x2f2)-0x2f2),(0x18c-0x18c))
PlZ.Size=UDim2.new((0x35e-0x35e),((27+0x37f)-0x37f),(0x348-0x348),(0x319-0x2fe))
PlZ.Font=Enum.Font.SourceSans
PlZ.Text=((_Sm[7]("XR",(0xe5),3)))
PlZ.TextColor3=Color3.fromRGB((0x10*0x2+0xdf),(0x1d6-0xd7),(0x15e-0x5f))
PlZ.TextScaled=((0x0==0x0))
PlZ.TextSize=(14.0*1.0)
PlZ.TextWrapped=(((2-1)==0x1))
PlZ.MouseButton1Click:Connect(function()
_GRMje:Destroy()
end)
_jNR8.Name=((_Sm[7]("VetYtADVDbAAAzDf",(0xed),6)))
_jNR8.Parent=r4dZl
_jNR8.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x79e-0x708),(0x19*0x7+0x10))
_jNR8.BorderSizePixel=(0x376-0x376)
_jNR8.Position=UDim2.new((0.75*1.0),(0x1da-0x1da),(0x377-0x377),(0xb1-0xb1))
_jNR8.Size=UDim2.new((0x25c-0x25c),(0x13*0x1+0x8),(0x115-0x115),(0x2d1-0x2b6))
_jNR8.Font=Enum.Font.SourceSans
_jNR8.Text=((_Sm[7]("cY",(0xd),2)))
_jNR8.TextColor3=Color3.fromRGB((0xf*0x11+0x0),(0x32e-0x22f),((255+0x33f)-0x33f))
_jNR8.TextScaled=((0x0==0x0))
_jNR8.TextSize=(14.0+0x0)
_jNR8.TextWrapped=(((2-1)==0x1))
function Mini()
if _jNR8.Text==((_Sm[7]("RA",(0xd5),2)))then
_jNR8.Text=((_Sm[7]("YX",(0x39),6)))
_sDO.Visible=((2<1))
elseif _jNR8.Text==((_Sm[7]("cq",(0x71),6)))then
_jNR8.Text=((_Sm[7]("Vc",(0xe9),6)))
_sDO.Visible=((not(0x1==0x0)))
end
end
_jNR8.MouseButton1Click:Connect(Mini)
IB2a.Name=((_Sm[7]("tXtRzDDVAfXt",(0x1e),2)))
IB2a.Parent=_GRMje
IB2a.BackgroundColor3=Color3.fromRGB(((0+0xa6)-0xa6),((0+0x272)-0x272),(0x4d-0x4d))
IB2a.BorderSizePixel=(0x184-0x184)
IB2a.Position=UDim2.new((0.117647067+0x0),(0x4b-0x4b),(0.550284624*1.0),((0+0x235)-0x235))
IB2a.Size=UDim2.new((0.148000002+0x0),(0x266-0x266),(0.314999998+0x0),((0+0x1f0)-0x1f0))
IB2a.Visible=(((0x1-0x1)==0x2))
IB2a.Active=((not(0x1==0x0)))
IB2a.Draggable=(((2-1)==0x1))
L7u2y.Name=((_Sm[7]("tV",(0x5e),2)))
L7u2y.Parent=IB2a
L7u2y.BackgroundColor3=Color3.fromRGB(((0+0x1cc)-0x1cc),(0x15d-0xc7),(0x17*0x2+0x91))
L7u2y.BorderSizePixel=(0x5c-0x5c)
L7u2y.Position=UDim2.new((0.134719521*1.0),(0x0-0x0),(0.0152013302*1.0),(0x0-0x0))
L7u2y.Size=UDim2.new((0.708999991*1.0),(0x0-0x0),(0.499000013*1.0),(0x2b1-0x2b1))
L7u2y.Font=Enum.Font.SourceSans
L7u2y.Text=((_Sm[7]("be",(0x14),1)))
L7u2y.TextColor3=Color3.fromRGB((0x8*0x1f+0x7),(0x6c*0x2+0x27),(0x15*0xc+0x3))
L7u2y.TextScaled=((1<2))
L7u2y.TextSize=(14.0*1.0)
L7u2y.TextWrapped=(((2-1)==0x1))
L7u2y.TouchLongPress:Connect(function()
local ci0b=game.Players.LocalPlayer.Character.HumanoidRootPart
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1+0x0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1+0x0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
ci0b.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x2f9)-0x2f9)
end)
L7u2y.MouseButton1Click:Connect(function()
local bm7K=game.Players.LocalPlayer.Character.HumanoidRootPart
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1+0x0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1+0x0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1+0x0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*Xe5G.Text
wait((0.1*1.0))
bm7K.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
Q5mR.Name=((_Sm[7]("qe",(0x95),2)))
Q5mR.Parent=IB2a
Q5mR.BackgroundColor3=Color3.fromRGB((0xfa-0xfa),(0x39*0x2+0x24),((191+0x68)-0x68))
Q5mR.BorderSizePixel=(0x0-0x0)
Q5mR.Position=UDim2.new((0.134000003*1.0),(0x0-0x0),(0.479999989+0x0),(0x25e-0x25e))
Q5mR.Rotation=(180.0*1.0)
Q5mR.Size=UDim2.new((0.708999991*1.0),(0x0-0x0),(0.499000013*1.0),(0x0-0x0))
Q5mR.Font=Enum.Font.SourceSans
Q5mR.Text=((_Sm[7]("sf",(0x79),1)))
Q5mR.TextColor3=Color3.fromRGB((0x155-0x56),(0x2c2-0x1c3),(0x69*0x2+0x2d))
Q5mR.TextScaled=(((0x1+0x0)==0x1))
Q5mR.TextSize=(14.0+0x0)
Q5mR.TextWrapped=((1<2))
Q5mR.TouchLongPress:Connect(function()
local _Tgjp=game.Players.LocalPlayer.Character.HumanoidRootPart
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1+0x0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1+0x0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1+0x0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
_Tgjp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x84-0x84)
end)
Q5mR.MouseButton1Click:Connect(function()
local SUSD=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1+0x0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1+0x0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-Xe5G.Text
wait((0.1*1.0))
SUSD.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x287-0x287)
end)
end,
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x9445) end

Xk5:Button({
Title=((_Sm[7]("XVAzGVXWcfYYXXccezcGGVstGcGcte",(0x9d),6))),
Desc=((_Sm[7]("WzWbGYbYReYs",(0x77),6)) .. (_Sm[7]("GzRWtcRYqtAD",(0x77),6)) .. (_Sm[7]("ezYqtzqVsYAD",(0x77),6))),
Callback=function()
local F5CY=Instance.new(((_Sm[7]("WzGRczYzYzRVeXeVRW",(0x4e),6))))
F5CY.Name=((_Sm[7]("DGftffAf",(0x6f),5)) .. (_Sm[7]("fzfsfAft",(0x6f),5)) .. (_Sm[7]("AzfYDWfW",(0x6f),5)) .. (_Sm[7]("AGAcftft",(0x6f),5)) .. (_Sm[7]("AfDWtGDW",(0x6f),5)))
F5CY.Parent=game.Players.LocalPlayer:WaitForChild(((_Sm[7]("AWDDDftzDDDRAGDstG",(0xe0),5))))
local pnYDF=Instance.new(((_Sm[7]("feDcfGAsAf",(0xbc),1))))
pnYDF.Name=((_Sm[7]("eGDWDVDXfstVtRtAtG",(0x5e),5)))
pnYDF.Size=UDim2.new((0x269-0x269),(0x3*0x2+0xf4),(0x22e-0x22e),(0x11*0x7+0x1))
pnYDF.Position=UDim2.new((0.5*1.0),-(0x13f-0xc2),(0.5*1.0),-(0x231-0x1f5))
pnYDF.BackgroundColor3=Color3.fromRGB((0x2d0-0x2b2),(0x3de-0x3c0),(0x2f8-0x2d0))
pnYDF.BackgroundTransparency=(0.3+0x0)
pnYDF.BorderSizePixel=(0x295-0x295)
pnYDF.Active=((not(0x1==0x0)))
pnYDF.Draggable=(((0x1+0x0)==0x1))
pnYDF.Parent=F5CY
local sHu=Instance.new(((_Sm[7]("ReeqeWYDYfReRYRA",(0x41),4))))
sHu.CornerRadius=UDim.new((0x223-0x223),(0x5*0x1+0x3))
sHu.Parent=pnYDF
local _lQm=Instance.new(((_Sm[7]("DbAfftbebcfVfsbf",(0xc5),6))))
_lQm.Thickness=(0x20-0x1f)
_lQm.Color=Color3.fromRGB((0x76*0x2+0x13),(0x17*0xb+0x2),(0x42e-0x32f))
_lQm.Transparency=(0.6*1.0)
_lQm.Parent=pnYDF
local cyn=Instance.new(((_Sm[7]("fAfbfYbAfzzccbzYzA",(0xa5),6))))
cyn.Name=((_Sm[7]("RcYcYDRsRYqWeWqeqsqe",(0x4b),4)))
cyn.Size=UDim2.new((0x50-0x4f),(0x1ec-0x1ec),(0x376-0x376),(0x14*0x1+0xa))
cyn.Position=UDim2.new((0x185-0x185),(0x1d9-0x1d9),(0x155-0x155),(0xec-0xec))
cyn.BackgroundTransparency=(0x8-0x7)
cyn.Text=((_Sm[7]("sqqRVDYDtfVX",(0x20),6)))
cyn.TextColor3=Color3.fromRGB((0x12e8-0x120c),(0x3d*0x2+0x62),((255+0x1d2)-0x1d2))
cyn.TextScaled=((1<2))
cyn.Font=Enum.Font.GothamBold
cyn.Parent=pnYDF
local _it5=Instance.new(((_Sm[7]("fsfWftbccYbtczzYGs",(0xcc),1))))
_it5.Name=((_Sm[7]("XRfbfGfRXszRXRzVzDzV",(0xde),4)))
_it5.Size=UDim2.new((0xb0-0xaf),-(0x70-0x5c),((0+0x17f)-0x17f),(0x4d8-0x4b0))
_it5.Position=UDim2.new((0x0-0x0),((10+0x1d2)-0x1d2),(0x0-0x0),(0x2*0x2+0x1f))
_it5.BackgroundTransparency=(0x121-0x120)
_it5.Text=((_Sm[7]("qXVWAtVttXDADGAbAqbtzc",(0xa4),6)) .. (_Sm[7]("sXVeVcVtDfbetRAtfqfbbV",(0xa4),6)))
_it5.TextColor3=Color3.fromRGB(((255+0x124)-0x124),(0x3d*0x2+0x85),(0x1c*0x9+0x3))
_it5.TextSize=(0x2*0x9+0x0)
_it5.Font=Enum.Font.GothamMedium
_it5.TextXAlignment=Enum.TextXAlignment.Left
_it5.Parent=pnYDF
local _RARp=Instance.new(((_Sm[7]("AeAzfbbqbcAqXWzXXRXf",(0xb4),6))))
_RARp.Name=((_Sm[7]("bqGzGbYsWWRteeqVVDsV",(0x30),1)))
_RARp.Size=UDim2.new((0x8e-0x8e),(0xaa0-0xa50),(0xe2-0xe2),(0x31-0x13))
_RARp.Position=UDim2.new((0.5*1.0),-(0xf0-0xc8),(0x21b-0x21a),-(0x3e8-0x3c0))
_RARp.BackgroundColor3=Color3.fromRGB((0x4b0-0x474),(0x193-0x157),(0x3b4-0x364))
_RARp.BackgroundTransparency=(0.3*1.0)
_RARp.Text=((_Sm[7]("GfeWcAqDeDWc",(0x48),2)))
_RARp.TextColor3=Color3.fromRGB((0xf*0x2+0xe1),(0x480-0x381),((255+0x2af)-0x2af))
_RARp.TextSize=(0x6*0x2+0x4)
_RARp.Font=Enum.Font.GothamMedium
_RARp.AutoButtonColor=((2<1))
_RARp.Parent=pnYDF
local BXP=Instance.new(((_Sm[7]("qffWAcftfWARXqXD",(0xb0),1))))
BXP.CornerRadius=UDim.new((0x1ea-0x1ea),(0x60-0x5c))
BXP.Parent=_RARp
_RARp.MouseEnter:Connect(function()
_RARp.BackgroundTransparency=(0.1*1.0)
end)
_RARp.MouseLeave:Connect(function()
_RARp.BackgroundTransparency=(0.3*1.0)
end)
local IjYA8=game.Players.LocalPlayer
local PH1=IjYA8.Character or IjYA8.CharacterAdded:Wait()
local vaZQ=PH1:WaitForChild(((_Sm[7]("bbAeAGfY",(0xcc),4)) .. (_Sm[7]("AsAAfqfc",(0xcc),4)) .. (_Sm[7]("fYAAAcAc",(0xcc),4)) .. (_Sm[7]("beftAbAc",(0xcc),4))))
local function _tWasi()
if vaZQ and vaZQ.Parent then
local _qSK=vaZQ.Position
_it5.Text=string.format(((_Sm[7]("tzVDsWsWsb",(0x75),5)) .. (_Sm[7]("sVAXsesXDR",(0x75),5)) .. (_Sm[7]("sbsRsXsfVf",(0x75),5)) .. (_Sm[7]("ftsVsWDVVW",(0x75),5)) .. (_Sm[7]("VsszssVbAe",(0x75),5))),_qSK.X,_qSK.Y,_qSK.Z)
end
end
_tWasi()
local _nzEcJ=game:GetService(((_Sm[7]("sAeteeVbeGqfqtVAVRVW",(0x44),5))))
local KetL=_nzEcJ.RenderStepped:Connect(_tWasi)
IjYA8.CharacterAdded:Connect(function(enD41)
PH1=enD41
vaZQ=PH1:WaitForChild(((_Sm[7]("bqDXAAff",(0xc5),4)) .. (_Sm[7]("DcDRAzft",(0xc5),4)) .. (_Sm[7]("ffDRAtAt",(0xc5),4)) .. (_Sm[7]("fXAGAqAt",(0xc5),4))))
_tWasi()
end)
_RARp.MouseButton1Click:Connect(function()
local _HeX=_it5.Text
setclipboard(_HeX)
local rq0=_RARp.Text
_RARp.Text=((_Sm[7]("VWVffXDfcGeqYWDtWX",(0x68),3)))
_RARp.TextColor3=Color3.fromRGB(((100+0x13)-0x13),(0x2b*0x2+0xa9),(0x20*0x3+0x4))
task.wait((0.8*1.0))
_RARp.Text=rq0
_RARp.TextColor3=Color3.fromRGB(((255+0x2de)-0x2de),((255+0x65)-0x65),(0x17*0xb+0x2))
end)
F5CY.AncestryChanged:Connect(function()
if not F5CY.Parent then
KetL:Disconnect()
end
end)
local eL6z=Instance.new(((_Sm[7]("cbbWXYXfzszbzYzVcccR",(0x8),5))))
eL6z.Name=((_Sm[7]("sVVqVDstVqqVVcVRVWszsW",(0xce),5)))
eL6z.Size=UDim2.new((0x9c-0x9c),(0x3*0x2+0x12),(0x9e-0x9e),(0x2*0x2+0x14))
eL6z.Position=UDim2.new((0x17d-0x17c),-(0x9*0x2+0xa),(0x0-0x0),(0x2*0x2+0x0))
eL6z.BackgroundTransparency=(0x1a-0x19)
eL6z.Text=((_Sm[7]("fzDecfDcAtGA",(0xa),6)))
eL6z.TextColor3=Color3.fromRGB((0x5e*0x2+0xc),(0x4d*0x2+0x2e),((200+0x2c9)-0x2c9))
eL6z.TextSize=(0x264-0x252)
eL6z.Font=Enum.Font.GothamBold
eL6z.Parent=pnYDF
eL6z.MouseButton1Click:Connect(function()
F5CY:Destroy()
end)
eL6z.MouseEnter:Connect(function()
eL6z.TextColor3=Color3.fromRGB((0x339-0x23a),((100+0xd6)-0xd6),((100+0x1b)-0x1b))
end)
eL6z.MouseLeave:Connect(function()
eL6z.TextColor3=Color3.fromRGB(((200+0x2e6)-0x2e6),(0x640-0x578),(0x20*0x6+0x8))
end)
end,
})
if(((3105*1012+3)%65)==0x3d)then end

PLk=game:GetService(((_Sm[7]("RWRVRVRWqGqXsG",(0x46),1))))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xfc87) end

_w6NJs=game:GetService(((_Sm[7]("YbRtRGsXefqcqtVX",(0x6a),2)) .. (_Sm[7]("RbeqesRWefqcVtqz",(0x6a),2))))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x5e9f) end

HUEIV=game:GetService(((_Sm[7]("cbzDzfcVcecbWWWRGs",(0xb),4))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xebf1) end

TSpJF=PLk.LocalPlayer
dDIr=HUEIV.CurrentCamera
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x25f5) end

Xk5:Button({
Title=((_Sm[7]("zGqfYDcYsqRsWYRcqW",(0x90),4)) .. (_Sm[7]("zcqXqGcYRqebWGVseD",(0x90),4))),
Callback=function()
local dwB=Instance.new(((_Sm[7]("cYWzGVWq",(0x8a),6))))
dwB.Name=((_Sm[7]("bcYcGRbAYfYAcYYcRtcbWYWz",(0xc8),5)))
dwB.RequiresHandle=((2<1))
dwB.CanBeDropped=((0x0==0x1))
dwB.Parent=TSpJF:WaitForChild(((_Sm[7]("ztbsbVcAzzcAcfcz",(0x8b),5))))
local function smuj()
local SonoJ=TSpJF.Character
return SonoJ and SonoJ:FindFirstChild(((_Sm[7]("RAetqVqcqfsWVGqX",(0x26),6)) .. (_Sm[7]("eAeGeDRGszsYVfsV",(0x26),6))))
end
local function _WWGm(_PqGu)
local M4Ffg=smuj()
if not M4Ffg then return end
local Kr1Hm=dDIr:ViewportPointToRay(_PqGu.X,_PqGu.Y)
local _rPm=RaycastParams.new()
_rPm.FilterType=Enum.RaycastFilterType.Exclude
_rPm.FilterDescendantsInstances={TSpJF.Character,dDIr}
local gfMil=HUEIV:Raycast(Kr1Hm.Origin,Kr1Hm.Direction*((5000+0x369)-0x369),_rPm)
if gfMil then
local _gqIVf=gfMil.Position+Vector3.new((0x106-0x106),(0x4d-0x4c),(0x2d1-0x2d1))
M4Ffg.CFrame=CFrame.new(_gqIVf)
else
local bJjg=Kr1Hm.Origin+Kr1Hm.Direction*(0x106*0x2+0x117c)
M4Ffg.CFrame=CFrame.new(bJjg)
end
end
dwB.Activated:Connect(function()
if not _w6NJs.TouchEnabled then
local YCkA=_w6NJs:GetMouseLocation()
_WWGm(YCkA)
end
end)
_w6NJs.TouchTap:Connect(function(VVh3,_JmQI)
if _JmQI then return end
if dwB.Parent~=TSpJF.Character then return end
if#VVh3==(0x0-0x0)then return end
local ETPu8=VVh3[(0x224-0x223)]
_WWGm(Vector2.new(ETPu8.X,ETPu8.Y))
end)
end,
})
if(((3766*2969+6)%52)==0x2f)then end

CY0=_eux:Tab({
Title=((_Sm[7]("qVDctqeXDVff",(0x83),5))),
Icon=((_Sm[7]("GXRXGXRXVbRb",(0x70),3))),
})
if(((3909*81+2)%78)==0x37)then end

SPiW8=CY0:Section({Title=((_Sm[7]("AbVfGAbVGWRc",(0x65),1))),Opened=(((0x1+0x0)==0x1))})
SPiW8:Button({
Title=((_Sm[7]("DeccXADYbYzzfecAzc",(0x33),4))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("DAtDDeAffXWfGRWWztzbWcbqWDRWRWqVqceVsqVtDRDRtV",(0xb4),1)) .. (_Sm[7]("DqDRDefsAtbXGYbecXztXVWbWcRzYzqtesqessfAqDAWeG",(0xb4),1)) .. (_Sm[7]("AztVtDfYAtGeXsXzRcbYGDWeYeRzYtezqbDefXAbtbtbtA",(0xb4),1)) .. (_Sm[7]("tGqYtWfsAcXXbVWWcczbGDWqbGYqRzqzefeRfzsctRtW",(0xb4),1)))))()
end,
})
if(((1427*764+5)%81)==0x42)then end

SPiW8:Button({
Title=((_Sm[7]("VsfXbGtVXsfDDVbsbf",(0x15),4))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("AfAeADAYfezYcYWVbDXcbzGbztzfzqcszzWsctccWYWAGzGVGXGbYWYbYfVsesRces",(0xcb),4)) .. (_Sm[7]("zeAGfeARbqfXbqbqbqWcGsXYXWzVcezYcYcAWDWXWqecGcWXqzeDYbYfqXRqRXRXRX",(0xcb),4)) .. (_Sm[7]("XYzfzzAWfYbsfzWVbRXfzezsXbYqzbcXcAcARzWAWtWcGbGAYAGYYGRqYXVsRXRDeY",(0xcb),4)))))()
end,
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xe673) end

SPiW8:Button({
Title=((_Sm[7]("eRsffzqYAtXt",(0x48),6))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("tftetDtYDebYXYzVADfcAzcbbtbfbqXsbzzsXtXczYzAczcVcXcbWWWb",(0xab),4)) .. (_Sm[7]("VcbADAtRDAXXAAAXAbfzfsfzfzfzWtWcXWXDXcXGXYcVzzzYRzWzcbeX",(0xab),4)) .. (_Sm[7]("AbtctzfWDtDWDWDWzAzRcsfXbzbfbfWcXWXDXcXGXYcVzzzYRXWecWGD",(0xab),4)))))()
end,
})
if(((1668*2083+4)%69)==0x1c)then end

SPiW8:Button({
Title=((_Sm[7]("scDsbqVfDRXGtGDRcXfWfWGt",(0x9),6))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("GXXzzfcfzRcWWsGDWGYqGzGRRXYGeqRWeYqfDfqDVssbfsfXfDtVtGDeDfAz",(0x26),2)) .. (_Sm[7]("zAXWctctWeRGWWWWGGGGYzYARsYWRceftbtGeRqcsfscVRVXtAtRbYDfDWAR",(0x26),2)) .. (_Sm[7]("GzGGXRzccfccYRWXGARRseGcRXVDRAesebqDqqscsAVqVVtfbstVtcDRDfAR",(0x26),2)) .. (_Sm[7]("zAXXzXYYcfWXcYWAGzGeYtYAYAVVRcefqAqqDAqXsRVXVWtebetVDfDRDXzV",(0x26),2)))))()
end,
})
if(((3218*524+1)%71)==0x3f)then end

SPiW8:Button({
Title=((_Sm[7]("zeYAYAzGReYtcWeGqcWGezsW",(0x81),4))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("bsXVXeXqzGYqRfRzzezYccczzDcqzXWGWYWtXzGRWcGRbfGfWVYbcVWWRbRzYAYbRb",(0x89),5)) .. (_Sm[7]("XXbAbbWWbGcbzzcWzsccYqbRzVYYbDGeGDWVGqXWRYWfWXGWWfYGcqzWzfzzzVcc",(0x89),5)))))()
end,
})
SPiW8:Button({
Title=((_Sm[7]("VbtqftVqstXV",(0x4c),6))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("DYtfttDGDXqGeceYAYfzAc",(0x63),5)) .. (_Sm[7]("tsDADstttteXtftYfVVtAz",(0x63),5)) .. (_Sm[7]("DfttqRtWtXfsffDXsbtVtG",(0x63),5)))))()
end,
})
SPiW8:Button({
Title=((_Sm[7]("AtRWbsDDRWbqXYVtzXAfVYfqGGRAsX",(0xb8),3))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("eGsqseGWAbXDzDbXcGfDYttXYGbeVDsXGGGeDDVbtWeqAtcXeWWqqDbGeWXqctAGDXqtRtWbXWzefD",(0xc),3)) .. (_Sm[7]("sqqtbXcXRecDqcGGDqVDbXtGqVsqVXfGYqGDRGsWAqsDAXWGzDDteXsGzeAqGbzWsqYtRXYYqDWD",(0xc),3)))))()
end,
})
if(((583*1729+1)%44)==0x24)then end

SPiW8:Button({
Title=((_Sm[7]("DWfzfDftRqWARttqRfeAqqXDWAcq",(0x20),3))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("AzbcbbbXbDWXGRWsXbbAXVWRcXcszWcGzfzGcXczzVcqzVGsGtWVGqGRGzbDWcWzWRceRfRWzRzfzAcGcXcYce",(0xfd),5)) .. (_Sm[7]("sRXcXVbGGXbAXfbtbqWbXAbtcbzbRfcGcfzYzbczYXzYzqGtGtXbXqRtXbbYXqXsbfGYzWcWGVzDcDctcRzscW",(0xfd),5)) .. (_Sm[7]("tqGzcXWWGVcqWeWbGVGAWqztYzRYXzXeRfbYRWYWbVRzYDRWbXXsbGRtbcYYXebeYVzYcXzqGDYqzAzVRYRRRe",(0xfd),5)))))()
end,
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xe318) end

SPiW8:Button({
Title=((_Sm[7]("RzVRAYAYWGsAscfD",(0xf4),6))),
Callback=function()
(_Sm[11])(game:HttpGet(((_Sm[7]("eXqVqbqzsWsAVRtWVRDXqRsbVWfYbtXqXzXf",(0xc8),6)) .. (_Sm[7]("eseeqcsVqRVXVDtVVVqAAfDzftVzbbbsXtDG",(0xc8),6)) .. (_Sm[7]("RRqVeXqYsVVqeGesqtVXqGAGfsftbAbefXDW",(0xc8),6)) .. (_Sm[7]("GGYfRsRXRGesqVqbtssAfefztqXeXtXY",(0xc8),6)))))()
end,
})
if(((3851*2946+5)%81)>=0x51)then end

ANpU=game:GetService(((_Sm[7]("bczszeWGWsYbRY",(0x17),1))))
_Bfo=ANpU.LocalPlayer
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xc4cb) end

ugi=nil
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x1a8d) end

EnQ=((_Sm[7]("WRGcXARXetzR",(0x64),2)))
HhCaA=(0x2*0x2+0x1)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x2132) end

di0=(((0x1-0x1)==0x2))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x6ffe) end

_AXEy=(((1+1)==0x1))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xd896) end

N9cg=function()
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x9701) end
local QUepy={}
if(((2479*3077+4)%85)==0x1)then end
for _XWF,_qtA4 in ipairs(ANpU:GetPlayers())do
if _qtA4~=_Bfo then
table.insert(QUepy,_qtA4.Name)
end
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x3182) end
return QUepy
end
_jvdBx=function(_HH8)
if not _HH8 or not _HH8.Parent then return nil end
local TOBQ=_HH8.Character
if not TOBQ then return nil end
return TOBQ:FindFirstChild(((_Sm[7]("fttWDXAz",(0xb8),4)) .. (_Sm[7]("tYDsDGAf",(0xb8),4)) .. (_Sm[7]("AzDsDfDf",(0xb8),4)) .. (_Sm[7]("AWAeDtDf",(0xb8),4))))
end
R9wH=function(jsk2,flg4,_zmUv9)
if flg4==((_Sm[7]("bcbRYtXqXARc",(0xe1),6)))then
return jsk2*CFrame.new((0x0-0x0),(0x299-0x299),-_zmUv9)
elseif flg4==((_Sm[7]("RXRGDseeecAX",(0x73),6)))then
return jsk2*CFrame.new((0x2d2-0x2d2),((0+0x3f)-0x3f),_zmUv9)
elseif flg4==((_Sm[7]("fqVeGWbDGYYz",(0x5e),1)))then
return jsk2*CFrame.new(-_zmUv9,((0+0x239)-0x239),(0x123-0x123))
elseif flg4==((_Sm[7]("fYbWcRXVfbGf",(0x5),6)))then
return jsk2*CFrame.new(_zmUv9,((0+0x258)-0x258),(0x0-0x0))
elseif flg4==((_Sm[7]("bGYtWDztzVXq",(0x89),1)))then
return jsk2*CFrame.new((0x38-0x38),_zmUv9,((0+0x80)-0x80))
elseif flg4==((_Sm[7]("tsAWsVbDDRVz",(0xda),2)))then
return jsk2*CFrame.new((0xba-0xba),-_zmUv9,(0x336-0x336))
elseif flg4==((_Sm[7]("ftDDVeARXftD",(0xcc),2)))then
local aoeg=tick()*math.rad((0xe88-0xe10))
local zpo=jsk2.Position+Vector3.new(math.cos(aoeg)*_zmUv9,(0x18a-0x18a),math.sin(aoeg)*_zmUv9)
return CFrame.new(zpo,jsk2.Position)
end
return jsk2
end
_k2P=function()
if(((3512*2909+5)%64)>=0x40)then end
if not ugi or not ugi.Parent then return end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x789e) end
local ItFcc=_jvdBx(_Bfo)
local A1RD=_jvdBx(ugi)
if not ItFcc or not A1RD then return end
if(((2038*1190+6)%63)>=0x3f)then end
ItFcc.CFrame=R9wH(A1RD.CFrame,EnQ,HhCaA)
end
djPY=function()
if not ugi or not ugi.Parent then return end
local AIu=_jvdBx(_Bfo)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x7321) end
local _MZlMb=_jvdBx(ugi)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xdb1a) end
if not AIu or not _MZlMb then return end
_MZlMb.CFrame=R9wH(AIu.CFrame,EnQ,HhCaA)
end
_cRvyd=function(ZwEP)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x293e) end
local F7mi=N9cg()
if MEG then
pcall(function()MEG:SetValues(F7mi)end)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x94a3) end
pcall(function()MEG:Refresh(F7mi)end)
pcall(function()MEG:Refresh()end)
end
if not ZwEP then
_t9NZp:Notify({
Title=((_Sm[7]("bRGDYfzDzeXXRXzqbYqVAetc",(0x88),1))),
Content=(_Sm[9])({15,1,11,1,9,15,2,2,2},{((_Sm[7]("YXRAcfzRscAGzXWesezV",(0x2),3))),((_Sm[7]("bWYXtqzqcReGDfzsXXYq",(0x1c),3)))},F7mi),
Icon=((_Sm[7]("YtYfGGWccWXRsesVGDYA",(0x3e),3))),
Duration=(0x2e6-0x2e3),
})
end
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xd268) end

V2Vn=_eux:Tab({Title=((_Sm[7]("efVtDDqqfRbV",(0xe7),4))),Icon=((_Sm[7]("qAqteteAecebqsezeRVV",(0xc2),5)))})
if(((3328*2229+2)%50)==0x29)then end

MEG=V2Vn:Dropdown({
Title=((_Sm[7]("RbVAfcRtDRfYGVszcDcWADsb",(0x49),3))),
Desc=((_Sm[7]("sftctqsVtXqADtqR",(0x17),5)) .. (_Sm[7]("tRsRftADscVRVGDY",(0x17),5)) .. (_Sm[7]("DttRsRDYAWDXqWVY",(0x17),5)) .. (_Sm[7]("sXtDAqseAWeX",(0x17),5))),
Values=N9cg(),
Value=nil,
Callback=function(vOt)
if vOt and vOt~=""then
ugi=ANpU:FindFirstChild(vOt)
else
ugi=nil
end
end,
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc3ec) end

V2Vn:Button({
Title=((_Sm[7]("bsYtczXe",(0x63),4)) .. (_Sm[7]("GqcWbzYb",(0x63),4)) .. (_Sm[7]("cYbfWVWe",(0x63),4)) .. (_Sm[7]("bsYtGzbY",(0x63),4)) .. (_Sm[7]("WAWt",(0x63),4))),
Desc=((_Sm[7]("RRVReRetsAcXqGWYWqWs",(0xa3),3)) .. (_Sm[7]("AbqzVRqsfVYXzbtbGezt",(0xa3),3)) .. (_Sm[7]("WzzYcXqeWDzYbbcGWfGA",(0xa3),3))),
Callback=function()
_cRvyd(((2<1)))
end,
})
V2Vn:Dropdown({
Title=((_Sm[7]("YsDetWRtDtVceVDbVzqVAGfq",(0xc7),4))),
Desc=((_Sm[7]("GDcRqfccWVVDRDqztc",(0x90),6)) .. (_Sm[7]("zGYsqDRVRsVqeGRXtY",(0x90),6)) .. (_Sm[7]("zVWsqbWqYVVseVRXtY",(0x90),6)) .. (_Sm[7]("YbeeVVYsqctc",(0x90),6))),
Values={((_Sm[7]("bVbRtzzGcbAV",(0xb0),2))),((_Sm[7]("XYRYYRcGGzXb",(0x77),1))),((_Sm[7]("RGVetAeXVbts",(0xde),4))),((_Sm[7]("GcctbcGGbWXA",(0x5f),5))),((_Sm[7]("fDXRDAcXXsAG",(0xa7),2))),((_Sm[7]("etADDqVqtsAb",(0xe),5))),((_Sm[7]("fYesGeXDGYWG",(0x59),1)))},
Value=((_Sm[7]("tettXXtAtcce",(0x2c),6))),
Callback=function(hzVlk)
EnQ=hzVlk
end,
})
V2Vn:Slider({
Title=((_Sm[7]("WefcGXYtzbYf",(0x96),3))),
Desc=((_Sm[7]("XqRWetzsRsGGcWsDstWGVXqVYs",(0x2e),2)) .. (_Sm[7]("YbXARGYczWYceDWeseRGGbVDVz",(0x2e),2)) .. (_Sm[7]("ccGfXGYYGccqqWeGWfRReYGYsq",(0x2e),2))),
Step=(0x18e-0x18d),
Value={Min=(0x166-0x165),Max=(0xd0-0x6c),Default=(0x14-0xf)},
Callback=function(sRI)
HhCaA=sRI
end,
})
V2Vn:Toggle({
Title=((_Sm[7]("sfXVDYVWzfzRtGXGbbAf",(0xad),2)) .. (_Sm[7]("DcDWVDffzqtfGcqGXqWA",(0xad),2)) .. (_Sm[7]("zRbWfzVcfzXttRzccYAX",(0xad),2))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_BnX)
if _BnX and di0 then return end
di0=_BnX
if _BnX then
task.spawn(function()
while di0 do
_k2P()
task.wait((0xbc-0xbc))
end
end)
end
end,
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xc34a) end

V2Vn:Button({
Title=((_Sm[7]("qYDqteVztAVbtbsf",(0xf8),1)) .. (_Sm[7]("fzectWfsYAYsttqb",(0xf8),1)) .. (_Sm[7]("DeebDfAsstVRVYfb",(0xf8),1)) .. (_Sm[7]("AqtVeAfVtqYt",(0xf8),1))),
Desc="",
Callback=function()
if not ugi or not ugi.Parent then
_t9NZp:Notify({
Title=((_Sm[7]("VsbqfbVYzWzbDeceXfDYcWzAARzczb",(0x14),4))),
Content=((_Sm[7]("YAzYtVesDRtDsXVV",(0xe4),1)) .. (_Sm[7]("bfYffRtYVGDAAYDD",(0xe4),1)) .. (_Sm[7]("zYbAqVAXfVsbAYeD",(0xe4),1))),
Icon=((_Sm[7]("GzGXWqWtWWRbReRWccRsRWYbRbRV",(0xa7),5))),
Duration=(0x293-0x290),
})
return
end
if not _jvdBx(ugi)then
_t9NZp:Notify({
Title=((_Sm[7]("DRGWDGYcRADVXVXVsXqRqzsR",(0xae),3))),
Content=((_Sm[7]("DVfDWtXDbcYe",(0xfe),6)) .. (_Sm[7]("bsbVWVXefYYe",(0xfe),6)) .. (_Sm[7]("DXDYWVfzzGGY",(0xfe),6)) .. (_Sm[7]("DDfqWtbbzsGR",(0xfe),6)) .. (_Sm[7]("fYDYWAfXXfYq",(0xfe),6))),
Icon=((_Sm[7]("RGetqsqRqfsVsVsRAWVGVftVVcVY",(0x6d),4))),
Duration=(0x8c-0x89),
})
return
end
_k2P()
_t9NZp:Notify({
Title=((_Sm[7]("XWWXGsbAYWYbbeYcRecbGeWb",(0x42),5))),
Content=((_Sm[7]("AbAGeWYGtXVzfY",(0xdf),3)) .. (_Sm[7]("sGbccRRbVWYcDb",(0xdf),3)) .. (_Sm[7]("YGtGRzXcAzGRsz",(0xdf),3)) .. (_Sm[7]("AbcGzYYGbbRbDY",(0xdf),3)) .. (_Sm[7]("VRAbYWRcbc",(0xdf),3))),
Icon=((_Sm[7]("sfVAVcVRtcbbDfDfAfDRARfW",(0x19),2))),
Duration=(0x2*0x1+0x0),
})
end,
})
if(((2048*3900+3)%11)==0x8)then end

V2Vn:Toggle({
Title=((_Sm[7]("ReDWsfeDfefbqAAADqVe",(0xe4),2)) .. (_Sm[7]("tYVWRGVWDAqqztYADzbR",(0xe4),2)) .. (_Sm[7]("fbscsWeDtffqqfftbfVs",(0xe4),2))),
Desc=((_Sm[7]("sqfftesVDYqVDXsDeADWeWst",(0x17),5))),
Value=((0x0==0x1)),
Callback=function(_scX)
if _scX and _AXEy then return end
_AXEy=_scX
if _scX then
task.spawn(function()
while _AXEy do
djPY()
task.wait((0x2a9-0x2a9))
end
end)
end
end,
})
V2Vn:Button({
Title=((_Sm[7]("WWXXbsRAXWXbRszcXeYczAzAstDzqX",(0xea),5)) .. (_Sm[7]("cVbcWtcRXcRcXebqRbbzzeYscVcezV",(0xea),5))),
Desc=((_Sm[7]("VcfVzWDVzsXf",(0x26),4)) .. (_Sm[7]("tDXVbtDqXfcG",(0x26),4)) .. (_Sm[7]("tsbbzstzbscz",(0x26),4))),
Callback=function()
if not ugi or not ugi.Parent then
_t9NZp:Notify({
Title=((_Sm[7]("ceWRRzztWzWYzsWzXfGWcAXWGfbqXz",(0xd3),5))),
Content=((_Sm[7]("sfADAsVXXY",(0xb),4)) .. (_Sm[7]("bfscXXXDVG",(0xb),4)) .. (_Sm[7]("btAcVsbVfD",(0xb),4)) .. (_Sm[7]("sXftXsVfXD",(0xb),4)) .. (_Sm[7]("AAsRAcAb",(0xb),4))),
Icon=((_Sm[7]("XeXVcfczcAcscYzzYqzbzzzAcsWX",(0x8c),5))),
Duration=(0xf7-0xf4),
})
return
end
if not _jvdBx(ugi)then
_t9NZp:Notify({
Title=((_Sm[7]("ffqAstAqsteAXbYWGbXVYfYf",(0xb6),5))),
Content=((_Sm[7]("GqzbXYWcbzzeWVzRcfRY",(0xe3),5)) .. (_Sm[7]("XbbDGDXecXWszGzWRbzX",(0xe3),5)) .. (_Sm[7]("XfGDzWztWsbecAWXXfzX",(0xe3),5))),
Icon=((_Sm[7]("szccXGVWVRbzGqfeXVRsDDYtbAXf",(0x2f),3))),
Duration=((3+0xc5)-0xc5),
})
return
end
djPY()
_t9NZp:Notify({
Title=((_Sm[7]("fWfeGtbbbXReXtXWeYWYRVst",(0xb7),6))),
Content=((_Sm[7]("RDADtssRDcfcWXbqffqeffYRRRVGDccAqVAVbqYXWYVbRR",(0x5e),3)) .. (_Sm[7]("fVbsDXeYzzXRGDctcDcqDWecWbDzbqGfAezfXWXYqGec",(0x5e),3))),
Icon=((_Sm[7]("RVRtRReceRYssVVVVVtctctY",(0xc),6))),
Duration=(0x35e-0x35c),
})
end,
})
ZVfI=game:GetService(((_Sm[7]("VVVctRtsAqDGbe",(0x28),2))))
bmQU5=""
_VR4BS=((_Sm[7]("YWRtAAsAtcfWtAVbXXfeAecD",(0x29),6)))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x22e7) end

_vAN=(((1+1)==0x1))
if(((903*1536+5)%84)==0x3)then end

_qQq=((0+0x154)-0x154)
if(((3560*922+5)%97)>=0x61)then end

A1jTd=(0x0-0x0)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x3bb3) end

_zYZGw=function()
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xe031) end
local MGO=ZVfI.LocalPlayer and ZVfI.LocalPlayer.Character
return MGO and MGO:FindFirstChild(((_Sm[7]("cYbAXGbW",(0x3),5)) .. (_Sm[7]("XbXWXXbX",(0x3),5)) .. (_Sm[7]("ztXWXRXX",(0x3),5)) .. (_Sm[7]("zAXsbsXX",(0x3),5))))
end
qd31=function(_fDScM)
if not _fDScM or _fDScM==""then return nil end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x4c7d) end
local nL6,dFx6t=pcall(function()
local mat=(_Sm[11])(((_Sm[7]("AeWbceqXbe",(0x58),3)) .. (_Sm[7]("AeRcWVtGtq",(0x58),3)) .. (_Sm[7]("zqfGzqXXcq",(0x58),3)) .. (_Sm[7]("fDVbRq",(0x58),3))).._fDScM..((_Sm[7]("Xf",(0x9f),5))))
return mat and mat()
end)
if nL6 and typeof(dFx6t)==((_Sm[7]("ccczWGWVRAee",(0xb5),2)))then return dFx6t end
local _xDZ={}
for r7lNj in string.gmatch(_fDScM,((_Sm[7]("cWbXWRcWGtYtYDcVRXYARReY",(0xc5),2))))do
_xDZ[#_xDZ+(0x1d-0x1c)]=tonumber(r7lNj)
end
if#_xDZ>=((3+0x1f8)-0x1f8)then
return CFrame.new(_xDZ[(0xd5-0xd4)],_xDZ[(0x119-0x117)],_xDZ[((3+0x33a)-0x33a)])
end
if(((3542*854+6)%69)==0x25)then end
return nil
end
_aew=function(_XSsd)
local Cmojy=_zYZGw()
if(((1165*315+6)%71)==0x20)then end
if not Cmojy then return(((0x1-0x1)==0x2))end
local c2E1=qd31(bmQU5)
if not c2E1 then return(((0x1-0x1)==0x2))end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x7257) end
if _VR4BS==((_Sm[7]("AcAezXfYbGWsqDbecVYfcGWWeq",(0xdb),6)))and not _XSsd then
A1jTd=(_Sm[9])({11,1,15,1,8},{(0x1c7-0x1c6)},A1jTd)
local _Lo1Y,bGq6=A1jTd,Cmojy.CFrame
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x17be) end
task.spawn(function()
for bUdh=(0x17d-0x17c),(0x2d0-0x2b2)do
if A1jTd~=_Lo1Y then return end
local KXi=_zYZGw()
if not KXi then return end
KXi.CFrame=bGq6:Lerp(c2E1,bUdh/(0x1c2-0x1a4))
task.wait()
end
end)
else
if(((816*1301+5)%20)==0x3)then end
Cmojy.CFrame=c2E1
end
if(((3667*3840+4)%65)>=0x41)then end
return((not(0x1==0x0)))
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x6e04) end

_sXCXn=function()
_qQq=(_Sm[9])({11,1,15,1,8},{(0x34d-0x34c)},_qQq)
local EmFbG=_qQq
task.spawn(function()
while _vAN and _qQq==EmFbG do
_aew(((1<2)))
task.wait((0x0-0x0))
end
end)
end
if(((504*2552+4)%39)==0x17)then end

_Pjhaf=function(_HxW)
if setclipboard then setclipboard(_HxW)
elseif toclipboard then toclipboard(_HxW)end
end
T3L=_eux:Tab({
Title=((_Sm[7]("YfVttARDteDYeAVVDtqefYbs",(0xc8),4))),
Icon=((_Sm[7]("XWbeXecscDcfcfcR",(0x8a),5))),
})
T3L:Code({
Title=((_Sm[7]("cbzeAezcXzfbYsYzbbGbWVzs",(0x72),2))),
Code=((_Sm[7]("fRftfRAzssDXAzAsfXXbbbbtGzcGbqbbbXbXcscVcGzecVzqRYbYzszAcAzeGGWRGGWfXWYfGXWtWfWGWRRtRYWD",(0x72),5)) .. (_Sm[7]("fffzAADRAGfcfssGtVccbbXAXXXtWYGAWbzAztzGcGctcVRGcYzbcGYRsqAeqDDYsDsDDteRscbezWbVbecGcz",(0x72),5)))
})
if(((4076*3646+4)%82)==0x3e)then end

Ex6=T3L:Section({
Title=((_Sm[7]("eYVRYGsRsseV",(0x10),2))),
Opened=(((2-1)==0x1)),
})
jZz=Ex6:Input({
Title=((_Sm[7]("AYVGqVXbRRGsXqYWRYbGWbYs",(0x3b),5))),
Desc=((_Sm[7]("DXzVftYGWscXWGRAcDWXGzcqRRXeRqWbDGWD",(0x54),3)) .. (_Sm[7]("AbcWVeADfXDWAqfDebDWzeeDfVWDDGYRte",(0x54),3))),
Value="",
Placeholder=((_Sm[7]("ftVVeqAs",(0x36),5)) .. (_Sm[7]("VAeRzzcA",(0x36),5)) .. (_Sm[7]("zecGzAzf",(0x36),5)) .. (_Sm[7]("zDzqzzcD",(0x36),5)) .. (_Sm[7]("zecG",(0x36),5))),
Callback=function(Ktz)
bmQU5=Ktz
end,
})
Ex6:Button({
Title=((_Sm[7]("tsDAXXVWfGcsDbAeGsXscfYb",(0xf3),6))),
Desc="",
Callback=function()
if _aew()then
_t9NZp:Notify({Title=((_Sm[7]("DttbzWAeAqWbAWftYAzAWcRW",(0xdf),6))),Content=bmQU5,Icon=((_Sm[7]("GYGYYAYGYz",(0x3d),4))),Duration=(0x36-0x34)})
else
_t9NZp:Notify({Title=((_Sm[7]("qctbAXsDXVXfVbfYfAttfGXq",(0xfb),4))),Content=((_Sm[7]("eVGsGqqYWzGeVXqtqDDf",(0x88),6)) .. (_Sm[7]("GzqAcfGXsbGcRqtssVqt",(0x88),6)) .. (_Sm[7]("tYDbDeccYbVeGRqctzRc",(0x88),6)) .. (_Sm[7]("DfAeAcAsffbXfGXsXR",(0x88),6))),Icon=((_Sm[7]("ss",(0x4d),6))),Duration=(0x3*0x1+0x1)})
end
end,
})
if(((2819*3270+4)%13)==0xa)then end

Ex6:Toggle({
Title=((_Sm[7]("fzbssefeDcVzfAXYtWXebVAV",(0xb0),2))),
Desc="",
Value=((2<1)),
Callback=function(_C6Sb)
_vAN=_C6Sb
if _C6Sb then
_sXCXn()
else
_qQq=(_Sm[9])({11,1,15,1,8},{(0x6c-0x6b)},_qQq)
end
end,
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x69e7) end

Ex6:Dropdown({
Title=((_Sm[7]("sqRcGXststYGVqDAesAAfAqt",(0xfb),2))),
Desc="",
Values={((_Sm[7]("beGqcGXeYGGczqWYYRzcqXqG",(0x63),4))),((_Sm[7]("DcbWXfAXXXWbsRfYzRczbcGeWq",(0x3c),4)))},
Value=((_Sm[7]("XVYtGezVeeYYctYqescYsWVe",(0x76),4))),
Callback=function(TFGt)
_VR4BS=TFGt
end,
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x1107) end

Ex6:Button({
Title=((_Sm[7]("VXAWXGffDscbAXbXGV",(0x9),6)) .. (_Sm[7]("sGtRXYDqAfcbAXAYGV",(0x9),6))),
Desc="",
Callback=function()
local o7Unu=_zYZGw()
if not o7Unu then return end
local _TkAY=o7Unu.Position
local wCiA3=string.format(((_Sm[7]("qDqqqsYV",(0x36),4)) .. (_Sm[7]("eYqRqRqc",(0x36),4)) .. (_Sm[7]("ebGXqbsX",(0x36),4)) .. (_Sm[7]("qDqqqsYV",(0x36),4))),_TkAY.X,_TkAY.Y,_TkAY.Z)
_Pjhaf(wCiA3)
jZz:Set(wCiA3)
_t9NZp:Notify({Title=((_Sm[7]("cGbRDfsRtWzDzseGXDDsWz",(0x6b),3)) .. (_Sm[7]("zXVAWXqcztcAbcsAffzG",(0x6b),3))),Content=wCiA3,Icon=((_Sm[7]("RReRqfsz",(0x6b),2))),Duration=(0x2da-0x2d7)})
end,
})
_eAo=game:GetService(((_Sm[7]("RbRfYRRbqqqDsX",(0x4a),1))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x3d64) end

AObOh=game:GetService(((_Sm[7]("sqVeVssGVVVGstqGVbsbVssbDzDYtz",(0x4d),5))))
m20Al={
[((_Sm[7]("fcqbsGfessVfAXeVsYAtqtWAXRRcRq",(0x2f),5)))]={
Idle=(0xe2398aa*0x2+0x872a57d),Idle2=(0x57396e068-0x54edd02ec),Idle3=(0x5268796*0x2+0x2a7b4ac6),
Walk=(0x5bd0f1f00-0x5985524a0),Run=(0xa9305c3*0x2+0xf93dddc),Jump=(0xa*0x3ac3047+0x7),
Fall=((616157476+0x17b)-0x17b),Swim=(0x24b9f14f-0x25a),SwimIdle=(0x1a*0x1699d1d+0xd),Climb=((616156119+0x35c)-0x35c),
},
[((_Sm[7]("fGAVAReWftcGWVAfecbVAXAXcDebsf",(0x86),3)))]={
Idle=(0x11*0x24cea45+0x3),Idle2=(0xe6d1efb*0x2+0xa41544f),Idle3=(0x1384bef2*0x2+0xdd12045),
Walk=(0x1fc671b6e-0x1d54b7bc8),Run=(0x3aa95e660-0x3837a521c),Jump=(0x558c4c022-0x531a92fac),
Fall=(0xcab6a5f*0x2+0xdc4b2d8),Swim=(0x44704967c-0x41fe8fed3),SwimIdle=(0x50a8f64d5-0x4e373c6a0),Climb=(0x271b82e0-0x29),
},
[((_Sm[7]("bcGzWqXc",(0x6d),4)) .. (_Sm[7]("GbWYXfWA",(0x6d),4)) .. (_Sm[7]("cfXqRqGb",(0x6d),4)) .. (_Sm[7]("bzYsWeXc",(0x6d),4)) .. (_Sm[7]("YDRq",(0x6d),4)))]={
Idle=(0xefdea6f*0x2+0x6bcedb5),Idle2=(0x193f0963d-0x16f37ce66),Idle3=(0x4bdfb2b61-0x48933081a),
Walk=(0x732c18c*0x2+0x16535b4a),Run=(0x2b9b76a36-0x294fe9a84),Jump=(0x50543d7d5-0x4e08b0c2e),
Fall=(0x104930ec*0x2+0x4265c59),Swim=(0xf265d2e*0x2+0x66c1aea),SwimIdle=(0x11331a9e*0x2+0x252a44f),Climb=(0x34c98b811-0x327dffdfa),
},
[((_Sm[7]("tfztXDDsWezcADWDzWfsWzzbbVYqYG",(0x28),4)))]={
Idle=(0x152d06c9*0x2+0x1e9b256),Idle2=(0x5e0fff47a-0x5b4bc310d),Idle3=(0x4*0xd31d478+0x0),
Walk=(0x503add672-0x4d76a0cd8),Run=(0x31cc3d994-0x2f080149a),Jump=(0x2c43c2e9-0x173),
Fall=((742637151+0x103)-0x103),Swim=(0x6ea970220-0x6be533bac),SwimIdle=(0x588791880-0x55c354fbc),Climb=(0xae46d5f*0x2+0x167ae29b),
},
[((_Sm[7]("tAYDAsReqVqfRssRWbtRYRzGqbWXXY",(0xf),3)))]={
Idle=((616006778+0x124)-0x124),Idle2=(0x24b78ac8-0x131),Idle3=(0x34dc73b4-0x276),
Walk=(0x9*0x41466d8+0x8),Run=(0x24b792e1-0x53),Jump=(0x19*0x177fb65+0xb),
Fall=(0x529c01d*0x2+0x1a6400ad),Swim=(0x2b9a0342f-0x294e89d3a),SwimIdle=(0x10*0x24b79aa+0x5),Climb=(0x7ac747d*0x2+0x155e8f87),
},
[((_Sm[7]("RYfDbzDetcAfczYReeGWbfRGGqzbbA",(0x17),3)))]={
Idle=(0x1f30f43*0x2+0x20d361d0),Idle2=(0x24b98822-0x153),Idle3=(0x34dcdb91-0x2ff),
Walk=(0xe*0x29f8bc9+0x3),Run=(0x24b991e3-0x1d3),Jump=(0x24b98c48-0x18d),
Fall=((616134815+0x30f)-0x30f),Swim=((616143378+0x382)-0x382),SwimIdle=(0xede9d8*0x2+0x22ddcbd4),Climb=(0xe8a4a2a*0x2+0x7a4df86),
},
[((_Sm[7]("fqeqVAAVsX",(0xb4),5)) .. (_Sm[7]("qtfbssVfAG",(0xb4),5)) .. (_Sm[7]("qYVXAXqRVV",(0xb4),5)) .. (_Sm[7]("fqqGec",(0xb4),5)))]={
Idle=((1083445855+0x68)-0x68),Idle2=(0x14*0x33a9b5c+0x6),Idle3=((1088037547+0x7d)-0x7d),
Walk=(0x1fc8dd84*0x2+0x102c502),Run=((1083462077+0x219)-0x219),Jump=(0x81286ef00-0x7d1f2b788),
Fall=(0x1adc098*0x2+0x3d388853),Swim=((1083464683+0x115)-0x115),SwimIdle=(0xc*0x561b355+0x7),Climb=((1083439238+0x2f3)-0x2f3),
},
[((_Sm[7]("YYYYXWWGRczRRDqzWARcVtGcqYteYY",(0x23),2)))]={
Idle=(0x2ea93777-0xdd),Idle2=(0x20*0x1754a39+0x8),Idle3=(0x3a78274b-0x2a7),
Walk=(0x2ea93f7c-0x1ab),Run=(0x117f763f8-0xe94e28a4),Jump=(0x603d2d1ac-0x5d5298580),
Fall=(0x6be77ac13-0x68fce623c),Swim=((782844582+0x114)-0x114),SwimIdle=(0x1662f722*0x2+0x1e356be),Climb=(0x1d*0x19be7b8+0x5),
},
[((_Sm[7]("cRWRVqqeRstYqbeVAfsWtfbVtfAsXY",(0x3f),6)))]={
Idle=(0x363d95b3-0x34f),Idle2=(0x4730ea65e-0x43cd0fff8),Idle3=(0xed51ef4*0x2+0x1f0b64d7),
Walk=((910034870+0x2e)-0x2e),Run=(0x54c0b075b-0x515cd25c8),Jump=((910016857+0x1fa)-0x1fa),
Fall=(0x20*0x1b1ec37+0x16),Swim=((910028158+0x16c)-0x16c),SwimIdle=(0xf6bc73e*0x2+0x176669cd),Climb=(0x28*0x15b22fd+0x25),
},
[((_Sm[7]("cRbfYXztWYXqGGqffXGfRRGqVWfAeX",(0x68),3)))]={
Idle=(0x11*0x2f6cf08+0x3),Idle2=(0x149007bf*0x2+0x943ba4a),Idle3=(0x1608268d*0x2+0x9a6512d),
Walk=(0x7df999080-0x7ad35b9b0),Run=((845386501+0x23)-0x23),Jump=(0x9*0x5994e96+0x4),
Fall=((845396048+0x278)-0x278),Swim=(0x7ad3477a2-0x77ad0a914),SwimIdle=((845403127+0x35)-0x35),Climb=((845392038+0x81)-0x81),
},
[((_Sm[7]("RfecWGXYcsAs",(0x13),3)) .. (_Sm[7]("WDqXsGGGAqAs",(0x13),3)) .. (_Sm[7]("VAYXWGtWfqcs",(0x13),3)) .. (_Sm[7]("XYqqcs",(0x13),3)))]={
Idle=(0x24b91ce5-0x26),Idle2=((616113536+0x192)-0x192),Idle3=((885535855+0x261)-0x261),
Walk=(0x24b949bc-0x20d),Run=(0x52a0b37d0-0x50552047c),Jump=(0x24b92ff9-0x2ac),
Fall=(0xf30e066*0x2+0x6574f15),Swim=(0x673b0c1*0x2+0x17d1dabe),SwimIdle=(0x24b94320-0x103),Climb=(0x16f3a1e14-0x14a811b12),
},
[((_Sm[7]("DYsfsVfAVRWsbYGtRXzVzVXqRbXWbA",(0x39),1)))]={
Idle=(0x25*0x1beb5a2+0x13),Idle2=(0x40908e24-0x2a7),Idle3=(0xccb9963*0x2+0x27f1bb0e),
Walk=(0x23*0x1d83a70+0x13),Run=(0x409093c4-0x92),Jump=(0x4cabb88b8-0x48a2aed50),
Fall=(0x104de25c*0x2+0x1ff46263),Swim=(0x20*0x204854f+0x1f),SwimIdle=(0x4090b86a-0x32c),Climb=((1083182000+0x1ab)-0x1ab),
},
[((_Sm[7]("bWGtRqbtYAGVcGGRRzzbGbRszVWRWD",(0x49),5)))]={
Idle=((707742142+0x251)-0x251),Idle2=(0x54620c460-0x51befbe3d),Idle3=(0x14*0x2a396ed+0x0),
Walk=(0x27*0x114f72d+0x2),Run=(0x2a311ccd-0x60),Jump=(0x2a30ff46-0x1c8),
Fall=(0x2a30a01c-0x48),Swim=((707876443+0x220)-0x220),SwimIdle=(0xd4560f9*0x2+0xfa6dbb9),Climb=(0x82d5394*0x2+0x19d5ea60),
},
[((_Sm[7]("ARAYDAVVzsVDVtVfVe",(0x91),3)) .. (_Sm[7]("cYcRDAssAVWDWAfDVe",(0x91),3)))]={
Idle=(0xe*0x3cbca48+0x6),Idle2=(0xc0dd500*0x2+0x1d099455),Idle3=(0x1a6b3bdc*0x2+0x99d1397),
Walk=(0x66f840a77-0x63a5ebfce),Run=((891636393+0x12a)-0x12a),Jump=(0x3e57028*0x2+0x2d5a47b2),
Fall=((891617961+0x1c4)-0x1c4),Swim=(0x27*0x15cdadb+0x15),SwimIdle=((891663592+0x340)-0x340),Climb=(0x3524e1090-0x31d292f87),
},
[((_Sm[7]("AYAYqWtGfcsRfDXztAXcXYDXXeXXAR",(0xa3),2)))]={
Idle=(0x15708a1b*0x2+0x1def17c),Idle2=(0x45ec0e5e2-0x43200dcb0),Idle3=(0x1693e4fe*0x2+0x7a01a69),
Walk=(0x2cc0172f-0x292),Run=(0x14*0x23ccd72+0x12),Jump=((750782230+0x2af)-0x2af),
Fall=(0x37efff268-0x3523ff316),Swim=(0x5b38c79*0x2+0x2158f751),SwimIdle=((750785176+0x2c5)-0x2c5),Climb=((750779899+0x2ce)-0x2ce),
},
[((_Sm[7]("XGsVtRbWqtRGsVAfzczqfcVXXtqXtf",(0x26),3)))]={
Idle=(0x27321f19-0x1ac),Idle2=(0x9*0x45adad6+0x1),Idle3=(0x34c7a5a7-0x77),
Walk=((657552124+0x36)-0x36),Run=(0x12936c2c*0x2+0x20acb5c),Jump=(0x273e88af-0x1c5),
Fall=(0x4224afda6-0x3fb18ce54),Swim=(0x540f70*0x2+0x26897507),SwimIdle=(0x2731880e-0x1a7),Climb=(0xb08573*0x2+0x25dcbee7),
},
}
if(((3300*2889+1)%75)>=0x4b)then end

_yMF={
((_Sm[7]("YDXVzfsWfWzGRczfRVWeYsGXfYRcVR",(0x9e),3))),((_Sm[7]("sXDtbcVDzszstfzfbYDtzWbzADWVWR",(0xa),4))),((_Sm[7]("bWcYYVze",(0x72),2)) .. (_Sm[7]("cfXtGfYG",(0x72),2)) .. (_Sm[7]("WXYYXzWW",(0x72),2)) .. (_Sm[7]("bWcGYcXR",(0x72),2)) .. (_Sm[7]("RzRz",(0x72),2))),((_Sm[7]("tWqqsYAcRDRscYWtYXGVcVzqYbbWfA",(0x49),1))),
((_Sm[7]("stVtXAfDDfcVfGAbWWXYzYYbcfXAeV",(0xda),6))),((_Sm[7]("zfRcYqcfRqeWWAsAeGGVsceXYttstY",(0x89),4))),((_Sm[7]("qWRDGAVt",(0xa8),6)) .. (_Sm[7]("YesAWARe",(0xa8),6)) .. (_Sm[7]("GWWfscec",(0xa8),6)) .. (_Sm[7]("qXRbGzVA",(0xa8),6)) .. (_Sm[7]("WcGc",(0xa8),6))),((_Sm[7]("WqWqARzeWYbsWbYGXXWYefzYRqqVWq",(0x50),2))),
((_Sm[7]("fezbcRfRcfWYbRYRGAXWRtGszGecqf",(0x52),4))),((_Sm[7]("ffbfYXWbzzeAGeccqRWbWWVGqGRWDX",(0x87),6))),((_Sm[7]("WXYDqcWsRWVf",(0xa8),6)) .. (_Sm[7]("zAWAqGYYGqVf",(0xa8),6)) .. (_Sm[7]("GGcRqcYDGeVt",(0xa8),6)) .. (_Sm[7]("WsGsVt",(0xa8),6))),((_Sm[7]("YfYfXDWARtzbYYqVcRRqRbGDetVWYf",(0x2a),2))),
((_Sm[7]("tsstqRXbWbYccVWVXtWbcAzYYGffAc",(0x4e),1))),((_Sm[7]("WYVfGReRtR",(0x8d),6)) .. (_Sm[7]("scYfYXtAqt",(0x8d),6)) .. (_Sm[7]("eqYVVReXRt",(0x8d),6)) .. (_Sm[7]("GGYGtR",(0x8d),6))),((_Sm[7]("zGcGqRRYYeVWeARqDDqeqGfstcDsbW",(0x51),6))),((_Sm[7]("scARbGVYbDbstGzGXtDzcsXeAcWXGD",(0x10),4))),
}
_iyrvM={
Idle=(0x16b2eda78-0x14ceaf2ee),Idle2=((507766951+0x6f)-0x6f),Idle3=(0x102e9e8*0x2+0x1c3e13ba),
Walk=(0x7fef87c*0x2+0xe46222a),Run=(0x57c396e*0x2+0x134b78c6),Jump=(0xca99133*0x2+0x4f0bea2),
Fall=((507767968+0x1e7)-0x1e7),Swim=(0x351777e*0x2+0x17a13fc5),SwimIdle=(0x12ea9d38a-0x11065a4c9),Climb=(0x36db0c6dc-0x34f6ce350),
}
GctV={
idle=((_Sm[7]("DAteVGtX",(0x9b),4))),walk=((_Sm[7]("AXAtDYAt",(0xbc),4))),run=((_Sm[7]("RzGeWW",(0x2a),5))),jump=((_Sm[7]("WsXWzXzc",(0x8),4))),
fall=((_Sm[7]("sWqAqeqD",(0x6e),4))),swim=((_Sm[7]("YzYReAYc",(0x5f),6))),swimidle=((_Sm[7]("ccWcWWczYfYWeVYb",(0x62),6))),climb=((_Sm[7]("qDVRVXsesb",(0xd3),5))),
}
_Ws8=nil
ozi=nil
_er1V=function()
if(((1191*3050+3)%44)==0x17)then end
local _x1Xl=_eAo.LocalPlayer and _eAo.LocalPlayer.Character
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x5cd5) end
local IDRj=_x1Xl and _x1Xl:FindFirstChild(((_Sm[7]("cbDsszcDqWDfWW",(0x27),3))))
if(((3814*3979+6)%65)>=0x41)then end
if IDRj~=_Ws8 then
_Ws8=IDRj
ozi=nil
end
return IDRj
end
if(((3920*2982+4)%64)>=0x40)then end

Csa0i=function()
local GlfQ=_eAo.LocalPlayer and _eAo.LocalPlayer.Character
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xaa53) end
local _LXz=GlfQ and GlfQ:FindFirstChildOfClass(((_Sm[7]("DYAeAqAXfGfbffzc",(0x5),2))))
return _LXz and _LXz:FindFirstChildOfClass(((_Sm[7]("bYzWGWWDRzRzYYeA",(0x23),1)))),_LXz
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x934f) end

wVSMB=function()
if(((3084*496+6)%11)==0x6)then end
local cOx1,_lgTz=Csa0i()
return _lgTz and _lgTz.RigType==Enum.HumanoidRigType.R6
end
tiXa=function(yYPkL,hQH)
local eNntb,LR4O={},yYPkL
while LR4O and LR4O~=hQH do
table.insert(eNntb,(0x22c-0x22b),LR4O.Name)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x7f4e) end
LR4O=LR4O.Parent
end
return table.concat(eNntb,((_Sm[7]("cz",(0xb7),3))))
end
_IY2g=function(_Q9x5w,_zG8Lq)
local Ku4Q7=_Q9x5w
for MOg in string.gmatch(_zG8Lq,((_Sm[7]("qfqfAXqYAc",(0xd8),5))))do
Ku4Q7=Ku4Q7 and Ku4Q7:FindFirstChild(MOg)
if not Ku4Q7 then return nil end
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xdf94) end
return Ku4Q7
end
if(((1794*1837+2)%90)==0x1d)then end

vSC=function()
if ozi then return((1<2))end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xc25c) end
local gNGvR=_er1V()
if(((1355*574+5)%20)>=0x14)then end
if not gNGvR then return((0x0==0x1))end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xe6c8) end
ozi={}
for edI,UTJPZ in ipairs(gNGvR:GetDescendants())do
if UTJPZ:IsA(((_Sm[7]("RGGDGRYeRqYVRVRsRb",(0x3a),4))))then
ozi[tiXa(UTJPZ,gNGvR)]=UTJPZ.AnimationId
end
end
return(((2-1)==0x1))
end
oRuLv=function()
if(((2985*1504+5)%51)==0x1e)then end
if not ozi then return((0x0==0x1))end
local _qj5ie=_er1V()
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x598f) end
if not _qj5ie then return((0x0==0x1))end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x99d2) end
for _x2euT,e5c in pairs(ozi)do
local mZf2=_IY2g(_qj5ie,_x2euT)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x494c) end
if mZf2 and mZf2:IsA(((_Sm[7]("fGbfbzXYXtzXzYcWXb",(0xa0),6))))then
pcall(function()mZf2.AnimationId=e5c end)
end
end
return((not(0x1==0x0)))
end
if(((3028*401+4)%47)==0x28)then end

_VYrN=function(BQN,cUYK)
local _hme0=BQN.Parent
while _hme0 and _hme0~=cUYK do
local XgeBe=GctV[string.lower(_hme0.Name)]
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x93ad) end
if XgeBe then
if XgeBe==((_Sm[7]("ADtRtWDb",(0xaa),4)))then
if string.find(BQN.Name,((_Sm[7]("WcWR",(0xfa),1))))then return((_Sm[7]("zccqztGYXG",(0x10),1)))end
if string.find(BQN.Name,((_Sm[7]("AbAq",(0x65),2))))then return((_Sm[7]("DGfDAsAYVz",(0x74),5)))end
end
if(((2496*816+5)%42)==0x27)then end
return XgeBe
end
_hme0=_hme0.Parent
end
return nil
end
FNHHz=function(DJ2Bl,_PGVP)
for tLY,mWny in ipairs(DJ2Bl:GetDescendants())do
if mWny:IsA(((_Sm[7]("zXbXVXXbqXYXRXfXGc",(0x30),3))))then _PGVP(mWny)end
end
end
if(((2376*2658+1)%73)==0x3d)then end

_DkJ=function()
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x21ac) end
local lF8T=Csa0i()
if not lF8T then return end
for K6SY,FSn in ipairs(lF8T:GetPlayingAnimationTracks())do
pcall(function()FSn:Stop(((0+0x65)-0x65))end)
end
end
if(((1555*4058+2)%52)==0x13)then end

N0M=function(oIsh)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xf8c5) end
local _zhs={}
if(((3526*119+1)%33)>=0x21)then end
local _ibn=Csa0i()
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x38b9) end
if not _ibn then
for QEmw,p1DU in ipairs(oIsh)do _zhs[p1DU]=((1<2))end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x227c) end
return _zhs,#oIsh
end
local Avp={}
for _tkn,Plzrb in ipairs(oIsh)do
local he7Sp=Instance.new(((_Sm[7]("RGefezqYqtsXsYVWqb",(0x20),6))))
if(((1229*2634+2)%44)==0x3)then end
he7Sp.AnimationId=(_Sm[9])({15,1,11,1,2},{((_Sm[7]("cqczWYeqeRsVqGVtVGVtDttfAe",(0x9),6)))},Plzrb)
Avp[#Avp+((1+0x105)-0x105)]=he7Sp
end
for _FvB,ITEGZ in ipairs(Avp)do
pcall(function()AObOh:PreloadAsync({ITEGZ})end)
end
if(((2825*2285+2)%66)==0x27)then end
local _GxZI=((0+0xb1)-0xb1)
for ttU,swQB in ipairs(Avp)do
local kxn,_ZBD=pcall(function()return _ibn:LoadAnimation(swQB)end)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xac1d) end
local o0j7=(((1+1)==0x1))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x6973) end
if kxn and _ZBD then
for zlz=(0x250-0x24f),(0xfa-0xf0)do
if _ZBD.Length>(0x20f-0x20f)then o0j7=(((2-1)==0x1))break end
task.wait((0.05+0x0))
end
pcall(function()_ZBD:Stop((0xc3-0xc3))end)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x76e9) end
pcall(function()_ZBD:Destroy()end)
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x4092) end
_zhs[oIsh[ttU]]=o0j7
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x1e41) end
if o0j7 then _GxZI=(_Sm[9])({11,1,15,1,8},{(0x163-0x162)},_GxZI)end
if(((311*2523+5)%48)>=0x30)then end
pcall(function()swQB:Destroy()end)
end
return _zhs,_GxZI
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x7866) end

ADeR=function(t3s)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x8c83) end
local pof,_UC4={},{}
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x8cd9) end
for moL,TIxa in pairs(t3s)do
if TIxa and not _UC4[TIxa]then
_UC4[TIxa]=((0x0==0x0))
pof[#pof+(0x3-0x2)]=TIxa
end
end
if(((1475*488+6)%78)>=0x4e)then end
local _dv0,fwf7U=N0M(pof)
return _dv0,fwf7U,#pof
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xece9) end

JCc=function(Ju5,kXz)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xd656) end
local W8Y9=_er1V()
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xc61c) end
if not W8Y9 or not Ju5 then return(((0x1-0x1)==0x2)),(0x0-0x0),(0x333-0x333)end
if(((1517*828+4)%36)>=0x24)then end
local _mWy,db3V=(0x232-0x232),(0x0-0x0)
FNHHz(W8Y9,function(bErw)
local Wmq=_VYrN(bErw,W8Y9)
local eEL=Wmq and Ju5[Wmq]
if eEL then
local _hFI4=kXz and kXz[eEL]
if _hFI4==nil then
local _i1CT,KXZ8=N0M({eEL})
_hFI4=_i1CT[eEL]
end
if _hFI4 then
local sFyH=pcall(function()bErw.AnimationId=(_Sm[9])({15,1,11,1,2},{((_Sm[7]("XXcWzXzDWtGXRbYtYzqsDVfVAe",(0x7),1)))},eEL)end)
if sFyH then _mWy=(_Sm[9])({11,1,15,1,8},{(0x341-0x340)},_mWy)else db3V=(_Sm[9])({11,1,15,1,8},{((1+0x60)-0x60)},db3V)end
else
db3V=(_Sm[9])({11,1,15,1,8},{(0x241-0x240)},db3V)
end
end
end)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xbdad) end
return((0x0==0x0)),_mWy,db3V
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xc628) end

lYKt5=function()
_DkJ()
local eR7=_er1V()
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x5690) end
if eR7 and eR7:IsA(((_Sm[7]("XAzAWXWbRVReRtqeqWsc",(0x1e),1))))then
pcall(function()eR7.Disabled=(((0x1+0x0)==0x1))end)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x6afd) end
task.wait((0.15*1.0))
pcall(function()eR7.Disabled=((0x0==0x1))end)
end
if(((1805*2667+1)%40)==0x22)then end
local VTYn=Csa0i()
if not VTYn then return(((0x1+0x0)==0x1))end
if(((3121*2781+4)%92)==0x2)then end
for _MbV=(0x5a-0x59),((14+0x190)-0x190)do
for Ekq,shiZc in ipairs(VTYn:GetPlayingAnimationTracks())do
if shiZc.IsPlaying and shiZc.Length>((0+0x12b)-0x12b)then return((0x0==0x0))end
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x4837) end
task.wait((0.1*1.0))
end
return(((1+1)==0x1))
end
HCH2=function()
if(((938*1862+1)%38)==0x11)then end
oRuLv()
_DkJ()
local _fR8=_er1V()
if _fR8 and _fR8:IsA(((_Sm[7]("bRXtXAzbzsXccAWGWtzY",(0x8b),6))))then
pcall(function()_fR8.Disabled=((not(0x1==0x0)))end)
task.wait((0.15*1.0))
pcall(function()_fR8.Disabled=((0x0==0x1))end)
end
end
Yg9=function(f1mrf)
_t9NZp:Notify({Title=((_Sm[7]("GYGYbWcGYcXRYDezcA",(0x5d),2))),Content=f1mrf,Icon=((_Sm[7]("fD",(0xd),3))),Duration=(0x2ac-0x2a6)})
end
_y31r=_yMF[(0x26c-0x26b)]
_DPzm=_eux:Tab({
Title=((_Sm[7]("csqsRXcRqfRDGesYVz",(0x93),4))),
Icon=((_Sm[7]("eVqfqeqD",(0x6e),2))),
})
_DPzm:Dropdown({
Title=((_Sm[7]("fcbcYGWWzYezGtcRsVReGcVRYcYcDG",(0x83),6))),
Desc=((_Sm[7]("XXAWXstzzDsWtffG",(0xa7),3)) .. (_Sm[7]("tGWAtcsfezAtVbcs",(0xa7),3)) .. (_Sm[7]("tGftVGcqRbsA",(0xa7),3))),
Values=_yMF,
Value=_y31r,
Callback=function(ebH)
_y31r=ebH
end,
})
if(((1128*3564+5)%89)==0x57)then end

_DPzm:Button({
Title=((_Sm[7]("tVqXVtfzeYVRfqqcsAAWqWVYAfRVRX",(0x2b),5))),
Desc="",
Callback=function()
if wVSMB()then
Yg9(((_Sm[7]("ActsqADzbzVsbRbqtfqAefRssczVWqfzGzYDXeYXWAzD",(0x6e),2)) .. (_Sm[7]("qqtRfqsAAXbcVWzVzVDqbsceAtzzWRfczYGbbRYtGDzD",(0x6e),2)) .. (_Sm[7]("fDtXqGbWDcVXfDfbtYbcbGAAWzXGfqVsVGsVDWesRY",(0x6e),2))))
return
end
if not vSC()then Yg9(((_Sm[7]("GDVfefYAqftfRtDAVVeetAAeeR",(0xb7),4)) .. (_Sm[7]("VseYGYVetcctXbfefzfcbWfYXs",(0xb7),4))));return end
local R7A,SDyHQ,OA3rd=ADeR(m20Al[_y31r])
if SDyHQ==(0x0-0x0)then
Yg9(((_Sm[7]("ARRqseDs",(0x8d),6)))..OA3rd..((_Sm[7]("RRtefqbttYzYXDDccVXqVqeGqftebeWYWfbRcWYcXYRReezWGRYtccqYqWWcVeqsGAtqsqYXtX",(0x1b),4)) .. (_Sm[7]("fRVWAWfqtRbeceDYbGWAAsXzWRfczYcbbccDGWXbRfefzbetRbcfqfRYWtqWRzGAefVfYtVRVc",(0x1b),4))))
return
end
local _hvlF,_d2v,_XaZnW=JCc(m20Al[_y31r],R7A)
if _d2v==(0x5-0x5)then HCH2();return end
if not lYKt5()then
HCH2()
Yg9(((_Sm[7]("YzDctGYYAWVbYGcqGfsqYsWstffAcqXbGbtWsXARVcbYfYGAqVYVWDbDfAce",(0x11),3)) .. (_Sm[7]("czDcDGcYYGebXYXeGfXqsVYsAtADbqYXzbfWcXYWecWWeReAcsGqYDetqAqe",(0x11),3))))
return
end
_t9NZp:Notify({
Title=((_Sm[7]("zbXWeectcDqWYfGWVbYYqGDq",(0x8b),6))),
Content=_y31r..((_Sm[7]("fWeGesDYsRqbffsVAeXW",(0x4a),6)))..SDyHQ..((_Sm[7]("RY",(0xf3),3)))..OA3rd..((_Sm[7]("bWAeVt",(0xd5),2)))
..(_XaZnW>(0x187-0x187)and(((_Sm[7]("ccYGWszVRRRAzzbeccqX",(0xd4),5))).._XaZnW..((_Sm[7]("GzqVtWDc",(0x1),5)) .. (_Sm[7]("qYtRfXqt",(0x1),5)) .. (_Sm[7]("fDDbqVAD",(0x1),5)) .. (_Sm[7]("DsqsfYDX",(0x1),5)) .. (_Sm[7]("qYtzAb",(0x1),5))))or""),
Icon=((_Sm[7]("qzqzsssXsA",(0x79),4))),
Duration=(0x371-0x36d),
})
end,
})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xf8d6) end

_DPzm:Button({
Title=((_Sm[7]("eDsDARVDqGbc",(0x52),6)) .. (_Sm[7]("qWsRfsscDfbY",(0x52),6)) .. (_Sm[7]("VVqDfqVcsAbz",(0x52),6)) .. (_Sm[7]("qbsbbz",(0x52),6))),
Desc=((_Sm[7]("ftzsWYbAYsGAXtRfRtAXVWstVAVqVVsRbWWW",(0x58),4)) .. (_Sm[7]("zYWXbeGDcfbWcRYfXWGcYzzYeYRDccqVRq",(0x58),4))),
Callback=function()
local AsgWk=_er1V()
if not AsgWk then Yg9(((_Sm[7]("DfVbXYtRbVcbXcARGD",(0x8),6)) .. (_Sm[7]("sctzzeftDtcWARbGGf",(0x8),6)) .. (_Sm[7]("qDsGsVVbVGtcsfeR",(0x8),6))));return end
if not oRuLv()then
vSC()
JCc(_iyrvM,nil)
end
lYKt5()
_t9NZp:Notify({Title=((_Sm[7]("fsVGWRXAYsRtzWXbzs",(0x5b),1))),Content=((_Sm[7]("cAeDRsVesVVfzszRcbbRtYeGYcRzcY",(0xdf),3))),Icon=((_Sm[7]("VctztRDVDR",(0x36),2))),Duration=(0x240-0x23d)})
end,
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa612) end

_DPzm:Button({
Title=((_Sm[7]("fVzzfDDcWDbzbbYqzqXsRb",(0xe4),6)) .. (_Sm[7]("tfDfcXXbfzGAzebcYRcY",(0xe4),6))),
Desc=((_Sm[7]("RzcfbfqstqAqscfbes",(0xd6),1)) .. (_Sm[7]("RXbYXYqsfWfVsAAAsA",(0xd6),1)) .. (_Sm[7]("RtbAceqqDeDqsXDcVe",(0xd6),1)) .. (_Sm[7]("RXbDzzqsfWAesctGVq",(0xd6),1))),
Callback=function()
local n3Lny=_er1V()
if not n3Lny then Yg9(((_Sm[7]("bVYDcDXtWDRD",(0x65),4)) .. (_Sm[7]("btYAWVXeGARe",(0x65),4)) .. (_Sm[7]("bqYDWqXqYVRY",(0x65),4)) .. (_Sm[7]("tXsGeDeRqesq",(0x65),4)) .. (_Sm[7]("RDeX",(0x65),4))));return end
vSC()
FNHHz(n3Lny,function(M3BB)
pcall(function()M3BB.AnimationId=""end)
end)
_DkJ()
if n3Lny:IsA(((_Sm[7]("AGfbbAbtXzcqzAXRcbGY",(0xd8),2))))then
pcall(function()n3Lny.Disabled=(((2-1)==0x1))end)
end
_t9NZp:Notify({Title=((_Sm[7]("YGtWDWetDWAfDVVtet",(0xea),1))),Content=((_Sm[7]("WbDGWcGWDRWAbVfqRDcAWDGe",(0xa1),3)) .. (_Sm[7]("VXbGscYGbGYAqszqsDttfDee",(0xa1),3))),Icon=((_Sm[7]("tfDADcDRAc",(0x2a),2))),Duration=(0x294-0x291)})
end,
})
_DPzm:Button({
Title=((_Sm[7]("VXbqzXtbfYzG",(0x1b),4)) .. (_Sm[7]("VzXzbqtfXRfG",(0x1b),4)) .. (_Sm[7]("VzXbzttXztbX",(0x1b),4)) .. (_Sm[7]("VbXebqtbcVXq",(0x1b),4))),
Desc="",
Callback=function()
local jnlb,PBH,_MXAc=ADeR(m20Al[_y31r])
if PBH==_MXAc then
_t9NZp:Notify({Title=((_Sm[7]("YGVDDGRWVsAqeWtbARqzfGfz",(0xcf),4))),Content=(_Sm[9])({11,1,15,1,11,2,15,2,11,3,15,3,2,2,2,2,2},{((_Sm[7]("VbfAsf",(0x1b),1))),((_Sm[7]("YV",(0x18),5))),((_Sm[7]("YfsfbWAYVsXGfGtDzebDDt",(0x3),4)) .. (_Sm[7]("fGAWsXDXDYVqAXXYtXzefc",(0x3),4)) .. (_Sm[7]("sstGbYVqAqbWVYXAbf",(0x3),4)))},_y31r,PBH,_MXAc),Icon=((_Sm[7]("bXbXXqXbXD",(0xe8),4))),Duration=(0xa-0x5)})
elseif PBH==(0x90-0x90)then
_t9NZp:Notify({Title=((_Sm[7]("tfDARRAetDqDfADVsXXAfzVY",(0xd4),2))),Content=(_Sm[9])({11,1,15,1,11,2,15,2,2,2,2},{((_Sm[7]("qWsAXXWtee",(0xe6),6))),((_Sm[7]("XYzfGYzDcfRXVW",(0xdb),6)) .. (_Sm[7]("WWbRbRYfXXXces",(0xdb),6)) .. (_Sm[7]("zVGfXbbcYRXAcX",(0xdb),6)) .. (_Sm[7]("bqzXGWXzWXRcGX",(0xdb),6)) .. (_Sm[7]("zzbWYbcsXGeq",(0xdb),6)))},_y31r,_MXAc),Icon=((_Sm[7]("cG",(0xb2),6))),Duration=(0x3f-0x38)})
else
_t9NZp:Notify({Title=((_Sm[7]("VfAfVftWsbqcAAGbYDczWfGs",(0x21),1))),Content=(_Sm[9])({11,1,15,1,11,2,15,2,11,3,15,3,2,2,2,2,2},{((_Sm[7]("WGeDsW",(0xb8),4))),((_Sm[7]("tb",(0x81),2))),((_Sm[7]("ReDAAqDcqctcbGsqADXR",(0x62),3)) .. (_Sm[7]("tDefzAsRRzcYsXqqReAV",(0x62),3)) .. (_Sm[7]("bVGVtDsXVGcWcWXfDeYt",(0x62),3)) .. (_Sm[7]("teGDcqsXtbXctWzscDqf",(0x62),3)) .. (_Sm[7]("ttVtqRVXcGsXteYeGV",(0x62),3)))},_y31r,PBH,_MXAc),Icon=((_Sm[7]("XRXqXVXeXc",(0x80),5))),Duration=(0x3*0x2+0x0)})
end
end,
})
_GgDWa=((_Sm[7]("zfReGezGYWXcGXcVXYGtztXA",(0x57),5)))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x7fbd) end

MH6y={
{Key=((_Sm[7]("qDctYftt",(0x2f),3))),Title=((_Sm[7]("eDbbczVRqqGVssYDbeXRRb",(0x93),3)))},
{Key=((_Sm[7]("WscGcfcG",(0x15),4))),Title=((_Sm[7]("bfzsGzWscWAfVfWD",(0x22),1)))},
{Key=((_Sm[7]("Geezqs",(0x3d),5))),Title=((_Sm[7]("Wqzsfbtfeeeesz",(0x7c),2)))},
{Key=((_Sm[7]("WXzVcecs",(0xf),4))),Title=((_Sm[7]("stYeXXXqebDGDesf",(0x7c),3)))},
{Key=((_Sm[7]("RRebeARt",(0x49),6))),Title=((_Sm[7]("tsXAbAcqRescsAqt",(0xee),1)))},
{Key=((_Sm[7]("WRceWVWt",(0x1e),4))),Title=((_Sm[7]("YtAzVGWfYqVRAWcb",(0x72),3)))},
{Key=((_Sm[7]("ftDeDbDXAX",(0xb3),4))),Title=((_Sm[7]("tRsfzfeqecbqqfAGYq",(0x2a),3)))},
}
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x41c2) end

_vfJ1={_GgDWa}
for _nF8y,Myuh in ipairs(_yMF)do
_vfJ1[#_vfJ1+(0x16e-0x16d)]=Myuh
end
_YV7={}
if(((247*3594+5)%40)>=0x28)then end
for _QLh,oqheR in ipairs(MH6y)do
_YV7[oqheR.Key]=_GgDWa
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xf5d8) end

_cWMv=_DPzm:Section({
Title=((_Sm[7]("eWAAftVYfAtRVAfAtDsqAftRsteDee",(0xc),5))),
Opened=(((2-1)==0x1)),
})
end
local IP2hw,y21p,_TYH,gdu,_Nbr,_xCty8,s45d,b3c4,GXy7,mg7i,Ebm,QoG,_k7yo,Yny6Z,Fl6FP,tMLJ,_QzwWZ,Ej1,jYu,EV2uN
do
local B9yX,iamh,_g9m,_xJE,_YBIM,eVp,m3wcR,eHofE,n2q9a,EeNDr,_yjX,_P9oj,luB,VjCLi,rRd,_v80,LLbR,_TNOIb,EQP3,CefsK,_E2p,Azr,_LRUv,FDm,bTEH,Clr,oO0cA,_Aju,tuF,SC5Kf,_NUtrq,_wmXQ6,zuh1b,GlY,pt1,PE2q,bPwb,_lLh,Irt,jdrq,_fgwDa,_t2zNY,jmnr,_Edf2,ISG,E7u,_S9uZ,_UPSF,Umjr,pFsCs,ntF1,GpvA,ULAmO,QAyZn,pmd,_eBX,j5DsJ,R8N6,SS0Y,_YO9c,j0ywx,qoGGi,_ny5,_tZ0,heqxd,_TbSmY,FfkR,VP0,_o0ka,h9zUO,_PlRyG,glsGI,bvFt,k4Mc,LcKl,Dke,_UBorh,EKDEm,CqZ,zgn3,oh7,ODB0,_hpM,qTcA,xuQo,Vv8CJ,TDO,rlgc,WSpy,v0YB
if(((3818*1479+6)%84)==0x11)then end
for Eh7,kfll in ipairs(MH6y)do
local arb56=kfll.Key
if(((780*806+5)%78)>=0x4e)then end
_cWMv:Dropdown({
Title=kfll.Title,
Desc=((_Sm[7]("cseReWcRseetWGeWeq",(0x93),4)) .. (_Sm[7]("ceGRRVcYRWecGeVeqf",(0x93),4)) .. (_Sm[7]("cVGReDWsYYRqWYsAqf",(0x93),4)) .. (_Sm[7]("cseXRfWsRVeAGeVeqf",(0x93),4)) .. (_Sm[7]("ceebYAWqqRsc",(0x93),4))),
Values=_vfJ1,
Value=_GgDWa,
Callback=function(WbdI4)
_YV7[arb56]=WbdI4
end,
})
end
_cWMv:Button({
Title=((_Sm[7]("VcAcXAtbze",(0x1c),4)) .. (_Sm[7]("fbVGzVbDtR",(0x1c),4)) .. (_Sm[7]("fsbctAfAzc",(0x1c),4)) .. (_Sm[7]("VfzeXGtbff",(0x1c),4)) .. (_Sm[7]("fs",(0x1c),4))),
Desc=((_Sm[7]("fbccYebWWYWfzsAGDGfcqXqGWz",(0x48),2)) .. (_Sm[7]("GWfzYAGfXqGDRRzDqeeccGeGRV",(0x48),2)) .. (_Sm[7]("WbzXbDWtYbXXWRGAzYRsqfWVsf",(0x48),2)) .. (_Sm[7]("ffcccVbXWXRezqeDGbzWRzqDWX",(0x48),2)) .. (_Sm[7]("YqcDbXRfRAzbqeYeccstst",(0x48),2))),
Callback=function()
if wVSMB()then
Yg9(((_Sm[7]("tqszqXXbRXYYceGqXVeRfesVsbqVtXfVVWtYebtsqWqRAVGfRt",(0x4e),1)) .. (_Sm[7]("tseqVVXbRzWccqGGbfWzzYXeYGftttefteAbDWsqsqcVGttbDX",(0x4e),1))))
return
end
if not vSC()then Yg9(((_Sm[7]("RVDXezVYfVDAszXe",(0x4d),6)) .. (_Sm[7]("DssAeAAYsqVRbXDz",(0x4d),6)) .. (_Sm[7]("WWYqYARtGecbsDtt",(0x4d),6)) .. (_Sm[7]("qGscAsqstcbfeAqY",(0x4d),6)) .. (_Sm[7]("ettDfftcDbXs",(0x4d),6))));return end
local _Y0PR,DBL={},(0x0-0x0)
for kvQ,bWnv in ipairs(MH6y)do
local _yVz=_YV7[bWnv.Key]
local xNx4j=m20Al[_yVz]
if xNx4j then
_Y0PR[bWnv.Key]=xNx4j[bWnv.Key]
DBL=(_Sm[9])({11,1,15,1,8},{(0x14-0x13)},DBL)
else
_Y0PR[bWnv.Key]=_iyrvM[bWnv.Key]
end
end
_Y0PR.Idle2=_Y0PR.Idle
_Y0PR.Idle3=_Y0PR.Idle
_Y0PR.SwimIdle=_Y0PR.Swim
local yFq0K,PYv=ADeR(_Y0PR)
if PYv==(0x0-0x0)then
Yg9(((_Sm[7]("szeADDfsqYAsbYsRffzqtbzDcVDWXqXbfqczcbbAWcGYXWWGRczRRDqzWAsXVXGftftDYR",(0x23),2)) .. (_Sm[7]("DAAAqffADssGDGbcVRbDzzDAzVccAcGAGsfRWRctXAWRGqzzezYqcDsDRbGDVVeRYzqb",(0x23),2))))
return
end
local JnJU,jxt,bdHP=JCc(_Y0PR,yFq0K)
if jxt==(0x0-0x0)then HCH2();return end
if not lYKt5()then
HCH2()
Yg9(((_Sm[7]("RAYWcRqYsVGDqXVtYbtssVRR",(0x14),2)) .. (_Sm[7]("YResWeRqqRGVqXVYYztGtqRY",(0x14),2)) .. (_Sm[7]("YDYfWeseRfWceVVtYXsXtcRY",(0x14),2)) .. (_Sm[7]("RGYVcReYqbGDqXVYYzsWDARW",(0x14),2)) .. (_Sm[7]("GWezcYetsXGDssVzYzsADDRR",(0x14),2))))
return
end
_t9NZp:Notify({
Title=((_Sm[7]("WVzszXWAzVcDRGzszeYzcAXGYqXfzb",(0xe9),5))),
Content=DBL..((_Sm[7]("AAGGXtcDRfbRDeeRAVtG",(0xac),1)) .. (_Sm[7]("zYcYbARzcWXRqWDsDf",(0xac),1)))
..(bdHP>(0x194-0x194)and(((_Sm[7]("tzYzcXXfGVGAzWeRYAcz",(0x4f),2)))..bdHP..((_Sm[7]("RXVzAcfY",(0x15),4)) .. (_Sm[7]("VDAAXAtV",(0x15),4)) .. (_Sm[7]("bzARVWXt",(0x15),4)) .. (_Sm[7]("fqVXXXbe",(0x15),4)) .. (_Sm[7]("VDAqbf",(0x15),4))))or((_Sm[7]("cXRqsAGsVfqXGGtbsbYYtAteRYDtAA",(0xa4),4)))),
Icon=((_Sm[7]("bRbqbVbebc",(0x88),5))),
Duration=(0x5c-0x58),
})
end,
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xb78a) end

B9yX=game:GetService(((_Sm[7]("AsAzfYfqXebWzR",(0xf9),2))))
iamh=B9yX.LocalPlayer
_g9m=((_Sm[7]("ebRtRDRGsDeDqqeDqcqY",(0x50),4)) .. (_Sm[7]("YeRtYWqYesefeGqtebeY",(0x50),4)))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x3248) end

_xJE=((_Sm[7]("bbXDbWXeXGXbbGXqGbRe",(0x1),5)) .. (_Sm[7]("GDbVXqbXXzXYXzbeXqRe",(0x1),5)) .. (_Sm[7]("bzXAbAbDbfbbbtbeXqRe",(0x1),5)) .. (_Sm[7]("bXbfXDbVbDbfbGXAcGcs",(0x1),5)) .. (_Sm[7]("XcXYXzGRbzbRXc",(0x1),5)))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xb8a6) end

_YBIM={
RangeMultiplier=(0xaa-0xa9),
SizeMultiplier=((1+0x25d)-0x25d),
}
eVp={}
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xc5e2) end

m3wcR={}
eHofE=((_Sm[7]("VqAVstDbszstAYWYRGbfRbGb",(0x1b),1)))
if(((480*3423+5)%51)>=0x33)then end

n2q9a=function(_dqfsz,srw)
if(((27*2128+2)%48)==0x25)then end
if srw==(0xeb-0xea)then return _dqfsz end
if(((3990*3891+2)%29)==0x1a)then end
if typeof(_dqfsz)==((_Sm[7]("GtWsGXGVWcGX",(0xa1),5)))then
return(_Sm[9])({11,1,11,2,19},{},_dqfsz,srw)
end
if(((2111*2557+4)%12)==0x5)then end
local Jr1E={}
for PnA,AcKFY in ipairs(_dqfsz.Keypoints)do
table.insert(Jr1E,NumberSequenceKeypoint.new(AcKFY.Time,AcKFY.Value*srw))
end
return NumberSequence.new(Jr1E)
end
if(((430*3018+6)%70)==0x32)then end

EeNDr=function(cz3Ar,_EDzQR)
if(((2924*982+3)%16)>=0x10)then end
local j8F3=Instance.new(((_Sm[7]("zsbYXYXGbRbebWcbXRczcGzDczzYcz",(0x5),5))))
j8F3.Texture=_EDzQR.Texture or _xJE
j8F3.Color=_EDzQR.Color or ColorSequence.new(Color3.new((0xce-0xcd),(0x316-0x315),(0x13e-0x13d)))
j8F3.Size=n2q9a(_EDzQR.Size or NumberSequence.new((0x2f3-0x2f2)),_YBIM.SizeMultiplier)
if(((2708*4042+2)%81)==0x21)then end
j8F3.Transparency=_EDzQR.Transparency or NumberSequence.new((0x0-0x0))
if(((3086*963+6)%15)>=0xf)then end
j8F3.Lifetime=_EDzQR.Lifetime or NumberRange.new(((1+0xbe)-0xbe),((2+0x32b)-0x32b))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x77c9) end
j8F3.Rate=_EDzQR.Rate or(0x21c-0x1fe)
j8F3.Speed=_EDzQR.Speed or NumberRange.new((0x129-0x128),(0x2*0x1+0x1))
if(((3153*1745+1)%22)==0x1)then end
local _GTVY=_EDzQR.SpreadAngle or Vector2.new(((180+0xec)-0xec),(0x3*0x3c+0x0))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x7132) end
local _r6C=_YBIM.RangeMultiplier
if(((2102*713+1)%75)==0x3)then end
j8F3.SpreadAngle=Vector2.new(
math.clamp(_GTVY.X*_r6C,(0x156-0x156),((360+0x31c)-0x31c)),
math.clamp(_GTVY.Y*_r6C,((0+0x1a0)-0x1a0),(0x41*0x2+0xe6))
)
j8F3.Rotation=_EDzQR.Rotation or NumberRange.new((0x141-0x141),(0x2e68-0x2d00))
j8F3.RotSpeed=_EDzQR.RotSpeed or NumberRange.new(-(0x274-0x21a),((90+0x7e)-0x7e))
j8F3.Acceleration=_EDzQR.Acceleration or Vector3.new(((0+0x293)-0x293),(0x266-0x263),(0x19a-0x19a))
if(((1210*2712+4)%89)>=0x59)then end
j8F3.Drag=_EDzQR.Drag or(0x2c9-0x2c7)
j8F3.LightEmission=_EDzQR.LightEmission or(0x256-0x255)
j8F3.LightInfluence=_EDzQR.LightInfluence or(0xb1-0xb1)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x6425) end
j8F3.EmissionDirection=_EDzQR.EmissionDirection or Enum.NormalId.Top
if(((196*679+5)%28)==0x6)then end
j8F3.ZOffset=(0.2+0x0)
if(((481*1364+1)%22)==0x4)then end
j8F3.Parent=cz3Ar
return j8F3
end
_yjX=function(YDkK0,Djvw8,A9WL,_a278)
local bhc=Instance.new(((_Sm[7]("sYqYeGVXVYfqDXttfYfG",(0x74),1))))
if(((3968*3957+6)%56)>=0x38)then end
bhc.Color=Djvw8
bhc.Range=math.clamp((A9WL or(0x315-0x309))*_YBIM.RangeMultiplier,(0.1+0x0),((60+0x197)-0x197))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xc80e) end
bhc.Brightness=_a278 or(0xc-0xa)
bhc.Shadows=((not(0x0==0x0)))
bhc.Parent=YDkK0
return bhc
end
_P9oj=function(PvB,WXxXM,KVL2,d1L7,EO9I2)
local HlU3O=Instance.new(((_Sm[7]("sqVtVWtqtDDeDbDGbD",(0x2b),2))))
HlU3O.Adornee=PvB
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x3aee) end
HlU3O.FillColor=KVL2
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x892b) end
HlU3O.OutlineColor=d1L7 or KVL2
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x8cd7) end
HlU3O.FillTransparency=EO9I2 or(0.5*1.0)
if(((740*1887+4)%48)>=0x30)then end
HlU3O.OutlineTransparency=((0+0x199)-0x199)
if(((1265*943+4)%43)==0xd)then end
HlU3O.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if(((26*2685+1)%71)>=0x47)then end
HlU3O.Parent=WXxXM
return HlU3O
end
luB=function()
if(((1570*2117+2)%90)==0x16)then end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB((0x22*0x7+0x11),(0x924-0x8e8),((60+0x198)-0x198))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB(((255+0x325)-0x325),(0x20*0x2+0x74),(0x345-0x345))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x20*0x7+0x1f),(0x1a*0x2+0xcb),(0xda-0x9e))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((60+0x1d1)-0x1d1),(0x63*0x2+0x39),((120+0xd3)-0xd3))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x146-0x10a),(0x1680-0x15cc),(0x32*0x2+0x9b))),
ColorSequenceKeypoint.new((1.0*1.0),Color3.fromRGB((0x41a-0x352),(0x11e-0xce),((255+0x307)-0x307))),
})
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x950c) end

VjCLi={}
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc751) end

rRd=function(_DV7,kuJO)
kuJO=kuJO or{}
if(((2035*555+2)%89)>=0x59)then end
return function(_Xmwv)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x4e3b) end
EeNDr(_Xmwv,{
Color=ColorSequence.new(_DV7),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),kuJO.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0x177-0x176),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x229)-0x229),kuJO.StartAlpha or(0.1*1.0)),
NumberSequenceKeypoint.new((0x137-0x136),(0x1b2-0x1b1)),
}),
Lifetime=kuJO.Lifetime or NumberRange.new((0x23-0x22),((2+0x122)-0x122)),
Rate=kuJO.Rate or(0x2*0x2+0x2e),
Speed=kuJO.Speed or NumberRange.new((0x2d0-0x2cd),((7+0x289)-0x289)),
Acceleration=kuJO.Acceleration or Vector3.new((0x164-0x164),(0x4*0x2+0x0),(0x347-0x347)),
Drag=kuJO.Drag or(0x18c-0x18a),
})
if kuJO.Light~=(((0x1-0x1)==0x2))then
_yjX(_Xmwv,_DV7,kuJO.Range or((12+0x1ce)-0x1ce),kuJO.Brightness or(0x2*0x1+0x0))
end
end
end
if(((2763*3867+3)%76)==0x3c)then end

_v80=function(_NtNkU,_z1UoX,xp1p)
if(((910*3529+4)%61)>=0x3d)then end
return function(Yz8t3)
if(((3974*1465+2)%36)>=0x24)then end
_yjX(Yz8t3,_NtNkU,_z1UoX or(0xd*0x1+0x3),xp1p or((3+0x64)-0x64))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x2960) end
EeNDr(Yz8t3,{
Color=ColorSequence.new(_NtNkU),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x2d3)-0x2d3),(1.6*1.0)),
NumberSequenceKeypoint.new((0x281-0x280),(0x10-0x10)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x30d)-0x30d),(0.6*1.0)),
NumberSequenceKeypoint.new((0x246-0x245),(0x1f9-0x1f8)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=(0x252-0x23c),
Speed=NumberRange.new((0.3+0x0),(1.2*1.0)),
Acceleration=Vector3.new(((0+0x81)-0x81),(0.5+0x0),(0x11a-0x11a)),
Drag=(0x108-0x100),
})
end
end
if(((1410*1404+4)%38)==0x1)then end

VjCLi[((_Sm[7]("zcXDAtcYzDffcVYVbcYqGbzs",(0x70),2)))]=rRd(Color3.fromRGB((0x10ef-0xff0),((140+0x48)-0x48),(0x1a8-0x1a8)))
if(((2647*2300+3)%46)==0x16)then end

VjCLi[((_Sm[7]("bsceqfeqsWXbYYVWeGGbezDY",(0xdf),3)))]=rRd(Color3.fromRGB((0xe9c-0xdf2),(0x2b2-0x26c),((255+0x1da)-0x1da)))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x3a70) end

VjCLi[((_Sm[7]("bGYAWRcVGqYfcDRGGYzWYcGV",(0xcc),5)))]=rRd(Color3.fromRGB(((255+0x2ed)-0x2ed),((215+0xee)-0xee),(0x36f-0x36f)))
if(((674*43+4)%17)==0x10)then end

VjCLi[((_Sm[7]("ettWtRsGVqqXfXsVqAXsWfWG",(0x6),1)))]=rRd(Color3.fromRGB(((0+0x23)-0x23),((150+0x147)-0x147),(0x1a*0x2+0xcb)))
VjCLi[((_Sm[7]("DYqfsefzeWWzbWYWWVzqXzcz",(0x39),1)))]=rRd(Color3.fromRGB((0x0-0x0),(0x1c4-0xc5),(0x2c5-0x24d)))
VjCLi[((_Sm[7]("DYXezGAWGezWfWcAGcbGWzYW",(0x41),4)))]=rRd(Color3.fromRGB((0xa*0x19+0x5),(0x24*0x1+0xe),(0x2f0-0x2be)))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa496) end

VjCLi[((_Sm[7]("szfsVztYqeVYXbWeRfcGYAzY",(0x25),1)))]=rRd(Color3.fromRGB((0x22dd-0x21de),(0x25*0x2+0x1f),(0x1de-0x12a)))
VjCLi[((_Sm[7]("sVDzDAsXVfeXDRefsetzeqVX",(0x99),5)))]=rRd(Color3.fromRGB((0x151-0x151),(0x26*0x6+0x1b),(0x11*0xd+0x9)))
VjCLi[((_Sm[7]("cVYYRXzDGVRYzVRVzWGYXDzD",(0x53),5)))]=function(TPnP)
EeNDr(TPnP,{
Color=luB(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x146-0x146),(0.9*1.0)),
NumberSequenceKeypoint.new(((1+0x122)-0x122),(0x338-0x338)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x229-0x229),(0.1*1.0)),
NumberSequenceKeypoint.new((0x3-0x2),(0x11e-0x11d)),
}),
Lifetime=NumberRange.new((0x209-0x208),(0x292-0x290)),
Rate=(0x438-0x3fc),
Speed=NumberRange.new((0x2*0x1+0x1),(0x31-0x2a)),
Acceleration=Vector3.new((0xd9-0xd9),(0x2*0x2+0x4),((0+0x328)-0x328)),
Drag=((2+0x8b)-0x8b),
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x491b) end
_yjX(TPnP,Color3.fromRGB((0x4fb-0x3fc),(0x5d*0x2+0x45),((255+0xfd)-0xfd)),((14+0x5c)-0x5c),(0x27-0x25))
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x358c) end

VjCLi[((_Sm[7]("qDfADqeqARDqeDDbDVVqtGtt",(0x85),5)))]=_v80(Color3.fromRGB((0x23dc-0x22dd),(0x445-0x346),(0xff0-0xef1)),(0x9*0x2+0x0),(0x384-0x380))
VjCLi[((_Sm[7]("fARsWXfctfeDcWtcbqGsqGzG",(0x3c),3)))]=_v80(Color3.fromRGB(((255+0x2b4)-0x2b4),(0x258-0x1c2),(0x28b-0x28b)),(0x6*0x2+0x4),(0x60-0x5d))
VjCLi[((_Sm[7]("GfXXbqWRzGXVRcXYXqRVbcXz",(0x66),5)))]=_v80(Color3.fromRGB((0x14*0x2+0x82),((70+0xca)-0xca),(0x337-0x238)),(0x190-0x180),(0x42-0x3f))
VjCLi[((_Sm[7]("sfDqsbteqsVWAtRqYYcWGtGD",(0x23),1)))]=_v80(Color3.fromRGB(((0+0x42)-0x42),(0xb*0xd+0x7),(0x24db-0x23dc)),(0xb8-0xa8),(0x1bb-0x1b8))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xbda7) end

VjCLi[((_Sm[7]("fcbbGYbzbRRbWYzYqARARcVe",(0xae),6)))]=_v80(Color3.fromRGB((0x379-0x379),(0x481-0x382),((120+0x32b)-0x32b)),(0x1a0-0x190),(0x2a7-0x2a4))
VjCLi[((_Sm[7]("RzDXcVAstRAzfzRAeDbsAYXW",(0x1d),3)))]=_v80(Color3.fromRGB((0x2f*0x2+0xa1),(0x17*0x2+0x4),(0x14f-0x11d)),(0x3*0x2+0xa),(0x4b-0x48))
if(((44*385+5)%90)>=0x5a)then end

VjCLi[((_Sm[7]("VGtzzetWDqczXefeGbbcXRRt",(0xec),6)))]=_v80(Color3.fromRGB((0xf3-0xf3),((255+0x195)-0x195),(0x1f*0x2+0xa8)),(0xc*0x1+0x4),((3+0x251)-0x251))
VjCLi[((_Sm[7]("VttqXftVtbcqbYffWRXXcAYf",(0xf5),6)))]=function(EUw4)
local _ioG42=_yjX(EUw4,Color3.fromRGB((0x26*0x6+0x1b),(0x344-0x344),(0x0-0x0)),(0x3*0x2+0xc),(0x2*0x2+0x0))
EeNDr(EUw4,{
Color=luB(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x23a)-0x23a),(1.6+0x0)),
NumberSequenceKeypoint.new((0xb2-0xb1),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xd2-0xd2),(0.6+0x0)),
NumberSequenceKeypoint.new((0x306-0x305),(0x1cb-0x1ca)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2+0x0)),
Rate=(0x84-0x6e),
Speed=NumberRange.new((0.3+0x0),(1.2*1.0)),
Drag=(0x52-0x4a),
})
if(((3971*4015+6)%35)==0x10)then end
task.spawn(function()
local udb=(0x179-0x179)
while EUw4.Parent do
udb=(_Sm[9])({11,1,15,1,8,15,2,4},{(0.01*1.0),(0x7-0x6)},udb)
_ioG42.Color=Color3.fromHSV(udb,(0x167-0x166),(0xd-0xc))
task.wait((0.05*1.0))
end
end)
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x5902) end

VjCLi[((_Sm[7]("RRVteGWsGfVcVefXDXzfecff",(0xf6),3)))]=function(EyM)
EeNDr(EyM,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x17-0x17),Color3.fromRGB((0x3dd-0x2de),(0x20*0x7+0x10),(0x3d*0x2+0x1c))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x33*0x2+0x99),((140+0x1aa)-0x1aa),(0x51-0x51))),
ColorSequenceKeypoint.new((0x12-0x11),Color3.fromRGB((0x1e*0x2+0x46),(0x12*0x1+0x2),(0x1bf-0x1bf))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.8+0x0)),
NumberSequenceKeypoint.new((0xa-0x9),(0x30e-0x30e)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.15*1.0)),
NumberSequenceKeypoint.new((0xc-0xb),(0x31f-0x31e)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*1.0)),
Rate=(0x26*0x2+0xe),
Speed=NumberRange.new((0x231-0x22f),(0x33a-0x335)),
SpreadAngle=Vector2.new(((25+0xc7)-0xc7),(0x1cd-0x1b4)),
Acceleration=Vector3.new((0x20b-0x20b),(0x6*0x2+0x0),(0x23e-0x23e)),
Drag=(0x21a-0x219),
})
_yjX(EyM,Color3.fromRGB((0x39b-0x29c),(0x528-0x4b0),(0x2ed-0x2ed)),(0xe*0x1+0x6),(0x4*0x1+0x1))
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xff39) end

VjCLi[((_Sm[7]("GXcRbAGzzWcqWGzYXGWfbcXV",(0xe0),5)))]=function(_zikn2)
EeNDr(_zikn2,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x167-0x167),Color3.fromRGB(((255+0x102)-0x102),((255+0x65)-0x65),(0x24db-0x23dc))),
ColorSequenceKeypoint.new((0x324-0x323),Color3.fromRGB((0x1a*0x4+0x10),((200+0x12a)-0x12a),(0x23dc-0x22dd))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x35e-0x35e),(0.9*1.0)),
NumberSequenceKeypoint.new((0x1c7-0x1c6),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x111-0x111),(0.2+0x0)),
NumberSequenceKeypoint.new((0x21-0x20),(0x286-0x285)),
}),
Lifetime=NumberRange.new((0x1ca-0x1c9),(0x22c-0x22a)),
Rate=(0x2a3-0x276),
Speed=NumberRange.new((0x1b-0x1a),(0x6f-0x6c)),
Acceleration=Vector3.new((0x273-0x273),-(0x2*0x1+0x0),(0x0-0x0)),
Drag=(0x33-0x30),
})
_yjX(_zikn2,Color3.fromRGB((0xdac-0xd20),(0x21b-0x149),((255+0x146)-0x146)),((16+0x22c)-0x22c),(0x2*0x1+0x1))
end
VjCLi[((_Sm[7]("fWfAsWAeXftefXzqDDbWzRAb",(0xa7),2)))]=function(G8OU)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x3144) end
EeNDr(G8OU,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2b-0x2b),Color3.fromRGB((0x4c*0x2+0x67),((255+0xf9)-0xf9),(0x1ea-0xeb))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB(((140+0x13)-0x13),(0x1b0-0xe8),((255+0x25f)-0x25f))),
ColorSequenceKeypoint.new(((1+0x68)-0x68),Color3.fromRGB((0x18*0x2+0xc),((120+0x24f)-0x24f),(0xdf2-0xcf3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x340)-0x340),(1.2*1.0)),
NumberSequenceKeypoint.new((0x161-0x160),((0+0x36)-0x36)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x5c-0x5c),(0x298-0x298)),
NumberSequenceKeypoint.new(((1+0x11b)-0x11b),(0xc-0xb)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4+0x0)),
Rate=(0x31a-0x2a2),
Speed=NumberRange.new((0x3*0x2+0x0),(0x4*0x2+0x6)),
Acceleration=Vector3.new((0x249-0x249),((0+0xd8)-0xd8),(0x217-0x217)),
Drag=(0x4*0x1+0x0),
RotSpeed=NumberRange.new(-((360+0x28e)-0x28e),((360+0x177)-0x177)),
})
if(((4068*500+2)%59)>=0x3b)then end
_yjX(G8OU,Color3.fromRGB((0x2ba-0x242),(0xc*0xf+0x0),(0xf*0x11+0x0)),(0x78-0x64),(0x3*0x1+0x2))
end
VjCLi[((_Sm[7]("RGebfDtqVfXsVctezXAWAYWD",(0x18),6)))]=function(qQLF)
EeNDr(qQLF,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((255+0x336)-0x336),(0x7*0x24+0x3),((220+0x231)-0x231))),
ColorSequenceKeypoint.new((0x227-0x226),Color3.fromRGB((0x393-0x2df),(0x3b*0x2+0x66),((255+0x3a)-0x3a))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5+0x0),(1.0*1.0)),
NumberSequenceKeypoint.new((0x1f7-0x1f6),(0x146-0x146)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x87)-0x87),((0+0x2e9)-0x2e9)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2*1.0)),
NumberSequenceKeypoint.new((0xdd-0xdc),(0xe1-0xe0)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8*1.0)),
Rate=(0xf*0x4+0xa),
Speed=NumberRange.new((0.5*1.0),(0x2*0x1+0x0)),
Acceleration=Vector3.new((0x266-0x266),((2+0x30c)-0x30c),(0x1f8-0x1f8)),
Drag=(0x1c-0x18),
})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x11a4) end
_yjX(qQLF,Color3.fromRGB(((255+0x9b)-0x9b),(0x27d8-0x26d9),((200+0x1e4)-0x1e4)),(0x147-0x13b),((2+0x259)-0x259))
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc7a4) end

VjCLi[((_Sm[7]("XzGGWbztcAbeWsXcXtqfAzDz",(0x7f),1)))]=function(_BQTm)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x8b4e) end
EeNDr(_BQTm,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2ac-0x2ac),Color3.fromRGB((0x960-0x924),(0x1a*0x2+0x8),(0x762-0x71c))),
ColorSequenceKeypoint.new(((1+0x21b)-0x21b),Color3.fromRGB(((15+0x306)-0x306),(0x10e-0xff),(0x362-0x34e))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.2+0x0)),
NumberSequenceKeypoint.new((0x24a-0x249),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.4+0x0)),
NumberSequenceKeypoint.new((0x271-0x270),(0x7-0x6)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x3de-0x3c0),
Speed=NumberRange.new((0x2ce-0x2cd),(2.5*1.0)),
Acceleration=Vector3.new(((0+0x193)-0x193),(0x2*0x2+0x0),(0x14b-0x14b)),
Drag=(0x3*0x1+0x0),
LightEmission=((0+0x337)-0x337),
})
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x6dbd) end

VjCLi[((_Sm[7]("WXRzRcGAtqqsYVsDqzRtDRVz",(0xaa),4)))]=function(_QCoP)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x6a66) end
EeNDr(_QCoP,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x780-0x708),(0x53*0x2+0x59),(0x1734-0x1658))),
ColorSequenceKeypoint.new((0x5-0x4),Color3.fromRGB((0x2de-0x2de),(0x500-0x460),(0x292-0x21a))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x347-0x347),(1.4*1.0)),
NumberSequenceKeypoint.new(((1+0x2bf)-0x2bf),((0+0x1a9)-0x1a9)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x7c-0x7c),(0.5*1.0)),
NumberSequenceKeypoint.new((0x96-0x95),((1+0x1a0)-0x1a0)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x0)),
Rate=((25+0x129)-0x129),
Speed=NumberRange.new((0.5*1.0),(1.5*1.0)),
Acceleration=Vector3.new((0x2d4-0x2d4),(0x2*0x1+0x1),(0x0-0x0)),
Drag=(0x55-0x50),
})
if(((3711*1640+4)%15)==0xc)then end
_yjX(_QCoP,Color3.fromRGB((0x14*0x4+0x0),(0x35f-0x260),((200+0x232)-0x232)),(0x2*0x2+0xc),(0x3*0x1+0x0))
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa637) end

VjCLi[((_Sm[7]("AcXRtYzDzqAszqWRfbcAWAbR",(0x83),2)))]=function(gFf)
EeNDr(gFf,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x253-0x253),Color3.fromRGB((0x20df-0x1fe0),((190+0x12d)-0x12d),(0x4*0x37+0x0))),
ColorSequenceKeypoint.new(((1+0x1b)-0x1b),Color3.fromRGB((0x12ed-0x11ee),(0xf0-0x78),(0x9*0x2+0xa2))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x384-0x384),(0.6*1.0)),
NumberSequenceKeypoint.new((0x93-0x92),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.1*1.0)),
NumberSequenceKeypoint.new((0xd6-0xd5),((1+0x5e)-0x5e)),
}),
Lifetime=NumberRange.new((0x2e-0x2c),(3.5*1.0)),
Rate=(0x333-0x315),
Speed=NumberRange.new((0.5+0x0),(1.5*1.0)),
Acceleration=Vector3.new((0x237-0x237),-((3+0x230)-0x230),(0x0-0x0)),
Drag=(0x61-0x60),
})
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x95c5) end

VjCLi[((_Sm[7]("eAqctYecsfAYtesebbVzVXzt",(0x3c),6)))]=function(_Mh00,_XDPGe)
if(((3758*2106+6)%17)==0xb)then end
_P9oj(_XDPGe,_Mh00.Parent,Color3.fromRGB((0x1fe-0xff),(0x93d-0x866),(0x31f-0x31f)),Color3.fromRGB(((255+0x4e)-0x4e),(0x267-0x168),(0x8*0x2+0xa4)),(0.45*1.0))
if(((1144*1321+2)%40)==0x7)then end
_yjX(_Mh00,Color3.fromRGB(((255+0x2d7)-0x2d7),(0x2d6-0x1ff),((0+0xd3)-0xd3)),(0x6*0x2+0x2),(0xc4-0xc2))
end
VjCLi[((_Sm[7]("YfXGAfeRtVftsXqbVYfGVAGq",(0xe4),1)))]=function(_utBL,sY1X)
local _v4jHB=_P9oj(sY1X,_utBL.Parent,Color3.fromRGB(((0+0x1df)-0x1df),(0x1de2-0x1ce3),(0x24*0x7+0x3)),Color3.fromRGB((0x15ea-0x14eb),(0x16b-0x16b),(0x29d-0x19e)),(0.5*1.0))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xaf73) end
task.spawn(function()
local OASiO=(0x0-0x0)
while _v4jHB.Parent do
OASiO=(_Sm[9])({11,1,15,1,8,15,2,4},{(0.01+0x0),(0xa-0x9)},OASiO)
_v4jHB.FillColor=Color3.fromHSV(OASiO,(0x286-0x285),(0x282-0x281))
_v4jHB.OutlineColor=Color3.fromHSV((OASiO+(0.5+0x0))%(0x7-0x6),(0x240-0x23f),((1+0x33)-0x33))
task.wait((0.05+0x0))
end
end)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xe789) end
_yjX(_utBL,Color3.fromRGB(((0+0x1f9)-0x1f9),(0x25da-0x24db),((255+0x86)-0x86)),(0x142-0x134),(0x2c1-0x2bf))
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x876a) end

VjCLi[((_Sm[7]("qzfAfAeYtRDXeAtftGVeAefz",(0x85),5)))]=function(FYpp)
EeNDr(FYpp,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x281-0x281),Color3.fromRGB((0x26*0x3+0x1a),((60+0x1db)-0x1db),((255+0x31d)-0x31d))),
ColorSequenceKeypoint.new(((1+0x146)-0x146),Color3.fromRGB((0x36c-0x344),(0x22b-0x22b),(0x12*0x2+0x2c))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6+0x0)),
NumberSequenceKeypoint.new((0xd9-0xd8),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x30f-0x30e),(0x297-0x296)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x0)),
Rate=((55+0x2b0)-0x2b0),
Speed=NumberRange.new((0x223-0x221),(0x1a9-0x1a4)),
Acceleration=Vector3.new(((0+0x329)-0x329),-(0x2*0x2+0x0),(0x0-0x0)),
Drag=(0x110-0x10d),
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x1f1b) end
_yjX(FYpp,Color3.fromRGB((0x348-0x2bc),(0x7bc-0x780),(0x279-0x17a)),((18+0x2d3)-0x2d3),(0x70-0x6c))
end
VjCLi[((_Sm[7]("fVceYzXGWVetczYVsqRWYDVGefstDD",(0x87),6)))]=function(wPZt)
if(((716*1118+2)%18)==0xd)then end
EeNDr(wPZt,{
Color=luB(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x36e)-0x36e),(1.0*1.0)),
NumberSequenceKeypoint.new((0x1f5-0x1f4),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1da-0x1da),(0x7d-0x7d)),
NumberSequenceKeypoint.new((0x324-0x323),(0x360-0x35f)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x22*0x2+0xc),
Speed=NumberRange.new((0x3*0x1+0x1),(0x284-0x27b)),
Acceleration=Vector3.new((0x1dc-0x1dc),((3+0x263)-0x263),(0x2f6-0x2f6)),
Drag=(0x12-0x11),
})
if(((1728*1901+2)%32)==0x1c)then end
_yjX(wPZt,Color3.fromRGB((0x13ec-0x12ed),(0x1e*0x8+0xf),((255+0x2ee)-0x2ee)),(0xd*0x1+0x3),(0x60-0x5d))
end
LLbR={
((_Sm[7]("VsqWYctDsWRYVzAzqsAbDRsX",(0xe9),2))),((_Sm[7]("zfWGeYWtYGscRRGRtfqVsDAq",(0x7d),6))),((_Sm[7]("bsReXftqsWGbAYfWeGVccXRY",(0x9f),3))),((_Sm[7]("WsAeRfcqzWebtYWWWGYcqbXY",(0xef),3))),((_Sm[7]("bXfVtsXWbVDDXqWqAXXXztfR",(0x92),2))),((_Sm[7]("tfAGzYAtbGWcXRfRYfzzWceq",(0xdd),6))),((_Sm[7]("fGVReXXcYRYczcbGzeWecDXc",(0x58),1))),((_Sm[7]("VXDYsttqqDVGADWfRzcYYVGq",(0x22),1))),
((_Sm[7]("czcYtcYRDWDAtsqVcDfAtAqe",(0xb1),3))),
((_Sm[7]("cecGqVcRWtsGeVYVtcsXeYAD",(0x79),6))),((_Sm[7]("GDbRbeYtfAteeeDGtsDbsbVq",(0xbf),1))),((_Sm[7]("ecqbAYqzqRbbDYVYzAfsbtWe",(0x1e),6))),((_Sm[7]("ztzWzRWGXqcXqcftAGVqDVsb",(0xa6),1))),((_Sm[7]("RDcYtfeVDfAVsqVssVfceXqA",(0xe0),1))),((_Sm[7]("YDtRtzVVtffVDqssqVAcqXYA",(0xf0),1))),((_Sm[7]("bDXsYbXtXXesGbcbseGVYfVW",(0xa4),6))),
((_Sm[7]("tssfstAbYzGRcWWXcAGtcWbG",(0x4b),1))),
((_Sm[7]("tccAXqDzWsXcAXWWzqfXWRYq",(0x2e),4))),((_Sm[7]("bfGVRbGscscGRVbYtVecfDDc",(0x90),1))),((_Sm[7]("effeDResfAAzVcDeARVDtDtD",(0x7),5))),((_Sm[7]("VGXebYtGcscVDbzRzqAXGsGX",(0x1f),4))),((_Sm[7]("GfeqczecsYGqeGVGYDtVseRX",(0x16),2))),((_Sm[7]("DXVbzfbDfYWtXXAYGGcWWqRA",(0xe6),6))),((_Sm[7]("VsfXfRsVtsftscqWstDqsAeY",(0x94),5))),
((_Sm[7]("eqAbAVqqfDDqqRAsfzVVAsfV",(0xe6),4))),((_Sm[7]("fqAWtXXWXeDXXecfARWcWXbV",(0x8c),2))),((_Sm[7]("cqtqfffqzYAbzYXYfGzcXbbY",(0xff),3))),((_Sm[7]("XXWtGRXcYXGtbGGDRAbtRVWccYYeGV",(0x40),5))),
}
_TNOIb=function()
if(((1726*1264+2)%82)>=0x52)then end
local Fvami=iamh.Character
if Fvami and Fvami:FindFirstChild(((_Sm[7]("sqRXeAqfeRqVqYsb",(0x65),4)) .. (_Sm[7]("qfRRetetsGsqqDqb",(0x65),4))))then
return Fvami
end
return nil
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x850c) end

EQP3=function(uFNca)
local EYwyR=uFNca:FindFirstChild(_g9m)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xde79) end
if not EYwyR then
EYwyR=Instance.new(((_Sm[7]("XsczADXWAfzW",(0x37),3))))
EYwyR.Name=_g9m
if(((2701*3875+3)%40)>=0x28)then end
EYwyR.Parent=uFNca
end
return EYwyR
end
if(((3560*1616+1)%76)==0x1b)then end

CefsK=function(ZTqN,_WQym,BprAy)
if(((2643*3116+2)%32)==0xd)then end
local lA4H=Instance.new(((_Sm[7]("tWsRqVef",(0xfd),3))))
if(((431*413+5)%59)==0x38)then end
lA4H.Name=((_Sm[7]("cfWGGVceYzYsYGRfeeYb",(0x54),6)))
lA4H.Size=Vector3.new((0.2+0x0),(0.2*1.0),(0.2+0x0))
lA4H.Transparency=(0x278-0x277)
lA4H.CanCollide=(((1+1)==0x1))
if(((4041*1668+2)%35)>=0x23)then end
lA4H.CanTouch=((0x0==0x1))
lA4H.CanQuery=((2<1))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x6e4c) end
lA4H.Massless=((1<2))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x7fc9) end
lA4H.CFrame=BprAy.CFrame
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xf801) end
lA4H.Parent=ZTqN
local jFFH=Instance.new(((_Sm[7]("fRtetYfcDRfAfbAeAtfRAcAYAzfD",(0xea),5))))
jFFH.Part0=lA4H
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x80b4) end
jFFH.Part1=BprAy
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x7993) end
jFFH.Parent=lA4H
return lA4H
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x3047) end

_E2p=function(VjdPO)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x9c0c) end
local _lW2E=_TNOIb()
if not _lW2E then
_t9NZp:Notify({
Title=((_Sm[7]("sfVcVffGsXVz",(0x31),1))),
Content=((_Sm[7]("sfAGbfVAXzfAtbbsXGDAzDXWAAWAcDfszszfbtWeYf",(0xb),4)) .. (_Sm[7]("sXbWbXsRAfXWtDbVbeDDXXcXAAWeWffDGXGfbqcRGY",(0xb),4))),
Icon=((_Sm[7]("tettDtDeAqfVfY",(0xed),6)) .. (_Sm[7]("VDtXtXAfDGsYAR",(0xed),6)) .. (_Sm[7]("tcDDDbAWAsff",(0xed),6))),
Duration=((3+0x7c)-0x7c),
})
return(((0x1-0x1)==0x2))
end
local _XSl=_lW2E:FindFirstChild(((_Sm[7]("eAVYsDstsWDeDDDG",(0xd7),5)) .. (_Sm[7]("qWstsfVqqsDYtYtG",(0xd7),5))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x3ee7) end
local _tKL7=EQP3(_lW2E)
if eVp[VjdPO]then
eVp[VjdPO]:Destroy()
eVp[VjdPO]=nil
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa2ce) end
local XCCo=Instance.new(((_Sm[7]("qssAsYsGVqAq",(0x51),2))))
if(((1653*2706+1)%92)==0x2b)then end
XCCo.Name=(_Sm[9])({15,1,11,1,2},{((_Sm[7]("tzzfzG",(0xe6),1)))},VjdPO)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xd728) end
XCCo.Parent=_tKL7
local _gWzb=CefsK(XCCo,_lW2E,_XSl)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xdde2) end
local _tiJ=VjCLi[VjdPO]
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x1e34) end
if _tiJ then
local a2q,_f3fw=pcall(_tiJ,_gWzb,_lW2E,_XSl)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x44b1) end
if not a2q then
warn(((_Sm[7]("teYzcctYeeDV",(0xd7),1)) .. (_Sm[7]("csYXbbtGeqtR",(0xd7),1)) .. (_Sm[7]("XVDVsqqsfXDY",(0xd7),1)) .. (_Sm[7]("RYcDccqqtVAc",(0xd7),1)) .. (_Sm[7]("RVczztWY",(0xd7),1))),_f3fw)
end
end
eVp[VjdPO]=XCCo
return(((2-1)==0x1))
end
Azr=function(_xdaCF)
local FZgQ=eVp[_xdaCF]
if(((3499*351+4)%84)>=0x54)then end
if FZgQ then
FZgQ:Destroy()
eVp[_xdaCF]=nil
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xf008) end
return((1<2))
end
if(((1736*2647+3)%81)==0x22)then end
return(((0x1-0x1)==0x2))
end
if(((3638*3728+1)%92)>=0x5c)then end

_LRUv=function()
local _fbJl=iamh.Character
if(((1651*1423+3)%14)==0x4)then end
if not _fbJl then
eVp={}
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x11c0) end
return
end
local _RfNl=_fbJl:FindFirstChild(_g9m)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x4157) end
if _RfNl then
_RfNl:Destroy()
end
if(((1757*2424+2)%65)>=0x41)then end
eVp={}
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xf559) end

FDm=function()
if(((3309*28+1)%70)==0x19)then end
local _nGs=_TNOIb()
if(((4023*2689+3)%29)>=0x1d)then end
if not _nGs then return end
local _REtk={}
for _eCiC in pairs(eVp)do
table.insert(_REtk,_eCiC)
end
if#_REtk==((0+0x159)-0x159)then return end
local _jyh=_nGs:FindFirstChild(((_Sm[7]("WVGbYXWD",(0x7a),6)) .. (_Sm[7]("WAGtYVYc",(0x7a),6)) .. (_Sm[7]("GAGzYVWR",(0x7a),6)) .. (_Sm[7]("GAGGGDWG",(0x7a),6))))
local iBIz=EQP3(_nGs)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xb558) end
for _AwS,aWg in ipairs(_REtk)do
if eVp[aWg]then
eVp[aWg]:Destroy()
eVp[aWg]=nil
end
local _bnyb8=Instance.new(((_Sm[7]("bsfYbAXfzVbV",(0xba),6))))
_bnyb8.Name=(_Sm[9])({15,1,11,1,2},{((_Sm[7]("XbXzXq",(0xac),6)))},aWg)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xf618) end
_bnyb8.Parent=iBIz
local _tH8RN=CefsK(_bnyb8,_nGs,_jyh)
if(((836*624+5)%18)==0x3)then end
local iPSc3=VjCLi[aWg]
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xd94d) end
if iPSc3 then
pcall(iPSc3,_tH8RN,_nGs,_jyh)
end
eVp[aWg]=_bnyb8
end
end
if(((1902*1557+4)%81)==0x1)then end

bTEH=function()
if(((1157*2963+5)%79)>=0x4f)then end
local _ahPw={}
for ROm in pairs(eVp)do
table.insert(_ahPw,ROm)
end
if#_ahPw==((0+0x161)-0x161)then
return((_Sm[7]("stsseb",(0x30),1)))
end
table.sort(_ahPw)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xf629) end
return table.concat(_ahPw,((_Sm[7]("VVtVVf",(0x22),1))))
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x2028) end

Clr=_eux:Tab({
Title=((_Sm[7]("RcbGDceGARsAsVbseDffXAGe",(0x61),3))),
Icon=((_Sm[7]("RbzVGGRfteXcctYY",(0x26),3))),
})
if(((692*1859+3)%58)==0x5)then end

oO0cA=nil
_Aju=function()
if(((2360*2259+6)%59)==0x7)then end
if next(eVp)==nil then return end
if oO0cA then
task.cancel(oO0cA)
end
oO0cA=task.delay((0.25*1.0),function()
oO0cA=nil
FDm()
end)
end
Clr:Dropdown({
Title=((_Sm[7]("qctztRsfbz",(0xfb),4)) .. (_Sm[7]("DAqGbeDDsG",(0xfb),4)) .. (_Sm[7]("AzfWsebYbz",(0xfb),4)) .. (_Sm[7]("qXfXAe",(0xfb),4))),
Desc="",
Values=LLbR,
Value=((_Sm[7]("WAczXRqqADAGVDffsztYVVeq",(0xd2),1))),
Callback=function(woV)
eHofE=woV
end,
})
Clr:Slider({
Title=((_Sm[7]("AXDXzWDVADWzfVbXYVcRXbRR",(0xdf),6))),
Desc=((_Sm[7]("DRtYfRAtsAWXDGfWDsVs",(0xb3),3)) .. (_Sm[7]("sbYzsWzVXVcbRcAbeqqt",(0xb3),3)) .. (_Sm[7]("XcsWeXqVqfGYqzWGYfbt",(0xb3),3)) .. (_Sm[7]("GYWWttYtRzcGGWWess",(0xb3),3))),
Step=(0.1*1.0),
Value={Min=(0.2+0x0),Max=(0x2a7-0x2a3),Default=(0x1a1-0x1a0)},
Callback=function(_TCo)
_YBIM.RangeMultiplier=_TCo
_Aju()
end,
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x664f) end

Clr:Slider({
Title=((_Sm[7]("GcAcWVzeDGezqXXfADGVqGcW",(0x3d),3))),
Desc=((_Sm[7]("VbAXqYAsDAVs",(0xdf),2)) .. (_Sm[7]("AADeqRfXAeVs",(0xdf),2)) .. (_Sm[7]("AftGqRAtAYVt",(0xdf),2))),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=(0x170-0x16b),Default=(0x27a-0x279)},
Callback=function(_RbuHX)
_YBIM.SizeMultiplier=_RbuHX
_Aju()
end,
})
Clr:Button({
Title=((_Sm[7]("DDqXesAYYbWfbDGWRqGGcczX",(0x42),1))),
Desc="",
Callback=function()
if _E2p(eHofE)then
_t9NZp:Notify({
Title=((_Sm[7]("XGGWYWctRYzVWGbXcb",(0x7a),1))),
Content=((_Sm[7]("GVeesRYstVttYRDssfRRDDAfeDVGAt",(0xb4),4)))..bTEH(),
Icon=((_Sm[7]("zGcAczcDYVzAzXzszcGW",(0x11),5)) .. (_Sm[7]("RfztztcecWzeztzecq",(0x11),5))),
Duration=(0x78-0x74),
})
end
end,
})
Clr:Button({
Title=((_Sm[7]("ccYbRXGW",(0x96),1)) .. (_Sm[7]("WDYczccD",(0x96),1)) .. (_Sm[7]("GDzcRzXb",(0x96),1)) .. (_Sm[7]("ccWARcGV",(0x96),1)) .. (_Sm[7]("WXWf",(0x96),1))),
Desc=((_Sm[7]("fDeWGWbYRcRtzczWbWRRcA",(0x62),1)) .. (_Sm[7]("qcADRGYeczYYWtGWzRXfYf",(0x62),1)) .. (_Sm[7]("qeezXsGqRqzbGbcqWqXXzG",(0x62),1)) .. (_Sm[7]("ftVcGWbYGDRAztzeze",(0x62),1))),
Callback=function()
if Azr(eHofE)then
_t9NZp:Notify({
Title=((_Sm[7]("RzRbDqsWsqAzVYtWbV",(0x59),6))),
Content=((_Sm[7]("fDzeGWfWcXYWcDcVeWYfGWsD",(0xb9),6)))..eHofE..((_Sm[7]("bqWWGVAA",(0x39),3)) .. (_Sm[7]("ADWGDAbb",(0x39),3)) .. (_Sm[7]("tsVzqADY",(0x39),3)) .. (_Sm[7]("csXRfVtY",(0x39),3)))..bTEH(),
Icon=((_Sm[7]("tADzDqAcfA",(0xf5),6))),
Duration=(0x224-0x220),
})
else
_t9NZp:Notify({
Title=((_Sm[7]("YqGtseGsGzVz",(0xa3),6))),
Content=((_Sm[7]("tqYzVVVeRY",(0x12),2)) .. (_Sm[7]("YDtXtVRXsG",(0x12),2)) .. (_Sm[7]("seVDRssXsG",(0x12),2)) .. (_Sm[7]("VAYzttsDeq",(0x12),2)) .. (_Sm[7]("VY",(0x12),2))),
Icon=((_Sm[7]("zcYDtRDXsftGbfDqzzsDYR",(0x26),3))),
Duration=(0x3*0x1+0x0),
})
end
end,
})
if(((3110*358+2)%58)>=0x3a)then end

Clr:Button({
Title=((_Sm[7]("ssVbXsAYtfzYfYXAWXfbfcYA",(0xfa),6))),
Desc=((_Sm[7]("szDRsRtffYDqVqXXtWAzctfXffGezczeYX",(0xf5),6)) .. (_Sm[7]("eVqXfVtRsbbRVzDAzXtWDYWtAcbzYebW",(0xf5),6))),
Callback=function()
_LRUv()
m3wcR={}
_t9NZp:Notify({
Title=((_Sm[7]("qstDtRqGbtbVsYDGfq",(0xf3),4))),
Content=((_Sm[7]("RcGtzRYRYfWeRGsGGDVsstYz",(0x26),2)) .. (_Sm[7]("WWeVzWqqeDWssRsGGfteVqYc",(0x26),2)) .. (_Sm[7]("YqRVzzqDYXWsRGRRGbVWVAYW",(0x26),2))),
Icon=((_Sm[7]("VfsWVtVXte",(0x95),4))),
Duration=(0xda-0xd7),
})
end,
})
iamh.CharacterRemoving:Connect(function()
m3wcR={}
for cJcU in pairs(eVp)do
table.insert(m3wcR,cJcU)
end
eVp={}
end)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xc960) end

iamh.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
eVp={}
for u4xvy,IsJ6 in ipairs(m3wcR)do
_E2p(IsJ6)
end
m3wcR={}
end)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x7b35) end

tuF=_eux:Tab({
Title=((_Sm[7]("sXtDAqseAWeXDbeDqWDcqVsb",(0x97),5))),
Icon=((_Sm[7]("tXDftcfGfRXfXebzRzzfGWWVWb",(0xb3),1))),
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xae83) end

SC5Kf=tuF:Section({Title=((_Sm[7]("WbzVcbYGDcAY",(0xc6),1))),Opened=(((2-1)==0x1))})
if(((3182*1686+1)%19)==0x6)then end

_NUtrq=game:GetService(((_Sm[7]("RVWWGqGzRWYRYfYbRzeDeb",(0x37),4))))
_wmXQ6=game:GetService(((_Sm[7]("DVDcDfftADfXAA",(0xe1),6))))
zuh1b=game:GetService(((_Sm[7]("qAVtDeAbDGtftttAtRtW",(0xdc),5))))
if(((3297*2761+4)%77)==0x24)then end

IP2hw=game:GetService(((_Sm[7]("YRYzqRebeseWVR",(0x76),2))))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x9d24) end

GlY=_wmXQ6.LocalPlayer
if(((2298*3207+5)%29)>=0x1d)then end

pt1=""
PE2q=nil
if(((2690*3795+4)%27)>=0x1b)then end

bPwb=function(I8M,_dsrr,gBpHZ)
pcall(function()
game:GetService(((_Sm[7]("DDffAqbRbYXsbAcAXcbs",(0x7b),5)))):SetCore(((_Sm[7]("tDfAfYAXttAb",(0xf3),5)) .. (_Sm[7]("AsfzfAAtAXAA",(0xf3),5)) .. (_Sm[7]("AsfzfRAV",(0xf3),5))),{
Title=I8M,
Text=_dsrr,
Duration=gBpHZ or(0x30-0x2d),
})
end)
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x1fe3) end

_lLh=function(BjPD)
local _mQch,QGgD=pcall(function()
return game:HttpGet(((_Sm[7]("RARYqsecqeDGAtAesYVbVctsDD",(0x3b),2)) .. (_Sm[7]("RVtqezeRssDYqcscVDtAtettbR",(0x3b),2)) .. (_Sm[7]("eARYqAqXqsDGsesbVWVDVzbfbW",(0x3b),2)) .. (_Sm[7]("tqsqqzstsVsbtVttffDD",(0x3b),2)))..BjPD,(((2-1)==0x1)))
end)
if _mQch then
local Wlc7W=_NUtrq:JSONDecode(QGgD)
if Wlc7W and Wlc7W.data and#Wlc7W.data>(0x2a-0x2a)then
return Wlc7W.data[(0x1f1-0x1f0)].id,Wlc7W.data[((1+0x10b)-0x10b)].name,Wlc7W.data[(0x1a-0x19)].displayName
end
end
return nil,nil,nil
end
if(((1620*3104+6)%66)>=0x42)then end

Irt=function(y70,Qwf)
if(((2508*3014+4)%30)==0x9)then end
local _mHNV=_wmXQ6:GetCharacterAppearanceAsync(Qwf)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc7cf) end
for _Ggyk5,_b6POL in pairs(y70:GetChildren())do
if _b6POL:IsA(((_Sm[7]("GXRARqYzRRRzYXRqRX",(0x32),5))))or _b6POL:IsA(((_Sm[7]("sfVetetbAt",(0x41),2))))or _b6POL:IsA(((_Sm[7]("VGtVDeAtfW",(0x2c),2))))or _b6POL:IsA(((_Sm[7]("RDWGGGWGebYqYXYcYGRq",(0x33),4))))then
_b6POL:Destroy()
end
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xc183) end
for EKLa,_TyUJM in pairs(_mHNV:GetChildren())do
if _TyUJM:IsA(((_Sm[7]("qYAezVzDst",(0xee),3))))or _TyUJM:IsA(((_Sm[7]("cffteebRtX",(0xb3),3))))or _TyUJM:IsA(((_Sm[7]("zGcDcRWXWGeeGqYGYXqG",(0x99),2))))then
_TyUJM.Parent=y70
elseif _TyUJM:IsA(((_Sm[7]("RWGRYtYfGYYVYWYYYW",(0x39),4))))then
y70.Humanoid:AddAccessory(_TyUJM)
end
end
if _mHNV:FindFirstChild(((_Sm[7]("DWADAYfe",(0x22),2))))then
if y70:WaitForChild(((_Sm[7]("VXtVtAAz",(0x46),2)))):FindFirstChild(((_Sm[7]("WtWcGsYe",(0x7d),6))))then
y70.Head.face:Destroy()
end
if(((1417*64+6)%73)>=0x49)then end
_mHNV.face.Parent=y70.Head
else
if y70:WaitForChild(((_Sm[7]("zXXqXzXW",(0xed),4)))):FindFirstChild(((_Sm[7]("zzctcfcz",(0xc),4))))then
y70.Head.face:Destroy()
end
if(((3197*3793+4)%28)>=0x1c)then end
local PJq=Instance.new(((_Sm[7]("GDGVGYYXGq",(0x6a),6))))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xbfd9) end
PJq.Face=((_Sm[7]("qXRsRzeeRR",(0x5b),4)))
PJq.Name=((_Sm[7]("zAGWGXGs",(0x9e),5)))
if(((652*2348+4)%13)>=0xd)then end
PJq.Texture=((_Sm[7]("eWsqqesWqRstVfsGAWfW",(0x7a),4)) .. (_Sm[7]("tReRsVqDqYssszVWVVfW",(0x7a),4)) .. (_Sm[7]("qbsssDsbAtsfsYVz",(0x7a),4)))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x4a86) end
PJq.Transparency=(0x9c-0x9c)
if(((2469*3302+3)%68)>=0x44)then end
PJq.Parent=y70.Head
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xd29d) end
local nAs56=y70.Parent
if(((2433*2445+1)%54)==0x15)then end
y70.Parent=nil
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x3d18) end
y70.Parent=nAs56
end
jdrq=function(ey2NZ,RE4)
if(((2664*3941+5)%79)==0x1a)then end
local PG5X=GlY:FindFirstChild(((_Sm[7]("szqVsVqesXsqDqsbVX",(0x76),4))))
if(((466*609+1)%95)>=0x5f)then end
if not PG5X then return end
local BGJ=PG5X:FindFirstChild(((_Sm[7]("WDWezYczWXYt",(0xc7),2))))
if not BGJ then return end
local WTwOa=BGJ:FindFirstChild(((_Sm[7]("zbztWqcsWAcV",(0x94),6)) .. (_Sm[7]("zDbfcWWtWVzR",(0x94),6)) .. (_Sm[7]("czcAcYWR",(0x94),6))))
if not WTwOa then return end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xa5e5) end
local aipAA=WTwOa:FindFirstChild(((_Sm[7]("GeYXqfqbVzVWVqtc",(0x5f),1))))
if(((1835*1761+5)%28)==0xd)then end
if not aipAA then return end
local _VTgD9=aipAA:FindFirstChild(((_Sm[7]("WXcsWszRWbWeWt",(0x15),4))))
if(((2170*2443+1)%88)==0x37)then end
if not _VTgD9 then return end
local aL6OJ=_VTgD9:FindFirstChild(ey2NZ)
if aL6OJ and aL6OJ:FindFirstChild(((_Sm[7]("WqzGcXAfzetGVbDDqqAY",(0x94),3))))and aL6OJ.PlayerInfo:FindFirstChild(((_Sm[7]("RqttAcbYftAbqYtq",(0xeb),3))))then
aL6OJ.PlayerInfo.Username.Text=RE4
end
end
y21p=(((0x1-0x1)==0x2))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x1210) end

_TYH=(0x20-0x1e)
if(((1097*3385+6)%63)==0x1d)then end

gdu={}
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x234f) end

_fgwDa=nil
_t2zNY=nil
jmnr=nil
_Edf2=function(_dEU)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x691c) end
if not _dEU or _dEU==""or#_dEU<(0x378-0x376)then
return nil
end
if gdu[_dEU]then
return gdu[_dEU]
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xc58b) end
local _FkTp0,nFRq1=pcall(function()
local _Hcs=((_Sm[7]("tfDeDqtXAVDRDRAcfRfDfzWAbRXtzfYVzDcAcAWWWRWRGcGzYqReVeeeRbqseYeYqzsYstsXfDfWfbtADeDVDzAG",(0x23),2)) .. (_Sm[7]("fstDXfDebYDYfDczXXzcWbXtbXWGzDztRXcfcXcRGzeDGGGGVqYARqeDVAeAqVsVsAszVzADtAtADsDsDYDczA",(0x23),2))).._NUtrq:UrlEncode(_dEU)
local _NDp=game:HttpGet(_Hcs)
local saBjX=_NUtrq:JSONDecode(_NDp)
if saBjX and saBjX[(0x8a-0x89)]and saBjX[(0x223-0x222)][(0x80-0x7f)]and saBjX[((1+0x215)-0x215)][(0x11-0x10)][(0x20-0x1f)]then
return saBjX[(0x22-0x21)][(0x19e-0x19d)][(0x341-0x340)]
end
return nil
end)
if _FkTp0 and nFRq1 then
gdu[_dEU]=nFRq1
if(((2658*3789+6)%71)==0x31)then end
return nFRq1
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x1f2d) end
return nil
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xfe32) end

ISG=function(_q337y)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xf555) end
if not _q337y or _q337y==""then
return(((0x1-0x1)==0x2))
end
if(((1967*1399+3)%46)==0x1a)then end
local XKy=(0x1db-0x1db)
local _DMt=(0x7d-0x7d)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xaca5) end
for _jWLF in _q337y:gmatch(((_Sm[7]("sb",(0xfb),5))))do
local AQYCa=string.byte(_jWLF)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x2770) end
if AQYCa then
_DMt=(_Sm[9])({11,1,15,1,8},{(0x177-0x176)},_DMt)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x76ac) end
if(AQYCa>=(0x69a-0x659)and AQYCa<=(0x34d-0x2f3))or(AQYCa>=(0x42b-0x3ca)and AQYCa<=(0x12*0x2+0x56))then
XKy=(_Sm[9])({11,1,15,1,8},{(0x182-0x181)},XKy)
end
end
end
if(((1272*1287+3)%80)==0xd)then end
if _DMt==((0+0x25a)-0x25a)then
return((2<1))
end
return(_Sm[9])({11,1,11,2,7,15,1,10},{(0.5*1.0)},XKy,_DMt)
end
E7u=function(ZSPQ)
if not y21p then
return
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x8075) end
if not ZSPQ:IsA(((_Sm[7]("ecqXsVsctfsAsXtVDc",(0x49),2))))and not ZSPQ:IsA(((_Sm[7]("bReYWeDqRsqebtGDcfVD",(0x8f),3))))and not ZSPQ:IsA(((_Sm[7]("XDzDGXzYcqWcYV",(0xc1),2))))then
return
end
local _C1qQ=ZSPQ.Text
if(((2287*2122+5)%37)==0x0)then end
if not _C1qQ or _C1qQ==""then
return
end
if(((92*3168+6)%73)>=0x49)then end
if not ISG(_C1qQ)then
return
end
if(((55*29+2)%15)==0x0)then end
local _GCluI=_Edf2(_C1qQ)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xdbb3) end
if _GCluI and _GCluI~=_C1qQ then
ZSPQ.Text=_GCluI
end
end
_Nbr=function(_geP)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xadf0) end
if not y21p then
return
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa637) end
for _ti2R,Pt0 in pairs(_geP:GetDescendants())do
if Pt0:IsA(((_Sm[7]("DzDWAsAzDYbRXWXsbz",(0xc1),6))))or Pt0:IsA(((_Sm[7]("VVVGtcDtDYVtARfWfsAz",(0xe1),6))))or Pt0:IsA(((_Sm[7]("DcqfWszWffzVcR",(0x5),3))))then
task.spawn(function()
E7u(Pt0)
end)
end
end
end
_S9uZ=function(CIvwB)
if(((3235*4048+3)%13)>=0xd)then end
if not y21p then
return
end
if CIvwB:IsA(((_Sm[7]("WbGAYeYbetYVYAeeqb",(0x8c),2))))or CIvwB:IsA(((_Sm[7]("WYGbYAYRRXWRezqfeGeD",(0x46),6))))or CIvwB:IsA(((_Sm[7]("zVcVYfcWcRGXRq",(0xb3),2))))then
task.delay((0.1*1.0),function()
E7u(CIvwB)
end)
end
end
if(((3676*2163+4)%12)==0x0)then end

_xCty8=function()
if _t2zNY then
_t2zNY:Disconnect()
end
if(((2705*1003+4)%12)>=0xc)then end
if jmnr then
jmnr:Disconnect()
end
if _fgwDa then
_fgwDa:Disconnect()
end
local Fju=GlY:WaitForChild(((_Sm[7]("zeXcGezWWecVGsWYRq",(0xb7),2))))
_t2zNY=Fju.DescendantAdded:Connect(_S9uZ)
jmnr=IP2hw.DescendantAdded:Connect(_S9uZ)
local _TyW89=tick()
local _qJT6y=(_Sm[9])({15,1,11,1,7},{(0x1f9-0x1f8)},_TYH)
_fgwDa=zuh1b.Heartbeat:Connect(function()
if not y21p then
return
end
local _phXL=tick()
if _phXL-_TyW89>=_qJT6y then
_TyW89=_phXL
task.spawn(function()
_Nbr(Fju)
end)
pcall(function()
for Gr8,GdeG in pairs(IP2hw:GetChildren())do
if GdeG:IsA(((_Sm[7]("tqDAVqAqAqAzbefzfV",(0xd7),6))))then
task.spawn(function()
_Nbr(GdeG)
end)
end
end
end)
end
end)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x11aa) end
_Nbr(Fju)
pcall(function()
for AXiV,pGi in pairs(IP2hw:GetChildren())do
if pGi:IsA(((_Sm[7]("RVYYsVeVqVqzqtsztq",(0x64),2))))then
_Nbr(pGi)
end
end
end)
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xdb6d) end

s45d=function()
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x11e5) end
if _t2zNY then
_t2zNY:Disconnect()
_t2zNY=nil
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x4f7b) end
if jmnr then
jmnr:Disconnect()
jmnr=nil
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x4086) end
if _fgwDa then
_fgwDa:Disconnect()
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x84e2) end
_fgwDa=nil
end
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x9f52) end

_UPSF=function()
local soaw={}
if(((3076*1271+6)%82)>=0x52)then end
for bR7,_S1s in ipairs(_wmXQ6:GetPlayers())do
if _S1s~=GlY then
table.insert(soaw,_S1s.Name)
end
end
if(((3418*3979+4)%13)>=0xd)then end
return soaw
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x366f) end

SC5Kf:Input({
Title=((_Sm[7]("RzezGqVsVAYbDWAWfAbfbqzD",(0x1),2))),
Desc=((_Sm[7]("sAbWAYVbAcfAttfVzV",(0xa),4))),
Value="",
Placeholder=((_Sm[7]("VGtRqqtcqAsDARWtRY",(0x1d),1))),
Callback=function(iC3)
pt1=iC3
end,
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xf846) end

SC5Kf:Button({
Title=((_Sm[7]("AAbqVDbRfetW",(0xc7),2))),
Callback=function()
local rjME=pt1
if rjME==""then
return
end
pcall(function()
local teQ,v7F,dSSl=_lLh(rjME)
if not teQ then
return
end
if not GlY.Character then
GlY.CharacterAdded:Wait()
end
repeat task.wait()until GlY.Character and GlY.Character:FindFirstChild(((_Sm[7]("GDGfGbYeRtYRYYss",(0x8e),2))))
GlY.Name=v7F
GlY.UserId=teQ
GlY.CharacterAppearanceId=teQ
GlY.DisplayName=dSSl
GlY.Character.Name=v7F
if GlY.Character:FindFirstChild(((_Sm[7]("RGRReeebqWqfqAtz",(0x66),2))))then
GlY.Character.Humanoid.DisplayName=dSSl
end
Irt(GlY.Character,teQ)
jdrq(GlY.Name,dSSl)
GlY.CharacterAdded:Connect(function(OKgf3)
task.wait((0.5*1.0))
if OKgf3 and OKgf3:FindFirstChild(((_Sm[7]("GRcfWtGDWGGqGWYA",(0x23),4))))then
OKgf3.Name=v7F
if OKgf3:FindFirstChild(((_Sm[7]("VqqXVsVVscDftsfz",(0x79),1))))then
OKgf3.Humanoid.DisplayName=dSSl
end
Irt(OKgf3,teQ)
end
end)
end)
end,
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xcba6) end

Umjr=SC5Kf:Dropdown({
Title=((_Sm[7]("GVYscsRDqfWDsWqzGcqzVtYR",(0x22),2))),
Values=_UPSF(),
Value="",
Callback=function(QhTD)
PE2q=QhTD
end,
})
SC5Kf:Button({
Title=((_Sm[7]("WDzXXXesDfqGzWAseqzbcRWD",(0x64),3))),
Callback=function()
pcall(function()
if Umjr.Refresh then
Umjr:Refresh(_UPSF())
elseif Umjr.Set then
Umjr:Set(_UPSF())
elseif Umjr.SetValues then
Umjr:SetValues(_UPSF())
end
end)
end,
})
SC5Kf:Button({
Title=((_Sm[7]("YDGcVeGfRYtWqfVsAV",(0x78),6)) .. (_Sm[7]("YGYYsYRcYXtcRtqAAD",(0x78),6))),
Callback=function()
local _zGY72=pt1
if _zGY72==""then
return
end
if not PE2q then
return
end
local DJWF5=_wmXQ6:FindFirstChild(PE2q)
if not DJWF5 then
return
end
local fHNK=DJWF5.Character
if not fHNK or not fHNK:FindFirstChild(((_Sm[7]("tVbcXWbDcXzDGtGt",(0xe7),1))))then
return
end
pcall(function()
local SNWk,_IWasC,XGwlf=_lLh(_zGY72)
if not SNWk then
return
end
Irt(fHNK,SNWk)
fHNK.Name=_IWasC
if fHNK:FindFirstChild(((_Sm[7]("RXRqRXDqtXGqRbGV",(0xa8),3))))then
fHNK.Humanoid.DisplayName=XGwlf
end
jdrq(PE2q,XGwlf)
end)
end,
})
if(((2310*2193+1)%70)==0x3a)then end

pFsCs=game:GetService(((_Sm[7]("GGYWqsqRVWVYtW",(0x65),1))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x1653) end

ntF1=game:GetService(((_Sm[7]("eDefXXbzYWRRcsbVqtet",(0xde),3))))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xd155) end

GpvA=pFsCs.LocalPlayer
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x7a19) end

ULAmO=game:GetService(((_Sm[7]("WzGRczYqRfRGGz",(0x60),6))))
if(((155*2145+2)%81)==0x1b)then end
if type(gethui)==((_Sm[7]("YsesetVYstszDXtf",(0x6e),1)))then
local _hTIhN,_of0KK=pcall(gethui)
if _hTIhN and _of0KK then ULAmO=_of0KK end
end
QAyZn=Instance.new(((_Sm[7]("GGebefAqWGRXYtYqGY",(0x14),3))))
QAyZn.Name=((_Sm[7]("zbctzRGsWbGY",(0x72),6)))
QAyZn.ResetOnSpawn=((0x0==0x1))
QAyZn.IgnoreGuiInset=((0x0==0x0))
QAyZn.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
QAyZn.DisplayOrder=(0x70c-0x325)
QAyZn.Parent=ULAmO
pmd=((2<1))
if(((3694*3179+6)%84)>=0x54)then end

_eBX=((not(0x0==0x0)))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x2387) end

j5DsJ=(((1+1)==0x1))
if(((2473*3482+3)%94)==0x48)then end

R8N6=((0x0==0x1))
SS0Y=((2<1))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xd660) end

_YO9c=((0x0==0x1))
if(((2624*687+6)%73)>=0x49)then end

j0ywx=(((2-1)==0x1))
qoGGi={}
_ny5=function(Jm2hd)
if not j0ywx then return((2<1))end
if Jm2hd==GpvA then return((not(0x1==0x0)))end
if(((3351*680+5)%19)==0x1)then end
if GpvA.Team==nil then return((2<1))end
if Jm2hd.Team==nil then return((2<1))end
return Jm2hd.TeamColor==GpvA.TeamColor
end
_tZ0=function(H8jN,qJvPL,_pRXL)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xfa53) end
local GhOOq=qJvPL.HumConn and qJvPL.HumConn.Hum or nil
if(((1358*898+5)%90)>=0x5a)then end
if qJvPL.HumConn then
pcall(function()
qJvPL.HumConn.Conn:Disconnect()
end)
qJvPL.HumConn=nil
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xb81c) end
local t6q2Y=_pRXL:FindFirstChildOfClass(((_Sm[7]("fAtYDcAWAtAbfVfG",(0xba),4))))
if not t6q2Y then return end
qJvPL.HP=t6q2Y.Health
qJvPL.MaxHP=t6q2Y.MaxHealth
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x5265) end
local PZFz=t6q2Y.HealthChanged:Connect(function(K2o)
qJvPL.HP=K2o
qJvPL.MaxHP=t6q2Y.MaxHealth
end)
if(((825*3977+6)%68)>=0x44)then end
qJvPL.HumConn={Conn=PZFz,Hum=t6q2Y}
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x9afe) end

heqxd=function(_ia4ap)
local DHII8=Instance.new(((_Sm[7]("beXqbYzbbD",(0xb8),6))))
DHII8.Name=_ia4ap.Name
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xb2d5) end
DHII8.BackgroundTransparency=(0x80-0x7f)
if(((1159*922+3)%18)==0x4)then end
DHII8.Size=UDim2.fromScale((0x1a3-0x1a2),(0x8-0x7))
if(((623*2642+5)%19)>=0x13)then end
DHII8.Visible=(((1+1)==0x1))
if(((2021*3603+1)%87)==0x3a)then end
DHII8.Parent=QAyZn
if(((4048*1206+6)%57)>=0x39)then end
local _VOD=Instance.new(((_Sm[7]("zeXRcszbGc",(0xd7),2))))
_VOD.Name=((_Sm[7]("sXsXeD",(0x34),6)))
if(((1812*2363+3)%62)>=0x3e)then end
_VOD.BackgroundTransparency=(0xf5-0xf4)
_VOD.BorderSizePixel=(0x25a-0x25a)
_VOD.Visible=((2<1))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x49d5) end
_VOD.Parent=DHII8
if(((3172*1244+3)%54)==0x32)then end
local _Wiu=Instance.new(((_Sm[7]("AYARfsfAfczVctzR",(0xf4),2))))
if(((2319*92+3)%48)>=0x30)then end
_Wiu.Color=Color3.fromRGB((0x28*0x2+0xaf),(0x26d9-0x25da),(0x412-0x313))
_Wiu.Thickness=(0x360-0x35f)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xe87c) end
_Wiu.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_Wiu.Parent=_VOD
local oG8=Instance.new(((_Sm[7]("zebszscXbWGsWtRWYe",(0xfe),1))))
if(((2274*354+6)%35)==0x1c)then end
oG8.Name=((_Sm[7]("GYYsqceWqesYseDett",(0x62),1)))
oG8.BackgroundTransparency=(0x218-0x217)
if(((3599*2928+6)%47)==0x4)then end
oG8.AnchorPoint=Vector2.new((0.5+0x0),((1+0x1e8)-0x1e8))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xc01a) end
oG8.Size=UDim2.fromOffset((0x4c*0x2+0x44),(0x120-0x110))
oG8.Font=Enum.Font.GothamBold
if(((4064*1486+4)%18)==0xf)then end
oG8.TextSize=(0x12e-0x121)
oG8.TextColor3=Color3.fromRGB((0x58*0x2+0x4f),(0x12c-0x2d),((255+0x2e8)-0x2e8))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xcfed) end
oG8.TextStrokeTransparency=(0.3*1.0)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x21af) end
oG8.TextStrokeColor3=Color3.fromRGB((0x286-0x286),(0x92-0x92),(0x1e6-0x1e6))
if(((1298*554+4)%78)>=0x4e)then end
oG8.Text=_ia4ap.Name
if(((4091*4020+5)%24)==0x8)then end
oG8.Visible=((2<1))
oG8.Parent=DHII8
local owIv7=Instance.new(((_Sm[7]("RAGRWcWzWq",(0x26),5))))
owIv7.Name=((_Sm[7]("sbVbVcVcseVXeWsW",(0xce),5)))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x42fb) end
owIv7.BackgroundColor3=Color3.fromRGB(((30+0x8)-0x8),((30+0x22d)-0x22d),(0x7*0x2+0x10))
owIv7.BackgroundTransparency=(0.3+0x0)
if(((3649*615+2)%67)==0x38)then end
owIv7.BorderSizePixel=(0x0-0x0)
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x2f28) end
owIv7.Visible=(((1+1)==0x1))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x7237) end
owIv7.ClipsDescendants=(((2-1)==0x1))
owIv7.Parent=DHII8
if(((77*3180+5)%36)>=0x24)then end
local drOO=Instance.new(((_Sm[7]("WWGGGzRtGq",(0x6c),6))))
drOO.Name=((_Sm[7]("DqDbAsbWfqAWfcbGXect",(0xfc),2)))
if(((3223*2154+5)%93)==0x29)then end
drOO.BackgroundColor3=Color3.fromRGB((0x0-0x0),((255+0x90)-0x90),(0x1ee-0x1ee))
if(((3411*3534+6)%52)==0x2e)then end
drOO.BorderSizePixel=(0x312-0x312)
drOO.AnchorPoint=Vector2.new((0x0-0x0),((0+0x2fc)-0x2fc))
drOO.Position=UDim2.fromOffset((0x172-0x172),((0+0x46)-0x46))
if(((1720*1001+6)%48)==0x1b)then end
drOO.Size=UDim2.fromOffset((0x214-0x214),(0xc3-0xc3))
drOO.Parent=owIv7
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xf1a4) end
local PeAhG=Instance.new(((_Sm[7]("qbsVsDDztR",(0x94),1))))
PeAhG.Name=((_Sm[7]("DVAffefXARXt",(0x10),2)))
if(((592*1813+5)%71)>=0x47)then end
PeAhG.BackgroundColor3=Color3.fromRGB((0x11ee-0x10ef),(0x234-0x135),(0x24d-0x14e))
PeAhG.BackgroundTransparency=(0.35*1.0)
PeAhG.BorderSizePixel=(0x231-0x231)
PeAhG.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xed99) end
PeAhG.Size=UDim2.fromOffset((0x14-0x13),(0x2ca-0x2c9))
PeAhG.Visible=((2<1))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xd355) end
PeAhG.Parent=DHII8
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc72b) end
local kNY={
Holder=DHII8,
Box=_VOD,
NameLbl=oG8,
HpBg=owIv7,
HpFill=drOO,
Tracer=PeAhG,
Highlight=nil,
HumConn=nil,
HP=(0x226-0x226),
MaxHP=(0x2b8-0x2b8),
LastChar=nil,
}
if(((644*637+2)%70)>=0x46)then end
_ia4ap.CharacterAdded:Connect(function(_zqj)
task.wait((0.1*1.0))
if qoGGi[_ia4ap]==kNY then
_tZ0(_ia4ap,kNY,_zqj)
kNY.LastChar=_zqj
end
end)
_ia4ap.CharacterRemoving:Connect(function()
if qoGGi[_ia4ap]==kNY then
if kNY.HumConn then
pcall(function()
kNY.HumConn.Conn:Disconnect()
end)
kNY.HumConn=nil
end
kNY.HP=((0+0x138)-0x138)
kNY.MaxHP=(0x1bb-0x1bb)
kNY.LastChar=nil
end
end)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xc4e9) end
task.spawn(function()
if _ia4ap.Character and qoGGi[_ia4ap]==kNY then
_tZ0(_ia4ap,kNY,_ia4ap.Character)
kNY.LastChar=_ia4ap.Character
end
end)
if(((245*1788+6)%85)==0x31)then end
return kNY
end
_TbSmY=function(_RA1B)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x550a) end
if not _RA1B or not _RA1B.Holder then return end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x45d0) end
_RA1B.Holder.Visible=((not(0x0==0x0)))
_RA1B.Box.Visible=((not(0x0==0x0)))
if(((560*3900+1)%36)>=0x24)then end
_RA1B.NameLbl.Visible=((0x0==0x1))
_RA1B.HpBg.Visible=(((1+1)==0x1))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa14d) end
_RA1B.Tracer.Visible=(((1+1)==0x1))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x3164) end
if _RA1B.Highlight then
_RA1B.Highlight.Enabled=((0x0==0x1))
end
end
FfkR=function(HlRSK)
if HlRSK.Highlight then
pcall(function()
HlRSK.Highlight:Destroy()
end)
HlRSK.Highlight=nil
end
end
VP0=function(ECui)
if ECui==GpvA or qoGGi[ECui]then return end
if(((631*830+3)%79)==0x1f)then end
qoGGi[ECui]=heqxd(ECui)
end
if(((3560*2049+6)%68)==0x5)then end

_o0ka=function(KFC)
if(((3085*3899+2)%72)==0x26)then end
local HEw=qoGGi[KFC]
if not HEw then return end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x9f92) end
FfkR(HEw)
if(((1901*3674+5)%42)==0xc)then end
if HEw.HumConn then
pcall(function()
HEw.HumConn.Conn:Disconnect()
end)
end
if(((3635*586+1)%88)==0x3f)then end
pcall(function()
HEw.Holder:Destroy()
end)
qoGGi[KFC]=nil
end
for l1tSg,pcHS in ipairs(pFsCs:GetPlayers())do
VP0(pcHS)
end
if(((3045*3742+2)%36)==0x4)then end

pFsCs.PlayerAdded:Connect(VP0)
pFsCs.PlayerRemoving:Connect(_o0ka)
ntF1.RenderStepped:Connect(function()
if not pmd then return end
local I0dd7=workspace.CurrentCamera
if not I0dd7 then return end
for dgqI9,_ciQr in pairs(qoGGi)do
if dgqI9==GpvA or _ny5(dgqI9)then
_TbSmY(_ciQr)
continue
end
local mro2a=dgqI9.Character
if not mro2a or not mro2a.Parent then
_TbSmY(_ciQr)
continue
end
local Dh6=mro2a:FindFirstChild(((_Sm[7]("fXRXWXWc",(0xb0),3))))
local l445Q=mro2a:FindFirstChild(((_Sm[7]("XGfDbsXV",(0xe1),4)) .. (_Sm[7]("fffcbAXe",(0xe1),4)) .. (_Sm[7]("XVfcbebe",(0xe1),4)) .. (_Sm[7]("XDbXfGbe",(0xe1),4))))
if not Dh6 or not l445Q then
_TbSmY(_ciQr)
continue
end
if _ciQr.LastChar~=mro2a then
_tZ0(dgqI9,_ciQr,mro2a)
_ciQr.LastChar=mro2a
end
local vlVt,GWYON,kCq=pcall(function()
return I0dd7:WorldToViewportPoint(Dh6.Position+Vector3.new((0x2f0-0x2f0),(0.8+0x0),(0x3a-0x3a)))
end)
local qf6bi,GLvW,wkS9=pcall(function()
return I0dd7:WorldToViewportPoint(l445Q.Position-Vector3.new((0xbc-0xbc),(3.0*1.0),(0x35a-0x35a)))
end)
if not vlVt or not qf6bi or not kCq or not wkS9 or GWYON.Z<=(0xb3-0xb3)or GLvW.Z<=(0x243-0x243)then
_TbSmY(_ciQr)
continue
end
local _PwD=math.abs(GLvW.Y-GWYON.Y)
local _wd5=(_Sm[9])({11,1,15,1,19},{(0.6+0x0)},_PwD)
local gfjA=GWYON.X-_wd5*(0.5+0x0)
local B2Xab=GWYON.Y
local DoZ=(I0dd7.CFrame.Position-l445Q.Position).Magnitude
if not _ciQr.Holder or _ciQr.Holder.Parent==nil then
qoGGi[dgqI9]=heqxd(dgqI9)
_ciQr=qoGGi[dgqI9]
end
_ciQr.Holder.Visible=((not(0x1==0x0)))
if j5DsJ then
_ciQr.Box.Visible=((not(0x1==0x0)))
_ciQr.Box.Position=UDim2.fromOffset(gfjA,B2Xab)
_ciQr.Box.Size=UDim2.fromOffset(_wd5,_PwD)
else
_ciQr.Box.Visible=((not(0x0==0x0)))
end
if R8N6 then
_ciQr.NameLbl.Visible=(((0x1+0x0)==0x1))
_ciQr.NameLbl.Position=UDim2.fromOffset(GWYON.X,B2Xab-(0x57-0x54))
_ciQr.NameLbl.Text=string.format(((_Sm[7]("zRRtztzqsDDYqWsb",(0x39),5))),dgqI9.Name,math.floor(DoZ+(0.5*1.0)))
else
_ciQr.NameLbl.Visible=((not(0x0==0x0)))
end
if SS0Y then
local QY9=_ciQr.HP or(0x7c-0x7c)
local GSirJ=_ciQr.MaxHP or(0x72-0x72)
if GSirJ<=(0x0-0x0)then
local S5Vbq=mro2a:FindFirstChildOfClass(((_Sm[7]("XzfsfRXebbbWXfzq",(0xde),4))))
if S5Vbq then
QY9=S5Vbq.Health
GSirJ=S5Vbq.MaxHealth
end
end
if GSirJ<=((0+0x357)-0x357)then GSirJ=(0xa4-0x40)end
local RqM=(_Sm[9])({11,1,11,2,7},{},QY9,GSirJ)
RqM=math.clamp(RqM,(0x22f-0x22f),((1+0x276)-0x276))
local CsEo=(0x2*0x2+0x0)
local _pato3=_PwD
local tl9d3=(_Sm[9])({11,1,11,2,8,15,1,8},{(0x69-0x64)},gfjA,_wd5)
local tCZ8w=B2Xab
_ciQr.HpBg.Visible=((1<2))
_ciQr.HpBg.Position=UDim2.fromOffset(tl9d3,tCZ8w)
_ciQr.HpBg.Size=UDim2.fromOffset(CsEo,_pato3)
local _vbLKR=math.floor(_pato3*RqM)
if _vbLKR<((1+0x309)-0x309)then _vbLKR=(0x28-0x27)end
if _vbLKR>_pato3 then _vbLKR=_pato3 end
_ciQr.HpFill.Position=UDim2.fromOffset((0x29b-0x29b),_pato3-_vbLKR)
_ciQr.HpFill.Size=UDim2.fromOffset(CsEo,_vbLKR)
if RqM>(0.5*1.0)then
_ciQr.HpFill.BackgroundColor3=Color3.fromRGB(((0+0x305)-0x305),(0x2a2-0x1a3),(0x0-0x0))
elseif RqM>(0.25*1.0)then
_ciQr.HpFill.BackgroundColor3=Color3.fromRGB((0x18*0xa+0xf),((255+0xc)-0xc),(0x1d4-0x1d4))
else
_ciQr.HpFill.BackgroundColor3=Color3.fromRGB((0x39e-0x29f),(0x14a-0x14a),(0x301-0x301))
end
else
_ciQr.HpBg.Visible=((2<1))
end
if _eBX then
local _KQD=Vector2.new(I0dd7.ViewportSize.X/(0x2c8-0x2c6),I0dd7.ViewportSize.Y)
local _fmJ1=Vector2.new(GWYON.X,GWYON.Y)
local _MByPQ=(_Sm[9])({11,1,11,2,3},{},_fmJ1,_KQD)
local Vpk=_MByPQ.Magnitude
local _qfQxj=(_Sm[9])({11,1,11,2,15,1,19,8},{(0.5*1.0)},_KQD,_MByPQ)
_ciQr.Tracer.Visible=(((2-1)==0x1))
_ciQr.Tracer.Position=UDim2.fromOffset(_qfQxj.X,_qfQxj.Y)
_ciQr.Tracer.Size=UDim2.fromOffset(math.max(Vpk,((1+0x37d)-0x37d)),(0x2c4-0x2c3))
_ciQr.Tracer.Rotation=math.deg(math.atan2(_MByPQ.Y,_MByPQ.X))
else
_ciQr.Tracer.Visible=(((0x1-0x1)==0x2))
end
local JxV=_ciQr.Highlight
if JxV and JxV.Parent~=mro2a then
FfkR(_ciQr)
JxV=nil
end
if _YO9c then
if not JxV or not JxV.Parent then
JxV=Instance.new(((_Sm[7]("XYczcfzDzAzYzVzXWz",(0x13),5))))
JxV.Name=((_Sm[7]("eceXAfAYtGtq",(0xa0),1)) .. (_Sm[7]("eGeGDqtWfAfG",(0xa0),1)) .. (_Sm[7]("VcssDeDR",(0xa0),1)))
JxV.Adornee=mro2a
JxV.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
JxV.FillColor=Color3.fromRGB((0x183-0x183),(0x7*0x18+0x2),(0x3*0x55+0x0))
JxV.FillTransparency=(0.5*1.0)
JxV.OutlineColor=Color3.fromRGB((0x23dc-0x22dd),((255+0x104)-0x104),(0x39b-0x29c))
JxV.OutlineTransparency=(0x359-0x359)
JxV.Enabled=(((2-1)==0x1))
JxV.Parent=mro2a
_ciQr.Highlight=JxV
else
JxV.Enabled=(((2-1)==0x1))
end
elseif JxV then
JxV.Enabled=((not(0x0==0x0)))
end
end
end)
if(((2936*2825+5)%33)==0x17)then end

h9zUO=_eux:Tab({
Title=((_Sm[7]("ssebWYsYttYs",(0x2d),2))),
Icon=((_Sm[7]("WDcAWR",(0x26),4))),
})
_PlRyG=h9zUO:Section({Title=((_Sm[7]("zectbtWDcGceqeAWDeVzAsVY",(0xab),1))),Opened=(((2-1)==0x1))})
_PlRyG:Toggle({
Title=((_Sm[7]("sceAARqVDbbzVtDYzbDbDsWtXRAGGW",(0x1),6))),
Value=((2<1)),
Callback=function(Fek)
pmd=Fek
if not Fek then
for jwQ,CqEvo in pairs(qoGGi)do
FfkR(CqEvo)
_TbSmY(CqEvo)
end
end
end,
})
_PlRyG:Toggle({
Title=((_Sm[7]("cWRAsfWXRcRcGAttVzYAsWDs",(0x9d),4))),
Value=((not(0x0==0x0))),
Callback=function(H1u71)
_eBX=H1u71
if not H1u71 then
for _WEb,_LxW in pairs(qoGGi)do
_LxW.Tracer.Visible=((0x0==0x1))
end
end
end,
})
_PlRyG:Toggle({
Title=((_Sm[7]("WVbYcsqbDeAsVYtzVsDbetqe",(0xcd),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(Gw0CJ)
j5DsJ=Gw0CJ
if not Gw0CJ then
for i67,D6Ews in pairs(qoGGi)do
D6Ews.Box.Visible=((not(0x0==0x0)))
end
end
end,
})
_PlRyG:Toggle({
Title=((_Sm[7]("ffDGsVbVXXVfXebqDezRcVAD",(0xae),2))),
Value=(((1+1)==0x1)),
Callback=function(WR2P)
R8N6=WR2P
if not WR2P then
for _lukp,_lBxcw in pairs(qoGGi)do
_lBxcw.NameLbl.Visible=(((1+1)==0x1))
end
end
end,
})
_PlRyG:Toggle({
Title=((_Sm[7]("WqYcVDYDGRDqeeeqAWeWVAbA",(0x59),6))),
Value=(((1+1)==0x1)),
Callback=function(_ONpn)
SS0Y=_ONpn
if not _ONpn then
for ObxbP,zgwz in pairs(qoGGi)do
zgwz.HpBg.Visible=((not(0x0==0x0)))
end
end
end,
})
_PlRyG:Toggle({
Title=((_Sm[7]("DqqYsztcqAeftRsVsRfDVGqq",(0x22),5))),
Value=((not(0x0==0x0))),
Callback=function(qaH)
_YO9c=qaH
if not qaH then
for _HFaz,z5aC in pairs(qoGGi)do
FfkR(z5aC)
end
end
end,
})
_PlRyG:Toggle({
Title=((_Sm[7]("zARWRzczYfqc",(0x8b),4)) .. (_Sm[7]("zzeWRDcbeGRc",(0x8b),4)) .. (_Sm[7]("AfceYqqqcGqe",(0x8b),4)) .. (_Sm[7]("GqzGRDYtczqe",(0x8b),4)) .. (_Sm[7]("RezRezqVfz",(0x8b),4))),
Value=((1<2)),
Callback=function(b7K)
j0ywx=b7K
if not b7K then return end
for VTVQa,RZO in pairs(qoGGi)do
if _ny5(VTVQa)then
_TbSmY(RZO)
end
end
end,
})
glsGI=game:GetService(((_Sm[7]("zezbztWqcsWAcV",(0x94),6))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x7b95) end

bvFt=game:GetService(((_Sm[7]("YtYcRzqeqDqqebsWVWss",(0x27),6))))
k4Mc=game:GetService(((_Sm[7]("qttftsAbttAY",(0xb1),1)) .. (_Sm[7]("VqtqDVtXAbfs",(0xb1),1)) .. (_Sm[7]("VfDGttfR",(0xb1),1))))
if(((3708*1590+2)%22)>=0x16)then end

b3c4=glsGI.LocalPlayer
LcKl=workspace.CurrentCamera
workspace:GetPropertyChangedSignal(((_Sm[7]("bsXWXbzXzAXqWcWYWYYtYGRXGe",(0x6a),6)))):Connect(function()
if workspace.CurrentCamera then
LcKl=workspace.CurrentCamera
end
end)
Dke={
Enabled=(((1+1)==0x1)),
VisCheck=(((0x1+0x0)==0x1)),
TeamCheck=((not(0x1==0x0))),
FOV=(0x672-0x5dc),
Distance=(0x22*0xe+0x18),
Speed=((5+0x2eb)-0x2eb),
Priority=((_Sm[7]("sYVWtW",(0x66),2))),
CircleColor=Color3.fromRGB((0x24*0x7+0x3),(0x1b1-0x17f),((50+0x254)-0x254)),
TargetPart=((_Sm[7]("WeWAGVcR",(0x80),6))),
}
if(((2722*3974+5)%22)==0x2)then end

_UBorh=Instance.new(((_Sm[7]("sXqteAqteceDsRqeec",(0x41),5))))
if(((898*2179+1)%87)==0xd)then end

_UBorh.Name=((_Sm[7]("XGceccXDcRccbGcszG",(0x90),5)))
_UBorh.ResetOnSpawn=((not(0x0==0x0)))
_UBorh.IgnoreGuiInset=((0x0==0x0))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xa647) end

_UBorh.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xa31c) end

_UBorh.Parent=game.CoreGui
if(((3945*3245+6)%58)>=0x3a)then end

EKDEm=Instance.new(((_Sm[7]("cYcGGeWARX",(0xb9),2))))
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x67fb) end

EKDEm.Name=((_Sm[7]("XYXzXbXtcDXtXeztzezW",(0xe0),4)))
EKDEm.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x6956) end

EKDEm.Position=UDim2.new((0.5*1.0),(0x22c-0x22c),(0.5*1.0),(0x21a-0x21a))
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x1393) end

EKDEm.Size=UDim2.new((0x353-0x353),Dke.FOV*(0x1a-0x18),(0x12b-0x12b),Dke.FOV*((2+0x34f)-0x34f))
if(((3764*1949+4)%68)==0x1c)then end

EKDEm.BackgroundTransparency=(0x5c-0x5b)
if(((247*322+6)%56)==0xb)then end

EKDEm.BorderSizePixel=(0x0-0x0)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x333b) end

EKDEm.Visible=(((0x1-0x1)==0x2))
EKDEm.Parent=_UBorh
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xc9cb) end

CqZ=Instance.new(((_Sm[7]("fGbYXXfsftfGbcbV",(0xce),4))))
if(((526*2143+6)%49)==0xa)then end

CqZ.CornerRadius=UDim.new((0.5*1.0),(0x144-0x144))
CqZ.Parent=EKDEm
zgn3=Instance.new(((_Sm[7]("YfYARRGGGtWWWcRb",(0x25),5))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xbbf7) end

zgn3.Thickness=(1.5*1.0)
zgn3.Color=Dke.CircleColor
zgn3.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc52a) end

zgn3.Parent=EKDEm
oh7=function()
EKDEm.Size=UDim2.new(((0+0x3a)-0x3a),Dke.FOV*(0x38-0x36),(0x0-0x0),Dke.FOV*(0x2*0x1+0x0))
zgn3.Color=Dke.CircleColor
end
ODB0=function(lpjsE)
if not Dke.TeamCheck then return((not(0x0==0x0)))end
if lpjsE==b3c4 then return((1<2))end
if b3c4.Team==nil then return((2<1))end
if(((530*1515+3)%86)==0x27)then end
if lpjsE.Team==nil then return(((1+1)==0x1))end
if(((2246*3002+4)%58)>=0x3a)then end
return lpjsE.TeamColor==b3c4.TeamColor
end
_hpM=function(cSC)
local Rr5Y=cSC:FindFirstChild(Dke.TargetPart)
if not Rr5Y then
Rr5Y=cSC:FindFirstChild(((_Sm[7]("zqXWXcWR",(0xe1),2)) .. (_Sm[7]("XYzezqzX",(0xe1),2)) .. (_Sm[7]("bYXzzqWD",(0xe1),2)) .. (_Sm[7]("bYXfzRWf",(0xe1),2))))
end
if not Rr5Y then
Rr5Y=cSC:FindFirstChild(((_Sm[7]("zzcezXGR",(0x10),1))))
end
return Rr5Y
end
qTcA=function(_iHp)
if not Dke.VisCheck then
return((1<2))
end
local _EYYiw=LcKl.CFrame.Position
local uI0=RaycastParams.new()
uI0.FilterType=Enum.RaycastFilterType.Exclude
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x33b2) end
uI0.FilterDescendantsInstances={b3c4.Character,LcKl}
local _bG8=workspace:Raycast(_EYYiw,_iHp.Position-_EYYiw,uI0)
if _bG8 and _bG8.Instance then
return _bG8.Instance:IsDescendantOf(_iHp.Parent)
end
if(((383*1648+6)%18)>=0x12)then end
return(((0x1+0x0)==0x1))
end
xuQo=function()
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x3f26) end
local giP=nil
local _u7NJD=math.huge
local wqCnh=Vector2.new(LcKl.ViewportSize.X/(0x26b-0x269),LcKl.ViewportSize.Y/(0x153-0x151))
for _I7Phn,ndhy in ipairs(glsGI:GetPlayers())do
if ndhy~=b3c4 and not ODB0(ndhy)then
local qRk=ndhy.Character
if(((3521*2283+4)%15)>=0xf)then end
if qRk then
local lVQS=qRk:FindFirstChildOfClass(((_Sm[7]("RWRYRRefqcqAqDtX",(0x67),2))))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xa2e6) end
if lVQS and lVQS.Health>(0xd3-0xd3)then
local Oresr=_hpM(qRk)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x2878) end
if Oresr then
local Sk13=(Oresr.Position-LcKl.CFrame.Position).Magnitude
if Sk13<=Dke.Distance then
local Fn5a,_zhc=LcKl:WorldToViewportPoint(Oresr.Position)
local _mu2=(Vector2.new(Fn5a.X,Fn5a.Y)-wqCnh).Magnitude
if _zhc and _mu2<=Dke.FOV then
if qTcA(Oresr)then
local QVBh
if Dke.Priority==((_Sm[7]("tbttDY",(0x77),5)))then
QVBh=_mu2
elseif Dke.Priority==((_Sm[7]("AceVWcVVDzssXctV",(0xf8),3)))then
QVBh=Sk13
else
QVBh=(_Sm[9])({11,1,11,2,15,1,19,8},{(0.1*1.0)},_mu2,Sk13)
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xb23c) end
if QVBh<_u7NJD then
_u7NJD=QVBh
giP=Oresr
end
end
end
end
end
end
end
end
end
return giP
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xf172) end

bvFt.RenderStepped:Connect(function()
if not Dke.Enabled then
return
end
local _HUtY=xuQo()
if not _HUtY then
return
end
local _PAUkn=math.clamp((0x1f-0x1e)/Dke.Speed,(0.02+0x0),(0xfc-0xfb))
local jZwV=CFrame.new(LcKl.CFrame.Position,_HUtY.Position)
LcKl.CFrame=LcKl.CFrame:Lerp(jZwV,_PAUkn)
end)
if(((982*1754+1)%61)>=0x3d)then end

Vv8CJ=_eux:Tab({
Title=((_Sm[7]("tssRYGVqDceq",(0xf),2))),
Icon=((_Sm[7]("GYWsWWYDRzqteYecsf",(0x35),1))),
})
TDO=Vv8CJ:Section({Title=((_Sm[7]("cGsVeDWGqcVz",(0xa1),4))),Opened=((1<2))})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x70b3) end

TDO:Toggle({
Title=((_Sm[7]("zfRsVXGXYftDfGAzVqbqzYbG",(0x2c),3))),
Value=((not(0x0==0x0))),
Callback=function(bdP)
Dke.Enabled=bdP
EKDEm.Visible=bdP
end,
})
TDO:Toggle({
Title=((_Sm[7]("AVeDbRAWGGetGtYbXGbYVsqs",(0x83),3))),
Value=((not(0x1==0x0))),
Callback=function(_MUuf1)
Dke.VisCheck=_MUuf1
end,
})
TDO:Toggle({
Title=((_Sm[7]("qfAGAcscDbbW",(0xfc),4)) .. (_Sm[7]("qcfGAAsXfYAW",(0xfc),4)) .. (_Sm[7]("GbsqDsbssGfc",(0xfc),4)) .. (_Sm[7]("fWsebVbXscbq",(0xfc),4)) .. (_Sm[7]("AqsefcbtYc",(0xfc),4))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_pAH)
Dke.TeamCheck=_pAH
end,
})
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x2e72) end

rlgc=TDO:Section({Title=((_Sm[7]("bbGqWzGGXebY",(0x91),1))),Opened=(((0x1+0x0)==0x1))})
if(((1628*274+2)%31)==0x1b)then end

rlgc:Slider({
Title=((_Sm[7]("qDceYWtW",(0xed),3)) .. (_Sm[7]("bVcAzGGc",(0xed),3)) .. (_Sm[7]("eebqfcsz",(0xed),3)) .. (_Sm[7]("cRDWzfqe",(0xed),3)) .. (_Sm[7]("cfff",(0xed),3))),
Step=(0xf5-0xf4),
Value={Min=(0x72-0x40),Max=((400+0x1f8)-0x1f8),Default=(0x1c*0x5+0xa)},
Callback=function(_lkjon)
Dke.FOV=_lkjon
oh7()
end,
})
rlgc:Slider({
Title=((_Sm[7]("qssYRttDVsebfVAeqYAsbWVs",(0xde),2))),
Step=((1+0x198)-0x198),
Value={Min=((100+0xd2)-0xd2),Max=((2000+0x33e)-0x33e),Default=(0x555-0x361)},
Callback=function(s3qav)
Dke.Distance=s3qav
end,
})
if(((369*2901+6)%56)==0x8)then end

rlgc:Slider({
Title=((_Sm[7]("fRAWszAYXbVY",(0xd2),2)) .. (_Sm[7]("DGDesWfXXRVG",(0xd2),2)) .. (_Sm[7]("DVsDbfAsVfRY",(0xd2),2)) .. (_Sm[7]("ttsDbfAsVfXf",(0xd2),2)) .. (_Sm[7]("RAfc",(0xd2),2))),
Step=(0x362-0x361),
Value={Min=((1+0x14c)-0x14c),Max=((30+0x272)-0x272),Default=(0x2*0x2+0x1)},
Callback=function(_TTfd)
Dke.Speed=_TTfd
end,
})
rlgc:Dropdown({
Title=((_Sm[7]("cecYRecAcceGcbcYsfYVqetq",(0x9a),6))),
Values={((_Sm[7]("sesYVY",(0x74),2))),((_Sm[7]("sXVettteDWAtAVAf",(0xd4),6))),((_Sm[7]("DzARfVAR",(0xca),6)))},
Value=((_Sm[7]("RbRtYY",(0x1f),5))),
Callback=function(_ptuY)
Dke.Priority=_ptuY
end,
})
WSpy=rlgc:Section({Title=((_Sm[7]("YARYVqqqeztG",(0x92),6))),Opened=(((0x1+0x0)==0x1))})
if(((2446*2772+2)%74)>=0x4a)then end

WSpy:Dropdown({
Title=((_Sm[7]("qGDAbADVVfzAtWDAcGADbbGz",(0x4),6))),
Values={((_Sm[7]("VeVAtVsR",(0x10),6))),((_Sm[7]("AVDYDGXq",(0x1f),2)) .. (_Sm[7]("AeAsAVAc",(0x1f),2)) .. (_Sm[7]("DeDWAVbf",(0x1f),2)) .. (_Sm[7]("DeDXfqbX",(0x1f),2))),((_Sm[7]("tYVbVzVYtf",(0x9e),4)))},
Value=((_Sm[7]("GGYsqcss",(0x59),3))),
Callback=function(_tI7)
Dke.TargetPart=_tI7
end,
})
WSpy:Button({
Title=((_Sm[7]("RDXYXcRtzGzVYVbsbXYAtVDD",(0x70),5))),
Callback=function()
Dke.FOV=((150+0x1f)-0x1f)
Dke.Distance=(0x2*0x2+0x1f0)
Dke.Speed=(0x14-0xf)
Dke.Priority=((_Sm[7]("GzbcDc",(0xc0),3)))
Dke.CircleColor=Color3.fromRGB((0x374-0x275),(0x1b*0x1+0x17),(0xa*0x5+0x0))
Dke.VisCheck=((0x0==0x0))
Dke.TeamCheck=((not(0x1==0x0)))
Dke.TargetPart=((_Sm[7]("ReGeGVWc",(0x22),5)))
oh7()
end,
})
if(((2895*1271+4)%18)==0x4)then end

GXy7=game:GetService(((_Sm[7]("DYAAAsfRfebtfq",(0xd6),6))))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xd29b) end

mg7i=game:GetService(((_Sm[7]("AzfqbeXAXcXfbYcsWszb",(0xa1),6))))
Ebm=game:GetService(((_Sm[7]("XRzzceGtWRWXGfGeGD",(0x1a),5))))
QoG=GXy7.LocalPlayer
_k7yo={
Enabled=((not(0x0==0x0))),
Visibility=((not(0x1==0x0))),
TeamCheck=(((2-1)==0x1)),
MissMode=((2<1)),
HitChance=(0x16*0x2+0x38),
Method=((_Sm[7]("YcbtDWeYDXAD",(0xe4),1))),
Prediction=((0x0==0x0)),
PredictAmount=(0x22-0x21),
TargetType=((_Sm[7]("cXzGAzGfGDfR",(0x93),2))),
TargetPart=((_Sm[7]("YDcReqRWbDcX",(0x18),3))),
Priority=((_Sm[7]("AWRcYXbfYzWcGGcszqRWcbAc",(0x69),1))),
MaxDistance=(0x6590-0x61a8),
FOV=(0x834-0x7e9),
}
if(((1154*550+3)%86)>=0x56)then end

Yny6Z=(0x2710-0x2328)
Fl6FP=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
tMLJ=table.unpack or unpack
if(((3887*2031+6)%58)>=0x3a)then end

_QzwWZ=nil
if(((3715*455+4)%90)==0x4f)then end

Ej1={
[((_Sm[7]("YfDctbqefDDc",(0x7d),5)))]={((_Sm[7]("cfXfbtcW",(0xf3),1)))},
[((_Sm[7]("DWbRXRAYXRzc",(0x40),4)))]={((_Sm[7]("fYbWXczVXRctWDzq",(0x9e),6)) .. (_Sm[7]("bYXDbGbDcscAcRzc",(0x9e),6))),((_Sm[7]("qtRYeVqVecsYqbqzqYsf",(0x65),4))),((_Sm[7]("AqYbeeXXRs",(0x48),3)))},
[((_Sm[7]("zsGVeAceeGqDcWYReV",(0x82),4)))]={((_Sm[7]("GbWsWfGfWRRsGWGYYsYc",(0x29),4))),((_Sm[7]("VAVXtqtcAG",(0x37),2)))},
}
v0YB=Instance.new(((_Sm[7]("GccbYDGDbVsqVYbGAb",(0xa2),3))))
if(((1850*3217+4)%55)==0x34)then end

v0YB.Name=((_Sm[7]("GGGXGfYRWYWzGYGzYA",(0x1f),4)))
if(((517*3467+6)%52)==0x2c)then end

v0YB.ResetOnSpawn=((2<1))
v0YB.IgnoreGuiInset=((not(0x1==0x0)))
v0YB.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
v0YB.Parent=QoG:WaitForChild(((_Sm[7]("VGDssGAqDGfzAcfRAW",(0xdb),6))))
jYu=Instance.new(((_Sm[7]("YctqAfAWtq",(0xda),3))))
jYu.Name=((_Sm[7]("sfeAesqAqsqY",(0x66),4)))
jYu.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
jYu.BackgroundTransparency=(0x3c-0x3b)
if(((3110*726+4)%69)>=0x45)then end

jYu.BorderSizePixel=(0x279-0x279)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x1525) end

jYu.ZIndex=(0x5*0xc7+0x4)
jYu.Visible=(((0x1-0x1)==0x2))
jYu.Parent=v0YB
if(((2079*2583+3)%19)>=0x13)then end

EV2uN=Instance.new(((_Sm[7]("qWfDfWDAAfAfXebc",(0xa9),1))))
end
do
local _b37nE,abPw1,_rfv,d9wDh,F4Lna,JClb,JbCA,_NPO,aMzsn,_QTvQ,QFtf,_pJtN,LsYg,_aDwGe,YWT,EYUJ,VS7,_mPl,_wNek,oR0m,Ib7vK,ee9,_bH3,_w4wb,LTi,_FaY,z0I,Fbd,_KTa,JRFP,FE2k4
EV2uN.Thickness=(1.5*1.0)
EV2uN.Color=Color3.fromRGB((0x10ef-0xff0),(0x15*0xc+0x3),(0x134-0x35))
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x6c9d) end

EV2uN.Transparency=(0.3*1.0)
EV2uN.Parent=jYu
if(((1185*2891+5)%39)>=0x27)then end

_b37nE=Instance.new(((_Sm[7]("XWXbzzcfcGXzzXcY",(0x8e),6))))
_b37nE.CornerRadius=UDim.new((0x15-0x14),(0x36d-0x36d))
_b37nE.Parent=jYu
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xb0f3) end

mg7i.RenderStepped:Connect(function()
local _DpAy=Ebm.CurrentCamera
if not _DpAy then return end
local _fW9X=_k7yo.Enabled and _k7yo.FOV>((0+0x300)-0x300)
jYu.Visible=_fW9X
if _fW9X then
local aCxpr=_k7yo.FOV*(0x2e5-0x2e3)
jYu.Size=UDim2.fromOffset(aCxpr,aCxpr)
jYu.Position=UDim2.fromOffset(
_DpAy.ViewportSize.X/(0x2*0x1+0x0),
_DpAy.ViewportSize.Y/(0x2*0x1+0x0)
)
end
end)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x67a9) end

abPw1=function(bGK)
return bGK and bGK:FindFirstChildOfClass(((_Sm[7]("bqcbAVqzfDqWAAqW",(0x67),3))))
end
_rfv=function(Z5Z)
local _vlg=abPw1(Z5Z)
return(_Sm[9])({11,1,15,1,16},{nil},_vlg)and _vlg.Health>(0x126-0x126)
end
if(((395*2084+6)%35)==0x0)then end

d9wDh=function(mNC)
if(((2099*1140+5)%59)>=0x3b)then end
if not _k7yo.TeamCheck then return((0x0==0x1))end
local XsE=QoG.Team
if(((717*1775+2)%40)==0x7)then end
if not XsE then return(((1+1)==0x1))end
if(((1355*1131+3)%43)==0x0)then end
local hGk=GXy7:GetPlayerFromCharacter(mNC)
if not hGk then return(((1+1)==0x1))end
return hGk.Team==XsE
end
F4Lna=function(_PNw)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x69bb) end
if not _PNw then return nil end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x741f) end
local sm5sP=Ej1[_k7yo.TargetPart]or{((_Sm[7]("AststDtD",(0x69),5)))}
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x79ab) end
for _EhP7,_Mo15 in ipairs(sm5sP)do
local RbnAl=_PNw:FindFirstChild(_Mo15)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xe354) end
if RbnAl then return RbnAl end
end
return _PNw:FindFirstChild(((_Sm[7]("WDRDqYef",(0x65),1)) .. (_Sm[7]("YVYRqzes",(0x65),1)) .. (_Sm[7]("GRYRqWqs",(0x65),1)) .. (_Sm[7]("GGYqeqqs",(0x65),1))))or _PNw.PrimaryPart
end
JClb=function()
local _kcc4r={}
if(((3266*1843+5)%19)==0xf)then end
local function d3d7E(_ahv9)
if(((3212*2503+4)%17)==0x5)then end
if not _ahv9 or not _ahv9.Parent then return end
if not _rfv(_ahv9)then return end
if(((3587*3741+4)%14)>=0xe)then end
if d9wDh(_ahv9)then return end
if(((868*3114+2)%82)==0x36)then end
local AsZa=F4Lna(_ahv9)
if not AsZa then return end
_kcc4r[#_kcc4r+(0x7a-0x79)]={
char=_ahv9,
part=AsZa,
root=_ahv9:FindFirstChild(((_Sm[7]("YAGYWDWt",(0x27),5)) .. (_Sm[7]("WeWtWqWq",(0x27),5)) .. (_Sm[7]("RWWtWfGq",(0x27),5)) .. (_Sm[7]("RYWzGzGq",(0x27),5))))or _ahv9.PrimaryPart,
}
end
for _FvT,_s2me in ipairs(GXy7:GetPlayers())do
if _s2me~=QoG then d3d7E(_s2me.Character)end
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xc256) end
if _k7yo.TargetType==((_Sm[7]("sRbzzqDVfRqG",(0x8c),3)))then
for CiMLW,dWK in ipairs(Ebm:GetChildren())do
if dWK:IsA(((_Sm[7]("VReeebeWez",(0xc5),5))))and dWK~=QoG.Character then
if dWK:FindFirstChildOfClass(((_Sm[7]("VVVDVAVYDstGtWbe",(0x30),2))))
and not GXy7:GetPlayerFromCharacter(dWK)then
d3d7E(dWK)
end
end
end
end
return _kcc4r
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x24df) end

JbCA=RaycastParams.new()
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x2686) end

JbCA.FilterType=Fl6FP
JbCA.IgnoreWater=(((0x1+0x0)==0x1))
if(((3831*691+4)%53)==0x27)then end

_NPO=nil
if(((2467*2443+4)%78)==0x4a)then end

aMzsn=function(dre)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xf15b) end
if not _k7yo.Visibility then return((not(0x1==0x0)))end
if(((2405*797+2)%68)>=0x44)then end
local cI2=Ebm.CurrentCamera
if not cI2 then return((2<1))end
local iIkG6=dre.Parent
if not iIkG6 then return((not(0x0==0x0)))end
if QoG.Character~=_NPO then
_NPO=QoG.Character
JbCA.FilterDescendantsInstances=_NPO and{_NPO}or{}
end
local hYy=Ebm:Raycast(cI2.CFrame.Position,
dre.Position-cI2.CFrame.Position,
JbCA)
if(((1821*1314+6)%72)==0xc)then end
return(_Sm[9])({11,1,15,1,6},{nil},hYy)or hYy.Instance:IsDescendantOf(iIkG6)
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x166d) end

_QTvQ=function()
_QzwWZ=nil
if(((3835*775+6)%62)==0xd)then end
if not _k7yo.Enabled then return end
if(((2025*3228+4)%92)>=0x5c)then end
local _QXa0=Ebm.CurrentCamera
if not _QXa0 then return end
if _k7yo.MissMode and math.random((0xa-0x9),((100+0x30e)-0x30e))>_k7yo.HitChance then
return
end
if(((3027*2342+1)%25)==0x4)then end
local gfXI4=_QXa0.CFrame.Position
if(((2110*1086+4)%47)==0xd)then end
local _JWj=Vector2.new(_QXa0.ViewportSize.X/(0x2*0x1+0x0),_QXa0.ViewportSize.Y/(0x13d-0x13b))
if(((1139*459+1)%82)>=0x52)then end
local ZTNgp={}
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x2b27) end
for o1jgg,WET in ipairs(JClb())do
local _jEvTU=WET.part
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x164a) end
if _jEvTU and _jEvTU.Parent then
local _VEP=_jEvTU.Position
if(((18*3271+4)%91)>=0x5b)then end
local _VJtOG=(_VEP-gfXI4).Magnitude
if _VJtOG<=_k7yo.MaxDistance then
local _d1zxU,dtuC=_QXa0:WorldToViewportPoint(_VEP)
if dtuC then
local _Tl0An=(Vector2.new(_d1zxU.X,_d1zxU.Y)-_JWj).Magnitude
if(((2334*380+3)%87)>=0x57)then end
if _Tl0An<=_k7yo.FOV then
ZTNgp[#ZTNgp+(0x31b-0x31a)]={
t=WET,
score=(_k7yo.Priority==((_Sm[7]("WbRRVqGsRftzReVDAteYqbfR",(0x5d),6))))and _Tl0An or _VJtOG,
}
end
end
end
end
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x6da6) end
if#ZTNgp==(0x131-0x131)then return end
table.sort(ZTNgp,function(_NcTMK,_I26g)return _NcTMK.score<_I26g.score end)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x3e92) end
local _WMb0=math.min(#ZTNgp,(0x27-0x24))
for _t4BJ=(0x5b-0x5a),_WMb0 do
local fve7E=ZTNgp[_t4BJ]
local WqN=fve7E.t.part
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xbd1e) end
if WqN and WqN.Parent and aMzsn(WqN)then
local _lJWjx=WqN.Position
if(((193*2499+4)%67)>=0x43)then end
if _k7yo.Prediction then
local _rfKu=WqN.AssemblyLinearVelocity
if(((2350*4004+1)%23)==0x6)then end
if _rfKu then
local N8oj=(_lJWjx-gfXI4).Magnitude/Yny6Z
_lJWjx=_lJWjx+_rfKu*N8oj*_k7yo.PredictAmount
end
end
if(((3846*518+3)%66)==0x2d)then end
_QzwWZ={char=fve7E.t.char,part=WqN,aim=_lJWjx}
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x2592) end
return
end
end
end
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x6e2d) end

QFtf=(0x8c-0x8c)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x4ae3) end

mg7i.RenderStepped:Connect(function(y0S)
QFtf=QFtf+(y0S or(0x313-0x313))
if QFtf<(0.05+0x0)then return end
QFtf=(0x0-0x0)
pcall(_QTvQ)
end)
if(((183*4071+3)%70)==0x3)then end

_pJtN=function(_YRN)
if _k7yo.Method==((_Sm[7]("DzAtfcXWXGbzbs",(0x7a),5)))then
return(_Sm[9])({11,1,15,1,6},{((_Sm[7]("GzYsGXYteVRtYY",(0x5b),6)))},_YRN)
elseif _k7yo.Method==((_Sm[7]("eXRzRtqXeVVqVbVesbtDDbDWts",(0xfb),6)))then
return(_Sm[9])({11,1,15,1,6},{((_Sm[7]("XWcYczcDXYzzczcqbGGqYYGbWR",(0x11),5)))},_YRN)
or _YRN==((_Sm[7]("szeeebefVeVW",(0x48),5)) .. (_Sm[7]("qYqGsXeGVsVW",(0x48),5)) .. (_Sm[7]("qDVYeRqfebqt",(0x48),5)) .. (_Sm[7]("ecefeXqqeDqq",(0x48),5)) .. (_Sm[7]("eDqzqs",(0x48),5)))
or _YRN==((_Sm[7]("ARcRcGGzYcGz",(0x41),3)) .. (_Sm[7]("ARXRqGWbVzXX",(0x41),3)) .. (_Sm[7]("eWVWcWzzebsX",(0x41),3)) .. (_Sm[7]("YRfWzGfcYcVb",(0x41),3)) .. (_Sm[7]("VzbX",(0x41),3)))
else
if(((934*2572+1)%91)>=0x5b)then end
return(_Sm[9])({11,1,15,1,6},{((_Sm[7]("YbReeXeYRRqYVt",(0x72),2)))},_YRN)
or _YRN==((_Sm[7]("DYAsXeXDctcAcbWXRRWGWtYbeD",(0xda),1)))
or _YRN==((_Sm[7]("WXYcqceWecsRVV",(0x63),1)) .. (_Sm[7]("RcWGqcVzVzVfqA",(0x63),1)) .. (_Sm[7]("YARAqGsqVWsesY",(0x63),1)) .. (_Sm[7]("RGYfVXeqsbVz",(0x63),1)))
or _YRN==((_Sm[7]("bRzRRGsztcbz",(0x11),3)) .. (_Sm[7]("bRbRDGVbXzWX",(0x11),3)) .. (_Sm[7]("YWsWRWDzzbfX",(0x11),3)) .. (_Sm[7]("eRAWYGbctcAb",(0x11),3)) .. (_Sm[7]("XzGX",(0x11),3)))
end
end
if(((3682*1488+2)%85)==0x1f)then end

if(((2771*2593+3)%59)==0x35)then end

LsYg=hookmetamethod(game,((_Sm[7]("qbqGqVsDqYscVsVXVVVb",(0x73),4))),function(self,...)
local qpw=getnamecallmethod()
if _QzwWZ and _pJtN(qpw)then
local Znw={...}
if qpw==((_Sm[7]("DftGVzDDDWtRDV",(0xa5),4)))then
local _mSc,UZpS=Znw[(0x1b3-0x1b2)],Znw[(0x2dc-0x2da)]
if typeof(_mSc)==((_Sm[7]("GWstszVbVeVcVD",(0x18),6)))and typeof(UZpS)==((_Sm[7]("bqtXDVDDAGfsbb",(0x1a),2)))then
local qWr=_QzwWZ.aim-_mSc
if qWr.Magnitude>(0.001*1.0)then
Znw[(0x6c-0x6a)]=qWr.Unit*UZpS.Magnitude
return LsYg(self,tMLJ(Znw))
end
end
else
local _LM7=Znw[((1+0x2bd)-0x2bd)]
if typeof(_LM7)==((_Sm[7]("AztzAf",(0xba),1)))then
local fxOM=_QzwWZ.aim-_LM7.Origin
if fxOM.Magnitude>(0.001+0x0)then
Znw[(0x1e0-0x1df)]=Ray.new(_LM7.Origin,fxOM.Unit*_LM7.Direction.Magnitude)
return LsYg(self,tMLJ(Znw))
end
end
end
end
return LsYg(self,...)
end)
_aDwGe=_eux:Tab({Title=((_Sm[7]("WRcebeYctXDt",(0xc8),1))),Icon=((_Sm[7]("fcAffGfWfRAqAfAzfs",(0xf2),5)))})
if(((1817*4011+4)%42)==0xf)then end

YWT=_aDwGe:Section({Title=((_Sm[7]("fqVWqYAVVfVbAzGqWsXYWcGG",(0x34),5))),Opened=((not(0x1==0x0)))})
YWT:Toggle({
Title=((_Sm[7]("sYVXAcqWtsbVtRttzefqDccX",(0x23),6))),
Desc=((_Sm[7]("YsqfcYszRDGVettAYf",(0x2b),2))),
Value=_k7yo.Enabled,
Callback=function(zy7R)
_k7yo.Enabled=zy7R
if not zy7R then _QzwWZ=nil end
end,
})
YWT:Toggle({
Title=((_Sm[7]("zRWbYczXXXczGYcDXDWXbRzXWecWbD",(0x59),5))),
Desc=((_Sm[7]("WfXecARYbbXf",(0x6d),5)) .. (_Sm[7]("WfXbXzRqcqXD",(0x6d),5)) .. (_Sm[7]("WcXbXsRWXeXA",(0x6d),5)) .. (_Sm[7]("WfXecVRqcqXs",(0x6d),5)) .. (_Sm[7]("WDbtcsRRcAXt",(0x6d),5))),
Value=_k7yo.Visibility,
Callback=function(x0vv1)
_k7yo.Visibility=x0vv1
end,
})
YWT:Toggle({
Title=((_Sm[7]("tDVfXeDfttzzDXAAWDbbbzYt",(0xfc),6))),
Desc=((_Sm[7]("VtXctVAAcbAfXcGe",(0xb),6)) .. (_Sm[7]("XsAetAceDRXsWffs",(0xb),6)) .. (_Sm[7]("tWtYzbDtAqcRXtzV",(0xb),6)) .. (_Sm[7]("VcXGtVAscbAfXRGe",(0xb),6)) .. (_Sm[7]("bfbbWbXD",(0xb),6))),
Value=_k7yo.TeamCheck,
Callback=function(atVR)
_k7yo.TeamCheck=atVR
end,
})
YWT:Toggle({
Title=((_Sm[7]("qsYWWzqDqDGYVbtXRVDqsceb",(0xa),2))),
Desc=((_Sm[7]("RcDbeDqqft",(0x69),6)) .. (_Sm[7]("DqseVtAXtc",(0x69),6)) .. (_Sm[7]("RXeGADeWqW",(0x69),6)) .. (_Sm[7]("sADXVAsqft",(0x69),6)) .. (_Sm[7]("eAeDAcqG",(0x69),6))),
Value=_k7yo.MissMode,
Callback=function(zBWyu)
_k7yo.MissMode=zBWyu
end,
})
YWT:Slider({
Title=((_Sm[7]("GAYqYDRtXtXttsbVfRDzbbccAY",(0xa5),2))),
Desc=((_Sm[7]("cbYfqXWfsXstGAqXsD",(0x9a),4)) .. (_Sm[7]("cXYfqXWAqYqbGAsWVY",(0x9a),4)) .. (_Sm[7]("cbeWRsWAqbVVGfVeeX",(0x9a),4)) .. (_Sm[7]("czYcRcWfeWVDGDVVVR",(0x9a),4))),
Step=(0x8-0x7),
Value={Min=(0x249-0x249),Max=(0x44c-0x3e8),Default=_k7yo.HitChance},
Callback=function(_rFUg)
_k7yo.HitChance=_rFUg
end,
})
YWT:Dropdown({
Title=((_Sm[7]("YAARtXVWAGtfDteqqtAcWYWX",(0xf1),1))),
Desc=((_Sm[7]("sDbVAGVAfsARez",(0x8),4)) .. (_Sm[7]("GGRqVeXszeVRbY",(0x8),4)) .. (_Sm[7]("bVssDzXVVcXDfR",(0x8),4)) .. (_Sm[7]("YWWVWAGbVqAXzq",(0x8),4))),
Values={((_Sm[7]("tzsesAtDVWqt",(0x28),5))),((_Sm[7]("XGqGzAAVqsbDzttAce",(0x1),3)))},
Value=_k7yo.TargetType,
Callback=function(_NI6a)
_k7yo.TargetType=_NI6a
end,
})
YWT:Dropdown({
Title=((_Sm[7]("RfXbDbeRfWtbscVAeefRVVeW",(0xe2),1))),
Desc=((_Sm[7]("sfsVVYDsVVVftX",(0x9e),5)) .. (_Sm[7]("DzVXDRVseVDDqV",(0x9e),5)) .. (_Sm[7]("DVDtVXqRDeeWsV",(0x9e),5))),
Values={((_Sm[7]("RDzXcYYYbfzX",(0xf6),5))),((_Sm[7]("esqstfqzsYAD",(0x7a),6))),((_Sm[7]("VDsGeAAcARqYbeDXVt",(0xe0),2)))},
Value=_k7yo.TargetPart,
Callback=function(T459j)
_k7yo.TargetPart=T459j
end,
})
YWT:Dropdown({
Title=((_Sm[7]("RGceAfqfAeDesGqAqetqsceD",(0xd9),1))),
Desc=((_Sm[7]("VGfWfYfYAqRsYRtq",(0x9b),6)) .. (_Sm[7]("XGeRWeWtsfWRGXtq",(0x9b),6)) .. (_Sm[7]("etzGWRqYYRYDVzYD",(0x9b),6)) .. (_Sm[7]("cAzYqtcWYbVsGfRA",(0x9b),6))),
Values={((_Sm[7]("qqAeDWsbfRVeteeDeWXfWGRt",(0xfe),1))),((_Sm[7]("GYXYbqYbzttYeYtftYsXecVA",(0xbc),1)))},
Value=_k7yo.Priority,
Callback=function(HyiYV)
_k7yo.Priority=HyiYV
end,
})
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x61a4) end

YWT:Dropdown({
Title=((_Sm[7]("bAAeVYfqXcDsbsbfADWtzYfG",(0x96),2))),
Desc=((_Sm[7]("tezebztR",(0x22),4)) .. (_Sm[7]("XYbqtcbD",(0x22),4)) .. (_Sm[7]("zsttfAfA",(0x22),4)) .. (_Sm[7]("teXDfftR",(0x22),4)) .. (_Sm[7]("fVXA",(0x22),4))),
Values={((_Sm[7]("GXeDzAYYqbcR",(0x54),2))),((_Sm[7]("qYVtccAqXAcGfe",(0xaa),3))),((_Sm[7]("XGfRfRbYzfXcbRXscWzsWVcXzA",(0xdf),4)))},
Value=_k7yo.Method,
Callback=function(Uv1)
_k7yo.Method=Uv1
end,
})
YWT:Slider({
Title=((_Sm[7]("zGXqbfYtDssfqffDVGRs",(0x7),1))),
Desc=((_Sm[7]("XzbGtcctfRAeWAWWfD",(0x9e),2)) .. (_Sm[7]("XzAGtqzbbYAezDzRfD",(0x9e),2)) .. (_Sm[7]("XXAGtqXfbzDYcGGefD",(0x9e),2))),
Step=(0xb-0xa),
Value={Min=(0x5*0x2+0x0),Max=((500+0x307)-0x307),Default=_k7yo.FOV},
Callback=function(Y2P)
_k7yo.FOV=Y2P
end,
})
if(((740*2624+2)%80)==0x1e)then end

YWT:Slider({
Title=((_Sm[7]("DtfeVAbffttzXsXWAsWYcXfA",(0x9c),2))),
Desc=((_Sm[7]("WtXVfqGccqbA",(0x8a),2)) .. (_Sm[7]("zYXcfqcccbbA",(0x8a),2)) .. (_Sm[7]("cYXzfDzDWqbf",(0x8a),2)) .. (_Sm[7]("cqztftGRGVbD",(0x8a),2))),
Step=(0x5*0x2+0x0),
Value={Min=((50+0x2cb)-0x2cb),Max=(0x14d1-0x149),Default=_k7yo.MaxDistance},
Callback=function(TEXG)
_k7yo.MaxDistance=TEXG
end,
})
YWT:Toggle({
Title=((_Sm[7]("YfzXbWYebzDc",(0x77),5))),
Desc=((_Sm[7]("XDWAYezzcsXWWsbVzDqbDqAVVYtz",(0x7f),1)) .. (_Sm[7]("YWbVYVYzGXcGcDRGbsfVqbAVDb",(0x7f),1))),
Value=_k7yo.Prediction,
Callback=function(_Map)
_k7yo.Prediction=_Map
end,
})
if(((2892*1553+3)%65)==0x1b)then end

YWT:Slider({
Title=((_Sm[7]("RbcRqeqRXtcGYsDczA",(0xc7),3))),
Desc=((_Sm[7]("sGfVfGtVzDbeDD",(0xbb),2)) .. (_Sm[7]("bWVqXtXRtzzAzY",(0xbb),2)) .. (_Sm[7]("fXfAVWXYfXtYzY",(0xbb),2))),
Step=(0.1*1.0),
Value={Min=(0.1+0x0),Max=(0x48-0x45),Default=_k7yo.PredictAmount},
Callback=function(_vFmY)
_k7yo.PredictAmount=_vFmY
end,
})
if(((3733*1973+4)%60)==0x1)then end

EYUJ=game:GetService(((_Sm[7]("ssfWRffeVccDcW",(0x46),3))))
VS7=game:GetService(((_Sm[7]("zWbYXAzAXfXGXzbebDbA",(0x7f),5))))
_mPl=EYUJ.LocalPlayer
if(((1572*1776+5)%39)==0x3)then end

_wNek=((10+0x307)-0x307)
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x60a7) end

oR0m=(0.1*1.0)
Ib7vK=(((1+1)==0x1))
if(((1294*2346+3)%37)>=0x25)then end

ee9=((not(0x1==0x0)))
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x4f9b) end

_bH3=Color3.fromRGB(((255+0x2a8)-0x2a8),(0x22f-0x130),(0x3cc-0x2cd))
_w4wb=setmetatable({},{__mode=((_Sm[7]("cf",(0xd6),2)))})
LTi=function(UDFF)
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xde43) end
local Umr=UDFF:FindFirstChild(((_Sm[7]("YbYbRfRARzRY",(0xae),5)) .. (_Sm[7]("WXRXWbRbRcYD",(0xae),5)) .. (_Sm[7]("ReRWYbYV",(0xae),5))))
if Umr and Umr:IsA(((_Sm[7]("cbXYXqztcYcszAzX",(0xf6),4))))then return Umr end
local oR559=UDFF:FindFirstChildOfClass(((_Sm[7]("ftfAfffRXVbYbGWq",(0xef),2))))
if oR559 and oR559.RootPart and oR559.RootPart:IsA(((_Sm[7]("fbXeVXzstXzeqXzV",(0x78),3))))then
return oR559.RootPart
end
if UDFF.PrimaryPart and UDFF.PrimaryPart:IsA(((_Sm[7]("GtGcGVWcYXeeRfYq",(0x58),6))))then
return UDFF.PrimaryPart
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x627c) end
for _k3I,ZdO4J in ipairs(UDFF:GetDescendants())do
if ZdO4J:IsA(((_Sm[7]("AtAcAVDcfXXebffq",(0xc8),6))))then return ZdO4J end
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x3a54) end
return nil
end
_FaY=function(o0JDz)
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x4e9e) end
if not ee9 then return(((0x1-0x1)==0x2))end
if(((4049*757+5)%26)>=0x1a)then end
local ZqHZ=_mPl.Team
if not ZqHZ then return((2<1))end
if(((781*392+6)%93)==0x1f)then end
return o0JDz.Team==ZqHZ
end
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x63c0) end

z0I=function(dd3IH)
if not _w4wb[dd3IH]then
_w4wb[dd3IH]={
Size=dd3IH.Size,Color=dd3IH.Color,
Transparency=dd3IH.Transparency,Shape=dd3IH.Shape,
Material=dd3IH.Material,CanCollide=dd3IH.CanCollide,
}
end
if(((3005*2513+4)%43)==0x7)then end
dd3IH.Size=Vector3.new(_wNek,_wNek,_wNek)
dd3IH.Color=_bH3
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x61a5) end
dd3IH.Transparency=oR0m
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xc123) end
dd3IH.Shape=Enum.PartType.Block
if(((3874*2481+3)%19)==0xa)then end
dd3IH.Material=Enum.Material.SmoothPlastic
dd3IH.CanCollide=(((0x1-0x1)==0x2))
end
Fbd=function()
if(((145*1321+2)%42)>=0x2a)then end
local _lehpl={}
for j9v,Kfe6 in pairs(_w4wb)do
if j9v and j9v.Parent then
j9v.Size=Kfe6.Size
if _Sm[6](_Sm[10][4])~=3654364735 then error(0x6507) end
j9v.Color=Kfe6.Color
if(((3974*2650+3)%11)==0x5)then end
j9v.Transparency=Kfe6.Transparency
if(((1568*880+4)%75)>=0x4b)then end
j9v.Shape=Kfe6.Shape
if _Sm[6](_Sm[10][1])~=3982203702 then error(0xae7f) end
j9v.Material=Kfe6.Material
j9v.CanCollide=Kfe6.CanCollide
end
table.insert(_lehpl,j9v)
end
if _Sm[6](_Sm[10][2])~=4236850926 then error(0x5f37) end
for kpJ6m,_YJA in ipairs(_lehpl)do
_w4wb[_YJA]=nil
end
end
if _Sm[6](_Sm[10][3])~=2471984193 then error(0x13b9) end

VS7.Heartbeat:Connect(function()
if not Ib7vK then return end
for eCgO7,_lNQ in ipairs(EYUJ:GetPlayers())do
if _lNQ~=_mPl and not _FaY(_lNQ)then
local _eZaz=_lNQ.Character
if _eZaz then
local PeTL=LTi(_eZaz)
if PeTL then
z0I(PeTL)
end
end
end
end
end)
_KTa=_eux:Tab({Title=((_Sm[7]("RVYVVAGGYRDt",(0x8b),6))),Icon=((_Sm[7]("cVceWtcWccGD",(0xbe),2)))})
_KTa:Slider({
Title=((_Sm[7]("AGXfGDzezAReWbcbeccsWtsX",(0xb6),6))),
Desc="",
Step=(0x12-0x11),
Value={Min=((1+0xf6)-0xf6),Max=(0x28*0x5+0x0),Default=_wNek},
Callback=function(e3v)
_wNek=e3v
for fif in pairs(_w4wb)do
if fif and fif.Parent then
fif.Size=Vector3.new(_wNek,_wNek,_wNek)
end
end
end,
})
if(((3865*3169+6)%50)>=0x32)then end

_KTa:Input({
Title=((_Sm[7]("AfWGzRfXcDWYbXcXYYXtRD",(0x4b),4)) .. (_Sm[7]("WWARcYzzfYWtWAbGWfYG",(0x4b),4))),
Desc="",
Value="",
Placeholder="",
Callback=function(_iHOKO)
local iaS=tonumber(_iHOKO)
if not iaS then return end
_wNek=math.clamp(iaS,(0x10e-0x10d),(0x960-0x898))
for vcXCa in pairs(_w4wb)do
if vcXCa and vcXCa.Parent then
vcXCa.Size=Vector3.new(_wNek,_wNek,_wNek)
end
end
end,
})
if _Sm[6](_Sm[10][4])~=3654364735 then error(0xcd04) end

_KTa:Toggle({
Title=((_Sm[7]("feetGtXDWGYezqcezWWfbYcW",(0x5b),1))),
Desc="",
Value=Ib7vK,
Callback=function(kbnMe)
Ib7vK=kbnMe
if not kbnMe then
Fbd()
end
end,
})
_KTa:Toggle({
Title=((_Sm[7]("VDVszXfXqfDDzRsbeqtszYeG",(0x6c),3))),
Desc="",
Value=ee9,
Callback=function(XL3)
ee9=XL3
end,
})
_KTa:Slider({
Title=((_Sm[7]("efRzGAVtVqYztbDYRWVbDbqDfYfWsf",(0xe9),2))),
Desc="",
Step=((1+0xc9)-0xc9),
Value={Min=((0+0x365)-0x365),Max=(0x2*0x2+0x60),Default=math.floor(oR0m*(0x26*0x2+0x18))},
Callback=function(HpsyE)
oR0m=(_Sm[9])({11,1,15,1,7},{((100+0x213)-0x213)},HpsyE)
for YNy in pairs(_w4wb)do
if YNy and YNy.Parent then
YNy.Transparency=oR0m
end
end
end,
})
_KTa:Colorpicker({
Title=((_Sm[7]("qffYAAVGDeezDbeAecAsRtWs",(0xf3),1))),
Desc="",
Default=_bH3,
Callback=function(hRqx)
_bH3=hRqx
for COq5K in pairs(_w4wb)do
if COq5K and COq5K.Parent then
COq5K.Color=_bH3
end
end
end,
})
if _Sm[6](_Sm[10][1])~=3982203702 then error(0x8515) end

JRFP=_eux:Tab({
Title=((_Sm[7]("esYccXYGReWRqDVzYAsbDsRb",(0x18),2))),
Icon=((_Sm[7]("fbbbbebWbVXWXczsXX",(0xe0),4))),
})
if(((3580*3307+6)%85)==0x13)then end

FE2k4=JRFP:Section({Title=((_Sm[7]("eYsADXVXVsfDsftYXeAWfXzz",(0x34),6))),Opened=(((0x1+0x0)==0x1))})
FE2k4:Toggle({
Title=((_Sm[7]("YYVfsGWsctDcfqfXRXGfsczf",(0xd6),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(VeS8)
y21p=VeS8
if y21p then
_xCty8()
else
s45d()
end
end,
})
if(((2589*1746+3)%72)>=0x48)then end

FE2k4:Slider({
Title=((_Sm[7]("efAsAqVRfctesftcDfsefbqX",(0xe),5))),
Step=(0x18-0x17),
Value={Min=(0xe-0xd),Max=(0x46-0x3c),Default=(0x2*0x1+0x0)},
Callback=function(jCt)
_TYH=jCt
end,
})
if(((4060*760+1)%65)==0x2d)then end

FE2k4:Button({
Title=((_Sm[7]("WXfXYscAbR",(0x83),2)) .. (_Sm[7]("fqzDzbbfYR",(0x83),2)) .. (_Sm[7]("WAztbeGGWA",(0x83),2)) .. (_Sm[7]("WRWqXe",(0x83),2))),
Callback=function()
gdu={}
end,
})
FE2k4:Button({
Title=((_Sm[7]("bRWYYXczGqYzcqYW",(0xca),5)) .. (_Sm[7]("GVbGWGWYcXYtWDcA",(0xca),5)) .. (_Sm[7]("YqYbbDWzGeceWcRq",(0xca),5))),
Callback=function()
if not y21p then
return
end
local ynM=b3c4:WaitForChild(((_Sm[7]("GzYcYDRbqceXVReeqc",(0x39),5))))
_Nbr(ynM)
pcall(function()
for stQ,_jwE3L in pairs(IP2hw:GetChildren())do
if _jwE3L:IsA(((_Sm[7]("sYqVqqVVsWDsAbDffW",(0x75),1))))then
_Nbr(_jwE3L)
end
end
end)
end,
})
do
local _cUopW=(getgenv and getgenv())or _G
if _Sm[6](_Sm[10][2])~=4236850926 then error(0xde17) end
_cUopW.LeifYe=_cUopW.LeifYe or{}
_cUopW.LeifYe.Window=_eux
if _Sm[6](_Sm[10][3])~=2471984193 then error(0xeadc) end
_cUopW.LeifYe.Players=EYUJ
if(((3398*3156+2)%46)==0x25)then end
_cUopW.LeifYe.LocalPlayer=b3c4
_cUopW.LeifYe.RunService=VS7
end
end

