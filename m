Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343194;
	b=YvgusG+yprmkCY4Ffzi2jlJBDTRGHTLvuo/X8nqWs0cpTR5g7f01bol/HyT984ETI8Du
	 53eBYHh72sJZECWO5DvZXdqfzY+H6HLRsZuqZW4ZeKpYU5Jg1DgOm59TMZL/MZoFNSsIa
	 CrgqK0lQTiiInkFW8NI+c5J+Kk1rlBw0tIUJtShNtSliRFsvsKsdAel9rwOtKowFjBMaZ
	 w+HtpxPkyy25rvimajqXIdqAoyy2DWKEb287Eicd0rYITaRJoQJmJjtuAPxrmPhlGOw37
	 sLw9Up1+SkMNWHHJ0MKAdq0eGScrvnVH63TL+0axgY/hH5DUNcg7OP7qhQuA9wkbP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=d5OZLgRWaMfDebOoLDu8PAUyV1gl+a5cA+4cLk3Q3JA=;
	b=rQs4z9nKLxoQXItqFIdNiCwstrqZwAGJie+br5X0ktDdlnStrIfS2W0k4xxphbPglAy9
	 Hvd9CyPR8dY9N7TfIwsKaI8rCrXlD51Kmk38DwVsHL2F2sI3i1Tmn5cY4D5B5/jHvi+Cx
	 uSiA1iN6xqSvgDfY0uchJAmgq7UOxJKcZRoZgoOb9Sjbuw7LmhtBxdciV6znCLbC+gduR
	 REoALXAj0gCYnMeH+xGwSXAVsNXs+/4LYvtMl6lOgkqEJsWMBwv23i2DIl2y8S/uCGJD0
	 gw0SVJzNLwjUJvEHprKJwIKEnxe7WdRZ+DdAsfH2Dr7qCuNr/FE0EOF201aumKNOr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFAtbEx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A582606A336;
	Tue, 15 Dec 2026 13:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFAtbEx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2421F01565;
	Tue, 15 Dec 2026 13:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343194;
	bh=d5OZLgRWaMfDebOoLDu8PAUyV1gl+a5cA+4cLk3Q3JA=;
	h=Date:From:To:Cc:Subject;
	b=SFAtbEx00X61ds5Kyg14g/7a+JFIGd427jp2RfM8onLe5t9IuCV+GoZy/FiFdI25y
	 WQISlgXcVA+nyFg0bDrHc+5GctUCgc8K5YOVmXxVWFGaMwiS6zDk3F4MhO/GeVG2Tm
	 DYQGIDb8smzu/0kE9yFdudL7k8k83DKfffnICe1hn5wCaHP+C4JlXaJWl7A0ffLLwV
	 ryXqh8qjRVY8GX+oV43ip3P5KjoG2muCpk106JhlaWsaKdGM3o1L3cmBguJsVZdKTk
	 Gq/cGNZ2UrKzkAPqLdr848I+qWkTjdMa8StBsSgStHAPTdHxdzLpHeyRdxcWIojRG3
	 Xnjs2+EHcYj+Q==
Date: Tue, 15 Dec 2026 13:59:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: linux-next: manual merge of the hwmon-staging tree with the broadcom
 tree
Message-ID: <ayFH1dWQUTwU6bVo@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Ploi785tdBGWk7gv"
Content-Disposition: inline


--Ploi785tdBGWk7gv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the hwmon-staging tree got a conflict in:

  Documentation/hwmon/index.rst

between commit:

  a2227d693bb80 ("hwmon: add Raspberry Pi PMIC driver")

=66rom the broadcom tree and commits:

  09fbe110e8581 ("hwmon: Add Razer PWM PC Fan Controller driver")
  1ab624bcd687f ("hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B")

=66rom the hwmon-staging tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc Documentation/hwmon/index.rst
index 6c8203bcb3996,99bd26660693c..0000000000000
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@@ -241,7 -244,8 +245,9 @@@ Hardware Monitoring Kernel Driver
     q54sj108a2
     qnap-mcu-hwmon
     raspberrypi-hwmon
 +   raspberrypi-pmic-hwmon
+    razer_pwm_pc_fan_controller
+    rtq2886b
     sbrmi
     sbtsi_temp
     sch5627

--Ploi785tdBGWk7gv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshR9UACgkQJNaLcl1U
h9AOcQf9ESZKHGNxF+kv21S8aVNiFcxn8218v5vGC6hg4ky7QAEJ6oAS312q9ITi
KCZBJ5rgqK1Sp5Y+dQoCOJlkaSNhOWq3kzsR+a34LyjgW8xz2fnKlY2B/CoMa0n/
zGf41uuj1ta47Z/t/bjaUoKp3zB4ymIIhAfJCFa6GOeA9Op6WM+oO95p12v92ETU
AlsRKrtlAO0t3//BCbUzdZMlww6JS7MS1ht7vlzpPZnDzr69hHFx2maoUE9QRkCI
ceMCR56UmYu9u+nlG/XolDw6++EZiZ+mvPqajMQKVxiMfj8hUX4jKnhbouXcQZvr
GAoas98i20QcTgIozGmZe+G8MeyB5w==
=6/Mh
-----END PGP SIGNATURE-----

--Ploi785tdBGWk7gv--
