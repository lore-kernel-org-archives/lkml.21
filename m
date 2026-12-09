Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834323;
	b=gmEPuJLp60L90ieayfXsyFFCGtZBzcU68hpY8PYkpTUlMBGHiJl22JpZX8OWDTKzs5Qd
	 7Obsay5m84NWC55ZcXBnDqrMxpzIn54n8waurzksmpdD8cB8WXezJHI1LNSgA+EyILwFq
	 7Po/+KhLJJkI1b79FxdXj50Hw7eyMA/2PTqA4MIGWY3tPZRIqZufVQH2X6Lp/LgB59qCc
	 ncvjzx4amDA8GD8rQMp/spHnf5y18rvczq7gtcgQNUkykerXvTga8f6GH3bEFcYZmTXQe
	 1lSFjqIo2jGgjAnG3+RZbavbIy7HumBbVvqNj+jWwAosWrkLwnCgW9n2OZuzCBNk6Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
	b=BliqeGkFLV1kdMilW/ZQCIrKfO5L0KYJfzvMHbDfmVXW/95VZmCUi9bVyaNhghAA8MNA
	 7hn7HLdeIBMLKfKEuHJDTFGBrrqZYZz/xJ+VckSCC5K8WVmdSdPUAyemcN05wYphLSJaz
	 pz/gOFdP8GrSyjXaNlnxiuXds0eGBt3KHN3ot+LNVXsok1ccSODMhQ4PJNYNPhbZoS8ty
	 BiVSGuTEVP8+n9YbgoVakZDJBORI+4npUMdRf5dQr5f8ktURPC0Gk3IlYPOSp7CWJYR9d
	 nKVonXJhobzOsncLHjUo+xKZX9ucTnrRL+FGx4zBuJn4HMcHw2AGDyf5fD/73KDv6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuQEZG8g;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D91860A5BC0
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D91860A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuQEZG8g
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6e1fc036608so657805eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834321; x=1797439121; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=nuQEZG8gtXFQqwthMVUZ3dfnXmyUsyOlhLLLbjRlO9wBkpP4JG9QKe+nIG30zsozID
         9M7lK4Qd4dUfqTU4EFZqhvhyUdUn89kkxPWLdnnH5Qjlmuhv2yT1iuTuVAb8jmq3VW/0
         eUj592ZuuDNwe6wUmzrB9YchX/YKgXIiEzURYenfWxQt8eTqaiGtOkwzXubNsaYGnUjk
         +JoTXLlnJGipopPA5OCpPDlmRW6LevHpzo9z9qjHOXVyuR4Sfptx/1x1+WIxaPTG/XiS
         fwlpxsceRx4vlMDBXvYyM8HKR0OTTQOx5MflM3qVOJ2EsL5pgxZEEJ9mTA32Qt2vdooo
         gYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834321; x=1797439121;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=irLFs+moL7iL5SJGYtsbh3elKeSOq/CkQe6LEkzXe3q1p35x31Ri2dUAKamxIYBGBY
         dqdM0oLxGI3et6grA59LJ+VnezBhPwxJld+BWAKMWszimiJXyujUctOvWF+taeYx54rP
         hNKG5QG2MMhPzPAhr6R1EcBLUhZupXQjl45QFWUKKdGezR93rtLFDnK+BY1G/Vt5Mgfg
         Gnh/riaQmaJRe1tjvM9PfzvVFdizzicP2eztW0QPKrg72OL5kseJaPMBWCrGWewCdnu3
         +ddVZoKATMlB4rAtnYrEy07W32Pwn09wJlA0uFymzDJDIj0nTj37tHs5aVzMh5hSEYaX
         28uA==
X-Forwarded-Encrypted: i=1; AL+hErE0oeeeY0kgMtbHoq0dbQOGQmG1uhoBWXjoAR0RMpsrRs3tqnSNJCVgZop+wqhDpDrVthYvmBDQ3bcHt4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9erwffH9PC1k6bB4gUaJ8RJ6Cyml1dqRnkX8P8USrrmv86OkaH
	Y0QXr15anNpjG63GIae1+ZqCMHT3ey1/+4d/Ixyq2bjMniEqoYD4GNxtZ+6f/W7DfPhA1wWot2F
	F4XkYSNvhUr9elnwG5ZJzzA==
X-Received: from oohm7.prod.google.com ([2002:a4a:edc7:0:b0:717:b43a:e9c0])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a70b:10b0:71a:e091:7368 with SMTP id 006d021491bc7-71c29653750mr1636413eaf.3.1796834321403;
 Wed, 09 Dec 2026 08:38:41 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:25 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-6-jthoughton@google.com>
Subject: [PATCH v3 5/9] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

get_perf_callchain() only checks is_user_task(current) when the regs it
is given aren't user mode regs. That's fine for perf events: a task's
own events are torn down by perf_event_exit_task() before exit_mm(), and
samples from CPU-wide events go through perf_callchain(), which already
skips the user callchain if current isn't a user task with an mm.

However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
call get_perf_callchain() directly, passing task_pt_regs(current) when
called on the current task. Those are user mode regs for a user task even
after it has gone through exit_mm(), e.g. when the helper is called from
a program attached to exit_files() or to the dying task's final
sched_switch.

perf_callchain_user() then unwinds the user stack without an mm. That
access does not reliably fail: the user half of the address space
belongs to whatever mm happens to be lazily loaded, if any, so the
unwinder may read another task's memory. This affects e.g. arm64,
riscv, loongarch and csky, whose perf_callchain_user() doesn't check
current->mm itself.

Check is_user_task(current) regardless of the regs' mode.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/events/callchain.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..a451ca2a5573 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -245,11 +245,15 @@ get_perf_callchain(struct pt_regs *regs, bool kernel, bool user,
 	}
 
 	if (user && !crosstask) {
-		if (!user_mode(regs)) {
-			if (!is_user_task(current))
-				goto exit_put;
+		/*
+		 * Even if @regs are user mode regs, e.g. task_pt_regs(current)
+		 * passed in by bpf_get_task_stack(), current may already have
+		 * gone through exit_mm().
+		 */
+		if (!is_user_task(current))
+			goto exit_put;
+		if (!user_mode(regs))
 			regs = task_pt_regs(current);
-		}
 
 		if (defer_cookie) {
 			/*
-- 
2.56.1.987.g2ec0ab4260-goog

