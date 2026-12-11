Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001760;
	b=X1wSxeRhqmY4k5Bkec4AR59s5MxsFZHyKVAS7lFvHO4McTkRMisVYI1mAgDidBPaTjXc
	 SsGTk98GWb1q+17G+cL6uDwJI1BdChLxgfOdCgiDPM3TkDZAe/4Vl7WaocvCgThFByyws
	 piz+93V9q0KAXCtMPCFjo/mjA+fWczK7krrpMhl6r2VS2YSxQHk56Dtaft15LJmKQR9Mg
	 cnzl52ssXKSXToJ2IUIb/mMdervK3A3CxOgsIGkl+8K+/Xod4MEYHsHNbOc/eYRN2BQ1O
	 i4ZX7ZGH7XABjq2b+ulZ5cVrvssBJ0kPbUnd9IrLSK11024KaABfInOt67KcC8B7GWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=e7ZIDYg3fkqXg5aYbS/HxqFOHclZip1jfUwXobHFoLA=;
	b=y9X2DdUMEIX6y2EWcVR4OGj/4r99uz4O2rGlLthRmZXuzB5/p3FJekU5RGDTDkrpO4lf
	 y14rEy/lu9GG//tP6NvsUfnMDHYEdpqYzjqxZpsc8oxshvYV2pX4xiOqQW1joixEI/sKM
	 BH/eWYqBdDueBxPbHyMmHOBg3xarvoRkgSjTrX6k8mzDQ2whjSp08YcvZDexMs54/Lj5Q
	 gBi56UPQ1tbG5HcBpHVpHmdA53Y45gl39Yg7jLJkdTZ+9vebJHb+2t6RQH/4tIG4s6Uq6
	 0dOW1iC5uHgMQgAKtKSrRvIaIFltVrcx7diOeDSYdfyBoGfTS11MkBcxiOaWL3z0ZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W00hKRHM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9716D606A31A;
	Fri, 11 Dec 2026 15:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W00hKRHM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F071F01562;
	Fri, 11 Dec 2026 15:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001760;
	bh=e7ZIDYg3fkqXg5aYbS/HxqFOHclZip1jfUwXobHFoLA=;
	h=Date:From:To:Cc:Subject;
	b=W00hKRHMmvu0O3Fd6/pkuRSwjlJ9X0fiaD8ECSEZ+lHAr0mNOphZi92aNdiweSlI3
	 LCeeb4EGYpFJ8uGRlebUM9PcNW8a/zF3N5Cbjpxn6TioV6gMrvtGWBS5s/5sK98tcv
	 JKMZ5K+K2MYgRIA0TNy9eXjSRxoL+Dzd9f4snYaNJ21FQanzGs4hv3bhaukfWYvBmj
	 pxduB6UTpt1F8e/phzEWYXS7AYWaoiWCv0/JoIzm/4BzDbyASOu8TkNVwUQahXXNeL
	 /wL9vHy/lV2cK9MZUmrkm16UjUAqUF+G8c7A3ULVeBY4jXQoU1NjiLyyYc0EzcHg4h
	 7mvCk3kRktF7g==
Date: Fri, 11 Dec 2026 15:09:16 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Vishal Verma <vishal@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>
Subject: linux-next: manual merge of the cxl tree with the nvdimm tree
Message-ID: <axwSHGz4ChdnWMcT@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="OY+jMcEYM2jURhqP"
Content-Disposition: inline


--OY+jMcEYM2jURhqP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the cxl tree got a conflict in:

  MAINTAINERS

between commit:

  2af19cbcdb3e5 ("MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX a=
nd LIBNVDIMM")

=66rom the nvdimm tree and commit:

  9b5da39088f4d ("MAINTAINERS: Update CXL, NVDIMM, DAX, and others for djbw=
")

=66rom the cxl tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 8831df54b241a,9c2098d36f584..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -6866,8 -6726,7 +6866,7 @@@ M:	Davidlohr Bueso <dave@stgolabs.net
  M:	Jonathan Cameron <jic23@kernel.org>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
- M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  R:	Ira Weiny <iweiny@kernel.org>
  R:	Li Ming <ming.li@zohomail.com>
  R:	Richard Cheng <icheng@nvidia.com>
@@@ -7748,10 -7623,9 +7748,9 @@@ S:	Maintaine
  F:	scripts/dev-needs.sh
 =20
  DEVICE DIRECT ACCESS (DAX)
- M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  L:	nvdimm@lists.linux.dev
  L:	linux-cxl@vger.kernel.org
  S:	Supported
@@@ -15514,10 -15287,9 +15512,9 @@@ F:	include/linux/net/intel/libie
  K:	libie
 =20
  LIBNVDIMM BTT: BLOCK TRANSLATION TABLE
- M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  L:	nvdimm@lists.linux.dev
  S:	Supported
  Q:	https://patchwork.kernel.org/project/linux-nvdimm/list/
@@@ -15525,10 -15297,9 +15522,9 @@@ P:	Documentation/nvdimm/maintainer-entr
  F:	drivers/nvdimm/btt*
 =20
  LIBNVDIMM PMEM: PERSISTENT MEMORY DRIVER
- M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  L:	nvdimm@lists.linux.dev
  S:	Supported
  Q:	https://patchwork.kernel.org/project/linux-nvdimm/list/
@@@ -15544,10 -15315,9 +15540,9 @@@ F:	Documentation/devicetree/bindings/pm
  F:	drivers/nvdimm/of_pmem.c
 =20
  LIBNVDIMM: NON-VOLATILE MEMORY DEVICE SUBSYSTEM
- M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  R:	Ira Weiny <iweiny@kernel.org>
  L:	nvdimm@lists.linux.dev
  S:	Supported

--OY+jMcEYM2jURhqP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscEhsACgkQJNaLcl1U
h9BKQgf/ftXhw47CCtM5kwi63d40fRGr+Bn6jeVd3aMC1gpSpolsEve785iKJVXz
/451Q/U035cE5aMPPK/sQGsA8MzGakDoXIHlrnrGYtGV/ty6iHJeYXMifSrI2g5n
R+lApsvKUUUawcyEJFDm7BF3zTTaOtT399ribqBftcubzji7NlSAmVwImMVla8pP
HsyOeKBdK1BiY0DkiaDuppciHPFTxW3jcd4HFUICT4321F6vSMchR0BL7+imWYzr
0/9f2Am0Ssj5BmB66jBbrxd1vFv0of8efCdJrmjXYfJjzCea4/dqpzuSHtT4MBa9
mCsvZY7Btz7sNqDtiHUDrnPSL1BSvA==
=2NAQ
-----END PGP SIGNATURE-----

--OY+jMcEYM2jURhqP--
