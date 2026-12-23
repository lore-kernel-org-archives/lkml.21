Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045054;
	b=1JhxvSdTzrprqZC9ULZ6iystg35DkSHDQvFdzArIIiiGmKHDPJMIBkSCNzUstpFdaUTk
	 MOVEXGDphnBvLH/BR2evZ1JuZmQHO46iHz+4oaIloBsBBNy1wSMxiqeTqpvpUxxoDe97m
	 VJR5bkZ/UmIVQIqpCTmf1WlCQ3/hr9yfhiGDYh9DGN1K+De9nY0qybvHHVI0nkDDR7XeR
	 gnmhrI4I2c4rX8ug2xTgOH97jdQyPxwDVvzH8/AMlIUg8yDaIngX8i/rTT4u8WY33QU/4
	 DetR9XeCEDg1nHut49w9QBzzkX58m3l+in6TWnsknR1IPsDr3W+gE0d32aLmMVuOTzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0WropaZLbZR1ZE1l7UVpFir7Kd1xQc/QdYoejEEPyM=;
	b=Q4/WIf7O1cHJqV8TcuNuhv3r3ltUCw429cWd5PQFQlNdNsbaXnOuqEDP8/LQnAHNYjon
	 ts+O9KrTejnvBLeVUeViLH05e843nQdMA7Ob1rIyxohna0jYNdl7zs+eaz+OoS1AjRo2V
	 UkqzaFMDtf3GXCfR3tTmti/p7LWkvfRss21diA45QBl1uU8ziy01dvpG6L7RECfftPDY7
	 /EiAAG6WBSk+RpDxJ+6y0Ka67pDg0vzPQ0ddeLNkd9XimVRNtsmzSwaY/NzV6FHQ36Qax
	 yToqGhcjjRHwGlJZqwZucYeBpgIEoBbPnSAWMWDOHjCzPDq8DTItQLcLIDQW5Sw7d1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COK+q0uu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EVCclfds;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8FF606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8FF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COK+q0uu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EVCclfds
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpS923232404
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Y0WropaZLbZR1ZE1l7UVpFir
	7Kd1xQc/QdYoejEEPyM=; b=COK+q0uuDqv7EVSI0izshsoiXfGXENGJ/YN2/0DN
	QpDLAvUOUkeT5riw0Gs1/TX7K2y0IhqJYmWsrWiWUADwI5eu6mDQh9+Iz5bG03aT
	7gxZsVjnmRGG2JYFGzgLzsFuDqGtyGwolbXekzW1g8rPE09yRs5Cdv/KIyDBgyH1
	GSGPAKGh2OS/MLUk5R06ZWsW7Vc9V/nqSIoNat2yzL0uW0hHtGbYCfLnUh0Q0L7l
	1+IcLYFcZSAzLR6pn2zJjWAI3RswRkybOhgmz/RPkNvpJFG1t1zkVIL7yOg8T57P
	KhXrPCyA87XLOjJw1oBuhstWRCgzsTavPknLXUMih1EUDQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st9vv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:57:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so424162685a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798045052; x=1798649852; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0WropaZLbZR1ZE1l7UVpFir7Kd1xQc/QdYoejEEPyM=;
        b=EVCclfdsm2nh2hae18ax/GNf6mfAsmS8GQgJstArZ+OAd1SOPW99RjMhMj849n/ttY
         VTTybOMCxoNblLASMZAvAPswvqzDMFliB4qbX8CnrrjVeCA/zaNSZlNvAFL8WCNCQLxY
         jEJ3+VuO4KBQsoL2u423SlIR+vP1pGqFfPhWeQpTokIy9akUj6lRdWrQ5/VFFsDv2pTu
         wVpJPV76eNmia2Ab8WHynPrV6lep0VqUCBrQ6a2zfNoEbRUf0KtmXjK86EAccd4v4y2r
         0LPiXrwXbUcTQvt9+KiRw+zrqVeSTpKZmKoYY411la4i1wo2+aUJ917N+S79VSJZgmeL
         oWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045052; x=1798649852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0WropaZLbZR1ZE1l7UVpFir7Kd1xQc/QdYoejEEPyM=;
        b=Ee7mH75tyeXDRLZ63B2FGQltzGELtUmrwhjGD+RdUjmZz4xzMFGPFWcky+Ubfza9Vn
         5+ZE7/CHevlmjnPsOuJwC+VhaeWPdzQJyz4UWK1WzwEW0gyiAe0sZLtRSbgAgrB4/i2w
         mavsCgOMhD7EwPFMB3yWyz0987+E1lbd7yyBTDJowrtytnF03WzZ59SzTZLsohyNEsY2
         thYTcQjvj2qvSWYe1fVnK/5B3J2dSp36DlzgkTmV/F3e10nknIoBQDV9qln+Voalf3LN
         3FsCiirhvwmqe7C/0OEQ6V8DlznUuwzgBrjiaJ3uJWvg7E2bfKweP4C1uRXzkCxjgEOb
         DGWQ==
X-Forwarded-Encrypted: i=1; AL+hErGSnNsREbOjPfVVzlCQFJwcbBjawWv5K1SzYH8zS44EDfhf+jy4fjyBktMf0iaoGHPVkrrQsOQdW4coHMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMjYof5RpjiLSF0Sz8Uu1QXYlGLksTRHRb//G3RC5/jqDhLaHm
	kd/t1PS0kFzcY6QTTK/4mQ0fM3sQTSp1I+xfK9LU89uQ2pDLdt+m5EVn4wwbA2MTMQ/SGVGG96g
	lVf/oWP39OzPBmGuNssw1p46ZPz641o8J9SUzfUzY/fEouYZLKz1vz9M0yG1/kOxd5N4=
X-Gm-Gg: AZFdTZf7PgwvVen+vyrnvnPO6+oxO3ry8E//xex18gIeO8UyxHVQ7C7X3xXo5C8rIPs
	X5iphkmeaiF7bGZ45dUNi6sWiHvTD7xFQTVTK2xrR8egHwyp+Z1YtSUtvm4DWhjJ3eIWKqJzx/D
	KDKNeI0Nd1ivik8sWY1zn+2VfIOVUR6qKOy/cFCQztG+cnguitOJt61SQaDB8uRWEdul3Dt4Fka
	aMVR2ZBlugv81DyZ8FyufQSwdR+bwD0GXTFtWPBMgEqTG2U6RkuuUcjmxtYv7fbsaIsZVcs+qZj
	dnJd/lwLqgdlkUfjymSbhsWK6VkbEnTETINQKW4+MUtF/c2u/2JUuS2KDnOtg1l2h5K7i+DaYoY
	8OjF9HH58V55Qz95EUBxwxwoc0R2I8A1/PCKgA8AmF0P/zGqjcmgHvfKXgCFW1WSWqCnqKAiVGB
	k=
X-Received: by 2002:a05:620a:404b:b0:94c:a422:4ddf with SMTP id af79cd13be357-955a2258177mr1365187585a.28.1798045051615;
        Wed, 23 Dec 2026 08:57:31 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:94c:a422:4ddf with SMTP id af79cd13be357-955a2258177mr1365181485a.28.1798045050993;
        Wed, 23 Dec 2026 08:57:30 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm445842315e9.2.2026.12.23.08.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:57:29 -0800 (PST)
Date: Wed, 23 Dec 2026 17:57:28 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS
 platform driver
Message-ID: <ayv9eM9Nx7-jIz40@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="HbYcKkNbS1blOA9k"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NSBTYWx0ZWRfX0L0CqXawDYC3
 jy0TC11JCb0E2YqeO6Xt8faEXL29/Jy1kVkrDWQu8RhEXalqboNc7qK1cZtMasnJ27v/JJXWtKe
 Z45wZronWlzLhZlKvY0250E5NYHjxZc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NSBTYWx0ZWRfXzRG7t0WVJNxM
 Rb1ShbQ0Biojqh6eSuGoAYjBQECB1kiXGZT/swPDmZH2IRTEiLox6kXV28La07ceqG6kF5QQl3l
 SgGUeRwA2UUhJ0CKffsEUNawKludkYgUTflYT4liBk02ys2/hM57fhxj/r8zMcxOg7Sj0pUcbqm
 a1Z58Iasf0ZUVQYRYwGhu+2M/KLhjLMVl236DEHFgoVhxeIw9eZlePornOuw9sQ59kMgFgv8ZLq
 zVsSNDeEtMqlky7Y6CKJ1TuuwSFpAfu9dCua/491eXVgznRz7UIIvSuiXH4zUeVCk7m0W6hQRmW
 hfdpzyrpRD1A3ZDr8VwWtY4WBE7E2cHNOc3o4aBFeuepboOnFLh22hGjSGkBlS4rBCsQk4FYRak
 7/RWeWf3CpGQEHNV79OTiTST738Wc1GtE0pgrUM5qsZNJDUrM5i8yibZcKxMZelAcDHPKn5600g
 l/QKwGdj/VeZc7OYHkQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2bfd7c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=qh24eU0xhTbhELOcnyEA:9 a=CjuIK1q_8ugA:10 a=bodszLi_rmDpzCimioIA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: NLcwfjSbcyAIzaP7wP3fg8425arczad7
X-Proofpoint-GUID: NLcwfjSbcyAIzaP7wP3fg8425arczad7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230065

--HbYcKkNbS1blOA9k
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 22, Mohd Ayaan Anwar wrote:
> Add support for the Qualcomm XPCS driver that accesses memory-mapped PCS
> registers through a virtual MDIO bus. It has a very specific translation
> mechanism to convert MDIO read/writes to the actual MMIO location.
> Additionally, ensure that the accesses don't cross the 0x5100 size
> aperture.
>=20
> The list of implemented registers in this IP is added as a comment to
> make reviewing it easier.
>=20
> The XPCS provider owns its CSR clock and keeps the optional eee clock
> enabled for the provider lifetime.
>=20
> While the IP supports additional modes such as 10GBASE-R, 5GBASE-R and
> even SGMII, the current implementation only advertises support for
> USXGMII. Since it supports USXGMII with CL37 AN, it sets the platform
> flag to select it. Support for additional modes is deferred until they
> can be tested on actual hardware.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  drivers/net/pcs/Kconfig         |  11 ++
>  drivers/net/pcs/Makefile        |   1 +
>  drivers/net/pcs/pcs-xpcs-qcom.c | 367 ++++++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 379 insertions(+)
>=20
> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee..c11b677c99d5 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -33,6 +33,17 @@ config PCS_XPCS_ROCKCHIP
> =20
>  	  If you have a Rockchip SoC with this interface, say Y or M here.
> =20
> +config PCS_XPCS_QCOM
> +	tristate "Qualcomm XPCS controller support"
> +	depends on OF && (ARCH_QCOM || COMPILE_TEST)
> +	select PM_GENERIC_DOMAINS if PM
> +	help
> +	  Support for the memory-mapped DesignWare XPCS on Qualcomm Nord.
> +	  This driver provides a register access bus for the XPCS core and
> +	  manages the clocks needed for USXGMII link operation.
> +
> +	  If you have a Qualcomm SoC with this interface, say Y or M here.
> +
>  endif # PCS_XPCS
> =20
>  config PCS_LYNX
> diff --git a/drivers/net/pcs/Makefile b/drivers/net/pcs/Makefile
> index f9f6cf2578d7..95d404d46aba 100644
> --- a/drivers/net/pcs/Makefile
> +++ b/drivers/net/pcs/Makefile
> @@ -5,6 +5,7 @@ pcs_xpcs-$(CONFIG_PCS_XPCS)	:=3D pcs-xpcs.o pcs-xpcs-nxp.=
o pcs-xpcs-wx.o
> =20
>  obj-$(CONFIG_PCS_XPCS)		+=3D pcs_xpcs.o
>  obj-$(CONFIG_PCS_XPCS_PLATFORM) +=3D pcs-xpcs-plat.o
> +obj-$(CONFIG_PCS_XPCS_QCOM)	+=3D pcs-xpcs-qcom.o
>  obj-$(CONFIG_PCS_XPCS_ROCKCHIP) +=3D pcs-xpcs-rk.o
>  obj-$(CONFIG_PCS_LYNX)		+=3D pcs-lynx.o
>  obj-$(CONFIG_PCS_MTK_LYNXI)	+=3D pcs-mtk-lynxi.o
> diff --git a/drivers/net/pcs/pcs-xpcs-qcom.c b/drivers/net/pcs/pcs-xpcs-q=
com.c
> new file mode 100644
> index 000000000000..7b8d8d344491
> --- /dev/null
> +++ b/drivers/net/pcs/pcs-xpcs-qcom.c
> @@ -0,0 +1,367 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Qualcomm Nord DesignWare XPCS platform driver
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/atomic.h>
> +#include <linux/clk.h>
> +#include <linux/device.h>
> +#include <linux/io.h>
> +#include <linux/mdio.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/property.h>
> +
> +#include "pcs-xpcs.h"
> +
> +/* Byte offsets and sizes of the 32-bit register windows. */
> +#define QCOM_XPCS_SR_PCS_BASE	0x0000
> +#define QCOM_XPCS_SR_PCS_SIZE	0x2000
> +#define QCOM_XPCS_VR_PCS_BASE	0x2000
> +#define QCOM_XPCS_VR_PCS_SIZE	0x1000
> +#define QCOM_XPCS_SR_MII_BASE	0x4000
> +#define QCOM_XPCS_SR_MII_SIZE	0x1000
> +#define QCOM_XPCS_VR_MII_BASE	0x5000
> +#define QCOM_XPCS_VR_MII_SIZE	0x0100
> +#define QCOM_XPCS_REG_SIZE	0x5100
> +#define QCOM_XPCS_VENDOR		0x8000
> +
> +struct qcom_xpcs {
> +	struct device *dev;
> +	void __iomem *base;
> +	struct clk *csr_clk;
> +	const struct dw_xpcs_platform_data *pdata;
> +};
> +
> +/*
> + * Temporarily document all registers implemented by this IP to aid revi=
ew.
> + *
> + * MMD 3 (PCS), standard register window: 38 registers
> + * C45     MMIO    Register
> + * 0x0000  0x0000  SR_XS_PCS_CTRL1
> + * 0x0001  0x0004  SR_XS_PCS_STS1
> + * 0x0002  0x0008  SR_XS_PCS_DEV_ID1
> + * 0x0003  0x000c  SR_XS_PCS_DEV_ID2
> + * 0x0004  0x0010  SR_XS_PCS_SPD_ABL
> + * 0x0005  0x0014  SR_XS_PCS_DEV_PKG1
> + * 0x0006  0x0018  SR_XS_PCS_DEV_PKG2
> + * 0x0007  0x001c  SR_XS_PCS_CTRL2
> + * 0x0008  0x0020  SR_XS_PCS_STS2
> + * 0x0009  0x0024  SR_XS_PCS_STS3
> + * 0x000e  0x0038  SR_XS_PCS_PKG1
> + * 0x000f  0x003c  SR_XS_PCS_PKG2
> + * 0x0014  0x0050  SR_XS_PCS_EEE_ABL
> + * 0x0015  0x0054  SR_XS_PCS_EEE_ABL2
> + * 0x0016  0x0058  SR_XS_PCS_EEE_WKERR
> + * 0x0018  0x0060  SR_XS_PCS_LSTS
> + * 0x0019  0x0064  SR_XS_PCS_TCTRL
> + * 0x0020  0x0080  SR_XS_PCS_KR_STS1
> + * 0x0021  0x0084  SR_XS_PCS_KR_STS2
> + * 0x0022  0x0088  SR_XS_PCS_TP_A0
> + * 0x0023  0x008c  SR_XS_PCS_TP_A1
> + * 0x0024  0x0090  SR_XS_PCS_TP_A2
> + * 0x0025  0x0094  SR_XS_PCS_TP_A3
> + * 0x0026  0x0098  SR_XS_PCS_TP_B0
> + * 0x0027  0x009c  SR_XS_PCS_TP_B1
> + * 0x0028  0x00a0  SR_XS_PCS_TP_B2
> + * 0x0029  0x00a4  SR_XS_PCS_TP_B3
> + * 0x002a  0x00a8  SR_XS_PCS_TP_CTRL
> + * 0x002b  0x00ac  SR_XS_PCS_TP_ERRCTR
> + * 0x0708  0x1c20  SR_PCS_TIME_SYNC_PCS_ABL
> + * 0x0709  0x1c24  SR_PCS_TIME_SYNC_TX_MAX_DLY_LWR
> + * 0x070a  0x1c28  SR_PCS_TIME_SYNC_TX_MAX_DLY_UPR
> + * 0x070b  0x1c2c  SR_PCS_TIME_SYNC_TX_MIN_DLY_LWR
> + * 0x070c  0x1c30  SR_PCS_TIME_SYNC_TX_MIN_DLY_UPR
> + * 0x070d  0x1c34  SR_PCS_TIME_SYNC_RX_MAX_DLY_LWR
> + * 0x070e  0x1c38  SR_PCS_TIME_SYNC_RX_MAX_DLY_UPR
> + * 0x070f  0x1c3c  SR_PCS_TIME_SYNC_RX_MIN_DLY_LWR
> + * 0x0710  0x1c40  SR_PCS_TIME_SYNC_RX_MIN_DLY_UPR
> + *
> + * MMD 3 (PCS), vendor-specific register window: 23 registers
> + * C45     MMIO    Register
> + * 0x8000  0x2000  VR_XS_PCS_DIG_CTRL1
> + * 0x8001  0x2004  VR_XS_PCS_DIG_CTRL2
> + * 0x8002  0x2008  VR_XS_PCS_DIG_ERRCNT_SEL
> + * 0x8004  0x2010  VR_XS_PCS_XAUI_CTRL
> + * 0x8005  0x2014  VR_XS_PCS_DEBUG_CTRL
> + * 0x8006  0x2018  VR_XS_PCS_EEE_MCTRL0
> + * 0x8007  0x201c  VR_XS_PCS_KR_CTRL
> + * 0x8008  0x2020  VR_XS_PCS_EEE_TXTIMER
> + * 0x8009  0x2024  VR_XS_PCS_EEE_RXTIMER
> + * 0x800b  0x202c  VR_XS_PCS_EEE_MCTRL1
> + * 0x8010  0x2040  VR_XS_PCS_DIG_STS
> + * 0x8011  0x2044  VR_XS_PCS_ICG_ERRCNT1
> + * 0x8015  0x2054  VR_XS_PCS_GPIO
> + * 0x8018  0x2060  VR_XS_PCS_CDT_STS
> + * 0x8019  0x2064  VR_XS_PCS_MISC_STS
> + * 0x801f  0x207c  VR_XS_PCS_NSNPS_EEE_CTRL
> + * 0x80f0  0x23c0  VR_XS_PCS_SFTY_UE_INTR0
> + * 0x80f1  0x23c4  VR_XS_PCS_SFTY_ERR_INJ
> + * 0x80f2  0x23c8  VR_XS_PCS_SFTY_CE_INTR
> + * 0x80f3  0x23cc  VR_XS_PCS_SFTY_DBG_CTRL
> + * 0x80f4  0x23d0  VR_XS_PCS_SFTY_DISABLE
> + * 0x80f5  0x23d4  VR_XS_PCS_SFTY_TMR_CTRL
> + * 0x80f8  0x23e0  VR_XS_PCS_SFTY_UE_INTR1
> + *
> + * MMD 31 (VEND2), SR_MII register window: 8 registers
> + * C45     MMIO    Register
> + * 0x0000  0x4000  SR_MII_CTRL
> + * 0x0001  0x4004  SR_MII_STS
> + * 0x0002  0x4008  SR_MII_DEV_ID1
> + * 0x0003  0x400c  SR_MII_DEV_ID2
> + * 0x0004  0x4010  SR_MII_AN_ADV
> + * 0x0005  0x4014  SR_MII_LP_BABL
> + * 0x0006  0x4018  SR_MII_AN_EXPN
> + * 0x000f  0x403c  SR_MII_EXT_STS
> + *
> + * MMD 31 (VEND2), VR_MII register window: 5 registers
> + * C45     MMIO    Register
> + * 0x8000  0x5000  VR_MII_DIG_CTRL1
> + * 0x8001  0x5004  VR_MII_AN_CTRL
> + * 0x8002  0x5008  VR_MII_AN_INTR_STS
> + * 0x8004  0x5010  VR_MII_DIG_CTRL3
> + * 0x800a  0x5028  VR_MII_LINK_TIMER_CTRL
> + *
> + */
> +static int qcom_xpcs_reg_offset(int devad, int reg)

nit: I guess we can use u32 for reg

> +{
> +	unsigned int base, size;
> +
> +	if (reg < 0 || reg > 0xffff)
> +		return -EINVAL;
> +
> +	switch (devad) {
> +	case MDIO_MMD_PCS:
> +		if (reg & QCOM_XPCS_VENDOR) {
> +			base =3D QCOM_XPCS_VR_PCS_BASE;
> +			size =3D QCOM_XPCS_VR_PCS_SIZE;
> +		} else {
> +			base =3D QCOM_XPCS_SR_PCS_BASE;
> +			size =3D QCOM_XPCS_SR_PCS_SIZE;
> +		}
> +		break;
> +	case MDIO_MMD_VEND2:
> +		if (reg & QCOM_XPCS_VENDOR) {
> +			base =3D QCOM_XPCS_VR_MII_BASE;
> +			size =3D QCOM_XPCS_VR_MII_SIZE;
> +		} else {
> +			base =3D QCOM_XPCS_SR_MII_BASE;
> +			size =3D QCOM_XPCS_SR_MII_SIZE;
> +		}
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	reg &=3D ~QCOM_XPCS_VENDOR;
> +	if ((unsigned int)reg >=3D size / sizeof(u32))
> +		return -EINVAL;
> +
> +	return base + reg * sizeof(u32);
> +}
> +
> +static int qcom_xpcs_read_c45(struct mii_bus *bus, int addr, int devad, =
int reg)
> +{
> +	struct qcom_xpcs *xpcs =3D bus->priv;
> +	int offset, ret;
> +
> +	if (addr !=3D 0)
> +		return -ENODEV;
> +
> +	/* IEEE 802.3 clause 45.2: undefined registers read as zero. */
> +	offset =3D qcom_xpcs_reg_offset(devad, reg);
> +	if (offset < 0)
> +		return 0;
> +
> +	ret =3D pm_runtime_resume_and_get(xpcs->dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret =3D readl(xpcs->base + offset) & 0xffff;
> +	pm_runtime_put(xpcs->dev);
> +	return ret;
> +}
> +
> +static int qcom_xpcs_write_c45(struct mii_bus *bus, int addr, int devad,=
 int reg,
> +			       u16 val)
> +{
> +	struct qcom_xpcs *xpcs =3D bus->priv;
> +	int offset, ret;
> +
> +	if (addr !=3D 0)
> +		return -ENODEV;
> +
> +	offset =3D qcom_xpcs_reg_offset(devad, reg);
> +	if (offset < 0)
> +		return 0;
> +
> +	ret =3D pm_runtime_resume_and_get(xpcs->dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	writel(val, xpcs->base + offset);
> +	pm_runtime_put(xpcs->dev);
> +	return 0;
> +}
> +
> +static int qcom_xpcs_read_c22(struct mii_bus *bus, int addr, int reg)
> +{
> +	return qcom_xpcs_read_c45(bus, addr, MDIO_MMD_VEND2, reg);
> +}
> +
> +static int qcom_xpcs_write_c22(struct mii_bus *bus, int addr, int reg, u=
16 val)
> +{
> +	return qcom_xpcs_write_c45(bus, addr, MDIO_MMD_VEND2, reg, val);
> +}
> +
> +static void qcom_xpcs_exit_pm(void *data)
> +{
> +	struct qcom_xpcs *xpcs =3D data;
> +
> +	pm_runtime_disable(xpcs->dev);
> +	if (!pm_runtime_status_suspended(xpcs->dev))
> +		clk_disable_unprepare(xpcs->csr_clk);
> +	pm_runtime_set_suspended(xpcs->dev);
> +	if (IS_ENABLED(CONFIG_PM))
> +		dev_pm_genpd_rpm_always_on(xpcs->dev, false);
> +}
> +
> +static int qcom_xpcs_probe(struct platform_device *pdev)
> +{
> +	static atomic_t id =3D ATOMIC_INIT(-1);
> +	struct device *dev =3D &pdev->dev;
> +	struct mdio_device *mdiodev;
> +	struct qcom_xpcs *xpcs;
> +	struct resource *res;
> +	struct mii_bus *bus;
> +	struct clk *eee_clk;
> +	int ret;
> +
> +	xpcs =3D devm_kzalloc_obj(dev, *xpcs);
> +	if (!xpcs)
> +		return -ENOMEM;
> +	xpcs->dev =3D dev;
> +	platform_set_drvdata(pdev, xpcs);
> +	xpcs->pdata =3D device_get_match_data(dev);
> +	if (!xpcs->pdata)
> +		return -EINVAL;
> +
> +	res =3D platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +	if (!res || resource_size(res) < QCOM_XPCS_REG_SIZE)
> +		return dev_err_probe(dev, -EINVAL, "Invalid register aperture\n");

nit: some 'new lines make it easier to follow the code ;)

> +	xpcs->base =3D devm_ioremap_resource(dev, res);
> +	if (IS_ERR(xpcs->base))
> +		return PTR_ERR(xpcs->base);
> +
> +	/* Keep the optional EEE clock enabled while the PCS provider is active=
=2E */
> +	eee_clk =3D devm_clk_get_optional_enabled(dev, "eee");
> +	if (IS_ERR(eee_clk))
> +		return dev_err_probe(dev, PTR_ERR(eee_clk), "Failed to enable EEE cloc=
k\n");
> +	xpcs->csr_clk =3D devm_clk_get(dev, "csr");
> +	if (IS_ERR(xpcs->csr_clk))
> +		return dev_err_probe(dev, PTR_ERR(xpcs->csr_clk), "Failed to get CSR c=
lock\n");
> +
> +	ret =3D clk_prepare_enable(xpcs->csr_clk);
> +	if (ret)
> +		return ret;

nit: why not using devm_clk_get_enabled()?

> +	ret =3D pm_runtime_set_active(dev);
> +	if (ret)
> +		goto err_clk;
> +
> +	/* Gate CSR access at runtime without losing the PCS state. */
> +	if (IS_ENABLED(CONFIG_PM)) {
> +		ret =3D dev_pm_genpd_rpm_always_on(dev, true);
> +		if (ret)
> +			goto err_clk;
> +	}
> +	pm_runtime_enable(dev);
> +	ret =3D devm_add_action_or_reset(dev, qcom_xpcs_exit_pm, xpcs);
> +	if (ret)
> +		return ret;
> +
> +	bus =3D devm_mdiobus_alloc_size(dev, 0);
> +	if (!bus)
> +		return -ENOMEM;
> +	bus->name =3D "Qualcomm Nord DW XPCS MCI/APB3";
> +	bus->parent =3D dev;
> +	bus->priv =3D xpcs;
> +	bus->phy_mask =3D ~0;
> +	bus->read =3D qcom_xpcs_read_c22;
> +	bus->write =3D qcom_xpcs_write_c22;
> +	bus->read_c45 =3D qcom_xpcs_read_c45;
> +	bus->write_c45 =3D qcom_xpcs_write_c45;
> +	snprintf(bus->id, MII_BUS_ID_SIZE, "qcom-xpcs-%x", atomic_inc_return(&i=
d));
> +	ret =3D devm_mdiobus_register(dev, bus);
> +	if (ret)
> +		return ret;
> +
> +	mdiodev =3D mdio_device_create(bus, 0);
> +	if (IS_ERR(mdiodev))
> +		return PTR_ERR(mdiodev);
> +	device_set_node(&mdiodev->dev, fwnode_handle_get(dev_fwnode(dev)));
> +	dev_set_of_node_reused(&mdiodev->dev);
> +	/* Consumers find this child with xpcs_create_fwnode(). */
> +	mdiodev->dev.platform_data =3D (void *)xpcs->pdata;
> +	ret =3D mdio_device_register(mdiodev);
> +	if (ret) {
> +		mdio_device_free(mdiodev);
> +		return ret;
> +	}
> +
> +	pm_runtime_idle(dev);
> +	return 0;
> +
> +err_clk:
> +	clk_disable_unprepare(xpcs->csr_clk);
> +	pm_runtime_set_suspended(dev);
> +	return ret;
> +}
> +
> +static int qcom_xpcs_runtime_suspend(struct device *dev)
> +{
> +	struct qcom_xpcs *xpcs =3D dev_get_drvdata(dev);
> +
> +	clk_disable_unprepare(xpcs->csr_clk);
> +	return 0;
> +}
> +
> +static int qcom_xpcs_runtime_resume(struct device *dev)
> +{
> +	struct qcom_xpcs *xpcs =3D dev_get_drvdata(dev);
> +
> +	return clk_prepare_enable(xpcs->csr_clk);
> +}
> +
> +static DEFINE_RUNTIME_DEV_PM_OPS(qcom_xpcs_pm_ops,
> +				qcom_xpcs_runtime_suspend,
> +				qcom_xpcs_runtime_resume, NULL);
> +
> +static const struct dw_xpcs_platform_data qcom_nord_xpcs_data =3D {
> +	.info =3D {
> +		.pcs =3D DW_XPCS_ID_NATIVE,
> +		.pma =3D DW_XPCS_PMA_ID_NATIVE,
> +	},
> +	.flags =3D DW_XPCS_USXGMII_C37_AN,
> +};
> +
> +static const struct of_device_id qcom_xpcs_of_match[] =3D {
> +	{ .compatible =3D "qcom,nord-dw-xpcs", .data =3D &qcom_nord_xpcs_data },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, qcom_xpcs_of_match);
> +
> +static struct platform_driver qcom_xpcs_driver =3D {
> +	.probe =3D qcom_xpcs_probe,
> +	.driver =3D {
> +		.name =3D "qcom-xpcs",
> +		.of_match_table =3D qcom_xpcs_of_match,
> +		.pm =3D pm_ptr(&qcom_xpcs_pm_ops),
> +	},
> +};
> +module_platform_driver(qcom_xpcs_driver);
> +
> +MODULE_DESCRIPTION("Qualcomm Nord DesignWare XPCS platform driver");
> +MODULE_LICENSE("GPL");
>=20
> --=20
> 2.34.1
>=20

--HbYcKkNbS1blOA9k
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayv9eAAKCRA6cBh0uS2t
rKY+AP0Xe1MJHcngtPfBID1o1cPnUc0AK8+W6XH8ZNjUxMdFuAD+OwexrWhDYhRP
cjLnhOucvkCKvIK0D5KKvVeM4bjG2gw=
=hnLB
-----END PGP SIGNATURE-----

--HbYcKkNbS1blOA9k--
