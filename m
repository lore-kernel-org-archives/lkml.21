Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975661;
	b=s+0diLbRIgLbrFGeJK0+dAe0nBhRZXhOBRMqSYVxADcQePCcgy/5WpryWwyGG1cg+YTx
	 Nus4ReXqpLlomFCqL0id099K8/PSSAhe7xEKdMa5UnuCldeAIPig017gBJT1dL3iHFzpH
	 4rwHFF2KY3f1sivd/MSsxWyl/n0L9e3FrTzBNJn13I11VyZlDJGEpwB/BI/RVHclvD3t5
	 QNQkEDn7K2IKAdSUBZ49S3URLcGbs9QCR8XGARpxn3yQ73atFoic7w8/hVcJu0/Jfgmie
	 wUCKSKHnNnLvcFAMLEdcEek+DQHeue4mrV7d2f1ndoBQLip2wa6+ucvFHCFzgqJK7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
	b=y9DyFKQXhV9m0qIytRbKNe8ybxxYGzXsJkzGVI8/72e+/cdZjls2g1cetnYSP0tlvhE8
	 x6zvTU0viHd1o+CtZFLlghh212DZhfoIoji6pY8v9TKZKr4kXRP7cZ7CRAILE3ClomlnB
	 uRBca6xa4fl83hDKde7l6ebC1bSCv9CHv6qfxTYO+olC0c8NYegPFm4duHfFVbr9QlIUF
	 3wBLbRN3GPUe6dwa0lANA7aioIX/JCMbv9EQ+jVzS+jP3YpwOk7Fz0Wbr7viECxr105Bb
	 vXp22rtStwtxcn/5JSq/X6JaW2mvFNOeyY/r6z9wfofLW1zUAyRrXVTwCByMtEpbHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CXi4Id0i;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1F5606A6A1
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1F5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CXi4Id0i
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6182885e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975659; x=1797580459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=CXi4Id0iD9xcxMwKHXyQRbPQjwt2NlnaMY9faaNa7CJcWplvtJhHS8L0NQFTiSxW2P
         UycO3uYIEZjjDNVTNmci0u3PehrBiHzbd3RvhgFQm8xG1fT/YRH8o7HYSwutgUceterH
         edfOgjI0zVxdRy0k1q7ZQG8QDMaA/R/kd4AYOudHEhhYoWVv/L/499ew0da84zYQJUcB
         Qkkr5Xy6ytkW8p+E1vTZarVYtiZHHM397vwIqR09fFYI48nx1hyDfKayp3bCx8fHFw4A
         WCmuHuBlmKY+2S8yyVY9eusjgyHjZktF4ZfgjATXmJreKVOjrYjJFdU1BfhqsSP8u19q
         gPjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975659; x=1797580459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=eWH2PH1ybwOq5qRYDONa6HlWkEWSkF5XPo3bAorCPO3k5SZjka8wu3tAVDMk3Hq0KW
         lb9XdeP4ltmx9nOpLYaw3Ob5lA5ksYirg0BnN+sk2CJyp2LkIsOY5U8Hm7F7QqrwmcNi
         IK5cXsAFiYmv8d+gnt/yv9xVC7VKTtuzHKwpbTaEnWAecphbiCyr91+HlDReI0YdIteg
         qG9P3zksXpgG9NpVcnVrVztFARg2rDQvZng5CP6d185CLRLYR2Vn0F5iA2ZtUGr9d7e6
         z1cuBTcLSMboG7Ubu1fj/AnQGUJ8GssFe0w+fQc3BFEpE2V17i+fcIEdngsXzzE3YcHs
         mcaA==
X-Forwarded-Encrypted: i=1; AL+hErG8ZZVrM/ctLSkKDSBUx/RyrbX455ceEQ1Ou1VZRKdmurC/cHFtY+MpQW6Ues08opeTHFxBQ7BuHS2yFqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XkCwN8tQy7pjrLiAcYhi8pf6jNS1q0i8KGxPsXgtB2ozSJVok
	LWayFEwccBfY4VotzeVnHmuSsX0afU/QdpJBNcPUZkJMMdCEHztN1usrkzxjC9E2IUc=
X-Gm-Gg: AZFdTZecw5rkW8xUOrp/HHtgb1n6GuOeaKAvYp7NyFMeuAfzUjd8UAk8vVfy8bnUC61
	fih1EteKiQ8tOI0h8FAIUpK6XqtaI4zkFZhLtjLqUm1cyOvt6JcZrxlsHcIMMMbMR953sLJLJwy
	j2b9NX1igdHCUX4MVV5hvEJ2BBwYC2leTBqwXyU5KLJl8N6C7vuU6kGBvpc4d2Ej2eYnychJZU2
	fuQ+avJL4DmmDGdforgWa+nbQagUCCOY9bfKIqa5NHdQKZRgDzZG3S3svX5fXqzAFAYPh/1hvbN
	GAEJhFtTVbnucsaAaNj9blOPYmkSKNn5DVEW4+4xXG4TL3ClEdGDX0WXK9n02PyM6/qqBsj+V/m
	6hYtZNLiEPT+fAmv4AWy1mnaR1MsqvdTZYdZ7/anKznvVqMRYg5Ni55YExLleYJgHTH4/kerjF8
	ssCSy687p7MpIjKfLR0pGQncUzbc4eHggP2F3qOGF7AfKvrVYTO58Q++h+qmFh84AND7MlEiCMN
	GO96KU1cWFzfefITXcVC+CaQYkcpdMLBEy/AGunysidjwkRrdXoL9C7+mNHbTnJSI+EQD11m2H4
	iG27YdxLQLu4x0mSDUjVkiXfnlA5FLR4rBOHfFxHiLiU6J9znvZZzDqLTKMGpxaZwtKvOWXK1WS
	D+GC4Oxj7C0A57nVgVGReuPfWlQdFTPw=
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr30387295e9.28.1796975659620;
        Thu, 10 Dec 2026 23:54:19 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:18 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:06 +0100
Subject: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

uart_b lists the crystal for all three of its clocks because the S7
clock controllers were not described when it was added.

Point its pclk to CLKID_SYS_UART_B, so the UART holds its bus clock
gate instead of leaving it without a user.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index d692b77acd32..80ab60c0eca1 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-peripherals-clkc.h>
 #include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
@@ -217,7 +218,7 @@ uart_b: serial@7a000 {
 					     "amlogic,meson-s4-uart";
 				reg = <0x0 0x7a000 0x0 0x18>;
 				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&xtal>, <&xtal>, <&xtal>;
+				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
 				clock-names = "xtal", "pclk", "baud";
 				status = "disabled";
 			};

-- 
2.56.1

