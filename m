Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852159;
	b=XDKUBT4rxLIyGyRm35Nf2ohnK5ScbGSBmz0k3hdFMopiODf09JAU9u8BpUi0jOHRrtYG
	 +17Gm78m2aj6wqQLp4fYiwhwPD9Af8doM5VGKgJxsIzxfJZi/2w26MxBFH5TjF4SWfFSo
	 aCbIipJxAI6HUOrQJbH9S4Uh3sRhdpnU3gGVgHHJ+Z2q/KkaWVYD45SPcmVp2GkrkYdTT
	 uWhp9XhmKAYOqkPVLZrBz6kE83qv62B7+CdDvVTB3AL4+F1SxJ9C2cU/ge9YMhE+ZdOBG
	 NVZXE8Wtm9gKb0PdourHrpsZ2wshND/ck+5M2k+wneZ9sRSHaAAJxNbHXdeNjYojuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
	b=gjKrgx/ME51pCvVa7MZP58GmAIrCPKOJinbjziC552sKuwrflOOAXdgWpF3wOPQAKXZC
	 kCT/9dMWvd41ZxVPp9zlXy3ifpY7n1d3b+CFFbzGAqmMlOEcZ9yPg+C5cJ5ufeggIaZTi
	 PrSnF4V0R59HYk9mLQlOIcHRoU2GNRYE7pCTvWjajTk7Z+d3ypQNu8+SMhVntYcpPe9dd
	 CB+1HGyOTzWmVolvSFuPpL+/kvpvaDI2VOZ0jvMPFKPJQHSBRuLYggAj8F4H840wy9jHU
	 EDSIZ8rvNgL/zujdcr9m22A6L/LFWJ/4cgxke241gl2HU6EdOV4MMvvOePUvGjfP7UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkM4Qup;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECEA606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkM4Qup
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so218730266b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852157; x=1797456957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=FIkM4QupkZb9us2KsALft8t+AWnrSrWnAqVOy72qVcKGmqhKQi6PBR9YVOTxy9tDVv
         0SqfeVXRhy1QajJG/0pbrQH/EmuaFk68DF+yLtv3LpqHvcPYH6xEbZ6hqj1Iu0cbA08s
         ibXUVqOwgX7aTa2KZIj26Qtfy32NeYW5BRRVwg6gy40qFDrhVbsGtPHs3/VLlyoiVdc8
         oKvr98SW3Fyv9Pj3DUTN1n4bx0cFw9YaBzhb2e5cFYp75lOy9Ql5/ARyuxnSZfcC38Uy
         dpg8T4ZWBO5st+tQdkDbvMz7g2aYMkhD02abzwIzzgIyKBERRm0Inyn8oLKl4stGgfdx
         ecnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852157; x=1797456957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=JFgky/p/WzPPMR95Hd2XAtBTHY8XnB2jWTiWnbWXnOjYsJqIQ4mQrPwqtF27ned4AW
         WKJNSmhs8CgZiw4mrENkNUNY73eDtcdhEm80O+LQ2qH0dqM9E3iJCXDDNqTORFuTFbvN
         xhncOPE3oG++E2Pa/YGznbMNun4XiLPBuJrUtyka/H7gLQDs9aeB+v9vTupYof3nXJnw
         cuHFTqMBD0BTlz/4TBfa5Ra8O8x/VGN3PW+NKSIf0gfi+MFh5NIiv7IusSbaYtDAvjII
         SLRrRRaLFuVyHZC21wz0ueGPaCwX9DC+Q/mUcCAsxlioRkTnc9wArAWjDBArdD6hysZY
         qjUw==
X-Forwarded-Encrypted: i=1; AL+hErF+XKziOAIF38V7y30T5R1bd3RKT58xugVLLXupEYHiNY3idzSJYt7AUzKW++ooOo7M7cKswcZivQIXNqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+LirigYM5OYWlnVQb9KV5NkLpRzjlzZHL5RUIELUgPba+WiZD
	1Q5EPDOfkUFjjquk9Hz/s3rhVMrfbjA1BH1BtVMIGcBcXY1BnRErfMi4
X-Gm-Gg: AZFdTZedB7sl4qyqkjEZAK+Tpze5feOPQ71qS3ZNbgOgLnfnK2QcmgBxVNNZk0D/7Rg
	vETWL5n2V06fVkrp+pfWsD1PljDq6ljKyFBq6LVsrWisKTzuBOFeHHtCFQt8n9XRMzDeLKdo8/o
	dKLWxMz9EHX3qAwEY1u75GEEP000Tg18A2OIul1kvZbXCFPEBwcZHDVxDzr/+wgdWxvo+Y4tDbk
	8eQTQ5c3FeJ2qx9rv84AT8AHLh2uEWJ1AvdY7seBcgJ+6p/aNbOHLBF0F3W764SLtuYmg2Mh6Hx
	zd/19ND35kdVatT8ROF+Ip4/QgSf98ekxyh3076R8PzHDeatRTwx4GDIPGguc6eIYzzsnX6DEKD
	syn8Bsvu2iuCYgSZjItwseSWCsLW68ROGsJWydxTIMCTc90IzUPmFx2XmSN2U8kue1P70uNab2C
	jiLrUhsw56Lk4PFQw5gFhLQvDOqv/XrxTzOdiD4GaSHNSZeDul75K+TJOjESmF/Dh4o7DgqRYik
	Rt+KTaFwYF/+uya3CPKkEMQ5yfQkls9Pq6f4lTyR1ACsfWUupP9XA3ZLk/4wys8srww7uRFLx2A
	tyaU9FSsxC9FxOcVvGA9r9W+kb3pdfm8WURi1fvpQK3GZ0U=
X-Received: by 2002:a17:907:7917:b0:c51:3bfa:8d3b with SMTP id a640c23a62f3a-c55966c361amr305786966b.37.1796852157218;
        Wed, 09 Dec 2026 13:35:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm111699766b.62.2026.12.09.13.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:35:56 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Wed,  9 Dec 2026 22:35:37 +0100
Message-ID: <20261209213540.409737-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

