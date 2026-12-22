Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972796;
	b=Rf88tfqw0WepjyEnM36uRir1CvnQqi3onXdR6/TvfBP44sclcjKvv9fBfKLpIPTAkcZA
	 nZpcvtYpwB2fJuy9s2skLl95wTWlTQd4p2kn+ePFA8McuPw9eFezhgya1puSJBeEdi+gF
	 tY5K9BUEkdbRbUIP39NkmLMAcJYc04qRs9GvT32SElaY3gIKu7eKdy/aTpgFMwM6ROGb8
	 2dxZdjVbLBvO5N52Os5kZXA4iH1fkdo5mGVopKKcpxNWVt7SZ00piSfGvdZZI/A9a9OJz
	 E4FLWXnuYrSQwTW8Np99DvukrO/PfsufKvoi4iqseHOfgBUPEfnO3EMDaQA3KxP1Upw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1R88t9pSqAnYqobASjwndGKXidUxXguCRXvb1d42JiM=;
	b=PqDzsdEcIqOQBveGPqWTS4522YzaWF6tc2jgfolcR0WbV7EA+9z7UpY5h4XJFvywDTm8
	 DAUEsJM5WScTOobetUTd/eU+pJyMb9k+CG1uUARHmBaPh1SEoaHNPgPyzXNfC+ZFC7zJA
	 XQVQK7AfTwNdnFMCX0al0pSjEtq3pwRzI0uvsTCNNemJHwSNcY4gtZTUnhCL6yb6UEuq+
	 SojrbtAvgeOqfbiO17LB/y3+SfGzd0AKkr3cvW2etQyq5WGeOe5XNjWbjeNVUv6NXh+VE
	 xQKBo8Dc9+yyGFmClIvuoPkLGIoTiNoG653VIliwSMDfOFVpJKhJZqpBruxOYzMgHRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CDRarYVv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95653606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95653606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CDRarYVv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so2845376eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972795; x=1798577595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R88t9pSqAnYqobASjwndGKXidUxXguCRXvb1d42JiM=;
        b=CDRarYVveMauC2W3cA0HPE7CcWzyuoovQepKWjZGtZ4ap0/JBKyrrH9jwnaDj5jiVy
         4dSUhsopL8yCFjBvFO0jeJNYYWrR5tL/mBFkT+RIFkTRVc8EitCRoL5wkos5nFwf6Kzs
         7I0/Y24jDOpFbOnu5h1PTBLzypDg/2BofHwaf3eSVH/ZycwnE6uGesf27rKFPIhSE22l
         Looib5L492MqdqkLWkwZzJaZcIy8tOuSX54JAvuKg7imQ1tximOoVe4aai60e+2hixpE
         BCEx+yfXh3os6dhvJQgtkibli+MQChS23zAEjfiAAQHjR6uhbkKSfv4tIGEX5GKyvhAV
         us8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972795; x=1798577595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1R88t9pSqAnYqobASjwndGKXidUxXguCRXvb1d42JiM=;
        b=azA3sF0rhnLZqyltyCbsp0vmfPYAKiM7VRlCMNGQeTdEhG3aH8Pp25bjiHV6JaQl07
         HLmXgCzlC1fbQhaR0rc4I7/u0ZmdbD/ZP2VtYG99ogZiTpWk92nbUZAyyqfLLcjKljbq
         2yfURDwyUyA3ZAzc3pxr+/moks1jpfOp7wJXRlQ4Xwx0FTl+2l7oX1dJhSdGIUc3yojj
         KHdNPUi+C/wi0wGuUtI24Tf/DcEAlhJvGDjewTxJ/73vBFJiv+JmB5gs5HExoEwAhkk3
         xBDfBIhC2Ge2V4oRbIuRJK2G9Q0nO3G2paPIJ2p7p2JXy1yrmL/2IRGqEVuDuPS6Vy0X
         0Mqg==
X-Forwarded-Encrypted: i=1; AL+hErHS5GcmIieOMwFYDetS8oLYMXzi0qNestSSgj9ySKt/2yJQfR8gQn+irZxN0afTDsgSbk3FvuLKd6Z7OJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWb5ez2u3QLIX6tQGgMv22/uFnQCA0HpxlVQCE3cEqRtNm/aIr
	3q4Z3LJGW+35kVNhaDNINxxPQio4P1Os8qhhbwbzyyNSsOUtlCjuYX2iw/wemrkD58s=
X-Gm-Gg: AZFdTZdDPhC62l9Ylfm0bd0B47rGM+G2uDxsPG1h5YICfodl/ceDPwGYKxtP8Ar3CKF
	yloy6ebOPPSa7AajxVJOIoGMqVYAJm7mKGsFQjCMw0bm/TwwLeJBhncevYhNs25WO4/tWiBQCoF
	pqWPxx63C2rohoxudBkSvSLNq5bOnTa3RjoCCrLk5JF88PUVa0mZsPWl5sevXES3yOeRC8jh6As
	7L+eGQ6LaEGQp/ao6U6KDzgrW4xd+cEfjCiFP7Q4p+AjwoQmnTmUHFfB7+bbxFupO8I8T3RHMwX
	C+nFitDgu93eTrT8IEbyBszxjxRZVAjHXgmuaLYdoXgl1KGTPGFnaSD9e6GqDUkkd0XG7vPgAmT
	/1VbCw0f5eUS8+YG/gk5ASe+FNtAN7K/28ocZwjdWBB5ekYsUlseZnme7LSPgNwf/61t4uN0FoH
	PmT0wV8U8zUztQM61P+PyGooYTQKi6sLjSzbnnwUbhUIivtXlscKdfEMGsfj86qQevfF6B40HiV
	1x3fVeVzGQgcd4XUkjkSUy4c+yUgIICA2ay6adi5RhMsSHVzLogKW5eyXmDO6i+HT0amEQF02S4
	PgSFsmLcr6PDKG5yketqjLMQwpLwM7554ZcDiOsYOydgVTOP1Re8/bwkQ+/TeZDUjqzg0mUzIfv
	izF+a6wDuyTbMM5mqvcO/CUboAtKPGaxhDw86JzxaKWJSAzQ77Tof07LXcwYRR1yWtSk1BCSRXi
	UCQTcJkIEyFDlkAnOxpB4=
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr4518253eec.28.1797972794628;
        Tue, 22 Dec 2026 12:53:14 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 02/13] fork: take ->wait_lock to add a child
Date: Tue, 22 Dec 2026 13:44:43 -0700
Message-ID: <20261222205311.269442-3-axboe@kernel.dk>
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

A new task goes on the list of children of its parent, and on the list
of tracees if the tracer of the parent takes it over. Take ->wait_lock
of those for that. It's taken before siglock, to stick to the order.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/fork.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 6037e972d6a1..f5d789a464c9 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2051,6 +2051,7 @@ __latent_entropy struct task_struct *copy_process(
 	struct task_struct *p;
 	struct multiprocess_signals delayed;
 	struct file *pidfile = NULL;
+	struct wait_locks wl = { };
 	const u64 clone_flags = args->flags;
 	struct nsproxy *nsp = current->nsproxy;
 
@@ -2515,6 +2516,11 @@ __latent_entropy struct task_struct *copy_process(
 
 	sched_core_fork(p);
 
+	/* a new child for the parent, maybe a new tracee for the tracer */
+	if (thread_group_leader(p))
+		wait_lock_sig(&wl, p->real_parent->signal);
+	if (unlikely(current->ptrace))
+		wait_lock_sig(&wl, current->parent->signal);
 	spin_lock(&current->sighand->siglock);
 
 	rv_task_fork(p);
@@ -2602,6 +2608,7 @@ __latent_entropy struct task_struct *copy_process(
 		attach_pid(p, PIDTYPE_PID);
 		nr_threads++;
 	}
+	wait_unlock(&wl);
 	total_forks++;
 	hlist_del_init(&delayed.node);
 	spin_unlock(&current->sighand->siglock);
@@ -2630,6 +2637,7 @@ __latent_entropy struct task_struct *copy_process(
 bad_fork_core_free:
 	sched_core_free(p);
 	spin_unlock(&current->sighand->siglock);
+	wait_unlock(&wl);
 	write_unlock_irq(&tasklist_lock);
 bad_fork_cancel_cgroup:
 	cgroup_cancel_fork(p, args);
-- 
2.55.0

