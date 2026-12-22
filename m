Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972807;
	b=SoyH5Qz31f882IKqitPDHW+47VsoqK36y/NVgPkjXCwc+VgHrquT5XEDMomALUKYKXzm
	 L8hcvhhbw1mH83cFRAXc/BG3E0r+A9NZtJM/ZnVmWxNK4Pcr+ZNd1hTrn5YTbW9YeSuqv
	 VTrt/A/evs5jskQhgNU+Ukdgb0gs6J4yGUyo0wibwwCYeW/Y71So6xT2UbjmGd4W9njjV
	 wXPZqwpUPLyCnQ/6VzBTVRB5GcJtFcZP8l56ljNETMgGd1MfmzHd2t94KvGVC74E/Zzkp
	 2O8q40zRKUa1Kh39DDFDr4nPYkq13ZOqm29pj7H6/qJsCjOKl58ugzJZKx/3TSS7iNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cy9zlyy4YewSPFeOZe3HuUCXc1+/YU+bc9wnd+dagfI=;
	b=pcxJKtUuZIoM1U9TXdo8LLsDSJ+7RNe5qROyxHqqr93J2a2McvhWnXBSSNObW0YPM8I1
	 z6sMqpktZzwMKSQbOd/oOaBor1eAbWADDeQj7RaskH8g7ns3o+yW5Rq/Um8tp1rSVfi82
	 NxJJSAPGm8jHQbag72FELUZIM6OfWp7N7ppU6BQX1YpjX1FUSkztqm0Jz50vPyGtj2gOv
	 OOCmwU9G1EwhXR7y7QdovoQQQVip+7vQMtDKjMkN8qdODR1lfz4LDlLuiZhOvsSUzE/6t
	 cfd9gndV9tDhIBmMBkY/unhDGzX/citGGug+q4GFcKJXnuXp6CkssT4132l6XSjWX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ebRaGbhS;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37778606A695
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37778606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ebRaGbhS
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so2845779eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972806; x=1798577606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cy9zlyy4YewSPFeOZe3HuUCXc1+/YU+bc9wnd+dagfI=;
        b=ebRaGbhSdrVs5XfGG4VOKfAMbeUa0d5K3SiEQQ6CtJX23aBwIoxpwEcPW4U3ivn9MV
         JqBw8NoprQJXEPvXcbxM1PNbL3zmu4hhPxAwPoU3wacxXnGdiptAtvl1VPlzgr0YpWDt
         /mM0nrimx6XT5IzKOh9sFuP0iqzD58TL0WfwtCE1m2b2PrO/Oj6zhq8gRIRygvm1LK0y
         yzG/5JtZ4lRzIzc+qeoC01Hvh/Z4pl039zcpkpEhlw3UywK8xquhXfdmoggssrkxt53i
         Gsay0Hq9dlAdz7N1TsAQ1qA/M0/9YcsceyeUnKYXmgCZ9+Gs3ST9wMOF4PX95Av7vixt
         o14A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972806; x=1798577606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cy9zlyy4YewSPFeOZe3HuUCXc1+/YU+bc9wnd+dagfI=;
        b=amC9zFUzvOdOYmgpvJlAmWGLUPQjc/Oi4U7u6aU/0aOCPrJu5G3Jev2Dms/a9VD5dt
         8/zzacfN/ywsXtsLqZVUZJSQCfmrD92aXLkJHVaFBxOm6lL2WvuKEYL5P9xGNQ4kCm26
         5KiT74De0pkX8jGd92J6KoQYqu7Q96Elca6vsUSMxQBUQhRGpt9+RzmMl2jxARWEHzap
         NfAK5VLNwFYIAyGKgZWbEwkiQPbm8eP8yywx4bnVMBSWd6NwPXQr6oI0R0i9TZtXH14a
         iY10ZeAFTRgK0vX4iwhZVoJJYnQ+LGwzgyvSgJPpB6nVC2WuGZ0bRIk9fKtRJmkjgu1c
         +z0w==
X-Forwarded-Encrypted: i=1; AL+hErFeXOWeBlB2vZrbcSmdSIlJN0Iln8WhEIx5uGIORLZHupTFzjxNvyjarnklz9h+mj3sQCD4Lt9EKxLRnHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSJKOW9SG5+jYNZ1At6wnYQ84ksK/T8brO8MCPuCY8eX5ai2uq
	9SwABcXZ2Jgc2jgZq51LlgyRw8zCDp07o66Ml0PUri/yNE9SJ59pr0ruNJuokVxVfZw=
X-Gm-Gg: AZFdTZdAX5wLjYxragypeiTY9lecp6SlrfJURFsWFMoXGb5HlxhPzsLSBj6sJ69eT2a
	iIvy8NE4hRjhZUS7eI7HdKhCxFS/LnB3kGyC+tOvhqJSi4KR/vFXmKaU2fBxK3XzOPRlGQNlZeL
	PUqOEsmLW00TmnkY6hPMWVQtBnvKs0bo0YJlxeoXDfdbECdj+sjRgAaLT0PbV9Jmp+eppb832ap
	8is6FyIIHIozJykRW859y7TLyqyUu5w51TQeP1UmxAV/d86odY9RrPO3lMYgzETtTsjFha0zlBs
	LdxoRQ+0VjHLtmxR5OmRjtEImur+F4Qu+VC9l2A0gmnIZ8Mb4FTPHdJDAb2rGgTwfF2wZE1PpmP
	fmjr53+ATR+x0CXC7D74LQJB/bwNZlC2kGVYGvdxlVSI5OcLcl8z0bDiXU55SF9BAINObhMAOth
	jZ2YciM0KM9Se9I+wvv0m1MJF5bpYQpmh98sD9nIB4Ngl/kGBvLr8KGPLxCr0DrxqeUywam2xjO
	AposBIKpr12ofyvQoz/2aCRPFV89OJfuhXI3QZ3R9YdPvWcA0bHzK52Efi7t/tB6wtMDrthvRYM
	PKX4EIqxjBymCbkT5wUyfcpbrddXYbO4cRy9aS6L79z5fZACSFGsqomL1P7UboFqTZ27xJjRf8S
	dtM+W9h2qn0dBW1jJpCPlpTSS5WDatLHM4L6PGzm3nF1G03/NLec/lVZzkI7opwshFiy7wjgFPV
	jFkNtWJLQ4xdwIkx7GJsA=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr4506386eec.3.1797972806390;
        Tue, 22 Dec 2026 12:53:26 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 13/13] exit: release a task that nobody waits for under one tasklist_lock hold
Date: Tue, 22 Dec 2026 13:44:54 -0700
Message-ID: <20261222205311.269442-14-axboe@kernel.dk>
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

A thread that exits, or a child of a parent that ignores SIGCHLD, isn't
waited for and releases itself. exit_notify() finds that out with
tasklist_lock held for writing, drops it, and release_task() then takes
it right back.

Do the locked part of the release before exit_notify() drops the lock.
pidfs_exit() must be done before the task is unhashed, so that's now
done with the lock held. The rlimit and cgroup release are accounting
only, those are done after the lock is dropped.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index 01410cd9fd69..f230d9bd63f5 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -780,7 +780,8 @@ static void forget_original_parent(struct task_struct *father,
 static void exit_notify(struct task_struct *tsk, int group_dead)
 {
 	bool autoreap;
-	struct task_struct *p, *n;
+	struct task_struct *p, *n, *leader = NULL;
+	struct release_task_post post = { };
 	struct wait_locks wl = { };
 	LIST_HEAD(dead);
 
@@ -808,17 +809,29 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 		do_notify_pidfd(tsk);
 	}
 
-	if (autoreap) {
+	if (autoreap)
 		tsk->exit_state = EXIT_DEAD;
-		list_add(&tsk->ptrace_entry, &dead);
-	}
 	wait_unlock(&wl);
 
 	/* mt-exec, de_thread() is waiting for group leader */
 	if (unlikely(tsk->signal->notify_count < 0))
 		wake_up_process(tsk->signal->group_exec_task);
+
+	/* nobody will wait for us, don't drop the lock to take it again */
+	if (autoreap) {
+		pidfs_exit(tsk);
+		leader = release_task_locked(&post, tsk);
+	}
 	write_unlock_irq(&tasklist_lock);
 
+	if (autoreap) {
+		dec_rlimit_ucounts(task_ucounts(tsk), UCOUNT_RLIMIT_NPROC, 1);
+		cgroup_task_release(tsk);
+		release_task_unlocked(&post, tsk);
+		if (unlikely(leader))
+			release_task(leader);
+	}
+
 	list_for_each_entry_safe(p, n, &dead, ptrace_entry) {
 		list_del_init(&p->ptrace_entry);
 		release_task(p);
-- 
2.55.0

