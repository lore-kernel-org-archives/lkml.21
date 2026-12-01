Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160947;
	b=hD/Ce6bvep5S9+W+AkyOAITDr6IrZl0qGn5N1EdqP9qzvI3o4H7rzX5Gmq5k+l3VLvrd
	 z9n0UvHelsLM4ue8ue3IbRIuct90pAnk824vBbhkDedfl4nGsaidhjH8hPvVtVd6aXUVA
	 rI19d+Hn+X7ht9KK0Tgs3Eg3MqpbMglHgK+MG773Vf8BLIwk87OMdi9otxe0ikLeG8+49
	 CJ7OIxMasM18dGSTTz7KKMIXgjhXo9JYt0AfUg6G5y9bIb6uOByMv+GgUxeeybVw/bIMC
	 kTcSfSHHCbAxeEAW+KsKmGi2fJaKD1mCzs3QLT/Hd5WkHekAw+AImrSOYWrHlSGS3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVbjVJgB+zhRgdY3Jr2dYS1pmsNznW01/MKc26bWNGs=;
	b=OJS752oYsdTQFLJU8DpWZCqfz0rZ5fk5hHfdDdwU2gcFXszhnRdrtFF8xj+OLJsyXiyL
	 C9Yl5vTS316ZKeHAOsCeka/OMviEyfVUzFca3byXppwpKNvEaPRC0j+sQCFS8Wcwy1x0E
	 bbBtJ2HHRa+QohZGR5CTwXd599IpAQrhsCGK+u3TU2XOHhkSJDUfWmt0uU42YzJZDhiFc
	 88BBasm+qJUbMUVpEDtc7DIOVhtQnjVQPId7L50Zy0x5NjtT7kvUb0t/3r+Id6yiZiIZ3
	 mrZ/qwuZbvrS4nsgNWrRGaWvytW7KXHJVa2LgxjB/TWK8PFOrvX4agPKj01RtRIia2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0FPRoUK;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB26606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0FPRoUK
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso109163305e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160946; x=1796765746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVbjVJgB+zhRgdY3Jr2dYS1pmsNznW01/MKc26bWNGs=;
        b=v0FPRoUKzyXEa7hp7ZjHsUH92gBafcS0dGgYeQbfOiSrs19F9n4braS13dQE386Dm5
         4PUmPFLmK1KADKm5VGM3ILf2OUIRVDy7ivubcfGBGlFHMDa/6r+x+0ZVbJ52IUezwbe2
         ZIxv9v1dD6OCp+32If0FE6BYRRI4i73zLk5sLYVjIGUV2VTSYg8kLf7wCdp1neZvlb6M
         IzUlu77iG4aO+FlqQUAjyUM1c9f7OLGbJTMS+uRer89eQiwBCptQuZrcPsROUHPSGMfQ
         GqZkk7eL/Gdv/2eqnZYBSe6jKZJYwhiNHbYak+jWFofwei7uu4vP06oV6TcdNX6tgMt1
         IvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160946; x=1796765746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVbjVJgB+zhRgdY3Jr2dYS1pmsNznW01/MKc26bWNGs=;
        b=kCTal1QPRI5KKxyF+DTn9uQMvk9yo2s0EuvFG5Fl6+isdPPDFckuO4JgxMSzivVx49
         d+vKu9fS8NpMTFQ2C5xTq63GhJo9euGZ9Gfvh7kMckL0nwoIpxBh0SLhW40HFEaIJgO8
         1KVYwTSacSt9p3lxJ9r3VauHwZsLMkDKjRBIYo+mAmC5IqT9nHiRnN+VIIFo92qNKIT4
         xEVBSB4E2Rxru4iJ/SQDC9AIj22BATSjQmeRNznx3xjD+smXV1V9RU4Vm22ao/hspckq
         PxlfSPAhfjJNT5+TQRyigy0HgNaKr3NytRWzbtUUm9xkmPiLz412oWPHmjbKMqPd//fg
         I5Bw==
X-Forwarded-Encrypted: i=1; AL+hErG9A5fTG5oqypWJx+xT3kJR+QHE4r94N0Ffb5ZRcSKoUKwTHg4mVdwWszQWzrpOWrTbJVXxdWkmF5fhykM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9VMpGfzkoZAeQFnDJP+x8wyYNPK1/DR1ROmnkErclXqLTyPum
	pYc9uVlvsmqeUIXAi19tQjXC2/eB6we+QhKQYD46rG2g2xVHeo4BxZxt
X-Gm-Gg: AZFdTZdMWqcuYvE+85QhSYTPfOLjC2fZHRT37lPiB3p+zgSgg+l+Z+sBwMhYDRnXNDk
	I+F/AueGhXDAt0ElBiDS93gdhRyZ6MuGG3n09BBPQ57eo0DNJ0dXGqhthr0gt7cAgrBN436QN/E
	7BRXKhmEW1K4BmF81+WcwR0Jgdpq5254yu1iY0ietXuRNV3yEa+62KWnkKRXP3LkjSXTcB2CJqW
	9eNvbWjTeoSQyypZmZQsKvQqm/pqAZ85B5vfatdWGmA+8VEPthKcGSF4sz2ylZiwdL4T/gqghgr
	zSZp1eszlP7i/4IiGfmYUyffV85bWvw4iA1gRu91KeRxUTtty1Foy2A+wsdV9vpAmZM+QssCSM6
	PaxFy4XxNH40DhjxeuwfNMS91yXssxaC98Y7gKdmL4IrYoYhGUUwWj9ljGKbIkhe7icDzxr9+bc
	z5L+h6BnvTxqzTlvmi5Zy+ern0ozaYnGnAMTSxCN2E5CfUljmvbgdAvMk8qotOWnLP3A9DHxmRw
	yxRUJF40WgFtZd3mQfDcyIVgoi/ShcCpfZgmkF6ziIpUrG7HmrvyE4a2FzYD17vyAP056AKmted
	wsSfeEsuMCLCyd2wTbeiiPHcDYjyH1Bx1ct2+m5HcflKfs6PEbmyMGjSoTKtLYkwixw+G+vHoEd
	ZVU2ApfUuZP9A1Q5cHhUjHdltoCDfl7pX+tbFk5M5RThk1+IqrMFt/LEG7TSsLgniLvf2MteT2x
	VprrR5n7LlKLMFc2WoTSkhUck3KjONlm5u
X-Received: by 2002:a05:600c:64c9:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bb88804d1cmr804323775e9.5.1796160945870;
        Tue, 01 Dec 2026 13:35:45 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:45 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Tue,  1 Dec 2026 22:34:14 +0100
Message-ID: <20261201213534.343361-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
Describe the fuse cells and APCS array power mux control used on IPQ8074.
The binding can be extended for other SoCs using CPRv4.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 .../bindings/power/avs/qcom,cpr4.yaml         | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..c8f4c54e8020
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
@@ -0,0 +1,127 @@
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
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  vdd-supply: true
+
+  qcom,apm-ctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: APCS global block containing the APSS array power mux
+
+  '#power-domain-cells':
+    const: 1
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
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - vdd-supply
+  - qcom,apm-ctrl
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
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
+        qcom,apm-ctrl = <&apcs_glb>;
+        #power-domain-cells = <1>;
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
+                      <&cpr_efuse_quot3_offset>;
+        nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+                           "cpr0_quotient1", "cpr0_ring_osc2",
+                           "cpr0_init_voltage2", "cpr0_quotient2",
+                           "cpr0_quotient_offset2", "cpr0_ring_osc3",
+                           "cpr0_init_voltage3", "cpr0_quotient3",
+                           "cpr0_quotient_offset3", "cpr0_ring_osc4",
+                           "cpr0_init_voltage4", "cpr0_quotient4",
+                           "cpr0_quotient_offset4";
+    };
-- 
2.56.1

