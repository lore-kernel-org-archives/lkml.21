Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373023;
	b=yZ3sn6Tm2plT0rqlxO3cbCWjQ5XQwvXwU4LHuUEV8sK0GeLbOpbRoGHke+v5P9hTe2yo
	 2Zfr2Lwdy08xw92JBqImUAub37wnvsdUu2vMb+FOO6drC2zer3jMuj6ly7B0+twDF3S4d
	 WVOxMBrA7u6Ruwsx58o1Qr4PztQD5tpgKtoP3xhL7eqPPNNaX/7SFgZ/YWLOtuk05n6F0
	 UYSOkQemn8oC6aXmvyomee4aWpzXZ+EhBRcakRy5fEjVJjiRg0nDnxb29MaJBCKZRm5Hi
	 FuZplTmlUQWYa2Uj/Ng9mGQ01DlTGNBNVUCToeV4vNCqrxeMu+mv6Jb+NvGPgkWSCSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
	b=Dyk/YD0Jy057pF6QiYJaiNg4DIkJ0nPrA4NZ2mmgmxbfchRDHLnq2tefoaZilIFnf25a
	 Je6xYu7QUKfGpLEpXCUcmFqUox5FByuKs9vvQtb0K2m551LiPinB8BTPuzwfVeq2gHUFF
	 Gg3aVF/Vp/rQo0Iuz7kH/iWK4R4tlAv91E51hh2TvgDVW5ZKfzZD0Rdwm0eLdVwT8M+Lw
	 VG+9BADcBL//TD+pkzC1ctylDZ+jfidaibIrPXw64jv2sCgM8iM2ESWpOiGStdC0P3up4
	 va3nEWzb5x7sP0AYm+A32KQeptTzOtt1MjjUhD/7vnqDTcKz4wL6yOtDpwxadF22yhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BGZPV6Cy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743DC606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BGZPV6Cy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dee593f18so660604f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373022; x=1796977822; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
        b=BGZPV6CyHR2fq4V0cU7dGv0TwdKtQtW267IVYd45F+UihhbcrThdkRWX6PLnCemXrE
         4aUJPMd+dacuG+2XMIDKmxyqjkD0pXnJVTSS5o0n++cay9EB0PAbDIooT6mvSt2ddqoN
         JL3gHf8SRyzU1bI+NUat6ZW6dp8/q4GlbjPMYa6YXr4kah9ivGaRZgcOZBnQRo3URL83
         w62YCrfCzai9psp5nZvsPh5YIHLzlqS7wTf6/ypb96W5pG5GoWYkjO0+GbOxrHjpBSs6
         H4aQN4HoqjQux8XgZJIEHuxXw2KB8RXHC9k/YesC46mGhYCPPUbaaYCR8gPg4yMMCihr
         CjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373022; x=1796977822;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
        b=h3HfdDBTgo6tdOEPpj9RIwTx2Z8tAgtCYDxpZyAFORLPSQNY7hbUFVt7lODJd+fU2b
         cKdchiIU6av5XjV8yzldcbdd+J1vStP086uRuof0jRQGrrlevUH+3LtRxvznyaSklaCO
         DQN/0vQGtO3tijmxpBzBoRsMWo4V7yALjeE4p0x5gEu9l5821J7JHJDi8BFpOtUb7RCi
         iMZFV0wRrqU2XMwtkXu+fS38U9ZR56XLLyM7tWjRBXr2wwO6dsYzrcp9Ar0b6sh9xUi+
         unpjWpUShyud/RLDv4w8PwIwV8SW1bSo4t9NCPo9ILKjDlnXWVCuJgrH5mdBSy/AjyTi
         dmlw==
X-Forwarded-Encrypted: i=1; AL+hErEOifP8jZLoK7ooJqpo1ReWfv338/Da+/xFiRF4Yfz6EvfVyxPuUCwLyyOmqAVgO2CBHUJqoHU+bOjowNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z94yURMapnPEd0Yn25tMkGSULilCmhHSlJToGy+y5toVptoWO/Q
	JfeiUa1EhRJTC/i10XI2V9uIEeUrD0QR9t61BXb93fovcg5z3ZtspWH2O60HXzVC48M=
X-Gm-Gg: AZFdTZdtNUinqOtAmRAqnXAWFQ7UwEvqYjH1tR0ScchMnGU8msxbLAra70KMvGnVUTv
	rB1uLsXAp8H3NT/uNTxj2SnMU4PfMPevNCotaEq1jc5EmHHBHWwEc3w88GQK2EdWWyPAS+nvNOz
	tIGsLE2p++4dQ8or1L70ycA80YJdm1dQNoLbgz5ar1BjOhw4KzoCwDTuJpweyeag2r165z1omke
	FqvM7ozWeRL4YGhIfDwPh3DVDVhbcT9QReUlnZW0+iQ4cRwUBYYArDVfxglJutcBt2asPBY3An2
	PHaMjvWRaE8KFYhwgKchDbyC4FXQm9kofNwxkQodF69EOYZwcleFn/NLbJoYmOtknKKHYb/EHnl
	sgyY9ceQLMBhTXaFwrrUUKUUP8R7v8nzOek0vvDaWtgdX3FgnHZA0o7ipd8ZMkFo0YUtf3wMM32
	jQM6Y5UUfOvqXlYHvZKSwxjirpB6r5fvdxJISP42iyo9Vpg9Tof3OoQkgqhgqemmCDAUIzFAYuE
	SEOUJz+i9XcSRvTg1qXMGm5UuAAeARMGb5p776ZhMX7cvK9M5U68/WzmQXgbxj3zbX8G9FpPwsF
	9eSsQnvHxBvdyV6yI50o8kzsUZXfJ4GjFn5PLTxCEMLVc5bf4Yqne/yUV91lKNLszXOH/8oKW92
	foFcNKK0l8i2Pv2k=
X-Received: by 2002:a05:6000:2b8f:b0:4d1:8b3d:7b69 with SMTP id ffacd0b85a97d-4d1ebd96325mr1824990f8f.41.1796373021923;
        Fri, 04 Dec 2026 00:30:21 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1724ad151sm3930238f8f.15.2026.12.04.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:30:21 -0800 (PST)
Date: Fri, 4 Dec 2026 09:30:20 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Mason Huo <mason.huo@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Corey Minyard <corey@minyard.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, openipmi-developer@lists.sourceforge.net
Subject: Re: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
Message-ID: <axJ5xUOIotm8RR74@monoceros>
References: <20261204060623.2994008-1-mason.huo@starfivetech.com>
 <20261204060623.2994008-3-mason.huo@starfivetech.com>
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
	protocol="application/pgp-signature"; boundary="2m7dxo3t77bjsbmg"
Content-Disposition: inline
In-Reply-To: <20261204060623.2994008-3-mason.huo@starfivetech.com>


--2m7dxo3t77bjsbmg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 02:06:22PM +0800, Mason Huo wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which introduces many
unneeded definitions and thus unneeded build dependencies.
<linux/platform_device.h> already gives you of_device_id, so you should
be set to just drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2m7dxo3t77bjsbmg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSehgACgkQj4D7WH0S
/k5fnwgAp6XTPPktqDOXeJY2tQCpMnSi5GyGh5cpO7tVEk3wIWUapO6jGF0WUGVe
eP/N/KYoYY3fPyW5GtchCizM2pMaj9Q5x8z+NIbnUq7chS7hhln+rLS0uyV7Q1HL
qWyCZRFb+RoTb4yi5tIOk3iG9ifht6KF9XI8zmlWk+oPHeXsSTTUZ8i+kTKFgXEx
e1rufikdi8Jsmysn1jFXLtAq5U9LcrBUkpz+DuyfQbbzSposdjnNMHf99nsIv60i
8O9exqv5hNhX//Gy/vh3MFjTuy2To7ioXqRKoIoggz+3D4e0OTiZma1TwzUj5803
N+7pmDs8egrjnyYd54LiwC0imF2rCg==
=ujmG
-----END PGP SIGNATURE-----

--2m7dxo3t77bjsbmg--
