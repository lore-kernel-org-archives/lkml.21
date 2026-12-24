Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149739;
	b=NLoYpXrH4BlGc+1sQYMw3SYFLLfDAxc/le6CmZFdJoLOMX68PBl8YB031SQNY1w3yOy7
	 Rb0/OU3RAyVymXDcE/3L+O+BmWFYYJQK3ymSpmAZvWc5YehWEi4B/hNMvUpUGnuclZktB
	 iI5HLqWiqSmqa/Yi/ACj3Rkv0LYDqaDbe+iaFLDe/sGp79Oj0DDR7mxYqdjbjQJ98azVj
	 MwXBDC5FBGGeTKwk9AHHhvijEU7N3tuLDJZ5Q35RAYpMUF1miQNJnkMoGUcUrXGkRpKIC
	 niC0k9DWixyn+PShltFzUO1cZFVPMgCsvw37DIJ/zUQR5IWkd1YESIs+L6T7pYdvptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149739;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qM4mAn30f8i5h8Ov7voZpnTPPwbHxfWXLm2m3G9Lmxo=;
	b=w8p0Jk+2pYnKT4w6OPruk2LYNsAdnA5BwQ034isFx0wibFRbeMJBxGl4CxTRHAob0Aoa
	 3MerZja2czxbHBWAd+s6NKZD6T+J/5QqzcaD2YapPQlJQS9TTpRhR1Uy2XQjOJD4F++5f
	 Abezdonbvn3ge4vdqQqqBz2Tx28jm/lmMLNb9dJIXLC/YBGDgsWZu3EjFyyDChsOiVebf
	 tDUAFoVXAB/yfEgCG0yBlXB3EUdji9Il0DAXGNjcXGfF7OmogdRAUn+0RwVMbIPkcqr8/
	 HsPA44dotR8of4gJ40+kYhBtVEmvPzTcM2yS4e2LWpRksJe4XVja+0is5lxf1hkZfjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rOOz9vhs;
	arc=none smtp.remote-ip=95.215.58.41
Received: from out-41.mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F820606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F820606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rOOz9vhs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=16/2VGMV8I4mwip2CN+uj9PGOGXd88r/MnZ0tpkUMlg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798149736; v=1; x=1798754536;
 b=rOOz9vhsJ9rBV0YgmrYVKJU1LIguZR7c+E7uK4m1I2YoYusRVv/gWgL3BeOjxNtOD3QrEU/p
 GVH1sijdZlyqYleMIKX3GdmNVami5Otpk2dgyZccXUdNz2gAGtVagrAApk0VG22He7qQM8fPRZP
 tsm6eTH32Oq+qdghkaa27Ifg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd6466375da06baf;
	Thu, 24 Dec 2026 22:02:16 +0000
X-Mizu-Trace-ID: fd6466375da06baf
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 22:02:13 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Li Ruijian <li.richking@gmail.com>, Jason Wessel <jason.wessel@windriver.com>,
 Daniel Thompson <danielt@kernel.org>,
 Douglas Anderson <dianders@chromium.org>
CC: kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
 Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_kdb=3A_fix_NULL_dereference_?=
 =?US-ASCII?Q?in_kdb=5Fsummary=28=29_before_bdev=5Fcache=5Finit=28=29?=
In-Reply-To: <20261224104633.3159354-1-li.richking@gmail.com>
References: <20261224104633.3159354-1-li.richking@gmail.com>
Message-ID: <861AFA36-CAAB-40A4-B6A0-42C74C93C2C3@linux.dev>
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

On 24 December 2026 10:46:31 GMT, Li Ruijian <li.richking@gmail.com> wrote:
>Running the kdb "summary" command at an early kgdbwait prompt crashes
>with a NULL pointer dereference in nr_blockdev_pages(), because
>kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
>blockdev_superblock.
>
>Calling nr_blockdev_pages() from kdb is also unsafe later on since a
>stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
>totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
>kdb_sysinfo(), and print "Buffers:" as 0 kB before blockdev_superblock
>is initialized and "unavailable" afterwards.
>
>Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
>Cc: stable@vger.kernel.org
>Signed-off-by: Li Ruijian <li.richking@gmail.com>
>---
>v2:
>- Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
>- v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
>- Note: Initial code fix was assisted by Codex; commit message rewritten by author.
>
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

includes fs.h, and uses blockdev_superblock JUST for a crap placeholder?

nr_blockdev_pages() is unsafe from kdb after bdev_cache_init(), and before
it Buffers is just 0 anyway.

If you **MUST** keep it, let's just print unavailable unconditionally
and drop the branch and fs.h include.

This shortens backport size. :)

> 	return 0;
> }
> 
>

--- Thanks!
