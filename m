Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036352;
	b=Oj8H8+Bhfck1gkokTL/8HZ8F53DbjLtJayNWgDznmFt7JDGe6PfUCdCG8l5GKPDzcKBF
	 ++YSBu4+hUlwfh+O5PzkJMEgM672trbGaLLp6M+/iZMOa3UZ9MAdGiuPR7C8Aw5NT4mFT
	 ig7s/SiV01kVmO14fVGz0cmYIvrhTWz7MmLvgCp+3qfP0tIwXade6ggu93oZYfl/lfZfR
	 8cHBTIMoFbmdE1h6xGrnhqk3QI16h/NU8dZo4SdKioXJx4cZUzTgmpTo5RlsHtxK/ys5y
	 QqStSU9wNrKonOStIWdJ7+xR7iF8F+RCVsCroT8LasLealXaKmJfNrzQEfJLq/Mo0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BMscWNQnpSQlbh4G26jx/MjYT9tW45dToIBJya+pzgA=;
	b=sOpFkO8+bhN068PjmarDh2LRaMKNNQSPlPY3+oFpMqZ8gdaY0KbK33NEYCXT7DZSkhX2
	 j5i8PStsyrakPeEKKTr22CW9UIwyqZ5slVCiL65mrr88MCDuoZZMDftDJErDLiCS5LCKy
	 TlakIYNhqYE8hzM+HiM7O6XFPUfKFWAvnfLqQHN0YBE6ncM7xb4tzkr2jqpwFdj4UpATx
	 uy9UEk9mRtHG3pQyago/vP1pFsSm1QLEkH9k//2DAPXCbMYxi2PUAPrlNSMxB2CRQxL/m
	 aiir4UuTP2an+3YcObQTpOM0W6EdAFoaSIxNYW4SOeWRIjIsgKL76HzD1vppZrL9Lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCNxSkTk;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13A7606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCNxSkTk
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f712c0186cso12318965ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036351; x=1798641151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMscWNQnpSQlbh4G26jx/MjYT9tW45dToIBJya+pzgA=;
        b=uCNxSkTkAlgxYmcjrOrmigUixIK8eQso0bnpfAaof5Rl9ZH2aMYCmpASVJdRSNKNOh
         GoMNX16DSdrQYU2WP+U8gZUaHca8+N0C8sjTlNFibtCxGDnldy0sYi3K+lrHYHZIiR8t
         Ken3DEzHMiHuPAHPKHmumyS0zvq1GV9Z0S4g9Is6rPekRmjEKH9EK8v6RObDU4sLK+Kd
         EwpZv33r4BwiEEne/lRNWaHTinpr4/Uh6OAoUtuAIEcRSH/VmzcodE/7gUht9c6h3cGD
         zTFkbV1AY6bur/eJdzTH6psyla6gqM9bqLV1gXqxzHf+gIJ2yRgU4FongUrMcFpCATCn
         cm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036351; x=1798641151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMscWNQnpSQlbh4G26jx/MjYT9tW45dToIBJya+pzgA=;
        b=RjYK1fePs10581dWhY1YwdDu7AeisoRold7QHHE+qtNAnWc8x4SWSEsftufw08CuTG
         2hg9uK7KD7u3zG91TkKmPJQE30k1EWobHm9+Xh92KcNOBrwjje3TmLZMd6qXkldUiO6F
         IuJRrfplys5l3Yrp20pkrbAP02KeQUqF5QUR6tzBODAUNMYH4T6ybQwl01sgyAqB7B8b
         8m4cw33PLDPpCEYrOz+51E8BfTQmB/ukvnOO0rZ5eNOsR+mT07nFGSQXjXE5ybIKFh/P
         eC6OMzmlL+JXGM/0fOgB2ScfkjgVOR/rTDnR3cYVTpmJO5OKRkQ2/agI4n+oP31AmD3H
         Zqaw==
X-Forwarded-Encrypted: i=1; AL+hErEMMCL0E1VOm/yWNntIt0MEVKbPGy9rBWyXRjB2LB+HZgl4pOr8f5M/iuz07mLjKYnAFxh/gQSqWjU7eEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt1swIj3ZSVsKT7viFH3Tuz89LU2jZAsB9SO5QVD4tYhgRUpr/
	j0nHSkG5Ow777FOjlpxKMiyuABTJ+SpJV1UqRfFdkR3eKRhApXPV4RQz
X-Gm-Gg: AZFdTZf43ZkbCgdn+v7HTglnfd5rXdOB3pIqHnOJtOobHu559CcQ0UF3lpI1Q29pZTJ
	26H8BxgKiuAjBgREGHchXsTv4mg8GM5GRTHjotYGEcbMRBReBzZotHdo22xIdzaYTn0Ti4/NCOj
	Ze3RzMfejDIrCLiw1/YCsJLZDSAu8EKSWNgBk+1jvwQegNDOsyQeq0RAk1IlIZGoyxDtruZmuo+
	UGxwP7LCgGhmi9Uo/tweIpGh0Hq3sqCPwxZmBooadE3aD/SkVcSVC/KMQiJ84OG1dLzsuWQUEE1
	WA6qDJfLpp1hRhV6M5LosxICZ4u0nO2rU0Eiesbnsd/0qvdF24GMisVQKKgA4K5InoIsFbQR9md
	H9dxBaG3QXhEDYk7pXWdSyn7JIUh1CKc/yG985KPW23GlWU67O6xvKNZM2NGIsDQLrkZMphw+si
	s7YgKyZdskt+fIL0cPqM8Sp/uuAJCbGr5rTyUdAa8kZilkqMguEypvtU4e6TsfTjk/GnBfvGc/5
	yJ1AOMN62RgeyRInmQ/xmEmS76jOhVLMz/WeqG0amNUl9Otz46K0w80dO94Cp10mt9BiOALJIey
	z0Ix4AmAdnQGkHjC9NgAUV8qYlKp1B3gZxs6g/jza1+hTA/bRy5eRACBCQuXRL9FW7UQSNPvQb3
	EE5fAxR/eytong8mVn9pn0avMEmZZJ2E6G+VLFhcT
X-Received: by 2002:a17:902:ea05:b0:2f7:609b:f7df with SMTP id d9443c01a7336-2f77157bca6mr52759795ad.0.1798036350919;
        Wed, 23 Dec 2026 06:32:30 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm94996075ad.54.2026.12.23.06.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:32:30 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	kbusch@kernel.org,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: Read YMM registers only after checking that AVX is usable
Date: Wed, 23 Dec 2026 23:32:06 +0900
Message-ID: <20261223143206.390740-1-holyting07@gmail.com>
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

Fetch YMM operands in x86_emulate_insn(), after the CR0, CR4.OSXSAVE and
XCR0 checks, instead of in __decode_register_operand().

KVM reads YMM registers with VMOVDQA, which takes a #UD if AVX isn't
enabled on the host.  The guest can set XCR0.YMM only if the host supports
it, i.e. the XCR0 check in x86_emulate_insn() also protects the host, but
KVM reads the registers while decoding, before that check.  As a result,
decoding a VEX.256 instruction on a host without AVX takes a #UD in the
host kernel.  And because kvm_fpu_get() disables softirqs on non-RT
kernels, the oops panics the host even with panic_on_oops=0:

  Oops: invalid opcode: 0000 [#1] SMP
  RIP: 0010:__decode_register_operand+0x2ef/0x350 [kvm]
  Kernel panic - not syncing: Fatal exception in interrupt

This affects CPUs that don't support AVX, and CPUs where the kernel
disables AVX, e.g. with gather_data_sampling=force on a CPU that doesn't
have the updated microcode.

Follow the approach used for MMX operands, which are also fetched only
once it's known to be safe.  XMM operands aren't affected, KVM reads them
with MOVDQA.

Fixes: 4cb21be4c3b0 ("KVM: x86: Add AVX support to the emulator's register fetch and writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested in VMs: without usable AVX the host panics without the patch and
survives with it (kvm_intel, and kvm_amd under QEMU TCG).  On a CPU with AVX,
the kvm-unit-tests xsave test passes and KVM selftests show no new failures.

I used an AI assistant to find the bug and to write the fix and the changelog.
I'll send a reproducer to the maintainers privately.

 arch/x86/kvm/emulate.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
index e071b1de1dac..2b07f30b9450 100644
--- a/arch/x86/kvm/emulate.c
+++ b/arch/x86/kvm/emulate.c
@@ -1086,7 +1086,6 @@ static void __decode_register_operand(struct x86_emulate_ctxt *ctxt,
 		op->type = OP_YMM;
 		op->bytes = 32;
 		op->addr.xmm = reg;
-		kvm_read_avx_reg(reg, &op->vec_val2);
 		return;
 	}
 	if (ctxt->d & (Avx|Sse)) {
@@ -5271,6 +5270,12 @@ static void fetch_possible_mmx_operand(struct operand *op)
 		kvm_read_mmx_reg(op->addr.mm, &op->mm_val);
 }
 
+static void fetch_possible_avx_operand(struct operand *op)
+{
+	if (op->type == OP_YMM)
+		kvm_read_avx_reg(op->addr.xmm, &op->vec_val2);
+}
+
 void init_decode_cache(struct x86_emulate_ctxt *ctxt)
 {
 	/* Clear fields that are set conditionally but read without a guard. */
@@ -5340,6 +5345,17 @@ int x86_emulate_insn(struct x86_emulate_ctxt *ctxt, bool check_intercepts)
 			goto done;
 		}
 
+		if (ctxt->d & Avx) {
+			/*
+			 * The host has AVX enabled if the guest does, i.e. it is
+			 * safe to access YMM registers only after checking XCR0.
+			 */
+			fetch_possible_avx_operand(&ctxt->src);
+			fetch_possible_avx_operand(&ctxt->src2);
+			if (!(ctxt->d & Mov))
+				fetch_possible_avx_operand(&ctxt->dst);
+		}
+
 		if (ctxt->d & Mmx) {
 			rc = flush_pending_x87_faults(ctxt);
 			if (rc != X86EMUL_CONTINUE)

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0

