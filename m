Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161117;
	b=oQCddpDbJysgpOWzCY3y7ur2ptgFlTw1L2szCv0n1+hnBqyM77iGV9EVMTClgaHO16X3
	 b5GMykp2cPYuZ9pDe4bMUlBboSSsxOsQWWKDjrmTLQKOKKkTS6t5t+5O9mUhXePP7t8zQ
	 N/fUXCecaJ8kxQukiLaKuGDdzwiy+DnCva2G3RusL3ZFpxRMk4euOZbeVFXx7tuzBk6XC
	 AwQivJOs0C9i9VJE+EnYNGUR8Bt7ZgSiNEPAWwr6Ls1If2qVRYcurmu6rIS4HMSWZvh9i
	 MCBGB3gQBaXujQSC3ngF571uKfHuOnz9HWq16HQt5VNd2HN1tACUPUrNSJVJGPHoGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161117;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
	b=u/CdY6Fm/YJitpbBbC88XkrfapfR2leel3SPBirNeGAo9JRvFtLxftwhIGrjPi6YHL6w
	 Rsi+ffNu4o+MtEypUbQGNMGgABnh64bs1IxEzXZEANzl+F0E52tdMPw+kTyXNevUJPq4L
	 6Xky5iDBMrHFH/pNsNaOeWn950Qh4/CgEaxg521vJ6+Xdt3lo0Yj6V6nhhs5ZVejShpXw
	 PlsqZQrqoZiD4J8nc761ceVheRHIx7K6wkoBcAGgyV7jCWyGuh/szSiRMtXE8pCcveaJP
	 dfzfkObZwlDW+ai2zCUDanU3ntJHzHPjTCU7Iw6l6vSHMuunW86/W6lXuy6nlpOGblg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EECD60A260A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EECD60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so3826125e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=SIXvKNUO3kEAsw0NDJ4m8yw1+tExOECYP3kywndNEUtHnP+BwZvbodFWsxWfnt7QTF
         yNEP6P7IPBuAKG5iRNgPE16Jg6k3wx1No2VKBqjY28s8XAw6RnFg+mlhQr2x4aNlQNQw
         OGhGAU18ntm5eYnQr1a5JZ4yUNscOZK6vunq29L9vruEgByGOxvcangGaL0Hk/tvRFg5
         IOjofjIGKvXJV79nQE237/K95asC4hAY5Grdy2NoRYnCvYSabrkSxisIai9AYllbnNH1
         sGAEUYAdkYZOnQCpi2+aZWKhGGOlllQNs4tKsuhuXCGCSz05cTYT/zNmniYcqD4+XtyG
         xirA==
X-Forwarded-Encrypted: i=1; AL+hErHu69elHulAawcaiwKQ0KwS9t2tvYvwRfIKLUUHe9HrQMwbUGiPJtmk823igv/bYxp+B09mCBsKkad3pUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOpX0rtrvXL//RDhvb5HFAEpPnrzkHZxWyQL9Lp5GGS7527aW7
	twULGLo8C0IdBjhvDcNQZzZbuXUoWocgCnA1Pog8NX5My1XXPcu1rjJs
X-Gm-Gg: AZFdTZfcWfJ2Jj7KxLjbcG2+ACAAGbqscSzQpHntHfIpoGA5IHH9WA7ies6nOcDpbvA
	MMTgkaeOD7zueGVxvhRJMNTbC0OG2EzcOxUFFBgppFNSMBiN+a17AZFi86HlDfr8/TIw1/ANXCL
	atA/fgr4LbuE8EtvlDglrEOh2Vv4qmfcyUgS4Wkf/9JAhyIFxZIoIy11nmWKSMD6F1A9rQnl2tD
	c19YTwrtLPuzW0rSR8725Onc40K+ROZMaM8JQteTcmL9J2YGbY22Ly7bTcIcZfEoyN+CF6TDAWD
	I/osQbdPzoZRNeH/Ua9m8ZY/V3EAEud/ce9DP/1ED0tRVykZBYNvt7rtnekVfBVIvi36/if8C8j
	UTOouEPAsveFdHX3M9L48bZwc1LvjRZp51o2hCELHqXh6FkTGo5KkZ9YjbcnTlCnI2f6BXg2Shs
	xUWvx+c+pqJVP/pmGp6Wz5xAx/+Mwp8DABf85wByL3EgX6W90HG2vD591U7Brm0doIpANVkdDq/
	+G5cp7kTEx/r1hUNrMoDkbUOAb++PAPr7aJoacbFBeAs6BIchGjtnz631GoFgApfLdfA9mvPOt8
	43oBggY3EzsFcoqHXfOGtKBwPFehQ/RErShyDKzAh6veB28CuDycuJiUEUPiYmssC10l14wiA6U
	Am6K4gks5mJHw/F70lh3+HeF2
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

