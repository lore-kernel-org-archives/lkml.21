Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593942;
	b=h+le6i/WxtelsYlJOsnA8QG298E8tA61fwnlDmnVAnLWFVSL0QjRrOHuoI1UtUEAAbSY
	 By0eZegCez2zr6KUAvb1bwfXUc8Tszu+2heyfGm1UPZuFUFUeHOaaQjIiPGPmWGyKZUM6
	 YCTKp6h9srRWxuSz1qjvR4vKPgieMw3TfYIKqecTVR7kvjBFpgNjyzqU4VWh+PqLXpBuS
	 3J62gevPGd7n1BAvInPPZnUTalzcAGkeBoZxkCOcTC1eaaaMNN8AtAlle+hjH5QgX7yx9
	 7KeZcPDheVopimI+MuHANg0Zkcnq8Xi+aWtrRR0kFPkYQrEaCDaESJdWs0ZYpPmpkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593942;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u5p1n2pC0/YhUr7MgsYbX811LgOoemOc3DqvwOUqxi0=;
	b=z08MOwZJYnO7Ox2nS7tjYhVotn3RQBFFLLZ15tvGsofuSjiAE7e2qEIKTrs2ESEN+08s
	 qVEda2N6qu2863OWg8+ad9nMZ1qwODsoNvzjxeK1kEwx/URdfClcylrnyrd/HHxhFw0S0
	 b3SDVhRpYDoLfDMpGZQLvB6RO4dLjdL5uh2aHtsnlfPq3RY7/pHpTpEcwaqLdEW1Dw8sX
	 aKZdPJZ6a8tW50PyAbPN2kCbuctUsAKMSlwj+G7h04gUxrGFhnKsbUgZY55mCIJdcICZr
	 pIESwRA9uzeQlTo9rwB/Pcws7pR3u1mZNAMfWAw+0jGJ8QHukeVdN5zmJ5nVWXyKy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNamaYlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BBA606A6B9;
	Fri, 18 Dec 2026 11:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNamaYlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62CD11F00AE7;
	Fri, 18 Dec 2026 11:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593941;
	bh=u5p1n2pC0/YhUr7MgsYbX811LgOoemOc3DqvwOUqxi0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NNamaYlYCkuJmv0SS1Rxg6kDELDWxq/+QnLRlVJG1X/31Kz5LB8jNNchxs2AenDC/
	 l7XYVP+M0oRDTGsUJrBcFbGCmzZO7wZASmQRL9eyKwvtAeL3+hk+mU+x+WQd56OqGo
	 meJstfl4ayvRUgs4c/b2w4HqMSkAPhBtWSQDQ2rMzcaBj6iM0Wb2+epzSZliNnOy+V
	 RjPQJ7Yrq9FIT4uLxfZ5MBjjaYZ6LGxAHfcN9Bv+PfnEdHt3xmpbUcAZ76pt4RcNoi
	 /8F14nfJ3NCFvyOUEpda9k8ita39WymtQAsJIrM6RYqZQkkqblNU461ku93gIpQGir
	 bAm1RhVRWmJxQ==
Subject: Re: [PATCH net-next v14 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Fri, 18 Dec 2026 11:38:59 +0000
Message-ID: <179759393976.3147.13896439946271426165@kernel.org>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-15-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-15-75475944266b@onsemi.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] s2500_get_stats64()
  (drivers/net/ethernet/onsemi/s2500/s2500_ethtool.c:208-213) copies…
- [Medium] s2500_start_xmit()
  (drivers/net/ethernet/onsemi/s2500/s2500_main.c:360) passes every skb…
- [Low] s2500_update_stats()
  (drivers/net/ethernet/onsemi/s2500/s2500_ethtool.c:181) reads all…
- [Low] net: s2500: data race and ERR_PTR exposure on tc6->ptp_clock

--

net: ethernet: onsemi: s2500: Add driver support for S2500

This adds a new SPI driver for the onsemi S2500 10BASE-T1S MAC-PHY, built
on the OPEN Alliance TC6 framework. It provides a PTP clock, ethtool
MAC/PHY/RMON stats, register dumps, unicast and multicast filtering, and
selftests.

> diff --git a/drivers/net/ethernet/onsemi/s2500/s2500_ethtool.c b/drivers/net/ethernet/onsemi/s2500/s2500_ethtool.c
> new file mode 100644
> index 0000000000000..a08d2411abfe5
> --- /dev/null
> +++ b/drivers/net/ethernet/onsemi/s2500/s2500_ethtool.c
> @@ -0,0 +1,392 @@

[ ... ]

> +/* Adds the registers just read to the counters. The hardware clears them on
> + * read, so each read returns only the delta since the previous read. Hence
> + * the values are accumulated. Called with stats_lock held.
> + */

[ ... ]

> +void s2500_update_stats(struct s2500_info *priv, u64 *buf)
> +{
> +	unsigned long ttl = msecs_to_jiffies(S2500_STATS_CACHE_PERIOD_MS);
> +	u32 regs[S2500_NUM_STAT_REGS];
> +	bool stats_read = false;
> +	u32 addr;
> +
> +	mutex_lock(&priv->stats_mutex);
> +	if (!time_is_after_jiffies(priv->stats_last_update + ttl)) {
> +		addr = FIELD_PREP(S2500_REG_MMS_MASK, OA_TC6_MAC_MMS1) |
> +				  S2500_REG_MAC_STOCTETSTXL;
> +		stats_read = !oa_tc6_read_registers(priv->tc6, addr, regs,
> +						    S2500_NUM_STAT_REGS);
> +	}

[Severity: Low]
These registers are clear-on-read. What happens to the counter deltas if
oa_tc6_read_registers() fails after the device has already sent the
registers?

oa_tc6_perform_ctrl() runs the SPI transfer first and only then calls
oa_tc6_check_ctrl_read_reply(). That function can return -EPROTO without
logging anything:

drivers/net/ethernet/oa_tc6/oa_tc6_main.c:oa_tc6_check_ctrl_read_reply() {
    ...
	if (*tx_buf != *rx_buf)
		return -EPROTO;
    ...
			if (complement != ~reply)
				return -EPROTO;
    ...
}

When that happens the hardware has already reset its counters, but regs[]
is dropped here. All 35 counter deltas since the previous read are then
lost for good.

The ethtool eth-mac, eth-phy and RMON stats and rx_otherhost_dropped would
under-count, and nothing would show up in the log.

The loss is hard to avoid with clear-on-read counters. Would a ratelimited
warning, or a count of failed reads, be worth adding so the under-counting
is visible?

> +
> +	if (stats_read || buf) {

[ ... ]

> +void s2500_get_stats64(struct net_device *ndev,
> +		       struct rtnl_link_stats64 *stats)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +
> +	netdev_stats_to_stats64(stats, &ndev->stats);
> +
> +	spin_lock_bh(&priv->stats_lock);
> +	stats->rx_otherhost_dropped =
> +		priv->stats_data[S2500_MSTRXDROPPED_IDX];
> +	spin_unlock_bh(&priv->stats_lock);
> +}

[Severity: Medium]
Only rx_otherhost_dropped is taken from the hardware counters here.
s2500_stats_work() already accumulates these counters into
priv->stats_data:

  - FCS errors
  - alignment errors
  - RX overflow
  - TX underflow
  - single, multiple and excessive collisions
  - runts
  - too-long frames

None of them reach rtnl_link_stats64.

The MAC drops frames with FCS, alignment or length errors before they get
to the host, so ndev->stats cannot count them either. Won't ip -s -s link
and /sys/class/net/*/statistics show 0 for rx_crc_errors, rx_frame_errors,
rx_length_errors, rx_over_errors, collisions, tx_fifo_errors and
tx_aborted_errors? Those events would also be missing from rx_errors and
tx_errors. Meanwhile ethtool -S --groups eth-mac shows non-zero values for
the same events.

Documentation/networking/statistics.rst asks drivers to report every
statistic that has a matching member in struct rtnl_link_stats64 through
.ndo_get_stats64. It also asks that detailed errors be included in the
general rx_errors and tx_errors counters.

For comparison, __adin1140_ndo_get_stats64() in
drivers/net/ethernet/adi/adin1140.c fills these from its MAC counters:
rx_errors, tx_errors, collisions, rx_length_errors, rx_over_errors,
rx_crc_errors, rx_frame_errors, tx_aborted_errors and tx_fifo_errors.

Could s2500_get_stats64() map the remaining counters in the same way?

> diff --git a/drivers/net/ethernet/onsemi/s2500/s2500_main.c b/drivers/net/ethernet/onsemi/s2500/s2500_main.c
> new file mode 100644
> index 0000000000000..98b476bd9e3ed
> --- /dev/null
> +++ b/drivers/net/ethernet/onsemi/s2500/s2500_main.c
> @@ -0,0 +1,551 @@

[ ... ]

> +static int s2500_init(struct s2500_info *priv)
> +{

[ ... ]

> +	val = S2500_MAC_CTRL_ADRF | S2500_MAC_CTRL_FCSA;
> +
> +	return s2500_mac_ctrl_modify_bits(priv, val, false);
> +}

[ ... ]

> +static netdev_tx_t s2500_start_xmit(struct sk_buff *skb,
> +				    struct net_device *ndev)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +
> +	return oa_tc6_start_xmit(priv->tc6, skb);
> +}

[Severity: Medium]
Does the S2500 MAC pad frames shorter than ETH_ZLEN on its own?

Nothing on this transmit path pads:

  - oa_tc6_start_xmit() only calls skb_linearize() before queuing the
    frame.
  - s2500_init() only sets S2500_MAC_CTRL_ADRF | S2500_MAC_CTRL_FCSA.
  - s2500_hw_def.h defines no pad-enable bit.

The other OA TC6 user pads explicitly in adin1140_start_xmit():

	/* The MAC doesn't automatically pad the frame to a 60 byte minimum
	 * size in case the host sends a shorter skb, so we have to do it in
	 * the driver. The FCS will be added by the MAC.
	 */
	if (skb_put_padto(skb, ETH_ZLEN))
		return NETDEV_TX_OK;

Suppose the S2500 MAC only appends the FCS. Wouldn't 42 byte ARP frames
and small L2 PTP event messages such as Sync and Delay_Req then go on the
wire below the 64 byte minimum, so that link partners drop them as runts?

If the hardware does pad automatically, could a comment next to the FCSA
setting say so? Otherwise, skb_put_padto(skb, ETH_ZLEN) in
s2500_start_xmit() would match what adin1140 does.

[ ... ]

> @@ -0,0 +1,551 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright 2026 Semiconductor Components Industries, LLC ("onsemi").
> + * onsemi's S2500 10BASE-T1S MAC-PHY driver
> + */
> +
> +#include <linux/etherdevice.h>
> +#include <linux/if_ether.h>
> +#include <linux/jiffies.h>
> +#include <linux/module.h>
> +#include <linux/bitrev.h>
> +#include <linux/phy.h>
> +
> +#include "s2500_hw_def.h"
> +
> +/* Initializes the net device MAC address by reading the UID stored
> + * into the device internal non-volatile memory.
> + */
> +static int s2500_read_mac_from_nvmem(struct s2500_info *priv)
> +{
> +	u8 mms = S2500_VS_MMS12;
> +	u8 addr[ETH_ALEN];
> +	u32 mac1 = 0;
> +	u32 mac0 = 0;
> +	u32 val;
> +	int ret;
> +
> +	ret = oa_tc6_read_register_mms(priv->tc6, mms,
> +				       S2500_REG_VS_MACID1, &mac1);
> +	if (ret)
> +		return ret;
> +
> +	ret = oa_tc6_read_register_mms(priv->tc6, mms,
> +				       S2500_REG_VS_MACID0, &mac0);
> +	if (ret)
> +		return ret;
> +
> +	/* Pre-production parts may have 0 */
> +	if (mac0 == 0 && mac1 == 0)
> +		return -ENXIO;
> +
> +	ret = oa_tc6_read_register(priv->tc6, S2500_REG_PHYID, &val);
> +	if (ret)
> +		return ret;
> +
> +	val = (val & S2500_PHYID_OUI_MASK) >> S2500_PHYID_OUI_SHIFT;
> +
> +	/* Mapping for bits from PHY ID register to OUI as given below.
> +	 * - PHY-ID[10:17] provides OUI[16:23]
> +	 * - PHY-ID[18:25] provides OUI[8:15]
> +	 * - PHY-ID[26:31] provides OUI[2:7]
> +	 *
> +	 * Hardware presents OUI such a way that this requires not just
> +	 * byte level swap, bit level swap is needed as well.
> +	 */
> +	addr[0] = bitrev8(FIELD_GET(S2500_PHYID_OUI_MASK0, val));
> +	addr[1] = bitrev8(FIELD_GET(S2500_PHYID_OUI_MASK1, val));
> +	addr[2] = bitrev8(FIELD_GET(S2500_PHYID_OUI_MASK2, val));
> +
> +	addr[3] = FIELD_GET(S2500_VS_MACID1_BYTE3_MASK, mac1);
> +	addr[4] = FIELD_GET(S2500_VS_MACID0_BYTE4_MASK, mac0);
> +	addr[5] = FIELD_GET(S2500_VS_MACID0_BYTE5_MASK, mac0);
> +
> +	__dev_addr_set(priv->ndev, addr, ETH_ALEN);
> +	priv->ndev->addr_assign_type = NET_ADDR_PERM;
> +	return 0;
> +}
> +
> +static int s2500_write_mac_filter_addr(struct s2500_info *priv, int slot,
> +				       const u8 *mac)
> +{
> +	u8 mms = OA_TC6_MAC_MMS1;
> +	u32 val;
> +	int ret;
> +
> +	val = get_unaligned_be32(&mac[2]);
> +
> +	ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +					S2500_REG_MAC_ADDRFILTL(slot), val);
> +	if (ret)
> +		return ret;
> +
> +	val = S2500_MAC_ADDRFILT_ENABLE | get_unaligned_be16(mac);
> +
> +	return oa_tc6_write_register_mms(priv->tc6, mms,
> +					 S2500_REG_MAC_ADDRFILTH(slot), val);
> +}
> +
> +static int s2500_set_mcast_filter(struct s2500_info *priv, int slot,
> +				  const u8 *mac)
> +{
> +	u8 mms = OA_TC6_MAC_MMS1;
> +	int ret;
> +
> +	ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +					S2500_REG_MAC_ADDRMASKL(slot),
> +					0xffffffff);
> +	if (ret)
> +		return ret;
> +
> +	ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +					S2500_REG_MAC_ADDRMASKH(slot),
> +					0xffff);
> +	if (ret)
> +		return ret;
> +
> +	return s2500_write_mac_filter_addr(priv, slot, mac);
> +}
> +
> +/* Restore the previous filter state on a best-effort basis. */
> +static int s2500_set_ucast_filter(struct s2500_info *priv, const u8 *mac)
> +{
> +	u16 high_reg = S2500_REG_MAC_ADDRFILTH(0);
> +	u16 low_reg = S2500_REG_MAC_ADDRFILTL(0);
> +	u32 old_high, old_low, val;
> +	u8 mms = OA_TC6_MAC_MMS1;
> +	int ret, restore_ret;
> +
> +	/* Slot 0 keeps its exact-match reset masks. */
> +	ret = oa_tc6_read_register_mms(priv->tc6, mms, high_reg, &old_high);
> +	if (ret)
> +		return ret;
> +
> +	ret = oa_tc6_read_register_mms(priv->tc6, mms, low_reg, &old_low);
> +	if (ret)
> +		return ret;
> +
> +	ret = oa_tc6_write_register_mms(priv->tc6, mms, high_reg, 0);
> +	if (!ret) {
> +		val = get_unaligned_be32(&mac[2]);
> +		ret = oa_tc6_write_register_mms(priv->tc6, mms, low_reg, val);
> +		if (!ret) {
> +			val = S2500_MAC_ADDRFILT_ENABLE |
> +			      get_unaligned_be16(mac);
> +			ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +							high_reg, val);
> +			if (!ret)
> +				return 0;
> +		}
> +
> +		/* A failed write may have reached the device. */
> +		restore_ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +							low_reg, old_low);
> +		if (restore_ret) {
> +			dev_err(priv->dev,
> +				"Failed to restore unicast low word: %d\n",
> +				restore_ret);
> +			return ret;
> +		}
> +	}
> +
> +	restore_ret = oa_tc6_write_register_mms(priv->tc6, mms, high_reg,
> +						old_high);
> +	if (restore_ret)
> +		dev_err(priv->dev,
> +			"Failed to restore unicast high word: %d\n",
> +			restore_ret);
> +
> +	return ret;
> +}
> +
> +static int s2500_mac_ctrl_modify_bits(struct s2500_info *priv,
> +				      u32 in_bits, bool clr)
> +{
> +	u32 reg = S2500_REG_MAC_CTRL;
> +	u8 mms = OA_TC6_MAC_MMS1;
> +	u32 rval = 0;
> +	u32 wval = 0;
> +	int ret;
> +
> +	ret = oa_tc6_read_register_mms(priv->tc6, mms, reg, &rval);
> +	if (ret)
> +		return ret;
> +
> +	if (clr)
> +		wval = rval & ~in_bits;
> +	else
> +		wval = rval | in_bits;
> +	if (rval != wval)
> +		ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +						reg, wval);
> +	return ret;
> +}
> +
> +static int s2500_init(struct s2500_info *priv)
> +{
> +	u32 val;
> +	int ret;
> +
> +	/* Configure MAC-PHY's behavior */
> +	ret = oa_tc6_tx_credit_threshold_set(priv->tc6,
> +					     OA_TC6_CONFIG0_TXCTHRESH_8);
> +	if (ret)
> +		return ret;
> +
> +	/* Program the source MAC address into the device */
> +	ret = s2500_set_ucast_filter(priv, priv->ndev->dev_addr);
> +	if (ret)
> +		return ret;
> +
> +	val = S2500_MAC_CTRL_ADRF | S2500_MAC_CTRL_FCSA;
> +
> +	return s2500_mac_ctrl_modify_bits(priv, val, false);
> +}
> +
> +static void s2500_shutdown(struct s2500_info *priv)
> +{
> +	u32 val = S2500_MAC_CTRL_TXEN | S2500_MAC_CTRL_RXEN;
> +	struct net_device *ndev = priv->ndev;
> +
> +	netif_stop_queue(ndev);
> +	phy_stop(ndev->phydev);
> +
> +	s2500_mac_ctrl_modify_bits(priv, val, true);
> +}
> +
> +static int s2500_set_promiscuous_mode(struct s2500_info *priv,
> +				      unsigned int rx_flags)
> +{
> +	u32 val = S2500_MAC_CTRL_ADRF;
> +	bool clr = false;
> +
> +	if (rx_flags & IFF_PROMISC)
> +		clr = true;
> +	return s2500_mac_ctrl_modify_bits(priv, val, clr);
> +}
> +
> +static int s2500_clear_mcast_filters(struct s2500_info *priv)
> +{
> +	int i, ret;
> +	u16 addr;
> +
> +	for (i = 1; i <= S2500_N_MCAST_FILTERS; i++) {
> +		addr = S2500_REG_MAC_ADDRFILTH(i);
> +		ret = oa_tc6_write_register_mms(priv->tc6, OA_TC6_MAC_MMS1,
> +						addr, 0);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int s2500_set_multicast_mode(struct s2500_info *priv,
> +				    unsigned int rx_flags,
> +				    struct netdev_hw_addr_list *mc)
> +{
> +	struct netdev_hw_addr *ha;
> +	u8 mms = OA_TC6_MAC_MMS1;
> +	int i, ret = 0;
> +	int mc_count;
> +	u16 addr;
> +	u32 val;
> +
> +	mc_count = netdev_hw_addr_list_count(mc);
> +
> +	if ((rx_flags & (IFF_PROMISC | IFF_ALLMULTI)) ||
> +	    mc_count > S2500_N_MCAST_FILTERS) {
> +		/* Disable multicast filter */
> +		ret = s2500_mac_ctrl_modify_bits(priv,
> +						 S2500_MAC_CTRL_MCSF,
> +						 true);
> +		if (ret)
> +			return ret;
> +
> +		/* Accept all multicasts */
> +		addr = S2500_REG_MAC_ADDRMASKL(1);
> +		ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +						addr, 0);
> +		if (ret)
> +			return ret;
> +
> +		addr = S2500_REG_MAC_ADDRMASKH(1);
> +		ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +						addr, S2500_ADDR_IG_BIT);
> +		if (ret)
> +			return ret;
> +
> +		addr = S2500_REG_MAC_ADDRFILTL(1);
> +		ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +						addr, 0);
> +		if (ret)
> +			return ret;
> +
> +		val = S2500_MAC_ADDRFILT_ENABLE | S2500_ADDR_IG_BIT;
> +		addr = S2500_REG_MAC_ADDRFILTH(1);
> +		ret = oa_tc6_write_register_mms(priv->tc6, mms,
> +						addr, val);
> +	} else if (mc_count == 0) {
> +		/* Enable multicast filter */
> +		ret = s2500_mac_ctrl_modify_bits(priv,
> +						 S2500_MAC_CTRL_MCSF,
> +						 false);
> +		if (ret)
> +			return ret;
> +
> +		/* Disable filters */
> +		ret = s2500_clear_mcast_filters(priv);
> +	} else {
> +		/* Disable multicast filter */
> +		ret = s2500_mac_ctrl_modify_bits(priv,
> +						 S2500_MAC_CTRL_MCSF,
> +						 true);
> +		if (ret)
> +			return ret;
> +
> +		/* Disable filters */
> +		ret = s2500_clear_mcast_filters(priv);
> +		if (ret)
> +			return ret;
> +
> +		/* Slot 0 holds the unicast MAC, multicast starts at 1 */
> +		i = 1;
> +		netdev_hw_addr_list_for_each(ha, mc) {
> +			ret = s2500_set_mcast_filter(priv, i++, ha->addr);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +	return ret;
> +}
> +
> +static int s2500_set_rx_mode(struct net_device *ndev,
> +			     struct netdev_hw_addr_list *uc,
> +			     struct netdev_hw_addr_list *mc)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +	int ret;
> +
> +	ret = s2500_set_promiscuous_mode(priv, ndev->flags);
> +	if (ret)
> +		return ret;
> +
> +	return s2500_set_multicast_mode(priv, ndev->flags, mc);
> +}
> +
> +static int s2500_set_mac_address(struct net_device *ndev, void *p)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +	struct sockaddr *addr = p;
> +	int ret;
> +
> +	ret = eth_prepare_mac_addr_change(ndev, p);
> +	if (ret)
> +		return ret;
> +
> +	ret = s2500_set_ucast_filter(priv, addr->sa_data);
> +	if (ret)
> +		return ret;
> +
> +	eth_commit_mac_addr_change(ndev, p);
> +	return 0;
> +}
> +
> +static netdev_tx_t s2500_start_xmit(struct sk_buff *skb,
> +				    struct net_device *ndev)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +
> +	return oa_tc6_start_xmit(priv->tc6, skb);
> +}
> +
> +static void s2500_stats_work(struct work_struct *work)
> +{
> +	struct s2500_info *priv = container_of(to_delayed_work(work),
> +					       struct s2500_info, stats_work);
> +
> +	s2500_update_stats(priv, NULL);
> +	schedule_delayed_work(&priv->stats_work,
> +			      msecs_to_jiffies(S2500_STATS_WORK_PERIOD_MS));
> +}
> +
> +static int s2500_open(struct net_device *ndev)
> +{
> +	unsigned long delay = msecs_to_jiffies(S2500_STATS_WORK_PERIOD_MS);
> +	unsigned long ttl = msecs_to_jiffies(S2500_STATS_CACHE_PERIOD_MS);
> +	struct s2500_info *priv = netdev_priv(ndev);
> +	u32 val;
> +	int ret;
> +
> +	phy_start(priv->ndev->phydev);
> +
> +	val = S2500_MAC_CTRL_TXEN | S2500_MAC_CTRL_RXEN;
> +	ret = s2500_mac_ctrl_modify_bits(priv, val, false);
> +	if (!ret) {
> +		netif_start_queue(priv->ndev);
> +		priv->stats_last_update = jiffies - ttl;
> +		schedule_delayed_work(&priv->stats_work, delay);
> +	} else {
> +		phy_stop(priv->ndev->phydev);
> +	}
> +	return ret;
> +}
> +
> +static int s2500_stop(struct net_device *ndev)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +
> +	cancel_delayed_work_sync(&priv->stats_work);
> +	s2500_shutdown(priv);
> +	return 0;
> +}
> +
> +static int s2500_hwtstamp_get(struct net_device *ndev,
> +			      struct kernel_hwtstamp_config *k_cfg)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +
> +	oa_tc6_hwtstamp_get(priv->tc6, k_cfg);
> +	return 0;
> +}
> +
> +static int s2500_hwtstamp_set(struct net_device *ndev,
> +			      struct kernel_hwtstamp_config *cfg,
> +			      struct netlink_ext_ack *extack)
> +{
> +	struct s2500_info *priv = netdev_priv(ndev);
> +
> +	return oa_tc6_hwtstamp_set(priv->tc6, cfg);
> +}
> +
> +static const struct net_device_ops s2500_netdev_ops = {
> +	.ndo_open              = s2500_open,
> +	.ndo_stop              = s2500_stop,
> +	.ndo_start_xmit        = s2500_start_xmit,
> +	.ndo_set_mac_address   = s2500_set_mac_address,
> +	.ndo_set_rx_mode_async = s2500_set_rx_mode,
> +	.ndo_get_stats64       = s2500_get_stats64,
> +	.ndo_eth_ioctl         = phy_do_ioctl_running,
> +	.ndo_hwtstamp_get      = s2500_hwtstamp_get,
> +	.ndo_hwtstamp_set      = s2500_hwtstamp_set,
> +};
> +
> +static int s2500_probe(struct spi_device *spi)
> +{
> +	struct oa_tc6_quirks tc6_quirks = {
> +		.quirk_flags = OA_TC6_CONFIG_RX_CUT_THROUGH,
> +		.vend1_mms = S2500_VS_MMS12,
> +	};
> +	struct device *dev = &spi->dev;
> +	struct net_device *ndev;
> +	struct s2500_info *priv;
> +	int ret;
> +
> +	if (!spi->irq)
> +		return dev_err_probe(dev, -ENODEV, "Missing interrupt\n");
> +
> +	ndev = devm_alloc_etherdev(dev, sizeof(struct s2500_info));
> +	if (!ndev)
> +		return -ENOMEM;
> +
> +	priv = netdev_priv(ndev);
> +	priv->ndev = ndev;
> +	priv->spi = spi;
> +	priv->dev = dev;
> +
> +	SET_NETDEV_DEV(ndev, dev);
> +
> +	mutex_init(&priv->ptp_adj_lock);
> +	mutex_init(&priv->stats_mutex);
> +	spin_lock_init(&priv->stats_lock);
> +	INIT_DELAYED_WORK(&priv->stats_work, s2500_stats_work);
> +	ndev->irq = spi->irq;
> +
> +	/* Ensures that the first read is not from the cache. */
> +	priv->stats_last_update = jiffies -
> +		msecs_to_jiffies(S2500_STATS_CACHE_PERIOD_MS);
> +
> +	spi_set_drvdata(spi, priv);
> +
> +	ndev->netdev_ops = &s2500_netdev_ops;
> +	ndev->ethtool_ops = &s2500_ethtool_ops;
> +	ndev->if_port = IF_PORT_10BASET;
> +	ndev->priv_flags |= IFF_LIVE_ADDR_CHANGE;
> +
> +	priv->tc6 = oa_tc6_init(spi, ndev, &tc6_quirks);
> +	if (IS_ERR(priv->tc6))
> +		return dev_err_probe(dev, PTR_ERR(priv->tc6),
> +				     "OA TC6 init failed\n");
> +
> +	ret = device_get_ethdev_address(priv->dev, ndev);
> +	if (ret)
> +		ret = s2500_read_mac_from_nvmem(priv);
> +
> +	if (ret) {
> +		eth_hw_addr_random(ndev);
> +		dev_warn(&spi->dev, "Using random MAC address %pM\n",
> +			 ndev->dev_addr);
> +	}
> +
> +	ret = s2500_init(priv);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "Failed to initialize device\n");
> +		goto err_tc6_exit;
> +	}
> +
> +	/* Configure PTP as S2500 supports it */
> +	ret = s2500_ptp_register(priv);
> +	if (ret)
> +		goto err_tc6_exit;
> +
> +	ret = register_netdev(ndev);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "Failed to register netdev\n");
> +		oa_tc6_ptp_unregister(priv->tc6);
> +		goto err_tc6_exit;
> +	}
> +
> +	return 0;
> +
> +err_tc6_exit:
> +	oa_tc6_exit(priv->tc6);
> +	return ret;
> +}
> +
> +static void s2500_remove(struct spi_device *spi)
> +{
> +	struct s2500_info *priv = spi_get_drvdata(spi);
> +
> +	unregister_netdev(priv->ndev);
> +	oa_tc6_ptp_unregister(priv->tc6);
> +	oa_tc6_exit(priv->tc6);
> +}
> +
> +static const struct of_device_id s2500_of_match[] = {
> +	{ .compatible = "onnn,s2500" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, s2500_of_match);
> +
> +static const struct spi_device_id s2500_ids[] = {
> +	{ "s2500" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(spi, s2500_ids);
> +
> +static struct spi_driver s2500_driver = {
> +	.driver = {
> +		.name = DRV_NAME,
> +		.of_match_table = s2500_of_match,
> +	},
> +	.probe = s2500_probe,
> +	.remove = s2500_remove,
> +	.id_table = s2500_ids,
> +};
> +module_spi_driver(s2500_driver);
> +
> +MODULE_AUTHOR("Selvamani Rajagopal <selvamani.rajagopal@onsemi.com>");
> +MODULE_AUTHOR("Piergiorgio Beruto");
> +MODULE_DESCRIPTION("onsemi MACPHY ethernet driver");
> +MODULE_LICENSE("GPL");

[Severity: Low]
By the time s2500_ptp_register() runs, oa_tc6_init() has already
requested the threaded IRQ and woken oa_tc6_macphy_threaded_irq().
Can that thread race with the update of tc6->ptp_clock here?

oa_tc6_process_extended_status() reads tc6->ptp_clock without a lock
or READ_ONCE() to compute ts_valid. oa_tc6_ptp_register() stores the
return value of ptp_clock_register() straight into tc6->ptp_clock and
only then checks IS_ERR().

If registration fails, the field briefly holds a non-NULL ERR_PTR
until it is reset to NULL. During that window the IRQ thread can see
ts_valid as true, read the TTSC registers and call
oa_tc6_events_handle(), even though no PHC was registered.

Teardown has the same ordering problem. The register_netdev() error
path in s2500_probe() and s2500_remove() both call
oa_tc6_ptp_unregister() first. That clears tc6->ptp_clock with a
plain store before oa_tc6_exit() gets to disable_irq(), so the IRQ
thread is still live while the field changes.

The IRQ path only tests the pointer for NULL and never dereferences
it, so this should not crash. KCSAN will flag it, though, and the
failed probe path can briefly behave as if timestamping were enabled.

oa_tc6_ptp_register() is added earlier in this series and s2500 is
its only user. Would it be cleaner to assign ptp_clock_register() to
a local and publish it with WRITE_ONCE() only on success, paired with
READ_ONCE() in oa_tc6_process_extended_status()? Alternatively, could
the IRQ be disabled before oa_tc6_ptp_unregister() on the remove and
error paths?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-s2500-mac-phy-support-v14-0-75475944266b%40onsemi.com
