Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889754;
	b=5i4tMJWEXFv9Xg6BzGbMXbKGmzMHyhe8ts9/mNz0fgx47q8OZakJ/9iAhuxa7rhmiabf
	 cH7oUkx0MnjhbDTojYovb7cjUZBDanbl0FUS2lOs6xyxVcwyCS4WR7PEQLG9aFl7AeKaJ
	 dExhJAF+lR4PjUm5PfgKVCKV755SwV6QIvYvl8tOAOVNRHVY8WgqEyWCXNOVJ0Bgby/l0
	 SkIwfcodKXUpB6BUFygr4ht8TIGlssFGPGtLPa/EJD9oF9NIYNkdNC9ya1XpBqO37nFUo
	 ppOS1fDJrjm3bzLNmMq7Z9FYyyxm9vwxfSwjCzrtyHq570RrSZF3J9AoMBgWdckW6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889754;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=v6zkxDqxY8UAKkifjV8XWjvBazlnPQCz+dKb5WofU2o=;
	b=J65tEk2aIqHDFeaCJNk6aMVAsi4NldqbHj0fqPRCzt85Ob1RIGXWoDqO/NgYwPYJU8gW
	 Gm2sGBiaShqEpmLMlmjxYEuo+/bXNwCh4Sfhsm1E879W03yN5s44xlcvbjnRpK6G07M7l
	 xWb9fCzkmeu6ySBwREq2TlFoeG7skzn4D90IFboiMVfL21h86nWrB9/dBA3PL5wnIAjCB
	 IV1XWkrZvHlC7VhS7nxb/G77naNL/vQgZB17TJDwM4ns5OFHCKJzQjxLfxJY8toV6RzUh
	 oSGW9A9eEyxgBnQQvH1iPmQjpD7bTpaab9ShpWP+5/9UPKwRyNv3DHOFg1P7kh/16WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Xe8zgOUf;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DB2606A31A;
	Thu, 10 Dec 2026 08:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Xe8zgOUf
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d40ee6;
	Thu, 10 Dec 2026 16:02:28 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Shuaisong Yang <yangshuaisong@h-partners.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Hao Chen <chenhao418@huawei.com>,
	Huazhong Tan <tanhuazhong@huawei.com>,
	Yunsheng Lin <linyunsheng@huawei.com>,
	Peng Li <lipeng321@huawei.com>
Subject: [PATCH net] net: hns3: shut down timer and work in hclge_state_uninit
Date: Thu, 10 Dec 2026 16:02:26 +0800
Message-ID: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25ef9a3da03a1kunm787acd38830ec
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE1DVh1NTEtDGR1ITkxJGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Xe8zgOUfhUhybMjjHzXrmQx/xVwEYjwfGzUIYAlQhtpRPdhXpdFJy322LJl//7VsU/zLKtSCK9tZQctvmCdU0nUpdN17UDNpljl74p3xUZdydnv4Al/LXxTO8pv3EdMvdM7sFQFhd2S8Ik9vR2/V3Mn+CeVEpOcUtTdvxPKrDMc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=v6zkxDqxY8UAKkifjV8XWjvBazlnPQCz+dKb5WofU2o=;
	h=date:mime-version:subject:message-id:from;

hclge_uninit_ae_dev() calls hclge_state_uninit(), which sets
HCLGE_STATE_REMOVING and then drains hdev->reset_timer and
hdev->service_task with timer_delete_sync() and
cancel_delayed_work_sync().  The misc vector interrupt is only disabled
later in hclge_uninit_ae_dev(), so an in-flight hclge_misc_irq_handle()
can still run while this is going on.  On the HCLGE_VECTOR0_EVENT_RST
path it calls hclge_reset_task_schedule(), which passes its unlocked
!test_bit(HCLGE_STATE_REMOVING) check and then re-queues the work with
mod_delayed_work(hclge_wq, &hdev->service_task, 0).  Nothing stops that
rearm once cancel_delayed_work_sync() has already returned, so the
cancelled work is queued again.

The requeued hclge_service_task then runs while hclge_uninit_ae_dev() is
unmapping the device registers and destroying hdev->vport_lock, or after
hdev has been freed, and faults in hclge_get_reset_level():

  BUG: kernel NULL pointer dereference, address: 0000000000000070
  Workqueue: hclge hclge_service_task [hclge]
  Call Trace:
    hclge_reset_service_task+0xff/0x760 [hclge]
    hclge_service_task+0x5d/0xb70 [hclge]
    process_one_work+0x5a7/0xcf0

Found by a static analysis of remove() ordering in network drivers.
Reproduced in QEMU on a stand-in PCI device with stub modules that fake
the device register page and firmware responses, pausing
hclge_reset_task_schedule() in a kprobe to widen the window.

Fix this by using the shutdown variants in hclge_state_uninit():
timer_shutdown_sync() for hdev->reset_timer and
disable_delayed_work_sync() for hdev->service_task.  Both mark the
object so that any later attempt to start the timer or re-queue the work
is ignored, which closes the window without reordering the interrupt
shutdown.  hdev->reset_timer has a second unguarded rearm path that gets
the same treatment: hclge_reset_event(), wired up as .reset_event,
re-arms it with mod_timer() and no HCLGE_STATE_REMOVING check.
hclge_state_uninit() has a single caller (hclge_uninit_ae_dev), so the
change covers all remove paths; probe failure paths do not go through
it.  The VF driver has the same pattern, with
hclgevf_state_uninit() still using cancel_delayed_work_sync(); this
patch does not change the VF driver.

Fixes: 7be1b9f3e99f ("net: hns3: make hclge_service use delayed workqueue")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Environment: Linux 7.4-rc6 (292ac9b693fa) in QEMU with a debug kernel
config (KASAN, lockdep, CONFIG_DEBUG_OBJECTS).  hnae3, hclge_common,
hclge and hns3 were built unchanged as modules from that tree.  No hns3
hardware is present, so the PCI device is a virtio-net-pci stand-in
bound to hns3 through driver_override.  Three stub modules provide the
rest: one fakes the pci_match_id result for the stand-in, the device
register page, firmware command responses and the interrupt status bits
so hclge_init_ae_dev() completes; one kprobes
hclge_reset_task_schedule() and pauses there (2.5 s or 5 s) to widen
the race window; one invokes hclge_misc_irq_handle() directly in
process context.

Before: with the unmodified hclge.ko, the failure appeared in 4 of 6
runs with the pause in hclge_reset_task_schedule() (2.5 s or 5 s):
ODEBUG warnings on the service_task objects, the workqueue warning in
__queue_delayed_work(), and the NULL pointer dereference in
hclge_get_reset_level() from hclge_service_task (excerpt below, from a
5-second run).

After: with only hclge.ko rebuilt with this change and the same
procedure otherwise, hclge_service_task no longer ran; the ODEBUG
deactivate warning, the workqueue warning and the oops disappeared.
Two reports remain in that run and belong to the stubbed timing: a
caller-side KASAN use-after-free in hclge_reset_task_schedule() and one
ODEBUG assert_init warning, because the artificial 5-second pause
pushes the rearm call past the hdev free, where it writes freed memory;
under real interrupt timing the misc vector is disabled before hdev is
freed.  Driver probe and unbind completed normally in the patched run.

The patched module builds and loads; checkpatch.pl --strict is clean.
The fix was not tested against kernel selftests.

A reproducer is available privately on request.

	...
[   17.755136] ODEBUG: assert_init not available (active state 0) object: 00000000637475e2 object type: timer_list hint: hclge_service_task+0x0/0xb70 [hclge]
[   17.808787] WARNING: kernel/workqueue.c:2715 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: insmod/111
[   17.862062] ODEBUG: deactivate not available (active state 0) object: 00000000bdcfd6e2 object type: work_struct hint: hclge_service_task+0x0/0xb70 [hclge]
	...
[   17.880204] BUG: kernel NULL pointer dereference, address: 0000000000000070
[   17.883676] Workqueue: hclge hclge_service_task [hclge]
[   17.889122] Call Trace:
[   17.889272]  <TASK>
[   17.889404]  hclge_reset_service_task+0xff/0x760 [hclge]
[   17.890025]  hclge_service_task+0x5d/0xb70 [hclge]
[   17.890329]  process_one_work+0x5a7/0xcf0
---
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
index 67327ae6cd3c..64ed14297f05 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
@@ -9220,9 +9220,9 @@ static void hclge_state_uninit(struct hclge_dev *hdev)
 	set_bit(HCLGE_STATE_REMOVING, &hdev->state);
 
 	if (hdev->reset_timer.function)
-		timer_delete_sync(&hdev->reset_timer);
+		timer_shutdown_sync(&hdev->reset_timer);
 	if (hdev->service_task.work.func)
-		cancel_delayed_work_sync(&hdev->service_task);
+		disable_delayed_work_sync(&hdev->service_task);
 }
 
 static void hclge_reset_prepare_general(struct hnae3_ae_dev *ae_dev,
-- 
2.43.0

