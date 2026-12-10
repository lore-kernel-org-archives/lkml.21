Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911518;
	b=1f5AQRJU2h9K2TN2BJSLiADu9qX16/i4IKMtGrwUImPVAU23JgcmMvd+fSR5zkJ4hSCy
	 hh+7kCDt2J3793vpmdFUEzYiiU6Bm81Z2OKBBH0CfN/Rf5ZT5cKtd0p2dh1Bp6MA53kQV
	 CmVk7v5OkfxHFOnmKqGXy+YuirYD/yb+FZ+HZesIF5DFfbwMyJtpeH0vod/slyRLJ1CIn
	 Z/IKxaF/RAbiv7RRV18ePeQQ2fclx0MvjgkTXSy/86ybx4CemtYSGBkK9PY53baM0/5zH
	 +gKHyxsN8S+lYzHayaxuSqTGoAzJiVLwve2wNehAqLoddob/eOc+OZVFmx3b83PHZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=vTgNrb9Kz/RzofEXyRJ3kWXfUGPrwJ7xTENOJSf/aVg=;
	b=T+FI4sZ5tZCQEWveWJtyf1wdGZwjr7GgmCPjnhUme/kpi/DqpA8A3h0hvxByzbL5RgSY
	 VJlv5L29Je3vhGD40AdSbaTV/5dZRJ5rq4/QeZ5kwoJPcGh+hOAFID8hk5FzmesEZfzvn
	 mzldObwooQ4fugTbTjPUH6lFgjFuUwtBkrf59HThSy+CXFTo5o1xCBi8f8Rd7Ev33N5Vj
	 T232+5MBZO7XHA0dcTHW7okutHpThiBsIkBr6X8nVRSFf+69PXERrEg+yJwE0Mj4l9rC/
	 uSiyK4KVXqYTu+crQb7naTegYqL23zrAAAEBmNJLYWMOLiVvjvo7+fRv7V4Qv2mn5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy3bW9VF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36684606A69A;
	Thu, 10 Dec 2026 14:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy3bW9VF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF981F0181B;
	Thu, 10 Dec 2026 14:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911517;
	bh=vTgNrb9Kz/RzofEXyRJ3kWXfUGPrwJ7xTENOJSf/aVg=;
	h=Date:From:To:Cc:Subject;
	b=Jy3bW9VFna646IgM/8UUtu9tx7UVvEatPjL6+nTcpLCINBjd22z5x6wCIyZWcoWL1
	 5h5jQR0roUTxlJW73W6osRdjojwJ1tIrc6HtzWu0UT/MCLmh69++wDXk9XUtW5hQ+e
	 ZRSHECEjJcQST/NFGDYYdm9TYoRmz4t/T4+8qgmojrJurTCEUL6eSjHZNwtcFQO/1t
	 CwrpGfgZl9Rl8oaNCTfjapkrzl8ErltDNFR6AsfeyUm3G9XCPkRN/oUnDY2tiqvFs7
	 oGhS0lfEWRIhie3L84C6zFLygb6W4DtLed0qU/orxvka/b1ElIApSP6vCfPR6F8hoN
	 HxR8WKX8yfElQ==
Date: Thu, 10 Dec 2026 14:05:13 +0000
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
Subject: linux-next: manual merge of the pci tree with the pci-current tree
Message-ID: <axqxmXuzjytz9WFA@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Zse2pecmWDPlT/So"
Content-Disposition: inline


--Zse2pecmWDPlT/So
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pci tree got a conflict in:

  drivers/pci/controller/dwc/pcie-dw-rockchip.c

between commit:

  8e6f678dfd09b ("PCI: dw-rockchip: Clear stale link down interrupt before =
unmasking it")

=66rom the pci-current tree and commit:

  7c7fdcb6bb28d ("PCI: dw-rockchip: Add helper function for DLL interrupts")

=66rom the pci tree.  This is a bit gnarly...

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/pci/controller/dwc/pcie-dw-rockchip.c
index 2ef7ae97eb10b,10c508f96ec50..0000000000000
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@@ -690,11 -752,29 +752,31 @@@ static void rockchip_pcie_enable_enhanc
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
+ 	rockchip_pcie_writel_apb(rockchip, PCIE_CLIENT_SET_MODE(mode), PCIE_CLIE=
NT_GENERAL_CON);
+ }
+=20
 -static void rockchip_pcie_unmask_dll_interrupts(struct rockchip_pcie *roc=
kchip, bool link_event)
++static void rockchip_pcie_unmask_dll_interrupts(struct rockchip_pcie *roc=
kchip)
+ {
+ 	u32 val;
+=20
+ 	/* unmask hot reset/link-down reset event */
  	val =3D FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
+=20
 -	/* unmask DLL link up/down event */
 -	if (link_event)
++	if (rockchip->data->mode =3D=3D DW_PCIE_EP_TYPE)
+ 		val |=3D FIELD_PREP_WM16(PCIE_RDLH_LINK_UP_CHGED, 0);
++	else
++		rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
++					 PCIE_CLIENT_INTR_STATUS_MISC);
+=20
  	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
  }
 =20
@@@ -751,7 -824,7 +826,7 @@@ static int rockchip_pcie_configure_rc(s
  		return ret;
  	}
 =20
- 	rockchip_pcie_rc_unmask_link_down(rockchip);
 -	rockchip_pcie_unmask_dll_interrupts(rockchip, false);
++	rockchip_pcie_unmask_dll_interrupts(rockchip);
 =20
  	return ret;
  }
@@@ -810,10 -871,7 +873,7 @@@ static int rockchip_pcie_configure_ep(s
 =20
  	pci_epc_init_notify(rockchip->pci.ep.epc);
 =20
- 	/* unmask DLL up/down indicator and hot reset/link-down reset */
- 	val =3D FIELD_PREP_WM16(PCIE_RDLH_LINK_UP_CHGED, 0) |
- 	      FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
- 	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
 -	rockchip_pcie_unmask_dll_interrupts(rockchip, true);
++	rockchip_pcie_unmask_dll_interrupts(rockchip);
 =20
  	return ret;
  }
@@@ -957,7 -1027,6 +1031,7 @@@ static int rockchip_pcie_rc_reset_root_
 =20
  	/* Ignore errors, the link may come up later */
  	dw_pcie_wait_for_link(pci);
- 	rockchip_pcie_rc_unmask_link_down(rockchip);
++	rockchip_pcie_unmask_dll_interrupts(rockchip);
  	dev_dbg(dev, "Root Port reset completed\n");
  	return ret;
 =20
@@@ -969,6 -1038,97 +1043,97 @@@ deinit_phy
  	return ret;
  }
 =20
+ static int rockchip_pcie_suspend(struct device *dev)
+ {
+ 	struct rockchip_pcie *rockchip =3D dev_get_drvdata(dev);
+ 	struct dw_pcie *pci =3D &rockchip->pci;
+ 	int ret;
+=20
+ 	if (rockchip->data->mode =3D=3D DW_PCIE_EP_TYPE)
+ 		return 0;
+=20
+ 	ret =3D dw_pcie_suspend_noirq(pci, false);
+ 	if (ret)
+ 		return ret;
+=20
+ 	rockchip->intx =3D rockchip_pcie_readl_apb(rockchip, PCIE_CLIENT_INTR_MA=
SK_LEGACY);
+ 	rockchip->intx &=3D PCIE_INTR_MASK;
+=20
+ 	gpiod_set_value_cansleep(rockchip->rst_gpio, 0);
+ 	rockchip_pcie_phy_deinit(rockchip);
+ 	clk_bulk_disable_unprepare(rockchip->clk_cnt, rockchip->clks);
+ 	reset_control_assert(rockchip->rst);
+ 	if (rockchip->vpcie3v3)
+ 		regulator_disable(rockchip->vpcie3v3);
+=20
+ 	return 0;
+ }
+=20
+ static int rockchip_pcie_resume(struct device *dev)
+ {
+ 	struct rockchip_pcie *rockchip =3D dev_get_drvdata(dev);
+ 	struct dw_pcie *pci =3D &rockchip->pci;
+ 	int ret;
+=20
+ 	if (rockchip->data->mode =3D=3D DW_PCIE_EP_TYPE)
+ 		return 0;
+=20
+ 	if (rockchip->vpcie3v3) {
+ 		ret =3D regulator_enable(rockchip->vpcie3v3);
+ 		if (ret) {
+ 			dev_err(dev, "regulator enable failed: %d\n", ret);
+ 			return ret;
+ 		}
+ 	}
+=20
+ 	ret =3D rockchip_pcie_phy_init(rockchip);
+ 	if (ret) {
+ 		dev_err(dev, "phy init failed: %d\n", ret);
+ 		goto err_disable_regulator;
+ 	}
+=20
+ 	ret =3D reset_control_deassert(rockchip->rst);
+ 	if (ret) {
+ 		dev_err(dev, "reset deassert failed: %d\n", ret);
+ 		goto err_deinit_phy;
+ 	}
+=20
+ 	ret =3D clk_bulk_prepare_enable(rockchip->clk_cnt, rockchip->clks);
+ 	if (ret) {
+ 		dev_err(dev, "clock init failed: %d\n", ret);
+ 		goto err_assert_reset;
+ 	}
+=20
+ 	rockchip_pcie_writel_apb(rockchip, FIELD_PREP_WM16(PCIE_INTR_MASK, rockc=
hip->intx),
+ 				 PCIE_CLIENT_INTR_MASK_LEGACY);
+=20
+ 	rockchip_pcie_enable_enhanced_ltssm_control_mode(rockchip, 0);
+ 	rockchip_pcie_set_controller_mode(rockchip, PCIE_CLIENT_MODE_RC);
+=20
+ 	ret =3D dw_pcie_resume_noirq(pci);
+ 	if (ret) {
+ 		dev_err(dev, "failed to resume: %d\n", ret);
+ 		goto err_reassert_rst;
+ 	}
+=20
 -	rockchip_pcie_unmask_dll_interrupts(rockchip, false);
++	rockchip_pcie_unmask_dll_interrupts(rockchip);
+=20
+ 	return 0;
+=20
+ err_reassert_rst:
+ 	gpiod_set_value_cansleep(rockchip->rst_gpio, 0);
+ 	clk_bulk_disable_unprepare(rockchip->clk_cnt, rockchip->clks);
+ err_assert_reset:
+ 	reset_control_assert(rockchip->rst);
+ err_deinit_phy:
+ 	rockchip_pcie_phy_deinit(rockchip);
+ err_disable_regulator:
+ 	if (rockchip->vpcie3v3)
+ 		regulator_disable(rockchip->vpcie3v3);
+=20
+ 	return ret;
+ }
+=20
  static const struct rockchip_pcie_of_data rockchip_pcie_rc_of_data_rk3568=
 =3D {
  	.mode =3D DW_PCIE_RC_TYPE,
  };

--Zse2pecmWDPlT/So
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsasZgACgkQJNaLcl1U
h9DuUAf/XQ8uL24iB6kXH0HmUJ/kNEzVnVcy2jWHNHUAe4fDMHoDmeu3750qbXHW
FheZAR88Eqig1uVy/UyWy69S7Y+MKZwHtRd4wtjuRF9gG79FcYY+zgnTurbIuYB4
UuB+4snqjGHSAgMUxRpt8CYWFbLJrg5zyigNDc5o/43Nkw6xQEqApdLJRvx2UKNR
obYddkSyuQXI9mSJjk05xS4QGPhoXJ+0ceK/9vSGD5Ztpu+Ti/Uq5y4LG/2Jfn8l
iXT/BY7JpbEUOb3xEFdsHf/Rt791sev5kjF4NOdSIYRUPgzz2+wZyVXF6Tv8Bg4a
20EvTDmxUWQMkuJsY2zxK5Y429UCGQ==
=ub7T
-----END PGP SIGNATURE-----

--Zse2pecmWDPlT/So--
