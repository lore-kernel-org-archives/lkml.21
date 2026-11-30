Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045552;
	b=0BqR6Jk1WzXbBP6cPkJBh0XGoqVd2BmBMVQ0Y2E5eOwYXalieiygWM7VN6CSeINUbR7W
	 HC0NWXbknlUBBIuM3q14s0DlqaXvoy9LRm/KZJODRP2zE5GoBiJjpN6c+4fxPCbvyZSMo
	 Co99r7GHqkJPF6wP6a4QAjT0brH/54BTNm9rT2IAEVPOkV5gGWg0zJDs/6i72PdtrPFWQ
	 +osD8EERUSEI1pA9GLg1TFvU3ez/mq/cqIM53BU9ay5VOyEbyJlWSKFdPY3xnT0arjaNp
	 O1vKAnhO0fLPQ054ZQJUd4Le1ISJQzqxcO61KrtaBzaqmWz1lkmHoUJ3p8svIHC4SVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
	b=OuYLC6o8xpFeGIA2Y8/Qg56zcBbpyk6Fk6OMdAMVIjujuvmrPXGs33Ua3P/LCFYeOeno
	 2sjz9urnJbSG6QmtIrIZmtxjbKf6znYKJYho5OByzsMAGq0tSoTM79sfX6NG8s3uEDE1w
	 N0se5kkwRNaSP314QvGKGbjCVKHaprZ0xC7aOdW0LJ9NNJw9VQZAHJ1cuR8ht0QhhpW2U
	 ZR+/2sWeLHAHCPkNBFutPzmLVziuOmnfQXYfp89++VRc3vedzBeGsyLBqxP+xwrsQmkf3
	 I52NYJ09PfDrDEfDxI746AhomgNxrD+FI3s7Hsb/RBR4lOAIxhuoEEOsABiCvQKuW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEANbqF4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dok0C5CH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5F1606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D5F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEANbqF4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dok0C5CH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD9bu1220692
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=; b=HEANbqF4Llsu2ITe
	9CRPw06xbTZuU3+rlYMqYP22xFnQ5Ej28DwlorRtjte4LbdZOwKg5MjJYgrejcwx
	xV7ZXunOleigXpnngr8dH40oVGBK+KTFaiMRKavkpR3U46ccYt6/ICSbwU/i923M
	TUXYukEptF8YrzuSRUPNOe9odUIUoEL46Pc2dodltcDjqI6W3Z9qZBbPc5VCr+ap
	a/9guPd1VP6J36RAbzBpphQR4sDWYgmXXP1iTWf7vxsevcaW06acQDw2BeER9cp0
	vs56AgZwbEEQnJjUqSY6HJ41E19calgY2TDeD6nVLfyzbxzq3j3K10FGFbZzV2H2
	qKM1Hw==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyk133-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:32:25 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6b1cff8f48fso358970eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045545; x=1796650345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
        b=Dok0C5CH/kuCke9O3FUOx3vcumR2fNitKnmFfTIO00EuFI3jBpwfe872grsO7srMG1
         xbhQTytFi1iYeTDKoKmD8LZM0k7H0zjzbT2wxoiLvA98QoxSGnfyHlIBmJ/QtKAY9iAe
         Wdd16hUJQsr0mqg72AM1trhPFFdlbeCTcXhAuYNSE8ifXZIvyjsHTi6gXYQp/Cmt6tmN
         kEve+IKtwu5ilhoyeCIBuWmTK+B5R92HJD7hlwvwJbB7tWvyBHokOS8GOAQMlnyqCn+W
         1BPLmzwsdc68Nf/WWAsVsgtXDJEllpw5SDn+e2Jcyk9yUbBHn4ZBj0x5pW1ypDQ+6ZG2
         SVJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045545; x=1796650345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
        b=UobiWo5JaCRy0+0uVs+rpWKg+O8nfu/CRsdIWNGiZQqWAhjchw+M9njcSU+tC4mbpr
         1BaUVvV4F5W/xkikOndT4848SrcogxzSCeqJ5z7iBoFPKdWc+VdgsJFzFUyTVRh3AC4h
         9+REI9CPbNVKvQUQKhyc/Apmlgh3SDCTIvTgq/o2Es0pIcE2ulQvGn2nlce6R7fkHFtD
         EmWwJk7bA5aAJ3Hv7MZbV5TSVRUkBGWQ2EjZrA4FDITVnfhgM7rT2aA0x1dgCp/uwOz5
         5xbdgXrfI1BgZ0uq7FEyYsFso1a/TlcPTuXdmiyv1JiWYAmel9qHE7Bb2Ot/1xpa4DXB
         NNKA==
X-Forwarded-Encrypted: i=1; AL+hErHSJhKUIp/r0+JmXOoYAr6YmFUt0PMRYnzPHWDLW/SCFamN9pAKv3uZ9gQmSC178NoB3Jwo7W2ErPWz0MY=@vger.kernel.org
X-Gm-Message-State: APuU4Z926ABJeD5sE0oiig7rDlcdqYZIwx52DqKBaQnqPwSXrWOcmwsK
	dibuYBORIdi5S8Vr/lsn5C+o5QfYyD19TyOwP7x8tlFp5wfYbCMOTpnoUX2T/aP0nlFhl4TDj2k
	jK7xc2Ba82WujeRpX85q8HwtFuIe+x5TL5rBTdsaFvBVB2VQioLM6NkkgAkD2JMPiDWM=
X-Gm-Gg: AZFdTZc+MJRx/xWgCdRTFOH+t0zjuhqE5Z6hJXE2PamadmgPfownvcMnY2wYA+y3yOP
	NyQ4s0/2EWjjbM4jXeSecidY5NugK06ElYq1hfmF3dCvOy+bjhXfhayKMzJ7CEoa/F8ugDjPOUz
	UV/FCmypTW7dpE9gwbsDW1Xh74V9fQpP0DMUN/0VCjbK9a6BKm4JOAvLSDJOa3nOTsqzP33GChz
	ejZtOp8g76iWNrskHTIzhoZ5HQA7pahIqQ/lpBGptck6AaIXyPcLUxiMGhxHL/Qq1kewi9IYVdN
	8YaKfYyAYI76ODksol3PR69UTQRLaq+OLPIh6hyw/t9/RSavtV7KgQTXy7+1xZoGTIaKOKesHXW
	DvwwhKEMUN8YLtIaeOUOZYMV+vJfWjYn+iTFBGCv5Pt/59EVuiG+rajJ2tytggs38tv7/ZPA=
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr31426401eaf.1.1796045545306;
        Mon, 30 Nov 2026 05:32:25 -0800 (PST)
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr31426332eaf.1.1796045544740;
        Mon, 30 Nov 2026 05:32:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed607sm1146272566b.77.2026.11.30.05.32.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:32:23 -0800 (PST)
Message-ID: <6b5a059b-51c4-4f8c-aa62-d93c82c1f019@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:32:21 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, amitk@kernel.org
Cc: thara.gopinath@gmail.com, rafael@kernel.org, daniel.lezcano@kernel.org,
        rui.zhang@intel.com, lukasz.luba@arm.com,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130131553.81434-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131553.81434-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX36uiBc8JSrCN
 +oavBx6tpZ5mjI39ZmUmj0i8tNyWaQw/S04X3DdTV/Lbsi1P0AHgmFCxOdwSZbHXIxV+W8yRlXd
 r0LNvXP7i2OE5FqyjDRLBCaQobrQvZieFK5EMggrbUW+pFP9hzeX4wo1qn7n0m02z4ECwSlB1wt
 5waP1SFjsmh1GAw0/K2RrpXoZjB1B5u0h4CfCm9aP972SG2ba5gJTkFysgQWha0n0zElLJ3RTgE
 CD+TaR3K7HQRd/43rAXBGL4GBAWNPCqjNDXh3nvSgq7dPY9XTwtyj3g4Jz1b3B1gudyv4h9qRc7
 RUyEEUkWYaIZJwTYVY9Jux1FT7kFCHhfDVxpgSwTYXH6ToHXPe2KKj+Roh+Ba2vJhY6itP7uFel
 xucwGM07cU1fS7h6cbK6ZeyxbeQk4Ad1mMNHuXoXQZlQpipd0WZehGxgasF80pzSouKoo6v9ZHK
 TbrUVaSKsurzyExdw9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXwAaOg13x31CE
 HO6DN/5k3HS2butjjB/GPv3IQjMXgZDYqTcCUhisX+6PyRBdR/0yzY20d3EtVlGmd5HAKxDp0IE
 vW4MlvR9JFFjPahg6Z8QP0ID5r4t3uA=
X-Proofpoint-ORIG-GUID: sXnnUYBWCIq9n4SZ_u6v41RgimMrETGt
X-Proofpoint-GUID: sXnnUYBWCIq9n4SZ_u6v41RgimMrETGt
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d7aea cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=QQHpjBfj-xLNFNq_BjkA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:15 PM, Pengpeng Hou wrote:
> tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
> be enabled without the required register-transport implementation
> and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
