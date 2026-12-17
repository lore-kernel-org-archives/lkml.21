Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528507;
	b=l9XiCfwH0d5U84RLBUb6XFjEhSYVFr4bGPpKDLSl03GFFdlPOY1u2vThFnMcMKP4yN0s
	 +fPfXF72kGhlYGwxqedAjqe8HW50NxPAhhWwalEJ0gR+uLC/npRHhgI7HisnkrIG40NPl
	 WF2yrGd6y3EKfMZSDYmE1GkHB9srcIydolAzawGj6HhsbRexZYcmz/nX6coY1yd4G/Swc
	 EfEX3k7iCNvdX/26jY8KNIsI2l/aWczF5tjkz2xprk7V7H7iemQOnSzQHSl8cgWq5Aulv
	 6syLoIFyZ1I7y/vggW8nlCXDVT55DgFcHU3LX1m54h6o2sTigQC/sifwJV2Sf9Mn8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YLS/lhhW5CCCAThzoIDPAp9okBiNENf+wC2iie7vt9Y=;
	b=pvGvyN8qPPQa0COr77s+IVZ9XwAGptykm89EsARONfXcaPMwCXcRsyyfxRJUH4LM7XKq
	 YfH25DZAK3Bqhp9L5fchujwdra44TbyyVrPNviDsixoPwmAIIAJhuIg/AYN6JQghRepoC
	 VXcqkay9YCtvdDa0ae1cSnUl/6f2OK8d+YnYHkw0WCiftR4FzBlpNUm5/sHP1+jGLDXC6
	 4WSJgQNtE4VfXF+m5VdRTpHmgwKchu9ZQGPrfuGFCK7+M15gVgZd3XvNkb6fwtRCMA5Xe
	 zBRAq1ozioxJw0eNuz9YiC7knqeUWcrFCHDUpAlhMC2jg7Mq9bzH9EPe3vQGWk3z2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6K7UnDZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XrtiQa5V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB77C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB77C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6K7UnDZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XrtiQa5V
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8O643696390
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:28:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YLS/lhhW5CCCAThzoIDPAp9o
	kBiNENf+wC2iie7vt9Y=; b=c6K7UnDZV8HTWSWz+UEdRn/ARK2FYV/XhRpdIpjJ
	UCwFkA7K229A0AU++v2OqIRWEiaTeT5sGJCE1SWpXiLRAz5fTigH3ElcQiLtfssO
	o1obqEAPmquqp4aDGZUZ5x+sGpMKunLRp/o52Z73SoMiMtsY2JVM8WBDrl4xWRg+
	YGc1b7OEy2yX6Ho6P9+A6UxE9D+OeyS+dNKq2Uiz2sdElL7nwASMa6Yrt3o1qitz
	91grQ30k+vTIJo6wSQvhGyrKyFKS1Unu+7Jqs2YwJEqkWLcHrK+KSwrQyartPL6y
	SIp9j2TEGnAmle3zbXK/LdffwS4FyohEZ+vn22OY/eLgWg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrsdt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:28:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c92342b0dso143317485a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528505; x=1798133305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YLS/lhhW5CCCAThzoIDPAp9okBiNENf+wC2iie7vt9Y=;
        b=XrtiQa5VwZUxS3E6xWhEOYq6UymBAdArjC4sXHqRYVUcTtvWUlLyBSxWWsR4m4WnGg
         PKXonlFeMxxOnz2sHxwoIjSlwjp0rJGURDi90WQPX8z8PjCAOy6VX6DV0KGdtnOzX73U
         HgwYJ9+uWepJSAeJEQo+yj5vsDnySYIs0Bei4hMZSuejOyXv9tXyGhqMhklpXDuVPvNB
         oyaxwXf6ZbjzCK0LfNoXKHgB2Yy2gH9X6QYzLMBnKVhg95usX7+xxQ9KKEPGvSLR3HMm
         cYOMtulUEIA4jxVCF0lOVAE8ROqhuyrYtH6gnkgSx1ytQTz9oT4SzPlPRlWRfOl+a8Xo
         8Y3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528505; x=1798133305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLS/lhhW5CCCAThzoIDPAp9okBiNENf+wC2iie7vt9Y=;
        b=2JzduEVd15GuAVUToR6jWJkQ9wG4J/701b+VErbMeRHClwEqTy7mnnUgHqN5uw+7uB
         PbxPbr8vXfj9HLfy9LdTgRDX5s2tA4GI2qzVcuJsISEyelOICfPNFfaUBftZmEYriDHF
         HtpD/ANvBGt2U+XsNJeABiiasNfm3hWfzxJV/LHSP1CZ+8YR2jiOPFwzitql1XRUu4tJ
         1P94W5fVwq565xIa+BXeqQV531izsYD/JJtBEK13u+4ZdPbUV7Jn6+FIMxmTX5G9GMKF
         rLDMWA6XoFHPohvXQdBH7cM3+gCj3NyZyK+QCX1HF/RkZ73mIw01a8dkUIecaDKtOpFe
         8hnQ==
X-Forwarded-Encrypted: i=1; AL+hErEqO2mQONbUuJS5clm7voIGmtf1s+G4XihwlzkNkaWZ8XpstF2Ya1/bbQcyW1IHL2frmydQm9bOh2COngs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYc2RCAE2Bt5UkCIoySWyigZEDfZ7aOTSq3NIQzcFEnBpb8LN7
	fYnxzSM53c7ZvyEn2MMik+P5fTtdDQb/quaLGLpzxLtNgSgiYyVUS2usYWDRhpLcipq1SEhemPh
	Txih8Fr5/8wt4JUDyMiIf2VGp8LcvJxTMHhMS/mLb2vWlsUAtWygzzCQBsEobYyMZB2w=
X-Gm-Gg: AZFdTZeU37coHcTlbjxX3UoQ0A3XcywrOV1fSnnEJkznEUxlqYMlReefL6sPI6f3AHH
	k9cArcnPJIbueiDPeW4Z43jLrC+5nX8hOHbiTYhd2XmFf61UBbLQziQ8/1+denvhLxngWAQw0EG
	zvv3qqdbaIQ3MVPa1ikibUIqy6brbuY2MGqTvwEFliUCqunEuknxT/n9Ix4w2xE5/y34ScS28GH
	eIFwnlwDveBWwkZrA5J5+sw26CxWOHtUrf2KYJhw0YEhg+tWVJWRI8ZQykUlkPww9MYuxhu8X3I
	Lfg+ok+klBpABVBjxZEFaCbxZdWrLVa1w9WvoYQNNf/NTSmBbfA9IhJQeJdPJqXKkMy2clczEgE
	4ura839hElGon/qJOItoZfATpBuxSLBCsmG9I2MXuWHHlT1RlTPnpyaigcfYfhdT1HKszDoyUVS
	1rT7HMkwVbkd9ldIa3w87B8F6V25oxb9eS4i/O6RGXEOdthABsvKL2phUpk41uDabUroUZtXQc
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-94f1ae81bfamr419691685a.77.1797528504730;
        Thu, 17 Dec 2026 09:28:24 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-94f1ae81bfamr419683585a.77.1797528504014;
        Thu, 17 Dec 2026 09:28:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bbe788d20dsm3846271fa.37.2026.12.17.09.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:28:22 -0800 (PST)
Date: Thu, 17 Dec 2026 19:28:21 +0200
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
Message-ID: <4ltlsubyavnbreqsmh3lhzcvuc2udeealjalvtzbzeo233tgl5@aia4eraqz2xv>
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
 <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
 <77f63f15-922f-4506-932e-b8e1ece00ece@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <77f63f15-922f-4506-932e-b8e1ece00ece@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX2VpOgMpXo3KX
 uFQyOJR3n0yxrUSW8orDyJH8WnxNxaexI/ZXT2fg3kh3JHgr4LY6ULbFb7pMiZV1wG+ChvlIPpW
 hOpA13qCluLynP1JZlJ+Ff9l95h9UnM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXyX65CHbzZF0w
 COYkBGMqqDV+WBntssq0pp1Ql3kQLIYanNTpmEY+coZR980Ar70YKWttRYcji+fGIu3v6tLkymu
 NkDJ/K9dW+5BWxqgHIhdMSkj7+/+hXHEvunHXylP0Xm9SugvdBLOxL7ibyr+spdBrXuWAzPDrqj
 Bh42Fa8UtleZMhPx/IIg+6S6Ek9Cu7MVUPlmOY7iYbxuGZMhGKRKcsUESWnCHGjKd0lKYvB9qVF
 x5upGoEEuEv0kNCO+OBZmApGr7WYh2v5U6OFIGEad8wSbNiLEuaousfkOJZiBfEf1WDuLm3jeON
 tYjbZuUc2kg+Pg7bQ1FZb5umL0c25phJthcKhNOhsB0XZSY07B0BdjGG2Eva9nXa+x2Ulb9C/db
 LKRpyJtNIhbW9w4LBEMBh8rjaIWNasCK8UCav6p4lHLZ+N5yX2X4dsGhhV7ZdveWUaJ3NJF4lOQ
 VuKNKFJH19YH34KKwOg==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b241bb9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=ksxQWNrZAAAA:8
 a=o9bofDduIP7qMvsYmNEA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: aGGA6njx9Km4ST5jLyrzgdEYHp_BCpto
X-Proofpoint-ORIG-GUID: aGGA6njx9Km4ST5jLyrzgdEYHp_BCpto
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170069

On Thu, Dec 17, 2026 at 12:09:07PM +0100, Konrad Dybcio wrote:
> On 12/17/26 11:56 AM, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
> >> On 12/10/26 3:40 PM, Xilin Wu wrote:
> >>> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
> >>>> On 11/27/26 9:31 AM, Xilin Wu wrote:
> >>>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
> >>>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
> >>>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
> >>>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
> >>>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
> >>>>>>> non-secure SMMU global fault during video decode.
> >>>>>>>
> >>>>>>> This was observed while decoding H.264, where the faulting address fell
> >>>>>>> inside a DPB buffer mapped for the Iris device.
> >>>>>>>
> >>>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
> >>>>>>> the SMMU.
> >>>>>>>
> >>>>>>> Note that the issue was observed using Gen2 HFI firmware.
> >>>>>>>
> >>>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
> >>>>>>> ---
> 
> [...]
> 
> >> And given Dmitry's semi-recent advancements in gen1 firmware feature
> >> parity, I think we may just drop venus support for newer-than-sdm845
> >> in a cycle or two.
> > 
> > I have this patch ready, but I was a bit reluctant to post it. Maybe I
> > should, listing the recent iris fixup series as a dependency.
> 
> Let's slow down with new platform submisions until we can fix the
> iommu dependency..

It's not a new platform submission. It's dropping of the on-par
platforms from Venus, as promised before Iris was accepted.

The IOVA ranges affects both Iris and Venus. I'm not sure, which IOMMU
dependency do you mean here.

> 
> >> Perhaps someone with enough tokens would be interested to move that
> >> needle even further back one day (+David?)
> > 
> > I have SC7180 working with Iris (patches pending, sorry, I'll try to get
> > them posted soon). SDM845 uses the same IP core, but in a different
> > configuration: it's a dual-core arch. I'd like to get Glymur landed
> > first (it's also a dual-core system and it neatly reworks Iris core
> > parts).
> 
> Great, thanks
> 
> Konrad

-- 
With best wishes
Dmitry
