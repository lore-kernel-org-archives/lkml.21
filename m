Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798660282;
	b=xFoPwr6bvxSRbOboWQ7GPaiVg5XA89UEf5vhkh0rMfl4sMOy071IDgqZJ/NfEkjSb59e
	 gWIrUuba1BCffM3DefR862Q+8LgvwCURUV5zbrfuL9Zi1yofLGbC8wea0E9VVTU9hq7E2
	 +arFOZAJO4QIwNOCac51a6nXVxG1m+jX+ORJgMjY8/YoNkLGjAJU3UTbqs0/Nz979oVo9
	 plo8JxMsJbcb1XjUF9kY8iXCZy8FRRxxtM4HZfqJ67P9lDI2jcK8pI3AChq2cc8FPwpm2
	 VTAxnwr7USxC7xqkQFfx1TteSh9p6dVkIWKchwO/a15oNDvGLD10KMAhCp6wbHlk/xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660282;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZIgF/drHeQDsCbm2uFYGioy/shOIrXXsgVAR2Gnbck0=;
	b=xqHl8RvaikmnUgbsZULnOk2lcbwvg2R4+q+DxJ90Ml991jGVUrNVckeZun4JHEiyH2SZ
	 B2gdbyiZQZTZD2gBFqVQ7hkEFxQcdWEG/4vu7Exshb7/IdLoV4+0kka9A10cnpFXy/ONm
	 1fM+iNCT9WnOP/V6ZyMf5ltCLOoJjwcIXMOgZhT/HA4a6Dds68z0SvlKkGgF++UKVMfbU
	 XBu3WEJNq9HRyDBDH/PSxnmcOxpGFa+m7J3AVLT7K0NoOx36l1L3i/O4iQcAE4oygGQDF
	 Dz2o078Opr9JzyIKD0+44k04+HsR7ATSxJROI0nRlQqNDg3GWWN6re8ri5JYaSDC9jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNuiDHuy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7A8606A6A6;
	Wed, 30 Dec 2026 19:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNuiDHuy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798660282;
	b=uShYHBKERfJsGGNI83xCAqE87C6xlVUaHIAZ25vrqXupsHNTJ3jphQX2iKmMZWdEXOtr
	 MV/O9bEJXoDfpdNgY3bgsH1No70fr3cn5qZh/Ysx7cIJ1q0yqwKbJYStyaWGJ7G49M7Ia
	 d42WpXxp1qqR/xe1GM+5UZDmx8rxtldMQ2O7AODWAjtAoWHhi5GTsMZMXmwixdcOn2yQn
	 ePe1tELE8/u0ZxBxiwLUpbB8O2idPUcC4zdGSPU2Kl+nyyzuHmFF/Gh0BxQxD3n/nXaoi
	 IpsLDcv+EoqIMTEz0tlzr4cE3ZL40RtDosLhUUF+StuWAknxv5wYRVrsT6VCm3BfiGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798660282;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZIgF/drHeQDsCbm2uFYGioy/shOIrXXsgVAR2Gnbck0=;
	b=k/pckDGmyfiFQ6BOT/ligAr7b93VD9+pIrv0uBoyC9stpq6VP7uWaht8pISX1sHGZNmU
	 Qc9diLRYOy1HAm/Pt/G7hDe50sfrJJAHayoWRbYDcpY1Cg4iZdTsCr4gZnW0OqGAb/gct
	 J7I9wH8frz+9G1V6A3Nu1aGYyqrQxuFOSsPfKwdEQSTPd0uKHfb9NUZKALi3Z+XmDUeqC
	 ZeFohODMgPvIe2hMskGQw++XyI4xPGZJ6xXAGp8wAw3RWabTvJa3+vOpzdEGoDh+mfYYm
	 9qLs9X7EmtHpVJWOnnCjehTvKgG9UUoD/2EV036dFWg+jUrwAf86HiuZjaRiK5xTgJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38FF51F000DD;
	Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660282;
	bh=ZIgF/drHeQDsCbm2uFYGioy/shOIrXXsgVAR2Gnbck0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BNuiDHuyxb8Cbm/D+7kecKrKfLZcGF6p3K+cr7aCZbZWKwBwtzihKbhKjyNEIpl5L
	 JiVOLt569TIpyH2ettsO3vL6vvfR5xA99G4Ut/yII7udw2hEALEqnuR7NOCKexp+j+
	 1BDsRg/xW9ZXlwl70Lz7l3GUWF90XSVAgvq/QNOxMPjBqY+HX4XwcK+9QIknmpvSgG
	 Zu10zDrojPFl7QIY4gnq23NVxVbJlI9zzyqS/YNm6NgcFfofky4r4er1p70Vdv+lBl
	 ZIL2/TU5a+E6ENriazREBenDOa0jzOFV4SzDw0WwtIjOPIlH7KKYRGU/xF2rl81/Y0
	 tXNbUKrZ/OUrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B314958C4E;
	Wed, 30 Dec 2026 19:51:20 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 19:50:19 +0000
Subject: [PATCH 3/4] arm64: dts: qcom: msm8996-oneplus: Add the display
 panel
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
Message-Id: <20261230-op3t-panel-v1-3-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
In-Reply-To: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
To: Vladlen Grachev <webholt@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Yassine Oudjana <y.oudjana@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798660278; l=2887;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=k6IxAnXkLXYJ9kr3JYjbFUNA/twwsdy4l3DBoHXVRsc=;
 b=jldwqhLr6cQnTQ7IyFoT73eeBHmk1jHVNTD22tfnUvSlt7ftUcBhQKC4C87fjm28lI+nsAaf5
 frx0MP0S2HyBg2fqak/gf8+LfvX7Q6MsANlv3yroHo+KbPH62YTlFop
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com
Content-Transfer-Encoding: 7bit

From: Vladlen Grachev <webholt@gmail.com>

Describe the DSI panel and enable DSI0 and its PHY again, now that
something is connected to them. Set the panel compatible for the
OnePlus 3, which uses the Samsung S6E3FA3, and for the OnePlus 3T,
which was made with either the S6E3FA3 or the S6E3FA5. The 3T dts uses
the S6E3FA5.

The panel node is based on the one from the msm8996 mainline fork.

Link: https://gitlab.com/msm8996-mainline/linux/-/commit/3f7e1778d22dfd098a85bea3df258289a0ee28b6
Co-developed-by: Yassine Oudjana <y.oudjana@protonmail.com>
Signed-off-by: Yassine Oudjana <y.oudjana@protonmail.com>
Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 .../boot/dts/qcom/msm8996-oneplus-common.dtsi      | 23 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts      |  4 ++++
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts     |  4 ++++
 3 files changed, 31 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
index 546ca9fcd9af..bc71e523f979 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
@@ -189,14 +189,37 @@ &mdss {
 &mdss_dsi0 {
 	vdda-supply = <&vreg_l2a_1p25>;
 	vcca-supply = <&vreg_l22a_3p0>;
+	status = "okay";
+
+	panel: panel@0 {
+		reg = <0>;
+
+		vddio-supply = <&vreg_l18a_3p3>;
+		vdda-supply = <&vreg_s5a_2p15>;
+
+		enable-gpios = <&tlmm 26 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&mdss_dsi_active &mdss_te>;
+		pinctrl-1 = <&mdss_dsi_suspend &mdss_te>;
+		pinctrl-names = "default", "sleep";
+
+		port {
+			panel_in: endpoint {
+				remote-endpoint = <&mdss_dsi0_out>;
+			};
+		};
+	};
 };
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in>;
 };
 
 &mdss_dsi0_phy {
 	vcca-supply = <&vreg_l28a_0p925>;
+	status = "okay";
 };
 
 &mmcc {
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts
index 0bb9e3d8f714..211af9708841 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts
@@ -39,6 +39,10 @@ &mss_pil {
 	status = "okay";
 };
 
+&panel {
+	compatible = "samsung,s6e3fa3";
+};
+
 &slpi_pil {
 	firmware-name = "qcom/msm8996/oneplus3/slpi.mbn";
 	px-supply = <&vreg_lvs2a>;
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
index 1d7b27c5aff6..ab47d95467db 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
@@ -40,6 +40,10 @@ &mss_pil {
 	status = "okay";
 };
 
+&panel {
+	compatible = "samsung,s6e3fa5";
+};
+
 &slpi_pil {
 	firmware-name = "qcom/msm8996/oneplus3t/slpi.mbn";
 	px-supply = <&vreg_lvs2a>;

-- 
2.56.1


