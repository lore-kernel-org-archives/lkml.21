Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434705;
	b=3CbSJUmsVzWamkrOOqcEQfpm1X+B8uR+UirrJLOUF7g82WxXjmEUtOvdfYep78b6bQv7
	 +oXCjAC8FHSb6Z1qqrjs4FR1kjOUtW7rZEYx3xmxx3zWegTONybYtTBRA0v9W5H8u6s4y
	 UdWWACmHLYFEDaXj4PoCBhpr0/5AjqcpvgJEan8x2wruvc7koD3M/J7S9eaK36BGNbsZi
	 HrpfSJ3Zm/tihS4WR44pketvm8PsyLu94d1fxCfLJJQt4uWhwBCSf+XW56ImO6bt0nvXN
	 ArIPQr2p5lfD2mGl6QcXiEeM3by8CReqB9dr8GzWZSmMcFZ6HsQDImxWRniuRX/fgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434705;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=CxRQFPnkOkZL2modfAKyiZeM8D8usftBfK9Bu11vTas=;
	b=EaHkw/woA9L72IgLPplagzJYNlYINBakREq8YflCSXFJzQ9eNMdwO15y8rRJLOMLU3hw
	 vMmkPpDNT7CfDQfT88etVEJPGainmEbpxnxE8EYKDeVMZPIGU18lPBLoR9kd7Glr0q/zN
	 vbEELEvciVo6fR2Er5TeqagG+4/7Y4MT2EPiMD1CRo45aBeMkVFmbYRdik2P4FNqS2xD2
	 idof8psFqh55+2fs0omNTGcZilx2A8iQELuofqjQtTQqiL4IG177YCX6uOba7y6dEJx1Q
	 poIZFoCY8kRGAWsoy1KAn7el5xBLuxNXe+uX4LLroeCZUdNmgxv4880pYftXchxiUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5116606A31F;
	Mon, 28 Dec 2026 05:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5116606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 27 Dec
 2026 21:11:33 -0800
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
Subject: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Mon, 28 Dec 2026 05:11:10 +0000
Message-ID: <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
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
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

Amlogic Meson SoCs embed a Composite Video Baseband Signal DAC. Add the
bindings for this IP.

The VDAC clock is part of the VPU clock tree and is currently managed
by the DRM CVBS encoder through the VPU node, so this binding does not
describe a clock for the PHY.

Also declare the compatible for the S4 SoC, which shares the same
programming interface.

Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 90 ++++++++++++++++++++++
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |  9 +++
 2 files changed, 99 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
new file mode 100644
index 0000000000000..e759890563f0c
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+# Copyright (C) 2026 Amlogic, Inc. All rights reserved
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,meson-cvbs-dac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic Meson Composite Video Baseband Signal DAC
+
+maintainers:
+  - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
+
+description: |+
+  On Meson8 and Meson8b SoCs the CVBS DAC node should be the child of a
+  syscon node with the required property:
+
+  compatible = "amlogic,meson-hhi-sysctrl", "simple-mfd", "syscon"
+
+  On GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is the child of a
+  syscon node with the required property:
+
+  compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon"
+
+  Refer to the bindings described in
+  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+
+  On S4 the CVBS DAC registers are located in the ANACTRL register area
+  which is not modeled as a syscon. The CVBS DAC node is then a standalone
+  node with its own reg property describing the VDAC registers.
+
+properties:
+  $nodename:
+    pattern: "^video-dac@[0-9a-f]+$"
+
+  compatible:
+    items:
+      - enum:
+          - amlogic,meson8-cvbs-dac
+          - amlogic,meson8b-cvbs-dac
+          - amlogic,meson-gxbb-cvbs-dac
+          - amlogic,meson-gxl-cvbs-dac
+          - amlogic,meson-g12a-cvbs-dac
+          - amlogic,meson-s4-cvbs-dac
+      - const: amlogic,meson-cvbs-dac
+
+  reg:
+    maxItems: 1
+
+  nvmem-cells:
+    maxItems: 1
+
+  nvmem-cell-names:
+    items:
+      - const: cvbs_trimming
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    video-dac@2f4 {
+      compatible = "amlogic,meson8-cvbs-dac", "amlogic,meson-cvbs-dac";
+      reg = <0x2f4 0x8>;
+
+      #phy-cells = <0>;
+
+      nvmem-cells = <&cvbs_trimming>;
+      nvmem-cell-names = "cvbs_trimming";
+    };
+  - |
+    video-dac@2ec {
+      compatible = "amlogic,meson-g12a-cvbs-dac", "amlogic,meson-cvbs-dac";
+      reg = <0x2ec 0x8>;
+
+      #phy-cells = <0>;
+    };
+  - |
+    video-dac@82c0 {
+      compatible = "amlogic,meson-s4-cvbs-dac", "amlogic,meson-cvbs-dac";
+      reg = <0x82c0 0x8>;
+
+      #phy-cells = <0>;
+    };
diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f3a85c67ce8a8..0285ac1dad891 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -24,9 +24,18 @@ properties:
   reg:
     maxItems: 1
 
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
   clock-controller:
     type: object
 
+  video-dac:
+    $ref: /schemas/phy/amlogic,meson-cvbs-dac.yaml#
+
   power-controller:
     $ref: /schemas/power/amlogic,meson-ee-pwrc.yaml
 

-- 
2.49.0
