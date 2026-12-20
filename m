Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775657;
	b=Wf1CQvXg+oyuf0YWAydslxuL4xaXJaupx6VZiQDvaoXUU04J1rG1uRfm/PSoqIPvL53j
	 rykamTlcyNW8C5tNXoEhE8n4QAQKHXscHWH0IzBrmMwUmHYxgFvVFEvD1vMujmIBo2oKE
	 7EJlWVIfFZmPP2P9yJhn/Mq3kzs1M+URWn8msmvDAv8DrwfVoaZ2Chp1Vye4uVAvTkKxM
	 SWyYn235nfCxeMujGsyFj1UGA5WZcnmMp7e9vUrw5lFeZiZ4rfDtygAJnL/+waMYBPZMi
	 FPOJXprbr829axiWodsT81vAi30ocZdafEmIku41F+u/qtN/xRSKRyNS3BUwrGQjGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+XMClARiXSw25dwz1cS+N3OZ1HHifsmx/nJF56RCwD8=;
	b=PIU/JdIGR+b0i7rAsRCxhS9Qt8obZpAH7haoSOvyDw5E8tF08pMW+e8a56wR8Xh2taJi
	 Q8XQYaepzavUQoCXlRB1Rgo6likDFVsP+27c2pRy+9yAN2cj2km4kw48oCyk7N3TIekTw
	 u3WKngiWjVoMrJJB0iIyCZJljUEvEoSlCrtdmvitG86gX7+RRiviZEbBJJEOVFgpTeVIQ
	 b57Q76C73iZEIZQU+4xp9G1PIULjj4kVPIermM/f4zgl1wjSlTWTZvEeHfWoJc7jmBaxc
	 6CKMWLiNdofwUaboccGnxM4Kcc6N1odvra7KUQyVZyD3Izh2Mjh7J12oTaiFeiw7jmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVmiGJTM;
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357F0606A68E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357F0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVmiGJTM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZmyzGvAJfUw1FyM6/AMk3n76FZ45j/PjDz5B9UphMcA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775655; v=1; x=1798380455;
 b=PVmiGJTMyf6TKHKd5zwTcG2wLlxVrH3/pSWAWvB0KVe11hV8rmLKhyeRafVvtRbAk7iJ2LOu
 4yWqvtIEUnrS2sP712pmcOkyc/jSnFlhh2TSTdfSjM6vHyYvacJ7cFf5DxpB+HmosRQYgO0n7HP
 VBFa0SL5vg3LiJ+RxkLhbcWc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 744ee17a3459a294;
	Sun, 20 Dec 2026 14:07:35 +0000
X-Mizu-Trace-ID: 744ee17a3459a294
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
Subject: [PATCH 3/7] RISCV: KVM: add vcpu_post_init hook for SBI extensions
Date: Sun, 20 Dec 2026 15:07:21 +0100
Message-ID: <20261220140727.1258131-4-clement.leger@linux.dev>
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

The SBI extension framework walks the sbi_ext[] table to call the
per-vCPU hooks, but it has no hook for the point where the vCPU
configuration is frozen at the first run.

Add an optional vcpu_post_init hook, called from
kvm_riscv_vcpu_config_ran_once() after kvm_riscv_vcpu_sbi_validate(),
when the ISA and the SBI extension state can no longer change.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h |  7 +++++++
 arch/riscv/kvm/vcpu_config.c          |  1 +
 arch/riscv/kvm/vcpu_sbi.c             | 12 ++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index f8ef52589b34..74ea4b0d8e92 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -65,6 +65,12 @@ struct kvm_vcpu_sbi_extension {
 	/* Allow the extension to correct its parameters before the first run */
 	void (*validate)(struct kvm_vcpu *vcpu);
 
+	/*
+	 * Called once at the first run, when the vcpu configuration (ISA,
+	 * SBI extension state) is frozen and cannot change anymore.
+	 */
+	void (*vcpu_post_init)(struct kvm_vcpu *vcpu);
+
 	/*
 	 * Global init/exit functions called once during KVM init/teardown.
 	 * These might be used if the SBI extensions need to allocate or
@@ -115,6 +121,7 @@ void kvm_riscv_vcpu_sbi_init(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_deinit(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_reset(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vcpu);
+void kvm_riscv_vcpu_sbi_post_init(struct kvm_vcpu *vcpu);
 int kvm_riscv_sbi_ext_init(void);
 void kvm_riscv_sbi_ext_exit(void);
 int kvm_riscv_sbi_ext_init_vm(struct kvm *kvm);
diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
index 9b8e4f1f12f4..1b86a7d9318a 100644
--- a/arch/riscv/kvm/vcpu_config.c
+++ b/arch/riscv/kvm/vcpu_config.c
@@ -71,6 +71,7 @@ void kvm_riscv_vcpu_config_ran_once(struct kvm_vcpu *vcpu)
 		cfg->hedeleg &= ~BIT(EXC_BREAKPOINT);
 
 	kvm_riscv_vcpu_sbi_validate(vcpu);
+	kvm_riscv_vcpu_sbi_post_init(vcpu);
 }
 
 void kvm_riscv_vcpu_config_load(struct kvm_vcpu *vcpu)
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 6de246d22398..5c065fa701e2 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -754,6 +754,18 @@ void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vcpu)
 	}
 }
 
+void kvm_riscv_vcpu_sbi_post_init(struct kvm_vcpu *vcpu)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(sbi_ext); i++) {
+		const struct kvm_vcpu_sbi_extension *ext = sbi_ext[i].ext_ptr;
+
+		if (ext->vcpu_post_init)
+			ext->vcpu_post_init(vcpu);
+	}
+}
+
 int kvm_riscv_sbi_ext_init(void)
 {
 	int i, ret;
-- 
2.55.0

