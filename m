Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762368;
	b=YmA5PDnSwI+jV0BGd/81Dp4dUJVZ7TtNyVkASsK5f0HgfoBPL5kmSZ+thxmv/V/ZQEKG
	 zrp1cjAx0NS3WnnMOYiCeaBXWaZyYta6Ho0hxYa23Y8Nya7C6yz5KaynBGwN8JCcCdQ8v
	 yOonxT+gpz9taNOMex9fE7cXJK5XvnejeTTthbchaIgLj3t9HODv6o+mJt2ZSFBEPUBn+
	 05Yj8l5mZvJuy+61CAx8AyBcSeMkg+XfMaaiOWd0cKeCdGAYwiWz2NyP5tVAIgdUp5kXY
	 wZcPdkUaPTv/L8kBnGuAEO+TUaJCiwWJa7tPj+czkqh1ajAoaHnn4fkVrfg4OUDFHNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=x3ZARYqj5N23Ijk4fUCpLYeK1kzs44V37KaNs7s8b2RPNKVcCUfJ+VL9ONgP2OMtybCh
	 5ADB5X48fngyjJPHzfVW+qULL9DNvN0B6507B4CvisUieZicPijdCzkQe6ETz3qbL3vT0
	 OReBdPdgX1kyl6Yafjqj4JRwYjKwkvCiegsPifdKWURVegU08X+JB4QUSMlKqLfHF+ld0
	 rmHAVjyFBzmNEoGMAx0IRG4fEIpjL9CxwHi8OzccrC4FrO4Aip+68y3LRVP13pCfD13DA
	 0h3S6HBKs7QuRjdeVqftU+Qs7Q0l+oiNof7+AT7prMC5vnt0hZv4WseGlebHUQuNl5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zvig9jw0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320D5606A687;
	Tue,  8 Dec 2026 20:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zvig9jw0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762367;
	b=XjS7vK3g6G/3TXP6CwX3IUmApxjfVSVvtBzx6ZwKIwx+EZPjbhbW6k13lIKDq7o4/Cj+
	 t2ytE0w2EyRIA+e5hRsPr3SzQApNioR+CSDeFOHOGB/Xyg4lYP+rqqXkHikO/Mc1Ae1EY
	 c440RNOzLHxaf7giGJXiFHe/aN7cMauEPxrul6xUTQ0zbNFwp1b7RshqeVlzQpsMrPm/f
	 OzIG/zTT8XG15GbW79Na2iB+ctkFZeQnQOwJxqdY085VT1DwhH0XvHfqoUAHWtxURHnuK
	 iwRzm8Isb6ltp9RJyvETkU3wIZGGUQTvOpnpkJwL5UUPFW02ssWtlfZFDJmwpEiQ8og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=2O0NyMT6pRkYuf+ijnV2R9PvVw6Fy8o8IZeXunqRBH15ZwoW/HIC+/i1Hy5ycgblNQt5
	 I2sVyeb+GGzp1kfCeOIzGW2jcfCgQo9yTe5444lYbuZyp3V5BS4S9gbljB+gOi4cEbnuE
	 FNumT60IawXaax8oJtUO51l+mZZ0j5GA20VqjQUPbj6IVnrhtGikEKl/Y62E7y8RG8Bey
	 EeiHokGLHmonoBuisyfJkmfCa2EjtNXdR/vzbvhOGy5piF10e845XwjYhp+RHP8z1QXRY
	 m3efBb3a/LPnFC6qo4QJdUAM5TTzAz2QnPMU7fNDrFtgtyc7SyquIjlgsNdCjeQ/M4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCBA11F00A07;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762367;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zvig9jw0LogBPX07huOtQu5IUBZI5nRJ96dtpa7+G+l21UXwNNaH3IzyhpbYyvtkc
	 +WDzdm7Q779kzdlzLVXR+75h1ZZWmkzPpqYypZpRnoI2ScBmwwPy+rtR/krU+4Y8Eb
	 pjUoCs1uiSgDw/5TlOGT1FpJgFf9VC8A9Sjhx3LKcqzw54HVJouNCIg6KC7D+SquVX
	 x5ZNh1KRWZ5k9Rorn1CvnjbbZSHNtG2gB7UsJ9gJxbcd8gu9rL5MF1HQrv7LHARur5
	 awiIGEkJadVD8dpFw6z2EtKQNISD0LvRLVD54fSwqfg/o5pjG/N5WdIztbIxOiy5AU
	 fbetcnHfpKBbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 487EB515A4;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:29 +0000
Subject: [PATCH RFC net-next 4/8] dt-bindings: net: dsa: mediatek,mt7530:
 add the MT7620 switch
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
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-4-e0ae0c27901b@gmail.com>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=3097;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CFu5owSIQvNS1/MgJBcjyaSDN12WfKBcWdY3Mc/1lh4=;
 b=rcYaQCNnNtl4Z9lbdlkqoMPaBrxgSz0HG4v1vaq5OdEkOYixZknNFgiXs5LEoaNCHqbVxNyzF
 uFSfdZg/Tv+Dz+AyhbsTNW03w4vuw9scrweGTbbF1/Yi7RX8fgm+jCD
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


