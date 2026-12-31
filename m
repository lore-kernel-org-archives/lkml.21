Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798726632;
	b=T7FAQSFPtEdG2p8VSnbn7/PE2nqjL0byykZKmyLZsc7hPItssTB7Fg0VepwPWPtpKuM4
	 mAF/M+y2cN2HYqzSFuicVJRYXrlSXlK36Ynia6jWixdmif/sN4hKoBWlR8olYUBHhDB0u
	 DbE1Ry6ygTDWkB80lTF6BuVzE0QfeGJccvwCkXgmXk+v5aATQR6RE4mlcP5+/T2UTT65o
	 0+W+1fFeAHGTul7G3Qj3ueHetuHyp+PnqR0nq+KduC3TeU4iG4fScTOLMDGhKKtq/Lsp4
	 RnV3yfT57CsWUM2Mxj5JYSHrRTPN/BHn9NummulnZSz8rhKz/NUYKA4IBrncxzAZfnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726632;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bIrHro9QGXFYuhtB7wqlmJcJqfVL1HNjOiyu3TV5oF8=;
	b=H5cfQa+5dybGkiFQXVDSt4tAATD2b8+1Zl/Pv3dzpggxZPERe9UVEC5FS7QRbvMYi5kg
	 eFVMDqIVR5YqVMaiTFQDT3FCXO86jBTAeJ2UtiTvCVuKINmEWrJ6d/2qmE7kqItyLkmyy
	 fbzCH4FdIYzn/ZXtpZo6lUtinLFhDEBJK2tfbIDzbDnHm1rJnyuuYqFt+E6RJz5hC4s5g
	 m4MBaJVXvZfaToR/fjfaCy5/a7W4E8Yoq8sEAD7cO23DAUTtD0kIKuf4fK8wBWRbVqkLA
	 lwtlvX1b5Z/0PZ/ogtEGM4E0mDeVNYjlE+bwCBsP2OQL3PsSo0QyFbvU6U0xj2U1RDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nRw/77oJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61128606A68A;
	Thu, 31 Dec 2026 14:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRw/77oJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798726631;
	b=jKOZehjQlS/OScAVAq7csvlULL2XWe8glNMuxrSlUUD7CGd9BZsDXQa0miKqKYpBbeR4
	 ZqoeG9WyCE+/rrBZ/MI77zlDEJIzSxLyO3Urt6jkGOFmh2PudyhSarOYDQcQKpAvl/Tb0
	 dV+cgCyiivXkkZbx/gooLpoSVXzqguQ3ipHFtL3NSgvfJvu83JqzltwZRHZofGiZzzTDE
	 mqSm8HdD4Yke4aI4vzgLKQJDDWpYZNJgbb1yFTFhBMT1VVtFI/x1dPRyszJIhbFgHpTFq
	 paRZ6+zAmgKdA1jiY1M9OZ5mmQ9ITqLbVHdgyC8ujYddIysLiOMOuoMscivHeJzxOfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726631;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bIrHro9QGXFYuhtB7wqlmJcJqfVL1HNjOiyu3TV5oF8=;
	b=LbzrqdtbEYjNmwgFxIjq98Ay5uRiC3/bXEMMr8IQmm3vLX3BItTyo2P+izDKUhUZn/JD
	 Z1dv6yl9aOf/1IRzEYgdy32PkGYm99eDU+zxYhb8t8bLUJLz4WbSXmx0N8B2RK+bpCYy1
	 hV4JGbkCGwbyjN7QfETGSSaQ4JoUIxezARr0KGg+0JskchZwRe6E8SQ1t5mFjQCHwTvwN
	 Gdzl/6IxONSM37KbH+lhYOauONDSOHOTH1Fekl29LeUDHW/uYw1KfR4GzvFFIPK2Qf9Ib
	 tjQjOM+JE0ERskbJp/3b6DGX/QVI8WipaAYJ2zw6WoiwE4IaB2czQ2VGwY37gHX+TMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7145D1F000DC;
	Thu, 31 Dec 2026 14:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726631;
	bh=bIrHro9QGXFYuhtB7wqlmJcJqfVL1HNjOiyu3TV5oF8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nRw/77oJSOn0abtlMMFQ63zd8ZILd5u0ESjyka5pCqNzLxsNRhWwyQq2yKIiBsaSC
	 TtS+/3y7Z1KZyA/Z1pO2ee1xci6FiQBCACK+tlSE9GDfpm8g5PjP6ERN5lV1zyBQDR
	 IJI9E5zivE53bvofjujkh2R3LpVsV2tSpc99HeoPFR+PLHjp2+esFCxIkttNcQMTiR
	 Ft5WVMNy/jj8+SOV0cd9LzcbGow0MUyWQS1riRriT50sTwntRE8rEcqFVVigc+O1kZ
	 Wux/dwOePQHWFpjFILLxuEFof3sHDL3HEJs+lnapHIUBb78cNop/cNJ3d7wICqXAE0
	 8R5ZxXaVHVaAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F32B058E97;
	Thu, 31 Dec 2026 14:17:10 +0000 (UTC)
From: Yuanjiang Li via B4 Relay <devnull+yuanjiang.li.amlogic.com@kernel.org>
Date: Thu, 31 Dec 2026 22:16:25 +0800
Subject: [PATCH 1/2] dt-bindings: net: wireless: Add Amlogic W165X1 Wi-Fi
 family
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
Message-Id: <20261231-amlogic-w165x1-v1-1-547e6d36a35c@amlogic.com>
References: <20261231-amlogic-w165x1-v1-0-547e6d36a35c@amlogic.com>
In-Reply-To: <20261231-amlogic-w165x1-v1-0-547e6d36a35c@amlogic.com>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yuanjiang Li <yuanjiang.li@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798726626; l=2959;
 i=yuanjiang.li@amlogic.com; s=20261231; h=from:subject:message-id;
 bh=apMQij8K5un10C5PBWrKBJOm/Xs2Bs4iY/JObZc1J04=;
 b=QAClpxbzbnBuNHNTPkMmCxzMWDFKNldffKRWjyor3nhrIKbR0Zax3ML79LRAenAtZkyq9xKcv
 ZVCWnZrz2x5A8Qoq7XoYXnXazc2hfOk+DK7jy4XaP0453mq4NbEjVUh
X-Developer-Key: i=yuanjiang.li@amlogic.com; a=ed25519;
 pk=ufEk4kD2Osp5lVLYZEa4mcIHqsisXGf23J0wOuS4bdg=
X-Endpoint-Received: by B4 Relay for yuanjiang.li@amlogic.com/20261231 with
 auth_id=2061
X-Original-From: Yuanjiang Li <yuanjiang.li@amlogic.com>
Reply-To: yuanjiang.li@amlogic.com

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add DT binding for Amlogic W165S1 and W165U1 Wi-Fi devices,
supporting SDIO and USB interfaces respectively.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
Signed-off-by: Yuanjiang Li <yuanjiang.li@amlogic.com>
---
 .../bindings/net/wireless/amlogic,w165s1-wifi.yaml | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/amlogic,w165s1-wifi.yaml b/Documentation/devicetree/bindings/net/wireless/amlogic,w165s1-wifi.yaml
new file mode 100644
index 000000000000..6b8d10e6714f
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/amlogic,w165s1-wifi.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (C) 2026 Amlogic, Inc. All rights reserved.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/amlogic,w165s1-wifi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic W165S1/W165U1 family softmac wireless devices
+
+maintainers:
+  - Yuanjiang Li <yuanjiang.li@amlogic.com>
+  - Xianwei Zhao <xianwei.zhao@amlogic.com>
+
+description:
+  Amlogic W165S1/W165U1 is an integrated Wi-Fi and Bluetooth combo chip
+  featuring dual-band (2.4 GHz and 5 GHz) wireless connectivity and a 1T1R
+  configuration. It supports IEEE 802.11a/b/g/n/ac/ax and Bluetooth 5.4.
+  The W165S1 variant uses an SDIO interface, while the W165U1 variant uses
+  a USB interface.
+
+allOf:
+  - $ref: /schemas/net/wireless/wireless-controller.yaml#
+
+properties:
+  compatible:
+    enum:
+      - amlogic,w165s1-wifi
+      - amlogic,w165u1-wifi
+
+  reg:
+    description: SDIO function number for the device (for most cases
+      this will be 7) or usb port number.
+
+  clocks:
+    items:
+      - description: External Low Power Clock input (32.768KHz)
+
+  clock-names:
+    items:
+      - const: lpo
+
+  firmware-name:
+    maxItems: 1
+    description: This is the firmware name, which can be used to identify the
+      corresponding firmware path and related configuration names.
+
+  board-type:
+    maxItems: 1
+    $ref: /schemas/types.yaml#/definitions/string
+    description: Different boards may have different configuration parameters,
+      so separate configuration files are required for each board. The configuration
+      files will be stored in a separate directory for each board.
+
+required:
+  - compatible
+  - reg
+  - firmware-name
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    mmc@70000 {
+        compatible = "amlogic,meson-gx-mmc";
+        reg = <0x70000 0x2000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@7 {
+            compatible = "amlogic,w165s1-wifi";
+            reg = <7>;
+            clocks = <&xtal_32k>;
+            clock-names = "lpo";
+            firmware-name = "w165s1_wifi";
+        };
+    };

-- 
2.50.1


