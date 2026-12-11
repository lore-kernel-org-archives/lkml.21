Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975657;
	b=FI4+kDsCMfBWjnPv2Wmw6wtxMKQSa8haIsFX7eec4byV5h+MkAyiqUnFn8hf1n6nBf2x
	 Xl2OyqsKsZ8IKPcZ5NCDhCR1Hkx0GpSGSSoj8stMJO5EVN7rRhWC6PN3MoNnMAtrevjTI
	 wcOeZHeFk+oQgjyTYvHiua+Iuy06bV3jyU26YObwM1K7jEt2MgAaZXNUK1IcVolO2L/oh
	 Hk0AqtpwQlYyRiMd4jfs+m4ICC/3gQ8N+QDyz3HGB20w4o1utGLuwwSd3bEEkr3mBiqHM
	 wMuyZAtPAHfGHndjknObb9QWsOdQ8vKexpIqR/xrsClFsmyFOgUCbMwKUT3d6Ddr96w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
	b=Dm0J4CBvUHek/cXz9lkhfadBKBy+HJ04QWE4QNWKO4OS3mFPdf+u7kjDAj52Nd0J2Xu5
	 qzxRKphSDiGPHBsl6FHgqj24ngFAeWX3+ISjTv2v7Uhxm69WzTikhoEYXUGhUev+MKcIn
	 M3iZ9oj7167Zx5/hpTxojFjefPRxNN/AfW8U3XzToOOBkBNM3idh0nEGOFdrKBuG57mve
	 5fBRFA4PDnNqsVWnyWwQ2s1gS+Y0BbC03CzOOFke5L46WsTlAeF75BXV0zCVbN+tjNkzz
	 Sza4HaGD1oQAzspIrk9oqzvPyAROmlN6TJsaLWjtjefX93yUtxssu4bn3c5wkZ/t4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bIVilS6T;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3577A606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3577A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bIVilS6T
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so7305125e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975652; x=1797580452; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
        b=bIVilS6ThXjzi6giMysK1SM1lqMwV7Zm7QLKaFVNZe7LJkDA/f0AwLh1r6JXQBZ06B
         0wpt9Dg7GhthokB6xFwOboxRvG6MvX8zBpnWPrpcZc8/g8Vh92cbB//4tyAmXTBeWfzm
         gB6QYYigCV5rMfIhZgG1JK/Nye3MnFETGrxp0n6WFgzttK4jtu8e1M9hPYspBdE0l78i
         9KeEbf7FYVi0/kwM821VWSAXgd2nUTXRgwwtN/9q4jba+npur+MD11STKA40bayu0EeF
         lJJrqqGYQbIdK6u0gU/UoeVC3Ng0Aan/hvWIA+CI34tGgiHX5/NyanwcIQlcxHrnkNNw
         jUtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975652; x=1797580452;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
        b=HPNB8sEKif7MB9gVntFCUNWcj53xnthmD4g7VTbZrRnNyZS8GVDJvtkN7I67gtvXxW
         lvAFJo7V2tnmhDZKU1jFiqIgZIenNgxm4YUpasl6wxOxNlds3JAf0vmomSrLcBinHjEd
         ZY8icKjfH0Dlqx8d5dXWPYSH6gTMGMzMxtuz2JRaB1UqNGCGm9TZKAlo7T+8+ao9EIln
         eSfOJjapl/PmnyceSUyh+YifPSryJdi6EltZVvkb45SvWVGFhZoMp1F6vl/hdTrRt4ti
         CRClwDBIiNXmO6l7OSI7oOaBa75Y/dBSvN/ZWLOhguJrIMEO7es3yu8m7Fb9X/OIDPWt
         bDFg==
X-Forwarded-Encrypted: i=1; AL+hErEiIVmIWC49dnEVpp3W9EqJtEdgmv8Ugn+zlTvoHcsfyFivqdRaCXhsW/IBvrxTrHC2El8grX8z3bW2VVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X6VUNkrHewneb2c4koAdST18/L+YWWd16v3fBGtM+uKbjyeiz
	lolZJ3p6U/MlEBSCgxNJDz5EQpohdMKzW4RNNqDQr8nPd+DGfHbPYPjgjvLAUIR8Iks=
X-Gm-Gg: AZFdTZemkJkXXHPkEo3IBRO+ZVhxbjWyWu/yw88XP6egsqLaLtVt5M7VnAsuamMJNmV
	IUcMJ9w1Bm1gfCl6hy62RzdpzqoSv6o+qhDQdQNgUhWUyFAPiZRc8o5J5x0LAuGAgpnn/GmrzuI
	Ck5azzyg3cqFqW2XkgzLveYwpR5sO9aYbI8Jk90B1jjxpBphSZkLPqtBgZKV1FsJChS7YTTp0KJ
	6mY2TnkVNrh2Kmz+VH75V+wKnN6sb0exnfFBy2l3mM9YVpTMGa+JfTsyaF3N0ctfgYb1QsQcUUQ
	dOA8yhIzjzaGSaGvkOSYtyEFve9jfWFlF75/PnmgOcEqz3EC/Nd+InUHqPd/KvoI8I2wF2Gk4tj
	S1+4RCR/oCMbmJ85bZwMGArWv5krRW/ED7xwfYZKXH6ww0lA03WW2bIIdfMbxtIXnmpiKydQ1G6
	ftMQmDWUtK3fVd5LN1x+UiJQZR4eijEloI8NTu6kqdWYxdLWPGWg8gmeT8z4wQj7kFYv+gtRJ0J
	acMO3nio/VLCQTRgeeZZ7LBzSQT6cGvL/epl/Ru9e1rRQWqQS/TYVBtEkzuKrVG+QLXMUuu7AWO
	n5pUayiC8Krp9N4n8vTbJ/i4qPPovoOpXn8uZ8/41vAZC0c5MXWmXQkerXS9Cf01H3hosk1WMz9
	F8T9SItDOcIdZCYwzTRe/kXXn7BxBwGI=
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id 5b1f17b1804b1-4bc27a1b873mr31300165e9.21.1796975652640;
        Thu, 10 Dec 2026 23:54:12 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:12 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
Date: Fri, 11 Dec 2026 08:54:02 +0100
Message-Id: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBBFfyXyGiO/a2fV/0As/BhTQ9MU24moq
 vw7TlqBBF1e6c45d66oQE5QUN9dUYY5lTSeWuBPHfIHe3oDnELLiBGmKGEaT+dSM9gBlx32xw8
 cKo7SMSmUBAMetcNzhpi+NujL6y2Xyb2Dryvp3sjwOTVbvdV+ZX13V6l/Kh4dqMi5kiz0M1tBz
 hbAfhyGVPtOmOC0DUyTnSXGW8mlZwqs9dSJEIFyp4MzEa2jDqnUMV+2x2e6bdjElPFHP84UE2x
 kFCqoXdBO7J29HJPL8Nz0G7Et+qEwSh5SWKNQp7QgQRoiwx/KsizfiyAarpIBAAA=
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v3:
- Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
  clock gate, instead of the crystal, so that the gate has a user once
  the peripherals clock controller is described.
- Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com

Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (4):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller
      arm64: dts: amlogic: s7: use the real UART B pclk

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
 2 files changed, 109 insertions(+), 1 deletion(-)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

