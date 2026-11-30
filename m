Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032209;
	b=GVrfmbcwYzuLgnIhZvqTxfmPe6lNmgXtl09aBfWys5vqRCS8WUqtBmF3O1mxLEgeBrXR
	 CY4qK/TJQ83phu5+dnus8A0SbVyrt15r93UPocFwsBmEl725pO5iFetv0nd4TIP65Jz/5
	 gNmEGvSAJ1+Bck/8kxUV+fenhFKnTsFj4yhZxL9yiVxszHQQPVYN98gAyZEo8gxS1ntOV
	 hB+BTz8xMPFLCABrhXiFcebqdWFhii9ea5yUEt41Zp7peKOM3dS1tUw8JSKc1tLEjgPA8
	 hvKDa2iffr/XpgyX17LqeFBbLgZYRVrIcvZ70TuzwySWCvPiSC+3L9Ppqpiaqy2VgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
	b=N2+3/rBq2N4+Zs71T7+dv3DAv4qwvtcjOIF0T03fuLFrv66p96eCVK04XApnJdEjdGCy
	 6mCCRj/9EIWvdcaQcYjmg0aQqsiUQjAto1vomgncwQU85Kf2oDieRkF8zGPlIcAsz1mb4
	 M/MzQuPhkGHtK7yHIicSIPZgHLss6HIdJjkXqZTbTKakxZUxQVu4KAiuADFlHhhQaexsR
	 Y+Q3ezVbVnDKZpIIpuqYn3hS7JoNoTRK3eo4Nu+DGa+mvy4W7vc2qPFA9MW3udouZ+HS3
	 G7dD7cD8hOtsTDeox8GGVep+7wbF+Uay4AeaDy4OjEUI0GL17QdqyBIxwjQ4MRmXW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLPlSrnd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62126606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62126606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLPlSrnd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqAW2283418
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=; b=JpxtcJeVFYlvo/Wj
	yGDvHU3fi71A2toXbgkp/obbJTsYDkij6O2CNVMiyf90VkOI4WNNmviQ/bYDwgQJ
	7pJTpLl95sUpv8tjlHjnGaKFVNHeNVs+Z918vsVpQ4RHR89XtntWetRuPEiUPTem
	Uj/HeIrCuGU+8UqoIs+e17erSCSChEFAYlsEMmMoWgUj9nWUwrOPoPWG7NNd00E1
	3/mXpcKvLWlpI8fx8WNXxX0rAFRherV7UWE2loR2pUrZtNk6bD+HzX9a2+UfOfen
	YuHKyA5bxVCC5g7LM3Q0/9BgKpnAeTYLLKqH8HV3NZiBAiNtNoqzFCoFVGSh2nxr
	K98ssw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrbsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso15968851cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032208; x=1796637008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=fLPlSrndsP9TsI2TKUWqEbJktDunMshKoQnn5VXHBAjf2sh5DfMW1D7+K21uV3UAaF
         qHc7112r38j79NIC94ch2cWXBZUIwI1yeXmTwTad/kF8ip2/VWXXPBsjUAk3mGOG/ff4
         G/x7oIDfioIg6CkoJPBi6VvcOwuWHZbqA2CT0y+T3KgxJBqAbPSVGbGdS5FoaBmBN42k
         loUlj7pF0+Dj1jU8ppBHYgzDuUgDF9FUWv/hd+KM4LMwAWxAifoIcfiSMG/8AY9erWxc
         0icRnNg4HKRrJAO9M/MMi+EQykOaJvl4F4yoH2RSPBwqLhMR8vT2dgXwzJyQWlrMWVGg
         sCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032208; x=1796637008;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=pMCu0aUgWgLCmEV2hWdm2Secy0keSrSxhsrhnmb9xW/SZJ/gZeFZ9Tcy4DZyNN4gtO
         KhHjUFPqu8TZYdJ93+Zm/w2oeqkvG3y7RN9z3adScIidKOIyjM2bhmCNvitbUYHirKWN
         KUMfuLb/66mIZ7HCRrea2BqL2uj1hweeuvicN+OLfOXTczZT1P8Z6/lMTdZpOVcTdZG+
         up3RVMbpxddZV08dPzoukq85G+gZ+i/RApwmbsGppCg46KuIlVoABeEvHIj3xoCSd/us
         2nnDWcmYTgOEKKbt94MPYvGonrmmNM5olZbppZAf4hbbW4a7s2dTxmBi8CjytuCRtmuz
         Snzw==
X-Forwarded-Encrypted: i=1; AL+hErHf1eb8bCu7DeUBInNYDx+FGJ/uOgQ40+nvu0SGN35nxmWnv4SV4KieuL4UT3fLbVrx54t2K+PoGmJyY38=@vger.kernel.org
X-Gm-Message-State: APuU4Z9P+JQ55mgIhiv2IPHk9UT6jld10Y41f5hUkgxOvkVGD5AxJ30P
	hV0OP0pj0+ij3BwugymVQCVqvfCYqkLhUYrLyM/4BJdM28zwpl38y2nuIMeBY0EvM/y2xjZxGVZ
	Gdn+N4uNf0WIRbuCx71yK2K1ZMlt8sDvhpzSQbWoqQAlXyyUiejFP5RTXQKOVbjtZvrw=
X-Gm-Gg: AZFdTZdHahHuYFj/2phaZewZMCh00aob1dv3eBgM+h+Tyb6CLLe+MYyts+9EUAstIIY
	mbVQ5Gdnaibspie1aK1A536TpJhqzCibW1CCLuEuX7s05+000QXzleJNVlox+Twm+iRbXvt6byz
	UpPTmopq8uYaV2HWqjPq/1OFHPz3Mx+3X9Wno0qigtlzFdmA6mvap6vp5zCdcoSLr7UHl9PRECJ
	hSQ9qnL6bPS2rSw1NRgJpTyNLkSpK9GzXncFuera4zXS5nW1cQyHlCs+cuqnBfA/SpoEuPPli5b
	edgjfdYukg03IpDJ7am02vC+3LCEKU8TtwS9/ggoq5rZke/V6KmIgmul4Zg91VYpyrT7IclzG6M
	bgWYr6zmlf8Y/G2NVavViJP+9MwPhEZ9wkR6HfutUmGSRRzcdAwQ2myiaTbQu3vDVFa7mSXc=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379565485a.2.1796032207765;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379561485a.2.1796032207306;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:06 -0800 (PST)
Message-ID: <11120c08-6e5c-4c59-8043-64e94e1cf6af@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:04 +0100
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
Subject: Re: [PATCH RESEND v4 11/20] arm64: dts: qcom: sc8280xp: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d46d0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=w7WIiO11R-0H0eekvWMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: xQygXqGf_4zEGkkRTdy8tCSHRWDcP8Mj
X-Proofpoint-ORIG-GUID: xQygXqGf_4zEGkkRTdy8tCSHRWDcP8Mj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX3SsrsMx1cJrp
 iMGmXd4kPK51QivfFbyCRdP5GHOmdI3VqSOSzWLlzhO41DJpejRnscLyGAZ9IzDxm3JbOVP/PuX
 fqA6Dz0pkea7NwGUU1KLP18oGlSFOIo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXyiwC8hFLr1o9
 o6Da1WxUl/8XK1O/8+i3mifg23YvKIRwo3PufTuWDRloCZyqTMbuDVoaVXZ23M9EK3Vv/abYTZj
 X268e41QWjqfcDqAFUXrrIYHVGtPMdpZzZbEGw1hKBuiGTpVtoivTjzhHMu44074Sj5v0UfgqJF
 5GUAHCS15ZyH6T9AgfQSM0N4003AvTrYxkEuGdNOB5IYD/MkNSt0b51vFZ9q0PIbi86GA5/C439
 pP3l0DJx+9J/Oq1HWHxQPGaIv60gqfz1lnOu7bYlQB/Hmk7XAuSmuUUipHsoZfgSAZhuxBB9buV
 lWQc9iQbT6/cbL8GSFGIi52H1D/OpcystfWzkXHRaNuObL+XLfW4Jyc/6FE2SZ+WUsr2747SbXs
 0Jp+DgKNko4GiTixT6efSeZj3VzsO9VSuhOqWJ7k2JJwSGhfbXZZcvO16IEoj6bJsFmhYtaeGT+
 moQsAPsPGGHZniZOq1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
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
