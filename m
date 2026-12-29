Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534262;
	b=YE49e5/WsVto4nP2Xna+kEFPP6OlGgx+2sAXh6nZD17ISKo8XRc/qSW13NdWaDJPCPF1
	 zjMudlBFlMQvVPn+XuMzHQu7eHg4gAUPsBI472IMX3fRB65OMZHcTLMdZnBt9s1N7rCEZ
	 ojer1KVsu6pPhawjyWfwqWCFXihf6pbrtuMGT5sIBnTNZizM1aydLBFBxTDP5hb8mj5Hm
	 MpqZg8ZdkNjFbik69Jvluiy7BKOk+7C2aef+L/iWlTW12fgENbofj4Tm1Vv5LcvRP6w2C
	 bCDK+vYxOKVzJr2hdJI+kJC4JTRSYv1rKgHd9j+GgKj35d2iL/+N10zNfRMv8e/CWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534262;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=eAGAAVy/g+TnZ6mhsaRYBWMUFxYSntdnhhmQbZm4vfc=;
	b=l3LNzSwlszLc5qbzndwTB+A9u7pGm7m8iHIRukGVhsJxhPV+6U73dCCgmnEU1tKcBUo4
	 KWN8FeKuHp7NYk5c6FW9u19zuVwbdtePhT0IF7FmPF8mNW7TG+5QAZRt8yqypO1w35841
	 mrJZX1YSzCxMserh0Gi2UxHkaxaK+jS9cr4jqPHrDRUaf+y0Ip6q0MKQSyHYtfh+fXJf/
	 JFN5q0jTWovEuqKfXVsKK0WIWXNbccEThg3onETkE0hs+pTnTL3qTNdO8K1cbUy1ZBcR4
	 dW4RoH9G4BNFqya4ty9i9faLWu17rav3mmaiX9f0FcEI1F60QW74wgwYnjgx0A/BiHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0B7606A31F;
	Tue, 29 Dec 2026 08:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:50:57 -0800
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
Subject: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Tue, 29 Dec 2026 08:50:34 +0000
Message-ID: <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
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

Also declare the compatible for the S4 SoC, which uses the G12A
programming interface, with its registers in a standalone ANACTRL block.

Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 65 ++++++++++++++++++++++
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 29 ++++++++++
 2 files changed, 94 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
new file mode 100644
index 0000000000000..fffaf816d543d
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
@@ -0,0 +1,65 @@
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
+  On Meson8, Meson8b, GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is a
+  child of the HHI system controller described in
+  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+
+  On S4 the CVBS DAC registers are located in the ANACTRL register area
+  which is not modeled as a syscon. The CVBS DAC node is then a standalone
+  node with its own reg property describing the VDAC registers.
+
+  GXM reuses the GXL programming interface and is therefore described using
+  the amlogic,meson-gxl-cvbs-dac compatible.
+
+properties:
+  compatible:
+    enum:
+      - amlogic,meson8-cvbs-dac
+      - amlogic,meson8b-cvbs-dac
+      - amlogic,meson-gxbb-cvbs-dac
+      - amlogic,meson-gxl-cvbs-dac
+      - amlogic,meson-g12a-cvbs-dac
+      - amlogic,meson-s4-cvbs-dac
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
+        compatible = "amlogic,meson8-cvbs-dac";
+        reg = <0x2f4 0x8>;
+
+        #phy-cells = <0>;
+
+        nvmem-cells = <&cvbs_trimming>;
+        nvmem-cell-names = "cvbs_trimming";
+    };
diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f3a85c67ce8a8..05955be81c26c 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -24,6 +24,12 @@ properties:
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
 
@@ -36,6 +42,10 @@ properties:
   phy:
     type: object
 
+patternProperties:
+  "^video-dac@[0-9a-f]+$":
+    $ref: /schemas/phy/amlogic,meson-cvbs-dac.yaml#
+
 allOf:
   - if:
       properties:
@@ -77,6 +87,11 @@ allOf:
 
         power-controller: false
         phy: false
+        "#address-cells": false
+        "#size-cells": false
+
+      patternProperties:
+        "^video-dac@[0-9a-f]+$": false
 
   - if:
       properties:
@@ -99,6 +114,12 @@ allOf:
             - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
             - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
 
+        "#address-cells": false
+        "#size-cells": false
+
+      patternProperties:
+        "^video-dac@[0-9a-f]+$": false
+
 required:
   - compatible
   - reg
@@ -118,6 +139,8 @@ examples:
         sysctrl: system-controller@0 {
             compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
             reg = <0 0x400>;
+            #address-cells = <1>;
+            #size-cells = <1>;
 
             clock-controller {
                 compatible = "amlogic,gxbb-clkc";
@@ -149,6 +172,12 @@ examples:
                 clocks = <&clk_vpu>, <&clk_vapb>;
                 clock-names = "vpu", "vapb";
             };
+
+            video-dac@2f4 {
+                compatible = "amlogic,meson-gxbb-cvbs-dac";
+                reg = <0x2f4 0x8>;
+                #phy-cells = <0>;
+            };
         };
     };
 

-- 
2.49.0
