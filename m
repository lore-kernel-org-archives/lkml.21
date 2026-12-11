Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022147;
	b=z6eiSZbgkqrS7uwLwOj8rYyuXQ+t1Lu2/+SPxRhyMgQMB55UlFbZ8/tPnOi8+fdSUbNa
	 T8ySAUMXtCv7RYE8ZLM8gHRF1gIvauvxGn8aNEN5YwY+fcgQ/qUywfh8iL+3JJnz3oDE5
	 Ry2ydg4XPQYzB4EJOABCfZfsBT/yT67gzyMeJJH0ggghJKaP/AVFtkRJITZ4URp4KyDzp
	 3Nya/TF6qpHNkN3nGhFmW5Aa2CXRWVTwgkX03WpQ8Mkudg+8ynkmCAP6MQpjGwVtnA5ud
	 C83NbfzZO8DSv0ie6S6fQvZyPD3eCPwYuucQ6fjM4kmSvgSQsjzpLt+FS6jXoYIrurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
	b=rNccWzb2x85NY3IzzeNNWTxX6yqV6npYreZuhZ65Ck1vKnCFHS04Uv+yR355Xcld6edE
	 jOUdyCA+MiDQA0nKe4BZqw1ASmPOJRrCZRc/cnqMBRyJLk95HXCQC9ZOZHN5GIRW6VeTD
	 YXCQ3Se2vA1JWqzEWIrWJv3YDrC236t7KHMO9mPycWry/8pB31cO2cwjsjhntgH5Q9Lf+
	 YSniMto/fODekx90Dn91/4P343bsRK7RArYMqsOVw0PcFvXj1GwiBRMdY6Rphd0n8xT33
	 s1ygY58J8zIf3OZyM0prlCSIiMOycizYYvXuywRbqEvu31bziZipm/7cnU5vvGpBvWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUxNExhh;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FBC606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FBC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUxNExhh
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11105365e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022146; x=1797626946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=dUxNExhh9em5/nUAXwa9GYffqDEA/yrpmgnCKqebDiEDZIzFKA6+WFzkLBbLBo9HFn
         pXyUd6LN7BMsWZxrofexPgOM0YxyUc5OWiEpBz/l6cUWN1Y/SCxBwv/ombXEpaCt/LG3
         utdysrMBG2YlLJDd6Ua/QLt3YF6sFZRQJI4JbbHFcHaW7Vciyv8cEc6ls8P36P/LEdRx
         YcT+jJeVHG1vf6XsKlScQRhhiATXq+lOpwWF5LQr/x9SzhYE1Rn59HejXFjfDjrqOURZ
         qIGI+aZGF/h49ni/ueNwlihTXHdcQT2IUtHaMTNZZDtSn2IQbNw2rbBtXt/Trhk0Of0E
         ZjqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022146; x=1797626946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=Vfxb8fYplcIC9eFjVwZyf4cyyKxjZVeZVtCuufekabBflR+urMNC9Sr1oln0x0XuEb
         RqHAG9Xw2+Y4O4TXQbhLSRHkWuSmwqtrf/mlc4Mlb6274LwoqkDMp8u6xOu6YyHGYBNj
         33MaAKJ5PtX3xz9iJxlQLq5geK52B9R63PopYF9/O9zYgPNBTg+X8A11WDoZWcnWRvpS
         A/w0pGH7qlRgI84b55QELfkUp6TH42s3kzvzQ/NmKz7UJm0j67pGHK9fj8LRTS6BuZsE
         UmdRgy10vviJAYTNz6Ttd2Ovx0KS3STR3rpH0v4i40f7MWLs/rHzhC9OkKgk2xKwbQxD
         Jbgg==
X-Forwarded-Encrypted: i=1; AL+hErGyDR5XjgdySUV9W/OGlg7KSw8zWASrjWhES+BNt0onQgSgjcc3cqLUUReUceAyq1Z5W/AqhW67ijOT2EE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VP9jHfyLZnncEiiziulJGoQZKHDl0LOkvuG1nFmIbIivNfH+L
	WyDXSF+vdaezjNrYWRr2gFjbJv6Iip5xEhfPlbES8hZrhigNZ8YBVkVj
X-Gm-Gg: AZFdTZfu6p+aqd8TQxTHpDyKZqK94yZfqkMMEXsS7C9OAzS1he6SoaL9HDqb5fuSXWk
	7LfBiIEB7mOuAx95JApYS+4TQsC/Vhe0sV7LkEy8i5l6/O54oFMw1qao/2MqwQnikJmPD1dMLja
	l3CKByfVR2J3VJ/E/iyXeTVmPpA87UmsnFpnQAafKdKpBm38MSKQrYDRXJxlVQf1PQVAQOMaYI6
	6rqVCZN2qH4Fxcp9vhHFRKwFrKhA0PtiHyLjHKT7yBzWK1aaVlCIjDyJ2rkjR6vbdlFjhGPsrjL
	foyDD+0wjdpX9V4zHuQ1e4UYKayj2YziOVMct+ymAXu/GtdlZjsPcmiYoPAcYIY3hqGinvsWIyX
	DotZy0keHhtZCoWP843mXv3VyOhuKNJb2iIsHWhXl20DKA8cxIch23ZUat+v5e2M31Wz8yw3iIJ
	j5VOcYS9WpQIaH5FrIKul8bqDYKBVCK9aRGrVWSafaSth6yH4ToLv8zYx1RfW1yIpFG4JpBzRYw
	9E2++dukzeuiShYVHJJBx1s4/C18tKgjcu3J+8aglkroxVcMxV8D14wMUkcc09V09z8oKn0TGCO
	bzd63xbfSjNf3jKvX/gm81ViPodKJg12UqfLVlp+2JaDvVDQvxY=
X-Received: by 2002:a05:600c:34c8:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc27b89375mr85589495e9.24.1797022145754;
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Date: Fri, 11 Dec 2026 21:49:01 +0100
Message-ID: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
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

Add the binding of the controller of the boot SPI flash of the
SigmaStar SSD201 and SSD202D.

The controller has one register range, with the FSP command engine and
the QSPI read settings, and a memory-mapped window for reads.

It has one interrupt, raised when an FSP command ends.

It has two clock inputs:
- The SPI clock, from the PM domain. It is the flash clock (SCK).
- The clock of the read window, from CLKGEN. With this clock off, FSP
  commands still work, but a read from the window hangs the bus.

Add the binding to the MStar/SigmaStar platform entry of MAINTAINERS.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../bindings/spi/sstar,ssd20xd-qspi.yaml      | 70 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml

diff --git a/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
new file mode 100644
index 0000000000000..fd33dee946023
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/sstar,ssd20xd-qspi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD SPI flash controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description:
+  The controller of the boot SPI flash. Commands go through a small
+  command engine (FSP). Reads can also go through a memory-mapped window,
+  with data on 1, 2 or 4 lines.
+
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-qspi
+
+  reg:
+    items:
+      - description: FSP and QSPI registers
+      - description: Memory-mapped flash window
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SPI clock, the clock of the flash (SCK)
+      - description: Clock of the memory-mapped read window
+
+  clock-names:
+    items:
+      - const: spi
+      - const: mmap
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    spi@1f002c00 {
+        compatible = "sstar,ssd20xd-qspi";
+        reg = <0x1f002c00 0x400>, <0x14000000 0x1000000>;
+        interrupts = <GIC_SPI 5 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&pm_spi_clk>, <&spi_clk>;
+        clock-names = "spi", "mmap";
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        flash@0 {
+            compatible = "spi-nand";
+            reg = <0>;
+            spi-max-frequency = <54000000>;
+            spi-rx-bus-width = <4>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ac2d63d9a085e..609b3f96bb69a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3326,6 +3326,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0

