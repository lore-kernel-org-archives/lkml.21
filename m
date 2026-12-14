Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257852;
	b=1tw31TF/YZW00BDNU7fJNhvNlEdfEGSBjxXFEQcNNxoZ6E9QYro9HafI0DqRSCzCpcXV
	 V0Vvi/DEq713EMAJgmBvfuZXgc+VLamtf734uAfvJZP0zcMJ3jmOQpLjA+Wpb/V9RzoC0
	 Wr9dc7E35ljgU+GSFGb2/hiXqL5+sJJI7M7EKMB6hX1PpOyp6XIvAScsDQ6e1TJIMTHe2
	 W1lRvUvHB2G0FlMNwfrVZNXXLWoE0IHa/d+ALifkZpDFPC8fN+sBsHNGkkqDzOePcLBmX
	 PrD1U4ZRuP5kgsmntvhLtISF1StycOnqQhE38DR4hQJS98vLnrsqmlGpmYEwY+G/mpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B1gMMQdEAemyBev9Hi5cYP4wAP0FkmwGkxhLdsNeyJI=;
	b=SWm/MyZ9xNGKiZl38oNjB4wCDiSuKSeGJhymZWQAdnmeRzv2alYG1is7oCUfClg+LbK/
	 LXrwOvk0B5Rf32qDZCqNARGFuiE7EpBcLOMvh1W2/Zuo2CEgaUpan3MIz/3QaPW3M4u2x
	 i8+kA7e2DBdVI05YZoMcBoqxKlK8DnQxAilxCM8LZxqihROLVqTU7tULioUICclgsQZR/
	 1x5k4L2YPLPhF4lyz0nHAdui05IAGq/7+T4DGgVRVajPokNnomQsF47QN8N5IlgwFGZQB
	 JYGUzXWMn2RDQ8Oify8/GMCQ++NCkwpyS1QYFmKqPCOdMPABLG8GphtDnhbAj2brxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9fY+ELE;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFE0606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBFE0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9fY+ELE
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f22a8515eso280849585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257851; x=1797862651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B1gMMQdEAemyBev9Hi5cYP4wAP0FkmwGkxhLdsNeyJI=;
        b=k9fY+ELEH3XGC/QjUE1G6ZDGBe64YPpfmObHKBrCAqMwJfYK62fNqQ9bDw4Mb776zB
         y1MxkVBz4ICU0psHxJw7WqpF9T3ZfNzb4NWPT41Jt+MHyja4p5aCwbAHDejFfYyx1RN2
         BxbDWm7x1oORzOkL1y1ZInTpXQy1XHpuj8IPArhir/A6aRf9UYf7IMPnZ02qh4wxanMw
         re8BVIARUXO6mw5kPllHbzH5P4Lchyq/KPOOy6eXDTeRwiC9Igc1up7tCfh2aMSWMING
         Q7AR5Gxb4OuTdzvJUc/K1mo6XxPXORpMgsuxT9Vwucty0YSiWDKQJ669+3eVEcnVhZpv
         pg+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257851; x=1797862651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1gMMQdEAemyBev9Hi5cYP4wAP0FkmwGkxhLdsNeyJI=;
        b=VM4Kh74zv3JIx9hyC9beaXF0QG8ljFBoWmLu0vki2AQDdPQ1pDY1vNeE/m1hD4V8YA
         YkxgMFr4zj0ve6ldWoI749yE0x6KW9/8AYQT1iUEDU6w9T+AogeRNZJf4LWk6y/1Y+wK
         FbeUmlyeNPgxygST+KPTQsikA9nzkqPANtZrKXxJVA9PwvDCQhgr8c7NBSxqiRGpQQhi
         hoSQdGofJfyev7EGFrARTyu9ZiyfHKLgqT9RTLE2N8M283rC2cVjzU2ak8scLjML79zW
         Ou2GJUSppCt6b7iHqV+Mne7Gw50zRcUTZxoE05wpjtVPa1LhHwYjWeDKSv4XAUljd46l
         fLdg==
X-Forwarded-Encrypted: i=1; AL+hErEg5/Akj4hKjeBwssD+YnaySQz23I1OK+GbgWsFOohxn0x/mpyor5Vy9t78JhTXiS1VjzrLJwMB/vwu/gQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xarX6uHnta6VI87/bF1RZOHXhm3oRFYK07QdAy2w4R1PTDf2C
	r8DmfD681GU5Xp7Mm18Ltd7gTFvCad7OiR0TrTP9TjTcvJsAEs+o67VY
X-Gm-Gg: AZFdTZczsBHCD1KswAuqk0VjxmkY6bRC0MrHjiEW87UY91D+UpoljMVViSCiDkZyA7O
	OAKZg9OCbYvAwakQ1N6Ssgkud92s/EkEXHumPOmZjhGuddTuw8QTDjwjbcXVKpzS+p3WQKE3pDs
	STSF3jELRHrMKExkX8Ne8JoJjS3uOMs2wOPVltoiWG9w1hbPjf4mN02hVgbnkctNofgSnscRyvN
	AEpX4u3BEAiYniQRksAQX8j/DLXU1I4HmmVE1hYxv7i18DTkvhcZXH5dGD7oc5/dLeW+oPxHLGs
	zCPhtM6UbmN50UtypKu9R8iLTC6Blvso4DJVwU4srcI5QxMPUWv68THJ+gdgf1A4uHXgT0D65YE
	Qw3hJiW9vJ7L3LGk6ph5qknehyfIELNbRtCpp+/LmWmUa6p/FghtExtmRWTKorbn8y4C9Cm6vbf
	Df+X8qweJ55G2MzjAKRavmn0/wciTfdJGUfUKPhtiBvDfiy6bKeKNtzUtKigtwTUX/5FGM+QoMU
	mpMc32Og04McxrWWmMsx5u5PH3RY8u6tFlyhL1wPg7x5mQkr2hclJU7OI1V7vHjXR91sIndJORt
	6l+5pjEyy/ydyIhBQSmL+ayQyfPPOJLxRSUg+wtHpnNXtnkn1raIVJh6pJI2
X-Received: by 2002:a05:620a:2941:b0:94a:86a:4977 with SMTP id af79cd13be357-94afde6e9b8mr1378307985a.41.1797257850577;
        Mon, 14 Dec 2026 06:17:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27327115sm413682985a.24.2026.12.14.06.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:17:30 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH] mm, swap: don't retry swap table allocation from reclaim context
Date: Mon, 14 Dec 2026 06:17:28 -0800
Message-ID: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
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

When swap_cluster_populate() can't allocate a swap table atomically, it
drops the cluster locks and retries with GFP_KERNEL. Every caller of
shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
apart from waking kswapd, the retry can't do better than the atomic
attempt:
- Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
  min / 2 watermark and no access to the PF_MEMALLOC reserves.
- __alloc_pages_slowpath() gives up before direct reclaim and compaction
  when PF_MEMALLOC is set, to avoid reclaim recursion.

In theory, another task (e.g. kswapd) can free pages in the meantime,
which would let the second attempt succeed. But in a VM with
vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
succeeded.

Skip the retry under PF_MEMALLOC and put the cluster back on the free
list, as the existing failure path does. Callers outside of reclaim are
left unchanged and keep the fallback.

Previously, the futile second attempt was made without __GFP_NOWARN,
and at Meta this led to O(100k) warnings per day across the fleet.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/swapfile.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc6..759bb5746aa11 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 
 /*
  * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * then fallback to sleeping allocation outside of reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
@@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
 					      __GFP_NOWARN, true))
 		return ci;
 
+	/*
+	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
+	 * watermark as the atomic attempt, so it is unlikely to do better.
+	 */
+	if (current->flags & PF_MEMALLOC) {
+		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
+		spin_unlock(&ci->lock);
+		return NULL;
+	}
+
 	/*
 	 * Try a sleep allocation. Each isolated free cluster may cause
 	 * a sleep allocation, but there is a limited number of them, so
-- 
2.53.1-Meta

