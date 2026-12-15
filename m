Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374356;
	b=zNgx+Y/ks2PINCMg+Lg2X9EVAY5pz8FfMmZ/FUIzufM5/CJeQ9TdZvKP/i8853hHjYiY
	 YZwyzBnt7s1bvu7NGw5R813iHOwwkByxE54eTiTPnUHrpT9sJrq8A/85mwGiFY5lDviOB
	 sckFKnt1/9d58iqgl315ivhBqEETOftXi9+Gh93ysSn8WM+aqz+CtR2pJjMN8vKj9zdpL
	 OvCuHWiJ+0hWKhEpRWnz7+PPoq6+l1rhTpUKTDC9AbSemS3uwQvNUdM5bA+RFS9lsyMxR
	 7VBKsArsBIh3HIxGXUi4Uz+OuB0DQhI+/ym70TSpPqKYoScAp1sNUaUhT3IEIgHXH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
	b=TpQES0E3HjB8iDtnhTmSLUPUnc0Fhy61QZURpr3mxngNaP6vSOwl91mAZkdh/jCxfFHn
	 6xC6UNHVjjXBuuqjyQoV+dNbYxIidAvwFf/r6p5WxF2ZPBZhvNTyViUGO7FXlY2vbfBDu
	 UHcP/42nm4QelmF8IpznarWVKq3Ct87xl7K7Y65i+IHjlY3qT3fIqN6D9341HYFDvISbQ
	 STW52LOj2TGLfJLzh8mGLTPmRlhAQGU36csD5eiS58SBx7uJ8Kf0UOlbu2uOcq4SFJdk+
	 dda42dSf/xFUOk41o12GeuKivVa5gQnZggvNYE2r1YXo8pRTwojMLWOIZjYU/wVAeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMZ6sCvA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112C5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMZ6sCvA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e47347279so958444f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374354; x=1797979154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
        b=LMZ6sCvAoDvath4/512N9JW46394ByJnIsWAr4YS5CoyBce46UGobARBezWXwPh8Na
         LWTLcsHp2UlBrLPoTor9Rf+nAvapKnQC/Ylg3BOQ1gEaGPS3eCPbF4P/xBX6Wp36ZRI1
         gLu/lLE468vVhjq5ZRiAqeqlx1Jp5qRtjniL82xJGPqspIC64AZsmJeqq8hfID43hYx0
         acy4Y/j/JTkkQdmpyzzrTe0QmM96u/2TMBQ5A+HqzyRWHDpuFdU6r2mR5wyydPYuCiUz
         6mws9rf5HPYrQM6Fm5fc7nYdwJahpbbBMTGlHBdyK61IV5pMtSZGb9CIf4k+yurh4ta+
         aV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374354; x=1797979154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
        b=StjpNy3H1yC9Y5IE/ZIew6BGbgrqa44qKls9uE3ZRuWLLfaP6xkqhlZ5tOU1kBdo90
         q6OKzQ1hF4kusO4kbSOsdp1/eJuJPUarAM17xKfo3eFub7cHP/7RP3hCyKhrbI6xlrRm
         4/apv1xXn/RBtDr4WTzLM4iUwPZBz/7eRJG/n6ackWcLizvmWDrg+19dcfhAue8X8Fwo
         oHvLJjs4S3Z4Qk7bUbRTtih62UgQtT8bFJnq7prSNt7LtndVNKDsdA7OYOoBxaYEGeiE
         ctUtd4KlzyaPpUmeBCXWwMKHSyUKSySSVMY6H0seRWILZITRPa6uBc5uhZf01yEep70w
         FZMg==
X-Forwarded-Encrypted: i=1; AL+hErHBhKcAfknMFTFgMuRZqHIW8Em5JPoWRJhiWlpgCRzrQZME6DQVqUTrbvRvhsp9npJ4/1u3IaxKRHu+/RQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfYGcA+B1sWo0Qpm54nCI3Sr6AAUTawsjiyufglrPwljC8mgX5
	oZq2Cw+zcxevwjHnTMBeX7gCM/CkuZDU217RYAfJ/NOlhkpYunDA0/QC
X-Gm-Gg: AZFdTZchHegk2s/TE6uLE8WCt1drr0zX9HzOV5QR/2CWKrNRfSdw5tUxNUZmoX0rN86
	Fpibg9Fv8ePux/h2Lfhaf0CHLefZF6KQugIuGt2Irex3aDVE+Qsq6IFTGIFaWQT07+eQwoFgtnT
	yh4CqziuLi20XzNcN17sL5DsSQ25L8j1bKfP57s05YU0J0/XF4+YMyd59UDX/XqDn9I/F6E3Td4
	ZIlKEsFIunzvv63LschAJfg9d5n99iMus0PPSKIkXU5RuxayPRP8VaxIvLCYVxzZoOHc7K561sw
	JLlna0DGjhfQNt0tStm8R6xKPUSgQ37StsT6w5MjNnIjEuM34a6gzWMmRBaPUyc/LVInSNN/Uqc
	cTCVCbIc5KyeOwg+yQpdTOXLjdo3N3FOTXP3nO9PV4UHD4jZEu7BqTr0lAcxqbaq2VKtpqC1yWh
	fz7/zS36WpC9MB5hj2gdB3QKuw6+dU4lHlY6TwFd0thY4KWze7IsqcMP7z9rGlpNazz/w1tiA01
	E1LglwSfhuznaT+pL5C8y5v84CLq2BXWr0hlMeLhYu6brBiCI9hTpkvKz2j2EVeu1oO2EC5J0B+
	1HS12wlHt+YQSGInZzkYlyrObg==
X-Received: by 2002:a05:6000:2087:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4ea7dd6a0e4mr478033f8f.45.1797374354577;
        Tue, 15 Dec 2026 14:39:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1254287f8f.20.2026.12.15.14.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:14 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 02/10] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Tue, 15 Dec 2026 23:38:59 +0100
Message-ID: <20261215223908.177979-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 53 ++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index fa2c59f1f432..82e14bb3f0ac 100644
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
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+        - power-domains
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -99,3 +128,25 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic1: interrupt-controller {
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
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
+        power-domains = <&pmb 6>;
+    };
-- 
2.56.1

