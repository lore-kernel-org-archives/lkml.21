Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142749;
	b=FCYyJtg2hKPW87gTfKGONJf68nRABTXrUUKOHCy26yoBYo46F7LoZQmOHBOSVyEvfJkL
	 eLUnNHH42Hza7osS3pukopoh0X5FRYcP5bH5hdXeQrRkAXSJ5WBqwFkv7Ec37nPfzFUwc
	 PF23YhQcKTyMcFm7Kix2y5XFdpWR3pjMYKmNO0Q3wz49bbMVW6R8KbeJ8D1krIFyGSno6
	 8OLoHs7R2RwBC5SRmfiqX9bU301JKOrk9jUu9mhkX+OdY9eG7ANa1nx7ZfIRBokOD1wB5
	 dLJqMwUqDTo3wx6g4CbHrk6A7Y1YnnGLqX7klLfUyFsTrkcWF/TzUwNsMZvLDzXMwZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142749;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	b=DVPCFlyRBKEl2Sfl4sFeeOJC/XNnuWCEyfrRnIGb/tzC6PHJlvsDmWMLYZocgYuGvgHx
	 SXTp4fFjnI/cHZPsopubyf405DOLh9a0AhCA2xJchUUJvZemIUJvwZgBx9PZaST8sSoK+
	 5XEeIgb2Pg0WLHOoxiUdAWhEScpbrFyR9LkZMCJC/RaBVFkOR3c4hcnPEL/hDA3T9ko1F
	 kBufpYDDdGPG6A70s94xS3CgIjD0RJ9wbTGfUyoeeN1XRnmmM9vem2i123Rtdbhv5U5ux
	 0YUYBTZnD+57mg2zcwHqi7jhopdoeEt/W6tJ52YJBbeg7rqseFjNc1wB0TiUOXz5fpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HpTED/02";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C12606A327;
	Tue,  1 Dec 2026 16:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpTED/02
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142748;
	b=V0eNzeYP0l0iUckene36ZO4mijz+Uldxou/nZoPfEFfX2057qZVL4ZMt2BAHMixuB1rU
	 HbKexArMbccIMOn40NjmtqFUQbXJ83KwP18QE4nNhqKe30x8ji5Gru8P6EbqX7RUjjkF1
	 Z10D8ouxnSTWrpAwi2YNq1gLJsGyFBjglmmEwMPlpfJHyeDD2JIE8ovkKc9xhA1U66RA9
	 ffn1Tp2R+Up932iZByJ+yDkg2Vvuo+oN/a+wZ2f77faf9x+uIcnxdmKgjCWQDjtvBusux
	 IeNfhM4exb8A0lv7NHVNUWo19x5yWoblsg9gnYz659+i7I408ChhwrI1gy2VxI75qjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142748;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	b=hPso1pFuQyZEfuO0sC7+Cf7Xr+QT8h+aBllPbg8W7qwsf2lkbnneyMVj9+O93bnNKkng
	 OKdTarSnCW/EcYmsn1KI58eWB3+duf2KKrep7I40Shu+RD8dpmY50vQM0S5el3jpp7l0q
	 LTnFhUNGD92UCmC2EUH+lZMu5Jyoh3Nre7NUN8lFDvWfvpBBDf8ft9z0fJDELGGSapba0
	 ntRzh4aCKr9p3kNhpNa6UY1e8gpDfOhwyRnOiyney/0ooEkOYpdhG7f6antotbwY1T+TZ
	 ut9OGoScMrQRqQQYTLhpDdvMitFjnIMweqeYLOh4ClTbfQDK7K2u6YAhTWmM/R/Iyow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C2511F00897;
	Tue,  1 Dec 2026 16:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142748;
	bh=a0MVAFHUONNqQFaqjp8ysyouGNm+s+7IiasfEGAyj5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HpTED/02vlROVTgvSgyhNiuSLgvfBWHY++sVUcBWU4n3leUrAWczCkqGYWBg96K90
	 GPZPO1fGKvz/Ug32ttqiyKia414ZfYUt8DRKAFSkTLHpzqI7RD2jgJDD9IaOGP0pQt
	 koakZfrnjjMIgvGRhSXQUv7xwpb/hG27Km5/AmqQYuXgf5dgadg94pUG540R+NiFRr
	 6oas1wSVEnNkrB8m573703TwzMkrQjJbgWJ+QhMu2/v3MvTq12/gUwmRd4Mdyu3Kf5
	 /eXmfPuMWPphFtXVje88VY4g/i89sUwECGnlKtobEwc5vt+ieBgeWqYNfLby+CObCg
	 2XGRZurxwT61g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 213E34EEB0;
	Tue,  1 Dec 2026 16:32:27 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 19:32:26 +0300
Subject: [PATCH v6 1/2] dt-bindings: interrupt-controller: Add Cortina
 Systems CS7542 peripheral interrupt controller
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
Message-Id: <20261201-cs75xx-intc-v6-1-bcd0a80afd62@gmail.com>
References: <20261201-cs75xx-intc-v6-0-bcd0a80afd62@gmail.com>
In-Reply-To: <20261201-cs75xx-intc-v6-0-bcd0a80afd62@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142745; l=2391;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=jD8hrhg8hRRxc3PKTmHsPeFKxEokD4uGAIkAKwH8FAU=;
 b=ovSyoiFpA1eKxWveJJMmQ4fLAe8vvRsx8+oj79jjej26DGUCr3nmGHnNckKYunjlMcL81yC2G
 H7u/IovrhOVCVAB1QZuEvRzF65NXwaXqDLMHGgQ/wpXbYQ+kQTgadnu
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

The low speed peripherals of the Cortina Systems CS75xx SoCs share one
GIC interrupt. A small controller in the peripheral register block
reports which of its 15 sources are asserted and allows masking them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../interrupt-controller/cortina,cs7542-intc.yaml  | 57 ++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.yaml
new file mode 100644
index 0000000000..2963acaf7d
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-intc.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/cortina,cs7542-intc.yaml#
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
+        compatible = "cortina,cs7542-intc";
+        reg = <0xf0070004 0x8>;
+        interrupts = <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+    };

-- 
2.53.0


