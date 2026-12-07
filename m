Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631581;
	b=dSAOAsi9ELU5tahAon49Gr8JIQE/Okwz2QZy0rSPAekiWuYVYKuBNzI7plG6mRP2/G+d
	 z465NaJB3qNJhmZCYRBv2EDTk0XGH49LGRdINoy+q+mXfIlTtZNDi+EBpwLnm1KTAHYXI
	 Qn7Q9eW80BQi8GNfuIhS4ZH75v/1U1lX/BhCaadmmS6nNART6LZu8IQvxmi2CFAuKDugC
	 zjdcRnOW64bdxeJ9hppCl2LJYnjpgkoz6Z3qean7HfLXaYiHsRVGGRGvOs09prL8AXjWP
	 hZuxB36NLRto4Bm+ZW9lK7PhapQXHq4CSqEIYM5hQdQagWGpEn+fNU3yk6HdWk1azsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631581;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 From:To:Subject:Cc:X-Mailer:References:In-Reply-To;
	bh=qdh2XAWakDKzxMmM0cVv0lA7QvRy5ZhJiulCIFDIzEU=;
	b=X9hCXcrZnru6UCAPw9am33nBCcERZR7UDv5TlZllZJRRSv+1jsrbyqUgnGoz3Y2EeIHq
	 dF8JBaHDfYDezgaNLEnfpWqdXhL1fQhnhVwu8uKUsdlB8vtqRErTmHo6aOJ2ZIWiDI8cL
	 lRE+9fKwKW3QlqDToIURg25obATsSvgtMIl0OidvGnn0NMZUnd71FYkaDkOdRnhTJ1v4o
	 muFh5b+hWCIiXH0oLOKJPuOGj+74DEO1LaRWRYOqVPd9d6FVSgRkVUj1rBETMEGzb6eYM
	 0DW9EdlAhMDTMpT3lx3JhIdGnkYJ7T3OPdulL8D8T8SarDoRnUnwaTBeEMecuN9PySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjc8Q8gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3B2C6606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjc8Q8gd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2E0BE1F0093B;
	Mon,  7 Dec 2026 08:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631580;
	bh=qdh2XAWakDKzxMmM0cVv0lA7QvRy5ZhJiulCIFDIzEU=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=jjc8Q8gdGiqnJmBOS+V+Q5T+GkybMe1z0DFapngmu76Lr+w28L8Ag6Q+rXgDnfTjt
	 7nmEvhsb/gz88EJoQdYFji55JebbpG+BMB0fDdZo9b5/BQ+bb/+5cBoRVCYo42f345
	 bGuL5MHIcasSoyb++yUGYJ6fjIoOUYUJzmfR9wBYV7D3tvwANbLcTJ2soyILz1BrqM
	 tY2P08di4x8D2VxaSLC6ITApiPGYWIDYcZoQWn+xwK2Uu9ozZE1ZmcWaQYFuiwJZ/F
	 zJErZC1BmF54FeKt2xe376iSwS9Rg/Hzzd/63HOThLwNmFvGVRL+LUabvQHcn05o2f
	 KpHYCw4nIZaeQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 09:19:30 +0100
Message-Id: <DNECQL9PIP32.12J7AOB7WS4LO@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 "Pawel Zalewski" <pzalewski@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
Cc: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: aerc 0.20.0
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
 <179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
In-Reply-To: <179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>

--ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 10:50 PM CET, Miquel Raynal wrote:
> [02/10] mtd: spi-nor: Use named initializers for spi_device_id
>         commit: 18422f2d11f9061aa7c9c7ecd0f9c2df41ba9a33

Actually, I didn't want to pick that one.

-michael

--ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZsExIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iT9gGAybYO3sVJHksmcPMy+bA7twSa3IXYzFdA
KBrbTl+nb1qafCzHmNAPrbiTjj/BVOvOAXoDCCb9+ndG1b44cTXHTHya5rViCOYX
cOgv7hb8JxagwQ+qqIvcoYjqc0or+3jMNdg=
=yL+b
-----END PGP SIGNATURE-----

--ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11--
