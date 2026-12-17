Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515848;
	b=Jwvt9qBKbAfbvF2ahoi1bIB6TJjbtDe7YqQd/vrKZNabqtMKZhuiIxEI32XU8QO0jty/
	 UNkd6WQq3RP424fLyVzRWLXmalNZlYYWRGeFwYoLs+SzS7G6RgYPcqzuj6v2XfFcxQjtU
	 ply14azO4joTpuDcTrqyNYIqVYkZp3q9TIQod+3QY4Vug2WbrpJdUkMDXCpEGWhpOGgLz
	 Myahq/C7Kc3HyCAfJfEHBS+vkkaBKUqm5Qag2VKV+5oy/vjUrBxbjPg82jRu6sjJUV052
	 i1mQUqatFSNEdmh9jWysVHgLcRimXxf339hNbs2l2gByn6rbpx1w4DsXR7HcsF7lo5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EbZij3X03f+oPwUn1J5UoOVjsGEKKjOP2zJxWAgX+v8=;
	b=3COwExyqiXLfp/pdV/IWu4U3PiyMCl7i9K3m5lQb43v4zSQE/nB3ZEM0ZtKiwfrZ0LT+
	 NNy3mHxgqCWcvUBstzEhh/7rkM7Fjnwg93FWCli6lkLm5eutv3iIjUe9o8fIZisv5XY0B
	 2l7GRFcX3Y/2gWeah97Pmd2j7bUHUpE21mj5LSpqvr/m93a9cgusYPYZYQYqZaHd92tuN
	 n4GqF2YAEyBdfcu3kIzTGtB27/NlJp9gHQgf9ToXyPEHzVhxfaXUDMGLKTv8+OrJRFMYT
	 QURjb79T6aFiOzyUlFuhIdW4Hm34I8gddMnjs4VybnrY0R9QIhKNW4ogz6o34T29Zng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F0/IIGN0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925DF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0/IIGN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCAF1F00936;
	Thu, 17 Dec 2026 13:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515848;
	bh=EbZij3X03f+oPwUn1J5UoOVjsGEKKjOP2zJxWAgX+v8=;
	h=From:To:Cc:Subject:Date;
	b=F0/IIGN0RllFzUoz+MMxyd1CXoZngGSTeBfROj/EWnfDgGuWWyEL3YNQmldJIznAT
	 3QRNnI2xYTL8nAr/Rn8Z5MFs2V3TGfBl3ZTtkb48Jq/lRPubAteYuhfUjc7+N0a/aA
	 fUoiW02z8DWIgDiyOUV0t3v5vWIVKdlCmj4WaU+kJe6FCyZ6l2L5zhXnw/x5/cNEiK
	 dY13lOOXSmx/Sv+sUe78SP+McB46BVY0bT+A3I1xmZsBlfP7WHaYFJnS+HzCtUrm2N
	 2wENCa/uNtI2s5JbU3fUyGD5DGp5pT4qqEGs6Kf4I1JwfB3Mz2y7BuycFOe3CEURzX
	 BVRBXa31TZ20A==
From: Jisheng Zhang <jszhang@kernel.org>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] riscv: skip sstatus CSR writes during ctxt switch when SR_SUM is clear
Date: Thu, 17 Dec 2026 21:37:00 +0800
Message-ID: <20261217133700.21862-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

Modifying supervisor CSR registers introduces pipeline stalls and
execution overhead. In the vast majority of Linux context switches,
tasks execute with the SR_SUM (Supervisor User Memory access) bit
disabled.

Optimize __switch_to by adding inline conditional checks for both the
save and restore legs. By testing the isolated SR_SUM bit before
execution, we can entirely bypass costly csrrc and csrs instructions
for typical tasks, avoiding unnecessary CSR writes and their
associated pipeline serialization overhead.

Tested below cmd on TH1520 Lichee Pi4A:
./perf bench sched pipe -l 1000000

Before the patch:
56587 ops/sec

After the patch:
57489 ops/sec

Improved by 1.59%

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 arch/riscv/kernel/entry.S | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a..4afeff82a01f 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -443,17 +443,23 @@ SYM_FUNC_START(__switch_to)
 	REG_S s10, TASK_THREAD_S10_RA(a3)
 	REG_S s11, TASK_THREAD_S11_RA(a3)
 
-	/* Save and clear the user space access flag. */
+	/* Save and clear the user space access flag if set */
+	csrr  s0, CSR_STATUS
 	li    s1, SR_SUM
-	csrrc s0, CSR_STATUS, s1
+	and   s0, s0, s1
+	beqz  s0, 1f
+	csrc  CSR_STATUS, s1
+1:
 	REG_S s0, TASK_THREAD_SUM_RA(a3)
 
 	/* Save the kernel shadow call stack pointer */
 	scs_save_current
 	/* Restore context from next->thread */
 	REG_L s0,  TASK_THREAD_SUM_RA(a4)
-	and   s0,  s0, s1
+	/* Restore user space access flag if set */
+	beqz  s0, 2f
 	csrs  CSR_STATUS, s0
+2:
 	REG_L ra,  TASK_THREAD_RA_RA(a4)
 	REG_L sp,  TASK_THREAD_SP_RA(a4)
 	REG_L s0,  TASK_THREAD_S0_RA(a4)
-- 
2.55.0

