Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660874;
	b=3mAtghBfg8wlOovnFayrpiGfNzZKA6vwPWbDYiPTLZ7xZYp+wNM63tj7FgJUx0eTgssl
	 2xRe/W6s7+IVI5h38frsvup+LzYUPmUcQ0U40HuyiOcaYYuNOoI/o+78SVPFTkEYe4XAH
	 Xe2TjnDhD/oCwhgSytqes3SzflWanFLUEYfu1qvcrdF9IVwFSRL/PH2P1VgpLcPW7jTyz
	 92D9t68csnCdTCMef8RjeBO5no6+FxUSHsJGhRyo7a9QJp/EE5E2cq2CkddHoq8KE4+te
	 x1O4+z38OPva1qpX6l4fAywKS5o3TuPttpecE8aLpQDHeyMYy83XXOmThTnW3hKnLpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hygfcK8KYQ+7lZy4/xERjK9clXe0vHyjcM5DoAa2fSA=;
	b=ekoCtca/vOjvWSkZ/nVu3CjchTTPtvoja/kfiHVkGCTdmNHEva4i7wRUvcIkIrT/IkIi
	 5EnpBCGAzwENJZb2FtLRMsMorro6t1gVSBrziVUgm9D1+slDvn+38FXMv9Oc9SR6RtAbo
	 CHDV23vuRd4oCU9DvtulM/R3G89/sDtzhaRy+8ZgkhGipi9diw9b+1TAq/40yu6STdDI0
	 AnJxkXpRFUYGtiaM8cYEQ3cQsVFAADFg6ZXlBWk0UFxa/xZwQUWbAj4CMt4tHrqGWRnhN
	 aKEdhY5nyR6RVFsVlpptwSr1QxNTYAEXfwqsD457dBhaoJL6pYa9QBWL8x/V+3gGcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnHsax7R;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20774606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20774606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnHsax7R
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f596e11047so318405ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797660873; x=1798265673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hygfcK8KYQ+7lZy4/xERjK9clXe0vHyjcM5DoAa2fSA=;
        b=rnHsax7RuDYFkGiBIy+VqvcLW1me+CYec59L8u0qpngM6EdVSNWRvp5EwLWOZavZio
         +OHAMuUOOL33Obm7wxeIBc4a+kGoSDOjOF4z8RXrGwxEEQCcgOEiE/ggr0pvodlr7pil
         fE9cPWKN+ffypbeT+UOOcTlQ8jziWNSdaWZaj/7Qxka3xM3T529/BMpI8lMdZsV2YMTs
         KgXCxn7U56tGCgAb7Arzml824ssRUG8XQJNyhPhKYMRCIzuaG+8KGXLSZc6ONzgB2uCU
         s+aKAbxYDovbdEBRZ5KnqmKJZDO5yPC6okjXg7e3P3WUcS+lnmELsGCQ7SXP5SztpIUf
         h3Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660873; x=1798265673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hygfcK8KYQ+7lZy4/xERjK9clXe0vHyjcM5DoAa2fSA=;
        b=JGQOAUZ0LKxBMftHSbXuUYm47q//BbZJ9aVqHMzO27BkfqyHzvK8JnxA3mtCteLrm1
         /8BJnM99q7E7FN06OtJHDMEwrAJ5qsQhUfpNe8Uwetyl4byDS6Kqw/cMtLYePnT9WDzW
         y+e8zwafPdSdCrroNwnFLxskVOhgRnyH1B4xWm3T54LKDZPrXYTV9X1IVmcgfEpZ2GaF
         sS/X3vejH31rXD/0tLHh+T7G/xqHhyse8jdLSq82aVS/6ATxDI/E0+56ld+hdK8nBYWg
         WMQxaK0B2K6Zinz2JYnW4fxGAhrM3GRb86qAKYbMTpgr55CptfR8q4Lp0i4Iy3mlOrCd
         4TGQ==
X-Forwarded-Encrypted: i=1; AL+hErHryHcaQJmcYigcINbIBUcstFUbOy3+EaY25B2DVkuLNK8txXxc+AmC2gAFj5fCb7tCdFe8v6qOVBJ3Ut0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZsE6PHj5rbnvJomQKgltiiumrW8zRoyXoc2m3QIj6+si78rPL
	0wO3v1ZKHCZLNj+SIFmryc/nV+DRMX1OpFbNVyIrovGyEHdMtfxg6M24
X-Gm-Gg: AZFdTZcPjc+IvT6WTQyRNV4xbceDnkyvexnVSQpzrGQhizCt6vydn+lIQ3TYSrXT7k1
	wb3begdwgwnLWgO/34DkL2f+Ez4woGsELN5tUf8glcIc3rLzJWZiUMXFsp/yww82KRJgHTwtIAP
	Sry5wkWE4eoUdM7fdUZ2M+lxRcTe2Rc5aySciLSlMOjV24By9sFmU7UdqdhbdWk8Yv4HW2FvklX
	/ccUeaqlMDAOje7KfELJYBhO7+mlPITyz4fKA7T7SLXZRtbDAH53Q9lKMA2jebMf+KPyNtpErrE
	bVN04rg/FJfWT20tpQpg2SC5tKuQHbl+qEy0LU3u9sM70cN8eQlm1+Yrfd03Y8eRjg8uBhmczyQ
	As6vu4UIQ0bMgsBoiKTAjSbU9IwMjdAqz+sn8wpeXPlNIVEWb5AJsLd8snZBysxUtwhRIPL4jh/
	Cg0zvIif7usF0l55fE7rTfUTPKyYnpC89L6GuWOU3KAEPHSEF/ipIFkDemlRZB+sqUxhhRFznaD
	5CROAC+Xl91QaPEczSsyRSKffy7FHUvgho2B8htom2X7f5hfNjEG2+b4VBnKKFV14ff6DMPw38K
	01+y9CVpQH13zHwHL2XeiBL8BZeyxKuQdcAvKWXXe7J1MqAAiunPtbEZ6W7mjXqrhsXlW6kCmj2
	Red7JqbgJMuBtRnCv6ho5oF0BZgmlHoJ2HeU/VrLXGHs6nKe+No4edXExllw=
X-Received: by 2002:a17:903:98f:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f590d44603mr5484175ad.16.1797660872929;
        Fri, 18 Dec 2026 22:14:32 -0800 (PST)
Received: from r2fuzz.b903.lab ([75.127.12.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm482207b3a.7.2026.12.18.22.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:14:32 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: JBD2 credit exhaustion in ocfs2_add_refcount_flag() aborts journal on copy_file_range()
Date: Sat, 19 Dec 2026 14:14:26 +0800
Message-Id: <20261219061426.3847801-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi Mark, Joel, Joseph, Heming, Andrew, and ocfs2 developers,

We found a reproducible JBD2 transaction credit under-allocation in
ocfs2_add_refcount_flag() (fs/ocfs2/refcounttree.c:3706-3781). On a
clean mkfs.ocfs2 volume with refcount enabled and zero fault injection
or on-disk corruption, splitting an extent via copy_file_range() /
FICLONERANGE when the data extent tree needs to grow triggers
WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), fails with
errcode -28 (-ENOSPC), aborts the journal, and forces the filesystem
read-only.

Root Cause Analysis (Mainline 7.4.0-rc6-g07aa4b02beee)
------------------------------------------------------

In ocfs2_add_refcount_flag() (fs/ocfs2/refcounttree.c:3716-3756):

    int credits = 1, ref_blocks = 0;
    ...
    /* We need to be able to handle at least an extent tree split. */
    ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);

    ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
                                           ref_ci, ref_root_bh,
                                           p_cluster, num_clusters,
                                           &ref_blocks, &credits);
    ...
    handle = ocfs2_start_trans(osb, credits);
    ...
    ret = ocfs2_mark_extent_refcounted(inode, data_et, handle,
                                       cpos, num_clusters, p_cluster,
                                       meta_ac, dealloc);

Line 3721 properly reserves metadata blocks via
ocfs2_extend_meta_needed(data_et->et_root_el) in case
ocfs2_mark_extent_refcounted() splits an extent and grows `data_et`.
However, unlike ocfs2_lock_refcount_allocators() (line 2914),
ocfs2_add_refcount_flag() never adds
ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el) to `credits`.

It starts a transaction with only 3 credits (`credits = 1` plus 2 credits
from ocfs2_calc_refcount_meta_credits() for a newly attached refcount
tree). In a fresh JBD2 transaction where `jh->b_modified` is 0 on the
metadata buffers, once splitting `data_et` reaches a full extent list
(l_next_free_rec == l_count) and enters ocfs2_grow_tree()
(ocfs2_shift_tree_depth() at l_tree_depth == 0 or ocfs2_add_branch() at
l_tree_depth >= 1), claiming a metadata block and dirtying the new extent
block plus the modified tree blocks consumes >= 4 credits, triggering
jbd2_journal_dirty_metadata() WARNING and aborting the journal.

Reproduction (Mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
----------------------------------------------------------

1. Format a clean 32M volume with blocksize 1024 and refcount enabled:
   mkfs.ocfs2 -F -b 1024 -C 4K -N 1 -J size=4M -M local \
     --fs-features=local,refcount,xattr img.raw
   mount -o heartbeat=none /dev/loop0 /mnt
2. Create `src` with 51 non-adjacent extents (= ocfs2_extent_recs_per_inode(1024)
   at l_tree_depth == 0): 8192 bytes at offset 0 (rec[0], 2 clusters) plus
   50 non-contiguous 4096-byte writes at offsets (2*i + 1) * 4096, i = 1..50;
   fsync(src).
3. Clone rec[1] (offset 3*4096, 4096 bytes) into `dst` at offset 0 via
   copy_file_range() to attach a shared refcount tree without splitting an
   extent.
4. Call syncfs(src) to commit the running JBD2 transaction so `b_modified`
   resets on metadata buffers.
5. Call copy_file_range(src, 0, dst, 4096, 4096, 0) to split rec[0].
   `copy_file_range()` fails with -30 (EROFS) and logs:

[   12.238587] ------------[ cut here ]------------
[   12.238591] WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata+0xa4e/0xe80, CPU#0: repro_case33/344
[   12.245182] Modules linked in:
[   12.246540] CPU: 0 UID: 0 PID: 344 Comm: repro_case33 Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.253670] RIP: 0010:jbd2_journal_dirty_metadata (fs/jbd2/transaction.c:1598 (discriminator 1))
[   12.289247]  <TASK>
[   12.290245]  ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
[   12.297775]  ocfs2_grow_tree (fs/ocfs2/alloc.c:1476 fs/ocfs2/alloc.c:1608)
[   12.300704]  ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
[   12.330256]  ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
[   12.342631]  ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
[   12.350740]  ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:2410 fs/ocfs2/refcounttree.c:3753)
[   12.358840]  ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
[   12.371621]  ocfs2_reflink_remap_blocks (fs/ocfs2/refcounttree.c:4740)
[   12.379893]  ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
[   12.385910]  vfs_copy_file_range (fs/read_write.c:1581)
[   12.391168]  __do_sys_copy_file_range (fs/read_write.c:1664)
[   12.400676]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.402285]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.430767]  </TASK>
[   12.431739] ---[ end trace 0000000000000000 ]---
[   12.433683] (repro_case33,344,0):ocfs2_journal_dirty:852 ERROR: jbd2_journal_dirty_metadata failed: handle type 0 started at line 0, credits 3/0 errcode -28. Aborting transaction and journal.
[   12.433691] Aborting journal on device loop0-19.
[   12.433871] (repro_case33,344,0):__ocfs2_journal_access:738 ERROR: Error -30 getting 1 access to buffer!
...
[   12.434110] OCFS2: File system is now read-only.

(Also observed in linux-next fuzzing hitting ocfs2_add_branch() via
ocfs2_grow_tree() with the exact same `credits 3/0 errcode -28` failure.)

Fix Discussion
--------------

Initialize `credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el)`
in ocfs2_add_refcount_flag() instead of `credits = 1` (since
ocfs2_calc_extend_credits() already accounts for the root_el / dinode
update as well as suballocator and extent-block updates), or use
ocfs2_lock_refcount_allocators(..., &meta_ac, NULL, &credits) with
`credits = 0` as ocfs2_add_refcounted_extent() (line 3932) does.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
