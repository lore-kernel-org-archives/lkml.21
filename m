Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338047;
	b=10IF/rA/W9sD/TC2mpeWmmZXFZ7HN1JSg2AvKGafInjle+eAaECm9WQqFiChuNg4cDtn
	 THduntLf+yJ+R4erxrXlxONUPHvKqSxdsGcu7B0bRHuoanMvjj3sXQ47yOX/+V73xRTOU
	 CQYBlPH1NnW+J5Xj1pXyB/6qygkDJMy4jAKSRBDXUCJM74Uu2YyH5oUqsvPBg1YfI7SzW
	 Br0A4R6pRsmiZyhC5sKMrnpLPBoQISmvkcXBKRklpqBeGYtr8qa0YNxCO1sKEPLD1Du1J
	 mn7b87snSz9ddI39EDupM00/3ZJzxyxODcgHX4XNZaYsLZq8jnMc5r6B4xTS7VVHgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
	b=HHO+alofNZq1ssUzh8uycQvE1ERC1ohKDswNpoDvwlrjvf93RdmE17WhyoRcRFKYCEqv
	 TPNz1pno60X9hE6QtgAQZoMEpg6h/qjaaNd026RYZw1nrGEcyLU4MLZUoHn05qxiuEM3U
	 AX0//ruiQZL7dflgXLKrwGXNBS0KA8OoFM+n3yKnEy54OqSV5G4e6NSnFAVAq2S+7mVu+
	 58DdlmwcilOVimCvmm/QWS0jgDp9m59svw3SSZpbcJQUrJChC7xnQFmAPkxVRKAj3Pre2
	 qRPgwxOg7P4vYP0T7EUlfTmOJ/WagAXQCI7AVwChZf+Bg19WFp/21nFi4ZVmXzAiY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhHsQd8o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ED5606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80ED5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhHsQd8o
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8ed312932530
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=; b=cZUNDu9sffzqukgz
	BdDHqVS8aViBtw7sMR7qc0qh3SChL6j/p7/rb3rdwZOtagOfDv44i96kSfpQabM2
	shgwSKEm0b+mQGCUx/O0XnxRUY5+jp7EuMYWMAerx4NmcXrttS7MSztz0v5sU2rE
	4rJT81FtulX/b2S/ebfMzP60pGh1NbJgA9tDFpizd8S1sIElXbKJ1mdMVuPKBLGH
	XaB75bErEOSRfMQrlTnwuFxKkI+FHxylKHfV6q1zLmJiTK9JZ5rhVfPOYk3nYXFP
	kt/uVHAbjkMdzYM8O+k3JcKYQ0haPzrjtJAZag04dg6UX6LN/J5sYH3KDWRxKYxO
	M6JpQQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52ae6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:34:05 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so21009e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338045; x=1797942845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
        b=GhHsQd8ogtwNhB0+g+Kob+lCPloeqwiBPjvBn/6DbthEs6mQLHZ48WZ9n0Y2egTyrI
         qGqxWca7bK6e38sqqFbPCXI+zlRxKKzLj1RGD/efBelMb49dB8QC2a+/+zXBlrL1cbwJ
         hAgs1/+Il42r/w2pb3WZdQWjtkQ3jfiUD6oldaDTv3QD8ke2sg9/JBq07nIL9XfdlUw9
         vjWNV3KXtRVSVawfF4L14Y4oZfH5Q36f2dgjPpdVHvFoGpo1sP732HEstb6I9jleLHcx
         kD1AO8sP72ZS+YjqWEOIVVxK0RF4/fIsFyyrExS/8kPMvjUAzrzVlh0pC8d0VM/pOPll
         ptsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338045; x=1797942845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
        b=BFnAqE/A3HaQo1GEytmzstkzCIifzl8Oz/5TZPwGPukFpZ85V3kG0GUKQw+7vI1jLa
         Pt6huUXKRjQwA0rrqjY+yJ/2EyvsiHz3uBsWliV3mCtAU505svGRCvIyLhYImq4Oxnkh
         rQouNktC+QHn8yk4Ih6OTye3ypa4fpuqTSoSta71zM0dqsE0v+M4NgrdMvFClSGGyHoF
         T55/cbSenSU7C9jBiz0RlDGPJxx1HyIeeBtFYQBKmTRjQAzkI9+kJb8YrWhBFzkMW1y5
         FBObMq5o/RwjNH+IsWlRUZQ/FBpC1G7jrExm5ZWu+AMv/8TpzK/+LcU1bKCGd0Jh2oBj
         zo3A==
X-Forwarded-Encrypted: i=1; AL+hErE4Ofw7wzJjgONxV8Gfl2FV05BH4iwnBvQwLNdLazl9MUQ477bjFzQjRC7YP0XdUR9TODuckA9Msv28q0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv85GIsQp01B2pNZLA6iy+5vXjmgn1lQEqazfbNC4Wev3q4KUd
	kpE2zgBqhfdd7sIBgVmku6Zpgb7KU0p1CQIqqrVFpI7c1lVW8WJJKy5jFKSF3QxADGjEm9xeKSN
	xYKei4DeIyMY05MhKFfQhfdkxq29nC6v89RyXhVtAhYkh2eKZ+2HtEe14J4pUeyUxYI8=
X-Gm-Gg: AZFdTZdt7EEP49cu5tJhyleTN4/ph1lS3XCrC/nQPcblCdbLdC+jw9MXPqWBVQnnoLf
	k7I0Tbld8r8paYhfYwD82WU+Dfg8hH6j6b1HiHT0jYlOKejpqF4geil/1au8kyVlaxGxcXJDCeA
	hm532kSLaSbBYeUm7AuOR9ybzp2D6buqAk5h2aSj6/6OoieyetZn5UYYBXQn0aso5cBCsd4Gxee
	LdIb1/oRJrX0tTI27R2rKUWpCdNrUMFuS5idjvTnWEvRg55a9GJuRiMS1qJ+oRF2ruJTc5kvFvB
	AhUsgujRwAzSplp/Avo3xL5vTKH0IUI4CTo9fRIFU/LQr2wZ/blVo7R/sgLnkakjRf1Y6ilahBo
	eXVKzl/U0N84H+wZXzkgWHb+2KcADaQNfJAVeLGNE2+vJZJtfKR4HCzypv8Cbecrr7kAZI4M=
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1a182e933mr564674e0c.5.1797338044716;
        Tue, 15 Dec 2026 04:34:04 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1a182e933mr564661e0c.5.1797338044324;
        Tue, 15 Dec 2026 04:34:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d478esm53346366b.79.2026.12.15.04.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:34:02 -0800 (PST)
Message-ID: <58abd2e7-8e0f-4726-8005-2de95cdf8006@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:33:58 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
To: Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2133bd cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=c2b1m3NVJlNk683j4LYA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1owFAbsVrAks
 eoPr260f9kHxGvMQ5IGerfFpsZxOrO7OU1XpU767GhW59viSI+CTLlliUdahl+XOBcc6H35fYcs
 exyeE/ZbfpSDA+61L8Z57JS9kMR0XvDV0auz11EQyFf5ymScctE9SYB6499JPyYoXgL7tvN1eyo
 +SYIeg/6vRoja3ueQOU2rd3fYoXNAhht3TKxCeh+dOsNHDucBbX3Z67bNVLlqOtdBj8vmsBykWb
 1cS5mNTWwPoTJK3dEf8AIdvGTMFYgzI9kPCVUKSQ0DrzgOQITTRQGQeFBzCdeUAEcOxagmKn1Gz
 xyPrJfwGBoARktfzFOuK1HmD9NRIbDKQQIE8jr43GYSbLjPhwpqo72/rbLoDJglxBResJV91qwx
 CmnMhN2ZZqcg8WECioa+hayeQd+r2t+/owikDQu/9MahqxQHWIodawxrHj7AZObMH5ozC9kA9d6
 vRCtzHjxPDwrwSAoiqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzUllOrXZ6do/
 xrAc0PI0cMdIfV/Ncs4oQcdqB3Lm5qR5U78OkbpgDTDGjU5q54JCs2s1uR1kS5gqDRVc8Hi5ujA
 7Sgrqc0PbJ3y9ItT0yh08+jmLJN9cSo=
X-Proofpoint-ORIG-GUID: 55cQ_lwapKvfE_ePE-h-QNAvaVpRSKUc
X-Proofpoint-GUID: 55cQ_lwapKvfE_ePE-h-QNAvaVpRSKUc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/15/26 8:12 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++

There are both 2USB+HDMI and 3USB variants in the wild..
I'm debating whether we should go with a DTBO or a full
matrix of [glymur, mahua, kalambo] x [sip, cob] x [hdmi, nohdmi]
DTBs.. anyone, opinions?

Konrad
