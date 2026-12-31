Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677517;
	b=j23cAkQpN+cS7bvbfSe0S/OFSPJFacmPwWra9jRAElXFc5srNU23qsnf3r42PHaWTj2Q
	 BoUXJwiEtPVRQgrQdgK/97hCG4tefTcjPFdVZpSpK2sRKaAYfNkAlhSChcCoozFRmA1UA
	 wxabqlx6QEH9F0sFWI58Ljq5rCWlFmRrN1vCFHEMJnjZSMFejfm9surPTJ/WNT772ob4C
	 duVgY+O5zeevP4AqE6VPvNush0KfhH+NJeRnA1fBKu9bhU7RZwOJtjqwZIl3asyeMQStR
	 BWUj7wqHPTOiAiEv4OfC7PJ8KgWF0wbl8f7UwVzsvHEbJAMLmktSf25/MATHVs0xxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fUMs1hEhLs3v3/WhrGDwMKITNXiOqm6fYoUQs+0V+zY=;
	b=GeoNrWx2/t6QhD/tBo/Aqc+7vn/R4aCG1D5jYVR4OJv3lMFEBw84sOpZ83p2aDC5KAOH
	 EOg+ZqbBV+9xaOlh1BJDoEff3iyLiEse0MO16mRTS5F7jmhjrBrDr8Fcsv/dNxDP9cWIJ
	 xUCwn4QO+xNg50pgN7VlIT6AXZPvgfio19d9FZwPTiaFsZjqbwo2KinkJLt8mh6QGMA30
	 R2Smno+p2ocG3nPB9QdPhzNdBWARuFlGtU0bbVUlGL8cbzsfWuc5TE8uvX8C/8eHjyAPI
	 3MMIA7T435t7wMNCR6t0D5z5yq+IPMp/MsGO1auLF0ZiJ4hz2pA7NKfR2yJNz7YbB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uqlj19zx;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F86606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uqlj19zx
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so12658045eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677516; x=1799282316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUMs1hEhLs3v3/WhrGDwMKITNXiOqm6fYoUQs+0V+zY=;
        b=Uqlj19zxjEEjp1wdwIQdcxwZ0A1sNnp5WX4X8NH36jfI83sPP4iGEHyQB2xj+qYLoV
         4PNL2AMge2v5gdSvEzsmnmvrkQS9x5EUf/6/2vl//VoJkKCqZOmRlyxa2V1ysb82P5R1
         WiOQ432KelAs7Z6Vpg15SQyEIGP7zbDrJbLgTr4AnfiJs6unyQvDA5BlxFUMnvgzVqgl
         nFLPDgAuGo92xopE6yYqbEKT3PxtDvKHvbPCp2dTLPcnOtbIvP1/hqS1jWOMVBwARtYT
         PbwBDJGzmHc7efzkL+9nkGnOIM85Ttnb/n/L4vZTsWfDf8vJDbU5NHf2lXQItfmrr0iU
         S3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677516; x=1799282316;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUMs1hEhLs3v3/WhrGDwMKITNXiOqm6fYoUQs+0V+zY=;
        b=yVRDSNxPfkBUG8LtynhN6CC3VE5ZBQcJopgD2V3c/iOKlk0f3vzhDhr+5sqUdcBfgO
         /dSjF63eJK4LARdXW0V+p1ccBWaPs6tXZjoGDZ2EO53FVI+14PSXBNg9vkqj/kgNLN/L
         fn2KBfAVJjm0ay8tATYjBkjOQ2nvAUHRwFgRa877XlHBaWcINE4DgK6Ni0ImyCl6G/p1
         bGkrjQn1ryF1eCW1oR10kEYrvlUOkw9HXvdFqC3akup0qjnTK47yBVzFafxdXXL4ttip
         vDZBo2hJnPQqw+5t52mh1weoWOMvXvnmQfizugUL+l52sI13OTyM41E1m/ys2QNjq+Lb
         pEJg==
X-Forwarded-Encrypted: i=1; AL+hErHp1UhsIU5H3u/xjkSeC72WiI8IavSWH9O86kVzQx0PE9VVp3hUenaX7eev/+Cin+BALkv8pktTLjCsNTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkyBFiffqfMpuir059/uBvacVusJS6QUthqu6YAuE8aGTsCNBd
	ky+B6dpr1BEYWcKdCy92JzT8VyjTreP8HfqWpP5ubDNlpiXK8nlAh9Im
X-Gm-Gg: AZFdTZfR1cauy7vsAiizT/KL504nEOkyC2ZVradUeuUcIQdLYyFB3SD1ec8sWwijmSp
	RfvK7nkblCC8Lh8SerhATeyGNTfqW3rb49YXXjSl92giIh/5G6ptQL/tW6uaK2t4JI97cU4IBLf
	7wo/fsgcHPz3SSecUfJ1Z4rJQFXtlfki7+8f9S6mzh2CBQM1u9UMmoJI+cVqviLW+VazvmnlnPy
	ZA176/7iqrEm+Y5HIgu+/69XOu6i0f1738gRhD6NaTO/wTxHQh7B5IZAj1GkZStrrkgRg8szhYk
	M+sYCoePkZF9Qb+wHicHnQdetRug9JKC/3bJi1KYdIf48yqwiODDfA1wuC5RRqVZopGlPSRdJSZ
	Kx0oeOux8obMf3f0Kl3WCLiI1sKV42V2MIihw0tCNZgsba9I5D7921bzac5dU1u6Gn5lgRvyZ64
	xRpX/1Vi4zT3h7fzp6AIJgyuBy1IGAAMirRPKs4tyRj4BkuHURfg4G+7tXD+cIc4xujgew35ZMQ
	QRreqHV9gkkEtDa8EVq0W1YPFzaoqS0RRzoWEiaBEVi8u/74EjZzvyO71b/lS5pKfngsr5wrpmb
	dvtW0eu4IPI7G9o+YJ+z6ck0ufbOYURWWsDGsMp8rBT60I/eHtZkFfkw9VBa34+1wWzjqz+/L0G
	ObhJioG/FdmnRsPYj8Ead6hMYn9Chy+NdnRUsEhs34xo=
X-Received: by 2002:a05:7300:cb83:b0:38d:80ca:8958 with SMTP id 5a478bee46e88-38d80ca8ebdmr4297735eec.31.1798677515442;
        Wed, 30 Dec 2026 16:38:35 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm83241004eec.1.2026.12.30.16.38.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:38:34 -0800 (PST)
Message-ID: <f4297e62-610e-4f6c-9f1f-fc526c3fe205@gmail.com>
Date: Wed, 30 Dec 2026 16:38:34 -0800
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
Subject: Re: [PATCH net v8 10/12] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-11-f.fainelli@gmail.com>
 <179818812149.179043.11581134348011408954@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818812149.179043.11581134348011408954@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:42 AM, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] au1000_adjust_link()'s link-down branch and au1000_stop() are
>    the only places that clear MAC_RX_ENABLE/MAC_TX_ENABLE before the PHY…
> - [Medium] net: au1000: au1000_stop() races with au1000_adjust_link()
>    stop wait
> - [Low] This commit has a Fixes: tag (be9dad1f9f26), so stable tooling
>    will pick it up.
> 
> --
> 
> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> On open, this patch initializes and resumes the PHY synchronously before
> the MAC is set up. RX/TX stay disabled until the link-up callback has
> programmed the duplex mode. On link-down and on close, RX/TX are stopped
> before the PHY can be powered down.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ec28ed33bf698..7131f606a52c9 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> @@ -456,7 +466,8 @@ au1000_adjust_link(struct net_device *dev)
>>   		/* link state changed */
>>   
>>   		if (!phydev->link) {
>> -			/* link went down */
>> +			/* Stop the MAC before the PHY can remove its clocks. */
>> +			wait_for_stop = au1000_disable_rx_tx(dev);
>>   			aup->old_speed = 0;
>>   			aup->old_duplex = -1;
>>   		}
> 
> [Severity: Medium]
> Can the PHY be powered down while au1000_stop() is still sleeping here,
> before the MAC has had its 10 ms to stop?

Yes. Cleared enable bits only tell us that the stop was requested.
In v9 au1000_stop() takes phydev->lock before disabling RX/TX and
keeps it until the 10 ms wait has finished. The PHY state machine
holds that same mutex across au1000_adjust_link(), so whichever path
starts the stop completes the wait before the other can proceed.

The driver drops the spinlock before sleeping and releases the PHY
mutex before calling phy_stop(), which takes it again. A stopping
flag prevents a last link-up callback in that gap from enabling
RX/TX. Close and system suspend use the same stop sequence.

> 
> au1000_stop() clears MAC_RX_ENABLE and MAC_TX_ENABLE under aup->lock,
> drops the lock and then sleeps. The caller holds rtnl_lock(), but
> phy_state_machine() does not take it, and the PHY state machine is not
> stopped until phy_stop() is called after the sleep.
> 
> Suppose an MDIO read fails in genphy_update_link() while the link is up,
> for example when au1000_mdio_read() returns -ETIMEDOUT. phydev->link
> stays 1, the PHY moves to PHY_ERROR and the state machine is triggered.
> If it runs during the sleep above:
> 
> drivers/net/phy/phy.c:_phy_state_machine() {
>      ...
> 	case PHY_ERROR:
> 		if (phydev->link) {
> 			phydev->link = 0;
> 			...
> 			phy_link_down(phydev);
> 		}
> 		state_work = PHY_STATE_WORK_SUSPEND;
>      ...
> }
> 
> phy_link_down() ends up in au1000_adjust_link(), which calls
> au1000_disable_rx_tx(). The enable bits were already cleared by
> au1000_stop(), so it returns false:
> 
> drivers/net/ethernet/amd/au1000_eth.c:au1000_disable_rx_tx() {
>      ...
> 	reg = readl(&aup->mac->control);
> 	if (!(reg & (MAC_RX_ENABLE | MAC_TX_ENABLE)))
> 		return false;
>      ...
> }
> 
> wait_for_stop is then false and au1000_adjust_link() returns without
> waiting. _phy_state_machine_post_work() goes straight on to
> phy_suspend(), and genphy_suspend() sets BMCR_PDOWN while au1000_stop()
> is still waiting for the MAC to stop.
> 
> The window is narrow and needs a PHY error at the same time as a close,
> but it breaks the MAC-before-PHY ordering this patch is meant to
> guarantee, and could remove the MII clocks from a MAC that is still
> stopping. The commit message describes that as the cause of the MTX-1
> hang.
> 
> Clear enable bits only show that a stop was requested, not that the
> 10 ms have passed. The next patch, "net: au1000: stop the MAC before PHY
> suspend during system sleep", adds au1000_suspend() as a second caller
> of au1000_stop(), so the same window would exist there.
> 
> Should the disable and the wait be serialized between au1000_stop() and
> au1000_adjust_link(), for example with a mutex held across both, or by
> tracking a stop in progress so that the second caller also waits?
> 
> [Severity: Medium]
> 
> Outside of close, this branch seems to be the only place that clears
> MAC_RX_ENABLE and MAC_TX_ENABLE before the PHY loses power. Can phylib
> power down the PHY while the interface is up, without ever calling
> au1000_adjust_link() with link == 0?

Yes. I reproduced this with a failed LPA read after BMSR indicated
link down with autonegotiation complete, and with a failed second
BMCR read in forced mode. In both cases carrier stayed up and the
MAC was still enabled when phylib suspended the PHY.

I added a separate phylib fix to restore the previous link bit if
phy_read_status() fails. PHY_ERROR can then report the pending
link-down before suspend. This also works if phy_stop() gets there
first and the state machine goes through PHY_HALTED. The callback
clears old_link, so queued watchdog recovery leaves RX/TX disabled.

> 
> The LAN83C183 has no .read_status, so it uses genphy_read_status().
> genphy_update_link() can set phydev->link to 0, and a later MDIO read can
> then fail, for example when au1000_mdio_read() returns -ETIMEDOUT:
> 
> drivers/net/phy/phy_device.c:genphy_read_status() {
>      ...
> 	err = genphy_update_link(phydev);
>      ...
> 	err = genphy_read_lpa(phydev);
> 	if (err < 0)
> 		return err;
>      ...
> }
> 
> The BMCR read in genphy_read_status_fixed() with autoneg disabled can
> fail in the same way.
> 
> phy_check_link_status() then returns before it reaches phy_link_down():
> 
> drivers/net/phy/phy.c:phy_check_link_status() {
>      ...
> 	err = phy_read_status(phydev);
> 	if (err)
> 		return err;
>      ...
> }
> 
> phy_error_precise() -> phy_process_error() moves the PHY to PHY_ERROR,
> and the state machine then does:
> 
> drivers/net/phy/phy.c:_phy_state_machine() {
>      ...
> 	case PHY_ERROR:
> 		if (phydev->link) {
> 			phydev->link = 0;
> 			...
> 			phy_link_down(phydev);
> 		}
> 		state_work = PHY_STATE_WORK_SUSPEND;
>      ...
> }
> 
> phydev->link is already 0 at this point, so there is no link-down
> callback. _phy_state_machine_post_work() then calls phy_suspend(), and
> genphy_suspend sets BMCR_PDOWN.
> 
> The MAC would then keep RX/TX enabled after the PHY stops supplying MII
> clocks. The commit message says this is the condition that hangs the
> MTX-1. aup->old_link also stays 1, and the carrier stays on.
> 
> If the TX ring then fills, dev_watchdog() calls au1000_tx_timeout() ->
> au1000_reset_mac() -> au1000_init(). The stale aup->old_link then turns
> RX/TX back on while the PHY is powered down:
> 
> drivers/net/ethernet/amd/au1000_eth.c:au1000_init() {
>      ...
> 	/* Only use link state acknowledged by au1000_adjust_link(). */
> 	if (!dev->phydev || aup->old_link)
> 		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
>      ...
> }
> 
> This patch covers the case where phy_stop() gives no callback. The
> following patch, "net: au1000: stop the MAC before PHY suspend during
> system sleep", covers MDIO bus PM. au1000_adjust_link() and
> au1000_tx_timeout() still look unchanged at the end of the series.
> 
> Should the PHY_ERROR suspend path be handled as well?
> 
> [ ... ]
> 
>> @@ -916,25 +932,48 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
>>   	return IRQ_RETVAL(1);
>>   }
>>   
>> +static int au1000_start(struct net_device *dev)
>> +{
> 
> [ ... ]
> 
>> +	/* Restore the MII clocks before starting the MAC or PHY worker. */
>> +	if (dev->phydev) {
>> +		ret = phy_init_hw_and_resume(dev->phydev);
> 
> [Severity: Low]
> 
> This doesn't affect mainline, but because of the Fixes: tag, stable
> tooling will pick this commit up. phy_init_hw_and_resume() is added only
> by the previous commit in the series, "net: phy: add helpers for
> MAC-managed PHY power transitions". That commit has no Fixes: tag and no
> stable dependency annotation.
> 
> The commit message names only "net: phy: smsc: wait for LAN83C183
> power-down recovery" as a dependency.
> 
> Would a backport of this commit alone, or with only the smsc change, fail
> to build with an implicit declaration of phy_init_hw_and_resume()?
> 
> The next patch, "net: au1000: stop the MAC before PHY suspend during
> system sleep", also has a Fixes: tag. It depends on phy_suspend_for_pm()
> from the same helper commit.
> 
> Could the helper commit also be marked for stable, or could the
> dependency be noted in these commit messages?

Yes, the v8 MAC patch alone would fail to build. V9 drops
phy_init_hw_and_resume(). Both Au1000 commits now name the phylib
prerequisite, "net: phy: support MAC-managed PHY startup and suspend",
and document the dependency on the status-read fix.

I also tested v9 on an MTX-1 with the LAN83C183. With temporary
instrumentation I injected the LPA read failure and queued PHY_ERROR
work during the stop wait on close and device suspend. Before the
BMCR power-down writes, RX/TX, carrier and old_link were clear in all
three cases. The shortest interval from disabling RX/TX to the write
was 11.5 ms. Connectivity recovered in each case. The suspend test
used freeze with pm_test=devices.

The regular kernel passed 15 reopen cycles and five device PM
cycles. I saw intermittent ping loss (9/10 and 98/100 replies),
also seen with earlier revisions. Two follow-up runs before and
after another reopen both received 250/250 replies. I have not
determined the cause of the earlier losses.
-- 
Florian

