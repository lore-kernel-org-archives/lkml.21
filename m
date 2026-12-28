Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436651;
	b=r1hQrjMIklSO/rX7+9Qx1/lf5uCTnFQvTt2cdJrAo1j6zd8GECRHxWPlci0CgcK072/K
	 Cb0GjbguSmXs9NvGkyI6rPlV4TPsJzDCrE4YR9urmXuWFsUik5KwXpTTcRDrCZJohVZr7
	 85AJh4TZ2eqcwANQchmpYUAze4OGH4DMPPh1XSy2Z7v6HBvt0m0sHb1kFemULbm4pc7v0
	 ZUfzEzMA4KdqoHxkCUnF5klmbgU14yHjvKNvgyA+ycGUBF3hkD9m6UYo+ydcoP08JnXON
	 tjlbRw84vFRfjRGpCm4/LFc/KqdSnYIHu4luUoOlUwNorC/Fi7vf/M5n/BZYk75osXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
	b=1Pqku1s3rAyxODdUq48EC6gyIYQ5o/Y0z5rRq1Le3XmuMjL1ojyxfQVRM4FkC5Yu/xzr
	 RjUNvexeaxImLA4vIu8wMhcpGuPwukvH8fbJ8OLHoZluUqtpS+P3XPWlaLUO1fzl7fycX
	 gAs5t1JryW1JzwQ4tRfkVu6hSkht6Y+RNgaZxJkV/7/VEHD4zoVsUYpxPb4rS9Yjs3Pke
	 caeg1TK43JLy8ji5/d3BPDPpVhVAKOpYMNDcn2sIHvW8Ewx+gZv4fHqzP0lwRYRRt8IWE
	 r+KU6alsBKwwBReCp4NlP+vMoJtifRnQYzfLZ3SSu5bijwoOI3zkadfJx1EpK0/GzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530AE606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so33458305e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798436649; x=1799041449; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=FAAO9kvwSmmRy+HiysMySblkJXI2zT13FEjhtPPphKwfjY0ZGjecDHSkLoDJGFz1jt
         iKVBxPeZj6I9C+LcrzoF4kMLpEQDJSI0Vxm/xfAkDtvbyXEH8sMvO/NXbi+XybMrMoHB
         z3UyIVyHaR4wkfoatzFIuwS2QB5Ff4estwICBSdZlUZh5N+nDkhlcYwmzANJ0EHv3FDU
         51ySuCNEMgOhET3+g6Y9bnTFq6niZ5UXceAS/tLrsDyNTSFJ7oEYIUjfYInEcBz7C5nW
         d6xK103Z/ZIiR/1Kul0KxLOuOOT6bEg8nTBSU2BFCLno4rBi5Tb5zjqBbYPlF8b+mLgV
         11VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436649; x=1799041449;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=KBQvK/xT6+A9ota3C2QV0NZ+aTO22+Ln8Oe+QtzdLgFfX9r4S3jTTLlDtW/TX49j2t
         JLUiZiOeCmNq39NO+ABKnm88ABxlf5DSpb+wCktGEhtmQCCBh4b8Mx+vI2i7U1HcNhWQ
         L1nV/MYgx6KMv4OfYGRCRlSeeEl+ySgPDvCQXdErGLbrAvmjoC3NUjdW+T+evAHJC867
         mPXtEZi4/GA0vrG7UxUq5PedGNka/z6pIhRzBtySLCiJnFzjJiPP/7lkz8dJIf+gS5m6
         iD3WzN+aKwkbQnthzZLt1tYcogSeUR3GxryV6eCtthJwicfB38lYKbRpv/vwfn6GR/1F
         QrCw==
X-Forwarded-Encrypted: i=1; AL+hErHxw+cj26OoFAaGibLOYJEAI3+E5Ia5/juiuuoVa9qhO1KzfWFrdQ/Jc587WYyLDaGetlAJfIGL2PpH8Mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrIOCBu8Nzpqrk0nyBtn1U2//u1oKhiWIJvTDfIL3RZghjSFOJ
	BIUDVTnDqKmBk65iRDGO13hKucd8kV110FV65lrrTgqQoqEN/ZIeXdQC/coQtFGM0YU=
X-Gm-Gg: AZFdTZc9+pDfaHSk8SQ1bSJXTGajhhRrPo+EZQAjYQlpJTwiTU+rt0cNevyx/c9EDAx
	uA2104bDED5Qd+Q/4GNwyxEjT/GFXyxFxKoRXiyiRc9GwI7gXx/DCr2lyGsWmEBSbaCdDoYuYOt
	8HDWTlLGc92+EfTVKiOc+Hp38Iq3LBJ70ZbJKoG5jwdqpVwK1sYI9/U5D3F2ARObpk31yM1zmZ6
	X34YcWT2rQEsMtAFZZ+wavjJg6k9xyOy6OpfdTNN61fWFO+IjurLpuSyEV+vmWHKyMz1l6WGAn3
	y/LW+ktLDyl9XMWpCOW76djCTk67nTbaS0RUy4XFOBDSGjelZ7L46jzP98vhmj99IKMGKfpUmiw
	0PjeynVsRmP6KMRd2TMA3MJjqJ4ix5Go2diHJ6DWQDVzu2Wge4MmHQXoGCcdx2RCA5xayCd2mgp
	2YIkUU8RjlAdDjrP9Iw937OfvuoBEESbk03HamTihWwlFSInhzHbSMpg77s4vOQhrJ8+wXPK0A/
	2ZFw3///E85bSGwDIZFJ0zXA5lpj0hUr4sJszGsjurth/YVKdTX4MIzYlS4/NXf0on9CGGMsM14
	ayWBMdec/rlnk75elW4XJcFHznQ+cQj+ZT/r+5XNzvO0NURrFbT+cJU2pBCqQcwPKs9d5WUVl7u
	7Cg==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr283015535e9.7.1798436648824;
        Sun, 27 Dec 2026 21:44:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm729276645e9.13.2026.12.27.21.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:44:06 -0800 (PST)
Date: Mon, 28 Dec 2026 06:44:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
Message-ID: <azH2NgXUourRcTli@monoceros>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>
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
	protocol="application/pgp-signature"; boundary="pqlaam6aovoztyod"
Content-Disposition: inline
In-Reply-To: <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>


--pqlaam6aovoztyod
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
MIME-Version: 1.0

Hello Johannes,

On Tue, Dec 22, 2026 at 11:42:36PM +0000, Johannes Schneider wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/serdev.h>

Please rely on <linux/serdev.h> to provide of_device_id and drop
inclusion of <linux/mod_devicetable.h>.

The latter pulls in several unneeded *_device_id and thus increases the
build dependencies and I work on removing it so appreciate if no new
users are added.

Best regards
Uwe

--pqlaam6aovoztyod
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsx9x8ACgkQj4D7WH0S
/k7xOgf/ekBHidrC/ELupf3uLJCnQI85wctKuLOUQiDO1ukjU7q1CtPGt2tCU1aO
z1is6kRuOwkgBSZgkS9yn4lJV3xr5Y81gDh9qruVG0LEYqB93TcjV6rLcj4vwbpv
I5THZvd+Uujwk1WjI/oQWRdAzoZG1yzA0hbjwSNykLU5G9cZKs8BTwieOxepueEt
VBrtvHqq+LTrvosJ6bL4S6Y6aivHGS2drFWs69DcxFtK7BLm/8wyVY7Ek836+J32
om1c9QXVl2g/n+rw7pkXbUW7fbFuHue8ug46DdCMJGhHc86nTuq9wxoaROcAmzW+
+Y7cw5JQ8bgjow1Jcrk0F8jWobswRQ==
=IZ7L
-----END PGP SIGNATURE-----

--pqlaam6aovoztyod--
