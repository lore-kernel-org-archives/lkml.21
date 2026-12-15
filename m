Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319591;
	b=Q03W1tuQX2ATWObtE+yjSj/v4QDy3FOgbk9xBMymY0Hwz3KJ81ubN06EEvqhBxhDIZbn
	 W+rUThqrpgQbFd3qK5dVNEGd9RD+SgMelNxUDAI5MKXilYeaAVeao0tvvQFTEJRnmOET5
	 dHzdUIr1LXJvGQhT3leJarOCuvF+P3JwZbkJwKNqYVYhjB+wI02ofYckfIJYrieFFeLnv
	 QueruzxGZeJUrEX4kcQG5ATvhqu5OafCOW7daHgkGOXiKsP5pqnLnq6jtxSTRrDxBwqyt
	 /qNPz81qQk4M95mtsTG97v/q/UNKJj/GAxawJKZ2hqCRA1OygTd/5f2xNQANlCeMAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319591;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=demUwLcCByf0UdHNI9B5ly09gdJlEIeQf3lDCs5FMq0=;
	b=xhwWhMT5ohEV8DTVQ7CXb7dBMQGs0czRmcdVaDkiLTlEcABxjeBX1UAISa3nFmT3tvhl
	 a11RmSNcGNC0sV4Fn79M2+1ZUPYDGSssL5PSFg3eJ75xPJj9+nGrH73fWzI/rZT8CkEja
	 2qU6yDZzv/C5/qigpOHgVeDGopTsZnMr4bB26Nklhn4lzID1zCpj3X6dpwngik37h0OrJ
	 wZNkk6cIMw56m5KOdFQlQfION3yuaDCvk6XhfpRgbkxreTKT6DNOW/fqg74xN+87e7k1Z
	 hxZGXhoV2K/o1Ds7L5dWFGHH/LKMpI6mU7UPMXBL2En7CrpcEAyutCu1TLMOV+ljNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XKobG0TJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FUqEjKPJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343BE606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XKobG0TJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FUqEjKPJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797319589;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=demUwLcCByf0UdHNI9B5ly09gdJlEIeQf3lDCs5FMq0=;
	b=XKobG0TJKkoP134ZTbmZ/OZoOxISRIy9AiHM4d6mrMocYZVpKPN/9jVjnNq/kN8JJFmOL5
	+IOStatldRILMPifxXQ9alVAKMDKeYEACmiu82L1x7ASzAWKjzTFINEgegipodsPqD1z57
	GT/smJZpLi4dulM1X1kymI7gW62jiY0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-374-Uo5Jln4DOoaUrlsVFb_Cpw-1; Tue, 15 Dec 2026 07:26:25 +0000
X-MC-Unique: Uo5Jln4DOoaUrlsVFb_Cpw-1
X-Mimecast-MFC-AGG-ID: Uo5Jln4DOoaUrlsVFb_Cpw_1797319585
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4beee84c431so298471f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797319584; x=1797924384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=demUwLcCByf0UdHNI9B5ly09gdJlEIeQf3lDCs5FMq0=;
        b=FUqEjKPJNaWPG4g27JbljUnysY7uSfQ+7L+Lg9xE5bBQd6DzXLXOa41TYFgpHCG+tP
         cGeMgBBB4cQpPWPBq9Q0wAXHe9tDlJqu5DdqefXHJSd7dUTowlrGoyu9Mnqe1x8EOhZ+
         j1m8fm6jTjpLsi4K+ecFQgVJxkHQaP88aNMjl3lIaEGe3YDa0Nz7xnWr9bUKb3hHW8Pt
         0te4Pbqer/8DjrAN67h+y4FFw6jW1zWQnn6WA3CAeEa3qXMWnqBQLVQmkctHVi2YIUPn
         ynrT5Zs2/c0kx9r+9ie0/ihVnHzD8IvkBAcRtimtMbascK0f1RgkItRrCO1eowiy5nKm
         pq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319584; x=1797924384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=demUwLcCByf0UdHNI9B5ly09gdJlEIeQf3lDCs5FMq0=;
        b=fMQ8Ig8ax9bOE5CyqaSsJRjBtzklyEqSRicckGasxfBVO7VeLaJFCnbHMWlZ5vN1vf
         lzCShBbz8mW9sLHTX3JUXtrW874njrMzzzvfshKwvpIghw1WMKgunyt2+CHQoiYzTzjB
         V6MU3QQfxsHT9pOewFK9mK7jqy+9JgRbtU1mgdstiVNe4vU8OAgtXub2JmBE/x9dUHBn
         KlmEN1jjFK8pghd0vAqzSwpqsw1C2zwHZMxag/mhhpsQBcSXNtsolzgBJBuI3oEDPykW
         B9JWOEzaVzyjPhFLbUIbCv+zpvhsh8Pgk4EHuIbXbdcRi9nT8OcTU9WNmrQHxrPIYGMi
         n18w==
X-Forwarded-Encrypted: i=1; AL+hErGZTptnVLvCZCDtMeWgRGtcIQq7MDbjGv1dTngutE+yfMaveFwNu2D/287vZGWjbKTStdsigIqeUtEyh/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/rc+n7Y/SLk5ULwrvodiFNoW3hZmVCczJSNNzKAMuUoJwvG9c
	RlJm/DbBns1AG9JkQPjKmWXaCpcbHCpLAoIuChaytRlzaWVNT1j+EC7bCaELnl1NINgxJVCcr7z
	Vj77v+G7VYdewmCmsb1gMxm17gLpDk1YDrDuVLH6YGS6Y3PgeAy9a+lpQjy9G7n37tw==
X-Gm-Gg: AZFdTZeLukLviaLiCnrbT15ekBMT/Q+Fl9eJj/+VrpA9OhDNrelKKhEA7aWeTb+BpwU
	jSXCNGzIXQh3sPazp7zFFzYS3e256mI6Lc1XLHz5qwjynG0h8rmg4wxGi/4QBVSQt0W5O+ZqSAD
	bQ6AAPGr1VFyaHBulGjc6NYWYhVWegwuKhmpey6yLE52g69QIOjIn8a7kLGLv9ygn2W6+K5WslM
	ClC5vRk5e/7MBQOWEOo7WsXyDdj9NWlGir+b0tu+66V+YUBrdDC9MS3IHDdeEEFfZyt5fEwRRC3
	FId9p3m2oPJI8nemgYnH8XaAVt6ao8gZ98sSw6cDffj7s+cUu3WcNRHm0cE/hNC1rfic08LgU5p
	S4CI0bkXLOjUj6tX2IpVv8CDBObnmtcp/NQE/CTO0Mqm5s9bwDzAcxmFSNAFvFcRfpR0os+0Px/
	skp/13mXWTNZ8Y2wxQ8rTDjqwRmwR22A+DMwcYbLZZ0yQRhIgklJEof2U=
X-Received: by 2002:a05:6000:2312:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4e90b7ef5c1mr2382413f8f.18.1797319584631;
        Mon, 14 Dec 2026 23:26:24 -0800 (PST)
X-Received: by 2002:a05:6000:2312:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4e90b7ef5c1mr2382366f8f.18.1797319584119;
        Mon, 14 Dec 2026 23:26:24 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b07sm1643432f8f.19.2026.12.14.23.26.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:26:23 -0800 (PST)
Message-ID: <f5e474bc-e0c9-433e-b19a-9a61e97ce924@redhat.com>
Date: Tue, 15 Dec 2026 08:26:22 +0100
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
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: Tomasz Figa <tomasz.figa@gmail.com>, ansuelsmth@gmail.com
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org
References: <20261206174843.34371-1-tomasz.figa@gmail.com>
 <179683144895.3148.8337214551887910303@kernel.org>
 <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
 <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com>
 <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 17:42, Tomasz Figa wrote:
> 2026年12月14日(月) 21:04 Paolo Abeni <pabeni@redhat.com>:
>> On 12/13/26 07:15, Tomasz Figa wrote:
>>> 2026年12月10日(木) 0:50 <netdev-bot+sashiko@kernel.org>:
>>>>
>>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>>> issue(s) to consider.
>>>>
>>>> Critical: 0 · High: 0 · Medium: 1 · Low: 1
>>>>
>>>> If you believe none of the issues are legitimate, please reply to each
>>>> issue of Medium severity or higher and explain why the AI is wrong.
>>>> If any of them are legitimate and you plan to respin, please let patchwork
>>>> know by including "pw-bot: cr" as a separate line at the end of your reply
>>>> (one such reply per series is enough).
>>>>
>>>> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
>>>> - [Low] The patch fixes a long-standing, user-visible bug, but the commit
>>>>     message has no Fixes: tag and no stable Cc.
>>>>
>>>> --
>>>>
>>>> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
>>>>
>>>> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
>>>> BIT() mask, because qca8k_set_mac_eee() uses the result directly as a
>>>> mask. It also moves the fixed offset of 2 out of the argument expression
>>>> to address a checkpatch warning.
>>>>
>>>>> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
>>>>> index 9563388930325..c33871f63cb28 100644
>>>>> --- a/drivers/net/dsa/qca/qca8k.h
>>>>> +++ b/drivers/net/dsa/qca/qca8k.h
>>>>> @@ -174,7 +174,7 @@
>>>>>
>>>>>    /* EEE control registers */
>>>>>    #define QCA8K_REG_EEE_CTRL                           0x100
>>>>> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i + 1) * 2)
>>>>> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2 + (_i) * 2)
>>>>
>>>> [Severity: Low]
>>>> Should this patch have a Fixes: tag and go to net?
>>>>
>>>> The old definition has not changed since the driver was first added:
>>>>
>>>> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx family")
>>>>
>>>> qca8k_set_mac_eee() uses the macro value directly as a mask:
>>>>
>>>>           u32 lpi_en = QCA8K_REG_EEE_CTRL_LPI_EN(port);
>>>>           ...
>>>>           if (eee->eee_enabled)
>>>>                   reg |= lpi_en;
>>>>           else
>>>>                   reg &= ~lpi_en;
>>>>
>>>> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. None
>>>> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
>>>> --set-eee has never set the real per-port LPI bits on any kernel that has
>>>> this driver.
>>>>
>>>> Without a Fixes: tag, stable trees may not pick up the fix.
>>>
>>> Fair enough, happy to resend with a Fixes: tag if needed.
>>
>> Since this was broken from day-1, the patch basically enables a feature and
>> is IMHO net-next material. Tag not needed.
> 
> That works for me too.
> 
>>
>>>>
>>>> [Severity: Medium]
>>>> What happens with this macro for port 0 and port 6?
>>>>
>>>> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE_CTRL
>>>> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes ports
>>>> with no internal PHY.
>>>>
>>>> The vendor layout appears to define per-PHY-port LPI bits only for ports
>>>> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) or
>>>> BIT(14) as LPI enables.
>>>>
>>>> These ports can reach this path. qca8k_switch_ops sets:
>>>>
>>>>           .support_eee            = dsa_supports_eee,
>>>>           .set_mac_eee            = qca8k_set_mac_eee,
>>>>
>>>> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_ops
>>>> does not implement mac_enable_tx_lpi, so the only thing
>>>> dsa_user_set_eee() checks before calling set_mac_eee is whether the port
>>>> has a phydev:
>>>>
>>>> net/dsa/user.c:dsa_user_set_eee() {
>>>>           ...
>>>>           if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
>>>>                   /* Port's PHY and MAC both need to be EEE capable */
>>>>                   if (!dev->phydev)
>>>>                           return -ENODEV;
>>>>                   ...
>>>>                   ret = ds->ops->set_mac_eee(ds, dp->index, e);
>>>>           ...
>>>> }
>>>>
>>>> Take a user port on port 6 (or port 0) that has an external SGMII/RGMII
>>>
>>> Given that those are CPU ports, is that even possible?
>>>
>>> In any case, I think that should be a separate patch adding a bound
>>> check to qca8k_set_mac_eee(), if really necessary.
>> I agree that should be a separate patch.
> 
> If I'm reading the code correctly, port 0 is always a CPU port, but
> port 6 could indeed be paired with an external PHY. Do you want me to
> send a follow-up patch to address that? I wouldn't be able to test it
> because both are CPU ports on my device.
> 
> Given that the QCA8K_REG_EEE_CTRL register seems to actually configure
> the internal PHY behavior, I suppose the right implementation would be
> to:
>   - implement .support_eee() to return dsa_port_is_user()
>   - change .set_mac_eee() to bail out without an error for ports 0 and >= 6.
> 
> Although it would be good if someone more familiar with this switch
> than I could comment.
Christian, WDYT?

/P

