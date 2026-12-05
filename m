Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491364;
	b=utGno2D8DRT97BQ1FzNMTgIQIk3Io13i4gBvHUMVp/mfMszLy8hacSIfFNk/+f7MBdLg
	 anXAbt4RiiYLVwExH/gDYUeINn6wV14VGZSklYnM1m/uWtIv8mnpmNyKUzajDVXwJc+GE
	 d8u1EvlGDO3BD349c13CZn5y2NZfLjdWT4hDGGTl8eNLyjrychD2OjXRw50W6MtCiMM4k
	 dFD7K/GXHpL6WNbqknb9qhBVsVY0JqeAF2Dm32OlJS0I8P95dZQEuHP5F0a2fWbJg9B2R
	 NEVKdMHKUtPf4hzqB+hcJ2N7c7wQaSMg/MtPnYnqwkrsjCubQjBR9WmF8ReYXHrqCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
	b=Oft/AyC0xncv4wNtJrMbA58YYr2mc89lo2Z/PK5rwyBhat4S3jwPV9ZCKs7ofA58PvyF
	 /aSFQbq9Q7aUdrlhJq52sSRc7rEKFTXQVQncTqU6pVHFY76atT+Y4QLwfdzOsAdzP28C+
	 uH+yjnqUMLcLbhPEaxBUq6FxOnsy//uJjBWTgbDRM4xKj5y9iFhOT7T0gjJFnWrulj1p2
	 CCHmn2KnkxbSKdP805Tn8y8iGTTcwW/NwEchG/vOHwr8nWz0iiqLjerxjT0xEQ9X+SzjO
	 XmQShsSOAj4IB+QW8b7Uf4BJHNmm1naZF+t/PY7W5HKNWKzp0JQm6Y9jp8UtYSpIVcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRS+sbXy;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3D7606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRS+sbXy
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1295047a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491363; x=1797096163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=QRS+sbXymoifG2y8AufidqRiW244bZFmjvFnA//AhNussbxLLG5PVDs1BUUH8B7EP+
         P94XrTHuLI0pNGRdgGqzvyjQt/lX/LeEEwWDqmt+yqqNZFR7xNrang0Ow3RlfE0/F9uQ
         qlh5N3Qkj0avPmhLc9mR4hjhdz/S4X7+Uabrq4UKbvIgbDdZKBmKlJYqXUFgSNFyh/fP
         O52TppBzBC/W8oaowkd7VIqTIMajpI7c/glGtsWxMup2pv08dcRtv8vvSVrEUkNHm/Ix
         Gnj6fcHBuSs/LEPudgCJ8NhXZYd5tMwFvvFgn7tE2OH9fEa9B7w9QuRzFHf971SUiNlw
         hPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491363; x=1797096163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=aFLJz71G5JTbrpsPrEL2j7Pi3dww4eQr74AZcu23vKTmt3XIN0OgZgWTtCY9Rb4TmX
         /iEGoGd1lDzKMXXjtaxIZk+rYm98H93gEhx0NStVjvAZS8jhXcbn4vxX33SP5qCphBl/
         DI7iRdQjwGU+SosdCXu+qXXld2EHyIiijKAINtekFmHdGp9dDuc0jz44aqK6FQqkQm72
         epkeHnhC55/5YZa6+IEH2UO6zuubuBZnPgHbZMT5GqkoPDQA6mOxWZaWFUMGP7uTQP1/
         qSst8vFLLhX0H9lMTfHD9t0nE9oaW9Hxch3kDlKBNGFbQsqMdzP5Z7PBErBQadbHVu+C
         wmjQ==
X-Forwarded-Encrypted: i=1; AL+hErEdhh/dJwT9jsAwIurD4G8BPH5z32Vw+H/KSSTHw/NUenFBF1ZalG1pZyDgZX4JGje37ELgJAHf4x2jMdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwZeW53NHV5d+r4SG8dyYSvTVMFPJWrUniI8NFjPWWErvZAcAl
	N8QaO0lmIFoy18ls7NQGmpyahwRFg1adtHFj+GF8i2Il1eNVXjBjqK+/
X-Gm-Gg: AZFdTZerv1lnRkUPjL4OM2chsrtkI5zi80d88sYXduiO7AA8SGjxMptBu/DJUjo9oxE
	nkjzWdKEzqJL/n88k2cpeuqjuQETjkI/PGbM+Mt7ozNios5R98MrI1eMlT1VeP7xQVZsTwPBDhL
	G2Jspwh6Pih2CFHr+Bb2aGa4QHNFMxLbOLxC8VZ5bQDZsArTkfihsIn3Pbjo4HbcXHNisUyuWFN
	ygGHa5KMcOjd8ET5JuIXLZ+847Ic+nrjSCbnByTqtYLtcXHHaGKWI9aiGmRfTABr7IkTDjBlYV9
	xjshHd7k9BOVYeUPtS01E3Xai5NWGEWLz0GUciknrgTY41tmKWptmHb3/E0yVgrjPWWZyBm/IV5
	LVbanT/mdHGAdk1tiSKUEZuBr6M0vvbt2TFnphPujrOg/3C54fnPYxYatOHpaHZvWU9H6Pyqa5S
	CsVkNkx8pVjk6A0JKY02AQN+d4UP9K13rsb618R1IuoXSh6ZZLLGugNbYxfoN1xOA6CvvOK4Q+g
	nh9aAx3twDOjNo23q55DDmsCXTn/xQVi5LkpY7Lg2khIMv61hDYpaNaxuvN16AKLZ2mTW9Lto4e
	cXbgcyBGzmNxeTnFd8gO1DoUkjw1vt3k0iqUh7a521nWZ4/OJsAo4D69ny7B3GuwJkzOOPli4FW
	9Q/K0v9Qu/dFhBAoX1IRJzNP44Uc0vmKEdaBYyaaiElug
X-Received: by 2002:a17:90a:e18d:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b5e0653237mr5283185a91.18.1796491363304;
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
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
Subject: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
Date: Sun,  6 Dec 2026 01:21:44 +0800
Message-ID: <20261205172152.3142989-6-hjf3108@gmail.com>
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

RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
WED, and fewer clocks and resets. The binding still requires
mediatek,ethsys and at least two clocks and three resets, and allows
mediatek,wed.

Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
and mediatek,wed for ralink,rt5350-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aa..a7291852bf 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -31,11 +31,11 @@ properties:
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
@@ -58,9 +58,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -442,12 +444,30 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt5350-eth
+            enum:
+              - ralink,rt5350-eth
     then:
       properties:
-        mediatek,wed:
+        mediatek,ethsys: false
+
+        mediatek,wed: false
+    else:
+      properties:
+        clocks:
           minItems: 2
 
+        clock-names:
+          minItems: 2
+
+        resets:
+          minItems: 3
+
+        reset-names:
+          minItems: 3
+
+      required:
+        - mediatek,ethsys
+
 patternProperties:
   "^mac@[0-2]$":
     type: object
@@ -473,7 +493,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 
-- 
2.53.0

