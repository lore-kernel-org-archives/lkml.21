Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333680;
	b=wMtcsTCjXP6/CiY3+tTduIBizV0GuJ5SKVgZWmYx82uhtQfBz68cc/zeA8IBBfpFgs45
	 hvNDVTm+OKkiF7Al/KXJwhDuKi/x0wPken3Upoh4+DvApcGjpifI6NXr/4R23A6BXKDr2
	 hcPdAoIvDmq0kMIebS1jqYHPE2Mm0oZxHAOGGoOcLGH4brEPc4EUrDjAELCfRxpvgcoh2
	 oiJYQ4N5DJ4Hi/J65Ds1Yy3trRwFhMa1LJahqmtfHr+ygbQvE5UG5xeUkujtUDEDo8iS7
	 RPFcdNKXA6FgPRbFvT8yAg7X94NaPZpTUHcXg8rlA/MJawyQBlP+Bi18slN+668BIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333680;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0TuLkkrfYjGTLLLQbDfb71O03zVChxJH/2POB+nX7+s=;
	b=d1LiONflEeC5UA1aUVFpJy5ptqLKazOzqo1Yy2rbK9GuvBOszd/vvk24/H+eBsUTBH8n
	 UI/WcdMXOCNmq8tqLLW7gc3XeZzv1+5EYQZinVuzDBNN4U33N28SgYbdj+Y1vO9c88qP2
	 IHkew8PkgR7GcG5oVR0pK+7Zr2NVH1BoUJwAhOUsVO/zfdvXpuw2CjVMgkWRtrvhBLw0I
	 By8LFDDCAA7FdlD+VFO/qHwCunJecqlcfT7jqdHAcyLlhGDE4VDEPyPgq2bNAWHcPinZE
	 Q+inOHqKzrWFa9a2N9LK91jmgLFhljW1pRuUcx6Y57uCOl4ornPxeVWEhIpgShFbUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gCdyJs7G;
	arc=none smtp.remote-ip=95.215.58.18
Received: from mta1.migadu.com (out-18.mta1.migadu.com [95.215.58.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FF2606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FF2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gCdyJs7G
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NcJQvsSXN6wY91wH5J3IG9h1GHBX2dwOWRPvWIL/gYM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333677; v=1; x=1797938477;
 b=gCdyJs7GSGCxCXDoXGqhlC0VSC16tf3fPgW+Mtfwv/Dfuqp8sQcSy5raFwmx81RD6lszku1C
 IazBiI9/eeq+AY3pB2zpr1RnzPQqiZWT26am7lb9bCZhCRk4pesOjc0lgZ1PxK5opnG1NguuuLJ
 eo9ZNsC03/4aggRZfP1AxzC4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 942a3cfbec305c5f;
	Tue, 15 Dec 2026 11:21:17 +0000
X-Mizu-Trace-ID: 942a3cfbec305c5f
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter, version 18
Date: Tue, 15 Dec 2026 11:21:07 +0000
Message-ID: <20261215112109.2101048-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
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

Thomas asked for a counter for total tasks over the group
lifetime, so he can get tasks per process from a TGID exit dataset
alone instead of counting every thread himself. There is no such
field right now. TASKSTATS_VERSION is 17 and the TGID record has
nothing that says how many threads a group ever had, e.g, some
counter you could read on exit and be done with it.

Add __u64 ac_tgid_tasks at the end of struct taskstats and bump
TASKSTATS_VERSION to 18. It goes at the end, per the rules in the
header comment, so old user space keeps working. The tools copy
of the header is identical to the kernel one, so it gets the same
change.

This patch adds the field only. Nothing fills it in yet, that is
the next patch.

Link: https://lkml.indiana.edu/2603.3/10973.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/uapi/linux/taskstats.h       | 5 ++++-
 tools/include/uapi/linux/taskstats.h | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/taskstats.h b/include/uapi/linux/taskstats.h
index 3ae25f3ce..97c343598 100644
--- a/include/uapi/linux/taskstats.h
+++ b/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -241,6 +241,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
index 3ae25f3ce..97c343598 100644
--- a/tools/include/uapi/linux/taskstats.h
+++ b/tools/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -241,6 +241,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
-- 
2.43.0

