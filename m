Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552111;
	b=Zjy6BTKi/q44lVou8MNcdgEM4P0YGvFdGLSB3WvbREN8dnC8RFAwVUnMnB2hLHZ9l9Ac
	 iS4auybTD2DphnmNXho2oSQXK/AFq2sAWKF8VPqBQTZbc85jEOc/UIpjESR5RUu1Wra/7
	 OsVBibARQFqBDQUmxzb/AODzieW46wi3kkfAHHivvMvsKuRLCmkbnJzseBcV3DoaopLn4
	 Xe3mx5FDyseg9Zp/LD2rn/IKSWcVA9nAdSQyqrnNfi1zoiGMKwJJEh63urRGBf6bq8SjF
	 UfCc3pEnrW8ZI1h26Eqe2d+8+cNFwb/sCRGIrMS0BRlWAED/VNXE3EF+1Zi74Si59gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552111;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qvwghF1/K8jaj73dL3qyb89U3xNIV68tpb4du0dPgWg=;
	b=pF4QDm4a6xJPIMvGELlmMxg33rntY5tv8aFU+Nn1m991h6i05i/u/2o8aVZkqfYOx8IK
	 c83GZ1j3jpCtrV53Z3Vca3ive+Wep9v+bvPAPYU2Ysiu1ZMcWqYEK8tV11D1ChGJ8Q4qN
	 EPLJSBHeLewuQMtcmGNz0OLR83ZL7nbkyA2JGaQrsn4na9nU8NW0KNhqka99J1hVim3aI
	 Rz7mQT4JjrDrPf0SOKyuX4O/4+wGflIWeuckQnqbB5MJXx5k//ENOx5HAXoKDUmP0ifAI
	 CUZ1S5QiVdKESnJraw0AEbWfMlxeYX1ni2SS9s2cg+VBGTDO3hOTiKhJMAMcXaY+qMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3Z6wsVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F69606A323;
	Fri, 18 Dec 2026 00:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3Z6wsVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723901F000D9;
	Fri, 18 Dec 2026 00:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552111;
	bh=qvwghF1/K8jaj73dL3qyb89U3xNIV68tpb4du0dPgWg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e3Z6wsVtpgJ33g+sVTH7oC5e0a49xh4EflSq76ShNLaj3J4l1URTXeWHW1KcQSK+H
	 RjtC3CCX57N9EXoWd5C4aJvAUTqTjKcnOP7ktkbxaB75UMV+pa3JUaePPPUZeh3wHr
	 Cb5a18z/hlSyZ77CoJi1y3Yq5nAjp9ndffZrLg/Ty2jnPGNg8Hmfn7M4hVh4vbsCSi
	 jRgkJBiiDJEV2bg3HuxvwItVDUbSnS+djlkzDqTh+JEQyrOUrfjwkdGC/MK9g3b2r0
	 kpb9kC3gO1GEXpn3mFh8jhVhHJUBv88y9LwmGNhDmbdxg9qML4rqd1MV2FbZQcP6w+
	 R347LLweDFs3A==
Subject: Re: [PATCH net-next 1/6] netxen_nic: use RX-only NAPI poll for
 secondary MSI-X rings
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Fri, 18 Dec 2026 00:01:49 +0000
Message-ID: <179755210997.3147.12802674556678912179@kernel.org>
In-Reply-To: <20261215085913.21936-2-GermanAizek@yandex.ru>
References: <20261215085913.21936-2-GermanAizek@yandex.ru>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, netxen_napi_add()
  (drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c) registers…
- [Medium] Even on P3, the patch infers from nx_fw_cmd_create_tx_ctx()
  setting `prq->msi_index = 0` that TX completions arrive on…
- [Medium] netxen_nic: unchecked napi_complete_done() return in
  netxen_nic_rx_poll()
- [Low] The commit message's evidence does not support this patch on its
  own.

--

netxen_nic: use RX-only NAPI poll for secondary MSI-X rings

This patch adds netxen_nic_rx_poll(), which processes only the receive
status ring. netxen_napi_add() now registers it for sds_rings[1..].
sds_rings[0] keeps netxen_nic_poll(), which is now the only context that
calls netxen_process_cmd_ring() to reclaim TX buffers.

> nx_fw_cmd_create_tx_ctx() always binds TX completion interrupts to
> msi_index 0 (sds_rings[0]). Registering netxen_nic_poll() on every
> RSS status ring caused secondary CPUs to contend on tx_clean_lock and
> bounce tx_ring cache lines on every RX interrupt.

[ ... ]

>   Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
>   ------------------------------ -------------------- --------------------
>   ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
>   ping mdev                      0.068 ms             0.040 ms
>   iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
>   iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)
>
> Back-to-back 6s single-stream comparison in the same router window:
>   Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
>   Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

[Severity: Low]
Do these numbers measure this patch by itself? The table is labelled
"After (Patches 1-5)". The same table and back-to-back comparison also
appear word for word in the next patch of the series ("netxen_nic:
allocate ring structures and buffer arrays on device NUMA node").

The Stock line gives RX1 (389 Mbps), but the Patched line has no RX1
figure. RX polling is the path this patch changes.

The 4-stream TX run goes from 318 to 485 retransmits, and the message
doesn't mention it.

The message also doesn't mention a behaviour change. Secondary rings no
longer run this part of netxen_nic_poll():

	if (!tx_complete)
		work_done = budget;

That code kept their NAPI instances polling with interrupts masked while
TX work was outstanding. TX reclaim latency now depends on ring 0 alone.

A small wording point: netxen_process_cmd_ring() takes tx_clean_lock with
spin_trylock_bh(), so secondary CPUs never wait on it. "Bounce" is
accurate, but "contend" is a bit loose.

Could the commit message describe the polling change and give numbers
for this patch alone?

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
> index cffa93a98c332..4d1c3c1a8891c 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c

[ ... ]

> @@ -172,7 +173,9 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
>  
>  	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
>  		sds_ring = &recv_ctx->sds_rings[ring];
> -		netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
> +		/* TX completions are bound to msi_index 0 (sds_rings[0]). */
> +		netif_napi_add(netdev, &sds_ring->napi,
> +			       ring == 0 ? netxen_nic_poll : netxen_nic_rx_poll);
>  	}

[Severity: Medium]
Does this binding hold on P2 adapters? nx_fw_cmd_create_tx_ctx() is only
called for non-P2 chips:

netxen_alloc_hw_resources() {
    ...
	if (!NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
		...
		err = nx_fw_cmd_create_tx_ctx(adapter);
		...
	} else {
		err = netxen_init_old_ctx(adapter);
    ...
}

On the TX side, netxen_init_old_ctx() programs only cmd_ring_addr and
cmd_ring_size. It sets msi_index only for the status rings:

	hwctx->sts_rings[ring].msi_index = cpu_to_le16(ring);

I couldn't find anything on this path that binds TX completions to
vector 0.

P2 adapters can still end up with several SDS rings.
netxen_check_options() enables RSS on P2 SB31 boards with flashed
firmware >= 3.4.336:

	case NETXEN_BRDTYPE_P2_SB31_10G:
	case NETXEN_BRDTYPE_P2_SB31_10G_CX4:
		adapter->msix_supported = !!use_msi_x;
		adapter->rss_supported = !!use_msi_x;

netxen_setup_msi_interrupts() then sets max_sds_rings = num_msix.

netxen_nic_poll() is the only caller of netxen_process_cmd_ring(). That
function is the only code that frees completed TX skbs. It is also the
only code that wakes the queue after netxen_nic_xmit_frame() stops it at
TX_STOP_THRESH:

	if (netif_queue_stopped(netdev) && netif_carrier_ok(netdev))
		if (netxen_tx_avail(tx_ring) > TX_STOP_THRESH)
			netif_wake_queue(netdev);

TX completions might arrive on another vector. A vector-0 TX interrupt
might also be missed; the comment in netxen_process_cmd_ring() says the
host could miss an interrupt. In either case, TX reclaim now happens only
when RX traffic lands on ring 0.

If RSS steers a flow's ACKs to rings 1..N, can the TX ring fill up? The
queue would then stay stopped until netxen_tx_timeout() and
netxen_tx_timeout_task() reset the adapter.

Before this patch every ring reaped TX, whichever vector the firmware
used. The testing covered only an NX3031 (P3). Should the RX-only poll be
limited to adapters where the TX completion vector is known?

[ ... ]

> @@ -2360,6 +2363,24 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
>  	return work_done;
>  }
>  
> +static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct nx_host_sds_ring *sds_ring =
> +		container_of(napi, struct nx_host_sds_ring, napi);
> +	struct netxen_adapter *adapter = sds_ring->adapter;
> +	int work_done;
> +
> +	work_done = netxen_process_rcv_ring(sds_ring, budget);

[Severity: Medium]
On P3, is msi_index = 0 in the TX context enough to decide which SDS
vector carries TX completions? nx_fw_cmd_create_tx_ctx() also requests
shared interrupt CRB mode:

	prq->host_int_crb_mode =
		cpu_to_le32(NX_HOST_INT_CRB_MODE_SHARED);

	prq->interrupt_ctl = 0;
	prq->msi_index = 0;

In shared mode, TX completions share one SDS ring's interrupt. Which ring
that is comes from a TX/RX SDS binding, and nx_fw_cmd_create_rx_ctx()
never programs one.

The qlcnic driver uses the same firmware command family, with the same
shared mode and TX msi_index = 0. It binds TX to the last SDS ring in
qlcnic_82xx_fw_cmd_create_rx_ctx():

	prq->txrx_sds_binding = nsds_rings - 1;

qlcnic_82xx_napi_add() then attaches the TX-reaping qlcnic_poll() to that
ring only:

	if (ring == (adapter->drv_sds_rings - 1))
		netif_napi_add(netdev, &sds_ring->napi,
			       qlcnic_poll);
	else
		netif_napi_add(netdev, &sds_ring->napi,
			       qlcnic_rx_poll);

So netxen relies on the NX3031 firmware's default TX-to-SDS mapping. If
that default is not ring 0, netxen_nic_rx_poll() never drains the cmd
ring. TX reclaim and netif_wake_queue() would then happen only when RX
traffic hits ring 0, and the queue can stall until the TX watchdog resets
the adapter.

Multi-stream iperf runs probably put some RX traffic on ring 0, so they
might not catch this. Is the vector-0 default documented for this
firmware?

[ ... ]

> @@ -2359,6 +2362,24 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
>  	return work_done;
>  }
>  
> +static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct nx_host_sds_ring *sds_ring =
> +		container_of(napi, struct nx_host_sds_ring, napi);
> +	struct netxen_adapter *adapter = sds_ring->adapter;
> +	int work_done;
> +
> +	work_done = netxen_process_rcv_ring(sds_ring, budget);
> +
> +	if (work_done < budget) {
> +		napi_complete_done(&sds_ring->napi, work_done);
> +		if (test_bit(__NX_DEV_UP, &adapter->state))
> +			netxen_nic_enable_int(sds_ring);
> +	}
> +
> +	return work_done;
> +}
> +
>  static int
>  nx_incr_dev_ref_cnt(struct netxen_adapter *adapter)
>  {

[Severity: Medium]
Should netxen_nic_rx_poll() check the return value of
napi_complete_done() before rearming the ring interrupt?

napi_complete_done() returns false when the core wants the device to
keep its interrupt masked. That happens in three cases. Busy polling
(NAPIF_STATE_IN_BUSY_POLL) or netpoll (NAPIF_STATE_NPSVC) may own the
instance. napi_defer_hard_irqs may be set with a non-zero
gro_flush_timeout, so the core armed its hrtimer instead. Or
NAPIF_STATE_MISSED was set and the core rescheduled the instance
itself.

In all of these cases netxen_nic_enable_int() still writes 0x1 to
sds_ring->crb_intr_mask whenever __NX_DEV_UP is set. The secondary
MSI-X vectors then raise hard interrupts while NAPI is still scheduled
or being busy-polled.

That defeats SO_BUSY_POLL interrupt suppression. It also defeats the
napi_defer_hard_irqs / gro_flush_timeout tuning on the RSS rings this
patch is trying to make cheaper. Nothing crashes, but the interrupt
load on rings 1..N is not what the user configured.

netxen_nic_poll() has the same pattern, and this was copied from it.
As far as I can see, later patches in the series don't change either
function.

Since netxen_nic_rx_poll() is new, could it use the usual form?

	if (work_done < budget &&
	    napi_complete_done(&sds_ring->napi, work_done) &&
	    test_bit(__NX_DEV_UP, &adapter->state))
		netxen_nic_enable_int(sds_ring);

The same fix for netxen_nic_poll() could go in a separate patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085913.21936-1-GermanAizek%40yandex.ru
