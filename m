Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=iEj0aKeJOh6QSmoCFN/f7ZHJMy5C8DZSPFUDec8rzqhwnkPZmIzRXW6nogMx3icoAt5R
	 vIXgwd0MUhdNfDjX6+EvNUxx1VmITBzNL3cfaIiZ5aA+39rRTQZuCNcnhgPY6niGFk+3R
	 aSjZ3fLbHvsHsaWUSKGr1isLCVTnHeNEU/IHSX8CeBxKpDsBS6fH7iEvdDk7s85bOIcuB
	 TQDLeCMjG5rvCReZJqqs2E8lr15wh/Q1/pje/4J4WAZkJ1wDkn7avprd+EjX0C3yZ3xfT
	 lHTL0RHC/WuIFzyCw5a0yzxcSzri/6mmAUagKVPAx0OvoO6v8SvUiqMufpAugUEe32A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
	b=g3GEPH0OBeTRMKeVNN63HW0vXquI4VbWhZNQNFllFv4dF1rnawly8murPZT+AsQEwZ/X
	 unsUSFmDCun8qq9LHu2ScOGNfYZ8+LQgt69TCUv9p82UUzkzTrpv5XdUzFTnb3ReAy+Hj
	 RHmFA80EBgHA3yr9oDL2Sd4xAEcnscNdqUogbKG+G/U5C4edm3A9g9tKKXhtU5XP9C6rS
	 W1e9IOdy5iDZ+xjXj/He2RYIY5a6U7/4jGBjOTcsw9TNJ3dDURRtua1VCTa8vKTUXq0uS
	 DgqEULS9NzuH7QU9valr8LCeL8mMN2ifYTpCgwYw2IvO4BNKLAWUxtIoJATwleOh0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC185606A684
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC185606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55995a9ca3so182705566b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=nzCKYlnt6fmOVk56GrTeJMWvkYhzvfj1GZdT7FFDHRhxUe8dJs+fFKb+VFnG2q1cSY
         dI2yVD5Zkcx3ulMbd2n4TCXVio1iqobUbZVbmRt2AiKbF6gxO9lFYpdkGcuT7nzX3M3X
         5V6693fCDJ5wMYjYeLLX+WY4r04IJsFo3Igcuz+xIwK4MyqBsH8vAFoJK1t+o1DMnqk1
         yrEmGrF7my6qYChfFc226NIy+4BJd0uNY+87TVnJwuBGhYKSRSi+4hIYK3fzD6QLSkny
         hRi4nAJVI2Z/i93Y0iFxAlyCa4KvHYVtn876Q2og6lReJ0x0J4YfhWEasF7U8nA6QyTC
         d50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=Z+9r1lcyLaQeedFr9xxFPx7T+lPbOPY0pijOR9VjDeoqP08aJweR9rGi9AewuLcQCE
         voe1koZXY/VlORTzWR05sLi+quftVhkRGdSww0ErX87vKbEyI8KyC2lZOY0Xg30QAkYn
         7iiFEeCg0NdHi5fTCcKG+oiT4kB7C5YvgzG4NXZusWcurW7P3xOaR8aiWLBKlaCov2lR
         HqHh2iUvXOuPuDL8E4tOGdBSIBGBzNnaFlgFj04jnaqQr2G5OjjGuQ6SB74vilTE9JsE
         xudLAqvzngsQQxbPbDx9nzGxZkTxjgYST6ppzN8jRFcW92AXcdVLjo/oy3vFWWVsLSbh
         RSYg==
X-Forwarded-Encrypted: i=1; AL+hErF6N7NbSiDshPrbvkHJ3vqJI7aD5WE5q0dpOyU34XgI4B46R7hcEqlQvh4/SibJANQ77SME7p+8WoeKvgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH4u4REHE3T8sqotywMJmxVwY7gNd0GusDgxWjVx9576QgwpTb
	OP7+Bmdcgnh2NjbAxfYqYaqTk2L5XJC03FRzgma3vM/q8raAm048CHBrgpblNyyVSnY=
X-Gm-Gg: AZFdTZelT6UunRiyqiKaXZGoxxRpDPB9DtGYN3wDjLS8QJ6QvxAj4VznyWXRwzxNln1
	qSzsEBaXTW3/LtEQAaSRhWYM7cYgecJCkYSWC+HltlkBJqlfhs4OE6NZXp2CkjS+clr677fMxlj
	TYNHUFJtcrtXGfExWwb0ZHqufr5Ux2NhPMXKSDVxxcN84v6YmiuX+IbKQuTCHFvF68vfvLQf2M4
	2ehvz5SoeX5e5fWczgbZifPuaQ/ULY2vZToXmP2oeINk8+zepbnySypA/uXpcjcSvcKkpeRq2vy
	daSe2BVHih5SuWoT1dWdmsk0wgEJ9vB4rMoKqvMugWR+PIs58EM4N7eQTa9yKwUZ5CHT9f8zOZJ
	UMs5qPs1bqpzKKrslyQgv2b28t1NiqYKtDA6yVvN2QRKyabLz/qkCOmzzBxqh849EPCk4YyDFu1
	BEJSkOxGK0YwEFwOwNrUrDYkPTtzJMzm0xHVcHiGpbQmLombpVaJeBasUoHVi0a9TIActs5Um+a
	JtF+oDWoJ3T59uAPeBbuoTiywIf+cwS+LMsuIk+kZm0yUJ2vqdSoCcMzlvRFvtkBUzJP2TCsjPL
	LVV2i573tITQokngCSYCSYCwQskNU1aPJtRQ2kTUwVedxqOxg3wJqZNUqxa4BqlXO1oR/L4JH9j
	jaENmFDNBJ3pKWc1hwbFql4ieZPs9s7Jb67o1SiA=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr227986066b.49.1797546848454;
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:04 +0000
Subject: [PATCH v2 03/18] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-3-662d53412758@linaro.org>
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

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
index 62cedbbd9d8c..625b01ceaa9f 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
@@ -25,6 +25,16 @@ properties:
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
+        const: samsung,s2mpg11-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg11-regulator.yaml
@@ -64,6 +74,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -77,6 +88,24 @@ examples:
         vinl1s-supply = <&buck8m>;
         vinl2s-supply = <&buck6s>;
 
+        power-monitor {
+            compatible = "samsung,s2mpg11-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@1 {
+                reg = <S2MPG10_METER_EXT1>;
+                label = "vsys_pwr_display";
+                shunt-resistor-micro-ohms = <10000>;
+            };
+
+            channel@10 {
+                reg = <S2MPG10_METER_BUCKBOOST>;
+                label = "buckboost";
+            };
+        };
+
         regulators {
             buckd {
                 regulator-name = "vcc_ufs";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

