Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307508;
	b=eITWuTqhJghI7wzGBxcZ3KpcMhR1DLkiQXF+QujAzRwj5Hi14aMfpz5AHY9TE9oFFzjZ
	 KuhC7dY3s9HcOLLnWUoneHzmWsRjU+pb4bfig3vh7CI7CZAuKzEaoyNutq87CaqGWBA1v
	 1V+rC+g5eldhqXXxb9k7Z9Pa/JV7KiBrE7S2+AgRAYgFCX845VlaiJZh4kVE6ybP/Sv6i
	 5nHPrPF71NoGzVW6nb266XYg4s8NdWZXEzoIyJhU0ATGf2fcLqwYNmelqVx35hw1jOcdR
	 92HQatIHYaU5Q2u75BPIQJazXLcSvTU+1dV5r2cBUM7zZ3AkRzfmQ3TM3VS7QE/+Axg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=lhpvES8EYXJcYwiOLty3nm0ZWkAUPzMtmqvgFccayDj4TJk3NbvfBrnwDEp6sr/HR1wZ
	 pZr9tbxCN2KtCc5GV1LNIEbrgDi0QDWuHlYZFJQQKsBHvFTSEi2JzOp+vF8869KwLIxWB
	 harasMJ3Duyg0dWgZneqL5KKtWXK+LZ5BZmaZj1+Z6iqQNtqkTlvble24juCxyapTlR6s
	 /dhqAduiyt5B9ChZ18kF7jpUfzmC6cmj1HMUu+LLsLy9+L5mCl/x1Jroek+e6kNk26txC
	 1JCq6JRtzgvNqVRnr65ZOK3Fyy8HSkNuLwLu6OcOaET+52w6o76pbNQNeyU5FWS8z4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp40yVV1;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406C3606A6B9
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406C3606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp40yVV1
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso392494eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307507; x=1797912307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=qp40yVV1xj7Igfd9FF5kxDgkikkiggw6ib11Vuxreg5q58j88fAzI1XYre7tMggUPy
         iVorIRyPVaFMwu8l+FnCD+V7bIpBhxJcGk5BeBiSIJa+GjUx+EWb71vJbHul5Rk50lTP
         d78RkO+3C5VftIcy/wPHZj0xEOM2G5AjvdA02JFVocC2cwwGYziwzmzgEVGQL5XufTGp
         fMTjouiIX33Hnt2fy7lmmXPO7Zr2n+sf+Ga8nrI4YzaaNuNh5qkG+R3C6kvg+z/+mq6G
         ty9s0a7Cg1R406TsJm/aUX+6Jno0g5PrneOU47a2Kfs0ts/0FflVjqF8BhpqwBwiu5cg
         WlzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307507; x=1797912307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=AIcvVdLbuB6x+0WoQ82jbf0dnbICSIvBD/ObAh/DyalmC6WIB9Jobdpk1V3lqGq8hd
         U/Vet42Pow6+IIBqgfynmNOgfLiIXcefNfxDJ8nmzu2zROP7IORuAapbypWh7JgXVTEV
         sOM/fsGD/MMjyFR7xBVkNHJcMScGCOM3R/17gaGYDZsBMtnXgicoij/4JMZHjm7rFMjr
         SJHn2SF2uLt6edl0yXUrxsVxRz6AHx6G2lgdN9IC60/IKVAzwEkG5vYxAKVLNXcG92vj
         EUFSGrArvWt7d7puToaNulcsXeSVplzVcFSicQVz8GXnlJ2ny59dKD0fK29E77nFK9m2
         NRBQ==
X-Forwarded-Encrypted: i=1; AL+hErF+JercF5NM1bKOZDxC/8RMcjZ+BYDecn6o2TX9Peesbpe4NVHGq0N9pdQ9bK2R84x1yTEdz1LKzH/lhbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx1R9Qb/nWLEg3KJzVQJ0fMUAGvVcj8DOpFqKDC6AGBQtrb6Zu
	sp2LBNM1MjNXgu4yUhYp4bV3M8NNznE68xHcJ3BhdHpmQoViAGi8wwEn
X-Gm-Gg: AZFdTZcKCQk0ZVOAwQEAbBJ9Z4Ol2a6C1sAORz+BgZDVlpqHitLdibl9XcrbrFGVx4o
	eakmlKo93fcKcULnI4ZAkoWTNSRCpG/UDvYiO4dCqV9EI0uvVXmp+LBAmTdSKGmWUEaLOYPGIgF
	DR2a6ip8b5k21INvh8t9NgMhPmUmhILDGLZV9/swiP03bL7ctXpOpz9gX9M1pan0av5GnCIIbHY
	fRo7TDbSlVcIuVqEMLRSIAXs373cMf3o3aJVaxxYGnYyjAsI2BlNiFSAr4XfBEPwOn3H2zWbBtC
	1tR243dLsr7wjPr78wHtvqoYP1Ty6//2/qlOfis/9CINujuK9UahHkIv5+K5z6JAZ5s5xEjDPJa
	5/epcYFdl9CpPPGWbgeQsk/A+k2nruSepkuIUsCpCtouTFcRbxiV1Tj5Ema1WvO6Pno4ShMV8rb
	4HO57qe9Us6wtgEcObtcXJqb0Vf55a0+qvb33zcDO2A3UxQYKANKVSC+xH+ZXxwXmixrHj1dspB
	E9zrWcEDVrd9MK+uZvUb9d2Al70EeYbTRwK2/XSkj5OKndg6CimL1VgtMbSPcc4piJBF7RQ/ZMK
	d6EFeyZ+
X-Received: by 2002:a05:7301:1f01:b0:375:e4de:96d3 with SMTP id 5a478bee46e88-389fc98a52fmr9708630eec.31.1797307507162;
        Mon, 14 Dec 2026 20:05:07 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:06 -0800 (PST)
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
Subject: [PATCH net v7 04/10] net: au1000: report MDIO transaction timeouts
Date: Mon, 14 Dec 2026 20:04:49 -0800
Message-ID: <20261215040455.33732-5-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

