Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034782;
	b=TWYwAzdefSeXGhkwDw5WgL4AyEY1XfZcz3CMurisVJBpGThTOQyZP2gts/RffGzyJwSn
	 FbXZU7VfAOq70TEgHjk9LrOpxawT0xEife4zMmxteENwmPA1VpDcW4GhCZM5g1u6dTCp2
	 mSdgxPEqy8RKfO+U3Na3MrIi8TU1lkR/oLz7bHyITQqW/E26dS1LfSjtzTL9xN4XXAUjv
	 uIzwquLhweC/LC/tgAMMgMGf1riHzsmfG4kTz9LIhbKDyzYs/cfSqQ9mMQ7iK1gpfNS7v
	 Wf5dGny8UPqXbv000kwb9LHroF4LJDDvnhr/c/xq+L8cvfCOevrT84dal4Yxs88bdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8ERAOeN8yzKBWHRN5cbUoIjvQECYnAYA3479Ifami4o=;
	b=qWVvA3+hycFwjjfRj9eISfPWEhVuusVmCkLC2E9ZNreUWYkj5dGj5HZsuPqcKiHTuyNI
	 9FgvKji66gj5yM4EuiwfuDnlsAP8QBQjuIvA8a7NuWi2uBrapwpiKeOwMlEvcbMIGARrf
	 cQtnJSWPkMssCOnpkUnvCobDVY0cg+4oRuxBBHwm+VlxXuodDVdGx7jc79b76110Uae2j
	 BKpjNrf5H2OCWBf17nZECk9yLqoCewj4NGvvb2UjNz9rba6qkSpwKh4wtQrqc4BcYYRwD
	 ECXGIbixSJI9XRVPddCWB+Bqud2Lujkbskmz8F2Rvfxu0j4nlovQTCqnzWd6DrRoeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vwTNzdFz;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5E160A262A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5E160A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vwTNzdFz
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so17586885e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798034780; x=1798639580; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8ERAOeN8yzKBWHRN5cbUoIjvQECYnAYA3479Ifami4o=;
        b=vwTNzdFzEWPt6wEkpnVG28AOJ/1uheXbhyVHe3XjctfnLcVOEpajqoHPqQancRSGLt
         R08ghTcOiEyAC6G4t6HopIuXRFVyeYPxk5p+1ZpFVLIA9UBZjIzqCpn2OmBt+rFJEQld
         vvWXvZ8nzCkqIGpkYLzTAoBfn/4H5+W9qVi7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034780; x=1798639580;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ERAOeN8yzKBWHRN5cbUoIjvQECYnAYA3479Ifami4o=;
        b=0BDeU5kdghS5YAG0q+km4+vVVo4n4gZqUCKMH5JETW7l5iJ2vaNUhPh8BPm5DnKfoq
         georfDC/ogzQd0VTRTiCzxy6uTRl9HBhSJuEMdCSCFvKuTcvluDUYqZi883CKikEWxaj
         ZrMnZtrTvsS6/W4dvWzqKxJz9cCZgPaVY5z1r5RMrwAmnO+PZag/Ik+WT4L5x3wVPAHj
         TQFOkwIxrrxjFgmKbBfNXAy5MTaIJT1Dxf3VxRqxwo2RdV9IClxUnwvNlKAtt8YzMLU3
         WImrFj3Z4Hw80M6B37uBxJgRRjJzVARVlSg7kjhGczeia5e8arU6QWbVW+oV81SZkVCl
         OV2Q==
X-Forwarded-Encrypted: i=1; AL+hErGcSiP3A29fY7ai61LyC5q1SkTtlzxFeUvJrz4UDOkOWhNaEKT+kqzX1G1ZPXx9NIubH2O12adD7vHU+T8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs0X/ZMin8qOu5CzUmYjPMZL/Ix7m+FTRotQQBI8fThYAna67/
	9IWF6fjbc9Ty+au5ZwYyP/i3U8MYu0qbqpD5uMJNTS7+EHisHsLqnMoarTTuf4JgXfg=
X-Gm-Gg: AZFdTZf4uLydCgzAmdT9O/++2YVmQSwUrCg5u5qs2rBT3aTrItH5tdjaDOkjST+zO87
	e3FxdbNlNSKPENMVdG4U38JVqYcfGOxevVzzomp5oNkDFQjGBUis5r4QY/xUq4ZBu7/sCdak+0g
	amVuQzszzmRQUwacA6meE2naJJH5O6bUzzcsPUtrOV/8ZMcQDCD3N0s+Xcos1mLWw/j2INoeL1B
	9IdGKcsO/23fheVIBy2NULw4z8epntSmQgmJciq5Xn1uo3seJe3HL7Dt78JUaoA050mh8wtbIaf
	VkKSe/7D3aoW3b7RbvIiuADKHCC7K46oER65M/IbCKyco6G1ldJfCSzp5f0EU19OjFQqyqU8Y1k
	aHiXrsjabrAuyfVfLdVpOXW52ZBbzfo+paQTgWPCTfikccfoc01352YLDfYJrDj31rzWI9NlzhF
	/FWHZ7Drcq/MFu0pZ8U+iGOoMQKoQMirgabJEwTocBC4gQr1azTF2AT63y8rzrB0s/odgBlQWSu
	D8pr+n2nDV0IKdfTdyvQVbBD7mumEFIDntMF0UXp06/Ab+CsQWpo3IBCW4Lbpu7BZvcqoeRhtVM
	dM76DrdugWvFQqMxAtRvQaAVqWtC2vTuZX1kBZ7t8CFIwT5rD+5Pkx95ddu+wGivj2YlpuCgtGV
	UyJTBcNHIrCuOaQkZg2hfy6O9UgT4JSi8L4ae54JSvyjk0Lyiw78D+tsLJRRdUo5bFmqawoLHUv
	KsoLPOFVjJlnn6YLH0lfrIGgg/ReVMAM79wB95iD6f0KVn8/t2CEyPWled/aXDaKFoHKh2JaUa0
	S3flMFzSsyU
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr97433535e9.15.1798034779978;
        Wed, 23 Dec 2026 06:06:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::c01])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm127182035e9.3.2026.12.23.06.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:06:19 -0800 (PST)
Date: Wed, 23 Dec 2026 14:06:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH 3/3] sched/psi: Inline psi_group_change()
Message-ID: <ayvVVzmwK0QbDjK9@chrisdown.name>
References: <cover.1797236338.git.chris@chrisdown.name>
 <f5ba3a23fceb81df08a3fad2db5ab987cfd96e48.1797236338.git.chris@chrisdown.name>
 <ayAZ4uNpKZVXLpJE@cmpxchg.org>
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
In-Reply-To: <ayAZ4uNpKZVXLpJE@cmpxchg.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Johannes Weiner writes:
>Hrmm. I'd be worried about i$ pressure on workloads with a more
>realistic text segment.
>
>Would you be able to test this on, say, a web service?

I've now tried this with MediaWiki on HHVM, with each service in a cgroup
five levels deep on an EPYC Genoa machine. Patch 3 doesn't obviously hurt
there, but I can't show that it helps either:

                                        fixed rate          saturation
    requests/s                                   -  -1.3% [-2.5, +3.3]
    CPU time/request            -0.3% [-1.9, +1.2]  +1.4% [-3.1, +2.5]
    kernel L1i misses/request   +0.7% [-1.5, +2.1]  -1.4% [-2.6, -0.1]

The fixed rate is about two thirds of saturation.

I'd say the numbers above look like being in the noise to me. Meanwhile
perf bench sched pipe improves by about ~1% on this machine.

So it looks like on some machines and workloads this is neutral, and some
it is an improvement.

No rush at all, of course, but at some point let me know your thoughts.

Merry Christmas!

Chris
