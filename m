Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052668;
	b=FRVVXNTvLPzNfG+vvbVAh6qk9oZDJdnDCaWlobwdtkCcJSHy781Z1gD6w/Ed7v2cIKBf
	 p/g0BAmgNKN++2nYGSKt0RhGIF/GCHaiZm5KAR2hXc+EQVDLF/Bc+jMJXJ1Tivdeo9KuE
	 KtfsPH+p1Pdm+Xbz4pDj4vdjbHOPGsqi/0/8aqgfT6TBx5Fo+8HyIZ7M7zex1Z4T6Su5Q
	 4uTneW4fx6DergcUOAetnf+A0WZZhdtsbxBMkWdFeBG4966pajYuUJHqi4Gz9cNYdK9nz
	 FPvAG4G9O/NGIGPhLbK8HnzQ6tO9EUxdBmF9ccqzCh+62/oirqsH5kW7udSDvqyYXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052668;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=fzZNOcMm5R10veQY7blAAkd5SbT0JZ8Gfuo2V2OIIwY=;
	b=jRUGA2CRfN14sTSuAbxs4pE3y4cBFKTe36mDpjQ2jRp3RYqVmzGUjzeV00ySg4UBoCjj
	 Xp/lCFuxb9GAVmn0/d1/TW9AEdCXw8jgmYp7ascl01ArWOKNWwk+U3yrC/TbJs5e0XT3B
	 kUOwm/yBp8YSpLeuCGrFPkjIU8JmPteiYt1mK122+2J3I+hm+Zb+6uewm8VBJlcG7T35a
	 5G+tgTCSIjtu9uiAMZT1H9dZ9w/iist6+1DlabWCyLld6IA+ZzloFZc3T2AHKS5stapLq
	 EZ+0eAZHD5t8p9ad3iQzLkAcp84M/ma/mJYTo2jFgh5HdByf7we7pfpAv6I1Z9eXFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGFB8QCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF91606A31C;
	Mon, 30 Nov 2026 15:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGFB8QCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CBFD1F0089C;
	Mon, 30 Nov 2026 15:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052667;
	bh=fzZNOcMm5R10veQY7blAAkd5SbT0JZ8Gfuo2V2OIIwY=;
	h=Date:From:To:Cc:Subject;
	b=aGFB8QCAk9cSqNpf2wsm49x3W1xvlCZNOU2VVxA77ZAlCmqLWstPjQ0i94vF8NBDm
	 x4ONyI5MXmsrt8BsNeLC0ajUkuVzwEWoxhtx8ebl47X5hu0RBLm4sRXkaYldd/4IRj
	 bePFFncsLWWpH/2989MZRpbBaLFLvr0V0mYPhfU7fb1AKL/90Pcu7TjS9LjMRhwIZy
	 2AJ9aX1Nn3FLXn4SC9mYjPfT5TdiMJmGLdNCgCE6h5vCX6XgFnxGx1Q/bscGYOzFmL
	 YpnbjN/2GQ6vjsB893obY6+H2709aSEg1jIIO9LCL5FIZ463IDGxDt2nxzGad6J6OQ
	 b2Rhviyqr8ZKQ==
Date: Mon, 30 Nov 2026 15:31:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Bryan O'Donoghue <bod@kernel.org>, Kees Cook <kees@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Subject: linux-next: manual merge of the v4l-dvb tree with the origin tree
Message-ID: <aw2Wt9D1Ck8Sd029@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="QH3V/zvDpUSpxyR8"
Content-Disposition: inline


--QH3V/zvDpUSpxyR8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the v4l-dvb tree got a conflict in:

  drivers/media/platform/qcom/camss/camss.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  86bb3fa45b272 ("media: qcom: camss: Skip TPG if its registers are not des=
cribed")

=66rom the v4l-dvb tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/media/platform/qcom/camss/camss.c
index f8e5cf9f3ff09,0404f95a35fe6..0000000000000
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@@ -5432,9 -6026,12 +6024,12 @@@ static int camss_probe(struct platform_
  	if (!camss->csiphy)
  		return -ENOMEM;
 =20
- 	if (camss->res->tpg_num > 0) {
+ 	/* TPG register spaces may be not described in old device trees */
+ 	if (camss->res->tpg_num > 0 &&
+ 	    platform_get_resource_byname(pdev, IORESOURCE_MEM,
+ 					 camss->res->tpg_res[0].reg[0])) {
 -		camss->tpg =3D devm_kcalloc(dev, camss->res->tpg_num,
 -					  sizeof(*camss->tpg), GFP_KERNEL);
 +		camss->tpg =3D devm_kzalloc_objs(dev, *camss->tpg,
 +					       camss->res->tpg_num);
  		if (!camss->tpg)
  			return -ENOMEM;
  	}

--QH3V/zvDpUSpxyR8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNlrYACgkQJNaLcl1U
h9CzIQf/cMzZC8b3xQYOH1CKFVutsWasnnB7jpqXji834gJbKl69Fz1hD1iQpWpj
5jwRK7TZoPFSd3BIldaq8OGy8+JwBkNzGwORRwq/oWI61dxHqfJc6L2ap0cU1Vyq
4emzw+5wibdoZxz9DGfo34bLZLcU1KqV5jg0tpLInkpzlb5nIzcwZ7JSwv+TyB33
MK5gmoTwUStw1YEsh01ZOoCdYPJGqmYhm0PVpBez6hA3lUyV4jbm3X0/PY8qS3jS
lttVlZY/C4bRjNV+Rs6D9dwLtf+IKThvb37QhOb0LlI3XNvi3oP5QGWXYjl0REs8
SHGRMwoDTyxpW3HrJutQycBBwIfLEQ==
=4yYW
-----END PGP SIGNATURE-----

--QH3V/zvDpUSpxyR8--
