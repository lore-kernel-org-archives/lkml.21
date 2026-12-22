Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955873;
	b=e+9BbbvRnn70ZWEPZhdcqd6d5dnevlkKB5ddqqLkQ5e1ocuuRkF72xRZB0MLJsFPxjTJ
	 L6HtaWVkbQUdbGe52hYo7ILT5uums5HU04EPDJeKKZjtNPPY9pecgixw36Zgk+gRCHP5T
	 MI2SaYFXbpx8l0dYhCl8JYiMDzbSl7EyUXBbwnlYRtivnqm4KdQ/82HIxiRGs9qu4XcfV
	 BXd351Q1/i1hvkdUYDM3GkuCvYcUOsGCY4hgzQJqdcVmqGjOmV+8zKXpXzCRPtZwYMMGQ
	 lK+cnuOZesnqfxY3cSB9fbw20qZLoG2JZaySCRrhnD3SKI1G08d+afoXVMSom1rmS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955873;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NDGR9yYBLQlKqo4mV9eGQbTALkprmCaB64dCEpyaEck=;
	b=XxFAee/axB37FHGGpOom8o+tDxRu2fre0cI8v9BIZs+++aGdefwQZhNCRD1QIinV5Rq/
	 Q1VDBw7woYh7CbnTLVWIbkSQoH8ieBTDekRHlasJq1N1yI+Xl20i/v3bPMbKpKNAdl9CN
	 9ulXAKHdkFidk98BSRsR+IZ5YTB4q0jzVtkLQMd3UXpTvB2kfmGJC1K6pEPbyP0t2xwpe
	 bz9Etugx7as1TJ6LTCUgPs+zdMKvljyULIIs86b1NcuhXvOfzut5uYor1I9k3cJEqxK6s
	 H0lhz17kWhkJnA3kYpMtVzqkilc9zkwxNNLYy+jiQbbnUGuJgWrNklJI8eK0Pbkp0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="R/0M624r";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB1A2606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1A2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R/0M624r
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 91632152B;
	Tue, 22 Dec 2026 08:11:09 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F3EF93F628;
	Tue, 22 Dec 2026 08:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955872; bh=8hUQwmMdLUIrbnrHKWP5pBPMNeyuTaQGc3cNxK//B/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=R/0M624rwbmsZl0Wq22BposH6AnOdpHAKCUw0cABUZJP3A4zgl+qHYu1zyuiNbkXk
	 0EWfvd1zQIGObRJ70sh507QWApMOyCRHENfSukfZOJQj3h0UXqHCkeRcC010/UcnE5
	 oMGRAtCRm5nrhK+pKdeNxrCokSQMiGsV547OLqHc=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] mm: kmemleak: hold scan_mutex while freeing the kmemleak objects
Date: Tue, 22 Dec 2026 16:10:54 +0000
Message-ID: <20261222161059.2390225-4-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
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

From: Weilin Tong <tongweilin@linux.alibaba.com>

If kmemleak is disabled before kmemleak_init() initialises object_cache,
put_object() frees the objects directly rather than via call_rcu() and
mem_pool_free() reuses object->object_list. A /sys/kernel/debug/kmemleak
reader walking object_list while kmemleak_do_cleanup() frees the objects
can end up following mem_pool_free_list.

Keep scan_mutex, also taken by the readers, held until the objects have
been freed.

Fixes: c5665868183f ("mm: kmemleak: use the memory pool for early allocations")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d77f60bf-0c5d-45b7-9d6d-ed6028762c74
Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
[catalin.marinas@arm.com: rewrote the commit log and the comment]
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 14bdc35b0cd9..62fb469ac941 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -2614,12 +2614,13 @@ static void kmemleak_do_cleanup(struct work_struct *work)
 	 * function.
 	 */
 	WRITE_ONCE(kmemleak_free_enabled, 0);
-	mutex_unlock(&scan_mutex);
 
+	/* scan_mutex prevents the report readers from walking the freed objects */
 	if (!kmemleak_found_leaks)
 		__kmemleak_do_cleanup();
 	else
 		pr_info("Kmemleak disabled without freeing internal data. Reclaim the memory with \"echo clear > /sys/kernel/debug/kmemleak\".\n");
+	mutex_unlock(&scan_mutex);
 }
 
 static DECLARE_WORK(cleanup_work, kmemleak_do_cleanup);
