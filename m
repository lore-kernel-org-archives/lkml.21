Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513202;
	b=P+CTpvgo0vzYvvkeD6+alaRd6usnLH6myPblTkX3Ubj4J5rLPsq0Urfh5s38xsd+5Pla
	 j18+fjojWkxgiiaW9Nq7BAvramGSyTrskKmqWNAbNGB4klcypdSKhnvy+x1AKu+4oN3Fn
	 2y4hB2lsEwj1s0J/iSdG6ZSmXJMa5AMMva2kJsjCFGExX6lkx+DP7cjSg2UzG8kkJCrBh
	 d3zmi7z/ifDObMvHUW5d/B84NT4w4o3PXyfpuNe+uYZJ2qq8ozVt/6XUwn/GPtXY+q8vR
	 WmjCK1BSkS1Cf9/QOWFhkeJ2EBY45w0Jl1W9SPhb/lZmwis/0ZF//qr54LGDaZy4p7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513202;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=j0Q0P1WrZSFlzo7dgojJ2glsYPZkm9eOg3Jt6jJzME8=;
	b=3Jed567S8GywzYgEv2UVSmdQ2SG7X0Yy6pJekrOYZ6c0rGvMvv/afSPm2X3caiMS4vTw
	 /0nTjtBaLP/tGgktvvMzO+s4QClqbGsB4bpIUi6eSsnjELtCQ3SONPSDZkHyK/zcqk5JD
	 RkkcoZXfQeD91Uu6AhC4QZM2piDZo2q5V1ufxG0W+ldgdtUquDM6Z1wUoOtIwyRXYYBVk
	 IXXX5uPAOERNpXF8KdDFBIQMU94eLORFdCfHn0SAkR1bpphR1rv0t9hbh3jkQHZ480GgU
	 XOh4gifFYeARXkkmXfXpg3Oyk2KwsrfjNzKiJMcuKBOBiz4TG04cObB2AeeCqiB0R7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lX4LcGKu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+EtNXGgN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDF6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lX4LcGKu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+EtNXGgN
Date: Thu, 17 Dec 2026 14:13:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797513200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j0Q0P1WrZSFlzo7dgojJ2glsYPZkm9eOg3Jt6jJzME8=;
	b=lX4LcGKuzZvVvNeAdlEGmMqSeEYRDM4ATZG6B6V6YyZL+SozmDQaoEDIEtCUc8wMbrGMTh
	IAWZsLrIZfrRXOElw4fS16hDAPL2Mz0jXvkRHWUyvM9WfJkeoDESctm+x/qbUaTIQhF9w0
	x1B6A44HYfsdGWmLSmo2gSbxk/BFqBadXQwlaZtS+HWmiqPke3GkCY8Zd6T5gbK7L5ABGu
	JFS8D16VaZbc9N/IWxn5aeRr50oPa2c+GbjTaqW49gJP9RiCnxHCh2wdeZ0YBhtIzy6R2T
	3wvwGEpo9B2qigtLdBqPbiJlBt9zNYDgi5y5HiRAPyRxLCti6/zS2hWgEWvc3Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797513200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j0Q0P1WrZSFlzo7dgojJ2glsYPZkm9eOg3Jt6jJzME8=;
	b=+EtNXGgN/K0YRzNuaWO33bXVof7ElE5CkzvWgTCZwWrQ4DAoDMfWOE4na49sUGT7J0mQA3
	1f6ehCO3pz2Jm7Cg==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] timekeeping: Force upper bound for auxiliary clock
 offset injection
Message-ID: <20261217140757-37bc33ef-11a2-42e1-87bf-9eb258d1e0de@linutronix.de>
References: <20261209222638.86697-1-dennylin0707@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209222638.86697-1-dennylin0707@gmail.com>

On Wed, Dec 09, 2026 at 10:26:38PM +0000, Hungyu Lin wrote:
> __timekeeping_inject_offset() rejects an auxiliary clock offset only when
> the resulting time becomes negative. The core timekeeper branch and
> aux_clock_set() validate the new time with timespec64_valid_settod(), but
> the auxiliary clock branch has no upper bound.
> 
> So clock_adjtime(ADJ_SETOFFSET) can move an auxiliary clock close to
> KTIME_MAX, which clock_settime() refuses. Once the clock advances past
> KTIME_MAX, ktime_get_aux() overflows and clock_gettime() returns a
> negative time, while the VDSO, which keeps the seconds separately,
> returns a positive one.
> 
> Validate the resulting time with timespec64_valid_settod() as
> aux_clock_set() does, which also rejects a negative result.
> 
> Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timekeeping_inject_offset()")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/time/timekeeping.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index c5fe88f32076..14110d04d73e 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -1865,8 +1865,9 @@ static int __timekeeping_inject_offset(struct tk_data *tkd, const struct timespe
>  		/* Add the relative offset change */
>  		offs = ktime_add(tks->offs_aux, timespec64_to_ktime(*ts));

There is an overflow bug here. ts.tv_sec < KTIME_SEC_MIN will overflow
the multiplication in timespec64_to_ktime() -> ktime_set().
The whole validation path should probably stick to timespec64 to avoid
all these issues.
It would avoid the need for this patch and also commit c1b96ba87e3c
("timekeeping: Refresh auxiliary base before offset validation"),
currently in tip/timers/urgent.

As a quickfix, timespec64_to_ktime() could switch to timespec64_to_ns()
which does the negative overflow check. Changing ktime_set() globally
will be a larger change.

> -		/* Prevent that the resulting time becomes negative */
> -		if (ktime_add(now, offs) < 0) {
> +		/* Make sure the proposed value is valid */
> +		tmp = ktime_to_timespec64(ktime_add(now, offs));
> +		if (!timespec64_valid_settod(&tmp)) {

>  			timekeeping_restore_shadow(tkd);
>  			return -EINVAL;
>  		}
> 
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> -- 
> 2.43.0
