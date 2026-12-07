Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665905;
	b=rIr310cXP8SpFL752dITfEOeSeJf3d+e6RCdZfnqQ3k5aNULdRFmjpxiKVicUgP60reM
	 JtcD0wsIQo7T6UmSXi6tVBcQGUIRlIvWmsPin6fz60s5EXTGApRm8vh5QNx2RGFOCvK8p
	 7TTUC6OsPqRevPBxhVpfQ4IUdV8wMjN2yi8Ra5NVPIvmeOIe3MWM5dBgW/WE7UQzqUvBq
	 AGiNrP6Kw9dy7BJtRDGthr8Z983qT8KenqOO7me+mq2YKyF3eDt42OsZDXT71nCzOMHtp
	 vW47aeagfx6OBJK9px/APe+bXz8yekJtqC+oIAbVLc4b68ZcdHWG6fWn+rhY8rPxXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665905;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=GsYx6se7lQNAjWUEqq0sYdkpG5ufIHbdO1zofVMuM9o=;
	b=zzRCct8sCFMkzaKy7I6wUQh2aszXAkGwHV09RAGiNCflwaJquuGlCwVb6OQ1IDZBzKxw
	 OTQTGwZlDfYOytRO+eX4FMSU0YX486PK6ByDlm49rWEXAx9XJkHPklVVvt9JYZQ34+fWA
	 jU9dqQs6AYOe+PxyGlgbYXz2WFDzhnfXQpTvt8cMRGpoWKYXeGtFVl0ZpTqrPknur8WAr
	 2wEDkSqM9Mlhyx6qe7MNbh932gv5hUe1NqJWNLt/Bkd+jXvFGWN97jffRQCxPU5YJ4kr2
	 hZI1QpEKzug/alyTgHqbUNLMsGyWNTeVtbDNGzG0RSHozL0dCNjiOjo8a9QncrzR3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=t36088Sp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JjwOrc3G;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB282606A333;
	Mon,  7 Dec 2026 17:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB282606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=t36088Sp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JjwOrc3G
Date: Mon, 07 Dec 2026 17:51:42 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796665903;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GsYx6se7lQNAjWUEqq0sYdkpG5ufIHbdO1zofVMuM9o=;
	b=t36088SpTuaQ/sLYkfIM1sJTWFa9FNBdfN1hjiERCERK5uqABjz9t8ArAJs59oHnAvlrh+
	blgD9zG3rHVCQag4jFYQLTRjcJU6nK/NigOXJw/uuWneKXcLhdDh4+REZbTk7D5N5eeuWz
	XgEpOM6+e1y9ex+ybvH0ZeMw/5G3lkSy5A/c5hneR3vNW9YQ/+6jRbEc4Tlexo6KzRyhbn
	aMPQrhrfK4yvXLaH/otNs8dZc31Oo5SnKWiSi6oGil8+CGXFeF3QtVtLJaV6LED2w34K1T
	253PrUuTSLrmR59XLYBeUBSG8iqW4Qg92LdRGpY8/FysNMHmI3jIDpqEoYBrpQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796665903;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GsYx6se7lQNAjWUEqq0sYdkpG5ufIHbdO1zofVMuM9o=;
	b=JjwOrc3GWooSMPTh8/avaCIYSYapeLNEdNmd9hOi7lM9N5anj3pJ0pbDRZk0S3EVceVZ9Y
	6IsyrKxkV52o/RCw==
From: "tip-bot2 for Fil Dunsky" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] dt-bindings: interrupt-controller: Add Cortina
 Systems CS7542 peripheral interrupt controller
Cc: Fil Dunsky <filipp.dunsky@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 "Rob Herring (Arm)" <robh@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261205-cs75xx-intc-v8-2-a8159d212d38@gmail.com>
References: <20261205-cs75xx-intc-v8-2-a8159d212d38@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666590205.2286038.16875237796066894718.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     c31fe68730e7e017f492dd2fc3fec5c8798be20c
Gitweb:        https://git.kernel.org/tip/c31fe68730e7e017f492dd2fc3fec5c8798=
be20c
Author:        Fil Dunsky <filipp.dunsky@gmail.com>
AuthorDate:    Sat, 05 Dec 2026 22:59:41 +03:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 18:47:43 +01:00

dt-bindings: interrupt-controller: Add Cortina Systems CS7542 peripheral inte=
rrupt controller

The low speed peripherals of the Cortina Systems CS75xx SoCs share one
GIC interrupt. A small controller in the peripheral register block
reports which of its 15 sources are asserted and allows masking them.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Link: https://patch.msgid.link/20261205-cs75xx-intc-v8-2-a8159d212d38@gmail.c=
om
---
 Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.y=
aml | 57 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/co=
rtina,cs7542-intc.yaml

diff --git a/Documentation/devicetree/bindings/interrupt-controller/cortina,c=
s7542-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/cort=
ina,cs7542-intc.yaml
new file mode 100644
index 0000000..2963aca
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-i=
ntc.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/cortina,cs7542-intc.=
yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 peripheral interrupt controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The low speed peripherals of the Cortina Systems CS75xx (Goldengate G2)
+  SoCs (two software interrupts, two timers, the AXI bridge, SPI, the five
+  GPIO banks, I2C, MDIO, SSP and the random number generator) share one GIC
+  interrupt. This controller has a status register showing the level of the
+  15 sources and an enable register to mask them. The sources are cleared in
+  the peripherals themselves.
+
+properties:
+  compatible:
+    const: cortina,cs7542-intc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+    description:
+      The number of the source, 0 to 14. All sources are active high level
+      interrupts.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    interrupt-controller@f0070004 {
+        compatible =3D "cortina,cs7542-intc";
+        reg =3D <0xf0070004 0x8>;
+        interrupts =3D <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells =3D <1>;
+    };
