Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820434;
	b=IPs4c3IgQhkDl/8mV8VlrsspGnwvLFjJuJ+CbWJHXJwLw4udJ17N5Lz5w7AcBCCeo3WM
	 KgkeA+e15oquTGTgK8F4pkLZfOUk3EIdxq6XEI9F/7RYYpYb/FjVtat/PMFm/YjiOLGzZ
	 +SRD6isStF28iTv76k9UcE++/pXP93X9MvuninXhG7Mp11QYyTzzJNHyvgVhMeD4w3dBm
	 CGMJiIrJ6VWDQa70oKeF7bo1ul43KyVeOzUETx5uQvPDL69XSLpXCkvHZGcGdSoj+8LT1
	 jGfKjsku4Pxcb+IYZ9PaHtd+BN8XlXKV5xFRO9u9OzRibgRmMFrCAp6SO5dtVL5dEwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iOBtwQ1+lsb3vu8b9DgfmkxFMojTSwQgXLp/Hv8alOQ=;
	b=4U2EllJzWRaunFueXkCVL2wRqizUM6nNL72blQkbGdskxO8A6wD3ywp34eioA3+uMuPI
	 1csSTz/6TK+oSkcP4BMJ+2r8ia3bw+6JhRZhu69cUjDOsY9NRWALE8MiKt/DSTeSZzx07
	 BS+TpesAPlrybpASuC2sX5GmiDiRIQwWOBPkl/ZSLwagj9h+tSYYbaAdPhLao9Dy+Jiqb
	 uTKxF6J7PTChZLoSU84h8TQExy7HgLez5O6wPPeQ4XbQtucD/sOJ0ckAGqlnEUk23Q57t
	 1qTlbqGZ3TaPFI21J2gRgQhVcbzOvBgyu6sNcb3PvhtMysluyRxJrdXcXCLJgX4DMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfYl29lC;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F521606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F521606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfYl29lC
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso401641a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820433; x=1797425233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOBtwQ1+lsb3vu8b9DgfmkxFMojTSwQgXLp/Hv8alOQ=;
        b=LfYl29lCPmFHZMRF2p85bAWE/EeHlLbxgHsAJZIUMD9Obm9n3W/D6OqJtqcCqx6jQR
         Q+7Sug9NcPkUNH4s6mM1lK7Mtb5dXEKFNHeeKC+PV5U5WVT7i8rsPTlZSgi8Ea7yIjr8
         DuhIESFkbSbaczp3BTWD9KgBG7w20LVDTLrmB+moUYyPLyl2TKxx0ElDW75yg5VxaH6z
         RQOmQC5ujuPnZrUP3Yf9WzStAybmz1pTHeZzgb1Lv7sb9XJPIWNdWnaQfkDdlekODe/J
         qQhEIYe6Y+2Fuya5afqiqPvn/VBCpoq57wGE/7a58sTrl4Nk6Sk56q1cqTY0ma08dFot
         JbUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820433; x=1797425233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iOBtwQ1+lsb3vu8b9DgfmkxFMojTSwQgXLp/Hv8alOQ=;
        b=ykpjem3awWf5eM+rxpTvdoiu2PpUtpmnrYoYtdQOm0rM7lrRTQrpzhqJn8xyJ0tz6s
         0XqYMU6VrE77vTRnNeCFrtK4gkIhuJxks+/E2/JEikX97GKJE9JxUmnB2a4p0DYgEsBa
         HwNVxw1KQ6OMWQIROozlx9aOeCM5QRVJnwXi8cxFe31yOSBv9jLILlH+yeeY0yLL9k4a
         OgVIXkcNbkYOoOZg2kSxRkDDUBIG24+17y0BC5AadPYHZpXpLr/xmDVg2MEujsKNhiCD
         NvYUyTj5mhNbQjt4azkFMUawiOEBE/1dhnfU6xMreCT/HIB8qlmEAkhxMDMQq8iL1vsl
         Bq/g==
X-Forwarded-Encrypted: i=1; AL+hErEAht23oh0GYuZuxKHuNKj3v2IZYoPqEVnXiADAEcVsnGpQQ49ka5K49mTOc8rloOQ5J2PzYgbZk6Ru/4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFajEmdnXufd4fpCFfcsMS0Xo/KJl9BC/h13uVk3i0QV0itlEoJ
	H1r9g+WrVIhKXkRIg0xLEqPQxx8X6MjyF/GS5IJstwNaAQi+yhsTRlAZwZwwR44Yakk=
X-Gm-Gg: AZFdTZdfkaOO88Bq2+/IBzr8DJAYxQEoEGlctTaZAGcRsTtXmJFoWicOHx/parrXuQX
	IRstwT3mv94/Of2kQRjkunDSMEBSJVW8Sf40ByAnzobmPAmpEfaKC2xbKPP6Kxof9gDOlZR9ZtK
	mE+Z1u5bPKdpIoYs2fuo0OEdRn/pD4ihDT+u7WUfMLp9pRi5lyBuXfvjxw0rRE8yAfmPwskzmLE
	QtRhDQpSUS0GUkxhh69a7Y8iixiJaO63Ph2nRBTYAlGNjq9T4gVkaJ0n/1jDFmKWCgRn6UTdy2Q
	28E8T2iuXWcOsv3nA5UCzyCkQj/Jc0TiFUEl16ROvOI7bFMkSzX3saPlnZaNJMYamRNbigDVJtp
	01s7nMUHui+JaJwsdGK49oOdUwtdLZUGdL6jO01HLN+Gk2kkIKljTgHyJmE7raqyPgZRAT+E2ZJ
	idVjxrtWNKSy29V4mQRhhMECgEbCEhJuUbGjt9CX1Rwhz+9AvIgIJIHH+D5yxqNjzUHSM9x2/IS
	5Oj4prxl0/Sh1v1JLsakTR/7Del4ucXnUDSHHO1BbWYsKifoS4PZBaGQ0IVgZ6Kg/CsH79fylae
	sx3no74+O4mdZ5H/rcwTj5mauoDhmd5SvqdMdAlhY9HXe6B6yxa15N4GnHlf6acQWyQhGCEnGLL
	bihobNyxqQSzN9PpEltrsh7OSaa7GYk3oTJDvrZt8FuzzoTGvFJcpr9aFWjUlrQ==
X-Received: by 2002:a17:90b:2689:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b86f4e5982mr2878189a91.51.1796820433291;
        Wed, 09 Dec 2026 04:47:13 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm2158583a91.4.2026.12.09.04.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:47:12 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH] posix-timers: Prevent a negative overrun count
Date: Wed,  9 Dec 2026 12:47:03 +0000
Message-ID: <20261209124703.90413-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The overrun counter of an interval timer starts at -1 after the timer is
armed and after each delivered signal. On delivery, the timer_rearm()
callback adds the number of periods by which it forwards the timer. That
is at least 1 for a timer which expired, so si_overrun and the value
returned by timer_getoverrun() are 0 or more.

Some rearm paths do not forward the timer:

 - hrtimer_forward_now() and alarm_forward_now() return 0 when the expiry
   time is still ahead, e.g. when CLOCK_REALTIME was set backwards between
   the expiry and the signal delivery.

 - posix_cpu_timer_rearm() returns early when the task or process whose
   CPU clock the timer samples has been reaped.

The counter then stays at -1. The signal is delivered with si_overrun set
to -1, and timer_getoverrun() returns -1, which user space takes as a
failure with errno EPERM. The second case needs no privilege: a timer on
the CPU clock of a child process or of a sibling thread runs into it when
its signal is still pending at the time the child is reaped or the thread
exits.

The expiry which queued the signal did happen, so there was no overrun.
Clamp the stored overrun count at 0.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/time/posix-timers.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/time/posix-timers.c b/kernel/time/posix-timers.c
index 5eabec168c66..0a35b1972b3b 100644
--- a/kernel/time/posix-timers.c
+++ b/kernel/time/posix-timers.c
@@ -316,7 +316,7 @@ static bool __posixtimer_deliver_signal(struct kernel_siginfo *info, struct k_it
 	/* timer_rearm() updates timr::it_overrun */
 	queued = timr->kclock->timer_rearm(timr);
 
-	timr->it_overrun_last = timr->it_overrun;
+	timr->it_overrun_last = max(timr->it_overrun, 0);
 	timr->it_overrun = -1LL;
 	++timr->it_signal_seq;
 	info->si_overrun = timer_overrun_to_int(timr);
-- 
2.43.0

