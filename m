Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511877;
	b=S7sm8WZ4IwU5w/iE5S0fM/AlFUtoW88MvVRhPGxovHwhI35R/NOhvv8ASYH1+YBYhiM7
	 MtfqpKegAhtNbX0uDLt4vUDx7sc3jveVcGLhAwy+HOiCJiM2OJwh5XxGwfGG6ZGSPqSiB
	 R/hXxa8/wRGnkXEVkCGRk3zQ7A29+PYHvABObaf9WwG0FgfoNuYl0cAps8uHPJi5ca6z1
	 7KVGkUDaJj9DuG1hWYW9XeeQ/v+YZCCMIPjCaYL/FFGPpmV36Wujd+TzbK+n9OOQOrekA
	 39dxZG3Tqjos8BkeivmmVjAjiRzXcuIqy3RTQy3kTdB7X9dz/CGvsBgoZHKVP4X9twg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
	b=k2zzWheRimLIAcpx1jo+NnEB+4n4j1KX7yd8hv35Lt6lf1wB+rSWn4l31keaTOXIP46z
	 dZKnMY8e8gejb9c+BrjEQHS5OY3hhGjK3lCVkdDchpruRQaPNAFa4cPxBNcCzhnwvAory
	 m4QkRLjXZ+3tCUAqtBDPLVs99TlSAwvpvijpZ7xQX0cBTPZrXigVRPCvQcab5sVKF7kRe
	 UMbOxTfJrn1jjlz6dxwNYnkKCPB6Fg4gUFxPm4FROEYo1gpQ0gyRbwIZ+VyxeRxLWqY9a
	 S8iBFX/l7b8NcrLdVOM41Kj6Lz0VemAz4WJvhAjJAnC0y3DyGObi9Q7hc0IyOjqlAMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGQSUx74;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10030606A693
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10030606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGQSUx74
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so411618f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511875; x=1798116675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=yGQSUx74LfJN0JoV3P8m6wa1sEKcu7qSIzEWhIFlHzCv0J0E7PVn17vs1Ef1wqikNX
         cao11aF3Qrwkp6SIaM4VF0HkCP+OSbc9cnQHuCn5ijDUCqNRq0xYzczNI0HXtteCwfjK
         wBEGUajOtr3RaignZ0tbnGFyvDX1v6L/70nY9V+dslJtTKB7SnY8FlxxNEGuWJFeVsa6
         aNBm1dfNQDJYVazsO5xLV+MrR3Iu8BZUhh3QYSBRXQ0YYm7cqRqwYWkDKjfQJs9Qg5hk
         aFLzw2gMMgFTnh1sv2DwYOtJjFbgO5/Md/k2Rrk4EzFQD5YqY2+aljM5wU3T/xpPgsV+
         8w8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511875; x=1798116675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=GmU2fefIKIRV5q0AMkVNtZR4tVeFvGPwN1hNVD5UFE/vA5ChwkvB79nEjGdT8XG3xS
         0/HKXSbnAg/RSa4eD+Ofdd3Rrf4t6t/ffq++FmBub5lZtw2D16FY60UoZgd/5qbR9oXI
         icxrBYyluObYWOYnlJ6HtIopUEWwD4KDGH8SBeSFENFZoiLsQdjmnUbkT1wKvGM5nR/8
         c/ILP1lR2xwaqP58VPgd3vEYVxG2pOo4pKpZ/dja+9W2lfQ+HsfSubyG5MXUyixkf0Dh
         zn+ITLh0sqhV2dDbCw4ZVGgCuXCS+xA/uISkvCjhkfnAxrcDt7iM2Ims6CV76bKWxQLo
         E50w==
X-Forwarded-Encrypted: i=1; AL+hErGA8nQDTIJDSGM7QnDk6r11Id6kbPSBiFKVCUEaAK3NryMH7j4tgpahHNejL3jXvWxQZ5NafcWoBEsdZl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfc5my2x0RTc5C6lce/qWtk7GgLxAhYkUcDgLmUo24sB1VlOTH
	NMxmxi/elQdK2pgbThUJKRsX3mBGidmviBCqOqLEVr2yTLxIjQkdyBlo
X-Gm-Gg: AZFdTZenJYKZd1yBL/xm9bt3zmL3CE7yhWv9PGsD3PJOlZzFKLv4ofdQxl2a+6ZF4o3
	Ilg8gBlfPBQwQ3vZWc5xIV+aTTYkkuDp8QuPfZcCMQINISQhERNi1uHNdItwq0fq5bAPpA1zD2w
	sx4CQg2HUU/C9rBK/ytp19uJaEJ2eVBKdqqoBHAsZ026H2VPg2yWN9uGv+enwSYzSTgjvAJqh8G
	euEurivM3dreP+Vcu3NYxJFrZNY8EX23CPSGnacmSJdhp5XLAo5szO8WvcQpHW2lwhIwJChMhkT
	DINzDI4ukVSuxbx2QJftkMvyr9YrA1iLkw/whA6gIMO5df/M7G2c2FCxfzYUgG3SZWF6ijTlfkj
	R1uUkxgRGbqFmJFiITgo8KRZzllL/1HKP6lwb9O9xXVNFFe926tylblEl4rmRX9d9As2cn6lgT5
	YDYyWSjsfI+h0SMgDdTerUnJyK+vn73JSvFvH2XlDn2eve2ADpzy39xetoLwzklOaG6qfkUvWac
	B48bIFVfcZ8pV1TueUzj8L2cEHEbjcXvqH7cggf6pMPk17Mrb6aA7tP9LlJKPgJOhHUtny7Na3F
	IkociP27/cjAUmGZOfrGSUO3a1I/Fpqyn8bwQmwViPDxOv4m+lKKq9EDJtJryPqzTNqCVWLEhd6
	BLQzgCsbNcRbEYgYnfwSysID1uDJJ6t7Xghuv3wjloocsoF8z2dYIXUGxNfBiPzaxEN3dMuEywV
	DDwbDmftL+oFaghV7QKjltaHPAbX0x6mTG
X-Received: by 2002:a05:6000:29c2:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4ec1dc6a044mr2561089f8f.47.1797511875382;
        Thu, 17 Dec 2026 04:51:15 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:14 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 14/19] ARM: dts: imx6ul: Identify the VAR-SOM-6UL Broadcom Wi-Fi option
Date: Thu, 17 Dec 2026 13:50:10 +0100
Message-ID: <edae9e1f792166f031ace2959d513bac5d689aea.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Give the Broadcom include a distinct name so boards can select
their SDIO module. Allow the host to maintain power to the
Broadcom module during suspend.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the Broadcom Wi-Fi changes out of the storage patch and update
   both existing users alongside the rename.

v4->v5:
 - Rename the existing Broadcom file, update both users and add
   keep-power-in-suspend.

v2->v3:
 - Share the Broadcom Wi-Fi description between both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts      | 2 +-
 .../{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} | 1 +
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts     | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)
 rename arch/arm/boot/dts/nxp/imx/{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} (98%)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 7288122c26da..caac6c58e2ad 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
similarity index 98%
rename from arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
rename to arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
index 6d16ff7909da..36db8b87e806 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
@@ -64,6 +64,7 @@ &usdhc1 {
 	pinctrl-2 = <&pinctrl_usdhc1_200mhz>, <&pinctrl_32k_clk>;
 	no-1-8-v;
 	non-removable;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	vmmc-supply = <&reg_sd1_vmmc>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 62ff3a50951f..22a3232074ef 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
-- 
2.47.3

