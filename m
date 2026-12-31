Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761201;
	b=pvpN4LuezNZe4e8h9j94ZENddZjiJgix5YdmVqx0wQGfaYm7NcqQWU02xTkxPHGdqlKR
	 u/l8mKmoLfAZYgfx/xjNq5wZYANa4I3xjTiVgRvbEd8jELqV8OzQjp8moq4XV/qE/RrNP
	 wLXbCIammvrRjg1qiydwX8cOKIYZpduFhnMtLxyr1Yikf6+QkUut6SPeS7+7SFhzHrwMg
	 KYjep9KuMrqAJNL/ssU3oVQsOYbEPK5eQgFa7ZK7byRKva2EYrHHXoQLLOoyHdQF6Bcat
	 +H6fkc43EQfJXKXwUoI5rjXjQhzWP4dUCY/GnTRJhTIlhovCKrt3slFs1HxhIfP+YOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761201;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iDLm1owreSURDp6WHLVNmZob1bHEUS6zJ3ojxp6eluA=;
	b=fUFxC2Hvyeu3L+Bcq5f4WUkFFenhGzl2xGyrOgiTMKqbpaU7p2+g0DJ6EVmWCPto3bYh
	 vg/RkBaJzGL4BVSxMjgEdv5zJv4sgForvUsnrLM/8bgaEHLRQEWSPr0XAALd+oP7F7bHO
	 bxddGZ2oSAzM2x0Fgw5jj3CA2sWnO/wS5IyFilDFnrmmXo+d6eGsXSBpRvUvnXHVebDJH
	 SzdGIyZaBb+uiglC+KGMQpMZoN65VWciZhsspB5n00hLUrbwQVzvOJVBdPSujYcp4Wzkc
	 xjD/J0nBDknciXe2uSDDUTHsYLjX3MzrDA5WbhV8aD7Kg/TRS2zvSjaCpi3cZEo9nRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757DA60A260E;
	Thu, 31 Dec 2026 23:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757DA60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 132EF20232;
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
Subject: [PATCH 7/8] arm64: dts: mediatek: Add Volla Phone X23
Date: Fri,  1 Jan 2027 01:53:07 +0200
Message-ID: <20261231-mt6789-initial-v1-7-285a59087049@erikinkinen.fi>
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

Add the MT6789-based Volla Phone X23 and enable UART0.

Reserve 2 MiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6789-volla-vidofnir.dts    | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6789-volla-vidofnir.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..5b84a2e6bf06 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -2,6 +2,7 @@
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt2712-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6755-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6779-evb.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6789-volla-vidofnir.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6789-volla-vidofnir.dts b/arch/arm64/boot/dts/mediatek/mt6789-volla-vidofnir.dts
new file mode 100644
index 000000000000..5abcb41be621
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6789-volla-vidofnir.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6789.dtsi"
+
+/ {
+	model = "Volla Phone X23";
+	compatible = "volla,vidofnir", "gigaset,gx4-pro", "mediatek,mt6789";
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
