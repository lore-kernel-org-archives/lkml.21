Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852994;
	b=f7N7HoSr3CXup9EptAqCRIV0RmbWbIxqp5lp3QiP5jSYS6Q16Qi5Dd8gbICg7jlgHgJS
	 Oa2+8XkKZ4cN0v3ZnWf/KklLoYO+R5xXJJLEJEMOxv8GRcAVAPEsjqCSVHwG8BLnNn174
	 Rg5Ktoyh9JOmzRxY58COmavEQs2N86zPufjw0Ja6u0Km0LmEdcxQ6WTwuzRR7A2px9+zR
	 uEvjYml4IP90FJzXqwflfQFmU0czcXwFr4OJLYFDWZT9Rw4npNWKJ6UAFceYp99VOxUqJ
	 Lz3qtoS/Efa7FDCXS3AvwVtr3nagGcegxhznSqBUedDvEjarN2yfP5GBCFejX76ul+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852994;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zS0nU1VGFmnmb+qzCjnJfKT54xIoxh88WA/3NwgAJPU=;
	b=rVlQAI06HT1okaBwyWqW88DaeobfGRfDC8axTcQ838X5GM7bYTtiaA6pFuKloPIx2xbB
	 Z72VF+7oqDwDPG24Y/l9aROmZfbiBhGEVR+P7pcTNTTb/IEzegi4MC426krCSKkucvInC
	 Ymjw1D2+EmBW9UCIhLs9o9rif5HifTTQTNnrOcP18Hnx3vkirRmt6008+/EYp6PdZQhE6
	 lutjzz2tmMvaNQake39PdF4Nye+VKsGD+3ZNTbJYPOKz3eamXzG738HsYNj4fHz2i+Wre
	 UiGCx/fvSpfK/WX+wneoBI52nSetsjUx7JL7QhAGPw70BW1kFN4C5FCtwTVqWtWgH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vl6sp2sY;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99A9606A31A;
	Wed,  9 Dec 2026 21:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vl6sp2sY
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705991005;
	Thu, 10 Dec 2026 05:49:48 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kory Maincent <kory.maincent@bootlin.com>,
	Zilin Guan <zilin@seu.edu.cn>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Yuho Choi <dbgh9129@gmail.com>,
	Satanand Burla <satananda.burla@caviumnetworks.com>,
	Felix Manlunas <felix.manlunas@caviumnetworks.com>,
	Robert Richter <Robert.Richter@caviumnetworks.com>,
	Raghu Vatsavayi <rvatsavayi@caviumnetworks.com>
Subject: [PATCH net] liquidio: kill droq tasklet before freeing output queues
Date: Thu, 10 Dec 2026 05:49:29 +0800
Message-ID: <20261209214943.1107219-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25cc8ba3e03a1kunmf5b9697b5f95e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQxgdVkNMHR0YTUtKTE9LSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Vl6sp2sYzk6aJZIw/HP37tHGEZGgqnOPDt7S51SpmlFb8KWSL9bXn5U09t30BZf2hSiHknKrSq4PFM7wghKixzqw2CDROlJRdwuGK+1udrXWYPtvf1K5++Q/ZpsmmEKdZApCxuy+4pMDsW+q5eC3OT/8uOBxzxp3HECCRRjBwP0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=zS0nU1VGFmnmb+qzCjnJfKT54xIoxh88WA/3NwgAJPU=;
	h=date:mime-version:subject:message-id:from;

octeon_destroy_resources() tears the device down in the wrong order.
On the OCT_DEV_IN_RESET / OCT_DEV_DROQ_INIT_DONE path it deletes each
output queue with octeon_delete_droq(), which memsets and vfrees
oct->droq[i], and it later unmaps the PCI BARs with
octeon_unmap_pci_barx(). The droq tasklet is only killed at the very
end of the function. Until then the tasklet is still enabled and can
be scheduled: liquidio_destroy_nic_device() re-enables it with
tasklet_enable(), and lio_wait_for_oq_pkts() calls tasklet_schedule()
while polling the queues.

octeon_droq_bh() runs in softirq context and shares no lock with the
remove path. If it runs while octeon_destroy_resources() is between
octeon_delete_droq() and the final tasklet_kill(),
octeon_droq_process_packets() dereferences the freed droq, which ends
in a KASAN vmalloc-out-of-bounds report, a page fault on the vfreed
memory, and a kernel oops. The path is reached via
liquidio_remove() -> liquidio_destroy_nic_device() ->
octeon_destroy_resources().

Found by a static analysis of remove() ordering in network drivers.

  BUG: KASAN: vmalloc-out-of-bounds in octeon_droq_process_packets
  Read of size 8 at addr ffffc90000045078 by task ksoftirqd/1
  Call Trace:
    octeon_droq_process_packets+0x2a/0x230
    octeon_droq_bh+0xab/0x1a0 [liquidio]
    tasklet_action_common+0x187/0x200
  BUG: unable to handle page fault for address: ffffc90000045078
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Fix this by killing the droq tasklet at the top of the
OCT_DEV_IN_RESET / OCT_DEV_DROQ_INIT_DONE case, before the queues are
deleted. A queued or running tasklet is drained there, so it can no
longer touch freed queues or unmapped BARs. The tasklet_kill() at the
end of the function is kept for the other teardown cases. No other
behaviour changes.

Fixes: f21fb3ed364b ("Add support of Cavium Liquidio ethernet adapters")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (commit 292ac9b693fa) in QEMU on x86_64 with a
KASAN-enabled debug kernel. The liquidio modules were built out-of-tree
against that tree from the unmodified driver sources; the patched
modules for the negative control were built the same way with this
patch applied. QEMU has no model for this device, so a helper stub
module presents the emulated pci-testdev to the driver as a CN23XX PF
device (fake configuration space and CSR region, with
pci_enable_device()/pci_request_region() forced to succeed); the
driver's probe then fails at the interrupt request and its own
rollback path calls liquidio_remove(). To make the teardown race
observable, the stub re-kicks droq_tasklet on CPU 1 and widens the
window at the entry of octeon_droq_process_packets() by 2 s. Before
the patch, this PoC produced the KASAN vmalloc-out-of-bounds report
followed by an oops in 3 out of 3 runs; the excerpt below is from one
of them. With the patched modules, the same PoC drained the tasklet at
the new tasklet_kill() and reached a clean power-down with no such
report. The probe and remove path otherwise completes normally in the
negative control, the patched modules build against 7.4-rc6, and
scripts/checkpatch.pl --strict reports no errors or warnings.

A reproducer is available privately on request.

[   13.181000] BUG: KASAN: vmalloc-out-of-bounds in octeon_droq_process_packets+0x2a/0x230 [liquidio_core]
[   13.181016] Read of size 8 at addr ffffc90000045078 by task ksoftirqd/1/26
	...
[   13.181029] Call Trace:
[   13.181077]  octeon_droq_process_packets+0x2a/0x230 [liquidio_core]
[   13.181103]  octeon_droq_bh+0xab/0x1a0 [liquidio]
[   13.181109]  tasklet_action_common+0x187/0x200
[   13.181125]  run_ksoftirqd+0x33/0x60
[   13.181137]  kthread+0x1dc/0x220
	...
[   13.181192] BUG: unable to handle page fault for address: ffffc90000045078
[   13.195067] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
---
 drivers/net/ethernet/cavium/liquidio/lio_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/cavium/liquidio/lio_main.c b/drivers/net/ethernet/cavium/liquidio/lio_main.c
index e303956b4bf1..0edf4de51e13 100644
--- a/drivers/net/ethernet/cavium/liquidio/lio_main.c
+++ b/drivers/net/ethernet/cavium/liquidio/lio_main.c
@@ -1057,6 +1057,7 @@ static void octeon_destroy_resources(struct octeon_device *oct)
 		fallthrough;
 	case OCT_DEV_IN_RESET:
 	case OCT_DEV_DROQ_INIT_DONE:
+		tasklet_kill(&oct_priv->droq_tasklet);
 		/* Wait for any pending operations */
 		mdelay(100);
 		for (i = 0; i < MAX_OCTEON_OUTPUT_QUEUES(oct); i++) {
-- 
2.43.0

