Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213900;
	b=tJmRQ6mTQfWkwWR4jO/YsdFcUJaQ8gdFJZ/zBEA/4m4x002TKuZOFz7afIORTygzTYR4
	 /SAajg9zSr9S1faIuJMivw9gSUvlLhxwGs1BQ3H/AefPihyMw+e04DBwC658eOXZ+mENs
	 u/2/kMEgjl5RQGOH9kSYcNWTnVHzCeEfBBrcdVkd/zOQnppl6RAY5b0/GyR9oyq5/cibJ
	 2hrVVyy4YOdSjfafC5a4uB4mb2RR0MdIqNKnkvhUN9CqYcvB3nTzwOgOC21fpWx3Z1xvz
	 ji3gMy0bFvsjdl+qPL3SDgGqTPgtIZU0s/TSFdv/lpN8lWp4me7D0QeVaIOBk2QTmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
	b=asH1nPsF9DDL3AWMmK+I4XpZV9VSul2Pjk3ugbNAE2O09LPHLndNQeipAGusv0XKnI12
	 jD3qUzkNx7R4yYGhOusb56UzHobMHkb3IDfJCOoyJ1LAdsmWkLl4TaRzrQEQCbDKDY3Ff
	 2FzAcPSW74HfyE06TXO9DUvWpOuIakZBC8GngcrlTAaqqbL+O3aCPGb/LEfozZPMK0hpX
	 169T0BLEYZt2s7vzRUXwA7EbO0/Gr+h/fiJtveBQYM62groNBw5xVvrOZ68jnkObCWPs9
	 3KKKej7zjfseYnBG2tw9pH9LAyU2FlVyBIa+VBqju151BPZXt5QBY0dkUzkQIn6lwYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27CF606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27CF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C0GlV018820
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=; b=afZIfq47ATvGk0KH
	dGsZLVBfSbagyLck7jCEfh3mlTZ43Y9jzL5sTge7UElS0TON9nb+g/vpeW1VDW3q
	mPob/GKC6AWMFmvEiSCQ3gvWaETgMCfH4x2bvjMLCxFYPbtyn/qJAvdp6PZFkJLw
	uZbrSTqcGX/3z3jNbyzk8VvFKYP9dN6BSF2ar7qC/cchHlS5kFRX0Vl2g/e/JSkD
	FDI8bSQVBstK/uvxj4q3GfL7N2TvZJvUA65XrFLdbHC/xKtPt/5qQHW6+rOt3ITk
	SZylLI3NjSgqP7Mv6Ln7y+3syaq9Eyk3wuREqy1k+TqG4yPAMxJOSHljfxHE7vgG
	zz+9JA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bf98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:18:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94993a54a73so130435985a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213898; x=1796818698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=kJWAsdh71CysEjoG+eIS7jqYntUAVGVmBxXWqTh/xKCsclAtWvcACDw0yOeRmaHzc0
         I7jKVIusIb6fwSxIMRrEncPoZ79eePd830bu6hmdy5sl2QQMOHXlmO+5rkdgLam/6oBA
         qBWJiRndRYas+aD/QW8GwcCQmWGm8cRCTgV7wK10nT6Fi1T3txuzakvohhPqaUGz4TAT
         upxJwfxezuRnJxbbR2b8a6ivlIDlm6tba+0Dsi7rf4s3zbuYvHnhT7etN7tsb4VRmDm/
         ymLG5mGzoeYnexf5tLQGBvZMo8+UYaUZu7fHO/LfcWsekxJq6yE1PiNju+74GpHDjU/+
         K/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213898; x=1796818698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=tmMzAMHsSlB3yIya8tjIVUwkqQNkBf4z19kU4v6IJWwf+Hu6tcejG5ssAOZtP4IoRh
         WSwtk5CuJxikrHzcZW8cIkQrGJK2XGbqfCvDcpw6cztsw8Dei9BiH6G8OdJaF1jyXYD4
         mEOugttMOzHLsgil4gSlgxbMRNqLuo1Pr4SO4PXlqQSTD62vS1htW3+uv6IaBNTlWQ9U
         Tb+bEp1DOkjCV0OINudFOakWld3WC4W0UpuwTrydnqUYBn+k2Mjdhyi5lu+eQFXu3JOr
         gFCgYV6P4VvA/cpdRcA9u/d2bJ2FTftH5hyrfMHkRYfcUY2hbjsC46ARqFoYmvQ+my8m
         L8tA==
X-Forwarded-Encrypted: i=1; AL+hErGoWcmFi4uumJfnZgbG/7Vvu4zai7Du3KEUFTMbfA8JJMZYLcbOm2S4QKS9DaOTs/RHgAqMhs2sdujK3hM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uMz2Me31jnMxss0PfBWRb+TYMbV0IG2HqzYOP3HL2qgEAYhlK
	SYYSX0aM5HDHdn2wNtpt65geXgHP9SgMgEAjIo+Y4qfwhaJOAibjK5bt53xBOXjLNoyP/apMl9E
	xgJaCLLroGSrXiedwtYmU4QlxUoRgZTyDqTl9rl8tmcpetfcBk0/zJz/fI0ogBPHuDyA=
X-Gm-Gg: AZFdTZdonKUOD5m016ZPUPlFAgJtXhD4pL36+g3dlHMS5IE6Gj4tfyvuGzLLFv/uTgq
	420igPeocG7VbGWsCXF7tx8yGIo/pYv+wMAluR3uONgGPSEjf+auI1ZjOlKUtxum+YklD5w3OHo
	ngjGiI5oJx+BbCuAEeGAOqJpzZGG/+ZjqbPA8zrZR/n1KHUCToBNuStgiWe15e81/xWLJ29mkSp
	fDggTRFOKvLsbWExRcobUmDdNi+M06/nxqVKliIXKCqTywKJPMVHxIpxI4u7tO4+R+2pHpHKfA8
	CVVPI8fDp6IIos0gxwxC8WGQFUJ3/CNJiMegymLbu2+rJBl0CGPRWZmFMYBLl1KX/xvgiTKHHRq
	8CyLIgey/bOhIE52yrPhSIuBF0pwtayQm56dSnDHdikkBat7yal8JIanILIcNDJClL99ZyA==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558733985a.4.1796213898131;
        Wed, 02 Dec 2026 04:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558727485a.4.1796213897681;
        Wed, 02 Dec 2026 04:18:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342699366b.23.2026.12.02.04.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:18:16 -0800 (PST)
Message-ID: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:18:11 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX7gvCgncDXrU0
 ZgZw6usnjPZB9HsLdOZIZYvnValmrvGcm9wkD6nfDmwnJX5tnoqmF/Cpb2wiJ3pvG+tg6+uXDnY
 kP/VAKc8b8taEFX+cFbmrgbbsEs0aA3rv8vR59aWcdPme8zsEiM8uldyGNIcTnupMqzxU/YZVK6
 6iQ7+RHvacvucGna3ogS7VgCA9M9/scFyjOQjZhJnEk+6cRY30eOEoVi9vHh5zlRzKki//kwtR4
 vlvkNhyeIwaCDMsd3cNh13AlDkyXyt5wFP03SD+J5SRmOJAZOcl/i60vfDnjK2Kam03541tiUcc
 PI519+EwRmYCgfJWOXh3K51/JJqHL7/IVt9OhkOvPpZp16kUxM5tICZch0htJLIvrohV01BC/lE
 xjR6cmFKmJ5BptO3FZVZeuIWN8wwm5hAqClrYhIh+Uy9UBbBxFb5DYcAT9EBYzRe9rGSVr0ggyR
 y+DFpikO/xSNGMyTCEA==
X-Proofpoint-GUID: spwo3GoB2dnZzgjdSQpwXib9sX4pd8Wn
X-Proofpoint-ORIG-GUID: spwo3GoB2dnZzgjdSQpwXib9sX4pd8Wn
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b100c8a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rkni7ciD8VbCVJYVBPIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXwZU7e6wvHs1V
 +/TbdF0QWJNYl04j/A279lSRpNyW31NrDOxC/rA+5oAJPGT6xJRo9TOOq+xmhgrA5rZ5PM7PCNj
 jB7PuIl4BzT6VBzO98bI5YLgCsve8WM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 12/2/26 1:15 PM, Konrad Dybcio wrote:
> On 11/23/26 8:51 PM, Taniya Das wrote:
>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> --- a/drivers/clk/qcom/gcc-shikra.c
>> +++ b/drivers/clk/qcom/gcc-shikra.c
>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>  	},
>>  };
>>  
>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>> +	.reg = 0x20028,
>> +	.shift = 0,
>> +	.width = 4,
> 
> My robot found out that on shikra, the register reference claims the
> field is only 2 bits wide

And on talos

Konrad
