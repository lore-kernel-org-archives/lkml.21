Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021523;
	b=M01uIsAA+zGQ5LseNC2JswUsbke1PKtbTXVkGKVAtWcR+Y5SMVlvmE/9Lk8/sXWQLr0m
	 yqw8JtStq0eS0f58KIJIwSiXkXLU2LqagldNa+15DfdFfeZH8jx9v8n1qsHt2n0IagjtB
	 Y1jdw6Ncui/aeYo0zORRE7Gm+38undEBvFPyNgCemOD+kwOG+L8iXheTRlI3FsV5iPSq9
	 xCBCL0PkpvfClISNzRCE5Ytj6a9IPU74c0Mvph3+HD0Vf0DUL9T6qxf47Ld2YZj9DK1Ox
	 DxeppNQvH1mNDmQIrGjRlSc9jnfYel56j8jMqdwPdN43u818bReoIqPC5tLEMJ3cjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021523;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Lf3wNffsA4xT1WSbZIWH0S8gwob5Hndhjt/kOlocyAU=;
	b=V4kJSSvYZ393Aea+Ze13z4DFeO4D17c/+ExpnV8oHSBooSYNPgv6W2FMvqnXg9SV8mJG
	 1Z/vDJGRrhvu70ygmjpKP+zUhKym7LixeKlKSOo+H0CW4mun2gVBJ6FndHQuExyKuGmLx
	 /MGgxoBIWWoTQxeq77f/U9gXsvE4FCReYMTPfl1gjIz1HbZrQvD3Hgi/5WARG/27Qki+x
	 ncKQjnsMiDt00Y+O9+zIW35Gn+Zmx9QsAPJft+RUaIqN8vUdNo0vJUdToiT8YCJIWxu5L
	 snCXc3QN/H65LXApegbAhOVhBs4CTlFa0LBOgBcJ8twqyxjCrTdbYeXsDWKTOxSqvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iQYSqXcD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="F/bURwAD";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B49606A325;
	Fri, 11 Dec 2026 20:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B49606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iQYSqXcD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=F/bURwAD
Date: Fri, 11 Dec 2026 20:38:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797021521;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lf3wNffsA4xT1WSbZIWH0S8gwob5Hndhjt/kOlocyAU=;
	b=iQYSqXcDJuWucRPoyuJnZx8vnOPNEbtqIphwddUt8Ij2wmFxSVpRcBQ/jCZi9np/8xa0oI
	a8pL4LdEn0xqD1LsYxmmYi4Q06CWIR59rCrFSBVR4ZJBs5+x4MPaU0Qwls9Rvie7b0RIB/
	ARrZSD90hRMHMScswr0Avd20s1GpzWLRkomoraM/TpifniAXXwBPVzLCLdh0f7UmvfelCF
	6Ve7srpoHTX0vBg2oYfMg4uvM2wafb2MoH48C++Dj8Wjn5sufEL9dG83yiq96qswwbH9L4
	nRqlG5EpcwOlTuSrT4C4CfVdx9fCmP7BelmldrXzIx4xYGQ2cQHwLR2+5XaUcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797021521;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lf3wNffsA4xT1WSbZIWH0S8gwob5Hndhjt/kOlocyAU=;
	b=F/bURwADEuoCuM7bE+W4k6YXVtgZfR1gev+IT9IWh6IjtDUYZ3Jt2Ju7/uL2XuS39ckXHA
	qUJ8WsjFIDefzOCg==
From: "tip-bot2 for Alex Elder" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] dt-bindings: interrupt-controller: Introduce
 toshiba,tc9564-msigen.yaml
Cc: Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@riscstar.com>,
 Thomas Gleixner <tglx@kernel.org>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Conor Dooley <conor.dooley@microchip.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211165256.3050979-2-elder@riscstar.com>
References: <20261211165256.3050979-2-elder@riscstar.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179702152056.3159326.17735216858257194427.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     e10196d313c672648d217f13186ceb74d8277a94
Gitweb:        https://git.kernel.org/tip/e10196d313c672648d217f13186ceb74d82=
77a94
Author:        Alex Elder <elder@riscstar.com>
AuthorDate:    Fri, 11 Dec 2026 10:52:54 -06:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 11 Dec 2026 21:34:33 +01:00

dt-bindings: interrupt-controller: Introduce toshiba,tc9564-msigen.yaml

Define the binding for the MSIGEN interrupt controller present in the
Toshiba TC9564 SoC.

Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Link: https://patch.msgid.link/20261211165256.3050979-2-elder@riscstar.com
---
 Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen=
.yaml | 71 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++=
++++-
 MAINTAINERS                                                                 =
      |  7 +++++++-
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/to=
shiba,tc9564-msigen.yaml

diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshiba,t=
c9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-controller/to=
shiba,tc9564-msigen.yaml
new file mode 100644
index 0000000..fa427a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-m=
sigen.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-msige=
n.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 MSIGEN Interrupt Controller
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Daniel Thompson < <danielt@kernel.org>
+  - Alex Elder <elder@kernel.org>
+
+description: >
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint with two PCI functions that provide access
+  to various peripherals within the SoC via their BARs.  The peripherals
+  include an interrupt controller associated with each PCI function.
+
+  The TC9564 MSIGEN (MSI Generator) implements an interrupt controller
+  with 23 hardware interrupt lines.  It aggregates these internal
+  interrupt signals and delivers them as PCIe MSIs to the host.  Each
+  PCIe function has an MSIGEN instance.
+
+  Each MSIGEN uses a gated clock and reset line.  These are provided
+  by the clock and reset controllers internal to the TC9564.
+
+allOf:
+  - $ref: /schemas/interrupt-controller.yaml#
+
+properties:
+  compatible:
+    const: toshiba,tc9564-msigen
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+
+  clocks:
+    maxItems: 1
+    description: Gated clock from the TC9564 clock controller
+
+  resets:
+    maxItems: 1
+    description: Reset signal from the TC9564 reset controller
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+  - clocks
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@f000 {
+        compatible =3D "toshiba,tc9564-msigen";
+        reg =3D <0xf000 0x100>;
+        interrupt-controller;
+        #interrupt-cells =3D <1>;
+        clocks =3D <&tc9564_clock0 2>;
+        resets =3D <&tc9564_clock0 0>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb3..4682047 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28332,6 +28332,13 @@ F:	Documentation/devicetree/bindings/media/i2c/toshi=
ba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
=20
+TOSHIBA TC9564 MSIGEN DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Daniel Thompson <danielt@kernel.org>
+M:	Alex Elder <elder@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msi=
gen.yaml
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
