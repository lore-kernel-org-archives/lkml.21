Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349468;
	b=QDFihCQUGK+TU1a2NAvIL/nSHlO4ehVk8A/9pOoB2cU4xuh8f64jwgravNiFaGUmgo7e
	 tQF/nbYHIyfvqjc1zD9TwoIScVd9ViIBGSSmVwJrPi/hg3831C24A5MFpqij5R4p4U1GH
	 opIq4j1CNDxcsREbiyEpl5cGwgqhZAE9EyyYgLF/HZv3Sl5pBRMWNg7Hro2IUPSwnQfaA
	 bD0/kGIhhJGUM/8/vOfPsfPIz3cItx1ENJiKQb8tUWQaLggGFT1hnEAxD4UrE3J5QMFVJ
	 Hine8BFU0c25Z1BG5lpZXNEgsfZkxfDpe67gHN4Cv4/ckduN81namTW3NsO+FjoJOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
	b=1/5N3lld9QPVC/0MzaAwtomePENto/lZwTIMHc/5IojNGdRAoS/kCTuxzZM7Ir5AJweS
	 YdmAB5r+jwOe1+M5qjZpVz+pCCdaSbdbqBE87eT04gG9cWp2qcSOEhRR4cdRLPPUWQQSO
	 mU+REAdPVec6+zkX6KNWa+FCFQi+ourH+QbsGMvdnRPVVPSzd+0OPd4yNXo2HhAGc8W3A
	 Yw85RrICL45AMtxjB2O5Uec5t0x82MAOV5/392yagc3EW67hinjMrYPD/KftUnDg68gOT
	 hzBdseuTzOaXmmgmdJam3jbfIXjleBsw0t+WP1z4PAsB05/mCaZ5c94BHk3R89RZ9dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C8C606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C8C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so137311366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=x2pUXhm4k4lB/nYB8OZVPGXzDPAd7e10uNjcb5ecrtKNUDi2xK1kHwSmLiU5uTY+3p
         DPLIsS5WJ1/4eVWzvHLRtl/wbHrvaGI8LfXB/ur1pVT9OeAs94Y8sGAJLnd6aWp8POpp
         gn0XsCf0pS8LaH9o4NEv22Tc4iO6rS9iu4SnIw0/EkAUgzGtc8ITU94n7MMf0NM2XDl4
         VEXIcy2vdjxidlF6AbxVnAq4BkMVWGYUX3zOcI2FbbO4bN/7bEvPu6g4oq+7dnuFa8Fb
         pLvmXAQWPtTVgiC6J6udT0bkJ+RAVzv16HGapsbEbqihMLsAJnrtYNLfR058sbAsVTTf
         1v+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=LcLaYQRFdln8FTQWojyfvIzftM12ouBSC38HEPynrqZL5a/nIllLLlVBzLOl48MUnp
         LUZw+hnRBCWdJshjFwKgxIk6eC4Yl2rEKr5qc4NEBpBhuE5W5Acl7PVblsz8LkXElKyV
         4juyo6fDazeKMWjwTpVWAsSMUJxknBU9Edwxec+mf+kt7yd+QRWyqbSBWzJXdrQN8hE4
         lriPiePex40wagsvVHgsdmY3LkYxvja7+G77xLRSh+RzCpBGFqHOnWQlNVId2QJ/sMRE
         k5ze/5Fa4MOcHvpQjtuY5BF+BJErqgDNSR2rV7XUydCYivsWnwZpw5Pe81rBbyIBlyIU
         od1A==
X-Forwarded-Encrypted: i=1; AL+hErEKHhjp4wYx6GaLR3MZ6ea1butbWNR7ywed+P69GxRXSfqPkrff8sI5M26frDjBGGRaLSk8WbdhOIUbpJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4v4UbiOoDrnTJC4KK9jXWE5jAKtX2Ey5PfUmAOY3aYX8FUhQy
	95/Po3MQmHNz69zRmGxUZM9N4txdKiPeaCfYJWkBNhv9ZzYd/nWctaMyNV4FMoY3Jb4=
X-Gm-Gg: AZFdTZd3B8o4HtGMEtNyK0wWxL1umpCUuBJRJr5Mz4gl0U3+jRV/TttAj+dFfvipCXL
	8AVnCd0ceGUA5jyxZvv2646AWL2bHXKbrq382E22fJnBwELJkQ53A+0VJ5yZVELtnTlOBeApPaz
	cmOGWyUJNEesOAomVXvDeuPhLMva21Vz/Jicx+f58cdPYWlJnH7uDC7C8tIHRwqneLsCFuOIWR2
	7kTGWwSv7LDq08GTNx1M7PHc7FuEomyjsBXZBECTAGpsY+buq4JOCX6tghHk1D0wNw6wKNPWEqc
	HtBl/YNexWLAN91F7bIixDUDvuKREun13k1zJSAUFPTYbsXDSGvQkEFCsfkC3Qqpf0BLNJvdzXa
	hLEArKJOKHap6vtw4aiVrd/W6+A7adW5CY6L13LJAEH7Dgkc7qG++ytDZE1XGuYrRARAj5JtZN6
	pctIbnmiVpRuKN9+gh3xLURjOc4hqcODoyBHIYXcU7DqVf1C+kjnq/E6f62l6aRUl9jV0btfJSi
	MGSeNfH2GRBNdEEtChRhDKiRin6Lagltw4FvhwpojJsQY8IzajsQeCPZaWEMMal1p4SW3Rm1StM
	F+9C3hyz/GLkTan+4eqrbKEx0NNG/mjudAu25Os1ly5MhKCc8elG9WyA0NYnhq8tLd6M6Z0hQuw
	6e+I++epzK0C3XlkBI1+YHdMHpHvwSGyfFymhhfc=
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr768620966b.27.1797349466858;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:13 +0000
Subject: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog

