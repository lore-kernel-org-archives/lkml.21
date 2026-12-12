Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071469;
	b=VIig8c4/NSIl9gXaSbE6+cXh/R6yOU2mAdFPgvDnJpQSJm/dQRf25SMqYwpsdJUE5FNd
	 px5myGhZUQgbrmsG0rv1NXkHNqE2N0ctmBzBnQ0osCTUlc9Hz1nsoHY/Mf6Js7/pYQckB
	 2gXW3Zg9t1S9hhtHDtefRhbx1dw/P1hRf8dMrd/NCLpHoJqfQmMI3vSVd/mCG1rLFg5zR
	 GOqG9Ru7t6Bd5sWySxtlGmREwLDJuxNK9oS/4x6zje9BDhQipCmcIqX0JsTx0ABKIQv4n
	 Cxqg7s6pfgi3ZBHC4JfooJXFJurs+2Ez3F+uH/JU9gwnp358RhLKtFziWQxUYhDqSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071469;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
	b=SAHbzUldopaFatOAKOVgWLQ2dz34m7mZf0aX9JXkdkfEGltGz5FGSA8zm4+oG5qPQP4J
	 Q1P0ti1b5uucC4KTA2NPKq4KOqWzvD4HMLGJkTp2DNLokzG2OCKC5qhE17n3SHyZTUITF
	 RV0bMir9TsxnnaelGI60Blhy0SdDI4C74xF1NJpeTaVjaaO7dXYMN79vShKaRSoP1OmaZ
	 a47+Ho83JG7eaMjMJhsY6GgJfbbGQX2LYtmH3w9u5rE7x0WXPKeAiI4VhI8+xRc04qXTv
	 cgjjkxr/r4qSk+lpvWW6COmYnHgzD380stje8CXLrfzCm3xFcOgBesGjGLgPK6DlJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ED360A3815
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29ED360A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1922175e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071468; x=1797676268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
        b=HRgA1v9PU9C29gGCpqJBc79O5KzzQsnTvP7tFfbrRG5XFCVuHLSHjYkiRZdhGC4v1Y
         Af/VpSPjRR9Q1v0A1gcKQrYDHypO/sSdW6h2EETXzwG+oCXybMCrE3QkzOPb+bnggB1P
         EZ5FtJc9Bv9g20EnKepGfvyU3dmxt9QLmrkEMmwEEGAAFRyTWEy3p4GEAnfnhj2+f6kp
         s+8QiwKVdPqzNqrlgweMqOQfHtysGYl3c/CIip33YPVwvoqaQhuCKX1PnOaUbYNECmPY
         IU3hZzdqHyjj7BwtJJ8ApMHIOHo7T3jboxCdjYx7X/B2yFxgPiDYBaPcp+QKlGydVzlQ
         SUhQ==
X-Forwarded-Encrypted: i=1; AL+hErFEWNyhmZDlcoL12l8x/MMdRh+5AagtshMx5eR+MUa4XS5cFmPRjrg8jMrn3oKZGzdKN54+4uDO5+A4drQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8svwMPs/EGS6lrfwkYp9N8HDpfkrcYE+EFUFa76a0Ke9OZ7TjV
	9CRQ/m3+GWoNTedut7bIqSsoP9jk/vKlu1N2nkmoxBACV78TBrS5BDaa
X-Gm-Gg: AZFdTZd42a0eKKJxysIj518klBGp+9Mmh4mkoxBrfjIwOz7SxKYSH5cObOwcRrv211w
	UX0deOC24MYbgB4JQZ+2aNDMubP82Si8yK1CSSRJsRsC0itYTnTN6Ls70YiC2VRnaWTMlCxSYIt
	VEfqhTJmfxAUxudneKVaDYUP5haqGVkPfkLmVAGcem8Lc9jbggGFc3QUmyh4Qb4bFq1Sv3lQ3Lt
	pgulhhHpQVMWdovOhIo+84UtT23d2GGOlctDGzjI81PUpAccHE5VNT6UZh1zzX8lOrkbXHSmb6d
	VvaQpb7jK+7VwaspvrxYlOsCyLtFPRPKUptc88RGTM9kkLgfoi/Ky1qwTvaB54vXbSXZZsP/s4i
	3IAJn5Gy4g/tNfmpfSpqGZlKoUn20Rgwf/ZEDZ8Y7Yu9GmWYrWITGuNaapKhyQcTrqMQLWafeFU
	+WnTzK7JF0JRcELXHXM15Jq6KFFBRJUgaXT2d7hCpcAv3ZvySbhQkgEfkG1OdhppfiUvFICUw9q
	dP8Aa3uukw4QOh9hZafXWnYlreblvpt036CzS/FyxFIypgy1pH+Y0CS+WuzuXoSqdKqVCrnQaMU
	wNzvkolcBOJ2OYMzEx9Hk8kkzhOl3gnAhJtDXjplKar1L3WGx2WQzvrYe0iK4fXBaWUIl/Y0C0Z
	xPu3VLOZrTq6hfjVxbpX2n85D
X-Received: by 2002:a05:600c:4e48:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc34d6cb30mr20829225e9.19.1797071467556;
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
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
Subject: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sat, 12 Dec 2026 10:30:55 +0000
Message-ID: <20261212103055.170862-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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
index 28c98ce13526..1d18db52fbd4 100644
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
 			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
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

