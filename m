Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616939;
	b=3QOAoVW2ULuhAk84XsVKQ5BEr77FEEggoW6YZ6fag0QhS0sfABxRzq1UBj3AoWTAVirr
	 jEv4PsAsQMVFOj9dYqw+PCzSjWMYW7qth+cJ7AHEzfLffVwO1jNvuN0fl6vy31R08h/v7
	 ZcrEVIfL2AyWlq09yL1p29eK3cDtVTZ8bE8iqKqTH2mfJfQL9dlSUF7Fm/UPkqCxXbpJp
	 X54SmnkuHed84NBxbYBtB4/PSw8k32r0Qew+kBMX6ThKFr8g32/wUV2mEp4MH0680BlB+
	 WShXLo3Qh6uWFDvPM8bZ0sDZ5CLoVY6N4nJ0bzcMMQb5eO1LT/rIts3t5u9vw3NfFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zSX4shPyhVSXxWE7UDaEhtcNy5s0brBL1YhPlN8qO9E=;
	b=Wl8afbtMyfK9h4DClAp0wMXGrbFP3SbByEjXBTA5wUJdRsXdPfbuWSiqg0pucbUaZhtE
	 dIZvgVdmOZ9xMyaOIG/PAqviXhH7dCGvZiwvu6iRIRtqLB5UZRic6HlkkXzLxfiwwIpge
	 e8B5hhmNKY/oDvW2Gsw1xrCPbg67nwuQVo4b8ZxE1Adreej1OFcfTe3IjRWR3dOJ2nU43
	 /hw3DuDu4nNZZwbEq6T6zhjF5oMuaGVR23jBJ8rvBbkbgFe0NyMgmlJ4zKiFp2am4YZ9E
	 TzH+Zn9X/vHKT4Y6WddIAwJVZrKoD9GY+gk6cnRuDlKTsNam8yBeLjztUGtZ8XZtuUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Ix2rD/Qy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159DA606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ix2rD/Qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6983D1F0093B;
	Mon,  7 Dec 2026 04:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796616938;
	bh=zSX4shPyhVSXxWE7UDaEhtcNy5s0brBL1YhPlN8qO9E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ix2rD/Qy7Gdxzt/+fRP4tQ2qS3BMzOAEBdaGDs0fP8DPWg3b7LpCwuemdbqe0lUEr
	 AiSkgOHkHWIGEyqPWTq8PYHFIO6vJupjbReL43QM/jiIE3gE/DYbQf2Kl+S58k++H1
	 ryKxH4WX5dD+DuG1QfdcTxII45phlHjj+Jxj9SuM=
Date: Sun, 6 Dec 2026 20:15:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Egor Shalashnov <shalasheg@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, dennis@kernel.org,
 tj@kernel.org, cl@gentwo.org
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
Message-Id: <20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
In-Reply-To: <20261207001028.523644-1-shalasheg@gmail.com>
References: <20261207001028.523644-1-shalasheg@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 03:10:28 +0300 Egor Shalashnov <shalasheg@gmail.com> wrote:

> Currently, percpu_ref uses the global percpu_ref_switch_waitq to
> wait for mode-switch completion. Concurrent transitions of
> independent references contend on the waitqueue's internal
> spinlock. Completing one transition also wakes tasks waiting for
> unrelated transitions, causing them to recheck their conditions
> and go back to sleep.
> 
> This patch introduces a separate hashed array of 64 cacheline-separated
> waitqueues to reduce both lock contention and unrelated wakeups
> without introducing a separate waitqueue for each percpu_ref.
> 
> The issue was noticed while investigating full-volume discard
> performance in a thin-provisioning implementation in an out-of-tree
> module. Logical regions are processed concurrently, each requiring
> its reference to be killed, drained, and reinitialized after
> processing discard. Each percpu-to-atomic transition completes with
> an RCU callback that calls wake_up_all() on the shared waitqueue,
> even when no task is waiting for that reference.
> 
> In module-local fio discard benchmarks with 128 jobs, one pinned
> to each logical CPU, the earlier 64-lock results and the new
> 64-lock/64-waitqueue results gave the following completion times
> in seconds:
> 
> Volume (TB)    Locks64    Locks64+WQ64    Speedup
>           1      0.722           0.116      6.24x
>           2      1.399           0.207      6.77x
>           4      1.471           0.390      3.77x
>           8      2.834           0.668      4.24x
>          16      4.997           1.312      3.81x
>          32      9.467           2.354      4.02x
>          64     20.311           4.946      4.11x
>         128     40.135           9.532      4.21x
>         256     83.590          19.501      4.29x

Thanks.

We should be able to use wait_var_event()/wake_up_var() for this?  It's
256-way hashed and doesn't take a lock if nobody is waiting.

LLM spat out the below suggestion which I haven't checked closely. 
store_release_wake_up() was news to me!

: store_release_wake_up(&data->confirm_switch, NULL) is
: smp_store_release(), smp_mb() and wake_up_var().  wake_up_var() tests
: whether the waitqueue is empty without taking its lock, so it needs a
: full barrier after the store.  Without it the waker can see an empty
: queue while a new waiter still sees the old ->confirm_switch, and that
: waiter is never woken.

(I suspect that as wait_var_event() becomes more popular, that
256-entry array won't cut it on big machines.  We can address that
somehow when it happens, although that's a bit lame)

--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -5,7 +5,7 @@
 #include <linux/hash.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
-#include <linux/wait.h>
+#include <linux/wait_bit.h>
 #include <linux/log2.h>
 #include <linux/slab.h>
 #include <linux/mm.h>
@@ -70,8 +70,6 @@ static inline spinlock_t *lock_addr(cons
 }
 #endif /* CONFIG_SMP */
 
-static DECLARE_WAIT_QUEUE_HEAD(percpu_ref_switch_waitq);
-
 static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
 {
 	return (unsigned long __percpu *)
@@ -188,8 +186,7 @@ static void percpu_ref_call_confirm_rcu(
 	struct percpu_ref *ref = data->ref;
 
 	data->confirm_switch(ref);
-	data->confirm_switch = NULL;
-	wake_up_all(&percpu_ref_switch_waitq);
+	store_release_wake_up(&data->confirm_switch, NULL);
 
 	if (!data->allow_reinit)
 		__percpu_ref_exit(ref);
@@ -309,8 +306,11 @@ static void __percpu_ref_switch_mode(str
 	 * its completion.  If the caller ensures that ATOMIC switching
 	 * isn't in progress, this function can be called from any context.
 	 */
-	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
-			    *lock);
+	while (data->confirm_switch) {
+		spin_unlock_irq(lock);
+		wait_var_event(&data->confirm_switch, !data->confirm_switch);
+		spin_lock_irq(lock);
+	}
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
 		__percpu_ref_switch_to_atomic(ref, confirm_switch);
@@ -364,7 +364,8 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_a
 void percpu_ref_switch_to_atomic_sync(struct percpu_ref *ref)
 {
 	percpu_ref_switch_to_atomic(ref, NULL);
-	wait_event(percpu_ref_switch_waitq, !ref->data->confirm_switch);
+	wait_var_event(&ref->data->confirm_switch,
+		       !ref->data->confirm_switch);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
 

Could you please try that with your discard test and tell us how it
compares with the Locks64+WQ64 numbers?

