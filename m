Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053477;
	b=MSiem0dFG0MCaNOn5E6G4QdDy1nh54KWTWZNY/KOfFeDyagnxx0NI8xUSZ8PlhYm+V2o
	 SkQLQvqzMQaB8au4H40KLwww1qn9hFY4a840j0+moGdiNmqHdBL8EOKMLjSNwGQrJKqUs
	 Va2JrQDQ5OrwNhkyhX4Mh1OY0BDZf8/19MiHDJ9qkPhnBlBO/1i8NtY1wrvTwfL59MTFt
	 YxJqaD6KC9U+cxhGZcZO+TdSFhc5t+VlEIP0EpGJvJ9EbjY/kp14T2qXMkIJmPl8tc+w3
	 KkE/nrx+Ed8J+rjsu9guJ1YoxKMw7p7c632N6p10i+3D2yUqFoKZyqHmtCDKHcEuuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053477;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/S6Vxp2R2XsV6oZUjq12fUOF9HjH/VdzGA2ABn1lBJE=;
	b=VsmwYb7sewudKxp5TNCX8Nm8wNZRcCB/ZQCj+RHHnfsxZtlELkVEZnqoEF2UgL7CDrLw
	 vRxsnyV8rU7+w30HfViZLTDQZE02+FnbtCXmNMeQ3kNbA1SeYbzxpvn8ZmEhfX7s8qE/X
	 BgZv1yAhSWYzVksrRNTbkbQ1r2obRmw+nKbBDDF7o6UQ4X1uVyt2q/u6H5U8J+PNch6El
	 jTonjihjkwCoPdtnISA6MvnO3wD5ZjxhvSNe74AR1QjELQ38vquTFPf5nkoE25601xrfp
	 kc10qEf4kO32ScuV9dmeR5IRkgafQLKTh9qfzULHXEWCj2leO4jTWYfMnZAJEt+uLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PDibOKmC;
	arc=none smtp.remote-ip=95.215.58.238
Received: from out-238.mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B13C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B13C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PDibOKmC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C2hnvrZ8OeQu5RIVgVGrKCge78oMUByStW91ao0oI+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798053474; v=1; x=1798658274;
 b=PDibOKmCcS5PKgiwixF3FK27kHAj9nRXmFUBubtxVkEhZsXtTQhvj2vKs8dPQaoIZVriJTD/
 LIJukReJjZZzNjT3vFl4GgpBpZe72Nr4MtQUOcuMHcwK+P6/ObFFDzIeRa07aijK52NDe3KoMRy
 X7SyEc/RbIdAfRfb6oM5Q8H0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5479ac29357e8133;
	Wed, 23 Dec 2026 19:17:54 +0000
X-Mizu-Trace-ID: 5479ac29357e8133
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 19:17:49 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: li.richking@gmail.com
CC: axboe@kernel.dk, danielt@kernel.org, dianders@chromium.org,
 gregkh@linuxfoundation.org, jason.wessel@windriver.com,
 johannes.thumshirn@wdc.com, kgdb-bugreport@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, naveen.osdev@gmail.com, tim.bird@sony.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_kdb=3A_fix_NULL_dereference_i?=
 =?US-ASCII?Q?n_kdb=5Fsummary=28=29_before_bdev=5Fcache=5Finit=28=29?=
In-Reply-To: <20261223070203.461205-1-li.richking@gmail.com>
Message-ID: <748AACC1-709A-4F07-9748-AFF48DF317EE@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 23 December 2026 07:02:03 GMT, Li Ruijian <li.richking@gmail.com> wrote:
>kdb_summary() calls kdb_sysinfo(), which calls si_meminfo(). With
>CONFIG_BLOCK=y, si_meminfo() calls nr_blockdev_pages(), which takes
>blockdev_superblock->s_inode_list_lock. blockdev_superblock is created
>in bdev_cache_init(), called from vfs_caches_init() after
>dbg_late_init(), so running "summary" at an early kgdbwait stop
>dereferences NULL at offsetof(struct super_block, s_inode_list_lock)
>and panics.
>
>Even after boot, calling si_meminfo() from kdb is unsafe: the spinlock
>may be held by a stopped CPU or by the interrupted context, the same
>problem that commit 40b90efeae9b ("kdb: use ktime_get_mono_fast_ns()
>instead of ktime_get_ts()") fixed for the timekeeper lock.
>
>Read the lockless counters that kdb_summary() needs instead:
>totalram_pages() and global_zone_page_state(NR_FREE_PAGES). Print
>Buffers as unavailable once blockdev_superblock exists, because the
>count cannot be sampled without that lock, and as 0 before that, when
>there are no block device pages yet (also when CONFIG_BLOCK=n).
>
>Example on arm64 (next-20261221, TL3588-EVM, early kgdbwait):
>  before: NULL pointer dereference at 0x540, nr_blockdev_pages+0x24
>  after:  MemTotal: 8083544 kB, MemFree: 8080360 kB, Buffers: 0 kB
>  0x540 is offsetof(struct super_block, s_inode_list_lock) as encoded
>  in nr_blockdev_pages(); 8083544 kB = 2020886 pages << 2.
>
>Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
>Cc: stable@vger.kernel.org
>Signed-off-by: Li Ruijian <li.richking@gmail.com>
>---
>
>Tested on linux-next next-20261221, same DTB rk3588-tl3588-evm.dtb
>(sha256 6eba226707492c689a68969adc231db4a1a156c0dd79e25c2583f322db341fd7)
>before and after:
>
>1. QEMU (5 architectures), "summary" at the early kgdbwait [0]kdb> prompt.
>- x86_64:
>  Before: no output after "summary"; QEMU trace shows exception 0x0e
>          err 0x2 at do_raw_spin_lock, CR2=0x500 (nr_blockdev_pages:
>          lea 0x500(%rax),%rdi with rax = blockdev_superblock = NULL).
>  After:  early MemTotal 0 kB, MemFree 0 kB, Buffers 0 kB; late
>          (sysrq-g) MemTotal 1023256 kB, MemFree 1013868 kB,
>          Buffers unavailable; boot to userspace PASS.
>- i386:  Before: BUG: kernel NULL pointer dereference, address: 00000300,
>          nr_blockdev_pages+0x16/0x5b, si_meminfo+0x2f/0x44,
>          kdb_summary+0x102/0x1e5.
>          After:  early 0/0/0 kB; late 895896/891444 kB, Buffers
>          unavailable; boot to userspace PASS.
>- arm64: Before: Unable to handle kernel NULL pointer dereference at
>          virtual address 0000000000000500, nr_blockdev_pages+0x20/0x70,
>          si_meminfo+0x50/0x6c, kdb_summary+0x11c/0x214, panic.
>          After:  early MemTotal 1020980 kB, MemFree 1020552 kB,
>          Buffers 0 kB; late 1021364/1014352 kB, Buffers unavailable;
>          boot to userspace PASS.
>- RISC-V:
>          Before: Unable to handle kernel NULL pointer dereference at
>          virtual address 0000000000000500, nr_blockdev_pages+0x1e/0x56,
>          si_meminfo+0x42/0x5a, kdb_summary+0x106/0x246, panic.
>          After:  early 1016760/1016208 kB, Buffers 0 kB; late
>          1018996/1007056 kB, Buffers unavailable; boot to userspace PASS.
>- loongarch64:
>          Before: Unable to handle kernel paging request at virtual
>          address 0000000000000500, nr_blockdev_pages+0x20/0x80,
>          si_meminfo+0x54/0x80, kdb_summary+0x150/0x300, panic.
>          After:  early 953824/952256 kB, Buffers 0 kB; late
>          954528/939392 kB, Buffers unavailable; boot to userspace PASS.
>- Normal-boot control (no kgdbwait) before and after: userspace PASS on
>  all five architectures.
>
>2. Tronlong TL3588-EVM (RK3588, arm64, 7.4.0-next-20261221-tl57base),
>   one-shot booti from RAM, eMMC not written:
>- Before (Image 08de31beef3a):
>  [0]kdb> summary -> Unable to handle kernel NULL pointer dereference at
>  virtual address 0000000000000540, x0 = 0x540,
>  pc _raw_spin_lock+0x38/0x6c, lr nr_blockdev_pages+0x24/0x9c; call trace si_meminfo+0x50/0x70,
>  kdb_summary+0x140/0x2cc, kgdb_breakpoint+0x1c/0x78,
>  start_kernel+0x6a0/0x910; Kernel panic - not syncing: Oops: Fatal
>  exception; panic=5 auto-reboots to 5.10.226-evl-ebpf.
>  nr_blockdev_pages() disassembly: add x0, x0, #0x540; bl _raw_spin_lock.
>- After (Image eb9c57bc36ae):
>  [0]kdb> summary -> release 7.4.0-next-20261221-tl57base,
>  date 1970-01-01 00:00:00, MemTotal: 8083544 kB, MemFree: 8080360 kB,
>  Buffers: 0 kB; "go" boots to root@RK3588-Tronlong:/#; late summary via
>  sysrq-g: MemTotal: 8119768 kB, MemFree: 7692152 kB, Buffers:
>  unavailable; reboot returns to 5.10.226-evl-ebpf.
>- /dev/mmcblk0p3 sha256 unchanged (ba247a8906020b03...dbb739bf9).
>
>3. CONFIG_BLOCK=n (and v6.18 LTS backport check): make W=1 KCFLAGS=-Werror
>   kernel/debug/kdb/kdb_main.o builds with no warnings on both next-20261221
>   (no blockdev_superblock reference under CONFIG_BLOCK=n) and v6.18.
>
>Note: Code audit, patch drafting, and test automation were assisted by AI
>tooling; all QEMU and TL3588-EVM results were verified directly on the
>physical board.

NAK, why so verbose? I'm **NOT** reading that, sorry.

> kernel/debug/kdb/kdb_main.c | 29 ++++++++++++++++++++++++-----
> 1 file changed, 24 insertions(+), 5 deletions(-)
>
>diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
>index 40c332d2179d..8d81eb4da13d 100644
>--- a/kernel/debug/kdb/kdb_main.c
>+++ b/kernel/debug/kdb/kdb_main.c
>@@ -18,12 +18,14 @@
> #include <linux/sched/loadavg.h>
> #include <linux/sched/stat.h>
> #include <linux/sched/debug.h>
>+#include <linux/fs.h>
> #include <linux/sysrq.h>
> #include <linux/smp.h>
> #include <linux/utsname.h>
> #include <linux/vmalloc.h>
> #include <linux/moduleparam.h>
> #include <linux/mm.h>
>+#include <linux/vmstat.h>
> #include <linux/init.h>
> #include <linux/kallsyms.h>
> #include <linux/kgdb.h>
>@@ -2371,9 +2373,16 @@ static void kdb_sysinfo(struct sysinfo *val)
> 	val->loads[1] = avenrun[1];
> 	val->loads[2] = avenrun[2];
> 	val->procs = nr_threads-1;
>-	si_meminfo(val);
> 
>-	return;
>+	/*
>+	 * si_meminfo() reaches nr_blockdev_pages(), which takes
>+	 * blockdev_superblock->s_inode_list_lock. That lock may be held by
>+	 * a stopped CPU or by the context we interrupted, and the
>+	 * superblock is not created until bdev_cache_init(). Read the
>+	 * lockless counters that kdb_summary() needs instead.
>+	 */
>+	val->totalram = totalram_pages();
>+	val->freeram = global_zone_page_state(NR_FREE_PAGES);
> }
> 
> /*
>@@ -2412,9 +2421,19 @@ static int kdb_summary(int argc, const char **argv)
> 
> 	/* Display in kilobytes */
> #define K(x) ((x) << (PAGE_SHIFT - 10))
>-	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
>-		   "Buffers:        %8lu kB\n",
>-		   K(val.totalram), K(val.freeram), K(val.bufferram));
>+	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n",
>+		   K(val.totalram), K(val.freeram));
>+
>+	/*
>+	 * nr_blockdev_pages() takes s_inode_list_lock, which a stopped CPU
>+	 * or the interrupted context may hold. Before bdev_cache_init()
>+	 * there are no block device pages; afterwards the count cannot be
>+	 * sampled without that lock.
>+	 */
>+	if (IS_ENABLED(CONFIG_BLOCK) && blockdev_superblock)
>+		kdb_printf("Buffers:        unavailable\n");
>+	else
>+		kdb_printf("Buffers:        %8lu kB\n", 0UL);
> 	return 0;
> }
> 
>
>

--- Thanks!
