Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228938;
	b=cG8mVQiFW0RjnvOqXTK5TGMUjC+5LcmdXRrulZufkW8aK4KmC+oo0LqO3cxi1/FHTDpv
	 FJZTycYvnEyrFhPmTWK008mS2MQq9jdTAg7OpmyLhYhErxYL/cdUOrkeGzISOeNLthuxf
	 c5Ogc1MaVA2iDKAr6MAai4vJCH4H1wdRgXBU0qeiQjp2SsdGT1E/vyyof33lKQroKz+RZ
	 HbBOmWwGQbAHLaTl3PPp6z9xdTfFK2eVl1honhjtL3nmUb0CQYjdlUfZYqTdhYz9aNYq3
	 28l1tWgkfJHuHjrhmKMy/CgFeXx/iHoJqhi92aE8o94kejuz4/Xa21RGsBYh9x60Isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DTx1DSmB7j/CnOGlmR8bFi25JqwKw7v0SAHUQy8L/34=;
	b=EwARWg536COIwfP5oKZh9XHiuDYWYBsmpImjoJn7ehVJa/jV0mXRJc/Ca5glmuIX/x/x
	 1qqTo77eJ1kElQZ3U05iVFUuTBptbHFmuX8Lm97LVrmAfhzJ+1pQnvLwwW2iiTB4qGG/V
	 oD26LgZOIt9NK1duw+nIhnkkkoEgHEeihSrjHrwA2PfXC+YPDV/BUSt9t9KR/JBSEwIUc
	 F9WuzcbXh8U16r6zP8DLXQ4nD0re0Cc2k/ns/Z0QHuNUe9AshYtqtYtmkTSsrNap0mV5y
	 RyISAAofdzyGV+PVVNC1icEdjyUrooFU6TX2Kw6dqF7y5/ypwzJE3feSXeHPEjrDLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHCOFvRu;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFA3606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFA3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHCOFvRu
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso3047402c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228937; x=1797833737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTx1DSmB7j/CnOGlmR8bFi25JqwKw7v0SAHUQy8L/34=;
        b=JHCOFvRu/DpTztgWuJPaxNfL/0wAsKZryEvc/WUecsjt+/gLQLDIAdv6Gx0xy7GBMZ
         uenJVdua5mw4BzdCGk+gIRV+m5A0coxGYGZIyk2saVqVzyujqyQxt2txkFRrcKa7sgK9
         8WVXfn2pczvpg7n1D0gD5yP2YzjE2l2xQV/5/aN2hBKOVtNqgKglE1Lacc9AmkjQlQ+c
         pii/vuKq5ncz462hova+TFcrbkeGhAWIiHHE6HvDHQaOrf/KVUjhCDuCN7BG3s0Z1pDa
         NYekNXaB3JSrVcfnqYYMU19ZtNKlx/OSV13ZaydFQfrHxX/KKdhPHh8ar+nfIjP9v3Mt
         nWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228937; x=1797833737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTx1DSmB7j/CnOGlmR8bFi25JqwKw7v0SAHUQy8L/34=;
        b=Nx4cuuoBcqDvZLLji+cvaw2gPk4HL9v0QQyreMdTExMQhXf+eA2AzdMvRUg/0lkDRn
         8Ys1hBDZpDNjTvHlgYk5Hnyb4GUiv5HzTFwCRYNiMvkvb2QFSAyNagU8OjyY0aSEnNed
         tsRE/GcjXTllkLy9GHyxADLlV6ulUHgSL2Kv3T6JWkW2R+yoda9WbKyLes+PMp3b0Qfa
         xlXu1spmKf7o8PV/Vg4Vy8OIBSmhb0/Wxpi5zrIit537yaZSjoPR7Pqs1eybOZWR4qaL
         27XYYOCROIK87Mty5VniBmcVrbepqRdZfMQaNJX7M3/TTeIulYBIvfo5HVdaSFlOPJGS
         vvEg==
X-Forwarded-Encrypted: i=1; AL+hErECiy+gzdablwVzfqK4nYZyG/Y3ps4djMO4SlpzYUIR8+vJnmNIEWGIN0yqMXerj1giwi6ssAm95W2Nbp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo0xxaZy5ooRuR18Akt1showhOJHYtsYsK2dJzcJJRJLfOP1jJ
	P1OL0SWT1OOjkaI73UNhhtT7Uosp8qtZV8pU3bZoAikELlb0BkyDrT5R
X-Gm-Gg: AZFdTZcgKok3QO+hpV6lt+REt60jVPu84faPooGX2AOIJzIxt6NXTpSTir/11HW/Wl6
	6g3lXEIkRYP3SX6EsY5ibB5wfLgzsG8ppZxWCKkcDZgDx1hoFAs3uCCoaycMXOBa0ROdjpIMONT
	oXz5hIFrP9KDH1kFAyxmc1iEafofEOcl+LnwA19GmOJEKv8KFkzTr7Sjr4Jcfgvm38N4IomFRis
	i1z8vxNK0/VtRobttUO8xZAJUyunKwAdApklYoj5yrrBz6woIkwjj20WATqCgOGD3FkYdSJ2Sw5
	I5M0PqO1zAn1kk0zLPw9esZ4KW8MOeMIyC+vD9e3mPvmwnJUlZPkUKPThGNVt2xqwmL4mIQxUr8
	np7DPXZi7RV0aE5rimf6L7/ieZZ7k0zwi4AGrTQvTqJgX02SKSCNpOUz17hubPe5ZPENmx8SK3N
	neD4WPYj3hHRmJcCsB1aJkS6qP9AJBB3wAxQOzb3Zdf9hBZLnib1cgnE9Jp+xq+bhpIMBtTdBB1
	HsDRF9a67tHiM/h9yptDfGyKOKa0e8cPaEyox46Q5wVUCnJKrbu8U51JXlsbv5SxL3P1m19N4Io
	JXLujmPtloHzMK7YIwJk5zmYOZj6cXR6ZTz96aqVEGgPiHaifIyDLPeAmbusLfo34b9sID0Uls8
	z8tIMi5ZgoOt9KNeY1FOOcmf83wyqB+DpEJPcgA==
X-Received: by 2002:a05:7300:3b1f:b0:358:3426:d601 with SMTP id 5a478bee46e88-389f61e2e97mr7712423eec.2.1797228937480;
        Sun, 13 Dec 2026 22:15:37 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm29174687eec.19.2026.12.13.22.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:15:37 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	criu@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2 2/2] proc: stop the timers file at a privileged execve()
Date: Mon, 14 Dec 2026 06:15:25 +0000
Message-ID: <20261214061525.98810-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214061525.98810-1-dennylin0707@gmail.com>
References: <20261214061525.98810-1-dennylin0707@gmail.com>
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

/proc/<pid>/timers can only be opened by the owner of the task but it
lists the timers the task has at the time of the read. So a file that
was opened before the task executed a set-user-ID program keeps working
afterwards:

  observer, uid 1000              target, uid 1000
  f = open("/proc/<pid>/timers")
                                  execve() of a set-user-ID program
                                  timer_create()
  read(f)
    sigev_value of the new program's timer

That is what the mode of the file is supposed to prevent.

Use the exec id helpers and hold exec_update_lock while the timers are
listed. The file needs its own ->release for that so the exec id can be
freed. Reading a file that was opened before an execve() now fails with
-EACCES if its opener has no access to the new program.

Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/proc/base.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 91cf64730b15..99bec2a22369 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2621,16 +2621,25 @@ struct timers_private {
 	struct pid		*pid;
 	struct task_struct	*task;
 	struct pid_namespace	*ns;
+	u64			*exec_id;
 };
 
 static void *timers_start(struct seq_file *m, loff_t *pos)
 {
 	struct timers_private *tp = m->private;
+	int err;
 
 	tp->task = get_pid_task(tp->pid, PIDTYPE_PID);
 	if (!tp->task)
 		return ERR_PTR(-ESRCH);
 
+	err = proc_exec_id_lock(m->file, tp->task, tp->exec_id);
+	if (err) {
+		put_task_struct(tp->task);
+		tp->task = NULL;
+		return ERR_PTR(err);
+	}
+
 	rcu_read_lock();
 	return seq_hlist_start_rcu(&tp->task->signal->posix_timers, *pos);
 }
@@ -2647,9 +2656,10 @@ static void timers_stop(struct seq_file *m, void *v)
 	struct timers_private *tp = m->private;
 
 	if (tp->task) {
+		rcu_read_unlock();
+		proc_exec_id_unlock(tp->task);
 		put_task_struct(tp->task);
 		tp->task = NULL;
-		rcu_read_unlock();
 	}
 }
 
@@ -2695,8 +2705,12 @@ static const struct seq_operations proc_timers_seq_ops = {
 
 static int proc_timers_open(struct inode *inode, struct file *file)
 {
+	u64 *exec_id __free(kfree) = proc_exec_id_open(inode, file);
 	struct timers_private *tp;
 
+	if (IS_ERR(exec_id))
+		return PTR_ERR(exec_id);
+
 	tp = __seq_open_private(file, &proc_timers_seq_ops,
 			sizeof(struct timers_private));
 	if (!tp)
@@ -2704,14 +2718,24 @@ static int proc_timers_open(struct inode *inode, struct file *file)
 
 	tp->pid = proc_pid(inode);
 	tp->ns = proc_pid_ns(inode->i_sb);
+	tp->exec_id = no_free_ptr(exec_id);
 	return 0;
 }
 
+static int proc_timers_release(struct inode *inode, struct file *file)
+{
+	struct seq_file *m = file->private_data;
+	struct timers_private *tp = m->private;
+
+	kfree(tp->exec_id);
+	return seq_release_private(inode, file);
+}
+
 static const struct file_operations proc_timers_operations = {
 	.open		= proc_timers_open,
 	.read		= seq_read,
 	.llseek		= seq_lseek,
-	.release	= seq_release_private,
+	.release	= proc_timers_release,
 };
 #endif
 
-- 
2.43.0

