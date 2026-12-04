Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372928;
	b=lXIxk7/aGpMokPoSMYnyTJoQ/ByJLyBRJBLQruYaydpH0Br0eMptQcj4DaGijqLeNxcE
	 pnZxP9w12wd/J2YINstHbx9eIP3Cap7tdxEVxn1kJDvixhoN4LO/6kX74l7YTXTZfm+xi
	 HlLYOJZ1BR3vtsLhYtKings2R2IJfR3JwGdenRq3JgvG5GjOqeRw56tOV8yZhOJ/ItW9N
	 HOVjoQLU0AQ84716dombmF7wua9Z7S0Ws0DRUZQXe3WZ9wOtDK64RMnI9P3JbTud5XBjG
	 DVWLyYscBxX29loYCuuVr9xjSuxd1NETwXAhW4ENliZeaiDfOZXZbCx2Kz2KWntIgVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
	b=pAXO5JSzqERg8F8JEIL1xkTrnumJW3BrxsLt092yw19a6+fw/ktPJPIfnxlS7U5440ot
	 voOwz/nu2UCFlTEncv82sqBu0IGA9U4laKrg/UiF94axlSdq5+nqTFZcALdd4b0SRDMm7
	 qgK4ZwK2Bozfe7UP/LR46JjcWqp8gNR6B0Canzs6hk02r+4bs/w9Q2NVeg1J/OmOoyYtS
	 vKPheiTgZrPApEOxccGdPxBoi58k7ZSGBEUzcKsK+eAXTEl1meldmdRgTK36hJt16L2Ia
	 ES0tM9oEi/hRIOMJqXHTbP5B1HM/faNw811EaFAa9Xxa3xML5IgIBTvMl8lIGU9OFYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XiPEUWLW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C04606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XiPEUWLW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so426237f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372926; x=1796977726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
        b=XiPEUWLWsmTGvkaxU/5ybtkwgW2Ml/SVOy3CZHqwXTA6m6g+AeOq4GK9GlQr08Vqri
         xTvaQkScrQnx0IMNhflZyY5WNmTKI2uthuaml7OfuV2ERfbS6ReqWGWTHhKsMMacnXlv
         G41TPHOMH2eOynh12CH71SH1em9PUf08Tcdzdf9Nxc144lIqOct+zvL3sGEhwXC69pp3
         i4eikEzjN6JnFU2AMVGy2PQ31YwbzWTS5gq1UuxvskwuI8ldR1ibTinHQpVW3rVxyaly
         0A5rvkH+TXJaIHCJruENyqPaGfElhM0ZoQupY5k8QOpnmOhYeTnQg2ZcMqwswjoSRCF0
         kKjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372926; x=1796977726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
        b=ml913CRyVW+EEyJVLVl0PMxhW9gUF/+QEWt3wZIIXvlLwyPCGsmqYFDyLqyuOWJKxw
         r9fm60HOJbNFCAsSjVUVJXroCjUDT98n8B4Lwh19Di/DnvZWwLtB7vG8lMcxV/BAaHPi
         85cZ9igAXOLO8eaSZ5zzP2YtV7wzXQJk/VvpGDtKGb4ySGal81W4TdJ3saKRfq9NPpcF
         cvH96pdTdYUakKxa+UeWhc4tI7twLw8aI/mX9sVK7Ah4I/s+3OqhHHJ3UkL230ppjELq
         RPBwSPqUD0+3m9LvWUNOUFM3E5eKjU6ccZ0DPfegDVoO0mlmsV1F9TUOa0MpInkFf8wm
         2R3A==
X-Forwarded-Encrypted: i=1; AL+hErEd+Q/PXIX7q6iW30J9rFH78PcExqzzPlcp0cvPxtv04WCSTufuct0O/AYNZ9Latbed/zcxsbUAkdHYMFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GFid5upuTYuzBRjbhTdmhjvCMKX7SgEowTkfpX77CGrX9W6Ry
	YlntchGT3eNSAhhz+5dLUQmuPpwQvJR+CYGNBDvAIisDJ6TwqVSmltxjtmZB9RPhqoc=
X-Gm-Gg: AZFdTZesRlBxhSEMxifHGUpCSgVnfBawFmbo/R8Kb/kUL45f1mM+hbeUuszcfw6Sz7W
	ah+neI9keQVWCM8F5Ga6CgH7NJ27WFMiabJkrupqR8WdPY0XWS+WSaSomlfsBfLCCVUocWNW9ah
	Qg4xwJTqymj8Wf4ChCghUdsCeGsMV+IJeJi5wk08hBhrqVxJSrYbQ+3PxV7HBd8iaFcIbbeOABC
	bEiC0qD+1DjsSt8ix6bpD690dJLmKTcd2IU6mmWAgt9NqleRWvEVavuauE4/ujMBO4IO20owP2l
	r90Hn2nREmJG9ajoB72+Dct8/H/J5GEAmAngLwFJRkBS5/kRXto9aPeoZA6bXyMN6xFIktMpjKd
	tl8t8/g40BtLCg2kmx21Bb4Y5D7rFxCVt8oRiVcnuRZVFt+JohO12y7auI1CDcubFHrKGSgGwDP
	XeQAW/yk9GYpMyZBkyrFl4NhQpA5MnXuebibPnlH4ZzXZ1LqNQg0njLpK0xScRDXVbMUyo0nu3z
	l6tJZnR5/F0VwBe3Id02Qa1Qk1FyPDnyaKts/PJITICzuTo+qOBXv7EZzr2MoM1vsXzkCZp9DjB
	IAxeCTzXBiNgkM7BCQ4w9l6gcrKtujv4l8+YXCY4BZN98xt2gvYhtSU/HoQsDF5dRJ3CFapq/0z
	dK+Ktf8kLybjiBJ8=
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr19733765e9.11.1796372926388;
        Fri, 04 Dec 2026 00:28:46 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeb6c765csm23827755e9.3.2026.12.04.00.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:28:45 -0800 (PST)
Date: Fri, 4 Dec 2026 09:28:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Message-ID: <axJ5gq7-PglzWdlc@monoceros>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
 <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>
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
	protocol="application/pgp-signature"; boundary="a5m2uo5dmo6ilssu"
Content-Disposition: inline
In-Reply-To: <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>


--a5m2uo5dmo6ilssu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 10:07:02AM +0800, lianfeng.ouyang wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> that I work on to delete.
<linux/platform_device.h> already gives you of_device_id, so you should
be able to just drop the former.

Best regards
Uwe

--a5m2uo5dmo6ilssu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSebkACgkQj4D7WH0S
/k5e9Qf8CUkhAsl5soaPWc8L5vwYZYVHjEliSZ2aGAL1gI8IIdThP4ZTjIpBf4/3
meEPaMytCiedFO4F8+bb8WLx8+Iu5YZBnnA1mhdehudXY0Wgy49f6xX0ALoJSMGv
JbMPny4XJNaisH9g1wYH4xLGKg33+YSfxCaEO13XhnfIzwO8rNzrXqOLuUfflmBv
s32AdONjXzKyBi6leanpdl8raV/ovXqlF6u42brLnBFuF3O2THWvwGosUXATGMwK
JZ6Z2Bzkw+KVzOsx/eoHULXb5Uj3VR8pV9My3Hu4GskZKRT4IBVIjHYbRt4YaoYY
0626rRccVC7fqUi0fldU2QtpPebDyA==
=BUh2
-----END PGP SIGNATURE-----

--a5m2uo5dmo6ilssu--
