Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716458;
	b=dNgJESEZ4VaXaqoAUJnz0UICf8f21IgZEmutZ4TR7q98552KnzyYrRu1pRIMkKftz0YX
	 vKlXGPkyWIej0WKKWLwDi8Kc0AyfinHIbkHRcY/SIiUVGL9hYngSiRCZ2A+xVGcmDgtdL
	 LgRz3cx+sIg9G2DHVlpwnnNzXqq1il9uU3p7JzJr9izFOr06LYwnG2OHpmXR+2WLvByi/
	 5ntM6zO9VYOQp80aeL8o8frT6zoad/zlrrgM+mx5updzm9t/RsiA36t5Ue93MnLcIxLiZ
	 KhrutvfGwyRCeBsihAfHkQ9h+HHEmEB4aYCf8spb0SeiP9yDKxMscD8T0Mq51SlDhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=lwPwX1vfXHSPG89QBmitUAhTpmBCghuC7IsRWexy9zU=;
	b=w+SsAjfXiaBROZ5pVXizy01YHUbM5Eu8N01yXFbGruJl69CD8WAgSiFug9MJCe9zVZYL
	 OrRRMBjpyojQsyiaJvTb+ylENVXSYXB9bTnpY6Yxh4J5jruQCeAm9vt0OfJxb/yEr96xU
	 qiuFQpt9jLycSBUMt6ilPrmNXl3vSKyq3LVquKu28THXQrj/ZLTCErEbfwQorvK2Rrds/
	 3OmosWRYbOIsweCcMabYn6vn0MfbWx3V0XxBO/q2WHQyk/ZvVXiDe4Nik18ZxoiVXmy7B
	 FIIcacgWjXSJHlCBlVbl64yVxzSWqkyHJX5BDlyyRKWNGZ7NUspXPXstXKNvwMzxdaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=Ry12vOio;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E159606A33F;
	Tue,  8 Dec 2026 07:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E159606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=Ry12vOio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=lwPwX1vfXHSPG89QBmitUAhTpmBCghuC7IsRWexy9zU=; b=Ry12vOioQCBOjDxK7kZb6uTB+g
	/NqU2gOkz7U3yVGdAG3IlaEAasiZTaSCQpoxWgl+jBHa/36YWaU+dukpklFpedWT6Rg6cNYDCNrys
	IG9XCLiM4rszinQNLX1AbYOzVZcEyY3tboasZvxXdIUQ1+5LKlU/RpnLKcLw6e/CYtAR8pUQu/XSg
	qSm0W3sMm1OKWZNG7GShxHWHwuo0eCZZr1QM5tesi3nBidesUZfjYGaB013ZiH3ErOakqeSMz0Qxn
	M8sk10kTrY55CtO/dLplHL+5ArFLz/7UMLYgI6Hk5SKnJGIQfUIsKsxaWfMVKzjVZb5ISbG6KgrvL
	cIffXmvw==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xaq1c-0000000GtRY-3lSp;
	Tue, 08 Dec 2026 08:54:10 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Nathan Morrisson <nmorrisson@phytec.com>,
	Yannic Moog <y.moog@phytec.de>,
	Yashwanth Varakala <y.varakala@phytec.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 3/3] arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display glitches
Date: Tue,  8 Dec 2026 08:53:41 +0100
Message-Id: <20261208075341.1718159-4-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208075341.1718159-1-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The PH128800T006-ZHC01 panel randomly shows line glitches on this board.

The SN65DSI83 takes its LVDS clock from the DSI clock, so it runs at the
nominal pixel clock of the panel, and the LCDIF pixel clock is exactly
the same. With the pixel clock slightly below the LVDS clock, the
glitches are gone. Set the DSI burst clock to the nominal 434.4 MHz and
the pixel clock to 72.375 MHz, with video_pll1 at twice that rate, the
same as for the ETML1010G3DRA overlay.

Link: https://lore.kernel.org/all/20261127093953.3541816-1-andrej.picej@norik.com/
Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 ...phyboard-polis-peb-av-10-ph128800t006.dtso | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso
index fd819bd563b8..5e2fdffe45a5 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso
@@ -23,16 +23,54 @@ &bridge_out {
 };
 
 &lcdif {
+	/*
+	 * Set the initial pixel clock, so that video_pll1 is not changed to
+	 * reach the 24 MHz default.
+	 */
+	assigned-clocks = <&clk IMX8MM_VIDEO_PLL1>,
+			  <&clk IMX8MM_CLK_LCDIF_PIXEL>,
+			  <&clk IMX8MM_CLK_DISP_AXI>,
+			  <&clk IMX8MM_CLK_DISP_APB>;
+	assigned-clock-parents = <0>,
+				 <&clk IMX8MM_VIDEO_PLL1_OUT>,
+				 <&clk IMX8MM_SYS_PLL2_1000M>,
+				 <&clk IMX8MM_SYS_PLL1_800M>;
+	assigned-clock-rates = <144750000>, <72375000>,
+			       <500000000>, <200000000>;
 	status = "okay";
 };
 
 &mipi_dsi {
+	/* Nominal 72.4 MHz pixel clock * 24 bpp / 4 lanes */
+	samsung,burst-clock-frequency = <434400000>;
 	status = "okay";
 };
 
 &panel {
 	compatible = "powertip,ph128800t006-zhc01";
 	status = "okay";
+
+	/*
+	 * The SN65DSI83 derives the LVDS clock from the DSI clock. With the
+	 * LCDIF pixel clock equal to that LVDS clock, the panel shows line
+	 * glitches after some display starts. Run the pixel clock slightly
+	 * below the nominal 72.4 MHz, while the DSI clock above stays at the
+	 * nominal rate.
+	 */
+	panel-timing {
+		clock-frequency = <72375000>;
+		hactive = <1280>;
+		vactive = <800>;
+		hfront-porch = <72>;
+		hback-porch = <86>;
+		hsync-len = <2>;
+		vfront-porch = <15>;
+		vback-porch = <21>;
+		vsync-len = <2>;
+		hsync-active = <1>;
+		vsync-active = <1>;
+		de-active = <1>;
+	};
 };
 
 &pwm4 {
-- 
2.34.1

