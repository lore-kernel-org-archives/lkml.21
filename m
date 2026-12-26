Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280216;
	b=tWIegWd3L90++lm2PbLB+dXl4wHOguoTS8QtV/CZthCG1RwcWCjQzzD/33XpaS0cYeqc
	 Hs0+Vq6pG6agM1sJIKU8DwHZ20LVe9luaEsVOhod9ZYTOR6wmJTUK1AJ0BfxIjCJABKyW
	 ndDtzIYjJpN0hPqG56TP3MyvLC0SIaja5cIrgQ9RyHqcz7sp3ZvYoiekIp+//N8CDD5Oh
	 Fiv8sIbjLCqUH3P1Gf1w7AN5mxvAxhMlas01jMdu6R8uLKFbARAn8V5HCYggNzxyxwj45
	 S4u2K8ytAmsJHYcLkwVJz//AS6GyHOpZhR52hBYUTMq5AQ0yK7jHQUE1HdXnQRDBSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280216;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=P5fEZPz7I8pDPYbonxqNJ67tM48nE+AJ+ZZemqHIwvE=;
	b=xkZa/dhO1qlf6VSPJF9aFv/58pgV03CPuLw9Po3xnhLkpJRSvIlpx33Atp4rSRvvr/lC
	 iwBzhO2/dknvxDSJyY1s4Lc2iE/8bvuc1iD4X2MhAn1zaE+/GCsumpvh82nnM0n0Ynl6N
	 BGs1SYkZaKfNwwcwybaHvrj6VEMnUMJSU+gjOfdmOsaomheU5Y1iuhpGa7Hdw3PjeeD2B
	 ewvyr8G6+Y8c7ofkMtNP/k9zxmn8bfJhLTS0DbjZelJYhviSoj7xFupRfj2On/jacV9dA
	 6gkfi6htGyd8dRY3LMTmn67l7GZf4DNUOWbrlW3rs7HQfAiQEQDu0/RxTZotmO7Fjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BisGqQ2f;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B2E606A31F;
	Sat, 26 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BisGqQ2f
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=P5fEZPz7I8pDPYbonxqNJ67tM48nE+AJ+ZZemqHIwvE=;
	b=BisGqQ2faOCFFoldINl714YhA+218oe73UAm+zTlTwca+pHq/tXmK5Xl2oMFSXgvogAHRjx+K
	AIyAVVtmDo3QaGftW0gjEkszo30yv1fnPcL+nai2BwxcKv1wO3QhC7gSbDWTAFQNLygrpiWafu/
	+hmI6FbIJZ1KhGcJqb9Okto=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jxJPV5fQ6zpStQ;
	Sat, 26 Dec 2026 18:14:54 +0800 (CST)
Received: from dggpemr100018.china.huawei.com (unknown [7.185.36.64])
	by mail.maildlp.com (Postfix) with ESMTPS id 710D24057D;
	Sat, 26 Dec 2026 18:16:52 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100018.china.huawei.com (7.185.36.64) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:52 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:49 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, Mingfa Kang <kangmingfa1@huawei.com>,
	<netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Ioana Ciornei <ioana.ciornei@nxp.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>, Mohsin Bashir
	<mohsin.bashr@gmail.com>, Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>, Larysa Zaremba
	<larysa.zaremba@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v02 1/3] hinic3: Fix resource leak on close
Date: Sat, 26 Dec 2026 18:15:18 +0800
Message-ID: <081759da42bbc5902c320e08c95adeb9c72bbd5b.1798280541.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1798280541.git.gongfan1@huawei.com>
References: <cover.1798280541.git.gongfan1@huawei.com>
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
 drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c     | 12 ++++++++++--
 .../net/ethernet/huawei/hinic3/hinic3_netdev_ops.c   |  4 ++++
 drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c   |  7 +++++++
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c b/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c
index 90feaa225080..176acabf4e77 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c
@@ -306,10 +306,18 @@ void hinic3_free_db_addr(struct hinic3_hwdev *hwdev, const u8 __iomem *db_base)
 	uintptr_t distance;
 	u32 idx;
 
+	if (!db_base)
+		return;
+
 	hwif = hwdev->hwif;
-	distance = db_base - hwif->db_base;
-	idx = distance / HINIC3_DB_PAGE_SIZE;
+	if ((uintptr_t)db_base < (uintptr_t)hwif->db_base)
+		return;
 
+	distance = (uintptr_t)db_base - (uintptr_t)hwif->db_base;
+	if (distance / HINIC3_DB_PAGE_SIZE >= hwif->db_area.db_max_areas)
+		return;
+
+	idx = distance / HINIC3_DB_PAGE_SIZE;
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

