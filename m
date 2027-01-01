Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807931;
	b=3m5M3LqDxwl8Nxyj7/Z3ciLK2lREEcfnp4q5zvv03c+m/xLhySUgiWSOdi/PqcLOU/fV
	 pinJ76wublaZf39+xJLkN1VNVkyGXsRkPCQ67BiNZH/O6u2luDwCE7DMPX+Ngy7XF4irx
	 q4b0bRjkK6IT6qJQr0qOFpatTa546zxTsWpVI83//jLR+XlE5ahu7gcfl1yPBtpeSGa5K
	 oIZykRSI5aC0QcXlWmJWFJREhrsJFEgVW/fEQdume7hp7x4vnS3/+vHo6D/daNz2WjkOi
	 jkFE5cm59sTaftBIOoBaRoiPLU1yP2vMpK8sth7gG3YcYNH1mtIIgZArM3Wr04k71ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807931;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Qy2VhhLsy2RJ/eybnEqja9QTRAS3UWYBIeJbZXjrywI=;
	b=JKxVnZ8dkP+Gf+BGZZuK3saJ8y2CqtSeZfZY+GpQEv9EtPgvbJpPQOYMP5/CEYuXBTdz
	 ItwDebpq2g/EAzs6pDBQYr+A2DjhvFLf/nXldoFH1TjpF194EDBHhFTKQrA0eExug6B6b
	 JdVPYO5jD6Tq4aJrjLXWfEh2Hxc5LyTc7N8GZtPNfZzA31L39nzGTYelvuSpDFOOOo/nz
	 Y1qluyRuYrBUJXcrvS6jVUC8YL/70jajVaq+exK87fjPGjA4Rqy9acu4y6+OVmmeAYpNl
	 aY++MqLmfTnl050mJaB0aipRLjq7Dk5+qznkrDBKk7pUzq2Hhi5gpfDleWS4uy3KNug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q6IGA2uo;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8C5606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q6IGA2uo
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f381149;
	Fri, 1 Jan 2027 20:52:00 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: validate target nodeid membership in dlm_user_purge
Date: Fri,  1 Jan 2027 12:52:00 +0000
Message-Id: <20270101125200.903293-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d14e9fd803a2kunmd26638f8aec4b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGk8dVkwZHUwZGB5DGkJIH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MTlVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Q6IGA2uoIyjmD8CNYUEdH0qyEAycUQKSoZUqdlka8N8DRnn1Qx9lO7Aevr0eAsNqT0AoVSitaJP0OnvUAoh/wt/YB4+cvyqiE6WrudQZFvIY+15a83tTU8DDWdN+mQxgriDqi/2Qr89CxsDk4L5Y+ItGINHjIYllHr+g7vycblI=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=Qy2VhhLsy2RJ/eybnEqja9QTRAS3UWYBIeJbZXjrywI=;
	h=date:mime-version:subject:message-id:from;

When userspace issues a DLM_USER_PURGE command on a lockspace device
with a non-zero nodeid different from dlm_our_nodeid(), dlm_user_purge()
immediately calls send_purge() without holding dlm_lock_recovery(ls) or
checking whether nodeid is a valid member of the lockspace.

Passing an arbitrary unconfigured nodeid from userspace reaches
dlm_midcomms_get_mhandle(), where nodeid2node() returns NULL and hits
WARN_ON_ONCE(!node) (panicking under panic_on_warn=1). Sending the
remote purge outside dlm_lock_recovery(ls) also lacks synchronization
with concurrent lockspace member recovery.

Reject negative nodeids up front, hold dlm_lock_recovery(ls) across both
branches of dlm_user_purge(), and verify dlm_is_member(ls, nodeid)
before calling send_purge(), returning -EINVAL for non-member nodes.

Fixes: 8499137d4ef1 ("[DLM] add orphan purging code (1/2)")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM by the author (reproducer available upon request):

  WARNING: fs/dlm/midcomms.c:1013 at dlm_midcomms_get_mhandle+0x4be/0x680
  Call Trace:
   <TASK>
   dlm_user_purge+0x5f5/0xc70
   device_write+0x138f/0x1f90
   vfs_write+0x2b1/0x1140
   ksys_write+0x121/0x240
   do_syscall_64+0x126/0x700
   </TASK>

 fs/dlm/lock.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..a945f043e1a3 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -6270,16 +6270,22 @@ int dlm_user_purge(struct dlm_ls *ls, struct dlm_user_proc *proc,
 {
 	int error = 0;
 
+	if (nodeid < 0)
+		return -EINVAL;
+
+	dlm_lock_recovery(ls);
 	if (nodeid && (nodeid != dlm_our_nodeid())) {
-		error = send_purge(ls, nodeid, pid);
+		if (!dlm_is_member(ls, nodeid))
+			error = -EINVAL;
+		else
+			error = send_purge(ls, nodeid, pid);
 	} else {
-		dlm_lock_recovery(ls);
 		if (pid == current->pid)
 			purge_proc_locks(ls, proc);
 		else
 			do_purge(ls, nodeid, pid);
-		dlm_unlock_recovery(ls);
 	}
+	dlm_unlock_recovery(ls);
 	return error;
 }
 
-- 
2.34.1
