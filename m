Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436225;
	b=B9FUK/yUfB9jkQgPFQmGXKioQytBbLptxG3Yb+EHNjXBvpLT994xmGbgFj32v+EN9Pfr
	 6p1n2RTHrOc+6SuUfy4Ml3JVyXDCZbLoZNi7jS5MQx9VDkb2+8GRRf5H6j+2sR9bKOUCT
	 r7DsTpm7i2dZFp8dHbJ0AahhUFdBHK9tRtmvpWYn2AzmqDYA3jdSgN9cssI3Vg8QeiIoy
	 xVxwq8ufwGpCq5XSut9Yd50VO0XCGjki5VDe4nKJc9hDLytWeXD8F2koJm2o7Om231KUq
	 Je/6Z1ivYcMHb9U9SZrhfhWWQObLA+8rGTcyxbQki+uUjVoghBPooFu2jV33VSx0Jlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BJRmyxW+xT6eXpnCigREUwejta0cUdLORGPgPRz/MDU=;
	b=b8LwqcrZ5f9QhOuEW8PQveexG1YNHSfYnjLrmxkFTY6fUAmK4A6n1Nh+2qUjZiFqjJzw
	 KR9zMqkTjv+gNw69bAWQ3f5Y2DJ7cF8rIrJCRpCcbLWPNjiN2BgIDM+8K0OIRbhXGH0qK
	 w5PbSNuXD9l7GnZ1NQGDmPJn4s3+ebyfJ7jz1iiCF5PfDOXldheDdxvZ6zbqE05xX/0rT
	 +aGpVBufl8zSA0mLX5rT/dXo/O+LVf7GyWNkVR0GUpAWfzjnjM6qI7zFNDrWxNJshFFxA
	 7uI3UdbDeStryy7PR43DNuONMq6dfif3yE+ICkL4PD+lB7q3O1CkI+tPLL3Y6W5kk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nyB+n/L4";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83153606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 02:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83153606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyB+n/L4
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so696343eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796436224; x=1797041024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJRmyxW+xT6eXpnCigREUwejta0cUdLORGPgPRz/MDU=;
        b=nyB+n/L4bqGWsh+kzm/kE5kGE3Sx4Thcl6885389kzVKXzZm0N2LRuXqDXOKo8rz6c
         rK8qtIV8YYhEuZzQvnh/2ssjNmgJAc8gEma8za/SgGUyg0f/bGOTw79vt69MsOzQ0+Gw
         bueT8tM+IdWjEcDyIrH5DjkDDWCETCNd50hcSixUzLB6rC+f2JxdfrBTqmAE0uSULgNd
         HaySwan8P5hvauR2mavik+kChfQ2RQ24S0qhBAALjY8X7D+YOQhbMfMnrUIVlaaf9hSK
         ZfiTf8WPZKyBLXM7JuTzl3zIvgSy5JY+g+fIOP+ehSxrZ6hqfa6nRei3lL901Ht1U5Uc
         ecLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796436224; x=1797041024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJRmyxW+xT6eXpnCigREUwejta0cUdLORGPgPRz/MDU=;
        b=p0hoA9wx43t1tthDCkLymdSWisOnJPqMM2yPPk8KCWZStyvpDxqPrwfxtoGd/hIYlf
         OIB3hv2ogI1zysKNszCq7FfxA6w/JaOwWR61PAr0LMwmNFVYmumWk4IU+ojehX6SxF69
         PcnCVDcHALmHNfzaCRTpT9T6oqhthQtLpu3d6MEk+qbphtdgDzLjFF31DaBCIKZHL4TF
         ngqKlyEwDO0khs5+NC+1dhs9Ty39e3iLVd8ZgEw9thFU8Ym1JmN3fu0Vy4f4n8VVx6Tw
         /0TZrjYSnXy2GrtFojER1U1p4xrLOBmHIsB/hjL1pDRthJpOtXu6k8lBiNpAveggEuGe
         IrLA==
X-Forwarded-Encrypted: i=1; AL+hErFmU4YrYG6c3KPFp1EObcleyQVehSZZcaKwYc9l1YZNsPYZCZ97tXArae8XviiK6sk6QN2dj8gtLgWG3PE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuGB2JLj8ztPbbWQD/DmICB4Lz9XPKsH8tcy738fm+J4DoB7Ce
	kBs8HOJRqntpHY2CL/K5MySFp5E/IHF1d86PMhkua7AdCfFhMoGOIS0d
X-Gm-Gg: AZFdTZcGNypZnaCdFOszZjdbG3pDh48bRpzMqIA8OI8YklEqWB4w/7L3rsXT+Jyw/Ul
	05TsJ42R1VztoSXGVW2j1jjbM/C4uvj/xNSORlYtYv9EkJNpVDnujh6K/mdyBTJFXhDRk3x4eyh
	bob/0tpXjp7Mk/qmJ0Huk1LIb5hMlnAyfuDgw9jgDWgoeZaIe8730ipYct/4ZfrFbFHqQLIyNi5
	HSx+TeA+Idk/4bNaI3LL3nr3ei3PbXLSQVwKXK3AokCGYF9fh7mlPx8SDJfLpb0eJf3k6TyFq3Q
	g7J06TbpIARTi1eVRO+ksxV+STjfKJPcGMYAVMZVG4b+XoZ5Wupun4Rw8CAMBGnrhavhSY6ZUJl
	gXFtIKD1b9oGDXOEnaL78NfnIn9VIauqRiiMCUTSX6AsgnzoTjq2ddsQnwyEdgzUZM5/12qxfta
	W5ATbeHE0B7v3FIR8pb7hC/eQV3x3XteNbakao27LU1+qhEHU+624jAyTa6w45OMAMBu2ZAHCR3
	gHneIOmyBFhN5WmkovVDgcf0DqVpFp2IhpDNhIeOk5d84htl26P5Vg9Y9/aRXfbbSZS3MaXFN5h
	EONK3JWvDiR12cXKwll0t9t4O81EPxhq81qtAYSQclg/7BL/0zW+7iL99xhQAWr3pmQNRyAeBi/
	DCsM+CAA0I2NCZUHg9FaAZcX1aFvCPr7rMn+CtWwH
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr3690083eec.21.1796436224340;
        Fri, 04 Dec 2026 18:03:44 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm14411634eec.21.2026.12.04.18.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:03:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: akpm@linux-foundation.org,
	brauner@kernel.org
Cc: oleg@redhat.com,
	me@black-desk.cn,
	adobriyan@gmail.com,
	jannh@google.com,
	jack@suse.cz,
	sforshee@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v2] proc: also check the opener's capability for oom_score_adj and oom_adj
Date: Sat,  5 Dec 2026 02:03:34 +0000
Message-ID: <20261205020334.34417-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__set_oom_adj() checks CAP_SYS_RESOURCE against the task that calls
write(). A task without the capability can open its own
/proc/<pid>/oom_score_adj or /proc/<pid>/oom_adj and have a privileged
process write to that file descriptor, for example a set-user-ID
program that inherits it as standard output. The write then lowers the
value below oom_score_adj_min, down to OOM_SCORE_ADJ_MIN, which the
opener is not allowed to do.

The capability of the writer also decides whether the write sets
oom_score_adj_min. If the privileged process writes 500 to such a file
descriptor, oom_score_adj_min becomes 500 and the opener can no longer
lower the value back to 0. Writing 500 itself would have left
oom_score_adj_min unchanged.

Require the capability from the opener of the file as well as from the
writer in both places: check file_ns_capable() in addition to capable()
before lowering the value, and the opener's credentials in addition to
has_capability_noaudit(), also without auditing, before setting
oom_score_adj_min.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- Also require the opener's capability before setting
  oom_score_adj_min (Oleg).
- The checks that refuse the write keep capable() and
  file_ns_capable(), so a refused write is still audited.

v1: https://lore.kernel.org/all/20261126045222.20770-1-dennylin0707@gmail.com/

 fs/proc/base.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index e6d54193b9f5..c94668dcb9db 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -1090,16 +1090,23 @@ static int __set_oom_adj(struct file *file, int oom_adj, bool legacy)
 {
 	struct mm_struct *mm = NULL;
 	struct task_struct *task;
+	bool update_min;
 	int err = 0;
 
 	task = get_proc_task(file_inode(file));
 	if (!task)
 		return -ESRCH;
 
+	update_min = !legacy &&
+		     !security_capable(file->f_cred, &init_user_ns, CAP_SYS_RESOURCE,
+				       CAP_OPT_NOAUDIT) &&
+		     has_capability_noaudit(current, CAP_SYS_RESOURCE);
+
 	mutex_lock(&oom_adj_mutex);
 	if (legacy) {
 		if (oom_adj < task->signal->oom_score_adj &&
-				!capable(CAP_SYS_RESOURCE)) {
+				(!file_ns_capable(file, &init_user_ns, CAP_SYS_RESOURCE) ||
+				 !capable(CAP_SYS_RESOURCE))) {
 			err = -EACCES;
 			goto err_unlock;
 		}
@@ -1112,7 +1119,8 @@ static int __set_oom_adj(struct file *file, int oom_adj, bool legacy)
 			  task_pid_nr(task));
 	} else {
 		if ((short)oom_adj < task->signal->oom_score_adj_min &&
-				!capable(CAP_SYS_RESOURCE)) {
+				(!file_ns_capable(file, &init_user_ns, CAP_SYS_RESOURCE) ||
+				 !capable(CAP_SYS_RESOURCE))) {
 			err = -EACCES;
 			goto err_unlock;
 		}
@@ -1136,7 +1144,7 @@ static int __set_oom_adj(struct file *file, int oom_adj, bool legacy)
 	}
 
 	task->signal->oom_score_adj = oom_adj;
-	if (!legacy && has_capability_noaudit(current, CAP_SYS_RESOURCE))
+	if (update_min)
 		task->signal->oom_score_adj_min = (short)oom_adj;
 	trace_oom_score_adj_update(task);
 
@@ -1155,7 +1163,7 @@ static int __set_oom_adj(struct file *file, int oom_adj, bool legacy)
 			task_lock(p);
 			if (!p->vfork_done && process_shares_mm(p, mm)) {
 				p->signal->oom_score_adj = oom_adj;
-				if (!legacy && has_capability_noaudit(current, CAP_SYS_RESOURCE))
+				if (update_min)
 					p->signal->oom_score_adj_min = (short)oom_adj;
 			}
 			task_unlock(p);

base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
-- 
2.43.0

