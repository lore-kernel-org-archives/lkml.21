Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710353;
	b=dclJhnx39zq2B3+tKD6n3mHn3tTbKKibg2KnAHIWWiBASRZJgWudD/FZR2FZeIyxKe79
	 UBY7m/MB5yrEqlAc3t7ndLX/THrHXL/1w6ljhuS5iF+AkjsSDSPFXp+EFo6Wa92Jik4q9
	 pjYXdGnsXvFwMeSSrZJjLA0LVSnsj/+g68yqaVUQ30/1zFa3ihQCAVSDS79aXkk9+ShcD
	 2kzKF1wqP+7FoHgPAzLY/JkzgwK/MUjC8u/C3IOyZCPzQgywQcZJEf9c/Np3ZtChxB+Eg
	 tRVCJLFjeyz8MGS762P9W497zlzUXuZtKD5SbLaUqC5sXNX64rHDz14diQArwssiFaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
	b=y6nNGq2gemoqhhF9UzPH/emjEDM+jgNhqTmnmZ1VsqJ4vIYlD+Ekg+wZb1ENOQQ53snv
	 I8hrdpEkvwbgWmR9t0rtz/prGb7ekUT2q02b++W16VVB+jK6eR6F5S+MOj08DZzcoK5U9
	 NG/wYxOxueL8LsEvcZUR3fsGtEjgpsXCobZ4kuI2If7gKS3Z3ZTGCBfijy95kjDB+2VYY
	 JhJMiPw5lzRnMx65BAy77Ynnx7lh8opVLqAvAWQERnOWBttSg4pB2TT2U3Mp5IC+KPy9t
	 aT9hEKhA8+M/nKMKGL1qhmGCBMhKUfa+qWQuKAeVqTqE6QITY6kMToseyCP3gmYVRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asrn0K6P;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7064E606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7064E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asrn0K6P
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503219eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710352; x=1799315152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
        b=Asrn0K6P0aOJdCAkrYYBEGIrWRUKiuU0HTi8038XZipH+sLB2HKLVPSbE78eByKm9t
         Mq5D2fKvGUFS31tfSxj58zXTI6s93TOKpnFwSzdwFlFxuc0BXBiQ5CBI0gP14T445CcP
         36hfc/QJul3q7Fy225DPaXoVgeY/rtzqdXyRjAx0PpP4Dik+ROMg5ayx2kdppfufB0W4
         KGAXssbPD5jrQ+EJqSZ09kuRP2dsnQzBfaxxbNRNvhLEq5ek9fF6+CxmwcnkUIuvkE4C
         Cpi66uPWl3hZM0xMNn1DAyW67cich81bxg9566PCZMzBVKwdDbaytap0fWsh7LPdLgjy
         ZZFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710352; x=1799315152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVntVT+ZZVLhGlJdk+Aye0Cn+8GK+wLYxzSs9+ZDslM=;
        b=poEwFyfVPMWLpXtpopVs9HmoNQWdejIyGh+Bm6+4W0a5+95qGwNNJ9Ycrb43kj+j3J
         YbY/SDOeu68OMdAMUgU9OPU1E3UwA3xNyJsbllteUvhixO7D69DrnJ6nPxTGLY9zGAzV
         r+eiBdPbazj2Y35BshinC0D08bJPGDG++2BbtOEndArGUcxmZp6GJtrKmDuTWdOJQL7o
         gMsL9Rm9hhhpysCsa0m8z5njKcC9/pefTbnCYG6u7KQAz3IWjOJEftiRHfAq4Z7w8N1E
         k2EP3mGwdqfhKoxm1vMwCG+F6vVSHSxFs9TDVY2heZmryyVjGSTaxDOnFZEn6M8mKSeA
         Jt/A==
X-Forwarded-Encrypted: i=1; AL+hErEaxd5zZO6CzYqA2pj2rM0UF9P8fZjcw9ixlmmuSOVGIubKPXpjHWDzgUG0XRd+h+hHfT+2HOT6X9e0MN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOW9EEUJzgA6FHAEyyLOb43dDCrjFz9orqT4hjI3BbAEyFBoL5
	w/V/9+gFa7nI+HQCDhNc8pSssZmTo5k1wAkxkUSdS4X7S4RttIJUGvOV6qm0MAKjGB0=
X-Gm-Gg: AZFdTZdY2TXRZLxsBYkvAkk38G17xq8o8sJobEpjL/yFY3fDuP0+iVeSgJfM5GsZG/Q
	f131VsFH50pwq8o8DK0u98TKBwXgKfAWRLhB82gvH/3d62x0Lv9kt4j+qnA+Qv7gTn2sTMYlnnk
	nEWvH+i9vlMd52VB9o9zFsEeGvjNlYPwfg3ORa9Og6WHRn7O2YzmEs0DkHHeLem4rmKgDAj7+xg
	eNktMfUM5/1KOaMH1iNKUA2qXB+tcGlz82AWgYhHd6tqbqLCodEeIKy+1gHtG67qBplS24CRbXX
	OyuGiR0VhULPk/BGnkyiZ0PnKK2mWL6JFoepAInQ7lgRxtUH7UOBgwukiN8mEivkvMRqdYOsACR
	Uz2dK0z7lUT7eA1UoVg7gwW5QB2/zACU+a0C4neF8RjYTkfKHar3Dw6Nwp7fi2fH1YeH0Cpt8lg
	LFxiO77ylffgLTPdGfRiJcVJVKj8e70r8mwetY5zO9dbNDk3VyOolqtquxVdv0EsBD92FfsJM1i
	6YKm3+HMefM2WJoQUZxa4/WUUYsmSq/P0ClCOWnAEjaE66hLlAjlCkHQfNUP1Lj8m3E9SMTGI8z
	mu+D2DhVTOi/7CIVHum1fiYieNQXc322s8UfCOXqHwlUyxqaEU4HvRa01wcENCSY2UePG2bT1bA
	SZgb/PDenkilEOkcigcFA/zAhua7uQwaC8XNi0MWO4D2iFu60pQ==
X-Received: by 2002:a05:693c:88c6:20b0:38d:3263:e359 with SMTP id 5a478bee46e88-38d3263e682mr17806694eec.29.1798710352487;
        Thu, 31 Dec 2026 01:45:52 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:52 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: liutong <liutong@iscas.ac.cn>,
	cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] perf: riscv: Fix counter_idx_base in PMU snapshot restart
Date: Thu, 31 Dec 2026 17:45:36 +0800
Message-ID: <20261231094534.8784-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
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

From: liutong <liutong@iscas.ac.cn>

In rvpmu_sbi_start_ovf_ctrs_snapshot(), after for_each_set_bit() finishes
iterating used_hw_ctrs[i], idx is left at BITS_PER_LONG. The subsequent
sbi_ecall() uses idx * BITS_PER_LONG as counter_idx_base, passing an
out-of-range value (4096 on 64-bit) to SBI_EXT_PMU_COUNTER_START.

This causes the firmware to reject the call and overflowed counters are
never restarted.

Use the outer loop index 'i' instead of the exhausted iterator 'idx'.

Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Signed-off-by: liutong <liutong@iscas.ac.cn>
Reviewed-by: Anup Patel <anup@brainfault.org>
Link: https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2f36ecea3a..2a86bb4dba 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1408,7 +1408,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
 		/* Start all the counters in a single shot */
 		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
-			  idx * BITS_PER_LONG,
+			  i * BITS_PER_LONG,
 			  cpu_hw_evt->used_hw_ctrs[i], flag);
 	}
 }
