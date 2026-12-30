Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640125;
	b=HGJvKum46g6aAYzOvHKbdyCu67VRba2IeatKCZCoyPWPzLo1cnXryjrIg4F0WeZf1c/Q
	 PwxT9s/xMROgLUMpcf+Ycvv9cLL4UOSqgOdIIzfJ9DRmyjb6SIF1wQ9UpCFk58Km54Z13
	 sgFf2CfK1MqR4Gr40wcPrzf6NuV/FaJwys2pOHZZgLsD/Vdc0wN3gTtLkuHjPg3Oc5bqQ
	 ui09KL3ox6HcjQKcJZatgvuzdBHLuhoT+zlE5uYt33gFH1DCcl8tkxET0l0S2UXkQ/36l
	 XOvlm2GEdt0QmPDXFg6pIsld51Fol08/SluvxARXo2EfCPL4keS8o1TyjO1wqq8BBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
	b=nCWEbCOXIuyxk7x3twODBV869ofCkBI5+seUWvNlVhjpMy4OAh5WSdr53DgElwkqGLNP
	 99MHJFUFl81tsMXO6VgbHl4tafVJCut+sMn7/ZI1r7UlVCMNXLHXswg2XcnOIa2XWWRWb
	 x3uCyjBqiWLdW6Y27Wa2Emf43yZjxnEh7JpHpas7g7KNaoEUDx5EDFnO/9qaPKv9fXAcj
	 cZCEk1b/xFrcj6jILpr8TUZb78aNoDu7F1tKbDv0rFa+4xElxpTcqyW+ONy1heM4WuPyn
	 gqcudr89xVj7DCQi/qPY+ri43uGH9eslseXkvaCrePQ0EL4r7nbQuN4a/0nmFv5dmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AFC606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AFC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso3242649eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640123; x=1799244923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=OTYjYz129Q4DOvBfcwdkm4+xUU+ZYU2Qxk5MGLUrOltz65gxk5utxwbc5oPhKA/tER
         dL9pR46lU+una+w7KWGCE4Z0oMPTob6ohLfJAPUQXKdhR8dNI89qmq2XOX/O7c9QPrkD
         piJA1nzIURyJyLVRkWdxBLAn7QMqOFyJ5wIWRsxtVMAlQfKgIOuwjjUQxus/Ju2TxEeH
         M/1ciIDvVceru6OtXG6qE47BFmUFn3BSaOIHNuemjkpMQ3EqJDl/roX3t7Mndz1QvKWr
         EiPoDqMK4fZKgTjIQvl1eSfstHXg2viZBajQNZqPaxVibdExjbxPHxwioFT//vVL8PE+
         ePuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640123; x=1799244923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=kBl5rGtqIYmfs0K9XC315CVJory9SzYUDffOrXHPyzGuRLzDU+9rtxmWg3w9MOjMUG
         /N9vf/iihOtBpHuOrraaS8i1B6vgFWytUJ2H8ViygvpKnZztB+kXojvaZpigOAos/WHU
         /iWC+ufCT8HXF9MSBwj3lVCw2SWPYT244Ig7h2TV4TU4Mx2lh0lGYHRQ6KxHtH+7+T1z
         l1Q/uk7QE/ngsfG8C6znLUsvXftOBfY9kQWAF2ynC5JR990i+WqmxiAhZWjB4gfHenq8
         Zq3bvdtDOlmvxf2DLTdI8E79P6jSf4tRvst2JAg00qA4+PvuAwFk6yazbV3EHSyMLcRw
         qlMA==
X-Forwarded-Encrypted: i=1; AL+hErH+fHRxbYHaWBejQj4JZpZUziultyK8u+pTCfPT6983PQMFxKTJ++JVIv8idxnaPVu2+VJXsyZ0ba/jNlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgB9rknsOugH04gKF60oMWmTJRSg/Gvp9PqzdDcx1TXvniUsx7
	OEzZNus96+rvErdGG+KDsVlr8JPGOWNxJEpYz52RAeWqzg8KPm2vBHdt
X-Gm-Gg: AZFdTZfGSCXEESIajYutO9/eoqq0h4yLpafnKqc0FhK6RRe5c5vMk0Ai1KI59SHLSMk
	++1YeBlGAal3yvX8hGXr4BOJQXYCyxn6Jx5D4YQNHqMxBZoI47UqDdu2OD9orWpXiax6Vr2RoQs
	X7IQfhaLirx0gPiR60hDvSgniotWJckJwSG2COd6Hm5pOY+LIdc7SvkG4GH65IiwjDB9+b1vKZh
	w6AR4XmnhCCnSkFsGStXkHQav4uDZp3gW1IPoYq1LiSlnliRvxG5lLCOUpPS+1dA/7Wnz9j1ccj
	l7YmQa/hHxDQ5K9seOlSfyO/Ht3Ekc04+PeLTiYcUgP5gMv5NV2Vnz73ieS2SWoEaAYswIhund0
	lk2SHzYj3LgHAgMKe6cPAzKir+dRAmIO1YKkzlxP6P3a1e8D7J2y0MGKAKqQHq9nTdnAA+AByd6
	DE21ibz/cElfths69miRrb0sIN+rsaHVT21cWMPzFnE0eyRMp4cREZQMQILc/9aUE9C+8g3QL+j
	vQfNmB4YsAEAH1YE49hLcLd68FOl2kWb4rLtuOIv8Pmi5wDUjQCAuFLXmhGpJJuMqnKuOcVirXJ
	vvaUbaF8ifayWMEx5HALS+wLWS8pydAIdlLP2zFF0gsP660F74yA6yem6l0=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr36088363eec.23.1798640123163;
        Wed, 30 Dec 2026 06:15:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:22 -0800 (PST)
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
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 4/5] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Wed, 30 Dec 2026 19:44:02 +0530
Message-ID: <20261230141404.155589-5-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

