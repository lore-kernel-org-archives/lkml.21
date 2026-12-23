Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051486;
	b=cgG+34t8DFC+JC/IQO1lOb4QBmngHfQRg+Vj7+S0Erw+XFgBhI0DD+ETL8WgMsbT4FYS
	 qFcVfW5o9Bgw9DkKFYGXLCw9yT9qs7Hlgh6TQXTKvzJpmXl8s/RICSjPL1x5boyDY9FKA
	 pX/aLtTuInIWXMMAhUAv8bzRZH8xbR1Tu0z+ewyFkv9tuolBZpN8t6y3WeXdM+MbAsRIv
	 pgOXJJTxaOZbgWriUJDcdFwmkNrzwpoD5o57oPEAgs6xuRdSDHVyiJN3Gd71YSfGOIsys
	 6axcbwwQhTz4O5425ROHMNxnTfjU7/UzdQ9IdCNTcX1KUJ4KydPoTxzPMtuajso8glA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
	b=AKBYmQOoiYWRHoucHqlfJQ3uQmsdTHfmmgSXt/ZTjgh5hK/Y2Eh4UUcr1arfu+7geOSz
	 +uMp3lzskDBVKnbvqWuX3tDQB7q9k+YI4MIpArpthWR7WAR6sSQSZAhrEfro/LAU/Jk8X
	 iJR6UdvbExoRAj2sed+bJM5z/QbDjxqa9GeEfuEpYO+DlbylpaMHTdcZZzF1wJvNo74yv
	 GirkEdeEALIlpXIUYNeZLZe5GNWy4/N39k9rj9U23+MBSq5PZo/fJKnvTahkt/FMuJ7HI
	 zoPC4uLJeLPeznnunFEDUUU+PQePwKmENVuipkx4ysk9dZ0C0BzdHIsgK0uCHP+qMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UVas2gLj;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B42606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B42606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UVas2gLj
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so2946450eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051485; x=1798656285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=UVas2gLjHl9Rbeiq6M4vbjjuEXkopO9fxgZx1CSsxABCLNswyHlkaAAhCk9JNxHg6D
         Wdh91miGeEdoXI8UgxbCoKaDaLnLB7REBN1Np3tJQua4SlVSKGcF3j5avQwgFNrCbIPZ
         6Yvqqxxv20N++qIH94Z2LW/evCtsl4pj3isGQizLYQdhulQB327UvkVvBYYJDSCc4bP6
         JDNG5gBUIYx2PlMEZ2pYP7ftb1Uc6QfRGDksFWFysCcQz8X+S/zl3+W19gVeTPQUnl1C
         W1xhAoXlE8len+UsEWb5jUkdKoE35vdptNRxkMeBnikevdur7iAKv2oT/PmHyl0BBX0h
         /mrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051485; x=1798656285;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=CxMZ0Fo8VMxl3TfRn5XHo3jwerljXuC+Gl0g7YTlUjumlqdi/7huDvT6MNYz561wU0
         zQfcYQbYaySNgdrGTntEKhIIE+2QwzHnPABD6REXiPSkmLx84Q84tIzzGJAbZ9fJ6YLT
         H8R4tEnb0syZlL1T2pf3wZ8FiByil1dNhIn3M6xnD1JPIV9aNeL5xcieQSvJwvGRqKmi
         53FuDR9373K0gsnGKXw/7pEzPf+53EvsDBsAh7phXKNGKe8VG6nye3Lvy8hmwa7EoG0L
         QPG0GaeGH3XPZ2uc7GTiGr8lpLiv3Hj04P6c3BMJ7yXwex+Ftx3KPf/Jt2SQ4YUV4gyG
         Md1Q==
X-Forwarded-Encrypted: i=1; AL+hErHMvD8ZMMKfVs/atIo/UhP4rLCvRdRV8pnIQ9Dme/ZVKDUbyLx/6Skdv9ayex/GemcqOk3RWIomeALvlFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG38ZTnx5kCDWwlaEgvaVsC1c5oWAnjG2B+MgdUQikpYm67p8cg
	E5/j268rhTKHBJTMzY0S0QTvbFHDTMJG+GFNoksndG6ZWzyij9tL2WcKscclfrOzX6E=
X-Gm-Gg: AZFdTZcE0n4mQ+xrtl44kPOSDVXXVpIDih6CqDyKVVy+z9jNggeJF2yBTlpHViZws7Z
	GPSD+p0YBF4N9Pz72o/LpB6f0B9x+DQTPydXR9aXCQ3F1w2Oc7x0QujLABD+Fj2EZaHSIASsmzc
	oENURkw9Xu4in6WIipWuOq+OtVbXhGGeKfFL/nqIPfqf02waiurVcjAgO5Z4aiPkMkPcrcdu/th
	OPPTVkba0/l5GxEGPuEVP+wuyKnRJMwKmIvI/z3ErcZw4ZbsWZaSPu7OofEbCt5tD83J7O4/7d/
	KImLRa3aDb576SQi9fYXlfJ6Pk63LOZSJ6YQaxMa72MJoPyxysH/EXqpxBJAXYOLP4IjVWtsxWH
	a5vX6g0gOYHjIJPfRvokX8dIUSVedU6p+HLcnlKP1boeIQ5sDbvz/+YANThOe3YH+mgZveRw2t3
	ZOJdBzs/7zBD3QOnIFqOINhOKYFQI6pwB+eXPnr40r0IqJq8U91QxE71xs32L6abBjTnXX7HF7a
	dxk17rV6JAVJhi0yyH6Wa3G+grOlbgzOwV++g54K9ZTfR3TphLCg+vDNEKg0G9gm2hrBgnbXEoT
	v6GmgZR8B6PuL3sp9LbzyW3z/my8jmZSXMG8YvXXY9qeUICM07Bh7jo8SuGhZ3sLJoSv3WVGHBx
	OVkOYwjJ5e+s/dsx2Lv8TrF9jYdBtyPhH/ITElGOGt9LXMIk35oIitPs8Oul6Wb3JSh234dC0
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr8746528eec.7.1798051484771;
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm18299837eec.3.2026.12.23.10.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Message-ID: <7d3e0b20-f455-4f3b-af16-6d11f85ffcbf@kernel.dk>
Date: Wed, 23 Dec 2026 11:44:43 -0700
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
Subject: Re: [PATCH] io_uring: defer request file release in completion flush
From: Jens Axboe <axboe@kernel.dk>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
 <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Language: en-US
In-Reply-To: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 11:43 AM, Jens Axboe wrote:
> On 12/23/26 10:02 AM, Ruofan Zhu wrote:
>> __io_submit_flush_completions() holds ctx->uring_lock and calls
>> io_req_put_file(req, true), which can invoke __fput_sync() and block in
>> a file's ->release while still holding uring_lock.  For FUSE with
>> writeback cache, fuse_release() waits for writeback and the FUSE daemon
>> needs uring_lock to process the ring, creating an ABBA deadlock.
>>
>> Use deferred fput in the completion flush loop so ->release runs after
>> uring_lock is dropped.  Task work still runs before returning to
>> userspace.
>>
>> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
>> ---
>>  io_uring/io_uring.c | 12 ++++++++----
>>  1 file changed, 8 insertions(+), 4 deletions(-)
>>
>> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
>> index e04c869..43e2353 100644
>> --- a/io_uring/io_uring.c
>> +++ b/io_uring/io_uring.c
>> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>>  	bool drain_done = false;
>>  
>>  	/*
>> -	 * Drop the files before the CQEs are posted, so they're released by
>> -	 * the time the completions are visible. Not for requests that are
>> -	 * requeued or still referenced, those aren't freed below.
>> +	 * Drop the request file references before posting CQEs, but use
>> +	 * deferred fput here: this runs with uring_lock held and a
>> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
>> +	 * writeback) while the FUSE daemon needs uring_lock to make
>> +	 * progress.  fput() task work runs before returning to userspace.
>> +	 * Not for requests that are requeued or still referenced, those
>> +	 * aren't freed below.
>>  	 */
>>  	__wq_list_for_each(node, &state->compl_reqs) {
>>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>>  					    comp_list);
>>  
>>  		if (!io_req_shared(req))
>> -			io_req_put_file(req, true);
>> +			io_req_put_file(req, false);
>>  	}
>>  
>>  	__io_cq_lock(ctx);
> 
> As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
> also doesn't apply to any current tree, fwiw. I think the best way to
> make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
> potentially mirrored in ->int_flags.
> 
> And please generate this against for-7.5/io_uring.

Forgot, and you can't have your email From be a different identity than
your Signed-off-by line. Either have them be consistent, or add a From:
line as the first thing in your patch that is the same as the SOB line.

-- 
Jens Axboe
