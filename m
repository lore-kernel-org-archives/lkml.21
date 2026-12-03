Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308470;
	b=T1bgvNfCP1LodJ3Uq3Fna5plPWHM8BIf7oUQujuKOxFwhTzTEs6DRDggBcHW50bxuk6l
	 wrPtguPmdPx31FDM33+ViAPcNl+yRQ5FejgG71JNhoy4dwbJiloM7fuATwldox0Fzovox
	 nvj3w0LzbqNc5RD+BumdaPtYnAUt9pDMBsI41Eh0Kcxf106HxWDykWHSiYQcP+Zh47Q8t
	 G+T4+1w3lDGqG7T2ZmfHd6aMysGtQJeDy55AT2oGJEu6T4PYfAqKlQ5SInBqeHcELC4V0
	 h/jYVeLmBnNgeBJIG+f27TATIKAa1wunZ5xZK8lmq6WDA/A/7luf0zakd7mxlAP+XUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
	b=C/F7Sqx97OFAYGwwfJFnX3u5cNia5M1Ld4+8OixGDC/+0I09KJ2q6dRQqWIpLpLzCbl0
	 whtGBsvXAsDRI0L7IYkqzot6YKWlmjhYxIRBDY1iVbWfObdI8wnzY7QhcTNW4dJUfSyyb
	 s0RKYxlKEawTn4lAt9nWcL/Y8o2jtX+QmZ2FbLyXZcu6LVB8maiHlacL6suini08YJG9O
	 LEZqrid7M8LyFQCbfEMLYSX+68ivvxKl7qodfBJiBy1qTPYAassPQc7NX3yie27avfDSv
	 KMSx2nsDRLSHx+j2zS0JmvLrNQA8C3GCkcPzrwuf9mooE/aO9HePw1Zh/Edn0b+FcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A52606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A52606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYTiW3664102
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=uepZO9qhq4m7oHBlerZAg+mU
	A6x2kV7LS68XhZhS2pk=; b=jglHm0UtPBr6JP8fAtA3oXKfay9y4aRVq6B3QpdV
	OeM8cQfSUgr0oinq4eDQkXi6HY7Jrmzc1cfoGRQ3QfAmbZ1i9QlHWjo5ym1lqH/r
	12pC/Bq/JShw8a+i98fuJMxBv+jYEkZVPRBpcw52r/m0eaMXVsRGPf+Zv4Qvo7px
	ne6EnnhNp9HiTjxPtCsAR2gYF/5ZtTE9dwmzfPF/rWVLqo/7gVjy+o044OQMxqaf
	E2eqIo8VgiDbDK13Q6J0kGLMexSsyU5JCMcau1g0BP7rTMyXS/lKn/acb7gTY+k/
	5dQNc5ulsJz5vPr6l+hR/B3yGVfwrmrny9Wd2dEwTRF9Ag==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41xc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:34:29 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso210566547b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308447; x=1796913247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=P5xSGOHgYz3asS2BV5puPrVOBT3xaIgzD+85jizJ0gktx5I2kSvkUZ8Zmo6+2JmXcK
         rHvVpknew35TbPux0aw++DQDVTmAWES07rI/vIsl5ooQHucXN5yRnnPo6rLgQyzbYXMk
         ZVYIzrAtZc1S4XrQqH4+rL7BEaikqoFa/pzmgN2kRT0lWj11P4AzVtl0P81YVY50HQ9g
         s4X5uh0SzeVYO1RDXq88tVBQ3/Y/g+gF9XfX365Ryjg8WxahHJXyYqIdG0yL7BoivawR
         2BwSsFOsTyEH+VgX66E1uaI1gucf3HJfu1oeEHT/Z7+2gvQR/HkWf3YRBOCJqVTq5JCy
         apLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308447; x=1796913247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=qf1VD8K4PX9HvXmLtT1g1FUApt66las9qcqgSkh8uy3K/yL0x/SN5q2DlbnC+ckIRV
         rmEoYcUEf2lEvxhXJHbxC6Jei5eeDNRiAwMk/5SpdNw9JmF8tBbwyEKt/jWLy8Khp671
         aSNbn3erwNqozikb6QOawC/G9hN0oQINuxgetw9kfIa3meGb9G49d+HWZsOPins5bIn8
         Dx4iOxjxwkaTza+CP5qbzcYdpPqWE/+8LgNXug+HX5sijv4Yme2A4r3e1XLS27TU8BpX
         hbGVjl8+LhkvvuMo8ANOkvBzAtt9TaQpSb86jdjWTKXAS1IE/UtQE9eUX5UI2KmpIwUW
         XJQQ==
X-Forwarded-Encrypted: i=1; AL+hErFHqg5y01u0U1fMRXbp8v3qzcS0vwem2do3/CO49lF6zCFfeBbaZTnBNTVv2GTilIfxkD3vv7o7mjPHi60=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N/lRkDbp6SaUFsRen+GLsdMNlfz5REdI58KiOu1ahrRpx6KuN
	RXsgZ0L6tdEcr4cnbzdLS6psVFeuZR7d7PkRRGG32SgkPG72JUOznLd5oyumt2Jk5knmsmxFT+z
	Vw1/BMpsn/FZH21v2bUF/OhKO0+YBrnMoRU8esk3qWdIyE9ZYDzEzEpEXBKhl95DShqE=
X-Gm-Gg: AZFdTZcYT0fc31XrIynWkLrvkRXoI7Lkv8EwDXpV9JEcjMOT8dux/bek1nUVtFHz+Ih
	6UJIIvO8Qt+VZsVw0pxP6BojfXMzeHnQLYbTLfo9dfHj3JTQg/avifGOHQt4VuyweAGZeDkDr4x
	hq15UsToCrRHtIib3PB2pf/sDMyobVoX0Li4VFhQfq8H3GXQcP6/aXA1rnrrNLK4Y82OeiMfUYY
	GyqltTdQsfMRp+Kp5EWnZd7An98LHGX4NR4e1eBpUBydqMwkS2T3cCKobaIIAmMb7Fko5r+g5or
	lsNAh7rLFMQpbYUnCACleWuGpjyl141YxDhnTcapmG3Oj+Nr/D7SOrqHCA27KGLWWNf02Qo2Y+v
	WxncRRwnNGVcG5HEZNHWVkfp8W/tnFYyLa2v5OQsDjmOJyz1E8Ro+nXKcTvJQ7f4=
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9626057b3.51.1796308446700;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9625817b3.51.1796308446057;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm90101027f8f.39.2026.12.03.06.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:34:05 -0800 (PST)
Date: Thu, 3 Dec 2026 16:33:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
Message-ID: <tcdn7twf5oyoq6iee7nlra5caucvs3evdeh6hzsrjnmubb2yr7@e6khc4cq52ol>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b117df5 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=8J9WDd655L4JG9hY7V4A:9 a=CjuIK1q_8ugA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX1y2V+rULd8Ip
 6vxw9vgFA98CT4w5UqY+5UWcL1Wi7Irpgj374oaJH9ZnhjOGtASZca/Kl/iFlrxMiuDCf+Nf7bN
 PMgikeUgnF3XkP+ILdAcFJYqoEspa1e4T4A2gt3/P3H9MWTuVU7P2hDcv4A9kuMiKP6r0Nd4zX9
 bUq0SN0nvXBU+1kP0QqDEPSLnKnJuf1NJrh7oJiyTKXvWIG3T1r7lCZVeTS990PrfldOaUqcYCr
 XXhyTmaJI1t2CNqURTpGFU6Ke5Q5kinqSrXmlWbrn5LlLRPTTtIYcjgbRro2iYHWzJdcA/xc4ur
 fglf/d6IRPIybYmMXwE5tWu7fEdv6pMQwNRVJhyUfVvc2ciXvKuXbSBxnA2i9v5jJH4ErQ2KU3u
 cWwxWKm2OiMbbkPCms2+a+2Gz4+uhUL8PJcY0HlQ68/VmqR1MuoXkcRXEA2e80szU3GdH4eu0e2
 9cVmgfgKUmefsZ4OrnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXzGB8r4Y5QXK3
 EQa51ST9MgosHYTTQklSu/p4MoLrwgdD0wdKtp0bwsZ1kFj5PWen2CfooAofQ8F6uwMxXx/bRDr
 f+9I8tZlG85szKzLVFct0jqzWu0BwQU=
X-Proofpoint-GUID: KwaO79VTRfRrpZgnG8b2H-rVHLqLmfXn
X-Proofpoint-ORIG-GUID: KwaO79VTRfRrpZgnG8b2H-rVHLqLmfXn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 26-11-27 12:41:35, Bartosz Golaszewski wrote:
> Add the RPMh clocks present on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
