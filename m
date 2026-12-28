Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432733;
	b=X3iwWoXFHk7dlfVnnB1lMfdCO4C5HkbDHNhDkqP2TCcPe2PkFIj9+vO3OudkPbAAPzVo
	 33ZL+DXfdeAIIQwJjKGGmjZrME1MmJ/yme9cnpBSnNu33D3A19jsEsxZBtkHsqTCTKmKn
	 5zClGGvgATc9VkEm1ZN57CmGu+ckgqhjRovkx60P0iCE8qDE3TjSynDlL+wT3lpsOyX+k
	 x2RzVF+ftzDf5gfq4rzSAvNYk7O7qVGiAVIBzcbcB5f2+phiyYNqR0tMZIiQPfELJ6RoG
	 b3WJOyLhMqMIweHMoFj1b3jsNi5hxoQQk3gzbUiOTBHbldngvKe2a+6El/uzFsJdxqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432733;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=262kZXuDdvlecuvrnvsbQKpmJ7reRz4cI8yyRR1LIKw=;
	b=R/bQkski+oSHEz2ynMlGfWfAo5iYrruMeQYEY+UpkxVmUYayRqSkV45aqxN/Q1mzVVrv
	 F+c0ie794KJfG7tDR+FYWa80LSEHUw27aSfz+8Jruj5KljjIhObuRHOYJJZOtTuOv9Tt6
	 MXBVD7HPkmDFEiyZ25ciPuexgucW/f80Zdv2zTMqskbiNH1PlK9U4VmKqXVWMPedJBKRK
	 6R9vLZKQfdNSWlLURIenDAf21Fxc3bVA3D6l+lrmYU2l/5GOc2UvWKi7aLF9UHPtZr+yA
	 t5YVxTFHu9wzWjbhej0xJ6+xioDGk+m4HQ8idDlLvTUxxnu0GoJVa0OOLrMNo2CQA3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVqyjQS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17105606A699;
	Mon, 28 Dec 2026 04:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVqyjQS3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432732;
	b=N4+7RGlfIIzcUePG6H6mt0vRvNkkTWOPjv4qE4wm2x2wlyGP/QuaTHE12cKdJ1KtXBR9
	 czI688xU1L+Dpxg3ka6sHkz9AIANSr90nEw4SvZxTbdWNGLFbjte7H+3LmpcPREn2byRv
	 CzfUXUOcyueDwnC1ssgV2Os2Z1F2tk52UfCc4RdjtjrMySThhNB5FjFqSiLAdO7/RZ81S
	 E3kxHkyGZfs5qiAt3cRL77RYuJj87saJ2ft7xdFk/pnlEYuBrXJ7fC8IPcbrNrCq1q/2l
	 Cn6rbNFxlSimt53iXOS8tQCOnx4eIPeekdi9ek6BhJMqdheKfZoK6gkviLB+Tv47Omg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432732;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=262kZXuDdvlecuvrnvsbQKpmJ7reRz4cI8yyRR1LIKw=;
	b=qZrnyjA6HckVQxzlDxFhrpXXD3+0MdN26bRxcq0QvOm/m9bNZ8fuA2iIji/5cwtiy2fs
	 GcRQcsbtkwys8mjyWgWUq9oNqFIwRKOWfDrNV2rT0JXm/epEhfpcFebMrXhLVt3y9ZPRq
	 nlnTIIaeaolC/tQvDeM4DFgV3LADJQkmcqz5evsQfb6ZfMqrgqywVyuQh3t+8FH6wdLYR
	 unKQoRu7wBvJdrPhXhxGU3e2cZU4ykXq9JsKWuDxH/b7RV07QOl+EjL5/3/2QS+we742v
	 wq9zGrmcO+35rz2AZtcvftaNVoFSkxSg5dAhaYLzY7UErjOSGF8+xWlTS+g2IcQZMkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02B741F000DB;
	Mon, 28 Dec 2026 04:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432732;
	bh=262kZXuDdvlecuvrnvsbQKpmJ7reRz4cI8yyRR1LIKw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CVqyjQS3z2ievPfA/EPxaFnJiNs+ZBDlJglB2z83NIEx2iERSxEjR+0r06lIBqh/7
	 BjwMgKrXqHCCsihDKBdKJIyWua6r1Mj1yL6eTXiSmyOCCjLIH1DnfPoDsiD0B9yoBi
	 NKAjkl3yDlb3oxNIOHQPK53kaXDm2m/KuL7zHW5oWsoIOYkm5gtvimo1DWMRwmtdmF
	 5jFQEy7QBa/eejXvlEe3+NPCUzWIKkkk2exHDdFpzebVUJfgxh31Z7N6TiTYoNPWBc
	 9sQhR6fbGjORO5oR5eMM/4d60At5G0oeXfluhJ4QlPCrwtsKC5+CAUVzlQ6c8B08Vb
	 7X0Tph327G3dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88045582A4;
	Mon, 28 Dec 2026 04:38:51 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:52 -0500
Subject: [PATCH 1/2] dt-bindings: regulator: add Intersil ISL6271A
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
Message-Id: <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432731; l=3406;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=gdExLozMannVy4711gA5x4LfXTCa4M2iexlAXTNrk48=;
 b=933OoXVj7OpyFb9zHV8PwV8Qw7zwrgPqGKxMMt0Uzz5ClK2TRxUi6KiO7eECuTg22iGoohR1l
 q8czW6vxwGBCQ7wa515gZlc3CPMPhYsqMx05oEkgdsNyDjsLbSKBCVT
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

Add a YAML Device Tree binding schema for the Intersil ISL6271A I2C
voltage regulator used with Intel/Marvell PXA27x SoCs.

The chip provides one programmable core buck converter (core-buck,
0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
1.1 V and ldo2 at 1.3 V). Also add a MAINTAINERS entry covering the
binding and driver.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  7 ++
 2 files changed, 81 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
new file mode 100644
index 000000000..9f344a7f1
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
+description: |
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
index f5e41ccac..5c80195c8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14101,6 +14101,13 @@ L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
 F:	drivers/counter/interrupt-cnt.c
 
+INTERSIL ISL6271A VOLTAGE REGULATOR
+M:	Xingjian Du <xingjian.du97@gmail.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
+F:	drivers/regulator/isl6271a-regulator.c
+
 INTERSIL ISL7998X VIDEO DECODER DRIVER
 M:	Michael Tretter <m.tretter@pengutronix.de>
 R:	Pengutronix Kernel Team <kernel@pengutronix.de>

-- 
2.98.0


