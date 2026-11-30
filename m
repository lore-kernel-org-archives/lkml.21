Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056245;
	b=qX45ajmIM4PE/L50bAo15mUQXEoaZskMHXNoAjBKn+d0IBWIaaUTj1SoaQM78Kv2Sl+c
	 sw39MqjZDwOAJDJP1aqyFusXUFPE54FWRdF3yBGUFcNNa9BKpZoXxEuS+8YFJSoSbQrkq
	 gxWpD/wTzVAKKQhEwwcSBm4cRDbrzmB0Qavli6/QKWBvFSCf5MY61NwTsnnjhVcEOw44d
	 RHXmHuHTlklehU6Df8hvj93Li3VrTroMgNPSYgFJ4ImBdGq/LjviDZs5jbx7R0UXm8f1X
	 jTFKdwUkcNC9+H02UWnTXRXyUJxU19f+9hgbfp02xP1HVndAagpBFMDsF+p4Tm0YFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/diyqg7QY/1MGJvSdYZlxv7HwRgm18oyLDb6CPRKmRg=;
	b=GD3lDHRLXN6904Kb20adNOrUYYEcQLGCExOcIu/n4yMmXo+HvcWVM7e4/djTT6BM/Vlp
	 5HW7L2JB3lRAyNCtVL6vwLJsckI65MNTTFBnoYUXgViqiuxJPoR9Os6U9eTCwklMZJKrH
	 T9tuwPhDuVUxusKBYHyCsl2OOvA1A3hq+q8MEhgbxG3VCTQz+miDXbZcQ2WA7mBVnF1aD
	 A3O0VfRHhiSw/pD8LngBHOMeJRdWus4E7azZ1+dMlnlYG8Vc7yyN+UsC90kMfE3jNs91l
	 Oc9ejdNtL2sG0tGfscfjfbEHil4kyJVbG3PyPuVcM+gK3tGF3EYVuN43pRfY24X4biQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NYM0wsMt;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E830606A338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E830606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NYM0wsMt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso107549385e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056244; x=1796661044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/diyqg7QY/1MGJvSdYZlxv7HwRgm18oyLDb6CPRKmRg=;
        b=NYM0wsMtfE2HxtQFSaxvu/4ijq6MO+gXL6cuoMim5KclUBej9P2QcOXqLL2s1r6hMD
         Lk19GuNcE1ayCDi9TmbuAwhfqPDI6mTU5j3tVXPCcwuP0SLU00YHCASkmeTahtQvhoIX
         HamLls+xobooeijnzRiq1OW4+hsV4Jq96waQBXLGxRA6ZaPi0HBgGQs0qsKl1R+SnvTf
         ENfxSkSxExLhlE3OjaHDvxGyaImKp36qg9C7CDwSpakHBq2hFVJk3Tm9FyRQJ+fM75Md
         RSpUdO9uJMEj6TrF0KRlEXseuZHgtn+dYJye0yxgD47NwiyoYyPnYoK4BAqdtIkrRsf1
         xxNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056244; x=1796661044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/diyqg7QY/1MGJvSdYZlxv7HwRgm18oyLDb6CPRKmRg=;
        b=cympE+YA1PXZ9U+J7E1Pztn5TC1+giq6nzyFeN5Y1rA1Npg0xH9RXZIzgBQAMnh5g9
         aBa4E6dcMpnkTkGzaxDMqjiVDAmfTZxOwIn+73aQJOSRnplOPrUsL/RnKc1xw0+mh7WK
         E8SgaSN/DOb2CWnfkyhx6zxJpOQONjWF292kKQ4tlSmHhLR2CknNzYcc3DOcyX6nPoVC
         bu5YUQeu3ZqFh4jhhYnBC1r721g09hCapjB9f1kM95ojmtYgTxS5yumuU70y6mUTlHe8
         CizLEYsjnRBuGh/6zSgJKsgP6qDaMY6YRIWTWf6eIrckcmFS3b8FdfAbrbdrL3Ibthgz
         Sghg==
X-Forwarded-Encrypted: i=1; AL+hErFGEdVjKns94xqmqb+szR1stmGOLZwQcBKvjz68n2n8hptmQxJRDxmWoC91wdgmX5ISomfl1xiNR2/UYXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zlhlHq6Tw6FLgNlfF6LA9OWP2uU5OuIGW+8XMWn97HkmKRmRJ
	n3jKrDXDrPf/WQZ1wEQDI7imBiAa+Z7L9taHT5CXeB7gVkg5nH4q87uUry+DULXhhxwRZBHRNWD
	VOZmAcCY=
X-Gm-Gg: AZFdTZfU8d2BKX4DpsOFmWHUgomh2X0qpepn8WG/l11O3HsCfJJXt/iPLbyaB3AdyIq
	ou0vRvqyyF6SD2fJF2nSWe/2YTxMNCpvIyPlyFOMAc6skO+pqGS1nokvSxiTmZxF+1lxde8QAwS
	wu1MpXgOo2eVESPow6iaxJ7Vn/hwfIoSS1oVGic71RWmcpAvJvbIG94WAaMrez2Sv4BnGkX0zNe
	hr1eHtcp9V8P3u7oHgUj2WpVJol+rNXlCeiTIs8Xl6LxX3K0bBiduto2zmVO4dYE0enOB5R/FEO
	1JsfXp4WqdVWXoCfifc9hJZxKpLJ0YEyhWhfz/VLJ8MX2f3aPw1QtwEDinkWaU5zacv/tSxyH+G
	SrTxRzMa66XVdJ/rzmGNa12akvjZYzV9PFY0/g9mamAbG5aFcMoTQNBq4wNVnJFVQerScEiYkxO
	mI4eCZuunis8MSwMrAR5mx+akgV7L3ihRRgyCkXaFQzdZpE0glv5nlnwLKETfKsXL0Pbf1etejl
	Vs/21Eh7RgZio40vj7RnplQOgig1BM6RxB4Shx/0krx8kRoS0rMS/bn9PEDf2RoMvEvsWoopeDl
	GSeGbFKQPmgtW7m4lUXJnUX/LOWYL3skVAg5biShSy2AledGX98=
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bb8881894amr685619455e9.20.1796056242845;
        Mon, 30 Nov 2026 08:30:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:42 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:35 +0100
Subject: [PATCH v8 1/5] dt-bindings: iio: add: document the MAX34417
 Four-Channel High Dynamic Range Power Accumulator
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-1-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3254;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=rt+RNgD7W/568mSoPzZilfLHyJVHF2C60dxHxMFmmgI=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSuQaLGBCtqSeWtl00HC0KiqSoS04GVpYJ/4XTz
 pL9HwE6JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krgAKCRB33NvayMhJ0V/kD/
 4nsXo1VfNBbaWmVUHxEGHc+hRmduSY1O0en3kYUNhxyVnooooWkpJ1VNVMhkIAoYKWpI9ksMtU0pgz
 zIfqSV8t1fmlEg1sDbrQJp3DsrGFx6k0NZHzjVox/8xOT+tLTGy7LW5U9nxi2M3QvIdErCcDVHCRMt
 oRF7vYdz2PnBiGc45ChtkS3Hq9/3fSatqKTXMCqrQnh9EoFu98fL/12GyqB7YqZLrYgkMU6Gc7DCO1
 rX89JInbeMzTrnCwqusSFTYVBeO0YkBx+ZElfzQ3i1FBilly9G4AlDUvwEK88iweWwi6fM6mBOmv65
 kvv98gXXiAS+YzEK4YpEQ3Om7ySYdQV5Gw/k00hE9KdrJUEy2JqTSJNYxXyKxQu7w9S+6cBC9/3JMH
 Z1NyErbkz81uBsenIj5OVOD3KG1eri0LAkeEA4mR7VNBwwkM1KlCQctumPLmMoEXrgMHACP3n3xtW8
 S86uzzIcUjOJuVTNo0KnzqV1C1bzBHkMR+QVtxeB+iWBr1ao73Cn7y2W339D53LGtSBCpjwblzXBYf
 Ek/o8ul3YsTPZA0OpLHu7hBUetq6VmlZs6PeJurvWrWmFGO2Q5anJx3M9SmKg9Vy+RlG4YNN3rtf2N
 WyLQXzgq5PiXgBVCx6u9vXCHpbYFR3cdfToD8kWYjE9EOrNMeFZhuufVvkXA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Document the Analog Devices MAX34417 Four-Channel High Dynamic Range Power
Accumulator used to monitor power consumption of portable systems.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../devicetree/bindings/iio/adc/adi,max34417.yaml  | 103 +++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,max34417.yaml b/Documentation/devicetree/bindings/iio/adc/adi,max34417.yaml
new file mode 100644
index 000000000000..77934a9baa81
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/adi,max34417.yaml
@@ -0,0 +1,103 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/adi,max34417.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices MAX34417 Four-Channel High Dynamic Range Power Accumulator
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description: |
+  The MAX34417 is a specialized current and voltage monitor used to determine
+  power consumption of portable systems. The device has a very wide dynamic
+  range (20,000:1) that allows for the accurate measurement of power in such
+  systems. The device is configured and monitored with a standard I2C/SMBus
+  serial interface. The unidirectional current sensor offers precision
+  high-side operation with a low full-scale sense voltage.
+
+  Specifications about the device can be found at:
+  https://www.analog.com/media/en/technical-documentation/data-sheets/max34417.pdf
+
+properties:
+  compatible:
+    const: adi,max34417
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
+  vdd-supply: true
+  vio-supply: true
+
+patternProperties:
+  "^channel@[0-3]$":
+    $ref: adc.yaml
+    type: object
+    description:
+      Represents the internal channels of the sensor.
+
+    properties:
+      reg:
+        items:
+          - minimum: 0
+            maximum: 3
+
+      shunt-resistor-micro-ohms:
+        description:
+          Value in micro Ohms of the shunt resistor connected between the RS+ and RS- inputs.
+        minimum: 1000
+        maximum: 100000
+        default: 1000
+
+    required:
+      - reg
+
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - vio-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        sensor@10 {
+            compatible = "adi,max34417";
+            reg = <0x10>;
+
+            vdd-supply = <&max34417_vdd>;
+            vio-supply = <&max34417_vio>;
+
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            channel@0 {
+                reg = <0>;
+                label = "ch0";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@1 {
+                reg = <1>;
+                label = "ch1";
+            };
+
+            channel@2 {
+                reg = <2>;
+            };
+        };
+    };

-- 
2.34.1

