Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750542;
	b=frcees5LaEGa1QXkPz/KRPFIXwNknS0Iyhw8TJMN4689wxUgCEwYGJlw4Vbjwb+dGklk
	 80I963JhdLRevIC4fXciTkw+QLyaZe2LYcNFlEq4ftTXw5Iu5KOCMN978E9DoAlD0wm9y
	 SX4vig19vhgsvnwWOJ4y9OGMYWElM95RraAe5tIQZ2aqLdNbGWYVMfHMyaFuTuFF3bizh
	 8RXn3HwI1VK7+tNp6M4xP1U7K3VdgWLMda52taIa7FOaM7wxPh7hBT2pePv6GS8s4k7VO
	 FW2DozMVnAv7ougSs1U2jhnH41nq/KNakj3mwWKycmjeKwmG4E/uohtVy5AGI3ONKSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
	b=V5kLvFY0f4T/gLSh1a6AJOLQem0c27E4MjwMpYy6ohK7b48dI3/hm0lcEYPgaAKiHFZl
	 9WqFYoCA7KLpAVdGxMNoLXSUBlX9bMyIuLYZvmMFWHqZsvnhIhMpRVG4i+sH1teMuAZhq
	 8aclWHV0/tDKksHIyjKd5uBInPEnHU7Kg3Pmo4jTjdYWOXmycxLqdhJwsnuc0K9eBe5vG
	 XqLslywS8eqz9N4wTmDEXRDwcyJnzUw7K0DTIL305esqZnVq64Qljc0Vcapsq+ZOYVQlN
	 0QbBRh5I78nAEdipAQRhlU4Q/pkJn9j1VMT//j+tvR4Yk2JiVd1TKwYb0qAVdgcOZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1sU+Pg;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85228606A6A7
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85228606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1sU+Pg
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so13257777eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750542; x=1799355342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
        b=mj1sU+PgmRCogHMMCte4LmDNzn7HO7pT1WF7pJq1QRQL5JF6Ywf9ExjTF+ae8o3GZs
         0jLef6Wth37vX98bfdoPX7PX0os0iUqdB8Ewhbg3UefloZwmSAdPLwEc9TudXRfIMS7h
         G6TqOBw0uHhTPgf2XL+GgaNGZ4A0XZirdaQtvi3pRNefzt9vH1oMBHjFMCTgGV3h/TMl
         dcSIrDn8byQu5OxQ2Lf+Zk0KZPe93Dtu+bWJBOJGxn1mRKgH7tomB+/5LssGG7uZgeVw
         f6Pkgv8oCgdu0BXXRuh3nh9Cog/Te23uZ52kHBLuBKntGvC1LYCivNUx4Vuif80PmKBn
         HRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750542; x=1799355342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
        b=VZrtsWi3bMxxKi211W3L9ZUbZ634zNoqkiVxzbSohfXSJafo+GC4lldB13/NBpH/vX
         ofdyVIT0Rz6bYwJT/ehVEHtNjkp9FThMEKVNP/GWifAyBTGGgKUn1vdzbCJGJVZ080oI
         c4r8Mgu2ZG4NUEnzFKLyEFcc4t0yg8lwtxSjoitWqPWIZiswelMb5FXoqaxconZ0L5Eu
         3HwrrAid6ozyPFWCQS0qYdwfszDt9EWPB5ETAtlrjWhrZGiosJGiok8iuECM4FmOKj6r
         ilrpuJhifd7lFTVDj6iUZLl75gY7Lky4uTuvR4Trw4Pyt1gjY9qnJAFvf1oUxFB4gzUs
         1dKA==
X-Forwarded-Encrypted: i=1; AL+hErGYFdMKaxQjiG1WUo5yVR8o+Xgm8ptOMyK/t/ytwVyB9coGaY1sOzq7RjfHWELm0TvgNOjLQm4TEutIbhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVPSo8IDU9udr3j5yjBR8LSsd5Ghz95Kio0Nbc4frm3ohrIPv8
	FEpnKchH67OT2zIQQWhfxjOQ/WxfoJr0LUoo+3BB0sTTH2jAk6RL8sJX
X-Gm-Gg: AZFdTZe2B5OXeXF8VkgvTs7gDr8ftobQlMkRlJg24m2qZF/McjGV0C9LmZ6/w6+KDW9
	5IlniEnZsVZxU+PfpnP682URFBrdCxR6Ggd2WWVCNMdg49/gv6//nZVmPD8vqiINwbgExysUaRb
	Tv8nSFxNSZCG/pm/uFKDh/2hj7QTg7itDcaRq2bKln+LEBXGXg9wHWNmWXlqxG/PRGqa1Ar0h/d
	I0trO7Dlp3re6EKxNQzdg3+x3NF9RUTEBJF3lQrVrLCyvzGeHlq2fyF1dq/FfKB20wKz2iOS7MD
	H49qN6Xp2uEfO2lmE1uiNBaqPhlanQRCLcqKUdrwA9ebMdtVN9Q4UV4p9XXJuFrQj14hRuJufjb
	Z7Vq7OWuBeqtjzeWymFXguEELvw2XPmI+i51jQoVF/JL5IHtQqoTpLitTIOhsuLjbif2cOymRlS
	GICSdPkj1ag/2XcRlUN0cfZDyxP6YQpI/YwocICTpGTGjQtuaeFHjJlXqGkTPfnLSINTsqJ14O4
	Yz0XYcaVEgcHCfZ+mpRHZl7mm8H8sKNZw7ISQ3ZO22QjWrHxmcLGGkaf1HE9QzNQpQ/w667gRcN
	dTQ6646f76LwtKG10xtnEzRi9YZdzOv37ABDk+TMfFgtTOVLg9E=
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr43475416eec.17.1798750541708;
        Thu, 31 Dec 2026 12:55:41 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:40 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 05/15] net: au1000: report MDIO transaction timeouts
Date: Thu, 31 Dec 2026 12:55:09 -0800
Message-ID: <20261231205519.1376908-6-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

The MDIO write callback reports success even if the controller stays
busy and no write is issued. Propagate timeout errors and wait for write
completion so failure of the final transaction is reported to phylib as
well. Return ETIMEDOUT for read timeouts too.

Use readl_poll_timeout() for write completion with a 20 microsecond sleep
interval and a 20 millisecond timeout. The MDIO callback runs in sleepable
context, so avoid adding millisecond busy-waits for completion.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 245cec63bbfc..85aea837c5ce 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -42,6 +42,7 @@
 #include <linux/platform_device.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include <asm/mipsregs.h>
 #include <asm/irq.h>
@@ -285,7 +286,7 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "read_MII busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -299,26 +300,27 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_read busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 	return readl(mii_data_reg);
 }
 
-static void au1000_mdio_write(struct net_device *dev, int phy_addr,
-			      int reg, u16 value)
+static int au1000_mdio_write(struct net_device *dev, int phy_addr,
+			     int reg, u16 value)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 *const mii_control_reg = &aup->mac->mii_control;
 	u32 *const mii_data_reg = &aup->mac->mii_data;
 	u32 timedout = 20;
 	u32 mii_control;
+	int ret;
 
 	while (readl(mii_control_reg) & MAC_MII_BUSY) {
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_write busy timeout!!\n");
-			return;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -327,6 +329,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
 
 	writel(value, mii_data_reg);
 	writel(mii_control, mii_control_reg);
+
+	ret = readl_poll_timeout(mii_control_reg, mii_control,
+				 !(mii_control & MAC_MII_BUSY), 20, 20000);
+	if (ret)
+		netdev_err(dev, "mdio_write completion timeout\n");
+
+	return ret;
 }
 
 static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)
@@ -351,8 +360,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	 */
 	au1000_enable_mac(dev);
 
-	au1000_mdio_write(dev, phy_addr, regnum, value);
-	return 0;
+	return au1000_mdio_write(dev, phy_addr, regnum, value);
 }
 
 static int au1000_mdiobus_reset(struct mii_bus *bus)
-- 
2.53.0

