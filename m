Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653335;
	b=MKU2JhI+apFQE7vDVH692F37ix1XIO6LMe+qEcdLblczPAdF5YVbDbCQ3qJ3ZKpOjqLp
	 Hso8fHDgU4R2ee1u8KCFuKPwDWJWnUGgOFsPyq/c3xlCX2QYaTMutmvK7lT3CwjYj2hpY
	 C0UwBDIJ9l7nMYpXgtpO0aaSsfBC7bVJruWBKqeSlbaM63TQYa6nj4lvUylA1TNWtyk17
	 kLWmGNQxR3jlHPAiF2cD664qMCwk9+/T0OoihBaDsfbjeagnpBtHfbhD+We18MC/EeHvm
	 ijXl04vFO36jixc3og6JwKLu+8X00seSUL3F41ez9HS+YpOS9oZqlb5s+U8dmxh1vhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653335;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
	b=VFm7ZeOA73EIOiGOwE10L2c8t56X08JEXdmijKWkqnbwYB6I8nqO083yeGaSs/XeFYni
	 PJHAC2WecbkmjAxOLaGRzCEwzuemddxQYdXqk5tOCVyGaf4wtWhZnSeF6AEADYwY7yLnT
	 D8M9zzoBGXJdim9cdopfuvXXS1ZtdVaZ5x+N9RyoGur9Ku1awtuWZEHFta7sGcp7Agn5g
	 7cETF1an2Qu+nfRNFD9JK95PMCk2czZtnJj1AwSnaFC5VpfK4ENMG0OAc3+Wbmp75ULhr
	 HFZYs465sz4CuJIKXjgCCxHCeDfVDIAiptZ4fth7XIpxnPSAzHa1yNmzikp8blpkqZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="ULhWw/TC";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y+lwUHtr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B62A606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B62A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ULhWw/TC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y+lwUHtr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796653333;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
	b=ULhWw/TC0CDswFu2L9a4/lf9NpATksPcODs+JTvhjEery5whbpn6TtkhMO3WgZfG78ACzC
	zDG88RGbtU0oFAzdPTqI5ilLe6F/qfp6GDyPaC01BcDZc3sVlW1eO3tWRH65S0RlTh7N3Z
	rVuzMfTp1T8tcIanZZg+7JcF8gWDwmo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-510-ZYrFyHkaO325jKM2G8h8eQ-1; Mon, 7 Dec 2026 14:22:09 +0000
X-MC-Unique: ZYrFyHkaO325jKM2G8h8eQ-1
X-Mimecast-MFC-AGG-ID: ZYrFyHkaO325jKM2G8h8eQ_1796653328
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49337a224a8so2126089f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796653328; x=1797258128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
        b=Y+lwUHtrHA9eSNcjnH+jAxyhuasRf6SyhytkbmKXPim831USjJ8+yMsV3JrJy5Ij7T
         +zZNycLcqempW8w1LQBb88ebB1I6A78YM0u9TkzsNJvLHnZjsbN9f5cc6AEqBU5Vaz8G
         +IoNe2iDj+5Z6xwfUjqDdiLm8MTLY0agLdIUr32difxAHM/Qj4LmgJq2RXTgI8WKkIQZ
         av0XtclRUZXFjgIiEd7GJh49zjYszg1nKVS/EmMMWXOauFZIh+vclu7Dg6of2JCpGD5S
         ACuosp6GhLaztbbrGj9rivG1GEbtIeToBlCVTqTGBrwjCKhO/Jlmz+1Xs1r6l/2dlobP
         iM9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653328; x=1797258128;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
        b=01mu7BKIkZHOGpeIUvm73su4aPKyogkv8AnaR+Z5cLVYL7RNou2i4dIeM6edOJbNUY
         IAhwILVVPnV8aaj0HCs1jiyAgsjkRI+uFjDIdC8hvu8T3FF6xwuglbSzoNAo96OlaKmu
         18KQ60qhPP5A9g77Xd12LfW6wq+Fe7VGtCP6R+U1dn3TA/ved72Mhal1Z9J9H/nnyVZH
         H0aR1EYeSisaa18enoJD1vmGTAvOCtAS6594L8CrH8dNFT1W4fPx1dPvyRWzJJV2DXkD
         jSWd3hVo/KHVMHz/6/FUcHTTxgKVBP/Z3uiokPUYr7IyQvkgXpKrS0y7pBBX6QjYe7wH
         3cHA==
X-Forwarded-Encrypted: i=1; AL+hErHkOLsGruT44aQ30RKNRR/2Bm/9WZd7yJDWuB6BacBPdjOUHBWl5WlapcFfE3/aNeXFVWzxf3OYyhkcgXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSMbAb1VgbuZ1C62SVD0I7zbvfdAwRxsOkpbXRbSLAbfTcxzTB
	ztis/ZwqiQdQ4eTn0yPSYW1rMV2/X0yjh2dOHAFMGAVeE70dFfAgNcTva808ZhvOqrqwKzNmD/o
	ykOGp6vfm5zPgfYQkUhZq3Ees3u8dORP6ujtgEUW+Rhylk9SL7MdtWpZo9dkZx0JMYA==
X-Gm-Gg: AZFdTZe7pHL0Z0O2nxnSF7tGbZ1raHk2COKvOKVB9qgPhtHguJf4RTu1Spv6XSyzMR4
	Pr5qo9SsjdBoAhGkSZCNaHKWiBzqXW4IxrW/yih7bPQkF5NjlsipZWCl37t0GZMSpe+wGKDT53H
	gj0797bWXU1HKj5bAiesIXfCm3YPvkmIKY64vZ5OjMaIXR/fmNgeMwArvkc0UgCGwGNgMk7c4x3
	Yrn0xEIj9MM8rM1REyEFakRZlyd3mQ3kKwQYQJtU72BklZbavLjyt9rzbZk7YiA/XpaX+MbUa/I
	Kiwzmf51HJG59+47RMDJxMVAVl3gZIzWJTxCqHlQUDW5uRjrADyYb3b35Whx03y9dPkQtpUUFt8
	xIr61QM69iPQ6rUm20wy7mFNuvVDJuk7amBvPlQsvnutSD6yQMosUBEOAuNg+A3djbqBq8J577A
	oNminQri1BGg7YhYbNzsuCLZY5xa6TkjnrcvKQvezNCw0=
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr23713556f8f.31.1796653328210;
        Mon, 07 Dec 2026 06:22:08 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr23713505f8f.31.1796653327757;
        Mon, 07 Dec 2026 06:22:07 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm25416446f8f.51.2026.12.07.06.22.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:22:07 -0800 (PST)
Message-ID: <103c2665-a145-4a5a-b742-605aed352cdb@redhat.com>
Date: Mon, 7 Dec 2026 15:22:06 +0100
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
Subject: Re: [PATCH v1] net: amt: store tunnel->key before adding tunnel to
 tunnel_list
To: Binbin Deng <18983559317@163.com>, ap420073@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130085814.152931-1-18983559317@163.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261130085814.152931-1-18983559317@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 09:58, Binbin Deng wrote:
> amt_request_handler() publishes a newly created tunnel with
> list_add_tail_rcu(&tunnel->list, &amt->tunnel_list) and only afterwards
> stores tunnel->key = amt->key.
> 
> The lockless lookup at the top of the same function walks
> amt->tunnel_list without holding amt->lock, so a concurrent Request
> from the same source address can find the just-published tunnel, jump
> to the send label and read tunnel->key through siphash_3u32() while the
> creating CPU is still storing it. The Membership Query response is then
> MACed with a partially stored (e.g. all zero) key, and the plain
> 16-byte store races the lockless 8-byte load.
> 
> BUG: KCSAN: data-race in amt_rcv / siphash_3u32
> write to 0xffff888102618098 of 16 bytes by interrupt on cpu 0:
>   amt_rcv+0x2218/0x3ca0
>   udp_queue_rcv_one_skb+0x48c/0x640
>   udp_queue_rcv_skb+0x112/0x4e0
>   udp_rcv+0x900/0x1020
>   ip_protocol_deliver_rcu+0x104/0x220
>   ip_local_deliver+0xad/0x1c0
>   ip_rcv+0x1aa/0x1d0
>   __netif_receive_skb+0x19/0xa0
> read to 0xffff8881026270a0 of 8 bytes by interrupt on cpu 1:
>   siphash_3u32+0x24/0x220
>   amt_rcv+0x1812/0x3c90
>   udp_queue_rcv_one_skb+0x48c/0x640
>   udp_rcv+0x900/0x1020 ...
> 
> Trigger environment: x86_64 QEMU/KVM guest, -smp 4, kernel built with
> CONFIG_KCSAN=y. An AMT relay (amt0, mode relay, local 10.1.0.1, UDP
> port 2268) with a veth uplink, and two sender threads on different CPUs
> emitting 8-byte AMT Request datagrams (type 3) to UDP port 2268 while
> rotating through the same set of source addresses, so that the request
> creating a new tunnel always races concurrent requests matching it.
> 
> Fix by storing tunnel->key before the RCU publication.
> 
> Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
> Signed-off-by: Binbin Deng <18983559317@163.com>
Patch does not apply. Please rebase and repost. Also this is net-next
material at this point of the cycle.

/P
