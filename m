Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309954;
	b=5e1y2dsdb7C47qH1/p1QcuFgF50TmtoPAKC0Y3AnvvHCVLEEzFFxZ6nZl1zcb0vHD0yR
	 MM3s3/EN8hB88HvRpVRblUYSqLb6j9uInfAgd110X1z+vSft52OULgSNruD4IvzUs8n5I
	 ypi80gsbBUCqNQiZESc1FJHqIaW7k8sbkoa2dtFy/aUX2GzVImpfcab0ivxC3A2WtC2yR
	 Ys7uHrYggNV6IQ9yWLzXswDKD+hf/ha8qt5m4kki57Jv77K4MFIcI2I+VCdECAhVRthvR
	 OrJB9tctCmYjppt3HphOYPJin/B/qj2A5NuCdkDO+BX3ikMiz0wRvJ5zRPiGVuWHhRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309954;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q5+H3hbd7pK57BinK/+yjuAq0NOXuPck0altgtsehVI=;
	b=EkH56oquw87wjlXJaMlx/NAzA1d9R3j1p1FtqoRses8cCtn6w2RXQS6DWRS+WwlIEvz+
	 ufdsfIb17RMFBHnExrI8YPbzVKOf902oa8E7/i3Hqh/5EAbqEM6VH/eXhl1cPVowZT71b
	 RUNx4KLk5jCH7+bmvYYtQ/jws80B4MRhn4y+yDjed9eQUct0u6+lB7rijTsiTt5pmlnPY
	 8R927Oj0oez2rgTOYOqFK1bSAmFiTw3Jmb05sS1cUalwQH6g88yKH1sereMPD55s4HrJ7
	 pebeP3dASbgA159RuR+cUMP9go7f5WnrhQg6abS3loizSAWr61akTc4fGX5A1BWWqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g+pDDwuV;
	arc=none smtp.remote-ip=91.218.175.98
Received: from out-98.mta0.migadu.com (unknown [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FA3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g+pDDwuV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OlhiDDsnO3Rr1No3hzEZRaWSBY0DcM4nb9JNOGMujzs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798309951; v=1; x=1798914751;
 b=g+pDDwuVghv3c6E8vZOH+CyHleFRuwwFODR4aGfD31QWMPZ0m1HNX/NNg6lO7KfGn+PcRngE
 JrexN8b/YulWtRnVit058G0HKzsp49vz2UKJ7ZMJ3QVsf/7MmxF3T6seAZldG7Yk9DDJI/N1nxK
 tap9MvhOeluJwW/856bd5MFs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d37f4fd6783cf62;
	Sat, 26 Dec 2026 18:32:31 +0000
X-Mizu-Trace-ID: 8d37f4fd6783cf62
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 18:32:28 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Daniel Thompson <daniel@riscstar.com>, Li Ruijian <li.richking@gmail.com>
CC: Jason Wessel <jason.wessel@windriver.com>,
 Daniel Thompson <danielt@kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
 Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_kdb=3A_fix_NULL_dereference_?=
 =?US-ASCII?Q?in_kdb=5Fsummary=28=29_before_bdev=5Fcache=5Finit=28=29?=
In-Reply-To: <ay_5E7RFiSxsN6DV@aspen.lan>
References: <20261226051836.194855-1-li.richking@gmail.com> <ay_5E7RFiSxsN6DV@aspen.lan>
Message-ID: <7E60F28B-1BFD-43C7-9DE2-DB1290033859@linux.dev>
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

On 26 December 2026 17:27:47 GMT, Daniel Thompson <daniel@riscstar.com>
wrote:
>On Sat, Dec 26, 2026 at 01:18:36PM +0800, Li Ruijian wrote:
>> Running the kdb "summary" command at an early kgdbwait prompt crashes
>> with a NULL pointer dereference in nr_blockdev_pages(), because
>> kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
>> blockdev_superblock.
>>
>> Calling nr_blockdev_pages() from kdb is also unsafe later on since a
>> stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
>> totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
>> kdb_sysinfo(), and report "Buffers:" as "unavailable" unconditionally.
>>
>> Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Li Ruijian <li.richking@gmail.com>
>> ---
>> v3:
>> - Print "Buffers: unavailable" unconditionally and drop <linux/fs.h> and
>>   the blockdev_superblock check (Bradley Morgan).
>> - v2:
>https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com
>>
>> v2:
>> - Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley
>Morgan).
>> - v1:
>https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
>>
>>  kernel/debug/kdb/kdb_main.c | 15 ++++++++++-----
>>  1 file changed, 10 insertions(+), 5 deletions(-)
>>
>> diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
>> index 40c332d2179d..4ea0e835cc63 100644
>> --- a/kernel/debug/kdb/kdb_main.c
>> +++ b/kernel/debug/kdb/kdb_main.c
>> @@ -24,6 +24,7 @@
>>  #include <linux/vmalloc.h>
>>  #include <linux/moduleparam.h>
>>  #include <linux/mm.h>
>> +#include <linux/vmstat.h>
>>  #include <linux/init.h>
>>  #include <linux/kallsyms.h>
>>  #include <linux/kgdb.h>
>> @@ -2371,9 +2372,13 @@ static void kdb_sysinfo(struct sysinfo *val)
>>  	val->loads[1] = avenrun[1];
>>  	val->loads[2] = avenrun[2];
>>  	val->procs = nr_threads-1;
>> -	si_meminfo(val);
>> -
>> -	return;
>> +	/*
>> +	 * si_meminfo() calls nr_blockdev_pages(), which dereferences
>> +	 * blockdev_superblock before bdev_cache_init() and takes
>> +	 * s_inode_list_lock, which a stopped CPU may already hold.
>> +	 */
>> +	val->totalram = totalram_pages();
>> +	val->freeram = global_zone_page_state(NR_FREE_PAGES);
>>  }
>>
>>  /*
>> @@ -2413,8 +2418,8 @@ static int kdb_summary(int argc, const char
>**argv)
>>  	/* Display in kilobytes */
>>  #define K(x) ((x) << (PAGE_SHIFT - 10))
>>  	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
>> -		   "Buffers:        %8lu kB\n",
>> -		   K(val.totalram), K(val.freeram), K(val.bufferram));
>> +		   "Buffers:        unavailable\n",
>
>What is the purpose of reporting that Buffers in unavailable?
>
>I don't see how telling the user of the debugger that buffers are
>unavailable will help them. It seems to me more like it will
>make them waste their time trying to figure out what they must
>do to make them available again.

I talked to him about that in v2, he probably thought he "must" keep some
sort of the check, but I don't find much of a point in it

>
>
>Daniel.
>

--- Thanks!
