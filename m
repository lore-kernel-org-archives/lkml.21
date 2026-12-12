Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110188;
	b=wP4m73684nGtFGVUWhISwAfGNXtVdFUSGbYOQKZNe0YcuPUHtNc2GGvDTMlKN5Ndm/mb
	 nizdOmbppzV2gFyt99/ubLigafUB5DFm8b9hV1WLQSgQTCekVg9OYcei/LmOQBVaigcdZ
	 U8nXRDU4nDZkTvVXyJP6J1KjnLGMcGEH2KunusznmjQeeAXH049bRtcx7m3oARuoUezCL
	 YiRTUQub2guxsFTwWGoYkY8r9QpqP+LgINj8fxqMu7PzEijCYcEFOYdzxRM5yRr3441jX
	 Thdkl7zhWxk1mNaudkx2Rz5Omt+COvfFJnhcqNwvRNWuSkjlVXCxBj+nb2Aom0SD6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
	b=AUj4gzRUs9w7ghV5y6GdyxoRblCphgJHiy8XFzKhf3GzYN5KN5rCgig61NBtBEvZ+2Mt
	 xyUPmZQLXSEjnSR54erXnP3+2ciXO3IbUOoayVq93knx2X5pqb8XEWToNQMlVIlKgvxnB
	 rXHW5GQnSOHSi+htknFtQpTqPYahKYywxM4oZhERA8yFTu9PxmG5FmZwJyHNJTPA/rJWi
	 8RpeCXLsWrHrmDbjFPhX3+PTYYpupzI1mgLULYBMdFnUwAEavTfYD6n7O99GLIzzitQC3
	 e7wtLcc8vcdEZj5kofmQiX14Bj58vwaWM/OCBLFqL8LfTciDnAhQtJZY4olSREqqFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gfADSAtw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2489606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2489606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gfADSAtw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso2200047eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797110187; x=1797714987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
        b=gfADSAtwkXxOKvthtqQFmBRBYROxE1lLUa5AutgKGawf8p6GInHOOGj3RAgnrooGHc
         QRJ2XYhlNz0yWoGeI7d0Lh+dJW+WHmqpLA3uwRyIfDHCikteSTWK1q6ao9c44j3X7jiP
         y5utrdt5Uj260T+2AC0Yp956F+AveAjCgAjJWYoBH+Lr6gL0MQiXCM0VskCHZsWXQIAm
         xp2ME+9zuGgkUQlsQ2K3zfRjEfRCi7EE/xC3aB+XYQByXSlPrMI51BbIEyanL2GcTkTc
         iHca5y6Bw4bQvuJNnqZULoS+UtzX0CwzQx9sV1u4rBrwwwvYnCfYbuXKK+WoIarOkrgg
         sU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110187; x=1797714987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
        b=OJVDWVZZQPLC7ZNpDBP6BNEHNMKFp0KISdibtHVNG7H8Cu2ELvxOvoHD2MxizsZZKK
         2drxu/JuqS0q6zVXrMGaeHCJKKRo84flWHsl25epWRM/GrBRJwgCPR2nIo6sg3eZXwrC
         tpZa+6eHglt+8hTE7owmgSxAHUqljABbGGKLI08F9mH6bK8X6aGTVYnecECI5hb3IwmZ
         wpmJ2q8pSWpmi//8S/Ao4ObflMSVcT+09Swrj+lnR88OC4yTpSf7oqnZ+1Xdli+nw/M7
         cDsNmHL3s+dbDOFnKs3U4vi94EzVgJULM/XrTW5vyzQjQjZdGyQHhazx8CzLpFbS10MT
         oXlQ==
X-Forwarded-Encrypted: i=1; AL+hErHamQXMHJ/aDwCOSgW7INb5ZPABQKVRcGk9zH00+SEWSHcaqsGt3qfNUY/kmzPp58+qBE2KUtixcaGkhUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiYCSqJxEk4Q+6JIeB3JyuhnE64I/CiFpX9FWw6kZ3QPaZuWrR
	cJi5qvXoUVn5GOaPlSOc1g9JOg6PfdDD0NABhNK9cs84yFl+jWOgZX7UQMJ8Oj4Vrdw=
X-Gm-Gg: AZFdTZd7UuzbOX7ZViJN/B0P6aXrdYuB2kOLeBz0r/DHAw66hQYZ8gID6pe5BKRyd/M
	PEB7YRFKLrTv7/+sUvCN1ZgU5U56CVvAw7Y1IzR2DExSectR0C8UAWPbM53nEBM5c9/U5ygbJVN
	IzWASqT1k1YTM6gg4UulxxWIUvZIPTlV7idGO2HufmIrA52Ts6uCorc5WGMpaUojLWXySibWM0v
	a6ziqxVH1zdGcPKif+u2wPoRkhuz4K4DQdhD2cOI/XnoQYCaHdYSg4WWZGq3ylzki1K34reVI7S
	2FqHPYsczMjeNm1Kcv7b+ak/UUNsIFvcWNGVnIqG/UPXeLwZd8N0Wat+x+9Wnioeuq7HhNNtuBt
	QoqP86PKYh9lpw/3Na9yKpVkbqCl5clB3TNXznHcNU4xcUfrV5lGNCqwt+eJzzicy5mRb4O6HKE
	+8BRTcuLBs18/CJWam9tDahLOlMotxhdZwERmKMcj7uoaFF1IeelmZWhjBZhDLSh2jZ8X8GTZFM
	8ICHErwtE9xmMfRcTPZ4mmxfPXLCrOgEPkkDSsPQOk/IRIbLf05AiRicPF3e5THZsH4V6sqUBQf
	VvfDy9RkPYua2SJAGxHzRj6swvBMMc3p8CKW4fqONTHnniFDu8d09RIYq+YSTHINOJOeXAPUNC7
	kNyp2fFSvvzKAKnThjBgcq5EKUGplJdOrHJxarLrZf0BGa/Fw
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr1916264eec.16.1797110186929;
        Sat, 12 Dec 2026 13:16:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm10473241eec.12.2026.12.12.13.16.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:16:26 -0800 (PST)
Message-ID: <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
Date: Sat, 12 Dec 2026 14:16:25 -0700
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
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring
 teardown
To: pavee.zheng@gmail.com, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 8:04 AM, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
> a use-after-free on ctx->uring_lock during mutex_unlock().
> 
> A mutex must stay allocated until mutex_unlock() has returned.
> bpf_io_unreg() holds no reference on the ring and relies on
> io_unregister_bpf_ops() to serialize against teardown, unlocking
> ctx->uring_lock while still holding io_bpf_ctrl_mutex.  However,
> io_unregister_bpf_ops() first takes ctx->uring_lock without
> io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL.  If
> io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
> holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
> clears lock->owner, observe the cleared ctx->bpf_ops, skip
> io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
> acquires lock->wait_lock:
> 
>     bpf_io_unreg()                    io_ring_ctx_free()
>     ==============                    ==================
>     mutex_lock(io_bpf_ctrl_mutex)
>     mutex_lock(ctx->uring_lock)
>     io_eject_bpf(ctx)
>                                       io_unregister_bpf_ops(ctx)
>                                         mutex_lock(ctx->uring_lock)
>                                           lock wait_lock
>                                           set MUTEX_FLAG_WAITERS
>     mutex_unlock(ctx->uring_lock)
>       clear owner
>                                           __mutex_trylock() succeeds
>                                           unlock wait_lock
>                                         ctx->bpf_ops is NULL -> return
>                                       ...
>                                       kfree(ctx)
>       lock wait_lock  <-- UAF

I don't like this patch very much, how about something like the below
instead?


diff --git i/io_uring/bpf-ops.c w/io_uring/bpf-ops.c
index 419a515a3a0d..81be4fee3b6d 100644
--- i/io_uring/bpf-ops.c
+++ w/io_uring/bpf-ops.c
@@ -197,7 +197,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
 
 	ops->priv = ctx;
 	ops->link = link;
-	ctx->bpf_ops = ops;
+	WRITE_ONCE(ctx->bpf_ops, ops);
 	ctx->loop_step = ops->loop_step;
 	return 0;
 }
@@ -227,15 +227,19 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 {
 	struct io_uring_bpf_ops *ops = ctx->bpf_ops;
 
+	lockdep_assert_held(&io_bpf_ctrl_mutex);
+
 	if (WARN_ON_ONCE(!ops))
 		return;
 	if (WARN_ON_ONCE(ops->priv != ctx))
 		return;
 
+	scoped_guard(mutex, &ctx->uring_lock)
+		ctx->loop_step = NULL;
+
 	ops->priv = NULL;
 	ops->link = NULL;
-	ctx->bpf_ops = NULL;
-	ctx->loop_step = NULL;
+	WRITE_ONCE(ctx->bpf_ops, NULL);
 }
 
 static void bpf_io_unreg(void *kdata, struct bpf_link *link)
@@ -248,7 +252,6 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 		return;
 	ctx = ops->priv;
 	if (ctx) {
-		guard(mutex)(&ctx->uring_lock);
 		if (WARN_ON_ONCE(ctx->bpf_ops != ops))
 			return;
 
@@ -259,17 +262,14 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 {
 	/*
-	 * ->bpf_ops is write protected by io_bpf_ctrl_mutex and uring_lock,
-	 * and read protected by either. Try to avoid taking the global lock
-	 * for rings that never had any bpf installed.
+	 * Avoid taking the global lock for rings that have no bpf installed.
+	 * If ->bpf_ops is clear, then it was either never set, or
+	 * bpf_io_unreg() is done with the ring, see io_eject_bpf().
 	 */
-	scoped_guard(mutex, &ctx->uring_lock) {
-		if (!ctx->bpf_ops)
-			return;
-	}
+	if (!READ_ONCE(ctx->bpf_ops))
+		return;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
-	guard(mutex)(&ctx->uring_lock);
 	if (ctx->bpf_ops)
 		io_eject_bpf(ctx);
 }

-- 
Jens Axboe
