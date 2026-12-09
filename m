Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779577;
	b=HV0SoRXf9M6Qi9mmRvv+ptQHjMirQgzV5aSO8OIBtIi/3eDLl6fUZM2czyXN4dHhi9w1
	 CT91URDK0u25mv4a4DfoPhrsoeNgtFkMBjzJyW3qclbeRKu7nTTQ5SAK/VzYscGbCf0nb
	 ZYh7EY5VZmWjBNHfgA16pgLzGJEHQTCHqWniaFGAZbjXIc3vwc/+FxNA9rYAyCpCCK4FI
	 8bIGyqth+EOyywGnZVcVKGSIj4UvD3m9DvlauQaWilOAcnrlBgHS+yOu31ey4aS7WiKS9
	 K5HILx2s5z0WnWCBdwE4242kSmZtfpYTyq4zwjimA65ab2PQ8FH0klkR6kf4ujmVStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GAlWFqLqujVoreNawL4rePrniYy6zW7pRBAKzERIIY4=;
	b=gXHazwhO22QX8dJ+D6smDDS5kG/MQe9cUvwpEyIOExt2kJwLYeAZiiW3R8UxJRjiGUI3
	 QeNc3pOyc9jTi+6c8Z3crorNiIRu0JOOxuj1y/98jvhtJvVUueY6/+4ItOafo6fYn3crx
	 IYN4SH1xI9vlK2yDpi7XNQKo0wAwYafm+SGdThkpggw6/VvAdAJTNGzDulwwd9sXqxNg0
	 cHWb/R0AbuRopqUOZXbT4YVW2zrKVqv1eanCqKsRljC75qMnRRncUmyNPApJ7eYqW9tVb
	 0t18yPERiaS6N0NVsD1JtzWIaUN3Yty0WN/ikzR1BLXTqHw4+/3Lpct/0pKkzX1Ld6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EffLA60s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A987606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EffLA60s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717561F0092B;
	Wed,  9 Dec 2026 01:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779576;
	bh=GAlWFqLqujVoreNawL4rePrniYy6zW7pRBAKzERIIY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EffLA60sSfCbcCpSJ05ewMe2sDh44x7fjdl9kRMDOYuTk6bZORS8diiAZgi9sTVdV
	 f9V2McsON+UZ/dicVTVZFhTqU4xJoQnijLxfFu5xhRW2a8vSM9sWCcoTW/X5gv84vi
	 4g5ayhUQAen8TZEk+DHG++fLmEIxD9SBxk46zoNI0ZuCSta/rIZe33gvmhYoQBHfDT
	 ChAh/2U99apUq2EWlz9xGxLhGAvkN9V6TJ5IRATWY+p9kCjV4CAvfdQe3Av5z30cON
	 KaMi/8xmUixIicswjApKwajZUcBK1toqn4ysmMNgoBgMfiBU6z8ZKVn96dx6dEYb6Y
	 KapofeFLoXSZQ==
From: SJ Park <sj@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
Date: Tue,  8 Dec 2026 17:26:04 -0800
Message-ID: <20261209012604.101406-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208222127.3297234-1-kas@kernel.org>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue,  8 Dec 2026 14:21:25 -0800 "Kiryl Shutsemau (Meta)" <kas@kernel.org> wrote:

> __rmqueue_claim(), compaction_capture(), __compact_finished() and the
> two watermark checks all open-code the same test:
> 
>     (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order
> 
> It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
> another migratetype's pageblock.  Give it a name and document it in one
> place.
> 
> No functional change.

Looks correct to me.

> 
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
