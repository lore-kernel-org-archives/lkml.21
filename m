Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889861;
	b=WOZ+6jyZxexqDo56e/U9+TUzOqFWYn90i4t92Msywex7Rfzjw5XVJ08aZRuZ21wuoA5e
	 7JrXXK/h+959Qacff1Y4NyFYEcXzVB42EoJaiCTqZqbO/sDs/WcdsifnVMeqC+G68392v
	 70h0juNdsPL+D7Td/2+J4MHhfQu7F0NJPP779/EckuTMx550GVkFLW+A6SuqEbtQ8Wk+H
	 /gcqlLbkW3V+LGuHEsydGDZGYPaODjAPQbJA6X4xP6HSnGumvI/M50mLNvf0FqJTWJjv7
	 ne8lRyMFV0QvDorTU/NZmLx3Mutthg/Uu/U/wyekfReAtT0zVlLAs5nx05E0za5a1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889861;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=3IpdQY6b32zcLb3Ws97X2BJkhMXIhOLiC4z41ZY1bc8=;
	b=Tqn2RiPUOzUSCtCfPq/GiUWTQRBrFDMJegZsjgwIrRiq+3xr+vHRyJsXyx1niDmSDitr
	 fjn5yEqBdElk+nRPN2RzLivr3im53oopUjQY9ZuJp4Cb0ucEw0Sv2FFq0gdC8dOmdNEKl
	 O5ENnaEEax08HumMsXgSdqRyFWHugs1pdJf2YKGAT7LlRvwyeEWJGf6SDLuHmkDPyRpQA
	 gQB1EnTYr1QPEThDluwEk6smTpOmQUsAsgvHZSCVlwBjxNCuWPkpwkeAPfnoj9xCwhvUM
	 kHvYGHfHAafqdyJGezyyDvkd10EgFXzNBPTJB0eZKfNa1bCkGCW4EuaUi+KeWDwWPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=OGPxN5hS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7BD606A31A;
	Thu, 10 Dec 2026 08:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=OGPxN5hS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d56723;
	Thu, 10 Dec 2026 16:04:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Christoph Lameter <christoph@graphe.net>,
	Scott Bardone <sbardone@chelsio.com>,
	Andrew Morton <akpm@osdl.org>,
	Tina Yang <tinay@chelsio.com>
Subject: [PATCH net] cxgb: cancel MAC statistics delayed work synchronously
Date: Thu, 10 Dec 2026 16:04:14 +0800
Message-ID: <20261210080415.5032-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25efb48f303a1kunmbd1f3357833b1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGkIZVktIGk8aGhpLS09CHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=OGPxN5hSxlQwxw1W/npRUyIUs4Pkex2Y5CTNBtUpvwDPiMXfNy2bECFzlIZH4Wnm6vmXBzGLs8GG6VNNJCPIoL9SC2jcG3jJnWloKJIUS1qXDNPtf50AlbJlucZItIpqIRztXryXpe30tkC5tYG6y+0sXa3lRUHURTuKPScp7P8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3IpdQY6b32zcLb3Ws97X2BJkhMXIhOLiC4z41ZY1bc8=;
	h=date:mime-version:subject:message-id:from;

mac_stats_task() calls p->mac->ops->statistics_update() and reads
adapter->regs while running outside adapter->work_lock; it only takes
work_lock afterwards to decide whether to reschedule itself.
cxgb_close() clears open_device_map, locks and immediately unlocks
work_lock "to sync with update task", and then calls
cancel_mac_stats_update(), which uses the non-synchronous
cancel_delayed_work(). Neither the brief lock nor the non-synchronous
cancel waits for a mac_stats_task() that is already running.

Removing the device reaches this path through remove_one(), which
calls unregister_netdev() on each registered port and thereby
cxgb_close(), and then goes on to free the software state with
t1_free_sw_modules(), unmap adapter->regs with iounmap(), and release
the net devices with free_netdev(). A statistics task that was already
running when the last open port closed keeps dereferencing the freed
objects: KASAN reports a slab-use-after-free in the work, followed by
an oops from a page fault on the already unmapped adapter->regs in
__t1_tpi_read().

Found by a static analysis of remove() ordering in network drivers.

Confirmed in QEMU on a KASAN kernel with the unmodified driver bound
to an emulated PCI device. Reproducing it required a kprobe stalling
the statistics work in t1_tpi_read() for 10 seconds to widen the
window; the kernel and the driver sources were not modified.

  BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x31/0x40
  Read of size 1 at addr ffff888008a812d8 by task kworker/0:0/10
  Workqueue: events mac_stats_task [cxgb]
  Call Trace:
   t1_tpi_read+0x28/0x50 [cxgb]
   pm3393_update_statistics+0x12ec/0x13e0 [cxgb]
   mac_stats_task+0xd6/0x170 [cxgb]
   process_one_work+0x5a7/0xcf0
	...
  Freed by task 114:
   kfree+0x324/0x510
   device_release+0x75/0x100
   kobject_put+0xad/0x120
   remove_one+0x111/0x180 [cxgb]
   unbind_store+0xb1/0xc0

Use cancel_delayed_work_sync() in cancel_mac_stats_update() so that
close waits for an in-flight statistics task before remove_one() frees
what the task touches. The only caller runs in process context in
cxgb_close(), so sleeping there is fine. No other behavior changes.

Fixes: 8199d3a79c22 ("[PATCH] A new 10GB Ethernet Driver by Chelsio Communications")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a KASAN and
lockdep enabled kernel. The cxgb driver was built unmodified
out-of-tree from the in-tree sources. A usb-ehci PCI device serves as
the stand-in device and is bound to cxgb via driver_override. A stub
module supplies the probe-time environment the stand-in lacks (board
revision and VPD EEPROM reads) and installs kprobes: one clears the
900-second statistics reschedule delay so the work actually runs
during the test, and one on t1_tpi_read() stalls each statistics
iteration mid-flight for 10 seconds to widen the removal window.

With the unpatched module, unbinding the device during an in-flight
statistics iteration reproduced the bug in 3 of 5 runs with the same
script and module; in the other 2 runs no crash signature appeared.
In the hits, KASAN reports a slab-use-after-free in mac_stats_task,
followed by an oops from a page fault on the unmapped adapter->regs
in __t1_tpi_read; the excerpt below is from one of those runs. In one
complete run with the patched module and the same test script, the
run finished with no KASAN, BUG or Oops signature:
cancel_delayed_work_sync() waits for the in-flight worker inside
close. Probe, bringing the interface up, statistics iterations and
unbind all proceed as before. No real Chelsio hardware was involved
and the kernel selftests were not run. The patch applies cleanly and
checkpatch.pl --strict reports no errors or warnings.

A reproducer is available privately on request.

[   31.760716] BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x31/0x40
[   31.760726] Read of size 1 at addr ffff888008a812d8 by task kworker/0:0/10
[   31.760750] Workqueue: events mac_stats_task [cxgb]
[   31.760772] Call Trace:
[   31.760868]  t1_tpi_read+0x28/0x50 [cxgb]
[   31.760889]  pm3393_update_statistics+0x12ec/0x13e0 [cxgb]
[   31.760945]  mac_stats_task+0xd6/0x170 [cxgb]
[   31.760964]  process_one_work+0x5a7/0xcf0
	...
[   31.761218] Freed by task 114:
[   31.761238]  kfree+0x324/0x510
[   31.761243]  device_release+0x75/0x100
[   31.761249]  kobject_put+0xad/0x120
[   31.761254]  remove_one+0x111/0x180 [cxgb]
[   31.761279]  unbind_store+0xb1/0xc0
	...
[   31.761538] BUG: unable to handle page fault for address: ffffc900000b1280
[   31.948288] #PF: supervisor write access in kernel mode
[   31.953015] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
[   31.963147] RIP: 0010:__t1_tpi_read+0x20/0xd0 [cxgb]
---
 drivers/net/ethernet/chelsio/cxgb/cxgb2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb/cxgb2.c b/drivers/net/ethernet/chelsio/cxgb/cxgb2.c
index 4a0e2d2eb60a..e9e92a64e38f 100644
--- a/drivers/net/ethernet/chelsio/cxgb/cxgb2.c
+++ b/drivers/net/ethernet/chelsio/cxgb/cxgb2.c
@@ -64,7 +64,7 @@ static inline void schedule_mac_stats_update(struct adapter *ap, int secs)
 
 static inline void cancel_mac_stats_update(struct adapter *ap)
 {
-	cancel_delayed_work(&ap->stats_update_task);
+	cancel_delayed_work_sync(&ap->stats_update_task);
 }
 
 #define MAX_CMDQ_ENTRIES	16384
-- 
2.43.0

