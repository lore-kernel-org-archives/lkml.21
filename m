Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738698;
	b=hNsdMlwDyuG4ycxBEgTeGO6wY6BcRZwJtYAoCIrb8KIjf6kVSxOx7k00L4Uc12m4dJF3
	 2MIG3h5w7BURe+ed5nggn6GiwQ8EaK7jOo4Gj5mOaSDYI0WbJm8ltViM/VWQHfr2mha5M
	 9YjhBQI5Ht4MZJTsIjKffysASzujWhq47SkU8wj6SBqtkUv715q57px7cXV50yo3VfrB6
	 +Ks4/Ll+b9T2eN06xMuaicarwK1Y2Oz5GS/J6zLGEjB6KJa8R1APJkYWsWQLLOa8wuB/i
	 He69B0zCjHx+pjStxW5Tysk3hXmKYrADMvtvkJcAikkHK7MH3bubGI88CjslTGRuKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=09dOvf3M6wedeVq3Hj/bse48tMZ3mUHDleUGpUCFcNw=;
	b=Pf2wOTzO1JrXgYITt4ggQFlupMUII0Uj/v/MR+7g3jNQEVB+o01+mREiSNEP6ZINf3pY
	 jq3XWH1skurMXgIcKfHiAT2dCLMVi7CMdEI9AhH2v5A2rMIwkKCEJgMqVcWzjuDCwCCCO
	 6pdNp555f2HMdJmf20z7HOR0rvljMW5oKdltlQ4KxfswfnapuxlkIXAQfVQi5PbnKNtkp
	 jaUYwj3qv/6taHevIJDy0VAiNd5EhtGGZl+71IQpJGSoOJgvdd5VUbtwFIE582jfMHMqQ
	 clt+GuXlub8ntuJRQI2GM1Aeq14k9VfIZTZLxuESOsovIaRp1/iuf92uW0yQsoi5hzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fy4Whaq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FA5606A330;
	Tue,  8 Dec 2026 14:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fy4Whaq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C4D41F00A04;
	Tue,  8 Dec 2026 14:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738698;
	bh=09dOvf3M6wedeVq3Hj/bse48tMZ3mUHDleUGpUCFcNw=;
	h=Date:From:To:Cc:Subject;
	b=Fy4Whaq0ZLnIlPPtUSZDJeg4I27Ku4WWZtVjz/h3T5p1R5aQ9yIqzozYnxQHd5Omp
	 xRa/Xp4LcGEm1y3TrM4+kMVrRYT+0SLfoZJ7jv29CdzTcTH8tDGlzWCf23WxcgGAmy
	 6rWSKSz0ypukBkBXzL6y4B/vKhwH+DhhzPmoDh/M9W8vnqoHLwzIsVZLqd8/eKoMJG
	 t/M/QDLkkdoyzzTsK86Em329RQp2iRQ5o2o7qApTN8V32AKD1ebamimcUh2vdK1MUC
	 w/PzKLQAqR/9Wu5aiCiGUqZRcyRQjUCueD0zs9cFVtbKhhtn4AAH+1x5QNEXIJGaeX
	 eCbPzVvopSf/Q==
Date: Tue, 8 Dec 2026 14:04:54 +0000
From: Mark Brown <broonie@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the tpmdd-keys tree with the vfs-brauner
 tree
Message-ID: <axgOhllFmMLhPlyz@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="AC3tUmgsfhcvEabi"
Content-Disposition: inline


--AC3tUmgsfhcvEabi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tpmdd-keys tree got a conflict in:

  Documentation/core-api/index.rst

between commits:

  d6d5b8979e5d3 ("netfs: Remove folio_queue")
  ca90a27f2d942 ("iov_iter: Add an API document for the bvecq structure")

=66rom the vfs-brauner tree and commit:

  f2ca43e063d16 ("lib: Remove assoc_array")

=66rom the tpmdd-keys tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc Documentation/core-api/index.rst
index bfc2f1afc2851,d56c60663b0c4..0000000000000
--- a/Documentation/core-api/index.rst
+++ b/Documentation/core-api/index.rst
@@@ -38,8 -38,7 +38,7 @@@ Library functionality that is used thro
     kobject
     kref
     cleanup
-    assoc_array
 -   folio_queue
 +   bvecq
     xarray
     maple_tree
     idr

--AC3tUmgsfhcvEabi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYDoUACgkQJNaLcl1U
h9Al5wf9HUoxPgeLwVn2KXTb3L+FzqSUd9BJk7cm/QJ6hGQAU4QFiqrrl8ApW8cu
zNRDDTNJH504tKMTZUN2jlFV0Kv9aUGqGy18LVmAnc+MJIz4asGEgv+t8JMz7ki8
QEeDJ2lRMn1XJZanrNDudyKKnZ6+MJYW17BwbjnhVReyOjNpTJ3PlS2lYSbVFEcj
LzYpoK8Fk6730gDKd/Ke61cty+1wW7yMg1G6bjgIL4Dcm/hWvEaGABa2B0caLMA6
OjTzw8La8wDYf4O/cm9Z1Vv/4hMx4CaS5U2cbMy37JK6Am6ukh2XDdj9J+O1X9W+
oXQS18vzLpDvPEH+pSqdHfNKiLXfZA==
=7x2k
-----END PGP SIGNATURE-----

--AC3tUmgsfhcvEabi--
