Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025155;
	b=YqhZWxgOWuvcdD9q2OLq3wfvB+v/zet2Y7yjE+5LyM80oukbViA6oKmnV7RYojMD7awM
	 39nZdifdMUCIUFG07ZznvfGUfHDeUOGTiEvdHw2/qB+BX95wUcvkB2+0s/qvuM2wAi7Il
	 z2bn+tN683LKvRxI1k9NkFsQPBZ8MC4QyiHwTRNo+022nyL82YdGPvZLmtCrZJYUaR+86
	 4ROFr0JM72fzjPb5nEiO3HtSEDUWvOvTGNwkQiucB6zfoQ+0/zsowcBi+cMq/Mcl/pQMv
	 RpJkrMmCQgGC7rPA6XVd47ZpvkQeYgGy0Dh2+ptl+/Q5sOfF4zLNHIEUfbSiviRoS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C881493nh+iijQefMu9CJ34ZRGu8S7MLkVVwT1tpR48=;
	b=IoGuPClXFuSm6o0G9jZyLUg2A+e1l7ajW+DtnfXXo1jlMY+UUH2WGaz4ZOZEc36gCHhg
	 fxpFxgE4aFqXDKqLLMkgtu193K0Jfm5qeFrOefW/Q1tRRUHOkNe4Esgr826sWgZZItJq9
	 JekKJluR79EmCKGjmFYq++zSDb2vYwsf3SNXNFU6Zr/vN6SxNaJqJssjPTCP7l7mroa+t
	 Y4UM9h4mr7yXvMVN1I6Ie3ZIk1WdmESI0SMsuUiyqSi3Eo7WMFYEEEJvrIaFJr0zwg8E0
	 aq+dIO+qaSa++d6naSN6rS6rSzcheftssWbE8Z0IK0XtQ8JM27JaMoISS+XTWrp9Evg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZizdFF1;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7606D606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7606D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZizdFF1
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86103aaac12so621192a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025154; x=1797629954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C881493nh+iijQefMu9CJ34ZRGu8S7MLkVVwT1tpR48=;
        b=uZizdFF1ZZYEVgDnywN13tLvBl/n4xdd0D9Mdp7pRn/Tx9l4c5RLbQbTdTQOa4Khuk
         Ngu9RRuiIQuauzOpvrqAVUIdkWouv2lUxgzFVQbAqNiFVcMgTr38HAVyXQt0VyoRU8gO
         mWNT/yoLHKZmHmY844adpqjZ0lQidMRdAa7Gbuw6140uVa6vbhm7ZEJIU1B898zlxerr
         xqGdnISf+wh3V8AL5cQTZN+L6uD5jdG5KCxSJX6EtMxS5MB+1n2SZGSqIn+YYxBGELzt
         VDCkavL1r1a4b08Ej1rY7y8tnaUzsC5COcybQF+O74iBDfY8m+6qw+5AmrDWj/GlhfhU
         6qWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025154; x=1797629954;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C881493nh+iijQefMu9CJ34ZRGu8S7MLkVVwT1tpR48=;
        b=aKAte6bj61oswf/VcPQv0I2gdrAXndchlEJENLaL0eDxnnDGl+jeBZDlNwULb6X75M
         xaT/2YKTFVb1Tk3RXMBLg/jMwu+iYY/Tb1WIxCAK7c8CbTdT/sbm9Lq8e/cL7ZE5iVlK
         w/tWlJKHNjqH8x7CCqFQtbtoKnosEyrvzCDwTUl3e4jewz0AB0uhRUtbGqE4nKrzkmfh
         KySM07oVi+Tfc3pRAaml/yDiDUehBKW+w8tgIr6JDgGAbaYFrgx3qF+x8YG/G69JzPwA
         zUocJAfvXGJjsGsy+nEYFmdfnKb5Cao62xEuGmPPIq70WQQd7KYfd6zd+//5G3tGxJrB
         WTWw==
X-Forwarded-Encrypted: i=1; AL+hErFc7yGZ/lIMH86wJS1M1R63+ZTs1uQIvoMj5aH/5UkzXDCfgSHuhaILjWvyQJ+Zq4jI/tN5R8uVZ/L3S6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8108EW2qLF/TrlLq3WtTFDiMDhNA73XS0ADgVw4ErAVE9sTjRa
	14jF9qd58mT5WIwMWwPgsI4AkZF3o19YWoWUkPLHTEtI7KoF9U0VQ+6z
X-Gm-Gg: AZFdTZdUnTcMK3qQEnt0OElmhPzZZ/fJcWtibHfKwm+lqfuxFdo2MROFZhpRNguNeH/
	g2C6BXS0oqEBIIzQYZOx5XXXMA1QcGDqFFaT/Jqey9AV40ehMn1xZ+SlvEPqc5i9B9xbPit8hh9
	c+ZrVYxtTn8kNGTsWOuio6l48hhIQ7GDfGNqMAXQA0bXkTKk5DRgT05aVEtU+nmipi8oJZxLgcl
	NQBhfE9ZCcET/oxe5F6DANkdYB0S3wg3P29GAS0TP58W/ZBozwT4VboJmq5clSHgTxapK50T18S
	v/Rh4O8N6G9X9srbk5fQOZIfbyh+ONEqfR3yJmRdR5XlXvbjSkYSic20pq87v7z7Gs56G8XP+os
	DPqTnE9fYFhUwulhwcph339zcOb49tIzBmmnQ2aed76xXfVGqBxua973jLCBuCaKcGt8jRfOPVv
	TC7Kurssut6LrXNeaqSUrZRxPa2u0ROgRp5D9euQhHI92LVOk90D2W1BQEN89ai51v2cF7kOQC8
	6uJMach3KeCn1xcqbS2yCkW7eyvvZmIP47z4JWMXtusCjMKRPsd/4FYBGzvm8qqKm2Us9f63qil
	ouqLV/dIOKlb4epmLn3YVB5xfsF16q5vzk5PZ7bHJSPs25KOn1l6+fsMyUQZ5Iz4grmZL0mMlRq
	a+1H5xFUMfH7D0V1tULQ=
X-Received: by 2002:a05:6830:82f5:b0:864:3f42:72a1 with SMTP id 46e09a7af769-8646be5a574mr726579a34.5.1797025154422;
        Fri, 11 Dec 2026 13:39:14 -0800 (PST)
Received: from [10.192.50.184] (mobile-130-126-255-142.near.illinois.edu. [130.126.255.142])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bfc292csm324578a34.20.2026.12.11.13.39.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:39:13 -0800 (PST)
Message-ID: <528e1347-fc17-4172-bd2b-0a10ac97ed2e@gmail.com>
Date: Fri, 11 Dec 2026 15:39:12 -0600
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
Subject: Re: [PATCH] MIPS: alchemy: Fix double free on devboard device
 registration failure
To: Manuel Lauss <manuel.lauss@gmail.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
 <CAOLZvyH7eXoL8GBJfu5C0gmsSGb+FmxzSJNBfW1eNNJSb0ViuQ@mail.gmail.com>
Content-Language: en-US
From: Zijie Zhao <zzjas98@gmail.com>
In-Reply-To: <CAOLZvyH7eXoL8GBJfu5C0gmsSGb+FmxzSJNBfW1eNNJSb0ViuQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Manuel,

Thanks for taking a look!

On 12/11/26 12:57 AM, Manuel Lauss wrote:
>> When platform_device_add() fails, db1x_register_pcmcia_socket() and
>> db1x_register_norflash() call platform_device_put(), whose release
>> callback frees the resource array and platform data attached to the
>> device, and then fall through to kfree() the same buffers again.
> Really?  platform_device_put() does a kfree() on the
> platform_device.resource pointer?

Yes, for devices allocated via platform_device_alloc(), the release

callback (platform_device_release() in drivers/base/platform.c)

calls kfree() on the resource pointer.

> What if this is an object on the stack, as it most of the times is?

When stack-allocated resources are passed through

platform_device_add_resources(), the helper makes a heap-allocated

copy, so only the copy is freed.

In this case, the resource arrays are already heap-allocated via

kzalloc_objs() and kzalloc_obj(), respectively.

>
> It has been a lot of years since I initially wrote this code, so
> things might have
> changed in the kernel API,.   I've also never seen this path fail on any of my
> testboards.

I don't have the hardware to test this, so I'm not sure how likely this 
path is

to fail. I found the issue through static analysis and verified it by 
reading

the code.


Best,

Zijie


