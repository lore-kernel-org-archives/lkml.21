Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790014;
	b=WFOus0iguMq6ldCPT4MIymTC6sWyE641F28tEFH7i3SWcy2qIBqvboNKseje/yybspga
	 HyltQj61tY3hyxl1VAuxp9/SvmFJXyg3O2FyZ92HhhZRgprBN1yb9HUutpuXSECuu/jWE
	 IJwQDJdeKP4My1t5v94243/o+F60s3CMieYzCuiePFhBBblZ+ji/ZPvanI9C79fscu4RL
	 GuPWEbZzs8cMpxV4u4snIgtgzB/9RuVxf0klQaiGD5sMzZDYOIh17d7bS1CdIibosYvVL
	 c6enplJEqs8EA3LeHsAZ9OhlURIfPhSB8ooNpnIa/Ce43sPM6rDqUXIbrWXXP3htfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ki5+VRUQGTAj+i/gxttK5ICwar314FPl0uC0gFe2PX8=;
	b=dTzX9pEnRvsBlpTAGhA5hb9t4EbskyCbsTL9Og/dxe3XP30mMEWm0RVERxhD1bwfbxMJ
	 wyurY/aBg5u3g7N/TcGe8W3dXpDqFjvxG5jI/N4q5BGPQ5o68uwjHo0XZM2eldW5UcVJW
	 PyOzVdcH8OEb7VCFehkopIDsiNGDwSV7gB+2gbUE4SHsjC05nAyH/wE+1wCR47fehL2UN
	 3L+WmqX2dbDiwJUhiSTdSWSKHSinmZx8R/Chk+QDu/UFiuHmoLmLv1C5SHYLWt+6UjHUQ
	 s4Ftk7mjQipw6OIntob+ITnmJIgKS/uQ/dBIzUl3NA+f8y/bHsiV0A+VL0W889Qhs9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SynTrEmO;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B36B60A260D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B36B60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SynTrEmO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso8472975e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790013; x=1798394813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ki5+VRUQGTAj+i/gxttK5ICwar314FPl0uC0gFe2PX8=;
        b=SynTrEmOlX6kVWDIWhEmI4m3ioQm0RsVIcRbHtaMk3KQ7mmxFwXJjMf2ld/X2JCLdp
         b5Ikr1WC0u0GUGV+zA+EMVURdXhQA/ro16i6L4RS6xtUZUgX/KqH8+1gQLj1Z7fZyr6v
         pqgoKES7+hymP0XkDhjhOf1mDZbekMdGIS7l0pHEc0yeHGPz/s5zH0jc4VbIYhIB5Pmk
         ieCRh+5xWM1NGtIqcdMJTfPAs5tlhwBR3/Q73SsVkkjmlnoLVFZ+RNyJRcEpfMKwYGtY
         fMQJRXCdwC9PxbjLj0ZEY06AMjz6tXOV3we6OSXRflEFfEyt9acbzvbh7g8PI1yzsIes
         S6HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790013; x=1798394813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ki5+VRUQGTAj+i/gxttK5ICwar314FPl0uC0gFe2PX8=;
        b=mHXBcO9x1c7eUQgHl3ImWoiVdYOy2qHtH+MajrXil1JbaSTOvQ+5S4PlHyw3t0ljv6
         6zYNXxENPzelljCfoTa1oNbfvj63ti1QcPjZnxDOIcykEpirRLFcz3YwQayhVwSV9Cz8
         GXaN3YINa/EMWlPb/S3bBnG7fwJZYn4j8vZCvloEoSbvA9YsXMBw5uuRuBbcNqEyTeKW
         7t96GM7XOExdQEydpw/qH33Q9yMMTg5I5gKqCWZuVuDPprijU1KzpWccE5x+GqaWwZ24
         EckwOltjyQOykCyslxJILavUySD1XfveEB8FysSj0LE+HK53GPXoim3YUm6POaMLZ+at
         0uow==
X-Forwarded-Encrypted: i=1; AL+hErFyLjZR2gdjGCIpJuLTskQQAwgm09tve8s8h1sTgOiNFtgNtRwqIRCZ/rRdcUL6TpU2bUvF84AOmBdZLr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2HW/fZBbmvmko38e8TaqIhFcAKJoXOv8BHhy9NbnuReWQKvB8
	nMMLBsGQIRKggkINkIG8TVhecrg3a03gpuQodmvEGLH0wLAqx3Z5I7PQ
X-Gm-Gg: AZFdTZfUrIATSIRdjUr/IqrlZlZD9o0qTc4sfEj5rHTekSJjbx2nyY6LJ3wPYZzSBcD
	YMO3HmytmSKrZvnnS0AUbjaith0H9CW16VMEbhd5UbBQPtAufdCze7gGR+ALeqIzqAda/zIqu6S
	xs2ed3FcDjwFD5EvOXnPRSYfiSo73BODwV7p6GLa9cXNIcGPUF1qLeYVBTThcqPf1BwApMNLcdb
	32bFQdveMENNH9skd7eX89mxUvYi4P4tP5O6B/nnjr1MRwNehNTaa2hXbI6DdieEXfUGsRTuIRF
	Ic6AIBu9apZlwi1sZwNzkTqdpL459v6UQiPGdzOjinmYIVkvPFsqKPxfHEaE1JMnDyp6nKZf591
	49Uq2h7i1/auhQvu98cJ4u/NF1SJf4R1zSVEZisJusg/3G3vqQG3LLKT24f/ihX1tObLJFe///2
	ikrP7r/IlPa9iAOpqj03lBu8B3HiBTQvGRcUmxmUBJi5Z/u0HWzICsYFbOfx1BMy8wWMS093Yuo
	ISDoUv3UDtY+DONYBP3cTFNY9/zWzI33fCPG2bXF7Mpa4SMWwwB0y4MFVwOcWKMZRmS5z2648oS
	bDz63hGIMcMhrJMZqlF8IQ2BTkxtERdeF4aobi9YRrx67ksbWI6lwu6PraSfB3NbGYmPMYO3t3b
	UyYDs/Q6cUdvn++qBlZaIRwtzKXD7CyOegA==
X-Received: by 2002:a05:600c:83c8:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdb28ca36fmr83672085e9.27.1797790012579;
        Sun, 20 Dec 2026 10:06:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:43 +0000
Subject: [PATCH v3 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-9-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=2340;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=B9V8o8RxmzBjIQ62in+t82CnL6PbsiLyvQxkntzq9ko=;
 b=6gcPW1Qarh1DVS9vkg0yhiY8GVci2Clj8mMIRfKJuC6HM/DN+T9tkKH32SrDOuyDJZbk3VarU
 rNaVbOviVu2BkjUQtJ+z4OPYiIiSvI+MXoe99mJ5kleiGdlhoct9xb/
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial device tree for the RZ/T2N evaluation board.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Collected tag
- Replaced extal->extal_clk
---
 arch/arm64/boot/dts/renesas/Makefile               |  2 ++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    | 42 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 12efd427aa96..844ac8e96022 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -261,6 +261,8 @@ dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 r9a07g054l2-smarc-cru-csi-ov5645-dtbs := r9a07g054l2-smarc.dtb r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb
 
+dtb-$(CONFIG_ARCH_R9A07G076) += r9a07g076m48-rzt2n-evk.dtb
+
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtbo
 r9a08g045s33-smarc-pmod1-type-3a-dtbs := r9a08g045s33-smarc.dtb r9a08g045s33-smarc-pmod1-type-3a.dtbo
diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
new file mode 100644
index 000000000000..387de5034b4b
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N EVK board
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+
+#include "r9a07g076.dtsi"
+
+/ {
+	model = "Renesas RZ/T2N EVK Board based on r9a07g076m48";
+	compatible = "renesas,rzt2n-evk", "renesas,r9a07g076m48", "renesas,r9a07g076";
+
+	aliases {
+		serial0 = &sci1;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@c8000000 {
+		device_type = "memory";
+		/* First 128MiB is reserved for secure area. */
+		reg = <0x0 0xc8000000 0x0 0x38000000>;
+	};
+
+	memory@240000000 {
+		device_type = "memory";
+		reg = <0x2 0x40000000 0x0 0x40000000>;
+	};
+};
+
+&extal_clk {
+	clock-frequency = <25000000>;
+};
+
+&sci1 {
+	status = "okay";
+};

-- 
2.43.0

