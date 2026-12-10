Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866614;
	b=eYbw+xDCkjBKFBxFsWF1OjFjIRBetPrEaYsgKbqLZhzIrcKaKPY8D3EeMouR9Yk5NnZ5
	 rTVizxHypO/pAKTHs0s5yFADtW0wqcyKnkcjnr06gEhl1cj2UnprNx3Q/P5JMZMzqfe8B
	 jNQqKzIakSuQNLlXV5eMZq82n0eEvodPiVvDXTEs4Ghtvzw82kBgXlJ6663NoDt3Go1hr
	 P0lqa1PGY122RFSPLZHAmb2yEsDPkLP+0SaGmfjZaqM3ekXpoyrtNT2SnVw5nMk6qbjiz
	 x1s2+gdjUVjSbL11Uu3WhWeVEe9A46Wss5N3QlaBCZDQBAxmh3z3M5s5P7bgVyKPeWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866614;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xDZP9jSweaoSzG/v0/TJaegKwa5PqIykF9rUuYJTruM=;
	b=q8q9UklHGLU8A6d47ejiWy0KvS6RIySZOeKu+FYwLJ5vY0Tg4bMU++DYzI0fT+ya3NdU
	 GTVxs76CJpLSEeAe8Vi8MWEQkLcf7MnHWMtj+rEDQVYpabBdeeqROz4eTI7yqbDW07P8w
	 eSahp5UX4drxHVm1ptF5Y6g5NiJqA+yXV2xdPbTvBQgiU55ag5P4C5krlfuY48KEDHAxb
	 qFJbMuOQS9t4zEQVdlvL494Ea5Q+2FswxPk/qn6SKxxO5kFl/PkxpZ3I+gszOM+cqZMg1
	 fPsqhy1up0DY6y5DO1DBKZxyCZRp3iBHq8VO7oDYQHya6YKISwqWTK//QoEg8HtksDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Cze7tkQO;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6EB606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6EB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Cze7tkQO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866611; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xDZP9jSweaoSzG/v0/TJaegKwa5PqIykF9rUuYJTruM=;
	b=Cze7tkQO5R7KeaErVBg/KJQucgIPfikKM14SbUIBKHhrqZ4kbwT9LCh/2gIdZ/T3hBoPKuz24kOAIRTEwf2COjtk4fZe6oVrTUIeDWqYfXMSqQOrrDNGys7VyzIGUReseHuvhcRsq9q4HtmYxjyrqIOW7FknO29NvHNDVIhYxz4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R481e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxuoQ_1796866609;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxuoQ_1796866609 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:51 +0800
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
Subject: [PATCH v3 1/4] mm: shmem: exclude swapin-error markers from swap usage
Date: Thu, 10 Dec 2026 09:36:34 +0800
Message-ID: <9ea54b1c2a78ce837f6f48f0f21667216e913a81.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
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
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 3fa0e7c3f21a..40fa7e3e507f 100644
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

