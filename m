Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547350;
	b=4k8RTaftk5imR5fjh8DeKZK6grpwG4crtokze6Wd9XKrYV75zBr0AnRkUht7bcARmr5b
	 bF8KIhtfRdoC+ZcwGnVllPujPhBZNw+mtqN9UuTCBIsjcOjPifa7HGGGYOC4+7ZL3LBJ2
	 LelY9YcRxlwpdZzN4MLbU4Efz4LlLIvh81SBIPKxlR515yNHBcGn45sSmtiETeJWKOYck
	 FVQmbXFaS8D8k0wfJxmnsMSETalPDltH0HT0XdaplKts7RdwdsQEwR5Js2AYJUlHLe3Pb
	 vVuzhqmHpifNQbDKHck7Yf9UN3GEb7Z+hx/e8W71GKRKDdnjwlbzfymqwCW0AaVMLZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=hcEotRAvuYfabvHL2qxc2AmWiHu3IiTFdJ6O+1hu4Uk=;
	b=2tSqa1fW4zcd1YoATVfkG84glUenhvMpoQxsQv71hFBa32uPfeWenpkkky0TObp44adL
	 PXwf61cC4mcr7G0E4cmC437dn+MMd08QkGgpqgR0Yd0ykiOCLqSMNE9VjAwdtoc4rtt0s
	 F30p8873zGE8O3OG8+e6QmERAUNX3x7KlfoHUwaeDftVc5p/C1Ka8n2+7QglnfVSQgnm7
	 n4L0hbeQu3tUSBUGeGQcIu23rNHsaOeYOqm4HdoRQVUUxz04qlBYumdtuxwqa/utfei+H
	 vPeUDl8h4uoT+OoCLLi4SaXbFc5Hqi0hf5o0RXe5D3LHSg6x0LLJjkCeHKiuyDmki0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUaiFAd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F942606A31F;
	Tue, 29 Dec 2026 12:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUaiFAd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D5E1F000DA;
	Tue, 29 Dec 2026 12:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547349;
	bh=hcEotRAvuYfabvHL2qxc2AmWiHu3IiTFdJ6O+1hu4Uk=;
	h=Date:From:To:Cc:Subject;
	b=lUaiFAd+hEf9jX7kiFR/4PJvdzyXnIti1Dh+eU6K9U6tl/CTojLHvcmSD2Pe/TQSY
	 vDpZn9kSuH8J5tMlLV7OVR1SePEFbXhnuAjdW+0RyU71teDe0IhObl2GHJUp4oephm
	 hi30vegFaz5GJAiTvgJTszdJSrUgZjSQd8VIepeA5I5N0LSTZlOwZtyFzzeSkQZCPF
	 GNUPTsZ+KHoo0frLhfQ2OT1kiuxDPkbAIlKoM/O0nZ5TbqkhXoC8YD9mpvgZ2xJJhh
	 hkVXGcN1JiDLKwZJEx4VzmTRXbz4aj+Bo9nSHuFGYgmmCrDcVRDTB/2eKepVA67iSx
	 JIW6gFeoxmNBg==
Date: Tue, 29 Dec 2026 12:29:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the mm-fixes tree
Message-ID: <azOnkjoNIPv5XgCk@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="hCQGqpmdXS/Q0KOm"
Content-Disposition: inline


--hCQGqpmdXS/Q0KOm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  cbb1e21336257 ("memcg: wake v1 OOM lock contenders on unlock")

is missing a Signed-off-by from its committer

--hCQGqpmdXS/Q0KOm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszp5EACgkQJNaLcl1U
h9DGuAf/Wjl2BFUbyCQMa3G/gLTgFT7jL6Q1m4Jl+86YRa9rRbNl1zPio31RqVoK
fZAJoDtuzqfFAU/Q3UvlqAGo+e4RUDiCKigDwm9zDXcez4NAaQjxCAG0vVnlAXOC
ofG4HzGultVsNRTBC9wG+afABv0vkbd0r7R/M+645NgsmjcPV/7MmCBpd21tBaNN
pb0ZQUbw8W5z9AKg7hRuY9vVQeZXtZJKW/O1JC2FYRh6e2ZXq/Vi/zUj5PJ3PAUa
JGiwu4gq/ykbqvbmS5qMHvPnPS+i5OLERgPkbdL0sc55jqE68EQ9jMzssYTWAbEI
G2yEkT2LKr+j5oVBNZWx5iTBCZjlbA==
=vzhZ
-----END PGP SIGNATURE-----

--hCQGqpmdXS/Q0KOm--
