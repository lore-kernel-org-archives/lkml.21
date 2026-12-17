Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515283;
	b=NoGQJfotsDONBC6Dy8E87mQTwDtQs6q1mbH2+2Y6LOk8s1kCT1+Pa0jZvU40/0ab5OYg
	 XCe9+dP5lWVc79Ui0DQxxQNOkq1dN0yUXg4gqr65jDoHZX0U4IOMqOHHZmny2V2AWYWf5
	 0M0l80V7f6YUqg5UPqLh+UfUJ5ZDAotn53WTXijcOHoTFQfGbbn4tQh29cj/RaXBUSLJl
	 zqGsLVLwl04BonmB4vyVmzTH1syNn3zBuvWHjmbQ3cmWk/UosmqgdNRPjbLdf3A7QtEEC
	 1fRjs5mMvRQadXlGNES53PoyihuV1ywv7dgHxen0Rw7ny5YN/h+DQ3FB7gwRGVLFnYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3CyivkrEWhPQYEm1M9MzXwI6mL86kQ3ibsaBaCw+63E=;
	b=Tl3mlDY/RXdUN7Z902bLcPk4pmwoiDYHVV4ePE7/cl41lT6uUJbyKBJ4moNwBrCzZjFg
	 bmd1ibGbanaWN0QovWebvp7VMrVT44VXgz7j1Mcsr/tECzYz8rYF4jzw95BiES2JD2Ur+
	 xX4ww93go3V5d7nZruKvFEg9tCFhBtT2jQJ2D8dWzWBzrurhfBHzZSKdpKyOGpqB7CS00
	 cOXTJg+whR9vVWDayr5Tiwx4W+FgnK5xd6a4bNFeqA4aZ9RcTlPt/spgDPxUch/ynird0
	 F2I/cbaarjqd3jGnx2zTRQNh41UsRuUqrIO6c3jrK8NS1u/Rt20jzoCxPdg/3oPagjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ki5floDo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E3A606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E3A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ki5floDo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so2004699eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797515281; x=1798120081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CyivkrEWhPQYEm1M9MzXwI6mL86kQ3ibsaBaCw+63E=;
        b=ki5floDoLoRYBnlmvuTJn1yutX2Cc3tU1UfzU6BAw8YKrgqcR9IhbkaOQdqoBsPZ/9
         9Po7JSInp+VrOndflLyRP+EskI5sNCqLKrSMNZBbdKtNu3/V0k2rdJkfRA4Gz/t+mwXg
         Xkly74rmfUXNbfd+GUWksJy1s0M49ZuKL8aLkc3IG4xwDdnUnojEvBOWVp/OfLi9kRfZ
         l97l8QH/KFTMT/NTvzGNE4cGzWd52uZWgMY3v7KcxVmx1SOcPuXQyHyi2mCRU42mF7Jw
         R2DuC6nwxRREdoOCFlKaWN6uUBx/SphqOVrEnti7EjK8H5ASZ9ROl09GjfG6/FpjacIe
         kz5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515281; x=1798120081;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CyivkrEWhPQYEm1M9MzXwI6mL86kQ3ibsaBaCw+63E=;
        b=ajZVXFDtHR1lsBgnIeqcdQg42z6BYAazaMf+7EERTBsAX5Xf8F7CkohjgBnyY9pkcy
         dnAXealK2F6E+qheg1dcAKKaF7UPwF5JkkmVMlj3H9JhFvU1TmVg/SZ7ZPRqBCRPa/2t
         mknkLq/T/niZ0geRuRdU/TE4OjK1C1P9cxnsTRClzPysi1fzN+UfiU3rLOmnGmUeZK++
         sm1Ylkv6jlSE5zCoopBP8exOhLxOfS7/ICOSoUXhDhgiMRiPMywaNPWTPDUvAlUWmnXl
         fGnO5j02sxJ5iA5MzMEvtW2SBz9+t1RcbkW0TqEj8m2TdJl8/wp0M88AnLrFYzLbKoJ4
         /HqQ==
X-Forwarded-Encrypted: i=1; AL+hErHLaeWWi+qbZiDGYKCAoN86zE9MX2kN5dTfOymsmlk0JEF9SfCog4gFOb/9lFGrurgChvPmobdJ3qQWVZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyq6jg5dv5YNqmADwVvqAjjDRkvv/mZ8eRAko9WiLQkulbP62p
	5e9k1oTHEYDRKdfTywc6kDJ+D6jzh4NW26d0mrxL0bt/uLctzeW3kdfl2sjOYu/o0MI=
X-Gm-Gg: AZFdTZeux4mNxdInCfntyqWLOYvoBPmByVqJwYJ9/aHkZN8dw1X6/UPo2DQYRCjRJxz
	VpPPNwbmdj0FYefESlydGu2sUoMYagdbKuaYT+Mk9DP61V1Y2Vv/9iErAyB1LZMtvyaDBq6nB3t
	/jW5GO0myFRH2ELP/cH0zrQNy9nolR2Rj23fwAhrGXaQJ/voRh58AK5aAJvE7Yo3rOXLnwTEP3V
	bmjsGLgNY49pr1FLRVA8z8d9/O8NBV4fIBD10IQqZ6CrFnXlZyXZWGLDG4qtmhXTJd5dMdkcw7a
	FEPrns4oYJfBgn1CJDI5lulQu5bKfyh7aKO0QIviAvECMBz/sPRDVlm/D7rvw5YqM8XcBSfsz8U
	PBY/kSUJot2UysJccEYI55HojtOyrxuh0BhWqo5gIpfkzQUKSfaE1XYDrb1vjimMEXUHumcPNEC
	jauPK8BYinqDguleOQxyU/9mWYJD5zmyFyE5OGFo+5ZTOZpkhalAAqhzAsvDsraTLvH1b+0fNh1
	amndokQgazcvANVYTj3z69RSoMZBXPefgvE2kBijHcr+8paS0wopybeqUV60YfNYoL+4Me1LEn2
	JAG4J4F+zQUuAINInPm6XF1L1CDiUWNwirF4W3qEvA8JCE98aCyoAhtFFMp8ukkP/4BV9tJPZrB
	2ICe617drSbYgCdLhNmm6HyenEX0yX3WIZAR0EEHxN03Us5O05ZvPnNhQZ5/qlAGP9BgD1g==
X-Received: by 2002:a05:7300:f690:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38a721e81afmr2183020eec.2.1797515281233;
        Thu, 17 Dec 2026 05:48:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm12218991eec.21.2026.12.17.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:48:00 -0800 (PST)
Message-ID: <986cb7ea-3e7b-4a8a-a4b1-7191b5320bef@kernel.dk>
Date: Thu, 17 Dec 2026 06:47:59 -0700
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
Subject: Re: [PATCH 2/2] io_uring/napi: add IRQ suspension support
To: Martin Karsten <mkarsten@uwaterloo.ca>
Cc: alireza.salamat@uwaterloo.ca, joe@dama.to, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216230003.65545-1-mkarsten@uwaterloo.ca>
 <20261216230003.65545-3-mkarsten@uwaterloo.ca>
 <3451a250-fa00-46e6-b7d7-0de75172c93e@kernel.dk>
 <ac9dfed3-62e0-4b17-904a-63cbb8aafb0c@uwaterloo.ca>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ac9dfed3-62e0-4b17-904a-63cbb8aafb0c@uwaterloo.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 6:38 AM, Martin Karsten wrote:
> On 2026-12-16 19:44, Jens Axboe wrote:
>> What follows below is an LLM review of the patch.
> 
> Thanks for the review!
> 
>> 1) Can this keep a NAPI instance suspended forever? (reproduced)
> 
> Yes, I agree this is a problem. We're currently testing with the
> suggested fix and this looks good. Once we confirm, we can post v2.
> 
> Two quick questions - sorry, they might be documented somewhere, but I
> couldn't find it:
> 
> - Is there a 48-hour reposting rule similar to the netdev list?

Nope, you can re-post it now, we don't need 1-2d before a repost. I only
tell people to throttle if they insta-post a new patch right after a
single review, eg v2 goes out 30 min after v1. Don't do that, but you're
already way beyond that.

> - Should we credit the AI contribution and how?

Not necessary to credit a clanker.

>> This isn't a bug, but this returns true whether or not any NAPI has
>> irq_suspend_timeout set, so every sleeping wait on a prefer_busy_poll
>> ring now goes around the wait loop twice (re-arm, task_work, check_cq)
>> and walks the list with a napi_by_id() per entry, also for existing
>> users that have nothing to resume. Could it be skipped when nothing
>> was suspended, e.g. by remembering in the ctx that a suspend was done?
>> Not measured.
> 
> Correct observation, however I don't think this can be fixed without
> changing the napi_{suspend,resume}_irqs routines in net/core/dev.c to
> return whether suspend/resume has actually happened. In a later patch
> to netdev, we want to introduce rcu wrappers for these functions
> anyway, so we could propose the change at that time?

Can be done whenever afterwards, yep.

-- 
Jens Axboe
