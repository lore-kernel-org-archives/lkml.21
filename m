Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312579;
	b=LQy8L6INQ6OefVXFOJbqt5AFKUoKUGmF2lK9mvTGmIjFqjLcdPPuGl6tEJvMpPv9OlDS
	 dKVnW2u6wGATUMpr9UEP3w8pMQ6x/BDWLdV0YTtOax/JZldqueSNEBsuDQdSnb+dNvihr
	 uc5NUA9rZ/zus48d/WUsPszrw+/1cQSW95wB5j9afHtW3LHz49JnjuaA2FCUVLrWhN8KL
	 0lrnXob8aKi+0ljd7J9wyfmdXyGKyGltA+4BNcHbGETRfzAJng8M7okPk9nOVZHzgTPQy
	 hnj8rkz8mKETuZLuOSYg2Aj+9qblfNyPTHe3PZyQlAUwSQTYoFzjyAdcv+uLfuKEpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1ZzDdz7x0HfjtfT5UQV2v58VfzErFnLrFdpamVgb6Z8=;
	b=u9ujVw74+2Jb59/FphzGda2ZrRaAyrRNaLklTtOPpptFTm5sCXts1Ee4m7Xsohf4eFRR
	 9qRNxZ1iyv/PFxTYQAyBYzJtd/VTg93EI1b/mmkrP3LQ1dBRBbyDyS369U6HMljwYr8JO
	 2UO3LrQE/eG+ZTopROG7cawsIGl5gafUonwnfxjDYyAmuPrp2KNTucXElgetoChu+Uary
	 9mwP8pEsQBcC9OO4Dum8JmhDwRPaaj+pdebasv+R61heH0zR2RplCjyj85JIBqctK3FGc
	 xgXQyzdJp7/wl0sTCH2osuqWOb9ZGdWQ/KmPegZU5PjZBD+RBcRKolTJog4/kfPaQIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTXBgSQH;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D8C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTXBgSQH
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0213202fdso75358475ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312578; x=1796917378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ZzDdz7x0HfjtfT5UQV2v58VfzErFnLrFdpamVgb6Z8=;
        b=kTXBgSQHII0DLdZsxdO6Ubnf7u9uKwUF7bJukGpM2feFNWOcchj+XO+sqPjw7hmvJp
         xmQa2vMAXdjHzSRP3ZPnAAmui8pc8I0Lgvza4jwyRXJbypLhQ506peMzyJ858wzAkE00
         yel3dJoYgnqqAGK5kQARZkQreJbMOYmL0yDtBv522DqQ/NOvjqiSDVN7agq/uEcQyz+O
         aXd8tf0wSFUUaqWccF1q9Jx+oqsoY+JZlJFnIomG0RtAwftFxfdvhFLD2+fWhbO392k9
         FRNVFrMzgLbeoH/EttCr1d8TGDAY61D/rp3DEKQpiivDIDPji1HFs2DTmzLt/UxWpGYM
         fnkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312578; x=1796917378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZzDdz7x0HfjtfT5UQV2v58VfzErFnLrFdpamVgb6Z8=;
        b=Z62MZ30fJ3BaWPmfNITzpNxfJw71MHIlwbU60ND4tXbSdeu951f81GIcqBJht83UIV
         gCiRbSptHdn5ggzjFb+3nELZ+v/YGt6ZFUAvAltacb1589nb6/3LhIDSopJmUV7ZRLPx
         sh6YW1dFbdUhAjruvro/IMQS0Lqd27f0bq/adc+1XhRKZAJ1KtlvJ3TH4rfVgnbY/uLa
         kme+2NeDLvq0/DNpVOhKO63GskunydlLoX2b0QwbLwmW+dgIzd4/Swwc3qQavvPBP72E
         cb0PSwjd3NU1ouynw9NRnFkNt6witF/2KjPUA/QIrYumrE0JnAHmtnUpnESEccsC2jVL
         rU8w==
X-Gm-Message-State: APuU4Z9zvkRg660qVdhVHobxFoaG5yuuePh20/BcTANDOB3yMYUiqWrY
	OMFdzX5mtL7WA2Zu/i+QKmzXUbLisAjrjkkIG/EzLiCvxX14T4Flj66voROd9ClXcETkqQ==
X-Gm-Gg: AZFdTZf+T5KYzQhPEMbUsFfTuJzQjnLFu88czNho7xrRFgLcOFawWwvsYycXyV5SUk9
	c5RyHCgeOSHFhQQKeAixyjvSKJduZ6dAP4Zl5X7Qy0ffQGqCoDlrAjqB/yuDWxpH7EtgwD/C7x5
	VZEjo9/SMlKWp83p9FF3cqWQ1AO6NO6Cfa1YE0onPulvblFpOopIHtZ/DX8r65syWW2JE37rAOs
	xwMAGKewr/19TKxXpm/W+m53v004jROjJAMaEDgrykUSeCHmculJfyp72nc/4FTDKSwC6ZpIbJh
	fLQdIUvSchs5szeCkAoDu/8imfnkVyPJLSGmzyNrykuApG77DcbgT+NLj+dwXbD4sDlVOaIW/88
	rH057al1YSn/jSAe5fI+FbE/K5o5q2N+s+elN4ATckTZAt0ldA+onux21wrM13sJiOLvCnhjPpB
	vTi4FKIFLC/m8hl1CtsvTZGAyfzw848Kvgsv9i5FN6VBd8favc/oN72bzwXjzmHSx1TU8O4Ccy+
	eHBuZRzdY/HtAvwVYThh7qJlagqK9LSoTMrTAhPrblnLbp+ct5Wg3e2WvO2mlh+8tq59VaHfBUk
	tCsX5aMxL5O4PLsnOP43AD3Aj1NWeqtPoCQL1Dm8DmlJccj42nj+qdilFxtLeej9+Za9+9SFyQr
	DlUhgm/Lj
X-Received: by 2002:a17:902:dacc:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f03ef5a25amr470669695ad.5.1796312577950;
        Thu, 03 Dec 2026 07:42:57 -0800 (PST)
Received: from thinkpad.tail59a646.ts.net ([112.199.224.229])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm218344885ad.65.2026.12.03.07.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:42:57 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] timers/itimer: Preserve nonzero remaining time for CPU timers
Date: Thu,  3 Dec 2026 23:42:51 +0800
Message-ID: <20261203154252.2554644-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

getitimer() and setitimer() return the remaining time of ITIMER_VIRTUAL
and ITIMER_PROF in a struct timeval, which only stores whole
microseconds. get_cpu_itimer() and set_cpu_itimer() compute the
remaining time in nanoseconds. When less than one microsecond is left,
the conversion truncates it to zero, and an armed timer reads as
disarmed.

The remaining time is not always a whole number of microseconds,
because the CPU time samples are not always whole ticks. Steal time in
a guest, IRQ time accounting and VIRT_CPU_ACCOUNTING_GEN all account
parts of a tick.

Commit 043c11572276 ("timers/itimer: Preserve nonzero remaining time for
active timers") fixed the same truncation for ITIMER_REAL. Do the same
for the CPU timers: return less than one microsecond as one
microsecond.

A periodic timer is always armed, so its it_value should never read as
zero. Test: a KVM guest booted with nohz_full=1-7, one task per CPU
with a 2ms periodic timer, calling getitimer() in a loop for 60 seconds.

  ITIMER_PROF, CPU 1     zero reads: 99422 before, 0 after
  ITIMER_PROF, CPU 3     zero reads: 46114 before, 0 after
  ITIMER_VIRTUAL, CPU 5  zero reads: 111991 before, 0 after

setitimer() returns the same zero as the old value. Same setup, 300
seconds, 7 CPUs, calling setitimer() whenever getitimer() reads 1us or
less:

  zero old values: 19 of 198 calls before, 0 of 189 calls after

Fixes: 858cf3a8c599 ("timers/itimer: Convert internal cputime_t units to nsec")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---

Notes:
    About the Fixes tag: before 858cf3a8c599 the conversion was done by
    cputime_to_timeval(), which also truncated on configurations with fine
    grained cputime (s390, powerpc native accounting,
    VIRT_CPU_ACCOUNTING_GEN). With jiffies based cputime the remaining time
    was always whole ticks. 858cf3a8c599 moved all configurations to
    nanoseconds, so steal and IRQ time made the problem reachable
    everywhere. I picked that commit, but an older one may fit better.
    
    Tested on next-20261202 with a debug config. The posix_timers selftest
    passes before and after.
    
    I used Claude Code to find the issue, write the patch and run the
    tests. I reviewed the patch.

 kernel/time/itimer.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/time/itimer.c b/kernel/time/itimer.c
index 38ffbc514bc0..0207f83dceea 100644
--- a/kernel/time/itimer.c
+++ b/kernel/time/itimer.c
@@ -60,11 +60,13 @@ static void get_cpu_itimer(struct task_struct *tsk, unsigned int clock_id,
 		thread_group_sample_cputime(tsk, samples);
 		t = samples[clock_id];
 
-		if (val <= t)
+		if (val <= t) {
 			/* about to fire */
 			val = TICK_NSEC;
-		else
-			val -= t;
+		} else {
+			/* Less than 1us would read as 0 (disarmed) in a timeval */
+			val = max_t(u64, val - t, NSEC_PER_USEC);
+		}
 	}
 
 	spin_unlock_irq(&tsk->sighand->siglock);
@@ -202,6 +204,9 @@ static void set_cpu_itimer(struct task_struct *tsk, unsigned int clock_id,
 		if (nval > 0)
 			nval += TICK_NSEC;
 		set_process_cpu_timer(tsk, clock_id, &nval, &oval);
+		/* Less than 1us would read as 0 (disarmed) in a timeval */
+		if (oval)
+			oval = max_t(u64, oval, NSEC_PER_USEC);
 	}
 	it->expires = nval;
 	it->incr = ninterval;

base-commit: b4c794ff2b232e081d8ad3f0575eba2c49442949
-- 
2.53.0

