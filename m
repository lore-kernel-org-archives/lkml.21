Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612085;
	b=HiO6+/BRQD08Mys1DMDuiAzNG/zzkpqvW7svNLUisoHL79RvVeGcYfRSrWhXCmgTWxhM
	 Xl80sF2YpPv6OEF3oFZ3bfm4TJxHb6bp7k4FB4ZEiiIBNlftheLurQXaD/8Q3iO/Cwdsp
	 Z+qRGJpXitYd69Td8lN9hXBcrYv7SyaZXCubIXPC69PZxfOtRVVsNvRQObeH5McBRvPJH
	 2e9OFwCH0U/usufuRn4Ae5r8ZNEVWmFMhY9qGtypZyNiHcypw2k/LeYb5W+VJSjZLwHgD
	 Ui/HDp3eNQE4v/phtiiNuzEoyLQ9rffDCqvNeYPSsNHZZ3O/n3tNfyeROjnMEFIBb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612085;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=p2F+RfDNPhWftTfLhBG7OD70QcT1Fk45I1VWPQOhOls=;
	b=tMtn3Kw584ePjroCkCy+H6XsHt+X5CmGIcDqRrEESKzm5k4sMGTX2i2+E+t9qdQi6udC
	 pE7Xmh4Eb1UuQ/JGo4OyIdlcK2c7JgfrHp4gCkkAvohPBcN10FTjzy5MsC3gTs5ntGP/O
	 StsSz9lun8+G7n1zCr28CfRsuzTtFkdG1pCxAyhIVlbxTTNpGOkhjX7/+V9uSqYdsaoTn
	 9paiHoQ+2HjnXa1EPBQ2xbzcR+OLRKNVnxPgR55t0Kz14RIjrtZeLFl1nw3GIEEWI9gFl
	 eQD/wGz2wDkDQUcL6flj1UiSsdB2RcwGNe9etELk57evuuRu50GlJZDSk1wlnlxvKGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mucse.com;
	spf=pass smtp.mailfrom=mucse.com;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BB5606A321;
	Mon,  7 Dec 2026 02:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BB5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mucse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mucse.com
X-QQ-mid: zesmtpsz7t1796611900tb63a73ae
X-QQ-Originating-IP: hX3kiINadzGKL2x+OXQNap92dFybA7WyXlKNMG00pIQ=
Received: from nic-Precision-5820-Tower.tail7b ( [203.174.112.180])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 10:51:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14158350703850203364
EX-QQ-RecipientCnt: 11
From: Dong Yibo <dong100@mucse.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	u.kleine-koenig@baylibre.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dong100@mucse.com,
	yaojun@mucse.com
Subject: [PATCH net-next v4 4/5] net: rnpgbe: Allow changing the primary MAC address
Date: Mon,  7 Dec 2026 10:51:36 +0800
Message-ID: <56FA35CAAD891B4E+20261207025136.2204780-1-dong100@mucse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
References: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:mucse.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: OIE+G1CPd2p3voKJaKNyQQ5ytec4TwvboHcbAQ6sXAlyHp/O4XdHgZEH
	viHLeacFBiwNnIcGMjuP+7eNmAq4UbwLqL9SWSQ0lJtUJ+8fcM4HsOrKjnWY22TEnPCBIwV
	Zx6bOGIJ7vszWiTgdCEppclccC/RyWQ7xWzas6B32y6GxR3WedYMsEsmxrcHdWDEN0r9CbN
	f6zJFaB2hPDTYHfxXPKTIAP5OFsIZyKP2sXu5X2V4RaUw33ucbiNckCexe7FpHRqL2hnh30
	nVJmrrGKxha+6j2wZFrB6bk47FINLRBy7jU8PyiXciilTjraRkL+7ZIleAdqDEzXl6BdG0f
	k28SXN2LhqaE5DpwFBARh/Ee5abGsaKVX1h4RdHofD/jxjwbsj9Siw9FDl6X51AKOdz1x8X
	C5urOvY5gS2yl1PqL8BbUjykwG8q55ye0ikrOdCg7NJD9iBCHFWYYeO65BFhlLYsk5l/r+f
	KAZou3VqBEWYsADN4dwVLmSIxS2Ge7lVAcEBF9ejBYu9v1/i4OkyPkemUwRgrVGgs/mR1Au
	V5pVMpGwgs0dicyRUy9nTmuO1ACrc1q6FKJV3Ig7eDm3nkwvDqTMG6WGTlj+CPg4pftY4On
	UleQj0ZOVT+lq8yoW0cGWhRA7ZsTSD8DBNSTnYn6yVHD7JHm2ZM9qQpGHrR//mh5pmFRO59
	17jkwsKWqQ6yqbM6+2O6PFje0z8k+c9nKQZL5tDzAkfWeQHdi7rW7PVFEWNHlaErIHLUPAr
	MsvOGWEvoX9Mbs4Ba5c7E35tN+wv3opFpG5KFDLfo04GtJf2PWaACxVqhMtxdvMHHxg7MuU
	C3NYBDEfEwi+BBQOWAwdiXG7quf9pq7j1kB8rZaFICkORqxDf3tlwJFvMkh3TY0hl2k8ZWz
	5yfT5UKnCcSL28tIu1CxTcG0DM5+iu1qKZ9a3mT3sspCwc9QqwdyEpRLFb0mvPCWeLoWxT7
	kX5uNZ22GpS60vgw20c2v11PFQ3CrLLcmM++yYqByBxfKYVpQd5/xfuJZsaQ5IoAlSAyimQ
	gYeQQLJKvy7Tc/oP+dFvGkMH2IX8j3ant+Et2nCsf+lmr+VYQCmK7KsVB5ODCLNOFCYlV9c
	pf3S5QTl4PioAuiAdQDPA22mjTEz8kxag==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Add ndo_set_mac_address support to change the primary MAC address
while the interface is up or down. Validate the new address with the
standard Ethernet helpers, then update the primary receive address
filter and the netdev address.

Also validate the Ethernet address before opening the interface using
eth_validate_addr.

Signed-off-by: Dong Yibo <dong100@mucse.com>
---
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h    |  1 +
 .../net/ethernet/mucse/rnpgbe/rnpgbe_chip.c   | 23 +++++++++++++++++++
 .../net/ethernet/mucse/rnpgbe/rnpgbe_main.c   |  4 +++-
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h
index 83267d475257..8574377e3a22 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h
@@ -269,6 +269,7 @@ int rnpgbe_init_hw(struct mucse_hw *hw, int board_type);
 int rnpgbe_set_rx_mode(struct net_device *netdev,
 		       struct netdev_hw_addr_list *uc,
 		       struct netdev_hw_addr_list *mc);
+int rnpgbe_set_mac_address(struct net_device *netdev, void *addr);
 void rnpgbe_set_link(struct mucse_hw *hw, bool linkup);
 
 extern const struct ethtool_ops rnpgbe_ethtool_ops;
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c
index 3a2f62f0630d..f25cca98878e 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c
@@ -238,6 +238,29 @@ static void rnpgbe_clear_rar(struct mucse_hw *hw, u32 index)
 	mucse_hw_wr32(hw, RNPGBE_RX_RAR_LOW(index), 0);
 }
 
+/**
+ * rnpgbe_set_mac_address - Change the interface's primary MAC address
+ * @netdev: network interface
+ * @addr: socket address containing the new MAC address
+ *
+ * Return: 0 on success, negative errno for an invalid address
+ */
+int rnpgbe_set_mac_address(struct net_device *netdev, void *addr)
+{
+	struct mucse *mucse = netdev_priv(netdev);
+	struct sockaddr *sa = addr;
+	int err;
+
+	err = eth_prepare_mac_addr_change(netdev, addr);
+	if (err)
+		return err;
+
+	rnpgbe_set_rar(&mucse->hw, 0, sa->sa_data);
+	eth_commit_mac_addr_change(netdev, addr);
+
+	return 0;
+}
+
 int rnpgbe_set_rx_mode(struct net_device *netdev,
 		       struct netdev_hw_addr_list *uc,
 		       struct netdev_hw_addr_list *mc)
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c
index 31871b244882..09d499dc10ee 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c
@@ -160,6 +160,8 @@ static const struct net_device_ops rnpgbe_netdev_ops = {
 	.ndo_stop		 = rnpgbe_close,
 	.ndo_start_xmit		 = rnpgbe_xmit_frame,
 	.ndo_set_rx_mode_async = rnpgbe_set_rx_mode,
+	.ndo_set_mac_address	 = rnpgbe_set_mac_address,
+	.ndo_validate_addr	 = eth_validate_addr,
 	.ndo_get_stats64	 = rnpgbe_get_stats64,
 };
 
@@ -253,7 +255,7 @@ static int rnpgbe_add_adapter(struct pci_dev *pdev,
 
 	netdev->netdev_ops = &rnpgbe_netdev_ops;
 	netdev->ethtool_ops = &rnpgbe_ethtool_ops;
-	netdev->priv_flags |= IFF_UNICAST_FLT;
+	netdev->priv_flags |= IFF_UNICAST_FLT | IFF_LIVE_ADDR_CHANGE;
 	rnpgbe_sw_init(mucse);
 	err = rnpgbe_reset_hw(hw);
 	if (err) {
-- 
2.50.1

