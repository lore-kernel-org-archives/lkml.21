Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184141;
	b=Tg0kBTmuI7d8lRpeIAKS79Bb496aAWDYXddEqB5mYFylLIMXb5c3IpOOtgJPLQmZZMTc
	 DiePEqOT9BfFJ3W18yj3YdICWo7IGtM4JOSkIJRazPkBpxnvNPMjbF782JY25sKQiTr4U
	 mhQN0CTyfnOofr6emrybxk4cggW6/8gCjtcgsbN76nQYZfx0or2uTn/G6lAaegUL76IS1
	 ZopN9LgkQ4wxYPaeVepIuXcTgS6QqWCd/1rzGweZrIyTl/gQ0Zp2dLyBhu0EZ5OWF6HV/
	 IgnvM6zKFrQSG5QzcQtPHtb5NLHJMXavMkuSmo5MzT40Xp5T+4fUKHqa7FCro4q7aCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184141;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfn+5C8WadheOb5hworKEOTMd3bvNFkyRS9u4sE4Kog=;
	b=yg0r+AvHTC3w/mmxxdYcYX+1RQJlQQK1i1SQ6+bpjiYvVBMyyxkHupRKuh236wr+dR6j
	 KXV55cCZdBeLlnCiTJeRdOAhMHyR2DQkgIWuK0Fi0AQnDhKHjUWRpqTkt7rSxi4G5XYlj
	 Q1ob4lUg6N/lJn7ugzWdHXP6CIxmxXSUpLxG22WSWsOi8emLIlvPoKJF0tQc7UOrFp7Lt
	 p5OFSEIJX73D2MIGpQzNUvjPJ4JIlzbXivqnVZct9mhdZAwwOCrA5H7SNe0EtxynNSDf+
	 fcBP6H7jcW2IbpywrCQvqHEcoEpcrL9FokjO2mOJtCpDmpIVvtG2gt5siNKkiYPIBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=LNl4DaHN;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EF8606A689;
	Sun, 13 Dec 2026 17:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EF8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=LNl4DaHN
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 9ADD08300A;
	Sun, 13 Dec 2026 18:48:58 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EZ-2iZ_D4ReN; Sun, 13 Dec 2026 18:48:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797184137; bh=kwOd//KStvjSIaxYlC+OuZUpodVPE/ypY+pYqZWHG2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNl4DaHNmm6mgNn62cM+jWyHi22I8ZRjTFaaLjr2x0e4TkCVL6zBdRSvUrDKUPZPG
	 DGze6NtDdnLw+wRbL40V8K0JiO6OEtbJnMJx+xQFgS85GZnp1EXFBv5DbC1uS4xtNq
	 WG7kdDqGsr6I+1CYCQxU0j6f28gv+nUScKAAliElnFh9RPsUNjDZ/iLS9QGTZWcvzz
	 2SID/X6VJaoaNVfr6WIun6UKbJKtrb2zB9ykZ09TGadUS9AkN7n2LJ42lcWBm3jOr5
	 d/+mtDFCrJRSQi3MDim30es7ixqffIVJc6DGEdIrZDvrZ+s8bdS79xkWq5mV0EqQjd
	 JVOXyLUxRI97Q==
From: Rustam Adilov <adilov@disroot.org>
To: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Rustam Adilov <adilov@disroot.org>
Subject: [RFC PATCH v2 net-next 3/6] dt-bindings: net: dsa: realtek: add new rtl9607c switch compatible
Date: Sun, 13 Dec 2026 22:47:14 +0500
Message-ID: <20261213174812.54542-4-adilov@disroot.org>
In-Reply-To: <20261213174812.54542-1-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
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

RTL9607C is an SoC that have as an embedded ethernet switch
with 4 internal PHYs, 1 PON serdes, 2 HSGMII that are muxed
with USB3 and PCIe slot 1 and lastly 2/3 CPU NIC ports.

Add a compatible string for it with "-switch" to differentiate
it from SoC compatible.

Signed-off-by: Rustam Adilov <adilov@disroot.org>
---
 .../devicetree/bindings/net/dsa/realtek.yaml  | 60 ++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index b7bb60af623c..cac3686e39e0 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -29,7 +29,7 @@ maintainers:
 description:
   Realtek advertises these chips as fast/gigabit switches or unmanaged
   switches. They can be controlled using different interfaces, like SMI,
-  MDIO or SPI.
+  MDIO, SPI or MMIO.
 
   The SMI "Simple Management Interface" is a two-wire protocol using
   bit-banged GPIO that while it reuses the MDIO lines MCK and MDIO does
@@ -41,6 +41,9 @@ description:
   The realtek-mdio driver is an MDIO driver and it must be inserted inside
   an MDIO node.
 
+  The MMIO-connected switches use plain MMIO accessors since their registers
+  are directly mapped into the SoC's memory map.
+
   The compatible string is only used to identify which (silicon) family the
   switch belongs to. Roughly speaking, a family is any set of Realtek switches
   whose chip identification register(s) have a common location and semantics.
@@ -53,6 +56,7 @@ properties:
     enum:
       - realtek,rtl8365mb
       - realtek,rtl8366rb
+      - realtek,rtl9607c-switch
     description: |
       realtek,rtl8365mb:
         Use with models RTL8363NB, RTL8363NB-VB, RTL8363SC, RTL8363SC-VB,
@@ -60,6 +64,8 @@ properties:
         RTL8367SB, RTL8370MB, RTL8310SR
       realtek,rtl8366rb:
         Use with models RTL8366RB, RTL8366S
+      realtek,rtl9607c-switch:
+        Use with models RTL9607C, RTL8198D.
 
   mdc-gpios:
     description: GPIO line for the MDC clock line.
@@ -421,3 +427,55 @@ examples:
                     };
             };
       };
+  - |
+    #include <dt-bindings/interrupt-controller/mips-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    ethernet-switch@1b000000 {
+            compatible = "realtek,rtl9607c-switch", "syscon", "simple-mfd";
+            reg = <0x1b000000 0x1000000>;
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            switch_intc4: interrupt-controller {
+                    interrupt-parent = <&gic>;
+                    interrupts = <GIC_SHARED 15 IRQ_TYPE_LEVEL_HIGH>;
+                    interrupt-controller;
+                    #address-cells = <0>;
+                    #interrupt-cells = <1>;
+            };
+
+            ethernet-ports {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+                    ethernet-port@0 {
+                            reg = <0>;
+                            label = "lan0";
+                            phy-handle = <&phy0>;
+                    };
+                    ethernet-port@1 {
+                            reg = <1>;
+                            label = "lan1";
+                            phy-handle = <&phy1>;
+                    };
+                    ethernet-port@2 {
+                            reg = <2>;
+                            label = "lan2";
+                            phy-handle = <&phy2>;
+                    };
+                    ethernet-port@3 {
+                            reg = <3>;
+                            label = "lan3";
+                            phy-handle = <&phy3>;
+                    };
+                    ethernet-port@9 {
+                            reg = <9>;
+                            ethernet = <&gmac0>;
+                            phy-mode = "internal";
+                            fixed-link {
+                                    speed = <1000>;
+                                    full-duplex;
+                            };
+                    };
+            };
+    };
-- 
2.56.1

