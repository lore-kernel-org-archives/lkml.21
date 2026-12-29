Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798557160;
	b=KO7hlsiWY/KAzWueVdPyDhSBZFUGUCnWf0frMmngs5o1hkeb8PRKXNpq/n64FQi9CUMn
	 ttm2ba2NusYfWWVu2b8sBiSjjfhTB02LZOQSyTrRh9awHZVjPzqh/piyAPw/9j047e5dB
	 rJraTd8PiwS0AleZTtrD/h0XScp8wNm5LSQXW51RQQkGKtzPqU+IZ88HylcrRDbHyHxjl
	 MZJHBx8Rga61uXlUxvIfPcc3gKx4RgoensOQHYlYljB4IjTTXWGdgV7wbtZo8b/DvILVK
	 UR2kiCDHysvTHQxMlMyfvaeIWz7I/qjXjAj0Od0d7itmDaYXXAlkUYp7JSnK6Nb4sBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=23i/4xdEDox/BUgdGp75UeR/HymEe82vtvxUqotgkDc=;
	b=mi5QdZZmxXs95ENSmyCOr580stE9csfTRfBOHdq9OIWoWE0aS1ZI+1rVhqKHgp6GXLa5
	 2al+CNANV+TWbEkA27FTfY9zkThcoA6slZLVM+mXKCIelETrQaiByvbITba0E7/p+oWRX
	 nrtMBAag2u7IfMSsCauPP/voZ2b7YcoCf+zipilOjy6nzAdJgcBWPoadsDCPlG47AyqFT
	 +JNMH5AQ7F8bvdU/liRjOLP2fYC9QM2h+AjJM03/1AUuBZNn/UFLDK0JF2027x/ouPBno
	 sbi4zpy1gfLfyCUmVmi7WiJ0uDhAsLXWleR6nRX1asxPcxHIcC3LCpvmhhgvo6SLE/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/6k/s7n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2807C606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/6k/s7n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798557159;
	b=QM1gSta+xngCHxLOmHxN0hR/s7oMRqV5anbqZdgBpaKsGW8nq5NoCzHyKE/WBTnmUjFJ
	 C1SRs1S2Vm0Ham4p41msrxqKEzfoIb3HmI85VbxtvvbEw+Vh3KhQ/o9UN9FD7t3W/zHqQ
	 5zSDdoWRtTqnW+Gec/IeQibCgpjzDejIbpdtTBy/uzFiJpvRGO8qvOnwCjHB31/jyLB+T
	 EsoyF6b9r1qKtyMtPlRc3LpS0bx62Mvd9czWkHhzQfcucTnhGsO0n84CX/Dhz2LKnJNYt
	 OUOFVxvrj0elBdOAzljxQpLy9cvM56OTa2RYfTepS6iNsMw3DCx7py21kjFgnXyda/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798557159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=23i/4xdEDox/BUgdGp75UeR/HymEe82vtvxUqotgkDc=;
	b=ZvMr7oTcHoqZ2DPZfG+nTDpopfaADW44NQxugkPWzhrKiV3RIisPwFGd4LEAEC1247XL
	 gFAPdxO1cVAgtk4YuOf+3YGrwe/2Y8yODUlXjjVVpoOT69O2zUEcIGj+U+TOr4Z+Tfapj
	 MpYxGSwK/UYJ5uFaM4FSFjvmV0sLu6O3XgJjV823ZGm30BiwQslkzp9uhYmjhCd4e1qHB
	 aGRhB2h1zscjNxsEP9HRbiLnk8HqNMJHrm4W8Qok+pTQQZzKrzZMkEX4godWPMdbbIZ5q
	 K6oVdMRHow5SaCXX6jPF7e4JdcCLjjMp1dLeUvx56/VwISr3ZgoJR6DE+LRBRr3kmMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09FA01F000DA;
	Tue, 29 Dec 2026 15:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557159;
	bh=23i/4xdEDox/BUgdGp75UeR/HymEe82vtvxUqotgkDc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=F/6k/s7ny0zZ6TOdEsMKUdnL55A+8q43WxfkSO5/OgY1L0PzjaiMf9WUy+ZwxMwjA
	 HHHNPYIb7ruQviMOlZG4jpHxjGFVJrNRlkiki8L1cOiMd5zBGF5Uc/V968nYp+UUIh
	 CsmQVljOs1LaZoQOS4NwcuPccRb0M7xcymIUjpRYr8oWyrgJ6DoVtYmxDOSV1B6dmB
	 EK0LkggSNDyWpDQWvIZvn9Ypt8laEICiYcDA5zcFm0hS9zszZ5sirGa2VMjnOBQYWj
	 82rrR3fqgtNQRZMoBPX8jkfybtI8tZexZ2BehhozdbGEARWoMZ1DOl757ETFUlhrUC
	 3sfE18urcIphg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E6D35870D;
	Tue, 29 Dec 2026 15:12:38 +0000 (UTC)
From: Ivan Bush via B4 Relay <devnull+zzallirog.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 17:12:38 +0200
Subject: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOXNM2sC/yWMyw5AMBBFf0VmrQklXr8iFtVOGRGkLZGIfze4u
 5N7ci7w6Ag9NNEFDg/ytC4MaRyBHtUyoCDDDDKRRSplLYKiWWyKj9JkvKrIa6uB/c2hpfNrtd3
 Pfu8n1OENwH0/kql3zm0AAAA=
X-Change-ID: 20261229-tail-page-7d33338649fc
To: Vlastimil Babka <vbabka@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
Cc: Ivan Bush <zzallirog@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798557157; l=5220;
 i=zzallirog@gmail.com; s=20261223; h=from:subject:message-id;
 bh=taS1dsCp1aduDdWfb/IhIFe1jWGaLMIsm+cZswk+qK4=;
 b=UXBzsUhqFxrHmomrbwt5v5hD9VSDuOj1TKoa0Aku909VJVsWUUaJl93PXYYSIXg9d4GDlZsM9
 LVERaf+Uej/ClpRp7L1djQ4/mCZfnKgEZWDabGr/RkYCIG53/bMlSQm
X-Developer-Key: i=zzallirog@gmail.com; a=ed25519;
 pk=lZz+81R9r898iMEbjgrAixZS1qFnOWjDZHnIMbutqi4=
X-Endpoint-Received: by B4 Relay for zzallirog@gmail.com/20261223 with
 auth_id=1972
X-Original-From: Ivan Bush <zzallirog@gmail.com>
Reply-To: zzallirog@gmail.com
Content-Transfer-Encoding: 7bit

From: Ivan Bush <zzallirog@gmail.com>

Freeing a compound page calls free_tail_page_prepare() for every tail
page, which is 511 times for a 2 MB folio. The function has one call
site, in __free_pages_prepare(), but that one is inlined into four
callers, and gcc 16.2 keeps free_tail_page_prepare() out of line. For
all tail pages but the first three it only runs a few instructions,
with page checks enabled (init_on_alloc=1 does that) and without them.

With Safe RET, the SRSO mitigation of AMD Zen 1 to Zen 4, every return
is mispredicted by design, so the loop spends most of its time on
these returns.

Mark the function __always_inline, like __free_pages_prepare() which
contains the loop.

MADV_DONTNEED on faulted anonymous memory in a guest on Zen 4 with Safe
RET, CPU cycles per folio, median of 12 boots per kernel. The change is
the median over pairs of boots, with its 95% confidence interval:

                           before    after    change
  2 MB,  init_on_alloc=1    21440    11654    -45%  [-48, -44]
  2 MB,  init_on_alloc=0    15968    10441    -36%  [-44, -34]
  64 KB, init_on_alloc=1     1804     1492    -18%  [-19, -16]
  64 KB, init_on_alloc=0     1607     1433    -11%  [-17,  -7]

There are 511 fewer branch misses per 2 MB folio. A whole cycle of
fault, clear and free gets about 4% cheaper with init_on_alloc=1 and
stays within the noise without it. With spec_rstack_overflow=off the
difference between the builds is within the noise.

The kernel text grows by 1.6 KB.

Signed-off-by: Ivan Bush <zzallirog@gmail.com>
---
Found, written and measured with the help of an AI coding assistant
(Claude).

The cost of a return from a small function under Safe RET was shown by
Kiryl Shutsemau in "x86/mm: Remove the zapped-entry checks"
(https://github.com/linux-mm/linux-mm/pull/6030).

Moving only the is_check_pages_enabled() test into the loop gains nothing
with init_on_alloc=1, because the checks are enabled then and the call
stays.

The gain for 2 MB folios repeats in two more builds: -49% with all
functions aligned to 64 bytes, and -43% with a config based on
x86_64_defconfig. The 4 KB fault and zap paths, fork and exit, pipe and
loopback TCP show no slowdown. Filling new slabs with small objects is
1.4% slower [0.7, 2.2] in one code layout and unchanged in the other;
aligning the functions of the unpatched kernel moves it by 1.3% as well.

As a cross-check, a test kernel can bring the out-of-line call back at
run time, so both forms run in the same boot and the same code layout.
There the calls cost 10850 cycles per 2 MB folio with Safe RET, and 1690
cycles (16% of the free, 0.4% and within the noise for the whole cycle)
with spec_rstack_overflow=off.

Setup: Ryzen 9 7940HS, QEMU/KVM guest with 2 pinned vCPUs, "Mitigation:
Safe RET", gcc 16.2.1, the config of a distribution kernel without
modules. Boots of the kernels were interleaved in random order.

Built without new warnings: x86 allmodconfig (objects under test),
allnoconfig, tinyconfig, i386, W=1; arm64 and riscv defconfig with clang
(mm/page_alloc.o). With DEBUG_VM, DEBUG_PAGEALLOC and PROVE_LOCKING a
tail page with a corrupted ->mapping is still reported. The mm selftests
split_huge_page_test, khugepaged, madv_populate and transhuge-stress
give the same results before and after.

This small program goes from 4277 to 2134 ns per folio here (median of
10 boots):

  /* gcc -O2 repro.c; prints ns per 2 MB folio freed, needs THP enabled=always or madvise */
  #include <stdint.h>
  #include <stdio.h>
  #include <sys/mman.h>
  #include <time.h>

  #define SZ (2UL << 20)
  #define N 128

  static double now(void)
  {
        struct timespec t;

        clock_gettime(CLOCK_MONOTONIC, &t);
        return t.tv_sec * 1e9 + t.tv_nsec;
  }

  int main(void)
  {
        char *p = mmap(NULL, (N + 1) * SZ, PROT_READ | PROT_WRITE,
                       MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
        double t, best = 1e18;

        p = (char *)(((uintptr_t)p + SZ - 1) & ~(SZ - 1));
        madvise(p, N * SZ, MADV_HUGEPAGE);
        for (int r = 0; r < 50; r++) {
                for (int i = 0; i < N; i++)
                        p[i * SZ] = 1;
                t = now();
                madvise(p, N * SZ, MADV_DONTNEED);
                t = now() - t;
                if (t < best)
                        best = t;
        }
        printf("%.0f ns\n", best / N);
  }
---
 mm/page_alloc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index eb64be8f8..dfea6aabb 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1106,7 +1106,8 @@ static inline bool is_check_pages_enabled(void)
 	return static_branch_unlikely(&check_pages_enabled);
 }
 
-static int free_tail_page_prepare(struct page *head_page, struct page *page)
+static __always_inline int free_tail_page_prepare(struct page *head_page,
+						  struct page *page)
 {
 	struct folio *folio = (struct folio *)head_page;
 	int ret = 1;

---
base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
change-id: 20261229-tail-page-7d33338649fc

Best regards,
--  
Ivan Bush <zzallirog@gmail.com>


