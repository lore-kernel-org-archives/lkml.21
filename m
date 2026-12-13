Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161669;
	b=3bvm4vBAG1D3s2w1bLk1IBOnOtkI8Pe0HZiXQJuZyzrp4jRf8VlNZeTf2G4Qfa2RsNp+
	 dK/LVjobkLWZwrLPFGY/JylGfAvc5fTwwxO678P451VeYkCotcDWzAIwwPogaOSBng3Hz
	 0tOzRoTdePwUw5uIOjl4NWg1RMntgtLq7m/OJoshLwvk7CFMhW9r6AvxJGu7Yc3Wk7dQp
	 rSZ+mCZsNYlfkSkZ0tAIbu4dfZ66N/uVda+4l7yrOnzEH8kmhZoWTVq8BvmDy0FJuq2+D
	 +iz5sRr7batKj5c0bhk87XqH78VX93x9IAh5By+HqZB6nzHTdlYDRvc2we4wO8jXoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
	b=wtDuYrlLZJCzl1v713CcbO/SSKfwPIDBCGhQuXHseCVtEPH3HO7Xg/EXZ5W6fqI9v8Nr
	 xPkEBzQvWfAcA+BXfgrJmhNBrCiBb+boKboApBkQHJRmkgJMoX5AzXjSDV//wYdlYtTZO
	 UI5hyeizavX2tVr6KRM+K6HLscduQhGNN+t8LFNUiLaOQLw/dRLi5NcdUxG9htGSyftR6
	 EPQrVANFNbk7dcWTRjAUHqNPGwo5xOWkvfd3wSxhtO6NvOwkoEIqeWykHDPAXLQ2VV/oF
	 lpmb9+wAaLm/rBhW0jSlooKRWMa8xUUBiIVIIgelMIO2Vr0jQRjE3Eqj/z/MlxCYrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A87B60A2615
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A87B60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2869698a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161667; x=1797766467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=bFdcLwk4a1wXWLJlowvMxe4SfPr8D0alay4quJaIuwHhOFxWldXtVIc/c7d/dXc4p5
         43dtNnpX35906NRWeLrOBGadgRbCXqhAgDtI41Bp6VZQdByiglPG9ASEbIjyhFoHu2vN
         Qt/wy2NmjxRaI1tkSfonvrYgtKKTZOQrjiteenEbrLl/W6bXMJQvKxLCVL/TLxJi1t5R
         yxzwEcXQcEV+shP8FuLNTBtL4kL8YMph3I1mk5qPc7bXcxl44yw6tAOkCHfDn5CSbWLR
         ajcTLSvvSnXHloWC3d3tj8yTv3pSDwMvv+TqgQvK4xaalbDxkPCIREZSTkgLQ8+9VGru
         Dxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161667; x=1797766467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=hHfcpwp4EChibOSoMyThQo9wSPvQqXIaz9asc2fOHi1tA3YNJpjYd7PWS/MuPffcuM
         kM7bCRm0/sSd8PZQFGEaeWzdWkDzqebTq8ssEeGwi0r7Di3z4WJMEt5aGF7jFD/LFPZm
         lGBk5J0q18zDwuxOH99ZbfFY7iN2ErhZuONtWQcr70B9yA4vBAaMiSU2++nQVSs3ZUEM
         +fLVycxhGiASQeBNRLjhDyOXl88aXk8g3Ow2AvZx6ZdcYbYuVMOzRvFBNiawdqp+N3uD
         JZn7vjy67zUVaVpztGeXQRfY4g5qtWWimUUSFlM2ZU8d36LFgJ0HA4gjBdsuCCIyhlIk
         OVwg==
X-Forwarded-Encrypted: i=1; AL+hErEKftItirqND0Z+Ouho1a2LgsNPTwIBEpREFPSdqfmDj+i67GGS45Oy3AdYA1Qh9OA3qPCIErRkoVvaoJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCpQ5zUAk7iKTt9Cqa20qhEYWSPg57IB17YaV7SPNpA7ehPObW
	M4DO2Rk2gjU1O7SX8QMA4UumI6AE46akkLepcd00m6qwbK5y99WrpNAS
X-Gm-Gg: AZFdTZcAsZOihcrmquh4UfjjkY7otkB+JxjhbIkTjkfnEXaQ0YEILcvh/rGIh8VFagp
	LQkoqifJWvk//ovD4GPsbC6QQXZLOPO1soPfRKKupHBLjsKQW4iuh/vI9xCI1IK24fCtPgQsE1S
	JpgHbzrnKwwKxAEXrcItAPbL8enup5y/Ajf77EwmOXXWI4BNqsjx86qGIg18Wdly3XB0O57dl7c
	Wn/wSK84/5bFi0BGUBjeDhsx8h11rGWk8yyYucDfoD/NB2/zZJdP74QHdHZ7P2BaFKsPCF0EkTf
	9GRGG8No59w7eL88OSdNqdB6o5bIY6ZwVW/iyMk5SMx8maE3Glmxa3dvLyx7VQ4F6uql3NPGoVQ
	kM9qPo2VZ/pA4HWmoUa+KeDmQMu2Vs/cyBzQJ2TthhlNfoY+aYbglJ9hY7b4IWZxtK2PNiLtGkA
	o7+K8VGq+19ior0zd998dYuvVqUMzX2nDVRkKCXd1E4Q8zHl+fGpAAlI6lgrX1mZmud5QuI2Bhc
	8qCLH38gvLFE6H1SVdUqyFFrEq1eSH+WWprQ4sbcmdkXwLId6WtI+DNrcXSFuuIzw9dNuHTkx+B
	K7hNJEMN9aiT23mJPKlRwMbjAw==
X-Received: by 2002:a05:6402:2351:b0:6c3:a4be:d6f1 with SMTP id 4fb4d7f45d1cf-6c3c78ed8ebmr1429305a12.26.1797161667073;
        Sun, 13 Dec 2026 03:34:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1dcsm992329a12.7.2026.12.13.03.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:26 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Sun, 13 Dec 2026 12:33:40 +0100
Message-ID: <20261213113411.2139181-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index 14a59b4828b6..6aea7898e817 100644
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -26,7 +26,9 @@ description: |
 
 properties:
   compatible:
-    const: brcm,bus-axi
+    enum:
+      - brcm,bus-axi
+      - brcm,bcm47622-wlan-axi
 
   reg:
     description: ChipCommon core registers
@@ -47,6 +49,9 @@ properties:
 
   interrupt-map-mask: true
 
+  power-domains:
+    maxItems: 1
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -57,6 +62,30 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-wlan-axi
+    then:
+      description:
+        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
+        addresses of the internal bus. The first entry of ranges maps
+        them into the CPU address space.
+      properties:
+        ranges:
+          maxItems: 1
+      required:
+        - ranges
+        - power-domains
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -100,3 +129,33 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/soc/bcm-pmb.h>
+
+    gic1: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    pmb: power-controller@80320100 {
+        compatible = "brcm,bcm47622-pmb";
+        reg = <0x80320100 0x20>;
+        #power-domain-cells = <1>;
+    };
+
+    axi@85000000 {
+        compatible = "brcm,bcm47622-wlan-axi";
+        reg = <0x85000000 0x1000>;
+        ranges = <0x84000000 0x85000000 0x1000000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x00ffffff 0>;
+        interrupt-map = <0x00001000 0 &gic1 GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pmb BCM_PMB_WLAN0>;
+    };
-- 
2.56.1

