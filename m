Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798273488;
	b=0OVzCBa3ImNlt4UjOqWcC096qvJ6i0G1/HU+Vv578DMCiktX9r43tBgPWTYlTB0CVdIp
	 IWWD1PMR09jBIYmIXSV1n4FAVfUlIL0J83J0mytFGtYYdN8dNYVyL1+ZMTaxPAfn2VnoF
	 kjS68MtfNbsJNqTW+R4Js3NZE3J4ZOHampGFU8yZ1sKyAS6wKBx8uy9DC7ge0aBJ4soHj
	 WJe+uPpO/RiktL4jrveXH3TC/e8om07yKFAsGsCYIZgQjRSd1dHta15BTdd6qr/P/BClC
	 UdXY0GcCJoxBACZGgyOJsqDlxpSS7SN4iiwzyzMcY8CevCQ+ng0Sv2+nOC/V2yjPiiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0CbNxh0lsZSoUKJGSpxsVArFqiIlzsFh4eVUfiprkFE=;
	b=MNu59q6E83786m+sBPhEXC4b2NbKqCSOSD9Davmv2F9HWHIB3xHi6N9WEezurPOpRnSl
	 bi2VVSlEV1BaWzYVeuGKseTqveckVC69O/uzlgxGHdnmSZQQf8tDm/l8QrzfNq/FtUpdy
	 7lk5yx1AZI/uMPlWArROn24+M7rgRF8ZSHKXVbsWajOREGfrgj8Q09EYQRa2K+uTUoFb1
	 DLmnDquYEALrw4h6e8IdPrx4WZED4KXlVEWTzk0PZdLGOYSQ4FXyHqibELmu8D4K4frDU
	 IQEnfiA95rDDBSH2s6DPbxi3/enPyAzjIzBJmMBqHDrX9pAQyIh6Ckpfiwzefr+UceQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmUXhBf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226C2606A323;
	Sat, 26 Dec 2026 08:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmUXhBf+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798273487;
	b=JczAQjujVgykftfuRixzpL8cKEOHSLZX2oJ4GJye20Cf8o0UhMcfEog/B06/dHzWR1iB
	 DPIeC7JmZ+rpaf80l4FBFXphErJvjdew7MzDEuFEuyJpsBahK2B2ewa80lGDjXiwYvOZ+
	 WbAsHPuG5PhvcfkcAOgQIqmVzeE6s1Ryxw/6GRCi8Vmz5fS1/4tU5jSHbrnmniF4VwAeo
	 wU11V55HP7gFDSuFGxInfooG7uFBulJVdKtHN3vx7q7SJ1cK7vorYGT/xn0T9j95/sw7E
	 lQjPvT4/nnP9tozbi7ih6RYhOib6D5bLfrT5YyBnKvUIXcaGK1+XB8M4hmGsA4MfnIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798273487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0CbNxh0lsZSoUKJGSpxsVArFqiIlzsFh4eVUfiprkFE=;
	b=AcH+NGniz+uaGKIVr572J7LxBjisYmHm/eiVKb8mVVQ9gUyofVuOCPTHVdMfjhVfe0rC
	 6g2PQDfyGjhVSj1EIVtmRYpxp5btnmwk5x1V605r5/QTp3mAZ/Ja6NMc0t9HJ9HCfUm9u
	 7bZeGaPEt74M6IAHZmdwiRAVGowUurucW70FCVmjYJacjtdRTM2B7jTqiA+WtId9/mt4p
	 Lu7tfxQ6OeTuzbhd/iVQZvQ11H450EPWTaZxDHqF2gDEKUgEgUh0DmaKewu2EviDAj1y8
	 4O59m3FaYLzqRkdXxM9OsO7gAuisjqiJwIVhDPldRbbKwZ8MrFGnqZ2l9JRqFJgATRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B62BA1F000DB;
	Sat, 26 Dec 2026 08:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273487;
	bh=0CbNxh0lsZSoUKJGSpxsVArFqiIlzsFh4eVUfiprkFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CmUXhBf+axg8lDbgYQqq2kFN9ugydsf2ZePl1wsDlR9lcIS3KCL/pj3sTB2xJB+C0
	 b8xnHsYNsbqzZTOQQgrRpq32TOwsjPjAZjgCKfZb9AH26iNNLg2+2/r6TlZYbuBtfD
	 ynh+2KzpqsoIEDW0q4VfozKQywzBteFZmhlkpeQv7vG5ms6YmP0qtdfFdukwfoSPHY
	 y89MDyjosRtcbaJO+2TmUShd3LzilpmeRh8PT0RWuZYUyGt8pg5b3y9OLZvMbXRZqq
	 6ht9raPJr2du5KHyCFuDmbgxacqgm1IZVkWMPi41vPmdjtAq1SUCYKB7JDi1QHjJQ8
	 HWvEYpMmKKKlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4281B57B86;
	Sat, 26 Dec 2026 08:24:46 +0000 (UTC)
From: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>
Date: Sat, 26 Dec 2026 08:24:36 +0000
Subject: [PATCH v5 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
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
Message-Id: <20261226-feature-timeout-ip-v5-1-8bdfccb30891@bruker.com>
References: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
In-Reply-To: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798273485; l=3192;
 i=V.Yurkov.EXT@bruker.com; s=20260318; h=from:subject:message-id;
 bh=UaIx1d4/stKTengCCtwm1rLn7uKbEsyuTK9G5y1tM2s=;
 b=jxtYTGOs0mbGi1NhJAoSnWCGGh4eW6RD60amxTMbYDl4/xHvLAfd/cYYlqNcNjsQZ+2ySPRwR
 2Nw7Svj4AJOBRTssWMCuuaHJsl9G2KOZlrZNFvJFTFukuKpZY9CYv7p
X-Developer-Key: i=V.Yurkov.EXT@bruker.com; a=ed25519;
 pk=snJmgYVOKlp7aQtK9tWnEI7QTYxpPpJJvxdVsnxA7Fk=
X-Endpoint-Received: by B4 Relay for V.Yurkov.EXT@bruker.com/20260318 with
 auth_id=686
X-Original-From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Reply-To: V.Yurkov.EXT@bruker.com
Content-Transfer-Encoding: 7bit

From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

Add Devicetree bindings for the Altera AXI Timeout Bridge IP core,
which monitors AXI transactions between a host and FPGA fabric
peripherals, terminating timed-out requests and reporting the faulting
address via interrupt and status registers.

While the IP was originally introduced in Quartus 14.1, its behavior
changed in version 22.2. Because the hardware registers do not expose
an IP version or revision ID, the compatible string is explicitly
versioned for the 22.2 IP.

Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
---
 .../bindings/bus/altr,axi-timeout-bridge-22.2.yaml | 86 ++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.yaml b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.yaml
new file mode 100644
index 000000000000..b9dccaf28bac
--- /dev/null
+++ b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/bus/altr,axi-timeout-bridge-22.2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Altera AXI Timeout Bridge
+
+maintainers:
+  - Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
+
+description: |
+  The Altera AXI Timeout Bridge is an FPGA soft IP placed between an AXI
+  host, such as the HPS-to-FPGA bridge, and the downstream peripherals
+  implemented in the FPGA fabric. It forwards transactions unchanged and
+  monitors each one for completion.
+
+  If a downstream peripheral does not respond within a configured number
+  of clock cycles, the bridge terminates the outstanding transaction with
+  an error response so that the host does not hang,
+  and raises an interrupt.
+
+properties:
+  compatible:
+    const: altr,axi-timeout-bridge-22.2
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  ranges:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "@[0-9a-f]+$":
+    type: object
+    description: |
+      Device connected to the timeout bridge.
+
+    required:
+      - compatible
+      - reg
+
+    additionalProperties: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    bus@10000 {
+        compatible = "altr,axi-timeout-bridge-22.2";
+        #address-cells = <1>;
+        #size-cells = <1>;
+        reg = <0x10000 0x10>;
+        interrupts = <0 12 IRQ_TYPE_LEVEL_HIGH>;
+        ranges = <0x0 0x10010 0x1000>;
+
+        gpio@100 {
+            compatible = "altr,pio-1.0";
+            reg = <0x100 0x10>;
+            interrupts = <GIC_SPI 13 IRQ_TYPE_EDGE_RISING>;
+            interrupt-controller;
+            #interrupt-cells = <2>;
+            gpio-controller;
+            #gpio-cells = <2>;
+        };
+    };

-- 
2.34.1


