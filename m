Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755617;
	b=vo+Jypg34cOKNp5edw2aDmA7MGvaDBHyUjI6kj/htYOKSHeb4UMCQGPGotYFZEfIVx85
	 18i6b5dYgtg8EA+Mnq3LIxZZk3W4fZz8U3rChEkjHX/9IN2S/2pzja86umGIEttCDAkrM
	 FbK04GYnQgr9wC6CxNRqJlIg6mdLzBf3maUkppCnejMU0ctMgeWCccukC4zAjh2TpaFcQ
	 JoTdJHROUdExi2tG8/btm5Bym/EJMQPLZbrMc5O605jJnACpEboD7Fm57uPijjmwpwYT5
	 Rjajryu13BJqEw59Zl/0tbUsD+EYdgEQnjF2ejdA1OGSaGH/AIBi0ztoemzN8597Gcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vatgslWWyFdvPrN60HnaS/AYyO5wU4jEAOiCw/l7raw=;
	b=K7GdoQ6ercAnz3Y1xFHHiFixMXmPdNl9yWWVsLZnYoaZiygyKtd9WcbmutWeaKkSfwEe
	 ltbeHjdVAnvNyZv3J03ZvRrjTy5xfc8U0KZyAkWWQHj7w5kZorIPj8MimIOk3jcHiD/8n
	 X0RNlqOv7LCy61h9wSFeIFarUJMSUcbJS6/3UXY6h+XJufO+51T2Yjyr46jAu7KMKUXFo
	 rLnxi5TGAral5EdoT2fgdmnDvsIjMJy6KZUrpaFOUxn7Z3Klbp5bDl3mUX7YM/wvA5nN8
	 D8BZw1I6W7HHU3+h4KBqIGKHHgGfzeELvw9ZnkpmXDxSujahWDmIe8hKC/csyKEaxCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzIBr0UZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDEC606A31D;
	Tue,  8 Dec 2026 18:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzIBr0UZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B6B1F0092B;
	Tue,  8 Dec 2026 18:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755616;
	bh=vatgslWWyFdvPrN60HnaS/AYyO5wU4jEAOiCw/l7raw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mzIBr0UZgImOOOw1hoRtTgjPh37voPGucZSDA4utItx7gtQAHK0sRssruBXL1dQe+
	 TX3FskE/tDQr81sUzSzTX98Gg37S6osHQxUXpDi9KRP4oWoBi/ndpU4pAREA86sEJy
	 +GoASYULC9JW/1cqwAk8szihC0yQyKn6WXU2qG752eUG4eIXm/v7MdaOc/xJpA5S+m
	 Mgu3s6mJ5d9Pl12iDO994JP8FU91yH4WBpG1pFNjeeuO/+Dr9AplsUwLPdYxixyTMH
	 G3slMbrRaH3ixuOnMe64z5Jfir7uHTwDfScuubM2XXCh/po1WgJri+MadDLYd4ORKx
	 Ef7ly8Rb421rg==
Date: Tue, 8 Dec 2026 18:46:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100
 GbE
Message-ID: <20261208-lustily-shortly-7d296a51a600@spud>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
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
	protocol="application/pgp-signature"; boundary="c8PW1OuD7wz+wQ08"
Content-Disposition: inline
In-Reply-To: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>

--c8PW1OuD7wz+wQ08
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--c8PW1OuD7wz+wQ08
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhQmwAKCRB4tDGHoIJi
0usWAP41LM6n3xxJ82gJH9HSOkN5cYtkjE05oAOyU87w7zxbpwEAtPpnAevHyAFu
EwnVlCnTNDYg1FudBV/oWxXon6m7tg4=
=I6+x
-----END PGP SIGNATURE-----

--c8PW1OuD7wz+wQ08--
