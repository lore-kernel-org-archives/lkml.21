Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460175;
	b=J2JLpKc4uKP6hSapzZ696hT+O03vkI7U07QXolElyBKpG9Q0rew6Ne8LZs2WRxzNEkcV
	 huHbBYw67A00UzRvnuHA9Cl34pPdMjiozF7dHjUQ5+E//wme/9xFldR8A1SUrThji76gf
	 ySGdXfm8acmBl6pvyDm7T5gdQM/NaC3EuP6LjpOR4ZLL67gWMlmSEdRyq8sulxKpo31wM
	 FFbrbPbsavGC76nDdshNhGKzyiHudb6njG0bCb3PP8ilrUAisfMfxasq5st4fWDwJb11p
	 TqUspk44HbB3JqP19b5e2SZnyuUD9bxoeF5JHGup7pteczBDbEIiWpTTFibyQGRR8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
	b=OBoO7fRcjxt5AIu0zD90FTdYygQyCHhzqmEKulunr9BhRvQx1M/DMQ8hzWHfW4lcg2jq
	 5qSs5DxiC2IrazHHoyD/yVo7RIkRmKxOIcdYWaymmrOwJBNMnNUIPDFxvwvBkN/F46T5r
	 Sio+dveFDlpcrIpOJXE9z7ezDELBOxkPln9IwR7MHR9fqBVaCzYpXY3LUlwpySVo1WtX6
	 TL4tMmt0O9VZr4ZsE+ZvsYPhMRtZQwYhh4Zg66ELlWOLEOjZ6W/RVYOtrn+MsgILBB0zn
	 wrjiZUBhhKCyo02r8WUNuUzcB44E25xZzAt/KAMe24sCbP3hPGLYYxqhbYomEsz5i9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9ReUhVt;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E72606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9ReUhVt
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a07078200fso1017415b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460174; x=1797064974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
        b=K9ReUhVtHxBsjK4LubyGPKcI4OVkiAuGlWS1xNoa+/0KZIVjKoD9n0sNdBf/R0ZgDj
         aZJw8oefyEScD0xILs0wkDhRr5uyKtye9FZo/1kLTeZRvkcZR3662oz1zrzIQd7fXB38
         u3v/e6ZP74l6e2jAxT+L35IscZ3bUHd6saZPgzd3T/Fh/f55PVh6yrtVXBYZ5DNPk/0k
         FPta7yv52cMJT9o52gznSZKfLMqiF5nKq13WOMa42cc/ovgdAaor2l5y1/TMOGCCKB4b
         pWqCdaYBwpyaz3bo4asMJVDHN3OgAkv5sSVYzoNeJCQYwgDpM34UZ9/YNYnzwQPZfw9I
         oz0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460174; x=1797064974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
        b=klY/vPC6hIeq3VQfPIxyxcJG7YO006pa+Fg3QHxLs0kXKNrTkpKWVZjUUAmi9/E8A4
         MzD1WcrsTBlZjNWZRau2WIE1fVaUASZVU9x1WSlQitB8tfR0F3FnJAzvDyylXzfm1dlx
         HJPnQenl469pvLKFFtAzO7CDoKVeKhAGRWA4J7X7DS8MhsHyESrB0D4XfCZ7MW7WwWoY
         Mm1M8MBG3aj9uNOBGqNWV1tfNh8WkGdmoNRjAOw8RKzDCOiTjM7nAOJIrEH+OeZcOUl8
         efZsfXuga3EQh+upj8VpHKm8iC6ctWw3AXTIdFzh+HDd3ySwE6NhnBBMdJDy//iMESn1
         l7yg==
X-Forwarded-Encrypted: i=1; AL+hErFgNb3B3X0Xr3Y4qkgxeWyA91wQ1CdNNxjkZslqANWNvtjRjQR3LnhB6fNOumY7456pffKREsxcR8qHIOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOlxA6I2eWrCTfXaNXruL17VAAa1N6cnEZEuOQF9aOkMMU4rIF
	JZro0F/XIOyBHKLFnJ3oio24U4OMwJ7vP1Ygi2WPxUDM6eUQCHa6bQGX
X-Gm-Gg: AZFdTZedkLQ4u/1YNHkzrT808ZrBZuaJivQN6qX1OPu3+aTPyqJ11e6laywHCQak/mh
	yjCS2X2b3XIw+WME7zrMM8pBJmG+q5dx2OvSdBuW8w2Ebfcal7YxL9GcW5qgmNavFKR7mrp6tcy
	TjGQz6Fu9+7wOhdYz53hYzo13AWaJbeebKlUBK2xeiYoB/0aAW+YJEt1pcVJsH/flwT68mEy4HS
	07Xuwe/ZR2Vleq79wsdaVJx/focbE7SkiLWTIadcLL83DqgTmI4GiQKF/uExiEU5nrOldOpCyDb
	mAyefXqOnQdqhePzdGvf23id9037sQYXz7Ar769HFcvzyHFcVaOwWPmdAOuY681jH1P53bhWFvc
	tPk6D7cXhxGTMkhWd3N0grtMRw8DHvKDUMDnB+HaArYxFams8Yonk9YtE5gSTr3zqbHRTzzaR/z
	wojjzS/tNjetuLIa/s5RP4pltHNLucwRzpr5NWFz0seZ3KyvISOTVLlts6Gr+GRdjtFBP0xAugf
	Eez5bS6fvy2nDfit7z/AEA7KkCQk27OhUv5ax/5HXAm28bQFpCa+IgXaSfAZUr7yTXLcBGHNprR
	037mGwJPaOtUQ3zvDtpZfhKKvjnKMqvOdHkQu0t/36WHWJvpctfD0xyOp9XpCM7nPQAzT2b3gkp
	C9vgCv5uFjtDqqBw2STjkwSEliXREvWXry7YiUMZKXmQ=
X-Received: by 2002:a17:90b:528c:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b5e0694e15mr4405184a91.37.1796460174254;
        Sat, 05 Dec 2026 00:42:54 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 4/5] ARM: dts: bcm47622: Add ARM PL081 DMA block
Date: Sat,  5 Dec 2026 16:42:20 +0800
Message-ID: <20261205084221.1564842-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 includes the same ARM PL081 DMA controller as the BCM63178
and BCM6855.

Add it to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index d4da9de269..182ec9bcd3 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -208,6 +208,19 @@ i2c0: i2c@2100 {
 			status = "disabled";
 		};
 
+		pl081_dma: dma-controller@11000 {
+			compatible = "arm,pl081", "arm,primecell";
+			/* The magic B105F00D info is missing */
+			arm,primecell-periphid = <0x00041081>;
+			reg = <0x11000 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH>;
+			memcpy-burst-size = <256>;
+			memcpy-bus-width = <32>;
+			clocks = <&periph_clk>;
+			clock-names = "apb_pclk";
+			#dma-cells = <2>;
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
-- 
2.53.0

