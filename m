Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948437;
	b=nDl3QKwKIAp41GQWtRnLGoIAuSS9byHXh5lg3QUNoi3wIAEfCRJ00KEKn8vYBxUzSEt0
	 PbRiwtVilCs+3PaEmXzmlI+sNJM48Owcn9j1Bz/saySn4IQmL/NgEa0YGXkcVLp5LwTSD
	 T6yqmWjnnJ7yfPbFgzcxQfzqb5HMNnkVRI+dv0ANWU6e8R00ZxhMOSBVMPCNjpVRbML4I
	 zxdN71rSv3jn/ftqB12eT/ljgbVEjdlC9AaDpPk8jmooSlNtA3TmmTtBV7UX6TOzpO4rF
	 VsOZ7ILXyb3VTqhQQPq8gjFe7/6racYygFATC5O92bMFsjjUZ22UaF/xOty59T9+5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
	b=cHPyMn02Dfjy/TEKUmhpUjAWhlTCApoJGbEIWkEzdltVGExGduf8ycst/t6u+tpReCgB
	 /VdJv6tszM/BFckB0ep9jWoMz27XTvZhwLH/ShljK6UcVNtQbe8Z+tR/7mtpPTN4wo4G8
	 lnWor1nqtFwGkorNLTXvEhphBNXaug0pNLFIZVw6ZaIoM6cDBlyd0z+10vJcYJMOSdx90
	 5oBBhXm+xiCJAx9g+Mpg/oA4PijZYOc+1zhLvwGk1PJYp5ibrAUC9yo6CcDBsoMxJT6Ez
	 tkHeeotOjaNo+UpjwNTqRC8Ys2ANrpyKCMmBHVZceBAwGeflmtKvlIJMWuaveb4uyiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y7RABQOk;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BB9606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BB9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y7RABQOk
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0aa5aba4aso354505ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948435; x=1797553235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=Y7RABQOkGamyFs5x6emCqexRwN7pAWXNEwhyodpwUU5IFKkOpR7xYfPGxAdqumUyTU
         IYmXGfd/TooD0Gf6yBVz1AR/BaeFMOqLZVSSrwpdq/bgTLmpNQsS9JptYUIFCCzCRLha
         4FS2nyuvuNlfpun0RFtKJoAi6QeOsQKM+vc94=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948435; x=1797553235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=ssnJr5nsdR/xA/5a5OPi10FXzQArXd85p119Y2dqrY1wExE4WzAVL7tr2E294Fq8xV
         tlyiJuJyYPyvGQV7RG0UIexK0ZGoFWEp5WtP5jBkWCNjHvkuP/5vFUFn2+K/IlazD1lD
         aH7tAqjxddQqMqRb7n6XkKpjZlGwN9yX7NsICmO8xTK6xrvDKhqoxL5Moz4nzh61kjsM
         ZCBbOeydm8ScnNlZ39XUJ3w1tpqdxmaw8r2I/ostaXIWPFvdNtBVqmnMbj3/7rEokMqM
         ZiL2iCljY0EaoJ56NSKU3GmchbawK846swlzyOuZPUCKsDou/ZQNKDhEsQBCVoqq+1od
         c3ww==
X-Forwarded-Encrypted: i=1; AL+hErHpedWFQsJVAhVYJLhjChNSAIYXVI+wDApXdL/SxHL2kcl//F7OeidQdh+n2JnSKImHvrv5ArF7R+BT93s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBeDJwRSIwqbl89uYR9nh3gqdXwqdcn0rqL8xNL7TA2Ersg2KN
	ONUCFGfQ3MywTwQgyjICeGz0ZyqUIzLhaHlFtrbXnSYHV7bByBPjJutBIJcLOV1cSA==
X-Gm-Gg: AZFdTZeD+atOjziSnGTboQi2a4S//Q0UXpYTpSokLtoII6W0Fm2Y8FkNDc9PM5S1Fa4
	Hr1iNyXFx3T02WufsFHrCbxCe8ZNaeDd0z4en+EmsJ0kpoQO1WFxspW/xvEjS0SjNuH/ftufERW
	82YETjyY8G7SshEv+h4yDzoy6uiN20qMi70pQlYv2k1xWTYmGYf9E6+xkX1t+ynGqSTVAi7uwNx
	fih4+LHaJTkadw2c+Vt7oAdRwkt+/dE0yn96xzxiLkdOoVgsVmJrqJu12GBa2GFPDLG/l/zhZ7T
	Gp8sEwmS0yXuU5PDLMciqbNjSwXQN7Y4RSnTQOOA5q/UmMYeV+khn3lSiR502d8OLKOTsJPRxVQ
	S3Sz9I9LiMK7eLJ3hygQ9QIAOb3XQvo9Bl6uuINKoSUhW7WVp/H7/8MoUEpZ8zqsUHotxIsRchy
	aMfePSUGnUSNeDZhk1eJO7/VIbTRl9qcAbrpU2jYMI0pAKF/OEn2yvQt0+/TcJS6faCygXpdKhI
	erR1EGw+DSrINm/lZl7D57IbG3h6jmyXTmqfKRLdfskfWamAfUFyzZqfDiyNgLn3yILsoIYHz33
	sKEE3xQ7kdjm3MC2zLA1Ps6fNzhxmVscHvxtJdNXnEmgWNinfg/zwNbbHdIvTPwM7sHR8oe3ODg
	Hx2AyJsQhkU1IRmU=
X-Received: by 2002:a17:903:41cb:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f47d28632fmr12530575ad.4.1796948435379;
        Thu, 10 Dec 2026 16:20:35 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d99247bsm3259685ad.40.2026.12.10.16.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:34 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:26 -0800
Message-ID: <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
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

Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
non-movable user pages also skip tagging on allocation and poisoning on
free under CONFIG_KASAN_HW_TAGS.

Pages that userspace can map with PROT_MTE must not carry an in-kernel
KASAN tag. Otherwise, tags cleared or written for userspace mismatch
page->flags and trigger false positives when the kernel accesses the
page through page_address().

GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
(runtime gigantic hugepages by default, or any buddy hugepage when
CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
false positives, as well as the same mismatch on GFP_HIGHUSER shmem
mappings.

This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
allocations by skipping per-granule tagging and poisoning. On an
Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
/dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
close), and an app-loading OpenGL benchmark improves by 15-23%.

Trade-off: callers that access GFP_HIGHUSER pages through
kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
Generic and SW_TAGS KASAN are unaffected.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 include/linux/gfp_types.h | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
index c1331bf0b239..f4c2a9f9cd89 100644
--- a/include/linux/gfp_types.h
+++ b/include/linux/gfp_types.h
@@ -376,8 +376,23 @@ enum {
 #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
 #define GFP_DMA		__GFP_DMA
 #define GFP_DMA32	__GFP_DMA32
-#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
-#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
+/*
+ * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
+ * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
+ * free. Pages that userspace can map with PROT_MTE (such as anonymous,
+ * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
+ * otherwise userspace tags will mismatch page->flags and cause KASAN false
+ * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
+ * allocations.
+ *
+ * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
+ * pages via page_address() or kmap_local_page() use the match-all tag
+ * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
+ * Callers that store kernel data structures in these pages should not use
+ * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
+ */
+#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
+#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
 #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
 			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
 #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.987.g2ec0ab4260-goog

