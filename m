Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390832;
	b=fTRqjLQRhzZtPBgsfHRm9QQQiBTGamaM/bpsy/i38UskeTRR8gcukYLJERVltXa9aSbx
	 u7IuArYrTtcXlWcSxRm94r1oxZ/fjzOiCaVW6bxctfpjKh/tt1ZfOIz8cJgHfHnf+mPld
	 vqdezQHKMcQwT/MCuINAZcRL0RLRRNHI8m4pLLHhYgXRIGwc5cNEO0AK3ipH7r2KVd43M
	 lrbOLX7s4mCWjWqKMdqjn4R3lcflCMV1CdcFQTMKXTxm9EL+mU6+idKI2JH+vry9t2KBQ
	 DCuA1ePk7pd1Fp8LQ+j9BqmpmUDVNHmvYuFmuqphUOLDOJesaHmCp0beXK/IvNHL5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
	b=PBvEwFoh5MRtinYi+VQIbznaZXCfcnO3UdTU9ASeoMPrepKxrlLBuBjr1C1YNE6bKezJ
	 Pupd1XwiKly19b8V1DF5jAir4j2pG6y2p3v8uRsSt9GSVsxAhY1faBM/doxGoQhCDSIdx
	 9mmJ6Iqgfiwuxh4oImOZ5JryPmngqV+CXHsDmAL/OWC/uupI/pwJnGvM1XQf+Mp2gnwr/
	 VwWGjZcc483KsRr6jYrBDcg0gLQ04bToCIuxnxM8csKpp+VqPGSqk43mRIpr0vZL0k55T
	 dsUTIMZ5x8HoaCU+NlUCRJTYcsr50Q1ScaY/NekYTYB6nW0kWBdsd33t+U8diUK6fwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+w9hO1h;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F7E606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F7E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+w9hO1h
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so263298a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390831; x=1796995631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=C+w9hO1hOXr38Pa0DkShGf74euoI85VGyy6NRAW+0jlRwNe5fDGkONE6pv3eE/faOZ
         txdXNA0DExvfb/jNgJRBUWY2AKkOsh8KuQAsAPkioNIjgEBGDiFMk/E8FCCJYxN4Xa1K
         17YybM6iGTl+5vDoJoI6t6tIwYR6MmLn8KSPYZ+7ZMIs+qpiV1z9oOGjL1QWPWMu/0nx
         m/RAy93n5IQt8jNRZb8o5VALgQG8PgX4smLW7gKhwglm9flq0h6OPhXNxa979zP1Qpp0
         L+poMS17fMwSxj9GyeKdK6/Sbe8MoTMRUsg9vQplNKOBW/dgKGM28+s5h2/QrOmPQ424
         fyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390831; x=1796995631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=hU/RMIdP+ZT6PNytBnnoMeTXuqJLmXfEZokJzA99OkvsTjOcm/h0X99IwpFVC+cudu
         KkKYBrBq164g61S8m8SL2OEIAYovs6Jc/M/6wRGqTZnbJXFJGItBW/bH6mn0G8NSTv7D
         aSy+eYXQmKwajsoI7JQ+AgVcweORzI8BqM2UWA4Bey5sfy6+w+5X+os39161ZmMA3jrF
         +YOoCh+lMoEQPsMM5BJ7UUT8ioRCDHyxBXp3qOcfRe8ciHYEam80LZAtBUZ4SpWvrAkZ
         VKTWLF/VlUruFtbyUhVvUWrIIAzHd7Iam8suoOdgpiiAn79HfnePgeBx242uhjGCSs+Q
         4TpQ==
X-Forwarded-Encrypted: i=1; AL+hErEqeBm/lACeeIuZiZzTdvG/rIvdfiLT+58QGgPxlHC0gQMnLfrbTO7zWECnUpzuNnZ5XCxImlrOrXIfiTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+MYw8wksw4qFdH5XdtbpGVOegKkmHD0CZZzd85/wPxBLCEQR7
	1AtyjAns1N13/A4rpOZAdwSNQ0MoSLzkVG82rptNqw6QcviT/3gvs5tg
X-Gm-Gg: AZFdTZdRt4v6W2w64+9wMNTj6G/epYnlK2KDsHtozmIrDgCSoqBNheFstxWVnnEflo/
	K0DedDZ4vPoEuqfXrqFSOLr+6sp8XdP2q7+4+hpSmWeb9aQU2PQgi2hUnld52/YKnCH7Fbl6Jg3
	vkFL5E24hLlmav4ZDhq4DBmgo85goODSTtfhKG8k5VJALc9MBrY+6T9qEgWXSyELRydiB6H3yDI
	cJy8BAM32j9X1aek4YgyGxLGTDKPPoQc6jDUzOFJ+lpDnGVGnPfz+co3ccH1fm0hPLDeovhdk8b
	+GrVd1lELIiHlU3mXZvgnN4jWlI0ThI01enpbFINSDD+ioysGoEXABw3yypEgjBk99rDpLEhKB8
	x7vy4Vy7z7C0I3W2uNWFqLKv3qDkw1xE69JMsfjUgOYr+7ih9l4yleVRmaqQFu3uy4c4CNaplC/
	hyrzfQ9rthIJAjMr3CjNxWnDa4kvLn3yPx0h/pBIkQCeh3bgvb2ZMV0ynQ/INHG/rZPnmyM0Fav
	L07LAup1Dl2oSqGyjIOfR3+Z0lhllAvoazezkEsFMpucQyUxN0nEJ16S1xc8GaUN347xOvyx9dx
	khjnxN+jrHL3zGRYAsS7YQXBhb9HAgZhQA==
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b5e05d66ffmr1601313a91.20.1796390831279;
        Fri, 04 Dec 2026 05:27:11 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm1572585b3a.30.2026.12.04.05.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:10 -0800 (PST)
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
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:49 +0800
Message-Id: <20261204132651.413976-1-shanbeeyoo@gmail.com>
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

From: Bingyu Xian <shanbeeyoo@gmail.com>

This series exposes per-VM G-stage page table and leaf mapping page counts
through the KVM binary stats interface on RISC-V, together with a KVM
selftest validating the counters across mapping, write-protection, huge
page splitting, and memslot removal.

While commit a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table
memory") accounts G-stage page table allocations globally and per cgroup
via NR_SECONDARY_PAGETABLE (SecPageTables), userspace VMMs still cannot
inspect per-VM G-stage page table consumption or leaf mapping sizes
through KVM_GET_STATS_FD because kvm_vm_stats_desc[] on RISC-V currently
exposes only KVM_GENERIC_VM_STATS().

Patch 1 adds per-VM instantaneous counters (pgtable_pages, pages_4k,
pages_2m, pages_1g on RV64; pgtable_pages, pages_4k, pages_4m on RV32) to
struct kvm_vm_stat and kvm_vm_stats_desc[]. All updates happen under
write_lock(&kvm->mmu_lock) (or during PGD initialization), skip local
G-stages marked with KVM_GSTAGE_FLAGS_LOCAL, and decrement pgtable_pages
synchronously when page tables are unlinked rather than inside RCU free
callbacks. Matching x86's pages_4k/pages_2m/pages_1g naming also prepares
RISC-V for selftests such as dirty_log_page_splitting_test.

Patch 2 adds tools/testing/selftests/kvm/riscv/gstage_stats_test.c, which
verifies root PGD accounting on empty VMs, 4K pre-faulting, repeated
faulting and dirty-log write-protection without counter drift, 2M THP
mapping and eager page splitting (2M -> 512 x 4K, pgtable_pages +1) when
backed by THP and kvm.eager_page_split is enabled, and memslot removal.

Validation:
- Rebased on riscv_kvm_next (ffdc855900a8).
- RV64 full kernel Image + arch/riscv/kvm/kvm.ko (W=1): 0 errors, 0 warnings.
- RV32 rv32_defconfig + CONFIG_KVM=m (W=1 on vm.o/gstage.o/mmu.o): 0 errors,
  0 warnings.
- QEMU 10.0.2 (rv64,h=true,sstc=true) L1 KVM runtime test:
  * kvm_binary_stats_test 2 2: 2/2 pass
  * riscv/gstage_stats_test: 2/2 pass (4k_mapping_and_unmap and
    2m_thp_and_dirty_log_split), 0 kernel warnings.

Thanks,
Bingyu

Bingyu.Xian (2):
  RISC-V: KVM: Expose G-stage page table and mapping stats
  KVM: selftests: riscv: Add G-stage binary stats test

 arch/riscv/include/asm/kvm_host.h             |   8 +
 arch/riscv/kvm/gstage.c                       |  60 ++++++-
 arch/riscv/kvm/mmu.c                          |   2 +
 arch/riscv/kvm/vm.c                           |  10 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 6 files changed, 234 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c


base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.34.1


