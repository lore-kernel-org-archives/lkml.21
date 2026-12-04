Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376858;
	b=l1Hz5wu3yKxSMVzbs5UKXsxexGkt3oMqN33kzG6JcV14I2/3eYsk9/kgaM9nZAkkWP3V
	 UBevC1OgVUIz+58x9oMfj8mlwJqT8uX4bDVLIL/HRcDFf2jlkn9hhMsPGR4VWPAjpLiaR
	 hMQxlmvm10WO7OEGjLJJRHJibyTqoftMEcMwjtDItrsVj7Ny+xLsIBuHYQWP88f6cz0+m
	 pkfvH0eeviyr0AqfZg6TVYh/dlqQZ83qx5bXorhpxX/DbrRHGeNEWTzA23QKUglhJ7k0x
	 f7VyFbq3XA/9LSMwvFeJbMhSeezTn2LOo0x9Wb6W/KGHT0v6X6m5dFr22A+3LFkgZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376858;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=brgqa9rPoo8sOmCsx8AfSZRU322zLAEog6JUQ9wKkYk=;
	b=0hPpJDS/coQl9zs6xHjcgfHUFwV4fb8S81kXyXlg4RCcl5UYBpqCk0cA7IFvTHp9REb7
	 6uanEXCexIis7Tv4JbNv+eG3bLA8ljq6SO51LFFUTI1xMhnjtEbsPiTYAbBkWpkNm+D66
	 m6t7paGUhaqN9t0iO/lBcrGHKlxQiIn8rlLsbFeB25q8dA1e0PFqUdGClsc2By4PhrOiC
	 PmXnOtxvhzz1IPpiNj1wEH0gG3XgPUvC+TUAwi10aqkhrh5zZhGYPLgposh8mMIs2AltN
	 MOOiTTy55NQ243DEi0Juvz/oUbKtOXWmkCLxrBtwJ5J7xgS0Bxa1Gcmz6O46cpbCWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GyqqNHKR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I7nqWcD9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A86606A322;
	Fri,  4 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GyqqNHKR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I7nqWcD9
Date: Fri, 04 Dec 2026 08:59:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796374753;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=brgqa9rPoo8sOmCsx8AfSZRU322zLAEog6JUQ9wKkYk=;
	b=GyqqNHKRppiaK1+nwCzoEDasLftiAtao3YNb44mP7+SF9daCdv05UTqyNIRC9DELywV6HD
	+ICUg3UO0uBWISiS9CKbUAwEoYpHWOEzYN6hAX2X1nRJcZDIx2M605+6uFhi649ZWAWyLy
	i51Iux7UT+2PHVfZElU7hwDKhXGNAmBA4Eby6cebXE7a+wbjTMjlBa2SXarKVMbxR4c3d0
	wY9D7wloAnDPimraDA2bAMTmqUq07t2xN/SZ/UUMSqc1zc2bj6c1vp4WuMuHTz5oehLr7o
	jMZRq/Zm4jA3RMWvfQ8BHw2lTF14LYeNs9ghBZM83NyLnA0shkJ2XlI6Gl/WCw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796374753;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=brgqa9rPoo8sOmCsx8AfSZRU322zLAEog6JUQ9wKkYk=;
	b=I7nqWcD9PdfpzkDxE0tg7qs8l+8UorOGEtPpSbI7ixmcj+nECbluZ7KIMZP416SyvV7sdC
	rvHNlTvdwnkz0qAQ==
From: "tip-bot2 for Peter Zijlstra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/core: Introduce __set_cpus_allowed_force()
Cc: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179637475225.2082270.13890953256572067941.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     e4ab146fb64a3ed31401987ab87f519151223479
Gitweb:        https://git.kernel.org/tip/e4ab146fb64a3ed31401987ab87f5191512=
23479
Author:        Peter Zijlstra <peterz@infradead.org>
AuthorDate:    Tue, 09 Sep 2025 17:42:51 +02:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Fri, 04 Dec 2026 09:38:19 +01:00

sched/core: Introduce __set_cpus_allowed_force()

Create __set_cpus_allowed_force() in preparation for __select_fallback_rq(),
such that it can be used while already holding rq->lock.

Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: linux-kernel@vger.kernel.org
---
 include/linux/sched.h |  1 +
 kernel/sched/core.c   | 14 +++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323..adde124 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1934,6 +1934,7 @@ extern void dl_bw_free(int cpu, u64 dl_bw);
=20
 /* set_cpus_allowed_force() - consider using set_cpus_allowed_ptr() instead =
*/
 extern void set_cpus_allowed_force(struct task_struct *p, const struct cpuma=
sk *new_mask);
+extern void __set_cpus_allowed_force(struct task_struct *p, const struct cpu=
mask *new_mask);
=20
 /**
  * set_cpus_allowed_ptr - set CPU affinity mask of a task
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15a..6db2ad9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2866,6 +2866,9 @@ void set_cpus_allowed_common(struct task_struct *p, str=
uct affinity_context *ctx
 static void
 do_set_cpus_allowed(struct task_struct *p, struct affinity_context *ctx)
 {
+	lockdep_assert_held(&p->pi_lock);
+	lockdep_assert_rq_held(task_rq(p));
+
 	scoped_guard (sched_change, p, DEQUEUE_SAVE)
 		p->sched_class->set_cpus_allowed(p, ctx);
 }
@@ -2874,7 +2877,7 @@ do_set_cpus_allowed(struct task_struct *p, struct affin=
ity_context *ctx)
  * Used for kthread_bind() and select_fallback_rq(), in both cases the user
  * affinity (if any) should be destroyed too.
  */
-void set_cpus_allowed_force(struct task_struct *p, const struct cpumask *new=
_mask)
+void __set_cpus_allowed_force(struct task_struct *p, const struct cpumask *n=
ew_mask)
 {
 	struct affinity_context ac =3D {
 		.new_mask  =3D new_mask,
@@ -2886,8 +2889,7 @@ void set_cpus_allowed_force(struct task_struct *p, cons=
t struct cpumask *new_mas
 		struct rcu_head rcu;
 	};
=20
-	scoped_guard (__task_rq_lock, p)
-		do_set_cpus_allowed(p, &ac);
+	do_set_cpus_allowed(p, &ac);
=20
 	/*
 	 * Because this is called with p->pi_lock held, it is not possible
@@ -2897,6 +2899,12 @@ void set_cpus_allowed_force(struct task_struct *p, con=
st struct cpumask *new_mas
 	kfree_rcu((union cpumask_rcuhead *)ac.user_mask, rcu);
 }
=20
+void set_cpus_allowed_force(struct task_struct *p, const struct cpumask *new=
_mask)
+{
+	guard(__task_rq_lock)(p);
+	__set_cpus_allowed_force(p, new_mask);
+}
+
 int dup_user_cpus_ptr(struct task_struct *dst, struct task_struct *src,
 		      int node)
 {
