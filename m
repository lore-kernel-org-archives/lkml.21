Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436792;
	b=ATTdTS+3cRpxBN6ap/xWYkmvoA/t/dCMZ/3666sfmc7DS/4qUQJwuLAvkXtz4UMmqHA7
	 jyQalylZqaAh7T+zHaEBblvRcFkfNU+tPBfOTPugB3EgfrMZVWoHTByYqH9JP4lbpI0+Z
	 DsHOGF2DmjYj9rbU7mSAANWnEr6fLFvVfwdz8r0QznSIN4hXGjvGiIFJVod68MON2q+p7
	 Yp8gTn0WXjqXQVXgneGLE8W908tYYEtSO3SMWqksM5WSDDT3C8l2gyBP4dBqpEFRX1eAO
	 c6ENrpgPJnDhBHUZ0A0RChUUvScoW83Sjj/1dkdu9wu+orXKiXsicTO61wm/04zOcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
	b=k9piuci4qgxVVvTDIurMmij3vnNwMlWIsccdYmlsBO/gOiiQ/GHJjT7aZ61gpec2Wm6Z
	 iWex1Eihujt48ao3y9hMz1wx7D22MR5piZpoYt85iHbfXm3Vco2csVFALME2L3h1ByfNC
	 DRcOS489zny4HnW517fvNmckDGPYN8TIEZpVxcDQGu8Wb3307woTEUogS2TRewzHpWsxK
	 fF49/NZX66CcxMMUH+CytP808fGlb0NqlJdC6Ej9UTr2tqXl9AjGGmXVt3i622DkGk2K9
	 3RVdHMWh1Pv+mB49J6WF9sPVTYBBG/RB/thZGyWSlXP/yvOrj0KqK1UTjPuk5QfUCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk0d8gVx;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFE6606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFE6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk0d8gVx
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c54aa00e9bso1150380e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436790; x=1798041590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=Uk0d8gVxxIHN3OMwIHU49nEZGjLSnqT6hl+IP2i0st6X0ElVd6wXvhsOMtPZXFWE8X
         1QIdLDo96JymucOeoxLnGGtv/ieQSrayVmbyAOyE672BNDt7XTqfyaN9+T3E8xvKs4Px
         fXv3LKEpm6+7Tz527mUtkCMls0Tj+ek+I9NE/cjEmwzj7KAa+X5KhCOPem/BhkMItM8P
         jBumooGlivgCxdl1ewyD7Jc22D2Jnq9iuze5aXJ12onc0JBrMGw3rrNSSxdkOKYEp7dk
         csLGdo82EjiGfWeqWUEMRMLzbvgMaWM1kghfh8HsFWwgmeQBEfjJaRpvCHIIqYZwy1Gf
         SgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436790; x=1798041590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=pSU9CLS4qEZucVYSi1Ecv6KG+kAiC3OCV9CBdsXxcb7MGn1ZbZgYsj5ztKhyv2eYSb
         KgwpnS5j+9479q945PU3Yx7cbpi4113spL25GBArKGWcnuNIIocFcL2RmSCQ9Up4q56S
         rzyyyBT8xBQCfdu5DmZXqtP/ukKQoB3mp32xXTjXD7MclxWbgAkobiTkqGhpW1kz3fPE
         7BJ292KbucKwC4REvvSZvkuIZ13xUhPwZML2pyrB0vdtFPfFyjPizRRm9fRjXCPCut6g
         St/xNGE5VOLak0WYxCso22Dptsz6yGxrY6PdtGj4oP7PmDJQNQIBvFYXJeVYcCOHrvFt
         E4gg==
X-Forwarded-Encrypted: i=1; AL+hErHrYss1qkM/JHdveEXW8nquIBLOU2wAssTXduIptkezwgCGIQb/niVZyj/FARpnG491xOeHBmqkY8t9dP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uErwcnDKseGEy0mr6fCWSAIWQ4ldCf7SgEDRrwDkxB2Z9A/XY4B
	eZ4MJYI+ein1hvCIrDd/BFzjUmCuLbaL6BgoWj+ptYmnzSpS7k+14Hrp
X-Gm-Gg: AZFdTZdz0bqHYSU03bZQT4NRqi6PpIl2XSEhRY7m4ubybwz9zYVpqZok/2XoBaZ+tog
	qmkGcVVZdU+ukvkYAolWQS4QE8/FZPrdRzcUYZBgruA5z8HEdlJALpORqb3WbIh0nWo/MUMdHLN
	aX6Vv0ckBmC1g/GgQvf34kypjM6yq8623KVHp6UZwGFALZdo39vBrgnjrAfGJMRS7KOGBnDreo/
	w/4eS5r/Sz5/p1Q1I2JCjeR4a25qMml3bubzkc7Ict905ToE93q/864SVFZWMufkTI4c10W40hB
	rAu+YsqYW8dAhvlRzuK7gwcBBhHZ0/tzqrwWyvGOrftOqfi+wGmcceiA7aXfr2Le9Z3clGQ02OM
	wsmo8Wy5CS8Id5cpPb/PZJhPw91R0PbirQlZVTSyScdyl76wwvCnya8HGwek4GfB1LdRCv6M32r
	hsvmLkD36jCHmlcj3WpdUK/WFjQXXt9bihi7m6K/8aMbyIPMe33Ur4Bec5CR+m4x4AB3CDDyYBL
	eonbeUKtQ7tHYpgI3WKvMUBKuf5L2wGY1ECElgnrmmXaSfs9A1Pld6HdJGWkv4iijkg4XZNUjd+
	xNEVUTlWhT9a50r+ePXoR69gUiPChSTp7/lYdqKLxYCYvzkYo3R1QxbSysoEdmZX1Y09Oc9eUVc
	V0s7/tBE1byqQqHUCYYMwrxn9QIYhzfM=
X-Received: by 2002:a05:6512:3b8e:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c54bfe9503mr974992e87.40.1797436789868;
        Wed, 16 Dec 2026 07:59:49 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:48 -0800 (PST)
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
Subject: [PATCH v9 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Wed, 16 Dec 2026 17:59:28 +0200
Message-ID: <20261216155931.420378-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
index 0000000000000..26e36803860ef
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
+                led-max-microamp = <27900>;
+                skyworks,channels = /bits/ 8 <0xff>;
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

