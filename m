Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485248;
	b=eC6TPF1eOICUykkDsmM5DkCLR1x7gy7vseN7rnQarBTKeZWB1AmdiBSaj6SDLycUTjK8
	 immOhWidoyjp6vAoxo42b4isRpxmSkrNxb5bOe9oziUEZCppUaXjhrwZepi6IPSS44UKK
	 E+iTIZLynUEVN4uQOzer5KVRbzW7H42RwIwHh0R9UK4H4BMtfzP1O2Ygf0UKaCi4rJ72Q
	 Pw5Zk4I2XwUyYVmKBDD7qhumtlEJvJVqhT+Hr8agYObMTcV63NP07YJYqI5una+0CrXL8
	 X+Xx4K3jaOoh5iI2oyPRpin/Z/0COdXbTKAYVSc4Kux3pL0H8HH/T8k4vfXDNx4yCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RPo/eTMliYsB85Wd9ybexsAD+l5qdlmVfqIlaxXJUqo=;
	b=mxry/3QxQPCeqB7LuVf/OyF3Bntplj8p5ZPR92nApUYhg7zF+BSj5IdoCNjWOITu1bdq
	 tH2osKZPCuvsjv+F1k8RsZxECqyVHz/38b2LGZM5tRkU9pw5+FxYa5FfHF6gNjp1WLTFb
	 t9dIxRTf96RPimbw7T2yX7Ewz8ipcnI/7w883NnzlNog/2ftttgIuLL2lVHFjnm6cu+PH
	 jCQv7YNVFX3xBzZct5fopCdXe4f2a3FYe0KOGndDZ7C+XziKBqqrj6SJYjEvZiXYNO9+C
	 0eZuuC1j5BJkY0vXw1Iloffap8fL0rXu3dzAcsfBJDpILW4o6Pro6OVA8z1IFcOwYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCt8bJtW;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000AA606A322;
	Sat,  5 Dec 2026 15:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCt8bJtW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=RPo/eTMliYsB85W
	d9ybexsAD+l5qdlmVfqIlaxXJUqo=; b=XCt8bJtWIJ9NQanA485mxWSD8xr5Mej
	XsAToPXc7P3pugAJdp7FppfKEOzyHWhlY8XFUsB397YdFWitZl/CEBXesz0WIGtd
	yJeOJuRniZBVNJl6mUqg0eHr+5wcN8JaYVC5artTQMut1sZsHnTd46V5+B0kr6Xb
	JcNZw1V0Y2ds=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S3;
	Sat, 05 Dec 2026 23:40:08 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Sat,  5 Dec 2026 23:40:01 +0800
Message-Id: <20261205154002.13537-2-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261205154002.13537-1-roberhu001@163.com>
References: <20261205154002.13537-1-roberhu001@163.com>
X-CM-TRANSID:_____wB3ZzlXMBRrYH4nMw--.1996S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxur1xtw4kAF4rXrW5ZFb_yoW8XFW3pF
	Z3CF1ktFWfXw13W3yxt3WxCrn8XryUua1YkFWDXrnrKwsrCF4FqrsIkwn0v3WUAF4xAFWS
	gF109w1rtr1qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMJPiDUUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BgCnWsUMFjfBwAA3g
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
compatible string.

The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
China. PCB silkscreen reads "MR-DHV3_V1.0".

Signed-off-by: Zunyi Hu <roberhu001@163.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac01..f91c7f6159f0 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -579,6 +579,11 @@ properties:
           - const: allwinner,mk808c
           - const: allwinner,sun7i-a20
 
+      - description: MR-DHV3 V1.0
+        items:
+          - const: ailian,mr-dhv3
+          - const: allwinner,sun8i-v3s
+
       - description: MSI Primo81 Tablet
         items:
           - const: msi,primo81
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..80315fd860b9 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -76,6 +76,8 @@ patternProperties:
     description: Aeroflex Gaisler AB
   "^aesop,.*":
     description: AESOP Embedded Forum
+  "^ailian,.*":
+    description: AiLian
   "^airoha,.*":
     description: Airoha
   "^al,.*":
-- 
2.17.1

