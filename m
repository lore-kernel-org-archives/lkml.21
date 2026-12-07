Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664980;
	b=4Kh1MuztK8aE0zoLbBvyJuICO47oUz9oeJ4ivGniNrpxPQVHIXiUaVAt/KrblR1emfAZ
	 3RD7Y8V6gdeQC2KcImvqSIQUFOKqe+3f4wV5fe1affLC6oBVIEcZPyo+55y8ndPkAdWr8
	 U1FYRolLvoiSQEicdBOVx6/cTOvtdDkZIZxrqk12JzXVGqs/WXBa/8qhrnrIeqczL6JzD
	 TCOjwxwgzjTaG0ITRPcpIsjNlbbm2nJfXEZWM1aIwgo8RfZ2TyOK0ivch1EXMUeP6Xh5f
	 p473eV25LpfuMUbvE3ptaaA9s0cBGzcmnzePkSkEit6Loe7B0Gub380mRE0OSGUKEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
	b=SmW2ic7YtYGJzHTYK4BesawGs5i5c7sf+NQmHplQsWZl875Mcq/c1IShMrm7Ak/y34Oz
	 ygeACShNiWm9E3XDnAImgtPbsw/CfkJK77L4sJw4iySvMlU060SyZ7hMStm+RU8Ot/Efg
	 iq8LTrLugLnMdprCeM7IycegpXk1vT3uQDs2qWp6Y4AbLukd60577Hsyzxqb9dpEiBRev
	 Yq77ZlcY3mn4TE5UfSLML6IPj3hJZIg7Fcq6BJrH7AldgVNx33vi4BI8Cckcr47Q1ceCD
	 iak8cdRNpXI+X6WllRVkKmE2KVW00ab8FUxSaXtAfxkigKw5TwkHIZWlImHMHrROU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yhz9eeEG;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324BD606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yhz9eeEG
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94999a08973so320675985a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664979; x=1797269779; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=Yhz9eeEGgIUMIzhb7x8S+CaV0vdCaHhbISpYp8XLMwc+PGJjFpZJA7cMAiRpsOvf6P
         1253LSsJoBR1ypWS7ipUKFpxRfpRGZwY0+dQzZK9NXK0rLOZuUZMCG0D0pICepTIh9W9
         wXMIAeY0PtYc3xHHSHBmVz8qvuuSM1Vpc4jL0ZLHt3sa61a9kUQE1MdNCsPM31HJjI0m
         G0XyhNPt+uMDgrnAaGI6cFBK/LOsg+lNyvR4RGOCbROw2/Mqpi4hmEfJjey0acqr5XuQ
         nNqdeCjvncJc/5zFCTDvfWQn2+8QDvccUxq2YPj55MbRCcq0fjmJ4io+2uCmq792QD3j
         owVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664979; x=1797269779;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=egBdasln5WRAULxxETCKOYZZO8/V/dA4oaJK75Fc/kS2yinmW0CxEwzf++3sGXMY7B
         Ov3vtWn2Fm0Z3mlHMG4040dV+D+DDP50MWS3Jq1qdDvHHxh6e0offaJeDzRi1ShxY2LW
         wzQ1SShiWshTgmXKNLFCOVkNYszHkPUc0Uc5fI4f0J7uEDSyMR7JgBOHEyySMsV2EHDG
         DmOZ1aTlbTgaJL+ydB0vv2eIJMGweUrLUDlEC0W/+Rb4sUhhSf7eCDxx/3tD1jad0Wty
         46lCOMa9k1htA0yPTjL0VF0icSXEN7DNwozhU/Te5YfZJpBCL5GZjMtdkVaSkAagTXD8
         5/Kg==
X-Forwarded-Encrypted: i=1; AL+hErE/fqccn8QA/i1b1Uas25gbXRW7hTd9PGcU9gDGCeIHDOv2xsUwkkqQVjxpxkP3o0xkpl3IFTGn/H6kGq0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P6HpkMbMtIFURHfZK6LbO3dop75Ld6JitGbDjPsWTnmR6Q5n5
	Wic1JPwj25aHvIrEaWl+H4Qk4vzGM3SuV8m7OQEzEhCJj18yTvrPaApwzAJRx6b6dA4=
X-Gm-Gg: AZFdTZd/AU62tmND7w32hdF5rD7QOcZxbtNdou8nuwOfkGrlKSYAsbIAC8mDqxCMLHU
	bgpdEJ4fUn/ZcFXL4Fg4KSdbJcN2XJOjhlDfcZyn+0HB+rQdmiKNi3+5/WVixLNKbC+gNeiMu1N
	KNB6Nj4uNpuKaQRtzddB+xh7QXhSBfymBwK/wz0JI+arIArwPcy8WKl/FKKYRIoI5rBld19DS/5
	vOcRotPBjljTTp1DiDtVIKuWoRRGayCxs0y1++fMdWazNk0E1e59vdwelTloz2eByctCDFGjoY8
	eboZpnsYS+DuHIrdE42khGbJ2lEHzEBjxuNkZOGPM0mFJLKI9dceBg0ahhvQppV/oKwaDa7Db8L
	X+t8weVjxRdRRxsjzxZx+uqZMmvdw5Df6lUuBFnM0XIWZ8QKynUN4Bu3kh68+dFkwMQPp/fJeEe
	Ikt4LWYaau+b7LVv8GmKdtDPCzwlXjZUT8FUnVh9kdFXH06a3zq1VpUJ0+AqhClf4MKzinuJg27
	GiPEVgl9IfT3OCKXeS1dKrHnEjNsXQVxYg0zXcEJE0y1/aTX2AFHPd3ayxN84R7kyKuOusrzjgW
	PcICf0xYQgfbIIPfvQ9e1jpG/UfAoTVRLhULQP3flCa44Rm9hhTimbxBuH983wzhfwrRm9OCm/x
	yUCamEHw=
X-Received: by 2002:a05:620a:f06:b0:949:8aca:f44f with SMTP id af79cd13be357-94a8268d841mr1775245885a.4.1796664979145;
        Mon, 07 Dec 2026 09:36:19 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4cf03bsm975640685a.26.2026.12.07.09.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:36:18 -0800 (PST)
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
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Yury Norov <ynorov@nvidia.com>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbrjpKhfsZ--lQL@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury> <axbrjpKhfsZ--lQL@gremlin>
Date: Mon, 07 Dec 2026 12:36:16 -0500
Message-Id: <179666497694.2841792.8004094931466633273.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 17:26 +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> > Lorenzo asked if this change has visible userspace effect, so I
> > demonstrated that with the most obvious syscall. I'm sorry it's
> > not a hot path in your workload.
> 
> Just to clarify (my mail client highlights callouts like this...), I was
> asking Yury to actually mention the user-visible ABI changes here and
> explain why he's doing this change + how they were tested :)
> 
> Gregory, if you feel any of this is unreasonable do let me know! I will
> send you a nice HTML document with an apology in it ;)
> 

Set seems mostly fine, nodelist walks and operations can affect
allocator fastpath while things like hotplug events are holding
cpuset locks to update masks and such.

My initial spot of UAPI changes on syscalls and cgroups just has me
concerned there is more surface area subtly affected and I didn't
see any callouts for it specifically in the changelog so it makes me
think it's not well tested.

Might be good to test the linux-test-project uapi regression tests.

If those are good then it's probably fine.

-- 
~Gregory

