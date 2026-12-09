Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846262;
	b=GjJC1A9d0L5adnsPK4PSgFG05suZV1tMG3y/vwJLFuq4d3cRtGlTLAdVtoiHBiWQuA+k
	 63UFshoxlQVf8ZEChkRasvqgnO1Br2KUMnEKacO0d48MryxawtYa3b77JOVFsSYjHusLJ
	 U/v3V+LB9ogcicXz5LXtLip7WyXCTKIi8D48UVNSkY0qmbTH2oxZ4iM/OYkT/mxKW53br
	 Ss0ulcqu2YiZ3moaf6irncEvFlRLgcvu7oUnMw9I+RbSyR2PwgMpy85GstXdlS2HnZcDD
	 PkX9sRvAqL1i45uqIxvbevOS8/4RqkZVeY/ZVdHAsM/S9i685jxersyHCGYngqDeohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846262;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jXAd4ewx3ilvv9j365HuC/a8gVWud0ojzBvvWjXFFdo=;
	b=3tMl3h04Nn7vpoZJxkddigoSOBbKN5U1RDXG3ueWsX86egd5ENmIec4V3RWpZpQdDDYU
	 vyY2DT+I+uI0/rRQthVZjHQAiGEoFG1sJ7z7uwW0OB1LuhD0RLw9f3+GrpCP4HAdUOO8E
	 r/lW119mOcEkd0mytlY0ccRRTWLNDo1Lqxn5R7RipUVpj9aiPxZ9r1Lw0c9eyfjXua0XB
	 gO9xFIHEvjzRbmzAY4afgxOJPw4REPQaTtPE7WXqnxJ0jlgT6tSjw01ZsCfqpkpvmfSqj
	 GAoJ/YmZ+wpYDsEyjH6lyjyB7NuuPJnheqp2gvN+PyK2lzr5m3ZgVkFNYMho/qumpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBOHDCH8;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D87606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D87606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBOHDCH8
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3N3ls2G7z5xhUU+/S72thxBSBWcyV192+nXAlTVoUuI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796846259; v=1; x=1797451059;
 b=WBOHDCH8Hyfb9/bcf2X1nUVZxei8ogYfkW9DwbjWF5h2iiOO05HXfEMN22RKPQ5fB8quRs2C
 yQl5Iye6gmcFNli7cegKcudyXr0kMnU9iwBBF+goanKQ8Wadgfw7tfQREic1TmP3IjhublDyOo5
 2VEmICsLg+/86U8GN7lwiChM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 54b5d14c01b5dc2e;
	Wed, 09 Dec 2026 19:57:39 +0000
X-Mizu-Trace-ID: 54b5d14c01b5dc2e
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 11:57:34 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <axmyliJ9yLIIAstM@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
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
In-Reply-To: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:05PM -0500, Chris Down wrote:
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
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...
> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.
> 
> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                               before  after  root cgroup
>     64K pipe, 1 task            8800   9526        11011
>     1M pipe, 1 task             7052   7758         8527
>     64K pipe, 4 tasks           5999   9597
>     1M pipe, 4 tasks            4822   7426
> 
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
