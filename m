Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121089;
	b=T7IiI8oj/wNuWsxr6En7ph59qdSI8o0DeqW2uOCQhJlX4h0r+5J/IWuIJ4OpULXx3N5f
	 mU5HwXiiW981hG17P/EhWsIvsKjPl0Vd5GLOVjxJiuZY8zFnE6/7KShzJPdeLAB+LnctQ
	 gK9kQBZcs5RUakcVz7O7/I21vvFzD40ygAGDGjJGmQ7zgap3YBGOVz8LsZMNgbIfNg/zV
	 Fo7VbPRlHaW28Wu8udsPaUhQAMYNrILZe4b012/FEMFjU/vxIeN3FJxub172RvFhTcWcu
	 c5ncLbyS7KyvvA/LU1NIpYywLfT2Z7oTMTdUjy0lKLFrLF/fBLWh8yisbV36BQaS4vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	b=dudual6W9cVGvY7tkdk9xw31mBAPoUwVp/+C5yHQTtwUmusXJNFfZqkTnx45EuzhpxNE
	 Y6ggSp+Arg5HlinUV5V1B/NvRrD9xrZtdEnnmwNgmAJMcTI8TYRZA/y7hVf/IQ42XOiJ7
	 AZeCu9ZHK7SADQJY91wA+3u6/V578RM6o+mCc3IUoJBzYSeRArCAVFUwDQPBU6921P6bt
	 b/5aoFxMh5xUhVGv9P2RoQSXJc+Ow67FoAYxSWOfb9RYUWuEExa8M7s8hBk9FWnEiw1KF
	 N5E2/VmEdskZrLQoNcFc/vfHlS9eYn1IKGW9vIbT4teh+VNZH6mU5ZrkWAwJD8EUYxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNy6ptuy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FE4606A684;
	Sun, 13 Dec 2026 00:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNy6ptuy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121089;
	b=uDzn48vjE3htsJqfbPZDYiSypRFzHiLOjVRF/bT8/pEUdbzkgCET9/fzylJWLszbf6ks
	 M2mD0UaKnGClbVedz8f6vitMdeMtnkSMp5yqBWOV1RVHUxf+sIhSV4O87uWo2WoG3/K7E
	 PEBRZEt2gDXUqvwepHzVR/JUNfpEphVy4Ud8o7zT9BrUEUmvsxQrN3f69zNgslFjlG5xc
	 Y6SXinqCtE6auuuWVzOMZ0LIFJKo+l+ID70pSu9AhcvORD3rw68BD+fDBRsXi1/hw5Cwb
	 gQaqARrBJRWIUm5NcSRCYoOQ2QNnmm7n8jMGZSlA9+hyhjtNzO19z+eda12s3Oh1dgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121089;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	b=nw7SsSqQ+giCePqhqBB9Vc4+sEIIaCmYk1P/F/fjgcc+E5C5uzhsz8rvf8rKJJrDzhx6
	 CWF7hYKZ2KoFBgbKf7D92YhS9fJe8uPErGSRCx5MIRrZdeaFv1dS5O4tnBkTDG4TTJC1Q
	 Vuej/Ekt11Ki2n1l+M7ZiYCNTC6BU+RQU0ZzqGT0o+dFxgnB3fmlRsAm7XQl6Jn78423a
	 CO0Ywo+pPVSAmslVWgxajpigDFKKgmyfNG0S4tr/MAfMh7ZlSuj9D44CHgeE/MdkcUkpP
	 +DoRl7GBRtQ+1dk1oKd+13iD/NWaZoO8GiYWXI/AvhBH232oGIzzJ5UmDyfRLC4fb9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 020001F01567;
	Sun, 13 Dec 2026 00:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121089;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CNy6ptuy3j8qJwAC8a9EiI95F0mxAhq4hnSOCzjdOP0Ib4Q9x7S1AN5uPAxwajsM0
	 1XsK6uC8rJcU/Wf2BMxvq7meoUw4W7URzOOqIULTKD8cZWpdd9L6z8ERt0KsUx1FC1
	 6CTnV8RCZmOrQIMjCUZVPWcclOz8HZkRx/pT+r5QsPliwCNFXoWVDvZ76XfoJEyosh
	 RNLrMqP9BNg/NCgjf6PBy9n4wC+ziJ3g2PjkareKLxSX/rTl0KlSm80eikCQjBaYkK
	 r0kXq3VVgvVJ43Teh/XRFaN6iV3wgdNSVrc5S1bVQt/iulsGWjMJMuPnPm0IY2Wrj7
	 e9eDob/tInPuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E8EF5314F;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 00:18:00 +0000
Subject: [PATCH RFC net-next v5 4/6] dt-bindings: net: mediatek,net: add
 the MT7620 frame engine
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
Message-Id: <20261213-mt7620-ethernet-rfc-20261208-v5-4-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Nelson Chang <nelson.chang@mediatek.com>, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121085; l=2945;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=6v7BhAQJDkXu/v3k35CglhvpeDgLD4/iWpS7SzylbDI=;
 b=sK+rgdJA0FCR2hLx57DhoCSr7k54Xu+vfAtpXiUUgkj4dbz4yUpZvDxmIBJ/4jCTUr9jjDIBZ
 h7kKE1jWU4qBXoFb4hN6MHMk+qAIj6GReb68PnD+b5mG1LoXLeUL1Hr
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The MT7620A/N frame engine has a single internal MAC in front of the
integrated switch, one FE clock, one FE reset and one interrupt. It has
no ethsys syscon, and its MDIO bus belongs to the switch.

Add the compatible and describe these resources. The single clock and
the single reset are allowed for MT7620 only. The constraints for the
other compatibles are unchanged, and they still require
mediatek,ethsys.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml      | 55 ++++++++++++++++++++--
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aaf7..856922178d19 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -19,6 +19,7 @@ properties:
     enum:
       - mediatek,mt2701-eth
       - mediatek,mt7623-eth
+      - mediatek,mt7620-eth
       - mediatek,mt7621-eth
       - mediatek,mt7622-eth
       - mediatek,mt7629-eth
@@ -31,11 +32,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +59,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -137,6 +140,53 @@ properties:
 
 allOf:
   - $ref: ethernet-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt7620-eth
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: fe
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+        power-domains: false
+        cci-control-port: false
+        mediatek,ethsys: false
+        mediatek,hifsys: false
+        mediatek,infracfg: false
+        mediatek,sgmiisys: false
+        mediatek,wed: false
+        mediatek,wed-pcie: false
+        mdio-bus: false
+        sram: false
+        mac@1: false
+        mac@2: false
+      required:
+        - resets
+        - reset-names
+        - mac@0
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+        resets:
+          minItems: 3
+        reset-names:
+          minItems: 3
+      required:
+        - mediatek,ethsys
   - if:
       properties:
         compatible:
@@ -473,7 +523,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 

-- 
2.53.0


