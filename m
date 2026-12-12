Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036401;
	b=cZJaxDZn1oXqGOD26xNGeRESR7RLROzyb5lsxyD6zADri9LR6KLj6bqpxCOWAl+1ROWd
	 UD0fmSBfGkMcBsL3LCgNTsMDDgRx8xzG+re1oSaLgpw0l8zalRuyei675Hhj301uSOfB1
	 MFXmN6SAkMkVtHmNT360BmLtZFtv1FPWuBtF03beSCRiCz3ehL74VyJ1cd0yfx0kODWrQ
	 Zds81bBeSvwo7WBZbCd1V4XyVwNHyXZZjmWFT+z23VEJMfQmlAgSOkpThXGIsn3nJmlna
	 CitQyg59gpiqdFyZVQNIKlYqX031b/yKkLWNZEjCWC0DpOt+z+E4oabpOcQNsZ0ZpTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036401;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jOD0GxyUqrVLsBleoV6Mf0KIJkFbrjPm5vIQZpuq7jM=;
	b=X6BBGb5fq7UxVhLhlZl4VYCl/lim63qhJL2xJ9QOtQBnixiKsBVihgagkBw+D9ME7n88
	 y+I804Kr4uOb8qF2OInn7LcX84pTfVqWPYV57FSFBsiiM8OctYSdgdDPhJUsTOuaHIwpK
	 4IfTIMhv3pvJRKJR+63DEymzRSGVPb9ZyOvABfoHXZjAaAc+1qquz7x6GyS7zlQOFh2Cx
	 z7lg5w8Ot2uVfvTklR97+DNKEQCwnvMkGs00zIvb1MlCWj8BWN+fEGNBvqtrGi6ohyOUg
	 cDxxr4E/I6U2TgKPxxcedghVEsrwpCIgy00K29XmqcMrWURDBfI1KgzxfDyB2LVpgmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gDEiR6SQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jqutRssw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14662606A325;
	Sat, 12 Dec 2026 00:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14662606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gDEiR6SQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jqutRssw
Date: Sat, 12 Dec 2026 00:46:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797036397;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jOD0GxyUqrVLsBleoV6Mf0KIJkFbrjPm5vIQZpuq7jM=;
	b=gDEiR6SQZfGaZ0JYtg97sTNvMY2WA1LO2apRiB1DC7UDvl/LFVgm69vXWs3hLhmGPKTAQL
	i0wFaTLRHXxiSPnmayNVReYZNoFD0hH0vUoxGLwkj0H3k7Xym5wfhqYpJgKlPKIxGzmn6i
	Knr9MDMNYCuyVoSm5lMCtXMxeBuCr3eSo6AyO+acJiYk6VCuYuYGrZN/32ldpeblFxPcY7
	2At+rE2B9ChHy+X/uaHKfxLRWlC1Qbu++TYqODTdyQwA+CcwWOBcFy+D/tFqLv+wvfEcHa
	OOhZGvWz1F1OqZQ6bykMGrAoQnOdfyBvbHRFaEOLx+qk0/fjA8YljNlbMDsxzQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797036397;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jOD0GxyUqrVLsBleoV6Mf0KIJkFbrjPm5vIQZpuq7jM=;
	b=jqutRssw4HFPRFdE32VMsw0phWGJs2Q5CR0aV0mb5CZw8d+IqXLuO/We6WXRxs17tcUuCD
	qICsiAWuasB8SPAQ==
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
Message-ID: <179703639749.3159326.9390024928645504530.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     367184b5b0e4809c8dbee31ad601c47d1c7df5f3
Gitweb:        https://git.kernel.org/tip/367184b5b0e4809c8dbee31ad601c47d1c7=
df5f3
Author:        Alex Elder <elder@riscstar.com>
AuthorDate:    Fri, 11 Dec 2026 10:52:54 -06:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sat, 12 Dec 2026 01:41:53 +01:00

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
