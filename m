Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047949;
	b=3GE9ISex5jWkTmHuwdRekutBwwzr5cUofAlTwwrIJE4iCXjCvlYJDnxBzgImhtc8wAiT
	 X3LQEUHELvqSWoJdTU44yOicXL5NU9y/UwtlDeCb8PRJEPScHdW2X8bKXMd8GHGfK/ASS
	 uaITbXDfvEqjNaXKQdfa2yT4Fx6Q+yjg3kvLL59OekRQSQTb9KBsHloX9xK1aFlOhZ+35
	 68tD5X5Yysp0ysk6qRVsIGabb04bOfcEJyU2bwVxe1BSiq3q5XT9LzGIHbg/N2G1u6GP3
	 cnuJV4Sbil8d27y8X0jHGoTfcy0DmOqVjBtxUmb5u65qvShJh2aLpU6I4Usn0fGu3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
	b=cGmrJSPUvYbM3Rz/OLxYaSV73RPZRBJstujULVqwiWdZOXJfwrQZ3SepD+f4WIEUunQE
	 Fvp/nz2tFVrDcz0AQY8nqsswQrDy0+o72HX1ubZoNYnQXP4MhyoNFbpgt1+VdaVR+TCEE
	 GCzdnVWEuv2ym759FqzRIEDmZnjAj/ofluSNWgjozlQADbJhoLDc5n9IxG2KVXQHBN0Pt
	 fhNhOmaWKrMsVETPi52C53Rh9Yo6FMbDVp6+zv6xRWZXTLdviADds1CWeA3Hw8ZsDw4Y5
	 hnYdqz/mV5an5StbBe0AZm+xIrzCPhLFMFSKVUVbs5oecWs24j7OjZmkPNVIZUVeYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ree2+JV7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABB0606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ree2+JV7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb61185057so66731705e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047948; x=1796652748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
        b=ree2+JV7B9dL0hA0/YjwsMQkJjXTTIbwRfD65rEkLDZjqgr6fUv02BVmc3zWsrNlt+
         iTzz5AbhRSJVC73+Ix4fIwB7iaNT2baJNMlE+d/XlmoA8288kt7PSAeKEzFnUvYSIirv
         5psP6mCQxaepHkH/9K0jpsqx0S9hKwKnEBEUbhQZHu55damfXV64YrvxwfzVHSW5Lqve
         abD2PZ67meqYOWUAp0d8FZwwHY3j6SoDbECcZgR2dCaSlOaFI9+OiH80ARjyCu/FEXm6
         tyT6GkYLgKffJa6inRfc7NZYAyvz0G63lgi7cUpBQyPtvlZqgejXJXVTNZnQ0sWaVfrO
         NruA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047948; x=1796652748;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
        b=rdIt0yOs/yZ8Wu76xeu5tiI0UvGRsTp3Ncel1GL0+yftdkI8RPpOZ41WRag2yw7qom
         tAQ3BbHut1kmXekutQfSarpbwQXwYCc809WnyF3frLJ/4d5kaXomWZCWAhSXdnK4fJ8t
         AKSLc4K64hRkTk6MVlh6GupRRHIicu+lrhx7sE8U2y0DSx0DVmwkhNnFttytPy/j8fXZ
         HJD8KEuwK66YyjMWdCNCRVi7bG/ePAIeg0x8ie9fPLE/wX/p28RhfgYLxyKy685Wx2+P
         Rb1rmU1W+pkt6SE7EOQn3VlZJ9ZvaqqrM23ozpRFOjlbU7goHcyWIopZok68mEXNTzk1
         JK+g==
X-Forwarded-Encrypted: i=1; AL+hErFUYuAInlsf2if9SGK6Od59cEoIkUdR1SfbiiPIoagSS4P8hWg1oRgZeUpL6OCfhPDxny5p8TF7fhPUEKU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+byS4tOUnK5PoI4jLer3eJQ27C6chk2OY6UDLpzzooJi50HiEv
	QdwaehLSU+Y+atQ0ukBn9fPntiIC1RNFDkcXYtI7HoyAta0qBtCiB+ZJ
X-Gm-Gg: AZFdTZctXZyQmI2+BAEpl6I5t47Waitq7vUqcnm5A1eJ6RcP/kJ3WGNb5LJVBDMTnYa
	pCbIvioENbz5rybKLdzz1A7hvaaTeGb9pSlCruJaTKHZ5FT2jG9niQDIjiq4pmURogEFhAXtdJo
	S0mSB4XTr6y4LzuKy8m8nydja/BhMADfpwJsPJdWrnu6Fke0YlCyorb2FtmKXK2q0PcT/j4bVlB
	t05hO5RtMDcW6yn3+vuCGuMRhKxFGFhSX/XOx2PMCs/D/puNpHAGrrpR2xUpRSb8WCACyQ6RERx
	hbWq4vFtiNFIrkz/vd+70EGea8zx0aqv818NPhVYIfMhnnRrbQLuwZQ23CuTTYZW2a1tUzrEiDX
	nYAqVl/HhrRvpYKgvHiQkPy9qWUss22PHFzlsMa/bjlQVu65n/61sQdU1Wx+3F+eP1ARTFrZcm0
	AETuL8AsmnWNPDAJppg6+VOaLapvRd/qJnb2YCRL3+wqTyQaHx0DJz3i0EScUHyE1+Vnh08tdpg
	TvIQQuIWMkalyaDtZRf77/R0swJqG+pLwA7EBkjnygctD3/AQNfG4LTd1YsJlsvy/z93s+gLoTE
	URQCqTRIFi5+x+FV58b9aYFGVmcpGmPUma9gtKuc0OYY4QfTnx/bw4h/FMoDUxUmxQ==
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr743644175e9.18.1796047947488;
        Mon, 30 Nov 2026 06:12:27 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm259499355e9.0.2026.11.30.06.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:12:27 -0800 (PST)
Date: Mon, 30 Nov 2026 14:12:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
 longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth
 to 32 bits in __dl_add/sub()
Message-ID: <20261130141225.1e78e5f2@pumpkin>
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
	<3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 27 Nov 2026 09:35:47 -0500
Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:

> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/sched/deadline.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 3f02d150e15d..7a6057326611 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -205,7 +205,7 @@ void __dl_sub(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
>  {
>  	dl_b->total_bw -= tsk_bw;
>  	if (cpus)
> -		__dl_update(dl_b, (s32)tsk_bw / cpus);
> +		__dl_update(dl_b, div_u64(tsk_bw, cpus));

It looks like the casts were added to avoid an expensive 64bit divide.
So I'm not at all sure it is sensible to remove them.
Changing to (u32) is enough to stop the sign being flipped and requires
4096 CPU before there is any overflow.

The code seems to have loops across all the cpu - so I'm not sure how
well it actually scales for large systems.

I'm also not sure of the locking for the 'rq->dl_extra_bw += bw' in
__dl_update().

If this code runs every time a deadline process suspends it could
get very expensive even without the divide.

David 

>  }
>  
>  static inline
> @@ -213,7 +213,7 @@ void __dl_add(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
>  {
>  	dl_b->total_bw += tsk_bw;
>  	if (cpus)
> -		__dl_update(dl_b, -((s32)tsk_bw / cpus));
> +		__dl_update(dl_b, -(s64)div_u64(tsk_bw, cpus));
>  }
>  
>  static inline bool

