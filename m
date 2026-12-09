Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824810;
	b=xPfiIy0a97Pa1dLjv1pz2qTxeeWuL4rw3A+JwJnMkQTDdnvS6MvcFoxaCYuTbtAMniK4
	 wupixwK+wL82R3FxEacpLh+mzLfhv+frFbNwQFjfQiSZwmfeP3nJ+kZxO6QQLgW3OtmYG
	 /2iIcpNzkTTtD8wRzNzqIOwY6spqTCvynHZ+5sV3mErXRaRsvEPDTqQeZRccU+1dhbSy9
	 iV/ra4nH6L+gL/o9fhrCEZEuXQuOkIkhyEoyaslS67iWHdjRHkILZ8V3ZzRWSzcfeGJiJ
	 6hzU9EGD/ldDg5txmLbX1FCZvsTBgJc9BSJWAtKa77+qAIoT1dEqLFw6jAzQtx60ZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824810;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=rXqS3FJnx2c8qUBct5Po8QezZnhitPUGqzOgnkd55V0=;
	b=jp8lyA4uYnAuqAO6ZWsI+MbUYxrJAW6uCQDLHCRUdUW4VaNu3nyaeR7Aq7bg946Bwu4t
	 26tAEiFfo0VYSNlJ2JNl0/dlfMXhUydaMM1Net0ThaZP1ioeBB37deRFZIoDeadW/NsfI
	 +TVul/76b7tK6X2aPp3tNGcEheGkYs+QS4ZdskPG4UXk9BEFGyWJtF3+1UeWDRASMRIDX
	 7yRYSqF+vMlirwurRVvEOGVMmtfj/pe9VUBDbpf4tn/1+A9iYgSTd/OmAuy+3IJu/eScw
	 ZmNQf05u8cdYZurJxQ3+icaOLxra3OxENtPiai6kVlGG3B+K6aqDh6E83gUEY0XrCTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGwn2ZPQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F7B606A32F;
	Wed,  9 Dec 2026 14:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGwn2ZPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7E211F00A06;
	Wed,  9 Dec 2026 14:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824810;
	bh=rXqS3FJnx2c8qUBct5Po8QezZnhitPUGqzOgnkd55V0=;
	h=Date:From:To:Cc:Subject;
	b=iGwn2ZPQ0fJHigDhHh8CDy06rpzPBkV3bn2Fm2ZCKpMZoggNELLhmHT26qgOkayMu
	 LJZsY0H6s1UHFaRoh6Lmpcu9/qPuLgwYz1roxnHatmhRaXB6L7iE7/pzBvLVeC+FGm
	 A0oVyvCtseOYe84QducNZkFAZpcu9lxgrDHBHM7jFM2gCxoxbvA2J/foaY+rqB+s8Z
	 WhxwKhaaj8k5qo5Lmr6NDxIwyFR2adZQXfwm1CSOxzU4A7rEOutFPDoGm1GqQbTkEK
	 XBuCYFMHBZXO3duXiAKfUmmbhAsNyi4XVM0KP5fi7tC9ya7Oc3lPAphYFfrd4j8gV+
	 x4YvU4tTLtFKg==
Date: Wed, 9 Dec 2026 14:00:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baran Tuna <barant@fastmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the jc_docs tree with the
 mm-nonmm-unstable tree
Message-ID: <axle5mNgU8mC1Tn4@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="tFduszhPh+zUxnrm"
Content-Disposition: inline


--tFduszhPh+zUxnrm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the jc_docs tree got a conflict in:

  Documentation/security/digsig.rst

between commit:

  9fcf3f9543969 ("lib, integrity: move digsig.c into security/integrity/")

=66rom the mm-nonmm-unstable tree and commit:

  af3f43204fcd2 ("docs: digsig: fix siglen parameter name in digsig_verify(=
)")

=66rom the jc_docs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

[Deleted the file, which will have lost the fix.]

--tFduszhPh+zUxnrm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZXuUACgkQJNaLcl1U
h9AfGAf+NNrksamAIsVPBgZQ5fatvvgvecA1uOSLxGtiD+bY+Lt1gJ0nS8CBlek9
FCWIKyw+0p/In9ZegvNbaAuPHJtaFMcK3dVQ6/QrKeoBugMinI8v3JjDAkkeXXHT
0cIpckr/w6vrbmg+Cuf3EXXxWlaxfnAKRwfjfX3R5nzWXOSDvTqQjlSXtriDuxZq
+j5CKHv6CBNT3OpK69KD/Gqaf54lDVcT4Xo9mUk43ym82XEDsl88NJM4i32jktBw
lvR5dVmV6XZPHNJFNtE+0UTiE6t3kQm5Gtldm1zzR/EQNhHbCpu++WyuwbdnFDby
nJzgtCKIOqCq58nuAz98S/PmOoQupw==
=xlUA
-----END PGP SIGNATURE-----

--tFduszhPh+zUxnrm--
