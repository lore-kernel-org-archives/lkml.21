Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638483;
	b=L+pyu5TRgw7D1OpB3u7tSZK/SA3ywdUEZ6ERLBPduQt/CTU6lILbU+Ur+poadzFces3V
	 4ygcS7eDdjw78mE4olEb0qHmA6ji/BL2G9BdnFSE1fYZroO9sEiDW5Q3oxBozBYhHP1En
	 7Uo8fjFnv4KPKtjHzCmTCsMclI/0MCDvEHQjUqpU4YeREyEFfVGSreI6SWPZyQCpNvSkO
	 jKYp/fTmVRVklcjKYq5EcqsmAisLA82bHwLHTfha0Nvq65QucCb7RA4Fqd4ZxqI/8n0MF
	 IyM2cqyzg/HJmmhdFA4wzf+jsU3vb2uVpyc7YvkzU2cJ5Pu8R1t3AJJydwOhNC7RKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
	b=m08r7qz1Exfrh2pjhYFoLdUJcbAhRfLtMXclY8Evmpyy/Bo+szgdO8nSNojG67/joVGc
	 I19HYf3ampJZux+GqanSoOAGKJN6KxSoa1JKO46sGn5uFykUGsGE5TOCbOLc9MLvGM6W9
	 /U5wNFPcCvMOCeZVk8o37qskjUeY/uVwInZRGrrcOeOEN7jumFJwdzNL6EENVuUmDx54M
	 QwAcSMJO6H2ZFKvj8PhEpo7+/e5Dnrn35CqTiaF/abEGJIZPBOKxy7cn1ISh3hOYPBXpu
	 cSkvLkAWrRBdJEzMwtO9zYYcVUSE2ayhtArxwv/NXyUgcol+wuaNy1N6JxeN5Hw10XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaguVyIJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ij0WFGrF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D1F606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaguVyIJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ij0WFGrF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791RAI4066843
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=; b=WaguVyIJT+zsKB0+
	GQdDNtwl150fJ4l29jojJ4x6c754cyEa+2JgKIMWXvB5iigz+LxAtoXvH+lAgBRN
	49y40Ljyl80U/fxF5u8zuvHm9nWqjgfu1M915xOY85J+HrZ/npy4Oxb7TA8BJ5TQ
	Wl58RpBJxQb9P2kYSjLYO9QwWzYKGsi7UfdrS7JJY6ygJmb5aG72VbXUkejQK5Kj
	qWJa44c8ig4hQUoAlvPQCo+7PWFbLcOn0ZrUwy91SdZWyG528o3w28IdNixWh6Gd
	pHX6pMVr/RRT24TVsynFllF84/ifUHhehSaLbLuYg1i1uQHeiTB9MuJPXrju1UyL
	bz0+MQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g9sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:14:41 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so5125211cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638481; x=1797243281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
        b=Ij0WFGrFPUHNgQdZWZG0KJPeLtxRPqkm2ZO+u8aHiKkPzZ+RPzE6b3MQ14M/bj7f25
         5+RF27xem6TtW7CmB7NjxiApNQOXw7BcJZh8vH/ggK9Atuivh/spQMeUfXt2HwU8fTXd
         CInA+tulRWB+ckLXOz3kQZIVIGBkZYNrSuaDtsUGdPX9ca8LDte97zLNCjjYl3Ab5htJ
         AhyYlAqL/7Gdjr9al/R/VPeCqdrZFFEWzBvqEjPEehUKslbcCRNxL+dAuXbSzOGx2PS+
         BDtZUCUVumAyvjwvgQMINEpiuJBL2DBkwW+toQzcvb3pzeiU5g5u0LoA+AHj22oQWbwX
         kkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638481; x=1797243281;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
        b=LQdAjc6STdBRFdKhVwPbLQ69lkE1JDp83ITTPZIdue4h/wAZWHLDpYRpXyPAqVABry
         oDv6XaYKWGtOcafCEkKIAejuLFG9kx/lPDTxR06JJC+m0D3nf29um2krGVHrF4gPGXfK
         jJGCs2zZ6OxFsx3953dSrO2cq2wyihGAntaIyuGR3PMHG/0O7dGtITo8v1Z1WQOhmgim
         tNlQWw2IqCNgf4YajXGBx7bxlTT6JGoeEj419tCmZY3UUcZUBxv6VUlG3qvipPkwastI
         mxP37GnJcyOQyjZbJLvxayVC1UeaKtpYQhhJFIwCtLY301XhRsCwuYBDWdqxiW0pxgEE
         kszg==
X-Forwarded-Encrypted: i=1; AL+hErF9F3B3aUKg794MZ9pZv4rQIQtMli0lUh4tr24SDmIBA8EmnBJ95o4kxSCawLT8yk/5j3wBSBUZv8jmlxQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ABDnA0qwJEkGa4ugKHebRDVQ5h8Jzq4XtjQF8J94x2Lf3nKho
	cGt4EnaiuH921gFGFRBSrOtclPu1Rnszf8uteWBkY9iPby6N4DJUOsS2GgcWZ2bCkj7FNbzjVfZ
	4BfLU60Z/NBtyVgsNclbeuOp5+uzcdpiEHgxDKcxvw4YnfeCAxrNG5bS39e+ShwokWsqTWv+ULi
	M=
X-Gm-Gg: AZFdTZdmliIoSRNUp3us7UwqzsRnwfwZFV21NYC0YOnvPpJV+k0jrtY3NwL+O33tjcF
	1Cqmbnd+b/GqwtHVHvOes4JyLVpVaCEAAYvsl9WGnYGTzsQ8NRAtVDp7/hRto2gY+1zYtstUceM
	r2hFde2qE/kGsg0Oa8AQFaCVJHfoFDYYjL4vZ8DY5mvC6ZUy4CXxrHLBHbEyrwwDo5rxEeUVt8Y
	lB5vSn58avBInEcp7RZMqMI7trFbtKHNac6t0jXWrD9/54JsOxLc63xJRSTceRb6xKMBy79AQ7i
	Tz9jVaSVWJ/wOl7S1oBP2/ncv1XQnL6tCjJJ1Weo5djHiSNWMcoi7zHKEdyU5Zu/phECsnmMvOU
	9C3SJwdZy+X5DVBC4Z6QJFaoGaE4dH+pqrOU2CYvYZ+dcswvJkRQaxRDEei7/NSnltk5AZg==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr112507741cf.3.1796638480575;
        Mon, 07 Dec 2026 02:14:40 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr112507461cf.3.1796638479912;
        Mon, 07 Dec 2026 02:14:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64dfe3sm410480966b.84.2026.12.07.02.14.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:14:39 -0800 (PST)
Message-ID: <b5afb78d-3b17-4cbc-887f-1cb85726885b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:14:37 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
To: yzddmr6@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Melody Olvera <melody.olvera@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX4rYysFDPTTIn
 pImqXpQW/tc7PX+ASe+zkPF7A3wsYMb3ow02sDiDxF50yDrpt8CbKU4CmODU4tBy3m8/vdYP1Jc
 JBQ/5mZ3xA1tkNdIA0N+008tffLLRSw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXw9Uw6Oqmaw1v
 TQu5/WTBuQONQWl+bB/aDXNWGx4cgjA9TQFc10xkjSJbNOVBEPkT+WX3pW1vXAGZikQv0r9b5PR
 yPe+rXanris7kxEEW6qrS4FCzveRn00eDS43iMm7w87saATW4vsz2OaZ6oNT0K6EHmaJXS8/o5X
 /3IZtPjL4c/va/9rglrSPzPAG0lr342psjPyxPKJQuPkIzrPtGC1YOSkJrJv0oj1F5Ea7fJ2v3l
 1iHZZfCi8+vSn7WTM0kBf2xpvgPYoGAuoJyXfRZ5jalZLUeNeOVOTICYqHvv06GrRbVCH6ywh/Z
 KjfGRQXCLKhsoZmw+Noi5qrPi2ELl/yUhL2XTQjuHXPYhquBw0MJnqPB2RMSvyKC1xPX0fcMsq6
 tAJypiVocRsYS00/h4/7JJPzRGT7OWc0+0lVclaSTLbp+SvNOIV838NHqiQLb61oZBV9+bA92bR
 gEfBvwyZI2VhfsR5QWQ==
X-Proofpoint-GUID: -L2xJbLDjFTE-Z22QrpqolfX36FCnR4f
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b168711 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=6iOp1MbQIkTC1Dj65WIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: -L2xJbLDjFTE-Z22QrpqolfX36FCnR4f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030

On 12/5/26 11:56 AM, Zhendong Liu via B4 Relay wrote:
> From: Zhendong Liu <yzddmr6@gmail.com>
> 
> The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
> but the driver does not describe it, so "bias-pull-up = <2200>" silently
> falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
> the QUP1 SE3 pins (gpio44/45).
> 
> The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
> pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
> engines, gpio44/45 included.
> 
> With the bit described, a plain "bias-pull-up" also clears bit 13
> instead of leaving it as the boot firmware set it, as on the SoCs above.
> 
> Tested on a Xiaomi Pad 8 Pro with "bias-pull-up = <2200>" on gpio0/1
> (QUP2 SE0): pinconf-groups reads back "input bias pull up (2200 ohms)",
> so the bit is implemented and holds its value, and the devices on that
> bus and on two other buses set up the same way work. The electrical
> effect of the bit was not measured.
> 
> The missing field was found with the help of an AI coding assistant.
> 
> Fixes: afe9803e3b82 ("pinctrl: qcom: Add sm8750 pinctrl driver")
> Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
