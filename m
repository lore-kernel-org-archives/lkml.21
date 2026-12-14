Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234616;
	b=NPlDSiRwYHgruz8K5aD5ZfRSbIk4bQknCJpeYVdyKk38SiGrB1BCrZiVDkdlypLMkrL5
	 o3g43dMLrKzvYOYcvQCzEX3bOmvnZHpuX7H7T8Vb3noxv+s36dCslGZGZZHphNcW8DNIo
	 7ZM5vZOOuUXhzmHHndvfOt24cgZWsam7hVBd8eOd4kM6apc+B00k782iZ+ZiuRB2UQZw6
	 2w7ln4KR6GfaDPyfvbjrkASkhQ2sAjCL7IB1A1sMaJw4/7jLtdL8To7kqETz/etlsZaPG
	 UScxHqGj15cA1T6AQ/lu8oHywkWD/r8ILCmEVWOSaZa0oHYKXLvnkwXRrOugF1+/cBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
	b=s/udux4lskgxmiL/2GfgxUWk1BT5p2nQDUaKLs4BuFH74NxoMVge5hhP3TLsmHMmCYRj
	 +af3AQpqR0pLWRuc6/vNOaDcpzZuyOZQMJx+TkUoBN3lox9MAeRBKzSikx/Rgq16O3E1w
	 RNHWchaKxnyYXad3PUFNFlFro7ZedaSF07pd/PjpT1uC64arwuKC1/glA+IADrUUMe/HH
	 qECFAEH9F5K0D/FkabisQW5sDgilErAHCr4wrFaMaZTwzZQplFQIUG26GlV3vBNCa2Tjw
	 N0OJOYbMECfyWBovoZ/8aGUHbZCQNB0qdqPTsRybQaYtvTyrF9bPatvLhvSkMnFubEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D401606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D401606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so5894415e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234615; x=1797839415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=mh3DTH75H2aot69Byb9lKgwRDc/KD1jWlxSu7qKaNZzt9C9Nasa6+qpB1lqOBaLyRz
         iwrkpBerBDrbUpm115QZ93MLsgqezonlNSAdwCwX+8uJKOzlR6jtAW77wsi9gyvhjd6Q
         IWV/aIKg+as/09mINSE6cnRevFCZVCHb73Qc+blUKd77jGqWff2YeE06p1D21Lg63jSK
         cug1XRr5YJgojfhi5g4lyoLx985Ilv7hs31o2hWQST27XaurS5cMobE7mSdE1DaM9jDz
         8tXcT6E6znY+f6JYA9PRxmZa7oujKOR20hsGJWrEaa6U4w4ehtlz2U2bKMwXkglLe8QS
         2xsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=f5B33QHSEj27FGEzejKsXaPVdVi7u0s9jXKOCdJlfZD8gi36wSjR58zerRbBgbnnBw
         07ABGkP+VQaYpLMF6kmlLocAZlloW6L4Qqm8sS4TZh4XnEwC2C1lt/qj3svsK2pSI2ce
         jb1p96PHVD64K0um/7DlKvInvDmabFCciVtkCLEqGWec+88PPpWr0ulZ0chZAWg9qIdM
         +6lkYEM6I++WyzPHlH1GBgQnGDkk/YxPj4JuXdcO38lCnFqKtGMIcfjoMWhcCO+nyp8P
         IftqHaGectlzRFQ5bkSFk7mSU6flToqce+GkplnkS7cS2n7thMEOeexzBEJl7J6BaKDq
         BH0g==
X-Forwarded-Encrypted: i=1; AL+hErGpnbslyl5B2h4ls20hodY4Qx5Elmtp5ZF+d9LE8k1Hc749jOcrbEqJMzYshVcwoV/s5VwaziF0/+PFl+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mS1c7sZ2HR8ZYKVSKnhPc8uooZYhw3rzohpRC2IDCsoiyaz1f
	sTTz6VDHidwd7j0o4A+2ie1CeGdceOaQqg7h8+rsQ4uFMXqAMRu2TAdrjeZY9oin6sM=
X-Gm-Gg: AZFdTZeNEyGmiAWO1/3pgsWeGUjvzJJYzCjQOpjgkwCrOFlRrLax5YUsrzwgZ4OUj8E
	Iw6+E5jHdmMK7qdPpnA9+j8/UWDJ/ZM2wiPbvaJoceCG/Ten0JMyGvXL2t3MamYt+t5KXggWCf/
	STOKxBIsiB9Zw+97cPBatLxcOUxhD4H4bXzeArgE67Z+7Cf2GaFCksgfASCgw0/Y9ZDfAhzzRmU
	UjNVtVXEA8RtyBg/NOXPI9j+HD9DRmWStXECHPaIQxF1J78Im+5cR/jt5IbrekWsBM5MplhjErX
	ami9BGeFUVqyMlbGsSzneUlY6ebIB7b7h5/t4PRJelfRFh4afBenW0SIvaEOaOyae1uiMGD37f9
	0ltXN+2HzssMddg9Baqb6b42LeEU9HhmJkalLXQP5fzm1S4RVDDqDvrYIqkGZwddbXvEnxCGlYI
	KvtrlfSy//Io+2KeVk0nMhGk3z9+AD002iq33WpKmDH27w6V1LIvxOYi/muBcG06/3i/WETZpHH
	z2aDI3IO0ngRfEY7OraYnOdXmo5CXJmrPWvbUFY8Y+yCezHUH4+OpfKMpWZauEzC+MR9Sg5Kuw2
	LbUEw3wxdcuFALglyBM7NUyphWs2LMHpCuhnCgyQGC8os9Qxg5sadYoOqWzZYuYhNLDyudzFHbT
	iEycydBv+PlbxCF4rQ+K+Zf3YRnplT5Qf+l0fOA==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bc39f8ebdbmr44643465e9.30.1797234614863;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm247573985e9.14.2026.12.13.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian Zhou <Jjian.Zhou@mediatek.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
Message-ID: <ax-feuhKmIGi6P5O@monoceros>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="xfzwolfmk46w6trt"
Content-Disposition: inline
In-Reply-To: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>


--xfzwolfmk46w6trt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:04:57PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

Same as for your clk series here: Please don't include
<linux/mod_devicetable.h>, <linux/platform_device.h> already gives you
of_device_id.

Best regards
Uwe

--xfzwolfmk46w6trt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn7EACgkQj4D7WH0S
/k6HjQf/QK/RWKTqwSeuEaHulwR1NwhY2yIydR03UjPQ5oUN2+/67KISvMGCCtzt
wBQwjUzzOZ0gJ59zcNwop9nGNiUM2ck5HWcQlpdmoZMf2LFrX22Wf7dYEWhmjbeq
QB8hs2j+rqyfB71YFokQ3TvY1wYs0BzevpBM3LF7kuiY8qEMRUaGZn4dly606nGv
5p/rK9cnjk92Xmu1FpMoIJg+MDXfFS/I8z6wmzwws12QTv46XTrmz5aM5uAwtR2G
PnBtIpQ52B1ri02YnTAzFMci1mdO3G7tJdkYgSYQWb21stvQTWSghGvC3FQ7W63A
lxY1MPSJizcQj2GudrLXqhmmwRVaxw==
=bvda
-----END PGP SIGNATURE-----

--xfzwolfmk46w6trt--
