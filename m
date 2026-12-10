Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893070;
	b=oBp9WCgvmnQ27ThKWq+wyAhLvnbgJE4kja9YdWwPs4HKea4SadkxVFuW0ydCIUQGOEoD
	 PH5ydnRsSLBOUJRD7X+GusMXTTdReeJJk/MkbcihtzHi00Z3FoCavrpgY1zgM803EZDrV
	 uhoMwd9UOwU8I7c43PX9i8R0ebLUw50f5trSP+IBQw33tbbaeEi3PGqPNvOC29Sft7sP9
	 aDUGfoNV8ZqA4QGO1C5YtQAbe17KrbhWaamaaw7XimnjUQtTQopBNsah+JAhEI+RvlkVv
	 1F9vaJraKkULjgSr+HQuL48wmQlxO22YwfP7+gthDyQY+XpgWOkVAsHIGwdbZNcxPiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
	b=S+565kjhZOeW3bWoJUEm2+eCsaHCaIlytNcoiu0YU2gQqrWfcpTgqJQpDQF0Q8wpZBTR
	 er4TY9ABetaVJ2mwIm+bBeOw/q4v6ivprgWX3bhgybGVYygGZzh2MADa7kJpGcA6NNsn/
	 /uIxNsr22OeJWKM9YRUPDw5SUglQY+BRZROmb+g6IIDqr2r0GQQIorhtSMNkzkUIoYlSp
	 x0VrzqoO3A48sGzlWwkaODZvxtDYlr8mx1dnMU7km2v+CZS4aDGegonEyKvUp9touJcPG
	 QbkNcQDnaPoufZmK4FPotqal1CMT0rEcc72OIdJviQBj44tD5m71mbrm8VKo8OsI8Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14887606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14887606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14634f546so905801a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893069; x=1797497869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=fA4acA2xiAhOGNG0t0uVARSY/apnBW9Y/RB5UdNP2KXzTrp4F7zu5VAsmnSlcCQZ5p
         1NA7vpkpb0G/7N1aU7mejOMfLBX5D6jjlQAi4NZ02db9cSBfBW80k/E1SO/uzfDyAVTr
         tQEwItDIkn8LybOZY/Turtqiiybnlceih4ajZHfDWu9vN2Pk3kA8nk4chIniuEZcPO3u
         eslxfZ/rttFTqng/8vcttT6hZTBms2hxHqN4p5Y2mwSJNIdW2PD/l/Ee2Icg+1onBo0B
         DkJAOC2JXSWIhcp6vc9VQtp/lS/iHD/Q1/i7mSN40EyuOhQUB7k3IGt24ChXffDOxR/Y
         MjDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893069; x=1797497869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=yvcHm8WA1J+Q9IHcV8Xux5jCm8g/h5DUkjGdVZA51dSomcBd7Wiqey5LJmA1WTt0E0
         8BQpRt7unL+xpl0heoD3WP242BfdtsSMVXZpe1KrSEmgJdMVmqrlXBYpgK2E953a8mSv
         ypaoneV9klPRzZc+9qKmiglWAwsZKi48iE+YxUF+9hi0t39nDHOPhNHBxZ4gfaJCxCsZ
         QEKO6/JQXrfIEi1zV0hsarZr6XfjMdOyPKHwEasZvVb9YFRarH3G/WvXbWup3XsoTMNV
         dFTkUcLCedIWOr8t3lEszlrZv0QIzmQ0xKiTg92DC6zUF6Bn4zf+JnHJVe487DjvYLG+
         TW1w==
X-Forwarded-Encrypted: i=1; AL+hErHcROXqze9TZdVVag4rydYqYVSsi9mk9UKxy8+OfdC+xzTNgiOGu/TAl3KwBp1YzlIsVDkNaWTsxn4baP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaa3vh/h5K9+NDRT+cnkDaue8EBkTxWP+4nGDJLKqZtmeypVKD
	dyxtOtQKYopfcoUAYLBsV9OyJ5fwfN823Elhq7Bg3pGsWeg/Ydc48CNq
X-Gm-Gg: AZFdTZebXBzfCm+3EY3Z8d6+kYx81FROym2FUPX8V+nN44m+2h5ohtWqC1WoUk+kMIQ
	4gUk6iw1dF3Ed5CAdtKUb93gUlFlB20u45dfI4j7lTP2Vh7AeaSH+XwSiIVnCr/94kwTlsH363b
	VU6wWWZwOrdnEcVFh/q+XhdFHfpjaInVSSOSm7t05QNRD7DbtvTYdNInrcS7EGuHcwejPUpNtwN
	5rO4/Vv2HLc7u37xtGZ2RC5hdLMkx8quTkSh1gbkfhe56XBO7Ju4W/hR+sDeoL37gME9vq7aUoT
	e3fK2KQx9tJkEpqvj+TYWtGSoENP9pb5H2n0a1aXGUIStwHsxZ6k1gAgjC/MGsLbcpCBoX84i9I
	nF3OZPzAzx46ZgzJIZU/RrCaLmWxz1vmBLjOQsXIbm7JTTTYmeK+ia5sEi+W8dxoj2DSDtZJjiB
	yCzOLzqE1P25MmMPwHWU6qiaKLCVhzkZchl7whzk9hPI/wj0SKLoAbekLaIBtgUkSkMAdMnZHUZ
	jjIyT9TWDt688NNSFYhysTLrtS/C89mTS+pGR0AbZT/VRaHMjSuzNGl11MaO2qbnJhANMLhuaDr
	48+OenlizmigeWereRb78GgpF/ImbVYoNfmkV+ig9dXF9u5gRBcQ4Q8wQszSYumZItThdoOJPI4
	2+hgt
X-Received: by 2002:a17:903:2289:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f42c545725mr52109265ad.56.1796893069237;
        Thu, 10 Dec 2026 00:57:49 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f434deb6d6sm30091985ad.56.2026.12.10.00.57.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:57:48 -0800 (PST)
Message-ID: <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Date: Thu, 10 Dec 2026 16:57:44 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 4:44 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static void ma35d1_issue_pending(struct dma_chan *chan)
>> +{
> …
>> +	spin_lock_irqsave(&ch->vc.lock, flags);
>> +
>> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
>> +		ma35d1_pdma_start_desc(chan);
>> +
>> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
>> +}
> …
> 
> Under which circumstances would you become interested to apply a statement
> like “guard(spinlock_irqsave)(&ch->vc.lock);”?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L642-L645
Thanks, I will use guard(spinlock_irqsave)() in ma35d1_issue_pending() 
in the next version.
> 
> Regards,
> Markus

Best Regards,
Shan-Chun

