Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797096066;
	b=RGqucFWAsaH6KIAvAtdfus/6LPHVyWU8rUtVxieJOu+drbKNIlSMqWd0ZoWKrQURC5jB
	 WJB4MB7BGBUkzNiBNw0WH+P6AWWrKo8kX8csSvhgmMe0ZalpTRCz8Nz3GUXckcA5XxYNd
	 yXqxbOModSCiqZBceB6frgJPrWD6e69GqHk1DVMZYwSiwRdPl6gl5zWc5RMYrbbtqayQw
	 Ls5PcV0lgFKJX3w8ltkzSEAPP3Y1eQz3mjsDv5mId5laOg5M0TDOOGfnj8lyNQTNx8Yep
	 g1pQLiqUulg+05En7JBGY3KLhljcldMu4zcybxrgwTI1ZaHVU2KfT8YR7uXd/+gOXOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096066;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ltUMO20sGOLGFoQegHROb+wEZFlRnXVxHEq3Bz202TE=;
	b=08kycYlhAhbEqXr6pBMo4x/wT1b0bKptxmRitTT0grAmuJWu3W/z05cEEpjIBUFE+dXN
	 yGBnBas5RdmA7GG2/2ZXg0Vab8Kzpwd2D6lp0Qf+ZSO5wFuSWMJXsCLLi6MbGA+cNCpzb
	 G1BVmg6DUvOm+I5SZMDg6ZJbGmfTkAulYBjRSE7gQDbaN8vgyWHVX0N2GH9aM+6sHBcS/
	 1jd1g7XlRxnzvLYeQALCR8gehF/XYrOpSbjpZeUhmipDWEHUrpaVrgQmNHrk/ynsqNuLU
	 J0tLwNcXyJka2yJ6Be+92MYvNPNJtXKvI7qM2oKuGlhLz4d870yJYEgcsnrIiAPYtRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipNActyA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CF0606A682;
	Sat, 12 Dec 2026 17:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipNActyA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797096065;
	b=xPQ4byd4UbEiGlKHzx01ImplGxgw/e/2c2cSLDtDcZVVJnVE14pCbCF9gIT18D0S3ITa
	 933oKqdxrDnuhht23UP8/0XAkas3lXjZcnlRzxuuJHZ6dr1v1Xb7GtOkjihUx8oFCf+pE
	 7VeCEE962oor+oaeP3DY4Fq3z+gr7Qj0AHVklLc2USqfDBJ8+jVmEwTe295ZkMu1/ztti
	 /nPWxsU4Lb9A56+nTmbnDhFLdLRyHDDUKouBqwk90tUM70MgbzcFfHM+We/3xclU7y1cZ
	 poS3H3qf4YjbYhc9K2WxoJXnCtjDBKSippunvBlgTat2QxvHyWEiV6eGWv3yC2CQpVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797096065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ltUMO20sGOLGFoQegHROb+wEZFlRnXVxHEq3Bz202TE=;
	b=KuybhiDsT4FTwl/wV9+NmWITLBFScTeR+j8scv2Vo3bx2+1BzQBcfx8/R7Ao+wzjXTtX
	 UL01FYujqGJtz6HiBnA/vptFTYxkv7/dzJ/T/grdn51GheUGV/o3lDHc98DIJjRXyBNYH
	 S9BLmSxowrfPU5LUtQB23bPdP0I1R0tlw4edaJoLxetjabozeDHhmMSDli4/Dmne6viVo
	 mgOKH5BxhIJeWlzRL+eqOInres3NRCLJCoPGyOoSfgQY3GcTWT6JayWSG1xXlAmjsSgEJ
	 WmHNypxsVfqEG82B0q4FGp7jm6gfR1gldJ230hDoLM4F8gD8Gayz8bwzbRjgPyDulXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2AF51F01565;
	Sat, 12 Dec 2026 17:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096065;
	bh=ltUMO20sGOLGFoQegHROb+wEZFlRnXVxHEq3Bz202TE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ipNActyAVcuBoL+P+WJeEzQ7Ypg2hcjWaysYS14hjdNoJd2zhHLf7oBZKkqW+qOMN
	 gaBsUMFJExMu5lZKJsnjmS10YOnhoXsAXuP+u7484O7HQLt4I7MrRSW8lDsYEYGNqP
	 Umiku7nzSVm6oJTakprgf4NseBD62MKfQwwMWF7jDNtWOWFBPEZINvp0NoiK0MWsT+
	 dKzBXfGTovbfUJCj1W+U3KIPa9PAupV3lZpnZbSUpdcRJKqtt3/InXqbjHA64365hq
	 0IiK/ks8+UVR/NIhj0L3DiZCmqlmKxnpmftQa8J/lA0myYxpmUyWX5dhaUpw5pAWO2
	 iL9ad1l2BJMQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D2F352FC3;
	Sat, 12 Dec 2026 17:21:03 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:20:30 -0800
Subject: [PATCH 3/6] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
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
Message-Id: <20261212-b4-n94ap-dts-v1-3-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
To: robh@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797096036; l=14510;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=dEy/3ljspVJJmTTRTgWskIlxj495VfsHp69eBZhWQcQ=;
 b=dP3goaHWJVsFYciqd7tU6lTcy30uERQld5k/MKldOR0UgvrFWeRN09CFrZOeuArB1gJKehhth
 uZZH2W4szCCCleYqLFHIhIn5KtlnbhEH1tjP3yAHfVdZhaWF5h17a3O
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


