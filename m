Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918804;
	b=MFF4yuq32qyPGE3xXFzLdfHZERe0wkHk+bU+SuXJvd6BMkya6y2OEqKOTdtPchLz4gsZ
	 DJ+RhV6OjXz2zLloMMNDsfsWEsY0v2AMgRHqQGD3OZFtA2VPIPpvBqb4GgGVXGwH6fjZ+
	 nYnsuAEemIGd6JTcnKYS+X+iVupIX2T7srHeOvZ18LZyvEg8SouvEm/EbPOyIJEKHZW3y
	 VV5gFTbi9RRpa73SF2IYhJwreEJ+xyTGWJyT8d5QzSVhmNUTBQRLBajKQ9JktIrscpd3I
	 Wi+AVPQlfss0rWu94sg5MyDJilG1pQowtB9JWooQGbnLCqeNc+jyhM3WvqCJsBwxQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918804;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tf+ZInD6K7feCilltjNEg5ydRgLJLFjxGJl2WnPv/sQ=;
	b=JsXsq5hCfuXiSCatFKZT4RUMr31zRLYkr0Q4Z4m6U6ScyFSEfO1fQ1DMfS0L6nnmucNX
	 Obox+rDsiDxSoeXMaLVHGwlzGVKncBYjI1g0cBlmrFGKF+axOo55jh3asyrvqSYDhDBfn
	 RJOYFyFnhBJMJ0gWn9FRKCB9A4k1n6pmka2D4Rp08YpVoExtTDNJllS2tkbhkzV7ibQwo
	 FooRZC/3apB5YnYs7+vq5Dh7e1j0o5MSnRRNzqTUc+WehQKTQ72hbqN2J7EoYsQBHA8ku
	 c/BiHagO8aLua2966Mg9qErZ2gxB+nWE/cyD/aUhx3wsGvS0iN88rD3wmqdeVm/4sHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPxrx0mm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC367606A31D;
	Thu, 10 Dec 2026 16:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPxrx0mm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC031F0092B;
	Thu, 10 Dec 2026 16:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918804;
	bh=tf+ZInD6K7feCilltjNEg5ydRgLJLFjxGJl2WnPv/sQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lPxrx0mmak1aANhRNBtA7jc+RYe5FFz+37L/8Ke4C8zZkrdXOpoTomoSMCywhB6nR
	 S0PJCwuPvQsqLONWcFNhgTJOhZEIh+pnmVl2ef7j/7usstF/TiwfGh+u5Z6nZZngrO
	 DlKsxo5LiD3pQIJ8WSNQXuQWN5x3PCq3s0o0S68/+0AF+qoUYCrq5pptFs3MFrfLtD
	 aBkq/VguF59mnTvHHMCmRnMF1nlL3FIVC5wl9aoVDSsvrp1DHuWbrgjXNVTmF9PAA6
	 Va2LxzWiiAQsxYRINsNNr49nIZ/TE2ZwKXGPnpJ22sDqOJYxu8d05q/RycEuWbPeZs
	 vLbPi2QOTDwHA==
Subject: Re: [PATCH net v6 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Thu, 10 Dec 2026 16:06:43 +0000
Message-ID: <179691880335.3148.188934591645161063@kernel.org>
In-Reply-To: <20261208010448.2916600-10-f.fainelli@gmail.com>
References: <20261208010448.2916600-10-f.fainelli@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Self-deadlock in au1000_suspend_failed_phy()
  (drivers/net/ethernet/amd/au1000_eth.c:935-948).
- [Medium] au1000_suspend() and au1000_resume() each sample
  netif_running() in a separate rtnl_lock() section and assume it has…
- [Low] net: au1000: direct mutation of internal phydev->suspended field

--

net: au1000: keep the MAC stopped until the PHY link is ready

This patch keeps the au1000 MAC RX/TX disabled until phylib reports
link-up. It also resumes the PHY synchronously in au1000_open() before the
MAC is initialized. Finally, it adds system sleep callbacks that manage PHY
power from the MAC driver, marks every PHY on the MDIO bus as MAC-managed,
and adds recovery for failed PHY initialization or resume.

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> index ec28ed33bf698..8e769e469fd1a 100644
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c

[ ... ]

> @@ -916,8 +932,24 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
>  	return IRQ_RETVAL(1);
>  }
>  
> +static void au1000_suspend_failed_phy(struct net_device *dev)
> +{
> +	struct phy_device *phydev = dev->phydev;
> +	int ret;
> +
> +	/* Initialization or resume may have powered up the PHY before failing. */
> +	mutex_lock(&phydev->lock);
> +	phydev->suspended = false;
> +	ret = phy_suspend(phydev);
> +	mutex_unlock(&phydev->lock);

[Severity: Low]
This helper writes phydev->suspended directly from the MAC driver.
As far as I can tell, no other Ethernet MAC driver does that. The
field is only updated inside phylib, by phy_init_hw(), phy_suspend(),
__phy_resume() and genphy_soft_reset().

Forcing the flag to false only to defeat the early return in
phy_suspend() ties au1000 to phylib's internal suspend bookkeeping
and to its locking rules. That coupling is also why the helper takes
phydev->lock around phy_suspend() above. If phylib later changes how
it tracks suspended, for example on a failed phy_init_hw() or
__phy_resume(), this driver will silently go out of sync.

The rest of the series does not change this code.

A failed phy_init_hw() or phy_resume() can leave the PHY powered
while phydev->suspended still says it is powered down. Isn't that a
phylib problem that every MAC driver could hit? Would it be better to
fix the bookkeeping in those phylib error paths, or add a phylib
helper for this case, rather than open-coding it here?

[Severity: High]
Can this deadlock on phydev->lock?

Once suspended is cleared, phy_suspend() goes on to call phy_may_wakeup().
If the PHY does not use driver-model wakeup, that path takes the same
mutex again:

au1000_suspend_failed_phy()
  mutex_lock(&phydev->lock)
  phy_suspend()
    phy_may_wakeup()
      phy_drv_wol_enabled()
        phy_ethtool_get_wol()
            if (phydev->drv && phydev->drv->get_wol) {
                mutex_lock(&phydev->lock);

For example, the SMSC LAN874x entries in drivers/net/phy/smsc.c set
.get_wol = lan874x_get_wol and never call device_set_wakeup_capable().
The LAN83C183 driver used in the MTX-1 testing has no .get_wol, so this
would not show up on that board.

This helper runs from the err_reset paths in au1000_open(), which holds
RTNL via ndo_open, and in au1000_resume(), after rtnl_lock(). If
phy_init_hw() or phy_resume() fails, the task would hang with RTNL held.
In the resume case, system resume would also never complete.

The rest of the series does not change this code.

phylib calls phy_suspend() without holding phydev->lock, for example in
_phy_state_machine_post_work(). Could this helper hold the lock only around
the suspended bookkeeping and call phy_suspend() after unlocking?

> +	if (ret)
> +		netdev_warn(dev, "failed to suspend PHY after setup error: %d\n",
> +			    ret);
> +}

[ ... ]

> @@ -969,9 +1018,91 @@ static int au1000_close(struct net_device *dev)

[ ... ]

> +static int au1000_suspend(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct au1000_private *aup = netdev_priv(dev);
> +	unsigned long flags;
> +	int ret = 0;
> +
> +	rtnl_lock();
> +	if (netif_running(dev)) {

[ ... ]

> +	} else if (dev->phydev) {
> +		ret = phy_suspend(dev->phydev);
> +	}
> +
> +	/* The final PHY MDIO access may have enabled the MAC clock. */
> +	au1000_reset_mac(dev);
> +out:
> +	rtnl_unlock();
> +	return ret;
> +}
> +
> +static int au1000_resume(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct au1000_private *aup = netdev_priv(dev);
> +	unsigned long flags;
> +	int ret = 0;
> +
> +	rtnl_lock();
> +	if (!netif_running(dev)) {
> +		/* Open will restore PHY configuration before starting the MAC. */
> +		netif_device_attach(dev);
> +		goto out;
> +	}

[ ... ]

> +	au1000_init(dev);
> +	enable_irq(dev->irq);
> +	if (dev->phydev)
> +		phy_start(dev->phydev);

[Severity: Medium]
Can au1000_resume() safely assume that netif_running() still matches what
au1000_suspend() saw?

The two callbacks take rtnl_lock() separately. When the interface is down,
au1000_suspend() does not call netif_device_detach(), so
__LINK_STATE_PRESENT stays set.

Something could open the interface while the system is asleep. That could
be userspace with CONFIG_SUSPEND_FREEZER=n, or a non-freezable kernel
context calling dev_open(). The netif_device_present() check in
__dev_open() would not block the open. au1000_open() would then request
the IRQ, run au1000_init() and leave the PHY in PHY_UP.

au1000_resume() would then take the running branch over a live interface:

au1000_resume()
  phy_init_hw()    <- PHY soft reset under a running state machine
  au1000_init()    <- MAC reset and ring re-init
  enable_irq()     <- no matching disable_irq(), unbalanced enable WARN
  phy_start()      <- state is not READY/HALTED, "called from state" WARN

The running branch copes with a close during sleep through the PHY_HALTED
check and netif_device_attach() in au1000_close(). The down branch does
not seem to have an equivalent guard.

Would detaching the netdev in the down branch as well, or recording which
path au1000_suspend() took, close this window?

> +	netif_device_attach(dev);
> +	goto out;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208010448.2916600-1-f.fainelli%40gmail.com
