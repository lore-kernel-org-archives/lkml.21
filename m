Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114397;
	b=OaIHg6ON8DDX3tiXLanu1YmLnvI6c5sn1LVLs/KpzDiajt20DhACbcK6dm1yilYheznu
	 R8AZK6zOazYW589Uid7uH+MYh10w7yMB2CFCkN38JaNXQkYKbydCjn+I7ZcnT7BIAByvP
	 93GihVOSU1HQSJNlHSfmDGL3DY1BVZD8QlxzWRjZ9cbjYMIzr340tWm/Nq+xqz1PdkoNh
	 kzt73NX97wacLzaRZuwcuPgP58BijNRGQGe0ml5V+aSe2B1aaIZHkfFlPA1Io5hFQJodh
	 VPAJ8AkUR1+kQiyIybnThfoGg/co1T0llgxRFcSLR5yLT02Lqi9HznOadS4wWTMRmWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
	b=KhcHF058LJbIlsl/ZEWcp2czVtedc/Z+KHz3kfwPdlDowUU/48+KArLFBet89/zdSXdZ
	 oVqyNDt7FQ0vW/kB4Mz2yd5PQJlY6TfPElRUnCp14lwn+bvSfo/t6QQOU85GM799zJPxs
	 hVjHxwoAeh9F+6Ht+Qi2eI7lX3Czo5tB2EIyWbFOC3CPq1YbBiUtim+XxN8Ob5ZSXym0s
	 siZghH+Az8honrE6GNliUgNn2WMF1xcZRkfwzNe6SjVjjOLtvCFLpwJm1wYWHnrgrAPvw
	 uC7BHhRAU0on7x28o1cu/Q3BqxqvKOpUYjULnER2AqguiWsDjl1tywyxPaCMVxj+BMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D7A606A337
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D7A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso114604695e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114395; x=1796719195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=jF2IGwJ7itJd96njNw1zcqkqjNYrp8gbNv3tWGnUJoEYmx2yfdNecURdOyHCIlmts4
         09x835KbycknGzBtXtU3IISXWZbdhVXe4Jq7bfnSKWBhQ7PWu72SC0T6SCTOJTzUG2jL
         45oDatFKQ5VWGckqbS6avLhbf4LQfgJR4J5fyy/HUy8f/qCuYX694qAKSMEHom2GZu9/
         /YvdqD3YHqM/Mrfkl754CZcPNnxG3OtOTX0dD2Hs+pecb5Nj3HC0sVzkKa/LdjGzUfoA
         9TkkJsZlvrEz/9Pm52X/xF+gswQPUEv5K20tuNJcEq9lCKa4vDNSLv3Z41ahD932CYVQ
         jwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114395; x=1796719195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=c2rSscmqkKwPtXgOt272yVkUHada5metqwnjObnCPk8f+YLHcjv1n5hZqHwVdAILY7
         hx6k74J/j41Hs5gjXxjYLuf6q7h2q1+Guw+XImcB1hxnMc+0FNHXidq95/I3fSBLMv/d
         +dNLYj4pvjqH5eE7VkXOSBE+1S5GKNkG2zXEihfqN3W3vytixmI0IJhG+3qjQZhi0/dB
         knZJ2cjOphUnQShc0wFpLI2W8bvZ6mv1nQ/ajDRpFPNefuwDvSWNiQZpZEZyvukIC1UM
         3+yvQ4cH52QETjxkAgpbcNhndjgvGnq+Vq7GxB9j6naq2tqsAfDW+X3uxtyXUxAZJFls
         tj3Q==
X-Forwarded-Encrypted: i=1; AL+hErGmtReLq7/iKnoL82ZPiGKVuykfKgbcU5U11kKmCT/V7RcD+MNkL2lDDtiB7Ov/rIXapkgplMAxKxEI834=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xeuyRbRy74ILAYelrV1ApE7G/hu+uPUZd/Zuh/W6/cW1uTWpL
	B8kQXjhNnwS/2vbVSUpqj7ngCO1SOGOkSq8d/OveH61QzSIb4jgHprTmKyXDCFiUW+eoSxwQFX8
	lfV4aq9w=
X-Gm-Gg: AZFdTZfjTOIFYEyOI31LON4uxeJs6kN09MHQExrkEraUuhSONdSCCLySgf8QP8CIrM9
	X2yW8WDXnHxs3w9N+phc6ODRUI7sey0rkBYXRZPI0YI/aTdkfMBHw6/NSDaQLUfifgMy/qhKOq2
	WA1G8LCQH48aqJusgkz/iCAKli3zonVC8jaijq5nDt6qbXo3AdIoceRn4vuAuJ7ymHBebKLGvur
	YOp0SLt363HwxT8dCHEuHgCbhhZVytGRuLbup5udK+ukW2NavIAWsAHAtNsm+RN+CgxvUJJGvxb
	JFfwazAKpL1FMWtPP1oiwPVdb2maXaxYRURyXxOZ+iE6PW8eU1tnkVJwQ1ETxsG6yLBD7M5cCWu
	DoxCSxpUYAoNTnwUZyRzauwZsNMgqa6IQ6jH0B8bvA/t6FofOUp0Awf0V16M4cQDRKuXZv0lnrz
	0E+Df1jRcbQULiSm+oBUJQ13iiPMGqdfhcE81SizfCIu+o5AmIZ8Gy6h+k4ZkRt1A8lmQA3HBsz
	ekpppMVcZ7C1YT3XKXTzImxnQSSoh/xUmMAat4hbUJke3LB01DxTmN6zbME+1a/AL1ymqOAQIaX
	ku4GO9ODd/1BKQDUDq9eeR3wQ/xm/j9Fld5Ynd4E3ncVo4XWeEAN8rWHvKhgBi7/YBVKgFxmcC7
	fmUFhl0w+9u2L72UMaFfg+Ku6NMmQsmpBdyvmSE7eITCIMuVvGKgUWqtzWMhb4BqSlRhvKRTq4p
	MMDDe43VtKUGWWkjlERt7G8yL0IEt6Ny0aK2FEJzHEfGgveO1fbTQimyFQSl9JSn2zCA==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr746605055e9.13.1796114395340;
        Tue, 01 Dec 2026 00:39:55 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960125085e9.1.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Tue,  1 Dec 2026 09:39:43 +0100
Message-ID: <20261201083948.2283803-8-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The XR819 exposes one SDIO function. Boards may provide a MAC address
and wire a GPIO interrupt instead of using the SDIO interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 55 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..64cd8d5ad0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/xradio,xr819.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: XRadio XR819 SDIO wireless controller
+
+maintainers:
+  - Arthur Heymans <arthur@aheymans.xyz>
+
+description: |
+  The XR819 is a 2.4 GHz IEEE 802.11b/g/n controller connected to the host
+  through SDIO. Its out-of-band interrupt may be connected to a host GPIO.
+
+  Power supplies, the active-low reset line, and any host-provided 32.768 kHz
+  low-power clock are required before SDIO enumeration and are therefore
+  described on the parent MMC controller using vmmc-supply/vqmmc-supply and
+  mmc-pwrseq-simple.
+
+allOf:
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: xradio,xr819
+
+  reg:
+    const: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "xradio,xr819";
+            reg = <1>;
+            interrupt-parent = <&pio>;
+            interrupts = <10 IRQ_TYPE_EDGE_RISING>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0cf311e6c4be..6e7b5f6beba4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7211,6 +7211,7 @@ F:	Documentation/process/cve.rst
 CW1200 WLAN driver
 S:	Orphan
 L:	linux-wireless@vger.kernel.org
+F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
 
-- 
2.56.0

