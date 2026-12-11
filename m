Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989864;
	b=03pazMaruyNqq9XWTFXqgaK3M0rL5C1dA1ginllmWXmKn/I8U9mgtaYFCwPbEPYiCq/7
	 XNLGXdYcTzYY6o1wOKNyJyshaHFUf5BIV82VEbGqdXzIjBjOtgy9z0dQZMGDwPtm7A5lm
	 /aUmerY847dP3101uLjqI5qHRCy+naRNyOvSKX6LlpqoJipXyY06413UmjHYJZALSPv0X
	 o+lkm7Q9kaObZLRmEYOL7hunMVRKOE6/rgJnJm05PGwUk+lWXVoi5PrSIWE0FBXSmc7ui
	 qPbGlcskscVY10k71iRyE10O92TVEMCCZXG6reScI6vSohgr/cYLKQ15KBGVAcnXL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
	b=A8RNWfc+lqbPctzy3+5txrboWMy36HxHntuKfo6YU7degLvAIhsnW32HoJ8GWgogd371
	 qyAFiLK+1TD1UFdGWyheAyQ7qxy4n3Y4ldve7FKVJQ5mTpStoDD1TY/CzmalL1mY3kcUl
	 h7Ydwvu8d6k6Yf2NvN2zDSNqC/PDw6G0h8mfvFtZ3w1Yv4dyJByi1k1+yZIRk3Su+STXW
	 pu3ZihEAbKNhCLuZGq9hFjbnIfRal6PlfgkWVMieNOrM26bishzZCrgjlLoWkKDsewS/7
	 kKOAteCrJIYUatYo9pdGPgWxDV7rMFNkkSlbG28ISGB8smSVhcrJMhix/BFMS+75vJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE93606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE93606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSxs2956589
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=; b=aFD2eXZQmd2dqmot
	9uFnQYOcFCkWdTijGmTRA0yrQB7o1fDrpi2q6WGTGRgrVQFuJ4XuqDUD7DTriP3D
	LpPNADUvw136L3EGfm2StVuDi/qMNpv7Iylbwec347hqNabDU2Ms3C1Js7oHLmxH
	CEpiKfm+3SGGwkTR54CZIZiba5hwooUAHFEnoGsuGiQTc5fIbYzHdz/qEoKLYfa8
	zboN/H5gc/CRe4NY251aVFreMn2VFo3EekZnWj02OOoco3zFXtV0rRtGXHqThIcj
	6O4bTyuFlREvbTxZkV/5U1hVm6p5MuB6Vj/G9fXjISaWR2tO7qKsHoGubgB280m3
	y3HDbQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2uga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2567541cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989861; x=1797594661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=CSXay+p1bMm4dBt8ErhEuIWFLAcqIVSXd+zZ/9ul3ZV6odEiYGIks/vyBfC2oMgeE8
         KoTmyXcMt0MuoVbXViP4ed5wPBsYQyVSM5lgnhp3nsii0k3G9Sq3w5A3yExScq9/nGbV
         cJQMMmyxOLs3z67OOH6cXu1rMu12PmCIhT/+ImH7WGcgZoPV+sHkuEEqcYmtBw0o+45I
         k4ztFItHv7bs5QFKev+HQzIAMD2XI4PvxVirgvTln6FFhf1LDYGC2poHyEiAB7MMyWVn
         RQl7qfXtGwsanZcQ5MsuOaFwIUtTOzMNgvB3a9r0/q9xn1Rn4teJEfjvp+FAEgDqeI7+
         JGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989861; x=1797594661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=URVSN/5r4zaoWmr7r6VNJHWsZBe0qk1SHu9v9dg6hp0SmXRkSzNHXPVizkmmlwz1f2
         74+0iNm3mI29uZzCknXBFm51fAD9rd9yhx461A22X7GHsyEKYKCaqOVDy6nusKJPaFlO
         UPXc1Gz42BejYooEUKjfAv3p6p4Q88HruqpRY+9pCE209OLodJS5PQdJEsQa7Lrja7sG
         h3a0wX6hTGcnlQ4On4KdbgESVgajGgnjjKjdRmfSKayrn/NZ1E+KchItedyw3QuwRDgW
         Bh+Agv/wOKQGZkvr58QqfTjlVo3ApCQG3AtkHDs/VAck0dykvTP2oiUn1280xikVtkZ5
         HIzA==
X-Forwarded-Encrypted: i=1; AL+hErER9/PwMTng06SRsWiyfb1JQ+2lN3Ti+9fycyVfdAhR38v3u4VnUTuYTjfAk7KZkETgmoTTh8fHwJ7c2+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IU24V3QylP3Coxij2r8m4cDI1yBv0Nn0BsD5IQllBM8NWvKzS
	zhlyTJopxnnOumK5yiMZNfoCFvL2Ow0njVD5tsF7joGQ0MHLtU9iax5prOPZLlOawd7oXt5Ey/B
	og+TYSuvIz9hg9Y1EXl02hxY05lOIOIbsUS7E1EWkXK9Pu0yN9mY88lJ8V3Rb3gbJFtQ=
X-Gm-Gg: AZFdTZe8I3nqwQkFryervSQVeCThvzHRZwD9siRNqnT5JtTpd8rjcnnvQ81zpxPjzZ2
	k78uyvMUKTN34oKNC8bgdTuHiqrdC5L/36CkzHI2TffQ7cOTePZHOOMdfCKtlgKwM1H0fUtQ7oh
	xi/en4j4ONHo/uFXwswiPEh6QgW4Q32i0cGXUVD9wWw3pGIdZoSY5jl8EnIg6cNUuTMkj39AEvk
	Svpx8vtmGdfWqZzaI4ich18ocW4y74o5c3LeDN/JJAHiEv8Dzl4I7Or3udiLfxSogbYoPPnwz6O
	Z/C0ODkVRgtVlNnX0sCkIhHUSysbehEziUiKt9Y/AfrX6rNWqJD/T1UiWG9nWK3DdoS4eEQcS9q
	EJTYbM3/kqYMYqwjGwRBNOcF5tDzXSPEpXRzA8d7PD0AmaIzy0qNyfDH3Q32l/L5Ek++sWNY=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164522385a.3.1796989860708;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164516485a.3.1796989860198;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a80sm72073566b.8.2026.12.11.03.50.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:50:59 -0800 (PST)
Message-ID: <0bf45919-d96f-4142-aac5-d202f69ebc71@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:55 +0100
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
Subject: Re: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT
 leak
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX2hlPVi3hl1+b
 pdk00MqOlRbE63kIHkphwU33a67TEuWzlpP/3yUirkybJWv8CfIJ0dE6Vl+1O56fc0axn0Mnmbq
 ig+nLgyUTmlQTY84yjthmjHIu536v/+ibiri3LIdYQcRVQcH+aBiw/mSZgROJaYKdifZNeXUr7+
 yVhR4feVpT91sqTGGQt99xxdEZlfKLV6yGQ8U0nMharyaUWopCnHFirIMdyiVNgEYrE8DA8+lSH
 CMzHE9UbNxxroWrtV8W7HDV8ytyfiYfOG1dcd3lr7xaEcK5s95xwfNTczppPiNjGuG0v8Krkibs
 oZsn1qLS0GIcmJcpGc9nS/spbcenMmP3r/nkhNJ1bjV/HUbvpo7sNTP/tiTVQTod1l+LsmUjTk/
 NplhOxZz0WEQbjpjG/q3wAnIXU8iCNbNz+Ic1jaMRS1j1uCY6bRNwyMU5biO+CaqrppoF8xUKff
 Wlw+TM6uU/x36gKc57Q==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1be3a5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TNBR2Ax_Vb6X5Hj9ytUA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: GjKx_A2gMZmnulj0dc7wALqMqrPV1En3
X-Proofpoint-GUID: GjKx_A2gMZmnulj0dc7wALqMqrPV1En3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX743OTC9lyOUR
 KeO/oQeO/g79K+nERBtODg8fqhh6chFO2T1bAIzQMQXCABDtcWTJnUx7EnGKKwfwwtmg5gzjtRV
 +OSQs2GLh7ST+Yeth5b2qsHJiTtRb10=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> A 2-step palindrome pattern is compressed by the "ping pong" detection
> to a single LUT entry, so the high and low indices of its allocation
> are identical. lpg_lut_free() treats identical indices as an
> unallocated range and skips clearing the bitmap, so the LUT entry is
> leaked. A single-entry LUT range is also something the hardware must
> not be programmed with, which is why patterns of length 1 are
> rejected up front.
> 
> Avoid ping-pong compression for 2-step patterns, so a LUT allocation
> never ends up as a single entry.
> 
> Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
> Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
