Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554360;
	b=Ov1ppttQ4wxkK7Yb7dsmi98FHt+GQbwLNZaaH4Ro2M21mAqMmVxi2CNDM2RIpLw2paPt
	 zwiXu93Cv91Sy9CpJ5EDPUlTy6FGR21wsWMQRz32Cdac2JzRfayIQzp3MaEJQbBWifprD
	 1syRYh1QCSB5AT0pyWZdIdbzXL63I9ItGSCs4bjdbEelvpwQrp9YzVimKt1maJMHhKJHt
	 M5NbDrz0LLUhqeDPkI/w59/pp0JgBRmRtbGlMeckfr8j21imMIucGMNwjDaB2KmmUNfIV
	 kxpGp+LQnL/J6/ISPeLcfWljPIP1NhYHmOaWoQ0HTyXgdqHqhtIU8ixhMixdJmLIiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
	b=j7TRpIQwGOREaTnO3BVb2WCx2uJWfsukHMnCkYMKud7zSyLaPKOaswI+jE72s/PiKewD
	 2b2kmQGuVcDesuJ5Gt01Kh8JU1hUEuvqkGWDeb0p/ric5+NBUWH4aO8HtC8no+nHZ3xxA
	 i2ldY2VZTFiARcHfU3xSP728LJUVqLGxMDbACNK7MPYqv/53+wcJ0k5inJOVnQHSbYNhy
	 rXFXZPeYI+mhjoHcWaYzPG2onUYuFwMBfyPPOd+VzB22hu8UfDX89aSsfCNxhpQvOBXQg
	 hYBGAN+zqVGfMTMDou2kDL8/RA5/8xm07VqdfFYxpkMo6aSJ3ylcgdu3VAqX5GImIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3YO6cgy;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2EF606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2EF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3YO6cgy
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso11901460eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554359; x=1799159159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
        b=R3YO6cgy/rpqudSZWXNrBfusvEk1PBoG4g/mCYpTzDh693zF4t8/IhR9BMTrGDSM6O
         L8OFpRlppURLxDccKdknOPxbbQ3QpwuEjQEivc8COVfEoU1eAwNRZ5/RJpUvrHs6pd1+
         0SuLHyA1YrO/DRk/A6RW4nnq8+oZOwpjeDTTQcSAHbYVfyvcj861klh+nq2IYJBHdyZX
         Zf52RohB96Cpy8e6m71YaMXpU2AYm08MY+/7NC3ElbtNLB1UVDdIz/2CDUjKDcbLSHMG
         hOESl159afq9nxZE0SQqBv7WTBIxTOM7B+TPLxqSyWvDeClvfgm++01pZxHTr6IwYpKe
         GEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554359; x=1799159159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
        b=rAzjQw39X/sPlUPgz9sT401durYItgiGMyNyJ7DxE7NEPNervc14Uz56s2oxhaffm9
         xz06CzFmuhjO0EWK5XiSsDxLLHl3Mg4VUpFWNtt04o0e3eo9hDEUv/N/IhbHfOcJYMVM
         vWNlf3vD+e6XnPsyLP8ekx0o3i1WsgRjl6aRjSlResF70v1a8er41kl05q6XYFLg1O4H
         DPoPHYu7m3TejOVkdARU0sRAmsqgQyQkbaiNJt/6x0TgJ+Yd7nH3UFN3tI5Ni8UVwUmq
         HC/KsQocWiJyx+zwoY8TBdNTYfgsFzxB+pHguhxGl2Q1nyZXTQvnruiWZYwuxK/Ge278
         TAxw==
X-Forwarded-Encrypted: i=1; AL+hErHrFfuFnTL+3uHbZ1BdWlACDFh+urDS5kZ3uezPa9V2jB/Fz2wjXPqy3XvbW3sm5po08D3bn9jRpJXsXqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwB6DNP0XhYOed6B6ymxpq8xnY3dXTk95oH7zwgbUaoHk8G1B9
	DI6ruXPM4UYbKP6oScC0dKrr/lKrh8HVgXZFUBD0DU+kI9OhMNg2eNJ3
X-Gm-Gg: AZFdTZf7AnZXgkVPEAs1Sq46SRxNGH3RhBQp8h+lGu7Os2Y+XDA6b6Grp5LWeq78z56
	3Tt1+Rpbjc7YmCkhaC90pmDX6SbC261tgHUqH+LGNtAUWRyklAhprnQGRT0VUX1RvW/8nNtnaRX
	5P7cN7YgUeHk9D5tawSrGXdVd8AnuvDed/AiticjqOjFK3bk63delhkQaf62SwE/0lzEqFSaJvB
	83Jek1bFqtUJDYE5lT+YxI/jV6Om6hHR5az2AoRHkugtx505foalq99NnxuYtleLb9F55A/yyBi
	e77ZyRwh5MeMfg2Ix4J88LT3JF8VoMazMaz1qH8nDYRqcfkuTITOaoEIcbeHZkGQGv62fJQAYtL
	HynJKEy7XepJhB0stu8qPFONUT29D6gvdBvpkZ+T6EmsC9FrJeaDTPRMLHJT6Glnp0lRNGxnUNl
	WnwyTBoJgjg9WLDC3G5J8QagcnhnoT+HYSUg6pHgMukJRC2laWpXfhr+Zgg1gCBK86OTY4DH3D7
	wMvobNneblPgPq9ZkYZMe2QH5nkAsJSwgp1PuVbTQjQfllGBOlEqND8rRLaLuUH5HuOI4JmxvSw
	kmm5BqLsaI+0ZhYyG6cXLCVEqcPHlpmnjG3evaKuIZUI53e/H/a6SwdKJq51BT/x4jXbWE/guUI
	5UPL5
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr38121771eec.14.1798554358949;
        Tue, 29 Dec 2026 06:25:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:58 -0800 (PST)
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
Subject: [PATCH v2 3/4] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Tue, 29 Dec 2026 19:55:27 +0530
Message-ID: <20261229142530.553993-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 (color Bayer) and
OV13358 (monochrome) 13-megapixel CMOS image sensors.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13855.yaml      | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..796eb3f2ae87
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 and OV13358 CMOS Sensors
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 (color Bayer) and OV13358 (monochrome) are
+  13-megapixel CMOS image sensors providing 10-bit MIPI CSI-2 output
+  (up to 4 data lanes) configured over the Serial Camera Control Bus
+  (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    enum:
+      - ovti,ov13358
+      - ovti,ov13855
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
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
+  powerdown-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby.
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
+            items:
+              minimum: 1
+              maximum: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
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
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clock-rates = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000>;
+                };
+            };
+        };
+    };
+...
-- 
2.56.1

