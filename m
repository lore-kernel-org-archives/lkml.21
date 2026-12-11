Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999703;
	b=SwKxTjqWelvnYGqH8MG+icAVM9nahguVBnXrmaVBhyjZNymyLNLmwxlw16qmyVvVoBdq
	 W2k4EYBAd9dk6EG9BdigEa5wXkfOTw8JuOt5MsZr2L7D7HjYokQjpHpuLt2d491Kv28ly
	 MC7s7oKY31MfXuDQvpgfWXFYPSeHEdXWSESqcKhyD1BDTJJVq2CB4squVBbkdEw9u0MNu
	 kvFwkRIyrMRB2wjq+TO0HCt1WBYw7MhcBZFsMs5IVENqj8rLOO1LwCJvc32kFYNi5Fxa4
	 Zc3qBDWy8ZOKX02NHe/j9k9FKBPALAS50fMMTt2vXHET7ARUaXDiNWzUSf9nA0zNNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=IOr9L+zF/10yttYyuChdaFBIScV7OIFa0a41yXsujvQ=;
	b=SS2/lB13tOFxjOAo2KMyasaw41XXDH2Tp295gVly0ewghEiWNHwx5+6LqB5x41Q4X0Ap
	 LET7ny9ruB/lekxoChOsC1NxAa7lcP0taRoOMT+pjrSMHzT+YAWB16IHLB5POjOwq3NS9
	 ocNPdmGYAuew9hG6EvzoLIDQfdwBNi+JP6R7oJ37De4zMIin759WGmTwrmc0EZxR3fswl
	 AqGDyoLP1iARNw0lN7IbaojhNq67igiK1GDAbdExoataGKVoUDv3X9T/dzGy9DqLMqdmh
	 Q/OpfHQn8xfxJmtD2wCYPrzTyTHN1Xhrq/bysPz5B+88Kdwwe/PaOUBr7mtC7fT0pHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4uRpxin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2055606A681;
	Fri, 11 Dec 2026 14:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4uRpxin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 162C21F01563;
	Fri, 11 Dec 2026 14:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999702;
	bh=IOr9L+zF/10yttYyuChdaFBIScV7OIFa0a41yXsujvQ=;
	h=Date:From:To:Cc:Subject;
	b=Y4uRpxin7k97g4Lt0DVGQzNZ8MNnUEYT/yNeeBt7Bjjy1YYH4JZCsb6qUGhRVodiG
	 z4+vhAsffKfniXBWf0eNaRcnPM0se+EmF6Rqrlo84ypBdiFVyAInT8bJDl2U60P/ht
	 jp4j9Vl8frmeXFbWU8kGlST4vbqCn3xq1So5Hr8tNwIBOJgZdyzVdWaaUvqecXOAGI
	 uoY2gfmjjF2MzRiEXL4oD96P6Jd1uuLQMh+IcC/97pZPeTpI5OaEehmdg4xHtfchxo
	 z/CxM3xrJFomiXuajtV+S2H6dBvxpasGwb8C4DFwAMx8WO52MfJNqOmJpOqI6Xfn2H
	 Xvzt0+lwnMHZw==
Date: Fri, 11 Dec 2026 14:34:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Thomas Fourier <fourier.thomas@gmail.com>
Subject: linux-next: manual merge of the regulator tree with the mfd tree
Message-ID: <axwKEiuOjlTyjctn@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="iMCsmPFlO5hm/Ubg"
Content-Disposition: inline


--iMCsmPFlO5hm/Ubg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the regulator tree got a conflict in:

  drivers/regulator/dbx500-prcmu.c

between commit:

  cd78a5e6eac2b ("mfd/regulator: db8500-prcmu: Remove EPOD regulators")

=66rom the mfd tree and commit:

  89fbbb6f10892 ("regulator: dbx500: Prevent double free in ux500_regulator=
_debug_init()")

=66rom the regulator tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

[Deleted the file]

--iMCsmPFlO5hm/Ubg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscChEACgkQJNaLcl1U
h9Dc9gf/Xi/eGE0kzcLp+r2/kMmfyC/QIf+aXFENe2Va+M7hasYvEJb7jTEB79zG
aaY2MHG5Gf/1XrsZAugzBZVb0Kc8gTNId8TV//j9LNCYr+G9YcevsMs4C5wyGcGA
xCu57dvODzllaZ0pgPh9wc7t2gg9jtCgbyO+HsHCSj80iZxecwXcIsAvM2ge9QRA
IQHWKsS8G801Xcc78E7zhpQ9rmo2YuHM8Dg9zdLvchcqyn8gDqqemZIiG7579iu7
g78KEdwEfRnFSI32QfsIFMCeQT1C1gFRRhKOO6koau/LBUm1ERiP+iDG3ngSPNTE
MGP/YwL7xe44z3DD9CJI8QlOpMWnlg==
=dLlO
-----END PGP SIGNATURE-----

--iMCsmPFlO5hm/Ubg--
