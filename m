Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477462;
	b=WxpqxWPoADkmH2yjPz1+TAtD6YEzncyIo7XZgFEXDDolGfJmbBS1A2FX8PK9SMzaHBCp
	 DSVbky+vWCbPItxM3St70nYpT26UrGclEWe3EwjcffrbHh+05EXmEr2uKBcrjTqnmsHev
	 ctuRs3AV0+bPu+kS2CYheHknRLSPIfljgtlsKTca7b/Soe2nJ7Qu3gpoLIdTUn+iKeg0C
	 K6A3euUgkr9r2UNBT+HCFurWXMOLIn3U4YMSL1V4ZIhtklQTqZmy/3YxF2RczzC9xr01f
	 EJWMABhlN6dYhD6y/mr4yOKH27HkCQtDS6aYWCSWgVoOt90dxyk+FGOj0rQm2pT6nfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477462;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ccR1LVAwaGTh8lAsRrjz/pTpvGtMMdiv64xS9h6sr3s=;
	b=TFx797GJHXa/DVaHnOy72Klo9Icqvn8tYDORWnvRlGNVNTNcI/iP6AKvm8JBlPGnkLmr
	 PmvTkzPrUZbHLA5F1Jyyt7aBSOai8VqVt+H7uP23z190/pqhCNA1RFy87mr4C17IC0njm
	 kWTdLt3dM5csz3ULnI9aGqjO6AKyQKwgRu8ci3ye6b7Wc0eI6QnhWDiC4LxWRiXAL91PK
	 K/0ySvFW7SvF51e2wBbqcrfYRTRkDw9xyK8Hk66J35Ur/z5CjRjU8PKdYUTTzRFzCWQDc
	 vd7USsa3D+Utm69sqI0IekG5ncaF6MJ43yDEo+jqwW5FYV8Wvb0+dmbG5Mh0ejyLO8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QntDRHYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777B7606A685;
	Mon, 28 Dec 2026 17:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QntDRHYo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477462;
	b=dlx/oiW6dKoNsr+y3pr1AX3pcsEctdFIRbslHsnzRouKhI2gemtmmxEuAZmxUzdeefi6
	 tQpdUYteYTeFThgjw2NiC3oq/koquAYCNPE/ib0+3KZa7t9iXT3fMdIsYqplqhE9iVLEx
	 OpLgNqVWwr2hnl8i7PHh3/L1VIUxwiXuyFKHnxkDimJpXIKTH22d8YYASgOqTU+2x+mAl
	 w1vtNdbP5pi9lmA0S0POEKHtXI9vCHlWLgc5QX5I1ncVW1WSB0jw5xrjHGia0VnvxCMOf
	 oSbPF3lwpsnFoNvtVefn0k3Zql5zjT4KFSSQEDaQnuSrFm17WTziiMfxrgudoFYIzTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477462;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ccR1LVAwaGTh8lAsRrjz/pTpvGtMMdiv64xS9h6sr3s=;
	b=D07JOyMR835uqk9v+Tthz2ktIinZEJ8KiUcDkxBpFnrfETdmtd4XaQ6f7dQWBd8asZ++
	 pzMnRAYm4k6sEugfSHtTP1kAWDgZdC1Cqw+sWOOmyjs/VUIa6TAefINjBXsY4fwOrL46U
	 zDCJ3HnxPRNv7rPXSCzFXORnXKvYxjJ+pfc02JEnTn3KkUC8nY+hSUM/t9iSahOE6iiUt
	 0szT2NiYK2clSw/zpu2QXeub0r+ypQv7irc8k0gv4ljFPGqwlNh12fWe2gpXdLVmoVuSs
	 KiJAnpi/250As3wtXTmL+tuj3FVCFdHaqorRCKAhXdh831QPQ/VjYkoBTZJXZh4JIDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E5AC1F000D9;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477462;
	bh=ccR1LVAwaGTh8lAsRrjz/pTpvGtMMdiv64xS9h6sr3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QntDRHYosNlVF3BuUPbTWAvOYOZ4aEjK4XaMRZqc0zrdpbo35L6onVV0kydihcU3X
	 OPh+QkbV7WYUMpGk2K+FBvOXHsuUPyaAlzXnLrKdTSAF69hfBFPBL4uB9R/gb1bhKZ
	 M5ti84SlRHYNkP10N2XhQx7ufo8jQjM4FSAjU8WxLhqSxNvJAtgNeheGw1jCDJqLrP
	 PolPb4yUOCFee2AkhHm/rTXDNtqmmkHXVlNkhYW7FHsqPJQdbwvNAil1vAykDOUjFR
	 sZSgKV6zRrFmZLojNysl4Y/8++yn0FQHrVzZ/+MwW5cuPT6mwldKxUDdUt6afH7vAi
	 hOmKcs2aZEFMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06DE558405;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 12:04:21 -0500
Subject: [PATCH v2 1/2] regulator: dt-bindings: add Intersil ISL6271A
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
Message-Id: <20261228-b4-series-2-isl6271a-v2-1-f2a5cc874aec@gmail.com>
References: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
In-Reply-To: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xingjian Du <xingjian.du97@gmail.com>
Cc: Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477460; l=3239;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=4dhP+8hESAjcSWk72wHUXu6EOtuq6kHjd9KOrFGbtsk=;
 b=3ikKw5KucQJz/lccqtyrDM4LEu9aMTE9pIobp8kL9qUtF3vI8tkTXPTnnfs9S2nIzayugmEMO
 3QhqmttXDfyCA9GsysUGS426QSnhTyTpQ3YYB2/Ijm0PgEUPHIaSTsZ
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

Add a binding for the Intersil ISL6271A I2C voltage regulator used with
Intel/Marvell PXA27x SoCs.

The chip provides one programmable core buck converter (core-buck,
0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
1.1 V and ldo2 at 1.3 V).

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 ++
 2 files changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
new file mode 100644
index 000000000..5445c8e4c
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
@@ -0,0 +1,74 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/isil,isl6271a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intersil ISL6271A Voltage Regulator
+
+maintainers:
+  - Xingjian Du <xingjian.du97@gmail.com>
+
+description:
+  The Intersil ISL6271A is a single-phase buck regulator with two fixed LDOs
+  intended for Intel XScale PXA27x core voltage scaling over I2C.
+
+properties:
+  compatible:
+    const: isil,isl6271a
+
+  reg:
+    maxItems: 1
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      core-buck:
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description: Core buck converter (0.85 V to 1.60 V in 50 mV steps).
+
+      ldo1:
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description: Fixed 1.1 V LDO regulator.
+
+      ldo2:
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description: Fixed 1.3 V LDO regulator.
+
+required:
+  - compatible
+  - reg
+  - regulators
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@c {
+            compatible = "isil,isl6271a";
+            reg = <0x0c>;
+
+            regulators {
+                core-buck {
+                    regulator-name = "vcc_core";
+                    regulator-min-microvolt = <850000>;
+                    regulator-max-microvolt = <1600000>;
+                    regulator-always-on;
+                    regulator-boot-on;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccac..4ba55d977 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14101,6 +14101,11 @@ L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
 F:	drivers/counter/interrupt-cnt.c
 
+INTERSIL ISL6271A VOLTAGE REGULATOR
+M:	Xingjian Du <xingjian.du97@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
+
 INTERSIL ISL7998X VIDEO DECODER DRIVER
 M:	Michael Tretter <m.tretter@pengutronix.de>
 R:	Pengutronix Kernel Team <kernel@pengutronix.de>

-- 
2.98.0


