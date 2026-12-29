Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537688;
	b=Q0/8Gm7hk2Fg6Oi+yV3VKps1CwBy5nMFjFCnATBx9MGafiVSjD2mv2AAYd2z2H7qUWlm
	 wIepw6ly7xZX8K1lGVai4+0iMdk0oIbd3m4GxiUXHPIIKOFQ5XGiBZBh/rX8zjQ5nkKMo
	 p0kIjkEY6TGyvR5/9j+y0sjJLneEUo+ea+8TZbteDb+W/P5JvJ3HwQoLq93Wo1+VG8iWA
	 en5+AItV9qXvktIoARlOReolmuydmFz0QEZa1sBnmBc/XNln08lmmW7M+mFSHjJtKnqM3
	 PQTijPmpU3MXbQkDQ7vJI+S5kIjqTY21jXJ6VR0MeLs7GvCM8q6QKqTiAzh+IdaWpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=/SNZ7yXvVYzp/t/WVM9IWh/TM2y+8dEGZzVZ8/XkeR4=;
	b=qsev/uxyx+O0ZhqlwcT2fkPePfqE5HlXMovMgF9BsAOQClGTvu6enknmf6buhE58cCC7
	 bfxzFh0AK3lflCVVOjnD26sS305hfkv/fXgYknocTc5FZLY5u/C3G6ACCtADJQiHWtSxa
	 K8C+3dLUrxh9otsHLXT/SY/nixmQLBr6qdHeys7kf0qnjHZgm7v4zSSsi/Sn2wMyxFFVc
	 uhtISo0AFg9EnXyCJ1Y2j25FBqtZLcVbVudg924pydZxLvsRVln9M4hiZtcV2me6JMxZ2
	 /7OCifhJTXSOSsUGi84xzhhYcu9/Y6qw8vdy9v8EZdYmrC8RTVdmHTgGy7sA+Ut3FNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ9gWspA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EA5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ9gWspA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D731F000D9;
	Tue, 29 Dec 2026 09:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537687;
	bh=/SNZ7yXvVYzp/t/WVM9IWh/TM2y+8dEGZzVZ8/XkeR4=;
	h=Date:From:To:Cc:Subject;
	b=aZ9gWspA5RrQ1QRtEVUiBFAnb3DdJuLzJHdAir7WlF+8M/e6TTa7gujRQ4Qq0OTZU
	 V4Ld07JUHcar7Nw2yBZkEmC9b0gfhY+6amkd8R19FKzun1Luwz9tcgepGvb6ZJpPEN
	 nUhceg6EMFOU9GIUGJF+ySQP6a25zAzDeHJ9ouEb0TM7DjJEBRYcUCEpnYTXEssdDa
	 kGoSpAAiYhzws8HF9vx73PDDhUu8c+DmieQAB0lywPjgpD5RSzP8cN2hLH8HKOhbGx
	 hu9o6ce+nXwpD0ne8DiqhbCImFuvCZ1vobyxpDtSw+NLRH6D+wWpTBgitgdmHkUFF0
	 qzuXJPWmqSLTg==
Date: Tue, 29 Dec 2026 15:18:03 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>
Subject: [GIT PULL]: Generic phy updates for v7.5
Message-ID: <azOB0yeUuvfJ--pA@parshuram>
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
	protocol="application/pgp-signature"; boundary="MaYctwa+z1byXw/Q"
Content-Disposition: inline


--MaYctwa+z1byXw/Q
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Linus,

Please pull to receive updates for this cycle. As usual bunch of new
device and driver support and updates to existing drivers

The following changes since commit 7c2a2268bd3ddf3b2c674ebb7557ae24c22309d7:

  phy: rockchip: snps-pcie3: Raise the SRAM init timeout (2026-11-19 19:16:=
24 +0530)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git tags/phy-=
for-7.5

for you to fetch changes up to 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc:

  phy: ti: phy-twl4030-usb: convert to subsys_platform_driver() (2026-11-24=
 16:28:38 +0530)

----------------------------------------------------------------
phy updates for 7.5

As usual bunch of new device and driver support and updates to existing
drivers

 - New Support
  - Qualcomm SGMII SerDes PHY driver, Kaanapali CSI2 PHY support, Glymur qmp
    ufs support, IPQ9650 USB3 PHY support
  - Airoha AN7581 USB PHY support
  - Amlogic S4 support
  - Rockchip Naneng eDP phy driver
  - ASPEED PCIe PHY driver
  - CIX Sky1 DP PHY driver
  - Microchip ATA6563 and MCP2562 CAN support

- Updates
  - subsys_platform_driver() conversion for a few drivers
  - SGMII MAC selection for RK3568
  - Updates to Glymur USB3 settings, SC8280XP USB3 PCS settings, V6 offsets
    for PCS-AON clamps,  etc
  - rockchip snps pcie phy firmware updates

----------------------------------------------------------------
Aiden Isik (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos5515 compatible
      phy: exynos5-usbdrd: Add support for the Exynos5515 usbdrd phy

Bartosz Golaszewski (2):
      dt-bindings: phy: document the serdes PHY on sa8255p
      phy: qcom: add the SGMII SerDes PHY driver for SCMI systems

Brian Masney (2):
      phy: ti: omap-control: convert to subsys_platform_driver()
      phy: ti: phy-twl4030-usb: convert to subsys_platform_driver()

Chen Ni (2):
      phy: phy-mtk-dp: Remove unneeded semicolon
      phy: phy-mtk-pcie-sphy: Remove unneeded semicolon

Christian Marangi (3):
      dt-bindings: phy: Add documentation for Airoha AN7581 USB PHY
      phy: move and rename Airoha PCIe PHY driver to dedicated directory
      phy: airoha: Add support for Airoha AN7581 USB PHY

Christian Stefan K=F6v=E9r-Draxl (2):
      dt-bindings: phy: amlogic,g12a-usb2-phy: add S4 compatible
      phy: amlogic: meson-g12a-usb2: add S4 support

Coia Prant (2):
      dt-bindings: phy: rockchip: naneng-combphy: add rockchip,sgmii-mac-se=
l property
      phy: rockchip: naneng-combphy: add SGMII MAC selection for RK3568

Damon Ding (3):
      dt-bindings: phy: Add rockchip,rk3568-edp-phy
      phy: rockchip: Add support for Naneng eDP phy
      MAINTAINERS: Add entry for Rockchip eDP phy

Diederik de Haas (1):
      phy: rockchip: inno-usb2: Remove redundant dev_err()

Florian Fainelli (1):
      phy: broadcom: brcm-sata: Keep NSP ports in the shared PCB window

Hangxiang Ma (3):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Kaanapali CSI2 PHY
      phy: qcom-mipi-csi2: Parametrise the common status register offset
      phy: qcom-mipi-csi2: Add Kaanapali support

Hongyan Xu (1):
      phy: broadcom: ns2-usbdrd: cancel delayed work

Ioana Ciornei (3):
      dt-bindings: phy: lynx: allow downstream phys on the lane nodes
      phy: lynx: get the PHYs listed in the lane nodes
      phy: lynx: forward the phy_ops to the downstream PHYs of a lane

Jacky Chou (3):
      dt-bindings: phy: aspeed: Add ASPEED PCIe PHY
      phy: aspeed: Add ASPEED PCIe PHY driver
      MAINTAINERS: Add ASPEED PCIe PHY driver

Jon Hunter (1):
      phy: tegra: Clean-up Makefile for Tegra186

Konrad Dybcio (8):
      dt-bindings: phy: qcom,qusb2: Straighten out SM6125 and MSM8996
      phy: qcom-qusb2: Fix SM6115 init sequence
      phy: qcom-qusb2: Remove _SHIFT defines
      phy: qcom: qmp-combo: Update Glymur USB3 settings
      phy: qcom: qmp-combo: Update SC8280XP USB3 PCS settings
      phy: qcom: qmp-combo: Separate PCS misc clamp mapping
      phy: qcom: qmp-combo: Make v4/v5 targets use the right clamp
      phy: qcom: qmp-combo: Use V6 offsets for PCS-AON clamps

Krishna Kurapati (1):
      phy: qualcomm: phy-qcom-eusb2-repeater: Fix SMB Power leakage issue

Krzysztof Kozlowski (1):
      phy: qualcomm: Allow compile testing a few SATA and UNIPHY 28LP drive=
rs

Luo Liu (2):
      dt-bindings: phy: Add CIX Sky1 DP PHY
      phy: cix: Add Sky1 DP PHY driver

Marek Vasut (1):
      dt-bindings: phy: ti,tcan104x-can: Document Microchip ATA6563

Pengpeng Hou (1):
      phy: qcom: m31: propagate reset errors

Pradeep P V K (1):
      phy: qcom-qmp-ufs: Add Glymur support

Rob Herring (Arm) (1):
      dt-bindings: phy: qcom: Relax required supplies

Rosen Penev (1):
      phy: mediatek: tphy: simplify main allocation

Sebastian Reichel (6):
      phy: rockchip: inno-usb2: simplify and unify PHY op debug messages
      phy: rockchip: inno-usb2: ignore regmap_write return codes
      phy: rockchip: inno-usb2: ignore reset_control return codes
      phy: rockchip: inno-usb2: use devm for 480m clock registration
      phy: rockchip: inno-usb2: move suspend handling into new function
      phy: rockchip: inno-usb2: move suspend handling into clock prepare/un=
prepare for RK3588/RK3576

Shawn Lin (2):
      dt-bindings: phy: rockchip,pcie3-phy: Document firmware-name
      phy: rockchip: snps-pcie3: Load updated PHY firmware on RK3568

Sreeraj S Kurup (1):
      phy: mediatek: mt8195: Check PLL driver setting return value

Stefan Wahren (1):
      dt-bindings: phy: ti,tcan104x-can: Document Microchip MCP2562

Varadarajan Narayanan (6):
      dt-bindings: phy: qcom,qmp-usb: Add IPQ9650 USB3 PHY
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add IPQ9650 compatible
      phy: qcom: qmp-usb: Add IPQ9650 USB3 PHY configuration
      phy: qcom: snps-femto-v2: Fix order of arguments to qcom_snps_hsphy_w=
rite_mask
      phy: qcom: snps-femto-v2: Move PHY init registers to config tables
      phy: qcom: snps-femto-v2: Add IPQ9650 support

Vinod Koul (2):
      Merge branch 'fixes' into next
      Merge branch 'fixes' into next

Vladimir Zapolskiy (1):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add SM8450 compatible

 .../bindings/phy/airoha,an7581-usb-phy.yaml        |  61 ++
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml        |   1 +
 .../bindings/phy/aspeed,ast2600-pcie-phy.yaml      |  49 +
 .../devicetree/bindings/phy/cix,sky1-dp-phy.yaml   |  67 ++
 .../devicetree/bindings/phy/fsl,lynx-10g.yaml      |  27 +
 .../devicetree/bindings/phy/fsl,lynx-28g.yaml      |  27 +
 .../bindings/phy/phy-rockchip-naneng-combphy.yaml  |  13 +
 .../devicetree/bindings/phy/qcom,qusb2-phy.yaml    |  57 +-
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +
 .../phy/qcom,sc8280xp-qmp-usb3-uni-phy.yaml        |   2 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |   2 +
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   8 +-
 .../bindings/phy/rockchip,pcie3-phy.yaml           |   7 +
 .../bindings/phy/rockchip,rk3568-edp-phy.yaml      |  46 +
 .../bindings/phy/samsung,usb3-drd-phy.yaml         |   2 +
 .../devicetree/bindings/phy/ti,tcan104x-can.yaml   |   2 +
 .../soc/rockchip/rockchip,rk3568-edp-phy-grf.yaml  |  80 ++
 MAINTAINERS                                        |  36 +-
 drivers/phy/Kconfig                                |  12 +-
 drivers/phy/Makefile                               |   5 +-
 drivers/phy/airoha/Kconfig                         |  24 +
 drivers/phy/airoha/Makefile                        |   4 +
 .../phy-an7581-pcie-regs.h}                        |   0
 .../phy-an7581-pcie.c}                             |   6 +-
 drivers/phy/airoha/phy-an7581-usb.c                | 559 ++++++++++++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c          |  65 +-
 drivers/phy/aspeed/Kconfig                         |  12 +-
 drivers/phy/aspeed/Makefile                        |   1 +
 drivers/phy/aspeed/phy-aspeed-pcie.c               | 230 +++++
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c          |  11 +
 drivers/phy/broadcom/phy-brcm-sata.c               |   5 +-
 drivers/phy/cix/Kconfig                            |  18 +
 drivers/phy/cix/Makefile                           |   2 +
 drivers/phy/cix/phy-cix-dp.c                       | 993 +++++++++++++++++=
++++
 drivers/phy/freescale/phy-fsl-lynx-core.c          | 266 +++++-
 drivers/phy/freescale/phy-fsl-lynx-core.h          |  14 +-
 drivers/phy/mediatek/phy-mtk-dp.c                  |   2 +-
 drivers/phy/mediatek/phy-mtk-hdmi-mt8195.c         |   5 +-
 drivers/phy/mediatek/phy-mtk-pcie-sphy.c           |   2 +-
 drivers/phy/mediatek/phy-mtk-tphy.c                |  17 +-
 drivers/phy/qualcomm/Kconfig                       |  17 +-
 drivers/phy/qualcomm/Makefile                      |   1 +
 drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c     |   2 +
 drivers/phy/qualcomm/phy-qcom-m31.c                |  15 +-
 drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c |  34 +-
 drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c     |   1 +
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h          |   2 +
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c          |  95 +-
 drivers/phy/qualcomm/phy-qcom-qmp-pcs-v5.h         |   1 +
 drivers/phy/qualcomm/phy-qcom-qmp-ufs.c            |  99 ++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c            | 118 +++
 drivers/phy/qualcomm/phy-qcom-qusb2.c              |  37 +-
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 113 +++
 drivers/phy/qualcomm/phy-qcom-snps-femto-v2.c      | 194 +++-
 drivers/phy/rockchip/Kconfig                       |  11 +
 drivers/phy/rockchip/Makefile                      |   1 +
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c      | 307 +++----
 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c |  42 +
 drivers/phy/rockchip/phy-rockchip-naneng-edp.c     | 471 ++++++++++
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c     |  90 +-
 drivers/phy/samsung/phy-exynos5-usbdrd.c           |  43 +
 drivers/phy/tegra/Kconfig                          |   6 +
 drivers/phy/tegra/Makefile                         |   6 +-
 drivers/phy/tegra/xusb.c                           |  10 +-
 drivers/phy/tegra/xusb.h                           |  10 +-
 drivers/phy/ti/phy-omap-control.c                  |  12 +-
 drivers/phy/ti/phy-twl4030-usb.c                   |  12 +-
 67 files changed, 4105 insertions(+), 430 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7581-usb=
-phy.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/aspeed,ast2600-pc=
ie-phy.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-dp-phy.y=
aml
 create mode 100644 Documentation/devicetree/bindings/phy/qcom,sa8255p-dwma=
c-sgmii-phy.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/rockchip,rk3568-e=
dp-phy.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/rockchip/rockchip=
,rk3568-edp-phy-grf.yaml
 create mode 100644 drivers/phy/airoha/Kconfig
 create mode 100644 drivers/phy/airoha/Makefile
 rename drivers/phy/{phy-airoha-pcie-regs.h =3D> airoha/phy-an7581-pcie-reg=
s.h} (100%)
 rename drivers/phy/{phy-airoha-pcie.c =3D> airoha/phy-an7581-pcie.c} (99%)
 create mode 100644 drivers/phy/airoha/phy-an7581-usb.c
 create mode 100644 drivers/phy/aspeed/phy-aspeed-pcie.c
 create mode 100644 drivers/phy/cix/Kconfig
 create mode 100644 drivers/phy/cix/Makefile
 create mode 100644 drivers/phy/cix/phy-cix-dp.c
 create mode 100644 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
 create mode 100644 drivers/phy/rockchip/phy-rockchip-naneng-edp.c

--=20
~Vinod

--MaYctwa+z1byXw/Q
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE+vs47OPLdNbVcHzyfBQHDyUjg0cFAmszgdMACgkQfBQHDyUj
g0f0tBAAspNDwzoc9v6DjtGZnBJL2h68QWJYDYEQlTkkQO43KOBee/La1x/ZeZmb
X8ldoD6NnDO8ebw6kwrvk1svxCp9nEkKFi2V15CjmaFs5VqYrbXsMza8FHPqs64Q
uLNB0XaSh1YAnH95db0BorJLeY51vyf1M2M+rem88yasUPbp/V/6OgZi3SD8dpBF
vVi/cdeNgCOeSIi9rpGVBjRrhimbFRbu5AD69KArcu+VIaUr3m/LeAFzgTtKYR1L
Kz1AfNEtiYkgihp+l432HB9iiDXPcGDVvEJpSYOusQgbW9izqYvzZ5e+gLymd3P0
gUKeWuKqaQnMVUJLKAdvx9xtgwRGEYKIvb+Aia8fTWiNBT3/ShSx1LpUCxX076eA
0a23AWtj9hrmEb9eqmhIBjrQ4xPJ9jCx8e6duEih/GNr+hbhTepfjnCfu5tGQRMa
8Q7D8rl26w324B4Xn74uerWAK2H/fhy3osfDcyWoYaHqq9ci7EMPHo79wnzd9LRS
lui6CDoRSyzG2b6WcLdCvYfN38n+inR/FpGimWSFjfFwx8hCXVRZrONgcQfZn3Bm
9HHyRVi+AODBbUvq6O4/eV8GkkZupR0lhKT4/2hBZg8M+RZu8ShHonPU7Yulodzi
CXlV2e0oodOVW+CRtUj+LaZBw5FTNUfA3zaORudc0psOgYTW0ng=
=3s5Q
-----END PGP SIGNATURE-----

--MaYctwa+z1byXw/Q--
