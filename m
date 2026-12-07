Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636834;
	b=lsYZkKz1VpfkDoFpxArHfOwe08TnhXf16jV2dxWeYG1mDzydNQvhOxJ6T2CFYQHx04Yv
	 dbk+ASUrctwHW5xUQ1VOCjq0cePpP6eMB0r+/cxEIG16X8aqVOVNpO+mp8ZTwvWj0NcSz
	 Ei2cwfjDvN9Eov1NJMda8tFIGZ0ijccJ2veRqrQbfxyqhF8qJucs/CAojwCzTG9M7I05F
	 JGqH34EEOUWu7VM8p/CM729qgE1c5qO6vDvU+elTwBxyPEJAaqub3Q1qWDzH3F8CeD1Lr
	 FeBhPx8jozS7DN4ZjJBaCGxP0w66ykXv+ovkOsaB/XXWxdmFLhI7VvWTs7LaCXy+/dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636834;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=crPPsdDiYG5/Y3tH/3Ntq/q/Logr+jE7Z/CtWJFijOk=;
	b=kTbLi8KlGyboyQxIvOsaDpv47oq7egwf7mNc6O9x1XesmDfhG7JO4YCWeJz3Ji9BXIuO
	 YO79YpUQRCKfVbOFGHwtdvb7qabJLAv+LwXgssAUscO1OsyGloFYhs3hkWBCcNwiHr0ls
	 4zJxs9PTncyvQ0ux8Opz7P3AabQiSnRWTE2qmMliCZoAZUKTPyZIt1xhLrm7aEGT/NECN
	 Rl+p2IJER8Af+znYtpBA1V4aI2OSF9L2Cwfemomh308pD8/Hf7F3w55I3lfd1BY38hVtk
	 6QwNUh7DCVbjNl5gYSw7DcpPN+8mRcW6bakvBn2eWfhJbFexH6W7GBdxpB1j47j3onQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kUy4DXAa;
	arc=none smtp.remote-ip=91.218.175.53
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502DC606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 502DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kUy4DXAa
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LqPAiVKvM8i9OOmngK2kT1hKy57xU5p5r+iHVCLDovc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636831; v=1; x=1797241631;
 b=kUy4DXAaDluMV8McNtlBSnxLXXOQ0CfykGMmRHM8RDZ+DSooPRnuKgYdcIJ9jjZgvZT6ElZQ
 xPp4YUvmAVZqPWSg+Yt/JnoByokHQgx/x/LAeaInfSrTat7FKnw+5mgZ7RI8rixf4HDcA2hqxZ4
 gS2WX49VfTpPiqgO4wGjv/SY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f4350ebe5e948009;
	Mon, 07 Dec 2026 09:47:11 +0000
X-Mizu-Trace-ID: f4350ebe5e948009
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcutorture: Fix null-ptr oops in rcu_gpwrap_lag_cleanup()
Date: Mon,  7 Dec 2026 17:47:03 +0800
Message-Id: <20261207094703.8383-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

For RCU testing, the gpwrap_lag module parameter is enabled by default,
and provides ->set_gpwrap_lag(), so the rcu_torture_cleanup() always
invokes rcu_gpwrap_lag_cleanup() without checking whether the gpwrap_lag
hrtimer was setup. if any of the many initialization steps fails before
rcu_gpwrap_lag_init() has run, the statically allocated gpwrap_lag_timer
is still in uninitialized state, the hrtimer_cancel() on such a
never-initialized timer, will trigger the following oops:

    Oops: general protection fault, probably for non-canonical address
    0xdffffc0000000002: 0000 [#1] SMP KASAN PTI
    KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
    RIP: 0010:hrtimer_active+0x54/0x280
    Call Trace:
    <TASK>
     hrtimer_try_to_cancel+0x6b/0x530
     hrtimer_cancel+0x10/0x20
     rcu_torture_cleanup+0x9e4/0xe40 [rcutorture]
     rcu_torture_init+0x16c7/0x3ff0 [rcutorture]
     do_one_initcall+0x64/0x430
     do_init_module+0x292/0x6e0
     load_module+0x5ac6/0x6f10
     idempotent_init_module+0x357/0x6e0
     __x64_sys_finit_module+0x10c/0x160

This was reproduced: insmod rcutorture.ko stall_cpu=360 stall_cpu_block=1

This commit Add a gpwrap_start flag that rcu_gpwrap_lag_init() sets only
after the timer has been successfully set up and started, and guard all of
rcu_gpwrap_lag_cleanup() on it.

Fixes: aafe12f98064 ("rcutorture: Perform more frequent testing of ->gpwrap")
Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 49a259e55834..8e3a16993b5c 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4627,6 +4627,7 @@ static enum cpuhp_state rcutor_hp;
 
 static struct hrtimer gpwrap_lag_timer;
 static bool gpwrap_lag_active;
+static bool gpwrap_start;
 
 /* Timer handler for toggling RCU grace-period sequence overflow test lag value */
 static enum hrtimer_restart rcu_gpwrap_lag_timer(struct hrtimer *timer)
@@ -4666,15 +4667,19 @@ static int rcu_gpwrap_lag_init(void)
 	gpwrap_lag_active = false;
 	hrtimer_start(&gpwrap_lag_timer,
 		      ktime_set((gpwrap_lag_cycle_mins - gpwrap_lag_active_mins) * 60, 0), HRTIMER_MODE_REL);
+	gpwrap_start = true;
 
 	return 0;
 }
 
 static void rcu_gpwrap_lag_cleanup(void)
 {
-	hrtimer_cancel(&gpwrap_lag_timer);
-	cur_ops->set_gpwrap_lag(0);
-	gpwrap_lag_active = false;
+	if (gpwrap_start) {
+		hrtimer_cancel(&gpwrap_lag_timer);
+		cur_ops->set_gpwrap_lag(0);
+		gpwrap_lag_active = false;
+		gpwrap_start = false;
+	}
 }
 static void
 rcu_torture_cleanup(void)
-- 
2.17.1

