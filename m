Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009562;
	b=Jk9Mg/eis85OSL9qMQA/4O9AqHaa+VJUCh/QVYF1/+Y4CqzvwOrifZkAy7xLTDC7j6n2
	 GrUfl4LKLh7fOdP2yBpsxHvrpLGYDmrM7WZC0G45t/v6hCE+N+Eg+jCGnoVojrUrUuyr7
	 myYlHgcy6AiBEqz/qDuyBVxrPITVE2j6KcwkP+iyrtziu9WwhMit/QfoygdbG7+0AJ+Bc
	 DtjtrMbHeKNdyok0I02z9rN7rfpj7mpNdQvN4JHnuEOGuknTKs7QUWDJEIezL7I6W5s70
	 0z7vYVNQ0SJmZ+KlKYUmMlLIsMmXo5O1CiKI94j2Bi10Lidpyn0STK9POAnTs5u1kBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009562;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SLwnqo6i6ektxaUE+fVINP17Km4A+T2a9FW3d6hAoBE=;
	b=n/akEaJf0ZlhRs3+9gkUIfoyQGdFJPkc4hn1bHD1aWshnxJtnsMA63Qrh67FcsR28d/T
	 71xEZWXPjyrNgK+uiLWyMjSzsyd7fo2fsbX/d3tvmag+fDVAlwiK9Tl9egt4EHE6a2yHr
	 XRDj9UlrIxMrPuXTKPleaFro+TTIDDB79L92UXCditCyg6NujUqA8WTV47owO8qzXVKmM
	 koNLBHrfHPR6mv3Gq/ArhpLnvFUZeuYG1WYPjdGOw7PCYf6UUNFa/X/5bDVMV2ube8LkA
	 Bo2w79k/9B+xrESKo0gdt3wSJmtWyLroemiPIE5gsDAkds6VHmQqat909mgxsZn2g8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Sad3dosL;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52178606A686;
	Fri, 11 Dec 2026 17:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52178606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Sad3dosL
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 11487234CD;
	Fri, 11 Dec 2026 18:19:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009559;
	bh=SLwnqo6i6ektxaUE+fVINP17Km4A+T2a9FW3d6hAoBE=; h=From:To:Subject;
	b=Sad3dosLmUxryItE0rSm3Zn4Nj7P1KiXHfcVAD/xGVxY3bs1uQ3YDsNrYCtDbUOzM
	 PPmAdOEL+PzLSrBIke1xQVOZFjkaCZVdkQb6fhi6BcUDxUQtlgdc9Siq4rWikwBVRn
	 HIxPS9VU8rujfLGpGnIsOT3dgd/eBmF6ziXSLJPwREzYXYjsVTZC9vyEqJ6aa1uFiW
	 lgarudWQXs+mWmQRGqYbqc/0/kyeY1rnZs7x4y8yVRgZyuENoVVtzTWU8alzCfMstJ
	 1fkt65EU2TUc4Bs5d7xugvSj4Ip6b3fbgYyFpLv+TEmShafgBUiDZPChnQYijkEAtf
	 b4yhPC51PL5uQ==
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
Subject: [PATCH v1 4/8] arm64: dts: ti: k3-am62p-verdin: Fix pin group name typos
Date: Fri, 11 Dec 2026 18:17:39 +0100
Message-ID: <20261211171745.213077-5-francesco@dolcini.it>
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

The label pinctl_msp29_gpio is misspelled, every other pin group label
uses the pinctrl_ prefix. The label has no user, so renaming it is
safe. The AUDIO_EXT_REFCLK0 pin group node name is misspelled as
reflock0.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
index e125e1ac0724..10e1227ff873 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
@@ -477,7 +477,7 @@ AM62PX_IOPAD(0x0240, PIN_INPUT_PULLUP, 7) /* (D23) MMC1_SDCD.GPIO1_48 */ /* SODI
 	};
 
 	/* Verdin MSP_29 as GPIO */
-	pinctl_msp29_gpio: main-gpio1-49-default-pins {
+	pinctrl_msp29_gpio: main-gpio1-49-default-pins {
 		pinctrl-single,pins = <
 			AM62PX_IOPAD(0x0244, PIN_INPUT, 7) /* (D24) MMC1_SDWP.GPIO1_49 */ /* SODIMM 154 */
 		>;
@@ -632,7 +632,7 @@ AM62PX_IOPAD(0x001c, PIN_OUTPUT, 1) /* (N21) OSPI0_D4.SPI1_CS0 */ /* SODIMM 202
 	};
 
 	/* Verdin I2S_1 MCLK */
-	pinctrl_i2s1_mclk: main-system-audio-ext-reflock0-default-pins {
+	pinctrl_i2s1_mclk: main-system-audio-ext-refclk0-default-pins {
 		pinctrl-single,pins = <
 			AM62PX_IOPAD(0x00c4, PIN_OUTPUT, 5) /* (Y23) VOUT0_DATA3.AUDIO_EXT_REFCLK0 */ /* SODIMM 38 */
 		>;
-- 
2.47.3

