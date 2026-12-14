Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236236;
	b=CEiWBbkjrSRPrQFQ2CEEOkLs1FpQ2BYozEizahayXFQWsmgtAHdOfaCbWlwLD9FMgkuG
	 FG2EhHLrsk0zN49O2Ta3GFjBDYrvXc/u0l3lKeGatOM74QC7xm/7MPdzQ1us+QXgykOzY
	 UiI2sQm6IKV35zX1wPMgEX7N7pQwalEgc1ZXW5sTf/NlWA3U8gDb2x94eGDJTJlzXA95q
	 Sl6k0edN8X8DRTDPkAnG4+cowgAJKvW1hbaE2i6VnIjyouOxwyxE4R1e/TPiWOsS5FpLy
	 9KdxWiqN6IkvZeyhzxjp0U3XCrKbODKFOgkVMPixcX2Eb46C67o9NzHWdb16TTu5Hbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u9/s7agUNxiWbyhPEiPOtcxARiH8G7ntVLYTbE8SKCI=;
	b=Vv38qpZSPn/jLMBhGmQWEoDiR5k46tUgxuAmL3BuW03/n2n0sy02w8jI1x7AYKLsDlcr
	 DfUsJa7yUN6JEoNDskWhcW0ImobLUc5XqKRLQ39U/QqOcxywYZpUIrXXmPXA79Ti3uAg9
	 9N5WutbiL782PRW088kaWJcP9iPI8R8q44V8yVk8UcbRd/tdxbPoK7qRtlfT29kn6MeFR
	 N2NvFMuxDmWV/IDzMVnqfZK+Xb+PwQBcJKfBVh9AVM//EIc6vAz4tQUO5xOTIxFG6zQBL
	 KEcGlZKxt9dhzF4KGH2hqwlXhFWB6aZasYfqkEQDfpquHV6+/cE8bc0GMIlDnNZqTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CwiDjrPu;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BC7606A6B1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BC7606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CwiDjrPu
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2139973f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236230; x=1797841030; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u9/s7agUNxiWbyhPEiPOtcxARiH8G7ntVLYTbE8SKCI=;
        b=CwiDjrPukUYGtbJzZ8Qc4bEz1hcqhNvXvbuqoi6uVO2i94BBcaJk0SMtdGUx2lZFoA
         sKjPbclEBEHNnb8B42BY0Lz99+UZciCdk/7iSYhJbmnJlNJMcR593RAeJ5Eybd1fLJrW
         4JaHVpIOrHkTMkHRy6z7/081RDqdOqOxSSd2SMwt0I4UENBgktWUT5S0p40q1XAK/I6i
         DPQyZ2EXYUc7HmfLxHWNnwLgK9WG3JmH1A4/1qFr/J0Rwu358d+KQdPnNJ/HSiaJM9EP
         qMzqw4oTeP73px+itVijpa8RlwH73oAM2bA9/UTbd8SdpT/cVsOMl5Cf0PwFyAQ4nNdv
         oVsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236230; x=1797841030;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9/s7agUNxiWbyhPEiPOtcxARiH8G7ntVLYTbE8SKCI=;
        b=xwOV0ZVp1idIUYut7dx7eVi4hrwHtrbo65gvAuQvFQaItTUNjkgZwD7sC7xi/MF8Re
         0gCpY9RPAsm56MIIHYyzXluOKiDfUyHQDmL6FDF/kKoY37OtJ4mGPBAPzY8kUxBrIybA
         VPSvFKzGRCZv4Rd9X9OhQYkwTejng+p2g4MwmtUWWSonB5PLPe0G+wZ/LzHjI1+CW2W3
         EUWAh/71K4m5bvhKTkrFnjQ660Z/l18vQAXBG1q/RUKfjneWQiaSten1hm0NFIhAf3lG
         g4a0/E9VedyDnal+jm75Mf284SoYZ0Z/G0vm79A87HDDpFT/Y861Z5FVeHXrs4ergUn0
         sVZw==
X-Forwarded-Encrypted: i=1; AL+hErEXnfoY8vNINzUJ7MrAThb41qCaMCVKITb9z+iGqPTVpAjab53hvJ4teRWzj8kUL/+ZHDrCuDjuHXPNSzs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iE1zh2H/VJWLcCAcGEGpRQ2/21UIsTgzLcwsPGfUzITYyqYa+
	UdEDUBRV8+Gq8diWVBT7FjVvtXhTWyoWaA6Iw1ikHl8OxHoE0lp+2lVIgoQ0aKKOSDY=
X-Gm-Gg: AZFdTZcrA2cFhbzgzI1lm819f3r2E22B88+PgR6wt5WBlgKPfDEmumW5SMAFH2moDa8
	5NB0lWokjbBsbyGsg4n6RgYtvPQGRKWLUVZx4XQCZ/j1z6dTurDC4aOOVbK/HV0kGWCa2fZjtRE
	k2v9MeR1cQNUov/N1yVfV5w+r+47YFx8szJRVifXxMHUVwxfp1yVjuII1zjw5QukPY7ix490MMK
	Wg1hgnNWygjKAjsRfbHLhBTycPnOUnx6+neNHCiyReaDTmIwlCIIEeTvZ/jorKzcHP4XyT/Vuf5
	cZm9Qc/+GCiM9abiAIvKOq39dtGmRkaxaYuzTcUJokIjVE59nYF0dj/YTCjS3n/PWoqYF5iRLMb
	A//DZYfLGctZztQuBtEnzG6y6NhHITt9X59UQFc/V/ZbMFLwS/yjkf+b0qbXJe9yKYBZrSXx3um
	WKjdNwCoLtm1m5pdcipXo3VNRlwM/796gveIve9y3imu7hB6twYVEUh8x7kLZyw2DaYmhsxs0wR
	vTJv82ZRZ41/K0ezhbzTcvrpX3f2yH3RMnNGvVDcglZEo41PnWNB+7bveByro1sfnkYrR0/5tnU
	t3OEsWtK6GELlcwvq57Jx092UZS+PwbvUDpGscAp1not6brV4PvXoX49yz7fHW82dXdvf5fFgUv
	lUwBK7c3h8d+uxPcyJ1pWk01Zux3J6w/zJZXgx1GePdvjh7Twf0RK/vZsnR4=
X-Received: by 2002:a05:600c:1396:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc34d5ff0dmr113408825e9.31.1797236230441;
        Mon, 14 Dec 2026 00:17:10 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm186524465e9.4.2026.12.14.00.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:17:09 -0800 (PST)
Date: Mon, 14 Dec 2026 09:17:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: shashwath.manjunath@gmail.com
Cc: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] ARM: apple: Add S5L8940X (A5) SoC and driver support
Message-ID: <ax-llD-udvzTnj9W@monoceros>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
 <20261212-b4-n94ap-dts-v1-3-4b9006995990@gmail.com>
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
	protocol="application/pgp-signature"; boundary="grt3ymmbokmdcdom"
Content-Disposition: inline
In-Reply-To: <20261212-b4-n94ap-dts-v1-3-4b9006995990@gmail.com>


--grt3ymmbokmdcdom
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] ARM: apple: Add S5L8940X (A5) SoC and driver support
MIME-Version: 1.0

Hello,

On Sat, Dec 12, 2026 at 10:39:07AM -0800, Shashwath via B4 Relay wrote:
> From: Shashwath <shashwath.manjunath@gmail.com>
>=20
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

This patch requires splitting and a commit log.

> +#include <linux/mod_devicetable.h>

Please don't include that header. I'm about to remove it and the bus
header for your driver should provide the *_device_id you need. (And if
not, that's a bug that should be fixed.)

Best regards
Uwe

--grt3ymmbokmdcdom
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpgAACgkQj4D7WH0S
/k7bYAgAqig4NSoUThe5eBBJ5YU6oqOHa9GqGBQ9w69EowSG9FlpzBhM0qCoX410
e73SYyyAbRrBtsRktwsajw2Jr/nSZgf2zdeBfsCszM+I3eW+O/E+qZ0mPxa7NlhS
uSbxk7BcESjZ7zagI8YiZbLB25z3uJ30h2rVvG7SdNnlNwtw5JG2UNBvJ1PSQg88
GUS5acrhUk1MnSiaWxoylVzAhSqwkzxr94UY9l78HU/CUft4xgzQgmabf4fTOjjK
SngBs0XmZjO14UglSKxaUxPQiWYzQ+GMqwbBDQ5PJDdMZ1Kp5YPydAmTufuoD6n9
xbsqt9sDZBY3kFv5fE7kgMcJMpyjIQ==
=+/pR
-----END PGP SIGNATURE-----

--grt3ymmbokmdcdom--
