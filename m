Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727304;
	b=lIdMdFRBtrDkHTaVndPDIc+J4b139ebgCIvPQg/zvz6RXsT0+dQIxID0ioT5+oz2Rhcs
	 N/Hin6huoT/dVEec73obuW44Pv9SQhFcjZOc4iPKOQGJ5XhROWpCOsbGsR2aMQHTT7ZtW
	 BEYX5w5xYt76AMMtYe6uXcjTuVRYHY1JFBChDj3zzRDYlYZfoC2NQrEnec0nAtofZgiwf
	 bdQnl+xzhGijYzEDlR9XTpt3FkBTlN8CrTJVah1JnvJi5KtCoqlNl1QKKABdCu7Uu3TSA
	 di3lqxKEt+NiinQN9uBSDYF3M3VReGvrQhb5v55h/FhwPjB4cQje+bSVKYp6eVmuG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727304;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hMnhVIuICtCt+EqJiXka5YfFC2XYIX4rlUaAivbrQuI=;
	b=tf/X3fxkjqETSLY5xwu4CDk4yeP4Bdiwtqqgw/qOyQEgCLuR/ZUA3OOKHbdcr4OLTZVn
	 WPUsoIZs8hhbbYn5V9ieNJJ+bnYOa76TmJ3IyaXaMpPZVVADsRKnaZYoT6fOHXRSdGQYW
	 vu8/SgbvBzeIrbbbqZ47VJEqxk++HDD53mhL8HHNCRPnJIqvXjZhJsMvV3YlBxXvviP++
	 +K/HKWmPzsgpfVCRCo6jKR5pflX7U7DiX9W1uYK/l3M7Pt/npwL0w352Uw17tfPlggJAv
	 50hy2WyrlGFe5AxWuoZD/TJNqaUJluXJj9q8155Fo1hRCIsL9w+IQJmxnO7Z3LgYDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWVytMl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC345606A332;
	Sun, 20 Dec 2026 00:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWVytMl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD671F000DA;
	Sun, 20 Dec 2026 00:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727304;
	bh=hMnhVIuICtCt+EqJiXka5YfFC2XYIX4rlUaAivbrQuI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MWVytMl+HcpzHl+Mtf8AD2PFvsjSYe/SfmZkzBpV0bQhOMIKtR1YGdHzmOS3Za4IQ
	 Z6lA7b/y7YwpN4qHsd3y3zsawP6MJKAac4q3rJ6LMjomIzIhToHkieSQxx7BFEfhvU
	 SPLMbNJGCo9V00jwbvlKYVmBZo0kh2Hf8qu1Z0umSQ2fDl5Nqh5u3FfAmzDevOpnKk
	 cBxkCLxUuTKmnlMx2ghgEK6VE1qIVuhWAZWzGS2pOwBscKEusGnrv8Aw2nF5TG99Nq
	 3AEvO0M5YHrDoYSCeLkS49SnJYkOelfcVZfGbP7GgbGGCm91NxR8QLvVZClO+lGASR
	 0EZT9bwR0N9SA==
Subject: Re: [PATCH net-next 2/3] net: hibmcge: use coherent TX pool to avoid
 swiotlb bounce
From: netdev-bot+sashiko@kernel.org
To: shaojijie@huawei.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, shenjian15@huawei.com,
 liuyonglong@huawei.com, chenhao418@huawei.com, yangshuaisong@h-partners.com,
 ningwei15@huawei.com, fengzheng6@huawei.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:41:43 +0000
Message-ID: <179772730337.3147.5112600276152791137@kernel.org>
In-Reply-To: <20261216032654.2892229-3-shaojijie@huawei.com>
References: <20261216032654.2892229-3-shaojijie@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's root cause ('the bounce pool exhausts and
  TX stalls permanently') does not match the code, and the message…
- [Low] By default every TX frame is copied into the coherent pool on
  every platform, including ones where dma_map_single() never uses…
- [Low] The commit describes a user-visible bug: on a 32-bit DMA device,
  TX stops under high traffic because swiotlb is exhausted.
- [Low] If hbg_ring_tx_bounce_init() fails during ndo_open, every
  ring->queue[i].tx_bounce_buf stays NULL, so hbg_tx_use_bounce() is…
- [Low] priv->tx_copybreak is written with a plain store in
  hbg_ethtool_set_tunable() (ethtool context, RTNL held).
- [Low] The new u64 counter priv->stats.tx_bounce_cnt is incremented with
  a plain '++' in hbg_net_start_xmit() for every bounced frame, which by…

--

net: hibmcge: use coherent TX pool to avoid swiotlb bounce

This patch adds a pre-allocated coherent TX buffer pool to hibmcge. Outgoing
frames are copied into this pool instead of being passed to
dma_map_single(), so the 32-bit DMA device does not use swiotlb. The copy
threshold is set through the ETHTOOL_TX_COPYBREAK tunable, and a new
tx_bounce_cnt counter shows up in ethtool -S.

> The hibmcge NIC is a 32-bit DMA device, so TX dma_map_single consumes
> a swiotlb bounce buffer for every packet.  Under high traffic the
> bounce pool exhausts and TX stalls permanently.
>
> Add a pre-mapped coherent TX buffer pool (one entry per TX ring,
> sized for the maximum frame length) and memcpy each frame into it
> instead of calling dma_map_single, avoiding swiotlb consumption for
> bounced frames.  Expose the bounce count as tx_bounce_cnt via
> ethtool -S.

[ ... ]

> If the pool cannot be allocated, fall back to dma_map_single and warn,
> so the interface still works.

[Severity: Medium]
Is the "TX stalls permanently" description accurate? Before this patch, a
failed mapping in hbg_net_start_xmit() dropped the packet and the queue
kept running:

	if (unlikely(hbg_dma_map(buffer))) {
		buffer->skb = NULL;
		dev_kfree_skb_any(skb);
		return NETDEV_TX_OK;
	}

TX swiotlb slots are also released on completion through
hbg_napi_tx_recycle()->hbg_buffer_free()->hbg_dma_unmap(). So TX can hold
at most ring->len slots at once.

A permanent exhaustion would need some other long-lived holder of swiotlb
slots. hbg_ring_page_pool_init() creates the RX page_pool with
PP_FLAG_DMA_MAP on the same 32-bit device. Its pages stay mapped while
they sit in the pool or in socket queues.

Could the RX page_pool be the real consumer? If so, this patch leaves it
unaddressed.

The fallback paragraph also seems to contradict that premise. If
dma_map_single() is the path that stalls, how does falling back to it
keep the interface working?

This fallback can be reached at runtime. hbg_ring_tx_bounce_init() runs
from hbg_ring_init() on every ndo_open. It makes one contiguous
dma_alloc_coherent() of ring->len * SKB_DATA_ALIGN(max_frame_len) bytes,
which has to come from below 4 GiB. A failure only produces a dev_warn().

Two smaller wording points:

- "consumes a swiotlb bounce buffer for every packet" is only true when
  skb data is above 4 GiB and there is no IOMMU.
- "one entry per TX ring" looks like it should say one entry per TX
  descriptor.

> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c
> index 1d62ff913737c..fc2e99a21dbf1 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c

[ ... ]

> @@ -475,6 +476,38 @@ hbg_ethtool_get_rmon_stats(struct net_device *netdev,
>  	*ranges = hbg_rmon_ranges;
>  }
>
> +static int hbg_ethtool_get_tunable(struct net_device *dev,
> +				   const struct ethtool_tunable *tunable,
> +				   void *data)
> +{
> +	struct hbg_priv *priv = netdev_priv(dev);
> +
> +	if (tunable->id != ETHTOOL_TX_COPYBREAK)
> +		return -EOPNOTSUPP;
> +
> +	*(u32 *)data = priv->tx_copybreak;

[Severity: Low]
If hbg_ring_tx_bounce_init() fails during ndo_open, every
ring->queue[i].tx_bounce_buf stays NULL. hbg_tx_use_bounce() then returns
false for every frame.

Should hbg_ethtool_get_tunable() still report priv->tx_copybreak
(max_frame_len by default) in that case?

hbg_ethtool_set_tunable() also accepts new values that have no effect.
Apart from the one-time dev_warn(), userspace is told that bouncing is
active when it is not.

> +	return 0;
> +}
> +
> +static int hbg_ethtool_set_tunable(struct net_device *dev,
> +				   const struct ethtool_tunable *tunable,
> +				   const void *data)
> +{

[Severity: Low]
The commit message describes a user-visible bug, TX stopping under high
traffic, but there is no Fixes: tag. The workaround also comes bundled
with new user-visible interfaces: ETHTOOL_TX_COPYBREAK get/set_tunable
support and the tx_bounce_cnt counter in ethtool -S.

Would it make sense to send the fix to net with a Fixes: tag, and the new
ethtool interfaces to net-next separately?

The series also carries "net: hibmcge: enable HW CRC stripping and add
rx-fcs support", so it may be aimed at net-next. Even so, as posted the
fix can't be backported cleanly to stable kernels that would hit the same
stall.

> +	struct hbg_priv *priv = netdev_priv(dev);
> +
> +	if (tunable->id != ETHTOOL_TX_COPYBREAK)
> +		return -EOPNOTSUPP;
> +
> +	if (*(u32 *)data > priv->dev_specs.max_frame_len) {
> +		netdev_err(dev, "tx copybreak %u exceeds max %u\n",
> +			   *(u32 *)data, priv->dev_specs.max_frame_len);
> +		return -EINVAL;
> +	}
> +
> +	priv->tx_copybreak = *(u32 *)data;

[Severity: Low]
This plain store runs under RTNL. hbg_tx_use_bounce() reads
priv->tx_copybreak from hbg_net_start_xmit() while holding only the TX
queue lock.

The commit message says tx_copybreak can be changed while the interface
is running. Won't KCSAN report this as a data race?

The per-packet decision is cached in buffer->tx_bounced, so map and unmap
stay consistent. Still, should this be WRITE_ONCE() here, with READ_ONCE()
in hbg_tx_use_bounce() and hbg_ethtool_get_tunable()?

> +	return 0;
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
> index 536f74f0dd842..09289d29cfc47 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
> @@ -376,6 +376,7 @@ static void hbg_init_user_def(struct hbg_priv *priv)
>  	pause_param->autoneg = priv->mac.pause_autoneg;
>  	hbg_hw_get_pause_enable(priv, &pause_param->tx_pause,
>  				&pause_param->rx_pause);
> +	priv->tx_copybreak = priv->dev_specs.max_frame_len;

[Severity: Low]
hbg_net_start_xmit() already rejects frames with skb->len >
max_frame_len. With this default, hbg_tx_use_bounce() is therefore true
for every frame whenever the pool exists:

	return buffer->tx_bounce_buf && len <= priv->tx_copybreak;

Should bouncing depend on whether the platform needs it, for example via
dma_addressing_limited() or is_swiotlb_active()?

As written, systems with an IOMMU, or with all RAM below 4 GiB, also pay
for a full-frame memcpy on every packet. The commit message doesn't
describe that trade-off.

This also turns ETHTOOL_TX_COPYBREAK, normally a small-packet threshold,
into an on/off switch for avoiding swiotlb, with the maximum frame length
as the default.

>  }

> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c
> index 2ea025fd964fd..f6204cec684d8 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c

[ ... ]

> @@ -154,10 +160,17 @@ netdev_tx_t hbg_net_start_xmit(struct sk_buff *skb, struct net_device *netdev)
>  	buffer = &ring->queue[ntu];
>  	buffer->skb = skb;
>  	buffer->skb_len = skb->len;
> -	if (unlikely(hbg_dma_map(buffer))) {
> -		buffer->skb = NULL;
> -		dev_kfree_skb_any(skb);
> -		return NETDEV_TX_OK;
> +	buffer->tx_bounced = hbg_tx_use_bounce(priv, buffer, skb->len);
> +	if (buffer->tx_bounced) {
> +		memcpy(buffer->tx_bounce_buf, skb->data, skb->len);
> +		buffer->skb_dma = buffer->tx_bounce_buf_dma;
> +		priv->stats.tx_bounce_cnt++;

[Severity: Low]
This u64 counter is incremented with a plain ++ on every bounced frame,
which by default means every frame. hbg_ethtool_get_stats() reads it from
process context without any u64_stats_sync.

HIBMCGE only depends on PCI && PCI_MSI, so it can be built for 32-bit
kernels. On those kernels, can an ethtool -S reader see a torn
tx_bounce_cnt?

Existing software counters such as tx_dma_err_cnt use the same pattern.
This one is on the per-packet hot path, though, so it crosses 32-bit
boundaries much sooner.

Would u64_stats_t with u64_stats_update_begin()/u64_stats_update_end()
and u64_stats_fetch_begin()/u64_stats_fetch_retry() be a better fit here?

> +	} else {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216032654.2892229-1-shaojijie%40huawei.com
