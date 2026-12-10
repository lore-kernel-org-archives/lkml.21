Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882070;
	b=sjCNoxXfv+Rffz8T9+raHpN6tw3u/jWr9nHW+1CwoAyfCUgMygzisPkDXCiTgbs1KU6l
	 W6wBw5MM4X3T9V9sFiPttzdFEln8JsrP+CBmXFiSt0/MZQw1ZA/VFv7LfGHYBn+RqmWP4
	 Z1vNZXF/XHd3JqcRsZDZlE86dL89dbSlKFRQnDz11aWzasNRQofhv659ipCP/2gHzdIJe
	 zNSCE8ZriqBbIXHggUK8f+Z87h6NYXgaICEeblUkdCKOO0yJfshM4ZI3y72+E97fiy0XN
	 LT0R0MXrPXYqep6d7XDpacmOrEVWxpcUBtIr7nPc0cby/80OvHYvu9XGBRv8cKgUFaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
	b=uq4AZD+5v4k+8m7lhGpdQ6czXEELxXcMLnJj9gUG/oWTah+fUX3Kepn1/B/Dk+BlmulQ
	 mBgVdbHrX81jYnA/utQbO5BhYgFiCe1I9kXELhU2eve1zJBpwwTWizGsq3vuIcJtn6N0T
	 WkVUMmu/p3VKZD34yobnV9xIsqSrnUNSiquRL3zSXybDVzJfJS+1WHjjTqEneNrDHdpwI
	 deeq6f/vsuXmG/6CFSySvsX8VZIBV2OAMa2wpDZG0DZsS3RS8QZPHp2AVHyoPy5JYxqsz
	 GlwRQ5j8wFch8YY0/lwBsEB+4CnFxZfkNhChyeRXPiyNCaswPjnyjA/FbHU5JxIz2AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=F5i6Ne5J;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C51606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=F5i6Ne5J
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so3821168eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882069; x=1797486869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
        b=F5i6Ne5JulpmJd1nlwOrWckvuMPolXjcd0sQt9i0p/XN0com/NIE5BWcut9JwR7H9d
         djKJL9DsqjJ+i8vpTDc2LZXCFCZcP0BuKjYP9iFKk5xv2WVwgaBF87CrVd1Vy8alXIZy
         BExzQU9aBM9gydNvd+LkrxQtPo0tskgTLRy94Q3i83r2tzs1VtpTbtObZgiOUR1HtR7J
         R51VtKAk/Hq6ig20nZsd/GlvoT7+BZQSXpCL5yAuwVc7ywJ6poHdBKUPJgHavaYqWw2L
         lxWb5XO74QekOiOuYMXwEjjRYsGe66Lb2A61xFnveGYuMYWcNv8l6uLABFrPGhEOXO/r
         hqRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882069; x=1797486869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
        b=AEvke9wRMot5b/dFjBzttfjgciecSScOkr9qJQusMyQAO5eriP88DUFQPeGViP67I2
         DIMsoAG1XUgC2QrLeExixp3jQoaDYkI6SxwXPYWavumwoQjFIQF6spNqp+WalQLkW68k
         dyb2wrqro3PUz8FQNQw0efKG18MMaIYYuAXtPwn5qPIrjjN6w5WNxX1fQ7wfNn1Vangs
         h6wUoyG4kk19C/hpOBmoClcjKnGxuzyhiJZd5S1/u8jPMi15Bkb1DxLJ8T7yGGx5ZRfN
         qqlrPgsoWFJoiIXO4c7yi4M+s4R1rFeJLS8AuR31RC4Zry9A8KYlxG1FWSzX6lq4rmjx
         Pm0A==
X-Forwarded-Encrypted: i=1; AL+hErE6tSP3YD/Z7+mxbMn5CNzlfvtlOxjXvKa204hisq/xvtF62y8d8pSRum2LDo0i0m/VpB8kL4FUR1FTfrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEziOORCegqkxhXGrEhp4Vr52en6gwVon2BQwLjkbiWPOgT5umh
	IP27T6hFNgjxjWAnAGxqsd5zZky2etRM6d8u2H0C4DoAsoDGo1Sw8piPo6Yqwtg12UY=
X-Gm-Gg: AZFdTZdFU1t2UHiOva8O3vzARQ9xsszInRvF1ZFp8NTKX7N69zVbnpePR1YzHeDJU0f
	5IiRcJ3f3qdnwmZkMXhUVb8LUUYz/3LeRK9B4PHcjo9rm3ZG8PLfTeVA87Y9qw0C2zXlQPYMiNv
	iKwBukjAqdCqwMRxh/Gb4BfjTyNAgT/w+6YI6ZsVVxgA3g9IIrs9RLhTiR1d/rb1AwQXUFgcM+t
	jEss8XumuFisen+6PgDUT2Qf0T+T7d6137yZuV+i+rZ8zuoZ5scI3uVSuiaxmY4j8Vyru2G1UX8
	Ig6XCELLu/8l4JFtvmFlvEpzy2aBIiyA4XMRrlaIlrFz6vo2042M9YwHy9H7bjd5fR5xWAeH0IL
	qke0wva15+Ayq7vLYFW0vBtgAKb2Y/KBVtnJTUU+T7plAOBmoYfon1ML4Ez+ltxAiNYiWV9sJu5
	zZtbBYwjl95klkI9YaxtGmmcoGss+uYzdTc/gVrmgzKAc5wg17+czTyQxMk8JpYqVVomSN1Ltof
	mTAspS+GMMEJUXHJe7ro5ec9X+5RkfeKfMlRnnjvOmoPg4oxFIO1rF1a7GXczex0qPRipRVbhX+
	BQIFW8xxV3zWCYofJj9G36IVVx+spprm9y0btObwPqCK5+bK5pQ68s/X0J35SRpGc5FrBDpeRo9
	JZjr0QEf1iRfC
X-Received: by 2002:a05:7300:4f26:b0:384:b001:4350 with SMTP id 5a478bee46e88-389bc5418famr4692350eec.24.1796882069089;
        Wed, 09 Dec 2026 21:54:29 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:28 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] mm/kasan: honor page-table allocation orders
Date: Thu, 10 Dec 2026 13:54:08 +0800
Message-ID: <20261210055409.21985-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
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

The pre-slab KASAN shadow population path allocates one base page for
every intermediate page table. This does not follow the generic
page-table contract for architectures whose tables occupy a
higher-order allocation.

Allocate PMD, PUD and P4D tables using their respective orders and
initialize new P4D tables like the lower levels. Architectures with
order-zero tables retain the existing behavior.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/kasan/init.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/kasan/init.c b/mm/kasan/init.c
index 66a883887987..20eb8797455b 100644
--- a/mm/kasan/init.c
+++ b/mm/kasan/init.c
@@ -168,7 +168,8 @@ static int __ref zero_pud_populate(p4d_t *p4d, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PMD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pmd_init(p);
 				pud_populate(&init_mm, pud, p);
 			}
@@ -210,7 +211,8 @@ static int __ref zero_p4d_populate(pgd_t *pgd, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PUD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pud_init(p);
 				p4d_populate_kernel(addr, p4d, p);
 			}
@@ -271,8 +273,11 @@ int __ref kasan_populate_early_shadow(const void *shadow_start,
 				if (!p4d_alloc(&init_mm, pgd, addr))
 					return -ENOMEM;
 			} else {
-				pgd_populate_kernel(addr, pgd,
-					early_alloc(PAGE_SIZE, NUMA_NO_NODE));
+				p4d_t *p4d = early_alloc(PAGE_SIZE << P4D_TABLE_ORDER,
+							 NUMA_NO_NODE);
+
+				p4d_init(p4d);
+				pgd_populate_kernel(addr, pgd, p4d);
 			}
 		}
 		zero_p4d_populate(pgd, addr, next);
-- 
2.54.0

