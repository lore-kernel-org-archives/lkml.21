Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278586;
	b=CQo7x4HkbDCHr9zr5PrzWZ2jlkAattnUKABA6S1REwIjsmHxsrKEywNbi1enDvTgFn92
	 niOaIapiXJuqXF2HRkVdMNEA2FMaynrTlPM1tXpsBG6rWAQQcLgWzMm277aRi0gGF3JUj
	 WqkqStFFBviUR8fYQgjF6RVZ0ie6DCrt1H07WiN2XlnG7Zf6akvYZ8MfbbZ5W2SyQJxct
	 2jLApQMw54J7/m6nrraPqDg1bdWK/tgOctheKnAWNuBZBL7I2QY1LwroQ9ldcRjei0nbG
	 kFvHQ/97UgWzQLf7lk+GRQyYt3WpQITZLYE4lyydS4vEbbmzQm4cDxe2DF8qc8NSYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278586;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Cookie;
	bh=CWIFaAtU7xu+97aQoQmwjwc/Ng+LX+Tu0E46K4k55+k=;
	b=yNIqWh/Btu8dC67cujU74qcKQfE73F8Nu07GGSmn41ZtehtvGCuf8aPLS054fcu3YAc1
	 tPz7wOwIZhuV+AC6oU0EI4Fm1S9uChOyeux3s85TI+y+sjARZk585kT7vL30iw6IuMknn
	 qICfYvPcQT63nvVq3YYXAmM2ACMiDQow0oOpAZypq2TgyBQtmqjwGV8AoBo7hihoTcQp2
	 Uwe9WJQA/YjKtM+iJNsRuEAXInMat2h2qx0wdX248ANLhu0SEPySFq2UmIIaFzplbhssx
	 k0xlLxnXQq/aYCzrfL1Stti1E7XLbi615vJGFV1W1yZpsBkvLJAle2+dZE+e/pG8DSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gI97V4m3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0E5606A31F;
	Mon, 14 Dec 2026 20:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gI97V4m3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23B61F00936;
	Mon, 14 Dec 2026 20:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278585;
	bh=CWIFaAtU7xu+97aQoQmwjwc/Ng+LX+Tu0E46K4k55+k=;
	h=Date:From:To:Cc:Subject;
	b=gI97V4m3fPqevD7/39yRUEM/u3l5bNhqRhZqjH0XhMzlMkcp2caCNpXKOlDv6DiYv
	 uoFGe5U/Qsn6KH353yuPvL/v6W40kVfU3fKbQRKCbzKdlYZg+6yW0mc4NlTFEHaD3I
	 jzkritWYvQ7RIeChU3bKEINXyT+R3kBevb39Q2vFtejtPQWwt5mCMbHbpJdqG7s3J+
	 Z2j1VcQwi2xHgM5Ud3WGscrJdXnLSSN9dxSjyf0T4qL2YY16ZGds5dhAKS7xh/r5BU
	 Qi92uCw6zMoB/chSXhlyv68FfSNGZhqQYOe4nMUJdZMJnZZkuZjcdM8o0fr+9MOo6Q
	 Hj9vNi7rBugew==
Date: Mon, 14 Dec 2026 20:03:02 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: -next status as at v7.4-rc7
Message-ID: <b08779b9-89c1-4bcf-8a5c-1ab41a243cdf@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="oe7h8UgUldTPmEpF"
Content-Disposition: inline
X-Cookie: You buttered your bread, now lie in it.


--oe7h8UgUldTPmEpF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

This is definitely going to be a bigger release than last time unless
you reject some big pull requests or something.  We did have one set of
fun interactions between the PCI and various platform trees with an API
update colliding with code motion and additions to create some semantic
conflicts that only manifest in relatively obscure configurations, the
maintainers are aware so hopefully that'll be flagged up or otherwise
resolved when you see it.  Otherwise there's a lot going on but all
fairly routine.

I will probably do one of these next week but with vactations it might
not be on Monday, we'll see.  -next is going to be spotty over the merge
window - I'm going to be taking some time off, as are Breno and Thierry.

No trees are held at old versions

Trees with signoff problems:

  f2fs			(missing author)
  fbdev			(missing committer)
  mediatek		(missing committer)
  mtd			(missing committer)
  watchdog-fixes	(missing committer)

Non-merge commits relative to Linus' tree: 19188
 16869 files changed, 1132411 insertions(+), 415076 deletions(-)

Top trees adding commits to -next:

  2308	drm-tip
  1821	net-next
  880	mm
  731	char-misc
  712	sound-asoc
  639	bpf-next
  622	vfs-brauner
  603	qcom
  483	v4l-dvb
  441	arm-soc

Trees adding duplicate commits to -next:

  203 amdgpu
   68 clk
   12 drm-intel
   10 nvmem
    5 btrfs
    4 tty
    4 landlock
    4 drm-xe
    3 dt-krzk

Thanks,
Mark

--oe7h8UgUldTPmEpF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgS3UACgkQJNaLcl1U
h9CdnAf+MZ2ULvQHp9uEtEfZTG+0MXuYGWl3bratYc9iHA5U+JZw9NjRhUH3/BHt
Apqrgtt2YnKnSG443Ap2od5Mcn/2HhzOk8lZ3ZLAYx8M2uR1UVweX6t4z/wbpUJc
e0scetGCIwS3HF4R+6e9xCAspZ4ZWlWUYkhGgm3VA7nnt5gMG7iJn+Kmgcqtf99+
l9/obVuAUp19+ukvMy/+SCGFsK8w9rL6eU1AC3o/mbGxFI8v8ahTPQe+q39F7wfq
GEQ/7e11XmI24T0wCKFf0Xsq1hFy3CJsThZXrc9fCHUbXSXSThK1s5agG+a4OAlb
XpIeSKVozyx7DiHd3SciRhHwXfwNTg==
=rae/
-----END PGP SIGNATURE-----

--oe7h8UgUldTPmEpF--
