Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511860;
	b=djkXynsxOOvQMiAlXFzZtv+Os0gxivpWfEgeLhG9V1juokwoAoSnCGwU57s6prhRoMNp
	 IQsQt3VaSCyOXNcbOgHFjlIf+SG642AyQfuplxLbIE/Q/cBeLGZSbCTJCNhx8bokPX4y/
	 NAnCXhL/3U49yl676w8AoHpsCuWbXXpudg2w7NCga12S4Hf3g4pFqhxtV9VRA+crpk2LV
	 DYgg8JUtLka98W3pyWMVoP+2VATsjKU9jOWQVMmvQHASm2MjPJ6XdqDIcdKDXZ9Ks+2Ij
	 ZCLeo2sZtFO6btpi1KW5K0K03bPhF1ra0z4ooLWaNehGw8dw2HxVgE/cbyLAf2DZM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
	b=GdYR32R4JIRZfBy1tfOYBCPw+zCo8z+HUcxOEih8/Exjptiy/QTW0hz9nlp7UXtlOuX/
	 LMqH78IjyNknHbXD3f4PgmgwHwILoKem3+9A6pYehuWLy94dbujD6Iek9zkwm/irwK/Q/
	 kLyz2DHBAYUyPaWV//KjSw7gQPhYh36ASoBffUq/DwcNnN8bY6AlTi2jKo+sRscSNNTI6
	 H6LxW45ICaOLwgNmLwbsr/bkKI3Uk5PfiaIO9L2Veu0yY2ytLUiBBZhmM6jANJxRC9TIm
	 2Fy/4Vo5+PSiw+rU1NQqmhzzQ7gCnmCzR0c8RjZ3Ix/g7Ih+oHIQHKyzZ5Y3BEMoQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/2kl+z7";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F81A606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F81A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/2kl+z7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so735175f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511859; x=1798116659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=W/2kl+z7tDuiHUzGNxXFkSZqO/VoSsCdWw7CGS5DIgiFifSyTrQB3MyhELBxYgcvoj
         mtmKsVkFTH9u/HZ1QiW0ma4Gr0KHcBMESn3Qoxpo/OZY0zcMp3u13+SSCbT/dtaobvHQ
         vS1Kha0Ytu+VDJqzWdj9CzXKC/KHEvY9QGFYT//9z/Bj1bwNzAmg5fygZFqedNM/CFxb
         Rc212MIP3XLGvRF/4NT6eFb64UrgSnd2SlDilLt0XbBSUqv/hUKHq6vNpNkwx5ZroQnj
         f1ZKzneESpWfwNnjNmI4lDBBbwVRWrGAKCUYV8wT4jG5nhcrjrOS4tHVqga0KUJR9JnK
         yaQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511859; x=1798116659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=O0ZWzRLw6/eLYtXJ8Gyd9kDvxZEWyZFjMcYUK4sjOrNpg1sQr77t3UnmH1AC+f28FM
         ixbgmNIvLIjBWHEPCOa0beWM8m+pjkzhlvv0n6KF0KlRNGXN5Yejskbzldv99Loszlrn
         0dm+YlOWsK26TuLe5wMW4/rUpg3/RYCERvFTdn0SfNJhGGyUqVOe5cOMjy3Jo+olD6Fs
         wWC+lG74/w++Rt6tE3dH/wpTKLk/594YxtrXPYGn2hqg1VJjMVBNr/tjpuy16dSklozK
         5Ggi2gKojMScAVATVYqzsLhkBpQ/lqNPa+pa5yr/rpOztPMatjKX6/JiI7G+zfyV163A
         +kQw==
X-Forwarded-Encrypted: i=1; AL+hErEbOZ9uE7F6Lquk1P4JK1GVObcDjPKJ/KMPxL4tAIzO6g570JtOgeNAxNDkK7gsz7Ofimst0wcNYsNpeb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwL95vweVpzPazxuMO2Q3qWr3JsWaof9SsCh98mFS/DmqlQvUL
	0UdGH8lNHY5oyKtEVt3Uzc099dhIJADltXrCyI13oF0ozpLiRWMXDGbL
X-Gm-Gg: AZFdTZd5KbbZZK/N+yTbipgx0efKFoSeEWs2ot3qkvz6KRLbjecn8TnT/YMPRwVqmHv
	sdenaDTgX/azZEaNIVsstVWCzQ5FjWdSsNEuMZp5yJJln8vL0JH4UxrNcvkFqCH443okXRfr68a
	COseWEDZJXS2Kx5kPZrhu/ka++tIje+3a+ahnDkb6ib80ehkHQszWs1Z/akXyVuQFsstkMYZ0Vw
	hThBa1odBcWlFB+1n/3gZNjeKBp7PZNrnUm+RH1uHoNFVpHrNktEWxuYpXJw5FwGkeQZmX90pp3
	Kh6cbvUTKZml2J9E9MpbgsMGmDHRuCpRkLZueQvEK/ZqaHkvm85IKpSTBPH82R5LPmSo9c6GQdg
	fTD+ld7mkhzUuf29gcfTeF37yPqLUMHxnzHN1zpL/Am/eXlcWlbWQbXiFSuaboxwoztsnE6D9xz
	+CjGSuC5gpTsx50PYMjnvyjX6n+9hYBdX5ouf2Nu03ULyyxyJGS/njD5kwmmIooq9cfFPFHbjRD
	HKyTkGGF+VFqZJ9tzS/VF8M121lSlC1hLAJWPEZg3IqR/obiu3W81M+Dj2nnrOQOq7Q397FA34G
	FSXYI/GNqKY7cOk+ZPMYjv6kNKjRuq3IYa7R/pBHzvruA9VSGAI6rrGy5bVLFLs9coWKdI9EBRd
	IJu+VL+pSmpa0EGjo1P/dceVZv2FFezYZFV8g+MneYXjNwd3uITzbs7HJ7yctpp/hItV9tFI6nM
	NaIXAEhZMGct8=
X-Received: by 2002:a5d:5e8f:0:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4eb84e00294mr6915678f8f.21.1797511858738;
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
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
Subject: [PATCH v7 04/19] ARM: dts: imx6ull: Fix SNVS pin muxing on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:00 +0100
Message-ID: <36c75e3a2f7755b8a16fc434dce798695bde0c75.1797508448.git.stefano.r@variscite.com>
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

The TAMPER pad offsets on i.MX6ULL are relative to the SNVS IOMUX
controller. Using them under the main IOMUX controller writes to
unrelated registers and leaves the TAMPER pads unconfigured.

Move the Broadcom Wi-Fi and Bluetooth control pins and the ENET1
PHY reset pin to the SNVS controller.

Fixes: 235c070343eb ("ARM: dts: imx6ul-var-som: add proper Wifi and Bluetooth support")
Fixes: 38296261b071 ("ARM: dts: imx6ul-var-som: add support for EC configuration option (ENET1)")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the SNVS pin muxing fix out of the i.MX6ULL module changes.

v4->v5:
 - Use iomuxc_snvs for the i.MX6ULL TAMPER pads.

 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..7049ac0283bd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -14,7 +14,7 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
-- 
2.47.3

