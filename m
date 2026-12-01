Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133916;
	b=PvYXOaY2Sjwgr3ksAJsXuWGFIKYrpkvLXJgXEZUNpWiHLdPLCMioxM2I8vAGOR1saEIH
	 OOnT3VQ5QC6wWGPkIfMjEJuX7g6GsqAwHWIMJD43U0Hv/hDhGnL5tTiFxIaqQJVlmEz9o
	 2pgJMeQ9CqFPOru+Jbj0iP7prem2B6yBmD+9UUYkABm/vtO11WoAH5aiAhqeagp24t3ku
	 B6uC5YbUMEYhACfSjOtw09C5BmM9KxNpIHpCTrQ0nm/zSfoMUJWoVXownFmNXqvmtvT7I
	 x79uNF+vv+s3edqU/mKxHmInJ4WatDAOm0W7WsWNx9tkn/0VRQKL1yHITYKPNFGd85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133916;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Y0N8UDZonSz6MX0lVfwTJ8t7N/ARKRVgokplGQDg/yo=;
	b=ATk5amTUUrtPYw0qzvXmgXJUgHynS1VA9t6VXBAf+qWMzenevpPkuN0GU3Q78bVAXjlE
	 hmGIxFeSIw9u5Aj6r4LcaZqN6Sm42gmDGPHP8vkKqFRR/nguiJuDOgp36IadwhoHA+i+M
	 b3yVL3zZGH6QvydaWEbVygt3sYacdye+8z0rSng5F9eZUYXDhvhha7ROXy8hWOn6mCFrR
	 ZOjqNt19LnWaNDmJrXzGA1qslCrnz5ddaZwHbVJpKdkJaZ01EiBwVNNWJtvcAn8RVIcUI
	 lKICIm5GE8oX/wTRcXqnPrmhFHw+19VZUp+jJWoY4JICKURyvruvmSgaf66EIWhoVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuAPfR6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013D6606A31A;
	Tue,  1 Dec 2026 14:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuAPfR6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7C71F000C1;
	Tue,  1 Dec 2026 14:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133915;
	bh=Y0N8UDZonSz6MX0lVfwTJ8t7N/ARKRVgokplGQDg/yo=;
	h=Date:From:To:Cc:Subject;
	b=UuAPfR6uGWF1etaSP9yVzB5pxoFwk2w4ErelpXrToYfJurfp3y/pHObuj7zJoZTZd
	 c3U0x/+lTbxVC2A/46kQ9esItIYSHbrH8ru6qpRNXu71HoJ98rO9yQy2kKqVQg7uOa
	 vd7T7mkKmOYlW2y1fwKbpI8DNFqgihpskrrQo9Ie4KeOvNQueyv+L/2LHw8/6xR+zF
	 EuuZl7mWb223ZAPYJE9NGiGHcO1eAH3Vv6jO0TcD8b2ezk9ZCsQYx9CeXvj9nSlyJZ
	 N88Kbr+pk43aThML8GYpaH3xXQp/CJ/wcIDAzFtGlsjEPM3vznim4+N5bVIpfshjM7
	 EyleLH1tUp/Kw==
Date: Tue, 1 Dec 2026 14:05:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>
Subject: linux-next: manual merge of the v4l-dvb tree with the origin tree
Message-ID: <aw7UF_B-0o-fahDE@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="l5U2ab3COyuMgwNQ"
Content-Disposition: inline


--l5U2ab3COyuMgwNQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the v4l-dvb tree got a conflict in:

  drivers/media/platform/verisilicon/hantro_drv.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  bab651b8635cb ("media: verisilicon: Remove useless internal fields")

=66rom the v4l-dvb tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/media/platform/verisilicon/hantro_drv.c
index 3734ea701145a,5c962847fdf5e..0000000000000
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@@ -1073,10 -1101,9 +1101,9 @@@ static int hantro_probe(struct platform
  {
  	const struct of_device_id *match;
  	struct hantro_dev *vpu;
- 	int num_bases;
  	int i, ret;
 =20
 -	vpu =3D devm_kzalloc(&pdev->dev, sizeof(*vpu), GFP_KERNEL);
 +	vpu =3D devm_kzalloc_obj(&pdev->dev, *vpu);
  	if (!vpu)
  		return -ENOMEM;
 =20
@@@ -1092,19 -1119,10 +1119,10 @@@
  	if (ret)
  		return ret;
 =20
- 	/*
- 	 * Support for nxp,imx8mq-vpu is kept for backwards compatibility
- 	 * but it's deprecated. Please update your DTS file to use
- 	 * nxp,imx8mq-vpu-g1 or nxp,imx8mq-vpu-g2 instead.
- 	 */
- 	if (of_device_is_compatible(pdev->dev.of_node, "nxp,imx8mq-vpu"))
- 		dev_warn(&pdev->dev, "%s compatible is deprecated\n",
- 			 match->compatible);
-=20
  	INIT_DELAYED_WORK(&vpu->watchdog_work, hantro_watchdog);
 =20
 -	vpu->clocks =3D devm_kcalloc(&pdev->dev, vpu->variant->num_clocks,
 -				   sizeof(*vpu->clocks), GFP_KERNEL);
 +	vpu->clocks =3D devm_kzalloc_objs(&pdev->dev, *vpu->clocks,
 +					vpu->variant->num_clocks);
  	if (!vpu->clocks)
  		return -ENOMEM;
 =20

--l5U2ab3COyuMgwNQ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsO1BYACgkQJNaLcl1U
h9AEoQf7BU1/GEY8E9h7KCdphN4xcJkFGOgwtoTub8FajwQi6DIN3fR1+gVB5YGK
IyrZp+nvcL/Ea6iMLBmV7wPwclZ1mGQfIeB9OhBq06w1x4LQElhgMX4UASGysESc
0Uuh7GW4QnvtleDBFp4CwKG5fSZznKPXDVXIELe5z2HOyJstqiWa5WNaEHfnpnLK
H+ckiH8EcBHX7xH5HnqyV2sHUbix5h3Alr+vZQVrx2lBtVKTVf9PpiabeIbHTdny
NHOCse2lvZ+Zu49kVDhWC1libY9/lykCyWUbP6+9RgnMdj9d1H6mJG98DF3mCwXD
Un7EqG882N+A4LvkLssXGlNjLJ1bZw==
=qHft
-----END PGP SIGNATURE-----

--l5U2ab3COyuMgwNQ--
