Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833471;
	b=BW6eilnFTcbFZseLVaVPFIWt9TGtvy8LK48g8Tvgq+nbUBObj5H39x7JQoSCkQOZxW3d
	 GNLVekg9kW3Hzf90Yj3tP3LbYv3DHMonY1DzUMomkzj4wduXON4vTTdYOW91B2pvrxrZi
	 /17NY4Y6LOL16c70bBHUONAZ18zFgiOEusGFKspr2ELLIrRr1qc6iv0H4QpfJ9E81IhZt
	 gqzwIWwZTtKSjtmmiiHv9W9g1jsGRs/yOeblP7NUzaQVWp36U4d1Y/paUvdDCLCqKkpZe
	 c5MRE6okQ7sobDxoHQkWD8DlX5obH3zE1trlJAXLcJpU6Q51BT+8Na6QY8ByRCtNUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833471;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+C3w3mmRRkNZPFezQ7IQ7wKgi1ka7i9ueo7tOGeIr0=;
	b=WnBs5/eJ1kftG7NlFnhXUar9aQ7qS9qi9kXoilrUppXAVTdOJBM3UPVJozcMXmkfzeNx
	 SIh4ZQBnpGCEyOnDmKQgQ+iFyvjS5LyS4IUvmazOu9UWjbSlDW+BndJJQkHhAD4k/sBRM
	 sonzhZ4wUKy0/sw+rslE486CTLZmimlMerZDZC/3m4d+Qea+iHZkFQcuzyGKh19Dfq2V7
	 xZ4wTq6UGDrbcwku6AJ02M2Tcz5GTMdPv+QtZjTKXM+Ko7Wh9Sz392WSh9Odi2XSjXsHb
	 wXJCABOjx4xIaHyKxHEwAUQ6VLLxwnMMREBhvU9dS0hg3JNnuF494hfTVTP+vtNF1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b8ZVf5k2;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7B2606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7B2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b8ZVf5k2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Pe82beoAvmxDX584fPxQ4YGUpMxh6TMzInQ4KJ/fP0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833468; v=1; x=1797438268;
 b=b8ZVf5k2HRNMeyLyfxYagFd7WGfhk4H1Da2RHKHuxjfPaz38k6yZUnfgFR5+TgfkSXJp9W8X
 FMfeX7EmQycJKY2xPcD6ZxkBQZvt4Cv/ii+aCrAz2yecXNTZGC8OHu0loPGGZcrBD8TE5pUsXpa
 W/nynkxS+y7wRDxM1qMI9eM8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id acda08111a6d874b;
	Wed, 09 Dec 2026 16:24:28 +0000
X-Mizu-Trace-ID: acda08111a6d874b
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 1/3] taskstats: add TGID lifetime task counter, version 18
Date: Wed,  9 Dec 2026 16:24:21 +0000
Message-ID: <20261209162423.843454-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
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
index 000000000000..000000000000 100644
--- a/include/uapi/linux/taskstats.h
+++ b/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -244,6 +244,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
index 000000000000..000000000000 100644
--- a/tools/include/uapi/linux/taskstats.h
+++ b/tools/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -244,6 +244,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
-- 
2.43.0
