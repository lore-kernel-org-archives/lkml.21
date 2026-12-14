Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240993;
	b=py2wo3aKS6P9ZV9kxXmAwVwA044IYnSj+Mq5QF5GLDsdbqII9d4jJ3ZD+oOBjbkfGMrW
	 +X8GxHL+siOgoTtAqnvnbxMsWFQe8Kh+bGLpHeFi16viRKfkAY3JkgGK5a2IjNXDdnFit
	 kE3BUagfAEMZZ8u/teYb1repmP+XfuTCniUi7EA+urgsh+Qdd3QtbUhjtt1VXTiF8fgmv
	 3rzLoN5tqZJUXs+5XipVpaT9QPWhyOBq3wnDLlgZcCRdTA3SwuRhUBNgzhhT1FN7gocS1
	 D7sqieo9QMNswp74RutY0c+eIT0mYGTLgbxH8iYIlOnuhoIc9Uenz/yoQ7rN6xgO8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240993;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QZjSJ+966dupVIO1+E4wYoVYbioLoyuEIskJORyy7Ho=;
	b=wK8+m6mT6n187Y3l2ydwGp0AgM+dOA7DssspOkNAg3ASKvFq8vu0m2oBj9wuS5pbAjbP
	 PmQz70asMEfXYuclaoRuCGjflI8KJkCP5wIoIlv8D5vU84AYEhgFYSMdsG6Dl+jTRXOUS
	 ommDHzrxncWUQFBw+UIfpGOJIhNNaR3fXesQdb91jzZ29KLPQ54CxeLRIGKW82K1pcVUz
	 l6Qkh21CPj3V3vO3jTqEebw5DGfuZ3jX7Sz7/fWF81Di9AT0q7OCqX8l1SyQLRj9Zo+tp
	 ePRK5ctDRETx8xTD/+wTYZbZOV5Msmg2KzlQefQngY+DRgCj1XsNui37s234O7wduwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MCSuf78g;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6831606A6BA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6831606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MCSuf78g
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vnmO/jHt0nt8wDY5IwVRh66g+49PozLYNsAaZpgMYns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240991; v=1; x=1797845791;
 b=MCSuf78gkH2nhvhojxDHwTCzYpgrZU8bSWP/kk+AmNOZAIHkP/xCoH9IYlnidnLZRSzxzfwB
 xg1R/kcjPm60K7PUrZoaQysncWlayQK+AXN2z1DPedx6204rYsKKx0feZwaJkKDf+ULigt2Xw+j
 JUhY7eo6u9TI8wFsAiMFZNiw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b467f155917cab3d;
	Mon, 14 Dec 2026 09:36:29 +0000
X-Mizu-Trace-ID: b467f155917cab3d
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
Subject: [PATCH v4 04/18] KVM: selftests: Record the ucall pool's guest physical address
Date: Mon, 14 Dec 2026 09:36:10 +0000
Message-ID: <20261214093625.3652669-5-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093625.3652669-1-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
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

A protected guest has to share the ucall pool with the host before its
first ucall, and only the guest's copy of ucall_pool holds the pool's
address.

Record the pool's guest physical address in struct kvm_vm, so that the
host can pass it to the guest.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/include/kvm_util.h | 1 +
 tools/testing/selftests/kvm/lib/ucall_common.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/kvm_util.h b/tools/testing/selftests/kvm/include/kvm_util.h
index e2618877619e1..adeae7aebe48f 100644
--- a/tools/testing/selftests/kvm/include/kvm_util.h
+++ b/tools/testing/selftests/kvm/include/kvm_util.h
@@ -149,6 +149,7 @@ struct kvm_vm {
 	struct sparsebit *vpages_mapped;
 	bool has_irqchip;
 	gpa_t ucall_mmio_addr;
+	gpa_t ucall_pool_gpa;
 	gva_t handlers;
 	u32 dirty_ring_size;
 	gpa_t gpa_tag_mask;
diff --git a/tools/testing/selftests/kvm/lib/ucall_common.c b/tools/testing/selftests/kvm/lib/ucall_common.c
index 029ce21f9f2fa..3b9df5735e087 100644
--- a/tools/testing/selftests/kvm/lib/ucall_common.c
+++ b/tools/testing/selftests/kvm/lib/ucall_common.c
@@ -43,6 +43,7 @@ void ucall_init(struct kvm_vm *vm, gpa_t mmio_gpa)
 	}
 
 	write_guest_global(vm, ucall_pool, (struct ucall_header *)gva);
+	vm->ucall_pool_gpa = addr_gva2gpa(vm, gva);
 
 	ucall_arch_init(vm, mmio_gpa);
 }
-- 
2.47.3

