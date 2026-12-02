Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206047;
	b=p2AB1QBYTRBm9wfuEe/z17ZfgFGXh5XoHpo/R4C5IA/zk+2sRRKaGwykeNU4gch/padX
	 e2PQkNq/7Lq3roPzYI96q4pekU4UN53jRXz1uz6u9SmyzVxpnzE3y2spcqluBbj8qqMaG
	 jSGr5Aq2FTlEAaF48I0ZB1gv407yPBJU9h5CQAQo8Qap2pbKCsQMB6koizUm6/BZhTyDe
	 QLuNiHO/hzUrO2gQLzxnT1hbMFPZVdeJLJwZVMCqbkB+3Zwb80oopKu+sMtBsHqtRhLj0
	 WEcOnIY4muY4o5nQ16BBT9o6ao3SS96iHAd5TpbFHA0RtVI6gV0AQYzmUPfAqoXof4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
	b=SolYaQZgyWjyNdD5lYvqPh0TtLMNd3RTDENQ8S9WgeIWPtcf5YIQ7UWX5fm3XhgX0EWj
	 bMyFvMQwlAJjjJ0GUqUNuzGsfUz4YSnD6gwVL+VXptqJK7fVm6FGoBvplIUr2KucEUvKe
	 cTF/vTtP13ijRKPi/TRna3lkcjHPO/RGawcOkiwzcoc2l3tlo9L/cI7skNjBos0PkSXKy
	 iWS3yk1ZyyORYZG5KGzG//36neIa0+mjkuRSiPTa/rG01PV9MIKp+mdCI/sS+StWsWoM0
	 KDlYeTboPbdW7jOiqGORkCNbK+GRum6z5z1p5LJKw8J6fiWGc7SLm+9wBOh/oxpMPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+rtnOpO;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD103606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD103606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+rtnOpO
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2275487766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206045; x=1796810845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=X+rtnOpOGstzqZA1WzxCWkSJ340hjcm1b4zoIUMXHpU76NQy8qoHBMMDIt5L6sIeBU
         BIdTvqoNLNUhxao/60e/QZ7OFk4WpWV7cAAuI158pFQRhjIe4npNjjd/fo0KVYOstdir
         qQMuSOqTgKH3gm0XBxXzgPH2U+HM1t7rZ46Q/kP1khY1itoIjPPjySqKsNjV9/HrkPMJ
         6jgnunb6d06JQ18ZsSqu7spJG/w0ntjcFDPXWlvBgynuCnb4tS5EmQsXtqiNLw9oLw6F
         Q8+WFiUKoGj0uM2pLkvGBoLNird65LhFCBQVT9PMBPJIbKZu62CcDalgEJ56MdC9I/Dj
         IIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206045; x=1796810845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=wTk7iagmCBTB/rcd4I4LUgL+7KQHVO599zVtixWoUl9IVGLZZrOl2dvmlL6p1Lk3s1
         1SZy6lb6HHbEMNIF/w+b9DTpXtIrdMZ7PML+TizV0EsAB8+mN4vusytlSks8KGoC78eQ
         npR0q3csIKL8ad4zQLTFzy/mlszAh1pNDFDwQjixBChGI/TEBZkLUnwmPF1TkBlAAlJt
         tlLWkYc7Rclrj4X93SBk0G6HbSiO6vhjH5dqx8n3BoceKfl4xS/jRS3Dbj7sFRuPHc4I
         F3Yk7GmGGlOeThsvdeIGhGwT4n5Ue86uREBvi3z3/uq5Hc9E/8fKckpc+9kVkQxpChKE
         WHtA==
X-Forwarded-Encrypted: i=1; AL+hErFbWQFOXYLF9zVdR2JklBCc1RRa/+819osNFXXHQbvxE08EcDQiqknbWaAlc5OHHUp7Dj1jxvcIphOcVfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dUp84cEGR295CWM6PDjW/IfzpkEv6koXD4Yub2xNoOgRYQNMK
	KT0xttdD9HtAbuQ0d3N3kXQ6K7dPrsRSbZ3eXBdE+OXLWdZL15U547m5
X-Gm-Gg: AZFdTZdck11U+mAJVpNaEhoL3lgs5UT5QNwwGBWG7NtEgYhgTC729rOROQlBYwAnmUC
	Co7C6+SPI13b9JFFImhWd8uM5NfGGY32NmvaK3BY6aM2LyEmEdlwYvqhdX+DcbSPFC6SBfSzPVI
	4M3cH8ZFyX3yLJ2QS3FcYdAfQP/skmjMv9nBtcw8VVvcDjErotUuGem/7Kd6dVE7d46KzMnleBX
	rtyhpxyoPwgvbosXFS05eD857mRvCVLMECN//VbQhYwLfYOmoIB+mIhCpiMEb4tdikXy6MpoR5g
	y35hmQ577qDOg4g8z6v417ndbCTA0+MVSRykHL/SQzYLzx5xCocABeUm/5ym2VzReHmBQ/FwiJy
	h997a9kdsFkC3+nnqhnXLfSQ9XDLLDn4ZuYt1J20nq9nSra+W/jBmYHSX9fFtNBDLzq+k9dWHbL
	OVz+VzP0jhbOXj23Y1xNeFXqJBGOK2XuxbJunDKxD0QUE4Su9WK+Aq/PWB7ClnuptXb2X2LtYkk
	dkdYFUJ/uEwimxpykk6LbAaZqM7P4gpi65+KMfx5tQD9q7gFD5N2/pr/HA1LU6ECdpw5Y8prmHz
	X9hKSckVuQHODYjWb78Y7wklp+i3VaRAwrBth7y9xIepTwszK6IWRzuxhZA5aN/rDT4=
X-Received: by 2002:a17:907:7b8c:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c51317e487bmr3186028466b.5.1796206045011;
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:24 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto: correct clk and interrupt lines
Date: Wed,  2 Dec 2026 11:06:40 +0100
Message-ID: <20261202100714.115460-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
field from schema: name "blkmv" is invalid and "clk81" is confusing
and sounds like something global.

Also, GXL crypto IP isn't connected to the second interrupt line.
This binding is useless, there are no users of this line.
We must remove it from dt-bindings.

Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../devicetree/bindings/crypto/amlogic,gxl-crypto.yaml | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index 948e11ebe4ee..fdc39797a2a9 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -20,20 +20,15 @@ properties:
   interrupts:
     items:
       - description: Interrupt for flow 0
-      - description: Interrupt for flow 1
 
   clocks:
     maxItems: 1
 
-  clock-names:
-    const: blkmv
-
 required:
   - compatible
   - reg
   - interrupts
   - clocks
-  - clock-names
 
 additionalProperties: false
 
@@ -46,7 +41,6 @@ examples:
     crypto: crypto-engine@c883e000 {
         compatible = "amlogic,gxl-crypto";
         reg = <0xc883e000 0x36>;
-        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>, <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-        clocks = <&clkc CLKID_BLKMV>;
-        clock-names = "blkmv";
+        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc CLKID_CLK81>;
     };
-- 
2.47.3

