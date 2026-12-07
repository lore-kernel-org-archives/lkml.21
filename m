Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611143;
	b=IxPeNTqrNukMnyOUG4vDL44z2jRdcvTGiDHz+ela/K7zGX3cXaF5ptB26Ujsa2HVrzXp
	 xotzpx+q3Xq3zP8FRjS5e5JQX/A7fFftNLmMAT1nOUSpB34HKBwX2P6IJX+LCl+QtZa4y
	 +ssMoNvqIDZC3jIWUWEjQLhqIvzNV01l9AavilfdCGDPql0tQKt0FDXIc0vw/jgF40XC+
	 n2qei5sYg2RzyYiOqXNgGbUAmQGwRAu+b249qj5cI4aiAnDDGdhHkBvY35sgAHjvTg+Ms
	 YgPC6dRuICn2jNyTR0h5hYcZaDfQpxqnYcTHJ3t7vh7+BXrAhSlNtw8f/sfZVo5f4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
	b=blyedBnVwkM2J4UfK7rs3sWw86twz23TUH597JVeWqRPoMUJWUV9ep7qBdF0OL7t7jho
	 lckFA8bNge1T02BRCPzgZMJ/QXlo2WWOXVS/d2i3IneOz80kR6PQBCuKAoqyM5TFgO1MZ
	 qbrXbHBq1h3x+S0PvNhScB1bsrSPvyni3LpEw8sTer+8Q4aHD1Vjeq7Fbf40qqUXvFOA7
	 Qp6ahJTkczJ6e/VFJPo3Qu7oxBolZYyIGpVn3W5dDLPPhPUFhOj/xafLAaU++kvuoa3q/
	 r8S/u+nWQXyiU2gR5iyin75htURMuFzGer+1v7d/82lz5gTCeKr0IaVGedmKNc85OLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Eh7sES1v;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8C3606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8C3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Eh7sES1v
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso4329931eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611142; x=1797215942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=Eh7sES1veA1Q4/Mg7K8f6hRUD8Ve4R36PNRsSmAolqoWlvxBQ1flya4gWRvEPPwF0g
         OZgcdFvPPUuh+XqpuTU4U/KTpFrn9npRmkwYl8fwRLHQcImdVtIu+Fw61E8ql6k5tmto
         O1MAr3K0BGuHeCHHFRnqnszgccRsSKQKLrE5vQmuHlWyjiWgQDZhvlECLUI1pOEav31/
         Nl2Y8E3IRUK4KSZuYAOJlqZ+ifiUo9/O9fs7aQ6QVXKqSXPaJ3F8uSnDJfYfMavpoDKG
         NZDP/8cubCg8B5OXrp+keDHjKiPY1noPHSxgCYW3kDrNqXUAm4vdOaVXsrcuelqqs+6I
         S42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611142; x=1797215942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=pbMgIZSTpYDWsmyQTCdLn91JAYXq3h6Rrd+wpARDSy/gdNTAYKeo3sB9Jlh3PSHzcf
         jTysBvaYXDjGWjJvTIActU2ww+lmVR2ElC8AOdETkYQ/RuggBq3fpO3ZmhNwjmgDl9tr
         bbQjUDDlTSMDqXzTwFHFWICXXxSocz9u2M7O6CRdXEfQy2c7qQcUpw9IX5qnq5vRpS1h
         r35x3GQMmi2jqKzVCmQ1hBgIpKJx+q+nj0RH6r626AtK5DLtUWAcTSpsbWod62xG1NAe
         Hc8Ofhm3R9Df6b4mdspd9zcm5w7EcY/nlSNFcs7ek3MBCg8ZDkhB2RPHm9DBn+K3zfyf
         KCeg==
X-Forwarded-Encrypted: i=1; AL+hErH6cG4TBbU6LVon5v8c7A+yxiogTQdFhcpCvJUtESmI6h780lF+nS4YwG5PlAdO7iXG6K3muJR82VLUeEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLKSOYSuEEzOBB/WPGNr2HS0x1T7GGb6cBlRTuspFUR0e+a+n+
	w1dpacSWP4qVmH4ERlrEtcn55TfLgIMi5VaVtGqbgadNJpVKrjzOWNmEzgZpMN4jQj8=
X-Gm-Gg: AZFdTZcUERhmCP5VzB88t5YI/604s6NEYClnSj+BtT/LQuh8mgJMO6J8q+bychaCNSw
	Ojg5rh26ec+0h31QbNFdes6DRhdX4jj6e3mDawRrlmB0BoBqMkZjqW7abAzHdl77f6k12bHIfRw
	Gbc9DW2hIAaXgUhABynMgCp90Y2W1OVd8NyLi0Ic2mjf5DwFOBQvIO5wGQi7g5VN88dJIAXjTFP
	Vy7tsClaHENn2k/wonLLZPtNgZYmGBLh8SUImsFzq5OAPrcYxqqLNL/dbj1zoTdxnfibDFXUoAE
	gRgtKIHnejP7OaNf5mKJcRqGPrr8ygkBUHMrrRfX0Lz22qfaC5Jq9tUuYLqv/Ssoupoqhd7ym2V
	ivZb1Yr6h8ZCLmCqH9q66/doxhRqsfp32Ytzn6gvpCAKacgEcL75uNBkf8sX4zZneOnL0br0McV
	+4yQSzvpPcH2IxD5KQGcs1Cvn7LFFSghifJCsLiTL0nadTIcerK+SLyFcHiOvdutT54wrLGXlTX
	FbmCC2GobeMoU11RPgq/6y/Y4lKI46mlQMDMLxQh0wdgMUFkfSdnAoL8P5JmnnEGqWl8fP9VW7Y
	V8PEEj6KceuglUo3bhvrYdKEjHWBt/GUTstiCqRdAlfc/HrvX88kvwpo404jM/NRXEKk
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr7840395eec.37.1796611141853;
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Mon,  7 Dec 2026 10:35:48 +0800
Message-Id: <20261207023553.4591-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b1ae9dd7f8b27..b31bcedbf55dd 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -228,6 +228,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -248,6 +265,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, val)
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

