Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914498;
	b=QVlvMw8SMPV+HhWfWQJRNRaNNC3xeAmD0ld6GyEXHTryMmSz9IedgabgccMkPEPafJch
	 rFQbVUmCRboax83gWu2IsFwpdOa5MaYlYlbr5QodUZ/2j1Ve55jU2bMdqLzA6JAD71Egb
	 acwur6Cgd4/Cosoc83es5z8ApHJE/FYFECPik/2dVdDmuYYpFKwDBDJEmDVwfds2n4hX2
	 fPh5G9Lk/vWLLXZny1exPJYO829ee5YMpPlZ1+OwvIl422Ijjp6kTf6fk6144HfmuCxJb
	 u9USznYrwW1NcoHc3dW/VNZARO+tAS+D2IBOwRIL/LlBTD0r3oOo15owd9XPC58HFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
	b=Rl8RKY+5YH0mc+Pm8Ms+oyXToyrCAhFAKItJu+q6AtgLT1fBLqPogVp2Zx4LLYIxNeHz
	 5WUbPgV78IjFFpJDlfoCr55Lhu/ImDt14ZlvFi7MJ4j42l4WwKunAoJK0dNANZHFhAQLT
	 GL3c2+KMjGJdwEV1gnt+vfPFqOq5z4gQlYIZfvGpuFRZj1thbpVkJ1tZmpaAp9+hTRIwP
	 yMmeOqQ75YDPt8Y01TKXAFiMvZqssrwa47nqWCMk+Xax/G2RZIsMs3htpApDAEvSDylkU
	 7Sgi08AGNVl0KwN/HMYekn88ugeN7AehRk/NJpgH058i3hXKgz90+QEXOk+tYfsXygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VEJhs6CN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA532606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA532606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VEJhs6CN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15442945e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796914496; x=1797519296; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
        b=VEJhs6CN0RsMgrNs5gAPjxilFp71r8Lu3sXqF8jrqR7u8A8ZhNl3zYaXCjNYtLHmyA
         ad/0Woy6MxQBgxUi6Vsjx2/ocfQS6BcQHIRMkZDff63tqZ6QubN0FJd3otOpFE7pR7vk
         g02kYSmmUYdi0wSTgTG9WxbuaBpU8TpjXj56VK72YPqpb21DbBVKIfLqe+//3gxVH3KL
         Vc8EpykbFa5qNYa22qcBhFtvmoMDmTNsO0fDfRledTgXWx/ya5oTePZW4Ljr8hMH3fCn
         VserEDjtXTLp1yVo3Nz7Wq6Kqm0q1CELf/PnYj2yaPZ1Oh9J956wUZxuB1+bvmd4j4Q3
         nl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914496; x=1797519296;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
        b=YHbZRAfgBtIz5H/O22nUshUQSd/5kI62B6N1UcsZx19KXXRPRANqyPejMckBc37jBa
         nyQdxhF3eswPE1t2Fz333hyI/7bBB5vV2Xz61hQCfziPHNur8Uedm5HxjvEVSD3arOCz
         YQBGlsW/70OScXQTdAUxOYho3G5No4TzcDkZVQpsD54olO/RDT2iwIdjBxlkDXtfCE7s
         WPeMeuEhiDh6s6lUSx7yak9p3TT5Q1c3ZYwaOelkusnZEmr1QjtiB9+94fwjpWqBQVTD
         0JhpLXBCVMT0HXLrTH1SK9bpYb8dai6Wr8OWO3qfq1XO0Jfn40qMYhn9YcQaXjCfpEMC
         xiFQ==
X-Forwarded-Encrypted: i=1; AL+hErHDyaWKoh9tDJHc0dKkuF9xF/VNTM2apMGjBuP6BcPPC+le+z2fxU964IJFOsai82xuBe1ATk7o8iuuM8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kDlYbHDsIFYFnRJF3LlqovwrxQJx50j8dx/YdD/hQ/Ge1RK/k
	wohJ1fb58hmMGrUAwvEVfAtwEZg2vsmp+HPGCOFau7iF7g5PHZJ0wiJEPwBgDsgR2qw=
X-Gm-Gg: AZFdTZdg9bQ701ePWbex8bZtKAdJC9py44lbFLguR2USDP3T18VRW8dYAXrn8q9V/A1
	lwAaz/YjIx6/TxmitGVpCum1NWgGPUaEX3wHtSPJHd3ipy/2kioMVtry5x1xWHDcMqhDSRbAS59
	+OLZzjDQxxcpylSxokOm26/pNctPBwj1DMdVdE01rg1tyxUJjKC4cENFX9XKZW+T48qIXvdz9g2
	pBf4GabVP8JC/KJ5MuGRKcJSTEKn9tEhEHML/SqXIZblJcFTyMJiU4uk0GT0Ez97ePOE50Z9yK9
	rhbhKOodHEeFtzixDzGPtCsPd+z1yEgcEyCplBmemyduxZ1j4e9jh4xnhWEOLxHK1nLze+PNx6y
	2r3MUpVMoMaOp2JWr9ib4KITjHA9kn3bHMo0Y3EVf1C84FmpKfnXrMhSul+PMstcE2l1ewVRMC3
	igLnNzv4XNjhE3Q4K5jRRuJcoAad9OmtTA+gotjyLWvPANXamCnv76StN7CNmGLbt3LrbDvYZXY
	ocAAJc09mdy+xKZ5pnB9E/TG2ZHn3yx2Qx4izywPnply4BZftLmK2x3vXk3l2Q4ZPJ0GPKGZ1SA
	6fz3WV5jqyYBOyPRTWoOid4PjDDe8VDHY7QPxAWweSc=
X-Received: by 2002:a05:600c:3b89:b0:4bb:e287:f4ca with SMTP id 5b1f17b1804b1-4bc19d9d88cmr50312775e9.19.1796914495791;
        Thu, 10 Dec 2026 06:54:55 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm14568174f8f.1.2026.12.10.06.54.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:54:55 -0800 (PST)
Date: Thu, 10 Dec 2026 15:54:54 +0100
From: Michal Hocko <mhocko@suse.com>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Baoquan He <baoquan.he@linux.dev>,
	kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA
 (no non-CMA -> CMA migration)
Message-ID: <axq9PthA3hlN6G3V@tiehlicka>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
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
In-Reply-To: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>

On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> Michal Hocko <mhocko@suse.com> writes:
> 
> Hi Michal,
> 
> I have tried responding to your both comments in one big comment below.
> Please take a look.
> 
> > Sorry for cutting your message somehow aggressively but I suspect that
> > with the current CMA semantics there is not really much you can do about
> > your problem. You have reservations and expect you size them to your
> > known users. From that POV you are effectively creating a restricted
> > resource (similar to 32b low/high mem situation). You can (ab)use CMA
> > ranges for movable allocations as an optimization but at the end of the
> > day those need to be migrateable away to preserve the original intention
> > for the CMA.
> >
> > On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> >> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
> >>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
> >>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
> >>    swap-out makes progress), the zone is declared all_unreclaimable and
> >>    the OOM killer fires despite large free_cma.
> >
> > So what happens when you have your real CMA user to request the reserved
> > CMA and it is occupied by movable allocation that simply cannot be moved
> > because there is no target to move it.
> >
> > In other words isn't this just moving the problem around?
> 
> Not necessarily.
> 
> Ther is a CMA user that does not need CMA till the end of kernel
> life. They use it only just before kernel performs kexec. This is KHO.
> and KHO reserve CMA at the beginning of the boot and this CMA memory
> remains till the end of the kernel life.

OK, this is similar to crashdump kernel cma reservation.

> CMA area currently anyway are used for movable pages. It is just
> allocated based on some conditional rules. What I am proposing is to
> conditionally enable (which will also be configurable) [0] the migration of
> movable pages to CMA area. This will utilize the memory properly and
> avoid unnecessary OOM caused by non-movable pages when certain CMA area
> never going to be used till the end of the kernel lifetime.

So essentially you would like to consider (some) CMAs as a memory tier
and allow demotion to them, right?

Whether that is a viable plan I cannot tell. It seems that kho and kdump
are mostly piggy backing on CMA just because it is an existing mechanims
to have a reusable memory with some constrains. Anyway I would look into
how/whether memory tiering approach could be leveraged for this purpose
first rather than inventing a copletely new approach.
-- 
Michal Hocko
SUSE Labs
