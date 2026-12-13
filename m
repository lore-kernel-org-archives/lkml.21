Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161116;
	b=27eBRdeaf6bPdFXosWrWIaXmHKZnpD01G8d1M/p9s0JbLd1ezh8rXcM2gtFGtlcb7I/5
	 EIIA/NSvqSse8qPU8rmmoWQH0XnQF4Re4pLHBM5wuPQH1EoxAhuXlc3GUS8pAlLc3/Fv4
	 U6phsyN7vXPgZXx9pouR9zvr3KMnxKRkwDDILece2DVhzz6mL5GWYfqn9HQX3RIUKvBZn
	 qJrwx3DMxwNwVh5wbG7TY4wQpRQhZOBQtRmn6yeYn6EKQO2fWuazb6PhbaCcUgVEC42PO
	 F6dUK2D7e9KXs1iY1RqKeu3oI8V8jhyGtZDjJz6+GHQaXd7l3rBgaJ5PZa7kL7V/ryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
	b=aAkxOd7eoZvQipdF9xPKvQGe8ty8X6JAu69ObQEsr3/Jb8CS2qtecxC9pSX0wr/d1w42
	 inWg93BUqI38l7J+Wn9T/eHIjfxJYz0WmKlA1ayzpO698SLvdy/WcpRbn5sZRdU/BBEIt
	 SGHX2wAW0td86x6OcSlg5vM08ZDzgajmG3dutGsbBf3UvyD/67gs3SJJBzoLxzvQzwq8S
	 vho/zEhyWptxNMLN5PzfY8p5OPX2Y2sxiqym+b1jAxkSWUVPhBn5QpPKM2nNnYkFZwE43
	 am/iRGVDKolbx4t5y86yxPBotUB0p/pq1Xk+7pNlRIssOz//40+T+XKStcIn1reWd1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73329606A6AD
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73329606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso19099635e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161114; x=1797765914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
        b=1ZNjQUbyeTsVzJU6PSh7wXzqnW8Y/y8xz0A+oZeMOLpT0Ti0YjTFbLXPLYe/UBSPW+
         RjQakX2YgNzchpHGoQOSsM5tON+uDxBLtzj1rj5MuscD+AQCgi5DA36HPACsSmfP8E5H
         xasZO5dUEW4sSs6IBDSnpx6yaWPEFiz3CCceVepnaEndDVhytQKEjmUKQAHTrLo/elkP
         gbMy0Yt9kn4ExI3WO7DThR691VwfrIChZ17PMYzvmFYwuIrStjKG86EGQQK2m+OcR99x
         u5h3Uibwr8MVX9+NJ5TSI4TH0Ujo1gcNHl8W1I/B8324LlW1OluK6yRnjvH7H1Y7ml6D
         u9XA==
X-Forwarded-Encrypted: i=1; AL+hErHdzsWqO0OnqsUp6f5g/mMSPJoIOfWjMi4wdRhJ1Ju82bF2q3KsdCtr0bkv7Z1mD8JKwDTxbKKj1xeNhmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kQhUkRBNgEyIn2h9jeHhARQRraXhu12kk/BvgIfn/3dj/fGXQ
	Qp9NDDhcqYyrF8DQ2LbXI79ld/KHAiw0YTikBqteCHZUQLa+wu7tn8vi/vdYzyzV
X-Gm-Gg: AZFdTZcUIrH9jguXosKOhGohfBqluT1Bluekcd0FF8Erlx3GPun9EMr/NPzXrIEeCU7
	/PKhP2Wc5ppLNRjkXvMHaUhZM2X9g0qqPqjntmL3iZYIgb0u/4R9A138p/7erqeY+/26faYPZdZ
	HFXl1K7ccTuPADsLiDRbwV/rVNGgSufIbxW0ObrPn+BWOGkSH0rLOj333GSuBoI+5GArWRvqmbx
	jB22nOB92/y3UMOTOt/U9e7trMyn01GG95QtdVKXG58PVQlVvqxnojiOy4E+4/2c0qZzPXZj2iL
	XDxpLESYhxOr/LfELBFumwIH2+4S9FA/fYLNvUveGp1UpbbTiUN9Q9dSeq1tBB/Fvq9kaLiTj4L
	oAeKGjXPRJoFeoYktz2/0NFRwey3uj07hC7V9u599fGO6j6k5gqv7uMP5/ce0X1TMbI6yc3UMj5
	77ON5oPsMwuwFna8fZZhsUZPaWf+iNL/2nds0TCSJOe25SZ//7WHCahhMSdyjnauZo0E+996DjV
	wIwwaKVZfTzYTbYjhd1mKLAQz84+vS0BMc+i8S9dKqEzts1Bb8wofz+FQiNigH6Pl6z2rz0s2PX
	eS6IhCrtfxVMEayr8r1unkZqK7dkJrYaeSEMh09RRM3fxLahPUNtQcp6vPVygjr5tzqfe4oSEaJ
	6TMIWTmLMB9VSblNFgq/DyWnWXA==
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr54526445e9.16.1797161113804;
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 03/10] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 13 Dec 2026 11:25:02 +0000
Message-ID: <20261213112510.961141-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..7fa0e5e784f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

