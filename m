Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300146;
	b=zLfbSq6OZYlqufLqiXj28pZCpSZj/H1nRcF1VIeEb7yiTVCRm7xr/SBPiMyj0mwy5D6f
	 cJNRe0XNpbcep8w3eCtJiQQXVkXEr97p2Vg+gEGkekBaTzEj9F+VvUqH/pwWRZ3wAIzXu
	 mOCvpZ3TTb6tTdWq/GzOFdAtbt4k0FSobio8lXg5Q800R7guC90Oyqejy+3VeVttJzlRS
	 9VSk+AtRH/5Y58f68BuqLoBi/cV2q77vd/CEHdlxoHk3ybaj5jNtci5OBJBfM4OcXeG0Y
	 jb0kDDNzQ73ofn6dL4vnbjVuv/NXUdA5q9MFD9FUeN52e5nPtJ7oRJ1Wsmrw9n9AQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300146;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3xUV9X5prOI/DQsh2DvlBhIWVLAToVqAEwPtNTpvFnE=;
	b=E4LofSHy6bf7yXnfEIBmmE3PPPEPgmjmktSPBEx/UqwHzt4jHYzzarQMthZooEWPNpQS
	 i4B/a83a4OqHYStWuFzXcCkSa8npk+q5rRDHa2BkdxQlEnGTE5/Lxi2Vfb1EL73q9u9jq
	 TQNrH4ieJeZdsDTpFSHsvzwD+I6CyWpn3+HS19SA9cpBPsADKl8fH0cKt56Zc9vf3Gi5I
	 r3b5KncH0nk5J+dWg3SFBoTbWg3fUmUvHjpOtrItvnDHFDtBwh28YshtIObytD6d1cEZD
	 OTHCk4n8FPiinX6Tra8s5gmUQMSrvniF+TWJlEtSJOd+1q0Ohs3qzCGFXT8jiaWZr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hq8H7bLQ;
	arc=none smtp.remote-ip=95.215.58.40
Received: from out-40.mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441A6606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hq8H7bLQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ub/HKWWOl5ZOYVvYPr9389e+FtdN6eBoh7YcOZrxw3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798300143; v=1; x=1798904943;
 b=Hq8H7bLQ7k+87vv7n0Ugs9rhStokjx+zzfMSfIk9t+4cmJntJhWaLEH86ZhAXaltVH5PfqfK
 KudEblq5L2lwtaSpuWTIxM7fMBtr/un6a8rVZX2ROoeSQp5nbjGr1uJU2B4Ko+OkwP/jf93YaYt
 zcqT8dgHY/aHilitFlQo7xR4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8a57638262eaa005;
	Sat, 26 Dec 2026 15:49:03 +0000
X-Mizu-Trace-ID: 8a57638262eaa005
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 15:48:59 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Li Ruijian <li.richking@gmail.com>, Jason Wessel <jason.wessel@windriver.com>,
 Daniel Thompson <danielt@kernel.org>,
 Douglas Anderson <dianders@chromium.org>
CC: kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
 Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_kdb=3A_fix_NULL_dereference_?=
 =?US-ASCII?Q?in_kdb=5Fsummary=28=29_before_bdev=5Fcache=5Finit=28=29?=
In-Reply-To: <20261226051836.194855-1-li.richking@gmail.com>
References: <20261226051836.194855-1-li.richking@gmail.com>
Message-ID: <04BE6097-56A3-4B5F-8C24-20277E2D9267@linux.dev>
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

On 26 December 2026 05:18:36 GMT, Li Ruijian <li.richking@gmail.com> wrote:
>Running the kdb "summary" command at an early kgdbwait prompt crashes
>with a NULL pointer dereference in nr_blockdev_pages(), because
>kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
>blockdev_superblock.
>
>Calling nr_blockdev_pages() from kdb is also unsafe later on since a
>stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
>totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
>kdb_sysinfo(), and report "Buffers:" as "unavailable" unconditionally.
>
>Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
>Cc: stable@vger.kernel.org

Looks sane now,

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


See how small it is now? Saves backporters time :)


>Signed-off-by: Li Ruijian <li.richking@gmail.com>
>---
>v3:
>- Print "Buffers: unavailable" unconditionally and drop <linux/fs.h> and
>  the blockdev_superblock check (Bradley Morgan).
>- v2: https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com
>
>v2:
>- Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
>- v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
>
> kernel/debug/kdb/kdb_main.c | 15 ++++++++++-----
> 1 file changed, 10 insertions(+), 5 deletions(-)
>
>diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
>index 40c332d2179d..4ea0e835cc63 100644
>--- a/kernel/debug/kdb/kdb_main.c
>+++ b/kernel/debug/kdb/kdb_main.c
>@@ -24,6 +24,7 @@
> #include <linux/vmalloc.h>
> #include <linux/moduleparam.h>
> #include <linux/mm.h>
>+#include <linux/vmstat.h>
> #include <linux/init.h>
> #include <linux/kallsyms.h>
> #include <linux/kgdb.h>
>@@ -2371,9 +2372,13 @@ static void kdb_sysinfo(struct sysinfo *val)
> 	val->loads[1] = avenrun[1];
> 	val->loads[2] = avenrun[2];
> 	val->procs = nr_threads-1;
>-	si_meminfo(val);
>-
>-	return;
>+	/*
>+	 * si_meminfo() calls nr_blockdev_pages(), which dereferences
>+	 * blockdev_superblock before bdev_cache_init() and takes
>+	 * s_inode_list_lock, which a stopped CPU may already hold.
>+	 */
>+	val->totalram = totalram_pages();
>+	val->freeram = global_zone_page_state(NR_FREE_PAGES);
> }
> 
> /*
>@@ -2413,8 +2418,8 @@ static int kdb_summary(int argc, const char **argv)
> 	/* Display in kilobytes */
> #define K(x) ((x) << (PAGE_SHIFT - 10))
> 	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
>-		   "Buffers:        %8lu kB\n",
>-		   K(val.totalram), K(val.freeram), K(val.bufferram));
>+		   "Buffers:        unavailable\n",
>+		   K(val.totalram), K(val.freeram));
> 	return 0;
> }
> 
>


--- Thanks!
