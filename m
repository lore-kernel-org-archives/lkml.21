Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017199;
	b=QCt2N2gtEDQj+Q8si30r/E5OHQEJYnCJF2UQx5wVM13ne0OWKlffAC1xFMEYaewkIsoD
	 hTk7+WwFZZo2j5D/TobCTtCBu9i74AHBFkXGmzkoUnOtidSQNhyLPw7QG30+mKgZ9G1DI
	 ANzvBntrIYgoaKIpQEonom07Cg6+YpPg4Rg9iv56nFfLkAQc+tDaDfEA7aFfNYi3p2+Ng
	 uLIQh3ZCG53T3jay6wDjMyZ3N/IVU8vF1UrbhxxE5fE81+jMU/jc7rCJ5wzmXdh3e2MyE
	 NLTFmFpamOEVGWE46QXGgL8osv71uHyqy8dKhyUKsJQgrSsiyEqPSwyIfQ2VcZ+cYpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kw60eFcRidkMdh+MtEfpSEXbXvwTtl30NaR9JhZh2eU=;
	b=2MbIemN1QWg0XLEgk9z/pbQ0U4i61jRauBbsRKT/DpF5WnlutnFC/9cvVnHULucQXNyW
	 w8iipMUlE/2+qmg66T5B4cuvjl3zZXplqOXqv7nLn8rZoMuk/LeL32/r2MUiVDY7xWIXk
	 etppkNJ4+Z5b4lm2j3IrRLmbbM3druM/Qc8VL27B2VZDzWmBlnH7MT9oqqPpmGdWeqRD0
	 dSjez/AfFEnQ8ka5464/74YPF6ZwLnJCsL/RYyBQEGRaZOE4EXkm+Ba7DF+ZZxIUIf1kV
	 tGiDuL1XGxTvSLNQLrGXWEhtPH1nGavKslN7kNwak2vs490c1T8ZMf/Z3raSxRJcOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EhpEkt+n;
	arc=none smtp.remote-ip=95.215.58.142
Received: from mta1.migadu.com (out-142.mta1.migadu.com [95.215.58.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF95D606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF95D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EhpEkt+n
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aIzH4S26Er3F7sQCv2Ng3GbugxqssJkpqMs25qVWwac=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017196; v=1; x=1797621996;
 b=EhpEkt+noPD4tlp3F62wE7LeLcf/6PW5/2me4hL1X5QUH0DWeBdk8cj0b8OUYBmA90iPnxpq
 tQgBfgHfhN6lKHmgF41XHM+tcsNZsKqvdAEpYnSkcarWSjS2DKXVvoyrDenNb+zXjHJXExEcotQ
 XQsx12a+Y4udwyQm8YkYC7Y8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2e1633afbb852404;
	Fri, 11 Dec 2026 19:26:36 +0000
X-Mizu-Trace-ID: 2e1633afbb852404
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 2/8] sys: add getrusage_cputime()
Date: Fri, 11 Dec 2026 19:26:15 +0000
Message-ID: <20261211192621.1056520-3-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211192621.1056520-1-bradley.morgan@linux.dev>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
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

getrusage() works out thread group cputime itself,
every call. A caller that already has those numbers
pays for them twice, wait_task_zombie() accounting
then getrusage() again is exactly that case.

Split the guts into __getrusage() with a have_cputime
flag, getrusage() passes false and behaves as before,
getrusage_cputime() takes tgutime and tgstime from
the caller and reuses them. A later patch in this
series is the first caller.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/resource.h |  2 ++
 kernel/sys.c             | 19 ++++++++++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/include/linux/resource.h b/include/linux/resource.h
index 4fdbc0c3f..47ce12b07 100644
--- a/include/linux/resource.h
+++ b/include/linux/resource.h
@@ -8,5 +8,7 @@
 struct task_struct;
 
 void getrusage(struct task_struct *p, int who, struct rusage *ru);
+void getrusage_cputime(struct task_struct *p, int who, struct rusage *ru,
+		       u64 tgutime, u64 tgstime);
 
 #endif
diff --git a/kernel/sys.c b/kernel/sys.c
index 755bfa5cc..b0f2c40e4 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -1846,11 +1846,12 @@ static void accumulate_thread_rusage(struct task_struct *t, struct rusage *r)
 	r->ru_oublock += task_io_get_oublock(t);
 }
 
-void getrusage(struct task_struct *p, int who, struct rusage *r)
+static void __getrusage(struct task_struct *p, int who, struct rusage *r,
+			u64 tgutime, u64 tgstime, bool have_cputime)
 {
 	struct task_struct *t;
 	unsigned long flags;
-	u64 tgutime, tgstime, utime, stime;
+	u64 utime, stime;
 	unsigned long maxrss;
 	struct mm_struct *mm;
 	struct signal_struct *sig = p->signal;
@@ -1917,7 +1918,8 @@ void getrusage(struct task_struct *p, int who, struct rusage *r)
 	if (who == RUSAGE_CHILDREN)
 		goto out_children;
 
-	thread_group_cputime_adjusted(p, &tgutime, &tgstime);
+	if (!have_cputime)
+		thread_group_cputime_adjusted(p, &tgutime, &tgstime);
 	utime += tgutime;
 	stime += tgstime;
 
@@ -1934,6 +1936,17 @@ void getrusage(struct task_struct *p, int who, struct rusage *r)
 	r->ru_stime = ns_to_kernel_old_timeval(stime);
 }
 
+void getrusage(struct task_struct *p, int who, struct rusage *r)
+{
+	__getrusage(p, who, r, 0, 0, false);
+}
+
+void getrusage_cputime(struct task_struct *p, int who, struct rusage *r,
+		       u64 tgutime, u64 tgstime)
+{
+	__getrusage(p, who, r, tgutime, tgstime, true);
+}
+
 SYSCALL_DEFINE2(getrusage, int, who, struct rusage __user *, ru)
 {
 	struct rusage r;
-- 
2.43.0

