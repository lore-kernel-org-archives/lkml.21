Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070265;
	b=b5180EMfQjZ7/1LHZlMTPC7BKWDdZjVptzEVcn3j8sKvw6mfOsPSQsbxMGBdX+1I0+2n
	 4TNtdg/jjC7YDZokwZ1wEn6cAz9UvZmlEa6bMlv4pzMzuicWUx5Nv3gu2RU5ILuPB1qNc
	 fvGwA8KXX6kcOXqBUvoX8jNgoKq7aRJUkuMK1Xzak750QUY6z7VdJTvANneG9mY0A9K1P
	 3ctxXBIWjxp0RWnw2bH/GwqIsdIVxGtgsE7uyadPheiAxXpLFpRKkZe6kZ1ZKcO4cb9mm
	 2+33G9dbR68Uzd+X/gYOkMn0wpXKCibThtYtwcMeBQ1daB2FqhU08zGWzII+56FKynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070265;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=A9KVhf7ztjomk39y0IlwWaTGOVrx06Q6foKB2QW9/To=;
	b=OzVQIsCF1Im6mRG7Yv1L8qRnNLu3MExA2WgZ3zsSTTx0Dr80o8yxZiJ0UvL8yOiXfFd7
	 g64kf/JHiT9WIn6t/W1Erfe/zbj+hjDikyc9HTKF8BanPAm+Et1Yra3OOzPjnh+HQvBD/
	 rpPgH86A6hzZE4Ywtqhav58s1E4nDexKNzXqLl3Q3Jqsbw8HcYvJ/C80NXk8GAsZXZWRu
	 UicLNC80KM++UpQD2FB0umT1DOVcBRPikzMeJwCMbdFGuR6G1sIY9T/AWQpx/T9n0dRVF
	 Xa6ngQNfjClGUq7FD+izVF18zZBzVaf9NfzVta7koybUcxGbPtkT8W24KVviTz46o6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eW3CoqOg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0793E606A31D;
	Sat, 12 Dec 2026 10:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eW3CoqOg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C682A1F00936;
	Sat, 12 Dec 2026 10:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070264;
	bh=A9KVhf7ztjomk39y0IlwWaTGOVrx06Q6foKB2QW9/To=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eW3CoqOgqD6um8sMebG3Jq2HB8d5KSLoFZeryLbx5GWrnfpoy2JFFDtESFZgoE1iG
	 19MrWPIWQuFUOnW224sMk8YcAgIV+vwxSq2JNcFRgsvUEyEyCKuK/dPGh30bjOCBYl
	 B4Ooi4dOb43jYPs/e4trEtinpHqOn2aNxcnKT6xRDW35Y6DRfGU8jFvyONlGJm0zo5
	 ZE2wL0Ra0B8v3kYcVSGt5WEmMwq5GBadSvBUUxHyLgS0dAQdXYNRBDHWKCcgVfcivi
	 Y0TiP1L3ls2Nb0qWmFH+fVfegrxL3SEYWv5wNbMPGRqrC33Ug8JEHbdlEiTlaW8vDf
	 JCvjeMPPF+mdg==
Subject: Re: [PATCH net-next v7 4/4] net: phy: realtek: add hardware
 timestamping for RTL8127a
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Sat, 12 Dec 2026 10:11:03 +0000
Message-ID: <179707026333.3148.737712823867872404@kernel.org>
In-Reply-To: <20261208092343.778-5-javen_xu@realsil.com.cn>
References: <20261208092343.778-5-javen_xu@realsil.com.cn>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 5 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] rtl8127a_ptp_remove() tears down the timestamper without
  synchronizing with the stack's lockless mii_timestamper callbacks, and…
- [Medium] rtl8127a_ptp_hwtstamp_set() leaks a runtime PM reference on
  the MAC (PCI) device.
- [Medium] TX completion in
  rtl8127a_ptp_tx_tstamp()/rtl8127a_ptp_egress_time() takes INSR.TX_TS…
- [Medium] The driver's comment in rtl8127a_ptp_hwtstamp_set() says the
  PTP block can be reset underneath it ("Reprogram the PTP block in case…
- [Medium] rtl8127a_ptp_rx_tstamp() issues the RX latch command and reads
  TRX_TS_TIME without checking any hardware indication that a timestamp…
- [Medium] The PHY latches a TX timestamp per message type for every
  PTPv2 UDP event frame, whether or not the skb asked for one, and the…
- [Low] The patch deletes the Kconfig help sentence "The clock operations
  return -EBUSY while the MAC is suspended, e.g. when there is no link."…
- [Low] ptp->tx_skb is published without a lock by smp_store_release() in
  rtl8127a_ptp_txtstamp(), which runs in xmit context and does not take…
- [Low] __rtl8127a_ptp_hwtstamp_enable() writes PTP_CTL as a whole word
  with an unnamed magic bit (RTL8127A_PTP_CTL_TYPE_3 | BIT(12), line…

--

net: phy: realtek: add hardware timestamping for RTL8127a

This commit registers a mii_timestamper for the RTL8127A internal PHY, so
the PHY can timestamp PTPv2 event messages over UDP in both directions.
Timestamps are read over MDIO from the PTP aux worker. RX frames are queued
until their timestamp has been read, and only one TX skb is tracked at a
time, with a 15 second timeout.

> diff --git a/drivers/net/phy/realtek/Kconfig b/drivers/net/phy/realtek/Kconfig
> index 46784461cbd80..e1f9caa622a0f 100644
> --- a/drivers/net/phy/realtek/Kconfig
> +++ b/drivers/net/phy/realtek/Kconfig
> @@ -19,9 +19,12 @@ config REALTEK_PHY_PTP
>  	depends on PTP_1588_CLOCK && NETWORK_PHY_TIMESTAMPING
>  	depends on !(REALTEK_PHY=y && PTP_1588_CLOCK=m)
>  	help
> -	  Optional PTP hardware clock support for the internal PHY of
> -	  RTL8127A. The clock is provided by the PHY itself. The clock
> -	  operations return -EBUSY while the MAC is suspended, e.g. when
> -	  there is no link.
> +	  Optional PTP hardware clock and hardware timestamping support
> +	  for the internal PHY of RTL8127A. The PHY registers a PTP clock
> +	  and timestamps PTPv2 event messages over UDP on behalf of the
> +	  MAC. It has to be selected as the hardware timestamp provider
> +	  with ethtool tsconfig.
> +	  THe hardware keeps only one timestamp per message type and
> +	  direction, so a single PTP application on the link is assumed.

[Severity: Low]
This isn't a bug, but there's a typo here: "THe hardware keeps".

The removed sentence said the clock operations return -EBUSY while the MAC
is suspended. The clock ops still behave that way. With this patch,
rtl8127a_ptp_hwtstamp_set() also returns -EBUSY from rtl8127a_ptp_pm_get()
while the MAC is runtime-suspended. r8169 suspends the MAC about 10 seconds
after carrier loss or interface down.

In that state, rtl8127a_ptp_do_aux_work() also delivers RX frames without
timestamps and drops any pending TX skb.

Should the help text still mention this limitation?

>  
>  endif # REALTEK_PHY
> diff --git a/drivers/net/phy/realtek/realtek_ptp.c b/drivers/net/phy/realtek/realtek_ptp.c
> index 49e3f0ed8417e..343ce0e0626cc 100644
> --- a/drivers/net/phy/realtek/realtek_ptp.c
> +++ b/drivers/net/phy/realtek/realtek_ptp.c

[ ... ]

> +static int __rtl8127a_ptp_hwtstamp_enable(struct rtl8127a_ptp *ptp,
> +					  bool enable)
> +{

[ ... ]

> +		ret = rtl8127a_ptp_write(ptp, RTL8127A_PTP_INSR, 0xffff);
> +		if (ret)
> +			return ret;
> +
> +		ret = rtl8127a_ptp_write(ptp, RTL8127A_PTP_CTL,
> +					 RTL8127A_PTP_CTL_TYPE_3 | BIT(12));
> +	} else {
> +		ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_INER,
> +					  RTL8127A_PTP_INT_RX_TS |
> +					  RTL8127A_PTP_INT_TX_TS, 0);
> +		if (ret)
> +			return ret;
>  
> -	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_CTL,
> -				  RTL8127A_PTP_CTL_EN, 0);
> +		ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_CTL,
> +					  RTL8127A_PTP_CTL_EN, 0);
> +	}
>  	if (ret)
> -		goto out;
> +		return ret;
>  
> -	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PHY_RST_CTL, 0,
> -				  RTL8127A_PHY_RST);
> -out:
> +	return rtl8127a_ptp_modify(ptp, RTL8127A_PHY_RST_CTL, 0,
> +				   RTL8127A_PHY_RST);
> +}

[Severity: Low]
What does BIT(12) select in RTL8127A_PTP_CTL? The enable path writes the
whole CTL word, which overwrites any other fields, while the disable path
only clears CTL_EN.

Without a named define, there is no way to check which wire formats the
block timestamps against the filters advertised in rtl8127a_ptp_ts_info().

Before this patch, RTL8127A_PHY_RST was only set at probe and remove. It is
now set on every on/off change requested through rtl8127a_ptp_hwtstamp_set(),
possibly with the link up, and nothing waits for it to complete or
self-clear.

Does setting this bit affect the link or the PHC?

Can the MDIO accesses that follow (the CTL_EN read in hwtstamp_set(), the
latch commands in the aux worker) run while the block is still in reset?

[ ... ]

> +static void rtl8127a_ptp_tx_complete(struct rtl8127a_ptp *ptp,
> +				     struct skb_shared_hwtstamps *hwts)
> +{
> +	struct sk_buff *skb = ptp->tx_skb;
> +
> +	ptp->tx_skb = NULL;
> +	clear_bit_unlock(RTL8127A_PTP_TX_IN_PROGRESS, &ptp->state);

[Severity: Low]
rtl8127a_ptp_txtstamp() publishes ptp->tx_skb with smp_store_release() and
does not take ptp->lock. Here the pointer is read and cleared with plain
accesses.

The same plain read appears in the runtime PM failure branch of
rtl8127a_ptp_do_aux_work() and in rtl8127a_ptp_remove():

    if (ptp->tx_skb)
        rtl8127a_ptp_tx_complete(ptp, NULL);

Holding ptp->lock does not exclude txtstamp(). Won't KCSAN report these as
data races with the marked store?

Would READ_ONCE()/WRITE_ONCE() here match the other accessors?

[ ... ]

> +	ret = rtl8127a_ptp_read(ptp, RTL8127A_PTP_INSR);
> +	if (ret < 0 || !(ret & RTL8127A_PTP_INT_TX_TS)) {
> +		mutex_unlock(&ptp->lock);
> +		return false;
> +	}
> +
> +	ret = rtl8127a_ptp_write(ptp, RTL8127A_PTP_INSR,
> +				 RTL8127A_PTP_INT_TX_TS);
> +	if (!ret)
> +		ret = rtl8127a_ptp_egress_time(ptp, ptp->tx_msgtype, &ts);

[Severity: Medium]
Can a stale INSR.TX_TS or TX_*_RDY bit be taken here as completion of the
tracked skb?

While enabled, the hardware timestamps every PTPv2 UDP event frame. That
includes frames sent while tx_type is OFF and RX is on, frames without
SKBTX_HW_TSTAMP, and frames that rtl8127a_ptp_txtstamp() dropped because
the TX slot was busy.

None of those frames clear INSR.TX_TS or the per-type RDY bit. Arming a new
skb in rtl8127a_ptp_txtstamp() doesn't clear them either. The timeout and
TX-off path above clears INSR but leaves RDY set. Switching tx_type from OFF
to ON while hw_enabled stays true reprograms nothing in
rtl8127a_ptp_hwtstamp_set().

rtl8127a_ptp_txtstamp() schedules the worker with delay 0, so the worker can
run before the frame has left the PHY. If both bits are stale for
tx_msgtype, rtl8127a_ptp_egress_time() passes its RDY poll at once.

Wouldn't skb_complete_tx_timestamp() then report an earlier packet's egress
time for this skb?

Now suppose the stale INSR bit came from a different message type.
egress_time() gives up after its 1000 us poll and the skb is dropped. The
real timestamp may arrive just after that, which leaves stale state behind
again.

rtl8127a_ptp_trx_ts_cmd() also does a read-modify-write of
RTL8127A_PTP_TRX_TS_STA, which writes the TX_*_RDY bits (12-15) back. If
those bits are write-1-to-clear, would an RX latch done earlier in the same
worker run wipe a pending TX ready flag?

[ ... ]

> +	mutex_lock(&ptp->lock);
> +	/* rtl8127a_ptp_hwtstamp_set() may have turned RX off meanwhile */
> +	if (!ptp->rx_enabled) {
> +		mutex_unlock(&ptp->lock);
> +		netif_rx(skb);
> +		return;
> +	}
> +
> +	ret = rtl8127a_ptp_trx_ts_cmd(ptp, RTL8127A_PTP_TRX_TS_SEL_RX |
> +					   FIELD_PREP(RTL8127A_PTP_TRX_TS_MSGTYPE,
> +						      msgtype) |
> +					   RTL8127A_PTP_TRX_TS_EXEC);
> +	if (!ret)
> +		ret = rtl8127a_ptp_read_time(ptp, RTL8127A_PTP_TRX_TS_TIME,
> +					     &ts);

[Severity: Medium]
How does rtl8127a_ptp_rx_tstamp() know that the hardware actually captured
an RX timestamp for this frame?

The TX path checks INSR.TX_TS and the per-type RDY bit. Here the latch
command and read_time() succeed regardless.

__rtl8127a_ptp_hwtstamp_enable() enables INER.RX_TS, but nothing ever reads
or acknowledges INSR.RX_TS, so that bit stays asserted.

rtl8127a_ptp_rxtstamp() accepts every frame that the classifier marks as
PTPv2 non-L2, including IPv6 and VLAN-tagged UDP. HWTSTAMP_FILTER_PTP_V2_L4_EVENT
covers IPv6 as well.

Suppose the block did not timestamp a frame, because the format is not
covered by RTL8127A_PTP_CTL_TYPE_3 | BIT(12) or because the block was reset
or disabled. Wouldn't the previous latch for that message type be delivered
as a valid hardware timestamp?

[ ... ]

> +	/* Only one TX timestamp can be pending at a time */
> +	if (test_and_set_bit_lock(RTL8127A_PTP_TX_IN_PROGRESS, &ptp->state))
> +		goto drop;

[Severity: Medium]
Can an unprivileged local process interfere with the PTP daemon through
this single slot?

Sending UDP to port 319 and requesting SOF_TIMESTAMPING_TX_HARDWARE need no
privilege. Such a process could keep claiming RTL8127A_PTP_TX_IN_PROGRESS
with PTPv2 event frames. The daemon's own TX timestamp requests would then
be dropped here.

The process doesn't even need to request timestamps. Its Sync or Delay_Req
frames overwrite the per-type latch between the daemon's frame egress and
the aux worker's MDIO read. rtl8127a_ptp_egress_time() does no sequenceId
check, so the daemon would get the other frame's egress time. Remote peers
can overwrite the RX latches in the same way.

The Kconfig help says a single PTP application on the link is assumed, but
nothing enforces that against other local senders. Is that acceptable for a
timestamping provider?

[ ... ]

> +	ret = rtl8127a_ptp_pm_get(ptp);
> +	if (ret)
> +		return ret;
> +
> +	switch (config->rx_filter) {
> +	case HWTSTAMP_FILTER_NONE:
> +		rx_enabled = false;
> +		break;
> +	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
> +	case HWTSTAMP_FILTER_PTP_V2_L4_SYNC:
> +	case HWTSTAMP_FILTER_PTP_V2_L4_DELAY_REQ:
> +		config->rx_filter = HWTSTAMP_FILTER_PTP_V2_L4_EVENT;
> +		rx_enabled = true;
> +		enable = true;
> +		break;
> +	default:
> +		return -ERANGE;
> +	}

[Severity: Medium]
Does this leak a runtime PM reference on the MAC device?

At this point rtl8127a_ptp_pm_get() has already raised the usage count of
phydev->mdio.bus->parent through pm_runtime_get_if_active(). The default
case returns without calling rtl8127a_ptp_pm_put().

Every other rx_filter takes this path, for example HWTSTAMP_FILTER_ALL,
PTP_V2_EVENT, PTP_V2_L2_EVENT or the PTPv1 filters. ptp4l with L2 transport
tries PTP_V2_L2_EVENT and then PTP_V2_EVENT, so each start would leak two
references. After the first leak, the MAC could never runtime-suspend
again.

Could the rx_filter switch move ahead of rtl8127a_ptp_pm_get(), the same way
the tx_type check does?

> +
> +	/* The hardware is either on or off, only reprogram it on a change */
> +	mutex_lock(&ptp->lock);
> +	/* Reprogram the PTP block in case it was reset meanwhile */
> +	if (enable && ptp->hw_enabled) {
> +		ret = rtl8127a_ptp_read(ptp, RTL8127A_PTP_CTL);
> +		if (ret < 0 || !(ret & RTL8127A_PTP_CTL_EN))
> +			ptp->hw_enabled = false;
> +		ret = 0;
> +	}

[Severity: Medium]
If the PTP block can be reset underneath the driver, what happens between
the reset and the next SIOCSHWTSTAMP or tsconfig request?

This is the only place a reset is detected. The driver has no config_init,
and the RTL8127A phy_driver entry uses rtlgen_resume, so nothing restores
CTL, INER and GEN_CFG after a reset or power cycle.

Until the next request, hw_enabled, tx_type and rx_enabled still say on,
and rtl8127a_ptp_hwtstamp_get() reports the cached config.

rtl8127a_ptp_rxtstamp() keeps diverting PTP frames to the worker.
rtl8127a_ptp_rx_tstamp() checks only ptp->rx_enabled before it latches
TRX_TS_TIME from the disabled block. Wouldn't that put a stale or zero value
into skb_hwtstamps()?

On TX, INSR.TX_TS never sets. Each tracked skb would then hold the single
slot for the full 15 second RTL8127A_PTP_TX_TIMEOUT, and every other TX
timestamp request in that window would be dropped.

[ ... ]

> @@ -378,11 +832,18 @@ void rtl8127a_ptp_remove(struct phy_device *phydev)
>  	if (!ptp)
>  		return;
>  
> +	phydev->mii_ts = NULL;
> +
> +	/* Also stops the aux worker */
>  	ptp_clock_unregister(ptp->clock);
>  
>  	if (!rtl8127a_ptp_pm_get(ptp)) {
>  		rtl8127a_ptp_hwtstamp_disable(ptp);
>  		rtl8127a_ptp_pm_put(ptp);
>  	}
> +
> +	if (ptp->tx_skb)
> +		rtl8127a_ptp_tx_complete(ptp, NULL);
> +	skb_queue_purge(&ptp->rx_queue);
>  	phydev->priv = NULL;
>  }

[Severity: High]
Is this teardown safe against the lockless mii_timestamper callbacks?

phydev->mii_ts is cleared with a plain store and there is no grace period.
rtl8127a_ptp_rxtstamp() or rtl8127a_ptp_txtstamp() may already be running
from NAPI or xmit. Some possible interleavings:

  - A callback calls ptp_schedule_worker(ptp->clock, 0) after
    ptp_clock_unregister() has destroyed the kworker.

  - txtstamp() has done test_and_set_bit_lock() but not yet
    smp_store_release(). remove() sees tx_skb == NULL, and the skb
    published afterwards is leaked.

  - rxtstamp() queues an skb after skb_queue_purge(), and that skb is
    leaked.

  - rtl8127a_ptp_hwtstamp_set() completes tx_skb under ptp->lock while
    remove() completes the same skb without the lock, so it is freed
    twice.

  - Callbacks that are still running after devm frees ptp touch freed
    memory.

There is also a second problem. phy_remove() calls drv->remove() without
calling phy_detach(), and phy_detach() is the only place that clears
dev->hwprov. This PHY has to be selected through tsconfig, so dev->hwprov
points at it.

If the PHY driver is unbound through sysfs while r8169 is attached,
skb_defer_rx_timestamp() would still take the hwprov path:

net/core/timestamping.c:skb_defer_rx_timestamp() {
    ...
	mii_ts = phydev->mii_ts;
	if (likely(mii_ts->rxtstamp))
		return mii_ts->rxtstamp(mii_ts, skb, type);
    ...
}

Wouldn't every PTP frame received after that, including frames from the
link partner, dereference a NULL mii_ts?

dp83640 uses a similar remove pattern, so this may be a wider phylib
limitation. This patch makes it reachable for RTL8127A, though.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208092343.778-1-javen_xu%40realsil.com.cn
