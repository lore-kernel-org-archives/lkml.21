Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051399;
	b=UHj8a7hoEUroBEookqtu/T681ziYqCBVqUM6rO2tuzZS5QyMfLaANVBNEHhNDlZ+nDRj
	 iagm2hGf6m+76Mv7hC0oQqsJ7Mbpg4bCJbjvrmAFLP+KVrE3Q/oR9GUcCtU3Nl1OvRVi2
	 S8AGmzsvnKwRR4rEK1/np2kvK6F0bB6DN/hEI/g3vIYYQW+2b/96UDgp2aBllSuXNyj2t
	 TQ331QzcBq3zL6LDMqsTPkjdNyKTqTPLi+ygXnRQYOZeTWS4AZz5lVsKjADaxcLM+DNka
	 jn1oFRk/0DG+e9eJr+YV8OSOI7uKSI/2RQgTAfOkgfUvGxIJal2/t5OhSZGCzkDgNIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
	b=Z/zgoN0bHbNzeWun0enMJJTNL2pvB43d4ayt9YVdqi2gn415TswSutjcxmz1DDYLUFJX
	 znNAeRgjxjOP82tTlgckhfRQsdCf6uGk1RqWb4/Y4uRdKztqV29aBCS8qlljD/g1A4EVr
	 6x2SMHKa/0RfUvy/DOIv4loQSPjVJ1+66vbFrq7na5SiRLtuzifUzBmsmX1SqlGy1c3LE
	 ykJ2XsHvEw6nvSEe6t6aIu/l/Ab/By8bhAMfRYQooapWFIySdTcITzxs9ZiFoYixNKDAf
	 fcl4D/YamjheUgPE6TbAkyewo5Xxl2A5M3sXrO3qYU2m+5Qt2vIrJbtlkNFkblPwJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zpMd7geo;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8E4606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8E4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zpMd7geo
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso3742899c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051397; x=1798656197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=zpMd7georupY8h112EvELTwhOh+tNOHYE2CatIZEbiItVWkGzDHblC2381+Lo1bdiw
         SBaAaY7ZvB+z8Z9qo618znYF0SBfkvUpOGzlvA7f4tgwZ8xv+Mw3DThTCQut8/3O5cxv
         vB+CersUcY/oi3Hl6PZzEJ7I4R0XKuwa3tlJKRJIWxVHBbMFcGdVl4itSSSN5r8BPqBJ
         RQaOv5FtyVwgWqTIoXpDxw3eb2yg52rGlXykckknJ8L+JPnOxwB96fYeofL20KWInO85
         KHlImYDWB+Lsr3nV61K+wwfqihDFnZZAByc7mm1U4/CKhcHR/OJFp6R9C4cBbeYdjOmy
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051397; x=1798656197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=wJSWBez8QEw8gYDpqCZKvqgmyMVSZFH+9cxqz8+Kcbci3FEUqNpiHmmXdf+LhveIZy
         7wW2ftqGQeRkXOHSe1+bDsvYh8XY6tS+nmXDwGi3/EkJ2pHGWqgcmRzRJm1aleP4eVCf
         AadIhDxIr08di/2LgWrcrt1OqugYnp9EmVIE7qBHF5nJrUhPtUpDRT4lEHoMa5mLqdOX
         5vkquPO/bqwXvoif1ymKjBb5PyfMG028nsDEfLMIgj5HkFxQfImjuxuYEyYYld9e30FB
         jy4xYPPGRTqaZ9ybnDjwQgu8mXhiGzzMn/Hku2FPgGDk/LeZwcEuyQsh9cwNm5/Xi2hN
         o4hA==
X-Forwarded-Encrypted: i=1; AL+hErEkTmWgg1Z/YJKhao5Hxx68d/VYLxbtK0IffPnPB/BOBTucDj9JQmpw9GYJZ2E0GcQ3lYC2UWblQPYnLpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAyPYNC4Qc3nk1ut6tvzBTXumgNa20oQ+/E93+PKTJl6aAdqwt
	zHte54R4E/kbp75QaK9TRItyD5Go+f174lThSTvOBzAlfQG+l42HRsnidLt+krE6XSk=
X-Gm-Gg: AZFdTZcpvNSBUJZA/J5P9fvlsCdxHcg5DRgm1/uthEVqub4Ar6Oep+1vesl1z92VZ9v
	JfRCsAH4VS/MpZEMdcwnHcgR46WPUPE3aBiqR/W9ZQtwCqRm2vDm2Tb42WVcBKK9c7lfYsJo/Rr
	k97yIn5pX90wFYUsyf58AP1VfZySFCvc4e+38hcxz9k9XgcPKr5NF1StlpqhP3cf4ZFj9GIVxjH
	OZUIMCX3bkwQdjip7M/g4KXMuZwF0+UbrBSDh4XTQX01o9B0HOtAzDpxelZgA60aOvsWihvhPx4
	bgiSKSSjpk4AoViqx/1vqzkob4KzPjl99avnh3SAxoTUDT7jS3yIGEDeP6Jh0muil8rfa1SIByW
	8iR8QfAD7yEZuB5VStdoNR8MykpiUr2bYlauCVfOI0Mr/DUm5Ncrgzn2hmuCl+uiY+LbZBTxs3V
	ttXKrkUE5SZSeICrTV5TREqKkHUCZNfybEDRn8lL4Vy2P/Gc7DT9PnqWUzqVelUhfqVhLMt98LF
	hkzvyYD/0s1JWlir7bfc5kzR2Z1Cd1ls4m4s6uMKjW6piUfAH0kxRr865vhjhoStc3U67gB2c1i
	/oHABdaSbEL2g4c0f6dtKSZ9KLLj7Ju3zPNvo8D4J/n1moUtY9tf7Q6M98O9Jx8WxpGtKRvevDC
	4p2OhwV8hPOA6+dFDesHWyBghqRL3PWPuqYy1fsOTuTz2fUB5y/xkQN0cOJZJwAMK5VVbWIOe
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr5995969c88.16.1798051397356;
        Wed, 23 Dec 2026 10:43:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm32813336c88.4.2026.12.23.10.43.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:43:16 -0800 (PST)
Message-ID: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Date: Wed, 23 Dec 2026 11:43:15 -0700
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
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 10:02 AM, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Use deferred fput in the completion flush loop so ->release runs after
> uring_lock is dropped.  Task work still runs before returning to
> userspace.
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>  io_uring/io_uring.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c869..43e2353 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  	bool drain_done = false;
>  
>  	/*
> -	 * Drop the files before the CQEs are posted, so they're released by
> -	 * the time the completions are visible. Not for requests that are
> -	 * requeued or still referenced, those aren't freed below.
> +	 * Drop the request file references before posting CQEs, but use
> +	 * deferred fput here: this runs with uring_lock held and a
> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
> +	 * writeback) while the FUSE daemon needs uring_lock to make
> +	 * progress.  fput() task work runs before returning to userspace.
> +	 * Not for requests that are requeued or still referenced, those
> +	 * aren't freed below.
>  	 */
>  	__wq_list_for_each(node, &state->compl_reqs) {
>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>  					    comp_list);
>  
>  		if (!io_req_shared(req))
> -			io_req_put_file(req, true);
> +			io_req_put_file(req, false);
>  	}
>  
>  	__io_cq_lock(ctx);

As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
also doesn't apply to any current tree, fwiw. I think the best way to
make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
potentially mirrored in ->int_flags.

And please generate this against for-7.5/io_uring.

-- 
Jens Axboe
