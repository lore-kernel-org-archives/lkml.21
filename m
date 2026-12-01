Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131536;
	b=zrl/GL3t2qyPdsQnGm42hCrNvSQftRvhX1gIrnHzffPfPygp+Hptv1a0BA8iB86NOIxo
	 BJvn1PKJpj5Fbre1Lg3Z6otKGy1X4v0Okdqpvl2O9pAylUMgADTwpGKqi2kXrWvpAxHZ5
	 asYqQ01sp+va317umn4dBXD34SrcRTmV6RT8fUbw7/gq5H2w/Aq5as1hv0p0Y+YNsMtTk
	 Z31j0Q4wlmccMoBnjFHOb20MiBKzV1nhWOs9ZRNHEQ0GeFAToHZhsb/NpBt7XVGKZhzUm
	 DripEDfilKZby/CF5Roy7ly2Ifh/4hQLMPY1SSIbYngRnxxDJBi+AdpxJJS7bSYWdvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pPgUz+jzQxQg+zxD7X9JR/eY2TVydeg6nACzBSuRQ8=;
	b=xJo8WHFioZgCIn6F10DT7D6vVK/2gCbgYh0XvFn1G1CRp02yuBjpfdafOZQcuVfM8ZJN
	 +A+6owkcExufKUUG4KJAxBfp2OsD5SzwTsUGEvQo2cmnpXrMPo3SfZ4BII0Qqua4N2FlG
	 MJc5ZlRMl2h/W4fpbDjb7hx3RN3DHjmiQ2gpPDsVYUgev1iCVyAcaMtF6fk1KP2nlFN20
	 pGqXT7hbCMpHl1dad5xEfCXCMPBnnH+voHLF2D1pTA0nC+9jQhH++g2hkyuUHEpgox2IG
	 PvUH+/aw2ws0tEtFJnrOo07h3d7ZedQpmk0/l7gt0ewHTkblc03H+HiMxSoNQ8/o+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsAdAulD;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BE9606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsAdAulD
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so69522165e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131534; x=1796736334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pPgUz+jzQxQg+zxD7X9JR/eY2TVydeg6nACzBSuRQ8=;
        b=fsAdAulDPC5PmfuwmSgAiGontiMox9mqQWBAfCMLuxxHZdFZckPOLZ7ej5m0lYyvy3
         /XXPONvIVX0iDk4FqGCo9bypPGQHOKr55Zuvo2g90g/Jg+5GQmt8DYcHnkMNRHOaAPb4
         V+5E2ySMUG3iTE6RAqyLQED21JHXA8AIta+t1ABT8O22w9t73OFDxmt2U2SDC1MBYNi/
         UOCIO7pgVfjWrCzWIPXJQTT0NPc+k0PhSJKvUDaU1V4ZjK4d8wmV8YxZMHyGid63IHBM
         /2SaNNvhbEcxUGEND2A7vcCgIZwutv+Ydj6Xf2qHdBwJU6j9Vfr4Asczcx7l4RD7X/IH
         VKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131534; x=1796736334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pPgUz+jzQxQg+zxD7X9JR/eY2TVydeg6nACzBSuRQ8=;
        b=HJOFbFI56vQeWILbfPxc4Fq3f2tgEblmqsW8toVjUi7SfNp6TbFtuFjPYUai3v6Uri
         xDIBhkziisHRPhbHQYcw+XPniiiSYo6MJWUc8QFsi2aT4ZKd9EswJkC7mDXQJZrngHcG
         C7BhcTx9uaIH88HDkSJx6Q2LKzNQ+CMLM4JXHDfTJN7yHoe61eqUK2Nag8QaBdfLfp8Y
         uF4yoZGEDGcJ2knuDL9kbWWY+RVS5qW3KEkx9f9mJaVwWJB7mZANn2GDplfdIZR8SN/S
         2X4RKykdPl2HyFMrLJkbnq5F2fl1sQIiBSSZsF6TwTB6gxs3jKxWe2F0wvDGCQx1rTWe
         Uzww==
X-Forwarded-Encrypted: i=1; AL+hErHFEBFvFwYF1yp+tgr0W3SqjdIAKrbi4rVyWpe5DbnpJrlKKT9720cowv3exjJu2nMEyDuNMm+A4ZVJZ2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ziciAlQ7TYT1izhyrMCFx88WyvO3lWXkPm8L9Q32Px9CXF+P2
	jCQUYqpxcpuh0vtm2WhJ9lpxU8nwzYtM8u9f56PRc+deaowwH/Xt6kxr1vwMzw==
X-Gm-Gg: AZFdTZeyjMCv5Uaz/uNpYgkXC1B/aQ4LoB8hCVySClhKqCvDiRiT5z/GVPf/gkMkyB+
	BPMJin5SAvh/5nejT5eEzot7TbiZ1ogKF+IDDamo2zZWly0xFO6Ci+9+IyB7fbeqBn6NkJy+iTV
	M3P1XoD+M0RKSpan6eNQh/j/G2S4BG4JUH8FdgfMp/2BHZUwoUQ0Ac6kO9AIlnoDbU5lKqzN4JB
	mwLxXGu2NiQydrUZpGMDmFGLSpqnqLK7Io54nk0nGdUOPXqTpqHhycNljZVHSNE7h4SB6zk9LVw
	BEHmqNN38Y0S9soKqWYoeNQ36miclpkhKbsi+3iiFPM/oT8J0/T9b/q3gerxfP01zQMf2WDpAzL
	ciaD30eeVHHETrnmq641RKXFnwG/nZ30LkMJrVYjDS89+wQZOPFkyHTnYagBoW+F27QYYjflF2x
	4WIWvVD0LqpeIqzUYC05uUlfCNoioFiAIsfkvbWzy9sYcko9UA97vKBZiPmHsRWxGJ/cYvcB5ey
	fEAbUQu/jRbp9d3HMXnY0z8LpJ6xZuP+tjovJp5pIwCFuKxwxZl41R5VEjp0/n+67FhE8AOL9r3
	FUeqsp5GYnfOhzMO9FH8aLyExWr0k9Zfj+4RSOo1O+t8HdUGlKPf3tmf3Z+aMH5MD5BZc/NrCz8
	n
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr725024245e9.27.1796131534060;
        Tue, 01 Dec 2026 05:25:34 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1174270125e9.11.2026.12.01.05.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:25:33 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT
Date: Tue,  1 Dec 2026 14:25:29 +0100
Message-ID: <20261201132530.6995-1-parri.andrea@gmail.com>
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

On PREEMPT_RT, irq_work_sync() relies on synchronize_rcu() for
!IRQ_WORK_HARD_IRQ items, because irq_work_single() still touches @work
after clearing IRQ_WORK_BUSY.  run_irq_workd() holds the RCU read lock
for that, but irq_work_run_cpu(), which runs a dead CPU's lazy items in
preemptible task context, does not.  If it is preempted right after
clearing IRQ_WORK_BUSY, irq_work_sync() can return and the caller can
free @work while irq_work_single() still uses it.

Hold the RCU read lock in irq_work_run_cpu(), as run_irq_workd() does.

The fix, the changelog and the test were written with the help of an
LLM.

Fixes: 40dcc9bdbef3 ("irq_work: Flush lazy work CPU down on PREEMPT_RT")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260911143815.997254-1-bigeasy@linutronix.de?part=2
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Changes in v2:
- Shorten the changelog (Sebastian).

v1: https://lore.kernel.org/all/20261130093411.5582-1-parri.andrea@gmail.com/

 kernel/irq_work.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcbdcd50c..121f604569d17 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -271,6 +271,7 @@ void irq_work_run_cpu(unsigned int cpu)
 	if (!IS_ENABLED(CONFIG_PREEMPT_RT))
 		return;
 
+	guard(rcu)();
 	irq_work_run_list(per_cpu_ptr(&lazy_list, cpu));
 }
 
-- 
2.53.0

