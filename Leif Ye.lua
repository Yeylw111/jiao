--[[ This file is protected by ylw ]]
local Tlu={}
Tlu[1],Tlu[2],Tlu[3]=string.byte,string.char,table.concat
Tlu[4]=(function()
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
Tlu[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Tlu[1](s,i))%0x100000000 end
return h%0x100000000
end
Tlu[5]={}
do local t="XRDAqGeWsVfctzYb" for i=1,#t do Tlu[5][Tlu[1](t,i)]=i-1 end end
Tlu[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Tlu[2](Tlu[4](Tlu[5][Tlu[1](s,i*2-1)]*16+Tlu[5][Tlu[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Tlu[2]((Tlu[5][Tlu[1](s,i*2-1)]*16+Tlu[5][Tlu[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Tlu[4](Tlu[5][Tlu[1](s,i*2-1)]*16+Tlu[5][Tlu[1](s,i*2)],(k*j)%256) o[j]=Tlu[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Tlu[2]((Tlu[5][Tlu[1](s,i*2-1)]*16+Tlu[5][Tlu[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Tlu[2](Tlu[4](Tlu[5][Tlu[1](s,i*2-1)]*16+Tlu[5][Tlu[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Tlu[5][Tlu[1](s,i*2-1)]*16+Tlu[5][Tlu[1](s,i*2)] o[j]=Tlu[2]((255-((e-(k+j*9)%256))%256)) end
end
return Tlu[3](o)
end
Tlu[8]={((Tlu[7]("bWzbYAtttRtcfbcAVYfXVVtVWWsqeffqVcsWqGAbADDVDt",(0x8c),6)) .. (Tlu[7]("YsDDRcRXXGbtbAfqfeVXVcVYcbWsezWXVtqzqfqfADDbDG",(0x8c),6)) .. (Tlu[7]("YezVzqRRtstqtAfYYAVcVWVesRceeVebeVGtGXsXAAAWDb",(0x8c),6))),((Tlu[7]("AeGGDDYeWeReeq",(0xa0),3))),((Tlu[7]("AXDRAfRY",(0x38),1))),((Tlu[7]("eAWzDWWAeReW",(0xff),5))),((Tlu[7]("cAeWeteYDcGWWq",(0xfe),5))),((Tlu[7]("XbRYRVXXXXqtGeGARsYcbRYXbYYtcbbWbs",(0xb2),5)) .. (Tlu[7]("XfqGAqRGXfRfXYqzqYcAffYDYDYbbYccYG",(0xb2),5)) .. (Tlu[7]("XeRzqDXDReRXXfGARWYWYqYtbsfRbtbGbY",(0xb2),5)) .. (Tlu[7]("XVqGXqRzRDRRRtDARcYzbDYeYWYRbXbXts",(0xb2),5)) .. (Tlu[7]("GeGzGqqeqAqAqXqqqccWcecfcDfXYRbfbX",(0xb2),5))),((Tlu[7]("zAYcbWYc",(0x6c),4))),((Tlu[7]("RYXWXDDXDGAGAeXG",(0xa4),5))),((Tlu[7]("ttqWcYcscRWsbDftVqsz",(0xa9),3))),((Tlu[7]("RbWfcecDDYcfzWqXYtYV",(0xbc),3))),((Tlu[7]("YzzXctcAfqsDVteYWYqRGbqf",(0xa2),1))),((Tlu[7]("VXfVcXqYXsqDqY",(0x8a),3))),((Tlu[7]("qcAqDtGYXVRY",(0xd5),5)) .. (Tlu[7]("qsRqRqGARWXf",(0xd5),5)) .. (Tlu[7]("qcXsXcGRAWRG",(0xd5),5))),((Tlu[7]("RYXeWeXXWtXfWf",(0x1d),5))),((Tlu[7]("YzzYzVzXtctDcYzt",(0x7f),2))),((Tlu[7]("DRRsbVbXYWzYbs",(0x13),6))),((Tlu[7]("XecGeAqAzDAGXVYtqtAYYebAXWcX",(0xee),3))),((Tlu[7]("AqqzAfAbWXXzXeqD",(0x87),5))),((Tlu[7]("zRtzteczfffqss",(0x5e),2))),((Tlu[7]("WqXqRsGbGXeAXGesGeYDsGfc",(0x85),1))),((Tlu[7]("WRebWRet",(0xec),4))),((Tlu[7]("szfRfYftYzsVcebe",(0xdf),5)) .. (Tlu[7]("VWbGYVbfYAYXbzYX",(0xdf),5))),((Tlu[7]("ebqAqXqfXbecGXRs",(0x90),5)) .. (Tlu[7]("WGRWXWRtXRXDRcXY",(0x90),5))),((Tlu[7]("zbffzWGcXtbsqc",(0x77),4)) .. (Tlu[7]("XYDXGbXYRsGXXD",(0x77),4)) .. (Tlu[7]("DWeqRbRfGVbDbD",(0x77),4))),((Tlu[7]("YqYebXtt",(0x75),1))),((Tlu[7]("DRRbYYbDsRbWzYYs",(0x60),1)) .. (Tlu[7]("AcqcfVfqsbVYVGbz",(0x60),1))),((Tlu[7]("GGqAGfDeezXA",(0xc),1)) .. (Tlu[7]("WtXeeGWReAef",(0xc),1)) .. (Tlu[7]("AWReRzWG",(0xc),1))),((Tlu[7]("VqzcsefetsssefcRqfWfVfeYqVsfAcDXWRARRfGzXfYzqfbRYXADzYbcRtsYGGWY",(0x1c),2)) .. (Tlu[7]("sqsfzqfXeVtXWcGqfcWWWXVAXGttbGcADzRDeAXeDXqYRczzActzbYDAtRtzRXzD",(0x1c),2))),((Tlu[7]("bsbsYYYq",(0x77),2))),((Tlu[7]("fYsXADWe",(0xb2),3)) .. (Tlu[7]("tfqXbRcX",(0xb2),3)) .. (Tlu[7]("tcbqWWzW",(0xb2),3)) .. (Tlu[7]("scbqeWGX",(0xb2),3))),((Tlu[7]("scAzqXWXDRRGRXDX",(0x64),6)) .. (Tlu[7]("WWWqeVeDGWGXqqRe",(0x64),6))),((Tlu[7]("cqWcfqeDzAzeRezqceXRcVfAYscVcDzesWefcYDbbeRb",(0xbd),2)) .. (Tlu[7]("YqbqDYbXbfRssfGRWfAsVDcVYcssVbzWezsbcYWAGsfV",(0xbd),2)) .. (Tlu[7]("AbbXzADWYAtsRqtXVbXRVcVVYsfqsYzAssefcYGbeWff",(0xbd),2)) .. (Tlu[7]("qXbXXGDetDzqRAcectbzeYAGGYRtszVXzXsYWXccsssR",(0xbd),2)) .. (Tlu[7]("zGzGDWbetsRqtYfVbzeYAGGYRtcDWRtbWbeAcWqtqq",(0xbd),2))),((Tlu[7]("GzDRAVXW",(0x2e),1))),((Tlu[7]("YzYRztYt",(0x30),6)) .. (Tlu[7]("AAYGYsRs",(0x30),6)) .. (Tlu[7]("DARtRXYD",(0x30),6)) .. (Tlu[7]("DXRtRRXf",(0x30),6))),((Tlu[7]("cWVceseDDWGA",(0xfc),5)) .. (Tlu[7]("VYzYGWAGDVAf",(0xfc),5)) .. (Tlu[7]("zGtYDbAW",(0xfc),5))),((Tlu[7]("eeARGYYRsRVDzGfGfXtA",(0xf0),4)) .. (Tlu[7]("fqfYWeeGzcfYsGtzebWq",(0xf0),4)) .. (Tlu[7]("DceRDtGVzbWYWXtzWYVD",(0xf0),4)) .. (Tlu[7]("DceRDtGVztVbWzzXfDVc",(0xf0),4)) .. (Tlu[7]("DceRDtGVzcfYszzReAGb",(0xf0),4))),((Tlu[7]("cYfseDRt",(0x7a),3))),((Tlu[7]("YfzefVfc",(0x99),1)) .. (Tlu[7]("seYffGYz",(0x99),1)) .. (Tlu[7]("bXsDYYbz",(0x99),1)) .. (Tlu[7]("sssAYYbb",(0x99),1))),((Tlu[7]("WzYYVeeDfYAs",(0xfc),3)) .. (Tlu[7]("YcXYYAVRbfff",(0xfc),3)) .. (Tlu[7]("zARebcRY",(0xfc),3))),((Tlu[7]("ADqWADVGbczRVYzXAWecAfReeqAAXzWYDqAfcbbVsYbGqYDqRRGtXfXWGsGVecYeVDYWVDAqqVGGAYGqqXXRWYqDXDqzebtWzWztRWcqsXYRfXVebsVqssbDffcRtcfeftRYXRRDXzztsAVqfezqtqfzbezbcezAYRebWRqDGtGRsYtfYzqXGVGfDVbDYDYDYtftbtYeYWbzbGbVzGttVDsqszGGXtAcGRAtAfDeWVesDYecGeYDbVbfAsGtGVXAqfqDXcqYGGRzGYWVAeDfDWYtVAVRbfVesebsfAsDtXszftReRbRqzRsYsefGtcbeWYfVYcbcetWeWccWYRtqsbYDzqVGzttzVtzDYDcAcGfefcecReDzWDRzDGqqRcAXqYAVDAGfADRDGtDfWXDXWbGRDcqY",(0xb3),5)) .. (Tlu[7]("bYGzGYGtGGVYbbYReWRcRqezRWRqWeDsAWWcAAAAVqVfsGsYGqARXtGtRAGeDeGfWVbzbtbtbGAbWtGAXWqXefXDeWqRReezGqtztcDtDGYXstfqbeVXfRbzVtVYtessVfRzRfRtRGzYssfcfqYfzfftYGbRcGzztecVtetfGqGYqGqYVqtAtAVtbAXteeDDDYefXWXffqfbcGcYqWDbRqqbDfXcGGRYRsGfAqGzDXGReAbbYVbfbWAbWsGeXfeAqAXGebWRRDeteqtbAsDfDWYzfzfqbescVebqVbfWtzsWfftcffVeXGXfRAeXfWbtYsfVzYYbctzstqcWYRbeGGGcqAGXVGYqYtVVYzDYeRARXXecAGXsfGfscAsXqqRcXAqcDGRzsWscVGVYcRfcDDeYeffX",(0xb3),5)) .. (Tlu[7]("XeGYGcGtGGVYzqbReGAtXWetDXAGWeXeXsWVReDbVWVzsGsYGWDsAWGbXRWfDGqYGRDVGAesYWYYbGbYXsWtGGXbGAGRtRtRzWztRWsscqYzVXfAbqssfWbbfqVAtqVtVeRYRWRtRGzzcsscfqbqbbfzYetYcGztzVcVtAzsGWGRqGqYVsbAYeVbtGXReqXqAXeVXsDVWXXRAAfzVRsfsWqzDtRcGqDeAfGqRRebDDWAqsbzYXbfbWAbqRqsXcGXetXVGWWXRDeteqRscGcbYAcDszbGsDcYDfDYARXDtDcAcftVcfsGzDVqscWAWXeseVfczXYzcRYDtYezGGqfqWstbRzsVqzcbeqzqbcAeXDtDDeVXGXcWDAWXGVAVesssVqVDDDGGADeAfGsWGWeDRqqebAV",(0xb3),5)) .. (Tlu[7]("bXtGGtqqGcGsVYzcAGeDXYXWesAqAqWDDAAqftVGscssqYAYRYGARAXXGsWzGebGbRYDYbczczcRcqYzzstftWXzWVqcRGWYeststbDtDGYbsffGbecfcfbbVDcRteVefztfsWVAzAcAfqzczsYtWAWceAWXRRAfAeDqWbDqRWRzXDRfqGqeGVGfVcDbXteXDGDzesRXDtWzRtDGsfVGqDDXAeGVAqAVszsbVRYDDAWVWeDeetWDAXeRGDXVWWeeXtWVeVRWGRGbRbqqfVAXAADqDzbGVeVGbYfscbtWsRsbtbVqVVXXXDRqRzfWbstYfbzDtYcqzztXcYtDzcGXGRqqqzVstczqVztqbbeeAzDDeYAWDVWtDsXfWcAeRfqAAqAcVcsGVcVsGtDGWADRWWqY",(0xb3),5))),((Tlu[7]("zVzWzGtV",(0x88),4))),((Tlu[7]("DDDGWqGG",(0x91),3)) .. (Tlu[7]("qeYGcWVA",(0x91),3)) .. (Tlu[7]("qWGRARbq",(0x91),3)) .. (Tlu[7]("qWGRDRWA",(0x91),3))),((Tlu[7]("YfbYbzbG",(0x5d),4)) .. (Tlu[7]("cYbDbVfb",(0x5d),4)) .. (Tlu[7]("bqtftDcb",(0x5d),4)) .. (Tlu[7]("tttVtDtX",(0x5d),4))),((Tlu[7]("zcDztbbsRfWGWfWcqDec",(0x9),2)) .. (Tlu[7]("YXDzYzcbRssVGXWVAWfe",(0x9),2)) .. (Tlu[7]("XqYVDfbsYXRAftcYbzVf",(0x9),2))),((Tlu[7]("YRbztztc",(0x7a),1))),((Tlu[7]("XeADXzRWGYzD",(0x3d),1)) .. (Tlu[7]("DbWWADqXGXcc",(0x3d),1)) .. (Tlu[7]("eqeWqfqR",(0x3d),1))),((Tlu[7]("cbcAfYcY",(0x2),6)) .. (Tlu[7]("XGcWcfYf",(0x2),6)) .. (Tlu[7]("bGYYYDcq",(0x2),6)) .. (Tlu[7]("bGYYYAzt",(0x2),6))),((Tlu[7]("GbbeXWqYbbXfAb",(0x84),4)) .. (Tlu[7]("DqRGGDDqbDqAYs",(0x84),4)) .. (Tlu[7]("XsGWDGYcsAqqXG",(0x84),4)) .. (Tlu[7]("RVGfDtbeqsXDXX",(0x84),4)) .. (Tlu[7]("GtDXDAGWRbzb",(0x84),4))),((Tlu[7]("GzGWDzDR",(0x9c),5))),((Tlu[7]("sesftefqDbfq",(0xea),3))),((Tlu[7]("ezWRWAeW",(0xec),2))),((Tlu[7]("VbeftsWtVAcRGqWVVteqDbss",(0x9c),2))),((Tlu[7]("GDADXcDqWYGfDRqtqfbDftcqft",(0x5a),5))),((Tlu[7]("YfYGtVffcscVcDfbfDVzVW",(0x62),4)) .. (Tlu[7]("zDtccbfffGfXVcGzDbRXfR",(0x62),4)) .. (Tlu[7]("cVtGtXcfcYcGfcfYfqVbVb",(0x62),4))),((Tlu[7]("eDGWGqqt",(0xa),1))),((Tlu[7]("qbDXAXesDRtAzftbbDAsszbG",(0xab),3))),((Tlu[7]("fDzAfXcGbYccctbs",(0x42),5))),((Tlu[7]("ftcAcVczcGcfsXVe",(0xe6),5))),((Tlu[7]("etDsXDWWRzDYWtDXXGqRDsRz",(0xc3),5))),((Tlu[7]("zbYAzVsqYetz",(0x2d),1)) .. (Tlu[7]("zbtbYqsqYWzR",(0x2d),1)) .. (Tlu[7]("zDbAYXsWbAtq",(0x2d),1))),((Tlu[7]("qVcqfDfeVVsVbYYXzAzG",(0x6b),1))),((Tlu[7]("cszztGeRAGRAqYAXWA",(0x50),1))),((Tlu[7]("eYDsXWGGAD",(0x7c),1)) .. (Tlu[7]("AYWVRbDfst",(0x7c),1)) .. (Tlu[7]("csfeVfsGsz",(0x7c),1)) .. (Tlu[7]("cRfGVXss",(0x7c),1))),((Tlu[7]("zYzYzezV",(0x34),6))),((Tlu[7]("ttAAsGtGRVDfsbWXqA",(0x1d),3)) .. (Tlu[7]("VAAAbXsqeRXbADVA",(0x1d),3))),((Tlu[7]("bXctVebc",(0x89),5)) .. (Tlu[7]("VzfYbYVe",(0x89),5)) .. (Tlu[7]("fGbzVDcq",(0x89),5)) .. (Tlu[7]("bzftfbbs",(0x89),5)) .. (Tlu[7]("ssfW",(0x89),5))),((Tlu[7]("XsXWWeWzWeWcWzeVeqee",(0x1c),5))),((Tlu[7]("DDqWYRAXRXtebXYDfc",(0x88),6))),((Tlu[7]("RDVcGDYtcGbV",(0xb7),3)) .. (Tlu[7]("sRezfWzzAXfD",(0xb7),3)) .. (Tlu[7]("GVXXfbceGzRY",(0xb7),3)) .. (Tlu[7]("VXfbceezfq",(0xb7),3))),((Tlu[7]("WXWVeVeG",(0x8),5))),((Tlu[7]("DYDzYzDXADzX",(0xaf),6))),((Tlu[7]("VcRcYVAs",(0x6f),3))),((Tlu[7]("GqcVsbsAGVqttX",(0xc5),3))),((Tlu[7]("cqzAWYsttVfWtRRRfzzs",(0xfd),3))),((Tlu[7]("zbtGVRYGzXWsfttAGtsXWWqq",(0x20),6))),((Tlu[7]("bVtcfecVscVzVees",(0xa4),1)) .. (Tlu[7]("YAzRfqftcGVAszWs",(0xa4),1))),((Tlu[7]("RfqDAGDqDtDsRzRA",(0x29),4))),((Tlu[7]("DqGsGWXRqcfbbVVzcGzDbYbW",(0xb5),1))),((Tlu[7]("eWXXRYGDeGGzAsGAeqYeVfcG",(0x81),1))),((Tlu[7]("WzqDGtqYGXGRGeAeAtRsAVDRAtDqDA",(0x95),5))),((Tlu[7]("qfeWGbeAqbqYqGqcqcRzAfADDcDVDs",(0x1),4))),((Tlu[7]("RGzeAGqAfAReDRbAGWDDfGWqzG",(0x11),3))),((Tlu[7]("qRGeAADXXGqXXfYsbztb",(0x1f),1)) .. (Tlu[7]("GsGtAqWYXAXRRAYqbb",(0x1f),1))),((Tlu[7]("YDVGRqzW",(0x1),3))),((Tlu[7]("AfqGqbAzAsAtRXAVDs",(0x14),4))),((Tlu[7]("XWAtAfXGRX",(0x34),1))),((Tlu[7]("DsRYRXXWbzDWYtzbYVbR",(0x3d),6))),((Tlu[7]("zWzRtbtstDsscAcXVeWY",(0x23),2))),((Tlu[7]("zzzWzGtYtssYcVceVtsq",(0x29),2))),((Tlu[7]("zYzXtecYfDtAtXfesY",(0x33),2))),((Tlu[7]("RYGfDWGAVbGsWWeAtYXV",(0x4c),3))),((Tlu[7]("qVqbqbAXRzAbXVRzYV",(0x10),1))),((Tlu[7]("VfDXWWtzcARfzbWGRfYA",(0xa6),3))),((Tlu[7]("qYRDeWRctbbXGWtczYsR",(0xc4),3))),((Tlu[7]("YcfWczctsVccfGfXcscq",(0x5e),5))),((Tlu[7]("sYcDeWccsbVXzWYcRYeR",(0x24),3))),((Tlu[7]("WReGGeGc",(0xe7),2))),((Tlu[7]("YzqbtRWGcVRcAbXXee",(0x63),3))),((Tlu[7]("RYRq",(0x52),4))),((Tlu[7]("tzVeeR",(0x3d),6))),((Tlu[7]("tWcGcqce",(0x12),6))),((Tlu[7]("WGVctX",(0xd5),2))),((Tlu[7]("DsDDRYRX",(0x42),4))),((Tlu[7]("WRDeRteRRGbc",(0x73),4))),((Tlu[7]("zRteRRscRbWebzbcAAVDDRDtbV",(0x3d),3))),((Tlu[7]("tecztRcf",(0xa5),4))),((Tlu[7]("Ds",(0x4b),6))),((Tlu[7]("tetszYzcfG",(0xd9),5))),((Tlu[7]("Gf",(0x49),3))),((Tlu[7]("bDYXzttb",(0x34),6))),((Tlu[7]("bG",(0x33),4))),((Tlu[7]("ttbYbfYcbY",(0x46),5))),((Tlu[7]("GDAbXYDVGqec",(0x5a),5))),((Tlu[7]("zDfGcWsbVYeVWWWb",(0xb2),1))),((Tlu[7]("zAzqRYcbtDXf",(0x1a),2))),((Tlu[7]("tztqtqcfcVcXctfDef",(0x9b),4))),((Tlu[7]("Gb",(0x67),1))),((Tlu[7]("RfRDRebVXsbqXW",(0x4f),6))),((Tlu[7]("zVYctezVfcczcess",(0x84),1))),((Tlu[7]("XqtfztVqYssYbAtVfztX",(0xf5),3))),((Tlu[7]("seGYezWXeXqW",(0xed),2)) .. (Tlu[7]("WsWAWDeseqes",(0xed),2)) .. (Tlu[7]("WWWReqes",(0xed),2))),((Tlu[7]("scfbfqcebAsbctAGWtWtXzqVeW",(0xe2),5))),((Tlu[7]("tWActftXAWbYAYWDAD",(0x5c),3)) .. (Tlu[7]("fVYDYDcYVfcqVYbRDD",(0x5c),3)) .. (Tlu[7]("cDYDqtADqDVVDYDeXf",(0x5c),3)) .. (Tlu[7]("tqWVWzDWYeWcVfVDGW",(0x5c),3))),((Tlu[7]("VWsfVAVfVVsRVfVstWDbDtWD",(0x71),5)) .. (Tlu[7]("VtVssYzAcXsWsqVbsVDeefeD",(0x71),5)) .. (Tlu[7]("zszzzfzYtetGtbtsttARAWDX",(0x71),5)) .. (Tlu[7]("VDzGzfzctRzDVbtWttAGAA",(0x71),5))),((Tlu[7]("cVVcVbfWVDsssceVeXeA",(0x74),5))),((Tlu[7]("cbWRWtWbqGGWDtAe",(0xea),1))),((Tlu[7]("ezGbGXqsqtAWDeqf",(0x8a),6))),((Tlu[7]("fXfGVfVseq",(0x1c),2)) .. (Tlu[7]("sDfefXVAVW",(0x1c),2)) .. (Tlu[7]("fYfffGVsVD",(0x1c),2)) .. (Tlu[7]("ffVeVesb",(0x1c),2))),((Tlu[7]("tqtztbtDfzfWVR",(0x87),1))),((Tlu[7]("DfDsDWRbXcRXRRzz",(0x8e),2))),((Tlu[7]("VRsbsVsAqXezGAqR",(0xc6),1))),((Tlu[7]("AbVzVfXsseeqsDeAfbDtefYf",(0xce),3))),((Tlu[7]("eGDYDYDGXtXqbX",(0x28),1))),((Tlu[7]("RAARDVRVDsDDDGAbAfAV",(0x1f),5))),((Tlu[7]("cscqcqWcfesfsYGf",(0x11),2))),((Tlu[7]("AXGsqsGsAXAfAtAfDVDfAXAX",(0xd),4))),((Tlu[7]("ztzqtXtzfYcDsb",(0x38),2))),((Tlu[7]("WcVDsDVGWtsqsX",(0xd0),4))),((Tlu[7]("szVWscccsYVtsWVzVqVb",(0x6e),5))),((Tlu[7]("qzqcqfqDDYAAAqXX",(0xb1),2))),((Tlu[7]("AWWYqeGYtezY",(0xe8),3)) .. (Tlu[7]("DeqYfDYYbeYf",(0xe8),3)) .. (Tlu[7]("eeXYYWcfYWzb",(0xe8),3)) .. (Tlu[7]("fczDXY",(0xe8),3))),((Tlu[7]("GDqcAtDeDRDGDYXfbfRq",(0x5e),6))),((Tlu[7]("XcAADqDzDRAzAtAt",(0xa0),5))),((Tlu[7]("GtqRWfAqRVeGDeXXqY",(0x62),2)) .. (Tlu[7]("GfDYWVAfqqeDRebXGD",(0x62),2))),((Tlu[7]("ffzDtGcqctcsfzfA",(0x99),4))),((Tlu[7]("eqsDWeGeeAecefGsqzqf",(0xe9),4))),((Tlu[7]("AceAGeqGqzqVAYAq",(0x8),4))),((Tlu[7]("cczVszeWtVVqWVcD",(0xc4),2)) .. (Tlu[7]("YRfWfGttVVezcsWV",(0xc4),2)) .. (Tlu[7]("sscRzzsbWqtXsRGc",(0xc4),2)) .. (Tlu[7]("WtzYWGsWtesWezcD",(0xc4),2)) .. (Tlu[7]("DRseVAcWef",(0xc4),2))),((Tlu[7]("fAszesWAWRqAGXDD",(0xde),1))),((Tlu[7]("VezAttVAbzRbeWAVDWefRcDcWX",(0xb7),5)) .. (Tlu[7]("teteVDbbtYeVRqDceeAXXAWcRG",(0xb7),5)) .. (Tlu[7]("YYVRtzztVsAWAReXXsDYefAeRs",(0xb7),5))),((Tlu[7]("ARAYeDRGYbGRXVYqAsXWYtDG",(0x37),2))),((Tlu[7]("qWseqWDzWDADAfGzDzReqV",(0x5a),2)) .. (Tlu[7]("YRGfGRWeARAYeDRGYbGRYs",(0x5a),2))),((Tlu[7]("GqGtGcDDAYADXARA",(0xf),1))),((Tlu[7]("XsGGcebAsRfV",(0xe2),1))),((Tlu[7]("stDVAWDARRVtfs",(0xad),3))),((Tlu[7]("cbsbeVqWqqGtqzDRAeXW",(0xe0),1))),((Tlu[7]("zWcVcfcbVYYRbDze",(0xf2),3))),((Tlu[7]("YzYeYYbezstRtfYX",(0x1a),6))),((Tlu[7]("sccWVXVGfzeceGGX",(0xbc),1))),((Tlu[7]("czcqVtsqVDVVsXGf",(0x11),2))),((Tlu[7]("YXeAzcVcGeVDqAbbfz",(0xc3),3))),((Tlu[7]("zVYftAtRsVfA",(0x7f),1)) .. (Tlu[7]("btYtzDYXfGcb",(0x7f),1)) .. (Tlu[7]("bfbXtGze",(0x7f),1))),((Tlu[7]("sAststsAeDeeGD",(0xc6),1))),((Tlu[7]("RqRtRcYDbYbDtAzA",(0x4f),1))),((Tlu[7]("stsqssecWfeeWV",(0xc1),6))),((Tlu[7]("WbqbDVXWXqRtXzYRbetW",(0x20),1))),((Tlu[7]("zAtGcG",(0x68),2))),((Tlu[7]("VtGRXYAtWeetDfWcYXeY",(0xa),3))),((Tlu[7]("YscfsYsVtfVY",(0xc0),3))),((Tlu[7]("fetstGcXYRbG",(0xa6),5))),((Tlu[7]("cccAcWVffVVGfs",(0xf0),6))),((Tlu[7]("WXGVDYeeeztGYVtAAVVD",(0xb7),3))),((Tlu[7]("sXWYWzWGeReeeWAA",(0xe4),2))),((Tlu[7]("eefffYVDseWfVbeX",(0xe4),3)) .. (Tlu[7]("eWRcqYWRzWGfAYtR",(0xe4),3))),((Tlu[7]("sbsYsqVRsYVtcesRVY",(0x6e),5))),((Tlu[7]("DeqeqVAWAtDzDRDe",(0x1e),4)) .. (Tlu[7]("qDDGqDADDYXcRqXA",(0x1e),4))),((Tlu[7]("GXWAebqbGDDfReDcXD",(0xf6),1))),((Tlu[7]("zfbsYbbG",(0x48),5)) .. (Tlu[7]("YXbbbcbX",(0x48),5)) .. (Tlu[7]("bezcbebs",(0x48),5)) .. (Tlu[7]("bezRttzG",(0x48),5))),((Tlu[7]("YbbcXVXXtVbWbRYtYDzt",(0x60),4))),((Tlu[7]("DzDbRVzYtesbzYtcWAfqcfGtcsWAqR",(0x1e),6))),((Tlu[7]("VXcYVbVtGeWDGDGV",(0xc5),1))),((Tlu[7]("WVDtXGDfqWWXXAezVqbVfqsXqRDVDG",(0x8f),1))),((Tlu[7]("DeWfqVDVGbWzAtqDqcAeGcqbVYseVf",(0xe0),5))),((Tlu[7]("DDRqXGbzXRYtzcbb",(0x3f),6))),((Tlu[7]("btXRXDtY",(0x7f),2)) .. (Tlu[7]("bbbzbtbq",(0x7f),2)) .. (Tlu[7]("XbXAbtzs",(0x7f),2)) .. (Tlu[7]("XbXeYYze",(0x7f),2))),((Tlu[7]("fqsqGXVRsAAq",(0x15),6))),((Tlu[7]("YezctVzcfqffsXcbfq",(0x59),5))),((Tlu[7]("tYtbctteVA",(0x46),2))),((Tlu[7]("eeGGGsAYeR",(0x9f),6))),((Tlu[7]("AsszGbbDXGtctcfYVXDe",(0x63),3))),((Tlu[7]("DWRWYAXYXcbRzV",(0x7e),2))),((Tlu[7]("WVGbAbDXDARcXbbtbftt",(0x20),1))),((Tlu[7]("YtbsXebzzXYXztzfzt",(0x63),4))),((Tlu[7]("GqGDqtqqGXRbRDRtDq",(0x70),6))),((Tlu[7]("ebeRGWqbAAGqGRAWRb",(0xc4),2))),((Tlu[7]("eYDDDtRGDtXYbtYRtztR",(0x2d),1))),((Tlu[7]("zbYcYVYXzcbcbbtGtb",(0xc4),5))),((Tlu[7]("VVVAVRsfsqqfWGWDGsqX",(0xe5),2))),((Tlu[7]("WcWReAGfGXWfAbADAtqq",(0x90),6))),((Tlu[7]("VYVbstVeeA",(0x16),2))),((Tlu[7]("tVtAtRcfcqWffGfDssWX",(0x15),2))),((Tlu[7]("VWfAcRcsszfWfRftcqcX",(0xe0),5))),((Tlu[7]("qYXRqYbtYWYtDfzqcbtAYX",(0x1e),6))),((Tlu[7]("bqtbfccX",(0xa3),1))),((Tlu[7]("zstWtfcXzAVWVccs",(0xf6),6))),((Tlu[7]("WGGDRADRARXbYbcttzscDcVsfV",(0xef),3))),((Tlu[7]("YctbYAfVcRVz",(0x9c),1))),((Tlu[7]("tXtsqDDtsezV",(0x47),3))),((Tlu[7]("AqAq",(0x7f),5))),((Tlu[7]("XqfqGG",(0x31),3))),((Tlu[7]("DYRYRbRWXRDR",(0x5e),6))),((Tlu[7]("GRDc",(0xd5),2))),((Tlu[7]("VbcGqfbXqeGtzDXctbXqzfAD",(0x16),3))),((Tlu[7]("DYDDRDAcXXXtbsRt",(0x56),6))),((Tlu[7]("RbRsXVbAYYbDbczWtWYR",(0x2b),6))),((Tlu[7]("WqeYeWeXeqqX",(0xe6),2))),((Tlu[7]("AqXqYqYcbbVD",(0x5a),1))),((Tlu[7]("AbDGARXV",(0xaf),2))),((Tlu[7]("qzGbGVARDWDtGe",(0x11),1))),((Tlu[7]("GsVAWVsGGz",(0x3),2))),((Tlu[7]("bzzVff",(0xa5),1))),((Tlu[7]("tccWfffcsc",(0x2f),2))),((Tlu[7]("GqGqqAAcqeAGXV",(0xbe),2))),((Tlu[7]("fqqfeD",(0x96),3))),((Tlu[7]("DYDfDtDVRqXYXtRDYebDzYXD",(0x3c),6))),((Tlu[7]("qbqAAAGtDRDzRVAz",(0x77),6))),((Tlu[7]("DcqcAsqf",(0x2f),3))),((Tlu[7]("zszztqtt",(0x81),1))),((Tlu[7]("WYfDfXVbst",(0xc0),4))),((Tlu[7]("XW",(0x52),1))),((Tlu[7]("bDXVXVbbbYbGXRYW",(0x56),4))),((Tlu[7]("ee",(0x3e),1))),((Tlu[7]("sq",(0x9c),1))),((Tlu[7]("zG",(0x51),4))),((Tlu[7]("XX",(0x94),5))),((Tlu[7]("qY",(0xda),4))),((Tlu[7]("tRYebqcXbtbs",(0x42),5))),((Tlu[7]("zW",(0x79),2))),((Tlu[7]("YW",(0x5b),5))),((Tlu[7]("XY",(0x40),4))),((Tlu[7]("cc",(0x5e),3))),((Tlu[7]("qqDGDbDtqcWAReGzszbDVAVqzctYYb",(0x95),1))),((Tlu[7]("zqWqtefs",(0x3f),2)) .. (Tlu[7]("bsAVtqcD",(0x3f),2)) .. (Tlu[7]("YDbqAAze",(0x3f),2)) .. (Tlu[7]("qXbVXqDc",(0x3f),2)) .. (Tlu[7]("Xqtc",(0x3f),2))),((Tlu[7]("GztbRRzqfVVfcYGXXe",(0x33),3))),((Tlu[7]("DYRbRtXq",(0x35),5)) .. (Tlu[7]("XVRVRzRW",(0x35),5)) .. (Tlu[7]("RVRGAWRb",(0x35),5)) .. (Tlu[7]("RYXXRbRW",(0x35),5)) .. (Tlu[7]("RqAWDeAb",(0x35),5))),((Tlu[7]("qAqtqtqADDDeDeRcRD",(0x6),1))),((Tlu[7]("sDsAWXWfqW",(0xfa),2))),((Tlu[7]("sRVXVAVAeeszWWWYWR",(0xc7),4))),((Tlu[7]("tDfYcXfzfAWXebWq",(0x18),2))),((Tlu[7]("ftcGftWeWWeWeXec",(0x7b),5))),((Tlu[7]("bGXRXbXezVYVYGYAYG",(0x5a),4))),((Tlu[7]("eqWqWfezeRqAGAqbqzqb",(0xeb),4))),((Tlu[7]("fDcqGeffVsVY",(0xbb),4))),((Tlu[7]("DqDDRtRqDXYbYDYtbq",(0x40),6))),((Tlu[7]("AsDfDXRsbtXzRqXfXAzX",(0x86),2))),((Tlu[7]("GfbAzzqDbfAAtfDARfcAsz",(0x8),3)) .. (Tlu[7]("GccDqcqDVcVGDfYDRcbDXc",(0x8),3))),((Tlu[7]("DDctVWRRscqefbYVfDAb",(0x7a),3))),((Tlu[7]("RGXtXXXqtsYDzXtGzRfG",(0x49),1))),((Tlu[7]("GAXzbRqqYDXc",(0x8d),4))),((Tlu[7]("DcRWRVReXtzVzszz",(0x81),2))),((Tlu[7]("bbtbzXfR",(0xda),5)) .. (Tlu[7]("zVzGzqfq",(0xda),5)) .. (Tlu[7]("YGzGzDcq",(0xda),5)) .. (Tlu[7]("YWzctbcq",(0xda),5))),((Tlu[7]("YWfcfRVRsGVsfb",(0x50),2)) .. (Tlu[7]("fbVbVAfecYWYsA",(0x50),2)) .. (Tlu[7]("fRcqtzstVRtqss",(0x50),2)) .. (Tlu[7]("zDVestWt",(0x50),2))),((Tlu[7]("sDfssqfqeReAesqDGcDX",(0xc3),1))),((Tlu[7]("feWDRYXfYeDDfbWs",(0xfc),3)) .. (Tlu[7]("fWtAbYYVcWXDXYzV",(0xfc),3))),((Tlu[7]("DAqsYDARRRtWbRYAft",(0x89),6))),((Tlu[7]("AfAqADDcDGYcReRAbVYR",(0x86),2))),((Tlu[7]("YfzfftfAcsfssDWXeGWRqG",(0x9c),1))),((Tlu[7]("zscqcWzbcfbf",(0x17),5))),((Tlu[7]("RXGXqfRfcsVq",(0xf9),5))),((Tlu[7]("sXWeeqesGsGs",(0xf2),4))),((Tlu[7]("DbeXqRRqWcct",(0xbd),1))),((Tlu[7]("XsRDAAYsqtDDWctYVG",(0xeb),3))),((Tlu[7]("YqXecRYYqteczsfeGqGAzXfbbzVfVVeecGVDeXtfqzGfWVsDWXAWVRcbszVces",(0xee),3)) .. (Tlu[7]("tGDDXXDtYtcfqfsDbGGDGqWYAtffYVfGDXRXYqAcGzGcVssefqeDAXtYAsXfRs",(0xee),3)) .. (Tlu[7]("YXGbzttYzsteWqGAtRefqtDfzsAeXXAAGXAYettfftqWYqtDsRqfRstbsV",(0xee),3))),((Tlu[7]("sXWVVteYqGssADAfWG",(0x87),2))),((Tlu[7]("RRVYYbezYzRctfDsDsWeDeqqAGGeGDsXDXsfRcbVbtAcYfGVXV",(0x8f),3)) .. (Tlu[7]("YRfYsbVtqzffebRzRsYWfWDqeGqDcAYXbGfYRbetDVWcqcqsts",(0x8f),3)) .. (Tlu[7]("WRVfYYDtYzXcebztetVWWeRqcGVXzAXXWAffWYWtRVRcbcGseV",(0x8f),3)) .. (Tlu[7]("WYsYstGVXctcqsVVYefWsqVGqDfAeqYRYYbbstAVXcYcXszV",(0x8f),3))),((Tlu[7]("eVDWDWGGGtqX",(0x7f),1))),((Tlu[7]("GeYfsbADRezfzbGDDWqcXYeAteXctYRDVDXcVYcAGDGYRcbAzWVcfbWD",(0xf4),3)) .. (Tlu[7]("eDDcYYXefWzcfYGAXWbfzYXDcDGbAbWAcesffYeDAezfqfRDDeYfXfcA",(0xf4),3)) .. (Tlu[7]("feYcXYAefWzcfYGAXWbfzYXDcDfftYWDfesYGfsWtWccWYADbqDfWYsX",(0xf4),3))),((Tlu[7]("YDtRDDcWbcetctYbVeAXXGzX",(0xbe),3))),((Tlu[7]("DVAXAAAfAYefWtWVDcAzDsqtXDXRRbXeXqReXDXVRsbDYXYVYWbsYfbtYRce",(0x9f),5)) .. (Tlu[7]("DDDcDfeGDfAVAtAqAeAXDYRqGqqWXDXXXWRzRVRVRqYDYbYAfqYbYWbAYWbV",(0x9f),5)) .. (Tlu[7]("DDAXDDAsAYWzADAsAXARAYReXtXWXGRzGtReXYGWAfYVYttqYeYXbYYqfqcG",(0x9f),5)) .. (Tlu[7]("eYAeDDDtAYWbAcAAAsAsDtqzXsXVXDXXGYXRRVRAXcYGbRbGYsYXfRbYYXbV",(0x9f),5))),((Tlu[7]("YYffcsbAcYfXbfcccRtAsqct",(0x4),5))),((Tlu[7]("eReseAGfGsRfXfXGqADzAYAGDX",(0x2),4)) .. (Tlu[7]("ecGzGbGYGsXYqVAcqGbcAVDAAq",(0x2),4)) .. (Tlu[7]("DsqVGzGAGcqGqzqVADAsbqRGDX",(0x2),4)) .. (Tlu[7]("ecGzGbGYRDDeqXXAReAVAeAeDD",(0x2),4)) .. (Tlu[7]("DeqqGcqcGYqGqzXAXebzXXbGbA",(0x2),4))),((Tlu[7]("zzWDsAtfVcVe",(0x6),4))),((Tlu[7]("cbfYfVVXVXztte",(0xea),5)) .. (Tlu[7]("bsffctVAVWsAsc",(0xea),5)) .. (Tlu[7]("cYcqbAsAstscte",(0xea),5)) .. (Tlu[7]("fGccfftbsDsGct",(0xea),5)) .. (Tlu[7]("sqfDYccsce",(0xea),5))),((Tlu[7]("WqfzWXYeesGqfsqAsRcYGqtfARfcXW",(0x69),3))),((Tlu[7]("csfzcWVcVbsfstsGcGeAWXGeVXsWWAARDcRYRGRs",(0x78),6)) .. (Tlu[7]("tstXcszftYtcteWbWqWWfAGqGRGRAVAeDtDbRWRc",(0x78),6)) .. (Tlu[7]("cYbAfeftfeVVszczWXWqetGeVXqDAzAcDVDbAeGR",(0x78),6)) .. (Tlu[7]("fbVDVDtWWAWWVqetGtGeGqAYGWetDqDXRb",(0x78),6))),((Tlu[7]("DqzXzqRGcbcRXGtcfWbGtffWGqAA",(0xbd),4))),((Tlu[7]("RDRVRqXcXVtccccebqzYYbfRzGzDzstWtbcWtGcYfccAVbfefXfRszVRVDqWWWWYWWAqeceXDbDGDDRWRGReXt",(0x51),4)) .. (Tlu[7]("zWXVXbXbtGXebAbXYzftYfzszqztVAtWcbcecqcYWGfYVzfXfXGtqzesGqAYqzqeDbqeAXDXAcDWRRDXRWXDRX",(0x51),4)) .. (Tlu[7]("YztfYGzXcczActftccfYVzcsfDsYfefqWbVesXWXscWfeRWseGGDeResqAGYqtAqqcAeDGAAAVeADDRGGeGGqt",(0x51),4))),((Tlu[7]("qsWeeRsqYRYAbffA",(0x2d),1))),((Tlu[7]("AtRGRfXcbcfbszsXtYfsfRVXVAsbeAeWGXqDRXDGAzRRGzXz",(0x47),1)) .. (Tlu[7]("AGReqRDYYebtzqtftYcfcWsbzzfYeVeGqzqRqfeeXfGAGbAY",(0x47),1)) .. (Tlu[7]("AfXsXARfbtbttztRtbYqcVszzzfbAcDDXVXXXsWAeYGX",(0x47),1))),((Tlu[7]("cRVcfqcbqsGDtb",(0xca),3))),((Tlu[7]("zAtfzzcqbWzG",(0x29),1))),((Tlu[7]("ceXqtDAXeYttYczf",(0x5e),3)) .. (Tlu[7]("cWcGDDzAAbYtqfWc",(0x5e),3))),((Tlu[7]("qzAtqbDeqRqc",(0x9b),1))),((Tlu[7]("VcqRAfVXAbAb",(0x45),4))),((Tlu[7]("bDcbfVYecWfz",(0xee),4))),((Tlu[7]("DzseffYXefRW",(0x49),3))),((Tlu[7]("teVWcefbtXzf",(0x15),1))),((Tlu[7]("WcVGAtsYGsDA",(0xff),6))),((Tlu[7]("XtWeffbGfqcV",(0xde),1))),((Tlu[7]("fszDzXVDRWAYWYXeAVDqqWqt",(0x40),1))),((Tlu[7]("ccqGRDecXtXRGebzDXqR",(0x55),2))),((Tlu[7]("DRYRVWsWYfVYcfbAcWff",(0xff),5))),((Tlu[7]("WGebeceDWeeGWRARWtGG",(0x82),5))),((Tlu[7]("bqfRsfzYtqzX",(0x3),1))),((Tlu[7]("cstzsYcDtqzVRfXYGXtG",(0x23),3))),((Tlu[7]("cbXWGssGzXDbbXAcbDDzteWV",(0xe7),3))),((Tlu[7]("AAXYWbceGtAtGGqDszqqXRbfbWqDcc",(0x25),3)) .. (Tlu[7]("qXYtcbDeWbXtAGDDezAqXXYfDWYAGc",(0x25),3))),((Tlu[7]("qRWfcDzYYeeV",(0x37),3)) .. (Tlu[7]("DRbVsDAbseqV",(0x37),3)) .. (Tlu[7]("tXXVGDztYeeV",(0x37),3))),((Tlu[7]("AeeGesXYWzGY",(0xee),5)) .. (Tlu[7]("AWetGDXzeqWs",(0xee),5)) .. (Tlu[7]("AfGbWeXzeDeA",(0xee),5)) .. (Tlu[7]("AfWYqzXbGRGR",(0xee),5)) .. (Tlu[7]("AsetqtXzqGGs",(0xee),5))),((Tlu[7]("VGDWDcsADAAtWqRbAzeqXfXe",(0x4f),4))),((Tlu[7]("qDXbeXDqGfeeRDVecs",(0x99),1)) .. (Tlu[7]("qRDsWsDsWGGYRXccsX",(0x99),1)) .. (Tlu[7]("qRDseYDcWfeXRAVcsf",(0x99),1)) .. (Tlu[7]("qDXYqzDfeWqV",(0x99),1))),((Tlu[7]("YAsDsRzssWsW",(0xfd),4))),((Tlu[7]("zGtVXYftfWbG",(0x9),2))),((Tlu[7]("sYsXqzseetAG",(0x12),6))),((Tlu[7]("YczzffzebRVD",(0x6f),6))),((Tlu[7]("RzbAAtzVXXDG",(0x3a),2))),((Tlu[7]("qRGcXDGqRYYV",(0xc5),6))),((Tlu[7]("zRtzbbcfzRYD",(0x29),1))),((Tlu[7]("DqqWGeXResfX",(0xb4),1))),((Tlu[7]("VYAqXzWfXtXt",(0x69),1))),((Tlu[7]("qGsGeXDbssWWRXetAebG",(0xd5),6)) .. (Tlu[7]("VAAYsYGcDeWAesXfeGGz",(0xd5),6)) .. (Tlu[7]("WsWWAWefWtRfWRqbXXDb",(0xd5),6)) .. (Tlu[7]("efWeDtezqfRXecqtbe",(0xd5),6))),((Tlu[7]("zRfqsAtWGVGGcqse",(0xe),4)) .. (Tlu[7]("eztzesVRbVDbcWGR",(0xe),4)) .. (Tlu[7]("VWtzVfsbccGfeRcR",(0xe),4)) .. (Tlu[7]("ssVetVWYeXAR",(0xe),4))),((Tlu[7]("DcqDeXYttYceYAzf",(0x94),3)) .. (Tlu[7]("zssDtzYeqfWeqeVt",(0x94),3)) .. (Tlu[7]("zYDGRXtfqctWWeAY",(0x94),3)) .. (Tlu[7]("fzVtGfzDtDDz",(0x94),3))),((Tlu[7]("cGbttWVAXWRzqWDGRDDbGcqcXfGDcb",(0x46),1))),((Tlu[7]("ebDGAfWGReRYWXRt",(0xc2),5)) .. (Tlu[7]("XYetXeAVWqXzAWWf",(0xc2),5)) .. (Tlu[7]("DWXzefRYAfWAAWDf",(0xc2),5))),((Tlu[7]("cGftVsVsseqcWtWtWXWXGtGzGbGf",(0xdf),2))),((Tlu[7]("ceeGWAfeGcAzVWqAqWssADDX",(0x2c),4))),((Tlu[7]("bffVcWYfVbsRztWYVqtc",(0xe8),4)) .. (Tlu[7]("tRtqYYtRVDzbWYWzzRVs",(0xe8),4)) .. (Tlu[7]("cqbqfGszYWfRsWzsWqVs",(0xe8),4))),((Tlu[7]("AzAqDXDXXYzAXqXqbsbsYqYGYWYD",(0x67),2))),((Tlu[7]("tbzcWWtAtDGccWfbAzWzGsDW",(0x3),6))),((Tlu[7]("GRYtYGAfbbbzDq",(0x38),2)) .. (Tlu[7]("DGqeXtXcADbXte",(0x38),2)) .. (Tlu[7]("RVYfqXzGtzDbzb",(0x38),2)) .. (Tlu[7]("GRYVbcAfbcYRDe",(0x38),2)) .. (Tlu[7]("RqRDAGbRbV",(0x38),2))),((Tlu[7]("bAbDYWzczWXqtAcAcAVcVcVs",(0xf3),6))),((Tlu[7]("AGXAGYGeYqDqbbtY",(0xaa),6)) .. (Tlu[7]("GeXRsqceRfAbzeAD",(0xaa),6)) .. (Tlu[7]("XVGeGVbqqeDqzGXq",(0xaa),6)) .. (Tlu[7]("sDDGRezbRRDc",(0xaa),6))),((Tlu[7]("ctsqqcfqGGeXVqqeGGsbGWRb",(0x2e),4))),((Tlu[7]("tWVfWVczqbqcfVWs",(0x18),4)) .. (Tlu[7]("eAtqsGWGYbDGftGc",(0x18),4)) .. (Tlu[7]("VRtqWVGccRGXGWfs",(0x18),4)) .. (Tlu[7]("efsscYscsXDW",(0x18),4))),((Tlu[7]("qXXYAzGYDW",(0x56),5)) .. (Tlu[7]("XAGWDVXsGA",(0x56),5)) .. (Tlu[7]("XsAqGzRbDV",(0x56),5)) .. (Tlu[7]("qXXYAt",(0x56),5))),((Tlu[7]("zbfXVGfctGtRfztGbscAzVbAcstYzG",(0x9b),5))),((Tlu[7]("AsbfbzDetRcb",(0xab),4)) .. (Tlu[7]("AVtctbDWtWYX",(0xab),4)) .. (Tlu[7]("AWYebqDWztcY",(0xab),4)) .. (Tlu[7]("AWzVYbDeYfYz",(0xab),4))),((Tlu[7]("seWzeVeVGWRtqzqzqRqRDzDYAXDc",(0xb0),2))),((Tlu[7]("YsXRAYqDAVGeqsDDqYbDfVWe",(0x8),3))),((Tlu[7]("eqRADRGqXVYcqeYsbYAG",(0x7e),4)) .. (Tlu[7]("DcDYGsDcbtqVYsYWAcXD",(0x7e),4)) .. (Tlu[7]("RYGYXbbWGRXcbRqDzYXD",(0x7e),4))),((Tlu[7]("WcezXYfXeDGXteGszfGtzYqXtAcG",(0xf2),3))),((Tlu[7]("fYsReXfqAeADVDDbADsDDDAD",(0x31),4))),((Tlu[7]("YDtsXzfVfDbWctcfYR",(0xf5),2)) .. (Tlu[7]("cGfzXbcbzqbGVRfAYD",(0xf5),2)) .. (Tlu[7]("YGYqXctVVbbVcfscYR",(0xf5),2)) .. (Tlu[7]("ctYVRGzszebVcGczYq",(0xf5),2)) .. (Tlu[7]("czYVRGtbcqbeceVbYD",(0xf5),2))),((Tlu[7]("qeqGAfDYDfGWReXeXeYYYYYc",(0x46),6))),((Tlu[7]("ztzqtXtzfYcDsb",(0x38),2))),((Tlu[7]("RYeWqcYqscfzYbcDcRbzVWVc",(0xfb),5))),((Tlu[7]("RRDVADXA",(0x2b),5)) .. (Tlu[7]("AWAAAeXe",(0x2b),5)) .. (Tlu[7]("XcAAAXRe",(0x2b),5)) .. (Tlu[7]("XVAzDzRe",(0x2b),5))),((Tlu[7]("DRAADzDVDzXtqGDcDz",(0x28),5)) .. (Tlu[7]("DRAWAqAVWRXtXXRbqA",(0x28),5))),((Tlu[7]("Vt",(0xa8),1))),((Tlu[7]("bWbsYGYbctcD",(0x68),2))),((Tlu[7]("VYfRfYsbtVscsXsqVXWRfcet",(0x82),4))),((Tlu[7]("tYsRbecqYqbzGeeADfRAqfRzWt",(0x1e),1))),((Tlu[7]("zDzVtRcstcbbeRDYAbqGAVqW",(0x2a),1))),((Tlu[7]("AeDfDYXqRbYzbRbR",(0x35),1))),((Tlu[7]("DsXXcXYctfVsbDYfWscsVAeD",(0x3e),6))),((Tlu[7]("eeqcAzDYDeDfRGXqDsAVYtbXzsYXzVcbtWcWzAzbVDVeWVssWqsWeDeqGVqqGYWADGRzDRXqRAbbRDDcYczfzztY",(0x2d),6)) .. (Tlu[7]("sbseWzWqsRGVbDzXsRtYcseWVsVVqtXXfscRVbzeVesGsseYVRscfGWbVAqGAqAWRzqXAfqebWbXbsXXzAtbte",(0x2d),6))),((Tlu[7]("tXVGWtcDGqWV",(0x20),4))),((Tlu[7]("sfVtzcWYsqtGWYGWcXGWWcVY",(0xaf),2))),((Tlu[7]("XbzfXVVRGcDVqVGtXz",(0xeb),6)) .. (Tlu[7]("GWfeezARczYYzVfAzA",(0xeb),6)) .. (Tlu[7]("XcXDbsXXVGesDXWRAG",(0xeb),6)) .. (Tlu[7]("XDbVYYbWYDzXzttW",(0xeb),6))),((Tlu[7]("bczXVsYz",(0xe4),4)) .. (Tlu[7]("czVqDzAV",(0xe4),4)) .. (Tlu[7]("qWqDAVDs",(0xe4),4)) .. (Tlu[7]("qtAYDzAf",(0xe4),4)) .. (Tlu[7]("qWqD",(0xe4),4))),((Tlu[7]("WtsXcAqeWWVtADDfstAtGRWD",(0x87),2))),((Tlu[7]("WzRRcXDfzXYAzfbbcDecGzsG",(0xcb),3))),((Tlu[7]("feVWVDsYsD",(0x18),2))),((Tlu[7]("XGGsqWXAezWRReGDqsRqqcfW",(0x6f),5))),((Tlu[7]("AtesbVXcqfYzbAAqXGYeRbzYtzXffeVtbGtXcRYA",(0xf4),2)) .. (Tlu[7]("fVfDVzsqsVscebWqWRefeqqtfWtqbtVctWYesW",(0xf4),2))),((Tlu[7]("qb",(0x1a),5))),((Tlu[7]("eDAeRzGGbWRAqARebGAVtctW",(0x7e),4))),((Tlu[7]("XXVDVeYYsYfWzbVtVXtbfReb",(0xe4),4))),((Tlu[7]("tWcesYfRzftqsftWDsWtDDDY",(0x13),1))),((Tlu[7]("RGDXzWXDbAcYecXXtzVVtAcqWb",(0x5c),6))),((Tlu[7]("VXRbDGWsDGRzDReYWbXGWVsW",(0x6a),1))),((Tlu[7]("DGbXqeYWbWAR",(0x45),2)) .. (Tlu[7]("btbRqeYzRXAR",(0x45),2)) .. (Tlu[7]("beXsqWYfbXAR",(0x45),2))),((Tlu[7]("fWfRfYtbVfYA",(0x75),1)) .. (Tlu[7]("fWfRfYtbVfYA",(0x75),1)) .. (Tlu[7]("fWfRfYtb",(0x75),1))),((Tlu[7]("czzDtXVfDs",(0x4b),1)) .. (Tlu[7]("zGsXbftVeV",(0x4b),1)) .. (Tlu[7]("YGbeVWbeXR",(0x4b),1)) .. (Tlu[7]("czbsYDVVDt",(0x4b),1)) .. (Tlu[7]("zb",(0x4b),1))),((Tlu[7]("YAYAzczY",(0x39),6))),((Tlu[7]("zAtccWtqfGfVse",(0x2f),2))),((Tlu[7]("sDfcfVcYfscYfWsefccAfVscsRszVV",(0x5f),5))),((Tlu[7]("VXVXYDcRsAtbsVeqcssqWGfAetAAsY",(0xa2),2))),((Tlu[7]("VzWDAcVRDqDqWbRbAsWDRfAteRXAbW",(0x43),4))),((Tlu[7]("VbRfDVqGAqRDDAeYGc",(0x6c),1)) .. (Tlu[7]("VtXtAcqWAVXRDDGseq",(0x6c),1))),((Tlu[7]("AADAtRYDXXfqzfYbsctzzYetfcceGG",(0x32),6))),((Tlu[7]("ADeAqDRzczcctWfGVqfYtDzsVGbRXb",(0xc7),1))),((Tlu[7]("RzRzebAYRXGtRebRqGbAXDAXbfzqRt",(0x2f),2))),((Tlu[7]("qzWqVAAG",(0x12),6)) .. (Tlu[7]("sVqAfAWV",(0x12),6)) .. (Tlu[7]("szfDAYGY",(0x12),6)) .. (Tlu[7]("GXWRsbAA",(0x12),6)) .. (Tlu[7]("VYsY",(0x12),6))),((Tlu[7]("tfcYVfzActsczftsYzfbzbbGcqzszD",(0x15),5))),((Tlu[7]("cGYGbscfYttAsXYDtAsVYGtbVDbebs",(0xa8),5))),((Tlu[7]("ccccXzztfYbfcqsbYAWtWXzRfRWXcz",(0xcd),2))),((Tlu[7]("fsbczbsXtYDe",(0x33),1)) .. (Tlu[7]("fsteYcsYYbXG",(0x33),1)) .. (Tlu[7]("fGtWbDsXYXAf",(0x33),1)) .. (Tlu[7]("fGtRzb",(0x33),1))),((Tlu[7]("RXfbzcbYtbtfbXVXfVYAscfzzDWqes",(0xd2),4))),((Tlu[7]("GDqDYXXRRbtAbVXYffbYtGsbzefbWA",(0x51),6))),((Tlu[7]("DfXAcsWW",(0x29),3)) .. (Tlu[7]("czDGbsfR",(0x29),3)) .. (Tlu[7]("DYzAXtfX",(0x29),3)) .. (Tlu[7]("bftXRcGW",(0x29),3)) .. (Tlu[7]("XfYR",(0x29),3))),((Tlu[7]("RYcXfGbscWfYfAzVtssfYYAtWRDzDc",(0xeb),1))),((Tlu[7]("GqRXbftcWGWeGYXsADsDAYsYsGtDff",(0x34),3))),((Tlu[7]("bqVWfDbbfzVsteftsRtcccsVzXcqcY",(0x87),5))),((Tlu[7]("cAcAXGzqfebDftsWzcWqestVeWVDcR",(0xc5),2))),((Tlu[7]("fVtXzAVA",(0x42),1)) .. (Tlu[7]("zebqsztt",(0x42),1)) .. (Tlu[7]("bGcVYAzY",(0x42),1)) .. (Tlu[7]("fstszDVA",(0x42),1)) .. (Tlu[7]("tAzV",(0x42),1))),((Tlu[7]("ARffXGYbXqAscGVXebsADcsDXbzeGV",(0x7),3))),((Tlu[7]("GGYtRRqeRXXqAezeYbDVzRbARscffY",(0x8c),4))),((Tlu[7]("qtbsRDAtXDYWDztzYeDXtsYfXbcRfG",(0x95),4))),((Tlu[7]("XDfstcbeffsqYsfecR",(0xde),4)) .. (Tlu[7]("XDfDccbGVzcbYqseWf",(0xde),4))),((Tlu[7]("VqAeqtsARYqcWqRqDzeWXbARGebsYt",(0x4e),4))),((Tlu[7]("cWXebAAWDDAqfAfXcVztVYYfWVWVqb",(0x21),3))),((Tlu[7]("XsfbzqbsscscYeseVbzVsRfAtsefGY",(0xdc),4))),((Tlu[7]("qtVDfVVzWG",(0xfb),3)) .. (Tlu[7]("WVbWqVWssR",(0xfb),3)) .. (Tlu[7]("ezqqfbcYqD",(0xfb),3)) .. (Tlu[7]("DbcDqfcbsG",(0xfb),3)) .. (Tlu[7]("fA",(0xfb),3))),((Tlu[7]("tADYebtWsYetzWXXfzVGDDVfzqzDtc",(0xb5),3))),((Tlu[7]("XetYfcbetqsbYWsWfXzfsDfqtVecGb",(0xdb),4))),((Tlu[7]("bfDbzXqA",(0x1d),3)) .. (Tlu[7]("ezXVVXVG",(0x1d),3)) .. (Tlu[7]("bYbbeqVq",(0x1d),3)) .. (Tlu[7]("DfYtWAeA",(0x1d),3)) .. (Tlu[7]("eDzG",(0x1d),3))),((Tlu[7]("bAczcfYGVqsczqWqsztWebVRceGsqt",(0xee),4))),((Tlu[7]("DqWfqDAAWfWWAfesqzXbWbGGRqWsWD",(0x65),5))),((Tlu[7]("sAVVVtVX",(0xc1),4))),((Tlu[7]("DVRbDRDD",(0x71),6))),((Tlu[7]("DXzAeW",(0x42),3))),((Tlu[7]("GAfVbzWR",(0xd5),3))),((Tlu[7]("bAYtzfcs",(0x6b),2))),((Tlu[7]("RRAsAGXq",(0x35),1))),((Tlu[7]("GYeRXXWRGDcGcGGq",(0x61),3))),((Tlu[7]("GXAtAWDcqc",(0x86),6))),((Tlu[7]("WXWsGYeAGsGeDD",(0xda),2))),((Tlu[7]("VecYcRfXfsfqVVsb",(0xad),4))),((Tlu[7]("YXtXzDfGcqVesXsY",(0x94),1))),((Tlu[7]("Aq",(0xc),5))),((Tlu[7]("ADDsfttzce",(0x5c),1))),((Tlu[7]("VRcAsAVfeGeGWWqqGe",(0xc3),1))),((Tlu[7]("WtWDebGceGGXqcAzeR",(0x9a),6))),((Tlu[7]("bzYzYtbY",(0x3f),6))),((Tlu[7]("cAfV",(0x73),1))),((Tlu[7]("zVVYsYszVb",(0xe0),6))),((Tlu[7]("YfbR",(0xb8),2))),((Tlu[7]("VbtctcctVf",(0x4a),2))),((Tlu[7]("sfcestVbVYWsWXqVGz",(0xbe),1))),((Tlu[7]("VYVqVRWzsWWDezGbsA",(0xbc),6))),((Tlu[7]("XVYfYztAzttbftfDsfVqtWDGAs",(0x6e),1))),((Tlu[7]("qtDVDXXqXRXtYVYztbzWbfYDbG",(0x31),1))),((Tlu[7]("fVsbsDVRfqVVsbeVWAWD",(0x74),5))),((Tlu[7]("czeeGYXsfXtsADbtDqcz",(0x99),3))),((Tlu[7]("WAGXGctVVeADAAsYtz",(0x93),3))),((Tlu[7]("sV",(0xea),4))),((Tlu[7]("VzVzYbcYVXztVeWRtG",(0xd9),2))),((Tlu[7]("GWGtGVAc",(0x15),1))),((Tlu[7]("VsDfDYseDeAbWeReDbeVRRAAGsbfYY",(0x4c),4))),((Tlu[7]("VXseWGWcGW",(0xfe),2)) .. (Tlu[7]("cVtsbsDtWz",(0xfe),2)) .. (Tlu[7]("fcbbttfDYc",(0xfe),2)) .. (Tlu[7]("XezGfWbAfz",(0xfe),2)) .. (Tlu[7]("VRVR",(0xfe),2))),((Tlu[7]("tVVVeYcteqWAfcqceqVYqeesszDbDA",(0x17),4))),((Tlu[7]("XczDVetfYfsDtbcReWDeXWYDXcWAsRDfWfWGRXGVDebG",(0xd2),6)) .. (Tlu[7]("cRzbbRVetVzcWtzAtAeRsDfXqqWfsbDcqYesXbGqAGbG",(0xd2),6)) .. (Tlu[7]("XGtVszYtfcWVfGVsGYscWzqeVfGzDRzDtzfAtteDqY",(0xd2),6))),((Tlu[7]("RXcAtRbcctszYAsqfstzfXeqcf",(0xcd),2)) .. (Tlu[7]("szVGWcsXWGWAAbRWWqsAtVszGz",(0xcd),2))),((Tlu[7]("fbbGzqWX",(0xa2),5))),((Tlu[7]("cAebqDAqGqcXtYWDfsczGVscWqAbbf",(0x12),6)) .. (Tlu[7]("cAXXbYVWctcAWttttWeDfcWsqWWcWY",(0x12),6)) .. (Tlu[7]("cqXDtYVVcWfYWfcVteeDVecDqAWcVG",(0x12),6)) .. (Tlu[7]("cAXYbfVWzWftWYfWVVeDcDWVAzVzeX",(0x12),6)) .. (Tlu[7]("bWbWVsYWcAWYVYcteXVefcqWsqst",(0x12),6))),((Tlu[7]("bqfYsAbzsVsstecefWtfVzVAzAfqcDzctcYtfXzYbecGtbbYcbtYbDsqbRze",(0x87),5)) .. (Tlu[7]("bYfsVcbbffVDtcfRsAtVfGVfzXfAfGzsbfzYfDtDbzcGzztVctzebWsGbRzA",(0x87),5))),((Tlu[7]("fqbYzAfzzVbscGzYtVcVzGbz",(0x9f),5))),((Tlu[7]("eqADRVWRRsAGWfAqXcse",(0x44),5))),((Tlu[7]("XX",(0x96),5))),((Tlu[7]("qtWsfq",(0xae),2))),((Tlu[7]("ttVffGtqVssRzzsWctRY",(0x10),5))),((Tlu[7]("YYAbGXGbYecWVR",(0xc1),1)) .. (Tlu[7]("DcGqqWRDVefWbV",(0xc1),1)) .. (Tlu[7]("qqWAXtqsVY",(0xc1),1))),((Tlu[7]("DfDqDfARAY",(0x23),5))),((Tlu[7]("GeeefXGeDYst",(0x9f),2)) .. (Tlu[7]("ezWXfAqtessb",(0x9f),2)) .. (Tlu[7]("sqGefDGtAWsc",(0x9f),2)) .. (Tlu[7]("AVAVsc",(0x9f),2))),((Tlu[7]("qWWcttctcDfRfWsAqfcAfqbcfzVGYGVRcRzA",(0xe4),2)) .. (Tlu[7]("ReYsAqYYtVRzzGzsXccqzXbWtXVezbsfVV",(0xe4),2))),((Tlu[7]("XDfXzXbRtXVX",(0xdf),4)) .. (Tlu[7]("XRVbtDbGfbVG",(0xdf),4)) .. (Tlu[7]("XqfXtqbqfDsW",(0xdf),4)) .. (Tlu[7]("AtGssXWeWGeq",(0xdf),4)) .. (Tlu[7]("VXWt",(0xdf),4))),((Tlu[7]("cszztGeDRXAtqYRtqs",(0x50),1))),((Tlu[7]("VfetzszAXAGDsqGsstbYWtbezAsWsX",(0x1e),3))),((Tlu[7]("AeAezesece",(0x80),3))),((Tlu[7]("tAccYXfqtA",(0x19),1)) .. (Tlu[7]("sDzctWYWcD",(0x19),1)) .. (Tlu[7]("VtVsfGtWbD",(0x19),1)) .. (Tlu[7]("tRfWbcfsze",(0x19),1)) .. (Tlu[7]("fA",(0x19),1))),((Tlu[7]("tcsscezRVXsezfbcbA",(0x95),5)) .. (Tlu[7]("tscRfbzRfzVqzWYGzW",(0x95),5)) .. (Tlu[7]("tGcVsRzDsRcezszstR",(0x95),5)) .. (Tlu[7]("tscfVczRfzsWzftYtX",(0x95),5))),((Tlu[7]("VWAGeGseGGDGWsReAV",(0x4a),4)) .. (Tlu[7]("VVGAAVsfDeqfWfDsXz",(0x4a),4)) .. (Tlu[7]("zRYzRGXcXfbVXWbA",(0x4a),4))),((Tlu[7]("fVDqtYffbqtDWfGesXYb",(0xcb),3))),((Tlu[7]("bzbbfeYebGsbcVfcWq",(0x51),6))),((Tlu[7]("qVDVRRDXeb",(0x94),1)) .. (Tlu[7]("XfqcAReXAD",(0x94),1)) .. (Tlu[7]("AGRGGYqqGX",(0x94),1)) .. (Tlu[7]("qqRVXVDbWD",(0x94),1)) .. (Tlu[7]("RfqWDDet",(0x94),1))),((Tlu[7]("RDXAbYbfYY",(0x84),2))),((Tlu[7]("AeYYteDWbRtDRWcWzXXfcDzq",(0xab),4)) .. (Tlu[7]("AGzWtcDetcYeRVtRzXXVVYtX",(0xab),4))),((Tlu[7]("fYeeAYVbeVAfsbGADtsRRYDR",(0x33),4))),((Tlu[7]("bffqsR",(0x9),5))),((Tlu[7]("bq",(0xce),1))),((Tlu[7]("ReXbAAYqtWRczYcWXetDVebGfzsAztRX",(0xe9),2)) .. (Tlu[7]("bfzbDczRbXRqfcYXbbzRfXYcsfcAzb",(0xe9),2))),((Tlu[7]("WXWXeseReq",(0xee),4))),((Tlu[7]("DGRcVqfVDDWRDYfeXftAXsbW",(0x99),3))),((Tlu[7]("AtzcqcDWXs",(0xf6),3))),((Tlu[7]("ztVzGbGRsYGcGeWbRt",(0x3f),4)) .. (Tlu[7]("qcVzqVqzsYqXDRWYRY",(0x3f),4)) .. (Tlu[7]("GtVbebefVXeDAWWzqY",(0x3f),4)) .. (Tlu[7]("GWVtAtGGsbAWGV",(0x3f),4))),((Tlu[7]("eR",(0xd1),6))),((Tlu[7]("XbqbebRqqXWARYGXszYDsbVf",(0xf3),5))),((Tlu[7]("tXzcXW",(0x11),2))),((Tlu[7]("cs",(0x4a),3))),((Tlu[7]("DeYescfezWWWsstcVcVetAscGeffWfqbVzqGGqszAVGAWtqbDs",(0xf5),4)) .. (Tlu[7]("YYssfeztWtVGzXVfVRtRVAGefbqfWeVbWAqfVRARqfsRGGDb",(0xf5),4))),((Tlu[7]("fsfecqcWct",(0xe4),5))),((Tlu[7]("GADXbsqAXqbGARzRYfDqttYY",(0x91),4))),((Tlu[7]("sYeqDffD",(0x36),3))),((Tlu[7]("tRzesAzcVVeVDGzWtWtezs",(0x19),6))),((Tlu[7]("YGYfbXYf",(0x6d),4))),((Tlu[7]("YcWbYefYqebDeYtV",(0xbc),3))),((Tlu[7]("zbWRAe",(0x13),3))),((Tlu[7]("qsRRXzVYGAVVtD",(0xe7),3))),((Tlu[7]("qVqAADGq",(0x96),6))),((Tlu[7]("zqzRbcDtWGecetAf",(0xe9),2))),((Tlu[7]("zVtzzGff",(0x92),1))),((Tlu[7]("VGcVGsRWtDcVcctz",(0xb),6))),((Tlu[7]("efzcfVGf",(0x6f),3))),((Tlu[7]("eRsXezetRfzcfsfA",(0xed),4))),((Tlu[7]("YqYszzzVfV",(0x5f),2))),((Tlu[7]("qzesXXcYWAGbGfqYeY",(0xa9),6))),((Tlu[7]("fbtzYWcGbzttczYGzesftqYqsbzetc",(0x22),5))),((Tlu[7]("VebcYtVcbqDYezDeAGeVDtAfWbAGAsqGDVXYqzRRAA",(0xb8),5)) .. (Tlu[7]("VWtcteVcYcDfeXRcDRefDVAYWDRXAGqWAWRzqtDXDf",(0xb8),5))),((Tlu[7]("WVfqtccXfRRtcqRfsDVVtW",(0x99),3)) .. (Tlu[7]("RXcfcebWtYeAbtGXWtAX",(0x99),3))),((Tlu[7]("DtetqDRDqGGfbeDsRRztVWWWsGRAXWfq",(0x82),6)) .. (Tlu[7]("GfDDGeecXWGcGcYVqGDezXXqRYcqXbbf",(0x82),6)) .. (Tlu[7]("eDWVRfeYARbGAAAYYDDtbztVbsXtfzzA",(0x82),6)) .. (Tlu[7]("WbqAXWeGGqbeqYXYzVADDDtXbqztfD",(0x82),6))),((Tlu[7]("RDGbqRbWceVWWDVcXARRcfXfXGfXYVcesG",(0x62),6)) .. (Tlu[7]("AbGzXRAWqtYsXcDGttRRbDcDXDtVsztRYR",(0x62),6)) .. (Tlu[7]("ctcWszceqtAszGXARGcfYzbbfXbWYWsG",(0x62),6))),((Tlu[7]("efXqGARbYfXWAAtz",(0xab),6)) .. (Tlu[7]("XcAWGWYbAtRYzqXA",(0xab),6)) .. (Tlu[7]("VRWtWWeVszfGAsRV",(0xab),6)) .. (Tlu[7]("qXADbcqcRDzeGWAb",(0xab),6)) .. (Tlu[7]("GVRsYeRDXGtc",(0xab),6))),((Tlu[7]("zczzXbtfcWbVtsVfYefXWctbetGtcYqYGXfe",(0xb9),2)) .. (Tlu[7]("bqYzRRtDfGbVcGsVYsfXWetbWDeqccseWbfe",(0xb9),2)) .. (Tlu[7]("csctXbcbzfbscbczYqsqfzzVeVVecVGcWbfq",(0xb9),2)) .. (Tlu[7]("cfffbVVfcYYAcAsGzRsceecfezGGfG",(0xb9),2))),((Tlu[7]("DRDstYVfWYVeAGsqtDYzzfqfVVDXYeRAAeWbsbqt",(0x12),3)) .. (Tlu[7]("AebtAtctXcWGfDDDRAAsGbYcbYfqqGAqtDbbWffV",(0x12),3)) .. (Tlu[7]("zARbAfcsssGXXGXDsetzAtbtAVtGXDcAbResfYcf",(0x12),3))),((Tlu[7]("zqcVXGfctfYYcqcDzVVcfAteeGGecA",(0xc3),2))),((Tlu[7]("WzAcqDeWVt",(0x75),2)) .. (Tlu[7]("AqqYeYDcXe",(0x75),2)) .. (Tlu[7]("qeWeAqXfeq",(0x75),2)) .. (Tlu[7]("RfqAeWRe",(0x75),2))),((Tlu[7]("fsYsYzsettAcWzRzDsVt",(0x3a),1))),((Tlu[7]("qVXszWtqbVtsVsYcVXfc",(0xd2),4)) .. (Tlu[7]("RXcstWbbVbcsYbtAVz",(0xd2),4))),((Tlu[7]("DXeYGVAzGYWeXseWqbXzWVebRGeAWR",(0x66),5))),((Tlu[7]("DsDYtqsfcX",(0x86),3))),((Tlu[7]("bzztzDtbzttYtt",(0xd5),5))),((Tlu[7]("qRfDsGAqWG",(0xb1),3)) .. (Tlu[7]("qAzDAqWqAW",(0xb1),3)) .. (Tlu[7]("RAVXAqAqbe",(0xb1),3)) .. (Tlu[7]("qDsADGAqzW",(0xb1),3))),((Tlu[7]("scVYsWeAWeWceYWfDcAcAseYWsGsGWGA",(0x7b),5)) .. (Tlu[7]("scVVstDzWGeVWVWfWsWWWcWbeYXbGXGe",(0x7b),5)) .. (Tlu[7]("VssYVqeYeXWcGqeAWXWzWVAqWVqqGX",(0x7b),5))),((Tlu[7]("VcDVRfeYXXAYesDXXWWzAeXY",(0xbd),5))),((Tlu[7]("WfWtebGbGzeG",(0xef),4))),((Tlu[7]("YRcfGGWbtsGDbYseAXDfzqDbfVfDzb",(0xda),3))),((Tlu[7]("tsYDzWzWzsfctActcscb",(0x83),4))),((Tlu[7]("cfzetbtctftDcccWcY",(0x89),4))),((Tlu[7]("AsbeYRDctWYcRcYRctXftzfc",(0xa9),4))),((Tlu[7]("WGVzqtbqsAXzRGVRGfDGDRqc",(0x35),3))),((Tlu[7]("besbVqYesDfezeVtWWtGssee",(0xee),4))),((Tlu[7]("zsYYRbtGzYXtzXfXbsfeVGYA",(0xf4),2))),((Tlu[7]("YtcGfYbtVYfsbfVDcRtAsqct",(0x4),5))),((Tlu[7]("czzAXqfftAbRcGsGzzVXfRtW",(0xd9),2))),((Tlu[7]("DzXWteRXYWfVzGbGszYAcRWA",(0x52),6))),((Tlu[7]("cVtbXXfecbYzcRsRzVWtsXtG",(0xd5),2))),((Tlu[7]("VYWsAWsRGsRfAbGebYAqRWYe",(0xc3),6))),((Tlu[7]("esXcDsWXRDDtqqDRDYqtAqDG",(0x46),5))),((Tlu[7]("qDXXYcAGzRbGDAcYczRGtAcf",(0x9f),4))),((Tlu[7]("YzctbsVbDXcWWRGAcDRWGGbR",(0x8f),3))),((Tlu[7]("szbcbesebsteVDbbbqeeRfRA",(0x31),5))),((Tlu[7]("bRtAeDDeDsWtbbRYceRRDWAX",(0x4e),3))),((Tlu[7]("YAfccttAcRbWcWzfYGVbRbXe",(0xf7),1))),((Tlu[7]("YRzqWYzDtzeqsYfYqeVAWbDf",(0xb),6))),((Tlu[7]("tqVVsYtDcqsVzecAcXzffezW",(0xf),5))),((Tlu[7]("stbVDYWGRcRtGYqbefXeWsWD",(0x5e),1))),((Tlu[7]("ebGVbbDAqfYADGRttebeRWfb",(0x8c),6))),((Tlu[7]("sAAXqWWDRfAeeAXXDcGAbzYc",(0x61),4))),((Tlu[7]("YtqzsszzsRYWeDDAfDsqWWRR",(0x7f),3))),((Tlu[7]("DDWGqXAtGYesAfeAWtXbWDGD",(0xe4),5))),((Tlu[7]("GeVceqWfsDqRDzRGzfYXqVAW",(0x69),3))),((Tlu[7]("YAVWsfYAYffssWffYezGcYbq",(0x9a),3))),((Tlu[7]("zAtXtGsVYWtVeRAYAfqcXeeW",(0x2d),1))),((Tlu[7]("DYDDXXVfeDXAbVcYeDsscbfG",(0x3b),3))),((Tlu[7]("qAqGWRRfReGcDsRXqWbAYcAA",(0x44),2))),((Tlu[7]("sVqtRDGbAVbsqDRVzcXXRWcbbGzsfW",(0x84),6))),((Tlu[7]("WfGqRAGzAqbeDDqDzfDXXWtR",(0x9f),6))),((Tlu[7]("XGRRzqeXDAcVfzzzsfWVtVAb",(0x41),3))),((Tlu[7]("tecGfqzXcDstfebezGfbYXtX",(0x96),5))),((Tlu[7]("VsfYzbsGVYttVXeXcseeGGfA",(0xb4),2))),((Tlu[7]("DqWzWeDqqeeXADefqVAcqtWq",(0xe0),5))),((Tlu[7]("sXGfRVeAAfbtDsqsYXRzbtte",(0xa5),6))),((Tlu[7]("zYcsWWtRVsGfsefeAYVqeDDq",(0x3),6))),((Tlu[7]("eVqDsYDRecXeVcWXfYWRqVGe",(0xc8),3))),((Tlu[7]("YGzVqqRseADRYzRqDfDRXVcW",(0xe9),3))),((Tlu[7]("XDecqDYqVXVqzetGtqctbYYR",(0xd8),1))),((Tlu[7]("zeVqWbtVeGsVcWGDGRfVGWqY",(0xb),4))),((Tlu[7]("DWYbYRRVcGzVXWfDfRbVfWVY",(0xbb),4))),((Tlu[7]("qeYtbRAWzAbWDGtXcbRWtGct",(0x9d),4))),((Tlu[7]("WGesRDeeeRbsDDqDzfbfbGtX",(0x9f),6))),((Tlu[7]("qDRDXVqeAsXeGDAbAqDeGfGA",(0xd1),5))),((Tlu[7]("sqWWDRWGWXXWARGRYVAeDDtz",(0xae),6))),((Tlu[7]("qYqcVRDzDDWcqsDReVDAAXGR",(0x65),2))),((Tlu[7]("zRcceRsGftqGWAVeDfGzWYXb",(0xee),6))),((Tlu[7]("bqzYbtXeAXtzWWXXqfzqsDfc",(0xf5),3))),((Tlu[7]("VtfqssGqDXzbzRAfDDAYVWsV",(0x17),3))),((Tlu[7]("VAYXYqVcXqXzeYRzDWWWRXRW",(0x39),5))),((Tlu[7]("DAbVqXYbttDVYzczRGcWzfXR",(0x11),2))),((Tlu[7]("WcqffVWWeXVeGcDXWbqYqAes",(0x7c),2))),((Tlu[7]("WVXqXsDYGVGRXqGVVbbtcRVA",(0x92),1))),((Tlu[7]("YWsXsGzWWAVWtVseeYcGseWG",(0xfd),4))),((Tlu[7]("eVGqDReqqsXRDsAbYWAADRtc",(0xac),6))),((Tlu[7]("DRqbWVRWGqcXbRcYfezVbbbA",(0xbc),1))),((Tlu[7]("WsRzXfqYAXRGqsXXDWGzReDYDWWRqe",(0xcd),5))),((Tlu[7]("zVYRbfbcbAtb",(0x47),5)) .. (Tlu[7]("bsbXtGbGbDzq",(0x47),5)) .. (Tlu[7]("tRbGYGYY",(0x47),5))),((Tlu[7]("YGXVXRbqbXbs",(0x5c),4))),((Tlu[7]("YGzttqft",(0x55),2))),((Tlu[7]("qAGbGfGqqzGVDAqfqsAe",(0xfd),4))),((Tlu[7]("bqYWzcttzezRtVczcWsqVYVbVRWt",(0x1e),2))),((Tlu[7]("qAGXXqGDqfYf",(0xc8),6))),((Tlu[7]("VGDWRReYXXAYefDDXbWYXW",(0x3d),5)) .. (Tlu[7]("zWeGXVDeeRARADWWAcRqWz",(0x3d),5)) .. (Tlu[7]("bGRXetAfXGeqDXDGWDAXRe",(0x3d),5)) .. (Tlu[7]("VsRXXzeAXbXReWAzXX",(0x3d),5))),((Tlu[7]("YcYbzYtttR",(0x2d),6)) .. (Tlu[7]("bqDAYDzDtY",(0x2d),6)) .. (Tlu[7]("YtYbzczccz",(0x2d),6)) .. (Tlu[7]("YcYRzYtfzq",(0x2d),6))),((Tlu[7]("zWzWtstV",(0xce),5)) .. (Tlu[7]("bRtztttt",(0xce),5)) .. (Tlu[7]("tztztfzt",(0xce),5)) .. (Tlu[7]("tbtAzWzt",(0xce),5))),((Tlu[7]("tVbzbVbtbYYt",(0x46),5))),((Tlu[7]("zGzAzt",(0x1a),6))),((Tlu[7]("AAWtGYteXXffccYWteWR",(0xc4),3)) .. (Tlu[7]("RAcfescGbezetGtqzRff",(0xc4),3)) .. (Tlu[7]("sAXezAGfXcXezeeb",(0xc4),3))),((Tlu[7]("zGzAzDtfceccctss",(0x39),2)) .. (Tlu[7]("YGzttqfttVczceVD",(0x39),2))),((Tlu[7]("YetDzefAcRVA",(0x93),1))),((Tlu[7]("RYRXbW",(0xaa),2))),((Tlu[7]("zDWYsD",(0xf),4))),((Tlu[7]("tWYDtc",(0xf5),3))),((Tlu[7]("WbsGtbVceqccWeqbfeWDecsY",(0xa3),2))),((Tlu[7]("zftGtGczczfGfzfV",(0x2f),2))),((Tlu[7]("cGYqzRVbXtAcWsDGXX",(0x44),1)) .. (Tlu[7]("cWtcYAVRXGRcWVDWRX",(0x44),1))),((Tlu[7]("fectYzVAftzfVYeYteWXWVfb",(0xc2),2))),((Tlu[7]("VYbGteeqRXXXeAXDRDWRXtDY",(0xbb),5))),((Tlu[7]("ctDXeeVfcXtsDsAWDcsebqAbXq",(0x7a),3)) .. (Tlu[7]("YsYeRWYbAqRsWbsDDVGRAXttcD",(0x7a),3)) .. (Tlu[7]("GsRAeXYzAXGYetsGXtWDbeVfWA",(0x7a),3))),((Tlu[7]("DsRbXeYeffWfYXbGVYfbYXtD",(0xbc),3))),((Tlu[7]("WDqDDfeD",(0x70),4)) .. (Tlu[7]("RbqqesDY",(0x70),4)) .. (Tlu[7]("RzecDYXt",(0x70),4)) .. (Tlu[7]("WXDfDseR",(0x70),4)) .. (Tlu[7]("AcRG",(0x70),4))),((Tlu[7]("RbYbtqRDcftVXAfXtcbAVzsc",(0xc1),4))),((Tlu[7]("WzRDXXGfWeqzXReWfs",(0x8b),1))),((Tlu[7]("sqzVbqsbYqbzVqbbtXVfYfXfefAqRR",(0xaf),5))),((Tlu[7]("XfGbAXYq",(0x93),3)) .. (Tlu[7]("AffbbXqR",(0x93),3)) .. (Tlu[7]("WcecRXXG",(0x93),3)) .. (Tlu[7]("bfVYAXVq",(0x93),3)) .. (Tlu[7]("sYWXGG",(0x93),3))),((Tlu[7]("fseAWDVcqeqt",(0x3a),4)) .. (Tlu[7]("ffAtqXVeeGGG",(0x3a),4)) .. (Tlu[7]("fsqGWXVsqDAX",(0x3a),4))),((Tlu[7]("AWGXqeRYfRfstVcqVYfAYtYfssbXXRWAXADVGGqYGf",(0xc5),1)) .. (Tlu[7]("AcGbeGRzcYcYtWcWcYfYzetDsftADDWDDcReGfGtGY",(0xc5),1))),((Tlu[7]("GqXVWVAbqDqVReVGcz",(0xa4),1))),((Tlu[7]("cebVzXVRRtAeWcReAbDVebWf",(0x44),1))),((Tlu[7]("bYzqWAsY",(0x7),4)) .. (Tlu[7]("zsftsAtt",(0x7),4)) .. (Tlu[7]("WzfszXWf",(0x7),4)) .. (Tlu[7]("WtzYfeWb",(0x7),4))),((Tlu[7]("RsRRbcXsbs",(0x57),4))),((Tlu[7]("WzVWVfYDXfVW",(0xf9),3))),((Tlu[7]("GcebesAzeY",(0xa6),1)) .. (Tlu[7]("XfDeGsGDXD",(0xa6),1)) .. (Tlu[7]("XfWeDcqeqz",(0xa6),1)) .. (Tlu[7]("GeWfGVAzWA",(0xa6),1)) .. (Tlu[7]("Rc",(0xa6),1))),((Tlu[7]("GDGYDfbeDezYzfseeAqYGf",(0x6c),3))),((Tlu[7]("WeDGDsqbReXXGeAzXYGtDsqs",(0x4e),5))),((Tlu[7]("AsqesXAGDAetAWRtGG",(0x67),2)) .. (Tlu[7]("AXGWWtAtqqecDYbYGe",(0x67),2)) .. (Tlu[7]("DbAcWYRRRAeVXXXbGG",(0x67),2)) .. (Tlu[7]("RVRbeVAGbYGG",(0x67),2))),((Tlu[7]("qARXXeAszRzDDWbsYq",(0x9d),4))),((Tlu[7]("tGVWfRzYcXsYzWbs",(0x15),5)) .. (Tlu[7]("sezqscctzYfeccfq",(0x15),5)) .. (Tlu[7]("fqcXzGffcXzccebc",(0x15),5)) .. (Tlu[7]("tcfGcczAsYsYzVbf",(0x15),5)) .. (Tlu[7]("fszVffVD",(0x15),5))),((Tlu[7]("cRVDsDVGef",(0xc6),1))),((Tlu[7]("VYbDzeeWDcAYebADAcWtAqRb",(0x3b),5))),((Tlu[7]("zztWtccztWcWffcDetfWVefAVe",(0x94),4))),((Tlu[7]("DbqesqAbqfec",(0x80),2))),((Tlu[7]("eRqDAWDXXYXbXGbDbsbztY",(0x1c),1))),((Tlu[7]("DVqXAXqADfADDY",(0x22),4))),((Tlu[7]("WXsYsDeDebWWWeeqGVGe",(0xdd),4))),((Tlu[7]("WsGRAADRXXAbDq",(0x1c),5))),((Tlu[7]("RfRbYfXYbfXDbVYRYztG",(0x6b),2))),((Tlu[7]("eYbYstzbcfGcDsXf",(0x3f),3)) .. (Tlu[7]("RYqbYtWtYfscYsGV",(0x3f),3))),((Tlu[7]("eYbcXVzGADRfVVqzqebAAXczbc",(0x7d),3)) .. (Tlu[7]("AYDYsVRqGAXfYtRscWzDsRzzVb",(0x7d),3)) .. (Tlu[7]("ebbcqVcqGDRfGttVDWtADXXseY",(0x7d),3)) .. (Tlu[7]("ARDAtbVzVVYefDtRXVbc",(0x7d),3))),((Tlu[7]("fDqbezbVAeeDGRftzV",(0xcd),3))),((Tlu[7]("sbseWeeYGD",(0xf8),2))),((Tlu[7]("fWeGWbefGs",(0xea),1))),((Tlu[7]("DsRsYXYszztqzqfffXft",(0x5d),1))),((Tlu[7]("AfAAAADcAW",(0x82),6))),((Tlu[7]("DARWRWXsXt",(0xb8),5))),((Tlu[7]("ttbqYqbqcVYXzszezqzX",(0x71),4))),((Tlu[7]("qXADDsDGRYXVXXbVzX",(0x88),2))),((Tlu[7]("beYtYVYe",(0x6b),4))),((Tlu[7]("cGfbfDce",(0xf6),6))),((Tlu[7]("bRYszbzz",(0x70),2))),((Tlu[7]("eDXzqqsz",(0x9),3))),((Tlu[7]("WfRWXXez",(0xb),3))),((Tlu[7]("XGDcAsXVRV",(0x34),1))),((Tlu[7]("GWeeWsWqeV",(0x7),5))),((Tlu[7]("DzDADXRz",(0x34),4))),((Tlu[7]("bcbqzczRtYcVcDVXtczR",(0x7c),1)) .. (Tlu[7]("feYDtetstVcbfGsRsDzR",(0x7c),1)) .. (Tlu[7]("YbbWtXzGVAcfcVsA",(0x7c),1))),((Tlu[7]("AYGGqGGsAbqWRWqXDb",(0xd),4))),((Tlu[7]("qtYRWebfGYbX",(0x24),3))),((Tlu[7]("bVYbXAWVstDX",(0x25),3)) .. (Tlu[7]("DsAzzAGsztYR",(0x25),3)) .. (Tlu[7]("cAAVXtYA",(0x25),3))),((Tlu[7]("XWbzbfbfYDzbzGbs",(0x33),6))),((Tlu[7]("qXGWqWGfqRqVqG",(0xb),4))),((Tlu[7]("VYfDteYsbbeDXWbfsYfR",(0xa4),3))),((Tlu[7]("WGsYWcsAWfesebeD",(0xdb),4))),((Tlu[7]("YfbcYszVtGbVbbbDVYsGeGWbezqWGVARAWWR",(0x75),1)) .. (Tlu[7]("YGYXbAtYzffecRfzsAsqDfWDWRqeRWARDXAY",(0x75),1)) .. (Tlu[7]("YtbtbXtstDfesbcttGsqezWbWVqWGzWfARAA",(0x75),1)) .. (Tlu[7]("YcYfbDzzscfqfqfGttsqesDtWbGYqtDfWqDc",(0x75),1)) .. (Tlu[7]("YYcDYetRVcsXVYbcsYsAAVeGAsGfXG",(0x75),1))),((Tlu[7]("fc",(0x41),5))),((Tlu[7]("WzsVVWsYeRWRezecez",(0xd2),4))),((Tlu[7]("WeqfqqAzRqReXqXVYGbV",(0x15),1))),((Tlu[7]("AAXbRGXqARRVXR",(0xb2),5))),((Tlu[7]("DsRfRXXsYtXzXfbXzs",(0x7d),2))),((Tlu[7]("YbzccVcXsGcbcVfqctcs",(0x5c),5))),((Tlu[7]("WeGtqWGcGDzsXD",(0x47),3))),((Tlu[7]("bbbzbWYbbctfcztWtb",(0x1b),6))),((Tlu[7]("qGWRebeYGbGGGWGDqeqD",(0x7),5))),((Tlu[7]("cGsDVDcbczDfbc",(0xbe),3))),((Tlu[7]("eeecAeGfqeGAAqAsRG",(0xbe),2))),((Tlu[7]("YqzVtbfGfefssYcVfe",(0x5a),5))),((Tlu[7]("YzbsXDbXYcYbtAYtzc",(0x61),4))),((Tlu[7]("AVDVeDXRbzqczWtWczftcDsY",(0x35),2))),((Tlu[7]("ebVAceWsWWVYGtADst",(0x9d),2))),((Tlu[7]("bVVAczbbffVRtcVscf",(0x87),5))),((Tlu[7]("VcsXttWDVRcG",(0xc9),2))),((Tlu[7]("sfcDfGVqVtVsszsA",(0xb9),4))),((Tlu[7]("YsRXXAbDbfbeYcYR",(0x5b),4))),((Tlu[7]("sbcbfXcRczcVcXcs",(0xe2),5))),((Tlu[7]("fsVsVWeeWfqYqWGb",(0xd3),1))),((Tlu[7]("WYAzRzDeezGzXXWffsYccGVY",(0x8c),1))),((Tlu[7]("VfAseDstAWqtWtRfDqWXDqDe",(0x46),4))),((Tlu[7]("VcAYDbeXDsXcWeXbAV",(0x3e),5)) .. (Tlu[7]("VVDDXDebXGDWWqAfDR",(0x3e),5))),((Tlu[7]("VssfWcWAWWeDGRWG",(0xb5),6))),((Tlu[7]("GfqtAzAGAVDqRAAW",(0x77),6))),((Tlu[7]("RAXcbWXqYGYVte",(0x6f),2))),((Tlu[7]("zGtttczRtecDVVfzfzsA",(0x2a),2))),((Tlu[7]("zbtfYbtscDfttb",(0xa),6))),((Tlu[7]("YVbAYWzWYAzAzqtY",(0x78),4))),((Tlu[7]("efGGWfqfqfqRDcARAs",(0x83),6))),((Tlu[7]("zXtqtVfecXVf",(0xeb),6))),((Tlu[7]("szczfefbcbcccYcY",(0xe1),5))),((Tlu[7]("XWbebVzbXD",(0x40),6))),((Tlu[7]("RbXDqVtzRR",(0x75),3))),((Tlu[7]("WfXszc",(0xff),3))),((Tlu[7]("VeVGVDsYsVeRGXGG",(0xf9),2))),((Tlu[7]("fAcYqzbscGcAbXftAs",(0x7d),3))),((Tlu[7]("VDssVceeGtWtqsGDDs",(0xcf),1))),((Tlu[7]("YXXWbRbsYc",(0x61),4))),((Tlu[7]("bRXVXXXeXVbstzYz",(0x52),4))),((Tlu[7]("fbzetXtWcf",(0x92),4))),((Tlu[7]("tctDctzefcVeVGVWsfVY",(0xde),6))),((Tlu[7]("RbDXXzRWYq",(0x97),2))),((Tlu[7]("AcXYYsbGtetD",(0x62),1))),((Tlu[7]("GDefeRGb",(0xf1),4))),((Tlu[7]("WtAqDAAfXeRf",(0x27),1)) .. (Tlu[7]("GzDGRtAqXWXR",(0x27),1)) .. (Tlu[7]("eqDXAtDb",(0x27),1))),((Tlu[7]("tAcAYVffztzAWWct",(0xd9),6))),((Tlu[7]("DYDXRRXVXzbsYWXc",(0x4b),6))),((Tlu[7]("fXszsGsXWtWReVeqAt",(0xed),2))),((Tlu[7]("cffsceVW",(0x9a),4)) .. (Tlu[7]("cqftceVf",(0x9a),4)) .. (Tlu[7]("tftAcbcY",(0x9a),4)) .. (Tlu[7]("tftAcbte",(0x9a),4))),((Tlu[7]("cGYVbVecAWRc",(0x4f),1))),((Tlu[7]("bYYWtq",(0xcc),5))),((Tlu[7]("bfzXsezeztefVqVAGAseVsAe",(0x15),6))),((Tlu[7]("DVbqqzYRReAszDYtDetecXRDzzVcbf",(0xd),2))),((Tlu[7]("qqDVbqGVtXWRYzVeRftAcVsW",(0xd9),3))),((Tlu[7]("eYqqbfqfGXzYAsRqteYfXqfc",(0x89),6))),((Tlu[7]("bGszfWzDYVtecWYcbWezAGRV",(0x3),1))),((Tlu[7]("VGqVDAsWDXDAWsXfRqesDDbt",(0x4e),4))),((Tlu[7]("sfeXReeeetbfDtRWYqDWXctq",(0xa5),6))),((Tlu[7]("cDtebYsXzcYWssbs",(0xac),5)) .. (Tlu[7]("bbcsbWtVqbsYzGbz",(0xac),5)) .. (Tlu[7]("cztezbsAtAzXsqYs",(0xac),5)) .. (Tlu[7]("tqccYYYbqY",(0xac),5))),((Tlu[7]("AtRGYWYftGzbtV",(0x5f),1))),((Tlu[7]("qqAzDYRsRARWDXbtYtXe",(0x50),6))),((Tlu[7]("AbGsqGqz",(0x11),4)) .. (Tlu[7]("AAGAGXGX",(0x11),4)) .. (Tlu[7]("GYAsqGqz",(0x11),4)) .. (Tlu[7]("eXqYqAqX",(0x11),4))),((Tlu[7]("WWVcqRfqzcRttqAsebcAtsRzVR",(0xa5),3))),((Tlu[7]("WqWDWD",(0xb0),6))),((Tlu[7]("DARzYqbe",(0x5e),1))),((Tlu[7]("DzqbXRAqWVzftYWXVe",(0xa3),3))),((Tlu[7]("DtRWAtXqXDDDbDYzXt",(0x45),6))),((Tlu[7]("ezGtGXGVGD",(0x14),5))),((Tlu[7]("esDzfYeDeqfccVVtGDAW",(0x53),3))),((Tlu[7]("cGcVfWVfVqcWfsVA",(0xe0),6))),((Tlu[7]("tDcAfeVfsbfWfsVA",(0xe0),6))),((Tlu[7]("XYXebDbWbstq",(0x75),2)) .. (Tlu[7]("RAXWXXztYWYG",(0x75),2)) .. (Tlu[7]("XGbtYqtt",(0x75),2))),((Tlu[7]("WAezeXWq",(0xb4),6))),((Tlu[7]("XWbVYfYDYezRtXYq",(0x24),6))),((Tlu[7]("eqeDeD",(0xa0),6))),((Tlu[7]("ctAbtfqGARfDDYVV",(0xdd),3))),((Tlu[7]("WeYXffAGRDcc",(0x35),3))),((Tlu[7]("efWYeXeReeWXWfWWGA",(0x83),5))),((Tlu[7]("GAeefseqAfVq",(0xa5),2))),((Tlu[7]("zsfzseXeRsVfqDAGqYRYVRRD",(0x4c),3))),((Tlu[7]("WqqRXWeqAsYtAeAWzRRbYVce",(0x94),6))),((Tlu[7]("qzRGYqDXRYtq",(0xa5),6)) .. (Tlu[7]("DzAcYDRcDYts",(0xa5),6)) .. (Tlu[7]("AtYfAcXWzDsG",(0xa5),6)) .. (Tlu[7]("qDYsqDAszRDV",(0xa5),6)) .. (Tlu[7]("fsAzAXzRXY",(0xa5),6))),((Tlu[7]("VADfDzsDGAAb",(0x51),4))),((Tlu[7]("GfXtbAqcbz",(0x86),4)) .. (Tlu[7]("bzGsbWYVqe",(0x86),4)) .. (Tlu[7]("RXDqscsYfW",(0x86),4)) .. (Tlu[7]("tqteVq",(0x86),4))),((Tlu[7]("eVXADzezRARqWcDRXqWcAVRV",(0x3f),5))),((Tlu[7]("ResbWDAYWcVRRbWcGsXeAfGqYf",(0xca),6)) .. (Tlu[7]("RGsfezAYVXGcDXWXqeXsGfDGYf",(0xca),6))),((Tlu[7]("feWVGXVsAAARsfAtAcWVqcqR",(0x39),4))),((Tlu[7]("fVczfA",(0xf6),5))),((Tlu[7]("VAstWsWteXGsGVGG",(0x91),6))),((Tlu[7]("VWVbVbsY",(0xa6),4))),((Tlu[7]("ADtYzs",(0x67),1))),((Tlu[7]("GtAeGfcXWsqW",(0xc9),3))),((Tlu[7]("cReAqqfXAzAWVGDfqfsRGGDX",(0x31),4))),((Tlu[7]("VqsYsRVG",(0xd5),6))),((Tlu[7]("eeqYDGAqXtXXRGYz",(0x21),1)) .. (Tlu[7]("WtGqDWDRADXYXYbz",(0x21),1))),((Tlu[7]("bWYfYDztYY",(0x3a),6))),((Tlu[7]("tGzzzqzD",(0x7e),4))),((Tlu[7]("fYzAYtsVteDeWtDWDDGcWqWs",(0x3a),1))),((Tlu[7]("VfstWt",(0x2f),2))),((Tlu[7]("cGtztqtD",(0x8e),4))),((Tlu[7]("YsfVcAfesVscWG",(0xab),1))),((Tlu[7]("qXAWAeAtARRzXqRsRsYY",(0x95),2))),((Tlu[7]("zGtYtWfbfAfDVDstVc",(0xea),6))),((Tlu[7]("XcfetqXXVGcG",(0xd5),4))),((Tlu[7]("WtDYAqDWGDGD",(0x8d),1))),((Tlu[7]("tqbVffYtGXzA",(0x8d),3))),((Tlu[7]("XzzefqXAzYscYGfXWRtWczGe",(0x33),6))),((Tlu[7]("eefDzeczYYXt",(0x52),3))),((Tlu[7]("XDYGbqzG",(0x51),3))),((Tlu[7]("scDcVYDfqcWY",(0xf0),3))),((Tlu[7]("GAecqtqG",(0x8c),5)) .. (Tlu[7]("WGWRqsqX",(0x8c),5)) .. (Tlu[7]("qVWRqYGX",(0x8c),5)) .. (Tlu[7]("qcWbGAGX",(0x8c),5))),((Tlu[7]("AWDfDDRtDYXWXcbWYYXX",(0x4d),6))),((Tlu[7]("YWqAbXttzs",(0x9d),3))),((Tlu[7]("eRqVRDeWGcbfqtRGYX",(0xbc),6))),((Tlu[7]("RXDDDbXVXczDbtzDzYzG",(0x38),1))),((Tlu[7]("qsqeqqAXAb",(0xf),1))),((Tlu[7]("zGbXzDtszbfVVAVqsW",(0x79),1))),((Tlu[7]("GsqsqsAXAXqzARDbDb",(0x6d),6))),((Tlu[7]("qcGXRcAbDcAsRVRzbf",(0xa3),2))),((Tlu[7]("XAVDDGXGWG",(0x11),3))),((Tlu[7]("VAcqVsVqesWq",(0xc3),1))),((Tlu[7]("RsRAAqXXbAYRbXtz",(0x40),1))),((Tlu[7]("RtXsXfXWbztftVtY",(0x72),2))),((Tlu[7]("DzRzXeXbRbRcRYRY",(0xb1),5))),((Tlu[7]("DYRsYDzY",(0x5a),3))),((Tlu[7]("esAbXDVVzzqR",(0xc5),3)) .. (Tlu[7]("zVDbYDefttGA",(0xc5),3)) .. (Tlu[7]("GAesVttX",(0xc5),3))),((Tlu[7]("RzRGXRXeXWzA",(0x84),2)) .. (Tlu[7]("DDReXbYcbebq",(0x84),2)) .. (Tlu[7]("RqXcbAzc",(0x84),2))),((Tlu[7]("ARRGtDRbXzfW",(0x85),6))),((Tlu[7]("ztRYAXGDXe",(0xd2),3))),((Tlu[7]("XGDGAYAWAWAAAeXe",(0x25),5))),((Tlu[7]("YzsYWsWbARRWtDsXfDRGseDR",(0x7f),3))),((Tlu[7]("RWAADeXbRsbGYW",(0x38),1))),((Tlu[7]("qWGReqqVqDqbqc",(0x6),4))),((Tlu[7]("qWezeVeYGzWReReDGeWDqzqAGt",(0xff),5))),((Tlu[7]("GbqbGzDqRzAcRGXXtYYXtVtVtt",(0xc),1))),((Tlu[7]("cbYeqzYeRYtett",(0xa8),3)) .. (Tlu[7]("YzeWGYsGRYfqYb",(0xa8),3)) .. (Tlu[7]("eYReAYAqWYRWAY",(0xa8),3)) .. (Tlu[7]("cWWbAeAtXesb",(0xa8),3))),((Tlu[7]("qzeceDqfADAbqDAeXt",(0xbf),2)) .. (Tlu[7]("GGGbeqGDAVGqAGRbAq",(0xbf),2)) .. (Tlu[7]("eceAGDqYqXqsAeDY",(0xbf),2))),((Tlu[7]("GAeGWYeVeteAeW",(0x7f),5))),((Tlu[7]("qXqbGGAXqeRsRRRVDRXqbRYzXW",(0x45),6))),((Tlu[7]("VAcRcRfDsVVG",(0xae),4)) .. (Tlu[7]("cbctVDftscVG",(0xae),4)) .. (Tlu[7]("teVbftcDfRWz",(0xae),4)) .. (Tlu[7]("cqcecDcXVYsX",(0xae),4)) .. (Tlu[7]("cecccW",(0xae),4))),((Tlu[7]("YfAWYGXDeAbYYttftf",(0xae),3)) .. (Tlu[7]("ecbesGsDRADbRtWVqs",(0xae),3)) .. (Tlu[7]("AWbGsDfXYYqztfDs",(0xae),3))),((Tlu[7]("AfAGAbDzAqDWDXRVRbRf",(0x20),4))),((Tlu[7]("VYszszqftfDsAf",(0x1f),3))),((Tlu[7]("bfXqbzXVbbbzcV",(0x57),4))),((Tlu[7]("zcVAszWbsWWtsD",(0xd0),6))),((Tlu[7]("YRfRcq",(0xa6),1))),((Tlu[7]("qzqsefXcDRGD",(0x66),2))),((Tlu[7]("sbWbWXWXWqezeDGYqs",(0xde),2))),((Tlu[7]("YfVcbYDcYftYGcAcsYqVGfVY",(0xc0),3))),((Tlu[7]("eXGcWzRYAqeGDRXeGDRAYzAc",(0x4f),2))),((Tlu[7]("YAsscXYcfzVqbDVbfY",(0x81),5))),((Tlu[7]("AWztbWDcYGcfRffbzRXctAVcbtcXcR",(0xa9),4))),((Tlu[7]("cVYezteqXYRVqbAX",(0x4f),1)) .. (Tlu[7]("zfsRzRXGWVRfDqGD",(0x4f),1)) .. (Tlu[7]("zfYtVAXtAbWGXzAe",(0x4f),1)) .. (Tlu[7]("ccbDzseGAXRf",(0x4f),1))),((Tlu[7]("eeAYVttWfXVzYeXRtfzeqAbc",(0x65),3))),((Tlu[7]("AzRXYYGbqDbRDtsDXXbcfXqADfqYVDYVbzbG",(0xbb),3)) .. (Tlu[7]("qzsRYYebzDXRstfXAXqcRAGAVcDYWDbVWbYG",(0xbb),3))),((Tlu[7]("DceeesRDssVzbzsXVqfWbAzA",(0xc0),1))),((Tlu[7]("AszVzRDstb",(0xa9),4)) .. (Tlu[7]("XbARXXbXDG",(0xa9),4)) .. (Tlu[7]("YXzqARzztz",(0xa9),4)) .. (Tlu[7]("AsYVXDDVbf",(0xa9),4)) .. (Tlu[7]("YRAAzRze",(0xa9),4))),((Tlu[7]("efGbGcqtftftbYcztRYecssGzD",(0xe6),2))),((Tlu[7]("qDADYcAGAezXRYYscG",(0x93),6)) .. (Tlu[7]("GcqGYcDVDctbRYYsce",(0x93),6)) .. (Tlu[7]("DeqVYtqqDGtbbWXzcG",(0x93),6)) .. (Tlu[7]("GtqtYfqeRVzXXXYtcW",(0x93),6))),((Tlu[7]("zzstVftzsDeqcbWfGccXWGWf",(0x5),4))),((Tlu[7]("AcRzbtYzVsWGXfWcVRVRfDYWReXR",(0x7f),3)) .. (Tlu[7]("efcsXfqRbAVAbftAbADGWqceXXYW",(0x7f),3))),((Tlu[7]("fczVzAcXtGzG",(0x25),5))),((Tlu[7]("qbtfqDsDbteYGqcAqf",(0x4),3))),((Tlu[7]("bVfsceYVVYsXzzWDVDtVVzes",(0xe9),4))),((Tlu[7]("cXeDqAVbAtAe",(0x32),4)) .. (Tlu[7]("cXGYqAVbAfeW",(0x32),4)) .. (Tlu[7]("fzsRGDfAAsGs",(0x32),4)) .. (Tlu[7]("fzsRqt",(0x32),4))),((Tlu[7]("AbGcYtRsRbzG",(0xb2),6))),((Tlu[7]("eGADDDGADDRe",(0x7e),4))),((Tlu[7]("fbcWzYWVWGteeqsccX",(0xc5),2))),((Tlu[7]("WtWDcXAVzDYAqffbWDYsGzsG",(0xcb),3))),((Tlu[7]("fftYbzWsRzRRAW",(0xa6),5)) .. (Tlu[7]("ebcWzAzzczzDbX",(0xa6),5)) .. (Tlu[7]("fezDztcbtXbXsW",(0xa6),5)) .. (Tlu[7]("YbzGcDtDzbcete",(0xa6),5)) .. (Tlu[7]("tccWzztR",(0xa6),5))),((Tlu[7]("XcADGqYGbfAzzAXsDWtRccRD",(0x26),2))),((Tlu[7]("YGVtGtAGeRWztGsADfeeGRRc",(0x95),3))),((Tlu[7]("eXAzXfDVWVXXRWzRXeYbVYbt",(0xa2),3))),((Tlu[7]("GqRbYRRADttGbtXYff",(0x88),6)) .. (Tlu[7]("qARtYXXqRYtGYAzbfV",(0x88),6))),((Tlu[7]("zVttbYsfbAzG",(0x2f),1))),((Tlu[7]("VqstVGsfecWfsX",(0xca),6))),((Tlu[7]("fAsRsGsffRVGsGsYcDeYGReWWX",(0xf1),5))),((Tlu[7]("tDWbqbfRVGAqbXcRfbfb",(0xed),6))),((Tlu[7]("bffccbfAYtYAssYeXbWRXGXVGYWs",(0x12),1)) .. (Tlu[7]("VXtAsGtYceYAYDVzAAAqqYRDAD",(0x12),1))),((Tlu[7]("eWRDRcqzRReGDWecWqRRfGfc",(0x74),1))),((Tlu[7]("cbssGDcXsDqG",(0x24),4)) .. (Tlu[7]("cbsRWDcXWfGc",(0x24),4)) .. (Tlu[7]("cYWsssftWcqc",(0x24),4)) .. (Tlu[7]("tXeeqYfzWRGs",(0x24),4))),((Tlu[7]("ztVfcbzctVYX",(0x19),5))),((Tlu[7]("YRffcqbeVYcsbYsWcRtqsGfbtDfY",(0x82),5)) .. (Tlu[7]("VsYbcWcebGVVsVbVVefbttfbfq",(0x82),5))),((Tlu[7]("RYfeVGbcfAVtftzGzX",(0xea),1))),((Tlu[7]("YAAsztzqDqzYzqXYftzRbt",(0xd),2)) .. (Tlu[7]("YzbXDftsYzRscsfVXqfR",(0xd),2))),((Tlu[7]("fVfRfGssVWsAVe",(0xde),6))),((Tlu[7]("scVAVzGAesesGRGzDDDc",(0xcc),1))),((Tlu[7]("te",(0xd5),5))),((Tlu[7]("DfRfRRYs",(0x55),1)) .. (Tlu[7]("XtXXRGYz",(0x55),1)) .. (Tlu[7]("AXXXRAbz",(0x55),1)) .. (Tlu[7]("ADXYXYbz",(0x55),1))),((Tlu[7]("WqDDDAAsAfRebeYG",(0x29),1))),((Tlu[7]("bYzWAtcGtfcAcVbA",(0x77),3))),((Tlu[7]("tRbRYYtbYWfGfAff",(0x76),1))),((Tlu[7]("RVXVXeYWzbbzzctD",(0x4e),1))),((Tlu[7]("RbXfRqzDbfceqXXb",(0x2b),3))),((Tlu[7]("ttecGzcfecWb",(0x17),4))),((Tlu[7]("WXWAGbeWesqY",(0xe2),2))),((Tlu[7]("qsRYYXRGXbtGYzbzffXAbRst",(0x6c),6))),((Tlu[7]("eVWbGWAsVGGXRbeAXsRDeYbeXV",(0x57),3)) .. (Tlu[7]("YXYYYAtzXqYeeAszqGWfqDAszA",(0x57),3))),((Tlu[7]("XAAcYDtYbsYqtbAqqetseqcs",(0xc6),3))),((Tlu[7]("WDzXfVRtVbRfGsecbb",(0x91),3)) .. (Tlu[7]("WDeDfVbtAzAfzfVVzb",(0x91),3)) .. (Tlu[7]("WXVXbAXADGfeVA",(0x91),3))),((Tlu[7]("GeeqXcqqGWbRqXXszWRARRcW",(0x98),6))),((Tlu[7]("DVWAWqDDWDGWAeqeGGAGqW",(0xdf),5)) .. (Tlu[7]("GYDXWcqWDfGYWfAAWWef",(0xdf),5))),((Tlu[7]("XbeeeYRGesqDRXWtWXYqVzseYYcqcW",(0x72),5))),((Tlu[7]("AARWbGYe",(0x3c),5)) .. (Tlu[7]("RqXefRez",(0x3c),5)) .. (Tlu[7]("bcbReWRt",(0x3c),5)) .. (Tlu[7]("bGVcAcDD",(0x3c),5)) .. (Tlu[7]("GcGefqfz",(0x3c),5))),((Tlu[7]("bcstzeGGtfcfDARGfYXtcXAD",(0xbc),3))),((Tlu[7]("ReeAsYss",(0xc),3)) .. (Tlu[7]("GYDeVbbf",(0xc),3)) .. (Tlu[7]("WfGfbAsG",(0xc),3)) .. (Tlu[7]("bVXYsefW",(0xc),3)) .. (Tlu[7]("XbsXsD",(0xc),3))),((Tlu[7]("tWcGVbzzcRVefebcbtfDYDtR",(0x16),5))),((Tlu[7]("cbfffGVsfGVXVXWtsX",(0xd),2))),((Tlu[7]("YffbfsbYceszbWstVctbVesX",(0x5),5))),((Tlu[7]("cDqteffXqXGVVAeeGzsGqWDq",(0x31),4))),((Tlu[7]("AbRDXVARbAzXDAcGtbRXYXtW",(0xa3),4))),((Tlu[7]("zzbXzXsGbb",(0x2e),1)) .. (Tlu[7]("czfbYfzVsW",(0x2e),1)) .. (Tlu[7]("VqzVcDzYbt",(0x2e),1)) .. (Tlu[7]("zYYGtz",(0x2e),1))),((Tlu[7]("sVbYbeGWVcffWAeqeYRtfDbD",(0x8c),3)) .. (Tlu[7]("cfzzYeDqAVffVXDqeYVztAzD",(0x8c),3))),((Tlu[7]("fVVqcVsGsVetWceWWf",(0xc2),6))),((Tlu[7]("AzDsqzRzRzRqbYXqXc",(0x56),6)))}
Tlu[9]=function(_Lz,_ugq,...)
local _Jk={}
local mQQ=0
local _yE={...}
local TC=1
while TC<=#_Lz do
local zy=_Lz[TC]
if zy==4 then TC=TC+1 mQQ=mQQ+1 _Jk[mQQ]=_ugq[_Lz[TC]]
elseif zy==14 then TC=TC+1 mQQ=mQQ+1 _Jk[mQQ]=_yE[_Lz[TC]]
elseif zy==13 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]+_Jk[mQQ+1]
elseif zy==11 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]-_Jk[mQQ+1]
elseif zy==8 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]*_Jk[mQQ+1]
elseif zy==16 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]/_Jk[mQQ+1]
elseif zy==18 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]%_Jk[mQQ+1]
elseif zy==17 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]//_Jk[mQQ+1]
elseif zy==7 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]^_Jk[mQQ+1]
elseif zy==5 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ].._Jk[mQQ+1]
elseif zy==19 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]==_Jk[mQQ+1]
elseif zy==9 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]~=_Jk[mQQ+1]
elseif zy==12 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]<_Jk[mQQ+1]
elseif zy==3 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]<=_Jk[mQQ+1]
elseif zy==2 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]>_Jk[mQQ+1]
elseif zy==1 then mQQ=mQQ-1 _Jk[mQQ]=_Jk[mQQ]>=_Jk[mQQ+1]
elseif zy==15 then _Jk[mQQ]=-_Jk[mQQ]
elseif zy==10 then _Jk[mQQ]=not _Jk[mQQ]
elseif zy==6 then _Jk[mQQ]=#_Jk[mQQ]
end
TC=TC+1
end
return _Jk[mQQ]
end
do
local ok3,b=pcall(function() return Tlu[1]("A",1)==65 and Tlu[2](66)=="B" and Tlu[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7ee2) end
end
Tlu[10]={"e0163fc306a5d61f7d38d5e4c912","8b657d63283ac0a62db89d0","27fa3a1600f265cf","154fbc44c898ed7272db0ca63","47ad4175b6521cf05a71819223"}
if Tlu[6](Tlu[10][1])~=3538244177 or Tlu[6](Tlu[10][2])~=7888136 or Tlu[6](Tlu[10][3])~=3281871037 or Tlu[6](Tlu[10][4])~=1272404465 or Tlu[6](Tlu[10][5])~=3644155763 then error(0x9ca7) end
Tlu[11]=loadstring or load
local _g5he=(Tlu[11])(game:HttpGet((Tlu[8][1])))()
local n1ve=_g5he:CreateWindow({
Title=(Tlu[8][2]),
Icon=(Tlu[8][3]),
Author=(Tlu[8][4]),
Folder=(Tlu[8][5]),
Background=(Tlu[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x18ec-0x16a8),(0x282-0xb6)),
Transparency=(0.0+0x1-0x1),
Theme=(Tlu[8][7]),
SideBarWidth=(0x960-0x898),
ScrollBarEnabled=((0x0==0x0)),
})
if(((515*2966+3)%50)>=0x32)then end
local tYfHA=n1ve.UIElements.Main
if tYfHA then
local EkrS1=Instance.new((Tlu[8][8]))
EkrS1.Name=(Tlu[8][9])
EkrS1.Thickness=(1.5+0x0)
EkrS1.Color=Color3.fromRGB((0x367-0x32b),((150+0x2e0)-0x2e0),(0x7f8-0x6f9))
EkrS1.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xb1b7) end
local Vp6=Instance.new((Tlu[8][10]))
Vp6.Name=(Tlu[8][11])
Vp6.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x340-0x340),Color3.fromRGB((0x2bc-0x1f4),(0xe*0x2+0xcf),(0x12*0xe+0x3))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x3bd-0x345),(0x41f-0x361),((255+0x137)-0x137))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x1f8-0x1d0),(0xe5-0x63),(0x11b-0x1c))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x5*0x4+0x0),(0x15*0x3+0x7),(0x3*0x2+0xc2))),
ColorSequenceKeypoint.new((0xff-0xfe),Color3.fromRGB(((8+0x10b)-0x10b),(0x12*0x1+0x2),(0x3b7-0x37b)))
})
if(((136*1761+1)%24)==0x10)then local m9Q6=0 m9Q6=m9Q6+1 end
Vp6.Enabled=((not(0x1==0x0)))
Vp6.Offset=Vector2.new((0x17-0x17),(0x0-0x0))
if(((2733*3889+2)%22)==0x11)then local NxGG=0 NxGG=NxGG+1 end
EkrS1.Parent=tYfHA
if(((933*1113+1)%69)==0x35)then local nDxM=0 nDxM=nDxM+1 end
Vp6.Parent=EkrS1
task.spawn(function()
local RMQAp=(0x140-0x118)
while tYfHA and tYfHA.Parent do
task.wait((0.01*1.0))
Vp6.Rotation=(Vp6.Rotation+RMQAp*(0.1+0x1-0x1))%(0x3570-0x3408)
end
end)
end
n1ve:EditOpenButton({
Title=(Tlu[8][12]),
Icon="",
CornerRadius=UDim.new((0x217-0x217),(0xc0-0xb0)),
StrokeThickness=(0x18d-0x18b),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x119-0x119),Color3.fromRGB((0x56*0x2+0x1c),(0x10*0xe+0xb),(0x12*0xe+0x3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x3d7-0x37d),(0x18*0x7+0x2),(0x449-0x34a))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x10*0x1+0xe),(0x3de-0x370),((255+0x25d)-0x25d))),
ColorSequenceKeypoint.new(((1+0x25c)-0x25c),Color3.fromRGB((0x8c-0x82),(0x8*0x3+0x6),((80+0x2eb)-0x2eb)))
}),
Draggable=(((2-1)==0x1)),
})
n1ve:Tag({
Title=(Tlu[8][13]),
Color=Color3.fromHex((Tlu[8][14]))
})
n1ve:Tag({
Title=(Tlu[8][15]),
Color=Color3.fromHex((Tlu[8][16]))
})
n1ve:Tag({
Title=(Tlu[8][17])..os.date((Tlu[8][18])),
Color=Color3.fromHex((Tlu[8][19]))
})
if Tlu[6](Tlu[10][2])~=7888136 then error(0x276d) end
local _NvWGu=n1ve:Tab({
Title=(Tlu[8][20]),
Icon=(Tlu[8][21]),
})
local _xNmu=_NvWGu:Section({Title=(Tlu[8][22]),Opened=(((2-1)==0x1))})
_xNmu:Paragraph({
Title=(Tlu[8][23]),
Desc=(Tlu[8][24]),
Image=(Tlu[8][25]),
ImageSize=(0x1a2-0x17a),
})
local _xNmu=_NvWGu:Section({Title=(Tlu[8][26]),Opened=(((0x1-0x1)==0x2))})
_xNmu:Paragraph({
Title=(Tlu[8][27]),
Desc=(Tlu[8][28]),
Image=(Tlu[8][29]),
ImageSize=(0xa0-0x78),
})
if(((295*1024+5)%86)==0x1b)then local _R4Z=0 _R4Z=_R4Z+1 end
local _xNmu=_NvWGu:Section({Title=(Tlu[8][30]),Opened=((not(0x0==0x0)))})
_xNmu:Paragraph({
Title=(Tlu[8][31]),
Desc=(Tlu[8][32]),
Image=(Tlu[8][33]),
ImageSize=(0x50-0x28),
})
local _xNmu=_NvWGu:Section({Title=(Tlu[8][34]),Opened=((not(0x0==0x0)))})
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xc910) end
_xNmu:Paragraph({
Title=(Tlu[8][35]),
Desc=(Tlu[8][36]),
Image=(Tlu[8][37]),
ImageSize=(0x190-0x168),
})
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x7ee5) end
local _xNmu=_NvWGu:Section({Title=(Tlu[8][38]),Opened=((2<1))})
_xNmu:Paragraph({
Title=(Tlu[8][39]),
Desc=(Tlu[8][40]),
Image=(Tlu[8][41]),
ImageSize=((40+0x2bd)-0x2bd),
})
if(((2654*3993+6)%53)==0x17)then end
local _xNmu=_NvWGu:Section({Title=(Tlu[8][42]),Opened=(((0x1-0x1)==0x2))})
_xNmu:Paragraph({
Title=(Tlu[8][43]),
Desc=(Tlu[8][44]),
Image=(Tlu[8][45]),
ImageSize=(0x7*0x5+0x5),
})
local _xNmu=_NvWGu:Section({Title=(Tlu[8][46]),Opened=((2<1))})
_xNmu:Paragraph({
Title=(Tlu[8][47]),
Desc=(Tlu[8][48]),
Image=(Tlu[8][49]),
ImageSize=(0x9*0x2+0x16),
})
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xe4d0) end
local _YOd=n1ve:Tab({
Title=(Tlu[8][50]),
Icon=(Tlu[8][51]),
})
local CDQ4=_YOd:Section({Title=(Tlu[8][52]),Opened=((not(0x1==0x0)))})
CDQ4:Paragraph({
Title=(Tlu[8][53]),
Desc=(Tlu[8][54]),
Image=(Tlu[8][55]),
ImageSize=(0xb*0x2+0x12),
})
CDQ4:Paragraph({
Title=(Tlu[8][56]),
Desc=os.date((Tlu[8][57])),
Image=(Tlu[8][58]),
ImageSize=(0x14*0x1+0xa),
})
CDQ4:Button({
Title=(Tlu[8][59]),
Desc=(Tlu[8][60]),
Callback=function()
setclipboard((Tlu[8][61]))
_g5he:Notify({
Title=(Tlu[8][62]),
Content=(Tlu[8][63]),
Icon=(Tlu[8][64]),
Duration=((3+0x2a0)-0x2a0),
})
end,
})
CDQ4:Button({
Title=(Tlu[8][65]),
Desc=(Tlu[8][66]),
Callback=function()
setclipboard((Tlu[8][67]))
_g5he:Notify({
Title=(Tlu[8][68]),
Content=(Tlu[8][69]),
Icon=(Tlu[8][70]),
Duration=(0x13c-0x139),
})
end,
})
local m1QL=n1ve:Tab({
Title=(Tlu[8][71]),
Icon=(Tlu[8][72]),
})
local _XhYtC,a24,bV0,plx7c,TWuu,b7R,S9T89,_b4bk7
do
local p170=12097
while p170~=31222 do
if p170==12097 then
_XhYtC=game:GetService((Tlu[8][73]))
p170=25229
elseif p170==25229 then
a24=game:GetService((Tlu[8][74]))
p170=30305
elseif p170==30305 then
bV0=_XhYtC.LocalPlayer
p170=10641
elseif p170==10641 then
plx7c=(0x36-0x34)
p170=28493
elseif p170==28493 then
TWuu=nil
p170=20491
elseif p170==20491 then
b7R=nil
p170=20766
elseif p170==20766 then
S9T89=nil
p170=26060
elseif p170==26060 then
_b4bk7=(0x0-0x0)
p170=31222
else
p170=31222
end
end
end
if(((2259*1130+6)%95)==0x26)then end
m1QL:Toggle({
Title=(Tlu[8][75]),
Desc="",
Value=((0x0==0x1)),
Callback=function(lTVV)
if lTVV then
local _MZ9z=bV0.Character
if not _MZ9z then return end
local l5KW=_MZ9z:FindFirstChild((Tlu[8][76]))
local _wbE=_MZ9z:FindFirstChild((Tlu[8][77]))
if not l5KW or not _wbE then return end
_wbE.AutoRotate=(((0x1-0x1)==0x2))
b7R=_wbE
S9T89=l5KW
_b4bk7=(0x2bf-0x2bf)
if TWuu then
TWuu:Disconnect()
TWuu=nil
end
TWuu=a24.Heartbeat:Connect(function(_jTh6)
if not S9T89 or not S9T89.Parent then
TWuu:Disconnect()
TWuu=nil
return
end
_b4bk7=(Tlu[9])({14,1,14,2,14,3,8,13},{},_b4bk7,plx7c,_jTh6)
S9T89.CFrame=CFrame.new(S9T89.Position)*CFrame.Angles((0x0-0x0),_b4bk7,(0x26-0x26))
end)
else
if TWuu then
TWuu:Disconnect()
TWuu=nil
end
if b7R then
b7R.AutoRotate=((not(0x1==0x0)))
b7R=nil
end
S9T89=nil
end
end
})
m1QL:Slider({
Title=(Tlu[8][78]),
Desc="",
Value={
Min=(0x3a-0x3a),
Max=(0x20*0x2+0x24),
Default=(0x262-0x260),
Step=(0.1*1.0),
},
Callback=function(_A1F4P)
plx7c=_A1F4P
end
})
local VX7zC,afN,_t2K0
do
local CnR8w=13255
while CnR8w~=28341 do
if CnR8w==13255 then
VX7zC={}
CnR8w=28017
elseif CnR8w==28017 then
afN=nil
CnR8w=31362
elseif CnR8w==31362 then
_t2K0=(((1+1)==0x1))
CnR8w=28341
else
CnR8w=28341
end
end
end
if(((2530*2364+3)%33)==0x4)then end
m1QL:Toggle({
Title=(Tlu[8][79]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(TdPu)
if TdPu then
if _t2K0 then return end
_t2K0=((not(0x1==0x0)))
for _d8Wj,T0okc in ipairs(workspace:GetDescendants())do
if T0okc:IsA((Tlu[8][80]))and not VX7zC[T0okc]then
VX7zC[T0okc]=T0okc.HoldDuration
T0okc.HoldDuration=(0x6d-0x6d)
end
end
afN=workspace.DescendantAdded:Connect(function(Vcw)
if _t2K0 and Vcw:IsA((Tlu[8][81]))and not VX7zC[Vcw]then
VX7zC[Vcw]=Vcw.HoldDuration
Vcw.HoldDuration=(0x2cd-0x2cd)
end
end)
else
if not _t2K0 then return end
_t2K0=(((0x1-0x1)==0x2))
for OO4U,H0EC in pairs(VX7zC)do
if OO4U and OO4U.Parent then
OO4U.HoldDuration=H0EC
end
end
for pzZRy in pairs(VX7zC)do
VX7zC[pzZRy]=nil
end
if afN then
afN:Disconnect()
afN=nil
end
end
end
})
m1QL:Button({
Title=(Tlu[8][82]),
Desc="",
Icon=(Tlu[8][83]),
Callback=function()
local GyP=game.Players.LocalPlayer.PlayerGui:FindFirstChild((Tlu[8][84]))
if GyP then GyP:Destroy()end
local AQr4=Instance.new((Tlu[8][85]))
local naoQT=((1+0x28b)-0x28b)
local PeRTi=((2<1))
local _n8RYA=(((0x1-0x1)==0x2))
local zzp=Instance.new((Tlu[8][86]))
local ttj2=Instance.new((Tlu[8][87]))
local _eZhN=Instance.new((Tlu[8][88]))
local _BPN6x=Instance.new((Tlu[8][89]))
local Nm7C=Instance.new((Tlu[8][90]))
local JFqU=Instance.new((Tlu[8][91]))
local IUdu=Instance.new((Tlu[8][92]))
local n3SN=Instance.new((Tlu[8][93]))
local _zICN=Instance.new((Tlu[8][94]))
local _MpG=Instance.new((Tlu[8][95]))
local mhYJX=Instance.new((Tlu[8][96]))
AQr4.Name=(Tlu[8][97])
AQr4.Parent=game.Players.LocalPlayer:WaitForChild((Tlu[8][98]))
AQr4.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
AQr4.ResetOnSpawn=((not(0x0==0x0)))
zzp.Parent=AQr4
zzp.BackgroundColor3=Color3.fromRGB((0x1e9-0x146),(0xbf4-0xaf5),(0x6*0x16+0x5))
zzp.BorderColor3=Color3.fromRGB((0x22*0x2+0x23),((221+0x12e)-0x12e),(0x10c-0x37))
zzp.Position=UDim2.new((0.100320168*1.0),(0x1b2-0x1b2),(0.379746825+0x1-0x1),(0x106-0x106))
zzp.Size=UDim2.new((0x0-0x0),(0x1e*0x6+0xa),(0x1ec-0x1ec),(0x8af-0x876))
ttj2.Name=(Tlu[8][99])
ttj2.Parent=zzp
ttj2.BackgroundColor3=Color3.fromRGB((0x11*0x2+0x2d),(0x65*0x2+0x35),((152+0x31d)-0x31d))
ttj2.Size=UDim2.new((0xb-0xb),(0x84-0x58),(0x25e-0x25e),(0x9*0x3+0x1))
ttj2.Font=Enum.Font.SourceSans
ttj2.Text=(Tlu[8][100])
ttj2.TextColor3=Color3.fromRGB((0xa3-0xa3),(0x0-0x0),(0x0-0x0))
ttj2.TextSize=(14.0+0x1-0x1)
_eZhN.Name=(Tlu[8][101])
_eZhN.Parent=zzp
_eZhN.BackgroundColor3=Color3.fromRGB((0x1ae0-0x1a09),((255+0x30e)-0x30e),(0xfc-0x83))
_eZhN.Position=UDim2.new(((0+0x7)-0x7),((0+0xcc)-0xcc),(0.491228074*1.0),(0x0-0x0))
_eZhN.Size=UDim2.new((0x335-0x335),(0xa*0x4+0x4),(0xa7-0xa7),(0x1f8-0x1dc))
_eZhN.Font=Enum.Font.SourceSans
_eZhN.Text=(Tlu[8][102])
_eZhN.TextColor3=Color3.fromRGB(((0+0x17)-0x17),(0x1f6-0x1f6),(0x33-0x33))
_eZhN.TextSize=(14.0+0x1-0x1)
_BPN6x.Name=(Tlu[8][103])
_BPN6x.Parent=zzp
_BPN6x.BackgroundColor3=Color3.fromRGB((0x10b-0xc),(0xb*0x16+0x7),((74+0xda)-0xda))
_BPN6x.Position=UDim2.new((0.702823281+0x0),(0x0-0x0),(0.491228074+0x0),(0x0-0x0))
_BPN6x.Size=UDim2.new((0x2d5-0x2d5),((56+0x249)-0x249),(0x0-0x0),(0x3*0x2+0x16))
_BPN6x.Font=Enum.Font.SourceSans
_BPN6x.Text=(Tlu[8][104])
_BPN6x.TextColor3=Color3.fromRGB(((0+0x2e5)-0x2e5),(0x11f-0x11f),((0+0x1f4)-0x1f4))
_BPN6x.TextSize=(14.0*1.0)
Nm7C.Parent=zzp
Nm7C.BackgroundColor3=Color3.fromRGB((0x20*0x7+0x12),(0x1c*0x2+0x4),(0x7d*0x2+0x5))
Nm7C.Position=UDim2.new((0.469327301+0x0),(0x374-0x374),((0+0x24c)-0x24c),(0x2fb-0x2fb))
Nm7C.Size=UDim2.new(((0+0x10c)-0x10c),(0x2b*0x2+0xe),(0x0-0x0),(0x6*0x4+0x4))
Nm7C.Font=Enum.Font.SourceSans
Nm7C.Text=(Tlu[8][105])
Nm7C.TextColor3=Color3.fromRGB((0x0-0x0),((0+0x366)-0x366),(0x0-0x0))
Nm7C.TextScaled=(((2-1)==0x1))
Nm7C.TextSize=(14.0+0x0)
Nm7C.TextWrapped=((0x0==0x0))
JFqU.Name=(Tlu[8][106])
JFqU.Parent=zzp
JFqU.BackgroundColor3=Color3.fromRGB((0x39*0x2+0x13),(0x2ab-0x21a),(0xc*0x15+0x3))
JFqU.Position=UDim2.new((0.231578946+0x0),(0x1dc-0x1dc),((0+0x25)-0x25),(0x220-0x220))
JFqU.Size=UDim2.new((0x0-0x0),(0x16*0x2+0x1),((0+0xa)-0xa),(0x70-0x54))
JFqU.Font=Enum.Font.SourceSans
JFqU.Text=(Tlu[8][107])
JFqU.TextColor3=Color3.fromRGB((0x178-0x178),(0x2fb-0x2fb),(0x2c1-0x2c1))
JFqU.TextScaled=((1<2))
JFqU.TextSize=(14.0*1.0)
JFqU.TextWrapped=(((2-1)==0x1))
IUdu.Name=(Tlu[8][108])
IUdu.Parent=zzp
IUdu.BackgroundColor3=Color3.fromRGB(((255+0x2b8)-0x2b8),(0x5*0x11+0x0),(0x37e-0x37e))
IUdu.Position=UDim2.new((0.468421042+0x0),(0x0-0x0),(0.491228074*1.0),(0x211-0x211))
IUdu.Size=UDim2.new(((0+0x380)-0x380),(0x1d*0x1+0xf),(0x76-0x76),(0x7*0x2+0xe))
IUdu.Font=Enum.Font.SourceSans
IUdu.Text=(Tlu[8][109])
IUdu.TextColor3=Color3.fromRGB((0xf8-0xf8),(0x35e-0x35e),(0x14-0x14))
IUdu.TextScaled=((not(0x1==0x0)))
IUdu.TextSize=(14.0+0x0)
IUdu.TextWrapped=((not(0x1==0x0)))
n3SN.Name=(Tlu[8][110])
n3SN.Parent=zzp
n3SN.BackgroundColor3=Color3.fromRGB((0xa8-0x2d),(0xff0-0xef1),(0x16a-0x73))
n3SN.Position=UDim2.new((0.231578946+0x0),((0+0x333)-0x333),(0.491228074+0x1-0x1),(0x0-0x0))
n3SN.Size=UDim2.new((0x2b3-0x2b3),(0x7*0x2+0x1f),(0x2a1-0x2a1),(0x349-0x32c))
n3SN.Font=Enum.Font.SourceSans
n3SN.Text=(Tlu[8][111])
n3SN.TextColor3=Color3.fromRGB((0x0-0x0),((0+0x27b)-0x27b),((0+0x37)-0x37))
n3SN.TextScaled=((0x0==0x0))
n3SN.TextSize=(14.0+0x0)
n3SN.TextWrapped=((1<2))
_zICN.Name=(Tlu[8][112])
_zICN.Parent=zzp
_zICN.BackgroundColor3=Color3.fromRGB((0x1a*0x2+0xad),(0x9*0x2+0x7),(0x133-0x133))
_zICN.Font=Enum.Font.SourceSans
_zICN.Size=UDim2.new((0x1c8-0x1c8),(0x28*0x1+0x5),(0x249-0x249),(0x3*0x9+0x1))
_zICN.Text=(Tlu[8][113])
_zICN.TextSize=(0xe*0x2+0x2)
_zICN.Position=UDim2.new(((0+0xfc)-0xfc),(0x1b4-0x1b4),-(0x1b6-0x1b5),(0x2f4-0x2d9))
_MpG.Name=(Tlu[8][114])
_MpG.Parent=zzp
_MpG.BackgroundColor3=Color3.fromRGB((0x5b*0x2+0xa),(0x18*0x6+0x6),(0x6b*0x2+0x10))
_MpG.Font=Enum.Font.SourceSans
_MpG.Size=UDim2.new((0x3f-0x3f),((45+0xe)-0xe),(0x0-0x0),(0x7*0x2+0xe))
_MpG.Text=(Tlu[8][115])
_MpG.TextSize=(0x3*0x2+0x22)
_MpG.Position=UDim2.new((0x146-0x146),(0xb*0x2+0x16),-(0x1c-0x1b),(0xb*0x2+0x5))
mhYJX.Name=(Tlu[8][116])
mhYJX.Parent=zzp
mhYJX.BackgroundColor3=Color3.fromRGB((0x38e-0x2ce),((150+0x234)-0x234),((230+0xc2)-0xc2))
mhYJX.Font=Enum.Font.SourceSans
mhYJX.Size=UDim2.new((0x32c-0x32c),(0xe*0x3+0x3),(0x22c-0x22c),(0x3d4-0x3b8))
mhYJX.Text=(Tlu[8][117])
mhYJX.TextSize=(0x2a8-0x280)
mhYJX.Position=UDim2.new((0x178-0x178),(0x1e9-0x1bd),-(0x1c7-0x1c6),(0x6e-0x35))
mhYJX.Visible=((0x0==0x1))
naoQT=(0x106-0x105)
local CjrLm=game:GetService((Tlu[8][118])).LocalPlayer
local _vDn=game.Players.LocalPlayer.Character
local _oRhX=_vDn and _vDn:FindFirstChildWhichIsA((Tlu[8][119]))
PeRTi=((not(0x0==0x0)))
game:GetService((Tlu[8][120])):SetCore((Tlu[8][121]),{
Title=(Tlu[8][122]),
Text=(Tlu[8][123]),
Icon=(Tlu[8][124]),
Duration=((5+0x256)-0x256)
})
zzp.Active=((not(0x1==0x0)))
zzp.Draggable=(((0x1+0x0)==0x1))
_BPN6x.MouseButton1Down:connect(function()
if PeRTi==((0x0==0x0))then
PeRTi=((2<1))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((0x1+0x0)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x0)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1+0x0)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1+0x0)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((1<2)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((0x1+0x0)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((1<2)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((0x1+0x0)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x0)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((2-1)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((not(0x1==0x0))))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x0)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((1<2)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x1==0x0))))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1+0x0)==0x1)))
CjrLm.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
PeRTi=((1<2))
for JTO=(0x145-0x144),naoQT do
spawn(function()
local jJzRP=game:GetService((Tlu[8][125])).Heartbeat
_n8RYA=(((0x1+0x0)==0x1))
local _ZeEg=game.Players.LocalPlayer.Character
local xpqIc=_ZeEg and _ZeEg:FindFirstChildWhichIsA((Tlu[8][126]))
while _n8RYA and jJzRP:Wait()and _ZeEg and xpqIc and xpqIc.Parent do
if xpqIc.MoveDirection.Magnitude>(0xaa-0xaa)then
_ZeEg:TranslateBy(xpqIc.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=(((2-1)==0x1))
local TqcX1=game.Players.LocalPlayer.Character
local gMpt=TqcX1:FindFirstChildOfClass((Tlu[8][127]))or TqcX1:FindFirstChildOfClass((Tlu[8][128]))
for vfv,oKo8 in next,gMpt:GetPlayingAnimationTracks()do
oKo8:AdjustSpeed((0x0-0x0))
end
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,(((0x1-0x1)==0x2)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((1+1)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((not(0x0==0x0))))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1-0x1)==0x2)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((1+1)==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x1)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((0x1-0x1)==0x2)))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x0==0x0))))
CjrLm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((1+1)==0x1)))
CjrLm.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService((Tlu[8][129])).LocalPlayer.Character:FindFirstChildOfClass((Tlu[8][130])).RigType==Enum.HumanoidRigType.R6 then
local FKd=game.Players.LocalPlayer
local ZZsla=FKd.Character.Torso
local dgC=(((0x1+0x0)==0x1))
local YCC=(((0x1+0x0)==0x1))
local yTB={f=(0x160-0x160),b=(0xe1-0xe1),l=(0x1d0-0x1d0),r=(0x0-0x0)}
local gRK={f=(0x103-0x103),b=(0x376-0x376),l=((0+0x14e)-0x14e),r=((0+0x48)-0x48)}
local ejEaE=(0x153-0x121)
local kGUf=(0x22d-0x22d)
local Njg=Instance.new((Tlu[8][131]),ZZsla)
Njg.P=(90000.0+0x0)
Njg.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0+0x1-0x1))
Njg.cframe=ZZsla.CFrame
local _LSRrh=Instance.new((Tlu[8][132]),ZZsla)
_LSRrh.velocity=Vector3.new((0x4a-0x4a),(0.1*1.0),(0x22c-0x22c))
_LSRrh.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0*1.0))
if PeRTi==((not(0x1==0x0)))then
FKd.Character.Humanoid.PlatformStand=((not(0x1==0x0)))
end
while PeRTi==(((2-1)==0x1))or game:GetService((Tlu[8][133])).LocalPlayer.Character.Humanoid.Health==(0x293-0x293)do
game:GetService((Tlu[8][134])).RenderStepped:Wait()
if yTB.l+yTB.r~=(0x1b5-0x1b5)or yTB.f+yTB.b~=(0xaa-0xaa)then
kGUf=(Tlu[9])({14,1,4,1,13,14,1,14,2,16,13},{(0.5+0x1-0x1)},kGUf,ejEaE)
if kGUf>ejEaE then
kGUf=ejEaE
end
elseif not(yTB.l+yTB.r~=(0x101-0x101)or yTB.f+yTB.b~=(0x210-0x210))and kGUf~=(0x146-0x146)then
kGUf=(Tlu[9])({14,1,4,1,11},{(0x28-0x27)},kGUf)
if kGUf<((0+0x2de)-0x2de)then
kGUf=(0x0-0x0)
end
end
if(yTB.l+yTB.r)~=(0x0-0x0)or(yTB.f+yTB.b)~=(0x96-0x96)then
_LSRrh.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(yTB.f+yTB.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(yTB.l+yTB.r,(yTB.f+yTB.b)*(0.2*1.0),(0x335-0x335)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*kGUf
gRK={f=yTB.f,b=yTB.b,l=yTB.l,r=yTB.r}
elseif(yTB.l+yTB.r)==(0x9a-0x9a)and(yTB.f+yTB.b)==(0x19a-0x19a)and kGUf~=(0x3f-0x3f)then
_LSRrh.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(gRK.f+gRK.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(gRK.l+gRK.r,(gRK.f+gRK.b)*(0.2+0x0),(0x1a8-0x1a8)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*kGUf
else
_LSRrh.velocity=Vector3.new((0x112-0x112),(0x0-0x0),(0xe-0xe))
end
Njg.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((yTB.f+yTB.b)*(0x3e8-0x3b6)*kGUf/ejEaE),((0+0x88)-0x88),(0x1f7-0x1f7))
end
yTB={f=(0x273-0x273),b=(0x1e9-0x1e9),l=(0x85-0x85),r=(0x208-0x208)}
gRK={f=(0x0-0x0),b=(0x4f-0x4f),l=((0+0x29f)-0x29f),r=(0x1fc-0x1fc)}
kGUf=((0+0x16c)-0x16c)
Njg:Destroy()
_LSRrh:Destroy()
FKd.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
_n8RYA=((not(0x0==0x0)))
else
local _v97=game.Players.LocalPlayer
local JvrqE=_v97.Character.UpperTorso
local GKxd=((1<2))
local xxpP=((1<2))
local xBZtN={f=(0x11b-0x11b),b=(0x2e6-0x2e6),l=((0+0x145)-0x145),r=(0x2ac-0x2ac)}
local _dmtn={f=((0+0x361)-0x361),b=((0+0x2b4)-0x2b4),l=(0x99-0x99),r=((0+0xb8)-0xb8)}
local QtUY=((50+0x230)-0x230)
local N5Z=((0+0x257)-0x257)
local _OcJ=Instance.new((Tlu[8][135]),JvrqE)
_OcJ.P=(90000.0*1.0)
_OcJ.maxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x0),(9000000000.0*1.0))
_OcJ.cframe=JvrqE.CFrame
local sTs=Instance.new((Tlu[8][136]),JvrqE)
sTs.velocity=Vector3.new((0x17-0x17),(0.1+0x0),((0+0x12a)-0x12a))
sTs.maxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x0),(9000000000.0+0x0))
if PeRTi==((1<2))then
_v97.Character.Humanoid.PlatformStand=((not(0x1==0x0)))
end
while PeRTi==((1<2))or game:GetService((Tlu[8][137])).LocalPlayer.Character.Humanoid.Health==((0+0x1ae)-0x1ae)do
wait()
if xBZtN.l+xBZtN.r~=(0x266-0x266)or xBZtN.f+xBZtN.b~=(0x0-0x0)then
N5Z=(Tlu[9])({14,1,4,1,13,14,1,14,2,16,13},{(0.5*1.0)},N5Z,QtUY)
if N5Z>QtUY then
N5Z=QtUY
end
elseif not(xBZtN.l+xBZtN.r~=(0x159-0x159)or xBZtN.f+xBZtN.b~=(0x260-0x260))and N5Z~=((0+0x2a0)-0x2a0)then
N5Z=(Tlu[9])({14,1,4,1,11},{(0x19f-0x19e)},N5Z)
if N5Z<(0x78-0x78)then
N5Z=((0+0x1a2)-0x1a2)
end
end
if(xBZtN.l+xBZtN.r)~=(0x169-0x169)or(xBZtN.f+xBZtN.b)~=(0x67-0x67)then
sTs.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(xBZtN.f+xBZtN.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(xBZtN.l+xBZtN.r,(xBZtN.f+xBZtN.b)*(0.2+0x0),(0x5b-0x5b)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*N5Z
_dmtn={f=xBZtN.f,b=xBZtN.b,l=xBZtN.l,r=xBZtN.r}
elseif(xBZtN.l+xBZtN.r)==(0x12b-0x12b)and(xBZtN.f+xBZtN.b)==((0+0x3a)-0x3a)and N5Z~=(0x15-0x15)then
sTs.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_dmtn.f+_dmtn.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_dmtn.l+_dmtn.r,(_dmtn.f+_dmtn.b)*(0.2+0x1-0x1),(0xe2-0xe2)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*N5Z
else
sTs.velocity=Vector3.new((0x114-0x114),(0x0-0x0),(0x26e-0x26e))
end
_OcJ.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((xBZtN.f+xBZtN.b)*(0x7d0-0x79e)*N5Z/QtUY),((0+0x117)-0x117),((0+0x21b)-0x21b))
end
xBZtN={f=((0+0x100)-0x100),b=(0x50-0x50),l=(0x1ab-0x1ab),r=(0x0-0x0)}
_dmtn={f=(0x215-0x215),b=(0x1fb-0x1fb),l=(0x37b-0x37b),r=((0+0x1e6)-0x1e6)}
N5Z=(0x307-0x307)
_OcJ:Destroy()
sTs:Destroy()
_v97.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((1+1)==0x1))
_n8RYA=((not(0x0==0x0)))
end
end)
local zcO4
ttj2.MouseButton1Down:connect(function()
zcO4=ttj2.MouseEnter:connect(function()
while zcO4 do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x3e-0x3e),((1+0xf9)-0xf9),(0x1b-0x1b))
end
end)
end)
ttj2.MouseLeave:connect(function()
if zcO4 then
zcO4:Disconnect()
zcO4=nil
end
end)
local i0e6
_eZhN.MouseButton1Down:connect(function()
i0e6=_eZhN.MouseEnter:connect(function()
while i0e6 do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x284-0x284),-(0x149-0x148),((0+0x1e)-0x1e))
end
end)
end)
_eZhN.MouseLeave:connect(function()
if i0e6 then
i0e6:Disconnect()
i0e6=nil
end
end)
game:GetService((Tlu[8][138])).LocalPlayer.CharacterAdded:Connect(function(_PtS)
wait((0.7+0x0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
end)
JFqU.MouseButton1Down:connect(function()
naoQT=(Tlu[9])({14,1,4,1,13},{(0x4c-0x4b)},naoQT)
IUdu.Text=naoQT
if PeRTi==((1<2))then
_n8RYA=((0x0==0x1))
for pF8mY=(0x1bd-0x1bc),naoQT do
spawn(function()
local neio=game:GetService((Tlu[8][139])).Heartbeat
_n8RYA=((not(0x1==0x0)))
local _f2N=game.Players.LocalPlayer.Character
local _AJVgd=_f2N and _f2N:FindFirstChildWhichIsA((Tlu[8][140]))
while _n8RYA and neio:Wait()and _f2N and _AJVgd and _AJVgd.Parent do
if _AJVgd.MoveDirection.Magnitude>((0+0x228)-0x228)then
_f2N:TranslateBy(_AJVgd.MoveDirection)
end
end
end)
end
end
end)
n3SN.MouseButton1Down:connect(function()
if naoQT==(0xe4-0xe3)then
IUdu.Text=(Tlu[8][141])
wait((0x342-0x341))
IUdu.Text=naoQT
else
naoQT=(Tlu[9])({14,1,4,1,11},{(0x80-0x7f)},naoQT)
IUdu.Text=naoQT
if PeRTi==(((0x1+0x0)==0x1))then
_n8RYA=(((0x1-0x1)==0x2))
for _p2yK=(0x132-0x131),naoQT do
spawn(function()
local Mk3h=game:GetService((Tlu[8][142])).Heartbeat
_n8RYA=((not(0x1==0x0)))
local _F0C=game.Players.LocalPlayer.Character
local _b4c=_F0C and _F0C:FindFirstChildWhichIsA((Tlu[8][143]))
while _n8RYA and Mk3h:Wait()and _F0C and _b4c and _b4c.Parent do
if _b4c.MoveDirection.Magnitude>((0+0x25b)-0x25b)then
_F0C:TranslateBy(_b4c.MoveDirection)
end
end
end)
end
end
end
end)
_zICN.MouseButton1Click:Connect(function()
AQr4:Destroy()
end)
_MpG.MouseButton1Click:Connect(function()
ttj2.Visible=(((1+1)==0x1))
_eZhN.Visible=((not(0x0==0x0)))
_BPN6x.Visible=(((0x1-0x1)==0x2))
JFqU.Visible=((not(0x0==0x0)))
IUdu.Visible=((0x0==0x1))
n3SN.Visible=((2<1))
_MpG.Visible=(((0x1-0x1)==0x2))
mhYJX.Visible=(((0x1+0x0)==0x1))
AQr4.Frame.BackgroundTransparency=(0x283-0x282)
_zICN.Position=UDim2.new((0x161-0x161),(0x312-0x312),-(0x271-0x270),(0xf9-0xc0))
end)
mhYJX.MouseButton1Click:Connect(function()
ttj2.Visible=((1<2))
_eZhN.Visible=(((0x1+0x0)==0x1))
_BPN6x.Visible=(((2-1)==0x1))
JFqU.Visible=(((2-1)==0x1))
IUdu.Visible=(((2-1)==0x1))
n3SN.Visible=((0x0==0x0))
_MpG.Visible=((0x0==0x0))
mhYJX.Visible=(((0x1-0x1)==0x2))
AQr4.Frame.BackgroundTransparency=(0xad-0xad)
_zICN.Position=UDim2.new((0x4a-0x4a),(0x5c-0x5c),-(0x13c-0x13b),(0x131-0x116))
end)
end
})
local Qn2H0,nPz,yHB,RmAJ
do
local cM9=20324
while cM9~=21036 do
if cM9==20324 then
Qn2H0=(((1+1)==0x1))
cM9=31800
elseif cM9==31800 then
nPz=((16+0x79)-0x79)
cM9=28561
elseif cM9==28561 then
yHB=nil
cM9=10402
elseif cM9==10402 then
RmAJ=nil
cM9=21036
else
cM9=21036
end
end
end
m1QL:Toggle({
Title=(Tlu[8][144]),
Desc="",
Value=((2<1)),
Callback=function(_Jr1lq)
Qn2H0=_Jr1lq
if _Jr1lq then
local rq3U=game.Players.LocalPlayer.Character
local _JQNRu=rq3U and rq3U:FindFirstChild((Tlu[8][145]))
if _JQNRu then
if RmAJ==nil then
RmAJ=_JQNRu.WalkSpeed
end
_JQNRu.WalkSpeed=nPz
end
yHB=game:GetService((Tlu[8][146])).Heartbeat:Connect(function()
local sKGo=game.Players.LocalPlayer.Character
local wM1TY=sKGo and sKGo:FindFirstChild((Tlu[8][147]))
if wM1TY and wM1TY.WalkSpeed~=nPz then
wM1TY.WalkSpeed=nPz
end
end)
print((Tlu[8][148]),nPz)
else
if yHB then
yHB:Disconnect()
yHB=nil
end
local gASkM=game.Players.LocalPlayer.Character
local JXsn=gASkM and gASkM:FindFirstChild((Tlu[8][149]))
if JXsn then
if RmAJ then
JXsn.WalkSpeed=RmAJ
RmAJ=nil
end
end
print((Tlu[8][150]))
end
end
})
if(((3084*3720+3)%50)==0x26)then end
m1QL:Slider({
Title=(Tlu[8][151]),
Desc="",
Step=(0xad-0xac),
Value={
Default=((16+0x22e)-0x22e),
Min=(0x3*0x2+0xa),
Max=(0x3ea-0x1f6)
},
Callback=function(_pta)
print((Tlu[8][152]),_pta)
nPz=_pta
if Qn2H0 then
local _x6K=game.Players.LocalPlayer.Character
local lV4ME=_x6K and _x6K:FindFirstChild((Tlu[8][153]))
if lV4ME then
lV4ME.WalkSpeed=_pta
end
end
end
})
m1QL:Toggle({
Title=(Tlu[8][154]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_bR9)
local DFQ=game:GetService((Tlu[8][155])).LocalPlayer
local _VM3n7=game:GetService((Tlu[8][156]))
local tHz=DFQ.Character
if _bR9 then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if tHz then
for t1zdY,Q8Y in ipairs(tHz:GetDescendants())do
if Q8Y:IsA((Tlu[8][157]))then
Q8Y.CanCollide=((not(0x0==0x0)))
end
end
end
_G.NoclipConnection=_VM3n7.Stepped:Connect(function()
local _atR=DFQ.Character
if _atR then
for md4g,xv9vq in ipairs(_atR:GetDescendants())do
if xv9vq:IsA((Tlu[8][158]))then
xv9vq.CanCollide=((0x0==0x1))
end
end
end
end)
_G.CharacterAddedConnection=DFQ.CharacterAdded:Connect(function(BJl)
task.wait((0.5+0x0))
if _bR9 then
for iqOa6,_RxCwE in ipairs(BJl:GetDescendants())do
if _RxCwE:IsA((Tlu[8][159]))then
_RxCwE.CanCollide=((not(0x0==0x0)))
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
if tHz then
for _J63,lsHmi in ipairs(tHz:GetDescendants())do
if lsHmi:IsA((Tlu[8][160]))then
lsHmi.CanCollide=((0x0==0x0))
end
end
end
end
end
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xd3da) end
m1QL:Toggle({
Title=(Tlu[8][161]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(XLg)
if XLg then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService((Tlu[8][162])).JumpRequest:Connect(function()
local _w6V=game:GetService((Tlu[8][163])).LocalPlayer
local bzr=_w6V.Character
if bzr then
local FmLAE=bzr:FindFirstChildOfClass((Tlu[8][164]))
if FmLAE then
FmLAE:ChangeState(Enum.HumanoidStateType.Jumping)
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
local _XhYtC,Rusa8,a24,MLw8C,bFxn7,_kdTz,_LMH
do
local QL0q=29088
while QL0q~=23014 do
if QL0q==29088 then
_XhYtC=game:GetService((Tlu[8][165]))
QL0q=12897
elseif QL0q==12897 then
Rusa8=_XhYtC.LocalPlayer
QL0q=29580
elseif QL0q==29580 then
a24=game:GetService((Tlu[8][166]))
QL0q=13839
elseif QL0q==13839 then
MLw8C=(0x302-0x2bc)
QL0q=32327
elseif QL0q==32327 then
bFxn7=(((1+1)==0x1))
QL0q=23338
elseif QL0q==23338 then
_kdTz=MLw8C
QL0q=26427
elseif QL0q==26427 then
_LMH=nil
QL0q=23014
else
QL0q=23014
end
end
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0x7ea9) end
local function _Z6y(bG56)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x8e80) end
local _X2Y9=workspace.CurrentCamera
if(((718*2932+5)%72)==0x11)then local rOE=0 rOE=rOE+1 end
if _X2Y9 then
_X2Y9.FieldOfView=bG56
end
end
local function Z8Z()
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xb00a) end
if bFxn7 then
_Z6y(_kdTz)
else
if(((2987*17+5)%11)>=0xb)then end
_Z6y(MLw8C)
end
end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xb974) end
m1QL:Toggle({
Title=(Tlu[8][167]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_IXX)
bFxn7=_IXX
if _IXX then
_Z6y(_kdTz)
if not _LMH then
_LMH=Rusa8.CharacterAdded:Connect(Z8Z)
end
else
_Z6y(MLw8C)
if _LMH then
_LMH:Disconnect()
_LMH=nil
end
end
end
})
if(((3248*3538+3)%27)==0x2)then local _rD8=0 _rD8=_rD8+1 end
m1QL:Slider({
Title=(Tlu[8][168]),
Desc="",
Step=(0xf6-0xf5),
Value={
Default=MLw8C,
Min=(0xd*0x5+0x5),
Max=(0x348-0x2d0)
},
Callback=function(Lofs6)
_kdTz=Lofs6
if bFxn7 then
_Z6y(Lofs6)
end
end
})
if(((3037*1795+1)%43)==0x6)then end
m1QL:Toggle({
Title=(Tlu[8][169]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_aUVNg)
if _aUVNg then
game.Lighting.Ambient=Color3.new((0x24-0x23),(0x1bf-0x1be),(0x49-0x48))
else
game.Lighting.Ambient=Color3.new((0.3+0x1-0x1),(0.3*1.0),(0.3+0x0))
end
end
})
if(((803*1407+6)%48)>=0x30)then end
m1QL:Button({
Title=(Tlu[8][170]),
Desc="",
Callback=function()
local y6K=game:GetService((Tlu[8][171]))
local MAQc=game:GetService((Tlu[8][172]))
local _uKIeM=y6K.LocalPlayer
local function _KdS()
local _nAO=_uKIeM.Character
if not _nAO or not _nAO.Parent then
_nAO=_uKIeM.CharacterAdded:Wait()
end
return _nAO
end
local N6iL=_KdS()
local uiEh=N6iL:WaitForChild((Tlu[8][173]))
local QSC=N6iL:WaitForChild((Tlu[8][174]))
local _zjQ=_uKIeM:WaitForChild((Tlu[8][175]))
for hoMk,duT in pairs(_zjQ:GetChildren())do
if duT.Name==(Tlu[8][176])then
duT:Destroy()
end
end
local wexS2=Instance.new((Tlu[8][177]))
wexS2.Name=(Tlu[8][178])
wexS2.Parent=_zjQ
local _FnMi=Instance.new((Tlu[8][179]))
_FnMi.Size=UDim2.new((0x103-0x103),(0x2b*0x2+0xe),(0x0-0x0),((50+0xdd)-0xdd))
_FnMi.Position=UDim2.new((0.5*1.0),-(0x578-0x546),(0.1+0x0),(0x373-0x373))
_FnMi.Text=(Tlu[8][180])
_FnMi.BackgroundColor3=Color3.fromRGB((0x24db-0x23dc),(0x121-0x121),(0x1ce-0x1ce))
_FnMi.Parent=wexS2
local KXqM=(((0x1-0x1)==0x2))
local KBP=nil
local Ci51={}
local function h1Pj()
Ci51={}
for GaH,_E7A1 in ipairs(N6iL:GetDescendants())do
if _E7A1:IsA((Tlu[8][181]))then
table.insert(Ci51,{_E7A1,_E7A1.Transparency})
_E7A1.Transparency=(0.5+0x0)
end
end
end
local function _jMq()
for NDv,_mEl in ipairs(Ci51)do
local Xp4=_mEl[(0xb-0xa)]
local _GtJF5=_mEl[(0x2*0x1+0x0)]
if Xp4 and Xp4.Parent then
Xp4.Transparency=_GtJF5
end
end
Ci51={}
end
local function rTM1q()
if KBP then return end
h1Pj()
KBP=MAQc.Heartbeat:Connect(function()
if not QSC or not QSC.Parent then
return
end
local _Amg3h=QSC.CFrame
local _m4Zs7=_Amg3h*CFrame.new(((0+0x2e9)-0x2e9),-(0x5431*0x2+0x264de),(0x246-0x246))
QSC.CFrame=_m4Zs7
uiEh.CameraOffset=_m4Zs7:ToObjectSpace(CFrame.new(_Amg3h.Position)).Position
MAQc.RenderStepped:Wait()
QSC.CFrame=_Amg3h
uiEh.CameraOffset=Vector3.new((0x30e-0x30e),(0x2eb-0x2eb),(0x35d-0x35d))
end)
end
local function S3qf4()
if KBP then
KBP:Disconnect()
KBP=nil
end
_jMq()
if QSC and QSC.Parent then
QSC.CFrame=QSC.CFrame
end
if uiEh then
uiEh.CameraOffset=Vector3.new((0x0-0x0),(0x0-0x0),(0x0-0x0))
end
end
local function _CmPrh()
KXqM=(Tlu[9])({14,1,10},{},KXqM)
if KXqM then
rTM1q()
_FnMi.Text=(Tlu[8][182])
_FnMi.BackgroundColor3=Color3.fromRGB(((0+0x2ed)-0x2ed),(0x27*0x6+0x15),(0x0-0x0))
else
S3qf4()
_FnMi.Text=(Tlu[8][183])
_FnMi.BackgroundColor3=Color3.fromRGB((0x16*0x2+0xd3),(0x57-0x57),(0x2e0-0x2e0))
end
end
_FnMi.MouseButton1Click:Connect(_CmPrh)
_uKIeM.CharacterAdded:Connect(function(eMi)
N6iL=eMi
uiEh=N6iL:WaitForChild((Tlu[8][184]))
QSC=N6iL:WaitForChild((Tlu[8][185]))
if KXqM then
S3qf4()
rTM1q()
end
end)
end
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x6d3d) end
m1QL:Button({
Title=(Tlu[8][186]),
Callback=function()
local _AP1D1=Instance.new((Tlu[8][187]))
local cYtL=Instance.new((Tlu[8][188]))
local _RSL=Instance.new((Tlu[8][189]))
local _moU=Instance.new((Tlu[8][190]))
local AioY=Instance.new((Tlu[8][191]))
local _A3DA=Instance.new((Tlu[8][192]))
local TahoT=Instance.new((Tlu[8][193]))
local _X2QY=Instance.new((Tlu[8][194]))
local _EmEF=Instance.new((Tlu[8][195]))
local vFWIS=Instance.new((Tlu[8][196]))
local GV3=Instance.new((Tlu[8][197]))
local jPR=Instance.new((Tlu[8][198]))
local qYzLW=Instance.new((Tlu[8][199]))
local _fhcaS=Instance.new((Tlu[8][200]))
local pbKhf=Instance.new((Tlu[8][201]))
local _nEZ=Instance.new((Tlu[8][202]))
_AP1D1.Name=(Tlu[8][203])
_AP1D1.Parent=game.CoreGui
_AP1D1.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
cYtL.Name=(Tlu[8][204])
cYtL.Parent=_AP1D1
cYtL.Active=((1<2))
cYtL.BackgroundColor3=Color3.fromRGB((0x4b-0x4b),(0x24f-0x1b9),(0x1721-0x1662))
cYtL.BorderSizePixel=(0x213-0x213)
cYtL.Draggable=((not(0x1==0x0)))
cYtL.Position=UDim2.new((0.482438415+0x1-0x1),(0x178-0x178),(0.454874992+0x0),(0x115-0x115))
cYtL.Size=UDim2.new((0x0-0x0),(0x1d*0x8+0x5),((0+0x295)-0x295),((27+0x276)-0x276))
_RSL.Name=(Tlu[8][205])
_RSL.Parent=cYtL
_RSL.BackgroundColor3=Color3.fromRGB((0x16*0x2+0x24),(0x24*0x2+0x8),(0x10*0x5+0x0))
_RSL.BorderSizePixel=(0x365-0x365)
_RSL.Draggable=(((0x1+0x0)==0x1))
_RSL.Position=UDim2.new(-(0.00200000009+0x0),(0x34d-0x34d),(0.989000022+0x1-0x1),(0x365-0x365))
_RSL.Size=UDim2.new((0x79-0x79),(0x15*0xb+0x6),(0x0-0x0),((139+0x2d9)-0x2d9))
_moU.Name=(Tlu[8][206])
_moU.Parent=_RSL
_moU.BackgroundColor3=Color3.fromRGB((0x169-0x169),(0x46*0x2+0xa),(0x201-0x142))
_moU.BorderSizePixel=(0x331-0x331)
_moU.Position=UDim2.new(-(0.000210968778+0x0),(0x290-0x290),-(0.00395679474+0x1-0x1),(0x25c-0x25c))
_moU.Size=UDim2.new((0x0-0x0),(0x2dd-0x1f0),(0x0-0x0),(0x37b-0x360))
_moU.Font=Enum.Font.SourceSans
_moU.Text=(Tlu[8][207])
_moU.TextColor3=Color3.fromRGB((0x24*0x7+0x3),(0x298-0x199),(0x72*0x2+0x1b))
_moU.TextScaled=((1<2))
_moU.TextSize=(14.0+0x0)
_moU.TextWrapped=(((0x1+0x0)==0x1))
AioY.Name=(Tlu[8][208])
AioY.Parent=_RSL
AioY.BackgroundColor3=Color3.fromRGB((0x4ec-0x4ad),(0x24*0x1+0x1b),(0xe*0x2+0x23))
AioY.BorderColor3=Color3.fromRGB(((0+0x23a)-0x23a),(0x1db-0x1db),(0x363-0x2a4))
AioY.BorderSizePixel=(0x1e7-0x1e7)
AioY.Position=UDim2.new((0.445025861*1.0),(0x0-0x0),(0.402877688+0x0),(0x25c-0x25c))
AioY.Size=UDim2.new((0x74-0x74),(0x11*0x2+0x4d),((0+0x75)-0x75),((33+0xdb)-0xdb))
AioY.Font=Enum.Font.SourceSans
AioY.PlaceholderColor3=Color3.fromRGB((0x3*0x55+0x0),(0xe*0x2+0xe3),(0x24db-0x23dc))
AioY.Text=(Tlu[8][209])
AioY.TextColor3=Color3.fromRGB((0x10*0xf+0xf),(0x276-0x177),(0x15*0xc+0x3))
AioY.TextScaled=(((2-1)==0x1))
AioY.TextSize=(14.0*1.0)
AioY.TextWrapped=(((2-1)==0x1))
_A3DA.Name=(Tlu[8][210])
_A3DA.Parent=_RSL
_A3DA.BackgroundColor3=Color3.fromRGB(((0+0x12)-0x12),(0x1b*0x5+0xf),(0x1a*0x7+0x9))
_A3DA.BorderSizePixel=(0x1aa-0x1aa)
_A3DA.Position=UDim2.new((0.0759493634*1.0),(0x355-0x355),(0.705797076*1.0),(0x0-0x0))
_A3DA.Size=UDim2.new(((0+0x37a)-0x37a),(0x255-0x18e),(0x334-0x334),(0xe*0x2+0x4))
_A3DA.Font=Enum.Font.SourceSans
_A3DA.Text=(Tlu[8][211])
_A3DA.TextColor3=Color3.fromRGB((0x3e*0x2+0x83),(0x6b*0x2+0x29),(0x1ce3-0x1be4))
_A3DA.TextScaled=(((2-1)==0x1))
_A3DA.TextSize=(14.0+0x1-0x1)
_A3DA.TextWrapped=((not(0x1==0x0)))
_A3DA.MouseButton1Click:Connect(function()
local _KZZsY=game.Players.LocalPlayer.Character.HumanoidRootPart
_A3DA.Visible=((2<1))
_EmEF.Text=(Tlu[8][212])
_EmEF.TextColor3=Color3.fromRGB((0x31-0x31),(0x19e6-0x18e7),(0x32c-0x32c))
vFWIS.Visible=(((0x1+0x0)==0x1))
_fhcaS.Visible=((1<2))
local _fE9=Instance.new((Tlu[8][213]),_KZZsY)
local B5WMU=Instance.new((Tlu[8][214]),_KZZsY)
_fE9.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService((Tlu[8][215])).RenderStepped:connect(function()
B5WMU.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
B5WMU.D=((5000+0x120)-0x120)
B5WMU.P=(0xc*0x208d+0x4)
B5WMU.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
TahoT.Name=(Tlu[8][216])
TahoT.Parent=_RSL
TahoT.BackgroundColor3=Color3.fromRGB(((80+0x16)-0x16),(0xcd-0x7d),(0x26*0x2+0x4))
TahoT.BorderSizePixel=((0+0x94)-0x94)
TahoT.Position=UDim2.new((0.0759493634+0x1-0x1),((0+0x34f)-0x34f),(0.402877688+0x1-0x1),(0x124-0x124))
TahoT.Size=UDim2.new((0x220-0x220),(0x273-0x21c),(0x1e1-0x1e1),(0x4*0x8+0x0))
TahoT.ZIndex=(0x4d-0x4d)
TahoT.Font=Enum.Font.SourceSans
TahoT.Text=(Tlu[8][217])
TahoT.TextColor3=Color3.fromRGB((0xb*0x17+0x2),(0x47*0x2+0x71),(0x7f8-0x6f9))
TahoT.TextScaled=(((2-1)==0x1))
TahoT.TextSize=(14.0+0x1-0x1)
TahoT.TextWrapped=((not(0x1==0x0)))
_X2QY.Name=(Tlu[8][218])
_X2QY.Parent=_RSL
_X2QY.BackgroundColor3=Color3.fromRGB((0x2bc-0x26c),(0xc30-0xbe0),(0xb90-0xb40))
_X2QY.BorderSizePixel=(0x81-0x81)
_X2QY.Position=UDim2.new((0.299983799*1.0),(0x0-0x0),(0.239817441*1.0),(0xa2-0xa2))
_X2QY.Size=UDim2.new((0xf3-0xf3),(0x2a8-0x253),(0x8b-0x8b),(0x1e-0xf))
_X2QY.Font=Enum.Font.SourceSans
_X2QY.Text=(Tlu[8][219])
_X2QY.TextColor3=Color3.fromRGB(((255+0x75)-0x75),((255+0x35c)-0x35c),(0x340-0x241))
_X2QY.TextScaled=(((2-1)==0x1))
_X2QY.TextSize=(14.0+0x0)
_X2QY.TextWrapped=((0x0==0x0))
_EmEF.Name=(Tlu[8][220])
_EmEF.Parent=_RSL
_EmEF.BackgroundColor3=Color3.fromRGB((0x16*0x3+0xe),(0xa50-0xa00),((80+0x1c0)-0x1c0))
_EmEF.BorderSizePixel=(0x271-0x271)
_EmEF.Position=UDim2.new((0.546535194+0x0),(0x0-0x0),(0.239817441*1.0),((0+0x1a8)-0x1a8))
_EmEF.Size=UDim2.new(((0+0x9e)-0x9e),(0x5*0x5+0x2),(0x46-0x46),(0x34a-0x33b))
_EmEF.Font=Enum.Font.SourceSans
_EmEF.Text=(Tlu[8][221])
_EmEF.TextColor3=Color3.fromRGB((0x15ea-0x14eb),(0x5b-0x5b),(0x156-0x156))
_EmEF.TextScaled=((1<2))
_EmEF.TextSize=(14.0*1.0)
_EmEF.TextWrapped=((not(0x1==0x0)))
vFWIS.Name=(Tlu[8][222])
vFWIS.Parent=_RSL
vFWIS.BackgroundColor3=Color3.fromRGB((0x61-0x61),((150+0x383)-0x383),(0x354-0x295))
vFWIS.BorderSizePixel=(0x0-0x0)
vFWIS.Position=UDim2.new((0.0759493634+0x0),(0x3b-0x3b),(0.705797076+0x1-0x1),(0x1c7-0x1c7))
vFWIS.Size=UDim2.new(((0+0x32c)-0x32c),(0x111a-0x1053),((0+0x268)-0x268),(0x340-0x320))
vFWIS.Visible=(((1+1)==0x1))
vFWIS.Font=Enum.Font.SourceSans
vFWIS.Text=(Tlu[8][223])
vFWIS.TextColor3=Color3.fromRGB((0x3c7-0x2c8),((255+0x332)-0x332),(0x175-0x76))
vFWIS.TextScaled=(((2-1)==0x1))
vFWIS.TextSize=(14.0+0x1-0x1)
vFWIS.TextWrapped=(((2-1)==0x1))
vFWIS.MouseButton1Click:Connect(function()
local YW8rM=game.Players.LocalPlayer.Character.HumanoidRootPart
_A3DA.Visible=(((2-1)==0x1))
_EmEF.Text=(Tlu[8][224])
_EmEF.TextColor3=Color3.fromRGB((0x22*0x7+0x11),(0x33e-0x33e),(0x0-0x0))
wait()
vFWIS.Visible=((0x0==0x1))
_fhcaS.Visible=(((0x1-0x1)==0x2))
YW8rM:FindFirstChildOfClass((Tlu[8][225])):Destroy()
YW8rM:FindFirstChildOfClass((Tlu[8][226])):Destroy()
end)
GV3.Name=(Tlu[8][227])
GV3.Parent=cYtL
GV3.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x14*0x7+0xa),((191+0x254)-0x254))
GV3.BorderSizePixel=(0x0-0x0)
GV3.Size=UDim2.new((0x1d0-0x1d0),(0x6*0x2+0x2d),(0x1a4-0x1a4),(0xd*0x2+0x1))
GV3.Font=Enum.Font.SourceSans
GV3.Text=(Tlu[8][228])
GV3.TextColor3=Color3.fromRGB((0x150-0x51),(0x1c*0x9+0x3),(0x53*0x2+0x59))
GV3.TextScaled=(((2-1)==0x1))
GV3.TextSize=(14.0+0x0)
GV3.TextWrapped=(((0x1+0x0)==0x1))
jPR.Name=(Tlu[8][229])
jPR.Parent=cYtL
jPR.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x36*0x2+0x2a),(0xbf0-0xb31))
jPR.BorderSizePixel=(0x2f8-0x2f8)
jPR.Position=UDim2.new((0.875*1.0),((0+0x352)-0x352),((0+0xf6)-0xf6),((0+0x238)-0x238))
jPR.Size=UDim2.new((0x0-0x0),(0x2d9-0x2be),(0x247-0x247),(0xa*0x2+0x7))
jPR.Font=Enum.Font.SourceSans
jPR.Text=(Tlu[8][230])
jPR.TextColor3=Color3.fromRGB((0x1bf-0xc0),((255+0xe3)-0xe3),(0x34*0x2+0x97))
jPR.TextScaled=(((0x1+0x0)==0x1))
jPR.TextSize=(14.0+0x1-0x1)
jPR.TextWrapped=((not(0x1==0x0)))
jPR.MouseButton1Click:Connect(function()
_AP1D1:Destroy()
end)
qYzLW.Name=(Tlu[8][231])
qYzLW.Parent=cYtL
qYzLW.BackgroundColor3=Color3.fromRGB((0x31-0x31),(0x1d2-0x13c),(0x23e-0x17f))
qYzLW.BorderSizePixel=(0x8e-0x8e)
qYzLW.Position=UDim2.new((0.75*1.0),(0x179-0x179),(0x0-0x0),(0x143-0x143))
qYzLW.Size=UDim2.new((0x13e-0x13e),(0x358-0x33d),(0x12c-0x12c),(0x75-0x5a))
qYzLW.Font=Enum.Font.SourceSans
qYzLW.Text=(Tlu[8][232])
qYzLW.TextColor3=Color3.fromRGB((0x2f1-0x1f2),(0x7f8-0x6f9),(0x1fe0-0x1ee1))
qYzLW.TextScaled=((1<2))
qYzLW.TextSize=(14.0+0x1-0x1)
qYzLW.TextWrapped=(((2-1)==0x1))
function Mini()
if qYzLW.Text==(Tlu[8][233])then
qYzLW.Text=(Tlu[8][234])
_RSL.Visible=((0x0==0x1))
elseif qYzLW.Text==(Tlu[8][235])then
qYzLW.Text=(Tlu[8][236])
_RSL.Visible=(((2-1)==0x1))
end
end
qYzLW.MouseButton1Click:Connect(Mini)
_fhcaS.Name=(Tlu[8][237])
_fhcaS.Parent=_AP1D1
_fhcaS.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x1ae-0x1ae))
_fhcaS.BorderSizePixel=((0+0x75)-0x75)
_fhcaS.Position=UDim2.new((0.117647067*1.0),(0x232-0x232),(0.550284624*1.0),(0x1b6-0x1b6))
_fhcaS.Size=UDim2.new((0.148000002*1.0),(0x0-0x0),(0.314999998*1.0),(0x27-0x27))
_fhcaS.Visible=(((1+1)==0x1))
_fhcaS.Active=((1<2))
_fhcaS.Draggable=(((0x1+0x0)==0x1))
pbKhf.Name=(Tlu[8][238])
pbKhf.Parent=_fhcaS
pbKhf.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x37*0x2+0x28),(0x5d*0x2+0x5))
pbKhf.BorderSizePixel=(0x1c2-0x1c2)
pbKhf.Position=UDim2.new((0.134719521+0x0),(0x149-0x149),(0.0152013302*1.0),(0x0-0x0))
pbKhf.Size=UDim2.new((0.708999991+0x1-0x1),(0xea-0xea),(0.499000013+0x1-0x1),((0+0x248)-0x248))
pbKhf.Font=Enum.Font.SourceSans
pbKhf.Text=(Tlu[8][239])
pbKhf.TextColor3=Color3.fromRGB(((255+0x8)-0x8),(0x4c*0x2+0x67),((255+0x30a)-0x30a))
pbKhf.TextScaled=(((0x1+0x0)==0x1))
pbKhf.TextSize=(14.0+0x0)
pbKhf.TextWrapped=(((0x1+0x0)==0x1))
pbKhf.TouchLongPress:Connect(function()
local MNfU=game.Players.LocalPlayer.Character.HumanoidRootPart
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1*1.0))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1*1.0))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
MNfU.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x237-0x237)
end)
pbKhf.MouseButton1Click:Connect(function()
local _NyX=game.Players.LocalPlayer.Character.HumanoidRootPart
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1*1.0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1*1.0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x0))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*AioY.Text
wait((0.1+0x1-0x1))
_NyX.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x17a-0x17a)
end)
_nEZ.Name=(Tlu[8][240])
_nEZ.Parent=_fhcaS
_nEZ.BackgroundColor3=Color3.fromRGB((0x21e-0x21e),(0xbe-0x28),((191+0x2d2)-0x2d2))
_nEZ.BorderSizePixel=(0xb0-0xb0)
_nEZ.Position=UDim2.new((0.134000003+0x0),(0xb7-0xb7),(0.479999989*1.0),(0x337-0x337))
_nEZ.Rotation=(180.0+0x1-0x1)
_nEZ.Size=UDim2.new((0.708999991+0x0),(0x0-0x0),(0.499000013+0x0),(0x1c8-0x1c8))
_nEZ.Font=Enum.Font.SourceSans
_nEZ.Text=(Tlu[8][241])
_nEZ.TextColor3=Color3.fromRGB((0x62*0x2+0x3b),(0x236-0x137),((255+0x2a5)-0x2a5))
_nEZ.TextScaled=(((2-1)==0x1))
_nEZ.TextSize=(14.0+0x1-0x1)
_nEZ.TextWrapped=((1<2))
_nEZ.TouchLongPress:Connect(function()
local Qf8T=game.Players.LocalPlayer.Character.HumanoidRootPart
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x1-0x1))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x1-0x1))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
Qf8T.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
_nEZ.MouseButton1Click:Connect(function()
local _ZtG9=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1+0x1-0x1))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x1-0x1))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1+0x0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-AioY.Text
wait((0.1*1.0))
_ZtG9.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x2fb)-0x2fb)
end)
end,
})
m1QL:Button({
Title=(Tlu[8][242]),
Desc=(Tlu[8][243]),
Callback=function()
local _qcYnf=Instance.new((Tlu[8][244]))
_qcYnf.Name=(Tlu[8][245])
_qcYnf.Parent=game.Players.LocalPlayer:WaitForChild((Tlu[8][246]))
local xLS=Instance.new((Tlu[8][247]))
xLS.Name=(Tlu[8][248])
xLS.Size=UDim2.new(((0+0x212)-0x212),(0x1676-0x157c),(0x1b8-0x1b8),(0x18*0x2+0x48))
xLS.Position=UDim2.new((0.5+0x1-0x1),-(0x1aa-0x12d),(0.5+0x0),-(0x4*0x2+0x34))
xLS.BackgroundColor3=Color3.fromRGB((0x15c-0x13e),((30+0x125)-0x125),(0x2d0-0x2a8))
xLS.BackgroundTransparency=(0.3*1.0)
xLS.BorderSizePixel=((0+0x9f)-0x9f)
xLS.Active=(((2-1)==0x1))
xLS.Draggable=(((2-1)==0x1))
xLS.Parent=_qcYnf
local ozm=Instance.new((Tlu[8][249]))
ozm.CornerRadius=UDim.new((0xe-0xe),(0x3*0x2+0x2))
ozm.Parent=xLS
local RT0uQ=Instance.new((Tlu[8][250]))
RT0uQ.Thickness=(0x3-0x2)
RT0uQ.Color=Color3.fromRGB((0x3a*0x2+0x8b),(0x15*0x2+0xd5),((255+0x380)-0x380))
RT0uQ.Transparency=(0.6+0x1-0x1)
RT0uQ.Parent=xLS
local UZbm=Instance.new((Tlu[8][251]))
UZbm.Name=(Tlu[8][252])
UZbm.Size=UDim2.new((0x2af-0x2ae),(0x19c-0x19c),(0x28f-0x28f),(0x8*0x2+0xe))
UZbm.Position=UDim2.new(((0+0x92)-0x92),(0xdd-0xdd),(0xdf-0xdf),(0x126-0x126))
UZbm.BackgroundTransparency=(0x176-0x175)
UZbm.Text=(Tlu[8][253])
UZbm.TextColor3=Color3.fromRGB((0x35*0x2+0x72),(0x5b*0x2+0x26),(0xe*0x12+0x3))
UZbm.TextScaled=((0x0==0x0))
UZbm.Font=Enum.Font.GothamBold
UZbm.Parent=xLS
local g0X=Instance.new((Tlu[8][254]))
g0X.Name=(Tlu[8][255])
g0X.Size=UDim2.new((0x274-0x273),-(0x8*0x2+0x4),(0x108-0x108),(0x5a0-0x578))
g0X.Position=UDim2.new((0x13f-0x13f),(0x5*0x2+0x0),(0xe8-0xe8),(0x578-0x555))
g0X.BackgroundTransparency=(0x2df-0x2de)
g0X.Text=(Tlu[8][256])
g0X.TextColor3=Color3.fromRGB(((255+0xbc)-0xbc),(0x24db-0x23dc),(0x25da-0x24db))
g0X.TextSize=(0xc*0x1+0x6)
g0X.Font=Enum.Font.GothamMedium
g0X.TextXAlignment=Enum.TextXAlignment.Left
g0X.Parent=xLS
local GS4l=Instance.new((Tlu[8][257]))
GS4l.Name=(Tlu[8][258])
GS4l.Size=UDim2.new((0x0-0x0),(0x28*0x2+0x0),(0x1df-0x1df),(0x12*0x1+0xc))
GS4l.Position=UDim2.new((0.5+0x0),-(0xd*0x2+0xe),(0x16a-0x169),-((40+0x1c3)-0x1c3))
GS4l.BackgroundColor3=Color3.fromRGB((0x1e3-0x1a7),(0x14*0x3+0x0),(0x4*0x2+0x48))
GS4l.BackgroundTransparency=(0.3+0x1-0x1)
GS4l.Text=(Tlu[8][259])
GS4l.TextColor3=Color3.fromRGB((0x42*0x2+0x7b),(0x273-0x174),((255+0x322)-0x322))
GS4l.TextSize=(0x10*0x1+0x0)
GS4l.Font=Enum.Font.GothamMedium
GS4l.AutoButtonColor=((0x0==0x1))
GS4l.Parent=xLS
local fVDY=Instance.new((Tlu[8][260]))
fVDY.CornerRadius=UDim.new(((0+0x325)-0x325),((4+0x23c)-0x23c))
fVDY.Parent=GS4l
GS4l.MouseEnter:Connect(function()
GS4l.BackgroundTransparency=(0.1+0x1-0x1)
end)
GS4l.MouseLeave:Connect(function()
GS4l.BackgroundTransparency=(0.3+0x0)
end)
local _fEO=game.Players.LocalPlayer
local s0h=_fEO.Character or _fEO.CharacterAdded:Wait()
local dtt=s0h:WaitForChild((Tlu[8][261]))
local function _dMT()
if dtt and dtt.Parent then
local SRD=dtt.Position
g0X.Text=string.format((Tlu[8][262]),SRD.X,SRD.Y,SRD.Z)
end
end
_dMT()
local _upCi=game:GetService((Tlu[8][263]))
local zXh=_upCi.RenderStepped:Connect(_dMT)
_fEO.CharacterAdded:Connect(function(W7w)
s0h=W7w
dtt=s0h:WaitForChild((Tlu[8][264]))
_dMT()
end)
GS4l.MouseButton1Click:Connect(function()
local _BgS=g0X.Text
setclipboard(_BgS)
local _tuT=GS4l.Text
GS4l.Text=(Tlu[8][265])
GS4l.TextColor3=Color3.fromRGB((0x308-0x2a4),(0x51*0x2+0x5d),(0x5*0x14+0x0))
task.wait((0.8*1.0))
GS4l.Text=_tuT
GS4l.TextColor3=Color3.fromRGB((0x41*0x2+0x7d),(0x14*0xc+0xf),(0xbf4-0xaf5))
end)
_qcYnf.AncestryChanged:Connect(function()
if not _qcYnf.Parent then
zXh:Disconnect()
end
end)
local K2ke=Instance.new((Tlu[8][266]))
K2ke.Name=(Tlu[8][267])
K2ke.Size=UDim2.new((0x238-0x238),(0x23f-0x227),(0x15f-0x15f),(0x13*0x1+0x5))
K2ke.Position=UDim2.new((0x381-0x380),-(0xc*0x2+0x4),((0+0x46)-0x46),(0x335-0x331))
K2ke.BackgroundTransparency=(0x1a-0x19)
K2ke.Text=(Tlu[8][268])
K2ke.TextColor3=Color3.fromRGB(((200+0x218)-0x218),(0x17*0x2+0x9a),(0x2c3-0x1fb))
K2ke.TextSize=(0x2da-0x2c8)
K2ke.Font=Enum.Font.GothamBold
K2ke.Parent=xLS
K2ke.MouseButton1Click:Connect(function()
_qcYnf:Destroy()
end)
K2ke.MouseEnter:Connect(function()
K2ke.TextColor3=Color3.fromRGB((0x77*0x2+0x11),(0x1ff-0x19b),(0x6*0x10+0x4))
end)
K2ke.MouseLeave:Connect(function()
K2ke.TextColor3=Color3.fromRGB((0x19*0x8+0x0),(0x1e78-0x1db0),((200+0x270)-0x270))
end)
end,
})
local Z3mXw=n1ve:Tab({
Title=(Tlu[8][269]),
Icon=(Tlu[8][270]),
})
local Z3mXw=Z3mXw:Section({Title=(Tlu[8][271]),Opened=(((0x1+0x0)==0x1))})
if(((2967*2497+1)%54)>=0x36)then end
Z3mXw:Button({
Title=(Tlu[8][272]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][273])))()
end,
})
Z3mXw:Button({
Title=(Tlu[8][274]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][275])))()
end,
})
Z3mXw:Button({
Title=(Tlu[8][276]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][277])))()
end,
})
if(((1402*711+2)%21)==0xa)then local Aiw=0 Aiw=Aiw+1 end
Z3mXw:Button({
Title=(Tlu[8][278]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][279])))()
end,
})
if Tlu[6](Tlu[10][2])~=7888136 then error(0x91a4) end
Z3mXw:Button({
Title=(Tlu[8][280]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][281])))()
end,
})
Z3mXw:Button({
Title=(Tlu[8][282]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][283])))()
end,
})
Z3mXw:Button({
Title=(Tlu[8][284]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][285])))()
end,
})
Z3mXw:Button({
Title=(Tlu[8][286]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][287])))()
end,
})
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xe161) end
Z3mXw:Button({
Title=(Tlu[8][288]),
Callback=function()
(Tlu[11])(game:HttpGet((Tlu[8][289])))()
end,
})
local _XhYtC,_nRw,_LMA,CZMd,wpKk,A6uO,l9Sg0,_H2w
do
local e8ziV=10161
while e8ziV~=17415 do
if e8ziV==10161 then
_XhYtC=game:GetService((Tlu[8][290]))
e8ziV=27000
elseif e8ziV==27000 then
_nRw=_XhYtC.LocalPlayer
e8ziV=25218
elseif e8ziV==25218 then
_LMA=nil
e8ziV=25587
elseif e8ziV==25587 then
CZMd=(Tlu[8][291])
e8ziV=11581
elseif e8ziV==11581 then
wpKk=(0x3*0x1+0x2)
e8ziV=15852
elseif e8ziV==15852 then
A6uO=(((1+1)==0x1))
e8ziV=26531
elseif e8ziV==26531 then
l9Sg0=(((1+1)==0x1))
e8ziV=17415
else
e8ziV=17415
end
end
end
if(((2411*86+3)%73)==0x1c)then end
local function dHu3()
if(((3164*3168+5)%14)>=0xe)then end
local J2HCC={}
if(((2509*719+1)%16)>=0x10)then end
for br7PI,oEdiO in ipairs(_XhYtC:GetPlayers())do
if oEdiO~=_nRw then
table.insert(J2HCC,oEdiO.Name)
end
end
return J2HCC
end
local function DIogx(fKfGx)
if(((2518*3793+1)%38)==0x1d)then local T7t=0 T7t=T7t+1 end
if not fKfGx or not fKfGx.Parent then return nil end
if(((3871*1092+5)%34)==0x20)then end
local RI1Bt=fKfGx.Character
if not RI1Bt then return nil end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x4377) end
return RI1Bt:FindFirstChild((Tlu[8][292]))
end
local function _AZO(rf3Wk,qIQ2,_Xby7)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xfba8) end
if qIQ2==(Tlu[8][293])then
return rf3Wk*CFrame.new(((0+0x2eb)-0x2eb),(0x20a-0x20a),-_Xby7)
elseif qIQ2==(Tlu[8][294])then
return rf3Wk*CFrame.new((0x251-0x251),(0x327-0x327),_Xby7)
elseif qIQ2==(Tlu[8][295])then
return rf3Wk*CFrame.new(-_Xby7,(0x0-0x0),(0x1f2-0x1f2))
elseif qIQ2==(Tlu[8][296])then
return rf3Wk*CFrame.new(_Xby7,(0x0-0x0),((0+0x19c)-0x19c))
elseif qIQ2==(Tlu[8][297])then
return rf3Wk*CFrame.new((0x345-0x345),_Xby7,((0+0x224)-0x224))
elseif qIQ2==(Tlu[8][298])then
return rf3Wk*CFrame.new(((0+0xc6)-0xc6),-_Xby7,(0x10f-0x10f))
elseif qIQ2==(Tlu[8][299])then
local gWi0=tick()*math.rad(((120+0x1d4)-0x1d4))
local _QEEpZ=rf3Wk.Position+Vector3.new(math.cos(gWi0)*_Xby7,((0+0x8f)-0x8f),math.sin(gWi0)*_Xby7)
return CFrame.new(_QEEpZ,rf3Wk.Position)
end
return rf3Wk
end
local function _arZDe()
if not _LMA or not _LMA.Parent then return end
local _hBm7=DIogx(_nRw)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x11a5) end
local JsK5g=DIogx(_LMA)
if Tlu[6](Tlu[10][2])~=7888136 then error(0xcf8d) end
if not _hBm7 or not JsK5g then return end
_hBm7.CFrame=_AZO(JsK5g.CFrame,CZMd,wpKk)
end
local function kwY()
if not _LMA or not _LMA.Parent then return end
local huqOI=DIogx(_nRw)
local RbGm=DIogx(_LMA)
if not huqOI or not RbGm then return end
RbGm.CFrame=_AZO(huqOI.CFrame,CZMd,wpKk)
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xecec) end
local function _HdVj(MmAF)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x7a96) end
local wtSrL=dHu3()
if(((3318*3111+5)%83)==0x17)then end
if _H2w then
pcall(function()_H2w:SetValues(wtSrL)end)
pcall(function()_H2w:Refresh(wtSrL)end)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xe38b) end
pcall(function()_H2w:Refresh()end)
end
if not MmAF then
_g5he:Notify({
Title=(Tlu[8][300]),
Content=(Tlu[9])({4,1,14,1,6,4,2,5,5},{(Tlu[8][301]),(Tlu[8][302])},wtSrL),
Icon=(Tlu[8][303]),
Duration=((3+0x19)-0x19),
})
end
end
if(((3739*1121+4)%26)>=0x1a)then end
local _xGXT=n1ve:Tab({Title=(Tlu[8][304]),Icon=(Tlu[8][305])})
if(((2329*185+2)%97)==0x47)then local M3c=0 M3c=M3c+1 end
_H2w=_xGXT:Dropdown({
Title=(Tlu[8][306]),
Desc=(Tlu[8][307]),
Values=dHu3(),
Value=nil,
Callback=function(_Mf4)
if _Mf4 and _Mf4~=""then
_LMA=_XhYtC:FindFirstChild(_Mf4)
else
_LMA=nil
end
end,
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x8ba8) end
_xGXT:Button({
Title=(Tlu[8][308]),
Desc=(Tlu[8][309]),
Callback=function()
_HdVj(((0x0==0x1)))
end,
})
if(((2018*548+5)%15)==0xe)then local gmmo=0 gmmo=gmmo+1 end
_xGXT:Dropdown({
Title=(Tlu[8][310]),
Desc=(Tlu[8][311]),
Values={(Tlu[8][312]),(Tlu[8][313]),(Tlu[8][314]),(Tlu[8][315]),(Tlu[8][316]),(Tlu[8][317]),(Tlu[8][318])},
Value=(Tlu[8][319]),
Callback=function(_Wbe)
CZMd=_Wbe
end,
})
_xGXT:Slider({
Title=(Tlu[8][320]),
Desc=(Tlu[8][321]),
Step=(0xbf-0xbe),
Value={Min=(0x21d-0x21c),Max=(0x1b*0x2+0x2e),Default=(0x2cd-0x2c8)},
Callback=function(pM57)
wpKk=pM57
end,
})
_xGXT:Toggle({
Title=(Tlu[8][322]),
Desc="",
Value=((2<1)),
Callback=function(MvT)
if MvT and A6uO then return end
A6uO=MvT
if MvT then
task.spawn(function()
while A6uO do
_arZDe()
task.wait(((0+0x22b)-0x22b))
end
end)
end
end,
})
_xGXT:Button({
Title=(Tlu[8][323]),
Desc="",
Callback=function()
if not _LMA or not _LMA.Parent then
_g5he:Notify({
Title=(Tlu[8][324]),
Content=(Tlu[8][325]),
Icon=(Tlu[8][326]),
Duration=(0x2*0x1+0x1),
})
return
end
if not DIogx(_LMA)then
_g5he:Notify({
Title=(Tlu[8][327]),
Content=(Tlu[8][328]),
Icon=(Tlu[8][329]),
Duration=(0x8a-0x87),
})
return
end
_arZDe()
_g5he:Notify({
Title=(Tlu[8][330]),
Content=(Tlu[8][331]),
Icon=(Tlu[8][332]),
Duration=(0x217-0x215),
})
end,
})
_xGXT:Toggle({
Title=(Tlu[8][333]),
Desc=(Tlu[8][334]),
Value=(((1+1)==0x1)),
Callback=function(UAS8Y)
if UAS8Y and l9Sg0 then return end
l9Sg0=UAS8Y
if UAS8Y then
task.spawn(function()
while l9Sg0 do
kwY()
task.wait(((0+0x2c5)-0x2c5))
end
end)
end
end,
})
if Tlu[6](Tlu[10][2])~=7888136 then error(0xf8a5) end
_xGXT:Button({
Title=(Tlu[8][335]),
Desc=(Tlu[8][336]),
Callback=function()
if not _LMA or not _LMA.Parent then
_g5he:Notify({
Title=(Tlu[8][337]),
Content=(Tlu[8][338]),
Icon=(Tlu[8][339]),
Duration=(0x332-0x32f),
})
return
end
if not DIogx(_LMA)then
_g5he:Notify({
Title=(Tlu[8][340]),
Content=(Tlu[8][341]),
Icon=(Tlu[8][342]),
Duration=(0xc-0x9),
})
return
end
kwY()
_g5he:Notify({
Title=(Tlu[8][343]),
Content=(Tlu[8][344]),
Icon=(Tlu[8][345]),
Duration=(0x2*0x1+0x0),
})
end,
})
local _XhYtC,QrVR,rAc,YY0t,dIQL,_pQt
do
local _keuec=29683
while _keuec~=24887 do
if _keuec==29683 then
_XhYtC=game:GetService((Tlu[8][346]))
_keuec=17349
elseif _keuec==17349 then
QrVR=""
_keuec=32586
elseif _keuec==32586 then
rAc=(Tlu[8][347])
_keuec=21849
elseif _keuec==21849 then
YY0t=(((0x1-0x1)==0x2))
_keuec=14224
elseif _keuec==14224 then
dIQL=((0+0x1fe)-0x1fe)
_keuec=14793
elseif _keuec==14793 then
_pQt=((0+0x66)-0x66)
_keuec=24887
else
_keuec=24887
end
end
end
local function DIogx()
local oQAz=_XhYtC.LocalPlayer and _XhYtC.LocalPlayer.Character
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xee5c) end
return oQAz and oQAz:FindFirstChild((Tlu[8][348]))
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x7c16) end
local function _Kjd(ZsV)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xd498) end
if not ZsV or ZsV==""then return nil end
local tqZW,YVx=pcall(function()
local _jB1ga=(Tlu[11])((Tlu[8][349])..ZsV..(Tlu[8][350]))
return _jB1ga and _jB1ga()
end)
if tqZW and typeof(YVx)==(Tlu[8][351])then return YVx end
if(((3572*3280+1)%28)==0x4)then end
local LvW={}
if(((256*654+4)%24)==0x16)then end
for _R5ltm in string.gmatch(ZsV,(Tlu[8][352]))do
LvW[#LvW+(0xa8-0xa7)]=tonumber(_R5ltm)
end
if#LvW>=(0x2*0x1+0x1)then
return CFrame.new(LvW[((1+0x348)-0x348)],LvW[(0x22c-0x22a)],LvW[((3+0x304)-0x304)])
end
return nil
end
if(((643*121+4)%92)>=0x5c)then end
local function tDY5n(bKir)
local mB6=DIogx()
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xdb24) end
if not mB6 then return(((0x1-0x1)==0x2))end
local _B9cY5=_Kjd(QrVR)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x75f7) end
if not _B9cY5 then return(((0x1-0x1)==0x2))end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x9cb9) end
if rAc==(Tlu[8][353])and not bKir then
_pQt=(Tlu[9])({14,1,4,1,13},{(0x1ac-0x1ab)},_pQt)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xe1c2) end
local _dn4,DOBCR=_pQt,mB6.CFrame
task.spawn(function()
for _q4MTv=(0x29d-0x29c),(0x5*0x2+0x14)do
if _pQt~=_dn4 then return end
local pnuL0=DIogx()
if not pnuL0 then return end
pnuL0.CFrame=DOBCR:Lerp(_B9cY5,_q4MTv/(0x12*0x1+0xc))
task.wait()
end
end)
else
mB6.CFrame=_B9cY5
end
return((0x0==0x0))
end
local function YEm()
dIQL=(Tlu[9])({14,1,4,1,13},{(0x9c-0x9b)},dIQL)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x93d4) end
local leZ=dIQL
task.spawn(function()
while YY0t and dIQL==leZ do
tDY5n((((2-1)==0x1)))
task.wait((0x0-0x0))
end
end)
end
local function _zUNu(gME)
if(((2503*423+3)%73)>=0x49)then end
if setclipboard then setclipboard(gME)
elseif toclipboard then toclipboard(gME)end
end
if(((2143*2668+2)%12)>=0xc)then end
local Xkn6=n1ve:Tab({
Title=(Tlu[8][354]),
Icon=(Tlu[8][355]),
})
Xkn6:Code({
Title=(Tlu[8][356]),
Code=(Tlu[8][357])
})
if(((2382*1847+4)%40)==0x20)then end
local Xkn6=Xkn6:Section({
Title=(Tlu[8][358]),
Opened=((not(0x1==0x0))),
})
if(((4085*3336+4)%13)==0x6)then end
local C6S7N=Xkn6:Input({
Title=(Tlu[8][359]),
Desc=(Tlu[8][360]),
Value="",
Placeholder=(Tlu[8][361]),
Callback=function(_TYs)
QrVR=_TYs
end,
})
if(((1973*985+2)%41)>=0x29)then end
Xkn6:Button({
Title=(Tlu[8][362]),
Desc="",
Callback=function()
if tDY5n()then
_g5he:Notify({Title=(Tlu[8][363]),Content=QrVR,Icon=(Tlu[8][364]),Duration=(0x2*0x1+0x0)})
else
_g5he:Notify({Title=(Tlu[8][365]),Content=(Tlu[8][366]),Icon=(Tlu[8][367]),Duration=(0x2*0x2+0x0)})
end
end,
})
Xkn6:Toggle({
Title=(Tlu[8][368]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(dYela)
YY0t=dYela
if dYela then
YEm()
else
dIQL=(Tlu[9])({14,1,4,1,13},{(0x36f-0x36e)},dIQL)
end
end,
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x2236) end
Xkn6:Dropdown({
Title=(Tlu[8][369]),
Desc="",
Values={(Tlu[8][370]),(Tlu[8][371])},
Value=(Tlu[8][372]),
Callback=function(_vbKSh)
rAc=_vbKSh
end,
})
Xkn6:Button({
Title=(Tlu[8][373]),
Desc="",
Callback=function()
local rcRF6=DIogx()
if not rcRF6 then return end
local cR3xa=rcRF6.Position
local TcVqi=string.format((Tlu[8][374]),cR3xa.X,cR3xa.Y,cR3xa.Z)
_zUNu(TcVqi)
C6S7N:Set(TcVqi)
_g5he:Notify({Title=(Tlu[8][375]),Content=TcVqi,Icon=(Tlu[8][376]),Duration=(0xfe-0xfb)})
end,
})
if Tlu[6](Tlu[10][2])~=7888136 then error(0x85a5) end
local _XhYtC=game:GetService((Tlu[8][377]))
if(((1604*2161+3)%60)==0x7)then end
local _Hj5C=game:GetService((Tlu[8][378]))
local srJmz={
[(Tlu[8][379])]={
Idle=(0x20*0x125ceb6+0x11),Idle2=(0x24b9df08-0x18c),Idle3=(0x76b4b0*0x2+0x33daf092),
Walk=(0x3034189e0-0x2de878f80),Run=((616163682+0x217)-0x217),Jump=(0x92e78b34-0x6e2da867),
Fall=(0x2b9ca85ac-0x29510b488),Swim=(0x10fab6e2*0x2+0x2c48131),SwimIdle=(0x24b9f853-0x354),Climb=(0x1a*0x1699b88+0x7),
},
[(Tlu[8][380])]={
Idle=(0x271b9048-0x1b0),Idle2=(0x271b929a-0x55),Idle3=((886742569+0xfb)-0xfb),
Walk=(0x271ba10c-0x166),Run=(0x50cc3d4*0x2+0x1d020c9c),Jump=(0x7*0x5963935+0x3),
Fall=(0xaa01406*0x2+0x11db5f8a),Swim=((656119721+0x2cd)-0x2cd),SwimIdle=(0x271b9f05-0xd0),Climb=(0x271b8590-0x2d9),
},
[(Tlu[8][381])]={
Idle=(0x24b8c4d2-0x23f),Idle2=(0x5736da9ea-0x54eb4e213),Idle3=(0x1db093d7f-0x1a6411a38),
Walk=(0x2*0x125c6f31+0x0),Run=(0x125c67d90-0x1010dadde),Jump=(0x4971974e-0x24b8cba7),
Fall=(0xce18321*0x2+0xaf5b7ef),Swim=(0x6fd56c7*0x2+0x16be27b8),SwimIdle=(0xf*0x272b92b+0x6),Climb=((616086039+0x2b0)-0x2b0),
},
[(Tlu[8][382])]={
Idle=(0x13509c5e*0x2+0x5a2872c),Idle2=(0x2f07ffa3d-0x2c43c36d0),Idle3=((885477856+0x132)-0x132),
Walk=(0x1baa5e004-0x18e62166a),Run=(0x5*0x8da5a98+0x2),Jump=(0x27*0x1228ece+0x14),
Fall=(0xe621545*0x2+0xf7f93d5),Swim=(0x137a6c5d*0x2+0x54eedba),SwimIdle=(0x6ea975ea0-0x6be5395dc),Climb=(0x2c43beb1-0x158),
},
[(Tlu[8][383])]={
Idle=(0x1f*0x12f35d2+0xc),Idle2=((616008087+0x2e4)-0x2e4),Idle3=(0x16*0x2671c6b+0xc),
Walk=(0xfba08dc*0x2+0x5438be8),Run=((616010382+0x341)-0x341),Jump=(0x14dd1b0*0x2+0x221be988),
Fall=(0x1c*0x14fb251+0xb),Swim=(0x9*0x414661b+0x2),SwimIdle=((616012453+0x19)-0x19),Climb=(0x24b77978-0xf7),
},
[(Tlu[8][384])]={
Idle=(0x8*0x497300a+0x6),Idle2=(0x24b98863-0x194),Idle3=(0x4561dc3fa-0x42140eb68),
Walk=(0x24b9a66a-0x169),Run=(0x14*0x1d61400+0x10),Jump=(0x9*0x4149da3+0x0),
Fall=(0xf2c26ef*0x2+0x6612ac1),Swim=(0xb7a0025a-0x92e66848),SwimIdle=(0xa8e5a7e*0x2+0xf9cea88),Climb=(0x35dac16*0x2+0x1dfe1bae),
},
[(Tlu[8][385])]={
Idle=(0x7d1ee3981-0x7915a2722),Idle2=(0x16*0x2ef75f6+0x12),Idle3=(0x8ddd2bd61-0x89cf89ab6),
Walk=(0x1f*0x2154e73+0x1d),Run=(0x71038f0ac-0x6cfa49eef),Jump=(0x710361120-0x6cfa1d9a8),
Fall=((1083443587+0x1cf)-0x1cf),Swim=(0x1d71b1be*0x2+0x5b0f86f),SwimIdle=(0x40946959-0x156),Climb=(0x50b8f6a78-0x4cafb71f2),
},
[(Tlu[8][386])]={
Idle=((782841498+0x2a4)-0x2a4),Idle2=((782845736+0x366)-0x366),Idle3=(0x3a782563-0xbf),
Walk=(0x1405baf1*0x2+0x69dc7ef),Run=(0x2ea93cbb-0x167),Jump=(0xeebc19e*0x2+0x10d1c8f0),
Fall=(0x22fef7614-0x201462c3d),Swim=(0x1e*0x18e2ce3+0xc),SwimIdle=(0x2ea94830-0x32e),Climb=(0x5d527fba0-0x5a67ebbc3),
},
[(Tlu[8][387])]={
Idle=((910004836+0x29e)-0x29e),Idle2=((910009958+0x2cd)-0x2cd),Idle3=(0x6a3ddcce4-0x667282a25),
Walk=(0x12e1aa41*0x2+0x107ab334),Run=(0x43cd59f7c-0x40697bde9),Jump=(0x5dc71aa*0x2+0x2a84de05),
Fall=(0x7*0x7bfa590+0x6),Swim=((910028158+0x7)-0x7),SwimIdle=(0x6fdfd0169-0x6c7bf0920),Climb=(0x700dd67*0x2+0x283bbcdf),
},
[(Tlu[8][388])]={
Idle=(0x13*0x2a6ef22+0x5),Idle2=(0x157934d*0x2+0x2fb4a32e),Idle3=(0x35b6a0ef-0x2a8),
Walk=(0x7*0x732d58b+0x3),Run=(0x123121ec*0x2+0xe014f2d),Jump=((845398858+0x250)-0x250),
Fall=(0x17*0x230db7d+0x15),Swim=(0x17*0x230dc75+0xb),SwimIdle=(0x1d*0x1bcd257+0x1c),Climb=(0x3263a965-0xbf),
},
[(Tlu[8][389])]={
Idle=((616111295+0x30e)-0x30e),Idle2=(0x303301380-0x2de76ee00),Idle3=((885535855+0x2de)-0x2de),
Walk=(0x34ca570b9-0x327ec290a),Run=(0x4e098d128-0x4bbdf9dd4),Jump=((616115533+0x153)-0x153),
Fall=(0x24b91010-0x2f),Swim=(0x20*0x125c9e2+0x0),SwimIdle=(0x14a60ea*0x2+0x22248049),Climb=(0x121deb7a*0x2+0x7d2c0e),
},
[(Tlu[8][390])]={
Idle=(0x1d5f7475*0x2+0x5d15793),Idle2=(0x33f9a0b*0x2+0x3a115767),Idle3=(0x4188f055-0x281),
Walk=(0x408fff42-0x1df),Run=(0x40909597-0x265),Jump=(0x59a295c*0x2+0x355c48b0),
Fall=(0x27*0x1a7cc7d+0x10),Swim=(0xd*0x4f76f89+0xa),SwimIdle=(0xd18ee72*0x2+0x265ed85a),Climb=(0xc1b02310-0x81201760),
},
[(Tlu[8][391])]={
Idle=(0x51bb9ee02-0x4f18aa444),Idle2=((707855907+0x20c)-0x20c),Idle3=(0x1c*0x1e29060+0x4),
Walk=(0x1ce830f*0x2+0x2694a1bf),Run=(0x2a311edf-0x272),Jump=(0x2a30fe9c-0x11e),
Fall=((707829716+0x2c)-0x2c),Swim=(0x2a31566f-0x14),SwimIdle=((707894699+0x13c)-0x13c),Climb=(0x2a309455-0x2cd),
},
[(Tlu[8][392])]={
Idle=(0x7ae5b4e8e-0x779363e98),Idle2=(0x3bc9e61fa-0x3877923a5),Idle3=(0xe0f9cd0*0x2+0x225451af),
Walk=((891636393+0x16b)-0x16b),Run=((891636393+0x26b)-0x26b),Jump=(0x1022ed4*0x2+0x3320ca5a),
Fall=(0xcfcba27*0x2+0x1b2b8e5b),Swim=(0x84dd5a9d0-0x818b0525e),SwimIdle=(0x1d*0x1d5298c+0xc),Climb=(0x3524e2bd-0x1b4),
},
[(Tlu[8][393])]={
Idle=((750781874+0x381)-0x381),Idle2=((750782770+0x78)-0x78),Idle3=(0x7028c556a-0x6cdc47105),
Walk=(0x10c807bae-0xdfc06711),Run=(0x2cc00f2a-0x230),Jump=((750782230+0x59)-0x59),
Fall=(0x3abbff1ba-0x37efff268),Swim=((750784579+0x370)-0x370),SwimIdle=(0x64b029d60-0x61e428ac8),Climb=(0x5c4bfbd5b-0x597ffbf60),
},
[(Tlu[8][394])]={
Idle=(0x27321fcf-0x262),Idle2=(0x50d67e267-0x4e63630e0),Idle3=(0x15*0x2836963+0x11),
Walk=((657552124+0x2cc)-0x2cc),Run=(0x1af2208bc-0x187f06508),Jump=(0x126c300f*0x2+0x26626cc),
Fall=((657600338+0x371)-0x371),Swim=((657560551+0xef)-0xef),SwimIdle=(0x27318675-0xe),Climb=(0xa6c3414*0x2+0x126561a5),
},
}
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xaec1) end
local ttQes={
(Tlu[8][395]),(Tlu[8][396]),(Tlu[8][397]),(Tlu[8][398]),
(Tlu[8][399]),(Tlu[8][400]),(Tlu[8][401]),(Tlu[8][402]),
(Tlu[8][403]),(Tlu[8][404]),(Tlu[8][405]),(Tlu[8][406]),
(Tlu[8][407]),(Tlu[8][408]),(Tlu[8][409]),(Tlu[8][410]),
}
local UBe={
Idle=((507766666+0x83)-0x83),Idle2=((507766951+0x184)-0x184),Idle3=(0x7*0x452d7ef+0x1),
Walk=(0x20*0xf22099+0x2),Run=(0x790fae88-0x5acbc2e6),Jump=(0x47e136730-0x45fcf8628),
Fall=(0x1e43edc2-0x122),Swim=(0xf*0x2048ba6+0x7),SwimIdle=(0x1e44315f-0x29e),Climb=(0x1e43e3ab-0x1f),
}
local ML0={
idle=(Tlu[8][411]),walk=(Tlu[8][412]),run=(Tlu[8][413]),jump=(Tlu[8][414]),
fall=(Tlu[8][415]),swim=(Tlu[8][416]),swimidle=(Tlu[8][417]),climb=(Tlu[8][418]),
}
local t0nRr=nil
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x1d44) end
local r0Bkn=nil
local function lWunD()
local DPRD=_XhYtC.LocalPlayer and _XhYtC.LocalPlayer.Character
local _lyH=DPRD and DPRD:FindFirstChild((Tlu[8][419]))
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xedc6) end
if _lyH~=t0nRr then
t0nRr=_lyH
r0Bkn=nil
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x2f79) end
return _lyH
end
local function mib()
local _wCnkU=_XhYtC.LocalPlayer and _XhYtC.LocalPlayer.Character
local _wjppU=_wCnkU and _wCnkU:FindFirstChildOfClass((Tlu[8][420]))
return _wjppU and _wjppU:FindFirstChildOfClass((Tlu[8][421])),_wjppU
end
local function _mlsbp()
local ExL,_m19=mib()
if(((3335*3288+3)%73)==0xb)then end
return _m19 and _m19.RigType==Enum.HumanoidRigType.R6
end
local function OfWPm(JIhp,KQkZ9)
local ZOig,Fz24E={},JIhp
while Fz24E and Fz24E~=KQkZ9 do
table.insert(ZOig,(0x1a-0x19),Fz24E.Name)
Fz24E=Fz24E.Parent
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0x7fdd) end
return table.concat(ZOig,(Tlu[8][422]))
end
local function vbpn(_QtV8,Qm8)
if(((3761*1345+2)%56)==0x25)then end
local _KYWJe=_QtV8
for DnBSK in string.gmatch(Qm8,(Tlu[8][423]))do
_KYWJe=_KYWJe and _KYWJe:FindFirstChild(DnBSK)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x1162) end
if not _KYWJe then return nil end
end
return _KYWJe
end
local function _sPe()
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x3753) end
if r0Bkn then return((not(0x1==0x0)))end
local _owHl=lWunD()
if not _owHl then return((0x0==0x1))end
r0Bkn={}
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xc720) end
for daY,tnwWv in ipairs(_owHl:GetDescendants())do
if tnwWv:IsA((Tlu[8][424]))then
r0Bkn[OfWPm(tnwWv,_owHl)]=tnwWv.AnimationId
end
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x608e) end
return((1<2))
end
local function mEiTZ()
if not r0Bkn then return((not(0x0==0x0)))end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xcb2b) end
local q5fD=lWunD()
if not q5fD then return((2<1))end
for GZG,_wBZ in pairs(r0Bkn)do
local bF8=vbpn(q5fD,GZG)
if bF8 and bF8:IsA((Tlu[8][425]))then
pcall(function()bF8.AnimationId=_wBZ end)
end
end
return((1<2))
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xad46) end
local function NoPRM(_pgEh,PF9D)
local _LjFzR=_pgEh.Parent
if(((3794*1409+1)%84)==0x3a)then end
while _LjFzR and _LjFzR~=PF9D do
local z6Zv=ML0[string.lower(_LjFzR.Name)]
if(((280*3083+5)%56)==0x30)then end
if z6Zv then
if z6Zv==(Tlu[8][426])then
if string.find(_pgEh.Name,(Tlu[8][427]))then return(Tlu[8][428])end
if string.find(_pgEh.Name,(Tlu[8][429]))then return(Tlu[8][430])end
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x60ce) end
return z6Zv
end
_LjFzR=_LjFzR.Parent
end
return nil
end
if(((1477*2168+2)%33)==0x19)then end
local function _AhP(_kz6A,jUo)
for HPK,e51 in ipairs(_kz6A:GetDescendants())do
if e51:IsA((Tlu[8][431]))then jUo(e51)end
end
end
local function Kh93X()
local SB7Kl=mib()
if(((468*653+4)%94)==0x1f)then end
if not SB7Kl then return end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xa2d3) end
for _q3B,ooyw in ipairs(SB7Kl:GetPlayingAnimationTracks())do
pcall(function()ooyw:Stop((0x2f6-0x2f6))end)
end
end
local function q3xAb(_VnM)
local Fi29={}
if(((3312*1074+3)%55)==0xc)then end
local vu9=mib()
if not vu9 then
for _a5dx7,_rAo in ipairs(_VnM)do Fi29[_rAo]=((1<2))end
return Fi29,#_VnM
end
local XWEK8={}
if(((344*3768+2)%86)==0x28)then end
for uWhIt,Ex5 in ipairs(_VnM)do
local WPg9=Instance.new((Tlu[8][432]))
WPg9.AnimationId=(Tlu[9])({4,1,14,1,5},{(Tlu[8][433])},Ex5)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x95a4) end
XWEK8[#XWEK8+(0x3-0x2)]=WPg9
end
for _Sjl,Buo in ipairs(XWEK8)do
pcall(function()_Hj5C:PreloadAsync({Buo})end)
end
local _S6m=((0+0x13d)-0x13d)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x4055) end
for _SBIQ,_tEMqI in ipairs(XWEK8)do
local Bni,wNR=pcall(function()return vu9:LoadAnimation(_tEMqI)end)
local I51=(((1+1)==0x1))
if Bni and wNR then
for xPC=(0x169-0x168),(0x2*0x2+0x6)do
if wNR.Length>(0xf4-0xf4)then I51=((not(0x1==0x0)))break end
task.wait((0.05*1.0))
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xa7b3) end
pcall(function()wNR:Stop((0xab-0xab))end)
pcall(function()wNR:Destroy()end)
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xebb5) end
Fi29[_VnM[_SBIQ]]=I51
if(((1423*2206+5)%71)==0x42)then end
if I51 then _S6m=(Tlu[9])({14,1,4,1,13},{(0x62-0x61)},_S6m)end
pcall(function()_tEMqI:Destroy()end)
end
if(((359*1350+1)%92)==0x52)then end
return Fi29,_S6m
end
local function Qoho(Anvt)
local wolHD,pCoI={},{}
for _BZZP,KcWr0 in pairs(Anvt)do
if KcWr0 and not pCoI[KcWr0]then
pCoI[KcWr0]=((0x0==0x0))
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x3b53) end
wolHD[#wolHD+(0x15-0x14)]=KcWr0
end
end
local QPg4,NyH=q3xAb(wolHD)
return QPg4,NyH,#wolHD
end
if(((3524*3130+1)%26)==0x0)then end
local function _FhiwK(_aW1,XRzG)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x9bd2) end
local _ZDM=lWunD()
if not _ZDM or not _aW1 then return((not(0x0==0x0))),(0x268-0x268),((0+0x14b)-0x14b)end
local mFuzw,fj70=(0xd7-0xd7),(0x26e-0x26e)
_AhP(_ZDM,function(Rhqiy)
local UTbJE=NoPRM(Rhqiy,_ZDM)
local _Pae=UTbJE and _aW1[UTbJE]
if _Pae then
local aYHBi=XRzG and XRzG[_Pae]
if aYHBi==nil then
local Apri,_Wp2=q3xAb({_Pae})
aYHBi=Apri[_Pae]
end
if aYHBi then
local nDbI=pcall(function()Rhqiy.AnimationId=(Tlu[9])({4,1,14,1,5},{(Tlu[8][434])},_Pae)end)
if nDbI then mFuzw=(Tlu[9])({14,1,4,1,13},{((1+0xfa)-0xfa)},mFuzw)else fj70=(Tlu[9])({14,1,4,1,13},{(0x19-0x18)},fj70)end
else
fj70=(Tlu[9])({14,1,4,1,13},{(0x125-0x124)},fj70)
end
end
end)
if(((2944*799+2)%55)==0x1b)then end
return(((2-1)==0x1)),mFuzw,fj70
end
if(((3324*3887+4)%84)>=0x54)then end
local function _uDQ()
Kh93X()
if Tlu[6](Tlu[10][2])~=7888136 then error(0xb784) end
local _N2kz=lWunD()
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x121b) end
if _N2kz and _N2kz:IsA((Tlu[8][435]))then
pcall(function()_N2kz.Disabled=((0x0==0x0))end)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xa94e) end
task.wait((0.15+0x0))
pcall(function()_N2kz.Disabled=(((1+1)==0x1))end)
end
local A8I=mib()
if not A8I then return((not(0x1==0x0)))end
for _EdR=(0x133-0x132),(0x196-0x188)do
for uylV,_g6ZS in ipairs(A8I:GetPlayingAnimationTracks())do
if _g6ZS.IsPlaying and _g6ZS.Length>(0x80-0x80)then return(((2-1)==0x1))end
end
task.wait((0.1*1.0))
end
return((not(0x0==0x0)))
end
local function gat3r()
mEiTZ()
Kh93X()
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xdcd3) end
local ka3aj=lWunD()
if ka3aj and ka3aj:IsA((Tlu[8][436]))then
pcall(function()ka3aj.Disabled=((1<2))end)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x3595) end
task.wait((0.15*1.0))
if Tlu[6](Tlu[10][2])~=7888136 then error(0x56b9) end
pcall(function()ka3aj.Disabled=(((1+1)==0x1))end)
end
end
local function Qh2qc(Y8LO5)
if(((236*3614+1)%28)==0x3)then end
_g5he:Notify({Title=(Tlu[8][437]),Content=Y8LO5,Icon=(Tlu[8][438]),Duration=(0x211-0x20b)})
end
local X1upB=ttQes[(0x27-0x26)]
if(((667*244+2)%39)==0x7)then end
local MMI=n1ve:Tab({
Title=(Tlu[8][439]),
Icon=(Tlu[8][440]),
})
if(((2346*2486+4)%68)==0x28)then end
MMI:Dropdown({
Title=(Tlu[8][441]),
Desc=(Tlu[8][442]),
Values=ttQes,
Value=X1upB,
Callback=function(Zd5Bn)
X1upB=Zd5Bn
end,
})
if(((3459*3134+1)%20)==0x13)then end
MMI:Button({
Title=(Tlu[8][443]),
Desc="",
Callback=function()
if _mlsbp()then
Qh2qc((Tlu[8][444]))
return
end
if not _sPe()then Qh2qc((Tlu[8][445]));return end
local ykrSh,Fubi1,_IxZKo=Qoho(srJmz[X1upB])
if Fubi1==(0xc9-0xc9)then
Qh2qc((Tlu[8][446]).._IxZKo..(Tlu[8][447]))
return
end
local qjgD,uop,xyf=_FhiwK(srJmz[X1upB],ykrSh)
if uop==(0x229-0x229)then gat3r();return end
if not _uDQ()then
gat3r()
Qh2qc((Tlu[8][448]))
return
end
_g5he:Notify({
Title=(Tlu[8][449]),
Content=X1upB..(Tlu[8][450])..Fubi1..(Tlu[8][451]).._IxZKo..(Tlu[8][452])
..(xyf>(0x3a-0x3a)and((Tlu[8][453])..xyf..(Tlu[8][454]))or""),
Icon=(Tlu[8][455]),
Duration=((4+0x85)-0x85),
})
end,
})
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x4375) end
MMI:Button({
Title=(Tlu[8][456]),
Desc=(Tlu[8][457]),
Callback=function()
local HWb=lWunD()
if not HWb then Qh2qc((Tlu[8][458]));return end
if not mEiTZ()then
_sPe()
_FhiwK(UBe,nil)
end
_uDQ()
_g5he:Notify({Title=(Tlu[8][459]),Content=(Tlu[8][460]),Icon=(Tlu[8][461]),Duration=(0x312-0x30f)})
end,
})
MMI:Button({
Title=(Tlu[8][462]),
Desc=(Tlu[8][463]),
Callback=function()
local iK5=lWunD()
if not iK5 then Qh2qc((Tlu[8][464]));return end
_sPe()
_AhP(iK5,function(VQsn)
pcall(function()VQsn.AnimationId=""end)
end)
Kh93X()
if iK5:IsA((Tlu[8][465]))then
pcall(function()iK5.Disabled=(((0x1+0x0)==0x1))end)
end
_g5he:Notify({Title=(Tlu[8][466]),Content=(Tlu[8][467]),Icon=(Tlu[8][468]),Duration=(0x210-0x20d)})
end,
})
MMI:Button({
Title=(Tlu[8][469]),
Desc="",
Callback=function()
local Ksx,OCim,nBi=Qoho(srJmz[X1upB])
if OCim==nBi then
_g5he:Notify({Title=(Tlu[8][470]),Content=(Tlu[9])({14,1,4,1,14,2,4,2,14,3,4,3,5,5,5,5,5},{(Tlu[8][471]),(Tlu[8][472]),(Tlu[8][473])},X1upB,OCim,nBi),Icon=(Tlu[8][474]),Duration=(0x171-0x16c)})
elseif OCim==(0x116-0x116)then
_g5he:Notify({Title=(Tlu[8][475]),Content=(Tlu[9])({14,1,4,1,14,2,4,2,5,5,5},{(Tlu[8][476]),(Tlu[8][477])},X1upB,nBi),Icon=(Tlu[8][478]),Duration=(0x62-0x5b)})
else
_g5he:Notify({Title=(Tlu[8][479]),Content=(Tlu[9])({14,1,4,1,14,2,4,2,14,3,4,3,5,5,5,5,5},{(Tlu[8][480]),(Tlu[8][481]),(Tlu[8][482])},X1upB,OCim,nBi),Icon=(Tlu[8][483]),Duration=(0x30-0x2a)})
end
end,
})
local hXFPc=(Tlu[8][484])
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x8f08) end
local _aZbD={
{Key=(Tlu[8][485]),Title=(Tlu[8][486])},
{Key=(Tlu[8][487]),Title=(Tlu[8][488])},
{Key=(Tlu[8][489]),Title=(Tlu[8][490])},
{Key=(Tlu[8][491]),Title=(Tlu[8][492])},
{Key=(Tlu[8][493]),Title=(Tlu[8][494])},
{Key=(Tlu[8][495]),Title=(Tlu[8][496])},
{Key=(Tlu[8][497]),Title=(Tlu[8][498])},
}
local Ggk={hXFPc}
for jxnD1,_bkQW in ipairs(ttQes)do
Ggk[#Ggk+(0x279-0x278)]=_bkQW
end
local LoM={}
for fksG,jUBj5 in ipairs(_aZbD)do
LoM[jUBj5.Key]=hXFPc
end
local kHb=MMI:Section({
Title=(Tlu[8][499]),
Opened=(((2-1)==0x1)),
})
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x4832) end
for _hv6P,_ioVAD in ipairs(_aZbD)do
local gKZc=_ioVAD.Key
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xe912) end
kHb:Dropdown({
Title=_ioVAD.Title,
Desc=(Tlu[8][500]),
Values=Ggk,
Value=hXFPc,
Callback=function(Atemv)
LoM[gKZc]=Atemv
end,
})
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0x7d68) end
kHb:Button({
Title=(Tlu[8][501]),
Desc=(Tlu[8][502]),
Callback=function()
if _mlsbp()then
Qh2qc((Tlu[8][503]))
return
end
if not _sPe()then Qh2qc((Tlu[8][504]));return end
local _i8R,_Zit={},(0x16b-0x16b)
for _H7a5S,_D38 in ipairs(_aZbD)do
local Lhb3M=LoM[_D38.Key]
local _Mao=srJmz[Lhb3M]
if _Mao then
_i8R[_D38.Key]=_Mao[_D38.Key]
_Zit=(Tlu[9])({14,1,4,1,13},{((1+0x110)-0x110)},_Zit)
else
_i8R[_D38.Key]=UBe[_D38.Key]
end
end
_i8R.Idle2=_i8R.Idle
_i8R.Idle3=_i8R.Idle
_i8R.SwimIdle=_i8R.Swim
local rbj,RAB0h=Qoho(_i8R)
if RAB0h==(0x190-0x190)then
Qh2qc((Tlu[8][505]))
return
end
local _ao9q,qM6gI,wmI=_FhiwK(_i8R,rbj)
if qM6gI==((0+0x67)-0x67)then gat3r();return end
if not _uDQ()then
gat3r()
Qh2qc((Tlu[8][506]))
return
end
_g5he:Notify({
Title=(Tlu[8][507]),
Content=_Zit..(Tlu[8][508])
..(wmI>(0x68-0x68)and((Tlu[8][509])..wmI..(Tlu[8][510]))or(Tlu[8][511])),
Icon=(Tlu[8][512]),
Duration=(0x2*0x2+0x0),
})
end,
})
local _XhYtC,bV0,QXW,_NhOP
do
local Jjtd=29316
while Jjtd~=31375 do
if Jjtd==29316 then
_XhYtC=game:GetService((Tlu[8][513]))
Jjtd=17199
elseif Jjtd==17199 then
bV0=_XhYtC.LocalPlayer
Jjtd=20308
elseif Jjtd==20308 then
QXW=(Tlu[8][514])
Jjtd=17865
elseif Jjtd==17865 then
_NhOP=(Tlu[8][515])
Jjtd=31375
else
Jjtd=31375
end
end
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xa86f) end
local _oSj={
RangeMultiplier=(0x317-0x316),
SizeMultiplier=(0x9f-0x9e),
}
local Hz9w0,_AHGR,oCxmQ
do
local _JOI5A=32752
while _JOI5A~=18875 do
if _JOI5A==32752 then
Hz9w0={}
_JOI5A=17497
elseif _JOI5A==17497 then
_AHGR={}
_JOI5A=31346
elseif _JOI5A==31346 then
oCxmQ=(Tlu[8][516])
_JOI5A=18875
else
_JOI5A=18875
end
end
end
local function SWTNP(ukl8Q,_qYtCs)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x499b) end
if _qYtCs==(0xa2-0xa1)then return ukl8Q end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xade4) end
if typeof(ukl8Q)==(Tlu[8][517])then
return(Tlu[9])({14,1,14,2,8},{},ukl8Q,_qYtCs)
end
local KOl={}
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x33d7) end
for Kf1H,PWLd in ipairs(ukl8Q.Keypoints)do
table.insert(KOl,NumberSequenceKeypoint.new(PWLd.Time,PWLd.Value*_qYtCs))
end
return NumberSequence.new(KOl)
end
local function JdIZ(D7X,_WBY0)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x1d19) end
local zVvB7=Instance.new((Tlu[8][518]))
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x4a23) end
zVvB7.Texture=_WBY0.Texture or _NhOP
if(((3611*1847+6)%38)==0x14)then end
zVvB7.Color=_WBY0.Color or ColorSequence.new(Color3.new((0x2cd-0x2cc),(0x224-0x223),(0x207-0x206)))
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xf9e8) end
zVvB7.Size=SWTNP(_WBY0.Size or NumberSequence.new((0x1f-0x1e)),_oSj.SizeMultiplier)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x51cf) end
zVvB7.Transparency=_WBY0.Transparency or NumberSequence.new((0x0-0x0))
if(((120*923+5)%15)==0x7)then end
zVvB7.Lifetime=_WBY0.Lifetime or NumberRange.new((0x1f2-0x1f1),(0x5f-0x5d))
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x5e5a) end
zVvB7.Rate=_WBY0.Rate or(0x14a-0x12c)
if(((1029*24+1)%30)>=0x1e)then end
zVvB7.Speed=_WBY0.Speed or NumberRange.new((0x17c-0x17b),(0x2*0x1+0x1))
local P5vg7=_WBY0.SpreadAngle or Vector2.new((0x37*0x2+0x46),(0x3be-0x30a))
local _ciNqk=_oSj.RangeMultiplier
zVvB7.SpreadAngle=Vector2.new(
math.clamp(P5vg7.X*_ciNqk,(0x16e-0x16e),((360+0x1d1)-0x1d1)),
math.clamp(P5vg7.Y*_ciNqk,((0+0x27a)-0x27a),(0x356-0x1ee))
)
zVvB7.Rotation=_WBY0.Rotation or NumberRange.new((0x298-0x298),(0x1ef0-0x1d88))
zVvB7.RotSpeed=_WBY0.RotSpeed or NumberRange.new(-(0x1e*0x2+0x1e),(0x1bf-0x165))
zVvB7.Acceleration=_WBY0.Acceleration or Vector3.new((0x0-0x0),(0x3*0x1+0x0),((0+0x171)-0x171))
if(((2176*2997+1)%71)==0x45)then end
zVvB7.Drag=_WBY0.Drag or(0x2*0x1+0x0)
zVvB7.LightEmission=_WBY0.LightEmission or(0x2a6-0x2a5)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x2995) end
zVvB7.LightInfluence=_WBY0.LightInfluence or(0x0-0x0)
zVvB7.EmissionDirection=_WBY0.EmissionDirection or Enum.NormalId.Top
zVvB7.ZOffset=(0.2+0x0)
zVvB7.Parent=D7X
if(((1351*3267+1)%39)>=0x27)then end
return zVvB7
end
local function gY9(jY6F,_QYJU,VLq,_XNmYt)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xfcd6) end
local _s1V4n=Instance.new((Tlu[8][519]))
if(((2813*3024+1)%84)==0x33)then end
_s1V4n.Color=_QYJU
if(((3486*3120+4)%93)==0x49)then end
_s1V4n.Range=math.clamp((VLq or((12+0x1be)-0x1be))*_oSj.RangeMultiplier,(0.1+0x0),(0x1f*0x1+0x1d))
_s1V4n.Brightness=_XNmYt or((2+0x314)-0x314)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xf305) end
_s1V4n.Shadows=(((1+1)==0x1))
_s1V4n.Parent=jY6F
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xc8d6) end
return _s1V4n
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x88ce) end
local function aLYXx(kdZ8h,zxn,Rm6YK,Dki,ouRQB)
local DHXrM=Instance.new((Tlu[8][520]))
DHXrM.Adornee=kdZ8h
if(((2891*2323+5)%40)==0x6)then end
DHXrM.FillColor=Rm6YK
DHXrM.OutlineColor=Dki or Rm6YK
DHXrM.FillTransparency=ouRQB or(0.5+0x1-0x1)
DHXrM.OutlineTransparency=(0x16f-0x16f)
DHXrM.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if Tlu[6](Tlu[10][2])~=7888136 then error(0x1dc5) end
DHXrM.Parent=zxn
return DHXrM
end
local function ycH()
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x3459) end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0+0x0),Color3.fromRGB((0x13ec-0x12ed),((60+0x1c)-0x1c),(0x12c-0xf0))),
ColorSequenceKeypoint.new((0.2+0x0),Color3.fromRGB(((255+0xd8)-0xd8),(0x43*0x2+0x2e),(0x0-0x0))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x8*0x1f+0x7),((255+0x33f)-0x33f),(0x7*0x2+0x2e))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x1c*0x2+0x4),(0x11*0x2+0xdd),(0x3c0-0x348))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xe8-0xac),(0x2bf-0x20b),(0x1c6-0xc7))),
ColorSequenceKeypoint.new((1.0+0x0),Color3.fromRGB((0x640-0x578),(0xf*0x2+0x32),(0x68*0x2+0x2f))),
})
end
local _Icd2={}
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x752b) end
local function _nKXS3(_VNh,_QGgo)
if(((3543*2640+1)%32)==0x1b)then end
_QGgo=_QGgo or{}
return function(qJgHT)
if(((2579*287+1)%34)>=0x22)then end
JdIZ(qJgHT,{
Color=ColorSequence.new(_VNh),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x240-0x240),_QGgo.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0xc-0xb),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xa2)-0xa2),_QGgo.StartAlpha or(0.1+0x1-0x1)),
NumberSequenceKeypoint.new((0xcc-0xcb),(0x248-0x247)),
}),
Lifetime=_QGgo.Lifetime or NumberRange.new(((1+0xfe)-0xfe),(0x2*0x1+0x0)),
Rate=_QGgo.Rate or((50+0x19c)-0x19c),
Speed=_QGgo.Speed or NumberRange.new(((3+0x323)-0x323),(0x7*0x1+0x0)),
Acceleration=_QGgo.Acceleration or Vector3.new((0x199-0x199),(0x108-0x100),(0x23d-0x23d)),
Drag=_QGgo.Drag or(0x321-0x31f),
})
if _QGgo.Light~=((0x0==0x1))then
gY9(qJgHT,_VNh,_QGgo.Range or(0x4*0x2+0x4),_QGgo.Brightness or(0x28-0x26))
end
end
end
local function sPD(QoD,_BLrN,_OD0eK)
if(((3903*2336+4)%83)==0x20)then end
return function(ADsfU)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xb972) end
gY9(ADsfU,QoD,_BLrN or(0x10*0x1+0x0),_OD0eK or(0x5a-0x57))
JdIZ(ADsfU,{
Color=ColorSequence.new(QoD),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x138-0x138),(1.6*1.0)),
NumberSequenceKeypoint.new(((1+0x266)-0x266),(0x1e9-0x1e9)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x32b-0x32b),(0.6+0x0)),
NumberSequenceKeypoint.new((0x209-0x208),(0xe5-0xe4)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=((22+0x357)-0x357),
Speed=NumberRange.new((0.3*1.0),(1.2+0x0)),
Acceleration=Vector3.new((0x0-0x0),(0.5+0x1-0x1),(0x227-0x227)),
Drag=(0x27d-0x275),
})
end
end
do
local lyJu=22413
while lyJu~=26298 do
if lyJu==22413 then
_Icd2[(Tlu[8][521])]=_nKXS3(Color3.fromRGB(((255+0x318)-0x318),(0xd5-0x49),((0+0x66)-0x66)))
lyJu=17861
elseif lyJu==17861 then
_Icd2[(Tlu[8][522])]=_nKXS3(Color3.fromRGB(((170+0x2a9)-0x2a9),((70+0x142)-0x142),((255+0xe9)-0xe9)))
lyJu=26443
elseif lyJu==26443 then
_Icd2[(Tlu[8][523])]=_nKXS3(Color3.fromRGB((0x2f3-0x1f4),(0x32*0x2+0x73),(0x0-0x0)))
lyJu=26048
elseif lyJu==26048 then
_Icd2[(Tlu[8][524])]=_nKXS3(Color3.fromRGB(((0+0x37b)-0x37b),(0x14*0x7+0xa),(0x49*0x2+0x6d)))
lyJu=15354
elseif lyJu==15354 then
_Icd2[(Tlu[8][525])]=_nKXS3(Color3.fromRGB((0x0-0x0),(0x23*0x7+0xa),(0x94-0x1c)))
lyJu=17398
elseif lyJu==17398 then
_Icd2[(Tlu[8][526])]=_nKXS3(Color3.fromRGB((0x8*0x1f+0x7),(0xe*0x2+0x16),(0x12c-0xfa)))
lyJu=15748
elseif lyJu==15748 then
_Icd2[(Tlu[8][527])]=_nKXS3(Color3.fromRGB(((255+0x2e0)-0x2e0),((105+0x371)-0x371),(0x8*0x2+0xa4)))
lyJu=20791
elseif lyJu==20791 then
_Icd2[(Tlu[8][528])]=_nKXS3(Color3.fromRGB((0x302-0x302),(0x13c-0x3d),(0x26*0x6+0x2)))
lyJu=26298
else
lyJu=26298
end
end
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x1306) end
_Icd2[(Tlu[8][529])]=function(wNd)
if(((3705*3953+4)%50)>=0x32)then end
JdIZ(wNd,{
Color=ycH(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x188-0x188),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x12)-0x12),(0x157-0x157)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x7e)-0x7e),(0.1*1.0)),
NumberSequenceKeypoint.new((0x2d8-0x2d7),((1+0x23d)-0x23d)),
}),
Lifetime=NumberRange.new((0x257-0x256),(0x1f7-0x1f5)),
Rate=(0x438-0x3fc),
Speed=NumberRange.new((0x60-0x5d),(0x111-0x10a)),
Acceleration=Vector3.new((0x0-0x0),(0x4*0x2+0x0),((0+0x1e1)-0x1e1)),
Drag=(0x220-0x21e),
})
gY9(wNd,Color3.fromRGB(((255+0x290)-0x290),(0xc*0x15+0x3),(0x22*0x7+0x11)),(0x1c-0xe),(0x2*0x1+0x0))
end
do
local FnZO=28745
while FnZO~=20582 do
if FnZO==28745 then
_Icd2[(Tlu[8][530])]=sPD(Color3.fromRGB((0x14eb-0x13ec),(0x1ce3-0x1be4),(0x434-0x335)),((18+0x21c)-0x21c),(0x2*0x2+0x0))
FnZO=20813
elseif FnZO==20813 then
_Icd2[(Tlu[8][531])]=sPD(Color3.fromRGB((0x22dd-0x21de),((150+0x1c7)-0x1c7),(0x83-0x83)),((16+0x309)-0x309),(0x326-0x323))
FnZO=9555
elseif FnZO==9555 then
_Icd2[(Tlu[8][532])]=sPD(Color3.fromRGB((0x1496-0x13ec),(0xa*0x2+0x32),(0x1a*0x2+0xcb)),(0xd0-0xc0),(0xea-0xe7))
FnZO=18519
elseif FnZO==18519 then
_Icd2[(Tlu[8][533])]=sPD(Color3.fromRGB((0x143-0x143),(0x2c*0x2+0x3e),(0xa*0x19+0x5)),((16+0x1a3)-0x1a3),(0x54-0x51))
FnZO=10848
elseif FnZO==10848 then
_Icd2[(Tlu[8][534])]=sPD(Color3.fromRGB((0x39-0x39),(0x42c-0x32d),((120+0x2b1)-0x2b1)),(0x5*0x3+0x1),((3+0x2f7)-0x2f7))
FnZO=21846
elseif FnZO==21846 then
_Icd2[(Tlu[8][535])]=sPD(Color3.fromRGB((0x27*0x2+0xb1),(0x1c*0x1+0x16),(0x3*0x10+0x2)),(0x35e-0x34e),(0x41-0x3e))
FnZO=27279
elseif FnZO==27279 then
_Icd2[(Tlu[8][536])]=sPD(Color3.fromRGB((0x0-0x0),((255+0x139)-0x139),(0x21*0x6+0x20)),(0xc*0x1+0x4),(0x281-0x27e))
FnZO=20582
else
FnZO=20582
end
end
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xd5d5) end
_Icd2[(Tlu[8][537])]=function(_vNVCV)
local seaKL=gY9(_vNVCV,Color3.fromRGB((0x19*0x2+0xcd),(0x20a-0x20a),(0x0-0x0)),(0x24-0x12),(0x2*0x2+0x0))
if(((1289*4072+2)%41)>=0x29)then end
JdIZ(_vNVCV,{
Color=ycH(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x187-0x187),(1.6*1.0)),
NumberSequenceKeypoint.new(((1+0x204)-0x204),(0x242-0x242)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.6+0x0)),
NumberSequenceKeypoint.new((0x380-0x37f),(0x11-0x10)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2+0x1-0x1)),
Rate=((22+0x191)-0x191),
Speed=NumberRange.new((0.3+0x1-0x1),(1.2*1.0)),
Drag=(0x1d-0x15),
})
task.spawn(function()
local yBg=(0xd5-0xd5)
while _vNVCV.Parent do
yBg=(Tlu[9])({14,1,4,1,13,4,2,18},{(0.01+0x1-0x1),(0x2da-0x2d9)},yBg)
seaKL.Color=Color3.fromHSV(yBg,(0xdc-0xdb),(0x11-0x10))
task.wait((0.05*1.0))
end
end)
end
_Icd2[(Tlu[8][538])]=function(_NltQZ)
JdIZ(_NltQZ,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x37f-0x37f),Color3.fromRGB((0x17e8-0x16e9),(0x23b-0x14b),((150+0x25b)-0x25b))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x3a8-0x2a9),(0xdac-0xd20),(0x243-0x243))),
ColorSequenceKeypoint.new(((1+0x257)-0x257),Color3.fromRGB((0x3d*0x2+0x8),((20+0x2c7)-0x2c7),(0x376-0x376))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x199-0x199),(1.8*1.0)),
NumberSequenceKeypoint.new((0x11-0x10),(0x1fb-0x1fb)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1ce)-0x1ce),(0.15+0x1-0x1)),
NumberSequenceKeypoint.new((0xbf-0xbe),(0x1a9-0x1a8)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.1+0x0)),
Rate=(0xa32-0x9d8),
Speed=NumberRange.new((0x9d-0x9b),(0x2*0x2+0x1)),
SpreadAngle=Vector2.new((0xb1-0x98),(0xc*0x2+0x1)),
Acceleration=Vector3.new(((0+0x133)-0x133),(0x3*0x4+0x0),(0x0-0x0)),
Drag=((1+0x11f)-0x11f),
})
gY9(_NltQZ,Color3.fromRGB((0x12ed-0x11ee),(0x1f*0x2+0x3a),((0+0x254)-0x254)),(0x2bc-0x2a8),(0x2*0x2+0x1))
end
_Icd2[(Tlu[8][539])]=function(vcdrw)
JdIZ(vcdrw,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x2df-0x1e0),(0x25*0x6+0x21),((255+0x304)-0x304))),
ColorSequenceKeypoint.new((0xa-0x9),Color3.fromRGB((0x25d-0x1e5),(0x1e78-0x1db0),(0x62*0x2+0x3b))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x32c)-0x32c),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new((0x3d-0x3c),(0x26b-0x26b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xdb-0xdb),(0.2*1.0)),
NumberSequenceKeypoint.new((0x204-0x203),(0x2c2-0x2c1)),
}),
Lifetime=NumberRange.new((0x37e-0x37d),(0x46-0x44)),
Rate=(0x1ca-0x19d),
Speed=NumberRange.new(((1+0x8f)-0x8f),(0x2af-0x2ac)),
Acceleration=Vector3.new((0x145-0x145),-((2+0x2fd)-0x2fd),(0x0-0x0)),
Drag=((3+0x2f1)-0x2f1),
})
gY9(vcdrw,Color3.fromRGB((0x2b0-0x224),(0x25*0x5+0x19),((255+0xa0)-0xa0)),(0x8*0x2+0x0),(0x6f-0x6c))
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x423b) end
_Icd2[(Tlu[8][540])]=function(_QVDmG)
if(((201*1144+4)%39)==0x1a)then end
JdIZ(_QVDmG,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x27b)-0x27b),Color3.fromRGB((0x2fd-0x1fe),(0x37*0x2+0x91),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0.5+0x1-0x1),Color3.fromRGB((0xd20-0xc94),(0x320-0x258),(0x3bf-0x2c0))),
ColorSequenceKeypoint.new((0x15a-0x159),Color3.fromRGB((0x2bb-0x27f),(0x1c*0x2+0x40),((255+0x230)-0x230))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xf3-0xf3),(1.2+0x0)),
NumberSequenceKeypoint.new((0x20-0x1f),(0x1ef-0x1ef)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x60-0x60),(0x0-0x0)),
NumberSequenceKeypoint.new((0x67-0x66),(0x17b-0x17a)),
}),
Lifetime=NumberRange.new((0.15+0x1-0x1),(0.4*1.0)),
Rate=(0xf*0x8+0x0),
Speed=NumberRange.new(((6+0x30f)-0x30f),(0x3*0x2+0x8)),
Acceleration=Vector3.new((0xed-0xed),(0x35e-0x35e),(0xfc-0xfc)),
Drag=(0x34-0x30),
RotSpeed=NumberRange.new(-(0x1680-0x1518),(0x27*0x9+0x9)),
})
gY9(_QVDmG,Color3.fromRGB((0x38*0x2+0x8),(0x7*0x19+0x5),(0x2*0x7f+0x1)),(0x76-0x62),(0x3*0x1+0x2))
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x1134) end
_Icd2[(Tlu[8][541])]=function(_sEfS)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xac28) end
JdIZ(_sEfS,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x35b-0x35b),Color3.fromRGB((0x22dd-0x21de),(0x5*0x33+0x0),(0x2d3-0x1f7))),
ColorSequenceKeypoint.new((0x157-0x156),Color3.fromRGB((0x1ab8-0x1a04),(0x27*0x5+0x19),((255+0x157)-0x157))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x3d)-0x3d),(0.4+0x1-0x1)),
NumberSequenceKeypoint.new((0.5+0x1-0x1),(1.0+0x0)),
NumberSequenceKeypoint.new((0x205-0x204),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x126)-0x126),(0x0-0x0)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x8-0x7),(0x8-0x7)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8+0x0)),
Rate=((70+0x27f)-0x27f),
Speed=NumberRange.new((0.5*1.0),(0x44-0x42)),
Acceleration=Vector3.new((0x244-0x244),((2+0x69)-0x69),(0x0-0x0)),
Drag=(0x48-0x44),
})
gY9(_sEfS,Color3.fromRGB((0x3e5-0x2e6),(0x22d-0x12e),((200+0x60)-0x60)),(0x1e7-0x1db),(0x2*0x1+0x0))
end
_Icd2[(Tlu[8][542])]=function(mI8)
JdIZ(mI8,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x9)-0x9),Color3.fromRGB(((60+0xb8)-0xb8),(0xd7-0x9b),(0xa64-0xa1e))),
ColorSequenceKeypoint.new(((1+0xd9)-0xd9),Color3.fromRGB(((15+0x354)-0x354),(0x7e-0x6f),(0xe5-0xd1))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e8-0x2e8),(1.2+0x1-0x1)),
NumberSequenceKeypoint.new((0xb7-0xb6),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1d4)-0x1d4),(0.4*1.0)),
NumberSequenceKeypoint.new((0x2-0x1),(0x17a-0x179)),
}),
Lifetime=NumberRange.new((1.5+0x0),(2.5+0x0)),
Rate=(0xc*0x2+0x6),
Speed=NumberRange.new((0xe-0xd),(2.5+0x0)),
Acceleration=Vector3.new((0x1aa-0x1aa),(0x4*0x1+0x0),(0x36c-0x36c)),
Drag=((3+0x37)-0x37),
LightEmission=(0x7d-0x7d),
})
end
_Icd2[(Tlu[8][543])]=function(_ykT)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x3330) end
JdIZ(_ykT,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x46)-0x46),Color3.fromRGB((0x6*0x14+0x0),(0x34*0x2+0x97),(0x3d*0x2+0x62))),
ColorSequenceKeypoint.new(((1+0x254)-0x254),Color3.fromRGB((0xe0-0xe0),(0x26*0x2+0x54),(0xa*0x2+0x64))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x330-0x330),(1.4*1.0)),
NumberSequenceKeypoint.new((0x28d-0x28c),(0x209-0x209)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x27b)-0x27b),(0.5+0x1-0x1)),
NumberSequenceKeypoint.new((0x18-0x17),((1+0x36)-0x36)),
}),
Lifetime=NumberRange.new((1.2+0x1-0x1),(2.2*1.0)),
Rate=(0x2*0xc+0x1),
Speed=NumberRange.new((0.5+0x0),(1.5*1.0)),
Acceleration=Vector3.new((0x2fd-0x2fd),(0x4e-0x4b),(0x65-0x65)),
Drag=(0x3*0x1+0x2),
})
gY9(_ykT,Color3.fromRGB((0x13*0x2+0x2a),(0x2a*0x2+0xab),((200+0x1a4)-0x1a4)),(0x1d0-0x1c0),(0x3*0x1+0x0))
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xad13) end
_Icd2[(Tlu[8][544])]=function(hHPw9)
JdIZ(hHPw9,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x22*0x7+0x11),(0x26b-0x1ad),(0x3e*0x2+0x60))),
ColorSequenceKeypoint.new((0x99-0x98),Color3.fromRGB((0x41*0x2+0x7d),(0x175-0xfd),(0x189c-0x17e8))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x25d)-0x25d),(0.6*1.0)),
NumberSequenceKeypoint.new((0x171-0x170),(0.3+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x11a)-0x11a),(0.1+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x1e8)-0x1e8),(0xd-0xc)),
}),
Lifetime=NumberRange.new((0x19d-0x19b),(3.5+0x1-0x1)),
Rate=(0x6*0x5+0x0),
Speed=NumberRange.new((0.5+0x1-0x1),(1.5*1.0)),
Acceleration=Vector3.new(((0+0x18d)-0x18d),-(0x2*0x1+0x1),(0x19c-0x19c)),
Drag=(0x1ea-0x1e9),
})
end
_Icd2[(Tlu[8][545])]=function(_Uz0V,_sNqh)
aLYXx(_sNqh,_Uz0V.Parent,Color3.fromRGB((0x2be-0x1bf),((215+0x250)-0x250),(0x103-0x103)),Color3.fromRGB(((255+0x2cc)-0x2cc),(0x4fb-0x3fc),(0x4e*0x2+0x18)),(0.45*1.0))
gY9(_Uz0V,Color3.fromRGB((0x3c1-0x2c2),((215+0x1f2)-0x1f2),(0x0-0x0)),(0x58-0x4a),(0x42-0x40))
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x463a) end
_Icd2[(Tlu[8][546])]=function(YbH,_NQeO)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x37a9) end
local Oin=aLYXx(_NQeO,YbH.Parent,Color3.fromRGB(((0+0x7f)-0x7f),(0x2df-0x1e0),(0x109-0xa)),Color3.fromRGB((0x75*0x2+0x15),((0+0x186)-0x186),(0x8*0x1f+0x7)),(0.5+0x1-0x1))
if(((347*964+4)%11)==0x7)then end
task.spawn(function()
local ov7=(0x369-0x369)
while Oin.Parent do
ov7=(Tlu[9])({14,1,4,1,13,4,2,18},{(0.01*1.0),(0x37c-0x37b)},ov7)
Oin.FillColor=Color3.fromHSV(ov7,(0x25d-0x25c),(0x222-0x221))
Oin.OutlineColor=Color3.fromHSV((ov7+(0.5*1.0))%(0x28b-0x28a),(0x48-0x47),(0x137-0x136))
task.wait((0.05+0x0))
end
end)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x582f) end
gY9(YbH,Color3.fromRGB((0x2e2-0x2e2),((255+0x1df)-0x1df),(0x13*0xd+0x8)),(0x8*0x1+0x6),(0x1e-0x1c))
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x8653) end
_Icd2[(Tlu[8][547])]=function(_HgS)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x8a0a) end
JdIZ(_HgS,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x31a-0x31a),Color3.fromRGB(((140+0x1d7)-0x1d7),(0x18*0x2+0xc),(0x3e2-0x2e3))),
ColorSequenceKeypoint.new((0x88-0x87),Color3.fromRGB((0x16d-0x145),(0x15f-0x15f),(0x304-0x2b4))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2dc-0x2dc),(1.6+0x0)),
NumberSequenceKeypoint.new(((1+0x2ee)-0x2ee),(0x2b8-0x2b8)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1bb)-0x1bb),(0.2*1.0)),
NumberSequenceKeypoint.new((0x2f8-0x2f7),(0x2e1-0x2e0)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2*1.0)),
Rate=(0xf*0x2+0x19),
Speed=NumberRange.new((0x44-0x42),(0x1fe-0x1f9)),
Acceleration=Vector3.new((0x9a-0x9a),-(0x2*0x2+0x0),((0+0x18e)-0x18e)),
Drag=(0x21-0x1e),
})
if(((3865*2167+1)%60)==0x33)then end
gY9(_HgS,Color3.fromRGB((0x17d-0xf1),(0x2*0x1e+0x0),(0x24db-0x23dc)),(0x12*0x1+0x0),(0x2*0x2+0x0))
end
_Icd2[(Tlu[8][548])]=function(_kYwg)
JdIZ(_kYwg,{
Color=ycH(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x203-0x203),(1.0+0x0)),
NumberSequenceKeypoint.new(((1+0x129)-0x129),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xae-0xae),(0x0-0x0)),
NumberSequenceKeypoint.new((0x8-0x7),(0x15-0x14)),
}),
Lifetime=NumberRange.new((1.5+0x1-0x1),(2.5+0x1-0x1)),
Rate=(0xc80-0xc30),
Speed=NumberRange.new((0x56-0x52),(0xfc-0xf3)),
Acceleration=Vector3.new((0x222-0x222),(0x27-0x24),(0x279-0x279)),
Drag=(0x240-0x23f),
})
gY9(_kYwg,Color3.fromRGB((0x30*0x2+0x9f),(0x23d-0x13e),(0x25da-0x24db)),(0x8*0x2+0x0),((3+0x1df)-0x1df))
end
local TFUS={
(Tlu[8][549]),(Tlu[8][550]),(Tlu[8][551]),(Tlu[8][552]),(Tlu[8][553]),(Tlu[8][554]),(Tlu[8][555]),(Tlu[8][556]),
(Tlu[8][557]),
(Tlu[8][558]),(Tlu[8][559]),(Tlu[8][560]),(Tlu[8][561]),(Tlu[8][562]),(Tlu[8][563]),(Tlu[8][564]),
(Tlu[8][565]),
(Tlu[8][566]),(Tlu[8][567]),(Tlu[8][568]),(Tlu[8][569]),(Tlu[8][570]),(Tlu[8][571]),(Tlu[8][572]),
(Tlu[8][573]),(Tlu[8][574]),(Tlu[8][575]),(Tlu[8][576]),
}
local function aoYr()
local Xm6M=bV0.Character
if(((216*2966+2)%32)==0x14)then end
if Xm6M and Xm6M:FindFirstChild((Tlu[8][577]))then
return Xm6M
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xf860) end
return nil
end
local function I4rz(Msg)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x18c3) end
local _rEu=Msg:FindFirstChild(QXW)
if not _rEu then
_rEu=Instance.new((Tlu[8][578]))
if(((3515*3457+5)%79)==0x26)then end
_rEu.Name=QXW
_rEu.Parent=Msg
end
return _rEu
end
if(((553*2622+3)%60)==0x39)then end
local function WAk(_DwwJ,_PoaXn,KYXGA)
local kXx=Instance.new((Tlu[8][579]))
kXx.Name=(Tlu[8][580])
kXx.Size=Vector3.new((0.2+0x0),(0.2+0x1-0x1),(0.2*1.0))
kXx.Transparency=(0x1c-0x1b)
kXx.CanCollide=(((1+1)==0x1))
kXx.CanTouch=(((1+1)==0x1))
kXx.CanQuery=((2<1))
kXx.Massless=((0x0==0x0))
kXx.CFrame=KYXGA.CFrame
kXx.Parent=_DwwJ
local _Cu9Z=Instance.new((Tlu[8][581]))
if(((1632*1288+5)%80)==0x42)then end
_Cu9Z.Part0=kXx
if(((1943*3014+1)%12)==0xa)then end
_Cu9Z.Part1=KYXGA
_Cu9Z.Parent=kXx
if(((2148*170+2)%26)==0xd)then end
return kXx
end
if(((4050*1838+5)%80)==0x36)then end
local function qsJj(OPUce)
local w0bHo=aoYr()
if not w0bHo then
_g5he:Notify({
Title=(Tlu[8][582]),
Content=(Tlu[8][583]),
Icon=(Tlu[8][584]),
Duration=(0x271-0x26e),
})
return(((1+1)==0x1))
end
if(((2035*122+6)%70)==0x8)then end
local _nMx=w0bHo:FindFirstChild((Tlu[8][585]))
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xeb1d) end
local _GOL=I4rz(w0bHo)
if Hz9w0[OPUce]then
Hz9w0[OPUce]:Destroy()
Hz9w0[OPUce]=nil
end
if(((2843*3176+6)%87)>=0x57)then end
local _XNaAL=Instance.new((Tlu[8][586]))
_XNaAL.Name=(Tlu[9])({4,1,14,1,5},{(Tlu[8][587])},OPUce)
_XNaAL.Parent=_GOL
if(((1197*1318+5)%48)>=0x30)then end
local H7u0=WAk(_XNaAL,w0bHo,_nMx)
if(((3656*3426+2)%67)>=0x43)then end
local _t1VH=_Icd2[OPUce]
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xe8fd) end
if _t1VH then
local vKmg,gEA=pcall(_t1VH,H7u0,w0bHo,_nMx)
if not vKmg then
warn((Tlu[8][588]),gEA)
end
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xe129) end
Hz9w0[OPUce]=_XNaAL
return((not(0x1==0x0)))
end
if(((2709*1159+1)%64)>=0x40)then end
local function Lve8(VUCEz)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x11c7) end
local dpFec=Hz9w0[VUCEz]
if(((522*2795+1)%72)==0x9)then end
if dpFec then
dpFec:Destroy()
if(((3493*1278+6)%97)==0x5)then end
Hz9w0[VUCEz]=nil
if(((756*3708+6)%40)==0x1c)then end
return(((2-1)==0x1))
end
return((not(0x0==0x0)))
end
local function df8()
if(((2973*881+4)%62)==0x36)then end
local Z5F5=bV0.Character
if(((3773*3999+2)%75)==0x7)then end
if not Z5F5 then
Hz9w0={}
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xd6b1) end
return
end
local _A6w=Z5F5:FindFirstChild(QXW)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x60e9) end
if _A6w then
_A6w:Destroy()
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xef6b) end
Hz9w0={}
end
local function icSm()
local St7=aoYr()
if Tlu[6](Tlu[10][2])~=7888136 then error(0x1e27) end
if not St7 then return end
if(((3906*1717+6)%97)==0x57)then end
local mmOYa={}
if(((4060*3827+4)%59)==0x27)then end
for eHVDa in pairs(Hz9w0)do
table.insert(mmOYa,eHVDa)
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xdc6a) end
if#mmOYa==((0+0x107)-0x107)then return end
if(((3655*685+2)%45)>=0x2d)then end
local jkf9t=St7:FindFirstChild((Tlu[8][589]))
local _aEdUp=I4rz(St7)
for h62cm,_FmyK in ipairs(mmOYa)do
if Hz9w0[_FmyK]then
Hz9w0[_FmyK]:Destroy()
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x42ec) end
Hz9w0[_FmyK]=nil
end
if(((3945*1293+3)%43)==0x14)then end
local _W9ou7=Instance.new((Tlu[8][590]))
_W9ou7.Name=(Tlu[9])({4,1,14,1,5},{(Tlu[8][591])},_FmyK)
_W9ou7.Parent=_aEdUp
if(((3665*3046+4)%47)==0x17)then end
local Yprq=WAk(_W9ou7,St7,jkf9t)
if(((3667*3070+2)%26)==0x10)then end
local UtzvJ=_Icd2[_FmyK]
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xfced) end
if UtzvJ then
pcall(UtzvJ,Yprq,St7,jkf9t)
end
if(((1371*2186+6)%46)>=0x2e)then end
Hz9w0[_FmyK]=_W9ou7
end
end
local function fTO()
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x3196) end
local _WSq2={}
for evrVa in pairs(Hz9w0)do
table.insert(_WSq2,evrVa)
end
if(((1036*1519+6)%67)>=0x43)then end
if#_WSq2==(0x62-0x62)then
return(Tlu[8][592])
end
table.sort(_WSq2)
return table.concat(_WSq2,(Tlu[8][593]))
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xd420) end
local zH0fW=n1ve:Tab({
Title=(Tlu[8][594]),
Icon=(Tlu[8][595]),
})
if(((1550*1491+3)%67)==0x3e)then end
local _wWotM=nil
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x4a6a) end
local function t8a()
if next(Hz9w0)==nil then return end
if(((2089*3968+3)%26)>=0x1a)then end
if _wWotM then
task.cancel(_wWotM)
end
_wWotM=task.delay((0.25*1.0),function()
_wWotM=nil
icSm()
end)
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x83f0) end
zH0fW:Dropdown({
Title=(Tlu[8][596]),
Desc="",
Values=TFUS,
Value=(Tlu[8][597]),
Callback=function(y6Jv)
oCxmQ=y6Jv
end,
})
zH0fW:Slider({
Title=(Tlu[8][598]),
Desc=(Tlu[8][599]),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=(0x3*0x1+0x1),Default=(0x5-0x4)},
Callback=function(uc49)
_oSj.RangeMultiplier=uc49
t8a()
end,
})
zH0fW:Slider({
Title=(Tlu[8][600]),
Desc=(Tlu[8][601]),
Step=(0.1*1.0),
Value={Min=(0.2+0x0),Max=(0x1ab-0x1a6),Default=(0x256-0x255)},
Callback=function(_MXG)
_oSj.SizeMultiplier=_MXG
t8a()
end,
})
if(((3420*2348+1)%69)==0x2c)then end
zH0fW:Button({
Title=(Tlu[8][602]),
Desc="",
Callback=function()
if qsJj(oCxmQ)then
_g5he:Notify({
Title=(Tlu[8][603]),
Content=(Tlu[8][604])..fTO(),
Icon=(Tlu[8][605]),
Duration=((4+0x83)-0x83),
})
end
end,
})
zH0fW:Button({
Title=(Tlu[8][606]),
Desc=(Tlu[8][607]),
Callback=function()
if Lve8(oCxmQ)then
_g5he:Notify({
Title=(Tlu[8][608]),
Content=(Tlu[8][609])..oCxmQ..(Tlu[8][610])..fTO(),
Icon=(Tlu[8][611]),
Duration=(0x3*0x1+0x1),
})
else
_g5he:Notify({
Title=(Tlu[8][612]),
Content=(Tlu[8][613]),
Icon=(Tlu[8][614]),
Duration=(0x12-0xf),
})
end
end,
})
zH0fW:Button({
Title=(Tlu[8][615]),
Desc=(Tlu[8][616]),
Callback=function()
df8()
_AHGR={}
_g5he:Notify({
Title=(Tlu[8][617]),
Content=(Tlu[8][618]),
Icon=(Tlu[8][619]),
Duration=(0x2e5-0x2e2),
})
end,
})
bV0.CharacterRemoving:Connect(function()
_AHGR={}
for qNOj in pairs(Hz9w0)do
table.insert(_AHGR,qNOj)
end
Hz9w0={}
end)
if(((1298*2547+6)%38)==0x22)then end
bV0.CharacterAdded:Connect(function()
task.wait((1.2+0x1-0x1))
Hz9w0={}
for _Yeg,F32 in ipairs(_AHGR)do
qsJj(F32)
end
_AHGR={}
end)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x3755) end
local _uVIqp=n1ve:Tab({
Title=(Tlu[8][620]),
Icon=(Tlu[8][621]),
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xc2e0) end
local _uVIqp=_uVIqp:Section({Title=(Tlu[8][622]),Opened=((not(0x1==0x0)))})
if(((458*3871+2)%93)==0x29)then end
local _qede6=game:GetService((Tlu[8][623]))
if(((3573*636+6)%74)==0x27)then end
local _XhYtC=game:GetService((Tlu[8][624]))
if Tlu[6](Tlu[10][2])~=7888136 then error(0xf338) end
local a24=game:GetService((Tlu[8][625]))
local _waMKU=game:GetService((Tlu[8][626]))
local Rusa8=_XhYtC.LocalPlayer
local _sPN=""
local bHL=nil
local function _SjN8J(_YotAs,XsWjx,dsrvJ)
pcall(function()
game:GetService((Tlu[8][627])):SetCore((Tlu[8][628]),{
Title=_YotAs,
Text=XsWjx,
Duration=dsrvJ or((3+0x22e)-0x22e),
})
end)
end
if(((1818*3159+2)%12)==0x5)then end
local function _jbV(dp5Z)
local j7n,f7GM=pcall(function()
return game:HttpGet((Tlu[8][629])..dp5Z,((not(0x1==0x0))))
end)
if(((3933*2181+3)%80)>=0x50)then end
if j7n then
local _IAIr=_qede6:JSONDecode(f7GM)
if(((2375*1066+4)%78)>=0x4e)then end
if _IAIr and _IAIr.data and#_IAIr.data>(0x118-0x118)then
return _IAIr.data[((1+0x1aa)-0x1aa)].id,_IAIr.data[(0x56-0x55)].name,_IAIr.data[(0x2e5-0x2e4)].displayName
end
end
return nil,nil,nil
end
local function _M8a(HCj,_haD)
local _wcAG=_XhYtC:GetCharacterAppearanceAsync(_haD)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x33f4) end
for _e5GQ,_Y2eo6 in pairs(HCj:GetChildren())do
if _Y2eo6:IsA((Tlu[8][630]))or _Y2eo6:IsA((Tlu[8][631]))or _Y2eo6:IsA((Tlu[8][632]))or _Y2eo6:IsA((Tlu[8][633]))then
_Y2eo6:Destroy()
end
end
if(((708*1304+6)%86)==0x49)then end
for VA8O,_l7h in pairs(_wcAG:GetChildren())do
if _l7h:IsA((Tlu[8][634]))or _l7h:IsA((Tlu[8][635]))or _l7h:IsA((Tlu[8][636]))then
_l7h.Parent=HCj
elseif _l7h:IsA((Tlu[8][637]))then
HCj.Humanoid:AddAccessory(_l7h)
end
end
if _wcAG:FindFirstChild((Tlu[8][638]))then
if HCj:WaitForChild((Tlu[8][639])):FindFirstChild((Tlu[8][640]))then
HCj.Head.face:Destroy()
end
_wcAG.face.Parent=HCj.Head
else
if(((2876*2343+5)%20)>=0x14)then end
if HCj:WaitForChild((Tlu[8][641])):FindFirstChild((Tlu[8][642]))then
HCj.Head.face:Destroy()
end
if(((1816*2099+4)%63)>=0x3f)then end
local _beb7=Instance.new((Tlu[8][643]))
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xf182) end
_beb7.Face=(Tlu[8][644])
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x7c85) end
_beb7.Name=(Tlu[8][645])
_beb7.Texture=(Tlu[8][646])
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xd59a) end
_beb7.Transparency=(0x2d0-0x2d0)
_beb7.Parent=HCj.Head
end
local WdT=HCj.Parent
if Tlu[6](Tlu[10][2])~=7888136 then error(0xcf5c) end
HCj.Parent=nil
if(((2226*1885+4)%20)==0xc)then end
HCj.Parent=WdT
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xca76) end
local function MFzW(JIr55,_cRQ2Z)
local mjIf1=Rusa8:FindFirstChild((Tlu[8][647]))
if not mjIf1 then return end
local HCrsG=mjIf1:FindFirstChild((Tlu[8][648]))
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x3580) end
if not HCrsG then return end
local lok=HCrsG:FindFirstChild((Tlu[8][649]))
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xbbe0) end
if not lok then return end
local XZoZ=lok:FindFirstChild((Tlu[8][650]))
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x4bd1) end
if not XZoZ then return end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xbc08) end
local _rUy=XZoZ:FindFirstChild((Tlu[8][651]))
if not _rUy then return end
local _GVlVW=_rUy:FindFirstChild(JIr55)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x7b35) end
if _GVlVW and _GVlVW:FindFirstChild((Tlu[8][652]))and _GVlVW.PlayerInfo:FindFirstChild((Tlu[8][653]))then
_GVlVW.PlayerInfo.Username.Text=_cRQ2Z
end
end
local _Mlyz,FWhv,_byCqC,ptF,_fhj,weee
do
local X9h=24252
while X9h~=20805 do
if X9h==24252 then
_Mlyz=((0x0==0x1))
X9h=15392
elseif X9h==15392 then
FWhv=(0x12d-0x12b)
X9h=15628
elseif X9h==15628 then
_byCqC={}
X9h=19720
elseif X9h==19720 then
ptF=nil
X9h=20238
elseif X9h==20238 then
_fhj=nil
X9h=25922
elseif X9h==25922 then
weee=nil
X9h=20805
else
X9h=20805
end
end
end
local function _tNZ(RowZg)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xc126) end
if not RowZg or RowZg==""or#RowZg<(0x2*0x1+0x0)then
return nil
end
if _byCqC[RowZg]then
return _byCqC[RowZg]
end
local _qke,_XF9D=pcall(function()
local dlLy=(Tlu[8][654]).._qede6:UrlEncode(RowZg)
local IfS2b=game:HttpGet(dlLy)
local _EU0f=_qede6:JSONDecode(IfS2b)
if _EU0f and _EU0f[(0x12f-0x12e)]and _EU0f[(0x29e-0x29d)][(0x258-0x257)]and _EU0f[(0x375-0x374)][(0x355-0x354)][(0x14-0x13)]then
return _EU0f[(0x2c3-0x2c2)][(0xb0-0xaf)][(0xe-0xd)]
end
return nil
end)
if _qke and _XF9D then
_byCqC[RowZg]=_XF9D
return _XF9D
end
if(((3828*154+3)%31)>=0x1f)then end
return nil
end
if(((990*1311+4)%60)==0x7)then end
local function _Daou5(TdB)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x8974) end
if not TdB or TdB==""then
return((0x0==0x1))
end
local upIzP=(0x121-0x121)
local gr2L2=(0x187-0x187)
for qO2 in TdB:gmatch((Tlu[8][655]))do
local _TdHa4=string.byte(qO2)
if _TdHa4 then
gr2L2=(Tlu[9])({14,1,4,1,13},{(0x23-0x22)},gr2L2)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x2345) end
if(_TdHa4>=(0x26*0x1+0x1b)and _TdHa4<=(0x384-0x32a))or(_TdHa4>=(0x24*0x2+0x19)and _TdHa4<=(0x1034-0xfba))then
upIzP=(Tlu[9])({14,1,4,1,13},{(0x1e0-0x1df)},upIzP)
end
end
end
if gr2L2==(0x2c4-0x2c4)then
return(((0x1-0x1)==0x2))
end
return(Tlu[9])({14,1,14,2,16,4,1,2},{(0.5*1.0)},upIzP,gr2L2)
end
local function zcsmB(fQgK)
if(((3594*2812+2)%52)>=0x34)then end
if not _Mlyz then
return
end
if not fQgK:IsA((Tlu[8][656]))and not fQgK:IsA((Tlu[8][657]))and not fQgK:IsA((Tlu[8][658]))then
return
end
if(((305*1636+5)%82)==0x2c)then end
local _RJ7=fQgK.Text
if Tlu[6](Tlu[10][2])~=7888136 then error(0xc0b7) end
if not _RJ7 or _RJ7==""then
return
end
if not _Daou5(_RJ7)then
return
end
local fcz=_tNZ(_RJ7)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x9a48) end
if fcz and fcz~=_RJ7 then
fQgK.Text=fcz
end
end
if(((2854*738+3)%13)>=0xd)then end
local function zdaL(R2ex)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x8340) end
if not _Mlyz then
return
end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xda12) end
for FhX,I4f in pairs(R2ex:GetDescendants())do
if I4f:IsA((Tlu[8][659]))or I4f:IsA((Tlu[8][660]))or I4f:IsA((Tlu[8][661]))then
task.spawn(function()
zcsmB(I4f)
end)
end
end
end
local function _UnXce(TDa2)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xbe88) end
if not _Mlyz then
return
end
if(((148*1476+6)%82)==0x48)then end
if TDa2:IsA((Tlu[8][662]))or TDa2:IsA((Tlu[8][663]))or TDa2:IsA((Tlu[8][664]))then
task.delay((0.1+0x1-0x1),function()
zcsmB(TDa2)
end)
end
end
local function cGo()
if(((1933*3603+2)%35)==0x5)then end
if _fhj then
_fhj:Disconnect()
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xdf6f) end
if weee then
weee:Disconnect()
end
if ptF then
ptF:Disconnect()
end
local brHEi=Rusa8:WaitForChild((Tlu[8][665]))
if(((2395*1830+2)%79)==0xc)then end
_fhj=brHEi.DescendantAdded:Connect(_UnXce)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xc3f8) end
weee=_waMKU.DescendantAdded:Connect(_UnXce)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x73b7) end
local JhuN=tick()
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x108b) end
local _l3OOQ=(Tlu[9])({4,1,14,1,16},{(0x13-0x12)},FWhv)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x81d8) end
ptF=a24.Heartbeat:Connect(function()
if not _Mlyz then
return
end
local oTGpw=tick()
if oTGpw-JhuN>=_l3OOQ then
JhuN=oTGpw
task.spawn(function()
zdaL(brHEi)
end)
pcall(function()
for ynV,_fc5 in pairs(_waMKU:GetChildren())do
if _fc5:IsA((Tlu[8][666]))then
task.spawn(function()
zdaL(_fc5)
end)
end
end
end)
end
end)
zdaL(brHEi)
if(((268*1728+5)%31)>=0x1f)then end
pcall(function()
for z0B,P3cLy in pairs(_waMKU:GetChildren())do
if P3cLy:IsA((Tlu[8][667]))then
zdaL(P3cLy)
end
end
end)
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xe9f3) end
local function zzSZ2()
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xc198) end
if _fhj then
_fhj:Disconnect()
if(((2535*1529+6)%35)==0x3)then end
_fhj=nil
end
if weee then
weee:Disconnect()
if(((2515*2201+2)%62)==0x24)then end
weee=nil
end
if ptF then
ptF:Disconnect()
ptF=nil
end
end
local function OeemS()
local YrIz={}
if(((3699*1955+1)%63)==0x28)then end
for _aoxjj,Yl3 in ipairs(_XhYtC:GetPlayers())do
if Yl3~=Rusa8 then
table.insert(YrIz,Yl3.Name)
end
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x17f3) end
return YrIz
end
_uVIqp:Input({
Title=(Tlu[8][668]),
Desc=(Tlu[8][669]),
Value="",
Placeholder=(Tlu[8][670]),
Callback=function(_C1pXQ)
_sPN=_C1pXQ
end,
})
_uVIqp:Button({
Title=(Tlu[8][671]),
Callback=function()
local UAZu=_sPN
if UAZu==""then
return
end
pcall(function()
local IIcUO,_ofNFU,lo2OK=_jbV(UAZu)
if not IIcUO then
return
end
if not Rusa8.Character then
Rusa8.CharacterAdded:Wait()
end
repeat task.wait()until Rusa8.Character and Rusa8.Character:FindFirstChild((Tlu[8][672]))
Rusa8.Name=_ofNFU
Rusa8.UserId=IIcUO
Rusa8.CharacterAppearanceId=IIcUO
Rusa8.DisplayName=lo2OK
Rusa8.Character.Name=_ofNFU
if Rusa8.Character:FindFirstChild((Tlu[8][673]))then
Rusa8.Character.Humanoid.DisplayName=lo2OK
end
_M8a(Rusa8.Character,IIcUO)
MFzW(Rusa8.Name,lo2OK)
Rusa8.CharacterAdded:Connect(function(GxG)
task.wait((0.5+0x1-0x1))
if GxG and GxG:FindFirstChild((Tlu[8][674]))then
GxG.Name=_ofNFU
if GxG:FindFirstChild((Tlu[8][675]))then
GxG.Humanoid.DisplayName=lo2OK
end
_M8a(GxG,IIcUO)
end
end)
end)
end,
})
if(((2990*2987+3)%70)>=0x46)then end
local _AtW=_uVIqp:Dropdown({
Title=(Tlu[8][676]),
Values=OeemS(),
Value="",
Callback=function(Rny)
bHL=Rny
end,
})
_uVIqp:Button({
Title=(Tlu[8][677]),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(OeemS())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(OeemS())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(OeemS())
end
end)
end,
})
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xc0e5) end
_uVIqp:Button({
Title=(Tlu[8][678]),
Callback=function()
local Jxwd=_sPN
if Jxwd==""then
return
end
if not bHL then
return
end
local M5Wc=_XhYtC:FindFirstChild(bHL)
if not M5Wc then
return
end
local xFH=M5Wc.Character
if not xFH or not xFH:FindFirstChild((Tlu[8][679]))then
return
end
pcall(function()
local q6PzT,hm9Wn,tub=_jbV(Jxwd)
if not q6PzT then
return
end
_M8a(xFH,q6PzT)
xFH.Name=hm9Wn
if xFH:FindFirstChild((Tlu[8][680]))then
xFH.Humanoid.DisplayName=tub
end
MFzW(bHL,tub)
end)
end,
})
local _XhYtC,a24,Rusa8
do
local _oKt=18510
while _oKt~=32688 do
if _oKt==18510 then
_XhYtC=game:GetService((Tlu[8][681]))
_oKt=10743
elseif _oKt==10743 then
a24=game:GetService((Tlu[8][682]))
_oKt=20365
elseif _oKt==20365 then
Rusa8=_XhYtC.LocalPlayer
_oKt=32688
else
_oKt=32688
end
end
end
local HTfi=game:GetService((Tlu[8][683]))
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xde30) end
if type(gethui)==(Tlu[8][684])then
local nF1,_n309K=pcall(gethui)
if(((3975*2953+2)%71)==0x2c)then end
if nF1 and _n309K then HTfi=_n309K end
end
local _UqvHS,_pjBG,_Fc7,_u8cf,oPTI,eQc,TfUz3,ANzL,FgEz
do
local vUACD=27633
while vUACD~=27504 do
if vUACD==27633 then
_UqvHS=Instance.new((Tlu[8][685]))
vUACD=32308
elseif vUACD==32308 then
_UqvHS.Name=(Tlu[8][686])
vUACD=19634
elseif vUACD==19634 then
_UqvHS.ResetOnSpawn=((not(0x0==0x0)))
vUACD=28643
elseif vUACD==28643 then
_UqvHS.IgnoreGuiInset=(((2-1)==0x1))
vUACD=21624
elseif vUACD==21624 then
_UqvHS.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
vUACD=13520
elseif vUACD==13520 then
_UqvHS.DisplayOrder=(0xa*0x63+0x9)
vUACD=23030
elseif vUACD==23030 then
_UqvHS.Parent=HTfi
vUACD=22670
elseif vUACD==22670 then
_pjBG=((0x0==0x1))
vUACD=19967
elseif vUACD==19967 then
_Fc7=(((0x1-0x1)==0x2))
vUACD=16501
elseif vUACD==16501 then
_u8cf=((not(0x0==0x0)))
vUACD=24912
elseif vUACD==24912 then
oPTI=((not(0x0==0x0)))
vUACD=14405
elseif vUACD==14405 then
eQc=((2<1))
vUACD=17087
elseif vUACD==17087 then
TfUz3=((2<1))
vUACD=8448
elseif vUACD==8448 then
ANzL=(((0x1+0x0)==0x1))
vUACD=8428
elseif vUACD==8428 then
FgEz={}
vUACD=27504
else
vUACD=27504
end
end
end
local function xI2(OZs)
if not ANzL then return(((1+1)==0x1))end
if OZs==Rusa8 then return(((2-1)==0x1))end
if Rusa8.Team==nil then return(((0x1-0x1)==0x2))end
if OZs.Team==nil then return((2<1))end
return OZs.TeamColor==Rusa8.TeamColor
end
local function ySOTl(rQzD,Gxprx,voX)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x455a) end
local _EbN=Gxprx.HumConn and Gxprx.HumConn.Hum or nil
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xc4c6) end
if Gxprx.HumConn then
pcall(function()
Gxprx.HumConn.Conn:Disconnect()
end)
if(((2378*2520+3)%22)>=0x16)then end
Gxprx.HumConn=nil
end
local PZ6=voX:FindFirstChildOfClass((Tlu[8][687]))
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x8879) end
if not PZ6 then return end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xb128) end
Gxprx.HP=PZ6.Health
if(((3460*1949+2)%63)==0x30)then end
Gxprx.MaxHP=PZ6.MaxHealth
local lX4C=PZ6.HealthChanged:Connect(function(mZGn)
Gxprx.HP=mZGn
Gxprx.MaxHP=PZ6.MaxHealth
end)
if(((1194*271+5)%87)>=0x57)then end
Gxprx.HumConn={Conn=lX4C,Hum=PZ6}
end
local function _r6b(HhYlP)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x31be) end
local _OlcgZ=Instance.new((Tlu[8][688]))
_OlcgZ.Name=HhYlP.Name
if(((28*872+3)%95)==0x5a)then end
_OlcgZ.BackgroundTransparency=(0x382-0x381)
_OlcgZ.Size=UDim2.fromScale((0x156-0x155),(0x27-0x26))
if(((1820*3256+6)%94)==0x44)then end
_OlcgZ.Visible=((2<1))
if(((1596*2616+2)%13)==0x5)then end
_OlcgZ.Parent=_UqvHS
if Tlu[6](Tlu[10][2])~=7888136 then error(0xad06) end
local MAQJo=Instance.new((Tlu[8][689]))
if(((3500*2753+5)%41)==0xa)then end
MAQJo.Name=(Tlu[8][690])
MAQJo.BackgroundTransparency=(0x2fd-0x2fc)
if(((942*2607+6)%72)==0x2c)then end
MAQJo.BorderSizePixel=((0+0x105)-0x105)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x7a4d) end
MAQJo.Visible=((2<1))
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x8a6a) end
MAQJo.Parent=_OlcgZ
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x87f1) end
local EEPE=Instance.new((Tlu[8][691]))
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xac9d) end
EEPE.Color=Color3.fromRGB((0x403-0x304),(0x28*0x6+0xf),(0x26*0x2+0xb3))
EEPE.Thickness=(0x213-0x212)
EEPE.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
EEPE.Parent=MAQJo
if(((172*909+4)%43)==0x16)then end
local xIvlR=Instance.new((Tlu[8][692]))
if(((1641*2178+3)%33)>=0x21)then end
xIvlR.Name=(Tlu[8][693])
xIvlR.BackgroundTransparency=(0x234-0x233)
xIvlR.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0x1d8-0x1d7))
if Tlu[6](Tlu[10][2])~=7888136 then error(0xc88e) end
xIvlR.Size=UDim2.fromOffset((0x5b*0x2+0x26),(0x29-0x19))
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xe2f3) end
xIvlR.Font=Enum.Font.GothamBold
xIvlR.TextSize=((13+0x259)-0x259)
xIvlR.TextColor3=Color3.fromRGB((0x1ee1-0x1de2),(0xcf3-0xbf4),(0x447-0x348))
xIvlR.TextStrokeTransparency=(0.3+0x0)
xIvlR.TextStrokeColor3=Color3.fromRGB((0x34d-0x34d),(0xfb-0xfb),((0+0x161)-0x161))
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xeb68) end
xIvlR.Text=HhYlP.Name
xIvlR.Visible=((not(0x0==0x0)))
if(((1437*1427+2)%94)==0x23)then end
xIvlR.Parent=_OlcgZ
if(((1607*720+3)%12)>=0xc)then end
local _Ha2=Instance.new((Tlu[8][694]))
_Ha2.Name=(Tlu[8][695])
_Ha2.BackgroundColor3=Color3.fromRGB(((30+0x282)-0x282),(0x4*0x7+0x2),(0x3*0x2+0x18))
if(((2017*2953+2)%34)==0x3)then end
_Ha2.BackgroundTransparency=(0.3*1.0)
if(((2995*1069+3)%44)==0x19)then end
_Ha2.BorderSizePixel=((0+0x2f8)-0x2f8)
_Ha2.Visible=((not(0x0==0x0)))
_Ha2.ClipsDescendants=(((2-1)==0x1))
if(((3405*1062+1)%33)==0x7)then end
_Ha2.Parent=_OlcgZ
if(((1306*2289+6)%32)==0xf)then end
local eVc=Instance.new((Tlu[8][696]))
eVc.Name=(Tlu[8][697])
eVc.BackgroundColor3=Color3.fromRGB(((0+0x2f)-0x2f),(0x12ed-0x11ee),(0x15-0x15))
if(((3891*3874+3)%61)>=0x3d)then end
eVc.BorderSizePixel=(0x3b-0x3b)
eVc.AnchorPoint=Vector2.new((0xf7-0xf7),(0xde-0xde))
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xc738) end
eVc.Position=UDim2.fromOffset(((0+0x100)-0x100),((0+0x1b2)-0x1b2))
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xdc78) end
eVc.Size=UDim2.fromOffset((0x12c-0x12c),(0x224-0x224))
if Tlu[6](Tlu[10][2])~=7888136 then error(0x111d) end
eVc.Parent=_Ha2
local xfrB4=Instance.new((Tlu[8][698]))
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x989a) end
xfrB4.Name=(Tlu[8][699])
if(((3223*1848+6)%39)>=0x27)then end
xfrB4.BackgroundColor3=Color3.fromRGB((0x1a*0x9+0x15),(0x15ea-0x14eb),((255+0x12)-0x12))
xfrB4.BackgroundTransparency=(0.35+0x1-0x1)
xfrB4.BorderSizePixel=((0+0x2ee)-0x2ee)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x75bc) end
xfrB4.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5+0x1-0x1))
xfrB4.Size=UDim2.fromOffset((0x15-0x14),((1+0x2b7)-0x2b7))
xfrB4.Visible=((0x0==0x1))
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x9de9) end
xfrB4.Parent=_OlcgZ
if(((1880*3347+3)%29)==0xc)then end
local zyIDM={
Holder=_OlcgZ,
Box=MAQJo,
NameLbl=xIvlR,
HpBg=_Ha2,
HpFill=eVc,
Tracer=xfrB4,
Highlight=nil,
HumConn=nil,
HP=(0x0-0x0),
MaxHP=(0x24b-0x24b),
LastChar=nil,
}
HhYlP.CharacterAdded:Connect(function(_NS9)
task.wait((0.1+0x1-0x1))
if FgEz[HhYlP]==zyIDM then
ySOTl(HhYlP,zyIDM,_NS9)
zyIDM.LastChar=_NS9
end
end)
HhYlP.CharacterRemoving:Connect(function()
if FgEz[HhYlP]==zyIDM then
if zyIDM.HumConn then
pcall(function()
zyIDM.HumConn.Conn:Disconnect()
end)
zyIDM.HumConn=nil
end
zyIDM.HP=(0x30e-0x30e)
zyIDM.MaxHP=((0+0x34f)-0x34f)
zyIDM.LastChar=nil
end
end)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x7f2c) end
task.spawn(function()
if HhYlP.Character and FgEz[HhYlP]==zyIDM then
ySOTl(HhYlP,zyIDM,HhYlP.Character)
zyIDM.LastChar=HhYlP.Character
end
end)
return zyIDM
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xa063) end
local function _jEA5s(i4vl)
if not i4vl or not i4vl.Holder then return end
i4vl.Holder.Visible=((2<1))
if(((3072*1262+4)%92)>=0x5c)then end
i4vl.Box.Visible=(((1+1)==0x1))
i4vl.NameLbl.Visible=((not(0x0==0x0)))
i4vl.HpBg.Visible=(((1+1)==0x1))
i4vl.Tracer.Visible=((0x0==0x1))
if(((2777*1603+1)%44)==0x2b)then end
if i4vl.Highlight then
i4vl.Highlight.Enabled=((0x0==0x1))
end
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x41cf) end
local function YZoB2(_VGO)
if _VGO.Highlight then
pcall(function()
_VGO.Highlight:Destroy()
end)
if(((3380*1842+4)%78)>=0x4e)then end
_VGO.Highlight=nil
end
end
local function _hObN(Ggv)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xb8f3) end
if Ggv==Rusa8 or FgEz[Ggv]then return end
FgEz[Ggv]=_r6b(Ggv)
end
local function t9E(_Yxyzd)
local xjXZ=FgEz[_Yxyzd]
if not xjXZ then return end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x97d5) end
YZoB2(xjXZ)
if(((1240*2630+5)%54)>=0x36)then end
if xjXZ.HumConn then
pcall(function()
xjXZ.HumConn.Conn:Disconnect()
end)
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x180a) end
pcall(function()
xjXZ.Holder:Destroy()
end)
FgEz[_Yxyzd]=nil
end
for _Al1U,_NyOMX in ipairs(_XhYtC:GetPlayers())do
_hObN(_NyOMX)
end
if(((2792*3875+1)%64)==0x2c)then end
_XhYtC.PlayerAdded:Connect(_hObN)
if(((280*2226+5)%56)>=0x38)then end
_XhYtC.PlayerRemoving:Connect(t9E)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x792c) end
a24.RenderStepped:Connect(function()
if not _pjBG then return end
local _L0gQ=workspace.CurrentCamera
if not _L0gQ then return end
for z7aSn,_RFk in pairs(FgEz)do
if z7aSn==Rusa8 or xI2(z7aSn)then
_jEA5s(_RFk)
continue
end
local _Zj1=z7aSn.Character
if not _Zj1 or not _Zj1.Parent then
_jEA5s(_RFk)
continue
end
local _q98P=_Zj1:FindFirstChild((Tlu[8][700]))
local _DaETT=_Zj1:FindFirstChild((Tlu[8][701]))
if not _q98P or not _DaETT then
_jEA5s(_RFk)
continue
end
if _RFk.LastChar~=_Zj1 then
ySOTl(z7aSn,_RFk,_Zj1)
_RFk.LastChar=_Zj1
end
local XTk9,_e7IEM,yZbf=pcall(function()
return _L0gQ:WorldToViewportPoint(_q98P.Position+Vector3.new((0x29-0x29),(0.8+0x1-0x1),(0x18a-0x18a)))
end)
local Gl78,na6E,scGpn=pcall(function()
return _L0gQ:WorldToViewportPoint(_DaETT.Position-Vector3.new(((0+0x2b1)-0x2b1),(3.0+0x0),((0+0x2a2)-0x2a2)))
end)
if not XTk9 or not Gl78 or not yZbf or not scGpn or _e7IEM.Z<=(0x0-0x0)or na6E.Z<=(0x353-0x353)then
_jEA5s(_RFk)
continue
end
local _QqOOR=math.abs(na6E.Y-_e7IEM.Y)
local B7b=(Tlu[9])({14,1,4,1,8},{(0.6*1.0)},_QqOOR)
local Sza=_e7IEM.X-B7b*(0.5+0x1-0x1)
local C4B4h=_e7IEM.Y
local HXxG=(_L0gQ.CFrame.Position-_DaETT.Position).Magnitude
if not _RFk.Holder or _RFk.Holder.Parent==nil then
FgEz[z7aSn]=_r6b(z7aSn)
_RFk=FgEz[z7aSn]
end
_RFk.Holder.Visible=((not(0x1==0x0)))
if _u8cf then
_RFk.Box.Visible=((1<2))
_RFk.Box.Position=UDim2.fromOffset(Sza,C4B4h)
_RFk.Box.Size=UDim2.fromOffset(B7b,_QqOOR)
else
_RFk.Box.Visible=((0x0==0x1))
end
if oPTI then
_RFk.NameLbl.Visible=(((0x1+0x0)==0x1))
_RFk.NameLbl.Position=UDim2.fromOffset(_e7IEM.X,C4B4h-(0xb2-0xaf))
_RFk.NameLbl.Text=string.format((Tlu[8][702]),z7aSn.Name,math.floor(HXxG+(0.5+0x1-0x1)))
else
_RFk.NameLbl.Visible=(((0x1-0x1)==0x2))
end
if eQc then
local jdE3=_RFk.HP or((0+0x199)-0x199)
local _FnrA=_RFk.MaxHP or(0x0-0x0)
if _FnrA<=(0x15e-0x15e)then
local gEai=_Zj1:FindFirstChildOfClass((Tlu[8][703]))
if gEai then
jdE3=gEai.Health
_FnrA=gEai.MaxHealth
end
end
if _FnrA<=((0+0x47)-0x47)then _FnrA=(0x113-0xaf)end
local jOQF=(Tlu[9])({14,1,14,2,16},{},jdE3,_FnrA)
jOQF=math.clamp(jOQF,(0x0-0x0),(0x72-0x71))
local _NOsT2=(0x3*0x1+0x1)
local Sp4=_QqOOR
local rbVX=(Tlu[9])({14,1,14,2,13,4,1,13},{(0x2df-0x2da)},Sza,B7b)
local V13Q=C4B4h
_RFk.HpBg.Visible=(((0x1+0x0)==0x1))
_RFk.HpBg.Position=UDim2.fromOffset(rbVX,V13Q)
_RFk.HpBg.Size=UDim2.fromOffset(_NOsT2,Sp4)
local _QCkVk=math.floor(Sp4*jOQF)
if _QCkVk<(0x1b8-0x1b7)then _QCkVk=(0xd-0xc)end
if _QCkVk>Sp4 then _QCkVk=Sp4 end
_RFk.HpFill.Position=UDim2.fromOffset((0x64-0x64),Sp4-_QCkVk)
_RFk.HpFill.Size=UDim2.fromOffset(_NOsT2,_QCkVk)
if jOQF>(0.5+0x0)then
_RFk.HpFill.BackgroundColor3=Color3.fromRGB((0x68-0x68),(0xf*0x2+0xe1),(0x0-0x0))
elseif jOQF>(0.25+0x1-0x1)then
_RFk.HpFill.BackgroundColor3=Color3.fromRGB(((255+0x2dd)-0x2dd),(0x11*0xf+0x0),(0x0-0x0))
else
_RFk.HpFill.BackgroundColor3=Color3.fromRGB((0x25*0x6+0x21),(0x130-0x130),(0x0-0x0))
end
else
_RFk.HpBg.Visible=(((1+1)==0x1))
end
if _Fc7 then
local _pZFD=Vector2.new(_L0gQ.ViewportSize.X/(0x19f-0x19d),_L0gQ.ViewportSize.Y)
local pWQr=Vector2.new(_e7IEM.X,_e7IEM.Y)
local _Xh8Cw=(Tlu[9])({14,1,14,2,11},{},pWQr,_pZFD)
local _hIaY=_Xh8Cw.Magnitude
local y6rP=(Tlu[9])({14,1,14,2,4,1,8,13},{(0.5+0x0)},_pZFD,_Xh8Cw)
_RFk.Tracer.Visible=((1<2))
_RFk.Tracer.Position=UDim2.fromOffset(y6rP.X,y6rP.Y)
_RFk.Tracer.Size=UDim2.fromOffset(math.max(_hIaY,(0x188-0x187)),(0x27c-0x27b))
_RFk.Tracer.Rotation=math.deg(math.atan2(_Xh8Cw.Y,_Xh8Cw.X))
else
_RFk.Tracer.Visible=(((1+1)==0x1))
end
local dy3=_RFk.Highlight
if dy3 and dy3.Parent~=_Zj1 then
YZoB2(_RFk)
dy3=nil
end
if TfUz3 then
if not dy3 or not dy3.Parent then
dy3=Instance.new((Tlu[8][704]))
dy3.Name=(Tlu[8][705])
dy3.Adornee=_Zj1
dy3.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
dy3.FillColor=Color3.fromRGB((0x1b7-0x1b7),(0x19e6-0x193c),(0x27*0x6+0x15))
dy3.FillTransparency=(0.5+0x0)
dy3.OutlineColor=Color3.fromRGB((0x6*0x2a+0x3),(0x2e*0x2+0xa3),(0x79*0x2+0xd))
dy3.OutlineTransparency=(0x162-0x162)
dy3.Enabled=((0x0==0x0))
dy3.Parent=_Zj1
_RFk.Highlight=dy3
else
dy3.Enabled=((0x0==0x0))
end
elseif dy3 then
dy3.Enabled=((2<1))
end
end
end)
local fpmW=n1ve:Tab({
Title=(Tlu[8][706]),
Icon=(Tlu[8][707]),
})
if(((427*874+6)%64)>=0x40)then end
local fpmW=fpmW:Section({Title=(Tlu[8][708]),Opened=((1<2))})
fpmW:Toggle({
Title=(Tlu[8][709]),
Value=(((0x1-0x1)==0x2)),
Callback=function(rgv5)
_pjBG=rgv5
if not rgv5 then
for tZiY5,_QN4 in pairs(FgEz)do
YZoB2(_QN4)
_jEA5s(_QN4)
end
end
end,
})
fpmW:Toggle({
Title=(Tlu[8][710]),
Value=(((0x1-0x1)==0x2)),
Callback=function(aPqLx)
_Fc7=aPqLx
if not aPqLx then
for AHrJd,_OAZ in pairs(FgEz)do
_OAZ.Tracer.Visible=((not(0x0==0x0)))
end
end
end,
})
fpmW:Toggle({
Title=(Tlu[8][711]),
Value=(((0x1-0x1)==0x2)),
Callback=function(l2ZC)
_u8cf=l2ZC
if not l2ZC then
for OsD,_lt11m in pairs(FgEz)do
_lt11m.Box.Visible=(((1+1)==0x1))
end
end
end,
})
fpmW:Toggle({
Title=(Tlu[8][712]),
Value=((0x0==0x1)),
Callback=function(_FDWDm)
oPTI=_FDWDm
if not _FDWDm then
for OAXeV,_Jrn in pairs(FgEz)do
_Jrn.NameLbl.Visible=((0x0==0x1))
end
end
end,
})
if(((2968*2877+2)%79)==0x27)then end
fpmW:Toggle({
Title=(Tlu[8][713]),
Value=(((1+1)==0x1)),
Callback=function(gcG)
eQc=gcG
if not gcG then
for HpogE,wsUtv in pairs(FgEz)do
wsUtv.HpBg.Visible=(((0x1-0x1)==0x2))
end
end
end,
})
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x9258) end
fpmW:Toggle({
Title=(Tlu[8][714]),
Value=((0x0==0x1)),
Callback=function(ha9)
TfUz3=ha9
if not ha9 then
for RjP1,ly9 in pairs(FgEz)do
YZoB2(ly9)
end
end
end,
})
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x67d2) end
fpmW:Toggle({
Title=(Tlu[8][715]),
Value=((0x0==0x0)),
Callback=function(_R7E)
ANzL=_R7E
if not _R7E then return end
for w0WPR,_iDC in pairs(FgEz)do
if xI2(w0WPR)then
_jEA5s(_iDC)
end
end
end,
})
local _XhYtC,a24,Rusa8,K9X
do
local _ppt
local _dqs=9263
while _dqs~=21548 do
if _dqs==9263 then
_XhYtC=game:GetService((Tlu[8][716]))
_dqs=28925
elseif _dqs==28925 then
a24=game:GetService((Tlu[8][717]))
_dqs=21788
elseif _dqs==21788 then
_ppt=game:GetService((Tlu[8][718]))
_dqs=17181
elseif _dqs==17181 then
Rusa8=_XhYtC.LocalPlayer
_dqs=26145
elseif _dqs==26145 then
K9X=workspace.CurrentCamera
_dqs=21548
else
_dqs=21548
end
end
end
workspace:GetPropertyChangedSignal((Tlu[8][719])):Connect(function()
if workspace.CurrentCamera then
K9X=workspace.CurrentCamera
end
end)
if(((1238*509+5)%68)==0x23)then end
local _gl3Sa={
Enabled=((not(0x0==0x0))),
VisCheck=(((2-1)==0x1)),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0xd0-0x3a),
Distance=(0x34*0x2+0x18c),
Speed=(0x2*0x2+0x1),
Priority=(Tlu[8][720]),
CircleColor=Color3.fromRGB((0x19*0xa+0x5),(0x189-0x157),(0x14*0x2+0xa)),
TargetPart=(Tlu[8][721]),
}
local dc966,_NbcVh
do
local WXEA,_TV3c7
local _vdTT=21227
while _vdTT~=25496 do
if _vdTT==21227 then
WXEA=Instance.new((Tlu[8][722]))
_vdTT=29991
elseif _vdTT==29991 then
WXEA.Name=(Tlu[8][723])
_vdTT=19940
elseif _vdTT==19940 then
WXEA.ResetOnSpawn=((not(0x0==0x0)))
_vdTT=14115
elseif _vdTT==14115 then
WXEA.IgnoreGuiInset=((not(0x1==0x0)))
_vdTT=14189
elseif _vdTT==14189 then
WXEA.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_vdTT=27701
elseif _vdTT==27701 then
WXEA.Parent=game.CoreGui
_vdTT=14167
elseif _vdTT==14167 then
dc966=Instance.new((Tlu[8][724]))
_vdTT=32722
elseif _vdTT==32722 then
dc966.Name=(Tlu[8][725])
_vdTT=9365
elseif _vdTT==9365 then
dc966.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
_vdTT=11085
elseif _vdTT==11085 then
dc966.Position=UDim2.new((0.5+0x0),((0+0x19a)-0x19a),(0.5+0x1-0x1),(0x36c-0x36c))
_vdTT=17528
elseif _vdTT==17528 then
dc966.Size=UDim2.new(((0+0x137)-0x137),_gl3Sa.FOV*((2+0x202)-0x202),(0x0-0x0),_gl3Sa.FOV*(0x26f-0x26d))
_vdTT=13389
elseif _vdTT==13389 then
dc966.BackgroundTransparency=(0x2f0-0x2ef)
_vdTT=16509
elseif _vdTT==16509 then
dc966.BorderSizePixel=((0+0x173)-0x173)
_vdTT=30358
elseif _vdTT==30358 then
dc966.Visible=((0x0==0x1))
_vdTT=11762
elseif _vdTT==11762 then
dc966.Parent=WXEA
_vdTT=12955
elseif _vdTT==12955 then
_TV3c7=Instance.new((Tlu[8][726]))
_vdTT=31489
elseif _vdTT==31489 then
_TV3c7.CornerRadius=UDim.new((0.5+0x0),(0x0-0x0))
_vdTT=12356
elseif _vdTT==12356 then
_TV3c7.Parent=dc966
_vdTT=21116
elseif _vdTT==21116 then
_NbcVh=Instance.new((Tlu[8][727]))
_vdTT=18968
elseif _vdTT==18968 then
_NbcVh.Thickness=(1.5+0x1-0x1)
_vdTT=21973
elseif _vdTT==21973 then
_NbcVh.Color=_gl3Sa.CircleColor
_vdTT=25633
elseif _vdTT==25633 then
_NbcVh.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_vdTT=9704
elseif _vdTT==9704 then
_NbcVh.Parent=dc966
_vdTT=25496
else
_vdTT=25496
end
end
end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x8b36) end
local function dIy()
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x738b) end
dc966.Size=UDim2.new((0x193-0x193),_gl3Sa.FOV*(0x1c-0x1a),((0+0x13c)-0x13c),_gl3Sa.FOV*(0x4e-0x4c))
_NbcVh.Color=_gl3Sa.CircleColor
end
local function IJPd(fGVd)
if Tlu[6](Tlu[10][2])~=7888136 then error(0x7cf3) end
if not _gl3Sa.TeamCheck then return(((0x1-0x1)==0x2))end
if fGVd==Rusa8 then return((0x0==0x0))end
if(((2107*902+4)%21)==0x3)then end
if Rusa8.Team==nil then return((2<1))end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x7f42) end
if fGVd.Team==nil then return((0x0==0x1))end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x7ae9) end
return fGVd.TeamColor==Rusa8.TeamColor
end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xd943) end
local function _ZZPh(fs3n)
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xa9a7) end
local lx8A=fs3n:FindFirstChild(_gl3Sa.TargetPart)
if Tlu[6](Tlu[10][2])~=7888136 then error(0xb5a6) end
if not lx8A then
lx8A=fs3n:FindFirstChild((Tlu[8][728]))
end
if(((2692*935+4)%67)==0x26)then end
if not lx8A then
lx8A=fs3n:FindFirstChild((Tlu[8][729]))
end
if(((1758*2535+5)%34)==0x1c)then end
return lx8A
end
local function GHK(fr33w)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xcd08) end
if not _gl3Sa.VisCheck then
return(((2-1)==0x1))
end
if(((3356*892+1)%71)==0x18)then end
local SRxuf=K9X.CFrame.Position
local _kHpeW=RaycastParams.new()
if(((3684*2905+1)%87)>=0x57)then end
_kHpeW.FilterType=Enum.RaycastFilterType.Exclude
if(((2214*3075+4)%38)>=0x26)then end
_kHpeW.FilterDescendantsInstances={Rusa8.Character,K9X}
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x79da) end
local _O30T3=workspace:Raycast(SRxuf,fr33w.Position-SRxuf,_kHpeW)
if _O30T3 and _O30T3.Instance then
return _O30T3.Instance:IsDescendantOf(fr33w.Parent)
end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x51eb) end
return((1<2))
end
local function ZQDKc()
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xe6e4) end
local _o6ztu=nil
local cyO=math.huge
local _h9bz=Vector2.new(K9X.ViewportSize.X/((2+0xc7)-0xc7),K9X.ViewportSize.Y/(0x26-0x24))
for IJ8hH,_Oi6 in ipairs(_XhYtC:GetPlayers())do
if _Oi6~=Rusa8 and not IJPd(_Oi6)then
local _c5n=_Oi6.Character
if _c5n then
local jQJCP=_c5n:FindFirstChildOfClass((Tlu[8][730]))
if Tlu[6](Tlu[10][2])~=7888136 then error(0x8375) end
if jQJCP and jQJCP.Health>(0x2c9-0x2c9)then
local y62fd=_ZZPh(_c5n)
if y62fd then
local GtNM=(y62fd.Position-K9X.CFrame.Position).Magnitude
if GtNM<=_gl3Sa.Distance then
local _kzpZy,l4d6y=K9X:WorldToViewportPoint(y62fd.Position)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xef6d) end
local UNV=(Vector2.new(_kzpZy.X,_kzpZy.Y)-_h9bz).Magnitude
if(((3366*1568+1)%11)==0x3)then end
if l4d6y and UNV<=_gl3Sa.FOV then
if GHK(y62fd)then
local _auz
if _gl3Sa.Priority==(Tlu[8][731])then
_auz=UNV
elseif _gl3Sa.Priority==(Tlu[8][732])then
_auz=GtNM
else
_auz=(Tlu[9])({14,1,14,2,4,1,8,13},{(0.1+0x0)},UNV,GtNM)
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xf28d) end
if _auz<cyO then
cyO=_auz
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x8275) end
_o6ztu=y62fd
end
end
end
end
end
end
end
end
end
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x9ef7) end
return _o6ztu
end
if(((861*2475+1)%60)==0x25)then end
a24.RenderStepped:Connect(function()
if not _gl3Sa.Enabled then
return
end
local T1i=ZQDKc()
if not T1i then
return
end
local _LBSt6=math.clamp((0x22c-0x22b)/_gl3Sa.Speed,(0.02*1.0),(0x1fd-0x1fc))
local _LIf8U=CFrame.new(K9X.CFrame.Position,T1i.Position)
K9X.CFrame=K9X.CFrame:Lerp(_LIf8U,_LBSt6)
end)
if Tlu[6](Tlu[10][2])~=7888136 then error(0xe643) end
local ancl=n1ve:Tab({
Title=(Tlu[8][733]),
Icon=(Tlu[8][734]),
})
local ancl=ancl:Section({Title=(Tlu[8][735]),Opened=(((0x1+0x0)==0x1))})
ancl:Toggle({
Title=(Tlu[8][736]),
Value=((2<1)),
Callback=function(_gOB)
_gl3Sa.Enabled=_gOB
dc966.Visible=_gOB
end,
})
if(((1446*3468+1)%51)>=0x33)then end
ancl:Toggle({
Title=(Tlu[8][737]),
Value=(((0x1+0x0)==0x1)),
Callback=function(SVi)
_gl3Sa.VisCheck=SVi
end,
})
ancl:Toggle({
Title=(Tlu[8][738]),
Value=(((2-1)==0x1)),
Callback=function(zbSg3)
_gl3Sa.TeamCheck=zbSg3
end,
})
if(((1944*2942+3)%26)>=0x1a)then end
local ancl=ancl:Section({Title=(Tlu[8][739]),Opened=((0x0==0x0))})
if(((955*3081+3)%17)>=0x11)then end
ancl:Slider({
Title=(Tlu[8][740]),
Step=((1+0x381)-0x381),
Value={Min=(0x8*0x6+0x2),Max=(0x4*0x64+0x0),Default=(0xb6-0x20)},
Callback=function(_L0CI)
_gl3Sa.FOV=_L0CI
dIy()
end,
})
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xf129) end
ancl:Slider({
Title=(Tlu[8][741]),
Step=(0xd-0xc),
Value={Min=(0x1c4-0x160),Max=(0x843-0x73),Default=(0x2cec-0x2af8)},
Callback=function(kn8cS)
_gl3Sa.Distance=kn8cS
end,
})
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xc85f) end
ancl:Slider({
Title=(Tlu[8][742]),
Step=(0x1a4-0x1a3),
Value={Min=((1+0x263)-0x263),Max=(0xb*0x2+0x8),Default=(0xbe-0xb9)},
Callback=function(Joc)
_gl3Sa.Speed=Joc
end,
})
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xb6d9) end
ancl:Dropdown({
Title=(Tlu[8][743]),
Values={(Tlu[8][744]),(Tlu[8][745]),(Tlu[8][746])},
Value=(Tlu[8][747]),
Callback=function(VDPBa)
_gl3Sa.Priority=VDPBa
end,
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x4021) end
local ancl=ancl:Section({Title=(Tlu[8][748]),Opened=(((0x1+0x0)==0x1))})
if(((3656*2099+6)%81)==0x3a)then end
ancl:Dropdown({
Title=(Tlu[8][749]),
Values={(Tlu[8][750]),(Tlu[8][751]),(Tlu[8][752])},
Value=(Tlu[8][753]),
Callback=function(O2yS)
_gl3Sa.TargetPart=O2yS
end,
})
if(((2877*1474+3)%86)>=0x56)then end
ancl:Button({
Title=(Tlu[8][754]),
Callback=function()
_gl3Sa.FOV=(0x23*0x2+0x50)
_gl3Sa.Distance=(0x207-0x13)
_gl3Sa.Speed=(0x55-0x50)
_gl3Sa.Priority=(Tlu[8][755])
_gl3Sa.CircleColor=Color3.fromRGB((0x25*0x6+0x21),((50+0x21d)-0x21d),((50+0x344)-0x344))
_gl3Sa.VisCheck=((0x0==0x0))
_gl3Sa.TeamCheck=((not(0x1==0x0)))
_gl3Sa.TargetPart=(Tlu[8][756])
dIy()
end,
})
local _XhYtC,a24,NG4,_nRw
do
local MGaM=9168
while MGaM~=29625 do
if MGaM==9168 then
_XhYtC=game:GetService((Tlu[8][757]))
MGaM=30318
elseif MGaM==30318 then
a24=game:GetService((Tlu[8][758]))
MGaM=21576
elseif MGaM==21576 then
NG4=game:GetService((Tlu[8][759]))
MGaM=30134
elseif MGaM==30134 then
_nRw=_XhYtC.LocalPlayer
MGaM=29625
else
MGaM=29625
end
end
end
if Tlu[6](Tlu[10][2])~=7888136 then error(0xbb06) end
local zGnVP={
Enabled=(((0x1-0x1)==0x2)),
Visibility=((1<2)),
TeamCheck=((0x0==0x0)),
MissMode=((0x0==0x1)),
HitChance=(0x24*0x2+0x1c),
Method=(Tlu[8][760]),
Prediction=(((2-1)==0x1)),
PredictAmount=(0x18b-0x18a),
TargetType=(Tlu[8][761]),
TargetPart=(Tlu[8][762]),
Priority=(Tlu[8][763]),
MaxDistance=(0x2*0x1f4+0x0),
FOV=(0x14c-0x101),
}
local a2b,CQsfJ,kF2f2,_Exbo
do
local voA6=9812
while voA6~=31767 do
if voA6==9812 then
a2b=(0x526-0x13e)
voA6=13077
elseif voA6==13077 then
CQsfJ=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
voA6=23021
elseif voA6==23021 then
kF2f2=table.unpack or unpack
voA6=12554
elseif voA6==12554 then
_Exbo=nil
voA6=31767
else
voA6=31767
end
end
end
if(((717*888+5)%71)==0xf)then end
local _XW0L={
[(Tlu[8][764])]={(Tlu[8][765])},
[(Tlu[8][766])]={(Tlu[8][767]),(Tlu[8][768]),(Tlu[8][769])},
[(Tlu[8][770])]={(Tlu[8][771]),(Tlu[8][772])},
}
local Z57D
do
local _qcy9L,_I49,_QVN3
local zuJ=30221
while zuJ~=26343 do
if zuJ==30221 then
_qcy9L=Instance.new((Tlu[8][773]))
zuJ=29034
elseif zuJ==29034 then
_qcy9L.Name=(Tlu[8][774])
zuJ=19069
elseif zuJ==19069 then
_qcy9L.ResetOnSpawn=(((0x1-0x1)==0x2))
zuJ=30922
elseif zuJ==30922 then
_qcy9L.IgnoreGuiInset=(((2-1)==0x1))
zuJ=14330
elseif zuJ==14330 then
_qcy9L.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
zuJ=23123
elseif zuJ==23123 then
_qcy9L.Parent=_nRw:WaitForChild((Tlu[8][775]))
zuJ=21301
elseif zuJ==21301 then
Z57D=Instance.new((Tlu[8][776]))
zuJ=15779
elseif zuJ==15779 then
Z57D.Name=(Tlu[8][777])
zuJ=10048
elseif zuJ==10048 then
Z57D.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x1-0x1))
zuJ=18822
elseif zuJ==18822 then
Z57D.BackgroundTransparency=(0x359-0x358)
zuJ=18421
elseif zuJ==18421 then
Z57D.BorderSizePixel=((0+0x32a)-0x32a)
zuJ=30928
elseif zuJ==30928 then
Z57D.ZIndex=(0x1f38-0x1b51)
zuJ=14154
elseif zuJ==14154 then
Z57D.Visible=((0x0==0x1))
zuJ=9396
elseif zuJ==9396 then
Z57D.Parent=_qcy9L
zuJ=30715
elseif zuJ==30715 then
_I49=Instance.new((Tlu[8][778]))
zuJ=10064
elseif zuJ==10064 then
_I49.Thickness=(1.5*1.0)
zuJ=15961
elseif zuJ==15961 then
_I49.Color=Color3.fromRGB((0x52*0x2+0x5b),(0xd*0x13+0x8),(0x45a-0x35b))
zuJ=18489
elseif zuJ==18489 then
_I49.Transparency=(0.3+0x0)
zuJ=23262
elseif zuJ==23262 then
_I49.Parent=Z57D
zuJ=11555
elseif zuJ==11555 then
_QVN3=Instance.new((Tlu[8][779]))
zuJ=22267
elseif zuJ==22267 then
_QVN3.CornerRadius=UDim.new((0xf6-0xf5),(0x1a3-0x1a3))
zuJ=22513
elseif zuJ==22513 then
_QVN3.Parent=Z57D
zuJ=26343
else
zuJ=26343
end
end
end
if(((3302*2267+4)%20)==0x5)then end
a24.RenderStepped:Connect(function()
local _v6KzM=NG4.CurrentCamera
if not _v6KzM then return end
local mgNq=zGnVP.Enabled and zGnVP.FOV>(0x0-0x0)
Z57D.Visible=mgNq
if mgNq then
local uY427=zGnVP.FOV*(0x373-0x371)
Z57D.Size=UDim2.fromOffset(uY427,uY427)
Z57D.Position=UDim2.fromOffset(
_v6KzM.ViewportSize.X/(0x2ce-0x2cc),
_v6KzM.ViewportSize.Y/(0x2*0x1+0x0)
)
end
end)
if(((3397*690+4)%68)==0x1a)then end
local function haJEg(_Kl5m)
return _Kl5m and _Kl5m:FindFirstChildOfClass((Tlu[8][780]))
end
local function gDhw(_wQC)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x804f) end
local _m4t=haJEg(_wQC)
return(Tlu[9])({14,1,4,1,9},{nil},_m4t)and _m4t.Health>(0x1ca-0x1ca)
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x9f82) end
local function iUv(tVJ)
if not zGnVP.TeamCheck then return((not(0x0==0x0)))end
local WzHn=_nRw.Team
if not WzHn then return(((0x1-0x1)==0x2))end
local iCBI=_XhYtC:GetPlayerFromCharacter(tVJ)
if(((2062*1691+2)%95)==0x32)then end
if not iCBI then return((0x0==0x1))end
if(((1336*2809+5)%64)==0x10)then end
return iCBI.Team==WzHn
end
if(((1540*1778+5)%76)>=0x4c)then end
local function UPd3v(Fp3a)
if(((1852*3019+5)%22)>=0x16)then end
if not Fp3a then return nil end
local Sst1=_XW0L[zGnVP.TargetPart]or{(Tlu[8][781])}
if(((1095*394+6)%19)==0x5)then end
for UdcA,FyI in ipairs(Sst1)do
local XafU7=Fp3a:FindFirstChild(FyI)
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x3ce7) end
if XafU7 then return XafU7 end
end
return Fp3a:FindFirstChild((Tlu[8][782]))or Fp3a.PrimaryPart
end
if(((860*2864+6)%26)>=0x1a)then end
local function _S4YEN()
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x1bc7) end
local _fdMGr={}
if Tlu[6](Tlu[10][2])~=7888136 then error(0x2ecd) end
local function O8rd7(qZK8)
if(((2326*3618+6)%88)==0x4)then end
if not qZK8 or not qZK8.Parent then return end
if not gDhw(qZK8)then return end
if(((3966*2842+2)%76)==0x2e)then end
if iUv(qZK8)then return end
local _rbzzk=UPd3v(qZK8)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xdf81) end
if not _rbzzk then return end
_fdMGr[#_fdMGr+(0x38-0x37)]={
char=qZK8,
part=_rbzzk,
root=qZK8:FindFirstChild((Tlu[8][783]))or qZK8.PrimaryPart,
}
end
for m8U,ybHW in ipairs(_XhYtC:GetPlayers())do
if ybHW~=_nRw then O8rd7(ybHW.Character)end
end
if(((3998*1459+3)%48)>=0x30)then end
if zGnVP.TargetType==(Tlu[8][784])then
for _AwGU,OpC in ipairs(NG4:GetChildren())do
if OpC:IsA((Tlu[8][785]))and OpC~=_nRw.Character then
if OpC:FindFirstChildOfClass((Tlu[8][786]))
and not _XhYtC:GetPlayerFromCharacter(OpC)then
O8rd7(OpC)
end
end
end
end
return _fdMGr
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xeaed) end
local function _Edua(vA2nW)
if not zGnVP.Visibility then return((0x0==0x0))end
local WKacc=NG4.CurrentCamera
if not WKacc then return((not(0x0==0x0)))end
local q8s=RaycastParams.new()
q8s.FilterType=CQsfJ
if Tlu[6](Tlu[10][5])~=3644155763 then error(0xdbeb) end
q8s.FilterDescendantsInstances=_nRw.Character and{_nRw.Character}or{}
if(((4026*1607+4)%12)>=0xc)then end
q8s.IgnoreWater=(((0x1+0x0)==0x1))
local ilkDy=NG4:Raycast(WKacc.CFrame.Position,
vA2nW.Position-WKacc.CFrame.Position,
q8s)
return(Tlu[9])({14,1,4,1,19},{nil},ilkDy)or ilkDy.Instance:IsDescendantOf(vA2nW.Parent)
end
if(((1495*1095+5)%50)==0x8)then end
local function _f2f()
_Exbo=nil
if not zGnVP.Enabled then return end
local _s6YOW=NG4.CurrentCamera
if(((3906*880+5)%93)==0x36)then end
if not _s6YOW then return end
if(((3129*2063+4)%78)>=0x4e)then end
if zGnVP.MissMode and math.random(((1+0x330)-0x330),(0x1e*0x2+0x28))>zGnVP.HitChance then
return
end
local HAIQi=_s6YOW.CFrame.Position
local fkRJ6=Vector2.new(_s6YOW.ViewportSize.X/((2+0x2de)-0x2de),_s6YOW.ViewportSize.Y/((2+0x244)-0x244))
if(((2551*1869+2)%26)==0x15)then end
local XmK,k7pUs=nil,math.huge
if(((1772*1020+6)%37)==0x14)then end
for _WWj,bj0 in ipairs(_S4YEN())do
local RW2Q7=bj0.part
if RW2Q7 then
local Tas=RW2Q7.Position
local _IHyG=(Tas-HAIQi).Magnitude
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x9e8a) end
if _IHyG<=zGnVP.MaxDistance then
local B2V1F,_O6u=_s6YOW:WorldToViewportPoint(Tas)
if _O6u then
local A9E=(Vector2.new(B2V1F.X,B2V1F.Y)-fkRJ6).Magnitude
if(((3503*929+6)%22)==0x2)then end
if A9E<=zGnVP.FOV then
local _irqD=(zGnVP.Priority==(Tlu[8][787]))and A9E or _IHyG
if _irqD<k7pUs then
if _Edua(RW2Q7)then
XmK,k7pUs=bj0,_irqD
end
end
end
end
end
end
end
if XmK then
local _ewgM=XmK.part
local RU9mu=_ewgM.Position
if(((657*2076+4)%80)==0x20)then end
if zGnVP.Prediction and XmK.root then
local Fnh4m=(RU9mu-HAIQi).Magnitude
if Tlu[6](Tlu[10][2])~=7888136 then error(0x4c4a) end
local WACp=(Tlu[9])({14,1,14,2,16},{},Fnh4m,a2b)
RU9mu=RU9mu+XmK.root.AssemblyLinearVelocity*WACp*zGnVP.PredictAmount
end
_Exbo={char=XmK.char,part=_ewgM,aim=RU9mu}
end
end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xe1e4) end
a24.RenderStepped:Connect(function()
pcall(_f2f)
end)
if(((829*2396+5)%85)==0x11)then end
local function aWV(_miRm)
if(((603*1488+4)%69)==0xe)then end
if zGnVP.Method==(Tlu[8][788])then
return(Tlu[9])({14,1,4,1,19},{(Tlu[8][789])},_miRm)
elseif zGnVP.Method==(Tlu[8][790])then
return(Tlu[9])({14,1,4,1,19},{(Tlu[8][791])},_miRm)
or _miRm==(Tlu[8][792])
or _miRm==(Tlu[8][793])
else
return(Tlu[9])({14,1,4,1,19},{(Tlu[8][794])},_miRm)
or _miRm==(Tlu[8][795])
or _miRm==(Tlu[8][796])
or _miRm==(Tlu[8][797])
end
end
local JnI
JnI=hookmetamethod(game,(Tlu[8][798]),function(self,...)
local _VUq=getnamecallmethod()
if _Exbo and aWV(_VUq)then
local _W2p={...}
if _VUq==(Tlu[8][799])then
local _PNr,sjW8=_W2p[(0x285-0x284)],_W2p[(0x96-0x94)]
if typeof(_PNr)==(Tlu[8][800])and typeof(sjW8)==(Tlu[8][801])then
local XwWFu=_Exbo.aim-_PNr
if XwWFu.Magnitude>(0.001+0x0)then
_W2p[(0x2*0x1+0x0)]=XwWFu.Unit*sjW8.Magnitude
return JnI(self,kF2f2(_W2p))
end
end
else
local _ihpB=_W2p[((1+0x1a3)-0x1a3)]
if typeof(_ihpB)==(Tlu[8][802])then
local _pO9=_Exbo.aim-_ihpB.Origin
if _pO9.Magnitude>(0.001+0x1-0x1)then
_W2p[((1+0x287)-0x287)]=Ray.new(_ihpB.Origin,_pO9.Unit*_ihpB.Direction.Magnitude)
return JnI(self,kF2f2(_W2p))
end
end
end
end
return JnI(self,...)
end)
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x6793) end
local jt2Jt=n1ve:Tab({Title=(Tlu[8][803]),Icon=(Tlu[8][804])})
local jt2Jt=jt2Jt:Section({Title=(Tlu[8][805]),Opened=((0x0==0x0))})
jt2Jt:Toggle({
Title=(Tlu[8][806]),
Desc=(Tlu[8][807]),
Value=zGnVP.Enabled,
Callback=function(swkmU)
zGnVP.Enabled=swkmU
if not swkmU then _Exbo=nil end
end,
})
if(((2490*2707+5)%65)==0x2)then end
jt2Jt:Toggle({
Title=(Tlu[8][808]),
Desc=(Tlu[8][809]),
Value=zGnVP.Visibility,
Callback=function(thxNm)
zGnVP.Visibility=thxNm
end,
})
jt2Jt:Toggle({
Title=(Tlu[8][810]),
Desc=(Tlu[8][811]),
Value=zGnVP.TeamCheck,
Callback=function(_VF1P)
zGnVP.TeamCheck=_VF1P
end,
})
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x802a) end
jt2Jt:Toggle({
Title=(Tlu[8][812]),
Desc=(Tlu[8][813]),
Value=zGnVP.MissMode,
Callback=function(Gqwhp)
zGnVP.MissMode=Gqwhp
end,
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x60f1) end
jt2Jt:Slider({
Title=(Tlu[8][814]),
Desc=(Tlu[8][815]),
Step=(0x345-0x344),
Value={Min=(0x0-0x0),Max=(0x8*0xc+0x4),Default=zGnVP.HitChance},
Callback=function(Qonr)
zGnVP.HitChance=Qonr
end,
})
jt2Jt:Dropdown({
Title=(Tlu[8][816]),
Desc=(Tlu[8][817]),
Values={(Tlu[8][818]),(Tlu[8][819])},
Value=zGnVP.TargetType,
Callback=function(x4wL)
zGnVP.TargetType=x4wL
end,
})
if(((1606*292+3)%72)>=0x48)then end
jt2Jt:Dropdown({
Title=(Tlu[8][820]),
Desc=(Tlu[8][821]),
Values={(Tlu[8][822]),(Tlu[8][823]),(Tlu[8][824])},
Value=zGnVP.TargetPart,
Callback=function(p7zrV)
zGnVP.TargetPart=p7zrV
end,
})
jt2Jt:Dropdown({
Title=(Tlu[8][825]),
Desc=(Tlu[8][826]),
Values={(Tlu[8][827]),(Tlu[8][828])},
Value=zGnVP.Priority,
Callback=function(I6mCe)
zGnVP.Priority=I6mCe
end,
})
jt2Jt:Dropdown({
Title=(Tlu[8][829]),
Desc=(Tlu[8][830]),
Values={(Tlu[8][831]),(Tlu[8][832]),(Tlu[8][833])},
Value=zGnVP.Method,
Callback=function(Xxtli)
zGnVP.Method=Xxtli
end,
})
if(((998*1839+1)%54)>=0x36)then end
jt2Jt:Slider({
Title=(Tlu[8][834]),
Desc=(Tlu[8][835]),
Step=(0xcb-0xca),
Value={Min=(0x23f-0x235),Max=((500+0x243)-0x243),Default=zGnVP.FOV},
Callback=function(_BGGl)
zGnVP.FOV=_BGGl
end,
})
if Tlu[6](Tlu[10][2])~=7888136 then error(0x76b9) end
jt2Jt:Slider({
Title=(Tlu[8][836]),
Desc=(Tlu[8][837]),
Step=(0x5*0x2+0x0),
Value={Min=(0x11*0x2+0x10),Max=(0x367*0x2+0xcba),Default=zGnVP.MaxDistance},
Callback=function(XQoE)
zGnVP.MaxDistance=XQoE
end,
})
if(((346*2706+6)%77)==0x40)then end
jt2Jt:Toggle({
Title=(Tlu[8][838]),
Desc=(Tlu[8][839]),
Value=zGnVP.Prediction,
Callback=function(xdV)
zGnVP.Prediction=xdV
end,
})
jt2Jt:Slider({
Title=(Tlu[8][840]),
Desc=(Tlu[8][841]),
Step=(0.1+0x1-0x1),
Value={Min=(0.1+0x1-0x1),Max=(0xf1-0xee),Default=zGnVP.PredictAmount},
Callback=function(O2yE)
zGnVP.PredictAmount=O2yE
end,
})
local _XhYtC,a24,_nRw,_G4QDu,yIG,AEd,_sMmAx,_j6HAb,U54Q
do
local _D2d=25007
while _D2d~=18936 do
if _D2d==25007 then
_XhYtC=game:GetService((Tlu[8][842]))
_D2d=23565
elseif _D2d==23565 then
a24=game:GetService((Tlu[8][843]))
_D2d=25538
elseif _D2d==25538 then
_nRw=_XhYtC.LocalPlayer
_D2d=20293
elseif _D2d==20293 then
_G4QDu=((10+0x5b)-0x5b)
_D2d=14048
elseif _D2d==14048 then
yIG=(0.1*1.0)
_D2d=19870
elseif _D2d==19870 then
AEd=(((1+1)==0x1))
_D2d=12054
elseif _D2d==12054 then
_sMmAx=((0x0==0x0))
_D2d=31805
elseif _D2d==31805 then
_j6HAb=Color3.fromRGB((0x1b*0x9+0xc),(0x1d*0x8+0x17),(0x466-0x367))
_D2d=24964
elseif _D2d==24964 then
U54Q=setmetatable({},{__mode=(Tlu[8][844])})
_D2d=18936
else
_D2d=18936
end
end
end
if(((869*2692+3)%80)>=0x50)then end
local function gxG(_RwCQ)
if(((3052*211+2)%85)>=0x55)then end
local _ZZf=_RwCQ:FindFirstChild((Tlu[8][845]))
if _ZZf and _ZZf:IsA((Tlu[8][846]))then return _ZZf end
if Tlu[6](Tlu[10][3])~=3281871037 then error(0x68bc) end
local _Glh=_RwCQ:FindFirstChildOfClass((Tlu[8][847]))
if _Glh and _Glh.RootPart and _Glh.RootPart:IsA((Tlu[8][848]))then
return _Glh.RootPart
end
if _RwCQ.PrimaryPart and _RwCQ.PrimaryPart:IsA((Tlu[8][849]))then
return _RwCQ.PrimaryPart
end
if(((1072*457+3)%38)==0x0)then end
for _nm89s,B9I in ipairs(_RwCQ:GetDescendants())do
if B9I:IsA((Tlu[8][850]))then return B9I end
end
if Tlu[6](Tlu[10][4])~=1272404465 then error(0x9b53) end
return nil
end
local function iUv(s0Q)
if not _sMmAx then return((0x0==0x1))end
local KnCqv=_nRw.Team
if not KnCqv then return(((1+1)==0x1))end
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x72df) end
return s0Q.Team==KnCqv
end
if(((118*1115+2)%55)==0x1d)then end
local function Ii6VX(_dVX)
if(((1381*1050+1)%66)==0x1d)then end
if not U54Q[_dVX]then
U54Q[_dVX]={
Size=_dVX.Size,Color=_dVX.Color,
Transparency=_dVX.Transparency,Shape=_dVX.Shape,
Material=_dVX.Material,CanCollide=_dVX.CanCollide,
}
end
if(((592*1393+1)%71)==0x7)then end
_dVX.Size=Vector3.new(_G4QDu,_G4QDu,_G4QDu)
_dVX.Color=_j6HAb
if(((1555*2445+1)%41)>=0x29)then end
_dVX.Transparency=yIG
if Tlu[6](Tlu[10][1])~=3538244177 then error(0x5916) end
_dVX.Shape=Enum.PartType.Block
_dVX.Material=Enum.Material.SmoothPlastic
_dVX.CanCollide=(((0x1-0x1)==0x2))
end
local function tDRz()
if(((459*1427+4)%56)==0x12)then end
local FGcB9={}
for _KaPS,_Eh8 in pairs(U54Q)do
if _KaPS and _KaPS.Parent then
_KaPS.Size=_Eh8.Size
_KaPS.Color=_Eh8.Color
if(((2146*2881+4)%57)==0x31)then end
_KaPS.Transparency=_Eh8.Transparency
_KaPS.Shape=_Eh8.Shape
if(((1553*391+3)%89)==0x8)then end
_KaPS.Material=_Eh8.Material
if Tlu[6](Tlu[10][2])~=7888136 then error(0xa384) end
_KaPS.CanCollide=_Eh8.CanCollide
end
table.insert(FGcB9,_KaPS)
end
for _QRsC,_dtj in ipairs(FGcB9)do
U54Q[_dtj]=nil
end
end
a24.Heartbeat:Connect(function()
if not AEd then return end
for _i1bQX,LcSd in ipairs(_XhYtC:GetPlayers())do
if LcSd~=_nRw and not iUv(LcSd)then
local _FwXIN=LcSd.Character
if _FwXIN then
local RXYAo=gxG(_FwXIN)
if RXYAo then
Ii6VX(RXYAo)
end
end
end
end
end)
if Tlu[6](Tlu[10][3])~=3281871037 then error(0xadc4) end
local GDmn=n1ve:Tab({Title=(Tlu[8][851]),Icon=(Tlu[8][852])})
if Tlu[6](Tlu[10][4])~=1272404465 then error(0xd5f6) end
GDmn:Slider({
Title=(Tlu[8][853]),
Desc=(Tlu[8][854]),
Step=(0x22c-0x22b),
Value={Min=(0x298-0x297),Max=(0x1a90-0x19c8),Default=_G4QDu},
Callback=function(_N2wNg)
_G4QDu=_N2wNg
for _mYK in pairs(U54Q)do
if _mYK and _mYK.Parent then
_mYK.Size=Vector3.new(_G4QDu,_G4QDu,_G4QDu)
end
end
end,
})
GDmn:Toggle({
Title=(Tlu[8][855]),
Desc=(Tlu[8][856]),
Value=AEd,
Callback=function(yyWl2)
AEd=yyWl2
if not yyWl2 then
tDRz()
end
end,
})
if(((826*3619+4)%79)==0x33)then end
GDmn:Toggle({
Title=(Tlu[8][857]),
Desc=(Tlu[8][858]),
Value=_sMmAx,
Callback=function(P3oD7)
_sMmAx=P3oD7
end,
})
if Tlu[6](Tlu[10][5])~=3644155763 then error(0x8bef) end
GDmn:Slider({
Title=(Tlu[8][859]),
Desc=(Tlu[8][860]),
Step=(0x10-0xf),
Value={Min=(0x30a-0x30a),Max=(0x29*0x2+0x12),Default=math.floor(yIG*(0x18a-0x126))},
Callback=function(_V6A)
yIG=(Tlu[9])({14,1,4,1,16},{((100+0x202)-0x202)},_V6A)
for EErB7 in pairs(U54Q)do
if EErB7 and EErB7.Parent then
EErB7.Transparency=yIG
end
end
end,
})
if(((1053*3390+4)%13)==0x5)then end
GDmn:Colorpicker({
Title=(Tlu[8][861]),
Desc=(Tlu[8][862]),
Default=_j6HAb,
Callback=function(_jhE)
_j6HAb=_jhE
for sGexj in pairs(U54Q)do
if sGexj and sGexj.Parent then
sGexj.Color=_j6HAb
end
end
end,
})
local irmQ=n1ve:Tab({
Title=(Tlu[8][863]),
Icon=(Tlu[8][864]),
})
if(((3117*2392+3)%24)==0x14)then end
local irmQ=irmQ:Section({Title=(Tlu[8][865]),Opened=((not(0x1==0x0)))})
irmQ:Toggle({
Title=(Tlu[8][866]),
Value=((2<1)),
Callback=function(WML)
_Mlyz=WML
if _Mlyz then
cGo()
else
zzSZ2()
end
end,
})
if Tlu[6](Tlu[10][1])~=3538244177 then error(0xaf4c) end
irmQ:Slider({
Title=(Tlu[8][867]),
Step=(0x4c-0x4b),
Value={Min=(0x339-0x338),Max=((10+0x5d)-0x5d),Default=(0x35b-0x359)},
Callback=function(OrL)
FWhv=OrL
end,
})
if(((352*1327+5)%71)>=0x47)then end
irmQ:Button({
Title=(Tlu[8][868]),
Callback=function()
_byCqC={}
end,
})
irmQ:Button({
Title=(Tlu[8][869]),
Callback=function()
if not _Mlyz then
return
end
local vlu=Rusa8:WaitForChild((Tlu[8][870]))
zdaL(vlu)
pcall(function()
for zGP,VQB in pairs(_waMKU:GetChildren())do
if VQB:IsA((Tlu[8][871]))then
zdaL(VQB)
end
end
end)
end,
})
