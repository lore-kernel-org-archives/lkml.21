Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546704;
	b=PGKCFtmZWM1tzFdY2nk96tpVDfoZZZ7igsqoLEcAmMqKCRIXG3D4G5BIg4SSOLvEt9Yb
	 crglYNw2qTtjvhTFRU/EdcUHwYXOkuTwc/vBDD4/MFg8gfipCtQAO6wRtp7LPl3d4GFIM
	 jURbw8bMjqX2br7lYIHOMmJivQEqBxjPmgSj430szgv1piPA5XmSSg7+ahjfBYM2GhY29
	 e+QmE2A5ngNUiV998nH9aI9m8NkS0+arF8zuin95o2INSE5oYi0XF6uxulcw/5oWxPZ47
	 oPUl0m0SumIFhDvUxi+6X/7C7fJ8Sp4bv3NavoKfAUkv2h1tSsELceUq5KZOxoo09/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8bQq1gDllglcL6WltGSQnma3RIyVsKzK9Cbyn7Nl2uM=;
	b=GB4+jba2YFSz6X5ZMTqqZ8DqRg/R7z8Pp+7gvOK1/W9Ep23s9trlk/LfhdQ+kfsbV6Mv
	 69Ybw6nh6aRtKhicrF8Ogf+UmgWgtw1WeJmN4Xq81eHFQcIiHgwe1pkk0DdkbFXmaedTj
	 xtN2p2Yctyv5x2MiByO7K3QtQwKeg/VkQrUXOva0MUeeXRdKymTHUYV2WmjXwRMwyatnU
	 w0TrhCykpisnDm29qOKj3GDmcw9pwLegSd1eqv41jyCIj8TGw9v4KWXepIMVQlI0g+YQp
	 pA8mGueWedva3F47LQz+0i2jRa5/+TWd0A530bBEEVUFLbsb8WhAUvii58FUjj1jWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GbT7Wbk3;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1BA606A691
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1BA606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GbT7Wbk3
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91c1f548f87so13971686d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546703; x=1798151503; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8bQq1gDllglcL6WltGSQnma3RIyVsKzK9Cbyn7Nl2uM=;
        b=GbT7Wbk3r5+0GSItayUJw6qOZqB3+qFJM7E70CwvlkwVUYcc4PfsPPqxpEbngTvoDj
         rrrIKbCmY6HTEDNmYIwOkUGwhpQyHYN9P3Rf7CSAh3vpV4DZUE/lY2mKZhC0NTxcagD1
         0nBWz6Ilkj1hZaERM+ogB1daVlFLDz3TSiH2TapQJEIJSEbdx1sc4430BuRNTbleS4qK
         e2d1+j5fKgIUxza92IW7qnFf4L9YQSiHISdztgbsv4M9S0T6mEnfOGSE6JRRjZlvx1ni
         LKdRDMY8rFelmrOC8F9ERk7DZi/+1d90xCGp1S7QX9TbjfOVZH/8y9Nlg39b3GhOdpLu
         4f4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546703; x=1798151503;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bQq1gDllglcL6WltGSQnma3RIyVsKzK9Cbyn7Nl2uM=;
        b=OPpK5BXbQwYZNiLg536oA/f8gZfLzJ4lEdycpqCUOTTwszqE2RDR1ZV+RM+Ksp1dXv
         imaVUd+39SoGzS0fDw90zDHVitVf0OyaZBmfDjDKMP4yM2UmO9MUG3ma1rEKDUCaCfxZ
         ZA71Ehz2kyxIc2LrIgqQQ+JErFR3Rh1R0BaIv/FbntbiaHtFZiXCRQDHc95E6G/A71Z4
         EWgYR+1cdFJjrkgzOvECbmvxcamwlWGB3R/+qJm0Awo758NTo7Swf313w16CTZtUdVnz
         WwFZcoVRgwUpEuYWsidQsufo6F6BKqfWBzrwLCY/wAVNwkCNJwI9PrtnWny05oWmZF9I
         EclQ==
X-Forwarded-Encrypted: i=1; AL+hErHt9fhvBsosiUJtHCs7LmfW6gCW54VTH1vH953sMRKo0bJsi4jYN8jeZjz5c/9tAD8KGSQXCjLrWwWUrYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN3QZB5Vl9vIQy/5Q6b3BhfPyJ/6maeUJ0rq7XBdmDBsLz7fRU
	D5ExonGXpPuH9f6E0AcKZf6DjLRHu+4iT2o2F8i8SVOhnq3uQWeWBNKjWezsHFQYB2k=
X-Gm-Gg: AZFdTZfPo5ZyPYP4JvkbvL1SPd3Up9kg7pL5i2HUOPpwH1ERwwImZW7uLH+L9s5Ujoi
	svJmzlT5Nv9L9dAlXTHDfSeUAsL68q5eoHFW+FuSmD6wUavRPLZIcj2wIklVM/eNqUVk50l+Lkn
	hWSgP4iDdUuzkmBBDaB/Ynv6aVU2yyF0oEsQIIICX6A6XXhjkYq//zgKbThb2DpCydEIMjBg5v7
	K45zkGtyPlgq9lKiuqPDV0DvAwQv0wanIpRrH26u3kvbvzBQl3myI0dazkqdHFDKpGi6DZETdK2
	Uaum3CtBA+k4/dVn1sb5ZOiafUtRgKV3TzmoXUx27/8gCqJTzgph72ILM2Y+ecpmuTr2hq1XsxI
	eFqpAbZi1rt8EYNGyTFzAPhGHK1wfJznr8cgeMcsJKq3SDQy1bb/R5oXjaqoi7gjiKDxLifLXQH
	+mq+KgyXxTh0sZbmtjWm4hka/kMvkUEtuhyQAiYv8+NJC7oUeabKJFulveB+6wrI+ThH8JhEnDe
	SH4AC5jxtIH/wf+Vm2rIOjw+NPl2yE6J+KMzIKeZRBnzOqTKROnwurNyeqE0f3q7M7+4fifOeI/
	CdayczQQaiGOtiUcsNKh2pQjQNOuYi8++cnxv4d1SIea6vbNuP0wVtPnlpQyauMefBr8PT1Xv1W
	0Vl/kTvom9vfHxd/4g7XpR75OO8k=
X-Received: by 2002:a05:6214:3286:b0:924:438d:8120 with SMTP id 6a1803df08f44-92453360a29mr70378596d6.17.1797546702677;
        Thu, 17 Dec 2026 14:31:42 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:42 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:23 -0500
Subject: [PATCH v7 8/9] mm: use BIT() for change_protection() flags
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-8-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev

The MM_CP_* flags are individual bits expressed as open-coded shifts.
Use BIT() consistently for the complete block.

No functional change intended.

Suggested-by: David Hildenbrand <david@kernel.org>
Link: https://lore.kernel.org/r/9b5e1573-6fd8-48a5-a274-a6e7ff83d2fe@kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f0e5c2260459..ffe183cf5c5e 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3632,21 +3632,21 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen);
  * because something (e.g., COW, uffd-wp) blocks that from happening for all
  * PTEs automatically in a writable mapping.
  */
-#define  MM_CP_TRY_CHANGE_WRITABLE	   (1UL << 0)
+#define  MM_CP_TRY_CHANGE_WRITABLE	   BIT(0)
 /* Whether this protection change is for NUMA hints */
-#define  MM_CP_PROT_NUMA                   (1UL << 1)
+#define  MM_CP_PROT_NUMA                   BIT(1)
 /* Whether this change is for write protecting */
-#define  MM_CP_UFFD_WP                     (1UL << 2) /* do wp */
-#define  MM_CP_UFFD_WP_RESOLVE             (1UL << 3) /* Resolve wp */
+#define  MM_CP_UFFD_WP                     BIT(2) /* do wp */
+#define  MM_CP_UFFD_WP_RESOLVE             BIT(3) /* Resolve wp */
 #define  MM_CP_UFFD_WP_ALL                 (MM_CP_UFFD_WP | \
 					    MM_CP_UFFD_WP_RESOLVE)
 /* Whether this change is for uffd RWP */
-#define  MM_CP_UFFD_RWP                    (1UL << 4) /* do rwp */
-#define  MM_CP_UFFD_RWP_RESOLVE            (1UL << 5) /* resolve rwp */
+#define  MM_CP_UFFD_RWP                    BIT(4) /* do rwp */
+#define  MM_CP_UFFD_RWP_RESOLVE            BIT(5) /* resolve rwp */
 #define  MM_CP_UFFD_RWP_ALL                (MM_CP_UFFD_RWP | \
 					    MM_CP_UFFD_RWP_RESOLVE)
 /* Whether a MM_CP_PROT_NUMA change is for promotion only */
-#define  MM_CP_PROT_NUMA_PROMO_ONLY        (1UL << 6)
+#define  MM_CP_PROT_NUMA_PROMO_ONLY        BIT(6)
 
 bool can_change_pte_writable(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t pte);

-- 
2.56.1

