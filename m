Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049891;
	b=I35jWsXqlFt8XYDHmsN8KprRTqhYvFt/RJpsC0+ZFB5bX81ZRhjjjH+LRjNOfAbIl3eG
	 dv1f6nXXM+haL8OPFUjhlEV8MAVl73Ds38kDZ6tzOJFUxI60x0isRSG7tvYUoIeeRTaL+
	 KzWmTQ9W0VNYj3AqTJqw6oakS4EtyTwg2Yt3f1X4BX68J0aGXmVB6G1Hv2Y0Ft+3W2eGG
	 Pyz3CRdoLjyLicnD1JgiC92PvWuTS0OyRgtJWTz7AlvypoOkVgLOMxy8a5NFFy6hJ6+LL
	 XDh3tRoXHlWDcoYLtEBD1J4ctYbjyTWNevleGiVRYckUv8M8Rpt90BqOnpI0Kjulbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049891;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biSxu4ULM/t49ga1muS9dZcPIKSx6yOVTzXVj2wApv4=;
	b=2/GZc0p062y5d3MT/w4cL5+cZAlIZPduyDhBZ37v53l5UQN9bMUFnY25pZm3mCDJaJH+
	 hMLKOsiecyr+THgT1l/1mD0qZ6aqKgiEDQbnzCWiYYNEvN4q6X5VzujKZLrNPphraCW5w
	 WiKP6Tj6TFtmu8JQYSGp8Jj3/9uVUeAOnfldn1sihO7tuY+WE1VN7IkslTyzu/hbD2OiV
	 rtDbcP1Cs3pddSBwlxuf1XcxzfjBbFKFQK4fcTttjLKia406MrWtSKges8d6+8s+bIgwa
	 RS0mzx6gczsSvgYMx4wcDFcsLS0qfHSEQ53DKNeQB5zJW+ejl+R5qNQIFg/RWcFZrMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPl2bUQ1;
	arc=none smtp.remote-ip=91.218.175.172
Received: from mta0.migadu.com (out-172.mta0.migadu.com [91.218.175.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ABF606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01ABF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPl2bUQ1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ieYUncoazgYkbmTajp+gQDXx732LHVBBFKdfYc9QhsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049889; v=1; x=1796654689;
 b=vPl2bUQ1cPjqdfgROz+3F0y4m9IGPbq/BTk1znLyvMI3WXjXpho2PiPeVmcBGCnQ7avQ8Tc6
 pD1qRJ+WAIHsMqvjU8ItYeH02td3GckZlcVa2MPakBzkW4ImZaukbSeF4Dzd9wPeV+4xOz/OReG
 skb7dLoV+vOrvHOw8JPNdNDY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 94f124df1e84f11b;
	Mon, 30 Nov 2026 14:44:48 +0000
X-Mizu-Trace-ID: 94f124df1e84f11b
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
Subject: [PATCH 2/3] KVM: arm64: Reject KVM_RUN on a vCPU that's no longer initialized
Date: Mon, 30 Nov 2026 14:44:37 +0000
Message-ID: <20261130144438.3176276-3-fuad.tabba@linux.dev>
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

KVM_RUN returns -ENOEXEC on a vCPU that isn't initialized. The check was
there in kvm_arch_vcpu_ioctl_run() until commit b5aa368abfbf4 ("KVM: arm64:
Merge kvm_arch_vcpu_run_pid_change() and kvm_vcpu_first_run_init()")
moved it to kvm_arch_vcpu_run_pid_change(), which is called only when
the thread issuing KVM_RUN changes. However, KVM clears VCPU_INITIALIZED
on a vCPU that enters a disallowed AArch32 mode, and still runs it on
the next KVM_RUN from the same thread.

Restore the check in kvm_arch_vcpu_ioctl_run(). Keep the one in
kvm_arch_vcpu_run_pid_change(), which also prepares a vCPU for its
first run.

Fixes: b5aa368abfbf4 ("KVM: arm64: Merge kvm_arch_vcpu_run_pid_change() and kvm_vcpu_first_run_init()")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index cfaaadd97233f..6c2d3811f2814 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1417,6 +1417,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	struct kvm_run *run = vcpu->run;
 	int ret;
 
+	if (unlikely(!kvm_vcpu_initialized(vcpu)))
+		return -ENOEXEC;
+
 	if (run->exit_reason == KVM_EXIT_MMIO) {
 		ret = kvm_handle_mmio_return(vcpu);
 		if (ret <= 0)
-- 
2.47.3

