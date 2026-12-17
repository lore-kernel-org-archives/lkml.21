Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506633;
	b=DYcOmMdzNJFICwvAMwXuEj5QsLSLhSl3z5F3UHtC7e/y0XMjhS+I0nmPChTk3MWGsEcg
	 sy8UXH2n0gm86iCA7tJ+xppoT+NoqwE58pn2+60Mlui7aJPkAP324JbEn1hYYH47W5nLI
	 FcWnNoB7ruS33s1TUWstRgeeWiqOk8AD3u8tO3KbCDjzWc33UWFVwlcAj1rm+1gqa1iqG
	 NSTYdXZdQqvh2F4NgW18sZ1OxlUliV+J5RsPPH/ucl1aXAeXGujNCD8TsYZ2sQ8m6RJa7
	 RbhwTp/auOmR4iVBsdhIfosNtGFwxghnOGhVMDORrzGccPYsvV2RvIXKqfKbz3p3O9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
	b=jD15BnDYU2Zd8UOweYOY5QzpXdPv49mlgFKxxLV8U3QlDSwUHrQB6SsVNRwnn9iJF4p1
	 3X1UPIPlIAK+0v+o38OlbkZrs3ChTFYFrtvgsxzJfJ5AGb0PgKcw1kySavoEtrOsD6oH6
	 yJ3qTZM0RrsHfaFWyx2QXF9h7ufKE1zJcXIaxrJfPjSKIwNvbCd+qzMpgacHKqcFVBs4M
	 SqH5T1LrPStzPH/FP2g3JSF9bY74aEeOgU+I1yyp9D8b98Mz7QPqdk/XZePuCBDtet9FR
	 o8I9YLX2AH1WN8YxDpxRQsPyaUpE09+4KAv7mhDFHkfdKVJeR/VyEGmqlgshPY0hyNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9F1606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBBFUK2879044
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=; b=Bl1ruNbdG0AnVrRu
	ydKkcl0oguvmedcw5OJ4U5SyBFodXkXfOkQSGut0xf5OKvTL9F6ghHJJ2LTqNnwV
	5Ly19qQzB2Dsg9jnLFp9DRga2uroczA9y1GsAO205sW07zCSY2CWk4SmoGRQLEaw
	nx8/+3X23j69uXBguDzJeAbdbCOYhVl8aZYOUxGXDYpadcQE5Z2N+2gomQD1hweG
	RBDVY2Pg2yDYMV2/OB+nbOn9ZoxHsblnCJZzzGoUttLof1j0rE513BNKUNIB09NQ
	ofX/bwI/O1g/ilrRsojeZXvlsz4x/BMMGjaGXURTI/q/H7NnZq35/dprfFHKzJ+D
	fU5/0A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxm0mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:23:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso1818061cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506631; x=1798111431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=SXrDCn58tO8pY+1FzBLINgOqA3Svoa0i+/cUHpUUfp1CMIqQ5AyH/pT2P9RnnpwkK2
         M1sauVdrPR38fsEWxCPC/T+/j1Cvn1jv2oqUwwrX7TPQC8KiMBg3EDCAvAK1gIw2ohof
         6V1WubthnFDyhsay9N/RAvluI/+ScScfqd+WsarIjgsIxLVTcFK1AcFO2t5NXalT6z5p
         m5q1Y4uKvJe3NxLFmAz5JW24ygQQ3pSfbDv+YBpSMQOV4Brp5gj4UUHuBQbpw7TZSxTW
         718Qq1bD+0gxNT7S3bKwkdJsRVGsOT7MxMeZJJ058cNrCf9TwfQhZbAcLqnPws29AWzG
         100Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506631; x=1798111431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=zkyEnn8NiwXspg4WoRTrtWgTs3LElX+ZEcSclUgQNjy5SwqAN/9ZPinFrLw+YYWSyv
         1bxlONJTqYdauB9JoRCFC/Wcuj3s9uCvBcziMKmu8ivLjaev0rBcSZeMBkun+xhk8Hi3
         vAQKdha9L6B7oq97Ft/HLYDHctJG5R8Y8mnblYBLjSrNzE46iHDivJp7OlrZsDwgcTKw
         bx9KXu/BXu2fiKREpPYHQbbk6d0M4CdEiTBvxZeSEEu647TGC6Vbae6GJsF3eubS6Hk0
         QMT+EPXOw/2L+GGJ+pX3ifaPyfkWMRC3FYq73vDGWFZy2b3sa2/Ix8RGc+gg7tJ8vn8l
         WYww==
X-Forwarded-Encrypted: i=1; AL+hErHepqRfaxcTUMjkHI+tHaeAI01H6hU2yb/vfqMwr60AvIVC2k4JVSRqaf8m7VVhLyYLRbz8bHlYNlkNitM=@vger.kernel.org
X-Gm-Message-State: AB4q+uERm70RG3HXCifv9i2i4RGZA8v6jaHLX85trYndBSvDO9vaPW0Q
	fkayiA3SNePsCTQ8oLnggxEKLRkKVScvRkQg9ceeqGZwi2/+kF4K6t07booQHGboGnMwCJ167Ou
	Qe5rF8iFmk7DRe0t3LZrkEfgg69FdsN9U/bi25AjX5EJvlDAyB3UYaLgtDLFyuuf3tRM=
X-Gm-Gg: AZFdTZdinS2Qt5gy0sq2oQAurPuEP+ljoUbTCyGrHXQGj+BgLX3q/fCORWQO/I5OtjG
	JNCasd3PLbpuJoJH/FinQ4vv4mrrOzNKpWKKuj24Uo4eWh8rpPTCGhYi5aqH8j9Aft3Ry7hP4Wz
	I/zCGOYUqq1SF758tZWlwd9Hv1Gs4cJzKwSBj7wVDXsPADiQ0BvVDG6YQ3YNN7sjoPBhXIigm7M
	UJ1atjTiScDuEf13c1R8hALKa+0L+Ew5Dr51RQUX0+6tFYKjSqYObCoL1OTaCprcFWEIZJlfW+x
	BigdPNsl/0rin1CU+AJudtXSK5+pe5h4cAd6GDjT2atEyubmhv6/nu9YnWVXd42VMhgbHBqml+7
	A4N/qXvhy0mHBNUAwaDIEDlFw1ny41BZGJAcKSGbzAX8ousiAQd34iI6FLAPA8aaEMfpYxHeywD
	cNuFIHwg==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299911cf.2.1797506630753;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299571cf.2.1797506630292;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm35311966b.58.2026.12.17.03.23.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <2a26e789-b26a-499a-9eb2-fa8018e50514@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:23:47 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qF6LCt18PHkzxkYu-KqZBjlOm5fWA6hj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX41tESxK+DN5g
 Y8HiOuCLMgSU9jMbeVXGmU54fiOhbTQ6DzQOuPG+OecKAdNDs+byBfUtZAF+S2I6tufHu8f17HU
 wwg5ak+0U+K2858uTq7Sv7FI+geH3es=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23c648 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX27/LuKzMShr6
 YsLhXxGyWki0EPppQ2hC+zEQN/nVXPVlBhQTStg+ZlyxmmW52795brW9XXiN4GpReU/vCx+bu8h
 swElREzN+87iRCqAFYlCegoPNXxViVCH/z3/LG+FGoIPN5oXUZ6hPeamZry8uoF1EdmojnSMfvx
 4gEqezTUbH4KMuDbspO0vqCXAEyxU//R5wTFgTweo+4COSQNeu3UFSh6UG1tjReJs7Fu4KdCj/9
 vivmLFYlOF/D0q1YqutcrNh8MkJO+MRWSy9qf7dmxtk8V1kuMu9LgTSaRo0s0hB4DKL0gf1l2nL
 hC0Ug1FzI6HxASfwU5FIWAL+fr+Glq5BBBpSg8hETHXLCVzAdW2Ln1wAHbAzu3XBZdRD9CiAZis
 2NeCmRozsTVl4ULYr8o2cmUMYge0H+JWeQ+2eOSbtisYo3ASdEKuhp1xGKRzRlu85mIVU2EwrX5
 /d1oYZXl807nyjN8jQA==
X-Proofpoint-ORIG-GUID: qF6LCt18PHkzxkYu-KqZBjlOm5fWA6hj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

LLM shows some grumpiness regarding regmap_config.max_register

Konrad
