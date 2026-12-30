Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647571;
	b=1G27Hd3mCE/AoosvO4fAhw8Nlr5IH3iUzBYIYt+wUhnLHkRJ+CdPt8HoQ/UdXwTAy9zM
	 bdnGrMqBA9rWyHUzQKWIuC7XVUd1V6RHI7BnBuBw6zyiHMMMPy69j2Zn/MBHmo4uC7vT7
	 vWDQJaxi84EjHrt8so5z5aUpoQgBuK7QAYMx0V4dRgR41FrqN+lPxrXU4z1ojRxakh13W
	 11sSc3DZazgu663XTuy6fFrlk1OKrsy53YOMCjSAc4GjcPsjTrRCdRHFMpOL3Gr4I+LKT
	 eNrhvravFNnItNn8YHez+mpGXRgZ39eq1af6WfYHihgw2GqCkrFTDDZe8oMIvwxj0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ma+yviCnE7D1Cdz0tzstT2X/lr5wTEmobXx+ahDtrQk=;
	b=vrh/Kn/AG8J2ZDK65uREV/eQJzIqsYewLwclqpseCRHXrjL/UBICo/KhP7rLA48SgjBH
	 TX3vP7Y6b0EPZk2GZNUFFPP5j9wZpXgP0rS1hzP2YXyYAkvlO2Khc4Y2J1A3Ew1XOfRZI
	 P0oYn114ntzscZfv+VplJuVaN3R534UhUCNvQ/lBQbsx7bvFz1n3Yuo2nO/isGnb/QfSA
	 RJkN8kxQmxfghWRdWjzJf+8m9mX66uK7dDcR2ncfGtpzQYH8o2CXdwEOocaSRx1ztUDFE
	 hQNurKPMnc6/DWqHSZfpmVYOxs9d5u+NtKRzTlfDqNBMjj0Nq5ScSTuDRb1pBsvcqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a95VmpGh;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BD0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a95VmpGh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16f23042fso1575885f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798647569; x=1799252369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ma+yviCnE7D1Cdz0tzstT2X/lr5wTEmobXx+ahDtrQk=;
        b=a95VmpGhYTELBL4KKb/clSbu0YZ09p80DbUs9PBn596o1PHkAdx4RDJ/HGafaNW9D0
         PP3dlXJIgkIy5My64EXqWytAJOGA+fsRXm0adLtEgV7HvXr4dCr877nquyEFM5FJCdch
         bM85x972xYrxP8bWcKRCS0UEVTLFu2bFmnxUgh8TcgYLExCosDqkzNyvu61rhtjcqqDN
         jQVxwx0IDhnp6FUpRFB7QvThtMK2vMOCfU7aUdUCT04IallABlMb7929rmRr65C0tdyS
         ZHAHdDfOW3p2TFojtzgTwnbObwKZLj/9+qnTXk0X5U1xs9jjxUl/vQFUdmv2xIWWn6Vk
         FgOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647569; x=1799252369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma+yviCnE7D1Cdz0tzstT2X/lr5wTEmobXx+ahDtrQk=;
        b=yK5DLmP9HJTaAevy2gA6z/bv9iJTCLC0TWk4wuKX4gavF71xYBp/b6Gq6HqSvV4er7
         AiPincvGXtJLPEiwGqKyrGO0T35oe+ndsiTHMQ4ga4B1PHCINbJZKdVbCDHmWkSzO/Ae
         MXVJ7WsNI5SRv3HBJnd3gmERGUuO5lF1aZsXqE8ACxFNS/lPsAwXatyO3QuI8OnajUoV
         IvIW3kiktXnsnh6oFUO1wberteqmPcAR/sY2tvEkho+4HppO7K1RWkE0K/wf/58zJWsz
         Ha9dBUn2X/UAm5vmMlf971J1153F+B5RMNv523I0LVrDW3+S3gjlJHCpMN7piMciC8Je
         xoSg==
X-Forwarded-Encrypted: i=1; AL+hErE67Ivrjh2jKjTtE71sB6DtP2p7F+Yz2UDqzwBQb78xJYN3HhPMT4sABDoCOioJ+P4GmKGdVT73tQV2Rtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Ocxd1SpPqmymLUSPWkWde32SCLVaY42d6R0A/mQuwsyofI0x
	2n30ICFzN6egZvj8SgsNzZ3tF1HNm+aYCmFjiZlQG1Sz18LubGVNUFpeNt4P/o1sJ1Y=
X-Gm-Gg: AZFdTZc3OO770hZbKZNBBbRUCeUc1Y5EJM1FxGsDUEfNKnozHTp4mwm1VYaxoHGT377
	vGdUcJPuveB+ArP0+JRJF7eNzF7N3e+X05OnkOAF9ogR3K4H28FlfVZh2jUmHa33l7v94ZkUE62
	Ir+OzggUlnEXsSl5LWb3S/CZsTkcsLyPlW1L+y7khVLESiLraR08SIn+9nDqcqqDOROhp1UmNWp
	Rrgf3O48ZIGGIzMeh+jIxkK+1zrmXFjySlnUAqY/jXNJgr8xkSlXSi3iZQgg9HaxuvyG75iCLL5
	gIam4jmLMx/ZBSHIwXV7GGoISzO/dzPtbsVZQHe2a9IUN8PpSJFoZGGUk+jYe1wQ6ppIOnJyuzH
	JdYmH+HFLzQGkTcvjbqwzE76Ne631QEnpweAiISo2paBiJotzVQIVig68VL1JCST6p7hYfIKFF1
	e39NTLGHsh9E8/l4SLBtClsDfkUtTYxSqUbRu9ywCMxA1kyQ8xLmt1SFd9rOp6nQTO/2yWgUTC6
	rl0h+uDhFkU9B84R+bJOpRaxVKTaL4RSvlOPdGT4nEM0S9Z4kKPS4a8b+suq7aDdr4G7WGv3AIu
	27Kc1AfNfxEr82invBcAwaBquoof19q93TvtVZM8ygZsJnltrcuV0c7x+frnIZRZuw8bCmiTO8F
	UA0aTNTiq69slMWg8WFnwxZn70y+hDf3bNF49
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4f00dbfdb24mr43245118f8f.19.1798647568787;
        Wed, 30 Dec 2026 08:19:28 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17c8b435asm4675702f8f.53.2026.12.30.08.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:19:28 -0800 (PST)
Message-ID: <4690023c-1909-4f54-88ff-4583b0f1d1ec@suse.com>
Date: Wed, 30 Dec 2026 17:19:27 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Almeida <alan241093@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261229170442.621087-1-alan241093@gmail.com>
 <5ff69386-78bc-4072-8ef4-abacf05d3735@suse.com>
 <2026123026-overstate-maximize-341c@gregkh>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <2026123026-overstate-maximize-341c@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30.12.26 10:39, Greg Kroah-Hartman wrote:
> On Wed, Dec 30, 2026 at 10:20:48AM +0100, Oliver Neukum wrote:
>>
>>
>> On 29.12.26 18:04, Alan Almeida wrote:
>>> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
>>> is a different part with its own firmware. It uses the VID and PID of the
>>> genuine board (2341:0043).
>>>
>>> Its firmware passes data from the host on only after a short packet or
>>> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
>>> stuck until a shorter one follows.
>>>
>>> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
>>> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
>>> genuine firmware.
>>>
>>> This does not help with another bug of the chip: it stops accepting data
>>> when a single write is longer than 1024 bytes by a full packet or more.
>>>
>>> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
>>> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
>>> without this change until a shorter write follows.
>>>
>>> Link: https://github.com/iwtga/uno-r3-fake-16u2
>>> Assisted-by: Claude:claude-opus-5-6
>>> Signed-off-by: Alan Almeida <alan241093@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
>>
> 
> Something went wrong here again :(

Thank you.
It seems like I have to make a bug report against Thunderbird.

	Regards
		Oliver


