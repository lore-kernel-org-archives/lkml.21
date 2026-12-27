Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370972;
	b=Lfh3rMi50uE6m0+VUcc0aLDFLiIV/HdMI4uWBDZZZU99ZqJd0ycfxSoEeXk+ZeyL9qsW
	 3pUTdlXFEDqyAM4X2pLdEfzxq0bS9t9owEUtwCtnj5qufkXcA+HeFUCe8roRux71/7B4i
	 el0w0vo48FBRgBjlbqTsy4Zj4qFU/soFsTAc/G5S5h/rexB2CgGK7GvPw5GA6a4MCtQh0
	 7fzRi84iPx3lsiYyOnXIEaFvvm+WXx+zxoetWC3lFwD+9iUqb/BFK7W4KQXVHQBa2RCKZ
	 +LUZ+Wtfpg33mQRFbBmBl8Qe/5LgwMvFuctVg0r2mlgz1NMplxa+v7cQfvdon61EfiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370972;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gxLfzjQzFFI7IKMGqvx1fBuTfFpUyLeW7lfd9tuGZDY=;
	b=T7gm+yl8fljHC30l9CZD59l29DD6/NqcDJaAVetKJ6ATsvdJFSERQxyHcauyiWN3Yjm+
	 SgVNa9WD1jx3oQQ9FEeD93eK4ndrB+8rTuNwmCFa2SSOiC4k0FdWH2rNhL7b79xCRPZL9
	 7ItuXvDX5brELLblehqvOnr/VbxOathnBMlMmMdWVfHkpJ2E8MpAF+OQ6i3lENkHydKkH
	 1OOLUl5/OzrdANdfOpgeOcLdOuEswWQ28J32zVhJoPCpe/SgnQMPC4c6UtVvb1urjb5Ky
	 Gt5Cmic1IgkrHN1zOOy9gj1v6v/CJffDDJCmhd5Yjo10KN4EAkVXhevaVy93+3H9GPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JVl19/GC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C966B606A32A;
	Sun, 27 Dec 2026 11:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVl19/GC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CD61F000DA;
	Sun, 27 Dec 2026 11:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370972;
	bh=gxLfzjQzFFI7IKMGqvx1fBuTfFpUyLeW7lfd9tuGZDY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JVl19/GCT11bZZRRVKEcQchNnaqy/eDOd+zH63L0OCEp9H623PNVMACpsHmX2b9H6
	 hQs4QdoDlqGqKesi8CScvzgSLl+rX2pX4JoTHEI66J9yRCjnqgkQmB60vdN1MILzt3
	 u86oNmAgIcemrja1NoAg+pquf9VTDo3rcgiZJfeAf86X8o96sd+UnZ5oTKZnC+GCnX
	 bttzeI7oqqAmsFYnlEAbnXp4aBOFBC4K2w6S3uSvUwnZF0LI33L152yBZvdPtI8hDq
	 lcTVSHVtrNdOI7W7QfMgAwnS+vJae7ZVakd2Tw7ZlOFYa/25wduaKLqhQzyWP3C9qh
	 UUHtSJEs2lL5Q==
Subject: Re: [PATCH net v4 2/4] ionic: fix device info register reads racing
 the BAR unmap on PCI reset
From: netdev-bot+sashiko@kernel.org
To: nikhil.rao@amd.com
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, eric.joyner@amd.com,
 abhijit.gangurde@amd.com, allen.hubbe@amd.com, leitao@debian.org
Date: Sun, 27 Dec 2026 11:29:31 +0000
Message-ID: <179837097137.179043.13698356016649227580@kernel.org>
In-Reply-To: <20261223-b4-pr60-v4-2-63aac19e6326@amd.com>
References: <20261223-b4-pr60-v4-2-63aac19e6326@amd.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (4) · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this patch, `idev->hwstamp_regs` is still a second,
  unprotected pointer into the BAR0 device info block.
- [Low] The patch deletes the comment in `__ionic_is_fw_running()` that
  explained why `fw_status == 0xff` counts as not running ("bad PCI…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  `ionic_reset_prepare()` stops the watchdog timer before it cancels the…
- [High] This problem wasn't introduced by this patch, but
  `ionic_reset_prepare()` never cancels `ionic->doorbell_check_dwork`…
- [High] This problem wasn't introduced by this patch, but
  `dev_info_regs` is visible to heartbeat readers while `ionic->wq` is…
- [High] This problem wasn't introduced by this patch, but
  `ionic_lif_deinit()` unmaps `lif->kern_dbpage` and sets it to NULL…
- [Medium] This problem wasn't introduced by this patch, but
  `ionic_clear_pci()` calls `pci_release_regions()` only when…

--

ionic: fix device info register reads racing the BAR unmap on PCI reset

This patch protects idev->dev_info_regs with open-coded RCU so that the
firmware status check, the heartbeat check and the ethtool register dump
cannot read BAR0 after ionic_clear_pci() has unmapped it. ionic_clear_pci()
now clears the pointer and calls synchronize_rcu() before the unmap.

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> index 5a73db2da64d3..4a313e902fa0e 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> @@ -220,12 +220,13 @@ static int ionic_sriov_configure(struct pci_dev *pdev, int num_vfs)
>  static void ionic_clear_pci(struct ionic *ionic)
>  {
>  	if (ionic->num_bars) {

[Severity: Medium]
This isn't a bug introduced by this patch, but can the num_bars check in
ionic_clear_pci() leave the PCI regions reserved?

In ionic_setup_one(), pci_request_regions() succeeds before ionic_map_bars()
resets num_bars to 0. If pci_iomap() of the first memory BAR then fails,
num_bars is still 0 on return:

drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c:ionic_map_bars() {
    ...
			bars[j].vaddr = pci_iomap(pdev, i, bars[j].len);
			if (!bars[j].vaddr) {
				...
				return -ENODEV;
			}
    ...
}

The err_out_clear_pci path calls ionic_clear_pci(), which skips
pci_release_regions(). Would a later probe or reset recovery of the same
device then fail in pci_request_regions()?

> -		ionic->idev.dev_info_regs = NULL;
> +		WRITE_ONCE(ionic->idev.dev_info_regs, NULL);
>  		mutex_lock(&ionic->dev_cmd_lock);
>  		ionic->idev.dev_cmd_regs = NULL;
>  		mutex_unlock(&ionic->dev_cmd_lock);
>  		ionic->idev.intr_status = NULL;
>  		ionic->idev.intr_ctrl = NULL;
> +		synchronize_rcu();

[Severity: High]
Does idev->hwstamp_regs need the same treatment here? It is a second pointer
into the BAR0 device info block, set in ionic_dev_setup():

	idev->hwstamp_regs = &idev->dev_info_regs->hwstamp;

ionic_clear_pci() never clears it, and the PHC readers are not in an RCU
read-side section, so synchronize_rcu() does not wait for them.

For example, in drivers/net/ethernet/pensando/ionic/ionic_phc.c,
ionic_phc_gettimex64() tests the reset flag before taking phc->lock:

	if (test_bit(IONIC_LIF_F_FW_RESET, phc->lif->state))
		return -EBUSY;

	spin_lock_irqsave(&phc->lock, irqflags);

	tick = ionic_hwstamp_read(ionic, sts);

If a PCI reset runs between the test and the read, can ionic_hwstamp_read()
access the unmapped BAR? ionic_phc_adjfine(), ionic_phc_settime64() and
ionic_phc_aux_work() have the same check-then-read window.

After a failed reset, ionic_remove() also clears IONIC_LIF_F_FW_RESET before
the PTP clock is unregistered, which removes the only guard while BAR0 is
already unmapped.

This appears to be resolved later in the series by "ionic: fix PHC reads
racing the BAR unmap on PCI reset".

[Severity: High]
This is a pre-existing issue, but can the watchdog timer be re-armed after
ionic_reset_prepare() has stopped it, before it gets to ionic_clear_pci()?

ionic_reset_prepare() deletes the timer first and cancels the deferred work
second:

	timer_delete_sync(&ionic->watchdog_timer);
	cancel_work_sync(&lif->deferred.work);

If ionic_lif_deferred_work() is already handling a firmware-down
IONIC_DW_TYPE_LIF_RESET item, it re-arms the timer while cancel_work_sync()
is waiting for it:

drivers/net/ethernet/pensando/ionic/ionic_lif.c:ionic_lif_deferred_work() {
    ...
				ionic_lif_handle_fw_down(lif);
				...
				mod_timer(&lif->ionic->watchdog_timer, jiffies + 1);
    ...
}

Nothing deletes the timer again, and ionic_watchdog_cb() re-arms itself on
every run. Recovery then reaches timer_setup() with the timer still enqueued:

ionic_reset_done()
  ionic_setup_one()
    ionic_setup()
      ionic_dev_setup()
        ionic_watchdog_init()
          timer_setup(&ionic->watchdog_timer, ionic_watchdog_cb, 0);

Can this corrupt the timer wheel list? The live watchdog could also queue
deferred work while ionic->wq is being destroyed or is NULL.

Could the timer be deleted after the deferred work is cancelled, or be
blocked from re-arming during the reset?

[Severity: High]
This is a pre-existing issue, but should ionic_reset_prepare() also cancel
ionic->doorbell_check_dwork before ionic_dev_teardown() destroys ionic->wq?

On devices with doorbell_wa set, ionic_doorbell_check_dwork() requeues itself
every IONIC_NAPI_DEADLINE, so its timer is normally pending when a reset
starts. ionic_remove() cancels it, but the reset path does not.

If the timer expires after the workqueue is freed:

delayed_work_timer_fn()
  __queue_work()
    reads wq->flags from the freed dwork->wq

The IONIC_LIF_F_FW_RESET test in ionic_doorbell_check_dwork() does not help,
because this happens before the work function runs.

If recovery finishes first, ionic_watchdog_init() runs INIT_DELAYED_WORK() on
the pending work, and ionic_restart_lif() queues it again while the old timer
entry is still linked.

Would calling cancel_delayed_work_sync() after setting IONIC_LIF_F_FW_RESET
and before taking queue_lock work here? The work function takes queue_lock,
so it could not be called with that lock held.

>  
>  		ionic_unmap_bars(ionic);
>  		pci_release_regions(ionic->pdev);
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> index 90543c61c75ed..2f0012bfcb305 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> @@ -410,7 +410,9 @@ int ionic_dev_setup(struct ionic *ionic)
>  	}
>  
>  	mutex_lock(&ionic->dev_cmd_lock);
> -	idev->dev_info_regs = bar->vaddr + IONIC_BAR0_DEV_INFO_REGS_OFFSET;
> +	/* Pairs with READ_ONCE() in the RCU readers of dev_info_regs */
> +	smp_store_release(&idev->dev_info_regs,
> +			  bar->vaddr + IONIC_BAR0_DEV_INFO_REGS_OFFSET);

[Severity: High]
This is a pre-existing issue, but can a heartbeat reader see dev_info_regs
while ionic->wq is not usable?

There are two windows:

- ionic_dev_setup() publishes dev_info_regs here, before
  ionic_watchdog_init() allocates ionic->wq.

- ionic_dev_teardown() destroys ionic->wq and sets it to NULL before
  ionic_clear_pci() clears dev_info_regs.

If ionic_heartbeat_check() runs in either window with IONIC_LIF_F_FW_RESET
set and detects a transition to running firmware, it does:

ionic_heartbeat_check()
  ionic_lif_deferred_enqueue()
    queue_work(lif->ionic->wq, &lif->deferred.work);

Would that dereference a NULL or destroyed workqueue?

Two callers could be active at that point: a watchdog timer re-armed by
ionic_lif_deferred_work(), or a thread still polling in ionic_adminq_wait(),
which calls ionic_heartbeat_check() without adminq_lock.

The new release store orders the BAR mapping, but not the workqueue and
watchdog state used by the same readers.

>  	idev->dev_cmd_regs = bar->vaddr + IONIC_BAR0_DEV_CMD_REGS_OFFSET;
>  	mutex_unlock(&ionic->dev_cmd_lock);
>  	idev->intr_status = bar->vaddr + IONIC_BAR0_INTR_STATUS_OFFSET;
> @@ -477,21 +479,17 @@ void ionic_dev_teardown(struct ionic *ionic)
>  /* Devcmd Interface */
>  static bool __ionic_is_fw_running(struct ionic_dev *idev, u8 *status_ptr)
>  {

[ ... ]

> +	rcu_read_lock();
> +	info_regs = READ_ONCE(idev->dev_info_regs);
> +	fw_status = info_regs ? ioread8(&info_regs->fw_status) : 0xff;
> +	rcu_read_unlock();
>  
> -	fw_status = ioread8(&idev->dev_info_regs->fw_status);
>  	if (status_ptr)
>  		*status_ptr = fw_status;
>  
> -	/* firmware is useful only if the running bit is set and
> -	 * fw_status != 0xff (bad PCI read)
> -	 */
>  	return (fw_status != 0xff) && (fw_status & IONIC_FW_STS_F_RUNNING);

[Severity: Low]
This isn't a runtime bug, but could the comment removed from
__ionic_is_fw_running() be kept?

The 0xff check is still there, and 0xff is now also the local value for "BAR
unmapped". The kernel-doc for fw_status in ionic_if.h describes only bit 0
(running) and bits 4-7 (generation), so by that description 0xff looks like
running firmware with generation 0xf.

Could the comment be restored and extended to mention the unmapped case?

>  }
>  
> @@ -502,6 +500,7 @@ bool ionic_is_fw_running(struct ionic_dev *idev)
>  
>  int ionic_heartbeat_check(struct ionic *ionic)
>  {

[ ... ]

> @@ -600,7 +599,14 @@ int ionic_heartbeat_check(struct ionic *ionic)
>  			READ_ONCE(ionic->cmd_timeout) * 2 * HZ))
>  		return 0;
>  
> -	fw_hb = ioread32(&idev->dev_info_regs->fw_heartbeat);
> +	rcu_read_lock();
> +	info_regs = READ_ONCE(idev->dev_info_regs);
> +	if (!info_regs) {
> +		rcu_read_unlock();
> +		return -ENXIO;
> +	}
> +	fw_hb = ioread32(&info_regs->fw_heartbeat);
> +	rcu_read_unlock();

[Severity: High]
This is a pre-existing issue, but can ionic_adminq_post() pass this heartbeat
check during a PCI reset and then ring a doorbell page that is already
unmapped?

ionic_lif_deinit() drops the doorbell page without holding adminq_lock, while
lif->adminqcq is still set:

drivers/net/ethernet/pensando/ionic/ionic_lif.c:ionic_lif_deinit() {
    ...
	ionic_bus_unmap_dbpage(lif->ionic, lif->kern_dbpage);
	lif->kern_dbpage = NULL;

	ionic_lif_reset(lif);
}

adminqcq is cleared only later, in ionic_qcqs_free(). In between,
ionic_lif_reset() issues a device command and waits for it, so the window is
more than a few instructions.

dev_info_regs is still set at that point, so the heartbeat check can return
0:

CPU0                                CPU1
ionic_reset_prepare()
  ionic_lif_deinit()
    ionic_bus_unmap_dbpage()
    lif->kern_dbpage = NULL
    ionic_lif_reset()
                                    ionic_adminq_post()
                                      lif->adminqcq is still set
                                      ionic_heartbeat_check() returns 0
                                      ionic_q_post()
                                        ionic_dbell_ring(lif->kern_dbpage, ...)

One way to reach this is an interface rename, where ionic_lif_notify() calls
ionic_lif_set_netdev_info() with no IONIC_LIF_F_FW_RESET or device-present
check. The reset path does not take RTNL, so that does not exclude it.

Would clearing adminqcq or kern_dbpage under adminq_lock before the unmap
close this race?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-b4-pr60-v4-0-63aac19e6326%40amd.com
