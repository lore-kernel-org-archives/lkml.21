Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880369;
	b=dLR07X3NhZmRKrg0njRoaLcXbu+NoIvMUnwrvQAisoJnUI4r+J3pctSdKqcO0evZyh0U
	 ibsZmrwwcqk7THVxdNdarkPS0p0pfP5iN8CHk+puQEpr/sltXpENvuGxC1kla8WmOmRUe
	 362ZHPZFIw0Iq5370P1+DPE3Dw0XfGaI2nDE3Bg7UnobAv3gy1WOPqQdJI6IeCAvJgnay
	 ttipqeNYQVTU2J7aAMCy9U3OZdsNP+uER5RwLAytbI3jeqNtwGnlj2MbsvyuNhyOiZZeb
	 d1o49AnMD6e8iWbE1E8f7tGXWX0jcMLivsl1MAhMGg6MRDjVzdMaNC101rbMqcU1XkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ilo5ImKs1gotzob9A+NU/dcdDQS9p8SEwGsPhgM1Cy0=;
	b=hSui0GBOwxhQ5AX3qHaRfzhn/fNU3ipY/p7fGyn9l7yQwn39/T2NUHCWBtAX/+MiFSQQ
	 0g6MiC3mKBtvGazrKjSwZ5W9lDyg7HcTQv6RYfIg8NpZbtYeW3lenimD5TIDSUoemg5aO
	 uG6NVg7JIwXgz28SPDN8nDvTR9p39m7R/wXLWsEn3E2/2wwGw798pnd8gYJm9A6Vi9trm
	 h6bugTIPI7TrU2+CQx5qTXk29Pw0bzNlwcx0eiE8j5NIK3kQa4yScEm7G+ppFr5Q6zQD+
	 L8yRUVl5/WcNYqwR5AisLKfcfWbHVHGMhmyC2tczEArmhWkPQkUMCiP9RxsXwPAoHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ieno9/ma";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B29606A333;
	Mon, 21 Dec 2026 19:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ieno9/ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD9B1F000DC;
	Mon, 21 Dec 2026 19:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880368;
	bh=Ilo5ImKs1gotzob9A+NU/dcdDQS9p8SEwGsPhgM1Cy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ieno9/maYafCAKsOHKhU8qYC0Yl4bW9yMKBcptohtwRQZllN1LS0eqvtvy3bQirva
	 68hyw55Nyj9fhZfBfNC0xARrDHP/HFtjk5hTsllLY+3vQIO03NMNDQ0zogaoo59acr
	 KNsHQQrEXy481OQDt9f33pi9dajG4B5rAjKg2AmgTWkBcMxX6Xjiqlj88pwyigumVb
	 DQ9/M0g/JBOY6tpS1fEXjujb0ZrtyElY5tO53pW35YPedYDksk5q29bJMrtyoleiKC
	 qeLFP5ix+DagTWohpfJoeJAfn1OQBU+BP+a1R8+NtRaQOCnN2uJWFPNw33JJAUoCMk
	 S0Zput0qdPsHA==
Date: Mon, 21 Dec 2026 19:12:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yu-Chien Peter Lin <peter.lin@sifive.com>, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <20261221-surreal-rewash-154b2d5272ba@spud>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-inescapable-bipedal-boar-af7c92@quoll>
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
	protocol="application/pgp-signature"; boundary="QGzXyjQWMV36ChbD"
Content-Disposition: inline
In-Reply-To: <20261221-inescapable-bipedal-boar-af7c92@quoll>

--QGzXyjQWMV36ChbD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:37:23AM +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > Add binding for the SiFive wgChecker, a programmable access controller
> > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> >=20
> > At this initial stage, the binding is designed for M-mode firmware
> > to configure wgChecker partitions during platform initialization.
> > Linux typically runs as an untrusted World and does not require a
> > wgChecker driver; instead, it operates within the constraints enforced
> > by firmware-configured partitions.
> >=20
> > wgChecker acts as an access-controllers provider, with consumers
> > (protected devices) referencing it via the standard access-controllers
> > phandle to declare their access requirements.
> >=20
> > Link: https://github.com/riscvarchive/security/blob/main/papers/worldgu=
ard%20proposal.pdf
> > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > ---
> > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard =
DT
> > bindings series v3 [1]. It is submitted separately so that the pending
> > RV-Worlds ISA DT bindings do not block the review and integration of th=
is
> > SiFive wgChecker binding.
>=20
> Also, you did not respond to existing feedback, so anyway dropping from
> DT patchwork.

Some of my feedback from the original iteration about duplication of the
reg property has not been implemented. Dunno if that's specifically what
you're talking about, but figured it was worth calling out.

Cheers,
COnor.

--QGzXyjQWMV36ChbD
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl6KgAKCRB4tDGHoIJi
0jjyAQCYecyhaBYuDhbqrz4j1yx0ULwE/atDKEC3h35DofoAKQD/XpJSS2Mag13K
bvNrNJxoSf3ZgC0b62SE4Bwe8KAGqgk=
=qRk8
-----END PGP SIGNATURE-----

--QGzXyjQWMV36ChbD--
