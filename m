Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388701;
	b=FA2A7FlIbI15lsUmoz9NHTma6S78G6RNCOxQh282SYvzzi3FiLx5jngjLZw4Np992YFB
	 rCu4PrY6A5kOSxEdu56ipZHvoElMerfwHBv6GNB5uAb0/5jIMTjjbfYFyygm43stf2/iP
	 Wk+SgB77jEiotpEgmtUJeLFix9F4tSG3j3T+/XUBhgWkHqpLTwtfM96hm7ImU756NKRXw
	 HKlCyxwmqV3IupGaVNx5A/h4HHHULxjRf84o6zPlqJ7IanS3+cZyvOXlk9SBqDsuHvZRm
	 ster/zncbtosiVByhtnPbTuBDIWufyWbNvltSEy88ALCRMxenBPT+4tBXxMlZ2Sa10A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=vfiDGihD/YszUQcCADV+NmAfMeNYk1mXebC5Px+6A/8=;
	b=pk8aHrlJQQEeLiK+0iX72uCosruD8Pvs3HusTzGgw7lGLx6IYF/CNB58+3qmUZQXGemi
	 lWjbhaIKepQNVW0i5WOgrE29HKIcTHdfDMn4IhM5Gl8wP/Y0+KXsjooBTlwdeFYHqj/iA
	 lrHpe9QaFNSNpRIhu3FcNjcKA5YWX5XWcHUP8AIppVJqB3eLCM6meVwvSWmWFhAL1Dd/I
	 GQh8VqO9QRWztC7wIxPZvUdRiNBUFXQWXnhUeRyopAyeO20lPN9avlGPt0fFlR8NTlP9o
	 NeFXGopPRfeNk9bnKaqYwdeNyDjlLYa0VyQIag5shsjRlj9nROqD5x11UCChf3x2jsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLTPtHWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DC8606A338;
	Fri,  4 Dec 2026 12:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLTPtHWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D071F000CE;
	Fri,  4 Dec 2026 12:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388700;
	bh=vfiDGihD/YszUQcCADV+NmAfMeNYk1mXebC5Px+6A/8=;
	h=Date:From:To:Cc:Subject;
	b=KLTPtHWKHXOSPi/47P1v31Pyerp+k1khWEatCn1bmVmwMfPnEx68sLt4thL9snF7x
	 hW6VZ2OgU3RclQX+4v8Lay3hlfxFOQ/c9Rf9jEAmGjIWSWg0yDoLFdXUX3QNjPalpV
	 samihZ0G8HRe03CMGs6mZS4bqIkcCr1Ij8mu8cBxGEOPb2FHwq3/kNLayqc8u75IGL
	 vti03Y9l3NZmYerQ53MwLRYX05QiiFOshYbnGCb3m7ZMpeUzDrdFBLWjTWZ+iJ6QuV
	 dqupN59SWAdAVFexWGDe11aVcZTRFhZj1ky3maqsprsBQmmQ5ecVWKeH9AWkoPWs6c
	 8pu0bp/YsB+Cg==
Date: Fri, 4 Dec 2026 12:51:37 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the liveupdate tree
Message-ID: <axK3Wf3ZOUIZlPaF@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="34STcGjfL5NT54xk"
Content-Disposition: inline


--34STcGjfL5NT54xk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  6f8be8fa8e6f9 ("selftests/liveupdate: Test ENOTTY for unknown ioctl numbers")
  b36e33d8903d7 ("liveupdate: Return -ENOTTY for unknown ioctl numbers")

are missing a Signed-off-by from their committers

--34STcGjfL5NT54xk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsSt1gACgkQJNaLcl1U
h9CoBAf/VItF6+haG0TtDssLTv42xsXXZoPKRabGlgLVfnbTE8ff9orHtjaz4gGg
cKr3RfS2HSSIFnBL6M9Q2g2Bu+oX/vfv9QH1gv+w2xDRvRYyjvzAUCNLCkNKQkIv
LRL6Ue64daQkPy1PB52JF10e7yzaR194n5GNCHtekSpTXs5SRZZUmDW81zfRZvbl
WIqpAsRinX+wZnlxeYn7d3atECVsgePmykScuvFZ5TS0ZI/ExhO21hDz0VeS1mlA
JBE1hUkPwQb0stddsVDN4Qd0ORkc1gUBs5YGtXmGUiQ0Qzk9SWtKpNOODBoT1c8E
SIZmEvz5BomzdbWo8kT+Afh9bIBW0Q==
=5xUR
-----END PGP SIGNATURE-----

--34STcGjfL5NT54xk--
