Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807082;
	b=mlRD1mAke/1hsBh/QxA6Ts+UQiQdRHIyhXppDR6XBmnkFpEXh4DkU/ai6wrLA9vMkXpf
	 /uedEQuNqn6kKFXKAHXP0ckW59TL5MX2ZByAakgEkPH/KSstL9t8TGC6TiPrDF1cvYLav
	 tGGsfmaoHB0960j5OZbMWUuw9of5RnhpOYzewA7G/CN8mgOMhIRYauL+ON6e9r5lmI4IJ
	 8upCeGJiOvtNr6BdAg1rw7CyoH4j8u3+cusk2CKsD4L0XcIp5vcO0eQd8sf6UZleq8ldW
	 R1X+hClV1Vd6GJZtclQx/o+QWIhrosVY+jg6sKJ0Uytee8qbx2zWpArKr6GJT5MWcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807082;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B/ck0Z5HBRujg/bxksWTTvTguWWPwGsV+JXQiJ0kjwQ=;
	b=45agR3lpBm2U6QyjV9tWO93F/ivyNJKah+xvqnvK8BqysLyQRW7so9g9TlcKRd2pjr9o
	 wzFy9Ao9cbqyQJsapSTYObyzGNdE+2on5A1Yz1E5ff0/wJL4n9smplsz3wxZmM+W778lG
	 2mm+8Y2WXZFFkKrskpq/JRa3GQ+KMlz0Vn+BoCgH6CjKB4m/TqIyXVQkaltUype92rBLx
	 4mmBLZu0WhZXbCoi1XSLxkfcpanmHtJtmEgPFdsVtX08RUeRjkleJYQMAz6zIbMjMy262
	 I7d1sEs8UsWkA/uGFFF60bbDUc03NPDmKC4Zyg/wlDBoTuxrb1vmfKuPOsWs/CvI7kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+AovxL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C728606A33F;
	Wed,  9 Dec 2026 09:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+AovxL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB441F00A06;
	Wed,  9 Dec 2026 09:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807082;
	bh=B/ck0Z5HBRujg/bxksWTTvTguWWPwGsV+JXQiJ0kjwQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A+AovxL9CHQbwy9DpSC6j1DR92e+4Vt7JxGCBSxAOWJHY7yyNvQ7lJEg0vWAuLe6M
	 LHsSZWTtm0qAbuBD6pY756BF4m9T0m1SpB+r5Vs8ST4mLn4wFH5atQ7abHrpTCCZ+U
	 hB8E5bomswIL84TzGYHdmE1WtGTo8uqElu9e1mbTKxCL61IjRpkh7xJAfCqgTH4ToO
	 ak+tqzBoXz6XrMqUk2YpCYZV4DmVP/0GcAAoAT9mvyAzuVqpobdIq3wUbRdZyUYpM1
	 vPMRlcuLcJ4e5WQiA2dbZ4rxdpiLCyFLYJ2o2wnUFGtS2xBWEh+gxGnZgL9JgPMJe9
	 ACCAZemPr2gyQ==
Subject: Re: [PATCH net-next v20 3/4] hinic3: Add per-queue netdev-genl stats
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
Date: Wed, 09 Dec 2026 09:04:40 +0000
Message-ID: <179680708094.3148.6144539778944053889@kernel.org>
In-Reply-To: <f70c942beb20693685e79a05fefb017732644594.1796460256.git.gongfan1@huawei.com>
References: <f70c942beb20693685e79a05fefb017732644594.1796460256.git.gongfan1@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] hinic3: double-counted carrier-down tx_dropped in
  hinic3_xmit_frame()

--

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> @@ -857,7 +858,95 @@ static const struct net_device_ops hinic3_netdev_ops = {
>  	.ndo_start_xmit       = hinic3_xmit_frame,
>  };
>  
> +static void hinic3_get_queue_stats_rx(struct net_device *netdev, int i,
> +				      struct netdev_queue_stats_rx *stats_rx)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +	struct hinic3_rxq_stats *rxq_stats;
> +	struct hinic3_rxq *rxq;
> +	unsigned int start;
> +
> +	if (unlikely(i < 0 || i >= nic_dev->max_qps))
> +		return;
> +
> +	rxq = &nic_dev->rxqs[i];
> +	rxq_stats = &rxq->rxq_stats;
> +	do {
> +		start = u64_stats_fetch_begin(&rxq_stats->syncp);
> +		stats_rx->bytes = u64_stats_read(&rxq_stats->bytes);
> +		stats_rx->packets = u64_stats_read(&rxq_stats->packets);
> +		stats_rx->csum_bad = u64_stats_read(&rxq_stats->csum_errors);
> +		stats_rx->alloc_fail = u64_stats_read(&rxq_stats->alloc_fail);
> +	} while (u64_stats_fetch_retry(&rxq_stats->syncp, start));
> +}
> +
> +static void hinic3_get_queue_stats_tx(struct net_device *netdev, int i,
> +				      struct netdev_queue_stats_tx *stats_tx)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +	struct hinic3_txq_stats *txq_stats;
> +	struct hinic3_txq *txq;
> +	unsigned int start;
> +
> +	if (unlikely(i < 0 || i >= nic_dev->max_qps))
> +		return;
> +
> +	txq = &nic_dev->txqs[i];
> +	txq_stats = &txq->txq_stats;
> +	do {
> +		start = u64_stats_fetch_begin(&txq_stats->syncp);
> +		stats_tx->bytes = u64_stats_read(&txq_stats->bytes);
> +		stats_tx->packets = u64_stats_read(&txq_stats->packets);
> +		stats_tx->stop = u64_stats_read(&txq_stats->busy);
> +		stats_tx->hw_gso_wire_packets =
> +			u64_stats_read(&txq_stats->gso_wire_packets);
> +		stats_tx->hw_gso_wire_bytes =
> +			u64_stats_read(&txq_stats->gso_wire_bytes);
> +		stats_tx->hw_gso_packets =
> +			u64_stats_read(&txq_stats->gso_packets);
> +		stats_tx->hw_gso_bytes =
> +			u64_stats_read(&txq_stats->gso_bytes);
> +		stats_tx->wake = u64_stats_read(&txq_stats->wake);
> +	} while (u64_stats_fetch_retry(&txq_stats->syncp, start));
> +}
> +
> +static void hinic3_get_base_stats(struct net_device *netdev,
> +				  struct netdev_queue_stats_rx *stats_rx,
> +				  struct netdev_queue_stats_tx *stats_tx)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +
> +	stats_rx->bytes = 0;
> +	stats_rx->packets = 0;
> +	stats_rx->csum_bad = 0;
> +	stats_rx->alloc_fail = 0;
> +	stats_tx->bytes = 0;
> +	stats_tx->packets = 0;
> +	stats_tx->stop = 0;
> +	stats_tx->hw_gso_wire_packets = 0;
> +	stats_tx->hw_gso_wire_bytes = 0;
> +	stats_tx->hw_gso_packets = 0;
> +	stats_tx->hw_gso_bytes = 0;
> +	stats_tx->wake = 0;
> +
> +	/* Match the core: the base range starts at the active queue
> +	 * count, not at q_params.num_qps, which can lag behind.
> +	 */
> +	netdev_stat_queue_sum(netdev,
> +			      netdev->real_num_rx_queues, nic_dev->max_qps,
> +			      stats_rx,
> +			      netdev->real_num_tx_queues, nic_dev->max_qps,
> +			      stats_tx);
> +}
> +
> +static const struct netdev_stat_ops hinic3_stat_ops = {
> +	.get_queue_stats_rx  = hinic3_get_queue_stats_rx,
> +	.get_queue_stats_tx  = hinic3_get_queue_stats_tx,
> +	.get_base_stats      = hinic3_get_base_stats,
> +};
> +
>  void hinic3_set_netdev_ops(struct net_device *netdev)
>  {
>  	netdev->netdev_ops = &hinic3_netdev_ops;
> +	netdev->stat_ops = &hinic3_stat_ops;
>  }

[Severity: Medium]
This isn't in the hunk itself, but it came up while looking at the tx
counters being exported here. hinic3_xmit_frame() in hinic3_tx.c
counts carrier-down drops twice in tx_dropped.

When netif_carrier_ok(netdev) is false, the code jumps to err_drop_pkt.
That path increments txq->txq_stats.dropped and then falls through
into err_qid_out, which also calls dev_core_stats_tx_dropped_inc().

dev_get_stats() first calls hinic3_get_stats64(), which sums
txq_stats->dropped into stats->tx_dropped. It then adds
core_stats->tx_dropped on top. So every packet dropped because the
carrier is down shows up twice in the tx_dropped reported by
ip -s link.

Which counter is meant to own these drops? If the per-queue counter is
the intended one, err_drop_pkt could free the skb and return without
falling into err_qid_out. The core stats increment would then remain
only for the invalid queue id path. Or is there a reason both counters
need to be bumped for the same packet?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796460256.git.gongfan1%40huawei.com
