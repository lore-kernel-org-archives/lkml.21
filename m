Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690534;
	b=aKBKwjrKQqmYXRhMddyc4pAIoLYxD9RfHs46ej5/z8jWOQ5D/8iBQOV3wxmZPIgZ3QqF
	 /hEPamOLr0Npyhi8Ltbn0mzLTMKiXwqOPcqKuPK5iGZ5DqpiREUfBme5BCVF/7OuAADyW
	 A94t4OhcJHQoy9mzEEuUT2e4Z19PK7zS+KjPBKP0YuS2Zjaz37VCkMv67vPZP9T6o1nkE
	 X6Pb6XVxt+QNdjYAMsY7CXOoxTrsCrceUYqUvVPgeWBe/maJ/akkj/ATi+K48VGc1qSrO
	 OCQ8pf7lrwq2G/UJHbta5ujAQWZeKLx4vXKY+x9KuvBzlxnuR6osqvOt64sbesjNT/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pAG3JpD/3PS6U9RTwosN6b6aS0fwHI+wEGz/Gt/tTmw=;
	b=lt1N1tEa2kw/PB1hdiHMT/94fPaDQJJq2fJw0CW3kTEQqFc6JB5CAPzftWb3JVP++rRL
	 Gw7dKtbbLzxkQuRKcBpLz1JYVYCPqwoDJVKylpqpKlyu0K/heJe8OmkdxIQN+qC86oMwb
	 Lc443k7b/I4AoJpkY3vPdmwo6QfbBKj2BHjpwgIrHw7lX/8rIrTNMvuiBigPL3QbeHe6i
	 KfTV/qkukK0u7tOUFWKYOO89p5zhm58o6wajUb74S4noGd0dupxhdJQKAI3UrYBtgiEI9
	 iYxBpzPhgJnrRQncYmQQCiZNwzb+6MF4aX7F9C0oI/GM69Wnpu4XdunGpRr/wRbnp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IR8FDSVW;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04238606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04238606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IR8FDSVW
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1808189b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690533; x=1797295333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAG3JpD/3PS6U9RTwosN6b6aS0fwHI+wEGz/Gt/tTmw=;
        b=IR8FDSVWgWkfz1N4N8L20ToamOxWrmomdmp6MQlTW6DeDwy2RrUFwC94GwdAues1Th
         KamEEQiUGH7CzG5kuxfcocY/6NF3QUYwRGBUABt3jaMkWKBLsIpYA9I28ciqVv9FOFe4
         DOT4LM0Tz+iMtpwVisEqR6aQIqxLuWXBO4Ni7P+QhQhGjTZJmZ9kE2HzKOg/UWf0VJjj
         MvVO+zocgIVa04TwLaTjgcuBnlxSRw8bgRbaEwQqX05Ttfcq22lqeNq7W1jdXCM7sgv5
         nYtSuBqD/EbPjFRTHFLhkGwzdla3esZeoomfMjySYeBt0KxctSWtQOkNgDmUbC1RkVwG
         aqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690533; x=1797295333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pAG3JpD/3PS6U9RTwosN6b6aS0fwHI+wEGz/Gt/tTmw=;
        b=EMWigz5M0KWbwFV7uF2/5pLGnxZQTzMg5HOrhoWhaATyy/xkrhXoOTf/xkHaXbHTA9
         X2bDT2axBd45Mxhc6cDwfeHLahTiwv3YyHynhUqt5K5TCKSi9WyxK7bF+P4OuSkBBJtm
         M6lGMk7ORouo7MCvZwNCmAiplThLgdLjJ+rwEv2aHo4ax0KGqQoCS1o8PxVHNZWUaKhR
         x1hE9FmH67PfnkjvDImjwCYHt0/xbGhfEMcHdpWH/NevcojSgTmQjJ/zCkY77IW4DovZ
         DW9efjsb24MeBwC3V/nRkkcmT4+m+FBgYjO16jmFAGZuzsFdnne9y616LFxaSj4Fav0M
         YJzQ==
X-Forwarded-Encrypted: i=1; AL+hErGIQHKYg5U0Kl60iHuYKhWoUu6ILRumhaq7bfIwjaKb1YuVzkfUMXN9ZYB1dC2behDlwjdhSQoyfQG0bv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LMW698gPYnFiyQtoyDemrdIyNbfoRGDuFetIFbK3fWNDNYZXq
	g52+LTNZvk2mLC/HKdo9bRNXQdb+LNNWdwH3ydotyXc3y4jQd/A9eX9x
X-Gm-Gg: AZFdTZepVEddpbUeSNjAIHKIdIgXkJEqfML0lShcvjuw9NvbmqID9WDkRvI3melnta8
	7JIi/wLMEhskZkMyy4A69wYKICznpyIt6y04fUTCoqptazooNI8CsQvV5pOkK+J2uhkuRFEcBqK
	NCjA2f5eTfWWnzk88U7FhDmwke72bi6jPCBhUXAz/KlokTF9Rz/SJOzQOIxsJLxY0+V9UMix7kJ
	fST7rkuKv4IQy/JjELK1phcUoY9J2YQk6QuBbmfTQDOVRcWR5Dxx8LNg7svWknnfq7wEPpPlZZb
	7SYkX4XRInf+fTctf2y6OMj052N7OmzOJ87PvjKngraZfUuCaO8Vx5Q6GZadd8JiENqmxrZcJId
	bc6KYCyVVv+yUtEisGW673UNi3/AtMz/+IU2pXnIBWV95v0+8ZkXnBHswkYtwKc0WyrLfQwOlmS
	hyfik0LMSr8sNxd1gxal4Wl+I7EJM12ERh1/F/7WDJEnT5LbrsuAnVTuJJ91jrflFFzlgl0GnqW
	fZ92Psv9fd1ICgCth01X9+O3VZoGHigBjllE+u6+APf5ipkyISE/31X5QpsplEhBxKn6aJsEsnj
	KBhDN/Lazzd7EmuEuyQpqMgDQhTilmCv7zubcPq40BF7dNa8tTOPbjJvJ08B2ipwvzkhe8Oy9Fs
	gZw==
X-Received: by 2002:a05:6a00:9515:b0:8e2:c860:db2e with SMTP id d2e1a72fcca58-8e2c860dbd4mr2816781b3a.54.1796690533063;
        Mon, 07 Dec 2026 16:42:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm6915899b3a.4.2026.12.07.16.42.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:42:12 -0800 (PST)
Message-ID: <fba73d1b-8b4b-4589-9e4a-1405cb365702@gmail.com>
Date: Mon, 7 Dec 2026 16:42:10 -0800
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
Subject: Re: [PATCH net v5 08/10] net: phy: smsc: wait for LAN83C183
 power-down recovery
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261202224957.3043478-9-f.fainelli@gmail.com>
 <179634127797.3146.8972284829578542562@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179634127797.3146.8972284829578542562@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 15:41, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The 500 ms recovery wait exists only in lan83c183_resume() in
>    drivers/net/phy/smsc.c.
> - [Low] The new smsc_phy_driver entry matches phy_id 0x0016f840 with mask
>    0xfffffff0 (LSI/SEEQ OUI 00:a0:7d, model 4).
> 
> --
> 
> net: phy: smsc: wait for LAN83C183 power-down recovery
> 
> This patch adds an smsc PHY driver entry for the LAN83C183. Its PHY ID,
> 0x0016f840, is shared with the LSI L80227. The new resume callback clears
> BMCR_PDOWN and sleeps 500 ms only when the bit was actually set. This lets
> the MII clocks recover before the Au1000 MAC restarts, and is one half of
> the fix for the MTX-1 reopen hang.
> 
> Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
> Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
> 
>> diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
>> index 48487149c2252..c0713017e54b0 100644
>> --- a/drivers/net/phy/smsc.c
>> +++ b/drivers/net/phy/smsc.c
> 
> [ ... ]
> 
>> @@ -684,8 +685,33 @@ int smsc_phy_probe(struct phy_device *phydev)
>>   }
>>   EXPORT_SYMBOL_GPL(smsc_phy_probe);
>>   
>> +static int lan83c183_resume(struct phy_device *phydev)
>> +{
>> +	int ret;
>> +
>> +	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	/* The PHY needs up to 500 ms to restore operation after power-down. */
>> +	if (ret)
>> +		msleep(500);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Low]
> The delay in lan83c183_resume() only runs if the smsc driver is already
> bound when the au1000 MAC attaches the PHY. Does anything in Kconfig make
> sure of that?

No but that's part of configuring for this platform adequately. I 
responded in previous versions that the current mtx1_defconfig is 
inadequate and would need to be updated to include this PHY driver 
amongst other things being disabled to trim it down.
-- 
Florian
