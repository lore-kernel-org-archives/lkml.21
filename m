Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571186;
	b=QD2hHDMh8sS3W8szltUVwqf86G6Nf06SjU4XgGCn5bGzm6f+GCop77hGFUlPIG/F36q2
	 1HZij1V26AmTKwKVm5tsfar9/BEWu8mFpuiTDjnr490W9RGrNShcq9PuqHAd/nSrOZFpL
	 zV0gg2QKMF/kBhNr5LvknDLGv72EfvVd5DMDY6OntQqwiZdrimvu3YSeih4OfXMT3yiJG
	 Qd+RKb6rqD1Qi/QQSB8vWeZU4vjohiJ4vF84yqzO5+NFSvZs4E7CVn6ggM50oH5lL6i13
	 gO/+1P7gtdkLaY7jJpv0rAoWGTckImgEJA1dl2gtGgaxQshVPzG8S71DhQ84s+Frrww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
	b=iZzx4mFGzK5sZiLhYZ68Cfscmz3/Ffm1LsLB9WqFLIk6NkliOqVoBv6Ko7CNu3K3O0mU
	 Jn2vjpzyBlvL5VxoBSoYR89ozR55JSO1vHtdFx8uuHNF1VKMssNUvPg1InLdz7XKIomHR
	 EgMUqHudU0jRfBVCIhtUjGOFnNWYf+nkLnMf73kABL4ObJ3y4mrWMvrkpZUlJrW12licm
	 jy4kjKD9NRlMbsAoD05gm453Ehs8ilMcPjhV9IrjpnmTPlCRVqrhfi5SjweS9MtcdGHiy
	 S77Gf5Z/u54W0D+PzptpiPs3RW9R5a5U7VAiTY5XnPWl7wVCacbbpECGEWVUQo95cWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osURJu0W;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07920606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07920606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osURJu0W
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so40391265e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571184; x=1799175984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
        b=osURJu0WuoJwfTbgEHKzD2hq4Y5xyhKT4SeR6uo/6lfipoEEJn0dFFJNt80zSaWUJ/
         ozx6fY8a8JBLI0GW7ejLgLULR/Do4U7OBwxRkxOqzyGjKuIw378Smt10AqoXGhjSIYyW
         l9oGz4f0R7DGY9GOjQItcZY0eMcQOeKJfmXp7ez4xX0s+robE2Bpexoks/eGeMTmrN0E
         vXH46rQj/9GTJAj9V84yBRaxq253kj3ffKBQhZooTVCx5abj9FFk5bVNKzaOZV5VXZ99
         QUGWph7I5YkHglJFo47oBsMfnl7DeLg8FOjxPGR7qr0W6RfGajBOpSSme1xqbIlPEyzZ
         m/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571184; x=1799175984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
        b=EHDOLCEpyLcqrxGcIdiesmeJ9shmwFbk3nJBk6kkDImxy/TUrZARTzb527HbUdjifw
         jf5EQiptBh7p3ObddyIxKSia8nRaYbZvTOuxcfqAL4y+UfbCkwFwL3PdT4zdeC6GfRgf
         MpBDRZxddgCKZFNHnn4LmbQIRmxfcT4JrOevoesfLkjbIYdeXEUSZ1HGHTT0u4uUeMQY
         x5oJL+L/zGtcmpLbanhqsZSnYXKBPk3xPxUK9+yObsDMxBD8WcDFhulqwDt3ULKl/BN+
         1TaDwytcKGLhzrVSihHqrieQ/EaDD1ztsVJUPuPx+WwtO18yNus/yuXiZMzfNEtVfSoO
         iDZw==
X-Forwarded-Encrypted: i=1; AL+hErEesPkozDDOZvrbrOhTiL9s+B4nJZd9MeLqHyuCkVTxafobtIAVsOrlAGTGsMiLX5rRikJxkFWe8CF5OaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEreHH6Ij0e44h8m1g+gXZJ2B9Cw9lZw5o2KHeDW/I9ribF9ESL
	MREoKgHwcgW2IWLtMJ7KSq+VE8c063TjdF4ecjR5/sq2A7fB7pbfkvHI
X-Gm-Gg: AZFdTZfbidDJJaPhi3nhBDGZI0WU+CGZm9xfDK+3oVeR+k/WeE8YwdAgiWyZW1T0FRk
	C6ONdQ77GoWacDSsvpTY8zpLR8Lc7z5PSgoL7BgnW4F8nhYJzUPiMxLuV0TIUyQ6+4AO9hOtvIs
	NHEiuEaXY0c7EW4IrAGApsFoVkBh9OsPPWQ9U+vJHm3d4NzWm+LdtqcwW5axr7AETArk+kC65nC
	0HlEIGK2KIpEwz8J70ksPCMoQ7dYLKaOOpxfqWTmpr/BCMsMmEpjKDYt8ZVmZUft/cjUGjpO257
	jjUTuSaDQfEuLdxM7TwvIr/2T3p05mDz5cFSBckRNkBENcSDQ+aFytYECsb8otr9qToIUNAnCNp
	8jW0hzJvY0XPgY8Qiqjvo5e9mUgdHDsYH7ajVSQoEaq9asnaKaJ24ILiiP1neSN5kPTgNzadtwe
	P64gP1KEaHGDGGQLEBmpIyNHJWYsElc4Pl6NIyulYGPqk6QutcMniMf2y2q7jP270wpNGwcdXv5
	TuT8VMpr9xEvsMuB87qu6yM8GxbSVSxVQ2p01HXIq8lTCOiKViSSZbUlgm1gVpfLWQv8isVvu8+
	T76CwFvxKgSc/J46Og7Hi1Sy5tbtVVFL3bBfwTvYxeDklOUlvwIXkYGnCKFep73sWeTztJ8w5SJ
	x6HgyeiVQIJrYd9gUSOiWiDtNEF96Rpo=
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr304025285e9.3.1798571184275;
        Tue, 29 Dec 2026 11:06:24 -0800 (PST)
Received: from rillian-arch ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm811904285e9.5.2026.12.29.11.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:23 -0800 (PST)
From: Rillian Grant <rillian.grant@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	koreev.r@gmail.com,
	rva333@protonmail.com,
	sakari.ailus@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rillian Grant <rillian.grant@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: leds: Document TI LM3643 dual LED flash driver
Date: Tue, 29 Dec 2026 19:05:48 +0000
Message-ID: <20261229190601.231571-2-rillian.grant@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229190601.231571-1-rillian.grant@gmail.com>
References: <20261229190601.231571-1-rillian.grant@gmail.com>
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

Document Texas Instruments LM3643 dual LED flash driver devicetree
bindings.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Rillian Grant <rillian.grant@gmail.com>
---
 .../devicetree/bindings/leds/ti,lm3643.yaml   | 143 ++++++++++++++++++
 1 file changed, 143 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/ti,lm3643.yaml

diff --git a/Documentation/devicetree/bindings/leds/ti,lm3643.yaml b/Documentation/devicetree/bindings/leds/ti,lm3643.yaml
new file mode 100644
index 000000000000..63c5f09f3bd5
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/ti,lm3643.yaml
@@ -0,0 +1,143 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/ti,lm3643.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments LM3643 1500mA dual LED Flash Driver
+
+maintainers:
+  - Rillian Grant <rillian.grant@gmail.com>
+
+description: |
+  The LM3643 is a dual LED flash driver utilizing a synchronous boost converter
+  to provide power to two current sources.
+
+  The dual high-side current sources can be tied together to provide flash
+  currents up to 1.5A through a single LED.
+
+  Datasheet: https://www.ti.com/lit/ds/symlink/lm3643.pdf
+
+properties:
+  compatible:
+    enum:
+      - ti,lm3643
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
+  enable-gpios:
+    description: GPIO connected to the HWEN pin.
+    maxItems: 1
+
+  flash-gpios:
+    description: GPIO connected to the STROBE pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Supply connected to the IN line.
+
+patternProperties:
+  "^led@[0-1]$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description: Index of the LED.
+        maximum: 1
+
+      led-sources:
+        minItems: 1
+        maxItems: 2
+        items:
+          maximum: 1
+
+      flash-max-microamp:
+        description: |
+          Maximum flash current through this LED. Each high-side current source
+          can provide up to 1.5A. The maximum current the boost can deliver is
+          1.5A across both sources.
+
+          Valid values for an LED connected to one source:
+            10900 - 1500000, step by 11725 (rounded down)
+          Valid values for an LED connected to both sources:
+            21800 - 1500000, step by 23450 (rounded down)
+        minimum: 10900
+        maximum: 1500000
+
+      led-max-microamp:
+        description: |
+          Maximum torch current through this LED. In torch mode each high-side
+          current source can provide up to 179mA.
+
+          Valid values for an LED connected to one source:
+            977 - 179000, step by 1400 (rounded down)
+          Valid values for an LED connected to both sources:
+            1954 - 358000, step by 2800 (rounded down)
+        minimum: 977
+        maximum: 358000
+
+      flash-max-timeout-us:
+        description:
+          The chip supports timeouts from 10ms to 100ms in increments of 10ms
+          and from 100ms to 400ms in increments of 50ms. The provided value
+          will be rounded down to a supported value.
+        minimum: 10000
+        maximum: 400000
+
+    required:
+      - reg
+      - led-sources
+      - flash-max-microamp
+      - led-max-microamp
+      - flash-max-timeout-us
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
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@63 {
+            compatible = "ti,lm3643";
+            reg = <0x63>;
+
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            enable-gpios = <&gpio 42 GPIO_ACTIVE_HIGH>;
+            flash-gpios = <&gpio 43 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vreg_flash>;
+
+            led@0 {
+                reg = <0>;
+                led-sources = <0>, <1>;
+
+                function = LED_FUNCTION_FLASH;
+                color = <LED_COLOR_ID_IR>;
+
+                flash-max-microamp = <750000>;
+                led-max-microamp = <180000>;
+                flash-max-timeout-us = <150000>;
+            };
+        };
+    };
-- 
2.98.0

