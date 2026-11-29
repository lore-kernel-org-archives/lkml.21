Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911228;
	b=AUNnnZwTtUCVrgrwRAEGDgX1Fx5//R9b5s/TSmOPB4a/94c+iME/7ViOJJBjmOe2WPTm
	 Y7cWx7LqbOS3FFMce+l8cjSNEqtpzPVEyLPpaHW4Tkf8b+W2R/U7ARBpjRj6+/43Kx0o6
	 dOSi85Td4mGj6erA4vlMYpQv7lh65ztfsIxC4C5mc3CQo/anaC4Afq1q6h5Rkwf7ec1TT
	 7Rn/ZhmA0Gej/V2SfNtGingnBVw2fmOx/wQ+dRqNnBXxG7KZDET/WZvUVqTkycl3jU/PX
	 73hjYXBOsKqJky9C4H9cSnj3oV4oazqGJws13OhcHUjYHQPhj1qptGXlouiLCP3JzZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
	b=KTYjyVZ1++jvTWIKjiLlYfxTDrm+YU4W8GoUfNMSBIUzigNBaoHvXqyL5bNi+CeD1qjb
	 Yfbj8ScUJQzr+g34dg2ZDPfjtPlY1uTVUUVavWVKnTI88bX1PnU66nOAw447EPtifLRDi
	 U5M8xX/aG7tSRDrW+U8YXFcZTmdKACZ3pIV2FiQEVfAXaVjq9oAJ+VI8ayjmmc8i1tEDk
	 HVSU3w7sQaTmN5t74ss1NVHqI44PIR0FCTXbAqLXcgCzgGTUXVgj94PpT96pQhDwtlaKS
	 xsxJVfP9NyF3ZGdrwV43anTmdXaET6XQmWYV4hQL18j74TYuM116/8hbn5nKLTa29iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaxy4Mhq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA85606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA85606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaxy4Mhq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so87498885e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911226; x=1796516026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
        b=xaxy4MhqFPNYyKcJv34iUd8Q+SUmxeH+7aAk+e3ZwNoDD3l5PcZsG6qFdqkqjeQj6G
         Lt5jvZi2Uz01XksZDpT1/ChAIWpKqnI05wn+rfF6i4ptzFaDMaBpBQod96Qb0+cxCWyL
         kU0xgplCG0wGzVVVn5HFVKXRaSk4uZpj9obr87/XaQfocmr3uj6nyGExr5iUQJ0wYC1w
         qpC2rlwFyyFcy9ymQZN9HwG/iWDsnOK6PxaposWLCBy89PDPOI/NxDdwOfvmY5XnGCjO
         fgZQi6X9L8mo62yPcNm3snpOb9E4jPFhDu/xtU18GGqsQMois2Iuc3NcBj8XHbEPWq/v
         GP8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911226; x=1796516026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
        b=xqm4zdmWFD+Njqq2NQyGZquVU86n0a0uz0Q7QcsgtLDy09YbQgosDJ28Q2yboYQ8Ko
         kU08SLC3emLpKx5FOfcilmBRhMGwFeFvyM6qBTkgb/U0jMyzh78CSHQgufs4B4dbuHYv
         b9DurH/pfrpDr9yeSv78ve1xPglB3MEGZ0d9REum3w+fbX1b2H+OlxC8w7swh6BSqT04
         IyIO8i37I/KBERnL+tnVzugcVdqV+QtLPgBV72sZbBPiVakxu5kTIva6omH7DYt0GjCo
         vwtZqD9lNfh7N7XtH6qR6m947CzWOtPv7QoSlqnsQIWiL/TY49uyhPkfVUt9PE9nwcyF
         xUIw==
X-Forwarded-Encrypted: i=1; AL+hErFwfwaIWoEjhWJvDfaEj/4I7fEKJPm4h7iImk7Pqavnze7MO0s7Ae2uIHxVEUTOZSs8CcZVyg9KD1L1MWU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6AibE32bJODLZPCMIOFUR3nZPSxl2YK+ZoKr1SV2QIW96UQ3p
	OLoPzSpwM7DrUU9zOX6HA9eOBDhEZiDyTC6s8BqbqIK3dtK47EFDlzw8
X-Gm-Gg: AZFdTZds4VVxC45L+uDeG+m9tx1bfevInK6BZJ4Cz9yHNOnDINkk+cnSIE7qQX+zXPL
	b0uWcgIvgTuEIUb/3Fi5a3dpB/kUTJ38irN5GjFUewYLV/frAnZv48qAQevzRxVkHYlLBaclAri
	wH5LmON7wy12MeajGfYcGxVtU1GSmTrRcCFusK/zebcYtYpGRKvBZq8oVs1ik+wcJwYcWHM3iRZ
	faSQJl3SyWT+WwUnysjFRWIIAEETjVZCqoZV1n7yW5CtxoYhhAZPMs+R42zske08prkgSldGY2d
	5UbWa6KAlFpJZVzTqKg+4I1D4EV6HvbutlNVLdSEzM4c4q/mr5bpfmJqWmgAYUrdh8dNrBoWipx
	bhev1EFTrjkd0oIdoiwRv5KD+6qNr4LWq/PtOV1i3taO3TzIznZyjJ83GdrEzdzEpczcqd5DqdH
	7vXuHCJBo90pcbj7twa39DQ5lWg9+Gp1sedxCefG/74v8YPJ0nQfCmz7QS6e89PHmDsnVoUSrPZ
	uP0nwq/u3SvaS4zXrDZEwanUJc4lv2V8wyNE5+7h0PV/EVaiuiLAU9KROt5JlrlB/CjESlJRGv2
	K/4XGpcbHiPwRhMvjjrS1/nuYoYQpysd3fInLQyQn6+CgtW6C6DcJaDo7QGu6GtCeTirakco+p8
	=
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr619937565e9.16.1795911226265;
        Sat, 28 Nov 2026 16:13:46 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:45 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
Date: Sun, 29 Nov 2026 03:13:34 +0300
Message-ID: <20261129001334.988276-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

Add devicetree for the Samsung Galaxy A3 (2015) SM-A300F (a3lte). It is
hardware-identical to the SM-A300FU (msm8916-samsung-a3u-eur.dts) except
that its modem firmware uses a smaller reserved memory region
(0x5100000 vs 0x5400000, freeing 3 MiB of RAM on a 1 GiB device).

Include msm8916-samsung-a3u-eur.dts and override model, compatible, and
&mpss_mem. Tested on SM-A300F (display, Wi-Fi, audio, modem).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                 |  1 +
 .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 193108793..c48c4463c 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -118,6 +118,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-harpia.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-osprey.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-surnia.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-mtp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3lte.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3u-eur.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a5u-eur.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-coreprimeltevzw.dtb
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
new file mode 100644
index 000000000..7d402948d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/dts-v1/;
+
+#include "msm8916-samsung-a3u-eur.dts"
+
+/ {
+	model = "Samsung Galaxy A3 (SM-A300F)";
+	compatible = "samsung,a3lte", "samsung,a3u-eur", "qcom,msm8916";
+};
+
+/* The SM-A300F modem firmware uses a smaller region than SM-A300FU */
+&mpss_mem {
+	reg = <0x0 0x86800000 0x0 0x5100000>;
+};
-- 
2.43.0

