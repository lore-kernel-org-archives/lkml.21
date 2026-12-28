Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426020;
	b=aFUlJV/6tOSJ0AXApdoj2JM+CHKpVmxS3UpHEnKFACEROeLFdXqma2Eki4ixhpDI1vqC
	 imEuvXoGVf2SJZebSkBeeRuj0iiwX3a0y56oaea+/+1U15pGFsNuf3pfjoMAGwGTD/h2b
	 m6QSUNWUNoS9NA5B24O0Ljr6hN+Rr+IC7LuVX57A7kTiftE7wNHEaL5TTLq6F1rdZ2AlM
	 H2LyCcQcHXyBBrccMtGctEELViDYhHnphFK/6tPAmnBRt2s3ju4TmJ/O/vedNikvksxsk
	 QU3+3qwZa40HhM4NxqEMe3fLZUEXl2N1IipxQVo38L2hm7d2ywTr+g/PKh9Z58xI0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
	b=ZksehF8VJSBynKosUdJXrh8CH1u4pnQjh3kNJRCaMK+qDJsZskB7vh8cXArJDVqDsPzo
	 edpsKElDStemZJSkxjaRajUZoWIEYiHltWJMjAKweUqONHe1yTo5qsg/7jcW2l+qZW+dh
	 wEzPQOOj8YTVIBCqHor7f0vaGLa5Y1tDb5xwn5qCftHmW8tdAasrBzZYMW3g/sObx/dZF
	 wr++ucob9nO3TantPPvd+d7v0bmdiLH1XCzlDTw0OqZkCtpy4Yyt1MHB+n1BPLxUvKtJ7
	 av7c9PKaFjWKmB1PuYwALYxkcTnB3bVJjfbsnKKOOAzzZDO63gpPQy4/+pjBdND1GrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e97Gi5j3;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD8B606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD8B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e97Gi5j3
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f77259413aso24853805ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426019; x=1799030819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
        b=e97Gi5j3W1N38YM1qIBe5OKdBFfCxT0PBL5//VaWh2BADrpEDf4ksbIcFrFkbXHciE
         E2lpmRCLDs9SnOtjKsi6wBT/TBAt/6MmWC92hiwHki9kJtiwQB0fojIx2fdtZI3uUzym
         nEiU4enqrFwmVE9nj2CrsDdZLSXv0QKMPWhdvO2HH9Sytkw1TkutobDANb+aUqnBrunf
         V/OGT8nC3ifTWbV6V6rWeHC026FT3wa1NIVoXeVkp0V1sIhMUmk7cAFIv14jNNNfZ89G
         Qqwx7k1x9R/CTNNu+MPuToDwF17oaiUrTI1nmla+v+19EEaiLwdRiNiWDxEXKJGLWnG4
         wWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426019; x=1799030819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
        b=WNNivditLGPRzJYV4sZyaYlZsaCN5YUNM+Ah+ZAR3uovnpmMyntLu2dpMoVfAPbGzP
         ZBzQ8mPInyfB9Roy//IEoKD00976V5P+YmCYhHNjr8o68VTVvJcU1YxCEg0v09A645dH
         lYwvflq/tq3wKrFwhLBuHiaokjyADB6LnnQ4WaEU3lJ+sFdSm6cUWrXxw1o48C1xd5wf
         zTZN4xjREPr7eJGQQUkf+8vHfaFDGrIWeAYRnVciM4u8fhO/AmjpPkCsfPbcx9qUIIJl
         4p9HID3+Qny3s06lUStgDaKdyBpzUeo6kCa3ejVlYWXkXZQ8fCk5Q4PSZpC/ENdr0XuV
         22/g==
X-Forwarded-Encrypted: i=1; AL+hErEBYYIujKTni5wlR2neR/+LY9VjCa8KMf0GOPO0kvq4qA+saSEGgbA1GKVQPCTSZLYJxsbLmG8flOUZ0ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS4yaB0FeU9mIzQgn9B78esZNUVWPhIVMZFgc0CmWe318hQ7ux
	K4OGC+dip+El0RD+QnkH1gYu4WJop1VCy44m6pY729tgdGab3ss4QSozQelFK6AtCUk=
X-Gm-Gg: AZFdTZdEzi59vbnWgiuY3R6T0CF7VYGMHteu5pDWQ5YG0CWz+C6ldW4iZHksNnJF1gD
	tSD+Ly67UEoGOhSNd4r5oJdfU78vIPUPrP8PRxWpEwbS+RJdj3ytkfweKZU7wtbCAbHku8oKChj
	F1uXhziYs41mn4qcgQxwpIpchJMFXh8W4LcDVRlfWrDnN4dpLSJZdz50oAqRaW4i2+F3/ppI3+W
	LhE41LowlVuBK9jS24ONsNn3oipnbSoqx9Ezs3jJQPJJ1arwEeX2fbYwVs5J28HH1XUhmgBuhDh
	QuPA35AEeK+vy0g0+4OJeD3eLLH5iQjK3Zv+s7dYkON3g1dwHKtqc+VYhcHERCVQnR8H0Q5j0cl
	/3hsQ8OElcXJeVtpQGV6d14M9qCZbNOplFzMF25SOhDo1Abl/UqSBA1Zt8lMKL3IaXaE0yANsUm
	kxa8m7yC+vUzzmxotS/uScLVZtdKSI8H9F9MKvV2Fa6o+0M2/sDDL3ZYQmvWWVC82G4ofpvwNIr
	/PWgbp5HhOI5tyj1+oapRnOkU60b7LhcRJeSA55LEMb0Abu8Uoc331mgIjlQNYBVq5QCjFgi+j6
	MZJwrGqccqebCstvZot83yNGC/n3bMdTQ+O4KRjKSUryySbhQ4r5Q0eBwT5oDnoSPSmqJ7/icfI
	emyOIFFHPZewomQ==
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr141060135ad.3.1798426019365;
        Sun, 27 Dec 2026 18:46:59 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:58 -0800 (PST)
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
Subject: [PATCH 2/5] riscv: fpu: Avoid extra FS writes in kernel_fpu_begin/end()
Date: Mon, 28 Dec 2026 10:46:30 +0800
Message-Id: <20261228024633.96310-3-cuiyunhui@bytedance.com>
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

Kernel FP use needs FS enabled between kernel_fpu_begin() and
kernel_fpu_end(). The user FP save and restore helpers each turn FS
on and off.

Enable FS before saving dirty user state and leave it enabled
through the restore at kernel_fpu_end(). This cuts FS writes from
six to two with dirty user FP state and from four to two with clean
user FP state.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h  |  3 +++
 arch/riscv/kernel/fpu.S             | 15 +++++++++++++++
 arch/riscv/kernel/kernel_mode_fpu.c | 18 ++++++++++++++----
 3 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..ee3268e845581 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -19,6 +19,9 @@
 #ifdef CONFIG_FPU
 extern void __fstate_save(struct task_struct *save_to);
 extern void __fstate_restore(struct task_struct *restore_from);
+/* These two helpers expect FS to be enabled by the caller. */
+void __fstate_save_fs_on(struct task_struct *save_to);
+void __fstate_restore_fs_on(struct task_struct *restore_from);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index ae82214ac7a15..9856c50a7dc39 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -117,6 +117,21 @@ SYM_FUNC_START(__fstate_restore)
 	ret
 SYM_FUNC_END(__fstate_restore)
 
+SYM_FUNC_START(__fstate_save_fs_on)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	fstate_save_regs
+	ret
+SYM_FUNC_END(__fstate_save_fs_on)
+
+SYM_FUNC_START(__fstate_restore_fs_on)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	fstate_restore_regs
+	ret
+SYM_FUNC_END(__fstate_restore_fs_on)
+
 #define get_f32(which) fmv.x.s a0, which; j 2f
 #define put_f32(which) fmv.s.x which, a1; j 2f
 #if __riscv_xlen == 64
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index 03d847fbfcf68..e47ed72677b3e 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -13,16 +13,26 @@
 
 void kernel_fpu_begin(void)
 {
+	struct pt_regs *regs = task_pt_regs(current);
+
 	preempt_disable();
-	fstate_save_preempt_off(current, task_pt_regs(current));
-	csr_set(CSR_SSTATUS, SR_FS);
+	csr_set(CSR_STATUS, SR_FS);
+	if ((regs->status & SR_FS) == SR_FS_DIRTY) {
+		__fstate_save_fs_on(current);
+		__fstate_clean(regs);
+	}
 }
 EXPORT_SYMBOL_GPL(kernel_fpu_begin);
 
 void kernel_fpu_end(void)
 {
-	csr_clear(CSR_SSTATUS, SR_FS);
-	fstate_restore_preempt_off(current, task_pt_regs(current));
+	struct pt_regs *regs = task_pt_regs(current);
+
+	if ((regs->status & SR_FS) != SR_FS_OFF) {
+		__fstate_restore_fs_on(current);
+		__fstate_clean(regs);
+	}
+	csr_clear(CSR_STATUS, SR_FS);
 	preempt_enable();
 }
 EXPORT_SYMBOL_GPL(kernel_fpu_end);
-- 
2.39.2 (Apple Git-143)

