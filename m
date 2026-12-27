Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346790;
	b=MP7SlJyy5lEYn1en+SOaR//PUJP5ITI4sFvCheFTqTn60mPveTlZ4+F9KUBnKwMnOLzS
	 dpFS2ReHwrHxQI2vSmo/m0IdEDuTIGJDCMLW/M8aQw1zD5UriVnabkDTfEj7ZA1CojgK4
	 2BXqt4mt4pcuTLJVGZ70JAnTl4y6wNmiYEcV0fQZ7rckbZAc4353k6VS2FYUlvjtb1WVJ
	 i2CKh6+VRJ+v1sYBxTWZDcBaUJ4jKoighGKnaK7nsPT+SjhtMeF/4yBy1QwpJDdQu0bHm
	 U2nPMT4Ag1o/8izhsGy7ee82PNKJmIrel3OctGhz3hAdPhp6qnjhQc0XTWICg7cXL5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=z72D1PN706xKYJv2neaAmu2Hd0sB23/DdeL5oitQT82BiViV6bmAQ8zyjbhuBOOg+anB
	 mtKkXpN23ZNjDRTqez+eC/j42GC+f6WjRcGq+/yXYL8kxCJkghvAk5jpKls6ztXZI3yQ1
	 qi2cclXRAbpNEU7sL18SKUws5pu9W8lnY2aDIze3QA5sQA3qSS4h9uSIsOiX22TOhG3CD
	 aMRbdqqA8zLAgyMRZvN3Mv8hGWKnENS+P/5E0EjBibNTTVwIW9I47FF4pyRRhTi6/C2bh
	 SfQCxpxjAtreBt0wZFoNXt0+ohO+LSIt4S64hR6rVhjz0D0yl7CWusrYOlIza9OSnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9743A606A68B
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9743A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so611605f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346788; x=1798951588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=vyDKn3vOoXZnVM8ohlAQrZYNAuVpNvLhfPbklcLtz4nIKjjFc8LcmqibVKakeDf7jg
         MF2leCleFlG197JklAtBGFXIpy7kZkurLLkBVpwUNJrEJGvLtYeTo7YfNrtTrUSAotMJ
         m0KMIOvuJH707t1QZhwu5ziU/d9sFq0YRzCqCO76slOySJNSAV4uv01ocFvP1useaY2M
         MNAyYklMQQmhDpNfgItDWPWJIyVwKyW4G/v3DzrHMxAb70gLGK4JeTXrLd/1ZjNimbAR
         1q5jBHy2c3UjD6iXGCllxK3agSEn3pbng/XGwTGOGb9G/pVFu0HTULnGRgZ8qaxy6b6/
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346788; x=1798951588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=t6sDflL8VGy9vT/VZI95mkLp2Vocn+E2w4z6iit+siIRN64JQolLS/F9lp799MXtTj
         iRRPW49nT91YOIjpdz4s+On2YP8Tr8mG4pWYZZCQf40EEoZbG/MTT2a9kzRtraXIWIfD
         Tzuw/icaT0+xrYysrVKiMIvO+oYCjxBgSEX8NOpigo77BZS80tnbqURZX0C5BIU0QFkT
         nJFlKUsdwNv/mNOTpCh9KEQPkwCmoGuthw7VLF0pBSkEjfx7H2UB1xKp5jNy2QKwNNOa
         sD7rlacHIQ3RhDR4l9n49QRLnpM15ImRsBi3dRzmfIFgpaRQb8XZuzfOVNqTLvZmmrnV
         KWaA==
X-Forwarded-Encrypted: i=1; AL+hErFS/EFdrYAsJKxksh7bBgM+zXRXKlHn1ZhKIV8KtdB7S6ae4QPUtOpviPCn+/xCbN1CwMXy7AX+U3/zBmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnIPCGKw9hiqawrqNFsuQvBsTGYguYFmSL5qacRk5XCJjWNZtP
	udRqHXg0M3+21S4g043YC35eW/4SBdlpY7FGlh4C4Vf8Y/2oX7m2OT6y
X-Gm-Gg: AZFdTZcSoWeyQAbyJKGkHjtZMv8Jh/YhrFG4kYAU0/Oflvx9R3gQwvcIu9berp+nwP9
	hUQRDEymOLrwSD8LYUDg4ZWcF50WY3uCAyZBJi7LjqAjyP5PRYse0odmgeO5b9UTveauiF0cDky
	FKk6yIcszx9odHoFFXTICJwVhx2NeuS26Smv+GGFnCdhPpcVOuHtD1/SrJCp/GUAYForJbx4y8T
	me2hJj2WsciVNLaLk8EeALtY052X/mqNoPOZb0MmZvAPadjA+cjLQ8r041ADAKpyKYq5nOUJCLf
	owOqn4ty6Xsh9gJPQT3XOksVJuPvaTMHBG44C3bTXWThwoHlfG6ZZBnKI7ufKAKH5pWUBZWWRrD
	OK9CkoSXxZLLaIeZ9prkV45UvtgaYvFJSJ+DaAb7Xe+BNh7YLbtUzde55SnqkbKCnl6lcVtcOWL
	JGU9CbwsXtpSdfPa6dic4qezPZs4m1jsRGIP9BvXT2Joe9D2DHa782S+cWfqyYQDiO/6TGXnAy4
	M5lCFL5lCyI2YjtebTLnZ1YsGmomxZbdCsFv+8fQ/lmgVBNaDtG82cT/xb82qQg+6tu9OG880Yx
	uZ+w+zP4pXLyoRaqlxTn4S013/7BXQQT5fJhkdYQ6n/0BWAaHb1577Yi/rFcrikuQNUGALSlxAY
	iKeAh+ZvGEQxfDI/r7Ju5s2aO6E9tUdv6sI3CWzc80/mn
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr8262589f8f.8.1798346787987;
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 05:46:18 +0100
Message-Id: <20261227044623.20952-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

