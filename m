Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840757;
	b=pRAtoaJBfoMvuBI3maXv64ZEL29OD1tNGKwkXjLHHRo4ZgWH7+qkv5L9HC/xNXc14md6
	 ZITq4TjFLyFBDwOqFm6T3cCUyBlP7VRNi/oX2Geqf57PbfhJZCOY6S2kNyE3GJIB3qe/g
	 MWXeWor1u3FXD46rY8HyzDe1rTTLbEKZpZFlynTchuBMfDwG5I50QyOglChbCQ7RoVKp2
	 vOzhySUYXATEnB6CIuGCOR9uiUGu7UyYehbBcJla+En9sZq87cHfx3WD3Ezi0iampIjrC
	 7q/jBL+qosvhwTusnxdvK4u+PwwVkL5xDaHkWMBpPW+aOvSNwewwSx0kOAqtLpSqSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840757;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lfnrMl7/NaqQbymiDWvdCF0wDKtrfPlti5RlIjpq7mg=;
	b=0zOys7fB3y0Dg/Mkffy19g+CYaszKdGKUO7AyJdE0OHlBsInemFqLagX0JqdTWGHqOGh
	 DxqFG0AfW4oBWj4xoNaWQnt2yDItZUxt+LaLvnH5v0Mt+gTq6rFnk1UGtAfqOZ9ho+eei
	 mml5Df6SU9ePVva4CtLaXrbb+NRTureJNNDXzaiebdGrIkQL1USpumlspnZCvfb1T0Pyq
	 av3tXVzMoofm7bKCrHJyfI89fdV5AhoDTDUyIlctOAsPTRGm5wcKQbkbN/fx5UL5wrTm1
	 wERrZukqEZKopPrFD4WccgREQEPeAAzq4jW+UKJDnme/HjtIz9P8LOPhfyau10afZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/retfh0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DF4606A31A;
	Wed,  9 Dec 2026 18:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/retfh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCBA41F0092B;
	Wed,  9 Dec 2026 18:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840757;
	bh=lfnrMl7/NaqQbymiDWvdCF0wDKtrfPlti5RlIjpq7mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U/retfh0cwsIUtAqrrpu8HmiIJXuNev4rcNy3YHsgIUVtiFtCdXX15njJytn6h8yo
	 haRifziz+SplkTJsSDQtwzIrRUbhZ67MNOwtLBbioq/czRU2nweoSGxAcMx8mpANSn
	 mI1NBckVxckktgFpfUcrDCy0+fZjRzUNdMAOgJcn4d/vi216QApdi4AW7YYZTuzasS
	 oicwmDMIkg5jHnhBYlltKtiky0ydFVdjUTWGphDlLwvepJd57YK/KLhb6v3kxOl/QO
	 o4IwoFtZejL9z+XzkvfCw09mEv2g+25llyW/f5VOqTBWS+SryKX6jxWb1uqucdOoSQ
	 eoCXh0C0FLVUw==
Date: Wed, 9 Dec 2026 18:25:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	Iker Pedrosa <ikerpedrosam@gmail.com>,
	Anand Moon <linux.amoon@gmail.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Message-ID: <20261209-vocally-arson-7227313d4f1e@spud>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
 <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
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
	protocol="application/pgp-signature"; boundary="lp1xlPk6FFbavRNY"
Content-Disposition: inline
In-Reply-To: <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>

--lp1xlPk6FFbavRNY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 06:12:45AM +0000, Troy Mitchell wrote:
> The SpacemiT timer block provides three 32-bit counters with identical
> registers, each with three match comparators and an interrupt output.
> Describe its register range, counter selection, interrupt, functional
> and bus clocks, and reset.
>=20
> Each counter has its own interrupt output, and the three match
> comparators of a counter share it. Let a node select the counter it uses
> with spacemit,counter, so the node has exactly one interrupt. K1 and K3
> use counter 0.
>=20
> K3 uses the same register interface, so describe its timer with a
> SoC-specific compatible followed by the K1 fallback.
>=20
> Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
> Reviewed-by: Anand Moon <linux.amoon@gmail.com>
> Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>

Sashiko comments seem to have merit?
pw-bot: changes-requested

--lp1xlPk6FFbavRNY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmdLwAKCRB4tDGHoIJi
0uJPAQC0GEZL6NrOUewfny1NJgAmOO2oJABVYnJi0PdMsft4fwEAhd0R3Zc4ZHjk
LtNWrGMiYQYCvFNHdWqf2tuhz9rzgAg=
=YuW2
-----END PGP SIGNATURE-----

--lp1xlPk6FFbavRNY--
