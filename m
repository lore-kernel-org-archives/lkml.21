Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988047;
	b=LNIOGEhFXCl+A1jEYSNM+ILH5e3RwXZN8DEOxaAwSNx2TEWehvU6M3aJQjJ/B4/xF8O7
	 Ax+ReHTvzRTG9F45Ol8u5lXDHhwdpKDaawC4btnDIJz/berN04SZmtEHNJQjAaZWFAI2K
	 niinLKEULpN+xemJtIjTTR2QxtAAECuc/Vn1j840BQv+xzUHrRGmUzFxxrDcDSeB+HiBF
	 BU6qrezwhPoLrhet8jCS2o+3KziFp5MXcUWEBEeZCQ9RbM5SFuH6MtYysRr/ufaiccwrL
	 rIy4zN+Ktcc5ZnN6BhpahZqJpD0eonfzYdUGInuciVTxDMDlyNZmLOexzhwI9IGFfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
	b=1lDuMSgqIFBomHwBVD3xnsLjdG+ZFYugW6feGfH/wyDEuMXXoxRuT0FL0H1UihAmhlQ+
	 2Wpvhl8Xz8Z7a06taaHbvltlel6GidTGblmQksVZzwVA/IJ3g6tIA2e9Lxw9FToQ7ouI1
	 ZCqGVvU80VzzpTzl67/8X5aO+QfuBmxBj1hkdPpknyP9wJnMvsW84ZO6kgXYbzfAn8C1k
	 g+kELO4uB0X2u74JISGYdq8dcRs5Sj1KUhgOiEUmNez30cyGccRUqKWS7L0kclkh3l3su
	 LNhXp55Y+R8EeR2Yd2ecndRGd3gOedM3BWddPxnc498sKM9f5bTCLF2t7NYjfKKFaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mk5x+EMG;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04D4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mk5x+EMG
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so213083766b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797988045; x=1798592845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=mk5x+EMGbWs5sXIFv0mCBLzHZSzOIHzkE1NCPF/6M0OjMW3M8y8SpCJfAcfQxECiqs
         KsOHaHhuZ1ekaDLL8cfattoaFH22siOa/zTy9bLj3XHdPjMHQaWsI5h0FninM1l2a6jC
         n/9okbfcWSqJvwbN7HUtntLz9JU2V6Oq84DWeSdzo+yIRyofg7usa1sl30t1t0/QbeuE
         dXMorYprjqbb9o9S0mfVV/f/VvmvaWmGPREFjhALde3Zsf1uL8WdG2gEGnNFcWS+rkBN
         BApqbf19IpMoDdZVeHGDPLBv+txueoCtcJ40H+LOULQkC8S8I8b9DbnMuS2P2OGiM9kJ
         G13A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988045; x=1798592845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=PPG8voTLE/LvyeBjO2KdJhn4lHoaCjfgAaz6qHJXcSPKDrokIU7mCH6/z4BEcuK+4i
         M6RGzLtQXTP8Cdluz8zSwkXleSEK1fX11yWNcQ/JQuZcbKd/ObYnOZ/2oQtkXk/8M9Rn
         RXOfoeR6zO/v1LBqGJYpf8Hl+MPwswdz/VpwFj7E1EjmSL6MvFLJEto/b2k4DW+1WZ4/
         qEkCgmm9u9rp2zC8OzXDj60YguZ6+QbizDPtY0fr7Noz8zooOGzeKi1j9ZkNheBvv0zG
         YBXZY1THv7Zdx2HW2jxRP27Yz0LWLlwGK/UP6lcSd6cYaqjcO5f4fTjg8pLw+tAYDVjh
         nA1Q==
X-Forwarded-Encrypted: i=1; AL+hErEFVcegZSvyyt+vslkpFuBm81UvREu5zJofazlgRDT9cU6da2pYCIxUIqcV1jU+JSOmbcRkbuYh99PRSVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3+SKzJBFrAurmlhM45t5UFN7P3yRTHqgoDT3rXzEk53bW141M
	UpA6zbpXO4B1tmcqtB494QvRN+o6XNu59EUJ4zvAqfv6/7iiMSuhB8xTAsC+l1jYRQ==
X-Gm-Gg: AZFdTZeZbfZMy71cfogM58TZxgwanleMtYeyMkD3zmDk0iyz3mWr5Ugvk9HrmGh1mYY
	bi9B3sFcD3FPKwNhtR376+x0X0qOB4MqoPIFbHf/wtkhU+z76saI3y6iG+Ya1J1YZ1WHz+TQ90E
	9nWqYfdvpB/cV5s2JW5dOOa5zF23KXH5tSsjEZr3ZL10JYoclv5EWd7KGv7YmQo98qK6+xhtGWd
	sVaPSTgzxaZOgimXjHHSeBDyT2YNi2l9xJ2kFNvOBkOxWb0eE5mKjEpreg8L6PBrfsW/wsJLYAM
	l5ZVEQmhRRjyPFUnsDMG7gN3ttEvZuVt5WAlEsGONROTdt4k2YS9TbDKulUu6tju/44QITl66aY
	GNZjb+ZtO/rnNtUJtF2MFh7BUIkUMDF33NtyWfhUTQDP9ypBLSfDSv8PtNwRgNkdqyxFTPXnvKH
	u/jsUDWyH3GkdlIPrAkxO2vWbSBdWuQwk0z+e3eDuHTX1qgZ/YhJIMR6k/x2lHKIwIn2WBagt36
	8oo7kpItWTTkwg2pZv0fOlmEezbYyckohyMBudD68qdpHXZkLMWbhJItlMg+Vyl/ciDs4eoM48o
	gcvGMOi/iMyqP2hY5gLTCwqOkAxn6GI8ukKnK0dVs8rDh6ubbMMLVwaDByJrNhriekss+A0w3ru
	TltE5eRdI7WBdJi3DTNXwff2YAxft4s4k/+/hV6s/B4WInX9JMuuiw/u72X4P7kfbWcl2ss8/CT
	KkJxt/Na4TCUETqg4yt9yg7icq4/I1AP8nXe+S2e/sjVamKEoyro8zvx4HA6eC4Gzb00fyfPzoP
	V8poMjY+RPXX7gJvQOotgZTx4gs3TVN+BCqkZD9QYp9sYaAKBUJQLGi3pq2o4dkMitotDp2IgRp
	iyh5SpseOs7V/NvJ1R8PVqrrUGMOR8++J3if6xUv3PJV8+h4vw0c8t8=
X-Received: by 2002:a17:907:94d1:b0:c59:8903:41e6 with SMTP id a640c23a62f3a-c59ea949ec3mr245680666b.41.1797988039177;
        Tue, 22 Dec 2026 17:07:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm290722066b.1.2026.12.22.17.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:07:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexandru Gagniuc <mr.nuke.me@gmail.com>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:07:15 +0100
Message-ID: <20261223010715.2061076-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

From: Alexandru Gagniuc <mr.nuke.me@gmail.com>

Convert the QCS404 and IPQ WCSS Peripheral Image Loader bindings to DT
schema. The text bindings incorrectly implied that IPQ8074 needs only
one qcom,smem-states entry. This is only true for QCS404. IPQ8074
requires both "stop" and "shutdown".

Signed-off-by: Alexandru Gagniuc <mr.nuke.me@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
[julius: require the resets like the text binding, accept the single
 smem state of QCS404, drop the sentence about an example]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I resend this for Alexandru, who agreed to it. It was 2/9 of his IPQ9574
series, applied in July and dropped again. The failure that Rob reported
came from the example in 4/9, which uses clock IDs that 3/9 adds, and 3/9
was not applied. This patch passes dt_binding_check on its own.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Require the resets, as the text binding does. The driver does not probe
  without them.
- Allow a single smem state. "maxItems: 2" alone also sets the minimum to
  2, which rejects every QCS404 node.
- Drop the sentence about an example that a later patch adds.

v2: https://lore.kernel.org/r/20260109043352.3072933-3-mr.nuke.me@gmail.com
v1: https://lore.kernel.org/r/20251219043425.888585-1-mr.nuke.me@gmail.com

 .../remoteproc/qcom,ipq8074-wcss-pil.yaml     | 161 ++++++++++++++++++
 .../bindings/remoteproc/qcom,q6v5.txt         | 102 -----------
 2 files changed, 161 insertions(+), 102 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
 delete mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
new file mode 100644
index 0000000000000..87073a599aa45
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
@@ -0,0 +1,161 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/qcom,ipq8074-wcss-pil.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ WCSS Peripheral Image Loader
+
+maintainers:
+  - Bjorn Andersson <andersson@kernel.org>
+  - Alexandru Gagniuc <mr.nuke.me@gmail.com>
+
+description:
+  The IPQ WCSS peripheral image loader is used to load firmware on the Qualcomm
+  Q6 processor that exposes WiFi-6 devices to the OS via the AHB bus. It is
+  generally used by ath11k to start up the wireless firmware.
+
+properties:
+  compatible:
+    enum:
+      - qcom,ipq8074-wcss-pil
+      - qcom,qcs404-wcss-pil
+
+  reg:
+    maxItems: 2
+
+  reg-names:
+    items:
+      - const: qdsp6
+      - const: rmb
+
+  interrupts:
+    maxItems: 5
+
+  interrupt-names:
+    items:
+      - const: wdog
+      - const: fatal
+      - const: ready
+      - const: handover
+      - const: stop-ack
+
+  resets:
+    maxItems: 3
+
+  reset-names:
+    items:
+      - const: wcss_aon_reset
+      - const: wcss_reset
+      - const: wcss_q6_reset
+
+  clocks:
+    maxItems: 10
+
+  clock-names:
+    maxItems: 10
+
+  cx-supply:
+    description:
+      reference to the regulators used for the booting of the Hexagon core
+
+  memory-region:
+    maxItems: 1
+
+  qcom,halt-regs:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      A phandle reference to a syscon representing TCSR followed by the three
+      offsets within syscon for q6, wcss and nc halt registers.
+    items:
+      - items:
+          - description: phandle to TCSR_MUTEX registers
+          - description: offset to the Q6 halt register
+          - description: offset to the wcss halt register
+          - description: offset to the nc halt register
+
+  qcom,smem-states:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 2
+    description: States used by the AP to signal the remote processor
+
+  qcom,smem-state-names:
+    minItems: 1
+    maxItems: 2
+    description:
+      Names of the states used by the AP to signal the remote processor
+
+  glink-edge:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description:
+      Qualcomm G-Link subnode which represents communication edge, channels
+      and devices related to the Modem.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts-extended
+  - interrupt-names
+  - resets
+  - reset-names
+  - memory-region
+  - qcom,halt-regs
+  - qcom,smem-states
+  - qcom,smem-state-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,ipq8074-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          items:
+            - description: Shutdown Q6
+            - description: Stop Q6
+        qcom,smem-state-names:
+          items:
+            - const: shutdown
+            - const: stop
+        clock-names: false
+        clocks: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs404-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          maxItems: 1
+        qcom,smem-state-names:
+          items:
+            - const: stop
+        clocks:
+          minItems: 10
+          maxItems: 10
+        clock-names:
+          items:
+            - const: xo
+            - const: gcc_abhs_cbcr
+            - const: gcc_axim_cbcr
+            - const: lcc_ahbfabric_cbc
+            - const: tcsr_lcc_cbc
+            - const: lcc_abhs_cbc
+            - const: lcc_tcm_slave_cbc
+            - const: lcc_abhm_cbc
+            - const: lcc_axim_cbc
+            - const: lcc_bcr_sleep
+      required:
+        - clocks
+        - clock-names
+        - cx-supply
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt b/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
deleted file mode 100644
index 573a88b606773..0000000000000
--- a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
+++ /dev/null
@@ -1,102 +0,0 @@
-Qualcomm Hexagon Peripheral Image Loader
-
-This document defines the binding for a component that loads and boots firmware
-on the Qualcomm Hexagon core.
-
-- compatible:
-	Usage: required
-	Value type: <string>
-	Definition: must be one of:
-		    "qcom,ipq8074-wcss-pil"
-		    "qcom,qcs404-wcss-pil"
-
-- reg:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: must specify the base address and size of the qdsp6 and
-		    rmb register blocks
-
-- reg-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "q6dsp" and "rmb"
-
-- interrupts-extended:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: reference to the interrupts that match interrupt-names
-
-- interrupt-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wdog", "fatal", "ready", "handover", "stop-ack"
-
-- clocks:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the clocks that match clock-names
-
-- clock-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: The clocks needed depend on the compatible string:
-	qcom,ipq8074-wcss-pil:
-		    no clock names required
-	qcom,qcs404-wcss-pil:
-		    must be "xo", "gcc_abhs_cbcr", "gcc_abhs_cbcr",
-		    "gcc_axim_cbcr", "lcc_ahbfabric_cbc", "tcsr_lcc_cbc",
-		    "lcc_abhs_cbc", "lcc_tcm_slave_cbc", "lcc_abhm_cbc",
-		    "lcc_axim_cbc", "lcc_bcr_sleep"
-
-- resets:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the list of 3 reset-controllers for the
-		    wcss sub-system
-
-- reset-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wcss_aon_reset", "wcss_reset", "wcss_q6_reset"
-		    for the wcss sub-system
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to wcss reserved-memory region.
-
-For the compatible string below the following supplies are required:
-  "qcom,qcs404-wcss-pil"
-- cx-supply:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the regulators to be held on behalf of the
-		    booting of the Hexagon core
-
-- qcom,smem-states:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the smem state for requesting the Hexagon to
-		    shut down
-
-- qcom,smem-state-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "stop"
-
-- qcom,halt-regs:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: a phandle reference to a syscon representing TCSR followed
-		    by the three offsets within syscon for q6, wcss and nc
-		    halt registers.
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the reserved-memory for the region
-
-The Hexagon node may also have an subnode named either "smd-edge" or
-"glink-edge" that describes the communication edge, channels and devices
-related to the Hexagon.  See ../soc/qcom/qcom,smd.yaml and
-../soc/qcom/qcom,glink.txt for details on how to describe these.

base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.53.0

