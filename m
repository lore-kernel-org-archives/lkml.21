Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536731;
	b=GDEcQJyqVfI9+3S8OnXQ+XDqXYkULMy51+1X6pd4hqkPtn1/l2fnOx3nKIhEY83xTHnE
	 FC0u59E56PZI6q79wHnTTjnwcvBADslBmyYmyhuGbPdtANckcAKDYpxt12AB3Wc8jtWu/
	 XgzNsfpDQKqWGYNiOj1dhN/uCqhVM1n89tKm9CtLVZDdGGT+kpifz4zKzVdkwL+j0M/xk
	 bAmPgp9/xYDkuWpl3T2TAlYo7dMGcyeYuM9q0sJN7CHS+A9dL1KdFqedpj2Wqf/mhTRo8
	 2bid1+sMJavG0H10zY2ymF+ioKn/o1xFxBgrRXWY3+py5ROqj98Te2wzhSZUytTNlQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=imayUBhZgzu//qdc7QNxcjenjn+QLp/mmNZVAsNl8ow=;
	b=HI9x3Bghbb5aOtjMUHq05bB6cq07ZUt/6jEexcM/p2A+9NxOQoTtUcklTQ3lV/WuzP0f
	 kVM0rcjS9sh245RuBNkScGF83E4vLpPVtp5rQK3tWoFDQpQvltaNKEakj7ntwPtT7DKUs
	 CvIoR96g1QgZx/4QMuPFIGWwvqVmz587hJvSNjYfJL3xzzJy9FwY73Im962TwMaKZTowe
	 boMchYj6i5wo4vsp0uKXf1N6Cyqj7XhUuCYzQ69a+kDL0fs+pJ1PTn7RoruAazVC3AAIj
	 hFSFfJjiQFqjOCx9/sS3wAAWkPmnvtMvUnxxSt7U1sBxV12HkLXzfopWAPxgjdtmt1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J73cBrFp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB879606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB879606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J73cBrFp
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5272b99fabso117373266b.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796536729; cv=none;
        d=google.com; s=arc-20260327;
        b=PWTZ3LgqTpntC15sh7kZEqcJa71/pMg5BDNjUsIT4jWn5q5ikU/slS2BkXA0hiiPPk
         BmNlU2VfCKJnjUe1s4euqOg/6Tob2iM3BIeavsqdgoUtlPHv55BQtepyI9lNPXBwhCg+
         SiKngzFq6udrZKJ5Cp8ExfCAB3TJVzoaRo43hCKpCPLDZzRNgz9Vlbvlc1ZRGsQoRQ2M
         /U6kPHZxeJrAw6u3/3LgMj5HHswZMfSQ6yXCLYJaVkFAf2HpPqqOq5Gbyj6KC/wyKy8q
         eCq+5IEo71slVpP96r/PCTeGPBFq4n4eh1EK+b7c0kIiSHJZS3cJvf3nKVcg5f6mlKqU
         MuxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=imayUBhZgzu//qdc7QNxcjenjn+QLp/mmNZVAsNl8ow=;
        fh=7WPP35ipz2gNs8FSw0cgYZh6dnyFgDsypioFYjSpRRw=;
        b=GjoA8niHaoEYCOB0WFUUG5Q0OyemjX2Jdt/QpiOUZLAOmuMJNG1u2VVKsxXxXIfg4d
         1cAk60ljbhi0dG5uiWIGPqENHmqGMesScTM0CbyLTitmWM9Tw2Ta50M2ZzgY2PqqaNoR
         yD9kxfJdEaO9zzojg90RkdUSYQ8pR9L6cMYMzbaCEwcc0xO7DTFQtJDPVx/r9ojuWOUt
         OJCIyUFVHPqlo5sPg8Wagg2xyaqLqx+XAMEU42M6DTV4U+VS1ID0vN0w2QHZ80VTqMeZ
         KuICyx3Mi6kRiCqdha679o8QV6/u/uIHQcokP+H+ua9fAPUJDVnquGPQpFFLtkctrsgU
         8ZXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536729; x=1797141529; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=imayUBhZgzu//qdc7QNxcjenjn+QLp/mmNZVAsNl8ow=;
        b=J73cBrFpo7GpQlH6cEfiwHKzjP4wMWo7OWPACOstkH0+y0oH3mW0FYn30Baj6p6zSG
         tEBWzEX7+SC1UPcH5qzYhVENicA1328WL9OTaAFlzdBRs0to4hwfztSsNGc9a+YJJSZs
         1n11FPn8znZHz35oEF1QN9EGm8BJE4qBCovVG0PICk+9l0JuRUhxJyddLUjuciZevwXC
         1s12yixNCGmBr3C2LpDlN1vikYAUT2oZEGnhh/d4V2JvqrUTkNJedplSoTuETtU2pfki
         IsyrND3E5+nGG+QDAmVbZ7rQFINF32kUjXWw8GQ1c7anCdSybunUVnnDkW3nnzfz0LKT
         cikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536729; x=1797141529;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=imayUBhZgzu//qdc7QNxcjenjn+QLp/mmNZVAsNl8ow=;
        b=v452cY9zgwlPNpgNvC03makznv0YkW1i4SjN0fbzAveYC+qjx/McDBCnzjFvvJRntj
         d3UB15Qh7nQnIVEhQ9EMLsLYbS6/YpLAq5C1D4RvMzdWQ4FMzh7pNS3qxb0YcoNO/Yh0
         uWA1cskoef4WUwdX0ltNoyW9HdsVac2C8Dhvgo/h9hxIq8AJr9NN+4lPR8IVb6X7RRhA
         PyGhMen4CTht1Nt/O4XoeGztbX39Z2A/8oVxdpbtIO13i/hJMGFVGLJYaaBTrJq1QUpW
         zr2CpABdtx8F+OcuqePAeOrujdt9jpXhGCzuLdEG+kVY8kiF8nQM8vvIfT1mt+SFFFT0
         XkKw==
X-Forwarded-Encrypted: i=1; AL+hErGC/PjFGXatdlTkO4Pm0n5/L416562cUWCPszty+rOGLUwcH7TPqYkzp756jRmjd5T5EHT3h/IjjxwAmDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z++RrxozkpBWWblBh4i8VdaCxSHUQkyR+A+eGwRxtUE6Zp8R8Wv
	9CFoYQ8/Zh/yldOrVKSYRKEpIIqlHqYbsjRAhIx6K/M1nG8Gy8WuG6HE2UQ7ADDd0CrMFZXSrzw
	5FAnjwmAIRr6JL85xqDAB9s7/ttM4H2E=
X-Gm-Gg: AZFdTZcY2/hG9MNDLacQ0F1xsZwes1focMOoC6QSCEVgEA/4MWdlqSyXrE2XPxK3cuN
	huGxTHC3epkdITenk9HReRIqzycwG5titYmP1gW+YhJRoR+BicMIrRhDe8ZUqLNiZQlVh/UTyPU
	/xYv0fWBVYyXVnkKc+Sl0kRyHNB6TGMXwtcw6W90G1o5dgNIXjyhR3j4Qgntc8mrnHN24Z6ajLd
	2OY4SLvuSsvI+eLQdG+puPRpUxw6edfHlxCF3qqrVqKYgQmMTWq1QpUEGxWoEL7WD6zzYGWc/Oj
	hWGFLp6abyKq35T/69no+xwUzOYnbvRsF1033Bm5yc74QPBfLztxYd6bdeY874mT6PbaCoEjADk
	lpJl7sl/B0XH89QQHQrA2Qf1JyOAp7S5TClXxeB3BTBJhwXRJXMaznIZ69n4=
X-Received: by 2002:a17:907:7b96:b0:c52:56c8:5245 with SMTP id
 a640c23a62f3a-c52624ab119mr412957966b.34.1796536728951; Sat, 05 Dec 2026
 21:58:48 -0800 (PST)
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
Date: Sun, 6 Dec 2026 13:58:12 +0800
X-Gm-Features: Aa3M54rtEcUGJWMECsxkOmwZ6w9Bhd8Q4RHK7kLj1ODDv2jL-krqub4matqftoQ
Message-ID: <CANypQFYW2+Bph9unThdrYXsfHBF_-pQZjB4ry+_mNS8GGAX7Og@mail.gmail.com>
Subject: [Linux Kernel Bug] possible deadlock in evict_refill_and_join
To: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a circular locking dependency (possible
deadlock) issue in the Btrfs subsystem, reproducible on the latest
version of Linux (v7.4-rc5, commit fe6ff8d5d675).

It is triggered by mounting a crafted Btrfs image via /dev/root,
calling fsync() on a file, updating the mounted device path via the
BTRFS_IOC_SCAN_DEV ioctl (requiring CAP_SYS_ADMIN to mount and scan),
and reclaiming the dentry cache.  Below is the kernel report:

======================================================
WARNING: possible circular locking dependency detected
7.4.0-rc5 #62 Not tainted
------------------------------------------------------
repro.out/9435 is trying to acquire lock:
ffff88804d35a668 (sb_internal#2){.+.+}-{0:0}, at:
evict_refill_and_join+0x12f/0x340 fs/btrfs/inode.c:5559

but task is already holding lock:
ffffffff8e894d20 (fs_reclaim){+.+.}-{0:0}, at:
__node_reclaim+0x22f/0x9f0 mm/vmscan.c:8011

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #5 (fs_reclaim){+.+.}-{0:0}:
       lock_acquire+0x116/0x350 kernel/locking/lockdep.c:5942
       __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
       fs_reclaim_acquire+0x72/0x100 mm/page_alloc.c:4402
       might_alloc include/linux/sched/mm.h:316 [inline]
       prepare_alloc_pages+0x152/0x610 mm/page_alloc.c:5165
       __alloc_frozen_pages_noprof+0x17a/0x450 mm/page_alloc.c:5490
       alloc_pages_mpol+0x241/0x4a0 mm/mempolicy.c:2520
       alloc_frozen_pages_noprof mm/mempolicy.c:2591 [inline]
       alloc_pages_noprof+0xb2/0x2b0 mm/mempolicy.c:2611
       get_free_pages_noprof+0xf/0x80 mm/page_alloc.c:5581
       add_ptr_to_bulk_krc_lock mm/slab_common.c:1946 [inline]
       kvfree_call_rcu+0x1e0/0x410 mm/slab_common.c:2058
       device_list_add+0x1c79/0x22d0 fs/btrfs/volumes.c:985
       btrfs_scan_one_device+0x3ef/0x690 fs/btrfs/volumes.c:1521
       btrfs_control_ioctl+0x22a/0x370 fs/btrfs/super.c:2265
       vfs_ioctl fs/ioctl.c:52 [inline]
       __do_sys_ioctl fs/ioctl.c:598 [inline]
       __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (&fs_devs->device_list_mutex){+.+.}-{4:4}:
       lock_acquire+0x116/0x350 kernel/locking/lockdep.c:5942
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x183/0x1680 kernel/locking/mutex.c:821
       write_all_supers+0x1309/0x4ac0 fs/btrfs/disk-io.c:4211
       btrfs_sync_log+0x1cdd/0x2780 fs/btrfs/tree-log.c:3552
       btrfs_sync_file+0xcd8/0x1240 fs/btrfs/file.c:1733
       vfs_fsync_range fs/sync.c:186 [inline]
       vfs_fsync fs/sync.c:200 [inline]
       do_fsync fs/sync.c:211 [inline]
       __do_sys_fsync fs/sync.c:216 [inline]
       __se_sys_fsync fs/sync.c:214 [inline]
       __x64_sys_fsync+0x12a/0x180 fs/sync.c:214
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&fs_info->tree_log_mutex){+.+.}-{4:4}:
       lock_acquire+0x116/0x350 kernel/locking/lockdep.c:5942
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x183/0x1680 kernel/locking/mutex.c:821
       btrfs_sync_log+0x1c18/0x2780 fs/btrfs/tree-log.c:3532
       btrfs_sync_file+0xcd8/0x1240 fs/btrfs/file.c:1733
       vfs_fsync_range fs/sync.c:186 [inline]
       vfs_fsync fs/sync.c:200 [inline]
       do_fsync fs/sync.c:211 [inline]
       __do_sys_fsync fs/sync.c:216 [inline]
       __se_sys_fsync fs/sync.c:214 [inline]
       __x64_sys_fsync+0x12a/0x180 fs/sync.c:214
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (btrfs_trans_num_extwriters){++++}-{0:0}:
       lock_acquire+0x116/0x350 kernel/locking/lockdep.c:5942
       join_transaction+0x187/0x1020 fs/btrfs/transaction.c:346
       start_transaction+0x704/0x1880 fs/btrfs/transaction.c:753
       btrfs_create_common+0x146/0x2f0 fs/btrfs/inode.c:6956
       lookup_open+0xec4/0x1760 fs/namei.c:4575
       open_last_lookups fs/namei.c:4774 [inline]
       path_openat+0x6cd/0x1f80 fs/namei.c:5013
       do_file_open+0x203/0x440 fs/namei.c:5045
       do_sys_openat2+0x107/0x1e0 fs/open.c:1443
       do_sys_open fs/open.c:1449 [inline]
       __do_sys_openat fs/open.c:1465 [inline]
       __se_sys_openat fs/open.c:1460 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1460
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (btrfs_trans_num_writers){++++}-{0:0}:
       lock_acquire+0x116/0x350 kernel/locking/lockdep.c:5942
       join_transaction+0x165/0x1020 fs/btrfs/transaction.c:345
       start_transaction+0x704/0x1880 fs/btrfs/transaction.c:753
       btrfs_create_common+0x146/0x2f0 fs/btrfs/inode.c:6956
       lookup_open+0xec4/0x1760 fs/namei.c:4575
       open_last_lookups fs/namei.c:4774 [inline]
       path_openat+0x6cd/0x1f80 fs/namei.c:5013
       do_file_open+0x203/0x440 fs/namei.c:5045
       do_sys_openat2+0x107/0x1e0 fs/open.c:1443
       do_sys_open fs/open.c:1449 [inline]
       __do_sys_openat fs/open.c:1465 [inline]
       __se_sys_openat fs/open.c:1460 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1460
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (sb_internal#2){.+.+}-{0:0}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain+0xa41/0x2560 kernel/locking/lockdep.c:3952
       __lock_acquire+0xbe0/0xf10 kernel/locking/lockdep.c:5288
       lock_acquire+0x116/0x350 kernel/locking/lockdep.c:5942
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read_freezable include/linux/percpu-rwsem.h:83 [inline]
       __sb_start_write include/linux/fs/super.h:19 [inline]
       sb_start_intwrite include/linux/fs/super.h:177 [inline]
       start_transaction+0x5aa/0x1880 fs/btrfs/transaction.c:747
       evict_refill_and_join+0x12f/0x340 fs/btrfs/inode.c:5559
       btrfs_evict_inode+0x8c0/0xe50 fs/btrfs/inode.c:5644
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

other info that might help us debug this:

Chain exists of:
  sb_internal#2 --> &fs_devs->device_list_mutex --> fs_reclaim

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(fs_reclaim);
                               lock(&fs_devs->device_list_mutex);
                               lock(fs_reclaim);
  rlock(sb_internal#2);

 *** DEADLOCK ***

locks held by repro.out/9435: 5, on CPU#0:
 #0: ffff88801bb40478 (sb_writers#5){.+.+}-{0:0}, at: file_start_write
include/linux/fs.h:2765 [inline]
 #0: ffff88801bb40478 (sb_writers#5){.+.+}-{0:0}, at:
vfs_write+0x220/0xb40 fs/read_write.c:663
 #1: ffff88801eca0880 (&of->mutex#2){+.+.}-{4:4}, at:
kernfs_fop_write_iter+0x1de/0x540 fs/kernfs/file.c:336
 #2: ffff888040ea0f08 (kn->active#72){.+.+}-{0:0}, at:
kernfs_get_active_of fs/kernfs/file.c:73 [inline]
 #2: ffff888040ea0f08 (kn->active#72){.+.+}-{0:0}, at:
kernfs_fop_write_iter+0x231/0x540 fs/kernfs/file.c:337
 #3: ffffffff8e894d20 (fs_reclaim){+.+.}-{0:0}, at:
__node_reclaim+0x22f/0x9f0 mm/vmscan.c:8011
 #4: ffff88804d35a100 (&type->s_umount_key#55){++++}-{4:4}, at:
super_trylock_shared fs/super.c:642 [inline]
 #4: ffff88804d35a100 (&type->s_umount_key#55){++++}-{4:4}, at:
super_cache_scan+0x94/0x4b0 fs/super.c:200

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The lockdep warning triggers when memory reclaim (fs_reclaim) shrinks
Btrfs's dentry cache and evicts an unlinked inode.  To remove the
inode's on-disk items, evict_refill_and_join() joins a Btrfs
transaction and acquires the superblock freeze-protection lock
(sb_internal), which lockdep has already seen ordered before fs_reclaim.

The valid lock order is fs_reclaim -> sb_internal -> device_list_mutex,
fixed by two normal filesystem paths.  Memory reclaim must be able to
evict unlinked inodes (fs_reclaim -> sb_internal), and an active
transaction holding sb_internal calls write_all_supers(), which takes
device_list_mutex to walk the volume's devices and write superblocks.

Consequently, code holding device_list_mutex must not make allocations
that can enter filesystem reclaim (GFP_KERNEL).  However, since commit
e8d58aef119a ("btrfs: open code RCU for device name"), device_list_add()
calls kfree_rcu_mightsleep() to free a replaced device name string while
device_list_mutex is still held, right after using GFP_NOFS for kstrdup().

Unlike two-argument kfree_rcu(), headless kfree_rcu_mightsleep() lets
kvfree_call_rcu() allocate a tracking page.  When the slab sheaf fast
path cannot accept the pointer (e.g., a KFENCE or remote-NUMA object)
and the per-CPU bulk-page cache is empty, kvfree_call_rcu() calls
__get_free_page(GFP_KERNEL | ...), entering fs_reclaim under the mutex.

This creates a real AB-BA deadlock cycle: a device scan holding
device_list_mutex can enter direct reclaim in kfree_rcu_mightsleep()
and wait during inode eviction for a committing transaction or freeze,
whereas that transaction or fsync() blocks in write_all_supers()
waiting for device_list_mutex, triggering the lockdep report.

To fix this issue, we can defer kfree_rcu_mightsleep(old_name) in
device_list_add() until after releasing fs_devices->device_list_mutex,
since old_name is already detached from device->name and freeing it
does not require holding the mutex:

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index d297acfcf2fa..a78001fdf273 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -791,6 +791,7 @@ static noinline struct btrfs_device
*device_list_add(const char *path,
  struct btrfs_device *device;
  struct btrfs_fs_devices *fs_devices = NULL;
  const char *name;
+ const char *old_name = NULL;
  u64 found_transid = btrfs_super_generation(disk_super);
  u64 devid = btrfs_stack_device_id(&disk_super->dev_item);
  dev_t path_devt;
@@ -899,8 +900,6 @@ static noinline struct btrfs_device
*device_list_add(const char *path,

  } else if (!device->name || device->devt != path_devt ||
    should_rename_device(device)) {
- const char *old_name;
-
  /*
  * When FS is already mounted.
  * 1. If you are here and if the device->name is NULL that
@@ -982,7 +981,6 @@ static noinline struct btrfs_device
*device_list_add(const char *path,
  old_name = rcu_dereference(device->name);
  rcu_read_unlock();
  rcu_assign_pointer(device->name, name);
- kfree_rcu_mightsleep(old_name);

  if (test_bit(BTRFS_DEV_STATE_MISSING, &device->dev_state)) {
  fs_devices->missing_devices--;
@@ -1006,6 +1004,7 @@ static noinline struct btrfs_device
*device_list_add(const char *path,
  fs_devices->total_devices = btrfs_super_num_devices(disk_super);

  mutex_unlock(&fs_devices->device_list_mutex);
+ kfree_rcu_mightsleep(old_name);
  return device;
 }


The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1L0-plejBJAccmpiHpL5A1esiJn2t6abO?usp=sharing

Best regards,
Jiaming Zhang
