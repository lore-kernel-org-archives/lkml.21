Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431734;
	b=1J0ULEtloYRN7wWuUkfVaGavR27/5Mtk/TP7nv77XwClL5Z8NbbT9Kjg6qiUqqDFuF17
	 erpFkGx+J5v+BTsxiZaHFiTIFDkkIjFmx/VfxoAqIS3/i6tW+z7SwMearrukIcaXrDnAQ
	 QBRvGC8KYRaudeO+aI9i0NrR6EVxR6Gl2UsSweum7n/9Z8gkDIomPbLELZ6Md34We3tcf
	 8gU+4Wxu88ajrAozfwSo2J28ohlqbDAAk/UUQShbcjolTLc8M5lplu8NevAHLhMCFMgxv
	 DfVY3DMdsTzp1xICRXXx8UnytLFzeh1durMNG72UMSLQQ68J5+7CdsWpSa5IuZrAwbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431734;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=eOhDy2WFHG/t8OrIOQuuC/DBd5gexTNhGjEd16o7Yt0j8VQFh/aPkU8BdR88lI4yC1f6
	 tZS3ZwO9uw6XjzAxe/Yas0givkRLdUAYO6A/AixZz5Vu7WfjyIUzobZILVr6x792IxE9L
	 bD/ozTpRptv1GxeMZYi9QDGez8T+pDFomsw9TNLEVU70FIcvaQsI46De2GZqh759PYPKR
	 eV1Jwo0l6ovYefQDcRF6jvVP/Dn7SMCMhbddDqGAtvGkU8bpWsZ4pcOnvT+9evkgXvfUN
	 x1v1l6whanglWL1u5e9+rDM4woaxebxkIeZ9h5bUOLSU30euMGJxBsWXj5l9Qhj2JyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HMiHuhkg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AIQr6Cbu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA9C606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA9C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HMiHuhkg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AIQr6Cbu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797431733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=HMiHuhkg8ji3IZtdXukKQ9pPL8KeH47BxmAJS2EuRoSPjS6naUw16mXMNJ+8+o8wPMKjV6
	0BfcFGjFQtKaCwm4oj8zh4cwrTG6csIjLjHJ/l4mgtClLqvwb9vpauzRY2SNhGHHcsHIdY
	PqBUyE+OtftnR1DYG/82jMxceiy6ZTA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-454-guLGjbiHMIiXsiUXAOklnQ-1; Wed, 16 Dec 2026 14:35:29 +0000
X-MC-Unique: guLGjbiHMIiXsiUXAOklnQ-1
X-Mimecast-MFC-AGG-ID: guLGjbiHMIiXsiUXAOklnQ_1797431728
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso17590185e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797431728; x=1798036528; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=AIQr6Cbuc0vIw10m3shaVHa/2A/wk3Nv0sDIgVAKC9nyMuKmSywMfDQ1gLM5cO716N
         DYIOD2nRQbuJEcWytb3k5u0uOxIW0vbV1MHzPSAnvRGLlk5TK1isMl8wu7FOzlQjJoUv
         jGBctikQNFeZ78DZdEee1xJr/YL3r96W4QYToww86Dh5Z2WYUvM2oun3PaLzcd9TnCBN
         vZPxMcbR6BtbP3PQnhBOW3Sw/gdkjXsZwUM2IK0/QLmt6b0wwbVsT/D8uflI+XzcN9F3
         BWkzt0ruYNQlu0OjfEzcyoUoMpFW+MpuzTFdXwT1iKJRLTpHpq70K0F5T2Jcmo4GP0W/
         grUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431728; x=1798036528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=tDMOPdCluvuS4nYL74wEZOPt8eQgs1jf4tLA8rtOEwXR28FeAxPx6H+/lRom0s19vU
         GZRAq1++WQ+Rlw2RCE84kxt771pL74VUfZuYOi7N99DpYl14o+M1+8efrvF2qAtdrj4Q
         NPUlA9o46/C4vZ2r2Y5/tVcpLnqE6IGq9Vj8bp4FfvLo7PqBxJV69g3plHcCB26lSeqR
         Wm2MGdNEtJr4kYHU05rw7BpWXbdXZ6okSj5VeifSfGOjFNs2ufBoHvnrHEYwAtc3d0fy
         resWnkzRWJ0jXA7sAvnEukMKBwedbu4b/mXPCIuaDKOtbuZH9v6J4S8PmkmpBSTjJAWv
         1pLg==
X-Forwarded-Encrypted: i=1; AL+hErHlDfyI/IGm+Y/j9fwDSpIlqlLpQLeN8RZGpO1xAK1qHC8KJMEfnVLzsqor0X5AB4mTLJhVZCKT0XuIjLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpbx+7FxsfV80EyvYlUJIasEHwu/6cGEPvSmqlRnNHwJkNesNa
	9bdFfOAS5PEJjLS69556Mte2FOPqadLsmUKjdA7/8t3miV6vLp1MxRDgraihecKeM7JgNM6DW67
	TViAJJq9tckfJZq6EyPivtMpuNWXv8V7wAgHXn7UO0+ABIjoUjpCUZoJQmzeUAPpKXg==
X-Gm-Gg: AZFdTZftl7gesj5zcYaPzTepIP19ixwbq2gIjWRV6ocd24vo99b4SjiGHO3hWyqIuKj
	0BCYUo+xmYTAl81nZr3wiaU22Lgu/bM7sulV64hDJzk9gMiWRq4pJ1RHMShECntBaokE8ozhApx
	5HDzhosPC7F51ot5HMsv+tIE/fmTdLGMwqnoMH6xk3siHgRi4utqHog7lGMyQ0eWyTrxvZH4HIh
	9si4yn3rmfDiXZKGZqE5jAy4HeDvR07twFHHupqN+MLr1h7tOD40BuPvq0SEAKC3AuYqt4PPWxq
	F+/o/WxAPqGdAXx8QyXHNN+5U30jh8uULdW4isXLgI4Zg6NmFTI4/En0MYim9UlDHu2QNjqUVxW
	bMCdXVhkAv7FjC2rXYlpmw1t7IGQd9yTag8l1iIMvnDNWzdx6atSTM5W9t//RBb40B0Lo71mMu9
	fi4KjVYjbwr9U5Ew==
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986805e9.21.1797431728286;
        Wed, 16 Dec 2026 06:35:28 -0800 (PST)
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986185e9.21.1797431727889;
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm5916370f8f.46.2026.12.16.06.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Date: Wed, 16 Dec 2026 15:35:24 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 11/58] sched: Keep the exec_start of a running task
 in normalize_rt_tasks()
Message-ID: <ayKhrLn03NahRkNu@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

..

> @@ -9381,7 +9381,6 @@ void normalize_rt_tasks(void)
>  		if (p->flags & PF_KTHREAD)
>  			continue;
>  
> -		p->se.exec_start = 0;
>  		schedstat_set(p->stats.wait_start,  0);
>  		schedstat_set(p->stats.sleep_start, 0);
>  		schedstat_set(p->stats.block_start, 0);

Makes sense. A task that isn't running gets exec_start set when it is
next picked, so the reset only ever hit the running ones. It was also
written without the rq lock, so dropping it removes a racy write too.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

That said, it feels a bit out of place in this series: it fixes sysrq-n
for every running task, and the deadline effect is one of several. It is
already 1/7 of your sysrq-n series, where it fits better. Could you drop
it from v17? Feel free to carry my tag over there.

Thanks,
Juri
