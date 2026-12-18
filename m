Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614314;
	b=EuRwgz0gv3hZFCWks5LmYC2P49jCntlMm1OwT+0fTefCU0H9jrlcw0Uk/nOWYdCadwpV
	 Volq/X73iv+++K7Mj48Wxi+6J4gaUfXgfd6CUGrT28SNseWozw0gYYGOq9A231xH18ang
	 x2FuG4n5N+h5fwZY/PN5QcEnK1ffp6AXLUpcx4hMAbDXFwOFzUPgRnmnoskdw1kFnrzWu
	 Hkmhsr1wB62QGccW5AC9URVAj8aUlD5B0fWaeTsgnJRC4nzVuUafnlpTgRoJPo/QW5Lgk
	 DwWL/oXMT7ewZ0aE8mKq9GvPrnbUkdrS4ii5vN39l9ujVYaOfV9t3LiBZmC2k/ds+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
	b=0P3dAEPoMuXZ52Oj7Yebyh22tJxHCij/sYBmeAiC/7KYnJ6g76YrpzsfRguEZtbBy8BG
	 69H8aT+hMlJp2zscSr0l6IDkrgDuNxzGFtC7sBXrq27pragRHTteDFmyqA5SqEbSxwtv+
	 YzX0gq1bEyMtJ7BwW6z98dZC0khdGoOa8lYZzI+TTkOpvQ+RcBHJL4QJgdRzUNRcfYrRg
	 slRFwD9bb+AljnKntUFND4f3/A6OOPasMHa373lfFCaKncevw2noMEYEDNZLzpJQNhLJK
	 EKb5qT1GU+IyJhXfDfsNKWudHno203guZc0ElCrskcZT2ncyo/hFkcO9Bfq8MvA6VdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="b/w8mnUa";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4D6606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4D6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b/w8mnUa
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so18660375e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797614312; x=1798219112; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=b/w8mnUaj9bbOhdg+xEsvd3W8mDV3pEwOUaewiqcHOUiQ3AhFv2YHxqzl3mVpbC0qj
         1xRRN7D8Tdv44ydgeaYq6wU5ft/raGrKEPTh53FsbCWauqthjE3YiTnkey0oWQqGd8ZL
         BxwBO6THCny7OXEzk5ZhZtD517+4k5uarpeq8zw1yI6X+a8cg58vXRNTtqFpqvIN34IT
         w1S3Rw0heOQB14NR+TzFPmwc88Re9GYm5R9qeBZKThDk83u7oQ3oVoNeua9kxFS8vUjJ
         uhNb2IzNBb1Nr9j0PjEFEDJGANbcLedogdPFvj9NYcRcbQUdbsVcpLleDoLirOwfaLjZ
         R7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614312; x=1798219112;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=mvYC4H4UbXBDwspuWFJ0i3W5LVn9yZW7aPGEDJ3zObrDUsNCSt+73M/gu5EMWUP38a
         twBY9Y4CxD9sVHrRB6VQAqgZLZ+0PSRNEljz1OSdtJ2HxM9FcM+cCoetYZT86vSmH8ij
         Sj8SfMjBSrAYBDZdTu+j4lzij0SplBoeR2FvuZISdAr36qoImRQSKLZPj8K1T/Y8PC66
         CzGE/4btsQhCicKOEKv78AucIYDHl8HbezNztDhWrsZE7VRtE6v2jMSTv8y/XOAuwrHU
         vXUVmHNAMgo+UoJABYC6pU1Oettyl74Vrpt2XAPw1etvVONqZjdm0jBQ1nDaT1pS3vC9
         OQBQ==
X-Forwarded-Encrypted: i=1; AL+hErECZaOX9kOSX6N/qXNytz+RdaypfMOSeiq3AL9pHaTci0btdWifGBJEPyXJlbQ5DW4GhA52vnvcOBvVMsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx/mVbl/OWTSstzJ04+3pwmMQvspiAp1nKXiyeADUlRorigbQU
	kxW8VV8adxuW5Hu31dlv8rqGrgTQIcM5RfbMmeuoPjkDeX3ttX152tgGlJgfpx3dvNs=
X-Gm-Gg: AZFdTZdv0yrNdLFgjIPhxL9WtGnval7UdB6Hg9P9EZGmEcp+YTSh5MFYuBB9wskPBZ+
	aAnufdQqzaruQ1+MZ9aDIQgGfCYwXBtyVKjBiu3pizDvOsrOX7vPMsg/LW0g+jF/agLWCKyfMbu
	Mtc6pmkPH7LJKor/HubYmoXKl6yccSVCjOZugR4T7HwF4xGFcO4CF2DBtg7Btc8QHbUmIeKS9S2
	61laOkbUSGxGI45gsLqWP/q9iaoKzV80p81ay3r02O6uS52fZ+Qo++czau2DlpoYyhQqstKX+QH
	3B71PEBfdHEzD5LRK+dIvOouDejbH/5s3LrTkWxQanL05ZXw3CgAjn3eT2uLVRxfoqR/BAIebFL
	ruWS2N4EoQ0J1v3LES662tp5XRz6SuCdZbB8uZWF6qQSDkW+PFXrwmuZt9stmGGzzKbAfPAMM6z
	4nlIcejWvFnd7E9PhfUM7ki3dczajKDlhhMsNtJEDQ853T0GdBChS36T3pNPV962hDRhUUziWDj
	BBKqDU2+ULjQXSNGkydjybYXm7FZgI31Yl99TGs/7pTzzJwezeYrt5rlj28Ww4hB+vuWyKphms8
	oNt5FOW1RzJShuQgwCn7b4AnAsTWdGDg1MROEPywNMTnWdWwIirzmYTDiUwU/eoQqs6+1ADTtSG
	MRKGpJ+AAfdgeug8jNT/uxPclBQUGX2lVEPUKoA==
X-Received: by 2002:a05:600c:1989:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bda5ee383bmr50399465e9.1.1797614312556;
        Fri, 18 Dec 2026 09:18:32 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm10541543f8f.6.2026.12.18.09.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:18:31 -0800 (PST)
Date: Fri, 18 Dec 2026 18:18:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: michielvanbeers@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
Message-ID: <ayVpQGGG2SibpSlD@monoceros>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com>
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
	protocol="application/pgp-signature"; boundary="5evzia5wwgdzzyt6"
Content-Disposition: inline
In-Reply-To: <20261218-max17135-v3-2-812e15abee9d@gmail.com>


--5evzia5wwgdzzyt6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
MIME-Version: 1.0

Hello
On Fri, Dec 18, 2026 at 11:22:04AM +0100, Michiel van Beers via B4 Relay wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. You only need
of_device_id in your driver and <linux/i2c.h> already gives you that.
So there is no need for a replacement.
I wonder what made you add that in v3, v2 was ok in that regard. I
didn't spot a reason in the cover letter and the review thread for v2.

Best regards
Uwe

--5evzia5wwgdzzyt6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslauAACgkQj4D7WH0S
/k4czQf/X13U6ff8XeCHJu/LYfUnLodRA2reBvWWK9YCTYFUeUUcUqYUsINGW7Au
RB7ilAbOEYu+F64uzVxUBkxs4+ZeOermGZVQOxcIBnrqXmOuQkcGL8iO5Y65gb1L
eWV6NYMvEkBf3M2IlZVOfefo+A3xGJ/TqKLntz8Xm923Xj5g0g55zl5ZqxBW1MnY
VVanhlsKxVoXbATNFLDZsdxY797oemxzIQbkKuhbvEU5h96Iuk5f5NEfCd5pe3iL
JHzri5W+H/5y30z2SlJ2TYAHOf+p8jQS9okF7wRq+H/gCvV+IVW7rv850dcu1RSO
BXrRZ/gXodwwACYe2gBLTBaBGosRJA==
=3JmL
-----END PGP SIGNATURE-----

--5evzia5wwgdzzyt6--
