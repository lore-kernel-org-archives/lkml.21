Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413551;
	b=w43ZQOrYAafOfSnKBURMDkVwBkWteNognkre4feSuvNH/85Fp81yIv32Bp6tlsQtUdrX
	 PeMU38bT1X+MJHFLAgZ2RHl3MlcY6swvWD9gVsaYWMUiJGQlOhgKWfyg/tPhzu/SZkPEG
	 /Gzx3fOywekNkAjcmuo6q2BWDY+viL3uQXLGCZteJO2KyiOqTRoJdNRoUF7pUa6r6VMEh
	 nTx8kSOuuaxXS7/hxJUAM+3AM7HQXyT+TPe9gCRauM92IfpOm2O3+rsloNs4k23onHSVg
	 wChcGfIQMN8/4XrViz9K3TTCz7La2CHAAFLpLxfmDlRETtAXZZ8OQm9E/57dRqpRb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
	b=Hk4KQdPy5Hzb4rmlUO4jUjG7+lsf898tVjmxRxjO2n+W0WS92eNz/21TDndW3cBb0sIi
	 HV5JJ8MK4b+n8x0YvbsiSeEnPi4f+hFXgyNUrJWa7l4xNcqvd7UEiljrXEM8WNh4WhnqH
	 IvBn+jKXY2LYzo60L+x5tnV9aASGuWUSmm0+96iaaw/vNjDzNWWwwkWlaFIV/JlO40JnC
	 /9k2cM+ACiTygaeJrCLkazWwgZLMLTODOFxXBaqVWU7ePsVs3WeuenT314Puei754IixN
	 zNTCQsciS6vpLcuLqH7Z/k/Zh4i8h8hSbCTA4yEoRfoQxr7+XPdYuspD61Ri/h/6DuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBUKIjTA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7426D606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7426D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBUKIjTA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12471205e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413549; x=1798018349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=SBUKIjTAR/cEoK+6435kUxpRltYZQxyJEU2c6ov88G9MMnMjQpO4C8cYNoEkksWLsS
         4wDwdkrTLvyXvOYCm3NEiy/aQIgpbsiqSqzqwUfQtlP9/a3KFL6o6/EfA5hm9EBVCbkj
         bNbC40TvyjYpqx9YHV6A6tMyAUnTyYEgRBG1KnOFngeL92P39OsQiboAlp2weTj5t5b0
         aLWZzw/TRCQVCam8NCW6dbEuqp4vxodalfrwvt5mprrp/wvyeVfbUaowFWaEa388EwqJ
         w8CvmVlvsqgktjDadHqkADEABXAYxSYA747PUr0HSjEO9N/1tlLwbRk0zTRR9HdAGzFR
         K3mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413549; x=1798018349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=n0V9vH/OD4/TY0WQTYZ+1HAPZshckeZwdBSKbtkhQ8QgDtSj/FDWR9cfnbf4Sv0fgk
         RJ1dUPhw8mpMN1boRyhdA5ja2yYeqlscXjPvUKX8rL/IDUakl/eQFoHbeONebhCTGIwH
         w+ASP4cyjOAUFx2PQ2nCEFwissICnww83X7ulYh80B+na3QPVtuABtOMGXPsqnMkpnfG
         ve7S83I1cts+sLwR10F6EL7Om4Kl4UUAmmQ6QXH2gopzfOYt/LykJlFTREbpo5X8IjOJ
         I07h0XRDUYktEcv6Hk2Yxk8p+fHLNm1u7y6+92AHGER9UI9euvEdWwZ6zf+XppFK/0Gw
         5mfA==
X-Forwarded-Encrypted: i=1; AL+hErGFxN74T5Dzl7V4ooe5eJtj7Iw0sAamPxyDaPeYHUchS3raIPuUHK23xEqKYYBPWsGxzDexSkBWae4UI7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdlBOnudX1IC8IWzGEpmmuyf+LoyNk42uiPbU2qYmdZENM5a0a
	JF6GSbYoXfden+cBqWAojSqt2PAClQuFVDl+GoLM2tsPBWTLOnSbn/4H
X-Gm-Gg: AZFdTZfCv/rhkv3b4Y3gfKrfk9St4m3B3J2dvPS2X9E42BcZ6QKoFuvz1W18pzo1bJQ
	oNjhCDfHwKJX8/5phprfXO43O1XjpeQqUpG6LNvFBW5qPkRo+2i5dExZYs7XIRSiU03cQGLtopp
	VXkm0SHfVFmxYnDal/4khyY3imrA8NbKGQd1/aMurhGgBcTz1hsPrWbISSE6qC15/88pU9/SODe
	IEEDQPXq9rKC9cV7/NQEcl5XPW9rdmXYba40FvrxK5dkqAxP6IBQTqKHPYNFTr5/Vdqe3LzGTYP
	m0MWNjTDhYtaf1wAKHt3MScraCWpR9jVMjkcuuSTVsjUnGyrrkE4Vv3U8f30WOdMvKHrzlc16X5
	IIs5jCt1eZp5AScVDO991U+7QY5yN2n5iJfmISSaYYl47Dn7gwwY1fpf7RePt79Tg/t8T//G3Wy
	PbXzLYa1MGvx7X94aeTxvF9Sqar+I4chHPS7wHEYAzjSjLZ3e/7n0WsBsRdhPfukqKln/b7HPp6
	XmdI9wCdC2Z/udhRzKxTKr25IROEzU9CCOCCKCTe1083wMv8dA3XqOdxREczOn5IGkl00z3PwMH
	zCF36kA5327lt5AK4TEkeeFW6jakEGqgerorqlOSHWMAouiSwG7zRzunPh4ZyxpqiVhPgjfr0Gk
	=
X-Received: by 2002:a05:600c:c166:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9368c058mr33670505e9.3.1797413548765;
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Wed, 16 Dec 2026 10:32:23 +0100
Message-ID: <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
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
Mode 0 gives the pads back to the GPIO controller, so it has no group.

The compatible names the SSD20xD family, like sstar,ssd20xd-gpio and
sstar,ssd20xd-timer. The SSD201 and SSD202D report the same chip ID
and differ in the DRAM in the package (64 MB of DDR2 and 128 MB of
DDR3). Their device trees already share one dtsi, so a compatible per
SoC would not tell them apart.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the file to the ARM/MStar entry of MAINTAINERS.
- Explain mode 0 and the family compatible in the commit message.

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 89 insertions(+)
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
diff --git a/MAINTAINERS b/MAINTAINERS
index d8493a7a2c692..52b064c9bcc18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3331,6 +3331,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0

