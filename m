Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695824;
	b=kNI7VadFafmY3mB5G7MCTtLEGIsecuIGqCpMSDJMxw5txokO/v0q0+eqyx4z2r5LL6ol
	 d0EKDFzSaeMORILnIlaaQXeGBXMMB2O7+4Ww8lw9Hi022VWyB4NuWkjKGGvg86Esy2e+k
	 2LB19OSTAM1XL3bz91yaHM0R53LTEIaC6w8JqNsBNJZ6NTVTKmT2CgcMrfys91J6j2kc8
	 9gwmfxdANQpx0XrIabJB0olj9HJ+OFvfAIKDaBwOxwi7APv3KDXrlUj60NDGIuus373SN
	 HtFrISSiSWF8mQc/wTAdv07YYyQTR38G+m7C6g3HlgawrbDg5C1lAytWgYGqWxSFWQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
	b=loJYzoaDCo/TpDxFY2NGUca/lChKFJ7M6Gh4OXyNpxLOD5kNCszmBOvNJujS3TzNiN6v
	 pbnzJVvotsMzdVCmFC5jHwpQQf+cxTJm8s6lA3b6IjZdBHiCqBDOUpzatHiA1XLiesHBS
	 i057+TNHmhvL49wNCCsXGq+Nuc3D5YkkngzBAFBf0Gm7JDIkCm6l7EFUyGF/ecfFNMH/c
	 vXd0baLtKk85h1AD85Tydwbi0LTnMVxvkzkOcuZW5QGQPRaI+DHS05EwG+VCErZR0k4Xa
	 AHx2NKHjti9eA7R1xJeYN6joghVymW7ntuUHuNgySz7H9bQXa/3poQEBRbiihwrLomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zymMe8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D38606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D38606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zymMe8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25346075e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695823; x=1798300623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=q9zymMe8i85sipkP1wbXwptC4SkqYaTpY3JDqKq8M84pS7qudWy6VS60ymUGeLqq4o
         gs6ED7jLU5XRqCkb1HLVdRjLOz/43lxApkvLkzkYD6xfcIhbA7D15J+7x6dK1GlfT2IM
         Gem9VzcdtOuZNCCJeko0leOiFg6m1S9Q7EGd6D4Lt48iyzbar/yt6WYfQyyKF+oZ/cwC
         13Wy013cqO5tTVQ/xWKD7aiTreOqbkWwUvARpO+bevzCLUKAI6PAiiY8xYsZz3oVTVYv
         FJ2SJ34cyCmXJ/p5nVihNFffhmyOUJM7Mqv+82aPk5tCycZa+/RCQ2ac6WC3ylY+aDCi
         ED8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695823; x=1798300623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=2WgD4o79eL+7AHEQ6eufL5AoFbnXSt9xWm+i3tycrIAstixg09KUfpVyLBwIe/OKZu
         BxCUxDYBLLZQJiscrLRBIyDqNNw9tLTiynjZ/fypM5GLN8b0Ozdvm4iumm0EmS8QfoSM
         B7m18iSMha3W6495yMtsqsHiwWLrCPh72tuCF/DgfYd1gXBuiWASn4ZduHVtq/CK0F+Q
         oPJMKnMpSS81RGSpdfj/42deexfI9jAFCQeTk3Jr5WRNZGwWovcudKQB8gmA4h+pLrau
         WmvNZLcNxecVSOuQ8OKlFr56fYlG85BMlCmyYOWeDz5kR5TK6aQmu54bh3p6ZEu7GKHl
         +I7Q==
X-Forwarded-Encrypted: i=1; AL+hErFAi8njzIp+MmLdmHg+AHUL+FBr9Eo0BvaH9+nypKSCvWrG6mYxGzwARYYI4HOL7loPZoI/jn/0FwdheIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqU/BHBXVPQtuusgWX87GJHSPYDPM/jgJe1lTEyGMAH7I/5ex2
	STydKL2WnL7X8kqIXGPw9xn7e7ldH16YUcSoNLC4pyN5z4fRK9m+W72N
X-Gm-Gg: AZFdTZelJOKPiim3fuPRhYYHXfGg+alTC9wGpW8YuvUVeTpRxEadGWn3364E/OK4A9S
	oDCng6p9ngsX90xMoTn8MJMFSx+IZUeOEOPG6gkwqj4TRpt1iU54AzEpbh2bIpMsrPI+U2qHLEd
	DWEYdvQ75yzFcO57a0LS8GefagsZjh+EsfVgwAa+mnFV+63yOzL0i6W1BM2xb03sSoomC/lvJRn
	j/hFy93WTXOjkHyuWMD4xlxCiW6daDjajr9sxIEF1cl1YspgY5pDL+M4o1UvMdrx8ALGlO54T+/
	05Crj2nuJtZjKUkS924vd9Oi+17pri4X9796il81cCoB6JgD2eEuS5JdvGmXPblvm6D9fuZJo16
	D6/FfgIOpKjzMgGaUCCMftmO7fq+oVRuajuLlCteurghYw30b+DfYgGvyvneYvIE0a01BZaycNG
	lo4NvU5KYsN8cVhbSbOP9IOo3I+TK5k7nDtC93RWziJ4k9fk/IYJVAeqvAtXVHxIH8UsYpk0HZY
	dez4syvSspgRQkgu/NCZK0kx9iO52/c+XDvdozeavBhWJS7lAcu8IhD+an4g7JyyC/F2p2c2kyG
	AwdRqYfC9UJ5jseenhTnZG0kINloFZkhYPHuCumc66eP3kfrmO/N3vpSYQ7TB5gnPAQ=
X-Received: by 2002:a05:600c:46ce:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdb31724e0mr32321875e9.4.1797695822746;
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 4/4] riscv: dts: starfive: jh7110: Add the RTC node
Date: Sat, 19 Dec 2026 15:56:54 +0000
Message-ID: <20261219155654.97927-5-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Tested on a VisionFive 2 v1.3B.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A
---
 arch/riscv/boot/dts/starfive/jh7110.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/starfive/jh7110.dtsi b/arch/riscv/boot/dts/starfive/jh7110.dtsi
index 82ea63f715..817898eabf 100644
--- a/arch/riscv/boot/dts/starfive/jh7110.dtsi
+++ b/arch/riscv/boot/dts/starfive/jh7110.dtsi
@@ -1206,6 +1206,20 @@ pwrc: power-controller@17030000 {
 			#power-domain-cells = <1>;
 		};
 
+		soc_rtc: rtc@17040000 {
+			compatible = "starfive,jh7110-rtc";
+			reg = <0x0 0x17040000 0x0 0x10000>;
+			interrupts = <10>, <11>, <12>;
+			interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+			clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+				 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+				 <&aoncrg JH7110_AONCLK_RTC_32K>;
+			clock-names = "apb", "cal", "32k";
+			resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+				 <&aoncrg JH7110_AONRST_RTC_APB>,
+				 <&aoncrg JH7110_AONRST_RTC_CAL>;
+		};
+
 		csi2rx: csi@19800000 {
 			compatible = "starfive,jh7110-csi2rx", "cdns,csi2rx";
 			reg = <0x0 0x19800000 0x0 0x10000>;
-- 
2.43.0

