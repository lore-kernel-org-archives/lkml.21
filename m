Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152349;
	b=y1chUJWy0Nm2QMARkBmuecXb0Tf4Au/C169nax0glNNLhcL4zsqUfzlIwyMZlMDjvO/p
	 DBR4LczVJjgLO1U3XR02aFaFi1w4l/bzBY/OAboiC/dZpDunSp3uZ17BHlYw3vOcYNuJx
	 z6MHBTSLu7NZaeUGI7wCh+lEEuvl+H+LdzhNmERbTkgq900qDQkNWO/jmRy3buqi3XPpS
	 rigGE0mhnX5eaV674FXtsFiv47ZYhXGK6oqnczrcWGMMNLkBi26Zd7pwzYh2bxO0isE01
	 jwESqruGv82qMcVglSqNeGvjYWsMZ/Xuje48UX+iSVGCqHycyxHi5ckoNczF8QHQJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7VoMcYW6FjhOgM1pRVRggSBzwQRZzCXOf1hKI4gxOXU=;
	b=zMT6+ADnNrQdd2pjQdX8xtrQsv2NYXGSDViNfhC+hTSymwhrLtLOPKxse+Bl4sNcUZG6
	 GJEITwKvYxHxK/HoMuxYZ5u43JhscbMqFbR2cd2knDe7mCRdXMWS7AmBI/ajLJ5RiNCc3
	 uT1A4ypwcqeA7a7O3jl3gZcBvTpK/UX9iktHeWn6pzfYDBe1OoEhNcAuXx/dGE9rf2aF6
	 UmNtKzm7fnx9clZ9IagqpiqRflTsbeRGHYL5u49hvvrkFdmTnqQAd+c0YxG72hdmvYw5x
	 xihsp5ru5L2ekefFLcFLYe9g21Vr21eVMnTfnxbp6dbWubOMpgqhMB+/KdwUJdijJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X4Ipxrn3;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7604B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7604B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X4Ipxrn3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e3b22e971so986190f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797152348; x=1797757148; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7VoMcYW6FjhOgM1pRVRggSBzwQRZzCXOf1hKI4gxOXU=;
        b=X4Ipxrn3yTzQ3AdBl/UkN1lTOXHoZdqP6KarYp8KlBSaxF8Sz7NtzPGrCobVDEtouw
         tt2Atf0zToBiUIlA/8bEU0b5vN1+i5e6+Ux65qTkI+wFFj5oAaYzkXPU1/wyEqTaYOBn
         WT0yk/b+Hm5//0Fj2+Lnuosf75/vyg54xY9fjm3b11QyeEjLlvfQBvAupbv/Q1OuRYOJ
         NKT8ktxRNrTTZChJTWwpPYs24nq6UxdPAbN8eQx8UYnlDIv4BcZxzc41SQN9vOhNyf6K
         0X1A69Um87jIA+ThxC+abXiyr+XpPkDU7OfvFcDkIInq5qGOuYi53mx5Ts9n3DIIMNRv
         PJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152348; x=1797757148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7VoMcYW6FjhOgM1pRVRggSBzwQRZzCXOf1hKI4gxOXU=;
        b=iTg82/M9Y8fxC46xkPIBo+W6ZYsdBgtukeCxiUxL9v6D3Uul67wfqE4e4cw2gddMi7
         ooPzmMXHtCTDB0HN926Ss16qdx/cyPbHZ35waUFgINJpzzqejwIdUV+RZouag1eusnEd
         3Ba/F4bFr+AtbKrfxIU8ZN20RRoAzKYSilOx0IniDzpKLWimroLiIimvjT4cr9SnRbQ4
         PjZgrM1ut7ZvhES2fmcne+YM2WDVty4gKs4OhxcNIUJYG43iOQ+Xmh33uzDw+e39ZZNR
         nZS+dxUGlwE1dFhmctPZxD5R5h1Dn86O2Dqwl8rTz0/Zh+BADmiWzCG3AwZweml/0mss
         5tFw==
X-Forwarded-Encrypted: i=1; AL+hErGZMSXJ6KpT0Msk4axvUaFPy5oH0PZzeABiFmPtt2HwOfZQa7nOGAqivN7oxjK/hKqaFKwLtxzd6CDQUDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHJo/P/jYDduYyOzL7oLr+N0IzRIdgknonZr9RWRqvP2RJFVpO
	qxjSFvr8AuVpMRRY8+VwhrqtfEh0lttZVEQI3FwzS5jr8Aj9bKsY4JsNC9euRjH2Yps=
X-Gm-Gg: AZFdTZdG+qiAGczZTI49df6LlTKw3qn2GoZQLFd8tCmzEZTVCR8+eRIO69z9rHktDHs
	f0z2utPqvHltmJtDpVZt51ZCGg9cgJcjvWOU2K5blzzPp75nP4B9rVEB9wN2eaGslUXTOB5fm4b
	uUb5kZftIi44zt+rGO7hRSZoJlVV5r5SVTrq2juosgIwVgbfpR1eFrcTg+rMYtVm6g9xQY9JqJT
	tfx8MziPYoZeTIK8VJqr9Kd86N+EKx45BdNaI6zfy4ogAFfcGVv8lKu878+so8FHmqFc0/fUEMq
	W6IQd7FQ9qyoQbTtdF/YgpWkcOADvA/M0T7D9uTV1+Lb0GQKUocX+W3Qn28hvlyrvNGphGKDxrM
	lJpc1s0ysk4rtuqVfU8GPn+qioodnhxFnGiB7M7VEF+zOmHLhY9V0HaF4LaXg8HD+C80fqiQqIS
	IMH6/IDlZssdATGUSwnwq++TcS0Fg0XSw0tvX7wAktJUO7qLIhIvIRZYnPCefk/fDRw9KlrIrKy
	BokKD0zTp+LCUEIAViMrf8hWCw+40EC2dbQqp15VjvvMmq0beHke10+TPXxLkuDFA/8Tz7Q567o
	kx/UtoGUtPssXB7XgU9ynd0dbMgHZWRlQbW/tuK2yEiNbeYTKoCb/22GU4hGfWzgNBuLlDv5Kar
	i0tXz
X-Received: by 2002:a05:6000:29d7:b0:4e2:a600:c3f9 with SMTP id ffacd0b85a97d-4e4e723de7cmr5034843f8f.27.1797152347847;
        Sun, 13 Dec 2026 00:59:07 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm2868898f8f.56.2026.12.13.00.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:59:07 -0800 (PST)
Date: Sun, 13 Dec 2026 08:59:04 +0000
From: Qais Yousef <qyousef@layalina.io>
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: dietmar.eggemann@arm.com, jstultz@google.com, juri.lelli@redhat.com, 
	linux-kernel@vger.kernel.org, mingo@kernel.org, peterz@infradead.org, rafael@kernel.org, 
	rostedt@goodmis.org, tglx@kernel.org, tim.c.chen@linux.intel.com, 
	vincent.guittot@linaro.org, viresh.kumar@linaro.org, yu.c.chen@intel.com
Subject: Re: [PATCH v3 04/10] sched/fair: Remove magic hardcoded margin in
 fits_capacity()
Message-ID: <ax5diwdMJM_66TM4@aerith>
References: <20261126051429.14091-5-qyousef@layalina.io>
 <20261203082821.569525-1-soolaugust@gmail.com>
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
In-Reply-To: <20261203082821.569525-1-soolaugust@gmail.com>

Hi Zhidao

On 12/03/26 16:28, zhidao su (Xiaomi) wrote:
> Hi Qais,
> 
> On Thu, Nov 26, 2026 at 05:14:23AM +0000, Qais Yousef wrote:
> > To calculate this threshold, we use the new approximate_util_avg()
> > function to find out the threshold, based on arch_scale_cpu_capacity()
> > the task will be misfit if it continues to run for a TICK_USEC which is
> > our worst case scenario for when misfit migration will kick in.
> 
> Using arch_scale_cpu_capacity() for the threshold is clear. What I don't
> follow is what happens to capacity pressure.
> 
> > -	unsigned long capacity = capacity_of(cpu);
> > ...
> > -	fits = fits_capacity(util, capacity);
> > +	fits = fits_capacity(util, cpu);
> 
> capacity_of() took thermal and rt/dl/irq pressure out of the real-util
> comparison. Now a throttled CPU and an idle one report the same
> threshold, and a task whose util sits between the two fits where it did
> not before.
> 
> The comment below still says the opposite:
> 
> > 	/*
> > 	 * We must use arch_scale_cpu_capacity() for comparing against uclamp_min and
> > 	 * uclamp_max. We only care about capacity pressure (by using
> > 	 * capacity_of()) for comparing against the real util.
> 
> Pressure is now honoured only on the uclamp_min path, through
> get_actual_cpu_capacity().
> 
> Was dropping it from the real-util path intentional? If so, the comment
> needs to change in this patch too.

No it wasn't. Saw Sashiko's comment. I think I'll do the comparison against
min(rq->fits_capacity_threshold, capacity_of(cpu)); I don't think we need to
consider any 'margin' when there's pressure.
