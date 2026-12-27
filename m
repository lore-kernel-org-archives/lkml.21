Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374076;
	b=rCTiyjjDjv5wP3fsOnQ+ENsePP8mtXv5+dnMbILiwY7PL9Fm7hhXZwD5OfeEZQI+fnGB
	 HQbxSDNOyVNOv+yUV5L5gPQuEptKj6ppa/XKlJwh7jI9huh7OiILzMBCskkG0am/3oGdP
	 CzOdYY3vEX96H32XpCJZVQ81EMF4BHUYdyagPE5eE8Qi1I9YSaoZIjFqqizqpw0PoKgd+
	 +CuYFbANxJp8ykPbGyS7gwZT55a9HDXP2amf+JgrpaajNeI9Y+qqETkRsEqS5aAJ5QZVv
	 0JLRORV1CNFcDpYb5NFIb3wcVEMV62HGqw9NHVlQFIwWbvuPgIUgG1e7+fY3ahhHs1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zmgHqxwmBSMQFtXcXKNRnN4h8+psdolVZ2qTQ1ApCyk=;
	b=bAB1OP10wMOsSDkXPzC7lD9elBq9sZ4kOaakew8Pjfr913E4S6mGtfiiGlL22/Ing/2+
	 DniARhK5Y5Ka4hBOHrfi8dE+cbxPjnWtu+Yqul48kVTHV0BVxDEHCqZBN66/L13Rl2sbG
	 D0QJFeiFKKgTP+clx2skcUH2m9Z592Y34lNaXCVE2tIOGeVT7dKCHpdAabUjKakGTcA0Q
	 HTQdVvApw2/Dm8zDjQRGxP4H/X8CCYoX6VH8xc2wX761PJUY1kHHLPyqM1cuZ0rPiBDGo
	 vGhlcvyBk12e5t+YruG0pJNHMpDXVMyjVz+eJmq9v2rAvTqD1R0gT+aL6fpVJVJqf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8MzdF1h;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ECD606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ECD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8MzdF1h
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8646390eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374075; x=1798978875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmgHqxwmBSMQFtXcXKNRnN4h8+psdolVZ2qTQ1ApCyk=;
        b=d8MzdF1htElnAJyw6SNRdJ1kuQzLoJPzBjM2tT3SkUgxzhE9re6QbRGMBF8OjsIa3O
         vSFRrBBZTM8dePio9Llcp+1DRJA3Nz/wANjxu8Szi8pibr4XmzdolnEsESSdHqg0TKv8
         sQU8i6xnysGyGlWl+fZjSeEA+O6OrNpwNV7BDtg7w1pzyOt5d6to5+T6K64ApcQzRAj4
         3frMxI37ISgLpGSNrD1FR+Ryvyc1rdtqQs2IagFt1/iMrBq5tY/XUPCMvCYxK0kmdlVN
         wo2EBcIJN0CcExl7O39fZ0j2e58mh7n6j3ZwaDY4XZh6lxlQl/+u4Je+EWi4hBE/E96E
         nkiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374075; x=1798978875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmgHqxwmBSMQFtXcXKNRnN4h8+psdolVZ2qTQ1ApCyk=;
        b=azkBd+4fa1xoxQ1Hd/R9ffMiPUCvuASOm0Kdc7jaURgmp8Umu9GcoF5EI5ZILxZaEr
         GdogX6h9OmSE3OAkL/mfJf+6D9k6yrBSmdGqq0ZDnQdqtgiXLUlnWMNdt66LhncW/K1V
         wO9tpIcUSUbRligLA6niZKAkzPfQPjLfUND82wDpX8jKNF3RO5fSccBFVNviILZeNwHs
         5mjcPLAWLHSTELrY8QPQW+B3Fd/tlqeBZyRknFCOQI2MeeGj0jcJmJPueya+s8gM4uoD
         yrH2kNaBuAbEPOpqD+wV2koces5ky3itQ8htY4Xo/HAMXVoutTac1rU2FMktT7WOYyus
         TaRQ==
X-Gm-Message-State: AB4q+uFZJ6KZYn9u1lVdNQvfL2STxJ39NRXX6FBJO+SzEkv6QxUZ8Hr/
	lQVi5CirCAQXq8O5TbRfWHayu0sbfoHd2b0E6UoSpV6H+y/xtobS2jyd
X-Gm-Gg: AZFdTZdpOjk5neJPiv9E7rOSyK5Gy8Oh/nliG6HsfUVZZVuVLl8zeTtQnD/yqO9oT0F
	3d+3qOZtDKawo6axD3To5J/Iq2XAF4qradKqoPPeLUxgNphOKa7sZ5dWvQoRTruUbhn/1mr+CK7
	Zp8p8bYDdaQS/ugvDuZxUybebmmGc9dtikibKiugQI47758sWsDXxzEx7C2h8LmLdG6+z39jwqD
	0byV9N4GzKgYOPzdzbC8/7OJ9L5QooNXSHje/Q+d84RIc2Z1TALlNuYKiSPduiR4rzYJ92qvoGh
	akYjFO3Ze5Kv/M8xgnSFx0GrPT5CxBSX3eUrx76rR1iX9yaNoo0oukIay7CcAWUjhTIw2Ycwm1F
	fVgE9urq0dCpqZsVTAe8GG7VzchLyEO5zQxAoW9h5kVrwy95v7/UvXwYeLIgIadVJcWv80J+Ak5
	XK/Wj/BQgZ9Ik3fAA+uUGXTpOoBAp58un32O31b1d/8/Js9RceBeZwW1Q4XW8cUgEBcG7RspsUJ
	qGh6ruTexIjrB5DyTeWWTtSzlQwlQw6LGXztkpPjlrzvN/0lmCCYQo4vPrAOnLmYOnZebckWfkJ
	M4DIEME+LZ6kWolvw5hWA+jIP0XUf696vaaeqER1N7n+v5a9uU0S6YdGkAKirqkyeSOT8ZvCyND
	iTENQJAs6rqO9p1/1014rE/Y9cK0wMZAk38gC2IdR4EfkRZlR4sye4V9ME6HBTiO4y3Rs4HbXUd
	lODHU5VK0v+G7no4uQddidz5PtGNXwBvxbf3k=
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr23825204eec.22.1798374075011;
        Sun, 27 Dec 2026 04:21:15 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:14 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Matthias Goergens <matthias.goergens@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: [PATCH 0/3] mm: fix OOM with plenty of free swap
Date: Sun, 27 Dec 2026 20:21:04 +0800
Message-ID: <20261227122107.169580-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Under memory pressure, a VM using MGLRU can OOM with most of its swap free.
It happens when the host preempts a vCPU that holds something the others
need for reclaim. The others can't make progress, use up their 16 retries
before it runs again and declare OOM. My test guests have nothing left to
kill, so there it's a panic.

I found three ways to get there:

1. A vCPU is splitting a huge page for a swap file and holds the anon_vma
   lock. The others only trylock it and put back every folio they look at.
2. A vCPU has cleared PG_lru on the last folio of a generation and is
   waiting for the lru_lock. The others keep retrying that one folio.
3. A vCPU is moving the only memcg to the next generation. The others see
   no memcg to scan.

I tested with KVM guests with 4 vCPUs on one host CPU, 768 MB of RAM, THP
enabled and a swap file on ext4, running a program that uses more memory
than the guest has. For the table below, the swap file was 2.5 GB, the
patches were behind a run-time switch, and the kernel logged its last
reclaim steps on panic, so that I could tell the causes apart.

Panics on mainline from 23 December (19ccdec18fd3). The time slice is how
long the host runs a vCPU before switching; the default is about 3 ms.

  memcg  slice     no patches   patch 2 only   patches 1+2   all three
  off    3 ms      3 of 45      -              0 of 44       -
  off    20 ms     13 of 30     -              -             0 of 30
  off    100 ms    29 of 30     28 of 30       0 of 30       0 of 30
  on     20 ms     7 of 15      -              0 of 15       0 of 15
  on     100 ms    14 of 15     -              0 of 15       0 of 15

Almost all of these are cause 1. Cause 2 is what hits v6.18.71 with 3 ms
slices: 14 of 15 runs panicked unpatched. With patch 2 alone, 14 runs
passed and one was still going, very slowly, when I stopped it after 420 s.
Since v7.2 reclaim scans for longer before giving up, which mostly hides
cause 2.

To reproduce this, run the following program as the only process in a guest
that shares one host CPU between 4 vCPUs. It exempts itself from the OOM
killer, so an OOM is a panic.

  /* gcc -O2 -static -pthread -o fill fill.c */
  #include <pthread.h>
  #include <stdio.h>
  #include <stdlib.h>
  #include <sys/mman.h>

  static char *mem;
  static long part;

  static void *fill(void *arg)
  {
  	for (long i = 0; i < part; i += 4096)
  		mem[(long)arg * part + i] = 1;
  	return NULL;
  }

  int main(int argc, char **argv)
  {
  	FILE *f = fopen("/proc/self/oom_score_adj", "w");
  	pthread_t t[8];

  	fputs("-1000", f);
  	fclose(f);
  	part = atol(argv[1]) << 17;
  	for (int round = 0; round < 6; round++) {
  		mem = mmap(NULL, 8 * part, PROT_READ | PROT_WRITE,
  			   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  		for (long i = 0; i < 8; i++)
  			pthread_create(&t[i], NULL, fill, (void *)i);
  		for (int i = 0; i < 8; i++)
  			pthread_join(t[i], NULL);
  		munmap(mem, 8 * part);
  	}
  	puts("PASS");
  }

On the host, with a root filesystem that has a shell and fill in /:

  taskset -c 0 qemu-system-x86_64 -accel kvm -cpu host -smp 4 -m 768 \
    -kernel bzImage -no-reboot -nographic \
    -drive file=root.img,if=virtio,format=raw \
    -append "console=ttyS0 panic=-1 root=/dev/vda rw init=/bin/sh"

In the guest:

  mount -t proc proc /proc; mount -t sysfs sysfs /sys
  echo 1 > /sys/kernel/mm/lru_gen/enabled
  echo always > /sys/kernel/mm/transparent_hugepage/enabled
  echo 100 > /proc/sys/vm/swappiness
  dd if=/dev/zero of=/swapfile bs=1M count=768
  mkswap /swapfile; swapon /swapfile
  /fill 1000

That's enough for v6.18.71, which panicked in 3 of 3 runs. For mainline,
give the QEMU threads a time slice of 100 ms, or it will rarely fail. With
that, plain 19ccdec18fd3 panicked in 6 of 6 runs and the patched kernel in
0 of 6. I set the time slice with sched_setattr(), where sched_runtime is
the time slice for SCHED_OTHER since v6.12. A small wrapper for that,
scripts that build the guest and compare kernels, and the delays for causes
2 and 3 are at:

  https://github.com/matthiasgoergens/swapfile-oom-reproducers

With those scripts, plain mainline panicked in 15 of 15 runs with 20 ms
slices and in 15 of 15 with 100 ms, and the patched kernel in 0 of 15 each.
They use a smaller swap file and a different config from the runs in the
table. I haven't checked which difference makes the panic more common with
20 ms. In most of the panics I got with them, at least 82% of the swap was
free. The lowest was 70%, on v6.18.71.

I could only trigger cause 3 under KVM by adding a delay. 80 runs without
patch 3 and without a delay didn't panic (swap partition, no THP, memcg
on). With 10 or 200 ms added in the middle of every fourth memcg move, 60
of 60 runs on mainline and v7.4 panicked without patch 3, and 0 of 60 with
all patches. I saw it once without a delay at that spot, in an emulated
v6.18.71 guest with delays elsewhere. I don't know of anyone who has hit it
in practice.

I also ran the patches exactly as posted, without the switch and the
logging, with memcg on and 100 ms slices: 0 of 30 runs panicked, compared
to 30 of 30 on plain 19ccdec18fd3. Two runs in an emulated guest with
PROVE_LOCKING, DEBUG_VM and DEBUG_ATOMIC_SLEEP were clean. Under KVM,
backports of all three to v6.18.71, plus the fix mentioned below, panicked
in 0 of 20 runs, and the unpatched kernel in 10 of 10.

For performance, I ran 80 pairs of patched and plain 19ccdec18fd3, in
random order within each pair, in the same kind of guest with 3 ms slices.
Patched relative to plain, with 95% confidence intervals:

                                run time               CPU time
  same test, THP disabled       1.009 (0.946-1.078)    1.007 (0.963-1.066)
  same test, THP enabled        0.629 (0.592-0.692)    0.633 (0.588-0.672)

Without THP I don't see a difference, but run times within a pair varied by
19%, so I'd have missed a slowdown of a few percent. That load also never
splits a huge page, so it hardly exercises the wait in patch 1. With THP, 2
of the 80 plain runs panicked and none of the patched ones did; those two
pairs are left out.

The gain with THP comes from patch 1. In 12 shuffled blocks of runs, patch 1
alone took 0.67 (0.57-0.79) of the unpatched CPU time, patch 2 alone 0.98
(0.92-1.16) and patch 3 alone 1.03 (0.87-1.28). On the unpatched kernel,
96% of the pages that reclaim checked were put back because a huge page
split held the rmap lock, only to be scanned again. With the 4 vCPUs on 4
host CPUs, patch 1 made no measurable difference (1.01, 0.97-1.10).

I haven't tested large machines, many memcgs, other workloads or latency.
Patch 1 makes reclaim sleep on the rmap lock at the last three priorities,
so I'd look for latency problems there first. That includes kswapd and node
reclaim, which don't OOM themselves when they give up.

Older kernels need one more fix: from 6.4 on, only one CPU can finish
aging, and the others may give up in the meantime. e348ddb55e8 and
8b730614e59 fixed that in mainline. I have a small patch for v6.18 and
v7.4.

Zhaoyang Huang posted "mm/mglru: force aging the lruvec when min_seq
pinned" in July, for a folio that pinned a generation for another reason.
That was considered too heavy, and Barry Song asked why not simply promote
the folio. Patch 2 does that.

David Stevens posted "mm/mglru: fix cases where the memcg LRU stalls" this
month. Its first patch helps while a memcg waits for another CPU to finish
aging, but it doesn't close the gap that patch 3 is about. The two series
apply together. I haven't tested the combination.

I used AI assistants for most of this work. They traced the three
causes, wrote the patches and the reproducers, ran the tests described
above and drafted this text. I asked them to find the cause of the panics,
to investigate the runs that still failed with the first fix, and to
measure the speed.  I read and edited the fixes and commit descriptions,
and ran the reproducers and tests.

Matthias Goergens (3):
  mm/vmscan: wait for a contended rmap lock before giving up on reclaim
  mm/mglru: don't let a page held by another CPU pin its generation
  mm/mglru: wait for a memcg that is changing its generation

 include/linux/rmap.h |  4 ++--
 mm/rmap.c            |  5 +++--
 mm/vmscan.c          | 40 +++++++++++++++++++++++++++++++++++++---
 3 files changed, 42 insertions(+), 7 deletions(-)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
