Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370974;
	b=THE2Hp4RUxDrSPLbUmp4RK7ekTFEfJVUG4QPMIwcozPYacXMr/NxDA1K99y2JKYOYlNr
	 35zx2kYrkTaGchRbVIe943UhGLbijoWzZeGipSGNAQKi3ksWbiylOKldpvj1gBpcttTaf
	 QtTqAa5AGuy5FDxiMhCo/Q5/1XoJd+u1oI+jXMFJMINboWQFk9B4H0ifCRjQiu1rtVaZb
	 vIsYHrTGiG6+TNw1LA9BtghgdhjFGZm82Vf4Z4Qf1TZgXYQeTBNYwTPKQ5TMjovA14dDU
	 TBUypfNZF+VuQwDvmwijaNwPXqftx1RqHlASormgeB4xrkXZYJr5USmg0rQq29B9thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370974;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JmySyP0tMyYQBhv5WKMnMq+JFJZzQ1kGBDIIEuMu918=;
	b=W/Y9mbdE+zPzKsFeHaZNG8BdTaNT8tnu3HI5f8obyDdcuF+C35hSBOJTyP4ftXNSHtfD
	 Sd0hce1CWPqi3e6w5eala87aaqMVUGuX15gZjKRuVAWkhjZ+AK0ufFl4g4gDsMY7XXObk
	 5FEdB4VApIr4n9Dz/QmLzw99UmyfxBgf9EGqDzby4f5oOxgMkxyDma56rXauVT/sJi4vm
	 c7wM6Dh/goT05Sy9dM+QyggXASBJI5CiNnjKQQ7Gunx7zEmqJLBrVVOyK29+mJZrFFQ4W
	 H16CAP6h/JA/PzkMSCQyHMrOoJqFb8cgLvWIAjEa/NncsLVdur9sinY0GNZJAh2mqmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEsat+SJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1733A606A326;
	Sun, 27 Dec 2026 11:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEsat+SJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0934F1F000DE;
	Sun, 27 Dec 2026 11:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370973;
	bh=JmySyP0tMyYQBhv5WKMnMq+JFJZzQ1kGBDIIEuMu918=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aEsat+SJ6YAUHJ54N2rbl/6+BiWAzt7KMZXXb+OW/feH6gx2dI6KWWSTwaLZ2+Sfd
	 2UI3Dlc8jrcwqNUb8r1RFEyYkuryGMN/hZksozAddwLu3jg0OdJPygmMARtE087L9a
	 f7LFvI0WAH08majnCLz7IsX/6l7viUdfIkxwM6Jknt5fVeIY/YhwUDkncYrCsOb447
	 7ZLv/zFXXqn3GwnuoQcdSZzIvRu+3tmDm3rZAwgjwC3v0pNWkYX66esWnXPJvMwt9O
	 uvXtfticAkt3sW0bVEi1nyhOi4V+/QWjRG96ZxfZT+ze6tAUvcYFUU5505vzsILpjE
	 YQVeqNN7HJODA==
Subject:
 Re: [PATCH net v4 4/4] ionic: fix ethtool coalesce updates racing a reset
From: netdev-bot+sashiko@kernel.org
To: nikhil.rao@amd.com
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, eric.joyner@amd.com,
 abhijit.gangurde@amd.com, allen.hubbe@amd.com, leitao@debian.org
Date: Sun, 27 Dec 2026 11:29:32 +0000
Message-ID: <179837097258.179043.37546135181604377@kernel.org>
In-Reply-To: <20261223-b4-pr60-v4-4-63aac19e6326@amd.com>
References: <20261223-b4-pr60-v4-4-63aac19e6326@amd.com>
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

Critical: 0 · High: 1 (2) · Medium: 0 (3) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new FW_RESET re-check in ionic_set_coalesce() does not
  reject updates in every reset, because FW_RESET can be clear for a…
- [Low] The commit message says the race was not reproduced because
  "there is no call between the LIF_F_UP test and the register write…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the window it
  closes in ionic_set_coalesce() is still open in the other queue_lock…
- [High] This problem wasn't introduced by this patch, but
  ionic_qcq_disable() calls cancel_work_sync(&qcq->dim.work) before it…
- [Medium] This problem wasn't introduced by this patch, but in shared-
  interrupt mode ionic_set_coalesce() stores a mismatched Tx pair.
- [Medium] This problem wasn't introduced by this patch, but
  ionic_set_coalesce() saves the new settings and returns 0 while…
- [Medium] This problem wasn't introduced by this patch, but turning
  adaptive coalescing off with ethtool -C does not stop DIM work that is…
- [Low] This problem wasn't introduced by this patch, but
  ionic_set_coalesce() passes user-supplied u32 rx_coalesce_usecs and…

--

ionic: fix ethtool coalesce updates racing a reset

This commit makes ionic_set_coalesce() hold queue_lock for the whole update
and return -EBUSY while IONIC_LIF_F_FW_RESET is set. The aim is to keep
ethtool -C from writing interrupt registers of freed queues or an unmapped
BAR, and from using a half-rewritten device identity, during a PCI or
firmware reset.

> Found by an AI code review of this series and confirmed by reading the
> code. Not reproduced, as there is no call between the LIF_F_UP test and
> the register write where a test module could hold the update. Tested on

[Severity: Low]
Is the statement about there being no call accurate on x86?

The register write in ionic_set_coalesce() goes through the inline
ionic_intr_coal_init() in ionic_regs.h:

    iowrite32(coal, &intr_ctrl[intr_idx].coal_init);

x86 selects GENERIC_IOMAP, so iowrite32() is an ordinary out-of-line
function in lib/iomap.c. A kprobe on iowrite32() entry, filtered to the
ethtool task, would hold the update after the LIF_F_UP test and before the
store.

Could the race be reproduced that way, or the explanation be corrected?

> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> index 2e14343df52b3..aaefa72708bb6 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> @@ -634,12 +634,24 @@ static int ionic_set_coalesce(struct net_device *netdev,
>  	u32 rx_coal, rx_dim;
>  	u32 tx_coal, tx_dim;
>  	unsigned int i;
> +	int err = 0;
> +
> +	if (test_bit(IONIC_LIF_F_FW_RESET, lif->state))
> +		return -EBUSY;
> +
> +	mutex_lock(&lif->queue_lock);
> +
> +	if (test_bit(IONIC_LIF_F_FW_RESET, lif->state)) {
> +		err = -EBUSY;
> +		goto out_unlock;
> +	}

[Severity: High]
Can FW_RESET be clear for a whole PCI reset, so that both of these checks
pass while the reset is in progress?

The commit message says:

    Both resets set FW_RESET before tearing the queues down and clear it
    after recovery has rebuilt them under queue_lock.

ionic_reset_prepare() in ionic_bus_pci.c sets the bit first and only then
waits for the deferred work:

    set_bit(IONIC_LIF_F_FW_RESET, lif->state);
    ionic_phc_set_regs(lif, NULL);

    timer_delete_sync(&ionic->watchdog_timer);
    cancel_work_sync(&lif->deferred.work);

If that work is running firmware recovery, ionic_lif_handle_fw_up() ->
ionic_restart_lif() ends with an unconditional clear:

    clear_bit(IONIC_LIF_F_FW_RESET, lif->state);
    ionic_link_status_check_request(lif, CAN_SLEEP);
    netif_device_attach(lif->netdev);

ionic_reset_prepare() does not set the bit again, so the teardown, the BAR
unmap and the start of ionic_reset_done() all run with FW_RESET clear.

ionic_reset_done() then calls ionic_setup_one() -> ionic_identify(), which
zeroes and refills ionic->ident without queue_lock:

    memset(ident, 0, sizeof(*ident));

An ethtool -C that passed netif_device_present() before the detach, and was
then delayed (for example in copy_from_user() on the ioctl path), could
reach the conversion at that point.

Could it then return a spurious -EIO, or pass the intr_coal_div check, get 0
from ionic_coal_usec_to_hw(), and save 1 as the coalesce value that
ionic_txrx_alloc() programs into the new queues?

The register loop looks safe in this interleaving, because the teardown
clears LIF_F_UP under queue_lock. The half-rewritten identity case from the
commit message still seems reachable, though.

Would setting FW_RESET again after cancel_work_sync(), before the teardown,
close this?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but do
the other queue_lock users need the same re-check under the lock?

These test FW_RESET only before taking queue_lock:

    ionic_set_ringparam()      ionic_ethtool.c
    ionic_set_channels()       ionic_ethtool.c
    ionic_tx_timeout_work()    ionic_lif.c

These do not test it at all:

    ionic_change_mtu()         ionic_lif.c
    ionic_xdp_config()         ionic_lif.c

If one of them blocks on queue_lock while ionic_reset_prepare() or
ionic_lif_handle_fw_down() tears the LIF down, ionic_qcqs_free() will have
set lif->txqcqs and lif->rxqcqs to NULL by the time it gets the lock.
netif_running() is still true, since the reset does not close the netdev.

Ring, channel and XDP changes would then index the NULL array in
ionic_reconfigure_queues():

    if (!lif->txqcqs[i]) {

An MTU change or Tx timeout would reach it through
ionic_start_queues_reconfig() -> ionic_txrx_init():

    err = ionic_lif_txq_init(lif, lif->txqcqs[i]);

Can this cause a NULL pointer dereference with queue_lock held, and also
with rtnl held for the ethtool, MTU and XDP callers?

The commit message cites the ring and channel changes as the model for the
early check, but does not mention that they lack the check under the lock.
Could the re-check be added to each caller, or to the shared reconfigure
helpers?

[ ... ]

> @@ -661,8 +674,10 @@ static int ionic_set_coalesce(struct net_device *netdev,
>  		tx_coal = 1;
>  
>  	if (rx_coal > IONIC_INTR_CTRL_COAL_MAX ||
> -	    tx_coal > IONIC_INTR_CTRL_COAL_MAX)
> -		return -ERANGE;
> +	    tx_coal > IONIC_INTR_CTRL_COAL_MAX) {
> +		err = -ERANGE;
> +		goto out_unlock;
> +	}

[Severity: Low]
This isn't a bug introduced by this patch, it is pre-existing, but can a
very large usecs request wrap and get past this range check in
ionic_set_coalesce()?

ionic_coal_usec_to_hw() in ionic_lif.h does the conversion in u32:

    usecs += (div / mult) >> 1;

    /* Convert from usecs to device units */
    return (usecs * mult) / div;

With mult = 1 and div = 3, a request of 0xFFFFFFFF wraps to 0 after the
rounding term is added. The result of 0 is bumped to 1 and accepted, rather
than returning -ERANGE. The driver then reports the huge usecs value while
the hardware uses an unrelated small interval.

The ethtool core does not limit the value on either the ioctl or the netlink
path. Would doing the conversion in u64, or bounding usecs first, fix this?

>  
>  	/* Save the new values */
>  	lif->rx_coalesce_usecs = coalesce->rx_coalesce_usecs;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
ionic_set_coalesce() save a mismatched Tx pair when Tx shares the Rx
interrupt? The lines just below this are:

    if (test_bit(IONIC_LIF_F_SPLIT_INTR, lif->state))
        lif->tx_coalesce_usecs = coalesce->tx_coalesce_usecs;
    else
        lif->tx_coalesce_usecs = coalesce->rx_coalesce_usecs;
    lif->tx_coalesce_hw = tx_coal;

In the non-split case tx_coalesce_usecs takes the new Rx value, while
tx_coal was converted from the old Tx value.

For example, with both values at 64, ethtool -C dev rx-usecs 10 stores
tx_coalesce_usecs = 10 and tx_coalesce_hw = the conversion of 64.

If the interrupts are later split with ethtool -L dev rx N tx N,
ionic_reconfigure_queues() in ionic_lif.c programs the Tx interrupts from
the stale lif->tx_coalesce_hw, while ethtool -c reports 10.

Should the non-split branch also set lif->tx_coalesce_hw = rx_coal?

[ ... ]

> @@ -708,7 +723,10 @@ static int ionic_set_coalesce(struct net_device *netdev,
>  		}
>  	}
>  
> -	return 0;
> +out_unlock:
> +	mutex_unlock(&lif->queue_lock);
> +
> +	return err;

[Severity: Medium]
This isn't a bug introduced by this patch, it is pre-existing, but is the
new setting lost when ionic_set_coalesce() runs with the interface up and
the link down?

The loop that ends here is guarded by:

    if (test_bit(IONIC_LIF_F_UP, lif->state)) {

With the link down, LIF_F_UP is clear while the queues and their interrupts
are still allocated. The new values are saved and 0 is returned, but
coal_init and intr.dim_coal_hw are not updated. The same state exists after
a reset, between FW_RESET being cleared and link-up.

On link-up, this path does not program either value:

    ionic_start_queues()
      ionic_txrx_enable()
        ionic_qcq_enable()

Does the hardware then keep the old coalesce timer and DIM state while
ethtool -c reports the new ones?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
DIM work that is already queued undo ethtool -C adaptive-rx off?

ionic_set_coalesce() writes the fixed coal_init value and sets
intr.dim_coal_hw to 0, now under queue_lock. ionic_dim_work() in ionic_lif.c
takes no lock and does not check the DIM flags:

    new_coal = new_coal ? new_coal : 1;

    intr = &qcq->intr;
    if (intr->dim_coal_hw != new_coal) {
        intr->dim_coal_hw = new_coal;

        ionic_intr_coal_init(lif->ionic->idev.intr_ctrl,
                             intr->index, intr->dim_coal_hw);
    }

If it runs after the update, 0 never equals new_coal, so it overwrites
coal_init with a DIM profile value and makes dim_coal_hw non-zero again.

The only enable test in ionic_dim_update() in ionic_txrx.c is:

    if (!qcq->intr.dim_coal_hw)
        return;

Would DIM then keep running and override the fixed setting, while ethtool -c
reports adaptive mode off?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
ionic_dim_work() run after its qcq has been freed?

ionic_qcq_disable() in ionic_lif.c cancels dim.work while the interrupt is
still unmasked and NAPI is still enabled:

    cancel_work_sync(&qcq->dim.work);
    ionic_intr_mask(idev->intr_ctrl, qcq->intr.index,
                    IONIC_INTR_MASK_SET);
    synchronize_irq(qcq->intr.vector);
    irq_set_affinity_notifier(qcq->intr.vector, NULL);
    irq_set_affinity_hint(qcq->intr.vector, NULL);
    napi_disable(&qcq->napi);

A poll that completes after the cancel can queue the work again:

    ionic_rx_napi()
      ionic_dim_update()
        net_dim()
          schedule_work(&dim->work)

This is the only place in the driver that cancels dim.work. If the queues
are then freed by a reset, ionic_stop() or a CMB reconfiguration, does the
late ionic_dim_work() use the freed qcq?

During a PCI reset, ionic_clear_pci() also sets idev.intr_ctrl to NULL and
unmaps the BARs. Can the late work then write the coalesce register through
a NULL or unmapped pointer?

It looks like dim.work needs to be cancelled once NAPI is fully quiesced.
napi_disable() alone may not be enough, because ionic_dim_update() is called
after napi_complete_done() has released the NAPI:

    if (work_done < budget && napi_complete_done(napi, work_done)) {
        ionic_dim_update(qcq, IONIC_LIF_F_RX_DIM_INTR);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-b4-pr60-v4-0-63aac19e6326%40amd.com
