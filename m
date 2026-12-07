Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653960;
	b=dm1E73wWbsGAJEkGbxR+IwuwNPopjM3DO6gpBaNVXWgdgySXDkI5gvFfpUr2KfZe0BBA
	 Jf8+0+DTyHNAjcq8F9iaHLMXFYCPkhSjR1GyEYBty5qbWfeXP1CMnH48L/eS9I/ONf61C
	 pDQVHDW9rkBCMIVFLjIKFQu2479DvsjBuYfuTQV4Sv8Tc5zSJojXNNEc3JsvYGsnjXBrq
	 Q49cCYWZdR+gnuWv0ytcT/sHWLdPUEOiRgwxJjhoYnOTX019qg8caAmPLL/fScwcaY4m0
	 mP56LQK39y+Qf5ZbXlzgWVynKwCtv7+KSkNLLCQ0eBUnqe1PVSX04ZYUNK4GN5ZcAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
	b=lqUF+pkz8znyTn4feK3AvVo+ovt9si63vD9br90HJebcAmj4Mo0Q2W/f04ctWR2MiR5u
	 2j5Dvq3L9eIW+3z9HsQTjiIhWDY39euMwrJ9KuASdvfAeXR9bED8Uc42EqBT/v/QHi9Wc
	 HQzCp9mEh3wfsJxQx1PH6QYS8xRs+2n5Wuy0mZKQJnqN3sY83PduC892w3TYDZmDJ3nF0
	 izjEOqD0kkcVU16H1p7n5RZbeePa1yh01fAqpIfvU2/PV/UwI3TSu+ybOBggQ+CgoU1wY
	 GxSUtR1bb8TkZJMLDxS5NJ6eLNMB9sPJ6yFqCOxYjNGJXLZfUvfT24fmyTChQfzAOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsotfQ3y;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC40606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsotfQ3y
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1533611a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653958; x=1797258758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=dsotfQ3yV9pur/SgjCN4z5AIcqw2lTgUI+26UrexMD/GLozPO5AvIonFL4jJ93BkAz
         yT+Y3ETn/aa6u/C2oncrLKSs9C0ZGqAd8/SRiEzC1VlplMjo0QoFJNG75TQEHFPAaVRh
         MSuM4z/DGtDLS/vcMJHb7YCrzXHmHQLntARObzhWPf56/M9nFlBOjhw9Vbo7E3P1HpAd
         LWfopO/tbT7se23psfq4dP3nnBfeZWOxAAoNg6eN2InV0AcjtsEdLDJyZMGbgImj0p9h
         61avB6VY06TVNrKKmcVb81meMn7BeFXJbp6pQXfuEm8zNt+1w7iRSA4Ja4cCUiAR/41v
         AMRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653958; x=1797258758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=bxzInbJd/FSSXXRG2Ui+oL2fAi3kZH4MfyliLU25M+nM/6jRkrVuGJhaq6IR3zGB44
         hPiZQ/NIzzTT85FkVonFwn6ed4Urak3e+mKMCnbpu2z38R6sWzRy/nQkD7JQfLYGy76Q
         xqZD357lfbSsRbSafzC1/OOwjGDXOa4ICiQTx13P8ISZIumQciwDZAhXe45zM+Mu2cdd
         ToIcdiTpAIoJh1BHUQTSfvKwvHh9YvlYg70vb5az9NQP7PCFCrhJkgrDTjE5QiWZFR+4
         O8MjB1Vk9U6XNy9VT0UrLQ1Y7pmb8OKFHpCXmv9fJ/399uWVolPuizCxK8sMOh/m0pSr
         a9dQ==
X-Forwarded-Encrypted: i=1; AL+hErFsA3LLanJjo/IfX2ADe/yaQtz7usebKwU52wuTcD6OgkioO7QlSARXAIlMRZRHoAqE7sOmPIg0eL1V1Xg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH699KqRPkcgtdeu28uUEapus5XDxLhfVzN6W3BMD6k4oreLHJj
	jhIai9feZODKy9lmA7T+Jrv0Cqqznr2cmHVQSACA5n/CVaekm+jShCl4
X-Gm-Gg: AZFdTZfsHcgvVm/gPhTwKLfee1h3eXmpwu9eisYnN93EDqPqRWqSYKBVQ6XelWRywsD
	AMFtZIqvnAt4rV482pzL29ATzruX5+w4rwKvluEC0fisAgVQ5CDLAkldOnhXBfH+1i2bVp1gQmd
	SK5g2Vf/B/hy69UqvS0Moiy0Sy3FjxJfk2aoWSxaFewW6rq0+FwzYb8+cm6hIsu3UEiIq+W2XTs
	9rIfe0c6O7He9HomhLTHIRT12laAEnE7vC6esUz+TN49/rg/g02miBUqsifvcLix04pgXnv+Nzw
	zBNBcHaKB4Pyh4DVik3HQZXzlqqyvcY91uW9E79vFvGojG72/YEhRjLKEEK8cjTN6wxM1x1IZTz
	nvmP/Of2L7Q+CNzqZig57LfLdWCdImHl1Mm1OX12L79TxF/bv1CEhqAPNd6EFwV4NWaIpB+5CHn
	RgU6PEcr02a6stk45+jP8XuUF3DiL7RPZhabEhWNJ5uQt5ovpgZw8jSJmxG4/wQ1efw4VfUec+3
	nnHomjeD9MjfHiHhpNevl7VPosl6ZY6U+H0cQM5q5fmLrRLFQePlxc+2kSCRaHVoL7+1C+MJp6z
	LIoX0C11qhlI7Z6AqeL85bw+s2JJ3nbH3GWfygsx723wLmiBeGM7
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr9995859a91.5.1796653958427;
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
Received: from localhost.localdomain ([2001:569:fe33:d600:f41a:cfd7:aa3a:31b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm7059360a91.1.2026.12.07.06.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
From: Kenyan Nagy <kenyan.nagy@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: arm64: selftests: Verify resumption after a forwarded SMCCC call
Date: Mon,  7 Dec 2026 07:32:10 -0700
Message-Id: <20261207143210.1445-1-kenyan.nagy@gmail.com>
X-Mailer: git-send-email 2.36.1.windows.1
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

From: Kenyan Nagy <kenyan.nagy@msvu.ca>

test_filter_fwd_to_user() checks the hypercall exit and its metadata,
then frees the VM. It does not check that userspace can supply a return
value and resume the guest.

Verify the function ID in x0, write a known return value to x0 and run
the vCPU again. Require a synchronization ucall carrying that value.
Reuse the existing guest code and conduit selection.

Tested the selftest built from v7.4-rc3 on Raspberry Pi 4 (Cortex-A72,
Linux 6.18.60+rpt-rpi-v8), with HVC and SMC at EL1, and on a modeled
KVM host (QEMU 11.1.3 TCG, Linux 7.0.0-44-generic) with HVC and SMC
at EL1 and SMC at vEL2. The modeled guest exception level was verified
using a separate diagnostic build.

A test-only wrong-return mutation (0x12345679 instead of 0x12345678)
failed at the expected assertion on the Pi and in both modeled modes.
A separate SMC-only mutation also failed in both modeled modes.
Restored binaries matched the candidate and passed again. Physical
nested virtualization was not tested.

AI assistance: ChatGPT (GPT-6.2) helped identify the test coverage gap,
draft the change, and prepare the qualification harness and changelog.
The work was prompted by downstream ARM64 KVM bring-up and the request
to extend existing upstream regression coverage. Claude reviewed the
reported physical result and suggested additional mode coverage.

Signed-off-by: Kenyan Nagy <kenyan.nagy@msvu.ca>
---
 tools/testing/selftests/kvm/arm64/smccc_filter.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/smccc_filter.c b/tools/testing/selftests/kvm/arm64/smccc_filter.c
index a41ed3e01..4e1aaec1b 100644
--- a/tools/testing/selftests/kvm/arm64/smccc_filter.c
+++ b/tools/testing/selftests/kvm/arm64/smccc_filter.c
@@ -242,9 +242,11 @@ static void expect_call_fwd_to_user(struct kvm_vcpu *vcpu, u32 func_id,
 /* SMCCC calls forwarded to userspace cause KVM_EXIT_HYPERCALL exits */
 static void test_filter_fwd_to_user(void)
 {
+	const u64 ret = 0x12345678;
 	enum smccc_conduit conduit;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
+	struct ucall uc;
 
 	for_each_conduit(conduit) {
 		vm = setup_vm(&vcpu);
@@ -255,6 +257,15 @@ static void test_filter_fwd_to_user(void)
 		vcpu_run(vcpu);
 		expect_call_fwd_to_user(vcpu, PSCI_0_2_FN_PSCI_VERSION, conduit);
 
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.regs[0])),
+			       PSCI_0_2_FN_PSCI_VERSION);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.regs[0]), ret);
+		vcpu_run(vcpu);
+		if (get_ucall(vcpu, &uc) != UCALL_SYNC)
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+
+		TEST_ASSERT_EQ(uc.args[1], ret);
+
 		kvm_vm_free(vm);
 	}
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

