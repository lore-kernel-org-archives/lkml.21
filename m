Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504982;
	b=f9zo68C3tmzrwReSBNHci2idB7zIzaasYWtsufVBpQXqGkXQCEMp7J94thTmXl7upQ4F
	 Rp1uTrJiEVMV/RpxINVc+9yXAddGVWL16BOmwlCVNwfOurQKcFREQ91XSDAi6iaRjZFwr
	 AcBzlKr+TaIBE3uQQ3966aBFWnis3vIImYMCYjK1It3doC+fMHDMaMi6tgzeEAKGtbTbj
	 PTqwTFtcEykCQNtNS82B7wFZNnyKhnWqZf8CR/ocecDYgUIebss2v+WJJKWruTM1KkK6o
	 Ct3554LAe4YDmVHbT3I3FrMEmhUvSWxjY7KI5co5URtWRKd/wMxYUA8sKPr35T7S3Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
	b=l9Ee7N3RbjKVMJeQDoY2FhpJzI8vudbOjhpdNw9W4KUZN+k8LXkLASpTZ2Pwn7zXAKiE
	 JSP3qRolkO7cz/MfvXzQSfx9ACtV17iI8dKb/IZaNMufgXUDHg9DhB5JjH2+DqgHG1rIN
	 iSuKO5xgU8AB+U7YwSI2g1qYUJa0rC+FqHTJA0HSN5KjZp0cXBPaMDQMdiUcafuTrjW6a
	 QbHgn0Sdo/bfgEnEgcvk5cR/A5iqbj8e+duUbuCIUoQHv9vGVZOhzUR/qStYOVSc4+lJM
	 NhDgEx2ny3dhIoJL3jdm53d5s7osBdc9DyNly49ZVC1ZmaxratPmVNSyYVJZfWyXIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2PEScOY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpAn2gy2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F25606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2PEScOY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpAn2gy2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoIXX310264
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=; b=f2PEScOYJ4cekoeq
	iNPXiPY9EWSyzZ6QDf63apA/4DSlDCZfZxf7FS7QDb7VhYhX46exPrxsalRE6ewm
	ViIj0IZACsN8DrD9VF9gr4mOpQVyYAFm5RyrWx4VvN/ct6F1Y/xwES3KqzZUaDC8
	3bXgbfJLcTMjHWQAffqSXVcY3Tz4JSaF5KrnI8mnYWOHY8zCbST8Stl/HcnkS1sm
	2XFDIcz3E/7pN3Z+jYqeIGyrtjB2+nTHx57N6bRKJS9t1BFtr+ct+s1i36l7vNS0
	REQTsO8Q/7Rnc/qP2o+nGO5/tfQRXW1JNnhhpPaV1TjLM1YJtBzLaiwy2gS9iArb
	WAHimQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr47d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c92342b0dso94039585a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504980; x=1798109780; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
        b=FpAn2gy2CSPmFIirQUH/MACQu6G9SjqO2ns+D2yKGoBi8OKjdxkL6UQs46+UyPs/r8
         Kl4c/fyXMJs6Cn8ZrYxUwq7pyaeAuuc7Fb2UYI/adCT66G+UJG1jI+0ZtcVUuTDokL2C
         FHjPhJzBR35JznYfKAuAu8Wnc7Vp0pBDoZqcc8YBgLy3ePqfqoBRzGfr/Or65ry2aVO7
         hT+naNDicZIMKSy5RrsZfQzmZ25wzcnpG5lMPFF/k7WhNgMFeDZ2xNPp6fjpxvS2K41U
         QhWSkah5ohzoylSgi4DbbleeHRpp3PnKSeJio4Lv+Dj6bJzwRjH+D5flvpzQIJvFRdk2
         gDOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504980; x=1798109780;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
        b=D0yL+plU0UlsjotwRFsBTvp6qgGs0YK3InYJiZexupNhSOJQh89VW1ALKeYM6GDKPd
         b8MiMyMcA01ZaABrhTfZQBN7ZnFERUvOCCosYHC37jdLT/MzLXt/mxh2bJtqT8zkfurB
         n/tGGXQaSCYSqqVXWaF+5gOousJ+ofd4POZUuJpoZOnNVaseKmrIhDY6SZdaBoIOn4qO
         dMVDyZnFRSY8L04Rcva4L/IAxSxQLJ5+hdPY92/jQe4697c9UJSLaazSxsBEXpJGpYKl
         /74LkjUbjQKHctJQMyKZ6OgXiY5i+scPpHDzcnlTTCIt+isZOspFYmc2Fidk4W6oJapo
         if0A==
X-Forwarded-Encrypted: i=1; AL+hErH0CYw3g55c9xHr6eQXvqgD1s2yDleCJaNtZLYOCI+SEjBr6acB6IDmP3rG4W9sXPDGYKEamVqyy8smyjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEegWrd7nVB3jykgvzKM9ykfPQzELpQSemx4AHREofWXPz2jNt+
	v/nU2PIgo0s99pS1ZTBmT2fRnko1UQUbF58kHWHCNWmMkl31FkFQzXfp4A6osyTvzMcRpizxHyd
	Va3UAYm98zRuJ0qDBjoLqgBxmd3AUfRwqYlQFvwU/eCx5x/dfsU3I3za7EtVHGtArqPU=
X-Gm-Gg: AZFdTZecjGEFB4zhj1iWfIvPUJxxrCXOR5QMd/Ua1CzjYortQDvOsGKO5MmAUwhtuK6
	ynfO624tKdqDGHztCEm2Ur8gjQxSVwBfhiWMxmFM+rxN1bjiPqesxnmEPjsUuKUseAVKqHwV2co
	WWvIcjdfe9lIMPC2d4+yFFSt0O8+0sH0+kL/Mx8erjODeHdMTuheiRFKIZGH+vdSBPRHT14Sx0n
	z1aXjMqsg30QjP7f3lnsj3Ux5Bn6oJD25KaOYlxU1hqnihQ31TagPxiCr03th/HhWeYUgyhyoxm
	ix91AV/F+st4KJvPZRDb3DyE1C/k5OI+tM+qmwcfg+w7NzEHjRoGn4I8OX2ssp+YrW8qmb0yxKk
	7jHAuBdx/VV9RU4Rn1xcDF8xBN3BISTFep7EjWHT26RwfTPmI6PExb6IvgUOb1NCI/Xs5E+oVpS
	kLqu8M3LBiyZS+zBzUG04WxEsdVwg1ITES06462ml3pjQeHRIOfpODccC89MimVOn8hQsTStnU
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr217291085a.31.1797504979599;
        Thu, 17 Dec 2026 02:56:19 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr217286185a.31.1797504978799;
        Thu, 17 Dec 2026 02:56:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027211bsm1723094e87.7.2026.12.17.02.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:17 -0800 (PST)
Date: Thu, 17 Dec 2026 12:56:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
Message-ID: <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXw4NY+ribV/8x
 VRLbwfbZcBCFOT/DyA9wZXFmIG7oahPK7mr7HZZ5WzY2obP0BO1i2HIfOjIP5MS4JoY6ikvI0ku
 +vSF7p/3aXJGwkirYR5ulRsDNzrOhDk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyScNKbjQyhFa
 wRC04m+NWMd12SV73Ywzo/DSA+Ih9JggUe2IKVSaQoXeQM5HNOkE6a0SwLrST6/V6UW5Jb9OBNy
 JOduLpNfVuXSgr3ZkjKQ4trFGFAPSNnTqHd0G2e5jJUU80frHNzLa++O0FjJD23rZkdc+YNwQC3
 AdnNNuZUPeHcCQ5h5ADUrbfeaSLgy+HQmkINLGqJBsOM1YLm2lwk5nWoU314v/RFhltrpoJo5ur
 MLieRYuIIxfrEx4FtJAXo7n3X9/aqNOpfct3K75oAq1u3l3xRGLu14uIQ6fcGTveM3xn//SK+OM
 GmTM4BwwSrAM2inhxKhMCcsHpnSTHuSeqUltSM2BVMzEpJ3EeRUjbPFVvxH726X2fvZLDVc0GK5
 IFMl76kWrNrC4LYeZrgj3qFcnrEUIswlxtQc4EFXIJl0cP5Iu627D+3cBkBQ3YvO7+uud4emnWE
 XR3iPdG2uTfTZ5Dg+0g==
X-Proofpoint-GUID: jk_TX5OJKZFgwIoGvEvSjAn33DRDuGui
X-Proofpoint-ORIG-GUID: jk_TX5OJKZFgwIoGvEvSjAn33DRDuGui
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23bfd4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=gFoAmCiibiKDjgLcfaUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
> On 12/10/26 3:40 PM, Xilin Wu wrote:
> > On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
> >> On 11/27/26 9:31 AM, Xilin Wu wrote:
> >>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
> >>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
> >>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
> >>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
> >>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
> >>>>> non-secure SMMU global fault during video decode.
> >>>>>
> >>>>> This was observed while decoding H.264, where the faulting address fell
> >>>>> inside a DPB buffer mapped for the Iris device.
> >>>>>
> >>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
> >>>>> the SMMU.
> >>>>>
> >>>>> Note that the issue was observed using Gen2 HFI firmware.
> >>>>>
> >>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
> >>>>> ---
> >>>>
> >>>> Any chance you're running into this?
> >>>>
> >>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
> >>>>
> >>>> Konrad
> >>>
> >>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
> >>>
> >>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
> >>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
> >>>
> >>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.

This should be a part of the commit message.

> >>
> >> 0x2a00 is the video non-protected stream
> >> 0x2a07 is the video non-protected pixel stream
> >>
> >> I believe the subnodes patch will solve your issue too (and also
> >> guard against the iova limitations)
> >>
> > 
> > You are right. I tried it on top of v7: with 0x2a00 in a non-pixel subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no longer resets.
> > 
> > One question before I send it: SC8280XP still has the "qcom,sm8250-venus" fallback, and Venus binds it when Iris is not enabled. Venus does not handle the subnodes, so it would lose its IOMMU. Is it OK to convert SC8280XP now (and drop the flat-list v2), or should it wait until it is moved off Venus, as the v7 cover letter suggests for VPU2x?

Venus can't work with HFI Gen2, so I guess, it doesn't apply here.
However... You can't just bump the iommus or add a subnode, it should
come together with the DT schema change and explanation why it's okay to
perform those changes.

> I think we should do something like
> 
> 0016f9cbcf87 ("media: venus: skip QCM2290 if Iris driver is enabled")

It's already there.

> And given Dmitry's semi-recent advancements in gen1 firmware feature
> parity, I think we may just drop venus support for newer-than-sdm845
> in a cycle or two.

I have this patch ready, but I was a bit reluctant to post it. Maybe I
should, listing the recent iris fixup series as a dependency.

> Perhaps someone with enough tokens would be interested to move that
> needle even further back one day (+David?)

I have SC7180 working with Iris (patches pending, sorry, I'll try to get
them posted soon). SDM845 uses the same IP core, but in a different
configuration: it's a dual-core arch. I'd like to get Glymur landed
first (it's also a dual-core system and it neatly reworks Iris core
parts).

-- 
With best wishes
Dmitry
