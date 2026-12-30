Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612332;
	b=3+g9l7XaLsXgQ7tEMloyRSnUAyMb+eSpUNa3n4S+ha27u1avMdJqHIMGmdIJ+Ogss+S4
	 KwmijspDMasU8M5vaQkZ9t3bfJfCqOayqnS8xjOqTtxWltC6+MmpPs8O+lXFCv7ZC6gXH
	 r8+p3lqlp3JQTVHKdirKK9jWR4IqFT9NUceFQO+BfWx1jmm0xOI2VJa2ugs1HMtTZXUhP
	 A1urT4JLUxtHSrIhyPZZdayKAXJJc+oyoEsOnlimL/nXGGXfDxVsDnSMjGN0DU1G356bm
	 R3A8Zt0cShWfRgbsLsojipdTfUV38rDo9LDlKNBxOydZJfov7WPgnc0wlzSCwVZtB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612332;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:From:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FSbSB4sFfcHqT/r8qHBLzVztUcTtcvwhqAJZwMHJo+o=;
	b=Fp+MXrVokFSwldL0vZhunDc9e7lmWLpGl64AXqPG/fGAGgWXKGQYq0N+6od68vSqr4Lo
	 RgaPKut74Bi65p5YXeKK4K7QOpePurnjR3wNSOs6gdU6dV8qtCfFqYvIcY2c2vO547NmL
	 ZI/2O+BaVzUDNffWk0p1ZXsnAEigHuK2XXBK+mVnWnCFW9vpnEwIoFAdJgyabvlbH0+iR
	 J563ODrqqSGnxNvvFNkZjwZex0DOMOf6TDkObJ95UTMvCuiIs67/8mNF4c6GU6/C7Sy1O
	 aA42WDDCKylI/heTUn2OTkQcXUtETmCJRXqEB+gmFGdKPdgo1/Bi2KHJDW3+bIqiEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OpJtlqjt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD9A2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OpJtlqjt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7727143D;
	Tue, 29 Dec 2026 22:32:06 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C27453F632;
	Tue, 29 Dec 2026 22:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798612329; bh=mJp08mtYnc0T97yo1lE564brAC9ZfbAy2ICPz4aZjKs=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=OpJtlqjtuzUV/hk2aFNhL5RKx4k1I44iE5otA7F+zSZnENn0tNXoT3qGo7Ns0X2Sv
	 uT2nX2yQhsoCd/0MjR2VMtisgSV8YwaJ+j5PS4+8MOxNWzeiIu3aO35teknm6nl7qK
	 2HCmQ7JLgT5oG3KjW+GPR8mfRJuMkd0x7wv8Ddyo=
Message-ID: <1ad40d99-e616-4a7c-bfa7-7ba9d91092b7@arm.com>
Date: Wed, 30 Dec 2026 12:02:04 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
To: zzallirog@gmail.com, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan
 <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
From: Dev Jain <dev.jain@arm.com>
Content-Language: en-US
In-Reply-To: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 8:42 pm, Ivan Bush via B4 Relay wrote:
> From: Ivan Bush <zzallirog@gmail.com>
> 
> Freeing a compound page calls free_tail_page_prepare() for every tail
> page, which is 511 times for a 2 MB folio. The function has one call
> site, in __free_pages_prepare(), but that one is inlined into four
> callers, and gcc 16.2 keeps free_tail_page_prepare() out of line. For
> all tail pages but the first three it only runs a few instructions,
> with page checks enabled (init_on_alloc=1 does that) and without them.
> 
> With Safe RET, the SRSO mitigation of AMD Zen 1 to Zen 4, every return
> is mispredicted by design, so the loop spends most of its time on
> these returns.
> 
> Mark the function __always_inline, like __free_pages_prepare() which
> contains the loop.
> 
> MADV_DONTNEED on faulted anonymous memory in a guest on Zen 4 with Safe
> RET, CPU cycles per folio, median of 12 boots per kernel. The change is
> the median over pairs of boots, with its 95% confidence interval:
> 
>                            before    after    change
>   2 MB,  init_on_alloc=1    21440    11654    -45%  [-48, -44]
>   2 MB,  init_on_alloc=0    15968    10441    -36%  [-44, -34]
>   64 KB, init_on_alloc=1     1804     1492    -18%  [-19, -16]
>   64 KB, init_on_alloc=0     1607     1433    -11%  [-17,  -7]
> 
> There are 511 fewer branch misses per 2 MB folio. A whole cycle of
> fault, clear and free gets about 4% cheaper with init_on_alloc=1 and
> stays within the noise without it. With spec_rstack_overflow=off the
> difference between the builds is within the noise.
> 
> The kernel text grows by 1.6 KB.
> 
> Signed-off-by: Ivan Bush <zzallirog@gmail.com>
> ---

I could get approx 16% improvement on an arm64 machine with this patch,
with init_on_alloc on. I did not see a regression with 4K folios. The
kernel text increased approx by same amount you mention. So:

Tested-by: Dev Jain <dev.jain@arm.com>


Interestingly, with init_on_alloc on, I also get approx 6% improvement with
the following change, without increasing kernel text (there is obvious
improvement with !init_on_alloc, which I didn't check):

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..8c8095807e9e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1096,10 +1096,6 @@ static int free_tail_page_prepare(struct page *head_page, struct page *page)
 	 */
 	BUILD_BUG_ON((unsigned long)LIST_POISON1 & 1);

-	if (!is_check_pages_enabled()) {
-		ret = 0;
-		goto out;
-	}
 	switch (page - head_page) {
 	case 1:
 		/* the first tail page: these may be in place of ->mapping */
@@ -1377,8 +1373,15 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 		for (i = 1; i < (1 << order); i++) {
 			struct page *tail_page = page + i;

-			if (compound)
-				bad += free_tail_page_prepare(page, tail_page);
+			if (compound) {
+				if (!is_check_pages_enabled()) {
+					tail_page->mapping = NULL;
+					clear_compound_head(tail_page);
+				}
+				else {
+					bad += free_tail_page_prepare(page, tail_page);
+				}
+			}
 			if (is_check_pages_enabled()) {
 				if (free_page_is_bad(tail_page)) {
 					bad++;




> Found, written and measured with the help of an AI coding assistant
> (Claude).
> 
> The cost of a return from a small function under Safe RET was shown by
> Kiryl Shutsemau in "x86/mm: Remove the zapped-entry checks"
> (https://github.com/linux-mm/linux-mm/pull/6030).
> 
> Moving only the is_check_pages_enabled() test into the loop gains nothing
> with init_on_alloc=1, because the checks are enabled then and the call
> stays.
> 
> The gain for 2 MB folios repeats in two more builds: -49% with all
> functions aligned to 64 bytes, and -43% with a config based on
> x86_64_defconfig. The 4 KB fault and zap paths, fork and exit, pipe and
> loopback TCP show no slowdown. Filling new slabs with small objects is
> 1.4% slower [0.7, 2.2] in one code layout and unchanged in the other;
> aligning the functions of the unpatched kernel moves it by 1.3% as well.
> 
> As a cross-check, a test kernel can bring the out-of-line call back at
> run time, so both forms run in the same boot and the same code layout.
> There the calls cost 10850 cycles per 2 MB folio with Safe RET, and 1690
> cycles (16% of the free, 0.4% and within the noise for the whole cycle)
> with spec_rstack_overflow=off.
> 
> Setup: Ryzen 9 7940HS, QEMU/KVM guest with 2 pinned vCPUs, "Mitigation:
> Safe RET", gcc 16.2.1, the config of a distribution kernel without
> modules. Boots of the kernels were interleaved in random order.
> 
> Built without new warnings: x86 allmodconfig (objects under test),
> allnoconfig, tinyconfig, i386, W=1; arm64 and riscv defconfig with clang
> (mm/page_alloc.o). With DEBUG_VM, DEBUG_PAGEALLOC and PROVE_LOCKING a
> tail page with a corrupted ->mapping is still reported. The mm selftests
> split_huge_page_test, khugepaged, madv_populate and transhuge-stress
> give the same results before and after.
> 
> This small program goes from 4277 to 2134 ns per folio here (median of
> 10 boots):
> 
>   /* gcc -O2 repro.c; prints ns per 2 MB folio freed, needs THP enabled=always or madvise */
>   #include <stdint.h>
>   #include <stdio.h>
>   #include <sys/mman.h>
>   #include <time.h>
> 
>   #define SZ (2UL << 20)
>   #define N 128
> 
>   static double now(void)
>   {
>         struct timespec t;
> 
>         clock_gettime(CLOCK_MONOTONIC, &t);
>         return t.tv_sec * 1e9 + t.tv_nsec;
>   }
> 
>   int main(void)
>   {
>         char *p = mmap(NULL, (N + 1) * SZ, PROT_READ | PROT_WRITE,
>                        MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
>         double t, best = 1e18;
> 
>         p = (char *)(((uintptr_t)p + SZ - 1) & ~(SZ - 1));
>         madvise(p, N * SZ, MADV_HUGEPAGE);
>         for (int r = 0; r < 50; r++) {
>                 for (int i = 0; i < N; i++)
>                         p[i * SZ] = 1;
>                 t = now();
>                 madvise(p, N * SZ, MADV_DONTNEED);
>                 t = now() - t;
>                 if (t < best)
>                         best = t;
>         }
>         printf("%.0f ns\n", best / N);
>   }
> ---
>  mm/page_alloc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index eb64be8f8..dfea6aabb 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1106,7 +1106,8 @@ static inline bool is_check_pages_enabled(void)
>  	return static_branch_unlikely(&check_pages_enabled);
>  }
>  
> -static int free_tail_page_prepare(struct page *head_page, struct page *page)
> +static __always_inline int free_tail_page_prepare(struct page *head_page,
> +						  struct page *page)
>  {
>  	struct folio *folio = (struct folio *)head_page;
>  	int ret = 1;
> 
> ---
> base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
> change-id: 20261229-tail-page-7d33338649fc
> 
> Best regards,
> --  
> Ivan Bush <zzallirog@gmail.com>

