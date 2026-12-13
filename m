Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184285;
	b=uqn7dWk1r8q04850y1IuZC1dGfKIkRalYYvI75GvPMVs9ZFWv2pQ1NAQFma1Zv6aMZO8
	 2s+6f2hgEf4bLpZGREOt4Hyqc1iRUuSFDihhFY3cGUq5LsTbHRtS9EK1oSjFRxpJNBF4J
	 3EUgrjKW/cN5eYCWx5iL+7ZPezd9UTSmbT4zmsImZVEFdiEobHjWvtVtEKztU5aYl6Y1F
	 9lYs19bE7shMboxR8fy71VnzWiWNK0wFCEkhOOXCLX2w5wnGjcckYHa36r3wD1F2cvU8u
	 lYckrjzOBwyyNexm2jw0/tlBaP+6f7r/q/ojDvG2Vn3IQ8SahEymB3hjIW6KmLXZ9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
	b=hpI0Q2w0ZNjScfycvmJLhRPUVoZyBqIM9XBBTps+wdFWBB/Dl4bjFTCUIwrr3H0fKZww
	 bBoxfrldYHJCZzNAowtNhfUscg6vF8+co4ohJV7EPFSdiawOTpz/suq48QnYDvxpQh652
	 SYuTWPZolP5shQ2zZshiqqAPgdmuEU5S1XUU+Oa5RaNW45Rwxoqd/RH5vPH233cCxj+k5
	 kmYFAIm4Qx3GVRSVZcFKJMa1GsBuQhW70/KNthUgxTldPLGAGFdDI8FjzPtzXbZfmPF18
	 KRPqgHKkvZUuGF3c9slDLVnCyAW6nXy9qmtQWY2XxnNHsiskBNVt/6rc0qBXKVwGDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4fbpeV4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SekMkScW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1857E606A686
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1857E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4fbpeV4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SekMkScW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDFnJWM1650791
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=; b=p4fbpeV4338jcio1
	mAsxyMBEFnV658+dwiFd+RrGlR02hWJzHgiMGE03CQ9YV6EprhHshwh/oqUfj3Aq
	uigH2DoXeFKdG9R6UZVhAA18vRgmKVgsoT8IrNfShCF8j8LjE3oPNYdO1CHaVaVT
	tiZDSXqRxnG6ID0b9IE3G8ec7hl0ubObfh/D7UPjZI3cGRk9rva6KlggFUgt2iEU
	GUMYULp70DSddjQriO3a8sLX5XXgac/8aa6R9fRMX2lxY1jKFRw3Dlyw2apRzOPF
	nBNyuzguZmWjyp1Lm/eDfv3z611TpATVeLyGm3nsqCB4Ywj9Am+4lo4amH8p0cM7
	iBADYA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk635e4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:51:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55b9c13273dso46457591cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797184282; x=1797789082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
        b=SekMkScWlAuowpwDaaGA9w2FhQmFj+OukOGsuRrW9tX/nIe3m8tzBNZJrSGrUquE5f
         7yVrVx1X2MvlEIdSz248spdBNTMZEfj3k+lXXDETSMESI3NHt97W2ktd3a80ZtoEAHhH
         Ke/pD90Z+Mq9SSZZvJAlHZN3IME+S5jYZcOsy7mvhegu9ogHvL3XBB5f9b4NmY2oKgAF
         q0yUtYKs78EIOiYKSRylx+yiunRS013Mo6QRc9wVSnkSha07tGKzCmqrJSaxFJhKFwpc
         kyVan7dW003yoM9Lkl64NRfiLh29l5uGKhSzdyA3bF/bwZR2UeUttBEYyPN8JhA5jYtj
         rvrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184282; x=1797789082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
        b=s1sJbLOXnzaaLhwKou7i1DvW98TnHzQjWaJ2GgG3U6cCz8XtlfS+qBmQaKLumxpxL6
         6YWm86sfb8p1PGOSe1uf+mJXXmQvI7xRxR8rOlQre+SM23cPnmh6JcEESnbf9pA/O6M2
         cvw/SeR/dFD0RVGuNX2RdwS/UrBJ2s75dhF5coSZyCrHimg+60F16dQsM88aGF6fSoN/
         H3eB7YsafHO2St40U6X/JmOwR0b4BSbIpk5y1P5vM1alZH23ePaVX/xP7mvQzOlfuBg6
         dodqVtmocuVCSYASwzfwA08rSzeZ3mW/CuTQeDWD/BiEXavoBh3I8dA7uuLi//OXSzah
         uQ4Q==
X-Forwarded-Encrypted: i=1; AL+hErFWKzXT2FB9fBNSPnfY9spA6dSs03fI7IQyyyMjVOauizprs6dzKvZSWrjVQ/cfRL7cO0KvBdI870hHoBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8jNH7Pf1DtxPsMI1lE7gL1vwHuF01znqpn2UCQjU6FPftE9ze
	857goIIvjXfTpg8z0XMtQ9Z1XOk/xVpmaoAyatimjCCS+D4JW2PrUcgch+WVxg8BZQUfVMh9Oqa
	vGJu7q0R/5zpTrDvccUyevSowmsirAlhYvMfokWAxy/j3QOs5gJlzyAOrRpzcCRuuLDY=
X-Gm-Gg: AZFdTZdf2zsaDtdJCaZwweW5morOjc9m3TOmHdrEqV0TCVn6VYRr3Fm8Q0ha8KYgMHe
	GfKZBgoqc6FFl5RC8mdZCQ+1KVC8uf9uMgaUqlWkatbODzkR1QOn3L4eURXJgo2NdWylfzaX6Og
	AgnIIhD6IYWqydeRDhMMb+k6zKotfvfCbvaACsVTYI1dMfORN8zE4AfEOzeQC2SWQw5aGytdMOw
	M7tDO307mshqA2GQmHWX6cLgrrPnbwvEjuVcU+KgY3YEGzlJoxxlDqkoZARp4mvmQowilx2QRqJ
	Hf/gg6fNilpgaQORfdCPheAccTOQI6lTYEoJzzLlFfsx16ka6D7QQCVxjVaSXdFEpQ7v7+3HLhV
	fWer3hqJM3AjUOR1mEBDSHaMy8CVnRgB3GgnUmGOg3W5QXuWDfZbYDuePgf4AGvVqMmFJA29pUu
	O+qgl3Blbx1kcXkRoMwSIXaZynDlufGEqI3fk=
X-Received: by 2002:ac8:5989:0:b0:536:9743:791d with SMTP id d75a77b69052e-55ea9daed21mr87890091cf.44.1797184282317;
        Sun, 13 Dec 2026 09:51:22 -0800 (PST)
X-Received: by 2002:ac8:5989:0:b0:536:9743:791d with SMTP id d75a77b69052e-55ea9daed21mr87889741cf.44.1797184281884;
        Sun, 13 Dec 2026 09:51:21 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7? ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm195683895e9.0.2026.12.13.09.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:51:21 -0800 (PST)
Message-ID: <f85877be-4e87-4a3e-8434-71596af653a1@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:51:20 +0100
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Troels Vognbjerg <hekatombe@gmail.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfX/HOZ2b5IuSR5
 kn4ZsZJrazWryUHzNEyhYVL1jo8SXvUKsS304UfuNeB5QuwFUsCEBG4qjYddIc8WzrSdGaGMIu9
 KT279DcqBYtR5RqWBOLtWmpViXrgORn497Qz4pTwnK/F/9VKE/gn4dR123roNk4N+HmkA9CbDvh
 047aNiQ+O03+I90oPI/1yAjSvqMi9OWpT4vRoaH07JI9/7cto9IlFqWdfPMWmdV37om3Veh38MN
 6RhjfhQaIF6VJlgr4v8JuBn6oEJk45vnz6GUBQv8pbPaQliCg2eTNygpb+Uz77s8CTEi91S5xxj
 HA/gU/lTElGZ+HYhL/BSf0K1WCUI/8Lh3iQn1r4ilxSkAAwdEW11pyWv7Ka9oqCzE0ra6Bgxi9O
 4K2XW9gAwvbRYAKFPfaXPnXGkP9jGmyiV/hyNQJgzTWXcOXvqlJ6wkyulMxxPZykMtf+A6H7t5p
 z3RQhcbmD4KInS3FFKg==
X-Proofpoint-GUID: VNGoeJY6GeuN5oDCshshDZe5fJwdqph5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfX/iAHa/eiuhHd
 V2yQNaU13Fr6vwqJujVxygVJgJsRjGJv/8vmlyXMQTz83M5RA1LyrvgnE5B1BJB6+tmvfLT8nfW
 ZT08r+s1ZBWb69+oayC6EYOByVhKrxI=
X-Proofpoint-ORIG-GUID: VNGoeJY6GeuN5oDCshshDZe5fJwdqph5
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1edb1a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hOVMkT-L9p9rTQopddcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130070

On 12/13/26 08:57, Troels Vognbjerg wrote:
> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu Pallikunhi wrote:
>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>> and Electrical Limits) hardware, which provides power monitoring and
>> limiting capabilities for various power domains in Qualcomm SoCs.
>>
>> The SPEL hardware enables:
>> - Real-time energy consumption monitoring across multiple power domains
>> - Hardware-enforced power limits with configurable time windows
>> - Support for up to 4 power limits (PL1-PL4) per domain
>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through standard sysfs interfaces. This allows userspace
>> applications and thermal management daemons to monitor energy consumption
>> and configure power limits for optimal power/performance balance.
>>
>> This series is based on top of the powercap hierarchy patchset [1], which
>> is already part of linux-next.
>>
>> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> Hi,
> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - Glymur) and the
> wlan power readings seems high to me.
> What is covered by the "wlan" power zone?
> Are the numbers I am seeing expected?

Yes I also noticed a high wlan power on the Zenbook A16. When unplugging 
the power supply, the power is reduced.

However on other Glymur based platforms, the wlan power is normal. So at 
the first glance, it does not seem related to the driver itself but with 
the platform.
