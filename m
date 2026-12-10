Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891742;
	b=IQmSKuX6bzsBXRVuI7EPFEm6vNA6UJo4ONfw05648m0yh4ibMsKkYgly0VdaTQ7gPyaV
	 ek/PCqZM+AbNcmyysdHAUQjqZw43aV6HZf4Acn1QdBR1PBbwRrfwE8wj5087z/b3Vny38
	 7rOKKXM2Ubmi6kN1WpePQp2UDADWnpmjIKo5ZmoWoNyZhHHZYRhHz/McsprxCeKpNYJQt
	 5jtPERWUauCYTb8f9P3cHA4SNyrneWQpLN65JE4RnTIGjCqTgozERjD6+g9QMfLtQNfq/
	 ouYxMN//qZyWYQ3OZvriZAEgiVBpqG48Q8En9svLxzLTm/1XsoctpSOvhH8LvNBrJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891742;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=paD3FUxf/oX9OijmLpig6jr5zvh4SuKT5qNf8ciA82A=;
	b=SV0040E2vtdoyKsjQTLsXzhCw1LjT4GwYfEOLIyaWHcAnvj0H6rOF7mdyMuxbazRfXPu
	 5yEBhhYwP1rnG+LLq1JkJzMnKQdkhCAHkR/XwP+3CvAga9gDShxA3dy39NqgidJTt4ocx
	 hKZqLzfKhtKxm+GRpL8ZoHk9u0wY7Iy6HeGniECmwn2/6o22EnFSXyVaKweoR3UyAwana
	 RC/Gih0QgpxmgYlwVH8sM59oPXRWAPVgouHR3QOJrQXFxqi7ekQz1XSXBD1E23CEThSbz
	 594SsBXN+LLiGDE18n+KngWjQkDWJSTR1Qay17RuXBsvW9yL4TYjRDS1IBMvPB0ZDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LoXhLIy/";
	arc=none smtp.remote-ip=91.218.175.150
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BF6606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BF6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LoXhLIy/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ySt4Txsq7zQxaetgL+PJzwj8DuhCsJIhtmLSff7rqzg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891739; v=1; x=1797496539;
 b=LoXhLIy/Sxm7p5uXZjTmLSgdleiWdbp2TAw1G1Be9XgWXVAstBahDQ5pKNEkr09bflaWwQWH
 P2kKQi3vy6a6NvSeNrmj9OL4Z7Ht8O6BR8vGgw/FibScFpNIkQYd9pPcbgKHkIAURKLs7wWCXPr
 IKIsCvUecFIU1CsRl9khsH7k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c0296c6350676c6;
	Thu, 10 Dec 2026 08:35:38 +0000
X-Mizu-Trace-ID: 5c0296c6350676c6
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 02/18] KVM: selftests: Allow arm64 tests to create protected VMs
Date: Thu, 10 Dec 2026 08:34:57 +0000
Message-ID: <20261210083513.2257593-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210083513.2257593-1-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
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

The selftest library rejects any VM type an arm64 test sets in
vm_shape.type, so a test can't create a protected VM.

Accept KVM_VM_TYPE_ARM_PROTECTED, and add the IPA size to it as for any
other VM.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Reviewed-by: Joey Gouly <joey.gouly@arm.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/lib/kvm_util.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/kvm_util.c b/tools/testing/selftests/kvm/lib/kvm_util.c
index d42e201eba763..96c1e70dba3d3 100644
--- a/tools/testing/selftests/kvm/lib/kvm_util.c
+++ b/tools/testing/selftests/kvm/lib/kvm_util.c
@@ -400,9 +400,10 @@ struct kvm_vm *____vm_create(struct vm_shape shape)
 	}
 
 #ifdef __aarch64__
-	TEST_ASSERT(!vm->type, "ARM doesn't support test-provided types");
+	TEST_ASSERT(!(vm->type & ~KVM_VM_TYPE_ARM_PROTECTED),
+		    "ARM supports only KVM_VM_TYPE_ARM_PROTECTED as a test-provided type");
 	if (vm->pa_bits != 40)
-		vm->type = KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
+		vm->type |= KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
 #endif
 
 	vm_open(vm);
-- 
2.47.3

