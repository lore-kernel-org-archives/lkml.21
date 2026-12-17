Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539761;
	b=5txu8PwGMaY9aTpfp+BAwZ+q+0Khnizdfz8QQ+BtTDfFXKGwzjd5ZuA11mFOFgGqsYyV
	 CxLR2cZt8DwKIgiPdHPHDg+FndzIkQ/texAmQ3oUFlFWlBSJKkLEPfeBFwt7p2HW3GtvF
	 Wj1mKFJe90JlGBbg7pfuNjG/5cFEFbBjwpppUIKyOCg4nciGhEdd2H8h7kGC+B/2jY1xq
	 hi2Kxw8mz3WBSn/Ull73ihhAAAC3ItYDJRLfTHN5CPpNyclH706oE219etH2mrENeOpYB
	 Piw2j3xJe0A91req+ehXoLh8Nv4Eu0umj5AP5cS9KwMzkFydNDH4HnpZS1kTHuXzdYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539761;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5hIu2UwSe/s19fZmUvT1J+7OPTJeVCPgZ5xV4j6Dcl0=;
	b=Jg62rm67Bjr5Ex1KdHnrZQaOb4elNmH7LrfimZZjw+FmUaYHE3iDKsTWVVvW0gvkwGNL
	 COjvuiMVnM7tPoU4tk3mkxk111FGABvigiVf/KTKf8zAeOw1O/dqk8wTlN+Tnu7tO8V2k
	 pBhukmdDpJWXWYogTvKimONMBHxq8/q+kz+pHpT7lSsSWaQK6ma12HvOyYjb03p9y/onZ
	 i7Bu6yxRhfJ90Azjm0Y4CAVBAHDVS52R9/1fy0X4ey4dS/DA8kil/wVrW4RpVdt/cFSha
	 NpVY2OfKSO5XOCrylQU0HokPNTZ/stSQ3vzxJQhg6q3Bj1PxAPLox92Wvyimd5I9b4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lo/aHCkP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC42606A32F;
	Thu, 17 Dec 2026 20:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo/aHCkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB24D1F000DA;
	Thu, 17 Dec 2026 20:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539761;
	bh=5hIu2UwSe/s19fZmUvT1J+7OPTJeVCPgZ5xV4j6Dcl0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lo/aHCkP4nQWgXREYrOt8RpZvHXxuitzqs4VsYJfXvfKzT798rGyxwWq9++ruwAlJ
	 VFtEcyE5bM2JZg2H5LBEFKADDmkE6Qaasnm2ldw12fSX7Nt6/SuE5v0r70PKPqI1YB
	 KDp9lYe3AvbIeNpz4VD7hPVxOVDjTyUOEGnh3bOnoau/vQUfZ1YBTkPKes9t7m/VRD
	 giiRpvrotU0qt6gHXsnKu/KBnvZ1VJn02NSGe4nKkA10yxJlFzQj7dDtChc80IkL86
	 gHb9e320XSEAhFk6cPhk5hAQACjs4a1sXFQmoOBiSyKhGniT1QC0TMG4Ni2/Y4S2n3
	 caE8xyrwyNqTQ==
Date: Thu, 17 Dec 2026 20:35:55 +0000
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
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
 controller
Message-ID: <20261217-shove-stifle-2f40e783ec9a@spud>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-1-5b09ed224277@9elements.com>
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
	protocol="application/pgp-signature"; boundary="6Yn5woljCA02D0PA"
Content-Disposition: inline
In-Reply-To: <20261217-umac-v4-1-5b09ed224277@9elements.com>

--6Yn5woljCA02D0PA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--6Yn5woljCA02D0PA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRHqwAKCRB4tDGHoIJi
0g99AP9SGy0D0GFGL+E0IaGNMyt1SEwMVNBrLKWPwYDxx2AYtwEAzrPAyg2m1eDo
T0YmBMtfzyWkHFllbyYdsDepZr9GLwE=
=k5ki
-----END PGP SIGNATURE-----

--6Yn5woljCA02D0PA--
