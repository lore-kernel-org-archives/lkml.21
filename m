Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203861;
	b=V1f4FJqq28SvM3ghmKSziJ4m7oPX71FG5lMClm+aRnGmw/ZAbXIxs5eCkbK87SM9jPxl
	 a8TEVkw3HebG9FhorcdYYujgAAyxEVR3s0NTDorE80rshRzT0v9mpt8XyimQsgc22ByGd
	 oZmHmuaFNWDq4M8GPcK6XYMnX6XGktuTKt7Q8LnfGyijLeJrzKuuHCXW/2StMTyY1e0mq
	 XF/ITfMsqJmEFQ2fYUoi3QdG0FzfX5aCo4CGIfKrx6V/um+JN9DbNlKrv/Eg4/s8bKqfk
	 njF93DarTZ4LvG/6VlSJri+3+vfl0nDiPaAkx8aQeJiiGRIWjA68fDNEZEPWZ/TAjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
	b=wXKNqHfuicRQ7PTZZwtvuvzKPrKRLbMeNdGlAFgJr9vtCDH6Rg5vlZN/ohz6mnVlSZAb
	 T2+a2XYfN4LmJ5Mr3XtdqMW3fppl3kQeRdgZJspo2wDOYxcwjlV7Aos9l4ZPDVeIJ36ev
	 DpJoT2z8MXRVMyQYwnd4LBrrQjmP12IJ3CZ6AWi/Wezxtuk13/l8YASL9FZTlbjfhQ2GJ
	 r1xMCQX0z1Q4gRor4uO+kHZAe1W/H7U3S4BWSSftNOTW3IEKmyDZVIhX/tTlhc3oVqGz0
	 oRNnkTGqcjLHpRr6XNvgiBFwtST0pNtlfGEY51uVeJORsAmWjB8TbmD/C3vrqe9IV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF38606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF38606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2Fw2201419
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=; b=K68jRlASPpMijqyJ
	rhA6RgB7UGyFCIGm15zhSaeCjnFGmLdJO3ed8phXWl7sQUuGMsXLu3T9N/xUt/SR
	5xm5bDNdiddQntOh8D0pmm07Kfd5TxeCuKksMP1oKKDtIA43KMMw9RpB66APrc/l
	77BVVo9xMQTIZou/l+mTKhx3+PEHKR8CL4Rba/bONPgjYB/Hkh4b++8UmVL7ZheI
	i7kW9rJMqBiHugyMUqo/3ouNI5kBwnFVl6yJ5M0N9dlPi8noBX2KOtOzG5+eIz4l
	0/H89hdbCdynarsOhm13nUuACGmcTKg9JUkHDrcZMn4RMUtLjcuIMXDMoPVrDb84
	LS5BPg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j3hr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:30:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f1f2ecfso124675585a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203859; x=1796808659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=H9oxvkKKeSGHy2TJ4X0ZsbCgCZLpB6vXndPWoXrejH58kKXg+GF1bJSFgbNXQdZ1cW
         ozxaftFdaPUm/yT8ciZpl+LSybED1U0/CO55H94B1+QPKBGB8ylF6tMTQ7nwLiYjxuyJ
         Y6QRtFDT2Vdphtkmg8DJfqRwPNQ5KtI8qmlwDCnkhg4eR+H6ho6wzs9v80111ZTv3Xxa
         f3VcNAuDsG8SV7SpWhfJF9OO3o73SYMXrwrIHpe+MjZYsfJJ54w9MlVfQzYCZ6bJdCEA
         HYoIV/ZFqlbyS9Ep8rrk9/CXN7I4OEzzZNLuTXKywflLi5tDLXn3FMuxsEs0sGE8hN03
         4+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203859; x=1796808659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=fe8IAsiSM4wFPv3S48TVvkmk/loDJpKO53hjhnuPCltnOkyIwGhCsXh3QIl+8ExnET
         a4k3RIXuMELeUD6D8+DE5l5t8WIccwb68up+EOSL4dObaV3khqALjG/6kr6AvO6pQNEH
         OApBoJqycSY1urv3BynU2J/pwCZlVSHv50bbL117ZAwyFHhrGOM3TCeNiFutAn8NIfyA
         r1Qtf3PwazZYsjcRBHnoZfKPWoyg7byguiLXI95YhYV/H37tm3kP3OiTZFyd0GFwHU4q
         TBKdPkJhiquI9XYvkmwRJMakm0j5/+9dPabuB43AWj8/X1ieOck7S/Um7eZ8Rvq9nwH4
         7+Xw==
X-Forwarded-Encrypted: i=1; AL+hErEPM639kXeEtZ9xHSOltngzAG64zgl5t8mKSKdZRqZAbG81fwhFCMcKe8fdIok/7BNHCX/rmJRH/oHnZ8k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qRF5A1Wu5e74aXLo4Y5gjmttbby5+XMjUd9HMjSvEMK3a+aqx
	DCq3RPdBRO4kEk9j7obKLib51MD3lp63Q3GVm2IPHiS5xbQxQstleLyGbALh5FwzcP1md0CoWkK
	LWu0xTBM248Oe73avbbxRApPZ7VA0GOzm++MarXHGdRrk9PNq/IN8Ro3P1xiGF54QOgQ=
X-Gm-Gg: AZFdTZdY5Sgg2xYsNApWLTF+UVWbs54jw8CBx6FgMJCE14rR0A4xuZk5+ug0TCL0joN
	RXG/9+zopRBjw7d82XCATsejN+HR9I0mBnN3cnyugAqplwTAUdAOJA01X+6F5oEkIBGimrcKonI
	lCN/RJ8u9vGHEp5mqoStwVRyJUShQq1sz01OEYxdn8JyU9Uv6EbR3zf16elvr0d8Pklk+p0eJ1S
	Ydrq1obAeXG22mEezUoQi99XCzqhkkJBStUXIPM4f4VQgZ8zMfVcSzrm6U9Xhb8PJm9Z6uWVfNi
	7tbhg0GGfAwAglK2Y250lIKPnrX3UNn5Y1N1gHaa1COvKr7xOyVYlvI4x9UFDrSXFb0lOqx3kDj
	qBppDQe0jeUrgLoI7cPSKFLFSqyiYk69UckLRLwDCLM0TQBntrKnRnRYGnoH1BZvR1rjeaA==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485694985a.4.1796203858650;
        Wed, 02 Dec 2026 01:30:58 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485689585a.4.1796203857985;
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1336742566b.31.2026.12.02.01.30.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Message-ID: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:30:54 +0100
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fe553 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Oj9wtOKsdoEXYPr3J1t4trNpAXQDp6ox
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX0l+0ctumsvcz
 mbTemUhXFBtAyTcYT2kAcCj1LugZd3Zt+hhi0J1WjjmJafaEjcZ/5wsIETI+ZrBjLAbS0KmFPFu
 OvGRIwG5YcwaIV/fKhKpsyafnkpGhfo=
X-Proofpoint-ORIG-GUID: Oj9wtOKsdoEXYPr3J1t4trNpAXQDp6ox
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX+EXFng7K27Gl
 w985w6bpQ+JOU0YvVDN4+hu6N9J6+WB/azyWd+QqNkVqsz9+xzWreG2VlHm6cEVtsMbrqHaHt/v
 gCwZzRLwwjMdk8OkbkLKPksnEk7gFWWoqHH64q2ghuhTmS+ufJ6xBuPUDZG7g1WjUM2K0a0au+1
 iH2AD9xYDdUpW6y+A3fjQtsdvbBWezrm57raCc2wWZfup1btXJe1eMb77nwQZFPC75sHjPxVvwC
 ljd5OGY0S1gQQuC2p3xoLI7guRV28gJeoIJtuCoFrTgi94V2So8FLAfXUvtMNobBP2AjUZWrSKU
 VpAcTLgCe32n6aDNXEwBzRDVYZniKW4gIy5Hy2VIEbJ51TdsEgTzPd1E/9dPCeHuf1rLxDyZAq6
 2sDRHsMww4P1rRnsqt6vpHbZ9eD3JIoD+TQHetwlntFFNBF096V4RDkd+oHHY/H9kAlKHsIvv+8
 ZioRzNq7crF0Qloia0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..93bee2a97e54 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
>  
>  			codec {
> -				sound-dai = <&left_woofer>, <&left_tweeter>,
> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,

I think we could use some bindings for this, perhaps 0=AUDIO_DATA
and 1=VI_FEEDBACK? (the names are very tentative)

Konrad
