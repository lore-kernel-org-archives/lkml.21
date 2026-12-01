Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138500;
	b=YPFdca+P6pPD2by6ZkQNm0xiyXLQ7nCUFCD+QeuQbsXxEQo8xrzZwxCThl5dKMoMEhhY
	 73RU51jNHkBfbwcTX4HSNVhocB9C0nampmJxsP9JSVGnRtXaBLhSdeXZzl1lCUtf8Ygmj
	 Jv6Jx2bGmTu04VEjBTnxJ6OOJxMlctOJTPgeCWOO7g40qFqDWiX1qbDN1T9XHAC30NGYG
	 LlL3Ez97LH0BarTRR1j50sddGRB3zT7xWW/H2XSAj/7eXfLoXhQy6PSbm78supdLs51zF
	 r3gom6kHbOhBVGTitNiNCNbWi2eWjfGq2J7ayi0dWSRY7d2Euga+/V0youS18gnjbCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
	b=bqNkIcSVRDo3nQaCn7fDdhZSBsl1DNdfrhAzSuNmkNz783jIm2u/2p03qswMJiruBl5N
	 dyVT9OIxYBWaDCiZIQyyrUhzmmNj1RS3ORZDlSoM1ZNqLVQ8FjL2A3aWXfDhwsB8CLbvj
	 cqe8Dy3YKqBMrzXC15mnjORcFNCCGZYRJz2qSxV494LSOITgk7DT8BYl9cQ0YBmoJSNNC
	 0IPA4zSUGjrOxtosPvLaHOVwatQR1TK/6g2gcJoEdssFpt7sXroEbJAr9h8bIxqju9Y15
	 dRxPCwR9BDfumfmd4ldYx0kAYmSydjNetda+4ZsuWFKjDfS+7UN06s3cp6hm/70cFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt55tQIs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvCfPxsm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E61E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E61E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt55tQIs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvCfPxsm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6vBS1451504
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:21:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=; b=pt55tQIsJvd9UXAB
	pjJ7L8gNQ68dqayWujDg8qzG34q5uCFVN/a5wfrT5NVyY0dTrZ30Z/41J2Tw76c8
	1nmvWRKBtjRu2i1J29gFrtVcb8xHHGokrqbU4k70AvVFkuKlVNofCSwJxl6uKTS3
	BGEzDAlxmD7s/jczjPifQc3taeITUx0SIMAGM7crZ4dSdZ0dp4EW5x8iKLBheiUu
	g119BegrVzebES1plrCwkVrfKu0W9cu7Ky4JLIu8J1ZuKd03RT65bkSU5slSgFN0
	8Z4jvdEnsZ6iunZrnaoylOW87nmg5gbuRxphGFKd9/uXvz3vS50UcBVcmLq0VrPw
	OIHCCg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2nn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:21:39 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-85f012673cfso2327552a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138499; x=1796743299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
        b=fvCfPxsmNEx20gSwOLdeOLSdJzmhyLO4KLACdnXTMQLPS7VflsUrk1oVs+MNkWjqOR
         xv30/55/pXMqFPvRCbljObhrMqjyuSMI/WaPqZIN6kal7t4clr/uvCr6418SccFCGPx3
         NMc0bTAmSw988lHGXDHBjSNVe4CDAPRbE9cgi3XloRwBHKMI68qOD/NM0lUt8E4gziog
         o3cHout5DXMbcKgJAsx74bb5iU211XEBhqbjZ+Su4bmtO3Hjosmm2yRm8FGnaM6KE9hc
         7MHJffu/v+BY0ZK6AhsEOkZbvgQdBRxGApQX0KwU3UCV+qmLto1aVl2qc0mGuQZNLBR2
         WRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138499; x=1796743299;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
        b=24YXFIKm+24HOUAsqV6IVDdumgcxmWiCQOv1M7jMOLQ+6mhT82HeR5Wr4ItY4nFnTe
         gxAhC1BrTnErQby2+0W9uYUhpiwdzr9q30/xitppmdFqR7hyMHA+PYSSzmfvthJs5oUN
         RBDEoFa3X9ZeiyTFaIy15W4oPnDi1Bz06Fkx3A/ZzReAYcqU+vRywUYJa2RHFXZSGfWO
         Txno6kDdqig4CKvN5Y57i6evpTpcvxsX/EGvdj4ARfGQh6Yoxg8Iwb4viIK4nBMHaB6U
         y8IqUB7cSknTqA8rg2wsDd8bEOh6DiE+Ge67KdpwwFjkx6T8SkpuT7R0zVbAu1oy2101
         Gc4g==
X-Forwarded-Encrypted: i=1; AL+hErHkH+47wnVFfTiT/9EFzVa2Q7vYiEMg7roD9wI0q9L2/GWSUJ0fPL1j+oQHonSJazdRV8L/fBz47cxucrI=@vger.kernel.org
X-Gm-Message-State: APuU4Z92Rh+i/Nc2ciuuIE00TWPAZ1A3D9W2fp5x0Qccea4Goq/PtoG/
	3eKk9j0/JCYsUB0E6v1pHbC0Sct/rOedmuccNP8Z+MSu7fEpxhtRgxlXSTYnUZq8jHNNwfWa5y1
	6YCqtjEFu6fPa4gej+qkTsrVi5Ph9MvPzbAFZ96bJok7KJXNeUDn8Dp9cRj2EhP1eS3Y=
X-Gm-Gg: AZFdTZfTJv+XhhdPMDo1MKNkfBvlEulK5dRZx2jTfl1TG9pCAVMYL+AA03uyo/Km/QK
	Ug/pWDH19h/DAgyfOvFGg23a0VAw60vJnqmnx0Aos/glfvYY/H1kxWP8jvNt8np6y3uklFI7Ps4
	BUgWoJfV8LIg+2kA2cwdq/5QOIWSFc3Fc9NIpgUxDGoNbvFPuuGOgJGep/XMiX5iiIKFGvMairj
	r4iZZyPtLKtQg+Rl+ZMXCCcySX2dRCwb9s7jHPUHG87BtAeTHBtUslsmQKjLrsg4Qj6O9rRt2K+
	96bE38GUJ+cPdEswS/vCWxGesJFM32qAnIJEgdSvgNHg1BkOkiigO+kOf/BP88b19T4FN7wzXU5
	yFr+vr461vqCn6nBiAdc2XdXxVxgF21ba2F/9jnnJPC8R+aHOVY0MvbvLCvP9cCJ/R3NnqA==
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id 46e09a7af769-863153046c6mr44629739a34.1.1796138498581;
        Tue, 01 Dec 2026 07:21:38 -0800 (PST)
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id 46e09a7af769-863153046c6mr44629683a34.1.1796138498093;
        Tue, 01 Dec 2026 07:21:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm15843713a12.5.2026.12.01.07.21.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:21:37 -0800 (PST)
Message-ID: <6bbcb368-c4ca-4acd-b857-8762c2943301@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:21:35 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add the ASUS ProArt PZ14 (HT7407NA)
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
 <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2Is5eOTTaOaJ
 0arwMsPwqwUoiHbMTW8HiBDJ3gq69n/wP1qE6ZDuJ+3ApziIJEvNKQYOQRSKbkhM4yvWFKjYI+0
 axdXEDGMPxdMGi2JelNXbIZ9zB4c3Z3OPEvDKSxvWXqbBAYVYlKR2s4jBLCjgawGf48oFFe7U3k
 5eKgLMC1WFA6mfvIL7+f1KeaJb/M3FghRiuymmakEDbpxvy/47HCBTQcF8BkmcLApYnIglrpcTa
 gDbTX4hV6/l8WE2wHRSpDs2jDMfwPAtwzMy9wcN/fyPk8X0QjlnHX3VyXyQiWY2/IFzuHzf+gfU
 yk6yrUzIGNvzeVqDB1pHJEmzk0YvgDAfM/pgXUubsHyYIEvSRLL1O7KVmZg95GeUAhm2M+pgMZ1
 Wy1Hr20tNSNPuayznnY+H6R7/LG4s70quBq9Q8GjuNuQKf/j5uc6UVOHMNDz+GjxO2EgvFF8beI
 8PpU87b1lB9RAr63mYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3C7HKP42UlRr
 OQ0kYU2p6R2VblrMqiM1hF/GLMSJ8+weLqLSLMqJhfAU6fGH9p29LQZGfRoR8X+5farp8wkP5Ln
 JYq8iqZHR9TeGAJLx9ezV9Y/Y2i875g=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee603 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=x8DW1NNMkryW8w4B1AgA:9 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: 4U8BubV3C_YKaiz9mHF_BnYDhf0p_R8h
X-Proofpoint-GUID: 4U8BubV3C_YKaiz9mHF_BnYDhf0p_R8h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The ProArt PZ14 (HT7407NA) is a 14 inch OLED tablet on the Snapdragon X2
> Elite X2E-88-100, with a keyboard cover on a connector at its lower
> edge. Its board is close to the Zenbook A14 (UX3407NA): the PEP power
> tables of the two DSDTs are the same apart from the Zenbook's keyboard
> I2C bus and one touchscreen pin state, so the tree starts from
> glymur-asus-zenbook-a14-ux3407na.dts.

[...]

> Nothing here has run on the tablet yet.

I appreciate your contribution, however if "nothing here" refers
to the whole patch, this is a disqualifier.

Having someone else test this would be fine, if you know anyone
with the device.

Konrad
