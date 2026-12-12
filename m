Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797111506;
	b=maHug/s1i0nb97Y5v0zuwTaiWdp2Uy0qQH6bl54X9j9eJhNP7rRmarWkBqNodGRyILUf
	 I8aL0dloCH9nr0W3G/iZ98ss4KptKZHtM08DZOuznZmpbA1BC98bSYLBUCPO8XKzccxMa
	 tQ79Egq1UwJsPs1ul13mk6xc/KtxiGCDTleZrdjjKydN+RZUz5PEcITX04ffKP+Hcan4/
	 uhg0fPifUiCK1wzOCJfCDkdps+dzA9y/bHY/JQf9NjIjurOIYtYirNzYj2rWR/3ujaTAz
	 FxhPz5yOggW/+WVjPBgOa4qDX0jEdS4/OSublJXX0CXhoI1vv9Z+25u1w73XPEIykjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111506;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=xiKpFHA4xh7KS4vmIBurxJViOiqnt9QQqwtnZ9H8ODwboMSlNNa3f/OcoKI4YVD6EUz1
	 Am0mg/VEa23G/Kw80UzAv2rYUMvJOQwBWN1Z5lDohPmav8NjdS55I/fm62eiKsQzm0j5K
	 WQ/lg24p880N8t+AUf2dbm9XbOG+z5/9gEiLJt/rZq04n8+cjD3My9h/wyASr+DzD79bV
	 v4oHJlajTNXIRsquGEYjWK0TytRwdCGZjNJ1iERYYYDj8dPepKVlzXa9ipEY5cyBiBIq8
	 8wQ4oct3/xyKgsKXgJN/wJmGMvfQqq9vOOcJwy7FWbHQ9ZFLAEIp+M0kLKvEZJCD+qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJUZ188J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C507C606A339;
	Sat, 12 Dec 2026 21:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJUZ188J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111506;
	b=tUctR5GGmxvvtjQMe3Abo0G4kC5kk4pJPV6fiEbtSBASCZrEIiNPU9DEByp7DTrqrEis
	 zSjpVB65R3gQNmPyzJkJ7RKKbJATtFEnnpkipVoAujCdXxcX4SXhTeCo0An5VZ6TKkS9n
	 oK8LPfTOJUQ34dW3YQz4Ewu/0Oa1+lIIoapcP5jWD4d0Qh2ARoR7Gqe2n/frwBIdsxb6M
	 d8OdPW5kkpG8DhHqFMlx3LzjSnbaMapwY4fXdh43lJo9MulHOI67upvcxo+Dfy7FZcWQc
	 E+ImlfdSY9TFdSy0GK1IzSfB3XbBP9bKQQAAB1SANkVyDiIDvHS3LK3WXtnYvHieZCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=q1QFfIPQYXv7lsgQb/Hh+GLUlEqMyD+7j9OhpIi0GWJT94QpIfTxs6BLwleoX23MQDCJ
	 xXa1Ri4RIeGoc/Ep7xZ43+Rqtg/9gF/5JzXBBrStiseIE8aa1J6ei+ocfonWMBvNfkYGh
	 7+I9R6VoL3SK+V/n5ucSjBU5qj7K8/L1/4LMVlFSreAdzGP42yYp36vCLUmaYj1FwemFM
	 DmiK5ySYk0OW3VaR+UTByrkoR8vBg/2xiMlXYyDiS28xQSYv6A5RH9eN4l8xTjymKw1wP
	 4O085e2hCVJbQ0Bac6cT5IWyOLxczzKo7KP5EQmgE4dagGSIZQD5THmtWeY92NjR5+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33E501F0156D;
	Sat, 12 Dec 2026 21:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111506;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KJUZ188JIqqrXkJSDP3PcGvpxIIJljyE2p8fNrddllL62ew6r5h66p53TsX2CWd7I
	 Kz50+6/N+srZCKJEv8XNHYTxuMKx3Y+GksSCw9VvwxudfnB4qcY9glNCcprCPV4UMc
	 yiXQ/DgE7+ZQ9lWyw40WOAcq/THi7mlZTTRNcTd19YTlVgq3uiBX7E4bgby3clzcPP
	 NeGyRlI0ZlHwXYGCYfifBV0Erg6trO/8UidMKKx/dfWPu0qGS9gfsEP8u6ZLT+7VAP
	 RMrcsAiggFuZdwajIb8lxyAKBPXxigJrl6WuVuucIc9Wv2ZN9yItti35HNfC5HEXqT
	 +PVyRYFl0K2yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B391E530D2;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 21:38:21 +0000
Subject: [PATCH RFC net-next v4 4/8] dt-bindings: net: dsa:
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
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=3097;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CFu5owSIQvNS1/MgJBcjyaSDN12WfKBcWdY3Mc/1lh4=;
 b=HK+0eRZEMLmTqjnwgBGoEJNdpJm0MuyDeOCrB1N7qZPGabWIzJ04CU/6rE6c0W9NjCs4SfJoH
 gmx0eC8srIbCPbR6HAUpURG/hkEZuVdkH+xQSVGZKpV5GG6toMdoNk5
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


