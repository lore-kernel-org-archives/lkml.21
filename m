Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206261;
	b=qKLI4IRf746gqb8LAE25L8HD5YJviSfbX76VMWLbFAZ2yoUAIq891Klo9nbJyIweCYbl
	 4d2eaVi4lCHxLEric4mEYvDDYEzNiW9h/Q7Lf69RZ4WQux0KfFiZxhCGH40aIoxz1tcu3
	 Fc4ot/lZ9twgDzYQebrwECRsisYkAaHM59C7HSbCEveQKiJ3CZYVTYsmE+658xzv0p1y0
	 u7gUCNWUYtIePufbE0iDUkJuZIA7NxkuSbJZpM7SoqnhIK2EvFuBmf0f0mtEeMKhHZ7R7
	 t/kigz6x1Ud6+Axw9po4wCPYBVdeR/+fk+Ms7cmed/xZM6cLhWKd0kG+b8H/eSK3B9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
	b=UMcnlOPzOe6UUVoeWQhiIiaSkpWorI4j+0X6RIUjoZIA+2o3HKeiVvHBX9OAckrJjV3H
	 E236uIopTiddPX/p1w6mdf/21tvH5GsbljXVNClpschN8u4f1oAvI4VPNjS/R/jaRkTBZ
	 zNekoptsUjE9jHPZxcd8TxfI/FkxKxsi9C65Pr+M2+AQeykqOY7j1JPYLCjsrPosfDZkN
	 hYQaUifrMBHYvlaqfUpEDy6X1DK59u+r9lo2rxR7RvNDHUbohCkQTWhCEO9amNiWgEzV4
	 MOfsqVBqZR/VHozYdln3XRjkdi0nAwJggNYvVX8MsDQBhqeIi4nN56OpC15el3x2WHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSPXHaeL;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C6E60A2621
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C6E60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSPXHaeL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118796135e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=jSPXHaeLtJCvMo1s7SC9TCkf+t2M5AaAC8medPkrBvhlMruNpaHA5amBjLL/SGhV3J
         B9XGcW16RX/OPtW/Bz4ugpGW/oCvv/l3lvlFu9F/gI6bu9rQqbF6eWuOiFLrHy2Jxjzh
         OcwUkt4rX66HcxWlChlKriWfbDRQJYHN60jLJIuDJ/EIhDGuRhjLGbXFjUzUGI6MuNLD
         lw4xReH4J2AsHImiZ7bdUo5SUdhlQYXYohzWj1mrcPJH9Shg/F6PhHrHs+eaGbBDCeTx
         jEO5XFJyI1x8vMTE0CXccU62K5RxH276M34H669tWR4c+zUC184trjIrgRVNlOGzTVrn
         oing==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=aWws6v6ZeJMs+Lc55R6kMZSVEy8AYrWfbaOFC4bNkcdNI3LGIb+1sn2btkg59O8zG4
         oQPUqrv9pnO2l8fUf0m/ka3xwrNL7bpMuCdeWSwXKYNYKbhAj4cFXcAbz9c+HQcZzVs7
         GVACQTAIeJdZYqD4KeeeL6LHd1piJfvDqjn19I7hoLbfCQXLinmz8gLCIudb9Xc9fLrA
         y0Bcez2hNd7SkPGAX3W1XQBrjmYCZge5LsqxtDPqdJpGvIJwrqqpamjpcbn0EfoZg6Hg
         5ygraVfMI5gcs5w239R5oTQ9+cQntdOpFnOqi0eAqxyk5tylW6MNVzNpr5IHIltgT3wE
         995w==
X-Forwarded-Encrypted: i=1; AL+hErE68uYy3zrWR2iXfl7DVkaqzgfD0ym+sq1TO1OJKCwu57+09vKAlyetWTw0osCeCwKBpl/81wRhaNQAi9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z84VANQ9sYcm6M1/udMOQ1kwtxneFkweAub3UhG7CP0lGVEcVnQ
	zwPMUSraNPb6mFf3rcGRE/2Su4UNQu1SXes2fmPUchxqCITPlgjk44R1
X-Gm-Gg: AZFdTZcpXJVWoncFeDz8hC7vgNlFJAvMhjSz8fHuGsH/0rFrlkd+pyunoNoUA6HhyZc
	UbZwrzDUIRrwLEdSlfY+Jct97xir9fr8V5irasHgq4TIX9YRBDnzZDIlbZHXXzULVMNIGJsnoc8
	sD3kIXXeHEXl8m+wVOatXvWNcw8bZY5O0fNBQGOJr18crlhCmjvQZjnuqDAqnRY/gh5EpOonqnG
	+Ck7+58ODN3VlPMVG/OO3aKv39wRs8b/eWcTeYZGufcUTcES5xnt9jpy9vBWhH975QI/QIPcYoh
	DZUzNmwt4laf+mOQNcp04BCXO9qhQDSVaqxSo87mU281trTKbG/BB9GhlY1stsakDfFWECbEaDO
	MISYuh115D0CIw/AvrroS6LAPn4AjpWuP2Vyx6dm5IKrUnfn41MD0z17L0DKsEXLYNZ9lgMLRKh
	izF1gXhBoI2bpnCSNYsXNgAttUeBlNrCuh9Fr9A/MPUCTv41mGgTkCPIv42I+gcAKtPYS4OLeqm
	KMNPNf5iOMfxkydwt6SOsyo3GOcHW0tItjdbs+3Vk/EJCGm/1Mpxpj90mkB3hjPFRBoAhFjthP1
	kcEpdbjtPSim2sbpDRz9tte8Hh9WvnasO3BW6gYH/JCvOg==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr739632405e9.32.1796206258824;
        Wed, 02 Dec 2026 02:10:58 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 29/35] arm64: dts: amlogic: use the system clock for A1/S4 crypto
Date: Wed,  2 Dec 2026 11:10:30 +0100
Message-ID: <20261202101036.116145-9-jnieto.alaber@gmail.com>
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

The A1 and S4 crypto engines are clocked by the SoC system bus clock
provided
by the peripheral clock controller.  Use <&clkc_periphs CLKID_SYS> and drop
the synthetic 64/166 MHz clk81 fixed-clock nodes.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 8 +-------
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 396260b7b398..1b064c556c68 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -691,7 +691,7 @@ crypto: crypto@6000 {
 				compatible = "amlogic,a1-crypto";
 				reg = <0x0 0x6000 0x0 0x48>;
 				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 				power-domains = <&pwrc PWRC_DMA_ID>;
 			};
 		};
@@ -775,10 +775,4 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
-
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <64000000>;
-	};
 };
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index de173f40e15e..c004ab7bbdfd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,12 +71,6 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <166000000>;
-	};
-
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -631,7 +625,7 @@ crypto: crypto@440400 {
 				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
 				reg = <0x0 0x440400 0x0 0x48>;
 				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 			};
 
 			gpio_intc: interrupt-controller@4080 {
-- 
2.47.3

