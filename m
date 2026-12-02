Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222785;
	b=XBfQyolZYSCnlP1NeG9OrbrK6T6YE3BB5ThNTsXgONdzmQp7FkrYr3aEEd2VnWF67P6q
	 TUN4XZ143UyKbjHhFXJUxda0iRTzEAiKhFJhpCfw3vhsZ7BoYmRB8FRQuB+/TjcBL/heE
	 R4ZrtGNcznMZuVNKa6A9c42S6D0x+KIIJnPuLTMRP/Erew8S9fDM4AHn3UV1WFhqHefYB
	 SzL/5rQQ5uhEOz9ONy8yP6nbXEzYTZpGebZm4DV2eGhtRn80HU7Fghe3k9T+iRLkemc/F
	 FosxFSyzZZkCOgQurhQXbVYVYvH1s2QTQWyGKuGM8T+1QZ1TQGpebA8E2sTmotGflGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
	b=N8GfayyBylIDJb1QA3DLmosJgj5h7EjhxbJ00YYJ6ymLIM6V1Aai8lvdrgBT8G1USMEx
	 8OWbFTBu4dnzDLPaDj8pztqK3T9dnInwwzroLdTtFc7fnEn75RGX3JPmTCdEhdZEDfKmq
	 w6GW3Q1v0+ALKbDLr9z244CVeKIX6lGC0Jnj8QteERjrJ1i0TZpBsdCjX6U9l8PRhssP6
	 7nD10jleKo4jXk+tOOOAJ/o6/wFWURzTl7gwItUg19S6+yyxQyrLy6uxTNUryO5Irk2x0
	 E1AtRWM+fIX4TYS9oiyM+gcng3yGmVp8RQrSCN6Wcv/ivF4vCyQ6+TLLnFpWjRGbMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IynC3hlx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3dS7Sr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E104606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E104606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IynC3hlx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3dS7Sr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQK4E3230441
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=; b=IynC3hlxJS4773Td
	rF7V/wEzPnntBxRcoF1R550QPNoO0kPmcxpIVwxOgfk3oj5AoNb5471UsUk8kLtr
	hgbpTsKqJjfzzKYv/L1PAUIfbMfSmBKU/der1SxdoWbJG7gEvO4XOKWXRwyw+ISz
	VJcPpQh4QUwNPVuGyRp8+ZYZRCGgu8gvDRRJa57iIo/hiIABsqQES2pP9ObgpANv
	pPpYjBTYulKxoQDs+D8olSIx6JReeeiyEZmhQln7waibb4vY7qnlWv5nvh/hYFyI
	5Izws6Ynf7sQQHv3srlIjUZIxHSiLGBBP38H/0myq4IMHk8r3Fu3/aQC4B18aiDv
	KHS8Gw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3kc5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:46:23 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4adee0794b2so823150fac.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222782; x=1796827582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
        b=iw3dS7Sr+z5TE4krViXMryzcUCDLUiJ/M2BjABFeuur6V+trbpPboDDi3uV49y+4Hp
         H5lWxrCq6bvZs8Xt6mR5sNyqypTLZeKpJJNbURqA0Kwf61nKx+PWaBi+UrkRSafXxh0R
         yJMFmx9HcOPSxPNhknCLVAip184Nkq5cKFmOAwuj8B4b2EymSBJlThz4FiQX1dCY2xIT
         sTz0MpDnew465F8tYpQLJBHzekGJfgtHSlWgIMF3LPeu1Qh9hCY/ce3UP5VtuKN6d2al
         4PKJbOHLdihDaMVGTKMAxNk1gnrh37rlg27GiR3GZd0rTG8gzmT8eP6LCiq3iMe5D3yV
         uSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222782; x=1796827582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
        b=KSi61hxg+cMvI27LRrvWZzXpSI8EgS5s5DX7KqizXxRGX+ALQUT6yJjvDCFQdMnHue
         rbeq0Fn/QolE1s6WmLTxGq/iHzJV6gpgnaT0REH6mrB/5hJUR8OLRFjIYj1bNMbotIYH
         Hi/Q+EJAankGN9kv+g1sDVE2BZ5+TH8hSReylQxqBC7+9k97/oEu5St1UVENvFVe+tRg
         UTVZmxgx9Xj0NUjJOM2q1meiIHg1hwIrTaknly1N1XI3eZw4QF6la0DkqabH3pWzj7OL
         qzCbmaPGKKWIVBf9urF6Bokrg/OfI3MCMQnjXD8ly+/2CrHYnmD09h35dHuZHrWAQe3b
         VnzQ==
X-Forwarded-Encrypted: i=1; AL+hErHvlamThK9EsmMtoOXIBMY9ZqP40nglqn8Y/6rx5kw0rK2U/yw5s3gwWyKPjGm18h2hUNa5lg92g8+Bdx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/96B+HXb9ybZQKxFj4V1gGz7DvRIlfdVpm2UqaqSeM2b+P7HGo
	Fc3okGQ5ShG0W5tcjHS+UmullVizvLLAYH2rZxZJBv3q6h/4urbRzeXKaNeUh4uLyVBN0NjE0dA
	ss5iqFVsaOnC29myn3AgQJtKhiX8Ivgji8tWcfHieJX5eyM0fXYDI/Kp5oPDq+uWkDfA=
X-Gm-Gg: AZFdTZcO/N40MiIyyWeWE0+5Eo34RmFLbg9bPbIk9QrJzgUWFAa6AxX0IhXRZcmYEx4
	Xf39qrdvq+h06IMl7FMPqrb3OyTY4QaGg12bHAiX6k1rKjeEJAyaOuFs9TGnBCgYJBiyntiMi1h
	9NrbUJg64E07Aoyu2hdO8OMX48Oh5l8ag5xFOF+313st48WF14G5sWMq6WrFxpPzdeMSmuKsaJq
	CgGy7pJYXhp4Z83clpYxB7a1nH/lwzhfQlTkhA0Y3Q/q8H5Bu/QGVXb9lvrfPFTIX36ZT5T4eBy
	xVbqeMle8MVKYaLk6lV9Wsd2Myx/1aGxq5oVUa7sUBytnexJKaGOFLhnDikmkDGoDBMLAYKiKc6
	pC6wYlFPbw8hS8/jwOtxWC5UIOeKERyfjI7qmdYkj9GSLNKZ/Dx2AaocscQCxX30VD/Iz2w==
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id 5614622812f47-57a068166bcmr60639180b6e.1.1796222782576;
        Wed, 02 Dec 2026 06:46:22 -0800 (PST)
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id 5614622812f47-57a068166bcmr60639144b6e.1.1796222782121;
        Wed, 02 Dec 2026 06:46:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm16155880a12.25.2026.12.02.06.46.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:46:21 -0800 (PST)
Message-ID: <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:46:19 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: seca: Enable Seca Ride board
 support
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b102f3f cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=X2OQS4sHIiFKpONtPjwA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-GUID: Xb7hhxXjMfjlswQEfofZM_S5Akkqq8y_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX96A00WEccyQg
 xyv+B8ATV4BP4KxOPLGwmqkq7XDfJBjr97/BZ8KDSe6jIDm85vvEKZAov5ltyTbryiYGPXbnVYc
 RrVXXe82Iy+FO4GZ7kYVk98Mllofddo=
X-Proofpoint-ORIG-GUID: Xb7hhxXjMfjlswQEfofZM_S5Akkqq8y_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX+TNijrvEJ+Q5
 j0fC7xHjWpzdDD5GihMqap1lKSI4rSqGreBeVe9EfZTu3WkpJ57mJV3PFp47v2X130JA+A5n0gp
 l+Uc2HZXopjTZ4LPVyOjvh0KutCRGAR394zXEUKLch9fcCiUz45mtK00iZl9OzzxIP4R4OnQnEl
 NvvEc5JUB8AmTsHpBNStVDer9qJBHrLUYVxA6HYzt/tfBTpusAPt1bIRJvYQQP5QflwGP9e9kVv
 Q+8cp3RDDcdd30p5zSmmQRS2DTCguPhYdlGWdAuIj3erXEBpn63YrkJqaBl7TmO4gKUoWAsmK0v
 BY6ngOYkiaJ9H4ej9Bt6Y5/pvdpF70dR/UA5BsEu66vH8f9yJLdeDiWHEeUucMdBsaa+vF+HdaQ
 vrDAlnQf/Qst7utnb7s2GeynYlJYhStwoexjFx8FD/xgfAdMy2TJQ5s4S5zmQQLBmNQ3aM23X4f
 uIwI25tuYbUi4dzUNDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add SoC-level device tree include (seca-gearvm.dtsi) for the Seca
> GearVM variant, where a VM controls platform resources (clocks,
> regulators, power domains, etc.) as SCMI server. Each client gets a
> dedicated SCMI channel and Tx/Rx doorbell, so resource requests can be
> issued in parallel and aggregated by the SCMI server. Communication
> uses the Qualcomm SMC/HVC SCMI transport. It currently covers:
> 
>  - 64 SCMI channels using power domain, performance and reset
>    protocols, backed by 64 shared memory regions reserved at
>    0xd7600000-0xd763f000
>  - Four QUPv3 GENI SE QUP blocks (qupv3_0/1/2/3) with I2C, SPI and
>    UART controllers using SCMI power and performance domains via
>    scmi9 (I2C), scmi10 (SPI) and scmi11 (UART)
>  - UFS host controller with SCMI power domain via scmi3
> 
> Add initial device tree for the Seca Ride board, built on the Seca
> GearVM variant, to boot to shell:
> 
>  - Configure UART15 as the primary console
>  - Enable I2C18, SPI16 and UFS storage
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

[...]

> @@ -0,0 +1,81 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include "seca-gearvm.dtsi"
> +
> +/ {
> +	model = "Qualcomm Technologies, Inc. SECA RIDE";

"Seca Ride"

[...]

> +&pdp_scmi {
> +	status = "okay";
> +};

This is already enabled


> +&qupv3_2 {
> +	status = "okay";
> +};

And so it this

Konrad
