Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761104;
	b=hWSMYiqzbJM88Ds75WTX1NLFVquHta8o9EoKgdLrYj9j5Axzmhg3bkE+5HE9dAl/5mad
	 GDhvHF6SC88TwTUMo6eCCfLyZGrsrjBWiavNXO7MNTdRXiHDsFmmUJNWAEx8Dw2QwhyoY
	 GrN/l8JJNv25HVU9uir8WCKNcthWOuufHdcK2sB8PbVRk2JfZD6CzVPBDpUBuazSPc0P9
	 09SZbo0Hfl5lGwwDXZnJEAXTdROQe83RRRszrWTsW76pP6M6psge5CP0DVw2uOllG56mx
	 jJ9zd7h4ni3TXzZf3NZ7QlMFmAecPnBgRWEodDGszieY6RIF1WYXqt+LS6ctn1non4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761104;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PQs3jm+Vy1/EII3sCvuEj8MMrHc/3bznCc/FxxW7CgM=;
	b=Fcvs+SmtBg4setnqWafPVHE233yCBbc5eP3YDQTPwT9MmJUXk1wAxjuzP2vX0lWEiYes
	 x+8VFjwHDkS5m7PI3UNrjloZss+rSHJJ+nKQf0snDHjtTrJqhrptH04O+I3QgbvazxPE8
	 94e40igWwcbuVZmTHhISPTJoMbslLtXL7vCtVmpd/O5I6KxbB2U/gQU6RZut0/ilh56ds
	 SGE4fWCMIVGgsqKGT7ta4Kzg16KEDwlMOt650twyQl7CnZxMJjNXmFt9NX4Knt0p/Sh41
	 LBbS+YEXqb7x8Rd7T5nosjTayWf9A7qFgcA7wj088RCbLs6+Dqs73ds/bduI/V2v+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D2606A685;
	Thu, 31 Dec 2026 23:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2D2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id B75E520221;
	Thu, 31 Dec 2026 23:51:40 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Roman Vivchar <rva333@protonmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 2/2] arm64: dts: mediatek: Add Volla Phone 22
Date: Fri,  1 Jan 2027 01:51:28 +0200
Message-ID: <20261231-mt6768-initial-v1-2-fa7d7b7e6a12@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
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

Use the MT6768 description for the MT6769Z-based Volla Phone 22. Enable
UART0 for the serial console.

Reserve 384 KiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

The stock firmware stalls when Linux enters the shared PSCI CPU sleep
state. Disable that state on this board and retain architectural idle.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6769-volla-mimameid.dts    | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index 4fe50c95321f..713b403d55a4 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -2,6 +2,7 @@
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt2712-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6755-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6768-xiaomi-merlin.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6769-volla-mimameid.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6779-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts b/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
new file mode 100644
index 000000000000..a44f74752045
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6768.dtsi"
+
+/ {
+	model = "Volla Phone 22";
+	compatible = "volla,mimameid", "gigaset,gs5",
+		     "mediatek,mt6769", "mediatek,mt6768";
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
+		/* 384 KiB for Arm Trusted Firmware. */
+		secmon@4ce00000 {
+			reg = <0 0x4ce00000 0 0x60000>;
+			no-map;
+		};
+	};
+};
+
+&cpu_sleep {
+	/* The firmware stalls when entering this state through PSCI alone. */
+	status = "disabled";
+};
+
+&uart0 {
+	status = "okay";
+};
