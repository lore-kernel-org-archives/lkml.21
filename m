Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823476;
	b=t7JZshp1WWl8hut8kbaYqrV07g51POU/XIxlZkPXocFxguCyFB//XzqSdhCcbobqs9t9
	 SsWjRNLiyZi+hrEzNEp5tlg9D/47nGHiAW2pX9i5wDZpDs2Ud5K53wJrp897jMKpn1BMj
	 tAAt0ycQvgw7fo87sECsWmBB/UPDcYb7Lzc5Uf8T95vuSDqo4gpuc6Rx6I2QwtYUk0KGO
	 euzNgz20MITSj50A22lsQXwhGd6N9lMsht3LgRt21kpAC3ermsKPyHiIG3thlQ3irYJsa
	 Z+Jqq7fwqW06t7IpstQgE9w9jIRSCPDX+fHbzJcAz58c+zQC0G0LYsC95jPs1NKELkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=jwdX5+dLwIJ/pIYs6t3g3qEJzo+AZKHHpm1HTB67AlY=;
	b=pIb1XDRK+I+XzTytdgA0kzjTngrSjTHGhtwsokJX5ry0fCtZw5iiQG+XLrd0MJJ/M874
	 Xh88opCBNI2KEmtiLbkghneSIatua3scKxUS6YMvzjNGiu+JSgY+IoNjrrtY/JtFg8fX5
	 FnCMxhif8KmCKpv16SfYBKnus62MWsz5g1KwM5m0GoKwcDosdappMZwi+dlzslTaBVbIJ
	 9bnbVBe0bcFADr9oTFrrD2OznCq4IpGlDQ1D7dd3WwGtN05ShdfNUF/aaBzBfc6sJY3yE
	 NMWgYH+PCHEdHwSvXogZ39nNi3hUlGDgrwpCTnjnUxXWxvsNtZisHmvmhbvqHPQ9LTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9fO0z+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E92B606A31D;
	Wed,  9 Dec 2026 13:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9fO0z+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458BE1F0092B;
	Wed,  9 Dec 2026 13:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823475;
	bh=jwdX5+dLwIJ/pIYs6t3g3qEJzo+AZKHHpm1HTB67AlY=;
	h=Date:From:To:Cc:Subject;
	b=M9fO0z+NqHAeYsRZA1UlKUzVJC7cpri4V0g6b8EEnadIgb4qIEV+hEOhC9tnrgdXn
	 9/w8rbBK2NBu5/UL9xL+dECSGaA/1EKQ2M0uZCQoDGEbWtSZ+s3KZ6D2ZLI2qfIOHE
	 xLlWyQ5VBUr1cWdvf09Xb0jRg2c+nTuUA5YryXJkcMkljL8EGLnJGv2+Fu8YsNTaoR
	 1qEVgEBS0xZQYiBKI3kq523u8T9NKxZeEG9q9Oye4wEH/6CiFOh1ZMeOB1bT+AwJq0
	 z/iAKdKuUAibyMz7UHyQxUC6D5E1rRIhvIYz/JDJh0xtqRF//2w1wcoWDJR42SwhkS
	 Ph5o/bKnARB3w==
Date: Wed, 9 Dec 2026 13:37:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the drivers-memory tree with the origin
 tree
Message-ID: <axlZr4qaPcFAxqY5@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="hL6T6CSqIG/0qx5q"
Content-Disposition: inline


--hL6T6CSqIG/0qx5q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drivers-memory tree got a conflict in:

  drivers/memory/atmel-ebi.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  4ac6fc45a6295 ("memory: atmel-ebi: Use non-devm allocations for of_update=
_property()")

=66rom the drivers-memory tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/memory/atmel-ebi.c
index 2ab79d9231392,89a5b5e8a334e..0000000000000
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@@ -18,6 -18,7 +18,7 @@@
  #include <linux/platform_device.h>
  #include <linux/property.h>
  #include <linux/regmap.h>
+ #include <linux/slab.h>
  #include <soc/at91/atmel-sfr.h>
 =20
  #define AT91_EBI_NUM_CS		8
@@@ -332,7 -333,8 +333,7 @@@ static int atmel_ebi_dev_setup(struct a
  		return -EINVAL;
  	}
 =20
 -	ebid =3D devm_kzalloc(ebi->dev, struct_size(ebid, configs, numcs),
 -			    GFP_KERNEL);
 +	ebid =3D devm_kzalloc_flex(ebi->dev, *ebid, configs, numcs);
  	if (!ebid)
  		return -ENOMEM;
 =20
@@@ -492,26 -494,43 +493,43 @@@ static const struct of_device_id atmel_
  	{ /* sentinel */ }
  };
 =20
- static int atmel_ebi_dev_disable(struct atmel_ebi *ebi, struct device_nod=
e *np)
+ static int atmel_ebi_dev_disable(struct device_node *np)
  {
- 	struct device *dev =3D ebi->dev;
  	struct property *newprop;
+ 	int ret;
 =20
- 	newprop =3D devm_kzalloc_obj(dev, *newprop);
+ 	newprop =3D kzalloc_obj(*newprop);
  	if (!newprop)
  		return -ENOMEM;
 =20
- 	newprop->name =3D devm_kstrdup(dev, "status", GFP_KERNEL);
- 	if (!newprop->name)
- 		return -ENOMEM;
+ 	newprop->name =3D kstrdup("status", GFP_KERNEL);
+ 	if (!newprop->name) {
+ 		ret =3D -ENOMEM;
+ 		goto err_free_prop;
+ 	}
 =20
- 	newprop->value =3D devm_kstrdup(dev, "disabled", GFP_KERNEL);
- 	if (!newprop->value)
- 		return -ENOMEM;
+ 	newprop->value =3D kstrdup("disabled", GFP_KERNEL);
+ 	if (!newprop->value) {
+ 		ret =3D -ENOMEM;
+ 		goto err_free_name;
+ 	}
 =20
  	newprop->length =3D sizeof("disabled");
 =20
- 	return of_update_property(np, newprop);
+ 	ret =3D of_update_property(np, newprop);
+ 	if (ret)
+ 		goto err_free_value;
+=20
+ 	return 0;
+=20
+ err_free_value:
+ 	kfree(newprop->value);
+ err_free_name:
+ 	kfree(newprop->name);
+ err_free_prop:
+ 	kfree(newprop);
+=20
+ 	return ret;
  }
 =20
  static int atmel_ebi_probe(struct platform_device *pdev)
@@@ -523,7 -542,7 +541,7 @@@
  	struct clk *clk;
  	u32 val;
 =20
 -	ebi =3D devm_kzalloc(dev, sizeof(*ebi), GFP_KERNEL);
 +	ebi =3D devm_kzalloc_obj(dev, *ebi);
  	if (!ebi)
  		return -ENOMEM;
 =20
@@@ -602,7 -621,7 +620,7 @@@
  			dev_err(dev, "failed to configure EBI bus for %pOF, disabling the devi=
ce",
  				child);
 =20
- 			ret =3D atmel_ebi_dev_disable(ebi, child);
+ 			ret =3D atmel_ebi_dev_disable(child);
  			if (ret)
  				goto err_disable_clk;
  		}
@@@ -622,7 -641,7 +640,7 @@@ err_put_clk
  	return ret;
  }
 =20
- static __maybe_unused int atmel_ebi_resume(struct device *dev)
+ static int atmel_ebi_resume(struct device *dev)
  {
  	struct atmel_ebi *ebi =3D dev_get_drvdata(dev);
  	struct atmel_ebi_dev *ebid;
@@@ -637,14 -656,14 +655,14 @@@
  	return 0;
  }
 =20
- static SIMPLE_DEV_PM_OPS(atmel_ebi_pm_ops, NULL, atmel_ebi_resume);
+ static DEFINE_SIMPLE_DEV_PM_OPS(atmel_ebi_pm_ops, NULL, atmel_ebi_resume);
 =20
  static struct platform_driver atmel_ebi_driver =3D {
  	.probe =3D atmel_ebi_probe,
  	.driver =3D {
  		.name =3D "atmel-ebi",
  		.of_match_table	=3D atmel_ebi_id_table,
- 		.pm =3D &atmel_ebi_pm_ops,
+ 		.pm =3D pm_sleep_ptr(&atmel_ebi_pm_ops),
  	},
  };
  builtin_platform_driver(atmel_ebi_driver);

--hL6T6CSqIG/0qx5q
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZWa4ACgkQJNaLcl1U
h9DGWwf/ai0VjbCPZxQMXr6I5h36x6y1gJ2NTXqWehTrdeWpqCTuYHP1hA0hYPu6
rLInKoUcmZKl1HEDzKhLgJw7Z29vzhuBi0eySg/QimSiEOA2YlYJS/tNI0reoHDC
kAw8uxbB4YjI3s37UhDGm05swrtS5pg1ZDglAm1eGVz0JIaYSDLGarwUO2bqKy0j
ZnrYSUXaYKRE7ge4KT2oUTa0kRB46pmfTAWJkBcUAdG4jRFuRBRKlmvNn/dGjVCV
2nlwGtzRfEO2KUjuOAjZas7pZu5oAbjZBW3q6zGBzewWRzgekqsh2xV9Ne1SaMhP
Eeb+4E5w0Jd+0FGRnFQrG/MC8zi+pA==
=Mm27
-----END PGP SIGNATURE-----

--hL6T6CSqIG/0qx5q--
