Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=gNi4Ywj32+XBu/TzvMF7wxNFRAa/Zre4Aq7ssVqTtpFmytSZoFyEqOWzRr3xG88LdGsB
	 CjwfjKEgzBCA1Qclyitrfe8DsAerad2ReW89oh+6R+J5gpJJZkmuiLZjXOQ7rRyqtG4l3
	 gRa+Sun5qpeilvMnSLXNtoj53AWRiU/Z+my3Iq7nDJEmOJz+QUKX4tkMa6pZ1/hd7eDXh
	 ZXBZ6XEk6H8TvOgBwQkW2wrx6Eql3cSiGPmOSUYBHTcCsDR9zMAhNCWnaXax/d8AM9fZB
	 R6PDkGT9xPMXRg/W2Zd4V0G8QB1d8TFXppceshwCw4Zh/SdeWHKfVyOw5j1f+hX9QdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=5GIfyY96y3ykXMvQaJkLoOSckTVnM1+Jm4063wh6cr8TOSn1DcSRqCiAwiMaqwZfv1X9
	 XfhKq0WfkoRwApV9+lO7WhWW9l6aZou99kK3PYy5W5sSFb7ampVdiAR0Gq41AkQxlLtHO
	 vWqCIUn0jD92Zl6ceSEqAeZ3LDkJ/T0MTvLWqqkiWFDCYDXZg9B+oDVCW9JeVi3C2urqq
	 5EB6iPQGgLmSh3Jxbh0gjxoLVBCir1FAcg9Dmy/jg7B6Q7/CN0TK2Q5BIzMKqU9p6gNC2
	 hZIQeOkdiB5Wbg5Ur7bPmzTgsyPoGYFCMu7BL/ItSpDLX7GxutprVJVq9VdGQMsrJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E43606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso5176673eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=DMY8xOhQY1AnztBtLBzU4t92Jit2qSnNBCMPsmRxB3qjiYuK6wKdtICIxu0GmAkTlu
         +YZmAbbTOtDWHTULe8wwF/TjZJ3tukzQSRc1YhuQACYPbWiDIzgloikK2IJmaZABhSvt
         ih2ppGzUg2FVBm8+mXOc7f6cBUXu/LGV8PTxjApoeJdOlXjfUr7Kt4p2F8utdE+KxIjF
         HqNX/q6HMx/Igh4AVRew+6FnpBvUK/oVpplzWtKwlE3OaFch/ezVS/ILXtcFI1Rw1q7f
         EP54BqhIv1id9DbB69My3eO4fShow2Wb79CQErajcZYzh97NDObhvQT89Fpg5H5YN+Bk
         NwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=wHJTfjbNCIRi7r1ZDbaV6toAvds5MQYBLQLisORUNzZS9h0ICUzrZ74+PqNWd4UzRP
         X7kGP/INwGUPOu0d02vbslyVKN+A/ORq3e/tdckJgKqTkGmwNn31rl+6dZG2oflubYrI
         aXq/V75dhhZF9xiDtktLGEicpQdvnUZKHzLZpbi9eHrltJpiYpYhHiqgPHpTt9WdkkMP
         ifusA3idYo21LCPDYJo01g+oL4MHQ3pBPLntCt3anfytr7KUgJpX5Roz10qJhFkiYVLD
         z1m3L8szCZ65USq5Vc00aNQkqD5jxBR6XZt++DJQkkjN2N/mxHBKqqNPp6ucYgnYt5tv
         Awyw==
X-Forwarded-Encrypted: i=1; AL+hErG9UHteNRxLe7k5msh/qpU3QX/2UAuDpjpXClV/VQzDGo4gWuMagvIAjDcv4+8rzQ6HMYGBhJnrW7rRZ8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1dPc9jLLqNgvjWISx54ljzAmkqBZmhItRWf1aBY957NcvPGp5
	M8dZ4coWFvQHe5z1J0wudhDyPZPZfbdPtnT/jAAbav7LsFH4bMnnDDBP
X-Gm-Gg: AZFdTZeDe6t9NsuYHsjuv5qaJNvUpKBEhVA3dbeLraFTaPxgkXFsr7dvPEAzjUVcul2
	SAKpO+4fHUduIoDxH0yzSoB7nqznCKtmodSUahp7afNR8N5sy3/ORbnd7THSjjuQzL6wyw1sGM6
	7Q80RR7vWrMRybcsncjc95YatB0AojM04Cjp2L6KM89Xc0WbooFAXypTD/565RhwpHlE+p/3Pse
	Uv2sZIO8Q/Tk8bpx4JGaUrNUSXfZpe+wCA8zInKtwS4hJr/0Hagvvmjt84v5+fw5xFoBJollR1O
	S3P9tkNymBkV1KpcMVD/WOgjxt/yxoKIQ2pZLyuCmdB46Tban8je1EZd946RqOIDC7ofA+RhYL7
	cKB0oof8eG4GNd4rrYfIuxwJGVtCQomilSfzjiaEkbUviwbKdsBqcH530e/AZNr39qtH5c/I8BL
	Zk/CCk0R90rEBgAztBTukTZEPdJfqkoNaFVkZ45AkKIb/mLsnxkv1sZK6fUm3KALpfmrZiUzNv7
	ci/en51douBnttzjf9JYwbMdOk5j0MyVtaiqvBLZJq9kZ3vUxV5qY8vP97yrmeax+O567pj/JSH
	aKXe6vHWHKC/mKVtS3jvSfmJYFD9VR1WYmrjyprEeImMDvdZqlH2FUPsindvYRRDOoUX/2f/Wdl
	+aYgBVjm7do+aAuWuBxPWp2sCIXLNm5yzg1oj/4NaTfw7er3V9PGcZVkWib7kfFRaeonxHWYSCD
	oI4P9jTuP8YCk=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0

