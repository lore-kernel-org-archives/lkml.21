Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944497;
	b=KM6s6K81VA8bxi6820NvHw1xZwnoFbR+9Ujm9U2/HxvCnKuDUu9tUCQ9LD9xo7ilyrvB
	 K6j3C0HySYk4xomYkg/2WAj+lx/zdcjowY8UB65MedSWsYwIVtg08p3x77+3aBLYSXRi5
	 rqCgnwIHi3tDNr7pfRhH2lJo3gyvd0dicj73lwzyVARFgi4DflivtM3mObux7hK3npjSv
	 9aC/4I3vy8kBAwJEyAzRPw5bYDLHh4oxPQu44fr3fLnllANbgzlfbKHNUsp+D7iuwuyob
	 YmY551sslIVuYSkDKZ2Z6EXaKQs8Achid/1vX1zZC2v5/GrJColSf05vUuM2SXW4nJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944497;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
	b=2zZ/2lA0D6W6UIA3VishGutHZnGyZim/x6eyVperaTLkf0vpTO4COpxOBfZCVJbAdr5y
	 x09GXZw/FAA23FY+XKDxFpHxGdr885m368xEfqE+2kDzzzZzTQcsX5VLYK7MqaWqFLfx6
	 hxp3M+OuOXwwW2ZsSMEVZ8+zi40PAbZjhhPnlEINKuD+vOgOOtONiHUcO8x+rQYv3T4OT
	 41yCmpAK0DGSyOLAu3kyLuNR0d3KgMMi0mfIX+dYWqDY+bwXVpTI59K3pu4W/eZ87saa7
	 dI89R7kyEIGlNigJ3J9p6L1s0hIap8Cuax9c2G+GzB/lOqJwq4XWmw9rJY92NVojncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39348606A6B3
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39348606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5577581f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
        b=Amk6Kk2SAbIyjQIBDY51V6iOvSUtBFRnoBxCFhkY+YAgWfQamcs+u3SGzTLB9E0z+k
         jzbcqbEZhHHZ5tjPwzQgcHPkANvJIcRc38qHu3Px6eSrsZzbB32sA8z+eRX5IWvW6ylN
         pMGc4eBU4t2iBs38FaPFPJA1v2t9411S6pMrzCEm96rWOJaosXchbzabGgUb06Cm48CK
         +K5LUU4JhQHc7IzqgWA4bUFt0hIVRVcDYps6+8DFdDWOOds4Z7i/URxXbH9+1cQ8IIVr
         GkzB+Xgm9GvFTR4eMypcvYNXdp5eFFdbvnMdXqrNnAfGgKcr1hNm/t32CQ/490KFTJxg
         Defg==
X-Forwarded-Encrypted: i=1; AL+hErE2AHca4I/vxfWKh9XZw+Wf/TwlJMkRBzqgURpMgqMiawPK3M5ubrkCLy9yyrtECxPnFgCr/8TIybcgxMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PChkU4Poua4tOnVPGVEU34RRt1YBXdrHxn7NUdq5bavUSpdbC
	Xp+0V6fMiyLvZbml8w2+UqPhhmXy9Ys4POJad7V7ad149h9Hs8m7l7lL
X-Gm-Gg: AZFdTZcAKApBEzlWkoObEox0AMZ6htg8xdTkKNPqAV3yYW7FYyVvvJM+Vuqkg/0/xoG
	6QZOLdZNKrCZKCJWJAcRLdvzZmZN3y1VDfCL8SkKwKVPcGare+1J5H/PyCGcBVSLWcnSpig9lYD
	Ow1U81N8m/V00Phh4/F8bBdqpABu1AbRd6jhET/MJkJLFjdX7OPDy2x4fasB2A6u43mYJw76SUo
	vWq8MslLHX6VYCrAP51Neuhyfww8w6J55DygeXS0uwEoD0jL4FKn0M79T6QBUgNpFDkQ962BlXz
	4K/3fryEVun93d68lJUxerQLl0AsKp1UzJEajYpvoUDyuw2eaHkSBTYnyjJ5/xnD1a7PJIVv9xs
	kAYVekFlpHptZiFjdahrk0a+pfRFLzFqbcSXJqFI0t3vInLDUwgwhI+3ixhKiOmFffivB/mjvjZ
	k7RIZ+jBxfKk+bXvkY2XqNuiGJPlwrnQAO8H3yyGMuStGNfkdVgHueNax/f63HfEmhjcpkopq8/
	nQ+ouxEzRUkeljIEzEAC+CpkIDODrEjfdSMjQU8Aq4HXZDgym8KY22l45+M/NTf3AM20QiVob7/
	6kHrFr5CxVrMdnJ3WUL3sEnAXq3o7dRdRLb+AUwPVczzGrs2FtGoJGQxRA3TKOn6QcWzIvJYl/e
	RKd1y7fWqTGaSO12jfJ5Xyuyv
X-Received: by 2002:a5d:5d88:0:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4b4510c553amr43477228f8f.11.1795944495403;
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 29 Nov 2026 09:28:06 +0000
Message-ID: <20261129092810.146043-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 52e106d931db..72bfcf77afcb 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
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

