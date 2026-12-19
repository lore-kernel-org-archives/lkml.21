Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723703;
	b=v1dcfS5/CI0AqldKQkJ8OuVEoaIp6Dhb8yGNcj28xOO/nBhdnECKOaglHX0JxBuXbbf5
	 Tpo0wXpyE4/sIIooBd2wA6FG4elGNJQ+VXHEW4Hg02bny7BeYnlHzrEaP9phjnA1+4GiD
	 1mugelc77szZyhaM6D0cjLafp21wWvUoxXyStTRcQsejchcZYkzHmCVoYe45Kat39LRzx
	 1lkuZHVW+xskYSXXR67zxP1DBOqY9CBRZXqy+yJL8km9xphEgK7UUDimdaYN02Kmf+5wQ
	 Gxp5gdTvbPpN1HgcW7uGNNhp/+hOIVDijxqFBbjU+ER4dK6YxOiJHvqWOvn3X65pTEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723703;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sY67e88OilfoDWg2Y0sctf8CLL0QFz9w3zkXhBXzMYI=;
	b=ekaRqn7hkLVIs7/TDOFQbzJsF/vEKumfhpo+yN/uup5+LPFIrl6lni7ABQbp2KCKYNUQ
	 Qp4NKHxz26ZKPrQu5b82c3KD7gOJD5aHchN1GK8bTjr2fCvJclKChIcX6JShdFOhAbVM/
	 pLKXZRWxDgBeSc3D8S0FGt86/30yOFG3Xb19RVv6wQEkSo0FK4HC1xIV8VOomKx+nPuJA
	 48KHRX+UG5NYY1vwIPd7fqiCQOii/q5lXa4EG1prBoQOveLQHDS20S+8sFp7FvQvEgjgr
	 niYFX4LUvr1Fj3PaOaaECiriZd4q2QN3deXNyPfZxwxnd8iJL2mmblSoK1LDic2Z7Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY0TywMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94250606A69D;
	Sat, 19 Dec 2026 23:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY0TywMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BD8D1F000DB;
	Sat, 19 Dec 2026 23:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723703;
	bh=sY67e88OilfoDWg2Y0sctf8CLL0QFz9w3zkXhBXzMYI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AY0TywMlR4Qb4Z1fg8WGLAlYolnuBGX1V14iFFEFsHYKZeSd/cO9E2A1UzIX96Z7R
	 nzWVupyyROWnFj7f3HKdbSEIfbTR7MuYxKHsylr25KelEi93WmMGkA0591NsCNu3Eq
	 y2CCmxTj0eR9T9/+hhQqDjyfWFjbd3L/cfiFSJWjLiQMKQr2PLmfTJrzyBMHSCs+1E
	 9MKsil7dQFA3NOrjCHZ6gLMchDS9cd/0t6wxSdEN/c4yQjhfyQZE1rhd8slf27gOqL
	 nlWBiIcTFhr6P6j4cuErypVG2z6bCq/RZtpy1AOc7okVzLmWk7SfED2iDZZ5x4QgOk
	 lJNziCZWKkTtQ==
Subject: Re: [PATCH net-next V6 3/5] net/mlx5: nodnic: Add TX/RX statistics
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Sat, 19 Dec 2026 23:41:42 +0000
Message-ID: <179772370202.3147.12473251683441287292@kernel.org>
In-Reply-To: <20261218060445.2261979-4-tariqt@nvidia.com>
References: <20261218060445.2261979-4-tariqt@nvidia.com>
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

- [Low] In mlx5_nodnic_handle_recv_cqe()
  (drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c), the new RX counters…
- [Low] In mlx5_nodnic_handle_err_cqe()
  (drivers/net/ethernet/mellanox/mlx5/nodnic/en.c, line 94), every…

--

net/mlx5: nodnic: Add TX/RX statistics

This adds TX and RX packet and byte counters, plus a TX drop counter for
the xmit path, to the mlx5 nodnic driver. The counters are updated from
the data path using u64_stats_sync and reported through ndo_get_stats64.
TX completions are counted as transmitted, including completions with
error.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> index cbea731fbdd2c..fa2a789f3576a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> @@ -85,10 +85,15 @@ static void mlx5_nodnic_handle_err_cqe(struct mlx5_nodnic_cq *cq,
>  
>  	if (opcode == OPCODE_CQ_SEND_ERR) {
>  		struct mlx5_nodnic_sq *sq = &priv->sq;
> -		u16 sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
> +		struct mlx5_nodnic_tx_wqe_info *wi;
> +		u16 sq_pi;
>  
> -		mlx5_nodnic_complete_send_wqe(sq, &sq->wqe_info[sq_pi],
> -					      napi_budget);
> +		sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
> +		wi = &sq->wqe_info[sq_pi];
> +
> +		mlx5_nodnic_sq_stats_inc(&priv->sq_stats, wi);
> +
> +		mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
>  	} else {
>  		struct mlx5_nodnic_rq *rq = &priv->rq;
>  		u16 ci = wqe_counter & (rq->ring.num_entries - 1);

[Severity: Low]
In mlx5_nodnic_handle_err_cqe(), every OPCODE_CQ_SEND_ERR completion goes
through mlx5_nodnic_sq_stats_inc() and is added to tx_packets and
tx_bytes. That includes WR_FLUSH_ERR and the LOCAL_*_ERR syndromes.
mlx5_nodnic_get_stats64() never fills in tx_errors.

The RQ branch of the same handler calls mlx5_nodnic_release_rx_wqe() and
updates no counter, so rx_errors also stays 0.

The commit message says the TX behaviour is intentional. It also matches
mlx5e, which counts tx_packets at post time and exposes cqe_err only
through ethtool.

Even so, the only record of an error CQE in nodnic is the rate-limited
netdev_err(). Suppose the SQ stays in an error state after a fatal CQE and
every later WQE is flushed. Then tx_packets would keep rising as if the
queue were healthy. The lack of SQ recovery predates this patch.

Would it be worth exposing error CQE counts somewhere, for example through
tx_errors and rx_errors?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
> index 7736a1f24ea5b..58d6b033f5f67 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
> @@ -140,6 +140,11 @@ void mlx5_nodnic_handle_recv_cqe(struct mlx5_nodnic_cq *cq,
>  
>  	page_pool_dma_sync_for_cpu(rq->page_pool, page, 0, byte_count);
>  
> +	u64_stats_update_begin(&priv->rq_stats.syncp);
> +	u64_stats_inc(&priv->rq_stats.packets);
> +	u64_stats_add(&priv->rq_stats.bytes, byte_count);
> +	u64_stats_update_end(&priv->rq_stats.syncp);
> +
>  	skb = napi_build_skb(page_address(page), PAGE_SIZE);
>  	if (unlikely(!skb))
>  		goto err_recycle;

[Severity: Low]
If napi_build_skb() fails under memory pressure, mlx5_nodnic_handle_recv_cqe()
drops the frame through the err_recycle path:

err_recycle:
	mlx5_nodnic_release_rx_wqe(rq, ci);

Counting the frame in rx_packets and rx_bytes before this point is fine.
The rtnl_link_stats64 kernel-doc says rx_packets includes packets the host
dropped in the driver.

However, struct mlx5_nodnic_rq_stats has no dropped counter, and
mlx5_nodnic_update_rq_stats() never fills in rx_dropped. As a result, this
drop is not recorded anywhere. The uAPI describes rx_dropped as packets
received but not processed, for example due to lack of resources, which
fits this case.

The TX side of this patch does count its xmit failure in tx_dropped.
Should the RX side get a dropped counter that is incremented on the
napi_build_skb() failure path and reported as rx_dropped in
mlx5_nodnic_get_stats64()?

For reference, mlx5e does not count this case in rx_dropped either. It only
shows up in the ethtool-only buff_alloc_err counter.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218060445.2261979-1-tariqt%40nvidia.com
