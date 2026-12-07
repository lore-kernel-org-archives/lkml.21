Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658394;
	b=dkXoJ5VgVy3jY84AsjUOBzwg63ft/EWbtdqVIfnLewDdTeT5OvPsYTOaVNMJBFXNi91+
	 pgQqIaYDRUsDYP4DIUHCtWTwL/8Tz1hZLUlmwViFI9gv/i9Rrc2QXqEDnOqty9pH6gdBz
	 drKWGn09lxF0ela4sAdE8aZ5ebltmUUMzUppIRY3yOkTuD5Okr9I08MZEFliSMZ1rfaOB
	 z9nA7gViE50k66xuLFksTaCW2wvahx/dw97gZVCYKpHgjoPa52BHji+BmqAHYw/uogVN8
	 /wBAOdT1FK+X0ME/Grt8JZOnn5GXSmbxraFxgZUgTdhgpa+5d4oz/5f18ztIxrIIGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
	b=g+NgSbLqIDt9rcS4G5KQe/HzmBkD57yRqsfWs6gzVWqxZoLuaWySk9yVVQynxVuzpGoI
	 QHdkFlF4TZmNVLnr/YqzXxHsZ2jIhD/2304WCuk2Yvv8vSbORM16g9QqFQTl213g4IRPv
	 9y4RWnPwxJTHQuwRRM970pzcRx+In9ZMmInG7OWQ18B44xbvDWG6+nkMsz3orpiD1/Hdz
	 MDLwmvjLOFBIdst7+t73CSmzyEKNuTFg+f9o+QsaOSN/dUwv//wkYk5rqsPKaASnrbt11
	 ddGL8g0dTZunN3ZgIyHB7V2ZaivdIGgM5VpRXMfsq7XOMLo/4lJR9s822YLH7uahWhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SAujIrt6;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DCF606A68E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DCF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SAujIrt6
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so35344115e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658392; x=1797263192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=SAujIrt66Bh0m49ubCrgiprV726REaEnWXTfpFlQB9/IcVIut6++kDPCz48DOccCgY
         lpDK2WMyiKp/o8NxptlCzeu7GvdHHf9DXbxzUm/SBHYLmbfnRqmFPkcT6a/0AY//r4zZ
         nVPneKGpsAsXQRIAKJI50lHq8VZ5XiTj4YMob5uoSjwRT+0Dby816CkF1mBDQzn0Tcpb
         FrSmWZBd9o0s3G2ihLKshj4lriba0ArZ0n/Hv4+FVlvdP+5qmxeOMtVf63N0sYI2bJqo
         LBgzZFAwUYh5pphLEsROUikjfT0DIsq4C94+E/AFDsIv6sbvd9AXwsMM3rJcZ5zMb9Lr
         q80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658392; x=1797263192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=dnKB4y4/+QlLTQTyYwZM2HZ98KV66ABjonz3zh5xHvmkqbe/BL9exnH52obYr4HLew
         7vnYyi7h0AYf7AleYbUxN7907lZLK1X274WHks8tXT3pRoJeauldxt+9x1+iE+W0oyZH
         rNIyN13aUUU8+cWjVy/DsZbFY5AbaY86xpYF0rtFdQnP033o6uR6FxOSnHIXL7bvagwU
         hxEfH4TaMV2nBODuDQ3Ss1R/CmNNqmg+/f/RR/LfCNWe30zNFTrZsRSiRHTScc7aoKUx
         Px4FEpnTMkthcJhTm3Z3rCmUKH2lnMFPcFvlaplhKjgyDDbh0pX6xloZD62mKY3tPIfP
         5Kag==
X-Forwarded-Encrypted: i=1; AL+hErHet4dJdy64ceJgoSzA4fQX5Bm8zQ+rOC1UqvaOTzpVmOHWyw+9ywkA8R55HEupG/aXTYEciAn9xu5eGY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ne8KkHvsHMjdWTz7GnE6RVGukTGX8hxxAnm2JFQLJo/hYugSw
	JFdHLTdCN8V4V+7iEPWOH+3IGQGKuaEVvCefH4I/Vgcvh4a0+g6Au+B+8rPurJOW2BU=
X-Gm-Gg: AZFdTZehCn+XmIgsZj2lxwC8HdrQCqeE5zJY7KhaYSXSjbjJltUSJan300E2jkv/ZLF
	NKm7mAWP1Hf8QnoHrmDV0nF2Qd6RQ6VUE2LdKTKeAvgXgC5kBr66Nokml/6lSFeVKeV1kwFKNLN
	D1wZRu7QPTXeuS0lFCjEwGb7k8P7d8oP15B6jSP3Y8trRaqqdKjdW+Esy0zKlmoqN7CVLJXbvXz
	+Wui/Y0sN03EUSVReLbyjL/RXqhb8n8OA5K1WEGlNEq5kjhD1YfU66LFizHuc4IZ4PDIRC9Fe1X
	tBEviEm5FuJeCFgrxpvLfo3AEAIyikCc0scDakwfvaPQ9YR/OD332ANoWq0Evws77nOG78MQ/6o
	fwoYL4zijMp0OtMJ5BXv7ppkkXQ+JKhtfI8I9Pr5/3xf6/PAXc16h5Ms/uS6BQVwR1nETk6bex1
	aJp+u3IQK8U3exI5YyviWO+P8bIUZvuk5QIFy2TuRvTq7zEYyV2Rw9qfsY72rwLLlMg5zkANBrx
	bIMFNvfT+c8wFVoUBzgS5WRNwBSKL1mdRRL/h3rnWxXca0TAELo5mqgnKkY3LTwV1TaDBduLXZN
	9CEGeHcfn4BmxauwfaEJ/youVqXWUoxhbegDqnI9pw==
X-Received: by 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr225314135e9.10.1796658392151;
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:21 +0000
Subject: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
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
Message-Id: <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

The GPUEB reports the GPU temperature in the shared memory that
mtk-mfg maps, but mtk-mfg does not read it, so no thermal zone can
use it.

Create an auxiliary device for a thermal driver, and export to it
a function that returns the temperature reported by the GPUEB.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/pmdomain/mediatek/Kconfig            |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 29 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++++
 3 files changed, 43 insertions(+)

diff --git a/drivers/pmdomain/mediatek/Kconfig b/drivers/pmdomain/mediatek/Kconfig
index a2eb704a773c..b7c0fa40b9cf 100644
--- a/drivers/pmdomain/mediatek/Kconfig
+++ b/drivers/pmdomain/mediatek/Kconfig
@@ -32,6 +32,7 @@ config MTK_MFG_PM_DOMAIN
 	depends on PM
 	depends on OF
 	depends on COMMON_CLK
+	select AUXILIARY_BUS
 	select MAILBOX
 	select PM_GENERIC_DOMAINS
 	imply MTK_GPUEB_MBOX
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 1417ffc22b3e..28f6d84a2774 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2025, Collabora Ltd.
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/completion.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
@@ -22,6 +23,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
 #include <linux/units.h>
 
 #define GPR_LP_STATE		0x0028
@@ -908,6 +910,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 	return 0;
 }
 
+/**
+ * mtk_mfg_get_temp() - Get the GPU temperature reported by the GPUEB
+ * @adev: the auxiliary device created by mtk-mfg
+ * @temp: the temperature in millidegrees Celsius
+ *
+ * Return: 0 on success, -ENODATA while the GPU is off, as the GPUEB does not
+ * update the temperature then.
+ */
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp)
+{
+	struct mtk_mfg *mfg = dev_get_drvdata(adev->dev.parent);
+
+	if (READ_ONCE(mfg->pd.status) != GENPD_STATE_ON)
+		return -ENODATA;
+
+	*temp = (s32)readl(mfg->shared_mem + GF_REG_TEMP_RAW) *
+		MILLIDEGREE_PER_DEGREE;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(mtk_mfg_get_temp, "MTK_MFG_PM_DOMAIN");
+
 static int mtk_mfg_probe(struct platform_device *pdev)
 {
 	struct mtk_mfg *mfg;
@@ -1024,6 +1048,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_power_off;
 
+	if (!devm_auxiliary_device_create(dev, "thermal", NULL)) {
+		ret = -ENODEV;
+		goto err_power_off;
+	}
+
 	ret = of_genpd_add_provider_simple(dev->of_node, &mfg->pd);
 	if (ret) {
 		dev_err_probe(dev, ret, "Failed to add pmdomain provider\n");
diff --git a/include/linux/soc/mediatek/mtk-mfg.h b/include/linux/soc/mediatek/mtk-mfg.h
new file mode 100644
index 000000000000..8ca41b7faffd
--- /dev/null
+++ b/include/linux/soc/mediatek/mtk-mfg.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#ifndef __MTK_MFG_H
+#define __MTK_MFG_H
+
+struct auxiliary_device;
+
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp);
+
+#endif /* __MTK_MFG_H */

-- 
2.43.0

