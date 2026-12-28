Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426036;
	b=gQpTQP+EWt5LBSwFNQJKq93LjiXxM8h3MMirtX8MsUHeIXhUhm7jdW6QjOdK8ZezyYdP
	 2zROQDApn7DySJSzg1gy2vuGXS8mGtBA5CzF5prUsuy3NKF68PsHX5giYKWNuyNJBUzwe
	 VESYVI/9jAu1WSabI9yKwHfkSGVAwPkFc4HMc187ZZg4O7TnhMYmJTanRVrhmR5+l4rk4
	 r1cnFL6Ig4l/OsIJOLkeUWQX9mBIutYFF03rXHx1o016xTkpGPELGP5M8i4BKsYT99Ja9
	 bwN5okM8o+Iq/GhCf9GlcfCuCaTsYWg4GDg2xWavmn8Px+3ZlkTMG7jisN1jevigglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
	b=qFL9Uu0lWDYUdWbSEsHQ9soiE+Cg76P3/ghwg6Sy8waSD+aDQx0cH0C6wqyMmBFWc54d
	 mHRK36/PQIyUYwXDWANl5yh0ZmyyvgbO80hh/XWGgJ1KiK0fiGxuU7ly7b2mFqOIkBqDq
	 R6jJZmj0i/eAm455ogs3f4KQiy4gnXGYqB8SJE9hIGCHZW9msuiv1zv6dOUpgakUlCb6u
	 iX5JtpdnOnvcFM2C0xBovAax+6q2Ca7PKg5UsF/CfL/oxNaH8Lge41hswT2a+uuVCh0Wi
	 rPZPghehJwpAG2rlduO1aUWaCUv5fCQkJHY05Y9kuG5LyoxceuQ+C4HwNSPTMbOkk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asg4Yndt;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD74606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD74606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asg4Yndt
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7607efdb3so42867905ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426035; x=1799030835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
        b=Asg4Yndt6yvH03FvlFOVBVO6Skkc+TklJT++0rVimThSfh88Sa9NbeFukuP/3Gt4Ew
         YrpDYTbxL9UtX0mwG+gqCD+1ddrIS6hnxfTlgIlFlP0IN4lLMho45I9s5zOrxLp6LVsa
         aNk5Ey8UWHBRgwxrzIZxRtpRiPGSGFlz9pnTRazDlmwL46v20ghCYMo1EfSAfTOBYK8K
         D9kr02qj99n6GRdTj/rX4gc697ck5OqsupIVDZUPa87WyQHMz9pkngzxLPd0tgG3ZdnV
         qiEJ5oJMGsPwsX37+lUgI0Wyz4KcUZemCM5Kx56qDMu4llAnX9rLKb9QrJ5JDKcJZhfZ
         5pZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426035; x=1799030835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
        b=BDwF2kHcw5dSSyyG3XjttnEDalP1IcOolrYFwsHYIDFyiW60M4MKVk8tsaisxjtQdA
         vo/EeZz1B86mHnF4P/COogjb/f18Nt+ds1BFP8rkNWk3bgk0wdviZI8Ri+IZ903P9q8G
         9wXdyrXJSdEEMMIt4aW0499BsvdgzI9DP2QrqdBniDVzAqfVX2kPpsE9YYM6H92k1wIp
         Ww22LZhqxDB0IkttFgcQMQz5huykcY11EX59TpBYlPhK5slA8sSOYfc/3BjKrGACpAIE
         b7dgPQyEAeY2MWHw5MABiY6sh0SFmqbu2DPNmAEhSsA40+ZhvyHV3wVAQN7W95e4Dwj5
         Y5Yg==
X-Forwarded-Encrypted: i=1; AL+hErEcxiOjNt6pBQ/kuO/Jq/BZ0oC/CAhZ5/6fan+g6VDgBM9bqxHTQ13AThan2E1dr8IrpApg2V9KhJn1214=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9KZQ72dcgAJ8PGvs8yYAGrR4iA+5KYyNUMqce0NsmhtC+6Qa9
	UMEc60ft5ZT0yZYcv01Cgz4zZRsEXSY+es6EmclzjHsf4b9Ie4QhWSj8fTlfBi/JTAU=
X-Gm-Gg: AZFdTZfMwvEFjEe/chy2eM0VcU2vaA1tL7c3i5K9LFrEUz43PFJ7LoeVGkROv4V+4YB
	NQ7vn7adfdB7hWt+yOTacTpfSQLA3VlLBC46nGQYBAap5T2NuRO3mSGlxaacpq6NjvW5RdgID3g
	Bp6paYV5H1xaRkVEbcrcXZWAZXtQ8pVAVFmjT2nwKOA+OptZltkM62Ul9CIv/aQPgW9EzKpVYlD
	9sHeQFjmvQGVZEp8aG4O8I44enrI0RVrsj9g+7b9/SQ4vFdmt5gZt+fdirdO0AC19UpgZvOu/uY
	eXeNbqKLFxSVJQv9NeDT1B1s8BxOKm6/HyzK4mgYXuAXDRl2KPz686B4K99AexowQctacRnPifm
	yBEVlE9BTutmNpexYmizFVVm7luoeqtAvFQgZuKHSiGOj0JK2GUeaeVWJez/dteGXSMyA4T14//
	6jUKJuDNh6yalIrpRkzOH2URuzFzhTlwwemaIM9745Zar4LJ2SXdBReP+c3cfzWONA7Ok6w/+CY
	/dNFaKNNJe6t3RoDjL0naRBJKlpHlT16wr7caxmSCuyvwS/CNS8MbRnzzkE15mNNVKz2Zy5AjfJ
	c3137K/DSBz8JWHL8BKoOmkO94Tiix9mDwlOnrEBBMNadyycYKC1RGmNnZMGdpR+UIQXGeHqJnU
	zr6OJg97O3Di6epUckmKNOLCfwiGmm+8sRAE=
X-Received: by 2002:a17:902:d4c3:b0:2f7:296e:9fd8 with SMTP id d9443c01a7336-2f77238452dmr161777825ad.48.1798426034985;
        Sun, 27 Dec 2026 18:47:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:14 -0800 (PST)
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
Subject: [PATCH 5/5] riscv: fpu: Skip FP restore when the task still owns the registers
Date: Mon, 28 Dec 2026 10:46:33 +0800
Message-Id: <20261228024633.96310-6-cuiyunhui@bytedance.com>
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

When switching from a task with FS off to one with FP enabled, skip
the restore if the incoming task last ran on this CPU and still owns
the registers.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h  | 18 +++++++++++++-----
 arch/riscv/kernel/kernel_mode_fpu.c | 12 ++++++++++++
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 5161d23b96292..7509db44515ba 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -27,6 +27,7 @@ void __fstate_save_restore(struct task_struct *prev,
 
 void riscv_fpu_invalidate_cpu(void);
 void riscv_fpu_save_and_record(struct task_struct *task, struct pt_regs *regs);
+void riscv_fpu_restore_or_reuse(struct task_struct *task, struct pt_regs *regs);
 void riscv_fpu_invalidate_task(struct task_struct *task);
 
 static inline void __fstate_clean(struct pt_regs *regs)
@@ -91,11 +92,18 @@ static inline void __switch_to_fpu(struct task_struct *prev,
 		return;
 	}
 
-	if (prev_fs == SR_FS_DIRTY) {
-		__fstate_save_restore(prev, next);
-		__fstate_clean(prev_regs);
-		__fstate_clean(next_regs);
-		return;
+	if (unlikely(prev_fs != SR_FS_CLEAN)) {
+		if (prev_fs == SR_FS_DIRTY) {
+			__fstate_save_restore(prev, next);
+			__fstate_clean(prev_regs);
+			__fstate_clean(next_regs);
+			return;
+		}
+
+		if (prev_fs == SR_FS_OFF) {
+			riscv_fpu_restore_or_reuse(next, next_regs);
+			return;
+		}
 	}
 
 	__fstate_restore(next);
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index c172d0344ec22..31b7675359b44 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -67,6 +67,18 @@ noinline void riscv_fpu_save_and_record(struct task_struct *task,
 	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
 }
 
+noinline void riscv_fpu_restore_or_reuse(struct task_struct *task,
+					struct pt_regs *regs)
+{
+	if (READ_ONCE(*this_cpu_ptr(&riscv_fstate_owner)) == task &&
+	    fstate_task_cpu(task) == smp_processor_id())
+		return;
+
+	fstate_set_owner(NULL);
+	__fstate_restore(task);
+	__fstate_clean(regs);
+}
+
 void kernel_fpu_begin(void)
 {
 	struct pt_regs *regs = task_pt_regs(current);
-- 
2.39.2 (Apple Git-143)

