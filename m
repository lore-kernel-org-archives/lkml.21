Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972798;
	b=kZydp7//t+zqrhG6I1lzUdXHGKG/4wWYuhBPK26clKDC58NrINNf7ePnuhyUF9jNXdQh
	 ChVbf/FcN6BCGyKAVLMivoWFdKG8dEPL5EGov8oGKVjb3+zlDrGSJ05RxWgExSacI9Iq1
	 DbeUUfi92oJrK8sa3ZG6nw6NFUnKJFdQbo5asZVjnK6gIEy8yE1vRfiZxGW4Fok6Y2q1t
	 Cb+xw42mScsSKKwghudY3Bq3p4Up9p7oJYrjdTedTXStgEcsRCLDv87tJ7jtxDLdIhMnX
	 WhiVU5qGQqQV89MIEKX9wnnXpnvbEKpqbd1iZwHgDcRqorDN/T9hqllQ6xfj88JZZeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6luiRh7paTUXWw8wGELFTwhhQkV5cGqHlMCL+mp9NZ8=;
	b=MPBOmJmdyVnQNRkmjrqgOynCzupoeU4CZzLIaCMXaiif8nYxbIsrxp/fLzWNFlA+YEEJ
	 mQNdz7a49Yd1RkU3sVT4wtfgRfz9wnrNiI/ZFm1wcXGioHtD6aJxw6nTmEQh4Aar3LLoY
	 56LOjvd5p4xHg6GHCTT2xdTqBIDkkx21sbZXueSMGkJpv64P4/MbthmZIKKiLRXrxpN/l
	 YIlqvpr3OgCDsR6GYh3HVRDLIKLKG3gC6WP2KlYf+WEUgwYhjU+SSI7+0c+d5P6p7w450
	 /Gp7J3917oQgcsz4jtcZ2yORHX4QUAY8MsZM3SBf+pwM2F6K3+AFKZQFao5mKxGRRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DUhgkIcx;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3871D606A6AA
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3871D606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DUhgkIcx
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so2845431eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972796; x=1798577596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6luiRh7paTUXWw8wGELFTwhhQkV5cGqHlMCL+mp9NZ8=;
        b=DUhgkIcxeY/1yF1ksxExaQrT49E8QFhN0sVXVcWrBTdeANdXKXVe8b8siFef0vXBCV
         Q/XhtrtyACxCPYPlONdZpfS8UTqB4i/NoEgYPL5hlbYZLfeAQuvjARKeiBeJgLT1/0iv
         WeClw6L0YlGgARIhHkvjSapQ0dyNmz5nHA4t7LORabR/ewNxt9lHb25qaMwg88WjYI9R
         WjicwBI+VxEUjV48eDZxpVhFTdZqi/5w68YQ6nW7XV1uzUJmsfGZGEgVZS01w78CGqqx
         pH9NGtgUeTsbZuCIzyQ4ESRLOTMTTYrZumAPEjgH8Y2z3yMpvAYH3pamccyV1drPtqTx
         5woA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972796; x=1798577596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6luiRh7paTUXWw8wGELFTwhhQkV5cGqHlMCL+mp9NZ8=;
        b=vN1DJwzzlSKd43+OfArR0yl9mNUHwdf4q4lwgPW9wCkjwfJj2yg7nLhCyPrT0bgZm1
         E45n44uoyb5DmovF4Ltk1880vF7whRqfej9k21BltcPpMzYg4dfH0uvkbW4wO90iBqyI
         yLfsR/Ea72BjvwtZC6DNRXF0cHqdcdS1MhXu+a9HMorUhwO4QgeNXT/cfS9w8HP00ADy
         3OuRtXj6OewZNuv8ZNYSzQxrd8SASfoev+qetEv947oX2thCX65eNJO7SCr89AxDn+8S
         73VIQxXUOVqOUAYlTcDnrjwIjKrpqGZje6JS7seDZXNfYKh53OWecYTgkzEgZ5dv/tnR
         uHFg==
X-Forwarded-Encrypted: i=1; AL+hErE0fmCb1/DAok4SxpoRC+PKL6c62e9Nwt0fHLeuTR9nzjQl9fUksSTS5EhXJBQD6w1WRC7CfgJlbJCHM0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGceRGrAWAdG9pB7SYYq+je6yeUVTim9QFB+G5RdiI2pZqzN0qh
	mI6AqbZcXYytRHddXQv9bXv+52oxtZuJZFSUmBxPvZQZqueCOAtizCrSykJsX1X/6zs=
X-Gm-Gg: AZFdTZc+koT+HcRC0oLV7hKgtw5uQVsDBXFoc39UI3GVPfqtJxoGmNkEvFlwVqI1pRg
	TOkPQ6p6dkvj4pSkyABrY+jhWelBTQpDfyqtLzQjObIOztUu5NxU+akKh1INjWLeDtUj4eDaoeZ
	EgIK2i6Q8FL/fYjSbiiX0oLtVqfa9GXCtlXwx8zjHs3Z9QsYQNqFrfvnVWH1qs1v8PSKwBcbEmi
	BVKxHbpwEmUS3nZCgQW4OP7nA8tY43zOJaBWf6PE+frKa883GXD6lrqQ050AQPpb5wtJC9YgRnQ
	eCXrPYtVGT3SN4maFNLP0B1dwRpftErQZiqL0LQ092VTwXYSHH/Irs3uIr8/XE1bqrs264hoOUW
	cg2Sg6N92KMldkRU+c8tX7DKK69oAhMcFqH54bomH7oATWeFvTfJy0HMBAQAm0DtRyranR6fkzC
	XS86iGshsWFXTm2/ZWmeNJebH/1L0RQ82h/1tKMnAKovt1+v4yB5z04RQrpFTK3KvmdjpTF+amn
	XVEEoyadFPZv3mL/x4I23imLPKuMxXrMeT9ms7RN++B4U7bYcYDvPz9szXtHJLUlkvApUOKdM51
	CHqbpFL4t1ap0prFAQlC9168evoYgKHgQz00euNuu/Jybz+Wcb6uK8k9K6smWzBcwT6YoTBlSHL
	snLGdvaj57vpD4uW5V3C8qPq3mgGqsP4+YmocM/+1J+db4falFS9ac4AiWL0g+qKmyjmoSCqrIl
	ALZQGLlQgfsQ196dXenPl9gSbSje2GTk6HJl+CtLjq
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr4553133eec.20.1797972796318;
        Tue, 22 Dec 2026 12:53:16 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 04/13] exit: take ->wait_lock to release a task
Date: Tue, 22 Dec 2026 13:44:45 -0700
Message-ID: <20261222205311.269442-5-axboe@kernel.dk>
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

release_task() takes the task off the list of children and of tracees,
and clears ->sighand. If it's the last thread to go and the leader is
a zombie, that leader can now be waited for, or is marked dead.

Take ->wait_lock of the parent and tracer of the task for that, and of
the leader if that's a zombie.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index 707099626457..ef3360a676ea 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -243,6 +243,7 @@ void __weak release_thread(struct task_struct *dead_task)
 void release_task(struct task_struct *p)
 {
 	struct release_task_post post;
+	struct wait_locks wl = { };
 	struct task_struct *leader;
 	struct pid *thread_pid;
 	int zap_leader;
@@ -263,6 +264,12 @@ void release_task(struct task_struct *p)
 	thread_pid = get_pid(task_pid(p));
 
 	write_lock_irq(&tasklist_lock);
+	leader = p->group_leader;
+	/* a waiter only sees an untraced sub-thread through a zombie leader */
+	if (thread_group_leader(p) || p->ptrace)
+		wait_lock_task(&wl, p);
+	if (leader != p && leader->exit_state == EXIT_ZOMBIE)
+		wait_lock_task(&wl, leader);
 	ptrace_release_task(p);
 	__exit_signal(&post, p);
 
@@ -272,7 +279,6 @@ void release_task(struct task_struct *p)
 	 * group leader's parent process. (if it wants notification.)
 	 */
 	zap_leader = 0;
-	leader = p->group_leader;
 	if (leader != p && thread_group_empty(leader)
 			&& leader->exit_state == EXIT_ZOMBIE) {
 		/* for pidfs_exit() and do_notify_parent() */
@@ -288,6 +294,7 @@ void release_task(struct task_struct *p)
 			leader->exit_state = EXIT_DEAD;
 	}
 
+	wait_unlock(&wl);
 	write_unlock_irq(&tasklist_lock);
 	proc_flush_pid(thread_pid);
 	put_pid(thread_pid);
-- 
2.55.0

