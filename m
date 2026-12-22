Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960068;
	b=MGJscRHR8RCunvg80Oy6PMK9EyshrGvdt3WAE3CVmP4xZevnCuoVzSze1oMjCNl8Ne2L
	 nrz+oA2kX1ro7sS28sNgDGD90MeR76UFPstgaI0GbKuhDZodU50GiZQSnF+P0BDmKkIUv
	 ZjW1J+FxBXB+66oVGiJeDwBR01OGr3xfy7BH81tZIb1rGkzRZCoozNP8xQn9jEFwA/70v
	 TDMrzaE3Nq+EzK67jbmG0p8YiM2+ny/adAK9PPiwAsAq1lLXbkXUS4cPauYegZ0ECouIu
	 GJfDiYn75Pl/+Udjegqk0kNw2U6m0fz6HCVwzqVSJFE57Tq8xuo8vmXiP+u2LtQqnqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s5O63hQWzMCUD1vfpkOFxz2maTAR6Wg6dYizzaTRk6U=;
	b=JY42BjDppLXAUTM/VZRpJS/Wcw3qFAcUADaiSnXWWV/hF0RTnP5kloVnWgd0zDFzWa5H
	 yjWGto6VDyL2nKrIjQ3PrNkN+oP0TuxRfJ5K8QhZhOHzSAt39K1EAKt33kFy1oJVK19Px
	 O3c2HZl+jE0m9sfeieFg8dTEAhN1a+giVlTj2Lz5jBWwvPEN8QOS0Zw9aRBda59lwPlsn
	 IaLMQA8Cue8919ylOci4+9uS+iD4mmqA2mCfVzjrvkPjVbh+csDl+PnQ2uhuRedvdEFEL
	 cIEO4L5/XtHpFsNTY+nU4zRzyK82yjTQAkdjumr0UZspyEIeRJXfUFPAM3U52Xfndsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYbCBpL8;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91F5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYbCBpL8
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5608e3fb9f5so11728911cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960067; x=1798564867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5O63hQWzMCUD1vfpkOFxz2maTAR6Wg6dYizzaTRk6U=;
        b=IYbCBpL8EwsUcMx1yZfKK+G9bL498lDlHjqr4aUj3tdaBx5pf/wFENvb1blSA8zzAh
         3u+CBH+IfJ8lu8OalUqKyyiyo+P5Ywe5NJgJDKI4iTomVyHfGBZYH+MoZlPvcbrkK59Z
         /kxOsFCAWB0pzAajGf6/cTTvvD08JgMWJEIexlSblGra6zyCyK3DiUO2lNO70v7fA8PL
         PKZJRlfZXnQMZJTPF++En4fMXE5Z33LaXBBI6g0vM2gRqelt5ffV/efeHmGxr0/2ujtS
         W/pFVC/N4FlAuD2tgghWhOKMXOYQZWTr+jl7vpU4GQwKyEuciWzdmuJOiX3xUWcj1gD0
         0SoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960067; x=1798564867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5O63hQWzMCUD1vfpkOFxz2maTAR6Wg6dYizzaTRk6U=;
        b=ee3YgTITlSyDqFhaycveHVVnipLqLeOU46onCOzLYH6D/IvBEaxooLBqnzVzDmkwRW
         eOfL3UEzI+H/i0/TjPYS1bU/9JHS/7947dC4Tp+VpkYM0MV0ARivO/T4ofGIbHFrwrw4
         dN/kyDywZXlxylvvyawOVPwraRUXEy5jcBxplOvf1ZEVhRg07PnqKB6/wvUWRBL0BLdG
         lokarHFTzTjb6dgsNCj+3GeAbic0uSzD5pb75VfeaNAM9M7aX6CNqCVCF5c6LTerd/7+
         zmIgYXUqGMBZFacY/p/0JR7ZTBDTHVMkLaxAY6lwzhUSxiawZc97gTVKl9z3ymXanA4Y
         sxMA==
X-Forwarded-Encrypted: i=1; AL+hErEUy8T5AjjfKgM13pUPUoLU21QOIHvj4qdkS7icxejH2Fmh891UDS2ag1uQvb74xzwowzQmiv5mMajJSbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLudN565vqnNQbPSB0omKUQArOy2CB4CazhcCHmbePoj04lS2B
	PE0SWfQXKnc0aH2GdZp5T5kYrTn7UCA/I6aYeVRtG6KuqzqLutLWMd8N
X-Gm-Gg: AZFdTZe/d9bdG2FSuvyaFqW9PDEunjcgnLCHuh9ifUdDu9JRScWrT9QunKE4A8si8HE
	n0te1T26z25UZ/NFGZKQ/ae/xjoe+8PdmtQLVVR2U9rFeJOsi9ZS8hKXf8dEFgv32uVXAJvM1Ff
	Sz8cuTBINfzw1uNBFM2K7m/bTR0635/UA//eJryj+BYDJCVhcrNuPVBALozOPCdy0Y2wHHAO5ao
	kpc3JuYM4TsfhbOry0Z3LlKfCu2PjVQmLWhmdjxVfT3LfoU10Mi33Wjx1uegyI/lbhGFCLk8gKE
	EkIVC8SdR3xQ1DOw6enY950Igsde2KCCDOlRvXeR2mFgLw3r+PV/kYbY1VkKXpQ4IrSnylyEIf/
	gVIUfYRg2R25FKO7sJyQB1gTPoU33GLIDSJCChVmZFAYmaccVe65sxmMu3MGaCVXsEGDLQb61qM
	g/0w3LZYH7Er6Gkv/DJlufVBndBZM1t6Y09by2smtx7a6XxAkyDk1EZv5CgcaV779iA45aUq/Jh
	oO7/sw4IQAxmVS5V6r3sfSL54NeIDk5ksMn1pFFtWKOu5OnDBO/HqoOzS7Q/xaBWPAARB++MtN6
	JEuS62aafcEow2DiiUGMXRuNL8tEfDW01omLaBVSM2YWg4um61q6UnuryJZGWrzh17Gcty68PP3
	xCA==
X-Received: by 2002:a05:622a:1aa8:b0:560:6bdb:193b with SMTP id d75a77b69052e-5608f46fd3cmr50178471cf.56.1797960066383;
        Tue, 22 Dec 2026 09:21:06 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9545394e5dfsm498484385a.4.2026.12.22.09.21.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:21:05 -0800 (PST)
Message-ID: <a6b3e834-63f3-4bc7-ae89-c3be8db4f00a@gmail.com>
Date: Tue, 22 Dec 2026 09:21:01 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-10-f.fainelli@gmail.com>
 <179753432981.3147.4646278788598639214@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179753432981.3147.4646278788598639214@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 11:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: phy: unpaired second phy_suspend() on error in
>    phy_init_hw_and_resume()
> - [Medium] net: au1000: au1000_suspend() aborts system suspend on -EBUSY
>    from phy_suspend()
> - [Low] The subject "net: au1000: keep the MAC stopped until the PHY link
>    is ready" names a MAC/PHY ordering fix in one driver.
> 
> --
> 
> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> This commit changes au1000 open and resume so the PHY is initialized and
> resumed before the MAC is set up. MAC RX/TX stays disabled until the
> link-up callback runs. The commit also adds system sleep callbacks to the
> driver, marks every PHY on the bus as mac_managed_pm, and adds a new
> exported phylib helper, phy_init_hw_and_resume().
> 
>> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> [Severity: Low]
> This isn't a bug, but could this be split into several patches?
> 
> The subject only describes a MAC/PHY ordering change in au1000. The commit
> carries a Fixes: tag, and it also includes:
> 
> - a new phylib core export, phy_init_hw_and_resume(), added to
>    drivers/net/phy/phy_device.c with EXPORT_SYMBOL_GPL and declared in
>    include/linux/phy.h. It changes how phydev->suspended is handled after
>    a failed reset or resume.
> 
> - new system sleep support in a driver that had none before. This covers
>    au1000_suspend(), au1000_resume(), au1000_pm_ops with
>    pm_sleep_ptr(&au1000_pm_ops), and the detach and IRQ masking logic
>    driven by the new pm_suspended and irq_suspended fields.
> 
> - a probe-time loop in au1000_probe() that turns off phylib MDIO bus PM
>    for every PHY on the bus, including PHYs that are never attached:
> 
> 	mdiobus_for_each_phy(aup->mii_bus, phydev)
> 		phydev->mac_managed_pm = true;
> 
> The body describes each of these. Still, phylib reviewers who filter on
> a "net: phy:" prefix could miss the new helper. Stable backports would
> also take all of this in as a single fix.
> 
> Would it make sense to send phy_init_hw_and_resume() as its own
> "net: phy:" patch ahead of the driver change? The suspend/resume support
> could either go in its own patch or be mentioned in the subject.

Yes. I've split v7 patch 9 into three patches in v8.

       09/12 net: phy: add helpers for MAC-managed PHY power transitions
       10/12 net: au1000: keep the MAC stopped until the PHY link is ready
       11/12 net: au1000: stop the MAC before PHY suspend during system 
sleep

The MAC ordering commit now explicitly names the companion patch "net: 
phy: smsc: wait for LAN83C183 power-down recovery".

All 43 host PM tests pass under ASan and UBSan. The failure and WoL 
cases used simulated PHY callbacks. I did not test RTL8211F hardware.

> 
>> Fixing the reproduced hang requires both the
>> LAN83C183 recovery delay and the MAC/PHY ordering in this patch.
> 
> This sentence doesn't name the commit that adds the recovery delay. Could
> it reference "net: phy: smsc: wait for LAN83C183 power-down recovery"
> directly?
> 
> [ ... ]
> 
>> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
>> --- a/drivers/net/phy/phy_device.c
>> +++ b/drivers/net/phy/phy_device.c
>> @@ -2141,6 +2141,42 @@ int phy_resume(struct phy_device *phydev)
>>   }
>>   EXPORT_SYMBOL(phy_resume);
>>   
>> +/**
>> + * phy_init_hw_and_resume - initialize and resume a stopped PHY
>> + * @phydev: PHY device to bring up
>> + *
>> + * The caller must serialize this with other power transitions and keep
>> + * the PHY state machine stopped. On failure, try to suspend the PHY again
>> + * before the caller removes access to the MDIO bus.
>> + *
>> + * Return: Zero on success or the original setup error.
>> + */
>> +int phy_init_hw_and_resume(struct phy_device *phydev)
>> +{
>> +	int ret, err;
>> +
>> +	ret = phy_init_hw(phydev);
>> +
>> +	mutex_lock(&phydev->lock);
>> +	if (!ret)
>> +		ret = __phy_resume(phydev);
>> +	/* Even a failed reset or resume may have powered up the PHY. */
>> +	if (ret)
>> +		phydev->suspended = false;
>> +	mutex_unlock(&phydev->lock);
>> +
>> +	if (ret) {
>> +		/* Checking WoL in phy_suspend() can take phydev->lock. */
>> +		err = phy_suspend(phydev);
>> +		if (err)
>> +			phydev_warn(phydev, "failed to suspend after setup error: %d\n",
>> +				    err);
>> +	}
>> +
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(phy_init_hw_and_resume);
>> +
>>   /**
>>    * phy_reset_after_clk_enable - perform a PHY reset if needed
>>    * @phydev: target phy_device struct
> 
> [Severity: Medium]
> Can this call phydrv->suspend() twice in a row without a resume in
> between?

Yes. With a suspended PHY, no soft_reset callback and a failing 
config_init(), I reproduced two suspend calls and zero resume calls in a 
host harness. V7 cleared phydev->suspended even though it never reached 
__phy_resume().

V8 preserves the state left by phy_init_hw() on error. If the PHY is 
still suspended, cleanup skips the driver callback. If a reset has 
cleared the flag, cleanup can still power the PHY down. This also covers 
genphy_soft_reset() clearing the flag before reset polling times out.

The helper now clears the flag itself only if __phy_resume() was called 
and failed, since the callback may already have powered up the PHY. 
Cleanup runs after dropping phydev->lock and preserves the original 
setup error.

> 
> If the PHY was suspended on close or system suspend,
> phydev->suspended is true on entry. Now suppose phy_init_hw() fails
> before any reset runs. One example is a driver with no soft_reset
> callback whose config_init(), phy_scan_fixups() or config_intr()
> returns an error.
> 
> In that case __phy_resume() is skipped and phydrv->resume() never
> runs. This path still clears phydev->suspended, so the following
> phy_suspend() gets past its suspended guard and calls
> phydrv->suspend() a second time.
> 
> au1000 itself only sees the LAN83C183, but phy_init_hw_and_resume()
> is exported as a generic phylib helper. Some PHY drivers expect
> suspend and resume to be paired. RTL8211F has no soft_reset, and
> rtl821x_suspend() calls clk_disable_unprepare(priv->clk) on every
> successful suspend. A second suspend without rtl821x_resume() in
> between would unbalance the clock enable and prepare counts and
> trigger clock framework warnings.
> 
> phy_init_hw() already clears phydev->suspended after a successful
> soft_reset. Could the forced clear here be limited to the cases where
> a reset or __phy_resume() was actually attempted? A failure before
> either of them would then leave phy_suspend() as a no-op.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -947,31 +988,105 @@ static int au1000_open(struct net_device *dev)
>>   	return 0;
>>   }
>>   
>> -static int au1000_close(struct net_device *dev)
>> +/* The IRQ and TX queue must be quiescent before resetting the rings. */
>> +static void au1000_stop(struct net_device *dev)
>>   {
>> +	struct au1000_private *aup = netdev_priv(dev);
>>   	unsigned long flags;
>> -	struct au1000_private *const aup = netdev_priv(dev);
>> +	bool wait;
>>   
>> -	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
>> +	/* phy_stop() need not deliver a link-down callback. */
>> +	spin_lock_irqsave(&aup->lock, flags);
>> +	wait = aup->mac_enabled && au1000_disable_rx_tx(dev);
>> +	spin_unlock_irqrestore(&aup->lock, flags);
>> +	if (wait)
>> +		usleep_range(10000, 11000);
>>   
>>   	if (dev->phydev)
>>   		phy_stop(dev->phydev);
>> +	au1000_reset_mac(dev);
>> +}
>>   
>> -	spin_lock_irqsave(&aup->lock, flags);
>> -
>> -	au1000_reset_mac_unlocked(dev);
>> -
>> -	/* stop the device */
>> -	netif_stop_queue(dev);
>> +static int au1000_close(struct net_device *dev)
>> +{
>> +	struct au1000_private *aup = netdev_priv(dev);
>>   
>> -	spin_unlock_irqrestore(&aup->lock, flags);
>> +	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
>>   
>> -	/* disable the interrupt */
>>   	free_irq(dev->irq, dev);
>> +	if (!aup->irq_suspended) {
>> +		netif_stop_queue(dev);
>> +		au1000_stop(dev);
>> +	} else {
>> +		/* Stay detached during sleep, but allow ifup after a failed resume. */
>> +		aup->irq_suspended = false;
>> +		if (!aup->pm_suspended)
>> +			netif_device_attach(dev);
>> +	}
>>   
>>   	return 0;
>>   }
>>   
>> +static int au1000_suspend(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	if (netif_running(dev) && !aup->irq_suspended) {
>> +		netif_device_detach(dev);
>> +		/* Drain TX after the last IRQ that could wake the queue. */
>> +		disable_irq(dev->irq);
>> +		aup->irq_suspended = true;
>> +		netif_tx_disable(dev);
>> +		au1000_stop(dev);
>> +	} else {
>> +		/* Down or still stopped after a failed resume. */
>> +		if (dev->phydev)
>> +			ret = phy_suspend(dev->phydev);
>> +		au1000_reset_mac(dev);
>> +		if (ret)
>> +			goto out;
>> +
>> +		/* Block opens until resume, including on a PHY-less MAC. */
>> +		netif_device_detach(dev);
>> +	}
>> +	aup->pm_suspended = true;
>> +out:
>> +	rtnl_unlock();
>> +	return ret;
>> +}
>> +
>> +static int au1000_resume(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	aup->pm_suspended = false;
>> +
>> +	/* A close during sleep may have freed the IRQ. */
>> +	if (aup->irq_suspended) {
>> +		ret = au1000_start(dev);
>> +		if (ret)
>> +			goto out;
>> +
>> +		enable_irq(dev->irq);
>> +		aup->irq_suspended = false;
>> +		if (dev->phydev)
>> +			phy_start(dev->phydev);
>> +	}
>> +
>> +	netif_device_attach(dev);
>> +out:
>> +	rtnl_unlock();
>> +	return ret;
>> +}
>> +
>> +static DEFINE_SIMPLE_DEV_PM_OPS(au1000_pm_ops, au1000_suspend, au1000_resume);
>> +
>>   /*
>>    * Au1000 transmit routine.
>>    */
> 
> [Severity: Medium]
> Does this abort system suspend when the PHY reports WoL?

Yes. I reproduced -EBUSY with the interface down and on a subsequent 
suspend after a failed resume.

V8 adds phy_suspend_for_pm() so phylib can return success at the point 
where it decides to keep the PHY awake for WoL. This lets au1000 gate 
the MAC clock, detach the netdev and complete suspend.

A blanket exception for -EBUSY in the MAC driver would also hide real 
driver errors. In particular, a PHY_ALWAYS_CALL_SUSPEND driver stillgets 
its callback and any error it returns is propagated. Existing callers of 
phy_suspend() retain the original behavior.


> 
> phy_suspend() returns -EBUSY when phydev->wol_enabled ends up true and
> the driver does not set PHY_ALWAYS_CALL_SUSPEND. The flag comes from
> phy_may_wakeup() or netdev->ethtool->wol_enabled. A PHY driver whose
> get_wol() reports WoL as enabled, for example from strap or bootloader
> settings, is enough to set it. That -EBUSY is the normal signal that
> the PHY has to stay powered, not a failure.
> 
> In the running branch the same condition is harmless. au1000_stop()
> calls phy_stop(), and _phy_state_machine_post_work() ignores the
> return value of phy_suspend().
> 
> This branch handles an interface that is down or still stopped after
> a failed resume. Here the -EBUSY is returned from the dev_pm_ops
> suspend callback, so the PM core aborts the whole system suspend.
> netif_device_detach() and pm_suspended = true are skipped as well,
> even though au1000_reset_mac() has already gated the MAC.
> 
> mac_managed_pm now keeps the MDIO bus PM path from handling the PHY.
> Given that, should -EBUSY here be treated as the PHY staying awake for
> WoL and let suspend continue? Or is there a reason a down interface
> must fail suspend in that case?
> 

pw-bot: cr
-- 
Florian
