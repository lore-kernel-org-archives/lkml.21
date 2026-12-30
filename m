Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648977;
	b=ChoPmriijG+kyHt0AaCFcs1O6fXqcLn8nksm5KpMiKJEd2B0h8rBevmTrsm6murcphUe
	 7AW1hpkJeHI7uhWBxa7ZqITwjfLvoMzuvAg7CKnxFfjIR6mMBKAycZjgCic0KlZVAvui8
	 ixwmT6kK5Q1oksUI3Zg5v6bDnjGE+l8ADE4Es/zjJZKvNMcEyZ79FqFlGWtNRmj9huGOG
	 oBos6uIfRzbdGtX7DTKMZ7dT6tWYBcxBO/otdiz8mqhSzPtsQ1FP8ox+MG8GSrYuauE73
	 sAMV0cVM047sxBS8Hcnt33uGFSUMMdlMhBin/Z4GStLDO3GMg39q5O13oEHM8glTAGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648977;
	h=DMARC-Filter:DKIM-Signature:Date:References:X-Original-From:From:
	 In-Reply-To:Content-Transfer-Encoding:To:Message-Id:Mime-Version:
	 Subject:X-Mailer:X-Lms-Return-Path:Content-Type:Cc;
	bh=7HSmMBHpGYjfk5V8u1j3dDygyz5qLoq0QpZ5xH+98yA=;
	b=sLjsSG6pfIflCaugPk4VabAIs4HdyR4eXYvIrrYjcMUlLKWvtxeXPWH97AQiAu6W3CpQ
	 S4IFlcLsjVzl/+CNF5oJzGZxZA4unHPs5AndKCcCltnZeK+nUdIrQzu6Qi83PpgFuQhHw
	 SR6s+5WzAegaZJS/ISY685bfrAa9F0j9BICqL76ZQ7D6DVnv4Zmhwc9r1p05YKw1FUUqt
	 AfewVK/QlFinPW49LHUuAc2wShyo9STlHI+LiI/IIhFAPEngIpglQ+wxmGxXgVrKWR2Ci
	 pR9wMCVJrwTNjPlrZUK/OZPamshKYrIuIGO1C6/tJgRBUKpneWqHc3L0uEE2T6muJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="mg/nyDTm";
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A747606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A747606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mg/nyDTm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798648970; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7HSmMBHpGYjfk5V8u1j3dDygyz5qLoq0QpZ5xH+98yA=;
 b=mg/nyDTm24OkWj/SP34TsgMLtn7+wu/ssgUcx5TK4RAxOFjEbff0kKsW0U+2LoG7QNDb4D
 Quw9JrE8j/zDDtspVF8nzkibppbAVB8xjXPfkZdDWZdpfGaGx21AtGPBJouIhermR4bTnn
 3ec3PCkKLTgRoWIazhnlyAzJR5rQoQnXy/IYiTdev5YZVweBnQPkzN6Vbu6N1GXBqViJcJ
 Uyg+dAPRyKyew6aZqnd5khBbzhmffMb0s1q4MrHucXaSitIdc44jRuNm0hwMzU9NS5ZjE5
 7I2dbOzy64zatHK9d8kYxwVw08X8dqZpfsQTe4GOdXn4eugJjIMb6aAerhPUBg==
Date: Thu, 31 Dec 2026 00:42:23 +0800
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com> <20261229165735.1336595-1-liuxiang.277@bytedance.com> <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
In-Reply-To: <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
Content-Transfer-Encoding: 7bit
To: "Barry Song" <baohua@kernel.org>
Message-Id: <20261230164223.528314-1-liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
X-Mailer: git-send-email 2.20.1
X-Lms-Return-Path: <lba+26b353488+88f38b+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>

On Wed, 30 Dec 2026 05:52:24 +0800 Barry Song <baohua@kernel.org> wrote:

> I agree that it would be good to address the locked-folio case
> first and look into the extra-reference cases separately.
>
> There might be another related case as well. I posted an RFC
> patch a while ago:
>
> https://lore.kernel.org/linux-mm/20261003054216.9155-1-baohua@kernel.org/
>
> I ran out of time and didn't get a chance to follow up on it.
> Perhaps we could revive it together if you're interested.

Hi Barry,

I'd definitely be interested in working on this together.

I looked at your RFC and noticed one catch on current mm-unstable: now
that MGLRU-FG has merged, PG_referenced is bit 0 of folio_lru_refs(),
and lru_gen_eviction() uses the full refs value for tier eviction
accounting and refault shadow entries.  So clearing PG_referenced in
folio_check_references() and testing !folio_test_referenced() in
evict_folios() is no longer safe.

Looking more closely at the retry path in evict_folios(), it was only
meant for folios that finished fast async writeback while isolated and
missed folio_rotate_reclaimable().  Because the check currently only
filters out active/mapped/dirty/writeback folios, several unrelated
cases can slip onto the clean list -- e.g. locked readahead folios,
extra-referenced folios (from concurrent filemap_read(), splice(), or
do_swap_page()), the FOLIOREF_KEEP + concurrent munmap case from your
RFC, concurrently truncated (!mapping) folios, and swap-in readahead
folios that happen to unlock right before the retry check.

Given all of those, my first thought was to track async writeback folios
explicitly (e.g. via an extra output list from shrink_folio_list())
instead of chasing them one by one.  However, adding another parameter
and branch to shrink_folio_list() just for MGLRU retry felt too
invasive.  So I started thinking whether we could cover most of these
cases purely inside evict_folios() by tightening the retry check with
existing invariants, without touching shrink_folio_list() or
PG_referenced.  A rough sketch of what I have in mind is something like:

	bool skip_retry = !IS_ENABLED(CONFIG_SWAP) || type != LRU_GEN_ANON;
	...
	if (!skip_retry && folio_test_swapcache(folio) &&
	    !folio_test_active(folio) && !folio_test_dirty(folio) &&
	    !folio_test_writeback(folio) && !folio_test_locked(folio) &&
	    !folio_test_readahead(folio) && !folio_mapped(folio) &&
	    folio_ref_count(folio) == folio_expected_ref_count(folio) + 1) {
		list_move(&folio->lru, &clean);
		continue;
	}

The rough rationale behind each check:

  - type != LRU_GEN_ANON: reclaim only queues async pageout() for
    swap-backed folios (anon and shmem both sit on LRU_GEN_ANON; dirty
    or writeback file folios go through activate_locked).  This skips
    retry completely for file batches (e.g. filemap_read()/splice()
    extra-ref, locked file readahead, truncated !mapping, and file
    FOLIOREF_KEEP).

  - folio_test_swapcache(): excludes non-swapcache anon folios, freed
    swapcache folios, and mapped shmem folios (shmem_swapin_folio()
    deletes them from swapcache before mapping).  That covers the
    meaningful FOLIOREF_KEEP + munmap cases (file and shmem) without
    touching PG_referenced; for a swapcache anon folio unmapped by its
    last user, reclaiming it is fine anyway.

  - !folio_test_readahead(): async writeback completion clears
    PG_reclaim (aliased with PG_readahead) before clearing PG_writeback
    in folio_end_writeback_no_dropbehind(), whereas unconsumed swap-in
    readahead folios keep PG_readahead even if I/O finishes and unlocks
    before the retry check.

  - folio_ref_count() == folio_expected_ref_count() + 1: skips swapcache
    folios holding an extra reference (e.g. concurrent do_swap_page()
    via swap_cache_get_folio()), with +1 for the isolation reference
    still held before move_folios_to_lru().

Of course, this is still just a rough idea -- tightening the check like
this may not catch every possible path, and I still need to double-check
the edge cases and test it properly to make sure nothing regresses.

What do you think of this direction?  If it sounds reasonable, we can
still land the minimal !folio_test_locked() fix first, and then look
more closely at the rest together.

Thanks,
Xiang
