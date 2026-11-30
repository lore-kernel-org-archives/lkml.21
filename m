Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068780;
	b=1DEl9rBlz31lO1K/l4zQER8QFZgpxLx5JVZlaim38ggiGb5BgIk9DBaMLXwUbH5l0l1s
	 3A686A5X0olF1MfjUsE90c/ZAw4rjE8factHR3ClbAN8xA9Wo3l3lkqJE7g4hZs2l59Ij
	 i+J4N+gg1mknE287W/fpaTMmEpYe3FBldfS4mh7Q4KYWHBLBc5sn2VZRWHKZz2kFnOWg/
	 Rx/i5bBPw9SwQHa1PPOnJH/T3k7W2YeglHdMcXKzt4rVB0it7rYyu6gW4PxtvirMzpqut
	 Cnz+MnKimKyBWp4OWD6M+cXMISyWJzJGUM5suY4hfBkc52e06lM6rgrJnDNxFHE1Lxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
	b=2dQPeCZNDg1T7jVYs7urfqC3Vb/HS/y+RGlxnLl4KiPmaVIVs7VP5tcxn9KKO0U6fYJH
	 KaIp6f++rYMzn5G0OSj8w5/Woq3kpX22RMwqpfbuc4XSFMGepUGa9Cy2R52AMbOTK8xbE
	 WZwT4SUrU/N58B90AAzFnLvEOi4CPQqOe+0wE9pIpHNaF64KRX4n6YH0McNopVMpKyMVE
	 yYimq8HoWckoRH4c6CM5ya5HyPfNrBIE3722opgNcsDUVL3HACmsOBfxZAxxNpz2i6iYR
	 UQT8gb3elJHceI1VEGWlXPpeqxOboq+UJadX3KWufXJTTjWoBCxhrKC7Y9sofocbEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58E7606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d2d380f6aso116959811cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796068779; x=1796673579; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=ik3yhCgVA3t9bY9VAfKag0UjqWRi72YHk/qB+SfuWNHSEO/DOU4yv/hCjYGMH65Xkg
         H7vp3cmcpxA0MO36D1ZS36gjAmSx3VOX9+QQGjVqrv09z+gb0Yvinp2wYICmveJVC95d
         tNeQfVefu6Tz0jqI52Xk55oahsUDPbVrqNRR4k1nN/Harf5i5gmLyd7gCNuIuatR72v7
         fCYrctzcXVfLDRnW9Zc1nmCbxOP7zuLCSZlcuWXEIDuakoTPjA6ZM+xtGTwQj5eOagCg
         MqmACyFhVzilgoGAmx5G1+e6/hz3Gn76cBXqVBcH32mMZTSo1Eyrsz6122mUdRJGmuV/
         HwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068779; x=1796673579;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=u0x3q41Do8zMjvoI4m0V5Xs9HgaMKPc+kC+usp96nwezz3f11twua2E2ZvvHGWxgC8
         Y7m3T81vADdbi9K7jQINIWyIiuCi+0BoroM6Yd6nevJ8FH3WTtyjcvcnaCXaTen81K+T
         BHeqM2fsIrGfyZXgmKQtrjlSFVFrp2yggtg90AB0832psNDFZyWG3+jlNf/bvW/BgBYe
         8sIt8QwPtUaZks4cr7Aawp1WqPYbGwd/re+sf5uDAIdX1AgZ/6ZULdV/xQWS+DWjAsBN
         utIpBgjKMjLILHIx/CP4QnvtD65oUSuQBvWUSUqRhWhucU2pibNMBQsw/p1hKlu7QTzG
         OM5A==
X-Gm-Message-State: APuU4Z8raa83xZofE6H3Tjg8pUJX2/JFO7KNpfexsQ27wOLBrWwWJTt7
	apnwdFsREWb5XHkx8euIdCabPQrSmjUN8TcFKdn9qghnSMhN+oub5E2skOJj4TjR1gw=
X-Gm-Gg: AZFdTZeWResS7lnTEN2c2DhB7F/dXr82SgPgCDS6teKzwUS1+LY1g3J3qTSEx6698B/
	ofyiSnjfssIihl1kwtSsMX5ejQ1mG0Ln062bahkERckB6VT6fApzCohrDHdb7LGXnOX47PH2LUm
	lxtRxoHzUuj/LBe6kB4LGf4CIb3ZMhuSaT2wC8aG+Nqc8HGgOGoIaShtLRzEcBuDJ3lCGODLmee
	SGgvfxxbbA9+3yrorxamyyU3kZOMA27T1GaNUWGgDcbs1n9M+Dum29EU/mICXoh+GPla02rcNJM
	Ri9JZy0N6U921Bkgrllg67bglipmGTwggeWSuD9X+7++lDU35lKeMMbIYJoKEc00X4QfAlcM/xs
	W99p8OmBZ08h/lgcCjgyh5JDzyt/1n1LjvQnwiPIVhTj6GwqjAc8KIQZGE3P9M12tu7A/NJCraN
	zaoJFAR8OkgNDMtmAVy0rvg80J6c2Z342+f/brwQobPSYTWzoIfV+GJCKfTg43T8GAf2f1W0b91
	KfU3A4W+HWN8vxvJRyQ71Kw5pdZDMIukNwgKlxOHKU5M/k0TmH+J0VD1dVNlufS3yL3TKt5UVK6
	FCV9gp84CvMzUGiOspfB4mBqR4cbyo8NIx3bJ317CF1+5+mmY9nAhHCsjwbxpAHn7HN21yJkJIu
	rQzYyiFg=
X-Received: by 2002:a05:620a:a982:10b0:949:c532:c427 with SMTP id af79cd13be357-949c532c487mr4233863085a.10.1796068778834;
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2655922785a.22.2026.11.30.11.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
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
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-12-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:59:37 -0500
Message-Id: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask operations
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> Simple switch to the runtime nr_node_ids might hurt users configuring
> their MAX_NUMNODES to reasonable small values because the runtime value
> breaks compile-time optimizations in the underlying bitmap API.
> 
> Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> the precise nr_node_ids, as appropriate.
> 
> Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> operations like nodes_copy() are ~4x faster
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

This breaks cpuset.mems :

2 node host - {0,1}

echo 0-3:1/4 > cpuset.mems 
before: succeeds - result: {0}
now: ERANGE

echo 0-1:1/_ > cpuset.mems
before: succeeds - result: {0}
now: {0,1}

i think nodelist_parse probably still needs to use MAX_NUMNODES or the
cpuset code needs a change as well.

But this also has me concerned there are other non-obvious, silent
changes this patch produces.

-- 
~Gregory

