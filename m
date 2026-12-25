Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194507;
	b=CZ60rZXyD7lrPBbEuPckAExAnlWXnn4Q429d3uoOBAi19Rzb65ajzJr65TVe4C8V/el9
	 s19+RAs2/3bpzy2XkVyjbuc6x6iuTYb61z45p6honOMLfOP1kiMow8O9Bb11QlccYNTv1
	 ErKj+RoMoB98z4YkogbUZcSJsPMyFArT42+k73NkRi9HQhKFDDCgxhy5Jtw13dJlZO/ji
	 6y0e8kHta6G3cZ+Vqqy14kuLzGOz7+hI57yexOSbai8v01j7D1GZ4fMHywNR++l5mY+RE
	 xVRgZSxUpHEHGc7eO6wLvIQvYWTjqTLWh+zEwAf4hGSvkjCqDyN8NhKQAL2uCtV0/Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vBWQsRPyI7pnw/7YSApwuiYNvKCPeSPw4so3RtVCZjo=;
	b=es82oatO/GVLxyVC96IEF0iVqRLdkEtcaE2NFrPWaRZs+Jkhf2URAYyG9ON+/kxfgr5p
	 bHPXwCOAw0Dbf9fCXvC0wSATWxadCxlbWwhNT1K4paK6NeN8/sFlqheUjXoGAeS/iXbUn
	 3MmfyPhNwFbAt2q20QwlO2PHWTYgUNpEKf5nVbHDG4AeDMHwxf8lhRFeWlMpcqQj8WdVe
	 VukiE+BtzbB0oVmdlsMLHKNA8DlT5ftQkOrwHpRHQiLzZQi31zZbb2SGe0QUtupGB7qlD
	 kGdVvL6gZI9fFq3rTw3eJXcKtqfkqehhu3n2QKQCdnlhPlR2Vfd3krgLBInF9aKfc8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nf/i61ye";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B17606A336;
	Fri, 25 Dec 2026 10:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf/i61ye
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798194507;
	b=2h0VCG4rnMeaMxDwy3Ip4C7hWQ9lc0FZlUoB1WHNIY+2jb25U0gcLDXu2y8UHWxYDCAB
	 AXd2QhillK5UbJlG84tomqaH7ogmQ1okNxUTmnn1J3LOE2RSl4wWFxtCHkeMMxfYTYe1b
	 QmFcP59IKM/iVdrK7L0UZyUEZlZFp5rGERbHUPZv1NLDKhHFuTsAmBrhB8YwTBlXYXyTW
	 8dS+WGIaG2nsQXeBiGePQThes3LRPSK8rpeVdCX9AvWie8eO0Fs1ohcu5JTNvF1xBVX3q
	 Cx/j5mkchxTfHgusC4HpA2UMERcLdAY/BnSukq5WuRpJ6Q6Dqri25TzQ6ltWwV+IURQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vBWQsRPyI7pnw/7YSApwuiYNvKCPeSPw4so3RtVCZjo=;
	b=r4UZnC3Kn6ARGSXDZkdvIylq7defxJ56MczuA7w4IfCdvMXxTS14gZ3IjllEXhrcvcY1
	 dqCj1aensg8JmDYxVTBzSqtXe2gVEKljGgKgjuvzZtxBo/KJ2mJqAo+cxxhb09zqhXptZ
	 X7TEmKVr8+sTtfaGbtXkMpX7xNMI5WxXYdXZwgRQJnCjSCF/ZSpz/N2o+gWoI45yDqHan
	 6NjowS2qP/tWS61RcdBf8O7VUh9DOAcoPLsJcAKP/5VD5ODHQXq8WP3tZ6o913Wlks/pD
	 ETdRT8YUvQ0ATwHE41oFksQgfgWDFF7oUHvGi/2LxgrBlbhjpHPNLkcWEgEmhzuGytA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AFA11F000E7;
	Fri, 25 Dec 2026 10:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798194507;
	bh=vBWQsRPyI7pnw/7YSApwuiYNvKCPeSPw4so3RtVCZjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nf/i61ye1nA6xQfCkJ5bsH0KbIh9OuJpq61wJ+ZlhNR3bqiLmSaec0prTjZNhk1+9
	 rVMcE/Ep5UDJJQ2tb3fXWElTYXTKlar8jfEJ8KIA9tuxnJbbmr/Y8Qf55zdYnX0doC
	 ePGIbspTOIrCitdIdkbkHmor3dvYvh5FMnF2CfiV68aKGwM7F1DuqxFETNl5QpY1G/
	 ICcRVwskchBr2o4HUNid53UohBa8yrF5ZGQY3HofXeRU0DxoIqeyci042hhmRwciey
	 YB172XlZIg0Au8sC9bdVonng3Jrm3OWre8sWH7nQjEy9+TjmmHCJJwRiJKB3OzcyhA
	 /VCTlZz6pPh0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E60C357916;
	Fri, 25 Dec 2026 10:28:25 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 11:28:17 +0100
Subject: [PATCH 2/3] arm64: dts: qcom: sm8550-samsung-gts9wifi: Switch DMIC
 supply on demand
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
Message-Id: <20261225-gts9wifi-microphones-v1-2-eb9857ca21d5@dxdmail.cc>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194504; l=1568;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=HuzHu51/S5iKNgjBLk6VSU2YcnW8G6Rm69c1e5+b3po=;
 b=UP6+iM7PBvv93nPQ1MfFs3encpTRrO/anVn7XW09yuGIEq6bSIv7TaHsDEgJFRJnQpJSN2tCu
 vw181pgdK0rCTUZbq5EtlG4emqvr9PH0pkrnH83prEENa9SvkKMyXJQ
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

L10B supplies only the microphones, but it is always on, because the
audio routes to it are missing. Add them, so that it is only on while
recording, and drop regulator-always-on.

Fixes: 095234e83745 ("arm64: dts: qcom: sm8550: Add support for Samsung Galaxy Tab S9 Wi-Fi")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 81914e916080..d197f28d28b9 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -131,6 +131,9 @@ llcc_lpi_mem: llcc-lpi@ff800000 {
 	sound {
 		compatible = "qcom,sm8550-sndcard", "qcom,sm8450-sndcard";
 		model = "Samsung-Galaxy-Tab-S9";
+		audio-routing = "VA DMIC1", "vdd-micb",
+				"VA DMIC3", "vdd-micb",
+				"VA DMIC5", "vdd-micb";
 
 		pinctrl-0 = <&tdm0_clk_active>, <&tdm0_ws_active>,
 			    <&tdm0_din_active>, <&tdm0_dout_active>;
@@ -336,13 +339,11 @@ vreg_l9b_2p9: ldo9 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 
-		/* DMIC bias, not switched by the VA macro driver. */
 		vreg_l10b_1p8: ldo10 {
 			regulator-name = "vreg_l10b_1p8";
 			regulator-min-microvolt = <1800000>;
 			regulator-max-microvolt = <1800000>;
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-			regulator-always-on;
 		};
 
 		vreg_l15b_1p8: ldo15 {

-- 
2.56.1


