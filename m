Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371151;
	b=X5Sf+Zo/vAWy0C6tFw0fcYmPvjsU2uOVmd3wuSoSRIfB9J5Wz8Ia36Y8Dg0VoTHvAuzs
	 CVuiwX8n4SjmXsipzyxBIFX1N/e40REJKmRw58V/JoJ1wRaN0zv6D0/I8aRf2Nk0JUgpL
	 v4/9MLR4qfEQDDSmQ6cQm43DJPc15T1E3ryUlz2dzA1Kdj9RNf+5HDEMNKuJJa+BQS22V
	 tkSU4hPRCmA/RnKNRUMKMDus2WpY8Sxxus2AY344WOxm3Uwt8AUB3/L8DkJD98CQQu6zp
	 Sj6N/lePLFhueljo6oqtL64FXL3ZWy+HU/Z26ZHhxrYBXZ97DT1RNCzi/uMwL/cu25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5s+r3gN8QOkz/JxTOnrR4RxOTtLDtMUfrHHrAChDHOQ=;
	b=rbXtxeX4zLajgG7G+h/zRIrjwv/Y+8bQEpWfqlwGFxqVoBxgeuJfw64xPTopBk0xjT6m
	 aLYBOsAZUd9aJviarvKTxb2x1nc8UvY9MoPraSfqzkXwGszyqqN5XLe4DgMO+uu4R+l3P
	 3FemlvvLC6eY1CNsKewaFBJA5IJ3/m9KPHTz8M1S0HjRCjOr+cCj7rtv9725qabP67iX3
	 Pe0NhPOQt8MZmJbk6isUbpqa7fAQgK2TbBwtARPC5sWlChNJaKWAP9v7fAGsKkGnQUwFp
	 DG/0QWpEaiWp0mFGbDkW0xP4Hl8bXZfXMLSBfjaibe153voy8738Tq0QP9r5U5Ll35g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gEKdJZ/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1F6606A31A;
	Sun, 27 Dec 2026 11:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEKdJZ/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE861F000D9;
	Sun, 27 Dec 2026 11:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798371150;
	bh=5s+r3gN8QOkz/JxTOnrR4RxOTtLDtMUfrHHrAChDHOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gEKdJZ/BOJSxHjbYnuXXvCuwPiRfFckZ0biEfB7g67SRk4J2OyNe3reMGKNtXNlKH
	 l48PedJ+NQo/DNKb4kzq+vh0pTyQTfU/9qFXEZtGaJ1Nkj8kT8iJvcpLMvG0BmwqdT
	 32SUXsafdFNPKIQjvClHftINQ5qguaaj47HmyS1oGyi+TnaDGYiutQPaCMEddHHZXd
	 w0xO9pleRK4ZGyfiite1dCsph/fqG3s6gJHbDrClNK8Hze2+jYkYZYLVcsTNBHpItR
	 xTDrQE/7MYi3YiHssFC8hKEqbRHWjkp2XQM/jxll/G1xh764d+9hl8NA5RXjiP7CIS
	 mt4e6kH3cXYwQ==
Date: Sun, 27 Dec 2026 12:32:27 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: linux-man@vger.kernel.org, shadow@lists.linux.dev, 
	libc-alpha@sourceware.org, linux-kernel@vger.kernel.org, lwn@lwn.net
Subject: Re: Linux man-pages project maintenance
Message-ID: <azD1PrLaBQIZmMdD@devuan>
References: <ay2sbs7hA4yy04_x@devuan>
 <ay3Na8hSFiYs6Ozf@hallyn.com>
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
	protocol="application/pgp-signature"; boundary="qwjkmuxsflhwne6i"
Content-Disposition: inline
In-Reply-To: <ay3Na8hSFiYs6Ozf@hallyn.com>


--qwjkmuxsflhwne6i
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: linux-man@vger.kernel.org, shadow@lists.linux.dev, 
	libc-alpha@sourceware.org, linux-kernel@vger.kernel.org, lwn@lwn.net
Subject: Re: Linux man-pages project maintenance
Message-ID: <azD1PrLaBQIZmMdD@devuan>
References: <ay2sbs7hA4yy04_x@devuan>
 <ay3Na8hSFiYs6Ozf@hallyn.com>
MIME-Version: 1.0
In-Reply-To: <ay3Na8hSFiYs6Ozf@hallyn.com>

Hi Serge,

> Date: 2026-12-24 19:56:59-0600
> From: "Serge E. Hallyn" <serge@hallyn.com>
>
> Thanks for all the help along the way, Alex.

It's been a pleasure!  :-)


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--qwjkmuxsflhwne6i
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsw90QACgkQ64mZXMKQ
wql8OQ//bhnc88oWsdRyWbKncc+mmhE+KIUbw4FGY52yy+QXWe1YqHrisoB4VGRE
Jm7Nf24sR+fTV88XCUJW6umvUeT7Bf8aEgE06KVt1Vs245m2HsYqrMJYmLGJCFg+
ZHJqOY4VSy/3d8X2qq+yFJbQO4aW8mH2MFuE38Wb9MK5Ftn40jDIsniOLpIQuUlo
GsSD73UoMcrFiifM/zf8hZnKrCadqpEygfke8QQPDJsp9UF+p7XF9ZDnE12bJMOw
u2vZRRh5X0aDaiFpHWLc02DtCM8Miv5JFWsiZobMOzT4E+NGEUVq6TpfgnaS2P4J
gQhJsd90YFm77lS9gPJicohVrapP+ga/O0Uirp0TvJ1Ej1rQksLPY35lbuBKLWVh
btB+OTIZ+bRSBUXLurkN+JPdPDBU3FANY5/EbuEAevITIjRipIoBqT2KGlaA7NNf
JK2Gop+jJ778TDANd3BfgDd9yOwPZzQ/HwZnJm8TOxd4f5O2q+heslagA77AbLlm
e9B5PXjVKqw+ERTPsGyKXYoEDUgOsJlSMhJa7nTO/L7Ks3Af8vrFJDoocFXlfbV8
N5mM07Dfx0sPZjYB+0UG/SQbeJYJ8zOtopE4+ZHH0fCUS648VA8vejifeBj4Il5S
uiDDpM2hedahricOibUlCFYy3QLZzk0yGZ/f1iLN8eDu0j3CsFQ=
=1ouq
-----END PGP SIGNATURE-----

--qwjkmuxsflhwne6i--
