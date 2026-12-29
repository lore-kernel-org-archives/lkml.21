Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550182;
	b=t89QDwCFOCJzhKlLopceg3k5qnCl9JaDdkxTbZo0mXViyZkinLWAziZfTBuHfi/C6s4u
	 gCMcbExXcihtMZqezM9h76431sUWb3K2XVEKbgH+AedT7PCC2kzkHhLyJf4DxVzo1CcmH
	 FqdX0lp7edXPfzbHlEDYDTsGrbxAXOMvhdYlRR5kiv2r2XyUsfwGEnx3Ur/QArFTaGceL
	 Xyzr0NuffGjsUzd3mlvOhRfQosyb9XxXkKhtwge2ifeV1QPUqKGSpE13heW2xjsXxym9m
	 By/G1t1JetJyfBuZ61gjHjMSj1G1+9aOtuKGU8Mh4AjJR0xvqnJ1nW65AW7unB3M9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yaYoXj881DpmBqLIGLLIMqA0uluU/A6+2nkgNnyZjSc=;
	b=wLtnybcyMQJekUXy6CtClsa88AXnqNRjDcDvhDMmHabhwV80D783v4gxKLtQ6UEWqS0s
	 luLGLRmx8jHiO9xRwVPYB5ewF99GB66N+TRB6UCM43oO/TYwW2k8tag0MEso/dDbmzmfC
	 /LKAx1aaIqOSVjAN3CIFbXYqjigObY7OR5QQpEujMZm10PToGBlHRPdjhVUdT75hZRo9a
	 c5v8XKkMoKYgaG44l3HpT0gRgv9jHau1e9rx//13FRu5e2RO9IA3EnwZXbuOsoV6B1ZIg
	 EeZMjKEjTB4ClGYZ3xYQPPZlsmsi1Hfp5sjmnJRYwhGjSOE0sap8yyqaTkFrwG9NY5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aKm7m/GD";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FDE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKm7m/GD
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2378077b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550181; x=1799154981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaYoXj881DpmBqLIGLLIMqA0uluU/A6+2nkgNnyZjSc=;
        b=aKm7m/GD3O05tNLwyMSmRG0QuUK966NUgOb3F+wUCh/4WUI6Cccg7DXVQHvLWYc4g0
         REc5zxPIzYapDw8NFXcrLlCcakeCSQD5SqJG/7rvTgyv2Xl6TOZt74/gPC9UYYkY2NKw
         n1H1WQYzybZEC2J8D1EMvAXo1Rwdl63gOf/8ktKznmpmdVuG9rN1hvvJvHaO1LpkGdRy
         sTWRMdcyKjk7BvywDQpA/lPy+E6IOgbZvUD/8owspE9OknKoTbbVu5tZ1D7+0GTJhqS2
         ghtBqUtdRsdlS+IxeZmspGUiURAAau6VJ67wJzQW5FKAT3xCF652EgUdO9AZc+57PHJD
         H08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550181; x=1799154981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yaYoXj881DpmBqLIGLLIMqA0uluU/A6+2nkgNnyZjSc=;
        b=p/v4o+aMqFmLKd4/4CQvtFz5nnYPqBNQ9I/vyzZTMPktTYhQdiPOvLi6H3HgwsRroh
         Hli0/tDDBTQTpw+1ejZONB8FNrwYwLskoNyiHdes/Fz20enitelCjKbv6/MSmGcimIJH
         QVqsvk+nH5DS8fMKB6N5MK0W3JQ5FmoZcTnj0SuQX5+EfjrWDFaeFrlJy6L0Nds/Wpxn
         yNyX4Ux9iIS5mOPNL1jgsjocgAaZhszp/ERkjhe73VkJ8Z0uIZObKKW/A9FzzJGMXP0G
         cI6jwq7Vmn29C2emphBu3BPXO6beacY8AAkladalbCyNHxjGZwsdcWncnA+cXlM7Jr5u
         Y7nw==
X-Forwarded-Encrypted: i=1; AL+hErEOM9KyswZ9cbRHXjWoSbjB+pTPeUiVhX6p6dBNb3Xp8gAdDPkw6edyxgoA59F4oy8dlPorSFBy6lIVzL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS+wH1qw4AdXnqu6eS4o4eplIgv8G1wpjaBBJ+8vGfvdq6WEKP
	CUviaOqd3cnsfbiDGqtdV+OQNPnpkSiDRkkjCKSi8gcnAuL5krwoEINQhQGKEI55ziG8Qw==
X-Gm-Gg: AZFdTZfAtMB+9WrEpZvBlr4Spu/+Q5IiwBlhKJGBd9xT24zFGCfXXjL9kEydZr3+NFu
	llt6puURILUanGnh1MBi/itbTYlMqGEpS2T3/ZlnvJBgxv2CP6h/nne916GT+0vQ+V56iZgPyr3
	hkILfK7HJGsQ4jcCNuUs/MRJV/akt+MzfsHEPVjvtDeb5I/twWb4GNPo3q1NCdvJ6fVl3kzDaKw
	bnZcMjhua75HJbklJATEIoKv79vOiIPLyiAypZRvho4/p7OR7cAUIxJdaE1ruNCJ+9I9vZLIGT8
	M6rdMcQtQGYlCWliKziCxxCD8ePuHCTlVRq+C9TmbBzIasUljz+96oTlQJ4HGZd+5oay4zJTFE2
	WVJUBUNGreArKmb04pwpZgJM1aQfILaZx5d3wDCK+fPw0U/IcWEfmZBU/GbqHYDdVHAnJz09LsJ
	b2MJPHAOnwXtZgd+dU1sJUVMCqsmTvJ1B0Tj7UB+9P7eXAABKLQgFyh9TQLVMSR3B5MuT/QVTvy
	jHXYvNCnU7wHPW3Ed6Cb1A9jPkVjy+iUeiilY/NptdMCeWGXeZZ4/ZJcRUL5offz0kaWq/gYViE
	+tJdsl3iibA0GF96rJjVfIyc4+K+viBIeYrOt9e8bB2JSw9jd7BNoPnmbfmzJ9D9davv+7+riEi
	x5do56UHqIJVoFD+tmMjGRSno+q+Btcmqasj2mdRwGebVtU5B0IrSIsIZOP6OWD1umxrTtP+ldV
	zC7TgyIMIBZxqZHmp/OB1hKr0P2BJE+/JwDN4=
X-Received: by 2002:a05:6a00:4219:b0:8e2:1c28:59b4 with SMTP id d2e1a72fcca58-8f274de9b80mr18307743b3a.28.1798550181234;
        Tue, 29 Dec 2026 05:16:21 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm22469388b3a.32.2026.12.29.05.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:16:20 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: liuxiang.277@bytedance.com,
	akpm@linux-foundation.org
Cc: ridong.chen@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	david@kernel.org,
	ljs@kernel.org,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Date: Tue, 29 Dec 2026 21:16:15 +0800
Message-ID: <20261229131615.559130-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229070153.2580621-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org> <20261229070153.2580621-1-liuxiang.277@bytedance.com>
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

Hi Xiang, hi Andrew,

On Tue, 29 Dec 2026, Xiang Liu wrote:
> So I still lean toward restoring the pre-664208a30604
> invariant here, and treating any special handling for readahead folios
> as a separate topic as Barry suggested.

I agree, your patch is the right fix. There's one more reason for it that
nobody has mentioned yet: with locked folios at the tail, the kernel can run
out of memory while plenty of clean page cache is left.

Andrew, readahead that never gets used costs some performance when it goes
through the list again. But leaving locked folios at the tail can get
processes killed.

If the locked folios at the tail add up to 32 pages or more, every scan of the
inactive list isolates the same ones and puts them back. Direct reclaim makes
no progress, and after 16 rounds the kernel declares OOM. One 2 MB folio is
enough if nobody else isolates it in the meantime.

The script below shows it on an unmodified kernel with the classic LRU. It
starts eight reads of 2 MB from a slow disk (dm-delay), and then dd reads a file
larger than RAM. With "vm" the whole VM runs out of memory. With "cgroup" it all
happens in a cgroup with memory.max=64M.

Runs that ended in an OOM kill, in emulated guests (QEMU without KVM), in
shuffled order:

                               unpatched   your patch
  v7.4, whole VM                12 of 12      0 of 12
  v7.4, cgroup                  12 of 12      0 of 12
  mainline, whole VM            12 of 12      0 of 12
  mainline, cgroup              12 of 12      0 of 12

Mainline is ec4bfec84a86 from 28 December.

I first saw it without a slow disk, with four threads reading a mapped file
larger than RAM. With 4 vCPUs on one host CPU and 100 ms time slices, 26 of 400
KVM guests panicked, and 0 of 400 with the same check as in your patch. Half of
both had other patches of mine applied, which made no visible difference: 12 of
200 panicked with them, 14 of 200 without.

In all 26 panics the last folio on the list was a locked, unmapped 2 MB folio.
In 4 of them it was still being read in. In the other 22 it was already
uptodate, which fits khugepaged: it adds the new huge folio to the LRU list
before it unlocks it, without an extra reference, and if it gets preempted
there, reclaim is stuck behind that folio.

664208a30604 is in v7.4, so I think the fix should go to stable, too. Could you
add this to your v2? Please use any of the results above for the changelog.

Cc: stable@vger.kernel.org # 7.4

Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>

Matthias

repro.sh:

#!/bin/sh
# Run as root in a throwaway VM with 768 MB of RAM: sh repro.sh vm|cgroup
# Needs CONFIG_DM_DELAY. The files are sparse and take no space.
echo 0 > /sys/kernel/mm/lru_gen/enabled
truncate -s 16M slow.img
truncate -s 1500M big
loop=$(losetup -f --show slow.img)
# Reads from this disk take 5 minutes, and their folios stay locked until then.
dmsetup create slow --noudevsync --table "0 32768 delay $loop 0 300000"
slow=/dev/$(dmsetup info -c --noheadings -o blkdevname slow)
gcc -o hugeread hugeread.c
if [ "$1" = cgroup ]; then
	mkdir /sys/fs/cgroup/t
	echo 64M > /sys/fs/cgroup/t/memory.max
	echo $$ > /sys/fs/cgroup/t/cgroup.procs
fi
./hugeread $slow &
sleep 3
dd if=big of=/dev/null bs=1M && echo "no OOM"

hugeread.c:

/* Start eight reads of 2 MB, each into one huge page of the page cache. */
#include <fcntl.h>
#include <signal.h>
#include <sys/mman.h>
#include <unistd.h>

int main(int argc, char **argv)
{
	int i, pid[8], fd = open(argv[1], O_RDONLY);
	volatile char *p = mmap(0, 16 << 20, PROT_READ, MAP_SHARED, fd, 0);

	madvise((void *)p, 16 << 20, MADV_HUGEPAGE);
	for (i = 0; i < 8; i++)
		if ((pid[i] = fork()) == 0)
			_exit(p[i << 21]);
	sleep(1);
	/*
	 * A page fault holds a reference to the folio it waits for, and that
	 * keeps the folio away from the tail. The reads go on without it.
	 */
	for (i = 0; i < 8; i++)
		kill(pid[i], SIGKILL);
	pause();
}
