Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255583;
	b=Y+7j/wdw0+NmX276lwMGlTK6HYWe74dEn5cj/TSrvZRwdX5qpkPGCBxj1rRoxI0R8uRn
	 GBn6aOFESKWFFioJPhYmWplHz6uV9k9bE2IX3FKR2uKbR6mVUB2I4wvM4cSO7F2NBarMz
	 5M5zxs9vFlq7nXHLjXSovmQJeALCfevGJSP0B120pKHXnv4bArYOI9KINWO9J4sV9JivF
	 1HxuiXdqLprenYp+u1PtERSWuZw6qEjCyJ65m2TqKSoknNuUm/wnM820JdLZfqNxXnBUp
	 T8zJR5x4GgstHw0IN//0aRwJEe78o7ZGkcdS62VjSpTvOStaF7LxTscpoogND/jhSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=m/kHGTMrkQXNgskH9pLhumswNbv9c+lwUISZUimo4Ug=;
	b=Z+Ueig+XzBpfkhuBakOF4nR+bxvuvcA3hOKVfQGbV9XWnH7xmhwr2UE43P6N81sQoinv
	 STfXVqNnBBGikXvmEKjf7LGDUA7e7xfB8vdnNVxuOzUSJ3CDjf9skh0gU3tJN240saMq3
	 0wU+cmSsBUBOBylH194+al2NouY+FfpBkOWDuQ31DkWcbFl+mhrap1eaNhlZmgiZ7WBiX
	 +V7BMtth8v12pQYDmPAHPJehqAhOriHZaXRDPPgOPztiaUjsG5I3YZLzgUljrPKV5ckzB
	 bKph+32Lh2WxC3g033DYdy1BrMdO9KccJSrViLdVvo27Q2LWCpEkVZ0NNsZuEnKzq0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmIoellr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F93606A31D;
	Mon, 14 Dec 2026 13:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmIoellr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 684A81F00936;
	Mon, 14 Dec 2026 13:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255582;
	bh=m/kHGTMrkQXNgskH9pLhumswNbv9c+lwUISZUimo4Ug=;
	h=Date:From:To:Cc:Subject;
	b=jmIoellrlbeYa45UoA6e9khDg3IedolAEAs/aV2RJLohqE3xkWctZPg10uRztPb9A
	 6epWqMAyTERl3rUXzxTY9s9MQ+1Zol0Ccc195y1zVbzldk/WzI0bPo8JKrDyhilS0w
	 IHDxcOCg+p6sioivYeESX1ZsQny6ZmcFBIq3rsWqn7CwzN0xRKUon8eX5z/d2CqbeT
	 pBfvJCmmL8hy76jpgFJ6AxLBGu9qgRh0PPQSIpOJeSig/GZKCL31Gd4vDIAPnnXmht
	 06jXQscQ0+oF+V8y0H8TigIO3wDg+Lzf9jK3UX+tdwjnqtU1ZZ4JfyutjWC9bslhjM
	 3slq2zxXS84Gg==
Date: Mon, 14 Dec 2026 13:39:30 +0000
From: Mark Brown <broonie@kernel.org>
To: Helge Deller <deller@gmx.de>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the fbdev tree
Message-ID: <ax_xkvwAK2Z-o3zj@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="WJkkw/s+DDYauXMV"
Content-Disposition: inline


--WJkkw/s+DDYauXMV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  2995a6ed38c99 ("fbdev: viafb: fix some display mode entries")

is missing a Signed-off-by from its committer

--WJkkw/s+DDYauXMV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8ZIACgkQJNaLcl1U
h9APkAf8COhWCAvmsg4amMDAP2CkfTwLy0pDfX093R4nVcAD61VLr+BJ6S7JfUdP
wzP4WXRfn/5rIg8n7yjXB8VtwJVQ05+d62cpOEMJ6CZIixgT2BQwvYwDozZCJeF6
BMJ8sDX4yH/yXNlbEle5zljZL6so5gzccPbifcRWDa9Y162neQVJ6aNX3G3S9O7X
gAVeOXUYDMYpDPCGtJJ6PqqIP4Q3TUgygP7G3wCkFw85YTj9xANJm6ystxRvdw5b
aozN6xYg9lYDPw9JCO/booHVQeBOkwpfeSwliFK3yIX9Xj6X8lawjN7bqYvUtGFP
ldcuEoueP9UaZeowMGgNgHbyRY5M6g==
=EAh/
-----END PGP SIGNATURE-----

--WJkkw/s+DDYauXMV--
