Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346424;
	b=nYCWIJ3o5AMp9uNPHx1yUqM+oshsQWLa9jZ1lokrXA0RBhBnVcErUTnbB9FhErGBTyRN
	 CP7jO/G1meWmz8uXddD9MkfNQ5mf+u1TxFxhm8TtQpD+V98EZlkOHVkKczfpQjb71sO/s
	 1VtEgaw+wzkPfgqzTTxfsdkj+xdOKT8qpY7AnrNXRaUW6v+6NlkHeFUvSW+e8kZ429kc/
	 j9BN8Zoz7a+7SQLfrJF5yMcZ0SCO3avRnGs75md1PiwdEwyxsie+eK8TIB+ejbNfrJ1aW
	 nzOiivYd7qmAIZzvVB3FEKUHGCS8dnqWSQ36h6eK2vLr4WhG8jGZKpgQj21hMk4H/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ntw3vzg1vy6IQfKh0KmaL3u5OuojDOS6r/oCUk2Nf6w=;
	b=NtLipAZ/vK431R+LNd4qfTtmHop5U/o/cqSnLreGk4Ei20VdI/8+f94w2LZYfItZQuhA
	 NMVyg86tVcXr5/S4lPRJ6kNoI9Xv9SrIni99lW6eiJpD3aXktKxuwM0om97ajgFx79PBE
	 3oucKaUU/BXoCUnjWtNO5p5ttU0idQu+FOM3AdFj0MC/FMGwYJQWrdpsfOPD+rUsSN0DP
	 gQ2aqrynknE9EMYKvU83nTc4bWD076OGoZGODX0FIvShNWBs1Ie6SSwwp+LU9+ixTjpoI
	 2WalmAxFJHUAnTp3PvKAEy/9nouYLLDTLYhEqqKHoKcnGTWxPGkge5GrDTMoHkOQOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djx9GZJ3;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61328606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61328606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djx9GZJ3
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so6720083eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346423; x=1798951223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntw3vzg1vy6IQfKh0KmaL3u5OuojDOS6r/oCUk2Nf6w=;
        b=Djx9GZJ3BnHoELWYw3wvG1+ool7LB8sIN8V8+x1NJCXiko/TWg/qo9IpBW/UowjtPS
         mxR4lQ3JNn7VHxNujqPpe2S8ctvrzdk0vR5zipq6/1A+ZMT4AsKtjXHpEext3yoQBT9E
         qFzNiemcKnte/Vv9GBm2t4FdWOCCyAZJ/AokoR86GPeNe+tDxCza5i9cljdrrtlSXdbK
         +6KQFswMkCAXVsKApZSdNcTjCpT+Va8Y9TmzVmGCGQ3tQoPY9zWedyCuf+suyMC6kbXx
         uy5pYEpXmpfYbNJD4r2EaXvGu47ejGTJlVxmX7DM0phLR4zD7g8Y2RiObsZB96J3r0D+
         DEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346423; x=1798951223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntw3vzg1vy6IQfKh0KmaL3u5OuojDOS6r/oCUk2Nf6w=;
        b=SZ98tyRLDRRlYUHgkguB01AlQVtlvvGlQlLniijRW+TB5GGF/TtADJW2wdl8u12C01
         NhirE9Ee9R/eJFRFhOKS3GCb1+mubDKDP3Hrxol8Fv++RP6Ka8GULA7HBVjUfejgCm7J
         78bZZtFSiCO4Oh7ugJCGPsmugs1ZLAVGraeIql6L20YE5G0E/QG5R1EVvlN5PHqN8wsd
         xmyfih/flJTDaNLMxVVwls6PWr87J5fUzkj2q6T+Ld/jBsjvJRrFHIbLy5cFUdx3l42D
         OH4PX1qc9MYBc+eZOdXdeLrZrU4l0lPL74ZBFJiApGDZCXiq9lOKL7wdP4PqtOp+dyzI
         l3cA==
X-Forwarded-Encrypted: i=1; AL+hErEhxiFqoF4oKaMQxRM51BqBjccjNC3B27lq83vPViyl4CCGXu3/enY0rSoE/uHiRgfT3FjixZr/y1OY1gQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1b25vKuNNLIoXYdvHzF0MDiFLmG32ZhUWT5lT1A7lq9ar1u/U
	CU7yDpNXIGg1ngNKG98uy10a8eNNYhX7Yt6x+ad/efvQBkIWT0K9CNS9
X-Gm-Gg: AZFdTZcFUnOQC7dWmZz06TEs68WGb+H3hws3lCNdAIGSUxLZtTb/fBjkjdF4QRnqIDb
	A5ocA+p0gA79SlQhkTLip3eGMlqOdolVCZ+yQrBQRrQpUt2PDO3cxbhmjAV+vbSoHKW0lRjh6h8
	SWMtqOhD0FTcbRhdB4n82yZXtSr8KjurDU34omHkH2qTAtcuvSZrHschvRy9rVZPkvLXdnZTaIK
	dQCGDlqDU/65ZgwUGtO5u9V9RxqpJ8RhPPb9dT8lGRp34TKaNhhoDyvjUhErGQh6k7Hl+lL/iRa
	H0jnWTC4Qgwg2jqCe04rf962LOVa/nirdklNimWnwAsHIEdbK/cPpLJd9sthUCTbahWpVOFulRo
	4eZOE87a2sEpJyuc4kCjvb139F/Jggd8zBLkwbGMzvZ8LQAPUHvI2bl3GfHRq/vGtVN8MmCqubC
	+kD/HeCLl4iATXKJ56jqGOFTL4MI3Qp8Ki1ec5uqp32HhOjmm2Fhv1ANOPd0JjNzSbCHn+Xt+av
	/Ui+4RT3mbrh2I/e49mD/3lqMzZywsKH2xAxCbUKN+DTlwIm2b0KmmyQWeiOinzO1nO3Tk7XkqB
	Sq4j1HNakD//zMLRiVjOHjh7woe2irYxv4Up3dTj4yzZOW8AAYepuTrjcbITwhFFhq3VBlbphGS
	EC+AG9yqjmNaVkoGGlOPis16z/sDA0/hlf8cnpnYK/rGPwzCGb4t/ql2zi1FhYUL+
X-Received: by 2002:a05:7300:6ca8:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38b278840cemr22228333eec.15.1798346423152;
        Sat, 26 Dec 2026 20:40:23 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm52819223eec.3.2026.12.26.20.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:40:22 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Zqiang <qiang.zhang@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	jfern@kernel.org,
	urezki@gmail.com,
	boqun@kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Avoid creating the updown kthread for zero readers
Date: Sun, 27 Dec 2026 12:40:14 +0800
Message-ID: <20261227044016.2379268-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225093608.3904-1-qiang.zhang@linux.dev>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 17:36:08 +0800 Zqiang <qiang.zhang@linux.dev> wrote:

> The n_up_down module parameter specifies the number of concurrent
> SRCU updown readers to exercise.  However, rcu_torture_updown_init()
> only checks for negative values of n_up_down, allowing initialization
> to proceed even when no readers are requested.
> 
> When n_up_down is zero, kzalloc_objs() returns ZERO_SIZE_PTR rather
> than NULL.  The subsequent NULL check therefore does not prevent the
> creation of the rcu_torture_updown kthread, even though the per-reader
> initialization loop is skipped. with no readers to process, this kthread
> repeatedly scans an empty array and sleeps.
> 
> This commit therefore make rcu_torture_updown_init() early return when
> "n_up_down <= 0", avoiding both the zero-sized allocation request and
> the creation of an unnecessary kthread.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> ---
>  kernel/rcu/rcutorture.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 7f1c42e30065..cb4141c8da00 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -3183,7 +3183,7 @@ static int rcu_torture_updown_init(void)
>  	struct torture_random_state *rand = &rcu_torture_updown_rand;
>  	int ret;
>  
> -	if (n_up_down < 0)
> +	if (n_up_down <= 0)

I also tried torture_type=srcu with stall_only=1. The updown
thread no longer starts with this patch.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Kunwu Chan <kunwu.chan@gmail.com>

>  		return 0;
>  	if (!srcu_torture_have_up_down()) {
>  		VERBOSE_TOROUT_STRING("rcu_torture_updown_init: Disabling up/down reader tests due to lack of primitives");
> -- 
> 2.17.1
> 
> 

