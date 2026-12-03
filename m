Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273795;
	b=10S/tKxDo12lc4wVogUFcKkyj0sc8TN1j+a9PYaAAVd1OotC8M8Fm35rtr4laHMcruIx
	 kP8+0DyXAHZAcrVPN69CqUMdBr1HBT6VjkKc9l3QDvpFgkPtLFkPeWne8A/1MVevp0vp7
	 uKvzOX6ghmUVGSZ5Tj+teP2TqF61WnAbyC+WRzlhbPF5bMJVfMaGqmCmPzvS/xrYVhTm1
	 akkyFdQ5jytC8n2wKNtQpIf5UYJ0fnvneMlTFZBcDunvnJLuNmNnwcnafXvJBXBFHUdkq
	 5m3qjgRz69p4bQcTXp4RJJZXMKZMxS/ZyDzawAA29Y51D9xCz5D2GWIJD3HwF2vrghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273795;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gQCHs0rdAr1sbZXIxn9GgqI1hKhe7Ibi9Ng3kRQr5Sg=;
	b=O56h2yPEHbbY4NJ+mvPJH/z55jlAQn3mcTsXj/LAmt7SiQPxVuoZ3vmWwWKsmrXLbsgb
	 S3KYUK6Erqd98fZURgoiysOIdZrGrYr7YU3HjJWhjVbiCBiTxop2rlPLp6CBLVg9jVbVg
	 pZnESoBLbmNx5h0Ofw0jCR+26ko26cHcO0mehbQCD8uDJoHBXHCSobW2BL2fXtloX27Ul
	 Mxgaszl4Xe+nUcYxDFTxG9md2/4wKQ14eF0VZv+FoDHgub0IP3GNtU9Tts3h8VkZ8SuUD
	 3qSKQGoA7TYN9VBQNb9a13O+p9/l4yFw5mDKEjOPDWvgcpCf9+JS7oHTK+HyzrXqOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=d0Q5uMvm;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2898C606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2898C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=d0Q5uMvm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=gQCHs0rdAr1sbZXIxn9GgqI1hKhe7Ibi9Ng3kRQr5Sg=;
	t=1796273794; x=2111633794; b=d0Q5uMvmA/r+FVsfFYiBAHN0/A5/kViycq0Kyq9Uxpe8Txv
	oxC6iO1Y27vvJZCvzN3iYvpdzuO6e/cs5RniobD1nm7sxQhkCX+ogK+rlc+z0DUAyz/KjqOQwHfo+
	0WVdqOgGMEiSS8AzCG+b8KWAAHxOjZ2Ti8wVfU2IKsXBEPZr+V5lJPF1QuH6xHVHneGntDfwdafj+
	++bLBqgYn/kLxMIVVu5EwEC++zwdo90jVNSEqOL1W3TeYSVe5bBLIZGE+2RdD9lPoKRJ5vwksqiFl
	oY9FRU6wTI7FCMLIo/7q3g4RXjLMK4JYC6y1tP9UewJR/5i5/IBvxMIBPB3xvFFA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xYyrt-00000001Twu-2NfF;
	Thu, 03 Dec 2026 05:56:30 +0100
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
Subject: [PATCH v2 1/8] sched_ext: Reset task fields after ops.exit_task()
Date: Thu,  3 Dec 2026 13:56:11 +0900
Message-ID: <20261203045618.982539-2-changwoo@igalia.com>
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

__scx_disable_and_exit_task() resets the task fields before
ops.exit_task(). ops.exit_task() runs while @p is still on the scheduler,
so scx_bpf_task_set_dsq_vtime() accepts its writes, and they outlive the
reset. When @p moves between a parent scheduler and a sub-scheduler, the
next scheduler's ops.enable() then finds the vtime the previous one left.

Reset after ops.exit_task() instead. ops.disable() and ops.exit_task()
still see the final values, and a cancelled init now gets the reset too.

Fixes: 5771e79e461e ("sched_ext: Reset dsq_vtime and slice when a task leaves SCX")
Reported-by: Andrea Righi <arighi@nvidia.com>
Link: https://lore.kernel.org/r/aw57uMvkiKrLBBBI@gpd4
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 kernel/sched/ext/ext.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index a3cf580b0333..eaa68a1e9198 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4814,12 +4814,9 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		args.cancelled = true;
 		break;
 	case SCX_TASK_READY:
-		scx_reset_task_fields(task_rq(p), p);
 		break;
 	case SCX_TASK_ENABLED:
 		scx_disable_task(sch, p);
-		/* after ops.disable() has seen the final values */
-		scx_reset_task_fields(task_rq(p), p);
 		break;
 	default:
 		WARN_ON_ONCE(true);
@@ -4828,6 +4825,12 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 
 	if (SCX_HAS_OP(sch, exit_task))
 		SCX_CALL_OP_TASK(sch, exit_task, task_rq(p), p, &args);
+
+	/*
+	 * After ops.disable() and ops.exit_task() have seen the final values.
+	 * ops.exit_task() can still write them while @p is on @sch.
+	 */
+	scx_reset_task_fields(task_rq(p), p);
 }
 
 /*
-- 
2.56.1

