Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020593;
	b=G+5Rvopx6gsxHytZt6si70D4U2Ss6ZMwZmex2phMHaRC181xxTKmUkzHk6YwkHH9Lb/B
	 wWkfKYGXHi2IRXtgXQde5Z6UoFoxLBuK/QQmwrn2XJSRmwyQIkoGmoGWtxT/7r4tlZN6x
	 UGhGXdMbzwg4mD11A9zg0bCYNd32L2j3gqxkR1KAI0iOFSF7VdVky9yYsvTUWp/qSEKaV
	 sFszc1h8wlVH3+Dl7HKwBVbcBQ1Na5uDGAq1cJPVIl6GvdhMPjp2F8tfNv1Za9jovmXL8
	 m8EF+dNoT9VtW0y54PzXhv6XpQb3GdbebeEtAb5XrW20ffc3vhaGwisyThgEuK7RKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
	b=bzBIBnq50wrqeCdpYE+KgvYLxxz2C9lezhKfiKZ4jvvryKqo6x2yRh/TPtEh9DJ7gJUM
	 KU0HoO73JOxUJPy8Gbw85PEsdgJhk26T+ZrjCCXHLcPCoVPOwfP3fChn5Was5d+FcwyJG
	 pU4SFiGykEu+3vQbcgD0yK+cTceHIN7hlbFySHWkZ3mNdl3mXaQua9UzYn/hQ9R57xtLI
	 kr+vPavY2IFVUUKmfHjw9EsLknYlC1s+hLUzHFJ5aV4CrQl2tFpXZbYx7HQRtwVXsK7Fr
	 ziIf+7OR9peHzkje07K75M3xIw/SHHrwe36xZzFzsiFnew6MNFoaIbp1T9i4tJvyQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlo+drKt;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF7606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlo+drKt
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso4923450a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020592; x=1796625392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=qlo+drKtWPQ/Un9EMwzXiRESzjY00U/3bBge2DR8mGTvaluhqQuZd3rKzAjX5rzQv1
         fo25WnLCHSWf62RB9bfDN+NlsC1O3CVOYfscYBWER7amg50U6fKoGcDdK9JMHnH+z6On
         tJUhxS92QGbeotxSkHxPDCWUvRD1ipCj5PNbb1UvIkfObCTvgAYyx5gkirefyAQNtAbR
         Tzsyzs4K6R9lsN2KwYb7kCpsKzaQDhhELvsgH0J+X9Dm/4uycdJ99haTz4QdWj7eyQjx
         RH24Vk6tleFC3lW/KLAFpbmA70IwTb8GSBn1dR4Os1sWztlXWcCGfECkgOnk7+mROhBQ
         i3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020592; x=1796625392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=hJJs8tpMvM+Uo7msekc72SUJFw3oX9Z6md5OuPCfLYe+Wz31JcAWlaW9pK3PjCLNyN
         n3GoaRGHMMdc4epy+eD3Mm/zKQN2ewrgawZXUMweGITCBf/IF7VpaSaGvcyhnZTSCcc3
         RTfnWdOWM4WwFOJaxglxn1G4sgPBBYz/OxeMji28Ypk4VLB/of2WoCF4Mhj5StL6nB5a
         yf+C9RkXXDFNzTmZGQP/n+91BV7cB/ZQOptQjOZuHq/HWxH7YfzmbrUMvg+7dJoPlY9R
         5DmMQi0VLxpkfquL7dupnVbIzOJWbXuzSw2HZAXrUkBoVmGgVk0k+E590iRYsGSA+iIZ
         KE9w==
X-Forwarded-Encrypted: i=1; AL+hErH2m6YqiQ5N81B4ybZAPRp12WSmz2VytbjsmX+ZbvngomegZx5l+VjjOl3zHn59DtgVjmlnOX9aFzr3XdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+moSlnc5O4tkcjZ/wd8hx+jII57KswW4kUMDLBzSXm2VZqYiZi
	sCbamxjaFioi2j1GdFDaT7ddep8Q/DFymvBsOh9WNvVrpF/g1Nf6fZ6a
X-Gm-Gg: AZFdTZfggsQXdc9H+lcyck9WPGsxr9U0EqExbMU4700LHlEuAApy+4LZ+yvGtevieTC
	XlTpQB3ZbFayY8+M3/9SPbXTJnu9umhON/t0fU/TqqW4Aj36i024HIM4V8uCPY68dt8Twnz2DTJ
	cG4xRVwixJNksAsLF54YPalFlQgrf9hybdVrl7CmoRAQvGIAa8qayT3Zkp9gLegq2kfijE7yn2/
	FKtJAlIzcB6acU/AprP/occzHCD8ylVQu5fOwNyQc35rSwbvsdPcnXsjBj7nBVKV27Xzlz2yA0U
	3Q2fCxKAe7rIurdqSvR9Ro3TBOuZQpX5sm9imUQAURw9k5YjuOJZSPX/mS0pkIskU/Q6r7cFd+k
	AWrKl+nkYjXQzokG7iel5rVBbYzYnjQNJCuGkhwxJDSjyH4czuhM1Hja9kJErp5JnFbr8xuhJXS
	I7+CW2o6+ijClPpp2NFQx7vz7QgLEt1Q8PsaN3NoSfSrqbOFgLrRGiFBVQGjxIIDeEUVWnWTS0J
	x8sDGhAwfSKsCSo3OoHYaLFpoudYXso8O9dksMHpvArhHhuRMKII2Ufg19nodPNH1MHCLzGV0+d
	2oUx9JoVyNmKT3IL2cqthHLLb9heAv5ifzn0Vppkx5Lfc7ZT
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr34522094637.67.1796020591936;
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17596096b3a.4.2026.11.29.22.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 1/8] phy: core: Add common helper to add phy phandle device link
Date: Mon, 30 Nov 2026 14:36:00 +0800
Message-ID: <20261130063607.294823-2-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

It is very common for adding a device link for phy phandle
for device managed phy helper functions. So add a common
helper for future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 46 ++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..b7550ca37e66 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -606,6 +606,27 @@ int phy_validate(struct phy *phy, enum phy_mode mode, int submode,
 }
 EXPORT_SYMBOL_GPL(phy_validate);
 
+/**
+ * phy_add_device_link() - Associate the phy with the device
+ * @dev: the device consuming the PHY
+ * @phy: the PHY supplied to @dev
+ *
+ * Add a device link with @dev as the consumer and @phy as the
+ * PHY supplier.
+ */
+static void phy_add_device_link(struct device *dev, struct phy *phy)
+{
+	struct device_link *link;
+
+	if (!phy)
+		return;
+
+	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
+	if (!link)
+		dev_dbg(dev, "failed to create device link to %s\n",
+			dev_name(phy->dev.parent));
+}
+
 /**
  * _of_phy_get_with_args() - lookup and obtain a reference to a phy by of_phandle_args
  * @args: of_phandle_args to the phy
@@ -805,7 +826,6 @@ struct phy *phy_get(struct device *dev, const char *string)
 {
 	int index = 0;
 	struct phy *phy;
-	struct device_link *link;
 
 	mutex_lock(&phy_provider_mutex);
 	if (dev->of_node) {
@@ -833,10 +853,7 @@ struct phy *phy_get(struct device *dev, const char *string)
 
 	get_device(&phy->dev);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -912,7 +929,6 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 			    const char *con_id)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -927,10 +943,7 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 		return phy;
 	}
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
@@ -982,7 +995,6 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 				     int index)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1006,10 +1018,7 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -1059,7 +1068,6 @@ EXPORT_SYMBOL_GPL(phy_get_by_of_node);
 struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1073,10 +1081,8 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 
 	*ptr = phy;
 	devres_add(dev, ptr);
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
-- 
2.56.1

