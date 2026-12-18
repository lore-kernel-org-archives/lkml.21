Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613032;
	b=X13FhJ7m7dfmjv8WBQFelwscK1BCTwrIS9vhHWxA96k5ri4aWwPhtbs8UVG8pLgq3N1+
	 VwgUBdKz3PzalneFsvZfgmB3IN3ArOmabA/p8csIq0LENUZWNzxXxd9zwfgnBQR+lLDov
	 0r+jQxuRGtXxcgzr1iIWN9SOuyKkGN5cR5WrAN0DX2rjnsv4tVXEM1JB0E8KiwAUlncyS
	 Vv8aua1/DQnaav8v+6DvgnblOlCMtJwzQgXj/GCn4q2P8tBOdcO59cY00jWWSEZVhF4pV
	 sKOc8Z0b/zqCTM+bco16LutHlZce1SLXZjib0wlVlbdslJnLZSQtH81E1r+MFpaj3tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=baFm4afmATKMayae4lETDuith9A4FLr4HVp9iL8epiE=;
	b=eVpWj8n8/6q0/Aomjn1DeMHOSF7LjQi17RQ+uQDtjCxLxKOFMO1BRMCwk44uOPqMjWT/
	 +eQF2GBy+NP7s7NBjgU5h7+Y0v4Ir7poTHwPB353FiRAvV9ziU9GOKqxO41N9/469wWoW
	 NIK+81SxwPTeWbEeLxrdSURN833dIVyQ7bsQ5xiSQ5hHltbyh+IDJybJNuGBhDIgfOuCM
	 zMp0U00qCNTHkOTrztkQzDb1LdbCKX+meEB7XDIFjGq7oo7hizaZPU3ZyfsLFs+FZajIV
	 JodzhgZgHuOVrwYUwWua1hdF/aX/w0VMHlob/iR7wB5qCT9+ZqCRF0PoM4UBQPqjoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdPlF+xs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF16606A32D;
	Fri, 18 Dec 2026 16:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdPlF+xs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3181F000DB;
	Fri, 18 Dec 2026 16:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613032;
	bh=baFm4afmATKMayae4lETDuith9A4FLr4HVp9iL8epiE=;
	h=Date:From:To:Cc:Subject;
	b=YdPlF+xscyCs8NC6MYropWUtrbXZhvpLnnT82QB00gsx2l9pPfIRJ5Nb2VqDrY72b
	 MvaXul0Jn3xpt4ipZevzzKv9H+vp1ozZVxw+V30nI/svaoV689+LhzoBnGtupr5CAp
	 tJLWKCB9DEIPcdik8bS92MqljJ73fpBezXMuvc+OPu0sXAP9eXFxhqfM23tKta7glp
	 jHrfiAeWhL0z6WOwedtDe+TTfiRMQj5T3xbyFxEyzNgkK2ToRRn2Tx4JyNNBn+ewjM
	 Zg190YZPvydkG9rBHryXcC/bGfgPuhP51LQyysUItvScpPiTBEiwcbWnJIiRN/NFTJ
	 cD2/blmoB8fFg==
Date: Fri, 18 Dec 2026 16:57:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: linux-next: manual merge of the pci tree with the origin tree
Message-ID: <ayVl48E9u5RJTqwQ@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="b0ddk86l9ED774sj"
Content-Disposition: inline


--b0ddk86l9ED774sj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pci tree got a conflict in:

  drivers/pci/controller/dwc/pcie-dw-rockchip.c

between commit:

  8e6f678dfd09b ("PCI: dw-rockchip: Clear stale link down interrupt before =
unmasking it")

=66rom the origin tree and commits:

  6e7b93e6aa30d ("PCI: dw-rockchip: Add helper function for enhanced LTSSM =
control mode")
  f38ea4f25fd24 ("PCI: dw-rockchip: Add helper function for controller mode=
")
  5a791b38a9b6a ("PCI: dw-rockchip: Add helper function for DLL interrupts")

=66rom the pci tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/pci/controller/dwc/pcie-dw-rockchip.c
index 2ef7ae97eb10b,99fe69bc65a17..0000000000000
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@@ -690,11 -754,31 +754,36 @@@ static void rockchip_pcie_enable_enhanc
  {
  	u32 val;
 =20
- 	rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
- 				 PCIE_CLIENT_INTR_STATUS_MISC);
+ 	/* Enable the enhanced control mode of signal app_ltssm_enable */
+ 	val =3D FIELD_PREP_WM16(PCIE_LTSSM_ENABLE_ENHANCE, 1);
+ 	if (delay_link_training_after_reset)
+ 		val |=3D FIELD_PREP_WM16(PCIE_LTSSM_APP_DLY2_EN, 1);
+ 	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_HOT_RESET_CTRL);
+ }
 =20
- 	/* unmask hot reset/link-down reset */
+ static void rockchip_pcie_set_controller_mode(struct rockchip_pcie *rockc=
hip, u32 mode)
+ {
+ 	rockchip_pcie_writel_apb(rockchip, PCIE_CLIENT_SET_MODE(mode),
+ 				 PCIE_CLIENT_GENERAL_CON);
+ }
+=20
+ static void rockchip_pcie_unmask_dll_interrupts(struct rockchip_pcie *roc=
kchip,
+ 						bool link_event)
+ {
+ 	u32 val;
+=20
++	/* Clear the stale link-down event latched during reset in RC mode. */
++	if (rockchip->data->mode =3D=3D DW_PCIE_RC_TYPE)
++		rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
++					 PCIE_CLIENT_INTR_STATUS_MISC);
++
+ 	/* Unmask hot reset/link-down reset event */
  	val =3D FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
+=20
+ 	/* Unmask DLL link up/down event */
+ 	if (link_event)
+ 		val |=3D FIELD_PREP_WM16(PCIE_RDLH_LINK_UP_CHGED, 0);
+=20
  	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
  }
 =20
@@@ -957,7 -1033,6 +1040,7 @@@ static int rockchip_pcie_rc_reset_root_
 =20
  	/* Ignore errors, the link may come up later */
  	dw_pcie_wait_for_link(pci);
- 	rockchip_pcie_rc_unmask_link_down(rockchip);
++	rockchip_pcie_unmask_dll_interrupts(rockchip, false);
  	dev_dbg(dev, "Root Port reset completed\n");
  	return ret;
 =20

--b0ddk86l9ED774sj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslZeIACgkQJNaLcl1U
h9CDggf/QUiThG2a8umRR44cx5jK6D938C0ZcRaSakZO+QHWNvJXn43Lj4Dswpky
3yZJOFGreYD8WQ26a7PxzlQffr+D+ZazPcixpfJ2VC8XPuDLvk+2UclzKgHWvHBy
xOf+pq3Tskb8jUENgT46Hlkp+thMrwbgIjLW+wtr6PpnTDnSH8rYT/jPP5twJ9tg
anBvBE6N7vxqDrukInemXUHMkV5CM1FcIqdiInClWNuXh5cQpudBznUXfPtzC1Y/
hAnmnj5O+bZjsjlW1shocbiqXtvyScYhyvUHXoSR02zF2u/RLWe6g4t2Xhhg7Ec1
LwUq3OVZa+ryurBEcZHOYJxKXJPgvQ==
=M/lo
-----END PGP SIGNATURE-----

--b0ddk86l9ED774sj--
