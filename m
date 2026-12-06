Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796538042;
	b=KnRkOVdwaKuBlQaCr+fdQAh8naJZYusBrLV1wdOTSk9P5WWEZhHAubA+7zI3AF/1nx/C
	 fZnJKBFMPZp5yMq1fRr2a32jnsDN4CvCv3v0GYzBeoIOLueQesWg9g5bsa1eErY6d6rVA
	 BXaRxY3AdJUQypXkvwtKboT/6+ACofbH4wHge6bDXQFWHG3UDH07pE0907uml69P8NNmc
	 Zf9mFSwCRwrRh33k9nUznHuDhe9oWviiqHxuiSv7SVi+JjQ0ZGoROXWxKG4UV+umzAAvV
	 Kum7GTuIbRhvXIWnQ4IEgYNU99bUgp/HZXouqjG8qdopnTtAndlNSIHNpxbnLjmn7/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
	b=usMbYsUBx9Bm1YVS3DRRssli0ZQ0I4TXuwXrZ7gPTpHvBocQgXAUDOZdBb617HoNT9+S
	 aWYZjNeBu1+hTT7+7aRLvTC25J/12MfFX0D8KQa5zHdZbEEibmrewwtBaU91ov4tXl/Am
	 piCisxAqT4V9mW0wiWuBM/lesFeJJeHODuWe6P6tB9kAtvJMXtPqQkp/W7Akq7xdmURmd
	 FHIQAl1xyUq6Mf8UuMsPtRbeFTKZo6nR37smNH6b4M/zCPnVMhWxCkLhyj7t4BZ3hC+h2
	 QfAY0TPXd2uUe/HS6cvZK8WRZzTOPqIoTls4jJaxqDxYyQiNVpR+RiPPci50/OpnXWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zn1BfUtf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10265606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10265606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zn1BfUtf
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c54f99933e8so102471966b.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796538040; cv=none;
        d=google.com; s=arc-20260327;
        b=LMVTzfxG1MtbyWxsB11LRkjyUN6kGvDW//MzVnymK8oGJNxN7AwqheSiH7a5roQ9RK
         Wqaga19B5j50YMdA5V2KrB7L24dx2bmKHnI2bkfDz0dm4CvJnu7VmDNYraOjbGzaD7Wf
         llW0CvoCHOd6ODCRZFp1U3yO+VFMrbJ+3wkr+LMQvRbJQXWYBO6XEJYDVbZ29xMEkStm
         G7z8g0wFH/ZTyEL2xWwB0Jrdl4O138QM3HtlTRyn9cVbHa9vhyS8vwTeGvUMfIXiBG2D
         vzfQvW6812NIeQVPKTMBQKXbRcXKt5OoTgsXHETn+U19yk4a11tDyK3xQ5Q6OH8Aiz1V
         JQvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
        fh=YBolTAtNDDQnjcVh9heS3wfAviCwki/i5kOW/nhPiRU=;
        b=ZnCEwBWYMHGK8Pzc6l7exH9rE7gs2FOmfaNvYSR/E46IvygnuyT5qtZ3wc1wT4kXd2
         Ngd3vuy0XqikoTovpOwFuBV+H25yiD1GhLNZ6IoI66gKuCW7sS8b9JCXyE6ldAl0Yx3x
         UqMgihii6lk2/plAk5uKYMNjrUPw2olCOomFItxfj58RDT++oo6qqbZSMtC5Ahq3xFZe
         To8J5goqYFWoWhrzS7f3fEYHVyDNX4XNaTac58UT5pQVeyPE1Se+82BkoDcMKrtg818i
         IAf1hR8epEQsZN2rjpCHEjf4Clr0UMbefH2GY9xiqM3GSy/SbcarVj1tBAYQ/Su915Ms
         nyQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538040; x=1797142840; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
        b=zn1BfUtfeq6wdLLCtHjIvjwQM+5wn7s+HeYPPufFDFXlzq1rinXN9pNyrpxSQb4Owp
         oQ3vA+d0KRSdOtj3Cif+vTOpNzv6H5gKcwDDhhGCWzlHaVcZGj6TmKMX0F45+RCxMWVQ
         NeUJvJzrg6Mr1VKHgb6KHxxqIH65mdys1K5oHwWRskS4NB10iuEGR6rz7DCNhLjTezHH
         H06SUNBamAAZp6f6f0UtEFaq65vn1YpxgvPNuGMbJsBAoZczY90JT4r5vSmMZSiWsoHO
         2OlDGcPBs7i9j9HpOLRS+VbuY2zc8A09mHvyvP2E5ryg5TxowIrktbD0vg8Nxurw9I06
         F+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538040; x=1797142840;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
        b=hIhZway7Txz8m/aryhSG1znH/gANWd1EySNqtlvN07Z8sfGGsBk1uW/H5Sma8q5fqS
         kRpOHOJXv3OMclQX6KJGAy9kaPh1hMIeYk9JkaSgSgk6V/vKaGkWjnQILxU6+7vBGFkU
         eh8LVJM81V/KowCBpkiESHQjddmmcWk5u2PYC247VaFc6dlSgxHT5WqTRDxX4DNPahuy
         PqrdR6yY63D5h0k6DveULQU5o8PiPQR2oJWkVm2vWgWsFvubnEeTiVvFqSqEOnunw3Er
         HdHFSJlTu/YAkJTKE2p/yjw1vZnSY6oyoPTsl+kUZOaur7BWMJFfBPfqZn0izf3wbS6W
         J3nw==
X-Forwarded-Encrypted: i=1; AL+hErGIYECO7OHwT81g4at6bZS6ojjWf5Xqm/Z8f1RikB0Yiu6i0lTagVN3vN4iwKaUX8o5eXzvYVe8zDXTsEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bjham1oOREE9zJLDIrnfTTxBYPIu4H22UuvFYO1686AYxhODe
	re68cpw4dFQIFLuqWDo7tEY5d0qtCASrtQQoMN3xtoKzH6sAqQQ7IZYs/bVeJkDOMr0PwxO+6HL
	QbqugcKAt+m/vDMiB02pFIOEnaYkr2uQ=
X-Gm-Gg: AZFdTZe+oJLNB0xn/yUfu6YFxAYXTniRmsZxv8jxg/PWMM029vaR9etS/8xZ4RNfLHE
	mi00t7In9D155fc5j/ykGX/2NYP9WFGQwXgdkX+V8ABUyftYo0rBs8Vz4n8IfvnkrXJsOCHAwhk
	sc5m6cMwuvFJ0eXKzxVDIhM6C2T7p6BxVU6jk2f+eVbBrFTggcwAsgMQFKoNJLlLsinMICORAMH
	VXnIe7Y2qtNkH//ABguIJ5mXASW9IXaaWFU37OViLEqg0rJ11JbmVkxy9IMWklHIr2b/FYzVVDP
	ufC784U5hXeOiMj4MvSLGRUPFZ+O0Yh1jjPp0jLXl662i8XExdJOxiJWDLqh4aAjda34flvH+v2
	89lonh3Pd+bBBYWzGHchiilVqN9kUOj/FtFA78w==
X-Received: by 2002:a17:907:8e08:b0:c52:7182:a6ed with SMTP id
 a640c23a62f3a-c527182a749mr366172966b.30.1796538040250; Sat, 05 Dec 2026
 22:20:40 -0800 (PST)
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
Date: Sun, 6 Dec 2026 14:20:04 +0800
X-Gm-Features: Aa3M54oQ9OfGhmYXJ1M5EhqsXGLAeDrORg0Sh6q5eJPkBz0XFPxL1UlZUEg5xas
Message-ID: <CANypQFZOAxbWH+p6CmeNDX0pX9MYhNqfQ7AqVpxJZuvA=3s52A@mail.gmail.com>
Subject: [Linux Kernel Bug] INFO: task hung in btrfs_writepages
To: David Sterba <dsterba@suse.com>, Nick Terrell <terrelln@fb.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a hung-task issue in the Btrfs subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675).

It is triggered by mounting a Btrfs image with zstd compression
(requiring CAP_SYS_ADMIN to mount) when memory pressure causes workspace
preallocation to fail, then writing and syncing a file while workspace
allocation fails again.  Below is the kernel report:

INFO: task kworker/u10:0:28 blocked in I/O wait for more than 5 seconds.
      Not tainted 7.4.0-rc5 #62
Workqueue: writeback wb_workfn (flush-btrfs-78)
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 io_schedule+0x80/0xd0 kernel/sched/core.c:8201
 folio_wait_bit_common+0x6cf/0xce0 mm/filemap.c:1327
 folio_lock include/linux/pagemap.h:1216 [inline]
 extent_write_cache_pages fs/btrfs/extent_io.c:2786 [inline]
 btrfs_writepages+0x96f/0x2540 fs/btrfs/extent_io.c:2965
 do_writepages+0x32e/0x550 mm/page-writeback.c:2562
 __writeback_single_inode+0x130/0x1210 fs/fs-writeback.c:1809
 writeback_sb_inodes+0x93f/0x1860 fs/fs-writeback.c:2120
 __writeback_inodes_wb+0x111/0x240 fs/fs-writeback.c:2196
 wb_writeback+0x43f/0xae0 fs/fs-writeback.c:2307
 wb_check_start_all fs/fs-writeback.c:2433 [inline]
 wb_do_writeback fs/fs-writeback.c:2480 [inline]
 wb_workfn+0x983/0x1060 fs/fs-writeback.c:2518
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xca5/0x1900 kernel/workqueue.c:3580
 worker_thread+0x8a3/0xda0 kernel/workqueue.c:3661
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task repro.out:9443 blocked for more than 5 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 zstd_get_workspace+0x25a/0x3a0 fs/btrfs/zstd.c:317
 get_workspace fs/btrfs/compression.c:876 [inline]
 btrfs_compress_bio+0x2de/0x470 fs/btrfs/compression.c:1021
 run_delalloc_inline fs/btrfs/inode.c:2323 [inline]
 btrfs_run_delalloc_range+0x198f/0x2080 fs/btrfs/inode.c:2410
 writepage_delalloc+0xeee/0x1990 fs/btrfs/extent_io.c:1685
 extent_writepage fs/btrfs/extent_io.c:2081 [inline]
 extent_write_cache_pages fs/btrfs/extent_io.c:2834 [inline]
 btrfs_writepages+0x1363/0x2540 fs/btrfs/extent_io.c:2965
 do_writepages+0x32e/0x550 mm/page-writeback.c:2562
 filemap_writeback mm/filemap.c:386 [inline]
 filemap_fdatawrite_range+0x1a5/0x250 mm/filemap.c:411
 btrfs_fdatawrite_range fs/btrfs/file.c:3872 [inline]
 start_ordered_ops fs/btrfs/file.c:1492 [inline]
 btrfs_sync_file+0x377/0x1240 fs/btrfs/file.c:1574
 vfs_fsync_range fs/sync.c:186 [inline]
 vfs_fsync fs/sync.c:200 [inline]
 do_fsync fs/sync.c:211 [inline]
 __do_sys_fsync fs/sync.c:216 [inline]
 __se_sys_fsync fs/sync.c:214 [inline]
 __x64_sys_fsync+0x12a/0x180 fs/sync.c:214
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>
INFO: task repro.out:10074 blocked for more than 5 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 wb_wait_for_completion+0x405/0x7b0 fs/fs-writeback.c:227
 sync_inodes_sb+0x224/0xbc0 fs/fs-writeback.c:3072
 __iterate_supers+0x24e/0x3d0 fs/super.c:953
 ksys_sync fs/sync.c:102 [inline]
 __ia32_sys_sync+0x94/0x100 fs/sync.c:111
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Showing all locks held in the system:
locks held by kworker/u10:0/28: 3, last CPU#1:
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
process_one_work kernel/workqueue.c:3462 [inline]
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
process_scheduled_works+0x95e/0x1900 kernel/workqueue.c:3580
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
process_one_work kernel/workqueue.c:3462 [inline]
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
process_scheduled_works+0x95e/0x1900 kernel/workqueue.c:3580
 #2: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
super_trylock_shared+0x23/0xf0 fs/super.c:642
locks held by repro.out/10074: 2, last CPU#1:
 #0: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
__super_lock fs/super.c:62 [inline]
 #0: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
super_lock+0x2a7/0x3a0 fs/super.c:124
 #1: ffff888020f66870 (&bdi->wb_switch_rwsem){++++}-{4:4}, at:
bdi_down_write_wb_switch_rwsem fs/fs-writeback.c:397 [inline]
 #1: ffff888020f66870 (&bdi->wb_switch_rwsem){++++}-{4:4}, at:
sync_inodes_sb+0x208/0xbc0 fs/fs-writeback.c:3070

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The hung-task report triggers because a writeback worker in
btrfs_writepages() waits forever for a folio lock held by an fsync()
task.  That fsync() task sleeps permanently in zstd_get_workspace()
waiting for a zstd compression workspace, while a concurrent sync() task
blocks waiting for writeback to complete.

In Btrfs, zstd compression uses scratch memory buffers called workspaces
managed per filesystem by zstd_workspace_manager.  Higher compression
levels require larger buffers, so Btrfs protects a single maximum-level
workspace from reclaim as a fallback that any lower-level request can
reuse when allocating a new workspace fails.

Since commit 330f02b136a8 ("btrfs: add workspace manager initialization
for zstd"), zstd_alloc_workspace_manager() preallocates that fallback
workspace at mount time, but if allocation fails it only logs a warning
and still returns 0.  The filesystem then mounts with no maximum-level
workspace in the pool.

Later, when zstd_get_workspace() cannot allocate a workspace during
compressed writeback, it puts the task to sleep in TASK_UNINTERRUPTIBLE
on zwsm->wait to wait for the fallback workspace.  Because
zstd_put_workspace() only wakes zwsm->wait when a maximum-level
workspace is returned, and none exists, nothing ever wakes the task.

The fsync() task remains asleep forever while holding the folio lock,
even after memory pressure clears.  This permanently blocks background
writeback in btrfs_writepages(), sync(), and unmount on that filesystem,
and triggers a hung-task report.

To fix this issue, we can fail zstd_alloc_workspace_manager() and return
the error when preallocating the maximum-level fallback workspace fails,
ensuring every mounted Btrfs filesystem has the fallback workspace that
zstd_get_workspace() relies on:

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index 588d7af2953f..fe0fe3d79ba4 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -196,15 +196,16 @@ int zstd_alloc_workspace_manager(struct
btrfs_fs_info *fs_info)
  INIT_LIST_HEAD(&zwsm->lru_list);
  for (int i = 0; i < ZSTD_BTRFS_MAX_LEVEL; i++)
  INIT_LIST_HEAD(&zwsm->idle_ws[i]);
- fs_info->compr_wsm[BTRFS_COMPRESS_ZSTD] = zwsm;

  ws = zstd_alloc_workspace(fs_info, ZSTD_BTRFS_MAX_LEVEL);
  if (IS_ERR(ws)) {
- btrfs_warn(NULL, "cannot preallocate zstd compression workspace");
- } else {
- set_bit(ZSTD_BTRFS_MAX_LEVEL - 1, &zwsm->active_map);
- list_add(ws, &zwsm->idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1]);
+ btrfs_err(fs_info, "cannot preallocate zstd compression workspace");
+ kfree(zwsm);
+ return PTR_ERR(ws);
  }
+ set_bit(ZSTD_BTRFS_MAX_LEVEL - 1, &zwsm->active_map);
+ list_add(ws, &zwsm->idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1]);
+ fs_info->compr_wsm[BTRFS_COMPRESS_ZSTD] = zwsm;
  return 0;
 }


The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1Rzi0mqFJKhABYjizpImIgFy182RRwk1T?usp=sharing

Best regards,
Jiaming Zhang
