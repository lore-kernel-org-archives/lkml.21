Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420385;
	b=Feo606XRRqyXxvR1nyOReGQQQMAgFMuYA/fj6t2NGmFXqB9tObpLK4GifDqEu+RH9tlP
	 uXQvtbv487y8JLqb5vCpO19XlZ8CfBUMWFUsVz8vfaB2IAhSbIPZkyNyDJKxMp5YzhLis
	 lltwHG/fHQEpUnChRiPfhfaf0rLtG40mT3uFtxWyh1spEUWzSxijaSWUzUaILKApYSHrk
	 XyV7HA+PZCphxf7nkFOdH47Vgh8QiV4QnIF7RI7YXYC4TcVGrOImboI9DCEbWjY9kDuxj
	 W3emxLRSi4al86ySO99aJr1DONeUJvfer5ooR2oLdmbseKsuv6fm9iW/yMDWMPI1wqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
	b=Nmbj7vvwEI+Sm15eAm+y6Qc/uikPdjZSpx1EzWyo2D+8tHbyuuCog14TnFcvLexUPjnt
	 6dHIb1v8tW51SY02jQ+f0G/Fe+ZDSuQAvTWaQDNvEvk1VEY3Y+VbB40hxum2Few2D9H/2
	 hw4JNUBzUW4vQ5vkQRBDl2TCDQCEGue9cKFaG7oh36nWJBm00tdPGw7d2SfBwNErxuIkS
	 d22+qEvlIw5YknYWUIIwki+GGLyo5e/4AteSGCw3KAvC0/Dzcp/vFonba8NS/Fs94owaV
	 QodshDPGuRk09VMtRDJ5iN/Hd1kk2ptzubVd5n5Fk1EPBjb8e2blXkhGN2wWGkmGIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mf/2Vyno";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KMWfZ/v5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1837A606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1837A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mf/2Vyno;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMWfZ/v5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9Rd3805332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=; b=Mf/2VynolSQDF6gE
	zkMxwLIwOptMQfcfV3UMKAg5QtpeEiBoBze/Zryj5++A4VM0yxnqIxfu+LGGtMEO
	QYTByRynwhRJZ+BuCCNekxka8ZEYoa8t+iaGWXcFeRvOyqLNm4Vs1PzP8zw+jmDX
	RvJPs2RaT8qgPyVezgPTEty1spyscCHdFugN5b3IcbLxZRJjzUhrd8MK9SkVU17A
	DdMY+MEHD9V1YdMJie/D6oiOArudBQjM5WALoHtU6qQXZS/yzDNUkS19PlpGEjQJ
	H2vb4J8xNoEvHPV1tWO2GAwrQfVwcMJvi0gBl9PrDnvZCz2RDLq7+JGhDxIvecjR
	X6yc8g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2cxd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:26:23 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so1353011cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420383; x=1798025183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=KMWfZ/v5Zf5PvTeKlPV83PlX70IzeUApR/LUuilMHrWC5aDiuTC4H8OEzsJqGqX3SZ
         JRopoMNWGEjB2u1pkUtVnGyvNmSUFgfZP0vwOfauu0MDiaGulCmh8QDCUPQ0hs3yHgGS
         PHR3E8jnGcn3/hDNw01wVdit+L3A6Qy747NiJYXg7AHOe9X4WEyhuJObthj3fkSHO9Un
         oqOu+fkqU8pyhhMK+jLE5UOjLcw51HpPxgDc62Mt5hy2Uf9ZDMwf1+qxr94CimGZmmOe
         q0SCBENd9RUWx+8hTAnVWj2stW24W61rDFHfbabMDY0l7221jajhJvVj07mQ7R69sV/7
         JqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420383; x=1798025183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=t8Xo4InEmeeMCvIXEm1Vvm2XwPpuzWuXhIusJf5X9AS0mkNu+WgwTCZvZKLQZ5lsKN
         JseQOug5O1WcSQ2WfLpOvcr25jnYhXwqQ/1dPeo7AEr/sJvYsstKvG9Ak3vPZrR+4Xuj
         ByTFM4lEd9qLAjvEHU7lRQyMauVwdrxyIU+eUL7cmzu3ErDE+H1LHZu2lv9EkEQliuj8
         vmI6NTBOiTqjJ2EiZCExTEYW0qAmodkVivLVWjjHhkxxInEqgtpfXQ1gpg0A8r5kKGPJ
         htYfg0HivnHIOCwUKKuJW3BO/ze2Cu4fAMJcoZnIPQdomT0t1daw3IdLb8gKb3aVoS23
         5pMg==
X-Forwarded-Encrypted: i=1; AL+hErFKu+GQCUfNG4AVkTeMOgvWolP8ij3U81fLosRqjNviKfvUwoNtEln2yYzv4+/TxLoaBvyRNaZbcXjpQcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4xaS4vu83I8ZYs05wNzs4Ryg5Zj3ox8SA30XWhXTPhfMbe/Z1
	4hwv70qEKAaGkRN6JYjPNOMlOX0+RRNRJmNDtrps+uafU1jO0whokGjoD+Bs6ylTeckCvfsCWGE
	9t6e2HbRG+XZhvKWUHRYCFZVgRaAzYxEOnaAyXTMCV92HZUDqljLoQR31ZRYCMQBsI90=
X-Gm-Gg: AZFdTZcU3egakBqraNTRmBrOFMs+Fb4q3g93+HrsL6yfrrJXi1Vdv2KzItAObepAjus
	GaZLd5ABkHXvLSgstKKl3BCi7KMzHVFUHgejd+Q/obcEcZp8Y5b/ZHEO4dXpjJg8xyJWYg+WMCw
	tVeFZJVOkoC+xOKV+aSLOKY2YGLcaZ/NBJjwoM0HG0B4enP8TbWNXmaDV4Q1b4Cxhfo2JNSXzPp
	Zj2dRbcVMw5Gj9qIYhKvj95DR4FAcBXnWcneIVhDXEeCmWr5tvLpaSuMZr6KDHKSwCk1RbmJXUA
	bz25SzbQWH2nQr6Khwv+/X7XWuqZxNR2nNBox7/XRR26LziFonpG8RCWjZR46our/9qg1CRnzKt
	wzSGr7EnnHvpLxLgmaG2GagjgoY4nYnxM08jGOhrrFigYEudqGUBzM6JuuWdFhmRXtag/pmhIoM
	SZiW9dUA==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40102181cf.3.1797420383280;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40101741cf.3.1797420382764;
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm68258966b.65.2026.12.16.03.26.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:20 -0800 (PST)
Message-ID: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:26:18 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22755f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SXPox4hB-qmAgDONS-MA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: _9K0r8mqv3kNW6SsrLtnuAb5Lt_q2em1
X-Proofpoint-GUID: _9K0r8mqv3kNW6SsrLtnuAb5Lt_q2em1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXxEI+ypD87PaL
 UVGhpnwX0OSiyP4jBiUpdGzu7P3K0z4qsSOHAhJs58F4WFMxab6ijpaPrSE4J014ak1AXlwpo9j
 IQ2ZfD5vY/XdFwgbS9ADe25PRbu1hj4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX/aLz4fi0+L8J
 e+baPhffMr22CpgRVukfTsVVZ4z8ZMq42dh8yX2suGwk222BYH27AC9ihux0Irl/7R3noW0ootf
 G1zWOsYTu/nKTyaqiUmnIM/r9J7vwqy/+Yd/GzLRPXxxBE1HhpCbdP3fj6sZBs8Twk+fYkNaNpM
 agJrSRjKZ9UuTlYkjCgwxrK9K1VXyJ2y3lAEI/VFoS1WmrEv+cXHlKt9X8Aj2cbQKcMp7NUXpqi
 kiSPjDxmdR9LL+QtEAomVi2QzhvQ3ybOqp/+u07tHkKm6KxRvBxPDOdaz4920Wp1KJA4i+eYpqR
 Rza7kcyhdkTipQ38c/1D7r2MYw45+a/Ithw8SxlpknRy4Pkg2VRnb97k7Mqc34Lkc437jF9caBv
 snXtWpSIrNL/cU3HfrsbermkM4GzFv28zHXLzBr8xzpX24+AhGQaLW8CgZ7XWUfiPw/ngH692pl
 tTlQClJn36A9SCJX0EQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>> supports, where the secure world owns the SMMU global register space
>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>> secured instances, while the GPU instance exposes its ID registers to
>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>
>>>> Add a non-secure programming mode, derived from the downstream
>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>> program the global space at runtime resume instead of calling into TZ:
>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>> the downstream terminate model). The stream ID map is per-instance
>>>> configuration data since it is not discoverable from the hardware; the
>>>> SMR index allocation keeps ASID == context bank index, which this
>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>> requests to the L2 slave port, as the downstream driver does for every
>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>> driver never needed to touch it before.
>>>
>>> At this point, would it make more sense to retrofit this atop
>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>
>> I'll take a look.
> 
> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> depending on the firmware. But, I guess, if we ever get to that point,
> we can let the board select the "hardware" compat string.

Can you share some more details on the "either" point? Does that
depends on the SoC? Or maybe on revision?

Konrad
