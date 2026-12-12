Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078181;
	b=VRI3FvmU1znu417Zz/a3opMA2veTSww/KHuGYe5SGYjyD80H2PIsrWuy+Y9bCzHNJtQG
	 ILyQzbMV2FOeSVJF/eIffqorYGFaecnehxpWSU/IKPITu+RK9ghxMARyRNZVSV9c6h+ms
	 ewpORvhAlz/YZ56BzOYC0WwwT5BwBYNmrEeB5obNvfiIK/fhuTCPPWIFxH9pYLeDVBrW7
	 BUxkoqA7Mkd84p5jbpCY6XpEclf5LmGt8RGS7oNTIUt3XQbVluro37HPrCQaPygUup3xT
	 X5asHuuC0w2GKcntKkWdJjX/cwJYTttPyHfR9GeUc/blNsdmr5t4p2y+0jdoWEtMnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078181;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bY+ININRKqlQcKdLgCaDEkQH6ZCh4fIwhi3c6JXS/V4=;
	b=Kbm4rXEs01u2LB9a27PUxoACrJHyk6rymEURlmAme5Ve8Eoqk7YafNAihhuZhaBDcTqw
	 VLn92QgG2fuimlUfc4Ljp1+V/ytexKlZd7WqmSUGHb3OrdF4vwIS2H397iEhXq0P6u3d2
	 T/QVus9/O7fn1sc7pIQ6i5mu9IKjbVLWcM2iaFkZJ7EOBK6lZI3OdvS95LiErKwCIJlEB
	 hpig0BQlEVuWaFgwW8t/h6qByNwhQp8iombh3ToJXijhRzQaxzm+voQD3rvCs75MCCFhL
	 cCFZ8kcIYqv00BhubkxctFOqkBa3ZeYbvFEMf04+wdLT4+S2NZ02L1qF1pM2uUdNDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4u+XarG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94585606A6A5;
	Sat, 12 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4u+XarG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF5681F01565;
	Sat, 12 Dec 2026 12:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078181;
	bh=bY+ININRKqlQcKdLgCaDEkQH6ZCh4fIwhi3c6JXS/V4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P4u+XarG4P1vreMVRe7jkph+MG8w5Dn6B09z16tdFBc/BBdJth59br06HsX5+3ST2
	 l++xuYNnaZGf6y1N+1BNO0sOMnpRjyx0vt4+WHsCvgwQtshLo3zHulz7z623p+fYOw
	 Tw26/hE2lNhAQgQe+uh4gb0ccn97GbKiidcuijVRn9dAyBhYPwo+KMmuUdj/mtie9s
	 lIYG100DDd8u1gDauv4HHjI6bLkPxU2gMrRjPVJD3J03w9UvwpNvk9z4t9eWHIuS3w
	 4aJxxv52pnunzyZd9dXDF+Nn2JPecQvybH4noivAZVjfkhjqcNzSZt4iQkx2COUhMT
	 6TAMA6zfgzGZA==
Subject: Re: [PATCH net-next v7 3/3] net: ti: icssm-prueth: Support duplicate
 HW offload feature for HSR and PRP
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
Date: Sat, 12 Dec 2026 12:22:59 +0000
Message-ID: <179707817921.3148.3351081960913053407@kernel.org>
In-Reply-To: <20261208114839.115963-4-saivarun@couthit.com>
References: <20261208114839.115963-4-saivarun@couthit.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 4 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch changes the host/firmware ABI for HSR/PRP but keeps
  the firmware file names and adds no version check, so the driver…
- [Medium] NETIF_F_HW_HSR_DUP is now part of
  NETIF_PRUETH_LRE_OFFLOAD_FEATURES and is advertised whenever the…
- [Medium] The TX free-space test in icssm_prueth_tx_enqueue(), `if
  (pkt_block_size > free_blocks) return -ENOBUFS;`, lets a frame use…
- [Medium] In HSR/PRP mode, icssm_emac_ndo_start_xmit() takes
  prueth->lre_host_queue_lock[qid - 2] with plain spin_lock().
- [Low] The commit message leaves out several behaviour changes that go
  beyond the shared-queue/DUP feature.
- [Low] The new LRE queue tables disagree on the size of the same BD
  rings.
- [Low] The NRT buffer descriptor comment in icssm_switch.h still
  documents bits 8..12 as Block_length.
- [Low] In icssm_prueth_common_emac_rx_packets() the comment above the BD
  write-back now reads "Leave the BD intact after reading.

Pre-existing issues:
- [Low] This was not introduced by this patch.

--

net: ti: icssm-prueth: Support duplicate HW offload feature for HSR and PRP

This patch adds HSR/PRP TX duplicate offload. A TX queue is shared
between the two PRU ports, so a frame is written once into OCMC RAM and
the firmware sends it on both ports. NETIF_F_HW_HSR_DUP is advertised and
tied to the FWD and TAG_RM features. The RX path now uses a new HostRecv
BD bit and strips the HSR tag from the middle of the frame. The patch
needs updated HSR/PRP firmware, and the firmware file names are unchanged.

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.c b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> index e2a57bbd1fdd5..328d670237f33 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> @@ -36,12 +36,14 @@

[ ... ]

>  #define NETIF_PRUETH_LRE_OFFLOAD_FEATURES       (NETIF_F_HW_HSR_FWD | \
> +						 NETIF_F_HW_HSR_DUP | \
>  						 NETIF_F_HW_HSR_TAG_RM)

[Severity: Medium]
Can advertising NETIF_F_HW_HSR_DUP here stop all transmission on an
icssm slave when the other slave is a different NIC?

The HSR core trusts the flag without conditions:

net/hsr/hsr_forward.c:hsr_forward_do() {
    ...
		if ((port->dev->features & NETIF_F_HW_HSR_DUP) && sent)
			continue;
    ...
}

icssm_prueth_hsr_port_link() accepts the link as long as the peer icssm
port also has the offload features. It only switches the firmware to
HSR/PRP when both icssm ports are members:

	if (!prueth_is_lre(prueth) && prueth->hsr_members == all_slaves) {
		ret = icssm_prueth_change_mode(prueth, mode);

Otherwise it returns 0 and the firmware stays in dual-EMAC mode.

For example, take hsr0 with slave A on another NIC and slave B on eth2.
The offload features are enabled on eth2 and eth3, but eth3 is not in
hsr0. Each frame goes out on slave A first, which sets sent. eth2 is then
skipped because it advertises DUP, and nothing in hardware duplicates the
frame. So eth2 never sends any HSR/PRP frames.

Before this patch only FWD and TAG_RM were advertised. FWD offload in
hsr_device.c requires both slaves to have NETIF_F_HW_HSR_FWD, so this
mixed setup still sent frames on both ports.

Should DUP, or the link itself, be refused unless both icssm ports are
slaves of the same HSR device?

[ ... ]

> @@ -610,6 +646,34 @@ static int icssm_prueth_tx_enqueue(struct prueth_emac *emac,
>  		free_blocks = buffer_desc_count;
>  	}
>  
> +	/* Fetch queue state for the second LRE port */
> +	if (prueth_is_lre(prueth)) {

[ ... ]

> +		if (write_block > read_block_other_port) {
> +			free_blocks_other_port = buffer_desc_count -
> +						 write_block;
> +			free_blocks_other_port += read_block_other_port;
> +		} else if (write_block < read_block_other_port) {
> +			free_blocks_other_port = read_block_other_port -
> +						 write_block;
> +		} else {
> +			free_blocks_other_port = buffer_desc_count;
> +		}
> +
> +		if (free_blocks_other_port < free_blocks)
> +			free_blocks = free_blocks_other_port;
> +	}
>  	pkt_block_size = DIV_ROUND_UP(pktlen, ICSS_BLOCK_SIZE);
>  	if (pkt_block_size > free_blocks) /* out of queue space */
>  		return -ENOBUFS;

[Severity: Medium]
Can this check let a frame fill the ring exactly, so the new wr_ptr ends
up equal to a PRU's rd_ptr?

When write_block > read_block, free_blocks is N - w + r. If
pkt_block_size equals free_blocks, update_block = (w + pkt_block_size) %
N = r. That gives wr_ptr == rd_ptr, which is the empty state both here
(free_blocks = buffer_desc_count) and on the RX side.

With the new shared LRE queue, the same value is then written to both
PRUs:

	if (prueth_is_lre(prueth))
		writew(update_wr_ptr, &queue_desc_other_port->wr_ptr);

Say a frame exactly fills the space up to the slower PRU's rd_ptr. If the
firmware treats rd_ptr == wr_ptr as empty, as the driver does, would that
PRU skip its whole backlog? The faster PRU has already sent those frames.
The duplicates would then be missing on one LAN, and later frames would
overwrite that part of the ring.

Would keeping one block free avoid this? That means returning -ENOBUFS
when pkt_block_size >= free_blocks, in both the own-port and peer-port
checks. The own-port check predates this patch. The peer-port accounting,
and its effect with two consumers, are new here.

[ ... ]

> @@ -744,11 +860,38 @@ int icssm_emac_rx_packet(struct prueth_emac *emac, u16 *bd_rd_ptr,

[ ... ]

>  	/* calculate new pointer in ram */
>  	*bd_rd_ptr = rxqueue->buffer_desc_offset + (update_block * BD_SIZE);
>  
> -	/* Exclude the HSR tag bytes already stripped by firmware, if any. */
> -	actual_pkt_len = pkt_info->length - start_offset;
> +	if (PRUETH_IS_HSR(emac->prueth)) {
> +		if (!pkt_info->host_recv_flag)
> +			return 0;

[Severity: Medium]
What happens here with the existing HSR/PRP firmware images?

This patch changes the host/firmware interface for HSR and PRP. The
firmware file names stay ti-pruss/*-pruhsr-fw.elf and
ti-pruss/*-pruprp-fw.elf. The fw_rev field added by "Add priority based
RX IRQ handlers" is not used to reject an incompatible image.

With an older image:

- icssm_switch.h still documents bits 8..12 as Block_length. Bit 10
  (PRUETH_BD_HOST_RECV_MASK) is then just part of the block length, and
  any HSR frame with it clear is silently dropped by the return 0 above.

- Delivered frames no longer have the old start offset skipped. That
  handling ("Exclude the HSR tag bytes already stripped by firmware") is
  removed, so their contents are corrupted.

- In icssm_prueth_tx_enqueue(), the new TX BD bits are written into
  fields that the old firmware reads as Block_length and Port:

			wr_buf_desc |= PRUETH_BD_LAN_INFO_MASK;
			wr_buf_desc |= PRUETH_BD_RED_PKT_MASK;

This also breaks bisection for HSR/PRP. The earlier "Add HSR and PRP HW
offload mode support" commit works only with the old interface. This
commit works only with the new one, and both use the same file names.

Documentation/driver-api/firmware/firmware-usage-guidelines.rst asks for
the file name to carry the ABI major version, or for the driver to detect
the version. Could the new firmware get new file names? Or could the
driver check fw_rev and refuse the LRE modes when it does not match?

[ ... ]

> @@ -1327,17 +1479,30 @@ static enum netdev_tx icssm_emac_ndo_start_xmit(struct sk_buff *skb,

[ ... ]

>  	qid = icssm_prueth_get_tx_queue_id(emac->prueth, skb);
> +	/* Select the TX queue spin lock for this queue ID */
> +	if (prueth_is_lre(emac->prueth))
> +		lock_queue = &emac->prueth->lre_host_queue_lock[qid - 2];
> +	else
> +		lock_queue = &emac->host_queue_lock[qid - 2];
> +
> +	if (eth_skb_pad(skb)) {
> +		if (netif_msg_tx_err(emac) && net_ratelimit())
> +			netdev_err(ndev, "packet pad failed\n");
> +		atomic64_inc(&emac->stats.tx_dropped);
> +		return NETDEV_TX_OK;
> +	}
> +

[Severity: Low]
This isn't a bug, but the commit message doesn't mention several changes
that also affect dual-EMAC and switch modes:

- icssm_emac_ndo_start_xmit() takes new TX spinlocks in every mode.
  Non-LRE modes take the per-emac host_queue_lock[], although a
  single-queue netdev is already serialized by the txq lock.

- eth_skb_pad() moves out of icssm_prueth_tx_enqueue(), and a pad failure
  now returns NETDEV_TX_OK. The generic "packet queue failed" error path
  and its log message are removed.

- The PORT_MAC_ADDR write moves from icssm_prueth_sw_port_config() to
  icssm_prueth_sw_emac_config(). It now runs on every open, before the
  emac_configured early return.

- In HSR mode, icssm_prueth_common_emac_rx_packets() no longer zeroes the
  RX BD after use. This turns off the stale-BD protection added by "Add
  priority based RX IRQ handlers". The removed comment said "a misaligned
  rd_ptr would otherwise mistake stale data for a valid incoming frame".

Could the commit message describe these changes, or could they go into
separate patches?

> +	spin_lock(lock_queue);
>  	ret = icssm_prueth_tx_enqueue(emac, skb, qid);
> +	spin_unlock(lock_queue);

[Severity: Medium]
Can this deadlock when netpoll sends on the other slave port?

lre_host_queue_lock[] lives in struct prueth and is shared by both slave
netdevs, but it is taken with plain spin_lock(). Before calling
ndo_start_xmit with IRQs disabled, netpoll only does a trylock on the
target netdev's own txq:

net/core/netpoll.c:__netpoll_send_skb() {
    ...
		if (HARD_TX_TRYLOCK(dev, txq)) {
			if (!netif_xmit_stopped(txq))
				status = netpoll_start_xmit(skb, dev, txq);
    ...
}

Suppose eth2's normal xmit holds the LRE lock (BH disabled, IRQs
enabled) and netpoll then sends on eth3. The eth3 txq trylock succeeds,
and then:

- If netpoll runs in a context that interrupted the lock holder on the
  same CPU, that CPU spins forever on a lock it already holds.

- During a panic, if a stopped CPU held the lock, the panicking CPU spins
  forever.

In this tree netconsole is CON_NBCON | CON_NBCON_ATOMIC_UNSAFE, so an
ordinary hardirq printk does not reach netpoll. The realistic triggers
are:

- The unsafe atomic flush at panic time. A hang there blocks panic
  output and the panic_timeout reboot.

- PREEMPT_RT, where netconsole's write_thread path reaches this lock
  with IRQs disabled.

Before this patch TX serialization was per netdev, so netpoll's trylock
covered this case. Would spin_lock_irqsave(), or spin_trylock() returning
NETDEV_TX_BUSY, avoid the same-CPU case?

> -	if (ret) {
> -		if (ret != -ENOBUFS && netif_msg_tx_err(emac) &&
> -		    net_ratelimit())
> -			netdev_err(ndev, "packet queue failed: %d\n", ret);
> +	if (ret)
>  		goto fail_tx;
> -	}

[ ... ]

> @@ -1352,10 +1517,6 @@ static enum netdev_tx icssm_emac_ndo_start_xmit(struct sk_buff *skb,
>  			      us_to_ktime(HR_TIMER_TX_DELAY_US),
>  			      HRTIMER_MODE_REL_PINNED);
>  		ret = NETDEV_TX_BUSY;
> -	} else {
> -		/* error */
> -		atomic64_inc(&emac->stats.tx_dropped);
> -		ret = NET_XMIT_DROP;
>  	}
>  
>  	return ret;

[Severity: Low]
This is a pre-existing issue, not one introduced by this patch. The
kernel-doc for icssm_prueth_tx_enqueue() says "Return: 0 (Success)", but
the function returns -ENOBUFS when the queue is full, and this caller
relies on that value.

With the generic error branch removed, fail_tx only handles -ENOBUFS.
Any other value would be returned unchanged as a netdev_tx_t.
icssm_prueth_tx_enqueue() only returns 0 or -ENOBUFS today. Could the
kernel-doc list the -ENOBUFS return so this contract is written down?

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
> index aa870a23892f8..0fb43bf6887b0 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
> @@ -168,16 +168,17 @@ static int icssm_prueth_common_emac_rx_packets(struct prueth_emac *emac,
>  			used++;
>  		}
>  
> -		/* Zero the BD after consuming it, a misaligned rd_ptr
> -		 * would otherwise mistake stale data for a valid incoming
> -		 * frame.
> +		/* Leave the BD intact after reading. Firmware reuses it to
> +		 * forward the frame to the second HSR port.
>  		 */
>  		if (port == 0) {
> -			writel(0, shared_ram + bd_rd_ptr);
> +			if (!PRUETH_IS_HSR(prueth))
> +				writel(0, shared_ram + bd_rd_ptr);
>  			writew(update_rd_ptr, &queue_desc->rd_ptr);
>  			bd_rd_ptr = update_rd_ptr;

[Severity: Low]
This isn't a bug, but the new comment says the BD is left intact, while
the code below it still zeroes the BD in every non-HSR mode (switch,
PRP):

			if (!PRUETH_IS_HSR(prueth))
				writel(0, shared_ram + bd_rd_ptr);

The old reason for zeroing (a misaligned rd_ptr could treat stale data as
a valid frame) was removed. Could the comment say three things?

- The BD is left intact only in HSR mode.
- Why the other modes still zero it.
- What protects HSR mode from stale BDs instead.

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c b/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
> index 9d67fc7c23acc..7bc65b2901cbb 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
> @@ -199,6 +199,189 @@ static const struct prueth_queue_info rx_queue_infos[][NUM_QUEUES] = {

[ ... ]

> +	[PRUETH_PORT_QUEUE_MII0] = {
> +		[PRUETH_QUEUE1] = {
> +			P0_Q3_BUFFER_OFFSET,
> +			P0_Q3_BUFFER_OFFSET +
> +				((HOST_QUEUE_3_SIZE - 1) * ICSS_BLOCK_SIZE),
> +			P0_Q3_BD_OFFSET,
> +			P0_Q3_BD_OFFSET + ((HOST_QUEUE_1_SIZE - 1) * BD_SIZE),
> +		},
> +		[PRUETH_QUEUE2] = {
> +			P0_Q4_BUFFER_OFFSET,
> +			P0_Q4_BUFFER_OFFSET +
> +				((HOST_QUEUE_4_SIZE - 1) * ICSS_BLOCK_SIZE),
> +			P0_Q4_BD_OFFSET,
> +			P0_Q4_BD_OFFSET + ((HOST_QUEUE_2_SIZE - 1) * BD_SIZE),
> +		},

[Severity: Low]
Are the buffer_desc_end values in these two MII0 entries using the right
queue size? They point at the P0_Q3 and P0_Q4 BD rings but use
HOST_QUEUE_1_SIZE and HOST_QUEUE_2_SIZE. The buffer end in the same
entries uses HOST_QUEUE_3_SIZE and HOST_QUEUE_4_SIZE.

lre_rx_queue_infos[PRUETH_PORT_QUEUE_MII0] describes the same rings with
the Q3/Q4 sizes, which matches the layout in icssm_switch.h:

			P0_Q4_BD_OFFSET,
			P0_Q4_BD_OFFSET + ((HOST_QUEUE_4_SIZE - 1) * BD_SIZE),

The queue-size table written by icssm_prueth_lre_port_config() also uses
the Q1/Q2 sizes for slots 0 and 1 on every port, including MII0:

	writew(HOST_QUEUE_1_SIZE, dram);
	writew(HOST_QUEUE_2_SIZE, dram + 2);

All four HOST_QUEUE_n_SIZE values are 194 today, so nothing goes wrong
yet. If one of them is changed, the driver's ring math from
icssm_get_buff_desc_count() and the firmware's view of the ring would no
longer match.

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_switch.h b/drivers/net/ethernet/ti/icssm/icssm_switch.h
> index b4d6b86605395..ec5925c812c36 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_switch.h
> +++ b/drivers/net/ethernet/ti/icssm/icssm_switch.h

[ ... ]

> @@ -51,18 +54,19 @@
>   *				address found in FDB). For switch only.
>   * 8..12	Block_length	number of valid bytes in this specific block.
>   *				Will be <=32 bytes on last block of packet
> + * 8		RED_INFO	Set if the frame carries an HSR or PRP
> + *				redundancy tag
> + * 10		HostRecv	Set if the frame is destined for the host port.
> + *				For HSR only.
>   * 13		More		"More" bit indicating that there are more blocks

[ ... ]

> - * 16..17	Port		different meaning for ingress and egress,
> - *				Ingress: Port = 0 indicates phy port 1 and
> - *				Port = 1 indicates phy port 2.
> - *				Egress: 0 sends on phy port 1 and 1 sends on
> - *				phy port 2. Port = 2 goes over MAC table
> - *				look-up
> + * 16..17	LAN		Destination LAN for transmission:
> + *				bit 16 = LAN A, bit 17 = LAN B, set both to
> + *				duplicate to both LANs. For HSR and PRP only.

[ ... ]

> @@ -86,14 +90,21 @@
>  #define PRUETH_BD_SW_FLOOD_MASK		BIT(7)
>  #define PRUETH_BD_SW_FLOOD_SHIFT	7
>  
> +#define PRUETH_BD_RED_PKT_MASK		BIT(8)
> +#define PRUETH_BD_RED_PKT		8
> +
> +#define PRUETH_BD_HOST_RECV_MASK	BIT(10)
> +#define PRUETH_BD_HOST_RECV_SHIFT	10

[Severity: Low]
This isn't a bug, but the descriptor comment still lists bits 8..12 as
Block_length. The new RED_INFO (bit 8) and HostRecv (bit 10) rows fall
inside that range, and the comment doesn't say in which mode or direction
each meaning applies.

The Port description for bits 16..17 is replaced by a LAN description
that applies only to HSR/PRP. What those bits mean in EMAC and switch
mode is no longer documented.

The comment calls bit 8 RED_INFO, but the macro is
PRUETH_BD_RED_PKT_MASK. The position macro PRUETH_BD_RED_PKT also lacks
the _SHIFT suffix that every other field uses.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208114839.115963-1-saivarun%40couthit.com
