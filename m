Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944500;
	b=gWoJmJJvIU+WUU78hUd17DUOSkXLA3uG4jHodB8URkuWdofxv/pkORLBSCHFjtlLtdCJ
	 aoT/En884N40GrYQnrLc0n+3hy5HRIcSqe7KNHulv+WXleWf8/QM/bPkJtcNMaPunJnXv
	 4CMErRNhF53n+HxSo4VhywCN/gdZHl3blMyFLx2AFvCSlMiIxVwRMvNoWnGcyOF2ruRTd
	 nDLrde9XuWMYX9axqy2zZZbTJcP3bOkC6ofck8AFxEqcluVIHuCleKNUbPQekpggOtwhC
	 yEoeqxfUZAgaVB8plv1xWGbz0KGa/FzA7MRz7ZR+Ygb9uWAsUfIZ/+Pzu7G0G6cZK8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944500;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TyO9YTky0Saexf45ZCVHLqcGFDw33dibBGDMnFRcf40=;
	b=1IH9Qkj6wc1xf355ML1z5H4mrGEk/Dt0M1k9sisDXcAM3o+XIjDzaL/W87IWm0Ioatym
	 OeO1CW+vfTy2IWNyHb08Uui7y8SQhOGo+6KJo3B5eTqklvtAzPnGJdcmZXB0wKo9ELR3h
	 P5htzVBp6+nXcN4xvawa0p3uDAwdTqF5VxXl/mfCqglsMIK8Gr+yfeKzPVYPgEuV+3gf8
	 EwZqwa8+dscjKYKAaNs0jxsHxJ/VXuiagMoIbBpCP/u0xVUvU5O+lN3zhB8xXhM1vmPpR
	 /LhfbmO0zd584BFs6JxA3Fb/UseW+QCLys3Ju9fA1ng6fbqJcTgOWIvKZxC7StJeM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DF360A3806
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DF360A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso146524f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:28:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944498; x=1796549298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TyO9YTky0Saexf45ZCVHLqcGFDw33dibBGDMnFRcf40=;
        b=hnxbGfsD0RiATuCIPimr25i3VZvh9/1NW9HJ6pV8AeBRtZlOuas0iNakW3sAW0oYXh
         UG4xPNfHjITG5G8pfpO5J1YcGEEcuEe9GZYiTE/ffjXWm4uPg2Xfi2bg5SeUZBEOKg/6
         sX9ne1ukoaRenypZWQFM4+saWO1eEWTdmZ4I6KBeXHklkqE3ICjyvsAtsu01w1nBpb6O
         cPK5sBawds8UpRv7FeOFITHiNg1Z4GCLyQTzDapCQCiuNUenQPCee1v7+dGmnCvulMzb
         baZ2elxYAfhYwlzlNy+3FfvfrUxpHOfId6Bpv0TcxY5eVwWvxOnGkTz588D+V3pII9uM
         DdwA==
X-Forwarded-Encrypted: i=1; AL+hErF76iHOrqe2OGRTkT0nYi7h3A8mJyrHoA0qTLfAK+mz6m5gOGeDWNt9oXRxbJM5xjMAbmbtIVQyP/3/4Xg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OuHzk4ykXR6iRjYdHse390Cc6U3O/6RVZOXTqGxnaUcmPuFos
	Fqrgvj5AV+etkKXZyad2sU9lGBCu2652GrOiKsJQgjhRjbD3hIcPNuNa
X-Gm-Gg: AZFdTZe7jsMX8pxVd1d3gpRi2+uah+UJoOZsEhKZkj9Bh6rqWJmIZmxZj1xODXG7cqd
	tsE/tyWb/uqYqRQf8U2WeDsFNfjA2A0IUvHh6QSNlM9MO2lTJbBGf7ZRvZQ1iX2Xyw6w5vObcDv
	iC3drU/eBVmEbGYF3rpP5ihY8A62v3VnVdx4ypJKI+lZbm4ayB6fjvZ455e0/PLI/7Jp2rUteLB
	M/bY4d9tiMWzRSSCGmV2nBJfSvKnxXSeGe6v0x7jMOTls1JvCt7jJccAU+NgWonWUEn4N/rARtJ
	fcE7XfP62BfBSXtZwBRcsdu5GdEykGu61Jv64q5fx7US5slyQ2LTjXIW6tZtCoJHoXSVUL1IwYZ
	TvFhyc40zpbcr4ks0Hc1WblOs64HvqlXcdc5qy2QAylfP+Znti4+vzGzDJOUHG5FftdqtLzaz9K
	Uu6pHAY5nsMdkQdV3gZWv6NoUTr0oDtlPaaS7OqK60D8Gt6Bz3aY9MN5MKYddet8Xb7GXK7ttGZ
	tt7mydAT+yfvNVnANANBZ5N4CA5izwnCDIMnJ7QTF3bRDjkvB0oows+cE2lrg/LAVvJ79A9XOff
	z58nLE0nBvnW/gdw3KRlb0Q9uBbTZ1pIIMBS3pJsfifyXHUbAFCU+Nck7s1SXsXDu5Jn6DqJnzP
	866W07L1Wly3d5ryQWVBuFIduPIN4CtuEjwmQlpoy16qZEA==
X-Received: by 2002:a05:6000:2c13:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4abb86ed79amr56734059f8f.43.1795944498511;
        Sun, 29 Nov 2026 01:28:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:18 -0800 (PST)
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
Subject: [PATCH 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 29 Nov 2026 09:28:10 +0000
Message-ID: <20261129092810.146043-10-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 72bfcf77afcb..46e5f380a272 100644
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
 			clocks = <&clkc_periphs CLKID_SYS_USB>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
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

