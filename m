Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978751;
	b=qc5SgJ2QuyllqGIJOZI6rsHiCFAfBxws029l/G9274CWznwRGc7cfNWQUFk0QGyxtUJP
	 Nburkh/PgkbpO3iGGDjluLo7A8G+qK2WTIyVM6H3Ck7/qILBl5dD9RxDd9IvvtKC2LzJ7
	 VxoV31dgJ5WiLRPYcURf03ZlNH5V3fMQlpyB8rzH1uow0oUB1zUJfpZZApP/TQUWAsOKU
	 E2BKJkvqvlfpowdpQ230ae4wO1pQSbwOPT52phILeYgpDhX0CsoYJlnpur+9mBM27qmMt
	 lAcK2tZfcw8RtgKNUJitk+OhvQd82Pf4bvO44AVVCUVGWwfTT3c0NVcz1a3haj+NdqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N7pl/fYekjZ8kz/pVUlECTbiOLQaSo9EJcMPxklh6lw=;
	b=ED8+YztFi94Na2N7PIc9WutmFG6Gh4Vt1opdZE3CweGtdQkI9i4qgLqzeKETJtburHod
	 mXr/Q4oWxPbM3to4En7UA7NLrUQjYWsCaDz4oSrb6MvbmDHAY6q/M8cJ5eZ8SYhHY3Fkx
	 reubYZ8lwQ4tgIjY+f5njM7eEZE/Ef79m95gjQAngaNdzSrfQqxczE5K/dRH15QCjxbqi
	 pAyB9cVwACv+23oC24VPKunwYdU243Q+tLgNWOvb4eF6HRZyaJwJN4YBT7xqZptm78Db8
	 cQOtVh60sHGYNB45NIMndTxpVHNIYPLqF4ggoxqbZ+rCcgYRMGjsJsx8RlKo2ZblkbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OM9n/c2g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0A5606A336;
	Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM9n/c2g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797978751;
	b=XjgaU9umZj+0BdGLvfvijgQV6sf/sx8BKaKU1asJcY+w94VZ27SYQPR2nfvtSXXFRBNO
	 Fc+f4PyxODGkmKu3Df1B/lVzxZkc/145+QGuJvA+EQK19koIL5f8kGvHTiuQwQEhqwmnD
	 L60WB21RQG3ddAkywuGlI5FIvAbagKAfSuGBPfoWxfuF1HskNIzkYDRvtgArpTwRr7g1c
	 d2nIDdpo0fB6lYrQ9ToMsYHxfLzmU8lFPYKW/xZEolPsQ2qG/yZErJpFTVbAjwIu4nW2z
	 tbH+qGuayhQknv4yeZQgag0SA2hEwhTBXwAjcTR7H4XJXYuqlpmAkdiMTRMA98nYHZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N7pl/fYekjZ8kz/pVUlECTbiOLQaSo9EJcMPxklh6lw=;
	b=PeRl31X6XvoyB5LPMr5/aBUzRPaCyiG2u9hOaH2DItv9FIkIbo8WAnrXT1Fajq9ZlMAR
	 VQc3ztsMT1U+sBrbD4huen011NcuB8oLsyHzMDoe0ej9a28y87EL7ZkaBy55qcx6SKFFt
	 kibOhej4AW9A5GQZO9eioLIkC98DUqo6qY3BJSNfw36z78Tkm3SZXdLBCaqlCNklEczMl
	 2HJDu3zPhI/3uxs52CYLeQcGPbqvgaxTdeZYZZLAsW0YLiYHWwsPVKBsoErAgEijiCeou
	 efJ4OSzqJVW2s3KwCaIQe6YUN4KpSJonzmP0IQ8MCvGhmtAm+Nw9+AgY7kkcGnXTcuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DDBF1F000DA;
	Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978751;
	bh=N7pl/fYekjZ8kz/pVUlECTbiOLQaSo9EJcMPxklh6lw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OM9n/c2g0ivGgb9FkJ1Q/EYMWU3Sg9/DtszPD2OwmW94otLjJBhe+j9gc8Z+B5O41
	 D8Bigpri8YhoZJjl762OyBE1Xot0fsGGje4bG/3TXF48LxS+n2uiY74Ytc1fCFDVRl
	 ZEbtDxzEAPhym3lr+Jb2hh7BmN2GCOlil7/ZZbIKhmbdZxLWS9v/0L2S9Tg1XOIXm5
	 Oi1j79vRkxm7TbX4VjCPnd00WpJFcXnTgo9MpSeZaWQrtRXfVW6BRbjkDcMarIVm8i
	 Y05iUYC9OVWCR+dCr85ge2Gh9V5kGWd9yGfnzRLG9VzKFOuBOINHtv9KoOGIh2S0ky
	 bmrEWg5maPhzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13A0456B63;
	Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:50 +0100
Subject: [PATCH RFT 1/7] dt-bindings: display: amlogic,meson-vpu: add
 clocks and clock-names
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
Message-Id: <20261222-aml-drm-to-ccf-v1-1-da0a6effd5ab@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3628;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=GN0AFafFdoOGC+nKwFTA7PDI2pIAJu5JkrneEEJ/fx8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr5IuY0/mTdXd+0OZ5lRV9szJzvl45HVXTOAiL5Zra
 aeusqzpKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZS0crw33mupTtz7Mv9KzcL
 Mc/P1d+rb/tYICegfOkqsavO+4wMdRgZJoVwvrUIvTuPK0ctiak4SJXTU+S/teQXaaWVz24e22/
 LBgA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The VPU driver currently programs the video clock tree (HDMI PLL,
vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
through raw HHI register accesses. Converting it to the common clock
framework requires the VPU node to reference the clocks it configures.

Add the "clocks" and "clock-names" properties describing the 16 clocks
the driver selects, reparents and gates depending on the output (CVBS
or HDMI) and the video mode, and make them required since the hardware
always has them.

The driver keeps looking the clocks up directly in the clock controller
node when the properties are absent, so older DTs keep working.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 .../bindings/display/amlogic,meson-vpu.yaml        | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..285d1b7f4887 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -74,6 +74,28 @@ properties:
       - const: vpu
       - const: hhi
 
+  clocks:
+    maxItems: 16
+
+  clock-names:
+    items:
+      - const: hdmi_pll_dco
+      - const: hdmi_pll_od
+      - const: hdmi_pll_od2
+      - const: hdmi_pll
+      - const: vid_pll_div
+      - const: vid_pll
+      - const: vclk_div
+      - const: vclk2_div
+      - const: vclk_div1
+      - const: vclk2_div1
+      - const: cts_enci_sel
+      - const: cts_enci
+      - const: cts_encp
+      - const: cts_vdac
+      - const: hdmi_tx
+      - const: vsync
+
   interrupts:
     maxItems: 1
 
@@ -109,6 +131,8 @@ properties:
 required:
   - compatible
   - reg
+  - clocks
+  - clock-names
   - interrupts
   - port@0
   - port@1
@@ -120,10 +144,34 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+
     vpu: vpu@d0100000 {
         compatible = "amlogic,meson-gxbb-vpu", "amlogic,meson-gx-vpu";
         reg = <0xd0100000 0x100000>, <0xc883c000 0x1000>;
         reg-names = "vpu", "hhi";
+        clocks = <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+                 <&clkc CLKID_HDMI_PLL>,
+                 <&clkc CLKID_VID_PLL_DIV>, <&clkc CLKID_VID_PLL>,
+                 <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK2_DIV>,
+                 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK2_DIV1>,
+                 <&clkc CLKID_CTS_ENCI_SEL>,
+                 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>,
+                 <&clkc CLKID_HDMI_TX>,
+                 <&clkc CLKID_VPU_INTR>;
+        clock-names = "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2",
+                      "hdmi_pll",
+                      "vid_pll_div", "vid_pll",
+                      "vclk_div", "vclk2_div",
+                      "vclk_div1", "vclk2_div1",
+                      "cts_enci_sel",
+                      "cts_enci", "cts_encp", "cts_vdac",
+                      "hdmi_tx",
+                      "vsync";
+        assigned-clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
+                          <&clkc CLKID_CTS_VDAC_SEL>;
+        assigned-clock-parents = <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL>,
+                                 <&clkc CLKID_VCLK2_DIV1>;
         interrupts = <3>;
         #address-cells = <1>;
         #size-cells = <0>;

-- 
2.56.1


