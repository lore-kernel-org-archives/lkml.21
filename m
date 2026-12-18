Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552112;
	b=kSYdK2+zSn3J5Hja62aNAbz6zXamQMb7JtEmfS6fEbUEXNLsyfkCU7D8Tqs0m2LiDdsw
	 E8Ald4w0uND/iTQA0aAOWJZr9PH5Jn5VvXNQgeuDuqEizn+4Q7DF00b6eLYDHrXxGmu7I
	 2Eb/6cOLnwEJ/wQH3iyCWEOWLDVA9lyiXREMqRED6BawEU1yWhnp+D94+fpIaKf4Itz09
	 IFmK91pR4xNsXpof7l/GOGHAX1B0caRGRGQiUMPR6E0xuz5sDFwIyDerby0T/5UcTJ70I
	 XVGrO/qvWgWkYipX/OW2AuuP5eC+zLsGfEonSZlbcxR9qEh/ycfErid7OXlBVmG5DdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552112;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Eb4utNPmxyN/yZy7IpZEzYZ444unlmvB9joT2d4Ajh0=;
	b=pRlrB53lsrH3ebjcEHURdsNP5zl/3z9cTB1io5m8wdZJRw9E6a961dYi1XO0pSzfC4Bw
	 oIMWvt2awFPlQeJrehwE4kB13mdCJclQVJlMlQDGCmPJ7BnIZ9BRVu3HSygV8rO1cdESD
	 h/vR1mwik3zkQ4Ut1mM477QKTOM11NPjLL8HNyHAzmtu57idd5TRM1/goe0YYmPKwnOiE
	 yKJluwy6yBjBIsT/JdXWco5DSTkko+Y4mPfDjEJFBEgiOMCi6XVoe87u/ts8BT3ua+slc
	 OJ+kceAXOcmmHqd+U3aZEf2EzeHXgLFctcL3MLWmnpFI5f3bd+hTA9eaYL0s3iSdGEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I10vNPi/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88237606A33A;
	Fri, 18 Dec 2026 00:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I10vNPi/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CF51F000DB;
	Fri, 18 Dec 2026 00:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552112;
	bh=Eb4utNPmxyN/yZy7IpZEzYZ444unlmvB9joT2d4Ajh0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I10vNPi/2D3aYrwoTa+A1JK2JHi8jYRArHaKulDu60Ea17cVLFRm2OooYhuwCqY4s
	 rTug+q8l+FruwT7wkYqJdZKQIt6K82+Z3U3tu6OsT5ezHaKq+GvuHOuMDqel7e8RGg
	 y/cpIqBA4Fw1S7yKb6bDfPhf6MqL97iSVqlAsqYH2hR25dG12UGHH0j9+QEPwgzi4G
	 CleQv8SkMzlz/uvZJuytahd7G6/Ch2JpP551PcmoSjKC3RHiNb19bR81OwRKrAd0JP
	 nvpRD/hLQ/b8wSe9v4DOMWOvICslon4cxpBTmKW/eVab9QuZF8OrdaTjkVPRBW2gIz
	 8JKdMfEnA0VGg==
Subject: Re: [PATCH net-next 2/6] netxen_nic: allocate ring structures and
 buffer arrays on device NUMA node
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Fri, 18 Dec 2026 00:01:51 +0000
Message-ID: <179755211137.3147.7082715961295611640@kernel.org>
In-Reply-To: <20261215085913.21936-3-GermanAizek@yandex.ru>
References: <20261215085913.21936-3-GermanAizek@yandex.ru>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's benchmark data does not measure this
  patch.
- [Low] The commit author is "Herman Semenoff <germanaizek0@gmail.com>",
  but the only Signed-off-by is "Herman Semenoff…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it can cause a
  double free in the allocation paths the patch changes.

--

netxen_nic: allocate ring structures and buffer arrays on device NUMA node

This patch moves the tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr and
sds_rings allocations to the node-aware kzalloc_node(), kcalloc_node()
and vzalloc_node() helpers, using dev_to_node() of the PCI device. The
goal is to keep the hot descriptor and skb tracking arrays on the device's
local node on multi-socket systems.

> Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
> against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
> 192.168.5.1 (10s runs + 40-packet ping):
>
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

[Severity: Medium]
Do these numbers measure this patch? This whole block matches the one in
the earlier "netxen_nic: use RX-only NAPI poll for secondary MSI-X rings"
patch, "After (Patches 1-5)" header included. So it looks like the
combined effect of five patches, not this NUMA placement change, and the
+5.0% TX1 and -15.9% ping figures can't be credited to this commit.

The table also doesn't show a gain. 4-stream TX goes from 905 to 902 Mbps
and TX retransmits rise from 318 to 485. The peer is an MT7621 MIPS
router on a 1GbE link, and that peer and link likely cap throughput.

The message also doesn't say whether the test host has more than one NUMA
node. It also doesn't say whether the NIC at 81:00.0 is on a different
node from the CPUs that run NAPI and ndo_open, which is the only setup
where dev_to_node() placement would matter.

Could the commit message include measurements of this change alone on a
multi-node system?

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the Signed-off-by address doesn't match the author
address (germanaizek0@gmail.com), and nothing in the commit connects the
two. checkpatch.pl reports this as FROM_SIGN_OFF_MISMATCH. Every patch in
the series has the same mismatch.

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> index 8bc4e2b69569e..006793d8d72b5 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c

[ ... ]

> @@ -194,7 +195,7 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
>  	tx_ring->num_desc = adapter->num_txd;
>  	tx_ring->txq = netdev_get_tx_queue(netdev, 0);
>  
> -	cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
> +	cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
>  	if (cmd_buf_arr == NULL)
>  		goto err_out;
>  
> @@ -202,7 +203,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
>  
>  	recv_ctx = &adapter->recv_ctx;
>  
> -	rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
> +	rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
> +				GFP_KERNEL, node);
>  	if (rds_ring == NULL)
>  		goto err_out;
>  

[Severity: High]
This is a pre-existing issue, not one introduced by this patch, but can
these two goto err_out paths free recv_ctx->rds_rings twice?

netxen_free_sw_resources() frees rds_rings and leaves the pointer set,
while it does clear tx_ring:

netxen_free_sw_resources() {
	...
	if (recv_ctx->rds_rings == NULL)
		goto skip_rds;

	for (ring = 0; ring < adapter->max_rds_rings; ring++) {
		rds_ring = &recv_ctx->rds_rings[ring];
		vfree(rds_ring->rx_buf_arr);
		rds_ring->rx_buf_arr = NULL;
	}
	kfree(recv_ctx->rds_rings);

skip_rds:
	...
	adapter->tx_ring = NULL;
}

The driver only ever writes recv_ctx->rds_rings in
netxen_alloc_sw_resources(), after the kcalloc_node() check. After
netxen_nic_detach(), or after a netxen_nic_attach() that failed through
err_out_free_sw, the pointer still refers to freed memory.

On re-attach, for example through ethtool -G:

netxen_nic_set_ringparam()
  netxen_nic_reset_context()
    netxen_nic_detach()
      netxen_free_sw_resources()     <- rds_rings freed, pointer kept
    netxen_nic_attach()
      netxen_alloc_sw_resources()
        vzalloc_node() for cmd_buf_arr fails,
        or kcalloc_node() for rds_ring fails
        goto err_out
          netxen_free_sw_resources()

The NULL check passes on the stale pointer. The loop then reads
rx_buf_arr from freed slab memory and vfree()s whatever it finds there,
and kfree(recv_ctx->rds_rings) frees the same object a second time.

netxen_tx_timeout_task() also reaches netxen_nic_reset_context(), so
TX-timeout recovery can hit this path with no user action.

Would it make sense to set recv_ctx->rds_rings to NULL after the kfree()
in netxen_free_sw_resources()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085913.21936-1-GermanAizek%40yandex.ru
