Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137691;
	b=P4zdnrgpA2njkDCEmGw9F9AEsbdcVbQ4wDnNp5idc5yh2sFycpUydow3WYho9ASeBu3s
	 +0X3PARj04+AqordUCK9X8dMUvT7SWXckyM1XjEYp8O1/sbg1dckxptgxQzHZ9gS1kiKN
	 A4JK0V+q4Owlb0toEf/xP6PZcPhs1ZMfuAvMiyt5d9MYxohqMSIb1BO5yTyEmV6lmAGuC
	 I51AZSHfuUizG4i5MES5xyi/aXB9LWhJp/d2mMr3OLrQ36T/wP2VDozCvpqGk8VjJyXsT
	 QDdOt3atVo4FuVtwXwxwOoxO1girmba8qCE0A1WfB1QbgOlomizYeGKP58y3aPKpmmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
	b=k7y3kkn8eQVr3gMfG1Zs5GqIYEj3u1imy+uwEDO/oeeKgl2ptUVNMRCF73Q4P1+3nx5P
	 5GmIHSeCt7jTWybN6Mmjhw5G8ggtSxP4oZICuhs40EGpcOSrcx2kNVoOYhCSUETU56Rxd
	 DoxifeS7nlK6boiGf9sa56IKgPPBtn+YLsj02arrR+z8rlcYEJfT6luHG1aQxLjg6rNsk
	 3S5JiQn1JMu+viyUqhyck+LmVU7l8OsSokak+FqOy1DDKATJoCoDpS0Qi17WnsQPzLgzb
	 pyQFi6HiwqmsarjQeuhxdCh+lkFKCe4HwzSmmvU7H/un67KIGQFZOR4ZtJDfmbW8Zng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M50OBYy+;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6BF606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6BF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M50OBYy+
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso10212260a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137690; x=1796742490; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
        b=M50OBYy+2pZzpDb7T1/AkAKwxc7M7dhe41LVAKt6Lpif4UlWCr+/mTlujVkXZerImh
         vkGNKcDcGRMH2zNUiBlSou9OU8e9ucjAw489CxpVjbmrR2+WKbGTsVSQljG++2Oj0rrs
         EJYfZJI21cITVlZM8YkRp/27etp2EmxbrViU7JwVN9vUJ/w44bPxzmX4XI1MoV6EZPbb
         DuEfdpB0cHJg1s3X39W6B6+r3SuekjhbGi1l/kAf/MJKwr4xm0/91z63bGjxFwBDu4Ge
         oabYkTzeRyUtvNIiCMo2dPBgbvD/LFdO8dCbOeBdxvAvY5NvUgV9+gaCEXEBK+R5lMDP
         SIQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137690; x=1796742490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
        b=bBtPTy8v56b2bT0syQjXBrdXvqWEEnk+iy8WB/x1PzyXy6Kb7rLcIaRbxD+AlTNYFw
         T6zanuk7Y1V6DuJnXKnYRWcmhfKHYngxpgsGJowrV8cGXGOplAjehg+8YCPwan7U+Mcr
         xuoxk22CYqEPWuEodWgDIOulgDAZ824d6l/YItt5vFPYgSzE6gXYj0QkINAaED54HkVC
         o4cqhMnC07ebH8aBeVajcDNSBZZ+9tV05W88Z401tpnoDYElryqZ6buh3asqhqPYQYCD
         0tsWK9SEFXdpt8v5UrlQetCebs4qn+ym1QLbbSYaizNuuioAH0M1f/D0nqw5/H6gMRXl
         TfFg==
X-Forwarded-Encrypted: i=1; AL+hErHkgKQxL901rBgyU1K3gMdGDpvZvVb/jeBDvTs5cjNEtEAWPvc6/5np5yKpjj8GedgVQtQiGvRDj6yexuw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9paFq2GpcC8DtFzVCb3mGLxz3bL7YMVvTOxpf+oeL9Nk+1Azgx
	L0qcSTAXPw8jY6Y3L1CVxzYHVTVGcuS8tss3xP1mwqJpptL2RKBwuvBPIsH4xWT+Bpmzm2Jn1i+
	6xE9mGLtD0fBnyEmYO3es2Q==
X-Received: from pgca16-n2.prod.google.com ([2002:a05:6a02:6390:20b0:cd6:1fc4:6199])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:50:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b41c7c2378mr37821322a91.4.1796137689855;
 Tue, 01 Dec 2026 07:08:09 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:44 +0000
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
Message-ID: <20261201150801.2239894-3-jthoughton@google.com>
Subject: [PATCH v4 02/18] hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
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

vmemmap_remap_range() can potentially leave the vmemmap in a partially
optimized state. In this case, a TLB flush should be done if the walk
caller asked for it, even if the optimization was not fully applied.

A follow-up patch will more completely deal with partially-optimized
folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 09b9fd83c198..a4727558cc57 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 
 	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
 						    NULL, walk);
-	if (ret)
-		return ret;
 
-	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-		flush_tlb_kernel_range(start, end);
+	if (walk->remap_pte && walk->nr_walked &&
+	    !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
+		flush_tlb_kernel_range(start,
+				       start + walk->nr_walked * PAGE_SIZE);
 
-	return 0;
+	return ret;
 }
 
 /*
-- 
2.56.1.839.g22a8290db9-goog

