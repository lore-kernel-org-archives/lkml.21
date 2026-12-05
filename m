Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491390;
	b=rHzMv+hbLst4AjH6yhNWab/K14+fd3RYbEh0wPIYlL3BFQCjIwwDc5swYS5NchS1S8n7
	 tjK+aSfU948PB7FVx17jcnmRl/S8ITFwXbfeFaLuTqbroYhBGlrXH4bC8gpauKMGQZNo6
	 ZulqgweQD6LqrYQZOJTJROs3QaOApdbREgz0/gDnJl3vNwsoPbRU6w37kb+aI3/ha18cd
	 rTwQbS1TMz5fP8L24sBwFBAHTTTEeBiex2eofgyjcVq5y6zmSjmzc7cSIAEnm4mVK6SRq
	 ruLYuvkXr1irutbMujFcXarBXHDkyLZyk+zMT4PPS6VJqIyYQUHY1mcf16jSQ2M363w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
	b=H0r2LfLiYfZKU3bdqa1h9xFsX0yqpVHBj9QWtsUIWdRR0zLKoSCfPcXBGah04yTSDGUx
	 mQh6PKVPDKn328b/8AcM5goibY5w1VhJUGM7M8+N0v42Q7EmkOprgx2t9rcMRPuQHiOU3
	 Mpuuhm7RrHb13eKUb6x9k9MiGswC1ret1l+zRrf1ppGWquc6XEhJmcDXVRRXFtm6eAemL
	 ammVNEhNO3l/Y/3/9X7xxF8wS8A9+18cysRt/esvzZ/PrFmxnzyOEgyg9vaQZYk6lkQu+
	 HIqu6N/eF0C1igBi108LIHjOKHoVaZN3hncEwSy8Y+wpWK0Qo5LCY8qAB7GfUHb7K/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgD3b5HW;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837E0606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgD3b5HW
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0414c1062so12395655ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491390; x=1797096190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=OgD3b5HWsYe7+X3bWGm0LFTBDUpVeKDuJVfqJwiu3FhT792xiESkHPUY8oSgaJm4U3
         Z74OHgzw6k9o3l/x4J0xqni2eiXGNuKssXJT0ktFDDFokGOyNqV2D7AZ6F7l9fI5LvrZ
         d0poXGtIU4ihIbwp5+rs5el2F5J7z1DsL+g3t9tbMVJR8gnrxXOQYioao9jxXBv/46Z7
         1p9oF4iNZq8STpocX4EDdvTrXQce5cxTHcoEzTnPf/ptC41QGehbOg+riabw2AdJvOXu
         FR0WOuqFVSltpGz1plcjtYXRI63xhwmbdpP8jIZx2RIhSa1WIGzfqbVB4ajKtUOFxTtf
         XE4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491390; x=1797096190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=eVu9rZGwgBKeWygU33+Qw8gH2hdDPOnj9VxPNZgPHgSUm+FaqQD1IEKSOnG1A5r3K+
         p9Tig489TIqJ4huOz+jTd7Gx70YG2Bf7u6K+S66N/aO1FouLDflnPnBqStIm3ErwA3nx
         Kjs60EVL2MsqxEnrFhltuL+z0TnmNqP9hw5Nhg1uOmMHJxCiJfTbB/cEFduEvXyv1Nqh
         kZQkoj+84WILZ6if09KRrrOnxmIakTRB0f1jA4/4YoazfHTmMbQiBrNt1OgB3OuTZK60
         PtKbA5axq/LiFUswpCmbVM4hUHTJ0izR86sHIynYtvC8BAaZHgkeYZ+VpXL6T3EMOacd
         UC/A==
X-Forwarded-Encrypted: i=1; AL+hErHFbpAQhW9F51E9YI0jMauO1ZBtZIn2UpmFj6zZkNU0dF24PoUkBBC+/f0CqVOi6mhEvK5HHn9ks7ueXKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1dn1awdl4tHb1mIekkdd4txUZ943AQAXN4ZscUmucYp4uFXlt
	0pKkYLlD/dHs8NmpVcqX6EtW5da3x0FmRGzGMKJa8BVIK9RDC6ILLg/U
X-Gm-Gg: AZFdTZfsTGZFwOOPdyDOAbl3R3Qduv1Om2+LZS1+yCypeCHxIloBdj2vzW1QwkMOGgP
	V8/TM/2pZylL+05hannp6bLqcb5LNyLLMZcPoRyU+CdIRlKHfYtqdIYVPHb8Wc2DjR68OVoirHY
	ORxDPpmNydyqROe9rghXrYIVlTCOFIsBz+Z530PnKoF1ZMkFmNu3DbGiEOvftJ6gL4V8GtEj/Us
	3Fb9znsdAWDDnAKw5ZTHizRBf1o9+gBXBcnczHyP6x//gF+EEfnLSAgeNde+34dCyBP7NJNx9R9
	yCFujD4F+3m/arJYc7QWlNfkh72MVAcL5di8mwrpTG7+zkkNa/d1afh4UhDEPjRWaS3d8Ny7A5F
	vW2Z8JeScgL91EtWuzC9mGvRxqC3saIe7j/3UXGgfyBWrIkbGQQxslOtIBVTW42l7i/00u3gMX9
	wK2hutfRVlDcaRdpw+nz4l/DqsM3SUTd6AJKMXUZs1DHtHtD72eUqOLfxhs+Z6Ay2qmPcZWrQIL
	lguWcwcYIMki9Bq1pNHjksMCk6MuhEZvwMuXsXpfIoneNPImMRUTmuvCxib1KC+cZ/KV0CWTpCl
	QzjgjBpWzJbFbhk8cHJLtcskM2XmE66P5fPXUPI6EnySUGZmkli8M5t4sauxnuUOTI52u8+5QSu
	yEFN+1THSbk6gsSa9XJmZJwf6iWbat2jArUDP1zjC67wM
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr4969182a91.18.1796491389894;
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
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
Subject: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
Date: Sun,  6 Dec 2026 01:21:49 +0800
Message-ID: <20261205172152.3142989-11-hjf3108@gmail.com>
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

The RT2880 frame engine is the one RT3883 has, with a single GMAC. It
also has a single interrupt, clock and reset, and no ethsys syscon or
WED.

Add ralink,rt2880-eth with the RT3883 limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 5c3ec3b3a4..97eb4229de 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt2880-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -445,7 +446,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt3883-eth
+            enum:
+              - ralink,rt2880-eth
+              - ralink,rt3883-eth
     then:
       properties:
         interrupts:
@@ -475,6 +478,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - ralink,rt2880-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0

