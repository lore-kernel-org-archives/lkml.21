Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049896;
	b=grIukneYpYlIdG73YRxUieIudz2UAw4OYYA9LQ0xHbKZkOHEw1VVDoFFJz96BAzDtuUF
	 qClxvZimft+3olkyCmkGRIw3e8suTvMdfNd8Svs74gEBesEZJlMxZCWj898+PVksLcNoe
	 pmL0KpApl2OSF/1gt4CSHTz/ruVNgigXAeGxWYkyzN/jcYkRURUnLIocBQylsHOVaFUf+
	 5aAHyEPwji1VceMK0EOgdala9k+djeouT7KDJYcYM8u3gG1hG7XvP9FdyMbABISIK4l+k
	 reEl4zIwzs54AWlahK16xYU4XF19STBM7tZiayPykGc5WnYJ1th6mRPC+3i6B9iwJNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049896;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AQB9wvgms8LvyTN8VI7p6uv2E6uY901LwtAWj6AZD/s=;
	b=wOU+UDuUENHIR0FX0/SA1y4s5xs1mbaZcM/OHLkrPv5Xug0bLKh4y3s4AbjubUhE+jAn
	 SuTnSKbGBfYzVi7j5Yx8aASa0zE3NtBtTCw2z7oH8GZKhXQaExEDY6P18oCHTAK+9HAkT
	 eCG817giT7B9CSvrzt2bLnbaZeounr2mUVTQzy6pjc21OFhrrfHCkYnqPXtFy7gRaGndh
	 P9aRnn9lpj79h1LNvdkZ+d/rT6gDbT4pu+4JXAznZUjfUmxkcXg9+KEvRH986KS5ZpU4v
	 MtaLexGJcxqGC6hcZMM6RRBSMdLfjeqlvnTJWN+ecbMDgGPUsFxXJtrHNabG0WZ4Xqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bHrYnq+p;
	arc=none smtp.remote-ip=91.218.175.179
Received: from mta0.migadu.com (out-179.mta0.migadu.com [91.218.175.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784AA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bHrYnq+p
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oeIgjs+yyViHvM0NutvhCsjXCGtyx4iAL/JM+mjzYq4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049893; v=1; x=1796654693;
 b=bHrYnq+plWTqzC28kjQ9C+LyMrmQfprZS0ZcgxP7YKAc5s0hW25uDvd9jdyQnE7UUXy7BKoI
 AuzDhCkzPRmH1jVrJYPLx68A4uTzdIDV99Dnbovt0cdyB4uBxLb4+m4xEZhXUyLC4sxxzfwNsrG
 XNtMwPQL+OWYM5nAANRHjLiI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f9c6d3c09d104fca;
	Mon, 30 Nov 2026 14:44:53 +0000
X-Mizu-Trace-ID: f9c6d3c09d104fca
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] KVM: arm64: Don't run a protected vCPU that was caught in AArch32
Date: Mon, 30 Nov 2026 14:44:38 +0000
Message-ID: <20261130144438.3176276-4-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130144438.3176276-1-fuad.tabba@linux.dev>
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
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

When a protected vCPU exits to EL2 in AArch32, EL2 fails the run and
clears VCPU_INITIALIZED on its copy of the vCPU to make the vCPU
invalid, but EL2 never reads that flag. The host's copy of the flag
remains set, so the next KVM_RUN runs the vCPU again.

Don't run a vCPU whose flag EL2 has cleared. pkvm_filter_vcpu_ioctl()
rejects KVM_ARM_VCPU_INIT for a protected vCPU that has run, so reword
the comment in fixup_guest_exit().

Fixes: be66e67f17509 ("KVM: arm64: Use the pKVM hyp vCPU structure in handle___kvm_vcpu_run()")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 4 ++++
 arch/arm64/kvm/hyp/nvhe/switch.c   | 7 +++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 179d7c8277b88..19509d460e06e 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -924,6 +924,10 @@ DEFINE_KVM_HOST_HCALL(int, __kvm_vcpu_run, struct kvm_vcpu __kern *, vcpu)
 		if (unlikely(system_supports_sme() && read_sysreg_s(SYS_SVCR)))
 			return ret;
 
+		/* Cleared by fixup_guest_exit() for a protected vCPU caught in AArch32. */
+		if (unlikely(!kvm_vcpu_initialized(&hyp_vcpu->vcpu)))
+			return ret;
+
 		/*
 		 * ON has a single writer, pkvm_reset_vcpu() on this CPU, so
 		 * READ_ONCE suffices. ON_PENDING takes the reset; -ECANCELED
diff --git a/arch/arm64/kvm/hyp/nvhe/switch.c b/arch/arm64/kvm/hyp/nvhe/switch.c
index 89fb9dd351ad5..b69295f8c122d 100644
--- a/arch/arm64/kvm/hyp/nvhe/switch.c
+++ b/arch/arm64/kvm/hyp/nvhe/switch.c
@@ -262,10 +262,9 @@ static inline bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	if (unlikely(vcpu_is_protected(vcpu) && vcpu_mode_is_32bit(vcpu))) {
 		/*
 		 * As we have caught the guest red-handed, decide that it isn't
-		 * fit for purpose anymore by making the vcpu invalid. The VMM
-		 * can try and fix it by re-initializing the vcpu with
-		 * KVM_ARM_VCPU_INIT, however, this is likely not possible for
-		 * protected VMs.
+		 * fit for purpose anymore by making the vcpu invalid. EL2
+		 * can't run it again, and a protected vcpu that has run
+		 * can't be re-initialized with KVM_ARM_VCPU_INIT.
 		 */
 		vcpu_clear_flag(vcpu, VCPU_INITIALIZED);
 		*exit_code &= BIT(ARM_EXIT_WITH_SERROR_BIT);
-- 
2.47.3

