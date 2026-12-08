Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725756;
	b=u62aX4VYb1rxy/EO9vfarFckerFAL8Uuvb2JQznboY/IazLXSxvMcp5pLVxfb0qBq7UL
	 jDg2doutiLd7KFcES5m6p+YZnk7IO/sMfKiPTIUGRwAStyZrNLyxoFuJREQUG0d1cqfh2
	 CNAs3IB2d1doH76Nya0fLCIlAyBk+1AJ6hMN7lxhr5X71DdMPB9JaxSNH932upKXhKSd7
	 cmeViqwdlcxwNjUdKAgacchtDfsHypAhI8vywiC5fVLx8fV9jV8NSjFZugW7LbVmPIMG6
	 8PTqgEDZ1euHSELGEudg+tU4kGb+rbrccr5wVXjgQx8DG4ju4na1ya0d5r53V0goR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sBXyRTwvs8YMY4HGN0BTAi9zA+LKT+U187pTUGzwzZ4=;
	b=qGRWl1kXCH8tilPjS9wXnkuDru0JPvqXuEini38+Jnu9X7D40hOSKHzOUO3JfoOirH/g
	 8KicBF7cQih9hVzn8sI3V8mjosmQjfd3xYzaXc/2cqNWF1chKavs//6A9favKrUqXBuJJ
	 YoOD5nXn3wCwoJVZ3zWiZaI+fiyZMhzpbDzJ9cobNkirTeNsafaVNU50wc6IKg5RAIqyy
	 H2crBgR0dOSeK5uaPQNOYbYb1ERm41GCKYGLaBn0FAl85SrC+qu5vd4baVUE7/DPpM1wf
	 zqlnfWHuIQxC/94yG0z1pvHCKAUu+l2iHkuugeXeFSyFf168Dgov2MbxY9qfEVddNaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYDlKjli;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DF3606A691
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DF3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYDlKjli
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so160535a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725754; x=1797330554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBXyRTwvs8YMY4HGN0BTAi9zA+LKT+U187pTUGzwzZ4=;
        b=uYDlKjliJpkjMqYo20pHVKoYk4QSByNtoO01ts08yQUINZ9TsDjb0/ZQyreqUzstSs
         2y54IMMIwjiCd2jFB7kAV0nUjoanOjH4b7dt7DzIuH+zwirZ6ZbLukQgtKUijsBrTNUy
         MNXpqIOIxVavPryMyvvbIDeRwvIrjn6xGRvK0E9gV8mBQT5iCcZp7UAjE9O+QQ2iahLl
         we/uaeTWEKkgn+4+Wy4JU+VF0o9wq2bMrh9pzGivkNktlJYWuhFNyhNyB2dJUUky+oB/
         4IDPRIPRJVfBdEROHXgE2jJ1S1iqVV5QM7dx+QXwMvwADnOejiKpiVzlVVHz93tAtSrG
         vLDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725754; x=1797330554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBXyRTwvs8YMY4HGN0BTAi9zA+LKT+U187pTUGzwzZ4=;
        b=MVx5H7CMmi0JlI8cu3rX1gSELAKmvHXoUe9gt0IzAqEYOrswumvUuwZUDU3FmaZBTY
         GKu1wMIf3D5YkgtzKL99f8KvNadD03vJ8gBexK6l0lUqzFPGqGQboAjZkdhuKJtfiOFR
         FbL8ZpINDwqOIKjjHPT58A3TdJu/EYbBtlgtM8CKq35wl5QbwcavS+bV3nwO0wK8e2zX
         phWkyLLz9HTnJty/+5mYO/ctfE2DSfiI+2LZhSAJg8bgI4HWVSXi21H5cBEZOhTD0a/B
         jLps10+EqowGMt+0xR1q8Y9rxKKYBWTkjM5l5sBi3JJcGjw5d35XHPyvbDkmkrmXxVlz
         iN2w==
X-Forwarded-Encrypted: i=1; AL+hErFW99olpXoucuOgstTqNWSMhFxmZEZqfm8kpHR6TRL5HnV0sgioVIBESmNbUKK2beX//gbLGlepODv6b04=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpAPxXe1LwDcrPv9QT+IWlkLQnmiUDUJnfQtVKIwCLzvC1K6td
	CvrfnxicyYDIUIsJ0WGNfo7dSWhlC0IO4t+xQ4PVD2fpPqu1zJHECGDm
X-Gm-Gg: AZFdTZfOLjyhruvYpm1wAZ1XBo5JZzD3mSEG8+qjfTEoyqEHzMSGPTtTGqNomX4o0i6
	osY4RxNM4CyKdIYmFFbniOf91wRE4y4s6ntkVLcZwDeEs/FT4hpmRm5pilflWEFTSAMe0IkpQzt
	7wJ3vYZ2T7qMYv/PcNodyNZvC/4cXLzRoLb1BeMsfb+yHe613MBEsP16MlyF+PmnKtgSsn7ID3u
	T+SEtCHAhlwkGpt+sKYIDDKVd1ZuuzjsYfPvGdOk20fF72U2aCbagO+oxhyMujKTQYNJJS4bYdg
	KX0vR32qHNadrhltrzKqbhQZXi5IRVcS9+A7s8zdlho0sbcM3hRaKd0XgsZPFsSCQAmuMBm1Pgz
	lqp3xfySCSskwRSNIqZYwNTRyAF0YYbwJLWGKXjAkF/QBJCywDeKZ5WezIC2giJceaXpqHd0tCU
	L7HjpEzYzpKa0zKMNohvKoi4hOEt/DKEH6UoK6dU8CT3fuvI2F6ERv0EwKXwBtTyNqWdvBhOwhF
	1uzSU/rckQmv+DLmZsYGgE2gBZzgtbhxvn0ek+4x6CwRLzrevkFBj2km8LcLrGMYjZOxjioSJ+Z
	oL7NliwVwtkdjA1H4XfDqYedyilDZF8R98tNvclzeSVn1EykEGE8AGBZLXvzP7JKY7j5MxSxHYx
	Z84KZNH2TXPtZvFxq7UCyQ/30JHQie54U5MkpWQbh
X-Received: by 2002:a17:90b:1a86:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b5e06ecea5mr12381744a91.57.1796725754166;
        Tue, 08 Dec 2026 02:29:14 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7b4fefsm1311986a91.2.2026.12.08.02.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:13 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com
Cc: x86@kernel.org,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	ben.horgan@arm.com,
	fustini@kernel.org,
	tglx@kernel.org,
	fenghuay@nvidia.com,
	josef@toxicpanda.com,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3] fs/resctrl: Use open-time credentials for task move permission checks
Date: Tue,  8 Dec 2026 10:27:42 +0000
Message-ID: <20261208102742.26817-1-dennylin0707@gmail.com>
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

Writing a PID to a resctrl group's "tasks" file moves that task into the
group. Whether the move is allowed depends on the PID written, so
rdtgroup_task_write_permission() checks it at write time, using the same
rule as __cgroup1_procs_write(): the writer's effective UID must be root
or match the task's real or saved UID.

It checks current's credentials. That may allow a less privileged
process to trick a more privileged one into writing to a file descriptor
that the less privileged process opened. Commit

  1756d7994ad8 ("cgroup: Use open-time credentials for process migraton perm checks")

closed the same hole in cgroup.

Use the credentials saved at open time, as cgroup v1 does.

Fixes: e02737d5b826 ("x86/intel_rdt: Add tasks files")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Tony Luck <tony.luck@intel.com>
Cc: stable@vger.kernel.org
---
v3:
- Based on tip x86/cache instead of linux-next. The changelog no longer
  names cred_ids_allow_move(), so there is no dependency on it.
- Changelog reworded, commit reference and tag order per tip rules.
- Restored the comment change from v1.
- Added Tony's Reviewed-by.

v2: https://lore.kernel.org/all/20261120090022.44526-1-dennylin0707@gmail.com/
v1: https://lore.kernel.org/all/20261107093253.62518-1-dennylin0707@gmail.com/

 fs/resctrl/rdtgroup.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 443b41a4d467..920ec370f7c0 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -725,12 +725,14 @@ static int rdtgroup_task_write_permission(struct task_struct *task,
 					  struct kernfs_open_file *of)
 {
 	const struct cred *tcred = get_task_cred(task);
-	const struct cred *cred = current_cred();
+	const struct cred *cred = of->file->f_cred;
 	int ret = 0;
 
 	/*
 	 * Even if we're attaching all tasks in the thread group, we only
-	 * need to check permissions on one of them.
+	 * need to check permissions on one of them. Check permissions using
+	 * the credentials from file open to protect against inherited fd
+	 * attacks.
 	 */
 	if (!uid_eq(cred->euid, GLOBAL_ROOT_UID) &&
 	    !uid_eq(cred->euid, tcred->uid) &&

base-commit: 2a93af75384b7e95d62c5a9a39e13573e2170ec5
-- 
2.43.0

