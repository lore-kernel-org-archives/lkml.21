Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119987;
	b=TA5JKqwmIUKFN7XgaYlHhItpucjKxwzt5S60VwP5NzmjEapxUGJOH+M4daN5nEAbw6L1
	 JqWmMACCsx7hXofXKfKVkJTsDAt3U/VXorE7KO61Vu+ZO96OCw+aLZbkd5sEFYTAYC20B
	 xtU/AVDNtbAVRz8bYVyJQtmnzDRIhHH1/fEm5xWgN9HZvSC+wTHtCp1433niIcmBfNTqy
	 MCFUIy/h19pWebNzCFJ3xqt2q01MGbrRr1Xx5hAdB+OHExEHGLg8ZA6fI+xANo8TB/0jR
	 PiiX217reJn9HIfABKJ5MQGwi7xNhXsrPw7H4ujoLVdVDixtbiL0KfJ6DuBnnfyBdKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
	b=hMvgwRxfkKpuWEDHL6mAGreVWIUSg3f78eHlFuyujP6PwDzsPRZLF5yg0P5LolbDk1Dp
	 JZ6Rl39G/RRife70y3o7ez9H0cXl8o5BzT3PgJo/UD5+CBoSKxVOMMCOxV+PWvthtIUBv
	 g9ShCp6SbK4Hd3YPEj+jlmvZGMxax9LDfglKKOCEdnNFOMTZyQJf3rn5qTmgiS3Q0fPVG
	 Ho4KKz0js5SS94XIR8mJBuJYrBliX6MMC0F3vjQhbtdnVJxvzvM5phVJrHK01MLtsALH8
	 nMsSjUm+ew/e/kWjGmqKOUY/wmt6oeOIc9uywt3VeXs2AhhO64Gj35r3Q767L2ZzRVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rzkrJU;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A260E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A260E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rzkrJU
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso22843845e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119985; x=1798724785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
        b=d2rzkrJUDK937oY5/dpTWYgI/yQrPdjDNlK8mmHjwH54gA9Tdn/W75zJW5hLyeU35v
         DKRh8IOVF7l9UhfCLyZaMyAg7R+3awNBkuoHbdApSsH2BXLNq5MFmto4CeBdoFIuXUKb
         uLaoPGH3rh9zz1bXvh2cZMGkG+d/DEqCxifoJTJ9zS48b48isXxh4L2U048EQbhX+uCA
         HUob8l83L2yh/BwDX9/9AaJA8U3nssgzVDDWMtD31GSNBq4P9+o0GpgAdtWX4wOE7oF5
         EC8VThkGtF5TzaimeBB+7S6RQ3rqBvR4dFYW6RMz1ijWtziGv3ZE44B0Q65ykwmMgCQ6
         lYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119985; x=1798724785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
        b=Z84m1cuLWz0wZWWkrN8K6Bff8kvu+CGwn4QDxXPYXaUVDKp/AcC5ywre0gblIXRuse
         xs1FsRCKmvpYrDwQScAOhTds8i/41LJHF1yTTPOSPtLSoGK4ewen+gHhNgaYv0rMKZpG
         o9k6MQS67uOQOC5hC5bDi9eZNEP+qq8MON7Goxn1CXh8neUGFL/wq3wK8Ow0ArslK3ex
         2BgERCzPYN8ntc/31SfVR0q9S4/hlTTOZb8jaA8DhEBwhrgA7UcbcPIMV2rwXXu6fvYT
         B7LWPutWOgHtxO6fcJYwJ/aGbXIgsrRKQkSHBQZx/v0UeQpsoh7T8cA0ByBdqUW7Kx6F
         FY6w==
X-Forwarded-Encrypted: i=1; AL+hErGh+D55jJCW3jvtE6nItMEZ7RvSAKLXJ+aIhA0xkXUNtA3ez56y6DPluEWXEIyAG09eJD71yflF9VorLUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/myi1YVoeI0zRKcScrcSAZTFMfWqLtUVCTEkNphZbxI4po4Dl
	pE413c3qTaRocmLVIkTF2ckITC6acqctSUhVA2P6wIN7aoRGjCE7Qs550TsVBQ==
X-Gm-Gg: AZFdTZeW1cmqIfQvnR6fP0pDkmnDA/2gZQyEE5cz3+d33U9RStKfasTOarbprjLk1R7
	RKFU0cwNhN9aZxxfMprN0nwKCOLBRZYUuxsAcG4KI69jcoPCSdkWTAxJUyukQQJsqTL6yW7gxRq
	dMzSvgPJD/5jcXafeA1EGn5UnzGBPLM7b/Pk6ac1TwD6j6nqy5g+Ik+zxppWEqL57WG3edJ7TXK
	bmI9HF7jRiFLV0e4w8QBtr02LcOgeJ9GJkmstpWWVkitaiEkBLpg2IhRtyn9+toorVhRwEhIhmu
	0oB+/lMfVr1Un5kJDeON2avojkisvfrYvTVQITGQzrxdX+SRte4a7ebTWWmJXpYb4ib9bn5/s91
	5QN+IFvjSdBmrQpuPLW+mmIhKAUxVE3IP0y/VGYVxYWDwtbpY/vcLjkjWqepmrMk31BrF0XHHpz
	VPjaVpM4oR4AdC0Sg0eYPk4emCDPz7PdlCvbKm2BQLO82l91AEJTsfcykrvockdCzmEq2hIJVf8
	QJkSSnj0NahvopX0f0pD+mb8ulNr/9EqtIwrb6VvTDSd8XIPpZNWdW8Y/FDVGr46zUh+PEcN3iq
	v34YJYqIEdZZvMuDdYZcmU47/k5sCNix2MWTttM1mRZWwF8GnbOfnvElGlmuH+nB0t4btunHkpC
	/4JTSpqTw+XatXrTvgmCGs+6pMsGS
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr173161805e9.30.1798119985056;
        Thu, 24 Dec 2026 05:46:25 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27? ([2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm325789435e9.1.2026.12.24.05.46.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:46:24 -0800 (PST)
Message-ID: <3607e74a-f9dd-4d85-a32e-c68d59fc44f4@gmail.com>
Date: Thu, 24 Dec 2026 14:46:24 +0100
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
Subject: Re: [PATCH net 2/2] ipv6: sr: fix entries missing from HMAC dumps
To: Luciano Nery <luciano@lucianonery.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
 <20261224103316.1996102-3-luciano@lucianonery.dev>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261224103316.1996102-3-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/26 11:33, Luciano Nery wrote:
> seg6_genl_dumphmac() takes the next entry from the hash table walk before
> it knows that it fits in the skb. When it does not fit, the walk has
> already moved past it, so the next call continues with the entry after
> it. One entry is lost at every skb boundary, and the dump still reports
> success.
> 
> Peek at the entry instead, and only advance the walk once the entry is in
> the skb.
> 
> Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
> the skb is full. The current -ENOMEM ends the whole dump with an error.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Mythos 5.2 subagents.
> 
> It was validated on an unmodified kernel in QEMU, with a script that
> adds 400 HMAC keys over generic netlink in a new network namespace,
> dumps them and compares the key IDs. With a 32 KB receive buffer 399
> keys were dumped, with a 4 KB buffer 390. With this change all 400 are
> dumped in both cases.
> 
> Fixes: 4f4853dc1c9c ("ipv6: sr: implement API to control SR HMAC structure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
