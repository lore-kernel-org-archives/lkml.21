Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803609;
	b=NWQZGA2x6QRGXW9Pn1gyeY1zx3YWUJjwb4eOs3PT9tu+TqKCC6gxvtWzO3yk57XqbkoV
	 vPegNuUFQ7igxhlpGYzVaw0rHoNQ5jUqg+c/shhuTK2TnsR5uD4VwbLqu65T6q8riZ/PI
	 V8KhEaMN6h+qVNq0/PSLBcpA0TMpegQ8lp3AsNzG4a+t7IS2dyA+1BSvcuUhwBGrkrSeI
	 58yqzonerY8HupXeNC4QSeUoTWRrbUGUV5SMiwqlmDPw4JMAPGRIo/El0GeMGTCwyxba5
	 6qA1Z/VZRZkzmw+AsHjN/bW9aTUSkXaYWD2oNYXZbSLA+ZqfzwAtTn55YSIN4YUVHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
	b=ajuozTVlaahb3pXQ/vmpz2w1ksEweug/FWAoCyjX7Qg8OLpEUS/fGWsMOLz2u3pLF+Dk
	 VXNLNpcExwBvVe4ZqLopgjjvKlx93xZQuJC2g378b3AoIcs1LoKnAIARk3pAOnMRCf6Fr
	 sqwOF++pttbr4xAuNO0uRk7t9FC/WRNyw8YqBOYfwKGj2oMSeQw+tqq7SL8HFTV90QJJh
	 w/fc3gLOkKsOSWgbYHmJqt2p1TkXlwHyP4OvH+pttBXchGEfsTvpxnLzVcc308STGpfuj
	 xqzQFIuLdnWH0y7pB8B7Sdp9ACc+l3a1W3soKlJ1zDtmMll/6ljXUF4EVQVRLgGix4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slotk4cA;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B48606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B48606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slotk4cA
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so723997a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803607; x=1797408407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
        b=slotk4cA5s55T2D81jAi5zuQxs3hvFD8ZRyuVC6pS+h63E2vad2x5TUBVPnJtfeqao
         KkebDC2iqZB/Q+U9otZk58AjHrxm2bKwN4lYZIolzt+jLXiVx4Fbo+y/EwJTz+KVy7jz
         Ch4JYbvtE8TXy+cY0LXkesIC+G5peH81m57+FpCc5evgcuex0fahFK2FK3PR5LfvLqzs
         aYArkNGAJt0tG77zcdskby9TP3jQ5rxMsxv3LymblvAK5fklfpSxqEYH1ujzTUJrA7NL
         5EaXHv1LVh8jIeYZ/QTk843m7XMzzsyd0s7lWsd3Ki5bhGUYuBK4YxZWwn00vvcGVIKJ
         yokA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803607; x=1797408407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
        b=1FDCxvkMAWPQcXB1OSx9KWty4UsCxgcsochAoAZJu+BeJOhb+iy5f+j7W89GPldLki
         Z1uOcD4ekLPEDGGgtOytOUlHXTKIYX0gLMIZ8QG/0V51vdwTOl2pr3TrU2usFJvP2HfQ
         p4Z/7kiRt3LZNrnAcBUnQlW9HoyNeY5bYNGKRtGJLP6B6QMxLNa9hsmNFS2U2Ubi7bEN
         1mCBed/8dLQjrWtCRP3rzpXRv3B4+Se6lOL5YM5P7fS7ZjZ012tj9wCeX5kdFckKTBtC
         DkbFFEtV5wD9Rkqd/HzTZpBk9yxCJehaD5XiGqF1x2A3U7gUDZHd3szjAfEYXOLkejJz
         G9FA==
X-Forwarded-Encrypted: i=1; AL+hErFg/xw3o0XUtdJps8AYRyrBmPsrtFGgEJlxVS2nY3gAqH08smlOSskPV963hveZJHmHM2gWRTq0Gtp+CsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqpwFfmSLvGnODUeOL5uEv4iQLF77chc96yDpZACFs+uGCxnzY
	RepGqHdCCEyRUkbNwiMwG/1+J7AA2y+OYlibUTeOodBJ6u69iTCMrDKWGNf/sbfk
X-Gm-Gg: AZFdTZeRMCc4PBYhQntKiWPKBBjLcejUF0xfD7XykOeau2qk2bOM+pxkmDUlcCrd6M8
	q5qJrofAaq1HbUSZq9IDaeerUv5pymD7ti1f8go26ng2bogvMoOXzdo8N8IF7PJc916LzyGXMp8
	rB42eeAAyu/gQU6XymvXKkBk0g4ucRevHBOPNsyMHTXMTdifRMyD0TOGKOXaEPl5yDsnR817aiD
	4KHfbRjbRrVFngiUIvhjJTDswJSvYnKNK+8J69qTNEyuM6v8eeAO7oMpZ3MtbPRlI296W3MBcJB
	1Ch03x1MLpTKAYWafdkzldkR8rXvYs+9DwdpFAjkRriInggs+C0PSkssyD6CSKFo3K1rLrf39uu
	C2SV9oYbmeYL8ZQapTPeOQEPtSwyNUs+/GmuRthFeUAX/orvGs3g3MzMDX5rCYsgQHeWSt0RfgW
	9MsSGxGBB6bw+t0AamxZ8n9hXEwwetqY1GvaL9kxK0TWDKdd+exarLwC4D/vgORBPh84jxf+B+a
	6paY3WtPbSQx4Cl7ISjskWXssxFswxIDdzQwNniZdBUSiCVLFcWAF+TTbBvTCJCeDlx6JU8WrsP
	LlCZQQ9zRZTVmcENuM+tbdcCTHsoWlOKi8HoPB6OriAC6Rq7
X-Received: by 2002:aa7:d353:0:b0:6bb:82a:ec5 with SMTP id 4fb4d7f45d1cf-6be65fbf95amr626633a12.40.1796803606840;
        Wed, 09 Dec 2026 00:06:46 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483842a12.4.2026.12.09.00.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:46 -0800 (PST)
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
Subject: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed,  9 Dec 2026 09:06:41 +0100
Message-ID: <20261209080642.24787-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080642.24787-1-wafgo01@gmail.com>
References: <20261209080642.24787-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in the BCM47622 SoC
(also used in BCM6755). It uses the same UniMAC as brcm,systemport but
the DMA engine is different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..e42f32445450
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,75 @@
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
+  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
+  variant of BCM47622 with the same block and uses the same compatible.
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
+    description:
+      The block has an internal interrupt router. Software selects which
+      RDMA/TDMA events go to which of the five INTRL2 outputs, so these
+      lines have no fixed function. Only the Wake-on-LAN line is fixed.
+    items:
+      - description: interrupt router output 0
+      - description: interrupt router output 1
+      - description: interrupt router output 2
+      - description: interrupt router output 3
+      - description: interrupt router output 4
+      - description: Wake-on-LAN (magic packet) interrupt
+
+  interrupt-names:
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
-- 
2.56.1

