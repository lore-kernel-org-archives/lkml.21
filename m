Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424268;
	b=L+rL/RCdLBk8FFlUuQxi8CRceUFpVEWP+TbodASjLo00FsCARPfM+cAtYnTKv3rjrngP
	 HfVAGPWQYhOUSh7QdB0fM1WFaRl+hmyCUe2rwlzKoCzSUJvtgZAmOkTDqSJ1SO99umvVf
	 uoLS3qBcDmQVnWlnwUi42XLAMv+DYQphd02fxu6UB7tSEWBNU/rMduZIitTvHXO0E/8dp
	 Fe5Vmi6uc7eD21uQpZNORzkPlemBDAUgE/o9rkNl+QxNhpOnKwLh+nWn0Te6j137w2FXi
	 iXUf9LrJCESsfOhLMOyX21sscQ0RPkIM5/JOrCkDZRT2bNSbepmCctYVL0DSClVwzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
	b=XmJAHuHWI9jx8NVyV1hXCCn75x0iNf84qPf/K1vEgugSaGMhanwXbQEUQfrDJ3x35i3B
	 FMq2u4ORpcA8Rb3JKhRe5a82KuV0ovVI9fY3J5LYYZ91hiBm2Ahcrm0cxqIP1lJnY0AiC
	 NYuYEyf+eG2eZuBo43VubiIpUpVkYcHOYS3j8Aoh54Dkbj/8djlyj+aKj66UXDeFTQvVF
	 2+z+w54ktIvZyEEf7X9bkLysTLFnYeM/3JNLmmalMcH6l35vvwAFgjvLCB/epNM2fxYjq
	 kuU1g7Ypjq6dRc/yvLVXh3gV0Ao4s3upyshw4KAYogLWP9zOrbxL2ou5OraZL1ZUUxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gniozMeO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HimlT98D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7548B606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7548B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gniozMeO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HimlT98D
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbX421405712
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:31:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=; b=gniozMeOWlRVZfcq
	LgPe3l9rT0fYTmQwl8HpYgwtSNVaOKaMCq39oTMzbtoFo+w2YCnovwOtzPw6lbFn
	oI7bA9EIDQPOE4DfHIkkOjUaVgroSHcbkh+TfOvgs8g5NQGc7iKk9A5ZfPw+iywl
	/+zVy7I8Vg3D0Oq/P7bpUKycjOl0VFQUoBDUVUVE2CyuoiqB9Wb9K6sfVmAU8CQW
	3rPT2UCin/mJYcuoiS0aVRqtP1Y3nD1wJnUkSMu2d5cF/+sBjMMVTV8RbaapppMu
	oBaTkItp0hZTPsFqAoDfGzJe8ti0mqlEY726RL5bPfA4FziFQfXICYcr2gRUluGr
	7+mL3g==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bq31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:31:07 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-7ffe90b2cfdso496404a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424267; x=1798029067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
        b=HimlT98DpgHKCIHDURuesd7+xI6QCTrQrx1Di88tlUxqUdk39lS7w7Yb+vL6IoA3s3
         4SYJJeJMOaGFPTjazbu2OfupYTAYd89vQSMR7zNHAgKlNaF9Ld21QTAJ9jJbDPAXv3eu
         JNGNb7tF3kIUaYYqADJusWf/9A0IDlq5kyEO/7wZSyo52qnT2DHKkM1l8dnIDNbnurW+
         6z6bY2yGX8EJFe0DLrAwZWAg9TBiHv0AQURG3F2iwv1823M0T9DIKIiNd2u8iiDkkz2m
         7kcsMJAQ3M+3TL9edn1BbNY4KrgSKEqVvwtTunz617/zTD4gvpg3ZXAeCcNEO27nWLnd
         H99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424267; x=1798029067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
        b=VPQgQdwUFGQcWWnEf79DCp70oqBc5GWfOuFyAQnjwXyjkgnfpMEdWhbXFCe0kCHGcA
         P7BH0+h0E6hvjnt9EihV6lMjmGaw21fOKjY6+uyYAOwWHy069Pbzv7xPsqcg508ERLb/
         xcNjFhe2q9+P306htIRlXKDCzZW1YTTzxZmisR5S4IRIB/Y0I8daoO3PqSG6LdXsrrsF
         6TyLFu2JhCNnPDKJs0GQrCTtjEbhkqTltZfJ4YuIkqh01lec/7d8GjGIBmKDuLiK7ZJk
         7oKoIuqnfMZm6qe/dJbL8a5HJhkYYFj1JL7tAsydin8dVALRqomFlHFel+dAw7GR7Cix
         bi6g==
X-Forwarded-Encrypted: i=1; AL+hErEvWp19dY094DCNf5ETCfBC2C5CTiJM/ukQGW6kfcMer9uhF74MjrLCFpieOHlMCzvKsE0WXWCTA5uHa7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQVtTwPZX8fzaJL9BbLmTAkHRkhSNmQAJMnD5DLDM6HB/hlHUR
	eFO69JUVWd9hrWaI8J2L+HvXcq15Q8oLa+BvlDJwWAuz5NMl5TkUcOgqfCEZVJi+6JhyoXUPzr6
	J+rgbx/trQRQC/rszfKXCJqAnxQ5m3KgKd6jnZDehkr1wV7HunBsqw+lMNuVA9HLWQpg=
X-Gm-Gg: AZFdTZdn3xDCZtm7Yyv1Tj7geuS/heWcmIL7oThicCIeu5Pto36uKwWHyRHbOJZyr+m
	bsChpaaj+/pvVEihEErW/pYlm1/ccwXsXadKFz5+NdNvY/VYA0J4gIkCkHVucNXQmJld9xwIjaT
	WuoF7TEccC1iCsGlkLi5Jv1SLEtI0o2pFVJFow7124hV5PqTqojpkvogNjGierRYdFaX3vzVsJy
	4HXkv8CnEGfbw9+kZ+G/IIhIp1YxvP7FadX7rPrXDEJg+CyIj2KUHFvBK9XTXEiOo2S6O3dkTzh
	j97k3CSRYwhS5gL57Jvt7vWYU18avBcXFbA1SyBc9Tc4MoRxDU4s8BrfgEPCqwdm+irqW8N5GJI
	U0vpgXeFX2N6UNkLlMbW3NglOfmImy3E0Of9iRCHoiOGIX0/1cLsXasopkygRkDQ9XGYuMSMebu
	Kxqm5muw==
X-Received: by 2002:a05:6808:4e07:b0:55b:f88d:baa5 with SMTP id 5614622812f47-581f1ec4159mr3152006b6e.6.1797424266937;
        Wed, 16 Dec 2026 04:31:06 -0800 (PST)
X-Received: by 2002:a05:6808:4e07:b0:55b:f88d:baa5 with SMTP id 5614622812f47-581f1ec4159mr3151965b6e.6.1797424266334;
        Wed, 16 Dec 2026 04:31:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1038755a12.10.2026.12.16.04.31.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:04 -0800 (PST)
Message-ID: <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:31:02 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXxWuGkyM8T7GG
 Au4ADn/UMLEmzKnxvk85TOnyGaNbn7MUHN9x2rH3IplbE1PYZvceFnnP4XVikKgVY856rwuWtNG
 xhGgIHZINLQSDdz5v5yNaZ8+z4vLeqA=
X-Proofpoint-GUID: 0CT25-FGC1WepS8Bv7WNxAnMRXgUFs1M
X-Proofpoint-ORIG-GUID: 0CT25-FGC1WepS8Bv7WNxAnMRXgUFs1M
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22848b cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gxl3bz0cAAAA:8 a=wPcAHnI1HSU9uKjIkqUA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4dnnb5gXkZ0b
 bWaK5l9DqyQ/ShzAHdefnFVayTI6divhlzd+qr5bsXznFHgs5XHadO85SebMVyEdAXy8sUpOPZe
 AEM5EVkJPi6pDEgAJMomLCipHjgandivVBgpXt8RkXyVyFoj4y0Qdph7HYuSpu/BT4t5SnVgoef
 cCd4jS5Q1C5kiiZuMt0EPa8KU0+ap670DgvM6tTOakjoB96/ZdhgxU3cONKfI/amMOsn0tzFYTy
 UUqsfqhnwksJLrrkQjABJpWDC5+tq0gPfwMlAK72xnV4UMVRcoReMVdvFa529FilhFpymGnZp7U
 IFOUeFfTF6Oa6NJ6HN3tAfYVhlYM2MwcM07cijcfQ7Xus8hW3nfJWGERH4NYCfYmhAeUlzMcUkn
 M0lCjy3t1KA5NhvslRfHRpCIn3n7HGWoXdOyikIe0l6RwOuMoZi9O3mdoaS3orT3HIo1KyeYI2+
 4Xc8yjZST5vtLS2bZPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
> drives, in pcie6a and pcie3, stop responding within a second, with
> completion timeouts on both root ports [1].
> 
> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
> as vddpe-3v3-supply for both pcie6a and pcie3.
> 
> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
> populated; both links come up Gen4 x4.

More importantly, did you do a negative test? Do both fail if
you toggle the leftover pin?

Konrad
