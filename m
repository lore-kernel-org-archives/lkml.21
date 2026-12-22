Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981443;
	b=IOoyehKVnc3pT+MvwLuHtn/Q5eV7AtodPpZ3Z4fTuT3Xu7eDhmhNVMsdLBzNkZrRAwb3
	 LtIFlvKH1urjh2Za0HnR6hGGPxNCxn/HqMXMV1Jo90gUO3ERYjWyiQBy+9PO/bXzOQIur
	 XUzHtJ0iLkkVqlfkwxRW9LUO/q9lrCg0d9tjIt1pgy7ivTIQcm3eu7AEoscbq1o/wHHqB
	 pREnunybjIoPFlzS764ocnByhVJzfjmxiNPt6NIj6cyKKZKH7PMThHq2udfwItmw5iEwI
	 91tr2ZZr5o1N2V1MX2RMne42CNK9LF1/NmrVjCkuRM0TteVYaCkbLuEQPoCL3n3lvdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
	b=B0eq53a/aMsLBlGqngiQLxVir6KiwWR9M73wYye2uK98PsfMCYxun9X5dxb9bvQbpnu7
	 1i0T8tCeu0cB2iHDIcqXAdlGj7JG5/o0kNOliV1ieKCcwqcMSKooj0vr40D6urN6f8D5f
	 jWW0rCsFDBMgmbQRkhALCNHp9DS6+bqb+GLVUVYniU2DkaXVypE82XvbWOZ7nuzWX25Xq
	 St6wKBzl3TYwMYhss/3LhnN5hTEgqyFMJGmRi6ipC0t2Ad4nHNp0Ds1lM9TyvDt100J2j
	 pcj0GnBETu5FIX/XZLpyaDWdNQICATwYqeF7oJVgI3QFWdrj+xGC7WRVggYBQ4F7O3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krRIFGlM;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE66606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krRIFGlM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so781166f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981442; x=1798586242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
        b=krRIFGlM2dTqE2S67fW/NJiIsPVbprZcdYNmJ8hOTC+rBbjdf1oFc4ZWZVFn4M5RMk
         8ePYD0Rd/qh9OQJaqN5zAV3SyyV0VUIvBSpLA+iy1z5sA/nLmkbZi1A2IYLZ3A2zdFo+
         UH4qgA9pOfKWwrfTCn18L5hhr6DEplm0Smu7bIpZU9bL9x/8+ihe0Ms6lWM/iFqQ3y9X
         5+Ru9LVx7WvnMFfkiwXXwdKl/WyPHi7zCEpOiyTKszGeuVUYZVy9g/UMxmS8nKs3s+QO
         rLfbUY+/XFVGA0+gdYXy/ENTI6RtCDHuGkXS+y8lJ2s3tTixQMD1H8b6ArgOKc9UcW++
         NV5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981442; x=1798586242;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
        b=aC8UxVmz1yKc+c4fZBHJGxIqYro3YGfc1ECNkt6bKDuCPuLKmuD0dg/SUL+eY7oGwo
         chzbyctzYkO2TeZCK8cSt29y0J1IcXdeSVLTLXRXkEA6Zkv2SrPk0iQMsD2SrQ9VEYWm
         cJ/CkCgMk4eAxBagQ/Em2T5LNWYjDXXaceGxJik0SPFhibxFRgetkcVRUCeWVMPr8NFU
         gobLkqZI4PpDSlvQQwrI9TGvXmyLpLE7F4TLEpq5F5NUzp5vweffGpr3STilt/AsfRIs
         xDC6dbrpPFJAVSSra/xXBkAHQ5ps1IYbghV4UYseStRd65htokGk7g/k5fLEGuaHudsw
         HCLg==
X-Forwarded-Encrypted: i=1; AL+hErFST9vS1yjQpq4spNeaYWMNcvGQMhWTJy8B5jliXlzRZc8jkTVjxFbAx8u/qYlIO3o+ckHjnrXwypn/kYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE89UPEgpEsE55QiQHZIC8MmOQaqltdgkjtW1NJDZ9g0EX1EqZo
	2lhGQ72Swi1bG214GbUBeH/5KPNdoPhQ2lvWR6g/pGmnXQhm3gOeJ8Dk
X-Gm-Gg: AZFdTZfEkRNMoT4W1oNvzYQzE9cQYpmEItJdFkKNIWnqrAKdCMsyzEsKgm2lRLldBn+
	FP9gj6UfOdvPVw0U6MtaYxC6uyf/MsFsQXgAyKwR9fg5KcC7JUOXq1j5aoGCV0vdoBTVdv2j+Oa
	KnIaJLHn17ErKT+UNHev4VubxcJhSNsuZxNftbGgln/HBmLnRA6KdEeJ8dNejBJ160MqpXurp93
	it1VIMlXLiNHIazrjIr19TWFw/rleGp/XVp4Xx6IxiHRGKBUOCn2GfViCtt12axu9ON5zk7rMNq
	dmWsE80nBT/gc/73Sn2LD0o+ZGqFsZ4/+Co5O5xZPjWtU5lHT6ciAd4btEkiMK2taSmaSWBvory
	f9Kb6MtBdHoYrQQj+hspL+p3Y99JWwjSSRicaOnmD1cqtdd8+mI/sU0f37RVodiM83rkLsH676s
	KmIBnnfaTzjFByVVFvQYWVBBnzU6l37Rx80IEwL3ZEbFkHyYbbTb8h1RyIQNrZTQxIYCdOOAAn3
	UlcmEZJtnLkWJ0rueE4UcH/DW/Xe1t2387bhP9PGKVYr+KweJry7T3DLWH1hD8ECxXpmM2AH0+/
	qbOAx9ByTUAmbuIAmlfEZSDucKXApFHEG6Mh5yClAHbAMZuPN+g57fZXXsYYcnYU49T3iYDnv6r
	2Jb2ToUD93bOLUmjXiKMAZpMHlSXoxdH+dQd/Sq17eRONLXILiQ7CASB4hWfvLQ7TVmX/m6ot3B
	SSpdGrhCo0XtIinDjRc08DwOjXNWJY07LSEcYLTt6BKmiFHLi/OMuKFEeSbziI2Q==
X-Received: by 2002:a5d:5d0b:0:b0:4ef:f2ca:9793 with SMTP id ffacd0b85a97d-4effe8bf85amr6359705f8f.14.1797981441554;
        Tue, 22 Dec 2026 15:17:21 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:20 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] fs/proc/task_mmu: reduce per-PTE and THP overhead in smaps
Date: Wed, 23 Dec 2026 00:17:07 +0100
Message-ID: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profiling /proc/<pid>/smaps_rollup across user processes on x86_64
(AMD Ryzen 5 7600, Fedora distro config) shows almost all CPU time
spent inside the page table walk and accounting path:

1. Non-CoW VM_PFNMAP VMAs (e.g. large GPU/DRI VRAM mappings) are walked
   PTE by PTE in smap_gather_stats_range(), dropping and reacquiring
   RCU and taking PMD locks only to account zero bytes.
2. smaps_account() combines the single-PTE and compound-PMD paths, so
   GCC emits both smaps_account() and smaps_page_accumulate()
   out-of-line, paying two call/return-thunk round-trips and stack
   spills on every present 4K page.
3. For shared PMD THPs (folio_ref_count(folio) > 1), smaps_account()
   loops over all nr sub-pages (512 on 4K x86_64, up to 8192 on 64K
   ARM64) even when the entire folio is uniformly mapped or
   CONFIG_NO_PAGE_MAPCOUNT is enabled.

This series addresses these three overheads in fs/proc/task_mmu.c while
preserving accounting semantics for normal mappings:

- Patch 1 skips non-CoW VM_PFNMAP VMAs (unless VM_MIXEDMAP or
  vm_ops->find_normal_page() is set) before drop_rcu().
- Patch 2 splits smaps_account() into smaps_account_common(), an inline
  loop-free smaps_account_pte(), and smaps_account_pmd() under
  CONFIG_TRANSPARENT_HUGEPAGE.
- Patch 3 adds an O(1) fast path in smaps_account_pmd() for uniform
  PMD THPs and CONFIG_NO_PAGE_MAPCOUNT, and widens
  smaps_page_accumulate()'s pss parameter to u64 (fixing a pre-existing
  32-bit unsigned long overflow for >= 2 MiB THPs).

Cumulative /proc/<pid>/smaps_rollup results in QEMU/KVM (-cpu host,
2 vCPUs, AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_XEN_PV=y,
CONFIG_STACKPROTECTOR_STRONG=y, CONFIG_MITIGATION_SRSO=y, THP=madvise,
median of 40 runs, directly on top of akpm/mm-unstable 0e0e2f5d1232):

  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.857 ms   0.572 ms  -33.3%   0.235 -> 0.173 ms
  anon_4k_sh4_128M    0.893 ms   0.588 ms  -34.2%   0.250 -> 0.194 ms
  sparse_4k_256M_50p  0.892 ms   0.601 ms  -32.6%   0.252 -> 0.207 ms
  shmem_sh4_64M       0.453 ms   0.299 ms  -34.0%   0.128 -> 0.092 ms
  pmd_thp_sh2_256M    0.393 ms   0.017 ms  -95.7%   0.149 -> 0.008 ms
  pfnmap_sh_512M      2.047 ms   0.013 ms  -99.4%   0.497 -> 0.003 ms

When stacked with the independent vm_normal_page*() fix submitted
separately for mm/memory.c, the three 128 MiB-mapped 4K workloads drop
to 0.438-0.470 ms and shmem_sh4_64M drops to 0.232 ms (-47% to -49%
overall).

Testing:
- Booted a debug kernel (CONFIG_DEBUG_VM, CONFIG_DEBUG_VM_PGFLAGS,
  CONFIG_PROVE_LOCKING, CONFIG_DEBUG_ATOMIC_SLEEP, CONFIG_DEBUG_LIST)
  in QEMU/KVM with a custom edge-case suite covering uniform shared
  PMD-THP, partially split shared PMD-THP, smaps vs smaps_rollup exact
  equality, non-CoW and CoW /dev/mem VM_PFNMAP (exclusive and forked),
  shmem CoW, and concurrent VMA/THP mutations alongside smaps reads.
- Build-tested with W=1 under GCC 16.2.1 and Clang across
  CONFIG_PAGE_MAPCOUNT, CONFIG_NO_PAGE_MAPCOUNT,
  CONFIG_TRANSPARENT_HUGEPAGE=n, and CONFIG_CC_OPTIMIZE_FOR_SIZE (-Os).

Disclosure per Documentation/process/generated-content.rst:
Google Antigravity (Gemini) assisted with profiling analysis, patch
drafting/refactoring, changelog and cover-letter writing, and the
QEMU/KVM benchmark and stress test harnesses.

Colin Schäfer (3):
  fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in smaps
  fs/proc/task_mmu: split smaps_account() into PTE and PMD paths
  fs/proc/task_mmu: avoid subpage loop for uniform PMD THPs

 fs/proc/task_mmu.c | 192 +++++++++++++++++++++++++++++++++------------
 1 file changed, 142 insertions(+), 50 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.56.1

