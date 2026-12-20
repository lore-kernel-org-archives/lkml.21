Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728032;
	b=2j1tuBJYJ5Mb9E4/+QPkQr8UaRlnKjHAe5TZbQdkeaHdEVkoWKTig7MNhv4a5daE4lFe
	 UlgSYGXLzVgUTH6FqpyQrAJoENF5c5kJz08MbqQmDEd6lGkkBoaN+/2vgKynA6zvCNWpO
	 OPPvXWm8F2UU2uVX58kvRKsHr9Xs8MeCAGiuIfiPvswwYoM/xdP2v4WFUduf5RuuFVKiY
	 14uTvJoJ+DFr43lm5soS7gr2wJk5EKCAhWsYchVSNG0yFzcQLHeCcmlIGVG712O6bmqnI
	 SW6fezdEOAp7mpDlrSVOrsQfjv1/Jic5qCIGyOWZO/NvD/1qnIe2iqC2s/WNV0JBpaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728032;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KV6MP/ra5C+fHTD+i/JqOs7aWpNd5PctoZRj9nPUCgs=;
	b=bCisL72zVKnAZ6YjRQ7VPCdy+hvcIuD1w/+Mqyb/8mumkYpsEYVmrc1tIi3sALjAriFq
	 7LcokO0onCh8TTizdQzSNEvuXxY1LpqiIT7rgioh22ezSTRhqqFyHPSO2zXN4NRfgDjdx
	 oMaEdjOvicCnn6/MKjkNNu54wdJlAzaMN1s3SVsc8cKeuk9x+DaC0r0kMVr9RzsYVkIJj
	 XyfnD72ajFDFlw9L+V0lI4cnDIIdPzZDJOfvy91g2n6nNtWiFQwweAZTRrV9PkJGgVuGO
	 JmhPJSF1p1KAMpI7HfUHGws5SAb2jHCWiJu11I/3vBJnzD87CQp1ZC/PZX3p8aH3ckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLXoJuzN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0634606A691;
	Sun, 20 Dec 2026 00:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLXoJuzN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D721F000D9;
	Sun, 20 Dec 2026 00:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728032;
	bh=KV6MP/ra5C+fHTD+i/JqOs7aWpNd5PctoZRj9nPUCgs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iLXoJuzNOvhQuU9thaeUX3Y9hFsbySezEGFhpzKG4JSS8FO12TJLSmxc3wEpDttFQ
	 LA8wkOQurKkoqDOp2BsToHyZgqVSFnUpAJWWuFNPR4ZtBSQKyVsUIswaApkaXdRGth
	 Hgn+Z6ifhD8AP9b36XO2PSBBHbSBUpsQRMzFzaNFYrjXez8bWYflUbmyqVi/a2Noet
	 aRoLaVa/AOi9opVDMkaz34W9bQAPnAaZY1hjyzU1GDdaObFWIUi5Taj/DPtcF5KEC3
	 1aeSIq8ySMqaIcaO585wqxBvaueAhJhVBTwxWtjyX9suMyxdCKyagD030/AWqI+iV1
	 dM3uEQOUhOYDg==
Subject: Re: [PATCH net-next v2 6/6] netxen_nic: batch RX free-list removal
 under rds_ring lock
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Sun, 20 Dec 2026 00:53:51 +0000
Message-ID: <179772803144.3147.12083820230548447878@kernel.org>
In-Reply-To: <20261218032916.44339-7-GermanAizek@yandex.ru>
References: <20261218032916.44339-7-GermanAizek@yandex.ru>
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

- [Low] The From:/Signed-off-by addresses don't match.
- [Low] The commit message overstates the evidence and leaves out some
  behaviour changes.
- [Low] __netxen_post_rx_buffers()
  (drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c) no longer calls…

--

netxen_nic: batch RX free-list removal under rds_ring lock

This commit merges netxen_post_rx_buffers() and
netxen_post_rx_buffers_locked() into a shared __netxen_post_rx_buffers()
helper, and leaves the P2 doorbell write in netxen_post_rx_buffers(). The
helper walks rds_ring->free_list with list_for_each_entry() and detaches
all posted entries at once instead of calling list_del() on each buffer.
netxen_process_rcv_ring() is also converted to list_for_each_entry().

>     - Iterate with list_for_each_entry(), hoist cpu_to_le32(dma_size) out of
>       the loop, and detach all posted entries at once via INIT_LIST_HEAD()
>       (or WRITE_ONCE(head->next, &buffer->list) on partial fill, avoiding
>       stale pointers to a stack-local list head).

[ ... ]

>     Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
>     against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (8s):
>       Before: ping min/avg 0.408/0.513 ms, TX4 909 Mbps, RX4 664 Mbps
>       After:  ping min/avg 0.380/0.507 ms, TX4 914 Mbps, RX4 667 Mbps

[Severity: Low]
These numbers come from a single 8 second run on each side. Ping avg goes
from 0.513 to 0.507 ms, and TX/RX go up by 5 and 3 Mbps, roughly 0.5%.

Is that outside normal run-to-run variation? As it stands it doesn't seem
to show that the batched removal helps.

The NX3031 is a P3 part, so the rewritten doorbell branch in
netxen_post_rx_buffers() never ran during this testing:

	if (__netxen_post_rx_buffers(adapter, rds_ring) &&
	    NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
		u32 last_prod = (rds_ring->producer - 1) &
				(rds_ring->num_desc - 1);

>From the code, the doorbell count still matches the old
(producer - 1) & (num_desc - 1) value. Could the message say that the P2
path, where NXWRIO() goes through adapter->io_write, was not tested?

What does "avoiding stale pointers to a stack-local list head" refer to?
Neither the old code nor the new code uses a stack-local list head. Also,
the posted entries are now left with stale pointers into
rds_ring->free_list.

On the attach path, the old netxen_post_rx_buffers() wrote addr_buffer
first. The shared helper now writes it last:

		pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
		pdesc->buffer_length = dma_size;
		pdesc->addr_buffer = cpu_to_le64(buffer->dma);

This looks harmless because the producer NXWRIO() comes after all three
stores. It still might be worth mentioning in the commit message.

>     Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
The author is Herman Semenoff <germanaizek0@gmail.com>, but the only
Signed-off-by uses the yandex address. checkpatch.pl reports this as
FROM_SIGN_OFF_MISMATCH.

Could this be resent with a matching Signed-off-by? Another option is a
From: line in the body, so the yandex address is recorded as the author.

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> index ffda9703612da..e1b26297cc082 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c

[ ... ]

> @@ -1806,101 +1802,76 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
>  	return done;
>  }
>  
> -void
> -netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
> -	struct nx_host_rds_ring *rds_ring)
> +static int
> +__netxen_post_rx_buffers(struct netxen_adapter *adapter,
> +			 struct nx_host_rds_ring *rds_ring)
>  {

[ ... ]

> +	list_for_each_entry(buffer, head, list) {
>  		if (!buffer->skb) {
>  			if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
>  				break;
>  		}
>  
>  		count++;
> -		list_del(&buffer->list);

[ ... ]

>  	if (count) {
> +		if (list_entry_is_head(buffer, head, list)) {
> +			INIT_LIST_HEAD(head);
> +		} else {
> +			WRITE_ONCE(head->next, &buffer->list);
> +			buffer->list.prev = head;
> +		}

[Severity: Low]
Is it worth editing list_head internals by hand here to save a few
pointer stores per descriptor?

Posted buffers are never unlinked now. Their next/prev pointers still
point at each other, at &rds_ring->free_list, and at the first unposted
entry, instead of LIST_POISON1/2. The CONFIG_DEBUG_LIST checks in
list_del() also no longer run for this removal.

The loop cursor is also used after list_for_each_entry() finishes, when
it can be container_of(head). It is only passed to list_entry_is_head(),
so the result is correct. Using the cursor after the loop is a pattern
the tree has been moving away from, though.

Nothing seems to unlink a posted buffer today. Completed buffers are
re-added with list_add_tail() in netxen_process_rcv_ring(), and
netxen_alloc_sw_resources() rebuilds free_list on attach.

If a later change double-unlinks or moves a posted buffer, though,
wouldn't rds_ring->free_list be silently corrupted rather than tripping
the poison values or the debug-list checks? Would it be simpler to keep
list_del() or use one of the standard list helpers?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032916.44339-1-GermanAizek%40yandex.ru
