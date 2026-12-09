Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807079;
	b=fA9a3jsRtZSVboUi5sV+QQfmG27GCpyVmA9hPypGRoDlWxXnR5zbH+NPlWAuDRYqRhdw
	 sM+oMokmQ5SZ0UTW964Ng5zAxpuNIFlOeyIEM2/lBTN09Ji58NT8hxINEQzmPOxYakr1P
	 UjWZBNEGvct4xr7O+F5gwegCoQoCXBiJ/I3ftmKAytSTY+oPSK7UQBfqbkM0/5nVJ6MOp
	 eAbhG77z7ANqBN6bvwaonuJaA6ZBxZoWwKdl+S9MJl3Diyz44NNKMPMzWrLLRP8tTzu+q
	 NrdHjO9nzEGtS1VvlfWvwLERbYy//YCXUtH2quVFKg4C1RhNMhcawI3on8HYOqBHKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FAdXN7RMLwABan+nEPz8W7B/nVpVEHEyvF+SGnHpUG8=;
	b=zEuVnv/gsc5ksdub69aQd0zoWR4E1XUBBlIJZjcQ507EA7KdECilJyvx8ViIwwnnnlFQ
	 FV4V90ukzIe3m7kYdRi5WCHvdgFNnhOLNEPBmUlasiQ4qUzdvFk4RYZz+nCUEMJ6xWVmB
	 fkVv83Gl5IMryQY7N5++NsuIuWVnhnPc/7we1Adu+ksIDRH+iifrM4vvYeMnMyA0bLkCl
	 qUrJQoi/GRFVKfDKBrb5zm2vICpR5de7kmC0nb+Rgf4JVOyTyLU9dyD4uypRlFuZN7Zon
	 zn3lMFMEXU0KXB7oFWko1Lwt+f7/fwDnNq9lLkQzKXSorK/KCmEgOPfS8tN4QE4P/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BGAFB/Y3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678FD606A32F;
	Wed,  9 Dec 2026 09:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGAFB/Y3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B9B1F00A04;
	Wed,  9 Dec 2026 09:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807079;
	bh=FAdXN7RMLwABan+nEPz8W7B/nVpVEHEyvF+SGnHpUG8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BGAFB/Y3UaCcfhvAcCUKFSHIqLmANm+eckWIpzP+kTu7NljB34tWY6r0mmF7XutJT
	 TrcBHUHedWb3Cgbv6daDI3Nkj8LLDY+kvs+ybv+49T5EUtgk9h2Tp0Ixkz50EpJFfr
	 DkkUk75ize7yJUa7LMR9FspFYQUVLOJgzrNYO6MpFNGEM4RPoKkrTW9gSU7oNHl4An
	 jZr4/P8bvIs3+8vyR9AVs3p7mQKPQgJGKFzdtjfDWVZMre8oSQLbEfpteuFM+1tOAs
	 R6JyeZ0g2Mh3fwp3wfkh9BMb4g7tvgMtzzTnhrfstRejvTT0BZvCtkaI9u0TT18qJK
	 f3o+CPFUeBGug==
Subject:
 Re: [PATCH net-next v20 1/4] hinic3: Add ethtool statistic ops part(1/2)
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
Date: Wed, 09 Dec 2026 09:04:37 +0000
Message-ID: <179680707725.3148.9723022562811157570@kernel.org>
In-Reply-To: <bf49b523b91924dd8ee6fb96c27d320cbc4acac0.1796460256.git.gongfan1@huawei.com>
References: <bf49b523b91924dd8ee6fb96c27d320cbc4acac0.1796460256.git.gongfan1@huawei.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Packets dropped because the carrier is down are counted twice
  in tx_dropped.
- [Medium] The new TX wire-packet and wire-byte counters in
  hinic3_tx_poll() assume the device splits each TSO skb into…
- [Low] For LRO completions, hinic3_rx_poll()
  (drivers/net/ethernet/huawei/hinic3/hinic3_rx.c) adds (num_lro - 1) *…
- [Low] hinic3: concurrent txq_stats.syncp updates across xmit and
  hinic3_tx_poll()
- [Low] hinic3: offload_cow_skb_err counts non-COW TX offload failures

--

hinic3: Add ethtool statistic ops part(1/2)

This commit adds per-queue TX/RX software counters, converted to
u64_stats_t. It also adds firmware-backed vport and physical port
statistics, and exposes all of them through ethtool -S. TX packet/byte
counters move to the completion path and count wire packets/bytes.
hinic3_rx_poll() now fills in the RX packet/byte counters, which also
feed DIM.

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
> index ad6b65fce9c9e..2e5a577a1e09d 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
> @@ -29,24 +29,21 @@
>  #define HINIC3_LRO_PKT_HDR_LEN_IPV4     66
>  #define HINIC3_LRO_PKT_HDR_LEN_IPV6     86
>  #define HINIC3_LRO_PKT_HDR_LEN(cqe) \
> -	(RQ_CQE_OFFOLAD_TYPE_GET((cqe)->offload_type, IP_TYPE) == \
> +	(RQ_CQE_OFFOLAD_TYPE_GET(le32_to_cpu((cqe)->offload_type), IP_TYPE) == \
>  	 HINIC3_RX_IPV6_PKT ? HINIC3_LRO_PKT_HDR_LEN_IPV6 : \
>  	 HINIC3_LRO_PKT_HDR_LEN_IPV4)

[ ... ]

> @@ -580,8 +611,15 @@ int hinic3_rx_poll(struct hinic3_rxq *rxq, int budget)
>  
>  		nr_pkts++;
>  		num_lro = RQ_CQE_STATUS_GET(status, NUM_LRO);
> -		if (num_lro)
> +		if (num_lro) {
>  			num_wqe += hinic3_get_sge_num(rxq, pkt_len);
> +			rx_packets += num_lro;
> +			rx_bytes += (num_lro - 1) *
> +				HINIC3_LRO_PKT_HDR_LEN(rx_cqe);
> +		} else {
> +			rx_packets++;
> +		}
> +		rx_bytes += pkt_len;

[Severity: Low]
Is a fixed 66/86 byte header length accurate enough for the wire bytes
the commit message describes?

HINIC3_LRO_PKT_HDR_LEN() returns 86 only when the CQE IP_TYPE is
HINIC3_RX_IPV6_PKT. Every other value, including
HINIC3_RX_INVALID_IP_TYPE, gets 66. Those numbers only fit a 14-byte
Ethernet header, an IPv4/IPv6 header with no options, and a 32-byte TCP
header with timestamps.

For other header layouts, rx_bytes drifts from the real wire bytes. A
flow without TCP timestamps over-counts 12 bytes per merged segment. IP
options, IPv6 extension headers or an unstripped VLAN tag under-count.

The result goes into rtnl rx_bytes, the DIM byte samples, and the later
qstats rx-bytes. The error per segment is small, and the approach
matches the older hinic driver. However, hinic3_pull_tail() already
computes the real header length with eth_get_headlen(). Could that value
be used here instead?

[ ... ]

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
> index f92568f0f00b7..66f1a87b4c113 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c

[ ... ]

> @@ -611,18 +644,26 @@ netdev_tx_t hinic3_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
>  {
>  	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
>  	u16 q_id = skb_get_queue_mapping(skb);
> -
> -	if (unlikely(!netif_carrier_ok(netdev)))
> -		goto err_drop_pkt;
> +	struct hinic3_txq *txq;
>  
>  	if (unlikely(q_id >= nic_dev->q_params.num_qps))
> +		goto err_qid_out;
> +
> +	txq = &nic_dev->txqs[q_id];
> +
> +	if (unlikely(!netif_carrier_ok(netdev)))
>  		goto err_drop_pkt;
>  
> -	return hinic3_send_one_skb(skb, netdev, &nic_dev->txqs[q_id]);
> +	return hinic3_send_one_skb(skb, netdev, txq);
>  
>  err_drop_pkt:
> -	dev_kfree_skb_any(skb);
> +	u64_stats_update_begin(&txq->txq_stats.syncp);
> +	u64_stats_inc(&txq->txq_stats.dropped);
> +	u64_stats_update_end(&txq->txq_stats.syncp);
>  
> +err_qid_out:
> +	dev_core_stats_tx_dropped_inc(netdev);
> +	dev_kfree_skb_any(skb);
>  	return NETDEV_TX_OK;
>  }

[Severity: Medium]
Is each skb dropped on the carrier-down path counted twice in
tx_dropped?

When !netif_carrier_ok() is true, err_drop_pkt increments
txq->txq_stats.dropped. It then falls through into err_qid_out, which
also calls dev_core_stats_tx_dropped_inc(netdev) for the same skb.

hinic3_get_stats64() adds the per-queue counter into tx_dropped:

    dropped = u64_stats_read(&txq_stats->dropped);
    ...
    stats->tx_dropped += dropped;

dev_get_stats() in net/core/dev.c then adds the core stats on top of
that:

    storage->tx_dropped += READ_ONCE(core_stats->tx_dropped);

As a result, each carrier-down drop adds 2 to tx_dropped in ip -s link.
The q_id >= num_qps path uses only the core counter, and the
hinic3_send_one_skb() drop paths use only txq_stats.dropped, so both of
those count once.

Before this patch the carrier-down path freed the skb without counting
it, and the commit message doesn't mention a change to TX drop
accounting. Should this path bump only one of the two counters?

[ ... ]

> @@ -779,9 +831,33 @@ bool hinic3_tx_poll(struct hinic3_txq *txq, int budget)
>  		net_prefetch(&txq->tx_info[sw_ci]);
>  
>  		wqebb_cnt += tx_info->wqebb_cnt;
> -		bytes_compl += tx_info->skb->len;
> +		bytes_compl += skb->len;
>  		pkts++;
>  
> +		gso_segs = skb_is_gso(skb) ?
> +			max_t(u32, skb_shinfo(skb)->gso_segs, 1) : 1;
> +		wire_packets += gso_segs;
> +		if (skb_is_gso(skb)) {
> +			u32 wire_len = skb->len;
> +
> +			gso_packets++;
> +			gso_bytes += skb->len;
> +			gso_wire_packets += gso_segs;
> +
> +			/* Only TCP GSO repeats a TCP header per segment. */
> +			if (skb_shinfo(skb)->gso_type &
> +			    (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)) {
> +				hdr_len = skb->encapsulation ?
> +					skb_inner_tcp_all_headers(skb) :
> +					skb_tcp_all_headers(skb);
> +				wire_len += (gso_segs - 1) * hdr_len;
> +			}
> +			wire_bytes += wire_len;
> +			gso_wire_bytes += wire_len;
> +		} else {
> +			wire_bytes += skb->len;
> +		}

[Severity: Medium]
Can these wire counters disagree with what the device actually sends
when gso_size is below HINIC3_TX_MSS_MIN?

hinic3_tso() writes skb_shinfo(skb)->gso_size into the descriptor MSS
through hinic3_set_tso_info(). hinic3_prepare_sq_ctrl() then raises any
MSS below 80 before the descriptor is posted:

    } else if (SQ_CTRL_QUEUE_INFO_GET(wqe_desc->queue_info, MSS) <
               HINIC3_TX_MSS_MIN) {
            /* mss should not be less than 80 */
            wqe_desc->queue_info &=
                cpu_to_le32(~SQ_CTRL_QUEUE_INFO_MSS_MASK);
            wqe_desc->queue_info |=
                cpu_to_le32(SQ_CTRL_QUEUE_INFO_SET(HINIC3_TX_MSS_MIN, MSS));
    }

When that happens, the hardware sends about ceil(payload / 80) segments,
not gso_segs. packets, bytes, gso_wire_packets and gso_wire_bytes would
then be over-counted, by roughly 2.2x for a gso_size of 36.

Either a peer advertising a small MSS or a local TCP_MAXSEG can trigger
this, since tcp_min_snd_mss allows values down to 48.
hinic3_features_check() only calls vlan_features_check() and
vxlan_features_check(), so TSO stays enabled for small gso_size.

These counters feed rtnl tx_packets/tx_bytes. With the later patch
"hinic3: Add per-queue netdev-genl stats" they also feed the qstats
tx-packets, tx-bytes, tx-hw-gso-wire-packets and tx-hw-gso-wire-bytes.
The commit message describes all of these as wire packets and wire
bytes.

[ ... ]

> @@ -789,9 +865,45 @@ bool hinic3_tx_poll(struct hinic3_txq *txq, int budget)
>  
>  	hinic3_wq_put_wqebbs(&txq->sq->wq, wqebb_cnt);
>  
> -	netif_subqueue_completed_wake(netdev, q_id, pkts, bytes_compl,
> -				      hinic3_wq_free_wqebbs(&txq->sq->wq),
> -				      txq->tx_start_thrs);
> +	if (!netif_subqueue_completed_wake(netdev, q_id, pkts, bytes_compl,
> +					   hinic3_wq_free_wqebbs(&txq->sq->wq),
> +					   txq->tx_start_thrs)) {
> +		wake = 1;
> +	}
> +
> +	if (pkts || wake) {
> +		u64_stats_update_begin(&txq->txq_stats.syncp);
> +		u64_stats_add(&txq->txq_stats.bytes, wire_bytes);
> +		u64_stats_add(&txq->txq_stats.packets, wire_packets);
> +		u64_stats_add(&txq->txq_stats.gso_bytes, gso_bytes);
> +		u64_stats_add(&txq->txq_stats.gso_packets, gso_packets);
> +		u64_stats_add(&txq->txq_stats.gso_wire_bytes, gso_wire_bytes);
> +		u64_stats_add(&txq->txq_stats.gso_wire_packets,
> +			      gso_wire_packets);
> +		u64_stats_add(&txq->txq_stats.wake, wake);
> +		u64_stats_update_end(&txq->txq_stats.syncp);
> +	}
>  
>  	return pkts == HINIC3_TX_POLL_WEIGHT;
>  }
> +
> +void hinic3_txq_get_stats(struct hinic3_txq *txq,
> +			  struct hinic3_txq_stats *stats)
> +{
> +	struct hinic3_txq_stats *txq_stats = &txq->txq_stats;
> +	unsigned int start;
> +
> +	do {
> +		start = u64_stats_fetch_begin(&txq_stats->syncp);
> +		u64_stats_set(&stats->busy,
> +			      u64_stats_read(&txq_stats->busy));
> +		u64_stats_set(&stats->skb_pad_err,
> +			      u64_stats_read(&txq_stats->skb_pad_err));
> +		u64_stats_set(&stats->offload_cow_skb_err,
> +			      u64_stats_read(&txq_stats->offload_cow_skb_err));
> +		u64_stats_set(&stats->map_frag_err,
> +			      u64_stats_read(&txq_stats->map_frag_err));
> +		u64_stats_set(&stats->unknown_tunnel_pkt,
> +			      u64_stats_read(&txq_stats->unknown_tunnel_pkt));
> +	} while (u64_stats_fetch_retry(&txq_stats->syncp, start));
> +}

[Severity: Low]
Is offload_cow_skb_err an accurate name for everything counted here?

hinic3_tx_offload() returns HINIC3_TX_OFFLOAD_INVALID in three
different cases:

- hinic3_tso() fails, for example when skb_cow_head() fails.
- hinic3_tx_csum() fails because skb_checksum_help() failed for an
  unsupported tunnel packet.
- The PLDOFF value in queue_info is larger than SQ_CTRL_MAX_PLDOFF.

hinic3_send_one_skb() increments txq_stats.offload_cow_skb_err for all
three, and this patch exposes the counter to userspace as
txq%d_offload_cow_skb_err in ethtool -S. Checksum fallback failures and
payload offset drops are then reported as skb copy-on-write failures,
which will mislead anyone debugging TX drops. The tunnel checksum
failure is also counted in unknown_tunnel_pkt by hinic3_tx_csum(), so
that single drop shows up under two names.

Could the counter get a more generic name, such as offload_err?
Alternatively, hinic3_tx_offload() could tell the caller which step
failed, so the COW, checksum and PLDOFF cases each get their own
counter.

[Severity: Low]
Does sharing txq->txq_stats.syncp between the xmit path and the
completion path break the single-writer rule of u64_stats_sync?

hinic3_xmit_frame(), hinic3_send_one_skb(), hinic3_tx_map_skb() and
hinic3_tx_csum() now call u64_stats_update_begin() on
txq->txq_stats.syncp. They run under the netdev_queue xmit lock.
hinic3_tx_poll() is called from hinic3_poll() in NAPI context without
that lock, and it also calls u64_stats_update_begin() on the same
syncp. The two paths can therefore write the same syncp at the same
time on different CPUs.

include/linux/u64_stats_sync.h requires writers of a given syncp to be
mutually exclusive. On 32-bit SMP, two concurrent writers can lose a
seqcount update. Readers such as hinic3_get_stats64() and
hinic3_txq_get_stats() could then spin forever in
u64_stats_fetch_retry().

HINIC3 currently depends on 64BIT. syncp is an empty struct there, the
begin/end calls compile away, and the two paths write disjoint
counters, so nothing breaks in practice today. However, the commit
message relies on the u64_stats helpers to keep writers and readers
from racing, and the code is otherwise written to be correct on 32-bit.
The later "hinic3: Add per-queue netdev-genl stats" patch also reads
counters from both paths under this one syncp in
hinic3_get_queue_stats_tx().

Would it be cleaner to give the submission and completion counters
separate u64_stats_sync instances, so each syncp has a single writer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796460256.git.gongfan1%40huawei.com
