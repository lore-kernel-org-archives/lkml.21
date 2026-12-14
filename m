Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236604;
	b=XqisyOEA+7N+U+nRgb8LLrQEqNYirdU7emiD/yZHJn0Vi4LDHGiqgK76Cq/Ng1z1mpIb
	 nADPWE4SOQMCZ0RmyI/6qewKTbsy32Vrm5LFPpcW1iOC9vovyZU8XVwfrc11l2iISv+1m
	 fSH/S6xxU1wcMRoHo9n03jOwdmaddjfBaggkxMVZrDChp3MYOQRCHdLSlpd/u6YnroRGB
	 hbLX5E9Z+jh/AD9wBYdMe5CMvRlIPZsYgzduNynlUruIIzXfE/maMt7VSOuqiuxcvmAIS
	 Am0MvJ6Lps+U/q+VCxC7NsnNUXcRkp9pptJFoGTLei605sEMKMrcHEhKKII4P6Vxn5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
	b=F/HexwISm+CLE31+bYVncNSSJjVUhON4ihws136pQCP79+eIlBPAQPEkqcedbL0oYNQJ
	 VPH1D7aJT0TOutlQKeLhT9q3+fUfdAj7SaFk62s0MHX0plbEcrU2SANgygzxKncSdWDMP
	 MAqbojfNBESztSeXqm1/rv146mpw5x/gxzocDsSs7yNeWoLU55ib4LdF8PBq6FOtkXUWe
	 Vx/cLBBjyneMYaHgJ7jc3MFFDDTZ0pmzgGLk8wf0/IX8W5KyOpigynx+6c0wpoe6P47jA
	 tYrzh3FPXmc5taORD1E51uvKZSqsGXOhG7cxzTgALTwFq5rWFtbf2IFOjBUEP4O8j5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TORIaju5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C32606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TORIaju5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso499245e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236602; x=1797841402; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=TORIaju5fHwhZQ8h1Bga86rKNYWFUY1vv15poO6q+0qtomCnR3QV9vr1BvAizjmVv6
         4zJJ3DAnBGHhmnXC7pziIb+5mzD1bmIekXstkBtmiMiF0FUveKoSnKbSxNNZSWAXn5AL
         v9dtb/FJKv9u6Ss8MR1aOGK18K+CPxgQMmCN47SmIcNCh16xFbLkPMMqWBqkAQLGVpEo
         GKYmvTkBt5hDJVmUhId99zigFC5OlOpp2ScqMPFu2D9qjvRw7Ip9Yr3K114peNYGFaYO
         itiHwlpkUhBA19V9pBlp9r7nFFpowoP6ttCWHEaq8kerD5NKQUfxxwNH+nheFyAzSS3M
         /zyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236602; x=1797841402;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=i3ffAQ/BGFcNuUuwTL+wOWLAqX8ub8h3bQEgn48vuvmTvEDXFWogTgz2Zs0Q8pSWIv
         MQuqXYyL6Abb+OHRBK/TP1JuoEQxEytOrS3PTp8ST0jeth+rhYL/gY+gjcf0b3Hud8KW
         j86iI3VsamylSwVmYjktLOzkLQdrUDJQ3eBodJ8tLBZiZJqFevGyWNB1WzqAFCE1Zc+I
         vkVKlZGb3wwDQ8UFpD5mfTp7+OWyInz0psduyP1XpsnFnRfnV2GpU1zxxaR3lOj47Qos
         fOX4LPps7wvi0BsXt8oaB+RnLwhfTpj+plpeF0mYt2ZBw646N5cMJcUC0r1VTKGUX4IP
         ncMA==
X-Forwarded-Encrypted: i=1; AL+hErEy/efv7mnubtnPnSrmCg04GAIn9eZfwhR+mdr+GHLYouGHFC0AidtRvOAid9NEWnTyk+G5FsshVWruHE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tYiT02ClT684sRPV0IVG+aEzZ7k85iRrZw7MiYIeUXa+IWdQh
	P5rpIw/3a2P3LM7Jd0Vq1cuQC4LmlzMLzSlrqWdqPRojaxMEAdP1x6x/8eTFLEDSnUE=
X-Gm-Gg: AZFdTZcAVh4DFDaEDNf0uLCVLsPhuqo3nHxGVL0QsrrGZ22oY8RGLL1ay3N5d98GgOp
	XFICOsBZD0SINXDWTe0qvlFzJdcYX0CgSzRSGyjk4lezwFUvN0jTLIKHJ+dQj8mQ248sXoZ8C6Y
	rmG/oM0Oyydr+09yN0995tPF90I2LdjYFDtfJ5/tFfni8r9DcEO3bo5QOMt1VvSXrV22li+pKPd
	WFoP+KO5wm98rr9jZ7bauvTQDdYgQQT/l53XR5Ph38qYcYWYNnBhfB/fQmTDKG79hXOZysJvoIm
	uChikk3kD9QoOJ245+2rpKv6Scorf9uMZIkd97rhFQKbdWLmHX6Jf0Ty0+Hi3oqedKk4XcfYRgM
	oXsB5pr/OqhtdTemMoQZSZWJJ5M1Q+V5By4TF4XE7yNiLUDpwGHhDGv1tsitdnz3xarzp4VXVqJ
	LFp3xlLXJDDYlVNKUehtqNuFUhxeqouxk2KHBlYJ9yy6kitdyk6pmuJlGbSbNnAd7WGk+Twd5eY
	xeQcwPL6X2ShfUTaPxtMdKnNywsTng6Wr7mmvP5ZG+Ri1CKUqL3y3pcH8mGKfoCTIKNp8cl6thd
	m/WCP0WV3Fcj5EDKRxwM0d+4zlJ6wKD3WUHOlvEDYrKAidnms7etrp86Aaf5ydBlp/gLPqDUjaV
	3zKr8s55DI7lS8qDfFcqQZC662DKHva343SvP6PkUpUqIL6D4mOeDp5myQ2M=
X-Received: by 2002:a05:600d:8650:20b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc31c2569amr90567455e9.8.1797236601990;
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83e8c221sm45050085e9.11.2026.12.14.00.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Date: Mon, 14 Dec 2026 09:23:19 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
Message-ID: <ax-nRwr9AtbbxmXT@monoceros>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="wd5dpfhk65r4ak5g"
Content-Disposition: inline
In-Reply-To: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>


--wd5dpfhk65r4ak5g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
MIME-Version: 1.0

Hello again,

On Fri, Dec 11, 2026 at 09:49:02PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. You shouldn't need it in the
presence of <linux/platform_device.h> (for a platform driver).

Best regards
Uwe

--wd5dpfhk65r4ak5g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfp3QACgkQj4D7WH0S
/k7fegf+Jmw349YATMkwJy+CSTjYO4wUmW+KSgb19XhL+ITxLb/roBzwCAcsvq4C
VaDgYFuUDwCllL/6so/gqTLLdVUU/b88WIZQJrMUQP24EWyCa+PJlVqXzpRVBFbe
bqFfTXQNC7Qiqj563n6FWmCUAnpM8PpZhFxv8W+f2W/xhhIqqaKeLWIzejDeemjc
/Ar8LhFutRloF+lyPfcNfVzvMM6RejHZq4ACMnnRpvR5jmICmJh432sTELjm35kf
nUb/9RKnlXqQv4vSSfKfIxCjqKiJ4joqkhAsnO0EDDBWR+Zl4wiUGW7mIPOrTs2s
ezwm4B0aW2IC5KqODK4X1hKgUrsm0A==
=svBL
-----END PGP SIGNATURE-----

--wd5dpfhk65r4ak5g--
