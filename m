Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388690;
	b=pErN02dFr9VW56Vp0f6fDoQpVXq0JylWYEtBk/pHPQ4C+Iu7GTYvLfIpmIxVwpsijyqw
	 h7Nby7A4EJB1gLTshM/7gggcYot8Wdjm33lrxVq/YNZ/HSasn3lIPXflXHUp2IKlUV2bZ
	 mUZ0Z1v/p79BfimWAHprz57NbRV/vFUNrU/+4+hOTWpgGrdFF+eEKRuuBSejNvt2M3VYa
	 Jt34u/Gy5bjvAgF3dmKLFSj3NSiQV4IWGucnfvQ2L7UQNp7M6mhdAmX+JNsjIw+P1TUuT
	 L0r3zTkoZ2x4gtJeQumXf5/TqeoyY+Oh20nzeVpJ65ooqQTILDgCsrx9xiVJo7nnvxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=NRKcMqi6Q3zgRRoQ8Zip84rd9Ul9r2duE3rg+nFXQEs=;
	b=b8RQg9in4noImavawJpbjPXLnIpM51M/TNShITOZLyKFJgWv9zt+blkM9GNmawoVghR2
	 Y7aKVqb6kOfX2KXIOkVkX/ZwD6mpMoypqG1vuLh1MhkTfJbBLmyOWLuivnBFdi1NdYnCl
	 ZAJrx46NJyaj9SdbEIh42moYw77+ZEYMad+7ZePkYwcSALKDjrqTTHf1ef0CXSRF/CN51
	 Mg806eHLuZaxDNjvd+M24HuuxvRSNSemZLdPikF8FBYaL+6YTLFIccDIajbTAIzjOip8A
	 +9Vviw4Sn++S2llNzYiDAJd1fcgDMS+yWotjiCUFVCVkMIGqofavMTsNImRF8znEVUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFXSOVg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8051606A330;
	Fri,  4 Dec 2026 12:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFXSOVg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0191F00A10;
	Fri,  4 Dec 2026 12:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388690;
	bh=NRKcMqi6Q3zgRRoQ8Zip84rd9Ul9r2duE3rg+nFXQEs=;
	h=Date:From:To:Cc:Subject;
	b=SFXSOVg5RE29HRYDzCHjZAIDn90GjHAhbmWQMmTCOpOdKOSTjNAnviJCLa4QTX5U5
	 cnH2KGqgXt01hZvSV+ptQspdMJwBRRncLk0SvmgwS+VcVO+pab3xJ4HvguY/m1TmF3
	 oCTAfgz4zggU5s9nnbYJAoiRtwr9jlS2ZRjGMJvQ66ad1UnVp0cJpyGKu8Dsfp1TeD
	 DlcnfTNfIWgGKpd79hGekqdUsfR1cf4EAm/eG8S5YHE50KCldRFGUiFZAzFlsbqvkb
	 Btyl4bObkVHaW86O/F85fLgi79c5RUARqWxtFsBJ7HVQs0t5eC/EL56mPjYjIRlW98
	 YZlngB94G4wPA==
Date: Fri, 4 Dec 2026 12:51:26 +0000
From: Mark Brown <broonie@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the gfs2 tree
Message-ID: <axK3TtDXKK7AYzCx@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="h80uXPTBLfvMCFZS"
Content-Disposition: inline


--h80uXPTBLfvMCFZS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  3614596e0f11b ("gfs2: Fix the inverted barrier mount option")

is missing a Signed-off-by from its committer

--h80uXPTBLfvMCFZS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsSt04ACgkQJNaLcl1U
h9AXYAf8CEzka8DtsYkioBL8f6LvpdptsZ1njPpVM2mzmk5oVOoWdmqvqnDsXn4O
1aFeNVxfDH5CvqB/QDnzWcbI2CoIU3eW0ehov+KsR9M+rSZuZsJXbBRgp9oKpXWy
SDKsrNXbDfnY6GiiWtTtmRDNT2yFMxbbYSA8iwSaIZvbOSvLyo7dR0v3NNpUP6df
So8w1r4RdjFM3IjxLC5l14tJIF5qIfInzKsYj+GlhKIhUu/ewlciPSFezcCC5dYK
4ltSdNYhXZOX8KMNZWwad82gNXBYUiaB1gs+3qGE1z26JZZPkmwG8S1hNKMsPixf
1dspHLB1O/WidtTyH3umufG2N4NgWg==
=6iwn
-----END PGP SIGNATURE-----

--h80uXPTBLfvMCFZS--
