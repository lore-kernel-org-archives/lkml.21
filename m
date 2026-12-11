Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975658;
	b=wv7HlxHSy0GhWfnRBcyP95V4hsgcGoJlwivjH5Zbm1o5sWiAQfAFiYhOu8zgGmDZBiPc
	 eJrGpA0g8DQdoaMtamZ7RuiM6gknLi9F/IJw1gQRpvYbV6p1TJ8+iClgR0aNHBNBmsep9
	 va8pQNd4aQ8MXNA1su9kr5dfRiXyjcWI+pbEUdWGUL4V6Qb9fx2QlgPdO92owY0shzWuk
	 SVqMSg1HMBCMiSQY/IfzEb+LUQjx+ng7a+/7QWkSuq/5Q8f+fR5L9f393ekFufpfIXLbW
	 sNkWeBMYvug/+HZPmHlojmAe/nDYsZj2Dyb0UTra8EFVn3vNQy1l/4bf5eTQ+yNEY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
	b=uOHcuf8ihn26C/m+J6Wv6o7YWhOlHI372GYwHvV7xbaNbEy7QjXBiCbMdr0qQynaSdXL
	 C9/AGxCzY54hBhV/ke/Vh0JlAOG8vO9Yh3MytnJTVorD0AXlrgjQuHOXPamjJ9LpLaZGl
	 Myg1o7BEcMc35yRdeoUWCmn7MkdGxQea2oc3iR38dKfZcMKFOkgGUVcVqDkbk+zbIe1rY
	 N6dBUKvqCJUsjeKYMIzxwwtW2gNIBa2v8Txr3Hnnz8Tco2jHpytdY8uwuWQ6TfgvKNDHL
	 Dg3vEDfhuJ5UtN2E0RH+7AFlIt3Ma4p+AmKRJEAUpT1sNCbUr4AsMHf6SyQOJ0r382w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="KTApH5C/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3C0606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3C0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTApH5C/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3905915e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975657; x=1797580457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=KTApH5C/bTX8a5a9gWRWQIb4FB3qWfr2yoqrx8x9KXZQLdSClP0nOq7O+qcWubfWRD
         xd2284bBohfd6r3nKMenx+HMFkVLVg3D1rYUYFrADApgeQWFO6TpZqIHwP6UIjpWwJgZ
         UAZ1gSOc8ZRZXQxsoyzSKsWdwpKawHqnYZXFDNWxvAJDlS7MRM8Kb4GjHi6lUf66tH0F
         HlASkNpYaV8dIB9/rzpKM9utcdK/1wKe+15vzw8ZdxeVG6owc23DWj/+YRdBVM6ePtIX
         vfSpRIp9gKCDaf9V1oTFavRCjYZJP/zo8/2LlaY+qn+J7bopx5VH8Y44g0TPZPdBAfMy
         qwng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975657; x=1797580457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=YMrHc49IS+0KPAWZJJoTe/vjXmx49WVp9HuWFfjQeZoVtr16tgycN9r+RoLHWgB0yu
         yP+GwKhlSEWCvj8g1no0dJgBJ0zqlxQWwYjANZMNIEb1Vj4cib4+nqMgNtlqed4DhtE5
         Wf97X6+4tL9k9Ttt7P2+1oVhCVSNmKhbYgGeDl50paAoKEw2lw63I8zfhWRSVV0aWlY3
         O7YXJL7fIbFTJAFJciPoYKsKkLScpLCgfqUtnfBXX+5DEcOxd893Rw7MwQ0waVQJBSM6
         rAbe0w2SrstUX5dHGKY6ggRv4859nugQz6JmHvjoL5YaS144oO+suvlKzMcWDFYX/rlD
         fBtQ==
X-Forwarded-Encrypted: i=1; AL+hErGmM8tYNpOi82VFT9hGE0YIX+U9eICtA7OTnRhNsm6fa+WNc04tuBR922dH/FsfhcqUs6D6KDNgmPLljz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+74qj5X0E+w7ZAoMa9HT4IY/2JktiiXEFKc80INp5iY0ZDYoxu
	uJ9dJYcuzIkFdtEfDW0CB2qfAUbLBPifapCWpGtncdeGmpV78oWMd2VBlojRbK3YIVU=
X-Gm-Gg: AZFdTZfBnG+W9L9O6OgUOzKPkiz1U28ZRfhd35ygd8JhDH+VwqIuj9K+r2QGR9m+wvc
	AiaR0ICIyPZpcER2a7gjJUgkkcPxKbpzOAVbHWE9bWiN4+/PhSVGapQgtegm5Fq32FoQwbDJVAX
	gzMs98rpSWSPpgvsy6PRr26NNBH/Lk9YpnlKadIp2VwNSMWG/x1Em2eKj1O0HEAhOC+bnRJf853
	KQxzhazf9zyT1jzNk5omqbVXtzPJxxHcz3EWuYA7j2xGSRvM4tGuXUcWAu/XqXKRwo0XQkBjpFG
	xJJEfMTx/uotzCSWfv+6a4AuyjFGxmTkFIFoqZh75je41N5dfFkUkFzPXYU7Id8PKpl5E+b/9dU
	/p7aGJpvPWknfWSbQ8HJrnhVZokvS1mrI+K2jVCtFeljn9c4p+r4IlV5TJ9vujaYWBW49JCRDmG
	g9qXsRehjfekv7JA285ojg4KY242fUq35Cm8pfcGpWDBdMOlAramUFkiwuCPr9Vpo2pAlCKK5L5
	jvVrIU4HIGhy4hCH4KtXW9FJ29AUkJmJGy/UkYcXqrdb1ChZqpBze2JNBkAk+rpHVREgVZzzaLi
	IwV+tombLm1rFfG7NJd5nH7eWsX+eVI/lAkiVZEWQIAE2DqcWIQ1VVKzGveMKeqOyqMvaAUE0MH
	EEHvSYZ4xVzYUmLNpYsLi4GiOECpW1mI=
X-Received: by 2002:a05:600d:2398:b0:4bc:1d21:f1ce with SMTP id 5b1f17b1804b1-4bc27a59149mr18522435e9.10.1796975656789;
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:05 +0100
Subject: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals clock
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
Message-Id: <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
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

Add the peripherals clock controller of the Amlogic S7 SoC family.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 79bfa03ced9d..d692b77acd32 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -162,6 +162,40 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_periphs: clock-controller@0 {
+				compatible = "amlogic,s7-peripherals-clkc";
+				reg = <0x0 0x0 0x0 0x49c>;
+				#clock-cells = <1>;
+				clocks = <&clkc_pll CLKID_FCLK_DIV2>,
+					 <&clkc_pll CLKID_FCLK_DIV2P5>,
+					 <&clkc_pll CLKID_FCLK_DIV3>,
+					 <&clkc_pll CLKID_FCLK_DIV4>,
+					 <&clkc_pll CLKID_FCLK_DIV5>,
+					 <&clkc_pll CLKID_FCLK_DIV7>,
+					 <&clkc_pll CLKID_HIFI0_PLL>,
+					 <&clkc_pll CLKID_GP0_PLL>,
+					 <&clkc_pll CLKID_HIFI1_PLL>,
+					 <&scmi_clk CLKID_SCMI_GP1_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL_PIX>,
+					 <&xtal>,
+					 <&scmi_clk CLKID_SCMI_ACLKM>;
+				clock-names = "fclk_div2",
+					      "fclk_div2p5",
+					      "fclk_div3",
+					      "fclk_div4",
+					      "fclk_div5",
+					      "fclk_div7",
+					      "hifi0_pll",
+					      "gp0_pll",
+					      "hifi1_pll",
+					      "gp1_pll",
+					      "hdmi_pll",
+					      "vid_pix",
+					      "xtal",
+					      "axi_frcpu";
+			};
+
 			clkc_pll: clock-controller@8000 {
 				compatible = "amlogic,s7-pll-clkc";
 				reg = <0x0 0x8000 0x0 0x1e8>;

-- 
2.56.1

