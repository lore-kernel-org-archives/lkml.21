Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164732;
	b=iOJme0PIf0rjGqWxky0qZaazj/ZQbEXctEhhYydvayoxJUFlW0LsX9qX9SB0A3O1CGP5
	 ebKw1Xpcd7pfkhVR4URFn2meeUVZEMZo0o0du/qUlXeVOCkVtcBxoUCUm1Zlywg7UcH/t
	 9Pfa0aHqGLfILw6ajTN/7s4zE2ToyL4S6YBgZkkO2iwlT/XP27be3y6A/5+z6zG7f6EiC
	 +TokwHtF6P28elE6tB0a7WQudP3WYFKUIiYV8EHwRkdVgLrPKm4iRQkAcX65+qbOQC+n1
	 CpCdbRxB+CJjlKhfP1QdGp6bO9kSDZ3VHdZ6A+omcsdblq49DiQU1qDveANzM3c5LQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
	b=h/PXCupuN1Q0KkMqAY7LiEdMDLIL4MKUDnGJzQF8s1V/KEY4bFibQZS9j6rEs4wXv9de
	 5z3TKtZJU15PPUlMxgk9q2jJCLtoK16Ddk2QKCwRg+Amy0MToLIRfP3S9GX2ZFqcgwClU
	 kbo8Dk1AkVYZf/oU2KKCKnECHJT9BgI0XrB78JMK5Vj86wv7K6P1pH5QbTD8JBPfIHoaT
	 njDu+Vhw8YaZO0pNEYTnoScZRPxCUJ8Fl9bMnw/KcCqjISaSUtSPU3byF3fM39R0B/ZLa
	 VGBHRIhq/r6h/brQAYQUOdgXOdInZcTXfJb/PxPQjWUCFrBCvIBl05llmvrrzi2xdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i5bJ0ba9;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF48606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF48606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i5bJ0ba9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so1876616f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797164729; x=1797769529; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=i5bJ0ba9mo05OX3Bc2A3Sa2D+WimefdCZi/OvG7d6cG48p90oHraJyNK8i5wUjVKqI
         w08/85qy/vgud2iiVqO57zVdruzMQH3HhEbM/U4opzU99rB2cVR3TSIX2qGDnfrrCe9Y
         BmPPZHdavobi2y6m7OVc76enWUaMvaoXFqVQ7X9avtJ4iqr12CKj8ovz/Mp/xAI8VvXJ
         1Isqz/pFHjaTA7ngN7/QFlLpvR+1La56UFi+1PK7oEf68954xtYLc0ZCbOcPheJ+UTeD
         J4zQN4jJcq8vPQpBTZh3of7M48kGmmYx2BA7A0PNTs7qF5veSBzZ5TJNoy3WUT2kOAHz
         Bbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164729; x=1797769529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=wRfazOAdr2BTH4TkyB6fndBkA4KJfmdo8xv9EPLHWA+gLcynER7jGMyFWCEPnt0KNa
         6ataVBKV/zMU5OaIKQn9UZscUd44Ta/l8CxNqdKd4tSR2nuMDGFtZqGu8pa2XutnnbiM
         v6KJe11aXJPBE/pdEcxX5JkQv8CJ0jP7krIScKpAvLCWztyesPbrdCzqvbmPqKM8yM//
         9l1vH3RFGEWfs5ta6UbVym3EHXJWwKjA1i1xEKZnexwuhVD7h55viqk6PSr4Gd41b0MS
         ber+o/hnqMFiTvEIT1008tohSxGOM2k6cRXMpVPd5KEHlB77QdvDA+bim1AuZoBQMj2g
         Vv5Q==
X-Forwarded-Encrypted: i=1; AL+hErG1lSQt67JFN+raxDntiC60RLytoPuDDQwDHfQ2+UgeTnKC5kGu9LIckZw4buNsm4ehvzp7VzfUL1HSjwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGHZ0LAeRK/7evc5SuqJN5ciZS49BKmdLG7eP0pHjigcI1ZbZi
	NQG6EEdTK89etRhq+CUz86APzrq1QfyCmMJjwbXi54j56cDjEOTzdW9AbgJeQYLCR2E=
X-Gm-Gg: AZFdTZemvdmlWYQ/rL4scs5tmjAT9LWWtnWOCiPpaOppnu4kYS4vj5Zytjmkr4K8XV2
	g0bWciyrKdbfaL9PJ21k6uBNjrmNXkmH7f6dZHOeYymNo4F0HerSrmluLOGG3IcFoOOCXM1dXZh
	Gx3bIIIsAw3SDH70m0ewf013P7tuKe9FBm3ezPzc/GqF5JkYwVL6aZKu+tOea0B9TTgCPTzV7ol
	0rpHK9SwbQmy1wOEPtzCp1/N9+PmBWGZCMdakZjAemfX83iL8F18QxJGr6h7dEPDmqAxO7WwDN7
	hA9Wpi7a4x8d0PLMKpZb2b1+Q2T8JQ+ynsgjTXLVIfydctFn4jbsfcDNLZwtdyFMj5EqxEO6dtu
	hZByVocAstt2gHfxxLAGyYj0Wx5xq/OtGaLs4R3rxaGNkBmT/A+xghESR4C55OT6mKCmBvJIY3e
	Elh3cSXTnQRd7jusGqj6BZwV/58X+x2f+IDSlqNf6Ry7zYqSkbE4FytaB+p9tCyREzTGOZBsQG6
	9t83vShQ3N/gWxOlmIQELaCCe4xzPv16D0XltnqScVjt3XAKIOz9JfMLqeauvITp1ahjcIOQZt7
	ffL1alRwboHL3Ao+jYYQnhg4Dsc0Buir3xvPWX0XODS9aG+nVcITnOnS
X-Received: by 2002:a05:6000:1a8b:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4e559c4f540mr5341044f8f.12.1797164728230;
        Sun, 13 Dec 2026 04:25:28 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm3679425f8f.8.2026.12.13.04.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:25:27 -0800 (PST)
Date: Sun, 13 Dec 2026 13:25:25 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
	Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Message-ID: <ax6ONbmI5eRNSnGH@monoceros>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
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
	protocol="application/pgp-signature"; boundary="lbg3m7lby6zrtovo"
Content-Disposition: inline
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>


--lbg3m7lby6zrtovo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 10:04:05AM +0000, Lucas Tanure wrote:
> The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
> data, and there is no driver for it. The PHY registers sit in the
> analog control block, next to the HDMI PLL registers.
>=20
> Add a PHY driver that switches the transmitter on and off. The register
> values are the ones the Amlogic vendor U-Boot uses for TMDS output up
> to 165 MHz.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/phy/amlogic/Kconfig                |  14 +++
>  drivers/phy/amlogic/Makefile               |   1 +
>  drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
>  3 files changed, 147 insertions(+)
>  create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
>=20
> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e..a5bb4485d69c 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
>  	  Meson8b and Meson8m2 SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_T7_HDMI_TX
> +	tristate "Amlogic T7 HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Enable this to support the HDMI TX PHY found in the Amlogic T7
> +	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
> +	  T7 display driver needs it to send a picture.
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called phy-meson-t7-hdmi-tx.
> +	  If unsure, say N.
> +
>  config PHY_MESON8B_USB2
>  	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
>  	default ARCH_MESON
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03..cade5cb44005 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+=3D phy-meson-t7-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 000000000000..687823adb97e
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. I'm working on removing
it and <linux/platform_device.h> already gives you of_device_id without
introducing the unneeded build dependencies that
<linux/mod_devicetable.h> gives you.

Best regards
Uwe

--lbg3m7lby6zrtovo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsejrEACgkQj4D7WH0S
/k7RGwf9HBM8jPCMEFpsgdejkdCEcaXMk/oo42rcKWg8XFLK/QYUen/QR5Zz8LYe
ha74Cu7d2ThLR2ttN36ZCnUHjE3DfIXK3aIOcWNKA3rtkIAvGdvMkhUwTGg5ugv3
tV8+CWEOZawELoKP3cZqN/AkeRXs4L3ESs19IpwqcFiMwfxaGwK+a5VaW99bMbDO
WA2uG03VoQhPWVXhHWUr35APretZA/fMkriTkjxUpzjxhzR0WSCYwzcIAmAzrBOD
eE4z3F8k49KkGbj3J5ilBRDP+LYNfCrz9J/CbRSDEwB4Z+8opaHmUhbcmLyLkQTn
WRMqzGpdst0rWd5R9zyp16Dp1JT85w==
=NW6g
-----END PGP SIGNATURE-----

--lbg3m7lby6zrtovo--
