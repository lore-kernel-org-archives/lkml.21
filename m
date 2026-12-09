Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809762;
	b=ppdzhui0RDgNYo2l6p+FIIrWLYkHhVr2fqgzzXJLxLCwe4c6Zk6IEz0hmAXgdwP+alAx
	 yBmRPx6IYcdVpalOeOdAFWKnPN1CMo6h46oTyNTm8Xuj9cBznlWkAUFpLfRLdunCvZ5kz
	 ygaQL7wjNCwkPAXt7Y25nCzY1wFB+DR7bZ7+0JQ3G2pqa3P5ihJTIrVti13D+YhZYJXrT
	 c035rR5Rt7uls/TlE+NL0rC2e6cOCgWUVyuXmAHkzKKvnIjatj6fLrR94yIEYB1cVOHl3
	 YpqjnlIx/PGcBSNbhnwsxiimCgnk+AFabiNiX/zjrp87vuklqR32dHRXNXkHt2uOJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809762;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+D1eW3PRfU+KiiIakNFMUF2sX4U2w9IwwbyQ/R8Yg88=;
	b=e0Bn+ckc/pMQhwVqKNyM5VIRmQcNd5LEPCXx/V7O1cpFcx07V0xm372P0vZavWqba37j
	 3OlZI45aYqIcCPIqcJLlnfJ0d4aqXfYGZ8LQ04J8K7DCdpPqNJMRkzrYJwZ30vRFcDKpf
	 fc4J3rNnx4wGaVvAfEhEA+8o8k6txwTn3rn3S0duMi3fz66U2NkYPAXWpCzsm0NIt2+l4
	 5UHGTTfbXP5zEfC+INQneqj62M5yzTo+cC1QDruSNZO2rME56TNY93b3oHNOKKaNiF/r2
	 X70+GM3jwia3iEmCHnOKPYVpFLPHzFmEmlAtQppXBpFYM/sop/V1ExRGY+2lH2uBMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="in/eOUxv";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE7D606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE7D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=in/eOUxv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+D1e
	W3PRfU+KiiIakNFMUF2sX4U2w9IwwbyQ/R8Yg88=; b=in/eOUxvs92yFJWDbxh4
	a6XsWiox/j59UQoVxXgblEOWL2mqZmi7kYs/1+0a5iNmUSCvefgydNftwff7y8ut
	TAHcNn0ILlICRbfqNUoSQK1ff83dE+/JIiTC16rghzJPHJQQog3EgovsIujh2Owf
	k6v3WmJUA1STcmdT4THngZkwic71ObL+sCF6mArWd4kO2S9rYLNved9MmkZH9Vls
	TQhODMJSJw4BTY8DMLOjsi6RP8uS6n6mtsGuKO9wR0tuJ/UqPVIFHI1tOvDVAZCK
	uDTOMdyBXMDmEBXkldRfKxJ7/bzlbdOLfugLtcNpGNFjyfL+v5ZILrwgs2Z1j2nN
	hA==
Received: (qmail 236820 invoked from network); 9 Dec 2026 10:49:11 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 10:49:11 +0100
X-UD-Smtp-Session: l3s3148p1@1y/tXjBi6IkujnuP
Date: Wed, 9 Dec 2026 10:49:10 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v4 0/3] Add RZ/G3L HS400 support
Message-ID: <axkkEiat29MCW4up@shikoro>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="QTJIgK9Ob8UIoeW2"
Content-Disposition: inline
In-Reply-To: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>

--QTJIgK9Ob8UIoeW2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 04:31:18PM +0000, Biju Das wrote:
> RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
> series aims to add support for HS400 mode. HS400 ES mode
> support will be added later.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Just to make sure: did you test these changes on the non-G3L platforms
like the other G3L-SDHI patches so far?


--QTJIgK9Ob8UIoeW2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZJBIACgkQFA3kzBSg
Kba8qA/8CM2Ayl2AeuJn0semNQNDA9Ojd3qoURMSscfM3wuRR9yH5uEMtINP5AW4
wu+vGImF7Tb5DzdZJF1WDsuresDrkzRWxhD2MR68cHn81wgizb4cKoFmjywDY53/
w6lgijkDhl2r857nAqnuKZyF/JYvMGArn7Oxnd61ddZFLExXraWy5dEO8dqLKgdQ
Sg79P1y0ttI6A7dtt9p7TtUKOTmTxCMpiCr0x7NxKeGXbgCFfFnTBJdmshkfHBfk
Ep/W6tDPCVqYhzMmlCWmCXbDE+3tXvaOxUE9q3UMV6oj+92FLI95+uhwCmy+juPU
zn2drhnSAasxKFvyItcLgtIjBZOAIoYoJO+1rF9CAFq6iunmh76D3IPV5JWnHyiG
BlL0iBKTwK2zHbkMbA/UgdScFjABT7rs+tlvT8cMlxHrhNCpbjN/tCiWQhZy6GuO
hHNbQr5OfjTyKB7BQKdHDq7XUG9j17cgeecjwohf3k5qU7XgHQfti41vFj3p2SDe
oKb/iQFhkTJb8vl9qVBNG4pd4A0Hv4ZPFsKrCEABT50AOch7v6uV/lPZunBYdtqi
icshTVHFKQNCMn9DibHYK15ZSq0bVt6OYj+ktejiCyTft8OZ10V4IEJTtg19aRVC
7nmaz/E/wpTu6YuHCe4rcKGVj5nJbNCg3Zw6C5OO9jRMUdQy8/Q=
=fox8
-----END PGP SIGNATURE-----

--QTJIgK9Ob8UIoeW2--
