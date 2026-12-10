Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889809;
	b=JAYHyNJIDWOR5gTKjhL3WeeMv+Wy0/zBSeT2uzaaNoL/1WB+Bsk2PrU8vlVfb405IwiX
	 Tphvhkc3cO2KlJ2I1gul+fLgvXup/db8NVXYmnjI5PfXdmpNal/tv6h9bpynm5DCha9zo
	 C3HeH0wfandfs4xFTuxwwBhu+/+rjnqi/lEqijUXv1QufdOiVbDSg0uq09gpTonjwZv/g
	 mIF1JvKenzngqlk/YeRqrs9FumP3RHu74O9SRumV++99vEpWiX+h7HCv79l7TXonoTpic
	 uxd3zthCIJcK/DYJcDS5k7/5QjQHUUSyI7uAWokovUhG9htlnPsoqsvbJ2cea2WiTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MSDo8n3hl9GxDNGOPWmty9H+QZ2XLOxd5s3+btHeZus=;
	b=0vS56IPBLI1H8r5/847cAD0OQAGUtGVGxWIhfuDb4vdirj2EX6+5sSAeb7oNbHaEy9zc
	 Utzyfo3RGEBucsVJNTDw3QJi6Z4SPd5v8M9yH6K8xzNone3+GeVJ82YMUDYn0KTCA8WXf
	 wEB5Cndlva23I6VEK782KPHenoCETxQ10xrMwIaBcEntC2p+em5dLZtzqcitK1fZvC+nN
	 uZSRUlO9XLDvALMjNf/+iuw0+ZLrTCzwWsyhyYB2Cu9yKG1lWGTYTCmhyg64O8fl+YBU5
	 oEBMbK6sLA6+zq27dXABP7MKszZhdRVfQ7UFaXssXhoScw6rnSoSFGP3Aj2dKri7ykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnS6AivK;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94216606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94216606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnS6AivK
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso443443eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889807; x=1797494607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSDo8n3hl9GxDNGOPWmty9H+QZ2XLOxd5s3+btHeZus=;
        b=GnS6AivKeTX3au1CAiN0vtI1InWITwDdMxoPca0IifgPEmVRmFAFb1MdPAV/RmwN/a
         gmhBfOrvFfQsjyhhxLb0F4aRZHIUTCtt+PYvJDXZ2AAguACAJEv9zTOFXAR7GZHAnTsG
         juS4+33xQgHgdBnOdBAKhmlN5VdfKdSRPENzekUsGUjMVuybTCGzUKWK/MtXbDdab45D
         uLF4voVQFFz6Pgy9cGR9WxpbZYaZKAsFdo8hAi6fN1ofzACOqTlUcpIwls3wPQu00JK/
         1wsjRb/V9xOo5i8lIy+/u7yCu2kNRPQnTyWupLN9DfmEBJTLQw+zCDDWGghDf/iFI7ek
         s2Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889807; x=1797494607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSDo8n3hl9GxDNGOPWmty9H+QZ2XLOxd5s3+btHeZus=;
        b=2WiG9kPZ4nfB0VxT3utB9ckIyFfUyMri35eqGkqh1XB+x1pM6rjwKZGIPWJ4ssNa4B
         DA6WcP7pljrE2J6eneQfUMbJpW23CRn8n3i8DtEYbcyJqheGkhzlrBT+aeVv2gxA4C/j
         us/ZKnxLJeaV49MT35e5LuSqAN2MBnEEZfBwtjmO8Pp8rgVii5AQoFAY70e93HgEXJxS
         kCr8+8HBEplIox1v+3BAFiPASKNZuLRUvC4GG2TLphmnzbCbUwRS6y7NwZtkHR0ntEql
         hEHwOY+Ch0glKgrn6V6p1BZ/K8HDcZSLXAWpVsb+gIRrOw8r1aulFFGEZcUQHCDc9p7s
         +KBQ==
X-Forwarded-Encrypted: i=1; AL+hErHlKLTxB8pA7WBVW1H7SNwrLypK4KXKHV4XVNd2IHJX7WO2/3BibUr9SxBld+YxgMwP9SsTJCrm5VQLXTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfs/nILIYxDS3ustLH053LJpcrtTOLllHV0ZihPdutah9alnyY
	S2NEnUstavc0pZlznZqeemenqd28Q0oBM4p9d+OGSAMCjhzANC2MvVrp
X-Gm-Gg: AZFdTZdLtHpOvp9JPHIdYcBUthwfcmU8dBWy3miw20VW0ypfAfd3r49dyXr3/qzpXVw
	zEWfelx+w0GKF9xgNUjERey2gFghK3Ax5dnUf5+pOPWiZ7fHQTHAYjvg3lbGrhk0DU6GRlcRrjt
	AFWlukj/4aEDPm1XV0olhOoAGoC8j5rNm+F+CI38ObKzdN03cudDryanS08XJ9i0Zg4Fo9r9jek
	XtQLO7KzSCnqctnMoArRY+SsuH/7qTXqiM8bPLkvPlHUKCc0BRTU4VzUIdhJdj3bfoJrINOjQWT
	hi7CLkP5wc+veDz/mGN+mnWijJkurX51gdnmre8YwFANbDWiN6KfhTCQufkVJCjHbdo6krh0yIQ
	KCO9CNGPOMzWbrr02UbhAt5cqhlG++SpJZHEpIApwqFf6jxdRoNvfcNo8w2IcnEGak2fqVl6HTC
	5VNs8og9PfwhjQM44DnLKjMCEnBl0RsWfNH60OEsZYOApvE4bywAhEeTv9YGGXqliDwL6bXgwos
	lLtwMyXdzM753I1yHYa5fWuXKTpewdYQzwnY1a0GOMy3qgF4HgoKa0K5oYlTwcfcriiMInAoVqr
	R9xf6gasLgN+asA6KoQgwOtVjf7xmIbesrfq
X-Received: by 2002:a05:7300:1c1a:b0:387:474a:c46c with SMTP id 5a478bee46e88-389bc32a70emr4995054eec.12.1796889807330;
        Thu, 10 Dec 2026 00:03:27 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm17651748eec.12.2026.12.10.00.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:03:26 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 13:32:56 +0530
Message-ID: <20261210080256.479846-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Convert the Nokia CBUS GPIO controller bindings from legacy text
format to modern dt-schema (YAML).

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 51 +++++++++++++++++++
 2 files changed, 51 insertions(+), 27 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
 create mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml

diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
deleted file mode 100644
index c143948b2a37..000000000000
--- a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
+++ /dev/null
@@ -1,27 +0,0 @@
-Device tree bindings for i2c-cbus-gpio driver
-
-Required properties:
-	- compatible = "i2c-cbus-gpio";
-	- gpios: clk, dat, sel
-	- #address-cells = <1>;
-	- #size-cells = <0>;
-
-Optional properties:
-	- child nodes conforming to i2c bus binding
-
-Example:
-
-i2c@0 {
-	compatible = "i2c-cbus-gpio";
-	gpios = <&gpio 66 0 /* clk */
-		 &gpio 65 0 /* dat */
-		 &gpio 64 0 /* sel */
-		>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	retu: retu@1 {
-		compatible = "nokia,retu";
-		reg = <0x1>;
-	};
-};
diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
new file mode 100644
index 000000000000..b73acebe517d
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/i2c-cbus-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nokia CBUS GPIO controller
+
+maintainers:
+  - Aaro Koskinen <aaro.koskinen@iki.fi>
+  - Andi Shyti <andi.shyti@kernel.org>
+
+description:
+  Nokia CBUS is a serial bus used in Nokia Internet Tablets to communicate
+  with peripheral devices such as the Retu and Tahvo ASICs.
+
+  This binding describes the GPIO-based CBUS controller, which uses
+  three GPIO lines for clock (CLK), data (DAT), and select (SEL) signals.
+  The controller is exposed through the Linux I2C subsystem.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: i2c-cbus-gpio
+
+  gpios:
+    minItems: 3
+    maxItems: 3
+    description: GPIOs for CLK, DAT and SEL signals, in that order.
+
+required:
+  - compatible
+  - gpios
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 0 /* clk */
+                 &gpio 65 0 /* dat */
+                 &gpio 64 0 /* sel */>;
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
-- 
2.56.0

