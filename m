Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491369;
	b=2JGDGOQYYL44YJRzdZZi8Lgtz8lScy2KGpx9J8q/W1Fu4x01dPb6FyPiFuyX70EOaBDo
	 kztVLnFD5Z1fk1d+JArkxWnVf83c/fEx/vEkOoLZbBjMUJQrSgIczXfqvEC+SxEz6EpNz
	 03O1YVAsODBXebP6TzuV43syTcyp+hhTIJMtl9YJLBSFgKwK3+FyrBuKjnzAzbKIrtugy
	 m53Z/MrL1n7wfjzq5FGRTfxazIeGhP/70944b327ZVoA13r2m4cZd/BEm1yfZkLkraiAV
	 lOxBU8ssr3lZRI9HCXyXcff4zpA5T0lbZA7WYb49RZjnkKqCITgnh/tsLMz5d3s5ATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
	b=PUiXH+zjfos7CduN8JLehACyLE2i2LEXQ9o+zMHMDxEyGBPK7OUBXoncbc+uFU+26EOf
	 Okq7spJPKVb627rqjjyvNkxL9UP0sZnnBIUdtP/ADXBTjCFoEI2KR5p+ORtlAn9MzEu2+
	 tILR2WDxPH6csYXU9wIHDIan2kUJfy7ym6NbH1QEU9em6fkKRuhU4pUobq10BK+DJrzky
	 AYxBRSI9oNbIB1A6+WduqKoWhwCFvYJkUa5SJBVrRhUxbnr+9WELPuGMkd5EBLZZsPKQt
	 VISsjvzeg8AkfYX2BJ4RM+DUgNbESPNic8S7WB7EEOf4VaWUU2v0Nsies+AErERnrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cj6hqh;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434AC606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cj6hqh
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1319509a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491368; x=1797096168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=x6cj6hqhSSESoUkcXmDC7cDEr+I7XYKjjp8tAn3GJukB5bZ6jYu3oC3baCctz/U2tf
         tO8CDnM3AcnkyAM+2s3KhVWFRJekvcriIXWHFiEt2UWyoNAG61mKDhjL2tOITHIku4bZ
         Mo4j1J49kTgOHKuqyRxOvaWHg+8aUrsjNvDTFcNw9gF8kpYaT3NQufHV1WVL6ZnyQqJL
         YhEgCYpltMSLWpMLh9iUSuFc+PhlCffhTTRZv9MwO6/bCCMAyZPWLUFpu1gIEZMWNcE0
         2Wx2QxBgBWDM+MrwDOFCAnP1R/4j3D+Dzffs3xsRE16nj96449cKNCFVeK8QOcCcFste
         hYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491368; x=1797096168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=E+q2epcNwjRxa0veedeINP1wtbD8xj5r8sgbpdPW3+YBQkE422qUC9tufGsy21iXpS
         pGziy+wJJYxynt9H5Xr1DmZQ4dgcqPJrcMNKZ6TC9pLB5SSfzBGasQO6khMU7gHUIuyd
         INmPT9rQ0ky4JiUWLFLeFU4JUs36ngC0kXuqrCeSTG69esMQmwuJDt/+L9V6mvGhN/0S
         exVZW4tvqECeqWz7n1quFDf1KcAbIyWg9eIWix54vVo0Jc46x1a3fnVjpWgGi5TBrMXD
         Tvf03DDDb4VGVUs9z3e5880zclPStl84uUx+nHDpcQRe3W61si/HrWh4wulutLJ9Xg/t
         /jeg==
X-Forwarded-Encrypted: i=1; AL+hErHYln0Ji7tj9APrYB7aEX8SFv+pGcix9kLjJ5dGVd1YYQ3rNrEBv0isXSSd8SQr1R3oMtbQSNqjYQ4yktw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc63j6eWE+d/s/hF8svT+1paZI3N5LeZD5+OKf1oy14eGQCAxa
	GYVX09Q2okCD6qWjeYL+arye3RNdSOR1aUKNxkU8r3btEqmStDnsJMWT
X-Gm-Gg: AZFdTZcCUgE0BgoC6sab/9thyDS1lSAVVkhzFkxnyEn3k/CyPeeyPRR8fOfJWx+KzXn
	MSjPs6Ou34Z4EusI2E997el4OIog5QWFVeETftAAYeMaz0gKQFbGo/8OpDcRJwPkDgTMTU87fYz
	X5FTGfYWumf6UtqAuFpUXLsxZOsIi1vfk0SxWN1jCPraJAGr7CJe/B5uDmV5v1je22cCrf+YEc5
	hcsBFNKidnzpLm3MazTI+pTO3MBav7NK1eNfMxqk8GdcqMJq0r/DEpD1RK0MjVkC0CF/bjQ72LU
	YQsDVJ/IpHX8D3UnD1M4xxcwUQzJGOCOPpIUigP6aM6Hxp9/D7fEDcdm6OsYLVDSl9WVmFH83nx
	J5P6S1nmaWdwB0gyE3L2pSnbmIS23nd13+8GW/ZWlCTPaQvU1Ox/L7gcLu/XH/IiaO4wVjePbBQ
	9IK8dJMEz6LEptBITYy4oQ7bpjIWxFAUB/f4dBim/+m/U9tmL0aMZFQIm6Fj7lo9u6+utNJZxp6
	lGlqOrl4r8pkbcnKP+C7Wb5HceqxfrM0HZHhT/HPMP5LqAshz4YqaROV6LSVaY8cRp8yJ9zpfES
	oW7W9/+xNnCK061Wy4fpXk5VxocWlcuPSAKqGOERQkBml1l6dZfIV+j6X5NB0OLUBNPF2otl6SO
	Vo2dU6lLBJ8lhPmkZC4WxHIlQ0E/3Jd8sBikAvKTtQnLS
X-Received: by 2002:a17:90b:4a06:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b5e063ed41mr5536825a91.23.1796491368537;
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add ralink,rt3883-eth
Date: Sun,  6 Dec 2026 01:21:45 +0800
Message-ID: <20261205172152.3142989-7-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

The RT3883 frame engine is the older Ralink one. It has a single
interrupt, clock and reset, and like the rt5350 one, no ethsys syscon
and no WED.

Add ralink,rt3883-eth to the Ralink compatibles, with these limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index a7291852bf..5c3ec3b3a4 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt3883-eth
       - ralink,rt5350-eth
 
   reg:
@@ -440,11 +441,41 @@ allOf:
         mediatek,wed:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ralink,rt3883-eth
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+
+        interrupt-names:
+          maxItems: 1
+
+        clocks:
+          maxItems: 1
+
+        clock-names:
+          items:
+            - const: fe
+
+        resets:
+          maxItems: 1
+
+        reset-names:
+          maxItems: 1
+
+      required:
+        - resets
+
   - if:
       properties:
         compatible:
           contains:
             enum:
+              - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
       properties:
-- 
2.53.0

