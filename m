Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244934;
	b=jTDtqZRzX2F6umZIn0pdZQPyEogbL1Ja+2XQz3eNYLnZXNwmwn5NHToRnSf5+vakdDX2
	 EQeZ2sBGeawbgeY3JpAzIuQfYmqy4BaRfVTFllVO1QUi0EkAznYcKQmX3pPd/WVMhUsVy
	 4QD1EWQNu1C9wqScadg5RUoLYXhHZZsppGCu1yeF1z53uoUEPwhi6b/nbCXSw4BtWv/zq
	 XQvVnMdizgUiOUneVbu7ztCDoUzcMUyCdvynQLVpXAxnqgI0wylZgc82Ar1YCmQ+crmAg
	 PZzxVI9X++Ptd1e5kJTzmWoHpUoHnfKSaO+UN2b2jSuuiaWQpM7erfBJEYb7pq3OiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244934;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1VILc0I6qd02HZyXPCcZEocPOPOab3ulr9klPQ0wyRU=;
	b=aJoA8Fa+xPu5gHcBDjWunU/81TGEWCV/FqPuPJDq1MPjtcU3oZ2CU7HoaGcvjYLODCyD
	 Qo7PdkQy9ZvHL3HWpvJzlHQ+/XCuncDpz0p+JQqPo2IXQD7w+CENqt85Ea1FnMCqBRIEO
	 kILfqUsojN9HSKImZQu6w6ft+C5c8v46cYkNlZdNUPrniw+3jSdiQQi2ldobaKb42AICx
	 ygSZjc7UqiDQkAdpWjCYGyRTy3g60DXJRMtFyRGUrvFXio/PMVpjRnZWU7PYzscgmy5lK
	 dfVWAc+FPms03mj2Un/z6cEI7HighM01TUK6b4M/4MD2eDcQ9Vtq3OpwAr5r569Ho9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNcvdH+3;
	arc=none smtp.remote-ip=95.215.58.192
Received: from mta1.migadu.com (out-192.mta1.migadu.com [95.215.58.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FDA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNcvdH+3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zHdVVY64cCeTxa0xziYPoXO9ICqG0gTqcLrG+rBFz+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244932; v=1; x=1797849732;
 b=bNcvdH+3/V6A/Q0n+Tdqk3sc1/IQ/6GcpDDV0UWYEIpGBSnsDcfwIcGBtqDyBARET4fbeGEh
 L2R9yoa/bE2ubSncQLuYtpv8TG2bEEIiPEhODbSeRc9qiffmNN7vD1MiV/k24rDUq3CvyVpYOG0
 FJTFloxQYZERFbb1KzfvtXVs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 0b09d35549d53bc1;
	Mon, 14 Dec 2026 10:42:12 +0000
X-Mizu-Trace-ID: 0b09d35549d53bc1
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 3/6] mm/ksm: use the helper scan_should_start_new_cycle()
Date: Mon, 14 Dec 2026 18:41:42 +0800
Message-Id: <20261214104142.403609-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Since we already have scan_should_start_new_cycle(), using the helper
makes the loop termination condition clearer and more consistent
without any functional change.

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 mm/ksm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 4f35a69d65fd..bf8ef2df1d04 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2931,7 +2931,7 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 
 	/* Repeat until we've completed scanning the whole list */
 	mm_slot = ksm_scan.mm_slot;
-	if (mm_slot != &ksm_mm_head)
+	if (!scan_should_start_new_cycle())
 		goto next_mm;
 
 	advisor_stop_scan();
-- 
2.34.1

