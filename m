Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450951;
	b=fHLPaEAiPxXXaecM1bw75IYTnthZ5mtAzNSdQiNh8CDFzVOVM05jQFolS0wu9XMJojDo
	 jk5TnkkTnJt2EthIqInefg/uV4hV5EHY+M+BgEGflWWpopuJtjzRwjuCYPRB+LFj85Pus
	 enA8HNbhJJLrUfNmWNrvXVaRLQPn7zsSHqljixEWZeKMnfJfOHqfskrkjFCTxa1VBDTSl
	 HpIzBRCLld+jhvQ4Md0cCZZ1/4jV8n9frBdqz4ZE3u2LegwQmwu7Pdd40tXdguASD5gO/
	 LwrRji9VxxTFC5jZI+9JBP8gVvGp20rxt3eYQ1mmYVuw1SHV1e7rNw3gk+cVHatoSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450951;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0Q5Tr2cVtuHZTyLUM4jD3kElVz75gDXiKwBPjKTqSYQ=;
	b=1oc1hbSlcXvJfiQUIDjxtNYQRQOVcfHBLxmcNIAeXGnqbiOLNrhuWtc4zoPHsg7dc5w2
	 bkQdvoL+RW5VKFIWlEG0jyIaO68ertqVcWKNj9dyFemuBf8QxhnxmiEO/INXRi1rVcyml
	 XVQCDjMdViffuDCkTLpH+JtQSvAV13bgdZJ570r1vLCtDn0k3wBIWbRLpa4aAxlQNEDJ6
	 H3dKRcHwl3Osw0V8b7yTB4356bfb0y0GCqURMr0BF2MjD1dvcPi9CEWdaUVQ1gA3Lv4ks
	 nNn4Bz7QeRENOfurDWxJK2RI3s+FgVwEmL2DVKAxtRMtD1NLfX+dBOfguZ+FZvXJn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4j6ELAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1C1606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4j6ELAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B591F0156B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450950;
	bh=0Q5Tr2cVtuHZTyLUM4jD3kElVz75gDXiKwBPjKTqSYQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c4j6ELAOufvQ6EHhA4JTVvERT83XVwXoBiQtW/qTKedUl/atHChZnAwcMhnd2jsTP
	 ZVQNxY1U/vKIOXptgNrRdFPDOi/d7VqlAmN/B8MTMRYy6XQEBL9elvK4+3vgnGpEms
	 yBoSHga6h8UNa2YpJoi+HKluVUpxFBN8zL0aYDihdyBbMq8YsenH+kqI/BTRbss7zJ
	 K7Ai6bPc9FHGT0zQTGHUIgpM5MEDwURWNi7AffEhhljk0Y8gRuTeKGHG6kH2rSGmxY
	 WIVR+tmf8JMrEqq1anok1WGgfBISv5Lz1D3fW7tCrb0kmsPx1DQPlrPnagBjjSbPkd
	 qA/4Va2VNmEnw==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c649bfeb0so2762885a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:55:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsPmERae32wVtWYcbm4F40/3MHqHJ0eEG9XK7kC7c4CzSkivH1O5putiL4iymSwILei4w7oA7I+rpR34Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyXfyNCFLOIXMPE7bgXWJS1H69NRmYSbjCcFCY8PSXp5Am7KVY
	WACddtmEu6KIFo20LbwPPq/TG7nVeTaWsdVS4lWhgktV8uYChy26AJS2lEFj4z196+1BEmcxY8h
	5dg6qCTNwRxH8vX25AoFuQPHzMWJHH7E=
X-Received: by 2002:a05:620a:4444:b0:94a:d402:8706 with SMTP id
 af79cd13be357-94d7d082dc1mr590384485a.3.1797450950022; Wed, 16 Dec 2026
 11:55:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215015244.962018-1-weihsu@google.com>
In-Reply-To: <20261215015244.962018-1-weihsu@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 17 Dec 2026 03:55:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
X-Gm-Features: Aa3M54rzgqMaiH8QQ-HxHTHJXKQSzgpnYFblFNFxBK3U1ESRlA88Ev460JrRpUI
Message-ID: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
To: Wei-chung Hsu <weihsu@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:52=E2=80=AFAM Wei-chung Hsu <weihsu@google.com> w=
rote:
>
> Commit 4d5d14a01e2c ("mm/mglru: rework workingset protection") defines
> LRU_REFS_MASK as valid only when PG_referenced is set: folio_lru_refs()
> returns 0 whenever PG_referenced is clear, and lru_gen_inc_refs() clears
> LRU_REFS_MASK and sets PG_referenced (resetting refs to 1) whenever
> folio_lru_refs() is 0.
>
> However, the non-workingset branch of lru_gen_refault() restores
> (refs - 1) into LRU_REFS_MASK without setting BIT(PG_referenced):
>
>         set_mask_bits(&folio->flags.f, LRU_REFS_MASK,
>                       (refs - 1UL) << LRU_REFS_PGOFF);
>
> As a result, for any recently evicted non-workingset folio that refaults:
>
> 1. folio_lru_refs() reads 0 instead of the restored refs count.
> 2. The next folio_mark_accessed() (either from a subsequent read() or
>    from folio_add_lru() on a page fault after commit 6cbdd9726fb5
>    ("mm/mglru: use folio_mark_accessed to replace folio_set_active"))
>    invokes lru_gen_inc_refs(), which sees folio_lru_refs() =3D=3D 0 and
>    wipes the restored LRU_REFS_MASK back to 0.
> 3. lru_gen_folio_seq() places refaulted non-workingset file folios into
>    the oldest generation instead of the second oldest generation because
>    PG_referenced is not set.
>
> Set BIT(PG_referenced) alongside the restored LRU_REFS_MASK bits via
> LRU_REFS_FLAGS so folio_lru_refs() returns the restored refs count and
> subsequent accesses advance it properly.
>
> Fixes: 4d5d14a01e2c ("mm/mglru: rework workingset protection")
> Cc: stable@vger.kernel.org
> Suggested-by: Kensuke Miyagi <kemiyagi@google.com>
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

Hi Wei-chung,

Thanks for the patch!

Have you observed any measurable performance improvements with this fix?
Do you have any performance data from real-world workloads?

Thanks,
Barry
