Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738178;
	b=v5+SQQYL/XDAhwofj9t/2K/uey3ijRxLrKM9zF4oh8ep6xB3MiTdFZFRlhZa2O4FAWm3
	 vfMwroAn/SekumdkCxQDJE0ZyA8HMWZR8R9YSQGlvYHIjhQDeoIWnJLwlEKeAs6b+UoBL
	 sVQ6bXI2hTFzyimbedPCjsdFMJ1fLywu0lqnUsNQZMq9A1gB9ljOsSaSYIRAbMVqLVNrR
	 hBFlCZ+/7SPE9trPM1J3NgUFfi0iiPRJtvdXExr7o8zuVIqn6oSp+qqwxELM7fzO8sn52
	 jfNVsYZPbJc4xgyxQmjWhN0CuwWsz7kEuHl0aPez4mXCviopQK+U1FARItNLdUVbdcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HyftWmZFauRa8kqzXFEbNlzHJMct6bM81bd/cTLrNPA=;
	b=2EuzVqbIVk/Tl+Iz41x06BpyPRzjMhXrVlCw3/r6gVmarViLXGROeWpp15SurYwEtZus
	 jlbzliKDUmoxBb7zaxC0DgqG65sYNaVQhQ7HqqjEbz0PsZimswMvamWoqfqXb4hMn30Ma
	 BKfmqUbX0JtBmmgPXEq4b79/sZtQjt5xdgGfhFy7L9EwEahiLDM8mdV2Q750ti1ODCZ3y
	 P/nu+4rY6YlGc3EGL5SgVzAFEvuHBkJiUxdAnOrsUv0I9O51OL4O9YKVx2fhtglLFwwZn
	 RNDwbhB+KsSoOOtlrtc0n+sWMMGLW8d+28ZFIkhMXMHBTVaJvdhzCGoaFOLekdYxgQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7UOk8ye;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93CD606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7UOk8ye
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1746559a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797738177; x=1798342977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyftWmZFauRa8kqzXFEbNlzHJMct6bM81bd/cTLrNPA=;
        b=M7UOk8ye+6wBz8WFxZqaoXXJvujqQLQRuc31qWKglwhY9f5zUWgSjElYLaA20baFEK
         X6O8sJcMnJ3zsR+aGTxBUbL386WPElAOfp0k1oiNPVeLTadYSjtjuw93pVkX95GCBv/Y
         nRDNn+5TNUS/tmTjPPAkdFnpVO3lkC92J4h5ZGA3u7LzuZBcnLxUlkP8Y1tO8jALeMvy
         uktqwaE9CX5zW7VPS/xas1CfD/+0VmTWHaJOjX35sG8nndnhg+6lYAchj8CyZLGXcpup
         xnZaVMWJCwyC6DBmDiiVqyAt/u1gQW/kYzTxR9whthPI4pKT8yOKdR4jIQgdTu7nTFk4
         73NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738177; x=1798342977;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyftWmZFauRa8kqzXFEbNlzHJMct6bM81bd/cTLrNPA=;
        b=MX5zDGZ4t0TERpXO50ADPByD7FtiRoZArBTBsC/j4rYzDq+sgKAxoB3Fx2rHlXyf4O
         fPgc8PL2rPG25jE0c29N/eC2Q7NjtKK6F7vlJ79vidk+YG9R6RRRtAfDBdVncc4WXboR
         XkOV3zH0IEY5dXykrhMDD61zzf8Ow4Nxw0xMl1+pVZYNFzq7hZ7I8Nw7tR8rH0jBT8yG
         NSBiBM7sNE//yNifui7JgpSWC+TcOTJ5PyeWZF9yCRUFc5NQKc/43M7WzJbz+gGQC6s5
         B68iFJFz3cyYlUBBkesNNtWg4cBG3KQi1lqPnzT3u9sJj+9cuv35a0E37XvyWpQm3gs/
         LxOw==
X-Forwarded-Encrypted: i=1; AL+hErEoQomYyvFxuwCEJh+mDmFlwHsGXeMgWKKK/sp8WY+EHItKfjpXtTND8SSxd6hSgz96yNQTT3pXZdsc5A0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiNRRi2B6g0qIRtNAsDeyyhiyA8PbWiMKEWjaZ2Au3rbXUOHEW
	WtqlMBKNUIYm5xKDz0WgPRb4CGGtQ3leSfcm1HjvPWtOh0mlYFbGwm1bhzJCQmgCocZO9WQ8
X-Gm-Gg: AZFdTZf55CjecbijGTxinb2ZF1HwI8A8m1HQTut8G+1IblZQfNY48wpn0vt6co40Dia
	gmrqF7bO1EKr3Oz6H8CvQ+rTxHb/hnLIOrZP4bJhleP9Z8oK0ZbIqiwDe/cSvRqJniYJdB79Bnt
	cEQvbZtHorpgCBXKINanSfWBCkD4eJSBrSN4iyl/JkR4q+/kYO7ErsA1ndRiQKmA5JL8WRPQSHh
	d2dWsywDMfI+r6/xesuwGQufAqypLKh9sAAFo/4xPihZLbdAE8VKPu8B2UPQJvb9WkfFdF+DwU9
	jLx7xQ7VP9ix0/e3OWxp12SuYURdC7Xqve7yFs3RapJV8xkjxE5loS81SGQ3G6PUmhqfxrGBm57
	LXGZ4u8aeS5aSYh++AVJsAOFc41DCvvoaby2anjaXDR4dbmD1iFUrOJUNET5NXPALb00Z217N6K
	zJouniyQ/k3XpKlhsAqY7mJfr4yfgjQ9W6NTUvU/wIUxCHtJEJw26opKHqp4KhZ0Ba0niguvjf3
	FZf6JCEhSWCASp5LqCs7bIUuPOaPe++ohY+vv/sbnqV0epj1zeEKonkSB8oQAD4AhpGTkJ4cPy1
	/s92K36CYuYRB40ULASoPaIRphzIH5PAvbDFpBqE2i2kiRIdijaw7uIfF9otCJl7Z4QcgI/rvhm
	MvNr/i5bpFgNjUHJGCG+c/H+URxtf7geC
X-Received: by 2002:a17:90b:224c:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b9b654292bmr2555621a91.9.1797738176964;
        Sat, 19 Dec 2026 19:42:56 -0800 (PST)
Received: from mac (ec2-13-212-93-132.ap-southeast-1.compute.amazonaws.com. [13.212.93.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm2277838b3a.2.2026.12.19.19.42.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:42:56 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/workqueue: read per-pwq statistics in bulk in wq_monitor.py
Date: Sun, 20 Dec 2026 11:42:41 +0800
Message-ID: <20261220034241.38272-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

wq_monitor.py reads each of the eight counters of a pool_workqueue
separately on every refresh. Read the stats array into a drgn value
once per pool_workqueue and convert that value to a list of integers
before summing the counters.

On arm64 QEMU guests with drgn 0.3.0, two runs of 36 paired rounds
each showed a median CPU time reduction of 43-44% on 8 vCPUs and
34-38% on 4 vCPUs for unfiltered table refreshes. This measures the
monitor process, including formatting into a memory buffer, without
sleep or terminal I/O. With no matching queues the change was small.

Separately, replaying the same counter values through drgn memory
segments on 8 vCPUs reduced stats read requests from 2208 to 276 per
unfiltered refresh. Table and JSON output matched with a fixed time
and counters, with no filter, exact and broad matches, and no matches.

AI assistance: OpenAI Codex identified the optimization, prepared the
change and changelog, and wrote and ran the tests and benchmarks.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/workqueue/wq_monitor.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/workqueue/wq_monitor.py b/tools/workqueue/wq_monitor.py
index d30715b5a..864c0f06c 100644
--- a/tools/workqueue/wq_monitor.py
+++ b/tools/workqueue/wq_monitor.py
@@ -73,8 +73,8 @@ class WqStats:
         self.mem_reclaim = wq.flags & WQ_MEM_RECLAIM != 0
         self.stats = [0] * PWQ_NR_STATS
         for pwq in list_for_each_entry('struct pool_workqueue', wq.pwqs.address_of_(), 'pwqs_node'):
-            for i in range(PWQ_NR_STATS):
-                self.stats[i] += int(pwq.stats[i])
+            for i, value in enumerate(pwq.stats.read_().value_()):
+                self.stats[i] += value
 
     def dict(self, now):
         return { 'timestamp'            : now,

base-commit: 119d650e6a1bda81b91f92e9b8c053e7d29951f5
-- 
2.50.1 (Apple Git-155)

