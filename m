Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158729;
	b=pcY4ZN1eaxWnbxRZJqmo4ki+Kdw4627E/tP0P3rj3k4ftI8RwSdpHoJKiZ/JzOokEJCO
	 3nF1c6e+nad7C9uko47+QpQEr1eczWUifNF7IGuacjI3+FxeEdiwla5jBD/jNc4BlJ3LD
	 gIA6lVf8UJGjl9PriaNgAiFldsN1WgeKUp+1xQJB69jJ+b2B6OGRllYo8DMIkYA6Ryo2K
	 PX2IUd4ZS1W3Hm/YEXdr87h8FCX+XinKT9n9YAw+dbYO9IUlO9gLH44BoRudOSeV77hP5
	 xuwx66Bxf8keTSfRUARjfPxjrOcPZM58hgxjtFSJcZs2qU44T0gYqVXgwS1/Tw/U2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
	b=15/uRJcavLotfkX0YtgFIF00oEigURj+an3Xn3k8mR6YHpJybMNm/+5hsEe7JdM6TK5Z
	 3Cau9yA6dCft+pRqTBWascl9dqG8pqTc+xQhrRlXBKZQWt/X9zS88TqSPbhcB+3eCa5YV
	 48Xx/cq0VT32BIO4nxLfE6v2HPDXJ0aUaKWGg68yikMLax9Fx5S1LLW7DZc51+XiYyd77
	 YA9nvVvhLfvk3xiz6D4TVvJSRcTiVjmjYze5rL/0dLid1TqrIDIv7BfdHmd1n5jiq5kKk
	 SBN6XEc9+SAy/rxMd7Ph79tI9Li98C/YNywE1vqDiRsBaiCeg9RAWFmeBLwmInj1WCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko6SipfL;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E1A606A682
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E1A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko6SipfL
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2726643a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158727; x=1797763527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=Ko6SipfLHP5NRywyDlEmeyCkHhgdyDfjWp8nyztcR6XxX3czDYvX+lLvbCbl3LKZo7
         MKOX9i5rxKZeH01p04PgmYcbn+2oEsMW4w2bJ7M/eK997dFs/g8kCHXT2pJvBWNuo0Ke
         QX57GVlCrA3gMaWKvkjA+E26nMhHwzLaOMWUHqtae6XVeh9Q0M/GUe8SFPoR84TGxCB3
         GWjchBQBpqd7z0OGMukxUbUfzP1V886NNg5mPZZAgBLAeYWSLZRTgZeBgbIccK6E1mLl
         bzwswk+lW/jpTCiUryGW4Y9EVN+aLM0Kcs0B+W/Lvm0zBDdFHXxmrdeA/oZa04PLiO2u
         BrKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158727; x=1797763527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=T0edjLtqn7J9fKr4gvB27KKg2IbouMfI1bovirSOP09FsSpV0ST1NtMsN8o1D6xxsM
         GtOhp1C35XiotQI0IahrhqtCxEjQgkV9AhmuyYc85NC7ms4fr5Bwwf7DANaTpXCvnTmz
         02jn+Os9VkX80g5gCK11BQtVcN0fvHmRARunM8xibG6G2JOsaB5QgfCAFnD1178/z7yA
         ViRRgd+QIpGj3wiARu+FPmFafQZtSVtZDatrd9Oz05dSM7cjHxqSlF8/ktecph82MuLP
         TFGj+gzBnZEN1xvPPcyVUPZIZy5CB2GiJn5DHFp6LKF+XiorVlT9JylF2PmFgM0RDwRG
         Peeg==
X-Forwarded-Encrypted: i=1; AL+hErE3UdABAmyRLplS85HTBytwiIIO4nNb6HtIfRZukygi9P5zJgjcj55WBo6ySp913eEvLnFV1smQ5GxpsDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIS3Y0Ez2+DsbL2wFQplnZwA26VpOssiHkNrzKrdMAcibSaU0r
	lQaro97JiMu8jFCN1cee17zwY1GoL+v+KVmOv+vnM4t78KI+SrzekTJJ
X-Gm-Gg: AZFdTZc363DRHf8naNJDN4lCQnTgyWf3WCU3eVQSwB5YVN4dKyYquvNpneur35ICr95
	JPa2rmsmhI/pcVLovytJ1nsi4MECPyBk1w6LoMfaZk/OeY1e6l9K37+eBlDid6C5G9/lMJPQLrx
	sDTFGnOQmOMoWrxx0thFDslat8UtZlluKtmcuMiFmocJJdij6wfySM/7o0+vzvMZtGMm6tXVjCl
	DrDtOSG8KftS1muilIEAvCt+A4WhQzStRHX+BOuBLELzyAS/mutNpp3nBtzIWeuGovlPFiByAHD
	HGq/zMYYj00VntHR2XkdBOt3+WJAS3i6X8q9CruUgQs2iiPkytC90hGIILjuPA5Tr5zNmsp9osl
	SgG4cXcd44cBgBPpQWvLR1wozpzXRm6r75cEO7YkAs4ur/g6QEZn/xGBBD7jdOSxnKNtqLjnumF
	02caxIDi1pUeSjQhksMtbQGDjxWjXU99aOeL4aSGD7zZGuAbiyawo1CBVD0grKw7t0uwP4sLMU6
	0hGq+qZSnu5PR47Q0yBq9T9EmxGHfcmzfXWErGtoGFYJp1h/Qrlcg1vX3LFDGJNcp0Xxe7XvgKg
	1r3u8hPUTV7boEgePndW9zwNhzlaJVuZDwdzuMW0gxaaBn2/
X-Received: by 2002:a05:6402:1f0a:b0:6b7:a357:3761 with SMTP id 4fb4d7f45d1cf-6c3c6c5c329mr1490649a12.31.1797158727018;
        Sun, 13 Dec 2026 02:45:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dffc16csm966956a12.26.2026.12.13.02.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:26 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun, 13 Dec 2026 11:45:14 +0100
Message-ID: <20261213104515.2030408-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213104515.2030408-1-wafgo01@gmail.com>
References: <20261213104515.2030408-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in the BCM47622 SoC
(also used in BCM6755). It uses the same UniMAC as brcm,systemport but
the DMA engine is different, so it is not compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..e42f32445450
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
+
+maintainers:
+  - Wadim Mueller <wafgo01@gmail.com>
+
+description:
+  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
+  variant of BCM47622 with the same block and uses the same compatible.
+  Not compatible with brcm,systemport, the DMA engine is different.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: brcm,bcm47622-systemport
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      The block has an internal interrupt router. Software selects which
+      RDMA/TDMA events go to which of the five INTRL2 outputs, so these
+      lines have no fixed function. Only the Wake-on-LAN line is fixed.
+    items:
+      - description: interrupt router output 0
+      - description: interrupt router output 1
+      - description: interrupt router output 2
+      - description: interrupt router output 3
+      - description: interrupt router output 4
+      - description: Wake-on-LAN (magic packet) interrupt
+
+  interrupt-names:
+    items:
+      - const: intrl2-0
+      - const: intrl2-1
+      - const: intrl2-2
+      - const: intrl2-3
+      - const: intrl2-4
+      - const: wol
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - phy-mode
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    ethernet@80400000 {
+        compatible = "brcm,bcm47622-systemport";
+        reg = <0x80400000 0x10000>;
+        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "intrl2-0", "intrl2-1", "intrl2-2", "intrl2-3",
+                          "intrl2-4", "wol";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1

