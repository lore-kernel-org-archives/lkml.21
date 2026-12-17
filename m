Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520393;
	b=ca2Sn+PpXsVFJrfrKT3vQMO3dWr6HYirR+GLx4YwrUGbb3FjKFrdHh3wc4l+PhYOhau/
	 oAg+T+8wtkT7KZKZZOAaxU7TZv0hQGKvgOdJdU2R3ba+TOmgKqcicPcCO1NcLilWwnikT
	 iNMf6gnyhFgD8hOK+9DId6VLGOgR0wj+9b9MkkJIZBK9UMarK9W/E2r2JQdT7N5xQS+i1
	 a3TjDVWKHPjRGA7BWyNZELdQ/GIzphU7v+X0/nmjjs7kcZLiMnKXj6n+uIOiAbNojS3V8
	 TnUqkS39vSr2eGXrb3ac4msYpna5b6+AiqGE4lzmuZZqLlKEtQoU7cBVIkvKBH3uh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520393;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oGHvWV40GGYtJQvb/xxg56BOPTk7x5T3yxdZUNbgNgc=;
	b=p7ZuU0aeY7hgB2XM8H7yJqyTIdQYYBNLoitIXFOGFB2rQ0zPJooPculghqfdlnhyZz38
	 7FBh8Qj8xPY5b/7i0ahgvOt+cyKsEPZQDZ9t62ez7hA/83JmoGuIPFDVTdp/aFpo+Vy+b
	 JYfXTXG6REx8fBYZdPkJQuxZbr5YLapReU1q54izm5Bw9AftstTssvFc+R15USXKlmGiG
	 bSEMt5Ktv9KkvUhn4bgBXuZoMnCh9QjuaMCXkbdvPj/lu9HkI9XQs2wvmcKQ6FAC/R+Pj
	 SYcpTK+tTcF50WqlY8iC86ZaC7TfIKIFjvhUmPi/62VQwfIN1Paowoed1V/qsCuAhFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UPD2ffKq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtDpyWsl;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D4C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UPD2ffKq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtDpyWsl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797520391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oGHvWV40GGYtJQvb/xxg56BOPTk7x5T3yxdZUNbgNgc=;
	b=UPD2ffKqWk0uMPM7pJ5lWrY5DssxZFuZb26y3S4igwcdGsd6T9ksaj5n5k7JBpwbJwbmOU
	4kkBgzDy3RtiQGOtSRH+C4barNO/PsCHF1auQL18AgrTLbET1nhMJBEcBiygaTN6cXHa8Q
	hzjEvwUfyuWHT4JfkmH8YzyJznhjQMQ=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-fLoTib3ANb-OSQg1BxwmTQ-1; Thu, 17 Dec 2026 15:13:08 +0000
X-MC-Unique: fLoTib3ANb-OSQg1BxwmTQ-1
X-Mimecast-MFC-AGG-ID: fLoTib3ANb-OSQg1BxwmTQ_1797520388
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd98d7bcb3so8182295e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797520388; x=1798125188; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGHvWV40GGYtJQvb/xxg56BOPTk7x5T3yxdZUNbgNgc=;
        b=mtDpyWsl8VSN458Nj3d2Dxpf75ZvYgzZcnBcTuyJaGkAgYsRWvlBkeoNsyOxS/hqWy
         Fb34vcN7fC53T5CwS4KLUoyAEFQgUd72q6IZdmJG/BnpUYdVGKqhzIXtKcQJx1Q7Ksy9
         f1HJQ5OIuI3ZLkhz1LYdj8jVo0i5sZMNUt9g4GAbVzN8+CBYQNmo/RvjgmHobEPVBQF1
         FyaWkaqctfZ3I47N/5DovouypqcSv+FSId7/eYGlaxS+thcPY5tu5bpRb7VrP+2A/VqH
         Eyevzuh3dYJ2tBVMUsj+HxKsth6qprebwHLJhMxPRr5WKGwnotvXMxOM7jPDxbnxSiML
         1s3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520388; x=1798125188;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGHvWV40GGYtJQvb/xxg56BOPTk7x5T3yxdZUNbgNgc=;
        b=lEbecfg4p6Vk1fxk4UjA7DwJTI4Nyglad5mWHW/Lx7jKpX1NEXQZj9E1HBzJAIyYzS
         b5yVHMol4zfHh/BMt8uALDehk1nRE3XcaqFrpU9/HKXskWbUOUgKns9wWfYuJDyuRACF
         6UjOGSzrVz670i3F3/Qz7x4fyCuyM02vbSGPp/zJzY4RtsK7iBBvI+CgYhJKCvOATAlJ
         H/HEt0+o2na0yrClaVRB6XtaxrHAzINK2YSEEsYLgncxlWbjfuDduah7M2gdGiA48UtJ
         3Snannyc3pjFWMFppLYfZymPiD53NwfewK5sEhTrcM9sFFvtRWPnFnSpkTYV2GKmnXFr
         7K6Q==
X-Forwarded-Encrypted: i=1; AL+hErFG1TCW5ckpYJ6j6L9Q+P92CJ4PYOM987+KRg8m1NEIlntMU09aZBg4a+JP6xXP2k7gPDgbYINnjKOxOl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFFT7XxQbAeCSPJq4Eg2tzqpbQjHHkmMf1aXFpk+/37942++QC
	47HyEnkOgjAiqsMPuSzaGSfWPdOyf3pl+8LfoK8aXEhdgpkXtU8ci3AOmbmcXPAywGg1qJ1Kh+O
	T6vO214KmmwUF56YJ5SuD5zxmaUeKJuEYreKLsq9p+zXHwcFEB0Xy7vESrgTvCWH6h3GJeVY48w
	==
X-Gm-Gg: AZFdTZd32hBnSHu4puVAtho01sS7YndwwCzNPFJXLK1b8rQme0aJ0dG14TqBhTD3WeF
	4k55nzHXj8bUDb9kZpTq5Ytn/8NIob4oUNFOENlTVWtbYrmuMnST/M77RoudHVIO03YwzUaRvV7
	35Pm+C/Mf94mPmuOFdjhAKH0v5tYgP2JoadkBT+nma8p2V+lVhllpEC+TKRuPlBtUFZNprB6te6
	7DdFLNKvI16nYBjxHq3cMqe+SBpjUgI31wT+yGXylcSCUbuYUVHCfkiyDJJjIeeesvNVMhNhkLJ
	yOw3TOdTfnpSD/wvVvbMJ7t8CBfIyGZvoNwnAylG/P/y1ltl6yuoSkjWWG5kdhBzRIhWaM7ariz
	Be6EoxpZEXTLLj7k1d5nSd82bqdgkXBsYALUfgKXjCWgMv1YYNwGOHCS+5ju40eYZqaf8OXpwzA
	rTN54ax+LYdhH9/w==
X-Received: by 2002:a05:600c:6749:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bd9e0cb240mr36694415e9.21.1797520387748;
        Thu, 17 Dec 2026 07:13:07 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bd9e0cb240mr36693785e9.21.1797520387320;
        Thu, 17 Dec 2026 07:13:07 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm12866367f8f.52.2026.12.17.07.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:13:06 -0800 (PST)
Date: Thu, 17 Dec 2026 16:13:04 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/deadline: Do not register offline runqueues in
 cpupri/cpudl
Message-ID: <ayP8AIdgdBngwTTP@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
 <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
 <a7f2d47c-e255-449b-8499-4cfeac5d95ed@efficios.com>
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
In-Reply-To: <a7f2d47c-e255-449b-8499-4cfeac5d95ed@efficios.com>

On 17/12/26 09:47, Mathieu Desnoyers wrote:
> Hi Juri, Keisuke,
> 
> > Mathieu (Cc-ed), this one is small and does not depend on the root
> > domain rework: would you be up for carrying it, with the cpudl test
> > (the second commit in [2]), in the first part I proposed to split out
> > (1-10 plus 42 and 43)? It applies on top of it. The first commit tests
> > the rd->online fix, so it would go with that one, on top of your 16.
> > Keisuke, would that work for you, keeping your authorship? Both patches
> > need a v2 with the changes above first, of course.
> >
> > 2 - https://github.com/jlelli/linux/commits/tests/dl-offline
> 
> Yes, I can carry it in that first part, after 1-10, 42 and 43.
> Keisuke, if you agree, I will take your v2 unchanged. You stay its
> author.

Thanks!

> The cpudl test does not apply on that series by itself. It uses
> HP_STATE and the forward declaration of read_online(), from the first
> commit of [2]. Can I move them into the cpudl test? Then it applies
> without the first commit, and the first commit uses them from there.

Right, I've reordered the branch that way [1]: the cpudl test now comes
first and stands alone, and the rd->online tests come second and use it.
The resulting file is the same. On top of 1-10, 42 and 43, Keisuke's
patch and the cpudl test apply, and the rd->online tests apply on top
when you get to that fix. So you can take the first commit as it is.

Thanks,
Juri
