Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647839;
	b=nScaNqzn+4adOmwnbybtgS81daRf3KKh4hRnsM+aJULQiYJBZgwPItDPCd1MnRg2Ar4H
	 yaitLqLcHe9pgTMVtvaFYm33fVn2+Yd71D8tXhDnaNPpBOdJ3RlnIZUuciqN2vRWl53Xv
	 O17TQvsagaA0i41YB+Gjt4jhkOQbRLxXPiv/4daI89PvD+jbABcaa5wia0llmzhdCaLuw
	 zqmlKI5gVR0P99QEA207JNWw7eq2B3lG0PXapZn4CSwfjOIg7dyGS8XJALew01o7MvXp4
	 O1rFGQOY30L6PbMo47srftvZhFat/yojyZJZgNNhXThd5QFV+xUuv4c794Dk4p3qj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=twBBBtvB7V7sZ4Gf8mAF84YEwV7EFvGWMS8NO77B/0g=;
	b=ejjMdFPyoIonUXSDxiUJ35/dLvWqj6EvKtw0CRMOD/t2D6/K6ktKXb/FiI3i0wF8gPuP
	 Bhqli/pyQos0sd6JpVurnroT1w7P3fjRT+Ap8gEIFh3WDyjkDvGfYiDHLoXTMwZab0c4P
	 TEojL8VV+3T1iST9pAkena3w08OvFSaD7htyuop68xM5IJTcimeVXTaectncvYRJYIvNT
	 Rhzc75eSNZUjtIqvRMjFWzMAlBKK/V0elmajKkUrNMwT9OQEDYiQBnjtjRR1iSFu108n8
	 AEWNMpQgwBqjdsOdG2JlxJct0PKdUrMXytfn0e693WRoeFChk/6eguTMdSSOOEdVV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJhyAr6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCBB606A31D;
	Mon,  7 Dec 2026 12:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJhyAr6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C69A1F0093B;
	Mon,  7 Dec 2026 12:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647839;
	bh=twBBBtvB7V7sZ4Gf8mAF84YEwV7EFvGWMS8NO77B/0g=;
	h=Date:From:To:Cc:Subject;
	b=gJhyAr6TrYheWmEI7uPbGSnVuamiEoJ2WgSU+faOmBzNKkmXNsjSdzU4moh0zJ9eD
	 DREcWP6poQvbJqQQxkhRKMci1tgTrYiv6v54daR/TZW8ObEdocbmFpPz+4ifexoXoq
	 UXSaoi1AGn0g0eg/5eg4qpYwjOsbZ4mPGx/jGphA5QEJQY0dA4qu+h4Yd0rDk85cWY
	 DQtvd2HtN7rUb+/e9E4I7nt1CXh8LoV55aknZtg1PaShMYSV9pdpLGCzeD62kqqtGn
	 XOFWvQ5FogNcfpOWFtwRrHEkjLh5s50hBqseXBl+lDtaZYoNuizlGKCLaPRqgMpxMk
	 KdsDPH0Y2oX7g==
Date: Mon, 7 Dec 2026 12:50:36 +0000
From: Mark Brown <broonie@kernel.org>
To: Rob Clark <robdclark@gmail.com>, Sean Paul <seanpaul@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the drm-msm tree
Message-ID: <axarnAcB6ke8299i@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="ybNVGHuT3xIIMz2n"
Content-Disposition: inline


--ybNVGHuT3xIIMz2n
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  d0fa875da6215 ("drm/msm/dp: validate modes against the trained link, not the sink's claim")

Fixes tag

  Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support"

has these problem(s):

  - Subject has leading but no trailing parentheses

--ybNVGHuT3xIIMz2n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWq5sACgkQJNaLcl1U
h9AE0Qf6Aj2cqOKVA+6WqPZDBSMYrrtXemNW04HhSQJWJT2fFbhgqVgowli0Z1CT
lw8OvWyqRwBkwt04GBFJ8SCmAtnxcFvox370pD+0dpIubjMz5l9fyygnIvVHpbLc
14DgbX2dqqjYPw0YMRyvfmjo1T7G48Rk8MLB6yAuQVlDpDhWJbQQI3THqHlWLeUN
rl8NX9EfoYodvCxN6NhQ484sGOMpmmuH7SDBC3JJFBQBcmgy0mkcyrN8STr6oN09
CZjc3Ts0JC+xNbiYL0wt5tYPYskJa/drtFLFmOTsSScZdJO4mZKph7VFtVEkbpLI
xo06CNhQcSuSQxSRNXXv4BYo5nBXzg==
=OzcM
-----END PGP SIGNATURE-----

--ybNVGHuT3xIIMz2n--
