Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161122;
	b=pExrGrn8g42jf9jrX/Ndex75V7NLiRVqXpUz7OV0v/oM446B2CdRJWuBBmDgX8J1mBrE
	 D4ka5xn7aVqseq36vVSvR/Ck8Sp/n4dmoE/4tbNvaM3ipZdbnn/b9jvFm7xJBSIzpv+cj
	 R1FiuRSvdEOc6YaP3SnA6kXoSVyEumDvLyCB464wu9KI0X5D/HJQ99twDBCkWZQKRp3QN
	 plyVcTro0JNzCtctkwzYP9BQDR1KcT2Qvn/P/HcPl8VMvt1+hZb+9lxfzie8f9wzwqQg5
	 A2zu+wUPCBtN/pEA1cRD18nKMuZl/PJVrNNp5mWKBSN7JOOwirJKP/LYVQLUIS4jZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161122;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
	b=vdabXwd5lS4skCjZR4Rc3rCWOU7hAH28x0iVPxVOMWope0OIsfLKLb22CMaFdz7ZxtwZ
	 fIGGvOJVHR8giSE1yRl0+qyYivfqfpqGcmxdqHF0CiRL4BHTGeinXw7PURukdUb/Uqwlr
	 FNmItOFWQRET9HJgrXY21kVDryKYXJOaWfDcIkLrobw3YM35we+LegA5eSLyDPtUEj50r
	 pvcae6Rs3tMUZqZIpFZcNAZ7eGfSgBjKE4zpQV7nPuhVRZU2pCs9szAFfrMtJXIXHs26o
	 m9L/2k9OoEvJnC6lBARP2SbkV4zTu5bVRC5y+UTIJxWALvwDclhJyUpjk1rp8h0+OxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1498D60A3825
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1498D60A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so20517105e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=gTstWNMegKhzKVNBIyfuAUSgy9TM9665SNSgmSJOacjugO39K5tB+szErc9VQCfg62
         h5JdcHiKzWVdAvApgttPekzF9ZpZl/8FtkaAYfPald68jl+NJjtZUJsnL9HvGUFQgl2w
         edG1aGtLibzoOsrO8I1mJNp6wOO0NKLvQNGUcvpBwgcaXkOuIhFjGTl8ZnJlEjNlgM8Z
         MjZnOGUnVnkjdBjWzNS0tydXw2ksUm2/E7LWjQ5ztWWMUlBQ7dFT870QLrCAxGzHYGsr
         KMDzm7tf96/qFGqZ4BmGmP6rQ7toJCbceuKZC4j55NImcK9q4Zg9i6DFqSU3U64AB+Vg
         GTbQ==
X-Forwarded-Encrypted: i=1; AL+hErHoyepXw6ZzYScUwkwyVacaVNKgrW2YDs0vghEIJ17utUBVz5pFS1P7Igft5QWGxN3dqVP3jWH6OY6BDXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m/Qjk9lhKcRGKiOe25kR2EQinD9wilA+J9Qqx6niDscHD4VEJ
	gOu1dIhbStZe+tRalzfMOiFwUzyO0Yvv1KP6DeHd2xu+0FhDFrtU1SRq
X-Gm-Gg: AZFdTZexB8JP6QtMwYlOQWYrwLrQwyi4WK2ZYeSAuNyIxbOLRyqn4KoSiJWkbOrleHp
	VyIJiFOieFbi++VwquQXBoTyacYcfkiwbUBvmQyBvkEFRZUp20UAgcFWKeE+9zobz1LqjglqMxp
	brZA+3t7NsyHk4TaZkubv6SxXogFc7p62Mw+O15B76WxdlBZ0zhb67DHdsSne0t3AxXec8QFGvl
	AYOcQEFr7EhgL1lw/KsNc9U2acBTfXm9ftYxt7fEnXfXy6dU4AwulZukHwuGQ/xonE3zeaD6ssu
	ofZXGC8aI48ASCtHGJZY1bOWcToDQwgahWtgNcLJ8weti2cT9l247p6bzIAHD6Mr7/1yFfsSeq6
	TSvVdE/jXM7jm4YnS4lowpqapUfw76wafeDdj8HyaiUhlURaZ1M3vKsJ4tBATTN/khBc3mfdv0G
	uAQGLiVK0mfd0oxXHV0XArp0WVV/Nw7qD58R3TpgAgNb95Ut7gX5+zNkYbHXqtMprSlouzRJtR8
	XSCRt9+mfXvEbzDYPcID9/geAJIpHvow2w6ss6gT0+rCXzC5JRN+Ju5pXAFpYhBSzqyagXElOO9
	ETyYfVfHtHCoUAmQvKgM4c8TgcRuGYd4f3YUFxpfH3pi4i//AVl3m2Yg+U6FRQ/oxvrJFzJcaec
	EFkrjlLFqw/QeokoxFxhyigWq
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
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
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

