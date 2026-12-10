Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866936;
	b=1Pt+uMis+HOP9s0xgXBklq9qxiTNlfJM3zKH5Rcz7hgp/igcEldr09fEKCJvgZf/bYaY
	 mdPg/P9bbbh5b13aZHu6ZbuHBHkXPfVHN9Olv/v+KJq3cnN+FMXdDq+qKWdtMI/bVO21w
	 96Er3rzDa3/ukSTZhkatUrGBCMP+XH+i86INb8YK88wAOEnuv0CzYnqQmpzLJJ6FqktRy
	 4YLM4dEj2uwt+zkuPS6z5cxqoHQEMkd4NL6qe7UtuwgZiYq169vijFSScINxpYTj6jR3D
	 cpsADSJlxpKy0ZULXnlbgdgS0fQ91Qqo2i5mXo7w0uAEtFsAGx9EeZeM31lu+JZVzXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aUSj+71LuQS8cLnawRJXygvQDwqNzGJnPmigcYzJPbs=;
	b=aqfmRwTJnzRDGBwqYGedLfFB1xSyn9ExsylMRhk81VwE0il1mg9sQgERaU0s9UbjCkBj
	 sZ46X4y/fioOsEXIPy50ZWWZMrh94gqaTe3BurOP4Vhgqmkrsz8JYChS1CLeAAu211GFT
	 Gvci7Uw6s9HPHUXHbO3pnS4Vvl1YcQkf+rcopYoN3/3VTIuAB3D65JEM68BAPHQjB3rSe
	 oYCJnLlJwXPbNtMkuJAAeF0EyC1ydKBdu1INVJs6frd0VlnBOx4Fbx6/IjXsMM8RoxJZ1
	 AvbdRDc/jF0U7YysAFyVRJIMeXfx295HkrUko5uKR39oYMass6oQixv9tTmIiTqWIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t13vQNUz;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06B3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t13vQNUz
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so284104eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796866935; x=1797471735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUSj+71LuQS8cLnawRJXygvQDwqNzGJnPmigcYzJPbs=;
        b=t13vQNUzBolTCv4oe8iqyWz7Jm2csVAkoFi+ZZmGRDWkZlhco//7UUVN1Z9Ca+8eoj
         UXpkB9OF+vRdMGejpTdRh69p7nZT72z2SVFtCxqrfIv+nrrqH7tJ8XU5scdkpNhkF/Wc
         8HyUvVfkghsn96/Yyj3KaLFIXqwS3uAyJ0hKXU4oNVhdasBoq5yZWNdC9Hvjv6PJL5O6
         gKFyfIJ4Bb4XC7df1iKI8qKzMcRPn91aim/wE7pfN/t9g0GTDtd54RVsv/ff9qpwqkN5
         dk1TrP+mXwPlTRYv+KX6oj7eh+8lu7RduPd/HoSprJifGBDQXyMJlehv2U52mGGf4kIO
         kXiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866935; x=1797471735;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUSj+71LuQS8cLnawRJXygvQDwqNzGJnPmigcYzJPbs=;
        b=i9yPUPpdwCfGwXmpaoWktBppmB+0kISOfTHon7U70tVFsrtXsnIVQdW17SYu/MDLSK
         2MwkRqknSLWhfxwuRfjoa9f/WYF2bq7RmY4Il2GMjOkULeRfnwiZXB0HDXw1ePlflVXp
         rNYn6UNB1Z1tBt7yFlhRQoChyHXGrKb76EkXSTrt0ItbBrDo+w9E88mYN8PGm2a4YDQv
         uDSCf6AKg4+B/c0gr9g6SypyOG5zGvaIqUHrCOqkh2J4je23CdT7IQpBtmE7p3HNDu5Q
         Vt3DEJejGJf7LGRa5F9RLZORqY85YU+YfORRu4X1XhFSWvOU5NBL521JzmnlfEA8FcFg
         slaw==
X-Forwarded-Encrypted: i=1; AL+hErFME5ttF8du7HxUZ/pqUikjn9KQvNpsEU3QMm3JBV8xthOOiF24ZgCBPW0W+vE3o04yTzHJmVVHc6YvsrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnxnWHYH06pXcbhqby1wkxzNq5AhbEXsctcP23yFqd2yq0hzEh
	+UVv+knw87dlr6rs/oVBjAVrbvdCDySH6kDxvm1Xq2kq4G/hwDOwfqiG
X-Gm-Gg: AZFdTZcHirlAtJQ4ZUD0qeoutGuRDOJeyZakStpnkBTcaCdqhVHfwlItWCJH9CjPqPx
	9JfIXzVwERJTPnJ1Cr3cgr+PBbZ4kxPOro2OMW4BaX8o/Zks7RvbAp3vH59iPKmg90Ina0Yr1Ei
	4WReCwTz2OrFRiFXEztXZ4B0rsgj4g9ff0xKo1CXyJbKWoK/TF68eiQN8xpbEqYWdIdYGpzBtgs
	H3uS6A1c48W5/rv7F5+oNBAzo68wqyQwndxBLKrYM3/T67fAOlMWJ3Spw1loFqlD0K1l9TrWztI
	4zk+UBIB62OhTNZtDQIh9S4rck+T/bukpA/9nbQCtA8/i/gz6INKdorSneE1is0ESnf6EEfAuQc
	97RkIgiZqinW3yKsYHxWOwdxP39DsW/o8ViUSzCVuwrjwGCO9eUigY00cobg2gH0jYNwZa5cqUv
	ER7yAmEVA5uS6tkP2Dl9RaxV9RZoOGWWnBEpAbK7FEKC8//4WMxlfnuyuF/BahfCBdWbPdsEv8U
	g8NS1AAjUAb6m2Mo1b+yig3tQkaSlsR8CcS2Z11SmaD9JRQOA2uomqc+SKANQDCWuRZKwkaeHGv
	yUE2+SCc2DaEpUGr/wDHQe8mmYCjQNNipRAnTDpofEZ2HP2zNQTcC5qjN1YK/dLG2ryVfB1QN2g
	=
X-Received: by 2002:a05:7301:d813:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-389bc346eb9mr4540979eec.20.1796866934732;
        Wed, 09 Dec 2026 17:42:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15943566eec.29.2026.12.09.17.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:42:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Eric Anderson <ejona86@gmail.com>,
	mfd@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 01:41:55 +0000
Message-ID: <20261210014155.1436295-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Since commit a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in
atomic phase") rk808_power_off() runs in the final power-off stage, with
interrupts disabled and from an atomic notifier chain. That is right for
the I2C PMICs, as the Rockchip I2C driver does atomic transfers, but the
RK806 is on SPI, and the Rockchip SPI driver always sleeps on its
transfer. Every power-off of an RK3588 board with an RK806 now warns:

  reboot: Power down
  Voluntary context switch within RCU read-side critical section!
  WARNING: kernel/rcu/tree_plugin.h:330 at rcu_note_context_switch+0x39c/0x3e4, CPU#0: shutdown/1
  Call trace:
   rcu_note_context_switch+0x39c/0x3e4 (P)
   __schedule+0x9c/0xddc
   schedule+0x34/0xe0
   schedule_timeout+0x80/0x104
   wait_for_completion_timeout+0x74/0x154
   spi_transfer_one_message+0x3c4/0x640
   __spi_pump_transfer_message+0x1ac/0x480
   __spi_sync+0x2a4/0x428
   spi_write_then_read+0x11c/0x200
   rk806_spi_bus_read+0x54/0x88
   _regmap_raw_read+0xf4/0x174
   _regmap_bus_read+0x44/0x9c
   _regmap_read+0x60/0x108
   _regmap_update_bits+0xfc/0x14c
   regmap_update_bits_base+0x54/0x80
   rk808_power_off+0x64/0xfc
   sys_off_notify+0x40/0x6c
   atomic_notifier_call_chain+0x5c/0x88
   do_kernel_power_off+0x54/0x6c
   machine_power_off+0x18/0x24
   kernel_power_off+0x80/0x90

Keep the I2C PMICs in the final stage, and register an SPI-attached
one in the prepare stage, which may sleep, as it was before that
commit. Sebastian Reichel proposed the same split in 2024 [1].

Seen on a YourLand CodeBook (RK3588, RK806 on SPI).

Link: https://lore.kernel.org/linux-rockchip/20240730180903.81688-1-sebastian.reichel@collabora.com/ [1]
Fixes: a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in atomic phase")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 16 ++++++++++++++--
 drivers/mfd/rk8xx-i2c.c   |  2 +-
 drivers/mfd/rk8xx-spi.c   |  2 +-
 include/linux/mfd/rk808.h |  3 ++-
 4 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed6..97b585354 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -761,8 +761,10 @@ void rk8xx_shutdown(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(rk8xx_shutdown);
 
-int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap)
+int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap,
+		bool is_spi)
 {
+	enum sys_off_mode pwr_off_mode = SYS_OFF_MODE_POWER_OFF;
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
@@ -874,8 +876,18 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 
 	if (device_property_read_bool(dev, "system-power-controller") ||
 	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+		/*
+		 * The power-off stage runs with interrupts disabled. The
+		 * Rockchip I2C driver has atomic transfers for it; the
+		 * Rockchip SPI driver always sleeps, so an SPI-attached PMIC
+		 * (RK806) is turned off from the prepare stage, which may
+		 * sleep. Drop this once the SPI driver can transfer atomically.
+		 */
+		if (is_spi)
+			pwr_off_mode = SYS_OFF_MODE_POWER_OFF_PREPARE;
+
 		ret = devm_register_sys_off_handler(dev,
-				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
+				    pwr_off_mode, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
 		if (ret)
 			return dev_err_probe(dev, ret,
diff --git a/drivers/mfd/rk8xx-i2c.c b/drivers/mfd/rk8xx-i2c.c
index 161b25fbe..f6e137ba3 100644
--- a/drivers/mfd/rk8xx-i2c.c
+++ b/drivers/mfd/rk8xx-i2c.c
@@ -243,7 +243,7 @@ static int rk8xx_i2c_probe(struct i2c_client *client)
 		return dev_err_probe(&client->dev, PTR_ERR(regmap),
 				     "regmap initialization failed\n");
 
-	return rk8xx_probe(&client->dev, data->variant, client->irq, regmap);
+	return rk8xx_probe(&client->dev, data->variant, client->irq, regmap, false);
 }
 
 static void rk8xx_i2c_shutdown(struct i2c_client *client)
diff --git a/drivers/mfd/rk8xx-spi.c b/drivers/mfd/rk8xx-spi.c
index bb85fe605..fba4b0582 100644
--- a/drivers/mfd/rk8xx-spi.c
+++ b/drivers/mfd/rk8xx-spi.c
@@ -94,7 +94,7 @@ static int rk8xx_spi_probe(struct spi_device *spi)
 		return dev_err_probe(&spi->dev, PTR_ERR(regmap),
 				     "Failed to init regmap\n");
 
-	return rk8xx_probe(&spi->dev, RK806_ID, spi->irq, regmap);
+	return rk8xx_probe(&spi->dev, RK806_ID, spi->irq, regmap, true);
 }
 
 static const struct of_device_id rk8xx_spi_of_match[] = {
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c8..1c3ac851c 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1469,7 +1469,8 @@ struct rk808 {
 };
 
 void rk8xx_shutdown(struct device *dev);
-int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap);
+int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap,
+		bool is_spi);
 int rk8xx_suspend(struct device *dev);
 int rk8xx_resume(struct device *dev);
 
-- 
2.47.3

