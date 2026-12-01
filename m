Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137704;
	b=lUh8AUo3qYBc9sU+8/Xbz+iQASboEfhdyIwWzD2DCUsTaSf9n5soYNLLIbxzLmLPk+uT
	 9nMV4PnKDpTS0kyTwlPO5sUyJoKHi1CL9uYyapU5tR8qPpRMcv0KHC3utEy0CAuZHAozQ
	 IdE2qqQA/RKKRmPjA/YoyzGyRN4N41KUwC980c8AfDl73ZFfPGPAuA/3RDlYeH8OldiKH
	 l3o/UD2JY4Zvd25AHE/gQQEHyjZkko5Pq9tzAzxlCI9BH2JXJdF6XYQsr276bYSFA3rP0
	 KDMgKRmQcF24bLKxPEtD5nXeZSndDdlq8AiXD/8HMpMAOYr7Rnhd5Ee9JahIihFagSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
	b=CzCGECK9tpzi9RjgxWDqUqEKaQIVNdJOZXnA867AodLJbHn4UwP4AedlVPMrrX0/UxGm
	 CBQlBau91aLJGTGGZrmY7+KfqWwZV/4O32ywLkg+jtLBhn8D7PYGMs1AvE5DwA6MsjRMm
	 e9uII4KHvqYPBKmh8Bw+N0WjlC9oz6aINjntYR7ckfHdUk2YIUD5RRSsGVNNJp6TRtct8
	 dok4JdLbVmFfbBSSjW1cecsgZFnbhJcnUj9kUSxO9WJcYaIUnoBiNT+CmKrTE8KeaONTv
	 dqVJ/vKe6isW+CVEzdNEbLGjZL8KndSUQZ/oac8wWJ4qEjsPRjRRsQ3eBRImNlJ7OqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gPOElh7w;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDABA606A6BE
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDABA606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gPOElh7w
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so22867013b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137703; x=1796742503; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
        b=gPOElh7wyAyrYojRHxJAhriDoiO/1R+GfcbxHwpJatghasEzP764WyA9pg8bpDPsou
         e/rsC/cRxL7vIXT8dBO2E4s/WVNoUPBRz0ZESQqELKO4jkB0A23at8KsO3wYfVIYmi/F
         JyGLRvSQX+RfJ52/GEgKcvsRaChBMpGvsMYNrlR/98TjxM4tiinlOK1jDoYqIxDNqxeB
         hyLPjR4Qo/QWsxGlsgHOGV5RsfnSv06a8756c8488dtwS+mxQhRpvN67GHjIEveb4FSb
         zw6B+2NEqUFPo2YJqx5Tmjq2m6KI2tTKrmDH1TeqJdo4RpTiLPaGTCIgWs3o2p7Qg9/0
         vVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137703; x=1796742503;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
        b=yqannJS8+rNnLdp2DmvgRIbF9igPiKUskQruNPlgXowiDreHwnfJvm3QkhSVJc18d8
         NIow9mI2LNSgudiGqfcLhFkg2OjMw26b9S4zNw7dw7f7uUnh3ns5m44IY2dFpwjnKKdq
         SY77qapMCvLKo9wbODbNknZ6OEaKGrfvDJDgWBHFx0bloIGEf8ccUEAzFRwV1qgG4rAo
         /0WhCl6MZmdZkRn9VxY03BFtQuarY3wQ9CeoFIUeFSqRIsYhy/njuUP2wjpD5e1n41AV
         u2IfIeKGHTt2fwup9CSKPOYPOFHvgf29P/p3ug53+Y5DcXSfiSW96eo3ro3+yzjAdUyF
         FbPw==
X-Forwarded-Encrypted: i=1; AL+hErH7txTNddSuYrcRTjDZa5ZJri4tpS6E7koRMX/BFQc3V0tsh+wqQ0w9z58pNyIE6SxA/+HV+HrlvMSXjqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B1HcnX2u+AAXjgL9j3QQ+vYVvBZdehQ20jH5jGHbWwActbDdo
	4OzS6xK/c/P0IkF/sT0o+URsy+ye9bis/7PUjkNsjzjHl6MNXJL8H9wgHEtv9HD9qu9q1aBsBiB
	CoXoY2MhWJHQ3QPaH2ihPwA==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1a8b:b0:8a0:3072:ee9 with SMTP id d2e1a72fcca58-8c87b4f01e1mr39422296b3a.13.1796137702764;
 Tue, 01 Dec 2026 07:08:22 -0800 (PST)
Date: Tue,  1 Dec 2026 15:08:00 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-19-jthoughton@google.com>
Subject: [RFC PATCH v4 18/18] selftests/mm: Add HVO pmd-split fault injection tests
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
index 61b7fecb1141..0bb8c264c25a 100755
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
+#   4. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
 #      both the optimize rollback and the restore (partial HVO) paths.
 #
 # After each phase the pool is drained back to its original size, memmap
@@ -296,7 +299,7 @@ cleanup() {
 	local t
 
 	stop_workers
-	for t in fail_hugetlb_vmemmap_pte; do
+	for t in fail_hugetlb_vmemmap_pte fail_hugetlb_vmemmap_pmd; do
 		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
 	done
 	reonline_blocks
@@ -374,6 +377,7 @@ accounting_phase() {
 
 echo "$marker" > /dev/kmsg
 
+stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
 accounting_phase
 stress_phase stress ""
 stress_phase pte-inject fail_hugetlb_vmemmap_pte
-- 
2.56.1.839.g22a8290db9-goog

