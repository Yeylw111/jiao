--[[ This file is protected by ylw ]]
local ei={}
ei[1],ei[2],ei[3]=string.byte,string.char,table.concat
ei[4]=(function()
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
ei[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ei[1](s,i))%0x100000000 end
return h%0x100000000
end
ei[5]={}
do local t="XqVecGARsfbzYDtW" for i=1,#t do ei[5][ei[1](t,i)]=i-1 end end
ei[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ei[2](ei[4](ei[5][ei[1](s,i*2-1)]*16+ei[5][ei[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ei[2]((ei[5][ei[1](s,i*2-1)]*16+ei[5][ei[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ei[4](ei[5][ei[1](s,i*2-1)]*16+ei[5][ei[1](s,i*2)],(k*j)%256) o[j]=ei[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ei[2]((ei[5][ei[1](s,i*2-1)]*16+ei[5][ei[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ei[2](ei[4](ei[5][ei[1](s,i*2-1)]*16+ei[5][ei[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ei[5][ei[1](s,i*2-1)]*16+ei[5][ei[1](s,i*2)] o[j]=ei[2]((255-((e-(k+j*9)%256))%256)) end
end
return ei[3](o)
end
ei[8]={((ei[7]("GVDDVAWqGbfcqbRfeVqDbVfcDWbGbWWffeAY",(0xea),3)) .. (ei[7]("VVqWGVAXebDcqbcfYVAYqRsXsbbcsWtstezD",(0xea),3)) .. (ei[7]("eVfYWAeXetDGftGsXeYssVfcAWsqzzYfqVRD",(0xea),3)) .. (ei[7]("WqczbGqbtszVVYsAfcfbXcztAsVADD",(0xea),3))),((ei[7]("cARVcDGRqtqVeD",(0xfd),1))),((ei[7]("VAVbqeXs",(0x75),6))),((ei[7]("YDYzfGYqDRYf",(0xd6),5))),((ei[7]("becRbDtbWWqXtR",(0x23),3))),((ei[7]("ssGbeqsWXGtRYYqebstDXXzbqXGAesRVffYtsGbbYXYVGssRbfqWDGczXX",(0x86),3)) .. (ei[7]("RsDteccbsXAVtYqVtsbtXXGzbXRAsYDVeYRWbcAbfqYVDDeVzftbAcqbqX",(0x86),3)) .. (ei[7]("GcRbqqRVffbRYDVzzqtWRGeeDfeRGDezDqYfWXVAGYtVRsAWAccbRe",(0x86),3))),((ei[7]("cYRcGXcc",(0xfb),1))),((ei[7]("cXeqVcqsXDVGVAqq",(0x5e),6))),((ei[7]("RGGAcsVGqXeVezVeVceR",(0x9a),5))),((ei[7]("cccqcqeceXVbqXeVVRqV",(0x5f),6))),((ei[7]("DWYYDAYettDtYtDADYDDDGYb",(0x4d),5))),((ei[7]("bzfsGsfRfessAs",(0x15),2))),((ei[7]("fGWVtAfcYWVXAXVYVY",(0x38),5)) .. (ei[7]("fADsYWfbYRebAVXAVV",(0x38),5))),((ei[7]("VAzARYtszbVVfq",(0xa3),3))),((ei[7]("cYVVqbqRqXXDXAXf",(0x5),4))),((ei[7]("AXXXXWXbXfAVAG",(0xa0),5))),((ei[7]("qtcefVtqstsRtzsRbGWWstbsVGXV",(0x7c),5))),((ei[7]("qADcAtVcRbsYXqfs",(0xca),3))),((ei[7]("eqcAGzesRbsGeq",(0x3),3))),((ei[7]("YzbzsRDXbWsYDbYRtfbDDbYc",(0x95),5))),((ei[7]("XDXcXVWY",(0x56),6))),((ei[7]("eAAbWtfX",(0x54),3)) .. (ei[7]("GVbbeDGA",(0x54),3)) .. (ei[7]("Geqtzzeq",(0x54),3)) .. (ei[7]("eeqtbzzA",(0x54),3))),((ei[7]("sDbqbtbY",(0x5f),5)) .. (ei[7]("tqfDbVtb",(0x5f),5)) .. (ei[7]("fRWGtfWb",(0x5f),5)) .. (ei[7]("tWWctfWY",(0x5f),5))),((ei[7]("ffbqtcGcqzcc",(0xe2),2)) .. (ei[7]("zcfttefsRbYt",(0xe2),2)) .. (ei[7]("zqbbtefbsYYt",(0xe2),2)) .. (ei[7]("seRRDV",(0xe2),2))),((ei[7]("seseRfAW",(0x2),2))),((ei[7]("GfADAYAc",(0xee),4)) .. (ei[7]("VDAqAsqt",(0xee),4)) .. (ei[7]("AeefeqVt",(0xee),4)) .. (ei[7]("ezeseqee",(0xee),4))),((ei[7]("bRszfsfV",(0xf4),5)) .. (ei[7]("YzzRfcDc",(0xf4),5)) .. (ei[7]("zDDWDWYc",(0xf4),5)) .. (ei[7]("YGDtDWYq",(0xf4),5))),((ei[7]("GXWfetXtDYXYqbYeqbDbbbYADzsbYfDcRebebbGRfbbRebsescVVAAefXssAbWRA",(0xc9),6)) .. (ei[7]("AXcbWXqcezDcXfVXzfDDDcbqqWcsXWcqzRYVAqbtsccAAffRVfsRcAqqAecRWcVV",(0xc9),6))),((ei[7]("ssfVAcRX",(0xe1),1))),((ei[7]("ctcbeWqW",(0xcc),2)) .. (ei[7]("XscAeeWe",(0xcc),2)) .. (ei[7]("qsXWXzVf",(0xcc),2)) .. (ei[7]("qYXWXbXq",(0xcc),2))),((ei[7]("ctAVAqGf",(0xf9),4)) .. (ei[7]("VVGAGDqe",(0xf9),4)) .. (ei[7]("GsVtVAVe",(0xf9),4)) .. (ei[7]("eXVDVAVR",(0xf9),4))),((ei[7]("VqbYYfccVcqzVXAsGWXbAGbqWWzcftDctsYWccVbGGDARDVsqeGbAeGWXWGfsYtGzGbAqcqbAG",(0x6d),1)) .. (ei[7]("VRAeVzXWczqWcGeeRtAVqfsezRYAbffGbWDsttfsWtqqRWeqqbGbcARfXtctzDtcsDsfDDteDA",(0x6d),1)) .. (ei[7]("GbDYzWWYczVAGseecVAsqszGzAYbzXzYbWDDWzffWDeAzsWtfftVVfGectqcfczAWWbzzq",(0x6d),1))),((ei[7]("eAYtVAet",(0x58),3))),((ei[7]("GWReRXRb",(0x88),5)) .. (ei[7]("eecWRYeY",(0x88),5)) .. (ei[7]("cGVReRVY",(0x88),5)) .. (ei[7]("eDVAeRVW",(0x88),5))),((ei[7]("YYtsWeYqfcfs",(0x73),1)) .. (ei[7]("tGbDYYfAfbWq",(0x73),1)) .. (ei[7]("btzDzcfc",(0x73),1))),((ei[7]("qqDYXfsYVYeDsXGXczAtqDVRtWDtGcVRWtcAtstDRVbsRebXVA",(0x45),4)) .. (ei[7]("cVecfqcVGAzDWezttzAteqXWAVecVDszYqsYzfezXttDeqYezW",(0x45),4))),((ei[7]("DVDVYszt",(0x51),2))),((ei[7]("cDAqAtAYVDcf",(0xff),5)) .. (ei[7]("AcVcGqezVeVX",(0xff),5)) .. (ei[7]("VWecVfes",(0xff),5))),((ei[7]("bVGbtDtAeAVbRtGX",(0x94),3)) .. (ei[7]("settRzXAGeGtezWq",(0x94),3))),((ei[7]("ebcGVAAWqzXzcbqVRWefGtAYqcbfsfYYsYfsAzXectVWfbXAefctXtRDVscecWDcGbVGcAYtbfYWbbDAYsfeqbesRVqRVzWGWWWtXectsXWzzczcDXYAYYssDbtzAWqcVcfYfGtstDXAGRGAttsAbXDRsAYGzVtqYfcDbGzsfYszGbAscGDVDDVXGfAscAGXVcAtVsqYXRtRtqWzDDDtWAWtWDXWcssfWfftbtDYWfWVzbYfWtzXzDsXcsXARDeqcVcXqWzczGYRsbzzRtRscefAteXzRtVcVtGbRRRsXXGRRseceRXADGWcWAzWtWYczAAzeWXqsY",(0x54),1)) .. (ei[7]("cWctfVXseGcbVRXGVYRfGsqGGefRVAqcqWqtbtDWDYfRWsecRDqtVGVRGsGAXWRebztfsWffDqWbDczbWRtqzVbqzesbGqcXctesRcAztVssfzYfsRtszcYYWYczzGzbsqczetReeecYRfqffGbAqVXeqeAbzXYeWYfsVWqGcDesXtVfcVczYVecVeebYWzetzbfDWDtfVXeeqRfXRXGWVtGWeYbqqzRscWzsGbGbeWbWtsbWVqfRAefXGszWqWbYqXzcYzYWebYbeDftDWqsGWstGzzbXsbfqGscXAzXXRGcctbzqsRDGYzDVzWWtDYzXzAzGssGX",(0x54),1)) .. (ei[7]("YcDsfVXDeWczVWeWVtcVRYYqYcVceRYefqsbbtYGtbfbWWXfRqXfeVVGGARsDGYcVWVtWWfVfcbRDttqsXWAqYRfqDessGWGWWWtXDAbfXWRsDsXDDWWDssGYftAzGbAsWstGYRGRWXGAGGeezVGXDqXcDVGzVYXDAXttcbbfqfYfWVbRAAfqRzssDWYsbfqbcDtYbsDWYXWzDbfsRfAVGcYGDXWczztWRfAzeDDDftsADGbGRbARbesqWGWRfRGDeDfDGVsWDbsftDfDVWzsAtYYDAWVtqRGAXcRctbDDDYDWtffbfeDAWXWGzDYYtbARXcqzcDVf",(0x54),1)) .. (ei[7]("DzGYcVbAzGczVsVDVYAtAVqRRWzeWVbesbDzDVWXGAcVGqbYRtVRqsVRGDGfXWGbbYtfbXbzXAReAqRYsYtbVzRsVzVWGVRYGeefRWARtebAbcYssqYAzAWqYGcfzGzbsqcfVXGfeVAfGtqfbRbXqXXeqeAbzXWzYtfbeqXDfAsAfqtYeWRbGztRbXfGqAXcRXbzWWYqfVqAqXRfXcVtWXtGWeYbqVsfsAWszGzfbetAtDsbWRVcRbefXcsfWqWbYqXzGtzYWebzbVDftDWqsRYbDGzfbXsbfqGzGzRRXVGAcGtfbczeXXRsAeRbXsqYtstqbsfqfz",(0x54),1)) .. (ei[7]("cqsftWeeReVbetssWfWsYeqRRYbqWXsbfYDzYcYfsXYVWzAbeqXRGGczGVeWRtGYeGeWeGXsRRVtVXVccfeXWqtGWcDtseWAWWWtXDGRsbWczesDDtYctbsGtbYqbYbGccVcVXVqGVADDzYWVReAYGsqsXbVtbYVfAYGXcRqeqeVGbGfGWXeGRbRtfbXsWXXRGAXRzsDWXXqAsVsXfGeARRRefGXGWeXVceXXzDWWtDbzfWVWsAXqzescsVARDtXDRYXDztXbDsXYzscYfzVDzDbfseeVWcYXtVtVDctGYqRAVfzVDqqqDAXbbYqDGfqeqXb",(0x54),1))),((ei[7]("bzzfzWze",(0x65),5))),((ei[7]("WXVtqzDzqbqAXztz",(0x98),2)) .. (ei[7]("XXWRWVtftcDzDRWG",(0x98),2))),((ei[7]("RVGfDYsq",(0x45),3)) .. (ei[7]("qAffqWcR",(0x45),3)) .. (ei[7]("qRVDffVX",(0x45),3)) .. (ei[7]("XRVDsfbR",(0x45),3))),((ei[7]("VsbzDXYWttGeRWcXetAc",(0x66),1)) .. (ei[7]("tGbXDAzqWbGqccAVetRf",(0x66),1)) .. (ei[7]("WfAAVDqDcXqfRWVRRbGD",(0x66),1))),((ei[7]("qcqVqXXc",(0x4d),4))),((ei[7]("DXYYYqbq",(0x4e),2)) .. (ei[7]("sbYszGRG",(0x4e),2)) .. (ei[7]("fbfqsDbz",(0x4e),2)) .. (ei[7]("fbfqsYse",(0x4e),2))),((ei[7]("qRXzXAqA",(0x5a),6)) .. (ei[7]("GDXWqVcV",(0x5a),6)) .. (ei[7]("cDcAebXY",(0x5a),6)) .. (ei[7]("cDcAezec",(0x5a),6))),((ei[7]("XqRVffWAsqsADq",(0xdc),1)) .. (ei[7]("ccGGtAbYfVYWzs",(0xdc),1)) .. (ei[7]("RsqezzfeeDYYfz",(0xdc),1)) .. (ei[7]("czqtzYftWsstfX",(0xdc),1)) .. (ei[7]("XYGszGWWbqbz",(0xdc),1))),((ei[7]("qbtXWbYA",(0x6f),1))),((ei[7]("zsVWcVeztDcG",(0xb),3))),((ei[7]("zRzRbfff",(0xb8),4))),((ei[7]("cYeeRXecARAcqezzzXWsbbfR",(0x9c),1))),((ei[7]("cztfqVezXWtfeXYeYeGfbDfzbq",(0x95),4))),((ei[7]("GVcDeqqVVXVqqb",(0xfa),4)) .. (ei[7]("ebVDVsVVVAqWqe",(0xfa),4)) .. (ei[7]("VqqYqRqVDcbAsR",(0xfa),4)) .. (ei[7]("ezqYVsVeqDVqqs",(0xfa),4)) .. (ei[7]("eqecVbVGVG",(0xfa),4))),((ei[7]("AWGzAVGD",(0xe1),2))),((ei[7]("WVffbVDzYVDGsetGYfAGXtqV",(0xa),1))),((ei[7]("ccRecVeGRseeVAAX",(0xdc),4))),((ei[7]("cccYcXVDVDqDqWqc",(0x6f),6))),((ei[7]("DztWDGsXWbYfAzVRXVGAcWRb",(0x31),1))),((ei[7]("DRbVWsffbfte",(0xf7),2)) .. (ei[7]("YzbeWszYsDte",(0xf7),2)) .. (ei[7]("tXzRWfYXzftA",(0xf7),2))),((ei[7]("DfDGYYztzDbWbVbVfssW",(0xb8),6))),((ei[7]("bDRbRXftGseYsWVDGA",(0x33),4))),((ei[7]("DzWRWVsAWWYbAGVzetsX",(0x2f),1)) .. (ei[7]("XDRfAWGAcXcGzfbcfY",(0x2f),1))),((ei[7]("Azebsssf",(0xbf),3))),((ei[7]("fYYqGzbbsbcX",(0x1d),6)) .. (ei[7]("YDYfGsfzRqcq",(0x1d),6)) .. (ei[7]("fVzqGVDDDc",(0x1d),6))),((ei[7]("qYbVftYGbG",(0xec),1)) .. (ei[7]("cWtefzfXYs",(0xec),1)) .. (ei[7]("RXbYWzfcff",(0xec),1)) .. (ei[7]("qWfzbY",(0xec),1))),((ei[7]("AtGecXzDbXbWfzsqWVtV",(0x50),1))),((ei[7]("VzWAcYtDWDeRWDWzVV",(0x36),2))),((ei[7]("szYqqGRtVeeGtYVWGsGeqtcV",(0x62),1)) .. (ei[7]("WGcWzXbqfbsqsYWbttDeYq",(0x62),1))),((ei[7]("YRYtYbYt",(0x97),4))),((ei[7]("YqXfcVYWAAzf",(0xc7),3))),((ei[7]("eceDetqb",(0x34),1))),((ei[7]("qWetecVqetVYqV",(0x26),5))),((ei[7]("XAVcqsWsXGXDXYWbtWtY",(0x47),4))),((ei[7]("bftbtfzqDXWGzfWGttsXDAYV",(0x25),5))),((ei[7]("czReAcADAqRD",(0x80),5)) .. (ei[7]("AbAVGzAeAXAA",(0x80),5)) .. (ei[7]("GeARRzRs",(0x80),5))),((ei[7]("DRWWWVtqtftGDbDX",(0x6c),4))),((ei[7]("RqGcVXGDReXqeGqztRezVAYt",(0xac),6))),((ei[7]("ebcWtzeGXcDqqbWYzeDztDfA",(0x77),6))),((ei[7]("AcRqqWtbcsYRsVVWVDDsWReeWqRDbs",(0xad),3))),((ei[7]("cAezeqVYVsWWVqqGXeXXWGWDtDtfYX",(0x69),2))),((ei[7]("YGbRGRfssbezzAzftffbstsfff",(0xdd),6))),((ei[7]("tztXDDDA",(0x3b),6)) .. (ei[7]("tWtGqWDt",(0x3b),6)) .. (ei[7]("WftqDtDb",(0x3b),6)) .. (ei[7]("WVWVqWDq",(0x3b),6)) .. (ei[7]("tbtfDb",(0x3b),6))),((ei[7]("eXXqXbXs",(0xad),5))),((ei[7]("RscDceGqGVGcRbeGVb",(0x94),5))),((ei[7]("AbtAeVeWAs",(0xc),3))),((ei[7]("XtWVARRzXWGXDRVzftbq",(0xe4),3))),((ei[7]("XzXRqDqYVfqzXGXXqsqc",(0xae),5))),((ei[7]("sVRYRbReADeeGtGzcqVf",(0xce),2))),((ei[7]("tXDtDsDXDYbzftbszX",(0xfc),6))),((ei[7]("tqtDWzWVzztfteDtDcYt",(0x6e),4))),((ei[7]("zDzzzGbDzfssRzsGsD",(0xd9),6))),((ei[7]("tWbDbDfAbDsfRDAVcYGt",(0xae),1))),((ei[7]("qDVfeRVAqRVDVWVbXtXb",(0xa3),5))),((ei[7]("qsXtXXWRtDqRDYYWDftq",(0x2d),6))),((ei[7]("zcYXYtYGstzYzAzqbRbq",(0x9b),4))),((ei[7]("DAzVXtDb",(0xc),3))),((ei[7]("cbcWqbetVbeRqsqYWf",(0xa2),2))),((ei[7]("zYbA",(0xbc),1))),((ei[7]("tzzbsR",(0xf4),4))),((ei[7]("AWAqAARb",(0x4),5))),((ei[7]("XXcfRG",(0xd7),1))),((ei[7]("XGWetztq",(0x48),6))),((ei[7]("DcDstAtRstYc",(0x5a),3))),((ei[7]("WtzVfcAGYcttzcYqYcGteYcbcb",(0x8e),3))),((ei[7]("YWYbzbzR",(0x40),2))),((ei[7]("Yq",(0xdd),1))),((ei[7]("zYbVzXzDzW",(0x66),5))),((ei[7]("qR",(0x40),6))),((ei[7]("DXbfbDbe",(0x5d),5))),((ei[7]("qD",(0x42),6))),((ei[7]("teYqDGzczq",(0x93),1))),((ei[7]("YcbRWVzGsXDf",(0xed),2))),((ei[7]("YtbVtcXfDbGWzXcG",(0x93),3))),((ei[7]("GqGWcVeRRzRA",(0xab),1))),((ei[7]("GzVbetecXRqtWtWcbY",(0x29),1))),((ei[7]("Rs",(0x46),2))),((ei[7]("cqRsRAAeRsGVGX",(0x87),5))),((ei[7]("GGGWGbVGeWeqXVqY",(0x10),1))),((ei[7]("zszDssbYfsbXfRRWszAe",(0x9),2))),((ei[7]("stsWffAX",(0xd0),1)) .. (ei[7]("fesGseAD",(0xd0),1)) .. (ei[7]("zzsefcAG",(0xd0),1)) .. (ei[7]("bfsefsAb",(0xd0),1))),((ei[7]("tsWYWzWebsDYteAVqRXDGVXAtY",(0x5f),4))),((ei[7]("DtXtzWzebtztGfAcXsVRVXWXeDXeDqXtWzzs",(0x96),6)) .. (ei[7]("bsfGsAVYRqGbqfGAeWWtzDcsVbDbqzXDztef",(0x96),6))),((ei[7]("eVeAGRGzGYcscDcbVDeA",(0xbd),2)) .. (ei[7]("AsAWAsVWVccGcfczeWWe",(0xbd),2)) .. (ei[7]("eceeVGqWqYqDeDezWqes",(0xbd),2)) .. (ei[7]("esVDeVAGXDqcXbXeWDWY",(0xbd),2)) .. (ei[7]("qtqYqqqAebWqWc",(0xbd),2))),((ei[7]("qXebeVebqeWqtAWcYfDV",(0x35),1))),((ei[7]("ezWGtXWzYfDzbsbb",(0x66),1))),((ei[7]("XfeqVbVzVeeWebeV",(0x1f),5))),((ei[7]("zeDzDqDXzWYDzD",(0x89),4)) .. (ei[7]("tqDzbzDVYYYDYA",(0x89),4)) .. (ei[7]("tqDfDcYsDX",(0x89),4))),((ei[7]("sWbAfAbffXfsfc",(0xbc),4))),((ei[7]("YzYfYsYXbYzqzVRt",(0x2f),2))),((ei[7]("bqfDfDAcsWReRRce",(0xfa),2))),((ei[7]("WDVGqGVGWDXRXfXRWAWRWDWD",(0x40),4))),((ei[7]("WbWVDttzYYDXbD",(0x56),2))),((ei[7]("czAfRqRqcXGbGDcRGVGq",(0xb),5))),((ei[7]("XeVqeWqqeVWzWDWe",(0x34),1))),((ei[7]("szzebezeszfGfRfGscsGszsz",(0xb2),4))),((ei[7]("tqDVbbbqsXsXsY",(0xa4),1))),((ei[7]("YGWcWbtRYcDADc",(0xc9),5))),((ei[7]("YWYAYGYzYXbYfebRbRRD",(0x24),2))),((ei[7]("RcfYsWRtsAsVRRAD",(0xcf),4))),((ei[7]("XWXRXXtYtR",(0x7d),2)) .. (ei[7]("YXWtWcbzWs",(0x7d),2)) .. (ei[7]("YXXYXGWXWX",(0x7d),2)) .. (ei[7]("YXXRWeWeWs",(0x7d),2)) .. (ei[7]("zG",(0x7d),2))),((ei[7]("zRzXbqszsAsbfeAWGWRf",(0xc3),6))),((ei[7]("DAssGbDYDtsXzeWA",(0x72),3))),((ei[7]("bcDctsbD",(0x1f),5)) .. (ei[7]("DGtYbXtD",(0x1f),5)) .. (ei[7]("WbbDYRDG",(0x1f),5)) .. (ei[7]("bGWztfbY",(0x1f),5)) .. (ei[7]("DGWD",(0x1f),5))),((ei[7]("fVfVffAXAXRccqGq",(0xcd),1))),((ei[7]("qDqcqeqfXtWbtqWGWGYz",(0x72),2))),((ei[7]("YVtVYfDXDXbczqsq",(0x7d),1))),((ei[7]("AteqqsGfeDGGeeGzGWqsfWbqYX",(0x7c),1)) .. (ei[7]("etVccAVXqVVDcecYqtcVsRWWzt",(0x7c),1)) .. (ei[7]("VRRXXeeRGccbcsXqczGseq",(0x7c),1))),((ei[7]("XXWtWDWGtqtAtRze",(0x64),2))),((ei[7]("XGcscRtXfAzYDcsVtczqWXYsfz",(0xd5),1)) .. (ei[7]("GGGDqfsYbGYbbRfXbGtztsfsWt",(0xd5),1)) .. (ei[7]("RDXbcAbWWefcsVDzYzWGsqDGWe",(0xd5),1))),((ei[7]("tVtWqeYAbXXVzbfGtfzsfDDA",(0xe8),2))),((ei[7]("qfeVqVRWVtqRcVDb",(0x54),3)) .. (ei[7]("WtzGWXebVsWAYAzt",(0x54),3)) .. (ei[7]("GzXWDzzVYVWW",(0x54),3))),((ei[7]("XzVGeXXzqftzWsWb",(0x36),1))),((ei[7]("GtqGXXVRARGq",(0x5b),5))),((ei[7]("RzReRRGbAfGGAs",(0xb0),6))),((ei[7]("AqceGRAWGbeXeeVqVsVz",(0x98),5))),((ei[7]("WfqeVXXDWeWWXzXs",(0x44),4))),((ei[7]("btbRbWzRffsVszbq",(0xdb),6))),((ei[7]("cceDcGcDVWqsVqeR",(0x71),6))),((ei[7]("WAtDDGzDYzDVzffe",(0x4a),2))),((ei[7]("bWbYDARRRfYVRVAVbb",(0xbd),2))),((ei[7]("sRbXsDfGARsR",(0xc9),4)) .. (ei[7]("bVbVfYRAsesz",(0xc9),4)) .. (ei[7]("bsfAszss",(0xc9),4))),((ei[7]("bGAtAtAGcYcceX",(0xe8),1))),((ei[7]("tqDfYVDeDzDRDVDb",(0xd3),5))),((ei[7]("XVWbWttqWXDYtW",(0x37),6))),((ei[7]("fYfGsARXAzAWRsGcccGt",(0xa8),6))),((ei[7]("YctVtW",(0x8b),3))),((ei[7]("bARYetReADVeDWbXftft",(0xdc),6))),((ei[7]("DXfYbRDAtAYV",(0x19),5))),((ei[7]("VYGVGzVAAzRW",(0x61),5))),((ei[7]("fDzcbczRftbAbV",(0xae),4))),((ei[7]("sXftfVRVRWsRsARcAfAA",(0xcd),4))),((ei[7]("tDDDYAYWDWDzDtDt",(0x51),5))),((ei[7]("YfzzbYbcbsfesVbA",(0xe6),6)) .. (ei[7]("zfzVzbYVfGfqssfY",(0xe6),6))),((ei[7]("tfbbzVffsssscXAqcs",(0xac),1))),((ei[7]("fbzbzDbz",(0xaa),4)) .. (ei[7]("YczGbfbt",(0xaa),4)) .. (ei[7]("zAffzAbA",(0xaa),4)) .. (ei[7]("zAfefYsz",(0xaa),4))),((ei[7]("ffzcfAfcfzAGGWGXGz",(0xbd),1))),((ei[7]("tsYbDqYe",(0x4f),5)) .. (ei[7]("DVYDYGYA",(0x4f),5)) .. (ei[7]("YctfYsYt",(0x4f),5)) .. (ei[7]("YcteWVte",(0x4f),5))),((ei[7]("tVDsYbYqzRtqbAffbebz",(0xf7),6))),((ei[7]("bfRzebfbcXGbsWezVYRWcYesXqtWWG",(0x37),4))),((ei[7]("AcGzceVzefcXVRXq",(0xb8),2))),((ei[7]("csteXYeDtAWRVtDbYzqttzDRbXstfc",(0x98),4))),((ei[7]("ecVVVsGeGzsVVeVAAtVDXRGGtfqtcX",(0x54),2))),((ei[7]("ttbGcsbWYVsfzDWq",(0x75),3))),((ei[7]("fWfqfYfW",(0xca),1)) .. (ei[7]("zfszfsfb",(0xca),1)) .. (ei[7]("sGszftsb",(0xca),1)) .. (ei[7]("sRsGsesb",(0xca),1))),((ei[7]("AcRcfscRcGsc",(0x94),2))),((ei[7]("tVDDzfzDsXfYzsRfRX",(0xa4),1))),((ei[7]("tGXYWAWDWX",(0x5c),4))),((ei[7]("ceRbAbAeRc",(0x81),5))),((ei[7]("YcDXDtDGftYYYAYqzRzq",(0x8b),4))),((ei[7]("bfzbctYWVqfVbR",(0xe2),3))),((ei[7]("qAqXXtXRXqYRWVtWDGzD",(0x62),2))),((ei[7]("AfGzGqcfVDctczeqqf",(0xbe),2))),((ei[7]("RDRzRGADRfcsezcGcD",(0x99),6))),((ei[7]("cVRAfbcteXDRbzftVq",(0x64),3))),((ei[7]("zcbbfYfesfzeRsAzRGRD",(0xc9),6))),((ei[7]("zWYzDfDXbezebWbDbW",(0x90),4))),((ei[7]("tXtfRWqAeDbRDzeVfsbV",(0xe7),3))),((ei[7]("RsbDGWfVYGAzczctDXXA",(0x43),3))),((ei[7]("qYceVDecVR",(0x25),4))),((ei[7]("WbfXWRzDqebbfWbGebWe",(0xb6),3))),((ei[7]("XbXcXVWzWGzztAteYfzq",(0x56),2))),((ei[7]("GefXeeRGRbAGqRGDAVctVq",(0xd4),2))),((ei[7]("DfDsDAbe",(0x90),1))),((ei[7]("tcDeDAzYDWbebRYc",(0x2),6))),((ei[7]("eeVDVGeXqRVVXbWWWYXVWAtGDt",(0x73),2))),((ei[7]("AfcqAGVzeeqz",(0x1e),1))),((ei[7]("RYXtVsAfefVX",(0x68),4))),((ei[7]("efVz",(0x58),6))),((ei[7]("eXtWtf",(0x69),1))),((ei[7]("eeGRcGcqcAeb",(0xd),4))),((ei[7]("tqzz",(0x65),2))),((ei[7]("sfRDAzGtAeGfczeGGqeGefXG",(0xbc),2))),((ei[7]("ceAzGzAzecAqGGcD",(0xfa),4))),((ei[7]("efqzqWVRqVXsXztftXte",(0xb4),5))),((ei[7]("zqYfzfzcbWbf",(0x9d),4))),((ei[7]("YqstscRzARRz",(0xc6),6))),((ei[7]("bGszfRAW",(0x15),2))),((ei[7]("VVXXqAXtXsWezf",(0xb7),5))),((ei[7]("bzAXAbctAA",(0xb1),6))),((ei[7]("GcctGe",(0xe),1))),((ei[7]("zWYeYXbWzW",(0xc),6))),((ei[7]("qYeYcqVbVAVzqW",(0x23),4))),((ei[7]("eAtXWG",(0x6c),1))),((ei[7]("AcGscAefetecVAqXVYqXqctX",(0x97),2))),((ei[7]("bVfAsAbWRcsXAYfX",(0xca),6))),((ei[7]("fesGtcbc",(0xc1),3))),((ei[7]("DzWWcVRA",(0x13),3))),((ei[7]("AWbeqfsYfq",(0xa5),3))),((ei[7]("GX",(0xfb),1))),((ei[7]("YcWWYDDfDXbebDsq",(0x7c),1))),((ei[7]("zq",(0x8f),1))),((ei[7]("ec",(0xb),5))),((ei[7]("XX",(0xb2),3))),((ei[7]("Gc",(0x72),1))),((ei[7]("tV",(0xe6),5))),((ei[7]("YAtRtWfqDzDG",(0x7b),4))),((ei[7]("AA",(0x13),3))),((ei[7]("qR",(0x42),4))),((ei[7]("zG",(0x99),4))),((ei[7]("ze",(0x75),5))),((ei[7]("AesYVeGbeWXsGDeztYefVeDVqzqzzA",(0x94),6))),((ei[7]("YYYtzsXsbAzc",(0xe),6)) .. (ei[7]("zYfbczfssVeq",(0xe),6)) .. (ei[7]("sYzGcYseAseq",(0xe),6))),((ei[7]("DfYctfzfzfzXfbbXbR",(0xf2),6))),((ei[7]("zYzszcfDfRstzq",(0xec),6)) .. (ei[7]("zbbtbWYzbqsffe",(0xec),6)) .. (ei[7]("DsYeYssDfYss",(0xec),6))),((ei[7]("GcRDRWGVGDeRqGVbXG",(0xf7),1))),((ei[7]("fzfsfAAfRc",(0xd0),1))),((ei[7]("tsbAecWetVDtRYsbfb",(0x4e),3))),((ei[7]("GGcqcecXeAXeXVXR",(0xab),2))),((ei[7]("YtDeYcDsszbYWVAA",(0x33),3))),((ei[7]("cDceczecXqezXGqqtD",(0xc),1))),((ei[7]("WzWfWetzWRDGYGzczAYV",(0xe),6))),((ei[7]("qAVsYbqtXYqV",(0x47),4))),((ei[7]("XfXRXqWfXGDcYRDqDf",(0x25),6))),((ei[7]("zVDfDcDVzWbVzVbtbYbt",(0x8c),4))),((ei[7]("XsARcbcRbbbq",(0x43),1)) .. (ei[7]("RYRDeecDbcbq",(0x43),1)) .. (ei[7]("RtADcAGRDtbz",(0x43),1)) .. (ei[7]("RXADcccR",(0x43),1))),((ei[7]("RWRGARGtGcRtceeAcXcs",(0x94),6))),((ei[7]("cAADAfADeqGWGfGccbcc",(0xf8),4))),((ei[7]("YXfAzVbfDqDX",(0x18),1))),((ei[7]("fcsDscbGzWztzAbc",(0xdf),5))),((ei[7]("VVXVtfWX",(0x5d),1)) .. (ei[7]("XcqstDWG",(0x5d),1)) .. (ei[7]("esqstztG",(0x5d),1)) .. (ei[7]("ebqAWAtG",(0x5d),1))),((ei[7]("ReXVAGRRRqGDqWbbzeWffRfbtV",(0x1e),1)) .. (ei[7]("XGXfVeRtRWeAcebAzAstfYDY",(0x1e),1))),((ei[7]("ebqsAADGGeAXYDGYVzqz",(0x3e),3))),((ei[7]("eReYeDXf",(0xba),2)) .. (ei[7]("ebeseRVW",(0xba),2)) .. (ei[7]("cbeteRqe",(0xba),2)) .. (ei[7]("cbcqVfqq",(0xba),2))),((ei[7]("etGWcRtRbzfqYYztWG",(0xce),1))),((ei[7]("RYGXebezqtqYXVWRWWWe",(0x1b),1))),((ei[7]("eYtttbWzttYYtctXteWGWe",(0xbe),5))),((ei[7]("AsfVVzsRRtXY",(0xed),6))),((ei[7]("btRYcsRVRVVY",(0x9),6))),((ei[7]("DfYDDqYqYRYG",(0x47),2))),((ei[7]("AqzetVDRVGRq",(0x2f),3))),((ei[7]("szVXcGRDcDeqAzVGeX",(0x57),4))),((ei[7]("ceXRcAefVfeqVcqtXzqeWWXAXqtRWeDWtcDVYfsfYzbtzsAtARAzfDfefXsfRA",(0x7),2)) .. (ei[7]("GqcGcqXDeeVAWDDYVqXeYRXqWGtAWXYzfDbbfqsYYbztzVbtfbbXfesbczsVRD",(0x7),2)) .. (ei[7]("eecXeXtzVcqsXfqeXtYVWbttDWtcfWDYYAzYzfzGRGzVftfAfYGVcfcAsc",(0x7),2))),((ei[7]("bRftAzsfbVcWfGRDeV",(0x11),6))),((ei[7]("tGtctRtAtbbAzXsDDRYfDYsXDADDYeDVYsbVzAzGbYztbYzDzz",(0xc5),5)) .. (ei[7]("WfWGWDtVzRWWWXYWsbYWYVYqDeDzDzYzYzWqtYbtbAbqbbztzc",(0xc5),5)) .. (ei[7]("teWcWAtczcWttAsWtVYqYctYDtDsYAYYsYtDtYzcbYbbzYWDzD",(0xc5),5)) .. (ei[7]("tsWqWRtGzAWqWtYzYzsRYeYqDYDqDzDzDebcbAzctRbXzbze",(0xc5),5))),((ei[7]("zAftczbRAqeq",(0xe),6))),((ei[7]("fDVAbtAfWXWzDVXDcXeWDAAqAYsVqbAGVDcRVtefAqVzsezYXcXtqAsXAscestDcYYeAzbsDqGDbVeqYDGcW",(0xc9),3)) .. (ei[7]("tYAAbtRDfqebqVVYbGXWDAAqRYVeAbVGzYGeXbqYVqAbRVqDXAbWXAzeVYbVcbRqfDVAqtVsbqXzDVADAXDb",(0xc9),3))),((ei[7]("GVVzWYcAqttXeXqtYcXqXqbf",(0x87),6))),((ei[7]("fWstsfRXRXeYVAVeRDReAVeARYRRGGcYGVcsGsceGAccGbGeGqeAVXVAeWAX",(0x7a),5)) .. (ei[7]("fcfGfXVWAcAWAAAtAXRtAcAtVbeqcscbGqceceGeGbGcGGGfqVVqVDVfefVW",(0x7a),5)) .. (ei[7]("fcstfsRVRXVzAsAVAARWRcAYRVRqcWGRXbcsGcqDRcGWGARtGXVtecetRbAe",(0x7a),5)) .. (ei[7]("DsssfsAARXVfAqAfAtRAAAeRRARWcscbXsGWceGfcGGeczcWGtVtAzVcetVW",(0x7a),5))),((ei[7]("XcztztWRzcYXtsfRsfDRfbRs",(0xdc),4))),((ei[7]("RRetcAebVRXWsRVtDRqtGRtWYAVWzVsbqeDWVRqWDRct",(0xc8),3)) .. (ei[7]("tVVWbRcteRRtzGAbeAetGRzWsAAWDAfttGqbGRctzReb",(0xc8),3)) .. (ei[7]("XzfeczXeqzGVfWbAzWRAGtDGDbqAeWcAetRcsbYAbY",(0xc8),3))),((ei[7]("VscWcVXectzz",(0xb3),1))),((ei[7]("VAtzszeRteGWXb",(0x8c),3)) .. (ei[7]("WVqtWzXRzVqWRt",(0x8c),3)) .. (ei[7]("VAftcbXAcAWtqb",(0x8c),3)) .. (ei[7]("sqRtbbYVDeXtbz",(0x8c),3)) .. (ei[7]("tfzGYRfWzf",(0x8c),3))),((ei[7]("WctWYGAtcRqsAVebWYcYebtXqDqDYG",(0xa3),6))),((ei[7]("sRsAsqssssYcVtVzRGAzRbetRcRWADRcAbcXGXGzctGYGVGzGfctGsVteRAsVbVeVVRDAAAqADeWXe",(0x76),5)) .. (ei[7]("sYDDbAfzsffRRqRXVsRsAsRAAXefRqRfRtcAGAXRcAcWGsGbqsRRGVVVVbVbVYXbVeVzRzecVteW",(0x76),5))),((ei[7]("fzRqzbtRVADDVzVVqXADWttAeqYb",(0xa4),3))),((ei[7]("RVRAAbDbGeqAfbtWAVfAXbeWbVtRWzbteeYAGzAtbVGVWzRtAeDVXtRzsefRVzXWbV",(0x24),3)) .. (ei[7]("zVGAbtXWGVtAfbVtRAGRGbctDeVVqbqtqVqRttzWVVWAGtVzDRqeWWzzWRXeebWtDA",(0x24),3)) .. (ei[7]("tRDcXtVzsRbVYWsYDAeeAscbYXGeWtDzWRqVRWbYsAzefsebeRzebtzztXYVftbtzV",(0x24),3)) .. (ei[7]("RWfezRVtYzbeGczWcbtRYcWtXzeXqVcsAzsAsefsebDRRcbtDzbXYVesAYRA",(0x24),3))),((ei[7]("stYetVDVVqAbGWff",(0x20),2))),((ei[7]("RYRAAzGDGWcfGVcWeVeYWVtztWVqqRqcXDWb",(0x8b),2)) .. (ei[7]("RGAeAtAAGVGYcscAVAWfebqDVRDDqzXGXRYX",(0x8b),2)) .. (ei[7]("RVRAGYAqGAGcVXXGXRqYWXeXVGqRqfXetYzW",(0x8b),2)) .. (ei[7]("eXVbVGqYqXXGXAWzqGtfVeqDDcqeXRXq",(0x8b),2))),((ei[7]("AfsXRXseAbRVAt",(0xe2),4))),((ei[7]("sXtqtAsRtYDA",(0xb1),5))),((ei[7]("XRVWVVqq",(0x3c),4)) .. (ei[7]("VDVfqtqc",(0x3c),4)) .. (ei[7]("qqVfVcVc",(0x3c),4)) .. (ei[7]("XWqzVRVc",(0x3c),4))),((ei[7]("scsXVzRtRfqc",(0xf1),6))),((ei[7]("scsXVzRDRVqc",(0xf1),6))),((ei[7]("XYDfYeXXDqYR",(0xd4),4))),((ei[7]("sGWVfbecWVGz",(0x5),3))),((ei[7]("XRcsRRtYsqfD",(0xd6),1))),((ei[7]("bWzWqAbVeRqX",(0x5e),3))),((ei[7]("eGXADqXXqszA",(0x95),6))),((ei[7]("DtYXtVscWfYYAYesVWGAeGGb",(0x2e),1))),((ei[7]("GtfDtsscDYzAXAzzRRss",(0xd6),3))),((ei[7]("qfbeYetDsbWcVtRqXWqs",(0x2c),1))),((ei[7]("YzDfDfzXbXzzbetezVbe",(0x5b),5))),((ei[7]("YsYXctstAfes",(0x14),6))),((ei[7]("WbWctRtzDqDXYzDqzGzz",(0x46),2))),((ei[7]("eVAsRYtcsczGYtzstbzGWeDY",(0xce),1))),((ei[7]("YVGcGszXGXAf",(0x22),4)) .. (ei[7]("YqRbGXbtsqAX",(0x22),4)) .. (ei[7]("YVGcGXzqGWcc",(0x22),4)) .. (ei[7]("YXAWRDzXAGcR",(0x22),4)) .. (ei[7]("YXAVRsbWReRA",(0x22),4))),((ei[7]("XqRfcftD",(0xd7),1)) .. (ei[7]("RVcqqfsG",(0xd7),1)) .. (ei[7]("cDqcGXzD",(0xd7),1)) .. (ei[7]("XqRfAfte",(0xd7),1)) .. (ei[7]("cGGf",(0xd7),1))),((ei[7]("cfqctceRWsDRVXYXzeXt",(0x1e),2)) .. (ei[7]("XXcVteDsVDDcWRqsYVzc",(0x1e),2)) .. (ei[7]("qbXzezWsDAVsWftDqeYD",(0x1e),2))),((ei[7]("eYGsGVesAbcDXqRYGcqGAeAR",(0xe9),5))),((ei[7]("csqGeResWfqDeqDYXcqbYVqtqAbctczWst",(0x6a),6)) .. (ei[7]("czeeXXGqqstseWVXYbVqWWzXDWtffctc",(0x6a),6))),((ei[7]("qbzfzsXWztzt",(0xc6),4))),((ei[7]("qqXGcbtsteeq",(0x45),2))),((ei[7]("fVfXzeAbRcfz",(0xaf),2))),((ei[7]("zWtsYRAfeXVV",(0x4d),1))),((ei[7]("XWGARzqVAqce",(0xf4),5))),((ei[7]("RVsYeesGcWqb",(0xf6),6))),((ei[7]("AXRWbcAGeDsW",(0xa1),2))),((ei[7]("GbczcsVqGAAY",(0xde),5))),((ei[7]("fzYqtcfzDfef",(0xb8),5))),((ei[7]("ReVtVVcYVDVscfXYqeGWefeDGb",(0x4c),5)) .. (ei[7]("XzqXcGqYVfcDeAqtGGqAetGzeq",(0x4c),5)) .. (ei[7]("eVRzXWqVcXeXVfGsXcVzGtqbXc",(0x4c),5))),((ei[7]("GWRcRGXzAWRD",(0xae),1)) .. (ei[7]("GtRcGGXRAbcW",(0xae),1)) .. (ei[7]("fzfeeDAGcGqf",(0xae),1)) .. (ei[7]("XYRfeRAcRDqz",(0xae),1)) .. (ei[7]("VXAAeecVAsbq",(0xae),1))),((ei[7]("fDYVGsGXzVAVRRfs",(0xad),2)) .. (ei[7]("AYYAeVWXAbAtbqec",(0xad),2)) .. (ei[7]("YYRXGDzVRbRfbXGt",(0xad),2)) .. (ei[7]("ecGRAfbsAfcW",(0xad),2))),((ei[7]("bqDAtRzfDeDWzWDRWAsGtzYqstYXYR",(0xa2),5))),((ei[7]("VGRWAceeGYGc",(0x65),5)) .. (ei[7]("VcGXGbeXGVRG",(0x65),5)) .. (ei[7]("VbczRDeXRfGz",(0x65),5)) .. (ei[7]("VbGtRbeeRRAb",(0x65),5))),((ei[7]("sAsDAGRscsGcVYVsRRXAqstcWYtW",(0xe5),1))),((ei[7]("GcsAsYtWfqsGfAWzfbqDcese",(0xfd),3))),((ei[7]("ttsYteYqRVbqbzGA",(0x35),6)) .. (ei[7]("fRtXbDRYbVbqAqfc",(0x35),6)) .. (ei[7]("WeDRscYXbAAfzfzc",(0x35),6)) .. (ei[7]("zsDsRXzDfWGG",(0x35),6))),((ei[7]("WbWqDDDDYzfXYqYqzGzGbqbVbcfW",(0x24),2))),((ei[7]("DzWttGbqYzYWzRDYYRzWDRWW",(0x1e),5))),((ei[7]("qsttcsteDYeqWAWcqz",(0x2f),2)) .. (ei[7]("tWtRcfWfXtVWWGWcqz",(0x2f),2)) .. (ei[7]("WGXRcAXRtDeVWcYGqz",(0x2f),2)) .. (ei[7]("qVqXeetWWRqt",(0x2f),2))),((ei[7]("YYDzYRDzDRDztYbRbWbWbtzz",(0x56),5))),((ei[7]("ssXzeDbqYAGDzfRccVfDfGVeAeetXD",(0xe9),6)) .. (ei[7]("qVzGbAAWbqzzGqftbqeYstAYqDcYGA",(0xe9),6))),((ei[7]("YAstGGbtGWAbftGXGWffAqVf",(0x24),4))),((ei[7]("XWGVGqqDRRRzqfzssetXbGbDVWcfWV",(0x74),5)) .. (ei[7]("RXcXqRGcRXqsRzfVtzsqbetfzsbecs",(0x74),5))),((ei[7]("qftqbsXqzVzDWqbezV",(0xd1),4)) .. (ei[7]("qVYYbAXezDbeWzYesz",(0xd1),4))),((ei[7]("scWeDAAXqAVbGAeAAeeXAbGsqzbGbt",(0x55),1))),((ei[7]("VAzcXYXAfDYVYqRW",(0x5f),6)) .. (ei[7]("YXtWWfbcDfttsbDt",(0x5f),6)) .. (ei[7]("WXtWbWtVWcfVtfYR",(0x5f),6))),((ei[7]("bVffsGsGReesAfAfGDGDcfcbcYcR",(0xcc),2))),((ei[7]("sReAccRRVYXtAsqcqsGfXeWq",(0x5b),4))),((ei[7]("btRzcbRXAWVWAVRcqVAfcRWsVReqDY",(0xbb),6)) .. (ei[7]("sWbWcRfcRAVYsVAAqecWeGWscsceDt",(0xbb),6))),((ei[7]("qzGDYtRXYVVXcAtsebsYfteXtebG",(0xe2),3))),((ei[7]("qfDXctbqYszAAsXXeteVqzVA",(0x68),3))),((ei[7]("sWfqAqRYDeYXAftqGebbRWYVbbVDRG",(0x2b),3)) .. (ei[7]("eWWqbqqWbVWXVfVXbeXfGWWVffGtzG",(0x2b),3)) .. (ei[7]("qDfqDqXWqXWXcffqcesbqYGVqbzDbG",(0x2b),3))),((ei[7]("VsVRqYqXXYefWststsDXDXYD",(0x28),6))),((ei[7]("szzVsXfDsVfsft",(0x6c),5))),((ei[7]("sRRWtqfqbAYRsqAezcRzGzbX",(0xb2),2))),((ei[7]("WDzRbVzDsRff",(0xa8),1)) .. (ei[7]("DYbAfDzesAsV",(0xa8),1)) .. (ei[7]("tGbezDbs",(0xa8),1))),((ei[7]("GecqGeGW",(0xf),5)) .. (ei[7]("GecbXRAf",(0xf),5)) .. (ei[7]("ARGAcAcR",(0xf),5)) .. (ei[7]("ccXbcfcW",(0xf),5)) .. (ei[7]("GAXY",(0xf),5))),((ei[7]("XD",(0x9f),3))),((ei[7]("WbWztsWVzWzG",(0x6b),2))),((ei[7]("csGRzszqYGsGfttAtbYRszDA",(0x60),1))),((ei[7]("VbAGGbqXzssqeVYWstWRzAWfDX",(0xc2),1))),((ei[7]("fYcWeDstceVGRDGXVWReXGXq",(0x44),4))),((ei[7]("fcsVssRYRfRRAeAz",(0xf0),2))),((ei[7]("bssXeXAzcbqsRVAbWsesqetV",(0xbe),6))),((ei[7]("WfRWbVGbfYceAAzDsVbeXzqXAczbettGqzWzcVDfqYRe",(0x5),3)) .. (ei[7]("czVWWVbfzYcesAqYYVbeqzAqRGqzetXcXsfWVXtDVDGe",(0x5),3)) .. (ei[7]("zsRWceezAtGRsecfqXfRVbqXGAqfYbAcefXWqqcsWYWe",(0x5),3)) .. (ei[7]("AzAAGDGsWGYVeecYVWeGttAYfReVRDfYAtcVtftsGe",(0x5),3))),((ei[7]("cAARXGeRqbtz",(0xc8),6))),((ei[7]("WDDzsYDfYeRVbfYXGRbXAYef",(0x19),6))),((ei[7]("XXGezYtsbAbsqc",(0xd9),1)) .. (ei[7]("ztDWVXGceAXRAt",(0xd9),1)) .. (ei[7]("XfcWsYtfbcbYDq",(0xd9),1)) .. (ei[7]("cXRqVXeYVbqRqs",(0xd9),1)) .. (ei[7]("YAYAVYVDVsqRXc",(0xd9),1))),((ei[7]("GqXAeXGzAR",(0x59),5)) .. (ei[7]("eRfssbstWq",(0x59),5)) .. (ei[7]("fffsstfVtq",(0x59),5)) .. (ei[7]("sRsssz",(0x59),5))),((ei[7]("zbDRDsAYqVqtcsXqcAeGcYcY",(0x51),1))),((ei[7]("bGWVWzsqWGXeAfqcefGecfcW",(0x34),1))),((ei[7]("XsXAqcqRqY",(0x34),5))),((ei[7]("AYVfXVcAeYcseecRcqqGztzV",(0x7b),1))),((ei[7]("VstbtDqAzqbWXRztYeWszeYAtffYsbDzfXRVDGfD",(0xbb),4)) .. (ei[7]("YYqWWczYqqYDbceDcfceeteGVcecVAqGVVqzqA",(0xbb),4))),((ei[7]("fW",(0x20),2))),((ei[7]("eYbfsXfqDeDztsARRVVetDDD",(0x83),3))),((ei[7]("WVbszYbcYcWGsWDtVVRGVqVG",(0xe),1))),((ei[7]("DzsbftYzAtsXzbsDAYzXcVet",(0x7),4))),((ei[7]("VzzbstqzYzDtcVWfbzVtczezst",(0xd0),3))),((ei[7]("tcVWYYRRAefDbcYqebecqebz",(0xd5),3))),((ei[7]("zqseAVzGDcfq",(0xcf),3)) .. (ei[7]("XVfeAVGccGfq",(0xcf),3)) .. (ei[7]("bVXqGVAccRfq",(0xcf),3))),((ei[7]("tYWsDqfA",(0xbc),1)) .. (ei[7]("tGWAYADt",(0xbc),1)) .. (ei[7]("WzzXYWDX",(0xbc),1)) .. (ei[7]("tYWsDqfA",(0xbc),1))),((ei[7]("WADszczXYWeVXfYVDteGWf",(0xa7),3)) .. (ei[7]("WtDGGAfseeqDccADqXft",(0xa7),3))),((ei[7]("eYXDqGqq",(0xae),5))),((ei[7]("AfVbeVqfXsXsWc",(0x2c),1))),((ei[7]("AVsfsescRXRcRGcYAfAqAeGqcRcecz",(0xdc),4))),((ei[7]("AqAqzesVGcbXGbeGsfGGcARceDXcGW",(0x73),2))),((ei[7]("tfztsRDDRXRXYzAzscztAAssbDcWce",(0xf7),4))),((ei[7]("zVVezftYcYqbqstzWW",(0x91),3)) .. (ei[7]("cqcXbfDDfYebefsbYW",(0x91),3))),((ei[7]("eeeesGGcVARVVYXRGzXftscbWztXeq",(0x45),2))),((ei[7]("tqssbqWAbAzsWYfAzRYGzqfeYtbVzc",(0x82),5))),((ei[7]("YezeGqRVfXecAbRWqzGDetXXVAeYtc",(0xc2),6))),((ei[7]("AbqXeeGt",(0x76),4)) .. (ei[7]("VAXXAcVV",(0x76),4)) .. (ei[7]("cqAGXGqt",(0x76),4)) .. (ei[7]("AYqceAGz",(0x76),4)) .. (ei[7]("qqXG",(0x76),4))),((ei[7]("AtXVVARRqXVWRtqcXfceeeqqcseYeA",(0xc3),5))),((ei[7]("efqbqDXWAYtssDDXzRcXWXGVzRVGtq",(0x8f),3))),((ei[7]("zebecqAVsXVcGbAWXzAVGttDXDVtDq",(0xb2),6))),((ei[7]("fWcsRRfcVtAAcbqcADeeWs",(0xd8),6)) .. (ei[7]("bYfYebGzRfqDGeAsXcGY",(0xd8),6))),((ei[7]("DYDYVtWDYWqzDGzXXcDVYzttzWsRDY",(0xee),2))),((ei[7]("ReqqebGfRqGtXARbGGtDsefWDczVYt",(0x88),1))),((ei[7]("tYzXsctX",(0xf4),4)) .. (ei[7]("sWbYtVsf",(0xf4),4)) .. (ei[7]("fWtRsRbX",(0xf4),4)) .. (ei[7]("ttfAzsDD",(0xf4),4)) .. (ei[7]("fesR",(0xf4),4))),((ei[7]("XbXYAsqeGeWVRcDszYVDRWcADqcRtX",(0x8e),3))),((ei[7]("DtfXbYbGtXtDbYYAtRzGYqteztDVtc",(0x9a),5))),((ei[7]("zXbXetGWRDVqGRAYXsVYVztDqceDDV",(0xaf),6))),((ei[7]("GcGcbARGcRfecDVsRYqGXfAbXseeGV",(0x66),2))),((ei[7]("fDbectRXsGeV",(0x10),6)) .. (ei[7]("fDzVctRXARec",(0x10),6)) .. (ei[7]("YXzXctAWsDeq",(0x10),6))),((ei[7]("fqeccesAqsVDReqeVYAAXteXGGWRtz",(0x4f),4))),((ei[7]("AVqeeVcDXDAzeRGGccqtfVbsYGbqzW",(0x77),1))),((ei[7]("GsGsbbRfczfRGqVYsXVteDAzeGXWGR",(0x6a),2))),((ei[7]("etctGfXYcAAb",(0x6c),5)) .. (ei[7]("eVRVGDXqADcV",(0x6c),5)) .. (ei[7]("eYcbGbXqAzAW",(0x6c),5))),((ei[7]("GcctAceWAVcetcsczeYWbqWfbbDXtY",(0xa6),1))),((ei[7]("cDqDqXGVXcqzGscbAzVqGDRRVbGtGX",(0x54),5))),((ei[7]("GzGzbDRYctfbGcVWseqYqXRqcqqXGD",(0x6d),2))),((ei[7]("WVWtVczztGqX",(0x21),2)) .. (ei[7]("YWDWVAtRzbqX",(0x21),2)) .. (ei[7]("XADsVcDtzfXD",(0x21),2)) .. (ei[7]("zzzzXD",(0x21),2))),((ei[7]("qYXYbbYztfsDYeDsRcfAsDGbRfbqeY",(0x1b),6))),((ei[7]("WffqzXYDfebADcztfWDDbfWzbAYbYY",(0xe),5))),((ei[7]("GWWRqRcR",(0x5b),2)) .. (ei[7]("XsGGqetb",(0x5b),2)) .. (ei[7]("qWWbctWb",(0x5b),2)) .. (ei[7]("GYVzWDcf",(0x5b),2)) .. (ei[7]("tttt",(0x5b),2))),((ei[7]("YtztGYRDfzeWRGsbVAAzGtXfeXVftW",(0xcd),6))),((ei[7]("RYcXzVtzWDAAWAcsqbqVeAVtYDfVXV",(0x9c),3))),((ei[7]("WetetVWc",(0x35),6))),((ei[7]("qVqRqDqR",(0x40),4))),((ei[7]("eReRXD",(0xb4),2))),((ei[7]("sqzzzYbc",(0xe4),5))),((ei[7]("czAqARAV",(0xf6),4))),((ei[7]("fcsWRsfe",(0xde),6))),((ei[7]("zsbsbRzfsYsRRXsz",(0xd6),6))),((ei[7]("ebqXqAtWtR",(0x3b),5))),((ei[7]("fVstscfRAAAXcc",(0xc6),1))),((ei[7]("tWDWYXDqDDDfDXDs",(0x52),5))),((ei[7]("YbtXWsWfWAttWVDV",(0x44),5))),((ei[7]("ez",(0x7),1))),((ei[7]("XsqDVcXqcR",(0xf2),3))),((ei[7]("tDtRDbDtYcYfztzYss",(0x40),2))),((ei[7]("qtXYXYXGXbqbqsqzqf",(0xae),5))),((ei[7]("XDeGeVXt",(0x37),1))),((ei[7]("ReGz",(0x86),6))),((ei[7]("bGzzztzVRz",(0x9f),4))),((ei[7]("sAAW",(0x99),6))),((ei[7]("ebAAAAGReG",(0xe5),2))),((ei[7]("YGzzzsbcbtfffcsAbb",(0xe3),6))),((ei[7]("ARAqGcGsetceeseAXV",(0xba),2))),((ei[7]("XGWYtszGbRfeffsVRfsVAVAWGA",(0xc0),6))),((ei[7]("zWzAbVAWAqcDGeeYeeeYqYVfqX",(0x7a),6))),((ei[7]("AfsefXRDAARqRzADAWAt",(0xd4),4))),((ei[7]("zbAcAqRbRWGbecebqXqf",(0xeb),1))),((ei[7]("fbebGesDeGGRRYqtqV",(0x46),4))),((ei[7]("YY",(0x4b),3))),((ei[7]("DADAVsWRYfqGYWbbWt",(0x12),2))),((ei[7]("bcbDstsb",(0xc4),1))),((ei[7]("zbDADXzbDcYzsXtVYesftGYWfVWAWs",(0x28),5))),((ei[7]("RfReRcGtRV",(0xbc),6)) .. (ei[7]("GXeqWqbDcY",(0xbc),6)) .. (ei[7]("GtWbqDeRDt",(0xbc),6)) .. (ei[7]("XeVccVtAqY",(0xbc),6)) .. (ei[7]("cses",(0xbc),6))),((ei[7]("AAeYqDAzqzebRXqVeeRfeGqWcVVAVs",(0x40),5))),((ei[7]("bXtWYYsfWXXzRGesXVfbfGtVYqXAGYfbWDbzfDDeWGDbsADttGAYXqqDGcecAeeWRq",(0x38),1)) .. (ei[7]("WtzRDetffYXfefcAefqGVqGsAXYtbfefVXYDfezcbYtqDqfsYbefRWqzeAGqRRGq",(0x38),1))),((ei[7]("WAfcfcDeWYDYzzteYsADeGXDcc",(0x3),1)) .. (ei[7]("ffbWYDbDYXRqqWXGqqtsWetzYf",(0x3),1))),((ei[7]("cRXDVYfs",(0x56),5))),((ei[7]("DGfcAeGXsAVAeWRfVqcebeYRzDfcGcXAXDcGqstfeADGDcVsWG",(0x46),4)) .. (ei[7]("ADfAeeeGsAVqeWRzqXeXAsXsqfGYVYVRcfqstsebXzDVeAWtYf",(0x46),4)) .. (ei[7]("fbARGDsbAXefRDqtXtADqqqDGtWtqRGqWfqzeWXtDteqDADb",(0x46),4))),((ei[7]("fVRAVeGWcGXsGRcYttVVVDDqqztYzs",(0x95),6)) .. (ei[7]("GDRtVeGeAGXseDcXttXWVDDqXRqYzs",(0x95),6)) .. (ei[7]("RDRRVcGsADXfezGGtzqsXbDeVetbbt",(0x95),6)) .. (ei[7]("AXRtVVGsADXfcActttqbefDeqGtzzR",(0x95),6))),((ei[7]("zAfbttfVseDbfGRbYAAYszbW",(0xc3),2))),((ei[7]("AqVRVXGXcDAXezRDGtVe",(0x81),1))),((ei[7]("cY",(0xbe),3))),((ei[7]("DbbVAb",(0x10),4))),((ei[7]("XYfYGzVfGGcsXtAqVstY",(0xd3),6))),((ei[7]("bcRGVAXqGYRDGW",(0x77),1)) .. (ei[7]("AqqteqcYVYADeR",(0x77),1)) .. (ei[7]("XtefRbqAVc",(0x77),1))),((ei[7]("XWXXWzWRtz",(0x81),2))),((ei[7]("bzcqGDfzGG",(0x36),4)) .. (ei[7]("GVbfRActff",(0x36),4)) .. (ei[7]("ReAcbXcXGf",(0x36),4)) .. (ei[7]("bYGcRAfzeD",(0x36),4)) .. (ei[7]("cb",(0x36),4))),((ei[7]("WGAsbbGqAcVtDDYefV",(0x1c),3)) .. (ei[7]("bVtVceGtcbGAbVqDqt",(0x1c),3)) .. (ei[7]("RVAfRWeAqRqfebzqWA",(0x1c),3)) .. (ei[7]("GzsDDAXADsXbRVWA",(0x1c),3))),((ei[7]("AVsAbzRtcVfs",(0xab),2)) .. (ei[7]("ARRGbWRXcqfR",(0xab),2)) .. (ei[7]("GfAsbtRVcVfb",(0xab),2)) .. (ei[7]("eAezeXVtWbDV",(0xab),2)) .. (ei[7]("qtVA",(0xab),2))),((ei[7]("bVsVesRVsbqYcRefXV",(0xdf),6))),((ei[7]("AWAWYqfXAVbtAscefRcWGVsGVtcbRq",(0x81),2))),((ei[7]("tYRtAXbVVc",(0x12),3))),((ei[7]("GzWfXYGXWzXq",(0x85),4)) .. (ei[7]("GtWsqAcWqYXs",(0x85),4)) .. (ei[7]("GzWzqcctWAqs",(0x85),4)) .. (ei[7]("GzWDWq",(0x85),4))),((ei[7]("GYebfRAqGDsVGXesAWXAeVGf",(0x6c),2)) .. (ei[7]("cbRqfAGDVDsGVseARXVfXtGb",(0x6c),2)) .. (ei[7]("cGcGfRAAesscetqfADXGqcGb",(0x6c),2))),((ei[7]("XzRfcDqVcqRqqbsbzGtXbYfYWf",(0x75),5)) .. (ei[7]("AccVqcAYRDDYztAYAYAGAbRbRc",(0x75),5))),((ei[7]("YeztzYbbzXzRfYsGstbc",(0xde),6))),((ei[7]("bXWWWfbzDfWcztYeWf",(0x21),5))),((ei[7]("bYqAtbbqYbDR",(0x59),3)) .. (ei[7]("bDWcqbsqqbXR",(0x59),3)) .. (ei[7]("eDYAebGeRbXR",(0x59),3)) .. (ei[7]("GYVcWbzXYsVR",(0x59),3))),((ei[7]("VYVYVcqDVX",(0x32),4))),((ei[7]("fczVGAsYbqeDstGzVqRtGVXA",(0xe4),6)) .. (ei[7]("bsYAGRsYfRezAbsqVVRfAfXR",(0xe4),6))),((ei[7]("zWWWDWscDXtestYXWDfVWWtb",(0xab),5))),((ei[7]("AfetXV",(0xe9),6))),((ei[7]("Vt",(0x7f),5))),((ei[7]("VXDYzXXWYRfDWAVb",(0x3),2)) .. (ei[7]("WsWqqGYAbfWDYXff",(0x3),2)) .. (ei[7]("WbqftzzbXGbcYDWf",(0x3),2)) .. (ei[7]("DYYqXDzeDVWAsD",(0x3),2))),((ei[7]("VcVcqYqGqs",(0x3a),4))),((ei[7]("tfzqfGWtbtfGYcsbbzYYbGbX",(0x86),5))),((ei[7]("RYccqDbtbs",(0x6e),4))),((ei[7]("GzGcRzeVecAAff",(0x72),2)) .. (ei[7]("sfeYVYRcqAXsGW",(0x72),2)) .. (ei[7]("AXsceGqsAYXeqA",(0x72),2)) .. (ei[7]("etGARfVRcAAseA",(0x72),2)) .. (ei[7]("GRVfRGVWXbGt",(0x72),2))),((ei[7]("XW",(0x90),2))),((ei[7]("GAXttAcRqqtVeRWzDcVfYAYf",(0x8b),4))),((ei[7]("DRWVqt",(0x28),2))),((ei[7]("WA",(0x6b),5))),((ei[7]("XzXVYtXDqbzAteWbfzGR",(0x6f),6)) .. (ei[7]("tVqRVVYAqXtqbDWDYcss",(0x6f),6)) .. (ei[7]("etDbXYVAzYXqDAbGYbtX",(0x6f),6)) .. (ei[7]("qVebDqVAtGzeDWDVfsYW",(0x6f),6)) .. (ei[7]("VeWfYfWYqqbDWXYefe",(0x6f),6))),((ei[7]("RXAqGYGscY",(0xe2),2))),((ei[7]("YGtesRzDDVAtbAfeGXfRAzec",(0x15),6))),((ei[7]("eDtGtVWt",(0x67),1))),((ei[7]("ARRYVfsqeWXWYzRDADAYRt",(0xbf),6))),((ei[7]("zAsAfAzG",(0xc0),3))),((ei[7]("fYbWzDzWWReVAsGX",(0x64),5))),((ei[7]("AXRtRV",(0xed),4))),((ei[7]("YVfeGfqsYqzqYz",(0x15),6))),((ei[7]("WDVeqAqc",(0x48),4))),((ei[7]("GWGVqsDRRtRsARsf",(0xcb),6))),((ei[7]("bXfRffbz",(0xe9),6))),((ei[7]("RffDeYWzbAfDfWzq",(0xef),6))),((ei[7]("zVDqztzD",(0x9c),4))),((ei[7]("fcsDzctRVDVVVfWt",(0xa4),2))),((ei[7]("bYftfYfGff",(0xf6),5))),((ei[7]("zDRXXRWsGDVbtzescz",(0x7f),3))),((ei[7]("YszWtcsGfeDeADfAzbAfRAbAAcebfc",(0xa5),2))),((ei[7]("qzeGGGqVtDcqWbWDVWttWAqftfDVXGYVfbtWfAsRDs",(0xec),2)) .. (ei[7]("XcXcGAVGWRceWDDsVYtbWqqADGzRXVztbetWYXzRDR",(0xec),2))),((ei[7]("sWDzsqbXYc",(0xd8),2)) .. (ei[7]("tXftRcYtsR",(0xd8),2)) .. (ei[7]("scbDDqsXsD",(0xd8),2)) .. (ei[7]("zsDzRbAzYs",(0xd8),2)) .. (ei[7]("sD",(0xd8),2))),((ei[7]("YfztzYqsXYqtbGWYtDbWYRWszRtzYGzfYWtAsDtWYq",(0x16),5)) .. (ei[7]("YsbszqDqzzzRbRYWttbYWbtRzGYAWczftGWAsVWYYe",(0x16),5)) .. (ei[7]("YXstzDDDzcfqbfWetWbWYqDGzctDDDzfYWtbsbDctV",(0x16),5))),((ei[7]("sRAsVsRseWXeeRGRtWeYqtDcfeRccWRstXttfRtRtVRDYAfeAV",(0x3f),6)) .. (ei[7]("tbtGzztcRbAAXeeqcetsqzVDYtVGqGzeDcWVfAYYtqRDbXzbAq",(0x3f),6))),((ei[7]("RDVqXzVARRGqXYRtzeWszbzsDWYDtezfWqWYbG",(0x8e),1)) .. (ei[7]("DbYADYbWbtbssYqfzWfYWsfDsGbYtAtDseYRXV",(0x8e),1))),((ei[7]("eDsbVstsXXWAbVVAGYbYcYYsYAXVXqVebsbtDsctzcfGVcVeWWbbRszsRXDcAVqAbtGYsY",(0xe2),3)) .. (ei[7]("sDDbqtsAWRDcXefWsbfsfsqXfGAVWADtVYAYWfYGqVGqtetsqYefttcAtRVcGXVDsbef",(0xe2),3))),((ei[7]("bqRqcAfceYczseVfVVRGeYVA",(0x3f),4)) .. (ei[7]("bVGeezfVeVczsGVDcWRcVAVD",(0x3f),4)) .. (ei[7]("bVcfGWfeeYAqsDGGVXRccqeR",(0x3f),4)) .. (ei[7]("bcetGYfVeVczseeceVRGcGqW",(0x3f),4)) .. (ei[7]("bqeWAVfVeAcVseVeeYRAqtcX",(0x3f),4))),((ei[7]("sGAbzAGYRzfWAGAesbcYGcRRqAXRAc",(0x74),2))),((ei[7]("sRctqGqbGAeYqq",(0x52),5)) .. (ei[7]("ceqReqGsecqYGY",(0x52),5)) .. (ei[7]("XfeXcfXfeb",(0x52),5))),((ei[7]("qbccRRqAzAzRtWzGsbeX",(0x79),5))),((ei[7]("RqGbVGtX",(0xf8),6)) .. (ei[7]("eAsGGqqY",(0xf8),6)) .. (ei[7]("sRVzGbRq",(0xf8),6)) .. (ei[7]("RessVcGs",(0xf8),6)) .. (ei[7]("RAcYqY",(0xf8),6))),((ei[7]("XsXtGsXbWsccWtDVeqtfzWqszstqXD",(0x17),2))),((ei[7]("ccqtXsqVWY",(0xca),3))),((ei[7]("qVfGAfGzcWVXRA",(0x73),3))),((ei[7]("qGqGtfXGXqWADA",(0x83),2)) .. (ei[7]("WfqWXzqeWzWVWY",(0x83),2)) .. (ei[7]("VXqbXVWDWRWX",(0x83),2))),((ei[7]("qAXqqVWAXeWttzWGzAbAbqtqYDDzDVYt",(0x57),4)) .. (ei[7]("qAXcXDYcXXtYWsWGtGDbDtDVDzfVDqYf",(0x57),4)) .. (ei[7]("XGqqXGXqWGWttGttDDtXtXfzYYYRDq",(0x57),4))),((ei[7]("fsGAcqszVRczRzcqqYAbVDXz",(0x49),4))),((ei[7]("zqfffcAcRAGV",(0xd2),1))),((ei[7]("tfbRbqfcscffAzRqAcceGVeYVqXRqD",(0xac),1))),((ei[7]("WsDbbzbqbsbGfWAcRsAf",(0x9b),1))),((ei[7]("sRRcAYARAeGsGXczVe",(0xd4),2))),((ei[7]("YDsRbsDYztssDbWVDqbetcDY",(0x14),5))),((ei[7]("VAtttXqszcDsXsYtbfWRzbfs",(0xbc),4))),((ei[7]("fbRceeRDGcqAcVAVWbcscfDt",(0xbf),6))),((ei[7]("tRWDVtDctDqzDWbWXRzGbcWV",(0x3),2))),((ei[7]("fWzGtAsYbGDefRARzWsWscbf",(0xbb),2))),((ei[7]("YDfefXRbWeVeYfWWAVGzGDXG",(0x7b),3))),((ei[7]("RXVsqccsVbqcctqteDGRqsVs",(0x4a),5))),((ei[7]("WfsAfAqDszRVGeRYDtfGWqXb",(0x94),3))),((ei[7]("fVbsDfRWfsYAfqAbzVAYRffb",(0xae),2))),((ei[7]("bcfRcqfGfXVRGqRqXfVzcAtW",(0xce),6))),((ei[7]("bqfcetfVsDVcctAtXAcYeetD",(0xcb),6))),((ei[7]("WfzqDtbXfsqAWzYXAtDVzzXA",(0x78),3))),((ei[7]("AqsRAbRVsstszRqbtAfRXDfc",(0x1a),3))),((ei[7]("VVAfAXXcRXzcWAbGbcDYDtYq",(0xb8),1))),((ei[7]("YqsftVbGDeDGfqXcXRRDeqVX",(0x19),1))),((ei[7]("WVtGsWteDtRGfWzWGRbcfXez",(0x1c),6))),((ei[7]("WsYzzVtYfszeDbRGRcYYRbRq",(0xe8),4))),((ei[7]("cYDXVXsscXteAfAWfVXzAtcG",(0x3b),3))),((ei[7]("cRcDfRAeVYseeqVbRXeXWWGR",(0x6b),2))),((ei[7]("bbGRAtffcqGDsbVRGVRbVcqV",(0x3a),4))),((ei[7]("DbDqYfsAWGWcAeXXXtGAeDcb",(0x2f),1))),((ei[7]("AfseVYADsXqeeWGWWRcGqVDz",(0xbc),6))),((ei[7]("fbeGVccqeVRGVcRAGzqesXbG",(0x72),1))),((ei[7]("DqWGfcDzYRRsbRYGGtsYsYcG",(0x23),6))),((ei[7]("qYsGftWcbXscbbWzYGstYDVb",(0xe8),1))),((ei[7]("RtAfeARfGDqAeDGcWYcseAtX",(0xc1),6))),((ei[7]("ebtAtVVbtRWeqbYfYqXYDcYA",(0xa9),4))),((ei[7]("RXVGeVRAesqDcXqseWGGqtVAGWXfet",(0x49),5))),((ei[7]("RsGVqqGzeVWcVXcXDsqtXGzW",(0x9d),6))),((ei[7]("DGYGeYsYYeGGcGVfRbsDeqYe",(0xbd),3))),((ei[7]("GReqWXebqqDeWWqWzRXGXAfz",(0x7c),6))),((ei[7]("csGtsWeGctRYcXqXAsqAXGGe",(0x64),2))),((ei[7]("RcqzqVGVctAAXAGYAftDzszV",(0x86),1))),((ei[7]("eeGzcYqesqbRYGfDbtbYWzWe",(0xc7),1))),((ei[7]("XAYYftWsfczstsbtsfDRfbRs",(0xdc),4))),((ei[7]("XGGqGcbXVeWfVDqDsbbbDzqW",(0x81),3))),((ei[7]("bAzYtDfebYDbbGRtYAsXsDbt",(0xc2),2))),((ei[7]("XGzVDqWRfezRtGsXRWDRsGRY",(0xdd),4))),((ei[7]("qeqXGAWVtRcXXADAVtDstqqR",(0x2a),2))),((ei[7]("VfVAAYXsWDGAqYtYccXXXVVt",(0x40),2))),((ei[7]("tqsRsYDVAtfVYXGzGbzVAXGR",(0x2),4))),((ei[7]("qYcGzttYstzstsfGfbWXsXsf",(0xfc),5))),((ei[7]("zczqWRfesstqbRRRYWsVfezf",(0xcb),2))),((ei[7]("DADeqfzGbbXeYfffWqfcfsDD",(0xed),2))),((ei[7]("YqzcGtzVbDccARRtVAGYeWXt",(0xeb),6))),((ei[7]("WztGszbWDAAWfDYXGcsRbsef",(0x18),6))),((ei[7]("zecWRcbsGAGqfRecGWsReqqW",(0x2d),4))),((ei[7]("DqDttGzsWsYYAqqbqfczVWcW",(0x2b),1))),((ei[7]("RXqDqWAXWzWbGGWtXYccDzDc",(0x71),4))),((ei[7]("VqWRettDYbVRtzzzqezGDsWW",(0xf),2))),((ei[7]("fbAfAssDVVGqsXetcfAWXcVf",(0x46),4))),((ei[7]("zWszDYsGsfYssfGzzVRcAcfz",(0xae),2))),((ei[7]("XRXYVWDYtsqWtqzqXfbzfbWG",(0x5),2))),((ei[7]("AfqqXfcWVDRsVRRXRXqqzsbq",(0x73),1))),((ei[7]("cYebWtcGeftcXRXWYsXYXcbY",(0x8c),6))),((ei[7]("VYRqAAebcYAqeYAYReXqcbRbXzcGRV",(0x63),5))),((ei[7]("XeVzqtXDqGqq",(0x40),4)) .. (ei[7]("VcqbXeqzqAqA",(0x40),4)) .. (ei[7]("XzqRVeVX",(0x40),4))),((ei[7]("AtRVAbGfcDAD",(0xab),6))),((ei[7]("VbtAtADG",(0x6d),1))),((ei[7]("tcXXWzWGttWbYctztfDR",(0x5c),4))),((ei[7]("bzzczAbfsebbbcbcbXffsesAsAsR",(0xa7),4))),((ei[7]("ttfbzVYsfsWe",(0xfb),1))),((ei[7]("cqqqGqesGcGsqVzcszWszR",(0x9c),1)) .. (ei[7]("XeGecfRXeGGRcbtqzWfVYD",(0x9c),1)) .. (ei[7]("VqVAVYAYGqXVGszeWAzAbA",(0x9c),1)) .. (ei[7]("cYVAcDeGGzARqWbzsc",(0x9c),1))),((ei[7]("tzDtDXbR",(0x92),1)) .. (ei[7]("WqYzDGbe",(0x92),1)) .. (ei[7]("zVYfYqbG",(0x92),1)) .. (ei[7]("WeYDDcbR",(0x92),1)) .. (ei[7]("tzYGDAbs",(0x92),1))),((ei[7]("YeYsYffG",(0x46),2)) .. (ei[7]("YAYcYezz",(0x46),2)) .. (ei[7]("DAYbYefW",(0x46),2)) .. (ei[7]("DAYDzGfD",(0x46),2))),((ei[7]("RGVWVqetXVXA",(0x26),1))),((ei[7]("WzXsXb",(0x46),4))),((ei[7]("DYRXqzqcGYcq",(0x7a),1)) .. (ei[7]("VtReVsqRGDGD",(0x7a),1)) .. (ei[7]("XWYfsqcsVGcY",(0x7a),1)) .. (ei[7]("AVVWqzczqWRf",(0x7a),1)) .. (ei[7]("AWVXXcfc",(0x7a),1))),((ei[7]("tftRtADtYbYWDXfY",(0x4d),2)) .. (ei[7]("WfWXDsYXDDDqYbbA",(0x4d),2))),((ei[7]("AWceceGAGXcb",(0x93),5))),((ei[7]("WWtctX",(0xdb),5))),((ei[7]("sWtqVe",(0x5c),1))),((ei[7]("VzVbVW",(0x11),3))),((ei[7]("VGWAWqqfzADqXbbRDVWbbcfV",(0xba),4))),((ei[7]("ebeWVWVRqRqWXRWz",(0x66),6))),((ei[7]("cAqRqVebDRWVVzYsWe",(0x99),4)) .. (ei[7]("csWVtXeYYtDVVbYbte",(0x99),4))),((ei[7]("tzXqeVDsWqqWtezeXzzGztWc",(0x7),2))),((ei[7]("eYGRGsXVRVAVXGRYRXqeAVcs",(0xec),5))),((ei[7]("VfARcqqefAzqWzbs",(0xc1),1)) .. (ei[7]("AqetADRYtbsefWYY",(0xc1),1)) .. (ei[7]("GGAWXDARsttsbtzz",(0xc1),1)) .. (ei[7]("VzRARsqeszbAWbzY",(0xc1),1)) .. (ei[7]("ADeecWARtRzGzb",(0xc1),1))),((ei[7]("WqYRsfztzsAtYVbYGVRAfDeA",(0x15),6))),((ei[7]("ecXctYVcYDWVqADYzR",(0xae),4)) .. (ei[7]("eVWGDeVeDDDzqcDbzc",(0xae),4))),((ei[7]("eDcesDGfVVRfeeqsAcXbVfcD",(0x61),2))),((ei[7]("zGYXAcbtRWczRGAReX",(0xd),6))),((ei[7]("RGVXefGVcDGYefAVcqtesRfRYesGDY",(0x83),1))),((ei[7]("tVtcAAzsfbesYtYXDVqG",(0x62),3)) .. (ei[7]("cGcAAsWbYDftVqWezX",(0x62),3))),((ei[7]("zqzqeWRzRDVccfGcXz",(0xea),6)) .. (ei[7]("zVfYcVAAsDVAGRceXt",(0xea),6))),((ei[7]("ReARYVGsAYbbcAcqfGeeGfRteRVGAtefqtGRqeWqcX",(0x54),2)) .. (ei[7]("AWRGzWszGcbzARAtfeczVeseqRVAAYVzVWGcWVtVcc",(0x54),2))),((ei[7]("GcXeXGGDqbRzVbGWAD",(0xd7),5))),((ei[7]("XsVecWDWXYVWtsDAqWtbYWXs",(0x1a),2))),((ei[7]("tDYeAVRD",(0x18),4)) .. (ei[7]("YRfzRVzz",(0x18),4)) .. (ei[7]("AYfRzWAf",(0x18),4)) .. (ei[7]("AzYDfGAt",(0x18),4))),((ei[7]("scRXRfGWGc",(0xc0),6))),((ei[7]("XeqXYcqVXbbb",(0x88),6))),((ei[7]("VGRWRAeqGXAGef",(0xe5),5)) .. (ei[7]("GsGseAAWAWebce",(0xe5),5)) .. (ei[7]("AReGAfcVetcsRR",(0xe5),5))),((ei[7]("RDcVcbVAetebcqqXtsWGYW",(0x11),1))),((ei[7]("RcVDebVeAYRXXYRqzYWcsbbc",(0x90),1))),((ei[7]("cVVcDbqGqRzttettbG",(0x84),6)) .. (ei[7]("cbqeDtXtWAzWtYXYbc",(0x84),6)) .. (ei[7]("czVWDYefVRYqqbWzbG",(0x84),6)) .. (ei[7]("eqqzYqtGXYbG",(0x84),6))),((ei[7]("WsXXVeYVzGqXDVDXWR",(0xb),2))),((ei[7]("XtDRbVDVzbsezXDXAszGfRcD",(0x2d),6)) .. (ei[7]("DWXAfWWcDssGtVDXAbYebcct",(0x2d),6)) .. (ei[7]("WcWAfDWszYsGzXbVAzzWbfcW",(0x2d),6))),((ei[7]("VcVWVRVVqz",(0x39),4))),((ei[7]("YVzYfAbfWRDXfReYVRRVXceq",(0x18),1))),((ei[7]("GecVczeAADVeVRqAXVXsWAWADY",(0x4a),6))),((ei[7]("zqtcWqzAYVtq",(0xa9),5))),((ei[7]("zesbRGRcGcAWRWAARbRGRY",(0xfc),5))),((ei[7]("XeXYXYXetVtADV",(0x46),1))),((ei[7]("cAeWeXqbqGqfVVWtttXs",(0x52),6))),((ei[7]("WsqWqDXztsqqXX",(0x46),4))),((ei[7]("YsYDfszYbszXbRsWfzRe",(0x19),2))),((ei[7]("GGGscsVW",(0xd5),2)) .. (ei[7]("GbGtGVVb",(0xd5),2)) .. (ei[7]("GVcDcYcV",(0xd5),2)) .. (ei[7]("GWGfcYGX",(0xd5),2))),((ei[7]("AVqzqXqeeWtYtYtAtRDqYGXXzVbbbtfRsYYfYXbYAbAcGRctGq",(0xb1),6)) .. (ei[7]("czqzXcWttDtVtDDtXqYWYzzezzbtfRDVsGRDsqAbGWfYfqce",(0xb1),6))),((ei[7]("eWARVtcReWWAXttARY",(0x68),3))),((ei[7]("cXczcRzXbt",(0x9b),3))),((ei[7]("tsWcWYWDWR",(0x63),4))),((ei[7]("sfXYAtYesctzDzWWDXzR",(0x93),3))),((ei[7]("VbVqqqXftD",(0x93),2))),((ei[7]("zRcRAAqAsG",(0x80),3))),((ei[7]("qGVVqtXDGsbGteqqYYef",(0x1d),3))),((ei[7]("qbXzqAtRWYtWYAYczb",(0x4e),1))),((ei[7]("GccbcRcc",(0xd),4))),((ei[7]("zqAeRVcc",(0xec),1))),((ei[7]("zGbYbebq",(0x34),2))),((ei[7]("bbbRVXzW",(0x3b),3))),((ei[7]("DADYbfzV",(0xa3),1))),((ei[7]("WfWzWXtGWD",(0x39),6))),((ei[7]("WAqVYqGDDf",(0xbd),3))),((ei[7]("YfzWzYzf",(0x98),4))),((ei[7]("WWczVAAeztAz",(0x4c),3)) .. (ei[7]("sWstYVcRDWqb",(0x4c),3)) .. (ei[7]("ftGzARbeqWqb",(0x4c),3)) .. (ei[7]("ftcbVAsVAbRz",(0x4c),3)) .. (ei[7]("cAXVfWbt",(0x4c),3))),((ei[7]("VGeYVYeWVAVtWtVRqA",(0x26),4))),((ei[7]("VXYeftYYVbYb",(0x1e),3))),((ei[7]("YGDYYYDW",(0x86),4)) .. (ei[7]("DbtVzRYW",(0x86),4)) .. (ei[7]("tstczeDG",(0x86),4)) .. (ei[7]("tqDcDXDs",(0x86),4))),((ei[7]("qAeReGVbXcXbqeqf",(0xa9),5))),((ei[7]("RRstRtfqRssXRY",(0xd4),4))),((ei[7]("GfRXAXReGbAVecGccRcz",(0xf2),4))),((ei[7]("VARcYVtXqWeYbzfz",(0xce),3))),((ei[7]("YRYszDbAfXYbDVVGAeGAGXGXesecXcXAqbbVWtYfDYbRbqzWsAscAsRDeGczGbVWAXVsqzqRtDteWqYzYebqstzW",(0xa2),1)) .. (ei[7]("sXYWbXzsscfYfseGRccsGsGzVGVYGsqGXzWczWDGDWWDbYbWfefzVRRbRRqGcWVbAVqWVRGXtRtcbXDtfqzGtY",(0xa2),1))),((ei[7]("Vs",(0xf3),2))),((ei[7]("stqAqtVAtYARfWcAcD",(0x8),3))),((ei[7]("AeGWcGecXqeeeDesVXeY",(0x9a),5))),((ei[7]("sssYstRRGVRVGV",(0xcf),1))),((ei[7]("cecqcfcbXRefXRqRqe",(0xa),1))),((ei[7]("sYsAscRDRReDAsAGczee",(0xd8),2))),((ei[7]("WVDAzszffssssY",(0x99),1))),((ei[7]("YbYtYXzqftztstfYAb",(0x91),1))),((ei[7]("AWVDVDqAVDXfWDtVYYDt",(0x2e),1))),((ei[7]("VWAAGYVRYWAAGD",(0x18),3))),((ei[7]("XbWGqbtAtbYDDYYsDz",(0x23),6))),((ei[7]("ftzebqzezYzVfsfRsY",(0x65),5))),((ei[7]("VbeGeWVDVsVYXXVfqs",(0x24),4))),((ei[7]("DGYGWtfDfftRReAeGfcsctVb",(0xd1),2))),((ei[7]("DVAYsbYXsDsVzcsGGG",(0x11),4))),((ei[7]("GVcXRtXcGfcbtXbzzq",(0xad),1))),((ei[7]("RXeVsVecGGVq",(0x7f),3))),((ei[7]("XGXeXVWbtAtztYzs",(0x69),2))),((ei[7]("cfRqAbAzAeRWRbRV",(0xff),5))),((ei[7]("VRcWcVeqefeGVbVX",(0x1c),4))),((ei[7]("XzeeVAqGqDqfXtXc",(0x38),4))),((ei[7]("qRVDcYYRcXsDcAsezbWGDeYz",(0xb5),3))),((ei[7]("DbYbWVbtDDWtzcDYYXzVWYYs",(0x1e),5))),((ei[7]("fqetVGRc",(0x68),1)) .. (ei[7]("DAXRAsXR",(0x68),1)) .. (ei[7]("DzAcVWqz",(0x68),1)) .. (ei[7]("fVXYVARf",(0x68),1)) .. (ei[7]("Dzec",(0x68),1))),((ei[7]("btRDqsqRtVVqbDRf",(0xfd),3))),((ei[7]("VtGAcfescXeYeqVR",(0x15),4))),((ei[7]("eqXsXAqeXsXVXX",(0x2f),5))),((ei[7]("DcYzYbDXYGzqfsbYbYsV",(0x29),2))),((ei[7]("tAeRVcqAqRDAVc",(0x10),3))),((ei[7]("GzeGVDVGeDVGVXeY",(0x1d),5))),((ei[7]("ARGVRRcRcRetVsVteG",(0x80),6))),((ei[7]("sGResqAVAzAe",(0xcf),4))),((ei[7]("sAztAAqtRAqtARqY",(0x98),3))),((ei[7]("YtzDYXbAYf",(0x7),6))),((ei[7]("tDttDztGzV",(0x65),2))),((ei[7]("zDtGtf",(0x80),4))),((ei[7]("YWYtYzYRYVfbsfst",(0x32),2))),((ei[7]("tbtstVDbtAzGbszVzb",(0x6),6))),((ei[7]("RsAbAXGseYctcWeYVV",(0xcd),2))),((ei[7]("RefbscszRt",(0xce),4))),((ei[7]("febzbVbsbzfbAWsW",(0xb0),4))),((ei[7]("XeWVWGDzWt",(0x3c),6))),((ei[7]("eXVfqWWGqXqGXAWcWqYD",(0x7e),2))),((ei[7]("fRtVzqeDtf",(0x8d),3))),((ei[7]("DWRVAAAbsWfq",(0xd4),3))),((ei[7]("qDqeqXtY",(0x9d),2))),((ei[7]("VzqeXcXDXqqDqYqY",(0x30),5)) .. (ei[7]("eqXfXAqseWqeXRXY",(0x30),5))),((ei[7]("fXzqtWWYzVDeARcD",(0xa8),1))),((ei[7]("btWDqsfRtVbqbDWf",(0x7d),3))),((ei[7]("eeVXqsqeXWXcWYWRYW",(0x80),2))),((ei[7]("GqVtesVV",(0x73),6)) .. (ei[7]("ctVtecVs",(0x73),6)) .. (ei[7]("VbVGqDqV",(0x73),6)) .. (ei[7]("VVVGqDqV",(0x73),6))),((ei[7]("tzXGeWDWYfVz",(0x3b),2))),((ei[7]("bVsGfX",(0xed),6))),((ei[7]("ftzsWVfVRYDtbcfGYGsVAXzV",(0xc4),2))),((ei[7]("qeRscXqRsqsztWbDszWGbWfAWYffbY",(0x79),5))),((ei[7]("XRDDfetetfRRfsfcGtzssecG",(0x22),6))),((ei[7]("eztAXcVYtVYVVXzVzYqXYbbc",(0xa6),4))),((ei[7]("zDfecffffWVDRAGRqAAGGfWz",(0xd8),6))),((ei[7]("DsWAtAzYVsAVVXYYXtAcGVbb",(0x24),3))),((ei[7]("RVXeVDVARGRVXXRAsYWszbbY",(0x8e),1))),((ei[7]("AfqGXGceXscYVzGecYqefcbVecYDst",(0x73),1)) .. (ei[7]("XDAzXVqfGeAGRceVRXAbtRsXfRXX",(0x73),1))),((ei[7]("DtDAYVYWzXzcfq",(0x3a),2))),((ei[7]("cGAWReRecAGcGWcGcYGR",(0x8a),5))),((ei[7]("qAXVXftc",(0x88),2)) .. (ei[7]("qfXDXcDs",(0x88),2)) .. (ei[7]("qAXVtfXe",(0x88),2)) .. (ei[7]("XfXXWWXG",(0x88),2))),((ei[7]("cbGccXcqVtXfeeVAqAqYqGqqDs",(0x8e),2))),((ei[7]("bcbXbb",(0xd5),1))),((ei[7]("XttXWVDA",(0x52),3))),((ei[7]("ReGtseGeGecbecebcq",(0x8c),6))),((ei[7]("eXGeGVVAcbcYqscqeX",(0xc),4))),((ei[7]("VzXVqVqzqY",(0x35),5))),((ei[7]("VeqeqeWzWzqsWeWeWqWq",(0x2f),6))),((ei[7]("XRsbRtRetAWsqYqq",(0x44),3))),((ei[7]("eYVzeXcYcGeDecVf",(0x14),4))),((ei[7]("YeYsYffG",(0x46),2)) .. (ei[7]("YAYcYezz",(0x46),2)) .. (ei[7]("DAYbYefW",(0x46),2)) .. (ei[7]("DAYDzGfD",(0x46),2))),((ei[7]("XDVDVbVb",(0x21),5))),((ei[7]("RtXRqYbGsbVeqfVe",(0xa7),3))),((ei[7]("DtDXYX",(0x73),2))),((ei[7]("fVsfsDRfsGRDAYAX",(0x15),2))),((ei[7]("efGeRDeDceAc",(0x67),5))),((ei[7]("fbfbffsfRGAYARGzAq",(0xbc),6))),((ei[7]("YebXctsVfYeV",(0x12),6))),((ei[7]("YYbAtYzRYfYVfWXeezRfeGeY",(0x1c),1))),((ei[7]("WzfYbYYXbXzWYffqzGDtstzG",(0xd),5))),((ei[7]("sfbttzAfczfcczVsRtqWcRAsqYXtGs",(0x68),2)) .. (ei[7]("WectczfbcDeWsfqWqfRXXsqzGDWY",(0x68),2))),((ei[7]("ADRGfseRVssG",(0x95),2))),((ei[7]("bAYYDGsW",(0x36),1)) .. (ei[7]("DWDszGtA",(0x36),1)) .. (ei[7]("YXzGYADt",(0x36),1)) .. (ei[7]("AeRsqzVG",(0x36),1)) .. (ei[7]("qGRf",(0x36),1))),((ei[7]("RzVRXRGDGfGXXfGfAAtWzeff",(0x86),1))),((ei[7]("GAWXXtcAWsDfef",(0x8d),4)) .. (ei[7]("ttXscfqfXXRDes",(0x8d),4)) .. (ei[7]("VcWecfXWtfeDXA",(0x8d),4)) .. (ei[7]("WsctVeXbse",(0x8d),4))),((ei[7]("WYWbqYDVYRXfbcfbWefWzYDD",(0xf2),2))),((ei[7]("qqqGXz",(0x2a),5))),((ei[7]("tRtWWbWsttWYWAWD",(0x50),5))),((ei[7]("VcVfqDXf",(0xc0),2))),((ei[7]("WWWqtq",(0x94),2))),((ei[7]("XWWRYctctzbs",(0x88),6))),((ei[7]("bWYztAsbWzXWRWVXqsGfRRGb",(0x3b),1))),((ei[7]("YYYVzWfz",(0x4c),2))),((ei[7]("ReczVYVG",(0x1c),5)) .. (ei[7]("GGGqVsVX",(0x1c),5)) .. (ei[7]("AfGqVteX",(0x1c),5)) .. (ei[7]("AzGWeeeX",(0x1c),5))),((ei[7]("VtVzVeqfWR",(0x9c),2))),((ei[7]("RDVRVtes",(0x28),1))),((ei[7]("ztYAtfssRfDAfcfYzWGtGqbY",(0xbc),2))),((ei[7]("tcDAYA",(0x79),2))),((ei[7]("WAXtXGXe",(0x4d),4))),((ei[7]("fqsfRGsVAeARcc",(0xed),2))),((ei[7]("XWVDVqXqXtqAqGXeWsWG",(0x3e),4))),((ei[7]("DtteWDWftAtsWbWDYc",(0xc3),5))),((ei[7]("XAbqzWWzfXzX",(0xda),4))),((ei[7]("zRDRtzftqfqz",(0x44),1))),((ei[7]("qDDRtVqVbRYR",(0xc3),4))),((ei[7]("DtzfYRbqWsYfbzYYDezttAYD",(0x9c),5))),((ei[7]("czARWsVcVztq",(0xbe),6))),((ei[7]("ecVbVRXe",(0xb4),2))),((ei[7]("WbYRzRtszRbz",(0xe9),4))),((ei[7]("RYecVeeb",(0x27),1)) .. (ei[7]("GbVtVReW",(0x27),1)) .. (ei[7]("AAVtVqVW",(0x27),1)) .. (ei[7]("AcVXeYVW",(0x27),1))),((ei[7]("AYcYcWVReRqYVceYVVez",(0x9b),5))),((ei[7]("WfezVtWXcA",(0x3),3))),((ei[7]("VYqcDDeVVAYGqRtXbz",(0x87),6))),((ei[7]("DYWYWWWRtRYYWctYDVYz",(0xc3),5))),((ei[7]("sqzRbfbDst",(0x69),5))),((ei[7]("XeeWcWtszRtVbXAYqs",(0x2d),3))),((ei[7]("DGftqzVGcqfstcbVcW",(0x2b),3))),((ei[7]("XWVAqAVfqXqstsqqXX",(0x3c),4))),((ei[7]("czcYefceqX",(0xc3),2))),((ei[7]("RDVVVbXAqtqb",(0x31),1))),((ei[7]("DtYDDVtttRDWDAYz",(0x72),4))),((ei[7]("WbWGsbzffqftfsRs",(0xa2),1))),((ei[7]("VtsDesARVVeqYDYf",(0x4d),3))),((ei[7]("GfRqRARt",(0x87),5))),((ei[7]("ceADcsGeGqVe",(0xfe),1)) .. (ei[7]("AVRYRRGDGXes",(0xfe),1)) .. (ei[7]("GzRfGRcA",(0xfe),1))),((ei[7]("VXVGVAWV",(0xa3),2)) .. (ei[7]("VeVqVXqs",(0xa3),2)) .. (ei[7]("eeVRVXWY",(0xa3),2)) .. (ei[7]("eeVbqVWb",(0xa3),2))),((ei[7]("YsDcqRbbbYXV",(0x15),2))),((ei[7]("ccetXsYVYt",(0x1a),3))),((ei[7]("qtqYqzqeWWXcXGDq",(0x82),2))),((ei[7]("GfVVWXcWVbDReqtYzDqeXfbV",(0x7f),6))),((ei[7]("DcYYzebtzDftss",(0x2f),2))),((ei[7]("XWXqqbXGXsqWqz",(0x2d),5))),((ei[7]("GfczczcYRzcWcecXRsGcAWVqeb",(0x8e),5))),((ei[7]("zWfGfqAAGGAfRfRbGtRbcGRzAc",(0x7b),5))),((ei[7]("qzXeqftXYqWWDfYYsb",(0x50),1)) .. (ei[7]("eeesqAWDYAWRDWDXsY",(0x50),1)) .. (ei[7]("ebXcqsWAWcDVYVYzzq",(0x50),1))),((ei[7]("XcVVVVqeWbXAqVXWtGWWDttsWz",(0x3d),4)) .. (ei[7]("qGVVVsqRXqXDXfXWWzWDWGWbWA",(0x3d),4))),((ei[7]("AfGWesVRVAefef",(0x9c),5))),((ei[7]("AGcAeXcGqWeDecqYXcqqqcXsDt",(0x91),2))),((ei[7]("DcVssYfVWfWYDq",(0xb5),3)) .. (ei[7]("sAbffWWqWfftWV",(0xb5),3)) .. (ei[7]("XGDsWWcXffVDVe",(0xb5),3)) .. (ei[7]("RfztcVDzeYfV",(0xb5),3))),((ei[7]("XVbcebsbzWRXqR",(0x73),3)) .. (ei[7]("GXVGVftfzWqVec",(0x73),3)) .. (ei[7]("AVVczfzfDWbqtG",(0x73),3)) .. (ei[7]("RsWzYWVXVG",(0x73),3))),((ei[7]("WzttDXbbzGsXfqftAXRG",(0x97),1))),((ei[7]("fffqRsResVAecD",(0xf4),2))),((ei[7]("XsXtqzWqWDtDfW",(0x51),1))),((ei[7]("qqeqXVqbqcWbbA",(0x3a),1))),((ei[7]("tsWVXG",(0x65),4))),((ei[7]("eqVAWcceqDDY",(0xb9),6))),((ei[7]("AsRVAbAfAcGccsczcW",(0xf6),4))),((ei[7]("XXYebqWcYAzWtGbAzqDGbAfV",(0xe0),4))),((ei[7]("VbcYcAqqfRzsWssRbRbYttte",(0xc2),1))),((ei[7]("tXcXXzfbXcGVWVstbD",(0xc3),3))),((ei[7]("WAtfVfzYDsqcYtbXWWfezVtYbYsGDc",(0xe8),2))),((ei[7]("AGWtGAeetqqGVRYs",(0xa5),6)) .. (ei[7]("XRGGGetscVqsYtVR",(0xa5),6)) .. (ei[7]("AzeYWVVVefDbeqVR",(0xa5),6)) .. (ei[7]("GeeqtVqqqzYA",(0xa5),6))),((ei[7]("AfqGXGcVezcbVzGecYqefcbV",(0x73),1))),((ei[7]("YRYAtDbzsqDzRbfDYVGDGRbtcAGffzebGtse",(0x98),2)) .. (ei[7]("YYzDtDbbssDbRXRWYGAcsYbDAqGefDefeAsc",(0x98),2))),((ei[7]("VDRVGteVGtcfezcscVXeGGAe",(0x64),5))),((ei[7]("tRsssttWfYbDWRbt",(0xff),5)) .. (ei[7]("bYtesfsDtcsbfYWX",(0xff),5)) .. (ei[7]("fDzttqzAsVWAfbsG",(0xff),5))),((ei[7]("bRetVqDsAfbXXqAYAAAbsXszfR",(0xc9),3))),((ei[7]("AXVbWseeVeDYVAVRYqXWDfbA",(0x84),6)) .. (ei[7]("AzcYWAqtecDYeqqzYqWWXqbG",(0x84),6)) .. (ei[7]("AsGsWAGVVGDYXYWsYetqXcbR",(0x84),6))),((ei[7]("ezezztzsRbDtestbttYbRfqt",(0x60),3))),((ei[7]("VDXstXWVsVAYXVRXfWfYbAtXqcXX",(0x7e),3)) .. (ei[7]("RYbDqAGttfsbWVYsWDVsRXzqXVtA",(0x7e),3))),((ei[7]("sXAcqqAtGYWA",(0xd4),6))),((ei[7]("YefGGbzRGfAWbAAbAD",(0x1c),4))),((ei[7]("YfbXtAzeYVtsfGXbetcRXDeX",(0x21),1))),((ei[7]("eWfAVtcqse",(0x95),2)) .. (ei[7]("fDeGccsbVV",(0x95),2)) .. (ei[7]("czAtstGbVq",(0x95),2)) .. (ei[7]("RGfGGVVAsG",(0x95),2)) .. (ei[7]("Vf",(0x95),2))),((ei[7]("zczqcbGcVXtz",(0xb5),3))),((ei[7]("YqfAsXDRsYsb",(0x13),5))),((ei[7]("WcDYbGWbttsDDWbsRe",(0x4f),6))),((ei[7]("AXVDXActeDcDecRRcDqYzbfY",(0x77),1))),((ei[7]("qbftbDVscDcqcR",(0x7e),5)) .. (ei[7]("DWtRsesDtDsVsX",(0x7e),5)) .. (ei[7]("qAsVsYtWfXbXWR",(0x7e),5)) .. (ei[7]("GWsGtVfVsWtAzA",(0x7e),5)) .. (ei[7]("RztRsDfq",(0x7e),5))),((ei[7]("bfcAcXfbAWVtsYeDqYRWGqqt",(0x37),4))),((ei[7]("qVDYzDXVzYYYWVbesVtGzRsc",(0xd1),4))),((ei[7]("eVcfAqqAzcbGYebcsAbftGtf",(0xca),1))),((ei[7]("bDXczDfztW",(0x2),2)) .. (ei[7]("XYbVYRWGze",(0x2),2)) .. (ei[7]("DtzcWDYWYe",(0x2),2)) .. (ei[7]("bYYetW",(0x2),2))),((ei[7]("esAGczXWAbcc",(0xed),5))),((ei[7]("eRVWesVDXtqDVe",(0x6d),6))),((ei[7]("GqAXAAcqGRVfVVVbeVqGXVWtqs",(0x56),6))),((ei[7]("fRGcVcRAAbXfYGsAscsc",(0xc2),6))),((ei[7]("DffzDXYbsXDczRAGztRfcbbXfAVW",(0xc),6)) .. (ei[7]("WRzzRWYGbsAYzzztGebRAbVtsG",(0xc),6))),((ei[7]("zVfADXRWfVzYRcAbbcescDfX",(0xa3),2))),((ei[7]("XeGsRcqYcsRDqGbW",(0xf4),5)) .. (ei[7]("ctXAcAAfqXGYcAtc",(0xf4),5)) .. (ei[7]("GeAeqsAXRAqWGefb",(0xf4),5))),((ei[7]("YfDYRAYtbRGR",(0x38),6))),((ei[7]("YqDYRGcbXXqstR",(0x89),3)) .. (ei[7]("zRbsDGVtWGWseX",(0x89),3)) .. (ei[7]("zAYtYecteXcYRX",(0x89),3)) .. (ei[7]("YtDGzbcesbDR",(0x89),3))),((ei[7]("DqYVqDDqbtXcfYzeWe",(0x3),2))),((ei[7]("fRebqeceqRARVzGGRRqqss",(0x72),1)) .. (ei[7]("WVAGqtVfGzRAcReWceAt",(0x72),1))),((ei[7]("eDqYqVXWqYXtXY",(0xb5),5))),((ei[7]("bVfzsYRARqRGRtGbcbAc",(0xae),6))),((ei[7]("sX",(0xf4),5))),((ei[7]("cDRGAsGR",(0xf6),4)) .. (ei[7]("ReAWAcGb",(0xf6),4)) .. (ei[7]("GRAWAbAb",(0xf6),4)) .. (ei[7]("GGAqADAb",(0xf6),4))),((ei[7]("fqzRbbzfsWsefRfY",(0xe8),5))),((ei[7]("DtzeccDfDbsWzqWR",(0x73),3))),((ei[7]("ReAYRcRYGtcRGXAA",(0xa0),6))),((ei[7]("XGWtXAXtWXDftVWs",(0x32),6))),((ei[7]("eecDGbcRVDefcGcV",(0xa),4))),((ei[7]("zeYeRXYfzRGV",(0x32),6))),((ei[7]("WeWAtVtbtzDq",(0x65),2))),((ei[7]("YXGWGqbtGWRefWGfGRfXGAeX",(0x23),4))),((ei[7]("YRXWtqbWDcWYfe",(0x70),6)) .. (ei[7]("AAsGtAtGbGDstb",(0x70),6)) .. (ei[7]("YfsGVcVcVsXDXW",(0x70),6)) .. (ei[7]("tctcbGYRYs",(0x70),6))),((ei[7]("AYXXesRqefVYRGVYVXceeVqs",(0xc4),5))),((ei[7]("zRYXtfzWWfYRsAteDWssDctcfV",(0x27),5)) .. (ei[7]("DWWDzVWctzcXVzXWqDXtXXXb",(0x27),5))),((ei[7]("XXbbbYtYzWszDtRYfeDXRzsD",(0xe4),4))),((ei[7]("DXRcRqsAzDRWXY",(0x82),3)) .. (ei[7]("cGcVResqqsYYsz",(0x82),3)) .. (ei[7]("tGtADcfVAtRbGb",(0x82),3))),((ei[7]("eqetAVXcXRctWXDbeYXXtXVezbzYqq",(0x22),2))),((ei[7]("AWszfqRbsVsAVftDRWsf",(0xd4),4)) .. (ei[7]("XDzbbzWDYDzcVfVYVcVe",(0xd4),4))),((ei[7]("XARRszWXzffzDGtzYbszWfYW",(0xe1),1))),((ei[7]("cWGeesebGV",(0x92),6)) .. (ei[7]("XXqDYAseVV",(0x92),6)) .. (ei[7]("qYYYWVWWze",(0x92),6)) .. (ei[7]("XeVezzWt",(0x92),6))),((ei[7]("tbXqeeWWWYqDDRzVXAYcfbWc",(0x5),2))),((ei[7]("zGbGbDbqbbfqfVszfc",(0xb2),4))),((ei[7]("eAccqYYtXVVGRRYzRbXYsqce",(0x3d),3))),((ei[7]("YXGbRsbtctARbqRcAzfeGGeV",(0x23),4))),((ei[7]("sWAVGfsqceVXReXGqWAXeXqR",(0x53),4))),((ei[7]("eGXVYbVRYzzYqstztV",(0xac),4)) .. (ei[7]("eRWfDAVRWRYfqADfzW",(0xac),4))),((ei[7]("YftbbWsVDeRVszYX",(0xd2),2)) .. (ei[7]("tWfAzfDbRWfAYsfc",(0xd2),2)) .. (ei[7]("bYbXtGsqseYtADAV",(0xd2),2))),((ei[7]("WDDYDVYWDYYtWszRbY",(0x55),5))),((ei[7]("qYeqVReDeteXVAqqXt",(0xa6),5)))}
ei[9]=function(Hp,_QD,...)
local Ot={}
local pg=0
local Xb7={...}
local _Kk=1
while _Kk<=#Hp do
local bey=Hp[_Kk]
if bey==12 then _Kk=_Kk+1 pg=pg+1 Ot[pg]=_QD[Hp[_Kk]]
elseif bey==7 then _Kk=_Kk+1 pg=pg+1 Ot[pg]=Xb7[Hp[_Kk]]
elseif bey==11 then pg=pg-1 Ot[pg]=Ot[pg]+Ot[pg+1]
elseif bey==9 then pg=pg-1 Ot[pg]=Ot[pg]-Ot[pg+1]
elseif bey==10 then pg=pg-1 Ot[pg]=Ot[pg]*Ot[pg+1]
elseif bey==15 then pg=pg-1 Ot[pg]=Ot[pg]/Ot[pg+1]
elseif bey==4 then pg=pg-1 Ot[pg]=Ot[pg]%Ot[pg+1]
elseif bey==2 then pg=pg-1 Ot[pg]=Ot[pg]//Ot[pg+1]
elseif bey==14 then pg=pg-1 Ot[pg]=Ot[pg]^Ot[pg+1]
elseif bey==5 then pg=pg-1 Ot[pg]=Ot[pg]..Ot[pg+1]
elseif bey==16 then pg=pg-1 Ot[pg]=Ot[pg]==Ot[pg+1]
elseif bey==3 then pg=pg-1 Ot[pg]=Ot[pg]~=Ot[pg+1]
elseif bey==8 then pg=pg-1 Ot[pg]=Ot[pg]<Ot[pg+1]
elseif bey==19 then pg=pg-1 Ot[pg]=Ot[pg]<=Ot[pg+1]
elseif bey==1 then pg=pg-1 Ot[pg]=Ot[pg]>Ot[pg+1]
elseif bey==17 then pg=pg-1 Ot[pg]=Ot[pg]>=Ot[pg+1]
elseif bey==18 then Ot[pg]=-Ot[pg]
elseif bey==13 then Ot[pg]=not Ot[pg]
elseif bey==6 then Ot[pg]=#Ot[pg]
end
_Kk=_Kk+1
end
return Ot[pg]
end
do
local ok3,b=pcall(function() return ei[1]("A",1)==65 and ei[2](66)=="B" and ei[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf90d) end
end
ei[10]={"7112d055fccc02ae07","628725ebdf0e21f779","f9ebca6f97bb2eec2c","b5ce1bf5d72186d19f5ef"}
if ei[6](ei[10][1])~=3432847829 or ei[6](ei[10][2])~=1916741140 or ei[6](ei[10][3])~=1013876950 or ei[6](ei[10][4])~=2449279843 then error(0x2b23) end
ei[11]=loadstring or load
local S46VS=(ei[11])(game:HttpGet((ei[8][1])))()
local YigoX=S46VS:CreateWindow({
Title=(ei[8][2]),
Icon=(ei[8][3]),
Author=(ei[8][4]),
Folder=(ei[8][5]),
Background=(ei[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x5618-0x53d4),((460+0x33f)-0x33f)),
Transparency=(0.0*1.0),
Theme=(ei[8][7]),
SideBarWidth=(0x1f*0x6+0xe),
ScrollBarEnabled=((not(0x1==0x0))),
})
local zZx0Z=YigoX.UIElements.Main
if(((1284*411+5)%49)==0x15)then end
if zZx0Z then
local jnC=Instance.new((ei[8][8]))
if(((159*1569+2)%42)>=0x2a)then end
jnC.Name=(ei[8][9])
if(((1306*1141+3)%61)>=0x3d)then end
jnC.Thickness=(1.5+0x0)
jnC.Color=Color3.fromRGB((0x1b*0x2+0x6),(0x25*0x4+0x2),(0x27e-0x17f))
jnC.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if ei[6](ei[10][1])~=3432847829 then error(0x5b80) end
local uMM=Instance.new((ei[8][10]))
if(((76*694+5)%80)>=0x50)then end
uMM.Name=(ei[8][11])
uMM.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1cc-0x1cc),Color3.fromRGB((0x1130-0x1068),((235+0x169)-0x169),(0x31b-0x21c))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x2d0-0x258),(0x12*0xa+0xa),((255+0x116)-0x116))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x2d0-0x2a8),(0xcb-0x49),(0x7f*0x2+0x1))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x35e)-0x35e),(0x7*0xa+0x0),(0x12*0xb+0x2))),
ColorSequenceKeypoint.new(((1+0x29d)-0x29d),Color3.fromRGB((0x3*0x2+0x2),(0x2cb-0x2b7),((60+0x136)-0x136)))
})
if(((3890*103+1)%32)==0x1d)then end
uMM.Enabled=(((0x1+0x0)==0x1))
uMM.Offset=Vector2.new((0x0-0x0),(0x14c-0x14c))
if(((2713*2236+2)%76)==0x13)then end
jnC.Parent=zZx0Z
if(((1129*1363+4)%63)==0x9)then end
uMM.Parent=jnC
task.spawn(function()
local _Yy3X=(0x8*0x2+0x18)
while zZx0Z and zZx0Z.Parent do
task.wait((0.01+0x0))
uMM.Rotation=(uMM.Rotation+_Yy3X*(0.1+0x0))%(0x22*0xa+0x14)
end
end)
end
YigoX:EditOpenButton({
Title=(ei[8][12]),
Icon="",
CornerRadius=UDim.new((0x300-0x300),((16+0x2b0)-0x2b0)),
StrokeThickness=(0x217-0x215),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x343-0x343),Color3.fromRGB((0x1d5-0x10d),(0x35*0x2+0x81),(0x78*0x2+0xf))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x1b2)-0x1b2),(0x8a2-0x7f8),(0x11*0xf+0x0))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0xe*0x2+0x2),(0xdc0-0xd52),((255+0x6b)-0x6b))),
ColorSequenceKeypoint.new((0x6f-0x6e),Color3.fromRGB((0x67-0x5d),(0x8*0x2+0xe),(0xe*0x2+0x34)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if ei[6](ei[10][2])~=1916741140 then error(0xb4ce) end
YigoX:Tag({
Title=(ei[8][13]),
Color=Color3.fromHex((ei[8][14]))
})
if(((334*4010+4)%26)==0x13)then end
YigoX:Tag({
Title=(ei[8][15]),
Color=Color3.fromHex((ei[8][16]))
})
YigoX:Tag({
Title=(ei[8][17])..os.date((ei[8][18])),
Color=Color3.fromHex((ei[8][19]))
})
if ei[6](ei[10][3])~=1013876950 then error(0x4a15) end
local _H9ZU=YigoX:Tab({
Title=(ei[8][20]),
Icon=(ei[8][21]),
})
if(((3560*2225+3)%81)==0x11)then end
local _cf0c=_H9ZU:Section({Title=(ei[8][22]),Opened=(((0x1+0x0)==0x1))})
_cf0c:Paragraph({
Title=(ei[8][23]),
Desc=(ei[8][24]),
Image=(ei[8][25]),
ImageSize=(0x9*0x2+0x16),
})
local _cf0c=_H9ZU:Section({Title=(ei[8][26]),Opened=((0x0==0x1))})
if(((3864*2016+3)%32)==0x19)then end
_cf0c:Paragraph({
Title=(ei[8][27]),
Desc=(ei[8][28]),
Image=(ei[8][29]),
ImageSize=(0x1c*0x1+0xc),
})
if ei[6](ei[10][4])~=2449279843 then error(0x954e) end
local _cf0c=_H9ZU:Section({Title=(ei[8][30]),Opened=((2<1))})
if ei[6](ei[10][1])~=3432847829 then error(0x4b0d) end
_cf0c:Paragraph({
Title=(ei[8][31]),
Desc=(ei[8][32]),
Image=(ei[8][33]),
ImageSize=(0x51-0x29),
})
local _cf0c=_H9ZU:Section({Title=(ei[8][34]),Opened=((not(0x0==0x0)))})
if(((3594*656+6)%42)>=0x2a)then end
_cf0c:Paragraph({
Title=(ei[8][35]),
Desc=(ei[8][36]),
Image=(ei[8][37]),
ImageSize=(0xa*0x2+0x14),
})
if(((3909*521+5)%65)==0x25)then end
local _cf0c=_H9ZU:Section({Title=(ei[8][38]),Opened=((2<1))})
if(((3690*3660+5)%83)==0x3a)then end
_cf0c:Paragraph({
Title=(ei[8][39]),
Desc=(ei[8][40]),
Image=(ei[8][41]),
ImageSize=((40+0x36c)-0x36c),
})
local _cf0c=_H9ZU:Section({Title=(ei[8][42]),Opened=((not(0x0==0x0)))})
if(((1283*737+5)%93)==0x4c)then end
_cf0c:Paragraph({
Title=(ei[8][43]),
Desc=(ei[8][44]),
Image=(ei[8][45]),
ImageSize=(0x268-0x240),
})
if ei[6](ei[10][2])~=1916741140 then error(0x4be0) end
local _cf0c=_H9ZU:Section({Title=(ei[8][46]),Opened=((not(0x0==0x0)))})
if ei[6](ei[10][3])~=1013876950 then error(0x34db) end
_cf0c:Paragraph({
Title=(ei[8][47]),
Desc=(ei[8][48]),
Image=(ei[8][49]),
ImageSize=(0x5a0-0x578),
})
local COQ=YigoX:Tab({
Title=(ei[8][50]),
Icon=(ei[8][51]),
})
if ei[6](ei[10][4])~=2449279843 then error(0x156d) end
local _HThL8=COQ:Section({Title=(ei[8][52]),Opened=((not(0x1==0x0)))})
_HThL8:Paragraph({
Title=(ei[8][53]),
Desc=(ei[8][54]),
Image=(ei[8][55]),
ImageSize=(0x4*0xa+0x0),
})
if ei[6](ei[10][1])~=3432847829 then error(0xf2c1) end
_HThL8:Paragraph({
Title=(ei[8][56]),
Desc=os.date((ei[8][57])),
Image=(ei[8][58]),
ImageSize=(0x8*0x2+0xe),
})
if(((2345*210+1)%57)==0x32)then end
_HThL8:Button({
Title=(ei[8][59]),
Desc=(ei[8][60]),
Callback=function()
setclipboard((ei[8][61]))
S46VS:Notify({
Title=(ei[8][62]),
Content=(ei[8][63]),
Icon=(ei[8][64]),
Duration=(0x75-0x72),
})
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x14da) end
_HThL8:Button({
Title=(ei[8][65]),
Desc=(ei[8][66]),
Callback=function()
setclipboard((ei[8][67]))
S46VS:Notify({
Title=(ei[8][68]),
Content=(ei[8][69]),
Icon=(ei[8][70]),
Duration=(0x2e0-0x2dd),
})
end,
})
if(((3836*983+2)%77)>=0x4d)then end
local _yW1n=YigoX:Tab({
Title=(ei[8][71]),
Icon=(ei[8][72]),
})
if ei[6](ei[10][3])~=1013876950 then error(0xefaa) end
local giTo=game:GetService((ei[8][73]))
if ei[6](ei[10][4])~=2449279843 then error(0xdcaf) end
local _AODC=game:GetService((ei[8][74]))
if ei[6](ei[10][1])~=3432847829 then error(0xcf93) end
local fyOhB=giTo.LocalPlayer
local LDx=(0x1e-0x1c)
if ei[6](ei[10][2])~=1916741140 then error(0x7d44) end
local _q0T=nil
if(((673*2227+3)%86)==0x1a)then end
local _oROGO=nil
if ei[6](ei[10][3])~=1013876950 then error(0xe62b) end
local SIfJ=nil
local _m5r=(0x0-0x0)
if(((638*1857+4)%18)==0xb)then end
_yW1n:Toggle({
Title=(ei[8][75]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(u757)
if u757 then
local gQi=fyOhB.Character
if not gQi then return end
local _VErs=gQi:FindFirstChild((ei[8][76]))
local L4OuM=gQi:FindFirstChild((ei[8][77]))
if not _VErs or not L4OuM then return end
L4OuM.AutoRotate=((0x0==0x1))
_oROGO=L4OuM
SIfJ=_VErs
_m5r=(0x30f-0x30f)
if _q0T then
_q0T:Disconnect()
_q0T=nil
end
_q0T=_AODC.Heartbeat:Connect(function(_XXx)
if not SIfJ or not SIfJ.Parent then
_q0T:Disconnect()
_q0T=nil
return
end
_m5r=(ei[9])({7,1,7,2,7,3,10,11},{},_m5r,LDx,_XXx)
SIfJ.CFrame=CFrame.new(SIfJ.Position)*CFrame.Angles((0x0-0x0),_m5r,(0x379-0x379))
end)
else
if _q0T then
_q0T:Disconnect()
_q0T=nil
end
if _oROGO then
_oROGO.AutoRotate=(((2-1)==0x1))
_oROGO=nil
end
SIfJ=nil
end
end
})
if ei[6](ei[10][4])~=2449279843 then error(0x4a21) end
_yW1n:Slider({
Title=(ei[8][78]),
Desc="",
Value={
Min=(0xbb-0xbb),
Max=(0x1b*0x3+0x13),
Default=(0x1d6-0x1d4),
Step=(0.1+0x0),
},
Callback=function(_tg6)
LDx=_tg6
end
})
local yE7pz={}
if ei[6](ei[10][1])~=3432847829 then error(0xcf92) end
local S41x=nil
local Y3N=((2<1))
_yW1n:Toggle({
Title=(ei[8][79]),
Desc="",
Value=((2<1)),
Callback=function(_XQ20v)
if _XQ20v then
if Y3N then return end
Y3N=(((2-1)==0x1))
for _bRc,fPK in ipairs(workspace:GetDescendants())do
if fPK:IsA((ei[8][80]))and not yE7pz[fPK]then
yE7pz[fPK]=fPK.HoldDuration
fPK.HoldDuration=(0x2cb-0x2cb)
end
end
S41x=workspace.DescendantAdded:Connect(function(Odwe0)
if Y3N and Odwe0:IsA((ei[8][81]))and not yE7pz[Odwe0]then
yE7pz[Odwe0]=Odwe0.HoldDuration
Odwe0.HoldDuration=(0x0-0x0)
end
end)
else
if not Y3N then return end
Y3N=((not(0x0==0x0)))
for _dja1,_FvP5 in pairs(yE7pz)do
if _dja1 and _dja1.Parent then
_dja1.HoldDuration=_FvP5
end
end
for Rf5i in pairs(yE7pz)do
yE7pz[Rf5i]=nil
end
if S41x then
S41x:Disconnect()
S41x=nil
end
end
end
})
if ei[6](ei[10][2])~=1916741140 then error(0xcf44) end
_yW1n:Button({
Title=(ei[8][82]),
Desc="",
Icon=(ei[8][83]),
Callback=function()
local XYb=game.Players.LocalPlayer.PlayerGui:FindFirstChild((ei[8][84]))
if XYb then XYb:Destroy()end
local eX2pP=Instance.new((ei[8][85]))
local _H5OaP=(0x2-0x1)
local _jS2xS=((2<1))
local moEkQ=(((1+1)==0x1))
local _yock=Instance.new((ei[8][86]))
local _NIK=Instance.new((ei[8][87]))
local a98=Instance.new((ei[8][88]))
local kjv=Instance.new((ei[8][89]))
local _D32=Instance.new((ei[8][90]))
local _GWyBt=Instance.new((ei[8][91]))
local _icdC=Instance.new((ei[8][92]))
local _ZnQ=Instance.new((ei[8][93]))
local E87F=Instance.new((ei[8][94]))
local dUG=Instance.new((ei[8][95]))
local YHO=Instance.new((ei[8][96]))
eX2pP.Name=(ei[8][97])
eX2pP.Parent=game.Players.LocalPlayer:WaitForChild((ei[8][98]))
eX2pP.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
eX2pP.ResetOnSpawn=((0x0==0x1))
_yock.Parent=eX2pP
_yock.BackgroundColor3=Color3.fromRGB((0x1503-0x1460),(0x16e9-0x15ea),(0xc*0xb+0x5))
_yock.BorderColor3=Color3.fromRGB((0x1e*0x3+0xd),(0x39*0x2+0x6b),((213+0x82)-0x82))
_yock.Position=UDim2.new((0.100320168*1.0),(0x0-0x0),(0.379746825+0x0),(0x1c5-0x1c5))
_yock.Size=UDim2.new((0x299-0x299),(0x19*0x7+0xf),((0+0x2f6)-0x2f6),(0x27*0x1+0x12))
_NIK.Name=(ei[8][99])
_NIK.Parent=_yock
_NIK.BackgroundColor3=Color3.fromRGB(((79+0x368)-0x368),(0x21*0x7+0x18),(0x22*0x2+0x54))
_NIK.Size=UDim2.new(((0+0x1f3)-0x1f3),(0x318-0x2ec),(0x8f-0x8f),((28+0x2ee)-0x2ee))
_NIK.Font=Enum.Font.SourceSans
_NIK.Text=(ei[8][100])
_NIK.TextColor3=Color3.fromRGB((0x1b0-0x1b0),(0x2eb-0x2eb),((0+0x87)-0x87))
_NIK.TextSize=(14.0+0x0)
a98.Name=(ei[8][101])
a98.Parent=_yock
a98.BackgroundColor3=Color3.fromRGB((0xd70-0xc99),(0x2a7-0x1a8),((121+0x1e6)-0x1e6))
a98.Position=UDim2.new((0x0-0x0),(0xd9-0xd9),(0.491228074+0x1-0x1),(0x2a2-0x2a2))
a98.Size=UDim2.new((0x2a4-0x2a4),(0x20*0x1+0xc),((0+0x165)-0x165),(0x2*0xe+0x0))
a98.Font=Enum.Font.SourceSans
a98.Text=(ei[8][102])
a98.TextColor3=Color3.fromRGB((0x2a5-0x2a5),((0+0x13c)-0x13c),(0x30c-0x30c))
a98.TextSize=(14.0+0x1-0x1)
kjv.Name=(ei[8][103])
kjv.Parent=_yock
kjv.BackgroundColor3=Color3.fromRGB((0x12ed-0x11ee),((249+0x2d9)-0x2d9),(0x5c8-0x57e))
kjv.Position=UDim2.new((0.702823281*1.0),((0+0x240)-0x240),(0.491228074*1.0),(0x32b-0x32b))
kjv.Size=UDim2.new((0x0-0x0),(0xa*0x5+0x6),(0x28a-0x28a),(0x310-0x2f4))
kjv.Font=Enum.Font.SourceSans
kjv.Text=(ei[8][104])
kjv.TextColor3=Color3.fromRGB((0x1e5-0x1e5),((0+0x1bd)-0x1bd),(0x13d-0x13d))
kjv.TextSize=(14.0+0x1-0x1)
_D32.Parent=_yock
_D32.BackgroundColor3=Color3.fromRGB((0x4*0x3c+0x2),(0x374-0x338),(0x1e*0x8+0xf))
_D32.Position=UDim2.new((0.469327301*1.0),(0x264-0x264),(0x2d8-0x2d8),(0x0-0x0))
_D32.Size=UDim2.new((0x1ac-0x1ac),((100+0x260)-0x260),((0+0xa2)-0xa2),((28+0x26f)-0x26f))
_D32.Font=Enum.Font.SourceSans
_D32.Text=(ei[8][105])
_D32.TextColor3=Color3.fromRGB((0x302-0x302),(0x202-0x202),(0x283-0x283))
_D32.TextScaled=((not(0x1==0x0)))
_D32.TextSize=(14.0+0x0)
_D32.TextWrapped=((not(0x1==0x0)))
_GWyBt.Name=(ei[8][106])
_GWyBt.Parent=_yock
_GWyBt.BackgroundColor3=Color3.fromRGB((0x18*0x5+0xd),(0xb54-0xac3),(0x13*0xd+0x8))
_GWyBt.Position=UDim2.new((0.231578946+0x0),(0x0-0x0),(0x2c2-0x2c2),(0x0-0x0))
_GWyBt.Size=UDim2.new((0x41-0x41),(0x6*0x2+0x21),(0x24d-0x24d),(0x364-0x348))
_GWyBt.Font=Enum.Font.SourceSans
_GWyBt.Text=(ei[8][107])
_GWyBt.TextColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x358-0x358))
_GWyBt.TextScaled=(((0x1+0x0)==0x1))
_GWyBt.TextSize=(14.0*1.0)
_GWyBt.TextWrapped=((1<2))
_icdC.Name=(ei[8][108])
_icdC.Parent=_yock
_icdC.BackgroundColor3=Color3.fromRGB((0x59*0x2+0x4d),(0x143-0xee),((0+0x1f1)-0x1f1))
_icdC.Position=UDim2.new((0.468421042+0x1-0x1),(0x0-0x0),(0.491228074+0x1-0x1),(0x0-0x0))
_icdC.Size=UDim2.new((0x14e-0x14e),(0x1c2-0x196),(0x2c7-0x2c7),(0x1f1-0x1d5))
_icdC.Font=Enum.Font.SourceSans
_icdC.Text=(ei[8][109])
_icdC.TextColor3=Color3.fromRGB((0x20d-0x20d),((0+0x2f5)-0x2f5),(0x208-0x208))
_icdC.TextScaled=(((2-1)==0x1))
_icdC.TextSize=(14.0+0x1-0x1)
_icdC.TextWrapped=(((0x1+0x0)==0x1))
_ZnQ.Name=(ei[8][110])
_ZnQ.Parent=_yock
_ZnQ.BackgroundColor3=Color3.fromRGB((0x19*0x2+0x49),(0x3*0x2+0xf9),(0xe79-0xd82))
_ZnQ.Position=UDim2.new((0.231578946+0x0),(0x338-0x338),(0.491228074+0x1-0x1),(0x6f-0x6f))
_ZnQ.Size=UDim2.new((0x100-0x100),(0x1cd-0x1a0),(0x2d4-0x2d4),(0xe*0x2+0x1))
_ZnQ.Font=Enum.Font.SourceSans
_ZnQ.Text=(ei[8][111])
_ZnQ.TextColor3=Color3.fromRGB((0x179-0x179),(0x0-0x0),((0+0x20b)-0x20b))
_ZnQ.TextScaled=(((2-1)==0x1))
_ZnQ.TextSize=(14.0+0x0)
_ZnQ.TextWrapped=(((0x1+0x0)==0x1))
E87F.Name=(ei[8][112])
E87F.Parent=_yock
E87F.BackgroundColor3=Color3.fromRGB(((225+0x305)-0x305),(0x2*0x2+0x15),(0x66-0x66))
E87F.Font=Enum.Font.SourceSans
E87F.Size=UDim2.new(((0+0x34)-0x34),(0x2a4-0x277),(0x172-0x172),(0x3*0x2+0x16))
E87F.Text=(ei[8][113])
E87F.TextSize=(0x23a-0x21c)
E87F.Position=UDim2.new(((0+0x333)-0x333),(0x6a-0x6a),-(0x1cb-0x1ca),(0x201-0x1e6))
dUG.Name=(ei[8][114])
dUG.Parent=_yock
dUG.BackgroundColor3=Color3.fromRGB((0x52*0x2+0x1c),(0x30*0x2+0x36),(0x230a-0x2224))
dUG.Font=Enum.Font.SourceSans
dUG.Size=UDim2.new((0x0-0x0),((45+0x32e)-0x32e),(0x11e-0x11e),((28+0x9e)-0x9e))
dUG.Text=(ei[8][115])
dUG.TextSize=(0x394-0x36c)
dUG.Position=UDim2.new((0x1aa-0x1aa),(0x9*0x2+0x1a),-(0x20c-0x20b),(0x1b0-0x195))
YHO.Name=(ei[8][116])
YHO.Parent=_yock
YHO.BackgroundColor3=Color3.fromRGB((0x44*0x2+0x38),(0x672-0x5dc),(0x299-0x1b3))
YHO.Font=Enum.Font.SourceSans
YHO.Size=UDim2.new((0x0-0x0),(0x305-0x2d8),(0x0-0x0),(0x348-0x32c))
YHO.Text=(ei[8][117])
YHO.TextSize=((40+0xc2)-0xc2)
YHO.Position=UDim2.new(((0+0x2b7)-0x2b7),((44+0x1bc)-0x1bc),-(0x224-0x223),((57+0x30)-0x30))
YHO.Visible=((0x0==0x1))
_H5OaP=(0x200-0x1ff)
local UDp=game:GetService((ei[8][118])).LocalPlayer
local Nd0mK=game.Players.LocalPlayer.Character
local CAdH=Nd0mK and Nd0mK:FindFirstChildWhichIsA((ei[8][119]))
_jS2xS=(((0x1-0x1)==0x2))
game:GetService((ei[8][120])):SetCore((ei[8][121]),{
Title=(ei[8][122]),
Text=(ei[8][123]),
Icon=(ei[8][124]),
Duration=(0x2*0x2+0x1)
})
_yock.Active=((not(0x1==0x0)))
_yock.Draggable=((0x0==0x0))
kjv.MouseButton1Down:connect(function()
if _jS2xS==((0x0==0x0))then
_jS2xS=((2<1))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x0)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x1==0x0))))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x1==0x0))))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((1<2)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x0)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((1<2)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((1<2)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((2-1)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1+0x0)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((not(0x1==0x0))))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x0)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((0x1+0x0)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((0x1+0x0)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1+0x0)==0x1)))
UDp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
_jS2xS=((1<2))
for x1wL=(0x14-0x13),_H5OaP do
spawn(function()
local rOfyd=game:GetService((ei[8][125])).Heartbeat
moEkQ=((1<2))
local wfx=game.Players.LocalPlayer.Character
local _Jnupt=wfx and wfx:FindFirstChildWhichIsA((ei[8][126]))
while moEkQ and rOfyd:Wait()and wfx and _Jnupt and _Jnupt.Parent do
if _Jnupt.MoveDirection.Magnitude>(0x310-0x310)then
wfx:TranslateBy(_Jnupt.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=(((2-1)==0x1))
local DpLW=game.Players.LocalPlayer.Character
local d2d6=DpLW:FindFirstChildOfClass((ei[8][127]))or DpLW:FindFirstChildOfClass((ei[8][128]))
for _p2Zp,sQc in next,d2d6:GetPlayingAnimationTracks()do
sQc:AdjustSpeed((0x0-0x0))
end
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((1+1)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((not(0x0==0x0))))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((1+1)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x0==0x0))))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((not(0x0==0x0))))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((1+1)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((0x1-0x1)==0x2)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((1+1)==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((0x0==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((2<1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x1)))
UDp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((not(0x0==0x0))))
UDp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService((ei[8][129])).LocalPlayer.Character:FindFirstChildOfClass((ei[8][130])).RigType==Enum.HumanoidRigType.R6 then
local SFAv9=game.Players.LocalPlayer
local _xxIV2=SFAv9.Character.Torso
local FMNUd=((not(0x1==0x0)))
local n6nfg=((0x0==0x0))
local _BDtA={f=(0xf8-0xf8),b=((0+0x363)-0x363),l=(0x35a-0x35a),r=(0x211-0x211)}
local W1X={f=(0x9e-0x9e),b=((0+0x211)-0x211),l=(0x64-0x64),r=(0x0-0x0)}
local cqQ=((50+0x359)-0x359)
local mlRC=(0x382-0x382)
local PfZ=Instance.new((ei[8][131]),_xxIV2)
PfZ.P=(90000.0+0x0)
PfZ.maxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0*1.0))
PfZ.cframe=_xxIV2.CFrame
local R9DL=Instance.new((ei[8][132]),_xxIV2)
R9DL.velocity=Vector3.new((0x133-0x133),(0.1+0x1-0x1),((0+0x89)-0x89))
R9DL.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0+0x1-0x1))
if _jS2xS==((0x0==0x0))then
SFAv9.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while _jS2xS==((not(0x1==0x0)))or game:GetService((ei[8][133])).LocalPlayer.Character.Humanoid.Health==(0x11f-0x11f)do
game:GetService((ei[8][134])).RenderStepped:Wait()
if _BDtA.l+_BDtA.r~=(0x85-0x85)or _BDtA.f+_BDtA.b~=((0+0x30a)-0x30a)then
mlRC=(ei[9])({7,1,12,1,11,7,1,7,2,15,11},{(0.5+0x0)},mlRC,cqQ)
if mlRC>cqQ then
mlRC=cqQ
end
elseif not(_BDtA.l+_BDtA.r~=(0x92-0x92)or _BDtA.f+_BDtA.b~=((0+0x33f)-0x33f))and mlRC~=(0x2ea-0x2ea)then
mlRC=(ei[9])({7,1,12,1,9},{(0x1e0-0x1df)},mlRC)
if mlRC<(0x1d7-0x1d7)then
mlRC=(0x13d-0x13d)
end
end
if(_BDtA.l+_BDtA.r)~=(0x365-0x365)or(_BDtA.f+_BDtA.b)~=(0x33f-0x33f)then
R9DL.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_BDtA.f+_BDtA.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_BDtA.l+_BDtA.r,(_BDtA.f+_BDtA.b)*(0.2+0x1-0x1),(0xc-0xc)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*mlRC
W1X={f=_BDtA.f,b=_BDtA.b,l=_BDtA.l,r=_BDtA.r}
elseif(_BDtA.l+_BDtA.r)==(0x25d-0x25d)and(_BDtA.f+_BDtA.b)==(0x38-0x38)and mlRC~=(0x288-0x288)then
R9DL.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(W1X.f+W1X.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(W1X.l+W1X.r,(W1X.f+W1X.b)*(0.2+0x0),((0+0x1c0)-0x1c0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*mlRC
else
R9DL.velocity=Vector3.new((0xb9-0xb9),((0+0x2f3)-0x2f3),(0xce-0xce))
end
PfZ.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_BDtA.f+_BDtA.b)*(0x38a-0x358)*mlRC/cqQ),(0x0-0x0),(0x24b-0x24b))
end
_BDtA={f=(0x0-0x0),b=((0+0x12e)-0x12e),l=((0+0x3f)-0x3f),r=(0x0-0x0)}
W1X={f=(0x0-0x0),b=(0x70-0x70),l=(0x31d-0x31d),r=((0+0x64)-0x64)}
mlRC=(0x28b-0x28b)
PfZ:Destroy()
R9DL:Destroy()
SFAv9.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
moEkQ=((2<1))
else
local _GLJ=game.Players.LocalPlayer
local Orp4q=_GLJ.Character.UpperTorso
local RMuX=(((2-1)==0x1))
local TQsz=((0x0==0x0))
local R7Sog={f=(0x356-0x356),b=(0x320-0x320),l=(0x1e4-0x1e4),r=(0xb9-0xb9)}
local kbA={f=(0x0-0x0),b=(0x2c3-0x2c3),l=(0x29e-0x29e),r=((0+0xf3)-0xf3)}
local OtZ=(0x2ad-0x27b)
local rAJ=((0+0x55)-0x55)
local _tDL=Instance.new((ei[8][135]),Orp4q)
_tDL.P=(90000.0*1.0)
_tDL.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0+0x1-0x1),(9000000000.0*1.0))
_tDL.cframe=Orp4q.CFrame
local _lZtX2=Instance.new((ei[8][136]),Orp4q)
_lZtX2.velocity=Vector3.new(((0+0x16c)-0x16c),(0.1+0x0),(0x0-0x0))
_lZtX2.maxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0*1.0),(9000000000.0*1.0))
if _jS2xS==(((0x1+0x0)==0x1))then
_GLJ.Character.Humanoid.PlatformStand=((not(0x1==0x0)))
end
while _jS2xS==(((2-1)==0x1))or game:GetService((ei[8][137])).LocalPlayer.Character.Humanoid.Health==(0x221-0x221)do
wait()
if R7Sog.l+R7Sog.r~=(0x0-0x0)or R7Sog.f+R7Sog.b~=(0x0-0x0)then
rAJ=(ei[9])({7,1,12,1,11,7,1,7,2,15,11},{(0.5+0x1-0x1)},rAJ,OtZ)
if rAJ>OtZ then
rAJ=OtZ
end
elseif not(R7Sog.l+R7Sog.r~=(0x0-0x0)or R7Sog.f+R7Sog.b~=(0x29f-0x29f))and rAJ~=((0+0x215)-0x215)then
rAJ=(ei[9])({7,1,12,1,9},{((1+0x1e2)-0x1e2)},rAJ)
if rAJ<(0x20c-0x20c)then
rAJ=(0x340-0x340)
end
end
if(R7Sog.l+R7Sog.r)~=((0+0x318)-0x318)or(R7Sog.f+R7Sog.b)~=(0x319-0x319)then
_lZtX2.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(R7Sog.f+R7Sog.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(R7Sog.l+R7Sog.r,(R7Sog.f+R7Sog.b)*(0.2+0x0),(0x358-0x358)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*rAJ
kbA={f=R7Sog.f,b=R7Sog.b,l=R7Sog.l,r=R7Sog.r}
elseif(R7Sog.l+R7Sog.r)==(0x2e4-0x2e4)and(R7Sog.f+R7Sog.b)==(0x313-0x313)and rAJ~=((0+0x27a)-0x27a)then
_lZtX2.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(kbA.f+kbA.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(kbA.l+kbA.r,(kbA.f+kbA.b)*(0.2+0x1-0x1),((0+0x2a)-0x2a)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*rAJ
else
_lZtX2.velocity=Vector3.new((0x21e-0x21e),(0x0-0x0),(0x312-0x312))
end
_tDL.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((R7Sog.f+R7Sog.b)*((50+0x2d5)-0x2d5)*rAJ/OtZ),(0x114-0x114),(0x241-0x241))
end
R7Sog={f=(0x254-0x254),b=(0x29c-0x29c),l=(0x0-0x0),r=((0+0x1ea)-0x1ea)}
kbA={f=(0x0-0x0),b=((0+0x2d4)-0x2d4),l=(0xa2-0xa2),r=((0+0x2e8)-0x2e8)}
rAJ=((0+0x16a)-0x16a)
_tDL:Destroy()
_lZtX2:Destroy()
_GLJ.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
moEkQ=((2<1))
end
end)
local s7x
_NIK.MouseButton1Down:connect(function()
s7x=_NIK.MouseEnter:connect(function()
while s7x do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new(((0+0x382)-0x382),((1+0x137)-0x137),(0x314-0x314))
end
end)
end)
_NIK.MouseLeave:connect(function()
if s7x then
s7x:Disconnect()
s7x=nil
end
end)
local p1L
a98.MouseButton1Down:connect(function()
p1L=a98.MouseEnter:connect(function()
while p1L do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x1ab-0x1ab),-(0x174-0x173),(0x70-0x70))
end
end)
end)
a98.MouseLeave:connect(function()
if p1L then
p1L:Disconnect()
p1L=nil
end
end)
game:GetService((ei[8][138])).LocalPlayer.CharacterAdded:Connect(function(OaL)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((1+1)==0x1))
end)
_GWyBt.MouseButton1Down:connect(function()
_H5OaP=(ei[9])({7,1,12,1,11},{(0x26-0x25)},_H5OaP)
_icdC.Text=_H5OaP
if _jS2xS==(((0x1+0x0)==0x1))then
moEkQ=((2<1))
for xd8r=(0x3d-0x3c),_H5OaP do
spawn(function()
local TxWm=game:GetService((ei[8][139])).Heartbeat
moEkQ=(((0x1+0x0)==0x1))
local _zaiw=game.Players.LocalPlayer.Character
local qIm=_zaiw and _zaiw:FindFirstChildWhichIsA((ei[8][140]))
while moEkQ and TxWm:Wait()and _zaiw and qIm and qIm.Parent do
if qIm.MoveDirection.Magnitude>(0x0-0x0)then
_zaiw:TranslateBy(qIm.MoveDirection)
end
end
end)
end
end
end)
_ZnQ.MouseButton1Down:connect(function()
if _H5OaP==(0x30a-0x309)then
_icdC.Text=(ei[8][141])
wait((0xf-0xe))
_icdC.Text=_H5OaP
else
_H5OaP=(ei[9])({7,1,12,1,9},{(0x6-0x5)},_H5OaP)
_icdC.Text=_H5OaP
if _jS2xS==((0x0==0x0))then
moEkQ=((0x0==0x1))
for p6W5=(0xc1-0xc0),_H5OaP do
spawn(function()
local vnAA=game:GetService((ei[8][142])).Heartbeat
moEkQ=((1<2))
local _EYuF9=game.Players.LocalPlayer.Character
local yHGl=_EYuF9 and _EYuF9:FindFirstChildWhichIsA((ei[8][143]))
while moEkQ and vnAA:Wait()and _EYuF9 and yHGl and yHGl.Parent do
if yHGl.MoveDirection.Magnitude>(0x0-0x0)then
_EYuF9:TranslateBy(yHGl.MoveDirection)
end
end
end)
end
end
end
end)
E87F.MouseButton1Click:Connect(function()
eX2pP:Destroy()
end)
dUG.MouseButton1Click:Connect(function()
_NIK.Visible=((not(0x0==0x0)))
a98.Visible=((0x0==0x1))
kjv.Visible=((not(0x0==0x0)))
_GWyBt.Visible=(((0x1-0x1)==0x2))
_icdC.Visible=((2<1))
_ZnQ.Visible=((2<1))
dUG.Visible=((not(0x0==0x0)))
YHO.Visible=(((0x1+0x0)==0x1))
eX2pP.Frame.BackgroundTransparency=((1+0x2e)-0x2e)
E87F.Position=UDim2.new((0x2f0-0x2f0),(0x12c-0x12c),-(0x2fa-0x2f9),(0x3ae-0x375))
end)
YHO.MouseButton1Click:Connect(function()
_NIK.Visible=(((2-1)==0x1))
a98.Visible=((not(0x1==0x0)))
kjv.Visible=((0x0==0x0))
_GWyBt.Visible=((0x0==0x0))
_icdC.Visible=((0x0==0x0))
_ZnQ.Visible=((not(0x1==0x0)))
dUG.Visible=(((2-1)==0x1))
YHO.Visible=((not(0x0==0x0)))
eX2pP.Frame.BackgroundTransparency=(0x33a-0x33a)
E87F.Position=UDim2.new((0xf5-0xf5),(0x0-0x0),-((1+0x241)-0x241),(0xa*0x2+0x7))
end)
end
})
if ei[6](ei[10][3])~=1013876950 then error(0xe350) end
local _QkQ=((not(0x0==0x0)))
local iP20h=((16+0x1c6)-0x1c6)
if(((3294*2717+4)%25)==0x5)then end
local xOPrI=nil
local E9s4k=nil
_yW1n:Toggle({
Title=(ei[8][144]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(uSF)
_QkQ=uSF
if uSF then
local QqsY=game.Players.LocalPlayer.Character
local K4s=QqsY and QqsY:FindFirstChild((ei[8][145]))
if K4s then
if E9s4k==nil then
E9s4k=K4s.WalkSpeed
end
K4s.WalkSpeed=iP20h
end
xOPrI=game:GetService((ei[8][146])).Heartbeat:Connect(function()
local Ce8CT=game.Players.LocalPlayer.Character
local G9n5=Ce8CT and Ce8CT:FindFirstChild((ei[8][147]))
if G9n5 and G9n5.WalkSpeed~=iP20h then
G9n5.WalkSpeed=iP20h
end
end)
print((ei[8][148]),iP20h)
else
if xOPrI then
xOPrI:Disconnect()
xOPrI=nil
end
local eBxz=game.Players.LocalPlayer.Character
local Ess=eBxz and eBxz:FindFirstChild((ei[8][149]))
if Ess then
if E9s4k then
Ess.WalkSpeed=E9s4k
E9s4k=nil
end
end
print((ei[8][150]))
end
end
})
if ei[6](ei[10][4])~=2449279843 then error(0x350a) end
_yW1n:Slider({
Title=(ei[8][151]),
Desc="",
Step=(0x36-0x35),
Value={
Default=(0x40-0x30),
Min=(0x3*0x5+0x1),
Max=(0x39f-0x1ab)
},
Callback=function(_oRQ1)
print((ei[8][152]),_oRQ1)
iP20h=_oRQ1
if _QkQ then
local Corh=game.Players.LocalPlayer.Character
local _EHnq0=Corh and Corh:FindFirstChild((ei[8][153]))
if _EHnq0 then
_EHnq0.WalkSpeed=_oRQ1
end
end
end
})
if(((3886*2975+6)%38)>=0x26)then end
_yW1n:Toggle({
Title=(ei[8][154]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_Gtz)
local U4dK=game:GetService((ei[8][155])).LocalPlayer
local yvz=game:GetService((ei[8][156]))
local _u1cqB=U4dK.Character
if _Gtz then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if _u1cqB then
for hVEM,_h1bER in ipairs(_u1cqB:GetDescendants())do
if _h1bER:IsA((ei[8][157]))then
_h1bER.CanCollide=(((0x1-0x1)==0x2))
end
end
end
_G.NoclipConnection=yvz.Stepped:Connect(function()
local ufg=U4dK.Character
if ufg then
for rKRg,_xo6H in ipairs(ufg:GetDescendants())do
if _xo6H:IsA((ei[8][158]))then
_xo6H.CanCollide=(((1+1)==0x1))
end
end
end
end)
_G.CharacterAddedConnection=U4dK.CharacterAdded:Connect(function(T79)
task.wait((0.5*1.0))
if _Gtz then
for a5X,Aff4 in ipairs(T79:GetDescendants())do
if Aff4:IsA((ei[8][159]))then
Aff4.CanCollide=((2<1))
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
if _u1cqB then
for _oKT,_CZBZ9 in ipairs(_u1cqB:GetDescendants())do
if _CZBZ9:IsA((ei[8][160]))then
_CZBZ9.CanCollide=((not(0x1==0x0)))
end
end
end
end
end
})
if ei[6](ei[10][1])~=3432847829 then error(0x4723) end
_yW1n:Toggle({
Title=(ei[8][161]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(V02jy)
if V02jy then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService((ei[8][162])).JumpRequest:Connect(function()
local D9qF=game:GetService((ei[8][163])).LocalPlayer
local _ewf=D9qF.Character
if _ewf then
local _ch6l=_ewf:FindFirstChildOfClass((ei[8][164]))
if _ch6l then
_ch6l:ChangeState(Enum.HumanoidStateType.Jumping)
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
local giTo=game:GetService((ei[8][165]))
if ei[6](ei[10][2])~=1916741140 then error(0xea46) end
local _BGsp=giTo.LocalPlayer
if(((149*362+1)%66)==0x36)then end
local _AODC=game:GetService((ei[8][166]))
local z1Wj=(0x4*0x2+0x3e)
local xtFF=((0x0==0x1))
local Kc8T=z1Wj
if(((561*4059+6)%63)==0x10)then end
local _pw0Ln=nil
if(((197*2804+6)%76)==0x4b)then end
local function bkG6X(seH)
local _i4d2I=workspace.CurrentCamera
if _i4d2I then
_i4d2I.FieldOfView=seH
end
end
local function GR35()
if ei[6](ei[10][3])~=1013876950 then error(0xcffa) end
if xtFF then
bkG6X(Kc8T)
else
bkG6X(z1Wj)
end
end
_yW1n:Toggle({
Title=(ei[8][167]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(WGXdr)
xtFF=WGXdr
if WGXdr then
bkG6X(Kc8T)
if not _pw0Ln then
_pw0Ln=_BGsp.CharacterAdded:Connect(GR35)
end
else
bkG6X(z1Wj)
if _pw0Ln then
_pw0Ln:Disconnect()
_pw0Ln=nil
end
end
end
})
_yW1n:Slider({
Title=(ei[8][168]),
Desc="",
Step=(0x30c-0x30b),
Value={
Default=z1Wj,
Min=((70+0x141)-0x141),
Max=((120+0x77)-0x77)
},
Callback=function(ghjur)
Kc8T=ghjur
if xtFF then
bkG6X(ghjur)
end
end
})
if(((3090*3593+6)%83)==0x20)then end
_yW1n:Toggle({
Title=(ei[8][169]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_EKMKH)
if _EKMKH then
game.Lighting.Ambient=Color3.new((0x2f2-0x2f1),((1+0x26)-0x26),(0xbb-0xba))
else
game.Lighting.Ambient=Color3.new((0.3*1.0),(0.3*1.0),(0.3*1.0))
end
end
})
_yW1n:Button({
Title=(ei[8][170]),
Desc="",
Callback=function()
local _qKE=game:GetService((ei[8][171]))
local ZfA=game:GetService((ei[8][172]))
local VYTFK=_qKE.LocalPlayer
local function ZQJN()
local FmV3a=VYTFK.Character
if not FmV3a or not FmV3a.Parent then
FmV3a=VYTFK.CharacterAdded:Wait()
end
return FmV3a
end
local kdHDQ=ZQJN()
local _UX9aK=kdHDQ:WaitForChild((ei[8][173]))
local PDjPK=kdHDQ:WaitForChild((ei[8][174]))
local _bfvR8=VYTFK:WaitForChild((ei[8][175]))
for _YGJO,DF2 in pairs(_bfvR8:GetChildren())do
if DF2.Name==(ei[8][176])then
DF2:Destroy()
end
end
local gvXuz=Instance.new((ei[8][177]))
gvXuz.Name=(ei[8][178])
gvXuz.Parent=_bfvR8
local ypnf=Instance.new((ei[8][179]))
ypnf.Size=UDim2.new((0x215-0x215),((100+0x114)-0x114),(0x1c5-0x1c5),(0x28a-0x258))
ypnf.Position=UDim2.new((0.5+0x0),-(0x36a-0x338),(0.1*1.0),(0x1c9-0x1c9))
ypnf.Text=(ei[8][180])
ypnf.BackgroundColor3=Color3.fromRGB(((255+0x255)-0x255),(0x208-0x208),(0x0-0x0))
ypnf.Parent=gvXuz
local rwnz7=(((1+1)==0x1))
local _Wnd=nil
local _qTI={}
local function _GAwUc()
_qTI={}
for _kYbe,EmBa in ipairs(kdHDQ:GetDescendants())do
if EmBa:IsA((ei[8][181]))then
table.insert(_qTI,{EmBa,EmBa.Transparency})
EmBa.Transparency=(0.5+0x1-0x1)
end
end
end
local function _QzUZi()
for _jyBwW,_liVlY in ipairs(_qTI)do
local Wj1Hn=_liVlY[(0x12-0x11)]
local _CW5h=_liVlY[(0x12d-0x12b)]
if Wj1Hn and Wj1Hn.Parent then
Wj1Hn.Transparency=_CW5h
end
end
_qTI={}
end
local function v6NdP()
if _Wnd then return end
_GAwUc()
_Wnd=ZfA.Heartbeat:Connect(function()
if not PDjPK or not PDjPK.Parent then
return
end
local GpagC=PDjPK.CFrame
local BKah=GpagC*CFrame.new((0x0-0x0),-((200000+0x63)-0x63),((0+0x29a)-0x29a))
PDjPK.CFrame=BKah
_UX9aK.CameraOffset=BKah:ToObjectSpace(CFrame.new(GpagC.Position)).Position
ZfA.RenderStepped:Wait()
PDjPK.CFrame=GpagC
_UX9aK.CameraOffset=Vector3.new((0x2db-0x2db),(0x0-0x0),(0x1c9-0x1c9))
end)
end
local function CThu()
if _Wnd then
_Wnd:Disconnect()
_Wnd=nil
end
_QzUZi()
if PDjPK and PDjPK.Parent then
PDjPK.CFrame=PDjPK.CFrame
end
if _UX9aK then
_UX9aK.CameraOffset=Vector3.new(((0+0x27f)-0x27f),(0x146-0x146),(0x275-0x275))
end
end
local function cQH()
rwnz7=(ei[9])({7,1,13},{},rwnz7)
if rwnz7 then
v6NdP()
ypnf.Text=(ei[8][182])
ypnf.BackgroundColor3=Color3.fromRGB((0x166-0x166),(0x44*0x2+0x77),(0x0-0x0))
else
CThu()
ypnf.Text=(ei[8][183])
ypnf.BackgroundColor3=Color3.fromRGB((0x3f8-0x2f9),(0x291-0x291),((0+0x18f)-0x18f))
end
end
ypnf.MouseButton1Click:Connect(cQH)
VYTFK.CharacterAdded:Connect(function(bPta)
kdHDQ=bPta
_UX9aK=kdHDQ:WaitForChild((ei[8][184]))
PDjPK=kdHDQ:WaitForChild((ei[8][185]))
if rwnz7 then
CThu()
v6NdP()
end
end)
end
})
_yW1n:Button({
Title=(ei[8][186]),
Callback=function()
local yAz=Instance.new((ei[8][187]))
local ahn=Instance.new((ei[8][188]))
local _v78K=Instance.new((ei[8][189]))
local _ZGo=Instance.new((ei[8][190]))
local tw5C=Instance.new((ei[8][191]))
local hXUpa=Instance.new((ei[8][192]))
local _EsV8=Instance.new((ei[8][193]))
local _AA91=Instance.new((ei[8][194]))
local qyZXi=Instance.new((ei[8][195]))
local xwJ2=Instance.new((ei[8][196]))
local NU2=Instance.new((ei[8][197]))
local bjN7=Instance.new((ei[8][198]))
local vnvO7=Instance.new((ei[8][199]))
local aFx=Instance.new((ei[8][200]))
local xZwbV=Instance.new((ei[8][201]))
local KccM=Instance.new((ei[8][202]))
yAz.Name=(ei[8][203])
yAz.Parent=game.CoreGui
yAz.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ahn.Name=(ei[8][204])
ahn.Parent=yAz
ahn.Active=((1<2))
ahn.BackgroundColor3=Color3.fromRGB((0x37c-0x37c),(0xe10-0xd7a),(0x1bf-0x100))
ahn.BorderSizePixel=(0x0-0x0)
ahn.Draggable=(((0x1+0x0)==0x1))
ahn.Position=UDim2.new((0.482438415+0x1-0x1),(0x0-0x0),(0.454874992*1.0),(0x356-0x356))
ahn.Size=UDim2.new((0x34f-0x34f),(0x70*0x2+0xd),((0+0x30)-0x30),(0xd*0x2+0x1))
_v78K.Name=(ei[8][205])
_v78K.Parent=ahn
_v78K.BackgroundColor3=Color3.fromRGB(((80+0x13d)-0x13d),(0x7d0-0x780),(0x28*0x2+0x0))
_v78K.BorderSizePixel=(0x345-0x345)
_v78K.Draggable=(((2-1)==0x1))
_v78K.Position=UDim2.new(-(0.00200000009+0x0),(0x354-0x354),(0.989000022*1.0),(0x0-0x0))
_v78K.Size=UDim2.new((0x18c-0x18c),(0x16*0xa+0x11),(0x27d-0x27d),(0x27*0x3+0x16))
_ZGo.Name=(ei[8][206])
_ZGo.Parent=_v78K
_ZGo.BackgroundColor3=Color3.fromRGB((0x26d-0x26d),(0x17*0x6+0xc),(0x213-0x154))
_ZGo.BorderSizePixel=(0x119-0x119)
_ZGo.Position=UDim2.new(-(0.000210968778+0x1-0x1),(0x0-0x0),-(0.00395679474*1.0),(0xc1-0xc1))
_ZGo.Size=UDim2.new((0x6c-0x6c),((237+0x6a)-0x6a),(0x1df-0x1df),(0x8*0x2+0xb))
_ZGo.Font=Enum.Font.SourceSans
_ZGo.Text=(ei[8][207])
_ZGo.TextColor3=Color3.fromRGB((0x270-0x171),(0x2e4-0x1e5),(0x9*0x1c+0x3))
_ZGo.TextScaled=((1<2))
_ZGo.TextSize=(14.0+0x1-0x1)
_ZGo.TextWrapped=(((2-1)==0x1))
tw5C.Name=(ei[8][208])
tw5C.Parent=_v78K
tw5C.BackgroundColor3=Color3.fromRGB((0x7*0x2+0x31),(0x9*0x2+0x2d),((63+0x14e)-0x14e))
tw5C.BorderColor3=Color3.fromRGB((0x9-0x9),(0x0-0x0),(0x147-0x88))
tw5C.BorderSizePixel=(0x204-0x204)
tw5C.Position=UDim2.new((0.445025861+0x1-0x1),(0x0-0x0),(0.402877688+0x1-0x1),(0x51-0x51))
tw5C.Size=UDim2.new((0x0-0x0),(0x3dc-0x36d),(0x6b-0x6b),(0x11*0x1+0x10))
tw5C.Font=Enum.Font.SourceSans
tw5C.PlaceholderColor3=Color3.fromRGB((0x20*0x7+0x1f),(0x15ea-0x14eb),(0x72*0x2+0x1b))
tw5C.Text=(ei[8][209])
tw5C.TextColor3=Color3.fromRGB((0x34e-0x24f),(0x48*0x2+0x6f),(0x3a*0x2+0x8b))
tw5C.TextScaled=((1<2))
tw5C.TextSize=(14.0+0x1-0x1)
tw5C.TextWrapped=((0x0==0x0))
hXUpa.Name=(ei[8][210])
hXUpa.Parent=_v78K
hXUpa.BackgroundColor3=Color3.fromRGB(((0+0x2d0)-0x2d0),(0xc4e-0xbb8),(0x12*0xa+0xb))
hXUpa.BorderSizePixel=(0x22e-0x22e)
hXUpa.Position=UDim2.new((0.0759493634*1.0),(0x1fc-0x1fc),(0.705797076+0x0),(0x0-0x0))
hXUpa.Size=UDim2.new((0x1f1-0x1f1),((199+0x22)-0x22),(0x139-0x139),(0x6*0x2+0x14))
hXUpa.Font=Enum.Font.SourceSans
hXUpa.Text=(ei[8][211])
hXUpa.TextColor3=Color3.fromRGB((0x1b*0x9+0xc),(0x3e3-0x2e4),((255+0x370)-0x370))
hXUpa.TextScaled=(((2-1)==0x1))
hXUpa.TextSize=(14.0+0x0)
hXUpa.TextWrapped=(((0x1+0x0)==0x1))
hXUpa.MouseButton1Click:Connect(function()
local _mzEv=game.Players.LocalPlayer.Character.HumanoidRootPart
hXUpa.Visible=(((1+1)==0x1))
qyZXi.Text=(ei[8][212])
qyZXi.TextColor3=Color3.fromRGB(((0+0xee)-0xee),(0x32*0x2+0x9b),(0x2c6-0x2c6))
xwJ2.Visible=((1<2))
aFx.Visible=((not(0x1==0x0)))
local Oug=Instance.new((ei[8][213]),_mzEv)
local _gxb96=Instance.new((ei[8][214]),_mzEv)
Oug.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService((ei[8][215])).RenderStepped:connect(function()
_gxb96.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
_gxb96.D=(0x13c7-0x3f)
_gxb96.P=(0x19f0a0-0x186a00)
_gxb96.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
_EsV8.Name=(ei[8][216])
_EsV8.Parent=_v78K
_EsV8.BackgroundColor3=Color3.fromRGB(((80+0x294)-0x294),(0x690-0x640),(0x3a1-0x351))
_EsV8.BorderSizePixel=(0x1fe-0x1fe)
_EsV8.Position=UDim2.new((0.0759493634+0x1-0x1),(0x2f8-0x2f8),(0.402877688*1.0),(0xad-0xad))
_EsV8.Size=UDim2.new((0x0-0x0),(0x15*0x2+0x2d),(0x2d6-0x2d6),(0x200-0x1e0))
_EsV8.ZIndex=(0x2a4-0x2a4)
_EsV8.Font=Enum.Font.SourceSans
_EsV8.Text=(ei[8][217])
_EsV8.TextColor3=Color3.fromRGB((0x5e*0x2+0x43),(0x16*0xb+0xd),(0x24db-0x23dc))
_EsV8.TextScaled=(((0x1+0x0)==0x1))
_EsV8.TextSize=(14.0+0x0)
_EsV8.TextWrapped=(((0x1+0x0)==0x1))
_AA91.Name=(ei[8][218])
_AA91.Parent=_v78K
_AA91.BackgroundColor3=Color3.fromRGB((0x910-0x8c0),(0x18*0x2+0x20),(0x1e*0x2+0x14))
_AA91.BorderSizePixel=(0x18e-0x18e)
_AA91.Position=UDim2.new((0.299983799+0x1-0x1),(0x335-0x335),(0.239817441+0x1-0x1),(0x1f5-0x1f5))
_AA91.Size=UDim2.new(((0+0x353)-0x353),(0xe*0x6+0x1),(0x2b0-0x2b0),(0x10e-0xff))
_AA91.Font=Enum.Font.SourceSans
_AA91.Text=(ei[8][219])
_AA91.TextColor3=Color3.fromRGB((0x41*0x2+0x7d),((255+0xa7)-0xa7),(0x474-0x375))
_AA91.TextScaled=((not(0x1==0x0)))
_AA91.TextSize=(14.0+0x1-0x1)
_AA91.TextWrapped=((0x0==0x0))
qyZXi.Name=(ei[8][220])
qyZXi.Parent=_v78K
qyZXi.BackgroundColor3=Color3.fromRGB(((80+0x324)-0x324),(0x21*0x2+0xe),(0x230-0x1e0))
qyZXi.BorderSizePixel=(0x0-0x0)
qyZXi.Position=UDim2.new((0.546535194*1.0),(0x79-0x79),(0.239817441+0x1-0x1),((0+0xd9)-0xd9))
qyZXi.Size=UDim2.new(((0+0xd2)-0xd2),(0xd8-0xbd),((0+0x24d)-0x24d),(0xe*0x1+0x1))
qyZXi.Font=Enum.Font.SourceSans
qyZXi.Text=(ei[8][221])
qyZXi.TextColor3=Color3.fromRGB((0x1f*0x8+0x7),((0+0x131)-0x131),(0x247-0x247))
qyZXi.TextScaled=(((2-1)==0x1))
qyZXi.TextSize=(14.0*1.0)
qyZXi.TextWrapped=((0x0==0x0))
xwJ2.Name=(ei[8][222])
xwJ2.Parent=_v78K
xwJ2.BackgroundColor3=Color3.fromRGB((0x2ca-0x2ca),((150+0x50)-0x50),((191+0x266)-0x266))
xwJ2.BorderSizePixel=(0x343-0x343)
xwJ2.Position=UDim2.new((0.0759493634+0x0),(0x343-0x343),(0.705797076+0x0),(0x0-0x0))
xwJ2.Size=UDim2.new((0x21-0x21),(0x27*0x5+0x4),(0x11-0x11),(0x71-0x51))
xwJ2.Visible=(((0x1-0x1)==0x2))
xwJ2.Font=Enum.Font.SourceSans
xwJ2.Text=(ei[8][223])
xwJ2.TextColor3=Color3.fromRGB((0x7b*0x2+0x9),(0x17e8-0x16e9),((255+0x295)-0x295))
xwJ2.TextScaled=(((0x1+0x0)==0x1))
xwJ2.TextSize=(14.0+0x1-0x1)
xwJ2.TextWrapped=((not(0x1==0x0)))
xwJ2.MouseButton1Click:Connect(function()
local _NJ2xE=game.Players.LocalPlayer.Character.HumanoidRootPart
hXUpa.Visible=(((2-1)==0x1))
qyZXi.Text=(ei[8][224])
qyZXi.TextColor3=Color3.fromRGB((0x2*0x7f+0x1),(0x226-0x226),(0x1ed-0x1ed))
wait()
xwJ2.Visible=((not(0x0==0x0)))
aFx.Visible=((not(0x0==0x0)))
_NJ2xE:FindFirstChildOfClass((ei[8][225])):Destroy()
_NJ2xE:FindFirstChildOfClass((ei[8][226])):Destroy()
end)
NU2.Name=(ei[8][227])
NU2.Parent=ahn
NU2.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x99)-0x99),(0x25*0x2+0x75))
NU2.BorderSizePixel=(0x1a6-0x1a6)
NU2.Size=UDim2.new((0x0-0x0),((57+0x29a)-0x29a),(0x186-0x186),(0x4c-0x31))
NU2.Font=Enum.Font.SourceSans
NU2.Text=(ei[8][228])
NU2.TextColor3=Color3.fromRGB((0x182-0x83),(0x57*0x2+0x51),(0x16*0xb+0xd))
NU2.TextScaled=((1<2))
NU2.TextSize=(14.0+0x1-0x1)
NU2.TextWrapped=((1<2))
bjN7.Name=(ei[8][229])
bjN7.Parent=ahn
bjN7.BackgroundColor3=Color3.fromRGB((0x247-0x247),(0x15ae-0x1518),((191+0x331)-0x331))
bjN7.BorderSizePixel=(0x39-0x39)
bjN7.Position=UDim2.new((0.875*1.0),(0x75-0x75),(0x21d-0x21d),(0x237-0x237))
bjN7.Size=UDim2.new((0x282-0x282),(0x9*0x3+0x0),(0xa7-0xa7),(0x3*0x2+0x15))
bjN7.Font=Enum.Font.SourceSans
bjN7.Text=(ei[8][230])
bjN7.TextColor3=Color3.fromRGB((0x254-0x155),((255+0x25e)-0x25e),(0x17e8-0x16e9))
bjN7.TextScaled=(((2-1)==0x1))
bjN7.TextSize=(14.0+0x0)
bjN7.TextWrapped=((0x0==0x0))
bjN7.MouseButton1Click:Connect(function()
yAz:Destroy()
end)
vnvO7.Name=(ei[8][231])
vnvO7.Parent=ahn
vnvO7.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0xb*0xd+0x7),(0xb31-0xa72))
vnvO7.BorderSizePixel=((0+0xbf)-0xbf)
vnvO7.Position=UDim2.new((0.75+0x1-0x1),(0x166-0x166),(0x35c-0x35c),((0+0x383)-0x383))
vnvO7.Size=UDim2.new((0x30-0x30),(0x7*0x2+0xd),(0x2ba-0x2ba),(0x201-0x1e6))
vnvO7.Font=Enum.Font.SourceSans
vnvO7.Text=(ei[8][232])
vnvO7.TextColor3=Color3.fromRGB((0x1d*0x2+0xc5),(0x74*0x2+0x17),(0x18*0x2+0xcf))
vnvO7.TextScaled=(((2-1)==0x1))
vnvO7.TextSize=(14.0+0x0)
vnvO7.TextWrapped=((0x0==0x0))
function Mini()
if vnvO7.Text==(ei[8][233])then
vnvO7.Text=(ei[8][234])
_v78K.Visible=((2<1))
elseif vnvO7.Text==(ei[8][235])then
vnvO7.Text=(ei[8][236])
_v78K.Visible=((1<2))
end
end
vnvO7.MouseButton1Click:Connect(Mini)
aFx.Name=(ei[8][237])
aFx.Parent=yAz
aFx.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0xd5-0xd5))
aFx.BorderSizePixel=(0x23b-0x23b)
aFx.Position=UDim2.new((0.117647067+0x1-0x1),(0x241-0x241),(0.550284624+0x0),(0x168-0x168))
aFx.Size=UDim2.new((0.148000002+0x1-0x1),(0x242-0x242),(0.314999998*1.0),((0+0x10e)-0x10e))
aFx.Visible=((not(0x0==0x0)))
aFx.Active=((1<2))
aFx.Draggable=((0x0==0x0))
xZwbV.Name=(ei[8][238])
xZwbV.Parent=aFx
xZwbV.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x293-0x1fd),(0x4*0x2f+0x3))
xZwbV.BorderSizePixel=(0x0-0x0)
xZwbV.Position=UDim2.new((0.134719521+0x1-0x1),(0x137-0x137),(0.0152013302+0x1-0x1),(0x0-0x0))
xZwbV.Size=UDim2.new((0.708999991*1.0),(0x0-0x0),(0.499000013+0x1-0x1),(0x234-0x234))
xZwbV.Font=Enum.Font.SourceSans
xZwbV.Text=(ei[8][239])
xZwbV.TextColor3=Color3.fromRGB((0xaf5-0x9f6),(0x2b6-0x1b7),(0x15*0x2+0xd5))
xZwbV.TextScaled=(((2-1)==0x1))
xZwbV.TextSize=(14.0+0x1-0x1)
xZwbV.TextWrapped=((1<2))
xZwbV.TouchLongPress:Connect(function()
local kciY=game.Players.LocalPlayer.Character.HumanoidRootPart
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
kciY.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
xZwbV.MouseButton1Click:Connect(function()
local J7ydS=game.Players.LocalPlayer.Character.HumanoidRootPart
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x0))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x0))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1+0x1-0x1))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*tw5C.Text
wait((0.1*1.0))
J7ydS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x28f-0x28f)
end)
KccM.Name=(ei[8][240])
KccM.Parent=aFx
KccM.BackgroundColor3=Color3.fromRGB((0x76-0x76),(0x32b-0x295),(0x251-0x192))
KccM.BorderSizePixel=(0x354-0x354)
KccM.Position=UDim2.new((0.134000003*1.0),(0x354-0x354),(0.479999989+0x0),((0+0x16a)-0x16a))
KccM.Rotation=(180.0*1.0)
KccM.Size=UDim2.new((0.708999991*1.0),((0+0x30c)-0x30c),(0.499000013*1.0),(0x367-0x367))
KccM.Font=Enum.Font.SourceSans
KccM.Text=(ei[8][241])
KccM.TextColor3=Color3.fromRGB(((255+0x186)-0x186),(0x14f-0x50),(0x5f*0x2+0x41))
KccM.TextScaled=(((0x1+0x0)==0x1))
KccM.TextSize=(14.0*1.0)
KccM.TextWrapped=((0x0==0x0))
KccM.TouchLongPress:Connect(function()
local _ZYf=game.Players.LocalPlayer.Character.HumanoidRootPart
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x1-0x1))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
_ZYf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0xe9-0xe9)
end)
KccM.MouseButton1Click:Connect(function()
local DQX1Y=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1+0x1-0x1))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x1-0x1))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x1-0x1))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1*1.0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-tw5C.Text
wait((0.1+0x0))
DQX1Y.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
end,
})
if(((3265*1685+5)%27)==0x3)then end
_yW1n:Button({
Title=(ei[8][242]),
Desc=(ei[8][243]),
Callback=function()
local zqHf=Instance.new((ei[8][244]))
zqHf.Name=(ei[8][245])
zqHf.Parent=game.Players.LocalPlayer:WaitForChild((ei[8][246]))
local SmZAO=Instance.new((ei[8][247]))
SmZAO.Name=(ei[8][248])
SmZAO.Size=UDim2.new((0x1a0-0x1a0),(0x10f-0x15),(0x0-0x0),((120+0xae)-0xae))
SmZAO.Position=UDim2.new((0.5*1.0),-(0x5dc-0x55f),(0.5+0x1-0x1),-(0x9*0x2+0x2a))
SmZAO.BackgroundColor3=Color3.fromRGB(((30+0x1f6)-0x1f6),(0x3*0x2+0x18),(0x359-0x331))
SmZAO.BackgroundTransparency=(0.3+0x1-0x1)
SmZAO.BorderSizePixel=(0x3a-0x3a)
SmZAO.Active=((not(0x1==0x0)))
SmZAO.Draggable=((not(0x1==0x0)))
SmZAO.Parent=zqHf
local I3Hq=Instance.new((ei[8][249]))
I3Hq.CornerRadius=UDim.new(((0+0x145)-0x145),(0x232-0x22a))
I3Hq.Parent=SmZAO
local dVsJR=Instance.new((ei[8][250]))
dVsJR.Thickness=(0x34-0x33)
dVsJR.Color=Color3.fromRGB((0x1c*0x9+0x3),(0x412-0x313),(0x40e-0x30f))
dVsJR.Transparency=(0.6+0x1-0x1)
dVsJR.Parent=SmZAO
local Cf6=Instance.new((ei[8][251]))
Cf6.Name=(ei[8][252])
Cf6.Size=UDim2.new((0xc2-0xc1),(0x144-0x144),(0x0-0x0),((30+0x18d)-0x18d))
Cf6.Position=UDim2.new((0x178-0x178),(0x3f-0x3f),(0x173-0x173),(0x28a-0x28a))
Cf6.BackgroundTransparency=(0x6-0x5)
Cf6.Text=(ei[8][253])
Cf6.TextColor3=Color3.fromRGB((0x37a-0x29e),(0xe9c-0xdc0),(0x448-0x349))
Cf6.TextScaled=((1<2))
Cf6.Font=Enum.Font.GothamBold
Cf6.Parent=SmZAO
local _jMB=Instance.new((ei[8][254]))
_jMB.Name=(ei[8][255])
_jMB.Size=UDim2.new(((1+0x342)-0x342),-(0x364-0x350),(0x6d-0x6d),(0x11*0x2+0x6))
_jMB.Position=UDim2.new(((0+0x233)-0x233),(0x8c-0x82),(0xd7-0xd7),(0x483-0x460))
_jMB.BackgroundTransparency=(0x13-0x12)
_jMB.Text=(ei[8][256])
_jMB.TextColor3=Color3.fromRGB((0x8f7-0x7f8),(0x42*0x2+0x7b),(0x58*0x2+0x4f))
_jMB.TextSize=(0x23d-0x22b)
_jMB.Font=Enum.Font.GothamMedium
_jMB.TextXAlignment=Enum.TextXAlignment.Left
_jMB.Parent=SmZAO
local bakA=Instance.new((ei[8][257]))
bakA.Name=(ei[8][258])
bakA.Size=UDim2.new((0x0-0x0),(0x11*0x4+0xc),((0+0x32c)-0x32c),(0xc*0x2+0x6))
bakA.Position=UDim2.new((0.5+0x0),-(0x50-0x28),(0x2e3-0x2e2),-(0x1a*0x1+0xe))
bakA.BackgroundColor3=Color3.fromRGB((0x78-0x3c),(0x7*0x8+0x4),(0x22*0x2+0xc))
bakA.BackgroundTransparency=(0.3+0x1-0x1)
bakA.Text=(ei[8][259])
bakA.TextColor3=Color3.fromRGB((0x1db-0xdc),((255+0xf8)-0xf8),(0x21de-0x20df))
bakA.TextSize=(0xe*0x1+0x2)
bakA.Font=Enum.Font.GothamMedium
bakA.AutoButtonColor=((not(0x0==0x0)))
bakA.Parent=SmZAO
local _h9b=Instance.new((ei[8][260]))
_h9b.CornerRadius=UDim.new((0x22f-0x22f),(0x2*0x2+0x0))
_h9b.Parent=bakA
bakA.MouseEnter:Connect(function()
bakA.BackgroundTransparency=(0.1*1.0)
end)
bakA.MouseLeave:Connect(function()
bakA.BackgroundTransparency=(0.3*1.0)
end)
local AS1A=game.Players.LocalPlayer
local _XrrR=AS1A.Character or AS1A.CharacterAdded:Wait()
local iBT=_XrrR:WaitForChild((ei[8][261]))
local function _E23g()
if iBT and iBT.Parent then
local _JdJ6=iBT.Position
_jMB.Text=string.format((ei[8][262]),_JdJ6.X,_JdJ6.Y,_JdJ6.Z)
end
end
_E23g()
local NrE=game:GetService((ei[8][263]))
local d8sc5=NrE.RenderStepped:Connect(_E23g)
AS1A.CharacterAdded:Connect(function(o5J)
_XrrR=o5J
iBT=_XrrR:WaitForChild((ei[8][264]))
_E23g()
end)
bakA.MouseButton1Click:Connect(function()
local ZAegz=_jMB.Text
setclipboard(ZAegz)
local stXIk=bakA.Text
bakA.Text=(ei[8][265])
bakA.TextColor3=Color3.fromRGB(((100+0x45)-0x45),(0x74*0x2+0x17),(0x2c*0x2+0xc))
task.wait((0.8+0x1-0x1))
bakA.Text=stXIk
bakA.TextColor3=Color3.fromRGB((0x19e6-0x18e7),(0x15d-0x5e),(0x26d9-0x25da))
end)
zqHf.AncestryChanged:Connect(function()
if not zqHf.Parent then
d8sc5:Disconnect()
end
end)
local SmMHp=Instance.new((ei[8][266]))
SmMHp.Name=(ei[8][267])
SmMHp.Size=UDim2.new((0x17c-0x17c),(0x150-0x138),(0x16d-0x16d),((24+0x58)-0x58))
SmMHp.Position=UDim2.new(((1+0xe8)-0xe8),-(0x344-0x328),(0x73-0x73),(0x2*0x2+0x0))
SmMHp.BackgroundTransparency=(0x2d1-0x2d0)
SmMHp.Text=(ei[8][268])
SmMHp.TextColor3=Color3.fromRGB((0x30*0x2+0x68),((200+0x381)-0x381),(0x56*0x2+0x1c))
SmMHp.TextSize=(0xae-0x9c)
SmMHp.Font=Enum.Font.GothamBold
SmMHp.Parent=SmZAO
SmMHp.MouseButton1Click:Connect(function()
zqHf:Destroy()
end)
SmMHp.MouseEnter:Connect(function()
SmMHp.TextColor3=Color3.fromRGB((0x1f*0x8+0x7),(0x316-0x2b2),(0x7d0-0x76c))
end)
SmMHp.MouseLeave:Connect(function()
SmMHp.TextColor3=Color3.fromRGB((0x11*0x2+0xa6),(0x16*0x9+0x2),(0x22*0x2+0x84))
end)
end,
})
local ce3TW=YigoX:Tab({
Title=(ei[8][269]),
Icon=(ei[8][270]),
})
if ei[6](ei[10][4])~=2449279843 then error(0xf3a3) end
local ce3TW=ce3TW:Section({Title=(ei[8][271]),Opened=((not(0x1==0x0)))})
ce3TW:Button({
Title=(ei[8][272]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][273])))()
end,
})
if(((3493*2944+3)%72)>=0x48)then end
ce3TW:Button({
Title=(ei[8][274]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][275])))()
end,
})
if(((345*1131+3)%86)==0x12)then end
ce3TW:Button({
Title=(ei[8][276]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][277])))()
end,
})
ce3TW:Button({
Title=(ei[8][278]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][279])))()
end,
})
if ei[6](ei[10][1])~=3432847829 then error(0x573e) end
ce3TW:Button({
Title=(ei[8][280]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][281])))()
end,
})
ce3TW:Button({
Title=(ei[8][282]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][283])))()
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x954a) end
ce3TW:Button({
Title=(ei[8][284]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][285])))()
end,
})
if(((1295*3960+2)%33)>=0x21)then end
ce3TW:Button({
Title=(ei[8][286]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][287])))()
end,
})
ce3TW:Button({
Title=(ei[8][288]),
Callback=function()
(ei[11])(game:HttpGet((ei[8][289])))()
end,
})
local giTo=game:GetService((ei[8][290]))
if ei[6](ei[10][3])~=1013876950 then error(0x37cb) end
local xYLwO=giTo.LocalPlayer
local zzFaH=nil
local _zE2p=(ei[8][291])
local _KGYOt=((5+0x15c)-0x15c)
local scm=((0x0==0x1))
if ei[6](ei[10][4])~=2449279843 then error(0xc735) end
local _MTuS=(((1+1)==0x1))
local Qnn
if ei[6](ei[10][1])~=3432847829 then error(0xcdec) end
local function SvD()
if(((93*1735+5)%68)==0x23)then end
local tCixn={}
for UOl,c7J in ipairs(giTo:GetPlayers())do
if c7J~=xYLwO then
table.insert(tCixn,c7J.Name)
end
end
return tCixn
end
if(((2579*3727+6)%37)==0x16)then end
local function N0G84(L72)
if not L72 or not L72.Parent then return nil end
local DBNpw=L72.Character
if not DBNpw then return nil end
if(((1876*1429+2)%97)>=0x61)then end
return DBNpw:FindFirstChild((ei[8][292]))
end
local function _xJCE(E7zS9,qQPcJ,ueVMM)
if qQPcJ==(ei[8][293])then
return E7zS9*CFrame.new((0x0-0x0),((0+0x291)-0x291),-ueVMM)
elseif qQPcJ==(ei[8][294])then
return E7zS9*CFrame.new((0x0-0x0),(0x2e7-0x2e7),ueVMM)
elseif qQPcJ==(ei[8][295])then
return E7zS9*CFrame.new(-ueVMM,(0x126-0x126),(0x36f-0x36f))
elseif qQPcJ==(ei[8][296])then
return E7zS9*CFrame.new(ueVMM,(0x2dc-0x2dc),(0xae-0xae))
elseif qQPcJ==(ei[8][297])then
return E7zS9*CFrame.new((0x1fd-0x1fd),ueVMM,(0x0-0x0))
elseif qQPcJ==(ei[8][298])then
return E7zS9*CFrame.new((0x2c4-0x2c4),-ueVMM,(0x13f-0x13f))
elseif qQPcJ==(ei[8][299])then
local hGsB=tick()*math.rad(((120+0x222)-0x222))
local _HWPBW=E7zS9.Position+Vector3.new(math.cos(hGsB)*ueVMM,(0x309-0x309),math.sin(hGsB)*ueVMM)
if ei[6](ei[10][2])~=1916741140 then error(0x8da0) end
return CFrame.new(_HWPBW,E7zS9.Position)
end
if(((2120*2425+1)%42)>=0x2a)then end
return E7zS9
end
local function _S8YF()
if not zzFaH or not zzFaH.Parent then return end
local IGMG=N0G84(xYLwO)
local kXNwR=N0G84(zzFaH)
if ei[6](ei[10][3])~=1013876950 then error(0xb69b) end
if not IGMG or not kXNwR then return end
IGMG.CFrame=_xJCE(kXNwR.CFrame,_zE2p,_KGYOt)
end
local function PqWbD()
if(((112*2386+3)%78)==0x42)then end
if not zzFaH or not zzFaH.Parent then return end
if ei[6](ei[10][4])~=2449279843 then error(0xf398) end
local kjgs=N0G84(xYLwO)
if(((37*1176+5)%14)>=0xe)then end
local _JDs9s=N0G84(zzFaH)
if not kjgs or not _JDs9s then return end
if ei[6](ei[10][1])~=3432847829 then error(0x8847) end
_JDs9s.CFrame=_xJCE(kjgs.CFrame,_zE2p,_KGYOt)
end
if ei[6](ei[10][2])~=1916741140 then error(0x66d3) end
local function m9tsE(vrumx)
local adxd=SvD()
if Qnn then
pcall(function()Qnn:SetValues(adxd)end)
pcall(function()Qnn:Refresh(adxd)end)
pcall(function()Qnn:Refresh()end)
end
if ei[6](ei[10][3])~=1013876950 then error(0xc599) end
if not vrumx then
S46VS:Notify({
Title=(ei[8][300]),
Content=(ei[9])({12,1,7,1,6,12,2,5,5},{(ei[8][301]),(ei[8][302])},adxd),
Icon=(ei[8][303]),
Duration=(0x66-0x63),
})
end
end
local lglI=YigoX:Tab({Title=(ei[8][304]),Icon=(ei[8][305])})
Qnn=lglI:Dropdown({
Title=(ei[8][306]),
Desc=(ei[8][307]),
Values=SvD(),
Value=nil,
Callback=function(_P9kH2)
if _P9kH2 and _P9kH2~=""then
zzFaH=giTo:FindFirstChild(_P9kH2)
else
zzFaH=nil
end
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0x402b) end
lglI:Button({
Title=(ei[8][308]),
Desc=(ei[8][309]),
Callback=function()
m9tsE(((2<1)))
end,
})
lglI:Dropdown({
Title=(ei[8][310]),
Desc=(ei[8][311]),
Values={(ei[8][312]),(ei[8][313]),(ei[8][314]),(ei[8][315]),(ei[8][316]),(ei[8][317]),(ei[8][318])},
Value=(ei[8][319]),
Callback=function(Uax9r)
_zE2p=Uax9r
end,
})
if(((2005*2321+6)%42)==0xa)then end
lglI:Slider({
Title=(ei[8][320]),
Desc=(ei[8][321]),
Step=(0x18-0x17),
Value={Min=(0xcb-0xca),Max=(0x1b*0x3+0x13),Default=(0xcf-0xca)},
Callback=function(KhwU)
_KGYOt=KhwU
end,
})
lglI:Toggle({
Title=(ei[8][322]),
Desc="",
Value=((2<1)),
Callback=function(_cbGs)
if _cbGs and scm then return end
scm=_cbGs
if _cbGs then
task.spawn(function()
while scm do
_S8YF()
task.wait((0x7-0x7))
end
end)
end
end,
})
if ei[6](ei[10][1])~=3432847829 then error(0x6353) end
lglI:Button({
Title=(ei[8][323]),
Desc="",
Callback=function()
if not zzFaH or not zzFaH.Parent then
S46VS:Notify({
Title=(ei[8][324]),
Content=(ei[8][325]),
Icon=(ei[8][326]),
Duration=(0x3*0x1+0x0),
})
return
end
if not N0G84(zzFaH)then
S46VS:Notify({
Title=(ei[8][327]),
Content=(ei[8][328]),
Icon=(ei[8][329]),
Duration=(0x24-0x21),
})
return
end
_S8YF()
S46VS:Notify({
Title=(ei[8][330]),
Content=(ei[8][331]),
Icon=(ei[8][332]),
Duration=(0x3e-0x3c),
})
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x5ebc) end
lglI:Toggle({
Title=(ei[8][333]),
Desc=(ei[8][334]),
Value=((not(0x0==0x0))),
Callback=function(gf4)
if gf4 and _MTuS then return end
_MTuS=gf4
if gf4 then
task.spawn(function()
while _MTuS do
PqWbD()
task.wait((0x33d-0x33d))
end
end)
end
end,
})
if ei[6](ei[10][3])~=1013876950 then error(0x8000) end
lglI:Button({
Title=(ei[8][335]),
Desc=(ei[8][336]),
Callback=function()
if not zzFaH or not zzFaH.Parent then
S46VS:Notify({
Title=(ei[8][337]),
Content=(ei[8][338]),
Icon=(ei[8][339]),
Duration=(0x51-0x4e),
})
return
end
if not N0G84(zzFaH)then
S46VS:Notify({
Title=(ei[8][340]),
Content=(ei[8][341]),
Icon=(ei[8][342]),
Duration=(0x30-0x2d),
})
return
end
PqWbD()
S46VS:Notify({
Title=(ei[8][343]),
Content=(ei[8][344]),
Icon=(ei[8][345]),
Duration=((2+0x1bd)-0x1bd),
})
end,
})
if(((3957*2747+5)%55)==0xf)then end
local giTo=game:GetService((ei[8][346]))
local _kxOAM=""
local XVfiP=(ei[8][347])
local _IUfqc=(((1+1)==0x1))
local Yzb=(0x0-0x0)
local _jSq=((0+0xe)-0xe)
local function N0G84()
local mBH=giTo.LocalPlayer and giTo.LocalPlayer.Character
return mBH and mBH:FindFirstChild((ei[8][348]))
end
local function _LIi(Do9T)
if not Do9T or Do9T==""then return nil end
if(((944*71+3)%48)==0x1e)then end
local jFck9,_W5DKT=pcall(function()
local AKLd=(ei[11])((ei[8][349])..Do9T..(ei[8][350]))
return AKLd and AKLd()
end)
if jFck9 and typeof(_W5DKT)==(ei[8][351])then return _W5DKT end
local _Ab8={}
for _RZY in string.gmatch(Do9T,(ei[8][352]))do
_Ab8[#_Ab8+((1+0x194)-0x194)]=tonumber(_RZY)
end
if#_Ab8>=((3+0xd)-0xd)then
return CFrame.new(_Ab8[((1+0x308)-0x308)],_Ab8[((2+0x177)-0x177)],_Ab8[(0x78-0x75)])
end
return nil
end
local function QsW(_Vpz3g)
local _iJno=N0G84()
if not _iJno then return((0x0==0x1))end
local _kZWJ=_LIi(_kxOAM)
if not _kZWJ then return(((1+1)==0x1))end
if(((1337*3029+6)%41)==0xe)then end
if XVfiP==(ei[8][353])and not _Vpz3g then
_jSq=(ei[9])({7,1,12,1,11},{(0x145-0x144)},_jSq)
local _yqU5E,_IUNy=_jSq,_iJno.CFrame
task.spawn(function()
for b3xWK=(0x36f-0x36e),((30+0x9b)-0x9b)do
if _jSq~=_yqU5E then return end
local LtJ=N0G84()
if not LtJ then return end
LtJ.CFrame=_IUNy:Lerp(_kZWJ,b3xWK/(0x373-0x355))
task.wait()
end
end)
else
if(((2710*1109+1)%36)==0x21)then end
_iJno.CFrame=_kZWJ
end
if(((934*2228+5)%41)==0x1f)then end
return((0x0==0x0))
end
if(((2954*3724+4)%42)>=0x2a)then end
local function Gvnv()
Yzb=(ei[9])({7,1,12,1,11},{((1+0x14c)-0x14c)},Yzb)
if(((1890*211+5)%15)>=0xf)then end
local iO7Q=Yzb
if ei[6](ei[10][4])~=2449279843 then error(0x2c9c) end
task.spawn(function()
while _IUfqc and Yzb==iO7Q do
QsW((((0x1+0x0)==0x1)))
task.wait((0xc-0xc))
end
end)
end
local function AWS(_e10vD)
if setclipboard then setclipboard(_e10vD)
elseif toclipboard then toclipboard(_e10vD)end
end
if ei[6](ei[10][1])~=3432847829 then error(0x30ba) end
local CVghF=YigoX:Tab({
Title=(ei[8][354]),
Icon=(ei[8][355]),
})
CVghF:Code({
Title=(ei[8][356]),
Code=(ei[8][357])
})
if(((293*2281+4)%47)>=0x2f)then end
local CVghF=CVghF:Section({
Title=(ei[8][358]),
Opened=((0x0==0x0)),
})
if(((3079*2084+2)%95)>=0x5f)then end
local nzNi=CVghF:Input({
Title=(ei[8][359]),
Desc=(ei[8][360]),
Value="",
Placeholder=(ei[8][361]),
Callback=function(_oEN5v)
_kxOAM=_oEN5v
end,
})
if(((279*1292+2)%83)==0x48)then end
CVghF:Button({
Title=(ei[8][362]),
Desc="",
Callback=function()
if QsW()then
S46VS:Notify({Title=(ei[8][363]),Content=_kxOAM,Icon=(ei[8][364]),Duration=(0x3e-0x3c)})
else
S46VS:Notify({Title=(ei[8][365]),Content=(ei[8][366]),Icon=(ei[8][367]),Duration=(0x24-0x20)})
end
end,
})
CVghF:Toggle({
Title=(ei[8][368]),
Desc="",
Value=((0x0==0x1)),
Callback=function(uWo)
_IUfqc=uWo
if uWo then
Gvnv()
else
Yzb=(ei[9])({7,1,12,1,11},{(0x143-0x142)},Yzb)
end
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0xb16e) end
CVghF:Dropdown({
Title=(ei[8][369]),
Desc="",
Values={(ei[8][370]),(ei[8][371])},
Value=(ei[8][372]),
Callback=function(Dca)
XVfiP=Dca
end,
})
CVghF:Button({
Title=(ei[8][373]),
Desc="",
Callback=function()
local uION=N0G84()
if not uION then return end
local _mIp=uION.Position
local _Fpv=string.format((ei[8][374]),_mIp.X,_mIp.Y,_mIp.Z)
AWS(_Fpv)
nzNi:Set(_Fpv)
S46VS:Notify({Title=(ei[8][375]),Content=_Fpv,Icon=(ei[8][376]),Duration=(0x28a-0x287)})
end,
})
local giTo=game:GetService((ei[8][377]))
if(((679*3644+6)%38)>=0x26)then end
local NVE=game:GetService((ei[8][378]))
if(((1684*3140+6)%91)==0x3a)then end
local CNtaA={
[(ei[8][379])]={
Idle=(0x24b9d863-0x192),Idle2=(0x3df9a5c14-0x3bae07e98),Idle3=(0xd32167c8-0x9e590dd6),
Walk=(0x2b9cd9520-0x295139ac0),Run=(0xdee5c31*0x2+0x8dd3100),Jump=(0x24b9e494-0x1c7),
Fall=(0x28*0xeb0ba0+0x24),Swim=(0x24b9ef2d-0x38),SwimIdle=(0x26*0xf76b7f+0x25),Climb=(0xb*0x356b570+0x7),
},
[(ei[8][380])]={
Idle=(0x271b918d-0x2f5),Idle2=(0x271b95c9-0x384),Idle3=(0x26*0x16411a2+0x1d),
Walk=(0x7552def2-0x4e373f4c),Run=(0x9*0x45865ce+0x6),Jump=(0x12*0x22c32b1+0x4),
Fall=(0x271b88ec-0x156),Swim=(0x7*0x5963a3c+0x5),SwimIdle=(0x271ba06b-0x236),Climb=((656114359+0x20f)-0x20f),
},
[(ei[8][381])]={
Idle=(0xade40f6*0x2+0xefc40a7),Idle2=(0x24b8cb5a-0x383),Idle3=(0x7836eb0*0x2+0x25c145e7),
Walk=(0x24b8df80-0x11e),Run=(0x24b8cfe2-0x30),Jump=(0x24b8ce57-0x2b0),
Fall=((616087089+0xe3)-0xe3),Swim=((616092998+0x1d5)-0x1d5),SwimIdle=(0x24b8db22-0x197),Climb=(0x2b9b5cfb5-0x294fd159e),
},
[(ei[8][382])]={
Idle=(0x665cabc88-0x63986fca0),Idle2=(0x1e6e965af-0x1baa5a242),Idle3=((885477856+0x18f)-0x18f),
Walk=(0xa*0x46d2dc2+0x6),Run=((742638842+0x2ce)-0x2ce),Jump=(0x2071c76*0x2+0x2835888a),
Fall=(0xc*0x3b04fdd+0x3),Swim=(0xa1b8f1e*0x2+0x180ca838),SwimIdle=(0x639883b90-0x60d4472cc),Climb=(0x60d42e32b-0x5e0ff25d2),
},
[(ei[8][383])]={
Idle=((616006778+0x367)-0x367),Idle2=(0x125bc4cb8-0x10104c321),Idle3=(0x10033cf5*0x2+0x14d5f754),
Walk=(0x2b9a0b2e0-0x294e91540),Run=(0x8b4d772*0x2+0x134de3aa),Jump=(0x24b78d2e-0x46),
Fall=((616005863+0x17c)-0x17c),Swim=(0x11*0x228eac3+0x2),SwimIdle=((616012453+0x2e)-0x2e),Climb=(0x14a733c89-0x125bbc408),
},
[(ei[8][384])]={
Idle=(0xc*0x30f755c+0x6),Idle2=((616138447+0x2d0)-0x2d0),Idle3=(0x69b9b124-0x34dcd892),
Walk=(0x4bbee4521-0x49734a020),Run=(0x24b9920b-0x1fb),Jump=(0x9*0x4149da3+0x0),
Fall=(0xb0d23b7*0x2+0xe9f3131),Swim=((616143378+0x179)-0x179),SwimIdle=((616144772+0x5d)-0x5d),Climb=(0x24b97581-0x1a7),
},
[(ei[8][385])]={
Idle=(0xeb1d5a5*0x2+0x23306715),Idle2=((1083450166+0xbe)-0xbe),Idle3=(0x247ab3803-0x206d11558),
Walk=((1083473930+0x2c6)-0x2c6),Run=(0x8128a37a-0x409451bd),Jump=((1083455352+0x85)-0x85),
Fall=(0x2dcb679*0x2+0x3ada9c91),Swim=((1083464683+0x2dd)-0x2dd),SwimIdle=(0x40946b19-0x316),Climb=(0x4093f8860-0x3c8ab8fda),
},
[(ei[8][386])]={
Idle=(0x2ea9394d-0x2b3),Idle2=(0x2ea9493e-0x216),Idle3=(0x838e52710-0x7fe6d026c),
Walk=((782843345+0x36d)-0x36d),Run=((782842708+0x203)-0x203),Jump=((782847020+0xce)-0xce),
Fall=(0x986f6b6*0x2+0x1b9b5c6b),Swim=(0x1d29c9a7c-0x1a3f357d6),SwimIdle=((782845186+0x239)-0x239),Climb=(0x2*0x17549fee+0x1),
},
[(ei[8][387])]={
Idle=(0x363d93c0-0x15c),Idle2=(0x4a94c4cc4-0x4730ea65e),Idle3=(0x3cb5a5d2-0x313),
Walk=(0x7*0x7bfb7f5+0x3),Run=(0xb3a2355*0x2+0x1fc99ae9),Jump=((910016857+0x26d)-0x26d),
Fall=(0x76a6973a2-0x7342becac),Swim=(0x5*0xad92f7f+0x3),SwimIdle=(0xabe08f7*0x2+0x20c1e65b),Climb=(0x12d90711*0x2+0x108b698b),
},
[(ei[8][388])]={
Idle=((845397899+0x1cb)-0x1cb),Idle2=(0x6809401*0x2+0x2562a1c6),Idle3=(0x4*0xd6da791+0x3),
Walk=(0x11*0x2f6d066+0xa),Run=(0x22*0x17b6634+0x1d),Jump=((845398858+0x117)-0x117),
Fall=(0x61a1351b0-0x5e7af9960),Swim=(0x3263d0b2-0x224),SwimIdle=(0x160bacbc1-0x12e56f7ca),Climb=(0x192b190e*0x2+0xd768a),
},
[(ei[8][389])]={
Idle=(0x24b91ef5-0x236),Idle2=(0x2704b7d80-0x24b925800),Idle3=(0x17*0x24b7cb6+0x15),
Walk=(0x14*0x1d61062+0x7),Run=(0x1cd61c4*0x2+0x211e6fcc),Jump=((616115533+0x110)-0x110),
Fall=(0x12*0x20a47fe+0x5),Swim=(0x24b93ea7-0x267),SwimIdle=(0x1b*0x15c31db+0x4),Climb=(0x24b90550-0x24e),
},
[(ei[8][390])]={
Idle=((1083195517+0x2a1)-0x2a1),Idle2=(0x1575ea14*0x2+0x15a4b755),Idle3=(0x9718b9b*0x2+0x2ea5d69e),
Walk=((1083178339+0x1c)-0x1c),Run=(0x11eabc01*0x2+0x1cbb1b30),Jump=((1083218792+0x1db)-0x1db),
Fall=(0x28*0x19d342d+0x13),Swim=(0x4090ab67-0x168),SwimIdle=(0x4090b585-0x47),Climb=(0x812017600-0x7d1716a50),
},
[(ei[8][391])]={
Idle=(0x1517a4df0-0x1274b0432),Idle2=(0xc2046e9*0x2+0x11f07851),Idle3=(0x3ead407cc-0x3b60c3d48),
Walk=((707897309+0x7e)-0x7e),Run=(0x546238da-0x2a311c6d),Jump=(0x34bd3cdd8-0x321a2d05a),
Fall=(0x3ca5e5c0c-0x3a02dbc38),Swim=(0x2a3157f2-0x197),SwimIdle=(0x2a319efb-0x150),Climb=(0x64c898e*0x2+0x1d977e6c),
},
[(ei[8][392])]={
Idle=(0x12*0x2f3d638+0x6),Idle2=((891633237+0x215)-0x215),Idle3=((1047759695+0xcb)-0xcb),
Walk=(0x19*0x220362f+0x12),Run=(0x23*0x184b8fd+0x12),Jump=(0x3c21b7*0x2+0x34ace494),
Fall=(0x12*0x2f3d57b+0x3),Swim=(0xb*0x4d4d967+0x5),SwimIdle=(0x63a6b3330-0x605457e48),Climb=((891609353+0x97)-0x97),
},
[(ei[8][393])]={
Idle=(0x2cc00757-0x1a5),Idle2=(0xb1b6542*0x2+0x16893eae),Idle3=(0x9*0x5dd5244+0x1),
Walk=(0x2cc01670-0x1d3),Run=(0x2effacf*0x2+0x26e0175c),Jump=(0x24*0x13e3915+0x22),
Fall=((750780242+0x37)-0x37),Swim=((750784579+0x2b0)-0x2b0),SwimIdle=(0x53c1653*0x2+0x2247e5f2),Climb=(0x23*0x1475066+0x9),
},
[(ei[8][394])]={
Idle=((657595757+0x35b)-0x35b),Idle2=(0x2731b3b7-0x230),Idle3=(0xfbd2756*0x2+0x154d5684),
Walk=(0x273172fc0-0x24be5bcc4),Run=(0x2731a464-0xb0),Jump=(0x273e8750-0x66),
Fall=((657600338+0x1e4)-0x1e4),Swim=(0x937b8e7*0x2+0x14c22219),SwimIdle=((657557095+0x5b)-0x5b),Climb=(0x8b37602*0x2+0x15d6ddc9),
},
}
local uYHp={
(ei[8][395]),(ei[8][396]),(ei[8][397]),(ei[8][398]),
(ei[8][399]),(ei[8][400]),(ei[8][401]),(ei[8][402]),
(ei[8][403]),(ei[8][404]),(ei[8][405]),(ei[8][406]),
(ei[8][407]),(ei[8][408]),(ei[8][409]),(ei[8][410]),
}
if ei[6](ei[10][3])~=1013876950 then error(0xc397) end
local boqj={
Idle=((507766666+0xea)-0xea),Idle2=((507766951+0x250)-0x250),Idle3=(0x872d3cc*0x2+0xd5e3ff2),
Walk=(0x1e441557-0x235),Run=((507767714+0xf3)-0xf3),Jump=(0x1e43e17f-0x77),
Fall=((507767968+0x6b)-0x6b),Swim=((507784897+0x12b)-0x12b),SwimIdle=(0x2d6646218-0x2b8203357),Climb=(0x8c86094*0x2+0xcb32264),
}
local _O8E3={
idle=(ei[8][411]),walk=(ei[8][412]),run=(ei[8][413]),jump=(ei[8][414]),
fall=(ei[8][415]),swim=(ei[8][416]),swimidle=(ei[8][417]),climb=(ei[8][418]),
}
if(((4032*1781+4)%97)==0x40)then end
local IipE0=nil
if ei[6](ei[10][4])~=2449279843 then error(0x5358) end
local _Nns=nil
local function bRtZ()
if(((2328*774+3)%35)==0x12)then end
local _e4dQ=giTo.LocalPlayer and giTo.LocalPlayer.Character
local _Vlfr=_e4dQ and _e4dQ:FindFirstChild((ei[8][419]))
if(((1754*1013+4)%81)>=0x51)then end
if _Vlfr~=IipE0 then
IipE0=_Vlfr
if ei[6](ei[10][1])~=3432847829 then error(0x8f5f) end
_Nns=nil
end
return _Vlfr
end
local function ELCX()
local IfSk3=giTo.LocalPlayer and giTo.LocalPlayer.Character
local ughH=IfSk3 and IfSk3:FindFirstChildOfClass((ei[8][420]))
if ei[6](ei[10][2])~=1916741140 then error(0x352f) end
return ughH and ughH:FindFirstChildOfClass((ei[8][421])),ughH
end
if(((119*378+5)%30)==0x1a)then end
local function U3JX()
local _X6Aqv,QJfz=ELCX()
return QJfz and QJfz.RigType==Enum.HumanoidRigType.R6
end
local function _kep(RY7,OTfjy)
local rBp61,_kTWz={},RY7
if(((3869*251+3)%21)==0x2)then end
while _kTWz and _kTWz~=OTfjy do
table.insert(rBp61,(0x17-0x16),_kTWz.Name)
if ei[6](ei[10][3])~=1013876950 then error(0x7bdd) end
_kTWz=_kTWz.Parent
end
if(((2996*2274+6)%38)==0xd)then end
return table.concat(rBp61,(ei[8][422]))
end
if(((85*2914+3)%78)==0x2f)then end
local function iFp(_pTq1m,zgdwo)
if(((3436*2164+1)%22)==0x12)then end
local EVsW=_pTq1m
for _buPO in string.gmatch(zgdwo,(ei[8][423]))do
EVsW=EVsW and EVsW:FindFirstChild(_buPO)
if(((3139*2869+5)%51)>=0x33)then end
if not EVsW then return nil end
end
if(((3736*1361+6)%75)==0x18)then end
return EVsW
end
local function CTb()
if ei[6](ei[10][4])~=2449279843 then error(0x411f) end
if _Nns then return(((0x1+0x0)==0x1))end
if(((3664*2333+1)%48)>=0x30)then end
local DxeJv=bRtZ()
if ei[6](ei[10][1])~=3432847829 then error(0x120d) end
if not DxeJv then return(((1+1)==0x1))end
if(((2779*3263+2)%63)>=0x3f)then end
_Nns={}
for _MJ8X,l4SJ4 in ipairs(DxeJv:GetDescendants())do
if l4SJ4:IsA((ei[8][424]))then
_Nns[_kep(l4SJ4,DxeJv)]=l4SJ4.AnimationId
end
end
if ei[6](ei[10][2])~=1916741140 then error(0x10c9) end
return(((0x1+0x0)==0x1))
end
if ei[6](ei[10][3])~=1013876950 then error(0x45fe) end
local function _naf()
if not _Nns then return((0x0==0x1))end
local _AGLag=bRtZ()
if(((196*586+4)%16)==0x0)then end
if not _AGLag then return((2<1))end
if(((2054*144+1)%89)==0x2d)then end
for QeZi,_w1SG in pairs(_Nns)do
local ATeEB=iFp(_AGLag,QeZi)
if(((108*2113+1)%67)==0x3f)then end
if ATeEB and ATeEB:IsA((ei[8][425]))then
pcall(function()ATeEB.AnimationId=_w1SG end)
end
end
if(((2502*4025+1)%83)==0x7)then end
return(((2-1)==0x1))
end
local function UX1E(L0ff1,_HAt)
local z5FZp=L0ff1.Parent
if(((2920*3777+5)%94)==0x6)then end
while z5FZp and z5FZp~=_HAt do
local h4Gq=_O8E3[string.lower(z5FZp.Name)]
if h4Gq then
if h4Gq==(ei[8][426])then
if string.find(L0ff1.Name,(ei[8][427]))then return(ei[8][428])end
if string.find(L0ff1.Name,(ei[8][429]))then return(ei[8][430])end
end
if ei[6](ei[10][4])~=2449279843 then error(0xf000) end
return h4Gq
end
z5FZp=z5FZp.Parent
end
if(((1451*437+3)%57)>=0x39)then end
return nil
end
local function HnT(_Xgu,YHi)
for B4lH,_e15l in ipairs(_Xgu:GetDescendants())do
if _e15l:IsA((ei[8][431]))then YHi(_e15l)end
end
end
local function mZKc()
if(((3488*2407+1)%86)>=0x56)then end
local _HaDKn=ELCX()
if ei[6](ei[10][1])~=3432847829 then error(0xa827) end
if not _HaDKn then return end
if(((337*2954+3)%73)>=0x49)then end
for _AIH,wmy in ipairs(_HaDKn:GetPlayingAnimationTracks())do
pcall(function()wmy:Stop((0x1b5-0x1b5))end)
end
end
if(((3116*3889+2)%48)>=0x30)then end
local function _KPl(xmDp)
local gHXP={}
local XrY=ELCX()
if(((834*3528+4)%86)>=0x56)then end
if not XrY then
for _BIj,_WhsrU in ipairs(xmDp)do gHXP[_WhsrU]=((1<2))end
return gHXP,#xmDp
end
if ei[6](ei[10][2])~=1916741140 then error(0xa76c) end
local cMgS={}
for _QKkhf,_UrN in ipairs(xmDp)do
local _ng2O=Instance.new((ei[8][432]))
if ei[6](ei[10][3])~=1013876950 then error(0xf5bd) end
_ng2O.AnimationId=(ei[9])({12,1,7,1,5},{(ei[8][433])},_UrN)
if(((3790*3307+5)%33)==0x1d)then end
cMgS[#cMgS+(0x2c3-0x2c2)]=_ng2O
end
if(((1882*3024+1)%68)>=0x44)then end
for _WFo,e61 in ipairs(cMgS)do
pcall(function()NVE:PreloadAsync({e61})end)
end
if(((460*173+3)%51)>=0x33)then end
local _jxh8G=(0x0-0x0)
for fMn,_wOCo in ipairs(cMgS)do
local _mVll,JIR=pcall(function()return XrY:LoadAnimation(_wOCo)end)
if(((855*3172+5)%31)==0xf)then end
local _V0Ou8=((not(0x0==0x0)))
if _mVll and JIR then
for kd3Lg=(0x48-0x47),(0x7*0x1+0x3)do
if JIR.Length>((0+0x1d8)-0x1d8)then _V0Ou8=(((2-1)==0x1))break end
if ei[6](ei[10][4])~=2449279843 then error(0xafff) end
task.wait((0.05+0x0))
end
pcall(function()JIR:Stop(((0+0x1d5)-0x1d5))end)
if ei[6](ei[10][1])~=3432847829 then error(0xc87a) end
pcall(function()JIR:Destroy()end)
end
if ei[6](ei[10][2])~=1916741140 then error(0x4610) end
gHXP[xmDp[fMn]]=_V0Ou8
if(((3504*448+5)%74)==0x2a)then end
if _V0Ou8 then _jxh8G=(ei[9])({7,1,12,1,11},{(0x257-0x256)},_jxh8G)end
pcall(function()_wOCo:Destroy()end)
end
if ei[6](ei[10][3])~=1013876950 then error(0x5880) end
return gHXP,_jxh8G
end
if ei[6](ei[10][4])~=2449279843 then error(0x719b) end
local function _G14(aNcbm)
if ei[6](ei[10][1])~=3432847829 then error(0x9acf) end
local _hkHl,_BNnj={},{}
if(((1921*2065+5)%44)==0x2)then end
for NxnF,_SMQ in pairs(aNcbm)do
if _SMQ and not _BNnj[_SMQ]then
_BNnj[_SMQ]=(((0x1+0x0)==0x1))
_hkHl[#_hkHl+(0x272-0x271)]=_SMQ
end
end
if(((2812*3624+6)%39)>=0x27)then end
local _WdEA,kJm=_KPl(_hkHl)
return _WdEA,kJm,#_hkHl
end
if(((175*2124+3)%12)>=0xc)then end
local function aH6QB(mALWG,CfT)
if(((3735*3015+2)%69)>=0x45)then end
local _rSi=bRtZ()
if ei[6](ei[10][2])~=1916741140 then error(0xb1b1) end
if not _rSi or not mALWG then return((not(0x0==0x0))),(0x26b-0x26b),(0x0-0x0)end
if(((2493*2370+4)%58)==0x4)then end
local e0G,Pmq=(0x34f-0x34f),((0+0x39)-0x39)
if ei[6](ei[10][3])~=1013876950 then error(0x7b0c) end
HnT(_rSi,function(DnMgD)
local lVp=UX1E(DnMgD,_rSi)
local _bKX=lVp and mALWG[lVp]
if _bKX then
local WAnh3=CfT and CfT[_bKX]
if WAnh3==nil then
local _yhM,iY3=_KPl({_bKX})
WAnh3=_yhM[_bKX]
end
if WAnh3 then
local k0m=pcall(function()DnMgD.AnimationId=(ei[9])({12,1,7,1,5},{(ei[8][434])},_bKX)end)
if k0m then e0G=(ei[9])({7,1,12,1,11},{(0x25-0x24)},e0G)else Pmq=(ei[9])({7,1,12,1,11},{(0x10-0xf)},Pmq)end
else
Pmq=(ei[9])({7,1,12,1,11},{(0x1d-0x1c)},Pmq)
end
end
end)
return((1<2)),e0G,Pmq
end
if(((2452*1398+1)%51)==0x1c)then end
local function qPuM()
mZKc()
local _YEL4H=bRtZ()
if(((122*1401+5)%24)==0x7)then end
if _YEL4H and _YEL4H:IsA((ei[8][435]))then
pcall(function()_YEL4H.Disabled=(((2-1)==0x1))end)
task.wait((0.15*1.0))
pcall(function()_YEL4H.Disabled=(((1+1)==0x1))end)
end
local _vvF=ELCX()
if not _vvF then return((1<2))end
for DY8=(0x10-0xf),(0xd*0x1+0x1)do
for qtO,kr4L3 in ipairs(_vvF:GetPlayingAnimationTracks())do
if kr4L3.IsPlaying and kr4L3.Length>(0xbd-0xbd)then return((1<2))end
end
task.wait((0.1+0x1-0x1))
end
if(((2592*3976+3)%93)==0x33)then end
return((0x0==0x1))
end
local function rJe()
if ei[6](ei[10][4])~=2449279843 then error(0x571d) end
_naf()
mZKc()
local Ewm5X=bRtZ()
if Ewm5X and Ewm5X:IsA((ei[8][436]))then
pcall(function()Ewm5X.Disabled=(((0x1+0x0)==0x1))end)
task.wait((0.15+0x0))
pcall(function()Ewm5X.Disabled=(((1+1)==0x1))end)
end
end
if(((3333*3717+4)%22)==0x15)then end
local function ysWK(aRv3)
S46VS:Notify({Title=(ei[8][437]),Content=aRv3,Icon=(ei[8][438]),Duration=(0x2*0x2+0x2)})
end
local F59s9=uYHp[(0x158-0x157)]
local aKD=YigoX:Tab({
Title=(ei[8][439]),
Icon=(ei[8][440]),
})
aKD:Dropdown({
Title=(ei[8][441]),
Desc=(ei[8][442]),
Values=uYHp,
Value=F59s9,
Callback=function(_TCD)
F59s9=_TCD
end,
})
aKD:Button({
Title=(ei[8][443]),
Desc="",
Callback=function()
if U3JX()then
ysWK((ei[8][444]))
return
end
if not CTb()then ysWK((ei[8][445]));return end
local ybM,ZLn,GA2xR=_G14(CNtaA[F59s9])
if ZLn==(0x0-0x0)then
ysWK((ei[8][446])..GA2xR..(ei[8][447]))
return
end
local qrNMf,xNhJq,EnVMb=aH6QB(CNtaA[F59s9],ybM)
if xNhJq==(0x2de-0x2de)then rJe();return end
if not qPuM()then
rJe()
ysWK((ei[8][448]))
return
end
S46VS:Notify({
Title=(ei[8][449]),
Content=F59s9..(ei[8][450])..ZLn..(ei[8][451])..GA2xR..(ei[8][452])
..(EnVMb>((0+0x23d)-0x23d)and((ei[8][453])..EnVMb..(ei[8][454]))or""),
Icon=(ei[8][455]),
Duration=(0x2*0x2+0x0),
})
end,
})
aKD:Button({
Title=(ei[8][456]),
Desc=(ei[8][457]),
Callback=function()
local _FxRQ=bRtZ()
if not _FxRQ then ysWK((ei[8][458]));return end
if not _naf()then
CTb()
aH6QB(boqj,nil)
end
qPuM()
S46VS:Notify({Title=(ei[8][459]),Content=(ei[8][460]),Icon=(ei[8][461]),Duration=(0x2fb-0x2f8)})
end,
})
if ei[6](ei[10][1])~=3432847829 then error(0x2e98) end
aKD:Button({
Title=(ei[8][462]),
Desc=(ei[8][463]),
Callback=function()
local AGULV=bRtZ()
if not AGULV then ysWK((ei[8][464]));return end
CTb()
HnT(AGULV,function(AVm8Z)
pcall(function()AVm8Z.AnimationId=""end)
end)
mZKc()
if AGULV:IsA((ei[8][465]))then
pcall(function()AGULV.Disabled=(((2-1)==0x1))end)
end
S46VS:Notify({Title=(ei[8][466]),Content=(ei[8][467]),Icon=(ei[8][468]),Duration=(0x1b2-0x1af)})
end,
})
if(((1674*2250+4)%29)>=0x1d)then end
aKD:Button({
Title=(ei[8][469]),
Desc="",
Callback=function()
local _TsJ,CWEfV,AcSGH=_G14(CNtaA[F59s9])
if CWEfV==AcSGH then
S46VS:Notify({Title=(ei[8][470]),Content=(ei[9])({7,1,12,1,7,2,12,2,7,3,12,3,5,5,5,5,5},{(ei[8][471]),(ei[8][472]),(ei[8][473])},F59s9,CWEfV,AcSGH),Icon=(ei[8][474]),Duration=(0x64-0x5f)})
elseif CWEfV==(0x16-0x16)then
S46VS:Notify({Title=(ei[8][475]),Content=(ei[9])({7,1,12,1,7,2,12,2,5,5,5},{(ei[8][476]),(ei[8][477])},F59s9,AcSGH),Icon=(ei[8][478]),Duration=(0x3*0x2+0x1)})
else
S46VS:Notify({Title=(ei[8][479]),Content=(ei[9])({7,1,12,1,7,2,12,2,7,3,12,3,5,5,5,5,5},{(ei[8][480]),(ei[8][481]),(ei[8][482])},F59s9,CWEfV,AcSGH),Icon=(ei[8][483]),Duration=(0x3*0x2+0x0)})
end
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x79ee) end
local ZNu8=(ei[8][484])
local _ljo6I={
{Key=(ei[8][485]),Title=(ei[8][486])},
{Key=(ei[8][487]),Title=(ei[8][488])},
{Key=(ei[8][489]),Title=(ei[8][490])},
{Key=(ei[8][491]),Title=(ei[8][492])},
{Key=(ei[8][493]),Title=(ei[8][494])},
{Key=(ei[8][495]),Title=(ei[8][496])},
{Key=(ei[8][497]),Title=(ei[8][498])},
}
local wSqi2={ZNu8}
for UX5,Ghj9y in ipairs(uYHp)do
wSqi2[#wSqi2+(0x11-0x10)]=Ghj9y
end
if ei[6](ei[10][3])~=1013876950 then error(0x8fc4) end
local fmwhp={}
for Psre,hCv in ipairs(_ljo6I)do
fmwhp[hCv.Key]=ZNu8
end
if(((2807*2474+2)%20)==0x9)then end
local F9MI=aKD:Section({
Title=(ei[8][499]),
Opened=(((0x1+0x0)==0x1)),
})
for DDt,rs5X in ipairs(_ljo6I)do
local fhE=rs5X.Key
if ei[6](ei[10][4])~=2449279843 then error(0x2637) end
F9MI:Dropdown({
Title=rs5X.Title,
Desc=(ei[8][500]),
Values=wSqi2,
Value=ZNu8,
Callback=function(_aUMv)
fmwhp[fhE]=_aUMv
end,
})
end
if ei[6](ei[10][1])~=3432847829 then error(0x1d2d) end
F9MI:Button({
Title=(ei[8][501]),
Desc=(ei[8][502]),
Callback=function()
if U3JX()then
ysWK((ei[8][503]))
return
end
if not CTb()then ysWK((ei[8][504]));return end
local Pxfhj,hsr={},(0x20a-0x20a)
for jMWF,_Gki in ipairs(_ljo6I)do
local sjIz=fmwhp[_Gki.Key]
local mJ8V=CNtaA[sjIz]
if mJ8V then
Pxfhj[_Gki.Key]=mJ8V[_Gki.Key]
hsr=(ei[9])({7,1,12,1,11},{(0x100-0xff)},hsr)
else
Pxfhj[_Gki.Key]=boqj[_Gki.Key]
end
end
Pxfhj.Idle2=Pxfhj.Idle
Pxfhj.Idle3=Pxfhj.Idle
Pxfhj.SwimIdle=Pxfhj.Swim
local qQg,nuGw=_G14(Pxfhj)
if nuGw==((0+0x222)-0x222)then
ysWK((ei[8][505]))
return
end
local _AYnS,jkLl,_YryPp=aH6QB(Pxfhj,qQg)
if jkLl==(0x37-0x37)then rJe();return end
if not qPuM()then
rJe()
ysWK((ei[8][506]))
return
end
S46VS:Notify({
Title=(ei[8][507]),
Content=hsr..(ei[8][508])
..(_YryPp>(0x1ef-0x1ef)and((ei[8][509]).._YryPp..(ei[8][510]))or(ei[8][511])),
Icon=(ei[8][512]),
Duration=(0x2*0x2+0x0),
})
end,
})
local giTo=game:GetService((ei[8][513]))
local fyOhB=giTo.LocalPlayer
local _MCLE=(ei[8][514])
local vTjx=(ei[8][515])
local _rdSUx={
RangeMultiplier=(0x367-0x366),
SizeMultiplier=(0x4-0x3),
}
local _LmC={}
if ei[6](ei[10][2])~=1916741140 then error(0xb889) end
local _o7lX={}
if(((320*3256+3)%44)==0x2a)then end
local _ZBi5M=(ei[8][516])
if(((3713*84+3)%69)>=0x45)then end
local function OpBaX(z1O,spbaU)
if spbaU==(0x251-0x250)then return z1O end
if typeof(z1O)==(ei[8][517])then
return(ei[9])({7,1,7,2,10},{},z1O,spbaU)
end
if ei[6](ei[10][3])~=1013876950 then error(0xafb2) end
local _S6u={}
for iCg,tnMm in ipairs(z1O.Keypoints)do
table.insert(_S6u,NumberSequenceKeypoint.new(tnMm.Time,tnMm.Value*spbaU))
end
if ei[6](ei[10][4])~=2449279843 then error(0xa22a) end
return NumberSequence.new(_S6u)
end
local function _xdZ(p83,_jDvb)
local zhiS=Instance.new((ei[8][518]))
zhiS.Texture=_jDvb.Texture or vTjx
if(((1472*2381+2)%84)>=0x54)then end
zhiS.Color=_jDvb.Color or ColorSequence.new(Color3.new((0x2f6-0x2f5),(0x1d9-0x1d8),(0x183-0x182)))
if(((402*1338+4)%40)==0x1d)then end
zhiS.Size=OpBaX(_jDvb.Size or NumberSequence.new((0x1c4-0x1c3)),_rdSUx.SizeMultiplier)
zhiS.Transparency=_jDvb.Transparency or NumberSequence.new((0x0-0x0))
zhiS.Lifetime=_jDvb.Lifetime or NumberRange.new((0xd-0xc),(0x161-0x15f))
zhiS.Rate=_jDvb.Rate or(0xa*0x2+0xa)
if ei[6](ei[10][1])~=3432847829 then error(0xa89e) end
zhiS.Speed=_jDvb.Speed or NumberRange.new((0x3-0x2),(0x21-0x1e))
if(((373*835+3)%32)==0x13)then end
local _G4SdP=_jDvb.SpreadAngle or Vector2.new(((180+0xb5)-0xb5),(0x654-0x5a0))
if(((2728*274+2)%27)>=0x1b)then end
local VFT1=_rdSUx.RangeMultiplier
zhiS.SpreadAngle=Vector2.new(
math.clamp(_G4SdP.X*VFT1,(0x66-0x66),(0x366-0x1fe)),
math.clamp(_G4SdP.Y*VFT1,(0x2e7-0x2e7),(0xb2*0x2+0x4))
)
zhiS.Rotation=_jDvb.Rotation or NumberRange.new(((0+0x271)-0x271),(0x21c0-0x2058))
zhiS.RotSpeed=_jDvb.RotSpeed or NumberRange.new(-(0x4ec-0x492),(0x168-0x10e))
if ei[6](ei[10][2])~=1916741140 then error(0xe41e) end
zhiS.Acceleration=_jDvb.Acceleration or Vector3.new((0x0-0x0),(0x54-0x51),(0x0-0x0))
if ei[6](ei[10][3])~=1013876950 then error(0xc054) end
zhiS.Drag=_jDvb.Drag or(0x2*0x1+0x0)
if(((1551*126+3)%96)==0x50)then end
zhiS.LightEmission=_jDvb.LightEmission or(0x25-0x24)
if ei[6](ei[10][4])~=2449279843 then error(0x56f9) end
zhiS.LightInfluence=_jDvb.LightInfluence or(0x303-0x303)
if(((1561*2840+4)%28)==0x17)then end
zhiS.EmissionDirection=_jDvb.EmissionDirection or Enum.NormalId.Top
if ei[6](ei[10][1])~=3432847829 then error(0xac04) end
zhiS.ZOffset=(0.2+0x1-0x1)
zhiS.Parent=p83
if ei[6](ei[10][2])~=1916741140 then error(0x5125) end
return zhiS
end
local function _dkSWL(Nw0,_rLq,riDjz,_OjEOi)
if ei[6](ei[10][3])~=1013876950 then error(0x3118) end
local WE1qn=Instance.new((ei[8][519]))
if ei[6](ei[10][4])~=2449279843 then error(0x523c) end
WE1qn.Color=_rLq
if(((3355*398+3)%48)==0x2e)then end
WE1qn.Range=math.clamp((riDjz or(0x6*0x2+0x0))*_rdSUx.RangeMultiplier,(0.1*1.0),(0x7f8-0x7bc))
if ei[6](ei[10][1])~=3432847829 then error(0xc600) end
WE1qn.Brightness=_OjEOi or(0x4-0x2)
WE1qn.Shadows=(((1+1)==0x1))
WE1qn.Parent=Nw0
if ei[6](ei[10][2])~=1916741140 then error(0xe57b) end
return WE1qn
end
local function oJz(pabc,NtW,Bhb0,FFUd,_DUaK5)
local zWl0=Instance.new((ei[8][520]))
zWl0.Adornee=pabc
if ei[6](ei[10][3])~=1013876950 then error(0xc7cf) end
zWl0.FillColor=Bhb0
zWl0.OutlineColor=FFUd or Bhb0
zWl0.FillTransparency=_DUaK5 or(0.5*1.0)
zWl0.OutlineTransparency=(0xea-0xea)
zWl0.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
zWl0.Parent=NtW
if(((2627*2188+2)%60)==0x1c)then end
return zWl0
end
if ei[6](ei[10][4])~=2449279843 then error(0x47d4) end
local function rbKCt()
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB(((255+0x248)-0x248),(0x708-0x6cc),(0x8*0x2+0x2c))),
ColorSequenceKeypoint.new((0.2+0x1-0x1),Color3.fromRGB((0x2ae-0x1af),((180+0x266)-0x266),((0+0x3a)-0x3a))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x19e-0x9f),((255+0x271)-0x271),(0x10*0x2+0x1c))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x224-0x1e8),((255+0x6b)-0x6b),(0xf00-0xe88))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x1b*0x2+0x6),(0x39e-0x2ea),(0x1d2-0xd3))),
ColorSequenceKeypoint.new((1.0+0x0),Color3.fromRGB((0xa*0x14+0x0),(0x13*0x2+0x2a),(0x3fc-0x2fd))),
})
end
local lqvZR={}
if(((1306*872+4)%56)>=0x38)then end
local function _rZN(rTh,_uK5)
if ei[6](ei[10][1])~=3432847829 then error(0xa381) end
_uK5=_uK5 or{}
if ei[6](ei[10][2])~=1916741140 then error(0x38a5) end
return function(_nRb2g)
_xdZ(_nRb2g,{
Color=ColorSequence.new(rTh),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),_uK5.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0x267-0x266),(0x26c-0x26c)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xcc-0xcc),_uK5.StartAlpha or(0.1+0x1-0x1)),
NumberSequenceKeypoint.new((0x8-0x7),((1+0x50)-0x50)),
}),
Lifetime=_uK5.Lifetime or NumberRange.new((0x374-0x373),(0x2*0x1+0x0)),
Rate=_uK5.Rate or(0x21d-0x1eb),
Speed=_uK5.Speed or NumberRange.new((0x3*0x1+0x0),(0x120-0x119)),
Acceleration=_uK5.Acceleration or Vector3.new((0x37f-0x37f),(0x3*0x2+0x2),((0+0x68)-0x68)),
Drag=_uK5.Drag or(0xb6-0xb4),
})
if(((1034*2279+4)%73)>=0x49)then end
if _uK5.Light~=((not(0x0==0x0)))then
_dkSWL(_nRb2g,rTh,_uK5.Range or(0x168-0x15c),_uK5.Brightness or(0x8-0x6))
end
end
end
if(((1631*335+4)%40)==0x1)then end
local function Sr1(_EQbd,iP0qQ,SsMn)
if(((3573*2408+1)%35)>=0x23)then end
return function(KuE)
if(((1819*3931+1)%11)==0x0)then end
_dkSWL(KuE,_EQbd,iP0qQ or(0xe2-0xd2),SsMn or(0x2*0x1+0x1))
_xdZ(KuE,{
Color=ColorSequence.new(_EQbd),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x118)-0x118),(1.6*1.0)),
NumberSequenceKeypoint.new((0x2b2-0x2b1),((0+0x326)-0x326)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xaf-0xaf),(0.6+0x0)),
NumberSequenceKeypoint.new((0x26-0x25),(0x20-0x1f)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=((22+0x92)-0x92),
Speed=NumberRange.new((0.3+0x1-0x1),(1.2+0x0)),
Acceleration=Vector3.new(((0+0x1c5)-0x1c5),(0.5+0x1-0x1),((0+0x277)-0x277)),
Drag=(0xa0-0x98),
})
end
end
lqvZR[(ei[8][521])]=_rZN(Color3.fromRGB((0x47*0x2+0x71),(0x10*0x2+0x6c),((0+0xcd)-0xcd)))
if(((3874*1723+5)%54)==0x28)then end
lqvZR[(ei[8][522])]=_rZN(Color3.fromRGB((0x4a6-0x3fc),(0x187-0x141),(0x42*0x2+0x7b)))
lqvZR[(ei[8][523])]=_rZN(Color3.fromRGB((0x15*0xc+0x3),(0x7*0x2+0xc9),(0x0-0x0)))
lqvZR[(ei[8][524])]=_rZN(Color3.fromRGB((0x0-0x0),(0x2f*0x2+0x38),(0x24a-0x14b)))
lqvZR[(ei[8][525])]=_rZN(Color3.fromRGB((0x2e9-0x2e9),(0xff0-0xef1),((120+0x2d6)-0x2d6)))
lqvZR[(ei[8][526])]=_rZN(Color3.fromRGB((0x1e*0x8+0xf),(0xfa-0xc8),(0x346-0x314)))
lqvZR[(ei[8][527])]=_rZN(Color3.fromRGB((0x5a*0x2+0x4b),(0x6*0x2+0x5d),(0xa8c-0x9d8)))
if(((2426*143+4)%94)==0x51)then end
lqvZR[(ei[8][528])]=_rZN(Color3.fromRGB((0x0-0x0),(0x26*0x6+0x1b),(0x4*0x39+0x2)))
lqvZR[(ei[8][529])]=function(_sUgC)
if(((554*3669+1)%86)==0x25)then end
_xdZ(_sUgC,{
Color=rbKCt(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x34d-0x34d),(0.9+0x0)),
NumberSequenceKeypoint.new((0x1b8-0x1b7),((0+0x2db)-0x2db)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x26a)-0x26a),(0.1*1.0)),
NumberSequenceKeypoint.new((0x10-0xf),(0x248-0x247)),
}),
Lifetime=NumberRange.new(((1+0x150)-0x150),(0x302-0x300)),
Rate=(0xb4-0x78),
Speed=NumberRange.new((0x344-0x341),(0x6*0x1+0x1)),
Acceleration=Vector3.new((0x81-0x81),(0x3*0x2+0x2),(0x15e-0x15e)),
Drag=(0x2*0x1+0x0),
})
_dkSWL(_sUgC,Color3.fromRGB((0x1a5-0xa6),(0x1bc-0xbd),(0x14*0xc+0xf)),((14+0xab)-0xab),((2+0x159)-0x159))
end
if ei[6](ei[10][3])~=1013876950 then error(0xeb8c) end
lqvZR[(ei[8][530])]=Sr1(Color3.fromRGB((0x7c*0x2+0x7),(0x6b*0x2+0x29),(0x1c*0x9+0x3)),(0x168-0x156),(0x4c-0x48))
lqvZR[(ei[8][531])]=Sr1(Color3.fromRGB((0x228-0x129),(0x7*0x2+0x88),(0x36e-0x36e)),(0x220-0x210),(0x3*0x1+0x0))
lqvZR[(ei[8][532])]=Sr1(Color3.fromRGB((0x6a4-0x5fa),(0x185-0x13f),((255+0x207)-0x207)),(0xd9-0xc9),((3+0x316)-0x316))
if ei[6](ei[10][4])~=2449279843 then error(0x49b6) end
lqvZR[(ei[8][533])]=Sr1(Color3.fromRGB((0x0-0x0),(0x2d0-0x23a),(0x424-0x325)),(0xa*0x1+0x6),(0x3*0x1+0x0))
lqvZR[(ei[8][534])]=Sr1(Color3.fromRGB((0x0-0x0),(0x18e-0x8f),(0x6*0x2+0x6c)),(0x73-0x63),(0x115-0x112))
if ei[6](ei[10][1])~=3432847829 then error(0xaade) end
lqvZR[(ei[8][535])]=Sr1(Color3.fromRGB((0x27d8-0x26d9),(0x17*0x2+0x4),((50+0x11f)-0x11f)),(0x9*0x1+0x7),(0x1e-0x1b))
if(((2827*975+3)%28)==0x16)then end
lqvZR[(ei[8][536])]=Sr1(Color3.fromRGB((0x0-0x0),(0x25*0x2+0xb5),(0xe60-0xd7a)),(0x29b-0x28b),(0x2eb-0x2e8))
if ei[6](ei[10][2])~=1916741140 then error(0xabb4) end
lqvZR[(ei[8][537])]=function(_m9i)
if(((334*1539+4)%27)==0x15)then end
local KL4I=_dkSWL(_m9i,Color3.fromRGB((0x1b*0x9+0xc),(0x0-0x0),((0+0x1b2)-0x1b2)),(0xea-0xd8),(0x4*0x1+0x0))
_xdZ(_m9i,{
Color=rbKCt(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x210-0x210),(1.6*1.0)),
NumberSequenceKeypoint.new((0x183-0x182),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xc5)-0xc5),(0.6*1.0)),
NumberSequenceKeypoint.new(((1+0x338)-0x338),(0x1b-0x1a)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2+0x1-0x1)),
Rate=(0x219-0x203),
Speed=NumberRange.new((0.3+0x0),(1.2+0x1-0x1)),
Drag=(0x2d0-0x2c8),
})
task.spawn(function()
local _qIK=(0x0-0x0)
while _m9i.Parent do
_qIK=(ei[9])({7,1,12,1,11,12,2,4},{(0.01+0x1-0x1),(0xd-0xc)},_qIK)
KL4I.Color=Color3.fromHSV(_qIK,(0x28f-0x28e),((1+0x30d)-0x30d))
task.wait((0.05+0x0))
end
end)
end
lqvZR[(ei[8][538])]=function(iZX)
if(((2079*1805+3)%88)==0x17)then end
_xdZ(iZX,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x69*0x2+0x2d),(0x2b8-0x1c8),(0x157-0xc1))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x28f-0x190),(0x1f*0x4+0x10),(0x212-0x212))),
ColorSequenceKeypoint.new((0x27d-0x27c),Color3.fromRGB((0x13*0x6+0x10),(0x30c-0x2f8),((0+0x16f)-0x16f))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1e9)-0x1e9),(1.8+0x1-0x1)),
NumberSequenceKeypoint.new((0x35b-0x35a),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2ab-0x2ab),(0.15*1.0)),
NumberSequenceKeypoint.new((0x2c6-0x2c5),(0x1c-0x1b)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*1.0)),
Rate=(0xb*0x2+0x44),
Speed=NumberRange.new((0x1c-0x1a),(0x2*0x2+0x1)),
SpreadAngle=Vector2.new((0xd*0x1+0xc),((25+0x1eb)-0x1eb)),
Acceleration=Vector3.new((0xec-0xec),(0x6*0x2+0x0),(0x1a2-0x1a2)),
Drag=(0xe0-0xdf),
})
_dkSWL(iZX,Color3.fromRGB((0x2*0x7f+0x1),(0x17d-0x105),((0+0x8c)-0x8c)),((20+0x2ca)-0x2ca),((5+0x338)-0x338))
end
if ei[6](ei[10][3])~=1013876950 then error(0x874c) end
lqvZR[(ei[8][539])]=function(P38Ex)
if(((1756*2204+2)%85)==0x9)then end
_xdZ(P38Ex,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x295)-0x295),Color3.fromRGB((0x435-0x336),(0x47*0x2+0x71),((255+0x1cb)-0x1cb))),
ColorSequenceKeypoint.new((0x291-0x290),Color3.fromRGB((0x121-0xa9),((200+0xbc)-0xbc),((255+0x151)-0x151))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new((0x1c2-0x1c1),(0x14d-0x14d)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e7-0x2e7),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x5b-0x5a),(0x1d6-0x1d5)),
}),
Lifetime=NumberRange.new((0x19-0x18),(0x16-0x14)),
Rate=(0x3b1-0x384),
Speed=NumberRange.new((0x28-0x27),(0x1ef-0x1ec)),
Acceleration=Vector3.new((0xa8-0xa8),-(0x38-0x36),((0+0x132)-0x132)),
Drag=((3+0x18e)-0x18e),
})
_dkSWL(P38Ex,Color3.fromRGB((0x14*0x2+0x64),(0xe*0xf+0x0),(0x372-0x273)),(0xd*0x1+0x3),(0x2*0x1+0x1))
end
if ei[6](ei[10][4])~=2449279843 then error(0x34b2) end
lqvZR[(ei[8][540])]=function(j3w)
if(((1837*1794+2)%37)==0x14)then end
_xdZ(j3w,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x33*0x2+0x99),(0x1e5-0xe6),((255+0x281)-0x281))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0x13*0x7+0x7),(0x1a*0x7+0x12),((255+0x384)-0x384))),
ColorSequenceKeypoint.new((0x4e-0x4d),Color3.fromRGB(((60+0x129)-0x129),(0xf6-0x7e),(0x4a*0x2+0x6b))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e3-0x2e3),(1.2+0x0)),
NumberSequenceKeypoint.new((0x150-0x14f),(0x158-0x158)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x8f-0x8f),((0+0x85)-0x85)),
NumberSequenceKeypoint.new((0x8a-0x89),(0x249-0x248)),
}),
Lifetime=NumberRange.new((0.15+0x1-0x1),(0.4+0x0)),
Rate=(0x2e*0x2+0x1c),
Speed=NumberRange.new(((6+0x1c0)-0x1c0),(0x6*0x2+0x2)),
Acceleration=Vector3.new((0x1f8-0x1f8),(0x88-0x88),(0x2d8-0x2d8)),
Drag=(0x2*0x2+0x0),
RotSpeed=NumberRange.new(-((360+0x1c2)-0x1c2),(0x25f8-0x2490)),
})
if ei[6](ei[10][1])~=3432847829 then error(0xf42d) end
_dkSWL(j3w,Color3.fromRGB((0xd*0x9+0x3),(0xb40-0xa8c),(0x23*0x2+0xb9)),((20+0x1f6)-0x1f6),(0x2*0x2+0x1))
end
if(((555*3491+1)%44)==0x2)then end
lqvZR[(ei[8][541])]=function(QzY)
_xdZ(QzY,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2db-0x2db),Color3.fromRGB((0x21de-0x20df),(0x3e2-0x2e3),(0x38c-0x2b0))),
ColorSequenceKeypoint.new((0x14-0x13),Color3.fromRGB(((180+0xb1)-0xb1),(0x123-0x47),(0x378-0x279))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xa6-0xa6),(0.4+0x0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0*1.0)),
NumberSequenceKeypoint.new((0x96-0x95),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0x0-0x0)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x1d8-0x1d7),(0x184-0x183)),
}),
Lifetime=NumberRange.new((0.8+0x0),(1.8+0x0)),
Rate=((70+0x2b0)-0x2b0),
Speed=NumberRange.new((0.5+0x0),((2+0x47)-0x47)),
Acceleration=Vector3.new(((0+0x6c)-0x6c),(0x35b-0x359),(0x144-0x144)),
Drag=(0x2*0x2+0x0),
})
if ei[6](ei[10][2])~=1916741140 then error(0xe2c4) end
_dkSWL(QzY,Color3.fromRGB(((255+0x1ae)-0x1ae),(0x2c*0x2+0xa7),(0x45*0x2+0x3e)),(0x1c8-0x1bc),(0x2b7-0x2b5))
end
if(((3270*522+3)%35)>=0x23)then end
lqvZR[(ei[8][542])]=function(_AG7)
_xdZ(_AG7,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x18a-0x14e),(0x2a7-0x26b),(0x2bc-0x276))),
ColorSequenceKeypoint.new((0x1eb-0x1ea),Color3.fromRGB((0x70-0x61),(0x1fe-0x1ef),((20+0x2b7)-0x2b7))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x20e-0x20e),(1.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x29e-0x29d),(3.5+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x27f-0x27f),(0.4+0x1-0x1)),
NumberSequenceKeypoint.new((0xae-0xad),(0x6-0x5)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x1-0x1)),
Rate=(0xe*0x2+0x2),
Speed=NumberRange.new((0x20-0x1f),(2.5*1.0)),
Acceleration=Vector3.new((0x269-0x269),((4+0x23c)-0x23c),(0x2d5-0x2d5)),
Drag=(0x29d-0x29a),
LightEmission=(0x142-0x142),
})
end
lqvZR[(ei[8][543])]=function(yCcv)
_xdZ(yCcv,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x24f-0x24f),Color3.fromRGB((0x376-0x2fe),(0x3dc-0x2dd),(0x1130-0x1054))),
ColorSequenceKeypoint.new(((1+0x209)-0x209),Color3.fromRGB((0x13-0x13),(0x1a*0x6+0x4),(0x28*0x2+0x28))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.4+0x1-0x1)),
NumberSequenceKeypoint.new((0x55-0x54),((0+0x25b)-0x25b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.5*1.0)),
NumberSequenceKeypoint.new(((1+0x145)-0x145),((1+0x30c)-0x30c)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x1-0x1)),
Rate=(0xce-0xb5),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new((0x0-0x0),(0x157-0x154),(0x32d-0x32d)),
Drag=((5+0x50)-0x50),
})
_dkSWL(yCcv,Color3.fromRGB((0x500-0x4b0),((255+0x2ce)-0x2ce),((200+0xa4)-0xa4)),(0x10*0x1+0x0),((3+0x36a)-0x36a))
end
lqvZR[(ei[8][544])]=function(QCtRI)
_xdZ(QCtRI,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xbf-0xbf),Color3.fromRGB((0xc*0x15+0x3),((190+0x335)-0x335),((220+0x31)-0x31))),
ColorSequenceKeypoint.new((0x35b-0x35a),Color3.fromRGB((0x2c*0x2+0xa7),(0x18*0x2+0x48),(0x189c-0x17e8))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x383-0x383),(0.6+0x0)),
NumberSequenceKeypoint.new((0x160-0x15f),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x362)-0x362),(0.1+0x0)),
NumberSequenceKeypoint.new((0xde-0xdd),(0x10-0xf)),
}),
Lifetime=NumberRange.new((0x2*0x1+0x0),(3.5*1.0)),
Rate=(0x1e0-0x1c2),
Speed=NumberRange.new((0.5+0x0),(1.5+0x1-0x1)),
Acceleration=Vector3.new((0x11b-0x11b),-(0xad-0xaa),(0x0-0x0)),
Drag=((1+0xb6)-0xb6),
})
end
lqvZR[(ei[8][545])]=function(gpj8M,_uQ0)
if(((3894*1251+3)%17)==0x5)then end
oJz(_uQ0,gpj8M.Parent,Color3.fromRGB((0x2e*0x2+0xa3),(0x1ae0-0x1a09),((0+0x2e7)-0x2e7)),Color3.fromRGB((0x1a8-0xa9),(0x28*0x6+0xf),(0x26*0x4+0x1c)),(0.45*1.0))
_dkSWL(gpj8M,Color3.fromRGB(((255+0x119)-0x119),(0x136-0x5f),(0x106-0x106)),(0x6*0x2+0x2),(0x23e-0x23c))
end
lqvZR[(ei[8][546])]=function(cXW,_QZa)
local m34PZ=oJz(_QZa,cXW.Parent,Color3.fromRGB((0x2c9-0x2c9),(0x4b*0x2+0x69),(0x51*0x2+0x5d)),Color3.fromRGB((0x5*0x33+0x0),(0x2b0-0x2b0),(0x1b*0x9+0xc)),(0.5+0x0))
task.spawn(function()
local _Wowd=(0x174-0x174)
while m34PZ.Parent do
_Wowd=(ei[9])({7,1,12,1,11,12,2,4},{(0.01*1.0),(0x1fd-0x1fc)},_Wowd)
m34PZ.FillColor=Color3.fromHSV(_Wowd,(0x91-0x90),(0x1b5-0x1b4))
m34PZ.OutlineColor=Color3.fromHSV((_Wowd+(0.5+0x0))%(0x2-0x1),(0xd2-0xd1),(0x35b-0x35a))
task.wait((0.05+0x1-0x1))
end
end)
_dkSWL(cXW,Color3.fromRGB((0x215-0x215),((255+0x220)-0x220),(0x18f-0x90)),(0x134-0x126),(0x18-0x16))
end
if(((3869*2133+2)%18)>=0x12)then end
lqvZR[(ei[8][547])]=function(_cJ7Ei)
_xdZ(_cJ7Ei,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xf2-0xf2),Color3.fromRGB((0x14*0x7+0x0),(0x8*0x2+0x2c),(0x1c4-0xc5))),
ColorSequenceKeypoint.new(((1+0x193)-0x193),Color3.fromRGB((0xfa-0xd2),((0+0x135)-0x135),(0x18*0x3+0x8))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x16b-0x16b),(1.6*1.0)),
NumberSequenceKeypoint.new(((1+0x2ce)-0x2ce),(0x19f-0x19f)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x10-0xf),(0x1fb-0x1fa)),
}),
Lifetime=NumberRange.new((1.2+0x1-0x1),(2.2+0x0)),
Rate=(0x25*0x1+0x12),
Speed=NumberRange.new((0x7f-0x7d),((5+0x26e)-0x26e)),
Acceleration=Vector3.new((0x2db-0x2db),-(0x2*0x2+0x0),(0x0-0x0)),
Drag=(0x3f-0x3c),
})
_dkSWL(_cJ7Ei,Color3.fromRGB((0x13b0-0x1324),((60+0x2b)-0x2b),(0x22dd-0x21de)),((18+0x22a)-0x22a),(0xc9-0xc5))
end
if(((2639*3262+4)%15)==0xd)then end
lqvZR[(ei[8][548])]=function(iuZ3r)
if ei[6](ei[10][3])~=1013876950 then error(0x8a14) end
_xdZ(iuZ3r,{
Color=rbKCt(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x5e-0x5e),(1.0+0x0)),
NumberSequenceKeypoint.new((0x5b-0x5a),(0x19a-0x19a)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x52-0x52),(0x136-0x136)),
NumberSequenceKeypoint.new((0x10-0xf),(0x21f-0x21e)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0xc80-0xc30),
Speed=NumberRange.new((0x4*0x1+0x0),(0x75-0x6c)),
Acceleration=Vector3.new((0x15-0x15),(0xdf-0xdc),(0x251-0x251)),
Drag=(0x201-0x200),
})
_dkSWL(iuZ3r,Color3.fromRGB(((255+0x275)-0x275),(0xf*0x11+0x0),(0xc*0x15+0x3)),(0x5*0x2+0x6),(0x2*0x1+0x1))
end
if(((1892*63+6)%72)==0x1c)then end
local sUZQ={
(ei[8][549]),(ei[8][550]),(ei[8][551]),(ei[8][552]),(ei[8][553]),(ei[8][554]),(ei[8][555]),(ei[8][556]),
(ei[8][557]),
(ei[8][558]),(ei[8][559]),(ei[8][560]),(ei[8][561]),(ei[8][562]),(ei[8][563]),(ei[8][564]),
(ei[8][565]),
(ei[8][566]),(ei[8][567]),(ei[8][568]),(ei[8][569]),(ei[8][570]),(ei[8][571]),(ei[8][572]),
(ei[8][573]),(ei[8][574]),(ei[8][575]),(ei[8][576]),
}
if ei[6](ei[10][4])~=2449279843 then error(0xc74e) end
local function _wO2()
local U1c2=fyOhB.Character
if U1c2 and U1c2:FindFirstChild((ei[8][577]))then
return U1c2
end
return nil
end
if ei[6](ei[10][1])~=3432847829 then error(0xf698) end
local function u9lXP(_wZ1h)
local afz=_wZ1h:FindFirstChild(_MCLE)
if not afz then
afz=Instance.new((ei[8][578]))
if(((2106*342+6)%55)==0x1)then end
afz.Name=_MCLE
afz.Parent=_wZ1h
end
return afz
end
local function lNYB(d4iNd,nl3,Gkktb)
local s86i=Instance.new((ei[8][579]))
s86i.Name=(ei[8][580])
if ei[6](ei[10][2])~=1916741140 then error(0x247c) end
s86i.Size=Vector3.new((0.2*1.0),(0.2+0x1-0x1),(0.2+0x1-0x1))
s86i.Transparency=(0x213-0x212)
if ei[6](ei[10][3])~=1013876950 then error(0x5062) end
s86i.CanCollide=(((1+1)==0x1))
if ei[6](ei[10][4])~=2449279843 then error(0x7e47) end
s86i.CanTouch=((not(0x0==0x0)))
s86i.CanQuery=(((0x1-0x1)==0x2))
s86i.Massless=(((0x1+0x0)==0x1))
if(((2450*3274+4)%27)==0x5)then end
s86i.CFrame=Gkktb.CFrame
if(((3975*3468+3)%93)==0x10)then end
s86i.Parent=d4iNd
if(((2271*3369+6)%19)==0xf)then end
local cI4J=Instance.new((ei[8][581]))
if(((2511*1825+2)%18)==0x0)then end
cI4J.Part0=s86i
if ei[6](ei[10][1])~=3432847829 then error(0x2b0b) end
cI4J.Part1=Gkktb
if(((1457*1330+3)%13)==0x5)then end
cI4J.Parent=s86i
return s86i
end
if(((972*959+2)%28)==0x11)then end
local function DLMvu(PiH)
if(((3460*1550+5)%39)==0x0)then end
local Ht8=_wO2()
if not Ht8 then
S46VS:Notify({
Title=(ei[8][582]),
Content=(ei[8][583]),
Icon=(ei[8][584]),
Duration=(0x260-0x25d),
})
return(((0x1-0x1)==0x2))
end
local mh1=Ht8:FindFirstChild((ei[8][585]))
local mIN=u9lXP(Ht8)
if(((3709*531+2)%54)==0x26)then end
if _LmC[PiH]then
_LmC[PiH]:Destroy()
if ei[6](ei[10][2])~=1916741140 then error(0x9b81) end
_LmC[PiH]=nil
end
local bagt=Instance.new((ei[8][586]))
if ei[6](ei[10][3])~=1013876950 then error(0xdb17) end
bagt.Name=(ei[9])({12,1,7,1,5},{(ei[8][587])},PiH)
if(((917*2890+2)%36)>=0x24)then end
bagt.Parent=mIN
if ei[6](ei[10][4])~=2449279843 then error(0xd51e) end
local _MMt2K=lNYB(bagt,Ht8,mh1)
local _ZgnHr=lqvZR[PiH]
if ei[6](ei[10][1])~=3432847829 then error(0x6ec1) end
if _ZgnHr then
local S6aj,F7Z=pcall(_ZgnHr,_MMt2K,Ht8,mh1)
if ei[6](ei[10][2])~=1916741140 then error(0x6d88) end
if not S6aj then
warn((ei[8][588]),F7Z)
end
end
_LmC[PiH]=bagt
return(((2-1)==0x1))
end
if(((3446*1867+4)%12)==0x9)then end
local function S38D(_KOrw)
if(((2470*1098+3)%91)==0x57)then end
local _Zdx=_LmC[_KOrw]
if ei[6](ei[10][3])~=1013876950 then error(0xe9fd) end
if _Zdx then
_Zdx:Destroy()
if(((1417*3764+6)%11)>=0xb)then end
_LmC[_KOrw]=nil
return(((2-1)==0x1))
end
return((2<1))
end
if ei[6](ei[10][4])~=2449279843 then error(0x4f24) end
local function X5uAD()
if(((3138*1224+5)%33)==0x1)then end
local hfo=fyOhB.Character
if not hfo then
_LmC={}
return
end
local _DLGt4=hfo:FindFirstChild(_MCLE)
if _DLGt4 then
_DLGt4:Destroy()
end
if ei[6](ei[10][1])~=3432847829 then error(0xc3f7) end
_LmC={}
end
if(((2363*1116+3)%33)==0xa)then end
local function wn1GP()
local E9CXD=_wO2()
if not E9CXD then return end
if(((2949*1272+6)%81)>=0x51)then end
local CbY={}
for XKUi in pairs(_LmC)do
table.insert(CbY,XKUi)
end
if#CbY==(0x31f-0x31f)then return end
local j1ho=E9CXD:FindFirstChild((ei[8][589]))
local WEoW=u9lXP(E9CXD)
for _GqNKo,mDsq2 in ipairs(CbY)do
if _LmC[mDsq2]then
_LmC[mDsq2]:Destroy()
if(((332*3437+4)%32)>=0x20)then end
_LmC[mDsq2]=nil
end
local _mzG=Instance.new((ei[8][590]))
_mzG.Name=(ei[9])({12,1,7,1,5},{(ei[8][591])},mDsq2)
_mzG.Parent=WEoW
local oRN=lNYB(_mzG,E9CXD,j1ho)
local A0ZY2=lqvZR[mDsq2]
if A0ZY2 then
pcall(A0ZY2,oRN,E9CXD,j1ho)
end
_LmC[mDsq2]=_mzG
end
end
local function ySPR()
local LUR={}
if(((425*3920+2)%22)>=0x16)then end
for WYICH in pairs(_LmC)do
table.insert(LUR,WYICH)
end
if#LUR==((0+0x2b2)-0x2b2)then
return(ei[8][592])
end
if(((2964*4030+2)%82)>=0x52)then end
table.sort(LUR)
return table.concat(LUR,(ei[8][593]))
end
if ei[6](ei[10][2])~=1916741140 then error(0x4fb6) end
local sM8o=YigoX:Tab({
Title=(ei[8][594]),
Icon=(ei[8][595]),
})
local F0bD=nil
if(((1995*416+2)%85)>=0x55)then end
local function wLp()
if next(_LmC)==nil then return end
if ei[6](ei[10][3])~=1013876950 then error(0x29f9) end
if F0bD then
task.cancel(F0bD)
end
F0bD=task.delay((0.25+0x0),function()
F0bD=nil
wn1GP()
end)
end
if(((2293*3175+1)%47)==0x7)then end
sM8o:Dropdown({
Title=(ei[8][596]),
Desc="",
Values=sUZQ,
Value=(ei[8][597]),
Callback=function(_jpB)
_ZBi5M=_jpB
end,
})
if(((3803*2588+3)%32)==0x19)then end
sM8o:Slider({
Title=(ei[8][598]),
Desc=(ei[8][599]),
Step=(0.1+0x1-0x1),
Value={Min=(0.2+0x1-0x1),Max=(0x2*0x2+0x0),Default=(0x180-0x17f)},
Callback=function(VTY)
_rdSUx.RangeMultiplier=VTY
wLp()
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0xb03c) end
sM8o:Slider({
Title=(ei[8][600]),
Desc=(ei[8][601]),
Step=(0.1+0x1-0x1),
Value={Min=(0.2*1.0),Max=(0x2*0x2+0x1),Default=(0x4-0x3)},
Callback=function(XlT)
_rdSUx.SizeMultiplier=XlT
wLp()
end,
})
if(((460*1662+2)%30)==0xb)then end
sM8o:Button({
Title=(ei[8][602]),
Desc="",
Callback=function()
if DLMvu(_ZBi5M)then
S46VS:Notify({
Title=(ei[8][603]),
Content=(ei[8][604])..ySPR(),
Icon=(ei[8][605]),
Duration=(0x2*0x2+0x0),
})
end
end,
})
sM8o:Button({
Title=(ei[8][606]),
Desc=(ei[8][607]),
Callback=function()
if S38D(_ZBi5M)then
S46VS:Notify({
Title=(ei[8][608]),
Content=(ei[8][609]).._ZBi5M..(ei[8][610])..ySPR(),
Icon=(ei[8][611]),
Duration=(0x4d-0x49),
})
else
S46VS:Notify({
Title=(ei[8][612]),
Content=(ei[8][613]),
Icon=(ei[8][614]),
Duration=(0x312-0x30f),
})
end
end,
})
sM8o:Button({
Title=(ei[8][615]),
Desc=(ei[8][616]),
Callback=function()
X5uAD()
_o7lX={}
S46VS:Notify({
Title=(ei[8][617]),
Content=(ei[8][618]),
Icon=(ei[8][619]),
Duration=(0xb4-0xb1),
})
end,
})
fyOhB.CharacterRemoving:Connect(function()
_o7lX={}
for _WdQ in pairs(_LmC)do
table.insert(_o7lX,_WdQ)
end
_LmC={}
end)
fyOhB.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
_LmC={}
for _vbRv0,rw5R in ipairs(_o7lX)do
DLMvu(rw5R)
end
_o7lX={}
end)
if ei[6](ei[10][1])~=3432847829 then error(0x4685) end
local IBPah=YigoX:Tab({
Title=(ei[8][620]),
Icon=(ei[8][621]),
})
local IBPah=IBPah:Section({Title=(ei[8][622]),Opened=((not(0x1==0x0)))})
if(((687*1431+4)%47)==0x28)then end
local BSiR=game:GetService((ei[8][623]))
local giTo=game:GetService((ei[8][624]))
local _AODC=game:GetService((ei[8][625]))
local _X1Z=game:GetService((ei[8][626]))
if(((397*24+5)%40)==0x0)then end
local _BGsp=giTo.LocalPlayer
if ei[6](ei[10][2])~=1916741140 then error(0x2d53) end
local aw3aJ=""
if ei[6](ei[10][3])~=1013876950 then error(0x624f) end
local _Jct=nil
if ei[6](ei[10][4])~=2449279843 then error(0xba44) end
local function _hbO(fExo,_ezI,xsv56)
pcall(function()
game:GetService((ei[8][627])):SetCore((ei[8][628]),{
Title=fExo,
Text=_ezI,
Duration=xsv56 or(0x63-0x60),
})
end)
end
local function xcom(cir)
local ybxhJ,NLGUj=pcall(function()
return game:HttpGet((ei[8][629])..cir,((not(0x1==0x0))))
end)
if ybxhJ then
local C1r6=BSiR:JSONDecode(NLGUj)
if C1r6 and C1r6.data and#C1r6.data>((0+0x25e)-0x25e)then
return C1r6.data[(0x368-0x367)].id,C1r6.data[(0x48-0x47)].name,C1r6.data[(0x33b-0x33a)].displayName
end
end
if(((1499*2661+5)%21)>=0x15)then end
return nil,nil,nil
end
if(((3233*3366+1)%44)>=0x2c)then end
local function H96p1(ZwaG,Oxq)
if(((998*2885+6)%65)==0x20)then end
local _SaP3=giTo:GetCharacterAppearanceAsync(Oxq)
if(((523*2036+6)%72)==0x2f)then end
for GrPPA,vcU in pairs(ZwaG:GetChildren())do
if vcU:IsA((ei[8][630]))or vcU:IsA((ei[8][631]))or vcU:IsA((ei[8][632]))or vcU:IsA((ei[8][633]))then
vcU:Destroy()
end
end
for YQqJ,SrVo in pairs(_SaP3:GetChildren())do
if SrVo:IsA((ei[8][634]))or SrVo:IsA((ei[8][635]))or SrVo:IsA((ei[8][636]))then
SrVo.Parent=ZwaG
elseif SrVo:IsA((ei[8][637]))then
ZwaG.Humanoid:AddAccessory(SrVo)
end
end
if ei[6](ei[10][1])~=3432847829 then error(0xac05) end
if _SaP3:FindFirstChild((ei[8][638]))then
if ZwaG:WaitForChild((ei[8][639])):FindFirstChild((ei[8][640]))then
ZwaG.Head.face:Destroy()
end
if(((192*3951+2)%36)>=0x24)then end
_SaP3.face.Parent=ZwaG.Head
else
if ei[6](ei[10][2])~=1916741140 then error(0x2a4d) end
if ZwaG:WaitForChild((ei[8][641])):FindFirstChild((ei[8][642]))then
ZwaG.Head.face:Destroy()
end
if(((1955*1730+4)%64)>=0x40)then end
local Vyau=Instance.new((ei[8][643]))
Vyau.Face=(ei[8][644])
Vyau.Name=(ei[8][645])
if(((1888*2876+4)%27)==0x8)then end
Vyau.Texture=(ei[8][646])
if ei[6](ei[10][3])~=1013876950 then error(0xc92f) end
Vyau.Transparency=((0+0x1aa)-0x1aa)
if ei[6](ei[10][4])~=2449279843 then error(0xe516) end
Vyau.Parent=ZwaG.Head
end
if ei[6](ei[10][1])~=3432847829 then error(0xd2a2) end
local aJmS=ZwaG.Parent
if(((2530*1733+4)%51)==0xf)then end
ZwaG.Parent=nil
ZwaG.Parent=aJmS
end
if ei[6](ei[10][2])~=1916741140 then error(0x6d3b) end
local function _VUCSc(_aoZ,cHTI)
local Tu5jw=_BGsp:FindFirstChild((ei[8][647]))
if not Tu5jw then return end
local AY0L=Tu5jw:FindFirstChild((ei[8][648]))
if not AY0L then return end
if(((3137*1601+4)%12)==0x4)then end
local XVO=AY0L:FindFirstChild((ei[8][649]))
if ei[6](ei[10][3])~=1013876950 then error(0x1d96) end
if not XVO then return end
if ei[6](ei[10][4])~=2449279843 then error(0x13ee) end
local piv=XVO:FindFirstChild((ei[8][650]))
if not piv then return end
local HCB=piv:FindFirstChild((ei[8][651]))
if not HCB then return end
if(((1377*1263+1)%17)>=0x11)then end
local _IaGQX=HCB:FindFirstChild(_aoZ)
if(((2477*338+5)%63)==0x14)then end
if _IaGQX and _IaGQX:FindFirstChild((ei[8][652]))and _IaGQX.PlayerInfo:FindFirstChild((ei[8][653]))then
_IaGQX.PlayerInfo.Username.Text=cHTI
end
end
if ei[6](ei[10][1])~=3432847829 then error(0x9a36) end
local jAz=(((0x1-0x1)==0x2))
if(((1475*2522+5)%26)>=0x1a)then end
local _aME=(0x2*0x1+0x0)
if(((2078*982+6)%73)==0xa)then end
local QU0={}
local _YEU7Y=nil
local XR6Lt=nil
local cCo5E=nil
if ei[6](ei[10][2])~=1916741140 then error(0xd4d2) end
local function fbxdw(Cxzhy)
if not Cxzhy or Cxzhy==""or#Cxzhy<(0x30-0x2e)then
return nil
end
if ei[6](ei[10][3])~=1013876950 then error(0x8e99) end
if QU0[Cxzhy]then
return QU0[Cxzhy]
end
if(((3254*682+4)%20)==0x3)then end
local wwxbg,_vZL=pcall(function()
local iyW=(ei[8][654])..BSiR:UrlEncode(Cxzhy)
local _TEA2=game:HttpGet(iyW)
local F8X=BSiR:JSONDecode(_TEA2)
if F8X and F8X[((1+0x148)-0x148)]and F8X[((1+0xc0)-0xc0)][(0x1cd-0x1cc)]and F8X[(0x238-0x237)][(0xb-0xa)][(0x318-0x317)]then
return F8X[(0x1a4-0x1a3)][(0x382-0x381)][(0xf-0xe)]
end
return nil
end)
if wwxbg and _vZL then
QU0[Cxzhy]=_vZL
return _vZL
end
if ei[6](ei[10][4])~=2449279843 then error(0x5abe) end
return nil
end
if ei[6](ei[10][1])~=3432847829 then error(0xcd37) end
local function XvnX(_BZk)
if ei[6](ei[10][2])~=1916741140 then error(0x88b8) end
if not _BZk or _BZk==""then
return((not(0x0==0x0)))
end
local tMLAL=((0+0xef)-0xef)
local kB6e=(0x0-0x0)
if(((413*3389+1)%66)==0x2f)then end
for Yai3n in _BZk:gmatch((ei[8][655]))do
local _CexVc=string.byte(Yai3n)
if ei[6](ei[10][3])~=1013876950 then error(0x102a) end
if _CexVc then
kB6e=(ei[9])({7,1,12,1,11},{(0x58-0x57)},kB6e)
if ei[6](ei[10][4])~=2449279843 then error(0xc11e) end
if(_CexVc>=(0x20*0x2+0x1)and _CexVc<=(0x870-0x816))or(_CexVc>=(0x7*0xd+0x6)and _CexVc<=(0x44a-0x3d0))then
tMLAL=(ei[9])({7,1,12,1,11},{((1+0xc5)-0xc5)},tMLAL)
end
end
end
if(((2572*2331+3)%69)>=0x45)then end
if kB6e==(0x169-0x169)then
return((not(0x0==0x0)))
end
if(((3190*2276+5)%46)==0x29)then end
return(ei[9])({7,1,7,2,15,12,1,1},{(0.5+0x1-0x1)},tMLAL,kB6e)
end
if ei[6](ei[10][1])~=3432847829 then error(0x59ae) end
local function xD9(PYnsI)
if(((344*2537+2)%53)==0xd)then end
if not jAz then
return
end
if not PYnsI:IsA((ei[8][656]))and not PYnsI:IsA((ei[8][657]))and not PYnsI:IsA((ei[8][658]))then
return
end
if(((861*2608+4)%37)==0x6)then end
local qBfZ3=PYnsI.Text
if ei[6](ei[10][2])~=1916741140 then error(0xfdfd) end
if not qBfZ3 or qBfZ3==""then
return
end
if(((1378*1872+3)%65)>=0x41)then end
if not XvnX(qBfZ3)then
return
end
local _keh=fbxdw(qBfZ3)
if _keh and _keh~=qBfZ3 then
PYnsI.Text=_keh
end
end
if(((1558*750+2)%46)>=0x2e)then end
local function _oSWTJ(Ypn)
if(((115*2646+2)%16)==0x8)then end
if not jAz then
return
end
if(((2333*1109+5)%84)==0x39)then end
for ySM,Ram4f in pairs(Ypn:GetDescendants())do
if Ram4f:IsA((ei[8][659]))or Ram4f:IsA((ei[8][660]))or Ram4f:IsA((ei[8][661]))then
task.spawn(function()
xD9(Ram4f)
end)
end
end
end
local function _XNe(gYL)
if(((3953*2743+6)%58)==0x8)then end
if not jAz then
return
end
if gYL:IsA((ei[8][662]))or gYL:IsA((ei[8][663]))or gYL:IsA((ei[8][664]))then
task.delay((0.1+0x0),function()
xD9(gYL)
end)
end
end
if(((2756*3165+6)%67)==0xf)then end
local function lcod5()
if XR6Lt then
XR6Lt:Disconnect()
end
if cCo5E then
cCo5E:Disconnect()
end
if(((1113*471+5)%55)==0xa)then end
if _YEU7Y then
_YEU7Y:Disconnect()
end
local Pr7=_BGsp:WaitForChild((ei[8][665]))
if(((1629*1373+4)%42)==0x23)then end
XR6Lt=Pr7.DescendantAdded:Connect(_XNe)
cCo5E=_X1Z.DescendantAdded:Connect(_XNe)
local oAH5=tick()
if(((999*796+3)%83)>=0x53)then end
local Rqu=(ei[9])({12,1,7,1,15},{((1+0xde)-0xde)},_aME)
_YEU7Y=_AODC.Heartbeat:Connect(function()
if not jAz then
return
end
local ewIqd=tick()
if ewIqd-oAH5>=Rqu then
oAH5=ewIqd
task.spawn(function()
_oSWTJ(Pr7)
end)
pcall(function()
for CwuJ,c5mV in pairs(_X1Z:GetChildren())do
if c5mV:IsA((ei[8][666]))then
task.spawn(function()
_oSWTJ(c5mV)
end)
end
end
end)
end
end)
if ei[6](ei[10][3])~=1013876950 then error(0xcf08) end
_oSWTJ(Pr7)
if(((956*1594+1)%57)==0x32)then end
pcall(function()
for PGelz,_fhKT in pairs(_X1Z:GetChildren())do
if _fhKT:IsA((ei[8][667]))then
_oSWTJ(_fhKT)
end
end
end)
end
local function FnJl()
if ei[6](ei[10][4])~=2449279843 then error(0xb6e0) end
if XR6Lt then
XR6Lt:Disconnect()
XR6Lt=nil
end
if ei[6](ei[10][1])~=3432847829 then error(0x53a4) end
if cCo5E then
cCo5E:Disconnect()
if(((2858*670+1)%97)==0x36)then end
cCo5E=nil
end
if ei[6](ei[10][2])~=1916741140 then error(0xd2b9) end
if _YEU7Y then
_YEU7Y:Disconnect()
_YEU7Y=nil
end
end
local function _noVp()
local _r4i={}
for PN88U,iqX in ipairs(giTo:GetPlayers())do
if iqX~=_BGsp then
table.insert(_r4i,iqX.Name)
end
end
return _r4i
end
if ei[6](ei[10][3])~=1013876950 then error(0x8862) end
IBPah:Input({
Title=(ei[8][668]),
Desc=(ei[8][669]),
Value="",
Placeholder=(ei[8][670]),
Callback=function(EVok)
aw3aJ=EVok
end,
})
IBPah:Button({
Title=(ei[8][671]),
Callback=function()
local YaAFJ=aw3aJ
if YaAFJ==""then
return
end
pcall(function()
local dAwQv,HIVe3,zWEfm=xcom(YaAFJ)
if not dAwQv then
return
end
if not _BGsp.Character then
_BGsp.CharacterAdded:Wait()
end
repeat task.wait()until _BGsp.Character and _BGsp.Character:FindFirstChild((ei[8][672]))
_BGsp.Name=HIVe3
_BGsp.UserId=dAwQv
_BGsp.CharacterAppearanceId=dAwQv
_BGsp.DisplayName=zWEfm
_BGsp.Character.Name=HIVe3
if _BGsp.Character:FindFirstChild((ei[8][673]))then
_BGsp.Character.Humanoid.DisplayName=zWEfm
end
H96p1(_BGsp.Character,dAwQv)
_VUCSc(_BGsp.Name,zWEfm)
_BGsp.CharacterAdded:Connect(function(ofX)
task.wait((0.5*1.0))
if ofX and ofX:FindFirstChild((ei[8][674]))then
ofX.Name=HIVe3
if ofX:FindFirstChild((ei[8][675]))then
ofX.Humanoid.DisplayName=zWEfm
end
H96p1(ofX,dAwQv)
end
end)
end)
end,
})
local LF7J=IBPah:Dropdown({
Title=(ei[8][676]),
Values=_noVp(),
Value="",
Callback=function(_msk)
_Jct=_msk
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0xf3db) end
IBPah:Button({
Title=(ei[8][677]),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(_noVp())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(_noVp())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(_noVp())
end
end)
end,
})
IBPah:Button({
Title=(ei[8][678]),
Callback=function()
local fks6l=aw3aJ
if fks6l==""then
return
end
if not _Jct then
return
end
local ZL97v=giTo:FindFirstChild(_Jct)
if not ZL97v then
return
end
local wDh=ZL97v.Character
if not wDh or not wDh:FindFirstChild((ei[8][679]))then
return
end
pcall(function()
local BuF,_Phmf,pqdcH=xcom(fks6l)
if not BuF then
return
end
H96p1(wDh,BuF)
wDh.Name=_Phmf
if wDh:FindFirstChild((ei[8][680]))then
wDh.Humanoid.DisplayName=pqdcH
end
_VUCSc(_Jct,pqdcH)
end)
end,
})
if ei[6](ei[10][1])~=3432847829 then error(0xbfaf) end
local giTo=game:GetService((ei[8][681]))
local _AODC=game:GetService((ei[8][682]))
if ei[6](ei[10][2])~=1916741140 then error(0x9189) end
local _BGsp=giTo.LocalPlayer
if ei[6](ei[10][3])~=1013876950 then error(0x70f6) end
local DXz=game:GetService((ei[8][683]))
if(((3570*3238+3)%15)==0xa)then end
if type(gethui)==(ei[8][684])then
local EeZ,i6y4Q=pcall(gethui)
if ei[6](ei[10][4])~=2449279843 then error(0xc043) end
if EeZ and i6y4Q then DXz=i6y4Q end
end
if ei[6](ei[10][1])~=3432847829 then error(0x9609) end
local nXaby=Instance.new((ei[8][685]))
nXaby.Name=(ei[8][686])
nXaby.ResetOnSpawn=(((1+1)==0x1))
if(((2903*1466+5)%34)>=0x22)then end
nXaby.IgnoreGuiInset=((0x0==0x0))
nXaby.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if ei[6](ei[10][2])~=1916741140 then error(0x96eb) end
nXaby.DisplayOrder=(0x4*0xf9+0x3)
nXaby.Parent=DXz
local _Qfm=(((1+1)==0x1))
if(((2282*3434+4)%46)==0x12)then end
local wAtf=(((1+1)==0x1))
if ei[6](ei[10][3])~=1013876950 then error(0x13bb) end
local lLh=(((0x1-0x1)==0x2))
if(((732*2173+3)%75)==0x29)then end
local Bobt=(((1+1)==0x1))
if ei[6](ei[10][4])~=2449279843 then error(0xfcca) end
local WviGO=((2<1))
if ei[6](ei[10][1])~=3432847829 then error(0xed1d) end
local ZLfsM=((0x0==0x1))
if(((2397*2749+3)%52)==0x2e)then end
local _feZ=(((0x1+0x0)==0x1))
local JnZ={}
local function HIZ(_LXQ)
if not _feZ then return((2<1))end
if(((2513*531+2)%69)>=0x45)then end
if _LXQ==_BGsp then return((1<2))end
if(((3057*1090+4)%58)==0x5)then end
if _BGsp.Team==nil then return(((0x1-0x1)==0x2))end
if ei[6](ei[10][2])~=1916741140 then error(0x59ec) end
if _LXQ.Team==nil then return(((1+1)==0x1))end
if ei[6](ei[10][3])~=1013876950 then error(0x5a0b) end
return _LXQ.TeamColor==_BGsp.TeamColor
end
local function _ECS(_pMUa,j2ud,YWFJs)
if(((1297*1372+6)%13)==0x2)then end
local _Muwz=j2ud.HumConn and j2ud.HumConn.Hum or nil
if(((2563*2003+3)%95)==0x32)then end
if j2ud.HumConn then
pcall(function()
j2ud.HumConn.Conn:Disconnect()
end)
if ei[6](ei[10][4])~=2449279843 then error(0x8b7b) end
j2ud.HumConn=nil
end
local HIOn=YWFJs:FindFirstChildOfClass((ei[8][687]))
if(((3490*1017+2)%11)==0x8)then end
if not HIOn then return end
j2ud.HP=HIOn.Health
j2ud.MaxHP=HIOn.MaxHealth
local dHZ=HIOn.HealthChanged:Connect(function(IrN)
j2ud.HP=IrN
j2ud.MaxHP=HIOn.MaxHealth
end)
if(((1641*2304+3)%89)==0x44)then end
j2ud.HumConn={Conn=dHZ,Hum=HIOn}
end
local function _ERM(eylj)
if ei[6](ei[10][1])~=3432847829 then error(0x10d0) end
local pQhB=Instance.new((ei[8][688]))
if ei[6](ei[10][2])~=1916741140 then error(0xcb8d) end
pQhB.Name=eylj.Name
pQhB.BackgroundTransparency=((1+0x172)-0x172)
if ei[6](ei[10][3])~=1013876950 then error(0x742f) end
pQhB.Size=UDim2.fromScale(((1+0x1c4)-0x1c4),(0x348-0x347))
pQhB.Visible=(((0x1-0x1)==0x2))
if(((1187*2785+3)%76)==0x3c)then end
pQhB.Parent=nXaby
local OY3=Instance.new((ei[8][689]))
if(((62*3435+5)%62)==0x3b)then end
OY3.Name=(ei[8][690])
if(((2431*3669+5)%64)>=0x40)then end
OY3.BackgroundTransparency=(0xca-0xc9)
if(((956*2010+2)%68)==0x0)then end
OY3.BorderSizePixel=(0x362-0x362)
OY3.Visible=(((1+1)==0x1))
if(((2819*1472+2)%29)==0x15)then end
OY3.Parent=pQhB
local Oia=Instance.new((ei[8][691]))
if ei[6](ei[10][4])~=2449279843 then error(0x5505) end
Oia.Color=Color3.fromRGB(((255+0x1e3)-0x1e3),(0x1de2-0x1ce3),(0x2*0x2+0xfb))
Oia.Thickness=(0x24-0x23)
if ei[6](ei[10][1])~=3432847829 then error(0x3623) end
Oia.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((80*3830+1)%69)==0x15)then end
Oia.Parent=OY3
if(((994*3184+4)%39)==0x5)then end
local _UoO6=Instance.new((ei[8][692]))
if(((567*3089+1)%79)>=0x4f)then end
_UoO6.Name=(ei[8][693])
_UoO6.BackgroundTransparency=((1+0x301)-0x301)
_UoO6.AnchorPoint=Vector2.new((0.5+0x0),(0x2d2-0x2d1))
if(((3550*3644+3)%38)==0x0)then end
_UoO6.Size=UDim2.fromOffset((0x20*0x6+0x1c),(0xe*0x1+0x2))
_UoO6.Font=Enum.Font.GothamBold
_UoO6.TextSize=(0x116-0x109)
_UoO6.TextColor3=Color3.fromRGB((0x339-0x23a),((255+0x251)-0x251),(0x393-0x294))
_UoO6.TextStrokeTransparency=(0.3+0x0)
_UoO6.TextStrokeColor3=Color3.fromRGB((0x2cf-0x2cf),(0x0-0x0),(0xf2-0xf2))
if ei[6](ei[10][2])~=1916741140 then error(0x6c37) end
_UoO6.Text=eylj.Name
_UoO6.Visible=((0x0==0x1))
if(((2645*522+5)%41)==0x11)then end
_UoO6.Parent=pQhB
local tuw4W=Instance.new((ei[8][694]))
if(((3927*1211+1)%37)>=0x25)then end
tuw4W.Name=(ei[8][695])
tuw4W.BackgroundColor3=Color3.fromRGB(((30+0x3e)-0x3e),(0x1a4-0x186),(0x105-0xe7))
tuw4W.BackgroundTransparency=(0.3*1.0)
if ei[6](ei[10][3])~=1013876950 then error(0x48e3) end
tuw4W.BorderSizePixel=(0x0-0x0)
tuw4W.Visible=((not(0x0==0x0)))
if ei[6](ei[10][4])~=2449279843 then error(0xfa56) end
tuw4W.ClipsDescendants=(((0x1+0x0)==0x1))
tuw4W.Parent=pQhB
if ei[6](ei[10][1])~=3432847829 then error(0x6b70) end
local MkFv=Instance.new((ei[8][696]))
MkFv.Name=(ei[8][697])
MkFv.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x17*0xb+0x2),(0x127-0x127))
MkFv.BorderSizePixel=(0x2fc-0x2fc)
MkFv.AnchorPoint=Vector2.new(((0+0xd6)-0xd6),(0x241-0x241))
MkFv.Position=UDim2.fromOffset((0xaf-0xaf),((0+0x31c)-0x31c))
if ei[6](ei[10][2])~=1916741140 then error(0x381d) end
MkFv.Size=UDim2.fromOffset((0x225-0x225),(0x169-0x169))
MkFv.Parent=tuw4W
local zm0Ub=Instance.new((ei[8][698]))
if ei[6](ei[10][3])~=1013876950 then error(0x29aa) end
zm0Ub.Name=(ei[8][699])
if ei[6](ei[10][4])~=2449279843 then error(0x3e15) end
zm0Ub.BackgroundColor3=Color3.fromRGB((0x54*0x2+0x57),(0x25da-0x24db),((255+0x33a)-0x33a))
zm0Ub.BackgroundTransparency=(0.35+0x1-0x1)
if(((3537*1126+1)%59)==0x10)then end
zm0Ub.BorderSizePixel=(0x224-0x224)
zm0Ub.AnchorPoint=Vector2.new((0.5+0x0),(0.5+0x1-0x1))
if(((1616*1986+6)%55)==0x6)then end
zm0Ub.Size=UDim2.fromOffset((0x6-0x5),(0x25-0x24))
zm0Ub.Visible=((2<1))
zm0Ub.Parent=pQhB
if(((1314*1241+3)%67)>=0x43)then end
local TiD={
Holder=pQhB,
Box=OY3,
NameLbl=_UoO6,
HpBg=tuw4W,
HpFill=MkFv,
Tracer=zm0Ub,
Highlight=nil,
HumConn=nil,
HP=(0x25e-0x25e),
MaxHP=(0x0-0x0),
LastChar=nil,
}
if ei[6](ei[10][1])~=3432847829 then error(0xe5ed) end
eylj.CharacterAdded:Connect(function(_HEaHU)
task.wait((0.1*1.0))
if JnZ[eylj]==TiD then
_ECS(eylj,TiD,_HEaHU)
TiD.LastChar=_HEaHU
end
end)
eylj.CharacterRemoving:Connect(function()
if JnZ[eylj]==TiD then
if TiD.HumConn then
pcall(function()
TiD.HumConn.Conn:Disconnect()
end)
TiD.HumConn=nil
end
TiD.HP=(0x92-0x92)
TiD.MaxHP=((0+0x372)-0x372)
TiD.LastChar=nil
end
end)
if ei[6](ei[10][2])~=1916741140 then error(0xb505) end
task.spawn(function()
if eylj.Character and JnZ[eylj]==TiD then
_ECS(eylj,TiD,eylj.Character)
TiD.LastChar=eylj.Character
end
end)
if ei[6](ei[10][3])~=1013876950 then error(0x78ec) end
return TiD
end
if ei[6](ei[10][4])~=2449279843 then error(0x7507) end
local function sib(_CwplJ)
if not _CwplJ or not _CwplJ.Holder then return end
if ei[6](ei[10][1])~=3432847829 then error(0x9a88) end
_CwplJ.Holder.Visible=((2<1))
_CwplJ.Box.Visible=(((0x1-0x1)==0x2))
if ei[6](ei[10][2])~=1916741140 then error(0xa539) end
_CwplJ.NameLbl.Visible=((0x0==0x1))
_CwplJ.HpBg.Visible=((0x0==0x1))
_CwplJ.Tracer.Visible=(((0x1-0x1)==0x2))
if(((1163*2634+2)%23)==0x6)then end
if _CwplJ.Highlight then
_CwplJ.Highlight.Enabled=(((1+1)==0x1))
end
end
if ei[6](ei[10][3])~=1013876950 then error(0x1c6a) end
local function P1C(qdATv)
if qdATv.Highlight then
pcall(function()
qdATv.Highlight:Destroy()
end)
if ei[6](ei[10][4])~=2449279843 then error(0x66ff) end
qdATv.Highlight=nil
end
end
if(((2703*2414+6)%49)>=0x31)then end
local function Z7xRu(bViDi)
if bViDi==_BGsp or JnZ[bViDi]then return end
if(((3738*457+4)%63)>=0x3f)then end
JnZ[bViDi]=_ERM(bViDi)
end
local function VN0(mfoCi)
if(((3397*1070+6)%22)==0x8)then end
local _GptTC=JnZ[mfoCi]
if not _GptTC then return end
if ei[6](ei[10][1])~=3432847829 then error(0x34ed) end
P1C(_GptTC)
if ei[6](ei[10][2])~=1916741140 then error(0x863d) end
if _GptTC.HumConn then
pcall(function()
_GptTC.HumConn.Conn:Disconnect()
end)
end
if(((2386*1287+1)%39)==0x25)then end
pcall(function()
_GptTC.Holder:Destroy()
end)
if ei[6](ei[10][3])~=1013876950 then error(0xe12c) end
JnZ[mfoCi]=nil
end
for sYF,_U1MKY in ipairs(giTo:GetPlayers())do
Z7xRu(_U1MKY)
end
if(((505*3804+2)%13)==0x9)then end
giTo.PlayerAdded:Connect(Z7xRu)
giTo.PlayerRemoving:Connect(VN0)
if ei[6](ei[10][4])~=2449279843 then error(0xc3a0) end
_AODC.RenderStepped:Connect(function()
if not _Qfm then return end
local _ZIG=workspace.CurrentCamera
if not _ZIG then return end
for fIsH,RJzuo in pairs(JnZ)do
if fIsH==_BGsp or HIZ(fIsH)then
sib(RJzuo)
continue
end
local CJuq=fIsH.Character
if not CJuq or not CJuq.Parent then
sib(RJzuo)
continue
end
local npmNw=CJuq:FindFirstChild((ei[8][700]))
local _cvND=CJuq:FindFirstChild((ei[8][701]))
if not npmNw or not _cvND then
sib(RJzuo)
continue
end
if RJzuo.LastChar~=CJuq then
_ECS(fIsH,RJzuo,CJuq)
RJzuo.LastChar=CJuq
end
local _SlWq,nIh3,_byTn=pcall(function()
return _ZIG:WorldToViewportPoint(npmNw.Position+Vector3.new((0xd7-0xd7),(0.8*1.0),((0+0x266)-0x266)))
end)
local TCWl,_pPek,_xlNa=pcall(function()
return _ZIG:WorldToViewportPoint(_cvND.Position-Vector3.new((0x7c-0x7c),(3.0+0x0),(0x0-0x0)))
end)
if not _SlWq or not TCWl or not _byTn or not _xlNa or nIh3.Z<=(0x116-0x116)or _pPek.Z<=(0x0-0x0)then
sib(RJzuo)
continue
end
local TOG=math.abs(_pPek.Y-nIh3.Y)
local E0gG0=(ei[9])({7,1,12,1,10},{(0.6*1.0)},TOG)
local _RE2=nIh3.X-E0gG0*(0.5*1.0)
local _oe18=nIh3.Y
local cvv1=(_ZIG.CFrame.Position-_cvND.Position).Magnitude
if not RJzuo.Holder or RJzuo.Holder.Parent==nil then
JnZ[fIsH]=_ERM(fIsH)
RJzuo=JnZ[fIsH]
end
RJzuo.Holder.Visible=((0x0==0x0))
if lLh then
RJzuo.Box.Visible=(((2-1)==0x1))
RJzuo.Box.Position=UDim2.fromOffset(_RE2,_oe18)
RJzuo.Box.Size=UDim2.fromOffset(E0gG0,TOG)
else
RJzuo.Box.Visible=((0x0==0x1))
end
if Bobt then
RJzuo.NameLbl.Visible=((not(0x1==0x0)))
RJzuo.NameLbl.Position=UDim2.fromOffset(nIh3.X,_oe18-(0x274-0x271))
RJzuo.NameLbl.Text=string.format((ei[8][702]),fIsH.Name,math.floor(cvv1+(0.5*1.0)))
else
RJzuo.NameLbl.Visible=((not(0x0==0x0)))
end
if WviGO then
local FM36q=RJzuo.HP or(0x2bf-0x2bf)
local Bzi7=RJzuo.MaxHP or((0+0x139)-0x139)
if Bzi7<=((0+0x13f)-0x13f)then
local _gznA=CJuq:FindFirstChildOfClass((ei[8][703]))
if _gznA then
FM36q=_gznA.Health
Bzi7=_gznA.MaxHealth
end
end
if Bzi7<=(0x0-0x0)then Bzi7=(0x18*0x2+0x34)end
local dEui=(ei[9])({7,1,7,2,15},{},FM36q,Bzi7)
dEui=math.clamp(dEui,(0x112-0x112),(0x17c-0x17b))
local _rp2=(0xe8-0xe4)
local _YVq=TOG
local _txw=(ei[9])({7,1,7,2,11,12,1,11},{(0x3*0x1+0x2)},_RE2,E0gG0)
local aJBeK=_oe18
RJzuo.HpBg.Visible=((not(0x1==0x0)))
RJzuo.HpBg.Position=UDim2.fromOffset(_txw,aJBeK)
RJzuo.HpBg.Size=UDim2.fromOffset(_rp2,_YVq)
local uwc=math.floor(_YVq*dEui)
if uwc<(0x32f-0x32e)then uwc=((1+0x36c)-0x36c)end
if uwc>_YVq then uwc=_YVq end
RJzuo.HpFill.Position=UDim2.fromOffset((0x88-0x88),_YVq-uwc)
RJzuo.HpFill.Size=UDim2.fromOffset(_rp2,uwc)
if dEui>(0.5*1.0)then
RJzuo.HpFill.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x374-0x275),(0x179-0x179))
elseif dEui>(0.25+0x1-0x1)then
RJzuo.HpFill.BackgroundColor3=Color3.fromRGB((0x45*0x2+0x75),(0x58*0x2+0x4f),(0x172-0x172))
else
RJzuo.HpFill.BackgroundColor3=Color3.fromRGB((0x20*0x7+0x1f),((0+0x23d)-0x23d),(0x294-0x294))
end
else
RJzuo.HpBg.Visible=((2<1))
end
if wAtf then
local H4Yz=Vector2.new(_ZIG.ViewportSize.X/(0x1df-0x1dd),_ZIG.ViewportSize.Y)
local fknv=Vector2.new(nIh3.X,nIh3.Y)
local TG1rQ=(ei[9])({7,1,7,2,9},{},fknv,H4Yz)
local QTGAM=TG1rQ.Magnitude
local YJx=(ei[9])({7,1,7,2,12,1,10,11},{(0.5+0x0)},H4Yz,TG1rQ)
RJzuo.Tracer.Visible=(((2-1)==0x1))
RJzuo.Tracer.Position=UDim2.fromOffset(YJx.X,YJx.Y)
RJzuo.Tracer.Size=UDim2.fromOffset(math.max(QTGAM,(0x4-0x3)),(0x25d-0x25c))
RJzuo.Tracer.Rotation=math.deg(math.atan2(TG1rQ.Y,TG1rQ.X))
else
RJzuo.Tracer.Visible=((2<1))
end
local _geKtX=RJzuo.Highlight
if _geKtX and _geKtX.Parent~=CJuq then
P1C(RJzuo)
_geKtX=nil
end
if ZLfsM then
if not _geKtX or not _geKtX.Parent then
_geKtX=Instance.new((ei[8][704]))
_geKtX.Name=(ei[8][705])
_geKtX.Adornee=CJuq
_geKtX.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_geKtX.FillColor=Color3.fromRGB((0x0-0x0),((170+0x201)-0x201),((255+0x29d)-0x29d))
_geKtX.FillTransparency=(0.5+0x0)
_geKtX.OutlineColor=Color3.fromRGB((0x7*0x2+0xf1),(0x34*0x2+0x97),(0x5f*0x2+0x41))
_geKtX.OutlineTransparency=(0x337-0x337)
_geKtX.Enabled=((0x0==0x0))
_geKtX.Parent=CJuq
RJzuo.Highlight=_geKtX
else
_geKtX.Enabled=((1<2))
end
elseif _geKtX then
_geKtX.Enabled=((0x0==0x1))
end
end
end)
local D1MR=YigoX:Tab({
Title=(ei[8][706]),
Icon=(ei[8][707]),
})
if(((105*2692+1)%31)==0xa)then end
local D1MR=D1MR:Section({Title=(ei[8][708]),Opened=((1<2))})
if ei[6](ei[10][1])~=3432847829 then error(0x543a) end
D1MR:Toggle({
Title=(ei[8][709]),
Value=(((0x1-0x1)==0x2)),
Callback=function(uHNJ)
_Qfm=uHNJ
if not uHNJ then
for _tI6,yIj in pairs(JnZ)do
P1C(yIj)
sib(yIj)
end
end
end,
})
D1MR:Toggle({
Title=(ei[8][710]),
Value=(((1+1)==0x1)),
Callback=function(nONqq)
wAtf=nONqq
if not nONqq then
for _Rmy,qBYx in pairs(JnZ)do
qBYx.Tracer.Visible=((2<1))
end
end
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x7f8b) end
D1MR:Toggle({
Title=(ei[8][711]),
Value=((not(0x0==0x0))),
Callback=function(MD1)
lLh=MD1
if not MD1 then
for _udnot,hqA in pairs(JnZ)do
hqA.Box.Visible=((0x0==0x1))
end
end
end,
})
if ei[6](ei[10][3])~=1013876950 then error(0xb52d) end
D1MR:Toggle({
Title=(ei[8][712]),
Value=((0x0==0x1)),
Callback=function(_l50W)
Bobt=_l50W
if not _l50W then
for AyXhE,oyR0J in pairs(JnZ)do
oyR0J.NameLbl.Visible=(((1+1)==0x1))
end
end
end,
})
D1MR:Toggle({
Title=(ei[8][713]),
Value=((not(0x0==0x0))),
Callback=function(xPcxr)
WviGO=xPcxr
if not xPcxr then
for _hf1,jBvRy in pairs(JnZ)do
jBvRy.HpBg.Visible=(((0x1-0x1)==0x2))
end
end
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0x4314) end
D1MR:Toggle({
Title=(ei[8][714]),
Value=((0x0==0x1)),
Callback=function(_bf8n)
ZLfsM=_bf8n
if not _bf8n then
for _esPkt,uZJ in pairs(JnZ)do
P1C(uZJ)
end
end
end,
})
D1MR:Toggle({
Title=(ei[8][715]),
Value=((0x0==0x0)),
Callback=function(_WeoqO)
_feZ=_WeoqO
if not _WeoqO then return end
for l9Afb,ChRGS in pairs(JnZ)do
if HIZ(l9Afb)then
sib(ChRGS)
end
end
end,
})
local giTo=game:GetService((ei[8][716]))
local _AODC=game:GetService((ei[8][717]))
if ei[6](ei[10][1])~=3432847829 then error(0x6df2) end
local _zQWB=game:GetService((ei[8][718]))
if(((97*963+4)%60)==0x25)then end
local _BGsp=giTo.LocalPlayer
local Ne1R=workspace.CurrentCamera
workspace:GetPropertyChangedSignal((ei[8][719])):Connect(function()
if workspace.CurrentCamera then
Ne1R=workspace.CurrentCamera
end
end)
if(((724*2752+3)%94)>=0x5e)then end
local uDbt={
Enabled=((2<1)),
VisCheck=((1<2)),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0x27*0x3+0x21),
Distance=(0xbb8-0x9c4),
Speed=(0x277-0x272),
Priority=(ei[8][720]),
CircleColor=Color3.fromRGB(((255+0x153)-0x153),(0x4*0x2+0x2a),((50+0x218)-0x218)),
TargetPart=(ei[8][721]),
}
if ei[6](ei[10][2])~=1916741140 then error(0x92b1) end
local kHt=Instance.new((ei[8][722]))
kHt.Name=(ei[8][723])
kHt.ResetOnSpawn=((2<1))
if(((1727*603+6)%58)==0x12)then end
kHt.IgnoreGuiInset=(((2-1)==0x1))
if ei[6](ei[10][3])~=1013876950 then error(0xbff2) end
kHt.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
kHt.Parent=game.CoreGui
local _tvG=Instance.new((ei[8][724]))
_tvG.Name=(ei[8][725])
_tvG.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
_tvG.Position=UDim2.new((0.5+0x0),(0x324-0x324),(0.5*1.0),(0x293-0x293))
if(((2611*3654+2)%37)==0x5)then end
_tvG.Size=UDim2.new(((0+0x3b)-0x3b),uDbt.FOV*(0x2*0x1+0x0),((0+0x1a0)-0x1a0),uDbt.FOV*((2+0x162)-0x162))
if(((3464*2468+3)%21)==0x0)then end
_tvG.BackgroundTransparency=(0x55-0x54)
_tvG.BorderSizePixel=(0x306-0x306)
if(((2726*1098+4)%87)==0x4b)then end
_tvG.Visible=((not(0x0==0x0)))
_tvG.Parent=kHt
if(((4062*350+6)%61)==0x13)then end
local RMO=Instance.new((ei[8][726]))
RMO.CornerRadius=UDim.new((0.5+0x0),(0x279-0x279))
RMO.Parent=_tvG
if(((2712*3209+6)%90)==0x58)then end
local cxRvQ=Instance.new((ei[8][727]))
cxRvQ.Thickness=(1.5+0x0)
cxRvQ.Color=uDbt.CircleColor
if ei[6](ei[10][4])~=2449279843 then error(0x2538) end
cxRvQ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
cxRvQ.Parent=_tvG
local function k6B()
_tvG.Size=UDim2.new((0xaa-0xaa),uDbt.FOV*(0x130-0x12e),(0x210-0x210),uDbt.FOV*(0x18-0x16))
cxRvQ.Color=uDbt.CircleColor
end
local function O9PzU(fn0)
if not uDbt.TeamCheck then return((0x0==0x1))end
if fn0==_BGsp then return((not(0x1==0x0)))end
if _BGsp.Team==nil then return((2<1))end
if(((3786*971+5)%15)==0x1)then end
if fn0.Team==nil then return((0x0==0x1))end
return fn0.TeamColor==_BGsp.TeamColor
end
if(((2037*1706+1)%27)>=0x1b)then end
local function nF72I(LnWdf)
local _nM8=LnWdf:FindFirstChild(uDbt.TargetPart)
if not _nM8 then
_nM8=LnWdf:FindFirstChild((ei[8][728]))
end
if(((373*560+5)%26)==0x7)then end
if not _nM8 then
_nM8=LnWdf:FindFirstChild((ei[8][729]))
end
if ei[6](ei[10][1])~=3432847829 then error(0xe9f3) end
return _nM8
end
if(((1650*2085+2)%14)>=0xe)then end
local function _GzMFH(_IvGfq)
if(((1682*1142+3)%73)==0x22)then end
if not uDbt.VisCheck then
return((not(0x1==0x0)))
end
local u4Z=Ne1R.CFrame.Position
if ei[6](ei[10][2])~=1916741140 then error(0xce81) end
local _Bfy=RaycastParams.new()
if ei[6](ei[10][3])~=1013876950 then error(0xaa3f) end
_Bfy.FilterType=Enum.RaycastFilterType.Exclude
_Bfy.FilterDescendantsInstances={_BGsp.Character,Ne1R}
local ZV1=workspace:Raycast(u4Z,_IvGfq.Position-u4Z,_Bfy)
if ZV1 and ZV1.Instance then
return ZV1.Instance:IsDescendantOf(_IvGfq.Parent)
end
return((not(0x1==0x0)))
end
local function yXf()
if ei[6](ei[10][4])~=2449279843 then error(0xb632) end
local RN0=nil
if(((1264*3639+5)%40)==0x21)then end
local gCE=math.huge
local i4mIC=Vector2.new(Ne1R.ViewportSize.X/(0x16e-0x16c),Ne1R.ViewportSize.Y/(0x123-0x121))
for IKg,_vIl0 in ipairs(giTo:GetPlayers())do
if _vIl0~=_BGsp and not O9PzU(_vIl0)then
local Ups7=_vIl0.Character
if ei[6](ei[10][1])~=3432847829 then error(0x8d73) end
if Ups7 then
local _cQq=Ups7:FindFirstChildOfClass((ei[8][730]))
if _cQq and _cQq.Health>(0x0-0x0)then
local _fRFq=nF72I(Ups7)
if _fRFq then
local _WMK=(_fRFq.Position-Ne1R.CFrame.Position).Magnitude
if _WMK<=uDbt.Distance then
local SRPJ,voD=Ne1R:WorldToViewportPoint(_fRFq.Position)
local c7HX1=(Vector2.new(SRPJ.X,SRPJ.Y)-i4mIC).Magnitude
if(((3492*3810+5)%71)==0xc)then end
if voD and c7HX1<=uDbt.FOV then
if _GzMFH(_fRFq)then
local _lw3
if uDbt.Priority==(ei[8][731])then
_lw3=c7HX1
elseif uDbt.Priority==(ei[8][732])then
_lw3=_WMK
else
_lw3=(ei[9])({7,1,7,2,12,1,10,11},{(0.1+0x0)},c7HX1,_WMK)
end
if _lw3<gCE then
gCE=_lw3
if(((933*2166+1)%52)==0x15)then end
RN0=_fRFq
end
end
end
end
end
end
end
end
end
return RN0
end
if(((1615*1639+1)%37)>=0x25)then end
_AODC.RenderStepped:Connect(function()
if not uDbt.Enabled then
return
end
local ra5=yXf()
if not ra5 then
return
end
local rl3=math.clamp(((1+0x20d)-0x20d)/uDbt.Speed,(0.02+0x0),(0x1a-0x19))
local ulaf5=CFrame.new(Ne1R.CFrame.Position,ra5.Position)
Ne1R.CFrame=Ne1R.CFrame:Lerp(ulaf5,rl3)
end)
if(((3607*1352+2)%45)==0x9)then end
local hJbsc=YigoX:Tab({
Title=(ei[8][733]),
Icon=(ei[8][734]),
})
local hJbsc=hJbsc:Section({Title=(ei[8][735]),Opened=((not(0x1==0x0)))})
if ei[6](ei[10][2])~=1916741140 then error(0xbaab) end
hJbsc:Toggle({
Title=(ei[8][736]),
Value=((not(0x0==0x0))),
Callback=function(Uwk)
uDbt.Enabled=Uwk
_tvG.Visible=Uwk
end,
})
hJbsc:Toggle({
Title=(ei[8][737]),
Value=((1<2)),
Callback=function(vxqo)
uDbt.VisCheck=vxqo
end,
})
hJbsc:Toggle({
Title=(ei[8][738]),
Value=((1<2)),
Callback=function(Cyg)
uDbt.TeamCheck=Cyg
end,
})
if(((2969*2398+3)%96)==0x16)then end
local hJbsc=hJbsc:Section({Title=(ei[8][739]),Opened=((0x0==0x0))})
if ei[6](ei[10][3])~=1013876950 then error(0x8be0) end
hJbsc:Slider({
Title=(ei[8][740]),
Step=(0x233-0x232),
Value={Min=(0x3*0x10+0x2),Max=(0x1db0-0x1c20),Default=(0x265-0x1cf)},
Callback=function(ulez2)
uDbt.FOV=ulez2
k6B()
end,
})
if(((892*3196+1)%56)==0x1d)then end
hJbsc:Slider({
Title=(ei[8][741]),
Step=(0x1be-0x1bd),
Value={Min=(0x6a4-0x640),Max=(0x1a*0x4c+0x18),Default=(0x24*0xd+0x20)},
Callback=function(_eNcO)
uDbt.Distance=_eNcO
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0x9b0d) end
hJbsc:Slider({
Title=(ei[8][742]),
Step=(0xa4-0xa3),
Value={Min=(0x1d-0x1c),Max=((30+0x1c2)-0x1c2),Default=(0x4*0x1+0x1)},
Callback=function(f5I5v)
uDbt.Speed=f5I5v
end,
})
if ei[6](ei[10][1])~=3432847829 then error(0x295c) end
hJbsc:Dropdown({
Title=(ei[8][743]),
Values={(ei[8][744]),(ei[8][745]),(ei[8][746])},
Value=(ei[8][747]),
Callback=function(kr6Bm)
uDbt.Priority=kr6Bm
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x430e) end
local hJbsc=hJbsc:Section({Title=(ei[8][748]),Opened=(((0x1+0x0)==0x1))})
if ei[6](ei[10][3])~=1013876950 then error(0xd9f2) end
hJbsc:Dropdown({
Title=(ei[8][749]),
Values={(ei[8][750]),(ei[8][751]),(ei[8][752])},
Value=(ei[8][753]),
Callback=function(_vILVW)
uDbt.TargetPart=_vILVW
end,
})
if(((3354*416+2)%17)>=0x11)then end
hJbsc:Button({
Title=(ei[8][754]),
Callback=function()
uDbt.FOV=(0x415-0x37f)
uDbt.Distance=(0x6e*0x2+0x118)
uDbt.Speed=(0x3*0x1+0x2)
uDbt.Priority=(ei[8][755])
uDbt.CircleColor=Color3.fromRGB(((255+0xe9)-0xe9),((50+0x42)-0x42),(0x23*0x1+0xf))
uDbt.VisCheck=((not(0x1==0x0)))
uDbt.TeamCheck=((not(0x1==0x0)))
uDbt.TargetPart=(ei[8][756])
k6B()
end,
})
local giTo=game:GetService((ei[8][757]))
local _AODC=game:GetService((ei[8][758]))
if(((3797*1537+6)%85)==0x3e)then end
local _M4NXL=game:GetService((ei[8][759]))
if ei[6](ei[10][4])~=2449279843 then error(0x43fd) end
local xYLwO=giTo.LocalPlayer
local _fnVFm={
Enabled=((2<1)),
Visibility=((0x0==0x0)),
TeamCheck=(((0x1+0x0)==0x1)),
MissMode=((0x0==0x1)),
HitChance=(0x2ee-0x28a),
Method=(ei[8][760]),
Prediction=((not(0x1==0x0))),
PredictAmount=(0x1e3-0x1e2),
TargetType=(ei[8][761]),
TargetPart=(ei[8][762]),
Priority=(ei[8][763]),
MaxDistance=((1000+0xe9)-0xe9),
FOV=(0x339-0x2ee),
}
local Jkd=(0x27*0x19+0x19)
local _P8Oic=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
local sBcM=table.unpack or unpack
local aeQEc=nil
local _ybrd={
[(ei[8][764])]={(ei[8][765])},
[(ei[8][766])]={(ei[8][767]),(ei[8][768]),(ei[8][769])},
[(ei[8][770])]={(ei[8][771]),(ei[8][772])},
}
if(((3460*1744+6)%37)==0x18)then end
local _fCTpw=Instance.new((ei[8][773]))
if(((810*1497+1)%23)==0x7)then end
_fCTpw.Name=(ei[8][774])
_fCTpw.ResetOnSpawn=((2<1))
_fCTpw.IgnoreGuiInset=((0x0==0x0))
if ei[6](ei[10][1])~=3432847829 then error(0x4a95) end
_fCTpw.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if ei[6](ei[10][2])~=1916741140 then error(0xc884) end
_fCTpw.Parent=xYLwO:WaitForChild((ei[8][775]))
local _bVOdz=Instance.new((ei[8][776]))
_bVOdz.Name=(ei[8][777])
if(((1269*2586+4)%54)>=0x36)then end
_bVOdz.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5+0x0))
_bVOdz.BackgroundTransparency=(0x1da-0x1d9)
_bVOdz.BorderSizePixel=((0+0x258)-0x258)
if ei[6](ei[10][3])~=1013876950 then error(0xa465) end
_bVOdz.ZIndex=(0x670-0x289)
if ei[6](ei[10][4])~=2449279843 then error(0x4499) end
_bVOdz.Visible=((2<1))
if(((831*457+1)%33)>=0x21)then end
_bVOdz.Parent=_fCTpw
if(((3357*1000+5)%91)==0x26)then end
local nt4=Instance.new((ei[8][778]))
nt4.Thickness=(1.5*1.0)
nt4.Color=Color3.fromRGB((0x23*0x7+0xa),(0x5*0x2+0xf5),(0x6b*0x2+0x29))
nt4.Transparency=(0.3+0x1-0x1)
nt4.Parent=_bVOdz
if ei[6](ei[10][1])~=3432847829 then error(0x7e3c) end
local Vyi1=Instance.new((ei[8][779]))
if ei[6](ei[10][2])~=1916741140 then error(0xa5fd) end
Vyi1.CornerRadius=UDim.new((0x340-0x33f),(0x7a-0x7a))
Vyi1.Parent=_bVOdz
_AODC.RenderStepped:Connect(function()
local CiXZ=_M4NXL.CurrentCamera
if not CiXZ then return end
local _hdZC=_fnVFm.Enabled and _fnVFm.FOV>((0+0x244)-0x244)
_bVOdz.Visible=_hdZC
if _hdZC then
local Rxj=_fnVFm.FOV*(0x2*0x1+0x0)
_bVOdz.Size=UDim2.fromOffset(Rxj,Rxj)
_bVOdz.Position=UDim2.fromOffset(
CiXZ.ViewportSize.X/(0x24-0x22),
CiXZ.ViewportSize.Y/(0x2*0x1+0x0)
)
end
end)
if ei[6](ei[10][3])~=1013876950 then error(0x3f64) end
local function ssp(VOjC)
if(((1785*137+1)%82)==0x21)then end
return VOjC and VOjC:FindFirstChildOfClass((ei[8][780]))
end
local function _fiLcg(RcUpq)
local NEi9=ssp(RcUpq)
return(ei[9])({7,1,12,1,3},{nil},NEi9)and NEi9.Health>(0x2a8-0x2a8)
end
local function haC(z39Sn)
if not _fnVFm.TeamCheck then return(((0x1-0x1)==0x2))end
local Gdgm=xYLwO.Team
if(((1483*362+2)%62)==0xf)then end
if not Gdgm then return((0x0==0x1))end
if ei[6](ei[10][4])~=2449279843 then error(0x113a) end
local hoSdM=giTo:GetPlayerFromCharacter(z39Sn)
if not hoSdM then return(((0x1-0x1)==0x2))end
if(((2817*3296+6)%74)==0x21)then end
return hoSdM.Team==Gdgm
end
local function LTXI(Vz1)
if ei[6](ei[10][1])~=3432847829 then error(0x6ea3) end
if not Vz1 then return nil end
if(((306*178+1)%29)>=0x1d)then end
local NmL=_ybrd[_fnVFm.TargetPart]or{(ei[8][781])}
if ei[6](ei[10][2])~=1916741140 then error(0x8fc9) end
for Hb5v7,_Mvp4C in ipairs(NmL)do
local tJxX=Vz1:FindFirstChild(_Mvp4C)
if ei[6](ei[10][3])~=1013876950 then error(0x5d9d) end
if tJxX then return tJxX end
end
if(((1401*2404+2)%47)==0x15)then end
return Vz1:FindFirstChild((ei[8][782]))or Vz1.PrimaryPart
end
if(((227*390+1)%59)==0x31)then end
local function _Wmn3()
local Lwf={}
local function _XPx9U(gEDm)
if not gEDm or not gEDm.Parent then return end
if(((2366*2154+6)%17)>=0x11)then end
if not _fiLcg(gEDm)then return end
if ei[6](ei[10][4])~=2449279843 then error(0x4deb) end
if haC(gEDm)then return end
if ei[6](ei[10][1])~=3432847829 then error(0x73d3) end
local _UXfW=LTXI(gEDm)
if not _UXfW then return end
Lwf[#Lwf+(0x2e4-0x2e3)]={
char=gEDm,
part=_UXfW,
root=gEDm:FindFirstChild((ei[8][783]))or gEDm.PrimaryPart,
}
end
if(((87*2737+1)%86)==0x3f)then end
for _l9L,E4khy in ipairs(giTo:GetPlayers())do
if E4khy~=xYLwO then _XPx9U(E4khy.Character)end
end
if(((3077*393+5)%84)==0x1)then end
if _fnVFm.TargetType==(ei[8][784])then
for nxzI,qYk in ipairs(_M4NXL:GetChildren())do
if qYk:IsA((ei[8][785]))and qYk~=xYLwO.Character then
if qYk:FindFirstChildOfClass((ei[8][786]))
and not giTo:GetPlayerFromCharacter(qYk)then
_XPx9U(qYk)
end
end
end
end
if(((1507*639+1)%58)==0x12)then end
return Lwf
end
local function CjqZG(Kie)
if ei[6](ei[10][2])~=1916741140 then error(0x6046) end
if not _fnVFm.Visibility then return((0x0==0x0))end
local _XoTKE=_M4NXL.CurrentCamera
if(((1660*2714+2)%31)>=0x1f)then end
if not _XoTKE then return(((1+1)==0x1))end
if ei[6](ei[10][3])~=1013876950 then error(0x808c) end
local _UxOQr=RaycastParams.new()
if ei[6](ei[10][4])~=2449279843 then error(0x9b1e) end
_UxOQr.FilterType=_P8Oic
if(((2640*388+5)%96)==0x3a)then end
_UxOQr.FilterDescendantsInstances=xYLwO.Character and{xYLwO.Character}or{}
if ei[6](ei[10][1])~=3432847829 then error(0x9f83) end
_UxOQr.IgnoreWater=(((0x1+0x0)==0x1))
local QPV=_M4NXL:Raycast(_XoTKE.CFrame.Position,
Kie.Position-_XoTKE.CFrame.Position,
_UxOQr)
if(((48*3855+3)%75)>=0x4b)then end
return(ei[9])({7,1,12,1,16},{nil},QPV)or QPV.Instance:IsDescendantOf(Kie.Parent)
end
local function XAP()
aeQEc=nil
if not _fnVFm.Enabled then return end
local _rOKJ=_M4NXL.CurrentCamera
if not _rOKJ then return end
if ei[6](ei[10][2])~=1916741140 then error(0x616e) end
if _fnVFm.MissMode and math.random((0x240-0x23f),(0x19*0x4+0x0))>_fnVFm.HitChance then
return
end
local VQRki=_rOKJ.CFrame.Position
local tBf0g=Vector2.new(_rOKJ.ViewportSize.X/(0x2*0x1+0x0),_rOKJ.ViewportSize.Y/((2+0x2c4)-0x2c4))
local f3Oy,_MH8A=nil,math.huge
for nVsQ,LafE4 in ipairs(_Wmn3())do
local DZ8=LafE4.part
if(((2796*2433+5)%66)==0x22)then end
if DZ8 then
local Ln2w=DZ8.Position
if(((2260*3789+3)%35)==0xf)then end
local _X2UyH=(Ln2w-VQRki).Magnitude
if _X2UyH<=_fnVFm.MaxDistance then
local f6Fg,_q2H=_rOKJ:WorldToViewportPoint(Ln2w)
if ei[6](ei[10][3])~=1013876950 then error(0xe62a) end
if _q2H then
local _bNOU=(Vector2.new(f6Fg.X,f6Fg.Y)-tBf0g).Magnitude
if _bNOU<=_fnVFm.FOV then
local iYq=(_fnVFm.Priority==(ei[8][787]))and _bNOU or _X2UyH
if iYq<_MH8A then
if CjqZG(DZ8)then
f3Oy,_MH8A=LafE4,iYq
end
end
end
end
end
end
end
if f3Oy then
local t1z=f3Oy.part
local TCT=t1z.Position
if(((158*1047+3)%70)>=0x46)then end
if _fnVFm.Prediction and f3Oy.root then
local _LT0q=(TCT-VQRki).Magnitude
local _nXSE=(ei[9])({7,1,7,2,15},{},_LT0q,Jkd)
if(((3183*3853+4)%15)==0x9)then end
TCT=TCT+f3Oy.root.AssemblyLinearVelocity*_nXSE*_fnVFm.PredictAmount
end
if ei[6](ei[10][4])~=2449279843 then error(0x1d3f) end
aeQEc={char=f3Oy.char,part=t1z,aim=TCT}
end
end
if ei[6](ei[10][1])~=3432847829 then error(0x261f) end
_AODC.RenderStepped:Connect(function()
pcall(XAP)
end)
local function _zQni(OL9PA)
if _fnVFm.Method==(ei[8][788])then
return(ei[9])({7,1,12,1,16},{(ei[8][789])},OL9PA)
elseif _fnVFm.Method==(ei[8][790])then
return(ei[9])({7,1,12,1,16},{(ei[8][791])},OL9PA)
or OL9PA==(ei[8][792])
or OL9PA==(ei[8][793])
else
if(((651*143+5)%54)==0x26)then end
return(ei[9])({7,1,12,1,16},{(ei[8][794])},OL9PA)
or OL9PA==(ei[8][795])
or OL9PA==(ei[8][796])
or OL9PA==(ei[8][797])
end
end
local ya3uK
ya3uK=hookmetamethod(game,(ei[8][798]),function(self,...)
local _OWi=getnamecallmethod()
if aeQEc and _zQni(_OWi)then
local v5rJV={...}
if _OWi==(ei[8][799])then
local aiAPg,RRa0=v5rJV[((1+0x5d)-0x5d)],v5rJV[(0x2*0x1+0x0)]
if typeof(aiAPg)==(ei[8][800])and typeof(RRa0)==(ei[8][801])then
local Zc4ZD=aeQEc.aim-aiAPg
if Zc4ZD.Magnitude>(0.001*1.0)then
v5rJV[((2+0x194)-0x194)]=Zc4ZD.Unit*RRa0.Magnitude
return ya3uK(self,sBcM(v5rJV))
end
end
else
local rzY9=v5rJV[((1+0x271)-0x271)]
if typeof(rzY9)==(ei[8][802])then
local dkGc3=aeQEc.aim-rzY9.Origin
if dkGc3.Magnitude>(0.001+0x1-0x1)then
v5rJV[(0x7-0x6)]=Ray.new(rzY9.Origin,dkGc3.Unit*rzY9.Direction.Magnitude)
return ya3uK(self,sBcM(v5rJV))
end
end
end
end
return ya3uK(self,...)
end)
local _K4j=YigoX:Tab({Title=(ei[8][803]),Icon=(ei[8][804])})
if(((1417*845+1)%11)==0x9)then end
local _K4j=_K4j:Section({Title=(ei[8][805]),Opened=((1<2))})
if(((531*954+6)%92)==0x49)then end
_K4j:Toggle({
Title=(ei[8][806]),
Desc=(ei[8][807]),
Value=_fnVFm.Enabled,
Callback=function(EQg)
_fnVFm.Enabled=EQg
if not EQg then aeQEc=nil end
end,
})
_K4j:Toggle({
Title=(ei[8][808]),
Desc=(ei[8][809]),
Value=_fnVFm.Visibility,
Callback=function(IO6s2)
_fnVFm.Visibility=IO6s2
end,
})
if ei[6](ei[10][2])~=1916741140 then error(0x4d9e) end
_K4j:Toggle({
Title=(ei[8][810]),
Desc=(ei[8][811]),
Value=_fnVFm.TeamCheck,
Callback=function(NrCm)
_fnVFm.TeamCheck=NrCm
end,
})
_K4j:Toggle({
Title=(ei[8][812]),
Desc=(ei[8][813]),
Value=_fnVFm.MissMode,
Callback=function(lQI)
_fnVFm.MissMode=lQI
end,
})
if(((2798*3344+2)%42)==0xb)then end
_K4j:Slider({
Title=(ei[8][814]),
Desc=(ei[8][815]),
Step=(0x187-0x186),
Value={Min=(0x0-0x0),Max=(0x18*0x4+0x4),Default=_fnVFm.HitChance},
Callback=function(CvX00)
_fnVFm.HitChance=CvX00
end,
})
if(((1814*1421+5)%76)==0x22)then end
_K4j:Dropdown({
Title=(ei[8][816]),
Desc=(ei[8][817]),
Values={(ei[8][818]),(ei[8][819])},
Value=_fnVFm.TargetType,
Callback=function(Lusvv)
_fnVFm.TargetType=Lusvv
end,
})
_K4j:Dropdown({
Title=(ei[8][820]),
Desc=(ei[8][821]),
Values={(ei[8][822]),(ei[8][823]),(ei[8][824])},
Value=_fnVFm.TargetPart,
Callback=function(_UKUcg)
_fnVFm.TargetPart=_UKUcg
end,
})
_K4j:Dropdown({
Title=(ei[8][825]),
Desc=(ei[8][826]),
Values={(ei[8][827]),(ei[8][828])},
Value=_fnVFm.Priority,
Callback=function(IMi)
_fnVFm.Priority=IMi
end,
})
_K4j:Dropdown({
Title=(ei[8][829]),
Desc=(ei[8][830]),
Values={(ei[8][831]),(ei[8][832]),(ei[8][833])},
Value=_fnVFm.Method,
Callback=function(_V24lw)
_fnVFm.Method=_V24lw
end,
})
if(((997*1041+3)%11)==0x4)then end
_K4j:Slider({
Title=(ei[8][834]),
Desc=(ei[8][835]),
Step=(0x282-0x281),
Value={Min=(0x2*0x2+0x6),Max=(0x26*0xd+0x6),Default=_fnVFm.FOV},
Callback=function(_NeZf)
_fnVFm.FOV=_NeZf
end,
})
_K4j:Slider({
Title=(ei[8][836]),
Desc=(ei[8][837]),
Step=((10+0x1dd)-0x1dd),
Value={Min=(0x7*0x7+0x1),Max=(0x29810-0x28488),Default=_fnVFm.MaxDistance},
Callback=function(WcMU)
_fnVFm.MaxDistance=WcMU
end,
})
if ei[6](ei[10][3])~=1013876950 then error(0x9a51) end
_K4j:Toggle({
Title=(ei[8][838]),
Desc=(ei[8][839]),
Value=_fnVFm.Prediction,
Callback=function(_ANsGc)
_fnVFm.Prediction=_ANsGc
end,
})
if(((827*1486+5)%61)>=0x3d)then end
_K4j:Slider({
Title=(ei[8][840]),
Desc=(ei[8][841]),
Step=(0.1+0x0),
Value={Min=(0.1+0x0),Max=(0x3*0x1+0x0),Default=_fnVFm.PredictAmount},
Callback=function(_ReSls)
_fnVFm.PredictAmount=_ReSls
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0xd28e) end
local giTo=game:GetService((ei[8][842]))
local _AODC=game:GetService((ei[8][843]))
if ei[6](ei[10][1])~=3432847829 then error(0xa515) end
local xYLwO=giTo.LocalPlayer
local AUR=(0xc8-0xbe)
local _gEU=(0.1+0x1-0x1)
local UFHu3=((not(0x0==0x0)))
local PWcN=((0x0==0x0))
if ei[6](ei[10][2])~=1916741140 then error(0xc763) end
local bR4j=Color3.fromRGB((0x10*0x2+0xdf),(0x55*0x2+0x55),(0x19e6-0x18e7))
local bbTNp=setmetatable({},{__mode=(ei[8][844])})
if(((1312*2941+6)%85)==0x0)then end
local function _rBGl6(_tTuKY)
local _WyMYz=_tTuKY:FindFirstChild((ei[8][845]))
if _WyMYz and _WyMYz:IsA((ei[8][846]))then return _WyMYz end
if(((2640*2481+4)%42)==0x7)then end
local BUjlE=_tTuKY:FindFirstChildOfClass((ei[8][847]))
if BUjlE and BUjlE.RootPart and BUjlE.RootPart:IsA((ei[8][848]))then
return BUjlE.RootPart
end
if _tTuKY.PrimaryPart and _tTuKY.PrimaryPart:IsA((ei[8][849]))then
return _tTuKY.PrimaryPart
end
for _gfxij,U8I1 in ipairs(_tTuKY:GetDescendants())do
if U8I1:IsA((ei[8][850]))then return U8I1 end
end
return nil
end
if ei[6](ei[10][3])~=1013876950 then error(0xb144) end
local function haC(OVqTJ)
if ei[6](ei[10][4])~=2449279843 then error(0x6e8c) end
if not PWcN then return((0x0==0x1))end
local NyOt=xYLwO.Team
if not NyOt then return((2<1))end
return OVqTJ.Team==NyOt
end
if ei[6](ei[10][1])~=3432847829 then error(0xe2cd) end
local function fljtW(DdpHj)
if ei[6](ei[10][2])~=1916741140 then error(0xde19) end
if not bbTNp[DdpHj]then
bbTNp[DdpHj]={
Size=DdpHj.Size,Color=DdpHj.Color,
Transparency=DdpHj.Transparency,Shape=DdpHj.Shape,
Material=DdpHj.Material,CanCollide=DdpHj.CanCollide,
}
end
DdpHj.Size=Vector3.new(AUR,AUR,AUR)
DdpHj.Color=bR4j
if ei[6](ei[10][3])~=1013876950 then error(0x62fb) end
DdpHj.Transparency=_gEU
if ei[6](ei[10][4])~=2449279843 then error(0xfbce) end
DdpHj.Shape=Enum.PartType.Block
DdpHj.Material=Enum.Material.SmoothPlastic
DdpHj.CanCollide=((not(0x0==0x0)))
end
local function lrV1()
if(((2177*185+3)%28)==0x0)then end
local _lP9XR={}
for _OiW9,_reX in pairs(bbTNp)do
if _OiW9 and _OiW9.Parent then
_OiW9.Size=_reX.Size
_OiW9.Color=_reX.Color
_OiW9.Transparency=_reX.Transparency
_OiW9.Shape=_reX.Shape
if ei[6](ei[10][1])~=3432847829 then error(0xb5a1) end
_OiW9.Material=_reX.Material
if ei[6](ei[10][2])~=1916741140 then error(0xca12) end
_OiW9.CanCollide=_reX.CanCollide
end
table.insert(_lP9XR,_OiW9)
end
for _Bi3j0,HAs in ipairs(_lP9XR)do
bbTNp[HAs]=nil
end
end
if ei[6](ei[10][3])~=1013876950 then error(0xb3f7) end
_AODC.Heartbeat:Connect(function()
if not UFHu3 then return end
for _D4vyB,GeSlU in ipairs(giTo:GetPlayers())do
if GeSlU~=xYLwO and not haC(GeSlU)then
local wtz=GeSlU.Character
if wtz then
local jr9y=_rBGl6(wtz)
if jr9y then
fljtW(jr9y)
end
end
end
end
end)
local XLmHf=YigoX:Tab({Title=(ei[8][851]),Icon=(ei[8][852])})
if(((1462*1702+5)%34)>=0x22)then end
XLmHf:Slider({
Title=(ei[8][853]),
Desc=(ei[8][854]),
Step=(0x1f9-0x1f8),
Value={Min=(0x23-0x22),Max=(0x1d*0x2+0x8e),Default=AUR},
Callback=function(RrT9)
AUR=RrT9
for _bH9Us in pairs(bbTNp)do
if _bH9Us and _bH9Us.Parent then
_bH9Us.Size=Vector3.new(AUR,AUR,AUR)
end
end
end,
})
if ei[6](ei[10][4])~=2449279843 then error(0x1518) end
XLmHf:Toggle({
Title=(ei[8][855]),
Desc=(ei[8][856]),
Value=UFHu3,
Callback=function(QZF)
UFHu3=QZF
if not QZF then
lrV1()
end
end,
})
XLmHf:Toggle({
Title=(ei[8][857]),
Desc=(ei[8][858]),
Value=PWcN,
Callback=function(cQn)
PWcN=cQn
end,
})
XLmHf:Slider({
Title=(ei[8][859]),
Desc=(ei[8][860]),
Step=((1+0x37a)-0x37a),
Value={Min=(0x1da-0x1da),Max=((100+0x36a)-0x36a),Default=math.floor(_gEU*(0x190-0x12c))},
Callback=function(_nhJ)
_gEU=(ei[9])({7,1,12,1,15},{(0xe10-0xdac)},_nhJ)
for Vkbyb in pairs(bbTNp)do
if Vkbyb and Vkbyb.Parent then
Vkbyb.Transparency=_gEU
end
end
end,
})
XLmHf:Colorpicker({
Title=(ei[8][861]),
Desc=(ei[8][862]),
Default=bR4j,
Callback=function(qf0lg)
bR4j=qf0lg
for _eOocC in pairs(bbTNp)do
if _eOocC and _eOocC.Parent then
_eOocC.Color=bR4j
end
end
end,
})
if(((524*1112+1)%17)>=0x11)then end
local _H8XM=YigoX:Tab({
Title=(ei[8][863]),
Icon=(ei[8][864]),
})
local _H8XM=_H8XM:Section({Title=(ei[8][865]),Opened=((1<2))})
_H8XM:Toggle({
Title=(ei[8][866]),
Value=((not(0x0==0x0))),
Callback=function(Atq)
jAz=Atq
if jAz then
lcod5()
else
FnJl()
end
end,
})
_H8XM:Slider({
Title=(ei[8][867]),
Step=((1+0xfb)-0xfb),
Value={Min=(0x1fa-0x1f9),Max=(0x136-0x12c),Default=(0xa1-0x9f)},
Callback=function(dYtp)
_aME=dYtp
end,
})
_H8XM:Button({
Title=(ei[8][868]),
Callback=function()
QU0={}
end,
})
if(((181*3569+5)%51)==0x1)then end
_H8XM:Button({
Title=(ei[8][869]),
Callback=function()
if not jAz then
return
end
local Q0J=_BGsp:WaitForChild((ei[8][870]))
_oSWTJ(Q0J)
pcall(function()
for _gO6,_nyIgC in pairs(_X1Z:GetChildren())do
if _nyIgC:IsA((ei[8][871]))then
_oSWTJ(_nyIgC)
end
end
end)
end,
})
