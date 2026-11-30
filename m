Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052222;
	b=UPojCiHevO7Q1fOCi85DxMMzH09NJpbWmUw+s1ad2cxL1BYbhtxXZin9wiZ9uGSA44vz
	 L5N2UlPdEpv6gIOTSRVvlSeUR4eh29AV+2Cz6Qx36arzqTHQ4LCiPuWHsBg5XK6Y0lAna
	 gwLfF6BCH/IlmXWGHeTLlbK5r7Jo4z4tuN2qw/rDgYYv3iYwsvONatNSNU/jHaZJPHUul
	 oAejBKmchwRor63kaLrqkGpjk5shZUULnn4bgAC+kAIxnnr/icEO83gacHFH+1tX3EQ34
	 7vqpjYOlcsRNpH4bJNAQp2mXPmtUhMW7xunUMfqYBqAYlScdA96UAsy1mEn0MI9oREA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JuUzZKn8upy+WN77AsxdxFc8cLGuFmkqiui8mYzAzBk=;
	b=sCqXGtnflnm34m5E47jvgdk/8APDWM0JnHxI1J3BydpnyXmc+bAY4HHnQ4NLMvZpBaFO
	 mb7gqKqTqE7EGbB4bmsdqOi8VPXHG2A0l1mST3vf4eQpQdY+1ecZDtdi3yRV3Z5OkNWkd
	 DPNt1I5/R/9BhhNLwjwAcFUcGVuaPS2uD0UdWO24FtICBeQJkvjUtjqRD0P4KJXu8MuVS
	 9D0YRggt+w3gVETYkgKTctEdsplqFf0g0ygOejCGVzpbLQZci9HeeDVFaAybkXKbW2Ijq
	 PaoVWZ3LIabv6C9dNqfkGlfuCrsLEVnxj9DiNf2LFbGbYICuqHCrm/km94ZpAGU9FWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BRSUC/Yk";
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C062606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C062606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BRSUC/Yk
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e011829easo6423712f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052220; x=1796657020; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JuUzZKn8upy+WN77AsxdxFc8cLGuFmkqiui8mYzAzBk=;
        b=BRSUC/YkzpBgXOl6jrxAkgfBMO2oahig0wX1SJOIOvW75e2vtZ5Aoa3pifct9Fceyx
         WRvGvWIwWRlJq9zMjHo3pEcyvDo/nKzDN7CZeDQmwR0Uz13+bZHt1Ojn6qnS48qn7D7C
         vGhjC3sL9tttc1BvWqOvIuzk3TJK3gqYs8GgReouoyb+/mSjlqFgnAP05Jwo1BxnN1GS
         VTaCIeNqjrrtbrp6qv8/gEdFoBEroNlPTpU4e0zaUC2gULn8cNcFNCGggY2VUhznmiIv
         R6l2QHyWh2fJGnn0PW4F/OmzGEyvFFWPsM7Wg+H9phFrch1yoKGAdik3XICdxIC8KRpl
         HwAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052220; x=1796657020;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuUzZKn8upy+WN77AsxdxFc8cLGuFmkqiui8mYzAzBk=;
        b=2YudScVVFxkLb2RAMfSRyGviLLFqj28YI7vGyL68kMC120PXFTeEtJcChSnoFRO4e/
         wXGbDtDY52eZVjnnA/AbDOldpdBxXxNmCNGsu3ClkM6aF65G7Zp5foGhUb9Z7VX6t63c
         EbhejC4FppNC+00/eN81bxYvJM2YXHNBT/NNjWqRunHlpeFxd4yXg3xVDaKrXi8Z6f2i
         D4SYXIHPFa+02HLz9MUu6kwcDgZHrpQk9zkOL4s3UiiV8iN1NKWmqSJTuzUt0rp2a7OT
         F6sWWrpmrlb69b5CrFGhxyr9FzqfELZ/7IC4NgM5UQIIEH9nb7sfNXRFhpZhwObHClL/
         rung==
X-Forwarded-Encrypted: i=1; AL+hErGFGZtpRrjpFredQZdn02rfN0uc55gBEkxagRSabdrT44xNKVHDAjYtIXlWtzT0N+sNuFKs3tXCdcUhcLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k1x46x8tHcpmCZmzpq1AuNUZnni8GOCAk59bUBi50IOKhX4uw
	rBKJuNg08Oj+Ex1eK4qQ5LWK8qz3Q4/osy6qPq4nGJkQnVg4CVNqEl/aawwjHvZUvRdaO4A00u/
	CrcgdfM/lQWkcF/5W3bScaw==
X-Received: from wmbz25.prod.google.com ([2002:a05:600c:c099:b0:4a1:e676:5ad4])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr686136025e9.5.1796052219860;
 Mon, 30 Nov 2026 07:23:39 -0800 (PST)
Date: Mon, 30 Nov 2026 15:23:34 +0000
In-Reply-To: <20261130152335.2304881-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130152335.2304881-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130152335.2304881-2-vdonnefort@google.com>
Subject: [PATCH v1 1/2] ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Calling rb_wakeups with the reader lock held but interrupts enabled can
lead to a deadlock: the irq_work might run on the same CPU, but will
block when acquiring that very same reader spinlock.

First, rb_wakeups does not even need to be called under the reader lock.
Move the function outside of the reader lock scope.

Second, the reader lock must be acquired with IRQs disabled anyway. Use
the irqsave variant of the spinlock.

Fixes: 2e67fabd8b77 ("ring-buffer: Introduce ring-buffer remotes")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260602171146.2238998-1-vdonnefort%40google.com # patch 8
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/ring_buffer.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a5a0adc934fa..9a268361762a 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6928,14 +6928,19 @@ int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 	struct ring_buffer_per_cpu *cpu_buffer;
 
 	if (cpu != RING_BUFFER_ALL_CPUS) {
+		bool wakeup;
+
 		if (!cpumask_test_cpu(cpu, buffer->cpumask))
 			return -EINVAL;
 
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
-		rb_read_remote_meta_page(cpu_buffer);
-		if (rb_num_of_entries(cpu_buffer))
+		scoped_guard(raw_spinlock_irqsave, &cpu_buffer->reader_lock) {
+			rb_read_remote_meta_page(cpu_buffer);
+			wakeup = rb_num_of_entries(cpu_buffer);
+		}
+
+		if (wakeup)
 			rb_wakeups(buffer, cpu_buffer);
 
 		return 0;
@@ -6950,7 +6955,7 @@ int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 	for_each_buffer_cpu(buffer, cpu) {
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
+		guard(raw_spinlock_irqsave)(&cpu_buffer->reader_lock);
 		rb_read_remote_meta_page(cpu_buffer);
 	}
 
-- 
2.56.1.839.g22a8290db9-goog

