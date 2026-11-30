Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050939;
	b=V0hd+5wKO/3i4f3I+jLkgeCmV2vhocXaxK1I/JnjkcbnTjv+GQ8bqBFk1Jfj3wJMeQgy
	 GuvuJX85fO9A4KKXIupw0clAF4IFfXkd+6VuZJ0njChA8maMI1kGlDIJTHsbMhT9ZKQwb
	 2qDpfG6L42taDruBub6WWxoMenKZLHbVyPuWAGU4+g6JqWy0aaeFgLca3Coe5FKotl/sB
	 lrLAyooLCEMwjxNB8Qi6CLtYGlDyl6T33EY7Zv13cVIUPOZLZVkorjeZwnsHrMjjlv20H
	 tYWUOL1kKPxEWFL7O9TRfHwZiJswD9uARFjVLAnPY+veN3vcVOjEngqMRj4VAfsCKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=o40Kvmv05C9/25s/wk2F1k9MiMQdDZzMRSCYa4zw5aU=;
	b=R9IOgjnfFQcMhweqVbvruvLyfzmWJP7sR9ES3SF0eeUJXZQk/++Fd0Y5cD9KPQ5AZpb1
	 fehHkSw5nXjEdDJdd3vKLY17RqhDFW1xv1K8vddJY7McXJss8pKLhBFQkxJYIdRu7/AZv
	 CE9YSunISinOVMDEwmTSfS+jB0BXnY7iAwBOWmAozqF6GSjRwwiWY2eirjW6k+PMK24vi
	 6qDcn1YkxiizX8igfAZhixa3Ob5RxQOKeVPffv4WE2+OPIcSj4Hwju2ozDJV4gzy117Tm
	 zv1BgJ2KF1UwHpN8eXawQylxkyRqQZzmwnLyZ865ogyf1JcAXZiUNhic1b9nG4+Y0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B9XRxM/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD52606A31C;
	Mon, 30 Nov 2026 15:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9XRxM/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9131F00897;
	Mon, 30 Nov 2026 15:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050938;
	bh=o40Kvmv05C9/25s/wk2F1k9MiMQdDZzMRSCYa4zw5aU=;
	h=Date:From:To:Cc:Subject;
	b=B9XRxM/xtB297a3Frj77DhxPYF23a2LnXPNLPUXp1cTZwz4Sr/FhMl4zjjJ5o1ODS
	 nFUmwEU0RO4e2DA6libQ8BlRo70m9qkWt2EQV8IhILCApzfnV2uUERH7YQz7jC0sAc
	 aHdIQI0Mf9cyhi+6EgIrgdjilQQVrm23JwGIcjVlvD4Tz/OXcdNl5YKV04j8i5FJCm
	 ezDRR7qHNb2TOVWeK/otig/HyeJ+yMoVOC0BQWyMlYK1N++4ygsqpcU2wwO+l3X5jX
	 h7LJAz5I6tGY3pOyVA9e1bESXJpx/kplfdzNF4aJXo+WWaitNMMpcBjU7FplBNcgce
	 yKEHS9QRlImKg==
Date: Mon, 30 Nov 2026 15:02:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the block tree
Message-ID: <aw2P96WO6h2OxKj7@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Zi+DHQUWKGn6/SwA"
Content-Disposition: inline


--Zi+DHQUWKGn6/SwA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  a4e944437cc9c ("mtip32xx: abort commands in flight on surprise removal")
  6e6abd40417af ("mtip32xx: don't mark the disk dead in the irq handler")

are missing a Signed-off-by from their authors

--Zi+DHQUWKGn6/SwA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNj/YACgkQJNaLcl1U
h9Dxwgf/TsqGrVG0V+tDNjvp5h0Exz2I1r4yaDbAvoWydO55cURMM/naGBdxACHS
+8ygu0dxxNVzJ31cd4gtB3uF50DR5EhTq8UaNgwNorJMUNjcQfcXyi7f92xFKUt4
zKwxLMmK6iYZKs+cLA8OodwoNI/kGy5F0PTnFLwL4iBojC6jQduUAAC2B3uj8tZP
YI8UlMR3MC4S3J29yV0tXn2hOwhLJiw83XIIUvQp1B3r22BOGngXjd1O7n0wFW5G
ZW3Md9u/ZMfXLMiO7WUn+4DWCHLiZfWov/1hgMDVGovf1/Z7nZN8m+b9N9Mnwf5G
IW7wU0EutUNEK12PMeE+KVhzLy5PAw==
=3b7e
-----END PGP SIGNATURE-----

--Zi+DHQUWKGn6/SwA--
