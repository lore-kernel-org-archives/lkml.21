Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050913;
	b=O0nGeWFdAxQEwtMjcPWnWIZxiIXIkEL/5IsOGdwE6V3lMPA2LbqjENDjbv+h4CaC9sHI
	 hbw78SNcyNhnzDhS+XfnMXF5GkVvjO2bNrR/C9m/wvgMmo9eO7qPabS0irXaJMRbUYn2h
	 8jxrGJ9algpW3qKo2HXBXzJGCjbmdm9ehoxHudV7Y/Vp+XAXp2fHVTfNDw3LL5jNqtY92
	 EvzXvecI+YymB/LEv1TM+U0RQcjCcnpw1gUq7bRpGBBWMfauzFaW+KlgyKUsER0W7G6wP
	 0CeYlxt7xhvWnHC27AHwl3TfTVC2PTBVV+K7RL03WDZXN6p54pD8TAwR/dE3hV2nPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050913;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=CVMcM3ee+fQLLq6+hFtYwzcrT+8X1L2f2wkCspP52pg=;
	b=QkNx5rQT16QowK5gNvJwzs2bLPO7d+yilZaO3iFZ1qJejC0gZjKCQdJoRVP2dWeH78BE
	 U6N2OANjyFOWY+JCwapn1Gce0e7Awy2tmeNfzuD+BBibYCfB9qmn6rM1XvwBhUDqJNrW6
	 /xJjw5Xm3NJLpNBlaHw1WiRwY1YTxuk/DYURUa4KuJAhimC8KmkZB2/2L4/RUz9k9pqXo
	 3/55MxZEUlK6x2HqAJXAig0wMrtSsOyo3OfVH6savh5gkbQcXSLoXi/Xj4ywU1vFe2OW8
	 EnaYjSFWtecOgTk/DM1jLqNWaBjCg05Yej4SUpVdC7cZdkt+IE+DpQNGOr7ewYDlqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWsxqhj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53C1606A320;
	Mon, 30 Nov 2026 15:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWsxqhj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE531F00898;
	Mon, 30 Nov 2026 15:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050913;
	bh=CVMcM3ee+fQLLq6+hFtYwzcrT+8X1L2f2wkCspP52pg=;
	h=Date:From:Cc:Subject;
	b=XWsxqhj9zd3CRQ4V69I9W1f3MiuZ4H75+9+DziBgfx/FEDNwhpcvJ1vAWJjLRQs7W
	 oRW2GndrBm1FIrRI4/IiPfHSmHp3z//x3FZXH43jaUv3hkRBe0jxOdEkb1y+eHvFkM
	 neQ1SxYPN24Yjxdit91B09bK3O1kJW6PMMvupTYaPBvGn22up9PpXORkmc/kZHeg/C
	 X/ZJfOE6sVwKaYiDhMW/Nofh1UqFhq7+4w9qDumpuPnywvLYHgPC71VEjexo+sdVWM
	 u3HdYvf72DkcEQoqsktSDlRgUPSq2q9hl0/v2d8NAtIeuX9VG8wywdUXaXTXbN8mr1
	 7m94TIJDC41GA==
Date: Mon, 30 Nov 2026 15:01:49 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Amir Goldstein <amir73il@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the fs-next tree with the mm tree
Message-ID: <aw2P3X3XuwTCitGf@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="zKjhc7X29yQfmLOV"
Content-Disposition: inline


--zKjhc7X29yQfmLOV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  mm/filemap.c

between commit:

  caa76be2dac5a ("mm: report all-zero cachestat for DAX mappings")

=66rom the mm tree and commit:

  f9b088d910e88 ("fs: add ->f_real() file operation")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc mm/filemap.c
index 5f0c52939805d,beb15d48c5dfd..0000000000000
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@@ -4826,11 -4841,8 +4834,11 @@@ SYSCALL_DEFINE4(cachestat, unsigned int
  	last_index =3D
  		csr.len =3D=3D 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
  	memset(&cs, 0, sizeof(struct cachestat));
- 	mapping =3D fd_file(f)->f_mapping;
+ 	mapping =3D real_file->f_mapping;
 -	filemap_cachestat(mapping, first_index, last_index, &cs);
 +
 +	/* DAX mappings have no page cache; report all zeros. */
 +	if (!dax_mapping(mapping))
 +		filemap_cachestat(mapping, first_index, last_index, &cs);
 =20
  	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
  		return -EFAULT;

--zKjhc7X29yQfmLOV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNj9wACgkQJNaLcl1U
h9BfHwf/ZjRajUPFsP8DtPMovXhFVHAg0aFxK/J0eEdli9czysiXYBCqQSGIBX1n
udut2E88CuVA2zo/sBHX9Wj1tEYy3RkaQHNjZ8sOf38VbXNH14yQfsGKMoCvzUHd
getQ8n71PLY21icisln8h6im9vgvbbwa4RAmILMYhpuWN4Vh71oCiuz4KBMC27CK
caH2Vq9fJ7T4Zb+gHR5JWZBFxrqIwC2zW+VhSL/SWK6wC5BP19DoHrzals6ABWM4
SI87tm8vUTHAoErG6yFGoMkNGgvRM8k/fgteYqmoGgUo6C9syUiAADSoT+RItSgc
cKlcqSeeX0M/g5WfWuyPxDC0MD0Osg==
=nsBk
-----END PGP SIGNATURE-----

--zKjhc7X29yQfmLOV--
