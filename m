Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995469;
	b=0TzBNet0BZ9BAsbj1Q2bx2DW7dM3O3j4OjKvrwGbJ8yzIyjYkygzG8pX50j0tisIAwsA
	 ORH85oCwrKGeA9N9jgqt1q1JjgkhC00M+nJ4Xa6GllsfoBEK7Cn/eJBfEwMpR0SwQhFag
	 iy0Et4fATmh2Pa7++wJEo0cvMJXraXHDnTmbQUpUJ6mhTMz6ebm+v+0JHk9AesXdlNXTS
	 /woV3FNmvVyU8orVfaaUl7bBoTxEP/6jhHGp656DBWghADaL2KrbUXOWxq3r+vdg4Db0K
	 uGaevGjQaQVfca564OlhX7gYAYmiL27AsZ4JxlLTHPg2jkc2tIgM4z9HHl0WW5xGrUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=YI+dge6700DKwZq0TxxNC+Mx2v5FWLacPWVGVZDkG98=;
	b=u4ATJZVgUcmeDkfCI1xjWD/6iwY5CE+W4s3AV/mTLYbKX0t05b3OhLpGmYTnGHj2lTWz
	 xY0pVxO9PYekYq7dC31w9GTF0HJCwjxhcQrRnqncMVRO6qvCrkwJ+ci3pM13zXXoZGqOC
	 G1zN2DbRmq7uXPpNkvfowWltkNGVDvztgdz2CR8uyPfzBZ8usuPhcYz4dzOcI53r/ZHGB
	 eg4hh0Mk+l2ApXKI1F9JbWCcfM8lgyVqVqrTMNTi4qrVyW7yBqdxyGjm3g05oiPTBN73H
	 JbT6w3taG0H/+WHRFj1W5i4g2ONMyMfG2vMNI/S2rt0GxtKZwspYHU1IxOujf2aQCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARL+mh6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DD0606A31D;
	Fri, 11 Dec 2026 13:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARL+mh6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2298E1F0092B;
	Fri, 11 Dec 2026 13:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995469;
	bh=YI+dge6700DKwZq0TxxNC+Mx2v5FWLacPWVGVZDkG98=;
	h=Date:From:To:Cc:Subject;
	b=ARL+mh6G+rd64Dp6nY2IAUQx2u/v9AUxEOPqmble8Ik1npAd+mNvTG+z8lpkZaYft
	 ll7l5jGBICbwuxY8sY/lmrnSQ8QF8RPIbkQudA+JvV30Mg9O06mmPWS6H6cgwA5Jlt
	 cJOsag+pkSvP+jw7/JX2Dl+ZOrv7spKl9BuoOAY/Qn1GMIfSrRSd6t5ojqGWJRo1Ok
	 oOFA4OwKPxPL51K8JSu0A9LQ52dm86gkJcy/ln3ijo5UD0AKOpuJTPSbbVwA6J/1ya
	 3S1eQU0Z/m039xe7rud+pvnpfWT68UPfLeswbTtO/3nqwdkUvwa/JPOLNMdurWgkd0
	 hrL1rFVhV9OJw==
Date: Fri, 11 Dec 2026 13:24:25 +0000
From: Mark Brown <broonie@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the pmdomain-fixes tree
Message-ID: <axv5ibLfMjwi6Xg1@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="/sjKReUkqJ51+X9g"
Content-Disposition: inline


--/sjKReUkqJ51+X9g
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  2625f1ed25d0a ("pmdomain: rockchip: remove subdomain links before the domains on error")

is missing a Signed-off-by from its committer

--/sjKReUkqJ51+X9g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb+YgACgkQJNaLcl1U
h9Ac7gf/ee8M7FzKmIBTN0hN8kyYNR7F+282ccThhLaP6us/jpiG3CTIvA/GTLNA
EJkFNCZkADmwJmfPkuCzwzlFYN4E72uTUYdc/i71KT+AK1iAxHtIEHOGvQeIwLPn
JYTAIT21tVToYzjyqUk+r+bhpN3Rk6qwiNErbqd+rFBQdD66ySG4qwT3KK1yVOQs
mdine09Hs8tHMGYLH1KhZparXe03oY740K3tTAhdENy1JOZ5Yb14zzwZIeCs6p1f
8lXApqTw+AzoDW/T9elqmvBznWw45sDW8IbyYMCIlG8KdqvbTKgUg4NrxdkJDSb7
lIwnnxCPfvKj1eh6P9aGXLcdg13EnQ==
=3Fpb
-----END PGP SIGNATURE-----

--/sjKReUkqJ51+X9g--
