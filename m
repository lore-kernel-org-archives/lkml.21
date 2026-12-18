Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590213;
	b=Ca9i18cEY6YzLcKnQs5o6p2+esz4QvbI2ix23N6NrmMqkkdBysU3UlpS+RjDYog4PpL6
	 SNR819bcTPWSAyQHSbDvpTKgpLVBGh70vlrrxIRIlNlyWbpYQcdxbd9Q74FVIc1suBkq8
	 4TNVAml9zED3Mxl8b3hcbgRmPBoeWSr3zl8Ulh1HOv7AE1LcfLxxSYzjMHyjQJQQlmnDv
	 3sSbpNUIuANgzeCmoeJYBZQvF5kjAzuqcSDIlCicFgfpdI/pezuBMMIkYQe9C7ZZ2HGrP
	 iZtmOyJqNrTJ75ean47GuAVa/dg7kC5nE2w2fUwpaid2wJGhvYXqjJTCmdR4uffpzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
	b=nauVbdE01/5K53+wMJO5f5/6h9bTsRx/IZaPFWEaHf0ZjfVtq6chwiT38DUIRteWodD7
	 Y/0IXFaeQosVfNN/zElIIr54jxY3RI0w+eVxAZeARbqw8VbWDSGW9s8I+jkS/mWnXYi3r
	 D+CH7u0G7WrYGhoWinI8foO16GJEFk5HpQaRf4je/aWxQ5FJq/DkPaXHqHRA6ka+aMz1U
	 mlbFz/QWRPmt0reuHjjTpOu6U0KXxYz6GggLSsASLk7/O2b6kQDa5tv2iQj+CCrLHGjfL
	 pig77RoX/8JOfJ+xEGBKYuq0aGHoer8uq7cuaUE5R+a8tHuJNPfLVF6rU21xvZs1kjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxBPNeGf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715AD606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715AD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxBPNeGf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QMDA482421
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=; b=gL6ii1Wrjvpa1uJ1
	42ZufLphdJ6YUoik71NUMHTOcCyNaAYdbNFhhktL/uaougB5I+IyiQnaAAOlHEGd
	J83fzLGNutPwoz4F+K2DKAGkfZdl/aQZgIkXZOffnJ9vts6JdOmtJyxEW5zby4wE
	KZFTq+EXqygg7zXjiZq07DB8hEyytEFtg480Aon3ZfyM/vr758tsY4VuUmbaiGat
	pFUNVn0Go9SsmjIqwabiWQc7zieN6MfWYNnWsG2eqhYW+4aL2zSXQkVt9G8+60+q
	Y3xgrEN2dPqLIIXInPw+PUAJrdyskfnpd7kZBImzs5lK3Bf6rLr4Qh9JJMnvIVOP
	AP1sGA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb8ap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4461351cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590211; x=1798195011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=SxBPNeGfy866pM3DQGv0RXquNieO4cGHTvQFcTlaakvA4ETglfxj/9rxkbqPHme6yd
         p1omY0GhzDpq7FfJw3UMQNAvMAnfZE+yb0vGAt4ZBsPWEs4TfWgnfCDxV1geCZFWuJaU
         kDlKC6blTp7zIFo+jMVsji5naWrfL82kHYERQOyDnT8wVVqjoohPY5VDxjFfSleYxokX
         aCdHkOazG+4UkfIo8mivFJEaeXq0ZGyYx8+ykkio9XIuPDe+UaEt98cRtRtw7zs9Zq2B
         NTV8hs9DNyGlRbo2VPnmZHeNjWS3BkwWB73sPObY1eR6Gvp4nPKwfYmgQlFOxpy1FgxS
         9MYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590211; x=1798195011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=23b6evvCbSdERd8uz+zbchvFpeBPYBglC/rMtOJTg5MQNE31cIeQFtYJiEO09R1IS4
         bW0LKP30UY0LJR3LUrwFVM44KPjzH6WVqBojA1r9QAmXqeuQq+F3OKEOQaZTrnVQLAm9
         OhKMNQz5iyseXL/3ap8vNYn4Yn3e2Yk58FpJY/ny6N2x070b9Day/WfXCqFZTBPV6n0N
         YPrPPXyaC8NqBDA6DyDRwz2TYpp3l+TAKVtGfRVKCU9Q0WyE4/9VkF55xUgqlOo6UizT
         Xv+2GgA9UWFvZkd6oHfuNCL5Mlre+tscHfP/BmAoqaj0yGs9NQ1MIMke2YsdG5Km59R7
         rmFQ==
X-Forwarded-Encrypted: i=1; AL+hErF98mhvK/7JSrCGulPdY9a8BT+N0Ul2a2K7WqwxFZ+Npb0Ow/Sb1ZwpC8xTL/Ywm4DXr4eL6qtUhuKdJ/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF449toRs6VD52M9oJR+9MOi6lRqhvvvyRQCthC2S2Fatr/8nOG
	pk2Ac6WAp13oM9PHq7GIKeS/veT+EmeN7WLiPhbI9UliUNpm9A8KfoBsudgj0sUrS3baaWgK1Hg
	2sYlmxZ6O3wN0pYMIZO9tXR1DZvsslKj7VUjcz3c70dSWyZ0HUkfApdDTGSm0kdP0tvdIlw25TG
	I=
X-Gm-Gg: AZFdTZfcPxYq+Nc2xm5Vp1b10B3flLUlvibF4NDDIelg6TgY+7amJXmJxGmrfq4yfE5
	fvDwvuaIT3t0i4McJVm8zpM9iYEcrzYAbkU1Ue+M6lm6j1/NQipEp7dNICW96/XUtMjh6I0YSTY
	njFtHtJCMCTzTCEWAdcP4zQ0QUtpp3qBW25HE9SqR4Q51w4pMmMet+kptYjXcA8/9i0KCL54Fkg
	lR+jFC1bMJSkldfB3y5xD+ZICjL1r71UBSFfZYhxZlgKYrRlA3Rw26RQcg6vjwraTKa98MyA8BV
	r7SPvui1dmTAFgM5WAPjXg6hAK1FKCZDsA8JPX8+ru4KxU0u29Eq2+x2Fy1ZEbbvxW6S+v/hy+X
	N4NYPx1nzN0YAMmJKQGY+1eljJ/dj7TqxkqWuiXwf9qglswJFyH/H57685zf03G1SjZf87k/7QP
	ZY9mmo/nRFmsEpxYL1+w==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76403101cf.2.1797590210632;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76402741cf.2.1797590210163;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm259616766b.18.2026.12.18.02.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:36:49 -0800 (PST)
Message-ID: <2d891a52-5092-464f-8edc-d32e3ccd2228@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:36:47 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
 <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX2irqXPwju6AX
 2tucKtN3AktYgEHh2JPwpLzRKmikbZCeI+VUEGuhwfyNI3EtoOoyazcPQYU3FSmu456c0LblQmE
 hl0MdWueK6dP+xrVqB9Yx8MnUDOijdGHemYFN2vEqF3Hp15lDY5YcnCuByAkGUGYqmoVwf0xYfn
 Yv9aAFG5tOUMmX3WT1udu6hThmmGd+MK1YjzBSTJ5VBZmaFOzqv8N0NDrGbda0oma7E2XBrG5EF
 I5waiNq/tuw0O9TZoI2NL7RG+8QVjuqydhWQadYJNq6WapzAe5wuf/QbtNNrHKFONb96rOFKlYu
 hqqQ8sQAIHLfWlBEY0DrA0Uqcrr+Z3SXh2LzWEhTZTQDH/qBwk+NwDr+hpXv4nzaUNzlg3nm5Tw
 dFDGNiaAo1XYbxdsJZXdpLqOUNAAEVBL2DXYoKS2P61tTOx+0vOji9JXdRgAxzsWI/cNEH1O+rC
 6XfvfhQd1blavrVvo9Q==
X-Proofpoint-ORIG-GUID: VIlFyEw3mSLJS0rX-9F-sURM5MrJmqiW
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250cc4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=1w543XZNT9zSpPk5rH8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX53DJ5d+4iX9R
 JhdO0Tis0tMxnqqx9p/Hx8mPjVMiXKXMwGgh7ieovwqvLP2CLT5o0Kf1cRoUnT+qCYCn9yXgOjH
 dH6Q3Z3UISg/dLaFq2LgTETutH/pMN0=
X-Proofpoint-GUID: VIlFyEw3mSLJS0rX-9F-sURM5MrJmqiW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180042



On 18-Dec-26 10:23, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

[...]


> +	[44] = PINGROUP(44, cci, cci_async_in0, _, phase_flag, cri_trng,
> +			qdss_gpio, _, _, _, _, _),
> +	[45] = PINGROUP(45, cci, _, gcc_gp1_clk, cri_trng, qdss_gpio, _,
> +			_, _, _, _, _),
> +	[46] = PINGROUP(46, cci, dbg_out_clk, cri_trng, qdss_gpio, _, _, _,
> +			_, _, _, _),
> +	[47] = PINGROUP(47, cci, _, phase_flag, atest_char, _, _, _, _, _,
> +			_, _),

These should be "cci_timer"

Konrad
