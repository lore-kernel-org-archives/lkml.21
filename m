Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978753;
	b=ymDvUm5QO0t1/Y5c47NJxSFhih+/WR198okLFA+shUnWIVmTLLVi1KZmaVT8Udtwcejr
	 cWPGsR73+JqvBIxOVCKhtRbF4lars/uZ5XfjHOjcKxiwUfUXfLEO9mvyXHu7ohDRePXAR
	 o5GiBsWgKBnUtfeIwKpvN7pMjIzKWnY9knYNEgdId6Q0hDQWCPb48zuME8+rzDCg0iw47
	 Vx5SEYHHjVmMImYoWtNpGrrZV2gt+T59LkXiXTfVjrDYaeNWtI+cFA8smG2ZXW7vrqX3x
	 tbJsEiKFxsihUh4s6dffqDWlqXUZt+GQjdcZpg3YFqyQPAdhCyrFI1KdR46UZ7mF1Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978753;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V7SC4t4T9BTq7BuqGMILPLUw3nWBGEyRtLjLlUQA7D8=;
	b=y5+k+34kkXTnKq6aFyguFlezoliCDoF/Yi5Fyb2ByaP7dXIlpSl+mQXwvn/MzREIxpdl
	 b7xctyc/p70OM2+lpgvK0f1mHJQcVDdcx/4LljNzeoEg6am8bE7MVfWAcwTKhm4dXTr8I
	 0Fhn0gDZ6vBG2+fTv2Ujcc2BaIHFds/kSGeB77wRhuw3JAJm/aDVWr54YKs9rO1XVx+TV
	 UFxIR7ojk54NrAjR0Nxi1cLUk/K6uVl68tfY+/9X6p6z3rVDnofBPNcxT36HzdxrW4Iz7
	 8HEo7xzoyMYAhzIJ/g6OGVRyMOV973f8lIE29yd7ipzjpZQg0V/KcG3NxlzqTPGTdJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osInfgZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47448606A68D;
	Tue, 22 Dec 2026 22:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osInfgZm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797978753;
	b=uqRwlNbrUT/cdR95OS3/JsXzbY6ypNfDhvo6wSIKRlvx9ZsFKgEGKU79y0gyplGhXTQc
	 64t0a25KI7uR2HU2op35JQdi6me/94cVbdM9Isa+jqb3P3WKqwLIpkWgqbEaCl8QrJxUe
	 GrpPHqchR+E1eRGBOXQgd9jw5EvNOO9RWN+de+jMueB0nu73bXxgxTe6dokFeDYNZNASX
	 CE9jKvb+HDvjM7dgldFEsL4p/7CydysLUP0fNIHJ01/nn0WomlIoh/g77/FeRiXVcWIvG
	 i5V9zZbvbd6qyNXhAkbiM+Y8DncEqAwuz1yRflTBC+qQGRppLuLQYxjH6M1lPISlxjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978753;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V7SC4t4T9BTq7BuqGMILPLUw3nWBGEyRtLjLlUQA7D8=;
	b=pNEJavK++MnEYqmZh8i1sBMaYf/cfCz2pt5x/GIl92yHhAru3CnUF3b8y8rKks2bi+vg
	 Fyfd1XANsvPx8xAR7VXjlj5gBytovp+Gp1t2uzGxjN7QnnpEcUGVmODRUH372x8W9I11u
	 TXkQ+5/6G5tKlLClB9gFB/21A6LDaZGaKRHEmvwlkSGH27+UPRYuV4r+DogM/fUBQ/MkK
	 /gNZ+yu4XtRG54Q2KwvZTv46sA1tKt+tvaTiHfrdDUgnb+kVeThVBvVVx3uRgMOV5fXMe
	 GqppGx8mQ5412QQaS1HGafv+VQY4SNvNNW/qBYLD/3fdXhg1fkyyVJ7irMGE/ggvYCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1D0B1F000E8;
	Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978752;
	bh=V7SC4t4T9BTq7BuqGMILPLUw3nWBGEyRtLjLlUQA7D8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=osInfgZm27wIUYvGmcBq/bg1JcNiuAvcGr1F0zVjiZVC7Yf0hON3uXATbcieBeOMd
	 ALMxmdnTUF46BbOjKOB705avyDHtSj0raX/glwBtsiNshtK6t4X5d4EBcMFI7euzvP
	 Xh4ZaaXMBFU8PPZkP37GaR98Dt8rkDDxXFDkpfZlb5dyJ6djasV671NxR2vZZQmNIM
	 ynyUdhGEyF5MM1fBAUTDOx/rJ14csIer7nHhB4XwG6ecO3sM5KuC5NRQTXxwKG2Slu
	 OHkPfmRhkMPylnqWfxBMvM+XJp8ZdHhIEpfYRMfKUqiRWgf8IgPejBdUWNfhkaNQP4
	 a0kJMhWWowrWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C51B56BC7;
	Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:56 +0100
Subject: [PATCH RFT 7/7] arm64: dts: amlogic: gxl: add VPU clocks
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
Message-Id: <20261222-aml-drm-to-ccf-v1-7-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
In-Reply-To: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1790;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=Fg+8jvXB+ew2qsUVJ/bDqiEzUR3eJoOEyXctjjXlp2g=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr+q+n1N9zHPMTgsfEFatF2NnLzOcbjrp4oLoj/umK
 lb3fbPuKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTAC5ym+Gfxn7eNMfHRVaijgY5
 t7qZv+38uEc6YV73Rf+JKwTEHXbaMDI8mfX1XmLdTJ+Wx09yAvNPM947YG62MObWzz4RNiO3hbO
 YAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the video clocks the VPU driver configures through the common
clock framework: the HDMI PLL chain, vid_pll, the VCLK/VCLK2 dividers
and the ENCI/ENCP/VDAC/HDMI-TX muxes and gates.

This covers GXL and GXM.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..3bbb88252b10 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -965,6 +965,28 @@ &uart_C {
 
 &vpu {
 	compatible = "amlogic,meson-gxl-vpu", "amlogic,meson-gx-vpu";
+	clocks = <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+		 <&clkc CLKID_HDMI_PLL>,
+		 <&clkc CLKID_VID_PLL_DIV>, <&clkc CLKID_VID_PLL>,
+		 <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK2_DIV>,
+		 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK2_DIV1>,
+		 <&clkc CLKID_CTS_ENCI_SEL>,
+		 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>,
+		 <&clkc CLKID_HDMI_TX>,
+		 <&clkc CLKID_VPU_INTR>;
+	clock-names = "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2",
+		      "hdmi_pll",
+		      "vid_pll_div", "vid_pll",
+		      "vclk_div", "vclk2_div",
+		      "vclk_div1", "vclk2_div1",
+		      "cts_enci_sel",
+		      "cts_enci", "cts_encp", "cts_vdac",
+		      "hdmi_tx",
+		      "vsync";
+	assigned-clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
+			  <&clkc CLKID_CTS_VDAC_SEL>;
+	assigned-clock-parents = <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL>,
+				 <&clkc CLKID_VCLK2_DIV1>;
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
 };
 

-- 
2.56.1


