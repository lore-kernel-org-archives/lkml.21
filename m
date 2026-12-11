Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004515;
	b=i1y82thYMPQt/MEIQ/88xLj0WiSxEP9kjO0DnCzMW+wnG0ZxnyD6uvdxGDUx0XBWV1ux
	 Dg7I1bwqVZS/Awvn6KZD+GmJAEp7kgTcmpQ6kVNo+F3aeH+NSMzgJyAdS0bmb2RyOLGQP
	 0X5il+xAoPeG5mx3QudJ2ZKAxCy1Uyay3eh0betBAwAfMcmlB5aNauk19k1iUtYjjksYo
	 bw+tcDzEta4oWj52lYkxvS+oPfHgS+wmCP2pCvCH+WI+KKseiyRqfi2G2Ka8A1qzhCkV8
	 gWiwtbl0p6vzR6ihqa2EU6JzrTiLp9jIxujwjTXyiOpn5bjjHrA60kj2LuugdkrV/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004515;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	b=268z7/DJl7iNz0v891tPjqtK9TDyCvq7q2lwASYRSxhBEjVOrTEXyV+DD9kLWLP1lu7Z
	 /Nf28uVTvMsbbVh/ZwdwLewS5LBOIiuD7cz75qyqb7viE47WU5ArGWcQXpO9DQyKVf0gW
	 EgW1jqw6LW6vr5wBhCoUmwCqVuRXgNIuy5KA+aoTcyVHFnMCEbnaHEvSjXaoJAO2WoI3V
	 WfZpadp2x8bkDI6a0dkeZTLtWWYJ1mCztqM0mWVEjrOg7AMAIbKjJ+uXaSWXGuI4sfwks
	 YFN/HYTN19UtmCh6qiDZPdbpum394lDQo9fxhchYBeNdlZazFDeW19CQiD/Qtb2Bg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dPquxiE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B02606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPquxiE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E52B1F0156B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004515;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dPquxiE/CpAmE1mFttc09L55eKkgrjAUhyXKMV8lOWkDEQ6aB8UrY/5TVbSMa1Gr+
	 Ryc7JgDQhxciJfsYms6pitj/sd7+rtSkgpsXPjPLO8iTaKyiEajlUyiWDVXlz1Cj+l
	 hloPMVPJOCJOnePiqhpwhp6HYee38ESwmdutD3+RAGdM9JyFDNTU8x2uHWkWA95goJ
	 aTcXvtdF/1o6/o2tIDHO7PPdkbdTctJ6jGM8O0VqkxUZ3PI6Ci5AEqqRQb6i0mgbsF
	 hCn2kZAWV3+Zvl8aM4GF8YH13fBV7nLnkGAN6npnNAKjklinvw3lEHktC6/KdzPfAS
	 SSM4KqdEc5Vow==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so135164866b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:55:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiH+X9Is3vHq+mOApWceKTMQ7l6Zpc0M/5q65Kv8h5cqNChvXNzvAbNUSKXBYnP/yfSv/y84/ni0Fn1eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfNLngvi5eEl0SLiTtJr6hTPhY3zrZ2OpQpYP9n11eNVoPFnOm
	sIpqsTJm5rlqL/6UGQMmPwPbmRptdpFxPcVmMmneSfnRlaCBzPTOTbW74/vuB9nLi2xGo0HbTdd
	/C4rxi9l/2R3h/H7CWyvtAjJZxIl/H/s=
X-Received: by 2002:a17:907:3f28:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c55d10f84cemr232914566b.16.1797004514013; Fri, 11 Dec 2026
 07:55:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 07:55:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
X-Gm-Features: Aa3M54ptjuLp7k0dAZK40Wq9CcYleD7NxH2ngWEuIvybDxhOa0ff3SnvXBwaQEw
Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> Freeing swap entries is expensive when unmapping a VMA that holds many of
> them. swap_range_free() already has the freed slots as one contiguous
> range, but it notifies zram one slot at a time, and zram calls zs_free()
> for each slot. Every zs_free() takes the class lock, frees an emptied
> zspage on its own, and updates pool->pages_allocated, and zram updates
> its statistics per slot as well.
>
> This series frees a range of slots together, so the unmapping path does
> less work.
>
> Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> handles in one call, frees the emptied zspages after the last class
> lock is dropped, and updates pool->pages_allocated once.

Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
that I am getting ready to send out. It does a few optimizations (also
batching) on the zswap side, followed by something very similar to
zs_free_batch() on the zsmalloc side. I also try to batch class lock
holding on top. I was hoping to send it out earlier this week, but
life happens, I will try to send it out today or early next week.

I think our series can be combined. Your patches 2-4 (and any
remaining part of 1) on top of my series would basically give you the
zsmalloc batching as well class lock batching.

If you're interested, I can send the RFC and we can go from there,
either land them on top of one another or combine into one large
series. WDYT?

>
> Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
> frees the handles of the range with zs_free_batch().
>
> Patch3 makes zram update its statistics once per range instead of once
> per slot.
>
> Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
> the tags of a range in one walk instead of one xa_erase() per slot.
