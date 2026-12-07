Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651585;
	b=zbCr1V1QJGDYIxqAGrcMudpqywVX2M6By6aaUZRSvObImGH1xM/QTwJCEAGnnpjkiHyG
	 qysXQAd4tm4/Dr8iqvXSux4/tC9yEsyRGXFqQZSvOprNxsTJ/MaEcqv1SEC6ZC+RGL3p9
	 fQn+l4AE63sjgIaYTXR8nqFP4L/8nclGTLV7lba2mLEgf6FwbyLgeTpBzvCjl7JtS5eC0
	 bchnfKVG+bvC9XstPWjwUG98yVmlHfu5zrmXuUEHcpYeH3FuAdvRqHGu3Gw6I4gCUnDiK
	 9cZ2DXxebDgsAwT4Xz4SJ5LO5cVCYArq8b1Tbw/nNjt1KVoWRcw1vJayeSoxG61f4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651585;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=NRaMxRv5LafXuULOG7I9uRSSwg4vF0x+oKX7NskXuxc=;
	b=zeB1uiK12Qjt/qL/ZkMiijMsZfRhQnEc03Ty6SxC5HQJfywvgdmNvvoaU0vkXH6PTgbG
	 Lp58GDJL7Z5xJmphLmbRlXfPiE1tms8GrjWd9Qb8+Z4jhNFT8sMZRDjIC6xqdhLAabiVQ
	 lpF+MWFFBNdPAjk88UGIC1Btxs4/VI/ue64jyRp3cQwmGgMWPfarvFjmGLPfofTQA0+mX
	 Utbpd6Kwh0DkWm6QTchMGnlkYdwfF4pWePhiviXR0EgDzhVHy8yA7NUmveNwen3CvOvGH
	 VeTmXbYr0D5rXSKVId/TlQVqJV9vmKAsRi+sY3T/vOXvNRCtBRSKTHBK7bIUvbkmbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeN9JVHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2A4606A31D;
	Mon,  7 Dec 2026 13:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeN9JVHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28EB31F0093B;
	Mon,  7 Dec 2026 13:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651584;
	bh=NRaMxRv5LafXuULOG7I9uRSSwg4vF0x+oKX7NskXuxc=;
	h=Date:From:Cc:Subject;
	b=QeN9JVHvqfExl+dn3WwQUqToV2vQRSuYh/ZQLIkLalJaA3L4BCrjdvQqLx4+rABnj
	 85wEONHHvDgPfaDZjMwxkA3X2BFc04wwgbsZg7CMfUTomtsXX+Rjt75hPYGj53CkDC
	 xknN3YdQcPdwGVnroEOonyRaW4hjeqdvKbxrBIMCOjp761oyO+B/i5ESyE99fqg2wy
	 jjWOOnmiWzzplFLcX1d/5K1oyJjID0Qm4MYx4wxW23fvqG0B5t5rAgGBadHIuwRbL0
	 kcvnIQfGhNfr8sYd7Vwgp5nGNf9ht8dhwe/rL9xYVw6RarTTDkwWxbt75c796THyWO
	 IMe8QO6FF4COA==
Date: Mon, 7 Dec 2026 13:53:00 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	PowerPC <linuxppc-dev@lists.ozlabs.org>,
	Thorsten Blum <blum@kernel.org>,
	Thorsten Blum <thorsten.blum@linux.dev>
Subject: linux-next: manual merge of the fs-next tree with the powerpc tree
Message-ID: <axa6PEdeL1kMoX9p@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="neFNrXgF21x/yxnf"
Content-Disposition: inline


--neFNrXgF21x/yxnf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  arch/powerpc/kernel/rtas_flash.c

between commit:

  1e39e928fdf37 ("powerpc/rtas_flash: Use scnprintf() in rtas_flash_read_nu=
m()")

=66rom the powerpc tree and commit:

  26b921a819466 ("powerpc/rtas: let procfs copy out reads")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc arch/powerpc/kernel/rtas_flash.c
index b442937cda310,5ebaee7683efb..0000000000000
--- a/arch/powerpc/kernel/rtas_flash.c
+++ b/arch/powerpc/kernel/rtas_flash.c
@@@ -299,8 -298,8 +299,8 @@@ static ssize_t rtas_flash_read_num(stru
  	mutex_unlock(&rtas_update_flash_mutex);
 =20
  	/* Read as number */
 -	sprintf(msg, "%d\n", status);
 -	return memory_read_from_buffer(buf, count, ppos, msg, strlen(msg));
 +	len =3D scnprintf(msg, sizeof(msg), "%d\n", status);
- 	return simple_read_from_buffer(buf, count, ppos, msg, len);
++	return memory_read_from_buffer(buf, count, ppos, msg, len);
  }
 =20
  /* We could be much more efficient here.  But to keep this function

--neFNrXgF21x/yxnf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWujsACgkQJNaLcl1U
h9CEAwf/Wpt5tSdOKFvloqjvYJmgHZu0Zyfgd7wObV/Ly+8poy8Y9/cZILbNeckB
XnaViPuGp9oCRtCCaTQ7qgTEyeWva0euXpljdyu6f2GI5v0K7hPVK6a+fqLZwSso
63yVkYvAHzXPrLNlZ+qeUMpWJqlayFV0kQCTm/Gy6vdETkoy3D5OQa65AjzO0SjM
9OHSTgX71GXqtHXoyiqCNesjSd4WEgCncohjc51UP1dJ8pQfR39/yzTwrrC/CAF/
yZG50smWnLk1lknI7q0TRDa1BFaGzN18h6VAp0s4MVVDLh8+4EQDf6jByNdzOOE0
HBcHYBBG3GbUd6tUXaX9tr5d7ZSq8Q==
=xrey
-----END PGP SIGNATURE-----

--neFNrXgF21x/yxnf--
