Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046893;
	b=m8cFiCumOe6v1D7feDU7tuyFVb0PKdJvPTjJnYVtb2VXuAGAd/YFKA+l4kvxIuMxo1Ki
	 ARASsYpqiqHIbhDDDPeSFRBQ9pxEYXWslrhs8Owc1DXz/b2eIKQSv0UOelGW0NcU0ytE2
	 iXcxWfJtauDq83Z6FWHQ7vuqCWfNFwAMjy+af8g8LXDKeYKI2OXKtWKCSiv1RNBgX5PoX
	 tDJLBMG6mBWI4Kb8kEVQ5pd+zvJSpyIbE63QBb9YO3zmTIO0Om9NcbbwGZbxIYcK2xGIX
	 ZpVEt5OyjUHdBMTCQ4wITY2FEVYz7t7GUHEk3iEVOEg5EqJOoIhB8MqVQnHz60C+gyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
	b=jatmjvcCz7hkZ0EVTFPcshpgHDpTy4TrtMJPtewuNhYvdZF1JYTfHj8o6iMcc4TEMkqZ
	 BE7AP036WUhyw1dcM2zdkgjQ2wZCMnQLkefAQhapqc0njwUzLlQXAwjVjaAWviN2OrodX
	 crXXHs84RgKVPft8P3SNNXJ3JqHVYO5EI2UaLUuC/D9Gzpr92DJJvtFLDJCs4azjjzuw1
	 /Z67ucsXmA7vpYFqBBqM7PwpkZyNq9XRWAHHRbbSq9HpJaHHZ5wMEH0Bf4ibvjzWF0+Nx
	 vPyMPXbYp8DRVqWa5IY+Jq8x04TNKRruk/2/ySGAXzwp5Y31ZMaMyHLuhsKzSh6PLfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm4rfQdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZXUWenYi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F411606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F411606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm4rfQdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZXUWenYi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD84VH3703063
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:54:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=; b=pm4rfQdZSeh6feu2
	ljQgYrzM6+1S7codY0BExQZQoSE7wPvLpj9ZJIQm7wBNrjvXecEY5/nWG/9nXQzO
	uljdi2Yv2ZXWO1x8LFUfP73x7JUI/WqHqitf3jPFFZwBzcOXfWAlS09zMoy+aI8G
	YBGzSqIf3yI67JMBN/1UzoXGZSpEcSPjfNG6I+3JX2wlnp9N70Rgv4cRYGvQu/C2
	d5l+fXgWxzjkOuBVrXTu2ZxRMN+s4B/u2e96Inuf7pUeLg/5q6j64X1PC6OJg5tp
	hO6RSlvFM7AOqMs75stXnNNhi18bRAEJrRJAUoMenEdyOQO+oBr+7WNuqSQ3KpT7
	TZtJ0Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygmbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:54:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso10616771cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796046892; x=1796651692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
        b=ZXUWenYiW5ml8mqT6uR0JeGoUqze03dYPQOLLJbSmpKIl/sB11z/0xN4tBIXkrXOUE
         aUiZYypSh8YLvIk0x4Qo0lRUB9xkoI3jMtyvomlwzst9DydtjsLTdEY8g5pHaPij3mH3
         IMbcSKebqO+jnSgXj6JhDH2XWZ7uuBQCuSP0+eC6vjLZoqCPXuAN55GCCxfRrY6c9rd2
         nOKvlhTAZYHxKi20zncZEwzbt5kUpDkwobz5qTJRWR+b8abxTL537ZvxpLMXXjZ/KfGZ
         KyNQ5/mN47EHXdvmSTaIqZw71jGE2Xm4iV1uvc/YzcJGBZoHD04u8nUD+3VBCRmkJXh9
         Y2lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046892; x=1796651692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
        b=Yu6SmeuMRWLXEIzZungFlF9qyyzbUOvvCLMxieCP6PmwH0RgSQCvbDSXZWn4XJTItw
         mYysXaWqKcFcLRTeSbZEdNrmwLmBfX3qRc5Y9kkpf0yGrvXAoEJ28TwRhhjkwIufyEaL
         lGySk/3uXOx8iUAemIHWfG/CSNaoykURscrjsoRbEbsKh2yqCqTTxxLjl5IRW/gHa7yq
         odzzo3E5JmaPNAM/TsmZ5QzfoZoouN+OHxxylKJ8AnMJCFpX65Ez1C4IGBMNLKbfcKLt
         TqqnzSJ3iy5eYcTo9Tl7M0GrFyd/K4du7fYdKnP8Qn41HJ+RpUgd0pwpiKesjgj3satV
         pJOA==
X-Forwarded-Encrypted: i=1; AL+hErEHHq0UTVlk3yctDmg12qvze7aQsRgVRfOVtxL0Mkcq0Q/I9HA+3uCMuXbueel1Z6xJmHz9NsODQuc/+Z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aPuUZG79AWlF88pNMxIQOM93W6iwM0qQ7ePJuD1QTmR2snTyX
	hsY1VqcVTjgjGgy+Qa2MXxl9Mh+W0MtrrQ7/swAK8d1U4lr3MX/Zzxpb9PTFJRqtFk780KBRZbk
	EmUTrNLL+LFHzsMxxxDL39DxrRD1My4LPn4DfXdAZaXdHYPP/EB8/ytdXoYQyxtisQEA=
X-Gm-Gg: AZFdTZd+iubTLvcM0fmuDUeO69+7D3oLfbhhXMGeqxYeWIEPRI9jgxtkL4ABEwbzmXe
	YycbKzIQIwsgifeBvfjqvhjZ3jc1laG69fCMKT7FWDRX3+scFTW+3mGUWTMPaK3FNH2vi5NPpWN
	OKm1IcQUtYohotWB0Uv/X7FMgMaxhnywx3sMuO2dVaNoQqf5ZSpPyDDCVXUKeU4mBVcK3N/rgFZ
	fGQImm2g4oC8FzSt7xxls4RO9jSdt2zQ+c0V81RsNDNt5lNAPXAoBhbNBP/dAOmST5QVXM9fHu/
	r3+2ME3uvAZOQwQIsbjIM1oB2fvPS69lcaRd6eQND1+atPt2kaBB2sgBhVl72dW1L7ib0hVRPmK
	IZoTyIp1QxNzUobXJbnKmZYR/G0hTdK+5E4RhS9bya2UTP+3A6AG4+bqBRGRfEy6B3GyFiUI=
X-Received: by 2002:a05:620a:5636:b0:949:436e:45f1 with SMTP id af79cd13be357-949ba6c7b41mr6283034985a.0.1796046891569;
        Mon, 30 Nov 2026 05:54:51 -0800 (PST)
X-Received: by 2002:a05:620a:5636:b0:949:436e:45f1 with SMTP id af79cd13be357-949ba6c7b41mr6283030485a.0.1796046891073;
        Mon, 30 Nov 2026 05:54:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1180483466b.75.2026.11.30.05.54.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:54:50 -0800 (PST)
Message-ID: <7d88296f-faaf-402a-aa2b-b7eba349cd2a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:54:47 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8750: Mark the watchdog as reserved
To: Sasha Levin <sashal@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Komal Bajaj <komal.bajaj@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, kernelci@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261126150048.2221469-1-sashal@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126150048.2221469-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfXw9Y27Xt9R1IC
 PI41SBWXHS66AvRuOM4ufiBZpQApwIVf4pNHzqux0OThqei77dFY1CH0Zn5Hcbbl+Lc1WropjcR
 zSdIOCMG9XvOpQ+di3DtvCScrG464oKlKxxTuC7h3DfiyTBeUTTQBhMtBZo3GFX1FRPwPJOXeCg
 /pyHpYSdHpTiYyb7AMxwKidkZDAwIVSKa6vQoanQ92pmFQb+mBro+UaDVKfWwMqQllvmeWYDv6B
 MoH1F/NClZfaezS5GtPnlPQDz85yQ6jJogSDrqPclBXiwpaO/kGE+tM94KYw0kePK6Oz29nFyG2
 KtosC2kvMQiKNheVbsQwzlagZ4kC4V8eSnxiIkWNNKFcp2xAcivmGMjf9ZhUNHHUGRMH55B0Ann
 9yZO40rkZEAiFUvMdfl0mu1YVN4rLW9apIzpvF6LWC99/0tUJRf+6CH9hXqGd3Zkg9Kmg5BYinn
 rGxqXyxQsjN07RElIzw==
X-Proofpoint-ORIG-GUID: ZgUdJ7J4uLILytww8uYdJvXDFxKdvq9X
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d802c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=U0zfkUukAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=JWYu-kJdx9C9BxPK35UA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=rXRU1dkEVDZ1dOovDhQH:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfXy0VaQP8ZVQQV
 bMZ2wNwf0r0tM+mrqlFMHf5xqYKzJU36wU8/d8WefSSh6/jjRNJpPd4kdRwiho2WlilyQrqJis0
 rUEbAErLn+37hikDfqEF1ZbQgVL6ubg=
X-Proofpoint-GUID: ZgUdJ7J4uLILytww8uYdJvXDFxKdvq9X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300055

On 11/26/26 4:00 PM, Sasha Levin wrote:
> Since next-20261110 the SM8750 MTP in KernelCI panics during boot when
> qcom_wdt probes:
> 
>   Internal error: synchronous external abort: 0000000096000010 [#1] SMP
>   pc : qcom_wdt_probe+0x374/0x460 [qcom_wdt]
>   Kernel panic - not syncing: synchronous external abort: Fatal exception
> 
> The node has no "sram" property, so qcom_wdt_get_bootstatus() reads
> WDT_STS, and that first watchdog MMIO read takes the external abort.
> The MTP runs the Gunyah hypervisor, which owns the APSS watchdog, as on
> SM8650.
> 
> Mark the node reserved, as commit 4f8202061737 ("arm64: dts: qcom:
> sm8650: Add watchdog node") does for SM8650. This also lets qcom_scm
> register the Gunyah watchdog, which it skips while a "qcom,kpss-wdt"
> node is available.
> 
> Fixes: 6554c11efd6d ("arm64: dts: qcom: sm8750: Add watchdog node")
> Link: https://files.kernelci.org/qualcomm/baseline-arm64-qualcomm-6b071ff5286e1965ecb6e758/log.txt.gz
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Built sm8750-mtp.dtb and sm8750-qrd.dtb on top of arm64-for-7.5 (W=1),
> not tested on hardware.

I think the following should be able to make it work too:

https://lore.kernel.org/linux-arm-msm/20261109-qcom-scm-gunyah-uid-v1-1-2776343f9a3b@gmail.com/

Konrad
