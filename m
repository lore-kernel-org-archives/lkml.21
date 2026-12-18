Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598209;
	b=JN4+9RnTSECnLSzmU+LwKJg15W8IygNbEU1qNYj5bVy+qL7aS9ie0mWK44dUrNDRybyC
	 bJVnvWV77to194ITdLuAO18o/LT6aBbC81qEmAghfQ8R0V0SqD4mevxzyD8/5Df2qgR2Q
	 RdCZluyi6qVyVQWRreDuZGcsVt7lKruO7xAP0XeTiF7kolrs5Ea6xtoTyeK+e/Ia6Xbij
	 oMoYJEtymXrISiMlZUPXb5+fIhsOyJivrnlfTkhdgQFksxjpn2/TOe0iMQdICx4scNjy3
	 xKPXmi5hICIfuTa/pGBwLSm+ItTaKoXPDIUYWftlpv8wZPEIBxrgnqu+S/kFmrbD3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598209;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=rClZwp2TqauKs67Vm1Z3JMxXHQxfwcb4OQXE23VK/eyB7sT3WL+6xWTs0jOZjqV+FGZq
	 9emzNdFwv/lzn2CRDYlmRq01m0X2tCPks2qo6eZdq/vlS0xOF+4qjOUgHWtL4NgxGAGBy
	 bAFDxeDbGJaZgBxYQ33jktGpm5ZdDuetmfLBFoLzdezFzuZuGxVFAgHTEE0vYvv7u4nIL
	 ic2HPPf7xRQCUg7zrI5dSPZbdF2Y+YSUnQhQbfdzIzTfV5pxFMj9o01QFVnxpasXtZbj3
	 B4zzSdjYjB5gAe1UlMi4p8Em7UAd9miSrVZtT4lnuF8TkaCOJW/CVnn0CDLRDxHFR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkcTLqMx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A82606A690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A82606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkcTLqMx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=CkcTLqMxe2vBfkXkmGWA6rfXZCoMA8L4BBygF3yBLlgYjJ9GKh8qATt4Cnz+dabkia1/Zy
	/Hj4A0ZyKh0+zYH0KSrzaqRtIvJPmqu4vX0fW0ugauHKkhYXAaYEtgI6nw48rZ1wCQh+Fu
	09Dyi0qoqSrrUtejG9OT12mHzlKrNao=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-KiD_GUerNXuJBsGq_4zBYw-1; Fri, 18 Dec 2026 12:50:04 +0000
X-MC-Unique: KiD_GUerNXuJBsGq_4zBYw-1
X-Mimecast-MFC-AGG-ID: KiD_GUerNXuJBsGq_4zBYw_1797598203
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso17232625e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598203; x=1798203003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=c6qpvtKYdBVl1sFbVbCZQi2uBwgIJyZZOeganBrijtFe3MXblbMhj55YrOuzWXZes1
         r1oNmyRurIketv/IAlYhKuNsv3kYkdayCIN9VguGyQgix7I2V+6POY/V9fAGpBgNyUt/
         ZNhOewx504FBqoF/6iHUEvAPbGiwQ2FFy4a6p5rBRf0R627f31makI/n8MG39+65A9NC
         7cvuPKnj3drh9MTQ48u0H1u6hkwZw+eEAmOfrOgUWUNpg0SDSkTnacZdRJlTeSL+QKxw
         Wlse1cuq1BeaLCfNroE06RHS1Nqr7TbEgaWHoSM/mk7n2Dui7LXKxQlHSGjbXCgNuXdN
         3LbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598203; x=1798203003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=IL3wcg+xsLkBm8caZtzb18ztKPKs9AzTrQP8hjmaEjVMvnFtr/vSzQkVvXOLFoeoXw
         opSGLMHEXt8aMUp7BaFBJUXOfjcIfnW8KqMzxEeu8UbG1VX+sm1aEBvgC0f1iSmnhh/r
         zR4aVd9HkmxPJSkeOoU938HSuv0g1q996cttR+Pcyhu1mPilcWbGQxFpUMkZEzFCCJmX
         MRG6aFmgXINAiZqUk9Hu8Vt4C27nvACiZrnce7LOYaE57IngN3h+ShaWVc2ZRu9ciCIn
         NHOsXRRz3wwWMsCo0izAzomZqhvWz9th2yxu44oThHUvur7NEh1zqddi+rKeo8CqCCyj
         4t5Q==
X-Gm-Message-State: AB4q+uELWEDonJs6/T8TOp0bnOv5rZFjSBCd9cYMzCEPTmVuT9ZMaX4X
	AZbcy4COBdK/Vdc9mCB6vedUnydjpA1PQ9U6s/CldNKQJ5xn6rtudh1UqKPOgTyobGMf6V/0e6A
	2ELgCv1PluVLkU9OfSmooeSuRzLXMCGMg+ZUgCd99aPdc4cvYZoPOE6crg3Zsl+0t/g==
X-Gm-Gg: AZFdTZe6D+yzS4lcpPyCqDPSARi/WA2Fhpa7LwR7Mz+WTEK4oczMKTQDhNTy7Unt8Xl
	smuBbv7fYdf7QMQQ3v50xI174XgUKnhf9i6stMtt4V40FW+UimeIRRIxHu9Teb1ax4sjKnRs7wz
	wJVdSIbND8upbASsNJ3cxJVoN237zac52VRoeu8G+/da0D+ZPcuOtghXvs26K3qkLh/F6IER/fd
	5d/xn4J/hDGTb796iLv9RGwZQepaVCMdqLX7CI3vsdTjUZCazsGyTzEg7VPbr8jNPogm1bDRHDY
	+Vz/vodmqivFn0hfSmyW2O9K6mYNNg1y/PWgPcAEYrEI3xua0j3UJOwbd2jElatu9zgRw4CT7q6
	FUf5WkbtpgW0ZlGpzK0hZfZzWpyynyR2yeeCIXy4jOOfuhFLVIfcLracU6kGud+ZTte/2ISE5mF
	sGfTdH+OLPyesu7A==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32675505e9.17.1797598203092;
        Fri, 18 Dec 2026 04:50:03 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32674965e9.17.1797598202652;
        Fri, 18 Dec 2026 04:50:02 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm300741315e9.11.2026.12.18.04.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:01 -0800 (PST)
Date: Fri, 18 Dec 2026 13:49:59 +0100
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
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 5/6] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayUr90WNe9MDV8On@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while -rt tasks don't:
> + they are throttled by RT group scheduling, if enabled, or by the fair server,
> + see below),
>   and thus we don't need a higher level throttling mechanism to enforce the
>   desired bandwidth. In other words, this means that interface parameters are

Nit: could you reflow the paragraph? The inserted part leaves "see below),"
on a line of its own.

With the Sashiko points addressed:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
