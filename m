Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674499;
	b=k0PrrbVZZQj5DHGaUm9J00L2fn/KyUG1Q3beMVoh388DMgeeB2y0H6rvkiuZq3vqZa6v
	 nr3fiOR6TBHkU7aNLYFpDz7/2CGMNBL4HZn8TqCFNN5ESywxxszBTLdRoTCupFxusDPVu
	 vrsSx2hReOQ+BI8Xh3ErfN0YS3evRRgY1MAQJHsmtr/J2J3PBTMkd6qXb2aTOmpvZZgFn
	 ti+fPD4zRkAPz6N+U6+flpvKqbkkWLba4yq4wGP1uKieguZk8IsxWZKPoEC6aKV28pFQY
	 nYHrYPBF1m1H2yXt+ke9rdQ0UBUZfU5AYP28q28GSW68Y7cFvrP7mDfcfLh9hGVuWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UmG70z7sYrrcFCy+5nfQ2lhLRlHWzZjztajEhd4s0UU=;
	b=JqC3FB0ok4JD9fR+D78Bis+ogsKhupQClcXHp43eIpc4zwxAbUNwma0gof2hoOiwp5LE
	 GVEFH29KZzFitcZipH2iVi9NwzwxgVHlvMWOaa42kNT5yr0vcGFCdhblvEB+qZwpR2LOX
	 4zikVx9w4ETHv6gleNSAy4GsSEQGyELxfG/1m1PDy/cGN953+3S487E3PlvTTIWuNVgmx
	 0NfgQLWjoFRTM1O0Ht2FoNV8Og7M1sAImswccl8/tD+kNq+QZlBoyw4r9Iv72dLVRIFLN
	 qRwJMkgHEJTrhfrgN4rVV5of9k04LjxU/XKwSgAdffVf5XjOGnjmoFpNMtJCn1cHY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1SVIpem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFF7606A31C;
	Mon,  7 Dec 2026 20:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1SVIpem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EFA01F00936;
	Mon,  7 Dec 2026 20:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674498;
	bh=UmG70z7sYrrcFCy+5nfQ2lhLRlHWzZjztajEhd4s0UU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y1SVIpemTDu62UrndKQk7sZPfgDV8tQX4kTaforbTbYxdeS6Bb32+O9+Co9FzUL6f
	 RMWQ7VDOCaVLIQOXthAhciKc8WRfbMoEZidPjay3YKgnTtKWx65+0kIr9cXqFi4sTi
	 JWf3Bm4fYbVUbKIS8P/5qj2bJbuVDWncdvsFCnNGYJofmF+3Yml2RpMvTeCVwWTbLj
	 XSJaRDCIkbiNXuYr2KeeBw7SfX4m/OefNocVNqUPCZet03J/di2imCcc6ZWqPdC2XC
	 21Gtq/iBdySqkzcYuwPGQc89rM/wkPbcWfHg/kEP8MxUwYdzDJkQnNBzsPXlYp2vON
	 OossX0eHGXouQ==
Date: Mon, 7 Dec 2026 20:14:53 +0000
From: Conor Dooley <conor@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Message-ID: <20261207-cavalier-dwelling-b30716cb98b2@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com>
 <20261206193528.136838-4-wafgo01@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ePN9kbmJmuDgyaIA"
Content-Disposition: inline
In-Reply-To: <20261206193528.136838-4-wafgo01@gmail.com>

--ePN9kbmJmuDgyaIA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--ePN9kbmJmuDgyaIA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcTvQAKCRB4tDGHoIJi
0hs4AP4uMwVlmWhAK3ZS91Dr8xd9PliGvGUp8BeTMdyaeOVqdQD9FXzMhg3+l9qB
5LuVISxWoGycTlm2odwMCnablR7eDw0=
=/r1k
-----END PGP SIGNATURE-----

--ePN9kbmJmuDgyaIA--
