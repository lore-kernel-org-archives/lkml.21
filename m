Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167677;
	b=Fg+8shE1h5TYwPIhfs0hH6IY+VMemdw+7klW6uO8SY7mZalMCgWcglsA722Fcu9d/T38
	 OJdKVlP4bt/mVFAe64XP9K2QKVE3rFqFBhznFetaw2o9WIybAzmmjfro2NN0b8a4RD8aQ
	 yNTa/ElQs0WTL/wUjvd8ErdgSux6+ou6cn5sJ8msddexbnceJPm9jlunrPZTYdBlqza2+
	 RCn+PifckKQzr6lsGQpD4PgxtGPq73cHj6ka//IQnMigLVrbO57LcAr/NvODI3FNWyQTc
	 sMV7N9qpaYLQEm+Ju4/lbV/QmZR+pXwaxUj7wJZZBLs+yow6aCt43YQuzs5Eefdb16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M+dSpRPdUZ6a/LbqtlVMaKw/HWVFiCkTyOSwa26SWnc=;
	b=ryFlMGKe2VX9vfDWgH+ZZ3TmsLYwXuxZSfHpidA2Q5oTU7aRnoBGNIQ9BNsWihJaFcFI
	 WQh1YQZhRN/qT1Aa79WUzSG6p6vpmNQYaeKFcF/scx/ZMXM/Pwwp+OtjQFGav7OiSGPh4
	 OVMWl8UMTuo34CTm7Allwo+OaBpynum8Q3SOZV3FxE4tzFAG2LdU8S7KQGlBO/X1954Fl
	 bHJ0mYF3M5QRAS17ZmRVZThHx6XTftEijIBj4Buob2wp0OmORXpGC7unz3u0l+RdunSqA
	 lbuThEePkDauMZU8NrTHlhS8vvzzzFLClKNSNqURfiE9lTrLcVhtNzlnNTD2UHiWGEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6hFvjhq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47713606A698
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6hFvjhq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386321F00926;
	Tue,  1 Dec 2026 23:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167677;
	bh=M+dSpRPdUZ6a/LbqtlVMaKw/HWVFiCkTyOSwa26SWnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n6hFvjhqZm08Zg+YdTT8eNRiTASsbl7+40byIxcv13LymzR9r1UE2BZPq3pQSF3RG
	 /u9IcF8dWSPXAAs1zEPJGWwWi95GS9XF37JDxL2IyINO18ab61wOm20QllqsthhtC6
	 3BBMcwOBrn21Qs/vkl1eiYpFkoBuThhNLvRys3nqdikFpUOs2Zt4OTXsC6FG4a5U7X
	 32Ux6vJ7Cu7yvHPQRLsx9ZTC/PQHbexNaDa53uc3DZ2jCRw9pkBK8iH3y4eWBaqd8d
	 UD9OVzKTdwPVf0qZbKkDL89KWhUrkKxjNjib6faANQ4tmr4pGfF7T7S7lD87z/gq3w
	 fNn2dmih4wqkw==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Davis <afd@ti.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 4/8] nvmem: m24lr: Remove use of i2c_match_id()
Date: Tue,  1 Dec 2026 23:27:32 +0000
Message-ID: <20261201232736.537847-5-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232736.537847-1-srini@kernel.org>
References: <20261201232736.537847-1-srini@kernel.org>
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

From: Andrew Davis <afd@ti.com>

The function i2c_match_id() is used to fetch the matching ID from
the i2c_device_id table. This is often used to then retrieve the
matching driver_data. This can be done in one step with the helper
i2c_get_match_data().

It also checks for device match data, which allows for OF and
ACPI based probing. That means we do not have to manually check
those first and can remove those checks.

Signed-off-by: Andrew Davis <afd@ti.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/m24lr.c | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/drivers/nvmem/m24lr.c b/drivers/nvmem/m24lr.c
index 04bec3a5b138..769996f40128 100644
--- a/drivers/nvmem/m24lr.c
+++ b/drivers/nvmem/m24lr.c
@@ -468,23 +468,6 @@ static struct attribute *m24lr_ctl_dev_attrs[] = {
 	NULL,
 };
 
-static const struct m24lr_chip *m24lr_get_chip(struct device *dev)
-{
-	const struct m24lr_chip *ret;
-	const struct i2c_device_id *id;
-
-	id = i2c_match_id(m24lr_ids, to_i2c_client(dev));
-
-	if (dev->of_node && of_match_device(m24lr_of_match, dev))
-		ret = of_device_get_match_data(dev);
-	else if (id)
-		ret = (void *)id->driver_data;
-	else
-		ret = acpi_device_get_match_data(dev);
-
-	return ret;
-}
-
 static int m24lr_probe(struct i2c_client *client)
 {
 	struct regmap_config eeprom_regmap_conf = {0};
@@ -502,7 +485,7 @@ static int m24lr_probe(struct i2c_client *client)
 	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C))
 		return -EOPNOTSUPP;
 
-	chip = m24lr_get_chip(dev);
+	chip = i2c_get_match_data(client);
 	if (!chip)
 		return -ENODEV;
 
-- 
2.53.0

