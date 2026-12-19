Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712362;
	b=fSP+34O690Y87zPhn+xCf8CnHnuHcpJ5RXkeiKk8LqOw74aC8aAp7pado0WC1Gl2a+qy
	 86mejXBigOozIQyNTLf/hfFG9/Xdsgh96mh4K1JculN1P0DLM/u3efaT8CXFmFRpX88KE
	 jpJn+o1i8NSSPVN5BFXFdJOZ2Mn/5r9EkWye+djAzIJnpEt0HzaTAeHe52RuIB3RkAPOs
	 +HyM5aTL29rTYbwMSG68R2qYfrqksIjCHihR6xYsPAIcjeSaGBynqKmL0B1COdYwysnbC
	 grr7qDQiLE8QeoaUptQvT+DAWjEyInNJw2Ya8ESedElWZqdMe4CZcqGgvM2vbY8ksBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
	b=fyJ4w1+0R7ANID/ViXDQLlj55REJsB5PYASwxt32kc9je2Hx9FZuj5l1uItMO3WUmfkS
	 qsIdQ+3xaLJ+8mAWq/93SSNDmCWhCwburqIHzN0jqDYxCdz2nalrDLTCUtQdw5gLJ7yMS
	 RWDq3PsRAMZSIfWVyTAHbm6MB68JUtsL/aJLxxLehxMKfd8IxLNsBB1BpavjYElqpqnAD
	 Ti+AuXZpiGIbn4v3KZEfntKSz8Gna4UZgNvS4fKE3euhCMeXIyJXGiTkvAjR0oXoc4yqM
	 TmuKLIpltIgR0mlraJ0V1H+EVOn89ySJ6sTVqNqsMnNBX1wyahCK3hlI/VHdRvWhaFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/PR4O9i";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FBA606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FBA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/PR4O9i
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so26497045e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712360; x=1798317160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=B/PR4O9iGa34ldgcXpzuA7pvHntO2uKLrKzYh90XrMfUjOyZF2yBCKlC8HPxZaQ88C
         Zgl3LSVIGw6uqaPwCuK6CuJECxCssoN2rk0uliSV2ACRf1YH4ufas7CyO4/gVg3IFUet
         CEorSvn5QgJCIjlKxNkZ3WB04MQUPDskgtVBvyVMY8UUyxaDBsrLSvkDATtC59iIsMBC
         H57ipgfzazHcfCCU5bE4JPUoxwl4Jb0IyIJ9oXOE4HhJCRljXzK1M/FiUQjlnlZ1aYrz
         i6tN2pBbXMqgjMdbFmeLqw+yuiQk2vqpQ5U0KO2IU57sUbAhwLIK/z22l3EsGaJekkXy
         RnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712360; x=1798317160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=t7Nh9ASncE0DfmliQabkbIgtwr2UU4lM8CM3i7OsQYjDEiDHzQ1rBqiq0jW6wCpFFK
         hM3fqTSWQKHYnUeYbWzfKx+EPceg1EpgS5inMR/yp6Is7vXEND9j0tRY1DAZEUzmKoMJ
         RvFZRZ0JNziImTUWTb8LjelDO7Cddd44zW1/OC78SVwCN3/8Ew9iz1HS8DNuMv/0/jl0
         f/vFFFiWWQkKKcKZnDC8OyzBK9jRJVJsl+b+5xgIfCPV8WQDaKfuHnhFBTtLFasUaXAk
         wG+jSrNwEPGYuvfhC6toYKsqqEnYU9fC264Wqkj/Ndy348v8i/ENL3M0OphJpasJ/jfB
         2a9Q==
X-Forwarded-Encrypted: i=1; AL+hErEP+VQN9GrwZsKuWzi8nztv0rxdjouU2GaJbCif2FvXETf/OAXU122hLx1+h8aZiKKh4mdXtll5WpJfXCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv/WA843vtBo5JP7d/pUVdzGRGO0HsEQYdMqvu02xN6E0eUxlC
	3fhrTP7fo82/ayvUwS6irqIpupV8gB01OJzDbOdX2sgMKBsQNetxR7pV
X-Gm-Gg: AZFdTZcK2SFGqD/jTOZhwK5bI77z8/N5+W96y7JEJhBmsRgqjKCx1I6U4jrfTa4M2xp
	rxfEcEnS9VqoqQQo6JXbia7F+WJ3ziMN8fMTFK0b/h3bO5GDNXSysjRFE4ELHBWtGT31oP01non
	nTenWs7vpDF9XPp1A5nao9m0byK0l4FL1MJkjuSDQBFiskzFIVBEp/e7gDNIjSFF9b2uXMXU8H0
	F920zBOoqTZ8RZlqUmcJSKwrrJXU3aAvWBJHjn+VGbi7uTUEBJY1/TNAq45BMBJL7/BhkOzp9OL
	Dt6nTbZBr4VuxDUX801+Q7TCNqBc2Qac7fqa2QWPY6XlEHXFy7ptr751xXo09WSt+wnk0Rxxu5p
	mWQJLhnpXyW/ppJgTHzgpYfYuAhOgR1Ymy4iQ02aqqBms3viTsHgtE+c+DTL0pZq0tlM+tDzdBP
	W9S51mZ3GbnZCcD36UsofteBZmFguPzht0qESeD8r9M1fzCy0KkKnllSDriteevXJUOHi2MhxUV
	kGxEBpb1KN2l0dhuvMKQsM71/XMKcMC40xPuu0ottiWlnLg+B+x6AHIY7Zf2RqDhNWzaUkKNY5+
	+bmWd/nAVXETXyn0tWH5yL3tPTBLgJ98kbLKcRww6EaFs8rkLeEJnhRiiEHdFP9haszU/sH/6vP
	eZCx/IbTO6JvNiChm/i+7mjjzZ4i2FGQYlWduZWDXdww=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr45652055e9.13.1797712360255;
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:38 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
Date: Sat, 19 Dec 2026 21:32:07 +0100
Message-ID: <20261219203215.343285-5-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

Add the audio codec node and a disabled simple-audio-card linking the
codec's FIFO DAI to its analog DAI.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
index ba6020989ce97..6e62f2e8981cf 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -65,6 +65,20 @@ psci {
 		method = "smc";
 	};
 
+	sound: sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,name = "sun50i-a100-audio";
+		status = "disabled";
+
+		simple-audio-card,cpu {
+			sound-dai = <&codec 0>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&codec 1>;
+		};
+	};
+
 	dcxo24M: dcxo24M-clk {
 		compatible = "fixed-clock";
 		clock-frequency = <24000000>;
@@ -476,6 +490,21 @@ lradc: lradc@5070800 {
 			status = "disabled";
 		};
 
+		codec: codec@5096000 {
+			compatible = "allwinner,sun50i-a100-codec";
+			reg = <0x05096000 0x330>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+				 <&ccu CLK_AUDIO_DAC>,
+				 <&ccu CLK_AUDIO_ADC>;
+			clock-names = "bus", "dac", "adc";
+			resets = <&ccu RST_BUS_AUDIO_CODEC>;
+			dmas = <&dma 7>, <&dma 7>;
+			dma-names = "rx", "tx";
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		usb_otg: usb@5100000 {
 			compatible = "allwinner,sun50i-a100-musb",
 				     "allwinner,sun8i-a33-musb";
-- 
2.56.1

