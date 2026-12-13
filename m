Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153563;
	b=yuD4Tgiw9f3HdvDY59E1Ao5SMc0/c+We/FGNpnq1k2o0He/Hgzwph2ihZYEGW7dR8L3H
	 DRnbV4ZvTi9l3aThgosoOW7M26Rnd1jOEgS4lIuIpuz9qcTGBIn1b5YzfW3hO4OESTuvd
	 rlcmB/wbdnWXqAn3Fhx2aMykyJnFJzR42ji6fscUIyRDAejht4V8GKf3ubq+rghKvRqhU
	 DeFzdGT6XIoRzsv9AGjtRFv7einJBTkCLj+/9aqLm2W+J5xIEWkHw5ay4/M49NakA5IKx
	 ku9yy+S4663MhoRfo4aSnm3U5OvZn1M8AoHJvGl0mODPtlX+yfgh9MxdrVhDUTDd0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153563;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f3rxbjbNE/mrqchYXKLV0H/H0/jvgbm3cRGwHTvfiLw=;
	b=FY4/HkPrHl+S+vZmz9F8+qXqusZ27R2JhmqB1+g9o+xYr5jj04ZjF7TaIfwsNlrlHR6F
	 9IsjuYyApdHEzbBDn/cFVNWPZYUxj6eko9HzbihO8kcfS72tQZHWs+leupoiJI4qMTIif
	 ibRoi61er8X3vTc1V2V/zc3KTaIrjlUkHxJoL5jI6bFkbcNkDEVXoqsi/lYj8HESPbtPU
	 EM6feMGdmY+1AoV9BiccaKUxmTE6seqMdfazj5XeCqNCMWyJSABFeX9qL80ZAozBJWaHj
	 rR47l4PDe0jC/eLn9WLT6zZjua93PbBoTlMBpof73ZHe0fxzvUh/x31BKXP1yyiWQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CII5Rqyi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4607606A327;
	Sun, 13 Dec 2026 09:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CII5Rqyi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD8C1F01563;
	Sun, 13 Dec 2026 09:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153562;
	bh=f3rxbjbNE/mrqchYXKLV0H/H0/jvgbm3cRGwHTvfiLw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CII5RqyiFSaplb8CVpXfUeD0eeE52Wb3SKTKYZ/IBy3uIBrVmp4Sr66P3wEiLIiU1
	 KScDEHmYFKQ0/NRGhlHhzB4w2MdFEkoryKX2yyhhK9a3Ny6XqNCKb/WWdQWptBY5KN
	 1H5G3lnudK5+TOerEn9O0TO7LLCn+4oa9pwiiX9loPlgUH7HnHMcDkWYT4FW7Plpn9
	 9O7Cm3abrS9TOqjSmIopJIWsDRh4xUSOtjOOC9yUVQKob8ereiX2PNG/gWHAX8+nPy
	 kIae8N9J3ImtIQ8QIfh8NBV4L+qtI51niKBVJBFyVhUHzDfsZhRq0AsrLxANly9BCK
	 waSU4TPjspL4A==
Subject: Re: [PATCH net-next v3 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, william.zhang@broadcom.com,
 anand.gore@broadcom.com, kursad.oney@broadcom.com, rafal@milecki.pl,
 linux@armlinux.org.uk, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 09:19:20 +0000
Message-ID: <179715356076.3136.10012902930470497330@kernel.org>
In-Reply-To: <20261209080642.24787-3-wafgo01@gmail.com>
References: <20261209080642.24787-3-wafgo01@gmail.com>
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

Critical: 0 · High: 1 · Medium: 5 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] sysport_dma_stop() in
  drivers/net/ethernet/broadcom/bcmbca_sysport.c detects an RDMA or TDMA…
- [Medium] sysport_hw_init() sets PM_CNTL_EEE_EN | PM_CNTL_TX_PM_EN |
  PM_CNTL_RX_PM_EN in TOPCTRL_PM_CNTL on every ifup, whatever the…
- [Medium] The platform driver bcmbca_sysport_driver has no .shutdown
  callback.
- [Medium] sysport_stop() calls netif_stop_queue() before
  napi_disable(&priv->tx_napi).
- [Medium] net: bcmbca_sysport: stale rx_ring status kept on RX alloc
  failure
- [Medium] net: bcmbca_sysport: relaxed RDMA_PINDEX read paired with
  dma_rmb()
- [Low] In sysport_rx_poll(), skb_reserve(skb, NET_SKB_PAD + RSB_LEN)
  puts the Ethernet header at a cacheline-aligned offset (NET_SKB_PAD is…
- [Low] sysport_hw_init() sets RXCHK_EN | RXCHK_SKIP_FCS in
  RXCHK_CONTROL.
- [Low] The driver relies on RX_BUF_SIZE (2048) being the hardware reset
  value of the RDMA packet-buffer-size register ('RDMA_PKTBUF_SIZE reset…
- [Low] (Baseline: defensive hardening, not a demonstrated bug.)
  sysport_tx_poll() uses hw_cons = le16_to_cpu(READ_ONCE(priv->csb[0]))…
- [Low] (Baseline: defensive hardening, not a demonstrated bug.)
  sysport_rx_poll() uses lower_16_bits(RDMA_PINDEX(0)) as the producer…
- [Low] net: broadcom: Kconfig references non-existent BCMSYSPORT symbol

--

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This adds a new driver for the SYSTEMPORT Ethernet controller in BCM47622
family SoCs. The DMA engine uses DDR descriptor rings, puts a 32 byte status
block in front of each RX frame, and writes TX completions to memory. Only
one RX queue and one TX ring are supported.

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..04b0a4b9d7506
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> @@ -0,0 +1,1185 @@

[ ... ]

> +#define RX_BUF_SIZE			2048	/* RDMA_PKTBUF_SIZE reset value */
> +#define RX_BUF_ALLOC			(NET_SKB_PAD + RX_BUF_SIZE + \
> +					 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))

[Severity: Low]
Is it safe to rely on the reset value of the RDMA packet buffer size? The
driver never programs it, and the probe path notes that CFE runs this RDMA
before Linux does.

In sysport_hw_init(), the RDMA_CONTROL update only clears RDMA_EN and
RDMA_RING_CFG:

	sysport_rmw(priv, RDMA_CONTROL, RDMA_EN | RDMA_RING_CFG,
		    RDMA_RING_CFG_DDR_DESC);

Any other RDMA_CONTROL fields that firmware left set are kept.

Each RX frag is mapped for exactly RX_BUF_SIZE bytes at buf + NET_SKB_PAD,
and skb_shared_info sits right after the mapping. If firmware left a
non-zero buffer data offset, could RDMA write past the mapping, and would
the RSB then be parsed from the wrong place? If it left a smaller buffer
size, frames below max_mtu would be split and dropped.

Would it be safer to program the buffer size, and any offset field,
explicitly?

[ ... ]

> +static int sysport_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +	val = sysport_readl(priv, RDMA_PINDEX(0));
> +	dma_rmb();
> +	pindex = lower_16_bits(val);
> +	missed = upper_16_bits(val);
> +
> +	while (done < budget && priv->rx_cons != pindex) {

[Severity: Medium]
Does this order the producer index read against the RX buffer reads
that follow? sysport_readl() is readl_relaxed(), and
Documentation/memory-barriers.txt states that the dma_*() barriers do
not provide any ordering guarantees for MMIO accesses. The documented
way to make a device register read complete before the CPU reads the
DMA buffer it describes is the non-relaxed readl(). That includes the
read barrier after the load.

After this read, the loop reads the RSB status word at
buf + NET_SKB_PAD and builds the skb over the frame data. On
non-coherent ARMv7 the cache maintenance in dma_unmap_single() may
hide the problem. With coherent DMA, though, the CPU could observe the
new PINDEX and still read old RSB or frame contents.

The driver already uses readl() in intrl2_ack_sync() where ordering
matters. Could this use readl(priv->base + RDMA_PINDEX(0)) and drop
the dma_rmb()?

[Severity: Low]
This is more hardening than a demonstrated bug. Should pindex be checked
against ring occupancy here, for example
(u16)(pindex - priv->rx_cons) <= RX_RING_SIZE?

sysport_hw_init() resets rx_cons and RDMA_CINDEX to 0 because it assumes
the TOPCTRL flush cleared PINDEX. If the hardware ever reported a producer
index beyond the slots it had filled, this loop would parse unwritten page
frags as RSB plus frame. A stale word that happened to pass the SOP/EOP,
error and length checks would then pass old kernel memory up the stack.

[ ... ]

> +		skb = napi_build_skb(buf, RX_BUF_ALLOC);
> +		if (!skb) {
> +			dropped++;
> +			skb_free_frag(buf);
> +			goto next;
> +		}
> +		skb_reserve(skb, NET_SKB_PAD + RSB_LEN);

[Severity: Medium]
When sysport_rx_alloc() fails, this path hands the old descriptor back
to RDMA through the RDMA_CINDEX(0) write at the end of the poll. But
priv->rx_ring[idx].status is left untouched. The normal refill path
goes through sysport_rx_post(), which rewrites addr and clears status
before the slot goes back to hardware.

The comment above RSB_LEN says RSB word 0 is a copy of the RX
descriptor status, with the same layout as TX descriptor word 1. If
RDMA writes the completion length and the SOP/EOP/error flags back into
the descriptor, the recycled slot still carries the previous frame's
completion status when RDMA fetches it again.

Does RDMA ignore the status word of a posted descriptor? Or could it
treat the slot as already completed? Could it also take the stale low
bits as part of the buffer address and DMA into the wrong place? In the
TX layout those are the upper DMA address bits [7:0].

Would it be safer to clear priv->rx_ring[idx].status on this path as
well, for example by reposting the old buffer with sysport_rx_post()?

[Severity: Low]
Does this leave the IP header misaligned? With a NET_SKB_PAD of 64 plus the
32 byte RSB, the Ethernet header starts at offset 96. The IP header then
starts at 110, which is 2 mod 4.

sysport_hw_init() only sets the RSB mode and RBUF_BAD_PKT_DISCARD in
RBUF_CONTROL, and no NET_IP_ALIGN pad is added. bcmsysport handles this in
its RBUF setup:

	reg |= RBUF_4B_ALGN | RBUF_RSB_EN;

Does this RBUF have an equivalent option? On the Cortex-A7 targets, would
IP/TCP header accesses otherwise hit alignment fixups for every received
frame?

[ ... ]

> +static int sysport_tx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct bcmbca_sysport *priv = container_of(napi, struct bcmbca_sysport, tx_napi);
> +	struct net_device *ndev = priv->ndev;
> +	unsigned int pkts = 0, bytes = 0;
> +	u16 hw_cons, cons = priv->tx_cons;
> +
> +	hw_cons = le16_to_cpu(READ_ONCE(priv->csb[0]));
> +	dma_rmb();
> +
> +	while (cons != hw_cons) {

[Severity: Low]
This is also hardening rather than a demonstrated bug. Should hw_cons be
bounded by priv->tx_prod?

Suppose the CSB ever held a value outside the outstanding window. The loop
would then:

- call dma_unmap_single() on slots with stale slot->dma/len
- pass bogus counts to netif_txq_completed_wake(), and dql_completed() has
  a BUG_ON
- move tx_cons past tx_prod, so sysport_tx_avail() underflows

[ ... ]

> +static int sysport_dma_stop(struct bcmbca_sysport *priv)
> +{
> +	u32 val;
> +	int ret;
> +
> +	sysport_rmw(priv, RDMA_CONTROL, RDMA_EN, 0);
> +	sysport_rmw(priv, TDMA_CONTROL, TDMA_EN, 0);
> +
> +	ret = readl_poll_timeout(priv->base + RDMA_STATUS, val,
> +				 val & RDMA_DISABLED, 10, 10000);
> +	if (ret)
> +		dev_warn(priv->dev, "RDMA did not stop: %08x\n", val);
> +
> +	ret = readl_poll_timeout(priv->base + TDMA_STATUS, val,
> +				 val & TDMA_DISABLED, 10, 10000);
> +	if (ret)
> +		dev_warn(priv->dev, "TDMA did not stop: %08x\n", val);
> +
> +	return 0;
> +}

[Severity: High]
What happens to the rings when one of these polls times out? Both timeouts
only warn, the TDMA poll overwrites ret from the RDMA poll, and the function
always returns 0.

sysport_stop() then frees everything unconditionally:

	sysport_umac_reset(priv);
	sysport_dma_stop(priv);
	sysport_free_rings(priv);

sysport_free_rings() unmaps and frees every RX frag, frees pending TX skbs,
and dma_free_coherent()s the RX/TX rings and the CSB. The
RDMA_DDR_DESC_RING_START_*, TDMA_DDR_DESC_RING_START_* and TDMA_CSB_ADDR_*
registers are never cleared, so they still point at that memory.

The comment in sysport_stop() says a pause frame can stall TDMA. If an
engine did not stop, can RDMA keep writing received frames into pages that
are back in the allocator? Can TDMA keep writing the consumer index into the
freed CSB?

The sysport_open() unwind uses the same stop-then-free order:

	err_dma:
		sysport_dma_stop(priv);
	err_rings:
		sysport_free_rings(priv);

So do the start-failure paths in sysport_hw_init().

bcm_sysport_stop() in bcmsysport.c returns early and leaves the rings in
place:

	ret = tdma_enable_set(priv, 0);
	if (ret) {
		netdev_err(dev, "timeout disabling TDMA\n");
		return ret;
	}

Should sysport_dma_stop() return the error, and should its callers skip
freeing the DMA memory while the engines are still running?

[ ... ]

> +static int sysport_hw_init(struct bcmbca_sysport *priv)
> +{

[ ... ]

> +	/* RX/TX are enabled in mac_link_up */
> +	spin_lock_bh(&priv->cmd_lock);
> +	umac_writel(priv, 0, UMAC_CMD);
> +	spin_unlock_bh(&priv->cmd_lock);

[ ... ]

> +	/* do not drop frames with errors in the LLC/SNAP or PPPoE header */
> +	sysport_rmw(priv, RXCHK_CONTROL,
> +		    RXCHK_LLCSNAP_HDR_ERR_ACT | RXCHK_PPPOE_HDR_ERR_ACT,
> +		    RXCHK_EN | RXCHK_SKIP_FCS);

[Severity: Low]
Is RXCHK_SKIP_FCS correct here? UMAC_CMD is written as 0 just above, so
CMD_CRC_FWD stays clear and the UniMAC strips the FCS. That matches the
"no FCS" comments in sysport_rx_poll().

bcm_sysport_set_rx_csum() only sets this bit when the CRC is forwarded:

	/* If UniMAC forwards CRC, we need to skip over it to get
	 * a valid CHK bit to be set in the per-packet status word
	 */
	if (priv->rx_chk_en && priv->crc_fwd)
		reg |= RXCHK_SKIP_FCS;

With the FCS already stripped, would RXCHK treat the last 4 payload bytes as
the FCS and report the wrong checker status in the RSB?

[ ... ]

> +	/* vendor clock divider setting */
> +	sysport_rmw(priv, TOPCTRL_MISC_CNTL, MISC_CNTL_CLK_DIV,
> +		    FIELD_PREP(MISC_CNTL_CLK_DIV, MISC_CNTL_CLK_DIV_VENDOR));
> +	sysport_rmw(priv, TOPCTRL_PM_CNTL, 0,
> +		    PM_CNTL_EEE_EN | PM_CNTL_TX_PM_EN | PM_CNTL_RX_PM_EN);

[Severity: Medium]
Should EEE be enabled unconditionally on every open? Nothing clears these
bits, and the setting does not depend on what the link negotiated.

sysport_phylink_ops has no mac_enable_tx_lpi/mac_disable_tx_lpi, and
phylink_config sets no lpi_capabilities or lpi_interfaces. Phylink therefore
treats mac_supports_eee_ops as false. phylink_bringup_phy() then leaves the
PHY's EEE advertisement alone, because phy_disable_eee() is only called when
mac_supports_eee_ops is true.

sysport_ethtool_ops also has no get_eee/set_eee, so users can't inspect or
disable EEE.

bcmgenet_eee_enable_set() sets the equivalent TBUF_EEE_EN | TBUF_PM_EN bits
only according to the resolved EEE state. Could these bits either be left
clear, or be driven from the phylink LPI ops?

The commit message also doesn't mention that EEE and power management are
turned on.

[ ... ]

> +static int sysport_stop(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +	phylink_stop(priv->phylink);
> +	phylink_disconnect_phy(priv->phylink);
> +
> +	napi_disable(&priv->rx_napi);
> +	napi_disable(&priv->tx_napi);

[Severity: Medium]
Can TX NAPI wake the queue again after this netif_stop_queue()? The queue is
stopped before napi_disable(&priv->tx_napi), and sysport_tx_poll() ends
with:

	netif_txq_completed_wake(netdev_get_tx_queue(ndev, 0), pkts, bytes,
				 sysport_tx_avail(priv), TX_RING_SIZE / 2);

That macro uses down_cond=false. A poll that runs in this window, with
completions in flight and enough free descriptors, calls
netif_tx_wake_queue() on the queue ndo_stop just stopped. The queue then
stays awake after sysport_stop() returns.

On the next ifup, __dev_open() sets __LINK_STATE_START before calling
ndo_open. __netpoll_send_skb() only checks netif_running(),
netif_device_present() and the queue stop bit. A netconsole message printed
during sysport_open() could then reach sysport_xmit() in one of two ways:

- while priv->tx_ring is still NULL
- by posting a descriptor that is lost when sysport_hw_init() zeroes
  tx_prod/tx_cons, which leaks the skb, its DMA mapping and the BQL bytes

Would stopping the queue only after napi_disable(&priv->tx_napi) avoid this?

[ ... ]

> +static struct platform_driver bcmbca_sysport_driver = {
> +	.probe	= bcmbca_sysport_probe,
> +	.remove	= bcmbca_sysport_remove,
> +	.driver	= {
> +		.name		= "bcmbca-sysport",
> +		.of_match_table	= bcmbca_sysport_of_match,
> +	},
> +};

[Severity: Medium]
Is a .shutdown callback needed here? If the interface is up at kexec, the
UniMAC RX/TX and RDMA/TDMA stay enabled, and the rings still point at page
frags owned by the old kernel.

Received frames would then be DMA'd into pages the new kernel has reused,
until the new kernel probes this driver. The probe path already works
around the same situation for CFE:

	/* CFE leaves RX DMA running into its own buffers */
	sysport_umac_reset(priv);
	sysport_dma_stop(priv);
	intrl2_disable_all(priv);

bcmgenet and bcmasp both implement .shutdown.

[ ... ]

> diff --git a/drivers/net/ethernet/broadcom/Kconfig b/drivers/net/ethernet/broadcom/Kconfig
> --- a/drivers/net/ethernet/broadcom/Kconfig
> +++ b/drivers/net/ethernet/broadcom/Kconfig
> @@ -52,6 +52,19 @@ config B44_PCI
>  	depends on B44_PCI_AUTOSELECT && B44_PCICORE_AUTOSELECT
>  	default y
>  
> +config BCMBCA_SYSPORT
> +	tristate "Broadcom BCMBCA SYSTEMPORT Ethernet support"
> +	depends on ARCH_BCMBCA || COMPILE_TEST
> +	depends on HAS_DMA
> +	select PHYLINK
> +	help
> +	  Driver for the SYSTEMPORT Ethernet controller in Broadcom BCA SoCs
> +	  of the BCM47622 family, e.g. BCM6755. This is not the same
> +	  hardware as the one supported by BCMSYSPORT.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called bcmbca_sysport.
> +
>  config BCM4908_ENET
>  	tristate "Broadcom BCM4908 internal mac support"
>  	depends on ARCH_BCMBCA || COMPILE_TEST

[Severity: Low]
The help text refers to BCMSYSPORT, but there is no Kconfig symbol by
that name. The existing bcmsysport.c driver is controlled by config
SYSTEMPORT further down in this file, so a user looking up BCMSYSPORT
in menuconfig will not find it. Could this say SYSTEMPORT instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209080642.24787-1-wafgo01%40gmail.com
