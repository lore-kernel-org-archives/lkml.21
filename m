Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897638;
	b=rpHexKLHs7jYXxXF26eAsNVcd2kZl5sqwK5r77WrwrekuM94QK3BUKIWI06/1Bancz62
	 iVnOJzjCCFNiSTMD2e1MPdQsdQ1yQH70C1y7jisias79qAcw5lIftXUe3uNZFF0V2sGSR
	 fcoAbkGCwn+wgzha06JLo+4RS5Lm+bdcgqNRDQm4KDvnjdl1083uTRtXOUna4dXRlaF3C
	 oRQ12HQNmCQVGljsHWJfGLRv2ZIbUI/zmh8HkB/981y9f4VQK0bdcA9UL0Ww5hMGH1yjO
	 wAifLpN4ozeuhYvnzFIPR1RnnnfYmxR9VWaUHzUO4urkB6rIyjFC8CSszshCHbUhYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897638;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=xHsAjIUfdTWmb7fVertERcBFTSCSwZfc7p9XIW7YTog=;
	b=vV4JsACoim3r64HgbRqkvcQFu1+5+dyA7KChZioEhjnDCfDYFhGjjaA3RPnn7mgkykZy
	 QMmbFz8s5EHvJPd1TIwSJDPI8b77gKCqo9EqgqLQ/H8Kzg+DMRm46Pw8+1hhzkkwSTzwk
	 E8ttTT8DD9aBrqy0ioxdWJaAQ4naMExahI3gBDL4E/2wcOnGTorpPdj9CvVugSKUTgqvu
	 2gaU9WI1Xs3bnmphmzBHpO4T2vykRIfRKo1Jn7ZtcmfqfEKS1nBTa8OgHoFQSTJJ6BUKl
	 2lQa1nmwFwcjvaLFgP/47GfISTFfqLh/RjR7dby3r2342IRQVuzAqp8ONGFnDjdMW+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+jkum0C;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE883606A684
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE883606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+jkum0C
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 272FB4E4194F;
	Thu, 10 Dec 2026 10:13:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F09B1604ED;
	Thu, 10 Dec 2026 10:13:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DD05D11ED2737;
	Thu, 10 Dec 2026 11:13:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897634; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xHsAjIUfdTWmb7fVertERcBFTSCSwZfc7p9XIW7YTog=;
	b=v+jkum0CqQOR9Cj0BkR2zjl253syhUEQDY95O7jqANfqGdWbaxoylMSe+0Q2/P6jDVDiKn
	tTDC2D0b8Tw9lsmO66m1bcptSiiYE9H6565ljkFXoDZfDAp7TcoqIErRhA8H2UZqQwWX9n
	iFEyHjq7x7VZuYXAkURwwUi6R0LMaD7vmF1tX37UR+9AcGVlMgpGTdmZgOyKrXuyWmusi3
	7HRawZwy6OyYjfPXJsUJPtt88I28ojvsCwrJcyXt7Rs7bFw5H8FERTHcFUqK+rtMDYVCLa
	7r/Tsd86xkLqWbTfKU0qPnfdtGl55YRapP4aJ5AqujuLw0InQR0fHsGTizVIRQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 11:13:40 +0100
Subject: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The clock controller takes its two crystal oscillator inputs from the
board: HXT and LXT. The LXT crystal is not described at all: add the
fixed clock node for it and reference both inputs from the clock
controller node, with their respective clock-names.

Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
---
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 78534d613486..3838bdfdab83 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -37,6 +37,12 @@ clk_hxt: clock-hxt {
 		clock-frequency = <24000000>;
 		clock-output-names = "clk_hxt";
 	};
+
+	clk_lxt: clock-lxt {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <32768>;
+	};
 };
 
 &clk {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..ae9360f5449f 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -37,6 +37,12 @@ clk_hxt: clock-hxt {
 		clock-frequency = <24000000>;
 		clock-output-names = "clk_hxt";
 	};
+
+	clk_lxt: clock-lxt {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <32768>;
+	};
 };
 
 &clk {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 9eec44128d28..28607b4535fd 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -92,7 +92,8 @@ clk: clock-controller@40460200 {
 			compatible = "nuvoton,ma35d1-clk";
 			reg = <0x00000000 0x40460200 0x0 0x100>;
 			#clock-cells = <1>;
-			clocks = <&clk_hxt>;
+			clocks = <&clk_hxt>, <&clk_lxt>;
+			clock-names = "hxt", "lxt";
 		};
 
 		pinctrl: pinctrl@40040000 {

-- 
2.56.0

