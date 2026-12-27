Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370971;
	b=do4yzjv1FeJyTKc1qmIXfVOjbjRg3+JL/Rvp6qXmK533i2iDbnMlnXffgOYPjg9vN6XI
	 pdXPPTYia01m5wy9sJstBajtEwnEf6BmBLPPWpyKrYKDzgjKS7pR7mAAkoyaLY5n074x9
	 14T9Ar2vLFMlgjf0ohvitrsvMR47tGecAlW9Xc6mCXcwgZMDMD3aPLN1VCO4eheLa8T7g
	 gZa2DDesDssDUjQrEjomX8tImZoopuugvI0Oxx1n6oacRjMOatgxXkI/npByML2VKLaOz
	 1WokpsHX9hBo636h6C13Jc1LFp/9S80JWgbzY2aUg3+EpLw9VeNn1yhoqga9N1tVUYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370971;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OQdihUj6KkYPYPC8c9O3nl8lw2KSWG3VM7ApVzO/Wy0=;
	b=mItHw0xdgshjWqrrC4/U1b4i0TamLZEvh4FbuIKblpWfECsYNkKkhVC+DNkTpm8pi74O
	 ZzuhosD04Sl5KunNqPdsxStv1BYMCx8MV6iNCdYKgYMGswcjco+8uM0RO8Z0zuGAh2esP
	 UOc7HXPO3MyWKex3V+xGjr1QCKyq+01NmdF+d4Nhv8TImRICwqT5ty5jWBZwL8sadXBqa
	 cSyuXNE7vGC2bBg4id1O8fXDL0oqgSyoDEA3XdSwIcJb0qv8O+wJj9Xd4FXS2GDxLUUhu
	 luNZcM4SeHb3PZnxk3NVYUkm+jV+JL7o1w7U7suoArdkWsfbE855Jqu0+yLJqy34yqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFbVH9Rn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A287B606A31A;
	Sun, 27 Dec 2026 11:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFbVH9Rn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E3391F000D9;
	Sun, 27 Dec 2026 11:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370971;
	bh=OQdihUj6KkYPYPC8c9O3nl8lw2KSWG3VM7ApVzO/Wy0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eFbVH9RnhdWN2d7/DcF0APG2vPU7UwYl9QajMpYplVgTKegbAaCaiWd7MBLhgsgo1
	 O7BuTSoUeowG51l9rXcrBOq4ihXcm4sTiTBlNRaMoD1Cg+CS4Nf9Vuu/5AaqQXw/+C
	 WDQ9L8XqjaEfi9ppJQaen6VD8/VVdPrf0l8uqYG9N0UP482ccgvm+I/9zjfOFJWEm+
	 pjRQKNTkZ1S3zU2O3s5PliD++Mo7z6V4DMMq2pUO1UhV6+eqGW5fri7fPMVQhJpzuf
	 9rjYB9WKop+RtvrhfhVanG/yOsTZRo/lmh81vOg7impNnr81zDIA2YIgqcyzbAcTFY
	 2I4AHdqGyZvKg==
Subject:
 Re: [PATCH net v4 1/4] ionic: fix devcmds racing the BAR unmap on PCI reset
From: netdev-bot+sashiko@kernel.org
To: nikhil.rao@amd.com
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, eric.joyner@amd.com,
 abhijit.gangurde@amd.com, allen.hubbe@amd.com, leitao@debian.org
Date: Sun, 27 Dec 2026 11:29:30 +0000
Message-ID: <179837097010.179043.5909457151769646663@kernel.org>
In-Reply-To: <20261223-b4-pr60-v4-1-63aac19e6326@amd.com>
References: <20261223-b4-pr60-v4-1-63aac19e6326@amd.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not match the code in two ways.
- [Low] The updated comment on struct ionic says dev_cmd_lock protects
  idev.dev_cmd_regs, but some users do not follow that rule literally.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  the readers of idev->dev_info_regs are still not synchronized with…
- [High] This problem wasn't introduced by this patch, but
  ionic_reset_prepare() destroys ionic->wq without cancelling…
- [High] This problem wasn't introduced by this patch, but
  ionic_reset_prepare() deletes the watchdog timer before it cancels the…
- [Medium] This problem wasn't introduced by this patch, but
  ionic_vf_start() discards the return value of ionic_dev_cmd_wait() for…
- [Medium] This problem wasn't introduced by this patch, but if
  pci_iomap() of the first memory BAR fails in ionic_map_bars(), the…
- [Medium] This problem wasn't introduced by this patch, but
  ionic_vf_attr_replay() ignores the return value of every…

--

ionic: fix devcmds racing the BAR unmap on PCI reset

This commit makes dev_cmd_lock protect idev.dev_cmd_regs, so that a devcmd
from ethtool or devlink cannot access the registers after ionic_clear_pci()
has unmapped BAR0. It also takes the lock in ionic_vf_start(), and rechecks
dev_cmd_regs under the lock in ionic_get_regs() and in the
ionic_firmware_update() download loop.

Closes: https://lore.kernel.org/netdev/179539559673.3135.12079878343644861835@kernel.org/

> Reproduced on an AMD Pensando NIC, on a kernel with KASAN and lockdep,
> by holding ethtool -d between the dev_cmd_regs check and its read with
> a test-only kprobe module while a PCI reset ran, flushing the local TLB
> so the stale mapping faults: without this patch the read faults, with
> it the reset waits for the reader.

[Severity: Low]
Is this description accurate for the unpatched code? Before this patch,
ionic_get_regs() has no dev_cmd_regs check. It tests only dev_info_regs and
then copies from dev_cmd_regs unconditionally:

drivers/net/ethernet/pensando/ionic/ionic_ethtool.c:ionic_get_regs() {
	...
	if (!idev->dev_info_regs)
		return;
	...
	memcpy_fromio(p + offset, idev->dev_cmd_regs->words, size);
}

Could the commit message also mention the NULL checks added to
ionic_get_regs() and to the ionic_firmware_update() download loop?

They address a separate NULL dereference and change visible behaviour:
ethtool -d can now return a zero-filled command register block, and a flash
can abort with -ENXIO and "Device reset during flash".

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic.h b/drivers/net/ethernet/pensando/ionic/ionic.h
> index 1a50783171af7..5971efdac84e7 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic.h
> +++ b/drivers/net/ethernet/pensando/ionic/ionic.h
> @@ -42,7 +42,8 @@ struct ionic {
>  	struct device *dev;
>  	struct devlink_port dl_port;
>  	struct ionic_dev idev;
> -	struct mutex dev_cmd_lock;	/* lock for dev_cmd operations */
> +	/* lock for dev_cmd operations and idev.dev_cmd_regs */
> +	struct mutex dev_cmd_lock;

[Severity: Low]
This isn't a bug, but could this comment mention the users in struct ionic
that rely on caller serialization instead of the literal locking rule?

ionic_lif_queue_identify() derives an address from dev_cmd_regs before
taking the lock:

	q_ident = (union ionic_q_identity __iomem *)&idev->dev_cmd_regs->data;

ionic_firmware_update() does its first NULL test unlocked, and
ionic_identify(), ionic_port_init() and ionic_lif_identify() use the pointer
under the lock without rechecking it for NULL.

No failing path was found for any of these. The identify and port setup
callers run from probe or recovery, which are serialized against the unmap,
and ionic_firmware_update() rechecks the pointer under the lock for each
segment.

[ ... ]

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> index 6177a68bb6581..5a73db2da64d3 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> @@ -221,7 +221,9 @@ static void ionic_clear_pci(struct ionic *ionic)
>  {
>  	if (ionic->num_bars) {

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can the
num_bars test in ionic_clear_pci() leak the regions claimed by
pci_request_regions()?

If pci_iomap() of the first memory BAR fails, ionic_map_bars() returns
before num_bars is incremented:

drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c:ionic_map_bars() {
	...
	bars[j].vaddr = pci_iomap(pdev, i, bars[j].len);
	if (!bars[j].vaddr) {
		...
		return -ENODEV;
	}
	...
}

ionic_setup_one() then goes to err_out_clear_pci with num_bars still 0, so
ionic_clear_pci() skips pci_release_regions(). Would a later probe or reset
recovery then fail in pci_request_regions() with -EBUSY?

>  		ionic->idev.dev_info_regs = NULL;

[Severity: High]
This isn't a bug introduced by this patch, but can readers of dev_info_regs
still race with the BAR0 unmap at this point in the series?

ionic_clear_pci() clears dev_info_regs outside dev_cmd_lock, and nothing
waits for lockless readers before ionic_unmap_bars() runs:

CPU1 (ethtool -d)
ionic_get_regs()
    if (!idev->dev_info_regs)     <-- non-NULL
        return;

CPU2 (PCI reset)
ionic_reset_prepare()
  ionic_clear_pci()
    dev_info_regs = NULL
    ionic_unmap_bars()
      iounmap()

CPU1
    memcpy_fromio(p + offset, lif->ionic->idev.dev_info_regs->words, size);

__ionic_is_fw_running() has the same unlocked check followed by a read of
fw_status. ionic_heartbeat_check() later reads fw_heartbeat with no NULL
check of its own.

The later patch in this series, "ionic: fix device info register reads
racing the BAR unmap on PCI reset", fixes this.

> +		mutex_lock(&ionic->dev_cmd_lock);
>  		ionic->idev.dev_cmd_regs = NULL;
> +		mutex_unlock(&ionic->dev_cmd_lock);
>  		ionic->idev.intr_status = NULL;
>  		ionic->idev.intr_ctrl = NULL;
>  

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but should
ionic_reset_prepare() cancel doorbell_check_dwork before it destroys
ionic->wq?

On devices with doorbell_wa set (Elba or asic_type 0),
ionic_doorbell_check_dwork() requeues itself every second through
ionic_queue_doorbell_check():

	queue_delayed_work_on(cpu, ionic->wq, &ionic->doorbell_check_dwork,
			      delay);

Its timer is therefore normally pending when a PCI reset starts.
ionic_reset_prepare() cancels only the watchdog timer and the deferred work,
and then calls:

ionic_reset_prepare()
  ionic_dev_teardown()
    destroy_workqueue(ionic->wq)

If the timer expires after that, does delayed_work_timer_fn() call
__queue_work() on the freed workqueue? The IONIC_LIF_F_FW_RESET test in the
handler doesn't help, since the timer queues the work before the handler
runs.

If the timer is still pending during recovery, ionic_watchdog_init() also
calls INIT_DELAYED_WORK() on an active timer.

ionic_remove() already calls cancel_delayed_work_sync() on this work before
ionic_dev_teardown(). Could ionic_reset_prepare() do the same?

[Severity: High]
This is also a pre-existing issue rather than something this patch
introduces, but can the deferred work re-arm watchdog_timer after
ionic_reset_prepare() has deleted it?

drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c:ionic_reset_prepare() {
	...
	timer_delete_sync(&ionic->watchdog_timer);
	cancel_work_sync(&lif->deferred.work);
	...
}

If ionic_lif_deferred_work() is handling a firmware-down
IONIC_DW_TYPE_LIF_RESET item at that moment, it arms the timer again after
timer_delete_sync() has returned:

drivers/net/ethernet/pensando/ionic/ionic_lif.c:ionic_lif_deferred_work() {
	...
	ionic_lif_handle_fw_down(lif);
	...
	mod_timer(&lif->ionic->watchdog_timer, jiffies + 1);
	...
}

cancel_work_sync() waits for that work, but nothing deletes the timer again,
and ionic_watchdog_cb() re-arms itself on every run.

Would this call chain then run timer_setup() on a pending timer?

ionic_reset_done()
  ionic_setup_one()
    ionic_setup()
      ionic_dev_setup()
        ionic_watchdog_init()
          timer_setup(&ionic->watchdog_timer, ionic_watchdog_cb, 0)

Can the watchdog also enqueue deferred work on ionic->wq after
ionic_dev_teardown() has destroyed it and set it to NULL?

Cancelling the deferred work before deleting the timer would close this.

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> index 8e8f7d8d174e1..90543c61c75ed 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_dev.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.c

[ ... ]

> @@ -869,8 +871,10 @@ void ionic_vf_start(struct ionic *ionic)
>  	if (!(ionic->ident.dev.capabilities & cpu_to_le64(IONIC_DEV_CAP_VF_CTRL)))
>  		return;
>  
> +	mutex_lock(&ionic->dev_cmd_lock);
>  	ionic_dev_cmd_go(&ionic->idev, &cmd);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can
ionic_vf_start() start VFs whose settings were not restored?

ionic_vf_attr_replay() ignores the return value of every
ionic_set_vf_config() call and then starts all VFs unconditionally:

drivers/net/ethernet/pensando/ionic/ionic_lif.c:ionic_vf_attr_replay() {
	...
	if (v->vlanid) {
		vfc.attr = IONIC_VF_ATTR_VLAN;
		vfc.vlanid = v->vlanid;
		ionic_set_vf_config(ionic, i, &vfc);
		vfc.vlanid = 0;
	}
	...
	ionic_vf_start(ionic);
}

If firmware rejects a MAC, VLAN, rate, spoof-check or trust setting during
reset recovery but accepts START_ALL, would the VF run with settings that
differ from the driver's cached configuration?

>  	ionic_dev_cmd_wait(ionic, ionic->cmd_timeout);

[Severity: Medium]
This isn't a bug introduced by this patch, but should ionic_vf_start()
propagate the result of ionic_dev_cmd_wait() for the START_ALL command?

The return value is discarded here, and ionic_vf_attr_replay() also returns
void:

ionic_restart_lif()
  ionic_vf_attr_replay()
    ionic_vf_start()
      ionic_dev_cmd_wait()    <-- result ignored

If firmware rejects START_ALL or the command times out during recovery, can
ionic_restart_lif() still clear IONIC_LIF_F_FW_RESET, reattach the netdev
and return success while the VFs stay stopped?

> +	mutex_unlock(&ionic->dev_cmd_lock);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-b4-pr60-v4-0-63aac19e6326%40amd.com
