Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849160;
	b=emu0ptdMy3y1gU/snJygPZWD7IsdfTHSvXQLNekJofwzPoVPfd9drG6N/h27Uum6xHaN
	 gcBjqa1diwZzcXWexV3Tpap0YcpL3kgt0CGx7KM0ts+LFPB+Syej3eeaOo8JJW2f4HTOz
	 eNRzJ48Q12kjwH/8Bg7IQ1aNwwb2Rt1x3ZpqMhwZu3vrnhXyYQGcvuexyQldfieW+/RzX
	 skm1vfCSs0CQ6efXF8Q0U1Cs3eg6LkmFGPWi8AVEZf5sYr5NYdJsNJWH3BV5+08PNfvRA
	 FHavML1Unq8z3tVh3/id5m5kB5ARoqxridVpFY6kLnYFWa8XnuWskcJgnrfuaTr2joQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=77m6oNM+lFBixgO5ouGTKOjlH4mT5pmrOdlA3i0XLu4=;
	b=zzHSQ13vwIZiTmo3g2Y1uLF+Ga+6n5goKJlGc/hj0tac0XY2fw5wSLGuBEaRy+uwOheg
	 nrhlH8UJO7wDKfy0ywlb6JVmuntcu7qfU4H9gkeMZHgF1HidV/UKNUzZSN21WbJZcx1se
	 9QsIY2NvoEezfegw9Kg9B24l6EoOgjTHYdxomuaZg8pXzv0jcwN2ITp+t4kFxNKNlbJyN
	 v8AWOze6tmXwwhoozrKKxjJaqnu7SUZCNW1cnzrks9rnjn2ihUoR4LVyK46eAKry+KZnC
	 qysMZDGCxnhYieHYQY9T4gmA9lfpbEyLmLUkNUccXlmqLoWSF2bVzv0m9YqN7BshwOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAvTTs9+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891B2606A68A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891B2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAvTTs9+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso12620465e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849158; x=1797453958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77m6oNM+lFBixgO5ouGTKOjlH4mT5pmrOdlA3i0XLu4=;
        b=jAvTTs9+AtsfEWh0KnMgX5J5+cd2icoIiwxVxfKFwMRqUoTLmUJ5sev+ex1L1CAUgO
         /aVMGxjMGswMvCbUESrACa5xUK3ob9QHiaMrYoceMLAD0H0WSNtthRAG4a/y4Nvv6qFw
         pOhEbTcejDFLecF5nVPcHnmGnBqVd8EHkl+Cdoq92PfuZoW29hUNYnW8XxE2mFXX/ABd
         +bAl4znWD1FebfnKlqG7cdSWDN8Yyzd3mlQFuvLBqwJbflrqfUngKUIxfeCsktn1qDa4
         21P/1b2IXn/PJRm9mqEjILFE7KFdpKwvFJvE5bkhaYeMfXOhULzQc/M7XMY8vLz0TC+c
         PuLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849158; x=1797453958;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77m6oNM+lFBixgO5ouGTKOjlH4mT5pmrOdlA3i0XLu4=;
        b=mnS1bPY27BvOTSqI3h6VO/RnG+Xd3gcezGz7/K0ILMQiBqgiU+XGTnM9dBggKZLLdl
         hUm0AbZlFUUr0ZIWFfFIiL+bNic8PPexZHdOlyTZS/vGeif2e3u6ZfKc87K74BhlG7Qu
         I4byHV1tl2m7ZWCGcBGkoEDa0kEx2M8BPJ3+/09Jbt4bGFHwY0ym927OAddjkOvq/no2
         SvwgfiEs8y6wMmDiNwnmPq0TlbTzPwPBRn/6bKY5sBQU+/AbkFl5RU2IeKwDs8n9cqLk
         TZpDpQqOMQrN2k5ZnRu5RQBbOMc/WsDf8P0pu+z1/WXq3p6zBDBPuHWp9FzaDWDoOTIf
         55zw==
X-Forwarded-Encrypted: i=1; AL+hErGE31umaQlwn5H7ekUjTnbn2vCYL3EHmnDHX76ab/ZSH7B5E+AVAOZ+oXCibUR7iLjfpdAFIlnl5V+bqVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z95tGwRT+58Rk3Z6mOluKHHdARg57xnPY4Uxv7dxRzzzI8sg7pn
	/7qMU9jkiRuOSc90O4qx0wSlsBeumHwadRvFBQFxG1JO5yaGfeX7Yceg
X-Gm-Gg: AZFdTZcc473/ulMGbbYTRBVgImXVHDy/7H/pL5TCJqYqLGPe8A/F54Viyk70u1vgoYf
	Gp27dSDQ0gtmmIBNOYdD3V++fzXLhJPQ9ya/g41BnLAQ+F8fefnNyiDWJCI42Y5PHHOXW0mgjn0
	zNaisfRf8sVRz1RWw/V/yoJb/r7ye/Gc242JSXogeFJBqX0fSJbL/1lReURsbW+hznGBOo++2pt
	tV/s69vf/NtKfdhszh44F5yI9J5+9OaYb1H9rAAzAfPQ1S1Mfl5p/i7XcZ3k6Y4ToWXZEQuUGMC
	nNbulD5VEbWTcTzLTy3D8jbfQPxAhlgLq3bHtwLoYHAYPoQ9ZvaPY+hlHkzI83VEulzy+dDLktK
	dHGjppuGsU/GY9hzyp+Ez2j+QT0u+lIZPH3LpwwFMaStHLya7Ds+17jY1g7wBHo1nqLpblkom5l
	68WdwDwuKCXRoB20r2hnj8sNDiFj0FOfY4L5sRVuXzgYNNKbxqR1jhDtGj0bEy4CV9sZgbukoc3
	Iqjw+LCX2Y5L23refDM3M0cLHfew446bZwq/j8aTzxxJA4b4BEF4MG+Oilf3NbdgnG+oapifep7
	Hf9tRmU+xR8KjLkFKCMs9Z6V8AwbVOKeyzxpnw2dCbSwdGhXsDtpS/0a+g==
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr76880065e9.14.1796849157685;
        Wed, 09 Dec 2026 12:45:57 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9042:bb82:1baa:def2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ad3975asm3156855e9.3.2026.12.09.12.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:45:56 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Jason Xing <kerneljasonxing@gmail.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] relay: set buf->cpu before relay_open_buf() can fail
Date: Wed,  9 Dec 2026 21:45:46 +0100
Message-ID: <20261209.relay-buf-cpu-v1@kernel-lab>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relay_open_buf() only sets buf->cpu once the buffer file has been
created. If creating the file fails, the error path calls
relay_destroy_buf(), which clears chan->buf[buf->cpu] - with buf->cpu
still 0 from the zeroed allocation. When this happens for CPU 1 or later
during relay_open(), it wipes the pointer to the CPU 0 buffer that was
already set up. The free_bufs loop in relay_open() then skips CPU 0, so
that buffer and its file are leaked.

For blktrace this leaves debugfs block/<disk>/trace0 behind after a
failed BLKTRACESETUP, and every later setup on that disk fails with -EIO
because "trace0" already exists, until reboot.

The same error path is reached from relay_prepare_cpu() when a CPU comes
online. There it clears the CPU 0 slot of a channel that is in use, and
the next relay_reserve() on CPU 0 dereferences NULL. With blktrace set up
while CPU 1 was offline, a failed allocation while onlining CPU 1 followed
by BLKTRACESTART crashes in relay_blktrace_event():

  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:relay_blktrace_event+0x153/0xc50
  Call Trace:
   trace_note
   blk_trace_startstop
   blk_trace_ioctl

Set buf->cpu right after the buffer is allocated, so the error path only
clears the slot of the CPU being set up, which is still empty.

Tested in QEMU (2 CPUs, KASAN) with fail-nth fault injection, stepping
through every allocation: on BLKTRACESETUP, before the change a failed
kasprintf() for the "trace1" file name leaves trace0 behind and the next
setup returns -EIO; on onlining CPU 1 with a channel open, the kernel
crashes as above. After the change no file is left behind, and all
failed CPU onlines, including those failing inside relay_open_buf(),
followed by tracing on CPU 0 complete without a crash.

Triage, the reproducers, the patch and this changelog were done with an
AI coding assistant (Claude Opus 5.5). I reviewed the change and re-ran
the tests above.

Fixes: 23c887522e91 ("[PATCH] Relay: add CPU hotplug support")
Signed-off-by: Björn Bärtschi <linuxsatellite@gmail.com>
---
Found while testing error paths of blktrace setup [1]. Both
reproducers (fail-nth based, the second one needs CPU hotplug) are small
C programs; they follow in a reply to this mail.

[1] https://lore.kernel.org/all/20261203194013.1458370-1-linuxsatellite@gmail.com/

 kernel/relay.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/relay.c b/kernel/relay.c
index 62b059ff2759..c8b6b8a9403a 100644
--- a/kernel/relay.c
+++ b/kernel/relay.c
@@ -388,6 +388,7 @@ static struct rchan_buf *relay_open_buf(struct rchan *chan, unsigned int cpu)
 	buf = relay_create_buf(chan);
 	if (!buf)
 		return NULL;
+	buf->cpu = cpu;
 
 	if (chan->has_base_filename) {
 		dentry = relay_create_buf_file(chan, buf, cpu);
@@ -403,7 +404,6 @@ static struct rchan_buf *relay_open_buf(struct rchan *chan, unsigned int cpu)
 			goto free_buf;
 	}
 
- 	buf->cpu = cpu;
  	__relay_reset(buf, 1);
 
  	if(chan->is_global) {
-- 
2.43.0

