Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491401;
	b=gDNs4L3CtwN9li1gFehDrbS842CTs8Y3GdlEMczRYBgpkJmkKE7UTsoyMavhKWDuIJb/
	 sEHK2hVPbaJMOuS2lQkMv8lhO2PDEzv8rdPtlK/OPkChjM10LJDYbZDeWx2X+2ov3Ve4m
	 48knf1BZmKfx/Ye4IuFI67TAF8u/9fWGFLhQif3r6VxTNzE1CAme03HXM80dRMuKtauK3
	 F5ZGGL8zC1HOulIu6elUKHkDQCoPqOL1gdojNQAwRdMgOOD3zCHVt2WYnKM32JfehuUIC
	 LGO8d5GpQMpuo9JdWeDahmJfjKTbWXyklWB1SlC2qWMn+jJzzQAf3ShL2dnEsbA4e3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
	b=h0TuMqshJeT80QoULFj+PEzfQsg8y6cerGmep6PWf98kxD9tDHozrVyCgP8wyo4yF4mL
	 XDNAxsbB45uU7grubktQQwRz4IaFQfXjw5HxQ7qXsZ1gurh9umW+didaN+SczoxdDGDC2
	 hFCwbuECsUQ7ZRUr3o6mrFiecfNWI3YstuxoHUxokCvxvfg0SitfaJ6lm7lWqLvAPkEDB
	 TO1M7LrJBuXtFbdaaaFKkJM4l+NVD8eB1QV3VlJvJuVo5xryIx803NEFZzHAlgYAt6Ew8
	 RN1XPUlJN/3C1R6qbCjcwbqnh0J+YUFgrGP4tS7xLeYsVzwblToLzG811NG/xJWWOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m52OVagw;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC1E606A338
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC1E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m52OVagw
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1128053a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491400; x=1797096200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=m52OVagwna9HCw5uX/QtxkMDf46ov5OoZ0bsU/W2VenAmy4Xbk2GxRVJZejDJhX/Bx
         jACclhbDj4nbSnu2YqmCD1/UeIH74IW8GU87v8izFx24XBDaJyCF7wJPpwcghFBIr87S
         IO9tf/cxnnEjtAhxYGLwyvnEsB0x0JJXnE2Pyt8K/kHREh1K6ndltiZgTZy2Gcodh8Ai
         Fsc5phmFFNA6YrZqDflV5BLyAuvdV2/rY+K4cVUej3tAqrNZDhusl1NUKz8X3wN1pQjG
         pJViC2/Z7EOHVg/454HCOO2jeqgzhBFydZwQKQcfNvk3Ww3OL6/X8eMr0JFJGNvlYqGM
         xnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491400; x=1797096200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=n2VdP78KRpYOfwNoJGNslSwwQ12dnPwtIMcwyZ9lUYNvXXnWFi/0D4z30p0ztyl17i
         KHNbW9YiPrsvEYs+a+LfmPs+JWQZD2mWRwUZ2WgttTrs65u11ZibYdcw9gpytBYoWvE/
         seoEIwlxdN6EnNqimpaVGnPJSwS64ZRe7VKNtSSYwzYI/L7PigyLJMS+t3rHa3ynk+q5
         DK3qUKZJorosoUMzWb1d9l7VK2S6JBwLgnLdx9lpasqFq8Rw46SEbfKXOGWjOFKcm4O0
         u/JhPrIiTo5YuVcSr+U8XNTdHKDJi0c+FAYaAMEkUJSMRtZDUFrE50qW/OK3kNPD/CgC
         4H1g==
X-Forwarded-Encrypted: i=1; AL+hErFFpJBEkGi2YsRRpZ3sIXaERSKejg4HvCrBRd67jrgpjwO6VPO4g7uRWItTArQEa1HnjkhandN9JDD3RAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSBnjhZLPfoxK4RAc4XZFg0KtI+13+I43teoNa9N3WdeWnvhKr
	2+d2//uT06qF7pPnx7lDhi1jj+XuTp2jNQjQnZav8qyljUeRHRh9oTr0Ol0BULegRqE=
X-Gm-Gg: AZFdTZdtESpdk/i/f9UBKPwVTxBPsHNvAR9eOQ/eRtMRL7W3JZgUrTRATyt4L+1tmgb
	sm2cr7jMnWEEoou4r3ay8dqnRIZebTrmhQxwr7mxfJCqTXqAIaAJIJw/K82SyWauuD2iiiSyJvJ
	2GEMGIkR5lE/rCR6+9vtnLicnh7zSq8vBUoSmQ5XvGyKSFJyfD9+sTMAVwgFQ46KZsC8gnlNyB5
	L7koeLzl2ueD9pCboCW7fJgnXHxFjrr9OSmHQGQIPcCe6xBnOS50ZJT//OLgophZbQu8S+WU88R
	xgAqXqNUN7ksOPdZIHi8GutJc/X/WicgXyn0Og+ZVZuU5VaAY7DN+pdqd3YPAadDyiRXhV7tJ2U
	kWG9YMlGz90Hmjyo0gzDUb98zbBdXLgldsQR6idOxL2/KY0YmiA0QtcItiDmYsQKzCdR9h60Saa
	Cld4asrahVwsFR/ICZOIE9s2FafuiTQKYwbrAolGWAlH/ql2aao2mwKGaKXHatifaERjuBq2m9J
	2ZpHqKbm9xEku64drs7jgMSsLflws1IzcY0dnX+BzslbkJVJxC40xGs7NT8F2R1cPaylWkrtfiV
	5b7IQUSqcu5evvs34doCsMo6Sp7jrMBLxCmRHu/DPqQsc5QDEwewgqQK6UAxdoyhp+d1NMSXwWa
	iKMPkm8U1p5SXHHD8dTACNdJe3ze76lTKjq6cmLSaoiQTVH3Yt6vh898iCXoMhTE+dQU=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr5361194a91.18.1796491400206;
        Sat, 05 Dec 2026 09:23:20 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:19 -0800 (PST)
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
Subject: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
Date: Sun,  6 Dec 2026 01:21:51 +0800
Message-ID: <20261205172152.3142989-13-hjf3108@gmail.com>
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to the embedded switch. Like RT3883, it has
a single interrupt, clock and reset, and no ethsys syscon or WED.

Add ralink,rt3050-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 97eb4229de..ff228da558 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -26,6 +26,7 @@ properties:
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
       - ralink,rt2880-eth
+      - ralink,rt3050-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -448,6 +449,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
     then:
       properties:
@@ -479,6 +481,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0

