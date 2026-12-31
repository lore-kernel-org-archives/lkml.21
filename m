Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761283;
	b=wQC1N4WxKJFLFIrMDbQ1yDMcMXHS4xsbgawVOCK1alAZET9W1cs8mvvh3bCH6zRprjJH
	 RdYNKcnjqIqEqqYvoINyJ1FJClvBFsr2EPffcelQmLzVc6IuU8bF64/6EbxYkhcxubqGq
	 0Fo/mlARHwAGfUfNzdCGyKiyVoo/yP1qyYWCkVbLxyvg/1wg5qppm+zG4JExYPAc5IzDz
	 QihVwOqGGI+JQTWVLK5BXcQ7tiOkpEB8c8mGzX8cVwreSt9WtaA7KGs/797eFdyTLQnvI
	 ayZ1X884fBQ93dEeg8Hpry4xAdIT3Bha8IOGC3FEl1apt3tFxOFRge15ZStJFYsUpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761283;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SdzzCQempDBOGznxiZEFpE1Dx8oOqvp7lX9PhXRqT5o=;
	b=EqDdSeucWeUjSBFmiivDVG/0jkvv2NDcxUl5blsZtHK82Zjp2OnNBFCdaqxAXbeXrJga
	 oUVUyUPmeASqenfy41EppZAwDqrk1Wmp5nRexkqUWAe/LSBQ/ajCOsgwthLVYvpDdAOT6
	 J7w6kGlCJ2wjGPEeZCGYxmtUzMQoI+6Btr5qNQntVofqooKzIgdSgebloVSJV4oLtjerZ
	 FppzKSxEajhWeXWuLKpGnZ/1jRDt6+ZJZIJ4Ga78tE/sk8A+eNfoIuZQ+KVVph7XwKv67
	 SPuetkhhRii3UemOfquijahTockGUjmNWoTeXHZofYWMG6Xxsa5aPkEiS0YTJ9AgK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F31060A2601;
	Thu, 31 Dec 2026 23:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F31060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 7F52D2022D;
	Thu, 31 Dec 2026 23:54:34 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 7/7] arm64: dts: mediatek: Add Volla Phone Quintus
Date: Fri,  1 Jan 2027 01:54:25 +0200
Message-ID: <20261231-mt6877-initial-v1-7-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

Describe the MT6877-based Volla Phone Quintus with 8 GiB of RAM.
Enable UART0 as serial0.

Reserve 2 MiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../boot/dts/mediatek/mt6877-volla-algiz.dts  | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6877-volla-algiz.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..596b8b8b5f7b 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6877-volla-algiz.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6877-volla-algiz.dts b/arch/arm64/boot/dts/mediatek/mt6877-volla-algiz.dts
new file mode 100644
index 000000000000..7a2d29b86652
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6877-volla-algiz.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6877.dtsi"
+
+/ {
+	model = "Volla Phone Quintus";
+	compatible = "volla,algiz", "daria,zahedan", "mediatek,mt6877";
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
+		secmon@48c00000 {
+			reg = <0 0x48c00000 0 0x200000>;
+			no-map;
+		};
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
