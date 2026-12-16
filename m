Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447282;
	b=QZB0n8/bVAeYP1rUmWMlrbRer0oPf583rHDab+HQkK/lO1n5Vp2vFVhsX7coczNzTrjs
	 WFDMg8UOTZxlrmQYiYEBugKdVsXNRIK/HrSzTWyPhtU6HLMOp3QyTUVCMHobyHy86QZA5
	 BlRKbJenJxk9O9fKzCsHyQySCz/97thj/lDvpvZoBtFWJlbWQnnX36qL7wDvnKDf8Ys/Z
	 X/DMM8d/dn3NvaYn9m4vXoXQToTgXUdjGNFppKdsRQyTFScWwbcY7xO+GuoFpYaxO5/4P
	 AbHOgMlnwEo8bg6OT6I7hjVwR8y/OCvXrw6Hacdh3ANTCjEMl6w48OEOdXgzyp85daA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447282;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9E2xflsE/EkYBTw+4oFABFCOFSkbLq3iHHT1Xae0sUY=;
	b=thM4Xhbxu1fA8A/F1jU51V8tEIQwKBqKQz1QOexPbNY5ZW6zeyX7cF4eTM0oKrKui78z
	 UvZ3e8aXzA5IZdYTnbiH4uQHKlTuHKo0VE+cGDGsjEgAf6uSXw2PES1UO8oFe5xHqOoav
	 Bl0RYz5XtXOxquyZc9HX0aJ8mCTeU1+juhcIbqO75aQSMLD7CbrT+3SAyZCI7PoZqvCQm
	 xff/j+BJ6Wc4paTFIleyCpDvf6OyQDnX9DkS9jC8JYaThPBBR0Fkw3wKuH/y7P1hhJ3Mx
	 yos8scuqPElFuxPUgZTR2biB8GU41HfMVZNMLIl0K0Izydr/HVZid5OqlgsnJlj4roA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh5zw3us;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AF0606A327;
	Wed, 16 Dec 2026 18:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh5zw3us
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6B31F00936;
	Wed, 16 Dec 2026 18:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447282;
	bh=9E2xflsE/EkYBTw+4oFABFCOFSkbLq3iHHT1Xae0sUY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Jh5zw3uskOY1poZ7HNL3piSqO7y27imTmcC+eNRqplLbu4zLiHmUUgjn9eXZnH04i
	 jbl8XU73F+ESEUm1BQCN4pIlEziYy6kdAlTntCCulfl7dFvHXFv67xM7BPi6lwRPVs
	 V0abHPLUG0menk7QS9NtkmBAVIsbBBf9Xd79Qy8kfMfFFVstvxb25a4gtQzUx5/ltn
	 EknY5BMXYAU3H7InGVjZJXRQVnLMSLhlnr74WyuSypg35vBhaLwm3RR7vM7UsXCYoV
	 CSGrRZ13A55aJxzfS+WeoYEscVoLPSC1U3vWHjjA8xXMemswoiK+CiSOSpsl9JYxJ/
	 uWBDwXvATUasQ==
Subject:
 Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 18:54:40 +0000
Message-ID: <179744728053.3136.5983795390339355853@kernel.org>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 8 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The CS7542_ETHERNET Kconfig entry says `depends on
  ARCH_CORTINA_ACCESS || COMPILE_TEST`, but `config ARCH_CORTINA_ACCESS`…
- [Medium] The driver depends on a "CS7542 global reset controller" that
  supplies seven exclusive resets (ni, fe, tm, sch, qm, dma, xram).
- [Medium] cs_ne_probe_port() advertises all four RGMII variants through
  phy_interface_set_rgmii(), and the binding allows rgmii, rgmii-id,…
- [Medium] cs_ne_drain() calls reset_control_status() for the NI, DMA and
  QM resets and returns any negative value as a hard error.
- [Medium] In cs_ne_rx_poll(), any descriptor the parser rejects sets
  port->rx_fault permanently.
- [Medium] The commit message says "A descriptor can be visible before
  the DMA writes reach DDR." The only guard against reading too early is…
- [Medium] cs_ne_start_xmit() pads in software only to CS_NE_TX_MIN_LEN
  (24 bytes), and only on the linearized path (`if (total <…
- [Medium] net: cortina: DMA_FROM_DEVICE discards __GFP_ZERO in
  cs_ne_rx_refill()
- [Low] cs_ne_check_reserved_memory() accepts only a reserved region
  whose base is exactly 0x1c000000 and whose size is exactly SZ_64M.
- [Low] When cs_ne_drain() or cs_ne_assert_resets() fails during
  teardown, cs_ne_hw_cleanup() sets ne->dma_pinned and returns.

--

net: cortina: Add CS7542 CPU network datapath

This adds a driver for the Cortina CS7542 network engine. It has three
GMACs driven through phylink, per-port RX NAPI that copies from
queue-manager DMA pools, and a shared coherent TX ring. It also sets up
the FE, scheduler and traffic manager blocks so that traffic reaches the
CPU by ingress port.

> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/cortina/Kconfig
> index aaf9e294b70b9..b933adf608ad2 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,18 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
>  
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST

[Severity: Medium]
Is ARCH_CORTINA_ACCESS defined anywhere? A tree-wide grep for
ARCH_CORTINA finds only this depends line, so Kconfig treats the symbol
as n.

That leaves COMPILE_TEST as the only way to enable CS7542_ETHERNET. On a
real CS7542 configuration the driver can't be selected without it.

The commit message says "Allow compiler coverage on other architectures
via COMPILE_TEST", which suggests native builds work without it. Should
this depend on an existing platform symbol, or should the series add
ARCH_CORTINA_ACCESS?

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ethernet/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..9f2331ee21eb9
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c
> @@ -0,0 +1,2225 @@

[ ... ]

> +static int cs_ne_check_reserved_memory(struct cs_ne *ne)
> +{

[ ... ]

> +	/* Only the 512 MiB DDR layout is currently verified on CS7542. */
> +	if (!rmem || !no_map || rmem->base != 0x1c000000 || rmem->size != SZ_64M)
> +		return dev_err_probe(ne->dev, -EINVAL, "unsupported QM DDR reservation\n");
> +	return 0;
> +}

[Severity: Low]
Should the binding document this fixed base and size?

In cortina,cs7542-ethernet.yaml, memory-region has only maxItems: 1 and
a description. cs_ne_check_reserved_memory() rejects anything except a
no-map region at exactly 0x1c000000 with size SZ_64M. A DT that passes
dt_binding_check can therefore still fail probe with -EINVAL.

[ ... ]

> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +	while (!fault && !READ_ONCE(port->rx_fault) && rd != wr && done < budget) {
> +		/* The producer can advance before DMA reaches DDR. Wait once
> +		 * for the whole snapshot. Later arrivals get their own deadline.
> +		 */
> +		if (!port->rx_batch_due) {
> +			port->rx_batch_end = wr;
> +			port->rx_batch_due = ktime_add_us(ktime_get(), CS_NE_RX_SETTLE_US);
> +		}
> +		if (ktime_before(ktime_get(), port->rx_batch_due)) {
> +			retry_at = port->rx_batch_due;
> +			break;
> +		}

[Severity: Medium]
Is the 16us CS_NE_RX_SETTLE_US deadline a guaranteed hardware bound?
The commit message says "A descriptor can be visible before the DMA
writes reach DDR". This timer is the only thing that orders the producer
pointer against the buffer contents.

Once the deadline passes, cs_ne_rx_packet() copies the data through
cs_ne_rx_buf_cpu() and skb_put_data()/memcpy().
dma_sync_single_range_for_cpu() only handles caches, so the copy gets
whatever is in DDR at that moment.

Only the first mapping in cs_ne_rx_refill() uses __GFP_ZERO. Recycled
buffers are not cleared, so cs_ne_rx_recycle() returns them to the QM
still holding the previous packet's bytes.

If a DMA write lands after 16us, for example under AXI or QM contention,
could the new skb be built partly from an earlier packet's payload from
the same pool? That packet could have been meant for another socket or
netns.

[ ... ]

> +		port->rx_owned_polls = 0;
> +		next = FIELD_GET(XR_NEXT_LINK, w1);
> +		if (!cs_ne_rx_in_ring(port, next) || next == rd) {
> +			fault = true;
> +			break;
> +		}
> +		if (cs_ne_rx_distance(port, rd, next) > cs_ne_rx_distance(port, rd, wr)) {
> +			fault = true;
> +			break;
> +		}
> +		units = (next > rd ? next : port->rx_end) - rd;
> +		if (!cs_ne_rx_packet(port, desc, w1, units * 8, &recycled)) {
> +			fault = true;
> +			break;
> +		}

[ ... ]

> +	if (fault && !READ_ONCE(port->rx_fault)) {
> +		WRITE_ONCE(port->rx_fault, true);
> +		DEV_STATS_INC(port->ndev, rx_fifo_errors);
> +		netdev_err(port->ndev, "RX stopped at rd=%#x wr=%#x next=%#x; rebind required\n",
> +			   rd, wr, next);
> +	}

[Severity: Medium]
Can one unexpected descriptor permanently disable RX on this port?

Every rejection from cs_ne_rx_packet() latches rx_fault. That covers
HDRE_CPU_HEADER_HI being clear, nbufs > CS_NE_RX_MAX_BUFS, desc_len too
short for the buffer list, and a failed cs_ne_rx_claim().

After that, cs_ne_rx_irq(), cs_ne_rx_retry_timer() and cs_ne_rx_rearm()
never schedule NAPI again. cs_ne_open() returns -EIO while rx_fault is
set. Recovery needs an engine rebind, which unregisters all three
netdevs.

On wrap, units is cut short at rx_end:

    units = (next > rd ? next : port->rx_end) - rd;

If the hardware lets descriptor contents wrap past rx_end, a descriptor
near the end of the ring would fail this check in cs_ne_rx_packet():

	if (nbufs > CS_NE_RX_MAX_BUFS ||
	    desc_len < CS_NE_RX_BUF_ADDR + nbufs * sizeof(u32))
		return false;

The commit message documents this as intended ("An invalid descriptor
stops that RX ring until rebind resets the engine"). Ring position and
frame contents depend on remote traffic, though.

Would it be safer to drop and recycle a malformed frame when its buffer
list can still be trusted, instead of stopping the ring?

[ ... ]

> +static void cs_ne_tx_desc(__le32 *desc, int port_id, dma_addr_t dma,
> +			  u32 len, u32 total, bool sof, bool eof)
> +{
> +	u32 word0, word3;
> +
> +	word3 = TX_LSO_SEGMENT_EN | CS_NE_MAX_PKT_LEN;
> +	if (eof && total < CS_NE_MIN_PKT_LEN)
> +		word3 |= TX_LSO_IP_LENFIX_EN;

[ ... ]

> +static netdev_tx_t cs_ne_start_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{

[ ... ]

> +	total = skb->len;
> +	if (skb_is_nonlinear(skb) && !skb_has_frag_list(skb) &&
> +	    skb_shinfo(skb)->nr_frags <= CS_NE_TX_MAX_FRAGS &&
> +	    skb_headlen(skb) >= ETH_HLEN && total >= CS_NE_TX_MIN_LEN) {
> +		nfrags = skb_shinfo(skb)->nr_frags;
> +		head_len = skb_headlen(skb);
> +	} else {
> +		if (skb_linearize(skb))
> +			goto drop;
> +		if (total < CS_NE_TX_MIN_LEN) {
> +			if (skb_padto(skb, CS_NE_TX_MIN_LEN))
> +				goto account_drop;
> +			total = CS_NE_TX_MIN_LEN;
> +		}
> +		head_len = total;
> +	}

[Severity: Medium]
Do the zeroes from __GFP_ZERO actually reach DDR before the engine
owns the page? The commit message says "Zero RX pages before their
first mapping". On a non-coherent ARMv7 system, though, the zeroes
written by alloc_page() are still sitting in dirty write-back cache
lines at this point.

dma_map_page() with DMA_FROM_DEVICE goes through
arch_sync_dma_for_device(). On arm that calls v7_dma_map_area() and
then outer_inv_range(), and for DMA_FROM_DEVICE v7_dma_map_area()
branches to v7_dma_inv_range(). This buffer is a whole page, so both
ends are cache-line aligned and no line gets cleaned first. The dirty
zero lines are simply invalidated, and DDR keeps whatever the previous
owner of the page left there.

As far as I can see the CS7542 binding has no dma-coherent property,
so this is the path the driver takes on the target SoC.

It matters in the same case the CS_NE_RX_SETTLE_US delay tries to
cover. Suppose the engine writes fewer bytes than HDRE_PKT_SIZE
reports, or a write has not landed when cs_ne_rx_poll() decides to
copy. dma_sync_single_range_for_cpu() and cs_ne_rx_copy() would then
read stale page contents rather than zeroes. On the first use of a
buffer that is whatever kernel or user data was in the page before
it was freed.

If the zeroing is meant to be a guarantee, could the RX buffers be
mapped DMA_BIDIRECTIONAL, so that the map cleans the zeroed lines to
memory? If so, cs_ne_rx_buf_cpu(), cs_ne_rx_recycle() and
cs_ne_rx_cleanup() would need to use the same direction. If the
driver does not actually rely on the zeroing, should that sentence
come out of the commit message?

[Severity: Medium]
What happens to frames shorter than ETH_ZLEN here?

Software pads only to CS_NE_TX_MIN_LEN (24 bytes), and nonlinear skbs of
24 bytes or more are not padded at all. An ARP (42 bytes) or a small UDP
datagram therefore reaches the LSO DMA with its real length.

The only handling of short frames is TX_LSO_IP_LENFIX_EN in
cs_ne_tx_desc(), and nothing explicitly enables MAC auto-padding.

If the hardware doesn't pad, will the link partner drop these runts? If
it pads from stale FIFO or buffer contents, could data from earlier
frames leak onto the wire?

Would padding to ETH_ZLEN in software with eth_skb_pad() or
skb_put_padto() remove the dependency on how the hardware behaves?

[ ... ]

> +static void cs_ne_port_hw_init(struct cs_ne_port *port)
> +{
> +	struct cs_ne *ne = port->ne;
> +	int p = port->id;
> +
> +	ni_rmw(ne, NI_ETH_INT_CONFIG1,
> +	       NI_INT_CFG_GE_MASK(p) | NI_PHY_MODE_GE(p) | NI_RMII_CLKSRC_GE(p) |
> +	       NI_TX_USE_GEFIFO_GE(p) | NI_INV_CLK_OUT_GE(p),
> +	       NI_INT_CFG_GE(p, NI_INT_CFG_RGMII_1000) | NI_TX_USE_GEFIFO_GE(p));

[ ... ]

> +static void cs_ne_mac_config(struct phylink_config *config, unsigned int mode,
> +			     const struct phylink_link_state *state)
> +{
> +}

[Severity: Medium]
How does the MAC handle the rgmii-id, rgmii-rxid and rgmii-txid modes?
cs_ne_probe_port() advertises all four RGMII variants via
phy_interface_set_rgmii(), but nothing reads port->interface after
probe.

cs_ne_port_hw_init() writes the same NI_ETH_INT_CONFIG1 value for every
mode. cs_ne_mac_config() is empty. cs_ne_mac_link_up() sets only speed,
duplex and NI_TX_INTF_LP_TIME_GE.

With a PHY attached, phylib applies the delays. On a fixed-link port
nothing does. The binding example uses exactly that setup:
phy-mode = "rgmii-id", the comment "The PCB adds no RGMII clock delays",
and a 1000/full fixed-link.

Should the MAC program internal delays for these modes, or reject them,
so that a fixed-link port doesn't quietly run at 1000 Mb/s with no clock
skew?

[ ... ]

> +static int cs_ne_drain(struct cs_ne *ne)
> +{
> +	int ni, dma, qm, i, ret;
> +	u32 head, val;
> +
> +	ni = reset_control_status(ne->resets[CS_NE_RST_NI].rstc);
> +	if (ni < 0)
> +		return ni;

[Severity: Medium]
What happens if the reset provider doesn't implement the .status op? In
that case reset_control_status() returns -ENOTSUPP:

drivers/reset/core.c:reset_control_status() {
    ...
	if (rcdev->ops->status)
		return rcdev->ops->status(rcdev, rstc->id);

	return -ENOTSUPP;
}

cs_ne_probe() calls cs_ne_drain() before it asserts any reset, so every
probe would fail with "drain network engine".

Could there be a fallback, such as asserting the resets without querying
their status? If .status is a hard requirement for the CS7542 reset
controller, could that be documented? The commit message, the Kconfig
help and the binding don't mention it.

[ ... ]

> +/* Retain the device and mappings if the engine could not be stopped. */
> +static void cs_ne_context_release(void *data)
> +{
> +	struct cs_ne *ne = data;
> +
> +	if (ne->dma_pinned) {
> +		get_device(ne->dev);
> +		dev_err(ne->dev, "DMA shutdown failed, retaining allocations until reboot\n");
> +		return;
> +	}
> +	kfree(ne);
> +}

[ ... ]

> +	if (ne->hw_active) {
> +		ret = cs_ne_drain(ne);
> +		if (ret) {
> +			ne->dma_pinned = true;
> +			dev_err(ne->dev, "failed to drain network engine: %d\n", ret);
> +			return;
> +		}
> +	}

[Severity: Low]
Does the get_device() in cs_ne_context_release() keep the DMA context
alive? It pins the struct device, but device_unbind_cleanup() still runs
after devres:

drivers/base/dd.c:device_unbind_cleanup() {
    ...
	devres_release_all(dev);
	arch_teardown_dma_ops(dev);
	kfree(dev->dma_range_map);
    ...
}

On IOMMU-backed platforms (on ARM32, arch_teardown_dma_ops() tears down
the IOMMU mapping), this would remove translations the engine may still
be writing through. The MMIO mappings and the exclusive reset handles
are released as well.

That doesn't quite match the commit message's "A failed drain or reset
retains live mappings until reboot".

The skbs left in txq->bufs[] on this path are also never freed. Could
they keep sk_wmem_alloc charged forever, so that their sockets and
network namespaces are never released?

[ ... ]

> +	for (i = 0; i < CS_NE_NUM_RESETS; i++)
> +		ne->resets[i].id = cs_ne_reset_names[i];
> +	ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "exclusive engine resets\n");

[Severity: Medium]
Where does the provider for these seven exclusive resets come from?
There is no CS7542 or CS752x driver under drivers/reset/, so this call
would defer forever or fail on every probe.

The binding example in cortina,cs7542-ethernet.yaml includes
<dt-bindings/reset/cortina,cs7542-reset.h> and uses CS7542_RESET_*
constants. Only include/dt-bindings/reset/cortina,gemini-reset.h exists.
Won't dt_binding_check fail on the example?

The commit message only says "The driver needs the CS7542 global reset
controller". If that controller is in a separate series, could the
commit message name it as a prerequisite?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b%40gmail.com
