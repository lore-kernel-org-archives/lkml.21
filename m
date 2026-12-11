Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979807;
	b=RBm62EJmPLxYAQuezwiWdNmgMXhSoAbtQLf4vb+RC4zwBGKtS/tqcrXRKo5VkGhyLQWT
	 I9rQPBUilAXQ2RQG66JkQyqc44dbbXlxEyMRH2U/VU5tW/mwqp+ndPxqBOjHXwux5V4fk
	 X4Bhn0zvEp1VkquOT0e71TR48VNc10Avnr9AI821tCeriVV3wfdAd5U0qPheXhW+ymSWp
	 21D1dxoYq/pfvZHDQ8Oj9R9yvMGd2cmDFxzDuNSOjugV+KBdpTBqPuvNeF0rlOJsZ3zC3
	 e/lUL1CW05OCZGw0vXd0CBtOOc524OAIuwdd+sFdlIpUgIundNMEa9SEeGttmF0S5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979807;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a0HHSpfrnwwHH7g+S8AxNrgUtNWf7Fcn6ynVoYQ9AW4=;
	b=cKSZ24cqoUUQljTDzD1W1NQguosw6aP+rN6mYieEiFuDgEpzFZ4HKDz8US88cSNlqQhW
	 XTfyppmahzb3D8Gmrt0NvfkK3GKwtHmGLXEUJ4mpGjJ3x4taKb/C6D/Z4ddOcYHSo4HDI
	 sd1ulbfDu8/9/7GknXjieL0KJglk+mHmnTi6+awhOPCENPnMGdGCQ4lRk2tbXyCBACQLn
	 r1uz4/n2mMX/SPJ7IIU2UObzakZ2Jv8wKZmf4cpaVvoR3TxRzsVUPL9i5z/hjqlvE/gT3
	 RCknP/P73TnGXtjREzii1r+FlN6Jltdw3/StUeo2pBysts+6+dFKc8Ts4cNHYGbhBsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XT8mOLP+;
	arc=none smtp.remote-ip=95.215.58.139
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5C3606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5C3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XT8mOLP+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pBBlLHbXid1RRC07rSvAVZ2UkVviK5se67OMZFUtv98=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796979794; v=1; x=1797584594;
 b=XT8mOLP+xYL9BUN6br2rhLjPl/zqc06rg4JO3ZXp0mUCrbeLw/H/iLPBTtZvT6MHGAkfErJa
 Eyf+sLxpFOhKQdXGA+fh7jjwVNfHC+EprBa/L0RUII9JaImEiYGqwfJHj+5CJmNmWbcXJaMbQs7
 h6x+Oo9+KHOpEqsreRFUY8s8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ccebcfd66a6fc730;
	Fri, 11 Dec 2026 09:03:14 +0000
X-Mizu-Trace-ID: ccebcfd66a6fc730
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Yu Zhao <yuzhao@google.com>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Brian Geffon <bgeffon@google.com>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg attach
Date: Fri, 11 Dec 2026 17:02:56 +0800
Message-Id: <20261211090256.3219912-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/11/12 01:11, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
>
> Check every task in the taskset instead.  Skip this when MGLRU doesn't
> walk page tables, since lru_gen_migrate_mm() does nothing then.
>
> This takes task_lock() for every task being moved.  Moving a 256-thread
> process via cgroup.procs got about 2.8 us (26%) slower in a QEMU/KVM
> microbenchmark.
>
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Hi Aveline,

Sorry, I didn't notice you had already sent this, and I sent a patch
for the same issue:
https://lore.kernel.org/linux-mm/20261211071357.3145640-1-ridong.chen@linux.dev/

This patch looks good to me. The migration is not a hot path, so the
per-task task_lock() should be fine.

One more thing: this was the only user of
cgroup_taskset_for_each_leader(), so it can be removed from
include/linux/cgroup.h, along with its entry in .clang-format.

Feel free to add:

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

Thanks,
Ridong
