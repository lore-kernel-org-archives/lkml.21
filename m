Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457217;
	b=iNNvhtjikfQAGXXFji0BVcluvP2FH3dyPAW9i8658itzzFBT6jfj9C9KyKM9gFG2EAR6
	 IEWE2g3d92J6stJJssDdzUPXt4/v3F1S1JsWLTLZ8+f5N5eC+brWUYqyDm4ZqX0VIGzc2
	 cCPMLWxZKMuoVRzJsFNPGBbd9JVAHLynIiB8XRVavtpg+4GsAeVGNzIJyWXrG0ORMlEYs
	 jJDKZf5gOxvXpuV0vGSYWitdHY8znSsE1jsmprgQs1k58fjjaa5qldkfp8EBlCgu4OHXp
	 oR8F8uw85F6x8xC2fZie5qXVoOfYmKO0zjhCoVtPYssk4OBYZtELeAOCy/VqJ4Vzn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
	b=DiOLMT8umKmbhIKJrvupL3hWbUYQzW1GJDdbjOQd8At58AuXyPKULNE5gpkOiW1F8CNH
	 46f7KP7jTNVCatCkttySWvnRQvU/9YLJXfUYAJ+BESMnuECSVLPI/wee399CLE5iCF76J
	 gRum5iU0mWB0pI58ELTUP8JNiRBfVXZSL6IfGfby8vLp+GIRPZBCnWxloUxElP43TqvA6
	 zToO4dulq8sLIkYIvd/AHNy3G6XTgIE3jWaelT/ZimxBAWYudFpiXGo8CZEEyKQs5i7yH
	 P78Y5v4ts5OBfCC5jRLCjIbpZpaFpmostlqu1tvrXhS/HHG0JeqzGK523eQ3zIl1Ihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQiHfwRE;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE57606A697
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE57606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQiHfwRE
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5552e47aa3so16627266b.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457215; x=1798062015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=WQiHfwREeSv5lv7MTV4BV4ohHZt+zCma2FOk1tnz3aXjg7O+jBe+GfRnQG7T1vrVR7
         rctHV86Omc6KUr7INqtSB5RJHlgCU5A2EAY4iVHPndGl+77s562jb3u2eRUM92WBnuFC
         A8jfK1YuD7OfB45Q/vcfT7Qaojie5hd3V7kInQJXpSbW7H1kuRWT0IkevCSTA+mWLXa3
         N3vlndpSRMcfm8mGb95NMuAD1p7t0926jrgLgdh29xBAvpWkgkGZvr//lZD9ULEaFWt9
         j+S2eORaCNhRW57eJvtc5QrQquH5aY5xFtEY/5ws0rskYYwaCFW5tjV+VeMsnC9Sta8Z
         4MHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457215; x=1798062015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=R7bHVauXCBOkfg9+9Zv6WahrD/9AMGeOzM8/1KGeY4kwJSpaDsE9bgauVrBJ7BDI1F
         qgfu5OSlKGV6xgU/AdqJzUTYypDYlzLIzxYPRfJN5NR9JiUKS1AmPphrCXTN/FV3Vkns
         e5By9NJXwPFNWENhZ9M6qOywuZJ6Ca7Dsc4VpKIP2+hA1/I+TnsDkbbXV5ha8jMst7u3
         ALwF3oQ+W9xQqcv2sMVAQ33OlAbTMC/bpzbUKqUCyRlQCUtDPB83CD4nkLWp5Nibgu8v
         Hm/pM5dgFBJVQ21C3J8iUm0P5Y0FFyxUbDKeBOFkFQNH64rSUjc9amo4oy3WJ1AcidMk
         FiuQ==
X-Forwarded-Encrypted: i=1; AL+hErGEC/oazKeM0SlGfndaB+iq4CF0VHg124t1AZi6cEm6gZK2uWVgMBr9zwvX9i6uqdjU030pAJl8ot0fJIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbD30/JTJEBUCngLnubQnXCEDuFEjk3bOGUylyZLHEpjcZOSLD
	vy8wNqsVqDXHhWesh2PZIiYhH2IIs16THpYJGjgDc0XtLANBw6ju8CqD
X-Gm-Gg: AZFdTZeqfZVM9T9TmBS2iBm4mCpZ3OtO2bXApD3PwS/vso/SBHmfTOm6JL/oX/6hsEn
	5a8C2UW0sMddKBDjHUQQteSgsKsWKB7x3APTDT+FcGKeynswVhfjpBElWl2bI4xzio5KnXHPQz6
	DGAhOcpN907FAtwXczjzDEdQODvrPGs0iHtolrXJkuaHCSoaqVM1RtHM/fovsN7Dyedn8LH0XpP
	hOO3bEk+q1Vd2IFA9M2VmtGLiywZNZ1O4r4hNh4bErkJRBlOssPT7D/Yst+Z1KZ8d1z7mkg5awc
	ngzyYesBzfbOqVGq9RR+bp7cR8Zrg87fldnbvQjYJZD3pXS2BqRICpxkfWhh/EyY/AjQvJP9wzl
	AAKYb8Poc/JFL4O1qB+5w63+naDfi4BLyLXQCniBzm5n0bOopUh/QD+PXaBJD0l/kqKyC398Jv8
	A4+OBz1L52z/cG0jpQIOcgf/uSQB7sWiigt4pTeXgoUiu4po/6UL3x8wuRRp9swDNbhaI7AYLIM
	9oSttKu3Nw4w8cNK7WTd+c1tVeYkxwxu2LGOEYXX0KCiwwTsEMK47RY7xVs3mRZMO8z5SlKmLuW
	9fEVO8Pt3tp5RZYU64xT45KE7dx0CKXHzNjW3J6ovUz+NF4y
X-Received: by 2002:a17:907:803:b0:c55:4202:adee with SMTP id a640c23a62f3a-c566e605afamr395999366b.21.1797457214532;
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm81114966b.3.2026.12.16.13.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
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
Subject: [PATCH net-next v5 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:11 +0100
Message-ID: <20261216214012.273316-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214012.273316-1-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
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

