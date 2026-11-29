Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964937;
	b=ZsQklMNDkhJzo+eqDpSU3Ls413JqzBz4hx1MA8EowROtXB4GW+rvKly6JozD0XTtUONE
	 Hy4YPYWaKSQP9e7aKIhszZYMFrBYrQocpTMc6mbSo15EYVcpCT1CDEOL2TvR5hPow1XEM
	 je7Tu5My4Q1qutpr/I1TgoMz/AE8b2EDLybEV7lb1zTZmXpMXew/cuFl8P4nHzejKvMQ7
	 CqzPU9EK4uteJUUHRW86MnxISNjVk62Ycf7nZwZVvBufiXFnp17iAMNVc2Bbedry0OlMA
	 FA/NK3FA48Vy+1x+EtmW02mHwmPTivh2xVCvCGZF4l4lmxyLKPjh9ovysYjBt2rXhkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964937;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-type:
	 Content-Transfer-Encoding;
	bh=DYQ7zJ50rb8VOoPYOra9GdI41CkUpWQlSUYJOOJtLao=;
	b=jXCdI3MIp41nrZ/u+0n+AxeeBOKgjY92Qe0DQxXAhiGWCWL7A2WqrbuwdgPSXzs1vD7s
	 weL0ECeOlw8vtbQX1AWjvFDsqTw8Hb0JBUWUqwIIG/JX371G+iKN973rgw2NGY6FO3Ppx
	 ZyzLa1P6m4fezxAHHnhjW3mDl5iOMD2A21Qn/rEnRG9oU+QyKIY+oSPotuame98OmWNfA
	 tP7EEl9ynVJBfCvLvD7rbqVEcqv6DDEwVUGpF+4xoGsn7K419+ISs93xwft9T4TBgqeen
	 YMdqd3dNR+f0eLqOdE9eIH9ixieJH6jo3mxGZZiJh5fHu28wOD4dS3N2nZBobHS580w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gPeiQ3fH;
	arc=none smtp.remote-ip=91.218.175.139
Received: from mta0.migadu.com (out-139.mta0.migadu.com [91.218.175.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3022606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3022606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gPeiQ3fH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+yAiuIFYVr3+0OQE+cv2N59mSojKiu1LmTrb6IwrG3Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964934; v=1; x=1796569734;
 b=gPeiQ3fHzNlqxPrS+D350UJ8So1/bPJK75JsQdNp3mMoB9Bd0tGxKwT5CGjGCAROzeBgcAId
 su/uGc2IYJzRRa3nKPYFQfJEWrfgaaCnuMVwKkQXDoyxT520miCVQk9rMJsyj0SZ08IPfe3C8ft
 EBv3ocwV8NLYhd89tIWYCWfw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 43916bfd2b28f86b;
	Sun, 29 Nov 2026 15:08:54 +0000
X-Mizu-Trace-ID: 43916bfd2b28f86b
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 08/14] mm, swap: require zswap for xswap devices
Date: Sun, 29 Nov 2026 23:07:49 +0800
Message-ID: <20261129150755.191662-9-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit

From: Baoquan He <hebaoquan@kylinos.cn>

xswap pages live only in zswap.  Without zswap, swapout cannot
free the page, but still takes a swap entry.  So the device consumes
swap entries without freeing memory.  Fail to create a device when
zswap is unavailable.

Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 1f319e365b68..ba899e349e99 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -4089,6 +4089,10 @@ static int xswap_create(int prio)
 	unsigned int type;
 	int error;
 
+	/* xswap has no backing store, it relies on zswap. */
+	if (!zswap_is_enabled())
+		return -EOPNOTSUPP;
+
 	mutex_lock(&xswap_ctl_lock);
 
 	spin_lock(&swap_lock);
-- 
2.54.0

