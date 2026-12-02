Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201251;
	b=Eob9bwsK/Za3JsHM9PbGml6oN2hCegPUXe8UcWtGTcj2dS74HhAwp1lz9uBYN/OuVBaT
	 2GrUj48VlnGSXvGedKrjsAy+O8Rodqj9SxAw27yBkw0S+WTCN8fdkZNK8QNFf0JZWJsib
	 VU3yIELNma8JxcXgCu5mSTNUdUZEZAJ4Zfkat8Iwt+kNCmToe8G269Ql7AmmZahb6FeOx
	 TX0fIY3tFG4R492hpZyDTGmhIKBEzNNrq8HONfQCIGo6jNRxP8fVnNYDkTOl2spQKkZgG
	 67L+qmDIiHNjp0llKCJz9ZJhfC9NpBnIMLkcGlRZGrgG7ldNeZO4A4Do4VVuFxEMPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=;
	b=Cc69VKWcO/5CHCRVtI1IJN7iqURwZ7avS5nPrh1pblU2+P8kuz//vBUPSUyKLphkTdtb
	 wWg9M+8sPy2pkNKXplTG2+Nf6WrD8mcLex2sBiqlgX/l49Xd/2OB+pFbL+u33NeqrQyMv
	 dDX/yQthVGjOI056IGlSB4qg9ulEEl+61ECvjrhNOw7AhNl904gXBmFaeFp/umx5cDpUa
	 vU55YyJxdxEsy1LD5koisWuQXzgN31LEFIA1Etn2b3JY6wO+4CzqDBL8DxtUpMtfu2uw0
	 eRllmH2gDm+EttuZNrV6tEtLzT0BqmDtUtjujBCYu43+xbNdnEp6ewS5Ub7GPOD7xaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/CLyOzw";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sg7y8lO+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B3E606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B3E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/CLyOzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sg7y8lO+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pSMQ4111226
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:47:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=; b=n/CLyOzwptdFehXm
	finoZCQEulxryUCc7VkfvhdlogLLlrFp0dr3pa06kH5ghb+L9s/EDmaCTdtI2nYS
	c7qAPhWDDszuah5CHsAiTxs55etkAOdpcm2OiP0CC9skA01MDbFBfbTefsc/Nq5G
	E3TsE2gDbbSehuvKGYiRZ/Ctaiau2L6j3+/6ZylaZXvFwCnBVyB8394UxnPyqLyo
	plUz8D6hbk0fg4XJW4XZcFqUhKQ74ACDi8PAa66lwx4nN8iP63adYOWauUnv8c0v
	0z2GvLhS70cETRWiC6+gMys4jEKsiUE09jUDa764b30Vix7fGtzO4kU144dqQwmc
	ON+1nQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkcwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:47:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960bd17b5so1949711385a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201239; x=1796806039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=;
        b=Sg7y8lO+YVZfkrEdPA4Uy9pz4C0fNSukXB8GG0JxiTzaUtoEItR0l8/NHKaiOkd+TJ
         Sw7/jIGjfemV5DA6eurIcKwEVpjk7nW9EJRZ3wHiqRUJoefRT4m/EDUeJVJWR2NZ8i3z
         Qas/QrBvTslgeE9uKWFplJig8jK8UnhUQoslPOnzeV7iTleYJnNwrJowafSdxRMySlZw
         SsNj/iy0R0qRh/kK/z181F5XYS+/kITJSprYc+td1B/suLwLUX+kk/MBq7gM0MsXKMvn
         VKDZW/eVvc7rsHV3iaivjb2okpU/YUlJrANKprrFjqutMQ/Vjq08/Cfsa5ywLCSJpd9I
         sZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201239; x=1796806039;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=;
        b=QR5OZ8bLoxX9WCQCG7lfAVJnHPYd+C+fwIfSdxKIR+SS58WzMc9fMedxzPoadZNlq2
         h5CgkwUe4Enkp7/h7czOOf7Ia1NNfyroNABGEOjQL6iJsI+WACe8SSL9qGkQcCs/Vcdy
         BgqAfeF4XaoYoGKG5eVF6xix0h8Xcib7vgeLGHJwTQUzvLKIesinUVPERcMyywJFdzbf
         qt/clv49Zk2rd2W8x5nVTWabRr9xNVUB+9q/uD2EpJdnh0fLgOAsDYZ28RsvqXtSOVMa
         j/nyxhZ0k8t3FRiTHYbUpBNq3qlV0AlkA59UqFm2e7l5badKffiJ9Fciqc708Dck22v2
         behQ==
X-Forwarded-Encrypted: i=1; AL+hErEod/qtMaw3K4hyh90aVFUKbry+Xj7EQkGLEtcoeqJyxIxzUf3DZYMTchMh+rmEtJQt03/80se1Qjr4mkM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l8x6c4SZbblPFoneyFP1fFOOoOMMq32Oxr6IgOHDqMLyEHCv7
	DDazwmIPstxBxUeyoobJQvUMuZAEFXZm5beN0LHUr3wPdXFfkI3rLwEoiv0J4QXaulWvUDWopnp
	z+C+xCzqmxm1vnZ8guzG4K+QJpayV8sYq07LdJuMdMP5UHuzSPUwx0KtxHMeolCRlqQx8t4yyAG
	I=
X-Gm-Gg: AZFdTZeBkkU5pxc7jiOq8Fssoo1P+0u2kPFpVxhJ4pli8B/Gwd/1KWSHAxxdL0+7XL0
	zEWYt0BU3dY06kGeks9EE0ex2OqRN3+5JG4B+wiaANzD2D1aF1ula/DDtq6fjcufwPKnKnH+pNq
	B/aM+dR5k0EDuGIL7X/dij1IIw6XAE0ezMc9SuCVu4KHq2mjQaPCgjJV4U9toGvfMwMNi2hlixX
	oPOy/EJx8fLNAs/08MH2BPmBGPqskyeshM5q8N9CW90yP3oErPjlT5vjFCKW705aJjlrEnTVI9T
	6EfUVrqy5PbkBL5isDixFGdxGO8zkdJsYJim30WaURNMXQYzSZn6O7agbaiX/KP1AzTsi+7X7Ox
	qxCDTLx3AgC+ifz4A7ZpH3JGcy8U+tGcVG0kuMo+UCa0dq3la2gDWSocW/WIvarlTZHletYSyR4
	5a89tegnHSc5wKWELKMhPg/8ziwMWSFVjLpSy3tUVek21JKOD0kUFQ+dQfDxGQxg==
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id af79cd13be357-949ba95df8cmr7236347485a.26.1796201239608;
        Wed, 02 Dec 2026 00:47:19 -0800 (PST)
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id af79cd13be357-949ba95df8cmr7236345585a.26.1796201239130;
        Wed, 02 Dec 2026 00:47:19 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm69815525e9.1.2026.12.02.00.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:47:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: refuse the atomic attributes for lines that can sleep
Date: Wed,  2 Dec 2026 09:47:16 +0100
Message-ID: <179620123189.6074.12920003686481098287.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201144950.901806-1-rongh7426@gmail.com>
References: <20261201144950.901806-1-rongh7426@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXxDq4WrRWT6Ag
 /GU7IdSaGPrE6ZhFVeaEM8IWikDC/5ykFCtbAl/1SijeKHFcDQYIWiZe1txR3nhp7zvRXnCZyNw
 RqTinK6AY4453hMtvECRCzdC9Ke/1UwcDWV3lVGiqE+66w5ALCROrA4JpCWwRlfXOPHUIqt3vKJ
 Yo8xc5wJGtVoku3gwqYC7DGKrJJiJhsTDuvgJiPP6KjR/O6/FR6ctiz5U6L2Jwi7Y3MQn9LZDR9
 Nnt9QszwrD+ZgPPo5kLCYzWg3DeyOUu13fYaUQXcVJa5eDCI5eX7vPaZeUffsFql6s3nGKJfdQe
 J8dQNi2J6huQKUOD4UYqbvJQJ0RmEw6IaRDeor0gx9gbzre13AwFA2JNI6/WZ7kPAsQ12ZkYIRE
 n/sUJUlob85/YAM+0bcV2Qq+2MiIf7+uJ2107DixBVaomE1IGdYKQGQ0nql02+IECVOKUhuA1JF
 FcSO00j33oGAzkCf4TA==
X-Proofpoint-ORIG-GUID: GsPsSxMHZopYaNJ8TUmPQrn1wXYcekLD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX5BjHWuNHjSEv
 dw3hqQgJCCqNNc7Dpwnv52iu5LhYXFkqRhc/nzRH7t4uVhyp1RxzTqi3xNHL0CsBE3uYj+ToqE1
 6vkiZCWcjrjbWRW1BQDFv4y5xALN7ck=
X-Proofpoint-GUID: GsPsSxMHZopYaNJ8TUmPQrn1wXYcekLD
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fdb18 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZUdPtaw2M9Q98k3fHLgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Tue, 01 Dec 2026 22:49:50 +0800, Lin Tzu Yang wrote:
> The *_atomic debugfs attributes run the non-sleeping GPIO calls from a
> hard irq_work, but they are created for every line, also for lines on
> chips that can sleep. Using them on such a line, for example one of
> gpio-sim, makes gpiolib warn and the chip driver sleep in hard
> interrupt context. Reading value_atomic of a gpio-sim line gives:
> 
>   WARNING: drivers/gpio/gpiolib.c:3689 at gpiod_get_value+0xb4/0x128
>   BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
>   [ BUG: Invalid wait context ]
>   cat/108 is trying to lock:
>    (mutex_){+.+.}-{4:4}, at: gpio_sim_get+0x30/0xb4
>    ...
>    gpio_sim_get+0x30/0xb4
>    gpiochip_get+0x78/0x150
>    gpiod_get_raw_value_commit+0x10c/0x2ac
>    gpiod_get_value+0x74/0x128
>    gpio_virtuser_get_value_atomic+0x34/0x9c
>    irq_work_single+0xb0/0x1e0
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: refuse the atomic attributes for lines that can sleep
      https://git.kernel.org/brgl/c/1d1f6dd042e3fbf6f823a6c952803a0769a80484

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
