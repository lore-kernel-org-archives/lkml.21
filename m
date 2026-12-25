Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173735;
	b=sa+WkwWMqDe/ab5R1rPc9BswPt6I01sJFlyzbmqR9F5ZeQU7Ugk/1Z5Kcj2vU/kG4HxK
	 4r/wJRORqH0MKFIAGKwrC9g1lXFGNTJLtlXUAMuqMzMxvAPNqSaqhgZBE82rAhe5tHSj+
	 Pj218SBhwURqkqYWkSHfYnCWBFZ+SiF5n7J6aJvrrhdfx9Hz9Ol4DS0AhiXHIYrTtrHar
	 stZHK1tGdKOLx7Ad55d9RJceVLaDmLZ3emAHEsToOOPN2t+LZbA+icxVIH7g/MPoBVtdX
	 U9BnKDQls5erS6cN0reYFC06xo6QlnwlEAO5lJGbSP2e75sKNriiIK+X+wZq9GMhkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173735;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=HNIYIefrgSBtSOA553lpNjI5LXE8Wjonra76OJu+Ilc=;
	b=knQRDvJLVaoH6jWgi68Yx4Aro6Pl6K1tldemA1dD1sC4KXA+aPGmlIMQKT4USw+TKlDp
	 ITHeeBr9h+q7w4w5Ypc5le/GsAQmDzyUnJ0ibfgmD0KbpWI9/UbxUpgNjqQebjMDbdRWf
	 3iWY2BjiiFXsVe1OGe8oQCsKexRd5KzF46eNvmoPJdjvla1ERfuAC5eG1ZvCeiwj4dgCJ
	 Hnim4O3tJUjtogk4IUpoEdycLjepd69RGMR4u1cESSIMPRmWD8I98S/BhUlcBC4xUGDUN
	 XrM2zfmdIEeQD+Zo7hHB6dg2kZjEBfNp5Kn0YsCSwgaaSMV9u+uCSzpJZTvC+scwpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23524606A333;
	Fri, 25 Dec 2026 04:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23524606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:42:07 -0800
From: Cheng Li <cheng.li@amlogic.com>
Date: Fri, 25 Dec 2026 04:41:53 +0000
Subject: [PATCH 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson
 CVBS DAC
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
Message-ID: <20261225-cvbs-community-v1-1-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
In-Reply-To: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798173722; l=3189;
 i=cheng.li@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=+Fao1yhExf1Us3KBUm9RGyxEO2CCX+Rq3qJ5L0KM8Ew=;
 b=vUpO93EGkcGh7ZTFA83trA0tEDAw/j/ZnF6qD2y5R+SyxiCDLDGFTOf6FJi6Vl8s9fmqyDtKv
 i+F//YU3vNXAIrfo2aOHhROVcSwhNRbr3ocLOH58++2C/SGyFSs5YHz
X-Developer-Key: i=cheng.li@amlogic.com; a=ed25519;
 pk=aGSOUsaIf18Sbfp4kxgJ0e38kjTNc5/OEzdkoGNMvyM=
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
 .../bindings/phy/amlogic,meson-cvbs-dac-phy.yaml   | 85 ++++++++++++++++++++++
 1 file changed, 85 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac-phy.yaml
new file mode 100644
index 0000000000000..240d4c1a4ed98
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac-phy.yaml
@@ -0,0 +1,85 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+# Copyright (C) 2026 Amlogic, Inc. All rights reserved
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,meson-cvbs-dac-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic Meson Composite Video Baseband Signal DAC
+
+maintainers:
+  - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
+
+description: |+
+  On Meson8, Meson8b, GXBB, GXL and G12A SoCs the CVBS DAC node should be
+  the child of a syscon node with the required property:
+
+  compatible = "amlogic,meson-hhi-sysctrl", "simple-mfd", "syscon"
+
+  Refer to the bindings described in
+  Documentation/devicetree/bindings/mfd/syscon.yaml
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
+    minItems: 1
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
+        compatible = "amlogic,meson-s4-cvbs-dac", "amlogic,meson-cvbs-dac";
+        reg = <0x82c0 0x8>;
+
+        #phy-cells = <0>;
+    };

-- 
2.49.0

