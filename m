Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402292;
	b=mQEUyQI2cfB8IzLP19shJBgWbA41KZmeXQ3cH4cTFdqQSoej2Xd9yVb9zUQ3Otah8yju
	 y24xZ3qcDY+UzeFlsutrk3VC6tiAAVb3sjc599uBcX3hrL9oTzvwrphWWjrd8DTuhD1Ki
	 w3eqxZ9S/T7i8lepiuLKPJrpx4JNg0EjY3nYOxv0a7KZkFr124A28t+ATGTLPCsgIN14y
	 ejfvhtC6arkn12G7vs9sEmXaiRdXsGxjkT6NXvgRJ8HlJS2A5j4nQANwt+aS66xt7su+B
	 uKyN+vySleAQwhH2LOVLJ7qtTSfdN9rrT9Bc2/I/HZsJe9wb6Xg3jn3eE/bDmnAjXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402292;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5SJj+53LF6LsqqOkMT7wimjPtVFJ+H7ndAuQpFniyGQ=;
	b=jTPjEmZNmRgRJR8j2MtPM/q5vNuEiR2BuuJ0kBuSw47gBZXOzETBizlktpKsObR3/kEF
	 8ADVBTP2TqH5sqJAM4PNAzczTs/bkRhe3SwqS2v75t2Ty+sKX3WHExJeYupKpqUR0eAif
	 iHSn0o+i3SzSxOQPkayorYC73voh9o95vlcDFzMcYBEYrmOIWYuVTMrR6RorwHQO3j6xL
	 1JPSB3vtY9anFD6GOOo0w6u7QsEpTlFs21YDGegKTaMZ8ngBeJYWcuiIHhnV6k3coV85K
	 Y9JOMRdMKf9eSB020T0KNTsrem9Xg/DPNR2wJvJNHA5OfxNpWxtVTtt0f/c9ECnTm+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRwlgnnY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D27606A31D;
	Wed, 16 Dec 2026 06:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRwlgnnY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0161F00936;
	Wed, 16 Dec 2026 06:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402291;
	bh=5SJj+53LF6LsqqOkMT7wimjPtVFJ+H7ndAuQpFniyGQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BRwlgnnYEW32VsCpFyCVQVA57E9lqouubO45alw4mmQ9DQ5QZ91tXMHD+LyT1VG1A
	 xQRVSev4TjtM3+X2spk4y4zJGbrRQQGVS87sLzzeWaErnIX287HeYRWJ07KGJUUwkd
	 witk1LOWIifnxotxks9iSJ6OF7MWmq1kKA0F5VzalQZj/b++YBJ2ItQBHkvnyy5kRA
	 zus6S2sW5I422b7IH0RsbZRjvXks+Bxzg4KV9oxfbSmt/jlyj/jVOauj5m4MWxDLVj
	 S1Cm7dhpfZFjhvAiZGnLRV6iCLWnm9E6bMSYCOC9WuL5kuNmnFBxBXxtEDq4FNOev/
	 i4ZnEOWWBV4Ow==
Subject:
 Re: [PATCH net-next v7 3/3] net: phy: acx00: report receive statistics
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 willemb@google.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, o.rempel@pengutronix.de,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 06:24:50 +0000
Message-ID: <179740229038.3136.10514736308703237162@kernel.org>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] acx00_ephy_resume() (drivers/net/phy/xpowers/acx00.c) clears
  priv->stats_active and priv->stats_valid unconditionally, without…
- [Low] In __acx00_ephy_update_stats() (drivers/net/phy/xpowers/acx00.c),
  the `elapsed_ms < ACX00_STATS_MAX_INTERVAL_MS` (320 s) cutoff and the…

--

net: phy: acx00: report receive statistics

This commit makes the AC200/AC300 PHY report its receive frame, byte and
CRC-error counters through the get_phy_stats and update_stats callbacks.
Counters are sampled under state_lock, with checks for wraps and for
deltas that are too large for the elapsed time. Baselines are invalidated
across reset, power-off and resume, and the software totals are kept.

> diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/acx00.c
> index cee6c7ff0278e..1527f6c591573 100644
> --- a/drivers/net/phy/xpowers/acx00.c
> +++ b/drivers/net/phy/xpowers/acx00.c

[ ... ]

> @@ -110,6 +147,149 @@ static int acx00_ephy_write_page(struct phy_device *phydev, int page)

[ ... ]

> +static int __acx00_ephy_update_stats(struct phy_device *phydev)
> +{

[ ... ]

> +	for (i = 0; i < ACX00_NUM_STATS; i++) {
> +		s64 elapsed_ms;
> +		u64 count;
> +		u64 delta;
> +		u64 max_delta;
> +
> +		if (!(valid & BIT(i)))
> +			continue;
> +		count = counts[i];
> +
> +		/* Include sleep and read time; unseen cycles cannot be recovered. */
> +		elapsed_ms = ktime_ms_delta(now, priv->stats_start[i]);
> +		if ((priv->stats_valid & BIT(i)) &&
> +		    elapsed_ms < (s64)ACX00_STATS_MAX_INTERVAL_MS) {
> +			if (count < priv->stats_last[i])
> +				count += i == ACX00_STAT_RX_BYTES ?
> +					ACX00_RX_BYTES_WRAP : BIT_ULL(32);
> +			delta = count - priv->stats_last[i];
> +			max_delta = (u64)(elapsed_ms + 1) * ACX00_RX_COUNTER_RATE;

[Severity: Low]
Should the 320 second cutoff and the byte-rate max_delta bound also apply
to the frame and CRC-error counters?

ACX00_STATS_MAX_INTERVAL_MS comes from ACX00_RX_BYTES_WRAP. The commit
message describes the rule as a byte-counter property:

  "After 320 seconds an entire byte-counter cycle could have gone unseen,
  so start a new interval instead."

The RxFrames and RxErrors counters wrap at 2^32. At 100 Mb/s, at most
about 148,810 frames per second can arrive, so those counters take hours
to wrap. When the gap between samples is longer than 320 seconds, their
deltas could still be recovered, but they are dropped and the baseline
is replaced.

One way to hit this is system sleep with WoL enabled and without
MAC-managed PM. mdio_bus_phy_may_suspend() returns false, so
mdio_bus_phy_suspend() only calls phy_stop_machine().
mdio_bus_phy_resume() then jumps to no_resume, so neither driver callback
runs and stats_valid survives.

If the sleep lasts more than 320 seconds of boottime, everything counted
during the sleep is lost from RxFrames and RxErrors, not only from
RxOctets.

The comment on ACX00_RX_COUNTER_RATE says the per-byte event bound is
deliberately conservative. Could the commit message and the code agree on
which counters this rule covers?

> +			/* Keep the last accepted baseline across an invalid sample. */
> +			if (delta >= ACX00_RX_BYTES_WRAP || delta > max_delta)
> +				continue;
> +			priv->stats[i] += delta;
> +		}

[ ... ]

> @@ -534,6 +733,9 @@ static int acx00_ephy_resume(struct phy_device *phydev)
>  	int ret;
>  
>  	mutex_lock(&priv->state_lock);
> +	/* WoL can keep the PHY counting while phylib polling is stopped. */
> +	priv->stats_active = false;
> +	priv->stats_valid = 0;
>  	ret = __acx00_ephy_power_on_and_resume(phydev);

[Severity: Medium]
With WoL enabled, can this lose the counts gathered since the last poll?

The driver does not set PHY_ALWAYS_CALL_SUSPEND, so phy_suspend() returns
early when WoL is enabled:

drivers/net/phy/phy_device.c:phy_suspend() {
    ...
	if (phydev->wol_enabled && !(phydrv->flags & PHY_ALWAYS_CALL_SUSPEND))
		return -EBUSY;
    ...
}

On ifdown, phy_stop()->_phy_state_machine_post_work()->phy_suspend()
never reaches acx00_ephy_suspend(). That means
acx00_ephy_snapshot_stats() and acx00_ephy_control_power_off() don't run
either. The PHY stays powered and keeps counting, and the baseline from
the last poll is still valid.

On ifup, phy_start()->__phy_resume()->acx00_ephy_resume() clears
stats_valid before taking any sample. The ac200/ac300 power_on() returns
early when the block is already powered, so the hardware counters are not
reset. However, __acx00_ephy_config_init() then sets a new baseline with
stats_valid == 0, so nothing is added to priv->stats[].

Everything received between the last poll and resume would then be
missing from RxFrames, RxOctets and RxErrors, including traffic that
arrived while the interface was down. MAC-managed PM with WoL (phy_stop()
on suspend, phy_start() on resume) seems to take the same path.

The elapsed_ms cutoff and the max_delta bound in
__acx00_ephy_update_stats() already handle long gaps in polling. Would
calling __acx00_ephy_update_stats() here, before clearing stats_active
and stats_valid, keep these counts? On the normal power-off path it would
do nothing, because stats_active is already false there.

This also seems to contradict the commit message:

  "Take a best-effort snapshot before suspend. Invalidate baselines
  before reset or power-off and establish new ones on initialization and
  resume, preserving the totals across these transitions."

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669%40gmail.com
