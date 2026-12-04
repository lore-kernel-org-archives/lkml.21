Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364389;
	b=2O90vrNP/pNTWkXFVKnnRYE3GfzJOXJa7I9NUHUHcRhMGyftIExob7O7lyI9CVf3g5O+
	 xrvp+hNtQpZfUM0csCwRt/GAZPpC+HSz/L8v1en6imcAvfU1xQpTOrGLkb8rri/eiAWXx
	 SnQNk/Ju5ErwhKdwRbtJcvJvYSNBvYZGo10uGpyjyhMEFDtW74x2fh6Qn126wuqfrjMDz
	 v/gwsKi2xOVwQ0q8GxR5hh8ivsruRi0+sm0VIzBFmJIk2jAfU3TvB7gv9agMg3FN7z15H
	 FYFUYHYHawleXUkkrcU+AWkwj6khUdEqi6PwwPH/UBQXjGpm7ozhQ+4kuURzQAvSu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
	b=dnT7Uxa4symLW2himGgRKdSpgu2skeTT6YV3EYpGVgOGxRAbUYdleo7PbybngY9m9j1+
	 K5Biw41svsr3YYy/1VT0a1xGcIllI27wcHEUcYvw9yO77aiJpfFSVrd17+fY0UddMsIFi
	 o/VMHX8Ceu9mUm9S2wu7n4q35FASzS89bQ0h0WPDL8xabCuwnjDWgGKJEFXqU0IucKx3w
	 sA0zKmjjy3XXuBo1Cx/AxtL41/ykcORpM2r+VNljY0E/gXiQtZABEtuUAPdcp2o5rjgOH
	 PbhlbDrqMItyQUfYhZ0SEXlS+1MOdEbehE8g2gvkgiCEcizvWI8DBBuAyS9B5spVY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+CSUroV;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5996B606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5996B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+CSUroV
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c37d986d43so344979e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364387; x=1796969187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=K+CSUroV5l9v2puknTQt4w8pbFtMPmR9kj5WbIxT5iiwGQCmrGOnIUaZV5MsJWh0AX
         EZGcdte8I2W5euDLvRFWk3VhB3RrrPqk1UVDjNFoVqsVfWfuIUOiGqV9VJ++bE9rMJ7Z
         K8869jpPrOhI3n3NEI1RfxhGXdYOTZVaWJAG9KCHC9jybxvew6/m5l1CR2HV/v9V31P9
         wRRRqWI9zRnMtSjtGBvzzsGiAKohs5w0gk1qA9mO4G4L09hPHV4bGr6WqjHy749rDYxt
         tnnOel+Yj0zT4fNBgMb2en/iUtP8MBJSHKLAcrIzSPlFaBZ5JMSu1GbiGIhxp9dD/HWE
         /OvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364387; x=1796969187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=LZZ1ihhxk3kLIhimncrqPgFuJUcHqnUo7bT855Gwuqngxjw4WVC8VSe2o8Pi4ohNuj
         9KqRoiKoQufFLB2KyMu9ELCjVEQxJdgQ0x+R1gusIYJd/fgd4UXE/Bd9attf6PPixIuq
         8BEwatrbzRhquNc8/Sck0GYNwsU9QmasWs94n3xSnE8UlICCvKV0+4DUXnvJwxyLBojo
         PL9W7WeDL2kA9ZEAjWmDq4a9QhoN2459KszTq8P/bCbK+WEl2x9rB3WSGs9XV3KhkCda
         9uyIdyH5OvO23HN43en+523Xp/ue9D0lijCF5QUbVbN3aK9VFO4PLw8xV/mpohoQSefN
         61pw==
X-Forwarded-Encrypted: i=1; AL+hErGq7IbEPguJhiN4Ax/FI8fvlX2XylKHLgDlvTFXofN4uTHlus2rAjY0Ex6qmxMdBTT3nnSGV8SlAi8JxkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/+C6zSy3l4grruQj8xiK6m2ZHcC46iga1ybycXMNyO+eFtCWp
	aUTBECyyEobqPUZrGbshVQnVHcUPxwSrMJVfWB684Gw6MHa5yaW25F5w
X-Gm-Gg: AZFdTZe8kua1G/9BH9tbd2wWIZWlZy7CY6OId6XATl/4m5sY3wT7nFqVfckmylFP32i
	uMOl+yAajhDmvdI9c2qEEvWI6J5wevn+XLKB//Ig4dFhVqzPLsFyY525FTiZURsuiQHaUiPhb5J
	weFs9PalAfDX+mbh3npmoP9+wam9arrs2H22JUE5/y4rIyom+vTZqLLyktCI2zCgKTdrwB0kwNi
	nsFF/ri+ldK1aBlrjkaROCtNeLpBibHY/Z7NLDAtsdSSblx4r42NjzQ41mKPjebPRcIl0ecD7Vs
	Xod2KcY6lHHD2+YH7Te2B09Z+AFEzGWu0qGkJa4QwoKUjobWp3Whd1Qq6fG+LKdqpUq/TEoqjnf
	4Wyy3m729UgJGfXrhSDlq/0h52AWMBKwAYonq/HX0hMPqLTo6ZXtNqTwAjC5ECLgAjKexuFEvZm
	yW1cuJSVDrmknFXFvGuqE8uaRItoPqX6IALGZWoTXCGN156lOZ4DwkZktj7sEHh0P9gq42oxCO0
	qg0JsGM7PyyiS4bB6K8uW1lOVL3W4u6X72UCjrQHbqssGBh/9pgTqKE1mJlG+WJG4Rxa8nY12aD
	p3dpLZIvkK7meN3h0H+K8DK7BPGUAIwrdjq2LSZxPuc+8WH1tZjQOUrO0whkIneVpkgI+kvLSpz
	NZAmNp6ySkg==
X-Received: by 2002:a05:6512:b0b:b0:5c0:d7c:7a1 with SMTP id 2adb3069b0e04-5c386168e53mr234768e87.25.1796364387464;
        Thu, 03 Dec 2026 22:06:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Fri,  4 Dec 2026 08:06:02 +0200
Message-ID: <20261204060605.20688-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 LED Backlight Driver and Multiple LDO Lighting
Management Unit.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org> # for backlight
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
new file mode 100644
index 0000000000000..3f3f3058af52d
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/skyworks,aat2870.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AAT2870 LED Backlight Driver and Multiple LDO Lighting Management Unit
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+properties:
+  compatible:
+    const: skyworks,aat2870
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to EN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator providing power to the "IN" pin.
+
+  backlight:
+    $ref: /schemas/leds/backlight/common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-backlight
+
+      led-max-microamp:
+        minimum: 450
+        maximum: 27900
+        default: 27900
+
+      skyworks,channels:
+        description: layout of active channels, where each bit represents
+          one of 8 channels.
+        $ref: /schemas/types.yaml#/definitions/uint8
+        default: 0xff
+
+    required:
+      - compatible
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-regulator
+
+      in-ldo-supply:
+        description: Phandle to parent supply of regulators populated under
+          regulators node. They all share same parent.
+
+    patternProperties:
+      "^ldo-(a|b|c|d)$":
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@60 {
+            compatible = "skyworks,aat2870";
+            reg = <0x60>;
+
+            enable-gpios = <&gpio 139 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vdd_3v3_vbat>;
+
+            backlight {
+                compatible = "skyworks,aat2870-backlight";
+
+                skyworks,channels = /bits/ 8 <0xff>;
+                led-max-microamp = <27900>;
+            };
+
+            regulators {
+                compatible = "skyworks,aat2870-regulator";
+
+                in-ldo-supply = <&vdd_3v3_vbat>;
+
+                ldo-a {
+                    regulator-min-microvolt = <1200000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo-b {
+                    regulator-min-microvolt = <3300000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-always-on;
+                };
+
+                ldo-c {
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-boot-on;
+                };
+
+                ldo-d {
+                    regulator-min-microvolt = <2700000>;
+                    regulator-max-microvolt = <2800000>;
+                };
+            };
+        };
+    };
-- 
2.53.0

