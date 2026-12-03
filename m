Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273799;
	b=2gpGcXEUP4ZaV6+zDzS04vJORItlDNFWtKtV1c1JenfY9uyQFkGyTfFD+tZIxlbqBexu
	 sb1MFbZb3U//k8ognoHKzTzzxUbE0YEYwi7Vi4kF61hx5L5UmCl0/idHj5IJgGomD0ihw
	 RcSn1XEDw9dBJEDazsmQU+Na7oW6UawFTw7z/3Kgs3mWjiddoTDksjfy9BpEpdFTHIQ+6
	 Ba1oCapazWQicY0BO96A0W5I/h+vSKyz5GFGuQtQTCTYi2qI3yhrVQd8X5YtC/wjI0K0Q
	 7gbE2CxJyAXQVUsx5siTltsrwRXVz1NlytghhM6oOTyhx51+HQe1jOdNi6Xx+QR6F6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273799;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hon02j1wXJzaUxu5KDpB+kGrsutEh/bLtPcT1TKdNac=;
	b=cyjzO8+s7PsObnMueb0Q2Kmk83Ut2nZtq1z7dfXiDPtW/hhcC0dqVWtqh/zWRQxQldo+
	 QAg4igCd4qVZkVX+XA7fP68/9oAX9/rOBJhkmb9N29j7ffvyHXrNDWn7f6mxkTY2cR2Vr
	 1I9CDi4YrBgh6j9wfjlQRDpQZxexVDahjqcdZsJK1GEzhPAScaLeapL31azUgWahbSOmX
	 J8TJiSP9Q0JXYT5Higgv+LHrQRY5eoHvoTf6QdAAm+XdXU+5g/a79EQ+39J8dTCAL+V73
	 QLJ3D84skunYQnAYqiOln9FOkSV/vdMV7VI2Z0C3DzzxR+5HCUmkVv+x/wCUEd80o+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nAgx1tbU;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C599606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C599606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nAgx1tbU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=hon02j1wXJzaUxu5KDpB+kGrsutEh/bLtPcT1TKdNac=;
	t=1796273799; x=2111633799; b=nAgx1tbUruXysrN9byq/B6qeGn2O6qff1vKF8ulKNgv75rh
	vZYjCOnMJmiWrgUZA9vUhLNMBpyXKMAiL0uGvB4JG80mhMn0d7o2R5fSQ6P5R97O20UtLE785nUdK
	siuLrWiwcG354B3B1Ix8dk7ATm3FDxdZ3Ntn2XQlY6Od+pdAxcoLl29kM2HKOQrZa1uRbbJvPEQNz
	6Wjaj7g6eNZTgQ/spi47Gri7xeOj8H0SYA6MHY9YmLOy0+c8Y+U80fUm71hDI5ZM3HQIn6Fh4ymKs
	HCKlfCkDPfCqNHywdULVXzRO9oQTIA3CB6ylwEyy5qB1OoEAvVunFYbqmEYzJZSA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xYyry-00000001TxD-2wcl;
	Thu, 03 Dec 2026 05:56:35 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/8] sched_ext: Mark a task enabled before ops.enable()
Date: Thu,  3 Dec 2026 13:56:12 +0900
Message-ID: <20261203045618.982539-3-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203045618.982539-1-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com>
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

scx_enable_task() sets SCX_TASK_ENABLED only after ops.enable() returns.
A task kfunc that accepts only enabled tasks, as scx_bpf_task_set_priv()
will, then refuses calls from ops.enable(). That is where a scheduler
sets up what it keeps for @p while controlling it.

Set the state before ops.enable() instead. ops.enable() can't fail, so @p
can't end up marked enabled without having been enabled. The other
SCX_TASK_ENABLED checks, in set_cpus_allowed_scx() and
reweight_task_scx(), run under the rq lock, which ops.enable() also
holds, so they can't see the earlier transition.

Suggested-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 kernel/sched/ext/ext.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index eaa68a1e9198..7e5f58f1d844 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4740,8 +4740,12 @@ static void __scx_enable_task(struct scx_sched *sch, struct task_struct *p)
 
 void scx_enable_task(struct scx_sched *sch, struct task_struct *p)
 {
-	__scx_enable_task(sch, p);
+	/*
+	 * Task kfuncs must recognize @p as enabled from ops.enable() on. Setting
+	 * the state before ops.enable() is safe because it can't fail.
+	 */
 	scx_set_task_state(p, SCX_TASK_ENABLED);
+	__scx_enable_task(sch, p);
 }
 
 /**
-- 
2.56.1

