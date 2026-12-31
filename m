Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705038;
	b=PpgMTWgIPzAkxPjjMLbNvb9bbDcV8XoQAgzyPCjvpiR/DqYDKkcnYn7V7oklYKcMFhyZ
	 q6AhjK1EIVANqAu80t6BNEw9xP6k8EIYG5W9c+en4YNplOY+0RX6Jhiu3ZKGkpoTAfW5L
	 DTtrsprvpemWlzXj3CmV0lzuS4JyCfjYETcZQhwPHiUtQdFjmfzRQIv5mhWjSpTjqgZVr
	 vEzZ9vqOLxAjKH4XMx9uZ+hLz/NRsXqgwjAX0EEfh1iZwTAEXQ8cSLzRGQKwiJ3y5g42O
	 7+TidIogoC9DYEGgzdDNcr5+z2FS0/nyvUXsF5vyB3e6FW/rqYzsmzer58rRre+HpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705038;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XAg8X0gIktrhBYV2vMigRCjLhvpkCTBMNSzIuQS19wg=;
	b=BDBB4H/yfQEM/pr9GGdg92skyYKtMbc5ZyxSN6TgCVzOkgr16ak/t99+fOezAPVh3cVA
	 3AWjLy73JMZoxv5JOiwlpBZGRVSAwwONy18qGnp7XlvUjE2kHlOx69JInKUA3y0yANJOe
	 ycz5kdAxCQuRhFtUoyGNGxiw3DVidveEMHmXduM1QxWeIx0NsB6MXNmhDvSOcQozoaBW5
	 PS67VVSe9RdoW+3UfMgKdapw8lwYBCbwVwCgXEBD2mfjj8inHMyW+nyF9Y9L9cF9IAlgN
	 UuVcexfrej/VmGxfnBs6iXHoKEiEYr2bfmkWzFZwL0/JENLY8jKdgXlmSjB0H9Xom3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=d+K59brj;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF35606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=d+K59brj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798705031; bh=XAg8X0gIktrhBYV2vMigRCjLhvpkCTBMNSzIuQS19wg=;
	h=From:To:Cc:Subject:Date;
	b=d+K59brjKDpzHHYF1KmVQYPJm7qFhbv0fN1nA/6H6LFkKYO2/pl9UaBYYDgYHmLAJ
	 ccJj/UoiLwNq++ipygauDaw1YGWBFeAH1xQtm7P39Srk2Q/rQG2FeTiUYcShudhhlu
	 Q9vrBcFQbdXICrZACOUBD/4qaijXpD6NSXJOJEms=
Received: from server36.. ([2001:da8:b000:6213:af42:7ec9:af75:5c00])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 4483CA99; Thu, 31 Dec 2026 16:17:08 +0800
X-QQ-mid: xmsmtpt1798705028t8jvpz6qe
Message-ID: <tencent_D7AF3E4BDC284A1EE47AC7BB5C53179AFA09@qq.com>
X-QQ-XMAILINFO: M7NvI1E9FIy2lqFnlQjbXbIHRWB1pHzBcMg5QWhDUnMAlsfdefy//r0aSAhME2
	 COex9FIgpHZ0/uPsZ/hepbuXMMx50eb17J7SPl6jFW+5oOds1AnTXxze0/z3mv1sK9GyQupsZWY5
	 voDzD3OlX4V4yG1zH42FS7U1G4nOw0TwHss74whrcymLtjI5HwYXAfgtDtSmd6Pe2BExXO5gwJ6q
	 BfX94XVnUQp+V6gMVZuUSbMhGWgw/ymiW/b6jbWOL7mHmKnvc04sCrc5+q77ZfxYHLyze0Rtd+WQ
	 WvQZUzMtVomf3+iY2ncQmvdmS8C6Os9HvuSl8rJV13BMMNCMGb9Wsr2xehe6Ek1CxG6LTksE2wVt
	 4+dhzFtsbXV6W2f5zvBAa0KT16iWVuZuqKzy0PDgxUVe4tuvy+QrJG9v0dA4awVSHGn7tSi9QIJ/
	 EQzRc3kwRrFDJQ1inFXyIknf2NArDhGUbs+3yerGMq753CSM1Cn1yB0I9ts5bIHuHNxHFSzfwyfO
	 MOYqtaecYcw80Bs2hDTwh1jSrrEqK7QpeU/2GhbWoIfruabc1nKi/ZjvOfzeZfDr1VhHn1FRlxnb
	 ntENkwFpdiMFViT0PLdtW6URsPVtHTwk4Ix4BP92YYGzzzMMqbYx6cb+7KH0vMO0jpqp+sLdnsTp
	 XCu1JaFLo3St3TJ2lzLIUiQf/aF0jNcc0JBKWpvDgAuvdZPSbDdWjqAjw89R+qQWU2V4bkK6OWPc
	 6VNPhtzshGv5kGzXsd/mpzNHo/+25h/RSqs2pGaECtCmvDsMi2r9xtPoQori9xdpAT4eZDMGrHiG
	 eL7A2QyOtLdCBz8nXLTYuhJFG3ygGpUJFoLI3saVNNSOIj21sbD+5AFFA5uxPCVMnDHlYwGcOeKn
	 qkFkEOA3i0TcF8RJMhhhzrJ0/Fz8MLXkBwIBYqTe+Krl/f/3fnXjVoUW265QzB4yqT/9F9caNXZK
	 4gTpZGsVxx/g64jWqnsU26jGtkrnm2x8hnBExPYZ50atVvBSZzntahGTpRnH/ZB9VqhPXr7E6c/8
	 8lWGMa9FFKSH1tRgIQZIvHHAIwKooGTIHa2bwdyx/SKq9uSvbGvuD0uH9x8gcZmK6YQuV7kg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Syh-Xiong <1850029304@qq.com>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org
Cc: dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] sched/core: Fix TOCTOU in sched_core_share_pid()
Date: Thu, 31 Dec 2026 16:17:05 +0800
X-OQ-MSGID: <20261231081705.3774968-1-1850029304@qq.com>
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

sched_core_share_pid() checks the target with ptrace_may_access() and
then reads or updates its core scheduling cookie without holding
exec_update_lock. A concurrent execve() can commit new credentials
(e.g. setuid) and change dumpability in between, so the check sees an
unprivileged task while the cookie operation applies to a privileged,
non-dumpable one. tasklist_lock only protects group membership and
does not serialize commit_creds().

Hold task->signal->exec_update_lock for reading across the check and
all cookie operations to serialize with execve().

Fixes: 7ac592aa35a6 ("sched: prctl() core-scheduling interface")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 kernel/sched/core_sched.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/core_sched.c b/kernel/sched/core_sched.c
index d56be1c31435..36f782c33264 100644
--- a/kernel/sched/core_sched.c
+++ b/kernel/sched/core_sched.c
@@ -160,20 +160,25 @@ int sched_core_share_pid(unsigned int cmd, pid_t pid, enum pid_type type,
 	get_task_struct(task);
 	rcu_read_unlock();
 
+	if (down_read_killable(&task->signal->exec_update_lock)) {
+		err = -EINTR;
+		goto out;
+	}
+
 	/*
 	 * Check if this process has the right to modify the specified
 	 * process. Use the regular "ptrace_may_access()" checks.
 	 */
 	if (!ptrace_may_access(task, PTRACE_MODE_READ_REALCREDS)) {
 		err = -EPERM;
-		goto out;
+		goto out_unlock;
 	}
 
 	switch (cmd) {
 	case PR_SCHED_CORE_GET:
 		if (type != PIDTYPE_PID || uaddr & 7) {
 			err = -EINVAL;
-			goto out;
+			goto out_unlock;
 		}
 		cookie = sched_core_clone_cookie(task);
 		if (cookie) {
@@ -181,13 +186,13 @@ int sched_core_share_pid(unsigned int cmd, pid_t pid, enum pid_type type,
 			ptr_to_hashval((void *)cookie, &id);
 		}
 		err = put_user(id, (u64 __user *)uaddr);
-		goto out;
+		goto out_unlock;
 
 	case PR_SCHED_CORE_CREATE:
 		cookie = sched_core_alloc_cookie();
 		if (!cookie) {
 			err = -ENOMEM;
-			goto out;
+			goto out_unlock;
 		}
 		break;
 
@@ -198,20 +203,20 @@ int sched_core_share_pid(unsigned int cmd, pid_t pid, enum pid_type type,
 	case PR_SCHED_CORE_SHARE_FROM:
 		if (type != PIDTYPE_PID) {
 			err = -EINVAL;
-			goto out;
+			goto out_unlock;
 		}
 		cookie = sched_core_clone_cookie(task);
 		__sched_core_set(current, cookie);
-		goto out;
+		goto out_unlock;
 
 	default:
 		err = -EINVAL;
-		goto out;
+		goto out_unlock;
 	}
 
 	if (type == PIDTYPE_PID) {
 		__sched_core_set(task, cookie);
-		goto out;
+		goto out_unlock;
 	}
 
 	read_lock(&tasklist_lock);
@@ -230,6 +235,9 @@ int sched_core_share_pid(unsigned int cmd, pid_t pid, enum pid_type type,
 out_tasklist:
 	read_unlock(&tasklist_lock);
 
+out_unlock:
+	up_read(&task->signal->exec_update_lock);
+
 out:
 	sched_core_put_cookie(cookie);
 	put_task_struct(task);
-- 
2.34.1

