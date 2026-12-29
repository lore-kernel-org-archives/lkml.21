Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505505;
	b=MthJb7edeM0Riort3bs0xPT4wjdcO3Cty/SGlPG7j5/B58Q3NwZwodRP+Rz/5ijJ1NJQ
	 4tU3ioDcdkjMg4C4Gf8EZkWFwxkItzQPoE5QBMlQBFv0T5SnZPZeU1dZzExJfQT6dlGyh
	 rYO2DCOZK5IrjNMNjBPHKEvC3l7kMTbuLS1LBzULCI7E9FYFwX8+RqLOQpvi9GT2Xpj9t
	 G+zxZVg6doyEBlcrMfI/+ZJDEcos+P7g2R78u0m1fwFKtNtQ4XY9vdm8+RZPvmTyZTZqi
	 LKr/XQBAak6AnJK8GuxurpLLKLHp4OFUF+bP9vbImS7oWnC+ST7g7irA5oTtcMxbsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505505;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NKOiLcI3ZCVGrlHwNWjaoAuUKzGEO8BQ7rsKmtq/FZI=;
	b=5qTAPYafH4L/gNYvzAT+pqMvVyzMeo+Q6RlMsxeDMDVBLenq1ainp27WAv2sVwpnXGMs
	 5+Et0537A6bnmyzTrvAB4nb+AN39nFPcQJPUHPk4/NnMH0y9ftjyGLES4a82kVAAMuShv
	 keSDAMYqaWkQOGuWAq5J+ry68KAWk5rQk3ZCb0KJbBh5POc6jwCEasWJq7XZcAodb6c6w
	 UAJRBKm8lTdkfDt7L33HwcNyTS8yRymlfcYtUPnBYnyXNPxD6J30FffmgdJ9gaK8bffda
	 XLj+Ke2HEOncHKQTUFEeS/PZoAJv1u4hffNKzAQZnuGdPmytu5gIKwteeVPjC0Da/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjereSFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D9A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjereSFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E131F000D9
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505505;
	bh=NKOiLcI3ZCVGrlHwNWjaoAuUKzGEO8BQ7rsKmtq/FZI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MjereSFhe9itmrWeug0SfwZkTveeJM278PKNqLevPpRvFiqQSSxV2d3/OAh80ZjCX
	 FlOSI05gVFpgZtwoyjxDnZHTG9M9yyy+201l0os2iQXHDrvDWdBmJOSexPnJRbdAqm
	 tT1YBYrxCk5gChUJENSk0a+1XQ+O1V0yP1ASkMDNl//YH2Rs34g22UB2Ij1gVRISCK
	 96UoIjk7g0nspCQcPoACNcM2X3h8zfgEEOTdm8G33rLSjMxb9na5xyhedt9iKd9aGz
	 3D9fekp3M1SXtLr6RJ7UxqKronq7N4b8srJQSLHbQTosySv9BC50GnUTg8eP57+upj
	 oKs13swheiW0Q==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c649bfeb0so643396785a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:51:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEBLFsqOfGqOkGOqmKlWlx09knUq/cansrQpVce6gBAv0+9mKWyMbRU6LkvqqYE9JWuTrEmpRbQysNXVGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaoWz2m1AAQqlKBkfBZXz2r7BoThTKlaSr9hy7NFzz+yBfXpEV
	1Fqap6ZKh5yGV87qUX0xcpTMj9S7p9pBfR1R93anuJMvxq5qY3QfHhOX27fpFPYZ/Khqn18OboQ
	GpyQqITZk1tSBBGWfmlmlVSUr/LqNwRg=
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id
 af79cd13be357-9562c004425mr3776859085a.15.1798505504534; Mon, 28 Dec 2026
 16:51:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
In-Reply-To: <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 08:51:33 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w=iT1Ndzvk0VtLJMcVqhH9ga2oHzWCOPju-Uj4FD=VdA@mail.gmail.com>
X-Gm-Features: Aa3M54oWwIH7FOgosy5CqMvcDRe-iI2ezZ1w2YyaEjz-AAe0Gxnx4cBF66DH5J0
Message-ID: <CAGsJ_4w=iT1Ndzvk0VtLJMcVqhH9ga2oHzWCOPju-Uj4FD=VdA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Xiang Liu <liuxiang.277@bytedance.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:26=E2=80=AFAM Andrew Morton
<akpm@linux-foundation.org> wrote:
>
> On Sun, 27 Dec 2026 18:13:57 +0800 "Xiang Liu" <liuxiang.277@bytedance.co=
m> wrote:
>
> > Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> > tail") restores tail placement for folios that may have missed
> > folio_rotate_reclaimable() while isolated: when do_rotate is set,
> > move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> > unmapped, clean, not under writeback, unreferenced, and has no
> > unexpected extra references.
> >
> > However, move_folios_to_lru() does not check folio_test_locked(folio),
> > unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> > This was noticed while testing that commit under asynchronous I/O
> > workloads (concurrent async swap and file reads), where
> > move_folios_to_lru() placed orders of magnitude more folios at the LRU
> > tail than had actually missed folio_rotate_reclaimable().
> >
> > Specifically, both file readahead (readahead_folio()) and swap-in
> > readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> > their temporary folio reference after queuing asynchronous read I/O
> > while keeping the folio locked until I/O completes.  Such an in-flight
> > folio is inactive, unmapped, clean, not under writeback, unreferenced,
> > and satisfies folio_ref_count(folio) =3D=3D folio_expected_ref_count(fo=
lio).
> >
> > When shrink_folio_list() encounters such a folio, folio_trylock() fails
> > and leaves it on the put-back list.  move_folios_to_lru() then puts the
> > still-locked folio back at the tail of the inactive LRU list instead of
> > the head, so subsequent reclaim scans immediately re-isolate the same
> > locked folio and repeatedly fail folio_trylock() until the read I/O
> > completes.  Just like a folio with an unexpected reference, a locked
> > folio cannot be reclaimed yet anyway.
> >
> > Skip tail rotation when folio_test_locked(folio) is true in
> > move_folios_to_lru(), matching folio_rotate_reclaimable().
>
> Thanks.  I discussed this with LLM for a while:
>
> : The potential downside here is that a cold folio which is locked for
> : only a few more microseconds gets another trip through the inactive
> : list.  So we risk reintroducing some of the cold/hot inversion which
> : "mm: vmscan: put rotation-missed folios at the LRU tail" addressed.
> :
> : In particular, speculative file and swap readahead which is never
> : actually used could displace useful memory.  And the new test covers
> : folios which are locked for reasons other than read I/O.
> :
> : It would be interesting to test a frequently accessed file working
> : set competing with a streaming reader of a much larger file, both
> : within the same constrained memcg.  How are the working set's
> : throughput and refault rate affected?  Also reclaim CPU consumption
> : and the streaming reader's throughput.
> :
> : The reduction in pgrotate_file is encouraging, but what are the
> : effects on overall application performance?
>
> The promotion of currently-under-IO pages is most concerning.  I expect
> that the kernel will often perform readahead on pages which never
> actually get used.  Oh well, shucks, we tried.  But giving these pages
> another trip through the LRU makes the cost of incorrect readahead
> higher.


I guess there are two aspects to this issue.

1. Correctness: the intention of commit 664208a30604 ("mm: vmscan:
put rotation-missed folios at the LRU tail") is to rotate folios
that may have missed rotation because they were still isolated
when writeback completed. Rotating folios undergoing readahead
I/O is an unintended side effect of that commit.

2. Reclaim efficiency: putting locked folios back at the tail of the
inactive list can lead to repeated scanning.

I guess we could construct a scenario where the tail of the
inactive list is packed with folios undergoing readahead I/O,
and I/O completion is delayed because the task responsible for
completing the I/O is preempted for a long time. Reclaim would
then keep scanning the same folios over and over again, as they
are put back at the tail after each failed reclaim attempt.

From both perspectives, I think Xiang's patch is the right fix.

As for hot/cold identification, if preferentially reclaiming folios
that have undergone readahead I/O is beneficial, I think that
should be a separate topic, provided we can demonstrate a workload
that actually benefits from it. We would also need a better
approach, as repeatedly putting these folios back at the tail of
the inactive list while they are still locked doesn't seem like
the right solution.

I once had a patch Android hook that attempted to rotate a folio
in folio_unlock() if reclaim had previously failed to acquire its
lock. In ACK (Android Common Kernel), we have spare folio flags,
one of which I abused to track such contention.

The idea was to defer rotation until the folio was unlocked and
became potentially reclaimable. The implementation was quite ugly
and potentially buggy, though, and I never properly tested it:

+static void folio_rotate_contended(struct folio *folio)
+{
+       if (folio_test_clear_contended(folio))
+               folio_rotate_reclaimable(folio);
+}
+
 /**
  * folio_unlock - Unlock a locked folio.
  * @folio: The folio.
@@ -1584,6 +1590,7 @@ void folio_unlock(struct folio *folio)
        BUILD_BUG_ON(PG_waiters !=3D 7);
        BUILD_BUG_ON(PG_locked > 7);
        VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
        if (clear_bit_unlock_is_negative_byte(PG_locked, folio_flags(folio,=
 0)))
                folio_wake_bit(folio, PG_locked);
+       folio_rotate_contended(folio);
 }

Thanks,
Barry
