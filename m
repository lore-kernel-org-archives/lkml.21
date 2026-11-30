Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022913;
	b=5FzSYRtLdEeGOrA7rSwUjCFwZy94WhQwjvSeTIbFpmhG6DL6BJSbqrHEO6uGwtqN5sxQ
	 EKuBJtCXVzRYWVdb/p0Iv8D3OLv8PVykiIr7JgHAw4dzYXmI4Hp5fDkO2R81HcIEw8D2Y
	 GH9cGKnKkkQthhSX3gEs0Ml0AnpWXdqq7A8v0/10BosPuYsTtMSQV0V8/9kiY9fLrFg1X
	 9YqwtAKwq4xbYaO6hTwD7eG8Hr1uhSVvttBGREj9RzYZUgMrl/ew7Uh6DxwWm6JzgFLjh
	 F7F7zkd7gQIAMrTYLcYKZ4UGG3l4so9IxBUGSiwLobwS2a5RG5kCjYZR1Z0LgqOCcig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022913;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pR9Wx4ZmdVaCl4AMth64GUru7g2OrRTOB2A1URpKUcs=;
	b=T99wft4dv3czkx15B8nfEIu+H2HPRQ7l5JRaLut/C8H3sB3LusSPoLggIeCsMO/AHyB1
	 sSJuFDD12A1aFbdxRbLxAOj4Vkp3nDsG8xqXa1c+y2D0jXzibZbB5gCeD9tUKm3/DjodD
	 eeoX6/T6vrX5kBBO4DnoEPLILVUEFImF90vkVubj0XmscGFuHQDUbbAFMhoeQy0stR/HG
	 L0V/3AtMj3JkTAPXo03G1YnRBOnLZRBtZAvZUY2JoLUBNOAkV/9k/dKnnincw2Ekuu5F0
	 xwXjQUc/rdufYzuiVbpGqiTxASb4Whqp2rKLyvLC34JsjGvTA5HhJ6VG7YK8IaZVFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WMsGKTEN;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6658606A327;
	Mon, 30 Nov 2026 07:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6658606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WMsGKTEN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WMsGKTENrsHjK0bxlSWijSueXaTEeTDnzNyhRQASjo75tODanzENgji00ttjaVn2wyG8d/2wQB0jX
	 IoSkKA3XcXKs+AUfIFSS1JFL44Pvb7hfLG2/XOVUsHj+aplJG8sH373cp0FTxCeFerPd0dxbuiNmEr
	 sy3QG2RkEXnlpDkg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b0d2279aee-45345;
	Mon, 30 Nov 2026 15:15:07 +0800 (CST)
X-RM-TRANSID:2ee66b0d2279aee-45345
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b0d22791b0-73d5b;
	Mon, 30 Nov 2026 15:15:07 +0800 (CST)
X-RM-TRANSID:2eea6b0d22791b0-73d5b
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Wells Lu <wells.lu@sunplus.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] net: ethernet: sunplus: spl2sw: fix further OF node leaks in probe and remove
Date: Mon, 30 Nov 2026 15:15:04 +0800
Message-ID: <20261130071505.1232-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261127074228.268-1-zhaofeng2@cmss.chinamobile.com>
References: <20261127074228.268-1-zhaofeng2@cmss.chinamobile.com>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

The port setup loop in spl2sw_probe() leaks two more references per
iteration, both pre-existing:

- port_np: spl2sw_get_eth_child_node() returns early from inside
  for_each_child_of_node(), so the returned child node reference is
  never released - not on the two continue paths, not on the error
  exits, and not after a successful iteration.

- phy_np: leaked on the -EPROBE_DEFER and spl2sw_init_netdev()
  error exits.  On success the reference is transferred to
  mac->phy_node, but neither the out_unregister_dev unwind nor
  spl2sw_remove() drops it when the net device is unregistered.

Drop port_np at the end of every iteration and on every exit from
the loop body, drop phy_np on the early error exits, and drop
mac->phy_node wherever a registered net device is torn down.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
Depends on "[PATCH v2] net: ethernet: sunplus: spl2sw: fix OF node
leak in spl2sw_probe()" (context overlap in spl2sw_probe()).

Verified against current upstream master with v2 applied.  Found by
code inspection; the two pre-existing leaks were pointed out by the
sashiko AI review.  Not runtime-tested (no Sunplus hardware).

 drivers/net/ethernet/sunplus/spl2sw_driver.c | 25 ++++++++++++++++-----
 1 file changed, 21 insertions(+), 4 deletions(-)

--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -427,6 +427,7 @@
 		if (of_get_phy_mode(port_np, &phy_mode)) {
 			dev_err(&pdev->dev, "Failed to get phy-mode property of port@%d!\n",
 				i);
+			of_node_put(port_np);
 			continue;
 		}
 
@@ -435,12 +436,15 @@
 		if (!phy_np) {
 			dev_err(&pdev->dev, "Failed to get phy-handle property of port@%d!\n",
 				i);
+			of_node_put(port_np);
 			continue;
 		}
 
 		/* Get mac-address from nvmem. */
 		ret = spl2sw_nvmem_get_mac_address(&pdev->dev, port_np, mac_addr);
 		if (ret == -EPROBE_DEFER) {
+			of_node_put(phy_np);
+			of_node_put(port_np);
 			of_node_put(eth_ports_np);
 			goto out_unregister_dev;
 		} else if (ret) {
@@ -451,6 +455,8 @@
 		/* Initialize the net device. */
 		ret = spl2sw_init_netdev(pdev, mac_addr, &ndev);
 		if (ret) {
+			of_node_put(phy_np);
+			of_node_put(port_np);
 			of_node_put(eth_ports_np);
 			goto out_unregister_dev;
 		}
@@ -469,11 +475,13 @@
 		/* Set MAC address */
 		ret = spl2sw_mac_addr_add(mac);
 		if (ret) {
+			of_node_put(port_np);
 			of_node_put(eth_ports_np);
 			goto out_unregister_dev;
 		}
 
 		spl2sw_mac_rx_mode_set(mac);
+		of_node_put(port_np);
 	}
 
 	of_node_put(eth_ports_np);
@@ -506,9 +514,14 @@
 	return 0;
 
 out_unregister_dev:
-	for (i = 0; i < MAX_NETDEV_NUM; i++)
-		if (comm->ndev[i])
+	for (i = 0; i < MAX_NETDEV_NUM; i++) {
+		if (comm->ndev[i]) {
+			struct spl2sw_mac *mac = netdev_priv(comm->ndev[i]);
+
+			of_node_put(mac->phy_node);
 			unregister_netdev(comm->ndev[i]);
+		}
+	}
 
 out_free_mdio:
 	spl2sw_mdio_remove(comm);
@@ -528,9 +541,14 @@
 	spl2sw_phy_remove(comm);
 
 	/* Unregister and free net device. */
-	for (i = 0; i < MAX_NETDEV_NUM; i++)
-		if (comm->ndev[i])
+	for (i = 0; i < MAX_NETDEV_NUM; i++) {
+		if (comm->ndev[i]) {
+			struct spl2sw_mac *mac = netdev_priv(comm->ndev[i]);
+
+			of_node_put(mac->phy_node);
 			unregister_netdev(comm->ndev[i]);
+		}
+	}
 
 	comm->enable = 0;
 	spl2sw_mac_hw_stop(comm);


