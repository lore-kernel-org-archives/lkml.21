Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152608;
	b=5copKzwQ8iiRqFML3MFx1NgLyd5ZT3Y0lDDvcLXA3rQtH4wd3RUOfuSQWFIq32wN9IAG
	 zo6p998WNTHvR3QT8Fc8/KMTZ/4yn24guApaZGiql1fm0T5Q4vL9MEIqze4qX9PdOTUVg
	 Ecz6ITq7IDaR06xFKn5d2jL3ZTFw+UD+bFZpVzExuZVJMf7tLzYzRNBhcFfITUlW5ZCrJ
	 uAtqrw7sT4k76dVbnKBYP2TpZliiFIJBiQIjKe4xKbRNxMFrxWA/ndvmVaYvYMEafrNz8
	 KIi7nMKq4KJVCDiq2tJi3U9ENVeNzdg3Mn+rOvuyIzfs3RlKKmkgzFqxYdPG5wnbokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xop86271L6f6x0BuHjSu/AnCAZqzghvAEkP9y+6lTAY=;
	b=DOBlQp5kq5TkDIy0TAXCUO5GtLqjlVVXjy0LJ7w/k9rVFgv1NRvhVznQNKiQEzx/GZcV
	 k30PsU0AvWJVxMFEe92qDQoy3eZJCpUbbOx/Em6Jl2kyCKE8ILx+L6pTFPrG1rP3/kxRN
	 K5FdXj47Dll+IxF3t9VGgA28G+8rQv/ooCtbXKd/W/4OBbT2n48ppiTKE3wZdH7CKmLra
	 /FpAt1k/+UjLeQC/FxdhCspPpQvj++9omgmPnFMKb362mhsK8Rgb5w+8tGGwZDHKb565r
	 pvwEtlIOVJiDyuRo+4ZWxO52kMRQ4sMPjmrSL/eAfF8aef/OS6REKKO8UtbY+sIu0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk4SMRLO;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E208606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E208606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk4SMRLO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso1118182f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152607; x=1796757407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xop86271L6f6x0BuHjSu/AnCAZqzghvAEkP9y+6lTAY=;
        b=wk4SMRLOSUbXzZlwrMo/w+XKAgvJuPm1h0qRZq0e9Vu+LYpKTOhpHFX4ouPrefxijk
         8Ogo3z5utQ5OjHqFL44kzTTSw7llVWyMM2u+0c13mjYhtuynJ2HYkn6oUVaKvBlPYzXf
         j9HiffKO4ms8L62JSkFr6+hfaoSmycoaS9vb2+dPDrxplbIePEFLO/XQrvt99+jschGY
         GkvAGud5Vql8uoGjFEuVoBOLp/5hJfdUMnp+q6xthud/C485i3LT50ACelRshx2b/mco
         k+InPAiSkpc9eBdojm+sTEvg1rocWNDP02i7BpbNt8QBIy6fARlrkQBJbm6AKSNeFTqt
         Oy/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152607; x=1796757407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xop86271L6f6x0BuHjSu/AnCAZqzghvAEkP9y+6lTAY=;
        b=NsdVII1aKtyL2cGlKqmOAouQlC9yuYgy2hAh9cM5IrwVCwWemrZFztz64+6riEH4d+
         GODc3C08kMIgROFVx3mkzfgIF2prsesXvJqTXGH+PnXpRYvqW5kbShd0hIPSevejs+/t
         s+IsveaVBYWeguIwHCK9v1AnW8FKbbOegNV9fCcnB5pXCATB4mNMuMp1Jr8m5hZIMVk/
         D/TrNxC/7cvgiF8+4StGqRvclJEfKhSirn5sE6w2kAnQSM3ehaFfI3YODeJ+4YdK6G2z
         J5Buw/9X3LzBPMZaiyZWM5KTxfxn7edD6lzIV4tc8RkrXg/PuK+cRG6QuVcNzoSAnp6c
         Hwhw==
X-Forwarded-Encrypted: i=1; AL+hErEMvkCFAJCZiKN+CZVngOyNGIj8zYQEVW9whgtXqzIf1bGQI8REWf3iKhPxo12VfriJuu0bKYK15BaIW0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oGZtGNtxUF7r6h0jifEvzUrrOsweIzV3mYGuta7visy3sSaZi
	pcs4LjZAlqKoZAE+unQmAH3s0IRpzrlBgpvBVl1Jz6FdEVNgdHKDWHO+
X-Gm-Gg: AZFdTZdyGlIdJcDxsM1cR6qj5zzhkYEKq9mEM5rGjN/7sii3cc1rZ2dNuhBo2Vssa4Z
	NzmVbB0ifcLbLFjnecFIth0sjJR1MNn2GSFQH/goHnC/l1REBShX3sATF58xIiAJcJnfddWAGd5
	mZkkwKqTq1v98AdxThC5BrLE76IMMNcNtsQvpE1G8A5V0sh2Ls1m37X1gGKrNDeqB2JbyfSPaEg
	hXnwBhLa9FCRCuv44QHQ04OpGg0konAjEBEqCi5DnvWchxfZBMKzNVNwbdMheozHhhLqT8Z5Ior
	okJHYt0QceQwlahheOCiQ7gD4vo8SvQf+j3gdqG/LdpiARGBytClAYUKfvyUQLtqq2XhsGf3lJs
	G13mpMWQPBoklhUgZZZ2rxD6mO8+iQT68Zus2Kj0SWbKvOJGJjHOZMqJmVGmRvRtpjyrXNoKj8I
	cVsM+o8E4m545qXCvnmWyZoKZ1lX07VPDHpNbHFOryJwq0PYrGrpUXjdu27pxK0nE4yC/o4bEF5
	s2jVJ9+NReSkWrwXuKTPPI0VEof9EzF54WcJl5dBfqQyGBo7P2KlBmW/7eHui4rRc22+ITdNI7q
	M4IkpuMoUuyn1GG/L8u+NdvCCn+NuQYmQChfx3UMaCrR4RqJoOzT1hs=
X-Received: by 2002:a05:6000:4812:b0:4a6:bc53:2472 with SMTP id ffacd0b85a97d-4abb3b41cf6mr71558896f8f.5.1796152606310;
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm61112722f8f.46.2026.12.01.11.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:45 -0800 (PST)
Date: Tue, 1 Dec 2026 22:16:42 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Tim Douglas <me@timdoug.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Fix removal of load and runnable sums on
 32-bit
Message-ID: <aw8LmNqVCR5tb0aG@scheduler.schedules>
References: <20261201164320.96708-1-me@timdoug.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201164320.96708-1-me@timdoug.com>

On Tue, Dec 01, 2026 at 11:43:20AM -0500, Tim Douglas wrote:
> Since commit 089d84203ad4 ("sched/fair: Fold the sched_avg update"),
> update_cfs_rq_load_avg() drains cfs_rq->removed with -r*divider as the
> sum delta, where r is an unsigned long. On 32-bit, the product is a
> 32-bit unsigned value, which add_positive() zero-extends to the s64
> delta for load_sum and runnable_sum. For 0 < r*divider < 2^32, the
> resulting delta is 2^32 too large. (The u32 util_sum update is
> unaffected.)

Ah. I hate this stuff :/. It requires a lot of blank staring to the
screen...

> 
> For runnable_sum, that excess corresponds to about 90000 units of
> runnable_avg before decay, which saturates cpu_util_cfs_boost() and
> causes schedutil to select the highest CPU frequency on a mostly idle
> system. Seen on an Allwinner R16 (Cortex-A7) with runnable_avg up to
> 342000 and at most three runnable tasks. With the fix, the highest
> runnable_avg in 73000 samples under the same workload was 1828, and
> schedutil scaled with load as expected.
> 
> Make r an s64 so that the delta is computed in 64 bits.
> 
> Fixes: 089d84203ad4 ("sched/fair: Fold the sched_avg update")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tim Douglas <me@timdoug.com>
> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 8a55571b9..74d4f9ced 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -5814,7 +5814,7 @@ update_cfs_rq_load_avg(u64 now, struct cfs_rq *cfs_rq)
>  	int decayed = 0;
>  
>  	if (cfs_rq->removed.nr) {
> -		unsigned long r;
> +		s64 r;
>  		u32 divider = get_pelt_divider(&cfs_rq->avg);
>  
>  		raw_spin_lock(&cfs_rq->removed.lock);
> -- 
> 2.56.1
> 

Sweet.

So the problem is that r is a unsigned long (u32) number that we try to
do: x + (-r). But x is 64 bits, so normally if r was 64 bits too, (-r)
would be just correct. But if r is bigger than 0 and we are on 32 bits,
things go like wrong-wrong-bam-boom-quiet.

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>

(I'm holding myself from making more jokes, I think drinking 3 shots of
espresso in a span of 1 hour makes me want to make more jokes.)


Cheers!


Kayra
