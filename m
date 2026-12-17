Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499756;
	b=2OG+aYRwMHZnqINHj62EJf9g0ovYXhnRb/jW+tNWYogJCC9anRDRKiCzmRbATUkD0wxC
	 kwrOR2iGqMJS2G89lcq0rFFgyLHunI380stueXrmn3/uwt70HTpH/9IS6tMAw9fdIDHYN
	 G9bK1LAs6/wFFnSZ6W0gUvoRKvRgGmEUxzk/mcHam+5XINAV4UObnHKPB2HyoEaQVqRJR
	 dSrKKNjrLSiPv8AkkkCvfuYo6OiOBt7ntRFgCZyRDG+YrUIQGfU/5iAqNBK9FBAYoI5EZ
	 kydrOTofyo4Jq8vkv7TzkPOjI4Mu12h/qLiMhvRnFNYGxQWpD13rShANQDh+62QYd+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499756;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qklDbe1ekHQEkM/tNnxW2PesiJuTlE48W6vTL7Uxuds=;
	b=YOFRelTXnPxxzswJxl57WATpFDZ/lVtpNIissGaxpUjPoktAcN9YxgEPtn9t5nIDSPw4
	 ahgL3MK4Ms6U0+fOTr8yXOhkOKyUhtKeRB11AMfR+ykt2dQjH39Xf8mignPv/8FRNCUA/
	 TllHk6wvSnQ6onHeS/jkqOmo2C9gFUG09lXQmAO12KPXlaTPUFIL1paPrNzn+GpRl3OtP
	 +kuxKXWqSI15+Qz1OwLB/Hrw9cfiIpYjV9iqI9MKTNjUZIBCf3wk9mt6133zutfbMMMVv
	 bjjcgoHcXxFSnFFo5SDUMSWdin93W2p+BiAOocJfNtOHxs31qpc9ByCgGPQo9QXlKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giu9z1ts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1405760A260F;
	Thu, 17 Dec 2026 09:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giu9z1ts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8481F0156F;
	Thu, 17 Dec 2026 09:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499755;
	bh=qklDbe1ekHQEkM/tNnxW2PesiJuTlE48W6vTL7Uxuds=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=giu9z1tsGd0yHY4OcIeIU5rFTGXX8hZQ7ruUE7RfEc2z+N1bR+3/uD4i9VP2aQrY0
	 X7MgISESOia653eBeTr45c+zJlQ8s6RyRdun/+Bh6HypZCx9GmnUm5eSqM09+vHUJ2
	 jnhIOQOKDOL6xQXptd81Avfcrkg4xQRVyx5/OgmnXdlSpbjFuLqY/MbSO1y7QEDPab
	 pCE00pPgRi3S4y3KcnrxL3CmDBZ4NdkYE+JqmWLLSkWSMOvIXeZ584QVzDWI1U2sq9
	 gj8WnINos5942AuUwxyh3Vih706QLw90oSN3WyrSM+lvUlDkCaM1gEFxYHnHKfVzU7
	 91VHxXPxsfJ3g==
Subject: Re: [net-next v3 7/7] net: z87: introduce the MEN Z87 ethernet driver
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:14 +0000
Message-ID: <179749975469.3147.10739063107295830832@kernel.org>
In-Reply-To: <20261214152855.68066-8-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-8-dev-josejavier.rodriguez@duagon.com>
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

Thank you for your contribution! Sashiko AI review found 26 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 8 · Low: 16

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A failed watchdog restart leaves NAPI disabled, and the next
  stop then hangs forever while holding RTNL.
- [High] net: z87: z87_start_xmit() returns int instead of netdev_tx_t
- [Medium] z87_process_rx() reads RXEMPTY0/1 once and then loops up to
  'weight' iterations.
- [Medium] z87_start_xmit() and z87_reclaim_tx() protect the TX ring with
  spin_lock_bh()/spin_unlock_bh() on np->tx_lock.
- [Medium] TX/RX error statistics do not match the uAPI definitions.
- [Medium] TXEMPTY0/1 is never re-initialised after a core reset, while
  the driver resets cur_tx/dty_tx to 0 and z87_bd_setup() zeroes every…
- [Medium] The INT_MASK setup only clears the four bits in Z087_IRQ_ALL
  (TXF/TXE/RXF/RXE).
- [Medium] net: z87: unused-but-set legacy_parity breaks WERROR build
- [Medium] net: z87: unbounded multicast CRC loop under
  raw_spin_lock_irqsave
- [Medium] net: z87: ioremap virtual address leaked to userspace via
  dev->base_addr
- [Low] NET_MEN_Z087 does not select CRC32, but men_z87_main.c calls
  ether_crc() (bitrev32(crc32_le(...))) in z87_hash_table_setup().
- [Low] The commit message says the Z87 core 'is based on the OpenCores
  10/100 Mbps ethernet MAC'.
- [Low] The driver implements ethtool .get_msglevel/.set_msglevel on
  np->msg_enable and sets a default of netif_msg_init(-1,…
- [Low] Comments describe the buffer descriptors as living in the MMIO
  window, which does not match the code.
- [Low] z87_rx_bd_is_full(rx0, rx1, pos) returns true when the RXEMPTY
  bit is set.
- [Low] men_z87_regs.h documents Z087_REG_MAC_ADDR0 as 'MAC Addr[0-3]'
  and Z087_REG_MAC_ADDR1 as 'MAC Addr[4-5]'.
- [Low] In z87_dev_register(), the comment 'Tell the stack that the
  hardware handles the FCS' precedes 'dev->hw_features |= NETIF_F_RXFCS'.
- [Low] Unsigned values are printed with %d: skb->len (unsigned int) in
  'tx frame too long (%d bytes)', tx_idx (unsigned int) in 'DMA mapping…
- [Low] z87_reset_task() calls rtnl_trylock() and simply returns on
  contention, so the TX-timeout recovery is skipped rather than…
- [Low] z87_mac_link_down() calls netif_stop_queue() without np->tx_lock
  and without recording link state.
- [Low] z87_probe() sets REG_COREREV_IRQNEWEN ('Enable new interrupt
  behavior') and reads it back.
- [Low] z87_wait_core_idle() polls for RX_IDLE|TX_IDLE with
  Z087_IDLE_TIMEOUT_US = 10000 (10 ms), and every z87_core_reset() uses…
- [Low] The TX watchdog diagnostic in z87_reset_task() computes tx_full
  from the TXEMPTY bit of np->cur_tx, the next slot software will fill.
- [Low] net: z87: z87_pass_packet() uses legacy dev_alloc_skb() in NAPI
  context
- [Low] net: z87: atomic busy-wait polling in sleepable
  z87_wait_status_busy_change()
- [Low] net: z87: drop __iomem type safety via unsigned long
  dev->base_addr casts

--

net: z87: introduce the MEN Z87 ethernet driver

This adds a driver for the duagon (formerly MEN) Z87 ethernet IP core. The
core is based on the OpenCores 10/100 Mbps MAC and is exposed through the
MEN Chameleon Bus. The patch adds the core driver logic plus the Kconfig,
Makefile and MAINTAINERS entries, with separate 64-entry TX and RX rings.

> Add the driver for the duagon (formerly MEN) Z87 ethernet IP core. The
> core is based on the OpenCores 10/100 Mbps ethernet MAC and is exposed
> to the host through the MEN Chameleon Bus (MCB).

[Severity: Low]
This isn't a bug, but the tree already supports the OpenCores 10/100 Mbps
MAC with drivers/net/ethernet/ethoc.c (CONFIG_ETHOC).

The new driver repeats much of the same code:

  - register model (MODER, INT_SOURCE/INT_MASK, PACKETLEN, MAC_ADDR0/1,
    HASH0/1)
  - OETH_* BD status bits
  - MAC address byte packing
  - TX/RX error decoding

Could the commit message explain why ethoc can't be extended instead? For
example, it could get an MCB binding plus support for the MEN extensions:
BDSTART host memory descriptors, TXEMPTY/RXEMPTY bitmaps, COREREV IRQ mode
and the I2C EEPROM.

> diff --git a/drivers/net/ethernet/men/Kconfig b/drivers/net/ethernet/men/Kconfig
> new file mode 100644
> index 0000000000000..c4c94f5036f8a
> --- /dev/null
> +++ b/drivers/net/ethernet/men/Kconfig
> @@ -0,0 +1,34 @@

[ ... ]

> +config NET_MEN_Z087
> +	tristate "Z087 ethernet devices"
> +	depends on I2C
> +	depends on MCB
> +	select PHYLINK
> +	select MII
> +	select I2C_ALGOBIT

[Severity: Low]
Should this also select CRC32 and BITREVERSE?

z87_hash_table_setup() calls ether_crc(), which expands to
bitrev32(crc32_le(...)). CRC32 is a promptless tristate that users of
<linux/crc32.h> are expected to select. PHYLINK, MII and I2C_ALGOBIT
don't select it.

The link would fail with CRC32=n, or with NET_MEN_Z087=y and CRC32=m.
ETHOC selects both CRC32 and BITREVERSE for the same MAC.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_main.c b/drivers/net/ethernet/men/z87/men_z87_main.c
> new file mode 100644
> index 0000000000000..eef533710a886
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_main.c
> @@ -0,0 +1,1231 @@

[ ... ]

> +#define Z087_ETHBUF_SIZE	0x1000		/* size of 1 BD, PAGESZ aligned */
> +#define Z087_CFGREG_SIZE	0x800		/* all from MODER to last Rx BD */

[Severity: Low]
This isn't a bug, but is this comment accurate? In this driver the
descriptors are not in the MMIO window.

z87_probe() allocates the descriptor table with dma_alloc_coherent() and
programs it through Z087_REG_BDSTART. The table is laid out Rx first:

	np->rx_desc = (struct z87_desc *)np->bd_base;
	np->tx_desc = np->rx_desc + Z087_RBD_NUM;

The comments in men_z87_main.h say the same as this one. They give "BD
location = base + 0x400 - base + 0x7ff", and describe struct z87_bd and
struct z87_desc as "located between z87_base+0x400 and z87_base+0x800".

Those comments also describe the Rx BDs as the tail of the table, which is
the OpenCores TX-first order. The code puts Rx first.

Could these comments describe the host memory layout the code actually
uses?

[ ... ]

> +static void z87_save_mac(struct net_device *dev, const u8 *mac)
> +{
> +	z87_write32(dev, Z087_REG_MAC_ADDR0,
> +		    mac[2] << 24 |
> +		    mac[3] << 16 |
> +		    mac[4] << 8 |
> +		    mac[5]
> +	);
> +
> +	z87_write32(dev, Z087_REG_MAC_ADDR1, mac[0] << 8 | mac[1]);
> +}

[Severity: Low]
This isn't a bug, but men_z87_regs.h documents these registers as:

    #define Z087_REG_MAC_ADDR0	0x40	        /* MAC Addr[0-3] */
    #define Z087_REG_MAC_ADDR1	0x44	        /* MAC Addr[4-5] */

z87_save_mac() and z87_load_mac() actually put mac[2..5] in ADDR0 and
mac[0..1] in ADDR1. The accessors match the OpenCores layout that ethoc
uses, so the register comments look like the part that needs fixing.

[ ... ]

> +static int z87_dev_register(struct net_device *dev)
> +{
> +	int res;
> +
> +	/* Tell the stack that the hardware handles the FCS */
> +	dev->hw_features |= NETIF_F_RXFCS;

[Severity: Low]
This isn't a bug, but the comment doesn't describe NETIF_F_RXFCS. The flag
means the FCS is kept in the received skb data.

z87_pass_packet() handles it correctly by stripping ETH_FCS_LEN only when
RXFCS is off.

[ ... ]

> +static bool z87_rx_bd_errors(struct net_device *dev, unsigned int idx)
> +{

[ ... ]

> +	if (rx_err_flags & OETH_RX_BD_LATECOL)
> +		DEV_STATS_INC(dev, collisions);

[ ... ]

> +static void z87_tx_bd_errors(struct net_device *dev, int idx)
> +{
> +	const u16 tx_err_mask = OETH_TX_BD_DEFER | OETH_TX_BD_CARRIER |
> +		OETH_TX_BD_UNDERRUN | OETH_TX_BD_RETLIM |
> +		OETH_TX_BD_LATECOL | OETH_TX_BD_RETRY;
> +	struct z87_private *np = netdev_priv(dev);
> +	u16 tx_bd_flags;
> +
> +	tx_bd_flags = z87_tbd_get_flags(np, idx, tx_err_mask);
> +	if (!tx_bd_flags)
> +		return;

[ ... ]

> +	DEV_STATS_INC(dev, tx_errors);
> +	DEV_STATS_ADD(dev, collisions, (tx_bd_flags & OETH_TX_BD_RETRY) >> 4);

[Severity: Medium]
Are frames that were sent successfully counted as tx_errors here?

OETH_TX_BD_DEFER is the defer status and OETH_TX_BD_RETRY is a 4-bit retry
count. On a half-duplex link, a frame that was deferred or retried and
then sent still has those bits set. It reaches
DEV_STATS_INC(dev, tx_errors), although z87_start_xmit() already counted
it as sent with dev_sw_netstats_tx_add().

z87_rx_bd_errors() also counts the RX late collision bit in
dev->stats.collisions. include/uapi/linux/if_link.h defines that counter
as collisions during packet transmission.

ethoc accounts the same way: its TX_BD_STATS includes TX_BD_DF and the
retry mask. That looks like the same problem rather than a reason to
copy it.

> +static int z87_wait_core_idle(struct net_device *dev)
> +{
> +	const u32 idle_mask = OETH_MODER_RX_IDLE | OETH_MODER_TX_IDLE;
> +	u32 status;
> +	int res;
> +
> +	res = read_poll_timeout(z87_read32, status,
> +				(status & idle_mask) == idle_mask,
> +				Z087_IDLE_POLL_US, Z087_IDLE_TIMEOUT_US,
> +				false, dev, Z087_REG_MODER);

[Severity: Low]
Is the 10 ms Z087_IDLE_TIMEOUT_US always long enough?

np->features enables OETH_MODER_EXDFREN, and half duplex is supported.
Clearing TXEN may let a transmission in progress finish instead of
aborting it. If so, deferral and backoff on a busy 10 Mbit/s half-duplex
segment can take more than 10 ms.

If z87_hw_stop() hits that timeout, it sets __Z87_HW_DEAD. The interface
then won't start until a later z87_hw_recover() reset succeeds.

The comment in z87_core_reset() suggests the reset takes effect at once.
Does the hardware guarantee that?

[ ... ]

> +static int z87_chipset_init(struct net_device *dev)
> +{

[ ... ]

> +	/* attach BD desc table address to hardware */
> +	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);
> +
> +	/* initialize all 64 Rx BDs as empty (ready for hardware) */
> +	z87_write32(dev, Z087_REG_RXEMPTY0, 0xffffffff);
> +	z87_write32(dev, Z087_REG_RXEMPTY1, 0xffffffff);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	/* set management indices */
> +	np->cur_tx = 0;
> +	np->dty_tx = 0;
> +	np->cur_rx = 0;

[Severity: Medium]
What state is TXEMPTY0/1 in at this point?

RXEMPTY is re-armed explicitly, but TXEMPTY is never written after a core
reset. Meanwhile cur_tx/dty_tx go back to 0 and z87_bd_setup() zeroes
every TX descriptor. The only reason to think the TX ownership bits get
reset is the comment in z87_core_reset() ("Clearing RXEN/TXEN resets the
RX/TX areas").

If the reset leaves the bitmap alone, BDs that were doorbelled but never
sent stay owned by the hardware once TXEN is set again. Those descriptors
now have a zero address and length, and the driver's view of the ring no
longer matches the hardware.

If the reset marks all TX BDs empty, z87_hw_stop() runs
z87_reclaim_tx(dev, 0) right after z87_core_reset(). That call would
report unsent frames to BQL as completed, instead of z87_clean_tx_ring()
counting them as tx_dropped.

Should TXEMPTY be re-initialised here as well?

[ ... ]

> +static void z87_reclaim_tx(struct net_device *dev, int budget)
> +{

[ ... ]

> +	if (!test_bit(__Z87_DOWN, &np->state) && netif_queue_stopped(dev) &&
> +	    (np->cur_tx - np->dty_tx) <= (Z087_TBD_NUM / 2))
> +		netif_wake_queue(dev);

[Severity: Low]
Can this wake the queue again after a link down?

z87_mac_link_down() in men_z87_phy.c calls netif_stop_queue(np->dev). It
doesn't take tx_lock or record the link state.

The queue-stopped bit is used for both "ring full" and "link down". The
next NAPI poll, from a TX completion or error interrupt, would wake the
queue while the carrier is off.

Frames can then be posted to the hardware until linkwatch deactivates the
qdisc. Carrier down isn't an urgent linkwatch event, so that can take up
to about a second.

[ ... ]

> +static void z87_reset_task(struct work_struct *work)
> +{
> +	struct z87_private *np = container_of(work,
> +					      struct z87_private,
> +					      reset_task);
> +	struct net_device *dev = np->dev;
> +	bool queue_stopped, tx_full;
> +
> +	/* On contention, the next watchdog timeout calls us again */
> +	if (!rtnl_trylock())
> +		return;

[Severity: Low]
Is it ok to drop the reset when rtnl_trylock() fails?

The trylock is needed because z87_close() calls cancel_work_sync() with
RTNL held. When it fails, the reset is skipped instead of rescheduled.

dev_watchdog() fires again every watchdog_timeo (5 seconds) while the queue
stays stopped, so recovery is delayed rather than lost. Each contention
adds at least one watchdog period.

Could the work requeue itself instead, for example as delayed work?

> +
> +	if (!netif_running(dev) || !netif_carrier_ok(dev))
> +		goto unlock;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	queue_stopped = netif_queue_stopped(dev);
> +	tx_full = z87_tx_full(dev, np->cur_tx & (Z087_TBD_NUM - 1));
> +	spin_unlock_bh(&np->tx_lock);

[Severity: Low]
This isn't a bug, but does this check the right descriptor?

np->cur_tx is the next slot software will fill. Hardware doesn't own it
unless the ring is completely full, so the message will nearly always say
"empty".

The descriptor whose completion is overdue is the oldest outstanding one,
np->dty_tx.

[ ... ]

> +	if (z87_hw_stop(dev) < 0)
> +		goto unlock;
> +	if (z87_hw_start(dev) < 0)
> +		goto unlock;

[Severity: High]
What happens to NAPI if z87_hw_start() fails here after z87_hw_stop()
succeeded?

By this point z87_hw_stop() has called phylink_stop() and napi_disable().
z87_hw_start() can return before napi_enable() in two ways:

  - z87_chipset_init()->z87_core_reset() times out
  - z87_bd_setup()->z87_alloc_rx_bd() fails one of its 64
    dma_alloc_coherent() calls

z87_hw_start() {
    ...
	res = z87_chipset_init(dev);
	if (res < 0) {
		netdev_err(dev, "Failed to initialize chipset\n");
		return res;
	}
    ...
	napi_enable(&np->napi);
    ...
}

Neither path sets __Z87_HW_DEAD, and z87_reset_task() just jumps to
unlock. The interface stays up with NAPI disabled and phylink stopped.

Later, z87_close() calls z87_hw_stop() again. That happens on ip link set
down, from unregister_netdev() in z87_remove(), or from dev_close() in
z87_shutdown().

z87_hw_stop() only returns early when __Z87_HW_DEAD is set. So
phylink_stop() runs a second time, and phy_stop() warns about being called
from state HALTED. napi_disable() runs a second time too, and
napi_disable_locked() waits in:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

On an already disabled NAPI instance those bits stay set. Doesn't this
loop forever while holding rtnl_mutex and the netdev instance lock?

[ ... ]

> +static inline bool z87_rx_bd_is_full(u32 rx0, u32 rx1, unsigned int pos)
> +{
> +	return (pos < 32) ? !!(rx0 & BIT(pos)) : !!(rx1 & BIT(pos - 32));
> +}

[Severity: Low]
This isn't a bug since nothing calls it, but is this helper's name
inverted? It returns true when the RXEMPTY bit is set.

Elsewhere a set bit means empty: z87_process_rx() treats it that way, and
z87_chipset_init() writes 0xffffffff to mark every BD empty.

There is also an unused z87_rbd_is_empty() in men_z87_hw.h. It checks the
in-descriptor OETH_RX_BD_EMPTY bit, which the driver never relies on.

Could both helpers be dropped?

[ ... ]

> +static int z87_process_rx(struct napi_struct *napi, int weight)
> +{

[ ... ]

> +	if (rx_reg & BIT_ULL(cur_rx))
> +		return 0;
> +
> +	for (i = 0; i < weight; i++) {
> +		z87_pass_packet(napi, cur_rx);
> +		frames++;
> +
> +		cur_rx = z87_next_bd(cur_rx, Z087_RBD_NUM);
> +		np->cur_rx = cur_rx;
> +
> +		/* are we done ? */
> +		if (rx_reg & BIT_ULL(cur_rx))
> +			break;
> +	}

[Severity: Medium]
Can this loop wrap around the RX ring?

rx_reg is a one-time snapshot. z87_pass_packet() always ends with
z87_rx_complete(), which gives the BD back to the hardware.

Suppose the snapshot shows all 64 BDs full and weight is larger than
Z087_RBD_NUM. The loop then passes the starting BD and processes BDs it
already returned to the hardware. Their old length field is still there
and the error flags were cleared, so stale or partly overwritten buffers
get copied into new skbs.

np->cur_rx then ends at (start + weight) % 64, which no longer matches the
hardware's fill position.

The normal net_rx_action() budget is 64. Busy polling, however, calls
napi_poll(napi, budget) with sk->sk_busy_poll_budget. A CAP_NET_ADMIN user
can raise that well above 64 with SO_BUSY_POLL_BUDGET.

Should the loop be bounded by min(weight, Z087_RBD_NUM)?

[ ... ]

> +static int z87_start_xmit(struct sk_buff *skb, struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	dma_addr_t dma_hndler = 0;
> +	unsigned int tx_idx = 0;
> +
> +	spin_lock_bh(&np->tx_lock);

[Severity: High]
Shouldn't z87_start_xmit() return netdev_tx_t?

ndo_start_xmit in struct net_device_ops returns netdev_tx_t, which is
enum netdev_tx rather than int. GCC accepts the assignment in
z87_netdev_ops, but the function type still doesn't match the
callback.

With clang kCFI enabled, the indirect call in __netdev_start_xmit()
checks for the netdev_tx_t prototype. The first transmitted frame
would then hit a CFI failure. clang can also report the mismatch with
-Wincompatible-function-pointer-types-strict.

The body already returns NETDEV_TX_OK and NETDEV_TX_BUSY, so only the
prototype needs to change.

[Severity: Medium]
Is spin_lock_bh() safe here when netpoll calls this function?

netpoll_send_skb() calls into the driver with hard IRQs disabled:

	local_irq_save(flags);
	ret = __netpoll_send_skb(np, skb);

Documentation/networking/netdevices.rst also says ndo_start_xmit "will be
called with interrupts disabled by netconsole". poll_napi() calls
napi->poll(napi, 0) with IRQs disabled as well. That reaches
z87_poll()->z87_reclaim_tx() and takes the same lock.

spin_unlock_bh() goes through __local_bh_enable_ip(), which has
lockdep_assert_irqs_enabled(). So every netconsole transmit on this NIC
would hit that assertion. The driver doesn't set IFF_DISABLE_NETPOLL.

There is also a possible deadlock. A netpoll transmit from atomic context
could interrupt the NAPI softirq on the same CPU while z87_reclaim_tx()
holds tx_lock. Wouldn't z87_start_xmit() then spin on that lock forever?

[ ... ]

> +	if (unlikely(skb->len > Z087_ETHBUF_SIZE)) {
> +		netdev_warn(dev, "tx frame too long (%d bytes)\n", skb->len);
> +		goto drop;
> +	}
> +
> +	if (skb_put_padto(skb, ETH_ZLEN))
> +		goto unlock;
> +
> +	dma_hndler = dma_map_single(np->dma_dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (unlikely(dma_mapping_error(np->dma_dev, dma_hndler))) {
> +		netdev_err(dev, "DMA mapping error for tx buffer %d\n", tx_idx);
> +		goto drop;
> +	}

[Severity: Low]
This isn't a bug, but skb->len and tx_idx are unsigned and should be
printed with %u. The same applies to the u32 index in "Failed to allocate
Rx buffer %d" in z87_alloc_rx_bd().

[ ... ]

> +static int z87_probe(struct mcb_device *mdev,
> +		     const struct mcb_device_id *id)
> +{

[ ... ]

> +	/* Ensure core is in a quiescent state and IRQs disabled from the start */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);

[Severity: Medium]
Does this leave INT_MASK bits 4-6 in whatever state earlier software left
them?

z87_disable_irqs() only clears the four bits in Z087_IRQ_ALL. The 0x7f
write shows the core has seven interrupt sources; in the OpenCores layout
the other three are BUSY, TXC and RXC. z87_irq() filters with
Z087_IRQ_ALL:

	status = z87_read32(dev, Z087_REG_INT_SRC) & Z087_IRQ_ALL;
	mask = z87_read32(dev, Z087_REG_INT_MASK);

	status &= mask;

	if (unlikely(!status)) {
		raw_spin_unlock(&np->lock);
		return IRQ_NONE;
	}

Say a bootloader or a previous kernel left the BUSY mask bit set, and RX
then runs out of BDs. That source is never acknowledged. Would the shared
line stay asserted until the spurious IRQ detector disables it for every
device on it?

Would writing 0 to Z087_REG_INT_MASK here avoid that?

[ ... ]

> +	np->msg_enable = netif_msg_init(-1, Z87_DEF_MSG_ENABLE);

[Severity: Low]
This isn't a bug, but nothing ever reads np->msg_enable. The driver has no
netif_msg_*() checks and no netif_err()/netif_warn() style calls. As a
result, "ethtool -s ethX msglvl ..." is accepted by
z87_ethtool_set_msglevel() but has no effect.

Hot path messages in z87_start_xmit() can't be silenced either, such as
"tx ring full, stopping queue" and "tx frame too long".

Could these be gated on netif_msg_tx_err(), or the msglevel support be
dropped?

[ ... ]

> +	/* force new interrupt behavior */
> +	z87_write32(dev, Z087_REG_COREREV,
> +		    z87_read32(dev, Z087_REG_COREREV) | REG_COREREV_IRQNEWEN);
> +
> +	if (!(z87_read32(dev, Z087_REG_COREREV)
> +		  & REG_COREREV_IRQNEWEN)) {
> +		netdev_warn(dev, "%s: Couldn't set to new IRQ behavior\n", __func__);
> +	}

[Severity: Low]
Should probe fail here instead of only warning?

The rest of the driver assumes the new interrupt mode. Completion relies
only on TXEMPTY/RXEMPTY and INT_SRC, and no per-descriptor IRQ request bit
is set.

On a core revision that doesn't accept REG_COREREV_IRQNEWEN, RX could
stall and TX would depend on the watchdog reset.

[ ... ]

> @@ -0,0 +1,1231 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* men_z87_main.c: MEN Z087 ethernet driver.
> + *
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#include <linux/mcb.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/device.h>
> +#include <linux/etherdevice.h>
> +#include <linux/netdevice.h>
> +#include <linux/workqueue.h>
> +#include <linux/interrupt.h>
> +#include <linux/spinlock.h>
> +#include <linux/if_ether.h>
> +#include <linux/if_vlan.h>
> +#include <linux/version.h>
> +#include <linux/module.h>
> +#include <linux/kernel.h>
> +
> +#include <linux/skbuff.h>
> +#include <linux/types.h>
> +#include <linux/fcntl.h>
> +#include <linux/delay.h>
> +#include <linux/errno.h>
> +#include <linux/sched.h>
> +#include <linux/i2c.h>
> +#include <linux/pci.h>
> +#include <asm/page.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/crc32.h>
> +#include <net/netdev_queues.h>
> +
> +#include "men_z87_main.h"
> +#include "men_z87_hw.h"
> +#include "men_z87_i2c.h"
> +#include "men_z87_phy.h"
> +
> +/* common driver defines */
> +#define MEN_ETH_ID_Z087		0x57
> +#define Z087_IDLE_POLL_US	10
> +#define Z087_IDLE_TIMEOUT_US	10000
> +#define Z087_ETHBUF_SIZE	0x1000		/* size of 1 BD, PAGESZ aligned */
> +#define Z087_CFGREG_SIZE	0x800		/* all from MODER to last Rx BD */
> +#define Z087_WD_TX_TIMEOUT		(5 * HZ)	/* 5 seconds TX wait timeout */
> +#define Z087_PACKLEN_DEFAULT	0x003c05fc	/* packet length defaults (without FCS) */
> +
> +#define Z87_DEF_MSG_ENABLE	  \
> +	(NETIF_MSG_DRV		| \
> +	 NETIF_MSG_PROBE	| \
> +	 NETIF_MSG_LINK		| \
> +	 NETIF_MSG_TIMER	| \
> +	 NETIF_MSG_IFDOWN	| \
> +	 NETIF_MSG_IFUP		| \
> +	 NETIF_MSG_RX_ERR	| \
> +	 NETIF_MSG_TX_ERR)
> +
> +/* MCAST defines */
> +#define MCAST_MULT_SHFT		26	/* bit shift to calculate hash bin */
> +#define MCAST_HASH_MASK		0x3f	/* pass up only lower 6 bit */
> +
> +/* IRQ defines */
> +#define Z087_IRQ_TX		(OETH_INT_TXF | OETH_INT_TXE)
> +#define Z087_IRQ_RX		(OETH_INT_RXF | OETH_INT_RXE)
> +#define Z087_IRQ_ALL		(Z087_IRQ_TX | Z087_IRQ_RX)
> +
> +static void z87_save_mac(struct net_device *dev, const u8 *mac)
> +{
> +	z87_write32(dev, Z087_REG_MAC_ADDR0,
> +		    mac[2] << 24 |
> +		    mac[3] << 16 |
> +		    mac[4] << 8 |
> +		    mac[5]
> +	);
> +
> +	z87_write32(dev, Z087_REG_MAC_ADDR1, mac[0] << 8 | mac[1]);
> +}
> +
> +static void z87_load_mac(struct net_device *dev, u8 *mac)
> +{
> +	u32 mac0_reg = 0, mac1_reg = 0;
> +
> +	mac0_reg = z87_read32(dev, Z087_REG_MAC_ADDR0);
> +	mac1_reg = z87_read32(dev, Z087_REG_MAC_ADDR1);
> +
> +	mac[0] = (mac1_reg >> 8) & 0xff;
> +	mac[1] = (mac1_reg >> 0) & 0xff;
> +	mac[2] = (mac0_reg >> 24) & 0xff;
> +	mac[3] = (mac0_reg >> 16) & 0xff;
> +	mac[4] = (mac0_reg >> 8) & 0xff;
> +	mac[5] = (mac0_reg >> 0) & 0xff;
> +}
> +
> +static void z87_hash_table_setup(struct net_device *dev)
> +{
> +	struct netdev_hw_addr *ha = NULL;
> +	u32 bin_pos = 0;
> +	u32 hash0 = 0;
> +	u32 hash1 = 0;
> +	u32 crc;
> +
> +	if (dev->flags & IFF_ALLMULTI) {
> +		/* Every multicast hash bin must match in all-multicast mode. */
> +		hash0 = 0xffffffff;
> +		hash1 = 0xffffffff;
> +	} else {
> +		netdev_for_each_mc_addr(ha, dev) {
> +			crc = ether_crc(ETH_ALEN, ha->addr);
> +			bin_pos = ((crc >> MCAST_MULT_SHFT) & MCAST_HASH_MASK);
> +
> +			if (bin_pos > 31)
> +				hash1 |= BIT(bin_pos - 32);
> +			else
> +				hash0 |= BIT(bin_pos);
> +		}
> +	}
> +
> +	z87_write32(dev, Z087_REG_HASH_ADDR0, hash0);
> +	z87_write32(dev, Z087_REG_HASH_ADDR1, hash1);
> +}
> +
> +static void z87_set_rx_mode(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +
> +	if (dev->flags & IFF_PROMISC) {
> +		if (!(z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO))
> +			z87_set_mode_flags(dev, OETH_MODER_PRO);
> +	} else {
> +		if (z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO)
> +			z87_clear_mode_flags(dev, OETH_MODER_PRO);
> +	}
> +
> +	z87_hash_table_setup(dev);

[Severity: Medium]
Does the multicast hash need to be computed under np->lock?

z87_set_rx_mode() takes np->lock, a raw spinlock, with interrupts
disabled and then calls z87_hash_table_setup(). That walks the whole
dev->mc list and runs ether_crc() on every entry, so the irqs-off
section grows with the number of multicast memberships.

Since the lock is raw, this is also true on PREEMPT_RT. Meanwhile
z87_irq() and the IRQ re-enable in z87_poll() spin on the lock.

ndo_set_rx_mode is already called with netif_addr_lock_bh() held,
which protects dev->mc. np->lock is only needed for the MODER and
HASH0/HASH1 register updates.

Could hash0 and hash1 be computed before taking np->lock, so that
only the register writes are inside it?

> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +}
> +
> +static inline int z87_tx_full(struct net_device *dev, int idx)
> +{
> +	if (idx < 32)
> +		return ~z87_read32(dev, Z087_REG_TXEMPTY0) & (BIT(idx));
> +	else
> +		return ~z87_read32(dev, Z087_REG_TXEMPTY1) & (BIT(idx - 32));
> +}
> +
> +static inline void z87_tx_doorbell(struct net_device *dev, int idx)
> +{
> +	if (idx < 32)
> +		z87_write32(dev, Z087_REG_TXEMPTY0, BIT(idx));
> +	else
> +		z87_write32(dev, Z087_REG_TXEMPTY1, BIT(idx - 32));
> +}
> +
> +static inline void z87_rx_complete(struct net_device *dev, int idx)
> +{
> +	if (idx < 32)
> +		z87_write32(dev, Z087_REG_RXEMPTY0, BIT(idx));
> +	else
> +		z87_write32(dev, Z087_REG_RXEMPTY1, BIT(idx - 32));
> +}
> +
> +static int z87_set_mac_address(struct net_device *dev, void *p)
> +{
> +	struct sockaddr *addr = p;
> +	int res;
> +
> +	res = eth_prepare_mac_addr_change(dev, p);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to prepare MAC address change\n");
> +		return res;
> +	}
> +
> +	z87_save_mac(dev, addr->sa_data);
> +
> +	eth_commit_mac_addr_change(dev, p);
> +
> +	return 0;
> +}
> +
> +static int z87_alloc_rx_bd(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	u32 i = 0, failed_idx = 0;
> +	dma_addr_t mem_hw_dma = 0;
> +	void *mem_virt_dma = NULL;
> +
> +	for (i = 0; i < Z087_RBD_NUM; i++) {
> +		mem_virt_dma = dma_alloc_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
> +						  &mem_hw_dma, GFP_KERNEL);
> +		if (!mem_virt_dma) {
> +			failed_idx = i;
> +			netdev_err(dev, "Failed to allocate Rx buffer %d\n", i);
> +			goto free_previous_rx_bd;
> +		}
> +
> +		np->rx_bd[i].addr = mem_virt_dma;
> +		np->rx_bd[i].dma = mem_hw_dma;
> +
> +		z87_rbd_set_addr(np, i, mem_hw_dma);
> +	}
> +
> +	return 0;
> +
> +free_previous_rx_bd:
> +	for (i = 0; i < failed_idx; i++) {
> +		if (np->rx_bd[i].addr) {
> +			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
> +					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
> +			np->rx_bd[i].addr = NULL;
> +			np->rx_bd[i].dma = 0;
> +		}
> +	}
> +
> +	return -ENOMEM;
> +}
> +
> +static void z87_free_rx_bd(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	u32 i = 0;
> +
> +	for (i = 0; i < Z087_RBD_NUM; i++) {
> +		/* Complete any pending RX for this BD */
> +		z87_rx_complete(dev, i);
> +		z87_rbd_set_addr(np, i, 0);
> +
> +		if (np->rx_bd[i].addr) {
> +			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
> +					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
> +			np->rx_bd[i].addr = NULL;
> +			np->rx_bd[i].dma = 0;
> +		}
> +	}
> +}
> +
> +static int z87_bd_setup(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int res;
> +
> +	memset((char *)np->bd_base, 0x00, Z087_BD_AREA_SIZE);
> +
> +	/* Alloc Receive BDs */
> +	res = z87_alloc_rx_bd(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to allocate Rx BDs\n");
> +		return res;
> +	}
> +
> +	return 0;
> +}
> +
> +static int z87_dev_register(struct net_device *dev)
> +{
> +	int res;
> +
> +	/* Tell the stack that the hardware handles the FCS */
> +	dev->hw_features |= NETIF_F_RXFCS;
> +
> +	/* Tell explicitly the stack not support SG, FRAGLIST, and GSO */
> +	dev->hw_features &= ~(NETIF_F_SG | NETIF_F_FRAGLIST | NETIF_F_GSO_MASK);
> +	dev->vlan_features |= dev->hw_features;
> +	dev->features |= (dev->hw_features & ~NETIF_F_RXFCS);
> +
> +	dev->watchdog_timeo = Z087_WD_TX_TIMEOUT;
> +
> +	/* Tell the stack the maximum number of segments for TSO */
> +	netif_set_tso_max_segs(dev, 1);
> +
> +	res = register_netdev(dev);
> +	if (res < 0)
> +		return res;
> +
> +	return 0;
> +}
> +
> +static bool z87_rx_bd_errors(struct net_device *dev, unsigned int idx)
> +{
> +	const u16 rx_err_mask = OETH_RX_BD_OVERRUN | OETH_RX_BD_INVSYMB |
> +		OETH_RX_BD_DRIBBLE | OETH_RX_BD_TOOLONG |
> +		OETH_RX_BD_SHORT | OETH_RX_BD_CRCERR |
> +		OETH_RX_BD_LATECOL;
> +	struct z87_private *np = netdev_priv(dev);
> +	u16 rx_err_flags;
> +
> +	rx_err_flags = z87_rbd_get_flags(np, idx, rx_err_mask);
> +	if (!rx_err_flags)
> +		return false;
> +
> +	if (rx_err_flags & OETH_RX_BD_OVERRUN)
> +		DEV_STATS_INC(dev, rx_over_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_INVSYMB)
> +		DEV_STATS_INC(dev, rx_frame_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_DRIBBLE)
> +		DEV_STATS_INC(dev, rx_frame_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_TOOLONG)
> +		DEV_STATS_INC(dev, rx_length_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_SHORT)
> +		DEV_STATS_INC(dev, rx_length_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_CRCERR)
> +		DEV_STATS_INC(dev, rx_crc_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_LATECOL)
> +		DEV_STATS_INC(dev, collisions);
> +
> +	DEV_STATS_INC(dev, rx_errors);
> +
> +	z87_rbd_clear_flags(np, idx, rx_err_mask);
> +
> +	return true;
> +}
> +
> +static void z87_tx_bd_errors(struct net_device *dev, int idx)
> +{
> +	const u16 tx_err_mask = OETH_TX_BD_DEFER | OETH_TX_BD_CARRIER |
> +		OETH_TX_BD_UNDERRUN | OETH_TX_BD_RETLIM |
> +		OETH_TX_BD_LATECOL | OETH_TX_BD_RETRY;
> +	struct z87_private *np = netdev_priv(dev);
> +	u16 tx_bd_flags;
> +
> +	tx_bd_flags = z87_tbd_get_flags(np, idx, tx_err_mask);
> +	if (!tx_bd_flags)
> +		return;
> +
> +	if (tx_bd_flags & OETH_TX_BD_CARRIER)
> +		DEV_STATS_INC(dev, tx_carrier_errors);
> +
> +	if (tx_bd_flags & OETH_TX_BD_UNDERRUN)
> +		DEV_STATS_INC(dev, tx_fifo_errors);
> +
> +	if (tx_bd_flags & OETH_TX_BD_RETLIM)
> +		DEV_STATS_INC(dev, tx_aborted_errors);
> +
> +	if (tx_bd_flags & OETH_TX_BD_LATECOL)
> +		DEV_STATS_INC(dev, tx_window_errors);
> +
> +	DEV_STATS_INC(dev, tx_errors);
> +	DEV_STATS_ADD(dev, collisions, (tx_bd_flags & OETH_TX_BD_RETRY) >> 4);
> +
> +	z87_tbd_clear_flags(np, idx, tx_err_mask);
> +}
> +
> +static int z87_wait_core_idle(struct net_device *dev)
> +{
> +	const u32 idle_mask = OETH_MODER_RX_IDLE | OETH_MODER_TX_IDLE;
> +	u32 status;
> +	int res;
> +
> +	res = read_poll_timeout(z87_read32, status,
> +				(status & idle_mask) == idle_mask,
> +				Z087_IDLE_POLL_US, Z087_IDLE_TIMEOUT_US,
> +				false, dev, Z087_REG_MODER);
> +	if (res)
> +		netdev_err(dev, "Core idle timeout: MODER=0x%08x\n", status);
> +
> +	return res;
> +}
> +
> +static int z87_core_reset(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	/*
> +	 * Clearing RXEN/TXEN resets the RX/TX areas. Both IDLE bits must
> +	 * be set before the Wishbone area can safely be reconfigured.
> +	 * Pending descriptors need not be consumed while reset is asserted.
> +	 */
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +	z87_clear_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	res = z87_wait_core_idle(dev);
> +	if (res < 0)
> +		return res;
> +
> +	z87_write32(dev, Z087_REG_BDSTART, 0);
> +
> +	/* Flush the descriptor-table detach before releasing DMA memory. */
> +	z87_read32(dev, Z087_REG_BDSTART);
> +
> +	/* Confirm both engines are still idle after the table detach. */
> +	return z87_wait_core_idle(dev);
> +}
> +
> +static void z87_clean_tx_ring(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int i;
> +
> +	spin_lock_bh(&np->tx_lock);
> +
> +	for (i = 0; i < Z087_TBD_NUM; i++) {
> +		if (np->tx_bd[i].skb) {
> +			dma_unmap_single(np->dma_dev, np->tx_bd[i].dma,
> +					 (size_t)np->tx_bd[i].skb->len, DMA_TO_DEVICE);
> +			dev_kfree_skb_any(np->tx_bd[i].skb);
> +			np->tx_bd[i].skb = NULL;
> +			np->tx_bd[i].dma = 0;
> +			DEV_STATS_INC(dev, tx_dropped);
> +		}
> +	}
> +
> +	np->cur_tx = 0;
> +	np->dty_tx = 0;
> +
> +	netdev_reset_queue(dev);
> +
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static int z87_chipset_init(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	res = z87_core_reset(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to reset core\n");
> +		return res;
> +	}
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +
> +	z87_set_mode_flags(dev, np->features);
> +
> +	z87_write32(dev, Z087_REG_PACKLEN, Z087_PACKLEN_DEFAULT);
> +
> +	/* attach BD desc table address to hardware */
> +	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);
> +
> +	/* initialize all 64 Rx BDs as empty (ready for hardware) */
> +	z87_write32(dev, Z087_REG_RXEMPTY0, 0xffffffff);
> +	z87_write32(dev, Z087_REG_RXEMPTY1, 0xffffffff);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	/* set management indices */
> +	np->cur_tx = 0;
> +	np->dty_tx = 0;
> +	np->cur_rx = 0;
> +
> +	return 0;
> +}
> +
> +/* Retry quiescing a core that failed to stop; release retained DMA buffers on success */
> +static int z87_hw_recover(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int res;
> +
> +	if (!test_bit(__Z87_HW_DEAD, &np->state))
> +		return 0;
> +
> +	res = z87_core_reset(dev);
> +	if (res < 0)
> +		return res;
> +
> +	z87_clean_tx_ring(dev);
> +	z87_free_rx_bd(dev);
> +
> +	clear_bit(__Z87_HW_DEAD, &np->state);
> +
> +	return 0;
> +}
> +
> +static int z87_release_tx(struct net_device *dev, int idx, int budget)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	struct sk_buff *skb;
> +	int bytes = 0;
> +
> +	z87_tx_bd_errors(dev, idx);
> +
> +	skb = np->tx_bd[idx].skb;
> +
> +	if (likely(skb)) {
> +		dma_unmap_single(np->dma_dev, np->tx_bd[idx].dma,
> +				 (size_t)skb->len, DMA_TO_DEVICE);
> +		bytes = skb->len;
> +		np->tx_bd[idx].skb = NULL;
> +		napi_consume_skb(skb, budget);
> +	}
> +
> +	return bytes;
> +}
> +
> +static void z87_reclaim_tx(struct net_device *dev, int budget)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned int tx0, tx1;
> +	int released = 0;
> +	int bytes = 0;
> +	u64 tx_reg;
> +
> +	spin_lock_bh(&np->tx_lock);
> +
> +	tx0 = z87_read32(dev, Z087_REG_TXEMPTY0);
> +	tx1 = z87_read32(dev, Z087_REG_TXEMPTY1);
> +
> +	tx_reg = ((u64)tx1 << 32) | tx0;
> +
> +	while (np->dty_tx != np->cur_tx) {
> +		unsigned int entry = np->dty_tx & (Z087_TBD_NUM - 1);
> +
> +		if (!(tx_reg & BIT_ULL(entry)))
> +			break;
> +
> +		bytes += z87_release_tx(dev, entry, budget);
> +		released++;
> +		np->dty_tx++;
> +	}
> +
> +	if (released)
> +		netdev_completed_queue(dev, released, bytes);
> +
> +	if (!test_bit(__Z87_DOWN, &np->state) && netif_queue_stopped(dev) &&
> +	    (np->cur_tx - np->dty_tx) <= (Z087_TBD_NUM / 2))
> +		netif_wake_queue(dev);
> +
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static int z87_hw_start(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	res = z87_hw_recover(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Hardware still not idle, refusing to start\n");
> +		return res;
> +	}
> +
> +	res = z87_chipset_init(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to initialize chipset\n");
> +		return res;
> +	}
> +
> +	/* setup the Tx/Rx buffer descriptors */
> +	res = z87_bd_setup(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to setup BDs\n");
> +		return res;
> +	}
> +
> +	napi_enable(&np->napi);
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +	clear_bit(__Z87_DOWN, &np->state);
> +
> +	/* clear any pending spurious IRQs */
> +	z87_write32(dev, Z087_REG_INT_SRC, Z087_IRQ_ALL);
> +	z87_enable_irqs(dev, Z087_IRQ_ALL);
> +
> +	/* tell hardware we are ready */
> +	z87_set_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	phylink_start(np->phy.phylink);
> +
> +	return 0;
> +}
> +
> +static int z87_hw_stop(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	/* already stopped by a previous failed attempt (napi disabled, phy stopped) */
> +	if (test_bit(__Z87_HW_DEAD, &np->state))
> +		return -EIO;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	set_bit(__Z87_DOWN, &np->state);
> +	spin_unlock_bh(&np->tx_lock);
> +	netif_tx_disable(dev);
> +
> +	phylink_stop(np->phy.phylink);
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +
> +	/* disable all IRQs */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +	z87_read32(dev, Z087_REG_INT_MASK);
> +
> +	/* clean spurious left IRQs */
> +	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	synchronize_irq(dev->irq);
> +	napi_disable(&np->napi);
> +
> +	/* reset the core, leave DMA engine idle prior to freeing buffers */
> +	res = z87_core_reset(dev);
> +	if (res < 0) {
> +		set_bit(__Z87_HW_DEAD, &np->state);
> +
> +		/* Do not free DMA memory: hardware might still be accessing it */
> +		return res;
> +	}
> +
> +	/* reclaim any completed Tx BDs */
> +	z87_reclaim_tx(dev, 0);
> +
> +	/* clean and free any uncompleted Tx BDs */
> +	z87_clean_tx_ring(dev);
> +
> +	/* free all Rx buffers */
> +	z87_free_rx_bd(dev);
> +
> +	return 0;
> +}
> +
> +static void z87_reset_task(struct work_struct *work)
> +{
> +	struct z87_private *np = container_of(work,
> +					      struct z87_private,
> +					      reset_task);
> +	struct net_device *dev = np->dev;
> +	bool queue_stopped, tx_full;
> +
> +	/* On contention, the next watchdog timeout calls us again */
> +	if (!rtnl_trylock())
> +		return;
> +
> +	if (!netif_running(dev) || !netif_carrier_ok(dev))
> +		goto unlock;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	queue_stopped = netif_queue_stopped(dev);
> +	tx_full = z87_tx_full(dev, np->cur_tx & (Z087_TBD_NUM - 1));
> +	spin_unlock_bh(&np->tx_lock);
> +
> +	netdev_err(dev, "%s: NETDEV WATCHDOG timeout! (queue %s, %s)\n",
> +		   dev->name,
> +		   queue_stopped ? "stopped" : "running",
> +		   tx_full ? "full" : "empty");
> +
> +	if (z87_hw_stop(dev) < 0)
> +		goto unlock;
> +	if (z87_hw_start(dev) < 0)
> +		goto unlock;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	DEV_STATS_INC(dev, tx_errors);
> +	spin_unlock_bh(&np->tx_lock);
> +
> +	if (netif_queue_stopped(dev))
> +		netif_wake_queue(dev);
> +
> +unlock:
> +	rtnl_unlock();
> +}
> +
> +static void z87_tx_timeout(struct net_device *dev, unsigned int txqueue)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	schedule_work(&np->reset_task);
> +}
> +
> +static inline bool z87_rx_bd_is_full(u32 rx0, u32 rx1, unsigned int pos)
> +{
> +	return (pos < 32) ? !!(rx0 & BIT(pos)) : !!(rx1 & BIT(pos - 32));
> +}
> +
> +static inline int z87_next_bd(int pos, int width)
> +{
> +	return (pos + 1) % width;
> +}
> +
> +static void z87_pass_packet(struct napi_struct *napi, unsigned int idx)
> +{
> +	struct z87_private *np = container_of(napi, struct z87_private, napi);
> +	struct net_device *dev = np->dev;
> +	struct sk_buff *skb = NULL;
> +	u32 pkt_len = 0;
> +
> +	if (unlikely(z87_rx_bd_errors(dev, idx)))
> +		goto out_err;
> +
> +	pkt_len	= z87_rbd_get_len(np, idx);
> +
> +	if (unlikely(!np->rx_bd[idx].addr)) {
> +		DEV_STATS_INC(dev, rx_errors);
> +		goto out_err;
> +	}
> +
> +	if (likely(!(dev->features & NETIF_F_RXFCS))) {
> +		if (unlikely(pkt_len <= ETH_FCS_LEN)) {
> +			DEV_STATS_INC(dev, rx_length_errors);
> +			DEV_STATS_INC(dev, rx_errors);
> +			goto out_err;
> +		}
> +		pkt_len -= ETH_FCS_LEN;
> +	}
> +
> +	if (unlikely(pkt_len < ETH_HLEN) ||
> +	    unlikely(pkt_len > Z087_ETHBUF_SIZE)) {
> +		DEV_STATS_INC(dev, rx_length_errors);
> +		DEV_STATS_INC(dev, rx_errors);
> +		goto out_err;
> +	}
> +
> +	skb = dev_alloc_skb(pkt_len + NET_IP_ALIGN);
> +
> +	if (unlikely(!skb)) {
> +		DEV_STATS_INC(dev, rx_dropped);
> +		goto out_err;
> +	}
> +
> +	skb->dev = dev;
> +
> +	/* 16 byte align the IP fields. */
> +	skb_reserve(skb, NET_IP_ALIGN);
> +	skb_copy_to_linear_data(skb, (np->rx_bd[idx].addr), pkt_len);
> +
> +	skb_put(skb, pkt_len);
> +	skb->protocol = eth_type_trans(skb, dev);
> +
> +	/* tell network stack... */
> +	dev_sw_netstats_rx_add(dev, pkt_len);
> +	napi_gro_receive(napi, skb);
> +
> +out_err:
> +	/* clean processed Rx BD nonempty Flag */
> +	z87_rx_complete(dev, idx);
> +}
> +
> +static int z87_process_rx(struct napi_struct *napi, int weight)
> +{
> +	struct z87_private *np = container_of(napi, struct z87_private, napi);
> +	u32 cur_rx = np->cur_rx;
> +	struct net_device *dev = np->dev;
> +	unsigned int rx0, rx1;
> +	int i, frames = 0;
> +	u64 rx_reg;
> +
> +	rx0 = z87_read32(dev, Z087_REG_RXEMPTY0);
> +	rx1 = z87_read32(dev, Z087_REG_RXEMPTY1);
> +	rx_reg = ((u64)rx1 << 32) | rx0;
> +
> +	if (rx_reg & BIT_ULL(cur_rx))
> +		return 0;
> +
> +	for (i = 0; i < weight; i++) {
> +		z87_pass_packet(napi, cur_rx);
> +		frames++;
> +
> +		cur_rx = z87_next_bd(cur_rx, Z087_RBD_NUM);
> +		np->cur_rx = cur_rx;
> +
> +		/* are we done ? */
> +		if (rx_reg & BIT_ULL(cur_rx))
> +			break;
> +	}
> +
> +	return frames;
> +}
> +
> +static int z87_poll(struct napi_struct *napi, int budget)
> +{
> +	struct z87_private *np = container_of(napi, struct z87_private, napi);
> +	struct net_device *dev = np->dev;
> +	unsigned long flags;
> +	int npackets = 0;
> +
> +	z87_reclaim_tx(dev, budget);
> +
> +	npackets = z87_process_rx(napi, budget);
> +
> +	if (npackets < budget && napi_complete_done(napi, npackets)) {
> +		raw_spin_lock_irqsave(&np->lock, flags);
> +		if (!test_bit(__Z87_DOWN, &np->state))
> +			z87_enable_irqs(dev, Z087_IRQ_ALL);
> +		raw_spin_unlock_irqrestore(&np->lock, flags);
> +	}
> +
> +	return npackets;
> +}
> +
> +static irqreturn_t z87_irq(int irq, void *dev_id)
> +{
> +	struct net_device *dev = (struct net_device *)dev_id;
> +	struct z87_private *np = netdev_priv(dev);
> +	u32 status, mask;
> +
> +	raw_spin_lock(&np->lock);
> +
> +	status = z87_read32(dev, Z087_REG_INT_SRC) & Z087_IRQ_ALL;
> +	mask = z87_read32(dev, Z087_REG_INT_MASK);
> +
> +	status &= mask;
> +
> +	if (unlikely(!status)) {
> +		raw_spin_unlock(&np->lock);
> +		return IRQ_NONE;
> +	}
> +
> +	/* acknowledge interrupts */
> +	z87_write32(dev, Z087_REG_INT_SRC, status);
> +
> +	/* disable interrupts */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +
> +	if (likely(!test_bit(__Z87_DOWN, &np->state) &&
> +		   napi_schedule_prep(&np->napi)))
> +		__napi_schedule(&np->napi);
> +
> +	raw_spin_unlock(&np->lock);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static int z87_open(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int res;
> +
> +	res = phylink_connect_phy(np->phy.phylink, np->phy.phydev);
> +	if (res < 0) {
> +		netdev_err(dev, "unable to connect PHY: %d\n", res);
> +		return res;
> +	}
> +
> +	res = request_irq(dev->irq, z87_irq, IRQF_SHARED, dev->name, dev);
> +	if (res < 0) {
> +		netdev_err(dev, "*** unable to get IRQ %d.\n", dev->irq);
> +		goto disconnect_phy;
> +	}
> +
> +	res = z87_hw_start(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "*** hardware start failed!\n");
> +		goto release_irq;
> +	}
> +
> +	return 0;
> +
> +release_irq:
> +	free_irq(dev->irq, dev);
> +disconnect_phy:
> +	phylink_disconnect_phy(np->phy.phylink);
> +	return res;
> +}
> +
> +static int z87_close(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	cancel_work_sync(&np->reset_task);
> +
> +	z87_hw_stop(dev);
> +
> +	free_irq(dev->irq, dev);
> +
> +	phylink_disconnect_phy(np->phy.phylink);
> +
> +	return 0;
> +}
> +
> +static int z87_start_xmit(struct sk_buff *skb, struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	dma_addr_t dma_hndler = 0;
> +	unsigned int tx_idx = 0;
> +
> +	spin_lock_bh(&np->tx_lock);
> +
> +	if (unlikely(test_bit(__Z87_DOWN, &np->state))) {
> +		netif_stop_queue(dev);
> +		spin_unlock_bh(&np->tx_lock);
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	if (unlikely(np->cur_tx - np->dty_tx >= Z087_TBD_NUM)) {
> +		netdev_warn(dev, "tx ring full, stopping queue\n");
> +		netif_stop_queue(dev);
> +		spin_unlock_bh(&np->tx_lock);
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	tx_idx = np->cur_tx & (Z087_TBD_NUM - 1);
> +
> +	if (unlikely(skb->len > Z087_ETHBUF_SIZE)) {
> +		netdev_warn(dev, "tx frame too long (%d bytes)\n", skb->len);
> +		goto drop;
> +	}
> +
> +	if (skb_put_padto(skb, ETH_ZLEN))
> +		goto unlock;
> +
> +	dma_hndler = dma_map_single(np->dma_dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (unlikely(dma_mapping_error(np->dma_dev, dma_hndler))) {
> +		netdev_err(dev, "DMA mapping error for tx buffer %d\n", tx_idx);
> +		goto drop;
> +	}
> +
> +	z87_tbd_set_addr(np, tx_idx, dma_hndler);
> +	z87_tbd_set_len(np, tx_idx, skb->len);
> +
> +	skb_tx_timestamp(skb);
> +
> +	z87_tx_doorbell(dev, tx_idx);
> +
> +	/* Update net statistics */
> +	dev_sw_netstats_tx_add(dev, 1, skb->len);
> +
> +	np->tx_bd[tx_idx].skb = skb;
> +	np->tx_bd[tx_idx].dma = dma_hndler;
> +
> +	netdev_sent_queue(dev, skb->len);
> +
> +	np->cur_tx++;
> +
> +	/* congestion: is tx ring full now? */
> +	if (unlikely(np->cur_tx - np->dty_tx >= Z087_TBD_NUM))
> +		netif_stop_queue(dev);
> +
> +	spin_unlock_bh(&np->tx_lock);
> +
> +	return NETDEV_TX_OK;
> +
> +drop:
> +	dev_kfree_skb_any(skb);
> +unlock:
> +	DEV_STATS_INC(dev, tx_dropped);
> +	spin_unlock_bh(&np->tx_lock);
> +	return NETDEV_TX_OK;
> +}
> +
> +static int z87_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
> +{
> +	switch (cmd) {
> +	case SIOCGMIIPHY:
> +	case SIOCGMIIREG:
> +	case SIOCSMIIREG:
> +		return z87_phy_ioctl(dev, ifr, cmd);
> +	default:
> +		break;
> +	}
> +
> +	return -EOPNOTSUPP;
> +}
> +
> +static const struct net_device_ops z87_netdev_ops = {
> +	.ndo_open		= z87_open,
> +	.ndo_stop		= z87_close,
> +	.ndo_start_xmit		= z87_start_xmit,
> +	.ndo_eth_ioctl		= z87_ioctl,
> +	.ndo_tx_timeout		= z87_tx_timeout,
> +	.ndo_set_rx_mode	= z87_set_rx_mode,
> +	.ndo_validate_addr	= eth_validate_addr,
> +	.ndo_set_mac_address	= z87_set_mac_address,
> +	.ndo_get_stats64	= dev_get_tstats64,
> +};
> +
> +static void z87_load_mac_addr(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	u8 mac[ETH_ALEN] = {0, 0, 0, 0, 0, 0};
> +	struct sockaddr addr;
> +	int res;
> +
> +	z87_load_mac(dev, mac);
> +
> +	if (is_valid_ether_addr(mac)) {
> +		memcpy(addr.sa_data, mac, ETH_ALEN);
> +		goto end;
> +	}
> +
> +	res = z87_i2c_load_mac_from_eeprom(np->i2c, mac);
> +	if (!res && is_valid_ether_addr(mac)) {
> +		memcpy(addr.sa_data, mac, ETH_ALEN);
> +		goto end;
> +	}
> +
> +	eth_hw_addr_random(dev);
> +	memcpy(addr.sa_data, dev->dev_addr, ETH_ALEN);
> +end:
> +	z87_set_mac_address(dev, &addr);
> +}
> +
> +static int z87_probe(struct mcb_device *mdev,
> +		     const struct mcb_device_id *id)
> +{
> +	struct net_device *dev = NULL;
> +	struct z87_private *np = NULL;
> +	void *mem_virt_dma = NULL;
> +	dma_addr_t mem_hw_dma;
> +	struct resource *mem;
> +	int res = -ENXIO;
> +
> +	mem = mcb_request_mem(mdev, dev_name(&mdev->dev));
> +	if (IS_ERR(mem))
> +		return PTR_ERR(mem);
> +
> +	dev = devm_alloc_etherdev(&mdev->dev, sizeof(struct z87_private));
> +	if (!dev) {
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	dev->tstats = devm_netdev_alloc_pcpu_stats(&mdev->dev, struct pcpu_sw_netstats);
> +	if (!dev->tstats) {
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	if (dma_set_mask_and_coherent(mdev->dma_dev, DMA_BIT_MASK(32))) {
> +		netdev_err(dev, "can't set 32bit DMA mask, aborting\n");
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	dev->base_addr = (unsigned long)devm_ioremap(&mdev->dev, mem->start, Z087_CFGREG_SIZE);

[Severity: Medium]
Doesn't this expose a kernel virtual address to userspace?

dev->base_addr is reported to any local user:

  - rtnl_fill_link_ifmap() copies it into IFLA_MAP in every
    RTM_GETLINK reply
  - dev_getifmap() returns it for SIOCGIFMAP

Neither path needs a capability. Here dev->base_addr holds the address
returned by devm_ioremap(), so unprivileged users can see the ioremap
address of the register window. That works against the kernel's
pointer hiding.

base_addr is a legacy field meant for I/O port base addresses. Could
the mapping live in a void __iomem * in struct z87_private, with
dev->base_addr left unset?

> +	if (!dev->base_addr) {
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	dev->irq = mcb_get_irq(mdev);
> +
> +	SET_NETDEV_DEV(dev, &mdev->dev);
> +
> +	dev->netdev_ops = &z87_netdev_ops;
> +	dev->ethtool_ops = &men_z87_ethtool_ops;
> +	dev->min_mtu = ETH_MIN_MTU;
> +	dev->max_mtu = ETH_DATA_LEN;
> +
> +	np = netdev_priv(dev);
> +	np->parent = &mdev->dev;
> +	np->mem = mem;
> +	np->dma_dev = mdev->dma_dev;
> +
> +	raw_spin_lock_init(&np->lock);
> +	spin_lock_init(&np->tx_lock);
> +	set_bit(__Z87_DOWN, &np->state);
> +
> +	/* Ensure core is in a quiescent state and IRQs disabled from the start */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
> +
> +	res = z87_core_reset(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "unable to perform core reset on probe: %d\n", res);
> +		goto err_mem;
> +	}
> +
> +	mcb_set_drvdata(mdev, dev);
> +
> +	netif_napi_add(dev, &np->napi, z87_poll);
> +
> +	np->dev = dev;
> +
> +	/* set the default features for the Z87 device */
> +	np->features = OETH_MODER_IFG | OETH_MODER_EXDFREN | OETH_MODER_CRCEN |
> +		       OETH_MODER_BRO | OETH_MODER_PAD | OETH_MODER_RECSMALL;
> +
> +	np->phy.hf_supported = z87_read32(dev, Z087_REG_MODER) & OETH_MODER_HD_AVAL;
> +
> +	np->msg_enable = netif_msg_init(-1, Z87_DEF_MSG_ENABLE);
> +
> +	/*
> +	 * get a coherent DMAable memory region for the BDs to have
> +	 * the 64 Rx/Tx BD static in sync with IP core
> +	 */
> +	mem_virt_dma = dma_alloc_coherent(mdev->dma_dev,
> +					  Z087_BD_AREA_SIZE, &mem_hw_dma, GFP_KERNEL);
> +	if (!mem_virt_dma) {
> +		res = -ENOMEM;
> +		goto err_napi;
> +	}
> +
> +	/* store for dma_free_coherent at module remove */
> +	np->bd_base = (unsigned long)mem_virt_dma;
> +	np->rx_desc = (struct z87_desc *)np->bd_base;
> +	np->tx_desc = np->rx_desc + Z087_RBD_NUM;
> +	np->bd_hw = mem_hw_dma;
> +
> +	/* clean BD Area */
> +	memset((void *)np->bd_base, 0, Z087_BD_AREA_SIZE);
> +
> +	/* force new interrupt behavior */
> +	z87_write32(dev, Z087_REG_COREREV,
> +		    z87_read32(dev, Z087_REG_COREREV) | REG_COREREV_IRQNEWEN);
> +
> +	if (!(z87_read32(dev, Z087_REG_COREREV)
> +		  & REG_COREREV_IRQNEWEN)) {
> +		netdev_warn(dev, "%s: Couldn't set to new IRQ behavior\n", __func__);
> +	}
> +
> +	/* init the process context work queue function to restart Z87 */
> +	INIT_WORK(&np->reset_task, z87_reset_task);
> +
> +	/* Initialize i2c core */
> +	np->i2c = z87_i2c_alloc(&mdev->dev, dev->base_addr);
> +	if (IS_ERR(np->i2c)) {
> +		res = PTR_ERR(np->i2c);
> +		goto err_dma;
> +	}
> +
> +	z87_load_mac_addr(dev);
> +
> +	res = z87_phy_register_mdio(dev);

[Severity: Low]
This isn't a bug, but the register mapping is passed around as an
unsigned long:

  - z87_probe() casts the void __iomem * returned by devm_ioremap()
    into dev->base_addr, and that value is handed to z87_i2c_alloc()
    here
  - struct z87_i2c stores it as unsigned long base_addr
  - z87_mmio_read32()/z87_mmio_write32() in men_z87_hw.h cast
    base + reg back to void __iomem *

That takes every MMIO access in the driver out of sparse's address
space checking. make C=1 can no longer catch a plain dereference, or
an ordinary pointer passed where an MMIO one is expected.

Could struct z87_private and struct z87_i2c hold a void __iomem *
instead?

[Severity: Low]
This isn't a bug, but this makes z87_mdio_read() and z87_mdio_write()
in men_z87_phy.c the MDIO bus callbacks. Each of them calls
z87_wait_status_busy_change() twice. That helper uses
read_poll_timeout_atomic() with a 10 us udelay() step and a 10 ms
timeout.

MDIO bus accessors always run with bus->mdio_lock held, which is a
mutex, so these callbacks are always in sleepable context. With the
atomic variant, every MDIO access busy-waits for the whole MII
transaction, and an access that times out spins for up to 20 ms.
That applies to the bus scan at probe, the phylib state machine and
the MII ioctls.

z87_wait_core_idle() already uses read_poll_timeout(). Could
z87_wait_status_busy_change() use it as well?

> +	if (res < 0) {
> +		netdev_err(dev, "Unable to register MDIO bus\n");
> +		goto err_i2c;
> +	}
> +
> +	res = z87_phy_register(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Unable to register PHY\n");
> +		goto err_unregister_mdio;
> +	}
> +
> +	res = z87_dev_register(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Unable to register netdev\n");
> +		goto err_phy_unregister;
> +	}
> +
> +	netdev_info(dev, "MEN 16Z087 10/100 Ethernet controller (%pM)\n", dev->dev_addr);
> +
> +	return 0;
> +
> +err_phy_unregister:
> +	z87_phy_unregister(dev);
> +err_unregister_mdio:
> +	z87_phy_unregister_mdio(dev);
> +err_i2c:
> +	z87_i2c_free(np->i2c);
> +err_dma:
> +	dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE, (void *)np->bd_base, np->bd_hw);
> +err_napi:
> +	netif_napi_del(&np->napi);
> +err_mem:
> +	mcb_set_drvdata(mdev, NULL);
> +	mcb_release_mem(mem);
> +
> +	return res;
> +}
> +
> +static void z87_remove(struct mcb_device *mdev)
> +{
> +	struct net_device *dev = mcb_get_drvdata(mdev);
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	/* disable reset task first */
> +	cancel_work_sync(&np->reset_task);
> +	unregister_netdev(dev);
> +	z87_phy_unregister(dev);
> +	z87_phy_unregister_mdio(dev);
> +	netif_napi_del(&np->napi);
> +	z87_i2c_free(np->i2c);
> +	mcb_set_drvdata(mdev, NULL);
> +
> +	if (z87_hw_recover(dev) < 0) {
> +		/*
> +		 * The reset could not be confirmed and no hardware reset
> +		 * mechanism is available through MCB. DMA may still be active,
> +		 * so intentionally leak the DMA allocations until reboot.
> +		 * Release the MMIO reservation so a later probe can retry
> +		 * quiescing the core before allocating new DMA memory.
> +		 */
> +		dev_err(&mdev->dev, "Hardware still not idle, leaking DMA buffers\n");
> +	} else {
> +		dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE,
> +				  (void *)np->bd_base, np->bd_hw);
> +	}
> +
> +	mcb_release_mem(np->mem);
> +}
> +
> +static void z87_shutdown(struct mcb_device *mdev)
> +{
> +	struct net_device *dev = mcb_get_drvdata(mdev);
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	cancel_work_sync(&np->reset_task);
> +
> +	rtnl_lock();
> +	netif_device_detach(dev);
> +	dev_close(dev);
> +	if (z87_hw_recover(dev) < 0)
> +		netdev_err(dev, "Hardware still not idle at shutdown, retaining DMA buffers\n");
> +	rtnl_unlock();
> +}
> +
> +static const struct mcb_device_id men_z87_ids[] = {
> +	{ .device = MEN_ETH_ID_Z087 },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(mcb, men_z87_ids);
> +
> +static struct mcb_driver mcb_driver = {
> +	.driver = {
> +		.name = "z087-eth",
> +	},
> +	.probe = z87_probe,
> +	.remove = z87_remove,
> +	.shutdown = z87_shutdown,
> +	.id_table = men_z87_ids,
> +};
> +module_mcb_driver(mcb_driver);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("duagon Ethernet IP Core driver");
> +MODULE_AUTHOR("Thomas Schnuerer");
> +MODULE_AUTHOR("Javier Rodriguez");
> +MODULE_IMPORT_NS("MCB");

[Severity: Low]
This isn't a bug, but z87_pass_packet() runs from the NAPI poll, so
could it use napi_alloc_skb(napi, pkt_len) instead of dev_alloc_skb()?

dev_alloc_skb() goes through __netdev_alloc_skb() with plain
GFP_ATOMIC. That has three costs:

  - it skips the per-CPU NAPI skb cache
  - it adds a local_bh_disable()/local_bh_enable() pair for every frame
  - it leaves out __GFP_NOWARN, so under memory pressure every dropped
    frame can also print an allocation failure warning

napi_alloc_skb() already reserves NET_IP_ALIGN and sets skb->dev, so
the skb_reserve() and the skb->dev assignment could go away too.

[ ... ]

> diff --git a/drivers/net/ethernet/men/z87/Makefile b/drivers/net/ethernet/men/z87/Makefile
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/Makefile
> @@ -0,0 +1,7 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Makefile for the MEN Z087 network device driver.
> +#
> +
> +obj-$(CONFIG_NET_MEN_Z087) += men_z87_eth.o
> +
> +men_z87_eth-y := men_z87_phy.o men_z87_ethtool.o men_z87_i2c.o men_z87_main.o

[Severity: Medium]
This is the first patch that builds men_z87_i2c.c. In that file,
z87_i2c_load_mac_from_eeprom() has a local that is set but never
used.

legacy_parity starts out false and is set to true when the low nibble
of msgbuf[0] equals MAC_EE_LEGACY_PARITY, but nothing reads it
afterwards. That triggers -Wunused-but-set-variable in W=1 builds,
which the netdev build checks use. With CONFIG_WERROR=y it becomes a
build failure.

Is the legacy parity case meant to change how the EEPROM contents
are validated? If so, that handling seems to be missing. Otherwise,
could the variable be dropped?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
