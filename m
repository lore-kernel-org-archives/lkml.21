Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646115;
	b=mZM3wAPJSQ27vOWk9bgbW/UAZRJI1pS3CYU58p5mk19aeqqnYG8+FoCOxPkewkqCw39V
	 ZsAIVNKhqQ78q/qCLpksfsmbEybIGmbHNFuIbkwBGpGtgYPZDLxMdUNHZxSftCGjVhlan
	 pItynTAeRc5WTmUZpW7XOfec3ffJvgfPDaiPB7g4IYaz+38swsx1UbaNKan0tC2GPt2nr
	 tj1NpFWrzcTOHm/h/f3foEcVG16POzfPSwQkWluCdG7RH7nvZ9Ec7EJQwGuB7R3b/Rw8V
	 nGBXD3gY6SMOXXB2FLVSGi+RNvBtByPeVxcsfKuhNVxPZWS3sCL89W3tsDx8DsUQPSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646115;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ViL+j2BQ9emQr8WM6dCXnCbyKyC+khRsjFvPNVBDtnI=;
	b=OdCFQSoj1qn9Cqp3LPZzgTpCIXZXz/e6cYhB5VpVWmFjvhfdpJZNydRjnneA5eV1AP0R
	 P04R2zzmEELJFoFTrjpciAlA+tVZawvddeslP4QXudXvKBKIRe4qTQx2/dqud/BaGsJxZ
	 t5ivX5YbE766D7vgk31SUfLEE733NJGPrEYRicrNjgFwjbF/KTxvx3dsRpv4W1NHX1lMV
	 sUbQzgF+BQfsLHr1kW3OnS1W1tscFs+XTPvlvfs0w9q/uO8MSCtMbtJW7/AsFXWIYudEX
	 s0nhrFslH/3icMB2Hf9EgAJaaV9b1JcqBs4c4yYdCFRZ37fvjfNTmXlM3oW3nlnNTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=iliAGs6U;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C20A606A31F;
	Mon,  7 Dec 2026 12:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C20A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=iliAGs6U
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D6B01497C05;
	Mon, 07 Dec 2026 13:21:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796646118; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ViL+j2BQ9emQr8WM6dCXnCbyKyC+khRsjFvPNVBDtnI=;
	b=iliAGs6U2K37MzmumpyVggJ6gTT8sWYet9iElPqvHlVkmbtSBR5Fnt5nhpVnuPMoT3jCU7
	2PnfpK0gSHXBBv7H6CcMBKoXX0V+05nNnTeetLSj7f0Cyaz5+hCn8O7PghV/9PwmhiwLLV
	TVncLn5tjPb9rHH1guEILJ2N5IDrEq2G152rgKjveJuTcY7ab5RGxB9NGe3HAVFg9HhIet
	gRo6h0FBd8cO5nRzv7aYmcvf/VOutdCVNadOuiCG244sh8tsY5qegX99dAYxT5ZwCS58IF
	FGQiT+KqSLf6fXvC5o/SlKG1FYiBs02TjGAaw8Wwmf7TbBM5QUu3TNplB4N8ww==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Microchip (AT91) SoC support),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 15/16] ARM: dts: microchip: sam9x60_curiosity: Enable OTP Controller
Date: Mon,  7 Dec 2026 10:15:41 +0100
Message-ID: <20261207091603.37152-16-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Allows to access the OTP memory and Product UID now.

Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - no changes
      (but sashiko should not warn anymore because of a change in patch 14)
    
    v4:
    - no changes
    
    v3:
    - Reworded commit message after reordering patches
    
    v2:
    - same as in v1, no changes

 arch/arm/boot/dts/microchip/at91-sam9x60_curiosity.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/boot/dts/microchip/at91-sam9x60_curiosity.dts b/arch/arm/boot/dts/microchip/at91-sam9x60_curiosity.dts
index b9ffd9e5faacc..c110a8e87568a 100644
--- a/arch/arm/boot/dts/microchip/at91-sam9x60_curiosity.dts
+++ b/arch/arm/boot/dts/microchip/at91-sam9x60_curiosity.dts
@@ -252,6 +252,10 @@ ethernet-phy@0 {
 	};
 };
 
+&otpc {
+	status = "okay";
+};
+
 &pinctrl {
 	adc {
 		pinctrl_adc_default: adc-default {
-- 
2.47.3

