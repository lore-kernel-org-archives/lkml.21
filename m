Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362608;
	b=Xc46R822NlZ4ywhbDmoTBXULOl7kkDqqWChF6aEnb81oEhnc9/KP+L0Ip5im38ffhuFi
	 PPne9wy/OZ7T5rdcQ+jYwzCszo2mEuf+OXefIVJQAMfByihMn2wmLchS2/dIX04NWe4Xp
	 vZv6y9jsZ9ghBKRy1MnwUuhF/xRdRTxObaoo+HIknlYFFzDreyGvRk0KZDeqv68Y3b399
	 DoiFD2kOVmzzo0CocwfjTCu6JoAVV4J8SLnGa4CeFdsFqEcesdWKwqSXOCW5f0nybyewS
	 9GkkDvAEqIORRe8X6/iNC9w94W5bWOK+LXbYqo3CugWj3SqQ2gu0eGehFrEYSGQ2J6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362608;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BdKRX8X9DdXlUdrcXq8hVF3Bab/InDSh0LBHanMgHbM=;
	b=Oc994IMydV3k+3QWzDuK9gPW6+jM3EHIPwHLPFyqXpD4I9j1bmk3NqRLtJqVel2N+rEr
	 OdIgM8gGgk6EeaFHmCqVlftpQ48cGJuwUAZjcTKcKZsf++dhQ1b8E3yMh1KYTQa/4mJs1
	 4LIxD16K19UMnmKko37sjda3de4cvHLyiWO+epXECOSK9hWhwlV84zRJwmU97Xt0nP6Pi
	 9IekgXiapUfi2B5RhlTi+ItCLpMMM54ZXytWJrDSXSobbyp3ee+mpD/I33Jcg1m7i2sM1
	 uEuX7cXywpMxBolyIouECvZnsMYyXdmWSKv5PYxlhZECVYrj0IYdPgUp3QQzCYG7jhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiGv5ACT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B1606A327;
	Tue, 15 Dec 2026 19:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiGv5ACT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB841F01564;
	Tue, 15 Dec 2026 19:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362608;
	bh=BdKRX8X9DdXlUdrcXq8hVF3Bab/InDSh0LBHanMgHbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SiGv5ACTqXlf1/pSV36rRFIAFPA2RDdhPWW/Cs8BPGXi9Igo+wOpYphdzPw9q1adX
	 dBxms+vipxTQI8AG+4K39LXaV2vjSupSN+b9vaH8udtT4eZkxIS5J2I+u9oZvKyNRH
	 QUSAPMSfeljzpNFXfQwN4UGhgYs8ii+CH1mK61gUcECs9lBvAvMB2l3avToCk4bybI
	 ytAKbWwgMn31aSr7aynqujwTPewy0njigjFO8L3iWtE8tv17vCGK3o3SdP4vzEiE0K
	 95eofnxrmCLaoSKBKqdLc8OH9AT1ba0+emhmEmQM18Wi3MeYWtzqzE5IIyiif3k6gK
	 sAKhB0r1xaafA==
Date: Tue, 15 Dec 2026 19:23:22 +0000
From: Conor Dooley <conor@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v8 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <20261215-sprung-devourer-e269335e6e79@spud>
References: <20261215130541.17085-1-jszhang@kernel.org>
 <20261215130541.17085-2-jszhang@kernel.org>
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
	protocol="application/pgp-signature"; boundary="SIOqFyIcLmTym0fp"
Content-Disposition: inline
In-Reply-To: <20261215130541.17085-2-jszhang@kernel.org>

--SIOqFyIcLmTym0fp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--SIOqFyIcLmTym0fp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGTqgAKCRB4tDGHoIJi
0qmJAQDiSF+hUOsr47ZLOsXvapJtXvW2ace/9KTFLCpUqv6CnAD9EmHhOx9Lmxg3
LZpJrmEeC61UE349k0eVLW3jNf9e3wE=
=VRLm
-----END PGP SIGNATURE-----

--SIOqFyIcLmTym0fp--
