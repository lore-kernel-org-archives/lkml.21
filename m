Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840473;
	b=GF8uXXubWWbxIKAQu/gRW5s+XhIuo0MqPSq96J362LVBVXL4SjapDDx/wGZvPoUUgkKj
	 RgqEs7vauxR9iTxaSRNLSJ/5KYMRcgBpNkCSFWQEf58bf7Bm1nRmYbDegL6gHN5KDQspd
	 8uGEWEMwJ8RMt8DBv4pNUH8CefieJfrBzY+fYehGGjZNOaxbZXXnkM+sw3I3d1fG0ri2u
	 /8H2mIqLdzzp9UvvfqtFYbQv62xzuJM4B/JbhDNrsISKg23jTakrr4cDvYb9AXyIQwMT6
	 zNfQ8nD3vWL95cDfGMhPbF6Ym2iRG1sE3pRmnN23ENBMHMgYJXN1kWxzF1iWb4aYiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840473;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hZrO+FTmIH5HtuT4iE566V27+L3BNpFYVD3LJkOMXLI=;
	b=s0WdrmavydK34NGUnmL/1OcJ/eTaexZjIdIEaTsesNnyivkq3KUCZtr3BeyMzDZpXhuq
	 UR4qu5UTy9qqLbjiXTp+IXFimhzFFw1ldeH9TStVm70Dp2WqFduuwFdEBfyTDK6gc/lxc
	 NUoAGewJLTjz7qLC8f4D6vuNTiaRBEk5ZTKyRFiES9+VqmRrI+W+eQNdXU1UrrEjCy7Q4
	 3yntOKXx9PTFPjo7E4p96ngPsPUUop8L1Y+iSQVHCxeR+S0DRJYMBd5D7woTw8/rO9pcA
	 /hDO3MHMkBm7DoyQOqIRLaOuSdsTRsUFR2EL0K2bbPQGkFaBVSNnZN1+on0XMulI8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoVwdGGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E405A606A31D;
	Wed,  9 Dec 2026 18:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoVwdGGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8EC1F0092B;
	Wed,  9 Dec 2026 18:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840472;
	bh=hZrO+FTmIH5HtuT4iE566V27+L3BNpFYVD3LJkOMXLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YoVwdGGPe+RFc0R/qv4mVl5mE5xzl6J0Lqa6Ah3zMJRIUiLTZrl027Ki60GpOckQp
	 XBes6f+0dhFYGd+DFb6LdsdVQPDpRPaEJbBhiIw7I72plASU515oHsYnReIqiwss7P
	 1+pZJnIXa7D7jbya+osR3v++0ZW1cbMnLAMzdc+jjSqMkvdoFypIuSfm4rL9yKKG00
	 Ec1w+F25ePrU3E+CCbfXSR+MRUphLmolIPHHVtekudyUaVr4LhTCpeSsB7V2/QUB31
	 Mjq1WGfOIYGTx5x2lV7rg1YuY4H0qYlLMuGoMOhwyCF+LbdUCVFnFyNpa5IxxtlVUO
	 M1VoTbh/ui07w==
Date: Wed, 9 Dec 2026 18:21:06 +0000
From: Conor Dooley <conor@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA
 SYSTEMPORT
Message-ID: <20261209-scouring-deviation-0ab4e37730d4@spud>
References: <20261209080642.24787-1-wafgo01@gmail.com>
 <20261209080642.24787-2-wafgo01@gmail.com>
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
	protocol="application/pgp-signature"; boundary="83ehQzHqCRl8wwJl"
Content-Disposition: inline
In-Reply-To: <20261209080642.24787-2-wafgo01@gmail.com>

--83ehQzHqCRl8wwJl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--83ehQzHqCRl8wwJl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmcEgAKCRB4tDGHoIJi
0iqiAP9BBOVJEeN/qmWKQt4rzsRpQf4nBiaVexYXvc/Una6F3wEA81ifSiIMEHyO
tUgAvzkc/hWNjwn/NlY+6y+nILfqhQw=
=4YzX
-----END PGP SIGNATURE-----

--83ehQzHqCRl8wwJl--
