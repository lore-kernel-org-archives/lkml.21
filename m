Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914829;
	b=SVnq5Tc+IvDHPd0dThlwr0JisIh4eMTub5+GHnOl67tgsvWMT97hHXxe06cSkCdy/8v5
	 SUldQB4vZ69/NjiTF2YBYBNL7KwoshbuW5/zd8iwyvFx3WIZ4Vlti5uGS02Ywa59U/dzm
	 dSi+T/Wn3Ay6fFr7hOFlqN1NlzVOvWbrbpR3l4ObB/dDkEnuBJhvipScEqAVLEwZ5UY4J
	 lWWhPEJwaPW2Zp9MKB4FYExKdSHdu66Fjdi1CX1NlFf0qLxf5+uydZPFQ5NtRBxH4zjyO
	 ktX2CE7Y8fWy6vNgVYNirNvT0RM7LHGF1I/ktut2vtXXs7l3vr90IuFUguPgIpFjHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
	b=z7gC7hLNJmch368Wbb9B0iy8QtPlHzzYjc3cofeb01V+DC4HHrWUItONJE5BLOIg9UMB
	 DqblmPyx2E2wusRsfp58qA3NJzkEf9T81RVyXmtos+2inoeKc11Y5o4qrzNRbMl+twcUU
	 ZNwOqpf2SBI0RP24j40/8bEnxx6CPv7Q35HuvEKhzYxYTzhVS2efTxWX66/3rUKN+F/K7
	 +jnCmaIYAmIapS7PbTU/M/pp/2ROw4/LLtvJusUCiVI6F7420uKcbB7yFsQaXR66v/OHF
	 VDEOXwhnl50rvj4HtFoTiOkuRTP24Z4kr3fsgrZ+lIMTODDXyc06ZHqtf522QQ/jrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGlWMtak;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D37606A6BF
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D37606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGlWMtak
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so1021963a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914828; x=1797519628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=tGlWMtakdUA+RVjwQgEHIQT/mjdWzTFfrB5VaaUOddTbOz7FV75DKMVDTWolgDYS6q
         YfOoAr8g8mWTy0hUx9ycPGW8xHg5d5M0jBwZop8DFo9I0qukOaR6Yn5GtyKFwjARXz54
         rpI6QtrTVSB9Lf5nIliiKI/wBK223Z3YdoH7MJzYzF2R1j4ZL8GuZ7nlW8Au4CV0cshJ
         jqe6pwgpwM2jz5z5F8PNRueR0jL7SPKwZsDBwYIfz93CpvXQEEXi/YfH7f9o77J6DMxJ
         O8DO/IoPavJCTCmzAPfB2aEwx+NLd4M95yL3+RsjT63BppMsmmzLU7QWQYPz7KH0SaR4
         rsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914828; x=1797519628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=pK4ftFbn06YKRL00rR5sqfpjxSb2RJPE443hil52zh8V60tbogXWgmvFNJgpCiMJSX
         ZyXsWdQ7iIJ59RUydbs6YZy3lmT63yAF3jcOvVlfBLs9IWs3+ReCRY0DTdpCwvGtFhL5
         j/iP82swvsA5LdZOgmLm7ctM/sgLo5icGkhe/LLiCxUR9YXWckFhuUOqIauaNfgwKNz/
         XICB+1Cef8nqtsV05QPgJJR08mAmENzXvly+mWjyd6CBdSRxMl/3smqn7JajdP3N0faO
         bn3H7t5gXxu5T60mcEuUbiqHAVvJzJwlqTfdqi9ZxIps1F1aGnjDuycEmwYNX3QgUjIh
         R+5Q==
X-Forwarded-Encrypted: i=1; AL+hErEFMdJew5tbDFfKjgd9h3rQeS36EXmsrXKvwv2xeYDbfKRk1xzOaQd7BtkHzhYGfLDFHSNRTmEkBRb9EsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnBnHOHqH8eSzsNuC0ysLO5/M5pFhGUVdB3Ho2uSxsA6+vno0r
	jMFhjg2Q/bHhhlcqjPrrbgmWU/V798WTJ1FxPkwjBZf/WTfuiJPju7Dx
X-Gm-Gg: AZFdTZexlo+NUI1KqOfmOV09Ag7CMci5c27EtC+5yMQi6ZlbPbnK5dcWO939JcM8/CZ
	KGyNo3FkmimcvL386cr4pzC5dBPdyJJ89jRLqCScVFmhHpDj7QL+fIhireRlUERtwKVZB9weD2+
	w0B6ohazjZ6VhnBo6VCNV6ft3W/+c299esR2EwHFpfJSB4k1TLx5VaDoqlud5uXOGGIm8xa+mRz
	RXXDaFZQin0upPADlqaBbZx+nCwvRrqhoHUySgJ0JkuHmRUd2KNgS9qm0D0sPjJ/9/FVk7PeM//
	RJxkjqj+UuBbl0N4olGtQOGEYaHuMAAetXLzmgkOS/74UC+XAD5Madqv69dphZPI+vWUjNSvODF
	cHTIp9a2FN4I0ImBFZ55AT9U+08TlBJZ2i2rhLSUSA8HO9+q9kPrHpzT37UfY/lQ5fkz8lGXyEa
	8Lvy2rQcR0oVTwL7eSGLWJUSQxvzb3XUXKKX8B8L35e8DM3fuNH7vi74zDrYLGJLTy6Ltp8qL1S
	XBEzh7cQvHuJJiEe5chm2ZVQTHlJ+uaJGRFtVDmfUOsp0uqynZ+DTVq2iSOqVZamA9DK/F+Fes1
	zOA1BRFXuA==
X-Received: by 2002:a17:90b:2e84:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b86f36a62cmr6382994a91.55.1796914827095;
        Thu, 10 Dec 2026 07:00:27 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:26 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:57 +0800
Message-ID: <20261210150003.853955-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
