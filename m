Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017201;
	b=5psjgdk8eU+pmSGDP84zGMe9CEX+y950jQxRtmetyNpRKbyOQl1Vij9/ld2uLyMHLzkY
	 ciaNCx+g2ELnkhaqsgxp0bpNtoJhsw4SJKBtsMie/xw6QpOy91Ww7vYdw0Z+ffksstDoZ
	 ybYUtLlIdyXbY7ysB/nQISWWcCDTjAT/UlYn34514S8uuB4eieldLZLPT9FFU6naHaq7z
	 8EQm+Lc9opJURq9lf+Dcd6OY8ct8vJxZM1PCaRYkJSYQNsPDPyhIRas4xU3x6dtkJqVAq
	 IU3LPAm5jWHSv4fuxjknAHKftesn3N36w30cMBkkAevxOExJQ3tWESbOCe7h1bPt/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017201;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asNjpFFVeARcMuJqxiyazNw1XBPSULIhpv8sSHq6V04=;
	b=ls46Xo14s4AsfRn/S0iQ6382YkRza/LVxdWnhF2wlQV6EqSFN/8rx707hl/B35R/sPvi
	 gkM07E8wE34n3cXcIHWwI06rq356oHeG6VylpFrOaTCT6ehvggpm0XM98cW6r7hagBmoO
	 RQ5Tu9fJ1VcJzAg1bwlENS6flu33bhxBVP5gqYwrD0a+Ghn54wAtHihrRs5aEdvb9snS5
	 uMUDjSMqLZ7P+wgWA1PYc99SeQ6YTaxmvEmgNJZwJ0VZlNWMCMzgkM4I7dkru6WLJwKdN
	 TQhDWPSJQXtAt7WFr6LifAgMvwWwLtlYv+BfTF5VOsSF8osVUyXn6vImdbzXvVZEG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lLsniZiu;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71923606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71923606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lLsniZiu
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VqHfmuTt2hsAyUTPXUBFYuPCE8YcPf32HIau0DaVu8I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017198; v=1; x=1797621998;
 b=lLsniZiuSNWAvqo8Ui+DEaT8wkenmHceGXYMCYDsIQtQT3hlt9KF0/ExQR8d9Y+qQX5RstaF
 Y5CwIWf1PwUkJM24y3lhjK6D18EUlrHEN2yDjEhxWZQtkJ/P1ik0kxrn7EgnTQ5htkKlbLTTOaI
 Frr4OJ7WU1pUhqHXoj1DkvoA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 5c171dfca43f8c9e;
	Fri, 11 Dec 2026 19:26:38 +0000
X-Mizu-Trace-ID: 5c171dfca43f8c9e
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 3/8] compat: split compat_rusage_convert() out of put_compat_rusage()
Date: Fri, 11 Dec 2026 19:26:16 +0000
Message-ID: <20261211192621.1056520-4-bradley.morgan@linux.dev>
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

put_compat_rusage() converted a rusage and copied it
out in one go. A caller building an array of compat
entries in the kernel wants the conversion on its own,
then one copy_to_user() for the lot, not a put_user()
per field per entry.

Move the conversion into compat_rusage_convert(),
put_compat_rusage() calls it and copies out as before.
A later patch in this series is the first new caller.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/compat.h |  2 ++
 kernel/compat.c        | 45 ++++++++++++++++++++++++------------------
 2 files changed, 28 insertions(+), 19 deletions(-)

diff --git a/include/linux/compat.h b/include/linux/compat.h
index ad37ca617..7316a7c48 100644
--- a/include/linux/compat.h
+++ b/include/linux/compat.h
@@ -314,6 +314,8 @@ struct compat_rusage {
 
 extern int put_compat_rusage(const struct rusage *,
 			     struct compat_rusage __user *);
+void compat_rusage_convert(struct compat_rusage *dst,
+			   const struct rusage *src);
 
 struct compat_siginfo;
 struct __compat_aio_sigset;
diff --git a/kernel/compat.c b/kernel/compat.c
index c754793c7..94069d6d8 100644
--- a/kernel/compat.c
+++ b/kernel/compat.c
@@ -80,28 +80,35 @@ COMPAT_SYSCALL_DEFINE3(sigprocmask, int, how,
 
 #endif
 
+void compat_rusage_convert(struct compat_rusage *r32,
+			   const struct rusage *r)
+{
+	memset(r32, 0, sizeof(*r32));
+	r32->ru_utime.tv_sec = r->ru_utime.tv_sec;
+	r32->ru_utime.tv_usec = r->ru_utime.tv_usec;
+	r32->ru_stime.tv_sec = r->ru_stime.tv_sec;
+	r32->ru_stime.tv_usec = r->ru_stime.tv_usec;
+	r32->ru_maxrss = r->ru_maxrss;
+	r32->ru_ixrss = r->ru_ixrss;
+	r32->ru_idrss = r->ru_idrss;
+	r32->ru_isrss = r->ru_isrss;
+	r32->ru_minflt = r->ru_minflt;
+	r32->ru_majflt = r->ru_majflt;
+	r32->ru_nswap = r->ru_nswap;
+	r32->ru_inblock = r->ru_inblock;
+	r32->ru_oublock = r->ru_oublock;
+	r32->ru_msgsnd = r->ru_msgsnd;
+	r32->ru_msgrcv = r->ru_msgrcv;
+	r32->ru_nsignals = r->ru_nsignals;
+	r32->ru_nvcsw = r->ru_nvcsw;
+	r32->ru_nivcsw = r->ru_nivcsw;
+}
+
 int put_compat_rusage(const struct rusage *r, struct compat_rusage __user *ru)
 {
 	struct compat_rusage r32;
-	memset(&r32, 0, sizeof(r32));
-	r32.ru_utime.tv_sec = r->ru_utime.tv_sec;
-	r32.ru_utime.tv_usec = r->ru_utime.tv_usec;
-	r32.ru_stime.tv_sec = r->ru_stime.tv_sec;
-	r32.ru_stime.tv_usec = r->ru_stime.tv_usec;
-	r32.ru_maxrss = r->ru_maxrss;
-	r32.ru_ixrss = r->ru_ixrss;
-	r32.ru_idrss = r->ru_idrss;
-	r32.ru_isrss = r->ru_isrss;
-	r32.ru_minflt = r->ru_minflt;
-	r32.ru_majflt = r->ru_majflt;
-	r32.ru_nswap = r->ru_nswap;
-	r32.ru_inblock = r->ru_inblock;
-	r32.ru_oublock = r->ru_oublock;
-	r32.ru_msgsnd = r->ru_msgsnd;
-	r32.ru_msgrcv = r->ru_msgrcv;
-	r32.ru_nsignals = r->ru_nsignals;
-	r32.ru_nvcsw = r->ru_nvcsw;
-	r32.ru_nivcsw = r->ru_nivcsw;
+
+	compat_rusage_convert(&r32, r);
 	if (copy_to_user(ru, &r32, sizeof(r32)))
 		return -EFAULT;
 	return 0;
-- 
2.43.0

