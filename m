Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975658;
	b=myK7p5iI3ahqO7fCvY/cxDtsAldzlb4Bh3HFT5rxd16z+Y5m8/HZX1F0bBEOPYg6w2Is
	 VzokTr+jf658RlIOY3YdUX/H4CK/uYUY8dArXnhtpMNkepxWpOzCtnU1fUJu6dcwL/0qO
	 fwh+tQ/krW32Jxs7CxTJ6E1+Y8BhFUkEIZ3FnHThbjznJecZ0bEAWPGp65rTYgxY9eYuA
	 EwQLNP4CKkecUk5z88DI4Cb2jsakDQIToI61CdDTIYWA9zEfcAm74p1eHCJ5hgxaLF04W
	 rqx9Q4nEua5+zn6SWmTLS9kgtHVJcH+JT/EFYL/ahDjOQ/6+ZjkvAphyyN+O+dK83Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
	b=KXidGpyTJsXsT3sHXhsxflxgmiJpXmCBfsVUDFBQMoF6ExgjOgWn+ZD60UC3WSrOnpgJ
	 zupKj6HO2sUDzeJa+pkS6JQLgtJjIJv0Mfl06JpcMISwSYfyXoVOnruDSo12OwT6kW9Du
	 Kh/i0mKVRdjt0+GTHAcfxr+dombznuCAXAEq/Nh/WKlnX8POzgNs4GIuhDQfZZnMAMEKJ
	 JQIniwwyhXhLenX7wp3bbvF8LKnmvutWD8PxAE1e4G4EmObaqrKn0Cc14tG7Q5Oj7d+kg
	 gotKTEThVHJKdUHb/t5wbbdIORMoo+64K/isaFpzMy2TkWXVCxRnCwZaHubA20bT8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bO17Z2lH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4961E606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4961E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bO17Z2lH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so1222005e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975656; x=1797580456; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=bO17Z2lHHWP+U9Pok1s1bfkaqsoMJs5qwiX+quF1wy6z+zYWvvL5O5+SocBArBa1ph
         +AqgNPY76DFjFzQ0Z6JLK4qR/i7bKv4VJZGv13iGHwzHEqxDzV8ZUMk8WYcH2YbWuVvG
         zWrxVcAHhkWT6FVzjKfJb82gX5kAHLFCtkvugl5rlOCIwgQCjLa/g7sk/eBSh7fn2nWL
         i3N7jGE29ZXm4bNZh0S1T/BJPEK/RzTpIQi1fnu8fED902FLdq8iAUDAyCro1JY4A50a
         nxkwh5fz9ZMDKgEgV6hKBMV401u7Z3JLwDwHXita77dC2AdOnJeLscyN65+QpVoNDz3s
         EEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975656; x=1797580456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=nF9mk7mg0uNVuDv0yOlc1gJlAovgrKjIZq4fuYQhjGvLwZKVKLPTwFtd4LVu+rAKMl
         5VduRU+kEG6xwPYcdwY+PpJAzdNSvztIW4e89Md5rP9aAuLufLWBWj3N2z5DkJE/k9Rn
         utPCBLoDrO1JT4cDWxnYq7AjzMw1gB2vaI849Lxj2d8A57o16fZykQxg/ftrJjXiW67l
         4nRd4hBl4ZGxij85nFHL6/0mPZTdAHAKMk0jgPEio9WHimgUrpjGQxuWvI+fsCy5mcIV
         jLW85eZ5iwzd0p0oZJDJ57IAkaQsmruu1EC1EtbAqLxgDUvUabObxKIqfouxuRXTIGmu
         P+9g==
X-Forwarded-Encrypted: i=1; AL+hErGLBu7h5b0OXA1PIv2ET8G78uXbeEgSbpBJaZpW94fXVzaBwYyR710IH5y+ZxEHm7Ip4cpAaIA7iTfEbKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UBACLnaqga5unA8bTu4ajgXeFHsut41iuJDG/l+TcZifRwLZH
	quNlhLUXp/KUP7LzC8fROd7ZtV8HbsXOnT1BJjq2sG7PmCsRUbB7lUz/UAY9FpgxqGI=
X-Gm-Gg: AZFdTZe6x0XhGR02HBXTWZ/jZ4oVGVye7M8T7suQa/Nubn3+V5mq8A+2PI4vePoR9Z0
	GejXzTNGjJxIXQrvkpZCQFzD3VYKd+nAKGUwZIdt/TUCyHjAjL1L2UW1IvnxUslOgOzFeF9v/4K
	YRtmAOhOgDptwDjxdSpYlc9SNSO1xQBjg5brt7sQB7ZuNwJv4GuNB/ola6IwmIMVHKVxQ9CJgm6
	jIdjHDC/mTafioxgpf5BE4GMsH+XLPzUqgYu5QJ8WNTujiG+H2PlGOW+3BzJogKuP710/C/pU+I
	nYio511TsJedYUURGxFvg3I+JmNJx3hxyUOK4J/or7Ij9EjmR6V2f7fM11o2VJeeLRgd5tGB88Z
	Gl4FUEsWLWaoj/0X3UvvFgtrxoxYLr/U+vFFMwed30T+spMsXjwa0Q/biNuOnGNrmB2tpyOMSgu
	gEeXWLrLgLludhsFr9xiNNUNA/DMffcMQJlUJcGUeuqVK1FGOQUo2arobtFDXskllvccmmafpzJ
	oNv+I4MeIJ8ibD323I/CZvV3UQNBOiyxPAWZDQ5iXD2ekgxGWK9eDY/NkHmXMKHrtEsKjXVqDvw
	4Q2Vn7cLzAT8km2x5CTF9y6iyY8vHN8M4OqCrZchRM7QF7ktjQ6b20naCh5OFvU1ITloarRE7+n
	AZMMpH64Dj9pQav/9g1SfPHYGfz2MJqxsllGT0XYyOAkS87bXIykg
X-Received: by 2002:a05:600c:548d:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bc279fdd45mr31758765e9.6.1796975655709;
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:04 +0100
Subject: [PATCH v3 2/4] arm64: dts: amlogic: s7: add the PLL clock
 controller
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
Message-Id: <20261211-upstream-s7-clk-dt-v3-2-3ec9796b557b@baylibre.com>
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

Add the PLL clock controller of the Amlogic S7 SoC family. The fixed,
GP0, HIFI0 and HIFI1 PLLs share one SCMI reference clock; the HDMI PLL
has its own.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 69dec312e7d6..79bfa03ced9d 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
 
@@ -161,6 +162,22 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_pll: clock-controller@8000 {
+				compatible = "amlogic,s7-pll-clkc";
+				reg = <0x0 0x8000 0x0 0x1e8>;
+				#clock-cells = <1>;
+				clocks = <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_HDMI_PLL_OSC>;
+				clock-names = "fix",
+					      "gp0",
+					      "hifi0",
+					      "hifi1",
+					      "hdmi";
+			};
+
 			uart_b: serial@7a000 {
 				compatible = "amlogic,s7-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.56.1

