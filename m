Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057890;
	b=Qn8RgJbmRgSwjlw9QBlvHo7HeYLoZmCDDq44wMl9Rk+ROkweuqTd0UCQHaj6SzWA0f3f
	 rMibiHWt/w2nRJSDJMy0+JzFgklLHpv3RPsD2+olpidTyI1BlvT0hJ89A2siv9pgu2WaF
	 sL/OHyhyFFXOaOBdyIx4YYLLdxyphldzzXEUEBegSsutuwKF+SbVrmebvoVazQLyQcUGe
	 LdRUxEAc2slY1CnI0sDZh9883gHEHlpLoZVf6oGdIF46QEawHMWGSz7g1bZNvO2FIUp+o
	 ngI9lKILZYC7EljKm3zJgeEkxmZ0DxFyYZvR7qI7aDMo1wpiwBnkfTCQP6yS4u87Aew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TintZifC7+q3ZQIV8w70XMP7Ft1ftpZ+v/CTW0RD+WM=;
	b=hoybmI2waGoAKXLzr/zdW5k1GtRagvGVtYoljYs1K6Kf0oa1igb/XhXnO2Ydci1ysvZC
	 R7a2GzIMViTksGGcEbzQnOh3Vz0Ti/CC3e1BPJp1OQrHEoghJZncuzaGTCEkAtm/DpGX4
	 WMOQUc1iRTS5n7StVDnRpAgIxDrY3FJU9UpCJ07EpyJrsrTTzG0TzhdC9Gv7wMrcRfL9W
	 8wUAH2hoBSj5bL7nNth7ufRph/D/mK2a6m456jyx/leuCrP/kdNStNk4VPUrzq/azTnKb
	 3b/AexXrFhuVaSUGrKrqYv/hGPYnta8AYKtAnuetQ1Mvgr69y0qS0BrLeBqS++1F+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U/eH+L4u";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63108606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63108606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/eH+L4u
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1361239f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057888; x=1798662688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TintZifC7+q3ZQIV8w70XMP7Ft1ftpZ+v/CTW0RD+WM=;
        b=U/eH+L4uJfOw7eJmdnPZhP7jwWrOZ1soo5mEzRfV4Zu3FUHvsC6oGo5iyaQUDQARDY
         kkkCCk3R7LQe5sGSQsEjIhM4ffSPk/D6hoe3vTw1jtXxe0IN6dxtRzMX3aoH/rEhBvJB
         tcwRVyTBwp3C2XbohFN2MycZgsnDYMOTTaZVvNtgivzPFG2xFgoAf10UKmKbl94CmzTu
         HJqpHq1ac6qKKNmM3UrYcAOPui/VwDC58fnN2yWnYJFlm9sFUldR5rTGIhVlxf20vG40
         go8Y129I7jB7XWQWpzMyITCbrAp6fqxxtTpvCwOZGx91hI4bQQkbapuM29dCeqdISIVd
         YZ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057888; x=1798662688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TintZifC7+q3ZQIV8w70XMP7Ft1ftpZ+v/CTW0RD+WM=;
        b=QN/z8tkPk0xcci+T0VwQqWUd1dkyT70xwgRLRIxOg5ZXVMRGboI4dJySYsINzJlTg0
         3/PeU6eh4sRVTQl9dY95jcAO9j9pvKkNJIt5eWY1Yxkb1yeOSnpz5ZS/3xUwoeCWmu+N
         ZypncK+E9g6nSSOniJX1bFeISpIPdTdoYiTuzaK2k1014Ev6H+1KhPj7K17f9VYTUjlP
         ZAfX4jt0CDwBvaaOKYPGd0vlNSC/fZSgHE0/AEjCudAmCnX4mJmePfUeZ5W7u+WtmlDA
         DEH2oEFKHM/gDx5fxJFPLPMIEtMx+/B7WlkGOX2GkTzcT/ILweqmRfNzn2B5aa1yzR7I
         9pFA==
X-Forwarded-Encrypted: i=1; AL+hErGT3hBnbPkLQrcEHLmNyCmRiOIkBgqENpiYXXz4RokZLDZCT4KENZkNkcDSVQxQmHuIrJphD+jlPxrl27A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbo9QfDTR+1glZPOinFCtzcLcKL/1v7vnHVr/zt3Mkv/sABTwg
	nzC9fO5oaZhuq+uqbA+UCmHX/YRjH+Ul8xeLAM8aalfKvfJNByLr2NkZ
X-Gm-Gg: AZFdTZctSFAZyY7J89w+pFFIsXS1D+Dyf8SySejBjtu+42h57SHNWPdS3ahJhjPLDV5
	slZLA5vZUstdEeCVXg86t/DBHonR72iKltfOdAQSD8LITyLp+cbHbgWeJywhkjpYPcqak1F2bIH
	0FD1Ej7wCvq8EMpWwcKt+kBx4VDwu6ihHMSP3C9+vwtWpq9Rxr1cGvcUeXftfhbgw0FpXhZEy1Y
	VKOE35F7pw31nN7aBLD4B/jlx07l6RYDNqBiuBKyexthHqmCN14PgaMJlhTYY3GtF+6Rtzgpo1X
	lXjsCjMsRvkjcfIhuJPqzazdlfeeUl4iSKXSU1FQhrbTk3w4MksYsb2eVVwKx89K5pqAr+feaTi
	M2QfWJmGYrUl/5sgstPR9tmy+B/5ss65oMJ3wqXlN2M0lK1AfP64CUJZY2NA3a00DK/bhI6KOhB
	t51dYVFcCmXKToRCKSW0kQ3Ie+rYOiyfxuZjrDNUnhFzB7bUh+G9L794527q2GTptDzbiAMxsdT
	btzEiclhD40vnzxpI7t3oDWqGOpyenXYXSFeXNxqTzbB/xdTXFu4fVar/OntxHHA5jX7WTyJruk
	rPVY89Q9rxLQFu9cUOqSs25hj6H4PvAjpj4BYQwUexxnoS65OrZ4nRHtEi43gk0jKlr3Nac81AG
	aBciFRSMmpoc8vdMp3UlX91zY0ztqWBZcmffZNBZjH779KwN07vZVFOp2qgn2tVXNcuJydB8WTU
	FpmMMfS6SShHsp1UNYh8t8b8VOyrrOpfri4OEI3U4GBmLMH/G4eS4PC9A=
X-Received: by 2002:a05:6000:4283:b0:487:b50:101c with SMTP id ffacd0b85a97d-4effb796fa9mr11034903f8f.5.1798057887563;
        Wed, 23 Dec 2026 12:31:27 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:26 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Wed, 23 Dec 2026 21:29:52 +0100
Message-ID: <20261223203117.1652562-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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
 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..c29fa36755cc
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
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&xo>;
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

