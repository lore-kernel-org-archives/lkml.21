Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808962;
	b=oH64pza4Gf0JSbey9wQL4vCM4+oXQaJcGIFUMmxSgG0vXNQkXG7eR6yOZ/ljjnoQmahS
	 qi+TW0Ficr8rKHzmiCuNA5f25WsEpKuJx2N5mHFQqGw+iFgGwLTgcoNIquEoqBTUAinTl
	 VleWpa+G4Kk94BnZ0YIohBNzF9Gr/qQyqADl/R3/XjfnC4B+OhR7lA7N8dhgo1u6vAKs7
	 fcvcjQyJJN2CzlKqbM7xwhQg+WHwKtTbhsYChMjHRuaxfDX19/GkGAUqYv29RasSAeHBz
	 176EtXOOkzAUPJt6/2gzZyobgIFL6lqJScijP5pDQDMDUOZBSbVoSTuT93l6rfU1gkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
	b=Wo3IvrPClzxqP57Mbg10QnK3S0lo012dffJME4ELv/UfATujZSXVQbT7zveJk2+nZ6fH
	 275K9qC3xAorz/lGnG6EZ6AhY1KGKrbzPemdqPYsx5UfQgmTAdRZpXKDmpml+20fasJKd
	 0xUrm0R0am6h0d8RiuXm1M7wd31uy8BGtDa/ZgypC+G9hp7rIEesN/I05OZPirMqnFUYn
	 rHQLhyedx9vui0Id4Kvs8LkVfuttNb16MePhZjtBYftiTiEpmHLAJ97OIzdejnD6C7lkJ
	 Bxqc5Pfv4gErBGe8sHJeX0NtXRbH6cRW2z2HBOiWFmTS2e20HSsJK2molxT2krPub4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVUXS6ZB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kMasJfs5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F99606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVUXS6ZB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kMasJfs5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRnu3334508
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=; b=QVUXS6ZBue8Sx145
	kunemYUdnNkuyHnNLgdBRe4Cos7NdoWq6gWCQUnJWfr86LOEmzB44DVU8eXTNu+h
	1a6gANM6U8wG8m2OFfEoob0C2GXWwiV9RpmJi1l3u0RAJeAHerg/AeWxuxQgnxoP
	yacuX11vejGl7JZQyTlz659S2df6GDcNkxWfn6TTLhE7Q5um7WFbPB1Vj1KD9tvK
	F8bYGgNI9Ylx3iOfi1AvTM505auszkrKXJ/h1cfK1S0TIjZphf0WgFpAIFbKf/hj
	sSbRhuz891CPDpyVsGdViI2An7Z/M0VlLoCkRrdhP+Hm9dpuBkdbVNfRZ0UALiCU
	nT7wBg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22p2b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:36:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f1f2ecfso21094285a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808960; x=1797413760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=kMasJfs5uwilOUHKi0r4mj2rZ8kYY3c/EGBNsCucQC15H4MkM+O6DuLYvVpa7cV2l8
         KhFp8im64zxwUrRA5dtZdMXHvqtOQ0/fg82uELD/stciHWtcHbw1Rd04Q41LKnlkuCLe
         vnXEqEm/bUyScHtkrOdQX1KwXrOCMYp1skddUKx4+wIG1V7bG4ry4GDPhBLaTMpWJzo4
         CjJAhifSImLRGRq+ppnsLWUHJjUY+uFSYcjIDbeQKqh2QgwPmjmzsn3R5hv4v7oup7Nl
         WjK9PTFhL+tA9A5jx8XsGngQ3idi6RKgfWXL3qAbhmqXf8dbRPjfHtD5y0Izzi9LB91J
         7VaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808960; x=1797413760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=JP8Lk1s9yjpBA4oOgtX3g/h94IXwAXmJM83hIwCdO0735a5KlFBiqgph7ajDY70UtM
         bGBIwu+KWODmV0W4MdOkEC7BXPqz7u9TJiXptsKR3ZLGk6WFLvMERDRwPHPClWxzZTsc
         e4B/1BfrFASmgnI829EjZuh6u7ngvX+gB/1BAk2yJiCD/FHfhCHNcAjnUqL8crX43DQF
         g9zJfrudCrz/mzfvR+7w8sWWqiJ2K87EZv3DuL/v3+VYrmoK1ud6MDCmqhzOwIgcbjQU
         j+H14myrt4cHYbStaCy7F8jBrGARlnqldpzxLddGQ/MtQYZ6p709UxMMHUsPgKCJxBrW
         5oCQ==
X-Forwarded-Encrypted: i=1; AL+hErF3fOil27FgV1HjP7ES5Ch9/+thQBQFd3rZur8CGsV8uOVkqvHE27jhit6yfS7xApMWaTp4Cszru9P6zEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VOtJzBbiGmMGwCdJ2PDdGwBAbfkCu9XYYfCmPpm7xHDi9jPWH
	unJnsGmPOMFNfx43Zhxw3tGi8zS82MkrZn5Aj6nnXBwP6nJe+FMQ/45R36K5EWppwEpGNlTmSo5
	gxY2qpP93yLYhtwHuruX3AIp1uJaLLegyahId9EAEvC6zX8BqwbdhqVUFc7ZM5VelLYw=
X-Gm-Gg: AZFdTZc/f/9YhZnUPKSN8IX2HgWgnxFtwmvc4A9wpGVo/P8+PacgcwJGTnO02oZdRy0
	ODNVEkCY+N3nNIB6QoKGRQ05DnLZB+GPHK2cjmbJoqpyrQNsQSl7lBKzMSKWNYE7fzDjDcbWeHs
	VUlqOH2AOOLqLyuNLbc3vAA4/8o2kOmTvku67Ado9hh4Asz9oAcROYRX8B2YsfNlxckt4Wh3sot
	IZXcse+l/xySsRMJj5Fz9lhWhFUZG0ArOR2mYsz9BhVfMUf0+Iy6XLdmc8GofNV3oOebldomLCi
	63P8c5USIkJOTtXFL1MHlgtj2iwHPV3d6VFFGMA7dTXlNmsRBzEAv27aRKq51yTVDmxyIGIx4iv
	4ZIDwDpdMnbH1GnGPyGOkwk4wVfrO6gmG2nrNqT6/Sn7htEh+PcpK7VzXi+UbODFa04j4zg==
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97229785a.2.1796808959787;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97225785a.2.1796808959313;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm518956a12.22.2026.12.09.01.35.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:35:57 -0800 (PST)
Message-ID: <a16ecc1d-5b95-4f29-b173-ada503c22b60@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:35:54 +0100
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
Subject: Re: [PATCH v4 12/14] thunderbolt: Increase the lane adapter link-up
 timeout value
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
 <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YHETGCixRhx3z2AwkyYkm9C1DTqBWdcf
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b192100 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=s7ejEvQg8AGIjrOnqhAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: YHETGCixRhx3z2AwkyYkm9C1DTqBWdcf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX9dIJ05UlFS8h
 UJRQ2UN1lj6SrsjpKvnFTIuexFXL8K6mWCUA04Is1PIOBl/nA+nIap1AMuAQ8Bvx0wv3LDqVa8w
 IbAeG48+ZDiEjM6tCzFkHCjZ1cyz7usFmFkSY49/XNrb7wkAi5sXITw4kdQv2LraCganaFgx4hZ
 ubAxopyHLm5GhJ73uLzpJ7BY0Ld4d6hD9XwZXKbREWPzyWhrUe2J5XHo2QSwBpiIbMWeuIXJRHC
 yiP9lsVlwBKCGMMkQdI4VtUlnZmmkgR0Fi4apeqRG6rEtLEXpQlISnSzonPONcEhwxp4+HoqE3q
 2LigsVLD1Bs+qoKhFhLCgjJRwuKRHt6n3C6Xgr03PAa7APPu5KiTfbt4HjVzSDKznRSauhWlRKc
 uIG4cSNdqF/jRo88n2zTUuQbsToqyqfQeXAC0x6V/eVuDptCqclj3jfgDbsm1yoFMuUBu+sZMlw
 NJwOBlRMhgKmimmwqFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXwf479DpKRJDk
 icvol1gOEhUhnmK6MQ4c2KbbFXrzA5P9UeANcDS78L9UXPKP9y5F9Kleb3f+r52+gaS58v/1AmH
 EBiChMynYpZEV3RIhG3JzXyDBfINGbw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> when plug into a USB3 device into USB4 hub's downstream facing port
> to trigger USB4 driver wakeup, encounter the lane link up timeout
> issue, then cause USB3 hub disconnect:
> 
> thunderbolt NVDA8100:00: 0:1: failed to reach state TB_PORT_UP. Ignoring port...
> thunderbolt NVDA8100:00: 0:1: lost during suspend, disconnecting
> thunderbolt NVDA8100:00: 0:4 <-> 1:16 (USB3): deactivating
> thunderbolt NVDA8100:00: deactivating USB3 Down path from 0:4 to 1:16
> thunderbolt NVDA8100:00: deactivating USB3 Up path from 1:16 to 0:4
> thunderbolt NVDA8100:00: 0: TMU: mode change off -> bi-directional, HiFi requested
> thunderbolt NVDA8100:00: 0: TMU: mode set to: bi-directional, HiFi
> thunderbolt NVDA8100:00: 0:5: DP IN resource available after hotplug
> thunderbolt NVDA8100:00: looking for DP IN <-> DP OUT pairs:
> ...
> thunderbolt 0-0:1.1: retimer disconnected
> thunderbolt 0-1:1.1: retimer disconnected
> thunderbolt 0-1: device disconnected
> usb 2-1: USB disconnect, device number 5
> 
> Completes link training at ~1.48s (with two retimer) and transitions
> to TB_PORT_UP after change the timeout to 2s;
> 
> In the USB4 spec, Phase 5 (Link Equalization) alone is allowed up to
> 1000 ms. When add tPhase2~4 (200 ms), and retimer transaction delays
> (tCmdResponse = 50 ms), the physical link is allowed by spec to take
> 1200 ms to 1500 ms+ to complete initialization.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
