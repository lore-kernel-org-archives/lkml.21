Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900492;
	b=nOwiJWpq1uuU+d8tJo4OzcCwQU/ifPLL+vYIwbI0jSjiJAnQIROXYNLXkP7XyWrkEIt9
	 CX6QXP9UKOQGSIn7pa4EONqiU7BJG3SaakwMtc77WvapXqoQPiH62p28BfJc1GSMlgwZX
	 /SbbDwDLM8QhNrJ9KEwa1ic1a2CV45aCkaAjKcMEx+nY4B/PLUXoYdFumrjd+KkcY2giz
	 GDQ+PXKSnSNaderw0UQJiSk6b2+YgHj6D0iNHONCaHo7XC44q/LIgIy1vOpzAbnHqwxM8
	 UWr5TgIZeUFbYoJ7dWvD5+ZYR/mZ1VV5lCbXEi4g3e6vqZBcN5+6n3eLoKJFSiA2Zew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
	b=LdYQwHEbqLVWT4fXWjhpuVVPCt3p/Dxq++RvHSQoO/8rP4F+WeEThDM+F+GQDmjipJKh
	 krGXm7QERDY/v6cKQAlWx6RQh5+RfoyXDD0zeV1hoTe9vZUjChHFk54DYXb+3bp6aGuzW
	 UZpFj51+X/mHq8zQQCbT0Vza2wJ6EeJulouILm/hqKH/wdGauKVVOexlyRp2hWtFdkijA
	 hTGvDHAZ3L05GRvWJ1ApH1qq7PKljBPPn2/DaRMz8hIgTjpKSu3yTdFZOvP6n0RvmwwsW
	 4ZvO9UxNvPm2CsaebIaGjzlZ/kkoEwOnUFMr6yUz26PRwyuoZcq1B4l5KyzMiU23SsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X33sQEK;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B66A606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B66A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X33sQEK
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso673757eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900490; x=1797505290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
        b=0X33sQEKweru5+6lcCwILIhbaqtZHNjaciutv1dr/S0y/9NqUJs7Yo6ToT7hM42c8T
         PiifE1W54GroycF67dr+mk0afAzjL9z3wa2uedMFq71XgNNyjE4AEvH8qKN/jVW/8Uzt
         3wb/c6WgvwA+vVGbqAbm52SqKUBdAa1bz3kD5KthyBEz/MnoJX5qsU7ICEiWHJj2/kB5
         4W1zaKv6EJnBkqRZ5qf2Mj3xtjppsdQZs4pzm7r66RwXE4fUryjCQLqcLcxroMg2bpky
         EZKDmZNXMFf4ZmjHI/Y8vbN0XiXEz8Wl/uEOzB+dOfM0gtOdTeqVYriM2O3gLnO4HgNe
         FFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900490; x=1797505290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
        b=kfpijMjj+AL7YATtFstpvC63c8BXujaww+f8+XkGu5E+1ePwCkXUDgHkOiIXvUfHLk
         BJN4jxPQ5Gp8Nlrfta24k+vnN2OhaKCWwNwxW4NJfNCyLWNfM3zMLoqZ/qoJZyX15voF
         UYwWE1lbDtHbJmZx1GOhPy4BqJ1x1dz4OIc4Oji7ByqFOJCyNW902FmBNhMa8ihNmQOp
         6HyjlmviHLZWF/ZBjDIoBgJJ6cP17AtTUjBC9crmK0HArAubEkJS0qtZ/FFS9QSJ8UhM
         CdERwo0EjxJ1COdx+RVsOlJEP/cm1/C2WcMux3hJWYv8kwwoAgbb2A+cgv4yANQkomls
         nGZw==
X-Forwarded-Encrypted: i=1; AL+hErGqDjimxd8aoNaom82Zn9ksbH5EA/8w0E7qU9u8A1j9q/vta8ZlNHD2Cj2hloxNxv7YozupxdDRflljE4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt4XOY3f4yZ5K8NwAEd8rHAtiGsSrS+VYAujlddQWtfhcJcOb4
	wVsaSBUdmMOIif0COVgdrUKHRYP52nO+rBrHHeEC0szgOALfxdN/LxMM
X-Gm-Gg: AZFdTZcaCLkC9KFC+2UC/GEebKczpFvsM/UJL4iUqD5YlbLT8gzkAvsX3EJ1vZGLe9Z
	7iRPUoLp256B6wIFfna95jt/Eq2PsWqBeTp8ibxgAZqcEkRKm5CTQ/bhP29FiiYzhhtvMjQ8FsG
	pbc5o8DFrPR30mGOGx33JkSdXf8RmqIopmbTnz0eefMjB8jPBkNh8KU3G+JcABWVx8d4/Y38VQD
	qQfJOq9eR3XU8LPhRSJwsDvmeCdsPMdDISTU2gRSxHu2RQ3JVDEe4O788GS/ICrfDV+tHuV2JwC
	A5xJNaM4pJLveM2kkOUEIp0rzK+uChzkzl+J0c7uVJsIsa/oJskJYAOgFYsRpgbNE7cN8NNkEnM
	LZctP1zzFg/yd2tsDOwsL8OooTWGjGOFXJAccuUwDHhJGcINZi1taHJlROJkDusfYLRShEYVJku
	8QYXWv8Y7/YbN3bB4ditWDsj8YQJqqAdNCUWKTV78CXmrMKu+Y7WzUOrd9zbmSRDwcv4zVgSXIO
	aqDudtNpjZaAsT/DY+ivX0EB+NTqh6a2yNtKrYVRNJ1wlsPPa8XJNmqEt5MVEE7KQFhIJyBCHqZ
	jNjSBPHZnXd2eDgbbcyCnboQ+YVKm95ULnJ6
X-Received: by 2002:a05:693c:810b:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389bc3b2b03mr5568744eec.36.1796900489953;
        Thu, 10 Dec 2026 03:01:29 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm19567266eec.12.2026.12.10.03.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:01:29 -0800 (PST)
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
Subject: [PATCH v3] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 16:31:04 +0530
Message-ID: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>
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
Changes in v3:
- drop linux reference from description.
- use GPIO_ACTIVE_HIGH instead of raw 0 in example
- Link to v2: https://lore.kernel.org/linux-devicetree/20261210103020.539494-1-ankitkhushwaha.linux@gmail.com

Changes in v2:
- fix GPIO specifier descriptions.
- correct DTS example formatting.
- Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 54 +++++++++++++++++++
 2 files changed, 54 insertions(+), 27 deletions(-)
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
index 000000000000..7f1882f774ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,54 @@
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
+  The controller is exposed through the I2C protocol.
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
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 GPIO_ACTIVE_HIGH>, /* clk */
+                <&gpio 65 GPIO_ACTIVE_HIGH>, /* dat */
+                <&gpio 64 GPIO_ACTIVE_HIGH>; /* sel */
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

