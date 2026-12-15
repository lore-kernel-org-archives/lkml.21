Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341861;
	b=YIYngLZtAfKygQ2scFhd/Xyk1s7TZd/te8X2/P210YKurEeuNOdGXNYq1vc+FRlC/M6P
	 VTR+mi0DvGYAdkCYvk6N4vQNh/cphg32FvQvoVDGVwGG9eLZmzErBbbVnmDRMySwG5oox
	 QIIp9zG1q0fuofcx5NJK/N09AJlPLBYfQAjYZAY0j5nhcQ6bS5FTTbGIT1XidKw3fATJP
	 DKRi1ywoXlgXndz9ZWNzbI4sUZy0pVC+vdhmRcjpVmyOxj2BY+xGXUCSAfg3YjjxY4mMn
	 xVs2oJjBfQ5RBiYVx7/opFv2Bffx2sdsCL4n097v9wXmplQ5xelRBHj0C0tOBHkPJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
	b=4iuNaoT/SxThE2RzFrIgNPOz/5N6JNA3k814ReVsSstbGjqgHgQYSeoyRHsalz2vfSYx
	 IgnsUP2ssNoVkHPzxpEezcX0wtrDTLxSX66+L9XD6rA8TB+ly8XHZzc89w+C2ssWACso+
	 wEmap8rl06EJQTIDW/I9v/MzXUC03sTAIhu5/Ou0Aehkb1iomFiWSMAsqzMHRKtWycvQ1
	 ihF5ksHny6J9HSr8l7fggdPdsecGswTCKa87Qy6Po0hjPqPxMvOshqY+WX2L80I8n2pEw
	 zCpaA+qC60MJaLRoaTJ7rIFN8+MQbwZHklgxbudypwSLUq6/IwAYaowBTKNb0DEN7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JupE3IY2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N6EITr73;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D86B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D86B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JupE3IY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N6EITr73
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZDG1263495
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=; b=JupE3IY2Uw3TLQBA
	AYPwfhJZVjWL/lGlhCvFefanh36iWcbmunI33p5ZDstsJTgZI6tAtSpeHP1W2ADn
	DJmHU70h4OHm1Vo+1Gni2gST9H/rD+6XmZmlQhV04ezYLv8bVic/+MMwfz8sggvr
	RyoR2pMN6u5tEPFSJkPrnM6JvAtT6CAosKKOPu1IpNqzYVx4oZDgzaHVLAIos/IT
	fly0Zk4UShEZi7lxpnPP2TsK2bf4lbz3wmyDuA7dSMKx4LuwyJo+DJa46sbmJKIL
	SqG7rxppejlN3uhQtnn3yKNMhvRCE4xy5B8jKLV8aoOPPsgT2vipoi1PeAj7F9aB
	+Qwmwg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3237-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so28774e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341859; x=1797946659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
        b=N6EITr73JGPmvB71UruZEQELS1zSQTgvnfscykJqdAnE7eGL4ZqkD9h860gh5LoQKP
         SKvlQVn09jNdErDNfYJC39Ld+DR/7CP4qvs+zG8U7hqHUr1YsrBWNNlijy788iaepsfk
         UACEepSJQ9o0Zr1NiFGBOB6X3kg/s0rTfToDufjkIXalXP5ICuJEqJzV759Uvo7dFIwE
         FBNhAH36laNX0UAIlfdWoU8IWWeg6i45oSpuMwgaWW605ZhQc1N3bs27f3I+z4XMnt1C
         0k3tQxiE468Ms1zyHEg8CydHJdJl+wFK3LLCLg8lungo1S3COFPi1mNAWU9qc4dr/g9g
         Uqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341859; x=1797946659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
        b=azyqL2qaW32tm/yDvYamw7rwzYgRayitRx3Up+HoerAoogF5QPNrAzLwqrG9xe5Odi
         C+3MhodTG8aak4iQsIQ2hZFSlvLq9V6h4EIqFi80HerVz8QbzLwVk3q/4z04z5DCkRWS
         pVUusIFSoD5odUTAJb+Qj50bxrEeT5AlyRNShurlzXNKIxEr4bab/0yxIjIQp7avISZs
         OUGdjDbbWcAR2vleAcJWfbT4s+fhcO5BkGaczrogFZqwsxblPGwZbLZw5o/fNtvkY9Wu
         F5wF8ZR96LAJ6E4tTRMHG2URbE5eAFxqVMwybfRa7LuVgQc3DV27XV2QaHSRCdduIdee
         zfcw==
X-Gm-Message-State: AB4q+uEU1Rxf84IBpWpBd/BnUyqMVBxxPbI6VDwD1VWOlRyq1ygAPTuo
	pItrZMOarPv/jFf2WbeZSm0z2HQ85NXvzpdMUrmP4zW7YX/gO3d9QTnqatfhnym/T6Ei7M16uIG
	0+bzGsUoSGoOAIbIWNT65LLVPAIPLYusKHPuXZaRXMyIUsrOfPDklLVIqrt5wRVXmNGE=
X-Gm-Gg: AZFdTZcvS+KbqwdLDlSAZ4564Eo67pVw5WgV9LP/LveXHL5/FtSwpEFAQt+QjXZW7DU
	kzJrkDpT3RjwEbxN+LPn9CpZngUA3VkkyVIE0vAoaN3tgenhvWbr1rmF+fXcu3EOuYS6d0W5Atz
	xlVQZyeRV0vjcQ5yLm3mDREcHpAsh3NMdWM+FTB7Z/rU75zRyoCO28+OMSOtWOGuVAo9DbcC0bN
	vNImBCBYgkQqNrkQeLfND0fK2rl1SDUQus+wpRxZc5eyw38FycZf0cGRFuzH7WCOlhqkgcEfiBG
	gQhD+mmATvUJQvilAZaNtwzvLW3fJt6NEy+k2E4Vt8iq/tH2dcoCmOzVJYIZSa6SZZ66u6ClIXR
	iPS7xWuArqwsowPvjdAINdx7CO4fuKBGUnyNU7U2taujJZli9GsqaEsUKAwcXOVejznjGnWI=
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr535496137.2.1797341859325;
        Tue, 15 Dec 2026 05:37:39 -0800 (PST)
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr535491137.2.1797341858853;
        Tue, 15 Dec 2026 05:37:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b2b8sm485130e87.73.2026.12.15.05.37.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:37:38 -0800 (PST)
Message-ID: <10b1d1d1-60e1-4c84-bed0-b3162418e394@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:37:36 +0100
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
Subject: Re: [PATCH v3 1/2] mmc: sdhci-msm: Disable clocks before dropping the
 performance vote
To: shyckless@gmail.com, ulfh@kernel.org, adrian.hunter@intel.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, andersson@kernel.org
References: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
 <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2142a4 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=CLz0VULpiewQhH2b5VAA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: 6PvkDqPfZvsfLuX1_98uvIF9YafhlT5S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX9LNI/NMGFlLv
 oOc/y6m8pSmFTG2lG+G8eZM7FCFDhVnpWXoyBHdx2cz99v7ZljAUWz8ZxgwuMI9ETW4AF3xPC+C
 0uj8ZRQMuIymkiwVYltJKwh0DGZ0znhb4KjLeSNKF9WTv++hwFvTUOd3OXhyGrCeN7ujqroCRaE
 /GBtJHLtp9zifLhCKkgpSWPceeUZRU2QVl9LIA4WZ6Q3DtupcdFr8DjXJY3E1xmq/rLLFAW50xx
 L1cGNEAwVqaKcK6E4J5GSPgzh0JuVn0mMdLRBAWs6R6fq18Y+pobifQoY5vxgznzgEJAUE6sDhv
 CaQup0kdr9/Qab0fBTLjpGbvTt6JuHSsaebUoKr0xmR8CW0wOsATFzrMmZoXKW11ZbKg6opatxM
 A3BKYNCK7uncUCjvx6H4yXOmgVXZEANQyJF88pGz3yFqlPZNbvNfkoVpJBT4POi1hcwbCjCYJ1j
 zieYjteuXVK+5VARBKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX3J6Jrm0yyTn2
 JxYvk/tpVI+/wWEDFDmDFaBsiBqtJHPgZJTuZTv5KQn0iWybKoFQ60f/I1jDZ+K+cA/AbS5zTyj
 pctUwew3tXU5hT3ub+fn2Q6zYD/pZnI=
X-Proofpoint-ORIG-GUID: 6PvkDqPfZvsfLuX1_98uvIF9YafhlT5S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On 12/15/26 12:10 PM, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_suspend() calls dev_pm_opp_set_rate(dev, 0) and then
> disables the bulk clocks. Despite its name, dev_pm_opp_set_rate() with a
> rate of 0 does not touch the clock. It only drops the performance vote,
> so the core clock keeps running without the vote until it is disabled.
> 
> Disable the clocks first and then drop the vote. Use
> dev_pm_opp_set_opp(dev, NULL) for that, because it does the same and
> makes clear that only the vote is dropped.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
