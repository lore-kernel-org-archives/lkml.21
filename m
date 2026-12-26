Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296009;
	b=EDIahBjBj67zMyJUz1Bn5qJJ4IHVsTEm/eyKqrHaxLXI0ZmKoLAp5tnID7pj1PehH0hn
	 esMoSnMr4PXV4UfGjiojC+fHVPNKJxKk95WvIlW7PkfVOs/e+br2vlA9C73GRhRkRteED
	 pdHWzPmo3eIBSvv+/IIzG2l0iWysIMAg4lpMPBVIRwJI4yeaS6gZHJTDGq4KtoW2Z1W4C
	 rAPyIzwBfsF6pfDyTWmXjzy/NBMKgZlTWWC40O7SkQ2sV88iK2xl1kyhWYSQJlkerUF2i
	 nR7VHF3YHaYpzX8u/sRIIfGEOt+3nFpffclEyP91l1rDsRYRURJ5TPOyX3XDqPXBADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V3kynhZfE6R4un+6QD6FGA+bEkptGxpOGZ3RcDVyd88=;
	b=lAzQbjYYRPsz/TQgS3haiiIV1ctFtR4I7SRgAX3umOkFUIca6BeM6+OtfMUZ8H3AwfFp
	 /zB1CWyOTrNsoV8J3QkU5HmVbXucXrgbPatJgSuwYpV6o51qmBmCRB4rB64Eo8SQ/fNmD
	 +axVrTARC8DsdP3mZ7F9K6WEarsSQCSR+e5/t0R0EScFSvmz6oE+0kJPd/n6oMkP6Z1gW
	 0ljobwRhPJOoRU3th47xA1QPUIQsY6wz79Vxguc/DpCZhiVvr6Dgib89c4IF+EbRWWPBU
	 LxNTVjWUhZgI5uij9MPSPk9Q+VDnlJtwJvvM+DwxtrdICoNmKcAMfOV+0cLSOQ0Gpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS2qiWht;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1775B606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1775B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS2qiWht
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2575895f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296007; x=1798900807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V3kynhZfE6R4un+6QD6FGA+bEkptGxpOGZ3RcDVyd88=;
        b=uS2qiWhtiLOfVPBWgtRJTjLv6mjHrd2fT2AmlAM1rTYGxm8xDSgrfiLWzqqW7+xFm8
         8Iv9eQ7/PIPjasc78Nyiva+ojux9tvD+y1keP/yn5jw8iqBd51Me2u8eJVgrDZJHCOWY
         QMtIaafOKWvo0Gwvs6gLeR5iDG+rlGtkRQb/GIMIjV/WA9OVgNbmfiRBmawLShTuc5HE
         I3zY8BFJlr5pT6vO0G3nNYIBU/zIkflR7kvA5lQV8lNffT+omWIaUh/bddCRDvoblXUG
         uVV4sqBdZUkEZjLnIUBOPCj0zqDBU5DGLr4V546xrW/IKKIqkrarZcI2fQv9Vad0omw3
         k5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296007; x=1798900807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3kynhZfE6R4un+6QD6FGA+bEkptGxpOGZ3RcDVyd88=;
        b=vyQFX2Sy6D4ory3Gou7dJ3Y/xykE79HFar0z8MLZSha8Q7YCd/S1DiBwf5tCjEUb4U
         R1wyTGStPokZ+cstj01kfI1sr7PwhzN+9MUExK4B1Z7MTOsaRGFx7dONOWHrI17KBPVJ
         AEVG912FN8mcDksiik1eG2cqYhFp+aV8rMo/xvlMVUD7oASi4trL9/Vtu39vT95rOVwq
         96fUnHsIehC9gWA/8HNB4Xer2aNdf1/8hUb8vnpLmm2Gh8FUrokQiBQDoNerS+AqgmCQ
         CvkcC8q8cdOzHxjdR9F/M3DAJlRLtt4LKP/BKHINSynAe2fdduxhoL05mRarbTKiW1Jf
         oUzw==
X-Forwarded-Encrypted: i=1; AL+hErEERmW5lgg1KE0P3sLRDXDvKKbGbADHgEoCfgQRe0dGaEb8fX1xG2kp23Vt6JakbiiIrUEGmujkFIukEDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEc+MdJ6xjR466eEPnbwuzB6JqvUm1Mb47K8Lw6aOcibASK6Bp
	t9wDWptqJioXSvb4OxgYpW7ptuV9A7jOc9eBfRO50dKpA3HzVfRM+NWq
X-Gm-Gg: AZFdTZfcv68IkfUk0DZ1V8+U7f8VSuKg6eU63PP6iGXxX1Lgd5UdivoifnaesTwsLKb
	waU8s1bLNoLpHbSdkU0dtFyAChBbLkjIEa5EHtAI3mczP0A8eRp8ln8rL3s4vOfcO93ucn1/k/V
	IeJa4Ii1zKMf2junmpaJuaBwusjxHcDuifoXDZJAhRloKXwB31ypLw+oShXQbszEPyauPxWoqac
	l/y6IvfSeUcw/+85M8hWRn1PhKb1mUFT5N7jHVhkiJTGyckQ8IrEmX+TbmE3fEP1uxNhfZp/MRq
	mdi1jZv+HuNZO9B3vclz+ZIt2FEw4zDmo0sD+DwI7+mQLSBWBYANmbaceXAU3NFiIjLg+0y806n
	iEiZEqUg5G9Bp6NFd6D+KXdpN+Q7pRYNK1cI20pO4Pc9SYyPJmvtHZCk9l02aj73/7uUWVLJqwC
	vmpiG3oAUpk8UvjqEJo8l1Qz/t0xQkk9eYaheGNuzeLGE3qTnk2Yd2Ija2egKu8HuLvJxaWPDkt
	cNaAzTnD/ozBniGGzJIYHEneJEpdd28G4M2zhaDnZpkYw4iBplbb5XQ3qU9lT3ooFIlRg16Qy+a
	ByECvMI/x2eUPeVHqFVHar5NlQ5PeulwdCARyb+lb9mCK6iFafwzMZMzbkA04zMFfRc=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr220487525e9.18.1798296007400;
        Sat, 26 Dec 2026 06:40:07 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm425132125e9.1.2026.12.26.06.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:40:06 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+96134c41d697333989c7@syzkaller.appspotmail.com
Subject: [PATCH] ring-buffer: Reset per-CPU counters in ring_buffer_subbuf_order_set()
Date: Sat, 26 Dec 2026 17:40:04 +0300
Message-ID: <20261226144004.580-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Changing the sub-buffer order via ring_buffer_subbuf_order_set() allocates
fresh sub-buffers and resets reader_page, head_page, tail_page, and
commit_page, discarding all previously recorded pages. However, it leaves
per-CPU statistics such as overrun, last_overrun, lost_events, and
entries untouched.

When overruns occurred before resizing the sub-buffer order, a subsequent
TRACE_MMAP_IOCTL_GET_READER call computes missed_events = overwrite -
last_overrun using the stale overrun count on an empty commit page,
triggering:

  Reader on commit with 38 missed events
  WARNING: kernel/trace/ring_buffer.c:8116 at ring_buffer_map_get_reader+0x1fb/0x230

Extract rb_reset_cpu_stats() from rb_reset_cpu() and call it from
ring_buffer_subbuf_order_set() under cpu_buffer->lock so all per-CPU
event and overrun counters stay consistent with the newly allocated
sub-buffers.

Reproduced on linux-next in KVM/QEMU with the syzbot C reproducer, and
verified that the warning no longer triggers after applying this change.

Fixes: 8e7b58c27b3c ("ring-buffer: Just update the subbuffers when changing their allocation order")
Reported-by: syzbot+96134c41d697333989c7@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=96134c41d697333989c7
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
 kernel/trace/ring_buffer.c | 52 +++++++++++++++++++++-----------------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 65dddfac5..375c91bb6 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6673,6 +6673,33 @@ static void rb_update_meta_page(struct ring_buffer_per_cpu *cpu_buffer)
 	flush_kernel_vmap_range(cpu_buffer->meta_page, PAGE_SIZE);
 }
 
+static void rb_reset_cpu_stats(struct ring_buffer_per_cpu *cpu_buffer)
+{
+	local_set(&cpu_buffer->entries_bytes, 0);
+	local_set(&cpu_buffer->overrun, 0);
+	local_set(&cpu_buffer->commit_overrun, 0);
+	local_set(&cpu_buffer->dropped_events, 0);
+	local_set(&cpu_buffer->entries, 0);
+	local_set(&cpu_buffer->committing, 0);
+	local_set(&cpu_buffer->commits, 0);
+	local_set(&cpu_buffer->pages_touched, 0);
+	local_set(&cpu_buffer->pages_lost, 0);
+	local_set(&cpu_buffer->pages_read, 0);
+	cpu_buffer->last_pages_touch = 0;
+	cpu_buffer->shortest_full = 0;
+	cpu_buffer->read = 0;
+	cpu_buffer->read_bytes = 0;
+
+	rb_time_set(&cpu_buffer->write_stamp, 0);
+	rb_time_set(&cpu_buffer->before_stamp, 0);
+
+	memset(cpu_buffer->event_stamp, 0, sizeof(cpu_buffer->event_stamp));
+
+	cpu_buffer->lost_events = 0;
+	cpu_buffer->last_overrun = 0;
+	cpu_buffer->pages_removed = 0;
+}
+
 static void
 rb_reset_cpu(struct ring_buffer_per_cpu *cpu_buffer)
 {
@@ -6711,31 +6738,9 @@ rb_reset_cpu(struct ring_buffer_per_cpu *cpu_buffer)
 	INIT_LIST_HEAD(&cpu_buffer->new_pages);
 	rb_clear_buffer_page(cpu_buffer->reader_page);
 
-	local_set(&cpu_buffer->entries_bytes, 0);
-	local_set(&cpu_buffer->overrun, 0);
-	local_set(&cpu_buffer->commit_overrun, 0);
-	local_set(&cpu_buffer->dropped_events, 0);
-	local_set(&cpu_buffer->entries, 0);
-	local_set(&cpu_buffer->committing, 0);
-	local_set(&cpu_buffer->commits, 0);
-	local_set(&cpu_buffer->pages_touched, 0);
-	local_set(&cpu_buffer->pages_lost, 0);
-	local_set(&cpu_buffer->pages_read, 0);
-	cpu_buffer->last_pages_touch = 0;
-	cpu_buffer->shortest_full = 0;
-	cpu_buffer->read = 0;
-	cpu_buffer->read_bytes = 0;
-
-	rb_time_set(&cpu_buffer->write_stamp, 0);
-	rb_time_set(&cpu_buffer->before_stamp, 0);
-
-	memset(cpu_buffer->event_stamp, 0, sizeof(cpu_buffer->event_stamp));
-
-	cpu_buffer->lost_events = 0;
-	cpu_buffer->last_overrun = 0;
+	rb_reset_cpu_stats(cpu_buffer);
 
 	rb_head_page_activate(cpu_buffer);
-	cpu_buffer->pages_removed = 0;
 
 	rb_update_meta_page(cpu_buffer);
 	if (cpu_buffer->ring_meta) {
@@ -7586,6 +7591,7 @@ int ring_buffer_subbuf_order_set(struct trace_buffer *buffer, int order)
 		arch_spin_lock(&cpu_buffer->lock);
 		old_free_data_page = cpu_buffer->free_page;
 		cpu_buffer->free_page.data = NULL;
+		rb_reset_cpu_stats(cpu_buffer);
 		arch_spin_unlock(&cpu_buffer->lock);
 
 		rb_head_page_activate(cpu_buffer);
-- 
2.53.0.windows.1

