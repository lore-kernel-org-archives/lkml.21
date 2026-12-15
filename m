Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307204;
	b=sn0o3JSbVZ1+S1p3WWeAujPMyLFKdwX2/AA1zjZ7e6bAfm24pqwgvWGum6S0CGAutgsR
	 ilMtOH7M4lRlQ3HrOhfe8EvGdkYFx3PmK/amRjVNGI9kCh2f1t1byE4FowEgqAGLNH73b
	 q6/RzXYt+jmBh5J0gUYk6jRBdV4htp74rqp+slv3cAJuFJ+QZZyQxFz9IC890GI7LCNEs
	 6XLCnnPJBQNTHAkQknYW5v46KlTCp1IROPrPMRnRNhEcgpKD1n58gaDRbv6qyFV2H/KoH
	 HoXTBwyTLhuc6BEm7tqjOyMnxzURDm44lBK6HDVy+nC67GErGsYqE4Dj7TcRhr237jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rZGshyr1m3Ig04KB0Hp3G+UolTZaeufRmCuCM6FEjSA=;
	b=dn1qFDeDtHh3m91pV1J1g5qcCqewlK+V30n8gzV4DPGsCdlordFDxqeg/MKr/twC3M3R
	 yzYo48AH7WLEvdXqID2NM8hXDbh5Xkf/Ef0pPEsRbz2o+bgTHtnIyLM+a5jl5Q5n8fXZw
	 X7R4r3368gUeMA7d68B4IU8qlwxzArBUntDkylARoH/4AXzJODUmBO3Enyy5WGcs7Ujwt
	 CCsAsj//ilkF6A7w/Jxt9UuYzQdHfTMaVoYf5sVsG46qBoWinF8ObDB5lm1qVhp7uUpZc
	 83XoWvmCLvNhP6G3932/65xmH0IqeAWEnyu+o3AZ+/vIZAymzpd3YxoraK+IrnAiHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQFs04db;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08011606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08011606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQFs04db
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so417282eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307203; x=1797912003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZGshyr1m3Ig04KB0Hp3G+UolTZaeufRmCuCM6FEjSA=;
        b=KQFs04dbvSqobKDj0fjISR/DheDgOCOYULWxsuCiAgitv7zGXj4zWVyEeVOZcagq7p
         H+L9Y1SI3+6jWrCLaLGu9GBvugkP2gnjJj2GXl10IqTC+4/IXrvnZzO8tQovZiQyt7b1
         W69BusToE3/yJaajIVWg+ysDzYZy53w+cUs4gVXLzLWh/W1EKRFbcqmAUieCwZ+oB3O5
         44R+2igZQiqUb18cX15m16oBqP0fh4fk0GWKInbX83yTTYGdJGdVYZ+DOJsCdO6MIS3d
         m8YMYBXv0PjTcVEji7TKmYrt7EqA0y7pzLxEExxB7xpEUwpvgRlnwA1++gJYW+5YpX7l
         hciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307203; x=1797912003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZGshyr1m3Ig04KB0Hp3G+UolTZaeufRmCuCM6FEjSA=;
        b=2TValBM4xB6KCIsnmoCePpoDf+4pa/Ar0l/5/zHjzDoVQjEEKaVLRRoJZ0XgiL33EQ
         bP8Xve8dm7cdWnWCdECXycC+0jcH/lrQSxFX49DCbeeowrU8u2whIXLPKB8JZLjsopGC
         FfPSt7L5QrEEF8YniFnc0smciK/zI8+qDl0CyjQb1MqjNJdDrqmnpQS+T3KihvAqctTZ
         wdxh5SfykfFit3pGFMBy9brYLkwTdN+kvq6uHf3NhBv3DTJ6jHOYkGvVReAoP4vXysXp
         D+Asa0vh3kmRvj7ZAKalEc1uzglQ2bEMFTjd8hkRpOEg7wh560w42rk8qxOH9g7j8dTV
         VPYA==
X-Forwarded-Encrypted: i=1; AL+hErGvA6Mzj8y/T9JxOrKep81fqPXqbbid/BNxwp4CcDIRAjFZbNbHZLB8cY+JFgfwnk2zZwFUFkUgfI2OSrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8WsLuY7dK+ESRyioPx+XsWZBlLRI2qETAeX2SuQ1ukOrSvsOQ
	IyPCDP3M9bMoI8lwMBS8d5v4YLzyz030udzeZBBxoJBOLsp4q+0TozVG
X-Gm-Gg: AZFdTZdO/XSnq7tafEg2O8KkFdwqsi3gQPIViZKmTaiBQwvhxQGWxtnqfs2aqQId6RF
	0iSpjDASglnxv/lFEFDjJCgYnWyOL6955odWDp1kfCOdNGhW4S6fXmhCoes5TkoRvBGykb+Bcw9
	R7wIz60ip0TdaupmIqHAIkg4X4gZ+9jd87wFR25dGpIusRES/SP5nYWg/aDGN0GqvCVF/2RrfHz
	r34rmy416CqYkqAxggS/ka1sFaRmm5Aki+7EHYa/5GcdbHuh5a5b0M9cZMKAbaLgn1yRfGTpqdM
	5dOX5OUtgshlSjHXD5Qr6uQZlraRJ8j3up5bMnxek1VeXU/7OQODSofx+LiMdfEIww1Y/vQSMWB
	HvcivuoNogOJOtv7nHKsF2zCo/HifibtuDoCTmPWRGJOWmrVLzXgNXexTCNWbuuv0L/dLNeWEK6
	IF+OSqRiyPsPpFGYmbYVxQEB13qhFEAAbiJni3GMgi7hENesL52yuh4JFynYm6c4HsjsmngNDg0
	Skl48sgpjGyfUvWg+84ZWDH4ZFyuPhwioYs/qN4J8YXbtngnjZW1qdCQrl7ol5H7al8WigfuQMN
	kqBBj6VQ/B/vaEOEIm13Zkb/TWfabAJ9lMJwkWeJtWPH+mLU1JeVCO3BD10P4Ur1PiChGszGF8U
	Pg6g=
X-Received: by 2002:a05:693c:2295:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38a40ad8803mr1006643eec.19.1797307201982;
        Mon, 14 Dec 2026 20:00:01 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a6510esm1532153eec.24.2026.12.14.20.00.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:00:01 -0800 (PST)
Message-ID: <cd84bcc0-2f69-4607-bbea-a79d896cc0d4@gmail.com>
Date: Mon, 14 Dec 2026 20:00:01 -0800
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
Subject: Re: [PATCH net v6 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261208010448.2916600-10-f.fainelli@gmail.com>
 <179691880335.3148.188934591645161063@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179691880335.3148.188934591645161063@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 8:06 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] Self-deadlock in au1000_suspend_failed_phy()
>    (drivers/net/ethernet/amd/au1000_eth.c:935-948).
> - [Medium] au1000_suspend() and au1000_resume() each sample
>    netif_running() in a separate rtnl_lock() section and assume it has…
> - [Low] net: au1000: direct mutation of internal phydev->suspended field
 > > --
> 
> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> This patch keeps the au1000 MAC RX/TX disabled until phylib reports
> link-up. It also resumes the PHY synchronously in au1000_open() before the
> MAC is initialized. Finally, it adds system sleep callbacks that manage PHY
> power from the MAC driver, marks every PHY on the MDIO bus as MAC-managed,
> and adds recovery for failed PHY initialization or resume.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ec28ed33bf698..8e769e469fd1a 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> @@ -916,8 +932,24 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
>>   	return IRQ_RETVAL(1);
>>   }
>>   
>> +static void au1000_suspend_failed_phy(struct net_device *dev)
>> +{
>> +	struct phy_device *phydev = dev->phydev;
>> +	int ret;
>> +
>> +	/* Initialization or resume may have powered up the PHY before failing. */
>> +	mutex_lock(&phydev->lock);
>> +	phydev->suspended = false;
>> +	ret = phy_suspend(phydev);
>> +	mutex_unlock(&phydev->lock);
> 
> [Severity: Low]
> This helper writes phydev->suspended directly from the MAC driver.
> As far as I can tell, no other Ethernet MAC driver does that. The
> field is only updated inside phylib, by phy_init_hw(), phy_suspend(),
> __phy_resume() and genphy_soft_reset().
> 
> Forcing the flag to false only to defeat the early return in
> phy_suspend() ties au1000 to phylib's internal suspend bookkeeping
> and to its locking rules. That coupling is also why the helper takes
> phydev->lock around phy_suspend() above. If phylib later changes how
> it tracks suspended, for example on a failed phy_init_hw() or
> __phy_resume(), this driver will silently go out of sync.
> 
> The rest of the series does not change this code.
> 
> A failed phy_init_hw() or phy_resume() can leave the PHY powered
> while phydev->suspended still says it is powered down. Isn't that a
> phylib problem that every MAC driver could hit? Would it be better to
> fix the bookkeeping in those phylib error paths, or add a phylib
> helper for this case, rather than open-coding it here?

Agreed. I've introduced phy_init_hw_and_resume() to handle PHY
initialization, resume and error recovery within phylib.

A failed reset or resume may have powered up the PHY while phylib
still considers it suspended. The helper invalidates the cached
suspend state under the PHY lock, releases the lock and then calls
phy_suspend(). This preserves the original setup error if the
subsequent attempt to power down the PHY also fails.

The MAC driver no longer modifies phydev->suspended directly.

> 
> [Severity: High]
> Can this deadlock on phydev->lock?

Yes. phy_suspend() can reach phy_ethtool_get_wol(), which acquires
phydev->lock again. This can happen even when WoL is disabled, since
the query itself takes the lock. The LAN83C183 on the MTX-1 does not
implement get_wol(), which explains why this escaped hardware testing.

> 
> Once suspended is cleared, phy_suspend() goes on to call phy_may_wakeup().
> If the PHY does not use driver-model wakeup, that path takes the same
> mutex again:
> 
> au1000_suspend_failed_phy()
>    mutex_lock(&phydev->lock)
>    phy_suspend()
>      phy_may_wakeup()
>        phy_drv_wol_enabled()
>          phy_ethtool_get_wol()
>              if (phydev->drv && phydev->drv->get_wol) {
>                  mutex_lock(&phydev->lock);
> 
> For example, the SMSC LAN874x entries in drivers/net/phy/smsc.c set
> .get_wol = lan874x_get_wol and never call device_set_wakeup_capable().
> The LAN83C183 driver used in the MTX-1 testing has no .get_wol, so this
> would not show up on that board.
> 
> This helper runs from the err_reset paths in au1000_open(), which holds
> RTNL via ndo_open, and in au1000_resume(), after rtnl_lock(). If
> phy_init_hw() or phy_resume() fails, the task would hang with RTNL held.
> In the resume case, system resume would also never complete.
> 
> The rest of the series does not change this code.
> 
> phylib calls phy_suspend() without holding phydev->lock, for example in
> _phy_state_machine_post_work(). Could this helper hold the lock only around
> the suspended bookkeeping and call phy_suspend() after unlocking?
> 
>> +	if (ret)
>> +		netdev_warn(dev, "failed to suspend PHY after setup error: %d\n",
>> +			    ret);
>> +}
> 
> [ ... ]
> 
>> @@ -969,9 +1018,91 @@ static int au1000_close(struct net_device *dev)
> 
> [ ... ]
> 
>> +static int au1000_suspend(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	unsigned long flags;
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	if (netif_running(dev)) {
> 
> [ ... ]
> 
>> +	} else if (dev->phydev) {
>> +		ret = phy_suspend(dev->phydev);
>> +	}
>> +
>> +	/* The final PHY MDIO access may have enabled the MAC clock. */
>> +	au1000_reset_mac(dev);
>> +out:
>> +	rtnl_unlock();
>> +	return ret;
>> +}
>> +
>> +static int au1000_resume(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	unsigned long flags;
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	if (!netif_running(dev)) {
>> +		/* Open will restore PHY configuration before starting the MAC. */
>> +		netif_device_attach(dev);
>> +		goto out;
>> +	}
> 
> [ ... ]
> 
>> +	au1000_init(dev);
>> +	enable_irq(dev->irq);
>> +	if (dev->phydev)
>> +		phy_start(dev->phydev);
> 
> [Severity: Medium]
> Can au1000_resume() safely assume that netif_running() still matches what
> au1000_suspend() saw?
> 
> The two callbacks take rtnl_lock() separately. When the interface is down,
> au1000_suspend() does not call netif_device_detach(), so
> __LINK_STATE_PRESENT stays set.
> 
> Something could open the interface while the system is asleep. That could
> be userspace with CONFIG_SUSPEND_FREEZER=n, or a non-freezable kernel
> context calling dev_open(). The netif_device_present() check in
> __dev_open() would not block the open. au1000_open() would then request
> the IRQ, run au1000_init() and leave the PHY in PHY_UP.
> 
> au1000_resume() would then take the running branch over a live interface:
> 
> au1000_resume()
>    phy_init_hw()    <- PHY soft reset under a running state machine
>    au1000_init()    <- MAC reset and ring re-init
>    enable_irq()     <- no matching disable_irq(), unbalanced enable WARN
>    phy_start()      <- state is not READY/HALTED, "called from state" WARN
> 
> The running branch copes with a close during sleep through the PHY_HALTED
> check and netif_device_attach() in au1000_close(). The down branch does
> not seem to have an equivalent guard.
> 
> Would detaching the netdev in the down branch as well, or recording which
> path au1000_suspend() took, close this window?

I've implemented both. RTNL serializes each PM callback individually
but does not protect the interval between them.

V7 detaches the netdev regardless of its administrative state and
records whether suspend disabled the IRQ. Resume only restarts the MAC
and PHY and enables the IRQ when that recorded state requires it.

A close during sleep frees the IRQ and cancels the pending restart
while keeping the netdev detached until resume. Recovery through
ifdown/ifup after a failed resume remains supported.

I reproduced the recursive locking and open/resume interleaving issues
in a host harness. All 27 PM regression cases pass with v7 under
ASan/UBSan.

On MTX-1, all 11 boot-smoke checks passed, including 15 down/up cycles
and device PM testing with the interface up, down and never opened.
A separate check confirmed that BMCR_PDOWN remained set across a
device PM cycle with the interface down.

The hardware PM tests used pm_test=devices with freeze. Actual
suspend-to-RAM and PHY error injection on hardware remain untested.

pw-bot: cr
-- 
Florian

