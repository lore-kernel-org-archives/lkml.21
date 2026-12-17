Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522145;
	b=Rn6qXz1ByhtEXiWA4RhNwYS11kgpDi+09JbzIlBjtR/APp9YlJUyw0/vnqCURhp+VWzt
	 m0Zd3QrwOwyijHwG5x45NbH/4Ymvi3WsMP9362plVlDINOtsl6K0/oVvr3/tr8pgTlv8T
	 7Bcw+WLLK80YHD800x7acZvaBQ9nIazUs6aokTNshRZFS/c5x/CeoI+kn4UcWCJG436a0
	 7k+3a2z881Dj7vC7ghc6EJYMH6p/QpckmneoAjBb1cOr72nwaXWox55l7yBn9n5HtIpNA
	 uNFg5bz6Csr/M1ynqbs/KBwK/K3G/FNZcl/yJITZm5gg1jeLURVCZthrGwYJQxTdY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522145;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rfnf8nQ9Eac/qUpcnq89sIrqoJNCunsOoOcS88GdHqo=;
	b=mUED4hD93EpX5uTbcEiUEjImDe8HTfeBOqMHFym4J2zso5gQoIvYjsc3oT/d5S3IrL3E
	 YNsYgvtf/P9NGOkBVTQALAfQ9XWll3e+E5J+Sh71kqpxICUNSDO5xFk2jllmIWzFMlx3D
	 H6rX8OxtP8OYEi4G6dlY0Oi/34CwujXg/nCHVDrBNyFdZjoHBqvdtDrCrDXIHjjlufPnW
	 Bfxqz8SN7NLD0MipBlhRnOLM1pIIuDS6zCPvlza/RI4LoVp7gOQK/QuDZ4gd+rAEgKide
	 XqH5ATPfzwX10rKG+L4NEpW4sTb6EnLmynlvTchjPEiEuC66Gy/tQ0BLjpjASWL0fHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ6wAe83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3C9606A32C;
	Thu, 17 Dec 2026 15:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ6wAe83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF9A1F000DE;
	Thu, 17 Dec 2026 15:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522144;
	bh=rfnf8nQ9Eac/qUpcnq89sIrqoJNCunsOoOcS88GdHqo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CZ6wAe837YiTOEqKGcauJihu9HvVzvWvZ9z/AcszBMo8eC83kd/BYZx+nY/+QeIWG
	 peXS74uG1aMbegoK3/GsGX3KKL4aa+dRSZq3VHOuLE1DwPC9w5NNmS8eIoCH23NIDj
	 YFCN8tbbAKb9VXXCpmKWMnVX7RTVrahhuE7pVhH5D6wJhyTri1wEfRFZD4+6vZfnpc
	 CvZs0NkDLZYLMuwDqlNXwh4zJoqPaobTSf+J6zUhzv6NZ5BIKIGyGiLVqg786oBre9
	 cqujDoLqQ6JwRgJcC85xQ9VJdDATZPpzXWXixZ35uhDOllc3u7ehfXTEfbeUYkKYBO
	 MtxDRCaNR+C5A==
Subject: Re: [PATCH net-next v8 3/4] net: phy: realtek: add PTP clock support
 for RTL8127a
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Thu, 17 Dec 2026 15:42:23 +0000
Message-ID: <179752214377.3147.2649604744941891191@kernel.org>
In-Reply-To: <20261214064136.617-4-javen_xu@realsil.com.cn>
References: <20261214064136.617-4-javen_xu@realsil.com.cn>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rtl8127a_ptp_hwtstamp_disable() in
  drivers/net/phy/realtek/realtek_ptp.c ends with…
- [Medium] rtl8127a_ptp_pm_get() only checks
  pm_runtime_get_if_active(phydev->mdio.bus->parent) > 0.
- [Medium] ptp->lock only serializes PTP operations against each other.
- [Medium] The PTP block state (rate register programmed to 0, SyncE off,
  timestamp IRQs off, PTP_CTL_EN cleared) is set only once, in…
- [Low] The new optional bool REALTEK_PHY_PTP in
  drivers/net/phy/realtek/Kconfig is 'default y'.
- [Low] net: phy: realtek: retain dead devm resources on
  rtl8127a_ptp_probe() error

--

net: phy: realtek: add PTP clock support for RTL8127a

This patch registers a PTP hardware clock for the PTP block in the
internal PHY of RTL8127A (RTL8261C). The block is accessed through vendor
MMD registers. At probe the PTP block is put into a clean state, and PHC
operations return -EBUSY while the MAC is runtime suspended.

> diff --git a/drivers/net/phy/realtek/Kconfig b/drivers/net/phy/realtek/Kconfig
> index a741b34d193ed..46784461cbd80 100644
> --- a/drivers/net/phy/realtek/Kconfig
> +++ b/drivers/net/phy/realtek/Kconfig
> @@ -13,4 +13,15 @@ config REALTEK_PHY_HWMON
>  	help
>  	  Optional hwmon support for the temperature sensor
>  
> +config REALTEK_PHY_PTP
> +	bool "PTP support for Realtek PHYs"
> +	default y

[Severity: Low]
This isn't a bug, but is there a reason for default y here?

Documentation/kbuild/kconfig-language.rst asks new options to default to n
"with few exceptions". The sibling REALTEK_PHY_HWMON has no default, and
nothing in drivers/net/phy/Kconfig uses default y.

With default y, make oldconfig silently turns this on for any existing
config that already has REALTEK_PHY, PTP_1588_CLOCK and
NETWORK_PHY_TIMESTAMPING. Those systems get the new PHC, and the
probe/remove time PHY reset discussed below.

> +	depends on PTP_1588_CLOCK && NETWORK_PHY_TIMESTAMPING

[ ... ]

> diff --git a/drivers/net/phy/realtek/realtek_ptp.c b/drivers/net/phy/realtek/realtek_ptp.c
> new file mode 100644
> index 0000000000000..8d156034b5daf
> --- /dev/null
> +++ b/drivers/net/phy/realtek/realtek_ptp.c

[ ... ]

> +static int rtl8127a_ptp_hwtstamp_disable(struct rtl8127a_ptp *ptp)
> +{

[ ... ]

> +	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PTP_CTL,
> +				  RTL8127A_PTP_CTL_EN, 0);
> +	if (ret)
> +		goto out;
> +
> +	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PHY_RST_CTL, 0,
> +				  RTL8127A_PHY_RST);

[Severity: Low]
This isn't a bug, but the devm resources taken here outlive a failed
PTP setup.

rtl_internal_nbaset_probe() deliberately swallows any error from
rtl8127a_ptp_probe(), logs a warning and returns 0. phy_probe() then
succeeds, so the driver core never runs devres_release_all() for
phydev->mdio.dev.

Suppose rtl8127a_ptp_probe() fails after this allocation, for example
in devm_mutex_init(), pm_runtime_resume_and_get(),
rtl8127a_ptp_hwtstamp_disable(), rtl8127a_ptp_adjfine() or
ptp_clock_register(). The struct rtl8127a_ptp stays attached to the
device until the PHY driver is unbound. With CONFIG_DEBUG_MUTEXES, the
mutex_destroy action that devm_mutex_init() registers stays attached
too. phydev->priv is still NULL in that case, so nothing will ever use
them.

The cost is bounded and everything is released on unbind, so this is
only dead memory for the bound lifetime of the PHY. Would it be cleaner
to wrap the PTP setup in devres_open_group()/devres_release_group(), so
a failed PTP probe drops its resources? Alternatively, plain kzalloc()
and mutex_init() could be freed on the error paths and in
rtl8127a_ptp_remove().

[Severity: Medium]
What does setting bit 15 of 0xa640 reset here?

The commit message lists the probe time clean state as SyncE off,
timestamp interrupts off, PTP_CTL_EN cleared and the frequency adjustment
cleared. It doesn't mention a PHY reset on probe or remove. 0xa640 isn't
used anywhere else in drivers/net, so the tree doesn't show what it
affects.

A few things about how the reset is issued look questionable.

Nothing waits for the reset to finish. In rtl8127a_ptp_probe() the next
step is:

	ret = rtl8127a_ptp_hwtstamp_disable(ptp);
	if (!ret)
		ret = rtl8127a_ptp_adjfine(&ptp->info, 0);

That writes CFG_TIME NS_LO/NS_HI, issues RATE_WRITE through CLK_CFG.EXEC
and polls for EXEC to clear. If the block is still in reset, could those
writes be lost? An EXEC bit that reads 0 straight away would then be
taken as success.

Nothing ever clears the bit either. Because this is a read-modify-write
with mask 0, every other bit of 0xa640 that reads as 1 is also written
back. Does the bit clear itself?

The same reset runs again from rtl8127a_ptp_remove(), for example on a
sysfs unbind of the PHY driver while r8169 still drives the link. If it
resets more than the PTP block, could that drop the link and discard the
PHY configuration r8169 applied, without the MAC knowing?

Later in the series, in "net: phy: realtek: add hardware timestamping for
RTL8127a", __rtl8127a_ptp_hwtstamp_enable() also issues this reset on
every hwtstamp_set enable and disable. Userspace can then trigger it too.

> +out:
> +	mutex_unlock(&ptp->lock);
> +
> +	return ret;
> +}
> +
> +/* The PHY is accessed through the MAC, which may be suspended while
> + * there is no link or during system suspend. Don't resume it for the
> + * PHC, fail instead. Returns 0 with a reference taken, or -EBUSY.
> + */
> +static int rtl8127a_ptp_pm_get(struct rtl8127a_ptp *ptp)
> +{
> +	/* Without CONFIG_PM the MAC is always powered */
> +	if (!IS_ENABLED(CONFIG_PM))
> +		return 0;
> +
> +	if (pm_runtime_get_if_active(ptp->phydev->mdio.bus->parent) > 0)
> +		return 0;

[Severity: Medium]
Does this check cover the system suspend case the comment mentions?

During system sleep, rtl8169_suspend() takes the MAC down and may gate
its clock, but it leaves the runtime PM status alone:

drivers/net/ethernet/realtek/r8169_main.c:rtl8169_suspend() {
    ...
	rtl8169_net_suspend(tp);
	if (!device_may_wakeup(tp_to_dev(tp)))
		clk_disable_unprepare(tp->clk);
    ...
}

If the MAC was RPM_ACTIVE (link up), pm_runtime_get_if_active() keeps
returning 1 until __device_suspend_late() disables runtime PM. During
that window PHC operations pass this check. They then do
r8168_phy_ocp_write/read MMIO on a MAC that is already suspended and
possibly clock gated.

An operation that took its reference before runtime PM was disabled can
also still be partway through its sequence under ptp->lock when the PCI
noirq phase puts the device into D3hot. Nothing waits for that usage
reference.

PHC callers can run during this phase. ptp_clock_register() creates the
ptp core aux workers with kthread_run_worker(0, ...), so they are not
freezable. For example, a vclock on this PHC runs this every 2 seconds:

ptp_vclock_refresh()
  ptp_vclock_gettime()
    pclock getcycles -> rtl8127a_ptp_gettimex64()

Later in the series, rtl8127a_ptp_do_aux_work() can also keep polling a
pending TX timestamp for up to 15 seconds.

> +
> +	return -EBUSY;
> +}

[ ... ]

> +static int rtl8127a_ptp_settime(struct rtl8127a_ptp *ptp,
> +				const struct timespec64 *ts)
> +{
> +	int ret;
> +
> +	ret = rtl8127a_ptp_pm_get(ptp);
> +	if (ret)
> +		return ret;
> +
> +	mutex_lock(&ptp->lock);
> +	ret = rtl8127a_ptp_write_time(ptp, ts);
> +	if (!ret)
> +		ret = rtl8127a_ptp_clkadj(ptp, RTL8127A_PTP_DIRECT_WRITE);
> +	mutex_unlock(&ptp->lock);

[Severity: Medium]
ptp->lock serializes PTP operations against each other. What keeps these
multi-step sequences from overlapping with r8169 re-initializing the same
PHY?

rtl_open() calls pm_runtime_get_sync(), so the MAC is RPM_ACTIVE and
rtl8127a_ptp_pm_get() succeeds. It then goes through:

rtl_open()
  rtl8169_up()
    rtl8169_init_phy()
      phy_init_hw()
      phy_resume()
      r8169_hw_phy_config()   /* PHY firmware */
      genphy_soft_reset()

None of these take ptp->lock. A concurrent PHC call can interleave with
them, for example phc2sys polling /dev/ptpN during ip link set up.

The v3/v4 changelog notes and the later "Reprogram the PTP block in case
it was reset meanwhile" comment suggest PHY init can reset the PTP
counter. Suppose that reset lands between the staged CFG_TIME writes and
the EXEC latch, here or in rtl8127a_ptp_adjtime() and
rtl8127a_ptp_adjfine(). Could the operation then silently do nothing,
while EXEC reads back 0 and the call returns success?

The same applies to rtl8127a_ptp_gettimex64(). A reset between the
DIRECT_READ latch and the five CFG_TIME reads could produce a timestamp
built from a mix of latched and reset values, still with a 0 return code.

> +	rtl8127a_ptp_pm_put(ptp);
> +
> +	return ret;
> +}

[ ... ]

> +int rtl8127a_ptp_probe(struct phy_device *phydev)
> +{

[ ... ]

> +	ret = pm_runtime_resume_and_get(phydev->mdio.bus->parent);
> +	if (ret)
> +		return ret;
> +
> +	ret = rtl8127a_ptp_hwtstamp_disable(ptp);
> +	if (!ret)
> +		ret = rtl8127a_ptp_adjfine(&ptp->info, 0);

[Severity: Medium]
This is the only place the PTP block state is programmed: rate set to 0,
SyncE off, timestamp interrupts off and PTP_CTL_EN cleared. Is anything
meant to reapply it after r8169 re-initializes the PHY?

The driver has no config_init or resume hook for this. Meanwhile
rtl8169_up()->rtl8169_init_phy() runs phy_init_hw(), the PHY firmware load
in r8169_hw_phy_config() and genphy_soft_reset(). That happens on every
ndo_open and on every runtime resume after link loss.

The v3/v4 changelog notes and the later "Reprogram the PTP block in case
it was reset meanwhile" comment imply this can reset the PTP block. If it
does, the hardware rate goes back to its default and the counter jumps
with no notification. The PTP core, however, still reports
ptp->dialed_frequency to clock_adjtime(modes=0) callers such as ptp4l or
phc2sys.

The timestamping patch later in the series only re-checks PTP_CTL_EN. It
doesn't restore the frequency word or the time.

> +
> +	rtl8127a_ptp_pm_put(ptp);
> +	if (ret)
> +		return ret;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214064136.617-1-javen_xu%40realsil.com.cn
