Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328599;
	b=3fsP0efh8ADzo85ZX3edwcuSvi54ez3gqvrDue6Hm43SOeDYce1UFQHeoLUe4UJIbPU3
	 y2JWXQPob5oN0+Xr1nw2nV/gjvKWkKn27U5vyiEy4AY+PCfX6OGkbcF7qnITloZIDnh23
	 Jg9r1P7rsAdwZhyMoQ/pQqN65mDBhGoPnrCTL6TtTtGrAOUGTJpgProYkPHlPFAdbESNs
	 YRC4VrAzM7QkSBUXjj2cvvbIIx5LQ07xjEpudPEr+OwcrMikqvrh6L5K/BQNuE/u1sJ4c
	 K42YAOL8Xgchi7mbBnY2+V/BNpQRAa0b2H6K6V6eU+ESSzx1vB81UgAb8f27soyxDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
	b=0aW5mhVC0AgojFb2uUY3hzeL1YCYdRL+Mq1oB1HdMT5YX4PinLoAbCQThH8BXG2gdy0J
	 s2LxvRG9C5B2U+MUaaDElu3KPPkJ624pEGampfJb1hOGfX652slgVGetCp9OYpGXI0+Lj
	 kh2DxuocC/TUQ4at+P/JBHtD9HzwxZUcrhgqE225HsHEPp8aNrASjvW6EMxDPmULXQ8Te
	 6A/CLraoGK5vz7iuVBhU+JrPW9lFJspKU5MsWGg8C+NFPSX3TTpGw3Lj1hCZ/UFtpw877
	 m7qcs2yFt9bs6izlTcQs+Ip3wLfvOlekSEgovWc2x3FN/+08YxyxPpJAe5MW9SSdJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9571A60A2616
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9571A60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4d37b7b345cso133792fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328598; x=1796933398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=BagrEJhWN3Cu1x3kuN2gqf1egJN5xLXhumBEzsZ+ORFNWNqy8SRI/7uaS87W1G2yls
         IWiS2HGREUfGkHvGO2MDsdQhyi3aBgqwFuIKo6t6/UpwZULRvMaIN81BtlIbhZhIfHc8
         VunST4LjtSL8CnCQTG9DkN27QuOPvjv7l/xCfgfszN507X1fDu9HDDrEAT4qX/UZfaV+
         tCGON+CcmWBCGmzAcLKLTtfFREi7jWVa5TAnHo/UmjNQD0XoORmZDIZIo4WETuzsnXWy
         /WrqGW2Np30NkxRsqKRatta2LNpDb8HKfXVMKSontu5tI4NrII54frKDlisjadu80cNI
         MrKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328598; x=1796933398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=vmSkX4BelQTa2O+L7tL5BOi/lSLHOx7gplK15IwnlRtj9GkuU/fDjm5eN4mbL16Poa
         h5MSzLBUWOOFf3Prrr17RTiIbvYMbzPhfGDY3tzP8QyuVaWXo33mINW9xptloo3jfp7V
         +eoYEerJpG7vxD0BL/RQ9m+OuT1JtA4BEeIqNk3c/qJ8s8lUFz0p1297BN8IeLIu5nue
         pRfI+jilukKuzINnHagclx64Badilu77LQNB6f3imcX6DqVbCkCRC3uz4GgCHDHk/F5P
         E1RXkxjD2d6q18/pobwpixGDxrLtF5f5Ze3/LXpA6A/P5WGYiyGMAItkfvAjWW4TWKUq
         qZgw==
X-Forwarded-Encrypted: i=1; AL+hErHrYZa7cwaMD4EO3uS7q2MMSJ/f4qoM13L1jU2hjZIDORgWB84k/CnNYt+XYje9GzB1I21nG9StDsY0TXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ITfgu0ez3Ij8VjlZDxAVBWdFWOi01Nruz3X9uWuXZc7qan8iA
	T5HX2+6KUkvjEq6dCmIyeISSm/725hJUne5ACl6kpN/Bk0Ba8e8o62vOX2GqWLXCFgU=
X-Gm-Gg: AZFdTZd8tN1q2J9fxG8OfCd1H/Ic6Rqwqp49y950xr07nxLAQLEFBvNPke3sD7EwMV3
	bTyvDSCzUqz9ERSw8GjDxuM1rVO2I3J57LfFABHhZNxa/F7pmZHGTqxk4ciWdbmRkTDLjxQygWi
	c9zaGrCV2XsUj6zZV+k29ovt6NzVQ6/XCPuUn4NBlFTDd8aAd18dKvAYu/qo4Jvje8EaaLaj4dS
	TeGd+fDKrrLyRHubsCLmFpdfY1ZKTOd6jcR1K9jLfLM5pvShYg/dWoOgmXZRK98AJ1XkyLRnT+N
	520rNrW7bbf5XuQ7fVz5xwSgnr+jTI7tvsTOy9qBeTeyHL3mcY2JW2ryNZ6HPnVY5F2hLZlJyDx
	Ouz+MSGSt+lNDMFdBuw+iH1ZwNLrevtZNJQMjjBOZPOI6puiitpFQLYOruStYZdfDM9LLcTDarz
	cg5UUNRJZCt6flJ8DwDdflJWEVqppuKM48jz5n9C1irlqPJy3/yI9ZmsmhIWOV0O8kd0pph3pFO
	aFnpGkB0uEj5DYDFVtH1Ox6JUVCh0hTKlPycnFC4cF2R01B81Gi0hvjyZ82ZiJYdNbaeTVB+MLF
	tCJKdjaTIznz3gfVmKi09cAY3/KUv8/bLeHN
X-Received: by 2002:a05:687c:41db:10b0:4cd:bcc8:97af with SMTP id 586e51a60fabf-4cdbcc8981emr17696269fac.7.1796328598624;
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Thu,  3 Dec 2026 14:09:47 -0600
Message-ID: <20261203200948.1595470-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466b..87035745b6720 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

