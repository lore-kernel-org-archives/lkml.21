Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972801;
	b=NtY/zvCdSmNlYWiXMItAl9kKRGIoZT1D4sW/W/Gv9A0KEGLG0t6Nd2L2fCWaP3eJwOHZ
	 N92MOmg9Y2QQf0p6tvVMoniYDaFxbxGwkxBF6a5xLXAgpRzYVLo29ctk2GKLgMCe+HCLO
	 YsQOL4Ca+yzJCn9aQzxwtt53fj4ZVCpRSkFevS1aDW4CEcH7OtDZl8FgwfkXicmrjFNpB
	 EX3b+78wDkvrNrD2vIp9hA6nApEXLPl9ixgEGzsSC8bzZGQNpAeIoKY1rYR7uRtwAqh2i
	 rqoOaok9v66Q49VQZe+q7G2yAh1AU4iiDffuDf2QsTtF2CHy52X+R9xU8mSV4Rfa/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLmd2AX2HT7Sfw+EMjRXedyH0TE3zB1ytx4HhawJEiY=;
	b=FldSsBooxGYThjKrHbln0QL1pux4vYnn8wPnRuaaWUvyVKmPhXI5H+WiAul3w4h6VXQI
	 s9SO7yJX9SruRgc/nt1FxmT5nGskfqNOdEW5RfxjqKyDEXbeJQ/3pCHdx0bQKi2GHlh71
	 Fgwq26ltrBiJDjESE5qEtdXRgSylepSdRaplSyjbIeNkQIM6eYP/A8CBwN56ECULi5vUZ
	 AFXR22FPhmipu+9rc71AwkNlC9JoAekAC05wuMJEOGn++8KkcKIKfpm57dcn8H/OEIg9h
	 gh36yh+o8RBStCyLBy+Ji81isugFj6x3fk7YmO7zE6fj+fg1S6s1oI1FaHJDLyXx84Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OMZqUydB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FF360A261F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FF360A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OMZqUydB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1265931eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972800; x=1798577600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLmd2AX2HT7Sfw+EMjRXedyH0TE3zB1ytx4HhawJEiY=;
        b=OMZqUydBXtVKyD0RrResamAh38VuIzXfsHXnxvsEpwxiUhcUHxTC13y3Jnad/8K0Az
         SLMq5MyvfwJIMs+GeYsRZUoOKUXS4UJIMnYSXocsIislvx3gZq8If3RKsEqv0PnQkb01
         QSCTdgbuHq/SaFYUaIUNHHP0umRNo4hrInzj0f1w9reD3mCEKcwv7TjZVdzKfWssmDXy
         drU6RzOKu0kdRd/6iI5fGIIGsz1cxWL7YqqXdcrY7VPvQjoItdnXgbpa/O2qDhStMwUP
         9/+CKtuB/kxiRiP3pCit8CbLlqnsdqqCHQ8foG2RTbG4BYiil0Ryn9ryM+rttD8abapl
         QlCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972800; x=1798577600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLmd2AX2HT7Sfw+EMjRXedyH0TE3zB1ytx4HhawJEiY=;
        b=SfQKTxhWvf3juxIc05u/wOB2jzng0gV+Q6Plon5hKlZhZbaW+DxdWmOC9XkyzWj95P
         56SqpGiyRkHxkNIz/DRFZ1yl0kmCUCCqRL5kKK62gpXbBFNSlWsjdCSRLHZckJCbH2ZL
         Xz8r22NMKuRpXs9SCvAMtIjlhkcUfAN+mztVCcp6uBYZuGJ8XB0xkwAYrhFTUlHqfEoZ
         54DaD0JIOJWHInHrGFmss5Sxd5zPy/5W4iDwkD7FEhcAp54IY/ZDpmc1PHayeqFgjl5o
         J7bK0rmB8fwR1cCJiI6fUI4AavvUVz+p3TeziZXKzJ4+GMTvDj9hpACesL30ngQuFX0g
         fQ0w==
X-Forwarded-Encrypted: i=1; AL+hErFnOpKsSEXzodqNIh58PQEdoKEwOnaLzBTLpkKliI40ClYviw+/Hji4zhk4yIPo3hjGByMqx1poKz8128k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGinDgHXE4mOgZDG+6iso2TsBGr9nn/56Z53zS+FXq2icQHlFH6
	icpPIdQkPLQEzbXlu0VI4gcjXx80nU+pgeRhULs4CvCEzyOIw0Up9UyTb5zmymLau7E=
X-Gm-Gg: AZFdTZdtfrKsCmBPKKlPjpAkQSSuNnXp4yLqT0+yFjyoyBhB9Fl+/ohJMW/iI8U/miE
	1yTFq/z2xI2KiyqXyzT6iHMpO6Qb0oEP59RVnt0VSQN0XPzyYptGFZpOwz8ikI0z714i8sBCre4
	YTf+ey0Hsaj+FImHNEXfMpy01ShC15QcoiM0DujHXdH7YdhN9QuaWI+WlVVOJriOCOYio+rSE2j
	Pmc/u0uAIMCuJ9g7FfwU0mklTvQn58prH8I2FT3sqjcN2oWDxtoVdh5RdWM2sr3LmrSjRpgBW1O
	F4849BmbxXb6tv6MIqsC+RCz65GhRAyXPsvmYRE4xCfdmhytYKFEgvk5RjIL/eldYjtsZEKpLkB
	N6UjOeCZQ9waJjcCqqZNA79urw/mPKHrl8XD0yyxNYPGe8Hx1xpTw5X/ul4D1Ca+Lo5qU5H2yEn
	rK7c2bzZFXPqGkSp/SA7RbOgA1lfQN84DQVmuPSqmGSpNDfn/UFXx1DFF8T/0byp9V7WJVimZkx
	4/zwTu+H/40VF7Oe+3e946dTjFrCF/m6pPhqia4sRerC00M2ote8FNUjPsvvXlWHZEyToTUU87I
	ST2uY/rQBgoiwnynRALuUaMwNsE/V2okdXNE6XCpMplL6YfL/DGbBrVPn+60CqztLwGe69AZBjV
	GfrlE7aoDQTVEA4wGum6tblKO9x3ZLI0/ogdAC5KSJ+1wp3BknvOuABs4P42QYx6Pnw+FFAne+2
	w3xuUG6WlRqQL7rTCf5NzWtTS6erHxZf/qtZsG5zzu
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr4955647eec.4.1797972799876;
        Tue, 22 Dec 2026 12:53:19 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 07/13] ptrace: take ->wait_lock to attach and detach
Date: Tue, 22 Dec 2026 13:44:48 -0700
Message-ID: <20261222205311.269442-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

Attaching puts the tracee on the list of tracees and changes how its
parent sees it, detaching undoes that and may mark a zombie dead. Take
->wait_lock of the tracer and of the parent for both.

ptrace_detach() also stores ->exit_code, which relies on a waiter being
kept out. That's ->wait_lock from here on.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/ptrace.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/ptrace.c b/kernel/ptrace.c
index 8024d80f82e3..9755f34f9924 100644
--- a/kernel/ptrace.c
+++ b/kernel/ptrace.c
@@ -471,14 +471,19 @@ static int ptrace_attach(struct task_struct *task, long request,
 		}
 
 		scoped_guard (write_lock_irq, &tasklist_lock) {
+			struct wait_locks wl = { };
+
 			if (unlikely(task->exit_state))
 				return -EPERM;
 			if (task->ptrace)
 				return -EPERM;
 
+			wait_lock_sig(&wl, current->signal);
+			wait_lock_sig(&wl, task->real_parent->signal);
 			task->ptrace = flags;
 			ptrace_link(task, current);
 			ptrace_set_stopped(task, seize);
+			wait_unlock(&wl);
 		}
 	}
 
@@ -515,8 +520,12 @@ static int ptrace_traceme(void)
 		 * pretend ->real_parent untraces us right after return.
 		 */
 		if (!ret && !(current->real_parent->flags & PF_EXITING)) {
+			struct wait_locks wl = { };
+
+			wait_lock_task(&wl, current);
 			current->ptrace = PT_PTRACED;
 			ptrace_link(current, current->real_parent);
+			wait_unlock(&wl);
 		}
 	}
 	write_unlock_irq(&tasklist_lock);
@@ -580,6 +589,8 @@ static bool __ptrace_detach(struct task_struct *tracer, struct task_struct *p)
 
 static int ptrace_detach(struct task_struct *child, unsigned int data)
 {
+	struct wait_locks wl = { };
+
 	if (!valid_signal(data))
 		return -EIO;
 
@@ -593,11 +604,13 @@ static int ptrace_detach(struct task_struct *child, unsigned int data)
 	 */
 	WARN_ON(!child->ptrace || child->exit_state);
 	/*
-	 * tasklist_lock avoids the race with wait_task_stopped(), see
+	 * ->wait_lock avoids the race with wait_task_stopped(), see
 	 * the comment in ptrace_resume().
 	 */
+	wait_lock_task(&wl, child);
 	child->exit_code = data;
 	__ptrace_detach(current, child);
+	wait_unlock(&wl);
 	write_unlock_irq(&tasklist_lock);
 
 	proc_ptrace_connector(child, PTRACE_DETACH);
@@ -614,11 +627,15 @@ void exit_ptrace(struct task_struct *tracer, struct list_head *dead)
 	struct task_struct *p, *n;
 
 	list_for_each_entry_safe(p, n, &tracer->ptraced, ptrace_entry) {
+		struct wait_locks wl = { };
+
 		if (unlikely(p->ptrace & PT_EXITKILL))
 			send_sig_info(SIGKILL, SEND_SIG_PRIV, p);
 
+		wait_lock_task(&wl, p);
 		if (__ptrace_detach(tracer, p))
 			list_add(&p->ptrace_entry, dead);
+		wait_unlock(&wl);
 	}
 }
 
-- 
2.55.0

