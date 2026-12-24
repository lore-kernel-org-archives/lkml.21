Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087615;
	b=Ou+fH3bNV4yIgUiLrRlJAHj+zIYykH8XqYK7j6v1PLKkR8DWFD2jIZ9H5pKlTJv2M9HU
	 hxmzg5GRJ+3BEMpoHTsu0JyfdzdnD48weCWNhy1MBzIoNGLSUKJgpY+Gxrte+MfYHMsPO
	 5SNTULMWiy0lHYKEcFdDHo2PAFZaCRHH7bybFypeZ+oaOL8wvDnK5En12nezE1kCI5hE4
	 jPOy3vH3vci9+YlJfLdO69rb727Ky9HCpXp57yV+1ko03YgpFalMaL2cVRxZIW9d4s1r+
	 qqBcjxgkvRXub6+lBEUyfI0nA2NAauZ+0dr7jgjTILiP2cYsO/aD7ERiyPuYK3/TV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
	b=owQXD/aprFbZKd+0GeLzkYAPZC8pg/KyMx629oYodl3tF/gPF2KTziE6aKMfWWTmH+t2
	 kXoMQMkW1voj1HFnm+ZFu3l6bGNlCbUWQMIoLpMLAZLbhS5THAZPwNNPIJamuS5+e+6ub
	 4WG3TNPMgYm7a7kyy3RnP4jIsXeShb/M8moeytlJ9qA/VuqbnGby96Pb7Y+IDNw05jkNg
	 2BmkYoCKOB+6NqNy0sklHH3Nc8g8DR6hw/ew5QMDarUg9ASZX3evLNzP/VMittz6SU+OB
	 XWkQ0JAxMGvONXOp046tBzlBj6P4kHa/GrUsSTxtR/dU4VhzRAOfiMIviraTgp8xpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMdQyLRj;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D04E606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D04E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMdQyLRj
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so903165eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087613; x=1798692413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
        b=FMdQyLRjoIR4/Z6/6swRWXZ7gdU8j0U2WWh3bNsi1pnd2CTIVr2dHWQ8v4gJlMS2Ji
         eY/Bld7HHIaQ4FxTZzMW4VDU+V8TpHhBvyu8Mo25G3RAwK/vZ+5N4ps25vYfGFsAR93R
         wyOQgIEnddHTyIkqALd3P4GrtbBbMTXh0WyI3jIpt8G618+04ZPbKB4HVx9b4+Be3VM5
         tkPpGYbKcR+ryHE/rXUQI4nBGDzGk+ClCnHS7SnCqNXeoM1jj40mnQQrklPfE0D0ga4B
         z5J/X3UhHQ7LW2EkO5bezmhaeINs+imZcaY2KxIzCUYJ2/GukaAROzlffMIsb7hWf8+Z
         txRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087613; x=1798692413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
        b=Rttlv+n3Ou/hQd89reasxRLL0fKq0HaMJQgYg2FhRTBS1c7DyBCcBtrhl7ST0icy+Z
         L7GLfpHWfhHQq4PxQZOxEAVGCYEAQEkmvFq9EDXfF02+f7ZMET1oj13BSxG1+NUYp+od
         R/Hy5DX36sPxrymlGl9FDo1I8KdM19elGIpJdcV5bYNntp8DdmBDSCvb+u3qRAOe7BUX
         0DtfP1ND0MHJiPEU0a8yL3xGwZRZExqsVSBLw4/E2TlTEZYbwRvZiB9jj8j9fHVOFdyM
         UCFYMa8jXrmjt/eD1hTUC3Jjyeh57ytlyz96W5TFyICyJzkk+tY+8VTfYsuE1UKUnB89
         qKmQ==
X-Forwarded-Encrypted: i=1; AL+hErERFZ55ALQmfsSOtpaC9rC0XkW6F8RKtndlR/PbPpk/l8nXSGyVG6+4/KD7MrYn+AqIQwJuxF7998xOAXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuGFEY7IPTabVgN5hgT8fTrtBK+Ec4LY0ct5UIfGVAns35ruLv
	O19PJsSbFsojo1HSESio8tv0ANkf4Ro6vXnZz4Z7ezqHfh91FYHJhMve
X-Gm-Gg: AZFdTZfcps3pweC7bZexrTwfw3Q1OVcaxiRVfdl3+vNgeUNQNsp3xmUFsXP+OQoOPoq
	/ASlZsHCdH7KhC3hhWSgLIdYc0tpnTAGcyLKEx/+tKqkUQK/XzyclBlfmEXo/qdtcLgCH15wVaL
	X0zTFz/MG7Ooh4ut9dU9S3ZZDV0MeRZ8j2661gfag4/8Y7E4q05R9rd984GZlQw8I6uSHmwPbS0
	mo8SLnQTOs+xtavbgnH9nT+Hi6aDTYKp01NigJ6QIa59v/dpqHTZ1ix9LSZ/JVZMWy7DhEoHBXB
	nwSNZWRCmp+WfD8/BDZxOVhq3J3wt+Yrtm9Ve1VCaPhhOtv0dH82eVhgGG1E1ieA2a2wfXpPBJc
	Lfqwz6Itqziq7Prz9ZtcaQw3iPGJk/TVnphDzQa7wYesIHfh0nh8XjgXu6UlVonmGtuo7ctDyat
	BxKsvIpsWanEEZbNlIVWPX0DXY4anxWBozoXjsn8oxxA5+OLTnGCmr5m4+7i93DNS7sDd0b16pQ
	r1VdetdtsBf9yxfQ0XGl4ACGacBo7NFh6uO1csBB2qKj0hN/uKG0SyO+3lOy0uq6FA2JtNtuotO
	J529UwPNgnFglWIPrl8ri6ShZYWjFDL3BNcYx6s6EnReZBqptix+fIiErg==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr10009134eec.8.1798087613161;
        Wed, 23 Dec 2026 20:46:53 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm22867004eec.15.2026.12.23.20.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:46:52 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rahul Bedarkar <rahulbedarkar89@gmail.com>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Date: Thu, 24 Dec 2026 10:16:34 +0530
Message-ID: <20261224044634.40757-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Convert the IMG Serial Control Bus (SCB) I2C controller bindings
from legacy text format to dt-schema (YAML).

The clock-frequency property was listed as required in the text
binding, but the driver(i2c-img-scb.c) treats it as optional and
sets to default bitrate when it is absent, so it is not
marked as required in the schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
Changes in v2:
- update property order in properties, required and example node
- add Rahul Bedarkar as maintainer (maintains Pistachio DTS, which uses this binding)
- Link to v1: https://lore.kernel.org/all/20261211122116.279507-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-img-scb.txt   | 26 --------
 .../devicetree/bindings/i2c/img,scb-i2c.yaml  | 60 +++++++++++++++++++
 2 files changed, 60 insertions(+), 26 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
 create mode 100644 Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt b/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
deleted file mode 100644
index b6461602dca5..000000000000
--- a/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
+++ /dev/null
@@ -1,26 +0,0 @@
-IMG Serial Control Bus (SCB) I2C Controller
-
-Required Properties:
-- compatible: "img,scb-i2c"
-- reg: Physical base address and length of controller registers
-- interrupts: Interrupt number used by the controller
-- clocks : Should contain a clock specifier for each entry in clock-names
-- clock-names : Should contain the following entries:
-                "scb", for the SCB core clock.
-                "sys", for the system clock.
-- clock-frequency: The I2C bus frequency in Hz
-- #address-cells: Should be <1>
-- #size-cells: Should be <0>
-
-Example:
-
-i2c@18100000 {
-	compatible = "img,scb-i2c";
-	reg = <0x18100000 0x200>;
-	interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
-	clocks = <&i2c0_clk>, <&system_clk>;
-	clock-names = "scb", "sys";
-	clock-frequency = <400000>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-};
diff --git a/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
new file mode 100644
index 000000000000..457c5cf0dacf
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/img,scb-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IMG Serial Control Bus (SCB) I2C Controller
+
+maintainers:
+  - Rahul Bedarkar <rahulbedarkar89@gmail.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: img,scb-i2c
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SCB core clock
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: scb
+      - const: sys
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/mips-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c@18100000 {
+        compatible = "img,scb-i2c";
+        reg = <0x18100000 0x200>;
+        clocks = <&i2c0_clk>, <&system_clk>;
+        clock-names = "scb", "sys";
+        clock-frequency = <400000>;
+        interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.1

