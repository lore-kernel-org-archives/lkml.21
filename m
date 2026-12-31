Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707836;
	b=1s9aVVYrncywa8+94FBZg3+DpMquB3nxP4+c29csZ7e/pUO4sS878pk5G58PEBVPn1H4
	 2KWQOa93Z9qkOa9qn5AAC1GPm9LYVouB1/ZJYmir0+voP1/d3CXqSnW8kD5I1YKOWk/So
	 TddeU1BWhI54BjGdERnXNBQJuy9Tm0RM9sAKElQaPtUGw9l91f7cHszCGc9KTCYHKzn2X
	 /0Gp86vDHshUDTYm0M6WIsKxDwBr8ySaHSoCbFZMIkbR9mp1zBAyBxf7uk6t73NB7rAOr
	 HOlnCyh5lQ2AZKIEtifBhviKuUfT9YxS6v8Dnj8+2Z+f92/SIa9lUOktsw90E6uE/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
	b=Ee12D59fyEI8nwXQA538vl6GUiofaMRgTQKLrbQcz6xPIk9F1gFzn5UKiWQzjXQApxh2
	 KpdbozC5ohKspORYjDN4kTLTz9MqsxZoRmscg3VP5ZOZicpL0NUyaTsqYXaKrnAoTqZR/
	 GIMz5WolrwrkbkT9RbvdUx9kKdPP9EpgYUON14KRMzx1dB4nYESq08dgEo7+QARmP4VHf
	 N2ZI0sNPfm4bu5pYdlON68lXAEPRdVE8AzAEaWIc3Gl/TFCXw72htqBelXB7JXszIiKj2
	 o4i0DgvakwW/mWHQDt5GZTns2xfEXdQ+dEiJZFu0C3hxEufW0RFGQp/RkbOhqQ9oQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="j6L/m9AN";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE82606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE82606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=j6L/m9AN
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso17454089eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798707835; x=1799312635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
        b=j6L/m9ANEPaZmzanW3sulLzhoh10m52vIWJkggo686i2vm3z2z697fp6XzWyhTY2T8
         fSahdcxDMCLw5xwOVbUvLqTFo8WjscEGuggfCsW9IvGb7Lmi6n8WmSF8cX71dNg2D5K8
         FYXEaejdCSsHHZr23aUrXBt28Uh0F5/k2N4II7xHF3M1fT+pGBVj5tT4fhgX3SryvVW4
         D+YTaJUd59ggcVFQ7egvqZdJW4kaLuLhL49blW/fGWlArpqaop0+ojOVCJXVf+B2LB7f
         uGZGCVJ2ZE5aWZbXB7SJBr+cMoFY+IhSnse805/Cg6dQKSRKJUwCYaZc/iWGhSexfL0h
         XYRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707835; x=1799312635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
        b=0zaAmXewI4k5qpEYOXIVeS8F7X7YKMam/hw+JNtba7sUucdhUeTg8rppy7y4jZC/mN
         VM/+QFc5xa2Os56wtW3sc0TX7aLmW5BeFxzemn5J3aD68vraXg+u7gqi2GpV387eJsKt
         G0Gd4h/FPcWENhTFHIP/YHusV0pK2Ol/Q7AKI1vUKxoCTeUdazyTYotfRuQjD0t25GhR
         7LZKxP4KTyROTQZEznhmysGJetrgwSxr1cN7idcw8/PpMxPbBEZMIxW8VyJRVXg2vRQK
         lWQeGxm6lz3CeFhDnESgFwfFfwPsQXCyEO9hVqPZLIoXVnEPXDmww67hqpop+UPgm5BK
         DV7A==
X-Forwarded-Encrypted: i=1; AL+hErGDTmmGo/T5OHKTqcKs7WFq66eWXjz4H2DD9Cq96VCxqklv/MN6hokAC/vYMppOMqrmc/JsjqmnfHRuIXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvg3/8uW1fhmaKwcLrhZLvO8tCHH/uo8mscbtiBbMpLQxPicmV
	zb76rkPvWIO5b5fN7roMnJI2uLKVqBzG9gxP/PGmKTx0Ula3LGDgKy51mXrupRr2bGk=
X-Gm-Gg: AZFdTZe914bs/EogIqW789bNbjaBlhlF4uUINZBPewFnKCSCHT0MEwLRg6lq76bPS0m
	ExFBtj76m2RSwXeWMvHa5g4hc3x2leOuc1/2xvun18V6DpSXIqhsVkqeqWr1gR0J7trPRU/jou/
	z3R+HDCtHE46BnSJoe3XXkrA15OzirYmGZ58pOfQyPpS0wDWFitKMqh0xCFrx5YWP896XjlnE40
	LnHB5OHGF5GpvjVIfshoYGYbmQrJJSEZXKBSYaFLeDgfZUsVyXB39C1Z5vcEgDAZT645nw1MmWo
	fkavn5hkVqcQgovFsDaNIDmaBOLDmsM2CW+Zlcucz3stvFGNPco9IBnG4JkBmSiF4nuEFhsxoDx
	QPNtH57FEdG3gWtbR85QitgJZpZpgCo2Im7JUxRWigt4w4GUcQM81r6srrHYD3aaP4m4D8xerRr
	Mjy/xABSUyxtUXIYbhLws2NutDVk8tytZ70utHob0v/irKCY8mvwbOOO0HqUW1d+2gixjO98BUb
	8mHCLSL/PLcRtzANOKNIsXhZzeJS58ucOBR0ArxyXzaOImTDW8V84ub7wrEmD9Gxoh0iN4IoV2l
	8CHkkh+gzrpuPXFPH5cWKrc2IUhG4oIiO1yqA3uiZDcsx9/cswTaDdGiWqmtEYH8nUVLc5XUFhn
	eRCXO9Ur0fbG/24naMEI2r7H+L2Kt
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr47146461eec.20.1798707834422;
        Thu, 31 Dec 2026 01:03:54 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59774771eec.9.2026.12.31.01.03.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:03:54 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Fix overflow reporting in PMU snapshots
Date: Thu, 31 Dec 2026 17:03:47 +0800
Message-ID: <20261231090346.89328-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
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

COUNTER_STOP only sets snapshot bits for counters that overflowed.
If counter 3 overflows in one interval and only counter 4 overflows
in the next, the second snapshot reports both. With RESET, KVM
clears the snapshot bit even if the counter just overflowed.

Copy each counter's live overflow bit when saving its value. Use
BIT_ULL() so clearing a bit preserves the upper half of the 64-bit
mask on RV32. On RESET, clear the live bit and leave the snapshot
intact.

Fixes: 16b0bde9a37c ("RISC-V: KVM: Add perf sampling support for guests")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kvm/vcpu_pmu.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..db4177939d 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -715,7 +715,9 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 			 * which indicates the absolute counter index.
 			 */
 			if (test_bit(pmc_index, kvpmu->pmc_overflown))
-				kvpmu->sdata->ctr_overflow_mask |= BIT(i);
+				kvpmu->sdata->ctr_overflow_mask |= BIT_ULL(i);
+			else
+				kvpmu->sdata->ctr_overflow_mask &= ~BIT_ULL(i);
 			kvpmu->sdata->ctr_values[i] = pmc->counter_val;
 			shmem_needs_update = true;
 		}
@@ -724,14 +726,6 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 			pmc->event_idx = SBI_PMU_EVENT_IDX_INVALID;
 			clear_bit(pmc_index, kvpmu->pmc_in_use);
 			clear_bit(pmc_index, kvpmu->pmc_overflown);
-			if (snap_flag_set) {
-				/*
-				 * Only clear the given counter as the caller is responsible to
-				 * validate both the overflow mask and configured counters.
-				 */
-				kvpmu->sdata->ctr_overflow_mask &= ~BIT(i);
-				shmem_needs_update = true;
-			}
 		}
 	}
 

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
