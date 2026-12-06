Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530921;
	b=l2CPuO+QwdNSuGUTraSo1E4tU7hjMv7xI1mWgWpx7Oje/rK3zuQ73lZ8pg+/6rfJE+li
	 aBTRHtRBAqzRNUPks79UTDyPaq8AcK8ohSWFUWwwR10RKZFE+rQuytbceU6hE23Yuh+nl
	 G1mOm6FSpqUBgUyKaQHnRfzu0if71yU5/vdGrPlTHi4JCFKXTVxqs9xrh4DRh9uxSXOsp
	 TId2cjXMbaLSxEejHemwj2NqWPHytkgtrY19IcFnhe4wt0QKCFAyE2cp6Oh4dwTXb86tZ
	 iFNIz6ElnoqU5ot2mUktOq1pZrWNQvfWviODD1N8El+2BC5zjhFe48aBn01izAU0lcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=In3nX5z1wvHGAvaNUEckwqhLuN+HB57cm3BNVay8CtU=;
	b=eXrU45aDZ4s8ewsVQpR2tp9xt6VvZb+Fn8HijHnrvXdx1PwtAnTjsn4pBsizYLcFqzBS
	 pFpPXp4dTZo5d6RIAJt99d+a65OmCP+PUoQkwtZqIL631eOSQ+Y199eQtaIAJBe6nXW91
	 zXkfgIJnbySeVD8QsezLL2PPbuPO9PdjJ/gwgI+idZ8dj9Ji/IVEPvQMZ7ozYcbz91F1m
	 RTST8lRWfST/qr2EZhXDmFablwueFG3JUPemrhhSLjlIIoIpQ1N5YDywF38L/st0gGDkG
	 8JT1mtiHASts9CQWfXHiDBcHBftGYoKxsT/AwTxNbM9mpW0W4LXMm3phLX4esG+gWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyNdBSV;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847A8606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyNdBSV
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38747f42472so3680255eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530921; x=1797135721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=In3nX5z1wvHGAvaNUEckwqhLuN+HB57cm3BNVay8CtU=;
        b=jeyNdBSVPSC3TsOUHCMVh6MV7BEfUkFK+9TvxDQuW1wFPf5/dCUHlzGmV7pFbZ8zyl
         BwhILV6H3+aBD+Uh6PzXdyEMj7IhUCUSoXKHiIVahzhlQgeuVOJH69TFMnJzKJWfcLAm
         bRzRcuE2oedap5zniNWqDQq9epAtHtGYjx90IwjZsARtngRaemYEITCFpTisczOcGrmC
         2r7LEwA6CI+IC1dZ5K5Vf2x7t2aqkWivnSlPzvJGj0PLMOggs7/zKiRmCPZH1mqWbObr
         4Sr+mlSGaXti2238+flgmA2KdYhbRkl0Q7vQvTATP54G1EG8q8iTumN5P1fKDRvZtn05
         9U/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530921; x=1797135721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=In3nX5z1wvHGAvaNUEckwqhLuN+HB57cm3BNVay8CtU=;
        b=tEF/T6AK8w9qJO0sr00WzLZfqEXzI7R5ciSNaCPABtNW47bp1R32o6aq7F7nui/yVL
         UfQdnCS0NnWhfEp5mAvck4S/6shy7lqd5fvFsG0YvTppYqi5lmBDryfjkIOa8lUzWEKZ
         Dj2pPmJivSoEqnm3gcBU/yQGX6WH8C9ZiS5zMtyUcM6RGzET/Y3xtDsMvpeO1SDEJE0S
         I39LkpmPXd2wbE3UC3BJckH4DzUFtulnpcMbgMJbdAGZ55NonCQa3RJTFuWDEXekAuuP
         OSupLVeZNzoylVl+rvwSnY+N10t6RjUh6E5tJg6CWvedFmDGjWn3p4ockn5yHs85XqLX
         FQyg==
X-Forwarded-Encrypted: i=1; AL+hErHilWCWs20MZL1yrMfSRL8Ehxam5stwjcTM5zSVXghZJ6e7neUoluxqaMDwmcH6jFCleRA7KPYA0/5q0do=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxionwp6Cqhk7XjeiuHjvKyVr4aduopSY7bIxLVO+ehAvzZxoX
	NLI0Sn4N2b+HZ2ZANt2vc/JYMXLW644XBoTrxvGHATQyDBgL+iIZO88B
X-Gm-Gg: AZFdTZfPR52ceFN2EYW02uIGb1idJjUnmPZV/hJgBy1yHyfXkXyhXLmBrP9wK8iqsuP
	igPcmlvt/ZmuDB44lKjPHPATXcg0VFTvioPEyl07mwA9YLZnkR0/2TnqTk0uYqtGmOUGSkdY9dI
	ufD+Sx4qkZ1HjER5UAQC/hfe3uwkzLiVM0AyX4E+udH0ipeyi6d8O/Q2C1EzrfvfYa1Ll7OCMLB
	IhBDfdUNg0dgBKN5oCtvNXKei+c7fCjteJj3jYga1qJoDTGV4UJNyFcRkzxdS6Tj5tntGL3Un3t
	AdM0dGFpmtpcyQty7panHFJvQBbQW/9dKmOpTYwrQnVDSQk6HbiS0js38sSf0y/MlqXIML6YoU+
	cg1eBWntAK/gjQ9kVRwZTxtpG2oaI9jIsZJ/z4X2uPTfzyi4pWTmEyjs7ACThnScnncq2XZYhlc
	wyOk3sOGj4YX3eqSD6Kj6cE0FFtynMp4wW5yINmrzkBMjyE6lLpB+b4joh8hFqsWx8tt7Vh29kN
	9s7GJNUwfK9OtOEoyAydTEKSKNA0VWhKMIb144NilE82YqughYZIJbmQXv2nC4IfdbkWBbX7ECG
	6m6vWdm61Lb7tPHS29S9JFYj59lTv4YRadFHjrtseUDP/jf70vN8f9Q1EfJoNiayaw==
X-Received: by 2002:a05:7300:e116:b0:386:b429:fe0 with SMTP id 5a478bee46e88-387521656bcmr7441758eec.16.1796530920508;
        Sat, 05 Dec 2026 20:22:00 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm28661760eec.3.2026.12.05.20.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:22:00 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Kairui Song <kasong@tencent.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	Usama Arif <usama.arif@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/mincore: check each page's own swap slot in a large shmem entry
Date: Sun,  6 Dec 2026 04:21:54 +0000
Message-ID: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When a large shmem folio is swapped out, the page cache holds one
multi-index swap entry with the swap slot of the first index.
mincore_page() gets this entry for every index the entry covers and
looks up that first slot in the swap cache, so every page of the entry
gets the answer for the first page.

The swap cache can hold some slots of a large entry but not others.
MADV_WILLNEED on shmem reads in only the first slot of a large entry:
once a 2M tmpfs huge folio has been swapped out and has left the swap
cache, MADV_WILLNEED on its range makes mincore() report all 512 pages
resident, but touching page 255 or page 510 still takes a major fault.

Add the page's offset in the entry to the swap slot, as
shmem_swapin_folio() does, after checking that the entry is still
there.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on mm-unstable 2d2d9f22c9c7 in a KVM guest with KASAN and
lockdep, swap on a loop device, zswap off and a huge=always tmpfs. A 2M
file is swapped out with MADV_PAGEOUT and memory.reclaim, then gets
MADV_WILLNEED. In three runs on each kernel, mincore() reports 512 of
512 pages resident without the patch and 1 of 512 with it, and touching
page 255 or 510 first takes a major fault on both. With huge=never both
kernels report 512 of 512 and take no major fault, and the mincore
selftest passes on ext4 on both.

This only tests that pages whose slot isn't in the swap cache are no
longer reported resident. I couldn't get a slot other than the first
into the swap cache while the entry stays large: MADV_WILLNEED reads
only the first slot, and with swap on a loop device a fault on a later
page splits the entry. So a later page being reported resident from
its own slot is untested.

This leaves MADV_WILLNEED as it is: it still reads only the first slot
of a large entry. The patch applies down to 7.3; 6.18 and 6.12 need
their own versions, which I can send.

 mm/mincore.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/mm/mincore.c b/mm/mincore.c
index 0fe50f8a7e62..249078990071 100644
--- a/mm/mincore.c
+++ b/mm/mincore.c
@@ -85,6 +85,36 @@ static unsigned char mincore_swap(swp_entry_t entry, bool shmem)
 	return present;
 }
 
+/*
+ * A large shmem swap entry holds the swap slot of its first index. If the
+ * entry at @index is still @radswap, return the slot of @index in it;
+ * otherwise return the slot @radswap holds.
+ */
+static swp_entry_t mincore_shmem_entry(struct address_space *mapping,
+				       pgoff_t index, void *radswap)
+{
+	swp_entry_t entry = radix_to_swp_entry(radswap);
+	XA_STATE(xas, &mapping->i_pages, index);
+	int order = 0;
+	void *cur;
+
+	if (!softleaf_is_swap(entry))
+		return entry;
+
+	rcu_read_lock();
+	do {
+		cur = xas_load(&xas);
+		if (cur == radswap)
+			order = xas_get_order(&xas);
+	} while (xas_retry(&xas, cur));
+	rcu_read_unlock();
+
+	if (order)
+		entry = swp_entry(swp_type(entry), swp_offset(entry) +
+				  index - round_down(index, 1 << order));
+	return entry;
+}
+
 /*
  * Later we can get more picky about what "in core" means precisely.
  * For now, simply check to see if the page is in the page cache,
@@ -109,7 +139,8 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
 	if (xa_is_value(folio)) {
 		if (!shmem_mapping(mapping))
 			return 0;
-		return mincore_swap(radix_to_swp_entry(folio), true);
+		return mincore_swap(mincore_shmem_entry(mapping, index, folio),
+				    true);
 	}
 	present = folio_test_uptodate(folio);
 	folio_put(folio);

base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.53.0

