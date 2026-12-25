Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174229;
	b=Egs0lzzJKioA5XQuUqbCv6F5q4Sq8bX7X5mZPkiuxeTB+YW5y1lJG7B/q2oIB0/BVy4f
	 CzxSVrcLJ2gvEtV5Yz1FVgrqOha1ABYApJJ42pwikh5YZl5zUOCv+A7jLE38ILc8oWjXD
	 hKl6z4fa/IpluWIPPpRdaSYHL8oUwHogqbpXK6xXvZFS7CI7CLd75P785E2pkuq4grZ0m
	 HTEiBJFkTWOopOP70etWCVTm4PbfaLmS6fUqCJft+ypRK5G69dPPk54LV1RVRWS8c7WOo
	 0JrEdlu1A6fB7gDT4WsPVoo6hKsZv8jceuZsv9NLexcVDL4p2OFnWSqe1LtJtbMMD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174229;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=TwRa8y2Da12ASwRHFR2ZKgwjPUMGJYfznkpXLbGdkf8=;
	b=GR+W0vJEbhgwH5R7NlCZWOvUhFwBJBd3S43Wlccz2rUI6IvEoG2Me7RxfiER0e6bRBPM
	 F4JECKrACQRCQPJjOyZvd1e0/7Yt/7cb1oO3vXsv5qWlaEqLG+9QFQ8Q+WohG7ldw0WA/
	 04BekOZ3rnAOy0He1Gf5KjsyS6oa+V1YuJjGXFKj/g7QH31CdeR2GpHBT8K6o7M16jbHT
	 qGLwRvgHllCenCgvzGeGpX9KSeTGeAtCoRI9UoGSOCtK8OiSIUnVmWk8G/nOZFBUFdK+1
	 0IBQ3xLV5qEn+Fk4VnnMAM9mgvR/jQ6zHb9Ldr/kCoqrw0WVEJfwVXqKQKVRqrj0jRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A33606A685;
	Fri, 25 Dec 2026 04:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A33606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:50:06 -0800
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
Subject: [PATCH 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Date: Fri, 25 Dec 2026 04:49:52 +0000
Message-ID: <20261225044953.2099654-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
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

Add the CVBS DAC PHY node to the G12A HHI syscon. The PHY is
referenced by the VPU node on the U200 board so that the DRM
CVBS encoder can control it via the generic PHY framework.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 9 +++++++++
 arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts   | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247e..87b8e7427e267 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1683,6 +1683,13 @@ mipi_analog_dphy: phy {
 						#phy-cells = <0>;
 						status = "disabled";
 					};
+
+					cvbs_dac: video-dac@2ec {
+						compatible = "amlogic,meson-g12a-cvbs-dac",
+							     "amlogic,meson-cvbs-dac";
+						reg = <0x0 0x2ec 0x0 0x8>;
+						#phy-cells = <0>;
+					};
 				};
 			};
 
@@ -2176,6 +2183,8 @@ vpu: vpu@ff900000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
+			phys = <&cvbs_dac>;
+			phy-names = "cvbs-dac";
 
 			/* CVBS VDAC output port */
 			cvbs_vdac_port: port@0 {
diff --git a/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts b/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts
index 91df4793dd6e9..ab829970f998a 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts
@@ -428,6 +428,10 @@ cvbs_vdac_out: endpoint {
 	};
 };
 
+&cvbs_dac {
+	status = "okay";
+};
+
 &ethmac {
 	status = "okay";
 	phy-handle = <&internal_ephy>;
-- 
2.49.0

