Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624504;
	b=a3nFrBT4oCPPysE5kRdscIc/GNRxn39TZK96PsF+Ul5P/qeCwiyLnOCUfaql16N0tLL5
	 JscoY1B5IoSrcf9p1KtmanAMks3g5nCHedRs801AC7uxLrN6Ce379RpFB4UWkBHTL5vvv
	 xIMiUnY2RUuxhrP+DkZu+hlSps/uhi6uHepvLd3zKhHvc36NTqsxqAwhZ9P+WavlX/vqO
	 Hm4q5KP7N2HGnz3nY+mmLX2bLjUTaGXK7YvXtQXlAmF5C+gTN59klcnj7XTI22BLDdq8V
	 SZkJqLmPx0EDUhXQBnywAK79Z/g3jHZ8Reqoz2FShTdEP6apgkNWCaORIArG9SAxkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VrzE8FSPJZX/4zySMm+9HMMzldneEN3BZXgP4cd0cEw=;
	b=0mCBk86lKdjeA++rnfhz81XWRID+XYUzoIgThgRaqsToszhYc0NuQTjZV7rnmgRgS3Qw
	 dHNgtu9mqAGarElDJvQDZ/oKJvQqKLJ8y1sYWVRh6zVRQa4ICcfemDBdDQSPb5C/ENXNj
	 hFfLoNXIR29Q6ouj4NjdHRYGQS6MGCgQ5X8ktqWwr9p1YxNxtOwcB8Uico/uI7/Xqo1Go
	 f7+QkRCj2uBMzW6V/9/uQkXSgzPDFqNnsFYKOAzG9Ywx1TFbGYwHXdIv0Xpn2s+y+p5cx
	 xtq+b8+tI8AJ8j1zkwXQx7O1cL2HQ/F7fT4GBB4SzPIinjw2RDe5zDDj8FNdYpt31vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEfWPB3p;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C826660A2623
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C826660A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEfWPB3p
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1780842f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624502; x=1798229302; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrzE8FSPJZX/4zySMm+9HMMzldneEN3BZXgP4cd0cEw=;
        b=yEfWPB3pN3WfWaE+fnlYECI0AVOniM4ZEG8XbuJ45mAxA7IIT3XgrMD4/3aVFDyB+t
         m/s6GU9ZEFw0ZM/8SHZJNqt4F0laiAWOsh9ziTTfFMRsW2q2f46G6+U9pC1iD8kqECc3
         UoB1H+kRvBMwFGeIG1oFiSBzz8w2EzqA5sRKG8chJkysdzF8Nj9uGnhs6cSSOws5K/41
         hNWBecj/PIjDP+kmvP2MOCOCNmeaxE2d9goyP4Ipm7RbbjMDkIu1DpWnkDcuo5mTL3/6
         2TMYSYbvvHihoz637Rf/XS6DUZvCWLqZMSb/a4rS7t3iEzIRVs2sJszsGEyuEADiSRlQ
         STMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624502; x=1798229302;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrzE8FSPJZX/4zySMm+9HMMzldneEN3BZXgP4cd0cEw=;
        b=b3kUKzK55zxAhmxWVNzqhkLfpax6Lh/cks2V9hENECaciCnrMr2FJQtLIcT+5avNZl
         6XkYW5eq96AKv0qorEXR/E/M72ZYLYkApR4RKUoO9g7DAqxIPyg4nKWnxtn7s9XQj3CE
         kyuaVeWQTOalQY8ojQ98v/oe0s30WlSC1AYz4qOUNQzOY2ijIcdcMsZYWPlcbZ1xfg8L
         hHFQ7QHdBn8unNAv0CIvCgKWrnSJpQy3Te4LlYOpZf1l+iFcX1IFDZ+11vyyGlp/73xI
         vtluMq27OgYaab9ezPnJAPMN+oHmZmGTLC/9ncn3jMsudZFn5kn+HoF2luHfmYSmnezi
         CljQ==
X-Forwarded-Encrypted: i=1; AL+hErEgCQKj8r/Qv1CzPiZPKroHhlJ4K3MKcV5uZnuf49GtOmlcagQ2GOMxOmoVffxAs/TEN+vV4/gDkygTDpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzsdHYFco9mgYmnz2vbPFhaOyJ+BI0FfTX76Draar6uMleTJe3
	TVKI+ArhSazuCHIJ70WhSTYl5LqBgLx1EZSiW3pfdFsIJmU3TXqoE+kD
X-Gm-Gg: AZFdTZel1Vri+RUiI5rplNV4MqaHDxJRpV4SxEp1MPVAQDj+C9F6wmKldgZadhhLc2H
	1bY+j2p96X3nR9vJ9ZLrzA8ppaVG4OUDf4+iFO/X2efp76mXpDOf3gurXf6OQU6maGksKWiY3Hd
	WxAUyE4ltnah5RPycpUPJQehUN1kOzeCa6zqAkRGQ6r7EBCds87s+BTUyeOH9iWKlE/EY1LIG9g
	AxPTqw7K4ILSYkL9BESKqCJ/YXArhLDUvo/Q2l6zGudDeZIMoCJRtqj6E3u/tlaLC+yiYuH83xE
	eBnmWOwYA43UOKF4VqihbaNu7AdRJmLUw73qlWLxsFpK0nSfAsXhSIARJTHohLGPOm7BsFGoJ1G
	iHeaH9ldL9LpiRGumS4/5pC9wp2TxlGmG2lQpmNeu7VY+Ing81s6tvwk0+wrGhoY8XKFZRJbAlT
	GLaCyUbbPq1OmMNtiU9a/dSo1bIwBjqwG4yQ4ysbMFwRJGaajKqEujpUwjw7BiSMuYbecJbOXO4
	dhMaw2aLdHDcUpcOs8qsp8iftmDcAER+rwLpq5DT4INbHjr6BEDj4XDbr0njhonHTUjjWjIXYQ7
	0kZFJUMrmKEXhnLZ9ARdOJorF7tl4ZbPAt6Fo60/Z0ZXcGH8VT4xxfTw9fGkZfgcub4+aBITERY
	pKeCFDLX76QI=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr128842815e9.9.1797624502063;
        Fri, 18 Dec 2026 12:08:22 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:21 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:18 +0000
Subject: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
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
Message-Id: <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=2323;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=+xR4+Imo6w2Mxl70uU5OTyQ6Cs4r4pVBPLxh5bfIzto=;
 b=m61Vm68+TIVBRqAZWRwzfZf6xyql9peu7RPMCpt6mX+vabqZtTJXOZSpc0ksUmDllvIy9Tu+s
 3BpTwBfTE9lCOp1kRtC8eQqaO+VEqVyv2GfAiYuKO82vV8uFmmEFhQw
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial device tree for the RZ/T2N evaluation board.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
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

