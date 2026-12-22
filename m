Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961546;
	b=MJk4sL1QfEHq5J/wdiv33ZZrZ1kjckWPedEGWfne3gm7o0EDH13jF1n6jNQoRtRgJhEr
	 LovCzNwxxpfLxI7kWvz+K1xgh1q6//TfviIxBJsvx6v8lFFOL/iq7W6Dw6rvjkIsZ2I2g
	 rDyRZo7nswLAIvZ2FSId4b4616+ns8EX4ny+bdZEtAvayBFnDSUtn7+5AoDq4HJp2wbGU
	 w5P3ZOdctbmT6AirZ5mErZw3M+Jgpp/a8ksq1arF7mVFo6L/SWPUZtIkRboFJSRM8dGM+
	 CK6P6c4t/d5wI9O7jcOCqo3wL9efTFVUZcrpJglBJspM4RZ6vXqRxj9FgSNnwELhw/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=vyVDnTs3vcTACHKdxF9MCJ6ZW+ohSsx29punuamhtDpIiabSPH8N0tsbqAJPPgaZzuCy
	 vr0YxYqlX8GOmf1737jEwFLXVGFl7JA8D8HHbI5C7GESbedhLbOwzO2LR2O78353MNRa4
	 jcfbqmb2FnbNaj7tpPkRMJu4O6nsp3SvwwoyyYSYzYG/Yw7hCnuH/wF63BNjRNgpGtJEz
	 of01vCLD6JmuG4902pYzDh61ovUwYXXJaGaIJsqYPMF6QYOFTdfBdhGZa1uQHwYajy8A9
	 ZXkw2i5VD+RnnPOnUBzJ1VK4hoH9iK299P5EZnq/q//qMcq99YoAVSoy/4QSWJNRBHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=narnLB1V;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF15606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF15606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=narnLB1V
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so833588c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961545; x=1798566345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=narnLB1V35Y6azc8H5sYBbUfka5wlKSfZh9HXXrOIHjn0PQNOW3WZ+c3SSvqwNrkX0
         PdRRReTVcvmJgSrXbu9jmW8zy6MKR0JqxGL5gdj/rIlDrlfZrlQm6rXxVPbwZ89rOsO4
         drNm29HhLRFSSZteesEQdzvLQKXATJv5k36Mro/mHw3IjZbu+P10wUARqQMCtmC2oHtH
         m5PTW6kV/D8NvqND2dM+3cM+/Cqb3oRFKWGS7TdcPkT75fB57H/xrYOR8lxL6AEX9+7n
         /wR4Wc32n0C8COaXO0DohR+YAkEErUzJ/ZS68l13siVQPeqX/JHv5Ip0C4hzlbgWQyrV
         OojQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961545; x=1798566345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=tmMGqh1gEuzUFNdUycd7sCOhZgIw/vqNgs7P+q2mb51WCpDwx/hM7fclrVUAo3hRVh
         3BZLz+0JJhco+RoJkd2iT9Ckn6Yc11KTRfg3zxCw1ZjpOJrbO/hLRrgtnO0iJEd+0Ytr
         9iDWpvLEirxx57Aop5fdnG7LZvzT3z3O0nDkn4AEzQv/RvDzsU9Mix7Gw/SlDZPTzXc8
         BBS93oHvlspza8dIBm4EJQ6rdYzSudygCZosvSW6Wy1ve9QZf5RxT0CWMAe+Djv4PcoS
         b8zJ8VEm+YKvKYbwA6vDSSBsVX3jTqaEE0w/UMlBHseRhLv6xWNDQaM+nQ+c7gVdVgXj
         0Hew==
X-Forwarded-Encrypted: i=1; AL+hErGiL+nflHwVeZOt9qjhY9WKz2/RKVUgbEjoLQr3hZG/775uO6jbNbm3G03zYZLZxPowYjV0/+NoPqMcuCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6d4GpztWQF7EmkXfV6tGr/32J5iXyTb1JZ4TyAIblDT95WSS1
	MsHkYlUvG4Pad+aJbZI0c9hr209/T2oOdnR3kAzj7TaobznXgmwavMqE
X-Gm-Gg: AZFdTZeZVbvi/kxSkN5Z+/k1/LDCakaN6gaPFJ8T1sFwTg0oRmB3dL7uZnIcJyP43N4
	EIiSz22GvOzBO5Q0BMIoFupbIu2WNRO7GFr5Mbjx4pNCw1LoWGfVPZE1ykvVHicReSnSMwM+i9z
	i/FtwxVXCrN2rGtxVhNnJZBfbtbH2U6Hap+Jr7P0Io78wVD+t+4PQHh+Ylbx0DBlycCL2HwTizz
	VSDXABWmJRrMQQZg6hqXAAOB/TkcTqM7cucD6EYW+RWwo3gGRsLaghijrp7tw6hKdgT2hPWIgjz
	LRDFMzGzMW6HKdIrp+eHVU6a85XZtW9Jv8frxliYZ6mu0MSAJ521LHgyfT5GWZDUxhjscNQMHOh
	bYLN3BE6IH+qh4FP+atR+wbJGk42Eb1QR61spx3Q+52wu710wuSmINrGjqSpaJ9WoHRjUJBSggj
	hkbU+LlRPJ91DCEyTCKtSbzSduJZ8n+7AT3EdAL2uEko4LSgHGuEecIFZO+8XkpLkC2yDdT8QK4
	BYT0zAAWGtSr5fV2yhJe1BZ+kgfpNfTvLlSGZTQAqmktAWFYo6+AfyByzakZrnW2jLnQVBY5GYz
	2jOk84RK0OihxpwdbKWgGTtBSP84Cw==
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr2415822c88.6.1797961544721;
        Tue, 22 Dec 2026 09:45:44 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:43 -0800 (PST)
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
Subject: [PATCH net v8 04/12] net: au1000: report MDIO transaction timeouts
Date: Tue, 22 Dec 2026 09:41:25 -0800
Message-ID: <20261222174133.2885567-5-f.fainelli@gmail.com>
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

