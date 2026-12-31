Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760776;
	b=OmvZghM3p3DnRBAunpX5H+pijwQaFFTygzG2MRuilsgoOZ7xnxblO6qgCMWlEHwPmu5Y
	 MrA+GSCIbHoroS5a1agPL8X1tjQlE+rCVlbCk5rdxtMOJFdqzqDoEOHHqy2BFrBsZq66q
	 KRJF/Ai8p7q5TfJkOb4gu6KRoqAB+B/O6UnhyGYtdJbgMiJ+zQLFcug3/XfQhf48xbQ4k
	 wrrZ3CWYtAo6XBo/OKMmaARqNzGVVeuH5QoQOaThgJslYRnon0YsGbdT+dVLtLNTbvd6v
	 sQZm64wSRJ/AzP0fdAljMTW49jrCcTgzCg9bst9N0mu03uwYnzQZq1NqSf5Ky/3/jsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760776;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7HKKSJygzdFNywuYCdQEZSwzzHfDQY5SkwKDJp/5Yng=;
	b=etrys8NpjieSV1SlPuPi89x8+ckqT16VE+c1Oqtwb8rfYI9pD0atXr9lvIxG8vpR+Y3S
	 FKGPQXnGBpXbSkR6iDvO+wUJiKU3d1t6k3dp/EYV+fBwJPdndA4RjL7CaoPwj3mV7/99F
	 ZqEP89/FOG6rKkRMYq4KyrrTGq4MILc60ke/OTmE3a9je/U3yppWGRt0YSt35w/nvNVL4
	 PZWzqEYcNCAQ4iI4ib8rYxwwZGMxFF9Bvq9xJfDMTf7WBsiWffwaZjAI3jrPrIVI1/Bfy
	 GGXvh2S9evbdZtOHjwl0P6dc3oHEs8my8u4LBOlhnRH0p4vcT7vimi/ZwhbY7VXYi4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C87606A6A9;
	Thu, 31 Dec 2026 23:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C87606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 06BE320228;
	Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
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
Subject: [PATCH 09/10] arm64: dts: mediatek: Add Volla Phone
Date: Fri,  1 Jan 2027 01:46:01 +0200
Message-ID: <20261231-mt6763-initial-v1-9-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

Describe the MT6763V-based Volla Phone (Yggdrasil) with 4 GiB of
dual-channel LPDDR4X. Enable UART0 for the serial console.

Reserve 256 KiB for Arm Trusted Firmware. The bootloader supplies
the RAM size and the remaining reservations, which depend on the
firmware version.

The stock firmware stalls in PSCI CPU_ON when starting the first CPU
in the second cluster without a separate power-up call. Omit that
cluster, its CPUs and its L2 cache so Linux can start the first four
cores using PSCI alone.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6763-volla-yggdrasil.dts   | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..b26a09808dd0 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt2712-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6755-evb.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6763-volla-yggdrasil.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6779-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
new file mode 100644
index 000000000000..17818a1cc3f6
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
@@ -0,0 +1,48 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6763.dtsi"
+
+/*
+ * The shipped firmware requires a separate cluster power-up sequence.
+ * PSCI CPU_ON alone hangs when bringing up the first CPU in cluster 1.
+ */
+/delete-node/ &cluster1_map;
+/delete-node/ &l2_1;
+/delete-node/ &cpu4;
+/delete-node/ &cpu5;
+/delete-node/ &cpu6;
+/delete-node/ &cpu7;
+
+/ {
+	model = "Volla Phone";
+	compatible = "volla,yggdrasil", "gigaset,gs290", "mediatek,mt6763";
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
+		/* 256 KiB for Arm Trusted Firmware. */
+		secmon@54600000 {
+			reg = <0 0x54600000 0 0x40000>;
+			no-map;
+		};
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
