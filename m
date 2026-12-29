Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545361;
	b=x39gBxnU0LDuWtldxcWTbAD4B/JS4EgpsLsCA0MCVIamnHVjIwjEAejjt98mvlOXRlER
	 7409U0v6/oA1zDO6lOov/bHfPgTQN72d0eJmoV+fAz1zu8OnvLSd9bhmAAfHMXmizHfbA
	 kM2xLOBM5OO0tZC5Uc0PjNnFTJA72QctwBOzskCwYqSjNrcH1uxKs2Tz8IiXJG3xb6R2z
	 LNJPTKUkFCLuwBZubmNYwSHWT7XxQJwVULiINO3XCUe/urLY8TEaCCHRxNh3cQzeTUOQ1
	 RtCZ96tTDXcjIjZvstI7tAjrk1f9+eV6Hadkx7ympd/v/JWpTVG+ytLanQEnyMt0ubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
	b=1v/x8jTgxvVT6u5EMASMPov0vU/KNt7oh6omxeG98RqB1iKVQYzpYJO4N7pO5/Zy7S6U
	 LxLfNigravN2oiQwNYRbjExOqRU5x+5+PwkME6NQ5BaoeZ0GJc+KSCuVCOYkiqOek3UxZ
	 i18e9zLYTA8gftMeKi44Mgv5V2NhSfETLRjydVMiX4r7zCy2CIh/6dKg++Ki0z1xCy/H4
	 SC3GUgdcXHhi/osR/K0GBT+stxCOWmt8KNz9/4CWYPGQ8f0bEe0qjRUglBqg3CvNcePox
	 pqEW03CzdF7m/r1lmF+/Oe0p9wK6+tYYohePmOue8xTd5fl3RiP4denMNgeoCdPRjow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGoPDYjO;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D678606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D678606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGoPDYjO
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1c80b8b9so1184303a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545359; x=1799150159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
        b=pGoPDYjOryIjGbTIE9nJZVTMmD+6tCboDOQooNYLJK/XNrCA9lawBPDd3v6tnkbcsA
         EZRqe4Cprr/T4VaErlmSlNR3MEOvz/Mq2gBmXJutbpDvSjXoFcbfZxD0v5BHaWpfEv5Y
         TA8JjZ4NyxLenNCyLkY1ZMef4FoKh9Yb8ZunJ8ly4FOAalf9VuVTrVb71Sc5PhJ2CbBv
         BN1poQY1QMubtr80WCHbeS0R+9sI2mKXBjJXGe0K4pGZ54KojmxAwqjJtXvasZxu3YQz
         j+v8yQzMSGtMho1YCx2Ax8lecY1xU3TDHx1qXnGDossF2n9QqcVtSrlmaUF5plhntnrf
         cvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545359; x=1799150159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
        b=eG2QFUjHSmRVqHYTcC8ILrM1+7jbJdEm3mi92OboNLDchKpjVSghQvKVtru7mXuRo1
         pIAAqZIMfg1JVQ+OVGFPwy1C0ZnQtdcKi6clS39Ph5DixpoGF9mwiwRDe63wmdOB2if+
         alXBXpOLcXL9fAyogrvPueuqdKJtVAPI5u4jR3YnRXlFrKIv9UZHu9TMvxCWVa2YEk3m
         U8r1rYFvXW0tbdQ/94JtlkMU3xcw5HfX45urrc0gTEn5NP5FyXcyaZtSTarvxSJRvAD1
         aw6gSp4/MEgqKnAP7eAsCgMQbXg+iBJ6WX0+gHknu6S9V1cmEWm13ZipZ/UlsmcbfZzU
         5dAA==
X-Forwarded-Encrypted: i=1; AL+hErEoz22x7Gg7dqCNbcbIt1Wem0qNT06coGYkK1tjUR/AwuA90f78l8CuNGI2wsGBpYDmIVIFCOCGIP328d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwGYUMfcn2deYusqAJrzBFU8nPux62nFoxM/nAW0yNl6OQjwQy
	zbqhIcgSIt2QrrwpypS1lWsNQ+0hjVHEv+n9XJGNcg6tczGPzaacwGNq
X-Gm-Gg: AZFdTZcWV8i+8RoMKK4T0A/VE9ttdyWBM0EOjDtKdJVWkxMl7PwRfAODW9+dhZ1qyQP
	L2LZPvoWo9Iuti+zxIuxDLAAGT8W6Ehyna0G0bD0K7suBf4HNq7rQY5+8Ganf3DS1hLhSlakhFc
	dP+NvNvm9r11j+Hg1/Fc/N450+fNXJEPbTv3AnPyiH2+Gz+vs2CRjKw4bmcUQq8RjvOHVrI+oXi
	iVnBO38fP+bdBUV4/u+AwY41E/s3cc6lhqY8L5Ml1Q1UE4vk5l0fFtd6thP9sr5vZTQ+ZY6fT3n
	+HgWXmgQHVH+Z98P3hw6Ugr64xPKSXDD7L/HCZKPOqutmSfRIDK/LEetdToKaeCMdCZatBf1Vmb
	BIdNj1Heam5YVcoYpuuZO+MTEH/LEvIqG6fNRFHFqYUYObmfwlC7pzKTSHw25NIlK++CHzvSiIJ
	kPdsHSQ53kjeM5u9HehbuoIR9duzS+ux2kh7TLHSLkogRa1EKDMYqfQdG4suJzaByDTCXcDVBon
	htrohMunv1/K7mAymHT31yQxdXz7vY3XaVkGIHfvbOxodv2E8W3fBREXrq4lS9dQ81gDlM3zNfl
	Eru6hQ2ZUOi00CO02O6HVQBNRfW6mu6fkufjmHrzHjsWFI9Yraswbg==
X-Received: by 2002:a17:90b:48c1:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3bbbb46ef5cmr13746460a91.31.1798545359355;
        Tue, 29 Dec 2026 03:55:59 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:67e1:5400:6ff:fef9:5e78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm27037237a91.2.2026.12.29.03.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:55:59 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Free G-stage split page cache when dirty logging ends
Date: Tue, 29 Dec 2026 19:55:44 +0800
Message-Id: <20261229115544.53313-1-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Currently kvm->arch.pgd_split_page_cache (up to
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE = 32 pre-allocated 4K pages plus its
object pointer array per VM) is topped up during eager huge-page
splitting under dirty logging, but is only released in
kvm_arch_destroy_vm(). After dirty logging is disabled (for example,
following a cancelled or completed snapshot/migration pass), those
cached pages remain pinned for the rest of the VM's lifetime.

Release kvm->arch.pgd_split_page_cache in
kvm_arch_commit_memory_region() once kvm->nr_memslots_dirty_logging
reaches zero (matching arm64's split_page_cache cleanup while keeping
the cache warm if other memslots still have dirty logging enabled).

Concurrency is guaranteed by kvm->slots_lock: kvm_commit_memory_region()
updates nr_memslots_dirty_logging and invokes
kvm_arch_commit_memory_region() under slots_lock, and every caller of
mmu_split_huge_pages() (mmu_split_memory_region() and
kvm_arch_mmu_enable_log_dirty_pt_masked() via GET/CLEAR_DIRTY_LOG or
dirty-ring reset) holds slots_lock across the entire split and top-up
loop. kvm_mmu_free_memory_cache() preserves gfp_zero (__GFP_ZERO) and
resets objects/capacity so subsequent dirty-logging passes top up
cleanly, and remains idempotent at VM teardown.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
Tested on RV64 QEMU virt (-cpu rv64,h=true,sstc=true) with repeated
2M THP dirty-logging enable/split/disable/re-enable cycles and multi-slot
KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 (KVM_CLEAR_DIRTY_LOG) toggling and
memslot deletion; verified RV64 and RV32 W=1 builds.

 arch/riscv/kvm/mmu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 6b7fd567d..bbe1d30f4 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -253,6 +253,14 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 		if (READ_ONCE(eager_page_split))
 			mmu_split_memory_region(kvm, new->id);
+	} else if (!atomic_read(&kvm->nr_memslots_dirty_logging)) {
+		/*
+		 * Release any leftover pages in the eager split cache once no
+		 * memslot has dirty logging enabled, rather than keeping them
+		 * allocated until VM teardown. All users of
+		 * pgd_split_page_cache are serialized by kvm->slots_lock.
+		 */
+		kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
 	}
 }
 

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.34.1


