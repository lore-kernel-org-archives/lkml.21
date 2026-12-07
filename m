Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670309;
	b=JPQGonsKUFL5lD6acDGgL1opFEc7mxEZ6e8/QHd30LmAdj9xszbHBE9U4lIopaPYkUYv
	 V3L7kSlYVWIgaCeuXL7VxGQMovPM4eIHJDccnuLLPU7eGxzB4hfnyVY93dG7QgzorMD3B
	 ErxDW5LXhjn5WfuF8KORFb/lbyGn3DNyPCc0UekES/p5gZ7s9nTTiZPDanEjYRo7K8O3L
	 MwQvJHy+mimj/0EtpYpf0pyMmQhPD+g2N35rlzRVj9d7TLSciJF/nXIcWITnRZ+ISZHmb
	 9dBhLG4YQJSWSANIrNyA+kLXYbTOVIIrtT3WJyvcxUv5Sa1nBxRizz55/u6s4YdF8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
	b=VlisJwHwurExtA7W5cKO+GPFwFQ/kJi/R/6b6BHR2lffHxjJ5ZeNVZm3fhsy9pmFPO5v
	 VgHV8zcqptQ05C5QFJagfkWMGnrYl2oN/oWi6PdxfeX9+WlVl77uK4y41rxyW+DnIsTjc
	 rUv5blxJ081uBJLklezpfy9aU6n8KI41H8hD9RYvrJO8bfyJPAm6RSvESN3R4arPoI6OH
	 Be3pGaSd8lyR26G5YwwJDZOUaF9QdK+pQSyV+k4NRwlT+QYndcZFkA5MiTCrVPtpaAiYS
	 dRt3fsZssvTwkAbLZeaZ2gkBdmkq8WDhRpoV2GFHZohRuvkfwJULNOtgt5Eqnr5xZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VvWd0inM;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACA5606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACA5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VvWd0inM
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b3559d2968so28187b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670307; x=1797275107; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=VvWd0inMcvgMY/q9v4dvj33bwMWYAm5tQFGeIA2hWOh9PZTtl26plWu3LcKfR52ecp
         mWTnCtBkyGCm+V9DkEzFn0IvZtXXogzv4pMrXC2/bjtoqw21C7wDR5zW2Qw43oco/Kh9
         ywnOvc9Crd3avsw1nQmJL1C0wDYyg33AFw1hY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670307; x=1797275107;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=OT88/X0FhfxuQarhcCyWecuWXWeamPZNWPDoKEEJ4pb8koOxGSvfr6v/u6P8hfFsaE
         00xdpx4WBbNi9zSFAqWiL6LG6D6/iBpudHynS+arF7frNXZR/JKQXZCaEmfrJfKkafPp
         yDrVP8KYd28iwrN7agyi2jKuIndccBsc2s8NyQBPyUd0FGyZ3JUZrxa2zRDImHgXxxUZ
         UZxbC6Gw6FWelgDUAHI0EeK+MiZGpt1YAl/8v5lFWVJdosF5QYg4kQlFfZ+ckWQgUzk7
         KcMNi9g3yg0bsvb42tsZPplWNNWqfabcZ/oYkbk4jgZK3lNwd1Ec1ENHwwoXeN4Nq3Ww
         VKNg==
X-Forwarded-Encrypted: i=1; AL+hErFuRrq0Vci8J10NkcBL90uBcVgYVou0B4Cc8WHcCVgTulahBBdgJ57LIwS43SKFcEUeYwO1jhmsQoedMHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9WJxbsmES2VK7wyi6eZH21dpdcAi8JWCbtHOckwRIw8+xDSuf
	EeCIiedXbo2JK27+Ij4hE2ca4hhWDU2vTv92YXzcqRX/QzIVRTsIKMHcTrxemcqMVgU=
X-Gm-Gg: AZFdTZctr5jR2TbAJvjw+wPIc/+MuflGfl5v8r3p9FAFpBMZDZwP82U0YBdG8rd+P9Y
	+aqzNo1yVkK62+3EWiqNE+gPgkxDTUB/oBW0VDe9zpA+KYRFyw1prPRNG2f5IWNjKMlkyzm/mHS
	4xwj7iOlCnm5fh2WTYiR34AzEItBQzvFExpF5oSK8ZG3X7a+gjOUQHHP/J12NNsWAXSdNSwV+9i
	JUK87cb5wgIDtxDCy0lxcyCDNPKWlXRr8KMPi40tGz1AJttnqwYu0J7ZU32nGpCV56VikS8c7uW
	685cb5nxuEv8VhvkLvAIHxkwlOBzua2zOrPBc9WtlzLJJ2I8xSHCbXpOdzqWcQwSjI3/BDDxg5O
	eILgVsfCl5gVEqcEr7rvE8aYk/PT/UZVmsMIDFz71D/Nhgr7ud21h94lTxj6Crx0fdhLIvzMySV
	y7TgvzIvk2hDIDH7fZH4ADSJJgnGf88TGyfXy4lHnRq4tVTpR6eA2tsiWiJcm+0ZArAtR7FCjN4
	lsr/3ZDQZySbgW6448FVjbRfkFdPwelI03SfCbCvCD2F1aA2weID+tZbVaKL/iTZctg8mtJFR1z
	ub+v7tO0I1Vr9IMfOOpVbjhgzCwJCSxkgMlvfzYzNOlkgzIG/brarvbDa4rBNv6QZKPSHLDEEyf
	RhNILXCXzL6MM0Ns/rJSI85IvMmnFRU/ITqYBUtEENzzN5Cl+D27O34/+5aW5kiBVDy0uMYHaWw
	RUePxAwuDCuBamQz5Vwbt0VUD7ZnTgxqYe0FVp8TcT71igE9u4Hvi+yqkJwdWov23sQiJSACgUb
	Qm/3IV9v95ttHHg7PoKyIq4FdvQSRXk61ozmRmFPnv+
X-Received: by 2002:a05:690c:a95:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b660df1232mr55095847b3.55.1796670307027;
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm4773433d50.18.2026.12.07.11.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:06 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:04 -0800
Message-ID: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/4] memcg: speed up memcg_kmem_charge_page() and friends
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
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

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. It still
applies on top of this one with git am -3 and the two build together,
but I haven't measured them together.

[0]: https://lore.kernel.org/r/20261113220539.2275715-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 134 +++++++++++----------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 100 insertions(+), 78 deletions(-)


base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.56.1

