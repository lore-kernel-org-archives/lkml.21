Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775660;
	b=WkQn3uU4btXvLndJHCRkMM9VAK8Z27QKb24tBU/xy+yluG4PhW0Bur78we4CKEV08z9W
	 cf6z4VabSEM0Aa3ACg3dlL1Zr03COKVKbSEhIB7xFvzRRBin/HesVZn5TSeAeQJ7aS0+p
	 AWcMK3LMvUNbCM+/LSOFzyTdnPFg0TLIunV4a5MDx9Okxf5EJvgnUxvw2pz7K3s0goFCX
	 n4gT36HnmC1Nw6MDvHhYEEYEKxhe3hj/TTH77t/kgv4oWo0XL6d1Cw+gZwzhSQr1L0mUw
	 RhWVgyrNZGIyKIwIOTByr4gfAqCdum7Q30JzZ1WyMC5sHcRUMuNanGqSsz2ovWnTNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775660;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oFXO117Fk3OWDXTcVaou0HxFvRaG2URf0tPVdXauUMk=;
	b=243e/p29pwUVzU/JQbc8u+6JRA6YNZkkOjzmPfFBCid8Ga18j4CUR4R4RNL1CCVw7Wyo
	 uI93KbS7CaX6hZzPDE5RgO9aSTF7CrRjKiU1qC8E05nsi9xzc2NCec6Znb5xSfxI1a0de
	 C5FUFzrPZRya+64FCaYs0J25wXJNX14RF4aclnkiZaYAH916DzgKywfZ0kJJqS98zH3ij
	 518ezABan+KQmb1P7sbAAMVM/2IR5/FySzGbOvDM8B8HA/2qlEa2CpY7RmT61XrV6X4EU
	 52PYgLcgKQZTYmxxUNgSwbmgTBDy47NdnVMvJDpJVGZx+CEymZYqiZKLfvyySEsZpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="DEz/zJNm";
	arc=none smtp.remote-ip=91.218.175.228
Received: from mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C643D60A261F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C643D60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DEz/zJNm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NeV12idy0AEfr70Qu7DjWJtKV2ORbvUkGE426/vyds0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775658; v=1; x=1798380458;
 b=DEz/zJNmuAbSZ/kc2Mp0Ip2hqTljlwUJCEy1r416K8kjaIIkmKNhj5fhMn5UVfIf6D5oW+Qi
 Qr8swRLvfuzDuFxIGSQ/bjHyUDTmPZ8Wn+2aDd5tqs5+BzOwwdCFDcg5tgXnYat0yYzmnTZpDcV
 ypTl3YW02bzfvHJsDPurWCMg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b3eb29d3e6022a15;
	Sun, 20 Dec 2026 14:07:37 +0000
X-Mizu-Trace-ID: b3eb29d3e6022a15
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
Subject: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Date: Sun, 20 Dec 2026 15:07:25 +0100
Message-ID: <20261220140727.1258131-8-clement.leger@linux.dev>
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

Deliver PMU counter overflows to the guest as LOCAL_PMU_OVERFLOW SSE
events when the guest has enabled that event, instead of IRQ_PMU_OVF
interrupt.

Register the LOCAL_PMU_OVERFLOW event from the SSE global_init hook
and route kvm_riscv_pmu_overflow() through
kvm_sbi_sse_inject_event_hardirq(). Fall back to the IRQ_PMU_OVF
interrupt when the event is not enabled for the vCPU. The injection
needs a new hardirq compliant function to inject such event without
taking any locks.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/kvm_vcpu_pmu.h     |  2 ++
 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h |  6 ++++
 arch/riscv/kvm/vcpu_pmu.c                 | 37 ++++++++++++++++++++++-
 arch/riscv/kvm/vcpu_sbi_sse.c             | 24 +++++++++++++++
 4 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_pmu.h b/arch/riscv/include/asm/kvm_vcpu_pmu.h
index 9a930afc8f57..4409d2615971 100644
--- a/arch/riscv/include/asm/kvm_vcpu_pmu.h
+++ b/arch/riscv/include/asm/kvm_vcpu_pmu.h
@@ -103,6 +103,7 @@ int kvm_riscv_vcpu_pmu_event_info(struct kvm_vcpu *vcpu, unsigned long saddr_low
 				  unsigned long flags, struct kvm_vcpu_sbi_return *retdata);
 void kvm_riscv_vcpu_pmu_deinit(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_pmu_reset(struct kvm_vcpu *vcpu);
+int kvm_riscv_pmu_sse_register_overflow_event(void);
 
 #else
 struct kvm_pmu {
@@ -131,5 +132,6 @@ static inline int kvm_riscv_vcpu_pmu_incr_fw(struct kvm_vcpu *vcpu, unsigned lon
 
 static inline void kvm_riscv_vcpu_pmu_deinit(struct kvm_vcpu *vcpu) {}
 static inline void kvm_riscv_vcpu_pmu_reset(struct kvm_vcpu *vcpu) {}
+static inline int kvm_riscv_pmu_sse_register_overflow_event(void) { return 0; }
 #endif /* CONFIG_RISCV_PMU_SBI */
 #endif /* !__KVM_VCPU_RISCV_PMU_H */
diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h b/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
index 9b11d538fa9c..f5ed399a1ba1 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
@@ -45,6 +45,7 @@ struct kvm_sbi_sse_event_ops {
 #if IS_ENABLED(CONFIG_RISCV_SBI_SSE)
 
 int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id);
+bool kvm_sbi_sse_inject_event_hardirq(struct kvm_vcpu *vcpu, u32 event_id);
 void kvm_sbi_sse_process_pending_events(struct kvm_vcpu *vcpu);
 int kvm_sbi_sse_add_event(u32 event_id, struct kvm_sbi_sse_event_ops *ops, void *priv);
 
@@ -55,6 +56,11 @@ static inline int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id)
 	return SBI_ERR_NOT_SUPPORTED;
 }
 
+static inline bool kvm_sbi_sse_inject_event_hardirq(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	return false;
+}
+
 static inline void kvm_sbi_sse_process_pending_events(struct kvm_vcpu *vcpu) {}
 
 static inline int kvm_sbi_sse_add_event(u32 event_id, struct kvm_sbi_sse_event_ops *ops, void *priv)
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea788619091a..615397c3283f 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -19,6 +19,7 @@
 #include <asm/kvm_isa.h>
 #include <asm/kvm_vcpu_sbi.h>
 #include <asm/kvm_vcpu_pmu.h>
+#include <asm/kvm_vcpu_sbi_sse.h>
 #include <asm/sbi.h>
 
 #define kvm_pmu_num_counters(pmu) ((pmu)->num_hw_ctrs + (pmu)->num_fw_ctrs)
@@ -329,7 +330,8 @@ static void kvm_riscv_pmu_overflow(struct perf_event *perf_event,
 	perf_event->hw.sample_period = period;
 
 	set_bit(pmc->idx, kvpmu->pmc_overflown);
-	kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
+	if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW))
+		kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
 
 	rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
 }
@@ -920,6 +922,39 @@ void kvm_riscv_vcpu_pmu_init(struct kvm_vcpu *vcpu)
 	kvpmu->init_done = true;
 }
 
+/*
+ * Support check for the SSE LOCAL_PMU_OVERFLOW event: the event is only
+ * usable when the host provides hardware counters with privilege mode
+ * filtering for this vcpu (kvm_riscv_vcpu_pmu_init() succeeded) and the
+ * PMU SBI extension is enabled for this vcpu. Evaluated once per vcpu
+ * when its configuration is frozen (first run, process context); the
+ * result is latched in the SSE event and read locklessly by the hardirq
+ * overflow path.
+ */
+static bool kvm_pmu_sse_overflow_is_supported(void *priv, struct kvm_vcpu *vcpu)
+{
+	struct kvm_pmu *kvpmu = vcpu_to_pmu(vcpu);
+
+	if (!kvpmu->init_done)
+		return false;
+
+	if (vcpu->arch.sbi_context.ext_status[KVM_RISCV_SBI_EXT_PMU] !=
+	    KVM_RISCV_SBI_EXT_STATUS_ENABLED)
+		return false;
+
+	return true;
+}
+
+static struct kvm_sbi_sse_event_ops kvm_pmu_sse_overflow_ops = {
+	.is_supported = kvm_pmu_sse_overflow_is_supported,
+};
+
+int kvm_riscv_pmu_sse_register_overflow_event(void)
+{
+	return kvm_sbi_sse_add_event(SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW,
+				     &kvm_pmu_sse_overflow_ops, NULL);
+}
+
 void kvm_riscv_vcpu_pmu_deinit(struct kvm_vcpu *vcpu)
 {
 	struct kvm_pmu *kvpmu = vcpu_to_pmu(vcpu);
diff --git a/arch/riscv/kvm/vcpu_sbi_sse.c b/arch/riscv/kvm/vcpu_sbi_sse.c
index d654c1031d3f..1f8d4ce13a1f 100644
--- a/arch/riscv/kvm/vcpu_sbi_sse.c
+++ b/arch/riscv/kvm/vcpu_sbi_sse.c
@@ -6,6 +6,7 @@
 #include <asm/csr.h>
 #include <asm/sbi.h>
 #include <asm/kvm_nacl.h>
+#include <asm/kvm_vcpu_pmu.h>
 #include <asm/kvm_vcpu_sbi.h>
 #include <asm/kvm_vcpu_sbi_sse.h>
 
@@ -583,6 +584,23 @@ int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id)
 	return sbi_err_map_linux_errno(ret);
 }
 
+bool kvm_sbi_sse_inject_event_hardirq(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	struct kvm_sbi_sse_event *event;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event) || sse_event_is_global(event))
+		return false;
+
+	if (READ_ONCE(event->state) < SBI_SSE_STATE_ENABLED)
+		return false;
+
+	WRITE_ONCE(event->pending, 1);
+	sse_event_request_inject(vcpu);
+
+	return true;
+}
+
 static int sbi_sse_event_access_attr_buf(struct kvm_vcpu *vcpu, gpa_t ga,
 					 size_t size, bool read, u8 *attrs)
 {
@@ -1121,6 +1139,12 @@ static int kvm_sbi_sse_events_init(void)
 		}
 	}
 
+	ret = kvm_riscv_pmu_sse_register_overflow_event();
+	if (ret && ret != -EEXIST) {
+		kvm_sbi_sse_events_exit();
+		return ret;
+	}
+
 	return 0;
 }
 
-- 
2.55.0

