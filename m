Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535914;
	b=H7MATKMK6VOit91tkbZV8codKcUPVOwXMJBEY4OMxupQv2q/cTAzMY0Y3ICsx//+A9On
	 az+gdzZN0b3Wz+/EDyIFPuF3k7AY+Xv+nwJQdJj80h53LM2E7mQRPg0qcZxEXHdTssS37
	 EP1gSiV3ff9fHuLgod/NvwDpjxlAfIhVE/6clmTzY6iSPpbNonIIZ4g4utD8m8f5Lf+Kx
	 wuyCqksCWsmz4iaWz0itaue8Zh9ZiTPATb1Rl2bvHpZvZwem3TNF1NrxV+IGK0L8X9xSM
	 tvaPepSWoRmENBxd5O3fpfgCD6W/KhQkNr3Cc0iVdN+ind2Tj4BJj0T3yj8twTkBXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
	b=bJn2+eHY7fbjZoZ+3RC0MGCSf6pOzRyMtUOkxt2uCGT7rzEW5g7nixAZvD22FkUo1WcC
	 bN9r4nU91ff2dtNG4bHxDsabMdSQ2YiEwkHjMVBhmXT1RXlcY1FzwxqTc7TnglYpmuUNN
	 VRfYG3HYPvYfyk7KcN+DGle6HIhknsjPFN/DTFbhM77LKHxbm9anYF57dLrIy5XVr8tFC
	 h211YYGzMugGhUnSkCKc1g9OJuYPtC8E4/ClGnJVuSeKYWhh6Dm0mOaDDWsx/lC/8aVgb
	 TbAI3sKfrhRxi/Cdkwbx4AHrY4a7XbsdmSg1rmdopqLu5gPRwtUDxrIDyQ7Gpk532SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoBYaikB;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7EB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoBYaikB
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d46385cc95so3233197c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535913; x=1799140713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
        b=qoBYaikB5micBZB/crevWXNQ8DdVYXRBZrTWe+vYaIv53Ud0c19KQZkIX4QXpPNGzA
         Cb7zxeGLx4XP8Tu1ehsf+DkmyeogHMFGQVqBPlvsSR7nD4un0he1rYU4zhyIBIuBzvkK
         /Jlkn4r4r1LvSL/M83hJRFVEeF1tOHkErvZsKkfHibLvqpr8qH6cYNBUy1qWJUneanr6
         EZTra7Erm4JyXsrdUfChjX9+HXk9P/aQiSDkurpHny+pPYwcg8jIzeEgchPOwIgav8bV
         RKHRuDfX//3+ZWBJRpiMm+WhFkjK/d69HqNt4AGw7Q0Nl/vmQL0VCZz3hvDQFdok1XQ6
         trmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535913; x=1799140713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
        b=q4AUoj7fssgbo78DqJM5iG24sG+DWX+kQRWM4xIUQQBCjW3ze4aT1aRvPJgSaMAO8O
         93uYJJzs/rtYhirNJnSrA8jvmTUhpr9xVvskPOuatE+uIhU9HT4bDDCRgXhe0BSgJ+8/
         3iEuGBg3Uqe9Fx+GBkP2zpAEbXjgbmUQyNf3on0znVdLiidwVJjZuPiwa6FgKzss6I1f
         lFfgzSQwpI8G8ekN6vYuZTGNyxgSFlRZ6VrkZicmwSaqsR83feHalnJ1qmZ857HwN9W6
         fpxMAIGNsMqJSn6Pvi5DYhRLHotogVqBX63lLhiMrAqGXbieNUkojCmsa45K8sqGwXV4
         UiLg==
X-Forwarded-Encrypted: i=1; AL+hErFdVvtIYIt9+IWoJGz9Hy3tOb4wTsUYeRlualyIKvUWY3F8ae8zTwmwpk5FdsQSrpCzI1HRkJoT+PhDacc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8HQFZrE8x7DbYtHrIC4SNLdqTGpqSPAsTsph4DALrYWBu2qqO
	LjoaLY41/ufcV08+UzCDLGYs5PvfaNJEkM3a6yv/yVVoncdGel4mITmZ
X-Gm-Gg: AZFdTZejf0agdCt7+8wSM0iskMzp7WdILsmWT4W1XubJRGpsaKE48rcaAvNLzPzowYz
	NWp8/PbegP5BYXOqPYf+X4C9OGj7t6+jmUi6Rq57ydZ6vRuTELZnEgKwwkC2ICTAeDmuSUdnFtA
	RrMAYyPZtrCE+YV0KEpQEU/kL97CA/lYalE2Po6hDCPb73GRN03WxfRnwcSiPWxuDsRSXKWvEc6
	Wswo7feN/vhBfe6Z6WY5DrBetcSuzHHkeHYLQbLXHE0Et57p1d4BtwELb8smGTfrlnyB7eEtuF0
	dp/6H2L/otC4pk3p6MOv/Z2zYa9yAa1TUMRh93Z/GgVUHJ3nPWh68d2eAUc0TBRVRz/mrFtqX9m
	TQ9wmn+whIAvRrngpzU0aXA91/KJYoC9/dRD+fldMZlMFmsYoYj7H2Y2mavr4gG/0HQF+FSfPCy
	HwPaZRB46AXoQrtcgLNQTQfTQrxaxwtgO0M74GyNBsaFUjpe8s9xiF0CUc4wCOe1B5e7ggF0miC
	Ic5wJb2sxQ7pMwmFamFaHksN4oS/7b/XZgJwpOh12SkMgL64sPqDO9W58LocuGTKC0htKwrHNU6
	p1UbAt7GxDmzVPct9DZHXS7SJSn4ZcXY5sSCwD/0bENDngP26QqWQsPANWI=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr34255198c88.25.1798535912990;
        Tue, 29 Dec 2026 01:18:32 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:32 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor
Date: Tue, 29 Dec 2026 14:47:22 +0530
Message-ID: <20261229091725.345469-5-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13358 13MP monochrome CMOS
image sensor.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
new file mode 100644
index 000000000000..7875b8d88515
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13358.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13358 CMOS Sensor
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13358 is a 13-megapixel monochrome CMOS image sensor (the
+  mono sibling of the OV13855) that delivers 4160x3120 at reduced frame
+  rates. It provides full-frame, sub-sampled and windowed 10-bit MIPI CSI-2
+  images (up to 4 data lanes) via the Serial Camera Control Bus (SCCB / I2C)
+  interface.
+
+properties:
+  compatible:
+    const: ovti,ov13358
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (aka XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Frequency of the xvclk clock in Hertz.
+
+  avdd-supply:
+    description:
+      Analog voltage supply, 2.8 volts.
+
+  dvdd-supply:
+    description:
+      Digital core voltage supply, 1.2 volts.
+
+  dovdd-supply:
+    description:
+      Digital I/O voltage supply, 1.8 volts.
+
+  reset-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor reset (XSHUTDN,
+      physically active low).
+    maxItems: 1
+
+  pwdn-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby. Optional; when absent the sensor is taken out of standby via
+      the mode_select register.
+    maxItems: 1
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            minItems: 1
+            maxItems: 4
+
+          link-frequencies: true
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    &cci_i2c1 {
+        camera-sensor@36 {
+            compatible = "ovti,ov13358";
+            reg = <0x36>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
+            clock-frequency = <24000000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&pm8953_l22>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                mono_cam_ep: endpoint {
+                    data-lanes = <0 1 2 3>;
+                    remote-endpoint = <&csiphy0_ep>;
+                    link-frequencies = /bits/ 64 <550000000 275000000>;
+                };
+            };
+        };
+    };
+...
\ No newline at end of file
