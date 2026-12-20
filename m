Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728026;
	b=UyrTnBR6RIKYOXK4ND6jM58DkLFq0klRzvv6EEoCxoNQi/BZkb52AD4fsbHmaSyvEtYT
	 6CBQCzd46pdcXMfRRU/p6xlC45fn9/0IX6xPkXms4OEl6eyV00hgdgMhdiiiFUc1CUutW
	 F/8CLD/gzTt9z0CYwwbiac631X3db9WO7C0fu6iEJ8hRQABDBWXNdRkfi4qNljVCvnJYe
	 XC5nzARDo2tV2TtSTtY6mBGjckhzCwga66b2hBamk/jUJqOPTnQh+sApbySEQaZNoTjwZ
	 9J4hMmD11Mt81kcTVHpNANZINz7EwbbWBnZ+e60mw/gqIatyYhcvtqqT89pM1qji39A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728026;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rV3ANPJA/Fi8y+OrWlPQ/dx3kKolUJUdOKsw6MLlBnw=;
	b=LflUtr3NZy5ZA3t+x2+luzqEnqjJyiW2e5lxqhDVwjJopf1zAYhn2Q+iBNN/wuwT3vp2
	 k/Symbq9vOfYSAtLo2UlaDmB2jiGXPsn8eXiYOocz3Gd4r0DyMDcjZWuGld6d8ol6JeAA
	 Vf/1mFABrr6GJ3YUL9xYIm6d43fpCtwASdWTWCjnR2ilvp+3dneYpaX7mDNpykodN4MPC
	 3ilVWxcky1U0sU8D5BPZse8JiZOI6Fhcv3mVkzI/UfpJ6rTMmJEwS5+ExaA9e/Fqm+N+l
	 um3PVgbNXupCqHl5hYfsFhR4vEk8TetapszDwCkFHy8YXrjUH3U1apW6I4nkluE6fGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL7zEHmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27559606A332;
	Sun, 20 Dec 2026 00:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL7zEHmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F87A1F000D9;
	Sun, 20 Dec 2026 00:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728026;
	bh=rV3ANPJA/Fi8y+OrWlPQ/dx3kKolUJUdOKsw6MLlBnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mL7zEHmFx51uZJgmqa07aBnaUVolbYlWOM90kBd393V8+OUG57oN89RGyruBEniaZ
	 tvu7C/RUDpeCm5uUmN8Gt0YH8W8aHkpql1I3PGESxKchTdf3x6ttVWUJhu9GA0JmyN
	 HuzdtMNkRkp5rVri0LZDkN+DVM7q9b0Vop8BI0AQaXXzEPx+o2ZuCdcNrcl1qNVO+M
	 ieBo6eiZHh9hKnIalKyv7KBZJAlVLqVSxcAc0goj8olYzkz1fJ5tEM0N/VBRIU2fF5
	 BMYnJAgJewgLsHDjMJvOrsiyhCIBqASP5JLupaV6sZPF+wraXgwau0+jv4G3m+bVlH
	 uR8nzKAlXHtGQ==
Subject: Re: [PATCH net-next v2 1/6] netxen_nic: use RX-only NAPI poll for
 secondary MSI-X rings
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Sun, 20 Dec 2026 00:53:44 +0000
Message-ID: <179772802497.3147.7492790717684041272@kernel.org>
In-Reply-To: <20261218032916.44339-2-GermanAizek@yandex.ru>
References: <20261218032916.44339-2-GermanAizek@yandex.ru>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netxen_napi_add() now registers netxen_nic_rx_poll() on
  sds_rings[1..N-1] of every P3 adapter, so only ring 0 reclaims TX…
- [Medium] On P3 with MSI-X and RSS, ring 0's NAPI is now the only TX
  reclaim path, which widens the missed-TX-interrupt window that…
- [Low] The patch also changes the existing netxen_nic_poll().
- [Low] Submission hygiene: the commit author is 'Herman Semenoff
  <germanaizek0@gmail.com>' but the only Signed-off-by is 'Herman…

--

netxen_nic: use RX-only NAPI poll for secondary MSI-X rings

This patch adds netxen_nic_rx_poll(), which only processes the receive
status ring, and registers it for sds_rings[1..] on non-P2 adapters. On
P3, only ring 0 then reclaims TX completions. The patch also changes
netxen_nic_poll() so the ring interrupt is re-enabled only when
napi_complete_done() returns true.

>       Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
>       Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954, RX4 626 Mbps
>
>     Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the Signed-off-by address does not match the author
address (germanaizek0@gmail.com). checkpatch reports this as
FROM_SIGN_OFF_MTCH. Could the two addresses be made to match, or a From:
line be added to the body?

The benchmark results are also labelled "Patch 1:". That ties them to
series numbering rather than to this commit.

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
> index cffa93a98c332..12507896b4730 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c

[ ... ]

> @@ -172,7 +173,11 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
>
>  	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
>  		sds_ring = &recv_ctx->sds_rings[ring];
> -		netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
> +		/* TX completions are bound to msi_index 0 on P3+. */
> +		netif_napi_add(netdev, &sds_ring->napi,
> +			       (ring == 0 ||
> +				NX_IS_REVISION_P2(adapter->ahw.revision_id)) ?
> +			       netxen_nic_poll : netxen_nic_rx_poll);

[Severity: Medium]
Has it been confirmed that TX completions always arrive on vector 0 on
P3? The commit message says:

  On P3+ adapters, nx_fw_cmd_create_tx_ctx() binds TX completion
  interrupts to msi_index 0 (sds_rings[0]).

However, nx_fw_cmd_create_tx_ctx() only requests shared CRB mode:

drivers/net/ethernet/qlogic/netxen/netxen_nic_ctx.c:nx_fw_cmd_create_tx_ctx() {
    ...
	prq->host_int_crb_mode =
		cpu_to_le32(NX_HOST_INT_CRB_MODE_SHARED);

	prq->interrupt_ctl = 0;
	prq->msi_index = 0;
    ...
}

The qlcnic driver sends the same TX context request in its non multi-TX
path. There, the binding of TX to a status ring comes from a separate RX
context field:

drivers/net/ethernet/qlogic/qlcnic/qlcnic_ctx.c:qlcnic_82xx_fw_cmd_create_rx_ctx() {
    ...
		prq->txrx_sds_binding = nsds_rings - 1;
    ...
}

qlcnic_napi_add() then puts the TX-reclaiming poll on the last ring, not
on ring 0:

			if (ring == (adapter->drv_sds_rings - 1))
				netif_napi_add(netdev, &sds_ring->napi,
					       qlcnic_poll);
			else
				netif_napi_add(netdev, &sds_ring->napi,
					       qlcnic_rx_poll);

netxen never sets an equivalent field in its RX context request. The
vector the firmware uses for TX events therefore looks like an
undocumented default.

What if that default is not vector 0, or TX completions are only
signalled together with RX status interrupts? When the RX traffic (for
example TCP ACKs) hashes to rings 1..N-1, what reclaims TX descriptors?
netxen_process_cmd_ring() is the only place that wakes the queue:

	if (netif_queue_stopped(netdev) && netif_carrier_ok(netdev))
		if (netxen_tx_avail(tx_ring) > TX_STOP_THRESH)
			netif_wake_queue(netdev);

A queue stopped in netxen_nic_xmit_frame() would then stay stopped until
netxen_tx_timeout() resets the device.

Before this patch, every ring's poll called netxen_process_cmd_ring(), so
reclaim worked whichever vector the firmware used. A passing single-stream
TX test does not settle this, since the ACK flow may simply have hashed
to ring 0.

>  	}
>
>  	return 0;
> @@ -2351,11 +2356,27 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
>  	if (!tx_complete)
>  		work_done = budget;
>
> -	if (work_done < budget) {
> -		napi_complete_done(&sds_ring->napi, work_done);
> -		if (test_bit(__NX_DEV_UP, &adapter->state))
> -			netxen_nic_enable_int(sds_ring);
> -	}
> +	if (work_done < budget &&
> +	    napi_complete_done(&sds_ring->napi, work_done) &&
> +	    test_bit(__NX_DEV_UP, &adapter->state))
> +		netxen_nic_enable_int(sds_ring);

[Severity: Low]
This isn't a bug, but this also changes netxen_nic_poll(). That poll runs
on every P2 ring and on ring 0 or single-ring P3 setups. The interrupt is
now re-enabled only when napi_complete_done() returns true.

The new behaviour is the usual NAPI pattern. However, the commit message
only mentions the napi_complete_done() check for netxen_nic_rx_poll(). It
also says "P2 adapters keep netxen_nic_poll() on all rings", which
suggests P2 is unaffected.

Could this change be described in the commit message, or split into a
separate patch?

> +
> +	return work_done;
> +}
> +
> +static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct nx_host_sds_ring *sds_ring =
> +		container_of(napi, struct nx_host_sds_ring, napi);
> +	struct netxen_adapter *adapter = sds_ring->adapter;
> +	int work_done;
> +
> +	work_done = netxen_process_rcv_ring(sds_ring, budget);
> +
> +	if (work_done < budget &&
> +	    napi_complete_done(&sds_ring->napi, work_done) &&
> +	    test_bit(__NX_DEV_UP, &adapter->state))
> +		netxen_nic_enable_int(sds_ring);

[Severity: Medium]
On multi-ring P3, ring 0 is now the only TX reclaim path. Does that widen
the missed-interrupt window that netxen_process_cmd_ring() documents?

drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c:netxen_process_cmd_ring() {
    ...
	 * There is still a possible race condition and the host could miss an
	 * interrupt. The card has to take care of this.
	 */
	hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
	done = (sw_consumer == hw_consumer);
	spin_unlock_bh(&adapter->tx_clean_lock);
    ...
}

After that last check, netxen_nic_poll() on ring 0 still runs
netxen_process_rcv_ring() and napi_complete_done() before
netxen_nic_enable_int() unmasks the vector. TX completions that arrive in
that gap are signalled while vector 0 is masked.

Before this patch, an RX poll on any RSS ring also called
netxen_process_cmd_ring() and reclaimed those late completions. Here,
netxen_nic_rx_poll() re-arms the interrupt without ever checking
tx_ring->hw_consumer.

Suppose the TX queue was stopped by netxen_nic_xmit_frame() or
netxen_send_cmd_descs(), and RX traffic is steered away from ring 0. What
reclaims the remaining descriptors and wakes the queue before the
watchdog reset? The commit message mentions higher TX reclaim latency,
but not a possible stall.

>
>  	return work_done;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032916.44339-1-GermanAizek%40yandex.ru
