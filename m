Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155194;
	b=eCNax24OY76CXHOp2m65FbMFXwo2MPq14RA6mOj8xm99K8OblJ6q+iPJszq57bw55WhS
	 1Dxf0qqowlRjOmsaDl36cTCSw0yhTvF4eCSsnqccqBJGMp5AjQfJGy49DWXIEMIfiP6lv
	 7CAFx7MtesD9fwgsedQVHrGR+UQMaKkpTV2Xd6YZHWshQwubhylvUrmZ0ye8p3MK5Slx9
	 qcA7SMCMkP3exe6MzbWFhM5WZCrEijmBRzc9JgC0P+/VWXKpYHPNHW/1GiXndkd111+pL
	 dWKGM3Ra78GyTMpGFeOzQ0OBbz3MRJQK5TMuNv6SrfwqoDZ65M0h4I00KTbKE51OgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155194;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z8lJAuF+/bRfG0PTUxOsor+YgAVbs/Qrx0JBTeYX06Y=;
	b=UgXHMb/U0md3nPrbVq6sx3t6QndmrByMtSzVLZakFAK3MeV1nDjLZD2tvJKZiHNyr3eU
	 tMTGQx6nrByXKI9yc/BwulzTfLiR/lS5gx9kAB878fFo5AJ4E3YsiVJUxzUu6NvBrudQH
	 BnlPjAaAlTaklW7RPoYClj8LZVvele3unP9sk5jnDrjD4jDQcFPNbefuiCS5EMjdKgtJ6
	 J45I81ffy87ymPBafv9aOd3qfTbPI9BUxfxvCXZ3HIuqiqsg9IEcGB5IhTQDlt3Idc+9q
	 LAqBsjs16PU3bp68Q3jjQ28FXckI8kcHCDkPAra788KpPzMXPi0eVFF1EWl9tsX0LVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3UJkmKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE4D606A33B;
	Thu, 24 Dec 2026 23:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3UJkmKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BC41F000D9;
	Thu, 24 Dec 2026 23:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155194;
	bh=z8lJAuF+/bRfG0PTUxOsor+YgAVbs/Qrx0JBTeYX06Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D3UJkmKvX8EkayZZYrKEy9EmwPhCeQz/e9x12sGxJ5/Y1RCcrNy3BoWaDmDwsyXWy
	 U6IsZSDmj2UZrf17Mp36iYm/0emdUusyyoqlgYkDFTicOHi2XzvQTwyBePQzs1A5uI
	 TGvgcSkayw8MK2P77D3Sn5PNJJ9ITt2GYhPi1nOvtJ3rv19joHIbhGt6lMwp2x5BE+
	 RdxMVSfG/s/soFWvzc4uzppqVEbyUXhGH6qaCC33ZIZcWcYBmRfXr3OFwNo6ABhE+e
	 N9lH4iUbfZPPcvCMC6+HTSCyPqMrkXKIrduGZxViD2qzaViWf+aRL6UFHlq9PzIclC
	 8vhOwIZZz+epA==
Subject: Re: [PATCH net-next 2/2] net: ethernet: ti: am65-cpsw: make ring
 sizes configurable via ethtool
From: netdev-bot+sashiko@kernel.org
To: a-ray2@ti.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, nm@ti.com, ssantosh@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, s-vadapalli@ti.com, u-kumar1@ti.com,
 srk@ti.com, danishanwar@ti.com
Date: Thu, 24 Dec 2026 23:33:13 +0000
Message-ID: <179815519326.179043.16090787844430974109@kernel.org>
In-Reply-To: <20261221083115.2203565-3-a-ray2@ti.com>
References: <20261221083115.2203565-3-a-ray2@ti.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In drivers/net/ethernet/ti/am65-cpsw-nuss.c,
  am65_cpsw_nuss_update_ring_size() has a fallback that can fail and…
- [Medium] am65_cpsw_nuss_init_tx_chns()
  (drivers/net/ethernet/ti/am65-cpsw-nuss.c:2312) now feeds the user-…
- [Medium] net: ti: am65-cpsw: ring resize wipes TX coalescing and
  maxrate config
- [Low] am65_cpsw_set_ringparam() (drivers/net/ethernet/ti/am65-cpsw-
  ethtool.c) returns a bare -EBUSY with no extack when…

--

net: ethernet: ti: am65-cpsw: make ring sizes configurable via ethtool

This commit adds .set_ringparam() to am65-cpsw. Users can change the
descriptor count per TX channel and per RX flow with ethtool -G while
all interfaces are down. If the new rings cannot be set up, the driver
tries to restore the previous sizes.

> diff --git a/drivers/net/ethernet/ti/am65-cpsw-ethtool.c b/drivers/net/ethernet/ti/am65-cpsw-ethtool.c
> index 98d60da7cc3ba..e6b4f430400aa 100644
> --- a/drivers/net/ethernet/ti/am65-cpsw-ethtool.c
> +++ b/drivers/net/ethernet/ti/am65-cpsw-ethtool.c
> @@ -456,9 +456,48 @@ am65_cpsw_get_ringparam(struct net_device *ndev,

[ ... ]

> +static int
> +am65_cpsw_set_ringparam(struct net_device *ndev,
> +			struct ethtool_ringparam *ering,
> +			struct kernel_ethtool_ringparam *kernel_ering,
> +			struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	/* The DMA channels are shared across interfaces, so all interfaces
> +	 * need to be down to change the number of descriptors.
> +	 */
> +	if (common->usage_count)
> +		return -EBUSY;
> +
> +	ret = am65_cpsw_nuss_update_ring_size(common, ering->tx_pending,
> +					      ering->rx_pending);
> +	if (ret)
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Failed to allocate DMA descriptors");

[Severity: Low]
Could the -EBUSY return in am65_cpsw_set_ringparam() set an extack
message? If eth0 is down but another port that shares the DMA channels,
such as eth1, is up, ethtool -G on eth0 fails with EBUSY. Nothing tells
the user that all interfaces must be down.

Is "Failed to allocate DMA descriptors" accurate for every failure here?
am65_cpsw_nuss_update_ring_size() also returns errors from
k3_udma_glue_request_tx_chn(), k3_udma_glue_request_rx_chn(),
k3_udma_glue_tx_get_irq(), k3_udma_glue_rx_get_irq(), devm_request_irq()
and k3_udma_glue_rx_flow_init(). None of those are descriptor
allocation failures.

> diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
> index f6e7f0d5ad27b..760fbfde4fd12 100644
> --- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
> +++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c

[ ... ]

> @@ -2312,7 +2309,7 @@ static int am65_cpsw_nuss_ndev_add_tx_napi(struct am65_cpsw_common *common)
>  
>  static int am65_cpsw_nuss_init_tx_chns(struct am65_cpsw_common *common)
>  {
> -	u32  max_desc_num = ALIGN(AM65_CPSW_MAX_TX_DESC, MAX_SKB_FRAGS);
> +	u32  max_desc_num = ALIGN(common->tx_desc_num, MAX_SKB_FRAGS);
>  	struct k3_udma_glue_tx_channel_cfg tx_cfg = { 0 };
>  	struct device *dev = common->dev;
>  	struct k3_ring_cfg ring_cfg = {
> @@ -2323,6 +2320,8 @@ static int am65_cpsw_nuss_init_tx_chns(struct am65_cpsw_common *common)
>  	u32 hdesc_size, hdesc_size_out;
>  	int i, ret = 0;
>  
> +	common->tx_desc_num = max_desc_num;
> +

[Severity: Medium]
Does this round tx_desc_num up to a multiple of MAX_SKB_FRAGS? ALIGN()
only works for power-of-two alignments, because it expands to
(x + (a - 1)) & ~(a - 1). MAX_SKB_FRAGS is CONFIG_MAX_SKB_FRAGS, which
defaults to 17.

With a = 17, the value stays the same when bit 4 of tx_desc_num is
clear, and grows by 16 when bit 4 is set. With this patch that gives:

  ethtool -G <dev> tx 18   reads back 34
  ethtool -G <dev> tx 31   reads back 47
  ethtool -G <dev> tx 32   reads back 32
  ethtool -G <dev> tx 100  reads back 100

The result is written back to common->tx_desc_num, and
am65_cpsw_get_ringparam() reports it as tx_pending, so users see these
values.

Two places assume real round-up behaviour: the AM65_CPSW_MAX_TX_DESC
comment ("with room for ALIGN") and the commit message ("The TX maximum
leaves room for rounding up the count").

With a non-default CONFIG_MAX_SKB_FRAGS such as 45, can the reported
tx_pending end up above the advertised tx_max_pending of
K3_RING_SIZE_MAX - 44? If so, the ioctl SRINGPARAM path checks
tx_pending > tx_max_pending. It would then reject a later
read-modify-write request that keeps the current TX size.

Was roundup() intended here, or can the rounding be dropped?

[ ... ]

> @@ -3505,6 +3504,44 @@ int am65_cpsw_nuss_update_tx_rx_chns(struct am65_cpsw_common *common,
>  	return ret;
>  }
>  
> +int am65_cpsw_nuss_update_ring_size(struct am65_cpsw_common *common,
> +				    u32 tx_desc_num, u32 rx_desc_num)
> +{
> +	u32 old_tx_desc_num = common->tx_desc_num;
> +	u32 old_rx_desc_num = common->rx_desc_num;
> +	int ret, err;
> +
> +	common->tx_desc_num = tx_desc_num;
> +	common->rx_desc_num = rx_desc_num;
> +
> +	ret = am65_cpsw_nuss_update_tx_rx_chns(common, common->tx_ch_num,
> +					       common->rx_ch_num_flows);
> +	if (!ret)
> +		return 0;
> +

[Severity: Medium]
Does this rebuild lose the per-queue TX settings the user has already
configured?

am65_cpsw_nuss_update_tx_rx_chns() starts with
am65_cpsw_nuss_remove_tx_chns(). That sets common->tx_ch_rate_msk to 0
and then calls am65_cpsw_nuss_free_tx_chns(), which does a memset() of
every struct am65_cpsw_tx_chn. Two user settings are zeroed as a
result:

  tx_chn->tx_pace_timeout, set with ethtool -C through
  am65_cpsw_set_per_queue_coalesce()

  tx_chn->rate_mbps, set through ndo_set_tx_maxrate in
  am65_cpsw_qos_ndo_tx_p0_set_maxrate()

The RX side is not cleared the same way, because
am65_cpsw_nuss_free_rx_chns() leaves rx_chns.flows[] alone. After
ethtool -G, the RX coalescing settings survive but the TX ones are
gone.

The TX rate limit also ends up inconsistent. While the interface is
down, netdev_get_tx_queue(ndev, i)->tx_maxrate still reports the old
value. On the next open, am65_cpsw_nuss_ndo_slave_open() overwrites it
with the zeroed rate_mbps. am65_cpsw_qos_tx_p0_rate_init() then skips
channels whose rate_mbps is 0.

Does that leave the previously programmed AM65_CPSW_PN_REG_PRI_CIR
values in place? If so, the hardware keeps limiting a queue that
software now reports as unlimited.

The teardown happens before the new rings are allocated. So this also
hits an RX-only change, a request that keeps the current TX size, and
a resize that fails and falls back to the old sizes. In that last case
the ring sizes are restored, but the coalescing and rate settings are
not.

am65_cpsw_set_channels() goes through the same helper. There the
number of channels changes, though. For a ring size change, users
would not expect ethtool -G to reset ethtool -C and tx_maxrate, and
the commit message does not mention it.

Should am65_cpsw_nuss_update_ring_size() save tx_pace_timeout,
rate_mbps and tx_ch_rate_msk before the rebuild and restore them
afterwards? Or should am65_cpsw_nuss_free_tx_chns() stop clearing
those fields? Could the rebuild also be skipped when neither size
actually changes?

[ ... ]

> +	/* All channels are released on failure, so set them up again with the
> +	 * old ring sizes to keep the interfaces usable.
> +	 */
> +	common->tx_desc_num = old_tx_desc_num;
> +	common->rx_desc_num = old_rx_desc_num;
> +
> +	err = am65_cpsw_nuss_init_tx_chns(common);
> +	if (!err) {
> +		err = am65_cpsw_nuss_init_rx_chns(common);
> +		if (err)
> +			am65_cpsw_nuss_remove_tx_chns(common);
> +	}
> +	if (err)
> +		dev_err(common->dev,
> +			"fallback to previous ring sizes failed: %d\n", err);
> +
> +	return ret;
> +}

[Severity: High]
What state is the device left in when this fallback also fails?

By this point am65_cpsw_nuss_update_tx_rx_chns() has already run
am65_cpsw_nuss_remove_rx_chns(), which calls
am65_cpsw_nuss_free_rx_chns():

drivers/net/ethernet/ti/am65-cpsw-nuss.c:am65_cpsw_nuss_free_rx_chns() {
    ...
	if (!IS_ERR_OR_NULL(rx_chn->desc_pool))
		k3_cppi_desc_pool_destroy(rx_chn->desc_pool);

	if (!IS_ERR_OR_NULL(rx_chn->rx_chn))
		k3_udma_glue_release_rx_chn(rx_chn->rx_chn);
}

Neither pointer is cleared, and flows[i].irq still holds IRQ numbers
that were already freed. The TX channels have also been freed, leaving
tx_chn NULL.

The fallback failure path only calls dev_err(), and usage_count is still
0. Nothing stops later users of the channels.

Can a later ndo_open then reach the freed objects?

  am65_cpsw_nuss_common_open()
    am65_cpsw_create_rxqs()
      am65_cpsw_create_rxq()
        am65_cpsw_nuss_rx_push()
          k3_cppi_desc_pool_alloc()  <- freed desc_pool
      k3_udma_glue_enable_rx_chn(common->rx_chns.rx_chn)  <- released

TX enable would also see a NULL channel.

Several paths call am65_cpsw_nuss_remove_rx_chns() again without any
validity check: am65_cpsw_nuss_suspend(), am65_cpsw_nuss_remove(), and
another set_ringparam or set_channels. For example:

	am65_cpsw_nuss_remove_rx_chns(common);
	am65_cpsw_nuss_remove_tx_chns(common);

Would that destroy and kfree() desc_pool a second time, release rx_chn
again, and call devm_free_irq() on IRQs that are already free?

There is also a nested case. Large TX rings make it likely that the
first attempt fails in am65_cpsw_nuss_init_tx_chns(). At that point RX
has already been torn down with stale pointers. If the fallback's
am65_cpsw_nuss_init_rx_chns() then fails in
k3_udma_glue_request_rx_chn(), its err label calls
am65_cpsw_nuss_free_rx_chns(). That destroys the stale desc_pool again
straight away.

set_channels() could already reach the same torn-down state through
am65_cpsw_nuss_update_tx_rx_chns(). This patch adds a trigger that
fails more easily (user-sized rings), plus a fallback that is meant to
keep the interfaces usable.

The commit message says:

    If the new rings cannot be allocated, the driver goes back to the
    old sizes.

That does not hold when the fallback fails. Should a failed fallback
leave the channels in a state that open, suspend and remove can detect,
for example by clearing the pointers in am65_cpsw_nuss_free_rx_chns()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221083115.2203565-1-a-ray2%40ti.com
