Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205496;
	b=zo8HevqgIw1qSN+JnUFJj3EAmh2t9zAV2+mCMlWK4rzwlRA0ZoWy7uy7MaYriHhPAKH0
	 lKsXV9KMFN+KXc/p8SV//XbkDuTrt90dBtSjeNszvTTYiKbihaDOlWM/yHChlVtqYy2ef
	 AiuGQDdKGv1ngao8w5F4azC2euzvOLk/H+kQ4NAmtv3aCVyR/lZ8TL4YTJif+/TKmSPWC
	 lns4oJOy1KGu6oQZm6bDi9X0Gmn05UKi+AsFqiWmIcOej7oiH60JbB59LgtvihDCyBvI0
	 CtGNyVODYMcxBM6ConmyrHlv/FQvg2nvHKy560zel1BeWYxzBixqfKzXhr6M2iyeA8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ucgdWLb2n0oZ61ufrTxa+Q2vruzCJGKCacsYEb70Fro=;
	b=WE7SqBBiQDpYM5RKTIDvu74s7f6JraGQvCMQkPs20pZqpm5hk2dRDybDskTkdTV2O8CI
	 DWzV6njfVuq2M35aYIfX+X0rgfZSOH+/QFsJF0hlkGAOftyqrP6C71fcNxynD5wOpTMs4
	 rUl2q9ivGmZqGMHzX+jsiYA0t0s0YWJO44DTkjGU88PcYf8LTPgG3dQHDTGzzwF1t4P7K
	 HVf6hnMtmGyX+9J/PwipEQzXeBE6KPo+XL7NZlq0B6xxh2pdsvtbhwYuZrYGwhroaZJJr
	 bb98X8I80/pKDKgt+Tetx3U9wyXkGtJCGicI6eQm9Zo9uZFQdrYs4U5sTktwXNYokBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+yKqdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17EE606A698;
	Sun, 13 Dec 2026 23:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+yKqdA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205496;
	b=A/TdCIOE/TP3VXQYhv6AWI5Bw+rgFEUB87Q08MbLj5iAqQmRfZpG5b3DRm8aSOd4mJV+
	 6NnLlIHE2yC6CQ/sN3fDpV/ypUKQjgxWP4IJ7FKO4HJNjyGq2MH6oDSfYiA7HLddzYPb0
	 t3hHN3pGLTtaA2oiyLibUePcxgpZSoboWqEIn4MXLtTDN8faTmlLNwe3Lnm4khQNROunk
	 AGcUZYmdurWWB+UFsTxhVF+mNEWWq3hMz3QvV2XE1b5KhmWQw1VNmtj7vMbPnPKeJUj/S
	 QBiwOL55lPxR/qYeIJW2V9NrwXHpVgVwDVOUhQnupvv9Bk/zYPpJGlPDNAH4XArBhbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205496;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ucgdWLb2n0oZ61ufrTxa+Q2vruzCJGKCacsYEb70Fro=;
	b=P6wNFrBJlPLnWGjqGcyE8SvocJ2iSZeskhRRnesiMnvRb3GJS3eFdYFzsk4xcaH8++Sw
	 9v1hJiahEnsBNKrqnizw95FqZ2xwL7g/S9yfGXLQNFhZUseDtd+eHptTiuk+qlqB1Bi79
	 ZbH0P7Vn1QQ+cZvXKbsyDoeZ1I8hQHI0kGZbwBM0XeS2GWI1sl22yTU/81ypNtn5NkT5A
	 UvYFcYIpB2k4LOPVaDHKJ1XXsMOzPONt4YBRqrtJBw6ovH67F2wu/MJ9Iy0o28OocKAp0
	 p5ENMS26N3SinV6DFHsGTR/YKIJefmPvccTbe+n7kspW55wRQB4c7a9uqimtfNCQzOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D9851F01566;
	Sun, 13 Dec 2026 23:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205496;
	bh=ucgdWLb2n0oZ61ufrTxa+Q2vruzCJGKCacsYEb70Fro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c5+yKqdAxFjPeo25noz4YelWUE5h05eJEFNl7Hrd11b8iAgARsvoTICLhpZr/Ho7p
	 EOUFF2RMbLWvrxH9MLgIs3SJzxu29OytjEkATmcJWgRWAeAb/yrfKzjGcLaQZE0XBO
	 HHTmufjxAYUeYz4SHMV7TWwdHcmXk3I8JygdGg8S+8yWv1UlFxroUtO0TX7O9MR5bM
	 QkIZh0dQ1zOpj9Spt/slqR6mCLbPU3/uWdsandcfnedTz9otgD7m/r4M4qbl2l9o7T
	 UfPJAsIcgadzlHuFJVZunZOhRnbC1PFluNMQUV7T8Q8gJb7xVed/79YpJf4Jd9T5EP
	 giqYlLUNL1FeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 992D653792;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:44:53 +0000
Subject: [PATCH RFC net-next v5 4/8] dt-bindings: net: dsa:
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
Message-Id: <20261213-mt7620-dsa-rfc-draft-20261208-v5-4-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205491; l=3813;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=aOc2tC+GTSFIiQtFIne6Zz5TK6QUrYQsQJ/uPHBzdhI=;
 b=Xv7zmlrBagXcpwRzH78ur4DmLtgrrU5KdvuFkDkvprq2urEEBlgCxT8TsQel4Q6wHCFybeEFw
 sYuNfRgzWovBowwN53FuV+GTP54mrwc8RbHJXLFtNMBERkdW+5weY4M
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
Reject GPIO resets and GPIO or interrupt provider cells on the
integrated switch.

OpenAI Codex (GPT-6) assisted with the implementation, tests and
changelog in response to Sashiko review.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../bindings/net/dsa/mediatek,mt7530.yaml          | 58 ++++++++++++++++++++--
 1 file changed, 53 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
index 80cda7ec5cb6..43f2c9aa8376 100644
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
@@ -156,6 +160,12 @@ properties:
       Used for MT7621AT, MT7621DAT, MT7621ST and MT7623AI SoCs which the MT7530
       switch is a part of the multi-chip module.
 
+  mediatek,sysc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      MT7620 system controller containing the integrated PHY and Ethernet
+      pin configuration registers.
+
   reset-gpios:
     description: |
       GPIO to reset the switch. Use this if mediatek,mcm is not used.
@@ -165,13 +175,17 @@ properties:
     maxItems: 1
 
   reset-names:
-    const: mcm
+    oneOf:
+      - const: mcm
+      - items:
+          - const: esw
+          - const: ephy
 
   resets:
     description:
-      Phandle pointing to the system reset controller with line index for the
-      ethsys.
-    maxItems: 1
+      Reset lines for the switch and its integrated PHYs.
+    minItems: 1
+    maxItems: 2
 
 patternProperties:
   "^(ethernet-)?ports$":
@@ -273,6 +287,40 @@ $defs:
 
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
+          items:
+            - description: Integrated Ethernet switch reset
+            - description: Embedded Ethernet PHY reset
+        reset-names:
+          items:
+            - const: esw
+            - const: ephy
+        "#gpio-cells": false
+        gpio-controller: false
+        "#interrupt-cells": false
+        interrupt-controller: false
+        reset-gpios: false
+        mediatek,mcm: false
+      required:
+        - interrupts
+        - resets
+        - reset-names
+        - mediatek,sysc
+        - mdio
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


