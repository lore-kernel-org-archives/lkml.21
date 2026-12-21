Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891178;
	b=RpX++ef7L2hsV6DJR7W5AHG5CfT/ra5xACYwC2OfWA2JFBZY1SNp44VSBtJ+YIWt67zf
	 wy59dHLfhbwF3pQ+iRpq++qsbIhAnV/NJmNehmDQrmDBcR3C+PsWludgGyybz+Cg9qr+g
	 n2S1XtdlCX9ou/dcmDNoEGDP5ESI+3CPSm3MDu1Xrs6qSgvjDvzMXSD5E4KQcYQHxjh3E
	 gnAhDHNO0oSFN7s99z23fHl9Nq/6DE6IrTYZIjp5YPsGubamrMRLoZDduH3lKKcjDDobZ
	 cPVDh/xhmisxp07nfNu/yVwZUJ/zMcyg0j8M24ogaBi9m5/Ekkq3IXKeXquORnpbztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4qfhF5QIknqt6wr8lnYAc1xQRLtHf3PRGQBzaGogPtY=;
	b=gNohcwUmmtjB0OkiNiwIye9MY8AN/TtlaeqpfAbK4XkAAN7n0K5kx12DkaWhHyuVP/Ek
	 pmaiZFd0XQtzsa6RRPmnmy3S2DprvUsXetJ+UmGd7CqIL6obo2kopDFrhWHMpsGoUPWtI
	 jVTjo/JnHRGxM6Ut5VpelYODsYIDm/AAnPUwmNIJ1QvjVdeSKEoM/Wwv5eV7b7/bF4Y5q
	 8vREI+fWdqNnDPN8STmClWnpVpILlqucUvo8TbZ3qVkDp+Np7xE9HfhtcHfIJAJ5DBjEA
	 Q4Le/6rQY3XUJquHL1tbPM+xjqAYkACKC+unKio+mEuB34Al7sVzdIJWQx372uu9u4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnCm+0LI;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD03D606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD03D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnCm+0LI
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso361967eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891177; x=1798495977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qfhF5QIknqt6wr8lnYAc1xQRLtHf3PRGQBzaGogPtY=;
        b=TnCm+0LIUxbi1dvePSREhZB4RaHUWAr/FOCcujPTisPJJgbRB/hOFyamMQhA0t+Lbf
         MUHXC08WXNB2kpRNtqu5JSJYg8oIIOI8iZRboa//CG7wYJuR2l18KkwAxMeOAA8+4mxY
         Rdaljyv4hUmJnAuAR9ksU3bn4L9D81s6cRh99cTxW6J2yBSALIDzVQKRN3TPCSFWKTlT
         HOHG+5Csq4bJZcxSFR6CJDrRtR953vHLRr5MdNue/e/cOwzmJH9PemUAdBwMpRErZNFm
         UiW0Jm4KjEVrD/7Bc0IJPM6UhwQl1NVsYoPG6MudQeh3L7QQ/s6ZfmhW6vqf5wOObVoD
         t/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891177; x=1798495977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qfhF5QIknqt6wr8lnYAc1xQRLtHf3PRGQBzaGogPtY=;
        b=YkiM72iwthTiBZRIHaHAYm0uiFibBGACUpuM+oBE1/vHuyDKl6LlYj742X6RMgqRz/
         1yXM2Y+fBDDKI3JPVLE6bf/Mi/UG1hDsxt6K6om6wOjzp6DDl/NyJcUZNhXIL5SUwfry
         dc4Sw1zw6qc5pJ0X0xCaCmjNqf4QfUA0l9HYAmFmhoaqAk8ow/JET5K+Hu7oDpZUn1/T
         iT0SPiQsjbOBHo65TbBpyRZWovbMXI9mH20hQqIOqkMkNrBpwoLy9otoG3TdySoIulnY
         Lr2+Yw3XOfOSWB8Lhs/1HkPKC9svXfw3JUhMVT1MuGpUvrUs5T4pLJ/wV5APt0zDa+3L
         2kcQ==
X-Forwarded-Encrypted: i=1; AL+hErHR3cwV069pM8DyhbYDAmHziZ+kA2HAGMCI8+MtQoJOmarrcT7dvXW1wTsZnmuNYqUPfiB10BiWUMy1tpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkUrR7zQBtRaC2IufwlJmpRAo8jx+ibX9rUq4TdO9pRDY4Tie/
	6DvNvjN/FhUDT4bn91ji27dSrZ/Xvsd25RY3rRk4UXz/t9meNSD6D5By
X-Gm-Gg: AZFdTZflPY3J03+qP2Qt5MYGhnHFbLVjVicNFmRU6EkhTUGWItVb133X90Cx2zff9hT
	0573h9AbmMHorG0QR/oI7CrmPEOfEgTPwlcy+2klN6uso/29kSmNt1WYYRFoO0oLDWqWSVVMc3D
	eZtzRtiSWKKinDy72w3z9emFmj8RQy6CwFXnR20eT84Xjudgi8G7YE5EArKE7yTN4lEh1LcDqzA
	UP94LAgktprRe3y2GunHx7/jVtRsofjd3+uPpesJL7mlSJN9o6RV8tYkq4goqRZ6ql2O27iiBBM
	qHFzC5odrOW6kKX3FpPlDYoHBlqk/HKzpowoVU1R48Pcsf0bhmbHYYWnHDE47OwfgovlFXyVBvs
	atNlvGifJf4+y3B/THs5KeuhR4YGZnYG20ZVZ1tf+75RsyO0HYiL0JUtKebSRBtrHsm9RS6tVhE
	eSXqpQx9LKGuGOonbm0n+4FXT7OGq1kwpemkFOynKeMVIVtE4QyOgIO7QP3wecNgGEduh4LlKuD
	PFEsBQ8DdYILw9z0BrvllyA6FRcBvm5vsnSBQWFNir3dhc/3gTYNmEWv1rdM6UVA+UVV9MDlfrP
	VLV5TMqef5uoRA3IruFZDtiQ5487gXC8NCAAOvegpPGElOCbsIGPAW16tPbAQNoL7LOfY2lWx2w
	j6BE=
X-Received: by 2002:a05:7300:6da0:b0:38a:5f34:8cf0 with SMTP id 5a478bee46e88-38a9d0396bemr11077450eec.18.1797891176576;
        Mon, 21 Dec 2026 14:12:56 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29587686eec.12.2026.12.21.14.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:12:56 -0800 (PST)
Message-ID: <beeb6230-44cf-483a-b6d9-2bc1be484802@gmail.com>
Date: Mon, 21 Dec 2026 14:12:54 -0800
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
Subject: Re: [PATCH net v7 08/10] net: phy: smsc: wait for LAN83C183
 power-down recovery
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-9-f.fainelli@gmail.com>
 <179753432831.3147.13834309926149047275@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179753432831.3147.13834309926149047275@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 11:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In the configuration this series targets, the LAN83C183 recovery
>    delay can be skipped without any warning.
> - [Low] The new smsc_phy_driver[] entry (drivers/net/phy/smsc.c:705-708)
>    and smsc_tbl entry (line 916) match PHY ID 0x0016f840/0xfffffff0.
> 
> --
> 
> net: phy: smsc: wait for LAN83C183 power-down recovery
> 
> This adds a LAN83C183 entry to the smsc PHY driver. Its resume callback
> waits 500 ms after clearing BMCR_PDOWN, but only when the bit was
> actually set. The ID match also covers the LSI L80227, which uses the
> same OUI and model number.
> 
> Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
> Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
> 
>> diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
>> index 30e9d22c8d1a3..10466b2574eb4 100644
>> --- a/drivers/net/phy/Kconfig
>> +++ b/drivers/net/phy/Kconfig
>> @@ -421,7 +421,7 @@ config SMSC_PHY
>>   	tristate "SMSC PHYs"
>>   	select CRC16
>>   	help
>> -	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
>> +	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs
> 
> [Severity: Low]
> This isn't a bug, but should this help text also mention the LSI L80227?

We covered that before, because I don't have access to a LSI L80227, I 
did not feel like mentioning it would be helpful as it would give a 
false sense that it is supported, which it might be, but without actual 
hardware to test, I would rather not.

> 
> The new smsc_phy_driver[] entry and the new smsc_tbl entry match
> 0x0016f840/0xfffffff0. The comment on that entry says the ID is shared
> with the L80227, so smsc.ko will now bind L80227 PHYs as well.
> 
> Someone with an L80227 board who reads this help text would not learn
> that the "SMSC PHYs" option is needed to get the delay. In phylib, sysfs
> and dmesg, an L80227 would also appear under the name "SMSC LAN83C183".
> 
> The help text was already incomplete before this patch. LAN911x,
> LAN8710/8720, LAN8740 and LAN8741/8742 are in smsc_tbl but are not
> listed here. Since this line is being edited anyway, could it be made
> complete?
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
> Can lan83c183_resume() be skipped without any warning in a plausible
> MTX-1 configuration?
> 
> The au1000 MAC attaches the PHY at platform probe time:
> 
> au1000_probe()
>    au1000_mii_probe()
>      phy_connect()
> 
> With CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=m, smsc.ko cannot be
> loaded that early, so the generic PHY driver binds. Loading smsc.ko
> later does not rebind the device. phy_resume() would then call
> genphy_resume() with no 500 ms wait.
> 
> arch/mips/configs/mtx1_defconfig sets CONFIG_SMSC_PHY=m and does not
> enable CONFIG_MIPS_AU1X00_ENET. A user who enables the built-in MAC on
> top of that defconfig would still see the reopen hang, even with both
> this patch and "net: au1000: keep the MAC stopped until the PHY link is
> ready" applied.
> 
> The commit message documents the CONFIG_SMSC_PHY=y requirement. However,
> the MIPS_AU1X00_ENET entry in drivers/net/ethernet/amd/Kconfig only
> selects PHYLIB and CRC32, so nothing in the tree enforces that
> requirement:
> 
> config MIPS_AU1X00_ENET
> 	tristate "MIPS AU1000 Ethernet support"
> 	depends on MIPS_ALCHEMY
> 	select PHYLIB
> 	select CRC32
> 
> Would adding "imply SMSC_PHY" there, or updating mtx1_defconfig, be
> worth doing? No later patch in the series changes either file.

Updated mtx1_defconfig will happen in a separate patch series since that 
file is grossly outdated.
-- 
Florian
