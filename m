Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203276;
	b=Pf5tF6yMS2MbMB5cWV80nIIJDAwMLkpfP17L5LqGzaMW4Tz/U/uQP+/zjkU4L4n0AOmd
	 /VpUnsGKqTeBCJpl0P3JsTKtLwWUgw1pw0Ipx1Bb8TkA83bXzBjm8AhzleFBPpNuFcijT
	 zQPBlCGrGwVHaR/3mogaU77TJRJbS7mOb7NDnEqSO02mKU3bVZn/03Rj/s3axjiDwC5DO
	 Qpzb5MMXaN8l2QWOhu3vHdwePsluIrlxALODyER7/zXse3PQO5TRVy5tYND3/VjxrzZTs
	 gOnoh8QoKDQvWprWLvTR0P/4YOk9ePl5zPESBGX/cPWAGVi5eE5cxw9ygjiYUWvvcMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=JqD6kBRkuaZn1aZRAGbWEZpt93xLG9SCPZUjgTNlCUg=;
	b=sQEJyBKsjLYXf+Z03ttzPBdJJbcjEJ9KMBzSUgikr1XIkLSHZrOlkQAi1nafgNxW15zD
	 UglDNJecd0/hM765Ad7zsnJDcXtAU7JCda2JkWUyyj3VjRRq+6PcfJ0dgm37H06b6Z7yn
	 o3/9PE7mNvQyEFtimU8ZH3S44ThYoGOO8cWE5sYGpUpEtJaX4aVCAa54l9OHksyb1xpZN
	 b47chEXaGWdLWTKZTWc1rmbf6zZL/eS+zgXBm/lWjpr4/gu3IQZc7BdoF/Vu39xw3Ld2J
	 RrFBet5lx8p/ENeDCa0ZWJSEEPvNhklqlc7V03O5IbWqGjd8wE6A/V3ZDfENFEQ7kfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLbioTzo;
	arc=none smtp.remote-ip=91.218.175.231
Received: from mta0.migadu.com (out-231.mta0.migadu.com [91.218.175.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D092606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D092606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLbioTzo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DEohXRAksyts0bHi8oCt0FU4W1JWml5usOrK+bJ+Joo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203274; v=1; x=1796808074;
 b=PLbioTzo3vD6WmSbrces8kSKllXENxm4kN8l/8T15u5Mt/fMW2cP0COyIwgHLjWDeAs7L7sn
 5kQc0zqiusFnsQcUYEvitvIMscAalsifKZx2rBe+/YENOKyYHMQKLT90qhZBOSv7Xx6HbWkmPZz
 qm8l+nFShZn7E6wWPVVacpfc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c525ab631f7763e6;
	Wed, 02 Dec 2026 09:21:14 +0000
X-Mizu-Trace-ID: c525ab631f7763e6
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcutorture: Remove redundant shutdown-absorb loop in rcu_torture_boost()
Date: Wed,  2 Dec 2026 17:21:07 +0800
Message-Id: <20261202092107.18574-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The cleanup path of rcu_torture_boost() parks the kthread with an
open-coded kthread_should_stop()/torture_shutdown_absorb() wait loop
and then calls torture_kthread_stopping() whose body is that very
same loop, so the identical wait runs twice, this commit therefore
remove redundant open-coded.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index d329254de7d8..41b6083434ea 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -1628,10 +1628,6 @@ checkwait:	if (stutter_wait("rcu_torture_boost"))
 
 cleanup:
 	/* Clean up and exit. */
-	while (!kthread_should_stop()) {
-		torture_shutdown_absorb("rcu_torture_boost");
-		schedule_timeout_uninterruptible(HZ / 20);
-	}
 	torture_kthread_stopping("rcu_torture_boost");
 	return 0;
 }
-- 
2.17.1

