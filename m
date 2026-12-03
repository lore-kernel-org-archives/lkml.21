Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309279;
	b=3VVmRon/E+dlx/vYkfZE7LXhFzSw0RrhdINf3t2e20QP1iW/GPGnW/91HBa7F/7QdGyw
	 h6rjAuDoEd3VaLMzvWsUgpCR5osi5bGK5ljnyrG5uX9gWIOIlEQhmIC7CnQqNUPGPt9/e
	 XDRzWHakZ/CDWOIMgwToboIpVc1ixotMEGH4wDeogMe/pDgWbW0X98cpNbhxdNqXaYGm/
	 kW6EUpM5+DixlwxCDSERcmdfbSeD9MUlGX7dAxOI4itqZAVSag7zkANQlBIEuIocZLw2M
	 p4cvT1DOpjVOjzNS1PStNjQs/iTXaNPSqzpNfIUnhyO0dEdDEcOoaRubVlF/QoFumRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=KZfnfNGNx4qjhbaNiE9bh7MPFr6H27WhASQlEQE8Ac0=;
	b=FDvQue+DWTeJqX4YkIY7PXp1aYPZEheYeAhoBaa/GycTSsw415acQgAajEATENb3ClAL
	 FOB9WYGiXPHwrixoFqzRNbHdxRpErj6PYl9iQPk+XFZGGKc2TyDi6c52/I30OQ2KcI+QL
	 z8mjoR+nuvZoBFW2R/3TeeWX9gE9RO2QJCqvVObrfuUoOJhXRKR84+N7xXRPXuHf6KOEQ
	 01szrLgbc6PVHEP/SCkCtTS6QLeoeW/0caaaahXwDdXlN12klfnH6AW/NtBRKc7gz9LM1
	 /neJc/l50V9TACN7nP/UhTjETTbm79+mXVWjy9NcJY7HwRDHX8W9iQDJcX6g0Y+hfuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrWVWBST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB30B606A322;
	Thu,  3 Dec 2026 14:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrWVWBST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7741F00893;
	Thu,  3 Dec 2026 14:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309279;
	bh=KZfnfNGNx4qjhbaNiE9bh7MPFr6H27WhASQlEQE8Ac0=;
	h=Date:From:To:Cc:Subject;
	b=DrWVWBSTQoxU8LEUQQ+aBdAPCAhHzNQNTV/otYM6jX290nVQqRdfZZoqhAfsOlNOA
	 ZWhzjv5ivJzjPLB9zaPXr1re/NQWRMLJYpa6JaWgAfZiZ1bl6a5q+G76HTdZmXTeyM
	 u0Dfq0I/D+Ra56Lk6Sxl8GPj4SIs6PWGEBqgRVF9X1IPWpkPwWC2pV53ziTRwKslDy
	 IEFWzLuLgq0tC69vPV9hJ8hzYJQaE376qg3JomBZKBKiOUNrUTCFxKT5ZkSkePflMd
	 m5iTqqtqEB8GXPAJuav61MGuKZPHeblUds4jcUSyggvbbvNYQsVgTUq1RvCM8q5FTs
	 wXpCZZkRv8Zrw==
Date: Thu, 3 Dec 2026 14:47:54 +0000
From: Mark Brown <broonie@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Andy Gross <agross@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: linux-next: manual merge of the qcom tree with the origin tree
Message-ID: <axGBGheKvl63LxtD@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="6RF82eoPfhu8X3CB"
Content-Disposition: inline


--6RF82eoPfhu8X3CB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the qcom tree got a conflict in:

  drivers/clk/qcom/clk-ref.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  bd5d4cb7ebeed ("clk: qcom: common: Register clk_ref clocks from qcom_cc_d=
esc")

=66rom the qcom tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/clk/qcom/clk-ref.c
index 91113743e0bed,a0013a1d9c0e6..0000000000000
--- a/drivers/clk/qcom/clk-ref.c
+++ b/drivers/clk/qcom/clk-ref.c
@@@ -13,6 -13,8 +13,8 @@@
  #include <linux/regulator/consumer.h>
  #include <linux/slab.h>
 =20
+ #include "common.h"
+=20
  #define QCOM_CLK_REF_EN_MASK BIT(0)
 =20
  struct qcom_clk_ref_provider {
@@@ -96,63 -98,45 +98,45 @@@ static const struct clk_ops qcom_clk_re
  	.is_enabled =3D qcom_clk_ref_is_enabled,
  };
 =20
- static int qcom_clk_ref_register(struct device *dev, struct regmap *regma=
p,
- 				 struct qcom_clk_ref *clk_refs,
- 				 const struct qcom_clk_ref_desc * const *descs,
- 				 size_t num_clk_refs)
+ int qcom_clk_ref_register(struct device *dev, struct regmap *regmap,
+ 			  struct qcom_clk_ref *clk_ref,
+ 			  const struct qcom_clk_ref_desc *desc)
  {
- 	const struct qcom_clk_ref_desc *desc;
  	struct clk_init_data init_data =3D {};
- 	struct qcom_clk_ref *clk_ref;
- 	size_t clk_idx;
  	unsigned int i;
  	int ret;
 =20
- 	for (clk_idx =3D 0; clk_idx < num_clk_refs; clk_idx++) {
- 		clk_ref =3D &clk_refs[clk_idx];
- 		desc =3D descs[clk_idx];
+ 	if (WARN_ON(!desc->name))
+ 		return -EINVAL;
 =20
- 		/* Skip unpopulated indices; the array is indexed by clock ID. */
- 		if (!desc)
- 			continue;
+ 	clk_ref->regmap =3D regmap;
+ 	clk_ref->desc =3D *desc;
 =20
- 		if (WARN_ON(!desc->name))
- 			continue;
+ 	if (clk_ref->desc.num_regulators) {
+ 		clk_ref->regulators =3D devm_kzalloc_objs(dev, *clk_ref->regulators,
+ 							clk_ref->desc.num_regulators);
+ 		if (!clk_ref->regulators)
+ 			return -ENOMEM;
 =20
- 		clk_ref->regmap =3D regmap;
- 		clk_ref->desc =3D *desc;
+ 		for (i =3D 0; i < clk_ref->desc.num_regulators; i++)
+ 			clk_ref->regulators[i].supply =3D
+ 				clk_ref->desc.regulator_names[i];
 =20
- 		if (clk_ref->desc.num_regulators) {
- 			clk_ref->regulators =3D devm_kzalloc_objs(dev,
- 								*clk_ref->regulators,
- 								clk_ref->desc.num_regulators);
- 			if (!clk_ref->regulators)
- 				return -ENOMEM;
-=20
- 			for (i =3D 0; i < clk_ref->desc.num_regulators; i++)
- 				clk_ref->regulators[i].supply =3D
- 					clk_ref->desc.regulator_names[i];
-=20
- 			ret =3D devm_regulator_bulk_get(dev, clk_ref->desc.num_regulators,
- 						      clk_ref->regulators);
- 			if (ret)
- 				return dev_err_probe(dev, ret,
- 						     "Failed to get regulators for %s\n",
- 						     clk_ref->desc.name);
- 		}
-=20
- 		init_data.name =3D clk_ref->desc.name;
- 		init_data.parent_data =3D &qcom_clk_ref_parent_data;
- 		init_data.num_parents =3D 1;
- 		init_data.ops =3D &qcom_clk_ref_ops;
- 		clk_ref->hw.init =3D &init_data;
-=20
- 		ret =3D devm_clk_hw_register(dev, &clk_ref->hw);
+ 		ret =3D devm_regulator_bulk_get(dev, clk_ref->desc.num_regulators,
+ 					      clk_ref->regulators);
  		if (ret)
- 			return ret;
+ 			return dev_err_probe(dev, ret,
+ 					     "Failed to get regulators for %s\n",
+ 					     clk_ref->desc.name);
  	}
 =20
- 	return 0;
+ 	init_data.name =3D clk_ref->desc.name;
+ 	init_data.parent_data =3D &qcom_clk_ref_parent_data;
+ 	init_data.num_parents =3D 1;
+ 	init_data.ops =3D &qcom_clk_ref_ops;
+ 	clk_ref->hw.init =3D &init_data;
+=20
+ 	return devm_clk_hw_register(dev, &clk_ref->hw);
  }
 =20
  static struct clk_hw *qcom_clk_ref_provider_get(struct of_phandle_args *c=
lkspec, void *data)
@@@ -178,6 -162,7 +162,7 @@@ int qcom_clk_ref_probe(struct platform_
  	struct device *dev =3D &pdev->dev;
  	struct regmap *regmap;
  	void __iomem *base;
+ 	size_t i;
  	int ret;
 =20
  	base =3D devm_platform_ioremap_resource(pdev, 0);
@@@ -188,16 -173,22 +173,21 @@@
  	if (IS_ERR(regmap))
  		return PTR_ERR(regmap);
 =20
 -	provider =3D devm_kzalloc(dev, struct_size(provider, refs, num_clk_refs),
 -				GFP_KERNEL);
 +	provider =3D devm_kzalloc_flex(dev, *provider, refs, num_clk_refs);
  	if (!provider)
  		return -ENOMEM;
 =20
  	provider->num_refs =3D num_clk_refs;
 =20
- 	ret =3D qcom_clk_ref_register(dev, regmap, provider->refs, descs,
- 				    provider->num_refs);
- 	if (ret)
- 		return ret;
+ 	for (i =3D 0; i < num_clk_refs; i++) {
+ 		/* Skip unpopulated indices; the array is indexed by clock ID. */
+ 		if (!descs[i])
+ 			continue;
+=20
+ 		ret =3D qcom_clk_ref_register(dev, regmap, &provider->refs[i], descs[i]=
);
+ 		if (ret)
+ 			return ret;
+ 	}
 =20
  	return devm_of_clk_add_hw_provider(dev, qcom_clk_ref_provider_get, provi=
der);
  }

--6RF82eoPfhu8X3CB
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRgRkACgkQJNaLcl1U
h9DeDwf/Xa+UrsywrDFKlebKhmEX0rvJJ3ziWAzLSnvoNTwdZqu/UaEpFF93uVfV
Kd/NVgTCn6P4wXzA26J9vFL/OBkp5DJ+WV9tVkajd5BYXyyzWoDhTmFvKfL1iqpQ
1lS0UzqSPW65j1ktjk4Fr/fs/4Jwtq7YSO2n4FxQ4+nGOnfzyGIGhviUPFZsVxVK
JPNaA4nTAq4zcq/xWzveQax7VVsPanOHMhnnccZqaEuoiVkaq0OTSjW29Vs4RZ/b
PIKljZNrOmkK9wNKa91HPg4AIV4YQDv4nzUrpgnjkfki/PLfFc/nQ0Rhn97diJ4f
ZnR8Ke6l7RhGgdWYLMIJ64sdwGV+7A==
=tuWR
-----END PGP SIGNATURE-----

--6RF82eoPfhu8X3CB--
