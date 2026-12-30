Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593877;
	b=Ii2fPQiOG2pFSicq0i9bLtP4fL8mRxC9CBrbVgiCc3dCvZPo7jbGar5+XMo5jxF67972
	 JNIcScvHlbqgFy/MSS6LR/fqL+blJBlUzncazLl/VZulUbCN8qwmwwCIZSiAWnmY0tbHp
	 fYbsBQMd8u1qV9hjIHNPNTYWLhAx3MdXAiuTPFl9MQv14VbEUFgPfri7yGY3OfxUqMvo6
	 duqiixL/2WW6SwZREv8XDkOlzD3zyZXQ8uGKIanXffrr3Fs/H6nuTLZSH2lYt/CozT/BW
	 +QOyV1mWRZjgD8/Q0JA+evWxJV0LEI1FHZoS9TM4ppZ/nA9BEZH+ve0jftTmuz7HtDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jxe6McNgoRiJb2kG4Gqu0UQly/g7C+bdOaGM4OZR7ZY=;
	b=kAYbPU8mMh3Y8+VilImdyPzST9T+ttFokOSbBVSi9IzfY0mYQfp3m0m7pBFormcPg5Ne
	 E6meq4Pm3AFj1iqoRP0/tDC6pgLYDGqT/Apw9tn5YvS19J0WtSAxS6DgM66dWty+mxMH5
	 uVW7TQGwuKl1Uk9T9Ad29jWKJpPzng4Kglk8d87cNEe7AyIBonobHoE3AWs1TcP+szPZF
	 GQcdTPonrABiWS8i0vmJ+BprNAoki7FcKVEm5b7B38foZIXzxMOacSnB3K3KrB7kf0Vbw
	 oMjQDdjC3SSuMktjz1K2OknJEC/MFo+glHZT+TR56ZzXm9v0b9Lmw8dG3I4m7H6oRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1bhb1Em;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B547B606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B547B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1bhb1Em
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so1719198eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593876; x=1799198676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jxe6McNgoRiJb2kG4Gqu0UQly/g7C+bdOaGM4OZR7ZY=;
        b=q1bhb1Em34DKV4Ca0n2mJFg5pZzDztKbW+RkWc8FNQte+ww3rGTm4YuUN1gMxtGOip
         X7mqGpYwzfkin4wSori+cLcYAZKtZMahxTKTGJEPpFJSThfdX7wl5K1iPMqDVFCVbkaV
         +eAC6Wdy6t7ORnmavvdC+TLeiTk89shKjL+uICnZpiTCGuEGIOxfjhtxdBXAu13CztaD
         GZ8arHasci0sj4MKYw5NXZGi7Cg9SUDuAURAV3aOnEivir5Z3sYYXVe7D9aVISmdpJCC
         Yzz3lAewGfw9zto6Rw2XWTqgmrs9uZGTfskIJBoPmqE6UJvnZ29vFd4lnop3p1uQD5Tu
         bzSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593876; x=1799198676;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jxe6McNgoRiJb2kG4Gqu0UQly/g7C+bdOaGM4OZR7ZY=;
        b=JQXxFgpp5fCxKaSQsNGleQTIOTzaKxOTBoT48D4Qt2OCHk31KiOwikvll/qojXsbGG
         XQo2sZX5E0+arjOPZ3Sf2H8fRke96AOZs6TDxSZ5goUgcYdGgtAluF2uCay+RQPVaOVU
         ww/zbFJ3A09HjOwX/amqAq034WeaXvg777Gbfj2yVsf5qhDvKcBHATX1PU35CsTzkvGB
         Weqr842jq20kaPJJbJycOWhxbnBMlJD5rJV72YaW3A19bFiiHEiRgvmxh1LE7+SMmYbk
         58WLdrTCiFYoNyyVpz49LPMUMVdXN0lZzyUCSubzvY+1hVbSZIjtEo7hv43wyiQwLcis
         9zCA==
X-Forwarded-Encrypted: i=1; AL+hErE6n4rlbLyL0G/aD59K5F448QCcgvfTw9STrfthucvPLgGCn1F799CNk5LJraKArlYfurPZJEoyd+l+imU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqB3JqHLDttU3gRn5qJrhRpBW/YST61IvI5cB24f+l1OTs2P6t
	KxPEFU5VFmmNuGUIfDbFkk78pY58dR6RtNw9pRblUr68fgDUY8hhijMS
X-Gm-Gg: AZFdTZccMnBIkbAci2TCqR3IpF/GTpwm3ECJXseiX1hihb9YGFDX3CfMns3sq4ga8dq
	RByOkXfRvfziFAKm+bnoTi5jmBT9yDT79iNMcB1Z8D20ErhVbyIbnM/1qUloD9gNGxXIy1NvGzh
	8DC8DINi91BqzUVg4ojXbL1ANdUvMVLm27/sccnocMUDSNJY7E76I/UoLSf8YcHM8cRKrbnrU+l
	K2GySDIswp2b4QSvGS28MUwmx43165dvUBwqgdlcZJwKBn539fzKU+CyIITD267wAIs2y72LSIa
	zEh02JiP6+F8bf5NLbTCQnepAAnW1K6f3yeEPkRhuHXjzNVeLKuUgksfBEyPqcSqGPOjrKXmsZ8
	H0QHiiGIr0xHdam0jDrqrw2fGYB6YFoQAZDhd7JKsn6AzQmXt1EhlzFYLRo4EqxmyuttsSD8Lqk
	fPD3NRbfpjLoqSJ0ib69AxOPwg234NgjFRtf6bq7PekzDLij2b1fIehzu7vKgxZTr9zMtz9VCN4
	fAPOfazi0Qpib5Jl1sDBgKFP1ueXa6oXLF34RnE06KvuTSUAwnxq7PssvLuF4chwB38MMNSGHr2
	ZYuxrmidqFsd+5KrKDgp0gw44KFwcAomc8XZqHddAKatGG9cTE30xW6pXYbwPox2W8eVuedlhaW
	qIzdYbNfX0aWkP5EyxB1d6w==
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr47652680eec.22.1798593875696;
        Tue, 29 Dec 2026 17:24:35 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36452402eec.19.2026.12.29.17.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 17:24:34 -0800 (PST)
Message-ID: <e71e863b-bec9-4969-8718-50e7829d1dc2@gmail.com>
Date: Tue, 29 Dec 2026 17:24:34 -0800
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
Subject: Re: [PATCH net v8 04/12] net: au1000: report MDIO transaction
 timeouts
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-5-f.fainelli@gmail.com>
 <179818811357.179043.17257632196572648132@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811357.179043.17257632196572648132@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: au1000: sleeping MDIO poll races with MAC clock gating
>    and reset
> 
> --
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -320,6 +322,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
>>   
>>   	writel(value, mii_data_reg);
>>   	writel(mii_control, mii_control_reg);
>> +
>> +	ret = readl_poll_timeout(mii_control_reg, mii_control,
>> +				 !(mii_control & MAC_MII_BUSY), 20, 20000);
>> +	if (ret)
>> +		netdev_err(dev, "mdio_write completion timeout\n");
>> +
>> +	return ret;
>>   }
>>   
>>   static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)
> 
> [Severity: Medium]
> Can this sleeping poll race with the MAC being reset and clock-gated?

Yes. The MDIO core holds bus->mdio_lock across the callback, but
au1000_enable_mac() drops aup->lock before the first MII access. RTNL
and phy_stop() do not exclude all users of the bus. The sleeping poll 
makes this easier to hit, and the watchdog could already interrupt an 
MDIO access before this change.

I reproduced both cases in a host harness using the v8 driver functions 
and simulated registers. Closing during the poll led to a read with the 
clock gated. Resetting the controller during a stuck write cleared 
MAC_MII_BUSY and the callback returned success.

> 
> au1000_mdiobus_write() runs under the mii_bus mdio_lock and calls
> au1000_enable_mac(), which drops aup->lock before returning. The reset
> paths, au1000_reset_mac() and au1000_reset_mac_unlocked(), take only
> aup->lock, so nothing keeps the MAC enabled while au1000_mdio_write() is
> polling.
> 
> Before this patch au1000_mdio_write() never slept, so on a uniprocessor
> kernel without full preemption another task could not run in the middle
> of it. readl_poll_timeout() now sleeps in usleep_range() whenever the
> first read sees MAC_MII_BUSY, which opens this window:
> 
>    au1000_mdio_write()
>      writel(mii_control, mii_control_reg)
>      readl_poll_timeout()
>        usleep_range()
>                                  au1000_close()
>                                    au1000_reset_mac_unlocked()
>                                      writel(0, aup->enable)
>                                      aup->mac_enabled = 0
>        readl(mii_control_reg)    <- MAC clock is gated
> 
> Reading a MAC register with the clock gated can hang the machine, as
> described for MTX-1 in commit 68439047d1ae.
> 
> Holding RTNL in au1000_close() does not exclude every MDIO writer. For
> example, phy_probe() calls phy_disable_interrupts() without RTNL, and
> the marvell PHY hwmon callbacks hold only the MDIO bus lock and stay
> reachable after phy_stop(). With phy_static_config, dev->phydev is NULL
> and au1000_close() skips phy_stop() altogether.
> 
> There is a related problem with au1000_tx_timeout(), which dev_watchdog()
> calls from timer softirq context. It resets and re-initializes the MAC
> without regard to an MDIO transaction in flight. If that clears
> MAC_MII_BUSY, readl_poll_timeout() returns 0 and the aborted write is
> reported to phylib as a success, which is what this patch is trying to
> prevent. The missing exclusion against au1000_tx_timeout() is not new,
> but the completion poll widens the window and adds the false success.
> 
> How do you intend to serialize MDIO accesses against MAC reset? Taking
> mdio_lock around the reset might work for au1000_close(), but it is a
> mutex and cannot be taken from au1000_tx_timeout() in softirq context.
> Would it make sense to move the timeout recovery to a work item so that
> both paths can use the same lock?

Yes. In v9 the new patch 4 serializes MAC resets with MDIO accesses 
before patch 5 adds the write completion poll. Both clock gating and 
forced initialization take the MAC's own bus->mdio_lock before the 
device spinlock. That covers reads and writes even without an attached 
PHY. The driver drops the mutex before calling phylib and keeps the bus 
allocated until after the final reset on removal.

ndo_tx_timeout now schedules recovery with netdev_work_sched(). ndo_work 
runs in process context under RTNL for this driver. It waits for MDIO, 
disables the MAC IRQ and rechecks the queue and transmit timestamp in 
case TX has already recovered. It drains TX before resetting the rings, 
since the watchdog's queue freeze ends when ndo_tx_timeout returns. 
Close and system suspend cancel pending work.

With the fix, the host harness saw no gated register reads, and stuck 
writes returned -ETIMEDOUT.

I also tested the watchdog path on an MTX-1 with a separate diagnostic 
kernel. I stopped the TX queue during a PHY read and held the bus mutex 
until the watchdog fired. The recovery worker waited for the read to 
finish (BMCR 0x3000) before acquiring the mutex and resetting the MAC. 
Ping succeeded after recovery and again after cycling eth0.

The diagnostic changes are outside the series. After restoring the 
regular v9 kernel, I cycled eth0 and received all 100 ping replies.

pw-bot: cr
-- 
Florian

