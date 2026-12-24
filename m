Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104910;
	b=dcZnqfK8a7zYBLzpcgvw0PFlrO6PtBjbILX9jK2ef7tzY2Qh+Z+LSTzFb8GqwZp9hyY7
	 vIr7oWMO9Aqr6Yv/643m6fo27HOMeGq2dhGLSewq6DHJVdx9i271YxUsfi3dv6LgLCL0k
	 DmCPZZaAPoJ4AaJnbIi4ObacWWUo2jua8ehC3P0jDFyBVpZrN11u5Wn1w8kcndTI+BqdK
	 e31UVexgLWcTuYSqL/vd/vmuODwlJxmWFhcJJoCm98szMqU7gofN+80zK3c2FyAlGq66D
	 5ds9pwDyqpBNaMX0oXP4izYCSVwOakh8k6Erxv8l9OuL6NJ37fhAKDayhSxIbzqB8hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104910;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0CbNxh0lsZSoUKJGSpxsVArFqiIlzsFh4eVUfiprkFE=;
	b=21uj9HPR0qZzw3SPHT+qftYD22n/+LFxvtyx+LNxmqbkbCWkcootZNrelUS0A4EftuWE
	 QoNzcuJX7VurjKCieaztlHmf8FJnYNRp8Ihmsh5YUh4MwgIrAxKuq3WBC8waDeoNJ8pKo
	 QyAihs+Zi23LAUoyxCbVPuztc/jmJzXq3cnM+K/ar9Fp0MbxpYZUi0pA37mCkDiztuhBQ
	 wWEoYsayFg0hgTU+V3g6BD6FILN0DhbWFa9jK3eRCfdvKR0cS+WGLpYyzo1TxIRfEJoLD
	 0JWkwejZ+yIlpquE5MyFc3zP44Jkb3SEnnXwL885LmxaODZ7SEnlaXQQTUmNDSEoViQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUX7ro52;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27A606A31F;
	Thu, 24 Dec 2026 09:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUX7ro52
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798104910;
	b=zd0uCFR37YyvfNZsrUQh5aelWk1eFYB17Sv6EPhtI/YrPZE6vwTzp8egidRG0IMcWggR
	 E+68gPA+Zpi9BEGvwS3ol/IFZtBZHr9V+dtoT+O5AfoGCkb3bZO1yzyfs2MmqAeutriTJ
	 w/abAeCLYpg1GGhWTFgVMSliIMeY1baGTmcMnlupe+mDQMZ9foMkuxbbD5oFn+82ne1jw
	 R6z+xH6WiNmvmV02YUO8C2XZ1EmfEus6faZM8vlaGHL/8bu1SKYHioV01AtVB8NqfoFZi
	 UwdVkczhLz/YrAP6M0oJROCGR5BRRp+wjJMHYYeHxVgzMzteYfU/JJZtRqlS+48lUaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0CbNxh0lsZSoUKJGSpxsVArFqiIlzsFh4eVUfiprkFE=;
	b=M/T9WVhVUhiLtMKRkoX4WtyYKY0YJEFQCA49/RQSRS5CdWH87bcMRY6KFfmaPKvSO3fJ
	 vwq+6tO9SQFlBExnVJkgu2d8ljMHw0iu18DWGJlj/zdXMf7X9eYSGLPM9U2MHuJjx8xah
	 FGV4S5tE0OhZPU9tPgaR/vp7qSea4w10eqY8cfrKebg/AVnt5+BnM5z0eSo5qmp39OSnJ
	 LndjmHdLCwP2HqjJ5xLPXLeUDG+jeXSBIhBejueFOGSIjevVs2n1XnNmyr3NVFBVaiQ3J
	 Gb44g0oQHmHqvAYu7lzqgB44tebDDe/v8CLphziBBHJtUqDzGkSpBBK+q8vUrykC2tQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 859BE1F000DA;
	Thu, 24 Dec 2026 09:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104910;
	bh=0CbNxh0lsZSoUKJGSpxsVArFqiIlzsFh4eVUfiprkFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IUX7ro52BMz3IimGFzV7bI+7Iob+BZwYefn+Id2WVJ0Lg4Z7Sgz4oWJZnD4gbCkRr
	 PG8qI+QDu6oauBqVQZ+P6jRfs6VGCA/zYfoxNrh6WcH8jOvDqNrGPVBVE4RXVuiU9X
	 RvlMKAwk4o/5HvRWhmqO8QOYPklkIDzsn/jT1RYXH+Te2tc5k7r8ya6tAX669DgmzF
	 J0a9Ar/GTkYPMBGUpy9GDM2LNtMCoJ29Y8RDogjgw1aOvSRfC42G7rZ99JP7GoM+q2
	 i6EKxazl+3Ruw9rCSEZAyTZ+/Np8mTdKb4TYaENbbB8/yTMi3cmk6c73CY/7gpsbNw
	 HJ4orqiHDAT/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D89D5746B;
	Thu, 24 Dec 2026 09:35:09 +0000 (UTC)
From: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>
Date: Thu, 24 Dec 2026 09:35:01 +0000
Subject: [PATCH v4 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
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
Message-Id: <20261224-feature-timeout-ip-v4-1-aa195b1a6542@bruker.com>
References: <20261224-feature-timeout-ip-v4-0-aa195b1a6542@bruker.com>
In-Reply-To: <20261224-feature-timeout-ip-v4-0-aa195b1a6542@bruker.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104908; l=3192;
 i=V.Yurkov.EXT@bruker.com; s=20260318; h=from:subject:message-id;
 bh=UaIx1d4/stKTengCCtwm1rLn7uKbEsyuTK9G5y1tM2s=;
 b=iVy5N5Ad3x6YBKjwx62y0LATi76MZo5pMMOsufRvspIC8oDsL4Zxz5CADWg3TjQZ3HIf6PNVd
 +6FLQqLHEkIADHDR/fLqNHEgrSmleIC2fxMv/ZDAOrbiKVLeMqyFQoN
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


