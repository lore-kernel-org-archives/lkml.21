Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593245;
	b=F28q0OfIOCuzrCILAni552rL63EuUWTTVzLWejxZo5Io3KBjJq0EwSG1AjZMQcWajFs9
	 wWYyQU8NTkUvIAudkDKFtjTj4g+Nw5u6Z//ZUeXo2TDpsoBXoI6DhKv6ullU6ckluaAPg
	 eHc5yx80rj08LtVmtb1z/OTVVDrpzfg/dBfS7rq21ieaC8H8+sSDBeMYR+buFNQRE85GF
	 qF/6Sl3LiQquFzyaMrYJ260W7l48tfZmQi60Z+WkKGUWZlLXojhWcnUC227G7ZHndkJTA
	 x+SGHOu5CKQhTJ3c42wF/lSKNteFDn7D++zynY4rYXOypQu7x//jZkatfTbr3O8H1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z6sdU0JqYZGk2fVZUxnwxM6rZxTn36Yhsv22QUxpAdQ=;
	b=LWyqQlK4WEA5c88mg5SwMZmpy1aqwuaWC67dvDSw19HvAY4oPUsLLkVd1L0MCZ4pvakj
	 eQakutNoKIdOO1pKztM0C1XsepiBqeFfX5NHJy8mprbOn7WRnydpI3ULRzH3zAzBykpR7
	 J48oOKkTkPa7E02fvXb8Jh3vlDxwb28WiYdsughHJ/7sbTcjGokopUrCsWFzK44cdGvPX
	 o4xECTLAEWrU/K2xD+TrSBNt9xUrKkKeU+jm7rc8dghtG7en3AjJdwDZ3an1doHvOgc5k
	 JhXWvwqRFMRbrapAXlvagUXjXY0a+FsGlZNMuYzQqU2IaQdUO+LqL8TALKSn7HiIbJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dF0Zx3JK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00EE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dF0Zx3JK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so47436975e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798593243; x=1799198043; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6sdU0JqYZGk2fVZUxnwxM6rZxTn36Yhsv22QUxpAdQ=;
        b=dF0Zx3JKp8xSATv47PRlQcla+f9CeFbmdx5h1kzYqEPmdbI48LikC2XL/7F4ImbvR1
         ymOL7zk6Xs+KgeQNmw3qpYbfR69r/PJAkpHdBrNTkRkgf0W+pC//078D3UM4jDECurwa
         48bI15+atXrC4VRXQdLfGL836Oll0U4Jruixq/CyeELIGv3fk+ETlx+lwpEdfvMJ1T05
         F3Ez/jnrm6tUfuNxRQ5TEKwMG9bjaeuWEZAXZpFNezAtWd6VQ0anjWHtfhdEqHfl9GON
         pNhbC+IPM9D0MLxFSkUXDO3t4MOAYz1c6+e9tE2FkuvV0D/e5xCOpKOSQoiU3jhqBPd2
         yaug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593243; x=1799198043;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6sdU0JqYZGk2fVZUxnwxM6rZxTn36Yhsv22QUxpAdQ=;
        b=J4LldV/XmGQtJ5qzpK7LlZ6ONz0dyoRydEY54og5VFqaPCgIsnsPfQec6ETrt5suB9
         uQehBiUiWEiERv8NXHmllLyDOXbO9YLaM7qq9DIew7pBPvYDEjpQaUtZcfomx+A+CRNP
         05lYqZblQ+EOx5cLnDDPaC5eTBI29m5sWbXxsPPdrlFYze/UoNiwWSBpKJFdxteY/0eY
         NMlb+H0QW8wtZf2Fcb73ReLDvsL+3F3FVKxSRGxLY9+G4vSKZDvl0MDn+KwdOmMV+t9F
         QtEecLY4u7ltW6i03yBGP3xJJU+b5ijdm8CINJSAwLhCL2G9yzsFrZgCOQFxTIn95AkI
         Yimw==
X-Forwarded-Encrypted: i=1; AL+hErF8NP6fY4YFmffFoRa1IukUik1ZKymuWeHnonQYckMorFpHeg5aEGPzMtAvQNx3uzLstE3nwZgkIfjoEfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx2uj6RNW59inehttqHDlciajDSVMFwhVJ1hOH/cWnMm/j68d2
	Vhh+aK1XKQHgrhz1AenkbPsIQdYk9CNaOMf3N0ME9/eUE+5aZRLhL/u2pqQDqFcchqw=
X-Gm-Gg: AZFdTZdv4sHfWABcqD6qjHwSOzaXAkPskjhg/r6GRkiUsnKBbnIMyksSIW5m3esjm5u
	PzmqimsqrRXPVluEL/dls1hpndcKgGiXEmd7738wHS1wJzMzs5349d3DY+5L2f6UCPC8Zi7fQAk
	uUyWdnCr6jaCVKImFnPpsTEADOQw4/W3FBUuYa7Nk8tFtnOvN/E8Krk8e8Jzosa98/fLO974kef
	dKiZ9g6Gvedqr1mSW1QECw+94Bcu8ubYtx7tjeWuJ7g94Y/vdVcOwrhSf35ozR2W9C0AfHK7pZ2
	kfDBqvraSmwFfQZ6CwXN2gqoTwRNmZv+0IhVMTKIDOmgyDoK2EqfwavvWk8Qbp682mlUxfduiVl
	6O9lD/wC59UY4B/CNfzbvz9UFBbBlKfJi0PXV2N/gN+b1XaUht52PV4uBv3FiNxgK4Vt6i+xY6G
	NNu/zRwhrrjB9EXu8IN4RLv+R17aKMevOSlhPRtwfKCC9qgRSQ2jFIRP/yH/awcy9B450x7U2D3
	hhSxQOUbpqUBBYJ3sObqnvSkX1xZ0zgpsm174wYoPbTBJZIc7ZNfgSaxR0s2ykeSzN2nDTfAsdf
	i/nnUVbGN2Hl8rVQ7Xn6F4bdMgmRrB9OYIT2Sl3eKzuJBXThhjiCfMs=
X-Received: by 2002:a05:6000:2c05:b0:4ec:f2d8:3bf2 with SMTP id ffacd0b85a97d-4f00dbfa44dmr40329510f8f.55.1798593242785;
        Tue, 29 Dec 2026 17:14:02 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm56718106f8f.54.2026.12.29.17.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:14:01 -0800 (PST)
Date: Wed, 30 Dec 2026 02:13:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Fabian Lippold <fabianlippold1184@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
Message-ID: <azRajIre0iY30gxt@monoceros>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com>
 <azIsJcWXmPEXmjfS@monoceros>
 <20261228094147.157014-1-fabianlippold1184@gmail.com>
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
	protocol="application/pgp-signature"; boundary="iitfx7iociii43xk"
Content-Disposition: inline
In-Reply-To: <20261228094147.157014-1-fabianlippold1184@gmail.com>


--iitfx7iociii43xk
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
MIME-Version: 1.0

On Mon, Dec 28, 2026 at 10:41:42AM +0100, Fabian Lippold wrote:
> On Mon, Dec 28, 2026 at 10:32:47AM +0100, Uwe Kleine-K=F6nig wrote:
> > (Orthogonal to that, is it right to not use i2c_device_id in an i2c
> > driver?)
>=20
> I left it out on purpose: the sensor is only enumerated through ACPI
> (OVTI08A1), and the driver needs the clock, the reset GPIO and the
> CSI-2 endpoint from the firmware description, so it could not work
> when instantiated by name. The other ACPI-only sensor drivers (ov2740,
> ov13b10, hi556, ...) do the same. If you prefer to have one I can add
> it.

If it's known to work and matches best current practise, that's fine for
me.

Bet regards
Uwe

--iitfx7iociii43xk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAms0WtIACgkQj4D7WH0S
/k5Qhgf/eRteInjPxBXf1T/bPHFOc+KUURzJBVkpZpEYuVxE4dRddVsNDj5cDvtj
oFsxHcwYwEFw+nsz3zlNvV02xTeoCSNt3CHTHgLQC6sAMB4S4xrMyUadSHo3bSdc
4FG3kP52X+R6IUS6mweCOuYDrI3RavmecKL9MWNIBDgunWQCTx+7wOq2CPHEDI9f
y2RmFkhnLV8rZDQXfW/UPGnDDm1FO4GbCBwm3lFS6YfS1DzEEk/du6TptDT0qT2R
ZCcSIdbaWNXZz/HzEQ5e9zHpxI/5rnhrzAIKcAy1TiV5fzFnVyrnLMvcByCfIR0q
Q75GTOQPKz/mS0Sys2xX7rj0O1MXaw==
=Z8xv
-----END PGP SIGNATURE-----

--iitfx7iociii43xk--
