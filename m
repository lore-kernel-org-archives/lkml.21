Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116887;
	b=a5CT06w9fdA7/LuDyki1fpRDG6ocau6UkYWJmv/OucVEUcMTseP9lJettoiWw0Ub2FX9
	 lUz/0kNHuuK8uc+OoWlzUrgNwhDFXAiTz2LePeqJdTv6MGDjq5RN04bjeJtCDqxSEcOpV
	 perk+3TWof49P3LquWUFHBKs6MSvmG7o3I1r94uSt9X2+PV1NRuRtFbe/nh35UBg+lMaD
	 qAj2jul4DPZHG8JtUjan+SVmjPA/9nzgKWU2Wcp9F9ESShxC1ew/96kcxZpT3hcbGaJQ3
	 9aVNwg2yZeBkBEBQl6sZOkcIdFU3E0hHUh8OCh3tyoP9dQj9aMproQ3oPDH4+46+A4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PqGZ412mGvLJMohKEwnoaiDPwekH2MVGKiBlDjIued4=;
	b=w/c3/g6uu0y6vvi9zcci5/ZUxb+dcuNj5PAR0Zt6emoR/sxihJ9xHNp4PlGaf7M4Htgs
	 j08Xr4vPGzr8diMru/gF6hI+IBuQaRLeJ+OVHYCLdooctorq+2pBF3y+Tqepx0zaDuyWw
	 J7UF6TRClaqudL+9ZksBr5I/22I4vhkiNCamS3CshGRBbu+lpgr07BIy2PxWeQlZJePkV
	 eCINqlAjmkiZkd/vJRx1+wtu8ZFFTsTJvtnZgHT/rSY+wxpGy+hc/445sIqhmps2Fyf9n
	 ODPV0uPDw2lUd7bLbj/AgIkpU0wm7HdeIFHVL/PUOKO70f0p2jt91ouY2alMnsjbwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQtx+ATc;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4296F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4296F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQtx+ATc
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso1322495ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116886; x=1798721686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqGZ412mGvLJMohKEwnoaiDPwekH2MVGKiBlDjIued4=;
        b=EQtx+ATcuPT1xG+HlALKPw1THQ+To2TWobo5/EW4tOoykpfxnzL7uAQT9DYVlwI1Cg
         OzxloJOuy9lALikg9KoHNp5y2M1+rBK1X2O/vwxQULyuqWe507GNrNaMQbWiwjF0z4EB
         QXortr4E2w1MoHvw2N74ZnxudAQdL6xBJ+4TXWMp9/suRuKAt0XkqtJcqbGcR3wJX+qT
         Peb60fITwi+kpWV1SaN373fy5B/FdLbb+w4ICYhJ97jIKDiwVbUSybMaSCWLCwOFnLCD
         dvUtSE4VX0zIzvTaG14vcxFWXfm8holKyCqjGYOYX5RmChhnD83Q4S7yaEZbwzLtY04p
         4k9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116886; x=1798721686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqGZ412mGvLJMohKEwnoaiDPwekH2MVGKiBlDjIued4=;
        b=U/IZl1Tf4aZN9fPynqsR6YyGtzTfZ5/Ol8hJPD8xGPn/bHJwfNEhH/axde6q04uBZo
         USivgFgO8dybHlk4zcoVOQUqMJiApBvTxJhOn5txSLEWqbtval2azneuJIcyg2M8vgBV
         t/EZSnHJvV8X8hpna8zeuL0HWKmuLIm9GEgMUUFegB2oggSN41LXeW7Uk9KjO/hwdbVx
         gZWKMACFRxAoGGe7sA+OUu39+patterLMLj55a8N6b9ZL7Ox20tNoAHWMrisRJJpkdeh
         LcYbIX8N8yF685q2XhR8jqQhRQIxcMidD2DRJVZZuZbzXRDARu3R4klCsZWEAvuiGBuo
         H/nw==
X-Forwarded-Encrypted: i=1; AL+hErHE1aPpipSyqXSbSybpQb6ukftXP+b99zKfTDdVd/MDC/Q0jxp3zgOp35R0C6L4eIfe72N9FMNGGoTV6rE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLuu4lRujrU54RMuyBQtbSpTxxtYE4apbdL5y/BTcdv61/kQOA
	5QLz6VCIGQzL/C90KXGQ9AV1l1OdblJ2fWxlV5WREKUAS3KM9UteRQo=
X-Gm-Gg: AZFdTZdfPnOowM4hFmMdBvl4nrtWawUptoPCZsH1a0inTuCeYAIEUz0hgGVQWCzAFuH
	t7iBMmgj2kuZajARuTjxnzxRRjwgwuoLVWj8StOX2K3R7mj45/vnN7XbXG3HyCfwtQja0IAq59r
	RAwNzdUHvCEsFqCn1KorFucNV10hoyadKq61vMqNc8LeEwW/91tubm7p8KUW79V4prhOoR3YsIj
	CD2ubvCtW9Eo7xFuZK7dXhb3h32HR5VkZxrwkl4XoXKPV1xcRJQkwEDYXpb5TddkvMgyORTyYsw
	LteC4h1nlC8bPUWuMvccVtORf6RTkd9buJWsRi/f63Vq6xZcMSW5pAYmRuBno6Nk0sjR4hGTBNI
	EQf0XjRloztq78Tjtofj+KkHCDdEpRpG4p89XXedPhRTnDvNRzsDQqZQ618BedcS7dCjpijS59f
	N24EYT5I2m1dMyw5+mc4I+8IsvDr7Bii+NrdjJuex/h5bOPo4NYo19I1cJHo/qAI/xbVCSk0FTB
	6jh3FDWEr1LyLlwHHMpFWUl28m5wrDCfcboCGC1Brpe8v1xdm4o0/C3mxJunCWrFIZ316XNNIwC
	8h6q6VIM9lWfbeFm99GvudAa4B/0FU8mGpEbTbMfkEQMg12F4+YlX7ne6EeVDDmS//L9x6iwdLQ
	5DVnl9hi8V+8TRY+ROeSKUKqfag9HpMUdpA==
X-Received: by 2002:a17:902:fc46:b0:2ed:38c0:332d with SMTP id d9443c01a7336-2f7722fdd3dmr71183815ad.23.1798116886472;
        Thu, 24 Dec 2026 04:54:46 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a89b9eesm114210705ad.13.2026.12.24.04.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:54:45 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Darren Hart <dvhart@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	=?UTF-8?q?Andr=C3=A9=20Almeida?= <andrealmeid@igalia.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] futex: Don't warn when a killed exec() runs the exit cleanup again
Date: Thu, 24 Dec 2026 21:54:42 +0900
Message-ID: <20261224125442.1463550-1-malhyuk97@gmail.com>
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

exec_mmap() calls mm_exit_exec_release(), which sets the futex state to
FUTEX_STATE_DEAD, and only then takes exec_update_lock and the old mm's
mmap_lock with killable lock functions. If the task is killed while it
waits for one of them, exec() fails and exit_mm() calls
mm_exit_exec_release() a second time. futex_exit_required() now warns
about that:

  WARNING: kernel/futex/core.c:1563 at futex_exit_exec_release+0xab/0x920, CPU#3: exploit/95
  CPU: 3 UID: 1000 PID: 95 Comm: exploit Not tainted 7.4.0 #1 PREEMPT(lazy)

An unprivileged user can trigger this, which matters with panic_on_warn.

The state is fine. The first call has already done the cleanup and the
task can't return to user space, so skip the second cleanup silently.

My reproducer hits the warning on commit 19ccdec18fd3. With this patch
there was no warning in two runs with about 1200 killed exec() calls
each.

Found with an LLM-assisted audit of the 7.5 merge window changes.

Fixes: 7e7e9aa97c23 ("futex/pi: Don't attach to tasks without MM")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 kernel/futex/core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index adf512a..759cae7 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1558,10 +1558,13 @@ static bool futex_exit_required(struct task_struct *tsk)
 		return false;
 	case FUTEX_STATE_OK:
 		return !WARN_ON_ONCE(!tsk->mm);
-	case FUTEX_STATE_EXITING:
 	case FUTEX_STATE_DEAD:
-		WARN_ON_ONCE(1);
+		/*
+		 * exec_mmap() failed after the cleanup because the task was
+		 * killed. It does not return to user space, nothing to do.
+		 */
 		return false;
+	case FUTEX_STATE_EXITING:
 	default:
 		WARN_ON_ONCE(1);
 		return false;
-- 
2.43.0

