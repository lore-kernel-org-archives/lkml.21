Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377260;
	b=TeeuIjY0yCpCq/pN85o+mlDdwJ8/66v4NCwN7elHwwQ+lhaDJ5sFfvljmLsW14z9YhJf
	 Ly6X7pGNhTfZ+G5V71BXJtLO7RYcQh8BVwPZSwWugEpnrYS8MKZ5hH6UnMDOKy/t1d+gb
	 blFZELYnVg77KmTvcXQC2Rp6enkgA7314x4WJQezSpZBz7DDTUDP0StNcxUnSid60QVdy
	 9xinTZCDEdNX1Zq+WqzhiNWL7+Kl84xEErxITPrBnpJ5ugFrR9yWM6R8qT5m+j6dQVQIQ
	 /g8qfJ7azJFkyvv02o7KIXXlJgJEhUFj5Og/Xp32GGoiKSYFZFAyEVobzqsVd/yaj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QxujKGLp5lo6zekklR/piUnNaKKvsc4t0FX7KmbV4EA=;
	b=dGaYJGuSjOcD4uDffZAd0h/6GB5BA1BfU7xVFEuzlYmDIBUz5F63wThMBDaFCvKrpWTl
	 sBfhtWcqlvQtWTDaVAk4791Vhmk8gOSKTEPV3pCkvBr/SD/ZJ2/InwiwMPCJMkYDRZF1u
	 W2ICnB6QR1juN4L4zzYTLTchUQBGT8Y+E4LfROlijgMx+qo3i++wENTnB4KTeh0s1A/LJ
	 ASVnd/358v11Szsf7/lqvzSW5yvPl+Jdc1EFXCC8+lE7L8ZSX2yVH9UbxH5eqOfpWcHwG
	 5XMUwPqGIByfP4b6c9rjjoGsDIxfnTafsD4xjqJdr3AXWhOzgzOwxVRJU4DidkkY0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS2iTRtQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44475606A31D;
	Tue, 15 Dec 2026 23:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS2iTRtQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773911F00936;
	Tue, 15 Dec 2026 23:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377259;
	bh=QxujKGLp5lo6zekklR/piUnNaKKvsc4t0FX7KmbV4EA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LS2iTRtQCYbcK6zyAOwtv9V/nuq6NDvHqoHZvqqv2aSuc6yfzXyOZzIS8QmHWYey8
	 Vp4R7Zbx20D+9RCOsoVvWa0Kue2jfVF4cYLukIulJDLCJJ5on+5YLnShuwmg9B8JI7
	 eg0D3SQemH56kKzHzGrY56P567pp6b7UnnT8lEFWQmZtQrjioPfsCw2yHAlwGF8uT5
	 dIkDJETsGyMtAZcx3TYsgBuXnR3Eka4Q+5fYKEIQbXvi0ahR+GkE6caeUeSi/eab9A
	 PNEM9tThETEps+r8M8OnosoD931fE/9odSDKtGIkjeaOwxs3dNRiiNDsEbCHkJfhGN
	 yWVZ//wHVIMMQ==
Date: Tue, 15 Dec 2026 23:27:34 +0000
From: Conor Dooley <conor@kernel.org>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <20261215-caucasian-onward-5ff9b25317de@spud>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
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
	protocol="application/pgp-signature"; boundary="xuar1nUw+m0hzhBV"
Content-Disposition: inline
In-Reply-To: <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>

--xuar1nUw+m0hzhBV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:00:23PM +0100, Michal Gorlas wrote:
> On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
> > On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:

> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: hpe,gxp-umac
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  interrupts:
> >> +    maxItems: 1
> >> +
> >> +  resets:
> >
> > No clocks?
> >
>=20
> No. The only clock (TX clock selection) is handled through UMAC's
> config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).

So the source of this clock is entirely contained within the UMAC block,
with no external crystal or PLLs involved and the ?APB? interface of this
block requires no clock to function?

--xuar1nUw+m0hzhBV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayHM5gAKCRB4tDGHoIJi
0js0AP9DzRnr7XL7sDHqf3T2BM+HeMwUAqGF7pblNyK2Ue59fgEAugbiDCuGsLG9
HWAic1WPtPQQm3OSQvMRPGx3eUperQY=
=xGGs
-----END PGP SIGNATURE-----

--xuar1nUw+m0hzhBV--
