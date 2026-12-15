Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326772;
	b=TQyaFH/f5ZrK7Kb5AYXJkrjS5zGwsJHy8uPbwrvVnqwVmtawOtx2IdXoWt+ikZdjK4sn
	 YCNhiGy47wPG3ZdUFBNKdCLzEJKgcKovu0cpzDBVLYXrLTPRinmweSXqo6jk/odZHswyt
	 HCsQYhTjxJrazbLQTw+TlPOw9+hnPKPdj323BOnrPV0ZtQDHXtW6v0zOoPSY0PkbHSL0E
	 tvRqN0kkpa7vqRwk+PojeRBXcvgwnYN6fpWyONWHNAOUpb5lZEpHvPLFeMl2PdByJ+5ss
	 fF6xSrfoyt2iIwW250RT2OjFZoIjlhqbeZu9Psqrfrj592umq1ToiJ0do1alk+zJGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326772;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=U4XCp/ek7EEUIv25b3hVVKoPoswX5jMPkceh5yxmhfk=;
	b=DCRWeAk0r0UOlzaOYzWMr+Xahfd9THbg90d4DVsKMXXz6UeLbyG999xT4fLZvVxGQvwb
	 5er2dsRTmcwYPzmSk6YNrE15gGRyzeUoE439m0Ldh3COe3vQzRMpES0SJUKpa9Sx7zUwM
	 d+s/pIkMBls07Push7GdGFB6PFtSAnwdouEZzJ8nuFavQIOwyj/ZM8cJtDqRw6p8gJV5i
	 0zdgDniEdBybZZNRCRogzVXvlQ067GEGDbtgNW8oX9MRIVHBo32qyJhHE4SsFhaKHfImt
	 INGI4hwt4iEjX75qsvsEFLlhoiJSgNwDpSee1wqZl1IChUcsisgAacmWLYW0+u7iXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F968YjCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E95C606A32D;
	Tue, 15 Dec 2026 09:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F968YjCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17891F01566;
	Tue, 15 Dec 2026 09:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326772;
	bh=U4XCp/ek7EEUIv25b3hVVKoPoswX5jMPkceh5yxmhfk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F968YjCiuNTyKRR7zWXFwiqNLuWZ/lAoMVlrp2dpER/nQpDPoiCQGreuYrfPfRyME
	 pzCvJ/cHM1zNqJ1n8gO9bCjIBLz/s8dB7KR9NQ0GFz55Ibe2GvxYrd8UjJLvQc2o3d
	 0LnOdi4076W2xo9Wy9HW94VFjm3H7lk5Y4WcCGEnYfWzHL1RxXAbfU4VxDMZul19Si
	 oct9ojWcBL+AKEKukBD+jRh5NnSQGiU2SohDFel65hySXVh/+f09TOKAaPugxg7Xno
	 L5qxX5snYK/YKrG1BvSIGYHvsocAYiGT3QgO/05GHiLEL9ug6G3ljex9jK8XCPmcCv
	 Xj05KuILAFAgg==
Subject:
 Re: [PATCH net-next v21 1/4] hinic3: Add ethtool statistic ops part(1/2)
From: netdev-bot+sashiko@kernel.org
To: gongfan1@huawei.com
Cc: wudi234@huawei.com, tengpeisen@huawei.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, andrew+netdev@lunn.ch, ioana.ciornei@nxp.com,
 maxime.chevallier@bootlin.com, mohsin.bashr@gmail.com,
 dimitri.daskalakis1@gmail.com, hramamurthy@google.com,
 larysa.zaremba@intel.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 zhoushuai28@huawei.com, wulike1@huawei.com
Date: Tue, 15 Dec 2026 09:26:10 +0000
Message-ID: <179732677043.3136.5573047559457386304@kernel.org>
In-Reply-To: <a0eb231fad1207f9be5481af7af9f1c335ff5b31.1796977631.git.gongfan1@huawei.com>
References: <a0eb231fad1207f9be5481af7af9f1c335ff5b31.1796977631.git.gongfan1@huawei.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] hinic3: double-counted IPSU other errors in rx_packets and
  rx_errors
- [Low] [Baseline decision: discard.
- [Low] [Baseline decision: discard.] The concern says this feature patch
  quietly fixes two things without Fixes: tags.
- [Low] The commit message says 'On 64-bit u64_stats_sync is a no-op and
  u64_stats_t is atomic, so the disjoint submit/completion counters do…
- [Low] txq->txq_stats.syncp has two writers that do not exclude each
  other, which breaks the u64_stats_sync rule that writers to one syncp…

--

hinic3: Add ethtool statistic ops part(1/2)

This commit adds per-queue TX/RX software counters and firmware-backed
vport and physical port statistics to hinic3, readable with ethtool -S.
It converts the per-queue counters to u64_stats_t and makes
hinic3_tx_poll() and hinic3_rx_poll() populate the packet and byte
counters. It also removes checksum failures from rtnl rx_errors.

> HINIC3 currently depends on 64BIT.  On 64-bit u64_stats_sync is a no-op
> and u64_stats_t is atomic, so the disjoint submit/completion counters do
> not race.  A separate syncp would only be needed if 32-bit support is
> added; it is intentionally left as a follow-up.

[Severity: Low]

Is "u64_stats_t is atomic" accurate? On 64-bit, u64_stats_t wraps
local64_t:

include/linux/u64_stats_sync.h:
typedef struct {
	local64_t	v;
} u64_stats_t;

static inline void u64_stats_inc(u64_stats_t *p)
{
	local64_inc(&p->v);
}

On x86_64, which HINIC3 also builds for, local_inc() has no LOCK prefix:

arch/x86/include/asm/local.h:local_inc() {
	asm volatile(_ASM_INC "%0"
		     : "+m" (l->a.counter));
}

So it is only atomic with respect to the local CPU.

The counters look safe today because each one has a single serialized
writer. Xmit-side fields are written under the TX queue lock and
completion-side fields are written in NAPI. The type being atomic is not
what makes this safe.

Could the commit message say that instead? Otherwise a later change could
add a second writer to an existing counter, for example a TX drop counted
from the completion path, on the assumption that u64_stats_t protects it.

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> index 943310274a695..bc7b733e308ba 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c

[ ... ]

> @@ -814,11 +814,10 @@ static void hinic3_get_stats64(struct net_device *netdev,
>  		rxq_stats = &rxq->rxq_stats;
>  		do {
>  			start = u64_stats_fetch_begin(&rxq_stats->syncp);
> -			bytes = rxq_stats->bytes;
> -			packets = rxq_stats->packets;
> -			errors = rxq_stats->csum_errors +
> -				 rxq_stats->other_errors;
> -			dropped = rxq_stats->dropped;
> +			bytes = u64_stats_read(&rxq_stats->bytes);
> +			packets = u64_stats_read(&rxq_stats->packets);
> +			errors = u64_stats_read(&rxq_stats->other_errors);
> +			dropped = u64_stats_read(&rxq_stats->dropped);
>  		} while (u64_stats_fetch_retry(&rxq_stats->syncp, start));

[Severity: Medium]
Does this count the same frame as both a good packet and an error?

When csum_err is HINIC3_RX_CSUM_IPSU_OTHER_ERR, hinic3_rx_csum()
increments rxq_stats.other_errors, but the frame is not dropped. With
NETIF_F_RXCSUM set it only gets CHECKSUM_NONE, and without it nothing
else happens.

recv_one_pkt() still hands the skb to napi_gro_receive() or
netif_receive_skb() and returns 0. hinic3_rx_poll() then adds it to
rx_packets and rx_bytes.

hinic3_get_stats64() reports rxq_stats->packets in stats->rx_packets
and rxq_stats->other_errors in stats->rx_errors, so every such frame
ends up in both. include/uapi/linux/if_link.h describes rx_packets as
good packets and rx_errors as bad packets received. The two are not
supposed to overlap like this.

Before this patch nothing wrote other_errors, so rx_errors stayed at
zero. After it, rx_errors grows for frames the stack accepted.

The commit message takes checksum failures out of rx_errors because
they belong in rx-csum-bad rather than rtnl errors. Doesn't the same
reasoning apply to other_errors?

What does IPSU_OTHER_ERR actually indicate? If the frame is really bad,
should recv_one_pkt() drop it so it shows up only in rx_errors? If it
is only a parser or offload hint, should it be kept out of rx_errors
like csum_errors and left to the ethtool -S rxq%d_other_errors counter?

[Severity: Low]

The commit message says checksum failures "are reported through the
standard rx-csum-bad qstats instead". hinic3 doesn't seem to have any
netdev_stat_ops at this commit, so where does csum_errors get reported?

hinic3_rx_csum() now increments rxq_stats.csum_errors. This hunk removes
it from rx_errors, and it isn't in hinic3_rx_queue_stats[] for ethtool -S,
so nothing reads it.

The same is true of these counters:

- alloc_fail, written in hinic3_rx_fill_buffers() and recv_one_pkt()
- busy, wake, gso_packets, gso_bytes, gso_wire_packets and
  gso_wire_bytes, written in hinic3_send_one_skb() and hinic3_tx_poll()

The later patch "hinic3: Add per-queue netdev-genl stats" adds
hinic3_stat_ops and exports all of them (csum_bad, alloc_fail, stop, wake
and hw_gso_*). None of these counters had a writer before this patch, so
nothing that used to be visible is lost.

Could the commit message be adjusted, or the patches reordered, so the
rx-csum-bad statement is true at this point in the series?

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
> index ad6b65fce9c9e..4d1fac0de9e56 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c

[ ... ]

> @@ -604,5 +646,30 @@ int hinic3_rx_poll(struct hinic3_rxq *rxq, int budget)
>  	if (unlikely(oom))
>  		hinic3_rx_oom_schedule(rxq->netdev, rxq->q_id);
>  
> +	if (rx_packets) {
> +		u64_stats_update_begin(&rxq->rxq_stats.syncp);
> +		u64_stats_add(&rxq->rxq_stats.packets, rx_packets);
> +		u64_stats_add(&rxq->rxq_stats.bytes, rx_bytes);
> +		u64_stats_update_end(&rxq->rxq_stats.syncp);
> +	}
>  	return poll_again ? budget : nr_pkts;
>  }

[Severity: Low]

This isn't a bug, but hinic3_rx_poll() here and hinic3_tx_poll() below
are the first code to write the packets and bytes counters.

Before this patch, only hinic3_{tx,rx}q_clean_stats() touched those
fields. That means hinic3_get_stats64() always reported zero TX/RX packets
and bytes, and hinic3_net_dim() always sampled zeros.

The commit message covers the DIM change. Should it also mention the
always-zero rtnl counters, or should that part be split out?

Commit 0f00324913b4 ("hinic3: Read the queue counters once per u64_stats
retry loop") already treated filling in these counters as new work with no
Fixes: tag, so keeping it here may be intentional.

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
> index f92568f0f00b7..91178d96d4e62 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c

[ ... ]

> @@ -789,9 +880,49 @@ bool hinic3_tx_poll(struct hinic3_txq *txq, int budget)
>  
>  	hinic3_wq_put_wqebbs(&txq->sq->wq, wqebb_cnt);
>  

[ ... ]

> +	if (pkts || wake) {
> +		u64_stats_update_begin(&txq->txq_stats.syncp);
> +		u64_stats_add(&txq->txq_stats.bytes, wire_bytes);
> +		u64_stats_add(&txq->txq_stats.packets, wire_packets);

[Severity: Low]

Can two writers be inside u64_stats_update_begin() on
txq->txq_stats.syncp at the same time?

The xmit-side writers hold only the TX queue lock, since hinic3 doesn't
set lltx:

hinic3_xmit_frame()      dropped
hinic3_send_one_skb()    busy, skb_pad_err, offload_err, dropped
hinic3_tx_map_skb()      map_frag_err
hinic3_tx_csum()         unknown_tunnel_pkt

hinic3_tx_poll() updates bytes, packets, gso_* and wake on the same syncp.
It runs from hinic3_poll() in NAPI without the TX queue lock, so it can
run on another CPU at the same time.

u64_stats_sync requires writers to one syncp to be mutually exclusive.
HINIC3 depends on 64BIT, where begin/end are empty and the two sides
write disjoint fields, so nothing breaks today. Still, the xmit-side
begin/end calls don't protect anything.

On 32-bit the seqcount could be corrupted. Readers such as
hinic3_get_stats64() could then spin or return torn values. This layout,
with one syncp in struct hinic3_txq_stats, is unchanged at the end of the
series.

Would it be better to add separate submit and completion syncps now
rather than leave them for a follow-up?

On the RX side, hinic3_rx_fill_buffers() uses the irqsave variant:

	flags = u64_stats_update_begin_irqsave(syncp);
	u64_stats_inc(&rxq->rxq_stats.alloc_fail);

Every other rxq_stats.syncp writer uses plain u64_stats_update_begin().
The callers, hinic3_configure_rxqs() and hinic3_rx_poll(), don't run in
IRQ context. Is the irqsave variant needed there?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977631.git.gongfan1%40huawei.com
