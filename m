Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873107;
	b=Mt5a5RAnjLaP6YOsvWbPTU+POHXZy38nBWT9T/H572G4il6VFHjaWmH+yb9pMn0y/qa8
	 KYH2Mboap1us7OEWiz71GaoHKjJSeB4wbeX9MJ3rOQIeNKdMZEHF8ZGstIoBezZNRxb1K
	 rjTItKjUtqAebBlirhIh9fjw2hqf4H10bbuuVrJmNC62PzMsDKHLmxoVCNCv74Wdp8Nwg
	 gZtZ6xjNQdL/V0F8S1fQ76BnWNXfUTcChMUCssAciydOjYvR7Nwyt4TveT6FBdJ9s1RUE
	 zpI4w+pf8PM6CcyM+eie5y9BY/JXCqlifanEqlqx6NF/z/68u+j2A4KDRhQ042zbgJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
	b=OQxy8EZrQYLoyULLqgBNzROinyhAAFOedMGVlDoVvvzVL/WsIgiL9N1QExcJbfjtIyEH
	 aYJ65mvj5baOumEshazTYrAqSjN/f3dKk2lYZNoLecnF8pMLQUMILpxv1t81pPdbpLlYQ
	 qcbr2yrPJfIA58TSjxOmGdmr+ffoChjDna01ltoPfWlVSvB2V4d23jjEYKKBGlyHpB0PH
	 THZtvV4r5MD0oWffA/TxAf6OsNOnKfgyvXddtBB/0eRn0Nl3/pB/yAGCE5YnIuL6tb8pL
	 /dIbxZ5rYkD6ndMSqLkrJhwFsNyvdORgskdYqloTXFV0Q3NxJwucGkiLH/0+ATgcoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FO8xOf07;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A33760A3811
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A33760A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FO8xOf07
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so249519a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873106; x=1797477906; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
        b=FO8xOf07sTia622NzCDfBvd5I2PSm7bdWfqT48OKeA4AeOBL4YKwXRmMot0l+QJSqz
         w3y7C2/dnYeHPQVuwrQYdEpDtnJkWv+rV/B7u7881NCvh2sE4fYGUUHd2KskN0Bg9WQ3
         APigs1ccuTzp+WfqNo73PqmMOPU3E/z2UltFQpwvA8Q1W3ZqZGouZ5F9dUrAIXc0c3hq
         YGzYWvqp/3QemAfpd4qTyWagSoOfuTqApM1cH/Pad935VxphLOVFAY8KfiRIKUQoZftD
         t4YrerDUatZ3LdnruroTNeHiVPUFE3SeqT7WYg3+oL4vGk1dyPgHrWFvOEMlt49V3HV8
         hQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873106; x=1797477906;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
        b=wJ4er8PwSLZe+Wv+SLJICC4m67KMldLBLXi2DV6w0tb/GkvbN5g2Ok+c06Xc+eNzRQ
         vErayGgj1gZUivfH31v6VCgWfZ0n/RJHurQJkT6ZAnk2qCj9xwBlQm7Y6iyyVReJ95GN
         FMjeseggkNYikyvISdx9VQJOZ/VtqvVGOwHHrCL3yUVR8naRKKQZyEX2wKiwyH4MPsbo
         pVZGFQk6IHJowu37m5R8LNqJvciM0xxTq3hIWYy/4St2Kcl4DKrThzXsO5JosqwU94vU
         UyWHjCiMsImKB898fhpb1c7tNTu/jp7t0PbRB+U69RA0ddRcV9jCMxVTuIFIHL5j2QUd
         thDg==
X-Forwarded-Encrypted: i=1; AL+hErEzazaRs3fnHbBfAXLFhx2M5NS55iELQaVwwQFVW8+QY28HnEyROgnfYBg+LJhrzn+zydCuidXxvrXVFQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/g3KfZ4EolT5jBs8690Zhv5uTdI9JYt+eMWKmUPyhsoFNW9pma
	WjtOzSt6mE+Bw+yBqJqU9rTu/yuY00T/S8PW9Buwjuf63SGO6LeGLSVWqb9JcZ52G3iOzxkOhEe
	IG1D2bp8k/QbeSj0TYAdwpg==
X-Received: from pgfv13-n1.prod.google.com ([2002:a05:6a02:874d:10b0:ce1:4743:5edc])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:4910:b0:41c:26d7:d693 with SMTP id adf61e73a8af0-41c5a610b8emr5064756637.21.1796873105746;
 Wed, 09 Dec 2026 19:25:05 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:26 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-19-jthoughton@google.com>
Subject: [RFC PATCH v5 18/18] selftests/mm: Add HVO pmd-split fault injection tests
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Run the stress test with PMD splitting failure injection enabled (if
supported). Keep in mind that vmemmap PMDs are only ever split, never
collapsed back to PMDs, so run this step first, before the main stress
test.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
index 8d373b5bea29..0c4c965e0e46 100755
--- a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
+++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
@@ -4,13 +4,16 @@
 # Stress test for HugeTLB vmemmap optimization (HVO).
 #
 # Phases:
-#   1. accounting: allocate N hugepages, check that nr_memmap_pages +
+#   1. pmd-inject: churn the pool with fail_hugetlb_vmemmap_pmd enabled.
+#      Runs first because vmemmap PMDs are only split once, so later phases
+#      would leave few PMD splits to fail.
+#   2. accounting: allocate N hugepages, check that nr_memmap_pages +
 #      nr_memmap_boot_pages drops by exactly N * (vmemmap pages per folio - 1),
 #      then free them and check it returns to the baseline.
-#   2. stress: churn the pool (optimize/restore) while concurrently reading
+#   3. stress: churn the pool (optimize/restore) while concurrently reading
 #      struct pages (/proc/kpageflags, /proc/kpagecount), compacting memory,
 #      and optionally reading page_owner and offlining/onlining memory.
-#   3. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
+#   4. pte-inject: like 3, with fail_hugetlb_vmemmap_pte enabled; this hits
 #      both the optimize rollback and the restore (partial HVO) paths.
 #
 # After each phase the pool is drained back to its original size, memmap
@@ -313,7 +316,7 @@ cleanup() {
 	local t
 
 	stop_workers
-	for t in fail_hugetlb_vmemmap_pte; do
+	for t in fail_hugetlb_vmemmap_pte fail_hugetlb_vmemmap_pmd; do
 		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
 	done
 	reonline_blocks
@@ -394,6 +397,7 @@ accounting_phase() {
 
 echo "$marker" > /dev/kmsg
 
+stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
 accounting_phase
 stress_phase stress ""
 stress_phase pte-inject fail_hugetlb_vmemmap_pte
-- 
2.56.1.987.g2ec0ab4260-goog

