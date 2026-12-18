Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598522;
	b=KecOJJKDSocrOfxfGJwO4YUDv40r/1UzWHIv7CQWjVA+RFQ4+gSl9Hi7M+K+nViIZe8a
	 iU/xawttR07SThuF8rTX5TCo7tie7awhd34q1qrCYiWodM6+il/I52maTfwmOXEQCmZ1Y
	 dcSYyfmxxZXHZu5cbW2oxYosB138morwhEo1s/9XgylEiU91MyrUpyMXUHB5xasKWV04N
	 RGbOIHyfyABXsMrAEDmmRmdoYgYDrwsBTICM2v66CFPzaF+8ioxqhPi04maRp1Fn6zKih
	 Y0D04B2i2of2Xc8aUX8vj2d+IJjrzpgSoTIjGtHTh28dXOtvPNqSThCL3WqwUWKGlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=exqvy4KeG6KpUDfvRpVfOYKeKF8iQjSqiQEF6x+QlC8WgxRFDwTbcLaFiZy0SHL2UQB5
	 cKTmJ4sgrGvaGzo2+gcQSOQAhia++dGaI1+YKnuK3SfBeVX3ZWlXaqT7IlVuennt0Md9W
	 ngc2zfh/ZdxtpQP+bbDUoXlyg4xXVkVEPjjJdFS0cIVo+4iP3/q9JqJvya7NNUNKi2Bbv
	 rxo7PQ5776BVHQULsYBUR7zMx04bwsRVhPhvyyXoE9SoRB9sRKFHgEVfHCHHsh5E99Is4
	 yOsnic15WREh44981a1AN/yy5CaOWagD20ONTYZ7pQ5m/T+dvPoO9iEG5kLXHMEQguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GAVhhkTU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B6C606A699
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B6C606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GAVhhkTU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=GAVhhkTU0UrcEnILD82viWNmjviiiaLmB+3TMStUzBpdAAGSqjHvJKxv8NMVv8OGTFrlAp
	NPGSaZiXHwptoAlhbTu36TF582ue96WhPAOIzCxMH7NsU2jglL3RcZJ1duPgg1sZr7xt29
	I3KRk/NemuHc/1mXkV+ciUgly4/XbxI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-418--8HlYwwlMsmRQMpLBxH24A-1; Fri, 18 Dec 2026 12:55:19 +0000
X-MC-Unique: -8HlYwwlMsmRQMpLBxH24A-1
X-Mimecast-MFC-AGG-ID: -8HlYwwlMsmRQMpLBxH24A_1797598518
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd98d7bcb3so17369105e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598518; x=1798203318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=El3qTuO2DthkGHIWdiRe5lA/CAzxKZ494kT+8zo+JaxJanZ8/Too2nQbMQjDq2c/Q6
         Q26YEK1fB7N3H3GX+MitUaSioO/HzvZ/bEgXWvscSh2tXj16d9YUvRYVCPb1YqwfO005
         bIo1oXHUZn9yVQOan7Uqmvp6sHaL7TIuRN4di+OvEk+A3X/+P5G60xjBed1MtNGctjx4
         LP3JB2xrDTjUCMQnCLxEbCoq+5Slnz+/jStFwHnhQHXQAnp1UUX6oK2cylA4Sg6Xz1hY
         4kp0ZGswmv6lqhBkvWw/71l0kZFT/NCdIrSpIQ5Ry7AUQGFVh87h2lTTZj3PkTM9IcbR
         mCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598518; x=1798203318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=2Oby2oOe4q2rdqJjJHNup4b+IrbT6vccko0z4Zg3nwFHn16FrzGAiMsY9YiQXgrS7p
         LRDHpmHlN0dVft6Lr5RccuJqfm8ZOfR7itMOMY2bTvtEWanggXVHf2cc4tSLKdM8J7Uk
         MZennf0NrSKDBcKgB2Iay4K7AF4Vw+6U3Y4QT2X1i6dV5SkX02Mj++4rjdYw6EvLmPN8
         OPyAkOkDNs9bsok8KVB56iuWrETB3H9vO4/gz0inBRovF87uzGtuP4Y9oYfhaihNqsWc
         pFwOS6aNhf0u46HseGyWJbYwMwWEMR77VIS2/d0nS6xFjd4SvoIOXYMKz3KjDzxpt+SK
         9GEQ==
X-Gm-Message-State: AB4q+uFaUcqr2RzcxUuuZlx6E1bhydyA3Z40Ac1D3IcgNwVGinpvWk4W
	dm+T/jYqoxoihWeER3QYfSW7rY9hQZ7yheRI+60j/Q/hyYOVMDpNzDILmNg+J26sAnSXhbdec7z
	hpxuNB2rGGbGmjIrqn2eCIV35yFVh9BtL9/XLfrXEPGwRCPSwVgB7A9bNuxjJxwSxWQ==
X-Gm-Gg: AZFdTZcI6ikjyQTdLlYiEVWOKzdgzmUQxL3Nn5Wx+b2C1Tm6/mo63cO/CTrGXDkWT7K
	fZ8jLMKe02jnHsHGAr6bB7Wot9EN3tcSrUQr1FOSgYkgUX8y+rMjSCBC4UmVbGDay+NUNKA9veB
	iVz0utNcYxCIS9nj2j3v1L+DhaiqSt64Si+O4RHbhBiVPd5nJX1UZRP2tNIrYOoi8gqleZUWBHA
	ZuYKM/mpXu5GIVRyCxt2AYLyN1GJmbu1IvYGZYDp6y7Sib6E20TEawEqNw98cTGv17COogKmSPy
	euQfpvKhNL6++3G7lOUiLbj1sej1m3neKOyF6CIbjaPw7O/CYEKzJk6DCKmxn/iWcxTPTl+BZgW
	gX/lo17TrfYATW35s+CSkEgz9/vpK8JC2HQ/iVyutCuYd9Ar1QnsDkKRl2qYoASvhAofRXjtIzq
	eTUlAMD+1GXr4+lw==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985685e9.17.1797598517758;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985015e9.17.1797598517271;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm24033445e9.3.2026.12.18.04.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:55:16 -0800 (PST)
Date: Fri, 18 Dec 2026 13:55:13 +0100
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
Subject: Re: [PATCH v8 6/6] Documentation/sched: Replace wrong reference to
 CPU affinity
Message-ID: <ayUtMXh0J_M2gVFW@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> - later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt tasks from a -deadline
> - server; in which case the -rt bandwidth is a direct subset of dl_bw.
> + later. The ideal situation is to run -rt tasks from a -deadline server (the fair
> + server); in which case the -rt bandwidth is a direct subset of dl_bw.

Running -rt tasks from a -deadline server is what HCBS is working on,
so I'd drop "(the fair server)", or point to "Future plans" instead.

Thanks,
Juri
