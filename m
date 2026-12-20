Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728027;
	b=dG45fGI3ZBIY2BZQl+7skJtBQbeo1VcVkBHBlcOrmjMZnoa470XiWfWvE9CL5bwSD+tp
	 ZxqjZFpV5uvd44Ls91cKRrKXZP2LT2N/MeUIqf0z+1SHnjwgrO0I0Uw0qcUcKGCCSGeTz
	 an20ZTfeJlyHkINtLAsSwlyb2RPfp9ULwdChb5Shf37i5HQSPJ4xYCViLCvgYSJtzckp6
	 a0iDMxJhfiVrqwHfC8iWgzW53NfCSK5EV6rH5c31+BuMAclRX1hlbBa/lAIN9zc0cNv93
	 pFfqg5OeWxWnqLtfITsThXdN8Kdbk9PfcHhxX31TtMS2JpZvuMzMhld4I1/KZNw42ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728027;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YSw2fOjfpEPNeliMCiA19vmRmqKjuobTy06C0wfQQqs=;
	b=k7n6CbrfZ6G/kZTyiEbPoGsysIrzDCr3+BOVukzwsS4HYLR9YB5FoVZ5vxnrsmdmkhDZ
	 K92NskqrtTxMH2BMBrJl/g8ppXD3PfXIb5BM/D7P78ntpkG+q+wG5NbXVANoSBo1kWhHz
	 F0FBpjjHCKEBUQhXZp/tCF7a4oGPuHQGqt4A+sxk7ppkFyVLcFTlqMZHsWrwoD79+Gfbp
	 oa/VlL1UVdUETX1dZogmK4DRfMwa+YwJdtqHCow3sDyY09bBBIRWBbXiQto2ZX9lLyjpb
	 rx/ku6jrWl5xn/1HMO/ZKq9zwjNSxntp3s17DiyKm6Cir0e9XBOFL2pzNHIjg9LO5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkawl5G2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD8A606A683;
	Sun, 20 Dec 2026 00:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkawl5G2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976E51F000DB;
	Sun, 20 Dec 2026 00:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728027;
	bh=YSw2fOjfpEPNeliMCiA19vmRmqKjuobTy06C0wfQQqs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mkawl5G2F4wGcUn+/8Pc/2tlUIIUyIZyDe95JeFnUpQJxsDeHyJyfqfSX9cZTULAL
	 PqnI2HsxnBqlc1hN42yZz1GF7dYc7U2sOK32w8QE2jtz+e8gjY8EdtFzTrfxnzw6tI
	 KTA4RGTG6CABpCloZND0Fx8zzOBVjPPxULQv6CDbewuBh5VlaXxRrMmMvjfaRx5gp5
	 JrYpPeNmmlvLWLrvVZvS49wcG/ZidjVo7sVu8Ny8N1IkgqXfVT81VHrQsTVmfb4BMG
	 rQdExczwyntFYiF3bt6InvH2pe90MTsTGKOw0/uvB0u4ad3J7/uHoeT1V0iTfr33rT
	 bHCoaOCrdfvAw==
Subject: Re: [PATCH net-next v2 2/6] netxen_nic: allocate ring structures and
 buffer arrays on device NUMA node
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Sun, 20 Dec 2026 00:53:46 +0000
Message-ID: <179772802617.3147.3753026692809708115@kernel.org>
In-Reply-To: <20261218032916.44339-3-GermanAizek@yandex.ru>
References: <20261218032916.44339-3-GermanAizek@yandex.ru>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch bundles a real memory-safety fix into a NUMA
  placement optimisation, with no Fixes: tag and no Cc: stable.
- [Low] The commit message's own benchmark does not support its claim
  that NUMA-local placement avoids remote memory traffic.
- [Low] The commit author is 'Herman Semenoff <germanaizek0@gmail.com>',
  but the only Signed-off-by is 'Herman Semenoff…

--

netxen_nic: allocate ring structures and buffer arrays on device NUMA node

This patch moves the tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr and
sds_rings allocations onto the PCIe device's NUMA node, using
kzalloc_node(), kcalloc_node() and vzalloc_node(). It also sets
recv_ctx->rds_rings to NULL after kfree() in netxen_free_sw_resources(),
so a failed re-attach does not lead to a double free.

> Allocate tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr, and sds_rings
> on the PCIe device's local NUMA node via dev_to_node(), kzalloc_node(),
> kcalloc_node(), and vzalloc_node() so hot descriptor and skb tracking
> arrays avoid remote NUMA memory traffic on multi-socket systems.

[ ... ]

> Tested on a dual-socket Intel Xeon E5-2699 v3 (2 NUMA nodes; NIC
> 0000:81:00.0 and its MSI-X IRQs on NUMA node 1) against an OpenWrt
> 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
>   Before (Patch 1): TX1 714, RX1 621, TX4 954, RX4 626 Mbps
>   After  (Patch 2): PING avg 0.426 ms, RX1 620, RX4 613 Mbps

[Severity: Low]
Do these numbers support the claim that remote NUMA traffic is avoided?

The "After" line leaves out the TX1 and TX4 figures that the "Before"
line reports. Both RX figures went down slightly, 621 to 620 and 626 to
613 Mbps. The PING value has nothing to compare against, since the
previous patch in the series ("netxen_nic: use RX-only NAPI poll for
secondary MSI-X rings") gives no PING figure.

The "Patch 1" and "Patch 2" labels refer to positions in the series and
won't mean anything once this is in git history.

The peer is an MT7621 MIPS router on a 1GbE link. That setup is likely
limited by line rate or by the peer, so can it show NUMA effects at all?

Is the "hot descriptor ... arrays" wording accurate? The hardware
descriptor rings (desc_head for tx, rds and sds) are allocated with
dma_alloc_coherent(&pdev->dev, ...) in netxen_alloc_hw_resources() in
netxen_nic_ctx.c. This patch does not change them, so only the software
tracking arrays move.

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the Signed-off-by address does not match the
author address (germanaizek0@gmail.com). checkpatch reports this as
"From:/Signed-off-by: email address mismatch".

The other patches in the series have the same mismatch, including
"netxen_nic: use RX-only NAPI poll for secondary MSI-X rings" and
"netxen_nic: batch RX free-list removal under rds_ring lock".

Could the author and Signed-off-by addresses be made consistent when
the series is resent?

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> index 8bc4e2b69569e..a1e4472161d50 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> @@ -162,6 +162,7 @@ void netxen_free_sw_resources(struct netxen_adapter *adapter)
>  		rds_ring->rx_buf_arr = NULL;
>  	}
>  	kfree(recv_ctx->rds_rings);
> +	recv_ctx->rds_rings = NULL;
>  
>  skip_rds:
>  	if (adapter->tx_ring == NULL)

[Severity: Medium]
This change looks correct. Should it be split into its own patch for net,
with a Fixes: tag, instead of being part of a NUMA placement patch?

Without this line, the current code can reach the stale pointer from
userspace through ethtool -G:

netxen_nic_set_ringparam()
  netxen_nic_reset_context()
    netxen_nic_detach()
      netxen_free_sw_resources()    <- kfree(rds_rings), pointer left set
    netxen_nic_attach()
      netxen_alloc_sw_resources()
        vzalloc(cmd_buf_arr) or the rds_ring array allocation fails
        goto err_out                <- before recv_ctx->rds_rings is reassigned
          netxen_free_sw_resources()

The second netxen_free_sw_resources() call finds rds_rings non-NULL. It
then reads rds_rings[ring].rx_buf_arr from freed memory, passes those
values to vfree(), and calls kfree() on rds_rings a second time. The MTU
change, firmware recovery and resume paths also go through
detach/attach.

The subject line only mentions the NUMA change, so stable tooling and
backporters are unlikely to pick up this fix. git blame shows that the
rds_rings == NULL check and the kfree() without clearing came in with:

Fixes: 4ea528a15154 ("netxen: refactor netxen_recv_context struct")

The NUMA change could then go to net-next on its own.

> @@ -184,8 +185,9 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)

[ ... ]

> @@ -194,7 +196,7 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
>  	tx_ring->num_desc = adapter->num_txd;
>  	tx_ring->txq = netdev_get_tx_queue(netdev, 0);
>  
> -	cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
> +	cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
>  	if (cmd_buf_arr == NULL)
>  		goto err_out;

[ ... ]

> @@ -202,7 +204,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
>  
>  	recv_ctx = &adapter->recv_ctx;
>  
> -	rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
> +	rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
> +				GFP_KERNEL, node);
>  	if (rds_ring == NULL)
>  		goto err_out;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032916.44339-1-GermanAizek%40yandex.ru
