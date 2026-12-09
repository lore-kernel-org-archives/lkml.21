Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841461;
	b=KOzcIszTu8tGKm9F2JDFr3kR7ycnVW6fv8Xx7eJfjaa/VaK6f90lGDlBs+Ct6pwbmeLZ
	 W4L/nE4PLR4CI8TlJ4BWphuqnQbE8TXjHdzIcUGXkiF3E+KR4bEmmL2rbjCZUPdL7pPEk
	 4hE+Uv1UZbLUEGAcsvvFhXEOPszsM6EnP6qcYVWvFpG0OsA5SOUOSPWfFiGYminSwRNff
	 nzJRmub0WaL9GOpHnKrumh4bJzasEyVE3t+p6mF9flEmZtWUUFGWilaDgJuJNi9TSznHO
	 e0vJQONylrSqH8xvcga4pto5r2ppRJELDbbtBcFwp0eEvgHiI2ktUFLpgVyHCwNlpFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841461;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JZCSrLaGgOjnwirRJfgn/YKppTnYZlpwAwkOcNN78Xk=;
	b=VyguHnTo+AkY4MeXmeydu5apWGel4Ii48gZMWWDVtqFcU1/TMLIY7MUDHSDVb13gpIdz
	 IsLx6c5Uca89pYC1cnO3thdIrtndYuMFKqLe1CAtQ/9ZmZJepYJXfhtYnEhw0J5kI4kFM
	 qdJ9fgCuzV5uT0l7t9VIOXcVV/keSnoHuAqpQYK9HlYJHxRnTv3RJDbd+UHnMai/DTssj
	 9fnZ9sg1bWTnJ016GggahdCh2WVv/tPHQowtLXaRntDSwux31q3RAvEFD3HvTI33MLcXf
	 yW6wWVuf8+inMIqdeTMv51zyDhlkY42GoF7M/aXiOA/lHCLrZYTQpaWBzlRqc8Wa+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXHNs3o7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65193606A335;
	Wed,  9 Dec 2026 18:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXHNs3o7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5EF91F0092B;
	Wed,  9 Dec 2026 18:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841461;
	bh=JZCSrLaGgOjnwirRJfgn/YKppTnYZlpwAwkOcNN78Xk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hXHNs3o7wrqh/L7PH7e0JgPkH2gIlcB79d1fFrzWIlI+vG6JKn/eARUiksI/at6vc
	 inawS2kH2CeV7ckFtlsusgpx3iV8SsCCy4ULjE4kx98dT8x8Dz5akG2DefZXaLMLpH
	 h6zcUcp64kk1ul3oSf/3UYk+MWjUYy7XIwStfNBRMnIQ31bgKC/AWp+uz0xLUh10rG
	 uDxP91MfRCY3Wg/wgrdSTmWnr+5NX7oAkX2XkPTfqRUIkyR01OGUg94qtyGngBeVX/
	 3EyHojFOWaVCg7kfZwJnWA0p+YrwGvWG9//Q87wP5KSXYJFHsaLu3u6dPPfBqRfkeA
	 l2WmUdN6yIoRg==
Subject: Re: [PATCH net-next v2 2/2] net: ethernet: broadcom: Add BCMBCA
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
Date: Wed, 09 Dec 2026 18:37:39 +0000
Message-ID: <179684145927.3148.9628612821706958239@kernel.org>
In-Reply-To: <20261206193516.136771-3-wafgo01@gmail.com>
References: <20261206193516.136771-3-wafgo01@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 5 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In bcmbca_sysport.c, the DMA engines can still be running when
  their memory is freed.
- [High] net: bcmbca_sysport: bare netif_tx_stop_queue() in
  sysport_xmit() stalls TX
- [Medium] UMAC_CMD is read-modified-written without a shared lock from
  three places: sysport_mac_link_up()/sysport_mac_link_down() (phylink…
- [Medium] TX completions can be lost on interrupt re-enable.
- [Medium] The driver never quiesces the SYSTEMPORT outside ndo_open and
  has no .shutdown callback.
- [Medium] Received IP headers are only 2-byte aligned.
- [Medium] net: bcmbca_sysport: unchecked skb->len truncation in
  sysport_xmit()
- [Low] The driver advertises pause to phylink but gives users no way to
  inspect or change it.
- [Low] sysport_hw_init() sets PM_CNTL_EEE_EN | PM_CNTL_TX_PM_EN |
  PM_CNTL_RX_PM_EN in TOPCTRL_PM_CNTL on every open, whether or not EEE…
- [Low] The RX checker's FCS-skip setting contradicts the UniMAC
  configuration.
- [Low] The lockless TX ring indices are written with plain stores while
  the other side reads them with READ_ONCE().

--

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This patch adds a driver for the SYSTEMPORT Ethernet controller in
BCM47622 family SoCs such as BCM6755. It shares unimac.h with bcmsysport.
Its DMA engine is separate: DDR descriptor rings, a 32 byte RX status
block and a TX completion index written to memory. Only one RX queue and
one TX ring are supported.

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..aaea7af84e686
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> @@ -0,0 +1,1143 @@

[ ... ]

> +static int sysport_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +		skb = napi_build_skb(buf, RX_BUF_ALLOC);
> +		if (!skb) {
> +			u64_stats_update_begin(&priv->rx_stats_sync);
> +			priv->rx_dropped++;
> +			u64_stats_update_end(&priv->rx_stats_sync);
> +			skb_free_frag(buf);
> +			goto next;
> +		}
> +		skb_reserve(skb, NET_SKB_PAD + RSB_LEN);

[Severity: Medium]
Does this leave the IP header only 2-byte aligned on the target hardware?

On ARMv7, NET_SKB_PAD + RSB_LEN is 64 + 32 = 96. The Ethernet header is
then word aligned, and the IP header lands at offset 110, which is 2 mod 4.

sysport_hw_init() programs RBUF_CONTROL with only the RSB mode and
RBUF_BAD_PKT_DISCARD:

	sysport_rmw(priv, RBUF_CONTROL, RBUF_RSB_MODE,
		    FIELD_PREP(RBUF_RSB_MODE, RBUF_RSB_MODE_RSB32) |
		    RBUF_BAD_PKT_DISCARD);

bcmsysport sets RBUF_4B_ALGN here. The DMA address in this driver is not
offset by NET_IP_ALIGN either.

The BCM47622/BCM6755 parts use Cortex-A7 cores, where NET_IP_ALIGN is 2.
Would LDRD/LDM accesses to header fields in the IP/TCP stack then trap
into the alignment fixup handler for every received frame?

[ ... ]

> +static int sysport_tx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct bcmbca_sysport *priv = container_of(napi, struct bcmbca_sysport, tx_napi);
> +	struct net_device *ndev = priv->ndev;
> +	unsigned int pkts = 0, bytes = 0;
> +	u16 hw_cons;
> +
> +	hw_cons = le16_to_cpu(READ_ONCE(priv->csb[0]));
> +	dma_rmb();
> +
> +	while (priv->tx_cons != hw_cons) {
> +		struct sysport_tx_slot *slot;
> +
> +		slot = &priv->tx_slots[priv->tx_cons & (TX_RING_SIZE - 1)];
> +		dma_unmap_single(priv->dev, slot->dma, slot->len, DMA_TO_DEVICE);
> +		bytes += slot->len;
> +		pkts++;
> +		napi_consume_skb(slot->skb, budget);
> +		slot->skb = NULL;
> +		priv->tx_cons++;

[Severity: Low]
This isn't a bug, but tx_cons is written here with a plain store, while
sysport_xmit() reads it locklessly on another CPU with
READ_ONCE(priv->tx_cons).

The same applies to priv->tx_prod++ in sysport_xmit(). sysport_tx_poll()
reads tx_prod with READ_ONCE() when it calls netif_txq_completed_wake().

Should both writers use WRITE_ONCE() to match the lockless readers?

> +	}

[ ... ]

> +	/* netpoll calls with budget 0 and must not complete NAPI */
> +	if (budget && napi_complete_done(napi, 0)) {
> +		intrl2_ack(priv, 1);
> +		/* a completion may have arrived while the interrupt was masked */
> +		if (le16_to_cpu(READ_ONCE(priv->csb[0])) != priv->tx_cons &&
> +		    napi_schedule_prep(napi))
> +			__napi_schedule(napi);
> +		else
> +			intrl2_unmask(priv, 1);
> +	}

[Severity: Medium]
Can TX completions be lost here?

intrl2_ack() goes through sysport_writel() -> writel_relaxed(), so the
clear is a posted store. The re-check after it loads from coherent memory
(priv->csb[0]). Nothing orders the two: there is no barrier and no MMIO
read-back.

On ARMv7/arm64 the CSB load can complete before the ack reaches the
device:

  CPU: intrl2_ack(priv, 1)         (posted, not yet arrived)
  CPU: READ_ONCE(priv->csb[0])     (stale, equals tx_cons)
  HW:  writes new CSB index, sets INTRL2[1] status
  HW:  delayed ack arrives, clears the new status bit
  CPU: intrl2_unmask(priv, 1)      (nothing pending)

The queue may be stopped at that point, either because the ring is full
or because the BQL limit was reached. Then nothing generates another
completion interrupt, and the driver has no ndo_tx_timeout. Would TX stay
stalled until ifdown/ifup?

The RX path does not seem to have this problem. Its re-check is an MMIO
read of RDMA_PINDEX, which is ordered after the ack.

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
What happens to the rings if one of these polls times out?

sysport_dma_stop() only warns and always returns 0. sysport_stop()
ignores the result anyway:

	sysport_umac_reset(priv);
	sysport_dma_stop(priv);
	sysport_free_rings(priv);

sysport_free_rings() then unmaps and frees every RX frag with
skb_free_frag() and every pending TX skb with dev_kfree_skb_any(). It also
calls dma_free_coherent() on rx_ring, tx_ring and the CSB.

At that point the hardware is still configured to use this memory:

  - TDMA_RING_EN is still set in TDMA_DESC_RING_CONTROL(0).
  - TDMA_CSB_WR_EN is still set in TDMA_CONTROL.
  - The ring and CSB base registers still point at the freed memory.

Suppose RDMA has not drained, or TDMA is stalled and resumes later (the
comment in sysport_stop() says a pause frame can stall TDMA). Could the
device then do any of the following?

  - Write a frame into a freed RX frag.
  - Write a completion index into the freed CSB.
  - Read freed descriptors and skb data.

Other paths stop DMA and free without checking whether the stop
succeeded:

  - the sysport_open() error labels err_dma and err_rings
  - the "RDMA did not start" and "TDMA did not start" paths in
    sysport_hw_init()

In bcmsysport, bcm_sysport_stop() returns early instead of freeing the
rings when tdma_enable_set() or rdma_enable_set() fails. Would something
similar work here?

[ ... ]

> +static int sysport_hw_init(struct bcmbca_sysport *priv)
> +{

[ ... ]

> +	/* RX/TX are enabled in mac_link_up */
> +	umac_writel(priv, 0, UMAC_CMD);

[ ... ]

> +	/* do not drop frames with errors in the LLC/SNAP or PPPoE header */
> +	sysport_rmw(priv, RXCHK_CONTROL,
> +		    RXCHK_LLCSNAP_HDR_ERR_ACT | RXCHK_PPPOE_HDR_ERR_ACT,
> +		    RXCHK_EN | RXCHK_SKIP_FCS);

[Severity: Low]
Is RXCHK_SKIP_FCS correct here?

UMAC_CMD is written as 0 above, so CMD_CRC_FWD is clear and UniMAC strips
the FCS. sysport_mac_link_up() never sets CRC_FWD, and the RSB_STATUS_LEN
comment also says "no FCS".

bcmsysport sets RXCHK_SKIP_FCS only when rx_chk_en && crc_fwd ("If UniMAC
forwards CRC, we need to skip over it to get a valid CHK bit"). With the
CRC already stripped, would the checker treat the last 4 payload bytes as
the FCS and report wrong L3/L4 results?

Today this only has a visible effect if those results feed
RBUF_BAD_PKT_DISCARD or RSB_FLAG_ERROR, since RX checksum offload is not
used yet.

[ ... ]

> +	/* vendor clock divider setting */
> +	sysport_rmw(priv, TOPCTRL_MISC_CNTL, MISC_CNTL_CLK_DIV,
> +		    FIELD_PREP(MISC_CNTL_CLK_DIV, MISC_CNTL_CLK_DIV_VENDOR));
> +	sysport_rmw(priv, TOPCTRL_PM_CNTL, 0,
> +		    PM_CNTL_EEE_EN | PM_CNTL_TX_PM_EN | PM_CNTL_RX_PM_EN);

[Severity: Low]
Should these EEE/PM bits be set unconditionally on every open?

The driver provides no mac_enable_tx_lpi/mac_disable_tx_lpi phylink ops,
no lpi_capabilities and no ethtool get_eee/set_eee. phylink therefore
treats the MAC as having no EEE support and never calls phy_disable_eee(),
so the PHY keeps advertising its default EEE modes. Meanwhile neither the
user nor phylink can turn the MAC-side bits off.

GENET pairs the same UniMAC with TBUF/RBUF blocks. It sets the equivalent
TBUF_EEE_EN | TBUF_PM_EN only from bcmgenet_eee_enable_set(), when EEE is
enabled.

Could these bits follow the negotiated EEE state instead?

[ ... ]

> +static void sysport_mac_link_up(struct phylink_config *config,
> +				struct phy_device *phy, unsigned int mode,
> +				phy_interface_t interface, int speed, int duplex,
> +				bool tx_pause, bool rx_pause)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(to_net_dev(config->dev));
> +	u32 cmd = umac_readl(priv, UMAC_CMD);

[ ... ]

> +	umac_writel(priv, cmd | CMD_TX_EN | CMD_RX_EN, UMAC_CMD);
> +}

[Severity: Medium]
Can this read-modify-write of UMAC_CMD race with sysport_set_rx_mode()?

sysport_mac_link_up() and sysport_mac_link_down() run from the phylink
resolve work. That work holds pl->phydev_mutex, phy->lock and
pl->state_mutex, but not RTNL or netif_addr_lock.

sysport_set_rx_mode() does its own read-modify-write of the same
register:

	u32 cmd = umac_readl(priv, UMAC_CMD);

	if (ndev->flags & IFF_PROMISC)
		cmd |= CMD_PROMISC;
	else
		cmd &= ~CMD_PROMISC;

	umac_writel(priv, cmd, UMAC_CMD);

It is called from three places:

  - under netif_addr_lock_bh from __dev_set_rx_mode()
  - directly from sysport_open(), right after phylink_start() has queued
    the resolve work
  - from __dev_open(), after ndo_open

One possible interleaving:

  CPU0 sysport_set_rx_mode()      CPU1 sysport_mac_link_up()
  cmd = umac_readl()
    (TX_EN/RX_EN clear)
                                  umac_writel(cmd | CMD_TX_EN | CMD_RX_EN)
  umac_writel(cmd)
    (enables lost)

phylink then considers the link up while the MAC is disabled.
mac_link_up() is not called again until the link flaps. The reverse
ordering would lose a CMD_PROMISC change instead.

Would a driver lock around all UMAC_CMD updates, including
sysport_umac_reset(), avoid this?

[ ... ]

> +static const struct ethtool_ops sysport_ethtool_ops = {
> +	.get_link		= ethtool_op_get_link,
> +	.get_link_ksettings	= sysport_get_link_ksettings,
> +	.set_link_ksettings	= sysport_set_link_ksettings,
> +};

[Severity: Low]
bcmbca_sysport_probe() advertises MAC_SYM_PAUSE | MAC_ASYM_PAUSE to
phylink, and sysport_mac_link_up() applies the resolved tx_pause/rx_pause.

This ops table has no callbacks to inspect or change those settings:

  - .get_pauseparam/.set_pauseparam
    (phylink_ethtool_get_pauseparam()/phylink_ethtool_set_pauseparam())
  - .nway_reset (phylink_ethtool_nway_reset())

As a result, ethtool -a, -A and -r return -EOPNOTSUPP. Should these be
wired up here?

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
Is a .shutdown callback needed here?

device_shutdown() during kexec does not close net devices. If the
interface is up, RDMA stays enabled with UMAC RX on. Could the device keep
writing received WAN frames into the old kernel's RX frags, which the new
kernel treats as free memory?

The reverse case also seems possible. bcmbca_sysport_probe() does not
reset UniMAC, stop RDMA/TDMA or mask INTRL2; that first happens in
sysport_hw_init() on ifup. If a bootloader left RDMA running, can the
device DMA into memory the kernel owns until the first open?

[ ... ]

> @@ -0,0 +1,1143 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Broadcom BCMBCA SYSTEMPORT Ethernet driver (BCM47622 family)
> + *
> + * Only RX queue 0 and TX ring 0 are used, no Broadcom tag offload.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/etherdevice.h>
> +#include <linux/if_vlan.h>
> +#include <linux/interrupt.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/netdevice.h>
> +#include <linux/of.h>
> +#include <linux/of_net.h>
> +#include <linux/phylink.h>
> +#include <linux/platform_device.h>
> +#include <linux/u64_stats_sync.h>
> +#include <net/netdev_queues.h>
> +
> +#include "unimac.h"
> +
> +/* Top level control */
> +#define TOPCTRL_REV_CNTL		0x0000
> +#define  REV_MASK			0xffff
> +#define TOPCTRL_RX_FLUSH_CNTL		0x0004
> +#define TOPCTRL_TX_FLUSH_CNTL		0x0008
> +#define  TOPCTRL_FLUSH			BIT(0)
> +#define TOPCTRL_MISC_CNTL		0x000c
> +#define  MISC_CNTL_CLK_DIV		GENMASK(15, 8)
> +#define  MISC_CNTL_CLK_DIV_VENDOR	8
> +#define TOPCTRL_PM_CNTL			0x0010
> +#define  PM_CNTL_EEE_EN			BIT(0)
> +#define  PM_CNTL_TX_PM_EN		BIT(1)
> +#define  PM_CNTL_RX_PM_EN		BIT(2)
> +#define TOPCTRL_TIMER_TICK_CNTL		0x0018
> +#define  TIMER_TICK_VENDOR		0xfa
> +#define TOPCTRL_MISC_SWAP_CFG		0x0020
> +#define  SWAP_CFG_SPE_SWAP		GENMASK(13, 12)
> +
> +/* RX checker */
> +#define RXCHK_CONTROL			0x0300
> +#define  RXCHK_EN			BIT(0)
> +#define  RXCHK_SKIP_FCS			BIT(1)
> +#define  RXCHK_LLCSNAP_HDR_ERR_ACT	BIT(19)
> +#define  RXCHK_PPPOE_HDR_ERR_ACT	BIT(20)
> +#define  RXCHK_MLT_EN			BIT(27)
> +/* RSB32 content selection, vendor values, layout unknown */
> +#define RXCHK_RSB32BX_CFG1		0x0368
> +#define  RSB32BX_CFG1_VENDOR		0xf
> +#define RXCHK_RSB32BX_CFG2		0x036c
> +#define  RSB32BX_CFG2_VENDOR		0x3ffff
> +
> +/* RX buffer */
> +#define RBUF_CONTROL			0x0400
> +#define  RBUF_RSB_MODE			GENMASK(2, 0)
> +#define  RBUF_RSB_MODE_RSB32		2
> +#define  RBUF_BAD_PKT_DISCARD		BIT(4)
> +
> +#define SYS_PORT_UMAC_OFFSET		0x0800
> +
> +/* RX DMA */
> +#define RDMA_CONTROL			0x3080
> +#define  RDMA_EN			BIT(0)
> +#define  RDMA_RING_CFG			GENMASK(2, 1)
> +#define  RDMA_RING_CFG_DDR_DESC		FIELD_PREP(RDMA_RING_CFG, 1)
> +#define RDMA_STATUS			0x3084
> +#define  RDMA_DISABLED			BIT(0)
> +#define RDMA_LOCRAM_DESCRING_SIZE(q)	(0x30b0 + (q) * 4)
> +#define  LOCRAM_RING_EN			BIT(17)
> +#define  LOCRAM_RING_SIZE		GENMASK(15, 0)
> +#define  LOCRAM_RING_SIZE_VENDOR	128
> +#define RDMA_PINDEX(q)			(0x30f0 + (q) * 4)
> +#define RDMA_CINDEX(q)			(0x3110 + (q) * 4)
> +#define RDMA_BUFDONE_INTR_CFG(q)	(0x3130 + (q) * 4)
> +#define  RDMA_INTR_THRESH		GENMASK(7, 0)
> +#define  RDMA_INTR_TIMEOUT		GENMASK(31, 16)
> +#define RDMA_DDR_DESC_RING_START_LO(q)	(0x3170 + (q) * 8)
> +#define RDMA_DDR_DESC_RING_START_HI(q)	(0x3174 + (q) * 8)
> +#define RDMA_DDR_DESC_RING_SIZE(q)	(0x31b0 + (q) * 4)
> +
> +/* TX DMA */
> +#define TDMA_DESC_RING_CONTROL(r)	(0x4200 + (r) * 4)
> +#define  TDMA_RING_EN			BIT(1)
> +#define TDMA_DESC_RING_MAX_THRESHOLD(r)	(0x4380 + (r) * 4)
> +#define TDMA_DESC_RING_INTR_CONTROL(r)	(0x4400 + (r) * 4)
> +#define  RING_INTR_THRESH		GENMASK(10, 0)
> +#define  RING_INTR_TIMEOUT		GENMASK(31, 16)
> +#define TDMA_DESC_RING_PROD_CONS(r)	(0x4480 + (r) * 4)
> +#define TDMA_DESC_RING_MAPPING(r)	(0x4500 + (r) * 4)
> +#define  TDMA_MAPPING_IGNORE_STATUS	BIT(6)
> +#define TDMA_DDR_DESC_RING_START_LO(r)	(0x4600 + (r) * 8)
> +#define TDMA_DDR_DESC_RING_START_HI(r)	(0x4604 + (r) * 8)
> +#define TDMA_DDR_DESC_RING_SIZE(r)	(0x4700 + (r) * 4)
> +/* DDR ring prefetch control, vendor value, layout unknown */
> +#define TDMA_DDR_DESC_RING_CTRL(r)	(0x4780 + (r) * 4)
> +#define  DDR_DESC_RING_CTRL_VENDOR	0x808
> +#define TDMA_DDR_DESC_RING_PUSH_TIMER(r) (0x4800 + (r) * 4)
> +#define  DDR_DESC_RING_PUSH_TIMER_VENDOR 0x10
> +#define TDMA_CONTROL			0x4884
> +#define  TDMA_EN			BIT(0)
> +#define  TDMA_SW_BRCM_TAG		BIT(16)
> +#define  TDMA_RING_CFG			BIT(19)
> +#define  TDMA_CSB_WR_EN			BIT(28)
> +#define  TDMA_TPD_16B_EN		BIT(29)
> +#define TDMA_STATUS			0x4888
> +#define  TDMA_DISABLED			BIT(0)
> +#define TDMA_TIER1_ARB_CTRL(n)		(0x4890 + (n) * 4)
> +#define TDMA_TIER1_ARB_QUEUE_EN(n)	(0x48b0 + (n) * 4)
> +#define TDMA_CSB_INTR_CFG		0x48e8
> +#define TDMA_CSB_ADDR_LO		0x48ec
> +#define TDMA_CSB_ADDR_HI		0x48f0
> +
> +/* INTRL2[0]: RX, INTRL2[1]: TX completion */
> +#define INTRL2(n)			(0x8200 + (n) * 0x20)
> +#define  INTRL2_CPU_STATUS		0x00
> +#define  INTRL2_CPU_CLEAR		0x08
> +#define  INTRL2_CPU_MASK_STATUS		0x0c
> +#define  INTRL2_CPU_MASK_SET		0x10
> +#define  INTRL2_CPU_MASK_CLEAR		0x14
> +#define INTC(n)				(0x8300 + (n) * 0x20)
> +#define  INTC_MAPPING_1			0x00
> +#define  INTC_MAPPING_0			0x04
> +#define  INTC_CSB_EN			0x0c
> +#define  INTC_CSB_EN_ALL		GENMASK(7, 0)
> +#define  INTC_SEL_RDMA_BUF_DONE		1
> +#define  INTC_SEL_CSB_DONE		2
> +#define INTRL2_NUM			5
> +
> +/* TX descriptor, word 1 */
> +#define TX_DESC_LEN			GENMASK(31, 18)
> +#define TX_DESC_EOP			BIT(17)
> +#define TX_DESC_SOP			BIT(16)
> +#define TX_DESC_APP_CRC			BIT(11)
> +
> +/*
> + * RX status block in front of each frame. Word 0 is a copy of the RX
> + * descriptor status, same layout as TX descriptor word 1.
> + */
> +#define RSB_LEN				32
> +#define RSB_STATUS_LEN			GENMASK(31, 18)	/* RSB + frame, no FCS */
> +#define RSB_STATUS_EOP			BIT(17)
> +#define RSB_STATUS_SOP			BIT(16)
> +#define RSB_STATUS_OVFLOW		BIT(13)
> +#define RSB_STATUS_ERR			BIT(12)
> +/* the vendor driver also drops frames with this bit set */
> +#define RSB_FLAGS_OFFSET		0x0e
> +#define  RSB_FLAG_ERROR			BIT(0)
> +
> +#define RX_RING_ORDER			9
> +#define RX_RING_SIZE			BIT(RX_RING_ORDER)
> +#define TX_RING_ORDER			9
> +#define TX_RING_SIZE			BIT(TX_RING_ORDER)
> +#define RX_BUF_SIZE			2048	/* RDMA_PKTBUF_SIZE reset value */
> +#define RX_BUF_ALLOC			(NET_SKB_PAD + RX_BUF_SIZE + \
> +					 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
> +#define CSB_SIZE			128
> +#define NAPI_WEIGHT			64
> +
> +/* interrupt coalescing, vendor defaults */
> +#define RX_COAL_FRAMES			32
> +#define RX_COAL_TIMEOUT			0xa0
> +#define TX_COAL_FRAMES			128
> +#define TX_COAL_TIMEOUT			0x33a
> +#define TX_RING_MAX_THRESHOLD		32
> +
> +struct sysport_rx_desc {
> +	__le32 addr;
> +	__le32 status;
> +};
> +
> +struct sysport_tx_desc {
> +	__le32 addr;
> +	__le32 len_status;
> +	__le32 tag;
> +	__le32 vid;
> +};
> +
> +struct sysport_rx_slot {
> +	void *buf;
> +	dma_addr_t dma;
> +};
> +
> +struct sysport_tx_slot {
> +	struct sk_buff *skb;
> +	dma_addr_t dma;
> +	unsigned int len;
> +};
> +
> +struct bcmbca_sysport {
> +	struct net_device *ndev;
> +	struct device *dev;
> +	void __iomem *base;
> +	int irq_rx;
> +	int irq_tx;
> +
> +	struct napi_struct rx_napi;
> +	struct napi_struct tx_napi;
> +
> +	struct sysport_rx_desc *rx_ring;
> +	dma_addr_t rx_ring_dma;
> +	struct sysport_rx_slot rx_slots[RX_RING_SIZE];
> +	u16 rx_cons;
> +
> +	struct sysport_tx_desc *tx_ring;
> +	dma_addr_t tx_ring_dma;
> +	struct sysport_tx_slot tx_slots[TX_RING_SIZE];
> +	u16 tx_prod;
> +	u16 tx_cons;
> +
> +	__le16 *csb;
> +	dma_addr_t csb_dma;
> +
> +	u16 rx_missed;
> +	struct u64_stats_sync rx_stats_sync;
> +	struct u64_stats_sync tx_stats_sync;
> +	struct u64_stats_sync tx_drop_stats_sync;
> +	u64 rx_packets;
> +	u64 rx_bytes;
> +	u64 rx_errors;
> +	u64 rx_dropped;
> +	u64 rx_missed_errors;
> +	u64 rx_length_errors;
> +	u64 tx_packets;
> +	u64 tx_bytes;
> +	u64 tx_dropped;
> +
> +	struct phylink *phylink;
> +	struct phylink_config phylink_config;
> +};
> +
> +static u32 sysport_readl(struct bcmbca_sysport *priv, u32 off)
> +{
> +	return readl_relaxed(priv->base + off);
> +}
> +
> +static void sysport_writel(struct bcmbca_sysport *priv, u32 val, u32 off)
> +{
> +	writel_relaxed(val, priv->base + off);
> +}
> +
> +static void sysport_rmw(struct bcmbca_sysport *priv, u32 off, u32 clr, u32 set)
> +{
> +	sysport_writel(priv, (sysport_readl(priv, off) & ~clr) | set, off);
> +}
> +
> +static u32 umac_readl(struct bcmbca_sysport *priv, u32 off)
> +{
> +	return sysport_readl(priv, SYS_PORT_UMAC_OFFSET + off);
> +}
> +
> +static void umac_writel(struct bcmbca_sysport *priv, u32 val, u32 off)
> +{
> +	sysport_writel(priv, val, SYS_PORT_UMAC_OFFSET + off);
> +}
> +
> +static void intrl2_mask(struct bcmbca_sysport *priv, int n)
> +{
> +	sysport_writel(priv, BIT(0), INTRL2(n) + INTRL2_CPU_MASK_SET);
> +}
> +
> +static void intrl2_unmask(struct bcmbca_sysport *priv, int n)
> +{
> +	sysport_writel(priv, BIT(0), INTRL2(n) + INTRL2_CPU_MASK_CLEAR);
> +}
> +
> +static void intrl2_ack(struct bcmbca_sysport *priv, int n)
> +{
> +	sysport_writel(priv, BIT(0), INTRL2(n) + INTRL2_CPU_CLEAR);
> +}
> +
> +static bool intrl2_pending(struct bcmbca_sysport *priv, int n)
> +{
> +	u32 stat = sysport_readl(priv, INTRL2(n) + INTRL2_CPU_STATUS);
> +
> +	return stat & ~sysport_readl(priv, INTRL2(n) + INTRL2_CPU_MASK_STATUS) &
> +	       BIT(0);
> +}
> +
> +static void intrl2_disable_all(struct bcmbca_sysport *priv)
> +{
> +	int n;
> +
> +	for (n = 0; n < INTRL2_NUM; n++) {
> +		sysport_writel(priv, ~0U, INTRL2(n) + INTRL2_CPU_MASK_SET);
> +		sysport_writel(priv, ~0U, INTRL2(n) + INTRL2_CPU_CLEAR);
> +	}
> +}
> +
> +static void *sysport_rx_alloc(struct bcmbca_sysport *priv, dma_addr_t *dma,
> +			      bool in_napi)
> +{
> +	void *buf;
> +
> +	buf = in_napi ? napi_alloc_frag(RX_BUF_ALLOC) :
> +			netdev_alloc_frag(RX_BUF_ALLOC);
> +	if (!buf)
> +		return NULL;
> +
> +	*dma = dma_map_single(priv->dev, buf + NET_SKB_PAD, RX_BUF_SIZE,
> +			      DMA_FROM_DEVICE);
> +	if (dma_mapping_error(priv->dev, *dma)) {
> +		skb_free_frag(buf);
> +		return NULL;
> +	}
> +
> +	return buf;
> +}
> +
> +static void sysport_rx_post(struct bcmbca_sysport *priv, unsigned int idx,
> +			    void *buf, dma_addr_t dma)
> +{
> +	priv->rx_slots[idx].buf = buf;
> +	priv->rx_slots[idx].dma = dma;
> +	priv->rx_ring[idx].addr = cpu_to_le32(lower_32_bits(dma));
> +	priv->rx_ring[idx].status = 0;
> +}
> +
> +static int sysport_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct bcmbca_sysport *priv = container_of(napi, struct bcmbca_sysport, rx_napi);
> +	struct net_device *ndev = priv->ndev;
> +	unsigned int done = 0;
> +	u32 val;
> +	u16 pindex, missed;
> +
> +	val = sysport_readl(priv, RDMA_PINDEX(0));
> +	dma_rmb();
> +	pindex = lower_16_bits(val);
> +	missed = upper_16_bits(val);
> +
> +	if (missed != priv->rx_missed) {
> +		u64_stats_update_begin(&priv->rx_stats_sync);
> +		priv->rx_missed_errors += (u16)(missed - priv->rx_missed);
> +		u64_stats_update_end(&priv->rx_stats_sync);
> +		priv->rx_missed = missed;
> +	}
> +
> +	while (done < budget && priv->rx_cons != pindex) {
> +		unsigned int idx = priv->rx_cons & (RX_RING_SIZE - 1);
> +		struct sysport_rx_slot *slot = &priv->rx_slots[idx];
> +		void *buf = slot->buf, *new_buf;
> +		struct sk_buff *skb;
> +		dma_addr_t new_dma;
> +		unsigned int len;
> +		u32 status;
> +		u8 flags;
> +
> +		new_buf = sysport_rx_alloc(priv, &new_dma, true);
> +		if (!new_buf) {
> +			/* keep old buffer in the ring */
> +			u64_stats_update_begin(&priv->rx_stats_sync);
> +			priv->rx_dropped++;
> +			u64_stats_update_end(&priv->rx_stats_sync);
> +			dma_sync_single_for_device(priv->dev, slot->dma,
> +						   RX_BUF_SIZE, DMA_FROM_DEVICE);
> +			goto next;
> +		}
> +		dma_unmap_single(priv->dev, slot->dma, RX_BUF_SIZE, DMA_FROM_DEVICE);
> +		sysport_rx_post(priv, idx, new_buf, new_dma);
> +
> +		status = get_unaligned_le32(buf + NET_SKB_PAD);
> +		len = FIELD_GET(RSB_STATUS_LEN, status);
> +		flags = *(u8 *)(buf + NET_SKB_PAD + RSB_FLAGS_OFFSET);
> +
> +		/*
> +		 * A frame larger than the buffer is split, drop all parts.
> +		 * A frame longer than UMAC_MAX_FRAME_LEN is truncated to it
> +		 * and delivered with a good status; without the FCS a valid
> +		 * frame is always shorter than that.
> +		 */
> +		if ((status & (RSB_STATUS_SOP | RSB_STATUS_EOP)) !=
> +		    (RSB_STATUS_SOP | RSB_STATUS_EOP) ||
> +		    len < RSB_LEN + ETH_ZLEN ||
> +		    len > RSB_LEN + READ_ONCE(ndev->mtu) + ETH_HLEN +
> +			  VLAN_HLEN) {
> +			u64_stats_update_begin(&priv->rx_stats_sync);
> +			priv->rx_errors++;
> +			priv->rx_length_errors++;
> +			u64_stats_update_end(&priv->rx_stats_sync);
> +			skb_free_frag(buf);
> +			goto next;
> +		}
> +		if ((status & (RSB_STATUS_ERR | RSB_STATUS_OVFLOW)) ||
> +		    (flags & RSB_FLAG_ERROR)) {
> +			u64_stats_update_begin(&priv->rx_stats_sync);
> +			priv->rx_errors++;
> +			u64_stats_update_end(&priv->rx_stats_sync);
> +			skb_free_frag(buf);
> +			goto next;
> +		}
> +		len -= RSB_LEN;	/* no FCS */
> +
> +		skb = napi_build_skb(buf, RX_BUF_ALLOC);
> +		if (!skb) {
> +			u64_stats_update_begin(&priv->rx_stats_sync);
> +			priv->rx_dropped++;
> +			u64_stats_update_end(&priv->rx_stats_sync);
> +			skb_free_frag(buf);
> +			goto next;
> +		}
> +		skb_reserve(skb, NET_SKB_PAD + RSB_LEN);
> +		skb_put(skb, len);
> +		skb->protocol = eth_type_trans(skb, ndev);
> +
> +		u64_stats_update_begin(&priv->rx_stats_sync);
> +		priv->rx_packets++;
> +		priv->rx_bytes += len;
> +		u64_stats_update_end(&priv->rx_stats_sync);
> +		napi_gro_receive(napi, skb);
> +next:
> +		priv->rx_cons++;
> +		done++;
> +	}
> +
> +	writel(priv->rx_cons, priv->base + RDMA_CINDEX(0));
> +
> +	if (done < budget && napi_complete_done(napi, done)) {
> +		intrl2_ack(priv, 0);
> +		/* a frame may have arrived while the interrupt was masked */
> +		if (lower_16_bits(sysport_readl(priv, RDMA_PINDEX(0))) !=
> +		    priv->rx_cons && napi_schedule_prep(napi))
> +			__napi_schedule(napi);
> +		else
> +			intrl2_unmask(priv, 0);
> +	}
> +
> +	return done;
> +}
> +
> +static irqreturn_t sysport_rx_isr(int irq, void *data)
> +{
> +	struct bcmbca_sysport *priv = data;
> +
> +	if (!intrl2_pending(priv, 0))
> +		return IRQ_NONE;
> +
> +	intrl2_mask(priv, 0);
> +	intrl2_ack(priv, 0);
> +	napi_schedule(&priv->rx_napi);
> +	return IRQ_HANDLED;
> +}
> +
> +static int sysport_tx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct bcmbca_sysport *priv = container_of(napi, struct bcmbca_sysport, tx_napi);
> +	struct net_device *ndev = priv->ndev;
> +	unsigned int pkts = 0, bytes = 0;
> +	u16 hw_cons;
> +
> +	hw_cons = le16_to_cpu(READ_ONCE(priv->csb[0]));
> +	dma_rmb();
> +
> +	while (priv->tx_cons != hw_cons) {
> +		struct sysport_tx_slot *slot;
> +
> +		slot = &priv->tx_slots[priv->tx_cons & (TX_RING_SIZE - 1)];
> +		dma_unmap_single(priv->dev, slot->dma, slot->len, DMA_TO_DEVICE);
> +		bytes += slot->len;
> +		pkts++;
> +		napi_consume_skb(slot->skb, budget);
> +		slot->skb = NULL;
> +		priv->tx_cons++;
> +	}
> +
> +	u64_stats_update_begin(&priv->tx_stats_sync);
> +	priv->tx_packets += pkts;
> +	priv->tx_bytes += bytes;
> +	u64_stats_update_end(&priv->tx_stats_sync);
> +
> +	netif_txq_completed_wake(netdev_get_tx_queue(ndev, 0), pkts, bytes,
> +				 TX_RING_SIZE - 1 -
> +				 (u16)(READ_ONCE(priv->tx_prod) -
> +				       priv->tx_cons),
> +				 TX_RING_SIZE / 2);
> +
> +	/* netpoll calls with budget 0 and must not complete NAPI */
> +	if (budget && napi_complete_done(napi, 0)) {
> +		intrl2_ack(priv, 1);
> +		/* a completion may have arrived while the interrupt was masked */
> +		if (le16_to_cpu(READ_ONCE(priv->csb[0])) != priv->tx_cons &&
> +		    napi_schedule_prep(napi))
> +			__napi_schedule(napi);
> +		else
> +			intrl2_unmask(priv, 1);
> +	}
> +
> +	return 0;
> +}
> +
> +static irqreturn_t sysport_tx_isr(int irq, void *data)
> +{
> +	struct bcmbca_sysport *priv = data;
> +
> +	if (!intrl2_pending(priv, 1))
> +		return IRQ_NONE;
> +
> +	intrl2_mask(priv, 1);
> +	intrl2_ack(priv, 1);
> +	napi_schedule(&priv->tx_napi);
> +	return IRQ_HANDLED;
> +}
> +
> +static netdev_tx_t sysport_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +	struct netdev_queue *txq = netdev_get_tx_queue(ndev, 0);
> +	struct sysport_tx_desc *desc;
> +	struct sysport_tx_slot *slot;
> +	unsigned int idx;
> +	dma_addr_t dma;
> +	u16 avail;
> +
> +	avail = TX_RING_SIZE - 1 -
> +		(u16)(READ_ONCE(priv->tx_prod) - READ_ONCE(priv->tx_cons));
> +	if (unlikely(!avail)) {
> +		netif_tx_stop_queue(txq);
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	if (skb_put_padto(skb, ETH_ZLEN)) {
> +		u64_stats_update_begin(&priv->tx_drop_stats_sync);
> +		priv->tx_dropped++;
> +		u64_stats_update_end(&priv->tx_drop_stats_sync);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	dma = dma_map_single(priv->dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (dma_mapping_error(priv->dev, dma)) {
> +		u64_stats_update_begin(&priv->tx_drop_stats_sync);
> +		priv->tx_dropped++;
> +		u64_stats_update_end(&priv->tx_drop_stats_sync);
> +		dev_kfree_skb_any(skb);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	idx = priv->tx_prod & (TX_RING_SIZE - 1);
> +	slot = &priv->tx_slots[idx];
> +	slot->skb = skb;
> +	slot->dma = dma;
> +	slot->len = skb->len;
> +
> +	desc = &priv->tx_ring[idx];
> +	desc->addr = cpu_to_le32(lower_32_bits(dma));
> +	desc->len_status = cpu_to_le32(FIELD_PREP(TX_DESC_LEN, skb->len) |

[Severity: Medium]
Can skb->len overflow the 14-bit TX_DESC_LEN field here?

TX_DESC_LEN is GENMASK(31, 18), so the largest length it can hold is
16383. FIELD_PREP() with a non-constant value just masks it, so a
longer skb is programmed as skb->len & 0x3fff. Meanwhile
dma_map_single(), slot->len, netdev_sent_queue() and tx_bytes all use
the full length.

ether_setup() caps max_mtu at 1500, but that does not bound every skb
that reaches ndo_start_xmit:

  - tc act_mirred, or a BPF redirect from loopback (MTU 65536), can
    hand a large non-GSO skb to this device without an MTU check.
  - AF_PACKET with PACKET_VNET_HDR and a non-zero gso_type skips the
    dev->mtu check in packet_snd(). It can end up with
    gso_size == 0, so the skb is not GSO.

validate_xmit_skb() then only linearizes such an skb. This needs
CAP_NET_ADMIN or CAP_NET_RAW, so it is a robustness issue rather than
a security one.

Depending on the length, this gives:

  - a zero length SOP|EOP descriptor for multiples of 16384
  - a runt below ETH_ZLEN for 16385..16443, despite skb_put_padto()
  - a silently truncated frame otherwise

What does the TDMA do with a zero length descriptor? If it stalls the
ring, there is no ndo_tx_timeout to recover it.

Should sysport_xmit() drop skbs longer than FIELD_MAX(TX_DESC_LEN)
before dma_map_single()? The limit could also be the programmed
UMAC_MAX_FRAME_LEN. Dropped skbs would be freed and counted in
tx_dropped.

> +				       TX_DESC_SOP | TX_DESC_EOP |
> +				       TX_DESC_APP_CRC |
> +				       (upper_32_bits(dma) & 0xff));
> +	desc->tag = 0;
> +	desc->vid = 0;
> +
> +	netdev_sent_queue(ndev, skb->len);
> +	priv->tx_prod++;
> +
> +	dma_wmb();	/* descriptor before the doorbell */
> +	writel(priv->tx_prod, priv->base + TDMA_DESC_RING_PROD_CONS(0));
> +
> +	netif_txq_maybe_stop(txq,
> +			     TX_RING_SIZE - 1 -
> +			     (u16)(READ_ONCE(priv->tx_prod) -
> +				   READ_ONCE(priv->tx_cons)),
> +			     1, TX_RING_SIZE / 2);
> +
> +	return NETDEV_TX_OK;
> +}
> +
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
> +
> +static void sysport_free_rings(struct bcmbca_sysport *priv)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < RX_RING_SIZE; i++) {
> +		struct sysport_rx_slot *slot = &priv->rx_slots[i];
> +
> +		if (!slot->buf)
> +			continue;
> +		dma_unmap_single(priv->dev, slot->dma, RX_BUF_SIZE, DMA_FROM_DEVICE);
> +		skb_free_frag(slot->buf);
> +		slot->buf = NULL;
> +	}
> +
> +	for (i = 0; i < TX_RING_SIZE; i++) {
> +		struct sysport_tx_slot *slot = &priv->tx_slots[i];
> +
> +		if (!slot->skb)
> +			continue;
> +		dma_unmap_single(priv->dev, slot->dma, slot->len, DMA_TO_DEVICE);
> +		dev_kfree_skb_any(slot->skb);
> +		slot->skb = NULL;
> +	}
> +	netdev_reset_queue(priv->ndev);
> +
> +	if (priv->rx_ring)
> +		dma_free_coherent(priv->dev, RX_RING_SIZE * sizeof(*priv->rx_ring),
> +				  priv->rx_ring, priv->rx_ring_dma);
> +	if (priv->tx_ring)
> +		dma_free_coherent(priv->dev, TX_RING_SIZE * sizeof(*priv->tx_ring),
> +				  priv->tx_ring, priv->tx_ring_dma);
> +	if (priv->csb)
> +		dma_free_coherent(priv->dev, CSB_SIZE, priv->csb, priv->csb_dma);
> +	priv->rx_ring = NULL;
> +	priv->tx_ring = NULL;
> +	priv->csb = NULL;
> +}
> +
> +static int sysport_alloc_rings(struct bcmbca_sysport *priv)
> +{
> +	unsigned int i;
> +
> +	priv->rx_ring = dma_alloc_coherent(priv->dev,
> +					   RX_RING_SIZE * sizeof(*priv->rx_ring),
> +					   &priv->rx_ring_dma, GFP_KERNEL);
> +	priv->tx_ring = dma_alloc_coherent(priv->dev,
> +					   TX_RING_SIZE * sizeof(*priv->tx_ring),
> +					   &priv->tx_ring_dma, GFP_KERNEL);
> +	priv->csb = dma_alloc_coherent(priv->dev, CSB_SIZE, &priv->csb_dma,
> +				       GFP_KERNEL);
> +	if (!priv->rx_ring || !priv->tx_ring || !priv->csb)
> +		goto err;
> +
> +	for (i = 0; i < RX_RING_SIZE; i++) {
> +		dma_addr_t dma;
> +		void *buf;
> +
> +		buf = sysport_rx_alloc(priv, &dma, false);
> +		if (!buf)
> +			goto err;
> +		sysport_rx_post(priv, i, buf, dma);
> +	}
> +
> +	return 0;
> +
> +err:
> +	sysport_free_rings(priv);
> +	return -ENOMEM;
> +}
> +
> +static void sysport_set_mac(struct bcmbca_sysport *priv, const u8 *addr)
> +{
> +	umac_writel(priv, get_unaligned_be32(addr), UMAC_MAC0);
> +	umac_writel(priv, get_unaligned_be16(addr + 4), UMAC_MAC1);
> +}
> +
> +static void sysport_umac_reset(struct bcmbca_sysport *priv)
> +{
> +	u32 cmd = umac_readl(priv, UMAC_CMD) & ~(CMD_TX_EN | CMD_RX_EN);
> +
> +	umac_writel(priv, cmd | CMD_SW_RESET, UMAC_CMD);
> +	usleep_range(10, 20);
> +	umac_writel(priv, cmd, UMAC_CMD);
> +}
> +
> +static void sysport_set_max_frame_len(struct bcmbca_sysport *priv,
> +				      unsigned int mtu)
> +{
> +	umac_writel(priv, mtu + ETH_HLEN + VLAN_HLEN + ETH_FCS_LEN,
> +		    UMAC_MAX_FRAME_LEN);
> +}
> +
> +static int sysport_hw_init(struct bcmbca_sysport *priv)
> +{
> +	u32 val;
> +	int ret;
> +
> +	/* a pause frame can stall TDMA, reset UniMAC before draining */
> +	sysport_umac_reset(priv);
> +	sysport_dma_stop(priv);
> +	intrl2_disable_all(priv);
> +	/* ring stays off until doorbell is reset, see below */
> +	sysport_writel(priv, 0, TDMA_DESC_RING_CONTROL(0));
> +
> +	/* ring indexes survive a soft reset, only the flush clears them */
> +	sysport_writel(priv, TOPCTRL_FLUSH, TOPCTRL_RX_FLUSH_CNTL);
> +	sysport_writel(priv, TOPCTRL_FLUSH, TOPCTRL_TX_FLUSH_CNTL);
> +	usleep_range(1000, 2000);
> +	sysport_writel(priv, 0, TOPCTRL_RX_FLUSH_CNTL);
> +	sysport_writel(priv, 0, TOPCTRL_TX_FLUSH_CNTL);
> +
> +	/* RX/TX are enabled in mac_link_up */
> +	umac_writel(priv, 0, UMAC_CMD);
> +	sysport_set_mac(priv, priv->ndev->dev_addr);
> +	sysport_set_max_frame_len(priv, priv->ndev->mtu);
> +
> +	sysport_rmw(priv, TOPCTRL_MISC_SWAP_CFG, SWAP_CFG_SPE_SWAP, 0);
> +	sysport_writel(priv, TIMER_TICK_VENDOR, TOPCTRL_TIMER_TICK_CNTL);
> +
> +	/* do not drop frames with errors in the LLC/SNAP or PPPoE header */
> +	sysport_rmw(priv, RXCHK_CONTROL,
> +		    RXCHK_LLCSNAP_HDR_ERR_ACT | RXCHK_PPPOE_HDR_ERR_ACT,
> +		    RXCHK_EN | RXCHK_SKIP_FCS);
> +	sysport_rmw(priv, RXCHK_RSB32BX_CFG1, 0, RSB32BX_CFG1_VENDOR);
> +	sysport_writel(priv, RSB32BX_CFG2_VENDOR, RXCHK_RSB32BX_CFG2);
> +	sysport_rmw(priv, RBUF_CONTROL, RBUF_RSB_MODE,
> +		    FIELD_PREP(RBUF_RSB_MODE, RBUF_RSB_MODE_RSB32) |
> +		    RBUF_BAD_PKT_DISCARD);
> +
> +	priv->rx_cons = 0;
> +	priv->tx_prod = 0;
> +	priv->tx_cons = 0;
> +	priv->csb[0] = 0;
> +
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
> +
> +	sysport_writel(priv, 1, TDMA_CSB_INTR_CFG);
> +	sysport_writel(priv, lower_32_bits(priv->csb_dma), TDMA_CSB_ADDR_LO);
> +	sysport_writel(priv, upper_32_bits(priv->csb_dma), TDMA_CSB_ADDR_HI);
> +	sysport_rmw(priv, TDMA_CONTROL, 0, TDMA_CSB_WR_EN);
> +
> +	sysport_writel(priv, TX_RING_MAX_THRESHOLD,
> +		       TDMA_DESC_RING_MAX_THRESHOLD(0));
> +	sysport_writel(priv, lower_32_bits(priv->tx_ring_dma),
> +		       TDMA_DDR_DESC_RING_START_LO(0));
> +	sysport_writel(priv, upper_32_bits(priv->tx_ring_dma),
> +		       TDMA_DDR_DESC_RING_START_HI(0));
> +	sysport_writel(priv, TX_RING_ORDER, TDMA_DDR_DESC_RING_SIZE(0));
> +	sysport_writel(priv, DDR_DESC_RING_CTRL_VENDOR, TDMA_DDR_DESC_RING_CTRL(0));
> +	sysport_writel(priv, DDR_DESC_RING_PUSH_TIMER_VENDOR,
> +		       TDMA_DDR_DESC_RING_PUSH_TIMER(0));
> +	sysport_writel(priv, FIELD_PREP(RING_INTR_TIMEOUT, TX_COAL_TIMEOUT) |
> +		       FIELD_PREP(RING_INTR_THRESH, TX_COAL_FRAMES),
> +		       TDMA_DESC_RING_INTR_CONTROL(0));
> +	sysport_writel(priv, TDMA_MAPPING_IGNORE_STATUS, TDMA_DESC_RING_MAPPING(0));
> +	sysport_writel(priv, 0, TDMA_TIER1_ARB_CTRL(0));
> +	sysport_writel(priv, BIT(0), TDMA_TIER1_ARB_QUEUE_EN(0));
> +
> +	sysport_writel(priv, INTC_SEL_RDMA_BUF_DONE, INTC(0) + INTC_MAPPING_0);
> +	sysport_writel(priv, 0, INTC(1) + INTC_MAPPING_1);
> +	sysport_writel(priv, INTC_SEL_CSB_DONE, INTC(1) + INTC_MAPPING_0);
> +	sysport_writel(priv, INTC_CSB_EN_ALL, INTC(1) + INTC_CSB_EN);
> +
> +	sysport_rmw(priv, TDMA_CONTROL, TDMA_SW_BRCM_TAG,
> +		    TDMA_TPD_16B_EN | TDMA_RING_CFG);
> +	sysport_rmw(priv, RXCHK_CONTROL, 0, RXCHK_MLT_EN);
> +
> +	wmb();	/* rings before DMA enable */
> +
> +	sysport_rmw(priv, RDMA_CONTROL, 0, RDMA_EN);
> +	ret = readl_poll_timeout(priv->base + RDMA_STATUS, val,
> +				 !(val & RDMA_DISABLED), 10, 10000);
> +	if (ret) {
> +		dev_err(priv->dev, "RDMA did not start: %08x\n", val);
> +		sysport_dma_stop(priv);
> +		return ret;
> +	}
> +
> +	sysport_rmw(priv, TDMA_CONTROL, 0, TDMA_EN);
> +	ret = readl_poll_timeout(priv->base + TDMA_STATUS, val,
> +				 !(val & TDMA_DISABLED), 10, 10000);
> +	if (ret) {
> +		dev_err(priv->dev, "TDMA did not start: %08x\n", val);
> +		sysport_dma_stop(priv);
> +		return ret;
> +	}
> +
> +	/*
> +	 * The doorbell is not cleared by the flush. If the ring is enabled
> +	 * before, HW fetches old descriptors and TX hangs.
> +	 */
> +	sysport_writel(priv, 0, TDMA_DESC_RING_PROD_CONS(0));
> +	sysport_writel(priv, TDMA_RING_EN, TDMA_DESC_RING_CONTROL(0));
> +
> +	/* vendor clock divider setting */
> +	sysport_rmw(priv, TOPCTRL_MISC_CNTL, MISC_CNTL_CLK_DIV,
> +		    FIELD_PREP(MISC_CNTL_CLK_DIV, MISC_CNTL_CLK_DIV_VENDOR));
> +	sysport_rmw(priv, TOPCTRL_PM_CNTL, 0,
> +		    PM_CNTL_EEE_EN | PM_CNTL_TX_PM_EN | PM_CNTL_RX_PM_EN);
> +
> +	/*
> +	 * RDMA_PINDEX[31:16] counts frames dropped because no buffer was
> +	 * available. It is not reset by the DMA flush, so use the current
> +	 * value as the baseline.
> +	 */
> +	priv->rx_missed = upper_16_bits(sysport_readl(priv, RDMA_PINDEX(0)));
> +
> +	return 0;
> +}
> +
> +static void sysport_mac_config(struct phylink_config *config, unsigned int mode,
> +			       const struct phylink_link_state *state)
> +{
> +}
> +
> +static void sysport_mac_link_down(struct phylink_config *config,
> +				  unsigned int mode, phy_interface_t interface)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(to_net_dev(config->dev));
> +	u32 cmd = umac_readl(priv, UMAC_CMD);
> +
> +	umac_writel(priv, cmd & ~(CMD_TX_EN | CMD_RX_EN), UMAC_CMD);
> +}
> +
> +static void sysport_mac_link_up(struct phylink_config *config,
> +				struct phy_device *phy, unsigned int mode,
> +				phy_interface_t interface, int speed, int duplex,
> +				bool tx_pause, bool rx_pause)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(to_net_dev(config->dev));
> +	u32 cmd = umac_readl(priv, UMAC_CMD);
> +
> +	cmd &= ~((CMD_SPEED_MASK << CMD_SPEED_SHIFT) | CMD_HD_EN |
> +		 CMD_RX_PAUSE_IGNORE | CMD_TX_PAUSE_IGNORE);
> +
> +	switch (speed) {
> +	case SPEED_1000:
> +		cmd |= CMD_SPEED_1000 << CMD_SPEED_SHIFT;
> +		break;
> +	case SPEED_100:
> +		cmd |= CMD_SPEED_100 << CMD_SPEED_SHIFT;
> +		break;
> +	default:
> +		cmd |= CMD_SPEED_10 << CMD_SPEED_SHIFT;
> +		break;
> +	}
> +	if (duplex == DUPLEX_HALF)
> +		cmd |= CMD_HD_EN;
> +	if (!rx_pause)
> +		cmd |= CMD_RX_PAUSE_IGNORE;
> +	if (!tx_pause)
> +		cmd |= CMD_TX_PAUSE_IGNORE;
> +
> +	umac_writel(priv, cmd | CMD_TX_EN | CMD_RX_EN, UMAC_CMD);
> +}
> +
> +static const struct phylink_mac_ops sysport_phylink_ops = {
> +	.mac_config	= sysport_mac_config,
> +	.mac_link_down	= sysport_mac_link_down,
> +	.mac_link_up	= sysport_mac_link_up,
> +};
> +
> +static void sysport_set_rx_mode(struct net_device *ndev);
> +
> +static int sysport_open(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +	int ret;
> +
> +	ret = sysport_alloc_rings(priv);
> +	if (ret)
> +		return ret;
> +
> +	ret = sysport_hw_init(priv);
> +	if (ret)
> +		goto err_rings;
> +
> +	ret = phylink_of_phy_connect(priv->phylink, priv->dev->of_node, 0);
> +	if (ret)
> +		goto err_dma;
> +
> +	ret = request_irq(priv->irq_rx, sysport_rx_isr, 0, "sysport-rx", priv);
> +	if (ret)
> +		goto err_phy;
> +	ret = request_irq(priv->irq_tx, sysport_tx_isr, 0, "sysport-tx", priv);
> +	if (ret)
> +		goto err_irq_rx;
> +
> +	napi_enable(&priv->rx_napi);
> +	napi_enable(&priv->tx_napi);
> +	intrl2_ack(priv, 0);
> +	intrl2_ack(priv, 1);
> +	intrl2_unmask(priv, 0);
> +	intrl2_unmask(priv, 1);
> +
> +	phylink_start(priv->phylink);
> +	sysport_set_rx_mode(ndev);
> +	netif_start_queue(ndev);
> +	return 0;
> +
> +err_irq_rx:
> +	free_irq(priv->irq_rx, priv);
> +err_phy:
> +	phylink_disconnect_phy(priv->phylink);
> +err_dma:
> +	sysport_dma_stop(priv);
> +err_rings:
> +	sysport_free_rings(priv);
> +	return ret;
> +}
> +
> +static int sysport_stop(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +	phylink_stop(priv->phylink);
> +	phylink_disconnect_phy(priv->phylink);
> +
> +	intrl2_mask(priv, 0);
> +	intrl2_mask(priv, 1);
> +	napi_disable(&priv->rx_napi);
> +	napi_disable(&priv->tx_napi);
> +	intrl2_mask(priv, 0);
> +	intrl2_mask(priv, 1);
> +	free_irq(priv->irq_rx, priv);
> +	free_irq(priv->irq_tx, priv);
> +
> +	/* a pause frame can stall TDMA, reset UniMAC before draining */
> +	sysport_umac_reset(priv);
> +	sysport_dma_stop(priv);
> +	sysport_free_rings(priv);
> +	return 0;
> +}
> +
> +static int sysport_change_mtu(struct net_device *ndev, int new_mtu)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	WRITE_ONCE(ndev->mtu, new_mtu);
> +	sysport_set_max_frame_len(priv, new_mtu);
> +	return 0;
> +}
> +
> +static int sysport_set_mac_address(struct net_device *ndev, void *p)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +	int ret;
> +
> +	ret = eth_mac_addr(ndev, p);
> +	if (ret)
> +		return ret;
> +	sysport_set_mac(priv, ndev->dev_addr);
> +	return 0;
> +}
> +
> +static int sysport_ioctl(struct net_device *ndev, struct ifreq *ifr, int cmd)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	return phylink_mii_ioctl(priv->phylink, ifr, cmd);
> +}
> +
> +static void sysport_set_rx_mode(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +	u32 cmd = umac_readl(priv, UMAC_CMD);
> +
> +	if (ndev->flags & IFF_PROMISC)
> +		cmd |= CMD_PROMISC;
> +	else
> +		cmd &= ~CMD_PROMISC;
> +
> +	umac_writel(priv, cmd, UMAC_CMD);
> +}
> +
> +static void sysport_get_stats64(struct net_device *ndev,
> +				struct rtnl_link_stats64 *stats)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +	unsigned int start;
> +
> +	do {
> +		start = u64_stats_fetch_begin(&priv->rx_stats_sync);
> +		stats->rx_packets = priv->rx_packets;
> +		stats->rx_bytes = priv->rx_bytes;
> +		stats->rx_errors = priv->rx_errors;
> +		stats->rx_dropped = priv->rx_dropped;
> +		stats->rx_missed_errors = priv->rx_missed_errors;
> +		stats->rx_length_errors = priv->rx_length_errors;
> +	} while (u64_stats_fetch_retry(&priv->rx_stats_sync, start));
> +
> +	do {
> +		start = u64_stats_fetch_begin(&priv->tx_stats_sync);
> +		stats->tx_packets = priv->tx_packets;
> +		stats->tx_bytes = priv->tx_bytes;
> +	} while (u64_stats_fetch_retry(&priv->tx_stats_sync, start));
> +
> +	do {
> +		start = u64_stats_fetch_begin(&priv->tx_drop_stats_sync);
> +		stats->tx_dropped = priv->tx_dropped;
> +	} while (u64_stats_fetch_retry(&priv->tx_drop_stats_sync, start));
> +}
> +
> +static const struct net_device_ops sysport_netdev_ops = {
> +	.ndo_open		= sysport_open,
> +	.ndo_stop		= sysport_stop,
> +	.ndo_start_xmit		= sysport_xmit,
> +	.ndo_set_mac_address	= sysport_set_mac_address,
> +	.ndo_change_mtu		= sysport_change_mtu,
> +	.ndo_set_rx_mode	= sysport_set_rx_mode,
> +	.ndo_get_stats64	= sysport_get_stats64,
> +	.ndo_validate_addr	= eth_validate_addr,
> +	.ndo_eth_ioctl		= sysport_ioctl,
> +};
> +
> +static int sysport_get_link_ksettings(struct net_device *ndev,
> +				      struct ethtool_link_ksettings *cmd)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	return phylink_ethtool_ksettings_get(priv->phylink, cmd);
> +}
> +
> +static int sysport_set_link_ksettings(struct net_device *ndev,
> +				      const struct ethtool_link_ksettings *cmd)
> +{
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	return phylink_ethtool_ksettings_set(priv->phylink, cmd);
> +}
> +
> +static const struct ethtool_ops sysport_ethtool_ops = {
> +	.get_link		= ethtool_op_get_link,
> +	.get_link_ksettings	= sysport_get_link_ksettings,
> +	.set_link_ksettings	= sysport_set_link_ksettings,
> +};
> +
> +static int bcmbca_sysport_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct bcmbca_sysport *priv;
> +	struct net_device *ndev;
> +	phy_interface_t mode;
> +	int ret;
> +
> +	ndev = devm_alloc_etherdev(dev, sizeof(*priv));
> +	if (!ndev)
> +		return -ENOMEM;
> +	SET_NETDEV_DEV(ndev, dev);
> +	platform_set_drvdata(pdev, ndev);
> +
> +	priv = netdev_priv(ndev);
> +	priv->ndev = ndev;
> +	priv->dev = dev;
> +	u64_stats_init(&priv->rx_stats_sync);
> +	u64_stats_init(&priv->tx_stats_sync);
> +	u64_stats_init(&priv->tx_drop_stats_sync);
> +
> +	priv->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(priv->base))
> +		return PTR_ERR(priv->base);
> +
> +	priv->irq_rx = platform_get_irq_byname(pdev, "intrl2-0");
> +	if (priv->irq_rx < 0)
> +		return priv->irq_rx;
> +	priv->irq_tx = platform_get_irq_byname(pdev, "intrl2-1");
> +	if (priv->irq_tx < 0)
> +		return priv->irq_tx;
> +
> +	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
> +	if (ret)
> +		return ret;
> +
> +	ret = of_get_ethdev_address(dev->of_node, ndev);
> +	if (ret == -EPROBE_DEFER)
> +		return ret;
> +	if (ret)
> +		eth_hw_addr_random(ndev);
> +
> +	ret = of_get_phy_mode(dev->of_node, &mode);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "missing phy-mode\n");
> +
> +	priv->phylink_config.dev = &ndev->dev;
> +	priv->phylink_config.type = PHYLINK_NETDEV;
> +	priv->phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
> +						MAC_10 | MAC_100 | MAC_1000FD;
> +	__set_bit(mode, priv->phylink_config.supported_interfaces);
> +
> +	priv->phylink = phylink_create(&priv->phylink_config,
> +				       of_fwnode_handle(dev->of_node), mode,
> +				       &sysport_phylink_ops);
> +	if (IS_ERR(priv->phylink))
> +		return PTR_ERR(priv->phylink);
> +
> +	ndev->netdev_ops = &sysport_netdev_ops;
> +	ndev->ethtool_ops = &sysport_ethtool_ops;
> +	netif_napi_add_weight(ndev, &priv->rx_napi, sysport_rx_poll, NAPI_WEIGHT);
> +	netif_napi_add_tx(ndev, &priv->tx_napi, sysport_tx_poll);
> +
> +	ret = register_netdev(ndev);
> +	if (ret) {
> +		phylink_destroy(priv->phylink);
> +		return ret;
> +	}
> +
> +	netdev_info(ndev, "BCMBCA SYSTEMPORT rev %u at %pa, irq %d/%d\n",
> +		    sysport_readl(priv, TOPCTRL_REV_CNTL) & REV_MASK,
> +		    &pdev->resource[0].start, priv->irq_rx, priv->irq_tx);
> +	return 0;
> +}
> +
> +static void bcmbca_sysport_remove(struct platform_device *pdev)
> +{
> +	struct net_device *ndev = platform_get_drvdata(pdev);
> +	struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +	unregister_netdev(ndev);
> +	phylink_destroy(priv->phylink);
> +}
> +
> +static const struct of_device_id bcmbca_sysport_of_match[] = {
> +	{ .compatible = "brcm,bcm47622-systemport" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, bcmbca_sysport_of_match);
> +
> +static struct platform_driver bcmbca_sysport_driver = {
> +	.probe	= bcmbca_sysport_probe,
> +	.remove	= bcmbca_sysport_remove,
> +	.driver	= {
> +		.name		= "bcmbca-sysport",
> +		.of_match_table	= bcmbca_sysport_of_match,
> +	},
> +};
> +module_platform_driver(bcmbca_sysport_driver);
> +
> +MODULE_DESCRIPTION("Broadcom BCMBCA SYSTEMPORT Ethernet driver");
> +MODULE_LICENSE("GPL");

[Severity: High]
Can this stall the TX queue for good?

netif_txq_maybe_stop() at the end of sysport_xmit() and
netif_txq_completed_wake() in sysport_tx_poll() are lockless.
include/net/netdev_queues.h notes that they do not rule out a spurious
wake while the ring is still full. So sysport_xmit() can be entered
with avail == 0. This path then stops the queue without the barrier
and recheck that netif_txq_try_stop() provides.

One possible interleaving:

  CPU0 sysport_xmit()              CPU1 sysport_tx_poll()
  avail from READ_ONCE(tx_cons)
    (avail == 0)
                                   reclaims every in-flight slot
                                   netif_txq_completed_wake()
                                     (queue not stopped, no wake)
                                   napi_complete_done(), unmask
  netif_tx_stop_queue(txq)
  return NETDEV_TX_BUSY

The ring is now empty, so no further CSB update or INTRL2[1] interrupt
will arrive to wake the queue. The skb is requeued in the qdisc, which
does not run again until the queue is woken.

sysport_netdev_ops has no ndo_tx_timeout, so the TX watchdog is never
armed either. TX would stay wedged until ifdown/ifup.

Would it work to call netif_txq_try_stop() here instead, with
TX_RING_SIZE / 2 as the start threshold? The descriptor count would
need to be passed as the full expression rather than the cached avail,
so that the recheck after the barrier re-reads tx_cons. sysport_xmit()
would then return NETDEV_TX_BUSY only when the queue stays stopped.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206193516.136771-1-wafgo01%40gmail.com
