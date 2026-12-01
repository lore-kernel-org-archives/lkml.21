Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168525;
	b=mlVcwQS8A5tukaAMIPLr45ZgPrcKBjrAfzO3HJHfX5XyY18TeY/EVNykargUe0rHiGuM
	 PYkd5TsWZrHYOfyDEfJw49S1VjKP2UrgzG4XjcbZJLxsytEs8lalEgL1C7AuB3ZA6amB+
	 UTsSKSlE5nuUGTQI7HG0xjraq6oKNYWj6bsJ87uUN17pUhWEtQH1XMzIUnas83z2LDQNQ
	 Hxq8eUBpRbY2yLi/SKpT0U/a95/pdQTPQ4xBLkVXr9AJwMz+8eDTccbEtlXxuOGOhDIpS
	 83j6cWvkLxB6ua2G/QFFvixTQ9TPlnqA950FhwIix2hAOnfKA5oMuLFoL2M9td0IctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=iC75ZPy7QuN2WwBsNQdmholD2tBulSfaY106MIzy5xs=;
	b=ZFlmLZr899Ylxzf88HxJw2nXBKVXZ0wlAca5JRHdEuDKZwJUdChLCutGZ/WhX98szugI
	 m73p9DHDKN5arBXeGgb1aSYKstnd3oc28v/E4xIc9fzSNtM2nApSiz6cJfCj1+RKaPtAa
	 +idubWEyftWlxvizb/IATKep8Wh+r/+7MdRCukFRjVSVMKOUcT6GL2onP3lYIQUsh3osj
	 xFfE5tc9YpU7uDD7GqeM6vIehSNgTSlOEmzF4QQi0P1M7qkJpRNtYSb+jQ7R1w/ijdb+4
	 JweblbzbWyCVY3/G4A6gqbXZjmTddgBmupDVpSm8MJ34zD110lFeNagGE0yCfkO44Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlzJpUHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C1C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlzJpUHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F531F00893;
	Tue,  1 Dec 2026 23:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168524;
	bh=iC75ZPy7QuN2WwBsNQdmholD2tBulSfaY106MIzy5xs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=dlzJpUHviXIuHy/Fq0SD3irtshJzVQ1CjyCodFoW+X+tt0MLk5v/hxrEUTk3LHbMg
	 gWYnuGAZclF9q4RTunYU7kcrnd92W1K2okVG5plfgK3gzn4Yvf/RJoT9cG8cvH5wds
	 RhqC8/diQFtgQVJoLO33hPaPSEGgUynR5ddWJp5FsBGxchM5LJwbNbZjs7wAXswIpk
	 jpR0XC6QDIdGvXgfx6QQrIresA6+NU2NG3STK72tLeCeb4gyZsQg2NMZSUSW6jaTe1
	 gLkv9acBIrbImUL7gE2ciaS8bZrW7/C/q9Lhqk78WhwVJ6qoeT91EVfCkflMDWKwjL
	 T3rCC5oo10DEA==
From: Thomas Gleixner <tglx@kernel.org>
To: Christian Brauner <brauner@kernel.org>, Daniel Wade
 <danjwade95@gmail.com>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra
 <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>, Andre Almeida
 <andrealmeid@igalia.com>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Kyle Zeng <kylebot@openai.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] futex/pi: Reject owners that have no mm
In-Reply-To: <87v75cofql.ffs@fw13>
References: <20261116132622.34793-1-danjwade95@gmail.com>
 <87h5gyqv01.ffs@fw13>
 <20261201-fotoreporter-fastnacht-siegreich-312e2a63bbba@brauner>
 <87v75cofql.ffs@fw13>
Date: Wed, 02 Dec 2026 00:42:01 +0100
Message-ID: <87se0go9fa.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Dec 01 2026 at 22:25, Thomas Gleixner wrote:
> On Tue, Dec 01 2026 at 21:31, Christian Brauner wrote:
>> I'm not sure. I found the same bug while working on cleaning up exec
>> again. Afaict, checking p->mm before the futex state check breaks exit
>> race handling. But I'm not an expert so double-check. An exiting task
>> drops its mm after its futex state went to FUTEX_STATE_DEAD:
>>
>> do_exit()
>> -> exit_mm()
>>    -> mm_exit_exec_release()
>>       -> futex_exit_exec_release()
>>          -> futex_cleanup_end()   // FUTEX_STATE_DEAD
>>    -> current->mm = NULL
>>
>> and it can still be found by its TID until it's reaped. IOW, a task that
>> has just exited also has no mm, because exit_mm() sets current->mm =
>> NULL after the futex state went DEAD. So a dead owner hits the new check
>> and the waiter gets -EPERM which means glibc aborts. So I think this
>> breaks things.
>
> Fair enough.
>
>> Checking under pi_lock means a dead task returns at the state check and
>> never reaches it. Only state OK with no mm gets -EPERM which is a umh
>> tha that never exec'ed.
>
> But that really needs to be spelled out in the change log and comments.

I just read it again and it was spelled out in the change log in passing
in the last sentence but then the comment in the patch really confused
me.

But what really bothers me is the fact that the fix focusses on that
particular exit issue which makes the kernel go belly up.

Though it does not address the actually underlying problem:

    task::futex::state is unconditionally initializied to FUTEX_STATE_OK
    in copy_process().

That was "correct" before the private hash came around, but only if
"correct" is defined as "does not explode".

So I rather go and make this very explicit and not focussed on the
potential exit/exec cleanup accessing current->mm.

Something like the untested below.

Thanks,

        tglx
---
diff --git a/include/linux/futex.h b/include/linux/futex.h
index a895d8c69d66..5cee821081f8 100644
--- a/include/linux/futex.h
+++ b/include/linux/futex.h
@@ -61,6 +61,7 @@ union futex_key {
 
 #ifdef CONFIG_FUTEX
 enum {
+	FUTEX_STATE_NOMM,
 	FUTEX_STATE_OK,
 	FUTEX_STATE_EXITING,
 	FUTEX_STATE_DEAD,
@@ -70,7 +71,7 @@ static inline void futex_init_task(struct task_struct *tsk)
 {
 	memset(&tsk->futex, 0, sizeof(tsk->futex));
 	INIT_LIST_HEAD(&tsk->futex.pi_state_list);
-	tsk->futex.state = FUTEX_STATE_OK;
+	tsk->futex.state = tsk->mm ? FUTEX_STATE_OK : FUTEX_STATE_NOMM;
 	mutex_init(&tsk->futex.exit_mutex);
 }
 
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index a240638f69e5..f07e86d6bc2c 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1549,6 +1549,26 @@ static void futex_cleanup_end(struct task_struct *tsk)
 	mutex_unlock(&tsk->futex.exit_mutex);
 }
 
+/* This is safe lockless because all accessed state is thread local */
+static bool futex_exit_required(struct task_struct *tsk)
+{
+	switch (tsk->futex.state) {
+	case FUTEX_STATE_NOMM:
+		WARN_ON_ONCE(!list_empty(&tsk->futex.pi_state_list));
+		return false;
+	case FUTEX_STATE_OK:
+		WARN_ON_ONCE(!tsk->mm);
+		return true;
+	case FUTEX_STATE_EXITING:
+	case FUTEX_STATE_DEAD:
+		WARN_ON_ONCE(1);
+		return false;
+	default:
+		WARN_ON_ONCE(1);
+		return false;
+	}
+}
+
 /*
  * Invoked from mm_exit_exec_release() to cleanup the robust lists and pi state
  * of the outgoing task.
@@ -1564,9 +1584,19 @@ static void futex_cleanup_end(struct task_struct *tsk)
  *
  * After the task has switched to the new mm it sets it to
  * FUTEX_STATE_OK again in futex_exec_done().
+ *
+ * This also covers the case of a user mode helper, which starts with no MM and
+ * acquires a MM in exec(). The task's TID is visible to user space before that
+ * point, so user space could attach a PI futex to the task, but that's
+ * prevented because attach_to_pi_owner() catches that case as those tasks have
+ * tsk::futex::state == FUTEX_STATE_NOMM up to the point where they invoke
+ * futex_exec_done().
  */
 void futex_exit_exec_release(struct task_struct *tsk)
 {
+	if (!futex_exit_required(tsk))
+		return;
+
 	futex_cleanup_begin(tsk);
 	futex_cleanup(tsk);
 	futex_cleanup_end(tsk);
@@ -1581,11 +1611,13 @@ void futex_exec_done(struct task_struct *tsk)
 	 * This store does not have to take tsk::futex::exit_mutex because the
 	 * phase where waiters block on it during state FUTEX_STATE_EXITING has
 	 * been finished when futex_cleanup_end() set the state to
-	 * FUTEX_STATE_DEAD.
+	 * FUTEX_STATE_DEAD. The same applies to (user mode helper) tasks which
+	 * started with FUTEX_STATE_NOMM.
 	 *
-	 * This transitions back from FUTEX_STATE_DEAD to FUTEX_STATE_OK. The
-	 * ordering guarantee required here is that the previous store to
-	 * tsk::mm in the calling code cannot be reordered against this store.
+	 * This transitions from FUTEX_STATE_DEAD or FUTEX_STATE_NOMM to
+	 * FUTEX_STATE_OK. The ordering guarantee required here is that the
+	 * previous store to tsk::mm in the calling code cannot be reordered
+	 * against this store.
 	 */
 	guard(raw_spinlock_irq)(&tsk->pi_lock);
 	tsk->futex.state = FUTEX_STATE_OK;
diff --git a/kernel/futex/pi.c b/kernel/futex/pi.c
index 98f1b962e59a..1220c09e5552 100644
--- a/kernel/futex/pi.c
+++ b/kernel/futex/pi.c
@@ -508,7 +508,16 @@ static int attach_to_pi_owner(u32 __user *uaddr, u32 uval, union futex_key *key,
 			return -EBUSY;
 		}
 
-		int ret = handle_exit_race(uaddr, uval);
+		int ret;
+		/*
+		 * futex::state is FUTEX_STATE_NOMM when a task starts without a
+		 * MM. Only user mode helpers reach this point because they do
+		 * not have PF_KTHREAD set.
+		 */
+		if (p->futex.state == FUTEX_STATE_NOMM)
+			ret = -EPERM;
+		else
+			ret = handle_exit_race(uaddr, uval);
 
 		raw_spin_unlock_irq(&p->pi_lock);
 		put_task_struct(p);
