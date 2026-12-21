Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868191;
	b=3Z0Vps2KSOQ9oREgB4HU5hqrfDqrtwaeA3l0FSEDJ9cXejtF6L/IKHWsw05bsf+Y/po+
	 LkCTFf3dKQnxgKgKD+HWnTLAxt+TrGvo0IxDmTG1rp+8K3TltQJyFxUGrgK/JWBeTER00
	 bYoPa2H/BkhVcO6deg8JVake9hiEYH/KZDF/a0cGkj/ueUkS1KDY5ZedzD+3XgCEO2JFS
	 EYc5ypMGuHXouUudr/Yx3KOmx0DtZB/1iZSsu1przNHMnTfhLTam1YAxATvVyR1wdnlso
	 zr16Bt2EbKEv6PlUX8owhlMMHfJaMysCizL+N1dpFWBryb0Y9G0UrmuK33oenxgRaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868191;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bKiDUBCb6nyFoe8L/mRTcVU0AV4mW8ChmTR304hBK7E=;
	b=MMwhO9UQmvG6nV0o9/ZUmKgzZsAa16THtFd4qSMLik4ZiBJTI+JQbWFkhDFMv4xkyiE8
	 ngBNEcS8ueVnQo0SKGF8OHysq0VZlGcMLrhxC5p7SaUE1JasaiZ/zQC4e21m95TRcStaJ
	 mVqhgCwb8YijXnqQUoecYeyRYH+DmrcpGywpoJVyjMrIP3SI9dy4IpT7Im7whfoDzATuY
	 YZK94PTlUIxmpN+8Cwlxofdrt+Rfu8MBgdXOf+/V5rLy2R/EuifIzr0A+xi1MMYOdv7bN
	 WHUVTp95HCPLcG2GMgrJUHve+TctokWDRbVwMo6eRIUCNR4sBsDSeNvkJDZriakgjrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cMxP4KJQ;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E1F606A31A;
	Mon, 21 Dec 2026 15:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cMxP4KJQ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bKiDUBCb6nyFoe8L/mRTcVU0AV4mW8ChmTR304hBK7E=;
	b=cMxP4KJQGd/tVnKbomDtgJ4voldAff/BaYU4EG+QDxbx/HjIGeYMoiJ8bFqpU/zeZiX3lBPDh
	73WgrQus0lN0NqRcr4mmNnfIximmxHW3SQhC/GBbqZzYzTaMY7UoU+392tJdRVTLd7gvP9YBUat
	GrRKBrzL1XtuBGO5rhBiPOY=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jtN2G3wdkzLlTK;
	Mon, 21 Dec 2026 23:48:06 +0800 (CST)
Received: from dggpemr500006.china.huawei.com (unknown [7.185.36.185])
	by mail.maildlp.com (Postfix) with ESMTPS id A97D340578;
	Mon, 21 Dec 2026 23:49:48 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500006.china.huawei.com (7.185.36.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:49:48 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:49:46 +0800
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
Subject: [PATCH net-next v01 0/3] net: hinic3: Fix resource leak on close and port state locking
Date: Mon, 21 Dec 2026 23:49:38 +0800
Message-ID: <cover.1797868220.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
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
cycle leaks these allocations and the per-queue MSI-X vectors are never
returned to the per-function vector pool.

We found this while testing network namespace isolation: repeatedly
moving the interface into and out of a namespace takes it down, and
bringing it up again in the new namespace allocates its MSI-X vectors
from the per-function vector pool again.  After four consecutive cycles
hinic3_alloc_irqs() could no longer find a free MSI-X vector in
hwdev->cfg_mgmt->irq_info and the open failed with "Failed to alloc
irqs" (followed by "Can not get enough irqs, adjust num_qps to ...").
That pointed at the per-queue MSI-X vectors being released only on the
open error path and never from hinic3_close().

Patch 1 fixes the leak.  Patches 2 and 3 are follow-up cleanups made
while modifying the close path: patch 2 moves the port_state_mutex
locking from hinic3_maybe_set_port_state() to its callers so the vport
helpers can be reused by a caller that already holds the lock, and
patch 3 corrects the txrxqs allocation failure message.

The ci_vaddr_base guard in hinic3_free_nicio_res() and the
hinic3_free_db_addr() checks are defensive hardening from code review,
not something the namespace test triggers.

Testing:
* Tested on hinic3 hardware.
* Reproduced by repeatedly moving the interface between network
  namespaces: each move takes the interface down and bringing it up
  again allocates its MSI-X vectors from the per-function vector pool.
  Before this fix the pool runs out after four consecutive cycles and
  the open fails with "Failed to alloc irqs".  With the fix, the network
  namespace isolation test runs for a long time without an interrupt
  allocation failure.
* The network namespace isolation test case has been added to the
  pre-send test suite.

Fan Gong (3):
  hinic3: Fix resource leak on close
  hinic3: Protect vport up/down with port_state_mutex
  hinic3: Fix txrxqs allocation failure message

 .../net/ethernet/huawei/hinic3/hinic3_hwif.c  |  5 +++++
 .../net/ethernet/huawei/hinic3/hinic3_main.c  |  2 +-
 .../huawei/hinic3/hinic3_netdev_ops.c         | 22 +++++++++++--------
 .../ethernet/huawei/hinic3/hinic3_nic_io.c    |  7 ++++++
 4 files changed, 26 insertions(+), 10 deletions(-)


base-commit: ed3135d0881a926de56a7f490dea3d51698ba118
-- 
2.43.0

