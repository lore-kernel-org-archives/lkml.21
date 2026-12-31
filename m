Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761201;
	b=UNUnhUQ9EtnW8AKuUvViyB8+ZpGXEydCf04xZ7ejXTNZpy13HwFVahifn/7VPu1poGYF
	 IuOnoIfrn+bF1VNq+oxAzy39iLipWpior3isR1t3On8eabx6v/vlYVSG0lKMyk8YNPAOi
	 PCpBltCWlWQZ3ijpyVpWbx65ffFjXQs/NClKOag/kOtrvRUpvMNY6ZVZUwF6oue+BAPFp
	 HC5hThMCZCbEe3FoAmpEq/5u6aeWA4SnVVazUNbn2rLV0ZVTihqL5ob2ROXV+LL9BX+u0
	 4yfcFcir3VNXcxt0kuCGp4S8uwefCYMJdN/sIdgZYJybtA0sOVrn189EvmfleQb5tJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761201;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tapkQHVSoAe0wC286zubiQFuD9zn43szIUbKjO8S/jw=;
	b=NPExl9GkaOHmJS/R5IkeitkvSXBc33Ft/tC8qUN0WJEIGpUlz45eMGvaQwAneNhydUdz
	 +trMKs/g5MIxXaRTnR6cZ7B1ZMkdS0fRGWk8avPzFufYc41bKc/aHCKRrXGWRXcLYD8hf
	 bC1lM15NAx1sb0ZhvrjmleipA6Pzf+mRnXcbkNqxYeStY3F3OmEuu5U796Or/HDve+utT
	 z4eMWHBlidAlyVOydmVvq1DVdgi2+lBQFVzJk1+EiuLy47bSE1/rMWvAsLXXoCj0IHQAi
	 1XwYEkuKjRQ8xvNu0zjzqsw/Sd0qPa02CJcg7aAhfJMul1Yq5dXqAWsNfgRFN2vXI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757F960A2619;
	Thu, 31 Dec 2026 23:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757F960A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 318E720234;
	Thu, 31 Dec 2026 23:53:18 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 8/8] arm64: dts: mediatek: Add Volla Tablet
Date: Fri,  1 Jan 2027 01:53:08 +0200
Message-ID: <20261231-mt6789-initial-v1-8-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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

The MT8781 in the Volla Tablet shares the CPU, interrupt, timer and
serial hardware described for MT6789. Include that description directly
and enable UART0.

Reserve 2 MiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../boot/dts/mediatek/mt8781-volla-mimir.dts  | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8781-volla-mimir.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index 5b84a2e6bf06..ea6764f24a97 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -180,6 +180,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l-8-hd-panel.dtbo
 mt8395-radxa-nio-12l-8-hd-panel-dtbs := mt8395-radxa-nio-12l.dtb mt8395-radxa-nio-12l-8-hd-panel.dtbo
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l-8-hd-panel.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8516-pumpkin.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt8781-volla-mimir.dtb
 
 # Device tree overlays support
 DTC_FLAGS_mt7986a-bananapi-bpi-r3 := -@
diff --git a/arch/arm64/boot/dts/mediatek/mt8781-volla-mimir.dts b/arch/arm64/boot/dts/mediatek/mt8781-volla-mimir.dts
new file mode 100644
index 000000000000..00719cd03236
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt8781-volla-mimir.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6789.dtsi"
+
+/ {
+	model = "Volla Tablet";
+	compatible = "volla,mimir", "mediatek,mt8781", "mediatek,mt6789";
+	chassis-type = "tablet";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0 0x40000000 0 0>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		/* 2 MiB for Arm Trusted Firmware. */
+		secmon@48200000 {
+			reg = <0 0x48200000 0 0x200000>;
+			no-map;
+		};
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
