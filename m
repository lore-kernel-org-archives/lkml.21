Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522146;
	b=qx8inJUSRs8j6NAG8Dc99/53BYTM83aiL+bwLsQoz/VxetEKUunrg9ltr5/3FothgTWW
	 4pA/+A7vaQs0n4pXDNPk0Y9BDy6KZ40PjLSjX8POV+5QX9ucmhAos4/ZbULxqWjc2akV4
	 QVqM29/CjHFIueJk+FlBnEZ17LFFi6+qayPG1gYWci2/X4YXCjWZS3hXBEFyjPUDGhIRI
	 dQhF/rOHAOo/FkEC8Tu8YpzTRlc/VPIou4gTKBKJzb/fWwJENQK8zyn0FKKwN/3joxZ+W
	 q6iBV7vBIFw+tZArR84FZdoUBfPvfIamCYuq/5NIN34b58ofYF91HwN3UBApzx7sIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522146;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TGK7u6qLqD1eN5ad57WiHc8NaHlOsnDi2S0MwI6k258=;
	b=3sQQL/tBnxIJfFpZzwlZMmCgkJYtcq/gIK2EDW71LJxA7wSJ17UC9B1ZAiySeL5UCbSR
	 RlGga4cS03b2Nee/+JpORuhVBcADFQAD0AEhK2pb/3x1fnQwg/JAQbadl/XgM2nMi59uA
	 10HJXso79gba9LdvNaWukwj2J/hGROgnGiZh5Dwh3cEUXO2Z3dIh/E9b8Y7gxs7ljas6b
	 2YdZm1bF2vSfIPMNXxxPrB210txJs4RZqkhFuLRfO94/qiVjW7ZcSp0Q9b3i7PRHlKUVm
	 0Mu1mdJLTZUguEEtfPBY+QbDXAQOJekXOk/xeDiezsnCrrbbKeOGWDUtzmnFzPh6ATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXA4bR1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6DD606A338;
	Thu, 17 Dec 2026 15:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXA4bR1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9A31F000D9;
	Thu, 17 Dec 2026 15:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522146;
	bh=TGK7u6qLqD1eN5ad57WiHc8NaHlOsnDi2S0MwI6k258=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WXA4bR1tjKEfWP8CtHYz0er6XdpX4n6T8bcNTYjLhpvDnvnZtGtk7w1S2DthWYyf8
	 9VLb5d0shr71mbLSTI4Jc4b/SN0amXXL8YRFeyRof0lVmuYouuGSiJTl/EdaUOfBr6
	 Cr8bYa7q45cEBv3O33iAL++8oprjaisXxstx+0Km8te6RS71gvKlj6uFfjiPz+aF2n
	 RRWvLXKmglPoQ3n5zwpgZK/fiJSDSflAH+xYjAACRSn3+9kRIlX3fTNN0B3cHfT7Ap
	 M7dzG4bjhGSSoxTujdGPJLNYEr0uY+TW9xp3Od5Zwj8sFZnzngjgbM+UuthFSKjoq7
	 CrPBfNKFOy3XA==
Subject: Re: [PATCH net-next v8 4/4] net: phy: realtek: add hardware
 timestamping for RTL8127a
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Thu, 17 Dec 2026 15:42:25 +0000
Message-ID: <179752214503.3147.15923355439867026994@kernel.org>
In-Reply-To: <20261214064136.617-5-javen_xu@realsil.com.cn>
References: <20261214064136.617-5-javen_xu@realsil.com.cn>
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

- [High] Clearing mii_ts in rtl8127a_ptp_remove() leaves a NULL
  dereference on the hwprov path.
- [Medium] Timestamping state is only resynchronised with the hardware
  when userspace calls hwtstamp_set() again.
- [Medium] rtl8127a_ptp_tx_tstamp() reads every -ETIMEDOUT from
  rtl8127a_ptp_egress_time() as "Stale TX_TS from another message type;…
- [Medium] Each received event message gets whatever value currently sits
  in the PHY's per-message-type RX latch, with no check that it belongs…
- [Medium] The TX path treats the per-message-type RDY bits (12-15) in
  RTL8127A_PTP_TRX_TS_STA as proof that the pending skb's timestamp was…
- [Medium] Every runtime timestamping on/off change made through
  rtl8127a_ptp_hwtstamp_set() now goes through…
- [Low] rtl8127a_ptp_tx_complete() clears ptp->tx_skb with a plain store
  (`ptp->tx_skb = NULL;`, line 450).
- [Low] This patch removes the Kconfig help sentence "The clock
  operations return -EBUSY while the MAC is suspended, e.g. when there…
- [Low] The enable path in __rtl8127a_ptp_hwtstamp_enable() sets both
  RTL8127A_PTP_INT_RX_TS and RTL8127A_PTP_INT_TX_TS in INER and turns on…

--

net: phy: realtek: add hardware timestamping for RTL8127a

This patch registers a mii_timestamper for the RTL8127A internal PHY so
that it can timestamp PTPv2 event messages over UDP in both directions.
The timestamps are read over MDIO from the PTP aux worker. RX frames are
queued until their timestamp has been read, and a single TX timestamp
can be pending at a time.

> diff --git a/drivers/net/phy/realtek/Kconfig b/drivers/net/phy/realtek/Kconfig
> index 46784461cbd80..c10673869a33c 100644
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
> +	  The hardware keeps only one timestamp per message type and
> +	  direction, so a single PTP application on the link is assumed.

[Severity: Low]
Was it intended to drop the sentence about -EBUSY while the MAC is
suspended? The limitation still applies. adjfine/adjtime/gettimex64/settime
still go through rtl8127a_ptp_pm_get() and return -EBUSY when
pm_runtime_get_if_active() fails.

The new rtl8127a_ptp_hwtstamp_set() has the same limitation, because it
calls rtl8127a_ptp_pm_get() before it looks at the request:

	ret = rtl8127a_ptp_pm_get(ptp);
	if (ret)
		return ret;

So while r8169 is runtime suspended (interface down or no link), every
SIOCSHWTSTAMP/tsconfig request fails with -EBUSY. That includes
TX_OFF/FILTER_NONE disable requests.

ethnl_set_tsconfig() first disables the current provider with a zero
config and aborts if that fails. Switching the provider away from this
PHY would therefore fail too.

Should the help text or the commit message still mention this?

[ ... ]

> @@ -171,31 +213,104 @@ static int rtl8127a_ptp_write_time(struct rtl8127a_ptp *ptp,
>  	return 0;
>  }
>  
> -static int rtl8127a_ptp_hwtstamp_disable(struct rtl8127a_ptp *ptp)
> +/* Latch the RX or TX timestamp of the given message type into the
> + * RTL8127A_PTP_TRX_TS_TIME registers.
> + */
> +static int rtl8127a_ptp_trx_ts_cmd(struct rtl8127a_ptp *ptp, u16 cmd)
>  {
>  	int ret;
>  
> -	mutex_lock(&ptp->lock);
> +	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_TRX_TS_STA,
> +				  RTL8127A_PTP_TRX_TS_SEL_RX |
> +				  RTL8127A_PTP_TRX_TS_MSGTYPE,
> +				  RTL8127A_PTP_TRX_TS_RD | cmd);

[Severity: Medium]
This read-modify-write only masks SEL_RX and MSGTYPE. Whatever TX RDY
bits (12-15) and EXEC were read back get written to TRX_TS_STA again.
How do those RDY bits behave?

rtl8127a_ptp_egress_time() treats the RDY bit for the message type as
proof that the pending skb was timestamped. Nothing ever clears these
bits, though. The enable path only writes 0xffff to INSR, and the "Clear
stale TX_TS" branch in rtl8127a_ptp_hwtstamp_set() only clears
INSR.TX_TS.

If RDY stays set until consumed, an old RDY from an earlier frame of the
same type could make egress_time() latch and report that earlier frame's
egress time. For example, the earlier frame may have gone out while only
RX timestamping was enabled, and a later frame of another event type then
raises the shared INSR.TX_TS.

If RDY is write-1-to-clear, an RX latch in rtl8127a_ptp_rx_tstamp() or
another latch command would clear a pending TX RDY here. The RDY poll
would then time out after INSR.TX_TS was already acknowledged, and the
skb would wait for the 15 second timeout.

If RDY clears itself when the latch is read, part of this would not
apply. Could the handling of these bits be made explicit?

[ ... ]

> +static int __rtl8127a_ptp_hwtstamp_enable(struct rtl8127a_ptp *ptp,
> +					  bool enable)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&ptp->lock);
>  
>  	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_SYNCE_CTL,
>  				  RTL8127A_PTP_SYNCE_EN, 0);
>  	if (ret)
> -		goto out;
> +		return ret;
>  
> -	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_INER,
> -				  RTL8127A_PTP_INT_RX_TS |
> -				  RTL8127A_PTP_INT_TX_TS, 0);
> -	if (ret)
> -		goto out;
> +	if (enable) {
> +		ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_INER, 0,
> +					  RTL8127A_PTP_INT_RX_TS |
> +					  RTL8127A_PTP_INT_TX_TS);

[Severity: Low]
INT_RX_TS is enabled here together with GEN_CFG.INT_CLR_MODE. After the
initial write of 0xffff to INSR, only INSR.TX_TS is ever acknowledged,
in rtl8127a_ptp_tx_tstamp(). rtl8127a_ptp_rx_tstamp() never reads or
clears INSR.RX_TS, and there is no PTP interrupt handler.

Does INSR.RX_TS then stay set from the first received event message
until timestamping is turned off? If this source is ORed into the PHY
interrupt output or a MAC status bit, could it cause spurious interrupts
or hide other events?

Is INT_RX_TS needed in INER at all?

[ ... ]

> -	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PHY_RST_CTL, 0,
> -				  RTL8127A_PHY_RST);
> -out:
> +	return rtl8127a_ptp_modify(ptp, RTL8127A_PHY_RST_CTL, 0,
> +				   RTL8127A_PHY_RST);
> +}

[Severity: Medium]
With this patch, every on/off change in rtl8127a_ptp_hwtstamp_set(),
including its error recovery path, ends up here. RTL8127A_PHY_RST (0xa640
bit 15) is now set at runtime with the link up, not only at probe and
remove.

If this bit resets the PHY datapath, as its name suggests, would starting
or stopping ptp4l drop the link and renegotiate it?

The bit is also only ever set and never cleared. If it does not clear
itself, later calls never produce a 0->1 edge. Would whatever it is meant
to apply then only take effect the first time?

[ ... ]

> +static void rtl8127a_ptp_tx_complete(struct rtl8127a_ptp *ptp,
> +				     struct skb_shared_hwtstamps *hwts)
> +{
> +	struct sk_buff *skb = ptp->tx_skb;
> +
> +	ptp->tx_skb = NULL;

[Severity: Low]
This is a plain store. rtl8127a_ptp_tx_tstamp() reads ptp->tx_skb with
smp_load_acquire() before it takes ptp->lock, and rtl8127a_ptp_hwtstamp_set()
can run tx_drop()->tx_complete() while the aux worker is doing that load.

In practice this is harmless, because the reader checks again under the
lock. The v8 changelog says the tx_skb data races were fixed, though.
Should this be WRITE_ONCE(ptp->tx_skb, NULL)?

[ ... ]

> +	ret = rtl8127a_ptp_write(ptp, RTL8127A_PTP_INSR,
> +				 RTL8127A_PTP_INT_TX_TS);
> +	if (!ret)
> +		ret = rtl8127a_ptp_egress_time(ptp, ptp->tx_msgtype, &ts);
> +	if (ret == -ETIMEDOUT) {
> +		/* Stale TX_TS from another message type; keep waiting */
> +		mutex_unlock(&ptp->lock);
> +		return false;
> +	}

[Severity: Medium]
rtl8127a_ptp_egress_time() can return -ETIMEDOUT from two different
polls. One is the per-type RDY poll. The other is the RD bit poll inside
rtl8127a_ptp_trx_ts_cmd(). Both use a 1 ms timeout.

Suppose the RDY poll succeeds but the RD poll of the latch command times
out. This path then assumes a stale TX_TS and returns false. INSR.TX_TS
has already been acknowledged at that point, so every later pass stops
here:

	if (ret < 0 || !(ret & RTL8127A_PTP_INT_TX_TS)) {
		mutex_unlock(&ptp->lock);
		return false;
	}

The latch is never tried again. Does the skb then wait for the full
RTL8127A_PTP_TX_TIMEOUT of 15 seconds? RTL8127A_PTP_TX_IN_PROGRESS stays
set during that time, so rtl8127a_ptp_txtstamp() would drop every other
TX timestamp request.

Other errors complete the skb right away. Should only a timeout of the
RDY poll mean "keep waiting"?

[ ... ]

> +	ret = rtl8127a_ptp_trx_ts_cmd(ptp, RTL8127A_PTP_TRX_TS_SEL_RX |
> +					   FIELD_PREP(RTL8127A_PTP_TRX_TS_MSGTYPE,
> +						      msgtype) |
> +					   RTL8127A_PTP_TRX_TS_EXEC);
> +	if (!ret)
> +		ret = rtl8127a_ptp_read_time(ptp, RTL8127A_PTP_TRX_TS_TIME,
> +					     &ts);
> +	mutex_unlock(&ptp->lock);
> +
> +	if (!ret)
> +		skb_hwtstamps(skb)->hwtstamp = timespec64_to_ktime(ts);

[Severity: Medium]
The value attached here is whatever the RX latch for that message type
holds when the aux worker gets to it. Nothing checks INSR.RX_TS, a ready
bit, or anything else that ties the latch to this skb.

The commit message and the Kconfig text describe the overwrite under a
single-PTP-application assumption. However, the PHY latches frames before
the MAC and the stack validate them. Any sender on the link can overwrite
the latch during the deferral window with frames that never reach the PTP
socket, for example:

  - frames with a bad UDP checksum or wrong destination
  - frames dropped by netfilter
  - frames rtl8127a_ptp_rxtstamp() rejects because the queue is at
    RTL8127A_PTP_RX_QUEUE_MAX, which the hardware still latched
  - multicast Delay_Req from other slaves arriving at a master

Could an unauthenticated sender on the link use this to change the
timestamp that a legitimate, even authenticated, PTP message carries to
userspace?

There is a second case. The classifier may accept encapsulations as PTPv2
L4 that the hardware does not timestamp, such as IPv6 or VLAN tagged
frames, which ts_info advertises through HWTSTAMP_FILTER_PTP_V2_L4_EVENT.
Would a stale latch value then be reported as valid?

Is there a way to check that a fresh timestamp was captured before using
it?

[ ... ]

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
This is the only place that detects a reset PTP block, and it only runs
when userspace calls hwtstamp_set() again. What happens to timestamping
between such a reset and the next request?

r8169 re-initialises the PHY on every rtl8169_up(), which covers open,
system resume and reset_work:

drivers/net/ethernet/realtek/r8169_main.c:rtl8169_init_phy() {
	phy_init_hw(tp->phydev);
	phy_resume(tp->phydev);
	r8169_hw_phy_config(tp, tp->phydev, tp->mac_version);
	...
	genphy_soft_reset(tp->phydev);
}

Nothing in the PHY driver reprograms the PTP block from config_init() or
resume. If CTL_EN, INER or GEN_CFG return to their reset values,
hw_enabled, rx_enabled and tx_type still say "on".

On RX, rtl8127a_ptp_rxtstamp() keeps queueing frames, and
rtl8127a_ptp_rx_tstamp() attaches whatever TRX_TS_TIME holds as a valid
hardware timestamp.

On TX, INSR.TX_TS never rises. Each pending skb waits the full 15
seconds and blocks all other TX timestamp requests until the next
SIOCSHWTSTAMP/tsconfig call.

Should the PTP block be restored from config_init() or
link_change_notify(), as earlier revisions of this series did?

[ ... ]

> @@ -382,11 +854,22 @@ void rtl8127a_ptp_remove(struct phy_device *phydev)
>  	if (!ptp)
>  		return;
>  
> +	WRITE_ONCE(phydev->mii_ts, NULL);
> +	/* Wait for in-flight NAPI/xmit rxtstamp()/txtstamp() callbacks */
> +	synchronize_rcu();

[Severity: High]
Can this lead to a NULL pointer dereference in the receive path? This
timestamper is not the default, so it is only reached through
dev->hwprov. On that path, skb_defer_rx_timestamp() does not check
mii_ts for NULL:

net/core/timestamping.c:skb_defer_rx_timestamp() {
	...
	hwprov = rcu_dereference(skb->dev->hwprov);
	if (hwprov) {
		...
		phydev = hwprov->phydev;
	...
	mii_ts = phydev->mii_ts;
	if (likely(mii_ts->rxtstamp))
		return mii_ts->rxtstamp(mii_ts, skb, type);
	...
}

Only phy_detach() clears dev->hwprov. phy_remove() calls drv->remove()
without detaching the PHY.

For r8169 there is no device link, because the MDIO bus parent is the
MAC's own PCI device. Unbinding the PHY driver through sysfs while r8169
is up would therefore leave hwprov pointing at this phydev with mii_ts
set to NULL. The next PTPv2/UDP frame received would then oops in NAPI
context.

TX has a similar window. skb_clone_tx_timestamp() checks mii_ts inside
classify() and then loads it again with a plain load:

	type = classify(skb);
	if (type == PTP_CLASS_NONE)
		return;

	mii_ts = phydev->mii_ts;
	if (likely(mii_ts->txtstamp)) {

A remove() that lands between the two loads gives the same NULL
dereference. synchronize_rcu() only waits for readers that are already
running. It does not make their two loads agree, so is the comment above
accurate?

phy_mii_ioctl(), __phy_hwtstamp_get() and __phy_hwtstamp_set() also check
phydev->mii_ts and then load it again, and remove() does not hold rtnl.

>  
> +	/* Also stops the aux worker */
>  	ptp_clock_unregister(ptp->clock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214064136.617-1-javen_xu%40realsil.com.cn
