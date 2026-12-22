Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978752;
	b=MJES6qz/RuRyHq3Xmzy4DBqUm5PO55AQJFZyW7X8H6/6/2zdmExRkaBQdK5j3JnMvyiD
	 i50A7zStbTZbFlvsLak+sfc3/tmTgoqsMSjvEFIowLndavCmMrz/9TSG7DOxYVFC7GPVT
	 cRH2ckzhYn5+6Zc8Y6dwkHQ8/r9zja3QsnFKxcukZeha6qd02eiHC0cqjlVBW/utgLpwO
	 apiAejb8YlVxBPwumgNukreuixGK/+XJefo/EZIoab9zLJHdDWkVrxI/g//0SymeZ1o/a
	 +clRYUNrzA05dvKJS7qwzs70snZSpd7WvCMCbiUpu283FbpCaBy5NHrQUYPZSMtD3/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rrxpk2zCoIWZb5IfhQdzlLvTz5qQ/WFrfKc0V+EzO74=;
	b=XuEz6XX9jN9DL+riCwM56AsYeLpZP12Zvkx5u1SNA/zDezSdaTgAr8bn0Y6TuKbVUSHN
	 m7IpxdlieLhRdz2h8YKlVhBrA5JJCNFz/IXLppq9otyDfnbGhD+rHa9AbbzB3uCx/RhR1
	 37M0XYExKh3E91sVxr0zwVrtzQWIJhGQWXELOhDGBnYVvxWlXLaHtGt0ebL5A/rLTzKcr
	 pPPDeTt6tlbRucDz8g3PjiWq8b7knTNnEIpwAhdelwtGpZmDG134e0btkmeE3LTT+o+QR
	 zpFjkTPYgsrRwXLeUExMgO7IEsNVHE3Xi5oPxMF3dewQ5XrHjzH14/mE6dsXePXtbvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOuR3Oz7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C7F606A686;
	Tue, 22 Dec 2026 22:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOuR3Oz7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797978752;
	b=gCCgfgg1hy3RymPJlBgT0m9AjI7nzUApgcDoNh4KPT1zMicieSNhOf7OVL7FUE22lMX0
	 zSg+2pU388P5EJuYQl92RdJ4OsW2fW7TydHGeXSzHkIrxq1TZOxGK4t91rSriEBb2KUJb
	 dllQrHoOvz74lRyjgpVD/D3nxbjCHa07SOOq0jLVPO927G0j4IDxkkgF+HO+tno+DIjC6
	 7l1sCfi8WyfY4dot8K3pzTZ8Kp2YwyIzdeBgL2SrRsDTnskNoXu0eDTFPhOZPeG7/G6Kl
	 kF60PkCWY3gCfHAlwzJm2Ea+HgKXrMiUd8HCMo5lsv6I4kBRoEma7XO7dVgk/8PtawQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rrxpk2zCoIWZb5IfhQdzlLvTz5qQ/WFrfKc0V+EzO74=;
	b=N2prsxlhigdyc5aJEdzjgUre97Hu1foeKmvSgHG+L+awCN1Vz/Fss7R14A9TXZVEPG/j
	 r4WHrOswT/80GZCxKDPWbtlfuUdut27uzFC5lp7HFh77FipRje4V3LPHrtBVXLuY7s39G
	 vU7M4Ok2e3yCRFuRE/vE/F8kioSEthFk2qSux+pgRiIVOVzZDFLsUcpi/v5WvpNxkFHWU
	 yLGu+yQEvb9JjhBZGkPAFNUnGaOMaixCCCWr8XMQdWnggByEDPsg0zp5zTZaxY6snikTR
	 6XZ4j8OaaF85TtiehykGGQJCk8rF9KxMdb9Ni0GsglQyyPkgPLN3USLFoT6MKuEjSNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7677E1F000D9;
	Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978752;
	bh=Rrxpk2zCoIWZb5IfhQdzlLvTz5qQ/WFrfKc0V+EzO74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JOuR3Oz72aEtwnpjdfPM2HG0Nw406zett1CKCvH4G57YxyFmMdcQkduJaH3sVvE5+
	 D9hxrO+5lRvlLmDHGH8V9TM/Ug/Ch9BE4lM+hekfqsl6u5SxJOs27M+RMLu1Yfubh0
	 YyRTBZzYHKsGrblcJ2ccJE5QoFdYBYcwj4jB4fJ8guaZYANM9ACZedp6pXxWILEULq
	 +GgV/vpsQ28qXL6G5GCneYFYdtrmvuMirWydqXwYUIyFrEOMPyno/EJXdvkYrWp3TS
	 DMO1CJdFXuCbKvqwg2Cdw6jcBkhvUo0jHiK1XKu7EsDbRgfuZx3CPwJmWJgPPQ5D3I
	 RXKA4rx0V2ggg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F30FB56BC0;
	Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:54 +0100
Subject: [PATCH RFT 5/7] arm64: dts: amlogic: g12: add VPU clocks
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
Message-Id: <20261222-aml-drm-to-ccf-v1-5-da0a6effd5ab@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2029;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=6G7xWzO6YvZS0ibyhugOFTIcH6M0tdwUkIt1Nv1U5lM=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr8qgXREtaZZnpf/a/a0KeB5Wd6eptO75asfT8ipBB
 w0ecrp3lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABM5u5Dhf3X5tpo4T22+FzOX
 RtV6nwk70uFgK2PvovZ3/5mVU7kdTjIyrPw4I1a9ZbLbRBGviXmLbL9cO+3zePK5v+d+lBrwpMw
 U5AQA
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

This covers G12A, G12B and SM1, which share meson-g12-common.dtsi.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..ad6bb5d9e052 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -2172,6 +2172,30 @@ vpu: vpu@ff900000 {
 			reg = <0x0 0xff900000 0x0 0x100000>,
 			      <0x0 0xff63c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
+			clocks = <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>,
+				 <&clkc CLKID_HDMI_PLL_OD2>, <&clkc CLKID_HDMI_PLL>,
+				 <&clkc CLKID_VID_PLL_DIV>, <&clkc CLKID_VID_PLL>,
+				 <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK2_DIV>,
+				 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK2_DIV1>,
+				 <&clkc CLKID_CTS_ENCI_SEL>,
+				 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>,
+				 <&clkc CLKID_CTS_VDAC>,
+				 <&clkc CLKID_HDMI_TX>,
+				 <&clkc CLKID_VPU_INTR>;
+			clock-names = "hdmi_pll_dco", "hdmi_pll_od",
+				      "hdmi_pll_od2", "hdmi_pll",
+				      "vid_pll_div", "vid_pll",
+				      "vclk_div", "vclk2_div",
+				      "vclk_div1", "vclk2_div1",
+				      "cts_enci_sel",
+				      "cts_enci", "cts_encp",
+				      "cts_vdac",
+				      "hdmi_tx",
+				      "vsync";
+			assigned-clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
+					  <&clkc CLKID_CTS_VDAC_SEL>;
+			assigned-clock-parents = <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL>,
+						 <&clkc CLKID_VCLK2_DIV1>;
 			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
 			#address-cells = <1>;
 			#size-cells = <0>;

-- 
2.56.1


