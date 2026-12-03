Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288209;
	b=KTvoStfO6GCeN8f32FeoEJHTizgrCLreMeKr4Xo482GAfOn2X4qGOhZK+HAWwkJ3NZsF
	 6h43GlYCZXghlpH4XehUVVQnVnx3b+QRWQf+eqj+Yk1woQ2Pw+GxcU/yq2cdwLSSBTHdj
	 36IYfKptlk8kOwqJhMgUv43qs4D3y/38FwG2v6vgvkIUcpkZRlPWm+opoXVCtLMLOaybk
	 DNYw655yYgAsZ0SO19N/GmhVvoqkaVTOuPTyjQjgFK6lkwrO/R33fVlP+vFdUUY9mzvaF
	 7JU5GG/j1ZPWAGprFzbHUMJUClRrH1o2ZgwKujv+B9JnPJbfmHpyYzDgAORrN+6lCuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ey/iTMv8pjwqRse6uJn9QAgU12ZwNKjEKZyM2bkIuBs=;
	b=0RRTP7oBjdNEzl5ZbFVlPs6R6l6PiT4qGSMq7xg1dmjfWWzRCynHXrX17LXko18YgEYo
	 RVf17uKYC9ON0907Axn9njDEYXpF1yfUdS3OSNSv2dXnrg0XvtmfuV9KkEOnjilHCyRvj
	 6dUBMyHah1xQ7Iqym1htlK0SIxHuEvqWbKK2K5q9bnREjyvCCc9OHh1rUnWZhRRhX+zY4
	 AtmqCn0k/Otvlw+PcVW905g2v2M+xr0vFins4is2Pqto/lidQWnctWS1I2kepyTwiJfQ9
	 n9gSJYkRmNtpy/KwZIBIyZe3CyjRexRmCbqYEHALSHVFtd7zO2uoAadb8VeW+rLpcXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=egEqH26N;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15413606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15413606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=egEqH26N
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so145616915e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796288206; x=1796893006; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ey/iTMv8pjwqRse6uJn9QAgU12ZwNKjEKZyM2bkIuBs=;
        b=egEqH26NSsb2DW/m8H4quhtn3r4/l7l3m1cGyfJ3bCdk1Lq1HSYRm80rPaJkfRwXm9
         VPkDHR0wtM/rfR3BRBu3W48rdgD8vasPkj7KyFvHSACIIjjD7W169QpgBKdtb+quoNLl
         GFVnpJq2mn073utXeYYl8JSef+DroZBBQMEklQRWHIaGkOfObx6qJkHhqYObcajCv5Kk
         pl5xsxq4+eORh6DLOfbUROIJJXPJaF2uDR781ADcHgBAzkCEzEi8fTbRgaNkEND8rvQu
         a71aW+KX/TWI/4dXR167XcZQrYmkrhY07UW6BZGa57ZiIEiHL7qX7XxQxCWuewzFucoM
         wrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288206; x=1796893006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ey/iTMv8pjwqRse6uJn9QAgU12ZwNKjEKZyM2bkIuBs=;
        b=sm7r4bMaXKXA7HhFEuFTnCtECjzIzgU+CmKOnBk1g66pnI3yUZBN6dP9bDh9bO+c6D
         Ej7oObMp0Y/lm3CpzZYGqXQh5YF6AjOZBDtfJGw6CZv36c8uhFKA4C1rsSpLOOTiWjr0
         rbPeelrGTTl7uQCXXgjzn1RYMc+u+/C6YKzxgwSqpPWALz22d2gDL2j1GRd/urC1LTJV
         hquPMQ/iDCPpvVrZlb6jS5JImddq3eGCmpaQp8E0X21dJe687ma2Tr+Oe9F/S2qlDntl
         lNBXHioDisnED0RN+h0UAi76644TR7AixyJbttq6S9JgUn0KLDiRIYGaGV5YOYye4qaT
         lLiQ==
X-Forwarded-Encrypted: i=1; AL+hErFpZpBnXyDqmDmOAebgMKDp8QR9fmDJjf6J3Udu2pii4Fsi5MEmdpX3VaLh8UoxBVIJ4NvlQJ0m2/qYY2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qQFInpkjyz5Y2Xmo7MESaSeNuzB0J65ajy4pT9+oW8Y3JgyOz
	gqZJPQDKhLasElcKmQhozjke9roMstl5SVqOqRbWiKeFkMu2SGinOYUByihfeRMKskU=
X-Gm-Gg: AZFdTZeMhCH8+alkWs0m+c0Wg/I0e5xOas9OJcv/QVAbQ5BTKIv9QJ9gS+KHr3LI1rD
	ICYmFS7nsfvD5Jpig2gbnVUkNxrSTwzPatvoH1u+uWsR6yu5YQvkI64w8ebnw+jsPLpwtJq55iX
	zMb2spe13MgxL6MBuHQwB9+MmVaDV3yYh83VE++WP9E2co58WMTfFJef2SACa5kEDWEPJhgf5/t
	LFysuepyGIMPmA9VGwmdqFlWT9+EVrIevMsKvN0tmAcTkWQCpLT8iG0izVb9gThw8bc0pelrl1B
	px/FOoS49oWKRtqA3KmSGRhL74UOkDn93SUhD82wje12dC6kr34bkvRtU/LBvq2bQq6nfLovPSZ
	Zrv8HnvpF97/U6MwLOCnPyzEyN3CN/xEpwKT8p/jqTkXzuSZCW41McAvy9j9DLtSneBgP2nLwHy
	N3RDGEcjwmRwPWfMNaAmgI5aTIhqhRbaYhYMIvhY/Mq9yQnTXBb4y3d/7FbyMhTscv2ufBelvso
	7SRfIuhfiAcroE3BGQ6Ulf/pKkpeJAg3SGW/OOQKTHt2d8vbOdtHpAODhKSIZl37XjaPtbGkIkW
	CvD31QMkiQBVWE9r6Etu9THkDRp9kH7AanGvs8Z3s7N78NVInCIHmxLPb/6tAruPn5EP2+DYqmj
	EMh3ZEbzLAxCdyA==
X-Received: by 2002:a05:600c:6749:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bb8880f283mr839601195e9.19.1796288206456;
        Thu, 03 Dec 2026 00:56:46 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm59280595e9.5.2026.12.03.00.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:56:45 -0800 (PST)
Date: Thu, 3 Dec 2026 09:56:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org, 
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com, 
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <axEt2HAgqaBG5SC-@monoceros>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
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
	protocol="application/pgp-signature"; boundary="pvekt5agzvkr43nj"
Content-Disposition: inline
In-Reply-To: <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>


--pvekt5agzvkr43nj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:25:22PM +0000, Akhilesh Patil wrote:
> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.
>=20
> Tested on TI am62x sk board on UART5 with 1200 baud rate.
>=20
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> ---
>  MAINTAINERS                   |   7 +
>  drivers/iio/chemical/Kconfig  |  10 +
>  drivers/iio/chemical/Makefile |   3 +
>  drivers/iio/chemical/acd10.c  | 389 ++++++++++++++++++++++++++++++++++
>  4 files changed, 409 insertions(+)
>  create mode 100644 drivers/iio/chemical/acd10.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e8f06145fb54..a5d70cd11dda 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3743,6 +3743,13 @@ S:	Supported
>  W:	http://www.akm.com/
>  F:	drivers/iio/magnetometer/ak8974.c
> =20
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +F:	drivers/iio/chemical/acd10.c
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER
>  M:	Anshul Dalal <anshulusr@gmail.com>
>  L:	linux-iio@vger.kernel.org
> diff --git a/drivers/iio/chemical/Kconfig b/drivers/iio/chemical/Kconfig
> index b22afa1f6d59..2bbf49135997 100644
> --- a/drivers/iio/chemical/Kconfig
> +++ b/drivers/iio/chemical/Kconfig
> @@ -5,6 +5,16 @@
> =20
>  menu "Chemical Sensors"
> =20
> +config ACD10
> +	tristate "Aosong ACD10 CO2 gas sensor"
> +	depends on SERIAL_DEV_BUS
> +	help
> +	  Say Y here to build Aosong ASAIR ACD10 CO2 (carbon dioxide)
> +	  sensor driver.
> +
> +	  To compile this ACD10 driver as a loadable kernel module,
> +	  choose M here: the module will be called acd10
> +
>  config AOSONG_AGS02MA
>  	tristate "Aosong AGS02MA TVOC sensor driver"
>  	depends on I2C
> diff --git a/drivers/iio/chemical/Makefile b/drivers/iio/chemical/Makefile
> index 2287a00a6b75..2187f596728c 100644
> --- a/drivers/iio/chemical/Makefile
> +++ b/drivers/iio/chemical/Makefile
> @@ -3,7 +3,10 @@
>  # Makefile for IIO chemical sensors
>  #
> =20
> +CONTEXT_ANALYSIS_acd10.o :=3D y
> +
>  # When adding new entries keep the list in alphabetical order
> +obj-$(CONFIG_ACD10)	+=3D acd10.o
>  obj-$(CONFIG_AOSONG_AGS02MA)	+=3D ags02ma.o
>  obj-$(CONFIG_ATLAS_PH_SENSOR)	+=3D atlas-sensor.o
>  obj-$(CONFIG_ATLAS_EZO_SENSOR)	+=3D atlas-ezo-sensor.o
> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 000000000000..a77dde636ea7
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c
> @@ -0,0 +1,389 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * ACD10 CO2 gas sensor driver
> + *
> + * Copyright (c) 2026 Akhilesh Patil <akhilesh.patil@linux.dev>
> + *
> + * Datasheet:
> + * https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> + *
> + * TODO additional features:
> + *	1) single-point calibration feature.
> + *	2) Sensor preheat wait feature.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/completion.h>
> +#include <linux/dev_printk.h>
> +#include <linux/errno.h>
> +#include <linux/iio/iio.h>
> +#include <linux/iio/sysfs.h>
> +#include <linux/iio/types.h>
> +#include <linux/jiffies.h>
> +#include <linux/mod_devicetable.h>

In his review of v1
(https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/)
Jonathan wrote about <linux/mod_devicetable.h>:

	Not needed any more unless something is wrong in the serdev
	header. These are now assumed to always come from the bus header.

With "These" refering to *_device_id=20
I confirm that <linux/serdev.h> indeed provides of_device_id (which is
the only one used in your driver). As I'm working on removing that
header, please drop it.

> +static const struct of_device_id acd10_of_match_table[] =3D {
> +	{ .compatible =3D "aosong,acd10", },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, acd10_of_match_table);

Please also drop the , just before the closing }.

Best regards
Uwe

--pvekt5agzvkr43nj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLskACgkQj4D7WH0S
/k65nAgArgO5JF/L/facEGp2ca3ovI/q2lyzvE5TrcbHH2snWz/wveijmy+sN/oN
0WahR3+Vog1zVESOlkgm8EoqQcPc69exXrQ561V6YwJFo8WJ4moZVSHbyi6fhoS9
oOtRtadMgCUajhaftKwRJsGh4E1xAVNGECP2QBSQRj4A0FijsDFRLHOCKew9fSDe
4CctUiqMoAVhaQLvuSOLNT50n07F2rB5FSP/oqQ5Urtx3do8ok7eVsMjhXhi+xEr
VubcYAyWSpQp9Q/46CaTNEMTyly7E8k5VIjacPz6YguFJrn8j5nkSXL8bqqBZHuO
WeelYCsWVAwdpFpnwSxwDAiioXiFqw==
=a+gZ
-----END PGP SIGNATURE-----

--pvekt5agzvkr43nj--
