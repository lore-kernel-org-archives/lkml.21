Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161665;
	b=KYxqDMdYhioD6Vkli0/wYraZ6JN/KGDnqihNq0idCvhxd1bLR3grn+P3lJVKNgJJBmUH
	 Z5Q8isC58f3lPw9R9Wwk7YdpRbRP1GWZJGMOyqXyRkeW0bHaQWBaqWhp5XX0vMrzSjPIm
	 zj/duydksproSviwLOZ1qq5mYwUYmU6du8wNfF+gyxnLRUgsyLJSLVeSuykTM1Ldn8OWR
	 rgFWCYYUf8GqVB+siLbCgBZuAOlqL9SO9xcL2pk/WqGxnactU8XsXkS1HJUtVDZtIwl+b
	 uy+6tb1QThCzGN40WcOb1o00O7cTZlOSEphu+RiBlZzS41d2hK3HXyRQhcgNnsL4BPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=a+T8sBtLc5nSoQYGvkKYabr+fCsIlyUES7ZPt+0C+HD4WMutoaefrrH3jjkfxLenYjGm
	 7/uzohjZf9F3hYGBBv0BTQpJ68KHIHFTm4H+7sLpLjelkFxLWhG4RuHwz6YBxGq1WEI9E
	 iKqT6EjuGnal/uWmuihhJIFE1GDfaT+wfdLWFtQOgMC0mx9+VeI0S2Y6CY92wSrDEkl0H
	 3/WKDR3jlGTAxqFHfRcHAiZyusVX0lDHvEhkgtKHWHbiAKVdD1S4BY7ib/eQMxU4dVJGT
	 k+Hk/eOJAdbDRp+8rXLqyRy3E/AwaHWgzsokfr7gF6SqQXWWjfAuo0shXItKf5gVM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AAE606A6A4
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AAE606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so311116366b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161663; x=1797766463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=gfoXPugZ2cN0DRRhhlM0XlgEb4hcAcgYHBAbb145Fzm2H2hO0VW6axQlSIVpw+oxYr
         uzv2752kgnf+/rzNbO696/9mr2fAy9uYwgfraGT5qmTrMa4kmwcDGiDbSXptp/3UEvoD
         9LHpaI5yElB6h8BCkPiuWutmw/rfinhHLVrgNuyvROPZ6nyv/RO+2D2EPEk9XP1tCkZQ
         if+tvhK922vwvrTEIIdMBvXbuumDfdEcrYoe1MhzFdHV4IUyH1SJKDGfsCwnofLpqh/1
         SSBAeSK2fYsm0PTBtcXQ0JGFd7N3XIYY2pH0HCHfnuYFdWFkooF0Ecsf2wLIyqLjRt8p
         V2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161663; x=1797766463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=cQS4v3/tR4HpKPdP3NCRvrXztwLpjjleppMYWHEOJ9lTWLxpeuGsy5gSXBqcuMqWqN
         DXvDGlaUOG2PMsbUTki/1i8qIgcFwp87SYK882QRfnwZQSor4J3DDTkezLJNyBOCm05/
         8eDdLNVIJsiK0wmJIa0d1aPdkfqV7tUioRJXOZuhHqijA+cUvlfLBQK+z+SVSpATW++G
         tSLNeFyK1EHPJ5X2P1abgnAD14SIxgoCo0akQdeWG6Fbr+wlXmKp+tOQzGNzEC8eNxfi
         74eWOAVDTFKf+JdgtOOShkS3mTk5jiUv92nvAewXQ8auza9JW04U15+IwuiPNmEPMud/
         PsyQ==
X-Forwarded-Encrypted: i=1; AL+hErFpNiiwjYgcLx8T1ModQVbwMADJhvegcanbLblEU8iVW3ZL5ttRTDAsPWiBfKl8gk70mry3vf3IScVSIRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BCmnRawHCj8udKczl0XYEEeQXXX541kD7wHXtZoLCr+CCWMvc
	BxHa0phsTPDZeNXJwC9ttUoISr1ippvJIfh6c9tdLLwuiifjO/5rXBku
X-Gm-Gg: AZFdTZfbwB7API5g0g4LDTFAQmca3ZkM3Du4eIboXvNxUOl1n7j3yIcKoUCMX+O/0U5
	L8B40ZlZjPcW8xQpnGM8mmsk+mVmRqHlT7pMOxcUUrvVy71NgoJdqLSbR7cnWhjaGj7EN8yRvxI
	NnnQe+NSC8a8/j5OShaETsMLFjbIBj2EPeu94B/s4dj6V4uASAdUuinO1jWA6MJC4pEs4RZ4pjh
	E7/MhA7lG7jezFAlGwGKkoQzITvvjo30SpDbQZ6xqqADH7KyTSl2ZzonsVyYMkQWyaO7Rhmf7Kj
	4bffHAFOi7Lq93xGNjuquuM7Z10rtXzrqpEmJcTEvSWfgxstkQONc/HFKRH6FpObIcHPSqVGfab
	lBHmeZrR5ONwIbomwPdLugCQCaWlV78PuTrID+hiv7DTl+GG299Su4MZHX46t6QePTsxfIiEJp+
	v8jgFsqXMTNiuB1FS82+VxSCH9mPVZaMiApzBdWcpLNYVKpu27wLGTp8eEnRzK6w3lvMq1NEpyQ
	rkrFyOghsfrxi5opdx10tJBV5ql8+umQ2T52F+V4HoyJsRgFSt74KggfSVUb0MJh32AbpxZUeVG
	Tx/BADPa63iBtKTP4JGaX+4nFSVjhznFcsMGmftNCorZVcQ=
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229392866b.49.1797161662804;
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560180735asm55964766b.63.2026.12.13.03.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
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
Subject: [RFC PATCH 02/25] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Sun, 13 Dec 2026 12:33:37 +0100
Message-ID: <20261213113411.2139181-3-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

