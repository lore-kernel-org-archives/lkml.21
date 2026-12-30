Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620131;
	b=JgQfS2RhhhoefryJAmzLMoZNpsjjzT5Zm7TXjIPtfoBnXy0ylArsii3d+eFpcp7bG1ni
	 aiSZXyDMXmriG/LgHrR6S0ralowHHQuD91fGZo6rvNjGVEXnFuhEuEKghTCrUi1OOMYK4
	 dFtVpbPnTrrz30YPYd7X0C87ErmjN45nCKMsof5Vlbwg0S0kd+CPAYbsWdRJ7H7KG6zU4
	 L7kXtG2QyMvpeJiE7HTlv7zpA80l1rkKdxZWeN+Gj9mJvzVdelGYrJk7jDUt+eJ7g7OlN
	 kSwpDfxZyoDkUmRdxV4lSvVwA1V5+UMfr4om0Yxg/P2sQMUkuSMshw6jfqiY5M6JwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
	b=t4AqaKLNYyW6AUjcEEu1TH7mIhV6NScDrEuO2nWis6n9oImV5nX8tsxmrWFFvgFzrkzs
	 BUDPaoinibmsUguIUyMmRQEJUeQf4+lAKoMGGuRurdmLUJTcy+Ts6KiFa3MY0Fh/lOUo0
	 qbN4lpZhnsFRjMb45IxuACufO1j2Mq1b0zPhetD9/mLspkLVzG4zyPyr9RDpoksWrcZN1
	 GieEDrLa3Ryi/hADfdoN302Gzk+NLGFYhT8T0v+bIqjxDy/D15sLLhWdKs3vbOQwSffdk
	 Zb8x4j0j/m3DpbDOLN0sm/j0SzFVzO3Cf12PbmnoVQfOJLaQZq77NgNw+dsiA27ow0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hzU154j9;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25925606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25925606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hzU154j9
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso2647655eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620129; x=1799224929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
        b=hzU154j9p0k+h9NwTsmDRPWc+kKeNyGpQhD8NGUJYfqY2yRqfBSGjeKLP6xdrpizR8
         zo77m+xB2a/ywLMqRz+PCjJkunJV3Y/lMO0XJIFny7Nzckb2UDt5MDobXzmSH5V7hr14
         XGhhJum5K4cqvqOAri6fsoLs2D5sACDdhLRTYGqdUujNsoNpItFdqC6AJJUh+QO1GDCQ
         n4t3qhKqqSZNIS5PNg5SVjP+++k3KcF1p76WvH2e6T+kumBW6IYZXSDt6+AywwpLxZMA
         scJT5zSuyCQTv53dvyEedz2trufe8u3NzPsh1v66MwoqTXLFjVwwkbB+vGFKmgPPZeVA
         BD/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620129; x=1799224929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
        b=n1s2t/wPop9NKz04Fc+Hu5pU09ATrmrIqrEYYe8tmXViE8wC8O7JgqVil/mSpk6PU8
         Lj2SlDfqzSdcShKiqPYkIZ1/QtcXomu8XnvPncBqhPX8PJ1oIPPQdTh6KMmMKgaURZEy
         SyIZVX6HbFtxkn5vPq1Xof/nNoLo4nHrY8rCGuhyE1KR6xfu0xP0I54Zmu8fW5cYIjN5
         YEA5ClsgrNBt4dqUEn9fNGrXBYGFrGt0v6SK8M52/Kz8QfDZSyO8ucb5w40yiSAKbkmJ
         eHPVwNG7NZ/B69/bdYsmmNbCND8A2RN78lxvSa7Vkf9juGvZmBdiCDj6clLKwogHIs5V
         M6Vw==
X-Forwarded-Encrypted: i=1; AL+hErF2RH8E9FIVIbLSG1BudNed97hNWcSOXSyezROjIGFKVaVfu/KXfDSd5EfpFibaPlgQyuMZgT/e2Dibtbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJpNYVSVohY+5we4Za41vXJ7WluSHvrDTXgd5ZrFXFn2Dp5iP
	JdvCOuNaLn5wvPWMd2YEw4eGpE95qtFARTadnNs1nw/Ju4Pywi3fH0P5AhHx73pwHD8=
X-Gm-Gg: AZFdTZcO5B2J68dUzL1yWGeik8EAx0z6QjYcybGaBQcc8N/XQ0oEXEa84tcwy2H+kuy
	LW6YAme4r41jLR1vUad75dW+ul+Th3hPQW5slGABxt2NZFoYY+v1nHBHLWuCKr0Py73aQ+2N0Wb
	m7mnUAEBTiRFeeCDDuLuJbO6TBqi8AcHAB/ppEeCVdifA8bv4vBJAGVGNbAYigFWCUiVbGDTjF7
	tDoiizmzoA14o2t+yCwi2gJ3JLKuwrPt5tu7l4tdDCHbcYyJZ4NoGZb/6NxNHN6e55KguM/hqCs
	qo7ozjGnyXo1/abMa06yV8I7FMMTxsrZaNN6GGK2bBaZlNW3LtLjrlZhOzEjtgYS1YOm9PkH1T6
	UXRM4p+a0AMcqTUCmitkw+e0Fx6JEjxCF5isNqqsPdZxyHIV1m5Hd16767Ty3/m5nQhn5S0qKq9
	4JFDJZ0YgsapMYoWMIYAgdtBEV4h8apHV5z82lwmJU99xSFI06I7JXGdmW4RdZU4nZXQR5Ph2eB
	3u4sl/AvVEOOrELCiID0OpP+Y7sTA0D1HD5kzEIR1xzJXcQaT8ceQnx+36dNptYLTnni/ZVXxgx
	GX276FEQpbu9iroTcjrAOqOCwCEhJqJAGgdHmRfIvyiAshph74k5zn5Re+1dzV2WNOuGqCPAlbX
	lgk7DiYywPvh61FfMH+TKAbhiwBqQ91TEOSyLRfLP9OUlGKHkZg==
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr38114721eec.28.1798620129096;
        Wed, 30 Dec 2026 00:42:09 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:08 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	liutong <liutong@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] perf: riscv: Fix counter_idx_base in PMU snapshot restart
Date: Wed, 30 Dec 2026 16:41:55 +0800
Message-ID: <20261230084153.81032-9-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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
index 2f36ecea3aa1..2a86bb4dba34 100644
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
