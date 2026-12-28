Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496616;
	b=uQMGvCs6/j+U91q1aeyM3xCa28uQRz26+tC7gDfujLuCkRDVh6CSYgt+oFnHN2Apikup
	 As8fJkz0noWczVntJqufzznT8S+N8IQLyx8kVnUe1NWrPbuoRY6L4XtD7ABpBMyrd6wGU
	 Syd8FPJ4+kOxgy4gFaNseow62SdZQh7mDqgtETHHuAUQazWBeEEAsRw20zMfYsJNiVqYU
	 TCVJv1F4y70L3nqo//dIjJkXF2xK1vtkKpWkFaeJ3xf+NB5gPuLJD331GIHw2ZpNbgNrc
	 hGO9h2D9D+a23EZoiMlVuNsRImT+c/l6ZkluIcG78n2YXgOOUWTI/ygf9N0UTZBVS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496616;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w4OFQJ8R/3NM55lClpFWzgkaoAhkraAfq2vR8R5dV+s=;
	b=iRfOdFhpUX+47/UqHYVWb9nF/zi0/rBXMi6TP+rvyV3mvUtEsMDj6iJasuEgYm5egZV+
	 u1qQx4M+dvLSFu8rpFJFdUoHvaBlG2+v1zXN4Q0H8+VPT4NcFGazfrCddikC7hyhpZcwO
	 Ih2GI/60vAhOKvhMbC8lCqhVqah5Em3p8L97eSkcfsSX14PYv4ZTEkrLGt0ghEZ91xYm3
	 k5z3x0boSf4GuNspidA3LDxLsaoQBqGqV+jqMYjx9BMLi/GZ9IBCQNMuRN1MqCY4y92Tt
	 YX7Cy6SkLar8VKzCjsf4oMT/oy8UxhCHf/nRREOY2tQxwo0uT0LBa1CYgphwZ88nqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk+wMHfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8D9606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk+wMHfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B251F000D9
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496616;
	bh=w4OFQJ8R/3NM55lClpFWzgkaoAhkraAfq2vR8R5dV+s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Uk+wMHfv38GAF0tigLYBeM7WZXQlizFej8yUNCfa57LAL/+XXTjkyM4024eLMBi6x
	 dbBeBKkss6jAG7P1LY1JtSAX1p8rE7CT4v7imBz4cWmvH09PCxFs3YfI3by2OgHphW
	 Q/OUQM+0ecbw18hEk9mPyIa7hbVWyrWVuP9Lf8JUhFWzWmMDTmLo1E+6m0fn7iy2T/
	 xXRTfEDQrF+ameWL3Y/mUkbfcBIidPok8+F+JuadGCML2vssgeb/5NLv/Sdqh8e38L
	 /3nCdZFt8Wi2kHlcjhzI0rRukfO1+4TJ+6RSqev8bfljDSYf7wKl6xDsy4SFApcdTI
	 3B+HGBlAO4thw==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95284f2cf2aso578952685a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:23:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTGr21UhXF+U8NHKmet/FX7m0ta1oNjJBnSj6wgmXB9R5HVNtN+0HX9mv44rm1iaq96WBoWN/C7bls14Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjSWXp/joty/e1UESXrV6Wbc3PiHPnC4j7VtLmX1WVir/0iCC0
	/JBmNDJJ6W2IyN6LVv98upyxiyCBgshjijdmKVycH6WW3meyg+uqqKC67+O5+meLbNA1CG6OG58
	t+90q/OFL19N0EzpLeMHDUrQM6JQKytA=
X-Received: by 2002:a05:620a:2981:b0:93e:c12c:9b6d with SMTP id
 af79cd13be357-9562cf9191cmr3900392785a.72.1798496615090; Mon, 28 Dec 2026
 14:23:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com>
In-Reply-To: <20261227122107.169580-2-matthias.goergens@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 06:23:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oZkw2i-CkO-Es6DjnJn2Wt5Agwquj-z8CP9fh6V8SbMMv7_ekEsvrfmb4
Message-ID: <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:21=E2=80=AFPM Matthias Goergens
<matthias.goergens@gmail.com> wrote:
>
> folio_check_references() keeps a folio if its rmap lock is contended. All
> anonymous memory of a process can share one anon_vma, and split_folio()
> holds its lock for writing. So while one CPU splits a huge page, the othe=
r
> CPUs in reclaim may find the lock contended for every folio they look at.
> They put them all back and declare OOM after 16 rounds without progress.
>
> This happens with a swap file, which can't take a huge page in one piece
> like a swap partition can. It also needs the splitting CPU to be delayed,
> for example because it's a vCPU that got preempted by the host, or becaus=
e
> it's waiting for such a vCPU to flush its TLB.
>
> KVM guests with 4 vCPUs on one host CPU, 768 MB of RAM and a 2.5 GB swap
> file on ext4 panicked with "System is deadlocked on memory" and most swap
> free in 42 of 60 runs with host time slices of 20 or 100 ms, and in 3 of
> 45 with the default of about 3 ms. In most of these panics, the lock was
> contended for the folios that the failing task had put back. With 100 ms
> slices, 28 of 30 runs still panicked with only the next patch, which fixe=
s
> another cause, and 0 of 30 with this one as well.
>
> Keep using trylock at first, to keep latency down, but wait for the lock =
at
> the last three priorities, where the alternative is to give up. This
> doesn't add a new deadlock: try_to_unmap() already waits for the same loc=
k
> later in shrink_folio_list(), with the same folios locked.
>
> In the test above, this also cuts CPU time by about a third (0.67 of the
> unpatched kernel, 95% confidence interval 0.57-0.79), because reclaim no
> longer keeps rescanning folios whose rmap lock is held by a huge page
> split. With the 4 vCPUs on 4 host CPUs, there was no measurable differenc=
e
> (1.01, 0.97-1.10).
>
> Fixes: 6d4675e60135 ("mm: don't be stuck to rmap lock on reclaim path")
> Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>


Hi Matthias,

Did you reproduce this with CLRU or MGLRU?

MGLRU would at least promote a contended folio by one generation to
avoid repeatedly scanning it, whereas CLRU simply puts it back on
the inactive list, so we may encounter the same folio again shortly
afterwards.

Also, in CLRU, delayed stats updates due to
mem_cgroup_flush_stats_ratelimited() may delay the invocation of
shrink_active_list(). As a result, even when the inactive list is
very short and dominated by contended folios, we may fail to
replenish it with uncontended folios from the active list that
could otherwise be reclaimed.

With the latest MGLRU code in mainline, I think the issue you reproduced
is very unlikely to occur, as reclaim can reach progressively younger
generations as sc->priority decreases, unless we hit the extreme case
where almost all folios across all generations are subject to rmap lock
contention.

Could you provide more details about the kernel version you tested,
whether you used CLRU or MGLRU, and whether almost all reclaimable
folios were subject to rmap lock contention?

Thanks,
Barry
