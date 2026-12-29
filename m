Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534349;
	b=1WXV0UWkiu12/6Vj7SeVE4uLTGH3/ShXyAcYUtNtWrJ2JlC3dgfWZ9Nqq05oH3PexCbW
	 Mpg0D2ERTMIk7plDOBLQoOdUrZrhIorXhjCp/uPfCGRqSLVfX5KQIqamDPih0RUqB5738
	 zCiDznNohgECAGntK9c+HJByQJmwoItel5cqcJ+OyH8zH9IOG1CQnsGurUeQyys1vjj1G
	 nMUNbGDj2pnRNjSypZNybceaA+fzxnvC2K1JPFxFVlnhmdSm1LnElHgDDK4GBDobCjkfX
	 PqejJgGzGSxal2hGOzHRyW2ainZElH23rLpr7qP9z1SYic5mRamIKDsJQskTe1Z+85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534349;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=QuxqPPUN5uw9SrGvky9San/7MWHwMcX9XJdDVyFresU=;
	b=LAmFRlq0tNvXFUtkywlEA/7AE47LiTI1dpBv4o5rnV4NK70CXfjYjYSlb33MySyF+2Yq
	 fAIby8DsgsNtXUVLzyyBma1pQ76gzjS0PvxH+MqvHybOWtTyzZQdSrZI8KT0aCuOfP1/I
	 ezGBFCSd4zgVSx0Y8YfckYG8qPLZZeXJVqzuH8Ayl+b+44VwjwkS7IzvlGUqPzz2xcGcO
	 3fncpGGtEJO9oyN+A5QPAKp8M9+BUGs5sytVp5iBYAMOIy5aBAM/okdLxBx2DHqwRooPC
	 2DkGliRhLahkdXFfxNgSnFtPQOok4OqwU3VV4+p0OrJGQfONLB8d4WtTXNkHrgp+1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F08606A685;
	Tue, 29 Dec 2026 08:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F08606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:52:23 -0800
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
Subject: [PATCH v3 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Date: Tue, 29 Dec 2026 08:50:38 +0000
Message-ID: <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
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
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247e..84f2500a49158 100644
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
@@ -1683,6 +1685,12 @@ mipi_analog_dphy: phy {
 						#phy-cells = <0>;
 						status = "disabled";
 					};
+
+					cvbs_dac: video-dac@2ec {
+						compatible = "amlogic,meson-g12a-cvbs-dac";
+						reg = <0x2ec 0x8>;
+						#phy-cells = <0>;
+					};
 				};
 			};
 
@@ -2176,6 +2184,8 @@ vpu: vpu@ff900000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
+			phys = <&cvbs_dac>;
+			phy-names = "cvbs-dac";
 
 			/* CVBS VDAC output port */
 			cvbs_vdac_port: port@0 {

-- 
2.49.0
