Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343114;
	b=FKK+z8KbgBAQA3hga40wcIIT4mevQBVxsaji//KXbZgbH+8NQBGbh5Oj3AQ005ukoCkC
	 pX9RCyDIcPm3e2MJWEYplN+QhaS6LCBjOaJYmvJVGZ2hoWQAqSOApeFXwKHQtiTTt8oeK
	 oRVgKGFUoxWC7VuYfvXZScfJpRN1/pApmt01EHB0HWmtfxVLmTWoCTf+vncqLJDn9lmXg
	 AD3PTQQcZXBeC6/bEqTxyNDyJx19isy/3QAqBTAYP0NIsXrcYjFmkG56ZxXmOSwyXsl6E
	 UIKrmKSGZN/uAyyeQtUlQc7XOGzlVSJVFGGjZ96erT/tjIlmKfrg0NbPpixsIIxETaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FYLfThYI6V0EaHAenAwczHhbkjzk91UEj/Josp3nVjo=;
	b=sjx7HtWgEC5BN2SLIZqgUJ2+kGvBLBivkNpcPcjRV6xFNFE+BvuVFKc3TZ45C0/pxzjR
	 x4vMxFpLN8imdt65KZ47Z92jO+3m/wcCblxTWrw6NbqiZn5YP/CBaLtc5qAikdEJR284o
	 px9ddw2LHmxHBS/36O9uwC1dJH5FssQFGOO950pCfvldQCZGiDWR7QhkisGssBo2uW6ox
	 4zzxsLP5L31mofaGj5ZSF0O3A9vH8snHKGEQ9ON0kWSWg3jq5FYccyyXtztdFxDIziDZB
	 7Sp/DnZmpVisj+MziTpBB2OVrPzbv0hbiSsmsfIuVmKG/dPCcQGy3AqDQpu6wJELloA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKoiUx3f;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CEE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CEE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKoiUx3f
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so222110b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343113; x=1796947913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYLfThYI6V0EaHAenAwczHhbkjzk91UEj/Josp3nVjo=;
        b=HKoiUx3fXnNbFqp4lyxCH30gvyPPMy5YvV/WGfznF3C0d1f/7XL5oSDe7ixuxx1kjA
         I84+xQ8NzoRwpPnOk9ZZJZ2oUX4WAbe3o2LOXpZL4OuU+p2l6QoGhidd273jm+OEUbGF
         kz8Gj+YVDc6hBYX8mLv8X65fpgOvm7MmCm+lftEXqSpIwyNVbzPljMqFDSwldR7tFsIb
         oakXVHEuJwH5Xz0hlv/Rg0IM2U7C0GTxFBPt59rAkLMCG2uNqIPIL6taPXQg4HKQywXq
         9YTtJQKjgTjSe0TS0+K1Mffc51Xa3o4tzRZVuFiOseZFjtkrB+tBITGE0urj5LjU5eFX
         EO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343113; x=1796947913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FYLfThYI6V0EaHAenAwczHhbkjzk91UEj/Josp3nVjo=;
        b=nizuhHsy+LSj8IfL4mlBEmkHjMX4SbRDuVBFp2210zWH9E5rHMMHLwHJ7hqN1b4+jY
         4m7WPz4NVFwtWH1HNYHfujxIC+24JOwVRxovjf/sZUWNgMZJkf3tj5Y7VWpQcZW1gAV+
         cG2JjfGdJasv/IpvE+44pgWG57uppp//dqBeG/PwqiZQGUShFGDbgqDuwjCR6Z745Mf+
         YsscA9gCHk1e9MqGGpLTZSNGbBO8rVvI5RwTXpVYgKglb8+VcrLZvJOtN0b7q/13SnxV
         dnv46aLjolBkETUh5TZtoc2TPn4uz8t29XvZgLhidj3njqYGVglbB6X1/58DSiPMLw5e
         TgxA==
X-Forwarded-Encrypted: i=1; AL+hErExMv+paJ9gVOhm8iUIVAkSkWxIX9bas+M9xzTDDzQqIwP+PNcL3klLOTpUl8ZVpDkTkShq1EJ55TKmvAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hFd/icDMM6LU9WwXGXul1ABwWbZ5BYh/Fz9yDDy2ly7NpW+4R
	EaRIC3BLkdCwfEtKK4k75gg8Heqd6J8XTBkAo3SJovNYPRb9kCsUH3QQ
X-Gm-Gg: AZFdTZd96DaoS0INhGNuAZE6F+/y+YZe/WlxMpBwKnVFerEvA1AkORzkSlpNCaAvKYP
	VyMfzs2Ygbi2vZsI3fcxWzZkH28W8kCzbe00hSjCY71aWVXm4qdG62E3L6HlbW1b6wRkE231EoF
	x/kenqFg4IMtgDRd3OFW1jZz3XOgqrYlkwAtclhP1dPePuqRV+PJL7++GI5z5n28XccuXRxIL0f
	y3UC+lUXniAAX4W1LrzJj3LIA7b0gCxoA+0MaHaFfGcimt5x1blG4R22uFNkbwTx7SNEXcX5YNx
	sfPXweWxe9rA32Mk4YnWGfJl4i8RtGU8Trtia4321k2PHNbCBAUBKtHwpPqxQV1o/rDD7snM/20
	BC1c3Nwr5tV5EKVF+gRybIw0MR46QhJBGdj8he5kZn73BUG2RsNHaNdK8/KDaZM53A9OKJLwpq9
	Bqdb00S6H91aEYPaiEVkbhpEKRnFpO5RNiQAhhN46s4uQ3NfCJN06SktCnBQizLgC8sfZ+q7gbA
	8Aw/q+TqWq3AbgknzmeP/zv0O2hnPREzU5plQ8DbO879Qib36nmrH7FVeITbaxMAmxNMm2kKTj5
	tbHtAVe54xSjm0kSRbAiPyraudb9ZG8boL3QQ6ZmkJbDoA2bRwe+eU1+UVFfAQ+6GIY+a4beqbp
	wvWcS3hxvx12Eg7tsyN8=
X-Received: by 2002:a17:90b:1c87:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b5e06a76c1mr149144a91.57.1796343113027;
        Thu, 03 Dec 2026 16:11:53 -0800 (PST)
Received: from localhost ([182.216.53.174])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm1796115ad.60.2026.12.03.16.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:11:52 -0800 (PST)
Date: Fri, 4 Dec 2026 09:11:49 +0900
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Make event_enable_count_probe() count atomic
Message-ID: <arefjnvfhjyhkt4ffqk6ekjy6etcnqec4odtgmpeamxvsdgxjp@t2jnwobwfyju>
Mail-Followup-To: Jaewon Jung <jaewon8868@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261203025249.2117813-1-jaewon8868@gmail.com>
 <20261203045851.2243395-1-jaewon8868@gmail.com>
 <20261203083300.7c042643@gandalf.local.home>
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
In-Reply-To: <20261203083300.7c042643@gandalf.local.home>

On Thu, Dec 03, 2026 at 08:33:00AM -0500, Steven Rostedt wrote:
> On Thu,  3 Dec 2026 13:58:44 +0900
> Jaewon Jung <jaewon8868@gmail.com> wrote:
> 
> > Concurrent callbacks race on the plain count read and decrement.  This can
> > lose updates or turn 0 into -1 (unlimited).  Use atomic_long_t and cmpxchg
> > for the decrement.
> 
> I'm curious, do you actually use this feature. It's been something I've
> been wanting to deprecate.
> 
> -- Steve

My goal was just to fix the races KCSAN reports, not to make a case for
keeping the feature.  I'll follow your lead on this.
