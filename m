Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547359;
	b=0lGsK5DBodVIGsG5CB3M60eI3Zat4/+HYzii+RG4sXDWfD8904u0IoiDVpBkQPa8ciQS
	 eYPnkWkfOfspqVvjXysTL7Klb339KgLZ5on3KBwlGV1lopIV3yqpthSGfCHUtp/1joOeB
	 CxIAIRbsVl3A7FwDeMkzW7wN/CKnrmXQhzsF8LjGo92fBppeEq/G6+Me+BLxgbdTxGGXN
	 BH/gdLFcO2jvgUP5js5ic+2jYpVE0UDe/L7apLuI6wsNDQxMaZEIkxJSy1mXL1MPt3/wX
	 64TgSFmD71tvTs2UYCpIBvyClGUBuG09Aw8MvC/IYjTfi9iNYtg8AJM9ESEK99kOi3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547359;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=mzETzvZViF9ArE/noaY+X9+iSMh/HE63Bxs4VTfmgaE=;
	b=WXc70yS1Lm3+OVrTAwjcQzuh1P+HWvCT+wrpYk9WtZEG0q82p75FvTjcAw8ZQJaYR8x8
	 dwjj9BPzc+Yrf/PWyWyTq9Li6Ms8vsLQAm6LQdEtKJZNKCNl13zWK9Qu59K8cNJi5iEFx
	 nqMIs69zbQxInnC5BrnxzWPDtqeDImLeiWx3973x6y3RL+Sfl2E1dYOERlLHYzBy8cx3j
	 DTbbriza8FvLAf2ABeHN/bT3KwEbN1A40NJ1KRacScFzzS4bl+OvmV9DlYrtvf6mNuhNh
	 zWSOoQXqQvmWd2ZDWJ7odrz78EtEhiTUBjZl6AQdfQoYR2UoIkKWzDPbZiSzmdZpMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mrwSh4/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA952606A31F;
	Tue, 29 Dec 2026 12:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrwSh4/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586641F000DA;
	Tue, 29 Dec 2026 12:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547359;
	bh=mzETzvZViF9ArE/noaY+X9+iSMh/HE63Bxs4VTfmgaE=;
	h=Date:From:To:Cc:Subject;
	b=mrwSh4/V1EyNSgiGcALNg+9ROcofasPWecTiDpERuXsfIxz6tTNHXzveQglN4+xh9
	 CmK1VBG7LryNopPMNrmgmZICRDegTY50NT0Q7ghkyO0FPRJm/dNbDacIqPNbDS6ddB
	 cwN50ZCmtj0Tm5CJEemnt9iL1krHbliAGng/JTKKrcqYwI1ewqmrEKW8DzcxZ5p8iY
	 klTFRz/PysgIG7alWu23+9YJxpkDJV6R/Oa7sqGeS1aJ4oAb7lb0DOebMjGdMtRsiY
	 3BwB6PUlSYWNrJvL7qHwrESRzfwGC6gm8sb9MhV5H+AUghNZZpy6Fr5Az9qrf6yIqx
	 W86uWpfpN3Efg==
Date: Tue, 29 Dec 2026 12:29:15 +0000
From: Mark Brown <broonie@kernel.org>
To: David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the mm tree
Message-ID: <azOnmw6FZDk14yWn@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="PNraYbM87RcYinLG"
Content-Disposition: inline


--PNraYbM87RcYinLG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  cbb1e21336257 ("memcg: wake v1 OOM lock contenders on unlock")

is missing a Signed-off-by from its committer

--PNraYbM87RcYinLG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszp5sACgkQJNaLcl1U
h9AtQAf9GBt/xRcCnD/YQdTngIHeQi25CeEcbOInxZJxDxR6tXLrPSFzuvuZ5wkh
WVymGAD5eObM/C5kQNdmhOivvx67nx19eN3N6jLFOw6jydZ340OEpN1Df6bkeCUu
PH4sy6Jz6g+ezONz51b+hKNhW9ZJhUhu3tlL3hRf5SRR5sIVVMD04m4X7SZH8/WR
rKAA+gc/pIeUM5cwRYfpnrgCGuTPw+JgyS75ffpDY0VPhhqdoPzumfDWjFCH9CQK
TZ+DYok3Wkq4cdmPXlu/J/nRVEIa+/dUDqiXcRfLr0XXF1oiacR9ceIC+Bbd3PC4
G2JwgU/ydWHtSlLXekhMrSxdhkk+ZQ==
=Xxil
-----END PGP SIGNATURE-----

--PNraYbM87RcYinLG--
