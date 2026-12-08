Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691901;
	b=hRa9+9P4wR7oT47o2iqxX5MBeFYxBucKYFE625c5wvJkFBgTOp3usSlDE3BDcEcZ1z6m
	 vfxId5PawPbX2LM86ny1vbLs4OIYYnYjZYUomHHOyQ1VW4V9UHB3xrZQMK4FGlyqYXMUk
	 RfUbCBcoD6RP7SRQ7dt6B3EUfACsu+oT66ZbLwuLVmDc2omSADa7H7uKqooulm273CI6y
	 2PaYSaoIrBrmcpMWHY4q/1nmQn6JZO2nGBeWR5W0jY1L4M25FWdM6l1hFU0A6Q4PP/P+9
	 QWA3DCaza88E11qpF60Y9pafbekZGXvz5fDjjE0/+mTufdqywO1GskX+XAz7PtGDXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=erTr/IUm7hBN52nHi3nSXZ0OnFPXpKugcKqfqOIH4bOWhjf7pL/3h5T8BXdO4kOZ52dP
	 xQKff0Tf6l61boaYpPHPtIqqeTrZz/VLv8kWpeEFzW6zWUz+ZACcpi1Fl5jCzeDhj0D36
	 yQwHMfZdFVAoZ0htOnGIyG/lUS4PJohQkNvCqP0IXTAx3+xvkjobD0iRuFRNrsI2CM6X9
	 T+jpWYhi6ZcQiDMM8jXaIbY48K/b6dVQthLrKGp/Xkrx/hOniCe8JuaA8Y7LGJU8RK+FM
	 5Y9uZk4mTV5bFdIWMVlLFWpQZfJAGS2L3DviB55WBztL17ZSt/MwtCzA3gqONCP1uRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrjuBH85;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3026160A2638
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3026160A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrjuBH85
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so6119551eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691899; x=1797296699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=jrjuBH85AI/QyIv+3z7CMaAc2fjs9XOvpEyEzwGSKAu0fy1MtB0sHEcv6qegfhLd+i
         vqRTRemMZtSnWpC2lehDMSJdf+8kQ9T4o+mIK3lrjyQncha0C/KuRegBdV4gAqmhhBZt
         30he8aCUDLWT3zblxKqzhz/cQkkVMIvOeUdnt2oo8XUgffCssRsbpftYQ74COWIguuAy
         ev1CPRlpW4G2l1CET9nx4GQkipchSZVJq2h5RpQXBcnWNxTSq3pz4AJXGkG/6iBjh5ru
         VpbRhHHlGoGXKJBvcqqL+yafmDe9h6Qb9QtQACBPV2S3IAQtgkzI6eUkK5EwUSbidpoE
         FOag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691899; x=1797296699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=0KltSAYeOPlAbjUOYARpvr7zQOWC/7kv5NwJsexuWtiq2l+xabLm+ocqo7swYMeRY+
         WPnvgT2qyW5v14RCj1qUaB9dOgTP2BK0i4LmbdoTamzq6HSjqEu5LuuhP3SQuX1alcYJ
         T0Q2fhce4jkSOzoNyV13JA3nxai0NfCgz4Cisk4JUQnqSoiHWkeno2s0QXrd/1WxlrGA
         f/k05Gh/7Iz2TcbSW5SX+5oou0dtOQ4jDLKSgfHvQrqwbyjZ/sJI2QB1c7mOonO7rz32
         aXXTvuGSwt/E8Ubqf32tsYT9yMHYah4IGwqX7oHh87Qg2aC3AsJypk4ZTXVtwG2791lW
         gAKQ==
X-Forwarded-Encrypted: i=1; AL+hErGnLw8IDCaFd2Dub5tBQBAOQ+rJrCwf8TH9o9ynRWm8ZU0++lGT3YUmy6y6y/VjU8JnSxv8An5wy0ASCKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz+RXrNImWGsoXz5ktb03SgRU1AjhvSPx44XDJFIzuPlxQT0Qd
	tiU/sF1/eZjqITWZMNDEIoPFNpjdC4xyp9X+2Id4rGVXomUOy0undFvz
X-Gm-Gg: AZFdTZcDoGJlB/fxapO7Z20xfyaSjZt/8MREloZSSmjp/eROS6rh5xonDnHlSLn6SZW
	nT3uEaMWUzTOHTXc2LTkPdbKGSTfQnieunWHIJ7bAAOmFDMhslkcjjbZmDl08Y4hz49yanD5qHd
	myYHbHsayhmcsl1cSw9lyMc9uoe4eZVerxkpBnjn25XAk5JEgeLI204xZDhloCNHc6FVfa+sh5e
	qKwed0kzkfxCCdrmCk72/Z7ew2rdhOLEv76PQEIzZv8taw1bKCsf+3k14Y4PmJprWwLzwX1wCos
	El2dKXrhtnQJhfVwXbwV8avA6h6XP38WtEoUVdnn44WYYbbzwIll9bQvlqWwg2Uygm/SpIBQLpM
	JChguUf8Sds34R8PSF7y2v9gUiOlbW3BsyQD/c+bENM5pfnCcxqF4JcuESzvcBnZJ2qR/voJK/e
	5X5i+l7+rqkGH8p4oipBsC3akxnpudMYnLP7h1RL4xFmwoFSWQm9TvGcVJCKkNxqPLbGKG68j6a
	pf1RA043dECXWB8ARyExD842OH1YRpBdNplZIcmwqRzMPnO6sf2QCSbhBF10xpOAXPIqlVAG8Dm
	w6OlKvZ1
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr11258339eec.0.1796691899285;
        Mon, 07 Dec 2026 17:04:59 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:58 -0800 (PST)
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
Subject: [PATCH net v6 04/10] net: au1000: report MDIO transaction timeouts
Date: Mon,  7 Dec 2026 17:04:42 -0800
Message-ID: <20261208010448.2916600-5-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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
index 7063f9e5bc7c..1935b1d4b173 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -41,6 +41,7 @@
 #include <linux/platform_device.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include <asm/mipsregs.h>
 #include <asm/irq.h>
@@ -278,7 +279,7 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "read_MII busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -292,26 +293,27 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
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
 
@@ -320,6 +322,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
 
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
@@ -344,8 +353,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	 */
 	au1000_enable_mac(dev, 0);
 
-	au1000_mdio_write(dev, phy_addr, regnum, value);
-	return 0;
+	return au1000_mdio_write(dev, phy_addr, regnum, value);
 }
 
 static int au1000_mdiobus_reset(struct mii_bus *bus)
-- 
2.53.0

