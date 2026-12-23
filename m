Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063643;
	b=yQjibcFRmY+m4VSJqTw6upzEGntUf73ttxQ40TlSdSAHSra3zOrOzrPX10tPGtoGo+0c
	 BSZGzES0NCTZT/wnZ64E+mLsYSJKEe0apZG7iionhYQyo/qOiaN9hb8SUADCzpNU0jiDf
	 Y0/FDhHClu+mHSSqCrRDuEnuXAcF+ZfbVBpd81TirybGL8ykQ5oKk8Pz7JJLDFMY4JAqM
	 dAToHGE2Q62tgPQz5+qKkd3Kgg0c2oCYCV4AjKyxF6dNpYqGiRsZlKjQIU0YPkR/1bEe2
	 CSvdbK2fe/3ievUxM9C/8w9N963DZvyFjXhlEK4NzApogUM4cR+fPNRxRecotGmX1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MouWCmsl1ifv1lce/SLzN27xQmmAM2GsvtMQrjqvVr4=;
	b=au7+RJYUGph0dwQ2qw38gmipwGU2NmQB5seWuRyufFFFsLCVuFxgiyFymoASHKVDGnSo
	 3Em/t8auglEErJdL/7J3jzcVi2j4AjqSVuf16IvPjVoPBNL8DMLjD4Od3VFZ9z0ZKoC0W
	 CPG3yJqDuJHSZWyHWp47AB2UwrTeKGsbs1zw7ddSrZjipGCUyHKdItr/yi6ROC9s60Tdu
	 wiYHiB5MyrsemvwDFY8p3t7mnruUL1dMYeVK52GHHWGiV/XVxxqIjSngKse1ArAjyZmn4
	 lZo/Z9voiIvXHYGjcEgd+zfJb+sPcz+jv4ph9MHe7w2H4Z2FOl0DqByDKJpLlu5LhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UWYT/Bqi";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEBC606A693
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEBC606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWYT/Bqi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1849545f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063641; x=1798668441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MouWCmsl1ifv1lce/SLzN27xQmmAM2GsvtMQrjqvVr4=;
        b=UWYT/Bqi37/9DYJbDYj3S+ZCMGAYBjmZeVyhsqFXyhUWaeRLVAfmBtP2+dJvskSR4R
         fxWuUaiwSr7Pd7dlK3joC4cUjIHqWt27W1YOC4roagh9Jyo1rDxr9FVpubYG3VOg/nNI
         0KVvRFAlVWeYIZoT1CXRuvQHOGTHNivQfAxl4r5EmPk4IVL4zVJ33MRutxigkGkLdjGd
         vocpm50xljNWQ3bIVz8RoFVeh04vXxgr292d7rq/KjGpQ2vzbrvwHDkIaGDBESN39sK+
         TrekL7U++L62bYgbTSJJyxfBSYPmhBNijFsfuiedOPXOYHlPrPleQbzCdE8Xy+saK30T
         kd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063641; x=1798668441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MouWCmsl1ifv1lce/SLzN27xQmmAM2GsvtMQrjqvVr4=;
        b=KGJBQOFeuUCFYXIDGKLqe/SkWPO7LBLtyFxQYJqwNCkCJirMR8meULDeXRBSpsT8b2
         nx9zS+rfHWv3TOtFGj0c+BpEcUf0dsQkyEn89993VCtRLXt/SwzKCnnCNxBB0iJDaf9N
         pML2iRidQtGg0cxabuy6OSCLRvxtqtHsGiAKNqoLKxkImn6qv6x0jYP37OYoh/OcDukO
         Uu/XFRtnSb31/xqVn+O+7tHq7+g54flFpY5KKdJaX9pwxbJlKSKhSidDyHZ0i0WsC+Ah
         xpxVprpBZCTKmh95A0PDcLdZbrNcb7NjkH+gl0OrC0s8Rj46/0JfQMfgn7X9LU34YZUu
         eC9g==
X-Forwarded-Encrypted: i=1; AL+hErHhJCWwqPdWBSLm64MJSwY6E1DJ9luS2Uz3kHjaDCDTX9DEfi8NHjG9blUL+OCvKgXM00KCf7E9JkgzgIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyShy5lfA4ub/ueDw56dFztk8pZTYeukmKsamFKrST95/B2+Qu
	PbMDdd9atNppDg2KXMY24IXnn8sLQeY9AjGj57pODoLRC/XEhHYcu8CC
X-Gm-Gg: AZFdTZceD/zUHuuRY5LYDYl+V5CwLGb+A7TT53KuhjEppMjsxc9QL2/XyOGEhqnemTw
	CQoa0q9yOXEiAmBfw4iyiyA4Mv530BdezFhsPUuckJ3B0CjV9qB2dei/uosJkBXZa0u6LWmjswB
	CTl2LYf4dkF58JFe7r/++gH6P10alTd178W6DSaPFmrxJad9l5sgo7tsHtcB8oXTztL3dHh/RmG
	3/zOdKnrL/vRcWWiGT80Z/J/beC4lcUashp6hkRrV7VVRJmIXN375Zoxm8AxR562xtPIeq/fCbu
	MeWrqvOxuPVmhayivsKdDQa9sd0Q05vNAw08jW6Dy12r8Pbim0SiIp/s/TG+XnkrbPmUA/ZfODV
	YVshk4b/Y/4Q3Kv/8fvLFkcmkjB8U9+tf0LUDbtRKocAwsLO1c8RUPeqDQo5er21myxf06SpoIB
	zScQvN65bADDVA9J2h7T1Hqv8gVued+XfWMQQ7uEOQPuD4G/zXbYg1p7umwHJ1/60dlny+sm5YA
	Xqxy9iJ2S8trL1Bt+XZbmbvQDY8jMzUDX3HK8miaNLEH8UdrKxSggJ68+RODemBYlpMg9nq2uOG
	klJbFqsns+GY1o1vTRQKs55GAioOXRXSVJKnoyNDDsl3GDOOplDHj3LI5GeA4i5VzJOd7IjizSr
	katTt8ddlOIyWMJl527XzTRmYXzDulOsnDqHmdKezapRxYYSEbAadzAntweBosPVwYXrw4XumG1
	UDrB+s0lwD0VR5WLONoApfF33iwdxdIA==
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr12708601f8f.14.1798063640513;
        Wed, 23 Dec 2026 14:07:20 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:20 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 4/7] arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
Date: Wed, 23 Dec 2026 22:07:06 +0000
Message-ID: <20261223220709.169970-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add shared DTS configuration and per-EVK overlays for ETHSS modes
0 through 5, and register the resulting DTBs. Describe the MIIC
routing needed to select each mode, while deferring ETHSW and ESC
endpoint support.

Enable the direct GMAC connections provided by each mode. Document
the DIP switch and jumper settings for those connections on both
EVKs so the required wiring is clear for each mode.

Reuse the shared direct GMAC2 setup for mode 1. Keep the PHY2
interrupt definition available to the switch configurations.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/Makefile          |  36 ++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 157 ++++++++++++++++++
 14 files changed, 301 insertions(+)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 3efbeb109924..2e7d3d16dd36 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -306,6 +306,24 @@ dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-cn15-lcdc.dtbo
 r9a09g077m44-rzt2h-evk-cn15-lcdc-dtbs := r9a09g077m44-rzt2h-evk.dtb r9a09g077m44-evk-cn15-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-cn15-lcdc.dtb
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode0.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode0-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode0.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode0.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode1.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode1-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode1.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode1.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode2.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode2-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode2.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode2.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode3.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode3-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode3.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode3.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode4.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode4-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode4.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode4.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode5.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode5-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode5.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode5.dtb
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode7.dtbo
 r9a09g077m44-rzt2h-evk-ethss-mode7-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode7.dtbo
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode7.dtb
@@ -315,6 +333,24 @@ dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-cn20-lcdc.dtbo
 r9a09g087m44-rzn2h-evk-cn20-lcdc-dtbs := r9a09g087m44-rzn2h-evk.dtb r9a09g087m44-evk-cn20-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-cn20-lcdc.dtb
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode0.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode0-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode0.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode0.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode1.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode1-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode1.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode1.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode2.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode2-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode2.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode2.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode3.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode3-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode3.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode3.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode4.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode4-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode4.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode4.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode5.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode5-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode5.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode5.dtb
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode7.dtbo
 r9a09g087m44-rzn2h-evk-ethss-mode7-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode7.dtbo
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode7.dtb
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
new file mode 100644
index 000000000000..9f6751c53ec4
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 0 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	0
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
new file mode 100644
index 000000000000..7418249e07cc
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 1 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	1
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
new file mode 100644
index 000000000000..ede55d7689a7
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 2 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	2
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
new file mode 100644
index 000000000000..3e50055424e5
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 3 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	3
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
new file mode 100644
index 000000000000..c0f44507b17f
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 4 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	4
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
new file mode 100644
index 000000000000..77dbf4a1dea1
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 5 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	5
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
new file mode 100644
index 000000000000..b505ab110651
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 0 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	0
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
new file mode 100644
index 000000000000..0232361aea83
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 1 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	1
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
new file mode 100644
index 000000000000..9ff480c0ee26
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 2 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	2
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
new file mode 100644
index 000000000000..4b81408625bd
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 3 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	3
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
new file mode 100644
index 000000000000..9001f8cac5c0
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 4 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	4
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
new file mode 100644
index 000000000000..1209c68f3a16
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 5 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	5
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
new file mode 100644
index 000000000000..7a4932490470
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
@@ -0,0 +1,157 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * RZ/T2H and RZ/N2H EVK ETHSS modes 0-5.
+ *
+ * Apply the overlays to r9a09g077m44-rzt2h-evk-ethss-base.dtb or
+ * r9a09g087m44-rzn2h-evk-ethss-base.dtb, respectively.
+ *
+ * Ethernet port routing:
+ *
+ * Mode | ETH0    | ETH1    | ETH2    | ETH3
+ * -----|---------|---------|---------|-------
+ * 0    | Switch  | Switch  | Switch  | GMAC1
+ * 1    | ESC     | ESC     | GMAC2   | GMAC1
+ * 2    | ESC     | ESC     | Switch  | GMAC1
+ * 3    | ESC     | ESC     | ESC     | GMAC1
+ * 4    | Switch  | ESC     | ESC     | GMAC1
+ * 5    | Switch  | ESC     | Switch  | GMAC1
+ *
+ * The tables below cover the enabled Linux Ethernet ports. Switch and ESC
+ * (EtherCAT) ports are not enabled by these overlays.
+ *
+ * ETH2/3 use 1.8 V (RGMII). CN9 (T2H) and JP35 (N2H) select the ETH2 MDIO
+ * supply and must match the ETH2 MDIO routing switch.
+ *
+ * RZ/T2H EVK:
+ *
+ * Setting     | Mode 0  | Mode 1  | Mode 2  | Mode 3  | Mode 4  | Mode 5
+ * ------------|---------|---------|---------|---------|---------|--------
+ * SW2[6]      | -       | OFF     | -       | -       | -       | -
+ * SW2[7]      | -       | ON      | -       | -       | -       | -
+ * SW2[8]      | ON      | ON      | ON      | ON      | ON      | ON
+ * SW6[1]      | -       | OFF     | -       | -       | -       | -
+ * SW6[2,3]    | -       | ON/OFF  | -       | -       | -       | -
+ * CN9         | -       | 2-3     | -       | -       | -       | -
+ * CN39        | -       | 1-2     | -       | -       | -       | -
+ * CN40        | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
+ *
+ * RZ/N2H EVK:
+ *
+ * Setting        | Mode 0  | Mode 1  | Mode 2  | Mode 3  | Mode 4  | Mode 5
+ * ---------------|---------|---------|---------|---------|---------|--------
+ * DSW5[6]        | -       | OFF     | -       | -       | -       | -
+ * DSW5[7]        | -       | ON      | -       | -       | -       | -
+ * DSW5[8]        | ON      | ON      | ON      | ON      | ON      | ON
+ * DSW8[1,2]      | -       | ON/OFF  | -       | -       | -       | -
+ * DSW12[5,6]     | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON
+ * DSW12[7,8]     | -       | OFF/ON  | -       | -       | -       | -
+ * DSW13[7,8]     | -       | OFF/ON  | -       | -       | -       | -
+ * JP8            | -       | 1-2     | -       | -       | -       | -
+ * JP9            | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
+ * JP35           | -       | 2-3     | -       | -       | -       | -
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
+
+#include "rzt2h-n2h-evk-ethss-phy2.dtsi"
+
+#if defined(ETHSS_EVK_RZT2H)
+#define ETHSS_PHY3_IRQ		19
+#define ETHSS_PHY3_RESET	RZT2H_GPIO(32, 3)
+#elif defined(ETHSS_EVK_RZN2H)
+#define ETHSS_PHY3_IRQ		31
+#define ETHSS_PHY3_RESET	RZT2H_GPIO(3, 2)
+#else
+#error "Select an ETHSS EVK"
+#endif
+
+#if !defined(ETHSS_MODE) || ETHSS_MODE < 0 || ETHSS_MODE > 5
+#error "Select an ETHSS mode from 0 to 5"
+#endif
+
+&{/aliases} {
+	ethernet3 = "/soc/ethernet@92000000";
+#if ETHSS_MODE == 1
+	ethernet2 = "/soc/ethernet@92010000";
+#endif
+};
+
+&ethss {
+#if ETHSS_MODE == 0 || ETHSS_MODE == 2 || ETHSS_MODE == 4 || ETHSS_MODE == 5
+	renesas,miic-switch-portin = <ETHSS_GMAC0_PORT>;
+#endif
+	status = "okay";
+};
+
+&gmac1 {
+	pinctrl-0 = <&gmac1_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth3_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv3>;
+	status = "okay";
+};
+
+&mdio1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	eth3_phy: ethernet-phy@3 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <3>;
+		interrupts-extended = <&icu ETHSS_PHY3_IRQ IRQ_TYPE_EDGE_FALLING>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-gpios = <&pinctrl ETHSS_PHY3_RESET GPIO_ACTIVE_LOW>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
+
+#if ETHSS_MODE == 1
+#include "rzt2h-n2h-evk-ethss-gmac2.dtsi"
+#endif
+
+/*
+ * The converter inputs select the ETHSS mode even when their switch or
+ * EtherCAT endpoints are not yet supported.
+ */
+&mii_conv0 {
+#if ETHSS_MODE == 0 || ETHSS_MODE == 4 || ETHSS_MODE == 5
+	renesas,miic-input = <ETHSS_ETHSW_PORT0>;
+#else
+	renesas,miic-input = <ETHSS_ESC_PORT0>;
+#endif
+	status = "okay";
+};
+
+&mii_conv1 {
+#if ETHSS_MODE == 0
+	renesas,miic-input = <ETHSS_ETHSW_PORT1>;
+#else
+	renesas,miic-input = <ETHSS_ESC_PORT1>;
+#endif
+	status = "okay";
+};
+
+&mii_conv2 {
+#if ETHSS_MODE == 0 || ETHSS_MODE == 2 || ETHSS_MODE == 5
+	renesas,miic-input = <ETHSS_ETHSW_PORT2>;
+#elif ETHSS_MODE == 1
+	renesas,miic-input = <ETHSS_GMAC2_PORT>;
+#else
+	renesas,miic-input = <ETHSS_ESC_PORT2>;
+#endif
+	status = "okay";
+};
+
+&mii_conv3 {
+	renesas,miic-input = <ETHSS_GMAC1_PORT>;
+	status = "okay";
+};
-- 
2.56.1

