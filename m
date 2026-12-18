Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589106;
	b=p3bejl5K1JyypEr8Bb1q1GX3kpfJhpI0b3QXA7XpVnDdeni93dASMnvUnDCfQh3MNvPu
	 i78ypNK1dnpExGuVGHWgpgu+ZkaJI/+7/SOLg/RZH+4w0IEksI5/NLd3U2T6JBsQ3j25+
	 LhxvtCCYlA7RW1TDr5rkwMm+RhhQtsyqYkjhys+pjJKJbiBIu1nE61l6wEshkVwvCYxvr
	 FYmRjbajyYzrMlwPCWpFxY/12bSEga/mQt9SGMBTIq6ZsdyLwsjLiVFlJOfheYy65Fv7X
	 sMhcjIgm3c43iXLZAtiYj6nWgeqnihb1ZlXumyANq+N1MllaikK29EHCV+RXGbNbOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
	b=tBpCPG98dy4+34CQY5le9fcTowpx2yIffikjsHd39oxP6+1pGntwvoN+ZNjxg9TxgM+q
	 VT0JJMpyGT4pmBaynQfKjtc8S0v4V2vmZNEjpaICeNvIXJUToXu+GLTMUplYYC9QBe/V9
	 19cIFupv+SAPnYO7f1KKrvLCHFnvgqBWR8ZwUH7NkW6ObFTD4UcvqBoSdd714k586sgTN
	 CYgF/P6Xa9Bosz9tYSOMlxj40xpmH0VFWRQYLN7X6JrmDOD3eQaOkHRxBBauitiv6Uipu
	 AugK1REg6RZPPPfH/n+y2bfbBg7gQ95M+bwKbbAOO2BpVgjxaHkbhILp7Y5MKldMwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFHd9t9k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFhagg2x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0332D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0332D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFHd9t9k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFhagg2x
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwm02852107
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=; b=mFHd9t9kCltz3BIT
	S/Yz6gBYGoaWYw7MkzDfivaF2g8lmldW9VA9NXWBI3LRCmzrOvhP+xIUXF6Nq7HI
	xxqtomOJamA/i0VKiUBVSuA6uaWicMxFbmKJnKKtNm582tKoKhc/yn/EwXSDJl6w
	kh2yzD/EPyu+Y1GAgIA6VcRHATcpOfFAgm1SM/zKfepZ0AG0Qa60uiST4Dy78uOs
	Y2BeRyAJ03AEpBakWaIngv2p32VYOp6AkYViir3T8wvjges0Y8l2yb+A7C46ROvm
	D6SEXkZMeiQzUtHGjOvrnHEU2v8BpP/9ySO2ANhrRxHnl8S0SA6okat0+9UCJ/Ug
	Y4d/rw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8xen-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:18:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f1f2ecfso51275685a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589104; x=1798193904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
        b=CFhagg2xfwI6+TillcDg/HOqKPFKYa3ocymIKku1GkVRdKWX/TWuSJj0Jyu/V4xR8e
         LyP5ITDkXnAOVKKmI930mrSuTY/sB8sKZk9V18kTmaButyfWr2hdUIO/ATFyY9WMnRxW
         ilbFe8UVspiO6ZLpNtm0T4y+i++cUr6D0pwRDtG3vhrGD5L9JasWFkXA15fhT6NWEXU+
         cY9W2GDIi5K7wBrTFxUu/UTTWra3lc/vA0oY0coVGffyonyOyQQZVu0KhstE34KMlDJa
         PLfCgumRLLKFmMv6OuQs8ebv6i6qlwEJ9+HCpXSY27Iophkb6Cd8QlCiKDmo5i8iMlK7
         eeuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589104; x=1798193904;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
        b=DcDh2/XWXtEfVZHSDkRsrsIHlqZX2z5DwnjG8aWHw6Y9+36/e/TwuLDudBHKcHxVPp
         2Jz6mlFOm7rHAZ7zzQcEMo3YU+xSnqA6N4Xu+uce9ch8V6tT2IWHBf4EIaZDPZL5vvzt
         MZype//FWh1c5BlzT1SwiG1DKhtBviViKiCvCo31AA6sNaP9dcdSpF2sAxD+ZVE/GkCP
         5RkqhHJhOUgPvoOqBxYZRyg8EQUgCq2wD3LPc0ebZDa+TyPJjjzITTVOAYeeQHan+zC+
         0C4gNO/x6qWyFjfjj3G/RfVsTyOQtnRevicjDF0YxAMGEZo2He6GAsrrX5h4mfwrPLHq
         8tBg==
X-Forwarded-Encrypted: i=1; AL+hErHuLxvIH/oKX+LH2eNPh8azreCrMQ5e6H/A9NeCxCh8mM884398/WzaBQzps+kJTqcPrhgVwj+E0S5lB60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr6MY1FBIU8st5Fr/L0w0Q/nuU/cWGaFvSc4kkyCSqvFzU+wSx
	ALqdReNVhn6H54GOIIuS2P4HQOAYS0U62bCh1AH3wB083BDf7w8mmq3rP+TfSWjPdyRJRlzs69Z
	AH432AhDZKB9CHkMWaRHkYw6AfDBTvNQdVsYSNTpngLfDD2zyVwsaJlIgzV9RPI4OQEQ=
X-Gm-Gg: AZFdTZd4uhrv5FwqCCBM36hyMG1lj+0ZD68+KIuBXCQDvrYp6nNvt5Hl2f6acrJu3Vf
	6uSvbzGWuZvrrfDiZLruIUPpnChWLY7ZJCwJHavJSJKZM72fApOoP0uoQiwsoXjI8t6o1c55AhC
	0CZaQ6sByArwU4CVXRyRPE3XRuiQU55BVI8MDQxqumWvJ1PJVmw1CD66t0sdBVsqatOVWzOg8AW
	vj/HQCmeLSnAXxRTbG2UQTb+0kBrip9RbVaQZFKr5syAApbAzVdbH5TiAZABonLh+GxvIvoSjB0
	JsmM3HSmT12YAnE2ncq6dI5WvtSzQHJGQAWYVFsieefqF5+FzP2PeVcqEYp2cTkLnP6QiGqrpdS
	Yf/ywSnkBfa8m/3fWECZtvkiBn9tkzQMhc92QyK+d9BJMMgzT/ELYjjQr40RR96YWaD6Vue/hWF
	OjavkZpA==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr864948785a.3.1797589104422;
        Fri, 18 Dec 2026 02:18:24 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr864944785a.3.1797589103881;
        Fri, 18 Dec 2026 02:18:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm249831866b.74.2026.12.18.02.18.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:18:23 -0800 (PST)
Message-ID: <8be2030c-a89c-47ab-bd58-c4ae8132785a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:18:20 +0100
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
Subject: Re: [PATCH 2/3] regulator: qcom-lcdb: Add PM660L support
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: beuEc2Iwsv9r4OChf9mE_cBU6unRgQ-A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7PVB/EWFTi2c
 3rZIzH4DehpSZkPpi4vbSg6jkIIqDEgxv2JBAP7MYlogLJf6DLqIztS2zK8S3FbOtzIHW9UbAW9
 pJRdkSji09k+j398dzXQ46EFEI4nsus=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX0o89Mlj2CwyQ
 nL9kLgnQM2kwlr9r34vgs+FR/W2x3b1QUP7hu0RqsX5+ehpcg2OTtVSZlh8igpkDulTLqrWnFPz
 rsDFlWgL7sZWbEazs1tRlsAPImWXPLbwkCxj7p/NZfd31ApMIeyT0zVQB3v3ZQ5WSoKXF7mA6Mi
 +K3DwBjUdYnF2lvmpLy/P5T1n8Y9U87tbGmWY+f9c/nztc59tiIc7UDnyjk789uEWvOSGyLkT0+
 v/jYAWNmY0mhQYtOkvr6FveUg1mik8QsD2rfHQFH/EfSAsc/lR7O46esAUl5XuXWSJKyz5elg1B
 9Y+woP5dyCIR4gcJakucOElP1G5RT8QPwaJl4Kk8ELoJa4D1pNAz5Nlqp2dfHa2fN2qIaOk9MX2
 0EctCMjh97QAQw+Abb4RYu5Y2J9m+TyAZ5sG8BZz0oZN/5/Aa/7I/ANwtgdi6ZI0izbfyLiUINM
 nt1hdLPrpMfzOJa6DqA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250870 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=3cSbz28Z4dSJTCNOC2YA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: beuEc2Iwsv9r4OChf9mE_cBU6unRgQ-A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/18/26 9:25 AM, Alexey Minnekhanov wrote:
> The LCDB block on PM660L is the first generation of the hardware and
> differs from the block on PMI632, PM6150L and PM8150L in several ways.
> Its boost converter is programmed with 50 mV steps using a 5-bit
> selector, the maximum output is 6250 mV and the default headroom is
> 200 mV; the newer blocks use 25 mV steps, a 6-bit selector, 6275 mV and
> 150 mV. PM660L also lacks the LDO force pull-down used when disabling
> the newer blocks, and requires a workaround around the module enable.
> 
> Make driver configurable: add a per-generation configuration for the
> parameters that vary between generations and add a separate compatible
> for LCDB on PM660L.
> 
> For PM660L v1.x (REV4 < 2), also temporarily disable and re-enable

I'm not sure these would ever be in production. Can you check pmic_array
in socinfo?

Konrad
