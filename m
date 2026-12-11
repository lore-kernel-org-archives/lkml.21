Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009563;
	b=CWC0Ck/WXRK3d5LFD3951pBer0rCkLYTe2sfwOiYdweWi7kLprir60vcTRq36xZcplg+
	 JXSUcaVOhl31rZ/T4PyQnap0uCPnJ7GREucflXROb8YKAOinroVKC6AyvG0TcM3aClBgk
	 NHYhWX/qgO1lAvGaAwxDSgiTAEdAtfzbFvs8udR0N/TkK/gAiifl+opy8qClWyWweQT4X
	 3EL+Ofe5EGtZ/p0V1K/IQqG8iGoSX6nNdcyuToKs7YL/DIPZVNC1sLm6LM06fhPs3eBjK
	 qZVDgKayR28evcrbRPy6Y4MOPC/Id2CehHbja5iFdi9mdp/pBdJ8qUAUe+p8WXIR6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009563;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T1tkAgDKGg84kPskfHPt8XkACt8zIoc6LaNGVmC7xqA=;
	b=a/nsVBXjYoMIBPb3uHLs+Pgyt1ZfF/dxR9+DVyKVK/Sb4z6NB/NmmDtmRRB/FfOiezSK
	 uhrIE/l6WeXuX3n/siWIWzFtDUcip1xokiyFZvITRmh6vTIPPXQWQ695JJWA4PeS4rW4m
	 Q+GwH6NbDy1OHv7xfGby7jxGAHxV+6YqZnxA0zhtw2XlbokNuOuW6rcHKUUhd7253xE6S
	 9Qlv/rrwToweoMVA/72WfdHuGBQy6nHEYTuHIZw/b1L0FDqjjNSxgxni3h1JKaIv4BBOf
	 3ysCKjx5WW5V1oDTzYL+mJCmlBE66+CaF0CWKEQ4n3APNMLai+BPcFVgcMBIgUYG19Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UqLiA8qd;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841A7606A697;
	Fri, 11 Dec 2026 17:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841A7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UqLiA8qd
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 6D7FD234CF;
	Fri, 11 Dec 2026 18:19:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009560;
	bh=T1tkAgDKGg84kPskfHPt8XkACt8zIoc6LaNGVmC7xqA=; h=From:To:Subject;
	b=UqLiA8qdjBRpXSChDm1yVfI+/qV+lQ4PL+xtCUUdoVx+K9VTCIHVxRvihHeAcY5XD
	 5Ynfe9OR92B/MU3wDQJ6TNKj3rhkWcTu8E91YsH4FmIrHz32wSOpxpaEtCDF9q+yoD
	 k+A7plIdjp8iBtIcr2BXctfRaDnoXXokOI3JPhuXjTKWFCUoGr/YHqhWY9hPurAueM
	 l29slMI87k2GPLCq1Gx4ogiB2pLKrJNjp0NhDt3e2PdLqrkuC1hYVxlcxwvkbjAv2r
	 CfWkmrMWlUSxbjTG+4ffWrX6Abxs3AgRhOyJrBjh2ggK4htv1x0Ft7CWbN2QEgFmDG
	 dxFCRmHyGA22g==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 6/8] arm64: dts: ti: k3-am62-verdin: Fix pin group node names
Date: Fri, 11 Dec 2026 18:17:41 +0100
Message-ID: <20261211171745.213077-7-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

The AUDIO_EXT_REFCLK1 pin group node name is misspelled as reflock1,
and the MDIO pin group is named after MDIO1 while it muxes the MDIO0
pads.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
index 3317da6c8457..8388a4d1c54e 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
@@ -528,7 +528,7 @@ AM62X_IOPAD(0x01d4, PIN_INPUT_PULLUP, 2) /* (B15) UART0_RTSn.I2C3_SDA */ /* SODI
 	};
 
 	/* I2S_1_MCLK */
-	pinctrl_i2s1_mclk: main-system-audio-ext-reflock1-default-pins {
+	pinctrl_i2s1_mclk: main-system-audio-ext-refclk1-default-pins {
 		pinctrl-single,pins = <
 			AM62X_IOPAD(0x00a0, PIN_OUTPUT, 1) /* (K25) GPMC0_WPn.AUDIO_EXT_REFCLK1 */ /* SODIMM 38 */
 		>;
@@ -563,7 +563,7 @@ AM62X_IOPAD(0x01d8, PIN_OUTPUT, 0) /* (C15) MCAN0_TX */ /* SODIMM 20 */
 	};
 
 	/* MDIO, shared by Verdin ETH_1 (On-module PHY) and Verdin ETH_2_RGMII */
-	pinctrl_mdio: main-mdio1-default-pins {
+	pinctrl_mdio: main-mdio0-default-pins {
 		pinctrl-single,pins = <
 			AM62X_IOPAD(0x160, PIN_OUTPUT, 0) /* (AD24) MDIO0_MDC  */ /* ETH_1_MDC,  SODIMM 193 */
 			AM62X_IOPAD(0x15c, PIN_INPUT, 0)  /* (AB22) MDIO0_MDIO */ /* ETH_1_MDIO, SODIMM 191 */
-- 
2.47.3

