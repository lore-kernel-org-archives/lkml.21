Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267190;
	b=x4o6WN1cdU7i6vRriUeAumEYiAFh4kFeSd/sP4QpCD2bdieH7QSGV798zh+KbvgTMX3a
	 seeBTVJAmnTlJwWoUFFQIoKgRwAvBbrr+LgWgCvzbzUt74tOrUCDSh3CzU7GDYgyJRpOs
	 YIbm+O79vOHn2muMEAf5RExJTKnNpaZFNZd//ea2ioYNvbj900VU5Cxx+t/cz58eDkjn1
	 XZ57uZXah7ZTgRTg3v1zqtE1NzPbFw14hVWIQm+pOB/tro8I6iDDH7vuU/bV6Xw1aanBc
	 7qksfuwt90KJebKuEEAwWYSunw9TXEVwfocwOwKoHgtcfPxwmQ4VAfxwD5G1+dgCerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267190;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mruMKIUupt8nBBTvqKOJmJIOk1w19f/l8dDrVmsUI8A=;
	b=Nnx9BQRh6PFKCGH0vAUqcvf+I0wEIPiCdYkWEtED/DDpoHNGEzNwSnEZ97e4W+Rsm+S3
	 TU9qpbyMnrdYLAbuE5Nanj7YvkeyLVbjhTvnwguDjtw3rhl6mqrnKhb9qIhLZXPg6x9KM
	 igNcu4E0lOfTVMfD75wxnUPhFsfJ34IJn2V4xYbW11DCEobgI4pufynlc6r+l408b1WZm
	 qT+toH8P3mZu1o9g/2v+z4cAnIJzHp4ejJRPjEFduB66H9jfm2tkhixEqMrWMWft+XswN
	 lTK4VBabTH/GGb6bp5tZa/Yt8WRJwHPwddKtV0M0ZT52uZKSLUFZHtRS9CsCTab/4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VH842iJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A4F606A31D;
	Mon, 14 Dec 2026 16:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VH842iJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D981F01568;
	Mon, 14 Dec 2026 16:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267190;
	bh=mruMKIUupt8nBBTvqKOJmJIOk1w19f/l8dDrVmsUI8A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VH842iJdSDWBKZW5ILN1SrZg0yOzMX2fKAvjK1ci6WiEYWAwNNFpi0v4ME7RQSZl8
	 xqdbCbxUDpmZrsfhsClR5vC86m1OGlTGF70aVmnTZ37XDEgmXBmCRRTM2WGUTxdFpd
	 noAxfLTxKVa2Bygc/THLBk3INFpsuemBERQG27/+KL6bCv64YyN3Oce3zIsbkjFfvT
	 rtZKsnFi+wVjZ6Z+RlolCrW3+9Tp9F8ESZTP9UXar/qH/xnEIaBtS53rhtyv90d2VS
	 icnUjAYfWoyJA7WRo90IRTkx7ecb2Xc4V2pnv6L11kR5sQDHsC+wZCdl5rLzD3iaCL
	 tR1gCL8NAGVbw==
Subject: Re: [PATCH net-next v2] net: phy: micrel: Unregister the shared PHC
 on last port removal
From: netdev-bot+sashiko@kernel.org
To: liguangshuo@mail.sdu.edu.cn
Cc: andrew@lunn.ch, netdev@vger.kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 Divya.Koppera@microchip.com, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 16:53:09 +0000
Message-ID: <179726718943.3136.1127859139001539618@kernel.org>
In-Reply-To: <20261210130948.212574-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130948.212574-1-liguangshuo@mail.sdu.edu.cn>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: phy: micrel: stale ptp_clock_info.getcycles64 on PHC re-
  registration
- [Low] The commit message describes only the LAN8814 multi-port package
  case, but the patch also changes LAN8842.
- [Low] The shared PHC is still registered with the first probing port's
  device as its parent: __lan8814_ptp_probe_once() calls…
- [Low] No single lock covers every access to shared->phydev and
  shared->ptp_clock in the last-port teardown.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  driver has the same PHC lifetime bug for LAN8841, and the patch leaves…

--

net: phy: micrel: Unregister the shared PHC on last port removal

This patch moves the PTP pin array into the shared package data. It also
tracks which ports have completed probe in a mask. The PHC is registered
on the first probe and unregistered on the last remove, and the MDIO
accessor moves to another port if the current one leaves first.

> diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
> index ac3a12d0e088b..d24d6be7fe452 100644
> --- a/drivers/net/phy/micrel.c
> +++ b/drivers/net/phy/micrel.c

[ ... ]

> @@ -4742,8 +4746,36 @@ static void lan8814_update_meas_time(struct phy_device *phydev)
>  			       LAN8814_PD_CONTROLS_PD_MEAS_TIME_VAL);
>  }
>  
> +static void lan8814_remove(struct phy_device *phydev)
> +{
> +	struct lan8814_shared_priv *shared;
> +
> +	/* LAN8832 skips package setup. */
> +	if (!phydev->shared)
> +		return;
> +
> +	shared = phy_package_get_priv(phydev);
> +	phy_package_lock(phydev);
> +	shared->ports &= ~BIT(phydev->mdio.addr);
> +	if (!shared->ports) {
> +		/* Unregister can call back into the clock operations. */
> +		if (shared->ptp_clock)
> +			ptp_clock_unregister(shared->ptp_clock);
> +		shared->ptp_clock = NULL;
> +		shared->phydev = NULL;

[Severity: Medium]
Can __lan8814_ptp_probe_once() now run twice on the same
lan8814_shared_priv? If it can, does it fully reinitialize
ptp_clock_info?

Before this patch, phy_package_probe_once() limited it to one run per
package allocation. The new !shared->ports gate does not.

The package priv is only freed when shared->refcnt drops to zero in
phy_package_leave(). devm_phy_package_join() takes that reference
before phy_package_lock() is acquired. Consider a second port that has
joined but not yet taken the lock, while the first port either:

  - fails inside ptp_clock_register(), for example in
    posix_clock_register(), or
  - is unbound, so lan8814_remove() clears the last bit and
    unregisters the PHC.

The second port then sees ports == 0 and registers a new PHC on the
old struct.

ptp_clock_register() writes into the caller's info. When neither
getcycles64 nor getcyclesx64 is provided, it sets
info->getcycles64 = ptp_getcycles64. When either one is already set,
it sets ptp->has_cycles = true.

__lan8814_ptp_probe_once() fills in shared->ptp_clock_info field by
field and never clears getcycles64. On the second registration it
still holds ptp_getcycles64 from the first call, so the new clock
gets has_cycles = true.

ptp_clock_freerun() then returns false even while virtual clocks are
in use. The settime, adjtime and adjfine paths no longer return -EBUSY
for the physical clock, and userspace can step or slew it under the
vclocks.

The trigger needs a probe/unbind overlap or a failed registration,
but this patch adds the re-run path. Would it be better to clear
shared->ptp_clock_info before filling it in? Another option is to copy
it from a static const template, as lan8841_probe() does with
lan8841_ptp_clock_info. Or should a package whose PHC was torn down
not be reused for a new registration at all?

[Severity: Low]
Can the PHY interrupt thread race with this last-port teardown?

This branch frees the ptp_clock and clears shared->ptp_clock and
shared->phydev while holding only phy_package_lock(), which is
bus->shared_lock. The IRQ consumer holds only shared->shared_lock:

lan8814_handle_interrupt()
  lan8814_handle_gpio_interrupt()
    mutex_lock(&shared->shared_lock);
    lan8814_gpio_process_cap(shared)
      phydev = shared->phydev;
      lanphy_modify_page_reg(phydev, ...);
      ...
      ptp_clock_event(shared->ptp_clock, &ptp_event);

On a PTP-capable SKU, lan8814_handle_interrupt() calls
lan8814_handle_gpio_interrupt() on every interrupt, so a plain link
interrupt gets here. phy_remove() calls drv->remove but does not free the
PHY IRQ. If the PHY is still attached during a sysfs unbind, the removing
port's threaded IRQ can run while this code runs.

If the IRQ runs between ptp_clock_unregister() and the NULL stores,
ptp_clock_event() touches a freed ptp_clock. If it runs after the stores
but before phy_remove() clears phydev->drv, lanphy_modify_page_reg() gets
a NULL phydev.

The commit message says the switch happens "under the same lock used by
clock operations", but that holds only for the else-if branch below.

The IRQ outliving drv->remove is an older phylib weakness. Before this
patch, the package priv was already freed under a live IRQ. This patch
opens a new variant of that window. Should the IRQ path be excluded here
as well?

> +	} else if (shared->phydev == phydev) {
> +		/* All ports can access the common registers. */
> +		mutex_lock(&shared->shared_lock);
> +		shared->phydev = mdiobus_get_phy(phydev->mdio.bus,
> +						 __ffs(shared->ports));
> +		mutex_unlock(&shared->shared_lock);
> +	}

[Severity: Low]
The PHC is still registered with the first probing port as its parent,
in __lan8814_ptp_probe_once():

	shared->ptp_clock = ptp_clock_register(&shared->ptp_clock_info,
					       &phydev->mdio.dev);

ptp_clock_register() then sets ptp->dev.parent = parent.

When that port leaves first, this branch only moves shared->phydev to
another port. The ptpN device remains a child of the departing port's
device.

mdiobus_unregister() removes devices in address order. The owning port,
usually the lowest address, goes through device_del() while ptpN is
still registered. Removing the parent's sysfs directory also removes the
ptpN node, including the pins group and the /sys/class/ptp/ptpN target,
even though the PHC is still registered. The KOBJ_REMOVE uevent that the
last port's ptp_clock_unregister() sends later then has a truncated
DEVPATH.

There is no use-after-free here, because device_add() holds a reference
on the parent. Still, is this leftover tie between the PHC and the first
port intended, given that the pins and the MDIO accessor were moved off
that port?

> +	phy_package_unlock(phydev);
> +}

[ ... ]

> @@ -6210,11 +6252,15 @@ static int lan8842_probe(struct phy_device *phydev)
>  	if (ret)
>  		return ret;
>  
> -	if (phy_package_init_once(phydev)) {
> +	shared = phy_package_get_priv(phydev);
> +	phy_package_lock(phydev);
> +	if (!shared->ports)
>  		ret = lan8842_ptp_probe_once(phydev);
> -		if (ret)
> -			return ret;
> -	}
> +	if (!ret)
> +		shared->ports |= BIT(phydev->mdio.addr);
> +	phy_package_unlock(phydev);
> +	if (ret)
> +		return ret;

[Severity: Low]
This isn't a bug, but the commit message only describes the multi-port
LAN8814 package. This hunk, plus the .remove added to the LAN8842
ksphy_driver[] entry, also changes LAN8842.

Before this patch the LAN8842 PHC was never unregistered either. That
behaviour came from 13d8f54d92a9 ("net: phy: micrel: Add PTP support for
lan8842"), which the commit message doesn't mention.

lan8814_probe() also now returns errors from lanphy_read_page_reg() and
devm_phy_package_join(), which it used to ignore.

Stable backports are not affected, since ece19502834d predates
13d8f54d92a9. Could the commit message still mention LAN8842, the second
originating commit, and the new error handling in lan8814_probe()?

[ ... ]

> @@ -6952,6 +6998,7 @@ static struct phy_driver ksphy_driver[] = {
>  	.config_init	= lan8814_config_init,
>  	.driver_data	= &lan8814_type,
>  	.probe		= lan8814_probe,
> +	.remove		= lan8814_remove,
>  	.soft_reset	= genphy_soft_reset,
>  	.read_status	= ksz9031_read_status,
>  	.get_sset_count	= kszphy_get_sset_count,

[ ... ]

> @@ -7003,6 +7050,7 @@ static struct phy_driver ksphy_driver[] = {
>  	.flags		= PHY_POLL_CABLE_TEST,
>  	.driver_data	= &lan8814_type,
>  	.probe		= lan8842_probe,
> +	.remove		= lan8814_remove,
>  	.config_init	= lan8842_config_init,
>  	.config_intr	= lan8842_config_intr,
>  	.inband_caps	= lan8842_inband_caps,

[Severity: High]
This is a pre-existing issue that this patch didn't introduce, but the
LAN8841 entry between these two has the same PHC lifetime problem, and
this patch doesn't change it. lan8841_probe() registers a PHC backed by
devm memory:

lan8841_probe() {
    ...
	ptp_priv->pin_config = devm_kzalloc_objs(&phydev->mdio.dev,
						 *ptp_priv->pin_config,
						 LAN8841_PTP_GPIO_NUM);
    ...
	ptp_priv->ptp_clock_info = lan8841_ptp_clock_info;
	ptp_priv->ptp_clock_info.pin_config = ptp_priv->pin_config;
	ptp_priv->ptp_clock = ptp_clock_register(&ptp_priv->ptp_clock_info,
						 &phydev->mdio.dev);
    ...
}

ptp_priv is embedded in kszphy_priv, which kszphy_probe() allocates with
devm_kzalloc_obj(). The LAN8841 ksphy_driver[] entry has no .remove.
After this patch, the only ptp_clock_unregister() in micrel.c is in
lan8814_remove(), which is wired only to the LAN8814 and LAN8842 entries.

When a LAN8841 is unbound through sysfs or by rmmod micrel, devres frees
kszphy_priv and pin_config while the PHC stays registered. Wouldn't a
later clock_gettime(), clock_adjtime() or ioctl on /dev/ptpN then
dereference the freed ptp->info and ptp->info->pin_config?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210130948.212574-1-liguangshuo%40mail.sdu.edu.cn
