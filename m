Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078177;
	b=jiWirpO2B2pvMrLAsqvBN3He7vCKBMlnsefL3HOX29XkEEC+3OM/x/k5+ZPf6dNJICsl
	 CSqOavU1RtO8MW1JSnEZLjJJkEzHIKF96i6CFh6sq+VzAEM5+Uj7xlJQ0Dq5fARXnx7l6
	 TbojNWGDZdDFxaMxk0osnRoFHBgMO7aWSYJGBl5eRInn656OB0rox4kLfgPGvTmIL0eCh
	 LLG9SErXqYY/GVjnDFcq6dNNJRbabnw3PD5vYbR02+1Y498TJIBvVvjsA2COBwgu2nc2W
	 hFsAp0JP6haqh9rIndYg9vuhXqw/Kr59ycnq1jvN7NGCIwNeTRO68ahiMkHmTy/+WiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078177;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tW12FER3M2PQ8Mr5lqZo7jtoDlE/AuCzoNs2pPtrs6Q=;
	b=18p6hLIN1LT8RluT34eSeGuVYdKsAMp1HRkRCxi0XBc2Ti+gGMXVV26+5nie2eel9Yxp
	 5OO8vXYrILRC5bRHbnEzD0Y/r7XcQCx6Pwg0wcZfSPDJYnU3m9PPCQ5Qt3ggQE8AXZZ7+
	 rzO1gJY59GiJebyakGE0GGUiWajZt4PpjnPDDEPpbt2oVWz6ZbHUx0NjEAlaTs6QkCTHH
	 XOkXCa1443zfDbgNZkrfJfz58WCxyqmLAPIjXX3Z9ZGpH9ou04+9DuIu15AFdHh1mebqC
	 Yg4pux2liwgcDaUeECbmOlsPFvHB5G2D/bYQlGh0L6AIzGCCIet50BAq+/o+Y5M435Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XK0wWGdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2525A606A327;
	Sat, 12 Dec 2026 12:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XK0wWGdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424EE1F01562;
	Sat, 12 Dec 2026 12:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078176;
	bh=tW12FER3M2PQ8Mr5lqZo7jtoDlE/AuCzoNs2pPtrs6Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XK0wWGdHwxROFyAnKJTAaDI+T4w7hp+7HB/+FfrSURP+NqudrR2GNXvRk7NVT86DZ
	 UgYHQhWK+xW4mrkHXdwLis8wUxUWmi9C2ekHZVWB+OBpTWbv/hQLR09+sq7jgjETUb
	 9wi4VrWuwoHW/UlzTjP16u/ShcHsmzpehwKiS8mt8xddBOgmAVXqWsE2SF8qFAEPnj
	 8MBu8aP9Mkx50Zr2t9xhzcs8wn1fviCON1ovwCqIVSfwTlR2w3GxaGO7c2D2u9RyFh
	 0nQdMdlQnvPVIR1Ib0SU3fAZGKpXpjW0bEZrKre7JOLlJUm1N+w4Smcc1Ophs1M1o0
	 clC4qNYkx9XVw==
Subject: Re: [PATCH net-next v7 1/3] net: ti: icssm-prueth: Add HSR and PRP HW
 offload mode support for AM57xx, AM437x and AM335x
From: netdev-bot+sashiko@kernel.org
To: saivarun@couthit.com
Cc: danishanwar@ti.com, parvathi@couthit.com, rogerq@kernel.org,
 pmohan@couthit.com, vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 afd@ti.com, basharath@couthit.com, arnd@arndb.de, haokexin@gmail.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pratheesh@ti.com, vigneshr@ti.com,
 praneeth@ti.com, srk@ti.com, j-rameshbabu@ti.com, m-malladi@ti.com,
 rogerq@ti.com, krishna@couthit.com, mohan@couthit.com
Date: Sat, 12 Dec 2026 12:22:54 +0000
Message-ID: <179707817474.3148.8724541348057677743@kernel.org>
In-Reply-To: <20261208114839.115963-2-saivarun@couthit.com>
References: <20261208114839.115963-2-saivarun@couthit.com>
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

Thank you for your contribution! Sashiko AI review found 15 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 7 · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A failed HSR/PRP mode switch leaves the ports half torn down,
  and a later stop hangs the kernel with RTNL held.
- [Medium] In HSR/PRP mode, icssm_emac_mc_filter_ctrl(),
  icssm_emac_mc_filter_reset(), icssm_emac_mc_filter_hashmask() and…
- [Medium] In HSR/PRP mode, icssm_emac_ndo_set_rx_mode() ignores
  IFF_PROMISC.
- [Medium] icssm_prueth_hsr_port_link() only checks that the peer PRU
  port has the LRE offload features set.
- [Medium] icssm_emac_ndo_set_rx_mode() now holds prueth->addr_lock, but
  the mode state it depends on is written without that lock.
- [Medium] icssm_emac_ndo_set_rx_mode() now checks and walks
  prueth->hw_bridge_dev under prueth->addr_lock ('if…
- [Medium] Possible problem (depends on firmware behaviour): when both
  slaves advertise NETIF_F_HW_HSR_FWD, the hsr core sets fwd_offloaded…
- [Medium] The commit message presents the patch as HSR/PRP-only, but it
  changes behaviour in every mode without saying so.
- [Low] The commit message says 'The multicast filter table and the
  promiscuous-mode word are shared between both ports in every mode'.
- [Low] The usage instructions in the commit message do not match how the
  driver behaves.
- [Low] The new icssm_lre_firmware.h defines many symbols that nothing
  uses, even at the end of the series.
- [Low] icssm_emac_ndo_fix_features() writes ndev->wanted_features, ORing
  in or clearing NETIF_PRUETH_LRE_OFFLOAD_FEATURES.
- [Low] icssm_lre_firmware.h says ICSS_LRE_QUEUE_2_PCP_MAP_OFFSET (SRAM
  0x124) holds '8 bytes of VLAN PCP to RX QUEUE MAPPING'.
- [Low] The patch documents prueth->addr_lock as serializing 'access to
  VLAN/MC filter table for all protocols'.
- [Low] icssm_prueth_lre_timer() is an hrtimer callback
  (HRTIMER_MODE_REL, hardirq context) that runs every 10 ms.

--

net: ti: icssm-prueth: Add HSR and PRP HW offload mode support for AM57xx, AM437x and AM335x

This adds HSR and PRP offload modes to the ICSSM PRUETH driver. The
driver loads dedicated PRU firmware when both ports join an hsr device
with the offload features enabled. It also adds LRE firmware setup and a
duplicate table check hrtimer, and switches icssm_emac_ndo_set_rx_mode()
to a device-wide lock.

> The multicast filter table and the promiscuous-mode word are shared
> between both ports in every mode. icssm_emac_ndo_set_rx_mode() therefore
> always takes the device-wide prueth->addr_lock, instead of choosing
> between emac->addr_lock and prueth->addr_lock based on eth_type. Because
> the lock no longer depends on the operating mode, a mode change cannot
> make two callers take different locks.

[Severity: Low]
Is this accurate for EMAC and switch modes? In those modes the
icssm_emac_mc_filter_*() helpers still use prueth->mem[emac->dram], which
is DRAM0 or DRAM1 depending on the port. The new comment in
icssm_emac_ndo_set_rx_mode() itself says "DRAM1 is used by MII1 in EMAC
mode". In EMAC mode only the promiscuous word in shared RAM is shared.

This change also fixes a race that already exists in EMAC mode. The
readl() of EMAC_PROMISCUOUS_MODE_OFFSET used to happen outside the lock,
and the two ports took different per-port locks. Two concurrent
read-modify-writes could therefore lose one port's promisc bit.

Could that fix be split out with a Fixes: tag so stable picks it up?

> $ ip link add name hsr0 type hsr slave1 eth2 slave2 eth3 supervision 45
>   version 1

[ ... ]

> $ ethtool -K eth2 hsr-tag-rm-offload on
> $ ethtool -K eth3 hsr-tag-rm-offload on
> $ ip link add name prp0 type hsr slave1 eth2 slave2 eth3 supervision 45
>   proto 1

[Severity: Low]
Do these instructions match the driver? icssm_emac_ndo_fix_features()
always turns NETIF_F_HW_HSR_FWD and NETIF_F_HW_HSR_TAG_RM on or off
together. Enabling only hsr-tag-rm-offload for PRP therefore also
enables hsr-fwd-offload.

The HSR steps require "version 1" but don't say what happens otherwise.
With offload enabled and the iproute2 default HSR version 0,
icssm_prueth_hsr_port_link() does this:

	if (ver == HSR_V1)
		mode = PRUSS_ETHTYPE_HSR;
	else if (ver == PRP_V1)
		mode = PRUSS_ETHTYPE_PRP;
	else
		return -EOPNOTSUPP;

The error is returned from NETDEV_CHANGEUPPER, and
__netdev_upper_dev_link() rolls back. Creating the hsr device then fails
outright instead of falling back to software HSR.

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_lre_firmware.h b/drivers/net/ethernet/ti/icssm/icssm_lre_firmware.h
> new file mode 100644
> index 0000000000000..b5ab0ec87c5f7
> --- /dev/null
> +++ b/drivers/net/ethernet/ti/icssm/icssm_lre_firmware.h

[ ... ]

> +/* SHARED RAM */
> +
> +/* 8 bytes of VLAN PCP to RX QUEUE MAPPING */
> +#define ICSS_LRE_QUEUE_2_PCP_MAP_OFFSET		0x124

[Severity: Low]
Which size is correct here? This comment says the map is 8 bytes. The
only writer, icssm_prueth_lre_pcp_queue_map_config(), copies
PCP_GROUP_TO_QUEUE_MAP_SIZE (4) bytes, and its own comment says 4 "is
the size of firmware array in shared memory".

If the header is right, bytes 0x128-0x12B stay 0 after the shared RAM
clear. 0 is PRUETH_QUEUE1, the highest priority queue.

[ ... ]

> +/* PRU1 DMEM */
> +/* Node table offsets are different for AM3/4 vs AM57/K2G, set by firmware */
> +#define ICSS_LRE_V1_0_HASH_MASK                 0x3F
> +#define ICSS_LRE_V1_0_INDEX_ARRAY_NT            0x60

[Severity: Low]
This isn't a bug, but many definitions in this header are not used
anywhere, even at the end of the series:

- the ICSS_LRE_V1_0_* and ICSS_LRE_V2_1_* node table layouts
- ICSS_LRE_NODE_FREE and ICSS_LRE_NODE_TAKEN
- all of ICSS_LRE_NT_REM_NODE_*
- ICSS_LRE_CNT_TX_A and ICSS_LRE_CNT_NODES
- ICSS_LRE_NODE_FORGET_TIME_60000_MS and ICSS_LRE_MAX_FORGET_TIME
- ICSS_LRE_HOST_TIMER_NODE_TABLE_CHECK_BIT and _CLEAR_BIT

Could these be dropped until something uses them? Right now they suggest
node table and LRE stats support that the driver doesn't have.

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.c b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> index 7e4e70d90d609..04a59d8fa45b3 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.c

[ ... ]

> @@ -804,13 +855,12 @@ static int icssm_emac_rx_packets(struct prueth_emac *emac, int budget)
>  			rd_buf_desc = readl(shared_ram + bd_rd_ptr);
>  			icssm_parse_packet_info(prueth, rd_buf_desc, &pkt_info);
>  
> -			if (pkt_info.length <= 0) {
> -				/* a packet length of zero will cause us to
> -				 * never move the read pointer ahead, locking
> -				 * the driver, so we manually have to move it
> -				 * to the write pointer, discarding all
> -				 * remaining packets in this queue. This should
> -				 * never happen.
> +			if (pkt_info.length < EMAC_MIN_PKTLEN) {

[Severity: Medium]
This affects dual-EMAC and switch modes as well as LRE. Before, the
whole host queue was flushed (update_rd_ptr = bd_wr_ptr) only for a zero
length. Now it is flushed for any length below ETH_ZLEN, which drops
every pending packet in that queue. Why did the threshold change? The
commit message doesn't mention it.

This patch also adds .ndo_set_mac_address = eth_mac_addr and
.ndo_validate_addr to emac_netdev_ops. The new NETDEV_CHANGEADDR handler
rewrites PORT_MAC_ADDR on running ports in every mode. Before, changing
the MAC returned -EOPNOTSUPP.

Could both behaviour changes be described in the commit message, or
split into their own patches?

>  				update_rd_ptr = bd_wr_ptr;
>  				emac->stats.rx_length_errors++;

[ ... ]

> @@ -1266,11 +1329,16 @@ static void icssm_emac_mc_filter_ctrl(struct prueth_emac *emac, bool enable)
>  {
>  	struct prueth *prueth = emac->prueth;
>  	void __iomem *mc_filter_ctrl;
> +	u32 mc_ctrl_offset;
>  	void __iomem *ram;
>  	u32 reg;
>  
>  	ram = prueth->mem[emac->dram].va;
> -	mc_filter_ctrl = ram + ICSS_EMAC_FW_MULTICAST_FILTER_CTRL_OFFSET;
> +	if (prueth_is_lre(prueth))
> +		ram = prueth->mem[PRUETH_MEM_DRAM1].va;

[Severity: Medium]
In HSR/PRP mode, icssm_emac_mc_filter_ctrl(), _reset(), _hashmask() and
_bin_update() all point both slaves at the same DRAM1 table. Can one
slave's set_rx_mode wipe out the other slave's multicast bins?

icssm_emac_ndo_set_rx_mode() still works per netdev. On every call it:

- disables the shared filter
- clears the whole shared table with memset_io()
- then either leaves the filter disabled (the calling ndev has
  IFF_ALLMULTI), or enables it and adds only the calling ndev's own
  list:

	netdev_for_each_mc_addr(ha, ndev) {

Nothing merges in the peer slave's list, unlike the hw_bridge_dev merge
used in switch mode. Whichever slave runs set_rx_mode last decides
filtering for both ports.

That also means one slave's IFF_ALLMULTI can be cancelled or forced by
the other. Any per-slave difference triggers it, for example a manual
ip maddr add, allmulticast on one slave, or a VLAN upper on one slave.

[ ... ]

> @@ -1369,11 +1450,16 @@ static void icssm_emac_ndo_set_rx_mode(struct net_device *ndev)
>  
>  	prueth = emac->prueth;
>  	sram = prueth->mem[PRUETH_MEM_SHARED_RAM].va;
> +
> +	/* The MC filter table and the promiscuous-mode word are shared
> +	 * between both the ports (DRAM1 is used by MII1 in EMAC mode and by
> +	 * both the slaves in HSR/PRP mode; the promisc word holds both port
> +	 * bits). Use the device-wide lock regardless of eth_type so the
> +	 * lock choice cannot race with a mode change.
> +	 */
> +	spin_lock_irqsave(&prueth->addr_lock, flags);

[Severity: Medium]
The lock choice no longer depends on the mode, but is the mode state
itself protected? Neither field the helpers depend on is written under
prueth->addr_lock:

- prueth->eth_type is written in icssm_prueth_change_mode() with only
  RTNL held
- prueth->fw_offsets is rewritten by icssm_prueth_set_fw_offsets() from
  ndo_open

Each filter helper checks prueth_is_lre() and reads fw_offsets again on
its own.

icssm_prueth_change_mode() calls ndo_stop and ndo_open directly, so
IFF_UP stays set the whole time. ndo_set_rx_mode can still run from
callers that don't hold RTNL, such as dev_mc_add() from MLD or an
upper's dev_mc_sync().

Can a single set_rx_mode pass then mix emac->dram and EMAC offsets with
DRAM1 and LRE offsets?

There is also a second question. The direct ndo_open() never calls
set_rx_mode, and hostinit clears DRAM. Is the filter ever reprogrammed
in the new layout after a mode change?

[Severity: Medium]
Further down, this function walks prueth->hw_bridge_dev while holding
only prueth->addr_lock:

	if (prueth->hw_bridge_dev) {
		netdev_for_each_mc_addr(ha, prueth->hw_bridge_dev) {

But icssm_prueth_ndev_port_link() and icssm_prueth_ndev_port_unlink()
still write that pointer under the per-port emac->addr_lock:

	spin_lock_irqsave(&emac->addr_lock, flags);

	if (!prueth->br_members)
		prueth->hw_bridge_dev = NULL;

Before this patch, set_rx_mode and unlink on the same port were at
least serialized by that port's emac->addr_lock. Now no pair of these
paths shares a lock.

If the pointer is cleared during the walk, the loop compares against
&NULL->mc.list. Can it then spin forever with IRQs disabled?

The walk also runs without the bridge's addr_list_lock and without
holding a reference on the bridge. The same race between different
ports already existed before this patch.

> +
>  	reg = readl(sram + EMAC_PROMISCUOUS_MODE_OFFSET);
> -
> -	/* It is a shared table. So lock the access */
> -	spin_lock_irqsave(&emac->addr_lock, flags);
> -
>  	/* Disable and reset multicast filter, allows allmulti */
>  	icssm_emac_mc_filter_ctrl(emac, false);
>  	icssm_emac_mc_filter_reset(emac);

[Severity: Medium]
How is IFF_PROMISC handled in HSR/PRP mode? The only write to the
promisc word is inside the EMAC-only block:

	if (PRUETH_IS_EMAC(prueth)) {
		...
		writel(reg, sram + EMAC_PROMISCUOUS_MODE_OFFSET);

		if (promisc)
			goto unlock;
	}

	if (ndev->flags & IFF_ALLMULTI && !PRUETH_IS_SWITCH(prueth))
		goto unlock;

	icssm_emac_mc_filter_ctrl(emac, true);	/* all multicast blocked */

In LRE mode, a promiscuous slave without IFF_ALLMULTI falls through.
It enables the shared multicast filter and allows only the listed
addresses.

A promisc request reaches the slaves through hsr_change_rx_flags(), for
example from ip link set hsr0 promisc on, from tcpdump, or from adding
hsr0 to a bridge. When fwd_offloaded is set, the hsr core doesn't set
promisc on the slaves itself, so this request is silently dropped and
filtering gets stricter instead.

[ ... ]

> +static netdev_features_t icssm_emac_ndo_fix_features(struct net_device *ndev,
> +						     netdev_features_t features)
> +{
> +	/* hsr tag removal offload and hsr fwd offload are tightly coupled in
> +	 * firmware implementation. Both these features need to be enabled /
> +	 * disabled together.
> +	 */
> +	if (!(ndev->features & NETIF_PRUETH_LRE_OFFLOAD_FEATURES)) {
> +		if ((features & NETIF_F_HW_HSR_FWD) ||
> +		    (features & NETIF_F_HW_HSR_TAG_RM)) {
> +			features |= NETIF_PRUETH_LRE_OFFLOAD_FEATURES;
> +			ndev->wanted_features |=
> +				NETIF_PRUETH_LRE_OFFLOAD_FEATURES;

[Severity: Low]
Is it ok to modify ndev->wanted_features here? The ndo_fix_features
documentation in include/linux/netdevice.h says it "Must not modify the
device state".

The core calls fix_features on every __netdev_update_features() pass,
not only from ethtool -K. icssm_emac_ndo_set_features() then has to undo
the change by hand. Could the coupling be done only through the returned
mask?

[ ... ]

> +static int icssm_prueth_hsr_port_link(struct net_device *ndev,
> +				      struct net_device *hsr_ndev)
> +{

[ ... ]

> +	/* Reject HSR/PRP offload if the peer port does not have the offload
> +	 * features enabled.
> +	 */
> +	if (other_emac &&
> +	    !(other_emac->ndev->features & NETIF_PRUETH_LRE_OFFLOAD_FEATURES))
> +		return -EOPNOTSUPP;

[Severity: Medium]
This only checks the peer port's features. It doesn't check that the
peer is the other slave of the same hsr device.

Suppose eth2 and eth3 both have offload enabled, and hsr0 is created
from eth2 and a non-PRUETH netdev. Linking eth2 succeeds with
hsr_members = BIT(eth2), which is not all_slaves. change_mode() is never
called, so the firmware stays in dual-EMAC mode.

eth2 still advertises NETIF_F_HW_HSR_FWD and NETIF_F_HW_HSR_TAG_RM, and
the hsr core checks these per port. In net/hsr/hsr_forward.c:

hsr_drop_frame()
	if (port->dev->features & NETIF_F_HW_HSR_FWD)
		return prp_is_lan_dup(frame->port_rcv->type, port);

So frames received on the other slave are no longer forwarded to eth2
in software, and the EMAC firmware doesn't forward them either.

Wouldn't the HSR ring lose forwarding toward eth2 with no error
reported? Should this case return -EOPNOTSUPP?

> +
> +	spin_lock_irqsave(&prueth->addr_lock, flags);
> +
> +	if (!prueth->hsr_members) {
> +		prueth->hsr_dev = hsr_ndev;

[Severity: Medium]
Does the HSR firmware need each slave's MAC to match hsr_ndev's MAC?

When both slaves advertise NETIF_F_HW_HSR_FWD, the hsr core sets
fwd_offloaded and skips dev_set_promiscuity() on the slaves:

hsr_portdev_setup()
	if (!port->hsr->fwd_offloaded || port->type == HSR_PT_INTERLINK) {
		res = dev_set_promiscuity(dev, 1);

For HSR (unlike PRP), the core does not copy the master MAC, which
comes from slave[0], to slave B. This function doesn't check that
ndev->dev_addr matches hsr_ndev->dev_addr. Each PRU keeps its own
emac->mac_addr at PORT_MAC_ADDR.

If the firmware uses PORT_MAC_ADDR to decide which unicast frames go to
the host, is unicast to hsr0 that arrives on port B dropped? The commit
message asks users to set both MACs by hand, but nothing enforces that.
I couldn't verify how the firmware filters, so this depends on it.

[ ... ]

> +	if (!prueth_is_lre(prueth) && prueth->hsr_members == all_slaves) {
> +		ret = icssm_prueth_change_mode(prueth, mode);
> +		if (ret < 0) {
> +			dev_err(prueth->dev, "Failed to enable %s mode\n",
> +				(mode == PRUSS_ETHTYPE_HSR) ?
> +				"HSR" : "PRP");
> +			goto free_hsr;
> +		} else {

[ ... ]

> +free_hsr:
> +	spin_lock_irqsave(&prueth->addr_lock, flags);
> +
> +	prueth->hsr_members &= ~BIT(emac->port_id);
> +
> +	spin_unlock_irqrestore(&prueth->addr_lock, flags);
> +	return ret;
> +}

[Severity: High]
What state are the ports in when this error path runs? By then,
icssm_prueth_change_mode() has already called ndo_stop() on both running
ports and set eth_type to HSR/PRP. If an ndo_open() fails, it returns
without rolling anything back:

		ret = ndev->netdev_ops->ndo_open(ndev);
		if (ret < 0) {
			netdev_err(ndev, "failed to start: %d", ret);
			return ret;
		}

A missing ti-pruss/*-pruhsr-fw.elf or *-pruprp-fw.elf is enough to make
ndo_open() fail.

The ports are now stopped, but netif_running() is still true, because
dev_close() and dev_open() were never used. free_hsr only clears the
hsr_members bit. eth_type stays HSR/PRP.

hsr_dev_finalize() then fails and runs hsr_del_ports(). For slave A that
leads to:

hsr_del_ports()
  hsr_del_port()
    netdev_upper_dev_unlink()
      icssm_prueth_hsr_port_unlink()
        icssm_prueth_change_mode(prueth, PRUSS_ETHTYPE_EMAC)
          ndo_stop()   <- second time

In icssm_emac_ndo_stop(), the second call runs on an already stopped
port:

	phy_stop(emac->phydev);

	napi_disable(&emac->napi);

phy_stop() warns on the halted PHY. napi_disable() on an already
disabled NAPI never returns, and it is called with RTNL held. A later
free_irq() would also be called on an IRQ that is not requested.

Does a plain ip link set ethX down after the failed mode switch hang the
same way?

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.h b/drivers/net/ethernet/ti/icssm/icssm_prueth.h
> index d5b49b462c242..7bbd3b12ac87e 100644
> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.h
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.h

[ ... ]

> +	bool support_lre;
> +	unsigned int tbl_check_mask;
> +	struct hrtimer tbl_check_timer;
> +	/* serialize access to VLAN/MC filter table for all protocols */
> +	spinlock_t addr_lock;

[Severity: Low]
Is this comment accurate? It says the lock covers the filter table for
all protocols. But icssm_prueth_switchdev_obj_add() and
icssm_prueth_switchdev_obj_del() write the same bins without any lock:

	hash = icssm_emac_get_mc_hash(mdb->addr, emac->mc_filter_mask);
	icssm_emac_mc_filter_bin_allow(emac, hash);

emac->addr_lock is still described as serializing "access to VLAN/MC
filter table", but it now only guards br_members and hw_bridge_dev.

The race between the MDB writers and set_rx_mode already existed before
this patch. The new part is that the lock comments no longer match the
code.

[ ... ]

> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_lre.c b/drivers/net/ethernet/ti/icssm/icssm_prueth_lre.c
> new file mode 100644
> index 0000000000000..e4f5ef82b35d6
> --- /dev/null
> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_lre.c

[ ... ]

> +	hrtimer_forward_now(timer, ms_to_ktime(timeout));
> +	/* HSR/PRP requires both ports to be up, regardless of link state. */
> +	if (prueth->emac_configured !=
> +	    (BIT(PRUETH_PORT_MII0) | BIT(PRUETH_PORT_MII1)))
> +		return HRTIMER_RESTART;
> +
> +	/* Set the flags for duplicate tables so the firmware checks and
> +	 * updates them every 10 milliseconds.
> +	 */
> +	writel(prueth->tbl_check_mask, dram + ICSS_LRE_HOST_TIMER_CHECK_FLAGS);

[Severity: Low]
This hrtimer callback runs in hardirq context. It reads
prueth->emac_configured and prueth->tbl_check_mask with plain loads,
while process context writes them:

- emac_configured from ndo_open and ndo_stop
- tbl_check_mask from icssm_prueth_lre_config_check_flags()

Should these use READ_ONCE()/WRITE_ONCE(), with some ordering between
the mask store and the emac_configured bits that gate it? As written,
KCSAN will report a data race here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208114839.115963-1-saivarun%40couthit.com
