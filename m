Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758305;
	b=PHtvd6cdS6XeumN9o/0MUNXE0WsJ5O2MfCTT+8Pbi4OC8Tggyj/yrPiaWHS27OsqAkhv
	 zc+N3KqPID97lglezEwYFr1UsO2gv7djIw20XADywqb2scjSWFyNyaPfEJX7rAFrqnYh4
	 tgKq9+XmzmQntBSrcSUGgRc+e3CDqnesBM3KypG58qBMJBNqqdyLuqAA5ehL60mVZNtyD
	 o8eb1BrC4EuJNRo/tOJtXfCxZduen0PLkMexRKdc1uPWfWj0SB3+R1OV5BRO8q+nO0+Me
	 /1X1y1bQQIPeTb1gmwm7LCBe8fTMzYUdRtkkm4x6dZIz4NEjTZWVpwJghC7fmX9oSmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wiogHTePqFIuaHL3WHlgc7EMOJwLUjFsQaV35MBfp3g=;
	b=XFCB12fNYBlzLQlBCdW4cWrh9LOXIYgR+yg+t+HlxOkJ17zKnOJYlV24pI1xodMnNUnQ
	 GeICBbFv0mMmPCFxoEj8cuPuzeZubrbJQL/2Ms/B1aNITrP04HyX/1cWyIKPkosPyO89R
	 4NT14cyaMCSnqiJ4j0ETaPvV5cYWQOQLjd1cyszOUaAA9C+FZ/daixVnK+WcvgRh62U6g
	 /bamgr5goBndXEkH3yBk+txkBTeOD1Un0fw3jfTwB0cageSe59p9gbb2gZ2GDh/J46Mpo
	 NaJEuiot6fngPTHVclTIPPce2JMILvcP+w9bYc2f05KOLD+Lp4QEdkHgJCus2IR6/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy7Aa+RT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1750606A32D;
	Tue,  8 Dec 2026 19:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy7Aa+RT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94531F00A13;
	Tue,  8 Dec 2026 19:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758304;
	bh=wiogHTePqFIuaHL3WHlgc7EMOJwLUjFsQaV35MBfp3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cy7Aa+RTt8X0evKlsXHmBE3eGGgXu4cjrrsWc6klephztJ5dJBCOFvSRcmfv+c1Vx
	 MWqCUjHo/S6/xCyQQ3kwDWypMipE4XlzCERIa2vxEG/avco43dSdACjPKCJGZlqTzv
	 ACYfPssv1bW9SUxdAJ5Kye1yvvv4yIPKP72lJDk5yA5XrllsQ4W3w8Hlce6f/Ji6yF
	 8zySFRSkvg+uB2ycxZIgletrd8vCDFHJ3ShY137+vzPxVk9iJdOXKrb/fvh84bPXQ8
	 mVodRh82v9fr8hOhAkl6+3jhze4Mu3kav71/7WVcwP+oANEryp8tob6999GdJqYRxL
	 Omelhbvnf/7Lg==
Date: Tue, 8 Dec 2026 19:31:40 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, arnd@arndb.de, daniel@thingy.jp,
	romain.perier@gmail.com
Subject: Re: [PATCH 2/4] dt-bindings: arm: mstar: add the M7642 and the
 FFALCON 65S535D Pro
Message-ID: <20261208-caress-richness-4338e41b2615@spud>
References: <20261208073144.2257688-1-emfox@debian.org>
 <20261208073144.2257688-3-emfox@debian.org>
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
	protocol="application/pgp-signature"; boundary="DBgXFzadGn0bWQ8r"
Content-Disposition: inline
In-Reply-To: <20261208073144.2257688-3-emfox@debian.org>

--DBgXFzadGn0bWQ8r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DBgXFzadGn0bWQ8r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhbHAAKCRB4tDGHoIJi
0m+JAQDFKWCC81cBfsDNKSK0TE9AaBEjKjNqsn9bu8g1QbwzNgEA3DE/ctusXRBs
tCG5vw6P2uRzWxS1OZjDMo8BKtzOrg0=
=FAkl
-----END PGP SIGNATURE-----

--DBgXFzadGn0bWQ8r--
