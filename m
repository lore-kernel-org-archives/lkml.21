Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676221;
	b=Vo/eBnJFRMcpfa74SQasb8TQNNNDZLq58YSQworETdkB0HOBJtL2R42ErcwjXHWVea2v
	 JmjeWrP7BExgg/AkEUoaN+yGkqXUKvkTjJ491qENqW3XTOBCT3rRsp6P4TqopT65LE9iz
	 Vnoxxn+Yq4vvT6UULOKC0MQd4FOfvKieKJGhshiqMXQ9K9BpIw98xDk2d6QQ5P1Nnrd2f
	 LMOJ4FrlgAHA1FGCUs2i32pBKeSjpBsqwkqifwCd3Pyh7khDCkC8gQ1sfROTw/glzG+pL
	 bVQoH1u7t1VWYQRxfFIZaZmI01Lc/YVjH7KHD3mHLNMpeVEV2zQptWBsGwSLozXO9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QQaCFE4YjMGujpo2rU0II2+qCzxnN1ujXvTCfuqFrg4=;
	b=NgUdlvs63i3n14Jk0XlkWArzuWWvt2l6TQPw87qa6fZYTKcmLh7wLxePQkmgqpsQW93O
	 cspuVoRfUdEOpaSi9pdIPKKLLRZpRh0n6HoV42E5J/OXeLmUFvSHqiXf9DNlOG8+ZBHtw
	 7Cf+1RmGq6aLFTh9+3aM1bmDIECNKJUjUDm9apcOVOl8VJ9QpRUgZ7GNaVeGRerviRTcH
	 FVCgq5IiCpLyKTQyCWF53MCHk52vsj265kzQdJbFygAV9Pz096EkBsTdYCxCbJ3rn5O+2
	 g+gbckpyrK44JnQFdtKTjBkDU9OSG25zMNJ3YlMJk9B/hy4PLvMu9ZtmTXljPnpTUHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2YIeW8K;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87924606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87924606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2YIeW8K
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8665b74fb4fso4692311a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676219; x=1799281019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQaCFE4YjMGujpo2rU0II2+qCzxnN1ujXvTCfuqFrg4=;
        b=e2YIeW8KvRK7Yq+j/5oyLgUYOletA3d4I/EPaa3KP79cyYzQgX3E6KyrbeHfJTwfp/
         3HhEHyWaT7TonyrV3SLT3eXV1IZynP+QZFN1Wg3gwdWJovwfQ62ReyaUEUcV4E6Scsrz
         P8JJVHAYVma8vtI7FJhWkcwHtOxg9FT5HazeyccMM0aq6TcpQLIkufZq9tzSauUpgMG5
         WTANJF0UC888YjBjW0G6tgnNkb9Dq1xIHbADN3oaHkCl1pAFUZpz5n2wCkiuh3hMjsOe
         /v8UqldLBby615dcVJjNRuIItNbph896m5sf+g6HxdG4gBGAPzaEDD4X4N7rdA0sgYSd
         9sNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676219; x=1799281019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQaCFE4YjMGujpo2rU0II2+qCzxnN1ujXvTCfuqFrg4=;
        b=Nk39SlDe1eDLECYKvJ/aqGaAB7OLvfqNdtSSs1TV7R7XI/JVERFw5UrBu5lGy5u50i
         2svHF2KyLiv6q/zOiALkCzx2HKfZ49njeF9RIssJSElxcsEvT4V1AA/ugFNI44jnrlnD
         dOKymcY318jdoeKNN7XjClyDheS+4UkbY6PP9tRxqMas9U1EC/RJLPXBiK0Na8zGtPLC
         W3QnTssaiaRT23etQnteeAibxdD28UzjX+Rb4FSWIWiMtp2W5y6qwJMPImUqwqbNEm71
         CwzNSfK/31LJEqG2uG7lUHFCc4a7Z7NlHYy5aaQ5jehZwjFO4b5RoBzsebAP4zVya3iV
         8kmA==
X-Forwarded-Encrypted: i=1; AL+hErHrMG+PJS3q1219nh34AaQzOjUlVFVif9VvkcnKLpLgOCnpHIDdwpjbGx8vkedjnjBzEiCwTbE6LWqPWpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+3FrrLZvg9iZptilx5IaWAnDWsYD2isLvQH2oN+jDJpuUisdZ
	63/Yzpm0femxoOqJuXcP/zI7r6XGQUsKK3tTBQaZXG+wvtR1ngPQtV6t
X-Gm-Gg: AZFdTZcLD4eZ3+m57wdo2eRJZd+8i1VOJnqyWDjNBvvp4FEvDA67UoKf3PYAeRTGvNE
	h3lZd3czQUL/3ceVQ+gcA1EJSO4HxfAGbFCX16ZWPJEghQhsBauIiA1jsbDJVskLtPuK064GVTL
	pxIYUM3trMx9fNuBjZ9AD/uye3CXKi3g/8zYT0etrQCr3/7me0J7j0Z9hUo3csdggTPa61Kcxa3
	0D7kwgkgkqMnwdiLAbqOd8Ywy6pEMrn9GrjUcbRkYFxOhpTh+xcEWRzk2YiWCbBDKWvIUyss7PZ
	ezbJ7IDbwEKDTdDTPX54wS1Fh4mbUQwETdlKNpLQU1Ljh5Pfx84n6RLgxXT1mFUuUMKtggob05d
	n3dq6b4qOKWsMXkm0stI4KLjkIs7dJ5goH/b346evN+hLgmRnbLtZYICcG2dfoglIINJMoSgo1b
	/aIURttdCEiLqi0MoenBWp2iLy5V4HMHuedRXn0egmLG+U+5DbVYI018DuABP4jJzrUXn90k0Zr
	2m8GyzvSP8uwCPwvAWZdcnRtYiBvbbKlaIAHUzKn5R7dLVq3heNGfGJNVKLyX1pq3NDG44VUlIo
	NekFmHLgSLCzwgvqv6jrfCMf7219LfqtzXQGlbwQKNPZnJUWNqyZCGLF6X90piRN7zwMbtP8Mt1
	i2H8R8eqSd9vuTHzXr+PBHmE=
X-Received: by 2002:a05:6830:230e:b0:868:552c:c417 with SMTP id 46e09a7af769-868552cc6afmr13185790a34.6.1798676219283;
        Wed, 30 Dec 2026 16:16:59 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm31960059a34.14.2026.12.30.16.16.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:16:58 -0800 (PST)
Message-ID: <e8f26897-172b-4a9e-88d7-4886fa707032@gmail.com>
Date: Wed, 30 Dec 2026 16:16:52 -0800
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
Subject: Re: [PATCH net v8 08/12] net: phy: smsc: wait for LAN83C183
 power-down recovery
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-9-f.fainelli@gmail.com>
 <179818811824.179043.1776938990309146694@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811824.179043.1776938990309146694@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The only in-tree board config for the hardware this fix targets
>    is arch/mips/configs/mtx1_defconfig, and it does not meet the…
> 
> --
> 
> net: phy: smsc: wait for LAN83C183 power-down recovery
> 
> This adds a LAN83C183 entry to the smsc PHY driver. Its resume callback
> waits 500 ms after clearing BMCR_PDOWN, so the Au1000 MAC on MTX-1 does
> not start before the PHY recovers. The ID match also binds the LSI L80227.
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
> Should the MTX-1 defconfig be updated along with this change?

I guess I will just include the mtx1_defconfig update as well as a 
separate change otherwise this will keep coming up.
-- 
Florian

