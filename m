Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426026;
	b=tYvWZmtgsrNLR+fYl2C6iMug9TCOMrZ4j4+Qhlm0qSh+XkJ1dGSug/Z/SR+Qo8aLzRhC
	 aPUjB7A5bWeu+QucwIQA6RG6njDnCPPzjCD81SaUbVbot8BXM85X7Bgj2G2dYlx0zjfmn
	 SiCfpegE1jdrfZkSTJURg4A0GJp6YeFkpPnLxH5fG4tHhKKhFfDmPGFAEN0Pmv15IwHVt
	 4+xbrW1Byj0RDUmN5IutfzxJIdkutAYAr3dHQTqWipNrhVLuxkJGkSeWp1ejnqt0s3otQ
	 f+9/7bnGbzikxrQkz/oif/c54a4VqnwFeWPBhDwr2THRL5S5WA8z8MYachuYbvWkKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
	b=KkXPiOJpJP4O3TOzMpjWiTVG3KK2vx6EqypaOMkp2Y+S756I6RNWcHTqs8Kj7DOP9yVS
	 jSYZNWtTKgOrAWCksfxT82wRtHpET8/UMttR/ksaFmBarWOsg4uBt3jMPuumdtQAxHJBk
	 +uhc2nQwBPrWVPN6LM7O53/AJtC/f2LkBhXfQDUNTxavtVMjZo6GS8nnxgVCqU27ZkIGG
	 B5HprwwTjGFHBhMUQYtUZOXUtGqwPfQKmKL+D4Ota96lCAPplLsYIci0GtIGowsJ9cD/Q
	 r7QFIl5491nhqfczj9wObVtD64kPCJA97rfhIL4D/u7jez0roDQ3LMMJBjSSpfiiMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=M9dVkJMQ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297A2606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297A2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=M9dVkJMQ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f76bb5e893so39334875ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426025; x=1799030825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
        b=M9dVkJMQdvh0kkghcNJ/WBh73UyzNJaw+pvON2X09ZenR0TjVDqN90ItQjpZ3q8qmN
         456dO0c2Me82QIcuFIn1gYW1vT4lMPpE7sjaZ1mPN/yCGNtUyleJCRRvlD8quTf6oJwu
         jKvO4LaCcXOSym4PC4+rbhGz+zXQykh8mZPcSrH0wk32f1/LxFUTlGJgnJAEQ295labT
         n+yBy19sPpAqmmDYM/5N4McA3PS0avO0WxpbfjI034JHhjTnIX6Nv6KH65TNoxBcAgkD
         mKCUot4fEUxfGcO1vlLBwlFjn+unUndPI5rBaYcsFkKqUXNoO2DQQQw2U8pLcBWRV1aY
         x6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426025; x=1799030825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
        b=YNDCBSB4+m2u0vqYHRjqVeNpL1P0J9LO3+K9u2g/3N6x/OS9yXzjpdATTY+a40HSz1
         ttRsEVqA2qXaMj3T2Fk2FwtHci7zU6l2no0PhCKlnDdQAn9HCdsXW7hdOlPadFxkUR77
         mDYu8xr73wPkbIxKbs5Hb8vi846hUIy3cPAUIK/mV6PbnFIK4OKzeSQMgSwKnfp1YdYd
         8QlU23b79eoQJnnkkgKBb03EI4LyTYsfrukoDXNh9UAmF8eUb4cZrvNX5kzYlLOpx+UN
         ZXdbp5d8mYHNmBP1P38Cm1bTxDK1eTthHxmiN3KWVq3zGOOCPfdjCqmmwiJeM5BjZKwy
         cSKg==
X-Forwarded-Encrypted: i=1; AL+hErGwJIGpTR5HZlgGZvc8wXM+Jkj3B+3bASsFMciH0XAdgGbOHvRX1u/2e91F73VKY43lBAnbsy5VOTrB/LU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+KKBV+xOYEQHadbD8BgCXM/U6GeBnLBkfWaClVVSBL5mYjCka
	tis5OSuhpAguEtyOPr54FCMIrEJF76er1X03EkEOBZ2tk/CDOkcOB9VAhMODX1CjZrk=
X-Gm-Gg: AZFdTZfxA6NtQt+mqYkEa1OnS0gRUJ21tWnxVQd3IqJMxYeGabmWaJRSD7Dm02ERp5u
	xGrnkOx4HQN3TRHC5msAA8hL8CYo1khvoOA1KILvfSqP3JFl8DmFt9pJ11ow22ufZOhA+fHnJzW
	PzexpZnxTXaL3JYtyby7B+7Yfg0m/lZVy30NvfanOUD/CsnkDdA1NDd3jwGHr5jfh/arSJNFsAW
	rG4v7FiYO77jWApLrxh/CgSpa5i0lKL7r7/FrMr64Z2iCkMkgtP8aunvesTDCRmTHQ8ovVexBXW
	+jgkjTirxnKYaUU/tFOW+52dzRTdS+Xpkg//sls6BtTaOAMI90wXkqQ+BVHsy9NC8NgDJqV82v1
	sVDM1TLqrJMdPnBB2eJkOJ0SBWkidDF4Oygf/1hJSpKs8bhD6Lldwpp5BDB85YnPIDWrkPqNyV/
	1/O3EvgQCWrlmKMx7iw+VDvKzWmuRts3O5KHrJ7k9zbKDzrhndo6qAqm9+aGfrgjkldzBPBoUFP
	q3+T6HeFp4GbdOjcf3HwX9v7oiGBBziCiU5s8pa4kUs7cL0/OP9o8ocNmFtgN3hh6Bb84Wjbf/O
	NGE9iAla0pxFHefBVueu1xBQBqgm2DfQ2+U9+WBFTILGNm9rEuV/NkX5a4m4R+ERZWp0bfRy3mK
	2oeydXi8/4+raZRs=
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr151848475ad.22.1798426025367;
        Sun, 27 Dec 2026 18:47:05 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:05 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 3/5] riscv: fpu: Avoid extra FS writes in __switch_to_fpu()
Date: Mon, 28 Dec 2026 10:46:31 +0800
Message-Id: <20261228024633.96310-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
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

A switch from a task with dirty FP state to one with FP enabled
saves the old state and restores the new one. Keep FS enabled
between the save and restore, reducing FS writes from four to two.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h | 18 ++++++++++++++----
 arch/riscv/kernel/fpu.S            | 13 +++++++++++++
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index ee3268e845581..9130dd02956f0 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -22,6 +22,8 @@ extern void __fstate_restore(struct task_struct *restore_from);
 /* These two helpers expect FS to be enabled by the caller. */
 void __fstate_save_fs_on(struct task_struct *save_to);
 void __fstate_restore_fs_on(struct task_struct *restore_from);
+void __fstate_save_restore(struct task_struct *prev,
+			   struct task_struct *next);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
@@ -73,11 +75,19 @@ static inline void fstate_restore(struct task_struct *task,
 static inline void __switch_to_fpu(struct task_struct *prev,
 				   struct task_struct *next)
 {
-	struct pt_regs *regs;
+	struct pt_regs *prev_regs = task_pt_regs(prev);
+	struct pt_regs *next_regs = task_pt_regs(next);
+
+	if ((prev_regs->status & SR_FS) == SR_FS_DIRTY &&
+	    (next_regs->status & SR_FS) != SR_FS_OFF) {
+		__fstate_save_restore(prev, next);
+		__fstate_clean(prev_regs);
+		__fstate_clean(next_regs);
+		return;
+	}
 
-	regs = task_pt_regs(prev);
-	fstate_save_preempt_off(prev, regs);
-	fstate_restore_preempt_off(next, task_pt_regs(next));
+	fstate_save_preempt_off(prev, prev_regs);
+	fstate_restore_preempt_off(next, next_regs);
 }
 
 static __always_inline bool has_fpu(void)
diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index 9856c50a7dc39..bf859e2907f41 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -132,6 +132,19 @@ SYM_FUNC_START(__fstate_restore_fs_on)
 	ret
 SYM_FUNC_END(__fstate_restore_fs_on)
 
+SYM_FUNC_START(__fstate_save_restore)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	csrs CSR_STATUS, t1
+	fstate_save_regs
+	add a0, a1, a2
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	fstate_restore_regs
+	csrc CSR_STATUS, t1
+	ret
+SYM_FUNC_END(__fstate_save_restore)
+
 #define get_f32(which) fmv.x.s a0, which; j 2f
 #define put_f32(which) fmv.s.x which, a1; j 2f
 #if __riscv_xlen == 64
-- 
2.39.2 (Apple Git-143)

