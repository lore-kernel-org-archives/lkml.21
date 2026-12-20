Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775659;
	b=LxAZxhsRTz38WfPpRVaNptfnCZsuCVHTegK3FRw75jGeSDJMOGKZT009+Dg6CaQ0hD9H
	 ukTC7DGeQ1zbWhZjfylXkRDbS4NeeQa1eD0eDtP+NKxqABGJ7wHQJvVVIQP6x78FbI19z
	 jSGQgJEwJ7moi8QozJBhAPeCMCz6lz3IrKiY+bAFxIJd44SaSE/AoXQ9ZkSpOb/GPEWF0
	 VgPNn28oIEoHB5EqeEcNjL5hlhTZ/H4/hR8R4YCgwNJRhAisY/WjFV6qA9NyvOwdUt4+O
	 ZLCc7s2ECg4Y9NgIeudRZe6XlxX8UL+omawEWXG087mzIX27Ll4CRc59DerC3yMK5GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775659;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PxWadKExyvJ7VMOohXNR2pVxbw8XwUYzIC1uay1l/9M=;
	b=0c0n+kqgtRYEq+o9QukRggxB24QywCKkWGAJoki2zg9wpk7FLjWw7fMDDj6AT9WGIsne
	 gMeE4t5lIPAR15cCu93C95hE2QywnSY+uRxAOLZb0dFicN+Y6t322QteRH/y/LQteLpYW
	 cqCX6b6LA3FV91UyzkmvUonJuqENn8hYbKsW9GDdAY1JfNJM6HoT5TU+eD6rVjysdYZdN
	 4mLLNsQlYdIoCwjB2DbYWQEPKiuws4orqo5MuOKp1mXJ1CcNrVITeVJuBrYSUWBseoR/b
	 fkhTQws5+nxnd1/wZw/t/lXG9FRAtULFtTXIjLRjwXN/Cxk86q2xl9cOVLsfFhZTrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Gkr/sEXE";
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74694606A6B7
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74694606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gkr/sEXE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x/Akjipo7MTe2PSCO6F+LE5NWV5wdqF35wZ1FwcJN2E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775656; v=1; x=1798380456;
 b=Gkr/sEXEYFBR90zeaCCdcm9RxP2WB4OaV1QWD2ay+OaiA1YU4J8ccI3rONO7BPfHXwmgJuXE
 XbrgLxyI9pugkpxv0IM63N01ayl1C/K26B1UTHFTHM4DLa2Vljaf/lPlusptIDm4e4/ZPaKrYtF
 CSI+ez7+Vkrrd7XV90K73PFs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e73040cc652dcf2a;
	Sun, 20 Dec 2026 14:07:36 +0000
X-Mizu-Trace-ID: e73040cc652dcf2a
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
Subject: [PATCH 5/7] RISCV: KVM: add kvm_riscv_vcpu_running() helper
Date: Sun, 20 Dec 2026 15:07:23 +0100
Message-ID: <20261220140727.1258131-6-clement.leger@linux.dev>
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

The check "kvm_riscv_vcpu_stopped(vcpu) || vcpu->arch.pause" is used
in several places. Factor it into a small helper and use it in
kvm_riscv_check_vcpu_requests(), where it appears twice. This will
be used as well in the upcoming SSE support so factorize it now.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/kvm/vcpu.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index ac3c5afbefe7..fc51adf5105e 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -24,6 +24,11 @@
 #define CREATE_TRACE_POINTS
 #include "trace.h"
 
+static inline bool kvm_riscv_vcpu_running(struct kvm_vcpu *vcpu)
+{
+	return !kvm_riscv_vcpu_stopped(vcpu) && !vcpu->arch.pause;
+}
+
 static DEFINE_PER_CPU(struct kvm_vcpu *, kvm_former_vcpu);
 
 void kvm_riscv_clear_former_vcpu(void)
@@ -708,12 +713,11 @@ static int kvm_riscv_check_vcpu_requests(struct kvm_vcpu *vcpu)
 	if (kvm_request_pending(vcpu)) {
 		if (kvm_check_request(KVM_REQ_SLEEP, vcpu)) {
 			kvm_vcpu_srcu_read_unlock(vcpu);
-			rcuwait_wait_event(wait,
-				(!kvm_riscv_vcpu_stopped(vcpu)) && (!vcpu->arch.pause),
-				TASK_INTERRUPTIBLE);
+			rcuwait_wait_event(wait, kvm_riscv_vcpu_running(vcpu),
+					   TASK_INTERRUPTIBLE);
 			kvm_vcpu_srcu_read_lock(vcpu);
 
-			if (kvm_riscv_vcpu_stopped(vcpu) || vcpu->arch.pause) {
+			if (!kvm_riscv_vcpu_running(vcpu)) {
 				/*
 				 * Awaken to handle a signal, request to
 				 * sleep again later.
-- 
2.55.0

