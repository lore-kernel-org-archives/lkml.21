Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549694;
	b=hUsuKSWpbZuFETbo1a8vneR26QG6w+h6jQwln3imuvJ3kae9PSL23o4LVdO48+f2XI4T
	 qFPEVNyYd4ogtxYrlW8UGszui4Dd4PuWgVzZ404u0EP5ECgZSN5x+2r5OZuIO307KVT7x
	 Kkud1qUguP3f7SjGGfoLPIaafmz9uKM9y+LvRVEKfdfGQkj+CuWz7ZJD0tXqoJRWdBacw
	 NZisMXnogTcR+xiRuKxLiAMbmM3qiTHTCbjwKM6oOUd63EdqJRQqi53aZxCPF9Ydvthzl
	 HLh78twoEsUuAS2YhoBV84UZmseMGzOmlVBNAvGyJ0N4SBpzDtH+Mj/2pHq3ISmMKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549694;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vOTT1ys79wNIp33rnt7/Ktsc4+FHAge+IfMC8R9q1n0=;
	b=2SsXBfeDz+69k1Sufk3wiww0bgUBkl2HusgAbXldPbPalH+4T5Ke0lGZ7V9ZDBn29S8L
	 b8Oyz9sw/A2TX3we4f0hP+MkL7vTNIKKNjK+51cHf/AU+WktqiVJsoTkqNc8WaWfLEOfO
	 fidDJNA7mWaKBHo33/wVMoix5rqx1yVdc1QVaeyblC6Nr8s42oSBjlaLyJijGlIaYpor2
	 uEtG/vVIyQqSaP9ApEn4oMa0UtUk35afu8xypgfQabXBWTPQHkPfeUK+koYJflZCbN/fp
	 Z6CsPRupNPYikLSQ1VV0zgzKfWVMBNGzGbfFb8JL4NPu3nQihNZI+naGkFiYjHlQZcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em87IEMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B29606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em87IEMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DDEA1F008B3
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549694;
	bh=vOTT1ys79wNIp33rnt7/Ktsc4+FHAge+IfMC8R9q1n0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Em87IEMGXWHEo5XR5sXP7dNJIYDwSR89UTPh1Dp1RCM0uloxqZCc9Mp4S27xgQBGu
	 KR4B9vnEOHGTxMRpEWXgo5YOkyOF+20j6gNsqBpXSDQp1ZIw116azChxuSRoHP6tU0
	 ni+XXF1SFgartw8QgPbOo4/rzU4uPiV3aTrKGzEVAV6Dre0wp1aOzjJBJXqnkD9Kad
	 DVZOwHxw3GoxomcW+uQeBAXO9zGas5oSiagWpsUpXOiBrtkPgAaJazrOejji41e1GP
	 OQ7+lxYaebL8nLBhJtU/EIs+TlpTnjrGi8ql1tf7NKpxFb0jjZMjYm3am0wQdcuGqT
	 W1dUqo+d97c+w==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b0803169eso151212285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:21:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVe8FuUofXYcZc0Pkz6AWiaOGFVqNk6W5hAMoXzSe1oX++00sMtyKD22cyYqFo2TJjk9XTwCFcJeW9sag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr44NIMWgF4mlagcdiKuFGMZFZjnP6ILs43mcyueSUCrf0GQ0g
	DhJXQlSzGuH1orO9On3m5UvEOuL/JqzyDdbaXSfaiAPXh7TNOkoaGna50tOP/nsmddjVejK44zi
	5Y7gnuUrqmK7ccKD6vXBVwvWFmSCbs5A=
X-Received: by 2002:a05:620a:a29b:20b0:949:730b:53e9 with SMTP id
 af79cd13be357-94f11621837mr502968085a.31.1797549693800; Thu, 17 Dec 2026
 15:21:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797540904.git.chris@chrisdown.name> <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
In-Reply-To: <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
From: Barry Song <baohua@kernel.org>
Date: Fri, 18 Dec 2026 07:21:22 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
X-Gm-Features: Aa3M54pMYiPASvQ_jYB5wJgEeSn9oTNCRIaOdMcn65ZQh3LfJ28CKtg7S1xwDHo
Message-ID: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Stevens <stevensd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Thomas Andersson <thomas.andersson@gmail.com>, Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:01=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> When direct reclaim has gone through all of its priorities without
> reclaiming anything, do_try_to_free_pages() sets memcg_full_walk and
> tries again. Only after that does it override memory.low or report
> that it has failed. On the classic LRU the first attempt may have
> walked only part of the memcg tree, and the second visits every memcg.
>
> Under MGLRU, root reclaim instead takes its memcgs from the memcg LRU,
> and the flag is completely ignored, so subsequent attempts simply repeat
> the first.
>
> shrink_many() only walks the old generation, so a memcg which has been
> moved to the young generation is out of reac. It also walks without
> memcg_lru.lock, so it can find no memcg at all while
> lru_gen_rotate_memcg() is moving the out of the old generation.
>
> This is not so easy to hit right now, but the next patch will move every
> memcg below memory.low to the young generation when it is skipped, so as
> you can imagine this is fairly important to fix now :-)
>
> Fixes: b82b530740b9 ("mm: vmscan: restore incremental cgroup iteration")
> Cc: stable@vger.kernel.org # prerequisite for the next one
> Signed-off-by: Chris Down <chris@chrisdown.name>

Hi Chris,

I'd prefer to avoid introducing shrink_all(), as it could hurt the
tail latency of direct reclaim. The current memcg LRU is designed to
reduce reclaim latency while maintaining fairness across memcgs.
Having both kswapd and direct reclaim follow the same memcg LRU also
keeps the design flat and simple.

One question: we already have a memcg aging mechanism that advances
the sequence when the old generation becomes empty:

        if (!pgdat->memcg_lru.nr_memcgs[old] &&
            old =3D=3D get_memcg_gen(pgdat->memcg_lru.seq))
                WRITE_ONCE(pgdat->memcg_lru.seq, pgdat->memcg_lru.seq + 1);

So I'm not quite sure how reclaim could get stuck with an empty old
generation. Could you elaborate on the scenario where this happens?

I'm aware that concurrent reclaim may delay the detection of generation
changes, and David has a patch addressing this:

[PATCH 1/3] mm/mglru: rotate memcgs as soon as aging is observed
https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@go=
ogle.com/

Does the problem still occur with David's series applied?

I'd really prefer to address the forward progress issue within the
existing memcg LRU rather than introduce a separate reclaim path.

Thanks,
Barry
