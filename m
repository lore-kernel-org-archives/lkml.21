Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559524;
	b=pDXuIvayJxtQH39qCUaNx7CapbkM17km3f8jRv8Wj/quXAF9S8ZkhyXEM7ZkDysgsigD
	 NOJgL66KUyPs7PEYvVE2182sf28rsIFMZVXJda1qJLzE8kEy4L4UcsgXLeoc2Lf9CS/rM
	 8zsV09+0H4CYnfIM1ZfCDpRQjxsBufP4qvJUc0UNGjy5lqxHi6O7cG0noqZ4/ByNCmuwO
	 CJGRn1bbG9g3HIlb6gQPWB1twpaUHYKz3Oj8HBa4qDz2z4cQ/+mqpjtfmeRXEf5zzPkcA
	 oB9NEmuZy6f7nf1GbihupQHILG1QOwoQt5dWKw9+db8LcBKcDfiKhF6s7aQOFr3efcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
	b=G+rp1x006ZiWUh0Sb4ESTYQ08pBvEiFigAcd8V83kCwRJMJpHQuNqWV6nYlUlvGHK0Bj
	 UP9PhpLBKUkYL01Aj9MLHQD7vXmU2eRJkmq8blUNKcH38hT7B5jMycq6SAbr3VxOekEEE
	 Ro11pDWNzS5/2VqpgSCJajprLtiELq7qu5exakuAS6/Emnn5GFROjvj+7VApCs9NsCj6Q
	 xSI9186AgOV/FPLhFMIQa2WuHLV2KJ7IZqDWFTDDSeqOsXouyKSdZi9gli03MKWmLVT2I
	 fWk2r+KRt8l6f1xEAkjxuVg/+DX/5ZuCXBAIdsA2xGZlrzaH7dBe3ivxzyQF59Dh+1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+AfVmpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F31C606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F31C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+AfVmpN
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so306223166b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:18:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559523; cv=none;
        d=google.com; s=arc-20260327;
        b=Bmxj6cMhM7CTjxyqSJGbKH1aXwGNdAhPikB5gZKlrFkBkSewS41IjCOQQGAJNaoZi/
         xyzKOe457+36jX3nzb/1KvgMCXvA093LI3giAVCc7m8tvPhk58QpOiIvRj7Z9nXa2ITZ
         mwEfl7H9IiZXudcj3nEz7Z9ZyIEAbYuSgLDSvugRDtE34g5okI57r9/B8TCDb0zMvPTS
         DLjUH00nkEQaLqEkpLyGM0dW7PiBaWqt61xMsJcVEHQWUZb68kMW7RgUcAhoSOkuOk86
         FXekuyqdYAQYP1R9sRQ/9OHrYFxV+TZL6mKfZ3lZevS7KbsOg5s6Rm9wB1+t94H+5PCC
         I8lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
        fh=oS5yyJpBPZPrNfKtZ520mFJuIoO6lutyRuGwlxv6QM0=;
        b=TgLC+oz4X6Ipj2uxDLtoxk3MOGPewH4zsk299pfYbxOJlN+KJxLpLlPyBa6vJeVMRG
         4BHxADen/adbn1kI4H0QieuP3GnYig42XwidEIFRqb8YVMr/zuB8oWRt5IRB4qkxcluO
         DxVswrurlvaR7O+eaMz3Gvz6BpaZUb9nyoURsNvpHqsqEXFWwmYAbzi9hMDQqOHJD9t5
         7mJ+RdHVuUjlw68zmC6xiZGzRVUlorVfUUw58tVx79ukEejNE1v2nFX6MV5dYvJoIXzO
         /Vt9AfAJavkDd3toCiFTIWHDKEpqH7bUYinClSK1jdPMT85vxJXYP7z8zFz6lj180o0o
         6xrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559522; x=1797164322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
        b=v+AfVmpN1GBicUNflhpiZS0AqWG+P3mgudrGnzM0vZWnNOl5Gw/sHCUo1VXIMeJn47
         4FEx8uVbY239lEuwpj8ipw2fiIOYPaAqRg2gjJ+oN/7m8UX9cFiMcsKiyEsWa5BlXulA
         wVLqoeLG5iYo+lRa1GCi9JxVwtIGRouShA+AlXlZnT3rMPYDrs0Jf5FpLCMP5TmcpY9X
         jhWxjKzV5+HAxgeMmYRwZ8AYXn++vnUFa5YHOB2H/OJPEp20OOaKWvRGvSXu+hUKN5cB
         Fy7Pnlwpd/1nMuBhFuZyGk9HcL5ysrCgnD85WQ277j91pv66LrvSf3hhQ38wHI9Gks/a
         IRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559522; x=1797164322;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
        b=SdZ9b9HEHERCIY3qHkMbTtsemY51MVKGq//AkYa/qplDdBgbopR/FXFn5gcv1Sx436
         BXvzqamzNcaEO6MBC/58QCSOhThqS36Wes+n3JFE84V2RxzW5Q6GpGj4mJzZMcBk9FUD
         xKo78Eja5J1cm+be2Rl2hO3Wdh3WwT0+AvvF+bGaAVuwRwjiF9noMpGpONxrbm6fvD1x
         9DuPycoMRlTrWnF3EleP+e9z9gwUjXWm/BI9urhSYcW0a6EMM1SVk188ASSpWl6ZJT2+
         9ek7mSXgf8iT9WheJGhFXeqij524feXFSIcAmzhEiR9nmtlV5edjCvkJp5paVjt7pRoJ
         XUig==
X-Forwarded-Encrypted: i=1; AL+hErFCwn5x9uUhfSH6tvZ0aFTQrNPkXJ4XL01pQiW5v0FaU1Om63g4RjEyJ3Ouwl7o16gEksuWKbul6IzDHrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zXNexLMUtL+J64rSq5CcXbgz435CJjn5W+rCFIKrpgJXNomRX
	JVU8AXmEP4AHqa0sq76n3lG4dIwZQRVhpX6Pu82BlUQ0gY3XZZRcdQ/lkP4ZT6s64T/ZG8Fxku+
	BtU1HNSl67eiik4O/fUO1Rd+pq6fXjOU=
X-Gm-Gg: AZFdTZft3ZVfvKkywE5qL3bzt+4bjSVDjPkawEifvHiUrSpmTtnirgIMhD+QjyluHUl
	nPMXw/26IvimkCC+52FjugLoZKGbjP85vPtPrBF2vgUq9stWpDIaAASnTxTWTsaZIJV+cHVUVDD
	fOPfRzaypg3QUdexCJaDOW+7fx93VVBzBa3dNLYqsdm8SnX/2AJM5BZSbNZwvvT0x6xbdzgD89c
	p7jaUCo7AajQD+axoYZ14Q1cIKOyaV0MIYxYI7sI2bj/QK02rPAGdqQAzl6QBou2xeGP+XDYO1Y
	GqwM17kfFDQ+WXvVh7XDciydFYFiaNGNkLmcWcKo+m6XarZ3GDJiPIIvx/D8zhra9UAjdEz4NYo
	cxGGoUpc1HAxtPBTepVmhtYrpBtmapbzkRCxuBw==
X-Received: by 2002:a17:907:d24:b0:c52:7560:ba91 with SMTP id
 a640c23a62f3a-c527560beddmr403755366b.44.1796559522367; Sun, 06 Dec 2026
 04:18:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sun, 6 Dec 2026 20:18:05 +0800
X-Gm-Features: Aa3M54qXPC8DYAAjg2CQb6XUw3Qwcsc7TtsIlwupZwZEhV0DNfEquJUkV5Qlwas
Message-ID: <CANypQFaT-R48PR04tTZRETT+QHN2T4rUD2vfg2Si5gb4_W2eCg@mail.gmail.com>
Subject: [Linux Kernel Bug] WARNING in alloc_eb_folio_array
To: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a warning issue in the Btrfs subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675) and btrfs/linux for-next branch (commit dd710377456a).

It is triggered by mounting a crafted Btrfs image containing directory
entries whose inodes have link count zero (requiring CAP_SYS_ADMIN to
mount), caching those dentries via lookup, and driving memory pressure
so kswapd shrinks the dentry cache.  Below is the kernel report:

current->flags & PF_MEMALLOC
WARNING: mm/page_alloc.c:4837 at __alloc_pages_slowpath+0x129f/0x12c0
mm/page_alloc.c:4837, CPU#1: kswapd0/94
Modules linked in:
CPU: 1 UID: 0 PID: 94 Comm: kswapd0 Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__alloc_pages_slowpath+0x129f/0x12c0 mm/page_alloc.c:4837
Call Trace:
 <TASK>
 __alloc_frozen_pages_noprof+0x3f8/0x450 mm/page_alloc.c:5523
 __alloc_pages_noprof+0x10/0x100 mm/page_alloc.c:5545
 alloc_pages_bulk_noprof+0x6d5/0x8f0 mm/page_alloc.c:5362
 btrfs_alloc_page_array fs/btrfs/extent_io.c:691 [inline]
 alloc_eb_folio_array+0xfc/0x410 fs/btrfs/extent_io.c:715
 btrfs_init_eb_prealloc+0x1de/0x3c0 fs/btrfs/extent_io.c:3790
 alloc_extent_buffer+0x1538/0x26f0 fs/btrfs/extent_io.c:3863
 btrfs_init_new_buffer fs/btrfs/extent-tree.c:5264 [inline]
 btrfs_alloc_tree_block+0x27c/0x1110 fs/btrfs/extent-tree.c:5377
 btrfs_force_cow_block+0x573/0x1d10 fs/btrfs/ctree.c:501
 btrfs_cow_block+0x3cf/0xa80 fs/btrfs/ctree.c:696
 btrfs_search_slot+0xd49/0x2ca0 fs/btrfs/ctree.c:-1
 btrfs_truncate_inode_items+0x44d/0x1ec0 fs/btrfs/inode-item.c:498
 btrfs_evict_inode+0x91d/0xe50 fs/btrfs/inode.c:5650
 evict+0x66b/0xb90 fs/inode.c:829
 dentry_kill+0x22e/0x9b0 fs/dcache.c:857
 shrink_kill fs/dcache.c:1317 [inline]
 shrink_dentry_list+0x209/0x310 fs/dcache.c:1334
 prune_dcache_sb+0x10e/0x180 fs/dcache.c:1416
 super_cache_scan+0x36f/0x4b0 fs/super.c:225
 do_shrink_slab+0x6e7/0x1100 mm/shrinker.c:452
 shrink_slab_memcg mm/shrinker.c:569 [inline]
 shrink_slab+0x7f4/0x1170 mm/shrinker.c:647
 shrink_one+0x2fa/0x780 mm/vmscan.c:5327
 shrink_many mm/vmscan.c:5388 [inline]
 lru_gen_shrink_node mm/vmscan.c:5466 [inline]
 shrink_node+0x57f4/0x60a0 mm/vmscan.c:6472
 kswapd_shrink_node mm/vmscan.c:7265 [inline]
 balance_pgdat mm/vmscan.c:7436 [inline]
 kswapd+0x1496/0x2eb0 mm/vmscan.c:7712
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The warning triggers in __alloc_pages_slowpath() because Btrfs allocates
folios for a B-tree metadata buffer with __GFP_NOFAIL while kswapd is
performing memory reclaim (PF_MEMALLOC set), and low free memory forces
that allocation into the page-allocator slow path.

During memory reclaim, kswapd (or a direct-reclaim task) runs with
PF_MEMALLOC set and shrinks cached dentries via shrink_dentry_list(),
dropping their inodes and entering btrfs_evict_inode().  When an evicted
inode has link count zero, btrfs_evict_inode() truncates its B-tree
items via btrfs_truncate_inode_items().

Truncating items modifies the B-tree through copy-on-write, which
creates a new metadata buffer in btrfs_init_new_buffer() and
alloc_extent_buffer().  Since commit d1b5c5671d01 ("btrfs: Prevent from
early transaction abort"), extent buffer allocation and page-cache
insertion have passed __GFP_NOFAIL without checking PF_MEMALLOC.

Because btrfs_init_new_buffer() leaves supports_nowait false,
alloc_extent_buffer() calls btrfs_init_eb_prealloc() with nowait false,
which sets __GFP_NOFAIL when calling alloc_eb_folio_array().
attach_eb_folio_to_filemap() likewise passes __GFP_NOFAIL to
filemap_add_folio().

A PF_MEMALLOC task cannot enter direct reclaim to free pages for itself,
so a __GFP_NOFAIL request under PF_MEMALLOC can loop indefinitely in
__alloc_pages_slowpath() once emergency reserves are exhausted,
triggering the page-allocator warning.

To fix this issue, we can omit __GFP_NOFAIL in btrfs_init_eb_prealloc()
and attach_eb_folio_to_filemap() when PF_MEMALLOC is set, and return
errors other than -EEXIST from filemap_add_folio() so reclaim-context
eviction fails cleanly instead of issuing __GFP_NOFAIL allocations:

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..12918ecd331f 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3646,6 +3646,7 @@ static int attach_eb_folio_to_filemap(struct
extent_buffer *eb, int i,
  struct address_space *mapping = fs_info->btree_inode->i_mapping;
  const pgoff_t index = eb->start >> PAGE_SHIFT;
  struct folio *existing_folio;
+ gfp_t gfp = GFP_NOFS;
  int ret;

  ASSERT(found_eb_ret);
@@ -3653,12 +3654,16 @@ static int attach_eb_folio_to_filemap(struct
extent_buffer *eb, int i,
  /* Caller should ensure the folio exists. */
  ASSERT(eb->folios[i]);

+ if (!(current->flags & PF_MEMALLOC))
+ gfp |= __GFP_NOFAIL;
+
 retry:
  existing_folio = NULL;
- ret = filemap_add_folio(mapping, eb->folios[i], index + i,
- GFP_NOFS | __GFP_NOFAIL);
+ ret = filemap_add_folio(mapping, eb->folios[i], index + i, gfp);
  if (!ret)
  goto finish;
+ if (ret != -EEXIST)
+ return ret;

  /* ret == -EEXIST: a folio already lives at this index. */
  existing_folio = filemap_lock_folio(mapping, index + i);
@@ -3751,9 +3756,12 @@ static int attach_eb_folio_to_filemap(struct
extent_buffer *eb, int i,
 int btrfs_init_eb_prealloc(struct btrfs_fs_info *fs_info,
    struct btrfs_eb_prealloc *pa, bool nowait)
 {
- gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
+ gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS;
  int ret;

+ if (!nowait && !(current->flags & PF_MEMALLOC))
+ gfp |= __GFP_NOFAIL;
+
  ASSERT(!pa->eb, "unexpected non-null eb: %p", pa->eb);
  ASSERT(!pa->bfs, "unexpected non-null bfs: %p", pa->bfs);
  pa->needs_prealloc = false;

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1eHY4rw7P-2EZz0WdlDfZterVglLdY2bU?usp=sharing

Best regards,
Jiaming Zhang
