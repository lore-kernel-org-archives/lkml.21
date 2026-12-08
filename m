Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690703;
	b=LjRKuGU4RbQv3gh4jEkvN4BKjEqcQEoLruJUagOpIj/iSSpeD7KnTfn02sYbgddMec/j
	 pLopko0f8UXbqZKRBx9WvBfpnsFLxfjTNEv8dALIU6ws8gjQPbzd8XLLTBPV4o+92hUCZ
	 gAYexL0MuU9ymtxUyyXU0GazOfD1iFn3rvI1WPyVyim2AeN0uS7qRk84NFC33N4FUEOp4
	 2W4aY3LO5q1J3fEXmEZJPy5pYr6ikCRNsQbpBQUrIJgHV6smD/5X7EskTo+r5nYfzURXW
	 n0LeE6wJ7Pzqmh3RVJEvBx5W8zXgz12PEsBl5m9XHnmlqJQ2h0o6JQUQDvUu/coLS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7CQtzruYgky8WDsqBQ4EQmDg+TiaSW5cPyibRcRQHnQ=;
	b=YjLEmI8w17qmVpoPy5dwfp1JlC5/xyBVAaxFL7/UPhPRZi6Cfh+wjmiWWDSJslibPVHb
	 alm/tmOH33gC/Z6xgHlAlpAGyZzRIhtQGMDZWw0antHfHf53miUXJYBXDZZ9z/Dmv7FOC
	 37IPbULgZaHwl9tG5NBb0yIvNBQ5+SSQeHABlf8terQWPHRudoyYTwXKDzW7lNFhiKjKd
	 Fq5udFA20pA0st8PvS8O3izmX3x9lLYxwEU0BO3magkfpIjLux+s2rCVJFgYl50Ibxaqh
	 T5TE4nxHw2KVMxcGGQsKdY9lRjE8DrjYjvCiR8QowBejYH0rYyH2Oyvn1c8tfNKb0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnVR0FwN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97849606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97849606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnVR0FwN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03eeda984so22542395ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690702; x=1797295502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CQtzruYgky8WDsqBQ4EQmDg+TiaSW5cPyibRcRQHnQ=;
        b=hnVR0FwNqF1Kf0xJyuBbjzuLjPyEhGObtyUy+8NaMJKnA1+frQD7LyKDnulvert67Z
         3oQee+DOYVktN4HD4AJRX/a6szJPe2NCaKXgQbMFZOiQb4N+E7MQFCG8gczluvEXnCvS
         W4h9ohgHvWUFOHsvaeqhs+RhdJjKYmskWfdsXxmK+QRAv9MDEjvxwL/U+HA0aa3jTW7N
         f7bH8paf/Z95KW3TJcka1usdVWpPdXBTwrN325iLjPw1q437c+CeBn9gSNSKRne6n0sk
         tq4zNgLfKMOxcti+9oHfJJY4frtpj/nLsa8mIpt2VDWV6TCw5FgdIuLsyIiXI/IQIRtr
         k3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690702; x=1797295502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7CQtzruYgky8WDsqBQ4EQmDg+TiaSW5cPyibRcRQHnQ=;
        b=0+wxcNVDBabRISLu3tcqSdDfo3mHE1sa+ShAnmni5XriVbeRQ7Hslx/0KkMGbGlw/G
         HNJVe5JEWDVEBCj/nM11ry+deyhD9yYiGjWHVjnu8RruZ962EMzsLIEOcSXu+00KagPi
         3egIZ/KaFfjfqnDlTAhAvAvY3rtEWM34x4YVg98Mb95Uk2E87Yz74J6VKKQIz0wEWQoi
         OBdQSJIYHZlyCs2KQo9aY49BjWKBen6wfa4KD1f2Q1jI3z44WVoyKTgZAy/xq/g4/450
         dlIe8R41RzCFGb9rzD2ajUudqkhP7UJW+kvexFHQI/aSiA8pfr30Iu+pHU2IlgxqqSkE
         ECXQ==
X-Forwarded-Encrypted: i=1; AL+hErG+WoA17sCM78VMxrOGJ1+k/yUXUWh1qoOQIn+suO/dHKmIIhvwQJIVk/sNdO6NWjZa9BGDFJsY/bkKt8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7QLLMzCvApMMxcAH+WsFyDm3jNtnsWI/UEzNRXsDmjE7BsR/2
	JRSoQiWt8o/GCNQgduRsGiIGBkFqdfKQzE4rhFfPASELrUWNHR+Ae663
X-Gm-Gg: AZFdTZdPE7IJkG+dDfkOEEHvSnrwv93ALSTBW9m6tdssozU48uHNctrrzRoFSmvoaLH
	HZBqdGp+JANCiyMl24OEJR/OBPTQtQ9CIO1XmbOtKOj301/ASrsSBBPGsQzXzfB3ywxk69VJteY
	uvMhE8iWAa9ifd9Hm5Djc8hMmMQREEzqvgHZs9StgLGzxTFQiGyzPBn3xbc/vYwGfpbJEhrRvT4
	oqaFl3xyxiHls5jSjXGbdgj6yDQFVSEqTWGcNFMq6ZHRuuyyAsLmPj9xs4K9mgCL69llbg5TL/M
	Y69iFi0bsgnYOvOuPc/wUspUyWLZ+TWUbDLOsHRKEE+xYvBO2vR5h8RGW0d8zi2OZOs9iuVahOl
	Xa9y6dxITxdelLF877lqjaRumJnUA1UmxQOz6BIqXj6u/GxfHDpJGQsuPuAdngPij4PghuF9jya
	8wK7I7GE0/aq+wGeNw2+8UP80Jqf6YNghLJhElEA3fn2ASn5JIEcZzlA3FYSloT6RQHviM3IF3u
	vdLuEUf4ipYl5JLQivAH4DkQrCtUtNc5sx6u+VdvBJE2snaXEe98DBgOwxEC3vYskew4Z0GTd0j
	kz5tDDGDBndc2vZqO4Xxln66ktWL+61zfk1PQcY2/uSUsNmM0Op8i5I=
X-Received: by 2002:a17:90b:1644:b0:3b3:cb22:72cc with SMTP id 98e67ed59e1d1-3b5e0637a23mr11129344a91.32.1796690701823;
        Mon, 07 Dec 2026 16:45:01 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm422333a91.0.2026.12.07.16.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:45:01 -0800 (PST)
Message-ID: <947f1a8c-5c36-4f1b-adf6-bcdec2c2b5b1@gmail.com>
Date: Mon, 7 Dec 2026 16:44:59 -0800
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
Subject: Re: [PATCH net v5 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261202224957.3043478-10-f.fainelli@gmail.com>
 <179634127950.3146.17178958985267882353@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179634127950.3146.17178958985267882353@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 15:41, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] au1000_resume() (drivers/net/ethernet/amd/au1000_eth.c) calls
>    phy_init_hw() and phy_resume() on the attached PHY before it checks…
> - [Low] net: au1000: missing discovery and runtime test context in
>    changelog
> 
> --
> 
> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> This patch keeps au1000 MAC RX/TX disabled until phylib reports link up
> and stops the MAC on link-down. au1000_open() now resumes the PHY
> synchronously before MAC initialization. The patch also adds system
> sleep PM ops that manage PHY power from the MAC driver, and marks every
> PHY on the MDIO bus as mac_managed_pm.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ec28ed33bf698..5bfafe52020f6 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> +static int au1000_resume(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	unsigned long flags;
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	spin_lock_irqsave(&aup->lock, flags);
>> +	aup->old_link = 0;
>> +	aup->old_speed = 0;
>> +	aup->old_duplex = -1;
>> +	spin_unlock_irqrestore(&aup->lock, flags);
>> +
>> +	if (dev->phydev) {
>> +		ret = phy_init_hw(dev->phydev);
>> +		if (ret)
>> +			goto err_reset;
>> +		ret = phy_resume(dev->phydev);
>> +		if (ret)
>> +			goto err_reset;
>> +	}
>> +
>> +	if (!netif_running(dev)) {
>> +		/* PHY reinitialization may have enabled the MAC for MDIO. */
>> +		au1000_reset_mac(dev);
>> +		netif_device_attach(dev);
>> +		goto out;
>> +	}
> 
> [Severity: Low]
> The changelog explains the mechanism in detail, but it still doesn't
> say how these problems were found or which of them were seen on real
> hardware.
> 
> On v4 you replied that the open/close/open hang on MTX-1 was hit
> during hardware testing, and that the other issues were found by code
> inspection. Jakub asked for that to be recorded in the changelog when
> the series was reposted:
> 
> https://lore.kernel.org/r/20261121103844.2c27eba4@kernel.org
> 
> This patch now bundles several separate changes:
> 
>    - the link-down MAC stop in au1000_adjust_link()
>    - the phy_init_hw()/phy_resume() ordering before au1000_init() in
>      au1000_open()
>    - the new au1000_suspend()/au1000_resume() PM ops
>    - setting mac_managed_pm on every PHY on the bus for the address 31
>      alias
>    - the failed-resume recovery through au1000_close()
> 
>>From your v4 reply, only the reopen hang appears to have been
> reproduced. A reader of the v5 log can't tell that.
> 
> Could you add a short paragraph that says which changes fix the
> reproduced MTX-1 reopen hang and which ones come from inspection or
> review? Please also say whether the system sleep paths and the alias
> handling were exercised on MTX-1 at all. That would make it much
> easier to judge the Fixes: tag and the risk of backporting this to
> stable.
> 
> [Severity: Medium]
> Does this power up the PHY of a down interface again after every
> system resume?
> 
> Here is the sequence. First ifup, then ifdown. au1000_close() calls
> phy_stop(), and phylib suspends the PHY: genphy_suspend() sets
> BMCR_PDOWN and phydev->suspended becomes 1. On system suspend,
> au1000_suspend() takes the non-running branch. phy_suspend() returns
> early there because the PHY is already suspended.
> 
> On resume, phy_init_hw() and phy_resume() run before netif_running()
> is checked. On MTX-1 this reaches lan83c183_resume():
> 
> drivers/net/phy/smsc.c:lan83c183_resume() {
> 	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
> 	...
> 	if (ret)
> 		msleep(500);
> }
> 
> The !netif_running() branch then only resets the MAC and returns. The
> PHY stays powered, autonegotiates and shows link to the partner while
> the host interface is administratively down. phydev->state stays
> PHY_HALTED with suspended cleared until the next ifup/ifdown or system
> suspend. On MTX-1, each down interface also adds 500 ms to system
> resume.
> 
> Before this patch, phylib's MDIO bus PM handled the PHY.
> mdio_bus_phy_may_suspend() returns !phydev->suspended, which is false
> for a PHY that phy_stop() has already powered down. So
> mdio_bus_phy_resume() took the no_resume path and the close-time
> power-down survived sleep. That looks like the behaviour introduced by
> be9dad1f9f26, the commit this patch names in its Fixes: tag.
> 
> The commit message says:
> 
>      Reinitialize and resume the attached PHY even when the interface is
>      down across sleep, then reset the MAC again to gate the clock enabled
>      by MDIO.
> 
> It doesn't give a reason. au1000_open() now calls phy_init_hw() and
> phy_resume() itself, so is the resume needed here at all? It also
> seems to conflict with au1000_suspend(), which treats a non-running
> interface as one whose PHY should be suspended.
> 
> Could the !netif_running() branch call phy_suspend() after the PHY is
> reinitialized and before au1000_reset_mac()?
> 
> Two error paths appear to leave a similar gap. In au1000_open(), a
> phy_init_hw() or phy_resume() failure only resets the MAC, even if
> phy_init_hw() has already powered the PHY up:
> 
> err_reset:
> 	au1000_reset_mac(dev);
> 	free_irq(dev->irq, dev);
> 	return retval;
> 
> In au1000_close(), after a failed system resume the state is already
> PHY_HALTED, so phy_stop() is skipped:
> 
> 	if (dev->phydev && dev->phydev->state != PHY_HALTED)
> 		phy_stop(dev->phydev);
> 
> phy_init_hw() may have reset and powered up the PHY on that failed
> resume path. In both cases nothing puts the PHY back into power-down.
> Should these paths also call phy_suspend()?
> 

The down-interface resume issue is valid. au1000_resume() brings the PHY 
out of power-down before checking netif_running(). Resetting the MAC 
afterward leaves the PHY powered. I’ll move the check ahead of PHY 
initialization so a down interface stays suspended. au1000_open() 
already initializes and resumes the PHY on the next ifup.

I’ll also add best-effort PHY suspend to the open and system-resume 
error paths before the final MAC reset, while preserving the original 
error. A failed initialization or resume can leave the hardware and 
phylib’s suspended flag out of sync, so I’ll check that the cleanup 
reaches the PHY in those cases. The PHY_HALTED check prevents a second 
phy_stop() and does not establish that the PHY is powered down.

I’ll update the changelog to say that the open/close/open hang was 
reproduced on MTX-1 and that fixing it required both the LAN83C183 
power-down recovery delay in patch 8 and the synchronous PHY resume 
before MAC initialization in patch 9. The link-down stop, system-sleep 
sequencing, alias handling, and failed-resume recovery came from code 
inspection and review.

On MTX-1, I exercised the device PM callbacks with pm_test=devices and 
freeze with the interface up, down, and never opened after rebind. The 
down-interface check verified the MAC enable register, so it missed the 
PHY power state. Only address 31 bound to the SMSC driver on the board. 
The bound-alias and injected PHY failure cases were exercised in the 
host harness. Platform suspend-to-RAM was outside that test coverage.

pw-bot: cr
-- 
Florian
