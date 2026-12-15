Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320805;
	b=n4/t9nIXGbuAnM2UTOmsnG0OF3r6yMsNJgnUZouoJ2K16Wb/SWMdY2HzrACLinEjd45q
	 8wvli7CMuzFfE9LxhKbbsyVyKLKJohTSv8YDzrnw/3L1jg1xkTtoYp1eSIgi2Ekh4XYEN
	 M0/JBmdN8lPBQIs2c5cR/BdE45ZSLAeBzWobWVyhR5Cr0isgjMxCyIHdIim8NJeWRWnRT
	 Q9M5X+0MXp9Vt4TIoCopA0aG2NzNVMi4k52NouMIPw6yU+sjh+xgoEA8D5Ntb/x18aGdd
	 dsada9h0OFNGAsNsX5vGBYW0ldX/OLTNFqW+bKZcasgaiU96YXf1Cuasw8QmHcCq7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
	b=VHkl/SwHhm/9dKNdrhwKYr9WNuGZ6YMCaFcKQkme1aqiRYkZ4cnwiwySN/eCWCegmXcY
	 xPQoBQ4pEl/bYyQhRtusnsL+eKOTvkndtQtAchrjWB6zaLK0uYZzDeeDQY2tMoUaYnp7N
	 SvYcOvTWfLm/EwTLOzr+EDhdVcnYtU9Unn7nYhNc+z5tKVNTFVagtuNUGJYX2kKtCNzOa
	 fHALSqsSp35G5sLka3ldFmYdNOKZBHk06vjARpcaqLXfYOCWz2sW7sKfaYVMtzAbw5LiV
	 JCMzvlK8bCwuAJTN5Kl6nFwdvendWBpts9hzkaFkvmdRCAT+cArkxRtGBsIgaFQB/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Af/rYTBN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9s2lzQZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2782606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2782606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Af/rYTBN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9s2lzQZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U8C02434314
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=; b=Af/rYTBNmTobhy4f
	PlMYE2OkRTqVjvvXYbqOBgnMdkbjjuw1NjcrJHipf40A7Q1A3nNHhluCuwG61ldv
	4PqpkyYJiVPHOK4MbONSNGi5xp+qW5wNLmd7XuAVSmppYQyigQ5SB3DdnpQznqFm
	GMfR46w+AyD89B0VEBo0M77VmtkmjlgNx02R7NG7/GDBq/dtlyMv+fyGm4N0bRmf
	ln3XIXVEs1f2eNMj2snYb14L/kZXlisIngMuzGIFQWkHzANO0VH1nWH97vqZ92VA
	LtcNu+Ov3VObimZzIkldNiQJfqQaiAfyGjbcO1vTYPcnDNgRhK/jgAMpNG1rtx1w
	v2ZetQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0221-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:46:43 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso404887a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320803; x=1797925603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
        b=U9s2lzQZ0R4kw+hCaMweQqu9C5p/pKxh02N1VdQVDr5fRSqQjMd+fNnb51RSGWZhiM
         GtfjC9bUY6PhY2g5yTKA6oFDudiY8Iwy4N9Z+AWge8fpBGfD3x+naT02xoqZO90NBFNu
         TZPAgfq2+WgzqBmYPYLq+B5OW1fiV18rrqPMmzVh+cgOliqRt0IvG3JsGpVQsXnpQ5Rs
         J1VdOUwxMEHB0TpxpJVMGmB/twIEk/wIlY1YI9lPAb10aABQlOkNXrq0UcDxlmfN0yMw
         m3YEMbGrmq1TIux+jtBX25VHxR9NEhDDHesxYEMbqXVPHrVbfpSqGhk9sU9tPScRpjCR
         sG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320803; x=1797925603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
        b=DxXQZnUfSllaDSUMlvAj2VmR8u4yRzclb6C82WJygEDbBS1mlzzYs1zqGVRp5qW9oE
         0Mnuam32/DiU/s7Z9tUIP7URlR+OoCwOvIFd6GHsn5RZE2NdjVlzEub/J531QOBRa1OW
         xh1ERSJVVCRB/0s19Lg128t0knoZeG+UE5F9OFgHj5+PkkdEVG/ov1VS8jCSV0Aw3bXd
         QqlJXrJtKU2s7KmWteazmPrIpW51erZOxzK0Wopg9VNhagnVsEueugHp1pzAcapkadWH
         5E49FdhSuxHGk1UF4c3Lp89vApd3q60mZwbG4gK3BPcZ1ctCuvny47Mq097ACI4U22WJ
         3oyA==
X-Forwarded-Encrypted: i=1; AL+hErGL0r+6b+U01TepRssZlgTfUXPuud+UzNMnpHOCPR8k5Ha/KfnYyscgZAybAzVJMVmZeynlrnlJxMdeB+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX6uaA4Mi9wDrwRvqjSzRPFGi3md1QF++YFLu9jHQhN70MQqi0
	7EI7AS4u3191nVT+Wovxn6odtL/0/vcisu+iYB/iXRjtMcnbuiRNBFYGdHg13Av2y2/XtOYram8
	6XJH4FECXSrtY7uwSORNKSk799NiAem1Hm+oG5XN8YpSVyygC8mxqEGWJ13Uc9ERZJhs=
X-Gm-Gg: AZFdTZeTwowpu4/bXajfkmiIaOVY+fO4snRNiWCG6nn2Oupu/7UHsj09hAYeYflJY92
	YhC6H7OYDmznFkQEzB6HRhmnlS3pSr7HAayISZ+mSv3ymVml4KeSrYjhsxosBhq31Zefg3BEm5G
	L0CT14n7YwCWRVHMQVC5VuWIJCvmAiaDRmTPzN9vS7g5Paa1xpTPqEXlNA6B3fQ+CIegQmirq0m
	q0PFUV+2mUou93S6/MTh24GpZXLFcLu2BvpbYaX4pnomWQujFHq3tNmLpSC4Rx2YWmL2DnMKPJx
	SNUsJf6f+G3GSOHe5X8h9Zyh1Owy7Alu35nPeWuLPo5EQT2vQs1HpBhdTgN+Rh9Cbjfa3PB7YNq
	aMJZnbYat4omFn29s7RbOtIV/7zBvQIkM7wPpEZLVTDBpl1R+06WaXIEjz8+Ek3LPm1aeb6ulqN
	cnxIiYIGhhzWWK
X-Received: by 2002:a17:90b:2d07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ea02da92mr6726037a91.65.1797320803212;
        Mon, 14 Dec 2026 23:46:43 -0800 (PST)
X-Received: by 2002:a17:90b:2d07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ea02da92mr6726019a91.65.1797320802695;
        Mon, 14 Dec 2026 23:46:42 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm2296564a91.1.2026.12.14.23.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:46:42 -0800 (PST)
Message-ID: <ac7036e5-5b36-481d-a139-0021f17e2c1f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:38 +0530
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
Subject: Re: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX7vl/qkojDl9Z
 +FlncDcSbEGWiBddpdu4Yq1Ul7jJxJxvkPhpWUYPnKBLkg70NQyXnTubj5YWBhzSTDqNWmggE/c
 jPQcIN5p/GzyH9HIEzZkKsK7SuR7jdM=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f063 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Au49gDGVifmGOlma6o5MkEZbOikZd8Tj
X-Proofpoint-GUID: Au49gDGVifmGOlma6o5MkEZbOikZd8Tj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXwJsWNb3u6dDI
 yTTvNdtKIJCEesKirDtnZbxtXHf4cFMJrzUeDENMpiNXOvZ5nvKv6qTvhnHC9qMy7TpvPwIZxei
 VdojlVLUO6RRgibJanVPFxsiP9i2+s6DYMrl5A3867yvE9S98nAIIDdTWNEEN1fJEwc942WOrH+
 cFarVeRhD3Hmy/Rfl2FY5K++NZR5WqmnA1bwF09z/OdlQQoFQ5SLHs1+RnWYe0YYbUdm9vE9JJY
 SYa3VHvDSCMeldzv3nA6flsSOdNywx2ocbETlOZoDc5YybXO1cM8ApT0DnnxV25wG9ISQdzaDke
 8BEzRkK869XqLUvXFY0hgZ9khVjNQQ07LHSsGwyvzAvEZBl6ULe9f0w/wNXO+R/44JpEO6Az1kb
 Qr784olrnYRosFNhMb4KbL0cRxZlkpJJ04juS2tWUBTfT5KbgJHHfwvFDgkf55vL6wweMermEP0
 tABGd4npNgW3Il0E6Kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
