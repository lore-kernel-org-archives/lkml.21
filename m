Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262648;
	b=UqX35rmlDmJmQIHdxdmST/sZOVK3esUHrK6Avt3FZ7eU3wm0FeAcB41Q+dEy3+FGnynG
	 3TT7PAvYkWd7HtuW+dGTHE/WZhDxrVWEY5L9VaFCuMjaOA31Owb1p54+m/vMXgPfM5tap
	 EV4UXEr78+WWysnB+iBVSiHtzgnatIt5bP00RSkc5m7AU9FAX0sTNpQJbkUs6URYcBEVt
	 1n064qc5miWJR4MPutKUg1ka4uGTf0DsdEhDX/D7BDgGlZTLwzh8kQgNaufzYCc762G5q
	 Ibmbw1/V5U/fISNwzRztfLaZj2vO2nJXwyj6IVBMnKOzXRhXlBtq3IzrjJjLBo8plpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fv8W77Pta4AwuDChwIeb57jV3ULiwZFaQ2d3/QBYKaE=;
	b=weFeLeuQnkiRJZ7B+noZsmcyoJuNxw03p2+9TuxkMukjpyOdA5xdh4P5noQCZvDIoV0B
	 IvF2N3g2X1dkx/3OuPIRObJJQTvvU2H8R8cTnvg/tZaUTyj1X9dB9hHdB+p/LxGWHBwJj
	 BbqUOPluyxogg3OOmsLNvJsm4Yl/iGiXqbZIevLs61vQk0bPSZpi4yuikt+d8IO8/NSwk
	 KFdrgrym87MWeYw6g6SASDaMKi2LAwnSlDGEOhIiF+aLf6xEq9d4HPWbBVtwEWxQd6ivd
	 I/wEZmkKVNYtKEW7bcnnV1xcXFtT1DOpNUhul/1KQblKKnzlSYZImVZ8P0QogXTB/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pWMCMau/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EB3606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWMCMau/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so9228551f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262646; x=1796867446; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fv8W77Pta4AwuDChwIeb57jV3ULiwZFaQ2d3/QBYKaE=;
        b=pWMCMau//T7GuB9QdNU2aeq52mncVFwO1RyhXDCPWrRuftvjiG4Jps6TGdsWBqUVkh
         pLYqTpv6Sd+zhC5oZRPGAZHRss7Zil5RzktnauKU9oKhtW4YWebhWXfmNm8Dr3XuQAW8
         8AWHR9QA+ooo6jH6F7iBoV5F97TaoXR6wvAs3AwzJ0n8HA7JV+VW+UVHrGMNrplkAAeJ
         jt1pAvrTY+P0VNpJn0SRrSSto/fLO6panp67f1qWOfMCRdp766CklhzbG7fV9hmjjrUB
         V0so8fox0u16wNay/+EenvYpOPXASKu1ZFqLR+uL6tgCjcwO0MBvW+YwFXwcdA8LfK/B
         IoQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262646; x=1796867446;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fv8W77Pta4AwuDChwIeb57jV3ULiwZFaQ2d3/QBYKaE=;
        b=sN/rlsQ01LOoUIvOf4NBL8yoSZ3xFoGVB2ZRRDJjvo6VmYC4QoN7TQLXOV/gCZEydk
         sSKHBBbQKBuQzbhhtTQv0JpaVZs0azMJozjvrAc5hWa2ctfc0HxKbN1H7OrGnB6RaICv
         8xnwAv/VBlAqPVImzJHidf3qCZGwbr7L8gnY3/f+brGMEBBWyEh3eN1rW0pJNFLLxUDf
         T+HBWQHVdZxgJSUTJscrhDMjF2blBU6G9kd/dayhWGkmefQFFi0OcoR0fDxtUlPXH3Ww
         wtYg2iCEJihIc9gj0WmYCF4lWiZqgd0w2eoKLGnD66sq9szYVLLQsN8fYb3TkzBR8Cge
         rVvg==
X-Forwarded-Encrypted: i=1; AL+hErGuvzuZLi3xU2iw8aTOMkj+wI7skrINl/SRUIiIecwLPZtFbRKlNX6XIWzoA7lyGTrE45cEToAhe7j9+Yw=@vger.kernel.org
X-Gm-Message-State: APuU4Z90cOkIH6xt3m+AiCXcH3Rp9VtYJoo9sWJwQDgaCU/2mjU7WW8T
	oSoKByDLi1qUYSEl3zwKX8oME4IWszIdqYjvv4RohRio0CbcvP0X9FsX
X-Gm-Gg: AZFdTZfnJoN0ZlwZPli157a3qmzlIX9MwLMoMhH+mI76gxTw7RiudWje9WECStNnwd5
	gf0PO8DyFihQHSKTYedxjQ4Ri1T8Q1b0zlmghtvehLWqv+aSF7oZIPpZlKqgrryzuoGd6RGtkuy
	NGQSMOQL1B0HZAzp2J8qCrCTaEqxH9743uPtMwYhKzQ7cASmV1mBWsyYabXL+0ePwOxJtFVYk3a
	3imKCpUgsOGtdV4ZJ+sEloBIUWorBuRquKJ3QyhQc2Y+lHMtX2BheW8QyfqaN0CsW59y/hXJxO3
	2qN7FhQHyaVwc2hu1a1hVZut5d68B+F3DEMPn+RAw1/35d+apmpWjnHKowywnz9Z7Q7WrwlnBfE
	j8/ANecvAQlse0TKbLdTv1q6ljneQN4uAXtDV041m+wt3gwC+MtLYmsWPc00DHKUl37+kH2DkOB
	m81C2ByCkZeidBiYowbqF7NXkCMp05MPhKPE5Iv2eesnqtsq4La6WoVWY6ZLa0WS2WbyTsJoMYO
	T4bcK5epIeUbNI8+9yhuRLGdgNpOGoCWIkQxjrtF2v/arHYkqC9y/Mtba90EQyw6QYCmmlCRaGd
	/sb9v8Smd9y31EQgfGt0QlA7Q8WojhyNtnxlHOXAA/EavmHrxhrjP+6cc80seD1o7R0XhklevlN
	YTCrXe0CYlMFAhpJhSfVUss7K3hbciUOE01oKzN2CBidittP/Qti1r0jDv+KW0BW59wFjJrN3kP
	UCP3EMlMgd4luDy4fWCaxsEldqoPJxRYq3wjPtxXULTUKbwQ==
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bb8880f267mr757868865e9.7.1796262646239;
        Wed, 02 Dec 2026 17:50:46 -0800 (PST)
Received: from MacBook-Pro-von-Karl.localdomain (dynamic-2a02-3100-b32d-7d01-c8ca-f084-554a-f0a8.310.pool.telefonica.de. [2a02:3100:b32d:7d01:c8ca:f084:554a:f0a8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm709754865e9.0.2026.12.02.17.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:50:44 -0800 (PST)
Date: Thu, 3 Dec 2026 02:50:42 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	linux-kernel@vger.kernel.org, syzbot <syzbot+6835d5c11145e4f77057@syzkaller.appspotmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: Re: [PATCH v3] sched: Reset cpumask if __migrate_task() failed for
 migration_cpu_stop()
Message-ID: <axDIghJxSZK_eoV2@gmail.com>
References: <20261120171658.Cf9qIU-Y@linutronix.de>
 <20261125172018.GD2668564@noisy.programming.kicks-ass.net>
 <20261125193735.qrxCdHTx@linutronix.de>
 <20261126104049.GC49833@noisy.programming.kicks-ass.net>
 <20261128172430.69629-1-kmehltretter@gmail.com>
 <20261202144240.GG2668564@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261202144240.GG2668564@noisy.programming.kicks-ass.net>

On Wed, Dec 02, 2026 at 03:42:40PM +0100, Peter Zijlstra wrote:
> > >  		if (task_rq(p) == rq && task_on_rq_queued(p))
> > > -			rq = __migrate_task(rq, &rf, p, cpu);
> > > +			rq = move_queued_task(rq, &rf, p, cpu);
> > [...]
> > > -			struct rq *dest_rq = __migrate_task(rq, &rf, p, cpu);
> > > +			struct rq *dest_rq = move_queued_task(rq, &rf, p, cpu);
> > 
> > Don't you still need the is_cpu_allowed() check here? Both push stoppers
> > do select_fallback_rq() before taking rq->lock.
> 
> All hold p->pi_lock, and hence IRQs and preemption are disabled, the
> affinity mask it locked and hotplug will wait for an RCU grace period
> due to deactivate_cpu or somesuch.
> 

yes, that makes sense for affinity and hotplug.

I'm still wondering about migrate_disable().

Unlike try_to_wake_up(), the push stoppers call select_fallback_rq()
before taking rq->lock. If p is running on another CPU with migration
disabled at that point, is_cpu_allowed() only checks cpu_online().

Could p then re-enable migration and move back to rq before
rq_lock() in sched_non_preferred_cpu_push_stop()?

Thanks,
Karl
