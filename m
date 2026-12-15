Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=msCYZ8EjfqbBVlUyN6AJO8GM5FrBJw2rQrIwUQATzPVHF5LW5ibeuQ1WMHhsp5O2Ocoj
	 maMsmW1HCLAIVJsBN519HX+e4BtghhZRVWvpSVDJNqz9XgDe7EOl3oirbDp4maofLF55g
	 Dvynqg4B2sBe44f+3xY1p6u7G7y8tDL/3vZ4caPdV+dTyk098CaT6oN+hDJVJMLdRTAI8
	 UUpraDjY09CZFE0QX1wqt4uB/Jp2yicq4b5/OF38NmAGDzZN3OhqLy5PE7o/D+wb6Khl5
	 Z7+U1S7Dq+qq8N6FVzPUyO+zJCv4JzGe51gei6PwEn3x3165KheQDUhUhVU9J9BhJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
	b=AZmE5vibhb8K3qujeAORhW7GNpJ+KUZdOlndb7CCqqKdtZtBKz52/E0Tc3mFO0hMUdHH
	 Zatmn980zbIICtdxFVljMU34SBkKD/UjZK55bd8UujQG9lg8IM6wmoHYhzq/W5b9FEqFh
	 iuZ0r62STzez6QvICyTqIsNUz9MZqVxxIlfaAadXqnuCPFDFN2+AHTjHYRTJdjqjlq2Nc
	 +jnQ5/ltSvLjlJurG0QyQc+yGamy33t+c4rd13dQkaLwpqzs5HaDsppv/xbZcL57jb1iw
	 9RwgsLOju33Xw3438NuWdnNKnbyUkSCI0CiPk+uz9lKzOw9DB5L6EdYg06PnlYu1Enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC968606A6A0
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC968606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso172055266b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=V6YQFlf5Jg966upkSkiqGfcjGQ9AzkKVvbyYBU0LvFibGbWYua1/aCDZi3Rg1WkC7i
         SvVku30DlCjxtWSYtW471esMEfQ+RTaqaUfNnPWCvoIEMSzSj/FlclZTarAByUZw0c2K
         KE7gW4EuZc8iXKDfDsgwuAgUl+nAElvbjZ6bnlqLo7YkMmT2LdyiNnPMNaET2uyBOrz4
         xXRtH2Drs4yxeWR721D0ZOoHN1vyJ+IyIGSAcxOxngfGO4BxxXmhq6t2KDo5aPTZqbrB
         6iwbvubeC//0yB9xB52pVwpXCltkRF5MrELad867vMOt6pkZBHhrA6HXIqfGvZXUUYrY
         eGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=vaB8EVbyN+deisqsL4YMkJaNlxID8v9hhEKYfsxPNEQbMu+HM880gQi1yS5FZQdr0p
         tKxRwYAXDmToPpu603F7I619Tf9B2fL35vWyXYv/1hByX+AK6ZCQ/87oL4WX5UQgbSR2
         p07WMIyoVDLNqITABrGHYswa9o+i4fy3cv86rFU1y5EJJSMVv8SMQCNC2hP966t4tsp/
         NJFPQsvMwtuBR3tR+MHxDrGmJMdeWu2XLRji/6Z0H5ha4jBxT1eCGaN1i4jkRSAmRb2E
         MUH9FzTvJp44d9CSHIm6Ozrmh/qb2LG+MQFsGBmsGxQhs3+Wn+5nHBztzgCRIKGMReFR
         eHTA==
X-Forwarded-Encrypted: i=1; AL+hErHOLY919trLh2TeMwx8SvVkcw+Cg6c5b4EdaVjAEP04Whm/FxedYLBXZy6Wafgf9NZbzyGe7BeX0CCrLmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt4EQa53ozJo6dvfkhochDxCW8oGsLbDo4wF4SDanYv2lfRydX
	ujm+b/k1AE02BFmxJROg+INOLBClRSIqZY/4TYwJyffhX6kGoQRRTR1VVyPzjo/7i3E=
X-Gm-Gg: AZFdTZdShytAVvJ9p4rBD72u7YNWM+/ceeooPwghW+yU2PwHSQtvk/T8LNJYPynmGV1
	QoYA5erXY8kbccR429D7XDLc4KM22dOEoPaktAfnGb6fBHid+wci8JQrYOBjijZ1zAUFCkDB7W2
	xY3F+gdz5ovQSJKSOergh7aKl0y+sGXh0e+rS1symTFmx3F4RU+n/foIzt36zJPjXuEsP7CG2Gp
	6K+MdOcShqZvN75vzkqFREUPrPWux9qt2mzfLFbZTUvzmtPo2NCTlQO8GW2AZ0EnJTam+qRAKzL
	Qdpt1GD1de/UbriR98pn+UuwICy9PqgMhZ3WeP3AQNW/gcyaKfeTrVMKAGvR4oXHForJpj2LJyJ
	ojOeBdW53GHPu6Eoeb43rwCtonfQq0UoibeUTA52gAMEHDZTba8Ntivoj+VbpaQSVYeSBOZdkE8
	UJ5PPx/rTXwJiu85g8Td82D5otmWpDQT124ZrzutdUgS2fk1EGVVGLtsuVj3I6NKhPqFZryJNT2
	25thnGKQvhXWbORew3TSawEu0uL9V/tMYpfAFG7lsD926Bo6VakxulSmRpdZmvRIcB2WJZNVhFE
	szeXW5SdIMzF//dgXca01Oo7o958EEKR7//6+tKN2Ik4yWmml+xPol6hurCAXVZlxOpA+uplLvU
	KSJTQO71v69QnySQZEv8BreOlTfo4Roph2LV6w96u
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr693691966b.5.1797349467393;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:14 +0000
Subject: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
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

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog

