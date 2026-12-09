Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783119;
	b=3d6wIHEVN4Uo6UwV00/yruUbidJQ9lHhqrU5wDbuxxReRPGW8/GYznpP3+69zXoXm29B
	 lANSks8cuzhV3hrMXTJDjjZG4lWuNAwldpQsFl7qIrpC0UDnyDRJHTB+n5qvnKnaZBMCw
	 QBClaeYsnk1VEQhB3AzyEfadfhagS75FW6ptQ1yMCkPiIX6ocxONBNVY0/l8fcirq9dX2
	 vMnjOeXu6d2xvs5Q4O93PIJ8ZSYuFUEqTRkRBZcUeFm8rtJ+HPKrqP+rwdjvH3lFVB+Jj
	 ZlyWiTnv/iP+OSE0fsxHgRsZduPC7KEJbnqaAHoD8QTEw/Iq3V9X35KcSJmDxrR7qYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783119;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=9O+QeWvr8x3E4uKYNVkRLuKp35yvITAWldzcFnxa/a8=;
	b=l9qFCBvBEzNly4NPQaI7SpHEhRuihGXK7H8Irq/jbAZni84X+dq/8znnSDVFwTI5GszY
	 CLmp1ILUFarPayQWlH3qraqjcc5hPcPI7hu2iB+K7ccVw19k0rWKNaahKXr8ixUP2dq7+
	 KJ33jXaP57Ivk9flBmRZS0tNide3/hSgobbuC+k8SgK0yCRrK+rilC1Az6Ud8CnJXAEZM
	 jALSHESP4X5CAm2X2F831oQl+0gykv2Zu4TUoE+2+n+GEbtYjSf2OhE2KiPQ+JPt1YHoY
	 PnKOI6CaMDJcWOna7Yossf5PB4Wf9f/TTi3aRA14uVnK1e3W1rG/QPJYvyjZm8Ih4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvrCcYFk;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DF6606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvrCcYFk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sTBSu4ezkJtjMyaDcQeLo7rQRd0QA3WSWiZg/jqkPNE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783117; v=1; x=1797387917;
 b=UvrCcYFkVqR3SavJ0/FXTx+iE3JuEg6HIDAwINW6TL58moHPWlMMryKYaRoyoEQsPKOM9FcO
 NCpRBIiuStb3KhzkpRJVSeyYYeNpj4xA2KtWOsR2t+85d0ST47NIN/kbfvIWtZGclDpBpPj0lOl
 4wbERJjMnRIafKmPw1KGOEnE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 249bbf468ab6977d;
	Wed, 09 Dec 2026 02:25:13 +0000
X-Mizu-Trace-ID: 249bbf468ab6977d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
Date: Wed, 9 Dec 2026 10:24:46 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <5E222167-E363-4846-9AB2-A5AE08A98987@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 09:10, Chris Down <chris@chrisdown.name> wrote:
> 
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.
> 
> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>   memcg1_oom_recover() when they are uncharged. But that said, no other
>   kmem or slab uncharge does that anyway, so...
> 2. The root's counters are also no longer uncharged for a page whose
>   objcg was reparented to the root, which is how every other kmem
>   uncharge behaved previously anyway.
> 
> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                              before  after  root cgroup
>    64K pipe, 1 task            8800   9526        11011
>    1M pipe, 1 task             7052   7758         8527
>    64K pipe, 4 tasks           5999   9597
>    1M pipe, 4 tasks            4822   7426
> 
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

