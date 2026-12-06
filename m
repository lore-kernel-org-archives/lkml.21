Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585724;
	b=2W+owC2lVHkmorbcmNNsOtXQUJM179pzF60smx59TowFk1cRzYD0bL3hlbOWmJk7P+qX
	 kuQ18qxBzzBd0lrB7LbBPYAL7RbrAVoFIIcsJCR5KhPPqhekwwaxE8Pur/9/sAr2VFW8P
	 n0LFO+21PGsn307D9cpYwFaUZ9cR10honRC+JML9xGuOYL1EEDdGeibzTyenACg8a+DOo
	 RfBk11dYYEzqXNkuINC4B3kVYOJ4fOPHz30vt8O972sgWiTp2D9D+D84CZJgKFu1FP1Jx
	 TZeAUB/uRgnhKjEU7ZumiRs1ZB9bMK6JoQQxQn3It6yB/twK8mOQttZrGt2qmSKEMQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
	b=wo29/NYr7sCdN1dM2u8Rch6ZKOXnkrMMOLVT6VQfwgCMgwqpkEWzotMbiuZmASH4xLf2
	 dUR8f+C48kFh7N5jerBsOAZo4IuTdh90SMbGmMrg/3EnedUEDo6l8v4KlAIMzGmay1pae
	 1bAEPJBko1kcTG16CfxiP5Hkjp4fcSQJCZHrD+LEzEdLdmdeOKsf+5WEI7sn7JGogQ2fs
	 +lc4kNz2gZZEzNk5Ot6tY4iqqGe4FjbB8LyZI7ReJ/HAiotQZlGOprzr1R/87MFMYYjWE
	 R6UVlgJ5u2zKER6+K/fc66U8E5PUOPuBVAzCTCmsmy3ZhDw6DwzlfOl2XPMxT5ZUeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0lEtv0r;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55694606A688
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55694606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0lEtv0r
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22415005e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585723; x=1797190523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=l0lEtv0rGAdifVzA6c8quRY5//aG59A/L1NMICtQQSOxXrG0N3s1fMe8ASox0bgD70
         WhBwNqYnzqzNeVUkBu6UtLlvm+gp6A6KeKm0EXtsRak2i/D/waRHtZFGQWqSzWXX38mo
         3r/MFdv6y8lrAh3s7Wzd9ZFIVmOTXL/wYuzwicUR3orfMegGijL/5zBXjKO6iSxxPFG3
         FdqbQdJM4FSs0WHvREcaCqs53GlhAnJr4bu4EJz86irsN2rGhTLkmH0C0BsLJgz7la/i
         Re5PbXrOezjplt03qT+Qi45lXJQRq10mvmfrCNL53RH6f+zzxIT2D9rmKHj8tk/pnsdR
         McqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585723; x=1797190523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=DPGa6H1FQrjkFC/kXnJEdXZnl2KZ8OU2DJ+RN5005r9CCiIFQc7Qu6QxaLcoiPLfIE
         C5+njaas9SCsLSX8lDBM48QGiSjigLfDO8EasLpBjSxOUZNwM6NUGfZu8ycJXjUNjOGk
         j/8Yy8zJkWakgp8zn59ruKo6JVYbazsaOiQhVtK66u7Ad7J0VSDoI5+gVpU1T7D7tADH
         btCzwNbTvETTZPD2YTWOetWOHgCn8v1p5AVxrpOPOSCPhh+apJOg5gTIVw5DHJCXr8cP
         xQhhN5Pv14ro1vxzQmyp0gTHHb1isIPjqWBy1TYhS/ZBrLbjah/Q44IdJRWy7TLevhc5
         XAyA==
X-Forwarded-Encrypted: i=1; AL+hErEZ5MSwmPUDEFJ3wXCuc5Km7++j2R/R3Jwgea1Gxr3uzmUmm2Z0GJZLYIfh9RTh5hSc1An8TqZwCSUGBGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gl3OM5D67W8DY8G8ZTdD0szcrrsmeSHwR5Mhyi8QCSjqVNoqe
	nNPZMoXi/k/2BBrBD23dvFvt63q1SY9r6NAc0we2Xw4BMp4AhgkqNWTW
X-Gm-Gg: AZFdTZcPgLZa0Ceq58FG/6/wUzNcJiFbUD1Qmdx+cefYQvOQKuJPw6ZJd8l5poeNnag
	RXAqeY8dDjt0dqGBwT8iShfS9DNcZ7AEMdzRBo3DsTR/eyMFaFszYs8cZ5eHdcjjlUP7X2vLb05
	hG7fUYnPsI3BG3l9QeTMU8Q2HEYlE6OE4SW7QHpd4aISuUox9aGwlYOOO6qZ5INTE5ovk3yxyqj
	p78/Zfr0AoGrDZCnp5SsdLdjKut9+LxFKtmfv2jk+0urzlnWDeZPL/y14j2ihOualZWwd6nV+nV
	HNU1qC4aBh7UA5HRo7qlY98iEGbxVw4wlySCXs61jM7s7kcE89Mx5je21QWQje9ZreSCYxbMQrb
	asWZBkTriUXzQrGB9NzkxZxT1acE3cWwFOWSz0MvQcXgMf7bNDBtTh9dKtduVOnMwoxEye9hPWt
	0Ls2lNIiUQXQ23H5FCc9HJ+tIH9nRH6tQO+kKS70vU1hXE+cNs6QtRVoDDHmAOpDZeetxqhmiUY
	zdPAG00wPVQ7S9HA+IRxjHUd20qZ/XKWnHKdy979V1TAkblDHp3bmWHFXo1Tp8B1AiJsQs6BS96
	wHpSU5COe/G2cge4qqn1cSfvxjs=
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr174586715e9.27.1796585722463;
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm316894295e9.12.2026.12.06.11.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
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
Subject: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 20:35:15 +0100
Message-ID: <20261206193516.136771-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193516.136771-1-wafgo01@gmail.com>
References: <20261206193516.136771-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..ab489ec1a6ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,81 @@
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
+  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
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
+    minItems: 2
+    items:
+      - description: INTRL2_0 interrupt controller output
+      - description: INTRL2_1 interrupt controller output
+      - description: INTRL2_2 interrupt controller output
+      - description: INTRL2_3 interrupt controller output
+      - description: INTRL2_4 interrupt controller output
+      - description: Wake-on-LAN (MPD) interrupt
+
+  interrupt-names:
+    minItems: 2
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
+
+    mdio {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        phy8: ethernet-phy@8 {
+            reg = <8>;
+        };
+    };
-- 
2.56.1

