Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294723;
	b=MqRPVRRNjk3uO8Haz76C/frHhiAzhoCEsKTg4mDNONPIS0RNbjA1QTHmD/aIKsjIUtYr
	 z0evU9aPD3kr2C0pb3LIlQxn5hVOFkNLjw1SV7XZZa7nnaaFawRxi9j/5fAU3MlBlFaru
	 X4lPIlvyeQJsRxr8qkZPjpmxt7UUFwzMhvZpGyeE1ReAu2KE8Wm/fcK9+l9tf1vq9l7fR
	 yfs2EizkVFMShCxgGqAcXZ5hCNo9uHkRR3qP/elM+ib4biO1G7Qb79hyep4aL1FymuLG1
	 Bdb00nr9ul7TDRit3DqLknBijIlkRG/9QYdoEgDgy17tWV4GevsuPsZILmmHB0G1LEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294723;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iqIOrMnstDaF3AMkG3TUVLo5ydKePuEQJ4uvakaCQNo=;
	b=YViNyczZrhH4Bgn9u2YUrLGv0twUYaBKPCJwweipxYTv+9qDarm/Sjo4OIgn8KMS9afx
	 4ZsKyelTg4Sev7rFCduZ9C2T56QE2MMukjQA5sELC8LRiI6pMqiyGGjUSutoJJwOQ2d8E
	 RXYLqsWJB/r2AN5NxFQKUJDkr7cGes8tCspx8OizhYf3Baw6q+35wIhdw/avCfjRGaTfa
	 ymgc7pi38HzkhqBqJjwEBh9ZbLEGscP6BteiIFVRYYbtwQbru4uTCvVIkm9wQwtAPsk+D
	 ztJ9YBn5N5Zm37BehFGPTDvumFk0cEMjV2RQ2oD0kb9yKrPTQB7JQHkv23TP7/P2e1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbqiwTEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A330D606A32F;
	Tue, 15 Dec 2026 00:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbqiwTEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277E91F0156C;
	Tue, 15 Dec 2026 00:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294723;
	bh=iqIOrMnstDaF3AMkG3TUVLo5ydKePuEQJ4uvakaCQNo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AbqiwTEwoG5R1pKCxbzdOoix1tXzJQReu78+p2BYc7k4coqQ6qo7QS9PSINJ+eQue
	 /wBp2LkS7nrIbL6k6tZSGoVpGOUztzrs7o7u/L9awpBm6TQBDFI2waWs2AvSOG27GK
	 2XMb/fLJe+IGcQflQVu2CuRhlBvCwt+D3MGfYS/TSlF9Z7HsOr/b7tMVIvpEwJgdAn
	 0sKfL8G3z9vlIs0hXUHjIBNKHBSlLIuTagB3Osy0eHqdWU01qFhYTNFwtkqUkGhFkw
	 oHzYWYqzV92lu+m0GO9mvzzTinzhaANpC1NihHyzq6WH3MOD0jqwSwFxN0mQMj13qS
	 ACNXpiAy/YzPA==
Subject: Re: [PATCH net-next v2 4/5] net: ethernet: add HPE GXP UMAC driver
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Tue, 15 Dec 2026 00:32:01 +0000
Message-ID: <179729472168.3136.9437862310168959853@kernel.org>
In-Reply-To: <20261210-umac-v2-4-a046cb62323c@9elements.com>
References: <20261210-umac-v2-4-a046cb62323c@9elements.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] VLAN-tagged NC-SI frames reach the NC-SI stack non-linear, so
  the stack reads past the skb's data.
- [Medium] net: hpe: missing TX doorbell write on drop paths in
  umac_start_xmit()
- [Medium] net: hpe: missing memory barriers on lockless TX ring indices
- [Medium] net: hpe: raw netif_stop_queue() on full TX ring in
  umac_start_xmit()
- [Low] `config GXP_UMAC` has an unconditional `depends on NET_NCSI`.
- [Low] The cfg_lock comment in struct umac_priv says it protects
  UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc, mc_hash…
- [Low] umac_stop() cancels tx_timeout_task with cancel_work(), which
  does not wait.
- [Low] On every link-up, umac_pcs_link_up() writes speed/duplex (and
  clears ANENABLE) into the internal SGMII PCS's BMCR in the same write…
- [Low] Not confirmed, kept only for the validation policy.
- [Low] Not confirmed, kept only for the validation policy.

--

net: ethernet: add HPE GXP UMAC driver

This commit adds an Ethernet MAC driver for the two UMAC instances in the
HPE GXP BMC SoC. It supports SGMII through an internal PHY modelled as a
phylink PCS, NC-SI sideband management, NAPI with a page_pool based RX
ring, multicast hash filtering and standard ethtool operations.

> diff --git a/drivers/net/ethernet/hpe/Kconfig b/drivers/net/ethernet/hpe/Kconfig
> new file mode 100644
> index 0000000000000..6375f03736441
> --- /dev/null
> +++ b/drivers/net/ethernet/hpe/Kconfig
> @@ -0,0 +1,37 @@

[Severity: Low]
At this commit, no MAINTAINERS entry covers drivers/net/ethernet/hpe/ or
hpe,gxp-umac.yaml.

The last patch in the series, "MAINTAINERS: Add HPE GXP UMAC entry", adds
an "HPE GXP UMAC DRIVER" section that covers both. So this is fixed later
in the series.

[ ... ]

> +config GXP_UMAC
> +	tristate "HPE GXP UMAC support"
> +	depends on ARCH_HPE || COMPILE_TEST
> +	depends on NET_NCSI

[Severity: Low]
Is the hard dependency on NET_NCSI needed? The binding makes use-ncsi
optional and describes a full SGMII/phylink mode. The driver only calls
the NC-SI API when umac->use_ncsi is set.

include/net/ncsi.h already has stubs for !CONFIG_NET_NCSI:
ncsi_register_dev() returns NULL and ncsi_start_dev() returns -ENOTTY.
So the driver would build without NET_NCSI.

As written, a board that only uses the external PHY UMAC still has to
build in the NC-SI stack. NET_NCSI is bool and depends on INET.

Could this dependency be dropped and use-ncsi rejected at probe when
!IS_ENABLED(CONFIG_NET_NCSI)? Turning it into an imply would also work.

> +	depends on HAS_IOMEM

[ ... ]

> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/hpe/gxp_umac.c
> new file mode 100644
> index 0000000000000..d5354f80aab4d
> --- /dev/null
> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
> @@ -0,0 +1,1403 @@

[ ... ]

> +	/*
> +	 * For UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc,
> +	 * mc_hash, UMAC_MC_ADDR_FILT_{LO,HI}, and the TX recovery sequence.
> +	 */
> +	struct mutex cfg_lock;

[Severity: Low]
This isn't a bug, but the comment says cfg_lock covers
UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc, mc_hash and
the MC filter registers.

umac_open() reads umac->link and calls umac_init_hw() and
umac_set_link() without taking it:

    err = umac_init_hw(ndev);
    if (!err && umac->link)
        err = umac_set_link(umac);

umac_stop() also calls umac_channel_disable() without it.

These paths are already serialized by rtnl. That covers ndo_open,
ndo_stop and the async rx mode work. The phylink mac_link_up and
mac_link_down callbacks only run between phylink_start() and
phylink_stop().

Could the comment describe what actually serializes these paths, so it
doesn't mislead later changes?

[ ... ]

> +static int umac_drop_tx(struct umac_priv *umac)
> +{
> +	int ret;
> +
> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
> +

[ ... ]

> +	mutex_lock(&umac->reset_lock);
> +	ret = reset_control_assert(umac->rst);
> +	if (!ret) {
> +		usleep_range(10000, 20000);
> +		ret = reset_control_deassert(umac->rst);
> +	}
> +	mutex_unlock(&umac->reset_lock);
> +
> +	if (ret)
> +		netdev_err(umac->ndev, "MAC reset failed: %d\n", ret);
> +
> +	umac_free_tx_skbs(umac);

[Severity: Low]
If the reset fails here, umac_free_tx_skbs() still unmaps and frees the
TX skbs, and umac_stop() then calls umac_destroy_page_pool(). The
descriptors may still be HW_OWN at that point, and the umac_wait_idle()
result above is ignored. Could the DMA engine still be using those
buffers in that case?

In practice this branch doesn't look reachable. The series uses the
reset-simple provider ("hpe,gxp-reset"), and its reset_simple_update()
always returns 0. The other failure paths in the reset core don't apply
to an exclusive control from
devm_reset_control_get_exclusive_deasserted(). A successful reset stops
the DMA engine before anything is freed.

[ ... ]

> +		skb = napi_alloc_skb(&umac->napi, ETH_HLEN);
> +		if (unlikely(!skb))
> +			goto drop;
> +

[ ... ]

> +		page_pool_dma_sync_for_cpu(umac->page_pool, page, offset, len);
> +		skb_add_rx_frag(skb, 0, page, offset, len, UMAC_RX_BUF_SIZE);
> +		skb_mark_for_recycle(skb);
> +		__pskb_pull_tail(skb, ETH_HLEN);
> +
> +		skb->protocol = eth_type_trans(skb, ndev);
> +		if (unlikely(skb->protocol == htons(ETH_P_NCSI) &&
> +			     skb_linearize(skb))) {
> +			dev_kfree_skb_any(skb);
> +			DEV_STATS_INC(ndev, rx_dropped);
> +			goto next;
> +		}

[Severity: High]
Can VLAN-tagged NC-SI frames reach the NC-SI stack non-linear here?

The skb head holds only ETH_HLEN bytes, and the rest of the frame stays
in the page_pool fragment. skb_linearize() is only called when the outer
ethertype is ETH_P_NCSI.

Take a frame with an outer 802.1Q/802.1ad tag (including a priority tag
with VID 0) and inner ethertype 0x88F8. Its skb->protocol is ETH_P_8021Q
or ETH_P_8021AD, so it isn't linearized. It then takes this path:

umac_rx()
  napi_gro_receive()
    __netif_receive_skb_core()
      skb_vlan_untag()
        pskb_may_pull(skb, VLAN_HLEN)
        skb_pull_rcsum(skb, VLAN_HLEN)
        vlan_set_encap_proto(skb, vhdr)   /* protocol = ETH_P_NCSI */
      ncsi_rcv_rsp()                      /* via ptype_specific */

Once the VLAN header is pulled, the linear area is empty.
ncsi_rcv_rsp() in net/ncsi/ncsi-rsp.c reads the header straight from it:

    hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
    if (hdr->type == NCSI_PKT_AEN)
        return ncsi_aen_handler(ndp, skb);

Wouldn't hdr->type and hdr->id then come from stale tailroom in the
small head buffer rather than from the frame?

ncsi_aen_handler() and ncsi_validate_rsp_pkt() then read the checksum at
ALIGN(payload, 4) past the header. For GP/OEM/PLDM/GMCMA responses,
payload is ntohs(hdr->length), which can be up to 64 KiB. Could that
read far past the head allocation in softirq context?

NETIF_F_VLAN_CHALLENGED only affects TX and VLAN device creation. It
doesn't stop RX untagging.

The missing pskb_may_pull() in the NC-SI core predates this patch. It's
this driver's fragment-based RX that hands it non-linear skbs. Whether
the host NIC passes tagged frames to the BMC depends on its VLAN filter
mode.

Would it make sense to linearize (or copybreak into a linear skb) every
frame when use_ncsi is set? Checking the inner ethertype as well would
also cover this case.

[ ... ]

> +	if (mdiodev_modify(mdio, MII_BMCR,
> +			   BMCR_ANENABLE | BMCR_SPEED1000 | BMCR_SPEED100 |
> +				   BMCR_FULLDPLX,
> +			   bmcr | BMCR_RESET) < 0)
> +		return;

[Severity: Low]
This sets the speed/duplex bits and clears BMCR_ANENABLE in the same
BMCR write that sets BMCR_RESET.

Under Clause 22 semantics, a reset returns the control registers to
their defaults. That would discard the speed/duplex just written. It
would also undo the MII_ADVERTISE/ANENABLE setup that
phylink_mii_c22_pcs_config() does in umac_pcs_config().

Does the GXP internal SGMII PHY latch the bits written together with
BMCR_RESET? If not, could 10/100 links end up with a MAC/PCS rate
mismatch that only 1G testing would not catch?

The reset on every link-up also retrains the SGMII link just as
mac_link_up enables the MAC. If the reset poll times out, the error is
only logged.

[ ... ]

> +static int umac_stop(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	netif_tx_disable(ndev);
> +
> +	if (umac->use_ncsi) {
> +		ncsi_stop_dev(umac->ncsidev);
> +		netif_carrier_off(ndev);
> +	} else {
> +		phylink_stop(umac->phylink);
> +		phylink_disconnect_phy(umac->phylink);
> +	}
> +
> +	cancel_work(&umac->tx_timeout_task);

[Severity: Low]
cancel_work() doesn't wait for a worker that is already running.

Suppose umac_tx_timeout_task() is blocked in rtnl_lock() at this point.
Can umac_stop() finish and drop rtnl, and then a following ndo_open take
rtnl before the worker does?

When the worker finally gets rtnl, its only check is:

    if (!netif_running(ndev) || !netif_device_present(ndev))
        goto unlock;

That check passes for the newly opened device. The worker would then run
the full recovery on a healthy interface:

  - napi_disable() and netif_tx_disable()
  - the reset in umac_drop_tx(), which frees queued TX skbs
  - umac_init_ring_descriptors(), umac_init_hw() and umac_set_link()

Is there a way for the worker to tell that its timeout belongs to an
earlier session?

[ ... ]

> @@ -0,0 +1,1403 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * HPE GXP UMAC Ethernet driver
> + *
> + * Copyright (C) 2019 Hewlett Packard Enterprise Development LP.
> + * Copyright (C) 2026 9elements GmbH
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/crc32.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/err.h>
> +#include <linux/etherdevice.h>
> +#include <linux/ethtool.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/mdio.h>
> +#include <linux/mii.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/netdevice.h>
> +#include <linux/of.h>
> +#include <linux/of_mdio.h>
> +#include <linux/of_net.h>
> +#include <linux/phy.h>
> +#include <linux/phylink.h>
> +#include <linux/platform_device.h>
> +#include <linux/reset.h>
> +#include <linux/rtnetlink.h>
> +#include <linux/spinlock.h>
> +#include <linux/workqueue.h>
> +#include <net/ncsi.h>
> +#include <net/netdev_queues.h>
> +#include <net/page_pool/helpers.h>
> +
> +#include "gxp_umac.h"
> +
> +#define DRV_NAME "gxp-umac"
> +
> +struct umac_priv {
> +	struct platform_device *pdev;
> +	void __iomem *base;
> +
> +	struct phylink_config phylink_config;
> +	struct phylink *phylink;
> +	phy_interface_t phy_mode;
> +
> +	struct mdio_device *pcs_phy;
> +	struct phylink_pcs pcs;
> +
> +	struct umac_tx_descs *tx_descs;
> +	struct umac_rx_descs *rx_descs;
> +	dma_addr_t tx_descs_dma_addr;
> +	dma_addr_t rx_descs_dma_addr;
> +
> +	unsigned int rx_offset[UMAC_MAX_RX_DESC_ENTRIES];
> +	struct page *rx_page[UMAC_MAX_RX_DESC_ENTRIES];
> +	struct page_pool *page_pool;
> +
> +	struct sk_buff *tx_skb[UMAC_MAX_TX_DESC_ENTRIES];
> +	dma_addr_t tx_dma[UMAC_MAX_TX_DESC_ENTRIES];
> +
> +	/* For UMAC_INTERRUPT */
> +	spinlock_t lock;
> +
> +	/*
> +	 * For UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc,
> +	 * mc_hash, UMAC_MC_ADDR_FILT_{LO,HI}, and the TX recovery sequence.
> +	 */
> +	struct mutex cfg_lock;
> +
> +	/* For MAC reset, also serializes MDIO R/W. */
> +	struct mutex reset_lock;
> +
> +	int duplex;
> +	int speed;
> +	bool link;
> +
> +	bool promisc;
> +
> +	struct reset_control *rst;
> +	u32 mc_hash[2];
> +
> +	struct work_struct tx_timeout_task;
> +	unsigned int tx_done;
> +	unsigned int tx_cur;
> +	unsigned int rx_cur;
> +
> +	struct napi_struct napi;
> +	struct net_device *ndev;
> +
> +	struct ncsi_dev *ncsidev;
> +	bool use_ncsi;
> +
> +	struct mii_bus *mii_bus;
> +};
> +
> +static int umac_ioctl(struct net_device *ndev, struct ifreq *ifr, int cmd)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	if (!netif_running(ndev))
> +		return -EINVAL;
> +
> +	if (umac->use_ncsi)
> +		return -EOPNOTSUPP;
> +
> +	return phylink_mii_ioctl(umac->phylink, ifr, cmd);
> +}
> +
> +static void umac_set_mac_address(struct net_device *ndev, const u8 *addr)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	unsigned int value;
> +
> +	value = addr[0] << 8 | addr[1];
> +	writel(value, umac->base + UMAC_MAC_ADDR_HI);
> +	value = addr[2] << 8 | addr[3];
> +	writel(value, umac->base + UMAC_MAC_ADDR_MID);
> +	value = addr[4] << 8 | addr[5];
> +	writel(value, umac->base + UMAC_MAC_ADDR_LO);
> +}
> +
> +static int umac_eth_mac_addr(struct net_device *ndev, void *p)
> +{
> +	int ret;
> +
> +	ret = eth_mac_addr(ndev, p);
> +	if (ret)
> +		return ret;
> +
> +	umac_set_mac_address(ndev, ndev->dev_addr);
> +	return 0;
> +}
> +
> +static void umac_channel_enable(struct umac_priv *umac)
> +{
> +	unsigned int value;
> +
> +	value = readl(umac->base + UMAC_CONFIG_STATUS);
> +	value |= UMAC_CFG_TXEN | UMAC_CFG_RXEN;
> +	writel(value, umac->base + UMAC_CONFIG_STATUS);
> +
> +	writel(0, umac->base + UMAC_RING_PROMPT);
> +}
> +
> +static void umac_channel_disable(struct umac_priv *umac)
> +{
> +	writel(0, umac->base + UMAC_CONFIG_STATUS);
> +	readl(umac->base + UMAC_CONFIG_STATUS);
> +}
> +
> +static int umac_mdio_op(struct umac_priv *umac, int addr, int regnum, u32 dir)
> +{
> +	u32 val;
> +
> +	val = readl(umac->base + UMAC_MDIO_MII);
> +	val &= ~(UMAC_MDIO_PHY_ADDR | UMAC_MDIO_REG_ADDR | UMAC_MDIO_MRNW);
> +	val |= FIELD_PREP(UMAC_MDIO_PHY_ADDR, addr) |
> +	       FIELD_PREP(UMAC_MDIO_REG_ADDR, regnum) | dir;
> +	writel(val, umac->base + UMAC_MDIO_MII);
> +	writel(val | UMAC_MDIO_MOWNER, umac->base + UMAC_MDIO_MII);
> +
> +	return readl_poll_timeout(umac->base + UMAC_MDIO_MII, val,
> +				  !(val & UMAC_MDIO_MOWNER), UMAC_SLEEP_US,
> +				  UMAC_TIMEOUT_US);
> +}
> +
> +static int umac_mdio_read(struct mii_bus *bus, int addr, int regnum)
> +{
> +	struct umac_priv *umac = bus->priv;
> +	int ret;
> +
> +	mutex_lock(&umac->reset_lock);
> +	ret = umac_mdio_op(umac, addr, regnum, UMAC_MDIO_MRNW);
> +	if (!ret)
> +		ret = readl(umac->base + UMAC_MDIO_DATA) & UMAC_MDIO_DATA_MASK;
> +	mutex_unlock(&umac->reset_lock);
> +
> +	return ret;
> +}
> +
> +static int umac_mdio_write(struct mii_bus *bus, int addr, int regnum, u16 val)
> +{
> +	struct umac_priv *umac = bus->priv;
> +	int ret;
> +
> +	mutex_lock(&umac->reset_lock);
> +	writel(val, umac->base + UMAC_MDIO_DATA);
> +	ret = umac_mdio_op(umac, addr, regnum, 0);
> +	mutex_unlock(&umac->reset_lock);
> +
> +	return ret;
> +}
> +
> +static int umac_wait_idle(struct umac_priv *umac, u32 mask)
> +{
> +	u32 status;
> +
> +	return readl_poll_timeout(umac->base + UMAC_CONFIG_STATUS2, status,
> +				  (status & mask) == mask, UMAC_SLEEP_US,
> +				  UMAC_TIMEOUT_US);
> +}
> +
> +static int umac_alloc_rings(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	struct platform_device *pdev = umac->pdev;
> +	int err;
> +
> +	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
> +	if (err) {
> +		dev_err(&pdev->dev, "No suitable DMA available\n");
> +		return err;
> +	}
> +
> +	umac->tx_descs =
> +		dmam_alloc_coherent(&pdev->dev, sizeof(*umac->tx_descs),
> +				    &umac->tx_descs_dma_addr, GFP_KERNEL);
> +	if (!umac->tx_descs)
> +		return -ENOMEM;
> +
> +	umac->rx_descs =
> +		dmam_alloc_coherent(&pdev->dev, sizeof(*umac->rx_descs),
> +				    &umac->rx_descs_dma_addr, GFP_KERNEL);
> +	if (!umac->rx_descs)
> +		return -ENOMEM;
> +
> +	return 0;
> +}
> +
> +static int umac_create_page_pool(struct umac_priv *umac)
> +{
> +	struct page_pool_params pp = {
> +		.order = 0,
> +		.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV,
> +		.pool_size = UMAC_MAX_RX_DESC_ENTRIES,
> +		.nid = NUMA_NO_NODE,
> +		.dev = &umac->pdev->dev,
> +		.napi = &umac->napi,
> +		.netdev = umac->ndev,
> +		.dma_dir = DMA_FROM_DEVICE,
> +		.offset = 0,
> +		.max_len = PAGE_SIZE,
> +	};
> +	struct page_pool *pool;
> +
> +	pool = page_pool_create(&pp);
> +	if (IS_ERR(pool))
> +		return PTR_ERR(pool);
> +
> +	umac->page_pool = pool;
> +	return 0;
> +}
> +
> +static void umac_rx_arm(struct umac_priv *umac, unsigned int i)
> +{
> +	struct umac_rx_desc_entry *prxdesc = &umac->rx_descs->entrylist[i];
> +
> +	prxdesc->dmaaddress =
> +		cpu_to_le32(page_pool_get_dma_addr(umac->rx_page[i])
> +			+ umac->rx_offset[i]);
> +	prxdesc->count = cpu_to_le16(UMAC_MAX_RX_FRAME_SIZE);
> +	dma_wmb();
> +	WRITE_ONCE(prxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +}
> +
> +static int umac_rx_refill(struct umac_priv *umac, unsigned int i)
> +{
> +	unsigned int offset;
> +	struct page *page;
> +
> +	page = page_pool_dev_alloc_frag(umac->page_pool, &offset,
> +					UMAC_RX_BUF_SIZE);
> +	if (!page)
> +		return -ENOMEM;
> +
> +	umac->rx_page[i] = page;
> +	umac->rx_offset[i] = offset + NET_IP_ALIGN;
> +	umac_rx_arm(umac, i);
> +
> +	return 0;
> +}
> +
> +static void umac_free_rx_pages(struct umac_priv *umac)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < UMAC_MAX_RX_DESC_ENTRIES; i++) {
> +		if (!umac->rx_page[i])
> +			continue;
> +
> +		page_pool_put_full_page(umac->page_pool, umac->rx_page[i],
> +					false);
> +
> +		umac->rx_page[i] = NULL;
> +	}
> +}
> +
> +static void umac_destroy_page_pool(struct umac_priv *umac)
> +{
> +	umac_free_rx_pages(umac);
> +	page_pool_destroy(umac->page_pool);
> +	umac->page_pool = NULL;
> +}
> +
> +static int umac_alloc_rx_pages(struct umac_priv *umac)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < UMAC_MAX_RX_DESC_ENTRIES; i++) {
> +		if (umac_rx_refill(umac, i)) {
> +			umac_free_rx_pages(umac);
> +			return -ENOMEM;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static void umac_free_tx_skbs(struct umac_priv *umac)
> +{
> +	struct device *dev = &umac->pdev->dev;
> +	unsigned int i;
> +
> +	for (i = 0; i < UMAC_MAX_TX_DESC_ENTRIES; i++) {
> +		if (!umac->tx_skb[i])
> +			continue;
> +
> +		dma_unmap_single(dev, umac->tx_dma[i], umac->tx_skb[i]->len,
> +				 DMA_TO_DEVICE);
> +		dev_kfree_skb_any(umac->tx_skb[i]);
> +		umac->tx_skb[i] = NULL;
> +	}
> +
> +	WRITE_ONCE(umac->tx_done, umac->tx_cur);
> +	netdev_reset_queue(umac->ndev);
> +}
> +
> +static int umac_drop_tx(struct umac_priv *umac)
> +{
> +	int ret;
> +
> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
> +
> +	/*
> +	 * With MAC stopped under load, and rings are re-initialised
> +	 * afterwards, the first frame after re-enabling may be lost.
> +	 * Thus reset on every path that drops the rings.
> +	 */
> +	mutex_lock(&umac->reset_lock);
> +	ret = reset_control_assert(umac->rst);
> +	if (!ret) {
> +		usleep_range(10000, 20000);
> +		ret = reset_control_deassert(umac->rst);
> +	}
> +	mutex_unlock(&umac->reset_lock);
> +
> +	if (ret)
> +		netdev_err(umac->ndev, "MAC reset failed: %d\n", ret);
> +
> +	umac_free_tx_skbs(umac);
> +
> +	return ret;
> +}
> +
> +static void umac_init_ring_descriptors(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	unsigned int i;
> +
> +	memset(umac->tx_descs, 0, sizeof(*umac->tx_descs));
> +
> +	for (i = 0; i < UMAC_MAX_RX_DESC_ENTRIES; i++)
> +		umac_rx_arm(umac, i);
> +
> +	umac->tx_cur = 0;
> +	umac->tx_done = 0;
> +	umac->rx_cur = 0;
> +}
> +
> +static int umac_init_hw(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	unsigned long flags;
> +	unsigned int value;
> +	int err;
> +
> +	umac_channel_disable(umac);
> +	err = umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
> +	if (err) {
> +		netdev_err(ndev, "MAC failed to stop\n");
> +		return err;
> +	}
> +
> +	writel(0, umac->base + UMAC_RING_PTR);
> +	writel(0, umac->base + UMAC_CLEAR_STATUS);
> +	writel(0, umac->base + UMAC_CKSUM_CONFIG);
> +
> +	value = FIELD_PREP(UMAC_TX_RING_SIZE_MASK,
> +			   UMAC_RING_SIZE_VAL(UMAC_MAX_TX_DESC_ENTRIES)) |
> +		FIELD_PREP(UMAC_RX_RING_SIZE_MASK,
> +			   UMAC_RING_SIZE_VAL(UMAC_MAX_RX_DESC_ENTRIES));
> +	writel(value, umac->base + UMAC_RING_SIZE);
> +
> +	writel(umac->rx_descs_dma_addr, umac->base + UMAC_RX_RING_ADDR);
> +	writel(umac->tx_descs_dma_addr, umac->base + UMAC_TX_RING_ADDR);
> +
> +	writel(UMAC_DMA_CFG_BURST_SIZE, umac->base + UMAC_DMA_CONFIG);
> +
> +	spin_lock_irqsave(&umac->lock, flags);
> +	writel(UMAC_RX_INT | UMAC_TX_INT, umac->base + UMAC_INTERRUPT);
> +	spin_unlock_irqrestore(&umac->lock, flags);
> +
> +	umac_set_mac_address(ndev, ndev->dev_addr);
> +	writel(umac->mc_hash[0], umac->base + UMAC_MC_ADDR_FILT_LO);
> +	writel(umac->mc_hash[1], umac->base + UMAC_MC_ADDR_FILT_HI);
> +
> +	return 0;
> +}
> +
> +static unsigned int umac_tx_avail(struct umac_priv *umac)
> +{
> +	return UMAC_MAX_TX_DESC_ENTRIES -
> +	       (READ_ONCE(umac->tx_cur) - READ_ONCE(umac->tx_done));
> +}
> +
> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{
> +	struct netdev_queue *txq = netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	struct device *dev = &umac->pdev->dev;
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int cur = umac->tx_cur;
> +	unsigned int idx;
> +	dma_addr_t dma;
> +
> +	if (unlikely(cur - READ_ONCE(umac->tx_done) >=
> +		     UMAC_MAX_TX_DESC_ENTRIES)) {
> +		netif_stop_queue(ndev);
> +		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	if (skb_put_padto(skb, ETH_ZLEN)) {
> +		DEV_STATS_INC(ndev, tx_dropped);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	if (unlikely(skb->len > UMAC_MAX_FRAME_SIZE)) {
> +		dev_err_ratelimited(dev, "send data %u bytes > %u\n", skb->len,
> +				    UMAC_MAX_FRAME_SIZE);
> +		DEV_STATS_INC(ndev, tx_dropped);
> +		dev_kfree_skb_any(skb);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	dma = dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (unlikely(dma_mapping_error(dev, dma))) {
> +		DEV_STATS_INC(ndev, tx_dropped);
> +		dev_kfree_skb_any(skb);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	idx = cur % UMAC_MAX_TX_DESC_ENTRIES;
> +	umac->tx_skb[idx] = skb;
> +	umac->tx_dma[idx] = dma;
> +
> +	ptxdesc = &umac->tx_descs->entrylist[idx];
> +	ptxdesc->dmaaddress = cpu_to_le32(dma);
> +	ptxdesc->count = cpu_to_le16(skb->len);
> +	ptxdesc->cksumoffset = cpu_to_le32(0);
> +
> +	skb_tx_timestamp(skb);
> +	netdev_tx_sent_queue(txq, skb->len);
> +
> +	dma_wmb();
> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +
> +	WRITE_ONCE(umac->tx_cur, cur + 1);

[Severity: Medium]
This ring full check uses plain netif_stop_queue(), while the rest of
the driver relies on netif_txq_maybe_stop() and
netif_txq_completed_wake().

The comment above those helpers in include/net/netdev_queues.h says
they don't prevent false wakeups with the ring full, and that drivers
should check for ring full at the start of xmit. The stop here has no
barrier and no recheck of the available space, though.

Suppose umac_start_xmit() reads a stale tx_done that makes the ring
look full. Before it gets to netif_stop_queue(), umac_tx_done() on
another CPU reaps all outstanding descriptors, and
netif_txq_completed_wake() finds the queue awake and does nothing. The
xmit side then stops the queue and returns NETDEV_TX_BUSY.

The queue is now stopped with an empty ring and no TX completions left
to wake it. Wouldn't TX stay stalled until dev_watchdog() fires and
umac_tx_timeout_task() resets the MAC?

Would netif_txq_try_stop() with umac_tx_avail() work here, returning
NETDEV_TX_BUSY only if the queue actually stays stopped and otherwise
carrying on with the transmit?

[Severity: Medium]
tx_cur and tx_done are shared locklessly between umac_start_xmit() and
umac_tx_done(), but is anything ordering the index updates against the
ring contents as seen from another CPU?

In umac_start_xmit(), dma_wmb() comes before the HW_OWN store to the
descriptor status, but nothing separates that store from the
WRITE_ONCE() of umac->tx_cur. In umac_tx_done(), tx_cur is read with
READ_ONCE() and then the descriptor status is loaded. The loop
condition is only a control dependency, which doesn't order one load
against another, and dma_rmb() only runs after the status check.

Could umac_tx_done() on another CPU see the new tx_cur together with a
stale status word? The slot was zeroed by umac_init_ring_descriptors()
or had HW_OWN cleared by the MAC on its previous use, so it would look
already completed. The skb would then be unmapped and passed to
napi_consume_skb() while the MAC may still be about to DMA from it.
tx_skb[idx] and tx_dma[idx] could also be read stale.

The other direction looks similar. umac_tx_done() reads tx_dma[idx]
and stores NULL to tx_skb[idx] with plain accesses, then publishes
tx_done with WRITE_ONCE(). The smp_mb() in netif_txq_completed_wake()
only runs after tx_done is already visible. If umac_start_xmit() sees
the new tx_done and refills the slot, can the late NULL store clobber
the new tx_skb[idx]? That would leak the skb and leave the next
completion dereferencing skb->len on a NULL pointer.

The only in-tree GXP dtsi has a single Cortex-A9, but nothing in
Kconfig keeps this driver off SMP builds. Would smp_store_release()
and smp_load_acquire() on tx_cur and tx_done, or an smp_wmb()/smp_rmb()
pair, be appropriate here?

> +	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
> +			     UMAC_MAX_TX_DESC_ENTRIES / 4);
> +
> +	if (!netdev_xmit_more() || netif_xmit_stopped(txq))
> +		writel(0, umac->base + UMAC_RING_PROMPT);
> +
> +	return NETDEV_TX_OK;
> +}
> +
> +static int umac_rx(struct net_device *ndev, int budget)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	struct umac_rx_desc_entry *prxdesc;
> +	struct sk_buff *skb;
> +	unsigned int offset;
> +	int rxpktcount = 0;
> +	struct page *page;
> +	unsigned int len;
> +	u16 status;
> +
> +	while (rxpktcount < budget) {
> +		prxdesc = &umac->rx_descs->entrylist[umac->rx_cur];
> +		status = le16_to_cpu(READ_ONCE(prxdesc->status));
> +		if (status & UMAC_RING_ENTRY_HW_OWN)
> +			break;
> +
> +		dma_rmb();
> +		len = le16_to_cpu(READ_ONCE(prxdesc->count));
> +
> +		offset = umac->rx_offset[umac->rx_cur];
> +		page = umac->rx_page[umac->rx_cur];
> +
> +		if (unlikely(status & UMAC_RING_RX_ERR_MASK)) {
> +			DEV_STATS_INC(ndev, rx_errors);
> +			if (status & UMAC_RING_RX_CRC_ERR)
> +				DEV_STATS_INC(ndev, rx_crc_errors);
> +			if (status & UMAC_RING_RX_LEN_ERR)
> +				DEV_STATS_INC(ndev, rx_length_errors);
> +			if (status & UMAC_RING_RX_OVERRUN)
> +				DEV_STATS_INC(ndev, rx_over_errors);
> +			goto rearm;
> +		}
> +
> +		if (unlikely(status & UMAC_RING_RX_FRAME_ERR)) {
> +			DEV_STATS_INC(ndev, rx_errors);
> +			DEV_STATS_INC(ndev, rx_frame_errors);
> +			goto rearm;
> +		}
> +
> +		if (unlikely(len < ETH_HLEN + ETH_FCS_LEN ||
> +			     len > UMAC_MAX_RX_FRAME_SIZE)) {
> +			DEV_STATS_INC(ndev, rx_errors);
> +			DEV_STATS_INC(ndev, rx_length_errors);
> +			goto rearm;
> +		}
> +
> +		len -= ETH_FCS_LEN;
> +
> +		skb = napi_alloc_skb(&umac->napi, ETH_HLEN);
> +		if (unlikely(!skb))
> +			goto drop;
> +
> +		if (unlikely(umac_rx_refill(umac, umac->rx_cur))) {
> +			napi_consume_skb(skb, budget);
> +			goto drop;
> +		}
> +
> +		page_pool_dma_sync_for_cpu(umac->page_pool, page, offset, len);
> +		skb_add_rx_frag(skb, 0, page, offset, len, UMAC_RX_BUF_SIZE);
> +		skb_mark_for_recycle(skb);
> +		__pskb_pull_tail(skb, ETH_HLEN);
> +
> +		skb->protocol = eth_type_trans(skb, ndev);
> +		if (unlikely(skb->protocol == htons(ETH_P_NCSI) &&
> +			     skb_linearize(skb))) {
> +			dev_kfree_skb_any(skb);
> +			DEV_STATS_INC(ndev, rx_dropped);
> +			goto next;
> +		}
> +		dev_sw_netstats_rx_add(ndev, len);
> +		napi_gro_receive(&umac->napi, skb);
> +		goto next;
> +drop:
> +		DEV_STATS_INC(ndev, rx_dropped);
> +rearm:
> +		umac_rx_arm(umac, umac->rx_cur);
> +next:
> +		umac->rx_cur = (umac->rx_cur + 1) % UMAC_MAX_RX_DESC_ENTRIES;
> +		rxpktcount++;
> +	}
> +
> +	if (rxpktcount)
> +		writel(0, umac->base + UMAC_RING_PROMPT);
> +
> +	return rxpktcount;
> +}
> +
> +static void umac_tx_done(struct net_device *ndev, int budget)
> +{
> +	struct netdev_queue *txq = netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	unsigned int cur = READ_ONCE(umac->tx_cur);
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int done = umac->tx_done;
> +	unsigned int pkts = 0, bytes = 0;
> +	struct sk_buff *skb;
> +	unsigned int idx;
> +
> +	while (done != cur) {
> +		idx = done % UMAC_MAX_TX_DESC_ENTRIES;
> +		ptxdesc = &umac->tx_descs->entrylist[idx];
> +
> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
> +		    UMAC_RING_ENTRY_HW_OWN)
> +			break;
> +
> +		dma_rmb();
> +		skb = umac->tx_skb[idx];
> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
> +				 DMA_TO_DEVICE);
> +		pkts++;
> +		bytes += skb->len;
> +		napi_consume_skb(skb, budget);
> +		umac->tx_skb[idx] = NULL;
> +		done++;
> +	}
> +
> +	if (!pkts)
> +		return;
> +
> +	WRITE_ONCE(umac->tx_done, done);
> +
> +	dev_sw_netstats_tx_add(ndev, pkts, bytes);
> +	netif_txq_completed_wake(txq, pkts, bytes, umac_tx_avail(umac),
> +				 UMAC_MAX_TX_DESC_ENTRIES / 4);
> +}
> +
> +static void umac_irq_enable(struct umac_priv *umac)
> +{
> +	unsigned long flags;
> +	unsigned int value;
> +
> +	spin_lock_irqsave(&umac->lock, flags);
> +	value = readl(umac->base + UMAC_INTERRUPT);
> +	value &= ~(UMAC_RX_INT | UMAC_TX_INT);
> +	value |= (UMAC_RX_INTEN | UMAC_TX_INTEN);
> +	writel(value, umac->base + UMAC_INTERRUPT);
> +	spin_unlock_irqrestore(&umac->lock, flags);
> +}
> +
> +static void umac_irq_disable(struct umac_priv *umac)
> +{
> +	unsigned long flags;
> +	unsigned int value;
> +
> +	spin_lock_irqsave(&umac->lock, flags);
> +	value = readl(umac->base + UMAC_INTERRUPT);
> +	value |= (UMAC_RX_INT | UMAC_TX_INT);
> +	value &= ~(UMAC_RX_INTEN | UMAC_TX_INTEN);
> +	writel(value, umac->base + UMAC_INTERRUPT);
> +	spin_unlock_irqrestore(&umac->lock, flags);
> +}
> +
> +static irqreturn_t umac_interrupt(int irq, void *p_ndev)
> +{
> +	struct net_device *ndev = (struct net_device *)p_ndev;
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	if (!(readl(umac->base + UMAC_INTERRUPT) & (UMAC_RX_INT | UMAC_TX_INT)))
> +		return IRQ_NONE;
> +
> +	umac_irq_disable(umac);
> +	napi_schedule(&umac->napi);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static void umac_resync_ring_ptr(struct umac_priv *umac)
> +{
> +	struct netdev_queue *txq = netdev_get_tx_queue(umac->ndev, 0);
> +	unsigned int rx = umac->rx_cur, tx, n;
> +	u32 ptr;
> +
> +	for (n = 0; n < UMAC_MAX_RX_DESC_ENTRIES; n++) {
> +		if (le16_to_cpu(READ_ONCE(umac->rx_descs->entrylist[rx].status))
> +				& UMAC_RING_ENTRY_HW_OWN)
> +			break;
> +		rx = (rx + 1) % UMAC_MAX_RX_DESC_ENTRIES;
> +	}
> +
> +	__netif_tx_lock_bh(txq);
> +	tx = umac->tx_done;
> +	while (tx != umac->tx_cur &&
> +	       !(le16_to_cpu(READ_ONCE(umac->tx_descs->entrylist[tx
> +				       % UMAC_MAX_TX_DESC_ENTRIES].status)) &
> +					UMAC_RING_ENTRY_HW_OWN))
> +		tx++;
> +
> +	ptr = readl(umac->base + UMAC_RING_PTR) &
> +	      ~(UMAC_TX_RING_PTR_MASK | UMAC_RX_RING_PTR_MASK);
> +	ptr |= FIELD_PREP(UMAC_RX_RING_PTR_MASK, rx) |
> +	       FIELD_PREP(UMAC_TX_RING_PTR_MASK, tx % UMAC_MAX_TX_DESC_ENTRIES);
> +	writel(ptr, umac->base + UMAC_RING_PTR);
> +	__netif_tx_unlock_bh(txq);
> +}
> +
> +static int umac_set_link(struct umac_priv *umac)
> +{
> +	u32 value;
> +	int err;
> +
> +	umac_channel_disable(umac);
> +	err = umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
> +	if (err) {
> +		netdev_err(umac->ndev, "MAC failed to stop\n");
> +		return err;
> +	}
> +
> +	umac_resync_ring_ptr(umac);
> +
> +	/* clocks gated by umac_channel_disable(), keep them off for 2us */
> +	udelay(2);
> +
> +	value = readl(umac->base + UMAC_CONFIG_STATUS);
> +	if (umac->speed == SPEED_1000)
> +		value |= UMAC_CFG_GTX_CLK_EN | UMAC_CFG_GIGABIT_MODE;
> +	else
> +		value |= UMAC_CFG_TX_CLK_EN;
> +	if (umac->duplex == DUPLEX_FULL)
> +		value |= UMAC_CFG_FULL_DUPLEX;
> +	if (umac->promisc)
> +		value |= UMAC_CFG_PROMISC;
> +	writel(value, umac->base + UMAC_CONFIG_STATUS);
> +	udelay(2);
> +
> +	umac_channel_enable(umac);
> +
> +	return 0;
> +}
> +
> +static struct umac_priv *pcs_to_umac(struct phylink_pcs *pcs)
> +{
> +	return container_of(pcs, struct umac_priv, pcs);
> +}
> +
> +static int umac_pcs_enable(struct phylink_pcs *pcs)
> +{
> +	struct mdio_device *mdio = pcs_to_umac(pcs)->pcs_phy;
> +	int value;
> +	int err;
> +
> +	err = mdiodev_modify(mdio, MII_BMCR, BMCR_LOOPBACK | BMCR_ANENABLE,
> +			     BMCR_RESET);
> +	if (err)
> +		return err;
> +
> +	err = read_poll_timeout(mdiodev_read, value,
> +				value < 0 || !(value & BMCR_RESET),
> +				UMAC_SLEEP_US, UMAC_TIMEOUT_US, true, mdio,
> +				MII_BMCR);
> +	if (err)
> +		return err;
> +
> +	if (value < 0)
> +		return value;
> +
> +	return 0;
> +}
> +
> +static unsigned int umac_pcs_inband_caps(struct phylink_pcs *pcs,
> +					 phy_interface_t interface)
> +{
> +	return LINK_INBAND_DISABLE;
> +}
> +
> +static void umac_pcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
> +			       struct phylink_link_state *state)
> +{
> +	phylink_mii_c22_pcs_get_state(pcs_to_umac(pcs)->pcs_phy, neg_mode,
> +				      state);
> +}
> +
> +static int umac_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
> +			   phy_interface_t interface,
> +			   const unsigned long *advertising,
> +			   bool permit_pause_to_mac)
> +{
> +	return phylink_mii_c22_pcs_config(pcs_to_umac(pcs)->pcs_phy, interface,
> +					  advertising, neg_mode);
> +}
> +
> +static void umac_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
> +			     phy_interface_t interface, int speed, int duplex)
> +{
> +	struct mdio_device *mdio = pcs_to_umac(pcs)->pcs_phy;
> +	u16 bmcr;
> +	int val;
> +
> +	switch (speed) {
> +	case SPEED_1000:
> +		bmcr = BMCR_SPEED1000;
> +		break;
> +	case SPEED_100:
> +		bmcr = BMCR_SPEED100;
> +		break;
> +	case SPEED_10:
> +		bmcr = BMCR_SPEED10;
> +		break;
> +	default:
> +		return;
> +	}
> +
> +	if (duplex == DUPLEX_FULL)
> +		bmcr |= BMCR_FULLDPLX;
> +
> +	if (mdiodev_modify(mdio, MII_BMCR,
> +			   BMCR_ANENABLE | BMCR_SPEED1000 | BMCR_SPEED100 |
> +				   BMCR_FULLDPLX,
> +			   bmcr | BMCR_RESET) < 0)
> +		return;
> +
> +	if (read_poll_timeout(mdiodev_read, val, val < 0 || !(val & BMCR_RESET),
> +			      UMAC_SLEEP_US, UMAC_TIMEOUT_US, true, mdio,
> +			      MII_BMCR))
> +		dev_err(&mdio->dev, "PCS reset timed out\n");
> +}
> +
> +static const struct phylink_pcs_ops umac_pcs_ops = {
> +	.pcs_enable = umac_pcs_enable,
> +	.pcs_inband_caps = umac_pcs_inband_caps,
> +	.pcs_get_state = umac_pcs_get_state,
> +	.pcs_config = umac_pcs_config,
> +	.pcs_link_up = umac_pcs_link_up,
> +};
> +
> +static void umac_mac_config(struct phylink_config *config, unsigned int mode,
> +			    const struct phylink_link_state *state)
> +{
> +	/* nothing meaningful to do */
> +}
> +
> +static void umac_mac_link_down(struct phylink_config *config, unsigned int mode,
> +			       phy_interface_t interface)
> +{
> +	struct umac_priv *umac = netdev_priv(to_net_dev(config->dev));
> +	u32 value;
> +
> +	mutex_lock(&umac->cfg_lock);
> +	umac->link = false;
> +	value = readl(umac->base + UMAC_CONFIG_STATUS);
> +	value &= ~(UMAC_CFG_TXEN | UMAC_CFG_RXEN);
> +	writel(value, umac->base + UMAC_CONFIG_STATUS);
> +	if (umac_wait_idle(umac, UMAC_STS2_IDLE_MASK))
> +		netdev_err(umac->ndev, "MAC failed to stop\n");
> +	mutex_unlock(&umac->cfg_lock);
> +}
> +
> +static void umac_mac_link_up(struct phylink_config *config,
> +			     struct phy_device *phy, unsigned int mode,
> +			     phy_interface_t interface, int speed, int duplex,
> +			     bool tx_pause, bool rx_pause)
> +{
> +	struct net_device *ndev = to_net_dev(config->dev);
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	int err;
> +
> +	mutex_lock(&umac->cfg_lock);
> +	umac->speed = speed;
> +	umac->duplex = duplex;
> +	umac->link = true;
> +
> +	if (netif_device_present(ndev)) {
> +		napi_disable(&umac->napi);
> +		umac_irq_disable(umac);
> +		err = umac_set_link(umac);
> +		napi_enable(&umac->napi);
> +		umac_irq_enable(umac);
> +		napi_schedule(&umac->napi);
> +
> +		if (err)
> +			schedule_work(&umac->tx_timeout_task);
> +	}
> +
> +	mutex_unlock(&umac->cfg_lock);
> +}
> +
> +static int umac_set_rx_mode(struct net_device *ndev,
> +			    struct netdev_hw_addr_list *uc,
> +			    struct netdev_hw_addr_list *mc)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	struct netdev_hw_addr *ha;
> +	u32 hash[2] = {};
> +	u32 value;
> +
> +	if (ndev->flags & (IFF_PROMISC | IFF_ALLMULTI)) {
> +		hash[0] = ~0U;
> +		hash[1] = ~0U;
> +	} else {
> +		netdev_hw_addr_list_for_each(ha, mc) {
> +			u32 bit = ether_crc_le(ETH_ALEN, ha->addr) >> 26;
> +
> +			hash[bit >> 5] |= BIT(bit & 31);
> +		}
> +	}
> +
> +	mutex_lock(&umac->cfg_lock);
> +	umac->mc_hash[0] = hash[0];
> +	umac->mc_hash[1] = hash[1];
> +	writel(umac->mc_hash[0], umac->base + UMAC_MC_ADDR_FILT_LO);
> +	writel(umac->mc_hash[1], umac->base + UMAC_MC_ADDR_FILT_HI);
> +
> +	umac->promisc = !!(ndev->flags & IFF_PROMISC);
> +	value = readl(umac->base + UMAC_CONFIG_STATUS);
> +	if (umac->promisc)
> +		value |= UMAC_CFG_PROMISC;
> +	else
> +		value &= ~UMAC_CFG_PROMISC;
> +	writel(value, umac->base + UMAC_CONFIG_STATUS);
> +	mutex_unlock(&umac->cfg_lock);
> +
> +	return 0;
> +}
> +
> +static struct phylink_pcs *umac_mac_select_pcs(struct phylink_config *config,
> +					       phy_interface_t interface)
> +{
> +	struct umac_priv *umac = netdev_priv(to_net_dev(config->dev));
> +
> +	return &umac->pcs;
> +}
> +
> +static const struct phylink_mac_ops umac_phylink_ops = {
> +	.mac_select_pcs = umac_mac_select_pcs,
> +	.mac_config = umac_mac_config,
> +	.mac_link_down = umac_mac_link_down,
> +	.mac_link_up = umac_mac_link_up,
> +};
> +
> +static int umac_poll(struct napi_struct *napi, int budget)
> +{
> +	struct umac_priv *umac = container_of(napi, struct umac_priv, napi);
> +	struct net_device *ndev = umac->ndev;
> +	int rx_done;
> +
> +	umac_tx_done(ndev, budget);
> +
> +	rx_done = umac_rx(ndev, budget);
> +
> +	if (rx_done < budget && napi_complete_done(napi, rx_done))
> +		umac_irq_enable(umac);
> +
> +	return rx_done;
> +}
> +
> +static int umac_open(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	int err;
> +
> +	err = request_irq(ndev->irq, umac_interrupt, 0, ndev->name, ndev);
> +	if (err) {
> +		netdev_err(ndev, "failed to register irq\n");
> +		return err;
> +	}
> +
> +	err = umac_create_page_pool(umac);
> +	if (err) {
> +		free_irq(ndev->irq, ndev);
> +		return err;
> +	}
> +
> +	err = umac_alloc_rx_pages(umac);
> +	if (err) {
> +		umac_destroy_page_pool(umac);
> +		free_irq(ndev->irq, ndev);
> +		return err;
> +	}
> +
> +	umac_init_ring_descriptors(ndev);
> +	err = umac_init_hw(ndev);
> +	if (!err && umac->link)
> +		err = umac_set_link(umac);
> +	if (err) {
> +		free_irq(ndev->irq, ndev);
> +		umac_drop_tx(umac);
> +		umac_destroy_page_pool(umac);
> +		return err;
> +	}
> +
> +	napi_enable(&umac->napi);
> +	umac_irq_enable(umac);
> +	napi_schedule(&umac->napi);
> +
> +	netif_start_queue(ndev);
> +
> +	if (!umac->use_ncsi) {
> +		err = phylink_of_phy_connect(umac->phylink,
> +					     umac->pdev->dev.of_node, 0);
> +		if (err)
> +			goto cleanup;
> +		phylink_start(umac->phylink);
> +		return 0;
> +	}
> +
> +	netif_carrier_on(ndev);
> +
> +	err = ncsi_start_dev(umac->ncsidev);
> +	if (err) {
> +		netdev_err(ndev, "failed to start ncsi\n");
> +		goto cleanup;
> +	}
> +
> +	return 0;
> +
> +cleanup:
> +	netif_tx_disable(ndev);
> +	netif_carrier_off(ndev);
> +	umac_channel_disable(umac);
> +	napi_disable(&umac->napi);
> +	umac_irq_disable(umac);
> +	free_irq(ndev->irq, ndev);
> +
> +	umac_drop_tx(umac);
> +	umac_destroy_page_pool(umac);
> +
> +	return err;
> +}
> +
> +static int umac_stop(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	netif_tx_disable(ndev);
> +
> +	if (umac->use_ncsi) {
> +		ncsi_stop_dev(umac->ncsidev);
> +		netif_carrier_off(ndev);
> +	} else {
> +		phylink_stop(umac->phylink);
> +		phylink_disconnect_phy(umac->phylink);
> +	}
> +
> +	cancel_work(&umac->tx_timeout_task);
> +
> +	napi_disable(&umac->napi);
> +	umac_irq_disable(umac);
> +	free_irq(ndev->irq, ndev);
> +
> +	umac_channel_disable(umac);
> +	/*
> +	 * Failed TX timeout recovery leaves the device detached.
> +	 * Attach it again so that the interface can be brought back up.
> +	 */
> +	netif_device_attach(ndev);
> +
> +	umac_drop_tx(umac);
> +	umac_destroy_page_pool(umac);
> +
> +	return 0;
> +}
> +
> +static void umac_tx_timeout(struct net_device *ndev, unsigned int txqueue)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	schedule_work(&umac->tx_timeout_task);
> +}
> +
> +static void umac_tx_timeout_task(struct work_struct *work)
> +{
> +	struct net_device *ndev;
> +	struct umac_priv *umac;
> +
> +	umac = container_of(work, struct umac_priv, tx_timeout_task);
> +	ndev = umac->ndev;
> +
> +	rtnl_lock();
> +
> +	if (!netif_running(ndev) || !netif_device_present(ndev))
> +		goto unlock;
> +
> +	mutex_lock(&umac->cfg_lock);
> +
> +	netdev_err(ndev, "restarting after TX timeout\n");
> +	napi_disable(&umac->napi);
> +	netif_tx_disable(ndev);
> +	umac_irq_disable(umac);
> +	umac_channel_disable(umac);
> +	if (umac_drop_tx(umac))
> +		goto fail;
> +
> +	umac_init_ring_descriptors(ndev);
> +	if (umac_init_hw(ndev))
> +		goto fail;
> +
> +	if (umac->link && umac_set_link(umac))
> +		goto fail;
> +
> +	napi_enable(&umac->napi);
> +	umac_irq_enable(umac);
> +	napi_schedule(&umac->napi);
> +
> +	netif_trans_update(ndev);
> +	netif_wake_queue(ndev);
> +
> +	mutex_unlock(&umac->cfg_lock);
> +	rtnl_unlock();
> +	return;
> +
> +fail:
> +	netif_device_detach(ndev);
> +	napi_enable(&umac->napi);
> +	mutex_unlock(&umac->cfg_lock);
> +unlock:
> +	rtnl_unlock();
> +}
> +
> +static int umac_ethtool_get_link_ksettings(struct net_device *ndev,
> +					   struct ethtool_link_ksettings *cmd)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	if (umac->use_ncsi)
> +		return -EOPNOTSUPP;
> +
> +	return phylink_ethtool_ksettings_get(umac->phylink, cmd);
> +}
> +
> +static int
> +umac_ethtool_set_link_ksettings(struct net_device *ndev,
> +				const struct ethtool_link_ksettings *cmd)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	if (umac->use_ncsi)
> +		return -EOPNOTSUPP;
> +
> +	return phylink_ethtool_ksettings_set(umac->phylink, cmd);
> +}
> +
> +static int umac_ethtool_nway_reset(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +
> +	if (umac->use_ncsi)
> +		return -EOPNOTSUPP;
> +
> +	return phylink_ethtool_nway_reset(umac->phylink);
> +}
> +
> +static const struct ethtool_ops umac_ethtool_ops = {
> +	.get_ts_info = ethtool_op_get_ts_info,
> +	.get_link_ksettings = umac_ethtool_get_link_ksettings,
> +	.set_link_ksettings = umac_ethtool_set_link_ksettings,
> +	.nway_reset = umac_ethtool_nway_reset,
> +	.get_link = ethtool_op_get_link,
> +};
> +
> +static const struct net_device_ops umac_netdev_ops = {
> +	.ndo_open = umac_open,
> +	.ndo_stop = umac_stop,
> +	.ndo_start_xmit = umac_start_xmit,
> +	.ndo_get_stats64 = dev_get_tstats64,
> +	.ndo_eth_ioctl = umac_ioctl,
> +	.ndo_tx_timeout = umac_tx_timeout,
> +	.ndo_validate_addr = eth_validate_addr,
> +	.ndo_set_mac_address = umac_eth_mac_addr,
> +	.ndo_set_rx_mode_async = umac_set_rx_mode,
> +};
> +
> +static int umac_init_mac_address(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	struct device *dev = &umac->pdev->dev;
> +	int ret;
> +
> +	ret = of_get_ethdev_address(dev->of_node, ndev);
> +	if (ret == -EPROBE_DEFER)
> +		return ret;
> +
> +	if (ret) {
> +		eth_hw_addr_random(ndev);
> +		dev_warn(dev, "using random MAC address %pM\n", ndev->dev_addr);
> +	}
> +
> +	return 0;
> +}
> +
> +static void umac_ncsi_handler(struct ncsi_dev *ncsidev)
> +{
> +	if (unlikely(ncsidev->state != ncsi_dev_state_functional))
> +		return;
> +
> +	netdev_info(ncsidev->dev, "NCSI interface %s\n",
> +		    ncsidev->link_up ? "up" : "down");
> +}
> +
> +static void umac_cancel_tx_timeout(void *data)
> +{
> +	struct umac_priv *umac = data;
> +
> +	cancel_work_sync(&umac->tx_timeout_task);
> +}
> +
> +static void umac_cleanup_phys(void *data)
> +{
> +	struct umac_priv *umac = data;
> +
> +	if (umac->phylink) {
> +		phylink_destroy(umac->phylink);
> +		umac->phylink = NULL;
> +	}
> +
> +	if (umac->pcs_phy) {
> +		put_device(&umac->pcs_phy->dev);
> +		umac->pcs_phy = NULL;
> +	}
> +}
> +
> +static void umac_unregister_ncsi(void *data)
> +{
> +	struct umac_priv *umac = data;
> +
> +	rtnl_lock();
> +	dev_close(umac->ndev);
> +	netif_device_detach(umac->ndev);
> +	rtnl_unlock();
> +	ncsi_unregister_dev(umac->ncsidev);
> +}
> +
> +static int umac_setup_phy(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	struct device_node *pcs_np;
> +	struct device_node *np;
> +	int err;
> +
> +	np = umac->pdev->dev.of_node;
> +
> +	if (umac->use_ncsi) {
> +		umac->speed = SPEED_100;
> +		umac->duplex = DUPLEX_FULL;
> +		umac->link = true;
> +		return 0;
> +	}
> +
> +	err = of_get_phy_mode(np, &umac->phy_mode);
> +	if (err)
> +		return err;
> +
> +	pcs_np = of_parse_phandle(np, "pcs-handle", 0);
> +	if (!pcs_np)
> +		return -EINVAL;
> +
> +	umac->pcs_phy = of_mdio_find_device(pcs_np);
> +	of_node_put(pcs_np);
> +	if (!umac->pcs_phy)
> +		return -EPROBE_DEFER;
> +
> +	if (umac->pcs_phy->bus != umac->mii_bus &&
> +	    !device_link_add(&umac->pdev->dev, umac->pcs_phy->bus->parent,
> +			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
> +		put_device(&umac->pcs_phy->dev);
> +		umac->pcs_phy = NULL;
> +		return -EINVAL;
> +	}
> +
> +	umac->pcs.ops = &umac_pcs_ops;
> +	__set_bit(PHY_INTERFACE_MODE_SGMII, umac->pcs.supported_interfaces);
> +	__set_bit(PHY_INTERFACE_MODE_SGMII,
> +		  umac->phylink_config.supported_interfaces);
> +
> +	umac->phylink_config.dev = &ndev->dev;
> +	umac->phylink_config.type = PHYLINK_NETDEV;
> +	umac->phylink_config.mac_capabilities = MAC_10 | MAC_100 | MAC_1000FD;
> +
> +	umac->phylink = phylink_create(&umac->phylink_config,
> +				       of_fwnode_handle(np), umac->phy_mode,
> +				       &umac_phylink_ops);
> +
> +	if (IS_ERR(umac->phylink)) {
> +		err = PTR_ERR(umac->phylink);
> +		umac->phylink = NULL;
> +		umac_cleanup_phys(umac);
> +		return err;
> +	}
> +
> +	return 0;
> +}
> +
> +static int umac_probe(struct platform_device *pdev)
> +{
> +	struct device_node *mdio_np;
> +	struct net_device *ndev;
> +	struct umac_priv *umac;
> +	int ret;
> +
> +	ndev = devm_alloc_etherdev(&pdev->dev, sizeof(*umac));
> +	if (!ndev)
> +		return -ENOMEM;
> +
> +	SET_NETDEV_DEV(ndev, &pdev->dev);
> +
> +	umac = netdev_priv(ndev);
> +	umac->pdev = pdev;
> +	umac->ndev = ndev;
> +	spin_lock_init(&umac->lock);
> +	mutex_init(&umac->cfg_lock);
> +	mutex_init(&umac->reset_lock);
> +
> +	umac->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(umac->base))
> +		return PTR_ERR(umac->base);
> +
> +	ndev->irq = platform_get_irq(pdev, 0);
> +	if (ndev->irq < 0)
> +		return ndev->irq;
> +
> +	platform_set_drvdata(pdev, ndev);
> +
> +	ndev->netdev_ops = &umac_netdev_ops;
> +	ndev->ethtool_ops = &umac_ethtool_ops;
> +	ndev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
> +	ndev->max_mtu = UMAC_MAX_PAYLOAD_SIZE;
> +	ndev->features |= NETIF_F_VLAN_CHALLENGED;
> +
> +	umac->rst =
> +		devm_reset_control_get_exclusive_deasserted(&pdev->dev, NULL);
> +	if (IS_ERR(umac->rst))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(umac->rst),
> +				     "failed to get reset\n");
> +
> +	ret = umac_init_mac_address(ndev);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to set MAC address\n");
> +	umac_channel_disable(umac);
> +
> +	umac->use_ncsi = of_property_read_bool(pdev->dev.of_node, "use-ncsi");
> +
> +	ret = umac_alloc_rings(ndev);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to allocate rings\n");
> +
> +	umac->mii_bus = devm_mdiobus_alloc(&pdev->dev);
> +	if (!umac->mii_bus)
> +		return -ENOMEM;
> +
> +	umac->mii_bus->name = "gxp-umac-mdio";
> +	snprintf(umac->mii_bus->id, MII_BUS_ID_SIZE, "%s",
> +		 dev_name(&pdev->dev));
> +	umac->mii_bus->parent = &pdev->dev;
> +	umac->mii_bus->priv = umac;
> +	umac->mii_bus->read = umac_mdio_read;
> +	umac->mii_bus->write = umac_mdio_write;
> +
> +	mdio_np = of_get_child_by_name(pdev->dev.of_node, "mdio");
> +	ret = devm_of_mdiobus_register(&pdev->dev, umac->mii_bus, mdio_np);
> +	of_node_put(mdio_np);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to register MDIO bus\n");
> +
> +	ret = umac_setup_phy(ndev);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret, "failed to setup PHY\n");
> +
> +	ret = devm_add_action_or_reset(&pdev->dev, umac_cleanup_phys, umac);
> +	if (ret)
> +		return ret;
> +
> +	netif_napi_add(ndev, &umac->napi, umac_poll);
> +
> +	INIT_WORK(&umac->tx_timeout_task, umac_tx_timeout_task);
> +	ret = devm_add_action_or_reset(&pdev->dev, umac_cancel_tx_timeout,
> +				       umac);
> +	if (ret)
> +		return ret;
> +
> +	if (umac->use_ncsi) {
> +		dev_info(&pdev->dev, "Using NCSI interface\n");
> +		umac->ncsidev = ncsi_register_dev(ndev, umac_ncsi_handler);
> +		if (!umac->ncsidev)
> +			return -ENODEV;
> +	}
> +
> +	ret = devm_register_netdev(&pdev->dev, ndev);
> +	if (ret) {
> +		if (umac->use_ncsi)
> +			ncsi_unregister_dev(umac->ncsidev);
> +		return ret;
> +	}
> +
> +	if (umac->use_ncsi)
> +		return devm_add_action_or_reset(&pdev->dev,
> +						umac_unregister_ncsi, umac);
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id umac_of_matches[] = {
> +	{ .compatible = "hpe,gxp-umac" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, umac_of_matches);
> +
> +static struct platform_driver umac_driver = {
> +	.driver	= {
> +		.name    = DRV_NAME,
> +		.of_match_table = umac_of_matches,
> +	},
> +	.probe   = umac_probe,
> +};
> +
> +module_platform_driver(umac_driver);
> +
> +MODULE_AUTHOR("Michal Gorlas <michal.gorlas@9elements.com>");
> +MODULE_DESCRIPTION("HPE GXP UMAC driver");
> +MODULE_LICENSE("GPL");

[Severity: Medium]
When an earlier skb in a dev_hard_start_xmit() batch went out with
netdev_xmit_more() set, its descriptor was marked HW_OWN and charged to
BQL, but UMAC_RING_PROMPT was not written. The doorbell is left to the
last skb of the batch.

What happens if that last skb takes one of the early returns here? The
skb_put_padto() failure, the skb->len > UMAC_MAX_FRAME_SIZE check and
the dma_mapping_error() path all return NETDEV_TX_OK without reaching
the UMAC_RING_PROMPT write at the end of umac_start_xmit().

The frames posted earlier in the batch then sit in the TX ring until a
later xmit, or an RX pass through umac_rx(), happens to ring the
doorbell. The queue isn't stopped, so dev_watchdog() won't step in
either. On a mostly idle BMC management link that delay can be
unbounded.

Could the drop paths share an exit that still writes UMAC_RING_PROMPT
when !netdev_xmit_more() || netif_xmit_stopped(txq)?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-umac-v2-0-a046cb62323c%409elements.com
