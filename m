Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517832;
	b=E8xzguKeakyY9RgAVlZs26AyByafIUM9yLUve72tXHuC4Y+BB9qPjzrnAqLtn4TdUkvS
	 KDzIwtA//CAhi6B0YLknvSMfRgJRyarf4iLwfDl87Hb+A2fpZL+88y2uDV9XYkgkngw5j
	 leFVnpHfHoN6Wc5xN72h2j0Iiq0qeO97O3MrENZhhRXl/ml0rqr2D/xdctLuehfyay0XW
	 +LdGYzyVEpx0whD2ZGqNT3rXjHE1EUYDXf4P7i94v03t/vBrjZ8/ipC8TUU749A3JnPOS
	 EkW3IkxyYHOxfxkw2w0NtAC9q9Tlb0MbGpa6Gd8lcEM6z0/5aNSdMdmcW8EHN9HoCxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zbFv+/zRT/tYtUxRnXcczz39tsR/Pm62fLdvNUFk1EU=;
	b=dx5cs5WHRNQzTBbrgEW1QApXA73Zd7BXMIv/ugnL5qvzu2tudUVl9d0HPxFzcXZ4RaeP
	 FNjFvwui9vkNvcDADiiX1lJ2Vb7+QhhsBzjJn6JWWW7nSqv/7V1lJbDjRNiOLE90mLIiq
	 aoVXhwumOuByafgEyu3fMya7QFC5df/tBKFG9TfA16VhfRRXyg82aqn4F0+tLxEHv12yB
	 wMKVZ0/guwA/I6fkI0t09w4TY5jmm3T+rnSbZ2Y9qi1W1xSWsXd27xMUWVNl2LlrQb+ln
	 a3o/3HMKr3J6Qgt3n0GqsFywOrQcsTxed5yMAExVQSUHJI5RhPUBbNTna+f74GNcTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkL89s61;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DF7606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkL89s61
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3686011c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517831; x=1797122631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zbFv+/zRT/tYtUxRnXcczz39tsR/Pm62fLdvNUFk1EU=;
        b=NkL89s61nGyQcRA4/bYShsqxzTjQFeCERzUWW1LPm2tlq5m6SxSU4ERnR7jRhhm2Af
         xg3m3SZb/esJCWy694OmXWILcUnycj4uxaC1Lot0x2pxUgULc++hW7SpK4UmByM3aqti
         qkiPYSqgkdFIydeNbsjoCB0WwyqDBw8MKGN8rjg7FAlLHuSyyOKZ83xdemmp3liFnaSs
         q7Z+zVob+1qK21nWA4y99E6NzhgBV5srrqL+bKjxsJzb6f3x4Z7cyjZ6GFUrJsYpf30o
         Jz3lUnnTh08lQgPUrfl5rXL8Ho4bLt3paveAi7ykmdm65jGthmrkrJpXhZ7nbQ4rRnzB
         P+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517831; x=1797122631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbFv+/zRT/tYtUxRnXcczz39tsR/Pm62fLdvNUFk1EU=;
        b=LFl5B2eeaO3MzLUnkBN5q6wooM3mr95hHrLr2YFHtIBQZe0woPoSI5KDFVMdGBAwtw
         9kLXjGE3kY6kwReRkEMcEyE4W+f/u/jlLAOE8najOd6mDHc9OcHnzJG15Ei6J4t4qcP1
         7G1FGib8e+VqBu8YYge9sAug/oNqB/ubgryViGU9Bqs/yZn4HGnBHOTGJiYxwKMbwNoK
         r7WYDB4+v/+6k/6QztMFxWu/HhCM4Uhj6qz75WiSdHY+H7L0qVyXjdrrcHN4QuNcmeUP
         f7bFQCqvxAQqJUVDYegmMDzZ8bNIQXjD8x2mckZypeA7Qx9ekyWC4Lu92VTUZ+j9W1g5
         XRTw==
X-Forwarded-Encrypted: i=1; AL+hErFoNXAGXv1g/rhmg7yr4FHLyMvZvtGNdnjwJohewD9UbhS2zIEi7kKWjvFd/IVhhb9f1kAYsrlMPZz3mgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Esq3VyjnRcCDg2eqyvahnOFjLwc8l6ep4npH3scPCLpTPvqtT
	lXjZkPllxSLEbeLcm59g6K7WEnHcdM7XBnv412NTZYnOJPaD19OOSwxh73b5eQ==
X-Gm-Gg: AZFdTZejAaqZsyJ3cL1ojxXGG/hYJxwnvpvhq5xr/xg2yoCWI4gSHOkdfwKO+4hp4DQ
	L3uEi431J/kDC+QSWmh7v4ZGdswfQ+M2xrwWQCZaDAqRb3XPTs6q09pLsCFzj/dgE9Qbd6fePWv
	WyNtMcAE01yxHqCbMUe8F5N/TN6UufPn3FE0L024K08puS3ubkyRvFkoRMNjBoz4IIfJtIGoWSv
	tBwNlcMF1MFeMrti3EmgVm/xhc/pW3Do8H1HlZym3APRWNgL3s9ADWnuhOp+bW2a5jX6kzz5VMe
	YKODjq6/hyTcckWkUT5cR6AJia082lYInemlWsa9A59MZXOlSg72Tb0c9mTxftF7AoCwc9NEb1+
	VSeXrEy5m9w70AFp1uddnwr0sdTviUxj0jF5JL1tCGjsjOgH2uyGX57sRqMbB/yDHCxSphqdCEA
	pTMxb6i4gH5ccVqUC0GAHOGdG80W8uZ5vZWVmt1VjUFRaYOjTrgkyATrnhBlw69Pa2c2c4Onais
	XMnLYVZ04ZW8+z9T2A1JSB9iWVA14uU25XbT66rnEAedm36cylJ1HIcCxb6gQ0KxMRyDwtRvk/v
	irUtFAKQwX6P6hH9ZdYyPWn2EKFTeYc72u4gvxg=
X-Received: by 2002:a05:7023:e60:10b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b5d70c474bmr5887188c88.10.1796517830622;
        Sat, 05 Dec 2026 16:43:50 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm23120487eec.6.2026.12.05.16.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:43:50 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Davidlohr Bueso <davidlohr@hp.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Zhengchuan Liang <zcliangcn@gmail.com>
Subject: [PATCH v2] mm/hugetlb: stop hashing address_space pointers for fault mutexes
Date: Sat,  5 Dec 2026 16:42:39 -0800
Message-Id: <20261206004239.3250411-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hugetlb_fault_mutex_hash() hashes an address_space pointer and huge page
index to select a mutex from a global table. An unprivileged process can
exercise it by faulting a HugeTLB memfd mapped with MAP_NORESERVE. The
mutex is selected before allocation, so the hash remains reachable when
no huge pages are available and the fault returns SIGBUS.

Fault timing under contention reveals whether chosen indices share a
bucket. These collisions allow exact recovery of the mapping pointer over
the allocator-valid address range. Since address_space is embedded at a
fixed offset in struct hugetlbfs_inode_info, the leak also identifies the
containing hugetlbfs_inode_cache object and replacement objects if its
slab page is later reused.

Hash only the page index and use mapping->host->i_ino as the seed.
hugetlbfs assigns each inode a nonzero 32-bit value from get_next_ino()
before exposing the inode, and the value remains stable for the inode's
lifetime. jhash2() mixes the inode number before reducing the result to
the mutex table size; the seed does not need to be unique, random, or
secret. This keeps the same mapping and index on the same mutex while
varying bucket selection by inode, without encoding a kernel address.

Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
Cc: stable@vger.kernel.org
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
Changes in v2:
- Use the public, lifetime-stable hugetlbfs inode number as the hash seed
  instead of adding a random field to struct hugetlbfs_inode_info.
- Make the resulting hash const.
- Explain the timing-collision recovery and cross-cache impact.
- Drop David's Reviewed-by and Oscar's Acked-by because the implementation
  changed.

v1: https://lore.kernel.org/r/9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com

---
 mm/hugetlb.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f0119f440..a0f25fbb1 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6295,13 +6295,8 @@ backout_unlocked:
 #ifdef CONFIG_SMP
 u32 hugetlb_fault_mutex_hash(struct address_space *mapping, pgoff_t idx)
 {
-	unsigned long key[2];
-	u32 hash;
-
-	key[0] = (unsigned long) mapping;
-	key[1] = idx;
-
-	hash = jhash2((u32 *)&key, sizeof(key)/(sizeof(u32)), 0);
+	const u32 hash = jhash2((u32 *)&idx, sizeof(idx) / sizeof(u32),
+				mapping->host->i_ino);
 
 	return hash & (num_fault_mutexes - 1);
 }

base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.34.1

