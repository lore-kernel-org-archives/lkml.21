Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097631;
	b=e/9eO76nxjQ/Wsn9SwZX7mjCrG1NykBoForCDLDNNbOcsYhbvm9fgw7mvgY/WCTT5Q1G
	 CViSQiRpNyqoF4lxMZCKhU6t2z7ghBnp9cdqdk7h0MVHQBpi996cKjzzSHXVEPVcmUF6A
	 EgmQ14fPg/vZWuVU1BKWCLDHIGu/oernFR+ayetZoz5VK1QU8rlKZzMTHQDlN43k0Yvz5
	 qtMgHzi4p0ozYY6NiX00ouIb212qA0PLfj7hHlM59F4RW7xLkh2fv9IQdcslQSaqzFMym
	 rDoSSSXbniZp9p4l9pPbodVcv2Bj4PT7Dcjnk3pRnKBuXn28hPpcVdBpf9BDGDORnOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
	b=Mc9DuHeiMyhNBkEtgPH8v8x/NZRntRvUUS/Pdyq2u3PECRvAEjg+UBTC/rRTx32EjxSV
	 lxTnf+OklAiNt4+KPBs+XX2VqIKFUnC3/vdsWruAZn+pGhizBIzQTG3jbtRN3frLb75JJ
	 +c/Zgn2QjnWj5MfXRcGXcCaUAdJNl9IlvgYu9/a/uFzMojh29oYgssX4JAVlh8fIQYx9L
	 572kNhnCSUyVz7NYfSxFWGQxwa0Qp8iC1R97qtU6jxOTj+rSf8HOgG8rR643XBpJ3yRtj
	 DMvoZOeF2q4e1zJFzs6Fo+eBamUPt+0QNAfFL9Q3dmlFvAIPVeNeAq87BYOZPvGukkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwBatOT+;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647BF606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwBatOT+
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2787983eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097629; x=1798702429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=jwBatOT+bH3613qMvHxnF5/I88s7Udk+IRI+71Z7DPR/O1ow4pAPlgiHjhBrK8HdNA
         2WxwOYPtOGwVmZbo0zvQpk3OmCFbZ5Ty9oi/fo9AXgGJe0QJ+6o8JNdSOIgV5BUqhosi
         YhMgstrDHscGXPrlsJxQ85pgzSbQ0SI9DC/tkfdpJVwFC8TU38J09QFRKof26fetJFk1
         QOwEW8MlLhw+jMOhq3RFoMqAteEFF7TBvz1UIyN/qTv4ABv1rJc+1DMDEn+yIizPPAP3
         bXW2n+nFSW6xKMGpLiSjBagfLvl/Z/2GMxBltcQIUGj7QpWEnEQvmZp/g/FjZER9acma
         c9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097629; x=1798702429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=oLPGLD+lHkZh6sB1rfAFuTA53VBz573cRmn/XRfZF9TWwnH2BCeCVI7Wls0CnSBKES
         vtya+BPuMQ0XNs4Fm3Q/Ky55uA/KOZwuMxq1kuCvVP31gnnIYUluASU2m9V32yAUQPYG
         7+S0bbSdLp8lkrI3AfCBTJ5QiIkvQI8/eXSl/36TPtzcArsLg1xEXYBbrLnXUeN+z1rR
         Q4kh65YyicIxOxIjENj1NuXsAvUrmsr1t/u64lh4p1wiEU+A8xi063FtexNmZeVEeZ/w
         IH4pciD+m21kIUZsH8EF0+fROHkfoPToWLTfU5kWD6kkwwKXeAC+P+1peivyTl07yOZM
         lmIQ==
X-Forwarded-Encrypted: i=1; AL+hErEIovMXzVVYfKHE2U9e3zSbhn1ha7AE7zonQbVRB7dXQB3DSRbh3eFlOAhXBcVFLJuUww8xnf2xVLIE7BQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH03py6w6wt0qZ7FnprkhV5YZZ1Kf4vvL326xSqrYFYcIHwa9Qb
	6jVZ900bfcVRsuQfaz4MW/aTy7BNItT8x+YvTTwK1bgF5Lh4NnzkmqYD
X-Gm-Gg: AZFdTZcLNJoeJCsDE+kY/Ns5rUdMnJP/mdTJVNOk/MXpW8vxbTdOJuGOP8AFSNBaoqe
	GMyr7UW7RWKk6fPpgOS+WngR+Bo4d/ov8G8j5M1IqxHG8yBGRF3V2jBkUQyyTBYcAhrparEutRC
	KAn0DTmS7HMOlIvuve05yMb8SFm1DkV1DDxwOw5UsDVl7oUieaRQAF4Lr6RQSqK70y7P3/2OfTx
	LvqwQJ6M87zcjvSzxQrr067RdUQTdBDLpu0JyDj2wmur+F56tu9RyYM2EfIWkCxKH+X/nbzzgoF
	Ta7UOaBTbgHZVuac5+mJIt5khd1nnuzC91eUD34tOqBJyVKsf55KsZ86usBe/yOS7B+VkXLtocQ
	TfeB6VG8qovLDk7vbvQoTCFOGEpcfdLDL+ZAkr3CGctNWT1SKvqkGejFdwmEQ7emSoDJtHnN4W/
	9rR0X2ln7DXe884H/Y65gt7LwGo8ajRBD2DBgFdx80kstms8TSPvXM1fMRwwEfSJnu17cEKtQbg
	DBZWxbA5KA/hK14J5GLZ00R30Q5AENNmlWgorFwqe22ITI9sVdKyUbcATcmxeSZ8zxnOt9/SOqW
	/IRkbI03BveANjNBeR/ECd6uxTlGL0RPwDlnD0j4YRj++AedFdvA8rVTzeX8fZmh6vhdvGN5cor
	5aDaXNgGu23zRH67TYzimmwW1tMaGFJ3l+mNwO58XBlwVaVFNPd+gGSGpJMgQL/xhFA==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr11175056eec.7.1798097629194;
        Wed, 23 Dec 2026 23:33:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:48 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:54 +0800
Message-ID: <20261224073316.285601-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.53.0

