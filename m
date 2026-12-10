Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898638;
	b=AfVSUipUOJvNHugyYXo739YHV+wu6COkKNbDjJxFXndh7UaegoV9/a9Fx8aKkBQmBFOz
	 EhTtsNZ5opwyhgZVxkOKLozZ/6DFKkv4Km6MNbxq8Dzit2pgRp5GNlrnN8REiOPjR06As
	 9ndJ8HTfvWSpXN+UPVfbfm0cbG5qh9qJascX7r2vMF0RSOCd9GWyXukca3rRyjU7ZV044
	 eFiBqOSzUD2HCnHbSNMduPmSXnlld8cYCY0iKwjjPYQnZdZfaDAEZDcf/uZxnGO2IF53Q
	 JHbQ/RxMCpB8D52YQRrSRebR4pgwv8IaRv2UUK5NK4VbXSwQGF3O7Ur9y00E9UNxysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
	b=vlEY067cPDTGKk3dqBYr6rRt+CE2uOQUooKfVS5O5CEL2rwSasECPF6sjt0ze1ZRhzGV
	 NEJXaYxPJ1e58eRuOcyqIFas8oZLP3HaUQrvPVc/7FfMIZ57b/k9DZLNn5HBEcpyxvl+X
	 xDDobtL+EalIPgt57hNLSFnInp3bp2hHuD4NddL2RSQzpl2L1fa6bOGrYCCUEPXsE/l3V
	 vPVqHdE3ywoo5nfiaTEVw5C1vqygQtPlqKtOrcARfDHw2p0uDkMRRCG5EFQAVgwUw6kFH
	 G0PDr5UN/wqNCed1Q585z32LM9RYrsTdrgGdfCPgp+K+PSnu2vjxZiphaFoIqFPg9CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8JtYeUs;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD76606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD76606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8JtYeUs
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso636596eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898636; x=1797503436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
        b=M8JtYeUsf1aAN9kHLShjWb4HCNHzFx26+jzjdE5BkXM/tQgQN+u+VBxok0WA/wYYmJ
         03BA0iWDcDV8reevwY4rKxRsOR0rJG3WucIWBQjtlsPPGvyA1S4Q7ihyinbB6obH660p
         YfA/YwA0vukOKnBkg1Gzb6/+kpqx6vmwfF34kaS1vlq2tCLGZd7ruaqeRnrPZtrakG2Y
         uuphcdJLRFxNpyJ2TYxYS8IqG0Gixbvy6y/GAD/dcsqTFlT92NTnanHA+N/KVvLxrp67
         dV1MB/fIH5IuMe1hxDT+AEqu7XlQc2TF0YeKofzvFYOWN556Yz0HY9/v1oVoxAJuLeuX
         gGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898636; x=1797503436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
        b=hhR+ox4GYu7gjk0uqnPjskq/dBO19QqKIXoZO975NQrIucLL7WEM4272rWhGRTejIT
         z4WRbyRw0FRgHGPoPX+Ctmk23Sp5SlvbxwHtGSUXDIrj6REjeaIxQcR6pOEwxFEdnNaQ
         ST6usTiunQnzOxNDuZBkuS/M0JHZG9fr5x+vg+DS/RqtqY/5E4/76Sf0AHreTBfQHFHQ
         InvBS6DuCbX19Av2Xbc6oEBgFdyMyTlqea5+ySRl9JSnU/38mlnDajgTEyNaycoQk9Bc
         edahZeYX1+Pna7aPcqFY9YJA1J8wtYwqLse1Qzm1JgzCA9F3qVsQ1cWm4TuwW75xw0Eo
         s3zQ==
X-Forwarded-Encrypted: i=1; AL+hErEFB+TUVy0Z8qXJGX6wYzZgcoaRrVkiyh6Lj0jvXa+tNhgDQyFd3NJyoUKzZEgRHzsxLR76iBW6htpp6YA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/w8Ai6NvAPCYhlw/oaKGkozXO8og9yF1/pZIYFQqFz93hwKekh
	Xw0VgMMEizTja6MO/gaVb6y5wTZv3TGZ+BLc346LEHSicKmjhfbCYT5b
X-Gm-Gg: AZFdTZdUVfUbVWzxuuy0l5DQcHDyy1izyOrKhXRK8QlHqtr6UbvAAPED+HFitB5Nv9X
	aLLCM7Y8cZR1lch8eY/6p8UDHuoLcRGihJLzbQUpa4SLqzIFBFUTfKZNLDcbEN3MlyJn8sO3i6S
	LVRl8Vtw03bVVcd0MmOD8rjnI3tkv1MKSei64gjENDp8Hldu06pILj+dTpcSeunvrioooWeAkO0
	neDbgep5H8nrJg92EN+1CCcoE0JDcPgssN/haszNjQDD+iOS9P720WuAZPAM+xkHRRc1yU3GzTN
	enzfCE03gqjBhFxj/J+hPISIi0oPSrqUcDinCGWc4rQZLzK8WHvAOsHdpGgblg/0adpYSoyBCLp
	ujfEUQCUHSIEtOFH/xLUg+mWH8RQoA8i7JdqXSxh5nFnzXp7kTTFwm1vtidUvrjW2O2+a65b/S4
	ZL2LOxdqaC54Y5P+lFos1XaawbJu4Hj3QmFPXeRZ3WzGjFFkNbIv8/J5+miyc8Zlk2GP/MSixoP
	B95XPeUnvAUux9aVnHL/iROZYWixturZ2eBWgmk/VKUuu3WhZ/LUvI/T4lQoXR0ghACwvoSgc9J
	0BABlX1IvXeBAHs5LVKAG+QtQ4TA8xgMYjPo
X-Received: by 2002:a05:7301:1885:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389bc393320mr5478802eec.28.1796898636265;
        Thu, 10 Dec 2026 02:30:36 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm17997021eec.1.2026.12.10.02.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:30:35 -0800 (PST)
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
Subject: [PATCH v2] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 16:00:20 +0530
Message-ID: <20261210103020.539494-1-ankitkhushwaha.linux@gmail.com>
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
Changes in v2:
- Fix GPIO specifier descriptions.
- Correct DTS example formatting.
- Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 52 +++++++++++++++++++
 2 files changed, 52 insertions(+), 27 deletions(-)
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
index 000000000000..47fd2f872419
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,52 @@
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
+    items:
+      - description: Clock (CLK) GPIO
+      - description: Data (DAT) GPIO
+      - description: Select (SEL) GPIO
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
+        gpios = <&gpio 66 0>, /* clk */
+                <&gpio 65 0>, /* dat */
+                <&gpio 64 0>; /* sel */
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

