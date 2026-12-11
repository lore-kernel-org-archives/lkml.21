Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009367;
	b=ka5Ftrb0bb61sfqqWteNc8yUpyPQY0+nGAxpYOtOkWZDe3AWBPZxFCEthPAK/5OXMVuC
	 k66gGdnuc35IdLOzAK6RtX2E/FG8hVTVZQCWEZbk6u6S1LG2UymsWv91wKX/7sFOFVtZ+
	 7FpvPV9beYxe39xVWQYogMGm6NmWj0W55Wl6NMymXidYpz9Hg/chTg1iB5ODwxdjZ1+9S
	 ZNMoGr2kuvDL9hyaWBcNdx9D3em3HGPjp0Ke/X3UD+zH7/4IdLZFmaFVZZ69hm2jg2eXX
	 lkf2xSIIkxKYGs7ZRk9j5HOJOHIh94KJ2GJLYiUJU+9CEgmWVve92EuNFJxkw21zZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
	b=WHFLOF+ppS8AlZ3FRBhxcl37Q/oWLn9Hr45NfWBpEBMyKpDgigs8ZUBxKbo26QJZcYjG
	 and59OC0xm1yFBRmZHKKg3SR2a6WWfUqx2/fjoutu4D0MZwKzoRmVwV6W5I9nsAWEElHB
	 p3+acYztlyTOdz1kk+R2lsl8UB06K70V7QplN4bwtsEWjdr2UCHqDnHiFoN4M3OQ8ahtM
	 bxFv2p6YGiz6GxXgK+U9yeWUUROb4CeMnuCV+3BQzDYMwlUwuFf41jYoHys/teq6KsETd
	 Wj1vpKAcmBPsmfBJhBGoOysXrrREAa2psMQPPxDi09iezNKVWbBykIBMGn3ZwaoKgIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+mBEcOF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E90606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E90606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+mBEcOF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9463635e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009365; x=1797614165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
        b=y+mBEcOFUv5F2skaHt/mL9MOk0RPeBxi8JIwIp5/PrAyqi5CKDzD1rjeEExB1SA9NN
         yXjy/iUi8myixNmS9zMuNfdYdcxsgkb4PZOsV36RfnOFBOJLxtz6bLpvrOs8QhD5Yz9A
         UslRrBanQZqLLPh77FOu86CIIQj7FLpTXLs6MJFRcbv/oRxVOsTt6mbSkJtGuWwqfPyk
         33fkrs6N3bpZjjXh9QORi6/6RmlevtOCJcRYH+gE7od8E2fT/Ta0194vuIZmLbZMqFbI
         HtAyhxR6tP9E3ROfMYlV6yakl3IHLObjXVskO5sceEZe0Rh2xDbF41YrLrE20ZBm8oi0
         G9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009365; x=1797614165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
        b=n1QbDlFIBQvFqGXoqbFVolXQfLpyUyPyd4Qr30TnXU7+XL8F+IGQlDWqA/uxl8yk8V
         MKDt7ZvMuev6MtB0F5jNH6OYzl2BEpk2EMFQ09tnMsHJtd01jNfzB3phecAzMaMdzwoj
         8SI9SjXwMEcWz+ZPICU0fpF4gq6/ikX3BtK6/VYnZANWy0unKE6wQdAow34q3d5rt0EW
         Bow7VEVc7I2uXmfAoaDjyqCrTokv1zhg1hiH887W7QfsJCTyvz3I1XltUTPP+tbnLftd
         7mz7g8gY9Ri2WsNt/27mbqcLSotV5742Y4e61/7EH5xdeitjlHZslAahT0wGKZy61wYG
         +JkA==
X-Forwarded-Encrypted: i=1; AL+hErECfAPdJrhELVqI3cVkoyM1+qHCasC9//WPxlyX57XCNMQFua6ZBLVjmkeYAuE1kOwH+IRHTL9r659ql/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/1EAhyBPAy99Xhd25JGQXl2ZCgrpG7nrsz5TOydlaG7RUflVk
	N4IYEwjbuGLYM+H3Bd4Sgu/2Oz89VjNRWiipMHlrzSQV3D5fOXY5Qj7M
X-Gm-Gg: AZFdTZeJOCS6HtXF2sW3k8tuK/lEwdKXps/JEQus+Om5zai8MeW8uDN5tZOXAqh2zWq
	XoaReBwNCqP1qdQQ5jfY18hR1herLPOONQgTE/CZ/IVIaWETX1LbMVN4wx2viQ9ssMSbtZCy+Gv
	Ll90HsejcYrLSELKU3K8TRtsxRAJoe0n3KeiG5dF3uU03F614WtQ54ahQgGQ7+KN6DpKz6EcFU9
	1HwrXACHHsP5lFqV3VwP5kXgppDgBatPQJAb4J8yPMuCDpqwAfmt4+Kz2UvtnZgtMvZhvBgO1Xp
	srXNyCQiyS9HjraApCwugK0qHcSyidWaM5nCp5Y9VOWcyX/Chpb2JJGFsopKJv0MMzBx/1dH/k0
	/lUsLaUaOU/hK3+5ZrOVo9mFp9ECNLFVKdF8JojV9gpCCc+91tarNd7bhj3+4Yjk0fr7d6d3ukf
	ZycJc/wz3RJgOXU07D+qOW4e86iDnHG+Fx/7AFUjTzzky3zlw5jDfShl9/vnGOBwo5dBmFzy4zy
	8p2uN4SbVXNY1ayBvMeZYQOMQpxNU2c73WdRvRjXbLRNOTPftFZXu2opAkrIn1xdcMLNIpbeWfn
	IpMhtN2FyPO+ngGut0vuox51B4ckhCx7DFZ5Myr1T8LQkDdhKVgY
X-Received: by 2002:a05:600d:4447:20b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bc279f7fe6mr50149115e9.10.1797009365144;
        Fri, 11 Dec 2026 09:16:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Fri, 11 Dec 2026 18:16:00 +0100
Message-ID: <20261211171601.2032235-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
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

Add a binding for the pin controller in the CHIPTOP block of the
SigmaStar SSD201 and SSD202D SoCs.

Each peripheral has a mode field that selects one of a few sets of
pads. A function is a peripheral. A group is one value of its mode
field, named like the datasheet field: UART1_MODE = 4 is "uart1_mode4".

Only the modes whose pads are bonded on the SSD20xD package are listed.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
new file mode 100644
index 0000000000000..a59ba5bebb3f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD pin controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
+  peripheral to one of a few sets of pads. Every peripheral has a mode
+  field: 0 leaves its pads to the GPIO controller, any other value selects
+  one set of pads.
+
+  A function is a peripheral. A group is one mode of that peripheral and
+  is named <function>_mode<n>, where n is the value of its mode field.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-pinctrl
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio, i2c0,
+                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1, ej,
+                dmic, i2s ]
+
+      groups:
+        maxItems: 1
+        items:
+          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
+                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
+                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
+                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
+                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0_mode3,
+                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_mode3,
+                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_mode5,
+                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_mode4,
+                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_mode3,
+                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_mode5,
+                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mode2,
+                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120_mode1,
+                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mode4,
+                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
+                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mipi_mode1,
+                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth1_mode3,
+                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_mode8,
+                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
+                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode3 ]
+
+    required:
+      - function
+      - groups
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pinctrl@203c00 {
+        compatible = "sstar,ssd20xd-pinctrl";
+        reg = <0x203c00 0x200>;
+
+        uart1-pins {
+            function = "uart1";
+            groups = "uart1_mode4";
+        };
+
+        sdio-pins {
+            function = "sdio";
+            groups = "sdio_mode1";
+        };
+    };
-- 
2.53.0

