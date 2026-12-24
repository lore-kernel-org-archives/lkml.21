Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145843;
	b=Yf9ILIu46Fa8FrkQckUcZb2hyhT8OUOBxZ3hJf0m+qbR24RFlGIG+6PZSLimwtXKZDNQ
	 3luXMevdcittWWwt5s9UvRO6ROQW0xcf55w32Psc7fk7E6/h/RsY4xQnRQn7pmqzAcEdt
	 /OMfOPk/VcelnUpsvUf4Y8iT9ZhQ08+mC8n3y18K+32MKO+pKfcPma+wrPTqUGMzsai8Q
	 YI99Zg1kZ0Jb9SMocu7edj3FdDcXPAQ1RhxTZmzdh6gHkuf5k8/cBNPCRh6O550VU7QMv
	 yGp3sIxquHTnRKB7nQ5wKS5KVEIkEkk/jualDUUsB30WBPy7e5cMK2ttIC5p0RzWFZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145843;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zCfRPuw+0HmIYguAlEu6p9j7oen4qcezDb4BRUGVrTU=;
	b=TV8D3m018DQ1n9cx2h7K2DXXwrNnUjQhobHvnaniWaHuXdUQoofcOvm2RFddopVsvstF
	 x65Wb7zygt2NL7L9fRcIa2NLB4hOVHLLzY4egjStbikXPqDpgJ3WX8oanzJLPFLD94Pql
	 3KH3/KxhAEAKA5NsA5QbwD01x4rvYtrTfsaDekMMb3M8002mCvHMvAkUSj7POgr5sS7AB
	 QHXN/Ob7vYzCoq0M9gshwwlXbX4mFNAFyjq2Av9nnML3Rvr1fSUbLRGCUiBHyzW5JbTnj
	 4IMV2E+cl0XsRxKPzH55GSqWcHV5+ZEhHywpnuZnChN6NBI+ebKIN4IiUEIPp0MmG5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHem9PHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F37606A31A;
	Thu, 24 Dec 2026 20:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHem9PHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD421F000D9;
	Thu, 24 Dec 2026 20:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145843;
	bh=zCfRPuw+0HmIYguAlEu6p9j7oen4qcezDb4BRUGVrTU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EHem9PHim97L2zePMsN3o40Mlo1QHaMuHRaVrRrc4tAt1+ABSjuiDFFvsKbXEamLm
	 DTeq1hJOHeUJpV+xwULwTgTD+GeYao2EEGCp0vvxa9+LmUz3MGjTeRbV8xTWo2WuSM
	 wANS+PNuDxfK1G6gYtFF7hsBI8T5/VTCI87aTdtvanIinNuQBOLmN2qzx8R4B2Y9zN
	 bHciEvZI9LJdn5z/tFlxhkqr/8ZUFKqLQPE1DaOMUBRgfuH9gLRaz9gDmQo91agqry
	 okjXAjh0TS/p+ztM6JaJpuiXpS7wTurleL4+Kzd+GHK3RgRZa1Hb0RtkDhw2x1WHoe
	 pgt0Wv570Gyww==
Subject:
 Re: [PATCH net v2] net: sis190: replace smp_rmb() with smp_mb__after_atomic()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: romieu@fr.zoreil.com, jedrzej.jagielski@intel.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 20:57:22 +0000
Message-ID: <179814584258.179043.16670216164125088370@kernel.org>
In-Reply-To: <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
References: <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch leaves the lost TX wakeup it claims to fix reachable.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it sits in the
  same barrier code.

--

net: sis190: replace smp_rmb() with smp_mb__after_atomic()

This commit replaces the smp_rmb() that follows netif_stop_queue() in
sis190_start_xmit() with smp_mb__after_atomic(). The reasoning is that the
stop bit is set by an atomic RMW, so the re-read of tp->dirty_tx after it
needs store-load ordering. The stated goal is to match the standard Dekker
queue-stop protocol.

> diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
> index ed5276d492b97..2ce7c36ed9dc2 100644
> --- a/drivers/net/ethernet/sis/sis190.c
> +++ b/drivers/net/ethernet/sis/sis190.c
> @@ -1242,7 +1242,7 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
>  	dirty_tx = tp->dirty_tx;
>  	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
>  		netif_stop_queue(dev);
> -		smp_rmb();
> +		smp_mb__after_atomic();
>  		if (dirty_tx != tp->dirty_tx)
>  			netif_wake_queue(dev);
>  	}

[Severity: High]

Does this change actually close the lost TX wakeup? A Dekker-style
stop/wake handshake needs both sides to take part. The completion side in
sis190_tx_interrupt() never looks at the queue's stopped state:

drivers/net/ethernet/sis/sis190.c:sis190_tx_interrupt() {
    ...
	smp_rmb();
	pending = tp->cur_tx - dirty_tx;
	queue_stopped = (pending == NUM_TX_DESC);
    ...
	if (tp->dirty_tx != dirty_tx) {
		tp->dirty_tx = dirty_tx;
		smp_wmb();
		if (queue_stopped)
			netif_wake_queue(dev);
	}
}

The wake decision comes from a cur_tx snapshot taken before the reap loop.
After the dirty_tx store there is no full barrier and no
netif_queue_stopped() re-check.

The completion path never loads the stop bit, so what does the new barrier
pair with? The ordering of the cur_tx store against the dirty_tx re-read
already appears to come from netif_tx_stop_queue(), which runs
smp_mb__before_atomic() before set_bit().

Can the following interleaving stall the queue, even under sequential
consistency? Neither path takes tp->lock. Start with one free slot
(cur_tx - dirty_tx == NUM_TX_DESC - 1) and a TX completion pending:

CPU1
sis190_irq()->sis190_tx_interrupt()
    pending = NUM_TX_DESC - 1, queue_stopped = false
    enters the reap loop

CPU0
sis190_start_xmit()
    fills the last slot, tp->cur_tx++
    sees the ring full, netif_stop_queue()
    smp_mb__after_atomic()
    re-reads tp->dirty_tx, still the old value, no wake

CPU1
    tp->dirty_tx = dirty_tx    (now advanced)
    queue_stopped is false, no wake

After this, every TX interrupt computes pending < NUM_TX_DESC, so
queue_stopped stays false. The xmit path no longer runs once the queue is
stopped.

That leaves sis190_tx_timeout() as the only other caller of
netif_wake_queue(). It runs only after SIS190_TX_TIMEOUT (6*HZ), resets the
chip through sis190_tx_clear() and sis190_hw_start(), and drops in-flight
frames.

Does the completion side need to change as well? One option is an smp_mb()
after the tp->dirty_tx store, followed by a netif_queue_stopped() and
ring-space check before waking. Another is converting both sides to
netif_txq_maybe_stop() and netif_txq_completed_wake().

[Severity: High]

This isn't a bug introduced by this patch, but it is in the same barrier
sequence. Is the descriptor status store ordered before the cur_tx
increment that publishes the descriptor to the completion path?

drivers/net/ethernet/sis/sis190.c:sis190_start_xmit() {
    ...
	wmb();

	desc->status = cpu_to_le32(OWNbit | INTbit | DEFbit | CRCbit | PADbit);
	...
	tp->cur_tx++;

	smp_wmb();
    ...
}

The wmb() orders Tx_skbuff[entry], PSize, addr and size before the status
store. Nothing orders the status store before tp->cur_tx++, because the
smp_wmb() comes after the increment.

On the reader side, sis190_tx_interrupt() loads tp->cur_tx and then reads
txd->status and tp->Tx_skbuff[entry] with no read barrier between them.
The existing smp_rmb() sits between the dirty_tx and cur_tx loads.

On weakly ordered SMP systems such as arm64, powerpc and riscv, can the
IRQ CPU see the new cur_tx together with a stale descriptor?
sis190_unmap_tx_skb() zeroes reaped descriptors:

	memset(desc, 0x00, sizeof(*desc));

So a stale status reads with OWNbit clear, and the slot is treated as
completed. If Tx_skbuff[entry] is also seen stale (NULL), this dereferences
NULL in hardirq context:

	stats->tx_bytes += skb->len;

Otherwise the driver unmaps a stale desc->addr and frees an skb the device
may still be reading by DMA. It also advances dirty_tx past a descriptor
the hardware still owns.

Would this be fixed by an smp_wmb() before tp->cur_tx++ (or
smp_store_release()), paired with an smp_rmb() or an smp_load_acquire() of
cur_tx in sis190_tx_interrupt() before the descriptor is read?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179790806013.1290947.7903106532099804083%40otcaix.iscas.ac.cn
