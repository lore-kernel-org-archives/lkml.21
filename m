Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343421;
	b=01CLR0GViqApYdtHww4JQC0IMPP+xeumbSeocT5M5qCkN1zWbyPQjS6tARo7Tqxm9SMd
	 dme5iGfWNfmQkWGmvDvP2bUqhWIYL1qR5BfyX0dZ2VBFPcgiDj7vCqTKZouSoOof6/Jh1
	 zxpWApKoxf2PWBVQDd0Y3RA7CBEpiY7qZabu4FaUIdaOCDZRujd10jf8FbRE3sUpBGGYJ
	 rxniGAVNuta17LZQhK/02yI3s0BUaKXGUDKuV5qynBPNuuBOG6r630t9KCSqTPHdsWQvG
	 iy+EiGMzPekD2j6tXWMQiy3/9OKaMTLVvgMvPD1YEIsoB8mAlbOPJkCEBGeVoYPRWNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=eHGvdrXc4h2wDRz/xOGlSrbAQVfe/tewuASTrKa4ljA=;
	b=gv394tSLmmzWDbCtNUM+eONkD8mR/JmYEjpFNpZ/8G3J/hfcexI/c9X2v9hSZpexTmqu
	 G54wvcVp4Las4IxR7cKnlL3qVUuA0I9bNyAtLa0Ky3T5TQajN/erJ91C1TphcpP3VDI94
	 oRq910SQsDzpVHpxjvHR32iAiAOeIy77ZuKhWLddp9wEhiabTyEY2Y1oNJY2bPRanrUOG
	 Egg2Qa3hbB00Avsh4ICWtyJcEW42JJ2t/ghgdA7Y9gGryb8wT1UWkamW0RYRJTQ2t5Az6
	 0E6V160n0aaKtHjG4RSocyvywBfnkOCgQDibLBEql1iDmWdXiVT43lO9ZjJofWBILEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKjTEk3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8105606A31D;
	Tue, 15 Dec 2026 14:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKjTEk3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6961F00936;
	Tue, 15 Dec 2026 14:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343421;
	bh=eHGvdrXc4h2wDRz/xOGlSrbAQVfe/tewuASTrKa4ljA=;
	h=Date:From:To:Cc:Subject;
	b=OKjTEk3WxQrTF4DzCbDt/gOpvmlt7+XT1doFAXGf7VgoULxMBb4QLP9VApTEaJn8W
	 Vr88J/7qNHpejctuvIX2Egx/EKSleooQZGY0HaFpWpFvnLZ7iKy4K4vU9+l/71jYJv
	 zHFnOe1p8bhxScJW1Uil6/2dFlysqFGUVihMGWvsySBuvgH93rLKMB8tjVnrlTo96L
	 KCeAqK7cXLXUQBI4a83k+Myw1wjgl6D24WcdsBtJZF2JZigWZD5ZK/UhkGpk6RFAjf
	 NATTzXYa2SKZgfwivM2M2TdRHuAK+BZVXNo4/AV+jOjR5Tc0SwAYNqhSwkiDakhRoB
	 tu5MKh4vunveg==
Date: Tue, 15 Dec 2026 14:03:38 +0000
From: Mark Brown <broonie@kernel.org>
To: Damien Le Moal <damien.lemoal@opensource.wdc.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the libata tree
Message-ID: <ayFIuq8jpylSL4qg@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Jma9LAF5vM5MLqI5"
Content-Disposition: inline


--Jma9LAF5vM5MLqI5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the libata tree, today's linux-next build
(arm multi_v7_defconfig) failed like this:

/tmp/next/build/arch/arm/mach-spear/spear1310.c:14:10: fatal error: linux/pata_arasan_cf_data.h: No such file or directory
   14 | #include <linux/pata_arasan_cf_data.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Caused by commit

   783ea2eff5331 (ata: pata_arasan_cf: delete include/linux/pata_arasan_cf_data.h)

I have used the tree from next-20261214 instead.

--Jma9LAF5vM5MLqI5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshSLkACgkQJNaLcl1U
h9DXjAf/ZY6o7cs3bEyP9Ea/tcb2HzZxgvB6Kj8sKyq1utBddkdC8Sveeb7CrD2j
EX6QgB1TexWP3A3RL9X0JX9nUfk4kr41NEC1iFan0BoLf+uYXalEnfp8CDdUVvhP
/D98SbdX05SGRlQpBdBuA3YMzUE29AZZnJt0wKxtyFBUdvdfvcNRsaJ5UeC613OW
NJA95EvzvakPbIMmJemhpAGlbS/F/mtL8EFPPG4dLgQy3Rm4AC3gbuqAbdOOJFR4
tUwRZUh8GYZj1E6G2+40w3QYEz5yfe8y1ilbACCVLx2qaWvyWt8EU1grz4vgrjhh
r4UCktFHMmWFWUMwQ+uvqVcKA+X3Rw==
=8Avp
-----END PGP SIGNATURE-----

--Jma9LAF5vM5MLqI5--
