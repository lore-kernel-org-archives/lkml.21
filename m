Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280215;
	b=5MqDUOgNwbtqG2tdAyF6fYiUoWmLEQ3SZaobrcyNiUoNflC1/nJHmUzfqqyF+Tzn18ue
	 Csza81OhhmSVMjQnnd1r8KegAR97hRj26DYML7mSum654bAqHPRwcVfXykAfk3aYGzNBo
	 mUmfj76ZbLMgDu7F8QK4kUtNzgqu0Q0aoJU13q/mUD2lC32y5pmufO6hHcTieLB996uqK
	 ndNCTDzAh5W5WY+q7FzDmVryN6w4Sk+ckL4VoiQvDY0tk9ZletIxJ2KJmUdgAohj/HJ5h
	 GKhhVh7r4W3hEu/S1Ii56zx8GmFvwMAzDjeP1mzTW502VYDisTCMH800m57m4NY/tUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280215;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=0M4PcKJOEc1tmjE/pidvNerRkzA/mJFnzn4YHoRtRZ0=;
	b=frx8sPp5AJ+3NJLIEBxVjR4HVtgDxfWKLSkusBj6C6Rt8OSWc70pFtvQwE9LkGAFWeZs
	 aGQDjJrIiQdvr7kV9ipEbuaWhifVehjb18Y2s9T8plW6jxHzJeLZI67L9PeWLLayr4d6R
	 GGXF/eijv+tPpY0Q3gVOV8bblDEzuyVgWBKECsjA9oSIaY7vIZFO2UBE+PsxSx1HbwuJy
	 L8D0RHbJdyqXmxx2+pYiuA3urdZimeDzV98ofLnVmfDUWd54cRz3kRuGc3P1AmBOCDl/k
	 HtVY5OLM6VRmxdaLajpgCJLU23kGJrRq5+7dSp0+Y39U1t9buz+hKuD2m2iWi9ZBleQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UxCv4YgO;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04FD606A31A;
	Sat, 26 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UxCv4YgO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=0M4PcKJOEc1tmjE/pidvNerRkzA/mJFnzn4YHoRtRZ0=;
	b=UxCv4YgONdqMqvIbstsA0GXjVO9gfp1VFbkkGKZ2ngdwe5o+T69xoxESgEiQV7xonRI9E5IPN
	Tu5B7hZ4KI0dHlLRDyUzMNI4G3Yuw9DqzxGjOLHzx7mwuyyG3zjFLgFIJap+VIndhJ+zJV1EkoS
	iN8dWPlQmoCZJNmZYO+3dyM=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jxJPx6J5Pz12LCc;
	Sat, 26 Dec 2026 18:15:17 +0800 (CST)
Received: from dggpemr200017.china.huawei.com (unknown [7.185.36.233])
	by mail.maildlp.com (Postfix) with ESMTPS id 98AAB4058C;
	Sat, 26 Dec 2026 18:16:49 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200017.china.huawei.com (7.185.36.233) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:49 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:47 +0800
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
Subject: [PATCH net-next v02 0/3] net: hinic3: Fix resource leak on close and port state locking
Date: Sat, 26 Dec 2026 18:15:17 +0800
Message-ID: <cover.1798280541.git.gongfan1@huawei.com>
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

v02:
* Check db_base against the doorbell base and the doorbell area count
  before narrowing the index to u32, so an out-of-range address cannot
  wrap and clear a valid doorbell slot, and drop the WARN_ON_ONCE().
* Hold port_state_mutex only around hinic3_vport_down() in hinic3_close(),
  matching hinic3_open() and the field comment, and add
  lockdep_assert_held() to hinic3_set_port_state().(AI Review)
* Describe the actual lock scope in the patch 2 commit message and note
  that hinic3_open() and hinic3_close() remain the only callers that take
  the lock today.

V01: https://lore.kernel.org/netdev/cover.1797868220.git.gongfan1@huawei.com/

Fan Gong (3):
  hinic3: Fix resource leak on close
  hinic3: Protect vport up/down with port_state_mutex
  hinic3: Fix txrxqs allocation failure message

 .../net/ethernet/huawei/hinic3/hinic3_hwif.c  | 12 ++++++++--
 .../net/ethernet/huawei/hinic3/hinic3_main.c  |  2 +-
 .../huawei/hinic3/hinic3_netdev_ops.c         | 22 ++++++++++++-------
 .../ethernet/huawei/hinic3/hinic3_nic_io.c    |  7 ++++++
 4 files changed, 32 insertions(+), 11 deletions(-)


base-commit: ed3135d0881a926de56a7f490dea3d51698ba118
-- 
2.43.0

