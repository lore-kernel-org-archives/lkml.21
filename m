Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309670;
	b=wz3kq6CxHx+HlvC0rE7xq3qcWtPxFOeHt++EpeO2CuTy98mteBqbXjKfO0n7RS3sTPfS
	 ddYlcVH0wy08sfUMrMqYEsDYxeBrrcPquiPtVC76emkufsSaqEATKqUlh1leg5YztMg4R
	 1j3PdKBvv8d0N12KdOfPq8G18JQfLiVJdZn8YI5hWRYT1kkMAnW6FpojKk3UFwqL/Nluc
	 ILgO+Sle3LatqLdzYJm2FQWesscDScmMAtPQHVT9bPW8EkrNndo+PFfr0wjyzoSw8ZMp2
	 JFuPXLKxKAo+mdNYvnEYOUH4NQ4/bR8Qg/4CwOzfQlopBc1OQq+cLbe9vfN8UOp9Erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=6RndK8bLOgcI9dmWpX5DEwwYi7n6TLcNhJ/eILkJZfI=;
	b=Jxr6D4j9Jp8JH0ux7Lno4jifBm9PhQRDc77KKcd+0SZEFO6vRuOHFMaC7ein9cBPYYXL
	 4VbB35QkF7X7whRBQKZ5vcb2GbSUyMnCxFHvgQM2X4yicXMZJh8Pf0Qe1RFp8bXfWXtEc
	 QZ6jckR/OKEn3+nysPykg8bW1aLcCqAz9/3SOyqBhGpQ75tg/bFxyykXr1fDGZGsbeCz1
	 MPqRvBxg7vxtwHXWt3R/diAZw2CCMcznh1TvBTCfNKtckweM5WnaCkRTwETgfd11hQHRS
	 fEzx2Sg0Oe0McUNM+O84Lo3bJat4f82sjM40SfabHBOxNe9oZ6vl/bATUQ5EgCuBgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WSG/hQ+C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86D8606A330;
	Thu,  3 Dec 2026 14:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSG/hQ+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CF3F1F008A0;
	Thu,  3 Dec 2026 14:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309670;
	bh=6RndK8bLOgcI9dmWpX5DEwwYi7n6TLcNhJ/eILkJZfI=;
	h=Date:From:To:Cc:Subject;
	b=WSG/hQ+CNV/dEuUDlWQNcYsjgncQER6ULUi1m2BaGsd426uCoXzD1XNrXxk/TbFFq
	 FjxL64uw3/1V4dyc05Q2+0SsdV0GINCqWpxaHjdNlT/yn7v6Ovzssi3O3/pLL+8Fb2
	 NS1W0v+YP4/Dj5RDVaNBRkaOIet00sCDSqmtgermHcO2HY/g8p47k6hduIS5pjIAyH
	 GzR5NmGfkecPZMl11B/UrFUODdL5uaC7PVuFB/uzW6a3GQdDdsrC95/kOcnij4lVE6
	 qLnGYS2m1HL6tdkBKN2PnkBazZn1RRGoBvMppI9YOYAioFbqjnTaOMuBnh/v2lzCvi
	 BTFndOI66Fxdw==
Date: Thu, 3 Dec 2026 14:54:25 +0000
From: Mark Brown <broonie@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: linux-next: manual merge of the pci tree with the origin tree
Message-ID: <axGCoVrax66xSl2u@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="qeGAmqu1QKcjpOKE"
Content-Disposition: inline


--qeGAmqu1QKcjpOKE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pci tree got a conflict in:

  drivers/pci/controller/dwc/pcie-qcom.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  84b8d44c17e81 ("PCI: qcom: Implement shutdown() callback")

=66rom the pci tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/pci/controller/dwc/pcie-qcom.c
index efad7c8d15792,5ab76b60cdc6d..0000000000000
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@@ -2007,7 -2027,11 +2027,11 @@@ static int qcom_pcie_ecam_host_init(str
  	struct dw_pcie *pci;
  	int ret;
 =20
 -	pcie =3D devm_kzalloc(dev, sizeof(*pcie), GFP_KERNEL);
++	pcie =3D devm_kzalloc_obj(dev, *pcie);
+ 	if (!pcie)
+ 		return -ENOMEM;
+=20
 -	pci =3D devm_kzalloc(dev, sizeof(*pci), GFP_KERNEL);
 +	pci =3D devm_kzalloc_obj(dev, *pci);
  	if (!pci)
  		return -ENOMEM;
 =20

--qeGAmqu1QKcjpOKE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRgqAACgkQJNaLcl1U
h9DhdQf/WQVjrT6EGBqukzGfPVxgLCAnZe6ZOpeojxOz4fmNNVEvzQMZfinBAvFp
ROQMRCC9EqJi650Kuuu06RqDy4mZ6Anm1YBlShsJ8ouUs12JNHFAN1DtcvU37sBW
Z+tGQyduiTR19fLGWhiGJlAnle2Uyb/GpSb6d0S1uVAtFBzWazdl22Yfap9S1fDN
h39aNZdBCnh7NoTkv3bSvRHoYA7G6rFXdo3yU3ASj7kRGUVBRdPr+TRfbzoyaAcv
H5GMWnLWQzgru1xJ4bcn/JBQRzrbsnuXvPV+hz/74qIQZfExijBHFJWv04FoS86m
YBv5liCN11f+uSE7KeGpzRX/GGC+xw==
=3OyS
-----END PGP SIGNATURE-----

--qeGAmqu1QKcjpOKE--
