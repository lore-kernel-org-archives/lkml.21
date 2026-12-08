Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773412;
	b=KAJZjHoDnnWbLKj8XZgTgq1MIDB9YdbJEnz3pmjHj+5vF1C2KguOaHHFFh3PANx3SPo7
	 fOunLW3waaEoNhEVtC0D+2Ps6c93k0N/9BpArB7PnpgtN34NAxlroVbK+kCEOoPPIeNUo
	 9Ukvi93mwdcK8wp8wLla0lWWyrHJUf4XkhYQ1tn/aownY7NWA02F1cNh8NVXv13YRNSLM
	 stA3E67aq2dOX9tMSs8kBNRhnAz39ttQrcYcn98sGH5op0afNQrCQ5ZjsM+VH/5VKKbF7
	 K9bauMDZohP/leOZevBafjP3c7mtM4SMOyy9sn9Sm0JJdGOx339NJuFG+JxTkuscTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
	b=Adtnye6ZZwc4uuUS+ie2Yiv1Lv5+/5tQEj5UavSn4tVS4/xSb+MV/IzJbOIOmaVn7xO/
	 Csg4tly9iTAmz/9c49r3l6cW0tYWjyDIQCcsjO54rmHJVA+ZClmqWzLjRhpmP6+QLEYwI
	 kwnxEN+yD9JIS3dj3CXUZ62veFijyI5O1GWnZeUwOSwtYAEaIOP1b9LuhIvpCnY1d5DYW
	 GJgsJJ6tf09NuuOHi39PLiK6ctvcD/ZlI3BMKn1hVptmXe+VN/dN1uyzEi87QhoglzEEw
	 71as7Luvg1H+zca5DGgx3cOkRSeT/A/LG7PL3JGKbLvROsWHKauqbS7Q0Zf8FUzj9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=arcYcavJ;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DF2606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DF2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=arcYcavJ
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c5315b3so526809a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773410; x=1797378210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
        b=arcYcavJX89yd7pzrQ87m1xQxbI20nTASrzLAaKTFJLqkZM2sd8PXBOpOQUcoKtiwv
         Ic7kDP2Qt7qdnXGXGD6KnO94+hi0U6qLQIH+S9toNNi7KfN7UFWc4iZ9WBSfJv6nB5zv
         h/xHYLcKVnPR5u+nJancZunBWFC9c87iSLTKCqm4tLlntwRz2d/leX3mFMZJxy0rTQ0I
         N+nwtrZyxVAvV+CfUekcL4u1gJWkgsjgjnhysmRNLLnjQy9GjJVnnfcSVgpjqy5J9yYv
         wAUyOjWBCeiZpJVz7bd6CIQIffRmKjJVGilPKuQBkrXw+eRrhqkWFGaM3H0g+8bMU8Fj
         ww5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773410; x=1797378210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
        b=tIZw/qKcA5ed7/9He+wXZYOCxNls7SJaBBVJDZAGZA9SeQZH23P8XWsVP0pvurkLjd
         jAqCz0EQi/Y9oJJkGX9/ZDzdH6bych/xOj76nzstLDToMssKtOkWaP2oyddamOOoMhrV
         6yoAuTPWcD2ctepagouEiuGFmvgLg8dbtS772F32/VK3f3DHRbZ2kP8b/3BFKXbiUGDM
         xknpfde6MKGHlwKElCzH8K4i0+4t4VuITFKihb7eIzlfJKI0ToyH4kJiSd+J82R1LQS1
         t5vOO5LJ2ZwmFr4lQhBAJRFapJ8qDPUBqx20C/pc8MiT3eMa+4f1dB8XCJ6r9QCCphSV
         1FxA==
X-Gm-Message-State: APuU4Z+NTWkPnK8YVDW253FYNoeJqqM/oKlUamWdMAYKgKNukwJv+60m
	BCDSBxqL+luqLedMZ3dMxLQ47WkD/bnKiHIEJJL6nL6bP1KW05f3KsyviaZOdu950p+hdVdflrW
	MXURz2g==
X-Received: from jabiw35.prod.google.com ([2002:a05:6638:8723:b0:620:5afe:8b1b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:16a4:b0:572:d0fb:ae57
 with SMTP id 5614622812f47-57f93d9ec38mr798287b6e.28.1796773410269; Tue, 08
 Dec 2026 15:43:30 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:20 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: prevent VMA merge in softdirty_supported()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Map the test page between two PROT_NONE pages, so that it can't be
merged.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..b15c4fb51129 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -759,18 +759,27 @@ bool check_vmflag_guard(void *addr)
 
 bool softdirty_supported(void)
 {
-	char *addr;
+	char *area, *addr;
 	bool supported = false;
 	const size_t pagesize = getpagesize();
 
+	/*
+	 * Reserve 3 pages with PROT_NONE and map the middle page, so that it
+	 * can't be merged with an adjacent VMA.
+	 */
+	area = mmap(NULL, 3 * pagesize, PROT_NONE,
+		    MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+	if (area == MAP_FAILED)
+		ksft_exit_fail_msg("mmap failed\n");
+
 	/* New mappings are expected to be marked with VM_SOFTDIRTY (sd). */
-	addr = mmap(0, pagesize, PROT_READ | PROT_WRITE,
-		    MAP_ANONYMOUS | MAP_PRIVATE, 0, 0);
+	addr = mmap(area + pagesize, pagesize, PROT_READ | PROT_WRITE,
+		    MAP_ANONYMOUS | MAP_PRIVATE | MAP_FIXED, -1, 0);
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
 	supported = check_vmflag(addr, "sd");
-	munmap(addr, pagesize);
+	munmap(area, 3 * pagesize);
 	return supported;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

