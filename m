Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745619;
	b=MmWfN/vAJkJrqOGI54OBgBvWbLG6VnyXnMrdIh4wx6yAFcK1WljMGhzr7vl3/ysMwfhu
	 WT2B/a6gLpmLx23wwe2czsgRWCy8/PY7FFeNFW+8Qez/k4LN52sPfCmk6BBeLbGjkg8Xc
	 IoT8NpsYfuNpNhR4pigwVc29gBWLbFMuHXB1my342pz0U2IARBNp66L/chlfWLCm4L80d
	 EiAPhOiZVJ4zJhuXaHMJA4pxanpUoCDCJrouHa2fESXQAs4gTghFC/2VgO8tXfAmh/bUL
	 2grPBX/87NoJbdZ+AlklPLzVCo9CEzCA70lEt1UDwzGisSav5RZLrlolrn2EyXmU3yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TRKS4AZuZqDGLZ96LAqYo8cQVV4X3UMbCSypdrUdUdg=;
	b=Se9fxzMOQrE6VwXbAcAXsGyuf03J5Eym+MvK9H1ulwX95I0frneQt9XtvAcw+ySGm8o+
	 JCyrCP8XcSgw0v4L5mvxmGyE9+2r696s0QR0ZOg0gDGpC7JWObAoRtXZmFhUr55C8wN0O
	 LySDpGPRXbqDh/ZNDtwerChloNUYpaPTkPLKVfxRvettW4qily356MwL6Qh3RYiFn/s2n
	 iTNfFG/Da+hylGVIWIMzBGXD5X3M7/2wjB1wc/Radayl3ZdQH5021BS9JBCQWwknl5pBn
	 BvbrjwazXFfOG/TmYaE5ObyMoi/b/5+Uk31HENV/EZS4G6Wcx6Z8EzFlDWS/BdbhLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQXbH39l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C7D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQXbH39l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56C9E1F0092B;
	Tue,  8 Dec 2026 16:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745618;
	bh=TRKS4AZuZqDGLZ96LAqYo8cQVV4X3UMbCSypdrUdUdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JQXbH39l/KKjEIz/f7EJXsd1U3cgAG0JqoUmeLxFCt8h+pNHDfm1uARVzb2eVudUN
	 gqdI+lG/Ra+QTRHKlTaRqD6GE/z/EtD9rjb7CtM7YyF2voO6fqOmXKhXWU7zPp7bdi
	 vhuDNTzNNTXEU78SEJuXb3Ivsw/kEOotvAfs1tlv8BiLDux/tNwM+vRL2SVOGdG6Cg
	 Rm3HESHp9t4wCu3bw4bVLnGsMAbN6XP4J+dir7YFVFypxz+gr4KM1pnLp9XHdWS62I
	 lqxx2ljo5sW0zuOT4a4GixHOtwJTGhipaKWDRvbMxLWt5YJJxcfzETZSEa1m6CCpXq
	 9uNjfqfoEDjNw==
Date: Tue, 8 Dec 2026 16:00:16 +0000
From: Harry Yoo <harry@kernel.org>
To: Junseo Lim <zirajs7@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axggXZKGbHx-nUXi@thinkstation>
References: <20261208140254.6380-1-zirajs7@gmail.com>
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
In-Reply-To: <20261208140254.6380-1-zirajs7@gmail.com>

Hi Junseo,

On Tue, Dec 08, 2026 at 11:02:54PM +0900, Junseo Lim wrote:
> During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
> while an empty sheaf is refilled. Other tasks can enter the same path
> and obtain or allocate more sheaves before the first task returns. The
> recovery paths then put those sheaves into the barn without enforcing an
> overall limit. Although this recovery path is uncommon, a userspace
> workload can trigger it repeatedly, causing the barn to grow well beyond
> its intended limits.

Can this grow without bound?

> Limit each barn to 20 sheaves, counting its full, empty, and partial
> sheaves.

I don't understand why we need this new rule (total # of sheaves <= 20).
Why enforcing MAX_FULL/EMPTY_SHEAVES isn't enough?

> When the barn is full, a newly returned full sheaf replaces an
> empty one if available; otherwise it is flushed and freed.

Same here. Why do we need this 'eviction' mechanism to solve the problem?

IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
racily reading nr_empty/nr_full to solve the problem (just like what
rcu_free_sheaf() does now) or am I missing something?

> Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
> Signed-off-by: Junseo Lim <zirajs7@gmail.com>
> ---

-- 
Cheers,
Harry / Hyeonggon
