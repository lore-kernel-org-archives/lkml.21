Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961574;
	b=vckABW0HkC/NGqiVbx3XMIbme3nNn1eD83ghHL0ol+QHGP/PRgzCeYIvhA9BtcA8RGN5
	 v9lcuMwDhkFTo2A6FYfm51mtQj4qnWNmmgMG8BKhxZYvyjQ9UTU2dwPbQYlJ6gUeNXj9j
	 MAo87dvTCgVGGFXI/7sf3bsMjkARo2jZeIOLknu4NGixC9ks12tIOtpVpiPg81tRDHx8d
	 sQEBzlz/VnR0aX+Qq7HZxBglphuH4tUbR879lrxvw6uPz8Zc1LgXvG2rqY8ApWF0zjMVa
	 FMOeybKghRwWXNe9UkZn1MlwK29ARHBfje452SpLtCVmIYkdt8kLbQ01o8YwJAoemqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Bx4aPhTeDAPuTK4G+tRCcLNKC/HWpVOaCbLI8C/zZQ=;
	b=W4q2YBjAnXPgAVDAhHAOxgEZcYmM8As5TYATju0tdZfaCP+E6D2BH6cDlGpxL3iwtz50
	 r27l1rL327nNmOFcMZ3hJPQv0OROxfm1+gFe9Njg4WH5Egh8lBSU/vIovw2+HFcKKNBx0
	 JgLKaJBKurHCRUe1t9OWNMpli765I8oFv7/Hq8kV7mJVJWmb4AgPUjs3ahzEeVrGXXisI
	 KAMvZ1l1rrNpF37lQFz7WDuz5Nq//vKG7B/aIiWtjflx5H0+ylF67guY+mVOD9gQVxjZV
	 YKElTmPhAYWEuCAR61NIwLrbtqjkuU88VfDzA0NSncZnYs62sYnrzFlklEkYyCB4oOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3+DHJuL;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79A3606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3+DHJuL
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1140817c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961573; x=1798566373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Bx4aPhTeDAPuTK4G+tRCcLNKC/HWpVOaCbLI8C/zZQ=;
        b=y3+DHJuLoZvzH+UmpBmIa7KdxHqghIBiZVUgudz98Tc4uIhUtJBo9/b7KKi0o5TMO+
         D5fLYt7BdCOyUj02UzXZcIFOGALR/AGjYQnX7SLzOG+DCTg/dOKTcxiWI8Jr6JLVMnD3
         YaFKrupJ+11ohHB1O0M2Bf6nWC4XEMTOBnHXqadIOi2bjuk24wg5t2+VfwEf0mkkO7rs
         qxD431m2KwQiHtwLiJttb10O+dNRacDJ+Au00axImwKusCnw4dPcGlfnapjQpBcqTDtR
         u+mGVkZeo7qfV5kSzqFC59bq4JhhsloIMY/PKEsuUdDdpERWE0Xe+c4+202vSatP8R18
         IxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961573; x=1798566373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Bx4aPhTeDAPuTK4G+tRCcLNKC/HWpVOaCbLI8C/zZQ=;
        b=xO71a4O1LNi9A3st9p4LdX3QyOafTrTqq7/0eeAPUWykjGEtrBSQRieqLg+hOlv3SR
         dWB7mcMN22fCPaN53UVvF8rzv7gZixgAQAf6jYxSWDJR+7i5mRivAgnVOfXYDEpWHgFK
         /2gzJsrI0DX1zC7qhUW9x55NHXCvkvlDfcW4I0VmRB18MiG1hWl8+QziYdHuL4Ya+jyc
         Q2Wuds9fVDUxK+VRBFc0gxdqakEb3TykfbUHk3C9qG+9yI4DvwfAfjem3rdMw4H7oVI9
         E+pMXVmG0DvGwEUXMtjgapCGxMCWOn4F6Apwp1fDA1vYfBDqd3/yrlqeGlbEgwTv758G
         xlhA==
X-Forwarded-Encrypted: i=1; AL+hErGXAwubCvLoQN9+BF/Bc+KrEbXFziakp+OBKhOueTEAF0oiNafxmzI8vrxq9PvaS48KamB+H3yhZ25RNQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJRIbVRmlycI97VmGbs29Zyh/LwDl7w14LjjXu4eLeTuBynASU
	8kFffvDGcYilqgtLSYwxjETWRuP/QLy4iFGlAeDJuWdGUgmPaBm6vgLr
X-Gm-Gg: AZFdTZch8hXoz33DCBptaupKoq64V2gwLFTxU+1BtiCbF0/dj7OiXz1JrB+6oy8rMwY
	ECahxLQvhad9rFb9rBijpx8ZPR+tQGa41KZNb4Sibls4lucXlyTCgMGKNxvEAwVo/IBahHBSZYq
	LJ/9zws1LEFVuTtjGfVTdP5yLELlrYCy0nMIu0kURYx6EStyy0R7rer2X0bXoGDXp8oDsR+k86r
	8afTqXfHdUKiQeqfrLAk0XNtGGcABYxRAK3/Npt3gjdhpFa9/8bDkJeu5KKrNGXHDhTbDLpEqEb
	2cZtjYJLJOEhDJMeX/AsoJZejJjBLFnWXCAttd7wLR5WPh0ZbhA1nWOAWcP4Sk/JDVXZsWMD2D8
	IQvB1NJIHNS1BswLWK3SzYqkYDXfIwnQyzv5Gpjxm2hWSKw5soVOdqU7uy/ZlTepbDb1mFE68ZC
	AHItUxZrsilyV3yt8GQpIgRRcJBn/6abfAE/WZKbGCr7yyYC03MDmAmoDRN1Or8qoh1EBur42kG
	hPRLHNvBX9gvRXX/e3qU4rwNcCWx15WLq1xcTZlzzqOM5KkD3NGwzzVwaCmWjYN5jUG6JZp011R
	//fsoh9M/ioPMrluO6V0Mx+3FyAJhw==
X-Received: by 2002:a05:7022:b056:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1c9b731b9famr2953645c88.15.1797961572730;
        Tue, 22 Dec 2026 09:46:12 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:08 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 11/12] net: au1000: stop the MAC before PHY suspend during system sleep
Date: Tue, 22 Dec 2026 09:41:32 -0800
Message-ID: <20261222174133.2885567-12-f.fainelli@gmail.com>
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

MDIO bus PM can power down a PHY while the Au1000 MAC is still
running. Stopping the PHY state machine for system sleep need not
deliver a link-down callback. This can remove the MII clocks with
RX/TX enabled, the same ordering that hangs the MTX-1 on reopen.

Let the MAC driver handle system sleep. Mark all PHYs on the bus as
MAC-managed so MDIO bus PM cannot access the gated MAC or power
down the same PHY through an unattached alias. Only operate on the
attached PHY. With the interface down, let a PHY stay awake for WoL
and propagate any actual suspend callback error.

RTNL serializes each PM callback with open and close, but does not
span the sleep interval. Detach down interfaces too. Record whether
suspend disabled the IRQ and cancel the restart if close frees it.
Restore a down interface's PHY configuration on the next open.

On resume failure keep the device detached and the IRQ masked until
another PM cycle retries setup or close allows a fresh open.

Fixes: 0f0ca340e57b ("phy: power management support")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 79 ++++++++++++++++++++++++++-
 drivers/net/ethernet/amd/au1000_eth.h |  4 ++
 2 files changed, 81 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 7131f606a52c..6d20cbe1645f 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -31,6 +31,7 @@
 #include <linux/slab.h>
 #include <linux/interrupt.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/mii.h>
@@ -39,6 +40,7 @@
 #include <linux/crc32.h>
 #include <linux/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
@@ -1012,12 +1014,79 @@ static int au1000_close(struct net_device *dev)
 	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
 	free_irq(dev->irq, dev);
-	netif_stop_queue(dev);
-	au1000_stop(dev);
+	if (!aup->irq_suspended) {
+		netif_stop_queue(dev);
+		au1000_stop(dev);
+	} else {
+		/* Stay detached during sleep, but allow ifup after a failed resume. */
+		aup->irq_suspended = false;
+		if (!aup->pm_suspended)
+			netif_device_attach(dev);
+	}
 
 	return 0;
 }
 
+static int au1000_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	if (netif_running(dev) && !aup->irq_suspended) {
+		netif_device_detach(dev);
+		/* Drain TX after the last IRQ that could wake the queue. */
+		disable_irq(dev->irq);
+		aup->irq_suspended = true;
+		netif_tx_disable(dev);
+		au1000_stop(dev);
+	} else {
+		/* Down or still stopped after a failed resume. */
+		if (dev->phydev)
+			ret = phy_suspend_for_pm(dev->phydev);
+		au1000_reset_mac(dev);
+		if (ret)
+			goto out;
+
+		/* Block opens until resume, including on a PHY-less MAC. */
+		netif_device_detach(dev);
+	}
+	aup->pm_suspended = true;
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static int au1000_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	aup->pm_suspended = false;
+
+	/* A close during sleep may have freed the IRQ. */
+	if (aup->irq_suspended) {
+		ret = au1000_start(dev);
+		if (ret)
+			goto out;
+
+		enable_irq(dev->irq);
+		aup->irq_suspended = false;
+		if (dev->phydev)
+			phy_start(dev->phydev);
+	}
+
+	netif_device_attach(dev);
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(au1000_pm_ops, au1000_suspend, au1000_resume);
+
 /*
  * Au1000 transmit routine.
  */
@@ -1151,6 +1220,7 @@ static int au1000_probe(struct platform_device *pdev)
 	struct au1000_private *aup = NULL;
 	struct au1000_eth_platform_data *pd;
 	struct net_device *dev = NULL;
+	struct phy_device *phydev;
 	struct db_dest *pDB, *pDBfree;
 	int irq, i, err = 0;
 	struct resource *base, *macen, *macdma;
@@ -1313,6 +1383,10 @@ static int au1000_probe(struct platform_device *pdev)
 		goto err_mdiobus_reg;
 	}
 
+	/* Unattached PHYs, including aliases, must not access a gated MAC. */
+	mdiobus_for_each_phy(aup->mii_bus, phydev)
+		phydev->mac_managed_pm = true;
+
 	dev->netdev_ops = &au1000_netdev_ops;
 
 	err = au1000_mii_probe(dev);
@@ -1463,6 +1537,7 @@ static struct platform_driver au1000_eth_driver = {
 	.remove = au1000_remove,
 	.driver = {
 		.name   = "au1000-eth",
+		.pm = pm_sleep_ptr(&au1000_pm_ops),
 	},
 };
 
diff --git a/drivers/net/ethernet/amd/au1000_eth.h b/drivers/net/ethernet/amd/au1000_eth.h
index 2489c2f4fd8a..4e3c1c582a69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.h
+++ b/drivers/net/ethernet/amd/au1000_eth.h
@@ -85,6 +85,10 @@ struct au1000_private {
 				* (req. for mdio)
 				*/
 
+	/* Protected by RTNL. The IRQ stays disabled on resume failure. */
+	bool pm_suspended;
+	bool irq_suspended;
+
 	int old_link;          /* used by au1000_adjust_link */
 	int old_speed;
 	int old_duplex;
-- 
2.53.0

