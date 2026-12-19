Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723478;
	b=ZRHKx9ZcaQJQN4KwwMPttHFTb6UgFMh5BudBKsW62XhphMF1j86CVMyo6sDSiypccqM6
	 ZOjaqx7RVNVP/qn55ZZ3jLk4CAVJEkK/IunoI3PnmSuAQxv+PuVVO0L1idvlmU83EklEX
	 aYwTWJdPDfFvVbeabYahrJYZ+aV05AhmIPRTVz81Qf2uoDomnRHP56AtDOdUyJOvnX1uo
	 gxkAmKB9+Mgh8yHLWcl7TRgYWsfLu+kaPdYPIfTQyzXCIAAhEXnUp5LtWlz2qpeCAZS2l
	 adThRYWhqZysU13iKkD72y6cMIbFHkB5oioy/mRhVEdB5Lrf0Or9dNwWUpTraeOAxrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723478;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8lgMB5EouMQmTtLY5pUkum4lSVa86nyPnZa9bVEgy7M=;
	b=Strj1UYvMcTr7Cp6/HiJMRSCpVF/sL5Cw0/NBxwlouU86Rp6GRgyV3v7aVfqLliJTQf4
	 4QPEWTs3nNtJa6ctfcAfMfoXB9/shXCyxJOxSb4Jv6cvgb5Jz3E+JDVN1k3kbYRhHCLB6
	 z8ftpgOUuqakMKt+cJoYj5Rg1b6TvyYd4OtrHcirbnTK7yeuFoB0sDEhmWDGBiaZj21HO
	 9dCrKkBm2qRJdELV4FatB5daFib6B1kr7YOLVBGrn9oBk4Fh50KG7BYJMo8LzekHjX0ht
	 kuFv71Ouek8zRniJxl2d6cZXQkSrPOYLkCv96pD+ZH0axjH9geURDNkHjXDXwlV2Vdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPvAneEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D52606A334;
	Sat, 19 Dec 2026 23:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPvAneEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FBA71F000DD;
	Sat, 19 Dec 2026 23:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723477;
	bh=8lgMB5EouMQmTtLY5pUkum4lSVa86nyPnZa9bVEgy7M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LPvAneEmEVKl/6mDuOGhP2u1MqCtx16WplUg7NwrupLmPboDCUAvL9OrKJpy7vil7
	 WMAWOGAnyBN57692+0IznQRxs5ei/eJJCg7wg12l/qnu5h6CubO47uX10razsu+WPK
	 9Mz6fq2wfDjK3RE2HFT3xOe2BR/s9M7FhaUhhhwTgzPJt1+Aim9HW4bsChncZkJSjS
	 txaixteDftvth0SkZthNRNg0mCLAev48WjgSuiPcnXryh3HvbnnLN/EV8cNPIJR2Hn
	 9TrJtJeQu9rYY/0jN1s2PshZFYOIFAyBcrfphmn2cL/WiJGYJonegJdE9UOoWOL3Q0
	 9Ajw/18h/VzLg==
Subject: Re: [PATCH net-next v5 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, rajashekar.hudumula@broadcom.com,
 william.zhang@broadcom.com, anand.gore@broadcom.com, kursad.oney@broadcom.com,
 rafal@milecki.pl, linux@armlinux.org.uk,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Sat, 19 Dec 2026 23:37:56 +0000
Message-ID: <179772347610.3147.3513912970013222865@kernel.org>
In-Reply-To: <20261216214012.273316-3-wafgo01@gmail.com>
References: <20261216214012.273316-3-wafgo01@gmail.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When sysport_dma_stop() fails, sysport_stop() and the err_dma
  path of sysport_open() call sysport_leak_rings().
- [Medium] The driver never programs a receive-buffer length for the RDMA
  engine.
- [Medium] The TX DMA stop sequence can time out, and once it does the
  port cannot be recovered.
- [Low] In bcmbca_sysport_probe()
  (drivers/net/ethernet/broadcom/bcmbca_sysport.c:1160) the driver tells…
- [Low] bcmbca_sysport_probe()
  (drivers/net/ethernet/broadcom/bcmbca_sysport.c:1173) calls…
- [Low] The comment on RSB_STATUS_LEN
  (drivers/net/ethernet/broadcom/bcmbca_sysport.c:145) says the hardware…

--

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This adds a new driver for the SYSTEMPORT Ethernet controller found in
BCM47622 family SoCs. It reuses unimac.h from bcmsysport but has its own
DMA handling: DDR descriptor rings, a 32 byte RX status block in front of
each frame, and TX completion written by hardware to memory. Only one RX
queue and one TX ring are used.

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..8ba0dbb34a2a9
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> @@ -0,0 +1,1230 @@

[ ... ]

> +#define RSB_LEN				32
> +/* RBUF_4B_ALGN: 2 bytes after the RSB, IP header 4 byte aligned */
> +#define RX_PAD				2
> +#define RSB_STATUS_LEN			GENMASK(31, 18)	/* RSB + frame, no FCS */

[Severity: Low]
This isn't a bug, but the comment says the length field covers RSB + frame.
sysport_rx_poll() treats it as RSB + pad + frame:

	len -= RSB_LEN + RX_PAD;	/* no FCS */

Both length checks in sysport_rx_poll() also include RX_PAD.

Should the comment read "RSB + pad + frame, no FCS"?

[ ... ]

> +/* DMA did not stop and can still write to the rings, leak them */
> +static void sysport_leak_rings(struct bcmbca_sysport *priv)
> +{
> +	unsigned int i;
> +
> +	/* keep the data, but do not pin the sockets */
> +	for (i = 0; i < TX_RING_SIZE; i++)
> +		if (priv->tx_slots[i].skb)
> +			skb_orphan(priv->tx_slots[i].skb);
> +	memset(priv->rx_slots, 0, sizeof(priv->rx_slots));

[Severity: Medium]
skb_orphan() only runs the destructor and clears skb->sk:

include/linux/skbuff.h:skb_orphan() {
	if (skb->destructor) {
		skb->destructor(skb);
		skb->destructor = NULL;
		skb->sk		= NULL;
    ...
}

It does not drop skb->_nfct or the skb extensions. The dst is already
released by __dev_queue_xmit() under the default IFF_XMIT_DST_RELEASE,
which leaves conntrack and the extensions.

On a router WAN port most of these TX skbs are forwarded and hold a
conntrack reference. Can each of the up to 511 leaked skbs pin an nf_conn
forever?

If so, nf_conntrack_cleanup_net_list() keeps looping back to
i_see_dead_people while the count is non-zero:

net/netfilter/nf_conntrack_core.c:nf_conntrack_cleanup_net_list() {
    ...
		if (atomic_read(&cnet->count) != 0)
			busy = 1;
    ...
}

That would make rmmod nf_conntrack spin forever. The same would happen
when deleting a netns that holds this device, which also blocks later
netns cleanup.

Would calling nf_reset_ct() and skb_ext_reset() next to skb_orphan() avoid
this?

[ ... ]

> +	sysport_rmw(priv, RDMA_CONTROL, RDMA_EN | RDMA_RING_CFG,
> +		    RDMA_RING_CFG_DDR_DESC);
> +	sysport_writel(priv, 0, RDMA_CINDEX(0));
> +	sysport_writel(priv, lower_32_bits(priv->rx_ring_dma),
> +		       RDMA_DDR_DESC_RING_START_LO(0));
> +	sysport_writel(priv, upper_32_bits(priv->rx_ring_dma),
> +		       RDMA_DDR_DESC_RING_START_HI(0));
> +	sysport_writel(priv, RX_RING_ORDER, RDMA_DDR_DESC_RING_SIZE(0));
> +	sysport_writel(priv, LOCRAM_RING_EN |
> +		       FIELD_PREP(LOCRAM_RING_SIZE, LOCRAM_RING_SIZE_VENDOR),
> +		       RDMA_LOCRAM_DESCRING_SIZE(0));
> +	sysport_writel(priv, FIELD_PREP(RDMA_INTR_TIMEOUT, RX_COAL_TIMEOUT) |
> +		       FIELD_PREP(RDMA_INTR_THRESH, RX_COAL_FRAMES),
> +		       RDMA_BUFDONE_INTR_CFG(0));

[Severity: Medium]
How does the RDMA engine learn the size of each RX buffer? None of the
writes in sysport_hw_init() carries a buffer length. The RX descriptor
filled in by sysport_rx_post() only has addr and status.

sysport_rx_alloc() maps exactly RX_BUF_SIZE bytes, and skb_shared_info
sits right behind the mapped window. sysport_rx_poll() relies on the
hardware splitting frames at the buffer boundary.

bcmsysport programs this length explicitly for the same UniMAC/RBUF:

drivers/net/ethernet/broadcom/bcmsysport.c:bcm_sysport_init_rx_ring() {
    ...
	rdma_writel(priv, priv->num_rx_bds << RDMA_RING_SIZE_SHIFT |
			  RX_BUF_LENGTH, RDMA_RING_BUF_SIZE);
    ...
}

Here the boundary would be whatever the reset default or CFE left. The
probe comment notes that CFE leaves RX DMA running.

If that boundary is below 2044 bytes (32 byte RSB + 2 byte pad + 2010 byte
frame at max_mtu), would full-size frames be split and dropped as
rx_length_errors?

If it is above 2048, is the UMAC_MAX_FRAME_LEN truncation the only thing
that keeps DMA writes out of skb_shared_info? At SYSPORT_MAX_MTU that
leaves no margin.

If the buffer size is fixed in hardware for this RDMA generation, could a
comment say so?

[ ... ]

> +static int sysport_stop(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +	phylink_stop(priv->phylink);
> +	phylink_disconnect_phy(priv->phylink);

[ ... ]

> +	/* a pause frame can stall TDMA, reset UniMAC before draining */
> +	sysport_umac_reset(priv);
> +	if (sysport_dma_stop(priv))
> +		sysport_leak_rings(priv);
> +	else
> +		sysport_free_rings(priv);
> +	return 0;
> +}

[Severity: Medium]
In sysport_stop() the MAC TX path is disabled before TDMA is stopped:

sysport_stop()
  phylink_stop()
    sysport_mac_link_down()   clears CMD_TX_EN | CMD_RX_EN
  sysport_umac_reset()        pulses CMD_SW_RESET, TX stays off
  sysport_dma_stop()          clears TDMA_EN, polls TDMA_DISABLED for 10 ms

bcm_sysport_stop() in bcmsysport.c drives the same UniMAC/TBUF. It
disables TDMA first and drains while MAC TX is still enabled:

	/* Wait for a maximum packet size to be drained */
	usleep_range(2000, 3000);

It clears CMD_TX_EN only after that, and its enable/disable polls wait
much longer than 10 ms.

Can TDMA get stuck mid-packet here because the MAC is already disabled?
Could it also need more than 10 ms to drain at 10 Mbps, or while the
partner is asserting pause?

If sysport_dma_stop() times out, the rings are leaked while the ring
start, CSB address and ring enable registers still point at them. The
next sysport_open() runs the same sequence before sysport_hw_init() ever
issues the TOPCTRL flush:

	/* a pause frame can stall TDMA, reset UniMAC before draining */
	sysport_umac_reset(priv);
	ret = sysport_dma_stop(priv);
	if (ret)
		return ret;

Once this happens, does the interface stay unusable until reboot? The
enable polls in sysport_hw_init() use the same 10 ms bound.

[ ... ]

> +static const struct ethtool_ops sysport_ethtool_ops = {
> +	.get_link		= ethtool_op_get_link,
> +	.get_link_ksettings	= sysport_get_link_ksettings,
> +	.set_link_ksettings	= sysport_set_link_ksettings,
> +};

[Severity: Low]
bcmbca_sysport_probe() advertises MAC_SYM_PAUSE | MAC_ASYM_PAUSE.
sysport_mac_link_up() then applies the resolved rx_pause/tx_pause.
However, sysport_ethtool_ops has no .get_pauseparam or .set_pauseparam
hooks.

Without them, ethtool -a cannot report the pause state, and ethtool -A
cannot turn pause off while the interface is up.

The comments in sysport_open() and sysport_stop() say a pause frame can
stall TDMA. Should these hooks be wired to
phylink_ethtool_get_pauseparam() and phylink_ethtool_set_pauseparam()?

[ ... ]

> +	ndev->netdev_ops = &sysport_netdev_ops;
> +	ndev->ethtool_ops = &sysport_ethtool_ops;
> +	ndev->max_mtu = SYSPORT_MAX_MTU;
> +	netif_napi_add_weight(ndev, &priv->rx_napi, sysport_rx_poll, NAPI_WEIGHT);
> +	netif_napi_add_tx(ndev, &priv->tx_napi, sysport_tx_poll);

[Severity: Low]
This isn't a bug, but NAPI_WEIGHT is 64, the same as NAPI_POLL_WEIGHT.
Could this use netif_napi_add() and drop the private NAPI_WEIGHT define,
the way the TX NAPI already uses netif_napi_add_tx()?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216214012.273316-1-wafgo01%40gmail.com
