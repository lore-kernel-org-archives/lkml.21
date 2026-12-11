Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025025;
	b=nCpcrPAfldH69EJIYOy4IjNexIuKyVVQ8YE1JY6m/3RyYSs5t5agwttuqiGAg4eRU91O
	 HCOr0OoHsVnrx0EfQL3ysHH0lQGIeOSFgH2iRjnRdMooDK+L/ytY6o/ZXUCGLDvDrcvCD
	 uP083T44budOPtyYWdAF+juj4yrDkPThbms0+r7F9fre+J5zao1VMTMEn+Hz+uUWyuvBr
	 dWXRZ11tE5wH6GqKV5//wCds8nzUCdYe0cYSYn/cJMXPht6qEN3J9hGqnEHY0L9tsoGYI
	 3eex4ydgtVeMxbP6HEBXGr+MS7MpswfhmEuJaWKamnYXeaMqolLdFlDsvOcQ1AH+HlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025025;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=gdEUxZhYpHB33TLGSYtd5FUVdZsto/H2j4dFHj0TG4X9fVKxQH6q2KkjXoKOKR08ykIY
	 cvhdtFd+ImCIydjsSboHQpmkWsL9B9JyVMDHPai4A/K9RRb3quoAhezTZuMKEaWbX9rVv
	 uRXC6GnSDqooszf26Zot4tUwqMuRnXn55AMZBe3fvFue6/ScASFvVgFsgx9C5vG9ckzgY
	 PCLlg0wtJfSMjaws9Dfzygoa9K36UpY0rDO6agoOBePzAWDzvJQAel1wxdCrs50/AeX00
	 DxjiAUs9syWp6QDwIZEApySTCiBdflJaFKIjYe9fEiWNMxYlLeldpPTngehFhW3wBRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTjnyVML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBEC606A685;
	Fri, 11 Dec 2026 21:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTjnyVML
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025025;
	b=ImvVJb9wl8smi0sj4nMRoTPUHLnqCLxwkkJ+ms4h3ddIt69ZP8PF+zj3PHEY81RuUTah
	 6riG6N+JheLq1NlDBM1QlYWJSMSsJsHVIIwGt2VuaSlbOwG/aRmVhjMv8xapo5RRkYNgY
	 HJjoQPjRQwe/AudVd5aRXbcYo8O3P+abra7P1Rv3DS7gtTf4mEfp9egf3Seqk48/HcUUm
	 U/aIYtbNpR4p2rxs0j4vKlAsdiusLTMC5SLevEB9+qZFKHeSTv+9k+Ha134UoviFNl5Db
	 Pddu6cRNmvN46u1XVwQcRnaMtyPsGwxMwMysY9OKMKUlpQyqty03eCrjDo9CtLnpMcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025025;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=cdqmn9GflU8z1itdlug1wXd4rj7ez0+/+F0kk4gVSe07SHR1MaBh2YGi4c2fgd4OIbUd
	 TnkTJnCBO8zjLrK2/TWr/kmpPwQFfPid1BBG6hr7qX9AsagykGw5MJGMk6wzsE4asNH/F
	 WGTDtZFPS2Z7Xnpgo0G4vAfoYT9QcuuThbgKa/0amnMwt75UIK0eQoOCe8l1+2i8ocw3T
	 yHacO3lgfXCqAOr9BViGQOoAeRnsEh32Ugbhh24okiZcvBLfu0ltge0IJvzwU9deqYAOh
	 jS3eZaDCMgx57TTeOlYtz9xTY31tLkpZBrZYNIfb7PDNM2u6mzEgty/ZRvF5HQ9hkKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3EBFF1F01566;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025025;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BTjnyVMLsLllO0FArFwLj9laVqUQ00iAcD8IqNaLUbCOZ1bEZJAA96fFiZhg9bELn
	 +MmTB2AKP5xVJZYDml1/4hcPwkvw5osIn2gMcQX1d2Bm+kFhiRFIF8lTMRmLEimxBW
	 KjEFWFQSXK9mie6yc4vvZxw89Qxf+h5+epV0JJu9yEgKrbrPzM7mvIFe/8tjgt+CZ0
	 xx0Au+EghptpoMQxSp+ryYYF3ZtbHo7WtgkX5qNc6pw6SvUhi4EpnqzLx58yAj7F84
	 xnrZvBUJXDL+QxYOXo87Mwd9dI+HTrKo0JdPLPtTNX0yVf06KZWvZUjZvXGHf0CvkZ
	 0SHyMm2RpyxiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBBAA52ACF;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:37:04 +0000
Subject: [PATCH RFC net-next v3 4/8] dt-bindings: net: dsa:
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
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-4-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=3097;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CFu5owSIQvNS1/MgJBcjyaSDN12WfKBcWdY3Mc/1lh4=;
 b=PLHyk72B8Gc50uya/2bI3OiL95znId1oeck+LBg40OJ7OXIwzmKW6GwbATTsu1nnz7gUs5J47
 uUQVNHoibHZCxnH8RVCvQZMRxcP8wmwuARZeaht4IQmlBprdSe8trKV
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


