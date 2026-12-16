Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421828;
	b=RbHF/dL2A4UwrZFHnTKZQtB3gkUWDDd/011u/jHghGphQLFPTyYFiqq38v5ATprHooDq
	 J8Z7Dglsf0Tz0seAjwAx0PnZXxIC37vWR/HNhYFZw8/+L2qkJISx9aHI/q5bail6mSqmu
	 60v+Tajl51G01kMCVlYpdBGtacflANXuvIZExK+PdxA67sUBEwK9PaHoq/xqoyCdsaLNP
	 tLMq7SrLzI+T834+JqZRNHssln4wbDeVdwCVIyDwXs0WmBs8l98ih1vSDfE6YzVKBI1Wx
	 jyHy86mj1XIUseatjtBiOGock35sWjsEO8uX7mdkE0l2cVFbeHtbqLGR/XJMvT+MYpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
	b=vTTR90r7Nw4X8yCC/mvl15ZH2s1ciAmGOo8FJ2yvcpuz/1g3Al9FAeWfcAyWabszqJtz
	 vRFGZ6aTQyJjWpKzHkEnIhmouH25AjwkQu4+d38lPRqgehOOFdmiLIE8iIeJTICNtL8Vt
	 PVqOMqoeaiSEhJZwPMt0w941/iUIR/qkkid5WnHr/dM97XrjM1FO/MeSFLfCN1WPpshd0
	 H+/uXQlYBxXCpyHifq5rqY4AGewxdUo5K2RmHF8Po5vVP/zNrxgWPtal/GqPaROD/gIig
	 L86u4rUziyel59FA1f8YZewB1mSs8JAlR1/JIhSqR05wEiFLASI3VnIXIjoSFI/0TaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5769F606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5769F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbf29900153
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=; b=Gq48VNqh3USSayiT
	mSdKJkFFS6v9CKQRFZE7wL41AHDvNBkoeZ3MZgwCuoooEF5f4pYOrvyvArHUEgoT
	B+aRM1Ry8K7MyPNvr12g9odwD3/Hg6XLOmVadUU0O4cf3PkAyGNsrzQkrZ9An8Qj
	B6bn9G9aWLTgOc4SOc1BUMNoekM+mWoOPzpIlKhF0JD0HfzrNLxBadlGOgkRe143
	8bEn5YQxjB7f+x73L6Ipj3wI1p2xna4oeXKz/3X8YT+TyOxSOP5a9essyfkCum+y
	r7MhwGeI5K2qLO4nv9gO2cyxdvrlDTeGeTSWSHQbFqw1uo1VRNCE2cQEsu3uc6aL
	vlNyug==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1snbb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so2305771cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421826; x=1798026626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=C12fQjE4sUxMMe/4kNYC/ksItPeZ8k55smg+xo84r+p1tmUvq1eveKVP2qHHnSOiAF
         o3sDiWVTPyrYOuI3P9fQwQeZXII3WSiajRLggv7cOr6IyYVlAtzO839XE/4LRpf19ojc
         bmsIMWr6z2ciEtzGpOJ84dAfadrKpTSxvA747YNEFQeMuSA2Tx8g/uiAC/5SlzH/Ghaz
         xzLWO7zLt0AYq55y2Dd/EDjwmh3me7RQRH6xyzY4XQd/Ym3hN0+zjXVW4qgshwCu0Jda
         IDDxEie2ViM5mv8s4phODz3G/k5muRD8q+DR6V5NfgKQVmOXof49rmXA0MDhHsYTrdnz
         Rorg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421826; x=1798026626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=A0VwxiHxVPb5/EfMxSNMblynimcvwkwQp71qBPc2D8k+5YvZQNA28K9NesDjfA21oc
         f/W9Ucdk1/Py2XGdAmM6PQP4/DCggsr+EcHs8pBYjVIRhRStgx1TN8hxa3gMmODJXCnA
         y7BAXRpWt/wHwq9y2MOTeZM25QZ/ondPTLzWIqFnlhVJhWMWk0B7maS2dyQy5JBD6niI
         Inn+/k4PN3GgWy2mmQdnQiGBYt2QwcAPpOLSX150pp8U3ExTGfgAagPUoohxaxAciLun
         3VBzFK7lGf21HV4hyYepzSp9WKKHAluBK1CfgWZy/iA2apdUSdeHTc/LfgKW1bgc4h+j
         pU8w==
X-Forwarded-Encrypted: i=1; AL+hErH9F6Oo36cHZpjnn2mtFPjPJGYXlidS0C5hhOurIQnS8XfgRKb1ogZfst0+lcwrxloZD60B3IEosdmgcTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2h8OLMh8afHFAuWx9LkZ3HvZ8w7zYc59aL5lkZwrv7BuNNTv6
	Xr6o4UlrIvpVtLqD4UacOcooQ7dWMqjTaNV7OAk5t6RatOLs4aK12l38DBoi22p7XVtHdLEnYAf
	SDLDOvRgFUHxOrDpItMr35M2XFnfsZkcEjYuDWBdyqG8c3w3YPHZeE7dMcqWiVlU4MK8=
X-Gm-Gg: AZFdTZf+kJiK8Y9ho1u5Gdi/MJWH+ulqCpgTmXKQL930gkqpZU71uHJx5KWmKp4zQD1
	JRLlp02AfPOelvneQOBwLuxVq7IfEX8uYs9n25t8lpClYbnOgr40XNnNCuuoX1H8i7GJE1/qF30
	1W2cNMaZSQqTh6wrWFdTYUP4WZHrufWXLFWa5tpgXXFVxLDQWLSI3ElPOIpcZUUhJzxUIR624TW
	HD7a2xLZnBr70k/QlV+5pOJnf35eyrUZbRZVgYgKMEqrYCFc5rfEIdbmclKhd5mxMeLBt4qMtJy
	QzB3q2WYa+oMpJ4wzkzOaz+BNil+boGSW3/Mf3AJkxxAOomjQepvDBD1gywwSFZswSdI9w/c3M9
	UwI3esd+ILpOhQdBj8wif9T1HpqfiEAWfs8HV2eFYVCCpRk9jW8Zym9H0wzLqxI4ULgdiGzdRhf
	eCiuUfcg==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45441441cf.0.1797421826282;
        Wed, 16 Dec 2026 03:50:26 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45440841cf.0.1797421825594;
        Wed, 16 Dec 2026 03:50:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1b4esm71780166b.43.2026.12.16.03.50.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:24 -0800 (PST)
Message-ID: <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:23 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: serdeliuk@yahoo.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX7lAw8Pdiaj0p
 qsLj5oO4sjEfYFd0hPBZObcB9aYpC5Z4Sh6qy6qZbWCI017oqLQ5/WKdjZ6ThQs5rAB+rfV4aDp
 ipQXMAoWf4HW+gGG6r4yRRf7zj6ciMP+ebRtWD0sqHkivLTnO/p0pA7OlGuQJr8xrUGosTFmtc1
 914sQpz5s77LX64VzhpmqnAn/ImdYfWs8Ql1txw0LZteY4Lusyc8G/bXV3UL8iqZ7eBXolWXT3o
 WKaakfepe4ldHxDGjZPFyy+/caKnO3DTVneMERQsWV6/38MVOA5x/ABebteLp5CLUQMAMtLy15I
 zfkQfttyQOAj3GJI5P890Ebv/hI0IsDnDQPTkn4d0tCZojNDNW6UtZ0dJD3Q9S//bR4DVA7joJP
 cfJ33XlNql0ZUtuEyT9loXM/r2mpvU7qQmRaEJMZev6OJkF31rO8uNpPjszTPQr/2XvbqcdVSSd
 r1pIC9146ZKn66/fuZg==
X-Proofpoint-ORIG-GUID: KUiL24NiDI7_fOxarAzDQ_V3UVgmIOlL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX362OaLdcqOn8
 g99cVAVw3C4fAD+vzOQS9F3/0KYPsNb2V0OUqmTamWf0FV25NFMq1PXAmoQhWr1gmReUv+jWs0Q
 WY6F4El9Zsf1YO1RazCen0MCTzxGJjU=
X-Proofpoint-GUID: KUiL24NiDI7_fOxarAzDQ_V3UVgmIOlL
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b227b03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=CjxXgO3LAAAA:8 a=FqPoy-119Wrno91gxCsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/16/26 12:37 PM, Alexandru Marc Serdeliuc via B4 Relay wrote:
> From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
> 
> The Zenbook A14 with a Snapdragon X1 (UX3407QA) has an ITE embedded
> controller with ASUS firmware at 0x5b. It is the same custom ASUS
> interface that asus-glymur-ec uses on the Snapdragon X2 models, but the
> Qualcomm derived interface at 0x76 is missing. Its version, event, RAM
> and temperature reads return 0xff or wrong values on this machine, so
> asus-glymur-ec cannot be used.

Did you throw a clanker at the DSDT? The Hamoa ECs generally need
a temperature *input* from the OS as they don't have a side channel
(unless the manufacturer only relies on an external thermistor..)

Konrad
