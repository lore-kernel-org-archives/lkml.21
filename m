Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301631;
	b=Ji1HE0NyD7eO7mTSQ/jrwsFjAGS7DS+PHiAQKPTgdgkkIwDqYNufy/ocloMgMO/e9bvm
	 Z3LceevqVyyQteD+4yzKPHvXA62T1waJEOLUXojyoIJ5mQZSWfhrPHXN6c+LYr6lvPWx4
	 ul+WKooRItoy9OSniN8idQcBXytq4z1JMKdcJff7ohylma86C+Kay/BxXLd2R8eSvEeqB
	 WVbuHU6r53OnzWFAf2P8OWDAaJ6vFE/jQ5JyqREHtvHa07m6iYSjDVqohJo3no3VGiwa0
	 JcpmrChmoKd1qtDH+2zj1Q0d66va9YGGhKkI6657GbA9Qy9G1fExxY8obhzieokmS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dEp6wez0e1ifmZBSA+pFyCDHwVATblIBPfoJJUS9B20=;
	b=TzFsYs5Bqk98FkwPPakZKCM6uiYEd9zIO2cWbozKDfdUKxAOr+9Fv2XIeF7K27ZPUaei
	 STXolwBFyJsY/nk22L0iWJ19hJvzW0Wp2+/bVyJH4KjMJwUMPUbCZhiPV3C5KBvUWzyDN
	 qKsC6S8KDFdEfjWFxiNvIL43h2iOJRwOuWqdTsNyy/gl8pUiBoTzoReFB7A3akDG80tRo
	 xm+zM+6bhDjDoryBWyEx49KH+CPx5tXXbkoD8+FsuUlLHipVyzE5igAs5kAAhKJT+foT5
	 1ObnlmmlsI0uB93ObOO2Vcq+F/QPN+8++dwQdUrv0fOcn1xBCsTwrI67ecDf+RjTnaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XOQAkaSq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048C7606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XOQAkaSq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38abd922fc3so6305106eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798301629; x=1798906429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEp6wez0e1ifmZBSA+pFyCDHwVATblIBPfoJJUS9B20=;
        b=XOQAkaSqqp0rBWdvg5BfVCJxC1V3AI+hIhXWAk9sqqHW/QEiHWCNC76fm53fWPKADd
         gVL8Vd0pYmoHxVeN82n5nzY30x+EGyILukuFeCD+ThhJGTHe8EJ9SgifE+mlR1DsHg3y
         0Sloo6teiQd+zYymafBUFRGB3VofmjnkEm7hL5DJk1TDJM+YPFeFOUEzUWahxqAhU85u
         z10lSy4UcmFmdlIXGLz+zpfTdm0HcQfuFFjfLCyqzFIvZ0jLunqSW9CUZk52ABZwatLQ
         ZFCUQoTF6huv+Tt1Xh4qJ+jjKrUCFA2NVOtaXaaJLWdRguLFufYpCGnN8Azuk1IGk4uz
         uxdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301629; x=1798906429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEp6wez0e1ifmZBSA+pFyCDHwVATblIBPfoJJUS9B20=;
        b=y31wVSfr9LN7/q3DUamG+tCbB1RQXPAA60SUEyY5/gPxQ2tls9D9wVczr3bLUavrsO
         Zie+12MBoGvrBN20ODdU8A4j2JwA8Xk4Lst67YVL/m/ajqsQXaTCpQjOfyi/lBow7zQa
         vCQaq2vBcG9dpU8qlO5Vsl1sK5fARN6p21213dbe3MaTUbbgdUX4YHfwXVEFcqSUYYTI
         eLkzeSvjlIare2I4cgmQQNlzhZ+lZwe+rXGnRsFXFMPb8umoyDa/afrOsTkDrIcFbMct
         yQ8hjkiCIo0WxSq1mKBoJnm9MXXWQYlbpAD57KHq15Md+vk/Etk35YMvNlb7w24eepf9
         OynA==
X-Forwarded-Encrypted: i=1; AL+hErGeOQCXNLrenJkue7aQ1fkisqIXTe3nd5i2acK67yRHMgrSgGX5LHT+FToe+vUG+fbDWDtvJtbvecHoTYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFpZN6NOo7JgBHg/Bws9EZARKC7OlPAFbsmGas73FTRCHohDSY
	JM0WVYdtd0S+GREB/rP9EvfzAstFT1ZD2SsuVA7Plm7WVS3XYgHEz6j/zTuW/LEIoTq3MgX4EEY
	FcdVF2qY=
X-Gm-Gg: AZFdTZecPU1jTvZ9AWMN7y0cltWMx581f8IgbOocLV/JR45BO3/o1XWTjGbaTLQ6iHu
	anvJ7PI3l7+6DPoj92KuQvMy8fGdwxvT04iyB6GfIGIEFsANQYghMCy7ZhaDBZJP/xMv//6j++V
	Hg/eUm4ckTeMxIuMX+WTaKSxXo7Ryp/d6xNaPe7KPMyol3JfXIJYq2Fg1zr1cuzRMTpnTtgBPwB
	J+xD96bNaSCjf1Nnhu48UcXaIu14exbc8T8kZZsjZxkzxm0K0PxCdBveQr2uvHtRDElSLi6bmW1
	6uoDQju5qg+1Ve0ru3jTjqEpSq46oY9jJ3SqegVX94C/935R6EvuVMDUi0ubQxYPquLG6rMOV6+
	LGjAYArwvDlodhzWxLdJw40K/yAY1BKicqoIYIg3VgNptdpjxPGatdmBLeQe0UqbmatDp9NEi9P
	D7zd7+TRb8uYI/QuYKd3ZB/b6TGzRA62ORBAVERvSMz7PXRmqOgh8xjsj9EpRAG7nqF+whA3y/+
	0Za2V8Msz2TwON6pFU4SgNf3OcpBx/HQ0Ml5Krg4oe/1hUBg1x3iFSekS8BCmDNpFNWOLlf4/+T
	bbov1zr1Plz1Ef1qH0uxV4+/FyJR1SImFsi3yFAPAgTwdGcHRS3sn5mGesWGef5t2/7CQPcf/ft
	XxERQnpC6vFAfGH3yQHIi9p3IQq70UzEbFjMMVv1tDtJp8McwjlUlkY12++pCmudfRbYUv21q
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr22236462eec.9.1798301629008;
        Sat, 26 Dec 2026 08:13:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm31787471eec.12.2026.12.26.08.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:13:48 -0800 (PST)
Message-ID: <abdcdc5e-af9e-49ea-9d2b-ea87d2a2e56d@kernel.dk>
Date: Sat, 26 Dec 2026 09:13:47 -0700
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
Subject: Re: [PATCH 0/2] io_uring/timeout: avoid redundant scans on timeout
 lists
To: Cao Kai <ck@hitmux.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261226130103.486775-1-ck@hitmux.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261226130103.486775-1-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 6:01 AM, Cao Kai wrote:
> This two-patch series removes two unnecessary O(N) list traversals under
> the IRQ-disabled ctx->timeout_lock in io_uring/timeout.c:
> 
>   1. io_timeout_update() currently locates the target request via
>      io_timeout_find() and then calls io_timeout_extract(), which runs
>      io_timeout_find() a second time while ctx->timeout_lock is held
>      continuously. Cancel the hrtimer directly on the located request
>      and reposition it with list_move_tail().
> 
>   2. Sequence timeouts and non-sequence/multishot timeouts currently
>      share ctx->timeout_list, forcing sequence insertion in io_timeout()
>      to walk backwards past all armed non-sequence entries. Split
>      non-sequence and multishot timeouts into ctx->timeout_noseq_list
>      while packing cq_last_tm_flush next to timeout_lock so the timeout
>      block stays 56 bytes within a single 64-byte cacheline and
>      sizeof(struct io_ring_ctx) remains unchanged at 1536 bytes.
> 
> Verified with custom timeout/update/multishot/exit tests, cross-CPU
> -EALREADY race tests, liburing timeout regression tests, and pinned
> KVM microbenchmarks showing ~44-50% latency reduction for patch 1 and
> eliminating the O(N) scan over armed non-sequence/multishot timers
> (~1.2-1.5 us flat up to N=4096) for patch 2.

Both of these look good - patch 1 is a recent thing, patch 2 goes back a
while. I'll toss some testing at these and get them properly annotated
with Fixes tags.

-- 
Jens Axboe
