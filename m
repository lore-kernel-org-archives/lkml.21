Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298492;
	b=jzZmmqv8BNsfz8Uzwv+nCTR/VWqDNBNo46NrUfBjBtFtSBPJuwbVIrBIey0QssTHLTPi
	 1xlrVpaWgoRsGA8O51/m9N7cWWC1RtoE+5uQQ8A8czdZWhs6tu1rrwkTOP8zz8SpwgSeT
	 iKPvoWbz8v5gRPLJRrMJTKlXN0Nyg9aezoV7iw7QUlPi8DCnNSaDaTPB1/REwXL2ZbYar
	 mc9/gWhJ2Sl05B6UbBn5wuL+ly1BUAlUeJQnMQdRKCJ6qfw/K0HzUhWteJsM2fTSKlmHs
	 ct4znWEyTb+Ww1zWbSYvLgvI58DmteoGFdS6vC9iUsTGy9O8p7q800Kw7bXstZCr2bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298492;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AkhkHIoN6Ls9w8wYXIKj1M6soCdpXJJlKW0Gc3OflvI=;
	b=MDHyDLhh6/Dslm9e7HSwXr7D97F97lqAYPvaXIBA1Di4JeTijfX6b3q07ds22JxYVNOL
	 W6MADQvIuuH0MvRheANsfG/dOBvtXf1N0bvpejtR5AmC8xC/5ogzP+KXjvdjdERzRVR14
	 AAfMBVtZEImzt0bTmwIYVGW14mQQHxKOjkyW1w6yBgqsqLrOtfme9Dn+sQn5m5MsvsU6j
	 xrcJVzUtChop6c3SNw2UEp/8voJTIgHAzpa5YIc+MrU7+MbeTG6LvWKa5l7CsG88jshls
	 5z/nuvjvwdc5r/6rXOjIEwb0qUqsiNbGlSpxo+sDwougY6fkBGo1eXhnR/uyYnrqisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQc7HmJ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7E2606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQc7HmJ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951211F01565
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298492;
	bh=AkhkHIoN6Ls9w8wYXIKj1M6soCdpXJJlKW0Gc3OflvI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mQc7HmJ+iA9CnIGDc9DikkT0iQVkYfgrau+H2caoDJRKwQvtoqRPTnmUpJotK8a/I
	 3V8FaotGNwAnr6v9FSSOIlf31iIfq/9qne2XAjna0x5NEbivpVEfhTyD4Q+0WtStbn
	 yd3B9kaRYVC9aV8fI+bxqaDeWyF9eXnZecjCOCluj13l02rN19ew5egCfo4/aq8rc5
	 ry7SiFaLyxW9oLX6uf+Kgb/rZRiW/mlaDK2DzVMlLE9z8c5vdipZBIah1XN6+GrVQu
	 p2bDnxH4BUhMpWcJc1kEe8L5CSzkdxm65RiHIODUz7diBHPJKUb7xLJM7J5LBoNAK4
	 nwk4JWd10hgaA==
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213f004a14so1493386d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:34:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGE7dhTk0lgM2hOVFJ8AEbTpvtA1GQiE54yhJFChrncNegBaQ3ExedQLEqVEvBORDAoz3CUMVpgNnKdzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8evL9yO9LQTW5UJfR6tbGnAEPCFSE8DehVkH1CvkTXMouCtyMY
	saabL0+1XJdZkneZUIS0WGbQS4PwyE+81clG3JVM1kkffLK2j/vXhrgig/o9XvesUli2/eTFAsj
	Y368YFn4/Fh06mGUg7mUORr5rHxthKmI=
X-Received: by 2002:a05:620a:4052:b0:94a:82fb:2cfd with SMTP id
 af79cd13be357-94b00424ce0mr1497010585a.71.1797298491642; Mon, 14 Dec 2026
 17:34:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 09:34:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yd67VfX+TwhHajo=ME_sGRjY9z4C7a25fbpov3AL5AEQ@mail.gmail.com>
X-Gm-Features: Aa3M54r4-7WCPslJa1HqUw4aQrIAyg8lxhvqIf-2H-cKm53kVEc6sZxkJSkTR8c
Message-ID: <CAGsJ_4yd67VfX+TwhHajo=ME_sGRjY9z4C7a25fbpov3AL5AEQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:36=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev>=
 wrote:
>
> From: Ridong Chen <chenridong@xiaomi.com>
>
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
>
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
>
>                               workingset_refault_file
>                            classic   MGLRU   MGLRU, patched
>   A kept                    +48648      +0          +48643
>   A removed                 +48648      +0          +48643
>   read back in A            +48648  +48643          +48643
>
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
>
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
>
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>
