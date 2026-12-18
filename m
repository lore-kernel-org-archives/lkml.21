Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613048;
	b=s9TsAuVvBt2VGGVOM3j+aIIavVh0rNdYS+ZYAWStVOLBA99QPLcv4KfFjdHu7VmFLkCe
	 t++oDwC2KGVChqZhvoVUeZBCUxibsNlcAv2W9YzKvkoCxz3np2RC8LcD8N2n/9LxAHFJw
	 WstQJvNBc2JNgBhGnfbIrUi7Wz9wV3obihqdOSYiwoJyduuR2WA/XGT7g4USTQ/xdLYj6
	 V3BplZFt5UJZR1a7ekrDM4OODSktoEupI6Ljm/g3F8lEG13ZvOmHbd8ESaSd0C98Vod3o
	 dqcOZpw7KUuU/HDHVJB+KgCGMlKtTSB7mNDazOHe9sAZ+E8PtcDQeXjPkRZroMtknIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613048;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=h+O132wYUxNTIsQqqPfYf9VUCsstNSCqeqpLZ7MCa0A=;
	b=sp5nqgXaKVvtfnpgDQO/KxL5Zrsz9VrET33zwjsP+OP8fMwmFEgGz3fFA8QNEfdx14em
	 xXUgoM/fqN6GLFMu3ZpeWYx8kGAUDgdQUKvHUURBjjssOCHlCBNGX0Vm+NMk7Lcn3tTwL
	 X+SBkLDCrw7bUvZZkOVbiwMIJNl2iDUoRHmnM8qO6lzzXU4h+tc/AK7AUtv2XNjz3mpUZ
	 D3uDSbnxD9wZAaWv2nH4ADOEkdhIOVe/CH4WqsjgB291RzqlrUjHmlefnoU8khjgFoCDv
	 SkNbAXaFqfm8QZch+SZg4LwEHyd6kl9c0ADpg+wmq9T0GRyr98DnsuZ3u4ghj8KyBUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfBfk7GN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB91E606A32D;
	Fri, 18 Dec 2026 16:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfBfk7GN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAAA21F000E7;
	Fri, 18 Dec 2026 16:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613048;
	bh=h+O132wYUxNTIsQqqPfYf9VUCsstNSCqeqpLZ7MCa0A=;
	h=Date:From:To:Cc:Subject;
	b=HfBfk7GNqLXlfm3UeHbPQ1Lr3s45vuM8WUunEMoC+EqM1PS1Cu5NoW8vj+oawkCEK
	 UnH+3NvO4sifgFvB3FTvmKRzMCka0FoPF+POCUwqwrE6anQ4GHLJHepiywwDkg0tRn
	 CD6rWVHMzotnUPryMUg6X6NkRr4d2KKBDWNcnM1xzY4ATopPYgk/gU/xRER9bClUnf
	 dI/XNblW9i3Px2+iZhVON8RAgefWksr44G8HnnFszerVnPDyH2YtcyM62/S8WwQE3X
	 mw2/6ZaFlreVzDOu8AuQrXzrs5AkYN/eWZYP+QO5CTjNvD8aF9tsbuRASl9KzkRESs
	 WjAvoe/2QMJWg==
Date: Fri, 18 Dec 2026 16:57:24 +0000
From: Mark Brown <broonie@kernel.org>
To: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	DRM XE List <intel-xe@lists.freedesktop.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Soham Purkait <soham.purkait@intel.com>
Subject: linux-next: manual merge of the drm-xe tree with the drm-tip tree
Message-ID: <ayVl9N0g0vZWv2zt@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="aSfk3PCaez7QW+u3"
Content-Disposition: inline


--aSfk3PCaez7QW+u3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-xe tree got a conflict in:

  drivers/gpu/drm/xe/xe_ras.c

between commit:

  364c28ac3339f ("drm/xe/ras: Skip page offline processing if page offline =
policy is disabled")

=66rom the drm-tip tree and commits:

  a9da8a6d742ed ("drm/xe/ras: Skip page offline processing if page offline =
policy is disabled")
  aafec03208f05 ("drm/xe/ras: Fail probe if page offline list is full")

=66rom the drm-xe tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/gpu/drm/xe/xe_ras.c
index e1a25b2c0e00b,b759fb11de6df..0000000000000
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@@ -1544,11 -1594,16 +1594,18 @@@ int xe_ras_init(struct xe_device *xe
  		return ret;
 =20
  	/* Fetch the offline list before queue to avoid duplication */
- 	get_offline_list(xe);
- 	get_offline_queue(xe);
+ 	ret =3D get_offline_list(xe);
+ 	if (ret)
+ 		return ret;
+=20
+ 	ret =3D get_offline_queue(xe);
+ 	if (ret)
+ 		return ret;
+=20
+ 	xe_drm_ras_register_retired_pages(xe);
 =20
 +	xe_drm_ras_register_retired_pages(xe);
 +
  	/*
  	 * During probe, process and log any errors detected by firmware while t=
he driver was not
  	 * loaded. Critical errors such as Punit and CSC are reported through Pc=
ode init failure,

--aSfk3PCaez7QW+u3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslZfMACgkQJNaLcl1U
h9AGuQf+NruCH4vzO99u52qKv8dpFwla10Gc9fYIraFBGmVjYW7uGARP5skIV6Ws
7Hulv7b2i4ymMDy9MR8hLLB3Tu3y5khdMYzb0/xD9g4aNp2Ho8cfFWLw6W9d3Q7Q
IbshaVvTBgPTFK5Kn7tI+PR3H9zorWwJ5ex/SbbWANW/fGbH0xfJcXdPip5oSRAo
ewMRGjx+HKvktrsJ0/+zghtnxJ+AfVeqVnvMvFiF6dk+3obNUQjJdMEumwdj9KLP
p2BfV7pEC2IDzJhFuQ2hI1d4xG1W/XZ2DAiRAz8HuO6d5YUY+nypASKjMCvOcCnc
3aK6fp+w6Bxn+jUCiXEN9m9rsQ+CYw==
=uUv0
-----END PGP SIGNATURE-----

--aSfk3PCaez7QW+u3--
