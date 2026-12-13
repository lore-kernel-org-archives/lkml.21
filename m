Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156285;
	b=jNda0mWjvSoSFQA/LcZhO8OEbwfVw6KrWEie+RrwqpX6HFbMZinRB9NRLlihw4KjxYhg
	 3HcOv9wGzxVV8FEL1OFz+dBtK61APabmmeZfYIfc8oCdTrRTq0FdUDgNaZBDvnj/NM02g
	 TKrG3vJF3NJynYJwPZg99W0kLH5Z2lnXgBtGJHEnw6GFH1iGBK5cbzw34OnnROptqO4Ll
	 XQPMnVMbse29lNgC6yjYCqHX4wk9iSQqgcfO9sSrAr2baHQ0xAr67PPSIKeChOTxzbpKI
	 y3cV0Uc4jUpTKnlhNsQGYpztO9GOIyA8jn7Ls6AF9hyGga92Pr8EANJ7QXRJaMkJmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156285;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
	b=T8rQXpYQnePwyd/JYnLWn9tqPKJgDcRYNM3hD1Cx1opBVf4oaTcDi+1x4zdhKMbkZ8U4
	 X0mmuYawkowbeZX1sT2nx5T3PfKWEfrP2Hh/U3ymR7CFguaCzrsXG4bB/jRmOfnOe3ZEB
	 XedFEQdhL2UZReBsDOwVdnW5dp9FDTNVSyigsPbhSwmLOh+i9id1hNw3I/shVOfOC/z7N
	 dm29q/NAZdiFeC0fwSz+ejMLlUFYdxfvx0BOawFLKvAU5V+voPs4v0fzXL2UUMMiGxa43
	 /e3X8GpyyT0I69s/DoQl1qOwBdLxDqcTl1goCPrVKuvGVnv5MuSWSAHRzdTTi5vGjRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C2D60A6F74
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C2D60A6F74
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16370515e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=e1D89+Pqs25YkZ8vx9uKa3UXIt7VagwRcxo9FTZw7JCRS5cIc6Krs4XXfEsdIY6Q93
         Ds9Wo2KTPb8krstHgXRuJl+HX2SoGYF5mQu+vnZ3ZB0Ct2nSS2BL2yQBGjFFA+tapNpY
         G8v1QppcR5N3QFpnJWyiKAvysquSGYlOtYB7T6jo9oUchUpah2KFTUqcVTwGy9Z3WkZ5
         j4fPrBIMnJvkLhJ0Uyf7UKgC76ztAzP9iSw/tg+BX5tnBaCzOTFq34TLKS8y4sqWi7RE
         bmCBOMsoX1fDdUnkfWwtLcF5SWsa9pEEYRbgEc0NQXkQtF3pe88n4HMibGL1kH9REtgT
         kW8g==
X-Forwarded-Encrypted: i=1; AL+hErGuF04689NuQlrYa4PrJ/P9lsKTKnRGvVIl/Hc+3amHk7fvFsC0xAMmhCWeC/xyvOzYAssgZEiWK2LeKcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TCWBWiIU8rzKxnoM9OTY9mjFcrWOnTsYHP/b+oqiNZLYb06T3
	+aKLH4k0xZUI6RczUem05qeHaJJkeOBaR4abD0YzAgYMAbPhJ3OG1G5C
X-Gm-Gg: AZFdTZe8pIdmoGQ9GQT3ndwdTFQu1udVhvrKf41v0XU+tm2G4uDVwiQh7Mqh3ysy2Va
	JDskA2CN/t5UibzOKK6w0jp1vFtz5TXnqAv3UnTa/zl5tUDQhRynR4zGgmrtsmMGMCgzrP/RRJb
	LPRMc/SRkhuICHdPQDM/wdnlt/3skFZnKgWoD7TYX/BaG54jAhd8mYLAKZ+hN/rePHjnF+ZYnd1
	2oVZ207OWIkCzXChAAu1lB69Tm16sdzECQFIJM0gnKGnplOnc9Nw/IOXu4zCjw/CQtz266ayHT2
	R6yPz9ZPudthNhPsQBfCGs9ujCGarGdhFHTPImwH/xygGX6YouPQWhHCNwnUoH8B9w5mUkUkybI
	wHXg9ls+k+J4rV6OoH7B0aA9Wo+k5Qf1fpTgL2QoRe5O6kg/Drw1S0YrR31KXgsxEsqC4WDZOEO
	+c3YTuowpj7kBUw/h2BKnVDfjqrCy2PDFxuzuFOvPoS2RW0PPKbdu+Z3v/tBWBoLJS2V6yHRrVT
	GqxJ7MK0hGnCemLo9cwhYiUTk4S9/Zpfq6Kq9sRPo+mODwvMPe3ZdU+7XoXuwyG2qXtjuojae11
	WvLmbdWoUmDiFtj/JRfB6VCdSY4hhoD1kwnKyK+jGtkgz5NO8vVWqft/1mqqqGLdIb4RFByY1UG
	yX0wa7lNWzUg1DxGT/uHlJcXj
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1

