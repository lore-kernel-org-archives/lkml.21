Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538585;
	b=n9xQ7nxXhbIfTpY1Zz/mLf5BRbFOLY1wM2BvOQW1repKCn2DYoVX2Tl7ExuZNyjY9anm
	 A1Kw5+hBNS6h31o9jY8xSxP2LHiQY9318hdKv3lVbUqsDOIROLHgix/9LTSdDms7OvlvV
	 gjYNc7Tq83l3WITsoifTCk9LZgqsdFk3cOw7DLGmVFpleJpsWWFryjwZnvvT7ROCXpU+4
	 BOIbXfLugRgmCFejSseENJHN9mrrtDez/tQNARWKc4W9IJ2KhOR6+YeUiPpBnf1BW3oyi
	 wv+slCVi728cMDxTQS8Utcc18DIsHognDTgzl05S5kILy5bxFDC1u5pNqG4+OYdWWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538585;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DE0+90sSzJzp9NPZKpl3Xr7A+gy4bMeZv8GSkAqHtiA=;
	b=Z9T91IznnN7dvx4qbDvpCGyUTfp/QiK1fp0Dl5hDqKFRvI2uU+kMndE+JhkK8Jyr4pHu
	 8BCEocET8O7xMRQU0x569cmv+0/pv73xYgw+KWTCVyqAq0kggF0Swy1lKlSNA7L6unJq4
	 3C01n3KwBdQtkSQtmQVCn7zu6PTcCnHV3Dy91iKNNwX373CVTtw1WR3e+vTDgrK0qlxuk
	 8NrSoZhsj1kY2vWV+lWgFCTtJ8VevZlmQ8dB3COhtu2EN40OCbjDP38k0dOGBIX9mcdJG
	 JJWR3M+cdHjntClwQgGppKgi4EaP8eIRW/TzqPf3dNQVWIexfqYhPNjGjMVcZHy6h/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhYrmU0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16698606A323;
	Thu, 17 Dec 2026 20:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhYrmU0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E391F000D9;
	Thu, 17 Dec 2026 20:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538584;
	bh=DE0+90sSzJzp9NPZKpl3Xr7A+gy4bMeZv8GSkAqHtiA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bhYrmU0fZF9sgrO4cqh5et7psnLqrzIHmM/UN0F7FIwOD6wCZGUI7D4H+rP9m7jfm
	 UHlBPRzH9diEz5NI4NB7rZnCKipJjUyq4E4Sb1ePOqT4q4JFReAw/vbJwS1bjVJioj
	 8mqzEPwxgoUR41p19T6HwRMbHGqbz+dXppNYZKG4g4iBEeAFrZZkqdabI0NvGHeNZW
	 q23msNQq+OQkWapSkA2won+TVDsH38s48HIbddpU6/hmfB1kKAAwA36UL1P5LMlawY
	 s0/d0iPTzAs1nFBXRItExDjs5gfwlaS20JzcEVIIr9zWCJJt0dExvSpmVbUX5BS58i
	 FlQoLymUpIyWw==
Date: Thu, 17 Dec 2026 20:16:20 +0000
From: Conor Dooley <conor@kernel.org>
To: David Lishchyshen <david@daika.dev>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Message-ID: <20261217-headlamp-running-1ac585e7fc2d@spud>
References: <20261217123324.454337-1-david@daika.dev>
 <20261217123324.454337-2-david@daika.dev>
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
	protocol="application/pgp-signature"; boundary="kZB1PLRHKPyqzT4Z"
Content-Disposition: inline
In-Reply-To: <20261217123324.454337-2-david@daika.dev>

--kZB1PLRHKPyqzT4Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--kZB1PLRHKPyqzT4Z
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRDFAAKCRB4tDGHoIJi
0lsVAP44KTTr49+m54BFZDdqMosaamymD8QdSPzQz1G1XzaGBwD/ZqBaFwSvKHsm
EuSaF3UufstvizdyHSN7X2Z7Is7DOAQ=
=yYKg
-----END PGP SIGNATURE-----

--kZB1PLRHKPyqzT4Z--
