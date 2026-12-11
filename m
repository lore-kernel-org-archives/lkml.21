Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009561;
	b=h0jL1UKfFMykHI3bEZ6d/3cINnhPQdS/ZU+xGaFgBTZ8id2qNplQ0fAWq7iLIml7glra
	 okLVxLEcoMG2l83yDBtJK6R4R+Y6GXuweSArYVOQjveJAcz5a2pt2woRi4tAoFsb3COAZ
	 XKY58Cvf91rxuzpHsTFa6QZgLHBv//z1pZJXYOl+QINbJTukSeMW+Xc5O67LqJInQPqOL
	 0Ocxb2OwmAL+KQ8Pzyxh+2aG/1TBAkQMFen30Uty+/SXMu5kWj+JuqqQk+MQA4v90WOD1
	 C3UN3ZjVA9oH/V+EzLiZaEGI7LCqDGMMhdiYsQbXjtk5yQkj2B7XDZ2RRbi7wflMsLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009561;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oYKuSewkVPurkFZRAKkWQuUQv0+EqkObHytmdBaWSAk=;
	b=lnHKpoCg7EVzB3RipH3YqWRSWFDJ0yH+kICP/pz62paUb2LXxe2PZlr47Jk6SSYBwcyR
	 3SEb/V9HroxKiwYyuZqhr3GXIltdbqB3f1DO8XFsBCs6luJtyyMjnMCdbzQqNiedwRBcQ
	 YEwSoiSi8LERq87i7Anwyd731KbGCs5LNGUffvuCxTfUZwZ4lOrZnhvgJgB045v35tpi+
	 drDOZ6Dr4HVyWD9XSsforxA9N7WUSGa9SEI9xoI4/yn9FNdBa5nqspk0r1j5UkadX1MTI
	 eYbGPPCgYZFa7NoTlQgj7mBZPtwT/SorhgeP8ihAkR/8Tu2KKByUauIaxLTO9P3wHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=PrV1f2BH;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AF4606A339;
	Fri, 11 Dec 2026 17:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AF4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=PrV1f2BH
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 69E8B234CB;
	Fri, 11 Dec 2026 18:19:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009558;
	bh=oYKuSewkVPurkFZRAKkWQuUQv0+EqkObHytmdBaWSAk=; h=From:To:Subject;
	b=PrV1f2BH+CpklZczjUd08kMPMzmEMtPlblp4DuVLS5R0puZhrCi7rvijCuYrhL0fD
	 a2Rspzuq44B0H6quRvMuDv90h42WsfoJR/vX6afTdpCA3GZYDtWdrsoXM6zZmQrcZu
	 mMf45ZVM0gf3PDRGzYZ1sCafnlTROp8eadl+KyWloG40M80I3lZ50ZgPu30D3RS59u
	 xrcpeuU5ABxgzyZPzedcvPdBvNFu6UTI10ySVuMJcnqfeLHhjxxM9s+IH+Nl6GI3yW
	 lbk8j5yOjhQ2bv/G3tlEUyOK+XQ7QuqZLdLRXRGRoXXoMOZUJ9+OOQqpdwuIC2PHz5
	 s8crtz5k4PkZQ==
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
Subject: [PATCH v1 3/8] arm64: dts: ti: k3-am62p-verdin: Fix pin comments
Date: Fri, 11 Dec 2026 18:17:38 +0100
Message-ID: <20261211171745.213077-4-francesco@dolcini.it>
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

Verdin CAN_2 is on SODIMM 26 (RX) and SODIMM 24 (TX), SODIMM 22 and 20
are CAN_1. On Zinnia, the SODIMM 143 pad in GPIO mode is MCU_GPIO0_11,
not GPIO0_11, which is the main domain GPIO on SODIMM 54.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi | 2 +-
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi
index 84ae99dcdda3..ce8a754c8a44 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin-zinnia.dtsi
@@ -146,7 +146,7 @@ AM62PX_IOPAD(0x002c, PIN_INPUT, 7) /* (M25)  OSPI0_CSn0.GPIO0_11    */ /* SODIMM
 &mcu_pmx0 {
 	pinctrl_zinnia_spi1_cs0_gpio: mcu-gpio0-11-default-pins {
 		pinctrl-single,pins = <
-			AM62PX_MCU_IOPAD(0x002c, PIN_INPUT,  7) /* (C7) WKUP_UART0_CTSn.GPIO0_11 */ /* SODIMM 143 */
+			AM62PX_MCU_IOPAD(0x002c, PIN_INPUT,  7) /* (C7) WKUP_UART0_CTSn.MCU_GPIO0_11 */ /* SODIMM 143 */
 		>;
 	};
 };
diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
index ebf16ef121e4..e125e1ac0724 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
@@ -764,8 +764,8 @@ AM62PX_MCU_IOPAD(0x0048, PIN_INPUT_PULLUP, 0) /* (D11) MCU_I2C0_SDA */ /* SODIMM
 	/* Verdin CAN_2 */
 	pinctrl_mcu_mcan0: mcu-mcan0-default-pins {
 		pinctrl-single,pins = <
-			AM62PX_MCU_IOPAD(0x0038, PIN_INPUT,  0) /* (D6) MCU_MCAN0_RX */ /* SODIMM 22 */
-			AM62PX_MCU_IOPAD(0x0034, PIN_OUTPUT, 0) /* (E8) MCU_MCAN0_TX */ /* SODIMM 20 */
+			AM62PX_MCU_IOPAD(0x0038, PIN_INPUT,  0) /* (D6) MCU_MCAN0_RX */ /* SODIMM 26 */
+			AM62PX_MCU_IOPAD(0x0034, PIN_OUTPUT, 0) /* (E8) MCU_MCAN0_TX */ /* SODIMM 24 */
 		>;
 	};
 
-- 
2.47.3

