Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261893;
	b=hDVhVLLzuPqEYhGt/VbGJYB3uOvS2SDAhxriyZMcHeQSd2OrsQ6nSpL8Vq4hH1Px8Zit
	 iXLYMYXBuNf1kbv1djeAdOddLF6OtWGtH2R/x/HK0+D9pzBuxmNj9KuOTxA1Mex7/xRdB
	 VbDnVp8402pcMqWk07hXZcUQ895YK9vbYl4b5xaCXab2kuqPXt+cRw5S7HKTTq6+dkLX5
	 JWp/JLtMB07zSzUfVI3lAexTQTpksrmGLcC5Qt+4vl0eP1RgHjBZ6eSw956VxEMvXWBet
	 eoG7n7NdQ9p8MKRcJFuV6IshED3+bXRifPCJSHs34BQQ+b9z483ya/igVa/y3ZUGCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261893;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=nbwCfPUTn0y2/NEnvR2W0NumBJJzgqrJo05wtYBV3dtPJTH3rS1bLt2iMCLUZlq0j2OW
	 YYHKyH5ERsjFKgg9LrSSpITUHaxHue4mMPs+0u3nILGInwxJAPDG4MfTP+EsbT7kzVaA+
	 Lwdcx5OqHHr5oYKeu6fs4JJDI9XXfE+yeduBJiL3V+6RWIGwJe8wZXnbTJQeibR3+8eZr
	 4zBqF6POlCKxFkbExY5BbhC2y09fVJcfgJ0cD/iqVBkkwWpEK0WjgicSMNT0PE/K9WQ2w
	 Cczjx0FvtW95S7jkhdVIALoLpr0NM/PumYMkO3KI6ht54Lqy7H3FHAHzXzfu1XIHTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VvHjXb0F;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E13606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E13606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VvHjXb0F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=hudvpiGfJT/qcRLZJRLbUt76TiEt2lBCO7BxjV0lk+yn5bfQC0+L/qLk39O6frBXYTZe55
	UVjGug1+u3rc75qNJqQ0kiXJuUWVIHPN2cbywI4YCt51n5EZdL1SATVyts6ZhhV+6F/otu
	cg3O+Edg5nCL5lrh59imaBlJtfpP2eI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-vsxLCaBVN0uNwOCutJHj5g-1; Mon, 14 Dec 2026 15:24:49 +0000
X-MC-Unique: vsxLCaBVN0uNwOCutJHj5g-1
X-Mimecast-MFC-AGG-ID: vsxLCaBVN0uNwOCutJHj5g_1797261888
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so2413189f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261887; x=1797866687; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=VvHjXb0F3xKNz3X8osO35D1bHaXfnrs94rtE2IYTwMYlzwRRBviyrNB+7c3tPXBdjo
         CGs6ZNcMoRX5Kjx8WraLlhX0jKN/u8UpvfdS0HLoeRF08J67C7NSjdQAr2aWnDhxvFoE
         6Fk7PRrv+oE5CVqpVJUQXWtezVxO3kJw00z0U7JNQPfB29HSIS+v2QLO511RKSBP66um
         5BNbf+FDwukmIAb8KpEIc/2DZTeHXI9j/8O1dUh52MimpWddmH74137FTukYts/Ji80M
         UK6eQcC4TewlFW+khyJNJ2kaEuiWNKobQc+8ghXGhAYun5paQkVDmth9yTtoaRSSLG+D
         zTYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261887; x=1797866687;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=rY/mnYDlUiQxZf72AqRUM4SiTdR10mM4gdNtJWJSFOoCb1mCF9uwlMDw8JtVIr+E1Y
         vvZ+huWGtEHtP9Hvzl7EC9I1isMFjq9piUV9rsOX/ml9+WTa9YstFSrDtdPzTbeg1tme
         RkbswpvZlXrhBS79lB6Bk9LPzzbkp+tSar5PCgyWH+WLTGkgNxB/9hGp5rlJtfNzSSvo
         FE2SSlgOv42EisxQCmc6o8/fOHEVE5O5YCXwmfFdGF6pC0reSfKoy/gnAV2pvOijNJJu
         x0lEoyXRVztl9yVQHd4pnrO50+9bqWKT63IIAHB0Dn0zzLzNxp/rStsUX7qKwoheazxH
         l7yw==
X-Gm-Message-State: AB4q+uH50fNzl1zgiHJjipwyoPsHXEdBfyZrOn3BA1wQ3/QoMofQsl+s
	Xld4/5R6G5FZyz6iDKUYJ6wt7bBIjOkAcJGtamn68AbhYLIFHiO3aKtNe7DNj9fMAANDaKA6adp
	crBaoTvzmUtQ+5RLcwHH9Yfbtm5ASVeQP/a3w2bXPmgE6L/Mii9vrt3yFoHH8P6Q5KA==
X-Gm-Gg: AZFdTZebIc3CidNZcbdy4uSt4e5CUq08m+R33uN2vhz1UI0fJe/CtNahH80aokXHXnD
	jiB7WgYTd5KOlfG0pkLkVpErLHX/gMOfXsPsQN+uLrCMCtBk+sYIY1JbR9jOI1HdSHDJVfRHsoy
	rSRtUPNlILk8j2tbo3PRD9mOk28mq8sPIQas35TQpWgpdxJy2ZEEB7JTiq2aMwrZD1XYpyeKdfn
	oB8tPFW5KteyICUUrpOrCHx/QBvnRIBAwzyTSo6cwRNfIL1xVMlfXZxgUaW+3biNwFAgdOoQZjS
	37YMxzmyA4996oUf+7jsb1PKkxdHLIVOdczdzzFU1ze8cGjbT5igtiF1dSxQqkuxv75ATHXxPn5
	EW2ZPzEor5KwpMCbpt7J8zJUP7xV/ehRvpbwURMz/4Wv1azu6fg6JnBuVlMNNgR7+BXOXRx53u7
	zpR1gGe7JGGX7J1A==
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288625f8f.35.1797261887500;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288575f8f.35.1797261887157;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ced4sm11074105f8f.43.2026.12.14.07.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:24:46 -0800 (PST)
Date: Mon, 14 Dec 2026 16:24:43 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v6 6/7] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayAKO81EMctajjE9@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>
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
In-Reply-To: <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while real-time group
> + scheduling has throttling and real-time task have throttling via the
> + fair_server see below),

This is a bit hard to parse. Maybe "(while -rt tasks don't: they are
throttled by RT group scheduling, if enabled, or by the fair server, see
below)"?

...

> + By default, the runtime is 50 ms and the period is 1000 ms. This reserves
> + 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
> + tasks can use up to the remaining 95%. The reserved runtime is shared by
> + fair-class tasks on that CPU; it is not a 50 ms guarantee for each
> + individual task.

It might be worth adding that the fair server is deferred, so it only
kicks in when needed, which is the nice difference from the old RT
throttling. Something like:

 The fair server runs in deferred mode: time that fair-class tasks get
 on their own (and idle time) is counted against its runtime, and the
 server only runs when fair-class tasks have been starved long enough
 that the remaining runtime barely fits before the end of the period.
 Until then, and whenever no fair-class task is runnable, real-time
 tasks run unthrottled; they can use the whole CPU if nothing else
 needs it.

Thanks,
Juri
