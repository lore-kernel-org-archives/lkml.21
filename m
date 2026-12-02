Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202802;
	b=v07XAMyUNMAkG5hI1hcfv1Nr8VBqUH5ym6T659WPnZBV9+1BOJSQkZqhNVKZVufOuHOV
	 y1fDWijqLy7SPMsvXKmUX1DkUXJrd/in1BkrgaT3QK8YjNca1k+CzNRqxFyUw6Y5gxZ8G
	 NjvYexeWeGsueU8U0uIDBLLOnICJAcjpl5rbQ36u+VtKx0b1x6gq5DtUT42he41/pNOSu
	 UfaQpaG3AOmsnXCtlBEJ1X+smLaMY3jfRxsr4wzR2LXN3F1tvY6QCnawpL0QYigsqxpTT
	 BfwbbxioWknNwzewKnSteOlofvSdYFNzZdCProD6UBOIUz1O47hDLMcDnrjs4RNahHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
	b=Qa37etD/H1T/IItqy/7qem2rT6yAa6GWhtfcxt+BD8s7cZgQCy0DWDhqLjeTdZmo/pZo
	 gs2WBavJ1z6aGMpoUdwNoCBWn5lsNtBiM4n4F1rvKUCbOzz8t27VSnIvQRi9KG6ZVKVWD
	 qUExth9KxO7OJEZiWXajZH9j+GJv+TjOJg7oCm0en9Pjh+UzdnpXnob5CBe92zwYkt+aG
	 YkZHf2RqXlOOJC5cKa7PZJsrw1tu6KmQ0LLWPzd3GosCMVPvbZKkOr/U3bqeJmlS7dmFH
	 vn0HS0H9Wt6JLD2uo51Xu4Zehe+ZLndbMBquDXdpnAd6zm7nok3813oQdGHbRojEXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozJYyfC1;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59D7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozJYyfC1
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1995125a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202801; x=1796807601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=ozJYyfC1Xbfn9VDMmKBTf6ULB9S3q+Vj+eu5REfW2+mMIPiUxN8yx88ld862f+CQMp
         q/amGqGGxTYjiOFn26fehmQJO483zc8rdXWBJEAj1iCWNK/t80a5d7IAy1mW3pJrmm4r
         GfgUyVnhZTLZl5bsWb8m0oa910rnRdm2055RkX7Oiz3O74+UAerOBonuohPIeTQ1tPg8
         OWfqWA+OJ++6QGZGAKQEYu2qQ2ueDqw4YQZHkjS/KCAhq5MzHfZzn+BKRaQioogQpcPC
         p24owKvEifcFBC3XwZE4nwW4si86O8+ZVuhZW3MbFJPOcKDsraqlRb0Yu9mYnfBfajVx
         lLPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202801; x=1796807601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=NInnIl1fNv4rR35m6uUgQ9BDIhYdN6AITwYStC8YbPkXzoT4QwnsIFJqA8hv/qj0j5
         JUsGE0xyJT6GO2g9eWIMYSaIsoyQPspWG4NwWxNk8oWrzniJB4BEbigAWns7d2Sdbfvp
         q7Jo9u3ipcljqcZMPL4QbUfemk/xyfi3UYjtINpfY6QfA6X2tg7ImLr/876jLApeTxKI
         Qt47xRLFxHtUPz3yM5NBAKtsIcyPr1DVTiDhURz+XYcjXnTCgu9p+7qnrmg9Gdq99oMA
         5DbLzVF544Xsg5G3glDHZAxJwkc09z243QZ9vn9SBs/MklFtzX8O2MJ5xHsIQWFzDB2F
         GfuA==
X-Forwarded-Encrypted: i=1; AL+hErHc5pSNB68MqVOHwbulPLF6fj4VbosnUFttufPBZ1XuX3Kg6dw4XdxCh1k9HOnaNf6BE+MKMvDmndv3sy4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QvdoFrXlvyWZDCR66dH5vqaI7C+GBX4N61rJ5JhSLUbwi/mKJ
	6a8ynE64AurAvfP6m3vXzpPSvuPFWlRqBEUpvUqQiE0erI60+akbejKm
X-Gm-Gg: AZFdTZfSSERrGrU0iERop2gMpKL9vqe0AM36K+FectZo99n3ybq5B8qh+pkPo9KRMx3
	C0VvuZNNL6VSrAqwD7QAyqWh+ZVhD6YuBjISxgl+FIluSPIv03MZ8G833/XKJrJUDUME9kwOEpe
	Y3rj4VLMUE91SUrS2ho1liS3hQng+qGAoYmnVn8xgAFwGQbiiv8NBqxEafuQMe6CX3sOKvAiApM
	tmPN7YMobyHGk4wrQeCrVj1CvrEx7VFNnSjZAYQk+WNbEpJ0jCRlJwdWnG3VjdLly1NhWS8wh3K
	Zcz538e6MYQ7kpBtNOq35gaqYH/Ai6OyXEl2J9VCNIhwQoi5iJ1ovLEhjnu5a+LLDWVS4LPG+ML
	iCMdIrLHlVm9NosHVHprI48AhdjC0z2C30cZAFT3XjVCyMymKUA9/HY33JrV2NOK8fr0lp8zYBA
	87o/1Yrl7jZbTG3plheHYb8Rf67iSSjnKD9CATgejV9qSMdC8NqJxt4ai5DS9S/g+xcqVmpg9tn
	GT2jusZDL+CkfOMzqnewbcf6urHk+/04n1cHnsE1Ss9121yfYKIH1xMr+nh9I9FS56EYZ+7l7Ez
	3TFVgC9uXsxn5aZlhZB/x17lfxAa5VtgyxcWAhU5HBcYJF54alA/yknsuw==
X-Received: by 2002:a17:90a:e7d0:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b41c95fa25mr39527699a91.53.1796202801044;
        Wed, 02 Dec 2026 01:13:21 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:20 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 4/4] mm/vmalloc: page align huge vmalloc sizes
Date: Wed,  2 Dec 2026 17:12:12 +0800
Message-Id: <20261202091212.363755-5-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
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

From: Wen Jiang <jiangwen6@xiaomi.com>

__get_vm_area_node() rounds the size of a huge vmalloc area up to its
mapping size, e.g. a 2.1MB kvmalloc() on arm64 reserves and backs 4MB,
wasting almost 2MB of memory. The rounding was needed because each
huge page allocation filled a whole block, so the page count had to be
a multiple of the block size.

Now that the allocation falls back level by level and each level only
asks for whole blocks that fit the remainder, the tail of an area can
be backed by smaller blocks or base pages. Round the size up to
PAGE_SIZE only. The alignment of the area is unchanged, as it is
passed separately.

Keep the rounding for VM_REQUIRE_HUGE_VMAP, which must be backed by
huge pages entirely.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 5edc6bd20969b..f5d9f61892b2a 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3313,7 +3313,10 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
 		return NULL;
 
-	size = ALIGN(size, 1ul << shift);
+	if (flags & VM_REQUIRE_HUGE_VMAP)
+		size = ALIGN(size, 1ul << shift);
+	else
+		size = PAGE_ALIGN(size);
 	if (unlikely(!size))
 		return NULL;
 
-- 
2.34.1

