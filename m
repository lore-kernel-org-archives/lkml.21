Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796558414;
	b=v4xWq88QRqrwdZWJtlhZdT3kohIPt9AX/VHyFz3D94/xdUa/v/OVJ+0L8wU+ebb0jsuS
	 WWcMkmogbI7LsveJaHvbXb8A3m608vlEbgnIVNjsBh6yrxVo17zwFpXunD8TUMm2TGV/9
	 9qJCaOcNlemHvKOjBdAR1vhBzJixtLePI7qDuzovwzvmfzrnHrHr+znGzr7aQfSLofLib
	 FROlwOoU2+JYIjteuWTILEXfUeuNdNSbIvPAIkI+nS7ixTzQ96+dZCCUUaPr4ccukNhC/
	 /gL+I0qp193o6QWDUES+uHHtdKkgQDWi0oiIDKlTh5qymW/AFAgWt0f3UueiYjZFtTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
	b=VZdadsXqTgXg3nFPMwJSsL50AFblK24mR2mPw/ggbNgsDFNMNm31u6lyf5wV8tqLXfNm
	 kKQOn/eCiWG8160BVGauZ1TqIUwrSiEvVgY/12PvSvwwK3QgTmwyQNiIKTdsTwA2ko1GL
	 DH5RT4l7OoF410kbOwPtE89HyPA3hpqHXLTQSAYOpPal+RE6CfgUVLovEvFMT8k9tXPkv
	 T4Qvh0/dF0iJiH9alnVrHg72TZJS39eSmUdq4Pwo9ggRb0PCuS2cMfwFQc4iyl8YQ5cgi
	 f8CBJ+rJEnsSGWfGLlKnI0EOPeUJlIS5HW4dreOXoWHmATqPqXYpGd59Xd4XmSfCTvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zd5sJDNs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E49606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E49606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zd5sJDNs
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5545be0390so101283966b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796558412; cv=none;
        d=google.com; s=arc-20260327;
        b=W2dwdfwD0ieYBYgbwTESp9Afq9THLPlf0NcGhQSj/iGnhusLL3PTnC+RZwNrb5pRwe
         Cca+KaOdKQfZnuRy6rX+eMRhiIWZl4YZ6scZCOmaolaM4BzYzPJmzSRMxkmrxpzzdhsr
         VTnI+sgXeqfpOiaflo91OCR/qNle2BD8oMoiFx+l4dcBVSr7YDgCFaD7nZnOvpjBGsWu
         byj5fQ8bMT1wTQ7zrz86azRW1y9XIm2YKy9fbME4VvAN2v82K2bkgeZdKkbKl91MlARm
         +nlQTiwkG8a8KixRkuCdrVBWL0QE6Kt7Nj/acfwgLajTOxkC69jhDQsm5KmasLJVxOcq
         UEwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
        fh=IM7bK5YB+mzF2RQj2wBH4BxtTa8dPUvcBdRvrW/fTOM=;
        b=F4bCBkXIpvYP1obQcSRVprMeFLfxBfenYGEybWTGHCqI0BZdm2AgGQuUKr5omH3SDu
         M/YLU5uuYnk2IUber8GRGvwMWBm4GhRYJx9OpKyw62IKVKWGn1lANNbd5Gh//5EPEhni
         xFuT8lFRCWOhWyEgjMcQDxpiKCePwSIeZD+u3SZ7WzwPJnu3qVJksQXzgql9Z47W76+S
         4BhbfZztcjlWqsQp4+iboJyz+TcrsuWp9KT+g9QyTj7TFk+6rx51YpecpDRVv4MhOsx2
         A9j5FFXhCeyGMYL47FuE5skLymZfA4+tT7uwAgtcokiuRHvidcJLRe221mLHTPT3XIb7
         krOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558412; x=1797163212; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
        b=Zd5sJDNsn5qpO2URVaSGVElOiPfcTpo0EIQGRjfKQ25qPidUyxGWvIkjcfGK7OdPTw
         p0LDwccVwfiRLIgLDRGrOhZSbJ0p1bSC4fjozot5O+APwa4NTfHBOuHdEvzqwIvUnkQp
         Qq6fnwjuTzP6ZEDkYGwmpXoGKt1QN0hW36z9hGHOfpgmY65KvXIxdfYPmEvPVpCyhDdi
         Qf+R+ShscBdQ05+9QTRW6kHickldXiAPWL6TV6Xy8pwVGORO72nM2m/2RKZMeQksW8sR
         kTjWW0u00qEVFlExYMU3wmrHD3Rim00Cd8++fat2Quuv3B4GMwzNVcheDGUuqQ/BJC0Q
         b/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558412; x=1797163212;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
        b=j0kM2kBhWlha8Qz+4rakO0B8GJfY3U3kW4TUzK65MO0b22gdemyq2ZE2G8npIhf8jL
         d7FvBGbzWonrT/PUIvtOVK3QQXSj6TcbK/RpAiE98RqwmjBR/mQ+uqgxQVfM+CjEakNL
         em2Sf36KqMsm7FS7RIN+QqOMlkSxprqEV73VPD7Jas1qckt/NfIEe90EFnPnXigHWix5
         PAHu/R7saraC8Gv8ExSOsb4qbDbnbTj+uP9cFxWvC5Xur0xp92+cthDL+/Dg0v+ZCCfZ
         FlJAKXpcrMQhd4m46JtU6//LLiUvOmTfoKy/HmFuhJ6M/8C6B52Ab4BCaWEc++abivmr
         CZrQ==
X-Gm-Message-State: APuU4Z8yTiIqM8h3wQQAjjjK2L49awd9NW/fZZzGDQxiebWg2+d5So3x
	WkqovGsnxll1ppz+fAA0X3w+rLKEIRn29mX5mmnBmMx3I4NEdYLSgQHtV4UOYMChFBwdRUEL2J7
	VAJJNdfWSatcmrPyM/dYVb1ck/4mYt6jf/fSSctrIWbp6
X-Gm-Gg: AZFdTZewfscZPsvPIf891AbxXmvNiHb8s/hITBKiYmNSVhWyLZsY1E84gJUswZS3YqL
	wz3d0ksDvX8G2wuYVZYd45ekEynrdnKcmTUI8Ab/urZMzfLTHU94ZmlShi6bZtPBuLxBn0iPMwS
	bEaR6DFsRgnKGZr2Mo1fjHIPp8L1RNFW5cKgOOLCF7PLgzoPYdVFdWJk92gjMu7jyIHBNIEPsvV
	9iHnvVbSQZpJgjcpDuTaBtUTCqx3i+9en7NnRCx8Y9GgUtL2UgYGPTFMVmlD6cn5SvdOvzJRiYY
	UMItU13yfJ9mUPsjHBTyXbj+jWr2ARfEpmyUNeczORenOe+aPP0krQRKTuXsRLMSpKZZV1IyrRn
	zXFjKfxaR97ZtewY0kGZp+M4XsveEy3xvb1jhCw==
X-Received: by 2002:a17:907:ea8:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c526220717amr522493366b.19.1796558412251; Sun, 06 Dec 2026
 04:00:12 -0800 (PST)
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
Date: Sun, 6 Dec 2026 19:59:34 +0800
X-Gm-Features: Aa3M54qb9ltrU-RPfIeBdEkErJb6wMv6esjPsJcBIakn4Zfz6UjMdOg3RZB8GTI
Message-ID: <CANypQFYTi2tsHRJX2i=KMvSXy29ow5v9xj90cB3a5B-Jd5bygg@mail.gmail.com>
Subject: [Linux Kernel Bug] KASAN: slab-use-after-free Read in gfs2_release_folio
To: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a slab-use-after-free issue in the GFS2
subsystem, reproducible on the latest version of Linux (v7.4-rc5,
commit fe6ff8d5d675) and linux-gfs2 for-next branch (commit
02b63d3f6c2d).

It is triggered by mounting a crafted GFS2 image whose journal index
contains a valid journal followed by a corrupt journal (requiring
CAP_SYS_ADMIN to mount), causing mount to fail, and then triggering
memory reclaim.  Below is the kernel report:

gfs2: fsid=syz:syz.0: can't read journal index: -5
==================================================================
BUG: KASAN: slab-use-after-free in __raw_spin_lock
include/linux/spinlock_api_smp.h:190 [inline]
BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2e/0x40
kernel/locking/spinlock.c:173
Read of size 1 at addr ffff888011dc8c60 by task repro.out/9418

CPU: 0 UID: 0 PID: 9418 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x10e/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x153/0x7e0 mm/kasan/report.c:482
 kasan_report+0x147/0x180 mm/kasan/report.c:595
 __kasan_check_byte+0x2a/0x40 mm/kasan/common.c:588
 kasan_check_byte include/linux/kasan.h:406 [inline]
 lock_acquire+0x7d/0x350 kernel/locking/lockdep.c:5916
 __raw_spin_lock include/linux/spinlock_api_smp.h:190 [inline]
 _raw_spin_lock+0x2e/0x40 kernel/locking/spinlock.c:173
 spin_lock include/linux/spinlock.h:347 [inline]
 gfs2_release_folio+0x10c/0x570 fs/gfs2/aops.c:671
 shrink_folio_list+0x21a4/0x4bb0 mm/vmscan.c:1570
 shrink_inactive_list mm/vmscan.c:2148 [inline]
 shrink_list mm/vmscan.c:2344 [inline]
 shrink_lruvec mm/vmscan.c:6243 [inline]
 shrink_node_memcgs mm/vmscan.c:6445 [inline]
 shrink_node+0x1da4/0x60a0 mm/vmscan.c:6489
 __node_reclaim+0x2e2/0x9f0 mm/vmscan.c:8019
 user_proactive_reclaim+0x66f/0x870 mm/vmscan.c:8209
 reclaim_store+0x69/0xb0 mm/vmscan.c:8275
 kernfs_fop_write_iter+0x3af/0x540 fs/kernfs/file.c:345
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x5d2/0xb40 fs/read_write.c:667
 ksys_write+0x149/0x250 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Allocated by task 9418:
 init_sbd fs/gfs2/ops_fstype.c:79 [inline]
 gfs2_fill_super+0x131/0x2790 fs/gfs2/ops_fstype.c:1121
 get_tree_bdev_flags+0x411/0x4d0 fs/super.c:1821
 gfs2_get_tree+0x51/0x1e0 fs/gfs2/ops_fstype.c:1331

Freed by task 9418:
 kfree+0x1c9/0x660 mm/slub.c:6930
 free_sbd fs/gfs2/ops_fstype.c:72 [inline]
 gfs2_fill_super+0x1579/0x2790 fs/gfs2/ops_fstype.c:1315
 get_tree_bdev_flags+0x411/0x4d0 fs/super.c:1821
 gfs2_get_tree+0x51/0x1e0 fs/gfs2/ops_fstype.c:1331

The buggy address belongs to the object at ffff888011dc8000
 which belongs to the cache kmalloc-8k of size 8192
The buggy address is located 3168 bytes inside of
 freed 8192-byte region [ffff888011dc8000, ffff888011dca000)
==================================================================

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The slab-use-after-free occurs in gfs2_release_folio() when memory
reclaim evicts a cached GFS2 metadata folio whose owning superblock
structure (struct gfs2_sbd) was already freed during a failed mount.
gfs2_release_folio() retrieves that freed superblock pointer from the
folio's glock address space and attempts to lock its log spinlock.

GFS2 caches inode metadata blocks in a per-glock address space that
stores a raw, uncounted pointer back to the filesystem's gfs2_sbd
structure.  Because that pointer carries no reference count, every
glock address space and its cached folios must be torn down before
free_sbd() frees the superblock structure.

During mount, init_journal() calls gfs2_jindex_hold() to scan the
journal index and load each journal inode onto the journal list.  If an
earlier journal succeeds and caches a metadata folio while a later one
fails on a corrupt block, gfs2_jindex_hold() returns an error with the
earlier journal still queued.

init_journal() then jumps to the fail label instead of fail_jindex,
bypassing gfs2_jindex_free().  As a result, the mount error path in
gfs2_fill_super() frees gfs2_sbd while the leaked journal inode, its
glock address space, and its cached metadata folio remain on the page
reclaim LRU.

When memory reclaim later evicts that leaked folio, gfs2_release_folio()
dereferences the dangling superblock pointer to acquire the log
spinlock, causing a slab-use-after-free read and potential memory
corruption.

To fix this issue, we can jump to fail_jindex on gfs2_jindex_hold()
error in init_journal() and remove the unused fail label, so
gfs2_jindex_free() releases any already-loaded journal descriptors and
their glock address spaces before free_sbd() runs:

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..cb1b8ab65bb8 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -713,7 +713,7 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
  error = gfs2_jindex_hold(sdp, &ji_gh);
  if (error) {
  fs_err(sdp, "can't read journal index: %d\n", error);
- goto fail;
+ goto fail_jindex;
  }

  error = -EUSERS;
@@ -826,7 +826,6 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
  gfs2_jindex_free(sdp);
  if (gfs2_holder_initialized(&ji_gh))
  gfs2_glock_dq_uninit(&ji_gh);
-fail:
  iput(sdp->sd_jindex);
  return error;
 }

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1byykXG3V0npbHD9K5g8SriVDDF0N0rQ1?usp=sharing

Best regards,
Jiaming Zhang
