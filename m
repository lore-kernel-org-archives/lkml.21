Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434785;
	b=bsXxX6wQwaBna8VG3x7t/D/vasVNa3uH/moUr7myE6c0fDtA11aTH55efngkZgnLA81E
	 dANW/MZRSxwYO0tKM5vULCMkaly0oT+akooyajPZEvmo7D7KuDJy/JMG0nkRRxx3uo0QD
	 hhTKBRHj+2MhWQGFgPkv5dUKi2amciS6hWNsrYjfktewUgVjLurP8kIQrtREYQIE+G5OO
	 PRBfANseAEXAnhrA86xo/r6WTdace1+FqDrpxe++I83T9mK9ThYRNjE7w3Xn/e6OsVbP+
	 JEJmUXnaYRz3QxItDzFUhOe68fglAwmkVq6kQXGsWvosRXGywnnVtrguYutnjO8icDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434785;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=52Wj1CmTj5lAekAaDo/CzW48Y7MrdqsLeDqg4J/wNRI=;
	b=zy06CH4z7YHvlDiiYChHf3h+UrTNa2cDitxn5rtePfzR69nW0V6vgN1BShbAthdNMzQE
	 k76tEEczc10oNOszEwaUG4tL1U1G6dMHLv2JeALO24/qHPh/J46rgYUHitkY/mB+r7zPY
	 aPfd2aLjtS0CuoaLM3svceRYKHQUJKjTqDKAPAba3nYIeJ/M/Xt4OG99uEtvXx/BTqCJ0
	 //TFKclGM0np0wmfoajunufZkAPf21HgYfycd9hwCKrTH/1Z5D8Y1dUA30nKXCD0gF+/w
	 6VhKzNJPnVwYNNHpHCkaQsQcduAT50kSCFjNhc1qjMzcktMpC1Ta01yyWz3t4V+rHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A775A606A31F;
	Mon, 28 Dec 2026 05:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A775A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 27 Dec
 2026 21:12:59 -0800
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
Subject: [PATCH v2 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Date: Mon, 28 Dec 2026 05:11:14 +0000
Message-ID: <20261228-cvbs-community-v2-5-aae2a041b48b@amlogic.com>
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

Add the CVBS DAC PHY node to the G12A HHI syscon and reference it
from the VPU node so that the DRM CVBS encoder can control it via
the generic PHY framework.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247e..83ebce1688169 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1623,6 +1623,8 @@ hhi: system-controller@0 {
 					compatible = "amlogic,meson-gx-hhi-sysctrl",
 						     "simple-mfd", "syscon";
 					reg = <0 0 0 0x400>;
+					#address-cells = <1>;
+					#size-cells = <1>;
 
 					clkc: clock-controller {
 						compatible = "amlogic,g12a-clkc";
@@ -1683,6 +1685,13 @@ mipi_analog_dphy: phy {
 						#phy-cells = <0>;
 						status = "disabled";
 					};
+
+					cvbs_dac: video-dac@2ec {
+						compatible = "amlogic,meson-g12a-cvbs-dac",
+							     "amlogic,meson-cvbs-dac";
+						reg = <0x2ec 0x8>;
+						#phy-cells = <0>;
+					};
 				};
 			};
 
@@ -2176,6 +2185,8 @@ vpu: vpu@ff900000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
+			phys = <&cvbs_dac>;
+			phy-names = "cvbs-dac";
 
 			/* CVBS VDAC output port */
 			cvbs_vdac_port: port@0 {

-- 
2.49.0
