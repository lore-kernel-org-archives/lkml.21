Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826358;
	b=zCmHPXgC517gvPWwkUxfq1OD8divzrwUZN3utERHmNheUPPktzwjX3Iw9VJc6giwPvBe
	 4BPmOldlkVxr5jq8g8Eoo4UM+gnxQTnRkaJFAhIm1LreJVkQfmfoKnMDr9mUANj0/g8Ci
	 EwyhFQstdCjtxvgH2VI5MGBvTlOem4MDl7euy3DZP4yO+vS7Vi3yoIrjzpgZ6a5jOrGTP
	 k9MsejqW1CpdgcFEgu5SKHb7D1N7Y/RTjhNz/iapUNeYuCM9tJhxTgjOgvt7x+x4SrxCb
	 M/BLxf6iAXa4xqaBvlcEgp3uUDMgtrlTMGlm+EOiPfZRdA/Q8ExqVjjDmKiSfAnot0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfOpYtiSBYGHTReXWqpefZxHnnp2a2vRmpsZSj5dKTM=;
	b=jHTIU5zFUWNPhy705Ahs7QX1K6njmV4N3ew66+/tfRqXJUJtXQpUF+EMrKb1r3qglWn4
	 /zEA6v6fxZl21fFpPLOtkNJFvl1YT5fAJ13PmDgSFEUCHX+hGViSdHRbkwzCi1xT9YLMI
	 0rzCcJECS7GUL7hGIwBKgAp4gkkWS16ZJZxPRj+5xLbbZ44MmDyUJmAyNTqPnxsu4PSjx
	 h8rsyfZnVzEDZ++lr1y6ykbPRvFt0f5xsfmMDJGDUXKhkM0LwgQQHI1lWa17A8psJU1Oe
	 +87ASIoW57c9Wd5Cy/fSnjs09fXLKXMiPrSPHJ8qgFamtUePA97YW4rNKeHmxvdkdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VRWy/hZ7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F+RD4MSH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A197606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A197606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRWy/hZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F+RD4MSH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSC33665755
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfOpYtiSBYGHTReXWqpefZxH
	nnp2a2vRmpsZSj5dKTM=; b=VRWy/hZ7EOWhByai/Uh4BycLzStfc3z8OF5pd6bg
	msORzPW7wgPJ/EnlKnEfKjKGhLQ7s4i3U0CuxRlnuYpigItLLN3x3qhkhF7ytqLN
	2nqZejRYk0XAuHdWOB5AjqxvWYCNHvVM9iaVET5hsFNMEmJk7M0kuTQy2Oq34XHT
	5uxU/90A+RdCU+KrfWXlJYMwk6TcDp0Yy9eR+Auy5n8mwqXo9xuP8/sIpR75vlcS
	gxpHtEnL3WnpjUgKzDZwcE+lZ6kkI1WG/rY654t7ta5Ra2/4uwWYk2Pr+nhOfj8d
	RCel2bc6+DoB8AtjYW2+hcsvyVbNi3KcxsC3oG79PBIgog==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab16r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:25:56 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db196d1845so632052137.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826356; x=1797431156; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfOpYtiSBYGHTReXWqpefZxHnnp2a2vRmpsZSj5dKTM=;
        b=F+RD4MSHaF77gqkjGUJ6ogByq3SzQWp9+zy/kKxVtAe2+BomYM9QKvEfQiBuZpgf2F
         OZd92jYr/R7i6zTIhFSOkh+UwAR6xc/sgeLY057bKbBImY695AXkHIaOA/ogRR9Vblkd
         Kazl56/pf9Ku1FLxw3qGIdhxzA6uPaVL+WlF6TSPkr8IOSej1XT5DAXDxgG176UDw4ho
         NKmxqCtQ1H2sqReau0WDlQDJPJXfxT2y3i6IVZJ4N5/iJaoDkM8QBVpujr+wCHqIGNpE
         1ZSkaS4fqA+Uag7YuTIy3/2TnS+/3RNC9ZRAZDteJu50Majy0kZs+s1vwVV7UPB/NCAa
         FKpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826356; x=1797431156;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfOpYtiSBYGHTReXWqpefZxHnnp2a2vRmpsZSj5dKTM=;
        b=HRmxOSqUe1UIcpw72rkFjPFbizecTRFg//fL7JwmvnfiLgKilMhCeS7TJi/oJYMUwH
         78Ctbqn9caDUf/rvurtd2tbsCdndIWM9PB+lHUykBIAdZQTidZGqQpiYnQxS12a6iJUH
         cwldJVP3kuJed8odPS78kBnyV6Q6mMeMaR0cXfR3jgxXtzTM8aUdcuDBIv9Aae5crFeH
         1giVs6U+gfvw9jbsShHHaI67eNZSvg9vbgzS8BaHTxr728L/4hOkJaF7iWJaoUAXOFZq
         ZD7cUNL6KpjbmEuvpw8Is4+w3Ng/g6iruszRiaV0w7pzu7vVikUuEhqUrUFkms3O/bUh
         U9xQ==
X-Forwarded-Encrypted: i=1; AL+hErGy1DGUr7Qi5C8X5/xlzdaXxqyU2UWqiSDwHpMfoFRGuwAKtadk+mVlSykdf+PDnA8SGN/IAQ8g1xmu6KQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcZpJ/CFttMPwcM9+Mw3eHGgCQwTIOiFvFWL/izkgW7d7G2btp
	CfzhU5r9+hVBK5MZZuBiX3y7u5RrgiRXmmT/0WCSXfLuXbvyuiBkoKE9qB5BXvLlqUYutfF7IRA
	rCL8RszqSjM3L53QiJdl5OSefGk3M5PadoR21d7qXZp4HaCEk0APDSO0lNH/uiDfctj8=
X-Gm-Gg: AZFdTZfULwkiFkWbSuU0kR1uAIpAiMjlVmG1FWQR8MF0tzUsNtYBkPffsn5eIcrrXRO
	HwGsCEDu7nBIVIALI0/cFVgZRicIRAPPKYQ4Kr+Pa9PIumuHP9dVn1/TSKSS1YVH6unBbAJ+d9H
	1j/itMfZHHtk2AY4z1ZgnxlyuQVzRQmDrvhmmVxqT6Qy2BovK1yTMiELkItDqgof6qrSOOePtEk
	t1uuOCEmshoq/mp90kNnT1MWi6FkMwcTEu/9fIb5N8bf5RCp1LIky0A5xlE8qt9fN5YwOo4jPG9
	lE4aJj9X4TjdcChspYd9evktFvxpHjBIzDEgg64jbrBehO6fcilY/N0OesAUfCClJbosqZEkJpY
	0hLutj1dDvxrS9DZKRpsIbtSit44EmEZLW9Zc4vXCunglQY400dR5xGrxI0jYmg==
X-Received: by 2002:a05:6102:5124:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db48fdb82dmr1106664137.34.1796826355273;
        Wed, 09 Dec 2026 06:25:55 -0800 (PST)
X-Received: by 2002:a05:6102:5124:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db48fdb82dmr1106651137.34.1796826354667;
        Wed, 09 Dec 2026 06:25:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a3380fdsm6564327f8f.55.2026.12.09.06.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:25:53 -0800 (PST)
Date: Wed, 9 Dec 2026 15:25:52 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
        daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
        marex@nabladev.com, changhuang.liang@starfivetech.com,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
Message-ID: <axlk8KNSvG4m96W2@lore-desk>
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="d62+6o9WhumEuaXi"
Content-Disposition: inline
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1964f4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=iOVxG0qJidNQHnEoZyAA:9 a=CjuIK1q_8ugA:10
 a=wSHYKqlK-6CiyBxMAXUA:9 a=crWF4MFLhNY0qMRaF8an:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-ORIG-GUID: rmVoSyiMyF31uC1A3j4s9p3dWyUX8BjU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+LY2Swy+r558
 ojPU+2ohzJwzwKgvVw8WNZzfppW47sYQ0H/zYMhXcFx+DSA+jb8c7ItQrHBKlrFemXf/tXK7oIQ
 016nzH14rYKsbolZ7pmZduOMN4erMQMA9vjbijsu8V7HHs6lQUtqQdCQJBs3Lk+UdTxnIzryelO
 eIN87n6mlH0KTVoMW+RaFb9ZNA7kCL2ozlddWop+Q31nanaWDdRHu6qXooxFhW4xPVhnG9jhyBT
 8MnSifLz8bLKou9wD9c2DxXfGV52dzq2XXMpDdFj0z9UBlfLvpaOQJHxDJVeOB9ihRf1hu324rh
 ck4FQ6tmyEtWzWEFMeo+nqQ6aYtsBmagfB2y56RLDAvfynfTvNXZrVYMh/1SrYto/luH1yRX0gq
 UrYu1X1ufFSDPFGbkEd80DONqp4oNLLBMuH80o84n9i7JmR0+qoyX7s+PmDnfPGSSdir1YW7e6f
 faOpIMwyUZRjbt8cU0Q==
X-Proofpoint-GUID: rmVoSyiMyF31uC1A3j4s9p3dWyUX8BjU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX29hPGfx7MPbb
 mpxpVDbb8WuGwZvjXQJjI1QgsTnknNT1y0S0HO2DT1bLBuTh7TUHvpOEqk8uL9bJNgmVnut3syZ
 WiEt50v+mChrjjVFTE9svUMCX8aDJo4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

--d62+6o9WhumEuaXi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
>=20
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
>=20
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
>=20
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  MAINTAINERS              |   1 +
>  drivers/clk/Kconfig      |  10 ++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-tc9564.c | 343 +++++++++++++++++++++++++++++++++++++++
>  drivers/misc/Kconfig     |   1 +
>  5 files changed, 356 insertions(+)
>  create mode 100644 drivers/clk/clk-tc9564.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 23f9afcb5fe7c..f6574caff6e43 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28883,6 +28883,7 @@ M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	drivers/clk/clk-tc9564.c
>  F:	include/dt-bindings/clock/toshiba,tc9564.h
> =20
>  TOSHIBA TC9564 PCI DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184ec..da547851c7c2b 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>  	help
>  	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
> =20
> +config COMMON_CLK_TC9564
> +	tristate "Toshiba TC9564 clock support"
> +	select AUXILIARY_BUS
> +	imply RESET_TC9564
> +	help
> +	  This enables support for the clock controller embedded in the
> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
> +	  reset device, which is represented as an auxiliary device created
> +	  by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>  	tristate "Clock Driver for TI TPS68470 PMIC"
>  	depends on I2C
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 99377a13ebc57..d67cfb6d623d3 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+=3D clk-si570.o
>  obj-$(CONFIG_COMMON_CLK_SP7021)		+=3D clk-sp7021.o
>  obj-$(CONFIG_COMMON_CLK_STM32F)		+=3D clk-stm32f4.o
>  obj-$(CONFIG_COMMON_CLK_STM32H7)	+=3D clk-stm32h7.o
> +obj-$(CONFIG_COMMON_CLK_TC9564)		+=3D clk-tc9564.o
>  obj-$(CONFIG_COMMON_CLK_TPS68470)      +=3D clk-tps68470.o
>  obj-$(CONFIG_CLK_TWL6040)		+=3D clk-twl6040.o
>  obj-$(CONFIG_CLK_TWL)			+=3D clk-twl.o
> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> new file mode 100644
> index 0000000000000..b3e5e0f2f1014
> --- /dev/null
> +++ b/drivers/clk/clk-tc9564.c
> @@ -0,0 +1,343 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights res=
erved.
> + */
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/clk-provider.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +#include <linux/soc/qcom/tc9563.h>
> +
> +#include <dt-bindings/clock/toshiba,tc9564.h>
> +
> +/*
> + * The Toshiba TC9564 is an SoC accessed by a host system through the
> + * upstream PCIe port on the PCIe switch it implements.  The chip includ=
es
> + * an embedded PCIe endpoint that provides access to various peripherals
> + * within the SoC via its BARs, including a simple controller to gate
> + * internal clocks, and a reset controller.
> + *
> + * A 25 MHz input oscillator drives an internal PLL.  A set of fixed rate
> + * clocks is derived from the PLL, and a set of gate clocks are children
> + * of the fixed rate clocks.  An auxiliary device is created by this dri=
ver
> + * to represent the reset controller.
> + */
> +
> +/*
> + * Two registers implement the bits that control whether our clocks are
> + * enabled.  These offsets are relative to the address space defined in
> + * devicetree.
> + */
> +#define CLOCK0_OFFSET	0x0
> +#define CLOCK1_OFFSET	0x8
> +
> +struct fixed_init {
> +	const char *name;
> +	unsigned int div;	/* Rate is PLL rate divided by this */
> +};
> +
> +struct gate_init {
> +	const char *name;
> +	unsigned long parent_rate;
> +	u8 offset;		/* Control register offset (0x0 or 0x8) */
> +	u8 bit;			/* Bit in the control register (0-31) */
> +	bool critical;
> +};
> +
> +/* Device IDs used for auxiliary bus reset devices */
> +static DEFINE_IDA(reset_ids);
> +
> +/*
> + * Fixed clocks are derived directly from the PLL, which runs at 1250 MH=
z.
> + * Each fixed clock divides the PLL rate by an integral amount.  No two
> + * fixed clocks have the same rate.
> + */
> +static const struct fixed_init fixed_init[] =3D {
> +	{ .name =3D "312.5MHz", .div =3D 4, },
> +	{ .name =3D "250MHz", .div =3D 5, },
> +	{ .name =3D "125MHz", .div =3D 10, },
> +	{ .name =3D "62.5MHz", .div =3D 20, },
> +};
> +#define FIXED_COUNT	ARRAY_SIZE(fixed_init)
> +
> +/*
> + * Each gate clock runs at a fixed rate, determined by the rate of a fix=
ed
> + * rate parent clock.  Bits in two registers are used to enable/disable
> + * these clocks.  Gate clocks determine their parent by finding the fixed
> + * rate clock that has the desired clock rate.
> + */
> +static const struct gate_init gate_init[] =3D {
> +	[TC9564_CLK_MAC0_TX] =3D {
> +		.name =3D "MAC0-TX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 7,
> +	},
> +	[TC9564_CLK_PCIE] =3D {
> +		.name =3D "PCIe",
> +		.parent_rate =3D 250000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 9,
> +		.critical =3D true,
> +	},
> +	[TC9564_CLK_I2C] =3D {
> +		.name =3D "i2c",
> +		.parent_rate =3D 62500000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 12,
> +		.critical =3D true,
> +	},
> +	[TC9564_CLK_MAC0_RX] =3D {
> +		.name =3D "MAC0-RX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 14,
> +	},
> +	[TC9564_CLK_MSIGEN] =3D {
> +		.name =3D "msigen",
> +		.parent_rate =3D 125000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 18,
> +	},
> +	[TC9564_CLK_MAC0_125M] =3D {
> +		.name =3D "MAC0-125MHz",
> +		.parent_rate =3D 125000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 29,
> +	},
> +	[TC9564_CLK_MAC0_ALL] =3D {
> +		.name =3D "MAC0-ALL",
> +		.parent_rate =3D 250000000,
> +		.offset =3D CLOCK0_OFFSET,
> +		.bit =3D 31,
> +	},
> +	[TC9564_CLK_MAC1_TX] =3D {
> +		.name =3D "MAC1-TX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 7,
> +	},
> +	[TC9564_CLK_MAC1_RX] =3D {
> +		.name =3D "MAC1-RX",
> +		.parent_rate =3D 312500000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 14,
> +	},
> +	[TC9564_CLK_MAC1_125M] =3D {
> +		.name =3D "MAC1-125MHz",
> +		.parent_rate =3D 125000000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 29,
> +	},
> +	[TC9564_CLK_MAC1_ALL] =3D {
> +		.name =3D "MAC1-ALL",
> +		.parent_rate =3D 250000000,
> +		.offset =3D CLOCK1_OFFSET,
> +		.bit =3D 31,
> +	},
> +};
> +#define GATE_COUNT	ARRAY_SIZE(gate_init)
> +
> +/* Caller must free the returned pointer */
> +static const char *clock_name_alloc(struct device *dev, const char *name)
> +{
> +	return kasprintf(GFP_KERNEL, "%s-%s", dev_name(dev), name);
> +}
> +
> +/* Initialize the PLL (parent is the input oscillator) */
> +static struct clk_hw *pll_register(struct device *dev)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, "pll");
> +	struct clk *parent;
> +	unsigned long rate;
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/*
> +	 * Since we're looking up by devicetree index, we can't be sure the
> +	 * parent clock is registered yet (it might be an orphan).  If we
> +	 * look up the parent clock first we can proceed safely (we'll get
> +	 * -EPROBE_DEFER if it's not ready).
> +	 */
> +	parent =3D of_clk_get(dev_of_node(dev), 0);
> +	if (IS_ERR(parent))
> +		return ERR_CAST(parent);
> +
> +	/* We assume the oscillator runs at 25 MHz, so make sure that's true */
> +	rate =3D clk_get_rate(parent);
> +	clk_put(parent);
> +	if (rate !=3D 25000000)
> +		return ERR_PTR(-EINVAL);
> +
> +	return devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
> +}
> +
> +static struct clk_hw *fixed_clock_register(struct device *dev,
> +					   struct clk_hw *pll_hw,
> +					   const struct fixed_init *finit)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, finit->name);
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	return devm_clk_hw_register_fixed_factor_parent_hw(dev, name, pll_hw,
> +							   0, 1, finit->div);
> +}
> +
> +/* Return the clk_hw pointer for a fixed clock having the given rate */
> +static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
> +					    unsigned long rate)
> +{
> +	for (u32 i =3D 0; i < FIXED_COUNT; i++)
> +		if (clk_hw_get_rate(fixed_hws[i]) =3D=3D rate)
> +			return fixed_hws[i];
> +
> +	return NULL;
> +}
> +
> +static struct clk_hw *gate_clock_register(struct device *dev,
> +					  struct clk_hw **fixed_hws,
> +					  const struct gate_init *ginit,
> +					  void __iomem *regs)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, ginit->name);
> +	unsigned long flags =3D ginit->critical ? CLK_IS_CRITICAL : 0;
> +	void __iomem *reg =3D regs + ginit->offset;
> +	struct clk_hw *parent_hw;
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/* Each gate clock's parent is one of the fixed rate clocks */
> +	parent_hw =3D fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
> +	if (!parent_hw) {
> +		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);
> +
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	return devm_clk_hw_register_gate_parent_hw(dev, name, parent_hw, flags,
> +						   reg, ginit->bit, 0, NULL);
> +}
> +
> +static void reset_adev_id_free(void *data)
> +{
> +	unsigned int id =3D (unsigned int)data;
> +
> +	ida_free(&reset_ids, id);
> +}
> +
> +/* Create the TC9564 reset auxiliary device; called by probe */
> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *=
regs)
> +{
> +	struct tc9564_aux_data *aux_data;
> +	struct auxiliary_device *adev;
> +	int ret;
> +	int id;
> +
> +	aux_data =3D devm_kzalloc_obj(dev, *aux_data);
> +	if (!aux_data)
> +		return -ENOMEM;
> +	aux_data->regs =3D regs;
> +
> +	id =3D ida_alloc(&reset_ids, GFP_KERNEL);
> +	if (id < 0)
> +		return dev_err_probe(dev, id, "failed to get reset id\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> +	if (ret)
> +		return ret;
> +
> +	adev =3D __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
> +					      TC9564_RESET_DEV_NAME,
> +					      aux_data, id);
> +
> +	return adev ? 0 : -ENOMEM;
> +}
> +
> +static int tc9564_clk_probe(struct platform_device *pdev)
> +{
> +	struct clk_hw_onecell_data *clock_data;
> +	struct clk_hw *fixed_hws[FIXED_COUNT];
> +	struct device *dev =3D &pdev->dev;
> +	struct clk_hw *pll_hw;
> +	void __iomem *regs;
> +	struct clk_hw *hw;
> +	int ret;
> +	u32 i;
> +
> +	if (!dev_of_node(dev))
> +		return dev_err_probe(dev, -EINVAL, "no devicetree node\n");
> +
> +	regs =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(regs))
> +		return dev_err_probe(dev, PTR_ERR(regs),
> +				     "failed to map registers\n");
> +
> +	/* Only the gate clocks are available to the "get" interface */
> +	clock_data =3D devm_kzalloc_flex(dev, *clock_data, hws, GATE_COUNT);
> +	if (!clock_data)
> +		return -ENOMEM;
> +	clock_data->num =3D GATE_COUNT;
> +
> +	pll_hw =3D pll_register(dev);
> +	if (IS_ERR(pll_hw))
> +		return dev_err_probe(dev, PTR_ERR(pll_hw),
> +				     "failed to register PLL\n");
> +
> +	for (i =3D 0; i < FIXED_COUNT; i++) {
> +		const struct fixed_init *finit =3D &fixed_init[i];
> +
> +		hw =3D fixed_clock_register(dev, pll_hw, finit);
> +		if (IS_ERR(hw))
> +			return dev_err_probe(dev, PTR_ERR(hw),
> +					     "failed to register fixed %s\n",
> +					     finit->name);
> +		fixed_hws[i] =3D hw;
> +	}
> +
> +	for (i =3D 0; i < GATE_COUNT; i++) {
> +		const struct gate_init *ginit =3D &gate_init[i];
> +
> +		hw =3D gate_clock_register(dev, fixed_hws, ginit, regs);
> +		if (IS_ERR(hw))
> +			return dev_err_probe(dev, PTR_ERR(hw),
> +					     "failed to register gate %s\n",
> +					     ginit->name);
> +		clock_data->hws[i] =3D hw;
> +	}
> +
> +	ret =3D devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
> +					  clock_data);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to add clock provider\n");
> +
> +	return tc9564_reset_auxdev_create(dev, regs);
> +}
> +
> +static const struct of_device_id tc9564_clock_match[] =3D {
> +	{ .compatible =3D "toshiba,tc9564-clock", },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, tc9564_clock_match);
> +
> +static struct platform_driver tc9564_clk_driver =3D {
> +	.probe =3D tc9564_clk_probe,
> +	.driver =3D {
> +		.name =3D KBUILD_MODNAME,
> +		.of_match_table =3D tc9564_clock_match,
> +	},
> +};
> +module_platform_driver(tc9564_clk_driver);
> +
> +MODULE_DESCRIPTION("Toshiba TC9564 Clock Driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
> index c40e89cc57243..391d0ba79c96f 100644
> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -574,6 +574,7 @@ config TC9564_PCI
>  	tristate "Toshiba TC9564 PCI function support"
>  	depends on PCI_DYNAMIC_OF_NODES
>  	depends on PCI_QUIRKS
> +	imply COMMON_CLK_TC9564
>  	default m
>  	help
>  	  This enables support for two PCI functions implemented by the
> --=20
> 2.53.0
>=20

--d62+6o9WhumEuaXi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxlk8AAKCRA6cBh0uS2t
rBLhAQCEUv8YuTv5JNaQdTEIHbu2j2g8YDKa+m1Z57BRCrQnswD+LZbFxfIy3y5M
RYkvLg/CNSCmQbpfkcblxwQbQ5iWJAM=
=7ZKB
-----END PGP SIGNATURE-----

--d62+6o9WhumEuaXi--
