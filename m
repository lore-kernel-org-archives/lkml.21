Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078179;
	b=p81Ah0Hc+2sGsq209KE/+z/+MJEy3n6U2+0jJdIqMRmDIyDW03yL5VHLcnybXrkUqsVF
	 y4qONgtOcsVVzgELaEtfNB+/cBUQRBO0zJ3dPa151SWAHU+jpi3KHdQipBsVm7mmGhvDF
	 98e261ZgzzkhvM/K43EeAv738KyPK1YfOY1DBmnvc5hzZat3CMNr13tznNU/aRcG4RJDM
	 UjtFbuCD3J/VbRR63su72JJ24YiJF6FRnm9OKg8W98XtqI56A2aqrOtIqQmtWkV8rT5LE
	 0E4NQ1NV7vqcTYdM5tdOE4Fv1JQH42H9xWjCs8T+PM/XJImmZNwBPnNxgeRxDh00Nrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078179;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DVvWOaNnBt1g2ZYLXo4AgkOXWI3kLXrv//ywGqtKC4w=;
	b=Cml4k3l+2mWs1gb0ieqe8Y5+TslcnC5AbFMAI0Hl0uzOViwhl/8XSEtAWgiwvSftfGfU
	 GYCdIZksFbXgqVsG+cNzyNVRoe2X4DwfzDObBIEr8r+MxC66QfTZvVzdt51WG6KLDICMU
	 LxWQcewM3/gBT9EWSu/+O8GGuHUuzFcq5TVAXg+zWWa/tnH6uoEuUgWOJROaaiv7FisGD
	 HxXjGzhYSJiUvz61Z+ZV1InzejjuXDxGTNnC4KAlT4kaaYILMP9Qz8amWtzhxcucwGkM3
	 /3BbSgX4U+yTR6E2ibbopMQVbQIqQjPed/uhH7UDSlqD2LyrJU9G2phSZtq8hn6RkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gl/Fa8/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E833606A325;
	Sat, 12 Dec 2026 12:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl/Fa8/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6721F00936;
	Sat, 12 Dec 2026 12:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078179;
	bh=DVvWOaNnBt1g2ZYLXo4AgkOXWI3kLXrv//ywGqtKC4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gl/Fa8/cF5cIte5zXemOSw5z5BOzbgOiCpfUpcIAuyEsIKt54XODPaN5Qz70SZTu2
	 qZd81O1a6csQq6k6loZZLonZ61a0V7wpfxkpbycksABzmojUxj2RgBEXyPG5BhU2te
	 P0GSCEZbZ8sAhAyO57+DJ1eRr4LzVigSilBv8JwvnXbxMD2Ww3IQquv7qmb9WcWABk
	 0aTb5vvewL5rtLEeTvgMJDZhokFycQRPdapCbTeD0i3WLZ6Ah16AA6o6aJ3F8dAL6u
	 UsPyWFFbTpfK4qd/LsCrHeVLrrJ0lRXoOqbYFOgmDxDxfYBcbyOUy3KcLdchAo/VtH
	 SjR+AOWs/1h1g==
Subject: Re: [PATCH net-next v7 2/3] net: ti: icssm-prueth: Add priority based
 RX IRQ handlers
From: netdev-bot+sashiko@kernel.org
To: saivarun@couthit.com
Cc: danishanwar@ti.com, parvathi@couthit.com, rogerq@kernel.org,
 pmohan@couthit.com, vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 afd@ti.com, basharath@couthit.com, arnd@arndb.de, haokexin@gmail.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pratheesh@ti.com, vigneshr@ti.com,
 praneeth@ti.com, srk@ti.com, j-rameshbabu@ti.com, m-malladi@ti.com,
 rogerq@ti.com, krishna@couthit.com, mohan@couthit.com
Date: Sat, 12 Dec 2026 12:22:56 +0000
Message-ID: <179707817697.3148.11089839998313834196@kernel.org>
In-Reply-To: <20261208114839.115963-3-saivarun@couthit.com>
References: <20261208114839.115963-3-saivarun@couthit.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] fw_offsets_v1_0 sets iep_wrap = NSEC_PER_SEC, and its comment
  says the 32-bit IEP counter on AM335x/AM437x resets every second.
- [Medium] The shared HPQ/LPQ NAPI reads
  'READ_ONCE(prueth->emac_configured) & BIT(emac_p->port_id)' without…
- [Medium] net: ti: icssm-prueth: shared NAPIs on MII0 outlive MII0 stop
  and unregister
- [Medium] net: ti: icssm-prueth: SKB alloc failure strands RX frames in
  common NAPI
- [Low] This patch also fixes a TX-quiesce race that already existed, but
  the commit message presents the change as something the new feature…

Pre-existing issues:
- [High] If icssm_prueth_change_mode() fails part way through, the later
  teardown is unbalanced, and this patch extends that to the new shared…

--

net: ti: icssm-prueth: Add priority based RX IRQ handlers

In switch, HSR and PRP modes, this commit replaces the per-port RX
interrupts with shared high and low priority NAPI instances and IRQs. The
shared path compares the per-frame IEP arrival timestamps from both PRU
ports so frames reach the stack in wire-arrival order. It also converts
the emac stats to atomic64_t, adds a firmware revision field for the IEP
wrap value, and reorders ndo_stop() so TX is quiesced before teardown.

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.c b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> index 04a59d8fa45b3..e2a57bbd1fdd5 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> @@ -44,6 +44,21 @@
>  #define NETIF_PRUETH_LRE_OFFLOAD_FEATURES       (NETIF_F_HW_HSR_FWD | \
>  						 NETIF_F_HW_HSR_TAG_RM)
>  
> +/* ICSSM (v2.1) - supports 64-bit IEP counter.
> + * Firmware stores packet timestamps using lower 32 bits
> + * which wraps at 0xffffffff.
> + */
> +static const struct prueth_fw_offsets fw_offsets_v2_1 = {
> +	.iep_wrap = 0xffffffff,
> +};
> +
> +/* ICSSM (v1.0) - supports 32-bit IEP counter, which resets the
> + * counter every one second (nanosecond resolution).
> + */
> +static const struct prueth_fw_offsets fw_offsets_v1_0 = {
> +	.iep_wrap = NSEC_PER_SEC,
> +};

[Severity: Medium]
Does anything in the driver actually make the v1.0 IEP counter reset every
second?

ICSSM calls icss_iep_init(prueth->iep, NULL, NULL, 0). For
am335x_icss_iep_plat_data (flags = 0, used for both am3356 and am4376),
cycle_time_ns == 0 means icss_iep_init() ends up here:

drivers/net/ethernet/ti/icssg/icss_iep.c:icss_iep_init() {
    ...
	if (cycle_time_ns)
		icss_iep_enable_shadow_mode(iep);
	else
		icss_iep_enable(iep);
	icss_iep_settime(iep, ktime_get_real_ns());
    ...
}

icss_iep_enable() only sets CNT_ENABLE. Only
icss_iep_enable_shadow_mode() sets IEP_CMP_CFG_CMP0_RST_CNT_EN and loads
CMP0. icss_iep_settime() also seeds the counter with the low 32 bits of
wall time, which can be well above 1e9.

Unless the v1.0 PRU firmware programs CMP0 itself, the counter would
free-run and wrap at 2^32 ns, about 4.29 s. Wouldn't the comparison in
icssm_prueth_common_emac_rx_packets() then use the wrong threshold?

	if (pkt_ts > pkt_ts_o)
		port = (pkt_ts - pkt_ts_o) > (iep_wrap / 2) ?
			0 : 1;

With iep_wrap / 2 = 0.5 s, two pending frames whose real arrival gap is
between 0.5 s and about 3.8 s would be treated as wrapped, and the later
frame would be delivered first.

If the firmware does set up the 1 s reset, could the comment say so?

[ ... ]

> @@ -1120,17 +1158,41 @@ static int icssm_emac_ndo_stop(struct net_device *ndev)
>  {
>  	struct prueth_emac *emac = netdev_priv(ndev);
>  	struct prueth *prueth = emac->prueth;
> +	unsigned long flags;
>  
> -	prueth->emac_configured &= ~BIT(emac->port_id);
> +	/* Mark the port as down. Queue wakeups check this bit under
> +	 * emac->lock, so no wakeup can happen after this point.
> +	 */
> +	spin_lock_irqsave(&emac->lock, flags);
> +	WRITE_ONCE(prueth->emac_configured,
> +		   prueth->emac_configured & ~BIT(emac->port_id));
> +	spin_unlock_irqrestore(&emac->lock, flags);
>  
>  	/* disable the mac port */
>  	icssm_prueth_port_enable(emac, false);
>  
> +	/* Stop TX first. netif_tx_disable() also waits for an xmit that is
> +	 * already running. Then cancel any tx_hrtimer that xmit may have
> +	 * armed.
> +	 */
> +	netif_tx_disable(ndev);
> +	hrtimer_cancel(&emac->tx_hrtimer);

[Severity: Low]
This isn't a bug, but this reordering seems to also fix a race that was
already there before this patch.

Before, icssm_emac_ndo_stop() ran phy_stop() -> napi_disable() ->
hrtimer_cancel(). icssm_emac_tx_timer_callback() woke the queue whenever
it was stopped, without checking any state.

icssm_prueth_change_mode() calls ndo_stop() and ndo_open() directly while
netif_running() stays true. A tx_hrtimer armed earlier by the -ENOBUFS
xmit path could fire before hrtimer_cancel() and wake the queue:

icssm_prueth_change_mode()
  icssm_emac_ndo_stop()
    phy_stop()
                          icssm_emac_tx_timer_callback()
                            netif_wake_queue()
                          icssm_emac_ndo_start_xmit()
    hrtimer_cancel()

TX could then write into OCMC and the shared RAM queue descriptors while
the PRUs are halted and icssm_prueth_hostinit() re-initialises them. The
existing EMAC <-> switch transition is already exposed to this.

Could this part be split out as a separate fix with a Fixes: tag, so it
can go to net and stable? As it stands, it is bundled into a feature patch.

>  
>  	/* stop PHY */
>  	phy_stop(emac->phydev);
>  
> -	napi_disable(&emac->napi);
> -	hrtimer_cancel(&emac->tx_hrtimer);
> +	if (PRUETH_IS_EMAC(prueth)) {
> +		napi_disable(&emac->napi);
> +		free_irq(emac->rx_irq, ndev);
> +	} else {
> +		if (!prueth->emac_configured &&
> +		    (PRUETH_IS_SWITCH(prueth) || prueth_is_lre(prueth))) {
> +			napi_disable(&prueth->napi_lpq);
> +			napi_disable(&prueth->napi_hpq);
> +		}
> +		/* Free IRQs on last port before halting PRU */
> +		icssm_prueth_common_free_irqs(emac);
> +	}

[Severity: Medium]
Are the shared NAPI instances attached to the right net_device here?

napi_hpq and napi_lpq service the host queues of both PRU ports.
netif_napi_add() puts them on the MII0 ndev only, though. If MII0 is
stopped while MII1 stays up, icssm_emac_ndo_stop() sees
emac_configured still non-zero. It then leaves both NAPIs enabled on a
netdev that the core now considers closed. __dev_close_many() expects
the driver to have disabled its NAPIs by that point.

This shows up even in normal use. netdev_nl_napi_fill_one() and
netdev_nl_napi_dump_one() skip NAPIs whose dev is not up. As a result,
NETDEV_CMD_NAPI_GET hides the two instances that actually carry MII1
traffic. The threaded, gro_flush_timeout and napi_defer_hard_irqs knobs
on MII1 only touch the idle emac->napi. The same knobs on the down MII0
control the live path.

The removal path is worse. icssm_prueth_remove() unregisters MII0
before MII1. Only MII1's ndo_stop() reaches napi_disable() and
napi_hash_del().

The ndev does not set netns_immutable. Unlinking MII0 alone from the
bridge or HSR master keeps Switch/HSR/PRP mode, because br_members or
hsr_members is still non-zero. So MII0 can be moved into another netns
while the shared NAPIs stay live.

If that netns is being torn down during remove, netdev_run_todo() for
MII0 calls net_unreg_done(). cleanup_net() can then go on to free
net->mib.net_statistics in ipv4_mib_exit_net(). At that point napi_hpq
and napi_lpq are still hashed with napi->dev == MII0.

A busy poller can find them through napi_by_id(), for example via an
io_uring registered NAPI ID. It can then run __napi_busy_loop() and do

	__NET_ADD_STATS(dev_net(napi->dev),
			LINUX_MIB_BUSYPOLLRXPACKETS, work);

into the freed per-CPU memory. Setting this up needs root, but it is
still a use-after-free write.

Would it be cleaner to host the shared NAPIs on a dummy netdev from
alloc_netdev_dummy()? Some drivers with NAPIs shared between ports do
that. Or is there a reason these have to sit on MII0?

[Severity: High]
This is a pre-existing issue, but this patch extends it to the new shared
NAPI and IRQ resources.

Can this teardown run when the shared NAPIs were never enabled, or were
already disabled?

icssm_prueth_change_mode() returns on the first ndo_open() failure. It
does not roll back or reopen the remaining ports, so the core still sees
every port as netif_running:

	ret = ndev->netdev_ops->ndo_open(ndev);
	if (ret < 0) {
		netdev_err(ndev, "failed to start: %d", ret);
		return ret;
	}

For example, bridge linking switches to SWITCH mode and
icssm_prueth_sw_boot_prus() fails, e.g. because the switch firmware is
missing. ndo_open() then fails before napi_enable() of napi_hpq and
napi_lpq, and emac_configured stays 0.

The other case is icssm_prueth_common_request_irqs() failing. Its error
path has already disabled both NAPIs:

free_napi_hpq_lpq:
	napi_disable(&prueth->napi_lpq);
	napi_disable(&prueth->napi_hpq);

A later 'ip link set ethX down' goes dev_close() -> icssm_emac_ndo_stop().
With emac_configured == 0 and eth_type == SWITCH, it calls napi_disable()
on a NAPI that is already disabled. napi_disable_locked() would then spin
forever with RTNL held:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

Even without the hang, icssm_prueth_common_free_irqs() would call
free_irq() on rx_lpq_irq and rx_hpq_irq, which were never requested.

The old code had the same unbalanced pattern for emac->napi and
emac->rx_irq. Should ndo_stop() track whether the shared NAPIs and IRQs
were actually set up before it tears them down?

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
> new file mode 100644
> index 0000000000000..aa870a23892f8
> --- /dev/null
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
> @@ -0,0 +1,316 @@

[ ... ]

> +		} else if (!(READ_ONCE(prueth->emac_configured) &
> +			     BIT(emac_p->port_id))) {
> +			/* The port is down or being stopped, but the shared
> +			 * NAPI is still running for the other port. Frames that
> +			 * firmware queued before it saw the port go down may
> +			 * still be pending. Drop them, so they are not
> +			 * delivered to a down netdev or left stale until the
> +			 * port is opened again.
> +			 */
> +			update_rd_ptr = *bd_wr_ptr_p;
> +		} else {
> +			update_rd_ptr = *bd_rd_ptr_p;
> +			ret = icssm_emac_rx_packet(emac_p, &update_rd_ptr,
> +						   pkt_info_p, rxqueue_p);

[Severity: Medium]
What happens to the pending frames when netdev_alloc_skb_ip_align()
fails here?

icssm_emac_rx_packet() returns -ENOMEM. Then
icssm_prueth_common_emac_rx_packets() returns used without writing
queue_desc->rd_ptr or queue_desc_o->rd_ptr. Because used is below
quota, icssm_prueth_common_napi_poll_hpq() and
icssm_prueth_common_napi_poll_lpq() call napi_complete_done() and
enable_irq(). They behave as if both queues had been drained.

The PRUSS INTC uses handle_level_irq(). pruss_intc_irq_ack() has
already cleared the system event through PRU_INTC_SICR before
icssm_prueth_common_emac_rx_hardirq() ran. Re-enabling the IRQ does
not raise it again for frames that are already in the queue.

The failed frame then waits, along with everything queued behind it on
both ports for that priority. It waits until another frame arrives and
the firmware raises a new event. On a quiet link that could take a long
time. If the ring fills in the meantime, frames are lost to overflow.

icssm_emac_rx_packets() has the same pattern. This patch adds a new
instance of it that now handles all switch, HSR and PRP traffic.

Should an allocation failure return budget, so that NAPI polls again?
Or should it drop the frame, advance the read pointer and count the
drop? Which one fits the firmware better?

[Severity: Medium]
Is this check enough to keep frames away from a port that is being
stopped?

The bit is read here without a lock. icssm_emac_ndo_stop() clears it
under emac->lock, which the RX path never takes.

When the peer port is still configured, ndo_stop() skips napi_disable()
on napi_hpq and napi_lpq. It also does not call napi_synchronize() or
synchronize_net().

A poll that saw the bit set just before it was cleared could then do
this:

CPU0 (shared NAPI poll)              CPU1
reads emac_configured, bit set
                                     icssm_emac_ndo_stop(port B)
                                       clears bit under emac->lock
                                       ...
                                       returns
icssm_emac_rx_packet(port B)
  netdev_alloc_skb_ip_align()
  netif_receive_skb()
  icssm_prueth_sw_learn_fdb()

Threaded NAPI or PREEMPT_RT widens the window, because the poll can be
preempted between the check and the delivery.

icssm_prueth_remove() has the same window. It unregisters MII0 first,
while the shared NAPIs bound to MII0 are still active for MII1.

Before this patch, ndo_stop() called napi_disable() on each port's own
emac->napi, which waited for any in-flight poll.

Should ndo_stop() synchronize with the shared NAPIs after clearing the
bit? Without that, the commit message's claim that this "keeps frames
from being delivered to a netdev that is down" does not fully hold.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208114839.115963-1-saivarun%40couthit.com
