Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641268;
	b=B8rwcWJpG2PN4VhekqmBJoYAtvY+RdalTDmtEUX4UAIncFImqFWasyBoS8O8cEz3o7H1
	 a/yB6Tc43zunR5isYj/4RBDk6jnETLyYmjJEMRY0FfobtmKEKm7otqOSX2Fy0GF69fNVy
	 DFncDhkxF+sig8UTJMVMdNWDNgJPHySi2jAMWkq6wm3uQVdnnOJF/clEk3IJx62xwK7KJ
	 WOcB7K5h3g+PFTcwGNJGRM6rCQxM/9YELhLln72j8V41whSK7RpCKbUgYZJe2o9Vmw0Ec
	 y+cqv64zeqsYGUsOyJVXBmQnrTs1QRxgY9STH+ihRxD0oBbLeSLT6NuLRf0snL+A9jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
	b=c8GNGipRw0nTZ3GWBH/4DhG6qUpqv52PnB7PjnLguJ+1zxOACwKeDGss2SX1stcaDq4W
	 5LLjBeYXUxkN/lihz8K4Q/8ePCn/+jvgKn9+HXobRTaDiOm5Ynb0YewwxtHHMdSG1cuQ3
	 23qjY6w3qzHFNid1tc1aLvkj2XDicGALD5CqGysaGqzqrX2tbx7CfFvELWpWx8VlQqjtC
	 6lfLZ6Z0G1G2jscfRy9k0h6dteGUSV4TcjABWIroWMIB8M7QVOoMJi/vyEHdznv2tgdKR
	 2k3sd5KnvnKPODIArvIfQ+q7Tgi43z4Gpg495pEw3tDKWf4CLCwPX0+ObCX7ifyPuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cScxn6YE;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9030B606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9030B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cScxn6YE
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so816414f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641267; x=1798246067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
        b=cScxn6YEjiUn48xeMaGmQ9wbxBf3MASHP3CI8XslmzTjyOnuwHrAOeSGSqh1ltZX3l
         B/z3skqupsWyn7LpVRwg/cXI+pfC2zcSv4LwwH8Wy/NZEQoKLL28H+i/kemU7E8WS3L5
         rb/+8snRWO5ZyQ09DSGxx173bD34WGxIpKyC5pgkyr9ge6VHgB6vD+IfR3RrS91GgmJF
         N79b93geAKMyuZked5Tizoc2dBK2F94i0J7Nmk/PWeqOUhvDSKe4chcKUGgZUHlt5zA0
         Jt0Etmq8oPdrCmD2H3xx8jb6KCPN9zMjcQVh0lT3XxALwFzgvRh3JtvdVWGGto1z3ldu
         IDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641267; x=1798246067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
        b=OnPFNdzjD53tq58YQDj1KxtEzesG+LdnIFeCeOR6HAkodSuPc1eylQdLZGjF48oMP+
         rPWQ6YTFvlIsfxk50XPfd30a656RiRcdfsAK2V8iYPBYmfslBrAh1qhvRwSmPNL5DJr8
         OWrD/etAPXEadVHaXVLx/9DLvyMleIbZmaNeEoU0Acycbwf95cYIehIYEN7+4m/3Utwr
         I3ogXkJASuU9MuMrHwTP+FpVro0KMQBRSmDGzlX6NN1kchsKUXJX+gQUSXoVw0QosN2/
         6d4Nd5Vfdf+TrnPnE4fIpMZic7vlguJ06WvKlWwkcghH4LTjs+4Fd/Rl1ZhidfXHvzOg
         EA6A==
X-Forwarded-Encrypted: i=1; AL+hErFX2XwUXP2l9iLAJ/btxco2ISIu8FhHXYCjmNXMiMNDcJvIUA1o4F4/w6Z8iqK+Wtm+mWJHbj7ySRgXXG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu0w5vkbCM0GzHGle0Im1VpgDfxuwvWO3cdxQbgquwZXebIIzR
	AmN2h0mfdlw14MheYhGO3NAb8iAtib0j+CHaB3pyAjzsKt8F3saxYl3w
X-Gm-Gg: AZFdTZeQGrIGNSzYxAOBtIyW6gsO6fQE1tzsHLIcNjgnXb6DdGd4PIn2zS/lMn5gPay
	EHCeRZaZd/fHMvygOoBVnQ9fMsqjstSF5BFMUCvt5MoANtetRNmQQ6Pl5e+k6l2OGXscfn4B1uo
	r8qLUiPmDQrtOnFRIZgu72nmX46MIPZ+JVMc230wn25h/G5k+G2u8CnkQrA7nMMS1WF7KNoGxlf
	v6E0IULFUTiJmOgjlt8qPLtV+Gj58fqEVK+fgI8oZacXjYkaJaPMlPGLF/2VHKOhwbz1TvVNRGp
	AAFVKyYOvair3FPMgMx0ZB0I7TVHdcNd4EffUPUBbPccaAY6jo/a+2zcA3LPZM9EyvLvY0xudKf
	sRKDABDlUhpu25Hrlvp3F8EnChRkPjLJ2hH0p+6QfxUuQTprhLJENkUZBhhkQrFQT2uoDkN4ukt
	h+N5ZpNJfLNN0y78l9KxjuSXIghSoCRn9Nqf8hLZVwAbgVdcaocv1LqFnqqr+uueQikO6l6KnrW
	HdguRRHxMsv90evSbb61ymqrw/IzoMy0GduwjBvoxBFftZQz1+XGAiTs9MqUN5M4GhQKiqGKU2H
	fOerbEGbVRSP3FNdW0d8vHYbbOgWnl1jK92OTdXxS1aHEWKZ+aOB7NR4+mwKgfhoEvV5CnCq0cD
	bbG0i2RiYlXXIHRLNktSAK7I70tNw4uSaIdZt7uMbFWDySv1D1h2f2so6QIxkJFVss1aqfKf6GM
	zVdJp7sJ4aMOzCsXMQ5bw8xbjRFhXSb/mleR70BzqZvli61zr28z/e
X-Received: by 2002:a05:6000:2dc7:b0:4eb:b329:ea73 with SMTP id ffacd0b85a97d-4eee26707dcmr151747f8f.19.1797641266633;
        Fri, 18 Dec 2026 16:47:46 -0800 (PST)
Received: from MacBook-Pro-von-Karl (dynamic-2a02-3100-b03a-9601-5141-2186-82cc-84e3.310.pool.telefonica.de. [2a02:3100:b03a:9601:5141:2186:82cc:84e3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedaad6e5asm409701f8f.0.2026.12.18.16.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:47:45 -0800 (PST)
Date: Sat, 19 Dec 2026 01:47:43 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Nam Cao <namcao@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
Message-ID: <ayXSX2_rWiK_St1p@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
 <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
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
In-Reply-To: <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>

Hi Gabriele,

On Mon, Dec 14, 2026 at 10:35:28AM +0100, Gabriele Monaco wrote:
> > +	if (p == current)
> > +		da_handle_start_run_event(sched_waking_current_opid);
> > +	else
> > +		da_handle_start_run_event(sched_waking_opid);
> 
> Mmh, so essentially with threaded irqs, your new sched_waking_current event is
> the same as a regular sched_waking, but you're allowing a new state that
> shouldn't be expected (irq_off=0,preempt_off=1), right?

Right for the timer case. With threadirqs the timeout in my reproducer
runs in ktimers/0, so p != current and both checks still apply.

The state can still occur with threadirqs though, because
__local_bh_enable_ip() runs pending softirqs inline in the calling task
with IRQs enabled.

> 	if (p == current && !IS_ENABLED(CONFIG_PREEMPT_RT))
> 		da_handle_start_run_event(sched_waking_current_opid);
> 
> Or even, since that happens in softirq context, couldn't you check the softirq
> status instead? (only on that event, softirq on PREEMPT_RT is pretty much thread
> context). Something like:
> 

I tried p == current && in_serving_softirq(). It works on non-RT, but
not on PREEMPT_RT. There a task also wakes itself from plain task
context with IRQs enabled, because spinlock_t does not disable them.

A blocking SCTP connect() over loopback does it reliably:

  try_to_wake_up
  autoremove_wake_function
  __wake_up
  sctp_do_sm
  sctp_assoc_bh_rcv
  sctp_backlog_rcv
  __release_sock
  release_sock
  sctp_wait_for_connect

release_sock() processes the COOKIE-ACK from the backlog and wakes
current, which sctp_wait_for_connect() has queued on asoc->wait. With
16 connects on PREEMPT_RT, the softirq check reported all 16, and so
did the unpatched monitor. v1 reported none.

So I would keep the v1 condition. The p == current path in
try_to_wake_up() skips pi_lock on purpose since aacedf26fb76
("sched/core: Optimize try_to_wake_up() for local wakeups") and only
needs preemption disabled.

If you prefer to keep the stricter check on non-RT, p == current &&
(in_serving_softirq() || IS_ENABLED(CONFIG_PREEMPT_RT)) also works. It
passes KUnit on non-RT, threadirqs and PREEMPT_RT, the SCTP test and the
timer reproducer. It describes where such wakeups happen today rather
than what try_to_wake_up() requires, though.

Would you prefer that?

Thanks,
Karl

