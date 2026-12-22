Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961557;
	b=OR6Yq8hwK+kgyZ52DGIznEzqI94pzKMKYZDwjAViOQO2tn7ol8NHmTIReWqpcwKtpDBJ
	 e595LKnT3EZMP5mk7DIzW4AVt7XqUurD4cet5tU2wLqfYlQl3yOjvVBopHOrkwa2nIkXU
	 ebBR/QwuOGV1GhdSGGrVCH0ZNxEtBEvC3nH4k4RxdSa2KM1xThF0Lhu1XdmSKG4BJGKMG
	 SeavluryyOcuMiYQLZS63YzRmzBqyZgNFnqLjP+Chyd5yVWbaIV4VuT5lr4WRv+vH0fih
	 wZH2beVgsGJGIVivKHOqoJ2QXWR0eYi1fjCeWOiiDHDiAZQ5ZefEkIZf5LT3nprz6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
	b=XC2UB2gXoooGmWyMG9oO0T+gy7RMMubfH6vCoRhozxBJGQKovz5xDKZmjvxuyD55hYuD
	 SJwe58d45F9oMAoLtt9jnfZv/EjcBVR3cpPST2NB/LZKnMqHqastDFBzCcWjNVNvIu/bS
	 cWXW794CSGpcWlLq8nX5mDAH2MYvZYKVED+5Sqe6fPA7fNnD7tD3wUqY/M+PpVLYvVDpj
	 ekyp0CnGnFCiZQUoDOuiRbn9cjJio7cCCu3ALaLwKEgLNetx5TNSeDSnx78phos6lTAD2
	 +cAmHArElGAfN4pYqEJWjPAWY58U+6LUHuf6Gdgy1Dol3/vEaeemJgJRdXhweHQL/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paXgKaYA;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0633B606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0633B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paXgKaYA
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so889379c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961556; x=1798566356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=paXgKaYAzhzPdxf4jEfEJDCMTPA8VftKyTHo/ZxYrrNxbCE9ronqUcLv2hVfyF+kqZ
         ymTRO0vahykU/y301jU1xFvK/Ppr9G5dN8ApJ5GObfX8Kouxyh3JzhAqJEWgHPdbhlLp
         BlGJNQWT+I7a8hxRQHU1XNexOi5pSIYNoE3gAMxX0YPeHfQ2i24TNnsatVEjoQ1JaeOk
         gBc4FphxCDEPKaZdNMXMRY6Tin9STuwKM27jDmE/fmZfqwE1EFfzbnqO34ewmVKihxaL
         V+cIpJeQktfmCwAAwqujR7TxFT+Uwcjdi24nPURMD/J5ZjyZG0oZ82yeNHCseXt2o9SJ
         B8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961556; x=1798566356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=JIwR5ncBXf/IxnagJ+hNApB9tN04xs65mm1ABJ9c1XnM1CARGDOnJCNFaF6VU4wO5I
         maU+UJrH11aCQlAaOsCS85EgeAopgzbGZ34Et0t03xl5OttIpGBY6PSwJ49eVsQSDz23
         HFCxIC/JpS5AXus+PmTgv8of9S9wtGZxwpUI0DjdVj3aN/vChRGtrYuqTpxeiqS6cFbN
         wsMuW7qrLJ9gCR7kPV2pADtEWTwCik4N3fIttdbxhrXOL1Hc9ikNcgdB7wlq8i3ePrwv
         zjuN5lks38JSg4TkNHOc1W+urpYhmImBvU1QUJVxtIS+/AY746OW/+HvbcvLAOEjNzRo
         dD9g==
X-Forwarded-Encrypted: i=1; AL+hErFHktr/3H6C/QFCnsGaxGLKfrMRfwFWplJRGDZ3gjlhTlWYdf04FoaywSmO0SW1ZoeOnBVMTjq6P5OGMlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI1vwSMg9dl3nxdgd6IPHmKppHXfrpv9tD04sxg+VqTU+0z9Dp
	45kl5yhNDTByAzV36NZC9DvdHxTi4ZMMhIb1k2p7qlpYLsNQOkgMVR5N
X-Gm-Gg: AZFdTZczRxW4izlodVXha7bSVI9MjSgeU8N6/sRsacdHLh81h4GaSOw/xo88yAkLfbh
	JOtWIgkEB81c807DvGA2YP1LeXw0AlnWHkIh+NQyLfpMtbh38rFsK4+pqnXXkv6j1fJCVNsiG+6
	R/uJXdj2DJUsaMkNdlBBpyxWtTIs37p6S1uatqNGP2Q9PhUeJCu4ZZLTwzjxVJ1uwduOzRFprNK
	geNASyOjLTk+7Ds9yeWPEBovLQtWGmqaPQtfHxMLzCuh48DOS1aeXbsTSGr7ejjrwHi7DSxhEPZ
	hcGSRsnlv7uA71x53NIdTs+o7AQCMm6uxuOB77z1H7z7eE+TpUEdezM8rGuz4MS+5Hmx0jo8JSC
	hrNO2f1zT+jfcg4qDsO+il/KfFKq/MRR13lg7t7SJwarLPYy0XRZxYF8XSfk1/5C+3jchhVrwUX
	w9B7RIG3+wYE/qpvgAcYSxc6/rOQ7hZeFQb/x69+BT1rYvxlWDW+HesGM8lFypH+stG1pG/BBPn
	7knMug8wXHZ0Tc+qIkV5mSnoK2tnHr4PpC0aXDShT7MOOkzcpxWSib4sD8i9yKBfBnmihL94bMS
	GnlXA2ahNnA8I6lWsFQPaq7P1xIdoey134wchZqzftFfXcmCpwX4
X-Received: by 2002:a05:701a:cbce:20b0:1c3:7255:fa4 with SMTP id a92af1059eb24-1c9b8372191mr2270382c88.28.1797961556091;
        Tue, 22 Dec 2026 09:45:56 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:54 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 08/12] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Tue, 22 Dec 2026 09:41:29 -0800
Message-ID: <20261222174133.2885567-9-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

The LAN83C183 uses the generic PHY driver, which returns immediately
after clearing BMCR_PDOWN. Section 1.11 of the datasheet allows 500 ms
before normal operation is restored. Starting the Au1000 MAC before the
MII clocks recover can hang the MTX-1 when reopening its interface.

Add a LAN83C183 driver entry and resume callback. Wait for recovery only
when BMCR_PDOWN was actually cleared, and propagate MDIO errors without
waiting. Resuming an already awake PHY does not incur the delay.

This supplies the PHY recovery delay; it does not by itself fix the
Au1000 MAC/PHY ordering on reopen. The companion patch, "net: au1000:
keep the MAC stopped until the PHY link is ready", resumes the PHY
synchronously before MAC initialization and stops the MAC before PHY
suspend. Both changes are needed to address the MTX-1 reopen hang.
Keep this PHY change first so the recovery delay is available when the
MAC sequencing fix is applied.

The specific PHY driver must be bound before the MAC attaches the PHY.
For a built-in au1000 MAC used during early boot, enable CONFIG_SMSC_PHY=y.
Module configurations must arrange for smsc.ko to be loaded before PHY
attachment. If attachment falls back to genphy, loading smsc.ko later
does not replace that binding and the recovery delay will not run.
MTX-1 validation used CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=y;
the boot logs confirmed attachment to the SMSC LAN83C183 driver.

The LAN83C183 and LSI L80227 document the same LSI/SEEQ OUI and model 4,
so this ID match also binds the L80227 and applies the same conservative
500 ms delay when clearing power-down. The entry otherwise uses generic
PHY helpers and does not program SMSC-specific registers. Hardware
validation is limited to the LAN83C183; the L80227 was not tested.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/phy/Kconfig |  2 +-
 drivers/net/phy/smsc.c  | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..10466b2574eb 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -421,7 +421,7 @@ config SMSC_PHY
 	tristate "SMSC PHYs"
 	select CRC16
 	help
-	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
+	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs
 
 config STE10XP
 	tristate "STMicroelectronics STe10Xp PHYs"
diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
index 48487149c225..c0713017e54b 100644
--- a/drivers/net/phy/smsc.c
+++ b/drivers/net/phy/smsc.c
@@ -13,6 +13,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mii.h>
@@ -684,8 +685,33 @@ int smsc_phy_probe(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(smsc_phy_probe);
 
+static int lan83c183_resume(struct phy_device *phydev)
+{
+	int ret;
+
+	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
+	if (ret < 0)
+		return ret;
+
+	/* The PHY needs up to 500 ms to restore operation after power-down. */
+	if (ret)
+		msleep(500);
+
+	return 0;
+}
+
 static struct phy_driver smsc_phy_driver[] = {
 {
+	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
+	.phy_id		= 0x0016f840,
+	.phy_id_mask	= 0xfffffff0,
+	.name		= "SMSC LAN83C183",
+
+	.get_features	= genphy_read_abilities,
+	.suspend	= genphy_suspend,
+	.resume		= lan83c183_resume,
+	.set_loopback	= genphy_loopback,
+}, {
 	.phy_id		= 0x0007c0a0, /* OUI=0x00800f, Model#=0x0a */
 	.phy_id_mask	= 0xfffffff0,
 	.name		= "SMSC LAN83C185",
@@ -887,6 +913,7 @@ MODULE_AUTHOR("Herbert Valerio Riedel");
 MODULE_LICENSE("GPL");
 
 static const struct mdio_device_id __maybe_unused smsc_tbl[] = {
+	{ 0x0016f840, 0xfffffff0 },
 	{ 0x0007c0a0, 0xfffffff0 },
 	{ 0x0007c0b0, 0xfffffff0 },
 	{ 0x0007c0c0, 0xfffffff0 },
-- 
2.53.0

