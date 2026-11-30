Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032301;
	b=YTyXR+40o2mUmqVddBPjNigpseHJrYNnTdZfM6tJ5GQj9y+4rVXtsilTNkyeunnYbgBJ
	 gMWWICVyCVCVKFf0t4GEWxgNHaBQ0DGEwNILbNXZMA9jaJ2Vz+6IFOze9nh81hZ6v6mJ/
	 yNb9g9I1YAFRUqy8exRJfQbHNzZwBMNejOHsNgj/+5MzoQTwqTdnnaC8VNSBknd+DRo3h
	 J0rRwRkpvtGkztcyTe9xPXH9ZHyfGWeq5v/GW59wnkumKDjT0tu1lfslS15Go0Vx7VStT
	 pMArgmnJGUxqbOPf9NSdQ4T0RwuVq5uZQ+Bb6DdACZm6bB5ZPm357xd/010MX7mClzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
	b=lz10nzh5bREtxQ5M+TBcNLRZX9oNoLizrSnniRfd4asypMihuLFCGz87Sl9X1EFcMW+K
	 c8fDtC2ADN6MOaS4piJdwv8dhR18QxivePrormJoFfrCnLpXSCopvVBEhma4q0IVMgiyP
	 6iwlBiBwfXLvqJvyi8JJFmNEJJkOo7SqyUxzzONYcAK+ifGt+Xc1Q5x+rJrc1Thzh3D8A
	 PpfXChPiAObhOR6vrB4K6NCssixsj+wZvH+qHuG3qfFfR9x7Qrq59gP0Bm+hC1wtj8nhM
	 QO8MBNc501A7pxQzoL+fDDoPf88mI4bVZnZ+9VSjodDXZmF5F3VjeGVfPevVuTefY6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrLPG20d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DE2606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DE2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrLPG20d
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Nr3018017
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=; b=LwkAD5tDIhkpvi4h
	wvfxEefBUihk8ci/75IE4XwDJIi38ZHp+60Qb0Lbk1g/TdBEFNSBrpmIF51b/tva
	V6nIWB4nnBWRVcjFNIw/0rsOwCcGvxNlyrhlsL+hzrOu/au2oXJTTXnexjCGC+dT
	o7vfMOZ42D3TK7unnDKuIYFf2bT0a74ysPhDc3182t0YqK7E8tvPiKIjBdd0ktnk
	JAOoW5L3VwddkEci+BCqoGLpu0mvee7KoWC2Z5hMtSVpiYj5sR0K4vXFRyhOXzkJ
	dmlVr+dRU2hAdhsGgs/9KtbQu9tsyTJWW4EYgxAJBruwfRWE258HA37u8S9RriYl
	Y2sZOA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph23m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23361531cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032299; x=1796637099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=RrLPG20dhWwRFfJ0FI6VGhTOstsHwTqp+xaCN2kxdGX2lu5u5TdQeDsp8FTsCelBZg
         FDWzGeczts7WPfPH3vBuKmFRBEXwt7m1rzoCFH/r3Ioe/I8HUt9VusSCMF0KKpLbvl9L
         /xpaUVZCjomumgZqNITriXeZCjSI0XosEaYaK64PCKDrAD8tREJisSjVCAHkQ1JXMf+a
         k3w7OAdNBHRG4atNRwWoGUJxpPAFRtcfQhdzp9ZBFOrycXpSGeo7bdwOy7swgrTT4IMQ
         WOcsR1fjZJw28o0+vm6wVLHYsOn60FBaqPoFrojRTLvnlc0cJ7Zc2aR4KQtrhDl4K7ZT
         LGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032299; x=1796637099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=NezlsCvLpRYDu+2VDZuT9mZqDkbza3JmNlsiLv+VXZm1hfi635K7n+8DywyLML7Ski
         ZSp37xl22MYcPWXOJfnE6cw+62lQKH0f5nQdAdjdy3pJ9YP10txonqJ5ue2kdJj0gql5
         98Q1T1QHdYf+ylDI0pPudg8Mn+GTdzcAef0p8HdNqdPkB4qmNwg+5CrYRDImznOry7NQ
         UGynnvOKH4aMU2fBkemifC3ehenaPFz7dHw9suMcSX1taAF7vCGQVqrzHDyd/+VGnQd8
         LvsYhrCm8onSHciRq5Q0CVJWhuWrWNieEoznfLO8R1+6oxo1u3T7//u4AlkNyP5QJ6uX
         wfcg==
X-Forwarded-Encrypted: i=1; AL+hErHPbZY6uaEZGLO528johwKZd2umA2v5rsOvCyZOjQjJrw1vXTijxD3arUHxsT2NCgtLZQ1m8YUAYbIL+4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kSbjv1xwEbRb779XVyp5urIIiquMS71jPQvJTVwQtHs8liVGp
	Gc+wUNBOxBOpNMmcAJI82jGXRWmSELKyqToPJvJLh2kXcUoZ9QqUiiuqGfYgB3cQMWmvPFOOBVF
	PWLJL6nAq1P0XNdF0XMjAg9tyxqXrjLgyyrehY0QsZAhO5HzaDezChK/sGu3bF0mDdcs=
X-Gm-Gg: AZFdTZfk4RyLQX+FDKFdNWALJ10FkXiq+CmSG3KAOL2WlkvVWp7SxGcKLXGqJATQVM+
	I9/OXFCLli+VJ+YPdNR9sADAwTXm9o3eIdONEc7lBIFXvv9yyudhpnbI/8oAqFLk3L0K6pU3u+D
	GAbXO4WAWy3beBNquRvl46gy0Fv+vYEvS/LSJJzcM6ZPxaPlOXa8aFIg5koNchSS91nCfUYMwQ7
	tMRgvVTG3u9eMlQ4CFKLlRHHYNFV4aQJFNtLvOHDKHUXPZz3mvQoRqdfeb1nPrr7AfOz8DUiRJA
	GW1t2PZQXCE6poKKlvA/sQQCQUEE3HJDTDVQI0dhL8rgnGu6qNmmVncz6fE8L03+kXL25x9+TlL
	KzDGY9XT63yVk5bfW/afMxvGuI5cRCybXS5vyXJPOswstEviRc0mJTKqn9lM4RQF50PJZH8g=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874431cf.5.1796032299454;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874101cf.5.1796032299005;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:38 -0800 (PST)
Message-ID: <e0db4580-d196-4eab-a454-93ca1ec71dfa@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:35 +0100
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
Subject: Re: [PATCH RESEND v4 18/20] arm64: dts: qcom: milos: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5U0OVveo6ZDB1PYcicG_z8kKjuzePvrV
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d472c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=baR97Tkt6JAtNK7mSfgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX+9ii9hlUdd8F
 hfPSWAmwkAhGWZyfO/pWMfm6EAmVHc/vBaKcF3950a7jKk4S4nFDSHXrP6GdbUpVx9Bt9V/qrN7
 XBpZ/jqIOWwoenmT9UoIVldLAXnCr0U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1l9QkxdgNFjq
 KrnHMfoKvWIa9pwlB2r8UqU00ICb52+JNqiO5W8WZmA2ynm2GPuRh+T14a04rv3PzxC7PV6Pr5b
 4cvKTZbh/AcrhqQqCD8dMybofVLVISv8+L60M1yA+qOwyfl2e+lOwOy9P2vpeX+6+bq+Sf+Lis1
 vxK3omFUnbAkf2ABTpTRdwjlIWelyKxr0C9ubHdGmxY7I5YkZffsuZnq5EAcQzFWt1SXAcWMEvR
 Js9wre1ZHx+J65qBrBegjZhW/w/3FqOF2jsziKgmbPoDR14/VbVZa7975hsiB8NVGv+7vfLz9Pw
 Dr8DMbaZchlqN6AayrZJotvak+jM7ww5IkKfeKhgGk7RDcFS8gjmeTl3Rv435dLkDkY3Mu+/Ox7
 dxnYA6pR1JSxD4WMREN+CVyvH4wfAVCvyKnhHnAAsoj9HwpmJhTLg8Xys+mnjsrsx81GPdxUG3k
 RSxC68M/J49z7rLozEg==
X-Proofpoint-GUID: 5U0OVveo6ZDB1PYcicG_z8kKjuzePvrV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
