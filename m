Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844877;
	b=RsjxOboyuIGyMX9hPuGgD9+pRVbJj2+zY0KyrzFnSUOBQiPngzEGAkh/9IkQgKLUQF5h
	 5H9mA07xN4nxhuPs8ErwhYOZWH3Xe53eXynWAvahvDBDPlbO7tir6ENhzdQKPb21vNY9e
	 XaUJ3pFk1QKeIwROnKuUPpAfndcuMnGwtcqoNaVNHRVQG/XMJ/ggTeI5EMMc1GhFMWlYD
	 xwnm8Y75SBomjxiCXl3aFXxGwvzegMxL9HKsn3pvrtIQXZ6Pc/xoC0TLakH0Nm/Xb841N
	 7kwYHy3ktR/sjT/brpWMUjCUJRiVBcdVNsMSh63qNnI+gLtdVo2eJ3c3Zo+gGhQbqug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=28llDEWCiqvcmcqwJAnXJMlQDk+IfaX5uqxSLOzlwzA=;
	b=vV9Z0VjhiDJxIxs99esR2x4lvhQPc161tHztIjEuIPjLX4MfuOlg5n2eV7sazzzpsbjm
	 pB6XWYZkLPoJcliXJWusxv6/zl5pa+Y6kCfCAeudNE1M+RD5eRw+HdwhTd5BKO0GGptTl
	 K7j7cNpykKRnVVBuTNsFaGk2OUsVPFruLgnwp9bIjsuekPmGmmC7idc0F5jVHlOegFzwa
	 IGkqP6/sOWH+LTPbfonEmBdKltMY+1aO470TF+YQfFJ1qDGM/YasBS2au5mV3OLTgE+y8
	 UkwxZBjzI5ywcSBoy98m0pzoCn6K3UP+ObH64tugdmrsXpoiWr/tkLmylPDnpYblW8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGtO8ndW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7304606A686;
	Wed,  9 Dec 2026 19:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGtO8ndW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844877;
	b=AYBsvwdA2i2oZQlvd/BK99MtjHZ9XCJQMgq0gfro6qegV5vyBI7PRJLFeAhhD5d9b5j/
	 zHLz5DUEQCqf/R60rSnxFGHBl3k1WHsSazdVJwN2htRnYPErRK+cW7b5HPVL5ZDFr8Dk+
	 uFHDtbQTsm5Metdph6Mn1TBSwIchbwOn0o3jo9UGn5eqqe6lZfc/gZDlVLVQ8x3oKffhy
	 nQ20FV63s6OvsFQLOrhDow2LUb6J/Fcs/XFsU735Cy2WA/Xsu27EQNOjnoZ6cIAQiUFP3
	 x4aUoKJbSsVb3KUdeBuxCcHaMAGQTG7DfiMkLs40k4Ok8/PlEIFZj3j70QQ2KxzTFJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=28llDEWCiqvcmcqwJAnXJMlQDk+IfaX5uqxSLOzlwzA=;
	b=iUMHeXRXTHu8/G4DFE+QE1hsAx7ACuRQXUo8iRjlz2OwWyiV/NsRs9WIRjSr7nrkeDz9
	 VRMiogo7BhTXAwYbNnG8tWYamqwC9yXJ4tTsR3imKDOw+Dvp+mas2VJd6dUtJxd2aHd/g
	 Sc4S15t5rPnuKtsNFj5yuWLraC1l1tbSt5j3LUyh4sLOcXvrMMMuSjjsxnzfHzPe2AIXg
	 tW2U67qQaRzXnIc/TKRro5d/2zrAufEvYJ53n+bvTb0SK9TMDBTHcTQ40Gg5bNF5B0xZ/
	 kvxZuBabrrWnIl9dS7RrQw0H+nLowi6gvZB3gPNGp+SJWd+qPUwkAIVvDFYyo2w4IKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA6491F00936;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844877;
	bh=28llDEWCiqvcmcqwJAnXJMlQDk+IfaX5uqxSLOzlwzA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NGtO8ndWpsAaXQCPNn1Q1Ge+ryOs0bM/txCIDv17AAe+fN2yACeW7nwbJF7bYurnQ
	 0sBPce8x7iJi6JWiS4/KPRaZZ6+FhpJiynSeXcotCMBOOuRl1q47g3bLzI8HWp1Bgl
	 GtqhiUXfRTpXSTvUqROExvVOkEssD962KWt+M750EpDKDmr6jOEQZbrmrLlPKpDXed
	 MlD66ajU5+s7rtepamfWPZ485IZTFcFuP2YHAkCRz7ntBN/qxKXrJjc1TPBCVHtnCc
	 Rd5WRZFUmTofkgF1iZsq16lyqgrfirQ39gDomuvunsNUGnNp9iRxjFjFUnfbl3tNDE
	 yCLTxyeBtsipw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49F7F51B43;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Wed, 09 Dec 2026 20:34:34 +0100
Subject: [PATCH v2 3/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add rear
 flash LED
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
Message-Id: <20261209-b4-gts9wifi-followups-v2-3-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=1587;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=V3w6HVtf8wzq1TsBFJwbLhPU3uhRljifqBobJpdwHRk=;
 b=xVQjJJ3SYqrax7YuVrWxf3N4Us7YKM0llugtw6wN+MV+G9rZEGoF7T5kTLD5dtWbMuulh9rKJ
 QMb0IhwpxGJDInIiBMRGDDew+8aty8x5alKAznaszhI7/xsT2z1L9vZ
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The rear flash is a white LED driven by the first two channels of the
PM8550 flash module. The highest torch level in the vendor kernel is
125 mA, and with two channels the current is set in 10 mA steps, so
limit the torch current to 120 mA. In flash mode the vendor device
tree allows 1.5 A per channel with a 1.28 s timeout. Use that timeout
and 2 A, the most the binding allows for two channels.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 3832ea0deb46..2027abfaba75 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -11,6 +11,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/leds/common.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8550.dtsi"
@@ -641,6 +642,19 @@ wifi@0 {
 	};
 };
 
+&pm8550_flash {
+	status = "okay";
+
+	led-0 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <1>, <2>;
+		led-max-microamp = <120000>;
+		flash-max-microamp = <2000000>;
+		flash-max-timeout-us = <1280000>;
+	};
+};
+
 &pm8550_gpios {
 	sdc2_card_det_n: sdc2-card-det-state {
 		pins = "gpio12";

-- 
2.56.1


