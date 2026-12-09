Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807894;
	b=jBo1c6QGymK0d3odiUFDzkvRiGVJuftt9vG+BO5q+/cKf40nBAcPeqW+B9L+m3U8A5Mn
	 p6V1bjLe+xNeDtLMLx4v6K4re/W/lGibc17jHBdLvRB8KirFcLc8aXH7Dh1+PA5qN5lW7
	 HPZYjMklmWXA12vdEMqh34TgJ2Zpfy+pUhHhyp6O15SPtAKO+0uOn1dpAdp0niVZn+kia
	 wTtFbtlX0/7p8j8miKMJ6Ave+/ZlP8k1odqgibTIANo62OTGBoa5Jl+xTScmvp67vnqmX
	 517DVYAm9TuXROUg3lohvGclP+J3kYzX7zvvBb6/LrNcCPHk3bH0ftU8kG0rlqtKCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
	b=SYMJPanonrbRA/MYpb89Jb5IySTzZipQLf8u8o1VAfmwrE6kj8HhRA49YEcbotQFDHyv
	 +V67jbIRjajLV5fJkvIENG+lodealK6q3IJbs5CZWKYAY2ZjvgwcSE30SkwqxSsGe6O8j
	 Dhf+bGoyLu0wRFHI/AG4qpYcUDgPYQkvJEF6BBrUX5yL5xYg3bxp9RBR6LbcIjDdBzR+c
	 XB54MpTyFMza3uch/SQL2PzFypRrGFkS23ljU71+Z/D69YRKzvz5mwgqPfzuHdtnq2cTc
	 fUhB0Y4xoFjt3SM/EhUg6G6lkpIpMjuwB4lt7TZcboEIBKYZJ+vcGI8XGskeIcd9a0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEjCPFDv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VF0Gnmyr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A662606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A662606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEjCPFDv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VF0Gnmyr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGmS1842387
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=; b=WEjCPFDvSTyEvmY2
	YHnriRtYkIyRKaK/1Cf+ByZSKHbCEYm8SRo1ZyLucCwAk1JqmWawf4kuIPhMODew
	EbJ2pYYxCWljj2kkI7M6GvawvRdECaCtkd5p9K0OtqNe+SEeQ/ZeZ5x8Mp0FQptl
	OtM6QzfCUTUvcc+atOMKpHAMPWxCqHX8DIkHnxwfuT3ISsL0sD2f0Z/Eo2Ju1L4b
	ugB8sv6nBKa89H6p1OsBKZm1AQg5ZTAwN9E5e2dqvf6yNMRZggoJucK7oMxzA2mq
	hWTlZaTbFDWFWrRJ2a+mYcDcoLS0BPy2HeEmUALW9Z0EEgOqFl+oS+zdh+FzFIaS
	PMYqTw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchexa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:18:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so1593101cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807891; x=1797412691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
        b=VF0Gnmyr+8G7ZNLar6Oz0TUiAU2u81/RoBkBUkJLJe9+R+riILYdP+Kt3Fd8p0r4CU
         pu3PnBjBYkFWk0N6ygs/hfIWu5EC5wj3jPuojCs6/B8pvsDFFNoDLCX3aAfqrcd2GRgm
         DjLgUVyCV0pTlZ9ZtG5M9866iHRETGGRh8Q0n5MS9Kup49r9SmGsGku6q+IThwxCvDBV
         mM494tLt39Xp4FOz+T5k3WJgwlSXyNLvJBr0Kz2Xt25qWfMSkIi+98jhCqNIvmsQbOC5
         CTHnVMYWBDGT9aGvVp6SFIczLTq19FQDSeRn0UFSqz9T7GAwBsyy02uTsNAByAKYeyLg
         7JyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807891; x=1797412691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
        b=C3vEHp7rRQIoZVTURya3A2mVjhIXOYfki84TFUrZ8Rtj1r+pCvaZzIf4ZLPdfdKxdZ
         a42yrvXqoMEcP+XS5Qy86LeX1WV4fVsswxpJZvDrCJe+VwkNDxNOpDUOM5mDVJPdXvW3
         Wy/V24FH4qK0G5sBS6VR5onmo7DZSSYx6Wc6T6C1WMeRHfGBnnV4s9e13hxA2+pI/mb9
         cVnaw2yqXKTpPJRCMQTegwG1D77RYZsqDt3v7nFcAQBGHhgNlC4seeUojRNg7cDQqpOa
         pXIrrEdX9uGJrlCLzEwLEdskR5MpOSo/D3trgAQ3RG6TAPMLoFBo/pa+EMcG0n74V+GR
         Be7g==
X-Forwarded-Encrypted: i=1; AL+hErEKVAoR0+DScLjO1VCAIRNpS9yyB9nCJyulSH531CDjorXS0UMY78IrjhCVd4xhvVsfi3Izqvh0na/HSlI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Nxgy4zknA6YxrRnWMMoNGMMVabDSRZnCMPcuZqeGUXmsx9h5/
	em1AQN0rUrrm/YpyQp1Mfic6cfDM97q51T/pnsLFpAKzhNqxZM0qBCwVvr9SeRCCUA6AxcBF2Sz
	wHOQeblcUI6+XS4okky+XT1nfUdQqQfA4drBRMEkUzwuhwwxIf9WZBFHLnCHhHo1wWLk=
X-Gm-Gg: AZFdTZfJ5w905iSmHOTIigCS6/MrPomry/XmZvI1xoCXrsJeLP44vfjR7JT+3kn9kkB
	FY+P/zHDNs2r9JLdRENVGTyYR7oOAN6NhT243bAnS3T5rtRaPf7zVyZa5LzxRko4TpYz4y21iXT
	CCv51ruZbjlz1hIzEaDxntgR+alkGhCl1wLYS3BgiPceAlBjUs6qy+9vA9oxs/ETKgP5KnSmk/p
	98gTKZF3254H0x0yOdAGVd7/PbHi6d+Hoa7r3bYUHmRLrfiTZUkogLCwyn7j3qF+DtyTbXCwCvC
	7rgUwrsPnPphUvXlR+wmiZsuhriaiGtewi/HLAwkkDxKQad/QsXnPFq+f96nkKyvooyRV+wM6w1
	r5Popnid7WEPOZ1oP3HtB3zpIolEOIdXBSoi/vmb3o8Ml8JfwqZAKKKIXfR8UbVY91ZsAAw==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28042231cf.2.1796807891311;
        Wed, 09 Dec 2026 01:18:11 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28041891cf.2.1796807890767;
        Wed, 09 Dec 2026 01:18:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm60720666b.64.2026.12.09.01.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:18:09 -0800 (PST)
Message-ID: <95f22300-6c71-4d46-9011-637c1e1d00e3@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:18:07 +0100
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
Subject: Re: [PATCH v4 01/14] thunderbolt: Fix error handling and unwind paths
 in nhi_probe()
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: B6V5_UESG2a-ic7RPL52qQD-hoU18IGV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfXxG18cEqLUaI1
 QKFV3WOWQ54oMuT54Ust1nnN4ePoXILKib//IAuFIa6JZLU18g/WDPRY5zicWrXVHDdkJ+wz1Pz
 eX1q81isquc0+8vfa9GUX3m7t8GuBXE=
X-Proofpoint-GUID: B6V5_UESG2a-ic7RPL52qQD-hoU18IGV
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b191cd4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=w9-ePiQOUXkxLEX2OdsA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX1Gw363ufECHL
 FrAGj2cy45cERRdD/dL056vMqC6NreYJpeE7gZfMSD/JVQtxcIL3Xr9zU6YP48rUS4kPVMCZaWy
 x4MhVASO+BCuwPJ9pkOvcktSMakq8ZvKf3Cmy1MXltyUnxhXNYXTORuqRkSNVLBWf8n40xUIAyW
 SA16GB4KSWCFVWVn1iZHDv6HaQTEP11dSIMdDE6wxbtamP3RF63DvxwnxIkbsj3kAzexqV3tHW0
 fG4d9xbmzjcVzTIpwJm+zGeY8Ah1496+yq3X1tgbNZtFP2vYmS3D0i5SeWjvgsfEsiNM9yIsl5j
 kZne+lwmWiOiYum7RFYEt4EwDbNnssaGwhrmh0AwEeKDzyRgzTXnps3iuHRreEA6WXIKPxEq3uQ
 xSf43zfm8CYMjkLfXOg8EyltwTmPNcfoK+rgJvOLWUpZKeOxIxAQSYk52CHVUikpHe+4FkcoFCY
 PCTHob9upFpjAaJ9JbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090033

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, nhi_probe() has several issues in its error unwind
> paths:
> 
> 1. Incomplete cleanup on failure:
> If an error occurs after interrupts are initialized, such as in
> nhi->ops->init() or nhi_select_cm(), nhi_probe() immediately
> returns without calling nhi_shutdown().
> This leaves resources uncleaned:
> - Hardware interrupt registers remain unmasked.
> - Any scheduled nhi->interrupt_work is not flushed before the driver
>   core frees the tb_nhi structure, risking a use-after-free.
> - For Ice Lake PCIe controllers, icl_nhi_ops.init powers on the
>   controller, but icl_nhi_shutdown() is never called to turn
>   force-power back off, leaking power.
> 
> 2. Fragile initialization order:
> dma_set_mask_and_coherent() and spin_lock_init(&nhi->lock) are called
> after nhi->ops->init_interrupts(). If a hardware interrupt fires
> immediately upon registration, nhi_msi() schedules interrupt_work,
> which acquires &nhi->lock before it is initialized. Furthermore, if
> DMA mask configuration fails, interrupts have already been allocated
> and must be torn down.
> 
> Improve the probe sequence and error handling:
> - Move dma_set_mask_and_coherent() and spin_lock_init() before
>   nhi->ops->init_interrupts(). If DMA mask setup fails, exit early
>   before interrupts are enabled.
> - Handle post-interrupt error paths by nhi_shutdown().
> 
> Fixes: e241d98e04ef ("thunderbolt: Separate out common NHI bits")

Sashiko points out some issues are older than that

in any case:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
