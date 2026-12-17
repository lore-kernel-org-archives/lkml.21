Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539528;
	b=IVNWvbvPE2Ihnn88dq9eAqO9RjzHem75XS4bzPTUgKPWtFC/f3NLY1DQv7N9ohYeLRc1
	 Spg2xzkQ08rp1ktLEVodAVf72dUz/20WD9nl9MoysMnYVR0NWSwcpm3OflqMRTyeD/R7p
	 wO9RkTdj2FlCtt+oWMOg5S2Q7hA3Hy7KkoR7NDjFH/p4viL1C3lDWgHlDjSfGtoD9UiAA
	 vMpu8BIzs3WXsCIcIBuPEv9S5Wkn+fowIgCmSMbaTOBGvxZ9ZHLkreyXbEuJtRyyFJmas
	 acGDedA1J2pjfVdrMTcZVvssvXmiBnEkbI2Ae2UTcG8KwHISpWYq4d+zdEjMe0sbcBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539528;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p8YF9x2919GxUpHEF0WC13h7iscuEt98E0jxmyz5ZQA=;
	b=RqSygZI3TS6kpE5gEgFDDeK3z8zHTbB23qK/LKdykmG4OC4BfLJUig1+Gwys4aSt9Wcg
	 YQHF+Q9ZQqwdF1wlpwpJ7xSNtUI1puXVCTJuklpZDF07U3mlLvSkLoHFgh/N9LTTT+aj0
	 qbjeewJc8OqsjXfar0lkaSwSLFm9Ee8ZHt+CRTz4suWUGlgIWBk5ZXf9qvJZimPqVcQh2
	 6mbYewoc7dxamT/hGT3SWWVm2kU+gsT/KufiCXxHmtzhYMPIt9MaUpzQba+pFKWUQgFUz
	 nmY28DVdYcXUiEOSJMsHL9IMsHWT4bsu/IeojvhjmOjHDdSbCwuSXBU4nLV5S87krfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiFfEMFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ED7606A31D;
	Thu, 17 Dec 2026 20:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiFfEMFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9A21F000DA;
	Thu, 17 Dec 2026 20:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539527;
	bh=p8YF9x2919GxUpHEF0WC13h7iscuEt98E0jxmyz5ZQA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fiFfEMFdZwQjiFymVIdxz6LcfcRC4bymWD3AhwtB22PpynZNLbfPjsSLxdJ+aqemT
	 hDukazav2//DilgRm3D9BZg3WZqp5mwMC2pI6rs44SxQUhgK6LtwBn1ifR911Wfcid
	 ol03bJAxSCRsc7+q2F+5UyGZVCUlVJbPmMbcgCWrCVMpuEfB96RezFrh1xOocolyta
	 lvLPt4SDKGZnpeUkRYNSRIf1qhjTqbHJ4Kw0uDnEXm7qgz8q3CGBYBufh9qEgYjYGE
	 S+f/xMryKAK3u+RGr9HMwtuYtQRTg6W6y1x9LiNqtqfApJppIZb/QfdtSdn1C7xEMh
	 seQp+th3mAWVA==
Date: Thu, 17 Dec 2026 20:32:02 +0000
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
Subject: Re: [PATCH net-next v4 3/6] dt-bindings: net: ethernet-controller:
 Add use-ncsi
Message-ID: <20261217-proactive-widow-c9585df14625@spud>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-3-5b09ed224277@9elements.com>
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
	protocol="application/pgp-signature"; boundary="7hmfwLA6z3xs93yo"
Content-Disposition: inline
In-Reply-To: <20261217-umac-v4-3-5b09ed224277@9elements.com>

--7hmfwLA6z3xs93yo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--7hmfwLA6z3xs93yo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRGwgAKCRB4tDGHoIJi
0o7yAQChQQWRI8KWNnhFrhvfmhECDaCujUSgFIShpGBWbVwT+wEA1sFClpDJdW3s
vrZ5rVao0HlnC4d1+eTdup/DCMWwwAo=
=5aZE
-----END PGP SIGNATURE-----

--7hmfwLA6z3xs93yo--
