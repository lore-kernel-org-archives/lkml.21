Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638463;
	b=4XGrhBOvqncdCNzx8nxSZR5/OG0444+JFBrCQKXKYw5kawYvbJ5sfZT/Z/SwvnBv5Z1a
	 H3Gj7V8c3JBbUj0h354kJH8jWqVKBBIdbiQ52sWfu4VP9m4yT6mvwI1HotrmvYeFEqRCj
	 PDINWZmSDuMTOWSVjBgFB27wUP950XHs4iCykw6it66p/CpvjxXrA0XyX370YRoPUATQt
	 sWCLHv9yKYMhDcMMuQC0O1PcwOfQqJPpUKzQI8iHAAsIMfeyHljtdeJdEWITGos1y/wPf
	 AgWQ3ta7ABlLb3I5afZik87S1BJQFqe1lSWGalpnde1coH6QDNQisDQFL0o/2fj/1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638463;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VaeMufVfFna1smb0nCMqabFjfBsfOt9nkDE4fLCqxsk=;
	b=RcRrB3ChiUdePQFCmW7Vj/DMe4bQlD7QWVvkEXAnajKkzwKwY2gdtOYAfBTkkdoPy0o1
	 5mXDTrYAHyxrJWF9mLeC72ysIcYqnzmR8fY8B1wZEoZfRZ2fSo09Ahmf0GH4qf80rSCu+
	 VmoZt4zypsBTJ9nu1684z8iGIgr7g3ORAcEGNG3m4o7NHd1M12hAZtT+HeCFvWjME7AUF
	 isxVdAfeaapody1OwQvFx36xKHHu4dNAJdfaNebyai2sngd3lLiCNPK+eD36IgYrJhevE
	 SpCVU703wPTHBORGz0SnjmWT8UQ625a44qxCIVns3Pw7EvZBtHhLkTPQ1ySHtm9O3FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EnHxkW6s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O8q+TAj8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456CA606A31F;
	Mon,  7 Dec 2026 10:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EnHxkW6s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O8q+TAj8
Date: Mon, 07 Dec 2026 10:14:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638461;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VaeMufVfFna1smb0nCMqabFjfBsfOt9nkDE4fLCqxsk=;
	b=EnHxkW6sy/Igr8uNwszFX3fo6Odi6EbhjPijb+vRFDF6PTai8TE+/NcFQwxigmmb4qjmCm
	jT9/yy8T9q+2yqSpxq4acJZkYG/TA28wcKc0uF0vzYT2xfT2/ric9z29iiBrbni8U6NzwY
	wH7q0rMtplo1eOcfJFBpCxTWtGhwGw7QBD+iClQefzuzM1NWqxDfVOr1nwQjLKKg7Vyv0y
	CODYEkpRvHYACLaZ8k7ZK/os8IXW1W2vN3gwoIL1llg7Ppk2WZLrGQROsj7qicsKowIdcu
	32iQgtBBRK6RVsodMa12hd0ZmuUwbgOIg74CdY3orr1YvbH0sujc3+pzR8Q5cA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638461;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VaeMufVfFna1smb0nCMqabFjfBsfOt9nkDE4fLCqxsk=;
	b=O8q+TAj8hpDr5eb9iHkXxjgv7BPJ5VQcDMqfbx3oPhqmfNbO88TEmXeIvNFikQ9vo3eajc
	J9/eITkzz1c19gBw==
From: "tip-bot2 for Karl Mehltretter" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/preempt: Check preempt counts in notrace helpers
Cc: Peter Zijlstra <peterz@infradead.org>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Hongyan Xia <hongyan.xia@transsion.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C87f882f6c8a66a3d293b6ec00612fd5f25cb2edd=2E1795631?=
 =?utf-8?q?277=2Egit=2Ekmehltretter=40gmail=2Ecom=3E?=
References: =?utf-8?q?=3C87f882f6c8a66a3d293b6ec00612fd5f25cb2edd=2E17956312?=
 =?utf-8?q?77=2Egit=2Ekmehltretter=40gmail=2Ecom=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663846008.2286038.10073111560203084688.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     3100839ff10eb9e50296c110c284930650ddd951
Gitweb:        https://git.kernel.org/tip/3100839ff10eb9e50296c110c284930650d=
dd951
Author:        Karl Mehltretter <kmehltretter@gmail.com>
AuthorDate:    Thu, 26 Nov 2026 03:30:54 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:41 +01:00

sched/preempt: Check preempt counts in notrace helpers

The notrace preemption macros use raw count updates even with
CONFIG_DEBUG_PREEMPT, bypassing the underflow and near-overflow checks
used by ordinary operations.

Add checked noinstr helpers for notrace preemption-count updates and use
them in preempt_disable_notrace(), preempt_enable_notrace() and
preempt_enable_no_resched_notrace(). Export the out-of-line helpers for
module callers and retain raw updates when CONFIG_DEBUG_PREEMPT is
disabled. Remove the now-unused __preempt_count_inc() and
__preempt_count_dec() macros.

Share validation with preempt_count_add() and preempt_count_sub(),
leaving their preemption-latency tracing and ordering unchanged.

DEBUG_LOCKS_WARN_ON() evaluates its condition before entering its
instrumentation region. Branch profiling would therefore call
ftrace_likely_update() from noinstr text. Make the Branch Profiling
Kconfig choice depend on !DEBUG_PREEMPT, covering both
PROFILE_ANNOTATED_BRANCHES and PROFILE_ALL_BRANCHES without changing
non-debug configurations.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Hongyan Xia <hongyan.xia@transsion.com>
Link: https://lore.kernel.org/r/20261029093219.GH1779021@noisy.programming.ki=
cks-ass.net
Link: https://patch.msgid.link/87f882f6c8a66a3d293b6ec00612fd5f25cb2edd.17956=
31277.git.kmehltretter@gmail.com
---
 include/linux/preempt.h | 23 +++++++++++++++++------
 kernel/sched/core.c     | 40 ++++++++++++++++++++++++++++++++++++----
 kernel/trace/Kconfig    |  1 +-
 3 files changed, 54 insertions(+), 10 deletions(-)

diff --git a/include/linux/preempt.h b/include/linux/preempt.h
index 06ff44a..b60fce5 100644
--- a/include/linux/preempt.h
+++ b/include/linux/preempt.h
@@ -217,6 +217,17 @@ static __always_inline unsigned char interrupt_context_l=
evel(void)
  */
 #define in_atomic_preempt_off() (preempt_count() !=3D PREEMPT_DISABLE_OFFSET)
=20
+#ifdef CONFIG_DEBUG_PREEMPT
+void preempt_count_add_notrace(int val);
+void preempt_count_sub_notrace(int val);
+#define preempt_count_dec_and_test_notrace() \
+	({ preempt_count_sub_notrace(1); should_resched(0); })
+#else
+#define preempt_count_add_notrace(val)	__preempt_count_add(val)
+#define preempt_count_sub_notrace(val)	__preempt_count_sub(val)
+#define preempt_count_dec_and_test_notrace() __preempt_count_dec_and_test()
+#endif
+
 #if defined(CONFIG_DEBUG_PREEMPT) || defined(CONFIG_TRACE_PREEMPT_TOGGLE)
 extern void preempt_count_add(int val);
 extern void preempt_count_sub(int val);
@@ -228,8 +239,8 @@ extern void preempt_count_sub(int val);
 #define preempt_count_dec_and_test() __preempt_count_dec_and_test()
 #endif
=20
-#define __preempt_count_inc() __preempt_count_add(1)
-#define __preempt_count_dec() __preempt_count_sub(1)
+#define preempt_count_inc_notrace() preempt_count_add_notrace(1)
+#define preempt_count_dec_notrace() preempt_count_sub_notrace(1)
=20
 #define preempt_count_inc() preempt_count_add(1)
 #define preempt_count_dec() preempt_count_sub(1)
@@ -263,7 +274,7 @@ do { \
 #define preempt_enable_notrace() \
 do { \
 	barrier(); \
-	if (unlikely(__preempt_count_dec_and_test())) \
+	if (unlikely(preempt_count_dec_and_test_notrace())) \
 		__preempt_schedule_notrace(); \
 } while (0)
=20
@@ -283,7 +294,7 @@ do { \
 #define preempt_enable_notrace() \
 do { \
 	barrier(); \
-	__preempt_count_dec(); \
+	preempt_count_dec_notrace(); \
 } while (0)
=20
 #define preempt_check_resched() do { } while (0)
@@ -291,14 +302,14 @@ do { \
=20
 #define preempt_disable_notrace() \
 do { \
-	__preempt_count_inc(); \
+	preempt_count_inc_notrace(); \
 	barrier(); \
 } while (0)
=20
 #define preempt_enable_no_resched_notrace() \
 do { \
 	barrier(); \
-	__preempt_count_dec(); \
+	preempt_count_dec_notrace(); \
 } while (0)
=20
 #else /* !CONFIG_PREEMPT_COUNT */
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index bc0142b..12baf88 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6062,7 +6062,7 @@ static inline void preempt_latency_start(int val)
 	}
 }
=20
-void preempt_count_add(int val)
+static __always_inline bool __preempt_count_add_checked(int val)
 {
 #ifdef CONFIG_DEBUG_PREEMPT
 	/*
@@ -6074,7 +6074,7 @@ void preempt_count_add(int val)
 	 */
 	if (!IS_ENABLED(CONFIG_HAS_SEPARATE_PREEMPT_RESCHED_BITS) &&
 	    DEBUG_LOCKS_WARN_ON((preempt_count() < 0)))
-		return;
+		return false;
 #endif
 	__preempt_count_add(val);
 #ifdef CONFIG_DEBUG_PREEMPT
@@ -6084,6 +6084,21 @@ void preempt_count_add(int val)
 	DEBUG_LOCKS_WARN_ON((preempt_count() & PREEMPT_MASK) >=3D
 				PREEMPT_MASK - 10);
 #endif
+	return true;
+}
+
+#ifdef CONFIG_DEBUG_PREEMPT
+void noinstr preempt_count_add_notrace(int val)
+{
+	__preempt_count_add_checked(val);
+}
+EXPORT_SYMBOL(preempt_count_add_notrace);
+#endif
+
+void preempt_count_add(int val)
+{
+	if (!__preempt_count_add_checked(val))
+		return;
 	preempt_latency_start(val);
 }
 EXPORT_SYMBOL(preempt_count_add);
@@ -6099,7 +6114,7 @@ static inline void preempt_latency_stop(int val)
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 }
=20
-void preempt_count_sub(int val)
+static __always_inline bool preempt_count_sub_debug_checks(int val)
 {
 #ifdef CONFIG_DEBUG_PREEMPT
 	/*
@@ -6109,15 +6124,32 @@ void preempt_count_sub(int val)
 	unsigned int pc =3D preempt_count();
=20
 	if (DEBUG_LOCKS_WARN_ON(pc - uval > pc))
-		return;
+		return false;
 	/*
 	 * Is the spinlock portion underflowing?
 	 */
 	if (DEBUG_LOCKS_WARN_ON((val < PREEMPT_MASK) &&
 			!(preempt_count() & PREEMPT_MASK)))
+		return false;
+#endif
+	return true;
+}
+
+#ifdef CONFIG_DEBUG_PREEMPT
+void noinstr preempt_count_sub_notrace(int val)
+{
+	if (!preempt_count_sub_debug_checks(val))
 		return;
+	__preempt_count_sub(val);
+}
+EXPORT_SYMBOL(preempt_count_sub_notrace);
 #endif
=20
+void preempt_count_sub(int val)
+{
+	if (!preempt_count_sub_debug_checks(val))
+		return;
+
 	preempt_latency_stop(val);
 	__preempt_count_sub(val);
 }
diff --git a/kernel/trace/Kconfig b/kernel/trace/Kconfig
index 35d043b..a940dbe 100644
--- a/kernel/trace/Kconfig
+++ b/kernel/trace/Kconfig
@@ -663,6 +663,7 @@ config TRACE_BRANCH_PROFILING
=20
 choice
 	prompt "Branch Profiling"
+	depends on !DEBUG_PREEMPT
 	default BRANCH_PROFILE_NONE
 	help
 	 The branch profiling is a software profiler. It will add hooks
