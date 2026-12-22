Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972796;
	b=vGeyoYhv02klzHBdCgGAYAOX3Ck18hJ0MrYSRgEASIfRztr1CQlnN8Ffe4GlJX5Innpn
	 RqdU/uiW+P16CtzeXYDs/fuDXbH8zbAGutGxgDHwEzjAVR+ntf13iazxKIqullwJqvzta
	 lKkm6mDq1rxiXnvqukDB/KII3Y3O4a+o2EsNw1xY3BL7SMl4Jc56rNSll7fpEVbiX+2OD
	 c2b+/OMpz06ymeKfkXQFoIGNvi6duzw8UgDfL1mBxMUmlX+LHjSjfhom9yK5sKCFjrL5S
	 iGkqhnMZMUOCUp7mL9VlcMe8Zbn/sOnBhVPbjzd61UQfvu+MotwnVjyfrnhT5jzj3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HouieUuGJwv+Uh2/XMsBXC70vaQVGV4IxHGGhbmv4F0=;
	b=40sdVz3SzF+9L7r2XtMeExdw1n0eQNkFYuk+BdJpeGt6UsyqSxML0nn5jF8y9yzGCTYm
	 x/d7wj1a9PjlLMm2wFsdUlJIXoSvt2ONbhJKfJbwPnWT+iyPZLUfRR5b2ID+XuDBj4FUl
	 7wpzytEAJZ94HgmKZ7Unou2P1J4SWgF6VEuWWlwnde44D27wN5dkyW75vAS8BLirrcdhw
	 uRKs5Wk0a4MNJx7CbBHuXvWzvxHrHcDjZlImRJLy4AcTkA4AKQ188g+DSIiZCu2bfcNKw
	 5dORZrZMvD4c7TgjBZnfR26WnI5AVb0x0tD8q5QPWQ77K0myfdkAln2BVo0MILvXhjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pjUI0Gv0;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD20606A699
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD20606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pjUI0Gv0
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so1905565eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972796; x=1798577596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HouieUuGJwv+Uh2/XMsBXC70vaQVGV4IxHGGhbmv4F0=;
        b=pjUI0Gv09J+1yJ6G4tEhE4j9TQHZQzSkgNO1s6loQLy8u8sQ4rrotuwvBwgeHTZyhi
         FrtjDO5w2plqkXIR6Y9qpjPhBx8WOo63AmW7HCHx1AzUXb5xnGaeZSdm+sHgKKpiMOeY
         2wK1wo1S/VtwsjxzuNnv2GCchI3cO5OLuKermvRYtoscwLHpUHX1G1zqg5n0vaOhKejb
         PvAWXhMzQ5UfNfwz9ompTxrEYVveNo/0zGuA3xqxfjlMQtNwLJ8w0JQDpf5UwA2UVBAx
         Ga+f41Sq1j20lcgOgE35MW2cziWOQ49khjew5CQlolPawneZhUq2WTmI88W4GA5/+0Sl
         ZW+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972796; x=1798577596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HouieUuGJwv+Uh2/XMsBXC70vaQVGV4IxHGGhbmv4F0=;
        b=UruslncJ5lXw+zdx1Uvn5Y8jojrEnxIcrTeLgS2ZmWWmRRP7Gqeo1wQwnUhBH8Ahdh
         /NXFP6xl4ogFUyTfi2S15nRtvtAziU6TyyxEzHoe+ArpwOI9l/cxIh8bxj68r8KUMFzT
         AyDERRKWCAbbfzA6jm/s7kouHW4NUbT1UIo93+3QcvEg/kr/nDux0kMaZt8iHTu/nHTx
         FmSAcrjvDIAB8u43UwuFJAY5RpKswXlbn7ajaivuAa/vo0Bb4eaE4d4zqw8hO7atMtwc
         coVHdvWQhBzt9YZGMIhbaf86mNhGlXDAJqFB+gFnwjukoTe1nnvZTD2idarp1S/zCLVm
         LrhA==
X-Forwarded-Encrypted: i=1; AL+hErEGaeukxWyRYucV7yi67b0Wl4lv9ixNWitZ2NTXVIXQdfnDPFz6upT6kx6DyBR+sfk2ux2PXRjX+Zili3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEit8UUgSRm9ZhXms6xQEH1WFAXmRrXmnTbjIs86qMSpEf/Doi6
	81ezkVJV9BSvarB0mypI5wctGUOhUbtLPP0W1YsJXlT7xbTjSXhXU6sMsxgCMcVZkrw=
X-Gm-Gg: AZFdTZfnvpwLkYVImmZSe23erRnvRpYWzROoj6t5jJtZVBzAtRmpA2T1ew8p0vwCSgZ
	LlS0U82RLquTm3kXR1MsxwQBF/MDBZd3Ln1jBcwTZvGdFM3mvUzeMyWIj3ci+/J1OMFQeSiz8H0
	Vix9QRNP/xR0ik8q3fEoIMhfYWh37FYOT7zitNV/TPZw2BC1C8xYfWgF5icpDJsETu4PthDG+rt
	RDZBtQNansUDzIKThP6YxXkz994b4mbA0qEoR3DzxK6UwJpquwlXAr8RQArw5lX/mNYK7Z/oMfe
	qc9c8+1yGbGsJWlAIlEh1GKi+aj2ZQIr54kiaJ8KCTHtGIcKrRGbGS0GMxlYJ/H/DN3qDTRgl6P
	8JPF0p+u3jz8SeEknZfgMf6jrZYEMIpv1Fq165bsBwRqQWtS1q4rXrQKLA7eIx9EN5luNGPUZi2
	bfhF2+1vpfz9GSdaW3X4YF7JUSJcJfHuTI93G2Lqg4Fv1jDXK650j97JgYL4iDIQA4LSHIgFuXr
	PR8Vsq8DUJAIERVMp7yZwfShZ4DlnpT5vUndZxtvD6S96uMbF3A2DfJLqGugaySKpRM9xzYymp2
	oxOTVJkDFnmsug5EBBv35XUew8b3YrZtY4bzGhs2olS78GJRRbZX+0dBq4NIAbyrY+nXsEjVQVt
	TAzkChUVEJgo5gRuDq3XHqUuhKal7hpOMQdpI2XMmDxgHXsvmgQygzNh7KvGrM3Yzxq7kEe143h
	3Xm6DIMRYdTH4gxQRXEsk=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr4400401eec.7.1797972795486;
        Tue, 22 Dec 2026 12:53:15 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.14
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
Subject: [PATCH 03/13] exit: take ->wait_lock when a task exits
Date: Tue, 22 Dec 2026 13:44:44 -0700
Message-ID: <20261222205311.269442-4-axboe@kernel.dk>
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

exit_notify() makes the task a zombie that its parent or tracer can
wait for, or marks it dead right away if nobody will. Do that with
->wait_lock of the parent and tracer held.

An untraced thread that isn't the leader is never waited for, there's
no lock to take for that.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/exit.c b/kernel/exit.c
index 1de6417bf4df..707099626457 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -743,6 +743,7 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 {
 	bool autoreap;
 	struct task_struct *p, *n;
+	struct wait_locks wl = { };
 	LIST_HEAD(dead);
 
 	write_lock_irq(&tasklist_lock);
@@ -751,6 +752,9 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 	if (group_dead)
 		kill_orphaned_pgrp(tsk->group_leader, NULL);
 
+	/* a waiter doesn't see an untraced sub-thread go */
+	if (thread_group_leader(tsk) || tsk->ptrace)
+		wait_lock_task(&wl, tsk);
 	tsk->exit_state = EXIT_ZOMBIE;
 
 	if (unlikely(tsk->ptrace)) {
@@ -770,6 +774,7 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 		tsk->exit_state = EXIT_DEAD;
 		list_add(&tsk->ptrace_entry, &dead);
 	}
+	wait_unlock(&wl);
 
 	/* mt-exec, de_thread() is waiting for group leader */
 	if (unlikely(tsk->signal->notify_count < 0))
-- 
2.55.0

