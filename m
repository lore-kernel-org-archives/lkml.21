Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760776;
	b=CPFFr0apIPc07f9gqhc+h+Yr/teth0lKHO6wvxv0TLFnojDS2RZ1dQJUSy20qsnuTz7r
	 mxGLNFk1M2CTM7RHeR+imQWzl0HywPj195p+bpB1jmg2QhY934nYtMp7k/1PGXYiiR5n8
	 FGUDSIw+GiiFukxX1XQKqKcbhbdmnIimYYxRz0PyzsOUcHejWW8AkgaguTlMba/K3+qgw
	 tYsuM3gUZ1xpEimcQAaT9KjaChO555F7RAzwdgYYzcmTn4aN2mPXz1+5ScC6YQmHUgdNi
	 OelYUyNSIsqg/CoyB73181bQUx+NU5WRIg+x+J3qjDj8QIoxhz29AEnSMJDSFdVWTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760776;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xpDUkRoNFzRQh3usuV4AoEH7n9m+oEz2MSyu0nkxT1M=;
	b=p9Aj+muoITrnmFuSRvUN3c/iWnOTJGFvSx5TPPypu9TSJA451GgJkpZDSlngEj//AMU8
	 mZg0r98gc9cN38HCou1C55wh6CBxgw01FtFgAJaTY+x2DPMlqs0ImZECwNVpfAAD1hEKQ
	 4beue8S2viz+yM2IgkKIG7HPRxBVSefi7xjfr9YKum5XkrYkPD/agffq2SkUKxnduyl4D
	 emObhlMgjPH5eai0Z1kpfLgLIMGXHUC6c6nCSJEZzE78ZZR9uPI6l7h54VHmZaM29i2Pc
	 /JfLMiNF9cnxPrd//Jh6Bz8Q+VyRt5P1IE9pEdAtvuDZ+cwJWtmqHzVST6rqR5F8wKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF6B606A6AC;
	Thu, 31 Dec 2026 23:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF6B606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 2382620229;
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
Subject: [PATCH 10/10] arm64: dts: mediatek: Add Volla Phone X
Date: Fri,  1 Jan 2027 01:46:02 +0200
Message-ID: <20261231-mt6763-initial-v1-10-5511d03af302@erikinkinen.fi>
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

Describe the MT6763V-based Volla Phone X (Yggdrasil X) with 4 GiB of
single-channel LPDDR3. Enable UART0 for the serial console.

Reserve 256 KiB for Arm Trusted Firmware. The bootloader supplies
the RAM size and the remaining reservations, which depend on the
firmware version.

The boot firmware uses a different cluster power-up call than the
original Volla Phone. Expose only the first four CPUs until we can
verify that PSCI alone can start the second cluster.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6763-volla-yggdrasilx.dts  | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasilx.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index b26a09808dd0..24fb73bdf471 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -2,6 +2,7 @@
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt2712-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6755-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6763-volla-yggdrasil.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6763-volla-yggdrasilx.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6779-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasilx.dts b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasilx.dts
new file mode 100644
index 000000000000..cd3bc47e7f3e
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasilx.dts
@@ -0,0 +1,48 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6763.dtsi"
+
+/*
+ * The stock firmware provides a separate cluster power-up call.
+ * Keep cluster 1 out of the CPU map until PSCI can start it alone.
+ */
+/delete-node/ &cluster1_map;
+/delete-node/ &l2_1;
+/delete-node/ &cpu4;
+/delete-node/ &cpu5;
+/delete-node/ &cpu6;
+/delete-node/ &cpu7;
+
+/ {
+	model = "Volla Phone X";
+	compatible = "volla,yggdrasilx", "gigaset,gx290", "mediatek,mt6763";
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
