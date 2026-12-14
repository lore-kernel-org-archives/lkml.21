Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255557;
	b=ThP9dkou7fHA41M3COmQ50lx/Bihvvpw5rXcXk9D6fzKIEAKGMkd1EHXhvTD2Wy2/DFc
	 qUEIlmVOGUavACElXgF8Hw4hbjsiQ7ucf7OWuI2lTpe5jTZBecDYp9yF9DHippsdOVy0L
	 T2aYQvvj+IUKoIZSikF0Eek0zhJhbWSsqMxhZexYIqWRiiFEbottsgQR9Py1FjG5bNqd9
	 NRho8vNwTSHtuu9PUFIgJTyTo72jLw9lCpe8ynSp8Z5Y36HzrhOiY0H0w+a45t6i7yaFi
	 YWOIVotHTUz5LYlXZrHrGar586EcqUNRRPErxXKj2AcPmMnxeuLoGhstmNsfwy479Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255557;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Awn5CbCZQCf7afZ5Dlcam+C1YyMjB8tyqPcP9fR1Kwc=;
	b=S9cwmfvNx7udUck4yH/zDUrxaIl+PJbFRa17sDrsuBvMgRtMS3jibpdWmuuvk33dG0kC
	 q+uCfMFzi26mQUICFExZc24ScqZwHgZN3MsiTFLtyT6sPaHAecJjko3OakmYt5jHiKykH
	 pZAyoHr/fYTfVZ/Pveoz4gL/ruLtuXWH5bAl0jbCs36jBMGgl/I4JOb5q4mzLzg+JeEmR
	 Z5J9IunzLGD/bnDRLrsTuLnMQYBzAV5HypvYE8icNefYhi9KiVYYC19Mu8mdtiV/JxuOQ
	 T1yqRfa96NRtxzAHyloNK8hbaGgxH2gRVjtBYe4i6OxZglCsaoQqTdjEWz/P7gdajLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR3esD12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD79B606A31D;
	Mon, 14 Dec 2026 13:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR3esD12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E09B1F00936;
	Mon, 14 Dec 2026 13:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255557;
	bh=Awn5CbCZQCf7afZ5Dlcam+C1YyMjB8tyqPcP9fR1Kwc=;
	h=Date:From:To:Cc:Subject;
	b=DR3esD12e7WCcioiOIl3BWGq84EPaA6i7O5Bep4felqu8FTrHx7q4I4ul6Ge34jcR
	 fT+gRaTh/dGFCuJU2RV54m3YJCoSYyXbodgT/H8BU1ozCP5Jr2ee9yeIXCg9tQaDib
	 le3BvSP+1qRYsp6TLwhU6B4P56szORS5ZxtQZH6t6HPwbrakvPwRuPRzJxclvHYfLm
	 09Wze8E6Fb+U5YjaF+xynxwgMdHcHsYnknkA3reywOemJXTRtmp2u7lPfIe8W876Jz
	 e+h9SCv5fcvW6SNK6lqRr4nVyXzUEpCbT+SOSq4EoqC9awAZ9TAb9oSuo7LORxqq/I
	 mt4IjivQZEd+A==
Date: Mon, 14 Dec 2026 13:39:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the drm-tip tree
Message-ID: <ax_xgeFflRM-itiD@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="jv9iutYAcGc+tiXh"
Content-Disposition: inline


--jv9iutYAcGc+tiXh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  d0fa875da6215 ("drm/msm/dp: validate modes against the trained link, not the sink's claim")

Fixes tag

  Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support"

has these problem(s):

  - Subject has leading but no trailing parentheses

--jv9iutYAcGc+tiXh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8YEACgkQJNaLcl1U
h9DG2Qf7Bi/nPE2hXLj/qjJJg8GX02rl8PCbBc1uQwEeyeiSsAbeXB7jaYqjFLEb
GgHjcVJF4xh373gQf+J5wdTwfa9tBTVUyjfZym2yPTfNcYTHQEbYoUK7ar0nwmj7
ilV8C8zSOzniQla5q48XvShlrlp4oM1E2bspMxVg7nJi2ZrgJQoLB5T2OoAR29og
bsnBnP3MjhARqQyZgcPop2NJ1YJkO7Rq/IREgdzt6ZAdjZFIEmLYd5HXWgkxt2mG
6RZcVcTp3buXaTfDzrtCsNxPD3JaC9bdq2qRrizzLELPerPC3pvMH93Cx54xCSbG
Mn7P9rv6iTTRrfu7uv+2lYARO+Q3Rg==
=ysYN
-----END PGP SIGNATURE-----

--jv9iutYAcGc+tiXh--
