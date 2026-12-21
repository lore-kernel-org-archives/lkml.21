Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840471;
	b=LPwGu1xH+F7WhYdU57v4LjDeoGsJWWpKikggeBFw6UCh2VXpdE3tazSuYhCQIYGwQ56N
	 wuG0cVvlVr4GSv7nNo8r7wzHSwXXmsTj+XBUDsWEdHnFOB0R6gUCvFGlXGcA7JCBU13YV
	 oDaPowvAS3hF5Y4CmoKOCIwbIM40QCyQ6z9XGAHxYuZueQrxQi6xCImr6XsD0QGMqR33Z
	 eIyvqsh9wUxhmod52cwdKk6blnylcrmgzfMi4zb3/xSn4K94WQaZDD2A+ZKOgQwCejEnS
	 jd5wm82l4/1YA9r5CD9OHmXk31rLMKlw7H/M9V2DzF0lWRv6zJfrseZHEE21wyN8Ziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
	b=Q2MhmFBPtKK7OOhnKu51lQj5xJ6JypiuoFIHUhKuOyCpkY2Ag/YVoKkqlGglVNcxTnmY
	 rPbv1UTsXIerC9GmLyFQf/QWIAcX+bSwS2a2AwfmKc2sE5Oml8TFyZK7ZJ9Wqba1XynyZ
	 RalrnS1dTlXMD/E1GWvEN+QlqqHi6snc8r0aDCzaJYe7N0BJLTTAURh05LN3c6N+XK10u
	 LpkBGfzjHMn+SmzNCouC9022lVPKvlsLWaSnq1zrDnabq61M0vKP+ASltAuStsDgStogQ
	 XA1jBy6DiO+C9sGPM5m3ZLf7dIZ64io7cZOb6IYV4B+p3wfrsNrb48LQYu85OlXbgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NFfi2OI2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A35606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A35606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NFfi2OI2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso33970635e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840469; x=1798445269; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=NFfi2OI2NMel/fFYrsKgpqSmlR+Cez3521HiKR8ucfyijeWTCy/mzAiNTXMeP4Loz/
         Ogaans3HlzWFLdyQxUSCfDbqd6Wali071lsrtM1JfX4LcOvhz8u2RHY80cuf25TXE2QW
         xiOVZkQLZA6kWsxN3Tpbkykqg4W1TlDkBlIpUmJMIxpzFZZOvLjCH6UhIg5EnxqG/MHD
         3HESES74lUAU5H8CNjNeTPDTJ4jNOb/qQF95RSBe2UGLsGgHgb57txrr+XkpBnv9unan
         TwYrNeNCoxgLinkImHDEqgE7brNWOvXOZ+Mg2ubygM9y8xkUNBpmSRSyyA3lYrHQjf+V
         uIvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840469; x=1798445269;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=N6A5ClWEpeYcnzYdZqHu3HSJ8GyoMnTxfKiJCOiQElMf30WzHSypO6I30qGj6Dd74d
         iBga9bKrZW17gqy+8IHgz81RZQ8FvzGLf+Ntw6SKouwchqC3G3/4Kv6qWo22zWwHCa51
         R2j8YqszV7jBPjJxpZMggGt1OUOxCxP6ZxJRmigvWmB5q4BWA1lQwQjaJQ+a0meEBfxo
         J1cnlnmASdoZy/zzpqbw3hrxjhJn8Qn10uLpRTtwlK+LL/ocgEoj0lbH77cZeLXSvvqe
         Y5elXljkUvocj5Q7UJILZYifoIpr+I6+vRGGxNIQePIo0b7SF8HVvtQwMIJCAN4JC0eK
         UFUg==
X-Forwarded-Encrypted: i=1; AL+hErEoPXJwLGyOVwSHvu//EPzxQoLjCWuCJGMS95IPHTXiPadIFgufd7MZ4jBmfttKwoRr6jWIQojdkxQIoWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uErCWbGrC+epGUAARGPM3XMyF6y+OUsetdWODiiNQCMzk9kZab8
	eX1xFivcnQmTyl9wvmJgOkdDQ3dLNsF8NFJqIrA6tMp1GeFQowR1i5ovSvpLoRKEZmY=
X-Gm-Gg: AZFdTZe1ZKGv27hxIY+riqY9Mx+pL0uhMZ9VbY/hC0S6/ALRRblR9VUyvMOyyYR4yT/
	zsE4UC8XOBQm0uKKpC1PId84hjsRaJzM6KtysvflErprAFWSltJI8dqHPgKN54rnFnCZg0KhvK9
	o7X0cWGkTJHk5DvfAZ6lTFMhD+iHlUTY97fFMk8GrFdWrJNVDSbhgfscX361xEzx7b2z0qGNP0H
	lCdvI6QtCP1Ghs/X8qR1ees2xxMJ1VoqT9eUIzYIFG/oj03+y0/JbJWWPveklP8rXLkSz4s70A9
	S9mRBvn74PE/FEcG+RruX8BW7mQddtuXMrQxEdbTTFignNB0a6cRkq30qcS9zi/BxJ1wOPWtpIr
	Seri7HKmypuhjENd4a4sx0Q2FS4brmsxr9jy9VLx6jv9DCmbLeDlc2pklLJFVj7Na7KJwUC7wua
	R8o+jEwAA8cypr3NzN9y62Q6khuA2eom04oRprIamQFB/LMGRO2IsNnTZ2NWP2KXxc5LxRRFC1V
	vDyclrJGZ2Y53Rn6qH4fg4kOFVXFLk+3DjTyozVAhn2CbHXYiiJwskosoVmElhWoAme2Q9g8XkR
	70aBY3zXeDcmmybN0/XRFNOicICegkun5z2cIxRtmcGlSEJ8kuJT2xKY77CdDLsZ2tSY8i4YFyO
	occRmTnCF5GJ/CvS6aTo77a1UmPo0ZQXigSuX3A==
X-Received: by 2002:a05:600c:64c6:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdb2545b3fmr95419715e9.6.1797840469545;
        Mon, 21 Dec 2026 00:07:49 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm178985785e9.10.2026.12.21.00.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:07:48 -0800 (PST)
Date: Mon, 21 Dec 2026 09:07:47 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
Message-ID: <ayjdmI9xzTT74get@monoceros>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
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
	protocol="application/pgp-signature"; boundary="b4ix2ag7p6mmg3n2"
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-4-alexander.sverdlin@gmail.com>


--b4ix2ag7p6mmg3n2
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 09:32:06PM +0100, Alexander Sverdlin wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which gives you more
build dependencies that you need. Just <linux/platform_device.h> for
of_device_id is good enough.

> [...]
> +static struct platform_driver sun50i_a100_codec_driver = {
> +	.driver = {
> +		.name		= "sun50i-a100-codec",
> +		.of_match_table	= sun50i_a100_codec_of_match,
> +		.pm		= pm_ptr(&sun50i_a100_codec_pm_ops),
> +	},
> +	.probe = sun50i_a100_codec_probe,

You're aligning the = for .driver, but not those of
sun50i_a100_codec_driver. I'm not a fan. In my subjective opinion, just
use a single space before a = because that's the only way to prevent
diverging over time without patches that touch more context than
semantically necessary.

Best regards
Uwe

--b4ix2ag7p6mmg3n2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3k8ACgkQj4D7WH0S
/k6xUAgAji4HKK6YKToWhU5roYJWOa6mCnHSRliuKpeECIw9t/aq+NZvVKUvWnM6
Pjh0hRLlDlIftHaKRf0wIM+0+g2Fl2vQ6cEu6F9a7OPEKvrA/ku2+qgD5qN4L/xs
kpD1rbE1FdrfQltu35IkQl+jy027NTTEdqkuenaaaGWxO0hVgKG+X+4b/XmIAEm6
nKs8POBw7OB351QBf4QKRZy946OB7qonoAxrZp1IBHbZ9NzpMTBBIwado/CHUA4o
vyWF9k7RvyIjdaExjVKtLadXa8mY+KpG1a6kstUO+ed0P8ejGVZQMxXlV7QertNl
hclarTiIc7CzwDmcDb1nVWUPsIRgHQ==
=kY6u
-----END PGP SIGNATURE-----

--b4ix2ag7p6mmg3n2--
