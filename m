Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761362;
	b=URm3T4yjSDLVHr5wBCXQtrJgKgZ/VnVeS8gAaYTk69F1A1wW7uVCRhtaReS/MUd/m64G
	 IPJingDKEGgtpmraajEiuQfruMYu0USDLRmztUxrEDHeTMTkBfIxHL6YcAt0SEjX0lOVO
	 9UcXeYfG841fgbsuquvqSykXuzkFsq/KTUJ1Ir8fhWJPOjjGfczGSrqqny8L2hoSGO3XF
	 xp6abi4QElGXSHM0azbXp3Y2uexEugXu5ItSOHpwmJUGJVJZptZ31dX5XxwXUokbuV0ZD
	 q7HD792oR46PHeWEzi8eFAjNtSwaEw2c/HaYSTWNo+TpkisjaBD99GWc+evvouCkGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761362;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3hCvOp+J2886DoLNmohQtsEzzAUpz/4Qjk/1TtK9LVE=;
	b=EKGZ9G2W1WyqQ+TJcODgwzqOhjIkdj/roeWmilxwfOVVoSKcXzhRulJd3qoIQdSqaY5y
	 W69iqsgfyLHW3qLmEPpscpyO39w4Y8xaM7XC2qPEgYkI6O9XdZy4EWeGTAIbRxn15xdOE
	 iibyta7om6AqstRDlndGkGQkEs2JKx6wg1xRtrURR1nxNSS1xNomQodh8MpF+oagmWwLN
	 GutenkDrasdijUZsT2jhq4AXdlWJ/IyqT1o0mpP/bqJRtDh+ChR7I55hnJtO5k361FU/W
	 cBTwZHfCmezIa8n19vd4IWmoXhbcuisNRN3TlLJW/8w9c5dXQdTMlMJailh+7Rs1k7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B55260A261C;
	Thu, 31 Dec 2026 23:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B55260A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id A6DFA20235;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 6/6] arm64: dts: mediatek: Add Volla Phone Plinius
Date: Fri,  1 Jan 2027 01:55:49 +0200
Message-ID: <20261231-mt6878-initial-v1-6-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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

Describe the MT6878-based Volla Phone Plinius with 8 GiB of RAM.
Enable UART0 as serial0.

Reserve 2 MiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../boot/dts/mediatek/mt6878-volla-ansuz.dts  | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..bc0c066ff586 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6878-volla-ansuz.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts b/arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts
new file mode 100644
index 000000000000..6bc514cb71f0
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6878.dtsi"
+
+/ {
+	model = "Volla Phone Plinius";
+	compatible = "volla,ansuz", "gigaset,gs6", "mediatek,mt6878";
+	chassis-type = "handset";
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
+		secmon@48800000 {
+			reg = <0 0x48800000 0 0x200000>;
+			no-map;
+		};
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
