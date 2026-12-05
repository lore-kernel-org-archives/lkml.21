Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460508;
	b=zlC5asP00fFQ4B5K/Ic1ERq+GiCoPlfU7C106G/L59xEyfb2szxLfMzC9KzhMma1h9rD
	 XM0WepJFM8LySz3ztXvAnRb9UcDWoJ2rai0xH52pC8rQEVG1WIzHIlZis7AUy4N9YxFgl
	 4SB2tHNsTbVqRbdC9kNk9jPUe6uWRKyQdGJ3DyLVWEGGoUx2MW9VxKnwZNZeQoF0jeJJE
	 r64xQuoDiOKA1n7+gOKhwvkdDevo0ilynmiv/7xOy4HNcAPF3SeECef6RZ8vJSnvHNFJw
	 7uh4sqo015w8FsIdBYBB3ljdPGIrejTnecxWvAS+8BLXCwxbd0xMK5iT5lJGvI79auw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IqAU0zPBmx4lTGPw3xl2k4CdQjDhlSgTHNzkUpQQp2c=;
	b=a3YstqAVsOsR9EXxSUi0hX991+PPWZ9TLL2dCKG8qzpa2omauzd+HKC5okCrQKzm/ESb
	 5D9ylCpt3g5i4nHetHcCipp8YQwdLmsDpE5z+AscyIgcqAvCwlqqup+j7uuzf+OBg2lnq
	 MwjbV5PnGEF1vW8hACn0ydDz2nFjhH9w5Tn/eBBKmF7y35BqRdRcOmrVxk6gtvYHk3UWM
	 uUFlEX13KYChU9SZAOmOUCzFCjLuqtpeHeKXB0YWF2DnjILZ3UcSjsp3rHBGGRnWFmPYK
	 dzP3UUj7/dYtx0L0JAh9k9xr87G2f5i0/2GofwDY2ZCKN9PdsbQdq5HTf2td4L6S1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THrq1EoV;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66061606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66061606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THrq1EoV
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so12585795e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460507; x=1797065307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqAU0zPBmx4lTGPw3xl2k4CdQjDhlSgTHNzkUpQQp2c=;
        b=THrq1EoVwVHNi4cifweAjisLgnqCk6Z9T5oI5zoDVmkiOSUCwJlGy1JkyVJnJTlfnK
         m/EOGQsg0umuOaLwR2EWX/9TsbzojaI0lbeft5YK3w6LBMpKiI1m8AIJbv3DNCCZVZEd
         HJ/QMzcmNC7F5p3CQsP1us7A88hbRmBVfUhwP/acevDfU/gvl6Oyl9daKoTYWfmtqDXv
         X9XUc4o4/61r69ur8ft4EEJ9RIQy7EDgWiza2dhQX3WUFCum8Xv8+corhU+3ikkfVyra
         /58hVFfPAfSsfvF8hezyngl9XvXV6cdt693c0yza3bTEu5EVeIV0Sfj21pANOjXzy3lC
         YgjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460507; x=1797065307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqAU0zPBmx4lTGPw3xl2k4CdQjDhlSgTHNzkUpQQp2c=;
        b=0SRPAvxM9WaRiZN/Q6LAeleJ1skZ9WphgyeYxjS5AOoLHwBKYUw1kN2PJNGPbRDDfa
         S37iNmKU4HwK/8m4SK5tdVAPhmFKQ6mDDAwIBpGVr2v9NZ+5zb7r2tvFqVlLS7p5o8mq
         h48bTrsr7HQM0MQ2EHMtVHpYItsdKyXCORtSVK+jmBdfXY/JcJa3WBKtKEnn38vWSIWg
         d+dl2wvzv7XDPIrpE9t6T1ZMKoFBvQHD6by/26wAd6ROpeaGxL8pIuExQ9rGiK1az3vn
         nMfbZdVnoVZwq08KUkDX0qOeu4cHrpPCXeKR0ZNnE1tboDRUXQ01CfXNFn2Hmz8y5Uoe
         wASA==
X-Forwarded-Encrypted: i=1; AL+hErE+AZa6/elbUvaFdpIohTZet4KixBAEW2vRLF4m6I+n0gP86MLEofwZHLp8oOVht++fWdYoZ+u8jWozUdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9akNWXyXwjCoUHR5OKB4hJuILVuNNrrNulPHM2Xm1Tz4X3iKUZ
	4kyKiOWBdRsyqllx2fQi8qrEfklALQ+4hYOl0Bt01vlK79zH9chz41ox
X-Gm-Gg: AZFdTZcTk/hEIx9+qucQeVE0iglNPSd6WVxqcSWxH22i0Nju7B9FX8KsN+YVQpt8LVw
	nNB7u5kNPzh5W6u/a88/Nb/UURyLbrMJZQ6D59veLm7nkFWHHQYKfr77r4jBja1rpf89ityPs9L
	8r7r5plfeezcwUajzWVASvPs5hR8oHQDtUGxy3EiOoHcditkquUzF07B28VXDjg7ypfL/38F69j
	LAWNZjKfslDdDvEd6b8Y+kG1LFebSuUAV+6+aSO0AjJxQrkfNKSBs9uIun8VTA3lk5I7rHqsDZl
	f0Q79gUQFVx4pYbNzruMkwYLIMFQb6Wn/jcKePb37TamL1eBGjIRzVV0NCQWG4E7IcbIy1mFS3/
	SOI/9BwQRmd5Z/HGwkZfEk+U+Vvs4sZGeFLCuSCYWRrYYi2Z24/RtstFhRkMGr/b7ozY6sHCHqJ
	aMBpJZpHIM/GZW76zPnM81hPmdZhktXO3V+dyvo5XqvLCS0PalO819Uz1IljP7XT5VjuOxhXDwz
	XmHNZLZdyY2E455crYcjafdijFclZBgXrS6WfJdJ0puan1aZ5xoWQnl33nvmdjsJyN2va35BZz0
	ZKZ6L2GNHAX47ThYXA7BASk4QeDZ32z8tbyI5zz0KLT7Pu6MlmXcUw3KsdDY80Jq8nj50S5zl1j
	Zgb7CLBPz+26oll8ksNBMFw/HdBV2j1ou
X-Received: by 2002:a05:600c:310b:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bbeb6ed14amr80171545e9.3.1796460506748;
        Sat, 05 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost.suse.org (apn-31-0-1-176.dynamic.gprs.plus.pl. [31.0.1.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm109198295e9.3.2026.12.05.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:48:26 -0800 (PST)
From: Sebastian Chlad <sebastianchlad@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jiri Wiesner <jwiesner@suse.com>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Sebastian Chlad <sebastianchlad@gmail.com>
Subject: [PATCH] rtmutex: Initialize waiter::ww_ctx in rt_mutex_init_waiter()
Date: Sat,  5 Dec 2026 09:48:13 +0100
Message-ID: <20261205084813.31396-1-sebastianchlad@gmail.com>
X-Mailer: git-send-email 2.51.0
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

rt_mutex_init_waiter() does not initialize waiter::ww_ctx. Only
__rt_mutex_slowlock_locked() sets it after initializing the waiter. The
futex PI code uses on-stack waiters in futex_lock_pi() and
futex_wait_requeue_pi(), which are set up by rt_mutex_init_waiter()
alone, so their ww_ctx holds stale stack contents.

On PREEMPT_RT, rt_mutex_adjust_prio_chain() relies on ww_ctx in two
places:

  - [3] disables deadlock detection when the waiter the walked task is
    blocked on has a ww_ctx,
  - [6] converts a detected -EDEADLK into 0 when the original waiter has
    a ww_ctx.

With a stale non-NULL ww_ctx the futex PI deadlock detection, which is
enforced with RT_MUTEX_FULL_CHAINWALK, silently fails. The caller gets
success instead of -EDEADLK and both tasks stay blocked forever.

This was observed with the LTP ghostlock test (CVE-2026-43499) on a
PREEMPT_RT kernel. It sets up a 2-task cycle and requeues the waiter
with FUTEX_CMP_REQUEUE_PI onto a PI futex whose owner is blocked on a
PI futex held by the waiter. The syscall returns 1 instead of -EDEADLK.

In this case [3] clears detect_deadlock due to the stale ww_ctx and,
as both tasks have the same priority, the walk terminates at the
following equal priority check before it can reach the deadlock
detection. [6] reads the same stale field and is affected in the same
way.

Initialize ww_ctx to NULL in rt_mutex_init_waiter(). The ww_mutex slow
path keeps setting it after the initialization, so its behaviour does
not change.

Fixes: 6467822b8cc9 ("locking/rtmutex: Prevent spurious EDEADLK return caused by ww_mutexes")
Fixes: a055fcc132d4 ("locking/rtmutex: Return success on deadlock for ww_mutex waiters")
Signed-off-by: Sebastian Chlad <sebastianchlad@gmail.com>
---
 kernel/locking/rtmutex_common.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
index c38b7bdea7b3..1f56d40c3e66 100644
--- a/kernel/locking/rtmutex_common.h
+++ b/kernel/locking/rtmutex_common.h
@@ -218,6 +218,7 @@ static inline void rt_mutex_init_waiter(struct rt_mutex_waiter *waiter)
 	RB_CLEAR_NODE(&waiter->tree.entry);
 	waiter->wake_state = TASK_NORMAL;
 	waiter->task = NULL;
+	waiter->ww_ctx = NULL;
 }
 
 static inline void rt_mutex_init_rtlock_waiter(struct rt_mutex_waiter *waiter)
-- 
2.51.0

