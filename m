Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206245;
	b=4q/hNynrgFSDt23ntErgMKFlHbaxLQMqhWSoXm5e73L1B/gbrWy8NU0lKjT7j1XAevvO
	 lYD1AmHplp9QvP/R9E5y/WZm/GEPFi7SWDvfJ7/9eDQK7VutiFTSnzofoBH+ZedVOfaUr
	 ubpus0596Hq/uelb8kd6Mi7HhxwaOuvo4dAx5SWjJKDXh/CBcG+IPfqrVQYgTHD/7vfRw
	 0Yln44krA2xyj8aybQliFyEtyNm9+QBtPlJhXbdhyV24Wvg/nhWDoaC8MdHnQ6tD1Vmtq
	 6H7A2XrEwKVuilhgVh9Cjz7HEYoWBbudAs2mIL36HEL0AhLfPBMEP356PkM5u5xSSBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
	b=AVaDm0pnaW2p7FWvHb63SE4otKgFK4NegicOJ0Idyq0q/Me9VoNIuK8/AsGbY5DU2Ydy
	 Thw3A7bgLJffPqrOKeNxtacOmp8mnmxwvSG5Obr6+F4R607+KwL9ekTaSrnSY0sLl7J6z
	 dfz+kiwwqzE3n6xo/HF9dI5wa1U10ShEO4Edr2FScYRsHiMRDSjX7eK1Qj2XTWMCj4gYx
	 AzZFOJEuBKUUYOiQWwHHRN5ZD7qR4i3aN57wv4WphV13I0ppgDu0guV26HETb8HOojol3
	 Tz5opFhDwKiJo4VeM9MhV8vvHHPxrUDQ2EV0J62CA6IQvASsivdy7txTFhzQxW0u7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcZ+eYJg;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB1D606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB1D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcZ+eYJg
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117825055e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206243; x=1796811043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=tcZ+eYJg8Jl103v0XUmkmnedP11vBNz8QyBtVQda5yz9SG+S5pP19Etrt4k2RXE9rP
         FxHg2Ttb/OsmT2kSf6J6mGcnmKdH4ZtZcVDrq3UkV32tVH6nALHWJD8JOOfDR7lKEZIg
         jrH9E5iF1VJD21jDuZBSO5lPUpFFaQ6HVsH4nKfzA2RlbADiWW2eoKeohr90Fki0NG8J
         rj+zrvhK7Xs/Vrdyjkp4MGmlKFRv5uXR7v+kER68lUwmiNPN6NWP2EItPzoGrFw4BGge
         mqPS1IOjeLJgT9kDzx1SsIVYP3a3vDNA8f6W4ubtLtlv52ioHmfFWht0tthNBCVPuDMn
         0C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206243; x=1796811043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=chgyyl/uS5xqXAXioB2XZIf3W5p8ooAjZE2aiKkl8lD8wfrJsUUUFTtOPimI1+6t/q
         SJmyUbnAqTaiKV7OS50Vjxn9bS7CXLU6MIsDjRRXZ4W2a+JFFJBeH9ztWFVnplTg5GUK
         //B4tgES+XTF5ktcv/saa+7PYj3koGvXMK6dQRzA1JxHl3kdIiUVpAye+KK/X2VBXfFb
         mGdeRrQY67tvPJJzksSrlkDBSe48xYHjelDocwLJUHvR55MVqvScOXgD/i/MoXQ1NQvN
         dpAlaodJRw4fvQhBQqPxvBP+fGwCzCqz+GXaHlNc2iMVLK9l+TD19r8bHfm+Q+raUqXo
         xdPQ==
X-Forwarded-Encrypted: i=1; AL+hErEXOUEEQ03NArB601GxIRBOQDHTQpoFnBvUing+cj1/k53MRMnbJiwznj0ECHnPdliQZIjRskvU/C1inSU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GpvFnXCFJLRWIwNZmSV3/nz+CNmGBixJyeu1ZMUWQcXgcZ9Rl
	0PGzqtVrztmdvt+Y2wclJCCEUbsy/5YT4otChfhEQY16WHBwerMobcFS
X-Gm-Gg: AZFdTZfbPEKFKgpYucGVKBOfyPX+DgD8RmhifN89SKQDBohjuzx631yRQnHPmRr9ntu
	lEpC/bpvVf57sY38ve6SxrX2PMzluBtfHoqPr1r31qxOcngqw7IToCCF8gd1n0MzSkDO2P8wVv6
	ItRX8izfK8T/yC5Ndiv0z8wagu4/nRBBjtct47x2cmAQpV/KW2Jggumcm1ytB4+NpG820+xZL5w
	Mdquk6Z6H+VqWFnlCL6wHLjvrh09AXTfr1FgHj9fJ8FbRgaMThzGKzkQFu5EwjpfpE2ZTIW57mf
	l2qoUq4Gnqcs4W4GyUm/lXEz8AS3De2M8l2kmqp0gAm+i5P2hOrlYdW5Q59grqaHMQFmV7uLzpa
	Xd2tGfCfCAWmZBR6wNT7mou460aNuHSIChC/0Q6nN2C5ezUwfoV9dQUdxbRrKzO5tNu/gLdPXBv
	6IFmEwHbytyVX5KRpfQO8b3Ubsy+J3mVxDHhYIqXQ5MSYGk0aJyUqdNvhnDxdClCLt9SAJ9A/WO
	e7SEIRYwtROjTRKbW9Ae15FXgWVLk4A6UuGJOOYNuB+JZ1GbUXhMnw8J5h6u5v8n6cC3Dvb7FiS
	957QM6maRhxMoc/9S1liGqiMucdJVpTxaFb4nJRTO0pdcwN4vH4nBzIk41uJQYxdYFw=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr726701655e9.9.1796206243116;
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:41 -0800 (PST)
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
Subject: [PATCH v15 21/35] arm64: dts: amlogic: gxl: correct crypto node definition
Date: Wed,  2 Dec 2026 11:10:22 +0100
Message-ID: <20261202101036.116145-1-jnieto.alaber@gmail.com>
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
engine is hard weired to clk81 (CLKID_CLK81). And remove clock-names
field: according to the new dt-binding, it is no longer required.

Also, GXL crypto IP isn't to seconnd interrput line. So we must
remove it from dt-bindings.

Fixes: c4a0457eb858 ("ARM64: dts: amlogic: adds crypto hardware node")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5d0bffda8f19 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -68,10 +68,8 @@ acodec: audio-controller@c8832000 {
 		crypto: crypto@c883e000 {
 			compatible = "amlogic,gxl-crypto";
 			reg = <0x0 0xc883e000 0x0 0x36>;
-			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>,
-				     <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-			clocks = <&clkc CLKID_BLKMV>;
-			clock-names = "blkmv";
+			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
 			status = "okay";
 		};
 	};
-- 
2.47.3

