Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175279;
	b=5SPFj/fDHVJFHMf+jcV9mNwvS5VNuYoe6lSJGRRE+tIOegaUd7P96dOT+PJiuCgOxo4Q
	 vtipnANKvSDy99u96kF2fo2HJ4PAAoWKUuOmWfuNMPxCn6TJzmWwRkVOCKkcUiOktuXla
	 zHC44LpjcgyUIMufAb1XNMO3x1uKrbKxs4UwAXD5+M3vCy0rNkMhpU3MiwnbXgLzmAJ0M
	 kWkH41Nc2Jw4Nts0dXkYC8Rb6OBdpy1TPZiKUHHsjF4bA5m3tWSREAKtcoIdKR81s48SP
	 BxR2hH6FSV5wEiCftR7Lb69E+bpSiNYm0E+TjDP32GdoJMyzxRIMzgqYPK13ArpJ47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175279;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=80zwrpJm592c5BFleW9cgWLlasBU+FXyaEaITz6WdRc=;
	b=SijGwsaL5hJZToEF1MVRPl8j6P7r6vZc4vjn71p51R1P663/m+5kF8dMFCwiLLMuERi+
	 zxcvWplTyOXQULyCx50Eg1usLdaJURx7p+f+sm65I8GqrR1idcXAiNHG3/djKIknYg05r
	 bMxD++UDvIhoGrU+Inv2tWPl6OHyzEk3GDuBcpKbY7ry2ff1CZ2LSJXHcBKUEIoLrkpVN
	 z2Nz9QI3AbIIZUJliG2dGepXhaEnH/zgfRWgRXHB9XJHUFSQxhL3XMGfM3ITbL+gGlyPJ
	 4VCpp5El2NGJKlZcmOas/D+nIJWtqaZzC/AWdsB/JVJNZNtz635Eoly6OHKrLb9dtGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFdy1Bij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBF3606A33C;
	Sun, 13 Dec 2026 15:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFdy1Bij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74501F00936;
	Sun, 13 Dec 2026 15:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175279;
	bh=80zwrpJm592c5BFleW9cgWLlasBU+FXyaEaITz6WdRc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FFdy1BijdUZsjXnlAaCST4+b13H08OTQ/ZT64HH+FASgPHEIfHHT2cdtF1bs6Nfg0
	 5nS7zGfgUbt/jj7CNb3KefWbOTSdURQrAaNMXbQzdkwMlOMopMWdnhTHDw3d/5mJP8
	 cuvcZVOQnVql4RCKc5HFegDm1sbVIsNIjJXUKfVRsb7HiKCFWBxw4REiDkYuakW/Bg
	 JNtACN5MKuYvhuWYN+B936sXRnZ8U3ZxpDF2CHfzEhaZTWsaKPx3mrD9jkVtEyG+bR
	 ADJe4nmilClDmvBca3NAZFsKcGuK2KY/mGb90Z+dcxJOaUyQWhbkG2PF2Nh/26yHWQ
	 +kM1OKE6UPB3A==
Subject:
 Re: [PATCH net-next v15 2/3] net: cortina: Add CS7542 CPU network datapath
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 15:21:17 +0000
Message-ID: <179717527748.3136.17904285689990900818@kernel.org>
In-Reply-To: <20261212-b4-cs7542-ethernet-v15-2-97afd80ff2b3@gmail.com>
References: <20261212-b4-cs7542-ethernet-v15-2-97afd80ff2b3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 8 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: cortina: leaving IFF_TX_SKB_SHARING set causes TX list
  corruption and UAF
- [Medium] The series depends on prerequisites that are not in the tree,
  even at the end of the series (dt-bindings, driver, MAINTAINERS).
- [Medium] Pause handling bypasses phylink.
- [Medium] TX skbs and their DMA mappings can stay held until the driver
  is unbound.
- [Medium] RX pool pages can leak old kernel memory into packets.
- [Medium] Any descriptor that `cs_ne_rx_packet()` rejects permanently
  stops RX on that port.
- [Medium] In `cs_ne_rx_poll()`, the tail-settle wait only applies while
  a packet is still the tail, not for a fixed time after it was…
- [Medium] Teardown frees DMA memory without waiting for the DMA engines
  to go idle.
- [Medium] `cs752x_fe_init()` reads FE_STS_GLBL and, if MEM_INIT_DONE is
  not set, only logs at dev_dbg level.
- [Low] The commit message leaves out several user-visible limitations.
- [Low] The binding does not state the reserved-memory constraints the
  driver enforces.
- [Low] `cs_ne_ni_init()` always sets the GMAC pad drive strength
  (`regmap_update_bits(ne->global, GLOBAL_IO_DRIVE_STRENGTH,…

--

net: cortina: Add CS7542 CPU network datapath

This adds a driver for the Cortina CS7542 network engine. It has three
GMACs driven through phylink, per-port RX NAPI that copies from
queue-manager DMA pools, and a shared scatter-gather TX ring that is reaped
from NAPI and an hrtimer. It also sets up the forwarding engine, scheduler
and traffic manager so that traffic is steered to the CPU by ingress port.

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
ARCH_CORTINA_ACCESS isn't defined anywhere in the tree. This depends line
is the only reference to it, and an undefined symbol evaluates to n. Can
CS7542_ETHERNET be enabled in any build other than COMPILE_TEST?

The reset provider is missing as well. cs_ne_probe() treats all seven
resets as mandatory:

    ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);
    if (ret)
        return dev_err_probe(dev, ret, "exclusive engine resets\n");

drivers/reset has no CS7542 reset provider. Wouldn't probe always defer on
real hardware?

The binding example in cortina,cs7542-ethernet.yaml depends on the same
missing pieces:

    #include <dt-bindings/reset/cortina,cs7542-reset.h>
    ...
        resets = <&global CS7542_RESET_NI>,

The only Cortina reset header in include/dt-bindings/reset is
cortina,gemini-reset.h. Does dt_binding_check fail on this example?

The commit message describes the dependency as:

  "The driver needs the CS7542 global reset provider from global-controls
  v7"

"global-controls v7" is the posting version of an unmerged series, so it
won't mean much in git history. Could the dependency be named in a way
that stays meaningful? Should this driver also wait until the reset
provider, the header and ARCH_CORTINA_ACCESS are in the tree?

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/cs752x_fe.c b/drivers/net/ethernet/cortina/cs752x_fe.c
> new file mode 100644
> index 0000000000000..c7bb549fe6572
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_fe.c
> @@ -0,0 +1,475 @@

[ ... ]

> +int cs752x_fe_init(struct device *dev, void __iomem *fe)
> +{
> +	unsigned int i;
> +	u32 val;
> +	int ret;
> +
> +	val = readl(fe + FETOP_FE_STS_GLBL);
> +	if (!(val & FE_STS_GLBL_MEM_INIT_DONE))
> +		dev_dbg(dev, "FE_STS_GLBL mem_init_done not set: 0x%08x\n",
> +			val);
> +
> +	for (i = 0; i < ARRAY_SIZE(fe_flush_tables); i++) {
> +		ret = fe_table_flush(dev, fe, fe_flush_tables[i]);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
When MEM_INIT_DONE is not set, this only logs at dev_dbg level. It then
flushes every FE table and programs the CPU route entries.

Suppose the FE's own memory init walk is still running after the reset is
released. Could it overwrite the LPB, VOQPOL, FWDRSLT, SDB and CLASS
entries written below? The CPU path would then receive no traffic, and the
only sign would be a debug message.

The QM, TM and SCH init paths in this driver all poll their init-done bits
with a timeout. Should cs752x_fe_init() do the same with FE_STS_GLBL?

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ethernet/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..c1dcbcaa6f2b2
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c
> @@ -0,0 +1,2119 @@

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
The binding describes memory-region only as:

    memory-region:
      maxItems: 1
      description: Reserved no-map DDR region used by the packet queue manager.

Here, though, the region must be no-map, start at exactly 0x1c000000 and
be exactly 64 MiB. rmem->base is never programmed into the QM, so this is
a fixed hardware layout.

Should the binding document the required base and size? As it stands, a
DT that passes schema validation with a different placement still fails
probe.

[ ... ]

> +static int cs_ne_ni_init(struct cs_ne *ne, unsigned int ports)
> +{

[ ... ]

> +	ret = regmap_update_bits(ne->global, GLOBAL_IO_DRIVE_STRENGTH,
> +				 GMAC_DS_MASK, GMAC_DS_MASK);
> +	if (ret)
> +		return ret;

[Severity: Low]
This sets the GMAC pad drive strength to its maximum on every board and
for every port. The binding has no property to choose it, and the old
value is not restored on remove.

Pad drive strength usually depends on the board (RGMII trace lengths, EMI
limits) and is normally described through pinctrl or DT. Is forcing
GMAC_DS_MASK correct for all CS7542 boards, or should the value come from
DT?

[ ... ]

> +static int cs_ne_rx_refill(struct cs_ne_port *port, int count)
> +{
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_rx_buf *buf;
> +	int ret, i;
> +
> +	for (i = 0; i < count; i++) {
> +		buf = kzalloc_obj(*buf);
> +		if (!buf)
> +			break;
> +		buf->page = alloc_page(GFP_KERNEL);

[Severity: Medium]
These pool pages are not zeroed, and they are reused for the driver's
whole lifetime.

cs_ne_rx_packet() takes the copy length from the hardware HDRE_PKT_SIZE
field, bounded only by buffer capacity. The only assurance that the DMA
data has landed is the 16 us tail settle in cs_ne_rx_poll(). The commit
message itself says the tail descriptor's DMA write "can lag the producer
pointer".

What happens if that window is ever exceeded, or the reported length is
longer than what the device wrote? Could cs_ne_rx_packet() copy bytes the
device never wrote into the skb?

On a buffer's first use those bytes would be freed kernel memory. Later
they would be data from an earlier frame. The skb then goes up the stack,
where AF_PACKET users can read it or it can be forwarded.
dma_sync_single_range_for_cpu() only deals with cache coherency here.

Would allocating this one-time pool with __GFP_ZERO at least rule out
leaking old kernel memory?

[ ... ]

> +static void cs_ne_tx_complete(struct cs_ne *ne, struct sk_buff_head *completed)
> +{
> +	struct cs_ne_txq *txq = &ne->txq;
> +	struct cs_ne_tx_buf *buf;
> +	u16 tail = txq->tail;
> +	u32 rptr;
> +	int i;
> +
> +	if (txq->fault)
> +		return;
> +	rptr = readl(ne->dma + DMA_LSO_TXQ_RPTR(0)) & DMA_PTR_MASK;
> +	/* Never consume unsubmitted descriptors or loop past the ring boundary. */
> +	if (rptr >= CS_NE_TX_DESC_NUM ||
> +	    ((rptr - tail) & (CS_NE_TX_DESC_NUM - 1)) >
> +	    ((txq->head - tail) & (CS_NE_TX_DESC_NUM - 1))) {
> +		WRITE_ONCE(txq->fault, true);
> +		cs_ne_tx_stop_all(ne);
> +		dev_err_ratelimited(ne->dev, "invalid TX completion pointer %#x\n", rptr);
> +		return;
> +	}

[Severity: Low]
A single out-of-range RPTR read latches the shared txq->fault, and nothing
ever clears it. After that, cs_ne_start_xmit() returns NETDEV_TX_BUSY and
cs_ne_open() refuses every port:

    if (READ_ONCE(ne->txq.fault))
        return -EIO;

TX is then dead on all three netdevs until the whole platform device is
unbound. The commit message only mentions the per-port RX case:

  "An invalid descriptor stops that RX ring until rebind resets the
  engine."

It also doesn't say that a rebind unregisters all three ports. Nor does it
mention that cs_ne_probe_port() disables netconsole and netpoll on every
port:

    ndev->priv_flags |= IFF_DISABLE_NETPOLL;

Could the commit message document these limitations?

[ ... ]

> +static void cs_ne_tx_arm_timer(struct cs_ne_txq *txq)
> +{
> +	if (!txq->poll_stopping && !txq->fault && txq->tail != txq->head &&
> +	    (!hrtimer_is_queued(&txq->timer) || (!txq->stopping && txq->slow_poll))) {

[Severity: Medium]
Once txq->fault is set, three things happen:

- cs_ne_tx_complete() returns before walking the ring.
- The !txq->fault test here stops the completion poll from being re-armed.
- cs_ne_open() returns -EIO.

Does that leave every skb still in the shared ring, up to
CS_NE_TX_DESC_NUM - 1 of them, holding its DMA mapping and its socket's
sk_wmem_alloc charge?

Those skbs are freed only in cs_ne_hw_cleanup() on unbind, and only when
asserting the resets succeeds:

    ret = cs_ne_assert_resets(ne);
    if (ret && ne->hw_active) {
        ne->dma_pinned = true;
        return;
    }

On the dma_pinned path they are never released.

The last-port close in cs_ne_stop() has a similar window. phylink_stop()
has already disabled the MAC through mac_link_down. cs_ne_stop() then
reaps only completions the hardware has confirmed, and relies on the
100 ms slow poll for the rest:

        spin_lock_bh(&ne->txq.lock);
        cs_ne_tx_complete(ne, &completed);
        cs_ne_tx_arm_timer(&ne->txq);
        spin_unlock_bh(&ne->txq.lock);

If RPTR stops advancing while the MAC is disabled, the remaining skbs are
held until the next open or unbind. Wouldn't that keep the owning sockets
from being freed, and stall senders blocked on wmem?

[ ... ]

> +static bool cs_ne_rx_packet(struct cs_ne_port *port, void __iomem *desc,
> +			    u32 w1, u32 desc_len, struct list_head *recycled)
> +{

[ ... ]

> +	if (desc_len < 16)
> +		return false;
> +	hdre_hi = readl(desc + 8);
> +	hdre_lo = readl(desc + 12);
> +	if (!(hdre_hi & HDRE_CPU_HEADER_HI))
> +		return false;
> +	pkt_size = FIELD_GET(HDRE_PKT_SIZE, hdre_lo);
> +	off = CS_NE_BUF_HDR_OFF + 8 + 16 + 2;
> +	dma_bytes = pkt_size > 16 ? pkt_size - 16 : 0;
> +	total = dma_bytes > ETH_FCS_LEN ? dma_bytes - ETH_FCS_LEN : 0;
> +	valid = total >= ETH_HLEN && total <= CS_NE_MAX_PKT_LEN;
> +	/* Recycle every DMA buffer, including a trailing FCS-only one. */
> +	nbufs = 1;
> +	if (dma_bytes > CS_NE_BUF_DATA_MAX - (off & 0xff))
> +		nbufs += DIV_ROUND_UP(dma_bytes - (CS_NE_BUF_DATA_MAX - (off & 0xff)),
> +				      CS_NE_BUF_DATA_MAX);
> +	if (nbufs > CS_NE_RX_MAX_BUFS ||
> +	    desc_len < CS_NE_RX_BUF_ADDR + nbufs * sizeof(u32))
> +		return false;

[Severity: Medium]
Several cases here return false rather than taking the counted rx_errors
path:

- HDRE_CPU_HEADER_HI is missing.
- desc_len is too short.
- The buffer claim fails.
- nbufs > CS_NE_RX_MAX_BUFS.

Since off & 0xff is 26, the last case covers any pkt_size above about
14326, and HDRE_PKT_SIZE is 14 bits wide. This check runs before the
valid and XR_ERROR soft-error path. So only lengths that fit in four
buffers but exceed CS_NE_MAX_PKT_LEN are treated as a soft error.

cs_ne_rx_poll() then latches the fault permanently:

        if (!cs_ne_rx_packet(port, desc, w1, units * 8, &recycled)) {
            fault = true;
            break;
        }

After that, the IRQ handler and the retry timer stop scheduling NAPI, and
cs_ne_open() returns -EIO. Only unbinding the whole device recovers.

Suppose the NI or QM hands the CPU a frame with a larger length field, for
example an oversized or jabber frame flagged XR_ERROR but carrying its
real length. Could a single frame from the link partner then disable RX
on this port permanently?

The next link has already been validated by this point. Could the driver
count the error and skip the descriptor instead?

[ ... ]

> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +		if (next == wr || cs_ne_rx_distance(port, rd, next) >
> +		    cs_ne_rx_distance(port, rd, wr)) {
> +			wr = cs_ne_rx_wr(port);
> +			if (!cs_ne_rx_in_ring(port, wr) ||
> +			    cs_ne_rx_distance(port, rd, next) > cs_ne_rx_distance(port, rd, wr)) {
> +				fault = true;
> +				break;
> +			}
> +			/* The producer may advance before the last DMA write. */
> +			if (next == wr && !port->rx_tail_due)
> +				port->rx_tail_due = ktime_add_us(ktime_get(),
> +								 CS_NE_RX_TAIL_SETTLE_US);
> +		}
> +		/* Busy poll may enter again before the timer expires. */
> +		if (port->rx_tail_due && ktime_before(ktime_get(), port->rx_tail_due)) {
> +			retry_at = port->rx_tail_due;
> +			break;
> +		}

[Severity: Medium]
The settle deadline is set only if the packet is still the tail after wr
is re-read.

The hardware might publish another packet in between; a 64 byte frame at
1 Gb/s takes about 0.7 us. The new wr then no longer equals next,
rx_tail_due stays 0, and the packet at rd is synced and copied straight
away. The same happens when the first wr snapshot already covers several
packets: only the last one ever gets the settle.

The comment above says "The producer may advance before the last DMA
write". Does a later producer update show that the earlier packet's data
write has landed?

If not, could cs_ne_rx_buf_cpu() and the copy read stale contents of a
recycled pool buffer? napi_gro_receive() would then deliver them with no
error indication.

[ ... ]

> +static void cs_ne_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +	/* Honor the fixed partner's asymmetric PAUSE policy without generating
> +	 * PAUSE. All MACs share the address prefix used for TX PAUSE.
> +	 */
> +	val |= NI_MAC_TX_FLOW_DISABLE;
> +	if (mode != MLO_AN_FIXED || duplex != DUPLEX_FULL || !port->fixed_rx_pause)
> +		val |= NI_MAC_RX_FLOW_DISABLE;

[Severity: Medium]
This ignores the rx_pause and tx_pause values phylink resolved. Instead it
uses the driver's own DT parse in cs_ne_fixed_rx_pause(). phylink already
parses the fixed-link pause and asym-pause properties into lp_advertising
in phylink_parse_fixedlink().

cs_ne_probe_port() also leaves pause out of the MAC capabilities:

    port->phylink_config.mac_capabilities = MAC_10 | MAC_100 | MAC_1000FD;

Without MAC_SYM_PAUSE or MAC_ASYM_PAUSE, phylink masks Pause and
Asym_Pause out of the supported and advertised modes. It then always
resolves rx_pause = tx_pause = false.

On the ethtool side, cs_ne_get_pauseparam() reads the MAC register
directly instead of using phylink_ethtool_get_pauseparam(). There is no
.set_pauseparam.

Doesn't that mean phylink logs and reports flow control off, while
ethtool -a shows rx pause on and the MAC acts on it? Users would also have
no way to change the setting.

Could pause go through phylink instead, by setting the appropriate
MAC_*_PAUSE capabilities and applying the rx_pause and tx_pause values
passed to mac_link_up()?

[ ... ]

> +/* All ports/IRQs/NAPI have been removed before this action runs. */
> +static void cs_ne_hw_cleanup(void *data)
> +{

[ ... ]

> +	if (ne->hw_accessible) {
> +		ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PKT_DIS_MASK,
> +		       NI_CPUXRAM_PKT_DIS_MASK);
> +		writel(0, ne->dma + DMA_LSO_TXQ_CONTROL(0));
> +		writel(0, ne->dma + DMA_LSO_TXDMA_CONTROL);
> +		readl(ne->dma + DMA_LSO_TXDMA_CONTROL);
> +	}
> +
> +	/* The entire owned NE + LSO/SSP domain stays reset through release. */
> +	ret = cs_ne_assert_resets(ne);
> +	if (ret && ne->hw_active) {
> +		ne->dma_pinned = true;
> +		return;
> +	}
> +	ne->dma_quiesced = !ret;
> +	ne->hw_active = false;
> +	cs_ne_rx_cleanup(ne);

[Severity: Medium]
Setting NI_CPUXRAM_PKT_DIS only stops new packets entering XRAM, and the
readl() only flushes the posted write. Nothing polls an idle or status bit
for the LSO DMA or the QM before the resets are asserted.

After that, the code relies only on the return value of
cs_ne_assert_resets():

- cs_ne_rx_cleanup() unmaps and frees pages still in CS_NE_RX_HW state.
- Every TX skb is unmapped and freed.
- The coherent descriptor ring is released.

What if the QM is still finishing packets it already accepted, or an AXI
transaction is in flight when the reset is asserted? Could that hang the
interconnect, or let a write already in the fabric land in a page that
has just been freed?

cs_ne_probe() has the same pattern. It asserts the resets immediately,
without first stopping and draining any NE DMA the bootloader may have
left running:

    ret = cs_ne_assert_resets(ne);
    if (ret)
        return dev_err_probe(dev, ret, "assert engine reset\n");

Should both paths wait for the DMA engines to go idle first?

[ ... ]

> @@ -0,0 +1,2119 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/etherdevice.h>
> +#include <linux/hrtimer.h>
> +#include <linux/ethtool.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/rcupdate.h>
> +#include <linux/regmap.h>
> +#include <linux/reset.h>
> +#include <linux/netdevice.h>
> +#include <linux/of.h>
> +#include <linux/of_net.h>
> +#include <linux/of_reserved_mem.h>
> +#include <linux/phylink.h>
> +#include <linux/platform_device.h>
> +#include <linux/skbuff.h>
> +#include <linux/spinlock.h>
> +#include <linux/rtnetlink.h>
> +#include <linux/sizes.h>
> +#include <linux/workqueue.h>
> +#include <linux/xarray.h>
> +
> +#include "cs752x_ne.h"
> +
> +#define CS_NE_PORTS			3
> +#define CS_NE_RX_INSTANCES		9
> +#define CS_NE_TX_INSTANCES		2
> +#define CS_NE_VOQS			112
> +#define CS_NE_CPU_VOQ_BASE		48
> +#define CS_NE_MAX_PKT_LEN		9022
> +#define CS_NE_MIN_PKT_LEN		64
> +#define CS_NE_MAX_CPU_BUFFERS		4096
> +#define CS_NE_BUF_DATA_MAX		3584
> +#define CS_NE_BUF_HDR_OFF		0x100
> +#define CS_NE_TX_DESC_ORDER		10
> +#define CS_NE_TX_DESC_NUM		BIT(CS_NE_TX_DESC_ORDER)
> +#define CS_NE_TX_MIN_LEN		24
> +#define CS_NE_TX_MAX_FRAGS		16
> +#define CS_NE_TX_TIMER_US		200
> +#define CS_NE_TX_STOP_TIMER_US		100000
> +#define CS_NE_TX_REAP_THRESH		(CS_NE_TX_DESC_NUM / 4)
> +#define CS_NE_ACCESS_TIMEOUT_US		10000
> +#define CS_NE_RX_TAIL_SETTLE_US		16
> +/* Bound immediate NAPI repolls before waiting for a DMA-owned head. */
> +#define CS_NE_RX_OWN_POLLS		4
> +#define CS_NE_HDRA_CPU_PKT		0xc30001
> +
> +#define GLOBAL_NETWORK_ENGINE_INTENABLE_0	0x074
> +#define GLOBAL_IO_DRIVE_STRENGTH		0x0b4
> +#define   GMAC_DS_MASK				GENMASK(1, 0)
> +
> +#define NI_INTF_RST_CONFIG		0x000
> +#define   NI_INTF_RST_GE_ALL		GENMASK(2, 0)
> +#define NI_ETH_INT_CONFIG1		0x004
> +#define   NI_INT_CFG_GE_MASK(p)		(GENMASK(2, 0) << ((p) * 8))
> +#define   NI_INT_CFG_GE(p, v)		((v) << ((p) * 8))
> +#define   NI_INT_CFG_RGMII_1000		2
> +#define   NI_INT_CFG_RGMII_100		3
> +#define   NI_PHY_MODE_GE(p)		BIT(4 + (p) * 8)
> +#define   NI_RMII_CLKSRC_GE(p)		BIT(5 + (p) * 8)
> +#define   NI_TX_USE_GEFIFO_GE(p)	BIT(6 + (p) * 8)
> +#define   NI_INV_CLK_OUT_GE(p)		BIT(7 + (p) * 8)
> +#define NI_ETH_INT_CONFIG2		0x008
> +#define   NI_INT_CONFIG2_GE_MASK(p)	(0xff << ((p) * 8))
> +#define   NI_TX_INTF_LP_TIME_GE(p)	BIT(5 + (p) * 8)
> +#define NI_ETH_MGMT_PT_CONFIG		0x00c
> +#define NI_ETH_MAC_CONFIG0(p)		(0x010 + (p) * 12)
> +#define   NI_MAC_SPEED_10		BIT(0)
> +#define   NI_MAC_HALF_DUPLEX		BIT(1)
> +#define   NI_MAC_RX_EN			BIT(2)
> +#define   NI_MAC_TX_EN			BIT(3)
> +#define   NI_MAC_RX_FLOW_DISABLE	BIT(8)
> +#define   NI_MAC_TX_FLOW_DISABLE	BIT(12)
> +#define   NI_MAC_RX_RST			BIT(30)
> +#define   NI_MAC_TX_RST			BIT(31)
> +#define   NI_MAC_CONFIG0_INIT		0xc0100800
> +#define NI_PKT_LEN_CONFIG		0x050
> +#define   NI_MAX_PKT_SIZE		GENMASK(13, 0)
> +#define   NI_MIN_PKT_SIZE		GENMASK(25, 16)
> +#define NI_RX_CNTRL_CONFIG0(i)		(0x058 + (i) * 8)
> +#define   NI_RUNT_DROP_DIS		BIT(6)
> +#define NI_RX_CNTRL_CONFIG1(i)		(0x05c + (i) * 8)
> +#define NI_RX_AGG_CONFIG		0x098
> +#define   NI_RX_PORT_CAL_DIS		BIT(0)
> +#define NI_RX_PORT_CAL_ACCESS		0x0ac
> +#define NI_RX_PORT_CAL_DATA		0x0b0
> +#define NI_SCH_BP_THLD_ETH		0x0c0
> +#define   NI_SCH_BP_THLD_ETH_ASIC	0x082a00f8
> +#define NI_MISC_CONFIG			0x0c8
> +#define   NI_MC_ACCEPT_ALL		BIT(14)
> +#define   NI_RXMIB_MODE			BIT(16)
> +#define   NI_TXMIB_MODE			BIT(17)
> +#define NI_TX_VOQ_LKUP_ACCESS		0x0cc
> +#define NI_TX_VOQ_LKUP_DATA1		0x0d0
> +#define NI_TX_VOQ_LKUP_DATA0		0x0d4
> +#define   NI_TXEM_DISCRC		BIT(4)
> +#define NI_CPUXRAM_ADRCFG_RX(i)		(0x1ac + (i) * 4)
> +#define NI_CPUXRAM_ADRCFG_TX(i)		(0x1d0 + (i) * 4)
> +#define NI_CPUXRAM_CFG			0x1d8
> +#define   NI_CPUXRAM_PKT_DIS_MASK	GENMASK(10, 0)
> +#define   NI_CPUXRAM_RX_PKT_DIS		GENMASK(8, 0)
> +#define   NI_CPUXRAM_TX0_PKT_DIS	BIT(9)
> +#define NI_CPUXRAM_SCH_BP_CFG(i)	(0x1e4 + (i) * 4)
> +#define   NI_XRAM_SCH_RDY_MODE		BIT(15)
> +#define   NI_XRAM_SCH_RDY_FREE_THLD	30
> +#define NI_CPUXRAM_CPU_CFG_RX(i)	(0x204 + (i) * 24)
> +#define NI_CPUXRAM_CPU_STA_RX(i)	(0x208 + (i) * 24)
> +#define NI_CPUXRAM_INT_COLSC_CFG(i)	(0x20c + (i) * 24)
> +#define NI_CPUXRAM_RXPKT_INTERRUPT(i)	(0x3a0 + (i) * 8)
> +#define NI_CPUXRAM_RXPKT_INTENABLE(i)	(0x3a4 + (i) * 8)
> +#define   NI_XRAM_PTR_MASK		GENMASK(10, 0)
> +
> +#define NE_ACCESS			BIT(31)
> +#define NE_ACCESS_WRITE			BIT(30)
> +
> +#define QM_CONFIG_0			0x000
> +#define   QM_INIT			BIT(0)
> +#define   QM_EGRESS_FC_INT_THRESHOLD	GENMASK(5, 4)
> +#define   QM_MTU			GENMASK(15, 8)
> +#define   QM_MAX_PKT_LEN		GENMASK(29, 16)
> +#define   QM_CPU_FULL_ACCESS		BIT(31)
> +#define QM_CONFIG_1			0x004
> +#define   QM_MEM_CONFIG			GENMASK(1, 0)
> +#define   QM_CPU_BANKS			GENMASK(6, 4)
> +#define   QM_PAGING_SIZE		BIT(9)
> +#define QM_STATUS_0			0x014
> +#define   QM_INIT_DONE			BIT(0)
> +#define QM_CPU_PATH_CONFIG_0		0x038
> +#define   QM_CPU_BUFFERS		GENMASK(12, 0)
> +#define   QM_MAX_CPU_PKT_LEN		GENMASK(29, 16)
> +#define QM_CPU_PATH_CONFIG_1		0x03c
> +#define   QM_LINUX_MODE			BIT(0)
> +#define   QM_LINUX_2BYTE_ALIGN		BIT(2)
> +#define QM_CPU_PATH_VOQ_MAP(i)		(0x040 + (i) * 4)
> +#define QM_CPU_PATH_LINUX_SDRAM_ADDR(i)	(0x060 + (i) * 4)
> +#define QM_CPU_PATH_STATUS_0		0x080
> +#define   QM_SDRAM_ADDR_FIFO_WR_CNT	GENMASK(4, 0)
> +#define QM_QUE_PROFILE_MEM_ACCESS	0x1c0
> +#define QM_QUE_PROFILE_MEM_DATA		0x1c4
> +#define   QM_PROFILE_PACKET_PORT	BIT(1)
> +#define   QM_PROFILE_DS_SPEED		GENMASK(10, 2)
> +#define   QM_PROFILE_PRIORITY		GENMASK(13, 11)
> +#define QM_SPARE			0x1f8
> +
> +#define DMA_LSO_RXDMA_CONTROL		0x000
> +#define DMA_LSO_TXDMA_CONTROL		0x004
> +#define   DMA_ENABLE			BIT(0)
> +#define   DMA_BURST_LEN			GENMASK(3, 2)
> +#define DMA_LSO_TXQ_CONTROL(q)		(0x008 + (q) * 4)
> +#define DMA_LSO_TXQ_BASE_DEPTH(q)	(0x0c8 + (q) * 4)
> +#define DMA_LSO_TXQ_WPTR(q)		(0x0e8 + (q) * 8)
> +#define DMA_LSO_TXQ_RPTR(q)		(0x0ec + (q) * 8)
> +#define   DMA_PTR_MASK			GENMASK(12, 0)
> +#define DMA_LSO_INTERRUPT_0		0x1d0
> +#define DMA_LSO_INTENABLE_0		0x1d4
> +#define DMA_LSO_TXQ_INTERRUPT(q)	(0x228 + (q) * 8)
> +#define DMA_LSO_TXQ_INTENABLE(q)	(0x22c + (q) * 8)
> +#define DMA_AXI_CONFIG			0x300
> +#define   DMA_AXI_WRITE_ARB_CH0_2	GENMASK(15, 13)
> +#define   DMA_AXI_READ_ARB_CH0_2	GENMASK(23, 21)
> +#define   DMA_AXI_WRITE_OUTTRANS	GENMASK(25, 24)
> +#define DMA_AXI_READ_DRR_0_3		0x30c
> +#define DMA_AXI_READ_DRR_4_7		0x310
> +#define DMA_AXI_WRITE_DRR_0_3		0x314
> +#define DMA_AXI_WRITE_DRR_4_7		0x318
> +#define DMA_AXI_READ_TIMEOUT		0x320
> +#define DMA_AXI_WRITE_TIMEOUT		0x324
> +
> +#define FETOP_FE_PRSR_CFG_0		0x03c
> +#define   FE_L4_CHKSUM_CHK_DISABLE	BIT(8)
> +
> +#define TX_DESC_OWN			BIT(31)
> +#define TX_DESC_SOF			BIT(28)
> +#define TX_DESC_EOF			BIT(27)
> +#define TX_DESC_LEN			GENMASK(15, 0)
> +#define TX_LSO_SEGMENT_EN		BIT(16)
> +#define TX_LSO_IP_LENFIX_EN		BIT(22)
> +#define TX_HDRA_DVOQ			GENMASK(10, 3)
> +
> +#define XR_NEXT_LINK			GENMASK(11, 0)
> +#define XR_ERROR			BIT(29)
> +#define XR_OWNERSHIP			BIT(31)
> +#define HDRE_PKT_SIZE			GENMASK(13, 0)
> +#define HDRE_CPU_HEADER_HI		BIT(4)
> +#define XRAM_BUF_MASK			0xfffff000
> +#define CS_NE_RX_DMA_SHIFT		12
> +#define CS_NE_RX_BUF_SIZE		SZ_4K
> +#define CS_NE_RX_MAX_BUFS		4
> +#define CS_NE_RX_PUBLISH_BATCH		8
> +#define CS_NE_RX_REFILL_BUDGET		64
> +#define CS_NE_RX_BUF_ADDR		40
> +#define CS_NE_RX_LINEAR_HEAD		256
> +
> +static const u16 cs_ne_xram_rx_units[CS_NE_RX_INSTANCES] = {
> +	525, 525, 525, 7, 7, 7, 91, 91, 56
> +};
> +
> +static const u16 cs_ne_xram_tx_units[CS_NE_TX_INSTANCES] = { 214, 0 };
> +static const u16 cs_ne_rx_pool_size[CS_NE_PORTS] = { 1024, 1024, 256 };
> +
> +struct cs_ne;
> +
> +enum cs_ne_rx_state {
> +	CS_NE_RX_PENDING,
> +	CS_NE_RX_HW,
> +	CS_NE_RX_CPU,
> +};
> +
> +struct cs_ne_rx_buf {
> +	struct page *page;
> +	void *cpu;
> +	dma_addr_t dma;
> +	struct list_head pending;
> +	enum cs_ne_rx_state state;
> +	u16 sync_off;
> +	u16 sync_len;
> +	u8 pool;
> +};
> +
> +struct cs_ne_tx_buf {
> +	struct sk_buff *skb;
> +	dma_addr_t dma;
> +	u16 len;
> +	bool page;
> +};
> +
> +struct cs_ne_txq {
> +	__le32 *desc;
> +	dma_addr_t desc_dma;
> +	struct cs_ne_tx_buf bufs[CS_NE_TX_DESC_NUM];
> +	u16 head;
> +	u16 tail;
> +	/* Serializes shared TX ring ownership and all port queue state. */
> +	spinlock_t lock;
> +	struct hrtimer timer;
> +	struct cs_ne *ne;
> +	/* Shared admission gate: prevents new TX and queue wakeups while down. */
> +	bool stopping;
> +	/* Terminal cleanup, unlike last-port close, also stops completion polls. */
> +	bool poll_stopping;
> +	bool slow_poll;
> +	bool fault;
> +};
> +
> +struct cs_ne_port {
> +	struct cs_ne *ne;
> +	struct net_device *ndev;
> +	struct device_node *np;
> +	struct napi_struct napi;
> +	struct phylink *phylink;
> +	struct phylink_config phylink_config;
> +	phy_interface_t interface;
> +	int id;
> +	int irq;
> +	/* Serialize the RX interrupt latch and mask across IRQ and poll. */
> +	spinlock_t rx_irq_lock;
> +	u32 rx_poll_seq;
> +	u32 rd;
> +	u16 rx_first;
> +	u16 rx_end;
> +	u8 rx_owned_polls;
> +	bool rx_fault;
> +	bool fixed_rx_pause;
> +	struct hrtimer rx_retry;
> +	ktime_t rx_tail_due;
> +	u32 rx_retry_seq;
> +	/*
> +	 * Published under txq.lock after IRQ/NAPI setup; gates shared wakeups.
> +	 * netif_running() is already true while ndo_open() can still fail.
> +	 */
> +	bool opened;
> +	bool registered;
> +};
> +
> +#define CS_NE_NUM_RESETS 7
> +static const char * const cs_ne_reset_names[CS_NE_NUM_RESETS] = {
> +	"ni", "fe", "tm", "sch", "qm", "dma", "xram",
> +};
> +
> +struct cs_ne {
> +	struct device *dev;
> +	/* Shared NI registers contain fields belonging to several MACs. */
> +	spinlock_t ni_lock;
> +	struct regmap *global;
> +	struct reset_control_bulk_data resets[CS_NE_NUM_RESETS];
> +	void __iomem *ni;
> +	void __iomem *dma;
> +	void __iomem *fe;
> +	void __iomem *qm;
> +	void __iomem *tm;
> +	void __iomem *sch;
> +	void __iomem *xram;
> +	struct cs_ne_port *ports[CS_NE_PORTS];
> +	u8 addresses[CS_NE_PORTS][ETH_ALEN];
> +	unsigned int random_addresses;
> +	struct cs_ne_txq txq;
> +	struct list_head rx_pending[CS_NE_PORTS];
> +	unsigned long rx_pending_pools;
> +	unsigned int rx_next_pool;
> +	/* Nested inside rx_lock only when handing a buffer to the QM. */
> +	spinlock_t rx_pool_lock[CS_NE_PORTS];
> +	/* Serializes pending lists, FIFO writes and refill work. */
> +	spinlock_t rx_lock;
> +	struct delayed_work rx_retry;
> +	bool rx_stopping;
> +	bool hw_active;
> +	bool hw_accessible;
> +	bool dma_quiesced;
> +	bool dma_pinned;
> +	bool hw_cleanup_done;
> +	/* RX mappings stay registered until hardware has been quiesced. */
> +	struct xarray rx_buffers ____cacheline_aligned_in_smp;
> +};
> +
> +static u32 ni_rd(struct cs_ne *ne, u32 off)
> +{
> +	return readl(ne->ni + off);
> +}
> +
> +static void ni_wr(struct cs_ne *ne, u32 off, u32 val)
> +{
> +	writel(val, ne->ni + off);
> +}
> +
> +static void ni_rmw(struct cs_ne *ne, u32 off, u32 mask, u32 val)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ne->ni_lock, flags);
> +	writel((readl(ne->ni + off) & ~mask) | (val & mask), ne->ni + off);
> +	spin_unlock_irqrestore(&ne->ni_lock, flags);
> +}
> +
> +static u32 qm_rd(struct cs_ne *ne, u32 off)
> +{
> +	return readl(ne->qm + off);
> +}
> +
> +static void qm_wr(struct cs_ne *ne, u32 off, u32 val)
> +{
> +	writel(val, ne->qm + off);
> +}
> +
> +static int cs_ne_wait_access(void __iomem *reg)
> +{
> +	u32 val;
> +
> +	return readl_poll_timeout_atomic(reg, val, !(val & NE_ACCESS), 1,
> +					 CS_NE_ACCESS_TIMEOUT_US);
> +}
> +
> +static int cs_ne_set_port_calendar(struct cs_ne *ne, u16 slot, u8 pspid)
> +{
> +	ni_wr(ne, NI_RX_PORT_CAL_DATA, pspid & 0x7);
> +	ni_wr(ne, NI_RX_PORT_CAL_ACCESS,
> +	      NE_ACCESS | NE_ACCESS_WRITE | (slot & 0x7f));
> +	return cs_ne_wait_access(ne->ni + NI_RX_PORT_CAL_ACCESS);
> +}
> +
> +static int cs_ne_set_voq_map(struct cs_ne *ne, u8 voq, u8 did)
> +{
> +	ni_wr(ne, NI_TX_VOQ_LKUP_DATA0, (did & 0xf) | NI_TXEM_DISCRC);
> +	ni_wr(ne, NI_TX_VOQ_LKUP_DATA1, 0);
> +	ni_wr(ne, NI_TX_VOQ_LKUP_ACCESS,
> +	      NE_ACCESS | NE_ACCESS_WRITE | (voq & 0x7f));
> +	return cs_ne_wait_access(ne->ni + NI_TX_VOQ_LKUP_ACCESS);
> +}
> +
> +static int cs_ne_voq_map_init(struct cs_ne *ne)
> +{
> +	int voq, did, ret;
> +
> +	for (voq = 0; voq < CS_NE_VOQS; voq++) {
> +		if (voq < 24)
> +			did = voq / 8;
> +		else if (voq < 32)
> +			did = 4;
> +		else if (voq < 40)
> +			did = 5;
> +		else if (voq < 48)
> +			did = 6;
> +		else
> +			did = 8 + (voq - 48) / 8;
> +		ret = cs_ne_set_voq_map(ne, voq, did);
> +		if (ret)
> +			return dev_err_probe(ne->dev, ret, "VOQ map %d timeout\n", voq);
> +	}
> +	return 0;
> +}
> +
> +static int cs_ne_port_calendar_init(struct cs_ne *ne, unsigned int ports)
> +{
> +	int ret, i, j;
> +
> +	for (i = 0; i < 12; i++) {
> +		for (j = 0; j < 8; j++) {
> +			ret = cs_ne_set_port_calendar(ne, i * 8 + j, j);
> +			if (ret)
> +				return dev_err_probe(ne->dev, ret, "port calendar timeout\n");
> +		}
> +	}
> +	/* Keep GE2 slots whenever the board enables that MAC. */
> +	if (ports & BIT(2))
> +		return 0;
> +
> +	for (i = 0; i < 12; i++) {
> +		ret = cs_ne_set_port_calendar(ne, i * 8 + 2, 4);
> +		if (ret)
> +			return dev_err_probe(ne->dev, ret, "port calendar override timeout\n");
> +	}
> +	return 0;
> +}
> +
> +static void cs_ne_xram_init(struct cs_ne *ne)
> +{
> +	u32 reload = NI_CPUXRAM_RX_PKT_DIS | NI_CPUXRAM_TX0_PKT_DIS;
> +	u32 next = 0, val;
> +	int i;
> +
> +	for (i = 0; i < CS_NE_RX_INSTANCES; i++)
> +		ni_wr(ne, NI_CPUXRAM_ADRCFG_RX(i), 0);
> +	for (i = 0; i < CS_NE_TX_INSTANCES; i++)
> +		ni_wr(ne, NI_CPUXRAM_ADRCFG_TX(i), 0);
> +
> +	for (i = 0; i < CS_NE_RX_INSTANCES; i++) {
> +		val = 0;
> +		if (cs_ne_xram_rx_units[i]) {
> +			val = next | ((next + cs_ne_xram_rx_units[i] - 1) << 16);
> +			next += cs_ne_xram_rx_units[i];
> +		}
> +		ni_wr(ne, NI_CPUXRAM_ADRCFG_RX(i), val);
> +	}
> +	for (i = 0; i < CS_NE_TX_INSTANCES; i++) {
> +		val = 0;
> +		if (cs_ne_xram_tx_units[i]) {
> +			val = next | ((next + cs_ne_xram_tx_units[i] - 1) << 16);
> +			next += cs_ne_xram_tx_units[i];
> +		}
> +		ni_wr(ne, NI_CPUXRAM_ADRCFG_TX(i), val);
> +	}
> +
> +	ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PKT_DIS_MASK, 0);
> +	/* Pulse packet-disable for the RX queues and TX0 to reload pointers. */
> +	ni_rmw(ne, NI_CPUXRAM_CFG, reload, reload);
> +	ni_rmw(ne, NI_CPUXRAM_CFG, reload, 0);
> +}
> +
> +static int cs_ne_check_reserved_memory(struct cs_ne *ne)
> +{
> +	struct device_node *np;
> +	struct reserved_mem *rmem;
> +	bool no_map;
> +
> +	np = of_parse_phandle(ne->dev->of_node, "memory-region", 0);
> +	if (!np)
> +		return dev_err_probe(ne->dev, -EINVAL, "QM reserved memory is required\n");
> +	rmem = of_reserved_mem_lookup(np);
> +	no_map = of_property_read_bool(np, "no-map");
> +	of_node_put(np);
> +	/* Only the 512 MiB DDR layout is currently verified on CS7542. */
> +	if (!rmem || !no_map || rmem->base != 0x1c000000 || rmem->size != SZ_64M)
> +		return dev_err_probe(ne->dev, -EINVAL, "unsupported QM DDR reservation\n");
> +	return 0;
> +}
> +
> +static int cs_ne_qm_init_cfg(struct cs_ne *ne)
> +{
> +	u32 val;
> +
> +	/* CS7542 does not use the legacy MTU field. Retain its reset value. */
> +	val = (qm_rd(ne, QM_CONFIG_0) & QM_MTU) |
> +	      FIELD_PREP(QM_MAX_PKT_LEN, CS_NE_MAX_PKT_LEN) |
> +	      FIELD_PREP(QM_EGRESS_FC_INT_THRESHOLD, 1);
> +	qm_wr(ne, QM_CONFIG_0, val);
> +
> +	val = qm_rd(ne, QM_CONFIG_1);
> +	val &= ~(QM_MEM_CONFIG | QM_CPU_BANKS | QM_PAGING_SIZE);
> +	val |= FIELD_PREP(QM_MEM_CONFIG, 2) |
> +	       FIELD_PREP(QM_CPU_BANKS, 7) | QM_PAGING_SIZE;
> +	qm_wr(ne, QM_CONFIG_1, val);
> +	qm_wr(ne, QM_SPARE, 0);
> +	return 0;
> +}
> +
> +static void cs_ne_qm_cpu_path_init(struct cs_ne *ne)
> +{
> +	int i;
> +
> +	qm_wr(ne, QM_CPU_PATH_CONFIG_0,
> +	      FIELD_PREP(QM_CPU_BUFFERS, CS_NE_MAX_CPU_BUFFERS) |
> +	      FIELD_PREP(QM_MAX_CPU_PKT_LEN, CS_NE_MAX_PKT_LEN + 16));
> +	qm_wr(ne, QM_CPU_PATH_CONFIG_1, QM_LINUX_MODE | QM_LINUX_2BYTE_ALIGN);
> +	for (i = 0; i < 8; i++)
> +		qm_wr(ne, QM_CPU_PATH_VOQ_MAP(i),
> +		      i | (i << 3) | (i << 6) | (i << 9) | (i << 12) |
> +		      (i << 15) | (i << 18) | (i << 21));
> +}
> +
> +static int cs_ne_qm_set_profile(struct cs_ne *ne, int idx, u32 data)
> +{
> +	int ret;
> +
> +	qm_wr(ne, QM_CONFIG_0, qm_rd(ne, QM_CONFIG_0) | QM_CPU_FULL_ACCESS);
> +	qm_wr(ne, QM_QUE_PROFILE_MEM_DATA, data);
> +	qm_wr(ne, QM_QUE_PROFILE_MEM_ACCESS,
> +	      NE_ACCESS | NE_ACCESS_WRITE | (idx & 0x7f));
> +	ret = cs_ne_wait_access(ne->qm + QM_QUE_PROFILE_MEM_ACCESS);
> +	qm_wr(ne, QM_CONFIG_0, qm_rd(ne, QM_CONFIG_0) & ~QM_CPU_FULL_ACCESS);
> +	return ret;
> +}
> +
> +static int cs_ne_qm_init(struct cs_ne *ne)
> +{
> +	u32 val, data;
> +	int ret, i;
> +
> +	qm_wr(ne, QM_CONFIG_0, qm_rd(ne, QM_CONFIG_0) | QM_INIT);
> +	ret = readl_poll_timeout(ne->qm + QM_STATUS_0, val, val & QM_INIT_DONE,
> +				 10, 100000);
> +	qm_wr(ne, QM_CONFIG_0, qm_rd(ne, QM_CONFIG_0) & ~QM_INIT);
> +	if (ret) {
> +		dev_err(ne->dev, "QM init timeout, status 0x%08x\n", val);
> +		return ret;
> +	}
> +
> +	for (i = 0; i < CS_NE_VOQS; i++) {
> +		data = FIELD_PREP(QM_PROFILE_DS_SPEED, 500);
> +		if (i < 24)
> +			data |= QM_PROFILE_PACKET_PORT |
> +				FIELD_PREP(QM_PROFILE_PRIORITY, 3);
> +		else if (i < 40)
> +			data |= FIELD_PREP(QM_PROFILE_PRIORITY, 1);
> +		else if (i < 48)
> +			data |= FIELD_PREP(QM_PROFILE_PRIORITY, 4);
> +		ret = cs_ne_qm_set_profile(ne, i, data);
> +		if (ret) {
> +			dev_err(ne->dev, "QM profile %d timeout\n", i);
> +			return ret;
> +		}
> +	}
> +	return 0;
> +}
> +
> +static int cs_ne_dma_init(struct cs_ne *ne)
> +{
> +	struct cs_ne_txq *txq = &ne->txq;
> +	u32 val;
> +
> +	txq->desc = dma_alloc_coherent(ne->dev, CS_NE_TX_DESC_NUM * 32,
> +				       &txq->desc_dma, GFP_KERNEL);
> +	if (!txq->desc)
> +		return -ENOMEM;
> +
> +	writel(FIELD_PREP(DMA_BURST_LEN, 3), ne->dma + DMA_LSO_RXDMA_CONTROL);
> +	writel(FIELD_PREP(DMA_BURST_LEN, 3), ne->dma + DMA_LSO_TXDMA_CONTROL);
> +	writel(0, ne->dma + DMA_LSO_TXQ_CONTROL(0));
> +	writel((txq->desc_dma & ~0xf) | CS_NE_TX_DESC_ORDER,
> +	       ne->dma + DMA_LSO_TXQ_BASE_DEPTH(0));
> +	txq->head = readl(ne->dma + DMA_LSO_TXQ_RPTR(0)) & DMA_PTR_MASK &
> +		    (CS_NE_TX_DESC_NUM - 1);
> +	txq->tail = txq->head;
> +	writel(txq->head, ne->dma + DMA_LSO_TXQ_WPTR(0));
> +
> +	writel(0xfffc0000, ne->dma + DMA_AXI_READ_TIMEOUT);
> +	writel(0xfffc0000, ne->dma + DMA_AXI_WRITE_TIMEOUT);
> +	val = readl(ne->dma + DMA_AXI_CONFIG);
> +	val |= DMA_AXI_WRITE_ARB_CH0_2 | DMA_AXI_READ_ARB_CH0_2 |
> +	       DMA_AXI_WRITE_OUTTRANS;
> +	writel(val, ne->dma + DMA_AXI_CONFIG);
> +	writel(0xffffffff, ne->dma + DMA_AXI_READ_DRR_0_3);
> +	writel(0x0000ffff, ne->dma + DMA_AXI_READ_DRR_4_7);
> +	writel(0xffffffff, ne->dma + DMA_AXI_WRITE_DRR_0_3);
> +	writel(0x0000ffff, ne->dma + DMA_AXI_WRITE_DRR_4_7);
> +	writel(0, ne->dma + DMA_LSO_INTENABLE_0);
> +	writel(0, ne->dma + DMA_LSO_TXQ_INTENABLE(0));
> +	return 0;
> +}
> +
> +static int cs_ne_ni_init(struct cs_ne *ne, unsigned int ports)
> +{
> +	int ret, i;
> +	u32 val;
> +
> +	val = ni_rd(ne, NI_INTF_RST_CONFIG);
> +	ni_wr(ne, NI_INTF_RST_CONFIG, val | NI_INTF_RST_GE_ALL);
> +	ni_wr(ne, NI_INTF_RST_CONFIG, val & ~NI_INTF_RST_GE_ALL);
> +
> +	ni_wr(ne, NI_SCH_BP_THLD_ETH, NI_SCH_BP_THLD_ETH_ASIC);
> +	for (i = 0; i < CS_NE_PORTS; i++)
> +		ni_wr(ne, NI_ETH_MAC_CONFIG0(i), NI_MAC_CONFIG0_INIT);
> +
> +	ret = regmap_update_bits(ne->global, GLOBAL_IO_DRIVE_STRENGTH,
> +				 GMAC_DS_MASK, GMAC_DS_MASK);
> +	if (ret)
> +		return ret;
> +	ret = regmap_write(ne->global, GLOBAL_NETWORK_ENGINE_INTENABLE_0, 0);
> +	if (ret)
> +		return ret;
> +
> +	ni_rmw(ne, NI_RX_AGG_CONFIG, NI_RX_PORT_CAL_DIS, 0);
> +	ret = cs_ne_port_calendar_init(ne, ports);
> +	if (ret)
> +		return ret;
> +	ret = cs_ne_qm_init_cfg(ne);
> +	if (ret)
> +		return ret;
> +	cs_ne_xram_init(ne);
> +	cs_ne_qm_cpu_path_init(ne);
> +
> +	for (i = 0; i < 8; i++)
> +		ni_wr(ne, NI_RX_CNTRL_CONFIG1(i), 0);
> +	for (i = 3; i < 6; i++)
> +		ni_rmw(ne, NI_RX_CNTRL_CONFIG0(i), NI_RUNT_DROP_DIS,
> +		       NI_RUNT_DROP_DIS);
> +	for (i = 0; i < 8; i++)
> +		ni_wr(ne, NI_CPUXRAM_SCH_BP_CFG(i),
> +		      NI_XRAM_SCH_RDY_MODE | NI_XRAM_SCH_RDY_FREE_THLD);
> +
> +	ni_rmw(ne, NI_PKT_LEN_CONFIG, NI_MAX_PKT_SIZE | NI_MIN_PKT_SIZE,
> +	       FIELD_PREP(NI_MAX_PKT_SIZE, CS_NE_MAX_PKT_LEN) |
> +	       FIELD_PREP(NI_MIN_PKT_SIZE, CS_NE_MIN_PKT_LEN));
> +	ni_rmw(ne, NI_ETH_MGMT_PT_CONFIG, GENMASK(2, 0), 3);
> +	ni_rmw(ne, NI_MISC_CONFIG,
> +	       NI_RXMIB_MODE | NI_TXMIB_MODE | NI_MC_ACCEPT_ALL,
> +	       NI_RXMIB_MODE | NI_TXMIB_MODE | NI_MC_ACCEPT_ALL);
> +	ret = cs_ne_voq_map_init(ne);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < CS_NE_PORTS; i++) {
> +		/* Keep hardware RX interrupt coalescing disabled. */
> +		ni_wr(ne, NI_CPUXRAM_INT_COLSC_CFG(i), 0);
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(i), 0);
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTERRUPT(i), 1);
> +	}
> +	return 0;
> +}
> +
> +/* The pending lists share the global QM FIFO and are protected by rx_lock. */
> +static void cs_ne_rx_enqueue(struct cs_ne *ne, struct cs_ne_rx_buf *buf)
> +{
> +	list_add_tail(&buf->pending, &ne->rx_pending[buf->pool]);
> +	ne->rx_pending_pools |= BIT(buf->pool);
> +}
> +
> +static void cs_ne_qm_push_buffer(struct cs_ne *ne, struct cs_ne_rx_buf *buf)
> +{
> +	lockdep_assert_held(&ne->rx_lock);
> +	guard(spinlock)(&ne->rx_pool_lock[buf->pool]);
> +	list_del_init(&buf->pending);
> +	buf->state = CS_NE_RX_HW;
> +	qm_wr(ne, QM_CPU_PATH_LINUX_SDRAM_ADDR(buf->pool), lower_32_bits(buf->dma));
> +}
> +
> +static void cs_ne_rx_kick_locked(struct cs_ne *ne)
> +{
> +	const unsigned int fifo_limit = 28;
> +	unsigned int budget = CS_NE_RX_REFILL_BUDGET;
> +	unsigned int slots = 0;
> +	unsigned long retry_delay = 0;
> +
> +	lockdep_assert_held(&ne->rx_lock);
> +	if (ne->rx_stopping)
> +		return;
> +	while (budget && ne->rx_pending_pools) {
> +		struct cs_ne_rx_buf *buf;
> +		unsigned int pool;
> +
> +		if (!slots) {
> +			u32 status = qm_rd(ne, QM_CPU_PATH_STATUS_0);
> +			u32 used = FIELD_GET(QM_SDRAM_ADDR_FIFO_WR_CNT, status);
> +
> +			/* The FIFO has one software producer under rx_lock. */
> +			if (used >= fifo_limit) {
> +				retry_delay = msecs_to_jiffies(1);
> +				break;
> +			}
> +			slots = fifo_limit - used;
> +		}
> +		pool = find_next_bit(&ne->rx_pending_pools, CS_NE_PORTS,
> +				     ne->rx_next_pool);
> +		if (pool == CS_NE_PORTS)
> +			pool = __ffs(ne->rx_pending_pools);
> +
> +		buf = list_first_entry(&ne->rx_pending[pool], struct cs_ne_rx_buf,
> +				       pending);
> +		cs_ne_qm_push_buffer(ne, buf);
> +		slots--;
> +		budget--;
> +		if (list_empty(&ne->rx_pending[pool]))
> +			ne->rx_pending_pools &= ~BIT(pool);
> +		ne->rx_next_pool = (pool + 1) % CS_NE_PORTS;
> +	}
> +	if (!ne->rx_pending_pools)
> +		return;
> +
> +	/* Keep an earlier retry on backpressure. Queue budget exhaustion now. */
> +	if (retry_delay)
> +		queue_delayed_work(system_percpu_wq, &ne->rx_retry, retry_delay);
> +	else
> +		mod_delayed_work(system_percpu_wq, &ne->rx_retry, 0);
> +}
> +
> +static void cs_ne_rx_kick(struct cs_ne *ne)
> +{
> +	guard(spinlock_bh)(&ne->rx_lock);
> +	cs_ne_rx_kick_locked(ne);
> +}
> +
> +static void cs_ne_rx_retry(struct work_struct *work)
> +{
> +	struct cs_ne *ne = container_of(to_delayed_work(work), struct cs_ne, rx_retry);
> +
> +	cs_ne_rx_kick(ne);
> +}
> +
> +static void cs_ne_rx_cancel_retry(void *data)
> +{
> +	struct cs_ne *ne = data;
> +
> +	spin_lock_bh(&ne->rx_lock);
> +	ne->rx_stopping = true;
> +	spin_unlock_bh(&ne->rx_lock);
> +	cancel_delayed_work_sync(&ne->rx_retry);
> +}
> +
> +/* Probe errors run before any RX address is published to hardware. */
> +static void cs_ne_rx_cleanup(void *data)
> +{
> +	struct cs_ne_rx_buf *buf;
> +	struct cs_ne *ne = data;
> +	unsigned long index;
> +
> +	cs_ne_rx_cancel_retry(ne);
> +	xa_for_each(&ne->rx_buffers, index, buf) {
> +		/* A verified held reset revokes every hardware buffer reference. */
> +		if (!ne->dma_quiesced && WARN_ON_ONCE(buf->state != CS_NE_RX_PENDING))
> +			continue;
> +		xa_erase(&ne->rx_buffers, index);
> +		list_del_init(&buf->pending);
> +		dma_unmap_page(ne->dev, buf->dma, CS_NE_RX_BUF_SIZE, DMA_FROM_DEVICE);
> +		__free_page(buf->page);
> +		kfree(buf);
> +	}
> +	if (xa_empty(&ne->rx_buffers))
> +		xa_destroy(&ne->rx_buffers);
> +}
> +
> +static int cs_ne_rx_refill(struct cs_ne_port *port, int count)
> +{
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_rx_buf *buf;
> +	int ret, i;
> +
> +	for (i = 0; i < count; i++) {
> +		buf = kzalloc_obj(*buf);
> +		if (!buf)
> +			break;
> +		buf->page = alloc_page(GFP_KERNEL);
> +		if (!buf->page)
> +			goto free_buf;
> +		buf->cpu = page_address(buf->page);
> +		if (!buf->cpu)
> +			goto free_page;
> +		buf->dma = dma_map_page(ne->dev, buf->page, 0, CS_NE_RX_BUF_SIZE,
> +					DMA_FROM_DEVICE);
> +		if (dma_mapping_error(ne->dev, buf->dma))
> +			goto free_page;
> +		/* Hardware stores a 32-bit, 4 KiB aligned buffer address. */
> +		if (upper_32_bits(buf->dma) || !IS_ALIGNED(buf->dma, CS_NE_RX_BUF_SIZE))
> +			goto unmap;
> +		buf->pool = port->id;
> +		buf->state = CS_NE_RX_PENDING;
> +		INIT_LIST_HEAD(&buf->pending);
> +		ret = xa_insert(&ne->rx_buffers, buf->dma >> CS_NE_RX_DMA_SHIFT,
> +				buf, GFP_KERNEL);
> +		if (ret)
> +			goto unmap;
> +		spin_lock_bh(&ne->rx_lock);
> +		cs_ne_rx_enqueue(ne, buf);
> +		spin_unlock_bh(&ne->rx_lock);
> +		continue;
> +unmap:
> +		dma_unmap_page(ne->dev, buf->dma, CS_NE_RX_BUF_SIZE, DMA_FROM_DEVICE);
> +free_page:
> +		__free_page(buf->page);
> +free_buf:
> +		kfree(buf);
> +		break;
> +	}
> +	return i;
> +}
> +
> +/* Claim every buffer before copying or recycling any part of the packet. */
> +static bool cs_ne_rx_claim(struct cs_ne_port *port, const dma_addr_t *dma,
> +			   struct cs_ne_rx_buf **bufs, unsigned int count)
> +{
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_rx_buf *buf;
> +	unsigned int i, j;
> +
> +	if (!count || count > CS_NE_RX_MAX_BUFS)
> +		return false;
> +	/* Remove stops NAPI before erasing the probe-time buffer mappings. */
> +	for (i = 0; i < count; i++)
> +		bufs[i] = xa_load(&ne->rx_buffers, dma[i] >> CS_NE_RX_DMA_SHIFT);
> +
> +	/* Only this NAPI instance consumes buffers from this pool. */
> +	guard(spinlock)(&ne->rx_pool_lock[port->id]);
> +	for (i = 0; i < count; i++) {
> +		buf = bufs[i];
> +		if (!buf || buf->dma != dma[i] || buf->pool != port->id ||
> +		    buf->state != CS_NE_RX_HW)
> +			return false;
> +		for (j = 0; j < i; j++)
> +			if (buf == bufs[j])
> +				return false;
> +	}
> +	for (i = 0; i < count; i++) {
> +		buf = bufs[i];
> +		buf->state = CS_NE_RX_CPU;
> +		buf->sync_off = 0;
> +		buf->sync_len = 0;
> +	}
> +	return true;
> +}
> +
> +static bool cs_ne_rx_range_valid(u32 off, u32 len)
> +{
> +	return off <= CS_NE_RX_BUF_SIZE && len <= CS_NE_RX_BUF_SIZE - off;
> +}
> +
> +static void *cs_ne_rx_buf_cpu(struct cs_ne *ne, struct cs_ne_rx_buf *buf,
> +			      u32 off, u32 len)
> +{
> +	u32 start, end;
> +
> +	if (!len || WARN_ON_ONCE(buf->state != CS_NE_RX_CPU ||
> +				 !cs_ne_rx_range_valid(off, len)))
> +		return NULL;
> +	start = buf->sync_len ? min_t(u32, off, buf->sync_off) : off;
> +	end = max_t(u32, off + len, buf->sync_off + buf->sync_len);
> +	buf->sync_off = start;
> +	buf->sync_len = end - start;
> +	dma_sync_single_range_for_cpu(ne->dev, buf->dma, off, len, DMA_FROM_DEVICE);
> +	return buf->cpu + off;
> +}
> +
> +static void cs_ne_rx_recycle(struct cs_ne *ne, struct cs_ne_rx_buf **bufs,
> +			     unsigned int count, struct list_head *recycled)
> +{
> +	struct cs_ne_rx_buf *buf;
> +	unsigned int i;
> +
> +	for (i = 0; i < count; i++) {
> +		buf = bufs[i];
> +		if (!buf || WARN_ON_ONCE(buf->state != CS_NE_RX_CPU))
> +			continue;
> +		if (buf->sync_len)
> +			dma_sync_single_range_for_device(ne->dev, buf->dma, buf->sync_off,
> +							 buf->sync_len, DMA_FROM_DEVICE);
> +		list_add_tail(&buf->pending, recycled);
> +	}
> +}
> +
> +static void cs_ne_rx_publish(struct cs_ne_port *port, struct list_head *recycled)
> +{
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_rx_buf *buf;
> +
> +	if (list_empty(recycled))
> +		return;
> +
> +	guard(spinlock_bh)(&ne->rx_lock);
> +	list_for_each_entry(buf, recycled, pending) {
> +		buf->sync_len = 0;
> +		buf->state = CS_NE_RX_PENDING;
> +	}
> +	ne->rx_pending_pools |= BIT(port->id);
> +	list_splice_tail_init(recycled, &ne->rx_pending[port->id]);
> +	cs_ne_rx_kick_locked(ne);
> +}
> +
> +static enum hrtimer_restart cs_ne_rx_retry_timer(struct hrtimer *timer)
> +{
> +	struct cs_ne_port *port = container_of(timer, struct cs_ne_port, rx_retry);
> +
> +	guard(spinlock_irqsave)(&port->rx_irq_lock);
> +	if (port->rx_retry_seq == port->rx_poll_seq &&
> +	    READ_ONCE(port->opened) && !READ_ONCE(port->rx_fault))
> +		napi_schedule(&port->napi);
> +	return HRTIMER_NORESTART;
> +}
> +
> +static irqreturn_t cs_ne_rx_irq(int irq, void *data)
> +{
> +	struct cs_ne_port *port = data;
> +	struct cs_ne *ne = port->ne;
> +	u32 status;
> +
> +	guard(spinlock_irqsave)(&port->rx_irq_lock);
> +	status = ni_rd(ne, NI_CPUXRAM_RXPKT_INTERRUPT(port->id));
> +	if (!status)
> +		return IRQ_NONE;
> +	ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(port->id), 0);
> +	ni_wr(ne, NI_CPUXRAM_RXPKT_INTERRUPT(port->id), status);
> +	if (READ_ONCE(port->opened) && !READ_ONCE(port->rx_fault))
> +		napi_schedule(&port->napi);
> +	return IRQ_HANDLED;
> +}
> +
> +static void cs_ne_tx_stop_all(struct cs_ne *ne)
> +{
> +	int i;
> +
> +	for (i = 0; i < CS_NE_PORTS; i++)
> +		if (ne->ports[i] && READ_ONCE(ne->ports[i]->opened))
> +			netif_stop_queue(ne->ports[i]->ndev);
> +}
> +
> +static u32 cs_ne_tx_free(const struct cs_ne_txq *txq)
> +{
> +	return (txq->tail - txq->head - 1) & (CS_NE_TX_DESC_NUM - 1);
> +}
> +
> +static void cs_ne_tx_unmap(struct cs_ne *ne, const struct cs_ne_tx_buf *buf)
> +{
> +	if (buf->page)
> +		dma_unmap_page(ne->dev, buf->dma, buf->len, DMA_TO_DEVICE);
> +	else
> +		dma_unmap_single(ne->dev, buf->dma, buf->len, DMA_TO_DEVICE);
> +}
> +
> +static void cs_ne_tx_consume(struct sk_buff_head *completed)
> +{
> +	struct sk_buff *skb;
> +
> +	while ((skb = __skb_dequeue(completed)))
> +		dev_consume_skb_any(skb);
> +}
> +
> +static void cs_ne_tx_complete(struct cs_ne *ne, struct sk_buff_head *completed)
> +{
> +	struct cs_ne_txq *txq = &ne->txq;
> +	struct cs_ne_tx_buf *buf;
> +	u16 tail = txq->tail;
> +	u32 rptr;
> +	int i;
> +
> +	if (txq->fault)
> +		return;
> +	rptr = readl(ne->dma + DMA_LSO_TXQ_RPTR(0)) & DMA_PTR_MASK;
> +	/* Never consume unsubmitted descriptors or loop past the ring boundary. */
> +	if (rptr >= CS_NE_TX_DESC_NUM ||
> +	    ((rptr - tail) & (CS_NE_TX_DESC_NUM - 1)) >
> +	    ((txq->head - tail) & (CS_NE_TX_DESC_NUM - 1))) {
> +		WRITE_ONCE(txq->fault, true);
> +		cs_ne_tx_stop_all(ne);
> +		dev_err_ratelimited(ne->dev, "invalid TX completion pointer %#x\n", rptr);
> +		return;
> +	}
> +	/* This engine retires through RPTR; completed descriptors keep OWN set. */
> +	while (tail != rptr) {
> +		buf = &txq->bufs[tail];
> +		if (buf->len) {
> +			cs_ne_tx_unmap(ne, buf);
> +			buf->len = 0;
> +		}
> +		if (buf->skb) {
> +			__skb_queue_tail(completed, buf->skb);
> +			buf->skb = NULL;
> +		}
> +		tail = (tail + 1) & (CS_NE_TX_DESC_NUM - 1);
> +	}
> +	WRITE_ONCE(txq->tail, tail);
> +	if (txq->stopping)
> +		return;
> +	if (cs_ne_tx_free(txq) < CS_NE_TX_MAX_FRAGS + 2)
> +		return;
> +	for (i = 0; i < CS_NE_PORTS; i++)
> +		if (ne->ports[i] && READ_ONCE(ne->ports[i]->opened) &&
> +		    netif_queue_stopped(ne->ports[i]->ndev))
> +			netif_wake_queue(ne->ports[i]->ndev);
> +}
> +
> +/*
> + * There is no TX completion interrupt in use, so completed descriptors are
> + * reaped from the RX NAPI poll and from this timer. It has to be short:
> + * with HZ=100 a timer_list fires at most every 10 ms, and TCP small queues
> + * then limit a socket to what it can send per tick. Called with txq->lock.
> + */
> +static void cs_ne_tx_arm_timer(struct cs_ne_txq *txq)
> +{
> +	if (!txq->poll_stopping && !txq->fault && txq->tail != txq->head &&
> +	    (!hrtimer_is_queued(&txq->timer) || (!txq->stopping && txq->slow_poll))) {
> +		/* No active socket needs fast completion while all ports are down.
> +		 * Reopening shortens an already queued slow poll immediately.
> +		 */
> +		txq->slow_poll = txq->stopping;
> +		hrtimer_start(&txq->timer,
> +			      us_to_ktime(txq->slow_poll ? CS_NE_TX_STOP_TIMER_US :
> +					  CS_NE_TX_TIMER_US), HRTIMER_MODE_REL_SOFT);
> +	}
> +}
> +
> +static enum hrtimer_restart cs_ne_tx_timer(struct hrtimer *t)
> +{
> +	struct cs_ne_txq *txq = container_of(t, struct cs_ne_txq, timer);
> +	struct sk_buff_head completed;
> +
> +	__skb_queue_head_init(&completed);
> +	spin_lock(&txq->lock);
> +	cs_ne_tx_complete(txq->ne, &completed);
> +	cs_ne_tx_arm_timer(txq);
> +	spin_unlock(&txq->lock);
> +	cs_ne_tx_consume(&completed);
> +	return HRTIMER_NORESTART;
> +}
> +
> +/* Set the stop flag under the same lock as every timer rearm. */
> +static void cs_ne_tx_cancel_timer(void *data)
> +{
> +	struct cs_ne_txq *txq = data;
> +
> +	spin_lock_bh(&txq->lock);
> +	txq->stopping = true;
> +	txq->poll_stopping = true;
> +	spin_unlock_bh(&txq->lock);
> +	hrtimer_cancel(&txq->timer);
> +}
> +
> +static void cs_ne_tx_reap(struct cs_ne *ne)
> +{
> +	struct cs_ne_txq *txq = &ne->txq;
> +
> +	struct sk_buff_head completed;
> +
> +	if (READ_ONCE(txq->tail) == READ_ONCE(txq->head))
> +		return;
> +	__skb_queue_head_init(&completed);
> +	spin_lock(&txq->lock);
> +	cs_ne_tx_complete(ne, &completed);
> +	spin_unlock(&txq->lock);
> +	cs_ne_tx_consume(&completed);
> +}
> +
> +static bool cs_ne_rx_in_ring(const struct cs_ne_port *port, u32 ptr)
> +{
> +	return ptr >= port->rx_first && ptr < port->rx_end;
> +}
> +
> +static u32 cs_ne_rx_distance(const struct cs_ne_port *port, u32 from, u32 to)
> +{
> +	if (to >= from)
> +		return to - from;
> +	return port->rx_end - from + to - port->rx_first;
> +}
> +
> +static u32 cs_ne_rx_wr(struct cs_ne_port *port)
> +{
> +	return ni_rd(port->ne, NI_CPUXRAM_CPU_STA_RX(port->id)) & NI_XRAM_PTR_MASK;
> +}
> +
> +static bool cs_ne_rx_copy(struct sk_buff *skb, const void *data, u32 len,
> +			  unsigned int head_len)
> +{
> +	u32 linear = min_t(u32, len, head_len - skb_headlen(skb));
> +	struct page *page;
> +
> +	if (linear)
> +		skb_put_data(skb, data, linear);
> +	if (linear == len)
> +		return true;
> +
> +	/* Keep the device's DMA pages in the RX pool. */
> +	page = alloc_page(GFP_ATOMIC | __GFP_NOWARN);
> +	if (!page)
> +		return false;
> +	memcpy(page_address(page), data + linear, len - linear);
> +	skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags, page, 0,
> +			len - linear, PAGE_SIZE);
> +	return true;
> +}
> +
> +static bool cs_ne_rx_packet(struct cs_ne_port *port, void __iomem *desc,
> +			    u32 w1, u32 desc_len, struct list_head *recycled)
> +{
> +	struct cs_ne_rx_buf *bufs[CS_NE_RX_MAX_BUFS];
> +	dma_addr_t dma[CS_NE_RX_MAX_BUFS];
> +	struct net_device *ndev = port->ndev;
> +	u32 hdre_hi, hdre_lo, pkt_size;
> +	struct cs_ne *ne = port->ne;
> +	u32 dma_bytes, off, total, nbufs;
> +	struct sk_buff *skb;
> +	u32 remaining, seg, head_len;
> +	unsigned int i;
> +	void *data;
> +	bool valid;
> +
> +	if (desc_len < 16)
> +		return false;
> +	hdre_hi = readl(desc + 8);
> +	hdre_lo = readl(desc + 12);
> +	if (!(hdre_hi & HDRE_CPU_HEADER_HI))
> +		return false;
> +	pkt_size = FIELD_GET(HDRE_PKT_SIZE, hdre_lo);
> +	off = CS_NE_BUF_HDR_OFF + 8 + 16 + 2;
> +	dma_bytes = pkt_size > 16 ? pkt_size - 16 : 0;
> +	total = dma_bytes > ETH_FCS_LEN ? dma_bytes - ETH_FCS_LEN : 0;
> +	valid = total >= ETH_HLEN && total <= CS_NE_MAX_PKT_LEN;
> +	/* Recycle every DMA buffer, including a trailing FCS-only one. */
> +	nbufs = 1;
> +	if (dma_bytes > CS_NE_BUF_DATA_MAX - (off & 0xff))
> +		nbufs += DIV_ROUND_UP(dma_bytes - (CS_NE_BUF_DATA_MAX - (off & 0xff)),
> +				      CS_NE_BUF_DATA_MAX);
> +	if (nbufs > CS_NE_RX_MAX_BUFS ||
> +	    desc_len < CS_NE_RX_BUF_ADDR + nbufs * sizeof(u32))
> +		return false;
> +	for (i = 0; i < nbufs; i++)
> +		dma[i] = readl(desc + CS_NE_RX_BUF_ADDR + i * 4) & XRAM_BUF_MASK;
> +	if (!cs_ne_rx_claim(port, dma, bufs, nbufs))
> +		return false;
> +	if (!valid || (w1 & XR_ERROR)) {
> +		DEV_STATS_INC(ndev, rx_errors);
> +		goto recycle;
> +	}
> +
> +	head_len = total;
> +	if (total + NET_SKB_PAD + NET_IP_ALIGN > SKB_WITH_OVERHEAD(PAGE_SIZE))
> +		head_len = CS_NE_RX_LINEAR_HEAD;
> +	skb = napi_alloc_skb(&port->napi, head_len);
> +	if (!skb)
> +		goto drop;
> +	remaining = total;
> +	for (i = 0; i < nbufs && remaining; i++) {
> +		seg = min_t(u32, remaining, CS_NE_BUF_DATA_MAX - (off & 0xff));
> +		data = cs_ne_rx_buf_cpu(ne, bufs[i], off, seg);
> +		if (!data)
> +			break;
> +		if (!cs_ne_rx_copy(skb, data, seg, head_len)) {
> +			dev_kfree_skb(skb);
> +			goto drop;
> +		}
> +		remaining -= seg;
> +		off = CS_NE_BUF_HDR_OFF;
> +	}
> +	if (remaining) {
> +		dev_kfree_skb(skb);
> +		DEV_STATS_INC(ndev, rx_errors);
> +	} else {
> +		dev_sw_netstats_rx_add(ndev, skb->len);
> +		skb->protocol = eth_type_trans(skb, ndev);
> +		napi_gro_receive(&port->napi, skb);
> +	}
> +recycle:
> +	cs_ne_rx_recycle(ne, bufs, nbufs, recycled);
> +	return true;
> +
> +drop:
> +	DEV_STATS_INC(ndev, rx_dropped);
> +	goto recycle;
> +}
> +
> +static u32 cs_ne_rx_poll_begin(struct cs_ne_port *port)
> +{
> +	guard(spinlock_irqsave)(&port->rx_irq_lock);
> +	/* Busy polling can acquire NAPI without going through the IRQ. */
> +	ni_wr(port->ne, NI_CPUXRAM_RXPKT_INTENABLE(port->id), 0);
> +	return ++port->rx_poll_seq;
> +}
> +
> +static void cs_ne_rx_rearm(struct cs_ne_port *port, u32 seq, u32 rd,
> +			   ktime_t retry_at)
> +{
> +	struct cs_ne *ne = port->ne;
> +	u32 irq = NI_CPUXRAM_RXPKT_INTERRUPT(port->id);
> +	u32 status;
> +
> +	guard(spinlock_irqsave)(&port->rx_irq_lock);
> +	/* A new poll may have acquired NAPI after completion. Let it rearm. */
> +	if (seq != port->rx_poll_seq || !READ_ONCE(port->opened) ||
> +	    READ_ONCE(port->rx_fault))
> +		return;
> +	if (retry_at) {
> +		/* No interrupt edge is guaranteed for a pending descriptor. */
> +		port->rx_retry_seq = seq;
> +		hrtimer_start(&port->rx_retry, retry_at, HRTIMER_MODE_ABS_SOFT);
> +		return;
> +	}
> +
> +	/* Drain the latched event while masked, then check for queued work.
> +	 * A new event after the clear can still raise the interrupt on unmask.
> +	 */
> +	status = ni_rd(ne, irq);
> +	if (status)
> +		ni_wr(ne, irq, status);
> +	if (cs_ne_rx_wr(port) != rd)
> +		napi_schedule(&port->napi);
> +	else
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(port->id), 1);
> +}
> +
> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct cs_ne_port *port = container_of(napi, struct cs_ne_port, napi);
> +	ktime_t retry_at = 0;
> +	bool fault;
> +	struct cs_ne *ne = port->ne;
> +	u32 wr, rd, next = 0, w1, units, seq;
> +	void __iomem *desc;
> +	LIST_HEAD(recycled);
> +	int done = 0;
> +
> +	cs_ne_tx_reap(ne);
> +	if (!budget)
> +		return 0;
> +
> +	seq = cs_ne_rx_poll_begin(port);
> +	rd = port->rd;
> +	wr = cs_ne_rx_wr(port);
> +	fault = !cs_ne_rx_in_ring(port, rd) || !cs_ne_rx_in_ring(port, wr);
> +	while (!fault && !READ_ONCE(port->rx_fault) && rd != wr && done < budget) {
> +		desc = ne->xram + rd * 8;
> +		w1 = readl(desc + 4);
> +		if (w1 & XR_OWNERSHIP) {
> +			port->rx_tail_due = 0;
> +			if (port->rx_owned_polls < CS_NE_RX_OWN_POLLS) {
> +				port->rx_owned_polls++;
> +				retry_at = ktime_add_us(ktime_get(), CS_NE_RX_TAIL_SETTLE_US);
> +			} else {
> +				if (port->rx_owned_polls == CS_NE_RX_OWN_POLLS) {
> +					DEV_STATS_INC(port->ndev, rx_fifo_errors);
> +					port->rx_owned_polls++;
> +				}
> +				retry_at = ktime_add_ms(ktime_get(), 1);
> +			}
> +			break;
> +		}
> +		port->rx_owned_polls = 0;
> +		next = FIELD_GET(XR_NEXT_LINK, w1);
> +		if (!cs_ne_rx_in_ring(port, next) || next == rd) {
> +			fault = true;
> +			break;
> +		}
> +		if (next == wr || cs_ne_rx_distance(port, rd, next) >
> +		    cs_ne_rx_distance(port, rd, wr)) {
> +			wr = cs_ne_rx_wr(port);
> +			if (!cs_ne_rx_in_ring(port, wr) ||
> +			    cs_ne_rx_distance(port, rd, next) > cs_ne_rx_distance(port, rd, wr)) {
> +				fault = true;
> +				break;
> +			}
> +			/* The producer may advance before the last DMA write. */
> +			if (next == wr && !port->rx_tail_due)
> +				port->rx_tail_due = ktime_add_us(ktime_get(),
> +								 CS_NE_RX_TAIL_SETTLE_US);
> +		}
> +		/* Busy poll may enter again before the timer expires. */
> +		if (port->rx_tail_due && ktime_before(ktime_get(), port->rx_tail_due)) {
> +			retry_at = port->rx_tail_due;
> +			break;
> +		}
> +		port->rx_tail_due = 0;
> +		units = (next > rd ? next : port->rx_end) - rd;
> +		if (!cs_ne_rx_packet(port, desc, w1, units * 8, &recycled)) {
> +			fault = true;
> +			break;
> +		}
> +		rd = next;
> +		done++;
> +
> +		if (rd == wr && done < budget) {
> +			/* More frames may have arrived during the copy. */
> +			wr = cs_ne_rx_wr(port);
> +			fault = !cs_ne_rx_in_ring(port, wr);
> +		}
> +
> +		/* Return consumed slots before a busy poll fills XRAM. */
> +		if (done % CS_NE_RX_PUBLISH_BATCH == 0 && done < budget && rd != wr) {
> +			cs_ne_rx_publish(port, &recycled);
> +			ni_wr(ne, NI_CPUXRAM_CPU_CFG_RX(port->id), rd);
> +		}
> +	}
> +	if (fault && !READ_ONCE(port->rx_fault)) {
> +		WRITE_ONCE(port->rx_fault, true);
> +		DEV_STATS_INC(port->ndev, rx_fifo_errors);
> +		netdev_err(port->ndev, "RX stopped at rd=%#x wr=%#x next=%#x; rebind required\n",
> +			   rd, wr, next);
> +	}
> +	cs_ne_rx_publish(port, &recycled);
> +	if (done) {
> +		ni_wr(ne, NI_CPUXRAM_CPU_CFG_RX(port->id), rd);
> +		port->rd = rd;
> +	}
> +	if (done < budget) {
> +		/* ndo_stop waits for the IRQ rearm after releasing NAPI ownership. */
> +		rcu_read_lock();
> +		if (napi_complete_done(napi, done))
> +			cs_ne_rx_rearm(port, seq, rd, retry_at);
> +		rcu_read_unlock();
> +	}
> +	return done;
> +}
> +
> +static void cs_ne_tx_desc(__le32 *desc, int port_id, dma_addr_t dma,
> +			  u32 len, u32 total, bool sof, bool eof)
> +{
> +	u32 word0, word3;
> +
> +	word3 = TX_LSO_SEGMENT_EN | CS_NE_MAX_PKT_LEN;
> +	if (eof && total < CS_NE_MIN_PKT_LEN)
> +		word3 |= TX_LSO_IP_LENFIX_EN;
> +	word0 = TX_DESC_OWN | FIELD_PREP(TX_DESC_LEN, len);
> +	if (sof)
> +		word0 |= TX_DESC_SOF;
> +	if (eof)
> +		word0 |= TX_DESC_EOF;
> +
> +	desc[1] = cpu_to_le32(dma);
> +	desc[2] = cpu_to_le32(sof ? total << 16 : 0);
> +	desc[3] = cpu_to_le32(word3);
> +	desc[4] = cpu_to_le32(CS_NE_HDRA_CPU_PKT |
> +			      FIELD_PREP(TX_HDRA_DVOQ, port_id * 8));
> +	desc[5] = 0;
> +	desc[6] = 0;
> +	desc[7] = 0;
> +	dma_wmb();
> +	desc[0] = cpu_to_le32(word0);
> +}
> +
> +static int cs_ne_tx_map(struct cs_ne *ne, struct sk_buff *skb,
> +			struct cs_ne_tx_buf *mapped, unsigned int head_len,
> +			unsigned int nfrags)
> +{
> +	unsigned int i, len;
> +	dma_addr_t dma;
> +
> +	for (i = 0; i <= nfrags; i++) {
> +		if (i) {
> +			const skb_frag_t *frag = &skb_shinfo(skb)->frags[i - 1];
> +
> +			len = skb_frag_size(frag);
> +			if (!len || len > CS_NE_MAX_PKT_LEN)
> +				goto unmap;
> +			dma = skb_frag_dma_map(ne->dev, frag, 0, len, DMA_TO_DEVICE);
> +		} else {
> +			len = head_len;
> +			dma = dma_map_single(ne->dev, skb->data, len, DMA_TO_DEVICE);
> +		}
> +		if (dma_mapping_error(ne->dev, dma))
> +			goto unmap;
> +		mapped[i] = (struct cs_ne_tx_buf) {
> +			.dma = dma,
> +			.len = len,
> +			.page = i != 0,
> +		};
> +	}
> +	return 0;
> +
> +unmap:
> +	while (i)
> +		cs_ne_tx_unmap(ne, &mapped[--i]);
> +	return -EIO;
> +}
> +
> +static netdev_tx_t cs_ne_start_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne_tx_buf mapped[CS_NE_TX_MAX_FRAGS + 1];
> +	unsigned int head_len, total, nfrags = 0, i;
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_txq *txq = &ne->txq;
> +	struct sk_buff_head completed;
> +	struct cs_ne_tx_buf *buf;
> +	u16 head;
> +
> +	if (unlikely(skb->len > CS_NE_MAX_PKT_LEN))
> +		goto drop;
> +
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
> +
> +	if (cs_ne_tx_map(ne, skb, mapped, head_len, nfrags))
> +		goto drop;
> +
> +	__skb_queue_head_init(&completed);
> +	spin_lock(&txq->lock);
> +	if (cs_ne_tx_free(txq) < CS_NE_TX_REAP_THRESH)
> +		cs_ne_tx_complete(ne, &completed);
> +	if (!READ_ONCE(port->opened) || txq->stopping || txq->fault)
> +		goto busy;
> +	if (cs_ne_tx_free(txq) < nfrags + 2) {
> +		cs_ne_tx_stop_all(ne);
> +		goto busy;
> +	}
> +
> +	head = txq->head;
> +	for (i = 0; i <= nfrags; i++) {
> +		buf = &txq->bufs[head];
> +		*buf = mapped[i];
> +		if (i == nfrags)
> +			buf->skb = skb;
> +		cs_ne_tx_desc(txq->desc + head * 8, port->id, buf->dma, buf->len,
> +			      total, !i, i == nfrags);
> +		head = (head + 1) & (CS_NE_TX_DESC_NUM - 1);
> +	}
> +	dma_wmb();
> +	WRITE_ONCE(txq->head, head);
> +	writel(head, ne->dma + DMA_LSO_TXQ_WPTR(0));
> +
> +	dev_sw_netstats_tx_add(ndev, 1, total);
> +	if (cs_ne_tx_free(txq) < CS_NE_TX_MAX_FRAGS + 2)
> +		cs_ne_tx_stop_all(ne);
> +	cs_ne_tx_arm_timer(txq);
> +	spin_unlock(&txq->lock);
> +	cs_ne_tx_consume(&completed);
> +	return NETDEV_TX_OK;
> +
> +busy:
> +	cs_ne_tx_arm_timer(txq);
> +	spin_unlock(&txq->lock);
> +	for (i = 0; i <= nfrags; i++)
> +		cs_ne_tx_unmap(ne, &mapped[i]);
> +	cs_ne_tx_consume(&completed);
> +	return NETDEV_TX_BUSY;
> +
> +drop:
> +	dev_kfree_skb_any(skb);
> +account_drop:
> +	DEV_STATS_INC(ndev, tx_dropped);
> +	return NETDEV_TX_OK;
> +}
> +
> +static void cs_ne_mac_enable(struct cs_ne_port *port, bool enable)
> +{
> +	u32 mask = NI_MAC_RX_RST | NI_MAC_TX_RST | NI_MAC_RX_EN | NI_MAC_TX_EN;
> +
> +	ni_rmw(port->ne, NI_ETH_MAC_CONFIG0(port->id), mask,
> +	       enable ? (NI_MAC_RX_EN | NI_MAC_TX_EN) : 0);
> +}
> +
> +static void cs_ne_port_hw_init(struct cs_ne_port *port)
> +{
> +	struct cs_ne *ne = port->ne;
> +	int p = port->id;
> +
> +	ni_rmw(ne, NI_ETH_INT_CONFIG1,
> +	       NI_INT_CFG_GE_MASK(p) | NI_PHY_MODE_GE(p) | NI_RMII_CLKSRC_GE(p) |
> +	       NI_TX_USE_GEFIFO_GE(p) | NI_INV_CLK_OUT_GE(p),
> +	       NI_INT_CFG_GE(p, NI_INT_CFG_RGMII_1000) | NI_TX_USE_GEFIFO_GE(p));
> +	ni_rmw(ne, NI_ETH_INT_CONFIG2, NI_INT_CONFIG2_GE_MASK(p), 0);
> +	ni_rmw(ne, NI_ETH_MAC_CONFIG0(p),
> +	       NI_MAC_RX_FLOW_DISABLE | NI_MAC_TX_FLOW_DISABLE,
> +	       NI_MAC_RX_FLOW_DISABLE | NI_MAC_TX_FLOW_DISABLE);
> +}
> +
> +static bool cs_ne_fixed_rx_pause(struct device_node *np)
> +{
> +	struct device_node *fixed_link __free(device_node) =
> +		of_get_child_by_name(np, "fixed-link");
> +	u32 cells[5];
> +
> +	if (fixed_link)
> +		return of_property_read_bool(fixed_link, "asym-pause") &&
> +		       !of_property_read_bool(fixed_link, "pause");
> +
> +	return of_property_count_u32_elems(np, "fixed-link") == ARRAY_SIZE(cells) &&
> +	       !of_property_read_u32_array(np, "fixed-link", cells, ARRAY_SIZE(cells)) &&
> +	       cells[4] && !cells[3];
> +}
> +
> +static void cs_ne_mac_config(struct phylink_config *config, unsigned int mode,
> +			     const struct phylink_link_state *state)
> +{
> +}
> +
> +static void cs_ne_mac_link_down(struct phylink_config *config,
> +				unsigned int mode, phy_interface_t interface)
> +{
> +	struct cs_ne_port *port = container_of(config, struct cs_ne_port,
> +					       phylink_config);
> +
> +	cs_ne_mac_enable(port, false);
> +}
> +
> +static void cs_ne_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{
> +	struct cs_ne_port *port = container_of(config, struct cs_ne_port,
> +					       phylink_config);
> +	struct cs_ne *ne = port->ne;
> +	int p = port->id;
> +	u32 val = 0;
> +
> +	cs_ne_mac_enable(port, false);
> +	if (speed == SPEED_10)
> +		val |= NI_MAC_SPEED_10;
> +	if (duplex != DUPLEX_FULL)
> +		val |= NI_MAC_HALF_DUPLEX;
> +	/* Honor the fixed partner's asymmetric PAUSE policy without generating
> +	 * PAUSE. All MACs share the address prefix used for TX PAUSE.
> +	 */
> +	val |= NI_MAC_TX_FLOW_DISABLE;
> +	if (mode != MLO_AN_FIXED || duplex != DUPLEX_FULL || !port->fixed_rx_pause)
> +		val |= NI_MAC_RX_FLOW_DISABLE;
> +	ni_rmw(ne, NI_ETH_MAC_CONFIG0(p),
> +	       NI_MAC_SPEED_10 | NI_MAC_HALF_DUPLEX | NI_MAC_RX_FLOW_DISABLE |
> +	       NI_MAC_TX_FLOW_DISABLE, val);
> +	ni_rmw(ne, NI_ETH_INT_CONFIG1, NI_INT_CFG_GE_MASK(p),
> +	       NI_INT_CFG_GE(p, speed == SPEED_1000 ? NI_INT_CFG_RGMII_1000 :
> +			     NI_INT_CFG_RGMII_100));
> +	ni_rmw(ne, NI_ETH_INT_CONFIG2, NI_INT_CONFIG2_GE_MASK(p),
> +	       NI_TX_INTF_LP_TIME_GE(p));
> +	cs_ne_mac_enable(port, true);
> +}
> +
> +static const struct phylink_mac_ops cs_ne_phylink_ops = {
> +	.mac_config = cs_ne_mac_config,
> +	.mac_link_down = cs_ne_mac_link_down,
> +	.mac_link_up = cs_ne_mac_link_up,
> +};
> +
> +static int cs_ne_open(struct net_device *ndev)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne *ne = port->ne;
> +	unsigned long flags;
> +	int ret;
> +
> +	/* RTNL also protects the final probe activation. */
> +	if (ne->rx_stopping)
> +		return -ENODEV;
> +	if (READ_ONCE(ne->txq.fault))
> +		return -EIO;
> +	/* Open does not reset XRAM or rebuild the DMA buffer pools. */
> +	if (READ_ONCE(port->rx_fault))
> +		return -EIO;
> +
> +	port->rd = ni_rd(ne, NI_CPUXRAM_CPU_CFG_RX(port->id)) & NI_XRAM_PTR_MASK;
> +	if (!cs_ne_rx_in_ring(port, port->rd))
> +		return -EIO;
> +
> +	ret = phylink_of_phy_connect(port->phylink, port->np, 0);
> +	if (ret) {
> +		netdev_err(ndev, "phylink connect failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	port->rx_owned_polls = 0;
> +	port->rx_tail_due = 0;
> +	/* Invalidate an old completion after a failed open. */
> +	spin_lock_irqsave(&port->rx_irq_lock, flags);
> +	port->rx_poll_seq++;
> +	spin_unlock_irqrestore(&port->rx_irq_lock, flags);
> +	napi_enable(&port->napi);
> +	ret = request_irq(port->irq, cs_ne_rx_irq, 0, ndev->name, port);
> +	if (ret)
> +		goto err_disable_napi;
> +
> +	spin_lock_bh(&ne->txq.lock);
> +	if (ne->txq.fault) {
> +		spin_unlock_bh(&ne->txq.lock);
> +		ret = -EIO;
> +		goto err_free_irq;
> +	}
> +	WRITE_ONCE(port->opened, true);
> +	ne->txq.stopping = false;
> +	cs_ne_tx_arm_timer(&ne->txq);
> +	/* A concurrent TX fault must be able to stop this queue permanently. */
> +	netif_start_queue(ndev);
> +	spin_unlock_bh(&ne->txq.lock);
> +	spin_lock_irqsave(&port->rx_irq_lock, flags);
> +	ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(port->id), 0);
> +	ni_wr(ne, NI_CPUXRAM_RXPKT_INTERRUPT(port->id), 1);
> +	spin_unlock_irqrestore(&port->rx_irq_lock, flags);
> +	/* A packet queued while down need not produce a new interrupt edge.
> +	 * Poll once with interrupts masked; NAPI completion rearms them.
> +	 */
> +	local_bh_disable();
> +	napi_schedule(&port->napi);
> +	local_bh_enable();
> +	phylink_start(port->phylink);
> +	return 0;
> +
> +err_free_irq:
> +	free_irq(port->irq, port);
> +err_disable_napi:
> +	napi_disable(&port->napi);
> +	phylink_disconnect_phy(port->phylink);
> +	return ret;
> +}
> +
> +static int cs_ne_stop(struct net_device *ndev)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne *ne = port->ne;
> +	bool last = true;
> +	int i;
> +
> +	/* Serialize queue wakeups before waiting for ndo_start_xmit to finish. */
> +	spin_lock_bh(&ne->txq.lock);
> +	WRITE_ONCE(port->opened, false);
> +	for (i = 0; i < CS_NE_PORTS; i++)
> +		if (ne->ports[i] && READ_ONCE(ne->ports[i]->opened))
> +			last = false;
> +	if (last)
> +		ne->txq.stopping = true;
> +	spin_unlock_bh(&ne->txq.lock);
> +	netif_tx_disable(ndev);
> +	phylink_stop(port->phylink);
> +	scoped_guard(spinlock_irqsave, &port->rx_irq_lock)
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(port->id), 0);
> +	free_irq(port->irq, port);
> +	napi_disable(&port->napi);
> +	synchronize_net();
> +	hrtimer_cancel(&port->rx_retry);
> +	phylink_disconnect_phy(port->phylink);
> +	if (last) {
> +		struct sk_buff_head completed;
> +
> +		__skb_queue_head_init(&completed);
> +		/* DMA may complete after NAPI is disabled. Reap only confirmed
> +		 * completions and retain polling until the shared ring is empty.
> +		 * Hardware-owned mappings remain live until completion or reset.
> +		 */
> +		spin_lock_bh(&ne->txq.lock);
> +		cs_ne_tx_complete(ne, &completed);
> +		cs_ne_tx_arm_timer(&ne->txq);
> +		spin_unlock_bh(&ne->txq.lock);
> +		cs_ne_tx_consume(&completed);
> +	}
> +	return 0;
> +}
> +
> +static int cs_ne_eth_ioctl(struct net_device *ndev, struct ifreq *ifr, int cmd)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +
> +	return phylink_mii_ioctl(port->phylink, ifr, cmd);
> +}
> +
> +static int cs_ne_get_link_ksettings(struct net_device *ndev,
> +				    struct ethtool_link_ksettings *cmd)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +
> +	return phylink_ethtool_ksettings_get(port->phylink, cmd);
> +}
> +
> +static int cs_ne_set_link_ksettings(struct net_device *ndev,
> +				    const struct ethtool_link_ksettings *cmd)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +
> +	return phylink_ethtool_ksettings_set(port->phylink, cmd);
> +}
> +
> +static void cs_ne_get_pauseparam(struct net_device *ndev,
> +				 struct ethtool_pauseparam *pause)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	u32 value = ni_rd(port->ne, NI_ETH_MAC_CONFIG0(port->id));
> +
> +	pause->autoneg = 0;
> +	pause->rx_pause = !(value & NI_MAC_RX_FLOW_DISABLE);
> +	pause->tx_pause = !(value & NI_MAC_TX_FLOW_DISABLE);
> +}
> +
> +static const struct ethtool_ops cs_ne_ethtool_ops = {
> +	.get_pauseparam = cs_ne_get_pauseparam,
> +	.get_link = ethtool_op_get_link,
> +	.get_link_ksettings = cs_ne_get_link_ksettings,
> +	.set_link_ksettings = cs_ne_set_link_ksettings,
> +};
> +
> +static const struct net_device_ops cs_ne_netdev_ops = {
> +	.ndo_open = cs_ne_open,
> +	.ndo_stop = cs_ne_stop,
> +	.ndo_start_xmit = cs_ne_start_xmit,
> +	/* The FE CPU path steers by ingress port. The NI prefix is shared. */
> +	.ndo_set_mac_address = eth_mac_addr,
> +	.ndo_validate_addr = eth_validate_addr,
> +	.ndo_eth_ioctl = cs_ne_eth_ioctl,
> +};
> +
> +static void cs_ne_port_cleanup(void *data)
> +{
> +	struct cs_ne_port *port = data;
> +
> +	if (port->registered)
> +		unregister_netdev(port->ndev);
> +	hrtimer_cancel(&port->rx_retry);
> +	phylink_destroy(port->phylink);
> +	netif_napi_del(&port->napi);
> +	port->ndev->dev.of_node = NULL;
> +	of_node_put(port->np);
> +	/* The shared completion poll can outlive a closed port. */
> +	spin_lock_bh(&port->ne->txq.lock);
> +	port->ne->ports[port->id] = NULL;
> +	spin_unlock_bh(&port->ne->txq.lock);
> +}
> +
> +static int cs_ne_cache_addresses(struct cs_ne *ne)
> +{
> +	unsigned int present = 0;
> +	int ret;
> +	u32 id;
> +
> +	for_each_available_child_of_node_scoped(ne->dev->of_node, np) {
> +		if (!of_node_name_eq(np, "ethernet-port"))
> +			continue;
> +		ret = of_property_read_u32(np, "reg", &id);
> +		if (ret || id >= CS_NE_PORTS || (present & BIT(id)))
> +			return -EINVAL;
> +		present |= BIT(id);
> +
> +		ret = of_get_mac_address(np, ne->addresses[id]);
> +		if (ret == -EPROBE_DEFER)
> +			return ret;
> +		if (ret) {
> +			eth_random_addr(ne->addresses[id]);
> +			ne->random_addresses |= BIT(id);
> +		}
> +	}
> +
> +	return present ? (int)present : -ENODEV;
> +}
> +
> +static int cs_ne_probe_port(struct cs_ne *ne, struct device_node *np)
> +{
> +	struct device *dev = ne->dev;
> +	struct cs_ne_port *port;
> +	struct net_device *ndev;
> +	char irqname[8];
> +	u32 id;
> +	int i, ret;
> +
> +	ret = of_property_read_u32(np, "reg", &id);
> +	if (ret || id >= CS_NE_PORTS || ne->ports[id]) {
> +		dev_err(dev, "%pOF: bad port reg\n", np);
> +		return -EINVAL;
> +	}
> +
> +	ndev = devm_alloc_etherdev(dev, sizeof(*port));
> +	if (!ndev)
> +		return -ENOMEM;
> +	SET_NETDEV_DEV(ndev, dev);
> +	port = netdev_priv(ndev);
> +	port->ne = ne;
> +	port->ndev = ndev;
> +	port->id = id;
> +	spin_lock_init(&port->rx_irq_lock);
> +	for (i = 0; i < id; i++)
> +		port->rx_first += cs_ne_xram_rx_units[i];
> +	port->rx_end = port->rx_first + cs_ne_xram_rx_units[id];
> +
> +	snprintf(irqname, sizeof(irqname), "eth%u", id);
> +	port->irq = platform_get_irq_byname(to_platform_device(dev), irqname);
> +	if (port->irq < 0)
> +		return port->irq;
> +
> +	ret = of_get_phy_mode(np, &port->interface);
> +	if (ret)
> +		return ret;
> +
> +	eth_hw_addr_set(ndev, ne->addresses[id]);
> +	if (ne->random_addresses & BIT(id))
> +		ndev->addr_assign_type = NET_ADDR_RANDOM;
> +
> +	port->np = of_node_get(np);
> +	ndev->dev.of_node = port->np;
> +	/* Completion and transmit use the shared TX lock in softirq context. */
> +	ndev->priv_flags |= IFF_DISABLE_NETPOLL;
> +	ndev->netdev_ops = &cs_ne_netdev_ops;
> +	ndev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
> +	ndev->ethtool_ops = &cs_ne_ethtool_ops;
> +	ndev->hw_features = NETIF_F_SG;
> +	ndev->features = NETIF_F_SG;
> +	ndev->vlan_features = NETIF_F_SG;
> +	ndev->min_mtu = ETH_MIN_MTU;
> +	ndev->max_mtu = CS_NE_MAX_PKT_LEN - ETH_HLEN - ETH_FCS_LEN - 16;
> +	hrtimer_setup(&port->rx_retry, cs_ne_rx_retry_timer, CLOCK_MONOTONIC,
> +		      HRTIMER_MODE_ABS_SOFT);
> +	netif_napi_add(ndev, &port->napi, cs_ne_rx_poll);
> +
> +	port->phylink_config.dev = &ndev->dev;
> +	port->phylink_config.type = PHYLINK_NETDEV;
> +	port->fixed_rx_pause = cs_ne_fixed_rx_pause(np);
> +	port->phylink_config.mac_capabilities = MAC_10 | MAC_100 | MAC_1000FD;
> +	phy_interface_set_rgmii(port->phylink_config.supported_interfaces);
> +	port->phylink = phylink_create(&port->phylink_config,
> +				       of_fwnode_handle(np), port->interface,
> +				       &cs_ne_phylink_ops);
> +	if (IS_ERR(port->phylink)) {
> +		ret = PTR_ERR(port->phylink);
> +		netif_napi_del(&port->napi);
> +		ndev->dev.of_node = NULL;
> +		of_node_put(port->np);
> +		return ret;
> +	}
> +	ret = devm_add_action_or_reset(dev, cs_ne_port_cleanup, port);
> +	if (ret)
> +		return ret;
> +
> +	cs_ne_port_hw_init(port);
> +	spin_lock_bh(&ne->txq.lock);
> +	ne->ports[id] = port;
> +	spin_unlock_bh(&ne->txq.lock);
> +
> +	if (cs_ne_rx_refill(port, cs_ne_rx_pool_size[id]) != cs_ne_rx_pool_size[id])
> +		return -ENOMEM;
> +
> +	return 0;
> +}
> +
> +/*
> + * On teardown, keep each block in reset even if another assertion fails.
> + * Continue through the DMA and XRAM controls to stop as much of the
> + * datapath as possible before leaving any live mappings pinned.
> + */
> +static int cs_ne_assert_resets(struct cs_ne *ne)
> +{
> +	int first = 0, ret, i;
> +
> +	for (i = 0; i < CS_NE_NUM_RESETS; i++) {
> +		ret = reset_control_assert(ne->resets[i].rstc);
> +		if (ret && !first)
> +			first = ret;
> +	}
> +	return first;
> +}
> +
> +/* Last devres action: on a failed reset retain mappings and their device. */
> +static void cs_ne_context_release(void *data)
> +{
> +	struct cs_ne *ne = data;
> +
> +	if (ne->dma_pinned) {
> +		get_device(ne->dev);
> +		dev_err(ne->dev, "DMA reset failed; allocations retained until reboot\n");
> +		return;
> +	}
> +	kfree(ne);
> +}
> +
> +/* All ports/IRQs/NAPI have been removed before this action runs. */
> +static void cs_ne_hw_cleanup(void *data)
> +{
> +	struct cs_ne *ne = data;
> +	struct cs_ne_txq *txq = &ne->txq;
> +	struct cs_ne_tx_buf *buf;
> +	int ret, i;
> +
> +	if (ne->hw_cleanup_done)
> +		return;
> +	ne->hw_cleanup_done = true;
> +	cs_ne_rx_cancel_retry(ne);
> +	cs_ne_tx_cancel_timer(txq);
> +	if (ne->hw_accessible) {
> +		ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PKT_DIS_MASK,
> +		       NI_CPUXRAM_PKT_DIS_MASK);
> +		writel(0, ne->dma + DMA_LSO_TXQ_CONTROL(0));
> +		writel(0, ne->dma + DMA_LSO_TXDMA_CONTROL);
> +		readl(ne->dma + DMA_LSO_TXDMA_CONTROL);
> +	}
> +
> +	/* The entire owned NE + LSO/SSP domain stays reset through release. */
> +	ret = cs_ne_assert_resets(ne);
> +	if (ret && ne->hw_active) {
> +		ne->dma_pinned = true;
> +		return;
> +	}
> +	ne->dma_quiesced = !ret;
> +	ne->hw_active = false;
> +	cs_ne_rx_cleanup(ne);
> +	for (i = 0; i < CS_NE_TX_DESC_NUM; i++) {
> +		buf = &txq->bufs[i];
> +		if (buf->len) {
> +			cs_ne_tx_unmap(ne, buf);
> +			buf->len = 0;
> +		}
> +		if (buf->skb) {
> +			dev_kfree_skb_any(buf->skb);
> +			buf->skb = NULL;
> +		}
> +	}
> +	if (txq->desc) {
> +		dma_free_coherent(ne->dev, CS_NE_TX_DESC_NUM * 32,
> +				  txq->desc, txq->desc_dma);
> +		txq->desc = NULL;
> +	}
> +}
> +
> +static void cs_ne_remove(struct platform_device *pdev)
> +{
> +	struct cs_ne *ne = platform_get_drvdata(pdev);
> +	int i;
> +
> +	if (!ne || ne->hw_cleanup_done)
> +		return;
> +	for (i = 0; i < CS_NE_PORTS; i++)
> +		if (ne->ports[i])
> +			devm_release_action(ne->dev, cs_ne_port_cleanup, ne->ports[i]);
> +	devm_release_action(ne->dev, cs_ne_hw_cleanup, ne);
> +	platform_set_drvdata(pdev, NULL);
> +}
> +
> +static void cs_ne_shutdown(struct platform_device *pdev)
> +{
> +	cs_ne_remove(pdev);
> +}
> +
> +static void __iomem *cs_ne_iomap(struct platform_device *pdev, const char *name,
> +				 size_t minimum_size)
> +{
> +	struct resource *res;
> +
> +	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, name);
> +	if (!res || resource_size(res) < minimum_size)
> +		return IOMEM_ERR_PTR(-EINVAL);
> +	return devm_ioremap_resource(&pdev->dev, res);
> +}
> +
> +static int cs_ne_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct device_node *np;
> +	unsigned int ports;
> +	int ret, i, nports = 0;
> +	struct cs_ne *ne;
> +
> +	ne = kzalloc_obj(*ne);
> +	if (!ne)
> +		return -ENOMEM;
> +	ne->dev = dev;
> +	spin_lock_init(&ne->ni_lock);
> +	ret = devm_add_action_or_reset(dev, cs_ne_context_release, ne);
> +	if (ret)
> +		return ret;
> +	xa_init(&ne->rx_buffers);
> +	for (i = 0; i < CS_NE_PORTS; i++) {
> +		spin_lock_init(&ne->rx_pool_lock[i]);
> +		INIT_LIST_HEAD(&ne->rx_pending[i]);
> +	}
> +	spin_lock_init(&ne->rx_lock);
> +	INIT_DELAYED_WORK(&ne->rx_retry, cs_ne_rx_retry);
> +	/* Keep all allocated buffers CPU-owned until probe commits. */
> +	ne->rx_stopping = true;
> +	ne->txq.ne = ne;
> +	ne->txq.stopping = true;
> +	spin_lock_init(&ne->txq.lock);
> +	hrtimer_setup(&ne->txq.timer, cs_ne_tx_timer, CLOCK_MONOTONIC,
> +		      HRTIMER_MODE_REL_SOFT);
> +	platform_set_drvdata(pdev, ne);
> +
> +	ne->global = syscon_regmap_lookup_by_phandle(dev->of_node, "cortina,global-syscon");
> +	if (IS_ERR(ne->global))
> +		return dev_err_probe(dev, PTR_ERR(ne->global), "global syscon\n");
> +	ret = cs_ne_check_reserved_memory(ne);
> +	if (ret)
> +		return ret;
> +	ne->ni = cs_ne_iomap(pdev, "ni", 0x500);
> +	ne->dma = cs_ne_iomap(pdev, "dma", 0x800);
> +	ne->fe = cs_ne_iomap(pdev, "fe", 0x4000);
> +	ne->qm = cs_ne_iomap(pdev, "qm", 0x400);
> +	ne->tm = cs_ne_iomap(pdev, "tm", 0x800);
> +	ne->sch = cs_ne_iomap(pdev, "sch", 0x100);
> +	ne->xram = cs_ne_iomap(pdev, "xram", 0x100000);
> +	if (IS_ERR(ne->ni))
> +		return dev_err_probe(dev, PTR_ERR(ne->ni), "NI resource\n");
> +	if (IS_ERR(ne->dma))
> +		return dev_err_probe(dev, PTR_ERR(ne->dma), "complete LSO/SSP DMA resource\n");
> +	if (IS_ERR(ne->fe))
> +		return dev_err_probe(dev, PTR_ERR(ne->fe), "FE resource\n");
> +	if (IS_ERR(ne->qm))
> +		return dev_err_probe(dev, PTR_ERR(ne->qm), "QM resource\n");
> +	if (IS_ERR(ne->tm))
> +		return dev_err_probe(dev, PTR_ERR(ne->tm), "TM resource\n");
> +	if (IS_ERR(ne->sch))
> +		return dev_err_probe(dev, PTR_ERR(ne->sch), "SCH resource\n");
> +	if (IS_ERR(ne->xram))
> +		return dev_err_probe(dev, PTR_ERR(ne->xram), "XRAM resource\n");
> +
> +	for (i = 0; i < CS_NE_NUM_RESETS; i++)
> +		ne->resets[i].id = cs_ne_reset_names[i];
> +	ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "exclusive engine resets\n");
> +	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
> +	if (ret)
> +		return ret;
> +
> +	ret = cs_ne_cache_addresses(ne);
> +	if (ret < 0)
> +		return ret;
> +	ports = ret;
> +
> +	/* No hardware state needs unwinding until the first reset attempt. */
> +	ret = devm_add_action(dev, cs_ne_hw_cleanup, ne);
> +	if (ret)
> +		return ret;
> +
> +	ret = cs_ne_assert_resets(ne);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "assert engine reset\n");
> +	/* Reset pulse width, not an inferred DMA idle condition. */
> +	usleep_range(100, 200);
> +	ret = reset_control_bulk_deassert(CS_NE_NUM_RESETS, ne->resets);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "release engine reset\n");
> +	ne->hw_accessible = true;
> +	ret = cs_ne_ni_init(ne, ports);
> +	if (ret)
> +		return ret;
> +	ret = cs_ne_dma_init(ne);
> +	if (ret)
> +		return ret;
> +
> +	ret = cs_ne_qm_init(ne);
> +	if (ret)
> +		return ret;
> +	ret = cs752x_sch_init(dev, ne->sch);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "SCH init failed\n");
> +	ret = cs752x_tm_init(dev, ne->tm);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "TM init failed\n");
> +	ret = cs752x_fe_init(dev, ne->fe);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "FE init failed\n");
> +	writel(readl(ne->fe + FETOP_FE_PRSR_CFG_0) & ~FE_L4_CHKSUM_CHK_DISABLE,
> +	       ne->fe + FETOP_FE_PRSR_CFG_0);
> +
> +	/* phylink_create() and destroy() may acquire RTNL themselves. */
> +	for_each_available_child_of_node(dev->of_node, np) {
> +		if (!of_node_name_eq(np, "ethernet-port"))
> +			continue;
> +		ret = cs_ne_probe_port(ne, np);
> +		if (ret) {
> +			dev_err(dev, "%pOF: probe failed: %d\n", np, ret);
> +			of_node_put(np);
> +			return ret;
> +		}
> +		nports++;
> +	}
> +	if (!nports)
> +		return -ENODEV;
> +
> +	/* No netdev may open while the shared pools are only partly prepared. */
> +	rtnl_lock();
> +	for (i = 0; i < CS_NE_PORTS; i++) {
> +		if (!ne->ports[i])
> +			continue;
> +		ret = register_netdevice(ne->ports[i]->ndev);
> +		if (ret)
> +			goto unlock;
> +		ne->ports[i]->registered = true;
> +	}
> +
> +	/* Cleanup must revoke hardware references before releasing any mappings. */
> +	ne->hw_active = true;
> +	/* There are no fallible probe operations after publishing DMA addresses. */
> +	spin_lock_bh(&ne->rx_lock);
> +	ne->rx_stopping = false;
> +	spin_unlock_bh(&ne->rx_lock);
> +	cs_ne_rx_kick(ne);
> +	writel(DMA_ENABLE | FIELD_PREP(DMA_BURST_LEN, 3),
> +	       ne->dma + DMA_LSO_TXDMA_CONTROL);
> +	writel(1, ne->dma + DMA_LSO_TXQ_CONTROL(0));
> +	ret = 0;
> +unlock:
> +	rtnl_unlock();
> +	return ret;
> +}
> +
> +static const struct of_device_id cs_ne_of_match[] = {
> +	{ .compatible = "cortina,cs7542-ethernet" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, cs_ne_of_match);
> +
> +static struct platform_driver cs_ne_driver = {
> +	.probe = cs_ne_probe,
> +	.remove = cs_ne_remove,
> +	.shutdown = cs_ne_shutdown,
> +	.driver = {
> +		.name = "cs7542-ethernet",
> +		.of_match_table = cs_ne_of_match,
> +	},
> +};
> +module_platform_driver(cs_ne_driver);
> +
> +MODULE_AUTHOR("Fil Dunsky <filipp.dunsky@gmail.com>");
> +MODULE_DESCRIPTION("Cortina CS7542 network engine driver");
> +MODULE_LICENSE("GPL");

[Severity: High]
devm_alloc_etherdev() goes through ether_setup(), which sets
IFF_TX_SKB_SHARING in priv_flags. cs_ne_probe_port() adds
IFF_DISABLE_NETPOLL here but never clears that flag. That tells
pktgen it may resubmit the same skb with clone_skb or burst set. It
takes an extra reference each time, and earlier submissions of that
skb can still be sitting in the shared ring.

Is the TX path safe for that? Once one skb pointer sits in two
txq->bufs[] slots, a single cs_ne_tx_complete() pass reaches both.
It then calls __skb_queue_tail() on the same skb twice.

The second call links the skb to itself, while the completed list
head still points at it. cs_ne_tx_consume() would keep getting the
same skb back from __skb_dequeue(). It would go on calling
dev_consume_skb_any() on it long after the last reference is gone.
That is a use-after-free and double free.

The two completions don't have to land in the same pass either.
RX NAPI, the TX hrtimer and cs_ne_start_xmit() can each reap into
their own on-stack list. One CPU can then link the skb under
txq->lock while another CPU unlinks it in cs_ne_tx_consume(), which
runs outside the lock. Both touch the same skb->next and skb->prev
with nothing serializing them.

cs_ne_start_xmit() also calls skb_linearize() and skb_padto() on
the skb it was handed. For a shared skb that needs to be expanded,
pskb_expand_head() rejects it with a warning. Those packets are
then dropped with a splat.

Should cs_ne_probe_port() clear IFF_TX_SKB_SHARING, as other
drivers that modify or relink the TX skb do? If shared skbs are
meant to be supported instead, the completion path can't use
skb->next and skb->prev for its deferred free list.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3%40gmail.com
