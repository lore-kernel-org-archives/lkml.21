Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945752;
	b=Fb1TmzuOexgO3BLN34avRMrpJeE4K7TnPyNxOj4Y+u4FDv+ke2zupZZfiw2eGtJYTuSK
	 ZlrwcaQZw9MwLfM/tkSqSCiFGcbDlXeN9HsnRyszvjVm/X7umrgx/SaucGpsGwkiegyMO
	 Bdb061PM54maQL39OSQSZB4hPEhpL4Qqpy/F2NdNC1P1fLV7o4qDlA4Qlwcewdty+OjlE
	 JDLDTYUWQIv8IpDBDDXdNVdoD6DLUxW1hzduKlF9IMhCiceS3a57REI6Jy1GNlZOwT6KO
	 qKWxTDlPeui5U+K41JysK1d5/GyrBwcKFMacz/Or6kZSAir6e7ydiCdGBu3F1QkVawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EK7fcSypcGJ5irMgNCqs5qHfV5AEyz53U9sc/ahKl8Y=;
	b=V6ZDPiMw9zfdWpuZmcgV707Eez2+S13HHWPooU3xNeFJ+B23Zgp2d+8PvBxPW1aBcl0N
	 UeIub41ZjcPnPoRUz3rMQ5pKDj5O1VBmZKqAHFtGxu+SgBvpPorccxRhK/iSXSsKZBFuH
	 C8s/YCCUCEfV38iRAIm0LhyhM/v1Wzb0X9up+H6xEEA2w/fjh/R5Q/iyzv035+GGkoCS4
	 33aAGcDfcunsfERgxpREALM88FNtjmAxKkqG/9wG78b7HbVXQ6SF5IRhGeAClI06AmJB7
	 14Rrg29CJWOV8QsQ7ctpVM7xNtmSA3/XELS//dw7zP+/ZSwsMEyT4kC3VrjJbGm/xZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtDZTvjX;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EF9606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EF9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtDZTvjX
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so68194eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796945751; x=1797550551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EK7fcSypcGJ5irMgNCqs5qHfV5AEyz53U9sc/ahKl8Y=;
        b=mtDZTvjXuF1U7MXuYbMHEsUtCpGm4JdnLDVjCtmbeZPV9FxFfMEiYuEW95cxzg2ECR
         i0vcQ/ykiknjbB40oeDJpojxRSVqc4yeeyscdtSXjlZCX7YT2QkHPRk5ZXnM1OchxZ5P
         DEFY75YduU9YNYn0XvvrbHlhY0U2VKlMj3H515mVkkDqE1BGYLx+O2IGzZ40kiHVkvB2
         Fi0C1csD6j911u28JnbkFEC6GFYjrBN6zTJ/7ka3Ds/Mp8JwMaDzh+oTP8sbCOKtwv5m
         DtMoDA/MqhMm4gjzC77mYGFDN6gaPl1eSun4s/r7gsy/CyFNvKhci+ZzpgY9YmzC/C3c
         TPbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945751; x=1797550551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EK7fcSypcGJ5irMgNCqs5qHfV5AEyz53U9sc/ahKl8Y=;
        b=Em68seMvkOGhUSVp/XsFRwLQr8CpJc6R28xzIBOzf3xlY52SfVjBvLjSziyr5M80Hn
         512n6Vv7TNUY/kutGTGt4PufMvUpgHa3O/nMgcy7i/+zWJTtAzOcpAUMgjJlrrNroB4R
         ElH6QxbBnuTsYom8erByOkLnLhi3xZ0JnrEZ8P74R22hrYvR9gAdlEowZWuBSFwDApzh
         VPrntYOk1u4Dxo7/3K0yVUBhgDCPIfOnDZZMakl4l8xC5nufogr7ZjH5mZTcC2IMmOS7
         RTiHXBy08oFMJ9hPdOPpnqUzTQ37dMZ4qpYGG6MpNlFe2KiKQvVXGg4hnSrmcS9sNf2Z
         tchA==
X-Forwarded-Encrypted: i=1; AL+hErF0zXn+h1LpneSIXtDh6U75Fg0kX0654tuxmndi4Jh5WylDVgj0VeRstrdKwjCdtyFfgRRG/OLCCo/WtLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSAorJFC99D945EXOB7I6hIkN8U6i/ngG7ndn3l4bucxYYq2DF
	aBTYDJgTyxfGodA+XpvYlt3ciCoXJZVa9fuwjhKuRFw4AuJFnbaYLGV+
X-Gm-Gg: AZFdTZf7lJ3Lquf7qfh3+IGal1yz5pEVNMmGqzh/edgKTHw33A5r0zrp3rMljgssyxy
	YSS9ImdWfLOQBOYKkR2xtCg5n88U97TObvxt+C46ixgs7/YQbA+HWV5/KgMNDzeL5fDQ498D8yp
	/AvIvMFPRWu9njfwJLFrie5rOBecWAR5W9yx/QpPJcSGg1GSF1wjx1+ev3pNdFpCh+cN0HWvPGm
	pQrxFpip4xhoKCmqDbiEXnLxEoCFJHBI5MuyjGNyVufqXEKMrEmg1YEJgvkIWZa1g+A1wi9L0g6
	gND/zwM6x1tm2CAEuLP/QaHk5tWCa25p0caW6v0Gnu3rbrGEYbT9YdtxFKBZ+HZSgPceuGzZl+l
	OXx3dCTeojR/GGdPiWj0g/uNC+ZJmLc5oHE1Qz5Nbuwzl1sVE5XC4Wcvy3Yp4xQ/RrdhI8evZYq
	21gqK74eZWxQgWau3ZvWgtfDYW9faAN0qMfz920eQCp+J3NOlK1ZcRw+Um+C9c753xGd7mI6zYI
	RDV0wc5EkF3omRGdUY60pZZy21RKigrXhGGk/i6v1V+XTicoE7GBHi8mVVrSLy0XhFUvbqR28jO
	BZdW2EOOfd1+bNepw2FOzD17pdce4M5nuKmANVT1aPItwsUJXanZ+1LLUI++vRtditcc9f104Fg
	I6fHFs6GjJgH+TYw8cwXGMKcanGJaVXn5uNDeCSqN
X-Received: by 2002:a05:7300:e58b:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389e35d8b0dmr694181eec.10.1796945750652;
        Thu, 10 Dec 2026 15:35:50 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm955180eec.28.2026.12.10.15.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:35:50 -0800 (PST)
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
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH 2/2] proc: stop the timers file at a privileged execve()
Date: Thu, 10 Dec 2026 23:35:38 +0000
Message-ID: <20261210233538.29552-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210233538.29552-1-dennylin0707@gmail.com>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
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
 fs/proc/base.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 91cf64730b15..3478db000513 100644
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
 
@@ -2695,8 +2705,13 @@ static const struct seq_operations proc_timers_seq_ops = {
 
 static int proc_timers_open(struct inode *inode, struct file *file)
 {
+	u64 *exec_id __free(kfree) = NULL;
 	struct timers_private *tp;
 
+	exec_id = proc_exec_id_open(inode, file);
+	if (IS_ERR(exec_id))
+		return PTR_ERR(exec_id);
+
 	tp = __seq_open_private(file, &proc_timers_seq_ops,
 			sizeof(struct timers_private));
 	if (!tp)
@@ -2704,14 +2719,24 @@ static int proc_timers_open(struct inode *inode, struct file *file)
 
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

