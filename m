Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730606;
	b=35kEWpR5oShm7pfOMQRpsaSU00J1v08SofbPldawL9jqQhUltyo/1/gRqg83RsCB8mWv
	 Fed0C7ABik2rpPc1hYyjcVJTMheIxsnQrGrFtoNWaB7w7kLIvb2LVz3v1oKUDni560eDQ
	 pouF68gE82RxxFDEQL7GAL/Qh9HwK3t2bqI/3JN86kg+3DZGO7PqdSnZyS0jR4fmL9Gw/
	 SYdr+Qna+D24xM6cHdzVKZr3kQxo7pLNmJKLqODsF/8N822QHDQ4ImcChyy0STRT5i6Jt
	 cNa3S4ss81f8Ng92UzJ2r/yypnK7IIqk5efRy6WUs+tfz5N3EzzBNQuhXQwsiYUNSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0mAHPn9Q2uLhoXMSpcj3EaceSY8Jva3sZk2AIQHX84I=;
	b=oEk3vHkgZayFslQiadtnjj1L85fZ7YN4YmYTYfAq/3X/I0/UfDCDlU+4nM9THofnjaDp
	 iI3upaUw28L8yRZMCTLF/LBWT3Hq2xc1VKvRphh5E4waNMgYJCqOKyVBcm2eYGGcYubWa
	 YfSqHYixbiYyMm/eUol96jUHNwkJvD7yBk8rkf4QtmUUYXHlDcH4DU7jQvtcAdAf9ttyO
	 CkBhlRsOFRiq6j21MYVtwGxkg2F0jZG5ZbEWCS1E10tMDV57u+5lteQZu59nUlO3vrmXS
	 sUnD8ewXiYde0EoaoP0CRFeQ5GorWdzEnkQSh3QzLRgsEfl8pjjszBzZYHdN0bl2T/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPZ4B+dt;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F40606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPZ4B+dt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so54713105e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730605; x=1799335405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mAHPn9Q2uLhoXMSpcj3EaceSY8Jva3sZk2AIQHX84I=;
        b=oPZ4B+dtbajYL6kPX0rzQwna00Ogh07qgG/XdRRDGeC9/mRmifl7xzQz58cY/psv3T
         WTjXrYiae0gXWPDIL7oQdkmbMVoVs5QmXNBO6w/5NS3nf4JD+J0kPTY2kuL8sL6/4Oa7
         tciw6vSPX8hpOiHNB6XjCjIcO/z3wTfVBqrutt0aaS5j81EnhWVquI0NqEOHyeE/QOvC
         cQg9JMEkCn9l+ZffPoPw23ZU0nvCJ9tjiXZ6I3aLo8Iq7rGnUTs5Sq5vXUiLUHPsEtzd
         vLVicXoH9vw/q0aXSr0GpWN8uomQQLJbm4MZHmWuj/K6msgKcSSQYcNlQZd8GUNshBji
         ZGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730605; x=1799335405;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mAHPn9Q2uLhoXMSpcj3EaceSY8Jva3sZk2AIQHX84I=;
        b=snzm4eeGzDnGEdejFpH4ic+PoXjJVkD9qo2wz0gHSR4s0bTDNEF+oRB76tymYm2YIZ
         +cFdRN/lPaDF+0RB8/JfDE96bwvgzcCUWxYuMzQHy09GEdXOkmPnZOYiB3R7+O9Fx3qI
         mJLusKSqB7JtzqrCzlQwz0F3E4i9T+5tZYulUb2JC+lDpq+meSxAq4QNtNndbkWoRGJr
         MxNEw7TG1s+YEP9WvkwnOERLQPNMSJ67Pz4X+d3eUmNE5SW/FmONh2hNAnFS6JI9YGWe
         RKv2pPEIgClW/uKR8u/gl38WWQM07+Vo7Su1ACF3bOoGsA8a76gd6LDssTALNDaXK/Gw
         3Jqg==
X-Forwarded-Encrypted: i=1; AL+hErFjXshd1XnXUZrG+8y0aXPaQTFasgAq5EQoEpMKk/cI9Orf+FCHhIozzRqFPnOiFC8+nf+7I2Day7yb/zI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6ot+HsDpwSHlT9iD6qAUuxj53JCgyXxB0CxmxqrKP7OpHhKpS
	qcUr/YQrhLax1QmdXw58ByV5S8rxLouOnR6ZV9QjXDI387PDCGMcFu58
X-Gm-Gg: AZFdTZdU7P805xSykaMSMZnREJJeX2oIZDyhhlCzRKzBvIK+nHohBI8ageDcEPIUECd
	sfgE9LY9V8KHK2J9/rxtsi72xH9ZkP4KUeXs8bYi7vsM/irENpzwxzf2LL14FBfuXeHhwXyAnCg
	WikpRHePN7YeUKmPRoevQ1FVOXobLbH1TChOoPsHp63YE/HfV1m4dKq+g1zEjsPJWtks0O0RmQ6
	UF2vlwqthGTg6Z5lHD1aVMt4h1mNZCys9qNee/CNiMeeAJdSzDoq6OIHQ6HilGrxB4wUd0vD+Nh
	jaZaJLi/uE54B9sXwBwbP7+0RqqUlMQ/QsphsirRpqiFCm/M43KM+9eg73NhxvhN/hmWwssxp9m
	1CLci4QGy8aT9WIMIRPTOaMyJzlCHpGh4FzEd+4ngdFKjgbGVgOg51FzUQh3w3ONTEJj/BGdJkp
	lEnlCVDIorOIVs7IlCc/xcRFUbFl3BbklCAPuaOENvPzwKn36c9lkyMI9JdXo8qybM6PmDXNu9U
	SsCu4LhOziNXS6EvDbKqAMSZRZ9VmsUClQzUOn0/HoVTzv3JD0coNi8sc0VYcKeVEK5yBvD2Vss
	A2kck1qg2OYTH8Kc99oy8GDIRhhgCU9qX2yTP0Yn16IOH8dYNZll51iExFOlmqwwtcJQyA50QpT
	J1dny852YfzfTK6xllRkb8eUM1aqqKNBKdOBJkWNq3iBOL64Bug==
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr443767875e9.9.1798730604959;
        Thu, 31 Dec 2026 07:23:24 -0800 (PST)
Received: from Eyup-Cans-MBP.home ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm805393435e9.1.2026.12.31.07.23.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 07:23:24 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: [PATCH v3] signal: don't wake another thread for a signal sigtimedwait() takes
Date: Thu, 31 Dec 2026 18:23:16 +0300
Message-ID: <20261231152316.83997-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a signal wakes do_sigtimedwait(), it restores the blocked mask
before it dequeues the signal. If the signal is shared,
__set_task_blocked() finds it still pending and newly blocked, and
retarget_shared_pending() wakes another thread that doesn't block it.
That thread finds nothing to dequeue. If it was in sigtimedwait() or
epoll_wait(), the syscall fails with EINTR.

Dequeue the signal first, as the code did before commit b182801ab35f
("signal: do_sigtimedwait() needs retarget_shared_pending()"). Signals
that are still pending after that are retargeted as before.

This is an improvement and not a bugfix. Spurious wakeups are possible
anyway, so epoll_wait() and other syscalls that don't handle them can
still falsely return EINTR. Raphael Bauer's test, with two threads in
sigtimedwait() and one SIGALRM, no longer fails in an arm64 VM. Oleg
Nesterov's variant, which sends the signal in a loop, still fails within
a few milliseconds.

AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
the patch, the tests and this text. I reviewed it.

Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
Link: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
v3: say that this is an improvement and not a bugfix, and use Link:
    instead of Closes: (Oleg). No code change.
v2: https://lore.kernel.org/lkml/20261230231401.16316-1-eyupcanakman@gmail.com/
v1: https://lore.kernel.org/lkml/20261227100942.65860-1-eyupcanakman@gmail.com/

 kernel/signal.c |   6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index 8539cf3aaa7c6763774355d625d7a3cc2f1171bd..e6ee15abf2ff59efd1e9fcaf82c1765174e4147c 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -3850,9 +3850,13 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
 					       HRTIMER_MODE_REL);
 		spin_lock_irq(&tsk->sighand->siglock);
+		/*
+		 * Dequeue first, or __set_task_blocked() wakes another
+		 * thread for the signal we are about to take.
+		 */
+		sig = dequeue_signal(&mask, info, &type);
 		__set_task_blocked(tsk, &tsk->real_blocked);
 		sigemptyset(&tsk->real_blocked);
-		sig = dequeue_signal(&mask, info, &type);
 	}
 	spin_unlock_irq(&tsk->sighand->siglock);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.0
