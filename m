Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660532;
	b=LVO2D1P63w65O6vqSXfDsRKnFdMY5+dv4HseFbt26hsMzkEsIuII3vtb2WTD6TvuOg72
	 YmJ5Ot0w1z5QCEGVY3TRiz88IfM7PGQ/Ud0IX5+g8xvLfnCD5Dbm4eMnfGEKx7OrNriam
	 aNLZV0jEYjCQzscdNlfAiIFiq2/kuTnQ330mSEe1Mh5MYZMyG6IktGtTpNzAHO2OvBwo6
	 GNRFa3svcbj4N7zSNaeZSTGjDlmNNDkW6GaRsdgxfAQDZENv+N6xvC3d7l32Sumikxm8E
	 cyMKXbDEaehsAtpZbDw6TJwbaJVek8jXCosyWEaQk5C+FJGk/cWoJMouIxTirqrqkHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tnFOGKfyYRfdALWtaE+WUef2SCBipzrJOo4fYNogUKw=;
	b=BbxmlhNWaOFJa47dpTj5ld9LjmV82xIALM+CH5IhSiHA/B0F8ONeUVb9Kxwv0yr5haXc
	 rfmR50tpccJ5TGTF/akQafACiaUPuVsxekFM3INgJ72riY56Fwwmy2hkT4hJGu3hebGCA
	 UpjYWpBifJ+9f6nZ1TabGEeeF1PzBM3iDBdalVavfzsv/iv93IMJobjNBMEYm00EqHGuN
	 5SPcAxGJ9xJ6yyxfJSw5VJXIVkIKdFINvagMWWttMkuN8eEFZV7w1M9dhH3ZO3zg/ule5
	 QX3tfnRYudd2RABOIZRJSWUZ646lV8hi2kp/wX3LxuZZXRJ7y7etjJkceMlz1QaIyzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJHN+QBO;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B94606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJHN+QBO
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1903943a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660531; x=1797265331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnFOGKfyYRfdALWtaE+WUef2SCBipzrJOo4fYNogUKw=;
        b=sJHN+QBOQAeyyk7tsaKdcpsbKm7xSNh2LiSZOpTUU/VT5xglrQzAS2+MOJ+u0aJ5u1
         aL2JTXJhcNpnFLE/iVeidS+zXObbfhXBsCsYGbebC6e0qU8ekBG8YtI4+dWfIXMCBuzO
         DkmSz1YImSrCx1RjWcuLnd4PjgFfIxcIWq9FTTCsENyEzahaTYV8IvrRmCe9yey05aWW
         ZiepAuA1W5utrRr87JRi+uX8u+MXK8ppi8icWMHgLno0O4QgB+U7AdFMxuzS4lmnaKVP
         5VeEG6Q0/b1OQpMT3GNVSDWWPMsPvGZh21Z1XRJNsaCv/9P59FwPR15UouTOaPldHJ/7
         5VLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660531; x=1797265331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnFOGKfyYRfdALWtaE+WUef2SCBipzrJOo4fYNogUKw=;
        b=1PYhyHHd5YS8NPVIYpDGdiH2m/eXOtPEEqgqjN7XEArCUhhXtLdMiOvfV7qL0O8Tv5
         eS8XOEi1/oXz7vNUuk+CqSE4jhjyaowJrWgmSN8sAL9xTARuj6MYxc6HlqFO+pT4PAwV
         c345xwyk2JaVkhZDQbWW9/ekyhwnmddnaY4f2Ttss3ejHm+ZXW+FU7bpUR9qMP5bn2HS
         DKOuSLq2pXFXC2VQeCKqM39Q7rdZ2Lh0qFrQJSJ33HQJvuPtFTs6Xy0fHjobrn3f2E51
         C0MMItoVCwKqgVcDf1V7zodkEXl+akclhcf39KuIe3lVdvuPkoH6zsSU964OAIwkfEoA
         aWTw==
X-Forwarded-Encrypted: i=1; AL+hErEXeaNKLd0PD1jBK4JWoCwJP22ONKQ6pMZF1u7RaEd7n6Uc9c6/khpjOoPrR4EabkqnbX4y4dsObpO1Y2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXScPcnDpN0fWvHh8HM41qB9bpzjCxK33Y2Y6GqelxQCWin1Xk
	X2kth7zz+JvTnB5bfvaDodYa/Mz48KQy5i0uNYEtJOh3yzCTMjq3yZgb
X-Gm-Gg: AZFdTZe3h6jnvIbxxMhIsV8J0YXgMsq36ZVkuNIQ+3X0weMU26AixeWNJ/gknfBth9Y
	m4pWyOntMc+drbP/wh/3TLU4Jf4b+uOAGE4Zpn5a4zntQln0De/XgIs5aIeTKwvkx2JYETgc/fm
	DMPmhqaDaR5uUltSJLAehMof+/10hJU6BMsME1Xf9zjtt3wtSGGejUj6rN7wmvyRf6YnIf1UmWR
	0bHkgRKXUpJLn8YJuJNcUxVQo26zR+HzvURFCXzazCNd5hSmU4M11Rjgh/+cbX7Yj1JwwpcR4oe
	/SFgZ8waJs4QaaYfwG4Pf4AvqL5x5BEvDt1lzKdE1juv6AhEx7XEqYkBLU89BdE1MdaVCNv7+2Z
	Cs3PJpnVsK31kbHEBV0I+8OLODskrbEwkEcqCsNZbxNaM3vaBDekfr3Va0UfN/sUEUzTYeBEcgh
	t6yG8KXEJ0C51WyDAGzBoikPzb+fzK57wj5qdeZKCyzy0XGH0rx9uC3YqjiOmld3ZUZgx3Yotv0
	yaKlJJs8PwVuiXzFhGmr3HO7wChVb033eUZfa2MV939hM8XbhZ2UxkZ6JFiE30H2BZC+6YJEHDL
	EtBsvVNU/lCbVmJhD/fvUvbif43yXL8fgKu+z6812IZbllE=
X-Received: by 2002:a17:90a:da83:b0:3b0:9bfa:72b1 with SMTP id 98e67ed59e1d1-3b5e06db497mr10186384a91.49.1796660531066;
        Mon, 07 Dec 2026 08:22:11 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f1fe2e9sm6344628b3a.6.2026.12.07.08.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:22:10 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 2/4] zram: support compression at the granularity of multi-pages
Date: Tue,  8 Dec 2026 00:22:02 +0800
Message-Id: <20261207162202.3365997-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replying to the sashiko review of this patch, which did not reach the
list. The quoted text below is from that review.

> Can non-atomic updates to tail slots' attr.flags corrupt ZRAM_ENTRY_LOCK_BIT
> and deadlock wait_on_bit_lock()?
> In struct zram_table_entry, __lock and attr.flags alias the same word, so
> slot_lock() uses atomic bitops while set_slot_flag() and clear_slot_flag()
> do non-atomic read-modify-write on attr.flags.  set_slots_multi_pages(),
> slot_free(), zram_bvec_write_multi_pages_partial(), and
> zram_slot_free_notify() modify tail slots while holding only the head lock,
> while mark_slots_idle(), zram_block_state_show(), and single-page I/O paths
> lock tail slots directly:
[ ... ]
> In addition, slot_free() clears ZRAM_COMP_MULTI_PAGES on all slots before
> calling __slot_free(zram, index + i, 1) on tail slots without holding
> slot_lock(zram, index + i), allowing a concurrent single-page caller to
> race with zs_free() and cause a use-after-free or double free.

Agreed on both points. The slot lock bit lives in attr.flags, and the
existing code relies on a slot's flags being modified only under that
slot's own lock. The patch modifies tail slots' flags under the head lock
only, while other paths lock tail slots directly.

Taking every slot lock in the group would be cumbersome. Nanzhe, I suggest
a different lock scheme: always lock the group's head slot, computed only
from the index (index & ~(ZCOMP_MULTI_PAGES_NR - 1)), for every slot access
whether or not it is currently part of a multi-page object. The head table
entry always exists, so this works even if the head slot holds no data.
Then:

 1. all flags of a group are modified under one lock, and the tail slots'
    lock bits are never used, so this issue goes away;
 2. the lock no longer depends on reading flags first, so the
    "hint, lock, recheck, -EAGAIN" dance can be dropped.

The cost is that single-page accesses to neighbouring slots of one group
serialize on one lock. Flag updates on the head entry must still not
clobber the lock bit.

The same pattern also appears in the single-page write path (no recheck
once the lock is held), zram_bio_discard() (head recomputed after dropping
the lock) and zram_slot_free_notify() (head computed before trylock). These
come from the same cause and would be covered by the scheme above.

> Should ZRAM_STAT_HUGE_PAGES and ZRAM_STAT_HUGE_PAGES_SINCE be incremented
> (and decremented in __slot_free()) by nr_pages rather than 1 to match
> ZRAM_STAT_PAGES_STORED and the page-unit documentation in zram.rst?
> Similarly, zram_bio_discard() adds 1 instead of page_size >> PAGE_SHIFT to
> ZRAM_STAT_NOTIFY_FREE when freeing a multi-page slot, and
> zram_bio_read_multi_pages() and zram_bio_write_multi_pages() increment only
> multi_pages_failed_reads/writes without updating failed_reads/writes, so
> io_stat reports zero errors on multi-page I/O failures.

Agreed on all three. Nanzhe, I suggest:
 1. count HUGE_PAGES and HUGE_PAGES_SINCE in nr_pages, and subtract nr_pages
    in __slot_free();
 2. add page_size >> PAGE_SHIFT to NOTIFY_FREE in zram_bio_discard();
 3. also increment failed_reads/failed_writes on multi-page I/O failures.

> Does calling __slot_free() before zs_store() destroy unrelated live sibling
> pages if a partial multi-page write hits -ENOMEM?
[ ... ]
> If zs_store() fails under memory pressure, table[index].element is zeroed
> while ZRAM_COMP_MULTI_PAGES stays set on the untouched sibling slots, so
> future reads of those sibling pages silently return all zeroes.

Agreed. For a single-page write the overwritten data is lost anyway, but in
a partial multi-page write the sibling pages were not being written. Nanzhe,
I suggest storing the new object into a temporary handle first, and only on
success freeing the old object and moving the new one into the table entry
with zs_rebind_handle(). On failure the old object stays untouched.

> Does zram_write_page() leak leftover single-page tail objects and leave
> stale ZRAM_COMP_MULTI_PAGES flags behind?
[ ... ]
> a multi-page write over a window with leftover single-page tail objects
> (for example after a missed zram_slot_free_notify() trylock) never frees
> the tail handles, leaking zsmalloc memory and inflating statistics.

Partly agreed. The tail objects are not leaked forever: slot_free() frees
them when the whole group is released. They do stay allocated and counted
until then. Nanzhe, if that is not intended, the multi-page write could free
the tail leftovers right after a successful store.

> Conversely, when a single-page write overwrites a multi-page head slot or
> when __zram_write_page() fails in zs_store(), ZRAM_COMP_MULTI_PAGES is not
> cleared, [ ... ]

This is covered by the "store first, free the old object afterwards"
suggestion above: on a failed zs_store() the old object and its flags stay
consistent.

> Is it necessary for zram_write_page() to hold slot_lock() across
> page_same_filled(), zcomp_cstrm_get(), and zcomp_compress()?
[ ... ]

Agreed. Before this patch the compression ran outside the slot lock. Nanzhe,
for single-page and whole-group writes I suggest doing the same-filled check
and compression before taking the lock, and holding it only around
__slot_free() and zs_store(). zram_bvec_write_multi_pages_partial() can keep
holding the lock, since it is a read-modify-write of the whole group, but
please add a comment saying so.

> Can zram_bio_discard() free slots without holding their lock or destroy
> live slots preceding the discard range?
[ ... ]
> In the main while loop, head is computed locklessly and never revalidated
> after slot_lock(zram, head):
[ ... ]
> If the window instead upgrades from single-page to multi-page before
> slot_lock(2), slot_free(2) frees table[0].handle without holding
> slot_lock(0) and destroys live slots 0..1 before the discard start.

Agreed. head is derived from flags before the lock is taken, and only the
multi-page to single-page change is rechecked afterwards. This is the same
problem as the lock selection discussed above. With the lock chosen only by
position (index & ~(ZCOMP_MULTI_PAGES_NR - 1)), page_size can be read under
that lock and used for both slot_free() and advancing index, so no recheck
is needed.

> Does skipping partial multi-page slots here silently corrupt data on
> REQ_OP_WRITE_ZEROES?
> zram_submit_bio() routes both REQ_OP_DISCARD and REQ_OP_WRITE_ZEROES to
> zram_bio_discard().  Skipping a leading partial multi-page slot here (or a
> trailing one when n < page_size in the loop below) completes
> REQ_OP_WRITE_ZEROES with BLK_STS_OK while leaving stale non-zero data
> intact.

For REQ_OP_DISCARD this is the existing behaviour: skipping a partial unit
only wastes some memory, and the unit just changes from PAGE_SIZE to the
multi-page size.

For REQ_OP_WRITE_ZEROES it is a new problem. Before this patch a
page-aligned write-zeroes was always executed, because the skip only
happened for sub-page offsets, where zram does not advertise write-zeroes.
Now, for example, zeroing one page inside a live multi-page slot is skipped
and still returns success, so that page reads back the old data instead of
zeros.

Nanzhe, I suggest not supporting write-zeroes when CONFIG_ZRAM_MULTI_PAGES
is enabled (do not set max_write_zeroes_sectors). The block layer then
writes zeroes with regular writes.

> Because zram_bio_discard() now leaves partially covered multi-page slots
> unzeroed, shouldn't zram_add() stop advertising .max_write_zeroes_sectors
> when CONFIG_ZRAM_MULTI_PAGES is enabled (or handle partial zeroing for
> REQ_OP_WRITE_ZEROES)?

Agreed, same as suggested above.

> Can this loop in zram_bio_discard() destroy live data before index or stall
> index advancement when index is not aligned to ZCOMP_MULTI_PAGES_NR?
[ ... ]

Without concurrency this should not happen: the prologue moves index to a
window boundary, and a window is either all multi-page or all single-page.
It can only happen if the window changes between computing head and taking
the lock, which is the discard race discussed above, and the same
position-based lock fixes it.

> Won't WARN_ON_ONCE(bio->bi_vcnt != 1) fire on every swap write bio, and can
> classifying the entire bio here corrupt data on fallback?
> swap_bdev_submit_write() initializes swap write bios with bio_init() and
> sets bio->bi_iter.bi_size directly without incrementing bio->bi_vcnt, so
> bio->bi_vcnt is 0 on every swapout bio.
[ ... ]
> In zram_bio_write(), if zram_bio_write_multi_pages() commits an earlier
> multi-page window and a later partial chunk returns -EAGAIN, replaying the
> entire bio through zram_bio_write_page() overwrites slot 0 with a single
> page without clearing ZRAM_COMP_MULTI_PAGES on slots 0..3, [ ... ]

Agreed, the WARN_ON_ONCE would fire on every swap bio. The WARN was added
because swap might merge several folios into one bio, but for synchronous
devices such as zram it does not: swap_add_folio() submits right after each
folio (WRITE with SWP_SYNCHRONOUS_IO, and swap_read_folio() for reads), so
the bio has one bvec.

Nanzhe, I suggest:
 1. drop the WARN. Classify the bio only by bi_iter.bi_size and the start
    sector, and add a comment saying that this is only a hint for the first
    window, that swap submits one folio per bio for synchronous devices, and
    that other bios are handled window by window in the write loop;
 2. on -EAGAIN, fall back only for the part not handled yet (pass the iter
    back from zram_bio_write_multi_pages()) instead of replaying the whole bio.
    Replaying goes through __slot_free(), which does not clear
    ZRAM_COMP_MULTI_PAGES, so a window already written as multi-page keeps
    its flags.

> Does this self-deadlock on zstrm->excl_lock when decompressing a
> two-segment compressed object with a stateless compressor under memory
> pressure?
[ ... ]
> The current task recursively locks zstrm->excl_lock while holding
> slot_lock(zram, index), zspage_read_lock(), and down_read(&zstrm->lock),
> hanging swap-in, compaction, and CPU hotplug.  Forcing exclusive mode on
> stateless backends also degrades concurrent partial swap-in scalability.

Agreed. For a stateless backend, zcomp_decompress() assumes the caller took
the stream in shared mode, and falls back to mutex_lock(&zstrm->excl_lock)
when kmalloc() fails. zram_read_partial_from_zspool() always takes the
stream exclusively, so it already holds that lock.

Nanzhe, I suggest choosing the mode in zram_read_partial_from_zspool() the
same way read_compressed_page() does, so zcomp does not need to change:
 - zcomp_shared_decomp() true: use ZCOMP_DSTRM_SHARED and decompress into a
   temporary buffer instead of zstrm->decomp_buf;
 - otherwise: keep ZCOMP_DSTRM_EXCLUSIVE and zstrm->decomp_buf.

> Can racing with a slot free and single-page reuse between
> test_multi_pages_comp() and slot_lock() crash the kernel or leak stale data
> from zstrm->decomp_buf?
> Neither zram_bvec_read_multi_pages_partial() nor zram_read_page_size()
> rechecks __test_multi_pages_comp(zram, index) under slot_lock().
[ ... ]
> Additionally, zram_bio_read_multi_pages() calls
> flush_dcache_page(bv.bv_page), which only flushes the first page or folio
> when a block-I/O bvec merges multiple order-0 pages.

Agreed on both. The read side does not recheck under the slot lock. For
swap-in this should not be hit, since the page being read is still in use
and keeps the multi-page object alive, but a plain block device read racing
with a discard or an overwrite can see a slot that is no longer multi-page.

Nanzhe, I suggest rechecking under the slot lock and returning -EAGAIN, as
the write side does, so the read falls back to the single-page path for the
part not handled yet.

For flush_dcache_page(), please flush every page of the bvec (or use
flush_dcache_folio() for a folio), since a multi-page bvec covers more than
bv_page.

> +   slot_lock(zram, index);
> +   mark_slot_accessed(zram, index);
> +   slot_unlock(zram, index);
Is this second slot_lock()/mark_slot_accessed()/slot_unlock() pair
redundant?
[ ... ]

Agreed, it is mostly redundant. Nanzhe, I suggest:
 1. read: zram_read_page_size() already marks the slot, but
    zram_bvec_read_multi_pages_partial() does not. Mark it there under its
    lock and drop the pair in zram_bio_read_multi_pages();
 2. write: the store paths already mark the slot, so drop the pair in
    zram_bio_write_multi_pages();
 3. discard: take the slot lock before the loop only when the request does not
    start on a slot boundary, so the common case does not pay for it.

> Can dispatching the entire read bio based solely on the first slot crash
> the kernel or disclose stale buffer contents on mixed-granularity bios?
> can_swapin_thp() checks only swap-entry contiguity, so a single large-folio
> swap-in bio (or a filesystem read on zram) can span both multi-page and
> single-page windows without any race.
[ ... ]

Agreed. The swap PTEs only carry consecutive offsets, not the order the pages
were swapped out with, so can_swapin_thp() cannot rule this out. The swap
allocator keeps different orders in different clusters, so it should be
rare for swap-in, but order-0 allocations can steal free slots from
higher-order clusters, and non-swap users of zram have no such guarantee.

Nanzhe, I suggest dispatching per window instead of per bio, for both read
and write: for each ZCOMP_MULTI_PAGES_SIZE window, take the window's
position-based lock, check under that lock whether it is multi-page, and
then handle it as multi-page or as single pages. With
CONFIG_ZRAM_MULTI_PAGES disabled the window is one page, so the same loop
covers the single-page case.

Since the decision is made under the lock, this also removes the need for
the hint/recheck/-EAGAIN fallback and for the bi_vcnt WARN discussed above.

> Can zram_slot_free_notify() free a slot without holding its lock if the
> window transitions between multi-page and single-page before
> slot_trylock(zram, head)?
> head is computed locklessly and never revalidated after acquiring
> slot_trylock(zram, head):
[ ... ]
> Also, because test_slot_flag(zram, index,
> ZRAM_COMP_MULTI_PAGES) is not checked below, a notify for an already-clear
> slot when one sibling remains frees that live sibling's object.
[ ... ]
> Revalidating zram_slot_head_index(zram, index) == head under the
> lock would avoid acting on a stale lock target.

Agreed on both.

The stale head is the same problem as in zram_bio_discard(), and the
position-based lock above fixes it.

The missing flag check is a real bug: swap sends a notify for every freed
slot, even one never written to zram, so a notify for an already-clear slot
can free the object a live sibling still uses. Nanzhe, I suggest freeing the
whole object only when index itself still has ZRAM_COMP_MULTI_PAGES and is
the last one; otherwise leave the object alone.

> Can zram_slot_free_notify() wipe out the last live sibling page when called
> for a slot whose ZRAM_COMP_MULTI_PAGES flag is already clear?
[ ... ]

Agreed, this is the missing flag check discussed above; the same fix
applies.

> Should the per-I/O multi-page read/write counters live in zram->pcpu_stats
> as local64_t instead of global atomic64_t fields in struct zram_stats?
[ ... ]

Agreed for the four count counters, which are updated on every multi-page
I/O. Nanzhe, I suggest moving them into enum zram_pcpu_stat and using
zram_stat_add()/zram_stat_read(). The failed and miss_free counters are only
updated on errors, like the existing failed_reads and miss_free, so they can
stay as atomic64_t.
