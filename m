Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371926;
	b=hI5aN2d0EMBjsFKssVfdr3Rk5QIsyg68yw/xbYeZiH15NgMesJhK+RHzRXEZH8dWvzSo
	 6dXHwE02HcDR1zlG0iUTBbR2FPtnegqllV82X4w3PZ1m2kXEC9aqHDYiBQovxwNhqCN/D
	 rN1Vr4H0COHIhZwPGrgZ5vwQ/29xvqZUBsrTduFVm8CWkv78ZxsoeVZmheqGXm9sj3eVc
	 j7OdRSCWE4XfqZgehPhFF6vMqDd5R4bfcVUy/Orh0WxSut4LoLAm60gf6DZbPk4YDerDn
	 v5SS+znfXJCDkIoL2pB/EzRHOyZUJxlimiQHk5OFVlSyXQrqKQbFOQ3QKAjRhSAFyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
	b=qhG3Hae0F68jk7sDaPHRfrKbDayqk7FNCTjSCJNLtFFSSHB0gyqcX60NZyRAueQIbT2K
	 f9mLmzrUNQZCKblH8VIlZ1WCvCWsbd3y/h4tTsEppWmjcBcpKCA7BEGfJrfL9M0+Ghysd
	 1Ei+CrCmyioAw2xk0ALiU38rz9c2sNabWEh3cuFMf0t8ty2/O6hJPxfglrg0PjdmTeERl
	 /baLpYAm9JXHoAtkH9GXdXC6YCI2R6EmJ5Zzc5SPLq7xx0yKRNwyF5t3HXPBtE+ZIPzmH
	 asoonLS9HivYTyLI5p/oRt8r8O34YOnOe1TOZP2Iy8Cp1SBmMDy7HCisMwDEJJ5URFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALMHJh0m;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8775B606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8775B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALMHJh0m
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b532103594so10408581fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371925; x=1797976725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
        b=ALMHJh0mbmn1OZq2B2MDh0217Sq8iIJ1FJhpJT1KYOUJX/E200HbrpROKAN1vbx7rG
         0Cws18WFwaDcjwwjzBAQtPpVAwJ1jAIoaMVBUYWtAIbwTQBkZ2rieEPTf2k9ndj2Vxvd
         cJjO1WyH/7bypYcHD45NW/tcUsB11qKqU9eJHpVjDj6NShHIkRao22gUpODeQHtdgSl2
         aEi5jvEx6a69UNIZX9CFTQdICsKQll3tCsWBdwYR083BKjEdvj1tvpRJX4+pGwiYqfyD
         x+t/D1WYNCTPhMc6/npu9dKvspqtXqxXRKwNsw7kvI+Gbrs9IaxiCcysetgkPhfsyO6+
         fkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371925; x=1797976725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
        b=ELPQVT1Lm80KZTDbR0Yyh1wI9JlP/u+T01ZTh42eTbd7N9Dt6V3VKAKXFZYcTupKnV
         hzJaY639mg/6OogK0hb0B7YN6mQQdVxSEOELkb0tsVWZWSffWkd+QaUvqn9Xk/G4UPFd
         X5ONsHbifShoIh/sMM4zDFBJwJA5MaeHpwTX5VAu6vH5XIVBMwzyuAxZUkwkwqhC5mHY
         GTV2lQoVGZcXr3HNUY3mEhcS/GtrInOLi/gHzO6nCf+jKtAIi5W/hftyfDudTrZtxyrt
         /qJeGzdOdZVJb3WXYhTuyoTlyN9RzlCltyWyMsUcFRjutkEgyUFEQ2XXxBv5CUxq4vZl
         tF5A==
X-Forwarded-Encrypted: i=1; AL+hErG0QzOHOHhSxy3euk8RpN8bUPx3w7WPFHXuUYwpwaHc5D1wfNyoZC5DZ0oehthbdLHuUaT6IfQKC7o7paA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPgCCjqjCANjJWRXAea3FpChE06+EwnEd7SGVs2ZpdvIJaPLaF
	HMS5LBd7JdF+F1QRH9kY+JGmjkYwuSqTWNsIjZ3lp+xP/4tzN0jhecg/
X-Gm-Gg: AZFdTZdYViWihKtXFbHvRK6GzDu9ZvRv4+bKSlgXdRwx7CB5DsVi6WzZXxL3AWkWLQQ
	sa0D2PbZ5yN3heqr1konxNvPXH3emFoXe83fMCuXUpsCz1S8fOi11+uODRowZngXUeYQTr8DlOx
	qkg0EJVSfKAtFUEToC5flDSsBSH80xWJXRtLpFIo6HWxnnu/+q8CsOlzT0MvMkxN1kOVWJzSnNp
	Uk6hyl6pqwIkdOokm0MBLtA3JD3HdrmD6qLRw1+oymuaHUWEwNpuocTHe5Y5dBg9ySo4Rogtifw
	lHm/1mXR1i1lvfT8iE4EkBZH/8xP2nDIrZLuOql4VV6PTgDEjVyhxpjkfS+FPKDns9tEZqjSXy6
	GsLjumLi9ud/po9qZK0EU4d6iDFxDA3tM0ctgZX0nNXKF/guCmXksqEC5w2uGrUigPXW7MZA9gI
	4Xv15tS31Ryd2mqyfgK6iSqlijCdAt4OLwQTgtLz3HAbEaYFuEZ0Y+pWMeBqgq3Be4+9+9Deqj+
	P/WtsRruyoD6JszhnNHlViAC2MKxwbFo/6hATCmdh1PMEpKItOA0IDNauYMoTkf8GzHAjp9uSqu
	AYgECvTJtEBPqthm8FnsCLWd2qvctRLQ8MtgDRyaJHYUNHe/xYTxu8WQsHCZS17AmFGQcglrJ+u
	sWMs9ke4/9GB4BlmZY8mtYsN+/8zutbs1Eq/Q9Mt5ZW4=
X-Received: by 2002:a05:651c:902:b0:3b0:318e:2c92 with SMTP id 38308e7fff4ca-3ba052869b9mr346371fa.3.1797371924369;
        Tue, 15 Dec 2026 13:58:44 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:44 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 1/3] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Tue, 15 Dec 2026 22:58:33 +0100
Message-ID: <20261215215837.43356-2-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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

Since commit 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic"),
uprobe_multi_link_filter() accepts an mm only if it's that of
link->task, the thread group leader. The leader can exit before the rest
of the process, for example when main() calls pthread_exit(), or when
another thread calls execve(). Its ->mm is NULL from then on, so the
filter rejects the target's mm too, and the target gets no new
breakpoints, whether on attach or in new mappings.

Compare with the mm of the first thread that still has one, as Oleg
suggested in [1].

[1] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/

Fixes: 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic")
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---

Notes:
    Oleg's sketch in [1] declares mm inside the loop, shadowing the
    parameter, so it compares t->mm with itself. Hence t_mm.

 kernel/trace/bpf_trace.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..a098307c63e1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3195,9 +3195,26 @@ static bool
 uprobe_multi_link_filter(struct uprobe_consumer *con, struct mm_struct *mm)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *t;
+	bool ret = false;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
-	return uprobe->link->task->mm == mm;
+
+	/*
+	 * link->task is the leader, which can exit before the rest of the
+	 * process does. Its ->mm is gone then, so take the first one left.
+	 */
+	rcu_read_lock();
+	for_each_thread(uprobe->link->task, t) {
+		struct mm_struct *t_mm = READ_ONCE(t->mm);
+
+		if (t_mm) {
+			ret = t_mm == mm;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return ret;
 }
 
 static int
-- 
2.50.1 (Apple Git-155)

