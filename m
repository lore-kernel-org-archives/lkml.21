Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164086;
	b=zcKuyxaYb/L+Ba65W73qtyE7fxra6ovSp9D4s0P2apXj2IePijVEz9VRqriX3CDnef1J
	 cXXQR4u1L0EuV6n/dgbCZpy7xrjnJZyQDEzHpEUID5vMMNEeSttEOF5HqYF+RQeeM23TA
	 l4nv7m884RUePmQno6w0M48P9f9h1nSnqqvp+lIc8eC2WzKT9CFCoCr/Fw1rV9Yh/xC1R
	 vf92tFzrE/Wnnn4ZPigNoBnfFD59ax7OpoCjJhzNM3Wupf9/ug5oMLTbDTkDGdkKk2MI4
	 eBOwdu9X/oUTQergAqj5tG3MEwznMQtW9jeEfkeAefTdQpXjn2tw20JEfTjUbbhEYrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164086;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NuP7CzREj/6K/izCDXAqwFYvfrOHyxJfz0MhuqEcBE8=;
	b=phtQJlDoqUWgEXzB30obI2P5A1LXShZVcB27hwA35KXG8FtwRWVwS6EwLv5BjqdZN7aA
	 WxMSysXi3iUslxYhasJJ5UFRniVB6zaNP9FChwrIBHEQAiPtFqNBZUOU4gNa5+ReSNH6l
	 +hFsF/Aty+IxTy/j3xUfURZ2tD1GlKlCaEBmX4mrqibAu9T3o/m3MSaa2CKNpCKjPNMEN
	 AVzsqnA+bHMvyhSvilk2/LgVatytXsfh14JPvO6wTC6Rji/nlDO0oe5+qYi74fP3o3GIG
	 dZ3X/lx5oHOcwGL99a25hadrt3ZWPpH2ORVESeE4p23AjoVlN04UEyChxP9TvQ10Yeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFl0JDy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61841606A338;
	Sun, 13 Dec 2026 12:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFl0JDy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308BB1F01565;
	Sun, 13 Dec 2026 12:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164086;
	bh=NuP7CzREj/6K/izCDXAqwFYvfrOHyxJfz0MhuqEcBE8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cFl0JDy4n4kVlNFNKbYHMiayp35n55LvQeoPuHyxaq4Mu/cqsjgSXcNZ/31jSSBeQ
	 i3geVLKkxE0aBhic3gzI9JCMOiAiEHuk9bMRaiHm2x3YbPX65qg5syo3ZwJS8eNihx
	 Q/AaSfmTVoQM6fPjzeZQ27rLCMlUUou3U8xbRO0UDjbX315PiMEoxMNpImiBNdz4tp
	 bvL/JblmouNzSSODxVclfG/fZxlup5YmdD3kpJv9khSD4xDe0tau+cfm9/PNzf8VDD
	 rc5FqYYf3ogm2FZparcwmUVbBtQpkb4/KViXvwCBTOb6KQ5J3W81nLC1FfuUS9UVAU
	 Qr+4YGx/uPDDw==
Subject:
 Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network datapath
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 12:14:44 +0000
Message-ID: <179716408472.3136.12633189590917005736@kernel.org>
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 9

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] RX PAUSE works around phylink's capability model, and whether
  it is enabled depends on an unrelated DT property.
- [Medium] Wrapped RX descriptors are never reassembled.
- [Medium] In cs_ne_rx_packet(), the structural checks that return false
  run before the XR_ERROR check.
- [Medium] On remove/shutdown, cs_ne_hw_cleanup() sets
  NI_CPUXRAM_PKT_DIS, writes 0 to DMA_LSO_TXQ_CONTROL and…
- [Low] One out-of-range TX completion pointer permanently shuts down
  networking on all three GMACs and pins every in-flight TX skb and DMA…
- [Low] The driver has no hardware address filtering and never programs
  the netdev MAC address.
- [Low] The driver does not respect the hardware rule stated in the
  binding.
- [Low] The binding example includes <dt-
  bindings/reset/cortina,cs7542-reset.h> and uses CS7542_RESET_NI ...…
- [Low] cs_ne_qm_init_cfg() writes FIELD_PREP(QM_MTU, (ETH_DATA_LEN +
  ETH_HLEN) & 0xff) into the 8-bit QM_MTU field (GENMASK(15, 8)).
- [Low] The header comment on cs_ne_rx_cleanup() says 'Probe errors run
  before any RX address is published to hardware.' The function is also…
- [Low] Two fields of the same register, NI_CPUXRAM_CFG, are defined with
  overlapping masks: NI_CPUXRAM_PKT_DIS_MASK = GENMASK(10, 0) (line 108)…
- [Low] cs752x_fe_init() reads FE_STS_GLBL once.
- [Low] cs_ne_probe() deasserts the engine resets and immediately
  accesses the NI, QM, DMA, FE, TM, SCH and XRAM registers.

--

net: cortina: Add CS7542 CPU network datapath

This adds a driver for the three-GMAC Cortina CS7542 network engine. It
uses phylink, per-port NAPI RX from XRAM descriptor rings, and one shared
coherent TX ring that is reaped from NAPI and from an hrtimer. The FE, QM,
SCH, TM and DMA blocks are set up so that traffic from each GE port is
steered to a CPU VOQ.

Link: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-257300@kernel.org/

> diff --git a/drivers/net/ethernet/cortina/cs752x_fe.c b/drivers/net/ethernet/cortina/cs752x_fe.c
> new file mode 100644
> index 0000000000000..c7bb549fe6572
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_fe.c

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

[Severity: Low]
Should cs752x_fe_init() poll FE_STS_GLBL_MEM_INIT_DONE with a timeout here,
rather than only logging at debug level?

Every other block in this patch polls its init-done bit and fails probe on
timeout: QM_INIT_DONE, SCH_STATUS_SCH_MEM_INIT_DONE, the TM BM/POL/PM bits
and the FE hash init.

If the FE memory-init walk is still running, the table flush and the writes
that follow could be lost. That covers the LPB, VOQPOL, FWDRSLT, SDB and
CLASS entries that steer GE traffic to the CPU VOQs. Could RX then get no
traffic, or misrouted traffic, with nothing reported?

> +	for (i = 0; i < ARRAY_SIZE(fe_flush_tables); i++) {
> +		ret = fe_table_flush(dev, fe, fe_flush_tables[i]);

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ethernet/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..1e829e4769caf
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c

[ ... ]

> +#define NI_CPUXRAM_CFG			0x1d8
> +#define   NI_CPUXRAM_PKT_DIS_MASK	GENMASK(10, 0)
> +#define   NI_CPUXRAM_PTR_TOGGLE		GENMASK(9, 0)

[Severity: Low]
Can both of these definitions be right? They overlap in the same
NI_CPUXRAM_CFG register.

cs_ne_xram_init() clears bits 10:0 as "packet enable", then pulses bits 9:0
as a pointer toggle:

    ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PKT_DIS_MASK, 0);
    ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PTR_TOGGLE, NI_CPUXRAM_PTR_TOGGLE);
    ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PTR_TOGGLE, 0);

cs_ne_hw_cleanup() sets bits 10:0 as "packet disable" before it asserts the
resets.

There are 9 RX and 2 TX XRAM instances, which would fit an 11-bit
per-instance disable field. If that is the real layout, the toggle is just a
short disable/enable of RX0-8 and TX0.

If bits 9:0 really are pointer toggles, does the teardown write toggle
pointers instead of stopping packet writes?

[ ... ]

> +static int cs_ne_qm_init_cfg(struct cs_ne *ne)
> +{
> +	u32 val;
> +
> +	val = FIELD_PREP(QM_MAX_PKT_LEN, CS_NE_MAX_PKT_LEN) |
> +	      FIELD_PREP(QM_MTU, (ETH_DATA_LEN + ETH_HLEN) & 0xff) |
> +	      FIELD_PREP(QM_EGRESS_FC_INT_THRESHOLD, 1);

[Severity: Low]
What value is intended for QM_MTU? ETH_DATA_LEN + ETH_HLEN is 1514 (0x5ea),
so the 8-bit field GENMASK(15, 8) gets 0xea, which is 234.

The & 0xff gets past the FIELD_PREP() compile-time range check by dropping
the high bits. The result matches neither the standard frame size nor the
advertised jumbo limits: max_mtu is 8988, and QM_MAX_PKT_LEN and
NI_MAX_PKT_SIZE are 9022.

If the field uses some other unit, should the value be computed in that
unit?

> +	qm_wr(ne, QM_CONFIG_0, val);

[ ... ]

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

[Severity: Low]
This isn't a bug, but the header comment doesn't look accurate.
cs_ne_rx_cleanup() is also called from cs_ne_hw_cleanup() on remove and
shutdown. By then probe has set hw_active, cleared rx_stopping and pushed
buffers into the QM FIFO.

Those buffers are in CS_NE_RX_HW, and freeing them is only safe because of
the dma_quiesced check. Could the comment describe both callers?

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
Is there any way to recover once txq->fault is set? Nothing ever clears it.

After one out-of-range RPTR read:

- every later cs_ne_tx_complete() returns at the top
- cs_ne_tx_arm_timer() no longer rearms
- cs_ne_start_xmit() returns NETDEV_TX_BUSY
- cs_ne_open() fails:

    if (READ_ONCE(ne->txq.fault))
        return -EIO;

All three GMACs stop, and ifdown/ifup cannot bring them back.

The in-flight skbs, their socket memory charges and their DMA mappings stay
held until cs_ne_hw_cleanup() runs at unbind or shutdown. If the reset
assertion there fails (dma_pinned), they are never freed.

Refusing to reclaim descriptors the device may still own makes sense. Would
an engine reset path be possible here? If not, could the commit message or
the Kconfig help mention this fail-stop behaviour?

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
> +	for (i = 0; i < nbufs; i++)
> +		dma[i] = readl(desc + CS_NE_RX_BUF_ADDR + i * 4) & XRAM_BUF_MASK;
> +	valid = cs_ne_rx_claim(port, dma, bufs, nbufs) && valid;
> +	if (!valid || (w1 & XR_ERROR)) {
> +		DEV_STATS_INC(ndev, rx_errors);
> +		goto recycle;
> +	}

[Severity: Medium]
Should the XR_ERROR check come before these structural checks?

A descriptor the hardware flagged with XR_ERROR would normally be counted in
rx_errors and recycled. cs_ne_rx_packet() returns false first in two cases:

- the descriptor lacks HDRE_CPU_HEADER_HI
- pkt_size is above about 14326 bytes, so nbufs exceeds CS_NE_RX_MAX_BUFS

In either case cs_ne_rx_poll() sets the sticky port->rx_fault.

cs_ne_rx_poll() has already validated NEXT_LINK by this point. Could it step
past the descriptor instead?

If the NI reports errored or oversized wire frames this way, could a single
received frame stop RX on the port for good? cs_ne_open() reloads rd from
NI_CPUXRAM_CPU_CFG_RX, so a reopen reads the same descriptor and faults
again.

[ ... ]

> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +		units = (next > rd ? next : port->rx_end) - rd;
> +		if (!cs_ne_rx_packet(port, desc, w1, units * 8, &recycled)) {
> +			fault = true;
> +			break;
> +		}

[Severity: Medium]
What happens when a descriptor straddles the end of the port's XRAM slice?

When NEXT_LINK wraps (next < rd), units only covers rd up to rx_end.
cs_ne_rx_packet() reads the HDRE words at +8/+12 and the buffer pointers
from +40 straight on from ne->xram + rd * 8, with no wrap back to rx_first.

A split descriptor therefore fails the desc_len checks and is treated as
ring corruption:

    if (fault && !READ_ONCE(port->rx_fault)) {
        WRITE_ONCE(port->rx_fault, true);

>From then on cs_ne_rx_rearm() leaves the interrupt masked and NAPI is never
scheduled again. A reopen clears rx_fault, but cs_ne_open() reloads rd from
NI_CPUXRAM_CPU_CFG_RX, which still points at the same descriptor.

The GE0/GE1 slices are 525 units and a descriptor needs 6 or more. If the NI
lays descriptors out contiguously, wouldn't one be split within roughly 90
packets?

Does the hardware guarantee that descriptors never wrap, or should the
wrapped part be read from rx_first?

[ ... ]

> +static void cs_ne_get_fixed_state(struct phylink_config *config,
> +				  struct phylink_link_state *state)
> +{
> +	/* Resolve RX-only PAUSE against a fixed partner advertising asymmetry. */
> +	if (linkmode_test_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT,
> +			      state->lp_advertising) &&
> +	    !linkmode_test_bit(ETHTOOL_LINK_MODE_Pause_BIT,
> +			       state->lp_advertising)) {
> +		linkmode_set_bit(ETHTOOL_LINK_MODE_Pause_BIT, state->advertising);
> +		linkmode_set_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT,
> +				 state->advertising);
> +	}
> +}

[Severity: Medium]
Does this work around phylink's capability model? cs_ne_probe_port() sets:

    port->phylink_config.mac_capabilities = MAC_10 | MAC_100 | MAC_1000FD;

This has no MAC_SYM_PAUSE or MAC_ASYM_PAUSE, so phylink validates supported
and link_config.advertising without the pause bits.

This hook adds the bits back into state->advertising, and
phylink_get_fixed_state() resolves pause from that unvalidated mask. ethtool
ksettings_get and the emulated MII reads would then show Pause/Asym_Pause as
advertised, while supported lacks them.

cs_ne_probe_port() also installs the hook only when the fixed-link node has
neither link-gpios nor link-gpio. With a link GPIO, rx_pause is never
resolved and cs_ne_mac_link_up() always sets NI_MAC_RX_FLOW_DISABLE:

    if (mode != MLO_AN_FIXED || duplex != DUPLEX_FULL || !rx_pause)
        val |= NI_MAC_RX_FLOW_DISABLE;

That means the asymmetric-partner case from the commit message is not
handled on those boards. A symmetric-pause partner gets no RX flow control
either, even though the MAC can honour received PAUSE frames.

Would it be simpler to declare MAC_SYM_PAUSE | MAC_ASYM_PAUSE and ignore
tx_pause in mac_link_up()?

[ ... ]

> +static const struct net_device_ops cs_ne_netdev_ops = {
> +	.ndo_open = cs_ne_open,
> +	.ndo_stop = cs_ne_stop,
> +	.ndo_start_xmit = cs_ne_start_xmit,
> +	.ndo_set_mac_address = eth_mac_addr,
> +	.ndo_validate_addr = eth_validate_addr,
> +	.ndo_eth_ioctl = cs_ne_eth_ioctl,
> +};

[Severity: Low]
Is the MAC address ever written to the hardware? eth_mac_addr only updates
the software copy, there is no .ndo_set_rx_mode, and ne->addresses[] only
reaches eth_hw_addr_set().

cs752x_fe_init() also installs a catch-all class rule that forwards to the
CPU VOQ without matching the destination address:

    ret = fe_cpu_path_setup(dev, fe, CS_CLASS_CATCHALL_IDX, 0, 1,
                            CS_CPU_PORT0_VOQ_BASE,
                            CS_CLASS_CATCHALL_RULE_PRIORITY);

cs_ne_ni_init() sets NI_MC_ACCEPT_ALL as well.

Together these make every port permanently promiscuous. Flooded and
unknown-unicast traffic for other hosts reaches the CPU and is only dropped
later as PACKET_OTHERHOST. IFF_PROMISC and MAC address changes have no
effect on the hardware.

Could the commit message at least mention this?

[ ... ]

> +static int cs_ne_cache_addresses(struct cs_ne *ne)
> +{

[ ... ]

> +		ret = of_get_mac_address(np, ne->addresses[id]);
> +		if (ret == -EPROBE_DEFER)
> +			return ret;
> +		if (ret) {
> +			eth_random_addr(ne->addresses[id]);
> +			ne->random_addresses |= BIT(id);
> +		}

[Severity: Low]
The binding added in "dt-bindings: net: Add Cortina CS7542 network engine"
says:

    The three GMAC station addresses share their first five bytes in NI
    registers; only the last byte is independent for each port.

cs_ne_mac_link_up() has a comment saying the same.

Here each port without a DT address gets a fully random address, so two such
ports end up with different 5-byte prefixes. eth_mac_addr also accepts any
address from userspace.

Nothing writes the station address into the NI. Can the netdev therefore
report an address the hardware cannot hold? This would matter once TX PAUSE
or NI address filtering is used.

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

[Severity: Medium]
Is it safe for cs_ne_hw_cleanup() to assert the resets without waiting for
the LSO TX DMA and the QM CPU-path DDR writer to go idle? The readl() only
flushes the posted write.

The probe comment ("Reset pulse width, not an inferred DMA idle condition")
suggests that no idle condition is checked anywhere.

Right after this the RX pages are unmapped and freed, and the TX descriptor
ring is released. If AXI transactions are still in flight when reset is
asserted, could the interconnect stall? Could a final QM write land in a
page that has already gone back to the allocator?

Does CS7542 have idle status bits that could be polled here?

[ ... ]

> +	for (i = 0; i < CS_NE_NUM_RESETS; i++)
> +		ne->resets[i].id = cs_ne_reset_names[i];
> +	ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "exclusive engine resets\n");

[Severity: Low]
Is there an in-tree provider for these seven resets? The binding example in
"dt-bindings: net: Add Cortina CS7542 network engine" includes:

    #include <dt-bindings/reset/cortina,cs7542-reset.h>

It uses CS7542_RESET_NI through CS7542_RESET_NI_XRAM, but that header does
not exist at the end of the series. dt_binding_check runs the examples
through cpp, so the example would fail to build.

There is also no in-tree reset provider, and no binding for the global
syscon behind the cortina,global-syscon phandle. As a result cs_ne_probe()
cannot succeed on anything in the tree.

The MAINTAINERS change says the reset provider is maintained separately.
Should that dependency series be referenced or included?

[ ... ]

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

[Severity: Low]
Does the network engine need clocks or a power domain enabled before these
register accesses? cs_ne_probe() has no devm_clk_get_enabled() and no
runtime PM, and the binding describes no clocks. This depends on the
bootloader leaving the engine clocks running.

If a clock provider later models these clocks, could clk_disable_unused gate
them so that the first NI access hangs? Adding clocks at that point would
also need a binding ABI change.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-b4-cs7542-ethernet-v12-0-388c22942101%40gmail.com
