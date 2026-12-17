Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511871;
	b=mkHF3XutcgnBO3mDV0dfe4i1VqmvIAwtTKGDrST12n42LYe7NQp67cMYAdvksJRXQrjE
	 PsI+FRMejdNcrDjIDT+EquSlELSN3PsWqbHTpc0JpHiFu+QrK+ZJtmmgcxKSIWrTpuu/I
	 Rehv/PdLtM7EL3V04Sa6ZTYGqCWJ1e6ucG+FFJGwtUStaUZ5wN5QnQiutZ8XfDnZgTB6l
	 hKrwAmXYT5F7+8I3KJiOVM5nD84fIXgIZtjYaqGq64QS4lWgUnTF4SjU3i6E0Xb8tOhJt
	 aJxMd7A1i4/I/mWxZ4LhSNjGhefmtOr/1EZ4kD7bPaTWFIWbOT3/nVuP3wqKkgeIC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
	b=lLXHZI/lmceiosJSOR0QOOSYGcdrK8upQxupxIxQvVaHpJWhdY3UwSVgQDBauYRA6lml
	 g4dWzqPX+Ycp1gHQ7YHgUZyiV98KJUbmBdDKpfinJX2M27f3liY5WaCCZCx9z6nQDjenp
	 enl/742PzFlRkhEp4h8LSJ9AtOXfgYbxfKV+GbLEsmRsZbw4CZPkLr/nUhj9MUxI0X5XQ
	 tBIo8WbMvhnmuxLUTP96fgLmeMiNGvsgRbaHnR2BBBXwA6c33LnZthXJwxTErbDec12U4
	 l/Pr5jEqEeyR5u9KoBtNOER6W2uCsyVIAsufJYxaNK8l3fKrx3ZrPn+U2gtn1DBtZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8iuLpQ9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A28606A686
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A28606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8iuLpQ9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so5251795e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511869; x=1798116669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=c8iuLpQ9ILRU4JIPIob7ymI8GwBzwqtq7BvB+JKPm/jFMAOpFgM51iZHSSzSVoMUwU
         mg+6bqQprzi2MziNCQA5iIiSgqWY6Wm19M7polBDVXHqwIDwUAWw8gW8NBNA3Mt/kbHB
         0PuueiRqnYY7YCAoXP5jyldiUp7zQtj49LR34C88jddY+b7ocf3Nx7pAfFaszgvjUEZF
         0XVPrXakU1+bkqNOJv1zl4ua+kQBAJ+3BnXcqmkJftNq4qzoSwjxIvgzcv8Uw2vrIsrG
         2dnOirspRYdEw+DMnaHPqvSss17jYUsqnWlQGDpmfYgnM7a8TxdEdHk7t5dNE2D/YHfC
         +r8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511869; x=1798116669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=nEL0v/VWTQ6LbXOPth7UlLvDMLDhGlPFHVp2HP/gNLJ9qr0VuQtukpb0SQmJ+UMAXY
         OleXNKzC+RVgJXyXDC0iGHis0NVoaZT4UuOy1pHbZuof+i7x0tOMnDRRGWigAbQpYHsx
         H1tNaFqHJrDzehFSjsMYD6ant4sLLZ9rbZZirCscf/vNXdqzgGvCYbzKe4cXmDjINW9i
         X5Aso3E4nLgfjM+jlV+tGw1Wup70EpeFNYvUm7rNWFAOGhCIDowlB8H/RkAW1bkSb7Yg
         hciAoBCqubbqImiOdA0MTqTkLwCsVxtwTvWqa6zMdB3ZITs4ycRX69Vd6sLrvPa6+BFz
         cMtw==
X-Forwarded-Encrypted: i=1; AL+hErEwp0VGYq/CEN0eEGinzIo/DUJ2D0iGCynstEKW85wBlQHUG4yMRpta+BL1rxpvwQZGPzH74qu6PU+QRqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEskHBcXtxAJoXpKi4P325QRuG4ssSYK0RNlqKBZxFIdf9CBwWy
	mGUyexfRe2/B7hdFtGVFvqlmMZSPWr7fjtXDY7vQj65ANcXWzYGtm3km
X-Gm-Gg: AZFdTZe+zwFnpvwUpQL6EiubUVUhJx+aSlDSLBgYSjDQ6TIjjk/+YfmgEo+cbnbdxnq
	zCNT74DrrdespJBBGB/Q/Dko3KFXqf4v9ykwrRqucgrIthgzaCY0GDYQEMpiYrM7Ub7eNl6vZJv
	hIeylYXCMYmZcSyFJmZZzd7XwyHNP4C4v8cNeTdRysBEDucqI5WHYOrqZZzYLJQUaw0UM0EXB2E
	OmtiA8ihOrOgvK+o7SiLpG7v2jsbOftgxRGgeTIciGJwRw5k2awIKk4gdTCvIHfI924RE1oRfXn
	CX+OFVfPeN1UVxYBlWdQ0F49RoLFSjBcaGlQyk3tBhjF0B8A+CZA8o76Bw09dNKCVAd/7JVqWwq
	RQRQX+SWU9jIVjEtwyt560EmJKv9sxoHoqGHPMP8rr/BPQam+vtHV0xp6mvDjKDNVm+qwfmXJ/6
	qSotYNtgd1ECIH7MOK7cDkNRDoTX7pzUUyl8Ds1sg58XiDh+P8l1V1ZF2P+Fisq0tE4jWbOz9fL
	MRE7QyvFkIhM7ZdqWjuXsKHd3coLOJ8yNq5KYPdqPux3HLQM0GPdb6xb8qxghpQjR7kypILClvG
	njvhgqhZy6WDm60Q24Rrch4ixR0suwgCs1cmRjWw3k6x76S+1QYKcAmNNBQCGMCm6N61pWBbE5l
	NPxEZ9JMjK5BvjszCU5PaHbnFG7leIn7xJ7QrqnGhyRHnV9bquUt/Od+fI6dcHt0rvGRFdyYsDP
	doWB8spNxZkmc=
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd9e0cc965mr26757545e9.23.1797511868832;
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 10/19] ARM: dts: imx6ulz: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:06 +0100
Message-ID: <004b0068cb49db65d344597d34c78e63822c2892.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Reuse the i.MX6ULL carrier wiring for the DART-6UL with eMMC and
microSD. Disable the peripherals absent from the i.MX6ULZ.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Keep the basic DART-6UL board here. Add the VAR-SOM-6UL files with
   the Concerto and Symphony boards.

v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 20 ++++++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 31 +++++++++++++++++++
 4 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 784b69026af2..43194d511a30 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -641,7 +641,8 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
 	imx6ulz-bsh-smm-m2.dtb \
-	imx6ulz-bsh-smm-m2b.dtb
+	imx6ulz-bsh-smm-m2b.dtb \
+	imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dtb
 
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..c2b27175e32a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..3b541625d76d
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ulz.dtsi"
+#include "imx6ulz-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..8b4fa4e77586
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3

