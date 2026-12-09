Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806191;
	b=u4jRhys7JhoRzZLEEKWy+l1aABHwyC4uuX1Eb/YBUnP/l3x1EQgDr7DD6fxgcsMtSLS5
	 8xGXX3o+PjKDn0QJT1TcvVRX0WpuYFNsybdH3/tV9H9TDFgIDTiDiEWRnN0VZaYmlLRia
	 MbSa0JkqqQEH2m/FDjAvN84VJJ0JzTYNogdYLWP/ZGCXfsJsapuFBEXvNmlYeAyY6yaYQ
	 m5pxiPc9imMHIyJejA+wl1t9/+2VSNu2MmygrwoJcvETSKocstmfCAwmTeSKWc6jD8e5d
	 o3gE4ZPeqc+qSiETK7TXxg7gVLC7BgOCd7WIDxQrByqw2Mfc8jJIFAcHlVPQCrgnQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
	b=N5FOu0lhrGjLm4Ia5Guwl54IgzrMEKyYn6Cji8BLqygccd6r9nwIhZHyz9NvwSEv94m7
	 b8tjjP9mM5WVDgMwyQm7yJOm7VYEsj5a4rnVcx9rW3Oz/xZhXddP2FexqvUXK7WRHA6Nj
	 6BLv0PTXId7Abs6LCcm04D+DZexgvT5gDazxLiUEsQHQPCoBeYGTVEwAsFDJksoxv6U9U
	 z5eOB5/8Br9hGh3rFq2iG7ivYNe+si/f5AtiR9D9dicG+nAcDC4eFsx6LlMyJMDZaz/RP
	 R6VJIKf5J3bTjg5akD3adN++iyJlwgS4PCV45Qe4xyu/yPW3ivtE0xl5oQB+7dYVTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrshdOBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpnMT2sa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBED606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrshdOBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpnMT2sa
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aL9W3273866
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 08:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=; b=VrshdOBy1wR3oXCX
	WhlaDyg2JQmgPaDLumm8+crP3UQDfSJ2fSebwZenOrC2Xk+6+LUNSSuoK4zXPQmp
	A1vvRHw3MAlLxCweorPlFRQpWwHm/3mR7nfYBg3m5iYZlOkoCtVdhr5ux56vKQnl
	vxgerPQT9rZgalTMTmoTXXGCTFo3y+MPKc++gbgqqgB4K5PNMs9eWfYpQqRauJpZ
	JyVXWfiRcjEmXG1Mohwq3W28eRdlKDeZ66dBon1bXB6I9S4rIa08XA7r2NnTwh4y
	IOoWoUmWZSYGdz43EiQQrVPh38knWsJI1aI5+krSXhuhfxMbG5k1GPvZ4fHmiaLW
	SqGjfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9mx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:49:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so1406341cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806189; x=1797410989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
        b=gpnMT2sagjsOy+ztGFqh4fGe+NGXT9vQVvPRrVOfsh/IIwys3WJ9lDHCBjtZ7tGCxt
         lTJEb8ixDHBIq2RHYjxUizo7/37yvmjyRg8OQzsgc44/XIYeyYzvhFMq8uQX6EhMoJCj
         AlHVBZFnh4u9WUWR16FGR+9i7s4B+mrt6hooexpcyvxyhn7oe+t/9tIjUbHWB297pAZr
         AAPWLpxr+4zuBEkxOPh/9vJ+rHnchtrbkSUEouWpD3gfRZA8hUAlAJpUXcjqtMIyRpI8
         HM4Tf1ZK8rFR7sVj//J556phRe/NGnS2+rIjVXotMBNz2xWGzhxLOiHJO6AKGfHfTXbI
         MMwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806189; x=1797410989;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
        b=elnOrOkw8a1NaEID4jYBdxGbnaxoVZA9sb0begw70d/TX9ywIm6AiEJpOnD4hu4ApB
         QJ2umDujoskgeaOrDzW8wu1I0dmrhrWaKiZt5cc6V+rTgKjtduFcGWUB97ShxVzXRzal
         0iMgpMOgFt2KBlZ3HLKbKrZW5yrTn9OvvOSk+pALg5E9VlJ/Ivfr9jgQEOyiOlGIejH1
         g0P982KaMMagMpMRPKtJP1jdlcyw4WKH+dUeqQgZvlTcOSKTGQ8aFKplVkZSuBMLJxvk
         P6nlCVh2MvVKFTfs4eGbigmEFTRptLOkvrdH3IoHF/W4AIT49q28lsgWv1kZZOScahxk
         Bv0g==
X-Forwarded-Encrypted: i=1; AL+hErFNQsI0li9j082xKJYAmTokO1Ghe+5fCBYvKWPXezONGdJsM+XDAW0Zg35IPyi24GHueTsp/UiHc70vi+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Yu8KjeX9ld5wqO3T/BdJFggn3wIVyOhx6jeU92Xn15Hfi6Brv
	MvS+Eihb7FG8s1SJyTDK1b5bPjSdzrHrgdgmS/0x8Lmxi7duFNVZDOgUL8hzI5Ej0e6OBqwWMTa
	SBrwJhVFBvUWhDPIL1FleQUYcT9u+vRDroXQlh0ylSe7yFDxNUmH+D+SNbENu8kxbnIs=
X-Gm-Gg: AZFdTZet5QjwP0qAp7oRzJHeUvBuUtUy41t27mvZX2TD3r/xaN1lo/1m6LrfJ49yUSq
	ryP7lmXG80wH/MVpDGORGVtg1VxquG0qxEDDURJZ//DLiLpAIGKs/zAsHb/jKQ5NJd5C5Hi7PTv
	3VKWqOK8xxSdF+TqQ2wYW8GhER3cFJn5t+tSGR3KenETE2xuZVwx7FUS+Ka1m27NT8v5wXWtHpD
	E3/KQwdGdYSu2Cc0I4WewNOpYfRc/HG9nP7gA5zZLIAaIwTIqvFl827phnhIpc3oksePgClUMWE
	v3u94/n4gYsiJn8Lf+eysghnvEMz4w6JhN0tkkjGvRobUMWa5+ThlUxqU5HcgpS5sNctdkDBm5l
	vM40vqRM14D9jnHEEri4gXHn/H4ewQCjWMc2CfauWo9CcjESQrQLvtlvczlNcRK6TTNrOkg==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr23276221cf.5.1796806189391;
        Wed, 09 Dec 2026 00:49:49 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr23275991cf.5.1796806188947;
        Wed, 09 Dec 2026 00:49:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9995csm60128566b.84.2026.12.09.00.49.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:49:48 -0800 (PST)
Message-ID: <14f1bc28-7872-4632-91de-159f709116a1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:49:46 +0100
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
Subject: Re: [PATCH v2] drm/msm: drop unused GPU vdd/vddcx regulator lookups
To: devopenm@proton.me, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19162e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=E6Sb5jVReQ8hLxIMhd8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 4LZ_Z-f5qWm0zjOtMYpOX4xlsGX2UAy5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX/B2IO1KFHGhB
 w/1GMehf+2j1bElea9eVLjZvcSu8XozLh/616/Vw6NXTzszpX+sG+A0pu3DRfMLdylKS6kUYeVM
 6B2sCW/z9gM2DQLjrGS4OxFoRkmbmvciFJuqEmaRC2kchP5n+pyggBJjPgzot8RMXCXiCIQamQx
 wV4VweNqXFkI3qmS8cU3c0ITVSI51rUIYeR9S3etmv7orE8dWK7frnR1DuB1d+cSwAtikzOroKJ
 n3DsV4UuDTTL14xJ/MeSPqn1yeNIuDq4ZEuQw8yWzahgKdpiKOycI5LNcpbMvDxeA3WwGJnWi5g
 Qorb5P7CwFvRd9FUZd1WkETtZSqpj3WWdFG8eQIVf6Zns7kf2y+QWLYiuGj9V7Xq82r0rx4xaeE
 ySpqh2RIPcT0axLr+wlNiiU01gSRkF8Fq7Nuw8JDnp1erEJDI7QsEJdx9dqpBFYvrCxMxMaOl9u
 5PpJV5su2cKOD3KqQxg==
X-Proofpoint-GUID: 4LZ_Z-f5qWm0zjOtMYpOX4xlsGX2UAy5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX4cKnKQ5L+8xh
 D0jlClqliR1WU3dST+91OVJ0y20HWv2uDk4LJGWaD/Olott9O+0U7wwze5dVQRu9wM1EEAFoWPS
 hSFdypQCloXj7da+lJy/cDg84PLNn/s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090031

On 12/8/26 7:43 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> gpu_reg ("vdd") and gpu_cx ("vddcx") are legacy regulator lookups from
> before power supplies were modelled with genpd. Neither supply is
> described by the GPU binding, and no qcom,adreno node under arch/arm/ or
> arch/arm64/ declares them.
> 
> On genpd-based platforms such as MSM8937 the lookups only produce
> "supply vdd not found, using dummy regulator" messages (and the same for
> vddcx) during probe. Drop the lookups along with the enable/disable
> helpers that were their only users, and the now unused regulator include.
> 
> Removing that include leaves msm_gem_shrinker.c without the <linux/swap.h>
> declarations it relied on indirectly, so include the header there
> directly.
> 
> Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Good to see this go

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
