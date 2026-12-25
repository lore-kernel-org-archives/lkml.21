Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173735;
	b=cbCtpG5lsaHwlie/xgP5z4xIsfh9YIKONQkpysslACCjzG/uUHUiKul5kzJ7DYR0F7uR
	 EhDZKrM6OA9m26FrL2/8CyrB7B41J6fSo8EgAm1NhNyG0dZB9ZDYlg29DIo9VPfPk/993
	 ME+LBNQYweCilUHtYP/+pWFLGZT+40JqlVrI5h4QCIsIKHOnG7FE5Whasp/aJ0BAmbHan
	 jYNZ7Q0TmHUokfidjsVFZaXtrvmFpQY0VRPy417w5paFZgrK/DUIW+IgH60OYLUQMY3ma
	 wcNumrc+S7Bxr5vasm0r4hrHr9PwMsttV8GU2RDofx3bGtxh0jrb4adNktbT0eiB64g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173735;
	h=DMARC-Filter:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PZ7+0pKfrwgdcUWpVCbK72s0AdyrUs/oNXpxFYefafk=;
	b=D0NJS1BO5D3rTYp+WWx5WIrkLYeh85Owj05998zfavdM5IZkequWtCleTCqDhtDS3hfh
	 XIEo/wozZRxwrcwgxvmmxG5piRawcegw8Kmi+1IhZRUj7rKTEFDpeCj+VdY8vVDJE29M+
	 ffk5GBwlhXz9WqQqbOBI83/Xd/7o3tQ9Etfzs5myIH5AGwtpI8dAx7Bt9SNPY3WNKSbh8
	 ZpYGStQhJszLcshd5aZucGtF3I5UztZQWh13YUOHACywQGGFJvDkOuf/Nn76jhn7UkNea
	 kOp/wAcvJzLjNvRE8nMvwXUDquXY7jjt9oCBmU7se0tLavVv3SphBxDGrmAXKEa0Zmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58C2606A323;
	Fri, 25 Dec 2026 04:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:42:03 -0800
From: Cheng Li <cheng.li@amlogic.com>
Subject: [PATCH 0/6] drm/meson: add CVBS DAC PHY support for Amlogic Meson
 SoCs
Date: Fri, 25 Dec 2026 04:41:52 +0000
Message-ID: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABD0LWsC/yXMQQqDMBBA0avIrBvQQYv2KtJFMk50BGPJqFjEu
 zfa5Vv8f4ByFFZ4ZQdE3kRlDgnFIwMabOjZSJcMmOOzQKwMbU4NzdO0Blm+Bj3a0tWNr8hDij6
 Rvez3sH3/rasbmZbrAuf5AyWs8qtyAAAA
X-Change-ID: 20261225-cvbs-community-2f2a4b89f5cf
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>, Cheng Li
	<cheng.li@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798173722; l=2298;
 i=cheng.li@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=hHIU74bt7Z9Zy1OTYvLLvZRIymeRhZtLvfrdtO7bIqA=;
 b=bmVyKTswDY9KmZdkXnKuARzPHTz9FHT7Zw5U4NHS5xqCp0l8e2Zr7sL8gZLro3NwBqdQImRMy
 2daQYlO6miBDDr1CjNLjbiLEzDMVJ6u4MNCco7+/DxN+a2zdHyxezEV
X-Developer-Key: i=cheng.li@amlogic.com; a=ed25519;
 pk=aGSOUsaIf18Sbfp4kxgJ0e38kjTNc5/OEzdkoGNMvyM=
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
Cheng Li (3):
      drm/meson: cvbs: switch to PHY consumer API
      arm64: dts: amlogic: g12a: add CVBS DAC PHY support
      arm64: dts: amlogic: gx: add CVBS DAC PHY support

Martin Blumenstingl (3):
      dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
      phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)
      dt-bindings: display: meson-vpu: Add the CVBS DAC properties

 .../bindings/display/amlogic,meson-vpu.yaml        |  12 +
 .../bindings/phy/amlogic,meson-cvbs-dac-phy.yaml   |  85 ++++
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   9 +
 arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts    |   4 +
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   7 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   4 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   4 +
 drivers/gpu/drm/meson/Kconfig                      |   1 +
 drivers/gpu/drm/meson/meson_encoder_cvbs.c         | 179 +++++++--
 drivers/gpu/drm/meson/meson_venc.c                 |  13 -
 drivers/phy/amlogic/Kconfig                        |  15 +
 drivers/phy/amlogic/Makefile                       |   1 +
 drivers/phy/amlogic/phy-meson-cvbs-dac.c           | 444 +++++++++++++++++++++
 13 files changed, 737 insertions(+), 41 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-cvbs-community-2f2a4b89f5cf

Best regards,
--  
Cheng Li <cheng.li@amlogic.com>

