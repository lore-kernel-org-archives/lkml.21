Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432282;
	b=Ri3PELVrIg0q2XPBdlbqR++2/g7HgGazn0xzEDkqwq/6Zy4f6dQhfYyc1jXOUn5ox74O
	 LT6EXT5Q3VaFrQCZ7u2jF6Oe9zB6YpAb7A0aGpDoavLM8+4FYjAiSLt99+yF7/z8ZKqwx
	 Le9g92nax9CcDC56cOr7Ae8oyiYfWGcQSxyaOxpPc3yN3m2j2UiA3jV67lQru23qXj9s2
	 T420aqPXlNkFZm8VM80ySbvnn7NZ2XZAg4KVXuIgMbmnA5ngjQbfwjY6zTtw4iKVantek
	 nGG8K8HfEj6s+1to3tKd3giGWwGHDyMEKzp/bduChCLbnGqWmProEIrQwaTEaUHkbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=8R/VmpGHUv9683Zd2R3oN0cZAzwzxBRcsh0yJzXaaYo=;
	b=3Rb020xJQuq0fl1ZlcA27BUT/4CzvfNPTiiRq/23ulpB1RSJOST79flIwg5ZOTRPh15b
	 Bhww941cJbX/UY4EpSTw8inRkK2ke1BSi37aaVuGDKsVhFppAY6FIK23oJWnE/fnN/3/+
	 X7oGynIe3JJ6j5SiiPVEMH2yqauJ8ZVOTGSXUJLh0WeO+WDZu159ol9/NPJsszc/70RKG
	 rDyF27wdACg2YZiUYGdNh0rbWYoSSh9gXoDsYmi28PyQzvdEZSHj7N5YrvaXuhrJ9dXk0
	 qnnSS2JZk5xTukElBLqwC6hrwH0NCWg8gAZiBVLQnhFLMAd48eC0PUHhL90sRRv2OFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvvkOTSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC45B606A329;
	Wed, 16 Dec 2026 14:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvvkOTSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711F11F01566;
	Wed, 16 Dec 2026 14:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432282;
	bh=8R/VmpGHUv9683Zd2R3oN0cZAzwzxBRcsh0yJzXaaYo=;
	h=Date:From:To:Cc:Subject;
	b=ZvvkOTSwe4+w2Y+8HkkMMTnD0/IlftH46SjadyP+AgEylC5+mOe/UVGjiXs3JL4Jv
	 zWByloGKw5Xgpqw0Osf6yfpxetPJn893xQ00OfVrEAjGJigMW3d5Vjj+W4x7vW1K/M
	 eL+qY+cRkGgWrezLxTlraPGJNhHDeBzKhAuRBWIrZlp5vzgMk+8p8387+9oDx0EG2z
	 5ZajW1lQDJYC+A+CAsW5zqcjM2LPJyg2RXgeZVaUkKY0TETBXf2tibFfhpX0nxXakE
	 LgDAXmjq3h0qEVLEmcyRGdm6d6tjlSwZSholUDX86qpBGMYzoB4CTUvvgFOsAtpSoE
	 tV7Kge5BCSVrA==
Date: Wed, 16 Dec 2026 14:44:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mateus Seiboth <mateusseiboth@gmail.com>
Subject: linux-next: manual merge of the pinctrl-intel tree with the pinctrl
 tree
Message-ID: <ayKj188ngZf8rK0Q@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="SO8kJkLkT3vckf1G"
Content-Disposition: inline


--SO8kJkLkT3vckf1G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pinctrl-intel tree got a conflict in:

  drivers/pinctrl/intel/pinctrl-intel.c

between commit:

  7f53e2ec00b6f ("pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lin=
es on resume")

=66rom the pinctrl tree and commit:

  94849e2fd360d ("pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lin=
es on resume")

=66rom the pinctrl-intel tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/pinctrl/intel/pinctrl-intel.c
index dcf61fd8a17a2,85d722ea95428..0000000000000
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@@ -1433,7 -1433,7 +1433,7 @@@ static int intel_pinctrl_add_padgroups_
  	unsigned int ngpps =3D community->ngpps;
  	unsigned int padown_num =3D 0;
 =20
 -	gpps =3D devm_kcalloc(pctrl->dev, ngpps, sizeof(*gpps), GFP_KERNEL);
 +	gpps =3D devm_kzalloc_objs(pctrl->dev, *gpps, ngpps);
  	if (!gpps)
  		return -ENOMEM;
 =20
@@@ -1477,7 -1477,7 +1477,7 @@@ static int intel_pinctrl_add_padgroups_
  		return -EINVAL;
 =20
  	ngpps =3D DIV_ROUND_UP(npins, community->gpp_size);
 -	gpps =3D devm_kcalloc(pctrl->dev, ngpps, sizeof(*gpps), GFP_KERNEL);
 +	gpps =3D devm_kzalloc_objs(pctrl->dev, *gpps, ngpps);
  	if (!gpps)
  		return -ENOMEM;
 =20
@@@ -1508,12 -1508,12 +1508,12 @@@ static int intel_pinctrl_pm_init(struc
  	struct intel_community_context *communities;
  	struct intel_pad_context *pads;
 =20
 -	pads =3D devm_kcalloc(pctrl->dev, soc->npins, sizeof(*pads), GFP_KERNEL);
 +	pads =3D devm_kzalloc_objs(pctrl->dev, *pads, soc->npins);
  	if (!pads)
  		return -ENOMEM;
 =20
 -	communities =3D devm_kcalloc(pctrl->dev, pctrl->ncommunities,
 -				   sizeof(*communities), GFP_KERNEL);
 +	communities =3D devm_kzalloc_objs(pctrl->dev, *communities,
 +					pctrl->ncommunities);
  	if (!communities)
  		return -ENOMEM;
 =20
@@@ -1522,15 -1522,15 +1522,15 @@@
  		struct intel_community *community =3D &pctrl->communities[i];
  		u32 *intmask, *hostown;
 =20
 -		intmask =3D devm_kcalloc(pctrl->dev, community->ngpps,
 -				       sizeof(*intmask), GFP_KERNEL);
 +		intmask =3D devm_kzalloc_objs(pctrl->dev, *intmask,
 +					    community->ngpps);
  		if (!intmask)
  			return -ENOMEM;
 =20
  		communities[i].intmask =3D intmask;
 =20
 -		hostown =3D devm_kcalloc(pctrl->dev, community->ngpps,
 -				       sizeof(*hostown), GFP_KERNEL);
 +		hostown =3D devm_kzalloc_objs(pctrl->dev, *hostown,
 +					    community->ngpps);
  		if (!hostown)
  			return -ENOMEM;
 =20
@@@ -1574,7 -1574,7 +1574,7 @@@ int intel_pinctrl_probe(struct platform
  	struct intel_pinctrl *pctrl;
  	int ret, irq;
 =20
 -	pctrl =3D devm_kzalloc(dev, sizeof(*pctrl), GFP_KERNEL);
 +	pctrl =3D devm_kzalloc_obj(dev, *pctrl);
  	if (!pctrl)
  		return -ENOMEM;
 =20
@@@ -1879,7 -1879,6 +1879,6 @@@ static void intel_restore_hostown(struc
  	struct device *dev =3D pctrl->dev;
  	const char *dummy;
  	u32 requested =3D 0;
- 	unsigned int i;
 =20
  	if (padgrp->gpio_base =3D=3D INTEL_GPIO_BASE_NOMAP)
  		return;
@@@ -1888,7 -1887,7 +1887,7 @@@
  		requested |=3D BIT(i);
 =20
  	/* Lines used as interrupts are not requested, but are saved and restore=
d too */
- 	for (i =3D 0; i < padgrp->size; i++) {
+ 	for (unsigned int i =3D 0; i < padgrp->size; i++) {
  		if (gpiochip_line_is_irq(&pctrl->chip, padgrp->gpio_base + i))
  			requested |=3D BIT(i);
  	}

--SO8kJkLkT3vckf1G
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsio9YACgkQJNaLcl1U
h9AVHwf/bLUonLmXqIYixBaF3JuFADzDDET5VXyjmErCYSPpsvxTVLyFqifar4i5
DcoaFiN3amMGTqbZcCn3643Viu/RHF6oiHmUVssUuZKcX/s22f1Y9cvU2XlGMAtc
p+PKHoDUV2gPmnfAvmp0HkNCY270r3aoA5xtzM75Mn3lQy0uxk3WWbzTvRSFwOpt
XHvZuc/74i4ukSCnQXZxxAToEHKKu8DcbWdJMy5+Cz4Eylfuu5P56wz0O+bUIfSZ
C88gSu+Dfa1WvGbsG+HSzUf6O5X6RbpuLl7itEhc0AeDc0GCgXUtF77nLc13zaWb
5dNsyO6KHZcyBRYk9rO9s+0ufVkNMA==
=HJzD
-----END PGP SIGNATURE-----

--SO8kJkLkT3vckf1G--
