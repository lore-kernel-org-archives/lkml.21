Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058461;
	b=soUuCWUdPrL+7FCle75JEFi5NQPVqXqUZ6GGGgGVerPaoH58+nBvkxQ0vg98IuWBWbZJ
	 FSGll8y2UZ9EA6Xj4crYMFEO3pmZ/6LoyhgMdTHNTApc6GK87plE6ChxkJyAJctZlJRX0
	 4Z0Vn6vq+fRIar39YxVe1k+3W9Gwd90ma5ra/9d2x9q6ZImm5/+l3beRGNZhQDSthyRsS
	 Y1UEM/MNBeYDxttpA1LBNpRGo1Jga61K9nYXWKEX/o7+Kir75VfXtcUTDDHyegRsDkXOZ
	 JxfT8p3BCsALGG6T5+l1BS1jPxWNrpK3o7Ug3UeVTU3fiDZGEVj8JiNnUEwgxewyb7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058461;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ltUMO20sGOLGFoQegHROb+wEZFlRnXVxHEq3Bz202TE=;
	b=Sj5tFSi3/tcaeZ04YmSGGYBBeRp0/gnS5RRQTugJe2KfrI+8/lIzJ/g9sDLpXJnNrJGR
	 /RBqCIjivBM3Vw0X7igNEE9eUE3NFo5RGAt0CC1Fqrncm0MLxLMSyji1hupeXq65GjWaj
	 7fxRH9WyvaucDSwPyCI75XIQbBb1E46mk38mmpmEtRJPyErckQwgstbVH+H9sEF+3hufN
	 Ca482XsBi0lyvpr8r0ivwZNXsIlPX7VNvpF1CrOXb3kqjf0ZdKWIm1xOCuG2qkxIYBKLC
	 ip1yjJwBSsE9Z5A3pP7utNbm3qLQg9fstcXmz2Qx+syEFkxFQfLl+IQQVNGW3qU86Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkbMOIT6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2660F606A339;
	Sat, 12 Dec 2026 06:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkbMOIT6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797058460;
	b=Ezx4akI6rL6WMR0R9ycaKIrob4Nxu91re+7njnZyDd4IPWnJgIj08i1m0OR58qPYmXKI
	 pTQDj1tQ9jXZxdy+DoYPNMTnuIeObibJmFbc2sAc/R0ue4eHk5nE8+if2lRqlrMf+byd1
	 OVZJTkMyzE2aAC4/SERMlMY1nD8FvAiFw+N9C6Qk8mtVYu5p+wXn//iQKxf28130tDjUc
	 GQdV6ajPyL2ryJ3uza/xt+8dSBO7u0PkebenUnQjVgVxH6Stk8G0Huj7SzMcMH09roWnL
	 h7Hg7OxncxOANvQQc4jigkHHkaMitHXbAXsP8qfnQZ7qHLAh90RekLhV1Fzn+ReP1QA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ltUMO20sGOLGFoQegHROb+wEZFlRnXVxHEq3Bz202TE=;
	b=rci072YP+s/IKZlQzlWC6WQ5i2CpJz1qy7zgqE3R4Oi2467EOPPzhbRxWWg/dLRXqTX8
	 HceOHty1fVmMoMc8kQBH3eSwde8mgUwYa+4FJExuDepjr5zfGhvNoK+bWRXnAfrGSh/d+
	 Li7ETXFc8Ibw4uzjwlmdBChpxGxG/Kqg5uKZhkXMM5n4fOvVuatG/MyYJy5vQgr9wGN8Z
	 6iVSfgb8Ny293v6le5ETPhW/YapQVokjqfk32Ct/ROlCLQA38yR2TX/hRqmOU9LHkQAMn
	 krTD0SqLyCSPmMOPNkEKqQF82CIxiyTSaVtjCH4FQbJvr6tbyCKCn4y7XBmbkyE9Mag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC44C1F01566;
	Sat, 12 Dec 2026 06:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058460;
	bh=ltUMO20sGOLGFoQegHROb+wEZFlRnXVxHEq3Bz202TE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bkbMOIT6vdIRDj6BL61QSJtRWpgW5G+35T989B3lJJB8OvnCfQ82QdpBcCVGFY99A
	 kN/GGuvajs7pXr+yqcs76LWHWuxGLGBkIbBUt8XIDIRZmBRsAVlQLgHxjPS2czahnm
	 9C8gnhKCFIGOfTh6IIOIsrV9hx8nU+DhedQtlbzsil8f18cE81+jElTRGYiYwM9HLn
	 bKjxSZmpehXVFRIsXNkPceyct7PcmlXR6MbJ588nq/86vRCYr+nAG5A2/9avVCGpf6
	 P0ZczdLkRK+6LUD9YyghKqaqs3iBJT4pVb2eFaAFGvHsNclHjFQ9O+T8Bjtb1zbYrF
	 VL0uJwnQson8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5969452D06;
	Sat, 12 Dec 2026 06:54:18 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:53:27 -0800
Subject: [PATCH 3/5] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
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
Message-Id: <20261211-b4-n94ap-dts-v1-3-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
In-Reply-To: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797058453; l=14510;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=dEy/3ljspVJJmTTRTgWskIlxj495VfsHp69eBZhWQcQ=;
 b=Fp9RNwaaHq3MT3nPTdPdCpO2z8Arkap6VRMxPaESAcODeDua2cXADl0ZJNDSfkcHSp2Uu8/EY
 Piz+97uvdH1AEpxDqPzQIFYpjBh8wD5mRd7HnWWMIO1CPdIsNc0bF7r
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com
Content-Transfer-Encoding: 7bit

From: Shashwath <shashwath.manjunath@gmail.com>

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
 .../devicetree/bindings/arm/apple,s5l8940x.yaml    | 23 ++++++++++++++++++++++
 .../clock/apple,s5l8940x-pmgr-clk-gate.yaml        | 20 +++++++++++++++++++
 .../bindings/display/apple,s5l8940x-clcd.yaml      | 20 +++++++++++++++++++
 .../bindings/gpu/apple,s5l8940x-sgx.yaml           | 20 +++++++++++++++++++
 .../bindings/i2c/apple,s5l8940x-i2c.yaml           | 20 +++++++++++++++++++
 .../input/touchscreen/apple,z2-multitouch.yaml     | 20 +++++++++++++++++++
 .../devicetree/bindings/mfd/apple,pmu-d1881.yaml   | 22 +++++++++++++++++++++
 .../bindings/mtd/apple,s5l8940x-fmi.yaml           | 20 +++++++++++++++++++
 .../bindings/phy/apple,s5l8940x-otgphy.yaml        | 20 +++++++++++++++++++
 .../bindings/pinctrl/apple,s5l8940x-gpio.yaml      | 20 +++++++++++++++++++
 .../power/supply/apple,s5l8940x-hdq-battery.yaml   | 20 +++++++++++++++++++
 .../devicetree/bindings/serial/apple,s5l-uart.yaml | 21 ++++++++++++++++++++
 .../bindings/soc/apple/apple,s5l8940x-pmgr.yaml    | 20 +++++++++++++++++++
 .../bindings/spi/apple,s5l8940x-spi.yaml           | 20 +++++++++++++++++++
 .../bindings/timer/apple,s5l8940x-wdt-timer.yaml   | 20 +++++++++++++++++++
 .../bindings/usb/apple,s5l8940x-dwc2.yaml          | 20 +++++++++++++++++++
 .../bindings/usb/apple,s5l8940x-ehci.yaml          | 20 +++++++++++++++++++
 17 files changed, 346 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml b/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml
new file mode 100644
index 000000000..6ed26ef39
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml
@@ -0,0 +1,23 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/apple,s5l8940x.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X (A5) SoC and Boards
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,n94ap
+      - apple,s5l8940x
+      - apple,arm
+      - apple,pmgr-core
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gate.yaml b/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gate.yaml
new file mode 100644
index 000000000..fdec88ee8
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gate.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/apple,s5l8940x-pmgr-clk-gate.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X PMGR Clock Gate
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-pmgr-clk-gate
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/display/apple,s5l8940x-clcd.yaml b/Documentation/devicetree/bindings/display/apple,s5l8940x-clcd.yaml
new file mode 100644
index 000000000..3e3a801f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/apple,s5l8940x-clcd.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/apple,s5l8940x-clcd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X CLCD Display Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-clcd
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/gpu/apple,s5l8940x-sgx.yaml b/Documentation/devicetree/bindings/gpu/apple,s5l8940x-sgx.yaml
new file mode 100644
index 000000000..c7c51d54f
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpu/apple,s5l8940x-sgx.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpu/apple,s5l8940x-sgx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X PowerVR SGX543MP2 GPU
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-sgx
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/i2c/apple,s5l8940x-i2c.yaml b/Documentation/devicetree/bindings/i2c/apple,s5l8940x-i2c.yaml
new file mode 100644
index 000000000..bc7f6c10c
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/apple,s5l8940x-i2c.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/apple,s5l8940x-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X I2C Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-i2c
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml b/Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml
new file mode 100644
index 000000000..60c49abd2
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/apple,z2-multitouch.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Z2 Multitouch Digitizer
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,z2-multitouch
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml b/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml
new file mode 100644
index 000000000..1933a8a88
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/apple,pmu-d1881.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Dialog D1881 PMU
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,pmu-d1881
+      - apple,pmu-d1881-charger
+      - apple,pmu-pwrsw
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/mtd/apple,s5l8940x-fmi.yaml b/Documentation/devicetree/bindings/mtd/apple,s5l8940x-fmi.yaml
new file mode 100644
index 000000000..dc2493f16
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/apple,s5l8940x-fmi.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/apple,s5l8940x-fmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X H2FMI NAND Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-fmi
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/phy/apple,s5l8940x-otgphy.yaml b/Documentation/devicetree/bindings/phy/apple,s5l8940x-otgphy.yaml
new file mode 100644
index 000000000..887d27aed
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/apple,s5l8940x-otgphy.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/apple,s5l8940x-otgphy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X USB OTG PHY
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-otgphy
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml b/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
new file mode 100644
index 000000000..8a98c00cf
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/apple,s5l8940x-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X GPIO Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-gpio
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/power/supply/apple,s5l8940x-hdq-battery.yaml b/Documentation/devicetree/bindings/power/supply/apple,s5l8940x-hdq-battery.yaml
new file mode 100644
index 000000000..7bdca540e
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/apple,s5l8940x-hdq-battery.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/apple,s5l8940x-hdq-battery.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X HDQ Battery Gas Gauge
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-hdq-battery
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
new file mode 100644
index 000000000..12b8e9f46
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/apple,s5l-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L UART Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-uart
+      - apple,s5l-uart
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml b/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml
new file mode 100644
index 000000000..d6e021a7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/apple/apple,s5l8940x-pmgr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X Power Management Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-pmgr
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/spi/apple,s5l8940x-spi.yaml b/Documentation/devicetree/bindings/spi/apple,s5l8940x-spi.yaml
new file mode 100644
index 000000000..0691cd46a
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/apple,s5l8940x-spi.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/apple,s5l8940x-spi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X SPI Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-spi
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/timer/apple,s5l8940x-wdt-timer.yaml b/Documentation/devicetree/bindings/timer/apple,s5l8940x-wdt-timer.yaml
new file mode 100644
index 000000000..f6350f870
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/apple,s5l8940x-wdt-timer.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/apple,s5l8940x-wdt-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X Watchdog Timer
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-wdt-timer
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml b/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml
new file mode 100644
index 000000000..a1531975c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/apple,s5l8940x-dwc2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X DWC2 USB OTG Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-dwc2
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml b/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml
new file mode 100644
index 000000000..171c109e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/apple,s5l8940x-ehci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X EHCI/HSIC Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-ehci
+
+required:
+  - compatible
+
+additionalProperties: true

-- 
Git-157)


