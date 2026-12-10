Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914731;
	b=pA05ywmT8iP1x3HzSvfrXuXXXbYyrCJt0LgxCidvQzMEU78oJVkh7eB1utkfdRmEzIxX
	 E7bdh/R+NQlTkmF4DWOGnzBqGWyGtfrZWkp3lD6DFCe6CPFjB1PcVE53I/bkYzn016KqU
	 O4HxaPsqbPZOVMXqTh5zCAMMCWQHmv3aJpnueRXAP4igz1y82U6FywerEkkzY8DfqUEOs
	 6Gj3Mhvt/tMBQnweIHL3EDlcrOEUT2EwIOWNBzzttv9to+jAqIXU2MIOA5bycAxjcxohw
	 kOHCD/eouKTr5GX5VCVYhIvOru3jrZHBnoZiqaqqE4Mw+EzSyduka7xRKGYLN9KAhGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
	b=feVQ3Ksmef5J16w9T8FaMtGVVPjBwVHMEOeJVknVi5Dp2e6BcrB1nnZMd4gdPJVdDLUG
	 xub7BYMhEf3gmTd7kXaBAFAn7LukIv6tCeBGo9HSKlXXQ5x5W3p8sCLQ8y4xKPXqXEGXT
	 FouIZeOeY3EjeTjW4ygAA239ZqC2Y+p2Img6e4kg71MisSpylhMHfZgglZOlVrPLJJ531
	 TvM2q5m64fqImYwDNKLPK5VU59lfEMRi6VLzOMLhTeo3aGNbv7oQ6sABqijfF7jOpEXQM
	 KZ9mUK0eAUA//yC30MJNdBTpgRST+STc1Tki+uf2AISAlA0q1IrGL+rAHtPATh4T41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CYC4LuTb;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7DD60A260E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7DD60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CYC4LuTb
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so671167f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914730; x=1797519530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=CYC4LuTbb3sMYgGtT5+Ag0EjNkdxVelxhMAI3gn1JrkrVObkCpCSfIfHjUo/KLWM0v
         CrH1NQheo3lrJeyqPaBtv4mno5RXyKvDmwdTIKAI8RnsiQai7g1Yl2X0LC6bCMijx5qC
         MpE/dTuUo7Mc//7oagt3zx8Yz1aJA+u7ezU4I+M5YAFosX94b/YSCWBCjAtrgDlMlbvW
         m6jz/92TqQfZFjk+1KODxgbC4k7M+RVzaj1tTGh60mBcq5Wvuhm6OkbA+gWwGV8hSR8P
         I9vavgtsLppvHky7iyaFFM7nVOSsCJzONjpM8nL5qxA6ztSXiEPvt3jJ8vBt/ZUpauF4
         0uRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914730; x=1797519530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=kec7HiWXiuBbqHg/TFQWRpUKEYVmW6K/DBav9TEZIyDbsN/KpOusNzq2/EfZdkZqUa
         FBT05zwxH2MgCfwG+x6j3gNjpFzanGzjFPKm49bDcuBSExWbJyov+pV7Jl2ESSSMj+De
         cNAxRooBvQIvVsX7OgDZcV156qyTqRYWhWSsslTijt1f9yxJvu1rcoyftx2QVvVG0eYp
         doRD/Or5jRw8i7FjemyOmbPqUcnsTK5DOsR3T3dIqieeNi7xtBCorJy8uIxkAnJiSwYK
         JRNBNSiU1fzdHRd2ptktD3KTSHpuXZM/j4m0h1wFuQXY2/+iP0Xtw8mixvaozmKLuVSG
         8J8g==
X-Forwarded-Encrypted: i=1; AL+hErGuZ5xMClkwm2LechbLEfEuENlfK77k3Din1EjGuraJ3nNkth24J+7/zaksAXtmwtqAy+p735+LwegvfdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/hlCetUx2wkzhMK58youmJza2YCttuWmISDxublWE0GKZAnV4
	ywtxQ5C1Ubu1DsFq/UJ0lCUoDcNkfBl9eJPZYXnJ8fAgq+g/qhyj+nIR3Sg/rPr/SqxJg4sucBL
	xqEYTHaQ=
X-Gm-Gg: AZFdTZcLWvsqmUesQXrnj4wrtccCetX0Oo3MxJg6pteVoaDhhpMHP8xYppqrUKC8XU9
	w3kPYHcb5xBzX5Ynu681tyhYRGvNYGW3p8VhDsbOLcuSVfRbjBdaCMM8i+SwunJIMputgSN8Zlp
	oPy3qlDPcYw7goMJOXj3T2GNKWYTrh4LnpLJloURMdqU1YmjQSNdvnwOUaM+HKyOPFtvUa+6vt7
	jzr8Y0uZ99yU8n4TlM03y9tWRyWHTIoxjq5PeQ4dNPymA6E9zhgVrF4BpZyZsT6WxxtQ3a+v0vC
	+hhighoHBtf/xco8pmC/s9iaaQrytAf8c+wbLHJjCyQEAMFtsZXuRmtJrrQVcNsLADDSJelGG38
	C9x/qi9Ohg1equRRCAFPKAUCri0GAazsPi0ls5Hcq+XHUyvl7UKKYr5tNvpNksMecqZ8+Cn4hdO
	qvGYoOkkcwcUdtb//iFF6+mGzsU8bxSkvEw/Ts0zCOsKARh//AbpE4JXYQWjGvbGBs54OWGE7sJ
	hgqXme8uvpo7lpWYRn1hPt9pGIEb8nE5jmQMbDcPrskoaLw0FPTFqg4F7QROZG09GNq6umhH+iP
	bDwmVatVZ+3Snr1gHBMcsLSAW7t3276zrcNvFMa++XDlzEVOnooNcfuY8gZpLuTogBkTk+Ka53m
	r4EMV6pPCm4bNZVB+2s4vTQKSET6Ckfg4EjC8
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr10978814f8f.39.1796914729943;
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:39 +0100
Subject: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals clock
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
Message-Id: <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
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

