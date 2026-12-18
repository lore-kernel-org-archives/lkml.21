Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574057;
	b=lhv3OjCwDPvw6BgrzlhcxF2lrNJ6F9umdAYYwvMBNgyrQ2zeGEgjueU/I/iOCzLC6FjD
	 8cSwAQJGi0r7Ddy0dLHQ7GkbracQV2pm57dy7LfZAXRHMyAvQVutrsDQy6QybkK0Qit4M
	 nqF1w9eFhBXtChv4tmOJcO0GgbhUI9h4ufdZ3G5k4LJtZBe7wBC+2m6fuC52vFpdV8vNe
	 HlsvAvP/rN3oT0NYqJbY5bd9ps0shcXC97O1btajDAplZzDYNI96NyKTcW2/B+gDO9Oni
	 90m88E5vlEzMXB4A/PpDnyIN1QF0JK7rL2MBEyU2Wrl5trye6LoUdBYDpXjwkeYaNVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
	b=QmR2+dmCxjcoiCLVjzHNJjqyxG7DAYcbhcJ/cbT7eodqPJCwx5VGW/LF2Ox/BgfxygBL
	 SnLwv4UBtktD/pFHf97qAhagmQR9HLEOwlsc3G5XqFF0x/Ys+1FBKUFmWpDReAFRrXJwq
	 O1daShACb3rBR1hgOkAPGtw8H7y71i02pfQwp24/KgBUsF/ZP5ztds06i/6AVcRGpLXBe
	 F6bdiZgn2M4k0/juy/4P9QwnGueocLlJcxBk/6XiIKMDDZmfnXV6e4npTng3amgFcBwCx
	 9/XGy4UaHdaUn+WkxC1rvOf03xG5d4Ti4fL2UmAtH52HRtqvFcfYbvOZRraYzMLiCvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afRd7nIY;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ABC606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14ABC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afRd7nIY
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso732220a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574055; x=1798178855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
        b=afRd7nIYY1XqTc5aSlpwqMsO4IeSgY3JIIWpGeTB+eOVLhSgnvWBN3AIt3szus35RL
         M6yxNJpOfbx3E6AeHHas5fw9ylbyLV7NEYK/E2bJqDe65ZDYWyfx5L9hi3URp0/KzqRi
         X6BaLhgRsPa6bUIRdnCzDVotv62LB/4eEdPp43MKcZygDgX7Uo13u0cx8HFuwkrba8He
         NcKzsFu0gz489LkQJ6dZKOUfNl/Bf6tMq5g9H6fv6U8JrvDp730x0JIzT5E660GgJH6i
         99cXu8zDqQdrrjrrozMpbc8Fj2DFzDFMVWo7fXelcph+Nrhh7hW1wXJSKzdw+FPZrKOI
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574055; x=1798178855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
        b=bZBtw2Yg2dRongBo87xytRwRGBlo9nTF4VnPN574xSxF+QPdrdQCk15MdMpWiMgjpO
         HkOMyXPzuOQhxrFL+2h5gaFLUoMqCGkiRR+vvjBS9kaxqBnQgthphugw57T7BEi9fNT1
         aEkh1D6VVjpGi93VENEYKzjjeBBdKziTNiQBd43M1XgrlMy+HMHP1bRW1IykrrGWB8N/
         oIbEImhefqmfw5PTWW0lCwD64z51GaxOs7B2I/jUilHqHjvTv6FnINusxs+gIXbsDQx0
         x4F0Qg0hNt4gbKD7c2FDJioHY2A7X2irgZu5McpG9lbuA4KWO24DLQ56iy6q4K2AdPyv
         kZSA==
X-Forwarded-Encrypted: i=1; AL+hErFPFxXIF0m2mWOY6n42NzMK2CY/M46L5M7JbwXtwKczFtrt0uaX8ApUA1Rr2TRtxL3WVyBr/qcJZOpjGWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP2mXgt2ZFWqRXqJG8NQoVqwx+TD1r+jYNv4Im4x/nJ0z2KV5z
	q56u6GO6rmFKVhe5nJOb9EEBwwwGZiFSvfKUYiQRJC3LjhVlSXgetGftMuRk8Lqo4W3e
X-Gm-Gg: AZFdTZePf/n/C+VqKaizEqlQ1esqOowK2b0xPOYwi2TJrQxG51syRGkgrXBIY4U6ANG
	m3hsnXHSru405zQHKwagLcLS7FM255XRu5ENLrf/pVvV5eWM8BkHt0bxwQTQ3wg6lM95oH+Q6jy
	9WOPtMVHsby5+t82Fbap0cAKvimafNxYX73epCD6Tva1URArAruivNIQ6Zq41B48HgdUitWnmTf
	hadoHaFMC6H5yvQjfQAUYmLDmdhEVIwUMn2xFuZFbXGgGKVu6KkwBdHXw7l/EUYkehSHHKcO5si
	cE27i0C1u+6cdG+lnGPoVkfkabpPliCWnsuoZcS7rDveIpZTkHVQtno0EtyML1SDYUSix+AjQ4G
	zIMc1Mj5SjPusVZq3hc5fjLz0RlylHzXciSWSk9Ed3xmAC4xyxj16Gi3S9Cv4wkoIbnjcgkfUNM
	Ucbe7J8MBaEIli1dZEyFZSmbrTGaEC5ZDYYHyHMtRjgmnMJJ5DKhnkwoHhwIGY6EH9YoE+bA6yM
	wW58UOzNVrUJKeD8mH/7+vEXESQdfwTWAcBIFChxg1G/+qu6fQsBtJRLISoUJkJuWglYaK1RyzO
	2jLZb/RApj0faF2i8AaYOgwkVxtT8vC7OVND9vaJiWQnV4W8rMYouMhuW8o9UTD7CdvOvW5By72
	F
X-Received: by 2002:a17:90b:540c:b0:3b5:8d10:28b2 with SMTP id 98e67ed59e1d1-3b9702a2156mr2862064a91.44.1797574055199;
        Thu, 17 Dec 2026 22:07:35 -0800 (PST)
Received: from Jinwoo-Park.tailf4dc5a.ts.net ([220.73.47.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm19977795a91.2.2026.12.17.22.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:07:34 -0800 (PST)
From: Jinwoo Park <jinwoopark2202@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinwoo Park <jinwoopark2202@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing/syscalls: Zero the padding of perf syscall event records
Date: Fri, 18 Dec 2026 15:05:58 +0900
Message-Id: <20261218060558.1948-1-jinwoopark2202@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216033348.1971-1-jinwoopark2202@gmail.com>
References: <20261216033348.1971-1-jinwoopark2202@gmail.com>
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

perf_syscall_enter() and perf_syscall_exit() build their record in the
per-CPU buffer returned by perf_trace_buf_alloc(). That buffer is shared
by the perf handlers of all tracepoints and is not cleared between uses:
perf_trace_buf_alloc() only zeroes the trailing u64.

On 64-bit, struct syscall_trace_enter and struct syscall_trace_exit have
a 4 byte hole between 'nr' and the first 8 byte member. Neither handler
writes it, so the record keeps whatever an earlier tracepoint record left
at that offset, for example the upper half of a kernel pointer.

Syscall events are TRACE_EVENT_FL_CAP_ANY, which lets an unprivileged,
task bound event use PERF_SAMPLE_RAW on them, and the raw record is
copied to the ring buffer as is. The stale bytes therefore reach user
space.

Clear the fixed part of the record before filling it in.

The problem was found with the help of an AI coding assistant (Claude)
during a review of the perf tracepoint code and confirmed with a
reproducer. The assistant also drafted this patch and changelog, which I
reviewed and tested.

Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
Cc: stable@vger.kernel.org
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Jinwoo Park <jinwoopark2202@gmail.com>
---
Changes in v2:
- Drop the obsolete Assisted-by tag and describe the tool use in the
  changelog instead (Masami).
- Add Masami's Reviewed-by.
- No code change.

v1: https://lore.kernel.org/r/20261216033348.1971-1-jinwoopark2202@gmail.com

Notes (not part of the commit message):

Tested on x86-64 with a mainline build from 2026-12-09 (7.4.0-rc6, KASAN):
without the patch a PERF_SAMPLE_RAW sample of syscalls:sys_exit_munmap
taken by an ordinary user (perf_event_paranoid=2) carries non-zero bytes
at offset 12..15 of the record; with the patch they stay zero. The build
is warning-free. kernel/trace/trace_syscalls.c is unchanged up to
741be8d29b7e (2026-12-14). The same behaviour is seen on v6.12.121
(e.g. 0xffff8d67 and 0xffffe01d there), where the fix was not built.

A reproducer exists. It is not posted here; I will send it to the
maintainers separately.

An alternative would be to clear the whole record in
perf_trace_buf_alloc(). I kept the change local to the two events whose
raw data an unprivileged user can read.

 kernel/trace/trace_syscalls.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d92..f1adcde8235bc8 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1485,6 +1485,13 @@ static void perf_syscall_enter(void *ignore, struct pt_regs *regs, long id)
 	if (!rec)
 		return;
 
+	/*
+	 * The per-CPU buffer is shared with every other perf tracepoint
+	 * handler and is not cleared between uses. Clear the fixed part of
+	 * the record so that the padding between ->nr and ->args does not
+	 * hand stale data from an unrelated event to user space.
+	 */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	memcpy(&rec->args, args, sizeof(unsigned long) * sys_data->nb_args);
 
@@ -1608,6 +1615,8 @@ static void perf_syscall_exit(void *ignore, struct pt_regs *regs, long ret)
 	if (!rec)
 		return;
 
+	/* See perf_syscall_enter(): do not leak the padding after ->nr */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	rec->ret = syscall_get_return_value(current, regs);
 
