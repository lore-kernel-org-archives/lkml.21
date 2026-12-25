Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203985;
	b=34i8F4L47ILkROcpppEAi9cef1hjwdkPp4NuciYuJroOBv9N7wh6lJsS/USOloNO7gK7
	 VOLz5Jdwm+wClJma5hXxPIdSfUchyESWSd/PqdRAOPM04NwDHMeSRoToqSBlz4lgy7/cQ
	 T0FzKHTwwGfZzvAzUoDoB+QcjaBaMBPfwZjZB2lMFrTqHjdYRub7vC9iVm2oRynWNV2ii
	 ApJ658vZFLU94S+q9WCI3OnA2A586UoLc+NT98jbR+voU0ArUwJN83z+DCgL3vjZP3ERr
	 fotgbXA6siUW4T350QZO9Nwv77vnK9s3fHbjSqtlApZt9GZdxYaKilYobjLC/9iIT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
	b=B4cwMG9Ac8/KXHdIxmLpOMb223z4cQChNvWAUe+VC0Yzl2G/Yww00PjlDDwm9c97sBCI
	 qXhILFGr7VNUaLftM/DskyLZrnsXa9oHsdeN7/rfgAhj/Gi/tgGK/BTlFTG6gsrzKfPZ3
	 s7aN96e7mCqYMPOpr10golntGtnOEXs4PaBcxzwl793y8oC9zeR9HbwSUMnusbmU7cv2H
	 /fAPc5/l5eNZrHxzZ4iIZvPGtZVDsFpmNfinhk+RwKaVFKNGgKhXXE9rGR5oEiLFb1zvd
	 4CzXR9pmP1pJaddI6BrNG0r3FOK7F1Wq/eF0D+IKgKAVeaWvN+KuHN+L3O7Ra2oR4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GF+5XfLZ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A977606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A977606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GF+5XfLZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f14dee8137so928570f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798203981; x=1798808781; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
        b=GF+5XfLZgU1hL2iEtsHnAiewy1bvTm6EIYjP6Fz8ol9zC+47SndgbGtW1kBt2q7U9k
         pxqJAQuHVl9KkKRKciw09ma/2iHo+Sc7NuziDQAJTC9tiSqZ6gXr5TRJSVgCDv9Q6BIs
         SeiB8UhABzDa9LuIhWc5V9c0zepYV/tAgi2GNptnG5fXoku5SLuGVDtxiymtwdjXFvUG
         SdquTpRG1onexShGsfB885rSy3p6+O+i08DcN3C/5edxT9MBya6sdFvG2JEBhpht3G/j
         boWJOZ/XNtVAPGKntixhzmVYRHzMNkeTt4Gra273aBE5y0BeEqYeQjmA4Bdl+9TVovZm
         qYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203981; x=1798808781;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
        b=a/zQBpexJGJJOvDC+ssfQR7+Qt+cKL9802Xu09FhV27uoaToz0oCaVyPKx6WebQLOm
         y10Jgquj4KPzb8x/YwiIuSqrxNF57aA5qJv3hakgvqsqFb1VTyctDP5OCrZyPJOU7ebg
         PKevUssoIS2iPP8JyxXs2dhNxBfgA/V7/D4Dy7EQsFUsEdf3DrV+zJ1qmvQ26SrrnGjO
         dvxmihzGVdPY9waU7YD/vG4QH+EL7RYqC8/xLDfovtwtfgzf13sJQmGI5tT1wVaxNeCX
         xODDuMrTwREHESgdU+cWvE2kGZA9nEfuIxOmIhaCAQgjnf0ELyAl9ffQJK6PNFq0/dka
         iiow==
X-Forwarded-Encrypted: i=1; AL+hErFA7DxNOQqsm8efXd7UahOMm97ohcA+nqHHWxx/JZg9D2+/ninst9cEd+v08Vas6I8xtjquvoWYnXMwKNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSduIpjGZOo8o3mYtSQ61zP6NUa9WgMxjh/kTB8ARvudFSSXCO
	EGw7dRy9MStrbYXuuVJnizvDeaZDe7ZAskJNWQOPwnc6RjCpMB9krb5XRm79yhEOb/Y=
X-Gm-Gg: AZFdTZcfjh0zMpXIRoUdLy7GOlyuRn6WC5KgoV7W2RJcs59AaTle7nzW0uRRbn5KUse
	HF4lMORCIkVCHE7CPjN5q5txv8zvQUoYhVYA5BP3NucACpfXy2aSjLYPLZylRaYQxXQkgMx3d7D
	QWm6/pGkMgh2MD5l2lZ17OMH9iCjbe7g6y6s5sJsJi/oVkOIrXSoPqovuuTH0hiZo5LU9lg94/+
	8lk5/pcfWyFdnVVYHbgQi8/Zh6wLtJ3s0mhOvNh0nQVwmfFYmrnNXhRTXMBPV78nX5bYS+tgqhw
	nFgxPaKXP86XCHXsHkrxn25/oXaveh3XCfobquijUXVLHKENIQ8IqsMAwIGVVCifq1+1sa77WAn
	5VUgGyDp6ksCgqqXUTGX31Re8d0rbeGUxhN+XqVZIqfWh3KL7CBKdnxkgXuL81wZs7ESex6hsLz
	g0Ywto+GsvISgrF06Oua44D52hzLVaSXyXF87wZfZOIvbwPvaJOBlCSQwRqHbUhOlTurZDj7GEQ
	soWxCQMIiWlWXWdhBnBVy/j+Rb4ZPGkYePNdbAgux6fVhy6m0+uwO/F2x3lnW7schKsYDSyr6h1
	Ybnx7arvJ0XrC3HZlR8x+zttQnNHqr3fVH76VzGLzXiGC8fEKnGpNEU=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr193196975e9.11.1798203981139;
        Fri, 25 Dec 2026 05:06:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm423057925e9.8.2026.12.25.05.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:06:20 -0800 (PST)
Date: Fri, 25 Dec 2026 14:06:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Eric Anholt <eric@anholt.net>, Stefan Wahren <wahrenst@gmx.net>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <ay5oircIf0RCLGqV@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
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
	protocol="application/pgp-signature"; boundary="a5rkli6i5r6sfyam"
Content-Disposition: inline
In-Reply-To: <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>


--a5rkli6i5r6sfyam
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello,

On Mon, Aug 10, 2026 at 01:46:34PM +0200, Gregor Herburger wrote:
> The bcm2712 found on the Raspberry Pi 5 is available in the d Stepping
> and in a c Stepping. There are two separate dts files. The
> bcm2712-rpi-5-b.dts for the c Stepping and the bcm2712-d-rpi-5-b.dts for
> the d Stepping. The d stepping does not set its own compatible/model
> string but uses "raspberrypi,5-model-b" through its include.
>=20
> These two steppings are not compatible. Booting with the wrong dtb file
> causes a crash at boot.
>=20
> Add a compatibles string "raspberrypi,5-model-b-d0" together with a
> "bcm2712-d0" string to allow us to distinguish between those two
> steppings.
>=20
> Fixes: 44839e2ac8ec ("arm64: dts: broadcom: Add DT for D-step version of =
BCM2712")
> Signed-off-by: Gregor Herburger <gregor.herburger@linutronix.de>

This patch became v7.4-rc1~162^2~19^2~7 =3D ef76568f5191 ("arm64: dts:
broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
7.3.x (as v7.3.6~2456 =3D e5038c8f5007 ("arm64: dts: broadcom:
bcm2712-d-rpi-5-b: add compatible"))

With the new compatible string my rpi5 fails to boot, the bootrom emits:

	...
	115.27 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
	115.28 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
	115.88 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm=
2712

and then restarts, yielding a bootloop :-\

Patching the dtb to use brcm,bcm2712 again makes the machine boot again.

#regzbot introduced: ef76568f5191

(Not sure if I'm supposed to also tell regzbot about e5038c8f5007??)

Best regards
Uwe

--a5rkli6i5r6sfyam
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsuakIACgkQj4D7WH0S
/k7COQf/XoE2Nc6RQWd43HATcXr9DMVkx3qJyKmKjtYM1uEE2owbPONUFWb6PUQD
la6DGDLe1edkbAmKFvTkCkn/PDjBhwAG8fP8PwjINrGQAggDFMpoG5AmFFKaHta9
h0ZiKrWHxFV2aN9JQ9MCscQNKVge4euFzRQv7dXr3ZJvPmpjaE9T9w5VgoF438jL
S/qp9PXE8zvlLefecoCHhaMlB5UWEoNUvwYcEO6e+B2neMQtCxD2VG4k8zMiW+g+
Is/cXAstiH8JCoTqwwoJOY1qhgaSnOw0kV21Ap7ZZIPpEhvOZFh66qFg6R+AUIlS
ocv7PnP8a+Q9ql8CH0YyLfze5PuvJQ==
=beIZ
-----END PGP SIGNATURE-----

--a5rkli6i5r6sfyam--
