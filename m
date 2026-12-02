Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179169;
	b=z6FGONA+S8VUrpYOSPBtychYPgthlAlcXxqFvUMAY0PucDRivFxL/tdfgl1qubtGuf09
	 l7rwOlp+hz50sqTQHBBVj8/jbaQ3mqH7EVfkmHVw28t97IdDmXR8Pe+VIS9DZDGjqjigp
	 FUGOaXIYObFfo7JJACMfeiX/OF/TukVBnueCWEmD3Uk3oqhA0LdIFt7R70Gm6vL7Q2097
	 oGj9myYxS+VmA1eLHefSCx9ZQqDnh8T0cK5PU+XKP6xAIw9EZjB41r3uBrTPViatBvctc
	 FcIp4OWF6bpbJOYNyra3WVHvAqm2IJfeEgBp5pUwUmAoJLHdgEXXpiTZEQ8ll1lBa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
	b=flSiZXRCjHD1y+RyQkCl2K31UngjYV4eouJztFg0XrhjFws2pjuCSqhSP2JS3tWLcvpI
	 rj0l6BHyXbO7ucn0biNu6qhR4zVSNPSxvU3GGppcEdqQNfg9H0NuN6vD/je9DvT1f8N8A
	 VE3ZSCA2et0t97s1CiEOe0oRwWz0IBUgcLVAUxV6HbOeGTWGqQSZ2VwANgpHWsL6Vg9Hl
	 r32OVLx2d2PrpH5UgQvwOk+f2hsTp2o8aelC25OQKcYnuVlIqtLVUHvMMP5ZJAzv22tLO
	 j/CSyB/9yCl/gsFK2xdI6O0IRR+cebEPrzNw7qGr+wvhGAeJ+IcoB57AJvUQJmXAYiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/HBmDJJ";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05161606A6B5
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05161606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/HBmDJJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b467581b98so116115935e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179167; x=1796783967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
        b=v/HBmDJJz4qNYxLrVt/GUSkpkhBij7gvw/J5VFpxU3fExgWk8X9TPOoB93hHu6SdkU
         O5/kdSN3vJxxEW1pqRIJvSzYG15NkypuvM1fdGdNdwn2aiAsgEH3O0dlqon31PfPWz/V
         2WpdTEqdjqgwer5yqIUl7x4RbAL/cmeOpefeYXzBCf1UjHbhyH3uE4GK0fMxiZ5/ny60
         sY3mJTSF7wq0rKWayJmQueULEWGkeMCuVcjSobshHkvId0AkiIm6zPrayW4fFeEiAME/
         HJgzM7WZ+xEBTCOJgqSuvkAGL8gaExhTpN9+Kz5fm60gUA6abTvj5cJWAQR6y8CL0H6t
         UzYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179167; x=1796783967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
        b=oyefxthphpxP/KYpJCOMcUaWmRsvyNyeIEuKyV6Dw5GQbky+AE76n5jjpv8cCGqiT9
         +/vvhoIIQz8wbCjQh74b3tMpPVZsWwNKtaq/revzefIq2jQtTdQBC+uHNIcsjdPAkQfd
         MqjsiNCp+wpO6zH/Z2TXZIB46FzaaVjq0OPrTK5qcpYjAgpNCOCNwkxNgVxPaczwgdfE
         GCEfTNxiZnA5u8+hNpMur2TgUe8RBiVHAeNYCm/ZTRAWovEGItFy/kRF4tdXPYnohi/Z
         LVE90BwQW0sQdgAXLdORcFPtmGB2yYNJuASNRueOBGgJgpsd2l++/7y/xFIW0ZNiajN4
         KTeA==
X-Forwarded-Encrypted: i=1; AL+hErExXfxfV7LW4EMchzrOeKqTtVRaV6najkfTuqevepijjJZnj21XirI3e4VFilJMhVdLz7qvxQAYs1Y88jI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BCG7uzvma79Jeydg7FAcHqZnj+6xXdyUoc3XjJU3ZfaaJ+go3
	quSbg/r04IJna0azZZiM/CgJOAL6BZMBo3qKl+Ych17joW1ABQMr02eb
X-Gm-Gg: AZFdTZemHt6fZZZnhWhYou6T89Xuk8i45f9xpDcoJg9S91idfbM82fBm1F29TUZlbCA
	2A2DEJLZT75NDnz8sCMtEFD1XH4LWY1Ph/xYck4Bj2YWRqNTp6ocoeuFZ1pk8LzWcx3kXFH0iY3
	bPre6TlMbwvtwDR44M6gmIW4XriP5AAOiTH2QFJluag1b/nPJY1jZEpZS6kx69aSkQIQ1C3yWlo
	5JuWMah9EKU9B5RGBFdEZM/iVrc/reb5XZV0ilb2PBzuKDwudhjRaBD6+YLOiDVTWVQ3Or2idAn
	05FBaP2PL91hHu/A1nvbROrqCEROgL/ysa/ha1S18cSazWn8xMpQtDJOWaQYN/n8E2IVnMDiCzl
	lR8Ow3BIbYkb5+t2rTSgt74VqXml07Q3L0tHg89Z7nYilxj20Wkv8k7/5PY5vnhQlsYVnk11xxl
	J7SXBLAr0Slkpi2Z0Pz31dck1L7bHeGC+mOCX19swZvX3YqBDw1bFIHJTG+jk7I03VXvPM/FKvb
	iLzU8coJRqmeixfvPeZJ11wMupfFtHjGhfE76FN0UUPueEIwsM8WrBg36EEQja3auAA/PCqtF2A
	ruIGLYZ1tHCgwkXwCzkVPWi1sNqWRNT8T65qBc8noj5BCTL10XNNXAmKrqSaWHctz+85BSJ1dfq
	AvL1qlLGGZFYzDugukiyvIoBcxa2UccQtFK9GPEGaZh5cPcRmUn6uncMDJUd1qDt/W4njwCUohC
	7RB+v0GUWwLMydYOY12dtLSynQAjxPZkpPpBlTwjyTZGGHyr6js+CGNw==
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr141565975e9.30.1796179167138;
        Tue, 01 Dec 2026 18:39:27 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:39:26 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Amery Hung <ameryhung@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 2/2] mm: restrict can_spin_trylock() to preemptible context on PREEMPT_RT
Date: Wed,  2 Dec 2026 03:35:06 +0100
Message-Id: <20261202023506.35176-3-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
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

A BPF program on the sched_waking tracepoint runs in try_to_wake_up()
with p->pi_lock held and IRQs disabled. bpf_task_storage_get() with
BPF_LOCAL_STORAGE_GET_F_CREATE calls kmalloc_nolock() from there. On
PREEMPT_RT can_spin_trylock() rejects only hardirq and NMI context, so
the allocation goes on to trylock the per-CPU sheaves lock and
n->list_lock. Both are rtmutex-based on PREEMPT_RT:

 - rt_spin_trylock() takes the rtmutex wait_lock under p->pi_lock. A
   task that blocks on the same lock holds wait_lock and takes a
   pi_lock in try_to_take_rt_mutex(). Lockdep reports this circular
   dependency on the first event.

 - If a waiter queued up after the trylock succeeded, rt_spin_unlock()
   wakes it. That waiter can be p:

     try_to_wake_up(p)              raw_spin_lock_irqsave(&p->pi_lock)
       bpf_task_storage_get()
         kmalloc_nolock()
           get_from_partial_node()
             spin_unlock_irqrestore(&n->list_lock)
               rt_mutex_slowunlock()
                 try_to_wake_up(p)  raw_spin_lock_irqsave(&p->pi_lock)

   The CPU spins with IRQs disabled on a lock that it holds. The other
   CPUs then hang in TLB shootdowns that wait for it.

Commit 99a3e3a1cfc9 ("slab: fix kmalloc_nolock() context check for
PREEMPT_RT") made kmalloc_nolock() refuse non-preemptible context on
PREEMPT_RT. Commit 073d5f156292 ("slab: simplify kmalloc_nolock()")
relaxed this to hardirq and NMI again. The check is now in
can_spin_trylock().

The allocator cannot know which locks its caller holds. A held raw
spinlock implies !preemptible(), so allow preemptible context only. This
restores the earlier RT restriction for kmalloc_nolock() and extends it
to alloc_pages_nolock(), whose zone and per-CPU page locks are
rtmutex-based on PREEMPT_RT as well. free_pages_nolock() falls back to
its deferred list in those contexts.

BPF programs on PREEMPT_RT normally run preemptible with migration
disabled, and they keep allocating. Programs that run with preemption or
IRQs disabled, such as kprobe programs, programs on sched_waking or
programs holding a bpf_spin_lock, now get NULL, as hardirq and NMI
callers already do.

This patch depends on "bpf: Move arena allocations and frees outside
arena->spinlock" to avoid breaking BPF arena allocations and faults on
PREEMPT_RT; both patches must be applied in order, including in any
stable backport.

Fixes: 073d5f156292 ("slab: simplify kmalloc_nolock()")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
 mm/internal.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 96cb55d7816..aacd8ab962b 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1676,10 +1676,14 @@ static inline bool can_spin_trylock(void)
 	 * confuse PI logic, so return immediately if called from hard IRQ or
 	 * NMI.
 	 *
-	 * Note, irqs_disabled() case is ok. spin_trylock() can be called
-	 * from raw_spin_lock_irqsave region.
+	 * Task context with a raw spinlock held is not safe either. The
+	 * caller may hold a pi_lock, like a BPF program on a tracepoint in
+	 * try_to_wake_up(). rt_spin_trylock() takes the rtmutex wait_lock
+	 * and can take a pi_lock under it. rt_spin_unlock() wakes a waiter
+	 * if there is one, which takes a pi_lock again. The locks held by
+	 * the caller are not known here, so allow preemptible context only.
 	 */
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_nmi() || in_hardirq()))
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
 		return false;
 
 	/* On UP, spin_trylock() always succeeds even when it is locked */
-- 
2.39.5 (Apple Git-154)

