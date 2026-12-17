Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525266;
	b=3gxf4koDETXIKIKQ/Lcv9EIDAbTXhNc+Ky2alc0b/wQ8e1Ntj+srMp7O+JhYXvQcx5YL
	 HfWipyy8cZCtX9SwF+wv4Lk0Bei4+Y56vCx80Z+DNmN1CR/FK7o79BGB3J0rZjm5PuoPG
	 XE/XR2F5k3Jdyn/cO1uB2feq+cFCn8ioHDgJSyvxFkVFSl5RY+z/H/4Fs6TntYE24cXol
	 EDaYgfsDzz8g273BmTwCJLkQAOzVpUPo92KP/4rbY7ymumJaypTgslR9Z0N30bF+A0LTc
	 6YaXnkAx0ZziJFydZnk/7yc6H5IdZRf2Ats1kRtJ+XR7QqWput7qvekQUGOiRQ3eodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c94OnZKHAr4z+iTt33BgHqNTkwNyr7YsrKcGEg3xzIs=;
	b=s0R+bG2tTVqLbJGDYman5wZf58QWKxaAzMIlbuTmOZtugADSkQa5M2Vz2CojxeWrKw4d
	 OAZVAWExIfZS6UYUuKer0qAjpGgd6lNsAMm3p0YvrwLj8zJdw9ZfWTAP4h6Qt1n6NlI0c
	 jv3gZJ/I74GGiYJOVWFhqOk450OS4EPzE4Zfd4GxitLAE9o9Ykv+KdpU68uE1oYq/H8jJ
	 tKChbAyrP1xhEjG9lrFEAunOS/ROoMBQsssl6KGQdV8VHsoWgMJJ5TDa4LQ3cu++Ri8Us
	 ZbgF5TIm267CcU+v/TURvnrHM9rneUHqgq+AsNGABQxC28YhyxbFcej97sL8b+z1w8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Ints/vVB";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C041C606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C041C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ints/vVB
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71d96a19c28so438770eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797525264; x=1798130064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c94OnZKHAr4z+iTt33BgHqNTkwNyr7YsrKcGEg3xzIs=;
        b=Ints/vVBblx14YAc8f/fpkwrZ07QPcOX4Jv0rdj4g3EzTvnFaFbgcTed+jgs/KZ7Kz
         YEks2lrHNkbnxbcTwxbWZrmjj+NBrNv5zK1KyCs3A8R0F2gOqEram+NATNKYx0qdIiti
         Eu3nLZeIQYwtTFhYBFvgx+qYO2U+uxtUtp+EBr/zCAizIyd4jxxbpNgKqt9doPegYg8R
         wSjaOKoQwNLKfTGFr34iHgVkztOOBqLaKmjIbac4Xq9rFgoGBScn+AbCnpgGIXExxNlK
         IcqKe5WUhYTg1v+kxJQcIddOzuiEcX5ob7knG0HfqIF3tBm/FlQ75E49DmaU7+M+dYeA
         r8Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525264; x=1798130064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c94OnZKHAr4z+iTt33BgHqNTkwNyr7YsrKcGEg3xzIs=;
        b=YZxfl0FsxXYzVvMOTtiLncO9k8ypNo6HojXKC/p4dnJabTF8uyLxwrPlD3e6lLOlwH
         Szel0Xbl6hIS1jbGr4bBhV03lvDNQOfMfK/ovKw2z3iEYRsBn3agqQ2+isX11BbdFpRM
         BNhPTFF5CuVg/l34iB6EsL+cY0bsgi7PzTuu8So21QYxCkpG/oO3HKTWbx56SZEq6gMa
         1r0WZe9/kmriHe3KH103FgZxjElk/rW0msNa1uomV5VKp52s8XN/AR44AZifqSd5jg/T
         mkcSwbcBjtFzr15dw9h36gEQSTgfI2i+CdJUhUqdI5dQ+KOr0Gkzigw9PcbPThHfmOlo
         1FZA==
X-Forwarded-Encrypted: i=1; AL+hErGu2iKjlceKRstERJ+7xaxz3wpSA7rfcQtwTNaEokulqlhLJL+hxncF2ElBfzjy5H+/CYN0YlrgrwH4YEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIxmUxrkLA/46XaMdlgPF2LlMbf7WF8eHTk9xlj3s9Gors1hIp
	KABONuSfXP3YKP8FKkB72CTKAq/h6SRUsgndZS0SiMaZTQwV+LrHYj0j/vbUfpj5zwM=
X-Gm-Gg: AZFdTZcM9dzroqsb2XsyMBqqwnRqjIthM/zbwKgS0qt0nQV+wzKDjT5d6m1wQlM72Lx
	tAIPz6Uzu5Tc7WI8VM8SytVfvfbaOd/HGBfVUO6sfRL8barmN8YpFVJcgcBviaIguF1omAKOWa3
	jEGBRpPDjfEr91Q0OcwddK9uTmUihkLkv1ZrnuM55PBgfEPBqU6FsdahZmt19+GZiTXspELeFkA
	dGq4/BDvl5w73H0wEBEthoOC2KaXJUx/5iACAIdRBmXJDgRZULIsnVJRbTyDErVvmuaiMW2XzMp
	TkHG2zhXROwPOJZv+uB6EOYSdmYH/Vz4u9wI0MD73R9CC7P2xyt7cE3loNOgosmIIpIE1a7R0AU
	6OaNwYa40VZhmelgCMwgApBU28NeSq4x78SP/t02jHbaQGm9cZimHURgv8gTbECTp7ycP9CnskO
	bMLpgehbuIggqmyXns3I7G8f6QmAGlWLdrpwZPpwAhE75ylTNrtR50gNBIJQbYCofWNctWI7MJp
	PZrv9ZQ/704iK1l5osJ0GLtyEG21FZsJsG3pYrDpA1/D19H5MtVzqADohSUTPAzrLT8OjGqim0L
	o+0RlomiuftYdjroLG6lrD0YCobwuMKKQhPbAlAAOl/wXTwSGKyKkhzad19JSkTku/eUR8OTAOn
	4X/pcLlPrmGWlk/mFqipqaP2zoXuaPM0ovPWdGUOBzx04hNQBWa4PCt+DpiLQemAnoQzd
X-Received: by 2002:a05:6820:206:b0:71b:bfbf:d457 with SMTP id 006d021491bc7-725d5324b1cmr1466400eaf.50.1797525264357;
        Thu, 17 Dec 2026 08:34:24 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d7951sm8465220eaf.10.2026.12.17.08.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:34:23 -0800 (PST)
Message-ID: <be9f55f6-78ef-491f-8c5f-933269fd7f3e@kernel.dk>
Date: Thu, 17 Dec 2026 09:34:22 -0700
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
Subject: Re: [PATCH 07/10] io_uring/cancel: cancel and wait for all requests
 on process exit
To: Josef Bacik <josef@bacik.io>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 juanlu@fastmail.com
References: <20260911154811.646705-1-axboe@kernel.dk>
 <20260911154811.646705-8-axboe@kernel.dk>
 <1797523181.64276328b089fe67@bacik.io>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <1797523181.64276328b089fe67@bacik.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 9:02 AM, Josef Bacik wrote:
> On Fri, Sep 11, 2026 at 09:45:31AM -0600, Jens Axboe wrote:
>> If the whole thread group is exiting, no thread is left to reap
>> completions or care about those requests. For this case, tear everything
>> down. This is basically what exec does today.
> 
> This loses data.  If a program queues direct writes to a file and

I'd disagree with that - you're by definition not watching the results
of the operation regardless. If you did, you'd get the CQEs and know if
it completed or not.

It is however a change of behavior which can always be problematic. But
queueing writes and then exiting and expecting anything sane to happen
is an interesting choice!

> exits without waiting for them, the ones that no worker has started
> yet get canceled now.  The same happens if it gets killed.  The test
> below queues 64 writes and exits.  On 7.3.9 all of them get to the
> disk, on mainline it's 0 or 1.

I'll take a look, we can pretty easily retain the old behavior of only
canceling unbounded work.

> The exit can also hang.  If a program serves a FUSE mount and reads
> from it with io_uring you can't kill it anymore, because the exit
> waits for a read that only the program could answer.  And if threads
> that share an IOPOLL ring exit with I/O running, the exit can miss the
> last completion.  I get that in 48 of 146 tries.

News at 11, FUSE can always cause that kind of thing.

-- 
Jens Axboe
