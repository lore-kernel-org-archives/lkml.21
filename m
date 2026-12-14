Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221975;
	b=WG0eH8n+oxYb7VvlarJN13zGBkNStYk8a80/71V68ouj0P2D96bXfr7XgIZWetEGFKNo
	 oeRKyEarFrbPU8n0TkuAmLqzuQYUr/Y1JW0ol3qpNfg9Xru04tNnW+29QepgQUA/5v7CQ
	 uou6pqI51+r0y3d64Y1X0C/t88PtTh5adIj2lz3IdhlexAZnYbCXQZtCE+nBF6DMZqHz+
	 GkH73RXJsZPSLOxLuB8AviuGfFmcoN8ZyHRMG2bmnhQi8mCOGa0OfAdUit01VIP/Rqn7B
	 +ss3fJ1CEEO3ht3MI+HWQrb0pZJe/TYEPPidEmtX+vgBkTCkmdKSQ4I2RvC9bEyn5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
	b=K9gg97AYlErF8o34jGG2qXJAcAvE7hn/6UrSkkfQJtKIsR0HidHdsQqPgv9rbdUONWsB
	 xK9Z1TLWRm83qf3G6QWEc4PajKIBx5rTq9S6mk2g1qj14kUzu1xEg2f70vEytR8xOLfO2
	 mgaMomXuYEDF9ghHTcv0vbOeZVNsO9Sm138SkT/zPU1al0ypNz2iqnTRnWx4neN+wF6rn
	 sDibV70n6z1Hv6g4qw5d68cr07ESIy5xzaSIafKA3lWLfqL1rZjggBIjUVd2l7DfXIcHK
	 YUp1FLgqX4wUNrhKWHT37poAhN1I3MYiOnhYGTTZ1oGu7X7HpE5Aag/E0jXVT/PpcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCj2n6eI;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E7606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0E7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCj2n6eI
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47b6d9f93so20064985ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221975; x=1797826775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=PCj2n6eIeMZmL4BvVSdbEBQt4dNqq/LVHbFU9//OL7VYAnYizT43F3lxIvNJxJCOLa
         RBf8/SQQjTO8APbf5LfVdzAUOmVkv6AXip8edCGAuYOE1a5xhONAk+1a5pkVxNO6LwzY
         FjBIKM7BB+52JEB5PKGFKkj63LnxqufSoCaTk4NnEvYQ8kgBR3FbHKR+AFsrbx/wzFrL
         EFRHSUSoZHlcVC6zyofhjsJ1LJki2zkNavWd4gvQ/YRe59yRRmR2mVS4lkBgVI7UtvIF
         lrRVG9ZjuGx/fi/v/6fueG8flyMvH16c5iCjWiQxDDG31iSH/3z6cp7XJpG4sVh0puGs
         MOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221975; x=1797826775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=R+fUENO97WLmTjb+bIULXIFI/L095/fwE5SsnCh8KdXUTR8uvuiYsI6kLErPUOtDyf
         0eJmf5t9uWa/UgJQeZ8rtGhvb85zOGMjBx4rnFfCJ8Rpz6TP+xDgxVD2LdmCfkreGnH/
         jxk3xDGLUSzL2XjNw+qNmfLRD07gbU9PEJpojJhUClzbulGtPxsMnwwKnLn32c9btv+o
         1sauFChVXqZ7TAv7Qw583px5SiD/Bhap1NlfcVYiRx07KeI0CbLkJLOzVHHnxYS9JYxi
         XUX85HFRACBGPYx21fPRO9LoSO3OSnycO1HH1En7nLjzvF6dH42Nmbk+6thxGaZnMOOt
         nTsg==
X-Forwarded-Encrypted: i=1; AL+hErH4JNjZfgN45g1bl0s2+hNRA41nyFZeX6Cq6HRw4dMqW9L6EpQC7jTNLdP6rYFzjJddYEOjKIN62OOXZcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjafi80yPJuta/UDGo86k0Mig93hbRw91JJ0HoSi0H9aYpXS2K
	nPNLj3JwZr/tB48EBoSC9GCgs9NGM8IGJChS+Nt+X/fMIsurvrotbUFY
X-Gm-Gg: AZFdTZd5+kmkDPLn3ainy6AxAKb0um7SVOp74WrAfGH4Z7dRTfQegKa0anu4wocaTMw
	hHEKWAr5K00QpbzB26mXZU/JNjaOMEGsXa8h9G+XRLP1ekVDpRzekVPCjXkoJDnPl94lFaF16R+
	GXgkb1SBBSKjtAAFU/DJKrJMJwV6D5eSbDK60X/WFIpZU0gdaUYmO1bgY1rWXvIjh90yOKZaitf
	cmcuX3vmu/QHggSYNoXiPL1iIGeY3rkOYYMpfijMnqjYtiqRKS3aq2AVKjGqelWIcHNwL1wy7NG
	9vcRkOxvO9REoznfimt7xfHGeShWC5Sf0FrGGa3tmwAMcpbmoNY+wffVDYvJoI7ftAXxmrvSig6
	ta3Tk1/xQAl2TQqG1cIq77Ro/vC8qWsMof8pzMNq1YR2cphrUV3Cg3UlQ09ZjhmEpRzSBYNU/ke
	DoUc/zNj6uAjaczAp947SQInBVS4xsnJDVb8gr05b/fb7xpTpxg+SDNBK9RLkdcIDRnHZih9vJT
	L4eiJvlKkpMC5L0HBrgcQYiWs5RycFvQ2PIHqMSvKqoWQNnGDgFBoYSopFMrlWgP6tNfQAK0auP
	bOX19l1Z5wVAZDylHsRoiwXo1qvh3n6ef4qEVTF6WPYSjkcttzMvy0kh5K0g7FMG/LfyIvoUOlN
	jx1ll3o98t2kdm1NSw0SAcxt4SzpXJCxWNhWXmfPpv9ORCmbsEpj2bFMfUcW1dsU4xQ==
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f4a973bd5amr38981745ad.41.1797221974529;
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] libceph: use alloc_page() for ceph_pagelist pages
Date: Mon, 14 Dec 2026 09:49:16 +0530
Message-ID: <20261214041917.2370-2-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

ceph_pagelist_addpage() and ceph_pagelist_reserve() allocate the pages
of a pagelist with __page_cache_alloc(). These pages never enter the
page cache: they are kept on the pagelist through page->lru, mapped
with kmap() and freed with __free_page(). They do not need the cpuset
memory spread policy that __page_cache_alloc() applies, and
__page_cache_alloc() is slated for removal [1]. Use alloc_page()
instead, as commit f97509aff515 ("libceph: use alloc_page() in
ceph_alloc_page_vector()") did for page vectors.

This also fixes how the pages are accounted with
CONFIG_MEM_ALLOC_PROFILING. __page_cache_alloc() is an inline function
in pagemap.h that allocates through the alloc_hooks() macro
filemap_alloc_folio(), so the allocation tag belongs to the line in the
header, and the two call sites in pagelist.c share it. /proc/allocinfo
with five pagelist pages allocated:

     20480        5 include/linux/pagemap.h:664 func:__page_cache_alloc

and with this patch:

     12288        3 net/ceph/pagelist.c:110 func:ceph_pagelist_reserve
      8192        2 net/ceph/pagelist.c:59 func:ceph_pagelist_addpage

The numbers are from x86_64 defconfig with CEPH_LIB and
MEM_ALLOC_PROFILING, booted in QEMU, and a small test module that
reserves three pages on one pagelist, appends 6144 bytes to another,
reads them back and releases both. Not tested against a Ceph cluster.

Fixes: b951aaff5035 ("mm: enable page allocation tagging")
Link: https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu [1]
Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 net/ceph/pagelist.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ceph/pagelist.c b/net/ceph/pagelist.c
index 40847d873cff..f848dfcf60cc 100644
--- a/net/ceph/pagelist.c
+++ b/net/ceph/pagelist.c
@@ -56,7 +56,7 @@ static int ceph_pagelist_addpage(struct ceph_pagelist *pl)
 	struct page *page;
 
 	if (!pl->num_pages_free) {
-		page = __page_cache_alloc(GFP_NOFS);
+		page = alloc_page(GFP_NOFS);
 	} else {
 		page = list_first_entry(&pl->free_list, struct page, lru);
 		list_del(&page->lru);
@@ -107,7 +107,7 @@ int ceph_pagelist_reserve(struct ceph_pagelist *pl, size_t space)
 	space = (space + PAGE_SIZE - 1) >> PAGE_SHIFT;   /* conv to num pages */
 
 	while (space > pl->num_pages_free) {
-		struct page *page = __page_cache_alloc(GFP_NOFS);
+		struct page *page = alloc_page(GFP_NOFS);
 		if (!page)
 			return -ENOMEM;
 		list_add_tail(&page->lru, &pl->free_list);
-- 
2.53.0

