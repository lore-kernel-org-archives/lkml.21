Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333435;
	b=5jd9gsKi0lA5pNPugfxnaMwydSF294ZxT0lOFHsjEqOSLYztVWbIoEiVkNejqCcUDzQz
	 o/BVMuU8aq25Y6Iwqmys1AOZCS95cefyMyOFDjd0NFwjSQj0ajdUOdIRg35rIjxcuDMWI
	 pPUaGqHSnzJD/9m/1/6ng79FD2WgulYq9YfcwKddOKcFVjMEYMe6fR126vDu3B3HAYkKf
	 uUKC973x0VA3iPY+NGQh0y19qN6MUg+LcZqfckV2sEJsOD6uoXmvqKMcHBmbVGWmL8KTH
	 qHEGPi58iXOy7iP71hfqRxI+z2byNnABeisNC2BwFtY83H3Z4zrUszloGiYkVEudjSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=N1/riwXDIuw6l8IPQt1C4MSO4wlQ5+5CqOBWMvjGHkA=;
	b=wVWwL77e3lMO7dH/NBVpIo2hdOjsuB1Xd+pPwCWxvKxFBtD5SSZGWW8ixzPTiJyQVZt+
	 r9oQ7KS0IjwEFh1SaIrexEt7GKkGs5XH0mRUWFTU3zRpyWmTKmjuZX0fy6dpTPyhdiquD
	 aSkhF25lPoVJoauXzfnFEcMz83hJF1y6g26lYrndUucvj+7hkn5y+fVQQ0rgb73dOLi36
	 4mMbETO2q1emjPOH/twhLD8uhJGWnenKO/rWJ/oh7LnUgKW+x8Ghiqn49h1+83eUkZpBn
	 IhizSfr8APxMo7t0U/1ku2crtH/BpEbLyizTQoAV0AK3Fwgy4ioMX8B0yTG71+ACFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fLrMbNLq;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A10606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fLrMbNLq
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93a40a9a01aso126427285a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797333434; x=1797938234; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N1/riwXDIuw6l8IPQt1C4MSO4wlQ5+5CqOBWMvjGHkA=;
        b=fLrMbNLqmABZFdfrZaTE/J8/XmGzEcTJ31lwZWtBQBZcKFkWeBWPkP0nS/CWNgzKuw
         aX+CYbqIhBfDNheqQN/F2VecbAc46mr2ooJdeqq5cLDartBIj0ZUhd8eINiWK/ZYPJWn
         fYbHJ8DcUXMHK8h9pC4MyFUG1DV08YbvSmTDlSNV1XX844K+Wnq42WL3iUCNKv3zFxia
         PcZwWxQhzeAwyukgdFGk/ArJyraO+8fNvj1ALt/w7tdg+dqC8g891I0XpxK7iE5yVHwz
         imJ7hh247X/8VYdJFQKpx62vHNvzd2u7Lt9EZpYBGCEe8YxjhGAHxDfyKmJS3atyh1ix
         G/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333434; x=1797938234;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1/riwXDIuw6l8IPQt1C4MSO4wlQ5+5CqOBWMvjGHkA=;
        b=L9RyLW+D5xh4PFkXwc6VplqJu+1uDy4750icQLDeO7pS+ToaiNg6DvDZfab/zaycS3
         1zE9zqngQEmU8Ut05pWVSBQ8KXd0ACetj7920L+UCzCOSTXcuFb9DFfuMwaCMNGRFx1O
         kpQnmvBzFSMFtS9uE2ofAp/TX+DmhcR3ejuqxiEqd/xA21dggs4rOpRUM/0zDsja4ID8
         VoNQIRKdWHiubKOnUxpEuwbIf+ScY89l4tIQ8ZWL/y2wkSa0gIkvxwJaeGNMACD/N6TH
         is39zTBvDw1/3d8DqYuNY9T6Ogt95fuAU7Zv/tgJAY4jDIoFbJuf87ibe7Ax1eV/idzf
         X4bQ==
X-Gm-Message-State: AB4q+uGVnX2HFoHPq9/tJqXnxbO9ecppocwczz+2aPxq8ozwIqxJD/Lj
	MKe5SoMts2cJm/RID4S6NGNrDWsWLxQ+8bnTq8SmuWoN3JMskdwc+m51ZrD04Oz2V6Q=
X-Gm-Gg: AZFdTZcs2LjH3+u0U4SXA0QgiDpVbq49d3Y35Bsz0f8XGUhVEoSElMdxKu7AKPGRTCM
	xpDe0llPWkw4d9Eq1i8hjkQm3VBwsv1nAsPgz5CArmkxR+mj7yZOleRtJyq6YWag7k6Rw0PEwX/
	Ia135BK8zWpeVxSzWYoP7a+H8A5XRctSB0SiLW3Wn6lBduIeCQAfB7ZE/UbND7Rr3VTq8AE9y4n
	WGYLBNCLcH1stynxmahOW3Go+FXohruyir0fffGFP52UMPz4CavJPbgXhTVHDPcyGI7AGO7dnH+
	GCwTNo/bOTbLrmsG2dlKf59OgjFG3UUI5h0JLDcfiV04dxhwXi72yqm4kmRsdYCFZJRJa1Ko8Li
	fHk5dk4EF54VeLg6G9fWImTEBZEAOJR5inNcy6lS1Z4ptzyy7EPk2qdDxbqRlYwcITtDecnP2VF
	/xG89zd8e90eZGUGrGFUq3VDczduSCs1X+ry5FaEoYCw3q/5FYvmsW73sICnLBPje5aaCX/Aksm
	IFwDKG1cMhSs4FutBd2Bqb1DqUGjqBRMefukiCtMlrZ6kTyvFcwrB3hYFtQjgaNB+Fy7I9o5rbG
	FiDqMhJCDrTyyBoMYoFrklmVHWze7966VM2SwcbbEz72d06aTatnBBH6a9o2gYzsjcjrSuX34tU
	EHERZDw==
X-Received: by 2002:a05:620a:6cc1:b0:94c:4b62:e70 with SMTP id af79cd13be357-94cacbb0f56mr327603985a.0.1797333434206;
        Tue, 15 Dec 2026 03:17:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb3024a35sm90823185a.34.2026.12.15.03.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:17:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Bharata B Rao <bharata@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, jic23@kernel.org, 
 gourry@gourry.net, rientjes@google.com, weixugc@google.com, 
 ying.huang@linux.alibaba.com, dave@stgolabs.net, yiannis@zptcorp.com, 
 kinseyho@google.com, joshua.hahnjy@gmail.com, yuanchu@google.com, 
 linyongting@bytedance.com
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
Date: Tue, 15 Dec 2026 06:17:13 -0500
Message-Id: <179733343303.3044166.13805642985126622564.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 11:13 +0530, Bharata B Rao wrote:
> Test results summary
> ====================
> All runs are on an AMD EPYC system with two DRAM nodes and one CXL
> node, comparing NUMAB2 on the base kernel (sync, migration in the
> hint fault) against async-mig (kmigrated, default batch of 64).
> Detailed results for each benchmark follow as separate replies.
> 
> - memcached (8 worker threads, 100K GET/s fixed, 69 GiB promoted):
>   While promotion is in progress, client p99.9 stays at 79-85us with
>   async compared to up to 198us with sync (4K). With THP, it stays at
>   90-104us compared to ~170us. This is at par or below the no-tiering
>   baseline. Async also reduces the total promotion work, from 59.3s spent
>   in faults to 17.3s in faults plus 22.6s in kmigrated.
> 
> - Redis (single-threaded, 100K GET/s fixed, 77 GiB promoted):
>   With async, during promotion, the client p99.9 drops from 170-359us
>   to 58-64us for 4K and from ~285us to ~61us for THP. This is close
>   to the no-tiering baseline.
> 
> - Pointer-chase microbenchmark (32 threads, 2M promotions):
>   Time spent in page faults drops from 21.8s to 1.9s (mean fault latency
>   10.4us -> 0.9us) and kernel CPU spent on promotion from 23.3s to
>   6.8s, with no change in completion time. Batch size 64 costs about
>   40% less kmigrated CPU than batch size 1.
> 

The results here seem compelling.  Overall less system time, with
on-par results to Sync with lower P99+ fault times all seem like
objective improvements.

Just from a cursory scan, i didn't see anything addressing charging,
so I will assume this all gets charged to root.

I'm wondering whether that's acceptable or if we should find a way
to charge the work.  It does seem like it's analagous to kswapd
generating demotions, but it seems like one task could steal all
the promotion time.

Then again if there's sufficient hot data on the system to cause
constant churn to the extent that this can happen - it means that
warm/hot data likely exceeds the size of the hot tier, and tiering
as a whole won't work well (e.g. turn it off is the right config

I did see that the first two tests did not have memory pressure, so
the promotion rate limit wasn't exercised.  I'm curious to see how that
pans out.

That said - these results are promising.

-- 
Gregory Price (Meta) <gourry@gourry.net>
