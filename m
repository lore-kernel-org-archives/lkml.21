Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775658;
	b=RkObgwWS3A7X3y3M5/T/9rEN0I8YU/YPKkpJ/5xp8Z7eNn03CTHGNhNWDwrTrQI78LiO
	 LKyfrZq6o7QWvseY/SOnYw1icYW/hSPrM1bRnZzDYy6gwM+DAaAOKA1WShlIbNklPa6ro
	 trFNNUyVUf6kQF8bBoHfPrAkbG3VnJgxbrxwQpN27gFKmE0192xznPHoXKUOFqZd0sX1c
	 1BsU/yED6JzOWLuCPxQMmP6iFtq025O8vBsnjxgqaoZ6a4fbp5QMZiv4wIeNtynDxwcC2
	 RDMn1kuS/DurdLntrhi5Fzs2gkw5dV1y/KJpSTZAGcB4XgcZdcQIAVP3dBzOnrCMFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775658;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L2udjsGMOwSaaZZFzeVwhSstwUvFJpUxdgjSLWCu4X0=;
	b=ab96oDHPPgHeQfWCyUkvqnEXtJwDggpbXFzvMcL0sZwVFxD4lHD4MmC7uVsbBLCsDgqV
	 69XpyTNiV6LW5AAbFaDrF8NEippjMSU+OEgH66n2doTMAAqLmH55rG1uCKko1T6TNixKZ
	 xQHSyU3iYG0REXR0sS/Sb4f5BnPVyvtfdjAKR98eoNtjffVhkMIUog/U1PKGSA13774tb
	 7OPYfivee+jKR1ompHoVq8c6C4wtgwepyGX+cqQtzfy54TSAEFRgvCGEhulKh150/i9MO
	 4iCU9rn77nOV75X033e7g/iZj0WRUW/OK5+hsn1LP2NSN+6kyxb3GQmQ2QgTN7/2h5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u3Tb4rzt;
	arc=none smtp.remote-ip=91.218.175.222
Received: from mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0E2606A6A0
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0E2606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u3Tb4rzt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1L5qSYnoqSkLrHDJrIRvL5V3mDA8KdubAFNFK9JZJp4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775656; v=1; x=1798380456;
 b=u3Tb4rztFeT7MKlAzYHQvS65kbkwzaROFUYBmqVfYveS1JeQ/u0DpyQVpED0V7ONBZ60duVV
 2GUmI3iex37rhLu0MXmKK/DaGSUICeiNcDzjzU/7g4VXDyTAGViVSqTeTKv8qaoCaNqiOv+HgCm
 CSa0sOxcZDnZdD4vvvPFZ+/0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 650c3c4f8e237d6c;
	Sun, 20 Dec 2026 14:07:35 +0000
X-Mizu-Trace-ID: 650c3c4f8e237d6c
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 4/7] RISCV: KVM: allow returning to guest without updating registers
Date: Sun, 20 Dec 2026 15:07:22 +0100
Message-ID: <20261220140727.1258131-5-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a skip_regs_update flag to struct kvm_vcpu_sbi_return. It lets an
extension handler resume the guest without updating sepc, a0 or a1.
This is needed for SSE which divert the execution.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h |  1 +
 arch/riscv/kvm/vcpu_sbi.c             | 10 +++++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index 74ea4b0d8e92..408a634f75f6 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -33,6 +33,7 @@ struct kvm_vcpu_sbi_return {
 	unsigned long err_val;
 	struct kvm_cpu_trap *utrap;
 	bool uexit;
+	bool skip_regs_update;
 };
 
 struct kvm_vcpu_sbi_extension {
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 5c065fa701e2..f66eac404087 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -621,10 +621,14 @@ int kvm_riscv_vcpu_sbi_ecall(struct kvm_vcpu *vcpu, struct kvm_run *run)
 
 	/*
 	 * When the SBI extension returns a Linux error code, it exits the ioctl
-	 * loop and forwards the error to userspace.
+	 * loop and forwards the error to userspace. When it sets
+	 * skip_regs_update, the guest is resumed as-is instead: keep running
+	 * the vcpu but skip the sepc/a0/a1 update.
 	 */
-	if (ret < 0) {
+	if (ret < 0 || sbi_ret.skip_regs_update) {
 		next_sepc = false;
+		if (sbi_ret.skip_regs_update)
+			ret = 1;
 		goto ecall_done;
 	}
 
@@ -650,7 +654,7 @@ int kvm_riscv_vcpu_sbi_ecall(struct kvm_vcpu *vcpu, struct kvm_run *run)
 	if (next_sepc)
 		cp->sepc += 4;
 	/* a1 should only be updated when we continue the ioctl loop */
-	if (!ext_is_v01 && ret == 1)
+	if (!ext_is_v01 && ret == 1 && !sbi_ret.skip_regs_update)
 		cp->a1 = sbi_ret.out_val;
 
 	return ret;
-- 
2.55.0

