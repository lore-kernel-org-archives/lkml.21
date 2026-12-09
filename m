Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800278;
	b=Vch4UMLie8ldWBtsoE7gwkQ5n0E9AWn9QxqDUGIjVWaJmv+7W3uM41AuuFFOPAlKXTm9
	 JcV0PCrMSByrGUNt6zm9KSI8qf22MoMqlNxhyFdI9CpFC12tWc02TufO0vnMZBVz7qNzS
	 obvwdLPV6+8vG1sJfyEdHMV1G8/YpzHq6F925EMnI1g9MfHyXxdHPfjXnMKyxe0XxF92S
	 Wz0iubvBNRktoK+wHzDfgAZQADm+9tDLtlSG/0aIHeuUAXmUyybnDu6P7u/3aHyzdOXIw
	 LsuHKa2W9U/aL2xwOVp87Y9AyBEw/UnhXFes7BrGoiTj06BIHzJ2i7/icuSCEfl1L2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800278;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HFFt3sjWMCe9Ln/NcDYiIqV7noVoktuGFx3WqIO9vrA=;
	b=VqRirXFUDgIeFx/3eLSzxVJ0zIQTRFkx3R3OTU6p+l+sHtRI+Ww/yjZlnC9cCwl7k9vh
	 r62zoBFjLJfc3cedGT2OVjUn0UulAGjwMGcDmkuqOO3ceDvSMXrLkfYsDNzRWKRPqkvCq
	 QkIqTRoZyqaXgG1Q2K5mqmP744Bt1zEi5T6wDgED0TfjtewHh9XLaKtseLrGXhjCouIcy
	 MQaaD6SIVB+Uk6EQ++Jg6NPMzSN8uPWsiTJ4A3Ap20ApFzqq89kev95ULvFUjyosfnRWx
	 VKA4oGqnKTqLa2F5BS1X6CNXC7xPWYno2PmAOjjqnAv0BXbgjIIALIUSFKIujf1YPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DFJCrsvk;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F1F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F1F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DFJCrsvk
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800267; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HFFt3sjWMCe9Ln/NcDYiIqV7noVoktuGFx3WqIO9vrA=;
	b=DFJCrsvk1kt9HWFEtKakhB8jvtKn+PbFo98rKsSRe9boI5RtiPSvc1gLIW+4m7pFmFxA17EMEhmwgLCFWJ2P64F7TZcEH7Xf1z+26XGPQMYkVQzcSJEWuYs/hNkdarKMXi8LrmvannJpQP71eO/jwHzzPIQBaf6Vd2YfKGgGkTg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgLM_1796800265;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgLM_1796800265 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:06 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] mm: shmem: exclude swapin-error markers from swap usage
Date: Wed,  9 Dec 2026 15:10:47 +0800
Message-ID: <dc3a6675dbb91a98c29dcc8a851f8de9a81edb6c.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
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

shmem_partial_swap_usage() counts all XArray value entries as swapped
pages. This includes swapin-error markers, whose swap slots have already
been freed, inflating the swap usage reported by smaps and smaps_rollup.

Count only values representing real swap entries with softleaf_is_swap().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312f3b
Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem error at swapoff time")
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index ecd58568aa78..b2907c5cbe7b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1286,7 +1286,8 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 			continue;
 
 		/* Account only clamped range as swapped. */
-		if (xa_is_value(folio))
+		if (xa_is_value(folio) &&
+		    softleaf_is_swap(radix_to_swp_entry(folio)))
 			swapped += last - first + 1;
 		if (last == max)
 			break;
-- 
2.47.3

