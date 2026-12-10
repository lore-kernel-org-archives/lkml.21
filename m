Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920032;
	b=YCbrgjcwfeH4k12W/TuuZDpVKv7kbTYbfDnb/E7NS7ns7uLPevAxZ6SWI8F+ZJse2fwH
	 z8NVzUKg89EO6R+YbTOQCAvozHgxDh5qvB0WwGotDJ4fMtm3IqHKFVk1GuAd6WOxE5WTU
	 YKOOWrN1k4xoxbGEVXnrBYkIRmRhXPDklgU0xoxSKgN0IDMKH8oItyXl7n4PmPa+FFsHd
	 fbYUQUABt6xsUDjdFVkijl9KikZlO+1kPHYbqBqlU4cPl1CqeJyR3vS6Yrn7YnFtnYNqA
	 Ji1ENo8QNxO/jKOaafzuKB2R+FlyhLSecosj3Dd2wx4liOfBDHpfybm9LGowRwGolDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920032;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=dEOyYTRLJDowU7y+QFoPQ/kw3yTChzNUp7WH4WaRk9VJQvsmzKYYGk3/eYj+H+ply3CA
	 by+XyVnLIgVIsyK+NnTtNfbXsL7EjcGCLLXlNPRediAIxMt0fQ1aIk1jMMzJuFBaZHmdL
	 Odw+FVHElwBWs8w+lv3Bm+/x2Xucw5k2n74zLIGTM+2jkSXEj0jKS3ze2ZHIU9J+PRkHi
	 4OasVscvcHknNRIQRDE+2ba1pZjaqZ43ZdvyomaDB8uiLmc2SYlBBARf6nGTqAxcIV2+A
	 YNRUsguCXDoX0DPD5n3c3G7LP4sUMjhE8KQk1y+O95GcH50/by4iz4RQfxKq1tAiPFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKc3lrRy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BDE606A6B9;
	Thu, 10 Dec 2026 16:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKc3lrRy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920031;
	b=0JbSmk5wPoROKnzUX5+eBSc6XCMUBH5KezPZluR1HTgpR/sFHm85yKlJ0eqwI/icFGZB
	 3SEZgB3DmY0Z89jpJWL6HsF4QdtfnAY+Df+5bcknWk+vGtCRMXm8dz40ffLhKAkzEarnh
	 drNhm8UU7Gjatcea1xPZHjufHXVZ+2jIO24xRGrQYWwHmwPWS5U5pswGCXrS8bCUpPXcP
	 NSO+ylKiqIYIDt4pWrQvKMNuiQ6IK685qP6hDquKgvnQHaQuo2IOXbeYiDMbjBcBmpfyA
	 ZLSvcaHKGG0nz5+7AB0aq7Pvefso5pl/351u62Vt8G5sp3s2h0Tojl3BX0xEAnZZFaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920031;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=0aS/EW8fM1KIwgz1sYxnOm+GIRkMnlDkl1EKsrgOG/nICTLCU8yphANRKOD4dSKmWLyY
	 eT3sgy15N3HiSXnxNpeNYL1IjHYmBdCQr9SSbmiwINXXo6Fv1c83Kv6xVTsdes9VfH3aj
	 QIFa/DYjS3G+kW7/DJOCb6WFmZ1WmQYajHWKunFbZT9JTMy5PFz9StnGU94d0vBIZEVRa
	 QaFeJekiFim+3lRGxA99GLVl9OwMyVzPyq6NBnnKNnKUZyebPpDw7bIpvdNz8gPdrTMQ/
	 HVh84JJ4Pf1rk0F31fmLsCSELRHAz0VTAxXIhD92LiRiabSQPlGerq4g/zCSFwHAO+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BF711F00A20;
	Thu, 10 Dec 2026 16:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920031;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AKc3lrRyUkY0pz81O7NI1c2F1RZJubM22o15CrcLm3Po7cxKdNfSFMiMDoZAzJJrW
	 Cfel5VrOA31oZH3Tomq+gneDBjOuuOtOnH2jWkrxIIBVz4RGV6XdJ2SNXKy6yyeo+P
	 oLpc4xJZtJa9LU9dnMk/2+fb2GZSsTUvVXJJ1O0LgPS49KAbw1ttTg6r3iItSBdCCo
	 KtlTGjKjDAtV0G/z3d0+7Yjb+l4qOt78rdraCns3rddLXpZ1PYQ4QXdCYHVVyozzqR
	 Tq1VtQHBvnzhtwtm6FBFJMHPRixZUgsr89OOM2cV3xTPZaUgvJ8ScCNaIAB430TS/M
	 3jhJv95WSIvTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BE74521AC;
	Thu, 10 Dec 2026 16:27:10 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:27:10 +0000
Subject: [PATCH RFC net-next v2 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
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
Message-Id: <20261210-mt7620-dsa-rfc-draft-20261208-v2-4-18fc0c79bd05@gmail.com>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
In-Reply-To: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920027; l=3097;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CFu5owSIQvNS1/MgJBcjyaSDN12WfKBcWdY3Mc/1lh4=;
 b=EVzOP+TqgPSgqfq/b1V81uaWAUCb2Ib6vWw0SN3O9z8X2aTgTv1XPlfQ/jDSWtqcZZ74AqxtY
 1Soo/HcLhr3A2wY+eTbXWQpMKhXSTZwfzLrc4YdBkL3jnkXnWoeoQkK
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Describe the switch integrated in MT7620A/N: memory mapped, five 10/100
PHYs on an internal MDIO bus, a link interrupt, separate switch and PHY
resets, and a system controller phandle for the pin and PHY mode
registers. The other compatibles keep their single "mcm" reset.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../bindings/net/dsa/mediatek,mt7530.yaml          | 50 ++++++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
index 80cda7ec5cb6..41cfa3fa87a8 100644
--- a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
@@ -27,7 +27,8 @@ description: |
 
   The MT7530 in MT7620AN, MT7620DA, MT7620DAN and MT7620NN SoCs has 10/100 PHYs
   and the switch registers are directly mapped into SoC's memory map rather than
-  using MDIO. The DSA driver currently doesn't support MT7620 variants.
+  using MDIO. They use DMA descriptor metadata for CPU port tagging and have
+  sixteen VLAN table slots, one reserved for VLAN-unaware bridging.
 
   There is only the standalone version of MT7531.
 
@@ -76,6 +77,9 @@ description: |
 properties:
   compatible:
     oneOf:
+      - description: Integrated MT7620 switch with five 10/100 PHYs
+        const: mediatek,mt7620-switch
+
       - description:
           Standalone MT7530 and multi-chip module MT7530 in MT7623AI SoC
         const: mediatek,mt7530
@@ -164,14 +168,25 @@ properties:
       reset line is used.
     maxItems: 1
 
+  mediatek,sysc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      MT7620 system controller containing the integrated PHY and Ethernet
+      pin configuration registers.
+
   reset-names:
-    const: mcm
+    oneOf:
+      - const: mcm
+      - items:
+          - const: esw
+          - const: ephy
 
   resets:
     description:
       Phandle pointing to the system reset controller with line index for the
       ethsys.
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
 patternProperties:
   "^(ethernet-)?ports$":
@@ -273,6 +288,35 @@ $defs:
 
 allOf:
   - $ref: dsa.yaml#/$defs/ethernet-ports
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt7620-switch
+    then:
+      $ref: "#/$defs/builtin-dsa-port"
+      properties:
+        resets:
+          minItems: 2
+        reset-names:
+          items:
+            - const: esw
+            - const: ephy
+        interrupt-controller: false
+        gpio-controller: false
+        mediatek,mcm: false
+      required:
+        - mdio
+        - mediatek,sysc
+        - resets
+        - reset-names
+        - interrupts
+    else:
+      properties:
+        mediatek,sysc: false
+        resets:
+          maxItems: 1
+        reset-names:
+          const: mcm
   - if:
       required:
         - mediatek,mcm

-- 
2.53.0


