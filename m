Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695339;
	b=CGoSHMWTWYzUrkWzLm6BsJkWize+7zXlp1RwiohnYtL3Mucnqtnt7n46yqkdGSGkEM5t
	 vQci0w//EM42EyinTqRMDNQXRFxlIG8f7jniR05wPLhkTWtbwahVVNvMZ3qp3yjV6DXR+
	 lKBiRBofB6RPnkQupbdgXAMTxrEJqpb/G19RQeBm8cUQ1oohpfVAmQdSTIMtlfevx/Y7s
	 csmY0AlVix5HbKZO6unbRZmX0jEe8HBS8wunjCHA6KNyqyZVsDD47F61KtWgY0sJvyBdV
	 uQ/mHUB/zNfvkX0CvFxQPFlEmY+FV9umU/TBh3LMbimHalvl//wyr4LqPVSPn4bxTRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IW4E3Dyt8nuO/d1S9nhw5kq2Wy6Le7LA5BmVQoPBDss=;
	b=hahOHLkXJPEy5k/c5ReSHF4GVYFYQBEFnS2Z6xdgpYIc9mAGHu0yxa2FzkGRUsfunzcR
	 dDxA1YgGxLbn3tvqyslukOBhjNS6BBeJfEGbwxkbvttqxQcNx4SeVRGCmfQqMyfp7x+VB
	 Ugs9nSx2SJ/CEZ3K91nzu9o9oXDJUjucuyWefdRRnIqf94c5Sr5XR6XHfFAOTxSTBdf4B
	 16tkD/VAzK4XeEoji2HDY0sF3PsclRilXEI2p2/HMPL7XxrF4g58+LK1eKnHieHuxxqMS
	 CurRUvMVj/i//042hdQgmRlyIhaY6bLUVApvrcxr9sHSZ1EdbtwnXHMEPGvNRucEzzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khgtY9dH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D58606A684
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D58606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khgtY9dH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so148525e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695335; x=1798300135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IW4E3Dyt8nuO/d1S9nhw5kq2Wy6Le7LA5BmVQoPBDss=;
        b=khgtY9dH+MqbRsG6Lk3idgs///1McWeG3SsazrOS59lUaPy1Zjg8Ck/uEapAllefjJ
         RgB9r6G4op7vBIiOAlyDHrCDXqVydM+wdWsDJVTQRBR9sTz5OG15u/3qzY1kMQKGc+L9
         QIjqKcWSKmXg0pxRfkWa35SzBwhgDlFOi4tmnlN4dVo/8gH0CEEUkLqND6NSHrwuJvyg
         nuNalfBUOAzJNjsNfkNfqfqMej2Be3+QBFELOOkUg1RRWKN/M0HrSQCgM0W2uV4KTzfj
         k+yw5y5qkH1WS/Nk7NEdtNOT//toFCuT6nlhEiUv5dbULi3KouyJnR7fvE9tHepfDf4L
         Bqlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695335; x=1798300135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IW4E3Dyt8nuO/d1S9nhw5kq2Wy6Le7LA5BmVQoPBDss=;
        b=anOMfhjRv1y3qIa9YFLE4BEaTRBY6mMBeUsetvoOIOiq5wi3m3ipIeuqRpE/2wK0ZA
         uSQTJO9s5lWwMAE791zCayeHRmLw/1aUSrTy4K9SSXqb15TXN1pWfEmrSDuaRpo0IQRV
         O/SCD2mF4fPnteKdZilybg2zKiVhc7ri4QObZntAOZ49xHXDxR6a0iJXytvVexfuInRW
         wP8RjZaR6sZTGkDowqgaUQKOjZ8hZG2DHU1dJZGJnXeHQrNxjGrwDWsNyAiESSdO9I11
         roteJGSDaWkazBXrRqHWN+38A+8RjihiileSy/QzFElLFtif72sm4jkFZ/eaq2HCEWTJ
         Mvfw==
X-Gm-Message-State: AB4q+uE1+DhAmdxyjxXH4V/PZtB/jK+bvRTqPo37qh9E4zZwaFzjLzBF
	oxTu0Xl9CX2yH4cNwGIPFzmOxON71cPUWhrr2IoUh/ls5ELvdbWHyK2V
X-Gm-Gg: AZFdTZd5TFg1sBg1KYklLhtdPJ7C7c1wRSAFPjgtskaNGBTXn6+1oGSwD4VATPUwFdy
	U+HaZ2tEYi1jtxjozJ9MUy7LEwbujuHXVEIx7QHgwlHsB6tADL5swWQ/1RGMgsSzwE3N5wVWHN3
	5lD4hESNuawB3n/YBF47GzdPjOeCGSmSzpIWcHgM89ffPuu9Xl1v+F2CVVP7mXM49CTlFo/ChlI
	LMvt7d2AGVW96NvI9d24nmpsip23OVSeDV0bqA6fPjdGdMjvXlmjRCLr0307GPvoB1whGRwl9Gy
	qv/xUmVTg9F38OH0j+9YbQSofuB0FEJh2EK8sBv1qL9DxyOALe/wi15Vh/7zonQ593E2hNiQcM6
	f9SjyVBImyr+xmB7cX8T22gw1UgqWzl90vE1L2i6SmLJK6Q6kOXn8BHP4465/hG0FkUMrZMO1KN
	4s/jV37VEDZSg+tIf4IXZyB/jXEc2xJ25OTw/Br7LX7n9WQ7tfed5Rk+xQ9xzupIO+Ou4SFRFUT
	C9VG48mAdIC+P71J4NUrRsMOCrGen00DBaL04r6C9OPk+NsFI4n0TU4W2tGCSrWgRzhxm6hGv2h
	dQoHS4jEexqR3tte23LG5xMHIwbRQakbzyjRkokAn03Cr5mFLpuqVm9absg5pIY4b3Edie7IMc9
	QRez3ZvYByziCbTLfBPCh57cnET3mHC6xVtz0/jPDqO803o/1qFAaDGzsh1hBlvUhIxfXhC+CQd
	Nycy55TEX6PCJzC3eb4abG6F+Zm4NV0ieoxgNC2WlinaI=
X-Received: by 2002:a05:600d:82c4:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bdb253d3cemr34478225e9.6.1797695335360;
        Sat, 19 Dec 2026 07:48:55 -0800 (PST)
Received: from sanxchep-msi ([194.126.177.73])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm37392315e9.2.2026.12.19.07.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:48:55 -0800 (PST)
From: Sanxchep Sharma <sanxchep@gmail.com>
To: rcu@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>
Subject: [PATCH 1/2] rcu: Don't stall expedited grace periods on negative nesting depth
Date: Sat, 19 Dec 2026 16:48:41 +0100
Message-ID: <20261219154842.2154282-2-sanxchep@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219154842.2154282-1-sanxchep@gmail.com>
References: <20261219154842.2154282-1-sanxchep@gmail.com>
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

If buggy code invokes an unpaired rcu_read_unlock(), the task's
->rcu_read_lock_nesting goes negative.  Before commit 5f5fa7ea89dc
("rcu: Don't use negative nesting depth in __rcu_read_unlock()"),
rcu_exp_handler() handled a negative depth by setting the deferred-QS
flag and calling rcu_preempt_deferred_qs() or forcing a reschedule,
because __rcu_read_unlock() itself used negative values.  That commit
stopped using negative values, so it replaced this handling with a bare
WARN_ON_ONCE(), and it changed rcu_preempt_need_deferred_qs() to accept
only a depth of zero.

That return neither reports a quiescent state nor sets
->cpu_no_qs.b.exp, and synchronize_rcu_expedited_wait() never resends
the IPI.  Nothing is left that can clear this CPU's ->expmask bit, so
the expedited grace period never ends, even after the offending task
exits and the CPU goes idle.  From then on every
synchronize_rcu_expedited() caller hangs, for example every umount via
namespace_unlock().  An accounting bug elsewhere thus becomes a
permanent, system-wide partial hang that only a reboot clears.

Such bugs do reach real systems.  For example, commit ee40d543e97d
("mm/pagewalk: fix bootstopping regression from extra pte_unmap()")
fixed an extra rcu_read_unlock() that made early 6.6 kernels fail to
boot with "rcu_preempt detected expedited stalls" and tasks hung in
synchronize_rcu_expedited().  Other fixes for unbalanced unlocks
include a273559e9eb6 ("lib/alloc_tag: fix RCU imbalance in
pgalloc_tag_get()") and 99ebc509eef5 ("mm: memcontrol: fix rcu unbalance
in get_non_dying_memcg_end()").

This was seen on a production machine (Ubuntu 7.0.0-48-generic,
CONFIG_PREEMPT_RCU=y, CONFIG_PROVE_LOCKING=n):

  WARNING: kernel/rcu/tree_plugin.h:823 at rcu_sched_clock_irq+0x390/0x3a0, CPU#4: systemd-logind/1841
  WARNING: kernel/rcu/tree_exp.h:803 at rcu_exp_handler+0x4a/0x190, CPU#6: systemd-logind/1841
  rcu: INFO: rcu_preempt detected expedited stalls on CPUs/tasks: { 6-...D } 64002 jiffies s: 867905 root: 0x1/.

The stall then repeated for more than five hours with the same sequence
number, with runc blocked in namespace_unlock() ->
synchronize_rcu_expedited().  A test module that performs a single
unpaired rcu_read_unlock() reproduces the same warnings, the same
stall, and the same permanently blocked umount in a QEMU guest.

A negative depth means that the task is not in a reader, so restore the
pre-5f5fa7ea89dc handling for this case.  Handle it like the zero-depth
case: report the quiescent state immediately if preemption and softirqs
are enabled or the CPU was idle, and otherwise set ->cpu_no_qs.b.exp
and force a reschedule.  Use rcu_preempt_deferred_qs() for the
immediate report, as Paul McKenney suggested for a similar situation in
the rcu_read_lock_notrace() discussion, so that any other pending
->rcu_read_unlock_special state is also cleaned up.  That function
bails out unless rcu_preempt_need_deferred_qs() agrees, so also make
rcu_preempt_need_deferred_qs() accept a depth of zero or less.  Its
other callers are reached only outside readers, and negative depth is
never legitimate, so this changes behavior only for tasks that already
hit this bug.  Keep the warning, and add the task's name, PID and depth
to it.

With this change, the reproducer still warns but no longer hangs in
any of these cases: the task was in user mode, in preemptible kernel
code, or in kernel code with preemption disabled (the last case
completes when preemption is re-enabled).

Fixes: 5f5fa7ea89dc ("rcu: Don't use negative nesting depth in __rcu_read_unlock()")
Link: https://lore.kernel.org/all/b1b5d560-7c9b-4098-bb0f-469dcea4d8d6@paulmck-laptop/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Sanxchep Sharma <sanxchep@gmail.com>
---
 kernel/rcu/tree_exp.h    | 20 ++++++++++++++++++--
 kernel/rcu/tree_plugin.h |  2 +-
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/tree_exp.h b/kernel/rcu/tree_exp.h
index 01bdbd7e2..4cadbf2f3 100644
--- a/kernel/rcu/tree_exp.h
+++ b/kernel/rcu/tree_exp.h
@@ -804,8 +804,24 @@ static void rcu_exp_handler(void *unused)
 		return;
 	}
 
-	// Fourth and finally, negative nesting depth should not happen.
-	WARN_ON_ONCE(1);
+	/*
+	 * Fourth and finally, negative nesting depth should not happen,
+	 * but if some buggy code has invoked an unpaired rcu_read_unlock(),
+	 * the task is not in a reader.  Warn, and then handle it like the
+	 * zero-depth case above, but via rcu_preempt_deferred_qs(), which
+	 * also cleans up any other pending ->rcu_read_unlock_special state.
+	 * Simply returning would leave this CPU's ->expmask bit set with
+	 * nothing left to clear it, because the IPI is not resent, so the
+	 * expedited grace period would never end.
+	 */
+	WARN_ONCE(1, "rcu: %s/%d has negative RCU nesting depth %d\n",
+		  t->comm, t->pid, depth);
+	WRITE_ONCE(rdp->cpu_no_qs.b.exp, true);
+	if (!(preempt_count() & (PREEMPT_MASK | SOFTIRQ_MASK)) ||
+	    rcu_is_cpu_rrupt_from_idle())
+		rcu_preempt_deferred_qs(t);
+	else
+		rcu_exp_need_qs();
 }
 
 /*
diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
index 654fad4e7..a6dc78018 100644
--- a/kernel/rcu/tree_plugin.h
+++ b/kernel/rcu/tree_plugin.h
@@ -599,7 +599,7 @@ static notrace bool rcu_preempt_need_deferred_qs(struct task_struct *t)
 {
 	return (this_cpu_read(rcu_data.cpu_no_qs.b.exp) ||
 		READ_ONCE(t->rcu_read_unlock_special.s)) &&
-	       rcu_preempt_depth() == 0;
+	       rcu_preempt_depth() <= 0;
 }
 
 /*
-- 
2.53.0

