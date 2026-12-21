Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868197;
	b=3yigDSupGHpYLOkHp+C5Z5MBrCg0AfQxKolLs35LKd0ZQLATf0RiZexUJwfpcwXDE9EO
	 28Vhau6W02W7bMlU885CjFk/j00EyZQvyd1NVmrK6T12Nt7nvuuJ90KKJXPnMLpesbiiI
	 A0ZEDQHUcA2TQ5a8GYmrlT7pJTsGmvfdWj8gDhZ3+FTu5NzwxfTuMH3gRCLYF2/PRMb6d
	 QYBB7f1nvVulA23U/me2D359y1VVUNJ9dqK93PsBu7ryDqzUB+Qm16MXHE2vzPgr70vvS
	 C5m+NMtr2whQHa0Kvn4GBJlsVw0h3UDv2s58k8KY1N3tUizYS+mAJOQmKnWNTWwk3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868197;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=O/ponTlhYSQRnUeUJc0dfqdeo+GUzwjSSQvFrH1UYU8=;
	b=Lm9TzKNCZ4qr1+dMtss0212AwC+BVwxfYFR+5IMhrePCzwLa4QfrIhLEqscrGsuK6PHB
	 Sd7T95WmSfjHKpE0HOoHjmOH4d4HT1PqhLzs3+gg6Y5W/Yz3+1HeLRzPDKrWTKa4lSs6S
	 Mev5ye3RbdEZxyboSnIsQ9d8Q8MLbRGLGELa/z2gOgt3e5Tjq9Ss6nDMJ493py4niwXBS
	 KoDqaE1gp5QGTuHoSbd6nzj5oz7q+NWC20E7cuONeFL+ahwH8PtpKDzo1HAt2U2QyXD4s
	 tBT/aeWMrU5O7J+Mlf8YNMHNt0HKuwpbDV2kMpQ9Q+6yAIBjmZL2fi/ORZBQJ9Kkcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XvzzOzwO;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4466B606A31A;
	Mon, 21 Dec 2026 15:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4466B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XvzzOzwO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=O/ponTlhYSQRnUeUJc0dfqdeo+GUzwjSSQvFrH1UYU8=;
	b=XvzzOzwO6MwxHF+c2fZIBsYUDQzR1vod7PSQ0ii3BiiW/VDcD7dOz6DyHUGqMnAOHk3ZKUhcG
	h+YS1XGB2oB4deHa5abTYI7qH56Ac8sqHOsCgeQTWLUAJ9sZH4CgbkHp3z72gCM+77Mqd/XqPBE
	QyGvQ1ymS8laRxemO0xmxGs=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jtN2T1rFnz12LFM;
	Mon, 21 Dec 2026 23:48:17 +0800 (CST)
Received: from dggpemr500002.china.huawei.com (unknown [7.185.36.170])
	by mail.maildlp.com (Postfix) with ESMTPS id BA88F40575;
	Mon, 21 Dec 2026 23:49:51 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500002.china.huawei.com (7.185.36.170) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:49:51 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:49:49 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, <netdev@vger.kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, Ioana Ciornei
	<ioana.ciornei@nxp.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, Dimitri Daskalakis
	<dimitri.daskalakis1@gmail.com>, Harshitha Ramamurthy
	<hramamurthy@google.com>, Larysa Zaremba <larysa.zaremba@intel.com>, "Vadim
 Fedorenko" <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v01 1/3] hinic3: Fix resource leak on close
Date: Mon, 21 Dec 2026 23:49:39 +0800
Message-ID: <492781ad34db504324f27f624c0ef4f57d1ebbb6.1797868220.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1797868220.git.gongfan1@huawei.com>
References: <cover.1797868220.git.gongfan1@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemq100015.china.huawei.com (7.152.185.230)

hinic3_open() allocates the NIC I/O resources through
hinic3_init_nicio_res() and hinic3_setup_num_qps(): the CI table, the
SQ/RQ doorbell addresses and the per-queue MSI-X entry array.
hinic3_close() only releases the channel resources, so every open/close
cycle leaks these allocations.  The next open overwrites the pointers
without freeing the previous ones, and hinic3_nic_remove() does not
release them either.

We found this while testing network namespace isolation: repeatedly
moving the interface into and out of a namespace takes it down, and
bringing it up again allocates its MSI-X vectors from the per-function
vector pool.  After four consecutive cycles hinic3_alloc_irqs() could no
longer find a free MSI-X vector and the open failed with "Failed to
alloc irqs" (followed by "Can not get enough irqs, adjust num_qps to
...").

Release the NIC I/O resources in hinic3_close() as well, mirroring the
allocation done in hinic3_open().

Also reject a NULL or out-of-range doorbell address in
hinic3_free_db_addr(), so a bad address cannot clear a bitmap bit
outside the doorbell area.

Fixes: 73f37a7e1993 ("hinic3: Queue pair resource initialization")
Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c       | 5 +++++
 drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c | 4 ++++
 drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c     | 7 +++++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c b/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c
index 90feaa225080..df3940703b77 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c
@@ -306,9 +306,14 @@ void hinic3_free_db_addr(struct hinic3_hwdev *hwdev, const u8 __iomem *db_base)
 	uintptr_t distance;
 	u32 idx;
 
+	if (!db_base)
+		return;
+
 	hwif = hwdev->hwif;
 	distance = db_base - hwif->db_base;
 	idx = distance / HINIC3_DB_PAGE_SIZE;
+	if (WARN_ON_ONCE(idx >= hwif->db_area.db_max_areas))
+		return;
 
 	free_db_idx(hwif, idx);
 }
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
index 943310274a69..aacfb36790e3 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
@@ -119,6 +119,8 @@ static void hinic3_destroy_num_qps(struct net_device *netdev)
 				nic_dev->qps_msix_entries[i].vector);
 
 	kfree(nic_dev->qps_msix_entries);
+	nic_dev->qps_msix_entries = NULL;
+	nic_dev->num_qp_irq = 0;
 }
 
 static int
@@ -501,6 +503,8 @@ static int hinic3_close(struct net_device *netdev)
 	hinic3_close_channel(netdev);
 	hinic3_uninit_qps(nic_dev, &qp_params);
 	hinic3_free_channel_resources(netdev, &qp_params, &nic_dev->q_params);
+	hinic3_destroy_num_qps(netdev);
+	hinic3_free_nicio_res(nic_dev);
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c
index 87e736adba02..428b68d0f259 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c
@@ -305,12 +305,19 @@ void hinic3_free_nicio_res(struct hinic3_nic_dev *nic_dev)
 	struct hinic3_nic_io *nic_io = nic_dev->nic_io;
 	struct hinic3_hwdev *hwdev = nic_dev->hwdev;
 
+	if (!nic_io->ci_vaddr_base)
+		return;
+
 	dma_free_coherent(hwdev->dev,
 			  HINIC3_CI_TABLE_SIZE(nic_io->max_qps),
 			  nic_io->ci_vaddr_base, nic_io->ci_dma_base);
 
 	hinic3_free_db_addr(hwdev, nic_io->sqs_db_addr);
 	hinic3_free_db_addr(hwdev, nic_io->rqs_db_addr);
+	nic_io->ci_vaddr_base = NULL;
+	nic_io->ci_dma_base = 0;
+	nic_io->sqs_db_addr = NULL;
+	nic_io->rqs_db_addr = NULL;
 }
 
 static int hinic3_create_sq(struct hinic3_hwdev *hwdev,
-- 
2.43.0

