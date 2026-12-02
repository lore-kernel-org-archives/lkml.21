Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206253;
	b=G5T80ki2QYfkINO2EQ3srWrP30/GL2X7dyKxgrQ3mTHdi0U52Vtvmmc9HtLN4fZuLv+/
	 bScRYSOfqeKIheUAYDP6mYHKB7Qn0jHgkorqsLZdT3xGVEyipUknyvlowj0tTs0Owh9tj
	 zPUpaISAQNVzYGLWwREZx3KmxA/9v1QCUC3smjxuLjR2NwevZID0lTw9ZJmACtHRbf3HE
	 Rjh+YdNmfrdBwU13bTAKcUnp4Kq3QaqfAhh6PrkO1N9vZkWJUwI5YziJuEt/uvfcc/Pdn
	 pCi0ns7mzDRlColJFFr7BChLFfcMj1vvXMULijluPYlqNXLEzlL6LqpVPYSwELZnybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
	b=oTfo6P8R8gWR/4eJgmVkBkDRLLPZivj3i+t/gkdVLmADXunUhNE5KrhqzX9sPLQeWaUr
	 AEnCTTfmqTw7SdC5pNt8aR7jg/sjkIQYByiuH7vZ7aaQ8TrEFBhak0AHU/r9Z0h3AlXt/
	 augE2p4Emz+wJSVywz7n6oSWF37TKwpra8nC+P1oecWubJNAbsDrzwo06XMBaM9X1WytG
	 h7RpKaA7LZN3TwB5LN70kK37x/ttrh+PlXHzolnr4HT9Yvj9ShZiaG7FbLfbWRSPlx5p9
	 3pMja5fJjUYPaZAjZG1Xwi0H3Cg3kbcfuJlsaf267JcjwQRff0YAbysBCGrPXlT60Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="clGme/KL";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4408E606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4408E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clGme/KL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118794925e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206251; x=1796811051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=clGme/KLSDqU4cXp/84rBfeesZeM3sVKyj+YuFOF1tFekpDtp8Dlb/NwupBdFj8Zcb
         Ke9RILfIz1/mQGq32csXRNPGcGp0ZTUF5UlcWlAjqiNZVFcrNB7qDOGVLkYAcwyWwNag
         asAgugTX97UgdUOaEo2S5HK001J2lgiLl2kf7E9DgvouClcmJyXWUYE3W4hKqd5zZ+so
         7+j6syL0kvU+4wqApRvFS17RZkIb44xmoBqjrSqDPXigYKjz3rO+mLxI47oAddr/2AkS
         eM2+wOE6GOfF0rdBdYiocuyHzvnvK5Bsy+1eNO7qgFi1ZeuWsHimk9whnSy029oxVeb3
         khGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206251; x=1796811051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=NosK+1vdO7m01qO2utn7WtlBmT/phVspuAuwYH693XbYnZPMC8HXow0GxNwniTDM+Z
         WmLxRqk9zzKev1VzHrMh1hFtFRr/NzFGZwJ0+JXEW17hLiipZbh5gx2l1uOrtRchBO17
         84iXbni2+h/qZ1VTCunbm2wIrm6mXDMdkZ2wFWB6q4o7+6YtCmYOBnJ46Ql5smGsOUD9
         N3g8i7reBBGjUWecAzL1/YtgrlmZK1/fYn3/vCCoC+QfVS2CJ6v8hhfx88PIttEcvY/X
         80chEwLFdPeXjNrqp9OSDQdSYN1wQJb7E9nt4+dQmxOa1PPWDcT2wIyrAzIv33VBc2Ue
         R1TQ==
X-Forwarded-Encrypted: i=1; AL+hErFW3rGyciY4h8UDZYk1AJc5A8/QCawsWdu9e0YYaSZlvdKXRwP/Kw5m0b+r9qi+5i6FGvjn8aBaX7wFl9Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lWNu6fz+XIKW+joZiedgqBiHrDqOIrSdgGBSYOhHdWcUc4HtH
	iTvlo+RQNUqpw5xcbTniTsVdOi1n3tKJSXXEHpuzBdRGLEaW2tcEK5eN
X-Gm-Gg: AZFdTZdR2bUfm6AikMoyB2DrU685M7FaGWXMb7xH7zJKWLgSwXru9eWnjTcgVEtE+IQ
	rLcL5c2ccNnYi4DDF7l3IsTtqfBTVdLgJ6huIfQdd+A4pqEjvFnJYhmbZNsaUtDFEHviaK6bPWe
	nfyhjeNwJ1Qodj+CN4OwlRFv7mbpmdRgI95vZTvy5B79/T9M3CnyDqOX9nNjAiDQQXdThUiMv6s
	6lLTYP6av3FHUaSt5a7edY7gQU41+rg4jhtto5AtaVvDJLwXgVHchTy9bhWazNc9osczvRJML4J
	NRi5DJyCTZrRH738GBd9fh322znDuB0NWWhVS0at8dCdTi3C+mK85gms5Sqxuil+G8B+D7XjGgP
	dT4fWHLqdALiddhDxYXToHW2FZ9pKW2ob+DIuzjWNYdTrvl9veM+ga1EZ7l3NYq2UzTcJQYT96L
	+J33LTradDe82RQ/yVHnVJXU43mO7oe5UT7nNDdf92qRtoWiWZzdVEE4bAOJOX8Hz7bjIPW+shP
	xGuATvhGWZQhB46bqyag/g1ltqMh2DKS0t2vCDdwj8y7yvyqQQRDmWE6/ffa1QINwRAsjze6MAW
	+Y2M0GpmLuc8SJV/sikyQGbyv633aQIlGHn2jHicvl4H9w==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr829181645e9.31.1796206251468;
        Wed, 02 Dec 2026 02:10:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:50 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 25/35] arm64: dts: amlogic: axg: add crypto node
Date: Wed,  2 Dec 2026 11:10:26 +0100
Message-ID: <20261202101036.116145-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-axg.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
index 5b8ef98f6d03..e755a019b384 100644
--- a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
@@ -321,6 +321,13 @@ ethmac: ethernet@ff3f0000 {
 			status = "disabled";
 		};
 
+		crypto: crypto@ff63e000 {
+			compatible = "amlogic,axg-crypto";
+			reg = <0x0 0xff63e000 0x0 0x48>;
+			interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
+		};
+
 		pcie_phy: phy@ff644000 {
 			compatible = "amlogic,axg-pcie-phy";
 			reg = <0x0 0xff644000 0x0 0x1c>;
-- 
2.47.3

