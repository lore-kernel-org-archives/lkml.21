Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429238;
	b=cp2zLhnSnaE0BV+QZOy4Qm+6og/2uVVvrgxF7te6i3jN8yShna6FQCzsLtEtCjo7HMjD
	 uxjTjJXHisAbLGdXzj/Z9/ab0JmU9d9d579VLO+w7pM8NUgzpLs2wK3tSccmwJFh4EqC2
	 jagqc3RSK4GDMOXC+wD8tRtpPXrMYEyLtLNyP53sDVzsx28xmihc0IpN41in+GEazMdN4
	 a1Aa1MENJW28ur1B0lOAUlStDOy7tOr8d/Rm8EFwTAHTBfCQ7EQ3OsE8Rr5wb5LC4GY/f
	 /sVm/Bg45ms3A/hwWwrLYgEyO7nmK91PHe24qT7giG2GoTMEgpI971w39jvgsYepRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429238;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=zvAH0sLB8fRediYzcMbJk6/EGIe6eb57bmbjftLw0Fs=;
	b=OdOxUgtT7EDWoqOBghPyyv7Aer3YNvvzpZGQLGy5Pp07R42Qqd70ngCzQnDQtiySWGDm
	 MZ9kzKtxy/aB7cjQrTUNk/YuhpRNUlheMq0+eWQA+2IzYtt8OlnC8elZtcsYkzPruEJBa
	 hH/bhMGGdRP9Pt1FACWCaLGAqbm0zmRWSbhUsVy+ovplLZ5WoojEcDMow7o/arNr2mL6r
	 lqP1sCueUkg2QU41gKIS1KC+7Qb3wphJTQ7k8c5yMEb7SyBYluMXmgvSptOX3+KefrOcS
	 qVG9fXt1R3kjdSM9QebGZFY6F+UnqpfDN7HFDiWhEyD4Xd2TUCp1I0M/r/rMfR321VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbbvyrM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A112606A33C;
	Wed, 16 Dec 2026 13:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbbvyrM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3E71F0157E;
	Wed, 16 Dec 2026 13:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429237;
	bh=zvAH0sLB8fRediYzcMbJk6/EGIe6eb57bmbjftLw0Fs=;
	h=Date:From:To:Cc:Subject;
	b=lbbvyrM4J06NgGUoXF5TmYqk2ZngXE998GZGqIyRb3SkVSzw2932LOZ2g9Tq5tXY8
	 KvKt4i0SPwkII1v1y+HKpx+FE0t20lrNwTXJUlabzmxEKvGXwLrru8cR0aVJemHn62
	 Az7rWvq45ljyLm8GbzHsQ8POpISJYEeYyQtP8eXnsjPgP5GDOJHWRZYQHNiBsGoXC9
	 CsOTKkILlQVKtn2OldWfReotD5fzUMu4XHWyEqrUghICld8+Fjt4pyIh8O5x98ZH8I
	 QUUPojBG5CprH6lrx4Tpjr00sQT0rESDwBqKLPEjVHN0TDsmzdsrkj47PM3w9WPTWn
	 O9neSRCMdBeZg==
Date: Wed, 16 Dec 2026 13:53:54 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Peter LaDow <pladow@gmail.com>
Subject: linux-next: manual merge of the leds-lj tree with the origin tree
Message-ID: <ayKX8ldRHxUC6uCL@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="1Yf+BJJ6+ThfpFxh"
Content-Disposition: inline


--1Yf+BJJ6+ThfpFxh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the leds-lj tree got a conflict in:

  drivers/leds/rgb/leds-lp5860-spi.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  2c8f1b0db01f8 ("leds: rgb: lp5860: Consolidate common probe setup in lp58=
60_device_init()")

=66rom the leds-lj tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/leds/rgb/leds-lp5860-spi.c
index f035f876e4d33,1d9657da79584..0000000000000
--- a/drivers/leds/rgb/leds-lp5860-spi.c
+++ b/drivers/leds/rgb/leds-lp5860-spi.c
@@@ -7,9 -7,7 +7,7 @@@
 =20
  #include <linux/init.h>
  #include <linux/module.h>
- #include <linux/mutex.h>
  #include <linux/of.h>
- #include <linux/platform_device.h>
  #include <linux/regmap.h>
  #include <linux/spi/spi.h>
 =20
@@@ -36,39 -34,14 +34,14 @@@ static const struct regmap_config lp586
  static int lp5860_probe(struct spi_device *spi)
  {
  	struct device *dev =3D &spi->dev;
- 	struct lp5860 *lp5860;
- 	unsigned int multi_leds;
- 	int ret;
+ 	struct regmap *regmap;
 =20
- 	multi_leds =3D device_get_child_node_count(dev);
- 	if (!multi_leds) {
- 		dev_err(dev, "LEDs are not defined in Device Tree!");
- 		return -ENODEV;
- 	}
+ 	regmap =3D devm_regmap_init_spi(spi, &lp5860_regmap_config);
+ 	if (IS_ERR(regmap))
+ 		return dev_err_probe(dev, PTR_ERR(regmap),
+ 				     "Failed to initialize regmap.\n");
 =20
- 	if (multi_leds > LP5860_MAX_LED) {
- 		dev_err(dev, "Too many LEDs specified.\n");
- 		return -EINVAL;
- 	}
-=20
- 	lp5860 =3D devm_kzalloc_flex(dev, *lp5860, leds, multi_leds);
- 	if (!lp5860)
- 		return -ENOMEM;
-=20
- 	lp5860->regmap =3D devm_regmap_init_spi(spi, &lp5860_regmap_config);
- 	if (IS_ERR(lp5860->regmap))
- 		return dev_err_probe(&spi->dev, PTR_ERR(lp5860->regmap),
- 				     "Failed to initialise Regmap.\n");
-=20
- 	lp5860->dev =3D dev;
-=20
- 	ret =3D devm_mutex_init(dev, &lp5860->lock);
- 	if (ret)
- 		return ret;
-=20
- 	spi_set_drvdata(spi, lp5860);
-=20
- 	return lp5860_device_init(dev);
+ 	return lp5860_device_init(dev, regmap);
  }
 =20
  static void lp5860_remove(struct spi_device *spi)

--1Yf+BJJ6+ThfpFxh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsil/EACgkQJNaLcl1U
h9BLFgf/Y3ld6s9lce3PNKOOvvnaov9XFBSBaL3CUanf4bP/hL9HFUuoCd6F8D0M
nJwpLAcVDzdtVsC/qLE7sp6w9XH5Iok6byHe44jND+eBtEb+kxns1t8ebuD+DqY1
2mbi3pWsoWVHsGj6sCzd8IjN2YFmJB/iJniceoYGMgVMsBgifnJxakJt4W5mO3ih
3LJd2lJvn3xxeSOjnSUXWRxu5+rA3bcCMX/tTV2iGIeCbBXaTWA8RQRHVFmfLJHr
u+rZcc01J1q+iE/gDlR5TVG2KM/ko1co1YATu5G+VP712wXhs8vLtPj7kXsA1Jxw
1fDK9PTaiHmAZe24eBIdPG3ae1mR6g==
=+JdZ
-----END PGP SIGNATURE-----

--1Yf+BJJ6+ThfpFxh--
