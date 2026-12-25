Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188123;
	b=Mtcy3R8zP3c80UkNTrTiZBfOKq+/wSNrr0QhPvsN5+KVWuQemrp5P8aarSHdmypqC8t7
	 jbx1zvElSFVLSBYchuf6B9gQDvUPHQ2kdCEXY6g7KfPCHsV4yxa4VKICe3fF+XOnzh2so
	 H3FaaqFqk/v3upPrpLMmdUyVPdPrf45LC7ByHSmW7BAJfG6yGy5KuUhO4WlqvE6Z8B6Z2
	 Wtsa83rbDxlOTrYco/liwM1IlovE1DexqCmxZJ9B4eJUqoHvIYKzKEVhOiweV5gdVE5Ae
	 p5PpHpDhV4srFe6cg8OS8gEu36K5nd+pwml/Ldnyg9DdiCA3fFVJF1PDp+NUSTIIoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188123;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=o3Sh6fDApUO8rz3I/ieBfKtjKikGgLFt8OF9usxwRVs=;
	b=jqm4x3GoMVWCOfrSujPfeVAsFqrd6qYl2bg2j/o10Pdna5JFwM1sXpcVxMGsE+gBSTo8
	 E/579IAAW6k0Rwu00wbD8/bq2R29eBt9RTwfrWCwWxFHlKVbgHKvj+ZQCd/9gNmQA76BI
	 UW3g5f0tYUD+dZDZSnwRf/sa2k3CVxXnahvuG9mNgJ8fBq8He5eRi35pdQhKWSLVTbPKs
	 kA2CVWbsBKpuMEy3VGRzg+esqhejGbdGuBEumLMGrbwWd+BZaulRf9a6Gin0R5a6qr85Y
	 VMjovbue/MmB7HhulgKuQFTl+riTys6lGdIOkXqtwp/eNSyP/0q9cFum9Fohz6yicWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YblNVfhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9C5606A333;
	Fri, 25 Dec 2026 08:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YblNVfhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31611F000DE;
	Fri, 25 Dec 2026 08:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188122;
	bh=o3Sh6fDApUO8rz3I/ieBfKtjKikGgLFt8OF9usxwRVs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YblNVfhRkYD3ccXE8ylSGdxSZoEBc+0EphVyTlcoPeZ9g3X6xMWpdG9Z56IjUyfdv
	 ElLLecNiurox++39HzxChqR5KCXRuYMhOj8JPrVbRhdOwQ4lUdCE9ioTUyi2j2GjDY
	 ZQQzKer9ljVMcnJmAniKaSC9bqYHhMaie0A6iBRhPGxQS5HYYBo9FFu2cajOE0BWOn
	 ZFB+EV5t5F2aNMdWPOy74DIZiDO5u8MMGyQkZq3+18Fxjy99ZI/zRwBhVTKWLNHy8p
	 +zBDXS/Cfh7RFZ8abCDn0Px02KGavRq6YVHoXNlT4frBHAWX3sZAlxwf02YQJVQ7Xz
	 QNPp9UvzLIadA==
Subject: Re: [PATCH net v8 10/12] net: au1000: keep the MAC stopped until the
 PHY link is ready
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:42:01 +0000
Message-ID: <179818812149.179043.11581134348011408954@kernel.org>
In-Reply-To: <20261222174133.2885567-11-f.fainelli@gmail.com>
References: <20261222174133.2885567-11-f.fainelli@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] au1000_adjust_link()'s link-down branch and au1000_stop() are
  the only places that clear MAC_RX_ENABLE/MAC_TX_ENABLE before the PHY…
- [Medium] net: au1000: au1000_stop() races with au1000_adjust_link()
  stop wait
- [Low] This commit has a Fixes: tag (be9dad1f9f26), so stable tooling
  will pick it up.

--

net: au1000: keep the MAC stopped until the PHY link is ready

On open, this patch initializes and resumes the PHY synchronously before
the MAC is set up. RX/TX stay disabled until the link-up callback has
programmed the duplex mode. On link-down and on close, RX/TX are stopped
before the PHY can be powered down.

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> index ec28ed33bf698..7131f606a52c9 100644
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c

[ ... ]

> @@ -456,7 +466,8 @@ au1000_adjust_link(struct net_device *dev)
>  		/* link state changed */
>  
>  		if (!phydev->link) {
> -			/* link went down */
> +			/* Stop the MAC before the PHY can remove its clocks. */
> +			wait_for_stop = au1000_disable_rx_tx(dev);
>  			aup->old_speed = 0;
>  			aup->old_duplex = -1;
>  		}

[Severity: Medium]
Can the PHY be powered down while au1000_stop() is still sleeping here,
before the MAC has had its 10 ms to stop?

au1000_stop() clears MAC_RX_ENABLE and MAC_TX_ENABLE under aup->lock,
drops the lock and then sleeps. The caller holds rtnl_lock(), but
phy_state_machine() does not take it, and the PHY state machine is not
stopped until phy_stop() is called after the sleep.

Suppose an MDIO read fails in genphy_update_link() while the link is up,
for example when au1000_mdio_read() returns -ETIMEDOUT. phydev->link
stays 1, the PHY moves to PHY_ERROR and the state machine is triggered.
If it runs during the sleep above:

drivers/net/phy/phy.c:_phy_state_machine() {
    ...
	case PHY_ERROR:
		if (phydev->link) {
			phydev->link = 0;
			...
			phy_link_down(phydev);
		}
		state_work = PHY_STATE_WORK_SUSPEND;
    ...
}

phy_link_down() ends up in au1000_adjust_link(), which calls
au1000_disable_rx_tx(). The enable bits were already cleared by
au1000_stop(), so it returns false:

drivers/net/ethernet/amd/au1000_eth.c:au1000_disable_rx_tx() {
    ...
	reg = readl(&aup->mac->control);
	if (!(reg & (MAC_RX_ENABLE | MAC_TX_ENABLE)))
		return false;
    ...
}

wait_for_stop is then false and au1000_adjust_link() returns without
waiting. _phy_state_machine_post_work() goes straight on to
phy_suspend(), and genphy_suspend() sets BMCR_PDOWN while au1000_stop()
is still waiting for the MAC to stop.

The window is narrow and needs a PHY error at the same time as a close,
but it breaks the MAC-before-PHY ordering this patch is meant to
guarantee, and could remove the MII clocks from a MAC that is still
stopping. The commit message describes that as the cause of the MTX-1
hang.

Clear enable bits only show that a stop was requested, not that the
10 ms have passed. The next patch, "net: au1000: stop the MAC before PHY
suspend during system sleep", adds au1000_suspend() as a second caller
of au1000_stop(), so the same window would exist there.

Should the disable and the wait be serialized between au1000_stop() and
au1000_adjust_link(), for example with a mutex held across both, or by
tracking a stop in progress so that the second caller also waits?

[Severity: Medium]

Outside of close, this branch seems to be the only place that clears
MAC_RX_ENABLE and MAC_TX_ENABLE before the PHY loses power. Can phylib
power down the PHY while the interface is up, without ever calling
au1000_adjust_link() with link == 0?

The LAN83C183 has no .read_status, so it uses genphy_read_status().
genphy_update_link() can set phydev->link to 0, and a later MDIO read can
then fail, for example when au1000_mdio_read() returns -ETIMEDOUT:

drivers/net/phy/phy_device.c:genphy_read_status() {
    ...
	err = genphy_update_link(phydev);
    ...
	err = genphy_read_lpa(phydev);
	if (err < 0)
		return err;
    ...
}

The BMCR read in genphy_read_status_fixed() with autoneg disabled can
fail in the same way.

phy_check_link_status() then returns before it reaches phy_link_down():

drivers/net/phy/phy.c:phy_check_link_status() {
    ...
	err = phy_read_status(phydev);
	if (err)
		return err;
    ...
}

phy_error_precise() -> phy_process_error() moves the PHY to PHY_ERROR,
and the state machine then does:

drivers/net/phy/phy.c:_phy_state_machine() {
    ...
	case PHY_ERROR:
		if (phydev->link) {
			phydev->link = 0;
			...
			phy_link_down(phydev);
		}
		state_work = PHY_STATE_WORK_SUSPEND;
    ...
}

phydev->link is already 0 at this point, so there is no link-down
callback. _phy_state_machine_post_work() then calls phy_suspend(), and
genphy_suspend sets BMCR_PDOWN.

The MAC would then keep RX/TX enabled after the PHY stops supplying MII
clocks. The commit message says this is the condition that hangs the
MTX-1. aup->old_link also stays 1, and the carrier stays on.

If the TX ring then fills, dev_watchdog() calls au1000_tx_timeout() ->
au1000_reset_mac() -> au1000_init(). The stale aup->old_link then turns
RX/TX back on while the PHY is powered down:

drivers/net/ethernet/amd/au1000_eth.c:au1000_init() {
    ...
	/* Only use link state acknowledged by au1000_adjust_link(). */
	if (!dev->phydev || aup->old_link)
		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
    ...
}

This patch covers the case where phy_stop() gives no callback. The
following patch, "net: au1000: stop the MAC before PHY suspend during
system sleep", covers MDIO bus PM. au1000_adjust_link() and
au1000_tx_timeout() still look unchanged at the end of the series.

Should the PHY_ERROR suspend path be handled as well?

[ ... ]

> @@ -916,25 +932,48 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
>  	return IRQ_RETVAL(1);
>  }
>  
> +static int au1000_start(struct net_device *dev)
> +{

[ ... ]

> +	/* Restore the MII clocks before starting the MAC or PHY worker. */
> +	if (dev->phydev) {
> +		ret = phy_init_hw_and_resume(dev->phydev);

[Severity: Low]

This doesn't affect mainline, but because of the Fixes: tag, stable
tooling will pick this commit up. phy_init_hw_and_resume() is added only
by the previous commit in the series, "net: phy: add helpers for
MAC-managed PHY power transitions". That commit has no Fixes: tag and no
stable dependency annotation.

The commit message names only "net: phy: smsc: wait for LAN83C183
power-down recovery" as a dependency.

Would a backport of this commit alone, or with only the smsc change, fail
to build with an implicit declaration of phy_init_hw_and_resume()?

The next patch, "net: au1000: stop the MAC before PHY suspend during
system sleep", also has a Fixes: tag. It depends on phy_suspend_for_pm()
from the same helper commit.

Could the helper commit also be marked for stable, or could the
dependency be noted in these commit messages?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
