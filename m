Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991636;
	b=BeyLdnNE1LUK7jqH6Xc56YdiU7iTsgCcHwekVhbgz9IJBJgmugeWbAcNJWZNtnbenjLX
	 SO00DN1n5whwBNex6Xeb9dgf5CRTcUsvOlUn3wknokDz4NqsydH/UwXppkLmNvxhLQWcV
	 HH6h3dZ1cVWGpbGC8QMOF5IwZvJ7nj8ThRV+vb4R7mUHe6todRFYM5ng/zsPOVWdHlXiX
	 ZBTm6YSRQTY6VB8yknbJFiqV0MxhEn2psvIV4gT6mTsFpphacd5ZkleIWgEaXhABbGAS3
	 eBTJ/yB+O/pnCsk90oV70wNmGKnMGi+zrlNenUIrHWOEQe21uuqvUZf1PNlQvF4SVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991636;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=1QFFN+Ryr7gvOGwxhRrpMeP+GCn4YoB/hWkFh3hPiWU=;
	b=bMO6p+CLLJyF3faeBTD2CzssiosyXtv3QbJ6GT3pgPfXYYG84lzhRj1+dYzHLvn2Swyu
	 c6ir3Er2/FXnIpMqnmaWCojeRKhJ7UEuUtkci0qkkFhc13+zsRLFP+hkbVIjyDTe7U4Xu
	 nOzszpPbS2S7OJZ/eBvI+/iEJ3hvNL2072v1Q37O9UWkkFEvSRta6uS+cvjhNpiPG2ON7
	 DXzFy2lSSB2e2VwTc8meh9c9GJE0kfBCJ+dfA96is6MsRuYXonXyYORsC5EUriUO8wNa8
	 Cpj65BFUY76X648T5GEiMIpgcZM6oDKnAFGpuBj5PBRjljUHhiHwFAnkhMLVasFNGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doEkXdQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BED606A31A;
	Fri, 11 Dec 2026 12:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doEkXdQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E380C1F0092B;
	Fri, 11 Dec 2026 12:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991636;
	bh=1QFFN+Ryr7gvOGwxhRrpMeP+GCn4YoB/hWkFh3hPiWU=;
	h=Date:From:To:Cc:Subject;
	b=doEkXdQXlvx4aSQru7LXtS/lMlzNloAAfUNxpGtvyJGVM1MUAId0PaS8DPCujX9Fl
	 mhoYRNsj/ZTUu4whZjpvssmQvrXxiJQ3HFT43B+9oa9oEURdYtP0R/gdZhVJUgQn/F
	 ti+SISqyw2RKm4YLn3ddqaqVNzHdSbp37YePK/pSf/N1bImKo3haEKTXo1vrDLUiJb
	 +hP/UkI3qn4M+dUe/7yrXo7OdHUiCar8KdZETKBhZ9sKCs7g6tbrawNtXQkuhRCOL7
	 pnOMLyH9STeutLQ31RLPNByd/4BwY80RLR3b4HAHcaBoxYPvoDwZv+rP7zVkYKU3a3
	 IVUIR2cNlXlMg==
Date: Fri, 11 Dec 2026 12:20:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the watchdog-fixes tree
Message-ID: <axvqj0RbSsk9Qh9o@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="MRTweyAEcQZtRLtp"
Content-Disposition: inline


--MRTweyAEcQZtRLtp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  3ecc88fe847a0 ("watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume")

is missing a Signed-off-by from its committer

--MRTweyAEcQZtRLtp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb6o4ACgkQJNaLcl1U
h9AbBQf9FEQcf+Bg3xGEz7Xm9mlhuXHdC2NnYhSUnDeVD9MNpFy6dP8GP8yuN4LG
fXMNAqnBAnAxx8MX5mw1BI18kjanVhYcuZXrW7RLeS8/UvtDlmmEQqP7HwjokXCZ
Vhoj+Y6RyC9iB460xDeAe1A+hwcuCPExWbRVhqK18fT7wzwv97pbS2RDoTC30lbE
gk7nqpLj4KBa7ybqv2gqCudDgwxxrQ+B6ASdFoKcxj6gIkrQ+6BQXvmKxp/0Ho5z
0wSCrfdUJvKpbIl0GGeLmGqNCq1+ve3t2Y+3KOeN9UvtFeJnkmQtpZF9eHL2Umyw
G+xYR+bp4PIDq4kd6Ue9ZlMlalzDgQ==
=Potm
-----END PGP SIGNATURE-----

--MRTweyAEcQZtRLtp--
