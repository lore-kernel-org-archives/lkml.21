Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432864;
	b=ZpecrT1ysllh/yqtpeRv/IZxgeJcjvikZJ+n8JDmvejeP/sLjvaLjzzWTCz3e3Jpc+mV
	 f2NeD6pqor4vyhD7L0QdG6gKKigewjjdXZuEK/2mQJt3pt7smlCNL9zP2Tg/xDvEz3Smg
	 m9PPpEbvlONJ32vaFSuqm/H/EYlR7IP3DVeowWqbEaMPyFhBUNxBucQDYu9Orfr71uc27
	 qxTCrKPGKosCV+NDDWb9Bd+UyQ4gr5sIK2hxe3ibt6BriFrXsFoI6CleI3jYhGxvpBisF
	 ruXfuOnwv7/UfXVRAof1gjRblO2TmFaAvsIe0FxXLsTPwxlJwZefLHHzi+Xbyk92/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432864;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=o+xSzr/VnpnISrx9ot0bEwl42JXq94hE+zH8vWJkhr3U0uacy9d/fgZ5p6dt0hJ5Qbnj
	 2ITKqK43FeEIU5AgyQ4oe8jiPYniLOTUDykkWIB5ZmqShcv2kx7kHzoTY+bLbB9cCYU+R
	 F8wuCJqo8bNOT86EyMKSa2Pw1dGFv6Sd+KR+PAHC1pSo+knQLxgYH2mNAYpVSegjM8wVa
	 68ao4ns+iNcoStg4fq9vsqKIHoeBcRy0LIHP0m0DRkh6Lbe7EIe/sxky6VAlVpdyQU1zD
	 bO2496c9E4Z8rm9ZtNUsIc1TFTRuaeGwgv0nIu6EHdnZw7QwHVNEOHnrN0gYo/ndG1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b9MaIY93;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A638F606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A638F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b9MaIY93
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=Y+f27v5hfPen7DFkrs/6mCH8oioMOOalyRKWRFZXQiR2itJGvxPlQmVrK/Horq/O24jgzK
	FJnj8K6OCU0filBGS9cyRNXr0oY3czHXRTDSfXgfkLvFHVtzReXAcaVzo7jY0Vz3CmUY6W
	QPyr5/68BbjlFC/Q8SVFU5GOroXwyxY=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-rU0KAGCkMnueS4tW9MZvNg-1; Wed, 16 Dec 2026 14:54:20 +0000
X-MC-Unique: rU0KAGCkMnueS4tW9MZvNg-1
X-Mimecast-MFC-AGG-ID: rU0KAGCkMnueS4tW9MZvNg_1797432859
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4903fc8537aso1624161f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797432859; x=1798037659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=b9MaIY93hUMDwUORz4ujO+fGLkuSoZTkII4aILOdRo7O0PL+k3fERJ6I6cbCvq6xSF
         ePtkDSjcHmP1BDHSYG6Cj/T80dBHGT56WjYLdKj78bx+yEV0ibq5WoD6jIJxsPsNtd6l
         ACmOnIev/bTAKYmhraB1gOUaRFutiqviXFhMAXr8HAqpcmVm73lpdCohtqRgn0CqWqoD
         a7btCySwfLyQ9jpKvq2BVJ5TWU7pOj6TT+pQ2/ru76uTGSDnMi+gCJvQchxzC+EDxS/a
         IVVPfs8ttTVclzZSL/8h9OY3EEiIN3/rEyS09SMsBhsqKoq9RF2seqF0BzPjCPu8Qdc8
         bWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432859; x=1798037659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=ZFgYjfTfSOlqxXR0R7ikf/QzSu04LU+XTGN9EaIi1C1vsIAEzOWfVcCmWdg6LhWD0G
         OvUEuJiSVNAU7s/Efz+UQK90wko0zRHiOgY/bSOl4MZx/oAfIFhlkWKmvPvOHdtm8ZfS
         lrv8qNvcuuXK9GLlILWQiuCaGQzdKJDGIiimtmY8aFdNXt1OQmHHrVEVF8OeT77jZVjy
         rMSY2xhx/eETRJH1mi5VVyWnomys01GW6J4yQGbb9t7neQ3l5Dfuq6IbVXunjyqQmdk+
         /LizrzAgJ8hBsQ0yhspjfr5Rt+1EDYqJFhGYz+aR2ukH5qahXbggIWn6Fj1qiaMKGJJa
         6IKQ==
X-Forwarded-Encrypted: i=1; AL+hErH50Xbkl7K62gDSpycCQD7GMVtGym4GzA6a/Nq9e/scbO3l0OOwI4FPC5f0o5gDcdZd6Bi+VRnx1SkzoUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4BC4KroGBSTn1ncW4kfUXphNQeT0OFonuYQt0EK0Qzt6b6tY4
	MB2qPsTrK6MM/CXM1k/RTRZcx+AsPvf2e7PW1dBIPUFHwobix5xQkYb4hFRWHX2mhfW2s8U+q25
	o2sMzAKcjpfvWiuTUiVf8EOo8GpJvN7H212M3d/2sxAPQiYdPt+79iU/xOT4Zt+YyXQ==
X-Gm-Gg: AZFdTZdVNId8l80KMsYmWZmon8BGRiJ4XtPVbi1Rjx8n8Bc5T/+j0OPBqzYIzyfcraM
	7LnWPVwnj1a0OE/4vBYVhknsKZFMzT5XljgJIxk20xWMV4tTVXTfeNAa0Tkc/t/eRiW5SPU2Scm
	X9R/6KJdqS0YV3+oqdlQqvS4NHEYibUiff3IBCTZVyxEpk+drlAt7Hv66C0oqQ/NFtDkW0wxbeQ
	8V5DvsAjEaXLSAceQfa5f8Ns3hd+7BOOSm0e9hl7ueo2UpPuobyA8QvWwCTtXN3yx2kRdoT0Cgg
	KbpUsIJ8ZAXkPb4knyiSvsUc+aECGXKbnzCaGqpTKHArAowW7LbFpaIPB3wU7fFMNdwntPlWh0k
	UkQXAkqeqGWe0ukPraMH2a51EuOUl8x7Vr6TBJLIIbSJdc4tLdDitV736T9bvlq21w2Z2FJg8Te
	Y49zJU9Spd06FElQ==
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51793035e9.19.1797432859488;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51792575e9.19.1797432859122;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm46855155e9.4.2026.12.16.06.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:18 -0800 (PST)
Date: Wed, 16 Dec 2026 15:54:15 +0100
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
Subject: Re: [PATCH v16 42/58] sched/deadline: Cap the runtime left of a
 constrained task at dl_runtime
Message-ID: <ayKmF53pbRGu0KB5@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The checks below let a constrained task keep up to its density
> +	 * times the time left to its deadline. After a change to a shorter
> +	 * dl_deadline, the deadline can be more than dl_deadline ahead, and
> +	 * that allows more than dl_runtime. So cap the runtime at dl_runtime
> +	 * first. An implicit task is checked against its bandwidth, which
> +	 * keeps it within its reservation for any deadline. A boosted task
> +	 * runs on the parameters of its donor.
> +	 */
> +	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
> +	    dl_se->runtime > (s64)dl_se->dl_runtime)
> +		dl_se->runtime = dl_se->dl_runtime;
> +

Looks good. Outside a change of parameters the runtime never exceeds
dl_runtime, so this is a no-op there.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
