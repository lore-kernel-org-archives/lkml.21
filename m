Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013386;
	b=s0AGRGiXe0K0lSwdrOIFAgAiwvn60WsvENWUz2FTcmXa5Gu1LXjoI3h9xrzKbO/qqwCd
	 WnZw/Sqwo+XGIOLDxl0n1sIitoiyyMSVb17BgU6PrBex/pq3ZUqgCzCyJ4Zy+xt+21IqG
	 q824SRniuGaddAi/808EHfU/kdjg17j1wfEmRdrkGJ1FpDVOx59gX4wWyyCjSj3CJdV9Y
	 7GcxQN2V6plRM1TwtFE/KvvpFHxkSx43F79p8AWQTfNX2JYM3fqHKmUZu9urO2V/qjaaT
	 mP/cpbqRl4SbhfQy5BUC/d8h0lktxS1ZH8MdJ35BRbguUK5Fwh/Rz/TrlSBU8ehHm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
	b=CWbzXwtiA8Ap0DmTCm9pL1jDz1NcOQVbYbh8pTpDjYyA4fXF+T5tOKY4XoRwRV43d8j3
	 EVZ1fXYn2GfhN/MqxgXTCv4ugV/vWGC93f9cruNGHChbn6rnDQt1/MriQweqm4+rMNsaq
	 jhtP6Q9Q6U490P65JqpTPsKhiEPbZbWSCLh/QShGorq1DenHwqcpbbD8bLWozD79HEyuv
	 Z0mVzt/9NXkFx2wRDjPH1AYybArV1hn+kkSL9JB1eknuJaGcRIbT0gkv0UPAqu3cKM/8O
	 FHfIDtr658qeWtZ4BYSS/Z5Lc1n65gZbbSc4qJ6HZN2AHyDIWsiRCogbgeyhBX+1daQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBoBIk1P;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BDB606A6A6
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BDB606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBoBIk1P
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8255327a28fso1122289a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013385; x=1797618185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=DBoBIk1PHIjs2UIaT2iEpLmJ3OGjggmkITJTsoGNi0b7YnZwVZQtx119dOZ6eT/Nfe
         IiT1uk3IYYN4kmBDI/TcblhqQG0ZXDArnp8iQ79w+ijVTN8KuRum3FeYx1fijgy4TVsL
         cRX1jTq9yreRlPYVGpSoSGsdnqxLeutBSdipqkoz1rxb6r1n/etGDMab6gzWMDCeMMwL
         3BAe8BXGQ4BInzCUcDfZLakfJJa8hMO7clc6wY1+v4uIBNjXXUohLG0v27zepZfUKuoz
         CsHzzOTyeMf5HuZzlRP0r5Op/WPpp4PSZp4nQyXgJtne/hE+6up6sxpHCBnliZCWXaHz
         0gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013385; x=1797618185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=UqDUJvOmRbrhVF/tSv9/ZIg3TAanVz5x4KdOnYn9KaZ2ofbayQDiLVLeSFkE7gDeNf
         R5/H7CfibtsRGy7NucOSS+yARn0507ebb1Ckqv90H217MIw0hUHC1Jr02LsIUgKnQGdP
         tt0VZ8HNRKCcYX7morjM6EJbE15QSD/7SFndJ6P2cQJXW2mDuzMXy2zpJkHmuYVUlgW+
         +IlnJTtJFJLTXt8i6GubTAXf+3wKY6i1a+bAaI3JJgvsrNm1mGs+hMMRTD2cBkG7QwIq
         s7a598tetrr8vnX4K7eDLA1ocPIAw/BX+xaRK6P5DOvtxflbavvJemMqPf1MD0Lr/Nyf
         f7YQ==
X-Forwarded-Encrypted: i=1; AL+hErGgWvEZEEtJ/ATxCHeWgcI6mI+c7rKepO05fVm1cro1bGlXX0oELpM2jeDOkI6ZPk9T8rX4wxZUHJTFsE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DynoBBayv6x4TRz/Peobxve9jL4i6WjDC/83qxHhN3razsftb
	CmmELpSjJ2/f6K3FRX2B68Op1mGQCF813A30bEJa4j+VWlSTnZghF7xq2ddYi1hdnHKtzjCAWU3
	2QvtfHUgwrZONxPoRCsmuiu6cog==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9ce:2f72:b1ea])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d1:b0:4ef:2584:78a3 with SMTP id 5614622812f47-57fc62a02e0mr4642653b6e.52.1797013384459;
 Fri, 11 Dec 2026 10:23:04 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:26 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-20-coltonlewis@google.com>
Subject: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to
 resync filters in process context
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, kvm_vcpu_pmu_resync_el0() only scheduled
KVM_REQ_RESYNC_PMU_EL0 when called from interrupt context (such as an
IPI reprogramming host perf events). When perf_pmu_resched_update() is
invoked synchronously from process context during vCPU load/put to
reschedule host events around guest-reserved counters,
armv8pmu_enable_event() calls kvm_set_pmu_events() and
kvm_vcpu_pmu_resync_el0() in process context.

Update kvm_vcpu_pmu_resync_el0() to call kvm_vcpu_pmu_restore_guest()
directly when not in interrupt context so that newly rescheduled host
perf events have their EL0 exclusion filters applied immediately.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 8d8cfc71408db..4967e67b63989 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!has_vhe() || !in_interrupt())
+	if (!has_vhe())
 		return;
 
 	vcpu = kvm_get_running_vcpu();
 	if (!vcpu)
 		return;
 
-	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	if (in_interrupt())
+		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	else
+		kvm_vcpu_pmu_restore_guest(vcpu);
 }
 
 void kvm_host_pmu_init(struct arm_pmu *pmu)
-- 
2.56.1.987.g2ec0ab4260-goog

