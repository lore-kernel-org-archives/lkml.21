Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130768;
	b=vkNq3AMmuyt2jie8MNcfRKz4tRxTY1z0+3xCAJAWOmxP2CvOMfS1Itvywhmbf7jDaDI+
	 N4GS6d0x7861b30gjucCS6JDwuuUEuEZPp5YCweW38ZARCWuAyPSC28rhdpvIE+mF6bGx
	 d3imB5jtuS/JKvwPLqDPLvOFGrzVxRRdDVuS6FdEYslYDCOTi+Tx9z1bdtrjBuRVTf8ek
	 QhfCO94vzp70WzlPs7jyIH+BM3DSuQURpWSeQiLEEOHdD2LMU+ANvaAv46Jfr6lY5BWag
	 Bazx0K+H0cPQXPqXXHL+nzEAwjpH+pyhllQmZ3KrxhMFpYMj4QbSIyV2pgvYmiysvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
	b=Yh+N9xytMvq/zyaAotUVpqipydmjxNw7yp3yWqb1lAbAuSBTDG/smEwHsNKVddd33j6a
	 QMNrgmdh2WLkWJJ/Y7zUKym5W+TBgN2jypgfiYmhSJ1Ua7YQwGpQsLYWVxznz3mvynf5o
	 0jE0emIaCKXII//Dpf/P0FKB8NEyfz+wG2ubG3KlInFZXUF4A8P2a3+xL0hSNtv3zZCMu
	 oHTLl5tLOCdUDOZt70+raMBtso4k+7BIdDT1x533+DmF93U+dJjVRJtiQNiGj6D+0vbag
	 keBONr1z1HlvlFzDU+TnwRCeobVtkatQrxI53l995hhJLHMwdc70cGMl7ZmKd7XsPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA7dSd5q;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A89606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A89606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA7dSd5q
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so23062275e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130766; x=1798735566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
        b=MA7dSd5qAxQRxRap6L1DstbrjzHCaEaBz+7koH9wcTxJcQ1uP5UeU4tmjRISeflqHS
         Wk9P4pjslN9/5k+zGPZ7ERd+8OWOVR5ldXn5DtO2J9HqIiUrQg4dUBGIyTTbFQ+wWjVn
         KOC6L0Hui8GE/NJV1oXJdR9Ie2Vo3HW/36sOqYlATEHAhgeEsK9NrJn30QbzNMPalnP9
         cqcDwm6OKNgMeiDaaoEaOR0GJjidwWvEbKPXdcKFHOuqO3UKv7vIONq7ifOifpW/zgYK
         EjLxSkLFbC8OpuFDa7H1hR57jz9UlTKF1j4aowd6lFaOMEfwlI0GtmTgCd6ERQveOhum
         x+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130766; x=1798735566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
        b=DNCoHjdtHvJ13g8//rxxzWIcvBvSOa4ltm5P19eEa9wjIKEXGbBYppkXzVKmIISU33
         wSqh4r/wPxOtemFOF8+HltU0K64Ur5eRaqvbBR4lB7isK2KhLtysCos/EA90aKsBmZr9
         IVVgBPwMQbavCESwAgIRKptcsOo5sYprNx87Ga9j/dAg6PTpMAI/aUHosvXTtsQU6D+i
         ogaBRfp8mrYMHgYCt8+I1vVuEJuAZ6nnOvaRBvC7yOVZ9cxqT9yZ/hvM4yzGi6Ow9lAb
         xU+0AfIjEaB3G0NPcnSKoBh1tCTdfrVfeMSwonDwQmleV7OUYeDAHbizZhFegaby2NjA
         dlJQ==
X-Forwarded-Encrypted: i=1; AL+hErHEFQx5C/agtk+xCxiyLpv+Qi5ZvRSkI7tbjuGkC2jXLjnjzyImQksJD6gCSIRAxhj7tYgMiaFeGjL3Ejk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt5vX24x+6rYLICHpc3Djsc+vuBa65E9rA6UMwY1vFUlZpiEg2
	zY6yd7FXES13uCCORcHcL6Lq4Q5eGDm532z3smwDw4713JFLpyHB9OTi
X-Gm-Gg: AZFdTZejt35GsLKvswyiDmQHtcLjkOMAuMhgn/nJ7Ui1TiUsaJBoNxKD/LdoMu40wAP
	JRcmI8DqzFiub1bcMXcsjQLxZ8wf0L6srpD6tb7dwOdgFo5NVgekhHylkt1YI0lTezwMkZovRE0
	BIeGPiILBbKK4meXqZHA+kVKx+jUMdZKxfbplHDQ/Kn8thpE0r96vFZ5IhAG/A6s38PowTBYRJi
	XxVxV8oaMBp4sOik6UKAufEN9yLB0roNKKdp3ZKbTVNC7YycjVxQkvUfcP3Y3DtwKMIMJ531Udt
	Lcj/kwLhmg4WP7vMgFm038lBpTyAVPNrLFrN+HmnPIGB4gzbthtm5B8axg7fcHxRiS24vNTM/C8
	8yz+hE7ozBNC6ux0fE1A+Bh21gHU+bd4NsmU3VGuUrFoPn6F4K7UBMcSzEsaVGR2/e11NmBTMN7
	cJuAoOzH0bgduYEjFr3iNwDexKU313x/tlwkAZ8g6cBKb1GEjTsDxZaxrthE851+vuI93nMA607
	NKjcy5hFj+L4zb60Agye6J0pb2e+yqnaP3bFv83vtFusO7dlSgMYuodRw+i+yhUhUFAHQpBgy+A
	OOT4YM4l8Vt4iwO9uqsUlRWrlh7Cw4z4WsS93tyO4xknXVfrWep5I/ctwFGpUXEppwrzCumG8lG
	Q2BK/d5K3THPwZP/m4kYbLFmJXdpNJvsEbHHYTJjfNTTX37tF2mhjztCs177uKz3sfLqt0rM0qf
	dZhh+SRHB+KgsDsn+tW6tovqvzBPBIYuvkQBlYyLjzvQV0gqdKGgeJSTA=
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr166518175e9.31.1798130766477;
        Thu, 24 Dec 2026 08:46:06 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:06 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Thu, 24 Dec 2026 17:44:32 +0100
Message-ID: <20261224164554.970498-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Document the Qualcomm CPRv4 voltage controller and APSS power domain.
Describe the IPQ8074 calibration fuses, including the speed bin and fusing
revision, and the APCS array power mux control. Describe the optional TCSR
register that reports the firmware-selected CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- List clocks before interrupts in the example.

Changes in v3
- Set #power-domain-cells to zero for the single APSS domain.
- List clocks before interrupts in the schema and group the
  Qualcomm-specific properties at the end.

Changes in v2
- Document the speed bin and fusing revision cells and the optional
  qcom,cpr-mode register in TCSR.

v3 https://lore.kernel.org/r/20261223203117.1652562-2-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-2-robimarko@gmail.com

 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..25bc1102c330
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/avs/qcom,cpr4.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Core Power Reduction v4 (CPRv4) voltage controller
+
+description:
+  Qualcomm CPRv4 controllers measure ring oscillators in a voltage domain
+  and adjust the supply within limits derived from SoC fuses. The IPQ8074
+  APSS controller provides one power domain for CPU performance states.
+
+maintainers:
+  - Robert Marko <robimarko@gmail.com>
+
+properties:
+  compatible:
+    const: qcom,ipq8074-cpr4
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply: true
+
+  '#power-domain-cells':
+    const: 0
+
+  operating-points-v2: true
+
+  nvmem-cells:
+    items:
+      - description: Fuse corner 1 ring oscillator
+      - description: Fuse corner 1 initial voltage
+      - description: Fuse corner 1 target quotient
+      - description: Fuse corner 2 ring oscillator
+      - description: Fuse corner 2 initial voltage
+      - description: Fuse corner 2 target quotient
+      - description: Fuse corner 2 quotient offset
+      - description: Fuse corner 3 ring oscillator
+      - description: Fuse corner 3 initial voltage
+      - description: Fuse corner 3 target quotient
+      - description: Fuse corner 3 quotient offset
+      - description: Fuse corner 4 ring oscillator
+      - description: Fuse corner 4 initial voltage
+      - description: Fuse corner 4 target quotient
+      - description: Fuse corner 4 quotient offset
+      - description: CPU speed bin
+      - description: CPR fusing revision
+
+  nvmem-cell-names:
+    items:
+      - const: cpr0_ring_osc1
+      - const: cpr0_init_voltage1
+      - const: cpr0_quotient1
+      - const: cpr0_ring_osc2
+      - const: cpr0_init_voltage2
+      - const: cpr0_quotient2
+      - const: cpr0_quotient_offset2
+      - const: cpr0_ring_osc3
+      - const: cpr0_init_voltage3
+      - const: cpr0_quotient3
+      - const: cpr0_quotient_offset3
+      - const: cpr0_ring_osc4
+      - const: cpr0_init_voltage4
+      - const: cpr0_quotient4
+      - const: cpr0_quotient_offset4
+      - const: speedbin
+      - const: fusing-revision
+
+  qcom,apm-ctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: APCS global block containing the APSS array power mux
+
+  qcom,cpr-mode:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the TCSR block
+          - description: offset of the register with the CPR mode
+    description:
+      Register in which the boot firmware leaves the CPR mode of each
+      controller. The APSS mode is stored in bits 9:8. Mode 1
+      disables CPR (reference voltages, open loop), mode 2
+      selects open loop on the fused voltages, 3 closed loop; 0 leaves the
+      choice to the operating system.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - vdd-supply
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
+  - qcom,apm-ctrl
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    power-controller@b018000 {
+        compatible = "qcom,ipq8074-cpr4";
+        reg = <0x0b018000 0x4000>;
+        clocks = <&xo>;
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        vdd-supply = <&s3>;
+        #power-domain-cells = <0>;
+        operating-points-v2 = <&cpr_opp_table>;
+        nvmem-cells = <&cpr_efuse_ro_sel0>,
+                      <&cpr_efuse_init_voltage0>,
+                      <&cpr_efuse_quot0>,
+                      <&cpr_efuse_ro_sel1>,
+                      <&cpr_efuse_init_voltage1>,
+                      <&cpr_efuse_quot1>,
+                      <&cpr_efuse_quot1_offset>,
+                      <&cpr_efuse_ro_sel2>,
+                      <&cpr_efuse_init_voltage2>,
+                      <&cpr_efuse_quot2>,
+                      <&cpr_efuse_quot2_offset>,
+                      <&cpr_efuse_ro_sel3>,
+                      <&cpr_efuse_init_voltage3>,
+                      <&cpr_efuse_quot3>,
+                      <&cpr_efuse_quot3_offset>,
+                      <&cpr_efuse_speedbin>,
+                      <&cpr_efuse_revision>;
+        nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+                           "cpr0_quotient1", "cpr0_ring_osc2",
+                           "cpr0_init_voltage2", "cpr0_quotient2",
+                           "cpr0_quotient_offset2", "cpr0_ring_osc3",
+                           "cpr0_init_voltage3", "cpr0_quotient3",
+                           "cpr0_quotient_offset3", "cpr0_ring_osc4",
+                           "cpr0_init_voltage4", "cpr0_quotient4",
+                           "cpr0_quotient_offset4", "speedbin",
+                           "fusing-revision";
+        qcom,apm-ctrl = <&apcs_glb>;
+        qcom,cpr-mode = <&tcsr 0x6008>;
+    };
-- 
2.56.1

