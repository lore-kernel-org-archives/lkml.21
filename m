Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464057;
	b=yV2uWhUJDV2LmTYhhxgVJjtAX92NkRIGqUyVS6yTxm+OhX+PrOQVk5ewPWsWMtPPrqUo
	 ba71CkmSOLNpL3KryHFJUt4gCSoTDMGJxwy0R1G/sniUBvyEXvAI0VF+lUK0Yjy5jDDg3
	 j9sG616zUqjsKefMTpoDSs5cZX+FGcs1wvf+NRa11tOZeC1sO5rFVjEaJPpfPIDvHh1fF
	 iazPOwDGWgYGpYs/OQ4X42JGvqwuL3xsHByUvY/XNRLewAx4lEThUy8UVes9NkxqD6GXr
	 pE159H2X0XnFSeXl+DxiHLvPVqWdXpylu66fZiT/5XcyvK9OTkkfXoMy8Xmv92Glxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
	b=pE/0PlJiyVFeFPpgHIjElcfQb5npYdGxpWKxqtA7gr/vsUxpxbe60GYqhDCjSf7Sd6Mo
	 voyZRLNdA5Zpa63BA7v4mtBpP5Bkn6IlSm/K7WmSK5ScfwhksP6LwFcVdREGOXB3aL7S1
	 eWRygmRFwjgEQmnXU3icNAVr/wml62OaFBFbEQPTrDlVl+LtbsDq2tgSsM4q0llkIUEzk
	 MPI2ROfYnYzKk+LIqbbOT3x+RtSn1htDlHhapB4NmZi9Jiw7fw3sHdD13JkEQdFhukrLt
	 88SfMiodCVwwVVym4iHNy/VuAV7sUbQiE/+fm/6HJZ8e1wEFLvI0YqhcaIdxECMpY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QhVBJLxR;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E9C606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E9C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QhVBJLxR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso13677775e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796464056; x=1797068856; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=QhVBJLxRutf6Sc53QIq5ykh2HLhL1LlddVJrJu2+K5kg9EFwl9lPLZaDw4ASu31bNC
         +44m12M2oBCfdUN3sYpW7Xmg9dDkvgu2dQkLeMLqO5LP3eKJYuo/ENdUjfneAlB7HBk0
         udX4hitMGyQi2CUC6miul8PSXd8iAI9wq5RGTOqKg/DpB+LInETSqgEhw4A4TnqG8uV1
         3y+1n9C1cKxlhK2vw5idIdlkRuvvI7XdAz69eB+oPpHAFZR0DpnxhoCY/VTotPdth0sK
         na3Sqqe1UzYymNrUg2CnrtIy4AGOo3h1+E1OBkuh8BY7l1SJJECJfHj4QewyF0c9sVzz
         sM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464056; x=1797068856;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=nc8FcNzuf5Ye+LurBgPf6Z0XaEpXTdrtcGjeJMC7Vc4L5Ypcs3rYWUXHkbSHXuhfOG
         KyLP2TC55TerDEVNQmwDdoyiNIsAxzUhMeK/Tez4+ApiluFueyYbwZEdJu0y/hIV1ZmE
         4+prgfD9UqZAUr56HRUAqgyiZQGi1R+ieU+QOMskxDttWjOd3pVpQei+DTrcn4o9pN++
         nKoh6J2xKFEEI1/nu3v0Drlie5ylY2p+CDpV+uHrMMDfTEVS9SDFNOk04ZOjbr6a8SOS
         nca8Dy5aKaayyp0sBwMk6XHWUimLEeN3SZZx/hwWRCPVBmIBAjvKDQPLL+DLzlrqGJx5
         OEfQ==
X-Forwarded-Encrypted: i=1; AL+hErEbmw1Ego4gcHy5OOwraDuySJ9jEEslQ8lDeFnVoXSnDKOFOD3PdY9Odn8+B0yWv4GqJ0OZDJ3+l4/IhAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vwazgKGHxYF238g7fJtggMXrRkjIm4D9oF0U7CbKWRu5xITWO
	Pu1clWyzQpLjbefVTjlWLmHyf0FAqTDZizEmwmQCu435shAQW34j2XCIQQ159AhMwMY=
X-Gm-Gg: AZFdTZeo8bRJBak+mYTs2AsOcYm/NC+NGrmB8c7RfqyHVn7sdZKl7TU/L2q30/HOz+2
	1sR+Q8FLpF1hE9bLD4IV6xRlJhulO37rQ7QUlc7AOib3EFL5rx/r5Ga6Ag9NwUyYWR3LcobuobQ
	msV/vYklqWGc2VeqhfxjqV+U7Oh0pojE5vWAndETAKdrmCUW8LpLr5EByCLyZ8MI6++sQsbgmmM
	dEs2FmsbkO1/Dl3vBzKFijji4t96p6s0BE3l8UmJMIHz359l7tnG/k9wS2I0qgvG6Dpq8agM+fX
	A3Q1a2kx5vra4T31FVRK3r+TjsdDFP83HKsF3psq33ZOW3aDjZNEDcQdufvDJ9lsSqI26A1aQS9
	gyJOk8dxg+JE28nCcZ95I6sifv2PWqQQM4qha+6+8HbXTT8Pya6lYYjyzHSEvlV5N4PP+hsh48A
	Ms/uXUfKMEyR7fjbi5UaWYFugvzmyJEAf4ZjubzKAyNcmtvR4Xfmy1V3/Sg8FBwSD8AlojubW4u
	LxjoQBi4MNxKEmKNp/DupXQQvRbeabR5GZEEezWVl8KWqmDRy8WuecWHZuCcq2SCGikXRfeGSDn
	ux3PFQfhaD9IO6u9tEeC+AaU5VhQifKLvg==
X-Received: by 2002:a05:600c:1d05:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bbeb8d2315mr92040435e9.20.1796464055648;
        Sat, 05 Dec 2026 01:47:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00daf7fsm234548425e9.13.2026.12.05.01.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:34 -0800 (PST)
Date: Sat, 5 Dec 2026 10:47:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Hendrik Brueckner <brueckner@linux.ibm.com>, 
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Message-ID: <axPcb4_Z6UJIBf2d@monoceros>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-4-svens@linux.ibm.com>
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
	protocol="application/pgp-signature"; boundary="rr645amwjien2dq5"
Content-Disposition: inline
In-Reply-To: <20261204144529.960326-4-svens@linux.ibm.com>


--rr645amwjien2dq5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 03:45:29PM +0100, Sven Schnelle wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides acpi_device_id and
of_device_id, so please don't include <linux/mod_devicetable.h>. I want
to remove the latter and so appreciate every driver that doesn't
introduce a use. (And for your motivation: <linux/mod_devicetable.h>
pulls in several definitions that your driver doesn't need and thus
introduces useless build dependencies.)

> [...]
> +static const struct of_device_id platform_accel_of_match[] = {
> +	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
> +	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
> +	{},
> +};
> +MODULE_DEVICE_TABLE(of, platform_accel_of_match);
> +
> +#if IS_ENABLED(CONFIG_ACPI)

Is this still how things are done? I thought these tables are supposed
to be used unconditionally nowadays.

> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{},

Please use named initializers and drop the trailing comma after the list
terminator. Also note that { } is more common than {}. (Also applies to
the of_device_id array above.)

> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +#endif
> +
> +static struct platform_driver platform_accel_driver = {
> +	.probe = platform_accel_probe,
> +	.remove = platform_accel_remove,
> +	.driver = {
> +		.name = "platform-accel",
> +		.of_match_table = platform_accel_of_match,
> +#if IS_ENABLED(CONFIG_ACPI)
> +		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
> +#endif
> +	},
> +};
> +

That empty line is unusual.

> +module_platform_driver(platform_accel_driver);
> +
> +MODULE_AUTHOR("IBM Corporation");
> +MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
> +MODULE_LICENSE("GPL");

Best regards
Uwe

--rr645amwjien2dq5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3bIACgkQj4D7WH0S
/k77DQgAidO6W9UkrESMHAXz9GEbm/3CciN+xIkmLzO7eMJE2Cwf2ORuJ5W/BDpe
v8gL+5kmIvoKovgZot4NPZr6kI7QKxjxKejo/bbvNuhkWgEsVccO1OCASqbODmTj
c+sEwRIwT0XV3wP83vB6OYqDqXRZjtPj1AlrLwpGXy/mbmbSQ5Fde6FT6D4gt0Ay
GK9p5AOxnTia4mcaNvJXS/lIp0blyAsTvh59DmzX6/vAlFLonsj5f14k1yIvatgL
cO9A4p2GNhGvQXhsqy3YiFB3hZOkJp0uXQh31z+EIiWLG+jfIbX2ub1V4/mvBtYI
Nxh+yoNAPjJ+S8y9rmaxt/Eg6fACGw==
=7z5B
-----END PGP SIGNATURE-----

--rr645amwjien2dq5--
