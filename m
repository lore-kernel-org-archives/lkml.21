Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228897;
	b=fJ4XsmXww5ouWsXFNjuw7Pjbmh32C+IvULxhWBINHQN8PaLqb73qYeNcqqB6LMu/5i9t
	 0SeZnh/ieilPyG9OM7wNVF0dL8QqRlUu9N+ffUmk7rc899vbPDm2O62hYQSUOdkwoRhMS
	 MmoUEU17SATEpLfkupZjSALz/DAGYqCnwuupzYHxvT3dAGTUE9IyfAl70LH/Z9yuoq68d
	 sa4Zv5T6msqJMqKXv83+eFz6EWk9360GJrvqse7FooCWsCre0kwVd6n7a+alCB2a67cNv
	 rXA8RTT5IL8O587y/zgVGTPWJVvm3kmiPln/53P6JrMhxJB1IlBtKafGk4cRaQtjNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228897;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=KOV24W197M/sBtnpp/wt13Wo7ryTvGhGHHru/gcZJnc=;
	b=zsByg6UQ301jyzTkb7GZmRi/PVesx2PqyF6r65klPEUt6LzFbvDMtOfVm8XAb9NrNt4N
	 0lHB8j7knv/KUWGYpbltdTBAn6+QOqnJkTXad0BdzPw0E78u0Uz0zeMy/vQq3FhZldA7Y
	 gyPGdeESRwFnS7xjcQMjb+yrzHRntenbAd+6w4bPAkQNlnt8+qTssOEDUNCH4HcHnui/M
	 8O0LMxKwud/iB3W4okKMK+Icj2CIxB1mSvyp6pZvxR6TEmZsBQVt/upeaPWuRT2mnq1e+
	 f96kTwY03n7eFqpaEtKgucOQd5IXwlazWOZum0j4mjeyZ4SmJPn54mBV6r6GSC2gFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=DdxDP7dT;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA98A606A339;
	Wed,  2 Dec 2026 16:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA98A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=DdxDP7dT
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202162814euoutp023bdeefba9590df9655357d8104b78970~tfKmmLGB_0093900939euoutp02x;
	Wed,  2 Dec 2026 16:28:14 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202162814euoutp023bdeefba9590df9655357d8104b78970~tfKmmLGB_0093900939euoutp02x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796228894;
	bh=KOV24W197M/sBtnpp/wt13Wo7ryTvGhGHHru/gcZJnc=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=DdxDP7dTN9zuWgYMtIWhTfOCNkGNTPMwhytwzu2vtItJ8gLLgc4HmIqBoDxkZsAMo
	 nlK/I0NOO2AevwG/uWne5P+oQ20ZAJ5iTER3rJDMEPkDcSyt+vF8M6kAVxSnNhbaJ3
	 PApoDQAJk/t0TUYawLGU690Df74AjH1Z1LDkfUXc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202162814eucas1p25d3dc73505bd8e53f41755f8b6a3719c~tfKmUkNrE1064410644eucas1p2S;
	Wed,  2 Dec 2026 16:28:14 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202162812eusmtip2eb9dfddb2404511ac85678ca5d99c150~tfKkrEMex1198511985eusmtip2p;
	Wed,  2 Dec 2026 16:28:12 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 17:28:00 +0100
Subject: [PATCH v9 02/16] dt-bindings: display: starfive: Add
 starfive,jh7110-hdmi-subsystem
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-jh7110-clean-send-v9-2-6e546abf0ee8@samsung.com>
In-Reply-To: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,  Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Robert Foss
	<rfoss@kernel.org>,  Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>,  Luca Ceresoli
	<luca.ceresoli@bootlin.com>,  Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,  Philipp Zabel
	<p.zabel@pengutronix.de>,  Emil Renner Berthing <kernel@esmil.dk>,  Hal Feng
	<hal.feng@starfivetech.com>, Heiko Stuebner <heiko@sntech.de>,  Paul
	Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,  Albert Ou
	<aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,  Dominique
	Belhachemi <db@domibel.de>, Andy Yan <andyshrk@163.com>,  David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,  Yakir Yang
	<kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,  Michal
	Wilczynski <m.wilczynski@samsung.com>,  Conor Dooley <conor@kernel.org>,
	William Qiu <william.qiu@starfivetech.com>,  Xingyu Wu
	<xingyu.wu@starfivetech.com>, Sandy Huang <hjc@rock-chips.com>,  Manivannan
	Sadhasivam <mani@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org,  Marek
	Szyprowski <m.szyprowski@samsung.com>,  Maud Spierings
	<maud_spierings@murena.io>,  Graham Markall <hello@big-grey.co.uk>,  Icenowy
	Zheng <zhengxingda@iscas.ac.cn>,  Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Joshua Peisach <jpeisach@ubuntu.com>,  =?utf-8?q?Uwe_Kleine-K=C3=B6nig?=
	<u.kleine-koenig@baylibre.com>,  Cristian Ciocaltea
	<cristian.ciocaltea@collabora.com>,  Conor Dooley
	<conor.dooley@microchip.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4416;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=0+rVNAPWZBI8Vll/xNQsqA3tN6e8F/Bknl//bFgCCpU=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLuItHBjw1E56pmbV/udiSFcqsKx3vd+ga8GcFTNlVy
	uq0yqWwo5SFQYyDQVZMkeXsxmgjyX8MT8uPP/4FM4eVCWQIAxenAEzEayvDf/94U7t/r4QZv/yu
	DHJ5lBbx/NHxm5f+zl/VN6+vwDrQfT7DX+k7e4v9rmV8vNS486Ram+jGLRmeK+Q2x0598tfcePv
	EpRwA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202162814eucas1p25d3dc73505bd8e53f41755f8b6a3719c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202162814eucas1p25d3dc73505bd8e53f41755f8b6a3719c
X-EPHeader: CA
X-CMS-RootMailID: 20261202162814eucas1p25d3dc73505bd8e53f41755f8b6a3719c
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
	<CGME20261202162814eucas1p25d3dc73505bd8e53f41755f8b6a3719c@eucas1p2.samsung.com>

Add the dt-binding for the StarFive JH7110 HDMI subsystem.

The JH7110 HDMI IP is a monolithic block containing both the digital
controller and analog PHY in a single register space. This binding
defines the parent device, which holds the shared register map, and its
two children: the PHY and the controller.

The two have separate resources. The PHY takes the 24 MHz reference
clock and provides both the pixel clock, which the VOUT clock generator
routes on to the display controller, and the phy the controller uses.
The controller takes its clocks from the VOUT clock generator. What
they share is the register space, which the parent maps.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
Depends on the PHY series, which adds starfive,jh7110-inno-hdmi-phy.yaml:
https://lore.kernel.org/all/20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com/
---
 .../starfive/starfive,jh7110-hdmi-subsystem.yaml   | 95 ++++++++++++++++++++++
 1 file changed, 95 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/starfive/starfive,jh7110-hdmi-subsystem.yaml b/Documentation/devicetree/bindings/display/starfive/starfive,jh7110-hdmi-subsystem.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..8c5b0b4deb702371ab1ffb40ccdb312dda9940ac
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/starfive/starfive,jh7110-hdmi-subsystem.yaml
@@ -0,0 +1,95 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/starfive/starfive,jh7110-hdmi-subsystem.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JH7110 HDMI subsystem
+
+maintainers:
+  - Michal Wilczynski <m.wilczynski@samsung.com>
+
+description:
+  The StarFive JH7110 HDMI block is a monolithic IP containing both
+  the digital controller logic and the analog PHY logic in a single
+  register space. It sits inside the video output subsystem, which owns
+  the NoC bus clock and reset gating this region and the power domain it
+  belongs to.
+
+properties:
+  compatible:
+    const: starfive,jh7110-hdmi-subsystem
+
+  reg:
+    maxItems: 1
+
+  phy:
+    $ref: /schemas/phy/starfive,jh7110-inno-hdmi-phy.yaml#
+
+  controller:
+    $ref: /schemas/display/bridge/starfive,jh7110-inno-hdmi-controller.yaml#
+
+required:
+  - compatible
+  - reg
+  - phy
+  - controller
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jh7110-crg.h>
+    #include <dt-bindings/reset/starfive,jh7110-crg.h>
+
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        hdmi@29590000 {
+            compatible = "starfive,jh7110-hdmi-subsystem";
+            reg = <0x29590000 0x4000>;
+
+            controller {
+                compatible = "starfive,jh7110-inno-hdmi-controller";
+                clocks = <&voutcrg JH7110_VOUTCLK_HDMI_TX_SYS>,
+                         <&voutcrg JH7110_VOUTCLK_HDMI_TX_MCLK>,
+                         <&voutcrg JH7110_VOUTCLK_HDMI_TX_BCLK>,
+                         <&hdmi_phy>;
+                clock-names = "pclk", "mclk", "bclk", "pixel";
+                interrupts = <99>;
+                phys = <&hdmi_phy>;
+                resets = <&voutcrg JH7110_VOUTRST_HDMI_TX_HDMI>;
+                starfive,vout-syscon = <&vout_syscon>;
+
+                ports {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+
+                    port@0 {
+                        reg = <0>;
+
+                        endpoint {
+                            remote-endpoint = <&dpu_out_dpi0>;
+                        };
+                    };
+
+                    port@1 {
+                        reg = <1>;
+
+                        endpoint {
+                            remote-endpoint = <&hdmi_con_in>;
+                        };
+                    };
+                };
+            };
+
+            hdmi_phy: phy {
+                compatible = "starfive,jh7110-inno-hdmi-phy";
+                #clock-cells = <0>;
+                clocks = <&xin24m>;
+                #phy-cells = <0>;
+            };
+        };
+    };
+...

-- 
2.34.1

