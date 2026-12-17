Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=PE8cs556gYR46488ciskpfQYTg3iCgOiMWJ07N6h4QRIsG1zztBpJPb/Em7RTFmbewbw
	 60qIvTqQmKiwkAOm+bK2XuTNMrJe0MGfToEsU/Z5aFSCAqs3Hn0TQdcEjoC2QhSUezkK6
	 EW0jT/Qcpp282HawHc+Yo9XdisA2zN8SHL8LcMaLfPmIzooaRjFsuMokLUzXQOZQquFbx
	 y8brYm0R1qN8Hd0TLPRL801n102uWvW8Aj+uJWdXsUQjJSbmxPUBaAxmNbEWJE2XNSi4i
	 COPkYcoQlBBu94aCZLfdLzDiNXR+4XVjTe6smbmzwz4vHc+Cz5AA989FBA4/RCN0KAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
	b=k4ICQZHKKeCVNtrHPTXH1NtV18wMEPt/4s7jb7Wy7pHPPHc4TQTsykTEK9CYolqzd7y5
	 kBQNVZ34RHsWhvBcvFH7xFQ1qdFEYFUzEbYxEFHSyKs2Qcs/22EcW4PF6IMLEUkiBBOTF
	 oCACjnvjlLh/Xg9iph/j0Wn8qiEbK2j399J897sTJTEauRVJXzCsWkbFgbuDC8K+tBlRp
	 wnz3/roJHGkfUh+x2kib5vMylLA5KILQKeBrS4m9Xm8GxiYfHnEkUMG1XPg9DRcG8U/qn
	 0VypTgK56szQ+/Nge3p0jpfaZhUo17t3K+xdBkwHqT4v4g64BS91WLvR3F+0AU4F6EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740BE606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740BE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56b64846dbso16849366b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=BGeiJ8Mpqp1XEEl/OtC6jZAXvJW12yYKXDTQBCkQCRuk8BgEbWeG2d+9h+J/LjbSQ4
         36hHOfc+2PqwLMqYXrtISgAPBBe1DJ6WiScXYRa6ARuHypNds9CcWvjXOB5Q9UEgRISU
         BG9h1gbIY6TS1NR/iT6z9/H/AtkTqL2KmS2e/1TZXPK2RIfD37NEfP0hWRXbS8F8p7JX
         FGon+NtB4i3AbODy6b2jFr77SDjlcp/JxBAcV8hutE1dT09Ci1EA/s1Iz1DJmu23uiwZ
         FDNsoPzn+undTA2w4WEf5JWrn+nHO3SSpno6bD1p2pIFmJLSN9xXL/nJr6XVdxgcskPm
         Ig6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=nvvzqYEk3IS3lx5PfZIK0A67kRFRVsoWPKAowelJ8w2CmYUfsFDGpcs6KQLPRyGlzm
         XHBZHmEpOCY04bkYe9vC3rF7Eh6OO2va1ADN5fhZuP4SM/RKcf/zmhuYacCsaFWAiVGs
         YJV2JD36nrtod0BsA2fjtu6MW03mAaOeAit9zsbsbav7IY04fK3Cc5SF6Uid484AcvlP
         TmZg/L4rbbQ0q8Bkv/8/8Jx8QwAsH85HjEHcuaytcXQJVgk6FXIw2P2a54bj2elXhQnY
         LWjPpsUSIVTIaYnY++PWULQrCPeu4q5Pzn+NpFzJLgwk/wujcoaqusudjbmCPQdsdNki
         L/qA==
X-Forwarded-Encrypted: i=1; AL+hErGLE1+olSDNFHSWb1yK6ZNvN4hGZQQwIghz50y39VdZ6p5nQTSP/+fd5fRe2m11zHgdZ12fSejQJlJwLgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBsNlE/fwAOhktPKpVxefchMcT3UdVoeROLKr0//qSayyDTQaA
	skHL44gb3aAgdus/3QFQ4HvZ6U/YD33oKcNRFUVQeEUz2VVRan6NJMA48wa/Uolre5E=
X-Gm-Gg: AZFdTZf6m2W+ylpkN+0Ak4edRr5NPpK03iESg4FIh5nkv5YeZJVww9d9sHMK8E3lS1v
	XCwOhAAjGHy9RcITIFtOFQG2Wp3/q0JQ9OzDYCrbem2qMQxFNN+Uen98IC2gj+WvK6jlv/lrT3a
	WONWM8zQHlEF/GPsYawGNW6gzgcHXY1gsr9O9H+JguldOmMRllGvJ32BkmLVjgNPUF57W9JcvBT
	P8rV7oFkYtiE0abAITDEVk7kWpDQAY3rBDDVnOMmKHd2HlvxqgXWMamrrtLBRJfZBuIMmU+AowD
	MqAVUyY/es41YcZ83c5xOkLvZ0EUd4P3kFdX2hh5xe91m+791cQpOj8DXU/mRSngxx+wFDG+XNQ
	8/6EUSq10q0lP0ZXNUSH3EnAxbZqETXh3l0+Kgnglmfs8MiEx/7ynPt4mZP5iX+/tfm8Y+SFMxo
	a0ZQV7G9XvKETmFM6Pel66LTsLf43MKVDxM8P0ZFxtdjRUl/cuLU4Tw6JHA4AsMFw7Rn4pMgv53
	/QoS4iNXY5Bga7mDbgikJY1yPtHNzr1PMTVYHzuNT13EchVie7Y5EocKgZDudkfF84JGsJWymbh
	g5onYqsi5vyAw7UGO/ZK+UM045Q411zHoJxh6U3dzsEgDEz9vAgJ9XndnwTl15qNzcwJtuNaCfz
	zjOyJQxMwjQrYhY2033AsYQj5cdvcxLxc5f8h5j8=
X-Received: by 2002:a17:907:7291:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c56a3071b53mr254688666b.0.1797546847989;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:03 +0000
Subject: [PATCH v2 02/18] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-2-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

