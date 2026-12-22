Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945941;
	b=x+qaf2Cj0okc909kr7kdMiZhBJrOurOK2/px83cxrKPFDhdk7qG1OfAGBh2yTrZ78Eua
	 adjbYFjdu80KbxUthFrNcAghWDCKhjlVFYOeEkvh0zFZRfVMajdanpL4oUHj7EmFknPBF
	 DoQZYbcc7wbnWgU4lakp0mLsExD2yw460Ketf9wkTgPfgsCw7da/A8OSoiiR/Ztm0X9KL
	 RuipJhvqXQ47LyPE/BrFrZav17PVC8C/+0xvO4dWJKquVr+GPFQ460IglwXbsB+Kizid5
	 Ko4KbXgvYIwT/szlzb0SmuDjCgLSvuuUxSKi3eyLEvAo0cuUpS3Sx6MPr0kbL5j60TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
	b=GcVr+5qV7sx6K1Uj8sINJmDL2L+8VoMiyVAJ97AVkG7uw3Rynj9gBzKPdEurU3ZSJarm
	 XvCKIEI1wtX6rkORmP3hjhdecd6/r9dkG6AIV0VySUkzEggJH/1WzqDBrzVLc444L/9SJ
	 46AK3wG167LE53q3wU6Y7TY7ibb9G1ubkMFOB4FNkBlisq2hVTrJ2LQOEHyc3bjFABOpj
	 QedjkWQcOh2fQ1eI0rDqUT/lV/OxBH7AsludHCs3mvkVzELRDtboD9+oZ5dnPsXjhRKpt
	 wb9GJIOv+RQlBkGshDOP2nHSkiSpqQvnLHQsgxgFixJTrjT04foThMBdzD5jKfor2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9yemus;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A31606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A31606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9yemus
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so443979a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945940; x=1798550740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=P+9yemuswJXBfAXp4jQq61hUfIWyM5QtvoT6dd9LVz8+Eu1DEkX3dHwQ5wy8aQnrlV
         mL+hKc9kg568BJ8XwkYp2KZlnWOf2/35Xk4c6LlVOHW+TfNt7JlL+siDMDeUxOSYpQxT
         ijduvpPzrIWhtM3FcfsFPLSzW8D2R+U9DgNCbTHMxvxqRU04V2jQgeScGGP9mTvcVRih
         7qsicW8XgMemg9QnZ8b+a/Uf62KRpB9cR1KOETA4uF2i+7pXd41LSDDgffjHj5RulObT
         wcEoggb+7nqc0mivnCwRoVvJP0p15hdv/Kk1i1yfRbTNuj0a4MvvymDIV787yZP1X1WK
         1A/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945940; x=1798550740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=pUOGhH+6aaW6yE5OAs4NMICkOalKcyc2CKu1h/PUr3/1DVmsB7j7bM1I/mcvGKjKQQ
         a2/diSjSPOr7CwSk8fUf+z07AteG8gQb/k6F67eI4X3zFqUcqbcaI6YyNfzx/5YPZlwK
         i1UN8AXp7xgUqsAOCDqUjdkm4O9F5RDuLdGXRx5qr5AZuluDD7V1efREExva1fETp45B
         hRfWHG8EuHlACpRJy3abEsXvqO7oZD5G0ATP1RRBjT8kVXnAoXB9W+JR626GJHXnjtbV
         mRHvmbDRvT2EGFiwZ2B9FP45Jigi+i9zLHH8HfbhR205y0gs4zptYun5FK4eZLi8yBVi
         BupA==
X-Forwarded-Encrypted: i=1; AL+hErH/eCQuGUALFZx9Pa/87RhE4UW4VGIRa6H1j3Ok0LClCHQk2Us6q9odioJKcEyOLwthqdKcoOCooxJMtH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBeEYn5J+oZXhtniMgBvkLVViKF82+cvDE16MOKvC9cg2jHXKS
	fhHqNoB4PTu4DguTDv+9KojtGQxM2wAI+KTqn6Jm9mUAbGa+5XnGpT4V
X-Gm-Gg: AZFdTZcqvtPwukFjUZn6yibPtcMQOWT2Q5MQZk/DueCSzfwHnKShbSfnns6XPTN/7zJ
	aDYXYgSSFaFHYFg7tYp+QU/hfJvDlWF/EIm+ORbVB0ybCecKlZ7m8b6rvVQtKGFG2Q3+CgnUPDe
	or7dgJ+AWvSPSbF/axe2YppbxEs5bsAbVJCjfcr/3d9AITxM9bzTGaThMlOH+J4PsKaCahaoiv0
	ngWg8VOhpn4340eMl3z+tJ5+s1bF8LkOarSjqpVNCJMkA+LZATelqMOkRw5OVhhD1KHmL8dmJdJ
	O66pUconlExYZdZYwxrQYqgXBMtBCnLeVEyV0ddBtVr4bjSk/Y1zHl2JWZRzaT77hmWdPzOOXyC
	GAWgaxe9DDjKoE1illzjq08+Zv0dm508A77d5cBsU35KKwk41F8T37mzqUzhdS8EBHt/cTbE7OA
	MIh/uoX/bJTe2XflcgNv9J2x96Xbf43YiSk8A6XEWQbkOSf9NMDZaLBe+u1yRNazH6fXJWGPOHF
	r16YDjrX7PV/gtjl7Uv5uwKot1fgvqfEKuqIm+9oSbS8lUZhifkXX3rqBLxi7MYAh4fbPEfnNEt
	0iiZKLnlV6/NNLvtbpexqfKeQb9loohz/1NQHLvMKD/qOrsvDmTNuBC9P6H+MbcmwbrHXTj2H8M
	FOX3Ljdg+gNvH4nQRR+DG7X89yIdr84e5v5RRLIQJL8DVN4/KHEFmZlc6x/6tQ0SWiDJKxNb+0X
	iy
X-Received: by 2002:a17:90b:1c09:b0:3b9:be5e:2bf with SMTP id 98e67ed59e1d1-3bbbb0e8995mr1835853a91.10.1797945939144;
        Tue, 22 Dec 2026 05:25:39 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:38 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lucca Fachinetti <luccafachinetti@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT schema
Date: Tue, 22 Dec 2026 21:25:05 +0800
Message-ID: <20261222132506.337248-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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

Convert the IS31FL32xx/SN32xx LED controller binding from text to DT
schema format.

The LED child nodes now reference common.yaml, the product links are
updated to the individual chip datasheets, and per-chip constraints are
added for the maximum LED channel number. The example is updated to use
color and function instead of the deprecated label property.

Co-developed-by: Lucca Fachinetti <luccafachinetti@gmail.com>
Signed-off-by: Lucca Fachinetti <luccafachinetti@gmail.com>
Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 167 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 ------
 2 files changed, 167 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
new file mode 100644
index 000000000000..79b3f73c84e1
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -0,0 +1,167 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/issi,is31fl32xx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IS31FL32xx and Si-En SN32xx LED controller
+
+maintainers:
+  - Lucca Fachinetti <luccafachinetti@gmail.com>
+  - Pavel Machek <pavel@ucw.cz>
+  - Jun Yan <jerrysteve1101@gmail.com>
+
+description: |
+  The IS31FL32xx/SN32xx family of LED drivers are I2C devices with multiple
+  constant-current channels with independent PWM control. Most variants
+  provide 256-level (8-bit) PWM control, while the IS31FL3293 provides
+  4096-level (12-bit) PWM control.
+  Each LED is represented as a sub-node of the device.
+
+  For more product information please see the links below:
+    https://www.lumissil.com/assets/pdf/core/IS31FL3206_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3216_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
+
+properties:
+  compatible:
+    enum:
+      - issi,is31fl3206
+      - issi,is31fl3216
+      - issi,is31fl3218
+      - issi,is31fl3235
+      - issi,is31fl3236
+      - issi,is31fl3293
+      - si-en,sn3216
+      - si-en,sn3218
+
+  reg:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^led@([1-9a-f]|1[0-9a-f]|2[0-4])$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description:
+          LED channel number (1..N)
+        minimum: 1
+        maximum: 36
+
+    required:
+      - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3293
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 3
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3206
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 12
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3216
+              - si-en,sn3216
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 16
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3218
+              - si-en,sn3218
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 18
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3235
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 28
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@3c {
+            compatible = "issi,is31fl3236";
+            reg = <0x3c>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            led@1 {
+                reg = <1>;
+                color = <LED_COLOR_ID_RED>;
+                function = LED_FUNCTION_STATUS;
+            };
+
+            led@5 {
+                reg = <5>;
+                color = <LED_COLOR_ID_GREEN>;
+                function = LED_FUNCTION_POWER;
+                linux,default-trigger = "default-on";
+            };
+        };
+    };
+...
+
diff --git a/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt b/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
deleted file mode 100644
index 06f85a1c6aaf..000000000000
--- a/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
+++ /dev/null
@@ -1,54 +0,0 @@
-Binding for ISSI IS31FL32xx and Si-En SN32xx LED Drivers
-
-The IS31FL32xx/SN32xx family of LED drivers are I2C devices with multiple
-constant-current channels, each with independent 256-level PWM control.
-Each LED is represented as a sub-node of the device.
-
-Required properties:
-- compatible: one of
-	issi,is31fl3236
-	issi,is31fl3235
-	issi,is31fl3218
-	issi,is31fl3216
-	issi,is31fl3293
-	issi,is31fl3206
-	si-en,sn3218
-	si-en,sn3216
-- reg: I2C slave address
-- address-cells : must be 1
-- size-cells : must be 0
-
-LED sub-node properties:
-- reg : LED channel number (1..N)
-- label :  (optional)
-  see Documentation/devicetree/bindings/leds/common.txt
-- linux,default-trigger :  (optional)
-  see Documentation/devicetree/bindings/leds/common.txt
-
-
-Example:
-
-is31fl3236: led-controller@3c {
-	compatible = "issi,is31fl3236";
-	reg = <0x3c>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	led@1 {
-		reg = <1>;
-		label = "EB:blue:usr0";
-	};
-	led@2 {
-		reg = <2>;
-		label = "EB:blue:usr1";
-	};
-	...
-	led@36 {
-		reg = <36>;
-		label = "EB:blue:usr35";
-	};
-};
-
-For more product information please see the links below:
-http://www.issi.com/US/product-analog-fxled-driver.shtml
-http://www.si-en.com/product.asp?parentid=890
-- 
2.56.1

