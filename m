Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534273;
	b=ttgpeeraHj3fSDjgRJMlPiANFitoDFmdh+ZZ+mPfDEXHR2J/Q5+agJBM1RJ/QL4A43i1
	 5UPsDjD8zReLo3JNJ00gkeTBnzL9N3RTbZ1gvxLq2dH1s+LR93Xj5OqE+iqV+hcwYimfR
	 hMuF6tFf2GPKNdtSB1FQ/x3/8adcUStiA7GW3LTeEX8/WsjdhOD0K/nRdZ6XOCAkF9C7R
	 S90cCNPJbM8lGrOIT8bNQ+TXQ9hg1q1YIchSckFEYKx2/cez+2MRG6kxuCC4AvpAwwkfr
	 d4fR3GyfsEs+ZTVWiuPgRwueE6OSJjXa1wUj0VCHCGRDu0TNPvwhxoIKb5yYXZdTQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534273;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=PDKwXzXpQsYir95B6N5GPp8E51mgI8fvL+dzu1JMyNg=;
	b=U/L6xaJav77ylXuj0KwX6RxyTMAJjLHdFCu6JZoMsX6kMq3iApXrgzh0pHtpYg6DqAHZ
	 zTCEFXWI5VppTEBMbOiWJB4Sx2CozOBa8JaXc1mC45G5Rx7IXMnzRoWAlzG6mp3qB46cG
	 lmGXzLVMFCVn5e0o7f4klNKFRAjT/Nf2dWzuE+NmFGj9DidCmG7BgmElMxK9e9l50h2eP
	 fJ+ho+ng+f6uYw+MIae9GE1xDKBfiYszwfK7QSbjtzuK7BHwqrNBEQaSWNsbx8/j+0DD5
	 tFP2rVh3oZxbflpDzH84c/0MWeZU+oqtHpHlW45km6uKA0i26Q7jeOy1dnfvsYC+i6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CB4606A691;
	Tue, 29 Dec 2026 08:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CB4606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:50:52 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v3 0/6] drm/meson: add CVBS DAC PHY support for Amlogic Meson SoCs
Date: Tue, 29 Dec 2026 08:50:33 +0000
Message-ID: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261225-cvbs-community-2f2a4b89f5cf
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Amlogic Meson SoCs embed a CVBS DAC which converts the digital video
signal from the VPU into the analog composite video baseband signal.

This series models the CVBS DAC as a generic PHY:
patches 1/2 add the dt-bindings and the phy driver for the CVBS DAC,
covering Meson8, Meson8b, GXBB, GXL, GXM, G12A/G12B/SM1 and S4.
patch 3 adds the phy and phy-names properties to the meson-vpu
binding, and patch 4 switches the DRM CVBS encoder to the generic
PHY consumer API, moving all SoC-specific VDAC register handling
into the dedicated PHY driver.
patches 5/6 add the CVBS DAC nodes for the G12A and GXBB/GXL SoCs.

The PHY driver keeps backwards compatibility with old .dtbs through
a platform_device_id table, so boards with old device trees keep
working CVBS output.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
Changes in v3:
- dt-bindings: drop $nodename and the parent syscon compatible snippets
  from the description, use only SoC-specific compatible strings, keep a
  single example, and add #address-cells/#size-cells plus a video-dac
  node to the GX HHI sysctrl example. Constrain video-dac nodes with
  patternProperties and reject them on the AO/AXG sysctrl variants.
- phy: add the HAS_IOMEM dependency, use nvmem_cell_get()/nvmem_cell_put()
  for the trimming cell, fix the S4 ANACTRL description, drop the
  mod_devicetable.h include, and fix the driver struct alignment
  (review comments from Krzysztof Kozlowski and Uwe Kleine-König).
- drm/meson: add a PHY lookup plus consumer proxy device for old DTBs
  without a CVBS DAC node, do not register the CVBS connector when no
  PHY is available, track PHY power state, and select
  PHY_MESON_CVBS_DAC with a HAS_IOMEM dependency.
- arm64: dts: use single SoC-specific compatible strings for the GXBB,
  GXL and G12A CVBS DAC nodes.
- Link to v2: https://patch.msgid.link/20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com

Changes in v2:
- Fix the build error in the DRM CVBS encoder patch.
- dt-bindings: rename the CVBS DAC binding, fix the sysctrl compatible
  description and nvmem-cells maxItems, correct the S4 example
  indentation, and add video-dac and address/size cells to the GX HHI
  sysctrl binding.
- phy: select GENERIC_PHY, set reg_stride, clear the reserved bits on
  power-off, propagate regmap write errors, fall back to the default
  trimming value for invalid nvmem data, and document that S4 CTRL1
  bits 8..31 are left untouched.
- drm/meson: fix the PHY reference lifetime and clean up the DRM bridge
  on probe failure.
- arm64: dts: add address/size cells and two-cell reg entries for the
  G12A and GX CVBS DAC nodes, and drop the redundant U200 status
  override; update the commit messages accordingly.
- Link to v1: https://patch.msgid.link/20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com

---
Cheng Li (3):
      drm/meson: cvbs: switch to PHY consumer API
      arm64: dts: amlogic: g12a: add CVBS DAC PHY support
      arm64: dts: amlogic: gx: add CVBS DAC PHY support

Martin Blumenstingl (3):
      dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
      phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)
      dt-bindings: display: meson-vpu: Add the CVBS DAC properties

 .../bindings/display/amlogic,meson-vpu.yaml        |  11 +
 .../bindings/phy/amlogic,meson-cvbs-dac.yaml       |  65 +++
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |  29 ++
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |  10 +
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   9 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   4 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   4 +
 drivers/gpu/drm/meson/Kconfig                      |   2 +
 drivers/gpu/drm/meson/meson_encoder_cvbs.c         | 233 +++++++--
 drivers/gpu/drm/meson/meson_venc.c                 |  13 -
 drivers/phy/amlogic/Kconfig                        |  19 +
 drivers/phy/amlogic/Makefile                       |   1 +
 drivers/phy/amlogic/phy-meson-cvbs-dac.c           | 532 +++++++++++++++++++++
 13 files changed, 883 insertions(+), 49 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-cvbs-community-2f2a4b89f5cf

Best regards,
--  
Cheng Li <cheng.li@amlogic.com>
