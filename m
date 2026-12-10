Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918413;
	b=wxQ7vFBxdqYUxJbsdGkqzh1M/X1UROFcVryPzRi0KKZQuOGQEwSc6f5zKgXkiXCvVWKb
	 OPbVdGVRT9saCnCf0af7Pg07ovh571P3yGRiyIfW5bb0GSnLfsi/FffXbJLRyE+HCnGgA
	 BNaa1XZPeKiepYlvo1F5XUvpzRU8yXKDLT4xztAEWmiUFeEPHdKKfCiCEM2zjkCY1E2uy
	 mz54R4/jS+zbuyCmgI94NjQBPjdHgretoWMLaOY0sN9SpS5ATH0gwerAiVn7qwfyiYh2A
	 PxlflxWQiT8gziyDznD+2NdbA7Yy7+TCwwtYCg5PbuFGuqyFZn5laHKrcyRcJn7XWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
	b=xKipQEKlX5MQBQwSCWhT9LfcGnhvhdBWBTJvlmjPUNsGylMo8C57cxYG30AyEFzt7ca2
	 f2DQL24XMIcSyEbCJ8iDuoKFtB907wSRtWFa+n8rCy/xuT/u2cdpkjdRvqkED9XYoZ/QI
	 ltp+ISpu99h9SWZ24m/9xiikt41Dd4peOT3myQDKx15XKhGUSM2BxDPJG108v05SMekBU
	 ZlNHzpsjIpv2cmqVNM6CzSgvdibvIm7hdWqjfyeazyaP4wByHS6OIyjwE+pchXyiQL1mL
	 TghVFxMT9aS6ff2RMdCqPhhomTc1VvAKJNSSd+LedYQBtnp6bTMM93ed64VVFUaFeKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qAE8Y/Ut";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A2A606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A2A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAE8Y/Ut
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so5059705e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918412; x=1797523212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=qAE8Y/UtssHoJBKlsZ8btPBycS+/orQRjdkCqz/V2XRBYfm0dDt1hhTgzQvnnLQ5qn
         S52zwjv2fnVbkqouZbKXSxQ9Jm/Z66P30msp3LPCXbEQjg6iwsRutbcPmNYXkEmyGMni
         X5rt9636k0n2eYWnzYhceaRNXjGTG+umfELhycVcsrLjwrC3tg5FK0oe42XD/KTCmgh/
         Fjx0GO04VPOtXpQXudUFpFAxlviauYTw+gdr1i8m5Y4Fw1TfTczx8zZ9ftXQfvBABv1K
         XIZLKol3N3EyeEp6rhUQ1tupk/nhGYTaAs2MvdNeJWlmlqVHBdYDtSXyguDrDqX31K65
         vWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918412; x=1797523212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=ltJpMEUTZB4ZiPZYiiss1LvTM+9bno1z7yYiWr9/wO4rj7eQbaa1ebvqFsv6O5Krbn
         vmfeELbkB7boT7Mv6MP195kW1kpsEq5ihYyhKXbnZiE5NWxFlaapy43aapiuoFHBq7V+
         JNclgB6uMvuNyczzqdzr5EsOHpoT58lxm3nr9rvRFYqYrzLmMqRQ+2KPQmaXtCwNttm6
         dMBI1AdCeDjbIp2Xnsp5ahWDoKUTQl3HPDLmvfyikMnbCYL8hBNQZAM4e2FdUHS1uLay
         k1/806xNCpyb2UrylYqq+G8E5xRo16Z7BYlyIoA6ThSQn8lB/peYn69bfldkIk/FFnQ/
         mDuQ==
X-Forwarded-Encrypted: i=1; AL+hErFIb3Fm94QLZAu+DtINkmFvm6aL4EXtCu9DTwgqZZYaNspVo7HKuJRucvHtBf4JISOZgozGjdtc3eqQi/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6DHOWLK+1KnzhKe/NQXKwrmlYqr//gS4XmSJeUEjEJ+x7OA9N
	YAoqZkyMVX2O8Fqv+YyFCpK8Pl6TShH9eeicqI0V4vAgi55z+YoEtJoT
X-Gm-Gg: AZFdTZeRJXsotDp1KhiP8kmUzfGDlBb8cTJf1bwDNdUnDIZJAebe39lH/BqKaW7c7TP
	AuB8vyiIl8af7GslSJEWmwYB/x1GUP0Uj13yxoEQJ3Ht1+ZxAS5O94lcYnUaf13kivLrW/3IDF2
	z5uzaKzJEd914NgHcKYOGt2HMIPNuIOCDmC/VXuQw0hlwoAqyibWwuv5Y5HpIl6bfTrJgp7Pop7
	YHGxiK1ni4U01keN/StE445+LPVN+BV4CBGdzvnSh9Qx32q5Bb2pDgLx/QW8UHOA+XY2u/c0bU2
	LopuO0MoW91Smpzo6Ja7GFEYF6RWf5UiLIcieV6D0jQIRHgZ1Ors/N9SYRoc4h3ZaCrbrtNtLBM
	UvTIbsd3xYBTm0PRezaHx7J9y0RWUQkSConxh00KZOoWjlbT03vEJ/jVi9WrT83d9C41LrhqDtG
	6zYH9rfYgwjoXOW2KBjuthyhf8wr4VJ+oWn39dBdxUIoET1oygjJ67tw+O5PYyfkumJ4r1IH4M/
	QC0xBpTVvrjRLlyjRf18AwQoOm48cMS2Z37hKoP3z0LwzO30m/uMyjDCYJ23EJQL2fJt8Lf4piV
	JQ3WHqMZhAkp/loiPM5YErwi/mg9nMwRf/MAn71lxw7fD9yhcZ9zMas884q0HNK0naPJIwnl1In
	M8TTLeKho7ndeDYgp2ZiaUCmmZJlzdhG9ATpF3+y777Chqu/Hu/k=
X-Received: by 2002:a05:600c:37c9:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bc0ed447eamr113807525e9.28.1796918411503;
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Thu, 10 Dec 2026 17:00:00 +0100
Subject: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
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
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Toradex boards route the sideband signals of their 24-pin camera
connectors to different GPIO controllers. Camera overlays which name
those controllers directly must therefore be duplicated for each host
board.

Describe reset, power-down, detection and power-control as
connector-local GPIO functions. This lets an accessory overlay remain
independent of the host wiring. MIPI CSI-2, I2C, clocks and supplies
remain described separately because the GPIO nexus does not abstract
them.

Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
new file mode 100644
index 000000000000..27fee3defde7
--- /dev/null
+++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
@@ -0,0 +1,81 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
+$schema: http://devicetree.org/meta-schemas/base.yaml#
+
+title: Toradex camera connector GPIO nexus
+
+maintainers:
+  - Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
+  - Toradex Linux BSP Team <linux-bsp@toradex.com>
+
+description: |
+  Toradex carrier boards share a common 24-pin, 0.5 mm pitch FFC/FPC camera
+  connector carrying MIPI CSI-2, I2C, clock, power, and sideband GPIO signals.
+  This binding describes the sideband signals as a GPIO nexus. The other
+  connector resources remain described by the surrounding board device tree.
+
+  The nexus exposes connector-local GPIO function numbers to camera overlays
+  and maps the functions wired by a carrier board to their GPIO controllers.
+  GPIO specifiers contain a function number followed by standard GPIO flags.
+  A board may omit functions which it does not wire.
+
+  The function numbers are:
+    - 0: Camera reset, connector pin 11
+    - 1: Camera power-down, connector pin 22
+    - 2: Camera identification, connector pin 23
+    - 3: Camera power control, connector pin 24
+
+properties:
+  compatible:
+    const: toradex,camera-connector
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-map:
+    minItems: 1
+    maxItems: 4
+
+  gpio-map-mask:
+    items:
+      - const: 0xffffffff
+      - const: 0
+
+  gpio-map-pass-thru:
+    items:
+      - const: 0
+      - const: 0xffffffff
+
+required:
+  - compatible
+  - "#gpio-cells"
+  - gpio-map
+  - gpio-map-mask
+  - gpio-map-pass-thru
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    camera-connector {
+        compatible = "toradex,camera-connector";
+        #gpio-cells = <2>;
+        /*
+         * 0: Camera reset, connector pin 11
+         * 1: Camera power-down, connector pin 22
+         * 2: Camera identification, connector pin 23
+         * 3: Camera power control, connector pin 24
+         */
+        gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
+                   <1 0 &gpio1 1 GPIO_ACTIVE_HIGH>,
+                   <2 0 &gpio1 2 GPIO_ACTIVE_HIGH>,
+                   <3 0 &gpio1 3 GPIO_ACTIVE_HIGH>;
+        gpio-map-mask = <0xffffffff 0x0>;
+        gpio-map-pass-thru = <0x0 0xffffffff>;
+    };
+
+...

-- 
2.43.0

