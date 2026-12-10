Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875072;
	b=oRhxX6jtOSjYHxbF78O2dey7YKauBWLd9mctQLR+6+pnaQwF1/1V3ZmaQ6kC9jPPw2rP
	 pt+J4yWEgEHd2V0ICq6ORTpSNWiVUU6Q/4loZjV8OJXCORSj8ZDDWaUBTEHEnq9VrTfiM
	 L+iJOi6vaDhbXszOw1EO01ZnWq0mYcEvXPgLPdssCx0+xbJOTza/oMXXEUlnHpmGiYXPM
	 kNwLCz6E9/hUof/rq1+c/3nzni+DsEflb3DHGkK8P10Zl/7W5QBd9FktNkLyV4rJy4cP3
	 8d0Pl2Wyl4QZpq5VAJyQO5lIoq1oJqyBHgjRcy1HCBGMitBTNGuwg2CaA+TpfJZsa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875072;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=qqW1bLnInPImjce+rAwGeVBFtPXedO6GGBVHzh7ZG+s=;
	b=tExhJCnZjNP7WEZqCbaHoLcTWONNBOY8+kjiF6HgtF6Ej6LT8sseyp4ucl8/wN5dkiHJ
	 xzhbN2jyxxwNG33P2uV+l/AeaEEppyU4JIU7iBy7YwrJITGiP3krdtJsQX/aP3jn7qOad
	 k6n5Fl5QXsPgHWI4k2V10xZ+yd3Rta9MzuV5nYNpjKi2WdFBANr0TY/WtJzzJCr8sjnp3
	 EZmRa4Nds0MBQw5WEg7T5Counm/7rwSJdQvUudOfKyK/Ncdinyl4FTljnd6S8A1OwOj4F
	 sfVX0FBj+DY05rZ2PI1/4mXTmwSn8S4TweirOSkkLK8c4+6xkqVeuW8qCf5S4SKmuYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IA5EiDYx;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE05606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IA5EiDYx
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70649a827;
	Thu, 10 Dec 2026 11:57:47 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	romain.perier@gmail.com
Cc: linux-kernel@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH v2] regulator: act8865: Tie the power-off handler to the PMIC
Date: Thu, 10 Dec 2026 11:57:42 +0800
Message-Id: <20261210035742.4125107-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa25e19a10303a2kunmab2f6b4569e02
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSRhDVk5ISx5ISklLTx9NSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=IA5EiDYxSQJUGSy+24lGTN30s+mtHK5wM0vpHDM71HMoNo4q78dlIwljJ0rfhX1DtK3DpPm2c8Sibq5avJrPVvvnKvJBH9FV+3iOZK40/ZnOgdFqyPlN9c0IztJuGsSl52rrY3bMmOeWj3EUl/9liUwYhD4YHUtGMGOdVTOTig0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=qqW1bLnInPImjce+rAwGeVBFtPXedO6GGBVHzh7ZG+s=;
	h=date:mime-version:subject:message-id:from;

The global power-off callback can outlive the I2C client on probe
failure or unbind. Register a managed handler with the PMIC as its
context so the callback is removed before its regmap is released.

This issue was found by our static analysis tool under development.

Fixes: 2b17fa2825fe ("regulator: act8865: Add support to turn off all outputs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
Changes in v2:
- Drop the unreachable return after the power-off wait loop and mark
  the callback __noreturn (Mark Brown).

Codex assisted with the v2 edit and verification.

v1: https://lore.kernel.org/r/20261128110234.875419-1-202300460064@mail.sdu.edu.cn

 drivers/regulator/act8865-regulator.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/regulator/act8865-regulator.c b/drivers/regulator/act8865-regulator.c
index c2460f5904b9..b1270ddeba73 100644
--- a/drivers/regulator/act8865-regulator.c
+++ b/drivers/regulator/act8865-regulator.c
@@ -17,6 +17,7 @@
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/power_supply.h>
+#include <linux/reboot.h>
 #include <linux/regulator/of_regulator.h>
 #include <linux/regmap.h>
 #include <dt-bindings/regulator/active-semi,8865-regulator.h>
@@ -572,14 +573,13 @@ static struct act8865_regulator_data *act8865_get_regulator_data(
 	return NULL;
 }
 
-static struct i2c_client *act8865_i2c_client;
-static void act8865_power_off(void)
+static int __noreturn act8865_power_off(struct sys_off_data *data)
 {
-	struct act8865 *act8865;
+	struct act8865 *act8865 = data->cb_data;
 
-	act8865 = i2c_get_clientdata(act8865_i2c_client);
 	regmap_write(act8865->regmap, act8865->off_reg, act8865->off_mask);
-	while (1);
+	while (1)
+		cpu_relax();
 }
 
 static int act8600_charger_get_status(struct regmap *map)
@@ -724,10 +724,11 @@ static int act8865_pmic_probe(struct i2c_client *client)
 
 	if (of_device_is_system_power_controller(dev->of_node)) {
 		if (!pm_power_off && (off_reg > 0)) {
-			act8865_i2c_client = client;
 			act8865->off_reg = off_reg;
 			act8865->off_mask = off_mask;
-			pm_power_off = act8865_power_off;
+			ret = devm_register_power_off_handler(dev, act8865_power_off, act8865);
+			if (ret)
+				dev_err(dev, "Failed to register power-off handler: %d\n", ret);
 		} else {
 			dev_err(dev, "Failed to set poweroff capability, already defined\n");
 		}
@@ -769,8 +770,6 @@ static int act8865_pmic_probe(struct i2c_client *client)
 		}
 	}
 
-	i2c_set_clientdata(client, act8865);
-
 	/* Unlock expert registers for ACT8865. */
 	return type != ACT8865 ? 0 : regmap_write(act8865->regmap,
 						  ACT8865_SYS_UNLK_REGS, 0xef);

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.34.1

