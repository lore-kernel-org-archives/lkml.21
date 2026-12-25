Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174217;
	b=OPU/3JYOYe0TTFy29Xk5p8Rhypt2rF3ZyeYtb4FVOKDYzQ9oG5jSqkr5jeSNOqosCo1Y
	 6Cu2mgawchdQThSDVQSn4wDkqK4Kd7UbPji2TzJQbF3wROja785LvFfBYmPAhYGcgNnBm
	 v4MlvyBuh84Aoekp6++YRJ2TrHuqOJDWEdkKI+zVusoAp864YRfTfM9L/xu4Dm0zBQ+/O
	 ydm7CmJnwbY8hQSBfYIcg1D6KNwderijFWzD627rHE++XByoDZ+b1OTikrCYlkk0Uty1M
	 ksoMhxLAeTTK6haTJ1RQJrIhL3SsdxR908pEXGm8PXzahMOkADFNa+CJUK2roJExVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174217;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=CQTYAVB79OLFsRVlsYtRbZHgbIOqmhBwOtJ37+tfwB8=;
	b=eztMjVce4sPP4VGzB6aLwo05JSdudDpkMMhPPMGdpwCcdME0IQdoOlIIHp5w8eIMAEm/
	 I7UDv9QDnPAsymm1Dr02x6smaJT4Bpif/PNsh+VWHvjq559ASIGmEfAEyOnYieq0rk6fG
	 JOXVPH1ytvHw2nYAVwmOoIOKkIeLg8ptGvVFam9fljcWeiiY/F8GWj06rPO/crO8RmSKx
	 H+9eAmm+q91xdrAXBuZSUFM5/lu2dfVL//kieV5EQtzImKd9xnEs2f2LPhXuyR9JUfYKL
	 iMhjXvjCObYfHMcTlqB2lBWvvGVfaGVbxfJdRhRptOL8+YLwn8Cz4iW/cV0C0BEmarw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D00606A31A;
	Fri, 25 Dec 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:50:11 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<cheng.li@amlogic.com>
Subject: [PATCH 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY support
Date: Fri, 25 Dec 2026 04:49:53 +0000
Message-ID: <20261225044953.2099654-2-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225044953.2099654-1-cheng.li@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
 <20261225044953.2099654-1-cheng.li@amlogic.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Add the CVBS DAC PHY node to the GXBB/GXL/GXM SoCs and hook it
up on the affected boards, and enable CVBS output by default.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi   | 7 +++++++
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 4 ++++
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi  | 4 ++++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb9..3689ba8e78170 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -595,6 +595,11 @@ pwrc: power-controller {
 					#power-domain-cells = <1>;
 					amlogic,ao-sysctrl = <&sysctrl_AO>;
 				};
+
+				cvbs_dac: video-dac@2f4 {
+					reg = <0x0 0x2f4 0x0 0x8>;
+					#phy-cells = <0>;
+				};
 			};
 
 			mailbox: mailbox@404 {
@@ -659,6 +664,8 @@ vpu: vpu@d0100000 {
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

