Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397960;
	b=UNsZXC3F3BYunF32/76wLLuvtFh+qp0s1xOIiHk5LDeAaktbbdqHdF2HdGjgq8Hig300
	 7sTsDN0LU/gYTOPiQ/2F/RR7I+dDRt3SysifVkZZOrEUr94YMJEzl3ECRHDKyrsDK5ZB4
	 6ll6c3vrcCfXyaUA6DTD8y45DUWccr7vK25OCX0mB6jNVEcH4130B5bNEaXMbOAlZ47C6
	 2RPmscRu59I+OsGQe2bnTl/q0SZcvECIshQ6W7UBIKgUFiXZUomx6gkrgrnvSpX4XgA4F
	 +nMCa5n3UCq/Wjtk5GePywKHl8hx4KegzX9ySnxusEdxTOaAHVquS757uIox6JOkZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jjWJlpZMJlMhXhFj8Gf0n80ipOLzLe+VH+5oFalQrXY=;
	b=okwhi8p9AZp8BMQOUC5ftT8dv9K+jaYpGPWiw1SQnm1eeWGZzQSbRmDat89HFczJKuzM
	 /oyoN8OcfJnh1+Ws3hUHRkRGKTOvAX9N9idF+RvpzIrSxNdRpB9dtaz+S9msAfJ7MkAlT
	 eApfMt1PfwsYgb9jp+mQa77M4epvxXHyQNZuMmavGt79+evfVJS0vSQ0RxUsQXWWynmV5
	 J7ve7vU4GLr6MKMdKQ2RYkb6S8gtGu6G8yVtvA2WEB0m3Pfh9hC63e79UIm/gY7nSIlsK
	 lhQQ67OHXEfUKFnF2S9VZcR4V6dQcnANXlKSLWezKJWhK9dVp2c3Va1mT0/OEmygCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCkLemxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703F7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCkLemxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC60F1F000DA;
	Sun, 27 Dec 2026 18:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397960;
	bh=jjWJlpZMJlMhXhFj8Gf0n80ipOLzLe+VH+5oFalQrXY=;
	h=From:To:Cc:Subject:Date;
	b=FCkLemxsj96hRQoVx/J/pcutYSWq42MWQtaci4U/526WKzSNs/IxUueWPdYYaYCO0
	 8v8JGcm1aZqig+IS427Gue8YjiaLfqHis2fAB9WgzzZ1wcyFj/j3sT+aWG1kdr9qnf
	 yAb3nI4sVQJmxp0wqpK+LHq/xPemR09ACaGcO5CqxiEPg4q2MypTXpmOyjjXHgTfuY
	 AUmSyEPuV31V7Uim9uVVAPhwGVst0YNxFuIWFBfMDm2aecf6UOvLIioJR9H2gpdExx
	 hBr+XUYtADhRVMSUa3N2p34FWB7rk1ThYuAwPhio2Lpy7H41NXFIZz3bL6h933FHHR
	 7bKwfmP0GabcA==
From: Roman Gushchin <roman@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@suse.com>
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Roman Gushchin <roman@kernel.org>
Subject: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in small memcgs
Date: Sun, 27 Dec 2026 10:59:17 -0800
Message-ID: <20261227185917.2872668-1-roman@kernel.org>
X-Mailer: git-send-email 2.98.0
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

Commit 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
changed oom_badness() to divide totalpages by OOM_SCORE_ADJ_MAX (1000)
before multiplying by adj to avoid signed long overflow:

  adj *= totalpages / OOM_SCORE_ADJ_MAX;

When totalpages < 1000 (for example, in small memcgs with swap disabled),
this division truncates to 0 and silently drops oom_score_adj completely.
Even just above 1000 pages, dividing first loses a large fraction of the
adjustment.

Use mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX) instead, which
keeps full precision for small memcgs without risking signed overflow.

Fixes: 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
Signed-off-by: Roman Gushchin <roman@kernel.org>
---
 mm/oom_kill.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 5d48bd862c27..aeae8f1ba1a0 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -230,7 +230,7 @@ long oom_badness(struct task_struct *p, unsigned long totalpages)
 	task_unlock(p);
 
 	/* Normalize to oom_score_adj units */
-	adj *= totalpages / OOM_SCORE_ADJ_MAX;
+	adj = mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
 	points += adj;
 
 	return points;
-- 
2.98.0
