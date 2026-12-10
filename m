Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929134;
	b=PamZWUktPmG/xm/4CJJa9AwI3EgI4qiFHJ8zYPB2aqFE+4xgBJSpVSkuVcJIpmhtsOTS
	 dmtOIBmbp+7L8qenL25vc3SvEq0ayIGs/9sfTXmnJoRcdaCzJdkUZzUav/ji9ushgqNYf
	 Fn35uXfetOOdCpV9e2VZPo/IHCsM3mqrrP9cRUGWcKE0pru2CTSFLnKZAR3y2q/MFp9hI
	 0hnwcPfdc1NUh3j3e/boy0W8Cow3qfGcF67SQg0SF1qjqcXhuejzUPeUK9teNRIp2+eY7
	 aqthsOy2oEPJAV8NODgytFKLR1PcfikhXtRC03XsRHn8Af2XuqJwq5EbEu675Fb5oaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929134;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8tlQBi75WURtkRYwtyt850GpXn4MxM3F1fsoVU2RN2w=;
	b=tOo50GJn+R1osrz0JWi6OS9aztzUmdRPLhsW/lZITcjsS3/MDFe9jLxt1tdIU5ReeMOE
	 Jzw87pkODYfjZDYci9Xrl47ENwIi01F++MvvZD4OPpM3Owxn9CrT7/TdTBxQstSTeas5k
	 kcRqlDOyaZAJtWSAKsu5i5PhbQ+0BGgkanHK9Rr7KgUdFNAlN5nIfp8A5PO0mHWCbI6Bz
	 o3/fzdK6IN7Sn0zjh6RnZOrtanbBumH2pFJ/YDR5C/LUv2hEuqSgNaTXowUwyb705eY4v
	 sQVaRhIcDZHSsUH1ejxyrhNEEjXyW4y8Bd4R+Z+oNT4OSrRU3pqyQTFXFvvmLag8fqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biUTzJVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD85606A31A;
	Thu, 10 Dec 2026 18:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biUTzJVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6430E1F00936;
	Thu, 10 Dec 2026 18:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929133;
	bh=8tlQBi75WURtkRYwtyt850GpXn4MxM3F1fsoVU2RN2w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=biUTzJVHkia2uTDTJeQtzWsdFpeKpbUdfgKv412ucAWAjv99AlmJgK/K0YUFbNYzz
	 0jUtGmr3dxrboWNeQI4wX+SD4OrPa3QJ4EppHy0g/UBEpWZGkiUP4y6jlpng2ymfvM
	 x45K9/P4dJVpcoRXx1F8mf5i+f13H7HrMFro9BYbFbhxE16XG+4wPcuXj78AGQlwBf
	 6bzoAqKSHpPXsSLo0DJqjMnChfq1vcEbj/Z5svyUNRFGZ8ialqi/DVWdr4WNiM+IiQ
	 J82iuQoa5EQGuNuOXhB06g2vmnm8XIxbG2NzSCgkKnA4aJ7hzEV7aWon4POg10XICa
	 gTD/2HpVBLTjw==
Date: Thu, 10 Dec 2026 18:58:48 +0000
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
Subject: Re: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <20261210-language-plaza-69dffdc9c1c3@spud>
References: <20261210004105.7311-1-jszhang@kernel.org>
 <20261210004105.7311-2-jszhang@kernel.org>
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
	protocol="application/pgp-signature"; boundary="Uj64DjFqbgfMzMPF"
Content-Disposition: inline
In-Reply-To: <20261210004105.7311-2-jszhang@kernel.org>

--Uj64DjFqbgfMzMPF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Uj64DjFqbgfMzMPF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2aAAKCRB4tDGHoIJi
0sXIAQCCvcLJQdNYnYmuk3GX9ker//c5uAz5mIRcEYKD0vQxagD/Yl3jdGFM4W91
ejXSmUJSgW6hUBMFbziqU0/OwMeY2wg=
=jld6
-----END PGP SIGNATURE-----

--Uj64DjFqbgfMzMPF--
