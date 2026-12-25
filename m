Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194508;
	b=Xjfkh4cIAkhv4oZ4c5lVXZlTsXmEtLHtaFxzyV0llZec+8ilLhztu9kaThE/ze3iK6Jc
	 Bsrl6bNOwO+8CVnpYcFOOygDTHNyUe4tHYvo/FwGfX8tiGPPIOBA6RJi4VDft34yV+grT
	 piScA9V8Acx78rgwIET94pdSX5Rt5ui4JdMxJdvgw2oLQHEqM3QVbO8jgw/u3nBHtx8wu
	 o6Z02m03j3LpzCi6tEtQsT/p95XdulHHgAGdYpjbq60FWVRI0/QwexX6WZk8u1IL6qPXi
	 inHHudRaHz2blC1lwV504XsMM18FyMEk9ZxA1zfZiGzqGFJ4TZqF1UZjTYLYVygUrPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194508;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7u3eDtSCcNgpMqE3jNf64j0/5oam9HC4dW+doicSS9A=;
	b=N0GdV4RT3pey1WK50mFJmkQvSOo+4qRrazP8k0uBXlWfYnG7kORsfl6FokoBKltbFB13
	 ii4jR62JEmgURNYrjgTvppRuViqsv1UCFQ4ERxLv4zVqJLsgjy0WOdlvYeVj1U6M0bZBo
	 UkAaJ8+VFg1Ah5m6ujUb20e0ExgPBKvgq2oCdPYKOqLUceyjSWH9I70LicjMAJftzfFdc
	 bYIXsn9MqvtNos3owJnD+UIyiVEXJyjWjcQHTF8J2j8x/pm5fQCn256mT8GYnUsLHQqVb
	 O8oeM90iOpAyVJP/7sTpMc8yVgEnE7lmg4d8cMQuxRq1btXxw+QGPkM+vFVgh+MqP7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAcx9Jo1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAFF606A68A;
	Fri, 25 Dec 2026 10:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAcx9Jo1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798194507;
	b=yCpWp2zZ+SRA2p31v1nbngrk7+i7lXqZXh7bHSUxWVio1fLzkpa9J9GNWIAHptoSUTrJ
	 6YGClo3dxGIXTlGRxjE9QO5raNSCXX1paX9fg5tM5W6UMR5UFgCoCqyucM4pWB5W0eO/M
	 jH9SIISoA1Jjr+bWC21qUMZas4ndsEk5ss8+OmgDgrhUC6+jvuOBTKapVtWeU0WFHX1gJ
	 MyyYoS1fB4Wr0Umsu2qMZ2Nix7Irg56pUGKyIP7TJ8pbN+0ovMZug58ovIKgSa84u8FwL
	 DeFVfmlcbP2jtuHpFl0rmgewgZJ3Qlxcbo+/R6LydKA9xfu/Z6gTaCHX+FIsr8BAReQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7u3eDtSCcNgpMqE3jNf64j0/5oam9HC4dW+doicSS9A=;
	b=pDG8fDthDnSs4HmgPF42NCZyKQhVCb+B1sfDzUEMZkC1erjkeaapVoUmFjvj3OXrUmAT
	 apbdPIpiLbry6l2kzHdeZN7CvYpvyKeWg88R89m4GKfFy2WfB3quR6Vlyw+uYqlcJmArr
	 L8ZlK+CcBCnp3GSxW7x4l0h2Qf9BxBuRxpZgOI4mmnFN3G3qRjUBOAYezYkP5g5c9DIei
	 7aXCl6f9L5oO+z97JYrHQRQas+aB3Dv6DpgIfud/JeOUecXmYt3NWzp1uTqXSuGNUMjwG
	 Y2N6Jim1hns2U4YwQlrq9ujKrOIeHtCL7dGQgO4iL+HF7pf6XU6aPH0Piu9Fsh1RiHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BECE1F000E4;
	Fri, 25 Dec 2026 10:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798194507;
	bh=7u3eDtSCcNgpMqE3jNf64j0/5oam9HC4dW+doicSS9A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jAcx9Jo19/bOYzL5ldLQ9ydpE3kbAvgQW0eLYdIIpICkVe4HjoHVemzICeWGb/eiL
	 pgYQ791IkTpDJDECUafC8clbStJ5vi+VJ5sfVn1kA53MnCwuhEDhVh4O8AF0W077It
	 J7g7d835uinz+4bV8hSWOZQi/G4oTSU89X5ZHLdSCCUOAeKsx98GP4rN95xKwxJ/ul
	 XiOcufzZzRFKlqP4ujJVMjd/+wc7oIUh/WjI46scojTaAKFxd1kQPhZGnpsZx9wkeI
	 Tr432gIuBvYxVkBP6eeWQSW8hZM/7tCXM5Re/jS75aaYH8hRrGhgGzpphZZ9fb74wy
	 XRRAqCoxNhGrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A93C05790F;
	Fri, 25 Dec 2026 10:28:25 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 11:28:16 +0100
Subject: [PATCH 1/3] arm64: dts: qcom: sm8550-samsung-gts9wifi: Fix DMIC
 clock and pins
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
Message-Id: <20261225-gts9wifi-microphones-v1-1-eb9857ca21d5@dxdmail.cc>
References: <20261225-gts9wifi-microphones-v1-0-eb9857ca21d5@dxdmail.cc>
In-Reply-To: <20261225-gts9wifi-microphones-v1-0-eb9857ca21d5@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194504; l=2064;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=0v37jZ8Xy0CA6kRP7BN+TdUg/fUCa+lwzLZYuDhHtVU=;
 b=wi+N0kdm7Bke1FzHvDl3PmdqJAEjHn0AWfpW4NUXrrrUTof+erRNN3fihI/CBy/zLl+kkPu7x
 A7JpL+daMB/BCpSJjOTsddVFX5F39akSJx35hc27iG3SQbfGGvhRX/M
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The vendor kernel records with a 2.4 MHz microphone clock instead of
4.8 MHz and drives the clock pins with 2 mA instead of 8 mA. Use its
values. Recording also worked with the old ones.

The tablet has three microphones, on DMIC1, DMIC3 and DMIC5. Drop the
unused DMIC6 and DMIC7 pins.

Fixes: 095234e83745 ("arm64: dts: qcom: sm8550: Add support for Samsung Galaxy Tab S9 Wi-Fi")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 35 ++++++++++------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 4416d481eb76..81914e916080 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -478,6 +478,18 @@ &dispcc {
 	status = "disabled";
 };
 
+&dmic01_default {
+	clk-pins {
+		drive-strength = <2>;
+	};
+};
+
+&dmic23_default {
+	clk-pins {
+		drive-strength = <2>;
+	};
+};
+
 &gpi_dma1 {
 	status = "okay";
 };
@@ -639,7 +651,7 @@ dmic45_default: dmic45-default-state {
 		clk-pins {
 			pins = "gpio12";
 			function = "dmic3_clk";
-			drive-strength = <8>;
+			drive-strength = <2>;
 			output-high;
 		};
 
@@ -650,29 +662,12 @@ data-pins {
 			input-enable;
 		};
 	};
-
-	dmic67_default: dmic67-default-state {
-		clk-pins {
-			pins = "gpio17";
-			function = "dmic4_clk";
-			drive-strength = <8>;
-			output-high;
-		};
-
-		data-pins {
-			pins = "gpio18";
-			function = "dmic4_data";
-			drive-strength = <8>;
-			input-enable;
-		};
-	};
 };
 
 &lpass_vamacro {
-	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
-		    <&dmic45_default>, <&dmic67_default>;
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic45_default>;
 	pinctrl-names = "default";
-	qcom,dmic-sample-rate = <4800000>;
+	qcom,dmic-sample-rate = <2400000>;
 	vdd-micb-supply = <&vreg_l10b_1p8>;
 
 	status = "okay";

-- 
2.56.1


