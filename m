Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334778;
	b=2PdEhvmkBsH/UIgHsOCryS+bHvgaPKz2W0rUvSVbcA8MgW/RJU6yiO9wOZsLTYysMi6c
	 GLvduLqQ7qYsG6edI2I5kggk7IZPLuL6TodzhSB6pQJl388rRujOsOl0m8XSuD0kIica5
	 xZ0TYUwTaYOEvnkk4GgcjUnDKvUnmZVo76/VH6GX+S1QuZCxZjdrv02UJLmDsXATw9/44
	 TlBOHPZZt0dpus8NkCmWA1ECU9KJ2jrT69Wt9uvf+07a+9uZVusNM99Xv1Sb9Xg4SeNF5
	 jkG35kD4DFhCC1F/zrWXwQRWDvxOI+mXoNLqQpoXGpRmtOwRP+QZaHSO34Kr6jRx11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
	b=E80Ia8GmWHILrRnrW4XP46Nys8YgvsZoZ1z90emniu37l5p+hz/R7M7EuAqrLPjISjdY
	 jAuOAyAgHLQMYjIzKDF3jkkhCt3fUA61UaCKNKdLp1Nrj2x3oxiN2qVkrJO+OWMYi7NdP
	 vSTSmuWWrU11CmT/GFK0K0gB7HTQIoYxehTNMir+rkifs12kfxucchKqFX36mHJvbjWu9
	 RBx50yFZ+lSaH0xLXH29rDHYbe0y7LQZ/OeWYgVk/4+eR5BJS5hxbybcRaccPbvY34Xr5
	 X4+VmlFniN+logCci5q71XihU2qjj2cQABY0CC0o7jhYJC23a6TECdT0oXyae858r4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AB3pPxMU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236BF606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AB3pPxMU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so28835255e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798334775; x=1798939575; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=AB3pPxMUPwNjGXEHVUjLqDkCfL3N+lCH2NEcwY/3GvYVdhlCPFxJdeuzA6mg5hLB3c
         Or9H0uibCX+NamOru90Rc1OAgJYQ7kutRRSw+psrRFon4z2cW222cwCcQyXbXqNr837O
         I/gwvcn85PoP2osB80/HkFRQcSr8k5BlAoRNczC1wkrAS7veugzS7/vjEtkf7FmNSXSD
         box7b8dXzfeqhE/tIg+hTKmShych1B2UnzIQmQN/XIe48j9z9KS8xH/QD/g3J4/HSyzC
         z9u1v+iNMhT20nG0mWvHoPrW/+mgkjLDW935uhljiHhsKfY7MFKJyefAE2r0lQqLiIfI
         XJeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334775; x=1798939575;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=GDGfNs5A/vqGsXP63iZmOZNUoNvIe9Q7+T8n63Gn4HyMxCRYz8XkCOwLZZIpROsJ4B
         5Ztt0ku9eJJS1pstj+HYYHx7jfFVcciopGDyXPtvcrv63d4bIj7OBvjpNiNr47Rv0KQR
         3CirGtyGwQbP35Q4YR8UeDWDZQ+44YDpMvT2VtY0Jh9LUe9cz3/OwYuhflmPWI9KEZA9
         ZDtX2mLPtkzEtZkbm58AW0SNvstZYL9NbGG1XmGjcpz45fAB9h+dJSn/KeFfextXhY2f
         bBfAs4fZbj0sV6PPhuqkfPqMk4DNbHVRAg+zY0XBdW/UL3KoEXPzMMvtsFhDWc2J5G8l
         OFNQ==
X-Forwarded-Encrypted: i=1; AL+hErFzfABg8a8B39RQTkCZnXoxdn0C0Fkel5vwetjOWg9a3KVWd0X5yVuclb4c37LpJDljchOBbh4pt9yhE5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRbHGaXQB+/X5PH5hnH+cUQyVlzUlQAz6u+FtiXmyt7gf22cy+
	JZor6O/qgrW5+ht7mqZnNIgNY8ntDhDrPJ5rQPok/UfMdzxjgm+YYQNJQopyQD1DQsY=
X-Gm-Gg: AZFdTZePOoSlqm6UCbdMiS6gfwVrYgc/fRqnOBBII5Xuh+m3tz7KBVgsyHcO4AvGE60
	e64ZbwIkXnGLznewCwUqvLsprB3MTAhYObTGbM6TPBipz7GgrBB3xBvJzlaUDliBk0NX8UCRBJL
	NDqb7z8Sc8ZlnCYjLzFZxKdmwc0p4Ey7fw6OVfKoZQL1i5Inz2eabv1Y1AzYYdAqGr5knaKATiU
	Wfpre++tNtexxTgO4kr2QyyOvBD6vfwVFlbIiG4Zc0Uc6i1LEwtXSTWgs96OsnzXvNIZO2nm2d0
	m8DEPYvKXJLDkEYgmgJmjUeVoG4BnyITIXRA45ht7qNISHGouBfC+RGeOGJzrDwyXbcYWI3a1uE
	+FV4FfoKMp2yaHQhUxwUBVN9ekJ9VfEbvbWfdcMJgN2ZJqCYw/TCwGtOjCiBjH/hIqKok0c53ry
	S2PaEmRTjlbNKE9SmM2m4z9Ikz/V97bI11OMraw50OBKlxHmvSD7xrISAnldpxDUMseyQ63qO4I
	6yHSj8/K8kEHsAcb3FixSKZzg080raRNmZBEHItWbcuGCaj35+T4Cy73NUiwTFWodqFW0x22J/0
	C3cO6+YRlB2Hzq5uhvUml0KDA47EIZJSeiiCWJitOkRWsHKu4EHjTM4M
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr248031195e9.11.1798334774942;
        Sat, 26 Dec 2026 17:26:14 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm52128977f8f.40.2026.12.26.17.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:26:13 -0800 (PST)
Date: Sun, 27 Dec 2026 02:26:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azBmJwDKBRqGDbs7@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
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
	protocol="application/pgp-signature"; boundary="cqtue2je4m4gjxsz"
Content-Disposition: inline
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>


--cqtue2je4m4gjxsz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?

While the documentation suggests this would work, it doesn't.

> Do you use U-Boot?

Nope.

> I don't have access to a RPi 5 D0 board, could you please test if adding the
> "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

# fdtget -t s /boot/firmware/bcm2712-d-rpi-5-b.dtb / compatible
raspberrypi,5-model-b-d0 brcm,bcm2712-d0 brcm,bcm2712

is good enough to make the machine boot again even after removing
os_check=0.

> I want to understand, why Gregor needs "arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible" to fix a crash during boot.

I guess the use case is U-Boot (or another boot loader different from
the rpi boot rom) then can refuse using a c stepping dtb on a d stepping
hardware and vice versa.

Best regards
Uwe

--cqtue2je4m4gjxsz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmswaS0ACgkQj4D7WH0S
/k6XUwf/RwmVXf6i/rSoP0ysM25BPOYfs+onFJiT3Jb+1FJe9p3BEJwT/K5AanDG
HJopUh+h+xKAVLkAvMGsrAFfJC08AbrqMHnYqNh68oSbXENZ8vIdxjquBrf9hBWl
zNWVEWAqWNtyLrJJyCE+UI7i3f3nG6xhLWxTLhgfJTFs1+ZwN9uD7Famw4OmV+o6
cNng8mY05yzsIwTk0nHBs08wucavXvnK446thNVEiTGXmjruLycbCPF5ZKZXhvEl
wkHErZp+fTn5aL0D8BAN0OdPA9b2RwA1sVykro41bt1mNTsndzbqsvrKbz3NevrZ
/yrWd0nVwV75SiZpWJcdFlMz0VuVhQ==
=IIWT
-----END PGP SIGNATURE-----

--cqtue2je4m4gjxsz--
