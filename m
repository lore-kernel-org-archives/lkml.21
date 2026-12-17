Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511881;
	b=3131vK6LO0oq7W4C0eCyN93nDTqMAHIX2PyK/cMKfBy1/3SeKoCCm5nZZZXoUdiRQs+2
	 W51xRcmUZuFRqx8xVno5WqGaB1VJ8v350CMGone5qSzfs0YMdZo/9BR90OohF72ItVMeJ
	 NBAYDg6vpFJ7gMjiSc2edSkQZGMC9iZyMr0b6tzoLvYqZNxBaFQvqi1K2U+NpB3rTy50i
	 hPjr7CBUHptYAuxPNiv2M2FqQKw+NOYtZsE0P1E6SG8hfRD+BqiXYE53iRlpeHK24NMjf
	 hl0j6sAxp54xLwsw3WCZ3udwfymke2s1Cl4brybcjoNd3BF4jSiyMVfTZjoQ4HF+BTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
	b=19x4ydvYZ3nOJDLUGDsVeFI5BZfFrUbHQR91XOiCqpa/G53pwKXxeeSNVzaksOJLPYti
	 Ojzw3GbXITwrsGBCLDqUD4yTYaiGwWebslIxasVul90gmYDKw1DvQXz+pvlLwDNFF4xWn
	 Y8a6c+RpgICkuXNAZRygBLoz1lf2zEEgzXVEoJ/lpHEM471u56EGOcYv7kdeF+pNJmlP8
	 gqPAu5KxFts6rlQEbJ5Ol57ti3vMBSpOIX62rVXEJzi3CmLC3yAR+Yb0udAiacarzx0lI
	 Oyo2DpdR3YmXZeC6v6R0xfPzqx3mD6tA27PMbuyqRzCaz1Uat0hXa+6P772fmbuSJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYUtEb7Y;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E53E606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E53E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYUtEb7Y
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so548402f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511879; x=1798116679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=UYUtEb7Yk+AFjHPpluwA2LkxHT1LOnghT7SZh1dGNqKOqLW4bBNiU64+7IaTXQSrSU
         SjhV8Hz0sl5KUWjlw32N8pHxsaMJy3jaUQa4RSS9hPjPH8WbCVz+vF40W57zgmC+aUkF
         7tKb83rG7sQNvPhPSqzaiBiFg9fKmSAJXg5Ki03+J5/pGiLMrdgP2CIuVdwJ9Bg+gBV2
         jylbDnBHTx1v8DJ17KUK81A5Lpx6+mQ34bd8Coi9nRv/iWHi9rxdAHn+vZqc73QMdgO0
         PEsw92uIJ8ZsyMwZimJmuIBL3K2bsZol9yVR9kxt2kedP0/n86NPNdohdIzO3OpmvIdW
         aOeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511879; x=1798116679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=S3Um8eHZB68tIDbFT7dG6Qm9sE16eWzJUH1LKe4DwbEjMJnorzzNKGEwEE7CHuWQa1
         yQb7zUFGH34GdS/CfjC9Cifqjxna+ir9Kh84k6O2FkQbqdStHQSv55S0j5th3sCuYa9k
         kaWX4aTsRwDPPF4aL1RucwHQH1nItuq4pTgsvXSKzZqTwlSv+6bEAu457v8MChjYI5DA
         iqpUciauTgPuW4liPxKbXzDjMMZSNYcoqshia9hESA9QKbxcI1pIen9kQO3eAV7ffe0x
         mzbn223BuxNPjeHlHCFg/M0KAlIMMGRAe4s4kgaL/uyJ6h2aAm7bKA/T5BEPmr9bmPkn
         oo3Q==
X-Forwarded-Encrypted: i=1; AL+hErEdcdx/gb/E1nN5+8VnMHDspdUUwkavYVT7IBtjP62DXhG3XwiJpxY7zxleCPvX2QNigI7uk3MjrW29gtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw5xB7JJK068STkknc/Tg5WECadOLwxM0YBkTJh3gQvqD+YK2R
	LkFxJN5eO7yJK5jJpzTTZEwABY6TQeG9l1pOgUhFRG0pWMBS7IgvkRV3
X-Gm-Gg: AZFdTZf5jMbve1riZ5iyep+95KXLNUn1TqxFEGtWqkoQ6xb3dCgOTaUDGgFztbbrF7y
	mp0jyZQO6/Im+d4bCY/B/GRs/c/yfJu4LjjBS3FJOvNpjzftauIZZ6X0NImOHQD7Jda/nlDsHPH
	qC3Cpmk9tVqVqK85ICVAtkD5wCAzklNUe8KVwDwtdamrkLj+xjoBaNrrw2/ld/AmkCmPEQ0AZXR
	hNmYB+7oWaPPIF8vxgfjiOtO9IN9zBVkSZ2EsgDJ/Ul1lkHUX8ekrGTkwWohErFb24k76/zV087
	ZWo0obPCIcNj6UvaLM3wg3govfvfDLvVgifEUlOoejjhXv55L4hSr71izkAcS0h6nuQlCP0MzeQ
	/hVsVAu7q11dyN7814t50FOwakq/vHZxCMpjc3vmhrCidA2NLodXVWQ35mSttYc/r80DQvmnlD5
	AVD/FGVDIf2D3Nq3yb0hPtau+ko5DRMJa6abDui0FpT1FS5E6/ST5r4glvTm8a6GlgWXA2I7zw4
	WWC1wmhu1ebBdt7A5rZxkDxfw8xEOQkvIm3dhyMOucQh5XyTxkudnzaa2iRB/hz9v0YNNXIGJCy
	yGLyHRu/5wVOamppJKho7oDdZHZDzBhsG9ncEUFtAIyFCVPtAqXssGxuJCyThD9lacIjtc24jhO
	nWt5GoOTKrA4ssgRQoroXeLNI2YhhiyMV7v4AdiDgcZBM/O1XFXBTQWdGvrrX2Mx2TdTHDNqMR3
	3FcyenxhUc/Eg=
X-Received: by 2002:a05:6000:45ca:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ec1df53d73mr2501184f8f.11.1797511878687;
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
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
Subject: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset timing on Concerto
Date: Thu, 17 Dec 2026 13:50:12 +0100
Message-ID: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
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

The Concerto boards hold both PHYs in reset for 100 ms and access
them as soon as reset is released. Use the timing validated by
Variscite for both PHYs: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the PHY reset timing update from the RMII clock fix. Keep the
   same timing for both PHYs.

v4->v5:
 - Apply the validated PHY reset timing to the existing Concerto boards
   through the shared Ethernet files.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 4 +++-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 6 ++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 4ac5e9b8d7ca..f137b9f64303 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,7 +38,8 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index 63e8c6b393f8..cf658d907254 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -24,7 +24,8 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
 		};
 
@@ -34,7 +35,8 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
 		};
 	};
-- 
2.47.3

