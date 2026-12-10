Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908109;
	b=fUclOqK6aG8x1ju51QnnbkHskhYRfmEJFYwO1C9MpLpT8kFPoZSWxcZKpQEIdDA4+2/5
	 Wit8DKbXL4Cgmh85XBuqH/KcFj+rHO2xdZt3xCyMjaqgRzWJPHxMGSmiOlihU/LnFbsU6
	 0gfaqXZ47j7kvj9D5vWYn0J6VeK1W/HAmFWGOPJNFGuVDHZSCE0zPJ/oyTHTllV+J3tHG
	 k3kXNfPVVRdmQ6kvZ0uTlpr+P8EoF81ursSLYfGa37+2yTndEWk7rwcFInJrRvqYUz3W6
	 iq0E3FVem9E5U2PLuI06pFSmZGl4mbKzLkW6IEYTH1ZBoZIA+IkO5cb5iswd2MECshg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
	b=gv3hgjGz+QFKFu/Xuu6U8NkIgMLbNs9PMbIMcUym2cPz6ssPYUvyFWhZkL6toOhiz94Z
	 IYc1CNqoUT7zgN2zyOX1++k9ruSxYEBIbPvMfaiQODeUDeGPEoYFkl2Nqx5YAqTJkG84K
	 2nP63g0nEMmMp1r83iMqWiD5K+gz+KzkNv+W17DRf018rUDJHXZpwiFROfgEkXBRLVhNS
	 JSWLi1Coq14Q58La3rbeZuvxpMlIPxE8NXqChg/K0M0K9QVECOLuMC4Mv75C4YM0bcWEu
	 8zLqt4H1Ga/eQLU/cCyPQNZcKCtmHIbvud0WNefabyPIwLAxE0zi0Fcwjg1zBHnL7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btsYX2DM;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029F1606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029F1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btsYX2DM
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so501049f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908107; x=1797512907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=btsYX2DMeYKWEoaEI7txG8RFzaZY4Yw8ZPLTJ0743ft1x+eC+mHkpkDsn6Oe+MZtve
         0guybqdgbAKjrEfqVjf8skIcII+X6QPMHx6TZXRwvcEL2WjJ6HH+Z1+viqyEkd1NrOJS
         r1+NLMXCcfTThFfXMkVYoBHURQ2o01/qENr8AShOGTxOFr0C0SBghnzsnfV7vF6YmtvP
         Tj9BZFPC7ESJjo2fJRo2KMbRQnK/NwYncWHFZT01tZo239LRV8YtU7ZGO2rzAOCxyf89
         pQOUQkNu4p1zjzEtOQJ1AY7LG0ce9wa+7phLh0XhGBOCgDEiAp7xaVr3aWv3N9+uHYsY
         FG0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908107; x=1797512907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=renC0UyGgDnqVBv3wg0N/6LZgYeuCaki9o2q+/UQRWj4QtX3A1JOR0TIh4gjBUskq2
         1ryO+MBRWkbdzy96jMqaGn+3eMoMQw7jgGX0WX58XprLlXEsubrR/DWuXTFAH5TR0YyN
         gJujUTjFb5Dd+rUVtmTCQ5k+dOSkM+9ei/iCSQVVu/rf/6BPiXYwVtHbqbZYgoTLOGiu
         gPGbbjqUkej6jqweG5tVXZlaA89qBkESY5tts7hzr9co/CuqXPGpJi1HgYl+mTlVG+ry
         IghvLlRPrTs1JT9lKrfAaF4xFKCko3wurdLiS5XEEx9JTrdvRqWRHtnOTpSzPg863/6x
         TrXw==
X-Forwarded-Encrypted: i=1; AL+hErEMkoOo0YnoO+VV2LJ6yjmQ768NrZICeFahLVJKUVRJAV6/i2Ufd8Dpczes9Q09QBIsQ3ofPwqKffVto9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z89MUEelaPJp8ghS9r1zCMoWpJsBoDQYUnQ9BdImV+Gbhxx8Qid
	gtGH7W5yRDpwOeVBwapjo2mkNDPGU50O2N9upiWSWlDwbmRnOzUZ+wZX
X-Gm-Gg: AZFdTZed1iqza8R7p57Xez7TdaIg3eddqUGVtWADmOiPTgVzzepEPcgfRNWMIDhV3de
	hSrtfwslusPkArnml9wxMliSywZBKOX2xsOBD0ZsIwY6wvAh83vqrX7TLFzjLyU+yLH9nRYeKSE
	65Z/Pnd3lKs6QQRfdUD1eEclOJzaHPDq6GS5IbWZONDur9g0LFjRnyAJqrBasvcEUbiDYjexj0H
	cHu+VonFhOHRPYi8j21PGVLz1NSi32MFi73g3rpGeMrZ/Ru7cWCp9YelFg1rnTHEWeBVH1VfGfk
	fm8lt25wlxPasvosnug2SbU8dmqZ04i3GjCwJj/5x7rjtgeUmwtHUJSx//XkRVaOkns9A/+hvkD
	QlpPkn3i1MHb/nQc01mR3C+MTQkykkEfew3R6p8t3lceV29u8ZrE7sJkbLr0DX1GfP7gMTOvHq6
	tMOq00YT5e5bQfOHYAoaR8ZrewzQUf61NVkXXbjCp1cXRfmaD0dBz2a1X3X/wIK4G04J0Rz203w
	WGGEA9SSHz6tSG5qGTeDxSckXIbYKqn+yI6JANVN0Xwa594ogDofkh50ebwTtlJZDbkTYfHg+vb
	lIX7zL/nPG+uhFiwpuqR+1mVUlR14ZcFf/3jY8ANmIkN2ZQ5gRo=
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr117303865e9.17.1796908107258;
        Thu, 10 Dec 2026 05:08:27 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:21 +0100
Message-ID: <20261210130821.2029783-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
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

The Luckfox Pico Mini A is the Pico Mini B without the SPI NAND: it
boots from the microSD card.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index f1cd927e6a118..ed1b54425c9bf 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-a.dtb \
 	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
new file mode 100644
index 0000000000000..74fd37804600b
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini A";
+	compatible = "luckfox,pico-mini-a", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.53.0

