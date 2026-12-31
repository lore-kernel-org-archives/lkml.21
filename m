Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720540;
	b=Dk8MLun+RTHKvO7Spj/XRA3992Xf77aw+k4tpxLAk/BO9E5BG22ggaWsqo2yiLUyVpZX
	 twgnUF9Z08EaBSAZLx4/y8v83z5co+sBpAj09iqDkR0YbpcdlnMX5BP7ttAupTDDRpIyO
	 IFa9mgt99/SWmAbCR4PtVJdgVo1b55XbUb3+NmJ4swnCUUwBNudHpAk8sVrm7ytCEFgl/
	 5KvP2W5IVrEiFrnmvuWSEfbcf3diTU/VHj8+R05gjj3cjxpmi1EzXIHLXva8KvjjLy2Gh
	 htVNBAPleAQJ50Bat19o8jmO35t88q9PGAW5VEDR+E9eFfjcUHGbQLNbv+/wXBvLHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vWvmwSCa5fLVEUqHb0DDjNEvemT5FDxMLWw+6enie5g=;
	b=PCf22oGxF4hL6Hcgfn9SSJ7iqg8Tov7veMAyNxvPnEAbh0mzvSON9PJ0sXZzzoXtTL9R
	 HW1Qhdiy6teF7xeHSmnbYFM600hVDfxAGfl+eV+X4bGcy12C1itgS/xToG3HNzeJQm6rk
	 RWVmViZFycys4o8evKTEP+Mq47KIwWZArFe0P5D0qiYRiVbz2Jg3sO0eSFzo6AmWR5YZN
	 SYtqY0QMgushUDJHdxdM4XwnyVE4QBDRLpf5GcG6dx4kN+UPPWb9PIO6uShAZJFkhy7Ca
	 fImqzyTQzP1w7SaRC26ASUHUFh9I+SPR7U9JIKKwwTT2YU62bGf7hN5FKKAslcg/mBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJwe4Tv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88ED606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJwe4Tv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F391F000DB;
	Thu, 31 Dec 2026 12:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720539;
	bh=vWvmwSCa5fLVEUqHb0DDjNEvemT5FDxMLWw+6enie5g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJwe4Tv23dP/s7FQ9cGxwNI4iIBEfC7gl7XIyFGreUWCnBDBMHfIJ0WG3kbC9yJ7C
	 qSXH05xr18JM+6x3CN/dDGRUrB18UTDukizOOVIo6pAE5HGgYNOMnYckLktVq337LH
	 QMHxNa+nS+1ZrQ8JsppUcre75t8EPrbGRC4VElD3lcnYmmV8TqfbYYPAXXi51A1O0G
	 4i2bF/xfs/pXTm4npSHgvfXWpOAHspBFDvVBn5aMB5S+M08/5NqOv5mrMPGilQsoxp
	 xXHjz0XZTETB/Tiej+TZZOgoqU1Yo5n8MGLkbL5V9J5Y4PtiLBJ4I0VT9jXiNbkDPK
	 GK4NsWis6j9zg==
Date: Thu, 31 Dec 2026 12:35:37 +0000
From: Harry Yoo <harry@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Alexander Potapenko <glider@google.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Message-ID: <azZLyKpvRtwPqmam@kernel.org>
References: <20261213103641.857677-1-songmuchun@bytedance.com>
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
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>

On Sun, Dec 13, 2026 at 06:36:41PM +0000, Muchun Song wrote:
> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
> 
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
> 
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
