Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287861;
	b=WAFYHvTJUA7nUWB7F5eAaD8FzbnAt/sHYWdQ8UcP9tpWJ3r4142XFR/hC4DQzFO40kb4
	 ZwUD0aFJsz9AFS99VBFWfddWBtZ9LLfYqdSjTlPy8B1USBuS8O2XDJihhEKvsK2byz1/k
	 eTQ1GvUv9VM+iHcQdAJ5OjGbOw/5dpUbdH07f5mSh1FrbUVasyykUfAOAKOOuH6/71x9m
	 ra92HXAMIcTvF1u/qKeH+rHuFCPubtaa347X1wqARy6LS4+xnfDy1+rOMd3Rfp9TrInMS
	 GkoE4znZIoYk8oTfmqjDPS2Re2d8pi/N5bw4DMl7hu7FiCB7Eovid74ZTifaJULXUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
	b=1mstrp4LNTOQVOlQ8jeed0P/rxAcidwNTRST6WO4Isu1hArtcw5bxoH30jfMd4zKypDU
	 adLZnT7bS3QpsL6qbt9U/MV9eNtra1sAgRdEknI/EgAS1e1q1sfnYenIyCll4/ZfZHY92
	 Iz2XaBadG8K16S7g0tlpK5RzulZngfsXp51xhGiXKALqyY7mxpYI3XASY3uKB4uOrWwFB
	 SFyH5j8nsTZuuFEEH1u28aLkvviCWYwqLufW5Q77E+EwiqoO0Q25wYFT0WvteoG8be79U
	 q9EZwTtsa3/auFpCxnRiOlP+RQzyqi0GbJjAl5nDixpcioZnw3lPOrZy7ErurN6dfbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KOCXpO85;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7DA606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KOCXpO85
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so143437035e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287859; x=1796892659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=KOCXpO85tH8YpfAFBJG0xaVBbgOdZAG7hyEysCYjS5i0JLxtZmb/SAKGpWS8RDjDmD
         BO1YfWUfEvy5qxEzcvjvqJHbTnn8GSwYVUicT0+DW/iDEQOWqzk0CtAo5AKQG7gkus+k
         XEDeZ3YT9P5yILUawMiqfLR3gTGNqZFaqoKp5Ze0Vm+PX96mJQdf37YVlG5QRqIMictw
         QUaQ1H673elDZHnz7bSjLW5HkvS5KecK98R2uumaNlnv7VV8gBZUnFXybeNDwixMxyQL
         Z0EuNzTYqBL1nQITEhpMC5PKhwQHZv6c7FoKf5XAPqxujv6sa7Ps+7/9GpQAUg4+doI+
         eLtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287859; x=1796892659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=XDOmjfJRm9q0AgQf9w00bDtQaYr4j3bXriIDt1ttecxzi+xtuyXA+yiBV0Zybkmyi4
         5g5qu5SLL6iwvurgW0SkBUM0M/zhbzxw9uIMfwmNkeMeBZ6xFprwLrVyv/P6GcJbTgNP
         sAykG7c1Zh1cQ3zlqJi5t2fwXFjljH3+tvpqebY7FYTujAYcnN6+rafHQFUudb/Le+8d
         drm/BmU2nJUS+aTdMN/JmAU5Yl2IdptI1+Fm+zoqJbaQeOH7a0c+4NDD9hIapnMO168w
         bbnPFUiLBP7a6b2ewT/YdDj6QL70kzZ62Tjz8aPpfhqsCF50l192uzhf9qi1ZR0Afq80
         GlMQ==
X-Forwarded-Encrypted: i=1; AL+hErEp+0jZJeoOrElE770AxO1P8NHjKNbAXIP9SnNj2iAX/eR72n/yNA34ar3iQtBe/PSnVOhAxQZyKQ2GQcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/61ld1luI9IBbAutQonREbmeHDCjy/37aI8bZ6IrjZh8TZ1x9S
	j50Bpwt/8+LdqAXlAMKe26hSCE642GxZwAJhyhhig60tGrVqth/YHxH9BkapdwBeVrU=
X-Gm-Gg: AZFdTZc7zXyREytEQ1A3rAXZuBZw7Bbx7JK4zjtK8FrrzNDDHxED0cWH9jj7hQOA9Ks
	kSF1oasGvuGaueCnjFOhdxqkYkh2YeOpo1Ooc42LmWAg+l6LyXD4KuToPgQ+EVMJ7Z/KZNaEjeU
	wawsSUDkMh1Uv2mPU4RnnQbQRgCjPN0pvTkPFOHdsJ7qcPe6Zt481t/ub9jxUEWjLPdFMaNqGSb
	6tyenmF0qzySbsQvZYJy34lneFJp+3gJgWtuTTIYH1EaytwSX4mSm9L8f5MPGPA8YzKFY/pw3Xv
	xO4N0D0z6q6HKZCsX8t0QSutsbdGDTYhuqY64XGGtgd6Rnyw/dG1v9Gy+72lL+BwipzvisCKN0m
	2ySkhTsVBuFSpjw6249ZiwfQCVRRzH7bVJZLObuU5C2suWZ2do+3tUAmBOtYCYwy62zN1mU3Hxt
	8YVHWTuMd+LueF30EPFeyDJnfMuut/oUj81paDQiVBEiGi3dQd9WvVw9UxqkoT7UcnPFWZWw+1N
	EUyFol7wTPlXRiYP9ZtkW0cMiS+lVrQxGxCEqpWMaBCbaPtiqE4WnWqoV1vVRvhU4PLmZPf/ikY
	AiuHoNoeDtio55pPrr3Qd96UK+Qm1XKF7x/AIl/4b1WzfSHegME/ACXPc4Fs34YVDbkDCL5rWJL
	h1ZJzMYq65ka+VOuI/D8/EpSxn64INNyipvY=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr1014372845e9.5.1796287858654;
        Thu, 03 Dec 2026 00:50:58 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm58876095e9.5.2026.12.03.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:50:57 -0800 (PST)
Date: Thu, 3 Dec 2026 09:50:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
Message-ID: <axErzFs_riTWoR9a@monoceros>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com>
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
	protocol="application/pgp-signature"; boundary="h4uphukzctstqz4h"
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-7-suseendranb@google.com>


--h4uphukzctstqz4h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:19:41AM +0000, Suseendran Bhaskaran wrote:
> diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
> index 602f9a0839a9..834208398f4f 100644
> --- a/drivers/dax/Kconfig
> +++ b/drivers/dax/Kconfig
> @@ -29,7 +29,7 @@ config DEV_DAX_PMEM
> =20
>  config DEV_DAX_HMEM
>  	tristate "HMEM DAX: direct access to 'specific purpose' memory"
> -	depends on EFI_SOFT_RESERVE
> +	depends on EFI_SOFT_RESERVE || EXTMEM
>  	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
>  	default DEV_DAX
>  	depends on CXL_ACPI || !CXL_ACPI
> diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
> index af21f66bf872..e82ffbadfe20 100644
> --- a/drivers/dax/hmem/hmem.c
> +++ b/drivers/dax/hmem/hmem.c
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <linux/platform_device.h>
> +#include <linux/mod_devicetable.h>

Please don't add that header. I work on removing it and
<linux/platform_device.h> already gives you struct platform_device_id.

>  #include <linux/memregion.h>
>  #include <linux/module.h>
> +#include <linux/string.h>
>  #include <linux/dax.h>
>  #include "../../cxl/cxl.h"
>  #include "../bus.h"
> @@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 06=
44);
> =20
>  static int dax_hmem_probe(struct platform_device *pdev)
>  {
> -	unsigned long flags =3D IORESOURCE_DAX_KMEM;
>  	struct device *dev =3D &pdev->dev;
> +	struct memregion_info *mri =3D dev->platform_data;

IMHO this should be const, I think that needs another const for
alloc_dax_region() so that should probably go to a separate patch.

> +	bool is_hmem =3D strcmp(pdev->name, "hmem") =3D=3D 0;
>  	struct dax_region *dax_region;
> -	struct memregion_info *mri;
>  	struct dev_dax_data data;
> =20
> +	if ((!is_hmem && strcmp(pdev->name, "extmem") !=3D 0) || !mri)
> +		return -EINVAL;
> +
>  	/*
>  	 * @region_idle =3D=3D true indicates that an administrative agent
>  	 * wants to manipulate the range partitioning before the devices
>  	 * are created, so do not send them to the dax_kmem driver by
>  	 * default.
>  	 */
> -	if (region_idle)
> -		flags =3D 0;
> -
> -	mri =3D dev->platform_data;
>  	dax_region =3D alloc_dax_region(dev, pdev->id, &mri->range,
> -				      mri->target_node, PMD_SIZE, flags);
> +				      mri->target_node, mri->align ?: PMD_SIZE,
> +				      is_hmem && !region_idle ?
> +				      IORESOURCE_DAX_KMEM : 0);
>  	if (!dax_region)
>  		return -ENOMEM;
> =20
> @@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
>  	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
>  }
> =20
> +static const struct platform_device_id dax_hmem_ids[] =3D {
> +	{ "hmem" },
> +	{ "extmem" },

Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
> +

Best regards
Uwe

--h4uphukzctstqz4h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLW0ACgkQj4D7WH0S
/k66MwgAmH9uEwNJU6DB/+qFYCKOXR8/MjdClsWmq2yAkw9xyWML9a+dxyxkyuUu
32jzceMDw9qOKu7gfosMx/8MyJEjak2Tiqa99G5DllAJwJuRQ/IUkKC4FiGj/doa
A/fIHcYI26Ycl/1WLYRltbEb70hliibFD/iwaD9DXmsbnO9ZjAC7uQOL2tRR2e0x
+daX9+740Bq+VRn8ArBo4NfZ8qcClBUO/BqGKRChCD/mchAi9JVEoM+xTkDMpNGJ
7elxGRtaMi58K3cgQ+PhHMv86p3KNiQrDV0ieTrHE5fYPgRCKJ3R3EYyksgCRgqW
xg5Yl7jyK3vqj59vqtNg6l6afZCZ1g==
=ZpX0
-----END PGP SIGNATURE-----

--h4uphukzctstqz4h--
