Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070263;
	b=LNcZ3iR4ToN62K3TJHqRqZcg3mThJPNaESTDaA1EamQPL4TNnT9myF2m84tO209mHsBk
	 Nnta3DZYKKuo2Px/ldgIkbqRsSlRtm5s7WD++6T664sEKYZWWKA/3b6U1jO/jFccaP4+v
	 amMfNFdA8GTjHQMHYVwnT5o0ZDP0+uPL4tRCJpaIbI92yCK7WuK283u3VWyWQsMvr3kJ9
	 fFbKN/3iOezIKAXy+xduMXhmkSblkdgEgXkjwf+0WPN65aeIWV7lFNu+9MrKyTmbwcDVC
	 kU3CPzH2llVxsp65mtrrC62J/PlCZscyG0RYnd/0ZZtCjwsSmug+YQ0g1Px0DpkxmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070263;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FpIwTprV0JJeYefMICm7EZqGUt+s16RXggpu917BIOw=;
	b=m3pTD87BPhzI1G1hZsLa7pQogUV9Gyp9qBS50emQeHs2KEWvIWI2ZAj3sf+cagVyY46K
	 XjmZJC1dkUpgM+q/11q3QaIzHB68A/6wqvnIwdIF7JBf5c95goq1DWdm+JZ6UI74GFuPl
	 Kj9Evp3xWZbfp58AxyYeu2nB6+jC0DighRytARfsSanA5hbextnqLEMbkqFlYCbJDfx40
	 sPsarQDiPMEih5I5giy+obcL9YES79x2veJpRBuB+o6QZ04GmrhRDqP1oxdY/oKa4y1bP
	 2GzPap7l0MEw1tbgNzUC5iHypaWx5zmybqkTu4RoI4e/G4ouLRopk2Q/Z34rcOwIRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmMZU+5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A39F606A33B;
	Sat, 12 Dec 2026 10:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmMZU+5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506641F01562;
	Sat, 12 Dec 2026 10:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070263;
	bh=FpIwTprV0JJeYefMICm7EZqGUt+s16RXggpu917BIOw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HmMZU+5keOEZCt2JIU5PALw1Mq44noFcGO97WeNupbNHS/ENN+c5JSm+XbsYcnWbl
	 HcuRGJmvBIoaJGb5bznnC0OmHSKP/R1nuvwXpcO30OHg+sagoce20aydqZFpr6DXPd
	 FcckW8Yl3sswJ9B2pEOhR7j0rhmiMBFK0d+d5MyLrwfW/Z0VnBmQUvODYKrO4iiISp
	 AksYe/rgV5y8Ibltm8hNktOMSi7PysbLg+89JMS22OtnGJYoExbiz8BQw8LsLmeLii
	 e3itkDkBF0TbaSu0Ij1mIUUZgrNLi4gefOqr44sxJ7tTrcRx13Agmc1t4CoxNXiBbO
	 bVc8mTP0VADBw==
Subject: Re: [PATCH net-next v7 3/4] net: phy: realtek: add PTP clock support
 for RTL8127a
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Sat, 12 Dec 2026 10:11:01 +0000
Message-ID: <179707026182.3148.5525022979049958295@kernel.org>
In-Reply-To: <20261208092343.778-4-javen_xu@realsil.com.cn>
References: <20261208092343.778-4-javen_xu@realsil.com.cn>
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

- [Medium] Every PHC operation (rtl8127a_ptp_settime,
  rtl8127a_ptp_adjfine, rtl8127a_ptp_adjtime, rtl8127a_ptp_gettimex64)…
- [Medium] rtl8127a_ptp_probe() runs rtl8127a_ptp_hwtstamp_disable()
  without checking that the MAC is powered.
- [Low] The commit message lists what probe does to the hardware: SyncE
  and the timestamp interrupts are disabled, PTP_CTL_EN is cleared and…
- [Low] rtl8127a_ptp_hwtstamp_disable() sets RTL8127A_PHY_RST (bit 15 of
  VEND2 0xa640) with rtl8127a_ptp_modify() and returns at once.

--

net: phy: realtek: add PTP clock support for RTL8127a

This patch registers a PTP hardware clock for the PTP block in the
internal PHY of RTL8127A (RTL8261C). The clock can be read, set, stepped
and frequency adjusted through vendor MMD registers. At probe the PTP
block is put into a disabled state, and PHC operations return -EBUSY
instead of resuming the MAC when it is runtime suspended.

> diff --git a/drivers/net/phy/realtek/realtek_ptp.c b/drivers/net/phy/realtek/realtek_ptp.c
> new file mode 100644
> index 0000000000000..49e3f0ed8417e
> --- /dev/null
> +++ b/drivers/net/phy/realtek/realtek_ptp.c
> @@ -0,0 +1,388 @@

[ ... ]

> +static int rtl8127a_ptp_hwtstamp_disable(struct rtl8127a_ptp *ptp)
> +{
> +	int ret;
> +
> +	mutex_lock(&ptp->lock);
> +

[ ... ]

> +	ret = rtl8127a_ptp_modify(ptp, RTL8127A_PHY_RST_CTL, 0,
> +				  RTL8127A_PHY_RST);

[Severity: Low]

The commit message describes the probe-time initialization as:

  At probe, the PTP block is initialized to a clean
  state: SyncE and the timestamp interrupts are disabled, PTP_CTL_EN is
  cleared. The frequency adjustment is cleared, and setting the time is
  left to userspace.

However, rtl8127a_ptp_hwtstamp_disable() also ends by setting
RTL8127A_PHY_RST (bit 15 of VEND2 0xa640) with a read-modify-write. This
runs from rtl8127a_ptp_probe(), and again from rtl8127a_ptp_remove() when
the MAC is active.

Could the commit message, or a comment here, say what this reset affects
and why the PTP setup needs it?

Later in the series, the same write is also the last step of
__rtl8127a_ptp_hwtstamp_enable() in "net: phy: realtek: add hardware
timestamping for RTL8127a". So it runs on every hwtstamp enable and
disable, not only at probe.

[Severity: Low]

Does this need to wait for the reset to complete? The bit is set and the
function returns right away. In rtl8127a_ptp_probe() the next step is
rtl8127a_ptp_adjfine(). That function writes the CFG_TIME rate registers
and issues a CLK_CFG EXEC, which has only a 1 ms completion poll.

If bit 15 starts a reset that is still running, could the rate writes be
lost or overwritten by reset defaults? Then the frequency adjustment would
not actually be cleared. Could the EXEC poll also time out with
-ETIMEDOUT and leave PTP disabled?

Other PHY reset helpers such as genphy_soft_reset() and
genphy_c45_pma_soft_reset() poll for the reset bit to clear before they
touch the PHY again.

Also, rtl8127a_ptp_modify() always writes the whole register back. Would
any other command bits in 0xa640 that read back as 1 be issued again
here?

The tree doesn't document how this bit behaves in hardware, so this may
be harmless if it doesn't affect the PTP block.

[ ... ]

> +static int rtl8127a_ptp_pm_get(struct rtl8127a_ptp *ptp)
> +{
> +	/* Without CONFIG_PM the MAC is always powered */
> +	if (!IS_ENABLED(CONFIG_PM))
> +		return 0;
> +
> +	if (pm_runtime_get_if_active(ptp->phydev->mdio.bus->parent) > 0)
> +		return 0;
> +
> +	return -EBUSY;
> +}
> +
> +static void rtl8127a_ptp_pm_put(struct rtl8127a_ptp *ptp)
> +{
> +	pm_runtime_put_noidle(ptp->phydev->mdio.bus->parent);
> +}

[Severity: Medium]

Can a short-lived PHC reference stop r8169 from ever runtime suspending?

r8169 only tries to runtime suspend from one-shot triggers. On link loss,
rtl_mac_link_down() calls pm_runtime_idle() once. rtl8169_runtime_idle()
then arms a single deferred suspend:

drivers/net/ethernet/realtek/r8169_main.c:rtl8169_runtime_idle() {
    ...
	if (!netif_running(tp->dev) || !netif_carrier_ok(tp->dev))
		pm_schedule_suspend(device, 10000);
    ...
}

The idle call or the 10 s suspend timer may run while one of these
functions holds the reference from pm_runtime_get_if_active():

  rtl8127a_ptp_settime()
  rtl8127a_ptp_adjfine()
  rtl8127a_ptp_adjtime()
  rtl8127a_ptp_gettimex64()

In that case rpm_check_suspend_allowed() sees usage_count != 0 and the
attempt fails with -EAGAIN.

pm_runtime_put_noidle() only drops the counter and never re-runs the idle
check, so nothing retries the suspend:

CPU1 (phc2sys/ptp4l)                CPU2
rtl8127a_ptp_gettimex64()
  rtl8127a_ptp_pm_get()
    pm_runtime_get_if_active()
                                    rtl_mac_link_down()
                                      pm_runtime_idle()
                                        -> -EAGAIN, no suspend scheduled
  ...
  rtl8127a_ptp_pm_put()
    pm_runtime_put_noidle()
      -> no idle check

Would the MAC then stay in D0 with no link until the next link change or
open/close? The commit message says the PHC should not affect the MAC's
power state, and this seems to work against that.

[ ... ]

> +int rtl8127a_ptp_probe(struct phy_device *phydev)
> +{

[ ... ]

> +	ret = rtl8127a_ptp_hwtstamp_disable(ptp);
> +	if (ret)
> +		return ret;
> +
> +	ret = rtl8127a_ptp_adjfine(&ptp->info, 0);
> +	if (ret)
> +		return ret;

[Severity: Medium]

rtl8127a_ptp_hwtstamp_disable() runs here without the MAC power check
that the PHC ops use. Only the following rtl8127a_ptp_adjfine() calls
rtl8127a_ptp_pm_get().

What happens if the PHY driver binds while the r8169 PCI function is
runtime suspended in D3hot?

That can happen when the interface is down with runtime PM allowed, and
the realtek module is reloaded or the PHY is rebound through sysfs. The
driver core only resumes dev->parent. Here that is the mii_bus device,
which has runtime PM disabled, so the PCI device stays suspended.

In that state r8168_phy_ocp_read() returns 0xffff.
rtl8127a_ptp_modify() treats that as a valid value and writes it back,
and the device drops the write. The SYNCE_CTL, INER, PTP_CTL and PHY_RST
updates then "succeed" without reaching the hardware.

rtl8127a_ptp_adjfine() then returns -EBUSY. rtl_internal_nbaset_probe()
only prints "PTP support disabled: -16", and the PHC is never registered
for this binding, even after the interface comes up and the MAC resumes.

Should the whole init sequence have the same MAC power precondition, for
example by resuming the MAC around it? Or should it be deferred until the
MAC is active?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208092343.778-1-javen_xu%40realsil.com.cn
