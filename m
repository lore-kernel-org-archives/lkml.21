Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395025;
	b=bvigFEx0Qp1fZC7ID8AJooiXAq/knjKqgNzPJH8jRDUkOUAqI2Xr2LU2CuCqo3dDCNi0
	 aWTwVt25g+m4g7Ny/0XwsKEpoGi9vbDs+PSvmFykARa6IY/fZH8Vy7d0YW+dg+icniq7z
	 SzPsgLTLWWh89XY6ZNbE5sXk3LmQlgl8mD1Aiw2hFuT4yTSc3AKycfUm+IWK8n85zK5pC
	 if4MK1G1sSSfJ+Lm70DiJulyogYJXi3G6W1TRlCNjHvkx5C7Z4iGTsJU+VwiTCU/FYqZa
	 JaKHeUsGuL0/bbtckpC0v6H4VogbOHvuXuDIBYJhD+n/I1JTmuztMfo7Nc5qQ4+14jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
	b=THWWDw8T/XLEGVW3Xbovjn/MsXS/6vIYAgvPLuXueB2nzIkB+IFxdf9VNxrqo+A2S5N0
	 45zrfKkeCfhsyZzQH14SOP744EOaJp4mM9J03OJuziUgzBHgVYWwwVcP8/NfF3hxkmwMj
	 Gjt5c3y2g+iW5o6GyGFFmpnA3lG3acJxdNGkc90lVXimXnGAAdCP8Re6zdiNRGuNWJ+pB
	 Is3HP28HessbA1SAv1RsqsSVQS2TJit7gdwMT+a7gaP1Mhu1dXeeQN2LUrqh3zv8rw7Un
	 Jf7WnTYcn1yojBWBCjyzwCoVcUt8TMZMEQrFCyfpjOfR90q2PMV+lnPWFuOT8PR1yRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcHmcf6v;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8306606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8306606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcHmcf6v
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1262183a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395023; x=1796999823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=ZcHmcf6vdgZrpHeNmOoYPR7VNZMYbiRqpzGXZ/YEjA4bTTHuHPxU5MIBHC9jinXgIR
         n2VhGwjbnYDU2KBy0xr2L9dU/Un2110fbYC6+TTT4azt1SY+M90QDwdlPnKBQMaMVCSR
         lLJ2ZtMkNCLZRcAlSPulfmI7QsdOr98kUo3fBOoOXMm+bc1uG8QfijNwo1ZjF39LUmCt
         isxG56q6RQTRk5f/2/o0BJ4NIVsV+YUM0Mzuh2ITQSSneMILTT6CAXcgqEXG4VqSbPIQ
         nlC7DDOuv4YjTVBkWP74eUkiIBdI8toI2mL5WgVqsfLUF1jQgOvcLHFj30hQadNupfUS
         T8PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395023; x=1796999823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=QTTApLkoRvu+hRLrM5wdyrBQk8LmV/jL0W3/bgB0+8ilaGJRHhNv6SACcFLnI5YxMz
         i97sWnH8Es+0FBmAdxkBn7wYo8DKg7B2NusgaH1GIPUwtc6T3gt4Y00d21kr7IC5MoDv
         1nldRLWhhQNca+OjXKxMMoQAa8Ce3CXgGjxfTF4i4IZy+1lieeZfQ5MXtZJulzXB+jXK
         ZKFFEtmUA+MHFL1vUsD1a8sZv3WL2OxQhcd8TGIr9Cq8awfbDktVz/LGKDK9/0tRFHkh
         q6K+4VWamCHnX0vlPdZlJ5P1aHu17OgXOQ6SJHWEPVwtbSp4vGQc7Au0Ry6h3VU9CUUY
         uzGA==
X-Forwarded-Encrypted: i=1; AL+hErHukMSZ6ZpXTrM29e4hm7sq1dfeMXVxJnWHfuDpQ8QVBc31w8FQqBw4kBtWXyHe4rC9SAnnWDzOKtns70w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SyG26HxjnHMDtad5ckTmanmXxC4TbQiTfDIDRDk5K5Kx+i/6k
	gUypC7TpsMYbpPIWsQkJJYv+Qkq7s16HTsmyh3Z/diUihDBLKD66TtfA
X-Gm-Gg: AZFdTZdX3oaERgbv0GLxxG7s0btdcsz78xBkuGWwk3VJvqgNyBf9oiCnKitgyqJ+caQ
	soQ7x8p6I3bmLBbwfnGoN12/cEWqId31h7hUCafO3ct+qggjzutDquUYZSkXGRBXHRiLRaqJUHw
	0nsgisRh1GG/x0UIlXDuLreYWV8ATK5L5HhUSxZphn3OPxA5A5rfjvbvacEfuhO52j5nUOBaRW5
	1Ahr+D04fCFJumOHrL84eY5OZ7ZXl9KZB5Fei8jHZcXyrUrs1sezR8bX6bT+GFAWatnqdVo55Pz
	g9MkWu6Qsm4a56qSrHBp6oko3QIEOALktAiYO/BteiYd9Wi30PRJXgslV8vxYkokvitkvpLwKHr
	PoP5scdQnfqWv1EaeoL4YKRxPQNKNoQxR6w/JrovmgfoXasQC7EIEGYAvkbWmSHAnFrQ9YUdXWO
	WtEeRmbO/iYsEKvAOip6xSHu4hoPPTNo3B4r7LZetVTGfKkz1q/pv2UdUOrVk5HnUwM3lQPs/7K
	m6koQsbudJ9PNbqWd13RtYrUN54/oxeTxjG25GyPxcARNqvzjip2HBbfl78NdYT/pCoLGgj7RGO
	HYQW1Z1FRu6VD4WPGGhuqsYr0q0=
X-Received: by 2002:a05:6402:1f09:b0:6bc:60a3:3e6b with SMTP id 4fb4d7f45d1cf-6bcc1d0a67amr1311088a12.15.1796395022956;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2ad7sm930077a12.10.2026.12.04.06.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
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
Subject: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Fri,  4 Dec 2026 15:36:51 +0100
Message-ID: <20261204143652.386911-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com>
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
 .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000..0fcb6d086
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,57 @@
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
+    items:
+      - description: RX
+      - description: TX completion
+
+  interrupt-names:
+    items:
+      - const: rx
+      - const: tx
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
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "rx", "tx";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1

