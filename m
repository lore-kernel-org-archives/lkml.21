Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217422;
	b=NWJgNM59nr7SRNgCoqzqjBvVIzIacClv+aLOqHMqb5WjCkgebCjEc6TytB2EnK4WFmiP
	 lD6OkOj2fHs4RQg5Vkcqta/ufVRti1qG3c1Sku9b5p2TlUbi7gZTsUoGVmVF3APo7LQ/j
	 DTakYIC0NdWp+SWRzjhoND/+3UvMFYCkHh/rE7japi1/2KqqZKmodOiLPfJcsHI8zI/iA
	 BZngTW+OPOWUf55zrL1NIEee3ZNenEpRDO1JyHvK0XiDI0igZLdu8HAt6pXSZ/NCY8YAP
	 k9de/R0q1wMBx2sAUsnWgmivPmysCDHVonjrN2vfwAWmP4HiSeuKSQkc1fs/UkmkFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=OvU0eglD0yQGQca3FiwSlOWOhnAqN5d+RgTaoZgEl0M=;
	b=AclS95pVPpP0pGROIFdU8pAUpOXMeegSd5MrjUHHeNS9neyU5v6Soy1KXl2sMYRg9Tie
	 lacmkOyGlygDSKhH2XqcHLXFY+QXikT0r6avEmVZTw7Xi5m7CjHjxVIj5DhkAqZN3cnMT
	 UONNx06Qldv67/X6xQ1AUyoSjwszOaMDvM3HczVPW51WM0/lb+6aSOGbGwXhIQ6nNfH2l
	 sw8zlYJ4FjVP1Ec5x2LuBEUMgsaSWV18vBuy2VJ+Wk6ecbPjmKzb+18cDdPJAP3tRGYDu
	 p9dEUWGSy6e7B32ceJ83uqpxgHNjzYua70a5TXCuQ8w6UoZkxcvMMMIEKI4M/Q6BcWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGpfS0Kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91669606A31A;
	Wed,  2 Dec 2026 13:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGpfS0Kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE721F00896;
	Wed,  2 Dec 2026 13:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217422;
	bh=OvU0eglD0yQGQca3FiwSlOWOhnAqN5d+RgTaoZgEl0M=;
	h=Date:From:To:Cc:Subject;
	b=XGpfS0KxWs5wy+hr/4gBKaZj1g/fMuM4OFngM35UAMhnEYMz36nfOpdtuxOydiZX5
	 8sc/d+GfbFKuJq+EQy4CefvwqzwVkdhrnvVW6tkyd11BKuZF9G0AsEpPm00TCPTIB3
	 pzu3PNmsWwt867jIs+lZ8FQb1tUUD5+3yYWdrH0F4gnMoFmlOc2VC95oVwz+AtffXi
	 3Ijn8mq25Y0ZLA/2cszdyeGl2ZDI3xFsYFgOMqLUkt1/TKN9AKaIgq1FBHX5pgX2hq
	 /0apOml6AL7k3sSxn9ymd2an4dP8EmzqbvQKtUpTVGwj0x5IQBSbuB8IWliCYGajHm
	 /7msfo5/r1qqg==
Date: Wed, 2 Dec 2026 13:16:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
Cc: Intel Graphics <intel-gfx@lists.freedesktop.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Osama Abdelkader <osama.abdelkader@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: linux-next: manual merge of the drm tree with the drm-misc-fixes tree
Message-ID: <axAaSgBp9AknfglS@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Mf0MDIPFFHpR9K7G"
Content-Disposition: inline


--Mf0MDIPFFHpR9K7G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm tree got a conflict in:

  drivers/gpu/drm/panel/panel-raydium-rm68200.c

between commit:

  69623df21da0b ("drm/panel: raydium-rm68200: Set prepare_prev_first")

=66rom the drm-misc-fixes tree and commit:

  9ebe0565cf49d ("drm/panel: Use managed helpers in Novatek and Raydium pan=
els")

=66rom the drm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/gpu/drm/panel/panel-raydium-rm68200.c
index cc87f587ca78f,07de94ee45606..0000000000000
--- a/drivers/gpu/drm/panel/panel-raydium-rm68200.c
+++ b/drivers/gpu/drm/panel/panel-raydium-rm68200.c
@@@ -360,14 -343,13 +343,15 @@@ static int rm68200_probe(struct mipi_ds
  	if (ret)
  		return ret;
 =20
 +	ctx->panel.prepare_prev_first =3D true;
 +
- 	drm_panel_add(&ctx->panel);
+ 	ret =3D devm_drm_panel_add(dev, &ctx->panel);
+ 	if (ret)
+ 		return ret;
 =20
- 	ret =3D mipi_dsi_attach(dsi);
+ 	ret =3D devm_mipi_dsi_attach(dev, dsi);
  	if (ret < 0) {
  		dev_err(dev, "mipi_dsi_attach() failed: %d\n", ret);
- 		drm_panel_remove(&ctx->panel);
  		return ret;
  	}
 =20

--Mf0MDIPFFHpR9K7G
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQGkkACgkQJNaLcl1U
h9AXIAf+PIOHFUK36epYyphjqvZlP9+YywDcwqNF8hSd4Nh+Rb68EpQLM3k0yCUt
LcsLwyVO+f3JyEFAsqZrMeJ6Y0ec/YR8Sepfd3iTHgwbd7aj+bHS3GbgKzcTScWM
vYctkP46t31smooeoDqkkLFmsSM8ErlRwvXsboPdjbdtegtbaylqcVFZ5CIElbWW
wzQjyJ1905u7pjy5TFLWhKYUgxTazXgNQxNwbhuxReCsvHCh3axuebQCBLdTLIJ3
zF+jaqjtI3Neg6kHv1uMATtFmW+2XoINNM3q14hUvqK3TJBl30XuDgInyzJfhvuH
XuivdX2sQ6eObehoTDH+y2mNS3J0uQ==
=YLGm
-----END PGP SIGNATURE-----

--Mf0MDIPFFHpR9K7G--
