Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175625;
	b=S0KTNXDSdWjsYNvLh41Yrmh54qA6JUy6Q0/l31L64gl7M+nj6vG44lK0uxoefaLZHBDk
	 SmgZpm65T1/G5lnOZGV7E8vpYrhvg/Wp1fqlz6tirSxyAFgcH9TG3LZ3pKY79YE484UME
	 gZaFkQCgkQ6Dyawm+XP5VAa6WFzlCdlaNulv/Br/rjlGSa/UQlrnhCE8VmJj40YLXdkGU
	 Gk5TRqFzZJLhvDRxDJRUVYw5DntYA/XpP3zGdiipGt/+7qc1q074CKbg55PsBjYSjR8M3
	 Rm5uCP2GuFCi3IPrvvHUe22c0olGwaphQpESvvzN2Qto4mBQh4BLzxVHo0KzoCGRIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
	b=j9+ymyZO/+N4bcpQ8D6McfprF1kgY222zKJGzuVY0BFtan0qiYgQYaC0v0zRqSJe7Bhi
	 KW7dEva1ePvSCCw0dY9z178iFKRdput/z57yP7bkv0bk76ryHDq5cV7jSMyITdBmLCoYZ
	 dFzDr8G3heWqJ4TgAgTg/IJlzgowrVtkeMS5giGsLgW7gEdZJbPpZJyQ2107rb8oEQHEz
	 xqaMWilfO+zGhcj0dYk9mGLgj87Pxzq6e67aCCi3sv17hqDBcli1tg9HnBG5EG2DAIgSm
	 alq2HBP+Yr4OZ+hYFkfP3EBG/rsyD+k66yO5niaBY6jfsBsBpK6BSWD1c2r57d7H0eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L13sh4da;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E26A606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E26A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L13sh4da
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so4075551a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175624; x=1796780424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
        b=L13sh4da1zx3YB818Me+wHlgXGcXwsfOP4vAjPSVP4uED9aMh8USA+/GCRavSmYBCg
         iLVm3SUo/CGxc9A3JRJY2aGPhtgN0sEH9yJH1UariqqCdf1SfKn2z2PcxJjtmk3mQJkG
         I7EpQX9/UvcmhK2jv+v25w1qsge5cAZx+eyCbIcDqnwklbw0ZgzlX0s62G885IEptjk4
         R4kNEvnjFreB99/tW+bAT2YdKpOcokHQ0FVzVkgDk4+imMOIsuqBKaAghZKTChD7GOrx
         7BWm90sjap8cmr53i+7GyYePhi6sBoc1Tu+vGtU+WbF5mMibJM/T75wrWYyCapSu5LhZ
         Tzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175624; x=1796780424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
        b=x1v2P6PuBOnN2l2d6jQF7M+TGVtl603TdxH8MjLA/i3Bo0wvgt8Tz25MMIgIBT+psf
         xHfb9EvK4o8aFmxSjw7QkLgU+nD6z8ryrSKd6h8MKkhdBLVFGhrGSLDMYOLjS0ozHJCk
         2RVqx0GEyTqjThf8ebP8f6Yqb3xTsSFAHlcADIq2Ghha5QdQv0DyNxn4wUxveo3qHPSR
         SpB60/2AVYAMiCP1B4N3IuSRo0AD7++DbA55VVS3moTF6EOhsJgNlTS2ZWOHklU/MF53
         yZanbcNcs8nYEH6BZYGbqM2hyDjhpxViUP6DJjMS6B3dua6QINQVlceQ8w4E4TV8xNSw
         37mA==
X-Forwarded-Encrypted: i=1; AL+hErHH8y46PHoerVRuHoT+4iQcXtSy4mFL755qsUpwBzq8izavn0P5aAHb/YCw7N4RI2199IZAxAZs+KqKoBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ReYlgkLU12cjfhdKdkn8hsVulxnoUSF/Kq0zAzfObcex4tis1
	j8i9lZ4nEgFEJ1Dm25e4sR3hBZhZoAsijsyg1mI+kKPWLUKtrMkPU7P2
X-Gm-Gg: AZFdTZebo7tvyakJJLzpG6kudgPX5R4p30U090r8Nn2XQtziGiatH2Qc/O/cESjd8/d
	ygsuSofkT+vzTLd/BpKO2gyfLyYRrx5QVWmpOu4t1Mo82tMUN09c2Z094sF5PTMyUgD1on2NJuN
	zlhn+dKCecuDETqmg27pGi2lQXSQsfsnWA7UTL0NHyU79/GCI1nCGtWRIh8lK98WgwS0MfHPDHD
	x5NN8jkgBnoQfY826v7/tAHmjb7e8KBuu3rQr9XGSMnY1NvbgM004RiigLfR0FV7w3ymyFGqiBS
	RJ1iegnLeHmRUeMMa38+LC0IFWSk1HYLseMA/EsuftvqTidbx43osYlIEn2lSbqGdta23N54UR4
	GRlxRlfK5XR3KiAgztQhihqdypCttGZpI7mivKJTXHuJLB/GxdZAgDqSQE+EWEt+AGPgms8fX5H
	452aITcrQiMomGwoAJKN4/nw2JNvrNnyGK2yq6eRVEjiZJR8QOQSLhMLFytcbuMaJAlpizvJjKM
	EJ9uq5TguRyEX2fBLnQUlJdRU2o7f3E31V0WxjHFTU5Rmh8jS4Nmz7ek9Cx74HIU2ZyKFELISYv
	8LGWcp9Sju2kk4GH9AmcaHHOTjHmYm1uTLerR/ccw2S9eB7KQ8ZmITaGhybqb+lmzhX0NgpasSt
	XNPrIHACG6yzoYHwFIVnTXpNir3pXUeLUurvOd30=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr38906088a91.13.1796175624511;
        Tue, 01 Dec 2026 17:40:24 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:24 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 2/4] arm64: dts: nuvoton: ma35d1: add USB controllers and dual-port PHY node
Date: Wed,  2 Dec 2026 09:39:59 +0800
Message-ID: <20261202014001.424366-3-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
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

Add the USB subsystem nodes for the MA35D1 SoC and boards:

  - usb_phy: standalone PHY node with #phy-cells = <1>, covering both
    the OTG port (PHY0, index 0) and the host-only port (PHY1, index 1).
    Uses nuvoton,sys phandle and HUSBH0_GATE clock per the binding.

  - usb (DWC2 gadget, USB0): phys = <&usb_phy 0>, dr_mode = peripheral.
  - ehci0/ohci0 (USB0 host): phys = <&usb_phy 0>, companion pairing.
  - ehci1/ohci1 (USB1 host): phys = <&usb_phy 1>.

Board files (ma35d1-som-256m.dts, ma35d1-iot-512m.dts) add pinctrl for
VBUSVLD, PWREN and OVC signals and enable all USB nodes.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
---
 .../boot/dts/nuvoton/ma35d1-iot-512m.dts      | 36 ++++++++++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 36 ++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 65 +++++++++++++++++++
 3 files changed, 137 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 78534d613486a..b2f25de2ae445 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -97,6 +97,16 @@ pinctrl_uart14: uart14-pins {
 			power-source = <1>;
 		};
 	};
+
+	hsusb-grp {
+		pinctrl_hsusb: hsusb-pins {
+			nuvoton,pins = <5 15 1>, /* VBUSVLD */
+				       <11 12 9>, /* PWREN */
+				       <11 13 9>; /* OVC */
+			bias-disable;
+			power-source = <1>;
+		};
+	};
 };
 
 &uart0 {
@@ -151,3 +161,29 @@ eth_phy1: ethernet-phy@1 {
 		reg = <1>;
 	};
 };
+
+&usb_phy {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hsusb>;
+	status = "okay";
+};
+
+&usb {
+	status = "okay";
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc3..58349470bc641 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -100,6 +100,16 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	hsusb-grp {
+		pinctrl_hsusb: hsusb-pins {
+			nuvoton,pins = <5 15 1>, /* VBUSVLD */
+				       <11 12 9>, /* PWREN */
+				       <11 13 9>; /* OVC */
+			bias-disable;
+			power-source = <1>;
+		};
+	};
 };
 
 &uart0 {
@@ -153,3 +163,29 @@ eth_phy1: ethernet-phy@1 {
 		reg = <1>;
 	};
 };
+
+&usb_phy {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hsusb>;
+	status = "okay";
+};
+
+&usb {
+	status = "okay";
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5c..ede0d42d2d78e 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -76,6 +76,14 @@ IRQ_TYPE_LEVEL_LOW)>, /* Virtual */
 		interrupt-parent = <&gic>;
 	};
 
+	usb_phy: usb-phy {
+		compatible = "nuvoton,ma35d1-usb2-phy";
+		clocks = <&clk HUSBH0_GATE>;
+		nuvoton,sys = <&sys>;
+		#phy-cells = <1>;
+		status = "disabled";
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -431,5 +439,62 @@ mdio1: mdio {
 				#size-cells = <0>;
 			};
 		};
+
+		usb: usb@40200000 {
+			compatible = "snps,dwc2";
+			reg = <0x0 0x40200000 0x0 0x40000>;
+			interrupts = <GIC_SPI 32 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk USBD_GATE>;
+			clock-names = "otg";
+			phys = <&usb_phy 0>;
+			phy-names = "usb2-phy";
+			dr_mode = "peripheral";
+			g-np-tx-fifo-size = <16>;
+			g-rx-fifo-size = <0x100>;
+			g-tx-fifo-size = <256 256 64 64 64 32 32 32>;
+			status = "disabled";
+		};
+
+		ehci0: usb@40140000 {
+			compatible = "generic-ehci";
+			reg = <0x0 0x40140000 0x0 0x1000>;
+			interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH0_GATE>;
+			phys = <&usb_phy 0>;
+			phy-names = "usb";
+			companion = <&ohci0>;
+			status = "disabled";
+		};
+
+		ehci1: usb@401c0000 {
+			compatible = "generic-ehci";
+			reg = <0x0 0x401c0000 0x0 0x1000>;
+			interrupts = <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH1_GATE>;
+			phys = <&usb_phy 1>;
+			phy-names = "usb";
+			companion = <&ohci1>;
+			status = "disabled";
+		};
+
+		ohci0: usb@40150000 {
+			compatible = "generic-ohci";
+			reg = <0x0 0x40150000 0x0 0x1000>;
+			interrupts = <GIC_SPI 35 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH0_GATE>;
+			phys = <&usb_phy 0>;
+			phy-names = "usb";
+			status = "disabled";
+		};
+
+		ohci1: usb@401d0000 {
+			compatible = "generic-ohci";
+			reg = <0x0 0x401d0000 0x0 0x1000>;
+			interrupts = <GIC_SPI 36 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH1_GATE>;
+			phys = <&usb_phy 1>;
+			phy-names = "usb";
+			status = "disabled";
+		};
 	};
 };
-- 
2.43.0

