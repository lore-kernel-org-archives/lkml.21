Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878220;
	b=T8MNDYL7F/CcH0GdI8J9a59L3YSd+Pw9oGpbmnLEZl00ETrzkBKbHKG2vm827shfQt0x
	 XvhoWdQvsgHFIQ+BlTto7cQGKHGQaAEy4NrnkET1V6n8QqqVDKxEHqwj9o2DZGGUVtr1I
	 bc30PKo3GMbuj/wNMdDwIjbYl/Ppybv2GW4e8A/qhFA+YIE5VTg1eMfHXt2KybWvF4nFo
	 e8a8uqPiYUF2QTv1OZ+yU2CVMxmj9OS99Qn87KGivBwZ3kSKwbZyPpcXl1jA7p2Nap+wH
	 nASoU9dW1AgldPOdOSFK+AjGUApXfi24JW5pLA5PuQtflcnU5GzvSWn70i8MBMduFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
	b=O1fltkPhDDBv88iR5bUZ1GK/+9uWGveWPBzCRQIYs7gkN9IbUQWeolQRjSR2w62DfBjB
	 BsLrRk4Kq0SnQA+CiLHFNezvl0hJUKwUbEnBT8gTXt2vkAL75TmAhzB6tCZ6b1ETgy2OR
	 Vwf1JyQYbGTKBmf7tI+tTnzm+UbXjuinSTKHlIPWytOxcjXAuM8yQkbPzWL5KeYbFXFzt
	 AxEmCrJTPqunQx/EYxx77Azb0WBrOsc/NDXPZyG3JplmUWvFizGLSmH58SA/JUOzfNMGA
	 s0xV/7VAPG+KG8bezPx3C3aJtBQtmcfzzmtW8wDG0wRZ0emLJqBCklykXQtv9k0QLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XU6ZteBp;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE64606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE64606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XU6ZteBp
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso16255257b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878219; x=1797483019; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
        b=XU6ZteBpXDo/QEPQ7RR6wPqJEC7UQ/8pxatbK3R8BoMDIMhOz7cgVSbBMXRiNSmL4I
         2FB39SkUdiXVQ1XuyHfS1TN7jE50zsqFoxGuYq/9t5gTuvecK3Tik98bqNabOcg3LKlP
         viGYjX9J6FsMPxejZ5US0GBOuMJtgQ1FeiyPc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878219; x=1797483019;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
        b=Qsh5MkGyi7qmI0Ev1g7eGqftOTd1FjKbJFvsT88mzyMfp+61JuKAw3/577z0do67WQ
         oOvSvayicN7E5ZKH206O6N3UKUvnWbeE70t++25XQRrF9ZCJIpQYSnF1QvV/RY0Vqd5M
         0uWsK83O9yiULLzG7t3hCR4yXoELrxZqhEzvlPu1EdtI+pNztyAoCK4/3+UaKtG+feKN
         MI/5sinw2Z67hcclrJASW/KxyAjPZFnp71zm3GjRzCAH5FWGsx7hZqwPXA3yGLLreN5H
         9RYpMAfageN3cxTQyR3agxW6/xuy0yWbQzDi3V0kRU1MR7u++4zZNoaFrAATlYgt44KM
         uztg==
X-Forwarded-Encrypted: i=1; AL+hErF+2/svoQmDGTVO3HEXtc9gYyqn1+cOkQRYyS+EKdzCdDm5kgKxbPHciyNQ3cw1hDGRSY0F8leRwYQ2wYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z928eUzpFcaojSL1Yc8xCkwZCp02hUaeFBV49WUaDLtxKob0lCK
	uwlQu3yUrXEmMfGBSZen3pBfoUm1+JZEk61GBp11uVqX1YLdfSZRJQuez93hzy/tD4UKqCvbpSe
	GCidX5L9yFyHCvQg=
X-Gm-Gg: AZFdTZcVliLDG5Vj6xb975r8Yswzjmm5Y0KMP5AwbjdlJhLiYNPby64u5P+FdovhwEU
	yf7G7TTukvO0S65/+ypDKB9G0o39KcECfqbfAmTvrwz9HHgKKhmj4Lf1LuyCFovtpuFjJHC0vgi
	ql6L4aZzE544XIQVnAhCHd8Z64tpJnfgQOcWg1RpWCbbfJ4xbMqAeVwadCHwJHQF6NtR42y4ep4
	olmxhlCrU/aaR9CLqmKpXV0ngsluSQb1U5myqNbLFhdUb71JzmwjiXYt8fSxll/QoJ4pVIe7Bj1
	JSQNTKTFEnqo/0SNVUtdVBvazP9kE3XxsimQ6vXjDlJKD98Drd2EVuw2lTSdwD65dNsF+yY3Vkj
	jQ/lWfVJxLkDR4PChUxbcihjrWA09kZl0QN0jYM/h1IEB3oz/h4NK9sCmrZz09yv55DwMBMF3qU
	nhxNRKtKNm2sW86XhHNy24L6UGS4++yUdZFepOvlnrJZWYwcmnDFdvBashekCL9bsEVLGTNSNsU
	lDev6fZgFNtov9hAkWHRH5c7ZnSnO0tddhPJ+MXREMZhxUcbDidUT2IQ0k9xnMNlO+LopXs8YE7
	Ehi4dI8ywRkQXh7dpbEn+fwBXLHvtFeO05YtXvz7JeXd5YswEqNmcl+Yrrjm9wUMTxonb1mA3Zi
	P8iKyKBAkSo/RUzVhTOZGJWXdfEfhph2sYKamu/18mCaND7AeYH5a6APlI+7aGiMuIHwgh1e9E7
	qSalq6N2yEI0dsO6Y6XVobDhH5Xeta4eIN9+Vb4VAZBtwothvgVDz6PW5eZIOjK9YXJ48UJgOJd
	N9336Wzk9Kpuyyr8FR0/Z7uwjyOaG3B//nNtnN2
X-Received: by 2002:a05:690c:92:b0:8b2:e86a:8f0a with SMTP id 00721157ae682-8b735b8b542mr23430877b3.59.1796878219003;
        Wed, 09 Dec 2026 20:50:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm19904427b3.14.2026.12.09.20.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:17 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:14 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
In-Reply-To: <20261210022805.3519876-7-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
Message-ID: <axovhvtE9jShNrCm@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Gregory,

Gregory Price (Meta) writes:
> 		placement_due = vma_needs_placement_scan(vma);
> 		scan_started = mm->numa_scan_offset > vma->vm_start;
>-		pid_scan_allowed = vma_pids_forced || placement_due;
>+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;

Hmm, I think combined mode still needs the force pass, otherwise for VMAs
that are not placement_due a bunch of work that may be needed is missed
(like placement hinting faults, PID history updates, the starvation
fallback, etc).

I did a little test with 64 threads and a 100-200ms scan period, and in
that case affected VMAs take 16 to 23 seconds to come back in mode 3
against a couple of seconds without this (or in mode 1).
