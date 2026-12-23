Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009336;
	b=BC7KT490eI4UZa0R3W7BQ1Qj0fazfFQUiMBzAXfzNLyx0w2H9fzzI3sZXG5R0eTVug3Q
	 SDMiph63JHIP42YkdyoHVj+3mLreSyIWRO8ir62fbAtbPkecgAv/SkvV46hBmdZZG8sKD
	 9rGkhNsdqDjH1H9Ig4CZ/X2WQxL/5lF6T6sNHKrZ2OeiC/Yb/EcrmvgHRC5L9uPV7eEMC
	 3wBmrxjj0MFRBWjQG4EDN/OXAvc9iW/uFvdMk2e4KIiTRAbm4wnfHngOVI/1pHdpEmvRb
	 Bwbrdf6CppYkvJ5iRC3RdYK4HKfdCS7gdnsm81dXzYbS6uGz8El0+NdU/8s8PFjkJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KzEhrXmSsDOARRs+12xUBViZHITvv6IUC3MRmA9N/O8=;
	b=C2sNJcXBVhlQzGZv3KAm/bmvK+kR0ThUHJfPPBCzvcz7J/SIdneFRAvNFa0h+cCGWrhn
	 6CizvAQWuoI+lLbZLOuaL/rt9fmqRhfzptZqkW/j58jLW5qxsCRWo07zOYDpk2gy0efQF
	 ezolE27sXsmJonBVj9ZyQVNN2pJ1GfYN2cp3rPNfUSaAC/cNoLU/Ew0CEIwXtoZbQ/4RA
	 LhcsW37W0EdmTKBLf8TWZ/y+WVoZem5Y8DuBpOsM4s9f3UaKHvNW7v0U2Zm4IvR5ounQA
	 hl1oOLe0f26IBUKcO2Fg3M/CQyfs3J14xCcQ/3fQnpsUuoJ0E5K2z1blHe0dGruX/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcLcQIBY;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59106606A697
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59106606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcLcQIBY
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so669353c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009335; x=1798614135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KzEhrXmSsDOARRs+12xUBViZHITvv6IUC3MRmA9N/O8=;
        b=QcLcQIBYdsRlFz+WNX2/qGI5JFVQgOIArX9GdoO+TxgsaIbp+kQZWFyNuRar9/2Juh
         C/6qQOJCAVr6hJb3nw3nYZTGJd8P3T4XO7Rq4H/e2Vqzw8CtpwCHPuatLJ/8f76kzPcU
         /hn4cFu0O423Q3ytHQOudI9UBmoWEAQXzRPYefIflD3YpAbPWaeZOx+sfy7jdrEIu++n
         Evsc8ggjxdu0M7T1qsX3gTs/54gEAq6ROmKRGz2ZdgKnapfVJj3c2y5Q7VGreJI3tD+u
         LFq0x0mdRIix+2zypw3yOIJjxGNKjHTTZlYB1b2McJ8oGLOVUA6dTNDyy3jip/3ivFuJ
         4wEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009335; x=1798614135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KzEhrXmSsDOARRs+12xUBViZHITvv6IUC3MRmA9N/O8=;
        b=S6V6YoCDbElRvdOOcFsAf5In+F+tq80H685N0pj9iK0BKzkR+j9tt80RKEEVa3QdHv
         QgCkUMCBPDwwNibR9wiTElqBIom+luOzX9IjluwZUMv2brq1xFBqK7elmrLPtCtNIWDN
         cccWphMyDXPZyvw0iYVHDn67/bOsQH+wzPXbWOCn8Jt7racN64p7Et+l8uaYmBKzjJ2H
         RA9mKbGQTRrhENiAyu8GVOLJ6xp+n6czkBJ3QN91uK8ltV3kwMIDx4odHPTGZSY5yyLz
         2lNBnvG2FtUwqfTQ/QYek9wvjrdbY+2IeWPg0BWNTEqu8Tr9jJcqKalf+WGRdKf9nzkk
         92zA==
X-Forwarded-Encrypted: i=1; AL+hErHMvISDGeI4Cg56pK1VqK1dX5/peO34YEnscFRGQJJ5yOCNK9D3yncPqlFHmxFuSSQNKK1COJOLadN36LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9N4nf0l6sasZYl0w6Hf8aeCzb9jkxsbIGKzBnme2F6rdkf/C0
	uHYaZGBOCzwyku053/NTZtoZb6r2weDLmClAUquHJimOB0gW/wE99n6t
X-Gm-Gg: AZFdTZe6jEzUiocM1HGncnHlr0v2Lh2XtmtKzP80Fc/48+XQCyLJMLoKWWTeiStNs2R
	2HNTSwspgnyfr2vOzgel2vbPkm0uHi6FZ5HuCBWiS0jSOSW/hzLzglAYGBHpWk/TEFqApW/3Phr
	3ZoQGGy9JC3ZB23Z69H5vwfz+OIPuRVTSLbHAwVvDFkenKd1nKlNjO8C86sf5D0lOzGVb/ArTVR
	5DgqpVEJ27wbG1BjYejmXv3datxENH4xQmJP+9RkV7eFZCIklzgjQ3TLmUoGeCAJ5I8/ZBBfwV5
	bvswCzx7ggCoBNhJNd42A9qLj0xpjf4XAvT3fZl7qlnHCoCDCFXsF76Z5XyajJ0d4RKtdeVz6Nn
	m6qBLosXi74gC6/IpCbLGg7fyrnS/7wv1i/EUsYeekpHT9TOmrgxNensH2XaRIzGq7JlX9o3bAX
	57uj6xx2NUdcDErEGpQtW2yAc7hQKVQZFX7uoSFyknn6+IFUrXDRD1ZJE7CUH7GNeFUPgP1EvAO
	b6P4xM4zxJzXqiHJzX6BzxnWDq4dHfqPzTW11a3qH8hsL7IVs4FrTsF3Ojasl+9jxVZkistK+35
	cQBKowO9eWOuqYU6QzdDSS96cyynu9zahBvTA7TMVZVziw==
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr7012202eec.4.1798009334981;
        Tue, 22 Dec 2026 23:02:14 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm39474853eec.20.2026.12.22.23.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:02:14 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>
Cc: kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH] kdb: fix NULL dereference in kdb_summary() before bdev_cache_init()
Date: Wed, 23 Dec 2026 15:02:03 +0800
Message-ID: <20261223070203.461205-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

kdb_summary() calls kdb_sysinfo(), which calls si_meminfo(). With
CONFIG_BLOCK=y, si_meminfo() calls nr_blockdev_pages(), which takes
blockdev_superblock->s_inode_list_lock. blockdev_superblock is created
in bdev_cache_init(), called from vfs_caches_init() after
dbg_late_init(), so running "summary" at an early kgdbwait stop
dereferences NULL at offsetof(struct super_block, s_inode_list_lock)
and panics.

Even after boot, calling si_meminfo() from kdb is unsafe: the spinlock
may be held by a stopped CPU or by the interrupted context, the same
problem that commit 40b90efeae9b ("kdb: use ktime_get_mono_fast_ns()
instead of ktime_get_ts()") fixed for the timekeeper lock.

Read the lockless counters that kdb_summary() needs instead:
totalram_pages() and global_zone_page_state(NR_FREE_PAGES). Print
Buffers as unavailable once blockdev_superblock exists, because the
count cannot be sampled without that lock, and as 0 before that, when
there are no block device pages yet (also when CONFIG_BLOCK=n).

Example on arm64 (next-20261221, TL3588-EVM, early kgdbwait):
  before: NULL pointer dereference at 0x540, nr_blockdev_pages+0x24
  after:  MemTotal: 8083544 kB, MemFree: 8080360 kB, Buffers: 0 kB
  0x540 is offsetof(struct super_block, s_inode_list_lock) as encoded
  in nr_blockdev_pages(); 8083544 kB = 2020886 pages << 2.

Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---

Tested on linux-next next-20261221, same DTB rk3588-tl3588-evm.dtb
(sha256 6eba226707492c689a68969adc231db4a1a156c0dd79e25c2583f322db341fd7)
before and after:

1. QEMU (5 architectures), "summary" at the early kgdbwait [0]kdb> prompt.
- x86_64:
  Before: no output after "summary"; QEMU trace shows exception 0x0e
          err 0x2 at do_raw_spin_lock, CR2=0x500 (nr_blockdev_pages:
          lea 0x500(%rax),%rdi with rax = blockdev_superblock = NULL).
  After:  early MemTotal 0 kB, MemFree 0 kB, Buffers 0 kB; late
          (sysrq-g) MemTotal 1023256 kB, MemFree 1013868 kB,
          Buffers unavailable; boot to userspace PASS.
- i386:  Before: BUG: kernel NULL pointer dereference, address: 00000300,
          nr_blockdev_pages+0x16/0x5b, si_meminfo+0x2f/0x44,
          kdb_summary+0x102/0x1e5.
          After:  early 0/0/0 kB; late 895896/891444 kB, Buffers
          unavailable; boot to userspace PASS.
- arm64: Before: Unable to handle kernel NULL pointer dereference at
          virtual address 0000000000000500, nr_blockdev_pages+0x20/0x70,
          si_meminfo+0x50/0x6c, kdb_summary+0x11c/0x214, panic.
          After:  early MemTotal 1020980 kB, MemFree 1020552 kB,
          Buffers 0 kB; late 1021364/1014352 kB, Buffers unavailable;
          boot to userspace PASS.
- RISC-V:
          Before: Unable to handle kernel NULL pointer dereference at
          virtual address 0000000000000500, nr_blockdev_pages+0x1e/0x56,
          si_meminfo+0x42/0x5a, kdb_summary+0x106/0x246, panic.
          After:  early 1016760/1016208 kB, Buffers 0 kB; late
          1018996/1007056 kB, Buffers unavailable; boot to userspace PASS.
- loongarch64:
          Before: Unable to handle kernel paging request at virtual
          address 0000000000000500, nr_blockdev_pages+0x20/0x80,
          si_meminfo+0x54/0x80, kdb_summary+0x150/0x300, panic.
          After:  early 953824/952256 kB, Buffers 0 kB; late
          954528/939392 kB, Buffers unavailable; boot to userspace PASS.
- Normal-boot control (no kgdbwait) before and after: userspace PASS on
  all five architectures.

2. Tronlong TL3588-EVM (RK3588, arm64, 7.4.0-next-20261221-tl57base),
   one-shot booti from RAM, eMMC not written:
- Before (Image 08de31beef3a):
  [0]kdb> summary -> Unable to handle kernel NULL pointer dereference at
  virtual address 0000000000000540, x0 = 0x540,
  pc _raw_spin_lock+0x38/0x6c, lr nr_blockdev_pages+0x24/0x9c; call trace si_meminfo+0x50/0x70,
  kdb_summary+0x140/0x2cc, kgdb_breakpoint+0x1c/0x78,
  start_kernel+0x6a0/0x910; Kernel panic - not syncing: Oops: Fatal
  exception; panic=5 auto-reboots to 5.10.226-evl-ebpf.
  nr_blockdev_pages() disassembly: add x0, x0, #0x540; bl _raw_spin_lock.
- After (Image eb9c57bc36ae):
  [0]kdb> summary -> release 7.4.0-next-20261221-tl57base,
  date 1970-01-01 00:00:00, MemTotal: 8083544 kB, MemFree: 8080360 kB,
  Buffers: 0 kB; "go" boots to root@RK3588-Tronlong:/#; late summary via
  sysrq-g: MemTotal: 8119768 kB, MemFree: 7692152 kB, Buffers:
  unavailable; reboot returns to 5.10.226-evl-ebpf.
- /dev/mmcblk0p3 sha256 unchanged (ba247a8906020b03...dbb739bf9).

3. CONFIG_BLOCK=n (and v6.18 LTS backport check): make W=1 KCFLAGS=-Werror
   kernel/debug/kdb/kdb_main.o builds with no warnings on both next-20261221
   (no blockdev_superblock reference under CONFIG_BLOCK=n) and v6.18.

Note: Code audit, patch drafting, and test automation were assisted by AI
tooling; all QEMU and TL3588-EVM results were verified directly on the
physical board.
 kernel/debug/kdb/kdb_main.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d..8d81eb4da13d 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -18,12 +18,14 @@
 #include <linux/sched/loadavg.h>
 #include <linux/sched/stat.h>
 #include <linux/sched/debug.h>
+#include <linux/fs.h>
 #include <linux/sysrq.h>
 #include <linux/smp.h>
 #include <linux/utsname.h>
 #include <linux/vmalloc.h>
 #include <linux/moduleparam.h>
 #include <linux/mm.h>
+#include <linux/vmstat.h>
 #include <linux/init.h>
 #include <linux/kallsyms.h>
 #include <linux/kgdb.h>
@@ -2371,9 +2373,16 @@ static void kdb_sysinfo(struct sysinfo *val)
 	val->loads[1] = avenrun[1];
 	val->loads[2] = avenrun[2];
 	val->procs = nr_threads-1;
-	si_meminfo(val);
 
-	return;
+	/*
+	 * si_meminfo() reaches nr_blockdev_pages(), which takes
+	 * blockdev_superblock->s_inode_list_lock. That lock may be held by
+	 * a stopped CPU or by the context we interrupted, and the
+	 * superblock is not created until bdev_cache_init(). Read the
+	 * lockless counters that kdb_summary() needs instead.
+	 */
+	val->totalram = totalram_pages();
+	val->freeram = global_zone_page_state(NR_FREE_PAGES);
 }
 
 /*
@@ -2412,9 +2421,19 @@ static int kdb_summary(int argc, const char **argv)
 
 	/* Display in kilobytes */
 #define K(x) ((x) << (PAGE_SHIFT - 10))
-	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
-		   "Buffers:        %8lu kB\n",
-		   K(val.totalram), K(val.freeram), K(val.bufferram));
+	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n",
+		   K(val.totalram), K(val.freeram));
+
+	/*
+	 * nr_blockdev_pages() takes s_inode_list_lock, which a stopped CPU
+	 * or the interrupted context may hold. Before bdev_cache_init()
+	 * there are no block device pages; afterwards the count cannot be
+	 * sampled without that lock.
+	 */
+	if (IS_ENABLED(CONFIG_BLOCK) && blockdev_superblock)
+		kdb_printf("Buffers:        unavailable\n");
+	else
+		kdb_printf("Buffers:        %8lu kB\n", 0UL);
 	return 0;
 }
 
