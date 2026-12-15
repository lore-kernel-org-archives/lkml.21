Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326557;
	b=vmVnoaL3OfQqRC6ePMVuos8UzKaikBQy3x8KzV9NQRgNLfWh28W+ylVvjRUcwl6K4maI
	 z3BYBpH4/2OddNWGbMwJRZIH0+UURg7bc34jw5RiXp5jW7tynXiVP7vQ1FDS5OhhVZE67
	 gecRyesOjIQUyLPgNoOsJ+2sWfUXepwgn1mXMVG52Ai81KLpP3+zYoy4LrTSS804P1VOh
	 pBOXoVWlRMUk4QAA/ME4/rfQhgG+Zskg8g5xfKX4CKwvczGt9JLKU/psEr3zJ/5PAT48s
	 56SSdA0DVu6fLqj02chizxJlcK3QBvwBbacZCY2Z33cH+zFSzwqhIKFAPYCaxm4XlvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
	b=RQWdsyHqlQ5v1y686tqLPurJitk/AyufBZcbqPDREExxjmJHvss72GblrmLJrwjeXTYS
	 t8wiBNejAheaM4E2C3VcmmgeFxh0dhxIWWJUYMEPI292C0Oedsn9THE/hlew1pUPtKAvY
	 1R0jJTk2GmA0csbNE88ZtYGfY3tSO8tCtZjQbIYdSLIdWvmCPY2CTyHLBd5QMYe+1mnmU
	 SIr2fZexnmdMXTzm21L8K1DMK1a2ZL7Budrl2shcA5RTppLde9s7XQCmCgONjteYPv+xy
	 h2BJwyob7cYpFo7po/Rr8VqyhA9CrPPk+W0hbFuCU/s88Cxkw6vVmfrSmybXcO6Ij5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30AE606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53FqS144710
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=; b=auFXEF3h69oWH2AT
	HT2dm9twO9eiXNz+pKxWa+XWb1jOqavdhP/9RJMfxUccHzwwGlJCSrInmUmR6nbp
	IdAkz1yuQmR9itSZSzxFxbZbXYGIg3TvQmbeJVwlorRuVg0b3Qo81Dzgs0/YaapB
	gtDxS7KX/ZZ4oiMBhVN1FX3jw2CY8VuFUKNvuVAfmpbCXfKcZwn6QT9FN3Y0/mcK
	hDmTKcazOyqmiREYrNh/o1OZQFYtonFAJm542zb9xB9NSoxyKa7UskNk8OZw9UwS
	4PN27ji+GbUxS0VpXa1Fn0d5gAc0wslbUE8uz+huAR1PFqMinBL5xtd+M3mvHGoo
	jO9P4w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh0xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921db6a9009so8148356d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326555; x=1797931355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=VtwYVMdgsuKiaJouRY5y6VWUA6+k1m33Toe3MTtSZkdSJdR54ayMjV+IFN5F4ewJtU
         BIeL3pj62LnAlJA49tYdPTPBGPGfHnHHYw8YblMh3alqkDxGF+on993LoELjBoaaF1/g
         O49vJ99bLfXYmLe5VidJk7yCrJdanJ0zX7BeNZjSzz7x3h7shE6aNyfolzyc7H7BS1pE
         gHfpz9NczwrtdOJHSSiZqJqArsIt+cIVMddA0RvW6br+qFV+EppOaos1uvnN7f36YuKf
         IRWcd+c8IXg4Kn/DaxJ8YJZwhBnlLlV6tGttaCdjar1zDf1glmz1QinkhkkXY9Ic2q73
         vXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326555; x=1797931355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=N7WkyUJxgaJ+UKVU9CL47fCTB126HYqQvAYqOPggF4+Q19S/GuF+NUFvEXybFMGinR
         xCfXdqKVYsbGFVN3tzJ1qERTKMpiRaxlhTIfns8ghN6GVXP18Gzeu5dxKrPZMhyDq48h
         yTef24JavDW6+SJUKinuogRMQwl6Al5vjtIqkx6FUXwTJ5bWRjJ2f//7w+jdp8sPLTXK
         dVrf7N/UKy+SHGV18nNEKXlNPtGi5N7ZCnmc+xKu7gWAoKOE/GQM+qb+C6eCnlWvAfNZ
         YHzHqZAzrG+C5EHEzPJOYS4QbYcTdlocndQpDUplBQBOuNe1KXl4y0c27W2VV4YicIsa
         nNxA==
X-Forwarded-Encrypted: i=1; AL+hErFmigr65KkQz74/fPTpD0aML3eigE5YlXuFuI3lyx3WrrKxyCSK01em1xBheRxvw1Z25lLaOm7B0Ai8cvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaW+4I3AZ6dSlqsbbgO+Sh+/Xa+4JdHJvgzjg68O+yUppkSbzx
	wUkSd4dbbJKPae+Syj71vHWaaLOsvNHyU53GO7iwNVGkK3FnMX4TFdCKWVBHXKR3gBYgaWlD/Ma
	uBhL+PX1saa9pyNw1tPcpJ98RMgYRQ4n+IcrSOSzF/USY1Ytkn/nEJiIaSBwVcc4SQGw=
X-Gm-Gg: AZFdTZfU01EZw7MQ1kEhx8pdngsqQ21mbYOHIpHWFbrzFYC/eMkyM6Jeas3/JDzQpJF
	JauPO6ZjIqedbUQ6wVeXlgs7YfbwECvyYW/Ss1W+ISS2KiAwvGh2A1ttNXK6v1DME87xzCOXcTi
	KLriz+jmCdBkul0KTy3wQO1l+Jxy0RKCs5UnLQioSLUcPmqR3et+eHOLm+V7MIaYkDjqGkggl0C
	NBuJgrMkcpMBgWxyP6A380sdu9+2dMQyfOkbRqlvOYVQ/a4iUtVAuOAM/96MpQuzuk3WZs/VNeA
	lookWYpvRnseiMxKGsEtr1Uz7i2aqOua4MoyqanQunOrTNrZxKaYIUE9FgWG1xAKKJE94MWlM1m
	2fK8vtrlz0VHS+9Of/IXwwjqJb3jTAsrT2xM8dZFR6qJLrO2lejNrpsiE4eyAPf02zLY7KnLLzE
	bmCcy7yALnBudeOvQgUdasxJdIIztj5FzdCA==
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109606d6.21.1797326554961;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109286d6.21.1797326554396;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a3f197sm6728776d6.27.2026.12.15.01.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <7dc23e92-32cb-409b-95b5-47148d5f7efc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:22:26 +0800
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lee Jones
 <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZfjFw_j0CuvhSY0KLNfXvEziSdGCPEg-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3Wah8NGhaHEt
 a9+dy/piqQe599gDIGpVFZZxgXOP6ihy4W+y2QscpouOCw5GqXdy2gVWOcuFwZosGLLLMZcYcWm
 +jDMTz7g7ZR3Y7vSJ1/z2tUlBUPSNQbw9sPTMkGEdxywXuDQ4aPJMvYeH4XNXaxfm7S2GjivXwW
 A1gKaorjlvD58N8uBWFaEAeCLVEXihrqYSO8kN3qdvdvnN4QW6db4Mtbu76Vh0HcterDv+krKeE
 VRbzQ3UYB8RON/9CVkHSaAGRZEb5oTrcYhrlr6/x6n/KKgQF3Ar5/OyoK7gtLmc2CdtT+xmPWjl
 XpNBME7J+BIVs6PtXmVXv+H64KW//TfJ00ra0sCHEycnCcBfmt9Hg/M2bw6e7wknQNVuBe7fnqz
 g8aUgWjOZ2exn3XpOI/NBlaDm02s1ZmtUcZUyu8XceyExBTpOHW/WHtEqFnT6UtPvIqW60TjWgE
 afco9IUX4zNxB33tP7Q==
X-Proofpoint-ORIG-GUID: ZfjFw_j0CuvhSY0KLNfXvEziSdGCPEg-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX+NPlelE+Lr74
 vUDu3BjhnFVGXjV3oTDwtMEun1hXr536Ue1Jxl3wG7PTGd2nDM4ZDGO/ufm+UChFL53VVib9IeO
 XIYDvFoeWhrpIJjW2OrZmCdvS7eyMmw=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2106db cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SgoanK2AN2gc5uhRNOcA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037


Hi Konrad,
On 12/11/2026 10:18 PM, Konrad Dybcio wrote:
> On 11/5/26 12:10 PM, Wenmeng Liu wrote:
>> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
>> CCI I2C ports are routed to the CCU, and the CCU output mux must select
>> the CCI before it can be used.
> 
> I think it would be useful to explain what a CCU is here
> 
> Konrad

Sure, I will add to the cover letter.

Thanks,
Wenmeng
