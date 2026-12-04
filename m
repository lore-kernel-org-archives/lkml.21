Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375357;
	b=YNugRTbQZsHGe7b1Ol/I191uB4OndV0VgJGSdR9j7iwLCQQ4Lvdt3LnYL8K8JrVL1J+L
	 KRRpIS9dZG+9MTUCtpeFYaKJ3sTruCgA6F9aG1CcU5mDUBYVqdCsRvvOJgvylwg4ewKfw
	 J5HPJkXnvfXX4LCdyCTGonffmcNupKVsEkhBHiSF5E/5isNYORHYsMOybOGfTzugGfLbT
	 Bnl3IaLTHo9mqOQmt7chGaS39A99Fc803yChX6t7r7qh4XTai6RVFQBoi+wQecW2IctF3
	 JDX6g9zU/+T6xqpJiJa7nSAUUCw5K6gtQrOVNpxLX1hgxBG+sgMOhV5cn4NL9ku/M2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375357;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RN++GGuhTAnbm/yUOi1aRjuAYmPlmpSIGUhseItIdCs=;
	b=OA70vnqipRjDZosJ71sjAUvYjT2yN9/3pbRmBqA6zJY9tVx5s6pYtuH36At7y52uhDpP
	 TIsuZ86PUZme8VAtYV57d5wrYLUcXEfeiUV0OhunRoDsehiErZsJJnw/9Cx+Lob68/O7A
	 WhD6y5wYmfkC9tjwVN2v1sdmGZ9GkrFXbpPorajLU1QLQ2So2K2dJmjRNgCF7QmBgBPxI
	 X8Lnm0exftvQ/uyByTdORFOVaVEO3VuIHaLaYGkxIy996r8TqoL7nIqLmuscU1b03OHU6
	 dn++UB/dFmExVZWhj98Xao8L04a8tSefiPETwPM9nIr0JIf/36PDA1cC2tUOYB4bVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=sFTrytB4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=agaSwSBg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87E5606A322;
	Fri,  4 Dec 2026 09:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=sFTrytB4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=agaSwSBg
Date: Fri, 04 Dec 2026 08:59:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796374750;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=RN++GGuhTAnbm/yUOi1aRjuAYmPlmpSIGUhseItIdCs=;
	b=sFTrytB46RxlwlfV0UrxwofLcH23OEIi1kWV2Sb82IBS4jW5UBcaEgPOyjmDcYlOnMlf7P
	4Perm+K3FgwGp3p9WF44a2IhMPGbiA0D3xrFIWN6ACKZ68XcNLHNG6uNhCmXc29lJRo/IR
	3IpxTpGhxR8ixyA6E+IPa5Jf0r78LcJ+tZrWZ1u7wqW4FoWgKq8HXOsGVneVaalV+WVJps
	lYYQJnOvDltNpDrC+UD3wCJsOcf373TQA1lwNw2f12rpaGOFun4KNOh4MIxqZBAb6l2YXY
	D6XnpoYnfEnz/sFBhLwl68s1TdiHmDaOvyBVCSOM+i5FWJFCniNtjnhpeFaqCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796374750;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=RN++GGuhTAnbm/yUOi1aRjuAYmPlmpSIGUhseItIdCs=;
	b=agaSwSBgmDR3LTaz75fJG6RPsQWo/BeM0e2ZUWD7/isl6WRznZ3aan43vXF6lMl7X4YLlR
	bCVt75uJxF/U9FCw==
From: "tip-bot2 for Peter Zijlstra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/urgent] sched/core: Absorb pi->lock into set_cpus_allowed_force()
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
Message-ID: <179637474931.2082270.3821281806391612401.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     47578f68a641a62f304fdbc8d50efadfb2b20fb6
Gitweb:        https://git.kernel.org/tip/47578f68a641a62f304fdbc8d50efadfb2b=
20fb6
Author:        Peter Zijlstra <peterz@infradead.org>
AuthorDate:    Thu, 03 Dec 2026 15:45:09 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Fri, 04 Dec 2026 09:39:16 +01:00

sched/core: Absorb pi->lock into set_cpus_allowed_force()

All remaining callers of set_cpus_allowed_force() wrap it in p->pi_lock.
Absorb that lock into the function.

Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: linux-kernel@vger.kernel.org
---
 kernel/kthread.c    | 6 ++----
 kernel/sched/core.c | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/kernel/kthread.c b/kernel/kthread.c
index fdb8fb0..f8a7df2 100644
--- a/kernel/kthread.c
+++ b/kernel/kthread.c
@@ -570,8 +570,7 @@ static void __kthread_bind_mask(struct task_struct *p, co=
nst struct cpumask *mas
 		return;
 	}
=20
-	scoped_guard (raw_spinlock_irqsave, &p->pi_lock)
-		set_cpus_allowed_force(p, mask);
+	set_cpus_allowed_force(p, mask);
=20
 	/* It's safe because the task is inactive. */
 	p->flags |=3D PF_NO_SETAFFINITY;
@@ -864,8 +863,7 @@ int kthread_affine_preferred(struct task_struct *p, const=
 struct cpumask *mask)
 	list_add_tail(&kthread->affinity_node, &kthread_affinity_list);
 	kthread_fetch_affinity(kthread, affinity);
=20
-	scoped_guard (raw_spinlock_irqsave, &p->pi_lock)
-		set_cpus_allowed_force(p, affinity);
+	set_cpus_allowed_force(p, affinity);
=20
 	mutex_unlock(&kthread_affinity_lock);
 out:
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index c379642..e089ccc 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2901,7 +2901,7 @@ void __set_cpus_allowed_force(struct task_struct *p, co=
nst struct cpumask *new_m
=20
 void set_cpus_allowed_force(struct task_struct *p, const struct cpumask *new=
_mask)
 {
-	guard(__task_rq_lock)(p);
+	guard(task_rq_lock)(p);
 	__set_cpus_allowed_force(p, new_mask);
 }
=20
