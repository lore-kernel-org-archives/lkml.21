Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434789;
	b=apRF6zYKrICz1yFpdFK3zAXA9JNJIc628Vn8d9+/l1tRNq6xSdYPX6RBL8kIHHQoKc11
	 eMo9yEi1pDeaBnkhncfJBg/rtoxO3mFe8PFnCuS4wUk7W1R4qPOXzHptuYaKc04CW2UPL
	 YY/fGi7AHsWG+2o6WFR9ovGoXy7LCktD6ThsuTB/qANRS+geS8EOrA/yv4JlzUJy53ScW
	 oRfdJYpDZZ6GcuqXbyHxSPlErojM6UpN7JWcpDbxFiD+W50fJW59heu7pq6rP1/Zxt6Kh
	 1pWLXLQo8jJjAmjm1+S+KGLGgLMBX5PnI8/xI/GDNH92/0cPl9auv39g/TvvpzdDt9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434789;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=cKspjvg/5IGFyuUrV3c3jtwWMlPOaD7A3IoIDYcACe4=;
	b=ubbyz1rgyZ8Vl22QFrsmEFWc4BpmpcsXeHMJDDn3TUv0DRNQuSULox6/oPFqYV0+P58t
	 o/CA416OFsjbRJKFRRlB+1OkOwlZL90UPEVRkvembR6dUYpLdlOrO4UxBzMuCQl5nHKft
	 EMv+F/3cx6tJkW1EeRixoSNxTF61QIwokG3VqFy3L6coSP4QN26DcYyJ4QiPPTjflC8Wm
	 r8TKTfNMZiZ4jKsEN9UPF94V3U/plM5zx6PLGz7ldfhYNGUSSD5RVYMKgk1blilIsyIHt
	 qMf0cOljwRRnIeQuWGKva5A9q9IA1o0r2wc1PWTR9DKKIKkF+7FZcPBoCHfwUQJUeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1A4606A31F;
	Mon, 28 Dec 2026 05:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 27 Dec
 2026 21:13:04 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v2 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY support
Date: Mon, 28 Dec 2026 05:11:15 +0000
Message-ID: <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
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
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Add the CVBS DAC PHY node to the GXBB/GXL/GXM SoCs, set the SoC
specific compatible on GXBB and GXL and reference the PHY from the
VPU node so that the DRM CVBS encoder can control it via the generic
PHY framework.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi   | 9 +++++++++
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 4 ++++
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi  | 4 ++++
 3 files changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb9..fc824fb2fd1ed 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -589,12 +589,19 @@ hiubus: bus@c883c000 {
 			sysctrl: system-controller@0 {
 				compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
 				reg = <0 0 0 0x400>;
+				#address-cells = <1>;
+				#size-cells = <1>;
 
 				pwrc: power-controller {
 					compatible = "amlogic,meson-gxbb-pwrc";
 					#power-domain-cells = <1>;
 					amlogic,ao-sysctrl = <&sysctrl_AO>;
 				};
+
+				cvbs_dac: video-dac@2f4 {
+					reg = <0x2f4 0x8>;
+					#phy-cells = <0>;
+				};
 			};
 
 			mailbox: mailbox@404 {
@@ -659,6 +666,8 @@ vpu: vpu@d0100000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
+			phys = <&cvbs_dac>;
+			phy-names = "cvbs-dac";
 
 			/* CVBS VDAC output port */
 			cvbs_vdac_port: port@0 {
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 71bdb66e4f6da..7fc4333e0967b 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -287,6 +287,10 @@ &clkc_AO {
 	clock-names = "xtal", "mpeg-clk";
 };
 
+&cvbs_dac {
+	compatible = "amlogic,meson-gxbb-cvbs-dac", "amlogic,meson-cvbs-dac";
+};
+
 &efuse {
 	clocks = <&clkc CLKID_EFUSE>;
 };
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index 59e7c6bb31e55..a0900e28a891b 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -124,6 +124,10 @@ usb2_phy1: phy@78020 {
 	};
 };
 
+&cvbs_dac {
+	compatible = "amlogic,meson-gxl-cvbs-dac", "amlogic,meson-cvbs-dac";
+};
+
 &efuse {
 	clocks = <&clkc CLKID_EFUSE>;
 };

-- 
2.49.0
